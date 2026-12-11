import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'tvos_swipe_navigation.dart';

TvosRemoteInput? _remote;

Future<void> initializeTvosRemoteInput() async {
  if (kIsWeb || Platform.operatingSystem != 'tvos') return;
  final remote = _remote ??= TvosRemoteInput();
  try {
    await remote.start();
  } on MissingPluginException catch (error, stack) {
    FlutterError.reportError(
      FlutterErrorDetails(exception: error, stack: stack),
    );
  } on PlatformException catch (error, stack) {
    FlutterError.reportError(
      FlutterErrorDetails(exception: error, stack: stack),
    );
  }
}

/// Replaces FlutterTV's touch-to-held-key synthesis with distance-based steps.
/// Physical direction presses and their native long-press repeat stay native.
class TvosRemoteInput with WidgetsBindingObserver {
  TvosRemoteInput({ValueChanged<LogicalKeyboardKey>? onStep})
    : _onStep = onStep ?? _dispatch;

  static const _configuration = MethodChannel(
    'flutter/tv_remote',
    JSONMethodCodec(),
  );
  static const _touches = BasicMessageChannel<dynamic>(
    'flutter/tv_remote_touches',
    JSONMessageCodec(),
  );
  final ValueChanged<LogicalKeyboardKey> _onStep;
  final _swipe = TvosSwipeNavigation();
  Future<void>? _starting;
  bool _ready = false, _disposed = false, _active = true;

  // The pinned FlutterTV engine has no boolean for disabling touch repeat.
  // This unreachable event count disables only its continuous-swipe repeater;
  // all physical button behavior and timings retain the engine defaults.
  static const configuration = <String, Object>{
    'continuousSwipeMoveThreshold': 0x7fffffff,
  };

  Future<void> start() => _starting ??= _start();

  Future<void> _start() async {
    WidgetsBinding.instance.addObserver(this);
    _touches.setMessageHandler(_touch);
    try {
      // Native installs this channel as its engine starts. Like FlutterTV's
      // own controller, wait for acknowledgement before accepting raw touches.
      for (var attempt = 0; attempt < 50 && !_disposed; attempt++) {
        try {
          await _configuration.invokeMethod<void>('configure', configuration);
          if (!_disposed) _ready = true;
          return;
        } on MissingPluginException {
          if (attempt == 49) rethrow;
        } on PlatformException {
          if (attempt == 49) rethrow;
        }
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
    } catch (_) {
      dispose();
      rethrow;
    }
  }

  Future<dynamic> _touch(dynamic message) async {
    if (!_ready || !_active || _disposed || message is! Map) return null;
    final phase = message['type'], x = message['x'], y = message['y'];
    if (phase is! String || x is! num || y is! num) return null;
    final key = _swipe.update(phase, x.toDouble(), y.toDouble());
    if (key != null) _onStep(key);
    return null;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _active = state == AppLifecycleState.resumed;
    _swipe.reset();
  }

  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _ready = false;
    _swipe.reset();
    _touches.setMessageHandler(null);
    WidgetsBinding.instance.removeObserver(this);
  }

  static void _dispatch(LogicalKeyboardKey key) {
    final physical = switch (key) {
      LogicalKeyboardKey.arrowLeft => PhysicalKeyboardKey.arrowLeft,
      LogicalKeyboardKey.arrowRight => PhysicalKeyboardKey.arrowRight,
      LogicalKeyboardKey.arrowUp => PhysicalKeyboardKey.arrowUp,
      LogicalKeyboardKey.arrowDown => PhysicalKeyboardKey.arrowDown,
      _ => throw ArgumentError.value(key),
    };
    // A physical button owns its held key until native sends the release.
    if (HardwareKeyboard.instance.physicalKeysPressed.contains(physical)) {
      return;
    }
    for (final event in <KeyEvent>[
      KeyDownEvent(
        logicalKey: key,
        physicalKey: physical,
        timeStamp: Duration.zero,
      ),
      KeyUpEvent(
        logicalKey: key,
        physicalKey: physical,
        timeStamp: Duration.zero,
      ),
    ]) {
      HardwareKeyboard.instance.handleKeyEvent(event);
      // Same focus dispatch path as native keyboard messages and SnapshotTour.
      // ignore: deprecated_member_use
      final message = KeyMessage([event], null);
      // ignore: deprecated_member_use
      ServicesBinding.instance.keyEventManager.keyMessageHandler?.call(message);
    }
  }
}
