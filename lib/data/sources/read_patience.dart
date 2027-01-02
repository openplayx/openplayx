import 'package:flutter/foundation.dart' show visibleForTesting;

/// How long a read of a video waits for a source that does not answer.
enum ReadPatience {
  /// Nothing of the video has reached the player: a source that is away is
  /// reported soon.
  opening,

  /// The viewer is in the middle of the video. libVLC takes the end of a
  /// stream that breaks off for the end of the video, so the read goes on
  /// until the source is back.
  playing,

  /// Nobody wants the bytes any more, such as after a jump.
  gone,
}

/// A reader that asks its source again after a failure.
abstract interface class PatientReads {
  set patience(ReadPatience value);
}

/// When a read that failed for the moment is tried again. Progress starts the
/// pauses over.
class RetrySchedule {
  @visibleForTesting
  static List<Duration> delays = const [
    Duration(milliseconds: 200),
    Duration(milliseconds: 800),
    Duration(seconds: 2),
  ];

  /// The longest pause while a connection cannot be made in the middle of a
  /// video. The player often sits in such a read and only follows a jump once it
  /// returns, so the viewer waits for this pause after the source is back.
  @visibleForTesting
  static Duration reconnectPause = const Duration(milliseconds: 500);

  /// Long enough for a router to start again.
  @visibleForTesting
  static Duration longestOutage = const Duration(minutes: 2);

  ReadPatience patience = ReadPatience.opening;
  int _failures = 0, _answers = 0;
  Stopwatch? _away;

  void reset() {
    _failures = _answers = 0;
    _away = null;
  }

  /// The pause before the next attempt; null when there is none. With [away]
  /// the source could not be reached. Otherwise it gave a useless answer, which
  /// more time rarely changes. Without an [answer] of anybody, such as a gateway
  /// in front of it, asking again costs nothing and is done soon.
  Duration? next({required bool away, bool answer = false}) {
    final clock = _away ??= Stopwatch()..start();
    final more = switch (patience) {
      ReadPatience.gone => false,
      ReadPatience.opening => _failures < delays.length,
      ReadPatience.playing =>
        away ? clock.elapsed < longestOutage : _answers < delays.length,
    };
    if (!more) return null;
    if (!away) _answers++;
    final delay =
        delays[_failures < delays.length ? _failures : delays.length - 1];
    _failures++;
    if (away &&
        !answer &&
        patience == ReadPatience.playing &&
        delay > reconnectPause) {
      return reconnectPause;
    }
    return delay;
  }
}
