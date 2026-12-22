import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../../l10n/generated/app_localizations.dart';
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

/// Every built-in player shortcut. Menus and the shortcut help show the first
/// key of an action, so the usual one comes first.
final playerKeyBindings = <PlayerKeyBinding>[
  ..._keyboardBindings,
  for (final (tenth, action) in percentActions.indexed) ...[
    PlayerKeyBinding(
      action,
      LogicalKeyboardKey(LogicalKeyboardKey.digit0.keyId + tenth),
    ),
    PlayerKeyBinding(
      action,
      LogicalKeyboardKey(LogicalKeyboardKey.numpad0.keyId + tenth),
    ),
  ],
  ..._remoteBindings,
];

const _keyboardBindings = <PlayerKeyBinding>[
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
];

/// TV remote and media keys (D-pad arrows are the arrow keys above).
const _remoteBindings = <PlayerKeyBinding>[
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

/// Commands whose keys stay: the arrows also move in lists and on the
/// timeline, the digits belong together, and the question mark is found by
/// what it types.
bool canChangeKey(PlayerAction action) =>
    !percentActions.contains(action) &&
    switch (action) {
      PlayerAction.jumpBackExtraShort ||
      PlayerAction.jumpForwardExtraShort ||
      PlayerAction.jumpBackShort ||
      PlayerAction.jumpForwardShort ||
      PlayerAction.jumpBackMedium ||
      PlayerAction.jumpForwardMedium ||
      PlayerAction.jumpBackLong ||
      PlayerAction.jumpForwardLong ||
      PlayerAction.volumeUp ||
      PlayerAction.volumeDown ||
      PlayerAction.shortcutHelp => false,
      _ => true,
    };

/// The built-in keys with those that the viewer changed.
///
/// A built-in key only ever means its own command, also while that command
/// has another key. So a change never takes a key away from another command,
/// and any of them can be undone.
@immutable
class PlayerKeymap {
  PlayerKeymap._(this._changed)
    : bindings = List.unmodifiable([
        ..._changed.values,
        for (final binding in playerKeyBindings)
          if (!_changed.containsKey(binding.action) ||
              _remoteBindings.contains(binding))
            binding,
      ]);

  static final standard = PlayerKeymap._(const {});

  /// Reads what [encode] wrote. An entry that is damaged, unknown or no longer
  /// possible is left out, each for itself.
  factory PlayerKeymap.decode(String? source) {
    Object? json;
    try {
      json = jsonDecode(source ?? '');
    } on FormatException {
      // Nothing saved, or damaged.
    }
    final keys = json is Map ? json['keys'] : null;
    if (keys is! Map) return standard;
    var keymap = standard;
    for (final MapEntry(key: name, :value) in keys.entries) {
      final action = PlayerAction.values.asNameMap()[name];
      if (action == null || value is! Map) continue;
      if (value['key'] case final int id) {
        final change = keymap.change(
          action,
          LogicalKeyboardKey(id),
          shift: value['shift'] == true,
        );
        keymap = change.keymap ?? keymap;
      }
    }
    return keymap;
  }

  final Map<PlayerAction, PlayerKeyBinding> _changed;

  /// Everything that works, the shown key of each action first.
  final List<PlayerKeyBinding> bindings;

  bool get isStandard => _changed.isEmpty;

  String encode() => jsonEncode({
    'version': 1,
    'keys': {
      for (final MapEntry(key: action, value: binding) in _changed.entries)
        action.name: {
          'key': binding.key.keyId,
          if (binding.shift == true) 'shift': true,
        },
    },
  });

  /// Moves [action] to the pressed key, or back when that is its built-in one.
  /// Without a keymap nothing changes: the key belongs to `owner`, or cannot
  /// be used at all.
  ({PlayerKeymap? keymap, PlayerAction? owner}) change(
    PlayerAction action,
    LogicalKeyboardKey key, {
    bool shift = false,
    bool alt = false,
    bool primary = false,
    bool otherModifier = false,
    String? character,
  }) {
    if (!canChangeKey(action)) return (keymap: null, owner: null);
    PlayerAction? owner(PlayerKeymap keymap) => keymap.resolve(
      key,
      shift: shift,
      alt: alt,
      primary: primary,
      otherModifier: otherModifier,
      character: character,
    );
    final builtIn = owner(standard);
    final taken = builtIn ?? owner(this);
    if (taken != null && taken != action) return (keymap: null, owner: taken);
    if (builtIn == null &&
        (alt || primary || otherModifier || !_isCharacter(key))) {
      return (keymap: null, owner: null);
    }
    return (
      keymap: PlayerKeymap._({
        for (final MapEntry(key: other, :value) in _changed.entries)
          if (other != action) other: value,
        if (builtIn == null)
          action: PlayerKeyBinding(action, key, shift: shift),
      }),
      owner: null,
    );
  }

  /// Letters, digits and signs; not Enter, Tab, Escape, function keys, ….
  static bool _isCharacter(LogicalKeyboardKey key) =>
      key.keyId > LogicalKeyboardKey.space.keyId && key.keyId <= 0x10ffff;

  /// Maps one key press to a player command, or null when the key is not a
  /// player shortcut. [primary] is Control (Windows/Linux) or Command (Apple);
  /// the other of the two is never part of a player shortcut.
  ///
  /// [character] is what the key types. The question mark has its own place on
  /// every layout (Shift with "/", "ß", ","…), so it also opens the help by it.
  PlayerAction? resolve(
    LogicalKeyboardKey key, {
    required bool shift,
    required bool alt,
    required bool primary,
    required bool otherModifier,
    String? character,
  }) {
    if (otherModifier) return null;
    for (final binding in bindings) {
      if (binding.matches(key, shift: shift, alt: alt, primary: primary)) {
        return binding.action;
      }
    }
    return character == '?' || character == '？'
        ? PlayerAction.shortcutHelp
        : null;
  }

  /// Label of actions shown together, null without a key. Modifiers they
  /// share are named once, as in "Ctrl+← / →"; more than two are a range.
  String? label(List<PlayerAction> actions, {bool? apple}) {
    if (actions.length > 2) {
      return [
        for (final action in [actions.first, actions.last])
          label([action], apple: apple),
      ].nonNulls.join(' – ');
    }
    final mac = apple ?? isApplePlatform;
    final parts = <String>[];
    String? last;
    for (final action in actions) {
      final binding = bindings.where((b) => b.action == action).firstOrNull;
      if (binding == null) continue;
      final modifiers = binding.modifiers(apple: mac);
      parts.add(
        '${modifiers == last ? '' : modifiers}${playerKeyName(binding.key)}',
      );
      last = modifiers;
    }
    return parts.isEmpty ? null : parts.join(' / ');
  }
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

/// Sections of the shortcut help.
enum PlayerKeyGroup { playback, audio, subtitles, video, view }

String playerKeyGroupName(AppLocalizations l, PlayerKeyGroup group) =>
    switch (group) {
      PlayerKeyGroup.playback => l.plMenuPlayback,
      PlayerKeyGroup.audio => l.plMenuAudio,
      PlayerKeyGroup.subtitles => l.plMenuSubtitle,
      PlayerKeyGroup.video => l.plMenuVideo,
      PlayerKeyGroup.view => l.plMenuView,
    };

/// The shortcut help: every action, those of one row together.
const playerKeyHelp = <PlayerKeyGroup, List<List<PlayerAction>>>{
  PlayerKeyGroup.playback: [
    [PlayerAction.togglePlay],
    [PlayerAction.stop],
    [PlayerAction.jumpBackExtraShort, PlayerAction.jumpForwardExtraShort],
    [PlayerAction.jumpBackShort, PlayerAction.jumpForwardShort],
    [PlayerAction.jumpBackMedium, PlayerAction.jumpForwardMedium],
    [PlayerAction.jumpBackLong, PlayerAction.jumpForwardLong],
    percentActions,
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

/// Name of one command, for a list of them or a message.
String playerActionName(AppLocalizations l, PlayerAction action) =>
    switch (action) {
      PlayerAction.togglePlay => '${l.play} / ${l.pause}',
      PlayerAction.stop => l.plStop,
      PlayerAction.toggleFullscreen => l.plFullscreen,
      PlayerAction.previousChapter => l.plPreviousChapter,
      PlayerAction.nextChapter => l.plNextChapter,
      PlayerAction.previousEpisode => l.plPreviousEpisode,
      PlayerAction.nextEpisode => l.plNextEpisode,
      PlayerAction.faster => l.plFaster,
      PlayerAction.slower => l.plSlower,
      PlayerAction.fasterFine => '${l.plSpeedFine} +',
      PlayerAction.slowerFine => '${l.plSpeedFine} −',
      PlayerAction.normalSpeed => l.plNormalSpeed,
      PlayerAction.showPosition => l.plShowPosition,
      PlayerAction.jumpToTime => l.plJumpToTime,
      PlayerAction.preciseSeek => l.plPreciseSeek,
      PlayerAction.volumeUp => '${l.volume} +',
      PlayerAction.volumeDown => '${l.volume} −',
      PlayerAction.mute => l.plMute,
      PlayerAction.nextAudioTrack => l.plNextAudioTrack,
      PlayerAction.nextSubtitle => l.plNextSubtitle,
      PlayerAction.previousSubtitle => l.plPreviousSubtitle,
      PlayerAction.toggleSubtitles => l.plToggleSubtitles,
      PlayerAction.subtitleDelayUp => '${l.plSubtitleDelay} +',
      PlayerAction.subtitleDelayDown => '${l.plSubtitleDelay} −',
      PlayerAction.audioDelayUp => '${l.plAudioDelay} +',
      PlayerAction.audioDelayDown => '${l.plAudioDelay} −',
      PlayerAction.cycleAspectRatio => l.plAspectRatio,
      PlayerAction.cycleZoom => '${l.plZoom} +',
      PlayerAction.cycleZoomReverse => '${l.plZoom} −',
      PlayerAction.cycleFitMode => l.plFitMode,
      PlayerAction.toggleControls => l.plToggleControls,
      PlayerAction.snapshot => l.plSnapshot,
      PlayerAction.cycleRepeat => l.plRepeatMode,
      PlayerAction.openFile => l.openFile,
      PlayerAction.shortcutHelp => l.plShortcuts,
      PlayerAction.jumpBackExtraShort ||
      PlayerAction.jumpBackShort ||
      PlayerAction.jumpBackMedium ||
      PlayerAction.jumpBackLong => l.plPrefBack,
      PlayerAction.jumpForwardExtraShort ||
      PlayerAction.jumpForwardShort ||
      PlayerAction.jumpForwardMedium ||
      PlayerAction.jumpForwardLong => l.plPrefForward,
      PlayerAction.seek0 ||
      PlayerAction.seek10 ||
      PlayerAction.seek20 ||
      PlayerAction.seek30 ||
      PlayerAction.seek40 ||
      PlayerAction.seek50 ||
      PlayerAction.seek60 ||
      PlayerAction.seek70 ||
      PlayerAction.seek80 ||
      PlayerAction.seek90 => l.plShortcutPercent,
    };
