/// What owns the TV remote in the player, whatever the playback status.
enum TvInputMode {
  /// Nothing but unlocking.
  locked,

  /// The playback error covers the player.
  modal,

  /// A panel or dialog: arrows stay in it.
  panel,

  /// The timeline previews a position: arrows move it, OK submits, Back drops.
  scrubbing,

  /// Controls are on screen, or one holds the focus: arrows move the focus.
  navigation,

  /// Only the video: arrows and OK act on playback.
  viewing,
}

/// The mode follows from what the player shows; the upper layer wins.
TvInputMode resolveTvInputMode({
  required bool locked,
  required bool modal,
  required bool panel,
  required bool scrubbing,
  required bool controls,
  required bool controlFocused,
}) => locked
    ? TvInputMode.locked
    : modal
    ? TvInputMode.modal
    : panel
    ? TvInputMode.panel
    : scrubbing
    ? TvInputMode.scrubbing
    : controls || controlFocused
    ? TvInputMode.navigation
    : TvInputMode.viewing;
