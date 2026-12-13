import '../../support/space_key_fixture.dart';

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/capabilities/sources/source_space_sync.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/remote_access/discovered_source.dart';
import 'package:openplayx/data/remote_access/api_contract.dart';
import 'package:openplayx/data/remote_access/remote_config.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sync/space_crypto.dart';
import 'package:openplayx/data/sync/sync_service.dart';

import '../../data/sync/account_sync_test.dart' show setup;

class _Sources extends SourceManager {
  SourceConfigurationService? persistence;
  final directory = <DiscoveredSource>[];
  final hidden = <String>{};
  @override
  List<DiscoveredSource> get discoveredSources => directory;
  @override
  bool sourceHidden(DiscoveredSource source) =>
      hidden.contains(source.serviceId);
  final list = <SourceConfig>[];
  final secrets = <String, String>{};
  @override
  Future<void> load() async {}
  @override
  List<SourceConfig> get configs => List.unmodifiable(list);
  @override
  Future<String?> storedSecret(String id) async => secrets[id];
  @override
  Future<void> save(SourceConfig config, String secret) async {
    persistence?.save(
      config,
      expectedRevision: config.revision,
      secret: secret.isEmpty ? null : secret,
    );
    list.removeWhere((c) => c.id == config.id);
    list.add(config.copyWith(revision: config.revision + 1));
    if (secret.isNotEmpty) secrets[config.id] = secret;
  }

  final awaitingSignIn = <String>{};
  @override
  Future<void> saveAwaitingSignIn(SourceConfig config) async {
    awaitingSignIn.add(config.id);
    await save(config, '');
  }

  @override
  Future<void> remove(String id) async {
    list.removeWhere((c) => c.id == id);
    secrets.remove(id);
  }
}

/// The sync API's source and config documents, shared by both devices.
class _Space {
  final sources = <String, Map<String, dynamic>>{};
  final configs = <String, Map<String, dynamic>>{};
  final changes = <Map<String, dynamic>>[];
  final wire = <String>[];

  http.Response _json(Object value, String path) => http.Response.bytes(
    utf8.encode(
      jsonEncode(
        ApiContract.request(Map<String, dynamic>.from(value as Map), path),
      ),
    ),
    200,
    headers: {'content-type': 'application/json; charset=utf-8'},
  );

  void _changed(String kind, String id, Map<String, dynamic> data) => changes
      .add({'seq': changes.length + 1, 'kind': kind, 'id': id, 'data': data});

  Future<http.Response> handle(http.Request req) async {
    wire.add(req.body);
    final path = req.url.path;
    final body = req.body.isEmpty
        ? <String, dynamic>{}
        : ApiContract.response(
            jsonDecode(req.body) as Map<String, dynamic>,
            path,
          );
    if (path == '/v1/data/sources/register') {
      final uid = body['source_uid'] as String;
      final source = sources[uid] ??= {
        'source_uid': uid,
        'name': body['name'],
        'protocol': body['protocol'],
        'namespace': body['namespace'],
        'version': 1,
      };
      _changed('source', uid, source);
      return _json(source, path);
    }
    if (path.startsWith('/v1/data/configs/')) {
      final id = Uri.decodeComponent(
        path.substring('/v1/data/configs/'.length),
      );
      final old =
          configs[id] ??
          {'id': id, 'version': 0, 'values': <String, dynamic>{}};
      if (req.method == 'GET') return _json(old, path);
      // Like the server: a field only takes a write with a newer clock.
      final values = Map<String, dynamic>.from(old['values'] as Map);
      final clocks = Map<String, dynamic>.from(
        old['field_clocks'] as Map? ?? {},
      );
      final stamp = body['write_clock'] as Map;
      var changed = false;
      for (final MapEntry(:key, :value) in (body['patch'] as Map).entries) {
        final last = clocks[key] as Map?;
        if (last != null) {
          final order = (stamp['time'] as int).compareTo(last['time'] as int);
          if (order < 0 ||
              order == 0 &&
                  (stamp['id'] as String).compareTo(last['id'] as String) <=
                      0) {
            continue;
          }
        }
        values[key as String] = value;
        clocks[key] = stamp;
        changed = true;
      }
      if (!changed) return _json(old, path);
      final next = configs[id] = {
        'id': id,
        'version': (old['version'] as int) + 1,
        'values': values,
        'field_clocks': clocks,
      };
      _changed('config', id, next);
      return _json(next, path);
    }
    if (path == '/v1/data/changes') {
      final cursor = int.parse(req.url.queryParameters['cursor'] ?? '0');
      final items = changes.where((c) => (c['seq'] as int) > cursor).toList();
      return _json({
        'items': items,
        'cursor': changes.length,
        'until': changes.length,
        'has_more': false,
      }, path);
    }
    return http.Response('{}', 200);
  }
}

typedef _Device = ({
  AccountSyncService sync,
  _Sources sources,
  SourceSpaceSync runner,
});

_Device _device(_Space space, SpaceKey? key) {
  final h = setup(space.handle);
  if (key != null) {
    ConfigurationDatabase.writeSetting(
      h.configuration,
      'sync_space_keys',
      'a',
      key.toJson(),
    );
  }
  final sources = _Sources();
  addTearDown(sources.dispose);
  return (
    sync: h.sync,
    sources: sources,
    runner: SourceSpaceSync(h.sync, sources),
  );
}

const _nas = SourceConfig(
  id: 'a-nas',
  name: '',
  kind: SourceKind.smb,
  address: 'smb://192.168.1.211',
  username: 'zyl',
);

void main() {
  test('administrator Connector folders create a playable member source without a scan', () async {
    final space = _Space(), key = spaceKeyFixture();
    final a = _device(space, key), b = _device(space, key);
    const uid = '33333333-3333-4333-8333-333333333333';
    final entry = DiscoveredSource(
      accountId: 'a',
      connectorId: 'connector-test',
      serviceId: 'service_$uid',
      name: 'VM SMB',
      connectorName: 'VM',
      type: 'smb',
      status: 'enabled',
      descriptor: {
        'connection': {
          'username': 'zyl',
          'secret': await SpaceCrypto.sealSecret(
            key,
            'shared-password',
            'a',
            uid,
          ),
        },
      },
    );
    a.sources.list.add(entry.draft());
    a.sync.store.put('a', 'meta', 'device', {'role': 'admin'});
    a.sync.configuration.execute(
      'INSERT INTO file_sources(id,source_id,root,name,enabled,created) VALUES (?,?,?,?,1,1)',
      ['chosen', entry.draft().id, '/movie', 'movie'],
    );
    expect(await a.runner.run('a'), isTrue);
    expect((space.configs['source:$uid']!['values'] as Map)['scan_roots'], [
      'movie',
    ]);
    expect(space.wire.join(), isNot(contains('shared-password')));
    expect(space.wire.join(), isNot(contains('.opx.invalid')));
    b.sources.directory.add(entry);
    b.sources.persistence = SourceConfigurationService(b.sync.configuration);
    await b.sync.pull('a');
    expect(await b.runner.run('a'), isTrue);
    expect(b.sources.list.single.id, entry.draft().id);
    expect(b.sources.secrets[entry.draft().id], 'shared-password');
    expect(b.sync.sourceBindings().single['source_uid'], uid);
    await b.sync.projectCatalogBatched('a', useWorker: false);
    expect(
      b.sync.configuration
          .select('SELECT root FROM file_sources')
          .single['root'],
      '/movie',
    );
    expect(b.sync.library.select('SELECT * FROM resources'), isEmpty);
    b.sync.store.put('a', 'resource', 'resource-1', {
      'resource_uid': 'resource-1',
      'media_uid': 'movie-1',
      'source_uid': uid,
      'item_id': 'movie/test.mkv',
      'name': 'test',
      'generation': 'initial',
      'version': 1,
    });
    b.sync.store.put('a', 'locator', 'locator-1', {
      'source_uid': uid,
      'resource_uid': 'resource-1',
      'item_id': 'movie/test.mkv',
      'version': 1,
    });
    b.sync.projectCatalog('a');
    final folder = b.sync.configuration
        .select('SELECT * FROM file_sources')
        .single;
    expect(folder['root'], '/movie');
    expect(folder['name'], 'movie');
    expect(
      b.sync.library.select('SELECT item FROM resources').single['item'],
      '/movie/test.mkv',
    );
    expect(
      b.sync.library
          .select('SELECT file_source_id FROM evidence')
          .single['file_source_id'],
      folder['id'],
    );
    expect(b.sync.library.select('SELECT * FROM scan_clocks'), isEmpty);
    final writes = space.changes.length;
    expect(await b.runner.run('a'), isFalse);
    b.sync.projectCatalog('a');
    expect(b.sources.list, hasLength(1));
    expect(
      b.sync.configuration.select('SELECT * FROM file_sources'),
      hasLength(1),
    );
    expect(space.changes.length, writes);
    await a.sync.patchConfig('source:$uid', {
      'scan_roots': ['other'],
    });
    await b.sync.pull('a');
    b.sync.projectCatalog('a');
    expect(
      b.sync.configuration
          .select('SELECT root FROM file_sources')
          .single['root'],
      '/other',
    );
    expect(b.sync.library.select('SELECT * FROM evidence'), isEmpty);
  });

  test('a folder missing from the shared Connector scope is added once, beside other folders', () async {
    final space = _Space(), key = spaceKeyFixture();
    final a = _device(space, key);
    const uid = '33333333-3333-4333-8333-333333333333';
    const clock = '44444444-4444-4444-8444-444444444444';
    final config = _nas.copyWith(
      address: 'smb://source-test.opx.invalid',
      remote: const SourceRemote(
        accountId: 'a',
        connectorId: 'connector-test',
        proxy: 'service_$uid',
      ),
    );
    a.sources.list.add(config);
    a.sync.store.put('a', 'meta', 'device', {'role': 'admin'});
    final changedAt = DateTime.now().millisecondsSinceEpoch - 60000;
    void folder(String id, String root, int time) =>
        a.sync.configuration.execute(
          'INSERT INTO file_sources(id,source_id,root,name,enabled,created) VALUES (?,?,?,?,1,?)',
          [id, config.id, root, id, time * 1000],
        );
    // The connection was last saved with the clock the shared scope carries.
    ConfigurationDatabase.writeSetting(
      a.sync.configuration,
      'source_edit_clocks',
      config.id,
      {'id': clock, 'time': changedAt},
    );
    space.configs['source:$uid'] = {
      'id': 'source:$uid',
      'version': 1,
      'values': {
        'scan_roots': ['other-admin', 'video'],
      },
      'field_clocks': {
        'scan_roots': {'id': clock, 'time': changedAt, 'source': 'local'},
      },
    };
    a.sync.cacheConfig('a', 'source:$uid', space.configs['source:$uid']!);
    folder('video', '/video', changedAt - 1000);
    folder('dropped', '/dropped', changedAt - 1000);
    folder('youtube', '/movie/Downloads/Youtube', changedAt + 1000);
    await a.runner.run('a');
    List<Object?> roots() =>
        (space.configs['source:$uid']!['values'] as Map)['scan_roots'] as List;
    expect(roots(), ['movie/Downloads/Youtube', 'other-admin', 'video']);
    final writes = space.changes.length;
    await a.runner.run('a');
    expect(space.changes.length, writes);

    // A later shared edit that drops the folder is respected.
    await a.sync.patchConfig('source:$uid', {
      'scan_roots': ['video'],
    });
    await a.runner.run('a');
    expect(roots(), ['video']);
  });

  test('Connector adoption waits for its Space directory and key, and respects local choices', () async {
    final space = _Space(), key = spaceKeyFixture();
    final a = _device(space, key), b = _device(space, null);
    const uid = '33333333-3333-4333-8333-333333333333';
    final entry = DiscoveredSource(
      accountId: 'a',
      connectorId: 'connector-test',
      serviceId: 'service_$uid',
      name: 'VM',
      connectorName: 'VM',
      type: 'smb',
      status: 'enabled',
      descriptor: {
        'connection': {
          'secret': await SpaceCrypto.sealSecret(key, 'secret', 'a', uid),
        },
      },
    );
    a.sources.list.add(entry.draft());
    await a.runner.run('a');
    await a.sync.patchConfig('source:$uid', {
      'scan_roots': ['movie'],
    });
    await b.sync.pull('a');
    expect(await b.runner.run('a'), isFalse);
    b.sources.directory.add(entry);
    expect(await b.runner.run('a'), isFalse);
    ConfigurationDatabase.writeSetting(
      b.sync.configuration,
      'sync_space_keys',
      'a',
      key.toJson(),
    );
    b.sources.hidden.add(entry.serviceId);
    expect(await b.runner.run('a'), isFalse);
    b.sources.hidden.clear();
    expect(await b.runner.run('a'), isTrue);
    await b.sources.remove(b.sources.list.single.id);
    await b.runner.run('a');
    expect(b.sources.list, isEmpty);
  });
  test('Connector catalogs share a stable identity without sharing login or routes', () async {
    final space = _Space(), key = spaceKeyFixture();
    final a = _device(space, key), b = _device(space, key);
    const uid = '33333333-3333-4333-8333-333333333333';
    const remote = SourceRemote(
      accountId: 'a',
      connectorId: 'connector-test',
      proxy: 'service_$uid',
    );
    final config = _nas.copyWith(
      address: 'smb://source-test.opx.invalid',
      remote: remote,
    );
    a.sources.list.add(config);
    a.sources.secrets[config.id] = 'device-only-password';
    expect(await a.runner.run('a'), isTrue);
    expect(a.sync.sourceBindings().single['source_uid'], uid);
    expect(space.configs, isEmpty);
    expect(space.wire.join(), isNot(contains('device-only-password')));
    expect(space.wire.join(), isNot(contains('.opx.invalid')));

    await b.sync.pull('a');
    expect(await b.runner.run('a'), isFalse);
    expect(b.sources.list, isEmpty);
    b.sources.list.add(
      const SourceConfig(
        id: 'b-connector',
        name: 'SMB on device B',
        kind: SourceKind.smb,
        address: 'smb://source-test.opx.invalid',
        remote: remote,
      ),
    );
    expect(await b.runner.run('a'), isTrue);
    expect(b.sync.sourceBindings().single['source_uid'], uid);
    expect(space.sources, hasLength(1));
    expect(await a.runner.run('a'), isFalse);
    await a.sources.save(a.sources.list.single.copyWith(enabled: false), '');
    await a.runner.run('a');
    await b.sync.pull('a');
    await b.runner.run('a');
    expect(b.sources.list.single.enabled, isFalse);
    await b.sources.save(b.sources.list.single.copyWith(enabled: true), '');
    await b.runner.run('a');
    await a.sync.pull('a');
    await a.runner.run('a');
    expect(a.sources.list.single.enabled, isTrue);
    expect(space.wire.join(), isNot(contains('device-only-password')));
    expect(space.wire.join(), isNot(contains('.opx.invalid')));
  });

  test(
    'foreign-space and unmanaged remote sources do not become shared bindings',
    () async {
      final space = _Space(), a = _device(space, null);
      a.sources.list.addAll([
        _nas.copyWith(
          remote: const SourceRemote(
            accountId: 'another-space',
            connectorId: 'connector-test',
            proxy: 'service_33333333-3333-4333-8333-333333333333',
          ),
        ),
        const SourceConfig(
          id: 'legacy-proxy',
          name: 'Legacy proxy',
          kind: SourceKind.smb,
          address: 'smb://legacy.invalid',
          remote: SourceRemote(proxy: 'custom-proxy'),
        ),
      ]);
      expect(await a.runner.run('a'), isFalse);
      expect(a.sync.sourceBindings(), isEmpty);
      expect(space.sources, isEmpty);
    },
  );

  test('a connection joins the space with its password sealed and appears on the other device', () async {
    final space = _Space(), key = spaceKeyFixture();
    final a = _device(space, key), b = _device(space, key);
    a.sources.list.add(_nas);
    a.sources.secrets['a-nas'] = 'hunter2';
    expect(await a.runner.run('a'), isTrue);

    final uid = space.sources.keys.single;
    final values = space.configs['source:$uid']!['values'] as Map;
    expect(values['connection'], {
      'kind': 'smb',
      'address': 'smb://192.168.1.211',
      'username': 'zyl',
      'domain': '',
    });
    expect(space.wire.join(), isNot(contains('hunter2')));

    await b.sync.pull('a');
    expect(await b.runner.run('a'), isTrue);
    final created = b.sources.list.single;
    expect(created.address, 'smb://192.168.1.211');
    expect(created.username, 'zyl');
    expect(b.sources.secrets[created.id], 'hunter2');
    expect(b.sync.sourceBindings().single['source_uid'], uid);
    // Settled: nothing more to upload or apply.
    final writes = space.changes.length;
    expect(await a.runner.run('a'), isFalse);
    await b.sync.pull('a');
    expect(await b.runner.run('a'), isFalse);
    expect(space.changes.length, writes);
  });

  test(
    'an existing matching connection is reused and only receives the password',
    () async {
      final space = _Space(), key = spaceKeyFixture();
      final a = _device(space, key), b = _device(space, key);
      a.sources.list.add(_nas);
      a.sources.secrets['a-nas'] = 'hunter2';
      await a.runner.run('a');
      b.sources.list.add(
        const SourceConfig(
          id: 'b-nas',
          name: 'Mac VM',
          kind: SourceKind.smb,
          address: 'SMB://192.168.1.211/',
          username: 'zyl',
        ),
      );
      await b.sync.pull('a');
      await b.runner.run('a');
      expect(b.sources.list.single.id, 'b-nas');
      expect(b.sources.secrets['b-nas'], 'hunter2');
      expect(
        b.sync.sourceBindings().single['source_uid'],
        space.sources.keys.single,
      );
    },
  );

  test(
    'a device without the space key gets the connection but not the password',
    () async {
      final space = _Space(), key = spaceKeyFixture();
      final a = _device(space, key), b = _device(space, null);
      a.sources.list.add(_nas);
      a.sources.secrets['a-nas'] = 'hunter2';
      await a.runner.run('a');
      await b.sync.pull('a');
      await b.runner.run('a');
      expect(b.sources.list.single.address, 'smb://192.168.1.211');
      expect(b.sources.secrets, isEmpty);
      // It never overwrites the sealed password it cannot open.
      final sealed = (space.configs.values.single['values'] as Map)['secret'];
      b.sources.secrets[b.sources.list.single.id] = 'typed-on-b';
      await b.runner.run('a');
      expect((space.configs.values.single['values'] as Map)['secret'], sealed);
    },
  );

  test('a changed password travels to the other device; a deleted connection stays deleted there', () async {
    final space = _Space(), key = spaceKeyFixture();
    final a = _device(space, key), b = _device(space, key);
    a.sources.list.add(_nas);
    a.sources.secrets['a-nas'] = 'hunter2';
    await a.runner.run('a');
    await b.sync.pull('a');
    await b.runner.run('a');

    a.sources.secrets['a-nas'] = 'correct horse';
    await a.runner.run('a');
    await b.sync.pull('a');
    await b.runner.run('a');
    expect(b.sources.secrets[b.sources.list.single.id], 'correct horse');

    await b.sources.remove(b.sources.list.single.id);
    await b.runner.run('a');
    await b.runner.run('a');
    expect(b.sources.list, isEmpty);
    expect(a.sources.list, hasLength(1));
  });

  test(
    'a WebDAV preset and an S3 bucket share their connection and secret',
    () async {
      final space = _Space(), key = spaceKeyFixture();
      final a = _device(space, key), b = _device(space, key);
      a.sources.list.addAll(const [
        SourceConfig(
          id: 'a-dav',
          name: '',
          kind: SourceKind.webdav,
          address: 'https://dav.jianguoyun.com/dav/',
          presetId: 'jianguoyun',
          username: 'me@example.com',
        ),
        SourceConfig(
          id: 'a-s3',
          name: '',
          kind: SourceKind.s3,
          address: 'https://s3.example.com/movies',
          username: 'AKIAFIXTURE',
          domain: 'us-east-1',
        ),
      ]);
      a.sources.secrets.addAll({'a-dav': 'app-password', 'a-s3': 's3-secret'});
      await a.runner.run('a');
      expect(space.wire.join(), isNot(contains('app-password')));
      expect(space.wire.join(), isNot(contains('s3-secret')));

      await b.sync.pull('a');
      await b.runner.run('a');
      final dav = b.sources.list.singleWhere(
        (c) => c.kind == SourceKind.webdav,
      );
      final s3 = b.sources.list.singleWhere((c) => c.kind == SourceKind.s3);
      expect(dav.presetId, 'jianguoyun');
      expect(b.sources.secrets[dav.id], 'app-password');
      expect(s3.domain, 'us-east-1');
      expect(b.sources.secrets[s3.id], 's3-secret');
      expect(b.sources.awaitingSignIn, isEmpty);
    },
  );

  test('a media server shares its user and sealed token', () async {
    final space = _Space(), key = spaceKeyFixture();
    final a = _device(space, key), b = _device(space, key);
    a.sources.list.add(
      const SourceConfig(
        id: 'a-jf',
        name: 'Jellyfin',
        kind: SourceKind.jellyfin,
        address: 'http://192.168.1.107:8096',
        username: 'zyl',
        userId: 'user-1',
      ),
    );
    a.sources.secrets['a-jf'] = 'jellyfin-token';
    await a.runner.run('a');
    expect(space.wire.join(), isNot(contains('jellyfin-token')));

    await b.sync.pull('a');
    await b.runner.run('a');
    final created = b.sources.list.single;
    expect(created.userId, 'user-1');
    expect(b.sources.secrets[created.id], 'jellyfin-token');
  });

  test(
    'a media server reaches a device without the key and waits for sign-in',
    () async {
      final space = _Space(), key = spaceKeyFixture();
      final a = _device(space, key), b = _device(space, null);
      a.sources.list.add(
        const SourceConfig(
          id: 'a-plex',
          name: 'Plex',
          kind: SourceKind.plex,
          address: 'http://192.168.1.107:32400',
        ),
      );
      a.sources.secrets['a-plex'] = 'plex-token';
      await a.runner.run('a');
      await b.sync.pull('a');
      await b.runner.run('a');
      expect(b.sources.awaitingSignIn, {b.sources.list.single.id});
      expect(b.sources.secrets, isEmpty);
    },
  );

  test(
    'a cloud drive shares its account and folder, never its tokens',
    () async {
      final space = _Space(), key = spaceKeyFixture();
      final a = _device(space, key), b = _device(space, key);
      a.sources.list.add(
        const SourceConfig(
          id: 'a-od',
          name: 'OneDrive',
          kind: SourceKind.onedrive,
          address: 'onedrive://account',
          cloudDriveId: 'drive-1',
          cloudRootId: 'drive-1!movies',
        ),
      );
      a.sources.secrets['a-od'] = '{"refreshToken":"rotating-refresh"}';
      await a.runner.run('a');
      final uid = space.sources.keys.single;
      final values = space.configs['source:$uid']!['values'] as Map;
      expect(values['connection'], containsPair('cloud_drive_id', 'drive-1'));
      expect(values.containsKey('secret'), isFalse);

      await b.sync.pull('a');
      await b.runner.run('a');
      final created = b.sources.list.single;
      expect(created.cloudDriveId, 'drive-1');
      expect(created.cloudRootId, 'drive-1!movies');
      expect(b.sources.awaitingSignIn, {created.id});

      // Signing in on this device keeps its tokens on this device.
      b.sources.secrets[created.id] = '{"refreshToken":"b-refresh"}';
      await b.runner.run('a');
      await a.sync.pull('a');
      await a.runner.run('a');
      expect(space.wire.join(), isNot(contains('refresh')));
      expect(a.sources.secrets['a-od'], contains('rotating-refresh'));
    },
  );
}
