import 'dart:io';
import 'dart:isolate';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/library/library_work_executor.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/library/library_database.dart';
import 'package:openplayx/data/library/library_work_executor.dart';
import 'package:openplayx/data/metadata/metadata_queue.dart';
import 'package:sqlite3/sqlite3.dart';

/// A file library has one writer per engine: the writer isolate. The UI
/// connection only reads, and contention from another engine waits instead
/// of failing with `database is locked`.
void main() {
  late Directory temp;
  late LibraryService service;
  late String path;

  setUp(() async {
    temp = await Directory.systemTemp.createTemp('library-single-writer-');
    path = '${temp.path}/library.sqlite3';
    service = await LibraryService.openPaths(
      path,
      '${temp.path}/configuration.sqlite3',
      watchExternalChanges: false,
      startSync: false,
    );
  });

  tearDown(() async {
    service.close();
    await Future<void>.delayed(const Duration(milliseconds: 100));
    await temp.delete(recursive: true);
  });

  const entry = SourceEntry(
    ResourceRef('nas', '/movies/Film.mkv'),
    'Film.mkv',
    isFolder: false,
  );

  test(
    'writes run on the writer isolate and the UI connection sees them',
    () async {
      expect(service.writer, isA<LibraryWriteWorker>());
      final media = await service.registerAsync(entry);
      final resource = service.resources(media).single['id'] as String;
      final session = await service.beginSessionAsync(resource);
      await service.saveProgressAsync(
        resource,
        session,
        const Duration(seconds: 5),
        const Duration(seconds: 10),
      );
      expect(
        service.progressOf(resource)!.position,
        const Duration(seconds: 5),
      );
    },
  );

  test(
    'App code writing on the UI connection is refused in debug builds',
    () async {
      final media = await service.registerAsync(entry);
      // The synchronous method belongs on the writer connection.
      expect(() => service.hide(media), throwsA(isA<SqliteException>()));
      expect(service.db.select('SELECT * FROM ignored'), isEmpty);
    },
  );

  for (final immediateBusy in [false, true]) {
    test(
      'a write waits for another engine holding the lock (immediateBusy=$immediateBusy)',
      () async {
        // Establish the writer before exercising contention from another engine.
        expect(
          await service.writer.write(_busyTimeout, null, transaction: false),
          LibraryDatabase.busyTimeout.inMilliseconds,
        );
        if (immediateBusy) {
          await service.writer.write(
            _disableBusyTimeout,
            null,
            transaction: false,
          );
        }
        // Another engine (Android's background task) mid-transaction.
        // Release on an independent isolate: the test isolate's timer must not
        // compete with synchronous SQLite busy waits on a loaded CI runner.
        final ready = ReceivePort();
        final readyPort = ready.sendPort;
        final holder = _holdLock(path, readyPort);
        try {
          await ready.first;
          final media = await service.registerAsync(entry);
          expect(service.resources(media), hasLength(1));
        } finally {
          ready.close();
          await holder;
        }
      },
    );
  }

  test('a metadata lease is released on the writer', () async {
    final media = await service.registerAsync(entry);
    await service.writer.write(_member, media);
    final queue = MetadataQueue(service.db);
    final claimed = await service.writer.write(_claim, 'engine-a');
    expect(claimed, media);
    expect(queue.item(media)!['state'], 'running');
    await service.writer.write(_release, 'engine-a');
    expect(queue.item(media)!['state'], 'queued');
  });
}

Future<void> _holdLock(String path, SendPort ready) => Isolate.run(() {
  final other = LibraryDatabase.openPath(path);
  try {
    other.execute('BEGIN IMMEDIATE');
    ready.send(null);
    sleep(const Duration(milliseconds: 500));
    other.execute('COMMIT');
  } finally {
    other.close();
  }
});

int _busyTimeout(LibraryWriteScope scope, Object? _) =>
    scope.library.select('PRAGMA busy_timeout').single.values.single as int;

void _disableBusyTimeout(LibraryWriteScope scope, Object? _) =>
    scope.library.execute('PRAGMA busy_timeout=0');

void _member(LibraryWriteScope scope, String media) {
  scope.library.execute('INSERT OR IGNORE INTO memberships VALUES (?,?)', [
    media,
    0,
  ]);
  MetadataQueue.observe(scope.library, media);
}

String? _claim(LibraryWriteScope scope, String owner) =>
    MetadataQueue(scope.library).claim(owner)?['media_id'] as String?;

void _release(LibraryWriteScope scope, String owner) =>
    MetadataQueue(scope.library).release(owner);
