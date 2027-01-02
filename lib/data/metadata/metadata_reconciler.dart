import 'dart:convert';

import 'package:sqlite3/sqlite3.dart';

import '../library/library_database.dart';
import 'auto_match_policy.dart';
import 'metadata_queue.dart';
import 'metadata_repository.dart';

/// Bounds allocations and writer leases even during a complete library rebuild.
abstract final class MetadataReconciler {
  static Future<int> run(
    Database db,
    Database config,
    Map<String, int> revisions,
    String rule, {
    bool full = true,
    bool yieldBatches = false,
    int batchSize = 200,
  }) async {
    final metadata = MetadataRepository(db, configuration: config);
    final language = metadata.setting('language'),
        tmdbRevision = metadata.setting('tmdbRevision');
    final globalAutoMatch = AutoMatchPolicy.globalEnabled(metadata);
    final disabledSources = AutoMatchPolicy.disabledSources(metadata);
    final disabledFileSources = AutoMatchPolicy.disabledFileSources(metadata);
    final retryRule = metadata.setting('nameRule') != rule;
    final queue = MetadataQueue(db);
    if (!globalAutoMatch) {
      LibraryDatabase.transaction(db, () {
        db.execute(
          "UPDATE metadata_queue SET state='cancelled',lease_owner=NULL,lease_until=NULL WHERE state IN ('queued','running','waitingConfiguration')",
        );
        db.execute('DELETE FROM metadata_dirty');
      });
      return 0;
    }
    var last = '', added = 0;
    while (true) {
      final count = LibraryDatabase.transaction(db, () {
        final ids = db
            .select(
              full
                  ? 'SELECT media_id FROM memberships WHERE media_id>? ORDER BY media_id LIMIT ?'
                  : 'SELECT media_id FROM metadata_dirty WHERE media_id>? ORDER BY media_id LIMIT ?',
              [last, batchSize],
            )
            .map((r) => r['media_id'] as String)
            .toList();
        if (ids.isEmpty) return 0;
        last = ids.last;
        final encoded = jsonEncode(ids);
        final members = db
            .select(
              'SELECT media_id FROM memberships WHERE media_id IN (SELECT value FROM json_each(?))',
              [encoded],
            )
            .map((r) => r['media_id'] as String)
            .toSet();
        final resources = <String, List<List<Object?>>>{};
        for (final row in db.select(
          'SELECT r.media_id,r.id,l.source,l.item,r.name FROM resources r JOIN resource_locators l ON l.resource_id=r.id WHERE r.media_id IN (SELECT value FROM json_each(?)) ORDER BY r.media_id,r.id,l.source,l.item',
          [encoded],
        )) {
          (resources[row['media_id'] as String] ??= []).add([
            row['id'],
            row['source'],
            row['item'],
            row['name'],
            revisions[row['source']],
          ]);
        }
        final allowedInputs = <String, String>{};
        final disallowedIds = <String>[];
        for (final id in members) {
          if (AutoMatchPolicy.isMediaAllowed(
            db,
            config,
            id,
            global: true,
            disabledSourceIds: disabledSources,
            disabledFileSourceIds: disabledFileSources,
          )) {
            allowedInputs[id] = MetadataQueue.fingerprint([
              resources[id] ?? const [],
              language,
              tmdbRevision,
            ]);
          } else {
            disallowedIds.add(id);
          }
        }
        if (retryRule) _releasePictureMatches(db, allowedInputs.keys);
        added += queue.reconcile(
          allowedInputs,
          full: false,
          removed: ids.toSet().difference(members),
        );
        if (disallowedIds.isNotEmpty) {
          db.execute(
            "UPDATE metadata_queue SET state='cancelled',lease_owner=NULL,lease_until=NULL WHERE media_id IN (SELECT value FROM json_each(?)) AND state IN ('queued','running','waitingConfiguration')",
            [jsonEncode(disallowedIds)],
          );
        }
        if (retryRule && allowedInputs.isNotEmpty) {
          db.execute(
            "UPDATE metadata_queue SET state='queued',phase=0,attempts=0,next_at=0,error_code=NULL,job_id=NULL,lease_owner=NULL,lease_until=NULL WHERE media_id IN (SELECT value FROM json_each(?)) AND state IN ('unmatched','awaitingSelection','failed') AND NOT EXISTS(SELECT 1 FROM metadata_state s WHERE s.media_id=metadata_queue.media_id AND s.association IS NOT NULL)",
            [jsonEncode(allowedInputs.keys.toList())],
          );
          added += db.updatedRows;
        }
        db.execute(
          'DELETE FROM metadata_dirty WHERE media_id IN (SELECT value FROM json_each(?))',
          [encoded],
        );
        return ids.length;
      });
      if (count == 0) break;
      if (yieldBatches) await Future<void>.delayed(Duration.zero);
    }
    // Removed memberships are not in the full cursor. Drain tombstones too.
    if (full) {
      added += await run(
        db,
        config,
        revisions,
        rule,
        full: false,
        yieldBatches: yieldBatches,
        batchSize: batchSize,
      );
    }
    if (retryRule) metadata.setSetting('nameRule', rule);
    return added;
  }

  /// Up to v1.2.9 a picture beside a film counted as its match, so it was never
  /// looked up. Without the match the queue takes it again; the picture stays.
  /// Episodes under a show of a tvshow.nfo keep theirs.
  static void _releasePictureMatches(Database db, Iterable<String> media) =>
      db.execute(
        "UPDATE metadata_state SET association=NULL WHERE media_id IN (SELECT value FROM json_each(?)) AND confirmed=0 AND json_extract(association,'\$.provider') LIKE 'local:%' AND NOT EXISTS(SELECT 1 FROM metadata_relations r WHERE r.child_id=metadata_state.media_id)",
        [jsonEncode(media.toList())],
      );
}
