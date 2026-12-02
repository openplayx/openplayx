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
    db.execute(
      "CREATE INDEX IF NOT EXISTS account_sync_catalog_uid ON account_sync(account,kind,json_extract(data,'\$.resource_uid'))",
    );
    db.execute(
      "CREATE INDEX IF NOT EXISTS account_binding_media ON account_sync(account,json_extract(data,'\$.media_id'),id) WHERE kind='resource_binding'",
    );
    db.execute(
      "CREATE INDEX IF NOT EXISTS account_binding_media_uid ON account_sync(account,json_extract(data,'\$.media_uid')) WHERE kind='resource_binding'",
    );
    db.execute(
      "CREATE INDEX IF NOT EXISTS account_hidden_config ON account_sync(account,json_extract(data,'\$.values.hidden'),id) WHERE kind='config'",
    );
  }
  // Progress caches are partitioned without changing shared media identities.
  static const groupedKinds = {
    'progress',
    'progress_remote',
    'progress_local',
    'import_pending',
    'imported',
  };
  String watchGroup(String account) =>
      get(account, 'meta', 'device')?['watch_group_id'] as String? ?? 'default';
  String _groupedId(String account, String kind, String id, [String? group]) {
    if (!groupedKinds.contains(kind)) return id;
    final selected = group ?? watchGroup(account);
    return groupedKinds.contains(kind) && selected != 'default'
        ? '$selected:$id'
        : id;
  }

  bool inWatchGroup(String account, Map<Object?, Object?> value) =>
      (value['watch_group_id'] ?? 'default') == watchGroup(account);
  final Database db;
  int revision = 0;
  int mediaRevision = 0;
  int catalogRevision = 0;

  List<Map<String, dynamic>> bindingsFor(String account, String uid) => db
      .select(
        "SELECT data FROM account_sync WHERE account=? AND kind='resource_binding' AND json_extract(data,'\$.resource_uid')=?",
        [account, uid],
      )
      .map((r) => jsonDecode(r['data'] as String) as Map<String, dynamic>)
      .toList();

  final _catalogResources = <(String, String), int>{};
  final _catalogFull = <String, int>{};

  /// In-process changes since the last projection. A restarted process or an
  /// external writer takes the durable full-cache/version-check path once.
  Set<String>? catalogResourcesSince(String owner, int after) {
    if (after < 0 || (_catalogFull[owner] ?? -1) > after) return null;
    return {
      for (final entry in _catalogResources.entries)
        if (entry.key.$1 == owner && entry.value > after) entry.key.$2,
    };
  }

  List<Map<String, dynamic>> forResources(
    String owner,
    String kind,
    Set<String> ids,
  ) => db
      .select(
        "SELECT data FROM account_sync WHERE account=? AND kind=? AND json_extract(data,'\$.resource_uid') IN (SELECT value FROM json_each(?))",
        [owner, kind, jsonEncode(ids.toList())],
      )
      .map((r) => jsonDecode(r['data'] as String) as Map<String, dynamic>)
      .toList();

  void _changed(String owner, String kind, Map<String, dynamic>? data) {
    revision++;
    if ({'resource_binding', 'media_config', 'config'}.contains(kind)) {
      mediaRevision++;
    }
    if ({
          'source_binding',
          'resource',
          'locator',
          'resource_binding',
        }.contains(kind) ||
        kind == 'config' &&
            (data?['id'] as String? ?? '').startsWith('source:')) {
      catalogRevision++;
      final uid = data?['resource_uid'];
      if (uid is String) {
        _catalogResources[(owner, uid)] = catalogRevision;
      } else {
        _catalogFull[owner] = catalogRevision;
      }
    }
  }

  static String newId() {
    final bytes = List<int>.generate(16, (_) => Random.secure().nextInt(256));
    bytes[6] = (bytes[6] & 15) | 64;
    bytes[8] = (bytes[8] & 63) | 128;
    final s = bytes.map((v) => v.toRadixString(16).padLeft(2, '0')).join();
    return '${s.substring(0, 8)}-${s.substring(8, 12)}-${s.substring(12, 16)}-${s.substring(16, 20)}-${s.substring(20)}';
  }

  Map<String, dynamic>? get(
    String account,
    String kind,
    String id, {
    String? watchGroup,
  }) {
    id = _groupedId(account, kind, id, watchGroup);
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
    if ({
      ...groupedKinds,
      'active',
      'session',
      'pending_start',
      'local_checkpoint',
      'candidate',
      'import_pending',
      'imported',
      'data_operation',
    }.contains(kind)) {
      var group = watchGroup(account);
      if ({'session', 'pending_start', 'data_operation'}.contains(kind)) {
        final old = db.select(
          'SELECT data FROM account_sync WHERE account=? AND kind=? AND id=?',
          [account, kind, id],
        ).firstOrNull;
        if (old != null)
          group =
              (jsonDecode(old['data'] as String) as Map)['watch_group_id']
                  as String? ??
              'default';
      }
      data = {'watch_group_id': group, ...data};
    }
    id = _groupedId(account, kind, id, data['watch_group_id'] as String?);
    db.execute(
      'INSERT INTO account_sync VALUES (?,?,?,?) ON CONFLICT(account,kind,id) DO UPDATE SET data=excluded.data WHERE data<>excluded.data',
      [account, kind, id, jsonEncode(data)],
    );
    if (db.updatedRows > 0) _changed(account, kind, data);
  }

  void remove(String account, String kind, String id, {String? watchGroup}) {
    id = _groupedId(account, kind, id, watchGroup);
    db.execute('DELETE FROM account_sync WHERE account=? AND kind=? AND id=?', [
      account,
      kind,
      id,
    ]);
    if (db.updatedRows > 0) _changed(account, kind, null);
  }

  void enqueue(
    String account,
    String path,
    Map<String, dynamic> body, {
    int? created,
  }) => db.execute('INSERT INTO account_sync_outbox VALUES (?,?,?,?,?)', [
    account,
    body['mutation_id'],
    path,
    jsonEncode(
      path.startsWith('/playback/')
          ? {
              'watch_group_id':
                  body['watch_group_id'] ??
                  get(
                    account,
                    'session',
                    body['session_id'] as String? ?? '',
                  )?['watch_group_id'] ??
                  watchGroup(account),
              ...body,
            }
          : body,
    ),
    created ?? DateTime.now().microsecondsSinceEpoch,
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
