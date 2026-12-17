import '../storage/app_directories.dart';

import 'dart:convert';
import 'dart:io';

import 'package:sqlite3/sqlite3.dart';

import '../../l10n/l10n.dart';

/// `configuration.sqlite3`: everything the user configured, and nothing the
/// App produces while it is used (that lives in `library.sqlite3`). It stays
/// small and is the only place configuration is kept.
///
/// Source credentials, including cloud OAuth and preset passwords, are stored
/// on their configuration rows. Retired Keychain references require re-entry.
/// A legacy password, token or API key is stored on the configuration item it
/// belongs to (a source row, an external service row, a settings document),
/// not in a separate store. It is kept here instead of the OS keychain so
/// saving a credential never triggers a system password prompt.
///
/// Every configuration table is declared here, so the whole schema can be
/// read in one place. Opening is idempotent; each owner (sources, ASR,
/// external services, …) may call [initialize] on the connection it gets.
abstract final class ConfigurationDatabase {
  /// The data partition used while the device belongs to no Space. Local
  /// data lives in the same Space-keyed tables as Space data, so code never
  /// branches on "no Space". Never sent to the API.
  static const localOwner = 'local';

  /// The partition data is read from and written to: the signed-in Space,
  /// else [localOwner].
  static String dataOwner(Database db) => dataAccount(db) ?? localOwner;

  static String progressPartition(String owner, String group) =>
      group == 'default' ? owner : '$owner:watch:$group';

  static String progressOwner(Database db) {
    final owner = dataOwner(db);
    if (db
        .select("SELECT 1 FROM sqlite_master WHERE name='account_sync'")
        .isEmpty)
      return owner;
    final row = db.select(
      "SELECT json_extract(data,'\$.watch_group_id') AS g FROM account_sync WHERE account=? AND kind='meta' AND id='device'",
      [owner],
    ).firstOrNull;
    return progressPartition(owner, row?['g'] as String? ?? 'default');
  }

  static String? dataAccount(Database db) {
    for (final namespace in ['sync_space', 'relay_account']) {
      final session = readSetting(db, namespace, 'session');
      if (session is Map &&
          session['userId'] is String &&
          session['accessToken'] is String &&
          session['refreshToken'] is String) {
        return session['userId'] as String;
      }
    }
    return null;
  }

  /// Remote resources belong to a Space, including when email proves access.
  static String? remoteSpaceId(Database db) {
    final space = readSetting(db, 'sync_space', 'session');
    bool valid(dynamic value) =>
        value is Map &&
        value['accessToken'] is String &&
        value['refreshToken'] is String;
    if (space is Map && valid(space)) {
      final id = space['spaceId'] ?? space['userId'];
      return id is String && id.startsWith('space_') ? id : null;
    }
    if (readSetting(db, 'remote_access', 'identity') == 'space') return null;
    final email = readSetting(db, 'relay_account', 'session');
    if (email is! Map || !valid(email)) return null;
    final id =
        email['syncSpaceId'] ??
        readSetting(
          db,
          'sync_space_migrations',
          email['userId'] as String? ?? '',
        );
    return id is String && id.startsWith('space_') ? id : null;
  }

  static const fileName = 'configuration.sqlite3';
  static const version = 7;

  static bool hasSeenWelcome(Database db) =>
      readSetting(db, 'app', 'welcome_completed') == true;

  static void completeWelcome(Database db) =>
      writeSetting(db, 'app', 'welcome_completed', true);

  static Future<Database> open() async {
    final directory = await appSupportDirectory();
    await directory.create(recursive: true);
    final db = sqlite3.open(
      '${directory.path}${Platform.pathSeparator}$fileName',
    );
    try {
      initialize(db);
    } catch (_) {
      db.close();
      rethrow;
    }
    return db;
  }

  static void initialize(Database db) {
    db.execute('PRAGMA foreign_keys = ON');
    db.execute('PRAGMA busy_timeout = 5000');
    db.execute('PRAGMA journal_mode = WAL');
    final current = db.select('PRAGMA user_version').first.values.first as int;
    if (current > version) {
      throw StateError(appStrings.errConfigDbTooNew);
    }
    if (current != 0 && current < 4) {
      // Not migrated (no backward compatibility): credentials moved onto
      // their configuration items; speech recognition backends became the
      // `asr / backends` setting. Tables whose shape changed are recreated.
      for (final table in [
        'source_secrets',
        'asr_backends',
        'secrets',
        'plugin_instance_configs',
        'config_applications',
        'external_services',
      ]) {
        db.execute('DROP TABLE IF EXISTS $table');
      }
    }
    // Media source instances (SMB, WebDAV, Plex, …) with their password or
    // token in [secret]. [owner] is the data partition (see [dataOwner]) the
    // connection belongs to; its file sources and scan results follow it.
    db.execute('''CREATE TABLE IF NOT EXISTS plugin_instance_configs (
      instance_id TEXT PRIMARY KEY, plugin_id TEXT NOT NULL, config_json TEXT NOT NULL,
      config_version INTEGER NOT NULL, revision INTEGER NOT NULL, enabled_desired INTEGER NOT NULL,
      secret TEXT, owner TEXT NOT NULL DEFAULT 'local')''');
    // Typed settings documents: appearance, scanning, plugin policy, speech
    // recognition backends, assistant model, metadata, remote access, …
    db.execute('''CREATE TABLE IF NOT EXISTS settings (
      namespace TEXT NOT NULL, scope TEXT NOT NULL, owner_id TEXT NOT NULL,
      key TEXT NOT NULL, value_json TEXT NOT NULL, revision INTEGER NOT NULL,
      PRIMARY KEY(namespace, scope, owner_id, key))''');
    // External MCP services (AI → 外部能力) with their access [token].
    db.execute('''CREATE TABLE IF NOT EXISTS external_services (
      id TEXT PRIMARY KEY, name TEXT NOT NULL,
      base_url TEXT NOT NULL, endpoint TEXT NOT NULL,
      server_name TEXT NOT NULL DEFAULT '',
      server_title TEXT NOT NULL DEFAULT '',
      version TEXT NOT NULL DEFAULT '',
      tools_json TEXT NOT NULL DEFAULT '[]',
      tool_defs_json TEXT NOT NULL DEFAULT '[]',
      available INTEGER NOT NULL DEFAULT 0,
      checked_at TEXT,
      created INTEGER NOT NULL, token TEXT, last_error_code TEXT,
      ai_enabled INTEGER NOT NULL DEFAULT 1)''');
    // File sources: one connection (a media source instance) plus the folder
    // chosen on it, with a display name and a switch. Their scan state and
    // results live in library.sqlite3, keyed by this id.
    db.execute('''CREATE TABLE IF NOT EXISTS file_sources (
      id TEXT PRIMARY KEY, source_id TEXT NOT NULL, root TEXT, name TEXT,
      enabled INTEGER NOT NULL DEFAULT 1, created INTEGER NOT NULL)''');
    if (!db
        .select('PRAGMA table_info(plugin_instance_configs)')
        .any((c) => c['name'] == 'owner')) {
      // Version 4: existing connections belong to whatever partition the
      // device uses now. Checked by column so concurrent openers agree.
      db.execute('BEGIN IMMEDIATE');
      try {
        if (!db
            .select('PRAGMA table_info(plugin_instance_configs)')
            .any((c) => c['name'] == 'owner')) {
          db.execute(
            "ALTER TABLE plugin_instance_configs ADD COLUMN owner TEXT NOT NULL DEFAULT 'local'",
          );
          db.execute('UPDATE plugin_instance_configs SET owner=?', [
            dataOwner(db),
          ]);
        }
        db.execute('COMMIT');
      } catch (_) {
        db.execute('ROLLBACK');
        rethrow;
      }
    }
    const externalColumns = {
      'last_error_code': 'TEXT',
      'ai_enabled': 'INTEGER NOT NULL DEFAULT 1',
    };
    Set<Object?> serviceColumns() => {
      for (final col in db.select('PRAGMA table_info(external_services)'))
        col['name'],
    };
    if (!serviceColumns().containsAll(externalColumns.keys)) {
      db.execute('BEGIN IMMEDIATE');
      try {
        final columns = serviceColumns();
        for (final entry in externalColumns.entries) {
          if (!columns.contains(entry.key)) {
            db.execute(
              'ALTER TABLE external_services ADD COLUMN ${entry.key} ${entry.value}',
            );
          }
        }
        db.execute('COMMIT');
      } catch (_) {
        db.execute('ROLLBACK');
        rethrow;
      }
    }
    if (current != version) {
      db.execute('BEGIN IMMEDIATE');
      try {
        final installed = db.select('PRAGMA user_version').first.values.first;
        // Existing installations have already entered the app, including guests.
        if (installed != version) {
          if (installed != 0) completeWelcome(db);
          db.execute('PRAGMA user_version = $version');
        }
        db.execute('COMMIT');
      } catch (_) {
        db.execute('ROLLBACK');
        rethrow;
      }
    }
  }

  /// Reads a device-level setting written by [writeSetting].
  static Object? readSetting(Database db, String namespace, String key) {
    final rows = db.select(
      "SELECT value_json FROM settings WHERE namespace=? AND scope='device' AND owner_id='local' AND key=?",
      [namespace, key],
    );
    return rows.isEmpty ? null : jsonDecode(rows.first['value_json'] as String);
  }

  static void writeSetting(
    Database db,
    String namespace,
    String key,
    Object? value,
  ) => db.execute(
    "INSERT INTO settings VALUES (?,'device','local',?,?,1) "
    'ON CONFLICT(namespace,scope,owner_id,key) DO UPDATE SET value_json=excluded.value_json, revision=settings.revision+1',
    [namespace, key, jsonEncode(value)],
  );
}
