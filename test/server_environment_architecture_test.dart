import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

// These are boundary checks, not a security sandbox. Keep the exceptions
// narrow: new product code must use the environment-aware entry points.
const _environment = 'data/configuration/server_environment.dart';
const _directories = 'data/storage/app_directories.dart';
const _deviceIdentity = 'data/sync/device_identity.dart';
const _selector = 'presentation/settings/server_environment_settings.dart';

Map<String, String> _sources() => {
  for (final file in Directory(
    'lib',
  ).listSync(recursive: true).whereType<File>())
    if (file.path.endsWith('.dart'))
      file.path.substring(4).replaceAll(r'\', '/'): file.readAsStringSync(),
};

void main() {
  test(
    'first-party API hosts are declared only in the environment registry',
    () {
      final host = RegExp(r'api(?:-[a-z0-9-]+)?\.openplayx\.com');
      expect(
        [
          for (final file in _sources().entries)
            if (file.key != _environment && host.hasMatch(file.value)) file.key,
        ],
        isEmpty,
        reason:
            'Use ServerEnvironment.origin for every first-party API request.',
      );
    },
  );

  test(
    'raw support and cache paths are restricted to the scoped path adapter',
    () {
      final rawPath = RegExp(
        r'\b(?:getApplicationSupportDirectory|getApplicationCacheDirectory|getLibraryDirectory)\s*\(',
      );
      expect(
        [
          for (final file in _sources().entries)
            if (file.key != _directories && rawPath.hasMatch(file.value))
              file.key,
        ],
        isEmpty,
        reason:
            'Use appSupportDirectory/appCacheDirectory to isolate stored data.',
      );
    },
  );

  test(
    'only startup and the server selector can access the unscoped app root',
    () {
      const allowed = {_directories, _selector, 'main.dart'};
      expect(
        [
          for (final file in _sources().entries)
            if (!allowed.contains(file.key) &&
                RegExp(r'\bappRootSupportDirectory\s*\(').hasMatch(file.value))
              file.key,
        ],
        isEmpty,
        reason:
            'The unscoped root holds only the global environment selection.',
      );
    },
  );

  test(
    'only device identity may access environment-scoped Keychain storage',
    () {
      expect(
        [
          for (final file in _sources().entries)
            if (file.key != _deviceIdentity &&
                (file.value.contains('package:flutter_secure_storage/') ||
                    RegExp(r'\bFlutterSecureStorage\b').hasMatch(file.value)))
              file.key,
        ],
        isEmpty,
        reason: 'Only device identity may use Keychain; all other features use SQLite.',
      );
    },
  );

  test('device ID Keychain entries remain environment-scoped', () {
    expect(
      _sources()[_deviceIdentity],
      contains('ServerEnvironment.secureKey(key)'),
    );
  });

  test(
    'product code cannot reset or silently change the server environment',
    () {
      expect(
        [
          for (final file in _sources().entries)
            if (file.key != _environment &&
                (RegExp(r'\bServerEnvironment\.resetForTesting\s*\(')
                        .hasMatch(file.value) ||
                    file.key != _selector &&
                        RegExp(r'\bServerEnvironment\.select\s*\(')
                            .hasMatch(file.value)))
              file.key,
        ],
        isEmpty,
        reason: 'Only the confirmed developer setting can schedule a switch.',
      );
    },
  );
}
