import 'library_performance_schema.dart';
import 'library_search_text.dart';
import '../../core/models/media_age_rating.dart';
import '../../core/models/media_score.dart';
import '../storage/app_directories.dart';

import 'dart:convert';
import 'dart:io';

import 'package:sqlite3/sqlite3.dart';

import '../metadata/metadata_repository.dart';
import '../metadata/metadata_queue.dart';
import '../sources/source_state_store.dart';
import '../../l10n/l10n.dart';
import 'library_task_tables.dart';
import 'scan_status.dart';

/// `library.sqlite3`: what the App produces while it is used (scan results,
/// metadata, playback progress, tasks, conversations). It may grow large and
/// can be rebuilt; the user's configuration lives in `configuration.sqlite3`.
///
/// Owns the library file location, schema and crash recovery.
abstract final class LibraryDatabase {
  /// Version 5 upgrades additively. Unsupported older files stay untouched;
  /// they must be backed up and explicitly converted before opening.
  // Additive account tables retain layout version 5, allowing rollback to
  // existing binaries without making their library unreadable.
  static const version = 5;

  static Future<Database> open(String name) async {
    if (!RegExp(r'^[a-zA-Z0-9_-]+\.sqlite3$').hasMatch(name)) {
      throw ArgumentError('Invalid library database name');
    }
    final dir = await appSupportDirectory();
    await dir.create(recursive: true);
    return openPath('${dir.path}${Platform.pathSeparator}$name');
  }

  /// How long a connection waits for another connection's write lock.
  /// `busy_timeout` belongs to the connection, not the file: every
  /// connection must set it, or contention fails at once with
  /// `database is locked`.
  static const busyTimeout = Duration(seconds: 5);

  /// Opens a connection to an existing library file, ready to wait on locks.
  static Database openPath(
    String path, {
    OpenMode mode = OpenMode.readWriteCreate,
  }) {
    final db = sqlite3.open(path, mode: mode);
    configureConnection(db);
    return db;
  }

  /// Per-connection settings every library connection needs.
  static void configureConnection(Database db) =>
      db.execute('PRAGMA busy_timeout=${busyTimeout.inMilliseconds}');

  /// Registers `unicode_lower(text)`. SQLite's own `lower()` only folds ASCII,
  /// so Cyrillic, Greek or accented titles would match case-sensitively.
  /// Functions belong to the connection, not the file. Compare the result
  /// with text folded by [String.toLowerCase].
  static void registerFunctions(Database db) {
    db.createFunction(
      functionName: 'unicode_lower',
      argumentCount: const AllowedArgumentCount(1),
      deterministic: true,
      directOnly: true,
      function: (arguments) => switch (arguments.first) {
        final String text => text.toLowerCase(),
        final other => other,
      },
    );
    db.createFunction(
      functionName: 'age_group',
      argumentCount: const AllowedArgumentCount(1),
      deterministic: true,
      directOnly: true,
      function: (arguments) => switch (arguments.first) {
        final String rating => MediaAgeRating.groupOf(rating),
        _ => null,
      },
    );
    db.createFunction(
      functionName: 'score_group',
      argumentCount: const AllowedArgumentCount(1),
      deterministic: true,
      directOnly: true,
      function: (arguments) {
        final ratings = arguments.first;
        if (ratings is! String || !ratings.startsWith('{')) return null;
        final score = MediaScore.of(jsonDecode(ratings));
        return score == null ? null : MediaScore.groupOf(score);
      },
    );
    String? cachedRawQuery;
    ParsedSearchQuery? cachedParsedQuery;
    db.createFunction(
      functionName: 'search_match',
      argumentCount: const AllowedArgumentCount(7),
      deterministic: true,
      directOnly: true,
      function: (arguments) {
        final rawTitle = arguments[0];
        final rawQuery = arguments[5];
        if (rawTitle is! String || rawQuery is! String) return 0;
        final ParsedSearchQuery query;
        if (cachedRawQuery == rawQuery && cachedParsedQuery != null) {
          query = cachedParsedQuery!;
        } else {
          query = ParsedSearchQuery.parse(rawQuery);
          cachedRawQuery = rawQuery;
          cachedParsedQuery = query;
        }
        String normTitle;
        String pinyinFull;
        String pinyinInitials;
        if (arguments[1] is String &&
            arguments[2] is String &&
            arguments[3] is String) {
          normTitle = arguments[1] as String;
          pinyinFull = arguments[2] as String;
          pinyinInitials = arguments[3] as String;
        } else {
          final entry = LibrarySearchText.buildIndex(rawTitle);
          normTitle = entry.normTitle;
          pinyinFull = entry.pinyinFull;
          pinyinInitials = entry.pinyinInitials;
        }
        final year = arguments[4] is int ? arguments[4] as int : null;
        final allowFuzzy = arguments[6] == 1;
        return LibrarySearchText.matches(
              rawTitle: rawTitle,
              normTitle: normTitle,
              pinyinFull: pinyinFull,
              pinyinInitials: pinyinInitials,
              mediaYear: year,
              query: query,
              allowFuzzy: allowFuzzy,
            )
            ? 1
            : 0;
      },
    );
  }

  /// Runs [action] in a write transaction, or inside the one already open.
  static T transaction<T>(Database db, T Function() action) {
    if (!db.autocommit) return action();
    db.execute('BEGIN IMMEDIATE');
    try {
      final result = action();
      db.execute('COMMIT');
      return result;
    } catch (_) {
      db.execute('ROLLBACK');
      rethrow;
    }
  }

  /// Acquires the writer lock even when SQLite bypasses its busy handler.
  /// Only lock acquisition is retried; [action] and commit run once, without
  /// yielding while the transaction is open.
  static Future<T> transactionAsync<T>(Database db, T Function() action) async {
    if (!db.autocommit) return action();
    final waiting = Stopwatch()..start();
    while (true) {
      try {
        db.execute('BEGIN IMMEDIATE');
        break;
      } on SqliteException catch (error) {
        if (error.resultCode != SqlError.SQLITE_BUSY ||
            waiting.elapsed >= busyTimeout) {
          rethrow;
        }
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
    }
    try {
      final result = action();
      db.execute('COMMIT');
      return result;
    } catch (_) {
      if (!db.autocommit) db.execute('ROLLBACK');
      rethrow;
    }
  }

  static void _addColumn(Database db, String table, String name, String type) {
    if (db
        .select('PRAGMA table_info($table)')
        .every((c) => c['name'] != name)) {
      db.execute('ALTER TABLE $table ADD COLUMN $name $type');
    }
  }

  static void initialize(Database db, {bool recoverInterrupted = true}) {
    final current = db.select('PRAGMA user_version').first.values.first as int;
    if (current > version) throw StateError(appStrings.libraryDbTooNew);
    configureConnection(db);
    db.execute('PRAGMA journal_mode=WAL');
    if (current != 0 && current < 5) {
      throw StateError(appStrings.syncLegacyDatabase);
    }
    db.execute('PRAGMA foreign_keys=ON');
    db.execute('''CREATE TABLE IF NOT EXISTS media (
      id TEXT PRIMARY KEY, title TEXT NOT NULL)''');
    db.execute('''CREATE TABLE IF NOT EXISTS resources (
      id TEXT PRIMARY KEY, media_id TEXT NOT NULL REFERENCES media(id),
      source TEXT NOT NULL, item TEXT NOT NULL, name TEXT NOT NULL,
      size INTEGER, UNIQUE(source,item))''');
    // File size in bytes, to order versions; added to files of version 5
    // without rebuilding them. Filled in by the next scan.
    if (!db
        .select('PRAGMA table_info(resources)')
        .any((c) => c['name'] == 'size')) {
      db.execute('ALTER TABLE resources ADD COLUMN size INTEGER');
    }
    // Folder and file names for sources whose [item] is an opaque ID or that
    // show a file under another name; `item` tells the path otherwise.
    _addColumn(db, 'resources', 'path', 'TEXT');
    // The poster wall: media found by file sources or added by hand.
    db.execute(
      '''CREATE TABLE IF NOT EXISTS memberships (
      media_id TEXT PRIMARY KEY REFERENCES media(id), added_at INTEGER NOT NULL)''',
    );
    // Titles the user hid; scans do not bring them back.
    db.execute(
      'CREATE TABLE IF NOT EXISTS ignored (media_id TEXT PRIMARY KEY)',
    );
    // Titles used to be addable by hand; that entry point is gone.
    db.execute('DROP TABLE IF EXISTS manual_memberships');
    // Runtime state of each media source instance (applied configuration
    // revision, connection result), keyed by its id in
    // `plugin_instance_configs` of configuration.sqlite3; see SourceStateStore.
    SourceStateStore.ensureTable(db);
    LibraryTaskTables.ensure(db);
    db.execute(
      'CREATE TABLE IF NOT EXISTS scan_clocks(file_source_id TEXT PRIMARY KEY,operation_id TEXT NOT NULL,completed INTEGER NOT NULL)',
    );

    // Scan state of each file source. The file sources themselves (source,
    // folder, name, switch) are configuration: `file_sources` in
    // configuration.sqlite3. Rows below are keyed by its id, without a
    // foreign key across the two files; removing a file source clears them.
    db.execute(
      '''CREATE TABLE IF NOT EXISTS file_source_state (
      file_source_id TEXT PRIMARY KEY, status TEXT NOT NULL DEFAULT '待扫描', error TEXT)''',
    );
    db.execute(
      '''CREATE TABLE IF NOT EXISTS evidence (
      file_source_id TEXT NOT NULL,
      resource_id TEXT NOT NULL REFERENCES resources(id), seen TEXT NOT NULL,
      available INTEGER NOT NULL DEFAULT 1, PRIMARY KEY(file_source_id,resource_id))''',
    );
    db.execute(
      '''CREATE TABLE IF NOT EXISTS media_evidence (
      file_source_id TEXT NOT NULL,
      media_id TEXT NOT NULL REFERENCES media(id), PRIMARY KEY(file_source_id,media_id))''',
    );
    db.execute(
      '''CREATE TABLE IF NOT EXISTS scan_tasks (
      file_source_id TEXT PRIMARY KEY, batch TEXT NOT NULL, revision INTEGER NOT NULL)''',
    );
    db.execute('''CREATE TABLE IF NOT EXISTS scan_queue (
      file_source_id TEXT NOT NULL REFERENCES scan_tasks(file_source_id) ON DELETE CASCADE,
      node TEXT NOT NULL, offset INTEGER NOT NULL DEFAULT 0, done INTEGER NOT NULL DEFAULT 0,
      PRIMARY KEY(file_source_id,node))''');
    _addColumn(db, 'scan_queue', 'path', 'TEXT');
    // A folder the scan could not read: what it held is still there.
    _addColumn(db, 'scan_queue', 'skipped', 'INTEGER NOT NULL DEFAULT 0');
    // What a running scan has to remember of the pages it has read.
    db.execute('''CREATE TABLE IF NOT EXISTS scan_notes (
      file_source_id TEXT NOT NULL REFERENCES scan_tasks(file_source_id) ON DELETE CASCADE,
      node TEXT NOT NULL, offset INTEGER NOT NULL, note TEXT NOT NULL,
      PRIMARY KEY(file_source_id,node,offset))''');
    db.execute(
      '''CREATE TABLE IF NOT EXISTS local_identity (
      path TEXT PRIMARY KEY, resource_id TEXT NOT NULL REFERENCES resources(id))''',
    );
    db.execute('''CREATE TABLE IF NOT EXISTS progress (
      resource_id TEXT PRIMARY KEY REFERENCES resources(id), session TEXT NOT NULL,
      position INTEGER NOT NULL DEFAULT 0, duration INTEGER NOT NULL DEFAULT 0,
      updated_at INTEGER NOT NULL, completed INTEGER NOT NULL DEFAULT 0)''');
    // Account progress is independent of shared scan identities and has no
    // cascading FK: deleting a local scan scope must not erase watch history.
    db.execute("""CREATE TABLE IF NOT EXISTS account_progress (
      account_id TEXT NOT NULL,resource_id TEXT NOT NULL,session TEXT NOT NULL,
      position INTEGER NOT NULL DEFAULT 0,duration INTEGER NOT NULL DEFAULT 0,
      updated_at INTEGER NOT NULL,completed INTEGER NOT NULL DEFAULT 0,
      PRIMARY KEY(account_id,resource_id))""");
    db.execute("""CREATE TABLE IF NOT EXISTS account_subtitle_choices (
      account_id TEXT NOT NULL,resource_id TEXT NOT NULL,choice TEXT NOT NULL,
      updated_at INTEGER NOT NULL,PRIMARY KEY(account_id,resource_id))""");
    // The subtitle last chosen per file (JSON, see SubtitleChoice).
    db.execute('''CREATE TABLE IF NOT EXISTS subtitle_choices (
      resource_id TEXT PRIMARY KEY REFERENCES resources(id),
      choice TEXT NOT NULL, updated_at INTEGER NOT NULL)''');
    db.execute('''CREATE TABLE IF NOT EXISTS resource_locators (
      source TEXT NOT NULL, item TEXT NOT NULL, resource_id TEXT NOT NULL REFERENCES resources(id),
      PRIMARY KEY(source,item))''');
    db.execute('''CREATE TABLE IF NOT EXISTS source_media (
      source TEXT NOT NULL, source_key TEXT NOT NULL, media_id TEXT NOT NULL REFERENCES media(id),
      kind TEXT NOT NULL, parent_key TEXT, year INTEGER, season INTEGER, episode INTEGER,
      PRIMARY KEY(source,source_key))''');
    db.execute(
      'CREATE INDEX IF NOT EXISTS membership_order ON memberships(added_at DESC,media_id)',
    );
    db.execute(
      'CREATE INDEX IF NOT EXISTS locator_resource ON resource_locators(resource_id)',
    );
    db.execute(
      'CREATE INDEX IF NOT EXISTS resources_media ON resources(media_id)',
    );
    // Library visibility and version availability look up evidence by file.
    db.execute(
      'CREATE INDEX IF NOT EXISTS evidence_resource ON evidence(resource_id,available,file_source_id)',
    );
    // The composite primary key leads with another column, so the library
    // list's per-row EXISTS checks would build a temp index every query.
    db.execute(
      'CREATE INDEX IF NOT EXISTS media_evidence_media ON media_evidence(media_id)',
    );
    db.execute(
      'CREATE INDEX IF NOT EXISTS source_media_parent ON source_media(source,parent_key)',
    );
    db.execute(
      'CREATE INDEX IF NOT EXISTS source_media_media ON source_media(media_id)',
    );
    final metadata = MetadataRepository(db);
    transaction(db, () {
      metadata.migrate();
      MetadataQueue.migrate(db);
      db.execute('PRAGMA user_version=$version');
    });
    transaction(db, () => LibraryPerformanceSchema.initialize(db));
    if (recoverInterrupted) metadata.recover();
    // A crashed or interrupted scan must never reconcile missing observations.
    if (recoverInterrupted) {
      db.execute(
        'UPDATE file_source_state SET status=?, error=? WHERE status=?',
        [
          ScanStatus.interrupted,
          ScanStatus.legacyRescanError,
          ScanStatus.scanning,
        ],
      );
    }
  }
}
