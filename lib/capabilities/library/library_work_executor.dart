import 'dart:async';
import 'dart:isolate';
import 'dart:convert';

import 'package:sqlite3/sqlite3.dart';

import 'library_service.dart';
import '../../data/library/library_work_executor.dart';
import '../../core/capabilities/source_capability.dart';
import '../../data/configuration/configuration_database.dart';
import '../../data/metadata/metadata_reconciler.dart';
import '../../data/sources/source_config.dart';
import '../../data/sync/sync_store.dart';
import '../../data/library/library_database.dart';

/// A serialized writer connection. Only bounded business operations cross the
/// isolate boundary; UI code never shares a native SQLite handle.
class LibraryWriteWorker implements LibraryWorkExecutor, LibraryWriter {
  LibraryWriteWorker(this.libraryPath, this.configurationPath);

  /// The engine's writer of [libraryPath], shared by everything that opens
  /// that library here (Android runs metadata and Space upload tasks side
  /// by side in one background engine). Each user calls [close] once.
  factory LibraryWriteWorker.shared(
    String libraryPath,
    String configurationPath,
  ) {
    final existing = _shared[libraryPath];
    if (existing != null && !existing._closed) {
      existing._users++;
      return existing;
    }
    return _shared[libraryPath] = LibraryWriteWorker(
      libraryPath,
      configurationPath,
    );
  }

  static final _shared = <String, LibraryWriteWorker>{};
  final String libraryPath, configurationPath;
  Future<SendPort>? _starting;
  bool _closed = false;
  int _users = 1;

  Future<SendPort> _start() async {
    final ready = ReceivePort();
    await Isolate.spawn(_serve, [
      ready.sendPort,
      libraryPath,
      configurationPath,
    ]);
    try {
      final result = await ready.first.timeout(const Duration(seconds: 30));
      if (result is! SendPort) throw StateError('$result');
      return result;
    } finally {
      ready.close();
    }
  }

  @override
  Future<Object?> request(String operation, Map<String, Object?> arguments) =>
      _send(operation, arguments);

  @override
  Future<R> write<A, R>(
    LibraryWrite<A, R> operation,
    A arguments, {
    bool transaction = true,
  }) async => await _send(operation, arguments, transaction) as R;

  Future<Object?> _send(
    Object operation,
    Object? arguments, [
    bool transaction = true,
  ]) async {
    if (_closed) throw StateError('Library writer closed');
    final port = await (_starting ??= _start());
    if (_closed) throw StateError('Library writer closed');
    final reply = ReceivePort();
    try {
      port.send([reply.sendPort, operation, arguments, transaction]);
      final response = await reply.first as Map;
      if (response.containsKey('error')) {
        final error = response['error'];
        final stack = StackTrace.fromString(response['stack'] as String? ?? '');
        Error.throwWithStackTrace(
          error is String ? StateError(error) : error as Object,
          stack,
        );
      }
      return response['value'];
    } finally {
      reply.close();
    }
  }

  @override
  void close() {
    if (_closed || --_users > 0) return;
    _closed = true;
    if (identical(_shared[libraryPath], this)) _shared.remove(libraryPath);
    final starting = _starting;
    if (starting != null) {
      unawaited(
        starting.then((port) => port.send(null), onError: (Object _) {}),
      );
    }
  }

  /// The writer isolate's own service: its writes run on this connection.
  static LibraryService _service(Database db, Database configuration) =>
      LibraryService(
        db,
        configuration: configuration,
        initialize: false,
        startSync: false,
        ownWriter: true,
      );

  /// Sends the error itself when it can cross isolates, so callers can catch
  /// its type; otherwise its description.
  static void _replyError(SendPort reply, Object error, StackTrace stack) {
    try {
      reply.send({'error': error, 'stack': '$stack'});
    } catch (_) {
      reply.send({'error': '$error', 'stack': '$stack'});
    }
  }

  static Future<void> _serve(List<Object> args) async {
    Database? libraryDb, configurationDb;
    LibraryService? shared;
    try {
      libraryDb = LibraryDatabase.openPath(args[1] as String);
      configurationDb = sqlite3.open(args[2] as String);
      for (final connection in [libraryDb, configurationDb]) {
        LibraryDatabase.configureConnection(connection);
        connection.execute('PRAGMA foreign_keys=ON');
      }
      final db = libraryDb, configuration = configurationDb;
      final receive = ReceivePort();
      (args[0] as SendPort).send(receive.sendPort);
      // A write from the UI does not wait for a long batched operation to
      // finish, only for its current batch. Every transaction is
      // synchronous, so none interleave.
      Future<void> handle(List<dynamic> message) async {
        final reply = message[0] as SendPort;
        if (message[1] is Function) {
          final service = shared ??= _service(db, configuration);
          try {
            Object? run() => service.localWriter.runDynamic(
              message[1] as Function,
              message[2],
              transaction: false,
            );
            final value = message[3] as bool
                ? await LibraryDatabase.transactionAsync(db, run)
                : run();
            reply.send({'value': value});
          } catch (error, stack) {
            _replyError(reply, error, stack);
          }
          return;
        }
        final operation = message[1] as String;
        final a = message[2] as Map;
        try {
          Object? value;
          if (operation == 'initialize') {
            ConfigurationDatabase.initialize(configuration);
            LibraryDatabase.initialize(
              db,
              recoverInterrupted: a['recover'] as bool,
            );
            SyncStore(configuration);
          } else {
            final service = shared ??= _service(db, configuration);
            switch (operation) {
              case 'metadataReconcile':
                value = await MetadataReconciler.run(
                  db,
                  configuration,
                  Map<String, int>.from(a['revisions'] as Map),
                  a['rule'] as String,
                  full: a['full'] as bool,
                  yieldBatches: true,
                );
              case 'scanBatch':
                final config = a['config'] as SourceConfig;
                if (!service.repository.fileSourceExists(
                      a['scope'] as String,
                    ) ||
                    !service.repository.connectionVisibleToAccount(config.id)) {
                  throw StateError('Scan source no longer available');
                }
                final scopeRow = configuration.select(
                  'SELECT enabled FROM file_sources WHERE id=?',
                  [a['scope']],
                ).firstOrNull;
                final sourceRow = configuration.select(
                  'SELECT revision,enabled_desired FROM plugin_instance_configs WHERE instance_id=?',
                  [config.id],
                ).firstOrNull;
                if (scopeRow?['enabled'] != 1 ||
                    sourceRow != null &&
                        (sourceRow['revision'] != config.revision ||
                            sourceRow['enabled_desired'] != 1)) {
                  throw StateError('Scan configuration changed');
                }
                value = service.ingestScanBatch(
                  (a['entries'] as List).cast<SourceEntry>(),
                  config,
                  a['root'] as String,
                  a['scope'] as String,
                  a['batch'] as String,
                  (a['extensions'] as List).cast<String>(),
                );
              case 'finishScan':
                service.finishScan(a['scope'] as String, a['batch'] as String);
              case 'catalogStart':
                db.execute(
                  'CREATE TEMP TABLE IF NOT EXISTS catalog_exports(token TEXT,id TEXT,PRIMARY KEY(token,id))',
                );
                db.execute(
                  'INSERT INTO catalog_exports SELECT ?,r.id FROM sync_resource_changes c JOIN resources r ON r.id=c.resource_id WHERE r.source=? AND c.revision>? AND c.revision<=?',
                  [a['token'], a['source'], a['after'], a['until']],
                );
                // The number of entries to export, for upload progress.
                value = db.select(
                  'SELECT count(*) AS n FROM catalog_exports WHERE token=?',
                  [a['token']],
                ).single['n'];
              case 'catalogPage':
                final rows = db.select(
                  'SELECT r.*,s.association FROM catalog_exports e JOIN resources r ON r.id=e.id LEFT JOIN metadata_state s ON s.media_id=r.media_id WHERE e.token=? AND e.id>? ORDER BY e.id LIMIT 200',
                  [a['token'], a['last']],
                );
                final mappings = {
                  for (final row in configuration.select(
                    "SELECT id,data FROM account_sync WHERE account=? AND kind='resource_binding' AND id IN (SELECT value FROM json_each(?))",
                    [a['owner'], jsonEncode(rows.map((r) => r['id']).toList())],
                  ))
                    row['id']: jsonDecode(row['data'] as String),
                };
                value = [
                  for (final row in rows)
                    {
                      ...Map<String, Object?>.from(row),
                      'mapping': mappings[row['id']],
                    },
                ];
              case 'catalogEnd':
                db.execute('DELETE FROM catalog_exports WHERE token=?', [
                  a['token'],
                ]);
              case 'cacheProgress':
                await service.replaySharedProgress(a['owner'] as String);
              case 'projectCatalog':
                await service.projectSharedCatalog(
                  a['owner'] as String,
                  resourceUids: (a['ids'] as List?)?.cast<String>().toSet(),
                  batchSize: a['batchSize'] as int? ?? 200,
                );
              default:
                throw ArgumentError('Unknown library operation: $operation');
            }
          }
          reply.send({'value': value});
        } catch (error, stack) {
          _replyError(reply, error, stack);
        }
      }

      // Named operations keep their order among themselves; writes run as
      // soon as they arrive.
      var operations = Future<void>.value();
      await for (final dynamic message in receive) {
        if (message == null) break;
        final request = message as List<dynamic>;
        if (request[1] is Function) {
          await handle(request);
        } else {
          operations = operations.then((_) => handle(request));
        }
      }
      receive.close();
      await operations;
    } catch (error) {
      (args[0] as SendPort).send({'error': '$error'});
    } finally {
      final service = shared;
      if (service != null) {
        service.close();
      } else {
        libraryDb?.close();
        configurationDb?.close();
      }
    }
  }
}
