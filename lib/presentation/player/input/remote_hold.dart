import 'dart:async';

import 'package:flutter/services.dart';

/// The one remote key that is down, and what holding it does.
///
/// A press ends in exactly one way: released early ([claim]'s `onShort`),
/// held past the threshold (`onHold`, then `onEnd` once), or cancelled before
/// that (nothing). Holding runs on its own timers, so it does not depend on
/// whether or how fast the system repeats the key.
class RemoteHold {
  /// How long a key is down before it counts as held.
  static const threshold = Duration(milliseconds: 500);

  /// Shortest time between two steps of a held key.
  static const interval = Duration(milliseconds: 200);

  /// A hold whose release got lost ends this long after the last repeat, or
  /// after [limit] with a remote that sends no repeats.
  static const silence = Duration(seconds: 2);
  static const limit = Duration(seconds: 10);

  LogicalKeyboardKey? _key;
  bool _claimed = false, _held = false;
  void Function()? _onShort, _onEnd;
  bool Function()? _onHold;
  Duration? _every;
  Timer? _timer, _lost;
  DateTime? _repeatedAt;

  /// Keys whose last release never came, or was only made up by the system.
  final _unreleased = <LogicalKeyboardKey>{};

  /// Whether the key that is down can be told to be short or held. After a
  /// lost release its presses have to act at once, until a release comes.
  bool get tellsReleases => _key != null && !_unreleased.contains(_key);

  /// Whether [key] is down and its press was used up by [claim]. Repeats of
  /// it belong to nobody else, also after [cancel].
  bool claims(LogicalKeyboardKey key) => _claimed && _key == key;

  /// [key] went down; an earlier key is given up.
  void press(LogicalKeyboardKey key) {
    cancel();
    if (key == _key) _unreleased.add(key);
    _key = key;
    _claimed = false;
    _repeatedAt = null;
  }

  /// The system repeated [key], so it is still down.
  void repeat(LogicalKeyboardKey key) {
    if (key == _key && _lost != null) _expect(silence);
  }

  /// [key] went up. Other keys do not matter. [synthesized]: the system only
  /// concluded that from a later event.
  void release(LogicalKeyboardKey key, {bool synthesized = false}) {
    if (key != _key) return;
    synthesized ? _unreleased.add(key) : _unreleased.remove(key);
    final short = _held ? null : _onShort;
    cancel();
    _key = null;
    _claimed = false;
    short?.call();
  }

  /// Uses the current press. Without callbacks it only keeps the repeats away
  /// from others.
  ///
  /// [onHold] runs [after] the press and then [every] so often until it
  /// returns false. Once it returned true, [onEnd] runs when the hold is over
  /// for whatever reason. [onShort] runs on a release before [onHold].
  /// [lostAfter] replaces [limit].
  void claim({
    void Function()? onShort,
    bool Function()? onHold,
    void Function()? onEnd,
    Duration after = threshold,
    Duration? every,
    Duration lostAfter = limit,
  }) {
    cancel();
    // Released again before its press was handled.
    if (_key == null) return;
    _claimed = true;
    _onShort = onShort;
    if (onHold == null) return;
    _onHold = onHold;
    _onEnd = onEnd;
    _every = every;
    _timer = Timer(after, _hold);
    _expect(lostAfter);
  }

  void _hold() {
    final onHold = _onHold!;
    final goesOn = onHold();
    // It may have ended or replaced this hold itself.
    if (!identical(onHold, _onHold)) return;
    if (!goesOn) return cancel();
    _held = true;
    final every = _every;
    // Timed from here, so that a late step is not followed by a burst.
    _timer = every == null ? null : Timer(every, _hold);
  }

  void _expect(Duration within) {
    _lost?.cancel();
    _lost = Timer(within, () {
      _unreleased.add(_key!);
      cancel();
    });
  }

  /// Ends the hold without an `onShort`: something else took over. The key
  /// may still be down.
  void cancel() {
    _timer?.cancel();
    _lost?.cancel();
    _timer = _lost = null;
    final end = _held ? _onEnd : null;
    _held = false;
    _onShort = _onEnd = null;
    _onHold = null;
    _every = null;
    end?.call();
  }

  /// Whether a repeat at [now] may act where the repeats themselves drive
  /// something: at most once per [interval].
  bool repeatDue(DateTime now) {
    final last = _repeatedAt;
    if (last != null && now.difference(last).abs() < interval) return false;
    _repeatedAt = now;
    return true;
  }
}
