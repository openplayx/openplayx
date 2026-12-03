import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';

import 'account_sync_test.dart' show setup, resource, progress;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('queued starts retry version conflicts with a fresh mutation and retain the same session', () async {
    final requests = <Map<String, dynamic>>[];
    final h = setup((request) async {
      final body = jsonDecode(request.body) as Map<String, dynamic>;
      requests.add(body);
      if (requests.length == 1) {
        return http.Response('{"error":{"code":"version_conflict"}}', 409);
      }
      return http.Response(
        jsonEncode({
          'accepted': true,
          'session': {'session_id': 'session', 'report_epoch': 7},
          'current': progress(version: 8, epoch: 7),
        }),
        200,
      );
    });
    h.sync.store.put('a', 'session', 'session', {
      'session_id': 'session',
      'local_id': 'local',
      'pending_online': true,
    });
    h.sync.store.enqueue('a', '/playback/$resource/start', {
      'mutation_id': 'first',
      'session_id': 'session',
      'base_version': 1,
    });
    await h.sync.flush('a');
    expect(requests, hasLength(2));
    expect(requests.last['mutationId'], isNot(requests.first['mutationId']));
    expect(requests.last['offline'], isTrue);
    expect(requests.last['sessionId'], 'session');
    expect(h.sync.store.pending('a'), isEmpty);
    expect(h.sync.store.get('a', 'session', 'session')!['report_epoch'], 7);
  });

  for (final code in ['resource_not_found', 'sync_device_revoked']) {
    test(
      '$code quarantines the rejected sample without blocking later delivery',
      () async {
        var calls = 0;
        final h = setup(
          (_) async => ++calls == 1
              ? http.Response(
                  jsonEncode({
                    'error': {'code': code},
                  }),
                  404,
                )
              : http.Response('{"accepted":true}', 200),
        );
        for (final id in ['bad', 'good']) {
          h.sync.store.enqueue('a', '/playback/$resource/report', {
            'mutation_id': id,
            'session_id': id,
            'seq': 1,
            'position_ms': 100,
            'duration_ms': 1000,
          }, created: id == 'bad' ? 1 : 2);
        }
        await h.sync.flush('a');
        expect(calls, 2);
        expect(h.sync.store.pending('a'), isEmpty);
        final rejected = h.sync.store.get('a', 'rejected', 'bad')!;
        expect(rejected['code'], code);
        expect(rejected['body']['session_id'], 'bad');
        expect(h.sync.store.get('a', 'rejected', 'good'), isNull);
      },
    );
  }

  test('a device can be revoked and restored without discarding its space configuration', () async {
    final paths = <String>[];
    final h = setup((request) async {
      paths.add(request.url.path);
      if (request.url.path.endsWith('/devices/register')) {
        return http.Response('{"device_id":"phone","role":"member"}', 200);
      }
      return http.Response('{}', 200);
    });
    final model = SpaceModel(h.sync);
    addTearDown(model.dispose);
    h.sync.store.put('a', 'meta', 'device', {
      'device_id': 'phone',
      'role': 'member',
    });
    h.sync.store.put('a', 'meta', 'devices', {
      'items': [
        {'device_id': 'phone', 'name': 'Phone'},
      ],
    });
    h.sync.store.put('a', 'config', 'appearance', {
      'version': 1,
      'values': {'language': 'en'},
    });
    await model.revokeDevice('phone');
    expect(model.error, 'sync_device_revoked');
    expect(model.devices.single['revoked'], isTrue);
    expect(model.localDeviceId, 'phone');
    expect(model.deviceRole, 'member');
    expect(model.config('appearance')['values']['language'], 'en');
    model.disable();
    await model.reactivateDevice();
    expect(paths.any((p) => p.endsWith('/devices/phone/restore')), isTrue);
    expect(model.config('appearance')['values']['language'], 'en');
    expect(model.enabled, isFalse);
    expect(
      SpaceModel.failureCode(const RelayApiException('denied', 403)),
      'denied',
    );
  });
  test('creating a watch group updates the target device and publishes immutable server snapshots', () async {
    final sent = <String, Map<String, dynamic>>{};
    final h = setup((request) async {
      final path = request.url.path;
      if (request.method == 'POST') {
        sent[path] = jsonDecode(request.body) as Map<String, dynamic>;
      }
      if (path.endsWith('/watch-groups') && request.method == 'GET') {
        return http.Response(
          '{"items":[{"watchGroupId":"kids","name":"Kids"}]}',
          200,
        );
      }
      if (path.endsWith('/devices') && request.method == 'GET') {
        return http.Response(
          '{"items":[{"deviceId":"tablet","watchGroupId":"kids","name":"Tablet"}]}',
          200,
        );
      }
      return http.Response('{}', 200);
    });
    final model = SpaceModel(h.sync);
    addTearDown(model.dispose);
    h.sync.store.put('a', 'meta', 'device', {
      'device_id': 'phone',
      'role': 'member',
    });
    await model.setDeviceWatchGroup('tablet', 'kids', name: 'Kids');
    expect(
      sent.values.where((m) => m['name'] == 'Kids').single['watchGroupId'],
      'kids',
    );
    expect(
      sent.entries
          .singleWhere((e) => e.key.endsWith('/devices/tablet/watch-group'))
          .value['watchGroupId'],
      'kids',
    );
    expect(model.watchGroups.single['name'], 'Kids');
    expect(model.devices.single['watch_group_id'], 'kids');
    expect(
      () => model.watchGroups.single['name'] = 'mutated',
      throwsUnsupportedError,
    );
    expect(model.watchGroupId, 'default');
    expect(model.spaceConnectors, isEmpty);
    expect(model.spaceServices, isEmpty);
  });
}
