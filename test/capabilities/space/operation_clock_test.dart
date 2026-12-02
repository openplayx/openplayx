import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/data/sync/sync_service.dart';

import '../../data/sync/account_sync_test.dart' show setup;
import '../../space_test_model.dart';

http.Response saved() =>
    http.Response('{"version":1,"values":{"language":"en"}}', 200);
void main() {
  test('online edits use the original server clock without delaying local completion', () async {
    final writes = <Map<String, dynamic>>[];
    var probes = 0;
    final h = setup(
      (r) async {
        writes.add(jsonDecode(r.body) as Map<String, dynamic>);
        return saved();
      },
      clockHandler: (r) async {
        probes++;
        final id = (jsonDecode(r.body) as Map)['operationId'];
        return http.Response(
          jsonEncode({
            'writeClock': {'id': id, 'time': 1234, 'source': 'server'},
          }),
          200,
        );
      },
    );
    final model = spaceTestModel(h.sync);
    await model.patchConfig('appearance', {'language': 'en'});
    expect(writes, isEmpty);
    expect(model.config('appearance')['values']['language'], 'en');
    await h.sync.retryConfig('appearance');
    expect(probes, 1);
    expect(writes.single['writeClock']['source'], 'server');
    expect(writes.single['writeClock']['time'], 1234);
    final original = h.sync.store.get(
      'a',
      'operation_clock',
      writes.single['writeClock']['id'] as String,
    )!['local_time'];
    expect(original, isA<int>());
    expect(original, greaterThan(1234));
  });
  test(
    'offline edits keep their device time and exact retry body after reopening',
    () async {
      final writes = <String>[];
      var probes = 0, offline = true;
      final h = setup(
        (r) async {
          writes.add(r.body);
          if (offline) throw http.ClientException('offline');
          return saved();
        },
        clockHandler: (r) async {
          probes++;
          throw http.ClientException('offline');
        },
      );
      final before = DateTime.now().millisecondsSinceEpoch;
      await spaceTestModel(h.sync)
          .patchConfig('appearance', {'language': 'en'});
      await expectLater(
        h.sync.retryConfig('appearance'),
        throwsA(isA<http.ClientException>()),
      );
      final clock = (jsonDecode(writes.single) as Map)['writeClock'] as Map;
      expect(clock['source'], 'local');
      expect(clock['time'], greaterThanOrEqualTo(before));
      final reopened = AccountSyncService(
        h.configuration,
        h.library,
        account: h.sync.account,
      );
      addTearDown(reopened.dispose);
      offline = false;
      await reopened.retryConfig('appearance');
      expect(probes, 1);
      expect(writes[0], writes[1]);
    },
  );
  test('reachable clock-service failures let the data transaction prefer server time atomically', () async {
    final writes = <String>[];
    final h = setup(
      (r) async {
        writes.add(r.body);
        return writes.length == 1
            ? http.Response('{"error":{"code":"sync_unavailable"}}', 503)
            : saved();
      },
      clockHandler: (r) async =>
          http.Response('{"error":{"code":"sync_unavailable"}}', 503),
    );
    await spaceTestModel(h.sync).patchConfig('appearance', {'language': 'en'});
    await expectLater(h.sync.retryConfig('appearance'), throwsA(anything));
    await h.sync.retryConfig('appearance');
    expect(
      (jsonDecode(writes.first) as Map)['writeClock']['source'],
      'prefer_server',
    );
    expect(writes.first, writes.last);
  });
  test('persisted legacy tasks receive their original local time and never request a new server clock', () async {
    Map<String, dynamic>? body;
    var probes = 0;
    final h = setup(
      (r) async {
        body = jsonDecode(r.body) as Map<String, dynamic>;
        return saved();
      },
      clockHandler: (r) async {
        probes++;
        return http.Response('{}', 200);
      },
    );
    const operation = '11111111-1111-4111-8111-111111111111';
    h.sync.store.put('a', 'proposal', operation, {
      'document': 'appearance',
      'created': 1234000,
      'conflict': true,
      'baseline': {'version': 0, 'values': <String, dynamic>{}},
      'body': {
        'mutation_id': operation,
        'base_version': 0,
        'patch': {'language': 'en'},
      },
    });
    await h.sync.retryConfig('appearance');
    expect(probes, 0);
    expect(body!['writeClock']['time'], 1234);
    expect(body!['writeClock']['source'], 'local');
    expect(h.sync.proposals, isEmpty);
  });
  test('a late clock response cannot replace a local fallback already used for delivery', () async {
    final gate = Completer<http.Response>(), entered = Completer<String>();
    Map<String, dynamic>? body;
    final h = setup(
      (r) async {
        body = jsonDecode(r.body) as Map<String, dynamic>;
        return saved();
      },
      clockHandler: (r) {
        entered.complete((jsonDecode(r.body) as Map)['operationId'] as String);
        return gate.future;
      },
    );
    await spaceTestModel(h.sync).patchConfig('appearance', {'language': 'en'});
    final delivery = h.sync.retryConfig('appearance');
    final id = await entered.future;
    await delivery;
    expect(body!['writeClock']['source'], 'local');
    gate.complete(
      http.Response(
        jsonEncode({
          'writeClock': {'id': id, 'time': 9999999999999, 'source': 'server'},
        }),
        200,
      ),
    );
    await Future<void>.delayed(Duration.zero);
    expect(h.sync.store.get('a', 'operation_clock', id)!['source'], 'local');
  });
}
