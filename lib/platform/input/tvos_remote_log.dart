import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'tvos_remote_input.dart';

/// Local trace of the raw remote input, to find out on real hardware what the
/// touch surface reports. Off unless the build asks for it with
/// `--dart-define=OPENPLAYX_TV_REMOTE_LOG=true`; see docs/tvos.md.
///
/// It only watches. Every line is [prefix] and one JSON object; `us` is the
/// time Dart received the input, on one monotonic clock for touches and keys.
class TvosRemoteLog {
  TvosRemoteLog() {
    _line({'kind': 'start', 'version': 1});
  }

  static const enabled = bool.fromEnvironment('OPENPLAYX_TV_REMOTE_LOG');
  static const prefix = '[tv-remote] ';

  /// Only the remote's own keys: anything else could be typed text.
  static final _keys = {
    LogicalKeyboardKey.arrowLeft: 'left',
    LogicalKeyboardKey.arrowRight: 'right',
    LogicalKeyboardKey.arrowUp: 'up',
    LogicalKeyboardKey.arrowDown: 'down',
    LogicalKeyboardKey.select: 'select',
    LogicalKeyboardKey.enter: 'enter',
    LogicalKeyboardKey.goBack: 'back',
    LogicalKeyboardKey.escape: 'escape',
  };

  /// Takes the lines instead of the console.
  @visibleForTesting
  static void Function(String line)? debugWrite;

  // The root zone's print: diagnostics turn `debugPrint` and the app zone's
  // `print` into breadcrumbs that leave the device with the next report.
  final _write = debugWrite ?? Zone.root.print;
  final _clock = Stopwatch()..start();
  final _sources = <LogicalKeyboardKey, RemoteKeySource>{};

  /// A message of the touch channel as it came, valid or not. A coordinate
  /// that is not a finite number becomes null.
  void touch(dynamic message) {
    if (message is! Map) return _line({'kind': 'touch', 'type': null});
    final type = message['type'];
    _line({
      'kind': 'touch',
      'type': type is String ? type : null,
      'x': _coordinate(message['x']),
      'y': _coordinate(message['y']),
    });
  }

  void key(KeyEvent event) {
    final key = event.logicalKey, name = _keys[key];
    if (name == null) return;
    // Only a key going down tells where it came from; what follows belongs to
    // the same press.
    final source = event is KeyDownEvent
        ? _sources[key] = remoteKeySource(event)
        : _sources[key] ?? remoteKeySource(event);
    if (event is KeyUpEvent) _sources.remove(key);
    _line({
      'kind': 'key',
      'key': name,
      'phase': switch (event) {
        KeyDownEvent() => 'down',
        KeyRepeatEvent() => 'repeat',
        _ => 'up',
      },
      'source': source.name,
    });
  }

  static num? _coordinate(dynamic value) =>
      value is num && value.isFinite ? value : null;

  void _line(Map<String, Object?> fields) => _write(
    '$prefix${jsonEncode({'us': _clock.elapsedMicroseconds, ...fields})}',
  );
}
