import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:sqlite3/sqlite3.dart';

/// Every library write holds the file's single write lock. Another engine
/// (Android's background task) waits for it at most `busy_timeout` (5 s)
/// before failing with `database is locked`, so no transaction may grow
/// with the library. Times the largest ones on a 100k-title library.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const n = 100000;
  late Directory root;

  LibraryService seed() {
    for (final file in root.listSync()) {
      file.deleteSync();
    }
    // Times SQL on this connection, so it writes itself.
    final library = LibraryService(
      sqlite3.open('${root.path}/library.sqlite3'),
      configuration: sqlite3.open('${root.path}/configuration.sqlite3'),
      watchExternalChanges: false,
      startSync: false,
      ownWriter: true,
    );
    final scope = library.addFileSource('nas');
    final db = library.db;
    library.transaction(() {
      db.execute(
        """WITH RECURSIVE n(i) AS (SELECT 1 UNION ALL SELECT i+1 FROM n WHERE i<$n)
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
        "INSERT INTO metadata_observations SELECT id,'tmdb',100,json_object('ref',json_object('provider','tmdb','kind','movie','id',id),'fields',json_object('title',title)),0,0 FROM media",
      );
      db.execute(
        "INSERT INTO metadata_projection SELECT id,json_object('title',title,'kind','movie'),'{}' FROM media",
      );
      db.execute('INSERT INTO memberships SELECT id,rowid FROM media');
      db.execute("INSERT INTO evidence SELECT ?,id,'seed',1 FROM resources", [
        scope,
      ]);
      db.execute('INSERT INTO media_evidence SELECT ?,id FROM media', [scope]);
      db.execute('INSERT INTO metadata_queue(media_id) SELECT id FROM media');
    });
    return library;
  }

  int time(void Function() body) {
    final watch = Stopwatch()..start();
    body();
    return watch.elapsedMilliseconds;
  }

  setUp(() => root = Directory.systemTemp.createTempSync('opx-write-tx-'));
  tearDown(() => root.deleteSync(recursive: true));

  test('a rescan finding none of $n files finishes in one short commit', () {
    final library = seed();
    addTearDown(library.close);
    final scope = library.fileSourceList().single.id;
    // Was quadratic: about six minutes for this library.
    final ms = time(() => library.finishScan(scope, 'empty-rescan'));
    // ignore: avoid_print
    print('finishScan, $n unseen: $ms ms');
    expect(library.db.select('SELECT * FROM memberships'), isEmpty);
    expect(ms, lessThan(5000));
  }, timeout: const Timeout(Duration(minutes: 3)));

  test('clearing scraped data rebuilds projections in bounded batches', () {
    final library = seed();
    addTearDown(library.close);
    final clear = time(
      () => library.transaction(
        () => library.metadata.clearScrapedRows(rebuild: false),
      ),
    );
    var worst = 0;
    String? after = '';
    while (after != null) {
      worst = [
        worst,
        time(
          () => library.transaction(
            () => after = library.metadata.rebuildBatch(after!),
          ),
        ),
      ].reduce((a, b) => a > b ? a : b);
    }
    // ignore: avoid_print
    print('clear scraped: rows $clear ms, worst rebuild batch $worst ms');
    expect(clear, lessThan(5000));
    expect(worst, lessThan(1000));
  }, timeout: const Timeout(Duration(minutes: 3)));

  test('removing a file source of $n files commits in bounded batches', () {
    final library = seed();
    addTearDown(library.close);
    final scope = library.fileSourceList().single.id;
    var worst = 0, more = true;
    while (more) {
      worst = [
        worst,
        time(
          () => more = library.transaction(
            () => library.repository.deleteFileSourceBatch(scope),
          ),
        ),
      ].reduce((a, b) => a > b ? a : b);
    }
    library.removeFileSource(scope);
    // ignore: avoid_print
    print('remove file source: worst batch $worst ms');
    expect(library.db.select('SELECT * FROM media'), isEmpty);
    expect(worst, lessThan(1000));
  }, timeout: const Timeout(Duration(minutes: 3)));
}
