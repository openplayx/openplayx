import 'package:flutter/services.dart';

/// Distance-based navigation for FlutterTV's normalized [-1, 1] touch stream.
/// No timer or pending moves: a stationary finger cannot keep moving focus.
class TvosSwipeNavigation {
  static const horizontalStep = .24;
  static const verticalStep = .30;
  double? _x, _y;

  void reset() => _x = _y = null;

  LogicalKeyboardKey? update(String phase, double x, double y) {
    if (!x.isFinite || !y.isFinite) {
      reset();
      return null;
    }
    switch (phase) {
      case 'started':
        _x = x;
        _y = y;
      case 'move':
        final fromX = _x, fromY = _y;
        if (fromX == null || fromY == null) return null;
        final dx = x - fromX, dy = y - fromY;
        final horizontal = dx.abs() / horizontalStep;
        final vertical = dy.abs() / verticalStep;
        if (horizontal < 1 && vertical < 1) return null;
        // Consume the current travel, including overshoot. Delayed/coalesced
        // samples must not leave a backlog that advances after the finger stops.
        _x = x;
        _y = y;
        return horizontal > vertical
            ? (dx > 0
                  ? LogicalKeyboardKey.arrowRight
                  : LogicalKeyboardKey.arrowLeft)
            : (dy > 0
                  ? LogicalKeyboardKey.arrowDown
                  : LogicalKeyboardKey.arrowUp);
      case 'ended':
      case 'cancelled':
      case 'click_s':
      case 'click_e':
        reset();
      // `loc` is the controller's absolute D-pad position, not finger travel.
      // Using both streams would count one gesture twice.
    }
    return null;
  }
}
