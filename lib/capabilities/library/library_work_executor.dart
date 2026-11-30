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
class LibraryWriteWorker implements LibraryWorkExecutor {
  LibraryWriteWorker(this.libraryPath, this.configurationPath);
  final String libraryPath, configurationPath;
  Future<SendPort>? _starting;
  bool _closed = false;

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
  Future<Object?> request(
    String operation,
    Map<String, Object?> arguments,
  ) async {
    if (_closed) throw StateError('Library writer closed');
    final port = await (_starting ??= _start());
    if (_closed) throw StateError('Library writer closed');
    final reply = ReceivePort();
    try {
      port.send([reply.sendPort, operation, arguments]);
      final response = await reply.first as Map;
      if (response['error'] != null) {
        throw StateError(response['error'] as String);
      }
      return response['value'];
    } finally {
      reply.close();
    }
  }

  @override
  void close() {
    if (_closed) return;
    _closed = true;
    final starting = _starting;
    if (starting != null) {
      unawaited(
        starting.then((port) => port.send(null), onError: (Object _) {}),
      );
    }
  }

  static Future<void> _serve(List<Object> args) async {
    Database? db, configuration;
    LibraryService? service;
    try {
      db = sqlite3.open(args[1] as String);
      configuration = sqlite3.open(args[2] as String);
      for (final connection in [db, configuration]) {
        connection.execute('PRAGMA busy_timeout=5000');
        connection.execute('PRAGMA foreign_keys=ON');
      }
      final receive = ReceivePort();
      (args[0] as SendPort).send(receive.sendPort);
      await for (final dynamic message in receive) {
        if (message == null) break;
        final reply = message[0] as SendPort;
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
            service ??= LibraryService(
              db,
              configuration: configuration,
              initialize: false,
              startSync: false,
            );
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
                await service.sync.replayProgress(
                  a['owner'] as String,
                  useWorker: false,
                );
              case 'projectCatalog':
                await service.sync.projectCatalogBatched(
                  a['owner'] as String,
                  useWorker: false,
                  resourceUids: (a['ids'] as List?)?.cast<String>().toSet(),
                  batchSize: a['batchSize'] as int? ?? 200,
                );
              default:
                throw ArgumentError('Unknown library operation: $operation');
            }
          }
          reply.send({'value': value});
        } catch (error, stack) {
          reply.send({'error': '$error\n$stack'});
        }
      }
      receive.close();
    } catch (error) {
      (args[0] as SendPort).send({'error': '$error'});
    } finally {
      if (service != null) {
        service.close();
      } else {
        db?.close();
        configuration?.close();
      }
    }
  }
}
