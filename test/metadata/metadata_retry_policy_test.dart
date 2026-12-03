import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/data/metadata/metadata_queue.dart';
import 'package:openplayx/data/metadata/metadata_retry_policy.dart';
import 'package:sqlite3/sqlite3.dart';

import '../support/library_test_helpers.dart';

void main() {
  test(
    'retry state and deadlines survive closing and reopening the database',
    () {
      final temp = Directory.systemTemp.createTempSync('metadata-retry-');
      addTearDown(() => temp.deleteSync(recursive: true));
      final path = '${temp.path}/library.sqlite3';
      var library = LibraryService(
        sqlite3.open(path),
        watchExternalChanges: false,
      );
      final now = DateTime.now();
      final id = library.register(
        const SourceEntry(
          ResourceRef('s', '/Film.mkv'),
          'Film.mkv',
          isFolder: false,
        ),
      );
      addToLibrary(library, id);
      final queue = MetadataQueue(
        library.db,
        clock: () => now,
        retryPolicy: MetadataRetryPolicy(
          initialDelay: const Duration(milliseconds: 5),
          maxDelay: const Duration(milliseconds: 40),
          jitterRatio: 0,
        ),
      );
      queue.claim('worker');
      queue.finish(id, 'worker', 'queued', error: 'timeout', retryable: true);
      final deadline = queue.item(id)!['next_at'];
      library.close();
      library = LibraryService(sqlite3.open(path), watchExternalChanges: false);
      addTearDown(library.close);
      final reopened = MetadataQueue(library.db, clock: () => now);
      expect(reopened.item(id)!['next_at'], deadline);
      expect(reopened.item(id)!['attempts'], 1);
      expect(reopened.item(id)!['error_code'], 'timeout');
      expect(reopened.claim('early'), isNull);
    },
  );

  test('backoff doubles, saturates, and spreads retries below its ceiling', () {
    final policy = MetadataRetryPolicy(random: () => 0);
    expect(
      [for (var i = 0; i < 8; i++) policy.delay(i).inSeconds],
      [15, 30, 60, 120, 240, 480, 600, 600],
    );
    expect(policy.delay(1000000), const Duration(minutes: 10));
    final jittered = MetadataRetryPolicy(random: () => 1);
    expect(jittered.delay(1000000), const Duration(minutes: 8));
    expect(jittered.delay(0), const Duration(seconds: 12));
  });

  test(
    'retry deadlines survive queue recreation and cannot be bypassed by boosts',
    () {
      final library = LibraryService(
        sqlite3.openInMemory(),
        watchExternalChanges: false,
      );
      addTearDown(library.close);
      var now = DateTime(2026);
      final ids = [
        for (final name in ['A', 'B'])
          library.register(
            SourceEntry(
              ResourceRef('s', '/$name.mkv'),
              '$name.mkv',
              isFolder: false,
            ),
          ),
      ];
      for (final id in ids) {
        addToLibrary(library, id);
      }
      var random = 0.0;
      final policy = MetadataRetryPolicy(
        initialDelay: const Duration(milliseconds: 10),
        maxDelay: const Duration(milliseconds: 40),
        jitterRatio: 0.5,
        random: () {
          final value = random;
          random = 1;
          return value;
        },
      );
      MetadataQueue create() =>
          MetadataQueue(library.db, clock: () => now, retryPolicy: policy);
      final queue = create();
      for (final id in ids) {
        queue.boost([id]);
        expect(queue.claim('worker')!['media_id'], id);
        queue.finish(id, 'worker', 'queued', error: 'timeout', retryable: true);
      }
      expect(queue.item(ids[0])!['next_at'], now.millisecondsSinceEpoch + 10);
      expect(queue.item(ids[1])!['next_at'], now.millisecondsSinceEpoch + 5);
      final reopened = create();
      reopened.boost(ids);
      expect(reopened.pending(), isTrue);
      expect(reopened.ready(), isFalse);
      expect(reopened.claim('early'), isNull);
      now = now.add(const Duration(milliseconds: 5));
      expect(reopened.ready(), isTrue);
      expect(reopened.claim('due')!['media_id'], ids[1]);
    },
  );

  test(
    'legacy exhausted network failures resume with staggered durable deadlines',
    () {
      final library = LibraryService(
        sqlite3.openInMemory(),
        watchExternalChanges: false,
      );
      addTearDown(library.close);
      final ids = [
        for (final name in ['Network', 'Permission'])
          library.register(
            SourceEntry(
              ResourceRef('s', '/$name.mkv'),
              '$name.mkv',
              isFolder: false,
            ),
          ),
      ];
      for (final id in ids) {
        addToLibrary(library, id);
      }
      for (var i = 0; i < ids.length; i++) {
        library.db.execute(
          "UPDATE metadata_queue SET state='failed',attempts=5,error_code=? WHERE media_id=?",
          [i == 0 ? 'networkUnavailable' : 'permissionDenied', ids[i]],
        );
      }
      final before = DateTime.now().millisecondsSinceEpoch;
      MetadataQueue.migrate(library.db);
      final queue = MetadataQueue(library.db);
      final deadline = queue.item(ids[0])!['next_at'];
      expect(queue.item(ids[0])!['state'], 'queued');
      expect(
        deadline,
        inInclusiveRange(
          before + 480000,
          DateTime.now().millisecondsSinceEpoch + 600000,
        ),
      );
      expect(queue.item(ids[1])!['state'], 'failed');
      MetadataQueue.migrate(library.db);
      expect(queue.item(ids[0])!['next_at'], deadline);
    },
  );
}
