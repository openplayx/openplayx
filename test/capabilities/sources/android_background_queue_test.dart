import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/sync/space_upload_background.dart';

/// The workmanager plugin starts a Flutter engine for each task. They only
/// wait for each other while WorkManager gets its workers from our factory
/// (OPENP-472). EngineQueueTest.kt covers the order itself.
void main() {
  const kotlin =
      'packages/android_sources/android/src/main/kotlin/com/openplayx/android_sources';

  test('WorkManager starts with the queue instead of its own initializer', () {
    final manifest = File('android/app/src/main/AndroidManifest.xml')
        .readAsStringSync();
    expect(
      manifest,
      matches(
        RegExp(
          r'androidx\.work\.WorkManagerInitializer"\s+tools:node="remove"',
        ),
      ),
    );
    expect(
      manifest,
      contains('com.openplayx.android_sources.BackgroundWorkInitializer'),
    );
  });

  test('the queue knows the worker of the plugin and the upload task', () {
    final queue = File('$kotlin/BackgroundWork.kt').readAsStringSync();
    expect(queue, contains('"$spaceUploadTask"'));
    final plugin = File(
      '${_package('workmanager_android')}/android/src/main/kotlin/dev/'
      'fluttercommunity/workmanager/BackgroundWorker.kt',
    ).readAsStringSync();
    expect(plugin, contains('package dev.fluttercommunity.workmanager\n'));
    expect(plugin, contains('class BackgroundWorker('));
    expect(
      plugin,
      contains('DART_TASK_KEY = "dev.fluttercommunity.workmanager.DART_TASK"'),
    );
    for (final name in [
      'dev.fluttercommunity.workmanager.BackgroundWorker',
      'dev.fluttercommunity.workmanager.DART_TASK',
    ]) {
      expect(queue, contains('"$name"'));
    }
  });
}

String _package(String name) {
  final config = File('.dart_tool/package_config.json').absolute;
  final root = RegExp('"name": "$name",\\s+"rootUri": "([^"]+)"')
      .firstMatch(config.readAsStringSync())![1]!;
  return config.uri.resolve(root).toFilePath();
}
