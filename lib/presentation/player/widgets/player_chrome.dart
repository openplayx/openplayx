part of '../player_page.dart';

/// Shared content and actions; the adaptations choose their placement.
extension _PlayerChrome on PlayerPageState {
  String get _playbackFacts {
    final ref = _history.session.ref;
    final library = widget.libraryService;
    final record = ref == null ? null : library?.resourceFor(ref);
    final fields = record == null
        ? null
        : library?.metadata.fields(record['media_id'] as String);
    final source = ref == null
        ? null
        : _sources.configs
              .where((s) => s.id == ref.instanceId)
              .firstOrNull
              ?.displayName;
    final height = _backend.value.videoSize?.height ?? 0;
    return [
      if (fields?['kind'] == 'movie') l.movie,
      if (fields?['kind'] == 'episode' || fields?['kind'] == 'series')
        l.tvShows,
      if (source != null && source.isNotEmpty) source,
      if (height >= 2160) '4K' else if (height >= 1080) '1080p',
    ].join(' · ');
  }

  Widget _playbackHeading({double fontSize = 22}) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (_playbackFacts.isNotEmpty)
        Text(
          _playbackFacts,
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

  Widget _timelineRow(PlayerSnapshot value) {
    final labels = _timeLabels(value, _shownPosition(value));
    final style = TextStyle(
      color: PlayerStyle.fg,
      fontSize: _mobileDisplay ? 13 : 12,
      fontFeatures: PlayerStyle.tabular,
      shadows: PlayerStyle.shadow,
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (_playerState.remote) _readSpeedLabel(value),
        Row(
          children: [
            GestureDetector(
              key: const Key('playback-time'),
              onTap: () => _update(() => _showRemaining = !_showRemaining),
              onDoubleTap: !_mobileDisplay && _seekable ? _askJumpToTime : null,
              child: Text(labels.current, style: style),
            ),
            const SizedBox(width: 12),
            Expanded(child: _seekBar(value, lane: 32)),
            const SizedBox(width: 12),
            GestureDetector(
              onTap: () => _update(() => _showRemaining = !_showRemaining),
              child: Text(labels.end, style: style),
            ),
          ],
        ),
      ],
    );
  }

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
    final side = compact ? 56.0 : 64.0;
    final main = compact ? 76.0 : 96.0;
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
