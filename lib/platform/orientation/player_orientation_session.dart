import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'player_orientation.dart';

/// Keeps orientation requests ordered and restores the OS default on exit.
///
/// Following the system is only the starting mode: once the user picks a
/// direction by hand, that choice holds until this playback session ends
/// (new media, playback end or exit), regardless of rotation or the setting.
class PlayerOrientationSession {
  /// tvOS shares iOS's target identity but has no physical orientation channel.
  bool get canObserveDeviceOrientation =>
      !kIsWeb &&
      Platform.operatingSystem != 'tvos' &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  Stream<String> get deviceOrientations =>
      const EventChannel('openplayx/device_orientation')
          .receiveBroadcastStream()
          .where((event) => event is String)
          .cast<String>();

  Future<void> _pending = Future.value();
  bool _changed = false;
  bool _active = false;
  bool get active => _active;
  bool _followSystem = true;
  bool _manual = false;
  bool get manual => _manual;
  String? _deviceOrientation;

  Future<void> start({
    required bool followSystem,
    required PlayerScreenOrientation current,
  }) {
    _active = true;
    _manual = false;
    _followSystem = followSystem;
    return _apply(followSystem ? PlayerScreenOrientation.system : current);
  }

  Future<void> setFollowSystem(
    bool followSystem,
    PlayerScreenOrientation current,
  ) async {
    if (_followSystem == followSystem || !_active) return;
    _followSystem = followSystem;
    if (_manual) return;
    await _apply(followSystem ? PlayerScreenOrientation.system : current);
  }

  // Physical direction events are independent of the locked Flutter viewport.
  // The initial reading establishes a baseline; a later change re-applies the
  // system mode unless the user took over. Face-up/down readings are filtered
  // by the native adapters.
  Future<void> deviceOrientationChanged(String orientation) async {
    final previous = _deviceOrientation;
    _deviceOrientation = orientation;
    if (!_active ||
        !_followSystem ||
        _manual ||
        previous == null ||
        previous == orientation) {
      return;
    }
    await _apply(PlayerScreenOrientation.system);
  }

  Future<void> _request(List<DeviceOrientation> orientations) {
    final request = _pending.then(
      (_) => SystemChrome.setPreferredOrientations(orientations),
    );
    // A failed request must not block a later restore.
    _pending = request.catchError((Object _) {});
    return request;
  }

  /// A direction the user picked; it overrides following the system for the
  /// rest of this session.
  Future<void> choose(PlayerScreenOrientation orientation) {
    _manual = true;
    return _apply(orientation);
  }

  Future<void> _apply(PlayerScreenOrientation orientation) {
    _changed = true;
    return _request(orientation.orientations);
  }

  Future<void> restore() async {
    _active = false;
    _manual = false;
    if (!_changed) return;
    _changed = false;
    try {
      await _request(const []);
    } catch (_) {
      _changed = true;
      rethrow;
    }
  }
}
