import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/data/sync/sync_service.dart';

import '../../data/sync/account_sync_test.dart'
    show setup, resource, progress, session;
import '../../space_test_model.dart';

void main() {
  test('ordinary writes finish locally without issuing central requests', () async {
    var requests = 0;
    final h = setup((_) async {
      requests++;
      throw http.ClientException('offline');
    });
    final model = spaceTestModel(h.sync);
    h.library.execute('INSERT INTO media VALUES (?,?)', ['m', 'Movie']);
    h.library.execute(
      'INSERT INTO resources(id,media_id,source,item,name) VALUES (?,?,?,?,?)',
      ['local', 'm', 'nas', 'movie', 'Movie'],
    );
    h.sync.store.put('a', 'resource_binding', 'local', {
      'local_id': 'local',
      'media_id': 'm',
      'resource_uid': resource,
      'generation': 'initial',
    });
    h.sync.cacheProgress('a', progress(version: 1, position: 1000));
    h.sync.store.put('a', 'checkpoint', 'checkpoint', {
      ...progress(position: 2000),
      'checkpoint_id': 'checkpoint',
      'session_id': 'old',
      'seq': 1,
    });
    await model.patchConfig('appearance', {'language': 'en'});
    expect((await model.readConfig('appearance'))['values']['language'], 'en');
    await model.begin('local', 'player');
    model.sample('local', 'player', 1500, 100000);
    await model.saveSubtitleRule('local', {
      'language': 'zh',
    }, onlyResource: true);
    await model.setStateFor('local', 'watched');
    await model.restore(resource, 'checkpoint', 1);
    await model.acceptCandidate({
      ...progress(position: 3000),
      'session_id': 'old',
      'seq': 1,
    }, 1);
    await model.replaceResource('local');
    await model.importLocalProgress();
    expect(requests, 0);
    expect(model.config('appearance')['values']['language'], 'en');
    expect(model.cachedProgress(resource)['position_ms'], 3000);
    expect(model.subtitleRule('local')!['language'], 'zh');
    expect(h.sync.store.all('a', 'data_operation'), hasLength(3));
    expect(h.sync.store.all('a', 'replacement'), hasLength(1));
    expect(h.sync.store.all('a', 'import_pending'), hasLength(1));
    expect(h.sync.store.pending('a'), hasLength(2));
  });

  test(
    'background upload drains persisted configuration after local completion',
    () async {
      var version = 0;
      final writes = <String>[];
      final h = setup((request) async {
        if (request.url.path.contains('/configs/')) {
          writes.add(request.body);
          return http.Response(
            jsonEncode({
              'version': ++version,
              'values': {'language': 'en'},
            }),
            200,
          );
        }
        if (request.url.path.endsWith('/changes'))
          return http.Response(
            '{"items":[],"cursor":0,"until":0,"has_more":false}',
            200,
          );
        return http.Response('{"items":[],"device_id":"phone"}', 200);
      });
      final model = spaceTestModel(h.sync);
      await model.patchConfig('appearance', {'language': 'en'});
      expect(writes, isEmpty);
      expect(model.pendingConfigUploads, 1);
      await h.sync.synchronize();
      expect(writes, hasLength(1));
      expect(model.pendingConfigUploads, 0);
    },
  );

  test(
    'failed background upload leaves a durable value and stable retry identity',
    () async {
      var offline = true;
      final writes = <String>[];
      final h = setup((request) async {
        if (request.url.path.contains('/configs/')) {
          writes.add(request.body);
          if (offline) throw http.ClientException('offline');
          return http.Response('{"version":1,"values":{"language":"en"}}', 200);
        }
        if (request.url.path.endsWith('/changes'))
          return http.Response(
            '{"items":[],"cursor":0,"until":0,"has_more":false}',
            200,
          );
        return http.Response('{"items":[],"device_id":"phone"}', 200);
      });
      final model = spaceTestModel(h.sync);
      await model.patchConfig('appearance', {'language': 'en'});
      await h.sync.synchronize();
      expect(model.config('appearance')['values']['language'], 'en');
      expect(model.pendingConfigUploads, 1);
      expect(model.error, isNotNull);
      final reopened = AccountSyncService(
        h.configuration,
        h.library,
        account: h.sync.account,
      );
      addTearDown(reopened.dispose);
      offline = false;
      await reopened.synchronize();
      expect(writes, hasLength(2));
      expect(writes[0], writes[1]);
      expect(reopened.pendingConfigUploads, 0);
    },
  );

  test('registration still waits for server confirmation', () async {
    final gate = Completer<http.Response>();
    final h = setup((_) => gate.future);
    final model = spaceTestModel(h.sync);
    h.sync.store.put('a', 'meta', 'devices', {
      'items': [
        {'device_id': 'other'},
      ],
    });
    var completed = false;
    final operation = model.revokeDevice('other').then((_) => completed = true);
    await Future<void>.delayed(Duration.zero);
    expect(completed, isFalse);
    gate.complete(http.Response('{}', 200));
    await operation;
    expect(completed, isTrue);
  });

  test(
    'pending local progress survives remote pulls and an identity switch',
    () async {
      final h = setup((_) async => throw http.ClientException('offline'));
      final model = spaceTestModel(h.sync);
      h.sync.store.put('a', 'resource_binding', 'local', {
        'local_id': 'local',
        'resource_uid': resource,
      });
      h.sync.cacheProgress('a', progress(version: 1, position: 1000));
      await model.setStateFor('local', 'watched');
      h.sync.cacheProgress('a', progress(version: 2, position: 2000));
      expect(model.cachedProgress(resource)['completed'], isTrue);
      expect(h.sync.store.get('a', 'progress_remote', resource)!['version'], 2);
      session(h.configuration, 'b');
      expect(model.cachedProgress(resource)['completed'], isFalse);
      expect(h.sync.store.all('a', 'data_operation'), hasLength(1));
    },
  );
  test(
    'A to B to A edits preserve the last local choice before any upload',
    () async {
      final h = setup((_) async => throw http.ClientException('offline'));
      final model = spaceTestModel(h.sync);
      await model.patchConfig('appearance', {'language': 'en'});
      await model.patchConfig('appearance', {'language': 'zh-Hans'});
      await model.patchConfig('appearance', {'language': 'en'});
      expect(model.config('appearance')['values']['language'], 'en');
      expect(model.pendingConfigUploads, 3);
      h.sync.disable();
      await model.patchConfig('appearance', {'language': 'zh-Hant'});
      expect(model.config('appearance')['values']['language'], 'zh-Hant');
      expect(model.pendingConfigUploads, 4);
    },
  );

  test('background state writes preserve order and rebase only an acknowledged predecessor', () async {
    final writes = <Map<String, dynamic>>[];
    final h = setup((request) async {
      if (request.url.path.endsWith('/state')) {
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        writes.add(body);
        return http.Response(
          jsonEncode({
            'current': {
              'resource_uid': 'r',
              'version': writes.length,
              'position_ms': 0,
              'duration_ms': 1000,
              'completed': body['state'] == 'watched',
            },
          }),
          200,
        );
      }
      if (request.url.path.endsWith('/changes'))
        return http.Response(
          '{"items":[],"cursor":0,"until":0,"has_more":false}',
          200,
        );
      return http.Response('{"items":[],"device_id":"phone"}', 200);
    });
    final model = spaceTestModel(h.sync);
    h.sync.store.put('a', 'resource_binding', 'local', {
      'local_id': 'local',
      'resource_uid': 'r',
    });
    await model.setStateFor('local', 'watched');
    await model.setStateFor('local', 'unwatched');
    expect(writes, isEmpty);
    expect(model.cachedProgress('r')['completed'], isFalse);
    await h.sync.synchronize();
    expect(writes.map((p) => p['state']), ['watched', 'unwatched']);
    expect(writes[0]['baseVersion'], 0);
    expect(writes[1]['baseVersion'], 1);
    expect(h.sync.store.all('a', 'data_operation'), isEmpty);
    expect(model.cachedProgress('r')['completed'], isFalse);
  });

  test('an older local state is automatically replaced by the returned timestamp winner', () async {
    final remote = {
      'resource_uid': 'r',
      'version': 2,
      'position_ms': 0,
      'duration_ms': 1000,
      'completed': false,
    };
    final h = setup((request) async {
      if (request.url.path.endsWith('/state'))
        return http.Response(
          jsonEncode({'applied': false, 'current': remote}),
          200,
        );
      if (request.url.path.endsWith('/changes'))
        return http.Response(
          '{"items":[],"cursor":0,"until":0,"has_more":false}',
          200,
        );
      return http.Response('{"items":[],"device_id":"phone"}', 200);
    });
    final model = spaceTestModel(h.sync);
    h.sync.store.put('a', 'resource_binding', 'local', {
      'local_id': 'local',
      'resource_uid': 'r',
    });
    await model.setStateFor('local', 'watched');
    expect(model.cachedProgress('r')['completed'], isTrue);
    await h.sync.synchronize();
    expect(model.cachedProgress('r')['completed'], isFalse);
    expect(h.sync.store.all('a', 'data_operation'), isEmpty);
  });

  for (final actionFirst in [false, true]) {
    test(
      'playback checkpoints and local actions keep their order (actionFirst=$actionFirst)',
      () async {
        var version = 0;
        final order = <String>[];
        final bodies = <String, Map<String, dynamic>>{};
        final h = setup((request) async {
          final kind = request.url.path.split('/').last;
          if (['state', 'start', 'report'].contains(kind)) {
            order.add(kind);
            final body = jsonDecode(request.body) as Map<String, dynamic>;
            bodies[kind] = body;
            final current = {
              'resource_uid': 'r',
              'version': ++version,
              'position_ms': kind == 'report' ? 500 : 0,
              'duration_ms': 1000,
              'completed': kind == 'state',
              'session_id': body['sessionId'],
              'playback_epoch': version,
            };
            return http.Response(
              jsonEncode({
                'current': current,
                if (kind == 'start')
                  'session': {
                    'session_id': body['sessionId'],
                    'report_epoch': version,
                  },
                if (kind == 'report') 'accepted': true,
              }),
              200,
            );
          }
          if (request.url.path.endsWith('/changes'))
            return http.Response(
              '{"items":[],"cursor":0,"until":0,"has_more":false}',
              200,
            );
          return http.Response('{"items":[],"device_id":"phone"}', 200);
        });
        final model = spaceTestModel(h.sync);
        h.sync.store.put('a', 'resource_binding', 'local', {
          'local_id': 'local',
          'resource_uid': 'r',
        });
        if (actionFirst) await model.setStateFor('local', 'watched');
        await model.begin('local', 'device-session');
        model.sample('local', 'device-session', 500, 1000, event: 'pause');
        if (!actionFirst) await model.setStateFor('local', 'watched');
        expect(order, isEmpty);
        await h.sync.synchronize();
        expect(
          order,
          actionFirst
              ? ['state', 'start', 'report']
              : ['start', 'report', 'state'],
        );
        expect(
          bodies[actionFirst ? 'start' : 'state']!['baseVersion'],
          actionFirst ? 1 : 2,
        );
        expect(h.sync.store.all('a', 'data_operation'), isEmpty);
        expect(h.sync.store.pending('a'), isEmpty);
      },
    );
  }

  test(
    'durable local progress rebuilds its library projection without a network',
    () async {
      var requests = 0;
      final h = setup((_) async {
        requests++;
        throw http.ClientException('offline');
      });
      final model = spaceTestModel(h.sync);
      h.sync.store.put('a', 'resource_binding', 'local', {
        'local_id': 'local',
        'resource_uid': 'r',
      });
      await model.setStateFor('local', 'watched');
      h.library.execute('DELETE FROM account_progress');
      h.sync.restoreLocalProjections();
      expect(
        h.library.select(
          'SELECT completed FROM account_progress WHERE resource_id=?',
          ['local'],
        ).single['completed'],
        1,
      );
      expect(requests, 0);
    },
  );
}
