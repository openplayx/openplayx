import 'dart:convert';

import 'package:sqlite3/sqlite3.dart';

import '../../core/capabilities/source_capability.dart';
import '../sources/source_config.dart';
import '../sources/source_schema.dart';
import 'configuration_database.dart';
import '../../l10n/l10n.dart';

class ConfigurationIssue {
  const ConfigurationIssue(this.instanceId, this.message);
  final String instanceId;
  final String message;
}

class SourceBindings {
  const SourceBindings({
    this.defaults = const {},
    this.searchInstances = const [],
    this.revision = 0,
  });
  final Map<String, String> defaults;
  final List<String> searchInstances;
  final int revision;
}

/// SQLite is authoritative. Unknown/incompatible rows remain untouched.
class SourceConfigurationService {
  SourceConfigurationService(this._db) {
    _initialize();
  }
  final Database _db;

  /// The `configuration.sqlite3` connection, for the other configuration
  /// owners (ASR, external services, assistant, …).
  Database get db => _db;
  final issues = <ConfigurationIssue>[];
  static Future<SourceConfigurationService> open() async {
    final service = SourceConfigurationService(
      await ConfigurationDatabase.open(),
    );
    return service;
  }

  void _initialize() {
    try {
      ConfigurationDatabase.initialize(_db);
    } on StateError {
      _db.close();
      throw PluginException('unsupported', appStrings.errConfigDbTooNew);
    }
  }

  T _transaction<T>(T Function() body) {
    _db.execute('BEGIN IMMEDIATE');
    try {
      final result = body();
      _db.execute('COMMIT');
      return result;
    } catch (_) {
      _db.execute('ROLLBACK');
      rethrow;
    }
  }

  final _owners = <String, String>{};

  /// The data partition connection [id] belongs to, as of the last [load] or
  /// [save]; see [ConfigurationDatabase.dataOwner].
  String? ownerOf(String id) => _owners[id];

  List<SourceConfig> load() {
    issues.clear();
    _owners.clear();
    final configs = <SourceConfig>[];
    for (final row in _db.select(
      'SELECT * FROM plugin_instance_configs ORDER BY rowid',
    )) {
      _owners[row['instance_id'] as String] = row['owner'] as String;
      try {
        if (row['config_version'] != 2) {
          throw FormatException(appStrings.errConfigVersionKept);
        }
        final config = SourceConfig.fromJson(
          jsonDecode(row['config_json'] as String) as Map<String, dynamic>,
        );
        SourceSchemas.validate(config);
        if (config.id != row['instance_id'] ||
            config.providerId != row['plugin_id'] ||
            config.revision != row['revision'] ||
            config.enabled != (row['enabled_desired'] == 1)) {
          throw FormatException(appStrings.errInstanceMetaMismatch);
        }
        configs.add(
          config.copyWith(hasSecret: _usableSecret(row['secret'] as String?)),
        );
      } catch (_) {
        issues.add(
          ConfigurationIssue(
            row['instance_id'] as String,
            appStrings.errInstanceQuarantined,
          ),
        );
      }
    }
    return List.unmodifiable(configs);
  }

  /// Saves [config]; [secret] replaces the saved password or token, null
  /// keeps it.
  SourceConfig save(
    SourceConfig config, {
    required int expectedRevision,
    String? secret,
  }) {
    SourceSchemas.validate(config);
    return _transaction(() {
      final rows = _db.select(
        'SELECT revision, config_version, secret, owner FROM plugin_instance_configs WHERE instance_id=?',
        [config.id],
      );
      if (rows.isNotEmpty && rows.first['config_version'] != 2) {
        throw PluginException('unsupported', appStrings.errInstanceNoOverwrite);
      }
      final revision = rows.isEmpty ? 0 : rows.first['revision'] as int;
      if (revision != expectedRevision) {
        throw PluginException(
          'conflict',
          appStrings.errConfigChangedElsewhereEdit,
        );
      }
      final stored =
          secret ?? (rows.isEmpty ? null : rows.first['secret'] as String?);
      final saved = config.copyWith(
        revision: revision + 1,
        hasSecret: _usableSecret(stored),
      );
      // A new connection joins the partition in use; an edit keeps its own.
      final owner = rows.isEmpty
          ? ConfigurationDatabase.dataOwner(_db)
          : rows.first['owner'] as String;
      _db.execute(
        'INSERT OR REPLACE INTO plugin_instance_configs '
        '(instance_id,plugin_id,config_json,config_version,revision,enabled_desired,secret,owner) '
        'VALUES (?,?,?,?,?,?,?,?)',
        [
          saved.id,
          saved.providerId,
          jsonEncode(saved.toJson()),
          saved.configVersion,
          saved.revision,
          saved.enabled ? 1 : 0,
          stored,
          owner,
        ],
      );
      _owners[saved.id] = owner;
      if (!saved.enabled) _removeBindings(saved.id);
      return saved;
    });
  }

  void remove(String id, int expectedRevision) => _transaction(() {
    final rows = _db.select(
      'SELECT revision FROM plugin_instance_configs WHERE instance_id=?',
      [id],
    );
    if (rows.isEmpty) return;
    if (rows.first['revision'] != expectedRevision) {
      throw PluginException('conflict', appStrings.errConfigChangedDelete);
    }
    _removeBindings(id);
    _db.execute('DELETE FROM plugin_instance_configs WHERE instance_id=?', [
      id,
    ]);
    _owners.remove(id);
  });
  SourceBindings bindings() {
    final rows = _db.select(
      "SELECT * FROM settings WHERE namespace='sources' AND scope='device' AND owner_id='local' AND key='bindings'",
    );
    if (rows.isEmpty) return const SourceBindings();
    final data =
        jsonDecode(rows.first['value_json'] as String) as Map<String, dynamic>;
    return SourceBindings(
      defaults: Map.unmodifiable(
        (data['defaults'] as Map).cast<String, String>(),
      ),
      searchInstances: List.unmodifiable(
        (data['searchInstances'] as List).cast<String>(),
      ),
      revision: rows.first['revision'] as int,
    );
  }

  void saveBindings(SourceBindings next, {required int expectedRevision}) =>
      _transaction(() {
        if (bindings().revision != expectedRevision) {
          throw PluginException(
            'conflict',
            appStrings.errDefaultInstanceChanged,
          );
        }
        _writeBindings(next);
      });
  void _writeBindings(SourceBindings next) {
    _db.execute('INSERT OR REPLACE INTO settings VALUES (?,?,?,?,?,?)', [
      'sources',
      'device',
      'local',
      'bindings',
      jsonEncode({
        'defaults': next.defaults,
        'searchInstances': next.searchInstances,
      }),
      bindings().revision + 1,
    ]);
  }

  void _removeBindings(String id) {
    final current = bindings();
    if (current.defaults.containsValue(id) ||
        current.searchInstances.contains(id)) {
      _writeBindings(
        SourceBindings(
          defaults: Map.of(current.defaults)
            ..removeWhere((_, value) => value == id),
          searchInstances: current.searchInstances
              .where((value) => value != id)
              .toList(),
        ),
      );
    }
  }

  /// Global file-suffix filter for scans; null means never customized.
  List<String>? scanExtensions() {
    final rows = _db.select(
      "SELECT value_json FROM settings WHERE namespace='sources' AND scope='device' AND owner_id='local' AND key='scanExtensions'",
    );
    return rows.isEmpty
        ? null
        : (jsonDecode(rows.first['value_json'] as String) as List)
              .cast<String>();
  }

  void saveScanExtensions(List<String> value) => _transaction(() {
    _db.execute(
      "INSERT INTO settings VALUES ('sources','device','local','scanExtensions',?,1) "
      'ON CONFLICT(namespace,scope,owner_id,key) DO UPDATE SET value_json=excluded.value_json, revision=settings.revision+1',
      [jsonEncode(value)],
    );
  });

  /// Device-local artwork disk cache limit in MiB; null means never customized.
  int? artworkCacheQuotaMb() {
    final rows = _db.select(
      "SELECT value_json FROM settings WHERE namespace='artwork' AND scope='device' AND owner_id='local' AND key='cacheQuotaMb'",
    );
    return rows.isEmpty
        ? null
        : jsonDecode(rows.first['value_json'] as String) as int?;
  }

  void saveArtworkCacheQuotaMb(int value) => _transaction(() {
    _db.execute(
      "INSERT INTO settings VALUES ('artwork','device','local','cacheQuotaMb',?,1) "
      'ON CONFLICT(namespace,scope,owner_id,key) DO UPDATE SET value_json=excluded.value_json, revision=settings.revision+1',
      [jsonEncode(value)],
    );
  });

  int? videoCacheQuotaMb() {
    final rows = _db.select(
      "SELECT value_json FROM settings WHERE namespace='video_cache' "
      "AND scope='device' AND owner_id='local' AND key='quotaMb'",
    );
    if (rows.isEmpty) return null;
    final value = jsonDecode(rows.single['value_json'] as String);
    return value is int ? value : null;
  }

  void saveVideoCacheQuotaMb(int value) => _transaction(() {
    _db.execute(
      "INSERT INTO settings VALUES ('video_cache','device','local','quotaMb',?,1) "
      'ON CONFLICT(namespace,scope,owner_id,key) DO UPDATE SET value_json=excluded.value_json,revision=settings.revision+1',
      [jsonEncode(value)],
    );
  });

  String get _appearanceOwner =>
      ConfigurationDatabase.dataAccount(_db) ?? 'local';

  /// Appearance preferences of this device (in the current data account's
  /// partition); they are not synced.
  String? appearance(String key) {
    final rows = _db.select(
      "SELECT value_json FROM settings WHERE namespace='appearance' AND scope='user' AND owner_id=? AND key=?",
      [_appearanceOwner, key],
    );
    return rows.isEmpty
        ? null
        : jsonDecode(rows.first['value_json'] as String) as String?;
  }

  void saveAppearance(String key, String value) => _transaction(() {
    _db.execute(
      "INSERT INTO settings VALUES ('appearance','user',?,?,?,1) "
      'ON CONFLICT(namespace,scope,owner_id,key) DO UPDATE SET value_json=excluded.value_json, revision=settings.revision+1',
      [_appearanceOwner, key, jsonEncode(value)],
    );
  });

  /// A typed device-local settings document and its revision (0 when absent).
  (Map<String, dynamic>?, int) readDocument(String namespace, String key) {
    final rows = _db.select(
      "SELECT value_json, revision FROM settings WHERE namespace=? AND scope='device' AND owner_id='local' AND key=?",
      [namespace, key],
    );
    if (rows.isEmpty) return (null, 0);
    return (
      jsonDecode(rows.first['value_json'] as String) as Map<String, dynamic>,
      rows.first['revision'] as int,
    );
  }

  /// Compare-and-set write: fails with `conflict` when another window saved
  /// first, so two editors never silently overwrite each other.
  int writeDocument(
    String namespace,
    String key,
    Map<String, dynamic> value, {
    required int expectedRevision,
  }) => _transaction(() {
    final (_, revision) = readDocument(namespace, key);
    if (revision != expectedRevision) {
      throw PluginException('conflict', appStrings.errSettingsChangedElsewhere);
    }
    _db.execute('INSERT OR REPLACE INTO settings VALUES (?,?,?,?,?,?)', [
      namespace,
      'device',
      'local',
      key,
      jsonEncode(value),
      revision + 1,
    ]);
    return revision + 1;
  });

  // Retired Keychain references are not passwords. Keep the connection metadata
  // but require reauthorization; no legacy OS-store lookup or migration occurs.
  static bool _usableSecret(String? value) =>
      value != null && !value.startsWith('secure-source:');

  /// The locally stored password or token; legacy references require sign-in.
  String? readSecret(String id) {
    final value =
        _db.select(
              'SELECT secret FROM plugin_instance_configs WHERE instance_id=?',
              [id],
            ).firstOrNull?['secret']
            as String?;
    return _usableSecret(value) ? value : null;
  }

  /// Rotating OAuth tokens does not edit the source's user configuration.
  bool replaceSecret(
    String id,
    String expected,
    String replacement, {
    required int expectedRevision,
  }) {
    _db.execute(
      'UPDATE plugin_instance_configs SET secret=? WHERE instance_id=? AND secret=? AND revision=?',
      [replacement, id, expected, expectedRevision],
    );
    return _db.updatedRows == 1;
  }

  void close() => _db.close();
}
