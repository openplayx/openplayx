import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Metadata is collected by WorkManager in an engine of its own, which has the
/// registered plugins but nothing `MainActivity` sets up. A channel of sources
/// that exists only there made every local folder look disconnected and left
/// its videos unidentified (OPENP-466).
void main() {
  String read(String directory, String extension) => [
    for (final file in Directory(directory).listSync(recursive: true))
      if (file is File && file.path.endsWith(extension))
        file.readAsStringSync(),
  ].join('\n');
  final name = RegExp(r'''['"](openplayx/\w+)['"]''');
  Set<String> channels(String code) => {
    for (final match in name.allMatches(code)) match[1]!,
  };

  test('channels of sources are in the plugin every engine registers', () {
    final used = {
      for (final directory in [
        'lib/data/sources',
        'lib/data/remote_access',
        'lib/capabilities/sources',
      ])
        ...channels(read(directory, '.dart')),
    };
    final activity = channels(read('android/app/src/main/kotlin', '.kt'));
    final plugin = channels(read('packages/android_sources/android', '.kt'));

    expect(
      used,
      containsAll(['openplayx/source_access', 'openplayx/network_policy']),
    );
    expect(plugin, {'openplayx/source_access', 'openplayx/network_policy'});
    expect(
      used.intersection(activity),
      isEmpty,
      reason: 'The engine of WorkManager does not have these channels',
    );
    expect(
      File('pubspec.yaml').readAsStringSync(),
      contains('path: packages/android_sources'),
    );
  });
}
