import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:openplayx_playback/playback.dart' show PlayerVolumeLeveling;

import 'desktop_chrome.dart';

/// How the player reacts to input. The defaults come from the playback design
/// (§5): VLC's jump lengths and the control-hiding delays.
///
/// [encode] and [decode] are the saved form of what the settings offer; the
/// other fields are fixed. `AppThemeController.playerPrefs` keeps it.
@immutable
class PlayerPrefs {
  const PlayerPrefs({
    this.extraShortJump = const Duration(seconds: 3),
    this.jumpBack = const Duration(seconds: 10),
    this.jumpForward = const Duration(seconds: 10),
    this.mediumJump = const Duration(minutes: 1),
    this.longJump = const Duration(minutes: 5),
    this.doubleTapJump,
    this.resumeRewind = Duration.zero,
    this.tapBurstWindow = const Duration(milliseconds: 800),
    this.desktopHideDelay = const Duration(seconds: 2),
    this.mobileHideDelay = const Duration(seconds: 4),
    this.windowControls = DesktopControlsMode.classic,
    this.fullscreenControls = DesktopControlsMode.classic,
    this.centerButtons = false,
    this.edgeProgress = true,
    this.clickToPause = true,
    this.digitSeek = false,
    this.holdToBoost = true,
    this.swipeGestures = true,
    this.volumeStep = 5,
    this.normalizeLoudness = true,
    this.volumeLeveling = PlayerVolumeLeveling.standard,
    this.enhancementLayerNotice = true,
    this.delayStep = const Duration(milliseconds: 50),
    this.tvDirectControl = true,
    this.tvFastJump = const Duration(seconds: 30),
    this.tvNavigationHideDelay = const Duration(seconds: 15),
  });

  /// Reads what [encode] wrote. Whatever is missing, unknown or no longer
  /// offered gets its default, each field for itself.
  factory PlayerPrefs.decode(String? source) {
    Object? json;
    try {
      json = jsonDecode(source ?? '');
    } on FormatException {
      // Nothing saved, or damaged.
    }
    if (json is! Map) return const PlayerPrefs();
    final values = json;
    Duration? seconds(String key, List<int> choices) {
      final value = values[key];
      return value is num && choices.contains(value)
          ? Duration(seconds: value.toInt())
          : null;
    }

    bool? flag(String key) => switch (values[key]) {
      final bool value => value,
      _ => null,
    };
    DesktopControlsMode? mode(String key) =>
        DesktopControlsMode.values.asNameMap()[values[key]];
    return const PlayerPrefs().copyWith(
      jumpBack: seconds('jumpBack', jumpSteps),
      jumpForward: seconds('jumpForward', jumpSteps),
      doubleTapJump: () => seconds('doubleTapJump', const [0, ...jumpSteps]),
      resumeRewind: seconds('resumeRewind', resumeRewinds),
      desktopHideDelay: seconds('desktopHideDelay', desktopHideDelays),
      mobileHideDelay: seconds('mobileHideDelay', mobileHideDelays),
      windowControls: mode('windowControls'),
      fullscreenControls: mode('fullscreenControls'),
      centerButtons: flag('centerButtons'),
      edgeProgress: flag('edgeProgress'),
      clickToPause: flag('clickToPause'),
      digitSeek: flag('digitSeek'),
      holdToBoost: flag('holdToBoost'),
      swipeGestures: flag('swipeGestures'),
      normalizeLoudness: flag('normalizeLoudness'),
      volumeLeveling: PlayerVolumeLeveling.values
          .asNameMap()[values['volumeLeveling']],
      enhancementLayerNotice: flag('enhancementLayerNotice'),
      tvDirectControl: flag('tvDirectControl'),
      tvFastJump: seconds('tvFastJump', tvFastJumps),
      tvNavigationHideDelay: seconds('tvNavigationHideDelay', tvHideDelays),
    );
  }

  /// What the settings offer, in seconds.
  static const jumpSteps = [5, 10, 15, 30];
  static const resumeRewinds = [0, 5, 10];
  static const tvFastJumps = [15, 30, 60];
  static const desktopHideDelays = [2, 3, 5, 10];
  static const mobileHideDelays = [2, 4, 6, 10];
  static const tvHideDelays = [5, 10, 15, 30];

  /// Shift and an arrow, and each step of the wheel.
  final Duration extraShortJump;

  /// The buttons, the arrow keys; on TV left and right.
  final Duration jumpBack, jumpForward;
  final Duration mediumJump, longJump;

  /// Touch: a double tap on a side of the video. Null jumps as far as the
  /// buttons do, zero turns it off. See [tapJump].
  final Duration? doubleTapJump;

  /// How far before the saved position a title from the watch history goes on;
  /// zero goes on exactly there.
  final Duration resumeRewind;

  final Duration desktopHideDelay, mobileHideDelay;

  /// Touch: after a double tap on a side, each single tap there within this
  /// time of the last one jumps again.
  final Duration tapBurstWindow;

  /// Desktop: how the mouse brings up the controls in a window and in full
  /// screen.
  final DesktopControlsMode windowControls, fullscreenControls;

  /// Desktop: play, pause and the jumps are in the middle of the picture. Off,
  /// they are in the bottom bar.
  final bool centerButtons;

  /// Desktop: [DesktopControlsMode.edge] draws a thin progress line while the
  /// bottom bar is hidden.
  final bool edgeProgress;

  /// Desktop: a single click on the video toggles playback (VLC 3 does not).
  final bool clickToPause;

  /// Desktop: the digits go to 0% to 90% of the media. Off, they do nothing.
  final bool digitSeek;

  /// A long press on the video, or on TV holding OK over it, plays faster
  /// until it is released. Off, OK on TV acts on the press instead.
  final bool holdToBoost;

  /// Touch: one finger over the video seeks, or changes the brightness and
  /// the volume.
  final bool swipeGestures;
  final int volumeStep;
  final bool normalizeLoudness;
  final PlayerVolumeLeveling volumeLeveling;

  /// Says once per video when its Dolby Vision enhancement layer (FEL) is not
  /// part of the picture.
  final bool enhancementLayerNotice;
  final Duration delayStep;

  /// TV with hidden controls: left and right jump and OK toggles playback at
  /// once. Off, any of these keys first shows the controls.
  final bool tvDirectControl;

  /// TV: each further step while left or right is held, and one press of the
  /// remote's fast forward or rewind key.
  final Duration tvFastJump;

  /// TV: idle time before controls the viewer moves through leave a playing
  /// picture. Controls that only came up by themselves use
  /// [desktopHideDelay].
  final Duration tvNavigationHideDelay;

  Duration tapJump(bool forward) =>
      doubleTapJump ?? (forward ? jumpForward : jumpBack);

  /// Only what differs from the defaults, so that these can still change for
  /// everyone who left them alone. A field never changes its meaning; a later
  /// version that needs that adds another one.
  String encode() {
    final initial = const PlayerPrefs()._saved;
    return jsonEncode({
      'version': 1,
      for (final MapEntry(:key, :value) in _saved.entries)
        if (value != initial[key]) key: value,
    });
  }

  Map<String, Object?> get _saved => {
    'jumpBack': jumpBack.inSeconds,
    'jumpForward': jumpForward.inSeconds,
    'doubleTapJump': doubleTapJump?.inSeconds,
    'resumeRewind': resumeRewind.inSeconds,
    'desktopHideDelay': desktopHideDelay.inSeconds,
    'mobileHideDelay': mobileHideDelay.inSeconds,
    'windowControls': windowControls.name,
    'fullscreenControls': fullscreenControls.name,
    'centerButtons': centerButtons,
    'edgeProgress': edgeProgress,
    'clickToPause': clickToPause,
    'digitSeek': digitSeek,
    'holdToBoost': holdToBoost,
    'swipeGestures': swipeGestures,
    'normalizeLoudness': normalizeLoudness,
    'volumeLeveling': volumeLeveling.name,
    'enhancementLayerNotice': enhancementLayerNotice,
    'tvDirectControl': tvDirectControl,
    'tvFastJump': tvFastJump.inSeconds,
    'tvNavigationHideDelay': tvNavigationHideDelay.inSeconds,
  };

  PlayerPrefs copyWith({
    Duration? jumpBack,
    Duration? jumpForward,
    Duration? Function()? doubleTapJump,
    Duration? resumeRewind,
    Duration? desktopHideDelay,
    Duration? mobileHideDelay,
    DesktopControlsMode? windowControls,
    DesktopControlsMode? fullscreenControls,
    bool? centerButtons,
    bool? edgeProgress,
    bool? clickToPause,
    bool? digitSeek,
    bool? holdToBoost,
    bool? swipeGestures,
    bool? normalizeLoudness,
    PlayerVolumeLeveling? volumeLeveling,
    bool? enhancementLayerNotice,
    bool? tvDirectControl,
    Duration? tvFastJump,
    Duration? tvNavigationHideDelay,
  }) => PlayerPrefs(
    extraShortJump: extraShortJump,
    jumpBack: jumpBack ?? this.jumpBack,
    jumpForward: jumpForward ?? this.jumpForward,
    mediumJump: mediumJump,
    longJump: longJump,
    doubleTapJump: doubleTapJump == null ? this.doubleTapJump : doubleTapJump(),
    resumeRewind: resumeRewind ?? this.resumeRewind,
    tapBurstWindow: tapBurstWindow,
    desktopHideDelay: desktopHideDelay ?? this.desktopHideDelay,
    mobileHideDelay: mobileHideDelay ?? this.mobileHideDelay,
    windowControls: windowControls ?? this.windowControls,
    fullscreenControls: fullscreenControls ?? this.fullscreenControls,
    centerButtons: centerButtons ?? this.centerButtons,
    edgeProgress: edgeProgress ?? this.edgeProgress,
    clickToPause: clickToPause ?? this.clickToPause,
    digitSeek: digitSeek ?? this.digitSeek,
    holdToBoost: holdToBoost ?? this.holdToBoost,
    swipeGestures: swipeGestures ?? this.swipeGestures,
    volumeStep: volumeStep,
    normalizeLoudness: normalizeLoudness ?? this.normalizeLoudness,
    volumeLeveling: volumeLeveling ?? this.volumeLeveling,
    enhancementLayerNotice:
        enhancementLayerNotice ?? this.enhancementLayerNotice,
    delayStep: delayStep,
    tvDirectControl: tvDirectControl ?? this.tvDirectControl,
    tvFastJump: tvFastJump ?? this.tvFastJump,
    tvNavigationHideDelay: tvNavigationHideDelay ?? this.tvNavigationHideDelay,
  );
}
