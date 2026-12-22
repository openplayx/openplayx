import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'tvos_remote_log.dart';
import 'tvos_swipe_navigation.dart';

TvosRemoteInput? _remote;

/// What made a direction key of a TV remote.
enum RemoteKeySource {
  /// A button: a D-pad, a remote's ring or a click on the edge of the touch
  /// surface.
  press,

  /// A finger moving over the touch surface.
  touch,

  /// tvOS before [TvosRemoteInput] took over the touches: the engine then
  /// turns them into the same keys as presses.
  unknown,
}

/// A direction key that [TvosRemoteInput] made from finger travel.
class TouchDirectionEvent extends KeyDownEvent {
  const TouchDirectionEvent({
    required super.physicalKey,
    required super.logicalKey,
    required super.timeStamp,
  });
}

/// Overrides whether this is tvOS for [remoteKeySource].
@visibleForTesting
bool? debugTvosRemote;

/// Tells swipes from presses.
///
/// The pinned engine (`FlutterTvRemotePlugin`) sends direction keys from two
/// places: UIPress recognizers and its continuous-swipe repeater. The
/// acknowledged [TvosRemoteInput.configuration] stops the latter, so from then
/// on every native arrow is a UIPress and every swipe a [TouchDirectionEvent].
///
/// Hardware limit: the key carries nothing about how hard the surface was
/// touched. Should a remote report a light tap on its edge as a UIPress, it is
/// a [RemoteKeySource.press] here; only a real remote can show that.
RemoteKeySource remoteKeySource(KeyEvent event) {
  if (event is TouchDirectionEvent) return RemoteKeySource.touch;
  final tvos =
      debugTvosRemote ?? (!kIsWeb && Platform.operatingSystem == 'tvos');
  return tvos && !TvosRemoteInput._ownsTouches
      ? RemoteKeySource.unknown
      : RemoteKeySource.press;
}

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
  TvosRemoteInput({
    ValueChanged<LogicalKeyboardKey>? onStep,
    @visibleForTesting TvosRemoteLog? log,
  }) : _onStep = onStep ?? _dispatch,
       _log = log ?? (TvosRemoteLog.enabled ? TvosRemoteLog() : null);

  static const _configuration = MethodChannel(
    'flutter/tv_remote',
    JSONMethodCodec(),
  );
  static const _touches = BasicMessageChannel<dynamic>(
    'flutter/tv_remote_touches',
    JSONMessageCodec(),
  );
  final ValueChanged<LogicalKeyboardKey> _onStep;
  final TvosRemoteLog? _log;
  final _swipe = TvosSwipeNavigation();
  Future<void>? _starting;
  bool _ready = false, _disposed = false, _active = true;

  /// Whether the engine has stopped making keys from touches itself.
  static bool _ownsTouches = false;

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
    if (_log != null) HardwareKeyboard.instance.addHandler(_logKey);
    try {
      // Native installs this channel as its engine starts. Like FlutterTV's
      // own controller, wait for acknowledgement before accepting raw touches.
      for (var attempt = 0; attempt < 50 && !_disposed; attempt++) {
        try {
          await _configuration.invokeMethod<void>('configure', configuration);
          if (!_disposed) _ready = _ownsTouches = true;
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

  bool _logKey(KeyEvent event) {
    _log?.key(event);
    return false;
  }

  Future<dynamic> _touch(dynamic message) async {
    _log?.touch(message);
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
    _ready = _ownsTouches = false;
    _swipe.reset();
    _touches.setMessageHandler(null);
    if (_log != null) HardwareKeyboard.instance.removeHandler(_logKey);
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
      TouchDirectionEvent(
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
