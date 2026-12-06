part of '../player_page.dart';

/// Shared content and actions; the adaptations choose their placement.
extension _PlayerChrome on PlayerPageState {
  Widget _playbackHeading({double fontSize = 22}) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (_subtitle != null)
        Text(
          _subtitle!,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: PlayerStyle.muted,
            fontSize: 12,
            shadows: PlayerStyle.shadow,
          ),
        ),
      Text(
        _title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: PlayerStyle.fg,
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
          shadows: PlayerStyle.shadow,
        ),
      ),
    ],
  );

  Widget _transportControls(PlayerSnapshot value, {bool compact = false}) {
    final playing = value.status == PlaybackStatus.playing;
    final jump = _mobileDisplay ? _prefs.doubleTapJump : _prefs.shortJump;
    Widget round(Widget child, double size) => PlayerControlSurface(
      radius: BorderRadius.circular(size / 2),
      child: SizedBox(
        width: size,
        height: size,
        child: Center(child: child),
      ),
    );
    final side = compact ? 52.0 : 64.0;
    final main = compact ? 68.0 : 88.0;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        round(
          PlayerIconButton(
            tooltip: l.rewind,
            icon: AppIcons.rewind,
            badge: '${jump.inSeconds}',
            size: side,
            iconSize: 28,
            onPressed: _seekable ? () => _jump(-jump) : null,
          ),
          side,
        ),
        SizedBox(width: compact ? 32 : 48),
        round(
          _loading
              ? PlayerLoadingSpinner(
                  key: const Key('player-loading'),
                  semanticsLabel: l.loading,
                )
              : PlayerIconButton(
                  key: const ValueKey('player-play-pause'),
                  tooltip: playing ? l.pause : l.play,
                  icon: playing ? AppIcons.pause : AppIcons.play,
                  size: main,
                  iconSize: compact ? 32 : 40,
                  onPressed: _enabled ? _togglePlayback : null,
                  onLongPress: () => unawaited(_perform(PlayerAction.stop)),
                ),
          main,
        ),
        SizedBox(width: compact ? 32 : 48),
        round(
          PlayerIconButton(
            tooltip: l.forward,
            icon: AppIcons.forward,
            badge: '${jump.inSeconds}',
            size: side,
            iconSize: 28,
            onPressed: _seekable ? () => _jump(jump) : null,
          ),
          side,
        ),
      ],
    );
  }
}
