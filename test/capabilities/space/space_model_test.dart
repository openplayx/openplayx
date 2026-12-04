import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/capabilities/space/space_model.dart';

import '../../data/sync/account_sync_test.dart' show setup, session;
import '../../space_test_model.dart';

void main() {
  test(
    'remote changes notify the model and disposal detaches the listener',
    () {
      final h = setup((_) async => http.Response('{}', 200));
      final model = SpaceModel(h.sync);
      var changes = 0;
      model.addListener(() => changes++);
      h.sync.store.put('a', 'config', 'appearance', {
        'version': 1,
        'values': {'language': 'zh-Hans'},
      });
      h.sync.accountChanged();
      expect(changes, 1);
      expect(model.config('appearance')['values']['language'], 'zh-Hans');
      model.dispose();
      h.sync.accountChanged();
      expect(changes, 1);
    },
  );

  test('a debug display override changes only what screens read', () {
    final h = setup((_) async => http.Response('{}', 200));
    final model = spaceTestModel(h.sync);
    addTearDown(() => SpaceModel.debugDisplayOverride.value = const {});
    var changes = 0;
    model.addListener(() => changes++);
    final admin = model.spaceAdmin;
    SpaceModel.debugDisplayOverride.value = {
      'spaceAdmin': !admin,
      'error': 'sync_device_revoked',
      'catalogProgress': [3, 10],
    };
    expect(changes, 1);
    expect(model.spaceAdmin, !admin);
    expect(model.error, 'sync_device_revoked');
    expect(model.catalogProgress, (done: 3, total: 10));
    expect(model.pendingCount, h.sync.pendingCount);
    SpaceModel.debugDisplayOverride.value = const {};
    expect(model.spaceAdmin, admin);
    expect(model.error, h.sync.error);
  });

  test(
    'snapshots cannot mutate cached data and stay isolated across spaces',
    () {
      final h = setup((_) async => http.Response('{}', 200));
      final model = spaceTestModel(h.sync);
      h.sync.store.put('a', 'config', 'appearance', {
        'version': 1,
        'values': {
          'nested': [1, 2],
        },
      });
      h.sync.store.put('a', 'resource_binding', 'local', {'name': 'A'});
      h.sync.store.put('b', 'resource_binding', 'other', {'name': 'B'});
      final snapshot = model.config('appearance');
      expect(() => snapshot['values']['nested'].add(3), throwsUnsupportedError);
      expect(
        () => snapshot['values']['nested'] = <Object?>[],
        throwsUnsupportedError,
      );
      expect(() => model.resources.add({}), throwsUnsupportedError);
      expect(model.resources.single['name'], 'A');
      session(h.configuration, 'b');
      h.sync.accountChanged();
      expect(model.resources.single['name'], 'B');
      expect(snapshot['values']['nested'], [1, 2]);
    },
  );

  test('configuration save succeeds locally and background conflicts remain visible', () async {
    final h = setup((request) async {
      return http.Response(
        jsonEncode({
          'version': 2,
          'values': {'language': 'en'},
        }),
        200,
      );
    });
    final model = spaceTestModel(h.sync);
    h.sync.store.put('a', 'config', 'appearance', {
      'version': 1,
      'values': {'language': 'system'},
    });
    await model.patchConfig('appearance', {'language': 'zh-Hans'});
    expect(model.config('appearance')['values']['language'], 'zh-Hans');
    await h.sync.retryConfig('appearance');
    expect(model.pendingConfigUploads, 0);
    expect(model.config('appearance')['values']['language'], 'en');
  });

  test('device preparation rejects an identity changed while awaiting registration', () async {
    late void Function() changeSession;
    final h = setup((_) async {
      changeSession();
      return http.Response('{"device_id":"phone"}', 200);
    });
    changeSession = () => session(h.configuration, 'b');
    final model = spaceTestModel(h.sync);
    await expectLater(model.prepareDevice('a'), throwsStateError);
    expect(model.accountId, 'b');
  });

  test(
    'connector approval stays tied to its model and original space',
    () async {
      var approvals = 0;
      final h = setup((request) async {
        if (request.url.path.endsWith('/approve')) approvals++;
        return http.Response('{"name":"NAS"}', 200);
      });
      final model = spaceTestModel(h.sync);
      h.sync.store.put('a', 'meta', 'device', {'role': 'admin'});
      final approval = await model.lookupConnectorBinding('ABCDEFGH23');
      expect(approval.name, 'NAS');
      final other = spaceTestModel(h.sync);
      await expectLater(
        other.approveConnectorBinding(approval),
        throwsStateError,
      );
      session(h.configuration, 'b');
      h.sync.store.put('b', 'meta', 'device', {'role': 'admin'});
      await expectLater(
        model.approveConnectorBinding(approval),
        throwsStateError,
      );
      expect(approvals, 0);
    },
  );
}
