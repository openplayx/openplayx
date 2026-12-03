import 'package:flutter/services.dart';

class ScreenAwakePlatform {
  static const _channel = MethodChannel('openplayx/screen_awake');

  Future<void> setEnabled(bool enabled) =>
      _channel.invokeMethod<void>('setEnabled', enabled);
}
