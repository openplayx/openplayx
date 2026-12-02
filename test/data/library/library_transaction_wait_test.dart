import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/library/library_database.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  late Database db;
  setUp(() {
    db = sqlite3.openInMemory();
    db.execute('CREATE TABLE writes (value INTEGER)');
  });
  tearDown(() => db.close());

  test('a successful write commits and returns its result', () async {
    final result = await LibraryDatabase.transactionAsync(db, () {
      db.execute('INSERT INTO writes VALUES (7)');
      return 'committed';
    });
    expect(result, 'committed');
    expect(db.select('SELECT value FROM writes').single['value'], 7);
    expect(db.autocommit, isTrue);
  });

  test(
    'SQLITE_BUSY inside an action rolls back without repeating the action',
    () async {
      var calls = 0;
      await expectLater(
        LibraryDatabase.transactionAsync(db, () {
          calls++;
          db.execute('INSERT INTO writes VALUES (7)');
          throw SqliteException(
            extendedResultCode: SqlError.SQLITE_BUSY,
            message: 'action failed',
          );
        }),
        throwsA(isA<SqliteException>()),
      );
      expect(calls, 1);
      expect(db.select('SELECT * FROM writes'), isEmpty);
      expect(db.autocommit, isTrue);
    },
  );

  test(
    'a nested write leaves its caller in control of commit and rollback',
    () async {
      db.execute('BEGIN IMMEDIATE');
      await LibraryDatabase.transactionAsync(
        db,
        () => db.execute('INSERT INTO writes VALUES (9)'),
      );
      expect(db.autocommit, isFalse);
      db.execute('ROLLBACK');
      expect(db.select('SELECT * FROM writes'), isEmpty);
    },
  );
}
