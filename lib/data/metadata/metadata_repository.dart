import 'dart:convert';
import 'dart:ui' show Locale, PlatformDispatcher;

import 'package:crypto/crypto.dart';

import 'package:sqlite3/sqlite3.dart';

import '../../core/capabilities/metadata_capability.dart';
import '../../core/capabilities/source_capability.dart';
import '../configuration/configuration_database.dart';
import '../library/library_search_index.dart';
import '../library/library_version_groups.dart';
import 'metadata_queue.dart';
import '../../l10n/l10n.dart';

/// Shares the media library database. Projection updates and job commits are a
/// single transaction; resources and playback progress are never rewritten.
class MetadataRepository {
  Map<String, dynamic> Function(String media)? sharedOverrides;
  MetadataRepository(this.db, {this.configuration, this.onChanged});
  final void Function()? onChanged;
  final Database db;

  /// `configuration.sqlite3`, where the user's metadata settings (TMDB
  /// language, provider revision) live; null for schema-only use.
  final Database? configuration;

  /// Namespace of the metadata settings in configuration.sqlite3.
  static const settingsNamespace = 'metadata';
  void migrate() {
    db.execute(
      '''CREATE TABLE IF NOT EXISTS metadata_state (
      media_id TEXT PRIMARY KEY REFERENCES media(id), revision INTEGER NOT NULL DEFAULT 0,
      fallback_title TEXT NOT NULL, association TEXT, confirmed INTEGER NOT NULL DEFAULT 0)''',
    );
    db.execute('''CREATE TABLE IF NOT EXISTS metadata_observations (
      media_id TEXT NOT NULL REFERENCES media(id), source_key TEXT NOT NULL,
      authority INTEGER NOT NULL, record TEXT NOT NULL, fetched_at INTEGER NOT NULL,
      missing INTEGER NOT NULL DEFAULT 0, PRIMARY KEY(media_id,source_key))''');
    db.execute('''CREATE TABLE IF NOT EXISTS metadata_overrides (
      media_id TEXT NOT NULL REFERENCES media(id), field TEXT NOT NULL, value TEXT NOT NULL,
      updated_at INTEGER NOT NULL, PRIMARY KEY(media_id,field))''');
    db.execute(
      '''CREATE TABLE IF NOT EXISTS metadata_projection (
      media_id TEXT PRIMARY KEY REFERENCES media(id), fields TEXT NOT NULL, provenance TEXT NOT NULL)''',
    );
    db.execute('''CREATE TABLE IF NOT EXISTS metadata_jobs (
      id TEXT PRIMARY KEY, media_id TEXT NOT NULL REFERENCES media(id), stage TEXT NOT NULL,
      revision INTEGER NOT NULL, input TEXT NOT NULL, candidates TEXT NOT NULL DEFAULT '[]',
      error_code TEXT, updated_at INTEGER NOT NULL)''');
    db.execute('''CREATE TABLE IF NOT EXISTS metadata_history (
      operation_id TEXT PRIMARY KEY, media_id TEXT NOT NULL REFERENCES media(id),
      previous TEXT, current TEXT, changed_at INTEGER NOT NULL)''');
    db.execute('''CREATE TABLE IF NOT EXISTS artwork_selections (
      media_id TEXT NOT NULL REFERENCES media(id), type TEXT NOT NULL, descriptor TEXT NOT NULL,
      locked INTEGER NOT NULL, PRIMARY KEY(media_id,type))''');
    db.execute('''CREATE TABLE IF NOT EXISTS metadata_containers (
      scope TEXT PRIMARY KEY, media_id TEXT NOT NULL REFERENCES media(id))''');
    db.execute('''CREATE TABLE IF NOT EXISTS metadata_relations (
      parent_id TEXT NOT NULL REFERENCES media(id), child_id TEXT PRIMARY KEY REFERENCES media(id),
      CHECK(parent_id<>child_id))''');
    db.execute(
      'CREATE INDEX IF NOT EXISTS metadata_relations_parent ON metadata_relations(parent_id)',
    );
    // "Latest job of a media" runs per item in queue reconcile (on resume and
    // every poll, on the UI isolate); without it each lookup scans the table.
    db.execute(
      'CREATE INDEX IF NOT EXISTS metadata_jobs_media ON metadata_jobs(media_id,updated_at)',
    );
    db.execute(
      'INSERT OR IGNORE INTO metadata_state(media_id,fallback_title) SELECT id,title FROM media',
    );
  }

  /// Only materializes confirmed ancestors of an owned item, never the full
  /// provider catalogue. Scope prevents merging media across source instances.
  void attachHierarchy(
    String media,
    List<({String scope, MetadataRecord record})> ancestors, {
    required String operationId,
  }) {
    String? parent;
    for (var index = 0; index < ancestors.length; index++) {
      final entry = ancestors[index];
      final id = 'metadata:${sha256.convert(utf8.encode(entry.scope))}';
      db.execute('INSERT OR IGNORE INTO media(id,title) VALUES (?,?)', [
        id,
        entry.record.title,
      ]);
      if (db.updatedRows > 0) {
        LibrarySearchIndex.upsert(db, id, entry.record.title);
      }
      db.execute('INSERT OR IGNORE INTO metadata_containers VALUES (?,?)', [
        entry.scope,
        id,
      ]);
      ensure(id);
      final selected = association(id);
      if (selected != null &&
          !compatible(entry.record, selected) &&
          confirmed(id)) {
        throw PluginException(
          'identityConflict',
          appStrings.errSeriesIdentityConflict,
        );
      }
      final online = const {
        'tmdb',
        'bangumi',
      }.contains(entry.record.ref.provider);
      apply(
        id,
        entry.record,
        sourceKey: entry.scope,
        authority: online ? 100 : 200,
        expectedRevision: revision(id),
        operationId: '$operationId:ancestor:$index',
        select: true,
        selectedRef: online
            ? entry.record.ref
            : entry.record.externalIds.firstOrNull ?? entry.record.ref,
        userConfirmed: confirmed(id),
      );
      db.execute(
        '''INSERT OR IGNORE INTO memberships SELECT ?,added_at FROM memberships
        WHERE media_id=? AND NOT EXISTS (SELECT 1 FROM ignored i WHERE i.media_id=?)''',
        [id, media, id],
      );
      MetadataQueue.observe(db, id);
      if (parent != null) {
        db.execute(
          'INSERT INTO metadata_relations VALUES (?,?) ON CONFLICT(child_id) DO UPDATE SET parent_id=excluded.parent_id',
          [parent, id],
        );
      }
      parent = id;
    }
    if (parent != null) {
      db.execute(
        'INSERT INTO metadata_relations VALUES (?,?) ON CONFLICT(child_id) DO UPDATE SET parent_id=excluded.parent_id',
        [parent, media],
      );
    }
  }

  void recover() => db.execute(
    "UPDATE metadata_jobs SET stage='cancelled',error_code='interrupted' WHERE stage IN ('queued','collecting','searching','fetching','applying') AND NOT EXISTS(SELECT 1 FROM metadata_queue q WHERE q.media_id=metadata_jobs.media_id AND q.state='running' AND q.lease_until>unixepoch('now')*1000)",
  );
  int get _now => DateTime.now().millisecondsSinceEpoch;
  void ensure(String media) => db.execute(
    'INSERT OR IGNORE INTO metadata_state(media_id,fallback_title) SELECT id,title FROM media WHERE id=?',
    [media],
  );

  /// The metadata state row of [media], or its defaults while none was
  /// written: reading never writes, so pages can read on any connection.
  /// Throws for media that does not exist.
  Map<String, Object?> _state(String media) {
    final row = db.select(
      'SELECT revision,association,confirmed FROM metadata_state WHERE media_id=?',
      [media],
    ).firstOrNull;
    if (row != null) return row;
    if (db.select('SELECT 1 FROM media WHERE id=?', [media]).isEmpty) {
      throw StateError('No media $media');
    }
    return const {'revision': 0, 'association': null, 'confirmed': 0};
  }

  int revision(String media) => _state(media)['revision'] as int;

  /// Validates [expected] before a write, creating the state row it updates.
  void check(String media, int expected) {
    ensure(media);
    if (revision(media) != expected) {
      throw PluginException('conflict', appStrings.errInfoChangedReload);
    }
  }

  void _bump(String media) {
    ensure(media);
    db.execute(
      'UPDATE metadata_state SET revision=revision+1 WHERE media_id=?',
      [media],
    );
  }

  MetadataRef? association(String media) {
    final raw =
        db.select('SELECT association FROM metadata_state WHERE media_id=?', [
              media,
            ]).firstOrNull?['association']
            as String?;
    return raw == null
        ? null
        : MetadataRef.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  bool confirmed(String media) =>
      db.select('SELECT confirmed FROM metadata_state WHERE media_id=?', [
        media,
      ]).firstOrNull?['confirmed'] ==
      1;

  Map<String, dynamic> fields(String media) {
    final r = db.select(
      'SELECT fields FROM metadata_projection WHERE media_id=?',
      [media],
    ).firstOrNull;
    final result = r == null
        ? {
            'title':
                db.select('SELECT title FROM media WHERE id=?', [
                  media,
                ]).firstOrNull?['title'] ??
                '',
          }
        : jsonDecode(r['fields'] as String) as Map<String, dynamic>;
    return applySharedFields(media, result);
  }

  Map<String, dynamic> applySharedFields(
    String media,
    Map<String, dynamic> result,
  ) {
    final shared = sharedOverrides?.call(media) ?? {};
    for (final key in ['title', 'overview', 'year']) {
      if (shared.containsKey(key)) result[key] = shared[key];
    }
    return result;
  }

  Map<String, dynamic> provenance(String media) {
    final r = db.select(
      'SELECT provenance FROM metadata_projection WHERE media_id=?',
      [media],
    ).firstOrNull;
    return r == null
        ? {}
        : jsonDecode(r['provenance'] as String) as Map<String, dynamic>;
  }

  Set<String> lockedFields(String media) => db
      .select('SELECT field FROM metadata_overrides WHERE media_id=?', [media])
      .map((r) => r['field'] as String)
      .toSet();
  List<MetadataRecord> observations(String media) => db
      .select(
        'SELECT record FROM metadata_observations WHERE media_id=? ORDER BY authority DESC,fetched_at DESC',
        [media],
      )
      .map(
        (r) => MetadataRecord.fromJson(
          jsonDecode(r['record'] as String) as Map<String, dynamic>,
        ),
      )
      .toList();
  bool compatible(MetadataRecord record, MetadataRef selected) =>
      record.ref.key == selected.key ||
      record.externalIds.any((e) => e.key == selected.key);

  /// Must be called inside the library's transaction.
  bool apply(
    String media,
    MetadataRecord record, {
    required String sourceKey,
    required int authority,
    required int expectedRevision,
    required String operationId,
    bool select = false,
    bool userConfirmed = false,
    MetadataRef? selectedRef,
  }) {
    if (db.select(
      'SELECT operation_id FROM metadata_history WHERE operation_id=?',
      [operationId],
    ).isNotEmpty) {
      return false;
    }
    check(media, expectedRevision);
    final old = association(media);
    final oldConfirmed = confirmed(media);
    var selected = old;
    if (select) {
      selected = selectedRef ?? record.ref;
      db.execute(
        'UPDATE metadata_state SET association=?,confirmed=? WHERE media_id=?',
        [jsonEncode(selected.toJson()), userConfirmed ? 1 : 0, media],
      );
    }
    if (selected != null && !compatible(record, selected)) {
      throw PluginException('identityConflict', appStrings.errWorkIdConflict);
    }
    // Empty fields in refresh do not delete existing valid data.
    final prior = db.select(
      'SELECT record,missing FROM metadata_observations WHERE media_id=? AND source_key=?',
      [media, sourceKey],
    ).firstOrNull;
    if (prior != null) {
      final previous = MetadataRecord.fromJson(
        jsonDecode(prior['record'] as String) as Map<String, dynamic>,
      );
      if (previous.ref.key == record.ref.key ||
          (selected != null && compatible(previous, selected))) {
        final merged = {...previous.fields};
        for (final f in record.fields.entries) {
          if (f.value != null &&
              f.value != '' &&
              !(f.value is List && (f.value as List).isEmpty)) {
            merged[f.key] = f.value;
          }
        }
        record = MetadataRecord(
          ref: record.ref,
          fields: merged,
          language: record.language,
          externalIds: record.externalIds.isEmpty
              ? previous.externalIds
              : record.externalIds,
          artwork: record.artwork.isEmpty ? previous.artwork : record.artwork,
          children: record.children,
          warnings: record.warnings,
          contentRevision: record.contentRevision,
        );
      }
    }
    if (prior != null &&
        prior['missing'] == 0 &&
        prior['record'] == jsonEncode(record.toJson()) &&
        old?.key == selected?.key &&
        (!select || oldConfirmed == userConfirmed)) {
      return false;
    }
    db.execute(
      '''INSERT INTO metadata_observations VALUES (?,?,?,?,?,0)
      ON CONFLICT(media_id,source_key) DO UPDATE SET authority=excluded.authority,
      record=excluded.record,fetched_at=excluded.fetched_at,missing=0''',
      [media, sourceKey, authority, jsonEncode(record.toJson()), _now],
    );
    db.execute('INSERT INTO metadata_history VALUES (?,?,?,?,?)', [
      operationId,
      media,
      old == null ? null : jsonEncode(old.toJson()),
      selected == null ? null : jsonEncode(selected.toJson()),
      _now,
    ]);
    _bump(media);
    rebuild(media);
    return true;
  }

  void rebuild(String media) {
    ensure(media);
    final selected = association(media);
    final fields = <String, dynamic>{};
    final provenance = <String, dynamic>{};
    // Fill high-priority valid fields first, then fallback to lower-priority.
    for (final row in db.select(
      'SELECT * FROM metadata_observations WHERE media_id=? ORDER BY authority DESC,fetched_at DESC',
      [media],
    )) {
      final record = MetadataRecord.fromJson(
        jsonDecode(row['record'] as String) as Map<String, dynamic>,
      );
      if (selected != null && !compatible(record, selected)) continue;
      for (final entry in record.fields.entries) {
        if (entry.value == null ||
            entry.value == '' ||
            entry.value is List && (entry.value as List).isEmpty) {
          continue;
        }
        if (entry.key == 'ratings' &&
            fields['ratings'] is Map &&
            entry.value is Map) {
          fields['ratings'] = {
            ...entry.value as Map,
            ...fields['ratings'] as Map,
          };
        } else if (!fields.containsKey(entry.key)) {
          fields[entry.key] = entry.value;
          provenance[entry.key] = {
            'source': row['source_key'],
            'language': record.language,
            'missing': row['missing'] == 1,
          };
        }
      }
    }
    fields['title'] ??= db.select(
      'SELECT fallback_title FROM metadata_state WHERE media_id=?',
      [media],
    ).single['fallback_title'];
    provenance['title'] ??= {'source': 'filename', 'language': 'und'};
    for (final row in db.select(
      'SELECT * FROM metadata_overrides WHERE media_id=?',
      [media],
    )) {
      fields[row['field'] as String] = jsonDecode(row['value'] as String);
      provenance[row['field'] as String] = {'source': 'user', 'locked': true};
    }
    db.execute(
      'INSERT INTO metadata_projection VALUES (?,?,?) ON CONFLICT(media_id) DO UPDATE SET fields=excluded.fields,provenance=excluded.provenance',
      [media, jsonEncode(fields), jsonEncode(provenance)],
    );
    db.execute('UPDATE media SET title=? WHERE id=?', [fields['title'], media]);
    if (fields['title'] case final String updatedTitle) {
      LibrarySearchIndex.upsert(db, media, updatedTitle);
    }
    // Auto selection follows the current work; explicit poster locks survive.
    final artwork = artworkCandidates(media);
    for (final type in ['poster', 'backdrop', 'thumbnail']) {
      final chosen = artwork.where((a) => a.type == type).firstOrNull;
      final locked =
          db.select(
            'SELECT locked FROM artwork_selections WHERE media_id=? AND type=?',
            [media, type],
          ).firstOrNull?['locked'] ==
          1;
      if (!locked) {
        db.execute(
          'DELETE FROM artwork_selections WHERE media_id=? AND type=?',
          [media, type],
        );
        if (chosen != null) {
          db.execute('INSERT INTO artwork_selections VALUES (?,?,?,0)', [
            media,
            type,
            jsonEncode(chosen.toJson()),
          ]);
        }
      }
    }
    LibraryVersionGroups.refresh(db, media);
    if (!_bulk) onChanged?.call();
  }

  /// Set while [clearScraped] rebuilds every item, so listeners get one
  /// notification at the end instead of one per item.
  bool _bulk = false;

  void overrideField(
    String media,
    String field,
    dynamic value, {
    required int expectedRevision,
  }) {
    check(media, expectedRevision);
    if (![
          'title',
          'originalTitle',
          'overview',
          'year',
          'genres',
        ].contains(field) ||
        (value != null &&
            (jsonEncode(value).length > 32768 ||
                (['title', 'originalTitle', 'overview'].contains(field) &&
                    value is! String) ||
                (field == 'title' && (value as String).trim().isEmpty) ||
                (field == 'year' && value is! int) ||
                (field == 'genres' && value is! List)))) {
      throw PluginException('invalidInput', appStrings.errInvalidFieldValue);
    }
    if (value == null) {
      db.execute(
        'DELETE FROM metadata_overrides WHERE media_id=? AND field=?',
        [media, field],
      );
    } else {
      db.execute(
        'INSERT INTO metadata_overrides VALUES (?,?,?,?) ON CONFLICT(media_id,field) DO UPDATE SET value=excluded.value,updated_at=excluded.updated_at',
        [media, field, jsonEncode(value), _now],
      );
    }
    _bump(media);
    rebuild(media);
  }

  /// Pictures of [media], the preferred ones first. Those the user keeps beside
  /// the file belong to it whatever it was matched with, and come before those
  /// of an online catalog.
  List<ArtworkDescriptor> artworkCandidates(String media) {
    bool online(MetadataRecord record) =>
        const {'tmdb', 'bangumi'}.contains(record.ref.provider);
    final selected = association(media);
    final records = observations(media);
    final result = <ArtworkDescriptor>[];
    for (final record in [
      ...records.where((r) => !online(r)),
      ...records.where(online),
    ]) {
      if (selected != null &&
          !record.ref.provider.startsWith('local:') &&
          !compatible(record, selected)) {
        continue;
      }
      for (final a in record.artwork) {
        if (!result.any((e) => e.id == a.id)) result.add(a);
      }
    }
    return result;
  }

  List<ArtworkDescriptor> get retainedArtwork => db
      .select('SELECT descriptor FROM artwork_selections WHERE locked=1')
      .map(
        (r) => ArtworkDescriptor.fromJson(
          jsonDecode(r['descriptor'] as String) as Map<String, dynamic>,
        ),
      )
      .toList();

  ArtworkDescriptor? selectedArtwork(
    String media, {
    String type = 'poster',
    String? snapshot,
    bool fromSnapshot = false,
  }) {
    final shared = sharedOverrides?.call(media)[type];
    if (shared is Map &&
        shared['provider'] == 'tmdb' &&
        shared['key'] is String) {
      final key = shared['key'] as String;
      if (RegExp(r'^/[A-Za-z0-9._/-]+$').hasMatch(key) && !key.contains('..')) {
        return ArtworkDescriptor(
          id: 'tmdb:$type:$key',
          type: type,
          remote: Uri.parse('https://image.tmdb.org/t/p/original$key'),
        );
      }
    }
    if (fromSnapshot) {
      return snapshot == null
          ? null
          : ArtworkDescriptor.fromJson(
              jsonDecode(snapshot) as Map<String, dynamic>,
            );
    }
    final row = db.select(
      'SELECT descriptor FROM artwork_selections WHERE media_id=? AND type=?',
      [media, type],
    ).firstOrNull;
    return row == null
        ? null
        : ArtworkDescriptor.fromJson(
            jsonDecode(row['descriptor'] as String) as Map<String, dynamic>,
          );
  }

  ArtworkDescriptor? displayArtwork(String media) =>
      selectedArtwork(media) ??
      selectedArtwork(media, type: 'thumbnail') ??
      selectedArtwork(media, type: 'backdrop');

  bool artworkLocked(String media, {String type = 'poster'}) =>
      db.select(
        'SELECT locked FROM artwork_selections WHERE media_id=? AND type=?',
        [media, type],
      ).firstOrNull?['locked'] ==
      1;
  void unlockArtwork(
    String media, {
    String type = 'poster',
    required int expectedRevision,
  }) {
    check(media, expectedRevision);
    db.execute(
      'UPDATE artwork_selections SET locked=0 WHERE media_id=? AND type=?',
      [media, type],
    );
    _bump(media);
    rebuild(media);
  }

  void selectArtwork(
    String media,
    ArtworkDescriptor artwork, {
    required int expectedRevision,
    bool locked = true,
  }) {
    check(media, expectedRevision);
    if (!artworkCandidates(media).any((a) => a.id == artwork.id)) {
      throw PluginException('invalidInput', appStrings.errPosterNotThisWork);
    }
    db.execute(
      'INSERT INTO artwork_selections VALUES (?,?,?,?) ON CONFLICT(media_id,type) DO UPDATE SET descriptor=excluded.descriptor,locked=excluded.locked',
      [media, artwork.type, jsonEncode(artwork.toJson()), locked ? 1 : 0],
    );
    _bump(media);
    onChanged?.call();
  }

  void reset(
    String media, {
    required int expectedRevision,
    required String operationId,
  }) {
    check(media, expectedRevision);
    final old = association(media);
    db.execute('INSERT INTO metadata_history VALUES (?,?,?,?,?)', [
      operationId,
      media,
      old == null ? null : jsonEncode(old.toJson()),
      null,
      _now,
    ]);
    db.execute(
      'UPDATE metadata_state SET association=NULL,confirmed=0 WHERE media_id=?',
      [media],
    );
    db.execute('DELETE FROM metadata_observations WHERE media_id=?', [media]);
    db.execute('DELETE FROM metadata_relations WHERE child_id=?', [media]);
    db.execute('DELETE FROM artwork_selections WHERE media_id=? AND locked=0', [
      media,
    ]);
    MetadataQueue(db).retry(media);
    _bump(media);
    rebuild(media);
  }

  void markMissing(String media, String sourceKey) {
    db.execute(
      'UPDATE metadata_observations SET missing=1 WHERE media_id=? AND source_key=?',
      [media, sourceKey],
    );
    rebuild(media);
  }

  // Scraped data is everything fetched from TMDB or NFO files. Data that came
  // from a media server scan (`server:` keys) and user overrides are kept.
  static const _scraped = "source_key NOT LIKE 'server:%'";

  /// What [clearScraped] would remove: the number of media with scraped data
  /// and the approximate bytes of scraped records stored in the database.
  ({int media, int bytes}) scrapedStats() {
    final row = db.select(
      '''SELECT
      (SELECT COUNT(DISTINCT media_id) FROM metadata_observations WHERE $_scraped) AS media,
      COALESCE((SELECT SUM(length(record)) FROM metadata_observations WHERE $_scraped),0)
      + COALESCE((SELECT SUM(length(input)+length(candidates)) FROM metadata_jobs),0)
      + COALESCE((SELECT SUM(COALESCE(length(previous),0)+COALESCE(length(current),0)) FROM metadata_history),0)
      + COALESCE((SELECT SUM(length(descriptor)) FROM artwork_selections
          WHERE json_extract(descriptor,'\$.id') NOT LIKE 'server:%'),0) AS bytes''',
    ).single;
    return (media: row['media'] as int, bytes: row['bytes'] as int);
  }

  /// Returns every item to its unscraped state: scraped observations, matches,
  /// jobs, history, scraped artwork choices and the series/season groups built
  /// from TMDB are removed, and every item is queued for scraping again.
  /// Files, playback progress, server metadata and manual edits are untouched.
  void clearScraped() {
    clearScrapedRows();
    vacuum();
    onChanged?.call();
  }

  /// [clearScraped] without reclaiming space, inside the caller's
  /// transaction when one is open. Without [rebuild] the projections are
  /// left for [rebuildBatch], so no single transaction grows with the
  /// library.
  void clearScrapedRows({bool rebuild = true}) {
    final own = db.autocommit;
    if (own) db.execute('BEGIN IMMEDIATE');
    try {
      // Series/season rows that exist only because TMDB grouped episodes.
      db.execute(
        'CREATE TEMP TABLE IF NOT EXISTS cleared_containers(id TEXT PRIMARY KEY)',
      );
      db.execute('DELETE FROM cleared_containers');
      db.execute(
        '''INSERT OR IGNORE INTO cleared_containers
        SELECT media_id FROM metadata_containers c
        WHERE NOT EXISTS (SELECT 1 FROM resources r WHERE r.media_id=c.media_id)
          AND NOT EXISTS (SELECT 1 FROM source_media s WHERE s.media_id=c.media_id)''',
      );
      db.execute('DELETE FROM metadata_relations');
      db.execute('DELETE FROM metadata_containers');
      for (final table in const [
        'memberships',
        'ignored',
        'media_evidence',
        'metadata_queue',
        'metadata_observations',
        'metadata_overrides',
        'metadata_projection',
        'metadata_jobs',
        'metadata_history',
        'artwork_selections',
        'metadata_state',
        'library_movie_versions',
      ]) {
        db.execute(
          'DELETE FROM $table WHERE media_id IN (SELECT id FROM cleared_containers)',
        );
      }
      db.execute(
        'DELETE FROM media WHERE id IN (SELECT id FROM cleared_containers)',
      );
      db.execute('DROP TABLE cleared_containers');

      db.execute('DELETE FROM metadata_jobs');
      db.execute('DELETE FROM metadata_history');
      db.execute('DELETE FROM metadata_observations WHERE $_scraped');
      db.execute(
        "DELETE FROM artwork_selections WHERE json_extract(descriptor,'\$.id') NOT LIKE 'server:%'",
      );
      db.execute(
        "UPDATE metadata_state SET association=NULL,confirmed=0 WHERE association IS NOT NULL AND json_extract(association,'\$.provider') NOT LIKE 'server:%'",
      );
      db.execute(
        'DELETE FROM library_movie_versions WHERE media_id IN (SELECT media_id FROM metadata_state WHERE association IS NULL)',
      );
      // Invalidates any job still in flight: its commit fails the revision check.
      db.execute('UPDATE metadata_state SET revision=revision+1');
      db.execute(
        "UPDATE metadata_queue SET state='queued',phase=0,attempts=0,next_at=0,error_code=NULL,job_id=NULL,lease_owner=NULL,lease_until=NULL,input_key=''",
      );
      if (rebuild) {
        _bulk = true;
        for (final row in db.select('SELECT media_id FROM metadata_state')) {
          this.rebuild(row['media_id'] as String);
        }
      }
      if (own) db.execute('COMMIT');
    } catch (_) {
      if (own) db.execute('ROLLBACK');
      rethrow;
    } finally {
      _bulk = false;
    }
  }

  /// Rebuilds the projections of up to [limit] media after [after], in
  /// media id order; returns the last one, or null when none was left.
  String? rebuildBatch(String after, {int limit = 500}) {
    final ids = [
      for (final row in db.select(
        'SELECT media_id FROM metadata_state WHERE media_id>? ORDER BY media_id LIMIT ?',
        [after, limit],
      ))
        row['media_id'] as String,
    ];
    _bulk = true;
    try {
      ids.forEach(rebuild);
    } finally {
      _bulk = false;
    }
    return ids.length < limit ? null : ids.last;
  }

  /// Reclaims freed pages; the file only shrinks after a VACUUM. Runs
  /// outside any transaction.
  void vacuum() {
    try {
      db.execute('VACUUM');
    } catch (_) {}
  }

  Database get _configuration =>
      configuration ?? (throw StateError('metadata settings unavailable'));

  String setting(String key, {String fallback = ''}) =>
      ConfigurationDatabase.readSetting(_configuration, settingsNamespace, key)
          as String? ??
      fallback;

  /// Setting with the App's UI language, saved by the App so background work
  /// (another isolate) fetches in the same language.
  static const uiLanguageKey = 'uiLanguage';

  /// TMDB language used when fetching metadata for the UI locale.
  static String tmdbLanguageFor(Locale locale) => switch (locale.languageCode) {
    'zh' =>
      locale.scriptCode == 'Hant' ||
              (locale.scriptCode == null &&
                  const ['TW', 'HK', 'MO'].contains(locale.countryCode))
          ? 'zh-TW'
          : 'zh-CN',
    'es' => 'es-ES',
    'fr' => 'fr-FR',
    'de' => 'de-DE',
    'ja' => 'ja-JP',
    'pt' => 'pt-BR',
    'hi' => 'hi-IN',
    'ar' => 'ar-SA',
    'ru' => 'ru-RU',
    _ => 'en-US',
  };

  /// Language newly scraped metadata is fetched in: the App's UI language.
  /// Changing it leaves existing metadata as it is; only new scrapes and
  /// user-requested refreshes use the new language.
  String get language {
    final saved = setting(uiLanguageKey).trim();
    if (saved.isNotEmpty) return saved;
    return tmdbLanguageFor(PlatformDispatcher.instance.locale);
  }

  /// Saves the App's UI language for [language]; no-op when unchanged.
  void followUiLanguage(Locale locale) {
    final value = tmdbLanguageFor(locale);
    if (setting(uiLanguageKey) != value) setSetting(uiLanguageKey, value);
  }

  void setSetting(String key, String value) {
    ConfigurationDatabase.writeSetting(
      _configuration,
      settingsNamespace,
      key,
      value,
    );
    onChanged?.call();
  }

  /// Writes one provider configuration and notifies readers after it commits.
  void setSettings(Map<String, String> values) {
    final configuration = _configuration;
    configuration.execute('BEGIN IMMEDIATE');
    try {
      for (final entry in values.entries) {
        ConfigurationDatabase.writeSetting(
          configuration,
          settingsNamespace,
          entry.key,
          entry.value,
        );
      }
      configuration.execute('COMMIT');
    } catch (_) {
      configuration.execute('ROLLBACK');
      rethrow;
    }
    onChanged?.call();
  }

  String createJob(String media, Map<String, dynamic> input) {
    final id = '${DateTime.now().microsecondsSinceEpoch}-$media';
    db.execute(
      'INSERT INTO metadata_jobs(id,media_id,stage,revision,input,updated_at) VALUES (?,?,?,?,?,?)',
      [id, media, 'queued', revision(media), jsonEncode(input), _now],
    );
    return id;
  }

  Row job(String id) =>
      db.select('SELECT * FROM metadata_jobs WHERE id=?', [id]).single;
  Row? latestJob(String media) => db.select(
    'SELECT * FROM metadata_jobs WHERE media_id=? ORDER BY updated_at DESC,rowid DESC LIMIT 1',
    [media],
  ).firstOrNull;
  void stage(
    String id,
    String stage, {
    String? error,
    List<MetadataRecord>? candidates,
  }) {
    db.execute(
      'UPDATE metadata_jobs SET stage=?,error_code=?,updated_at=? WHERE id=?',
      [stage, error, _now, id],
    );
    if (candidates != null) {
      db.execute('UPDATE metadata_jobs SET candidates=? WHERE id=?', [
        jsonEncode(candidates.map((r) => r.toJson()).toList()),
        id,
      ]);
    }
  }
}
