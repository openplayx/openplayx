import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Gives Apple platforms an opportunity to show their LAN privacy prompt
/// before the user saves a connection. Completion is not an authorization result.
abstract final class LocalNetworkAccess {
  static const channel = MethodChannel('openplayx/local_network');

  static Future<void> request() async {
    if (kIsWeb ||
        (defaultTargetPlatform != TargetPlatform.iOS &&
            defaultTargetPlatform != TargetPlatform.macOS)) {
      return;
    }
    try {
      await channel.invokeMethod<void>('request');
    } on PlatformException {
      // Best effort: the actual connection still reports connection failures.
    } on MissingPluginException {
      // Older native runners may not yet expose this channel.
    }
  }
}
