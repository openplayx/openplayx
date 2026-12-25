import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/app_platform.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/configuration/server_environment.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/data/sync/device_identity.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../support/platform_catalog.dart';
import '../../support/device_identity_store.dart';

class _Fixture {
  const _Fixture(this.source, this.raw, {this.info, this.keychain = false});
  final bool keychain;
  final DeviceIdentitySource source;
  final String? raw;
  final DeviceInfoPlugin Function(String?)? info;
}

DeviceInfoPlugin _ios(String? raw) => DeviceInfoPlugin.setMockInitialValues(
  iosDeviceInfo: IosDeviceInfo.fromMap({
    'name': 'decoy name',
    'systemName': 'iOS',
    'systemVersion': '17',
    'model': 'decoy model',
    'modelName': 'decoy model',
    'localizedModel': 'iPhone',
    'identifierForVendor': raw,
    'freeDiskSize': 1,
    'totalDiskSize': 2,
    'isPhysicalDevice': true,
    'physicalRamSize': 1,
    'availableRamSize': 1,
    'isiOSAppOnMac': false,
    'isiOSAppOnVision': false,
    'utsname': {
      'sysname': 'Darwin',
      'nodename': 'decoy',
      'release': '1',
      'version': '1',
      'machine': 'decoy',
    },
  }),
);

DeviceInfoPlugin _macos(String? raw) => DeviceInfoPlugin.setMockInitialValues(
  macOsDeviceInfo: MacOsDeviceInfo.fromMap({
    'computerName': 'decoy name',
    'hostName': 'decoy host',
    'arch': 'arm64',
    'model': 'decoy model',
    'modelName': 'decoy model',
    'kernelVersion': '1',
    'osRelease': '1',
    'majorVersion': 1,
    'minorVersion': 0,
    'patchVersion': 0,
    'activeCPUs': 1,
    'memorySize': 1,
    'cpuFrequency': 1,
    'systemGUID': raw,
  }),
);

DeviceInfoPlugin _linux(String? raw) => DeviceInfoPlugin.setMockInitialValues(
  linuxDeviceInfo: LinuxDeviceInfo(
    name: 'decoy name',
    id: 'decoy distro',
    prettyName: 'decoy model',
    machineId: raw,
  ),
);

class _UnavailableInfo extends DeviceInfoPlugin {
  @override
  Future<IosDeviceInfo> get iosInfo =>
      throw PlatformException(code: 'unavailable');
  @override
  Future<MacOsDeviceInfo> get macOsInfo =>
      throw PlatformException(code: 'unavailable');
  @override
  Future<LinuxDeviceInfo> get linuxInfo =>
      throw PlatformException(code: 'unavailable');
}

// Deliberately maintained separately from the production catalog. A platform
// added to AppPlatform must add a behavioral fixture here, not just a switch arm.
final _fixtures = <AppPlatform, _Fixture>{
  AppPlatform.android: const _Fixture(
    DeviceIdentitySource.androidId,
    '123456789abcdef0',
  ),
  AppPlatform.ios: _Fixture(
    DeviceIdentitySource.iosVendorId,
    '12345678-1234-1234-1234-123456789abc',
    info: _ios,
    keychain: true,
  ),
  AppPlatform.linux: _Fixture(
    DeviceIdentitySource.linuxMachineId,
    '123456789abcdef0123456789abcdef0',
    info: _linux,
  ),
  AppPlatform.macos: _Fixture(
    DeviceIdentitySource.macosPlatformUuid,
    '22345678-1234-1234-1234-123456789abc',
    info: _macos,
  ),
  AppPlatform.tizen: const _Fixture(
    DeviceIdentitySource.localInstallation,
    null,
  ),
  AppPlatform.tvos: const _Fixture(
    DeviceIdentitySource.tvosVendorId,
    '32345678-1234-1234-1234-123456789abc',
    keychain: true,
  ),
  AppPlatform.vega: const _Fixture(
    DeviceIdentitySource.localInstallation,
    null,
  ),
  AppPlatform.web: const _Fixture(DeviceIdentitySource.localInstallation, null),
  AppPlatform.webos: const _Fixture(
    DeviceIdentitySource.localInstallation,
    null,
  ),
  AppPlatform.windows: const _Fixture(
    DeviceIdentitySource.windowsMachineGuid,
    '42345678-1234-1234-1234-123456789abc',
  ),
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('openplayx/device_identity');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test(
    'persisted Apple IDs remain isolated between server environments',
    () async {
      final store = MemoryDeviceIdentityStore();
      addTearDown(ServerEnvironment.resetForTesting);
      Future<String?> read() => DeviceIdentity.read(
        'ios',
        deviceInfo: _ios('12345678-1234-1234-1234-123456789abc'),
        identityStore: store,
      );
      final production = await read();
      ServerEnvironment.resetForTesting(active: ServerTarget.test);
      expect(await read(), isNot(production));
      ServerEnvironment.resetForTesting();
      expect(await read(), production);
      expect(store.values, hasLength(2));
    },
  );

  test('Apple device identity storage is device-only, non-syncing, and separately scoped', () async {
    const storageChannel = MethodChannel(
      'plugins.it_nomads.com/flutter_secure_storage',
    );
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(storageChannel, (call) async {
      calls.add(call);
      return null;
    });
    addTearDown(() {
      debugDefaultTargetPlatformOverride = null;
      messenger.setMockMethodCallHandler(storageChannel, null);
    });
    final key = await DeviceIdentity.read(
      'ios',
      deviceInfo: _ios('12345678-1234-1234-1234-123456789abc'),
    );
    expect(key, isNotNull);
    expect(calls.map((call) => call.method), ['read', 'write']);
    for (final call in calls) {
      final arguments = call.arguments as Map;
      expect(arguments['key'], contains('opx.device-identity.v1.ios'));
      final options = arguments['options'] as Map;
      expect(options['accountName'], 'openplayx.device-identity');
      expect(options['synchronizable'], 'false');
      expect(options['accessibility'], 'first_unlock_this_device');
    }
  });

  test('every platform must have a behavior fixture and every source must be exercised', () {
    requirePlatformCoverage(
      AppPlatform.values.map((p) => p.name).toSet(),
      _fixtures.keys.map((p) => p.name).toSet(),
    );
    expect(_fixtures.keys.toSet(), AppPlatform.values.toSet());
    expect(
      _fixtures.values.map((f) => f.source).toSet(),
      DeviceIdentitySource.values.toSet(),
    );
  });

  test(
    'an unknown OS is rejected rather than silently using a random ID',
    () async {
      expect(
        () => AppPlatform.fromOperatingSystem('unconfigured_os'),
        throwsUnsupportedError,
      );
      await expectLater(
        DeviceIdentity.read('unconfigured_os'),
        throwsUnsupportedError,
      );
    },
  );

  test(
    'new custom runners are detected even when absent from Flutter metadata',
    () {
      final root = Directory.systemTemp.createTempSync(
        'opx-platform-coverage-',
      );
      addTearDown(() => root.deleteSync(recursive: true));
      Directory('${root.path}/new_tv_target/Runner')
          .createSync(recursive: true);
      Directory('${root.path}/new_tv_target/Runner.xcodeproj').createSync();
      final detected = discoverPlatformRunners(root);
      final tizen = Directory('${root.path}/tizen')..createSync();
      File('${tizen.path}/tizen-manifest.xml').createSync();
      expect(discoverPlatformRunners(root), {'new_tv_target', 'tizen'});
      expect(detected, {'new_tv_target'});
      expect(
        () => requirePlatformCoverage(
          detected,
          AppPlatform.values.map((p) => p.name).toSet(),
        ),
        throwsA(
          isA<StateError>().having(
            (e) => e.message,
            'message',
            contains('new_tv_target'),
          ),
        ),
      );
    },
  );

  test('new metadata targets require identity coverage before a runner is committed', () {
    final root = Directory.systemTemp.createTempSync('opx-platform-metadata-');
    addTearDown(() => root.deleteSync(recursive: true));
    File('${root.path}/.metadata').writeAsStringSync(
      'migration:\n  platforms:\n    - platform: root\n    - platform: new_os\n',
    );
    final detected = discoverPlatformRunners(root);
    expect(detected, {'new_os'});
    expect(
      () => requirePlatformCoverage(
        detected,
        AppPlatform.values.map((p) => p.name).toSet(),
      ),
      throwsStateError,
    );
  });

  for (final entry in _fixtures.entries) {
    final platform = entry.key, fixture = entry.value;
    if (fixture.keychain) {
      test(
        '${platform.name}: upgrade seeds the existing key and reinstall keeps it after IDFV changes',
        () async {
          final store = MemoryDeviceIdentityStore();
          var raw = fixture.raw;
          messenger.setMockMethodCallHandler(channel, (_) async => raw);
          Future<String?> read() => DeviceIdentity.read(
            platform.name,
            deviceInfo: fixture.info?.call(raw),
            identityStore: store,
          );
          final before = DeviceIdentity.derive(platform.name, raw!);
          expect(await read(), before);
          raw = '92345678-1234-1234-1234-123456789abc';
          expect(await read(), before);
          // Even an unavailable system ID must not replace a saved identity.
          raw = null;
          expect(await read(), before);
          expect(store.writes, 1);
        },
      );

      test(
        '${platform.name}: concurrent initialization writes a single identity',
        () async {
          final store = MemoryDeviceIdentityStore();
          messenger.setMockMethodCallHandler(channel, (_) async => fixture.raw);
          Future<String?> read() => DeviceIdentity.read(
            platform.name,
            deviceInfo: fixture.info?.call(fixture.raw),
            identityStore: store,
          );
          final keys = await Future.wait([read(), read(), read()]);
          expect(keys.toSet(), hasLength(1));
          expect(keys.first, isNotNull);
          expect(store.writes, 1);
        },
      );

      test(
        '${platform.name}: locked Keychain never generates or overwrites an identity',
        () async {
          final store = MemoryDeviceIdentityStore()..failReads = true;
          messenger.setMockMethodCallHandler(channel, (_) async => fixture.raw);
          Future<String?> read() => DeviceIdentity.read(
            platform.name,
            deviceInfo: fixture.info?.call(fixture.raw),
            identityStore: store,
          );
          expect(await read(), isNull);
          expect(store.writes, 0);
          store.failReads = false;
          expect(
            await read(),
            DeviceIdentity.derive(platform.name, fixture.raw!),
          );
        },
      );

      test(
        '${platform.name}: failed persistence returns no uncommitted ID and can retry',
        () async {
          final store = MemoryDeviceIdentityStore()..failWrites = true;
          messenger.setMockMethodCallHandler(channel, (_) async => fixture.raw);
          Future<String?> read() => DeviceIdentity.read(
            platform.name,
            deviceInfo: fixture.info?.call(fixture.raw),
            identityStore: store,
          );
          expect(await read(), isNull);
          expect(store.values, isEmpty);
          store.failWrites = false;
          expect(
            await read(),
            DeviceIdentity.derive(platform.name, fixture.raw!),
          );
        },
      );

      test(
        '${platform.name}: corrupt saved IDs are replaced by a valid persisted key',
        () async {
          final store = MemoryDeviceIdentityStore();
          messenger.setMockMethodCallHandler(channel, (_) async => fixture.raw);
          Future<String?> read() => DeviceIdentity.read(
            platform.name,
            deviceInfo: fixture.info?.call(fixture.raw),
            identityStore: store,
          );
          await read();
          store.values[store.values.keys.single] = 'corrupt';
          final key = await read();
          expect(key, DeviceIdentity.derive(platform.name, fixture.raw!));
          expect(store.values.values.single, key);
        },
      );
    }

    test(
      '${platform.name}: uses its declared source and produces an app-scoped key',
      () async {
        final calls = <String>[];
        messenger.setMockMethodCallHandler(channel, (call) async {
          calls.add(call.method);
          return fixture.raw;
        });
        expect(DeviceIdentity.sourceFor(platform), fixture.source);
        expect(
          DeviceIdentity.persistenceFor(platform),
          fixture.keychain
              ? DeviceIdentityPersistence.keychain
              : DeviceIdentityPersistence.none,
        );
        final store = MemoryDeviceIdentityStore();
        final key = await DeviceIdentity.read(
          platform.name,
          deviceInfo: fixture.info?.call(fixture.raw),
          identityStore: store,
        );
        expect(
          key,
          fixture.raw == null
              ? isNull
              : DeviceIdentity.derive(platform.name, fixture.raw!),
        );
        expect(
          calls,
          fixture.info != null || fixture.raw == null ? isEmpty : ['getId'],
        );
      },
    );

    test(
      '${platform.name}: unavailable ID preserves a stable local installation alias',
      () async {
        messenger.setMockMethodCallHandler(
          channel,
          (_) async => throw PlatformException(code: 'unavailable'),
        );
        final db = sqlite3.openInMemory();
        ConfigurationDatabase.initialize(db);
        final account = RelaySubscription(
          db,
          deviceKey: () => DeviceIdentity.read(
            platform.name,
            deviceInfo: _UnavailableInfo(),
            identityStore: MemoryDeviceIdentityStore()..failReads = true,
          ),
        );
        addTearDown(() {
          account.close();
          db.close();
        });
        final first = await account.deviceRegistration();
        final second = await account.deviceRegistration();
        expect(first.containsKey('device_key'), isFalse);
        expect(second['install_id'], first['install_id']);
      },
    );

    test(
      '${platform.name}: empty or placeholder IDs do not identify different devices as one',
      () async {
        for (final raw in <String?>[
          null,
          '',
          'unknown',
          '00000000-0000-0000-0000-000000000000',
        ]) {
          messenger.setMockMethodCallHandler(channel, (_) async => raw);
          final store = MemoryDeviceIdentityStore();
          final key = await DeviceIdentity.read(
            platform.name,
            deviceInfo: fixture.info?.call(raw),
            identityStore: store,
          );
          expect(key, isNull);
          expect(store.writes, 0);
          if (!fixture.keychain) expect(store.reads, 0);
        }
      },
    );
  }
}
