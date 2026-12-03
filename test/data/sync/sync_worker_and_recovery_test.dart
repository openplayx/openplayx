import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/data/library/library_work_executor.dart';
import 'package:openplayx/data/sync/sync_service.dart';
import 'package:openplayx/data/library/scan_status.dart';
import 'package:openplayx/capabilities/space/space_model.dart';

import 'account_sync_test.dart' show setup, source, resource, progress;

class _Worker implements LibraryWorkExecutor {
  final calls = <(String, Map<String, Object?>)>[];
  List<Map<String, Object?>> rows = [];
  bool fail = false;
  @override
  Future<Object?> request(
    String operation,
    Map<String, Object?> arguments,
  ) async {
    calls.add((operation, arguments));
    if (operation == 'catalogStart') return rows.length;
    if (operation == 'catalogPage') {
      if (fail) throw StateError('worker unavailable');
      return arguments['last'] == ''
          ? rows.map((e) => {...e}).toList()
          : <Map<String, Object?>>[];
    }
    return null;
  }

  @override
  void close() {}
}

void main() {
  test('offline ordered state changes and deferred subtitles drain after resource binding appears', () async {
    final sent = <Map<String, dynamic>>[];
    var version = 0;
    final h = setup((request) async {
      final path = request.url.path;
      if (path.endsWith('/devices/register')) {
        return http.Response('{"device_id":"device","role":"admin"}', 200);
      }
      if (path.endsWith('/changes')) {
        return http.Response('{"items":[],"cursor":0,"until":0}', 200);
      }
      if (path.endsWith('/state')) {
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        sent.add(body);
        return http.Response(
          jsonEncode({
            'current': {
              ...progress(version: ++version),
              'completed': body['state'] == 'watched',
            },
          }),
          200,
        );
      }
      if (path.contains('/configs/')) {
        final document = request.url.pathSegments.last;
        return http.Response(
          jsonEncode({
            'id': document,
            'version': request.method == 'PATCH' ? 1 : 0,
            'values': {'language': 'en'},
          }),
          200,
        );
      }
      return http.Response('{"items":[]}', 200);
    });
    h.library.execute("INSERT INTO media VALUES ('m','Movie')");
    h.library.execute(
      "INSERT INTO resources(id,media_id,source,item,name) VALUES ('local','m','nas','film.mkv','Movie')",
    );
    h.sync.saveLocalSubtitleRule('local', {'language': 'en'});
    h.sync.saveLocalState('local', 'watched');
    h.sync.saveLocalState('local', 'unwatched');
    expect(h.sync.store.all('a', 'subtitle_edit'), hasLength(1));
    expect(h.sync.store.all('a', 'data_operation'), hasLength(2));
    h.sync.store.put('a', 'resource_binding', 'local', {
      'local_id': 'local',
      'media_id': 'm',
      'resource_uid': resource,
    });
    await h.sync.synchronize();
    expect(h.sync.error, isNull);
    expect(sent.map((v) => v['state']), ['watched', 'unwatched']);
    expect(
      sent.last['baseVersion'],
      1,
      reason: 'Successors rebase on the acknowledged predecessor',
    );
    expect(h.sync.store.all('a', 'data_operation'), isEmpty);
    expect(h.sync.store.all('a', 'subtitle_edit'), isEmpty);
    expect(h.sync.store.all('a', 'data_ack'), isEmpty);
    expect(h.sync.config('subtitle:resource:$resource')['values'], {
      'language': 'en',
    });
    expect(h.sync.localProgress(resource)['completed'], isFalse);
  });

  test('replacement retries keep the same generation and series subtitle settings use the shared document', () async {
    final registrations = <Map<String, dynamic>>[];
    var fail = true;
    final h = setup((request) async {
      if (request.url.path.endsWith('/resources/register')) {
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        registrations.add(body);
        if (fail) {
          return http.Response('{"error":{"code":"temporary_failure"}}', 503);
        }
        return http.Response(
          jsonEncode({
            'resource_uid': 'replacement',
            'source_uid': source,
            'item_id': body['itemId'],
            'name': 'Episode',
            'generation': body['generation'],
          }),
          200,
        );
      }
      if (request.url.path.endsWith('/media/register')) {
        return http.Response('{"media_uid":"series-uid"}', 200);
      }
      if (request.url.path.contains('/configs/')) {
        return http.Response(
          '{"id":"subtitle:series:series-uid","version":1,"values":{"language":"en"}}',
          200,
        );
      }
      return http.Response('{"error":{"code":"sync_unavailable"}}', 503);
    });
    h.library.execute(
      "INSERT INTO media VALUES ('episode','Episode'),('show','Show')",
    );
    h.library.execute(
      "INSERT INTO resources(id,media_id,source,item,name) VALUES ('local','episode','nas','/share/episode.mkv','Episode')",
    );
    h.library.execute(
      'INSERT INTO metadata_state(media_id,fallback_title,association) VALUES (?,?,?)',
      [
        'episode',
        'Episode',
        jsonEncode({'provider': 'tmdb', 'kind': 'episode', 'id': 'episode-id'}),
      ],
    );
    h.library.execute(
      'INSERT INTO metadata_state(media_id,fallback_title,association) VALUES (?,?,?)',
      [
        'show',
        'Show',
        jsonEncode({'provider': 'tmdb', 'kind': 'series', 'id': 'show-id'}),
      ],
    );
    h.library.execute(
      "INSERT INTO metadata_relations VALUES ('show','episode')",
    );
    final binding = {'local_id': 'nas', 'source_uid': source, 'root': '/share'};
    h.sync.store.put('a', 'source_binding', 'nas', binding);
    h.sync.store.put('a', 'resource_binding', 'local', {
      'local_id': 'local',
      'media_id': 'episode',
      'resource_uid': resource,
      'locator_version': 3,
      'name': 'Episode',
    });
    expect(h.sync.metadataKeyFor('episode'), 'tmdb:episode:episode-id');
    expect(h.sync.metadataKeyFor('absent'), isNull);
    await expectLater(
      h.sync.replaceResource('local'),
      throwsA(isA<Exception>()),
    );
    final generation = h.sync.store.get(
      'a',
      'replacement',
      'replace:local',
    )!['generation'];
    fail = false;
    await h.sync.replaceResource('local');
    expect(registrations.map((r) => r['generation']), [generation, generation]);
    expect(registrations.last['confirmedReplacement'], isTrue);
    expect(registrations.last['baseLocatorVersion'], 3);
    expect(registrations.last['metadataKey'], 'tmdb:episode:episode-id');
    expect(h.sync.store.get('a', 'replacement', 'replace:local'), isNull);
    await h.sync.ensureSeries('local');
    expect(h.sync.seriesDocument('local'), 'subtitle:series:series-uid');
    await h.sync.saveSubtitleRule('local', {'language': 'en'});
    expect(h.sync.config('subtitle:series:series-uid')['values'], {
      'language': 'en',
    });
    await h.sync.saveSubtitleRule('local', {
      'language': 'fr',
    }, onlyResource: true);
    expect(
      h.sync.resourceBinding('local')!['resource_uid'],
      resource,
      reason: 'Replacement registration leaves the old local locator bound until projection confirms it',
    );
  });
  test('Space model returns detached snapshots and stages playback and settings while offline', () async {
    final h = setup(
      (_) async => http.Response('{"error":{"code":"offline"}}', 503),
    );
    h.library.execute("INSERT INTO media VALUES ('m','Movie')");
    h.library.execute(
      "INSERT INTO resources(id,media_id,source,item,name) VALUES ('local','m','nas','film.mkv','Movie')",
    );
    h.sync.store.put('a', 'resource_binding', 'local', {
      'local_id': 'local',
      'media_id': 'm',
      'resource_uid': resource,
      'name': 'Movie',
    });
    h.sync.store.put('a', 'source_binding', 'nas', {
      'local_id': 'nas',
      'source_uid': source,
    });
    final model = SpaceModel(h.sync);
    addTearDown(model.dispose);
    expect(model.resources.single['local_id'], 'local');
    expect(
      () => model.resources.single['name'] = 'forged',
      throwsUnsupportedError,
    );
    expect(model.sourceBindings().single['source_uid'], source);
    expect(model.resourceBinding('missing'), isNull);
    await model.patchConfig('appearance', {
      'nested': {
        'palette': ['dark'],
      },
    });
    final config = await model.readConfig('appearance');
    expect(
      () => (config['values'] as Map)['nested']['palette'].add('light'),
      throwsUnsupportedError,
    );
    final active = await model.begin('local', 'play-session');
    expect(active, isNull, reason: 'A first session has no remote baseline');
    expect(
      h.sync.store.get('a', 'active', 'local')!['local_session'],
      'play-session',
    );
    model.sample('local', 'play-session', 1000, 10000, event: 'pause');
    model.end('local', 'play-session');
    await model.setStateFor('local', 'watched');
    h.sync.store.put('a', 'checkpoint', 'checkpoint', {
      ...progress(version: 1),
      'resource_uid': resource,
      'checkpoint_id': 'checkpoint',
    });
    await model.restore(resource, 'checkpoint', 1);
    await model.saveSubtitleRule('local', {
      'language': 'en',
    }, onlyResource: true);
    expect(model.subtitleRule('local'), isNotNull);
    expect(model.cachedProgress(resource), isNotEmpty);
    expect(model.cachedHistory(resource), isA<List<dynamic>>());
    expect(model.pendingCount, greaterThan(0));
    expect(model.pendingConfigUploads, greaterThan(0));
    expect(model.pendingProgressUploads, greaterThanOrEqualTo(0));
    expect(model.pendingProgressUnmapped, 0);
    expect(model.mediaRevision, greaterThanOrEqualTo(0));
    expect(model.watchGroupId, 'default');
    expect(model.accountId, 'a');
    expect(model.catalogProgress, isNull);
    expect(model.busy, isFalse);
    expect(model.deviceRole, isNull);
    expect(model.deviceName('unknown'), isNotEmpty);
    model.disable();
    expect(model.enabled, isFalse);
  });

  test('only completed scans publish availability, in bounded batches with durable clocks', () async {
    final uploads = <List<dynamic>>[];
    final h = setup((request) async {
      final path = request.url.path;
      if (path.endsWith('/devices/register')) {
        return http.Response('{"device_id":"device","role":"admin"}', 200);
      }
      if (path.endsWith('/changes')) {
        return http.Response('{"items":[],"cursor":0,"until":0}', 200);
      }
      if (path.endsWith('/resources/batch')) {
        final items = (jsonDecode(request.body) as Map<String, dynamic>)['items'] as List<dynamic>;
        uploads.add(items);
        return http.Response(
          jsonEncode({
            'items': [
              for (final item in items)
                {
                  'resource_uid': 'r-${item['itemId']}',
                  'source_uid': source,
                  'item_id': item['itemId'],
                  'generation': 'initial',
                  'name': item['name'],
                  'available': item['available'],
                },
            ],
          }),
          200,
        );
      }
      return http.Response('{"items":[]}', 200);
    });
    h.library.execute("INSERT INTO media VALUES ('movie','Movie')");
    h.library.execute(
      'INSERT INTO file_source_state(file_source_id,status) VALUES (?,?)',
      ['scan', ScanStatus.done],
    );
    h.library.execute(
      "INSERT INTO scan_clocks VALUES ('scan','completed-scan',100)",
    );
    for (var i = 0; i < 27; i++) {
      final id = 'local-$i', remote = 'r-$i.mkv';
      h.library.execute(
        'INSERT INTO resources(id,media_id,source,item,name) VALUES (?,?,?,?,?)',
        [id, 'movie', 'nas', '$i.mkv', 'Movie $i'],
      );
      h.library.execute('INSERT INTO evidence VALUES (?,?,?,?)', [
        'scan',
        id,
        'scan-1',
        i.isEven ? 1 : 0,
      ]);
      h.sync.store.put('a', 'resource_binding', id, {
        'local_id': id,
        'resource_uid': remote,
      });
      h.sync.store.put('a', 'resource', remote, {
        'resource_uid': remote,
        'source_uid': source,
        'item_id': '$i.mkv',
        'generation': 'initial',
        'name': 'Movie $i',
      });
    }
    await h.sync.synchronize();
    expect(h.sync.error, isNull);
    expect(uploads.map((b) => b.length), [25, 2]);
    expect(
      uploads.expand((b) => b).where((i) => i['available'] == false),
      hasLength(13),
    );
    expect(h.sync.store.all('a', 'availability_observation'), hasLength(27));
    await h.sync.synchronize();
    expect(
      uploads,
      hasLength(2),
      reason: 'Acknowledged observations are not uploaded twice',
    );
    h.library.execute('UPDATE file_source_state SET status=?', [
      ScanStatus.scanning,
    ]);
    h.library.execute("UPDATE evidence SET available=0,seen='scan-2'");
    await h.sync.synchronize();
    expect(
      uploads,
      hasLength(2),
      reason: 'An interrupted scan cannot mark media unavailable',
    );
    h.library.execute('UPDATE file_source_state SET status=?', [
      ScanStatus.done,
    ]);
    await h.sync.synchronize();
    expect(uploads, hasLength(4));
    expect(uploads.last.every((item) => item['available'] == false), isTrue);
  });

  test('worker catalogs new batches, updates identities and resumes from its cursor', () async {
    final batches = <List<dynamic>>[];
    final h = setup((request) async {
      final body = jsonDecode(request.body) as Map<String, dynamic>;
      if (request.url.path.endsWith('/batch')) {
        final items = body['items'] as List<dynamic>;
        batches.add(items);
        return http.Response(
          jsonEncode({
            'items': [
              for (final v in items)
                {...v as Map, 'resource_uid': 'r-${v['itemId']}', 'version': 1},
            ],
          }),
          200,
        );
      }
      return http.Response(
        jsonEncode({
          'resource_uid': 'existing-remote',
          'version': 2,
          'metadata_key': body['metadataKey'],
        }),
        200,
      );
    });
    final worker = _Worker();
    final sync = AccountSyncService(
      h.configuration,
      h.library,
      account: h.sync.account,
      executor: () => worker,
    );
    addTearDown(sync.dispose);
    h.library.execute(
      "UPDATE library_revision SET revision=5 WHERE domain='catalog'",
    );
    sync.store.put('a', 'source', source, {'protocol': 'smb'});
    sync.store.put('a', 'source_binding', 'nas', {
      'local_id': 'nas',
      'source_uid': source,
      'root': '/share',
    });
    worker.rows = [
      for (var i = 0; i < 27; i++)
        {
          'id': 'local-$i',
          'media_id': 'm-$i',
          'item': '/share/$i.mkv',
          'name': 'Movie $i',
          'association': i == 0
              ? jsonEncode({'provider': 'tmdb', 'kind': 'movie', 'id': '1'})
              : null,
        },
      {
        'id': 'existing',
        'media_id': 'existing-media',
        'item': '/share/existing.mkv',
        'name': 'Existing',
        'association': jsonEncode({
          'provider': 'imdb',
          'kind': 'movie',
          'id': 'tt123',
        }),
        'mapping': {
          'resource_uid': 'existing-remote',
          'version': 1,
          'metadata_key': null,
        },
      },
    ];
    await sync.catalog('a');
    expect(batches.map((e) => e.length), [25, 2]);
    expect(batches.first.first['metadataKey'], 'tmdb:movie:1');
    expect(sync.store.all('a', 'resource_binding'), hasLength(28));
    expect(
      sync.resourceBinding('existing')!['metadata_key'],
      'imdb:movie:tt123',
    );
    expect(worker.calls.last.$1, 'catalogEnd');
    final calls = worker.calls.length;
    await sync.catalog('a');
    expect(
      worker.calls.length,
      calls,
      reason: 'Unchanged catalog revision does not repeat network work',
    );
    h.library.execute(
      "UPDATE library_revision SET revision=6 WHERE domain='catalog'",
    );
    worker.fail = true;
    await expectLater(sync.catalog('a'), throwsStateError);
    expect(
      worker.calls.last.$1,
      'catalogEnd',
      reason: 'Failed worker pages release their snapshot',
    );
    expect(sync.store.get('a', 'catalog_cursor', 'nas')!['revision'], 5);
  });
  test(
    'worker projections and progress replay preserve bounded resource deltas',
    () async {
      final h = setup((_) async => http.Response('{}', 200));
      final worker = _Worker();
      final sync = AccountSyncService(
        h.configuration,
        h.library,
        account: h.sync.account,
        executor: () => worker,
      );
      addTearDown(sync.dispose);
      sync.store.put('a', 'resource', resource, {
        'resource_uid': resource,
        'source_uid': source,
        'item_id': 'film.mkv',
        'generation': 'initial',
      });
      await sync.projectCatalogBatched('a', batchSize: 2);
      expect(worker.calls.last.$1, 'projectCatalog');
      expect(worker.calls.last.$2['batchSize'], 2);
      expect(worker.calls.last.$2['ids'], isNull);
      await sync.replayProgress('a');
      expect(worker.calls.last.$1, 'cacheProgress');
      sync.store.put('a', 'resource', resource, {
        'resource_uid': resource,
        'source_uid': source,
        'item_id': 'film.mkv',
        'generation': 'initial',
        'version': 2,
      });
      await sync.projectCatalogBatched('a');
      expect(worker.calls.last.$2['ids'], contains(resource));
    },
  );
  test('restore, explicit watched state and candidate acceptance replace local checkpoints', () async {
    final commands = <Map<String, dynamic>>[];
    var version = 0;
    final h = setup((request) async {
      if (request.method == 'GET') {
        return http.Response(jsonEncode(progress(version: version)), 200);
      }
      final body = jsonDecode(request.body) as Map<String, dynamic>;
      commands.add(body);
      return http.Response(
        jsonEncode({
          'current': {
            ...progress(version: ++version, position: 42000),
            'watch_group_id': 'default',
          },
        }),
        200,
      );
    });
    h.library.execute("INSERT INTO media VALUES ('m','Movie')");
    h.library.execute(
      "INSERT INTO resources(id,media_id,source,item,name) VALUES ('local','m','nas','film.mkv','Movie')",
    );
    h.sync.store.put('a', 'resource_binding', 'local', {
      'local_id': 'local',
      'resource_uid': resource,
    });
    h.sync.store.put('a', 'local_checkpoint', 'local', {'position_ms': 123});
    await h.sync.restore(resource, 'saved-checkpoint', 0);
    expect(commands.last['checkpointId'], 'saved-checkpoint');
    expect(h.sync.store.get('a', 'local_checkpoint', 'local'), isNull);
    await h.sync.setStateFor('local', 'watched');
    expect(commands.last['state'], 'watched');
    final candidate = {
      'resource_uid': resource,
      'session_id': 'candidate',
      'seq': 7,
    };
    h.sync.store.put('a', 'candidate', 'candidate', candidate);
    expect(h.sync.candidates, hasLength(1));
    await h.sync.acceptCandidate(candidate, version);
    expect(commands.last['sourceSeq'], 7);
    expect(h.sync.candidates, isEmpty);
    expect(h.sync.store.get('a', 'progress', resource)!['position_ms'], 42000);
    await h.sync.setStateFor('absent', 'watched');
    expect(commands, hasLength(3));
  });
}
