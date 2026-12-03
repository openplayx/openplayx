import 'dart:async';

import 'package:flutter/foundation.dart';

import 'screen_awake_native.dart'
    if (dart.library.js_interop) 'screen_awake_web.dart'
    as platform;

/// One coordinator per Flutter engine. Separate player windows have their own
/// native inhibitors; multiple sessions in one engine share this lease count.
class ScreenAwakeCoordinator {
  ScreenAwakeCoordinator({required this.setEnabled});

  static final shared = ScreenAwakeCoordinator(
    setEnabled: platform.ScreenAwakePlatform().setEnabled,
  );

  final Future<void> Function(bool) setEnabled;
  final _owners = <Object>{};
  Future<void> _pending = Future.value();
  bool? _applied;

  /// Completes after the currently queued native requests (also for shutdown).
  Future<void> get settled => _pending;

  void _update(Object owner, bool enabled) {
    final changed = enabled ? _owners.add(owner) : _owners.remove(owner);
    if (!changed && _applied != null) return;
    final wanted = _owners.isNotEmpty;
    // Keep an outstanding acquisition ahead of its release. A late response
    // must never leave the screen awake after pause or window disposal.
    _pending = _pending.then((_) async {
      if (_applied == wanted) return;
      try {
        await setEnabled(wanted);
        _applied = wanted;
      } catch (error) {
        _applied = null;
        debugPrint('Unable to update playback screen wake lock: $error');
      }
    });
  }
}

/// An engine-independent playback session's claim on the screen wake lock.
class ScreenAwakeSession {
  ScreenAwakeSession({ScreenAwakeCoordinator? coordinator})
    : _coordinator = coordinator ?? ScreenAwakeCoordinator.shared;

  final ScreenAwakeCoordinator _coordinator;
  bool _disposed = false;
  bool? _playing;

  void setPlaying(bool playing) {
    if (_disposed || _playing == playing) return;
    _playing = playing;
    _coordinator._update(this, playing);
  }

  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _coordinator._update(this, false);
  }
}
