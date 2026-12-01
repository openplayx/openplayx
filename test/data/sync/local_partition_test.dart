import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/library/library_repository.dart';
import 'package:openplayx/data/sources/source_config.dart';

import 'account_sync_test.dart' show session, setup;

const _space = 'space_33333333-3333-4333-8333-333333333333';

SourceConfig _smb(String id) =>
    SourceConfig(id: id, name: id, kind: SourceKind.smb, address: 'smb://$id');

String _owner(Database db, String id) =>
    db.select('SELECT owner FROM plugin_instance_configs WHERE instance_id=?', [
          id,
        ]).single['owner']
        as String;

void main() {
  test('without a Space, data lives in the local partition', () {
    final config = sqlite3.openInMemory(), db = sqlite3.openInMemory();
    final repo = LibraryRepository(db, configuration: config);
    addTearDown(repo.close);
    expect(repo.activeAccount, ConfigurationDatabase.localOwner);
    repo.insertMedia('media', 'Movie');
    repo.insertResource('r', 'media', 'source', 'item', 'Movie');
    repo.beginSession('r', 's', 1);
    repo.saveProgress(100, 1000, 2, 0, 'r', 's');
    repo.saveSubtitleChoice('r', '{"kind":"off"}', 3);
    expect(
      db.select('SELECT account_id FROM account_progress').single['account_id'],
      ConfigurationDatabase.localOwner,
    );
    expect(
      db
          .select('SELECT account_id FROM account_subtitle_choices')
          .single['account_id'],
      ConfigurationDatabase.localOwner,
    );
    expect(repo.checkpoint('r').single['position'], 100);
    expect(repo.subtitleChoice('r').single['choice'], '{"kind":"off"}');
  });

  test('a connection joins the partition in use and keeps it when edited', () {
    final config = sqlite3.openInMemory();
    addTearDown(config.close);
    final sources = SourceConfigurationService(config);
    final local = sources.save(_smb('nas'), expectedRevision: 0);
    session(config, _space);
    sources.save(_smb('space-nas'), expectedRevision: 0);
    sources.save(local.copyWith(name: 'Renamed'), expectedRevision: 1);
    expect(_owner(config, 'nas'), ConfigurationDatabase.localOwner);
    expect(_owner(config, 'space-nas'), _space);
    sources.load();
    expect(sources.ownerOf('nas'), ConfigurationDatabase.localOwner);
    expect(sources.ownerOf('space-nas'), _space);
  });

  test('connections and file sources of another partition are hidden', () {
    final config = sqlite3.openInMemory(), db = sqlite3.openInMemory();
    final repo = LibraryRepository(db, configuration: config);
    addTearDown(repo.close);
    final sources = SourceConfigurationService(config);
    sources.save(_smb('nas'), expectedRevision: 0);
    repo.insertFileSource('movies', 'nas', '/Movies', 'Movies');
    expect(repo.connectionVisibleToAccount('nas'), isTrue);
    expect(repo.fileSources().map((f) => f['id']), ['movies']);
    expect(repo.enabledFileSourceIds(), ['movies']);
    session(config, _space);
    expect(repo.connectionVisibleToAccount('nas'), isFalse);
    expect(repo.fileSources(), isEmpty);
    expect(repo.enabledFileSourceIds(), isEmpty);
    session(config, null);
    expect(repo.fileSources().map((f) => f['id']), ['movies']);
  });

  test('version 4 connections are given the partition in use', () {
    final config = sqlite3.openInMemory();
    addTearDown(config.close);
    config.execute('''CREATE TABLE plugin_instance_configs (
      instance_id TEXT PRIMARY KEY, plugin_id TEXT NOT NULL, config_json TEXT NOT NULL,
      config_version INTEGER NOT NULL, revision INTEGER NOT NULL, enabled_desired INTEGER NOT NULL,
      secret TEXT)''');
    config.execute('''CREATE TABLE settings (
      namespace TEXT NOT NULL, scope TEXT NOT NULL, owner_id TEXT NOT NULL,
      key TEXT NOT NULL, value_json TEXT NOT NULL, revision INTEGER NOT NULL,
      PRIMARY KEY(namespace, scope, owner_id, key))''');
    config.execute('PRAGMA user_version = 4');
    config.execute(
      "INSERT INTO plugin_instance_configs VALUES ('nas','smb','{}',2,1,1,NULL)",
    );
    session(config, _space);
    ConfigurationDatabase.initialize(config);
    ConfigurationDatabase.initialize(config);
    expect(_owner(config, 'nas'), _space);
    expect(
      config.select('PRAGMA user_version').single.values.single,
      ConfigurationDatabase.version,
    );
  });

  test(
    'creating a Space moves the local partition; leaving deletes it',
    () async {
      final h = setup((request) async => http.Response('{}', 200));
      session(h.configuration, null);
      final sources = SourceConfigurationService(h.configuration);
      sources.save(_smb('nas'), expectedRevision: 0);
      h.configuration.execute(
        "INSERT INTO file_sources(id,source_id,root,name,created) VALUES ('movies','nas','/','Movies',1)",
      );
      for (final table in ['account_progress', 'account_subtitle_choices']) {
        h.library.execute(
          table == 'account_progress'
              ? 'INSERT INTO account_progress VALUES (?,?,?,?,?,?,?)'
              : 'INSERT INTO account_subtitle_choices VALUES (?,?,?,?)',
          table == 'account_progress'
              ? [ConfigurationDatabase.localOwner, 'r', 's', 100, 1000, 1, 0]
              : [ConfigurationDatabase.localOwner, 'r', 'off', 1],
        );
      }
      h.configuration.execute(
        "INSERT INTO settings VALUES ('appearance','user','local','themeMode','\"dark\"',1)",
      );

      await expectLater(
        h.sync.adoptLocalPartition(ConfigurationDatabase.localOwner),
        throwsStateError,
      );
      await h.sync.adoptLocalPartition(_space);
      // Idempotent: a retried creation finds nothing left to move.
      await h.sync.adoptLocalPartition(_space);
      expect(_owner(h.configuration, 'nas'), _space);
      for (final table in ['account_progress', 'account_subtitle_choices']) {
        expect(
          h.library
              .select('SELECT account_id FROM $table')
              .single['account_id'],
          _space,
        );
      }
      expect(
        h.configuration
            .select(
              "SELECT owner_id FROM settings WHERE namespace='appearance' AND scope='user'",
            )
            .single['owner_id'],
        _space,
      );

      // A local connection added after creating stays out of the Space.
      session(h.configuration, null);
      sources.save(_smb('later'), expectedRevision: 0);
      h.sync.store.put(_space, 'meta', 'consent', {'enabled': true});
      ConfigurationDatabase.writeSetting(
        h.configuration,
        'sync_space_keys',
        _space,
        {'kid': 'k'},
      );
      var removed = <String>[];
      h.sync.removeSpaceSources = (owner) async => removed = [owner];
      await h.sync.forgetSpace(_space);
      expect(removed, [_space]);
      expect(
        h.configuration
            .select('SELECT instance_id FROM plugin_instance_configs')
            .map((r) => r['instance_id']),
        ['later'],
      );
      expect(h.configuration.select('SELECT * FROM file_sources'), isEmpty);
      expect(
        h.configuration.select('SELECT * FROM account_sync WHERE account=?', [
          _space,
        ]),
        isEmpty,
      );
      expect(
        ConfigurationDatabase.readSetting(
          h.configuration,
          'sync_space_keys',
          _space,
        ),
        isNull,
      );
      for (final table in ['account_progress', 'account_subtitle_choices']) {
        expect(h.library.select('SELECT * FROM $table'), isEmpty);
      }
    },
  );
}
