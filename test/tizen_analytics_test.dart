import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/app_platform.dart';
import 'package:openplayx/data/analytics/analytics_service.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:posthog_flutter/posthog_flutter.dart';

import 'support/temp_paths.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = null;

  test('Tizen uses the Dart SDK and sends the explicit TV platform', () async {
    final host = Uri.parse(AnalyticsService.host);
    expect(host.host, '127.0.0.1');
    expect(host.scheme, 'http');
    final server = await HttpServer.bind(
      InternetAddress.loopbackIPv4,
      host.port,
    );
    final events = <Map<String, dynamic>>[];
    server.listen((request) async {
      if (request.uri.path == '/batch/') {
          final bytes = await request.expand((chunk) => chunk).toList();
          final gzipEncoded =
              request.headers.value(HttpHeaders.contentEncodingHeader) == 'gzip';
          final body =
              jsonDecode(utf8.decode(gzipEncoded ? gzip.decode(bytes) : bytes))
                  as Map;
        events.addAll((body['batch'] as List).cast<Map<String, dynamic>>());
      }
      request.response.headers.contentType = ContentType.json;
      request.response.write('{"status":1}');
      await request.response.close();
    });

    final temp = Directory.systemTemp.createTempSync('opx_tizen_analytics_');
    final originalPaths = PathProviderPlatform.instance;
    PathProviderPlatform.instance = TempPaths(temp.path);
    final service = AnalyticsService.instance;
    try {
      await service.load();
      expect(service.ownsSdk, isTrue);
      await service.capture('subtitle_generation_completed', {
        'backend': 'local',
        'status': 'success',
        'filename': 'private.mkv',
      });
      await Posthog().flush();
      final subtitle = events.singleWhere(
        (event) => event['event'] == 'subtitle_generation_completed',
      );
      final properties = subtitle['properties'] as Map;
      expect(properties['platform'], 'tizen');
      expect(properties['backend'], 'local');
      expect(properties.containsKey('filename'), isFalse);
      expect(
        events.any((event) => event['event'] == 'app_session_started'),
        isTrue,
      );
    } finally {
      await service.close();
      await Posthog().close();
      PathProviderPlatform.instance = originalPaths;
      await server.close(force: true);
      temp.deleteSync(recursive: true);
    }
  }, skip: !AppPlatform.isSmartTv || !AnalyticsService.instance.configured);
}
