import 'package:flutter/foundation.dart';

enum SeekPhase {
  /// No submitted target is open: the shown position is the confirmed one.
  idle,

  /// The target is queued, or its command has not completed.
  submitting,

  /// The player took the command but has not reported the target. A paused
  /// player may stay here until playback resumes, without a timeout.
  confirming,

  /// The command failed; playback goes on where it was.
  failed,

  /// The target was not reported in time. It may still be reached.
  timedOut,
}

/// The latest submitted seek target. Previews are not part of it, and a
/// confirmed target is a reported position, not proof of a visible frame:
/// combine it with `PlayerSnapshot.isBuffering`.
@immutable
class SeekStatus {
  const SeekStatus(this.phase, this.target);
  const SeekStatus.idle() : phase = SeekPhase.idle, target = null;

  final SeekPhase phase;

  /// Null only while [SeekPhase.idle].
  final Duration? target;

  bool get waiting =>
      phase == SeekPhase.submitting || phase == SeekPhase.confirming;

  /// The target was given up but is kept for `retrySeek`.
  bool get canRetry => phase == SeekPhase.failed || phase == SeekPhase.timedOut;

  @override
  bool operator ==(Object other) =>
      other is SeekStatus && other.phase == phase && other.target == target;

  @override
  int get hashCode => Object.hash(phase, target);

  @override
  String toString() => '${phase.name} ${target?.inMilliseconds}ms';
}
