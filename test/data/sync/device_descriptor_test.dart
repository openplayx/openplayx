import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:openplayx/data/sync/device_descriptor.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('device lookup caches the result and accepts a test override without replacing it', () async {
    PackageInfo.setMockInitialValues(
      appName: 'App',
      packageName: 'app',
      version: ' 1.2.3 ',
      buildNumber: '1',
      buildSignature: 'test',
    );
    DeviceDescriptor.debugOverride = null;
    final result = await DeviceDescriptor.current();
    expect(result.platform, isNotEmpty);
    expect(result.name, isNotEmpty);
    expect(result.appVersion, '1.2.3');
    DeviceDescriptor.debugOverride = const DeviceDescriptor(
      name: 'Override',
      platform: 'test',
    );
    expect((await DeviceDescriptor.current()).name, 'Override');
    DeviceDescriptor.debugOverride = null;
    expect(await DeviceDescriptor.current(), same(result));
  });

  test('registration sends name and platform plus the details it has', () {
    const full = DeviceDescriptor(
      name: 'iPhone 15 Pro',
      platform: 'ios',
      model: 'iPhone 15 Pro',
      osVersion: '18.2',
      appVersion: '0.4.1',
    );
    expect(full.registration, {
      'name': 'iPhone 15 Pro',
      'platform': 'ios',
      'model': 'iPhone 15 Pro',
      'os_version': '18.2',
      'app_version': '0.4.1',
    });
    const bare = DeviceDescriptor(name: 'OpenPlayX tvos', platform: 'tvos');
    expect(bare.registration, {'name': 'OpenPlayX tvos', 'platform': 'tvos'});
  });

  test('fallback keeps the legacy OpenPlayX <os> name', () {
    final fallback = DeviceDescriptor.fallback();
    expect(fallback.name, startsWith('OpenPlayX '));
    expect(fallback.registration.keys, ['name', 'platform']);
  });
}
