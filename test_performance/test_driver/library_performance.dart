import 'dart:convert';
import 'dart:io';

import 'package:integration_test/integration_test_driver.dart';

Future<void> main() => integrationDriver(
  timeout: const Duration(minutes: 20),
  responseDataCallback: (data) async {
    if (data == null) throw StateError('No device benchmark report');
    final out = File('build/performance/pixel9-library-performance.json');
    await out.parent.create(recursive: true);
    await out.writeAsString(const JsonEncoder.withIndent('  ').convert(data));
  },
);
