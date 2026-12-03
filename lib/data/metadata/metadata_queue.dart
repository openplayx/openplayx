import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:sqlite3/sqlite3.dart';

import 'metadata_retry_policy.dart';

/// Durable host queue shared by foreground UI and Android's headless engine.
/// Leases and ownership checks prevent concurrent engines applying one item.
class MetadataQueue {
  MetadataQueue(
    this.db, {
    DateTime Function()? clock,
    MetadataRetryPolicy? retryPolicy,
  }) : _clock = clock ?? DateTime.now,
       retryPolicy = retryPolicy ?? MetadataRetryPolicy();
  final MetadataRetryPolicy retryPolicy;
  final Database db;
  final DateTime Function() _clock;
  int get now => _clock().millisecondsSinceEpoch;
  static void migrate(Database db) {
    db.execute(
      '''CREATE TABLE IF NOT EXISTS metadata_queue (
      media_id TEXT PRIMARY KEY REFERENCES media(id), input_key TEXT NOT NULL DEFAULT '',
      state TEXT NOT NULL DEFAULT 'queued', phase INTEGER NOT NULL DEFAULT 0,
      attempts INTEGER NOT NULL DEFAULT 0, next_at INTEGER NOT NULL DEFAULT 0,
      lease_owner TEXT, lease_until INTEGER, job_id TEXT, error_code TEXT,
      updated_at INTEGER NOT NULL DEFAULT 0, priority INTEGER NOT NULL DEFAULT 0)''',
    );
    // Older databases predate user-driven prioritisation.
    if (!db
        .select('PRAGMA table_info(metadata_queue)')
        .any((c) => c['name'] == 'priority')) {
      db.execute(
        'ALTER TABLE metadata_queue ADD COLUMN priority INTEGER NOT NULL DEFAULT 0',
      );
    }
    db.execute(
      'CREATE INDEX IF NOT EXISTS metadata_queue_due ON metadata_queue(state,next_at,phase)',
    );
    db.execute(
      "CREATE INDEX IF NOT EXISTS metadata_queue_claim ON metadata_queue(priority DESC,updated_at,media_id,next_at) WHERE state='queued'",
    );
    db.execute(
      "CREATE INDEX IF NOT EXISTS metadata_queue_claim_local ON metadata_queue(priority DESC,updated_at,media_id,next_at) WHERE state='queued' AND phase=0",
    );
    db.execute('''INSERT OR IGNORE INTO metadata_queue(media_id)
      SELECT DISTINCT media_id FROM memberships''');
    // Older versions permanently stopped transient errors after five attempts.
    // Restore only those failures, spread over 8–10 minutes rather than all at
    // startup. This is idempotent: already queued work keeps its deadline.
    final codes = MetadataRetryPolicy.transientCodes.toList();
    db.execute(
      "UPDATE metadata_queue SET state='queued',next_at=MAX(next_at,? + 480000 + abs(random() % 120001)),lease_owner=NULL,lease_until=NULL WHERE state='failed' AND error_code IN (${List.filled(codes.length, '?').join(',')}) AND EXISTS(SELECT 1 FROM memberships m WHERE m.media_id=metadata_queue.media_id)",
      [DateTime.now().millisecondsSinceEpoch, ...codes],
    );
  }

  static void observe(Database db, String media, {bool refresh = false}) {
    db.execute(
      'INSERT OR IGNORE INTO metadata_queue(media_id) SELECT ? WHERE EXISTS(SELECT 1 FROM memberships WHERE media_id=?)',
      [media, media],
    );
    if (refresh) {
      db.execute(
        "UPDATE metadata_queue SET state='queued',phase=0,attempts=0,next_at=0,error_code=NULL WHERE media_id=? AND state IN ('completed','unmatched','failed','skipped','waitingConfiguration')",
        [media],
      );
    }
  }

  static String fingerprint(Object input) =>
      sha256.convert(utf8.encode(jsonEncode(input))).toString();
  T _transaction<T>(T Function() action) {
    if (!db.autocommit) return action();
    db.execute('BEGIN IMMEDIATE');
    try {
      final value = action();
      db.execute('COMMIT');
      return value;
    } catch (_) {
      db.execute('ROLLBACK');
      rethrow;
    }
  }

  int reconcile(
    Map<String, String> inputs, {
    bool full = true,
    Set<String> removed = const {},
  }) => _transaction(() {
    var added = 0;
    // Removed items stay in the library DB for playback history but leave work.
    db.execute(
      "UPDATE metadata_queue SET state='cancelled',lease_owner=NULL,lease_until=NULL WHERE ${full ? '' : 'media_id IN (SELECT value FROM json_each(?)) AND '}state<>'cancelled' AND NOT EXISTS(SELECT 1 FROM memberships m WHERE m.media_id=metadata_queue.media_id)",
      full ? [] : [jsonEncode(removed.toList())],
    );
    db.execute(
      "UPDATE metadata_queue SET state='queued',lease_owner=NULL,lease_until=NULL,error_code='interrupted' WHERE state='running' AND lease_until<=?",
      [now],
    );
    final previous = {
      for (final row in db.select(
        'SELECT q.*,s.association FROM metadata_queue q LEFT JOIN metadata_state s ON s.media_id=q.media_id WHERE q.media_id IN (SELECT value FROM json_each(?))',
        [jsonEncode(inputs.keys.toList())],
      ))
        row['media_id'] as String: row,
    };
    for (final entry in inputs.entries) {
      final old = previous[entry.key];
      final reset =
          old == null ||
          old['input_key'] != entry.value ||
          old['state'] == 'cancelled';
      if (reset) {
        db.execute(
          '''INSERT INTO metadata_queue(media_id,input_key,updated_at) VALUES (?,?,?)
          ON CONFLICT(media_id) DO UPDATE SET input_key=excluded.input_key,state='queued',phase=0,
          attempts=0,next_at=0,lease_owner=NULL,lease_until=NULL,job_id=NULL,error_code=NULL,updated_at=excluded.updated_at''',
          [entry.key, entry.value, now],
        );
        added++;
      } else if (old['state'] == 'completed' && old['association'] == null) {
        // Explicit reset matching invalidates an otherwise completed item.
        retry(entry.key);
        added++;
      } else if (old['state'] == 'awaitingSelection') {
        final latest = db.select(
          'SELECT stage,updated_at FROM metadata_jobs WHERE media_id=? ORDER BY updated_at DESC,rowid DESC LIMIT 1',
          [entry.key],
        ).firstOrNull;
        if (latest?['stage'] == 'completed' &&
            (latest!['updated_at'] as int) >= (old['updated_at'] as int)) {
          // Manual confirmation resolves ambiguity; finish image caching using
          // that selected identity instead of leaving a stale "waiting" badge.
          db.execute(
            "UPDATE metadata_queue SET state='queued',phase=1,attempts=0,next_at=0,error_code=NULL WHERE media_id=?",
            [entry.key],
          );
          added++;
        }
      }
    }
    // Eligibility follows changed file inputs, rather than sweeping the
    // remaining queue before every claim. Claim retains a legacy safety check.
    db.execute(
      "UPDATE metadata_queue SET state='skipped',error_code='hiddenFile',updated_at=? WHERE state='queued' AND media_id IN (SELECT value FROM json_each(?)) AND EXISTS(SELECT 1 FROM resources r WHERE r.media_id=metadata_queue.media_id) AND NOT EXISTS(SELECT 1 FROM resources r WHERE r.media_id=metadata_queue.media_id AND substr(r.name,1,1)<>'.')",
      [now, jsonEncode(inputs.keys.toList())],
    );
    return added;
  });
  Row? claim(
    String owner, {
    bool allowOnline = true,
    Duration lease = const Duration(minutes: 12),
  }) => _transaction(() {
    db.execute(
      "UPDATE metadata_queue SET state='queued',lease_owner=NULL,lease_until=NULL,error_code='interrupted' WHERE state='running' AND lease_until<=?",
      [now],
    );
    Row? row;
    while (true) {
      row = db.select(
        "SELECT * FROM metadata_queue q INDEXED BY ${allowOnline ? 'metadata_queue_claim' : 'metadata_queue_claim_local'} WHERE state='queued' AND next_at<=? ${allowOnline ? '' : 'AND phase=0'} AND EXISTS(SELECT 1 FROM memberships m WHERE m.media_id=q.media_id) ORDER BY priority DESC,updated_at,media_id LIMIT 1",
        [now],
      ).firstOrNull;
      if (row == null) return null;
      final hidden = db.select(
        "SELECT COUNT(*) FROM resources WHERE media_id=? HAVING COUNT(*)>0 AND SUM(substr(name,1,1)<>'.')=0",
        [row['media_id']],
      ).isNotEmpty;
      if (!hidden) break;
      db.execute(
        "UPDATE metadata_queue SET state='skipped',error_code='hiddenFile',updated_at=? WHERE media_id=?",
        [now, row['media_id']],
      );
    }
    db.execute(
      "UPDATE metadata_queue SET state='running',lease_owner=?,lease_until=?,updated_at=? WHERE media_id=?",
      [owner, now + lease.inMilliseconds, now, row['media_id']],
    );
    return db.select('SELECT * FROM metadata_queue WHERE media_id=?', [
      row['media_id'],
    ]).single;
  });
  static int _lastBoost = 0;

  /// Marks not-yet-processed items as user-visible so [claim] serves them
  /// first. Earlier ids in [mediaIds] win, and later boosts beat earlier ones.
  /// Items that are running, finished or waiting on configuration are left
  /// alone, and retry back-off (`next_at`) is still honoured.
  int boost(List<String> mediaIds) {
    // Strictly increasing so two boosts inside one millisecond still order.
    final base = _lastBoost = max(now * 1000, _lastBoost + 1000);
    var changed = 0;
    for (var i = 0; i < mediaIds.length; i++) {
      db.execute(
        "UPDATE metadata_queue SET priority=? WHERE media_id=? AND state='queued'",
        [base + mediaIds.length - i, mediaIds[i]],
      );
      changed += db.updatedRows;
    }
    return changed;
  }

  bool owns(String media, String owner) => db.select(
    "SELECT 1 FROM metadata_queue q WHERE media_id=? AND state='running' AND lease_owner=? AND lease_until>? AND EXISTS(SELECT 1 FROM memberships m WHERE m.media_id=q.media_id)",
    [media, owner, now],
  ).isNotEmpty;
  bool finish(
    String media,
    String owner,
    String state, {
    String? error,
    String? job,
    int? phase,
    Duration? delay,
    bool retryable = false,
  }) {
    if (!owns(media, owner)) return false;
    final row = db.select('SELECT * FROM metadata_queue WHERE media_id=?', [
      media,
    ]).single;
    final previousAttempts = row['attempts'] as int;
    final attempts = state == 'completed'
        ? 0
        : min(1000000, previousAttempts + (retryable ? 1 : 0));
    final effectiveDelay =
        delay ??
        (retryable ? retryPolicy.delay(previousAttempts) : Duration.zero);
    db.execute(
      '''UPDATE metadata_queue SET state=?,phase=?,attempts=?,next_at=?,lease_owner=NULL,
      lease_until=NULL,error_code=?,job_id=COALESCE(?,job_id),updated_at=?,priority=? WHERE media_id=? AND lease_owner=?''',
      [
        state,
        phase ?? row['phase'],
        attempts,
        now + effectiveDelay.inMilliseconds,
        error,
        job,
        now,
        // A later phase of a boosted item stays ahead; finished items reset.
        state == 'queued' ? row['priority'] : 0,
        media,
        owner,
      ],
    );
    return db.updatedRows == 1;
  }

  void release(String owner) => db.execute(
    "UPDATE metadata_queue SET state=CASE WHEN EXISTS(SELECT 1 FROM memberships m WHERE m.media_id=metadata_queue.media_id) THEN 'queued' ELSE 'cancelled' END,lease_owner=NULL,lease_until=NULL,error_code='interrupted' WHERE state='running' AND lease_owner=?",
    [owner],
  );
  void retry(String media) => db.execute(
    "UPDATE metadata_queue SET state='queued',phase=0,attempts=0,next_at=0,lease_owner=NULL,lease_until=NULL,error_code=NULL,updated_at=? WHERE media_id=?",
    [now, media],
  );
  void retryBlocked() => db.execute(
    "UPDATE metadata_queue SET state='queued',attempts=0,next_at=0,error_code=NULL WHERE state IN ('waitingConfiguration','failed')",
  );
  bool pending({bool allowOnline = true}) => db.select(
    "SELECT 1 FROM metadata_queue WHERE state IN ('queued','running') AND (?=1 OR phase=0) LIMIT 1",
    [allowOnline ? 1 : 0],
  ).isNotEmpty;

  /// Unlike [pending], delayed work does not wake an empty foreground batch.
  bool ready({bool allowOnline = true}) => db.select(
    "SELECT 1 FROM metadata_queue WHERE (state='queued' AND next_at<=? OR state='running' AND lease_until<=?) AND (?=1 OR phase=0) AND EXISTS(SELECT 1 FROM memberships m WHERE m.media_id=metadata_queue.media_id) LIMIT 1",
    [now, now, allowOnline ? 1 : 0],
  ).isNotEmpty;

  /// Scraping progress for the UI. "Done" is every item the queue has finished
  /// with, including ones with no match; queued/running items and items blocked
  /// on configuration are not done. Cancelled (removed) items are not counted.
  ({int done, int total}) get progress {
    final row = db.select('''SELECT COUNT(*) AS total,
      COALESCE(SUM(state NOT IN ('queued','running','waitingConfiguration')),0) AS done
      FROM metadata_queue WHERE state<>'cancelled' ''').single;
    return (done: row['done'] as int, total: row['total'] as int);
  }

  /// [progress] limited to the media one file source (binding) found.
  ({int done, int total}) progressFor(String binding) {
    final row = db
        .select(
          '''SELECT COUNT(*) AS total,
      COALESCE(SUM(q.state NOT IN ('queued','running','waitingConfiguration')),0) AS done
      FROM metadata_queue q JOIN media_evidence e ON e.media_id=q.media_id
      WHERE e.file_source_id=? AND q.state<>'cancelled' ''',
          [binding],
        )
        .single;
    return (done: row['done'] as int, total: row['total'] as int);
  }

  Map<String, int> get counts => {
    for (final row in db.select(
      'SELECT state,COUNT(*) AS n FROM metadata_queue GROUP BY state',
    ))
      row['state'] as String: row['n'] as int,
  };
  Row? item(String media) => db.select(
    'SELECT * FROM metadata_queue WHERE media_id=?',
    [media],
  ).firstOrNull;
}
