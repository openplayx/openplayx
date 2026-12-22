import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../state/player_action.dart';

bool get isApplePlatform =>
    defaultTargetPlatform == TargetPlatform.macOS ||
    defaultTargetPlatform == TargetPlatform.iOS;

/// One key of a player command. A modifier is held (true), up (false) or
/// does not matter (null).
@immutable
class PlayerKeyBinding {
  const PlayerKeyBinding(
    this.action,
    this.key, {
    this.shift = false,
    this.alt = false,
    this.primary = false,
  });
  final PlayerAction action;
  final LogicalKeyboardKey key;
  final bool? shift, alt;

  /// Control (Windows/Linux) or Command (Apple).
  final bool? primary;

  bool matches(
    LogicalKeyboardKey key, {
    required bool shift,
    required bool alt,
    required bool primary,
  }) =>
      key == this.key &&
      (this.shift ?? shift) == shift &&
      (this.alt ?? alt) == alt &&
      (this.primary ?? primary) == primary;

  /// The held modifiers, e.g. "⌘⌥" or "Ctrl+Alt+".
  String modifiers({required bool apple}) => [
    if (primary == true) apple ? '⌘' : 'Ctrl+',
    if (alt == true) apple ? '⌥' : 'Alt+',
    if (shift == true) apple ? '⇧' : 'Shift+',
  ].join();
}

/// Every player shortcut. Menus and the shortcut help show the first key of
/// an action, so the usual one comes first.
const playerKeyBindings = <PlayerKeyBinding>[
  PlayerKeyBinding(PlayerAction.togglePlay, LogicalKeyboardKey.space),
  PlayerKeyBinding(PlayerAction.stop, LogicalKeyboardKey.keyS),
  PlayerKeyBinding(PlayerAction.toggleFullscreen, LogicalKeyboardKey.keyF),
  PlayerKeyBinding(PlayerAction.jumpBackShort, LogicalKeyboardKey.arrowLeft),
  PlayerKeyBinding(
    PlayerAction.jumpForwardShort,
    LogicalKeyboardKey.arrowRight,
  ),
  PlayerKeyBinding(
    PlayerAction.jumpBackShort,
    LogicalKeyboardKey.arrowLeft,
    alt: true,
  ),
  PlayerKeyBinding(
    PlayerAction.jumpForwardShort,
    LogicalKeyboardKey.arrowRight,
    alt: true,
  ),
  PlayerKeyBinding(
    PlayerAction.jumpBackExtraShort,
    LogicalKeyboardKey.arrowLeft,
    shift: true,
  ),
  PlayerKeyBinding(
    PlayerAction.jumpForwardExtraShort,
    LogicalKeyboardKey.arrowRight,
    shift: true,
  ),
  PlayerKeyBinding(
    PlayerAction.jumpBackMedium,
    LogicalKeyboardKey.arrowLeft,
    primary: true,
  ),
  PlayerKeyBinding(
    PlayerAction.jumpForwardMedium,
    LogicalKeyboardKey.arrowRight,
    primary: true,
  ),
  PlayerKeyBinding(
    PlayerAction.jumpBackLong,
    LogicalKeyboardKey.arrowLeft,
    primary: true,
    alt: true,
  ),
  PlayerKeyBinding(
    PlayerAction.jumpForwardLong,
    LogicalKeyboardKey.arrowRight,
    primary: true,
    alt: true,
  ),
  PlayerKeyBinding(
    PlayerAction.volumeUp,
    LogicalKeyboardKey.arrowUp,
    primary: null,
  ),
  PlayerKeyBinding(
    PlayerAction.volumeDown,
    LogicalKeyboardKey.arrowDown,
    primary: null,
  ),
  PlayerKeyBinding(PlayerAction.faster, LogicalKeyboardKey.add, shift: null),
  PlayerKeyBinding(
    PlayerAction.faster,
    LogicalKeyboardKey.numpadAdd,
    shift: null,
  ),
  // "+" shares the key with "=" on most layouts.
  PlayerKeyBinding(PlayerAction.faster, LogicalKeyboardKey.equal, shift: true),
  PlayerKeyBinding(PlayerAction.normalSpeed, LogicalKeyboardKey.equal),
  PlayerKeyBinding(PlayerAction.slower, LogicalKeyboardKey.minus),
  PlayerKeyBinding(PlayerAction.slower, LogicalKeyboardKey.numpadSubtract),
  PlayerKeyBinding(PlayerAction.fasterFine, LogicalKeyboardKey.bracketRight),
  PlayerKeyBinding(PlayerAction.slowerFine, LogicalKeyboardKey.bracketLeft),
  PlayerKeyBinding(
    PlayerAction.shortcutHelp,
    LogicalKeyboardKey.question,
    shift: null,
    alt: null,
    primary: null,
  ),
  PlayerKeyBinding(
    PlayerAction.shortcutHelp,
    LogicalKeyboardKey.slash,
    shift: true,
    alt: null,
    primary: null,
  ),
  PlayerKeyBinding(
    PlayerAction.jumpToTime,
    LogicalKeyboardKey.keyT,
    primary: true,
  ),
  PlayerKeyBinding(
    PlayerAction.openFile,
    LogicalKeyboardKey.keyO,
    primary: true,
  ),
  PlayerKeyBinding(PlayerAction.preciseSeek, LogicalKeyboardKey.keyD),
  PlayerKeyBinding(PlayerAction.nextEpisode, LogicalKeyboardKey.keyN),
  PlayerKeyBinding(PlayerAction.previousEpisode, LogicalKeyboardKey.keyP),
  PlayerKeyBinding(
    PlayerAction.nextChapter,
    LogicalKeyboardKey.keyN,
    shift: true,
  ),
  PlayerKeyBinding(
    PlayerAction.previousChapter,
    LogicalKeyboardKey.keyP,
    shift: true,
  ),
  PlayerKeyBinding(PlayerAction.showPosition, LogicalKeyboardKey.keyT),
  PlayerKeyBinding(PlayerAction.mute, LogicalKeyboardKey.keyM),
  PlayerKeyBinding(PlayerAction.nextAudioTrack, LogicalKeyboardKey.keyB),
  PlayerKeyBinding(PlayerAction.nextSubtitle, LogicalKeyboardKey.keyV),
  PlayerKeyBinding(
    PlayerAction.previousSubtitle,
    LogicalKeyboardKey.keyV,
    alt: true,
  ),
  PlayerKeyBinding(
    PlayerAction.toggleSubtitles,
    LogicalKeyboardKey.keyV,
    shift: true,
  ),
  PlayerKeyBinding(PlayerAction.subtitleDelayUp, LogicalKeyboardKey.keyH),
  PlayerKeyBinding(PlayerAction.subtitleDelayDown, LogicalKeyboardKey.keyG),
  PlayerKeyBinding(PlayerAction.audioDelayUp, LogicalKeyboardKey.keyK),
  PlayerKeyBinding(PlayerAction.audioDelayDown, LogicalKeyboardKey.keyJ),
  PlayerKeyBinding(PlayerAction.cycleAspectRatio, LogicalKeyboardKey.keyA),
  PlayerKeyBinding(PlayerAction.cycleZoom, LogicalKeyboardKey.keyZ),
  PlayerKeyBinding(
    PlayerAction.cycleZoomReverse,
    LogicalKeyboardKey.keyZ,
    shift: true,
  ),
  PlayerKeyBinding(PlayerAction.cycleFitMode, LogicalKeyboardKey.keyO),
  PlayerKeyBinding(PlayerAction.toggleControls, LogicalKeyboardKey.keyI),
  PlayerKeyBinding(PlayerAction.snapshot, LogicalKeyboardKey.keyS, shift: true),
  PlayerKeyBinding(PlayerAction.cycleRepeat, LogicalKeyboardKey.keyL),
  // TV remote and media keys (D-pad arrows are the arrow keys above).
  PlayerKeyBinding(PlayerAction.togglePlay, LogicalKeyboardKey.select),
  PlayerKeyBinding(PlayerAction.togglePlay, LogicalKeyboardKey.mediaPlayPause),
  PlayerKeyBinding(PlayerAction.stop, LogicalKeyboardKey.mediaStop),
  PlayerKeyBinding(PlayerAction.nextEpisode, LogicalKeyboardKey.mediaTrackNext),
  PlayerKeyBinding(
    PlayerAction.previousEpisode,
    LogicalKeyboardKey.mediaTrackPrevious,
  ),
  PlayerKeyBinding(
    PlayerAction.jumpForwardMedium,
    LogicalKeyboardKey.mediaFastForward,
  ),
  PlayerKeyBinding(PlayerAction.jumpBackMedium, LogicalKeyboardKey.mediaRewind),
  PlayerKeyBinding(
    PlayerAction.nextSubtitle,
    LogicalKeyboardKey.closedCaptionToggle,
  ),
  PlayerKeyBinding(
    PlayerAction.nextAudioTrack,
    LogicalKeyboardKey.mediaAudioTrack,
  ),
  PlayerKeyBinding(PlayerAction.showPosition, LogicalKeyboardKey.info),
  PlayerKeyBinding(PlayerAction.toggleControls, LogicalKeyboardKey.contextMenu),
];

/// Maps one key press to a player command, or null when the key is not a
/// player shortcut. [primary] is Control (Windows/Linux) or Command (Apple);
/// the other of the two is never part of a player shortcut.
///
/// [character] is what the key types. The question mark has its own place on
/// every layout (Shift with "/", "ß", ","…), so it also opens the help by it.
PlayerAction? resolvePlayerKey(
  LogicalKeyboardKey key, {
  required bool shift,
  required bool alt,
  required bool primary,
  required bool otherModifier,
  String? character,
}) {
  if (otherModifier) return null;
  for (final binding in playerKeyBindings) {
    if (binding.matches(key, shift: shift, alt: alt, primary: primary)) {
      return binding.action;
    }
  }
  return character == '?' || character == '？'
      ? PlayerAction.shortcutHelp
      : null;
}

/// One press of an arrow in a precise preview.
const preciseStep = Duration(seconds: 1);

/// What the focused timeline does with a key of its own. The jump keys of
/// [playerKeyBindings] move its preview by their usual lengths, except that the
/// plain arrows move a precise one by [preciseStep].
enum TimelineCommand { start, end, commit }

final timelineKeys = <LogicalKeyboardKey, TimelineCommand>{
  LogicalKeyboardKey.home: TimelineCommand.start,
  LogicalKeyboardKey.end: TimelineCommand.end,
  LogicalKeyboardKey.enter: TimelineCommand.commit,
  LogicalKeyboardKey.numpadEnter: TimelineCommand.commit,
};

/// Name of a key on its cap, e.g. "→", "S" or "Home".
String playerKeyName(LogicalKeyboardKey key) => switch (key) {
  LogicalKeyboardKey.arrowLeft => '←',
  LogicalKeyboardKey.arrowRight => '→',
  LogicalKeyboardKey.arrowUp => '↑',
  LogicalKeyboardKey.arrowDown => '↓',
  LogicalKeyboardKey.space => 'Space',
  LogicalKeyboardKey.escape => 'Esc',
  LogicalKeyboardKey.minus => '−',
  _ => key.keyLabel,
};

PlayerKeyBinding? _shownBinding(PlayerAction action) =>
    playerKeyBindings.where((binding) => binding.action == action).firstOrNull;

/// Display label of an action's default shortcut, e.g. "⇧S" or "Ctrl+T".
String? playerShortcutLabel(PlayerAction action, {bool? apple}) =>
    playerShortcutsLabel([action], apple: apple);

/// Label of actions shown together; modifiers they share are named once, as
/// in "Ctrl+← / →".
String? playerShortcutsLabel(List<PlayerAction> actions, {bool? apple}) {
  final mac = apple ?? isApplePlatform;
  final parts = <String>[];
  String? last;
  for (final action in actions) {
    final binding = _shownBinding(action);
    if (binding == null) continue;
    final modifiers = binding.modifiers(apple: mac);
    parts.add(
      '${modifiers == last ? '' : modifiers}${playerKeyName(binding.key)}',
    );
    last = modifiers;
  }
  return parts.isEmpty ? null : parts.join(' / ');
}

/// Sections of the shortcut help.
enum PlayerKeyGroup { playback, audio, subtitles, video, view }

/// The shortcut help: every action, those of one row together.
const playerKeyHelp = <PlayerKeyGroup, List<List<PlayerAction>>>{
  PlayerKeyGroup.playback: [
    [PlayerAction.togglePlay],
    [PlayerAction.stop],
    [PlayerAction.jumpBackExtraShort, PlayerAction.jumpForwardExtraShort],
    [PlayerAction.jumpBackShort, PlayerAction.jumpForwardShort],
    [PlayerAction.jumpBackMedium, PlayerAction.jumpForwardMedium],
    [PlayerAction.jumpBackLong, PlayerAction.jumpForwardLong],
    [PlayerAction.jumpToTime],
    [PlayerAction.preciseSeek],
    [PlayerAction.previousChapter, PlayerAction.nextChapter],
    [PlayerAction.previousEpisode, PlayerAction.nextEpisode],
    [PlayerAction.showPosition],
    [PlayerAction.slower, PlayerAction.faster],
    [PlayerAction.slowerFine, PlayerAction.fasterFine],
    [PlayerAction.normalSpeed],
    [PlayerAction.cycleRepeat],
  ],
  PlayerKeyGroup.audio: [
    [PlayerAction.volumeDown, PlayerAction.volumeUp],
    [PlayerAction.mute],
    [PlayerAction.nextAudioTrack],
    [PlayerAction.audioDelayDown, PlayerAction.audioDelayUp],
  ],
  PlayerKeyGroup.subtitles: [
    [PlayerAction.nextSubtitle],
    [PlayerAction.previousSubtitle],
    [PlayerAction.toggleSubtitles],
    [PlayerAction.subtitleDelayDown, PlayerAction.subtitleDelayUp],
  ],
  PlayerKeyGroup.video: [
    [PlayerAction.toggleFullscreen],
    [PlayerAction.cycleAspectRatio],
    [PlayerAction.cycleFitMode],
    [PlayerAction.cycleZoom, PlayerAction.cycleZoomReverse],
    [PlayerAction.snapshot],
  ],
  PlayerKeyGroup.view: [
    [PlayerAction.toggleControls],
    [PlayerAction.openFile],
    [PlayerAction.shortcutHelp],
  ],
};
