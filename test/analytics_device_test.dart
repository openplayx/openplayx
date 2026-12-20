import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/analytics/analytics_device.dart';
import 'package:openplayx/data/analytics/analytics_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('hardware names fit the analytics allowlist', () {
    expect(
      AnalyticsDevice.clean('Intel(R) Core(TM) i7-12700 @ 2.10GHz'),
      'Intel Core i7-12700 2.10GHz',
    );
    expect(
      AnalyticsDevice.clean('Radeon RX 580/590 Series'),
      'Radeon RX 580 590 Series',
    );
    expect(AnalyticsDevice.clean(' \u5c0f\u7c73 '), isNull);
    expect(AnalyticsDevice.clean(null), isNull);
    expect(AnalyticsDevice.clean('x' * 200)!.length, 100);
  });

  test(
    'missing plugins still leave an accepted, possibly partial result',
    () async {
      final device = await AnalyticsDevice.properties();
      expect(AnalyticsService.sanitize(device), device);
      if (Platform.isMacOS) expect(device['device_chip'], isNotEmpty);
    },
  );
}
