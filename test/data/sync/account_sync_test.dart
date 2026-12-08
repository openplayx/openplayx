import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/library/library_database.dart';
import 'package:openplayx/data/library/library_repository.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/data/sync/sync_service.dart';
import 'package:openplayx/data/sync/sync_store.dart';

const resource = '11111111-1111-4111-8111-111111111111';
const source = '22222222-2222-4222-8222-222222222222';
void session(Database db, String? owner) {
  ConfigurationDatabase.writeSetting(
    db,
    'relay_account',
    'session',
    owner == null
        ? null
        : {
            'userId': owner,
            'accessToken': 'access-$owner',
            'refreshToken': 'refresh-$owner',
            'expiresAt': DateTime.now()
                .add(const Duration(hours: 1))
                .toIso8601String(),
          },
  );
}

Map<String, dynamic> progress({
  int version = 0,
  int position = 0,
  int epoch = 0,
}) => {
  'resource_uid': resource,
  'version': version,
  'position_ms': position,
  'duration_ms': 100000,
  'completed': false,
  'playback_epoch': epoch,
  'session_id': 'remote-session',
  'seq': 0,
};
({Database configuration, Database library, AccountSyncService sync}) setup(
  Future<http.Response> Function(http.Request) handler, {
  Future<http.Response> Function(http.Request)? clockHandler,
}) {
  final config = sqlite3.openInMemory(), library = sqlite3.openInMemory();
  ConfigurationDatabase.initialize(config);
  LibraryDatabase.initialize(library);
  session(config, 'a');
  final account = RelaySubscription(
    config,
    client: MockClient(
      (request) => request.url.path.endsWith('/clock')
          ? (clockHandler?.call(request) ??
                Future.value(http.Response('{}', 200)))
          : handler(request),
    ),
  );
  final sync = AccountSyncService(config, library, account: account);
  sync.store.put('a', 'meta', 'consent', {'enabled': true});
  addTearDown(() {
    sync.dispose();
    account.close();
    library.close();
    config.close();
  });
  return (configuration: config, library: library, sync: sync);
}

void main() {
  test(
    'clear fences a late clock probe for an older queued playback sample',
    () async {
      final clockStarted = Completer<Map<String, dynamic>>();
      final clockReply = Completer<http.Response>();
      final reports = <Map<String, dynamic>>[];
      final cleared = progress(version: 2, epoch: 2);
      final h = setup(
        (request) async {
          if (request.url.path.contains('/playback/')) {
            if (request.method == 'GET') {
              return http.Response(
                jsonEncode(progress(version: 1, position: 20000, epoch: 1)),
                200,
              );
            }
            final body = jsonDecode(request.body) as Map<String, dynamic>;
            if (request.url.path.endsWith('/state')) {
              return http.Response(jsonEncode({'current': cleared}), 200);
            }
            if (request.url.path.endsWith('/report')) {
              reports.add(body);
              return http.Response(
                jsonEncode({'accepted': false, 'current': cleared}),
                200,
              );
            }
          }
          return http.Response('{"error":{"code":"sync_unavailable"}}', 503);
        },
        clockHandler: (request) {
          clockStarted.complete(
            jsonDecode(request.body) as Map<String, dynamic>,
          );
          return clockReply.future;
        },
      );
      h.sync.store.put('a', 'resource_binding', 'local', {
        'local_id': 'local',
        'media_id': 'm',
        'resource_uid': resource,
      });
      h.sync.store.put('a', 'active', 'local', {
        'local_id': 'local',
        'local_session': 'older-session',
        'session_id': 'older-session',
        'resource_uid': resource,
        'playback_epoch': 1,
        'seq': 0,
        'closed': false,
      });
      h.sync.sample('local', 'older-session', 30000, 100000, event: 'exit');
      final probe = await clockStarted.future;
      await h.sync.setStateFor('local', 'clear');
      final laterTime = DateTime.now().millisecondsSinceEpoch + 10000;
      clockReply.complete(
        http.Response(
          jsonEncode({
            'writeClock': {
              'id': probe['operationId'],
              'time': laterTime,
              'source': 'server',
            },
          }),
          200,
        ),
      );
      await h.sync.flush('a');
      expect(reports, isNotEmpty);
      final stamp = reports.last['writeClock'] as Map;
      expect(stamp['source'], 'local');
      expect(stamp['time'] as int, lessThan(laterTime));
    },
  );

  test('import prepares source bindings and uses only the current space local history', () async {
    final h = setup((_) async => http.Response('{}', 503));
    h.library.execute('INSERT INTO media VALUES (?,?)', ['m', 'Movie']);
    for (final id in ['local', 'legacy', 'foreign']) {
      h.library.execute(
        'INSERT INTO resources(id,media_id,source,item,name) VALUES (?,?,?,?,?)',
        [id, 'm', 'test-source', id, 'Movie'],
      );
    }
    for (final id in ['local', 'legacy']) {
      h.library.execute(
        'INSERT INTO progress(resource_id,session,position,duration,updated_at) VALUES (?,?,?,?,?)',
        [id, 'old-session', 5000, 60000, 1],
      );
    }
    h.library.execute('INSERT INTO account_progress VALUES (?,?,?,?,?,?,?)', [
      'a',
      'local',
      'paused-session',
      21000,
      60000,
      2,
      0,
    ]);
    h.library.execute('INSERT INTO account_progress VALUES (?,?,?,?,?,?,?)', [
      'b',
      'foreign',
      'foreign-session',
      40000,
      60000,
      3,
      0,
    ]);
    var prepared = false;
    h.sync.sourceSync = (owner) async {
      prepared = true;
      for (final id in ['local', 'legacy', 'foreign']) {
        h.sync.store.put(owner, 'resource_binding', id, {
          'local_id': id,
          'resource_uid': id == 'local' ? resource : '$resource-$id',
        });
      }
      return true;
    };
    await h.sync.importLocalProgress();
    expect(prepared, isTrue);
    final reports = h.sync.store
        .pending('a')
        .where((item) => (item['path'] as String).endsWith('/report'))
        .map((item) => jsonDecode(item['body'] as String) as Map)
        .toList();
    // Only this Space's partition: pre-partition history (`progress`) and
    // other partitions are never imported.
    expect(reports.map((r) => r['position_ms']), [21000]);
    expect(h.sync.store.get('a', 'imported', 'legacy'), isNull);
    expect(h.sync.store.get('a', 'imported', 'foreign'), isNull);
    final count = h.sync.store.pending('a').length;
    await h.sync.importLocalProgress();
    expect(h.sync.store.pending('a'), hasLength(count));
  });

  test('account progress is isolated; old local records stay unclaimed; scan GC retains account state', () {
    final config = sqlite3.openInMemory(), db = sqlite3.openInMemory();
    final repo = LibraryRepository(db, configuration: config);
    addTearDown(repo.close);
    repo.insertMedia('media', 'Movie');
    repo.insertResource('local', 'media', 'source', 'item', 'Movie');
    repo.beginSession('local', 'local-session', 1);
    repo.saveProgress(100, 1000, 2, 0, 'local', 'local-session');
    session(config, 'a');
    expect(repo.checkpoint('local'), isEmpty);
    repo.beginSession('local', 'a-session', 3);
    repo.saveProgress(400, 1000, 4, 0, 'local', 'a-session');
    session(config, 'b');
    expect(repo.checkpoint('local'), isEmpty);
    repo.beginSession('local', 'b-session', 5);
    repo.saveProgress(700, 1000, 6, 0, 'local', 'b-session');
    session(config, 'a');
    expect(repo.checkpoint('local').single['position'], 400);
    session(config, null);
    expect(repo.checkpoint('local').single['position'], 100);
    // Without a Space, progress lives in the local partition.
    expect(
      db
          .select('SELECT account_id FROM account_progress ORDER BY 1')
          .map((r) => r['account_id']),
      ['a', 'b', 'local'],
    );
  });
  test('version 5 upgrade preserves progress and adds account tables', () {
    final db = sqlite3.openInMemory();
    addTearDown(db.close);
    LibraryDatabase.initialize(db);
    db.execute('INSERT INTO media VALUES (?,?)', ['m', 'Movie']);
    db.execute(
      'INSERT INTO resources(id,media_id,source,item,name) VALUES (?,?,?,?,?)',
      ['r', 'm', 's', 'i', 'Movie'],
    );
    db.execute(
      'INSERT INTO progress(resource_id,session,position,duration,updated_at) VALUES (?,?,?,?,?)',
      ['r', 'old', 123, 1000, 1],
    );
    db.execute('PRAGMA user_version=5');
    LibraryDatabase.initialize(db);
    expect(db.select('SELECT position FROM progress').single['position'], 123);
    expect(
      db.select('PRAGMA user_version').single.values.single,
      LibraryDatabase.version,
    );
  });
  test('configuration retry preserves mutation, payload and base after a lost response', () async {
    final requests = <Map<String, dynamic>>[];
    final h = setup((req) async {
      requests.add(jsonDecode(req.body) as Map<String, dynamic>);
      return requests.length == 1
          ? http.Response('{"error":{"code":"sync_unavailable"}}', 503)
          : http.Response(
              jsonEncode({
                'id': 'appearance',
                'version': 1,
                'values': {'themeMode': 'dark'},
              }),
              200,
            );
    });
    await expectLater(
      h.sync.patchConfig('appearance', {'themeMode': 'dark'}),
      throwsA(isA<RelayApiException>()),
    );
    await h.sync.patchConfig('appearance', {'themeMode': 'dark'});
    expect(requests[0], requests[1]);
    expect(h.sync.config('appearance')['version'], 1);
    expect(h.sync.proposals, isEmpty);
  });
  test('timestamp configuration delivery accepts stale versions and keeps unrelated cloud fields', () async {
    final writes = <Map<String, dynamic>>[];
    final h = setup((r) async {
      writes.add(jsonDecode(r.body) as Map<String, dynamic>);
      return http.Response(
        '{"version":3,"values":{"themeMode":"dark","language":"en"}}',
        200,
      );
    });
    h.sync.cacheConfig('a', 'appearance', {
      'version': 1,
      'values': {'themeMode': 'light', 'language': 'zh'},
    });
    await h.sync.patchConfig('appearance', {'themeMode': 'dark'});
    expect(writes, hasLength(1));
    expect(writes.single['writeClock'], isNotNull);
    expect(h.sync.config('appearance')['values']['language'], 'en');
  });
  test(
    'a cloud timestamp winner is acknowledged without a retained conflict',
    () async {
      final h = setup(
        (_) async =>
            http.Response('{"version":2,"values":{"themeMode":"light"}}', 200),
      );
      h.sync.cacheConfig('a', 'appearance', {
        'version': 1,
        'values': {'themeMode': 'system'},
      });
      await h.sync.patchConfig('appearance', {'themeMode': 'dark'});
      expect(h.sync.proposals, isEmpty);
      expect(h.sync.config('appearance')['values']['themeMode'], 'light');
    },
  );
  test('uncertain online start retries exactly, then fills epoch before first sample upload', () async {
    final starts = <Map<String, dynamic>>[], reports = <Map<String, dynamic>>[];
    final h = setup((req) async {
      if (req.method == 'GET') {
        return http.Response(
          jsonEncode(
            req.url.path.contains('/configs/')
                ? {'version': 0, 'values': <String, dynamic>{}}
                : progress(version: 3, position: 20000, epoch: 3),
          ),
          200,
        );
      }
      final body = jsonDecode(req.body) as Map<String, dynamic>;
      if (req.url.path.endsWith('/start')) {
        starts.add(body);
        if (starts.length == 1) {
          return http.Response('{"error":{"code":"sync_unavailable"}}', 503);
        }
        return http.Response(
          jsonEncode({
            'session': {'session_id': body['sessionId'], 'report_epoch': 4},
            'current': progress(version: 4, position: 20000, epoch: 4),
          }),
          200,
        );
      }
      if (req.url.path.endsWith('/report')) {
        reports.add(body);
        return http.Response(
          jsonEncode({
            'accepted': true,
            'current': progress(version: 5, position: 30000, epoch: 4),
          }),
          200,
        );
      }
      return http.Response('{"error":{"code":"sync_unavailable"}}', 503);
    });
    h.library.execute('INSERT INTO media VALUES (?,?)', ['m', 'Movie']);
    h.library.execute(
      'INSERT INTO resources(id,media_id,source,item,name) VALUES (?,?,?,?,?)',
      ['local', 'm', 'src', 'item', 'Movie'],
    );
    h.sync.store.put('a', 'resource_binding', 'local', {
      'local_id': 'local',
      'media_id': 'm',
      'resource_uid': resource,
      'source_uid': source,
    });
    await h.sync.begin('local', 'local-session');
    h.sync.sample('local', 'local-session', 30000, 100000, event: 'pause');
    // sample triggers a background sync. Its intentionally failed device request
    // leaves the durable queue available for this direct retry.
    await h.sync.synchronize();
    await h.sync.flush('a');
    expect(starts.length, 2);
    expect({...starts.last}..remove('writeClock'), starts.first);
    expect(reports.single['playbackEpoch'], 4);
    expect(reports.single['seq'], 1);
    expect(h.sync.pendingCount, 0);
  });
  test(
    'late response after account switch is rejected before storage',
    () async {
      final gate = Completer<http.Response>();
      final h = setup((req) => gate.future);
      final pending = h.sync.readConfig('appearance');
      session(h.configuration, 'b');
      gate.complete(
        http.Response(
          '{"id":"appearance","version":4,"values":{"themeMode":"dark"}}',
          200,
        ),
      );
      await expectLater(pending, throwsStateError);
      expect(h.sync.store.get('a', 'config', 'appearance'), isNull);
      expect(h.sync.store.get('b', 'config', 'appearance'), isNull);
    },
  );
  test(
    'cloud cursor and objects roll back together when a page is malformed',
    () async {
      final h = setup(
        (req) async => http.Response(
          jsonEncode({
            'items': [
              {
                'kind': 'config',
                'id': 'appearance',
                'data': {'version': 1, 'values': <String, dynamic>{}},
              },
              {'kind': 'resource', 'id': resource, 'data': null},
            ],
            'cursor': 2,
            'until': 2,
            'has_more': false,
          }),
          200,
        ),
      );
      await expectLater(h.sync.pull('a'), throwsA(anything));
      expect(h.sync.store.get('a', 'meta', 'cursor'), isNull);
      expect(h.sync.store.get('a', 'config', 'appearance'), isNull);
    },
  );
  test('cached progress never moves backwards in version on a replay', () {
    final h = setup((req) async => http.Response('{}', 200));
    h.sync.cacheProgress('a', progress(version: 8, position: 60000));
    h.sync.cacheProgress('a', progress(version: 4, position: 20000));
    expect(h.sync.store.get('a', 'progress', resource)?['position_ms'], 60000);
  });
  test(
    'UUIDs are independent of paths and account queue records survive reopen',
    () {
      final db = sqlite3.openInMemory();
      addTearDown(db.close);
      final first = SyncStore(db), id = SyncStore.newId();
      expect(id, matches(RegExp(r'^[a-f0-9-]{36}$')));
      first.enqueue('a', '/playback/report', {'mutation_id': id, 'seq': 1});
      final reopened = SyncStore(db);
      expect(reopened.pending('a').single['id'], id);
      expect(reopened.pending('b'), isEmpty);
    },
  );
  test('catalog projection reuses one resource across verified endpoints and hides other account scopes', () {
    final h = setup((req) async => http.Response('{}', 200));
    for (final local in ['nas-lan', 'nas-vpn']) {
      h.configuration.execute(
        'INSERT INTO plugin_instance_configs(instance_id,plugin_id,config_json,config_version,revision,enabled_desired,secret,owner) VALUES (?,?,?,?,?,?,?,?)',
        [local, 'smb', '{}', 2, 1, 1, null, 'a'],
      );
      h.sync.store.put('a', 'source_binding', local, {
        'local_id': local,
        'source_uid': source,
        'root': '/Media',
      });
    }
    h.sync.store.put('a', 'resource', resource, {
      'resource_uid': resource,
      'media_uid': 'movie-uid',
      'source_uid': source,
      'item_id': 'movie.mkv',
      'name': 'Movie',
      'generation': 'initial',
      'version': 1,
    });
    h.sync.store.put('a', 'locator', 'locator', {
      'source_uid': source,
      'item_id': 'movie.mkv',
      'resource_uid': resource,
      'version': 1,
    });
    h.sync.projectCatalog('a');
    expect(h.library.select('SELECT * FROM resources').length, 1);
    expect(h.library.select('SELECT * FROM resource_locators').length, 2);
    final repo = LibraryRepository(h.library, configuration: h.configuration);
    expect(repo.fileSources().length, 2);
    session(h.configuration, 'b');
    expect(repo.fileSources(), isEmpty);
    expect(repo.enabledFileSourceIds(), isEmpty);
  });
  test('rootless SMB projection and scanning reuse the same file identity', () {
    final h = setup((req) async => http.Response('{}', 200));
    h.configuration.execute(
      'INSERT INTO plugin_instance_configs(instance_id,plugin_id,config_json,config_version,revision,enabled_desired,secret) VALUES (?,?,?,?,?,?,?)',
      ['nas', 'smb', '{}', 2, 1, 1, null],
    );
    h.sync.store.put('a', 'source_binding', 'nas', {
      'local_id': 'nas',
      'source_uid': source,
      'root': '',
    });
    h.sync.store.put('a', 'resource', resource, {
      'resource_uid': resource,
      'media_uid': 'movie',
      'source_uid': source,
      'item_id': 'share/King.of.Beggars.mkv',
      'name': 'King.of.Beggars',
      'generation': 'initial',
      'version': 1,
    });
    h.sync.store.put('a', 'locator', 'locator', {
      'source_uid': source,
      'item_id': 'share/King.of.Beggars.mkv',
      'resource_uid': resource,
      'version': 1,
    });
    final repo = LibraryRepository.reader(h.library, h.configuration);
    repo.insertMedia('scraped', '武状元苏乞儿');
    repo.insertResource(
      'original',
      'scraped',
      'nas',
      '/share/King.of.Beggars.mkv',
      'King.of.Beggars',
    );
    repo.insertLocator('nas', '/share/King.of.Beggars.mkv', 'original');
    h.sync.projectCatalog('a');
    expect(h.library.select('SELECT * FROM resources'), hasLength(1));
    expect(
      repo.resourceFor('nas', 'share/King.of.Beggars.mkv').single['id'],
      'original',
    );
    expect(
      repo
          .mediaForLocator('nas', '/share/King.of.Beggars.mkv')
          .single['media_id'],
      'scraped',
    );
    expect(h.sync.resourceBinding('original')?['resource_uid'], resource);
    h.configuration.execute(
      'INSERT INTO plugin_instance_configs(instance_id,plugin_id,config_json,config_version,revision,enabled_desired,secret) VALUES (?,?,?,?,?,?,?)',
      ['nas-vpn', 'smb', '{}', 2, 1, 1, null],
    );
    h.sync.store.put('a', 'source_binding', 'nas-vpn', {
      'local_id': 'nas-vpn',
      'source_uid': source,
      'root': '',
    });
    h.sync.projectCatalog('a');
    expect(h.library.select('SELECT * FROM resources'), hasLength(1));
    expect(
      repo.resourceFor('nas-vpn', '/share/King.of.Beggars.mkv').single['id'],
      'original',
    );
  });

  test('continue watching collapses legacy cloud aliases before paging and prefers scraped metadata', () {
    final h = setup((req) async => http.Response('{}', 200));
    final repo = LibraryRepository.reader(h.library, h.configuration);
    repo.insertFileSource('files', 'nas', null, null);
    for (final id in ['raw', 'scraped', 'other']) {
      repo.insertMedia(id, id == 'scraped' ? '武状元苏乞儿' : 'King.of.Beggars');
      repo.insertResource(id, id, 'nas', id, id);
      repo.observeResource('files', id, 'scan');
      repo.beginSession(id, 'session-$id', 1);
      repo.saveProgress(53000, 600000, 2, 0, id, 'session-$id');
      h.sync.store.put('a', 'resource_binding', id, {
        'local_id': id,
        'media_id': id,
        'resource_uid': id == 'other' ? 'another-resource' : resource,
      });
    }
    h.library.execute(
      'INSERT INTO metadata_state(media_id,fallback_title,association) VALUES (?,?,?)',
      [
        'scraped',
        '武状元苏乞儿',
        jsonEncode({'provider': 'tmdb', 'kind': 'movie', 'id': '5813'}),
      ],
    );
    expect(repo.continueWatching(20).map((r) => r['id']), ['other', 'scraped']);
    expect(repo.continueWatching(1, 1).single['id'], 'scraped');
    // A later completion must not resurrect a stale alias's resume point.
    repo.saveProgress(600000, 600000, 3, 1, 'raw', 'session-raw');
    expect(repo.continueWatching(20).map((r) => r['id']), ['other']);
    // A different account's mappings cannot collapse this account's files.
    session(h.configuration, 'b');
    for (final id in ['raw', 'scraped']) {
      repo.beginSession(id, 'b-$id', 3);
      repo.saveProgress(100, 1000, 4, 0, id, 'b-$id');
    }
    expect(repo.continueWatching(20), hasLength(2));
  });
  test(
    'a delayed retry retains its clock and accepts a newer cloud winner',
    () async {
      final writes = <String>[];
      final h = setup((r) async {
        writes.add(r.body);
        return writes.length == 1
            ? http.Response('{"error":{"code":"sync_unavailable"}}', 503)
            : http.Response(
                '{"version":2,"values":{"themeMode":"light"}}',
                200,
              );
      });
      await expectLater(
        h.sync.patchConfig('appearance', {'themeMode': 'dark'}),
        throwsA(isA<RelayApiException>()),
      );
      await h.sync.patchConfig('appearance', {'themeMode': 'dark'});
      expect(writes[0], writes[1]);
      expect(h.sync.proposals, isEmpty);
      expect(h.sync.config('appearance')['values']['themeMode'], 'light');
    },
  );
  test('first offline session keeps stable samples before its resource can be registered', () async {
    final h = setup((req) async => throw http.ClientException('offline'));
    h.library.execute('INSERT INTO media VALUES (?,?)', ['m', 'Movie']);
    h.library.execute(
      'INSERT INTO resources(id,media_id,source,item,name) VALUES (?,?,?,?,?)',
      ['local', 'm', 'src', 'movie.mkv', 'Movie'],
    );
    h.sync.store.put('a', 'source_binding', 'src', {
      'local_id': 'src',
      'source_uid': source,
      'root': '',
    });
    expect(await h.sync.begin('local', 'local-session'), isNull);
    h.sync.sample('local', 'local-session', 20000, 100000, event: 'pause');
    await h.sync.synchronize();
    final samples = h.sync.store.all('a', 'unmapped_sample');
    expect(samples.length, 1);
    h.sync.store.put('a', 'resource_binding', 'local', {
      'local_id': 'local',
      'media_id': 'm',
      'resource_uid': resource,
      'generation': 'initial',
    });
    h.sync.materializeOfflineSessions('a');
    final queue = h.sync.store.pending('a');
    expect(queue.length, 2);
    expect(jsonDecode(queue.first['body'] as String)['offline'], true);
    expect(
      jsonDecode(queue.last['body'] as String)['mutation_id'],
      samples.single['mutation_id'],
    );
    h.sync.materializeOfflineSessions('a');
    expect(h.sync.store.pending('a').length, 2);
  });
  test('closed player projections replace the local session fence as well as the position', () {
    final h = setup((req) async => http.Response('{}', 200));
    h.library.execute('INSERT INTO account_progress VALUES (?,?,?,?,?,?,?)', [
      'a',
      'local',
      'old-local-session',
      10000,
      100000,
      1,
      0,
    ]);
    h.sync.store.put('a', 'resource_binding', 'local', {
      'local_id': 'local',
      'media_id': 'm',
      'resource_uid': resource,
    });
    h.sync.cacheProgress('a', progress(version: 2, position: 0, epoch: 2));
    h.library.execute(
      'UPDATE account_progress SET position=90000 WHERE account_id=? AND resource_id=? AND session=?',
      ['a', 'local', 'old-local-session'],
    );
    expect(
      h.library
          .select('SELECT position FROM account_progress')
          .single['position'],
      0,
    );
  });
}
