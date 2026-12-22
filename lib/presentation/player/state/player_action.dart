/// Player commands reachable from the keyboard, menus and gestures.
///
/// Key bindings follow VLC's Qt defaults (design: player_page_design.md §6);
/// the primary modifier is Control on Windows/Linux and Command on macOS.
enum PlayerAction {
  togglePlay,
  stop,
  toggleFullscreen,
  jumpBackExtraShort,
  jumpForwardExtraShort,
  jumpBackShort,
  jumpForwardShort,
  jumpBackMedium,
  jumpForwardMedium,
  jumpBackLong,
  jumpForwardLong,
  seek0,
  seek10,
  seek20,
  seek30,
  seek40,
  seek50,
  seek60,
  seek70,
  seek80,
  seek90,
  previousChapter,
  nextChapter,
  previousEpisode,
  nextEpisode,
  faster,
  slower,
  fasterFine,
  slowerFine,
  normalSpeed,
  showPosition,
  jumpToTime,
  preciseSeek,
  volumeUp,
  volumeDown,
  mute,
  nextAudioTrack,
  nextSubtitle,
  previousSubtitle,
  toggleSubtitles,
  subtitleDelayUp,
  subtitleDelayDown,
  audioDelayUp,
  audioDelayDown,
  cycleAspectRatio,
  cycleZoom,
  cycleZoomReverse,
  cycleFitMode,
  toggleControls,
  snapshot,
  cycleRepeat,
  openFile,
  shortcutHelp,
}

/// Seeks to a part of the media, in tenths.
const percentActions = [
  PlayerAction.seek0,
  PlayerAction.seek10,
  PlayerAction.seek20,
  PlayerAction.seek30,
  PlayerAction.seek40,
  PlayerAction.seek50,
  PlayerAction.seek60,
  PlayerAction.seek70,
  PlayerAction.seek80,
  PlayerAction.seek90,
];

/// Keys whose repeat events must not toggle a state back and forth.
bool isTogglePlayerAction(PlayerAction action) => switch (action) {
  PlayerAction.togglePlay ||
  PlayerAction.stop ||
  PlayerAction.toggleFullscreen ||
  PlayerAction.mute ||
  PlayerAction.toggleSubtitles ||
  PlayerAction.toggleControls ||
  PlayerAction.snapshot ||
  PlayerAction.cycleRepeat ||
  PlayerAction.openFile ||
  PlayerAction.jumpToTime ||
  PlayerAction.preciseSeek ||
  PlayerAction.previousChapter ||
  PlayerAction.nextChapter ||
  PlayerAction.previousEpisode ||
  PlayerAction.nextEpisode ||
  PlayerAction.shortcutHelp ||
  PlayerAction.cycleAspectRatio ||
  PlayerAction.cycleFitMode ||
  PlayerAction.cycleZoom ||
  PlayerAction.cycleZoomReverse ||
  PlayerAction.nextAudioTrack ||
  PlayerAction.nextSubtitle ||
  PlayerAction.previousSubtitle => true,
  _ => percentActions.contains(action),
};
