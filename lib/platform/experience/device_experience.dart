import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../core/app_platform.dart';

/// Native identification only; layout and input policies belong to presentation.
class DeviceExperience {
  const DeviceExperience({
    MethodChannel channel = const MethodChannel('openplayx/device_experience'),
  }) : _channel = channel;

  final MethodChannel _channel;

  Future<bool> isTelevision() async {
    if (const bool.fromEnvironment('OPX_TV')) return true;
    if (kIsWeb) return false;
    if (Platform.operatingSystem == 'tvos' || AppPlatform.isSmartTv) {
      return true;
    }
    if (!Platform.isAndroid) return false;
    try {
      return await _channel.invokeMethod<bool>('isTelevision') ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }
}
