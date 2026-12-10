/// OS targets with an explicit device identity policy. iPadOS uses `ios` and
/// Android TV uses `android`; Apple TV has its own `tvos` runner.
/// Keep this catalog in sync with runner discovery in the architecture tests.
enum AppPlatform {
  android,
  ios,
  linux,
  macos,
  tvos,
  web,
  windows;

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
