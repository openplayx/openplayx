import 'dart:io' show Platform;

/// OS targets with an explicit device identity policy. iPadOS uses `ios` and
/// Android TV uses `android`; Apple TV has its own `tvos` runner.
/// Keep this catalog in sync with runner discovery in the architecture tests.
enum AppPlatform {
  android,
  ios,
  linux,
  macos,
  tizen,
  tvos,
  vega,
  web,
  webos,
  windows;

  // The Tizen, webOS and Vega engines can report Linux through dart:io. Their
  // build commands set the TV target explicitly.
  static String get operatingSystem {
    if (const bool.fromEnvironment('dart.library.js_interop')) return 'web';
    const target = String.fromEnvironment('OPENPLAYX_TV_PLATFORM');
    return switch (target) {
      '' => Platform.operatingSystem,
      'tizen' || 'vega' || 'webos' => target,
      _ => throw UnsupportedError('Unknown TV platform $target'),
    };
  }

  static bool get isSmartTv => switch (operatingSystem) {
    'tizen' || 'vega' || 'webos' => true,
    _ => false,
  };

  static AppPlatform fromOperatingSystem(String value) {
    for (final platform in values) {
      if (platform.name == value) return platform;
    }
    throw UnsupportedError(
      'Missing device identity policy for platform "$value". '
      'Add AppPlatform, its identity source, and platform coverage tests.',
    );
  }
}
