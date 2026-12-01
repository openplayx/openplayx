import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/sync/device_descriptor.dart';

void main() {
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
