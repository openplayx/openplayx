import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// Sizes of the wheel events of one platform, in logical pixels. The desktop
/// engines report no notches, only distances, and each its own.
@immutable
class WheelUnits {
  const WheelUnits({required this.notch, required this.step, this.slowNotch});

  /// Any event of this size is a notch, however large it is: systems speed
  /// up a wheel that turns fast.
  final double notch;

  /// Smaller events make a step together once they reach this distance.
  final double step;

  /// An event of this size is a notch too if none came just before it.
  final double? slowNotch;

  static WheelUnits of(TargetPlatform platform, double devicePixelRatio) =>
      switch (platform) {
        // 40 for a line. A mouse wheel turned slowly reports a tenth of one.
        TargetPlatform.macOS => const WheelUnits(
          notch: 40,
          step: 40,
          slowNotch: 4,
        ),
        // 100/3 for a line and three lines a notch by default, in pixels of
        // the display.
        TargetPlatform.windows => WheelUnits(
          notch: 32 / devicePixelRatio,
          step: 100 / devicePixelRatio,
        ),
        // 53 for a notch; some wheels report halves.
        _ => const WheelUnits(notch: 26, step: 50),
      };
}

/// Turns wheel and trackpad events into few, equal steps.
///
/// A notch of a wheel is one step; everything finer adds up to a step. The
/// events of one gesture form a session, which keeps to one axis and ends
/// with the fingers or a pause. What did not make a step is then forgotten.
///
/// A wheel gives no sign of inertia, so whatever the source is, a session
/// does at most [maxPerSession] steps in one direction, and all sessions
/// together [maxPerSecond]. Steps beyond that are dropped, never put off.
///
/// It has no timers: every decision is taken when an event arrives.
class ScrollSteps {
  ScrollSteps({required this.onStep, this.now = DateTime.now});

  static const maxPerSecond = 10;
  static const maxPerSession = 20;

  /// Distance of the fingers on a trackpad for one step.
  static const trackpadStep = 40.0;

  /// Distance after which small events decide the axis of their session.
  static const axisLock = 10.0;

  /// A pause this long ends a session of a wheel; a trackpad ends its own,
  /// but not on every system.
  static const wheelPause = Duration(milliseconds: 200);
  static const trackpadPause = Duration(milliseconds: 300);

  /// Shortest time between two notches that are smaller than usual. A
  /// smooth stream of events is faster.
  static const slowNotchPause = Duration(milliseconds: 40);

  /// Steps to do at once, never zero: right and down are positive.
  final void Function(Axis axis, int steps) onStep;
  final DateTime Function() now;

  _Session? _session;
  DateTime? _lastWheel;

  /// Times of the last steps, up or left and down or right.
  final _back = <DateTime>[], _forward = <DateTime>[];

  /// One event of a wheel, or of a trackpad presented as one, which has no
  /// notches ([hasNotches] false). With [horizontal] both axes count as
  /// the horizontal one. An event that is not [allowed] or belongs to another
  /// [scope] than its session silences the session.
  void wheel(
    Offset delta, {
    required WheelUnits units,
    bool hasNotches = true,
    bool horizontal = false,
    bool allowed = true,
    Object? scope,
  }) {
    final at = now();
    final sinceWheel = _since(_lastWheel, at);
    _lastWheel = at;
    var session = _resume(at, scope, trackpad: false);
    if (!allowed) session.silent = true;
    if (session.silent) {
      session.last = at;
      return;
    }
    if (session.horizontal != horizontal) {
      // Shift was pressed or released.
      if (session.horizontal != null) session = _start(at, scope);
      session.horizontal = horizontal;
    }
    final axis = _mainAxis(delta);
    final size = _along(delta, axis).abs();
    if (size == 0) return;
    final slow = units.slowNotch;
    final notch =
        hasNotches &&
        (size >= units.notch ||
            slow != null && size >= slow && sinceWheel >= slowNotchPause);
    if (!notch) {
      session.notchesOnly = false;
      _add(session, delta, units.step, at);
      return;
    }
    final oneAxis = delta.dx == 0 || delta.dy == 0;
    if (session.axis != null && session.axis != axis) {
      // A tilted wheel after a turned one is meant; a stray event of a
      // smooth stream is not.
      if (!session.notchesOnly || !oneAxis) return;
      session = _start(at, scope)..horizontal = horizontal;
    }
    if (!oneAxis) session.notchesOnly = false;
    session
      ..last = at
      ..axis = axis
      ..rest = 0;
    _emit(session, _along(delta, axis) < 0 ? -1 : 1, at);
  }

  /// Fingers touched the trackpad.
  void trackpadStart() => _session = null;

  /// The fingers moved by [delta]. [scale] and [rotation] are those since
  /// the start; both change during a pinch, which is no scrolling.
  void trackpadMove(
    Offset delta, {
    double scale = 1,
    double rotation = 0,
    bool horizontal = false,
    bool allowed = true,
    Object? scope,
  }) {
    final at = now();
    final session = _resume(at, scope, trackpad: true);
    final stepped = session.direction != 0;
    // Fingers that scroll drift apart a little as well.
    if (!allowed ||
        (scale - 1).abs() > (stepped ? .1 : .02) ||
        rotation.abs() > (stepped ? .3 : .1)) {
      session.silent = true;
    }
    // Shift counts from the start of the gesture to its end.
    session
      ..horizontal ??= horizontal
      ..last = at;
    if (session.silent) return;
    _add(session, delta, trackpadStep, at);
  }

  /// The fingers left the trackpad, or the system stopped an inertia.
  void end() => _session = null;

  _Session _start(DateTime at, Object? scope, {bool trackpad = false}) =>
      _session = _Session(at, scope, trackpad: trackpad);

  _Session _resume(DateTime at, Object? scope, {required bool trackpad}) {
    final session = _session;
    if (session == null ||
        session.trackpad != trackpad ||
        _since(session.last, at) >= (trackpad ? trackpadPause : wheelPause)) {
      return _start(at, scope, trackpad: trackpad);
    }
    if (session.scope != scope) session.silent = true;
    return session;
  }

  void _add(_Session session, Offset delta, double step, DateTime at) {
    final double moved;
    if (session.axis case final axis?) {
      moved = _along(delta, axis);
      // Movement across the axis alone does not keep the session.
      if (moved == 0) return;
    } else {
      session.start = Offset(
        _sum(session.start.dx, delta.dx),
        _sum(session.start.dy, delta.dy),
      );
      final axis = _mainAxis(session.start);
      moved = _along(session.start, axis);
      if (moved.abs() >= axisLock) session.axis = axis;
    }
    session.last = at;
    if (session.axis == null) return;
    session.rest = _sum(session.rest, moved);
    final steps = (session.rest / step).truncate();
    if (steps == 0) return;
    session.rest -= steps * step;
    _emit(session, steps, at);
  }

  void _emit(_Session session, int steps, DateTime at) {
    if (steps.sign != session.direction) {
      session
        ..direction = steps.sign
        ..steps = 0;
    }
    final recent = steps < 0 ? _back : _forward;
    recent.removeWhere(
      (time) => _since(time, at) >= const Duration(seconds: 1),
    );
    final count = math.min(
      steps.abs(),
      math.min(maxPerSession - session.steps, maxPerSecond - recent.length),
    );
    if (count < steps.abs()) session.rest = 0;
    if (count <= 0) return;
    session.steps += count;
    recent.addAll(List.filled(count, at));
    onStep(
      session.horizontal! ? Axis.horizontal : session.axis!,
      steps.sign * count,
    );
  }

  /// A turn starts again from zero instead of undoing the rest first.
  static double _sum(double rest, double delta) =>
      rest * delta < 0 ? delta : rest + delta;

  static Axis _mainAxis(Offset delta) =>
      delta.dx.abs() > delta.dy.abs() ? Axis.horizontal : Axis.vertical;

  static double _along(Offset delta, Axis axis) =>
      axis == Axis.horizontal ? delta.dx : delta.dy;

  /// A clock that was set back counts as a long pause.
  static Duration _since(DateTime? time, DateTime at) {
    if (time == null) return const Duration(days: 1);
    final passed = at.difference(time);
    return passed.isNegative ? const Duration(days: 1) : passed;
  }
}

class _Session {
  _Session(this.last, this.scope, {required this.trackpad});
  final bool trackpad;
  final Object? scope;
  DateTime last;

  /// The rest of this session does nothing.
  bool silent = false;

  /// Null until the first event that counts.
  bool? horizontal;

  /// So far there were only notches on one axis.
  bool notchesOnly = true;

  Axis? axis;

  /// Movement before [axis] was known, then what is left of the last step.
  Offset start = Offset.zero;
  double rest = 0;

  /// Steps in [direction] since the last turn.
  int direction = 0, steps = 0;
}
