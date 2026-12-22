import 'package:flutter/foundation.dart';

/// What the user (or a rule such as the A-B loop) asked the player to do.
enum PlaybackIntentKind {
  /// A seek target is shown but not submitted.
  seekPreview,

  /// The previewed target was dropped without a seek.
  seekCancel,

  /// A target was submitted to the player.
  seek,

  /// The start of a chapter was chosen; its [seek] follows.
  chapterJump,

  /// Another episode was asked for. Never the result of a seek.
  previousEpisode,
  nextEpisode,
  selectEpisode,
  playToggle,
  speed,
  boostStart,
  boostEnd,
  volume,
}

/// One interaction reported to a [PlaybackIntentObserver]. It holds only a
/// kind, a counter and a time, so a log of it can never contain a URL, file
/// name or token; keep it that way.
@immutable
class PlaybackIntent {
  const PlaybackIntent(this.kind, {required this.session, this.target});
  final PlaybackIntentKind kind;

  /// Changes whenever media is opened or stopped.
  final int session;

  /// Absolute position, for the seek kinds.
  final Duration? target;
}

typedef PlaybackIntentObserver = void Function(PlaybackIntent intent);
