import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:openplayx_playback/playback.dart';

import '../../../capabilities/playback/models/seek_status.dart';

/// What a message of the player is about.
enum OsdKind {
  message,
  error,
  volume,
  brightness,
  speed,

  /// Held speed; shown while it lasts.
  boost,

  /// A position that is only previewed, nothing was submitted.
  preview,

  /// A submitted seek; see [SeekOsd].
  seek,
}

/// How far a submitted seek got, as far as the user can tell.
enum OsdSeekPhase {
  waiting,

  /// Accepted while paused: the player reports it once it plays again.
  paused,

  /// The position was reported but the player still loads.
  buffering,
  confirmed,

  /// There was nothing left to jump in this direction.
  boundary,
  failed,
  timedOut;

  bool get isWaiting => this == waiting || this == buffering;
  bool get isFailure => this == failed || this == timedOut;
}

/// The message shown over the video. There is never more than one.
@immutable
sealed class PlayerOsdState {
  const PlayerOsdState(this.kind);
  final OsdKind kind;
}

class TextOsd extends PlayerOsdState {
  const TextOsd(
    super.kind,
    this.text, {
    this.icon,
    this.detail,
    this.level,
    this.touch = false,
  });
  final String text;
  final IconData? icon;
  final String? detail;

  /// 0–1, drawn as a bar.
  final double? level;

  /// The message follows a touch gesture.
  final bool touch;
}

class SeekOsd extends PlayerOsdState {
  const SeekOsd(
    this.target,
    this.phase, {
    this.moved,
    this.forward = true,
    this.touch = false,
    this.label,
  }) : super(OsdKind.seek);

  final Duration target;
  final OsdSeekPhase phase;

  /// What the current burst of short jumps really moved, after clamping.
  /// Null for an absolute seek.
  final Duration? moved;

  /// Direction of the burst.
  final bool forward;

  /// The burst comes from a touch gesture.
  final bool touch;

  /// Names what begins at the target, such as a chapter.
  final String? label;

  SeekOsd _at(OsdSeekPhase phase) => SeekOsd(
    target,
    phase,
    moved: moved,
    forward: forward,
    touch: touch,
    label: label,
  );
}

/// Owns the only message of a player and its timers.
///
/// Messages ([show]) go away by themselves. A submitted seek ([jump],
/// [seek]) stays below them and follows the shared seek status ([follow])
/// until it is confirmed, given up or cleared. Nothing here seeks.
class PlayerOsdController extends ChangeNotifier {
  static const messageHold = Duration(milliseconds: 900);
  static const errorHold = Duration(milliseconds: 2500);

  /// Failed seeks stay long enough to reach their button with a remote.
  static const failureHold = Duration(seconds: 10);

  /// Longest wait for a player that reports buffering after it arrived.
  static const _bufferingHold = Duration(seconds: 3);

  /// Input that pauses this long is over: [settled].
  static const _settle = Duration(milliseconds: 500);

  /// Progress after the reported target that proves playback goes on.
  static const _progress = Duration(milliseconds: 200);

  TextOsd? _message;
  SeekOsd? _seek;
  bool _seekHidden = false;
  Duration? _landedAt;
  SeekStatus _last = const SeekStatus.idle();
  Timer? _messageTimer, _seekTimer, _settleTimer;

  /// The message to show, null when there is none.
  PlayerOsdState? get current => _message ?? (_seekHidden ? null : _seek);

  /// Whether input stopped for a moment. Screen readers and the longer
  /// waiting text follow this, so a burst is not read out step by step.
  bool get settled => _settled;
  bool _settled = false;

  /// Changes with [clear]: results of commands started before are dropped.
  int get generation => _generation;
  int _generation = 0;

  /// Keeps a failed seek for as long as its button is focused.
  bool _held = false;
  set held(bool value) {
    if (_held == value) return;
    _held = value;
    if (_seek?.phase.isFailure ?? false) _holdSeek(failureHold);
  }

  /// Shows [message] in place of the current one. A null [hold] keeps it
  /// until the next call of [show], [release] or [clear].
  void show(TextOsd message, {Duration? hold = messageHold}) {
    _message = message;
    _messageTimer?.cancel();
    _messageTimer = null;
    if (hold != null) release(hold);
    _input();
    notifyListeners();
  }

  /// Lets the current message go after [hold].
  void release(Duration hold) {
    if (_message == null) return;
    _messageTimer?.cancel();
    _messageTimer = Timer(hold, () {
      _message = null;
      notifyListeners();
    });
  }

  /// A short jump to [target] that moves playback by [moved]; call it before
  /// the seek is submitted. Jumps in one
  /// direction add up while their message is shown; the other direction, a
  /// failure or another kind of seek starts again from zero.
  void jump({
    required Duration moved,
    required Duration target,
    required bool forward,
    bool touch = false,
  }) {
    final last = _seek;
    final before = last?.moved;
    final adds =
        last != null &&
        before != null &&
        !_seekHidden &&
        last.forward == forward &&
        !last.phase.isFailure;
    final phase = moved != Duration.zero
        ? OsdSeekPhase.waiting
        : adds
        ? last.phase
        : OsdSeekPhase.boundary;
    _start(
      SeekOsd(
        target,
        phase,
        moved: adds ? before + moved : moved,
        forward: forward,
        touch: touch,
      ),
    );
    if (phase != OsdSeekPhase.waiting) _holdSeek(messageHold);
    notifyListeners();
  }

  /// An absolute seek to [target] is about to be submitted.
  void seek(Duration target, {String? label}) {
    _start(SeekOsd(target, OsdSeekPhase.waiting, label: label));
    notifyListeners();
  }

  void _start(SeekOsd seek) {
    _message = null;
    _messageTimer?.cancel();
    _messageTimer = null;
    _seekTimer?.cancel();
    _seekTimer = null;
    _seek = seek;
    _seekHidden = false;
    _landedAt = null;
    _input();
  }

  void _input() {
    _settled = false;
    _settleTimer?.cancel();
    _settleTimer = Timer(_settle, () {
      _settled = true;
      if (current != null) notifyListeners();
    });
  }

  /// Follows the seek status. Call it after every playback change.
  void follow(SeekStatus status, PlayerSnapshot playback, Duration confirmed) {
    final changed = status != _last;
    _last = status;
    if (playback.status == PlaybackStatus.error) {
      // The media failed; its own message takes over.
      if (_seek != null || _message != null) clear();
      return;
    }
    final seek = _seek;
    if (status.canRetry) {
      if (!changed) return;
      // Also for seeks nobody announced, such as resuming a title.
      _setSeek(
        SeekOsd(
          status.target!,
          status.phase == SeekPhase.failed
              ? OsdSeekPhase.failed
              : OsdSeekPhase.timedOut,
        ),
        hold: failureHold,
      );
      _settleTimer?.cancel();
      _settled = true;
    } else if (seek == null) {
      return;
    } else if (status.waiting) {
      final paused =
          status.phase == SeekPhase.confirming &&
          playback.status == PlaybackStatus.paused;
      final phase = paused ? OsdSeekPhase.paused : OsdSeekPhase.waiting;
      final sameTarget = seek.target == status.target;
      // A jump that moves nothing has nothing to wait for either.
      if (sameTarget &&
          (seek.phase == phase || seek.phase == OsdSeekPhase.boundary)) {
        return;
      }
      _landedAt = null;
      _setSeek(
        sameTarget ? seek._at(phase) : SeekOsd(status.target!, phase),
        hold: paused ? messageHold : null,
      );
    } else {
      switch (seek.phase) {
        case OsdSeekPhase.confirmed || OsdSeekPhase.boundary:
          return;
        case OsdSeekPhase.failed || OsdSeekPhase.timedOut:
          // Reached late, or forgotten with its media.
          _dropSeek();
        case OsdSeekPhase.waiting ||
            OsdSeekPhase.paused ||
            OsdSeekPhase.buffering:
          if (_seekHidden ||
              playback.status == PlaybackStatus.idle ||
              playback.status == PlaybackStatus.opening) {
            _dropSeek();
            break;
          }
          final landed = _landedAt ??= confirmed;
          if (playback.isBuffering && confirmed - landed < _progress) {
            if (seek.phase == OsdSeekPhase.buffering) return;
            _setSeek(seek._at(OsdSeekPhase.buffering), hold: _bufferingHold);
          } else {
            _setSeek(seek._at(OsdSeekPhase.confirmed), hold: messageHold);
          }
      }
    }
    notifyListeners();
  }

  void _setSeek(SeekOsd seek, {required Duration? hold}) {
    _seek = seek;
    _seekHidden = false;
    _holdSeek(hold);
  }

  void _dropSeek() {
    _seek = null;
    _seekTimer?.cancel();
    _seekTimer = null;
  }

  void _holdSeek(Duration? hold) {
    _seekTimer?.cancel();
    _seekTimer = null;
    if (hold == null || _held && _seek!.phase.isFailure) return;
    _seekTimer = Timer(hold, () {
      if (_seek?.phase == OsdSeekPhase.paused) {
        // Shown again if playback goes on before the target is reached.
        _seekHidden = true;
      } else {
        _seek = null;
      }
      notifyListeners();
    });
  }

  /// Drops every message and timer: other media, stop, exit or lock.
  void clear() {
    _generation++;
    final shown = current != null;
    _cancelTimers();
    _message = null;
    _seek = null;
    _seekHidden = false;
    _landedAt = null;
    if (shown) notifyListeners();
  }

  void _cancelTimers() {
    _messageTimer?.cancel();
    _seekTimer?.cancel();
    _settleTimer?.cancel();
    _messageTimer = _seekTimer = _settleTimer = null;
  }

  @override
  void dispose() {
    _cancelTimers();
    super.dispose();
  }
}
