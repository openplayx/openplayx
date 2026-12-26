import 'dart:async';
import 'dart:isolate';

import 'package:sqlite3/sqlite3.dart';

import 'library_database.dart';
import 'library_repository.dart';
import 'scan_status.dart';

/// A single read connection serves bounded poster pages off the UI isolate.
/// Source/account visibility is captured by the caller for each request.
class LibraryQueryWorker {
  LibraryQueryWorker(this.libraryPath, this.configurationPath);
  final String libraryPath, configurationPath;
  Future<SendPort>? _port;
  Isolate? _isolate;
  bool _closed = false;
  final _pending = <ReceivePort>{};

  Future<SendPort> _start() async {
    final ready = ReceivePort();
    try {
      _isolate = await Isolate.spawn(_serve, [
        ready.sendPort,
        libraryPath,
        configurationPath,
      ]);
      if (_closed) {
        _isolate!.kill(priority: Isolate.immediate);
        throw StateError('Library query worker closed');
      }
      final response = await ready.first.timeout(const Duration(seconds: 10));
      if (response is! SendPort) throw StateError(response.toString());
      return response;
    } finally {
      ready.close();
    }
  }

  Future<List<Map<String, Object?>>> query(Map<String, Object?> request) async {
    if (_closed) throw StateError('Library query worker closed');
    final port = await (_port ??= _start());
    if (_closed) throw StateError('Library query worker closed');
    final reply = ReceivePort();
    _pending.add(reply);
    try {
      port.send([reply.sendPort, request]);
      final response = await reply.first as Map;
      if (response['error'] != null) {
        throw StateError(response['error'] as String);
      }
      return (response['rows'] as List).cast<Map<String, Object?>>();
    } finally {
      _pending.remove(reply);
      reply.close();
    }
  }

  void close() {
    _closed = true;
    for (final reply in _pending) {
      reply.sendPort.send({'error': 'Library closed'});
    }
    _isolate?.kill(priority: Isolate.immediate);
  }

  static void _serve(List<Object> args) {
    try {
      final db = sqlite3.open(args[1] as String, mode: OpenMode.readOnly);
      final config = sqlite3.open(args[2] as String, mode: OpenMode.readOnly);
      LibraryDatabase.configureConnection(db);
      LibraryDatabase.configureConnection(config);
      final repository = LibraryRepository.reader(db, config);
      final receive = ReceivePort();
      (args[0] as SendPort).send(receive.sendPort);
      receive.listen((dynamic message) {
        final reply = message[0] as SendPort;
        final request = message[1] as Map;
        try {
          repository.enabledSnapshot = (request['enabled'] as List)
              .cast<String>();
          final hidden = (request['hidden'] as List).cast<String>().toSet();
          repository.sharedHidden = () => hidden;
          db.execute('BEGIN');
          try {
            final List<Map<String, Object?>> extra;
            if (request['operation'] == 'counts') {
              extra = [
                for (final row in repository.fileSources())
                  {
                    'id': row['id'],
                    'count': row['status'] == ScanStatus.scanning
                        ? repository
                              .scannedMediaCount(row['id'] as String)
                              .first['n']
                        : repository.fileSourceMediaCount(row['id'] as String),
                  },
              ];
            } else if (request['operation'] == 'resume') {
              extra = [
                for (final row in repository.continueWatching(
                  request['limit'] as int,
                  request['offset'] as int,
                ))
                  Map<String, Object?>.from(row),
              ];
            } else if (request['operation'] == 'facets') {
              extra = repository.browseFacets();
            } else {
              extra = [];
            }
            final rows = request['operation'] != null
                ? extra
                : repository.query(
                    contentType: request['contentType'] as String?,
                    search: request['search'] as String? ?? '',
                    genre: request['genre'] as String?,
                    year: request['year'] as int?,
                    age: request['age'] as int?,
                    score: request['score'] as int?,
                    watched: request['watched'] as bool?,
                    topLevel: request['topLevel'] as bool? ?? false,
                    onlyGroups: (request['onlyGroups'] as List?)
                        ?.cast<String>()
                        .toSet(),
                    includeTotal: request['includeTotal'] as bool? ?? true,
                    offset: request['offset'] as int,
                    limit: request['limit'] as int,
                  );
            reply.send({
              'rows': [for (final row in rows) Map<String, Object?>.from(row)],
            });
          } finally {
            db.execute('ROLLBACK');
          }
        } catch (error) {
          reply.send({'error': error.toString()});
        }
      });
    } catch (error) {
      (args[0] as SendPort).send({'error': error.toString()});
    }
  }
}
