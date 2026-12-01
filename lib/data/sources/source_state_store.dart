import 'dart:async';

import 'package:sqlite3/sqlite3.dart';

import '../library/library_work_executor.dart';

/// Runtime state of each media source instance, in `library.sqlite3`
/// (`source_state`): which configuration revision was last applied, and
/// whether connecting with it succeeded. The configuration itself lives in
/// `plugin_instance_configs` of configuration.sqlite3, keyed by the same id.
///
/// Rows are written in order by [writer] once the library's writer is
/// known, else by [db] itself; reads see a row still being written.
class SourceStateStore {
  SourceStateStore(this.db, {this.writer}) {
    final exists = db
        .select(
          "SELECT 1 FROM sqlite_master WHERE type='table' AND name='source_state'",
        )
        .isNotEmpty;
    if (!exists) ensureTable(db);
  }

  final Database db;

  /// The library's single writer; null while [db] writes its own rows.
  LibraryWriter? writer;

  /// Rows written but not yet committed by [writer]; null marks a deletion.
  final _pending = <String, Map<String, Object?>?>{};

  Map<String, Object?>? _row(String id) {
    if (_pending.containsKey(id)) return _pending[id];
    final rows = db.select('SELECT * FROM source_state WHERE instance_id=?', [
      id,
    ]);
    return rows.isEmpty ? null : Map.of(rows.first);
  }

  /// Also called by the library schema, so a rebuilt library file keeps it.
  static void ensureTable(Database db) =>
      db.execute('''CREATE TABLE IF NOT EXISTS source_state (
      instance_id TEXT PRIMARY KEY, desired_revision INTEGER NOT NULL,
      applied_revision INTEGER, status TEXT NOT NULL, error_code TEXT)''');

  void _write(
    String id,
    Map<String, Object?>? row,
    String sql,
    List<Object?> parameters,
  ) {
    final target = writer;
    if (target == null) {
      db.execute(sql, parameters);
      return;
    }
    _pending[id] = row;
    unawaited(
      target
          .write(LibraryStatements.execute, (sql, parameters))
          .catchError((Object _) {
            // Runtime state: the next apply records it again.
          })
          .whenComplete(() {
            if (identical(_pending[id], row)) _pending.remove(id);
          }),
    );
  }

  /// A newly saved revision: `pending` (or `disabled`) until applied.
  void reset(String id, int revision, String status) {
    final row = {
      'instance_id': id,
      'desired_revision': revision,
      'applied_revision': _row(id)?['applied_revision'],
      'status': status,
      'error_code': null,
    };
    _write(
      id,
      row,
      '''INSERT INTO source_state VALUES (?,?,NULL,?,NULL) ON CONFLICT(instance_id) DO UPDATE SET
      desired_revision=excluded.desired_revision, status=excluded.status, error_code=NULL''',
      [id, revision, status],
    );
  }

  /// Records the outcome of applying [revision]; `ready` also makes it the
  /// applied revision.
  void mark(String id, int revision, String status, {String? errorCode}) {
    final row = {
      'instance_id': id,
      'desired_revision': revision,
      'applied_revision': status == 'ready'
          ? revision
          : _row(id)?['applied_revision'],
      'status': status,
      'error_code': errorCode,
    };
    _write(
      id,
      row,
      '''INSERT INTO source_state VALUES (?,?,?,?,?) ON CONFLICT(instance_id) DO UPDATE SET
        desired_revision=excluded.desired_revision,
        applied_revision=CASE WHEN excluded.status='ready' THEN excluded.applied_revision ELSE source_state.applied_revision END,
        status=excluded.status, error_code=excluded.error_code''',
      [id, revision, status == 'ready' ? revision : null, status, errorCode],
    );
  }

  Map<String, Object?>? get(String id) {
    final row = _row(id);
    return row == null ? null : Map.of(row);
  }

  void delete(String id) =>
      _write(id, null, 'DELETE FROM source_state WHERE instance_id=?', [id]);
}
