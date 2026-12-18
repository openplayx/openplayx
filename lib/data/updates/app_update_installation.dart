import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../core/app_platform.dart';

class AppUpdateInstallation {
  const AppUpdateInstallation(this.channel, this.build);

  final String channel;
  final int build;

  Map<String, String> get headers => {
    'X-OpenPlayX-Channel': channel,
    'X-OpenPlayX-Build': '$build',
  };

  static Future<AppUpdateInstallation?>? _installed;
  static bool _television = const bool.fromEnvironment('OPENPLAYX_ANDROID_TV');

  static void configure({required bool television}) {
    _television = _television || television;
  }

  static Future<AppUpdateInstallation?> installed() =>
      _installed ??= _readInstallation();

  static Future<AppUpdateInstallation?> _readInstallation() async {
    if (kIsWeb) return null;
    try {
      final platform = AppPlatform.operatingSystem;
      const packagedBuild = int.fromEnvironment('OPENPLAYX_RELEASE_BUILD');
      final info = packagedBuild > 0 && platform != 'android'
          ? null
          : await PackageInfo.fromPlatform();
      final googlePlay =
          const bool.fromEnvironment('OPENPLAYX_GOOGLE_PLAY') ||
          info?.installerStore == 'com.android.vending';
      final channel = switch (platform) {
        'android' when googlePlay && _television => 'google-play-tv',
        'android' when googlePlay => 'google-play',
        'android' when _television => 'android-tv',
        'android' => 'android-apk',
        'ios' => 'ios-app-store',
        'macos' when const bool.fromEnvironment('OPENPLAYX_STORE_BILLING') =>
          'mac-app-store',
        _ => platform,
      };
      final build = packagedBuild > 0
          ? packagedBuild
          : int.tryParse(info?.buildNumber ?? '');
      if (build == null || build <= 0 || build > 2147483647) return null;
      return AppUpdateInstallation(channel, build);
    } on Exception {
      return null;
    }
  }
}
