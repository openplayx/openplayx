import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../core/app_platform.dart';

/// How this install describes itself in Space device lists: a readable
/// model name ("iPhone 15 Pro", "MacBook Pro (16-inch, 2021)") plus the OS and
/// app versions. Lookups that fail (tvOS has no device_info plugin, tests have
/// no platform channels) fall back to the bare `OpenPlayX <os>` name.
class DeviceDescriptor {
  const DeviceDescriptor({
    required this.name,
    required this.platform,
    this.model,
    this.osVersion,
    this.appVersion,
  });

  factory DeviceDescriptor.fallback() => DeviceDescriptor(
    name: 'OpenPlayX ${AppPlatform.operatingSystem}',
    platform: AppPlatform.operatingSystem,
  );

  final String name;
  final String platform;
  final String? model;
  final String? osVersion;
  final String? appVersion;

  /// Fields accepted by `/devices/register` (name and platform always sent).
  Map<String, String> get registration => {
    'name': name,
    'platform': platform,
    if (model != null) 'model': model!,
    if (osVersion != null) 'os_version': osVersion!,
    if (appVersion != null) 'app_version': appVersion!,
  };

  /// Overrides the platform lookup (tests).
  @visibleForTesting
  static DeviceDescriptor? debugOverride;

  static Future<DeviceDescriptor>? _current;

  static Future<DeviceDescriptor> current() {
    final override = debugOverride;
    if (override != null) return Future.value(override);
    return _current ??= _read();
  }

  static Future<DeviceDescriptor> _read() async {
    final platform = AppPlatform.operatingSystem;
    String? model;
    String? osVersion;
    String? appVersion;
    try {
      appVersion = _clean((await PackageInfo.fromPlatform()).version, 40);
    } catch (_) {}
    if (platform != 'tvos' && !AppPlatform.isSmartTv) {
      try {
        final info = DeviceInfoPlugin();
        if (Platform.isIOS) {
          final ios = await info.iosInfo;
          model = ios.isiOSAppOnMac ? 'Mac' : ios.modelName;
          osVersion = ios.systemVersion;
        } else if (Platform.isAndroid) {
          final android = await info.androidInfo;
          final brand = android.manufacturer.trim();
          final device = android.model.trim();
          model = device.toLowerCase().startsWith(brand.toLowerCase())
              ? device
              : '${_capitalize(brand)} $device';
          osVersion = android.version.release;
        } else if (Platform.isMacOS) {
          final mac = await info.macOsInfo;
          model = mac.modelName.isNotEmpty ? mac.modelName : mac.model;
          osVersion =
              '${mac.majorVersion}.${mac.minorVersion}'
              '${mac.patchVersion > 0 ? '.${mac.patchVersion}' : ''}';
        } else if (Platform.isWindows) {
          final windows = await info.windowsInfo;
          model = windows.computerName;
          osVersion = [
            windows.productName,
            windows.displayVersion,
          ].where((v) => v.trim().isNotEmpty).join(' ');
        } else if (Platform.isLinux) {
          final linux = await info.linuxInfo;
          model = linux.prettyName;
          osVersion = linux.versionId;
        }
      } catch (_) {}
    }
    model = _clean(model, 100);
    return DeviceDescriptor(
      name: _clean(model, 100) ?? 'OpenPlayX $platform',
      platform: platform,
      model: model,
      osVersion: _clean(osVersion, 60),
      appVersion: appVersion,
    );
  }

  static String? _clean(String? value, int max) {
    final text = value?.trim();
    if (text == null || text.isEmpty) return null;
    return text.length > max ? text.substring(0, max) : text;
  }

  static String _capitalize(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}
