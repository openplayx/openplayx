import 'dart:convert';

import 'package:sqlite3/sqlite3.dart';

/// A deleted record that can still be undone, or was not passed on yet.
class HeldRecord {
  const HeldRecord({
    required this.resource,
    required this.deletion,
    required this.deletedAt,
    required this.due,
    required this.session,
    required this.before,
  });

  /// The library resource the record belonged to.
  final String resource;

  /// Shared by all records deleted together.
  final String deletion;

  /// Milliseconds: when it was deleted, and until when it can be undone.
  final int deletedAt, due;

  /// Session of the emptied progress row; another one means played since.
  final String session;

  /// The progress row as it was.
  final Map<String, Object?> before;
}

/// A watched or unwatched mark a media server has not confirmed yet.
class PendingMark {
  const PendingMark({
    required this.source,
    required this.item,
    required this.resource,
    required this.watched,
    required this.at,
  });
  final String source, item, resource;
  final bool watched;
  final int at;
}

/// What deleting watch records still has to do, kept in
/// `configuration.sqlite3` so that it outlives the App and a lost connection.
class WatchRecordStore {
  const WatchRecordStore(this.db);
  final Database db;

  static const _held = 'watch_record_deletions', _marks = 'watch_server_marks';

  bool held(String owner, String resource) => db.select(
    "SELECT 1 FROM settings WHERE namespace='$_held' AND scope='device' AND owner_id=? AND key=?",
    [owner, resource],
  ).isNotEmpty;

  void hold(String owner, HeldRecord record) =>
      _put(_held, owner, record.resource, {
        'deletion': record.deletion,
        'deletedAt': record.deletedAt,
        'due': record.due,
        'session': record.session,
        'before': record.before,
      });

  List<(String owner, HeldRecord record)> allHeld({String? deletion}) => [
    for (final row in db.select(
      "SELECT owner_id,key,value_json FROM settings WHERE namespace='$_held' AND scope='device' ORDER BY key",
    ))
      if (jsonDecode(row['value_json'] as String)
          case final Map<String, dynamic> v
          when deletion == null || v['deletion'] == deletion)
        (
          row['owner_id'] as String,
          HeldRecord(
            resource: row['key'] as String,
            deletion: v['deletion'] as String,
            deletedAt: v['deletedAt'] as int,
            due: v['due'] as int,
            session: v['session'] as String,
            before: Map<String, Object?>.from(v['before'] as Map),
          ),
        ),
  ];

  /// True for the one caller that removed it: undo and passing on exclude
  /// each other, also between windows.
  bool release(String owner, HeldRecord record) {
    db.execute(
      "DELETE FROM settings WHERE namespace='$_held' AND scope='device' AND owner_id=? AND key=? AND json_extract(value_json,'\$.deletion')=?",
      [owner, record.resource, record.deletion],
    );
    return db.updatedRows > 0;
  }

  /// The latest mark of an item replaces an earlier one.
  void addMark(PendingMark mark) => _put(_marks, mark.source, mark.item, {
    'resource': mark.resource,
    'watched': mark.watched,
    'at': mark.at,
  });

  List<PendingMark> marks() => [
    for (final row in db.select(
      "SELECT owner_id,key,value_json FROM settings WHERE namespace='$_marks' AND scope='device' ORDER BY owner_id,key",
    ))
      if (jsonDecode(row['value_json'] as String)
          case final Map<String, dynamic> v)
        PendingMark(
          source: row['owner_id'] as String,
          item: row['key'] as String,
          resource: v['resource'] as String,
          watched: v['watched'] as bool,
          at: v['at'] as int,
        ),
  ];

  /// Keeps a newer mark that was made while [mark] was on its way.
  void removeMark(PendingMark mark) => db.execute(
    "DELETE FROM settings WHERE namespace='$_marks' AND scope='device' AND owner_id=? AND key=? AND json_extract(value_json,'\$.at')=?",
    [mark.source, mark.item, mark.at],
  );

  void _put(String namespace, String owner, String key, Object value) =>
      db.execute(
        "INSERT INTO settings VALUES (?,'device',?,?,?,1) "
        'ON CONFLICT(namespace,scope,owner_id,key) DO UPDATE SET value_json=excluded.value_json, revision=settings.revision+1',
        [namespace, owner, key, jsonEncode(value)],
      );
}
