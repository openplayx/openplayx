import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/analytics/analytics_service.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import 'support/temp_paths.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  test('configured analytics sanitizes events, flushes lifecycle usage and survives transport failure', () async {
    final temp = Directory.systemTemp.createTempSync('opx_analytics');
    final originalPaths = PathProviderPlatform.instance;
    PathProviderPlatform.instance = TempPaths(temp.path);
    PackageInfo.setMockInitialValues(
      appName: 'OpenPlayX',
      packageName: 'com.openplayx',
      version: '1.2.3',
      buildNumber: '1',
      buildSignature: 'test',
    );
    final calls = <MethodCall>[];
    var fail = false;
    binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('posthog_flutter'),
      (call) async {
        calls.add(call);
        if (fail) throw PlatformException(code: 'offline');
        return null;
      },
    );
    final service = AnalyticsService.instance;
    try {
      await service.load();
      expect(service.enabled, isTrue);
      expect(service.ownsSdk, isTrue);
      await Future<void>.delayed(const Duration(milliseconds: 5));
      await service.screen('Library');
      await service.screen('Library');
      await service.screen('/private/path');
      service.interaction(const Offset(12, 34));
      await service.capture('playback_started', {
        'filename': 'private.mkv',
        'source_type': 'smb',
      });
      await service.capture(r'$exception', {
        'error_type': 'SocketException',
        'engine_role': 'main',
      });
      await service.capture('unapproved_event', {'password': 'private'});
      service.didChangeAppLifecycleState(AppLifecycleState.paused);
      await Future<void>.delayed(const Duration(milliseconds: 5));
      service.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await Future<void>.delayed(const Duration(milliseconds: 5));
      await service.close();
      final captures = calls
          .where((c) => c.method == 'capture')
          .map((c) => c.arguments as Map)
          .toList();
      expect(
        captures.where((c) => c['eventName'] == 'app_session_started'),
        hasLength(1),
      );
      expect(captures.where((c) => c['eventName'] == 'app_usage'), isNotEmpty);
      expect(
        captures.where((c) => c['eventName'] == 'unapproved_event'),
        isEmpty,
      );
      final playback = captures.firstWhere(
        (c) => c['eventName'] == 'playback_started',
      );
      expect((playback['properties'] as Map).containsKey('filename'), isFalse);
      expect((playback['properties'] as Map)['app_version'], '1.2.3');
      // First-observed marker is durable across SDK restarts.
      await service.load();
      await service.close();
      expect(
        calls.where(
          (c) =>
              c.method == 'capture' &&
              (c.arguments as Map)['eventName'] == 'app_first_observed',
        ),
        hasLength(1),
      );
      final forwarded = <Map<String, Object>>[];
      service.forwardTo((event, properties) async {
        forwarded.add(properties);
        if (fail) throw StateError('child engine closed');
      });
      await service.capture('ui_interaction', {'x': 1, 'password': 'secret'});
      expect(forwarded.single, {'x': 1});
      fail = true;
      await service.capture('playback_failed');
    } finally {
      await service.close();
      binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('posthog_flutter'),
        null,
      );
      PathProviderPlatform.instance = originalPaths;
      temp.deleteSync(recursive: true);
    }
  }, skip: AnalyticsService.token.isEmpty);
}
