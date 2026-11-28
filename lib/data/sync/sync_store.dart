import 'dart:convert';
import 'dart:math';

import 'package:sqlite3/sqlite3.dart';

/// Account data lives in configuration.sqlite3, independently of scan cache GC.
class SyncStore {
  SyncStore(this.db) {
    db.execute('''CREATE TABLE IF NOT EXISTS account_sync (
      account TEXT NOT NULL,kind TEXT NOT NULL,id TEXT NOT NULL,data TEXT NOT NULL,
      PRIMARY KEY(account,kind,id))''');
    db.execute('''CREATE TABLE IF NOT EXISTS account_sync_outbox (
      account TEXT NOT NULL,id TEXT NOT NULL,path TEXT NOT NULL,body TEXT NOT NULL,
      created INTEGER NOT NULL,PRIMARY KEY(account,id))''');
  }
  final Database db;
  int revision = 0;
  static String newId() {
    final bytes = List<int>.generate(16, (_) => Random.secure().nextInt(256));
    bytes[6] = (bytes[6] & 15) | 64;
    bytes[8] = (bytes[8] & 63) | 128;
    final s = bytes.map((v) => v.toRadixString(16).padLeft(2, '0')).join();
    return '${s.substring(0, 8)}-${s.substring(8, 12)}-${s.substring(12, 16)}-${s.substring(16, 20)}-${s.substring(20)}';
  }

  Map<String, dynamic>? get(String account, String kind, String id) {
    final row = db.select(
      'SELECT data FROM account_sync WHERE account=? AND kind=? AND id=?',
      [account, kind, id],
    ).firstOrNull;
    return row == null
        ? null
        : jsonDecode(row['data'] as String) as Map<String, dynamic>;
  }

  List<Map<String, dynamic>> all(String account, String kind) => db
      .select(
        'SELECT data FROM account_sync WHERE account=? AND kind=? ORDER BY id',
        [account, kind],
      )
      .map((r) => jsonDecode(r['data'] as String) as Map<String, dynamic>)
      .toList();
  void put(String account, String kind, String id, Map<String, dynamic> data) {
    db.execute(
      'INSERT INTO account_sync VALUES (?,?,?,?) ON CONFLICT(account,kind,id) DO UPDATE SET data=excluded.data',
      [account, kind, id, jsonEncode(data)],
    );
    revision++;
  }

  void remove(String account, String kind, String id) {
    db.execute('DELETE FROM account_sync WHERE account=? AND kind=? AND id=?', [
      account,
      kind,
      id,
    ]);
    revision++;
  }

  void enqueue(String account, String path, Map<String, dynamic> body) =>
      db.execute('INSERT INTO account_sync_outbox VALUES (?,?,?,?,?)', [
        account,
        body['mutation_id'],
        path,
        jsonEncode(body),
        DateTime.now().microsecondsSinceEpoch,
      ]);
  List<Row> pending(String account) => db.select(
    'SELECT * FROM account_sync_outbox WHERE account=? ORDER BY created,id',
    [account],
  );
  void ack(String account, String id) => db.execute(
    'DELETE FROM account_sync_outbox WHERE account=? AND id=?',
    [account, id],
  );
  T transaction<T>(T Function() run) {
    db.execute('BEGIN IMMEDIATE');
    try {
      final result = run();
      db.execute('COMMIT');
      return result;
    } catch (_) {
      db.execute('ROLLBACK');
      rethrow;
    }
  }
}
