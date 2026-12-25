import 'dart:io';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:openplayx_media/openplayx_media.dart';

import 'player_window.dart';

/// Quitting shuts down every engine at once, while libmpv may still call back
/// into them. Installed in the main engine, this closes the player windows
/// first and cuts off any player of the main window.
abstract final class AppExit {
  /// The macOS runner asks here: Flutter's own exit request goes to whichever
  /// engine started last, or to none once that one is gone.
  static const _channel = MethodChannel('openplayx/app_exit');
  static AppLifecycleListener? _listener;
  static Future<void>? _prepared;

  static void install() {
    if (kIsWeb ||
        !(Platform.isMacOS || Platform.isLinux || Platform.isWindows)) {
      return;
    }
    if (Platform.isMacOS) {
      _channel.setMethodCallHandler((call) async {
        if (call.method != 'prepare') throw MissingPluginException();
        await prepare();
      });
    }
    _listener ??= AppLifecycleListener(
      onExitRequested: () async {
        await prepare();
        return AppExitResponse.exit;
      },
    );
  }

  @visibleForTesting
  static void uninstall() {
    _channel.setMethodCallHandler(null);
    _listener?.dispose();
    _listener = null;
    _prepared = null;
  }

  static Future<void> prepare() => _prepared ??= _prepare();

  static Future<void> _prepare() async {
    try {
      await PlayerWindows.closeAll();
    } catch (error) {
      debugPrint('Could not close the player windows: $error');
    }
    MpvBackend.detachAll();
  }
}
