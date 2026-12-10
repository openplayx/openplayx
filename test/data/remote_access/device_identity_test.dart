import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/configuration/server_environment.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/data/sync/device_identity.dart';
import 'package:openplayx/data/library/library_database.dart';
import 'package:openplayx/data/sync/sync_service.dart';
import 'package:sqlite3/sqlite3.dart';

import '../sync/account_sync_test.dart' show session;
import '../../support/device_identity_store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'Apple TV reads native IDFV and derives a tvOS-scoped device key',
    () async {
      const channel = MethodChannel('openplayx/device_identity');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      final calls = <String>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call.method);
        return '12345678-1234-1234-1234-123456789abc';
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      final key = await DeviceIdentity.read(
        'tvos',
        identityStore: MemoryDeviceIdentityStore(),
      );
      expect(
        key,
        DeviceIdentity.derive('tvos', '12345678-1234-1234-1234-123456789abc'),
      );
      expect(
        key,
        isNot(
          DeviceIdentity.derive('ios', '12345678-1234-1234-1234-123456789abc'),
        ),
      );
      expect(calls, ['getId']);
    },
  );

  test('Apple TV with unavailable Keychain falls back to the local installation alias', () async {
    const channel = MethodChannel('openplayx/device_identity');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (_) async => null);
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    expect(
      await DeviceIdentity.read(
        'tvos',
        identityStore: MemoryDeviceIdentityStore()..failReads = true,
      ),
      isNull,
    );
    messenger.setMockMethodCallHandler(
      channel,
      (_) async => throw PlatformException(code: 'unavailable'),
    );
    expect(
      await DeviceIdentity.read(
        'tvos',
        identityStore: MemoryDeviceIdentityStore()..failReads = true,
      ),
      isNull,
    );
  });

  test(
    'lost replacement responses retry the exact durable registration request',
    () async {
      final db = sqlite3.openInMemory(), library = sqlite3.openInMemory();
      ConfigurationDatabase.initialize(db);
      LibraryDatabase.initialize(library);
      session(db, 'a');
      final bodies = <Map<String, dynamic>>[];
      final account = RelaySubscription(
        db,
        deviceKey: () async => null,
        client: MockClient((request) async {
          bodies.add(jsonDecode(request.body) as Map<String, dynamic>);
          if (bodies.length == 1) throw Exception('lost response');
          return http.Response(
            '{"deviceId":"new-device","watchGroupId":"default","installId":"canonical-install-123456789"}',
            200,
          );
        }),
      );
      final sync = AccountSyncService(db, library, account: account);
      addTearDown(() {
        sync.dispose();
        account.close();
        db.close();
        library.close();
      });
      await expectLater(
        sync.registerDevice(
          'a',
          replaceDeviceId: 'old-device',
          reactivate: true,
        ),
        throwsException,
      );
      await sync.registerDevice(
        'a',
        replaceDeviceId: 'old-device',
        reactivate: true,
      );
      expect(bodies, hasLength(2));
      expect(bodies[0], bodies[1]);
      expect(bodies[1]['replaceDeviceId'], 'old-device');
      expect(sync.localDeviceId, 'new-device');
      expect(account.installId, 'canonical-install-123456789');
      await sync.registerDevice('a');
      expect(bodies.last['installId'], 'canonical-install-123456789');
    },
  );

  RelaySubscription account(Future<String?> Function() lookup) {
    final db = sqlite3.openInMemory();
    ConfigurationDatabase.initialize(db);
    final account = RelaySubscription(db, deviceKey: lookup);
    addTearDown(() {
      account.close();
      db.close();
    });
    return account;
  }

  test(
    'system key survives a fresh app database without exposing the raw ID',
    () async {
      const raw = '12345678-1234-1234-1234-123456789abc';
      final key = DeviceIdentity.derive('ios', raw);
      final original = account(() async => key);
      final reinstalled = account(() async => key);
      final a = await original.deviceRegistration();
      final b = await reinstalled.deviceRegistration();
      expect(a['install_id'], isNot(b['install_id']));
      expect(a['device_key'], b['device_key']);
      expect(a['device_key'], isNot(contains(raw)));
    },
  );

  test(
    'upgrade preserves the old installation alias while adding the system key',
    () async {
      String? key;
      final existing = account(() async => key);
      final old = await existing.deviceRegistration();
      expect(old, isNot(contains('device_key')));
      key = DeviceIdentity.derive('macos', 'system-guid');
      final upgraded = await existing.deviceRegistration();
      expect(upgraded['install_id'], old['install_id']);
      expect(upgraded['device_key'], key);
    },
  );

  test('unavailable system ID uses a stable local fallback', () async {
    final existing = account(() async => null);
    final a = await existing.deviceRegistration();
    final b = await existing.deviceRegistration();
    expect(a['install_id'], b['install_id']);
    expect(a, isNot(contains('device_key')));
  });

  test('derived IDs are isolated by platform and server environment', () {
    addTearDown(ServerEnvironment.resetForTesting);
    final production = DeviceIdentity.derive('ios', 'ABC');
    expect(DeviceIdentity.derive('ios', ' abc '), production);
    expect(DeviceIdentity.derive('android', 'ABC'), isNot(production));
    ServerEnvironment.resetForTesting(active: ServerTarget.test);
    expect(DeviceIdentity.derive('ios', 'ABC'), isNot(production));
  });
}
