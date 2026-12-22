import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/library/library_database.dart';
import 'package:openplayx/data/library/library_repository.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../support/library_test_helpers.dart';

void main() {
  test('repository can initialize and roll back without a service', () {
    final repository = LibraryRepository(sqlite3.openInMemory());
    addTearDown(repository.close);
    expect(
      () => repository.transaction(() {
        repository.insertMedia('m', 'Movie');
        throw StateError('abort');
      }),
      throwsStateError,
    );
    expect(repository.db.select('SELECT * FROM media'), isEmpty);
    repository.transaction(() => repository.insertMedia('n', 'TV'));
    expect(repository.db.select('SELECT id FROM media').single['id'], 'n');
  });

  test('title search ignores case beyond ASCII', () {
    final service = LibraryService(sqlite3.openInMemory(), startSync: false);
    addTearDown(service.close);
    for (final title in ['Привет Мир', 'ÉTÉ', 'Alpha']) {
      final id = service.register(
        SourceEntry(ResourceRef('s', '/$title.mp4'), title, isFolder: false),
      );
      addToLibrary(service, id);
    }
    List<Object?> titles(String search) => [
      for (final row in service.repository.query(search: search)) row['title'],
    ];
    // Under three characters skips the trigram index; both paths must fold.
    for (final search in ['привет', 'ПРИВЕТ', 'Привет', 'пр', 'ПР', 'мИр']) {
      expect(titles(search), ['Привет Мир'], reason: search);
    }
    expect(titles('été'), ['ÉTÉ']);
    expect(titles('ALPHA'), ['Alpha']);
    expect(titles('пока'), isEmpty);
    expect(titles(''), hasLength(3));
  });

  test('repository recovery preserves resumable scans and observations', () {
    final db = sqlite3.openInMemory(), configuration = sqlite3.openInMemory();
    final first = LibraryRepository(db, configuration: configuration);
    addTearDown(db.close);
    addTearDown(configuration.close);
    first.insertFileSource('b', 's', null, null);
    first.insertMedia('m', 'Movie');
    first.insertResource('r', 'm', 's', 'movie', 'movie.mp4');
    first.insertScanTask('b', 'batch', 1);
    first.insertScanRoot('b', '');
    first.observeResource('b', 'r', 'batch');
    first.markScanRunning('b');
    final background = LibraryRepository(
      db,
      configuration: configuration,
      recoverInterrupted: false,
    );
    expect(background.fileSource('b')!['status'], '扫描中');
    final recovered = LibraryRepository(db, configuration: configuration);
    expect(recovered.fileSource('b')!['status'], '扫描中断');
    expect(recovered.scanTask('b').single['batch'], 'batch');
    expect(recovered.resourceObservations('r').single['available'], 1);
    expect(
      db.select('PRAGMA user_version').single.values.single,
      LibraryDatabase.version,
    );
  });

  test('file sources are configuration; their scan state is library data', () {
    final db = sqlite3.openInMemory(), configuration = sqlite3.openInMemory();
    final repository = LibraryRepository(db, configuration: configuration);
    addTearDown(repository.close);
    repository.insertFileSource('f', 's', '/movies', 'Movies');
    repository.markScanFailed('offline', 'f');
    expect(
      configuration
          .select('SELECT source_id, root, name FROM file_sources')
          .single,
      {'source_id': 's', 'root': '/movies', 'name': 'Movies'},
    );
    expect(db.select('SELECT status, error FROM file_source_state').single, {
      'status': '扫描失败',
      'error': 'offline',
    });
    expect(repository.fileSources().single, {
      'id': 'f',
      'source': 's',
      'root': '/movies',
      'name': 'Movies',
      'enabled': 1,
      'status': '扫描失败',
      'error': 'offline',
    });
    for (final table in ['libraries', 'bindings', 'metadata_settings']) {
      expect(
        db.select("SELECT 1 FROM sqlite_master WHERE name=?", [table]),
        isEmpty,
        reason: table,
      );
    }
  });

  test(
    'unsupported older libraries preserve all data instead of rebuilding',
    () {
      final db = sqlite3.openInMemory();
      addTearDown(db.close);
      db.execute('CREATE TABLE libraries (id TEXT PRIMARY KEY)');
      db.execute("INSERT INTO libraries VALUES ('default')");
      db.execute('PRAGMA user_version=4');
      expect(() => LibraryDatabase.initialize(db), throwsStateError);
      expect(db.select('SELECT id FROM libraries').single['id'], 'default');
      expect(db.select('PRAGMA user_version').single.values.single, 4);
    },
  );

  test('newer schemas are rejected before any library tables are created', () {
    final db = sqlite3.openInMemory();
    addTearDown(db.close);
    db.execute('PRAGMA user_version=99');
    expect(() => LibraryRepository(db), throwsStateError);
    expect(
      db.select("SELECT name FROM sqlite_master WHERE type='table'"),
      isEmpty,
    );
  });

  test('database name validation occurs before filesystem access', () async {
    await expectLater(
      LibraryDatabase.open('../other.sqlite3'),
      throwsArgumentError,
    );
  });

  test(
    'service publishes committed changes and suppresses rolled back changes',
    () async {
      final service = LibraryService(sqlite3.openInMemory());
      addTearDown(service.close);
      var notifications = 0;
      final subscription = service.changes.listen((_) => notifications++);
      addTearDown(subscription.cancel);
      expect(
        () => service.transaction(() {
          service.repository.insertMedia('rolled-back', 'Rolled back');
          throw StateError('abort');
        }),
        throwsStateError,
      );
      await Future<void>.delayed(Duration.zero);
      expect(service.db.select('SELECT * FROM media'), isEmpty);
      expect(notifications, 0);
      service.transaction(
        () => service.repository.insertMedia('committed', 'Committed'),
      );
      await Future<void>.delayed(Duration.zero);
      expect(
        service.db.select('SELECT title FROM media').single['title'],
        'Committed',
      );
      expect(notifications, 1);
    },
  );
}
