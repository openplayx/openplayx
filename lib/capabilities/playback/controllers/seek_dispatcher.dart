import 'dart:async';

import 'package:openplayx_playback/playback.dart';

import '../models/seek_status.dart';

/// Positions this close to a target count as having reached it.
const _reached = Duration(seconds: 1);

/// Jitter allowed when a report continues a known position.
const _slack = Duration(milliseconds: 1500);

/// How long playback may keep reporting an outdated position before it is
/// taken as real after all.
const _hold = Duration(seconds: 2);

/// Outdated positions remembered at once.
const _maxOutdated = 16;

/// One submitted target; [done] completes with its command, or when a newer
/// target or other media replaces it. It never fails.
class _Seek {
  _Seek(this.target);
  final Duration target;
  final _done = Completer<void>();
  Future<void> get done => _done.future;
  void finish() {
    if (!_done.isCompleted) _done.complete();
  }
}

/// A position that reports may still belong to although it was left behind.
class _Outdated {
  _Outdated(this.position, {this.at, this.origin = false});
  Duration position;

  /// When playback was last seen here; null for a target never reported.
  DateTime? at;

  /// Where a seek started, rather than a replaced target.
  final bool origin;

  /// The target was submitted for earlier media.
  bool foreign = false;
  DateTime? until;

  bool matches(Duration report, DateTime now, double speed) =>
      _continues(position, at, report, now, speed);

  void move(Duration report, DateTime now) {
    position = report;
    at = now;
  }
}

/// Whether [report] can follow [position], last seen [at], by playing on.
bool _continues(
  Duration position,
  DateTime? at,
  Duration report,
  DateTime now,
  double speed,
) {
  final played = at == null ? Duration.zero : now.difference(at) * speed;
  return report > position - _slack && report < position + played + _slack;
}

/// Submits seeks one at a time and tells confirmed positions from outdated
/// ones.
///
/// At most one command runs; of the targets requested meanwhile only the
/// latest is kept. The slot is held until the command completes, not until
/// the position is reported: libmpv and libVLC complete it once the seek is
/// queued and let a newer absolute seek replace it, while video_player on
/// Tizen completes it with the native seek and loses the completion of an
/// overlapped one. Reports carry no request id on any engine, so they are
/// matched by position and time.
class SeekDispatcher {
  SeekDispatcher({
    required this.backend,
    required this.now,
    required this.timeout,
    required this.onChanged,
    required this.onFailed,
    required this.resumeAt,
    required this.restart,
  });

  final PlayerBackend backend;
  final DateTime Function() now;

  /// Longest wait for a command, and again for its position.
  final Duration timeout;
  final void Function() onChanged;

  /// The latest target failed, or timed out when [error] is null.
  final void Function(Object? error, StackTrace? stack) onFailed;

  /// Sets where the media continues once it plays again.
  final void Function(Duration target) resumeAt;

  /// Plays ended media again.
  final Future<void> Function() restart;

  SeekStatus _status = const SeekStatus.idle();
  SeekStatus get status => _status;

  /// When [status] became failed or timed out.
  DateTime? failedAt;

  /// The command running now, and the target to submit after it.
  _Seek? _running, _queued;

  /// The latest submitted target until it is reported or replaced.
  Duration? _sent;

  /// Ended media was asked to play; `resumeAt` applies the target.
  bool _restarting = false, _restarted = false;

  /// Old playback position while a target is open.
  _Outdated? _origin;
  final _outdated = <_Outdated>[];
  Duration? _confirmed;
  DateTime? _confirmedAt, _heldSince;
  Timer? _timer;
  Completer<bool>? _landing;

  /// Changes with the media, so late commands of earlier media are ignored.
  int _generation = 0;

  /// Position last reported by the current media, without outdated reports.
  Duration get confirmed => _confirmed ?? backend.value.position;

  /// The open target, else [confirmed].
  Duration get position => _status.waiting ? _status.target! : confirmed;

  /// Whether the last report was withheld as outdated.
  bool get holding => _heldSince != null;

  /// Submits [target], or keeps it as the latest one while a command runs.
  Future<void> request(Duration target) {
    final sent = _sent;
    if (sent != null) _leave(_Outdated(sent));
    _sent = null;
    _heldSince = null;
    _landing ??= Completer<bool>();
    _queued?.finish();
    final seek = _queued = _Seek(target);
    _setStatus(SeekStatus(SeekPhase.submitting, target));
    _pump();
    return seek.done;
  }

  /// Seeks to a resume position; completes once it is reported (true) or
  /// given up.
  Future<bool> resume(Duration target) {
    _restarting = false;
    unawaited(request(target));
    return _landing?.future ?? Future.value(true);
  }

  void _pump() {
    final seek = _queued;
    if (_running != null || seek == null) return;
    _queued = null;
    if (_restarting || backend.value.status == PlaybackStatus.ended) {
      // VLC ignores seeks after the end: restart, then continue from the
      // target once the media plays again (same path as resuming history).
      resumeAt(seek.target);
      final first = !_restarting;
      _restarting = true;
      if (first) _restarted = false;
      _arm();
      if (first) {
        unawaited(restart().whenComplete(seek.finish));
      } else {
        seek.finish();
      }
      return;
    }
    _origin ??= _Outdated(confirmed, at: now(), origin: true);
    _sent = seek.target;
    _running = seek;
    _arm();
    unawaited(_run(seek));
  }

  Future<void> _run(_Seek seek) async {
    final generation = _generation;
    Object? error;
    StackTrace? stack;
    try {
      await backend.seek(seek.target);
    } catch (e, s) {
      error = e;
      stack = s;
    }
    seek.finish();
    // Other media, or given up after the timeout.
    if (generation != _generation || !identical(_running, seek)) return;
    _running = null;
    final open = _status.waiting && _queued == null;
    if (error == null) {
      if (open) {
        _setStatus(SeekStatus(SeekPhase.confirming, seek.target));
        // Reports while the command ran could not tell a target next to the
        // old position from playback that just went on.
        final position = backend.value.position;
        if (_near(position, seek.target)) _settle(position);
      }
      _arm();
    } else if (open) {
      _giveUp(SeekPhase.failed, error, stack);
    }
    _pump();
  }

  /// (Re)starts the timeout. A paused player reports no new time, so only a
  /// running command is timed then.
  void _arm() {
    _timer?.cancel();
    _timer = null;
    final open = _status.waiting;
    if (_running != null ||
        open &&
            (_restarting || backend.value.status != PlaybackStatus.paused)) {
      _timer = Timer(timeout, _onTimeout);
    }
  }

  void _onTimeout() {
    _timer = null;
    // The command cannot be cancelled; it only stops blocking later ones.
    _running?.finish();
    _running = null;
    if (_queued != null) {
      _pump();
    } else if (_status.waiting) {
      _giveUp(SeekPhase.timedOut, null, null);
    }
  }

  void _giveUp(SeekPhase phase, Object? error, StackTrace? stack) {
    _timer?.cancel();
    _timer = null;
    _origin = null;
    // A target that timed out may still be reached.
    if (phase == SeekPhase.failed) _sent = null;
    failedAt = now();
    _setStatus(SeekStatus(phase, _status.target));
    onFailed(error, stack);
    _land(false);
  }

  void _settle(Duration position) {
    final origin = _origin;
    if (origin != null) _leave(origin);
    _origin = null;
    _sent = null;
    _confirm(position);
    _setStatus(const SeekStatus.idle());
    _arm();
    _land(true);
  }

  void _confirm(Duration position) {
    _confirmed = position;
    _confirmedAt = now();
    _heldSince = null;
  }

  void _land(bool reached) {
    final landing = _landing;
    _landing = null;
    landing?.complete(reached);
  }

  void _leave(_Outdated position) {
    position.until = now().add(timeout);
    _outdated.add(position);
    if (_outdated.length > _maxOutdated) _outdated.removeAt(0);
  }

  void _setStatus(SeekStatus status) {
    if (status == _status) return;
    _status = status;
    onChanged();
  }

  static bool _near(Duration a, Duration b) => (a - b).abs() < _reached;

  /// Follows a playback change.
  void observe(PlayerSnapshot snapshot) {
    switch (snapshot.status) {
      case PlaybackStatus.error:
        // The media failed, not the seek: its own handling takes over.
        clear();
        return;
      case PlaybackStatus.idle || PlaybackStatus.opening:
        if (_restarting) _restarted = true;
        if (!_status.waiting) _confirmed = null;
        return;
      case PlaybackStatus.playing ||
          PlaybackStatus.paused ||
          PlaybackStatus.ended:
        break;
    }
    _outdated.removeWhere((o) => !o.until!.isAfter(now()));
    if (_status.waiting) {
      _observeOpen(snapshot);
    } else {
      _observeSettled(snapshot);
    }
  }

  void _observeOpen(PlayerSnapshot snapshot) {
    final position = snapshot.position;
    final time = now();
    final ended = snapshot.status == PlaybackStatus.ended;
    if (_restarting) {
      if (!ended) {
        _restarted = true;
      } else if (_restarted) {
        // It ended again before it could seek.
        _restarting = false;
      }
      _confirm(position);
      return;
    }
    final paused = snapshot.status == PlaybackStatus.paused;
    if (_timer == null || paused && _running == null) _arm();

    final target = _status.target!;
    final origin = _origin;
    final playedOn =
        origin != null && origin.matches(position, time, snapshot.speed);
    if (_sent != null &&
        (_near(position, target) && !(playedOn && _running != null) ||
            ended && _near(target, snapshot.duration))) {
      _settle(position);
      return;
    }
    if (playedOn) {
      origin.move(position, time);
      _confirm(position);
      return;
    }
    final outdated = _match(position, time, snapshot.speed);
    if (outdated != null) {
      outdated.move(position, time);
      // An earlier target that was reached on the way.
      if (!outdated.foreign) _confirm(position);
      return;
    }
    // Moved somewhere else: an inexact seek or another seek path. While a
    // command runs the report may still come from before it.
    if (_running == null) _settle(position);
  }

  void _observeSettled(PlayerSnapshot snapshot) {
    final position = snapshot.position;
    final time = now();
    if (_status.canRetry && _near(position, _status.target!)) {
      // Reached late, or by playing on.
      _sent = null;
      _confirm(position);
      _setStatus(const SeekStatus.idle());
      return;
    }
    final confirmed = _confirmed;
    if (confirmed == null ||
        !_continues(confirmed, _confirmedAt, position, time, snapshot.speed)) {
      final outdated = _match(position, time, snapshot.speed);
      if (outdated != null) {
        outdated.move(position, time);
        final since = _heldSince ??= time;
        if (snapshot.status == PlaybackStatus.paused ||
            time.difference(since) <= _hold) {
          _confirmed ??= Duration.zero;
          return;
        }
        // Playback really goes on here.
        _outdated.clear();
      }
    }
    _confirm(position);
  }

  _Outdated? _match(Duration position, DateTime time, double speed) {
    for (final outdated in _outdated) {
      if (outdated.matches(position, time, speed)) return outdated;
    }
    return null;
  }

  /// Forgets every target of the current media. A command that is running
  /// cannot be cancelled: its result is ignored, and for a while its target
  /// is not taken as a position of the next media.
  void clear() {
    _generation++;
    final sent = _sent;
    if (sent != null) _leave(_Outdated(sent));
    _outdated.removeWhere((o) => o.origin);
    for (final outdated in _outdated) {
      outdated.foreign = true;
    }
    _timer?.cancel();
    _timer = null;
    _running?.finish();
    _queued?.finish();
    _running = _queued = null;
    _sent = null;
    _origin = null;
    _restarting = false;
    _confirmed = null;
    _confirmedAt = _heldSince = failedAt = null;
    _setStatus(const SeekStatus.idle());
    _land(false);
  }
}
