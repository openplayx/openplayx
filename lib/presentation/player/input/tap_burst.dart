import 'dart:async';

import 'package:flutter/gestures.dart';

/// The physical part of the video a tap is on; the same in every language.
enum TapZone {
  left,
  center,
  right;

  /// Three equal columns.
  static TapZone at(double x, double width) => x <= width / 3
      ? left
      : x < width * 2 / 3
      ? center
      : right;
}

/// Tells single, double and further taps on the video apart.
///
/// A double tap on a side starts a burst: from then on every single tap on
/// that side counts at once, until [window] passes without one or anything
/// else happens. A tap elsewhere ends the burst and is the first of its own.
///
/// It only sorts taps that a gesture recognizer already accepted: [down]
/// says when and where a press began, [tap] that it was a tap. [interrupt]
/// says that the press became something else.
class TapBurst {
  TapBurst({
    required this.now,
    required this.window,
    required this.onSingle,
    required this.onCenter,
    required this.onSide,
  });

  final DateTime Function() now;

  /// How long a burst waits for its next tap.
  final Duration Function() window;

  /// A tap that is not part of a double tap; known after
  /// [kDoubleTapTimeout] at the latest.
  final void Function() onSingle;

  /// A double tap in the centre. It starts no burst.
  final void Function() onCenter;

  /// The double tap on a side and every further tap of its burst. False when
  /// the media cannot jump: that is no burst.
  final bool Function(TapZone side) onSide;

  /// The press that is down.
  TapZone? _press;

  /// A tap that a second one may still turn into a double tap.
  TapZone? _first;
  DateTime? _firstAt;
  Timer? _timer;

  TapZone? _burst;
  DateTime? _burstAt;

  /// A press began in [zone]. Its time decides, not that of its release.
  void down(TapZone zone) {
    final at = now();
    _press = zone;
    if (_burst != zone || at.difference(_burstAt!) > window()) _burst = null;
    if (_first == null) return;
    if (_first == zone && at.difference(_firstAt!) < kDoubleTapTimeout) {
      // Undecided until this press is over.
      _timer?.cancel();
    } else {
      _single();
    }
  }

  /// The press was a tap. Without a press it comes from a screen reader.
  void tap() {
    final zone = _press;
    _press = null;
    if (zone == null) return onSingle();
    if (_burst == zone) {
      if (_side(zone)) return;
    } else if (_first == zone) {
      _clearFirst();
      zone == TapZone.center ? onCenter() : _side(zone);
      return;
    }
    _first = zone;
    _firstAt = now();
    _timer = Timer(kDoubleTapTimeout, _single);
  }

  bool _side(TapZone side) {
    final jumped = onSide(side);
    _burst = jumped ? side : null;
    _burstAt = now();
    return jumped;
  }

  /// Another gesture or a control took over. A first tap before it stays a
  /// single tap.
  void interrupt() {
    _press = null;
    _burst = null;
    _single();
  }

  /// Forgets everything, also a first tap: the player does something else.
  void reset() {
    _press = null;
    _burst = null;
    _clearFirst();
  }

  void _single() {
    if (_first == null) return;
    _clearFirst();
    onSingle();
  }

  void _clearFirst() {
    _timer?.cancel();
    _timer = null;
    _first = null;
  }
}
