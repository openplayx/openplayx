import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// A per-player bridge. macOS and Linux register it only on player windows;
/// Windows plays in the main window, which itself becomes the small window.
/// Android uses its activity and iOS uses the current engine's video output.
class PictureInPictureController extends ChangeNotifier {
  PictureInPictureController({MethodChannel? channel})
    : _channel = channel ?? const MethodChannel('openplayx/picture_in_picture');

  final MethodChannel _channel;
  bool supported = false;
  bool active = false;
  bool entering = false;
  bool restoring = false;
  bool _disposed = false;

  bool get keepsPlaying => active || entering || restoring;

  /// The system can open the small window by itself when the user leaves.
  bool get supportsAutoEnter =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  /// iOS moves a separate native video output.
  bool get requiresVideoHandle =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

  Future<void> initialize() async {
    _channel.setMethodCallHandler((call) async {
      if (_disposed) return;
      if (call.method == 'starting') {
        prepare();
      } else if (call.method == 'changed') {
        active = call.arguments == true;
        entering = false;
        restoring = false;
        notifyListeners();
      } else if (call.method == 'restoring') {
        active = false;
        entering = false;
        restoring = true;
        notifyListeners();
      } else if (call.method == 'closed') {
        active = entering = restoring = false;
        // iOS gave up being ready together with the window.
        if (requiresVideoHandle) _autoEnter = null;
        notifyListeners();
      }
    });
    try {
      supported = await _channel.invokeMethod<bool>('isSupported') ?? false;
    } on MissingPluginException {
      supported = false;
    } on PlatformException {
      supported = false;
    }
    if (!_disposed) notifyListeners();
  }

  void completeRestore() {
    if (!restoring) return;
    restoring = false;
    notifyListeners();
  }

  /// Hide mobile chrome before the system captures the activity's first frame.
  void prepare() {
    entering = true;
    notifyListeners();
  }

  /// Undoes [prepare] when the player went away before [enter].
  void cancelPrepare() {
    if (!entering) return;
    entering = false;
    notifyListeners();
  }

  Future<void> enter({required double aspectRatio, int? handle}) async {
    if (requiresVideoHandle) _autoEnter = null;
    try {
      final accepted = await _channel.invokeMethod<bool>('enter', {
        'aspectRatio': aspectRatio,
        if (handle != null) 'handle': handle.toString(),
      });
      if (accepted != true) throw StateError('Picture in picture unavailable');
      // `changed` is authoritative: acceptance can precede the OS transition.
    } catch (_) {
      entering = false;
      if (!_disposed) notifyListeners();
      rethrow;
    }
  }

  Future<void> exit() async {
    await _channel.invokeMethod<void>('exit');
  }

  /// The app went to the background. iOS says only a moment later whether the
  /// small window opens, and answers with `closed` when it does not: playback
  /// must not pause until then.
  void leavingApp() {
    if (requiresVideoHandle && _autoEnter == true && !keepsPlaying) prepare();
  }

  bool? _autoEnter;
  double? _autoEnterRatio;
  int? _autoEnterHandle;

  /// Lets leaving the app enter PiP on its own while [enabled]: Android with
  /// `setAutoEnterEnabled` on 12+ and `onUserLeaveHint` before, iOS with
  /// `canStartPictureInPictureAutomaticallyFromInline` for the video output
  /// [handle]. Repeated identical calls are dropped.
  Future<void> setAutoEnter({
    required bool enabled,
    double aspectRatio = 16 / 9,
    int? handle,
  }) async {
    if (_disposed || !supported) return;
    if (_autoEnter == enabled &&
        (!enabled ||
            _autoEnterRatio == aspectRatio && _autoEnterHandle == handle)) {
      return;
    }
    _autoEnter = enabled;
    _autoEnterRatio = aspectRatio;
    _autoEnterHandle = handle;
    try {
      final ready = await _channel.invokeMethod<bool>('setAutoEnter', {
        'enabled': enabled,
        'aspectRatio': aspectRatio,
        if (handle != null) 'handle': handle.toString(),
      });
      // The video output was not there yet, or the window is open: ask again.
      if (enabled && requiresVideoHandle && ready != true) _autoEnter = null;
    } on MissingPluginException {
      // Platforms without auto-enter.
    } on PlatformException {
      // Best effort: the manual button still works.
    }
  }

  @override
  void dispose() {
    if (_autoEnter == true) {
      unawaited(
        _channel
            .invokeMethod<bool>('setAutoEnter', {'enabled': false})
            .catchError((Object _) => null),
      );
    }
    _disposed = true;
    if (keepsPlaying) {
      unawaited(_channel.invokeMethod<void>('exit').catchError((Object _) {}));
    }
    _channel.setMethodCallHandler(null);
    super.dispose();
  }
}
