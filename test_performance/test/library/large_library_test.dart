import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/data/metadata/metadata_queue.dart';
import 'package:sqlite3/sqlite3.dart';

/// Synthetic SQL benchmark, not a device/frame-rate benchmark.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('100k library: indexed pages, cached counts and bounded queue claims', () async {
    final root = Directory.systemTemp.createTempSync('opx-100k-');
    // Times SQL on this connection, so it writes itself.
    final library = LibraryService(
      sqlite3.open('${root.path}/library.sqlite3'),
      configuration: sqlite3.open('${root.path}/configuration.sqlite3'),
      ownWriter: true,
    );
    addTearDown(() {
      library.close();
      root.deleteSync(recursive: true);
    });
    final scope = library.addFileSource('nas');
    final db = library.db;
    library.transaction(() {
      db.execute(
        """WITH RECURSIVE n(i) AS (SELECT 1 UNION ALL SELECT i+1 FROM n WHERE i<100000)
        INSERT INTO media SELECT printf('m%06d',i),printf('Film %06d',i) FROM n""",
      );
      db.execute(
        "INSERT INTO resources SELECT 'r'||id,id,'nas',id,title,1000 FROM media",
      );
      db.execute(
        'INSERT INTO resource_locators SELECT source,item,id FROM resources',
      );
      db.execute(
        "INSERT INTO metadata_state(media_id,fallback_title,association) SELECT id,title,json_object('provider','tmdb','kind','movie','id',id) FROM media",
      );
      db.execute(
        "INSERT INTO metadata_projection SELECT id,json_object('title',title,'kind','movie','year',2020),'{}' FROM media",
      );
      db.execute('INSERT INTO memberships SELECT id,rowid FROM media');
      db.execute("INSERT INTO evidence SELECT ?,id,'seed',1 FROM resources", [
        scope,
      ]);
      db.execute('INSERT INTO metadata_queue(media_id) SELECT id FROM media');
    });
    final timer = Stopwatch()..start();
    final first = await library.queryAsync(contentType: 'movie', limit: 60);
    final cold = timer.elapsedMilliseconds;
    expect(first, hasLength(60));
    expect(first.first['total'], 100000);
    timer.reset();
    final hundred = await library.queryAsync(
      contentType: 'movie',
      offset: 5940,
      limit: 60,
    );
    final warm = timer.elapsedMilliseconds;
    expect(hundred, hasLength(60));
    expect(hundred.first['id'], 'm094060');
    expect(hundred.first['total'], 100000);
    final seen = <String>{};
    final scrolling = Stopwatch()..start();
    for (var page = 0; page < 100; page++) {
      final rows = await library.queryAsync(
        contentType: 'movie',
        offset: page * 60,
        limit: 60,
      );
      for (final row in rows) {
        expect(seen.add(row['id'] as String), isTrue);
      }
    }
    expect(seen, hasLength(6000));
    // ignore: avoid_print
    print(
      '100 sequential cached/cursor pages: ${scrolling.elapsedMilliseconds} ms',
    );
    // The exact total is reused for the same visibility/filter revision.
    final claim = Stopwatch()..start();
    final queue = MetadataQueue(db);
    for (var i = 0; i < 100; i++) {
      final row = queue.claim('perf')!;
      queue.finish(row['media_id'] as String, 'perf', 'completed');
    }
    final plan = db
        .select(
          "EXPLAIN QUERY PLAN SELECT * FROM metadata_queue INDEXED BY metadata_queue_claim WHERE state='queued' AND next_at<=0 ORDER BY priority DESC,updated_at,media_id LIMIT 1",
        )
        .map((r) => r['detail'])
        .join('\n');
    expect(plan, contains('metadata_queue_claim'));
    expect(plan, isNot(contains('TEMP B-TREE')));
    // Loose limits catch a restored full-sort/per-item scan, not CI noise.
    expect(warm, lessThan(2000));
    expect(claim.elapsedMilliseconds, lessThan(2500));
    // ignore: avoid_print
    print(
      '100k library: cold page+count=$cold ms, page100=$warm ms, 100 claims=${claim.elapsedMilliseconds} ms',
    );
  }, timeout: const Timeout(Duration(minutes: 3)));
}
