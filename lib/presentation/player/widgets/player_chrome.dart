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

  Widget _playbackHeading({double fontSize = 22, bool facts = true}) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (facts && _playbackFacts.isNotEmpty)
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

  /// The volume for screen readers, around the button that mutes.
  Widget _volumeSemantics(PlayerSnapshot value, Widget mute) {
    String percent(int volume) => '${volume.clamp(0, 100)}%';
    final step = _prefs.volumeStep;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      slider: true,
      enabled: _enabled,
      label: l.volume,
      value: percent(value.volume),
      increasedValue: percent(value.volume + step),
      decreasedValue: percent(value.volume - step),
      onIncrease: _enabled
          ? () => unawaited(_perform(PlayerAction.volumeUp))
          : null,
      onDecrease: _enabled
          ? () => unawaited(_perform(PlayerAction.volumeDown))
          : null,
      child: mute,
    );
  }

  /// The picture for screen readers: one node that says what a tap does. It
  /// is the way back to controls that are hidden or locked. Without [single]
  /// they also find what is inside.
  Widget _videoSemantics(
    Widget child, {
    required VoidCallback? onTap,
    bool pauses = false,
    bool single = true,
  }) => Semantics(
    container: true,
    label: _locked
        ? l.unlockControls
        : pauses
        ? '${l.play} / ${l.pause}'
        : l.plToggleControls,
    onTap: onTap,
    excludeSemantics: single,
    child: child,
  );

  /// Closes the open panel, and keeps screen readers off what it covers.
  /// They only need it for a panel without a [closeButton].
  Widget _panelBarrier({required bool closeButton, Color? color}) =>
      BlockSemantics(
        child: ExcludeSemantics(
          excluding: closeButton,
          child: Semantics(
            button: true,
            label: l.close,
            child: GestureDetector(
              key: const Key('panel-barrier'),
              behavior: HitTestBehavior.opaque,
              onTap: _closePanel,
              child: color == null ? null : ColoredBox(color: color),
            ),
          ),
        ),
      );

  Widget _timelineRow(PlayerSnapshot value) {
    final labels = _timeLabels(value, _shownPosition(value));
    final style = TextStyle(
      color: PlayerStyle.fg,
      fontSize: _mobileDisplay ? 13 : 12,
      fontFeatures: PlayerStyle.tabular,
      shadows: PlayerStyle.shadow,
    );
    final precise = _preciseKept;
    final canSeek = value.canSeek && value.duration > Duration.zero;
    void toggleRemaining() {
      if (!_preciseJustSwitched) {
        _update(() => _showRemaining = !_showRemaining);
      }
    }

    final current = GestureDetector(
      key: const Key('playback-time'),
      onTap: precise ? null : toggleRemaining,
      onDoubleTap: !_mobileDisplay && _seekable && !precise
          ? _askJumpToTime
          : null,
      child: Text(labels.current, style: style),
    );
    final end = GestureDetector(
      onTap: precise ? null : toggleRemaining,
      child: Text(labels.end, style: style),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (_playerState.remote) _readSpeedLabel(value),
        LayoutBuilder(
          builder: (context, box) {
            // The times get a line of their own where they would leave too
            // little of the bar; the same one with and without a preview,
            // which may begin under a finger.
            final sample = TextPainter(
              text: TextSpan(
                text: formatClock(value.duration, value.duration),
                style: DefaultTextStyle.of(context).style.merge(style),
              ),
              textDirection: TextDirection.ltr,
              textScaler: MediaQuery.textScalerOf(context),
            )..layout();
            final buttons = _mobileDisplay ? 88.0 : 64.0;
            final apart = box.maxWidth - buttons - 24 - sample.width * 2 < 120;
            sample.dispose();
            final bar = Row(
              // Like the bar, whatever the language.
              textDirection: TextDirection.ltr,
              children: [
                if (precise)
                  _preciseButton(
                    key: const Key('seek-discard'),
                    focusNode: _discardFocus,
                    tooltip: l.plShortcutDiscard,
                    icon: AppIcons.close,
                    onPressed: _cancelSeek,
                  ),
                if (!apart) ...[current, const SizedBox(width: 12)],
                Expanded(
                  key: const Key('seek-bar-lane'),
                  child: _seekBar(value, lane: _mobileDisplay ? 44 : 32),
                ),
                if (!apart) ...[const SizedBox(width: 12), end],
                if (canSeek && (precise || _offersPrecise))
                  _preciseButton(
                    key: const Key('seek-precise'),
                    focusNode: _preciseFocus,
                    tooltip: precise ? l.plShortcutCommit : l.plPreciseSeek,
                    icon: precise ? AppIcons.check : AppIcons.preciseSeek,
                    onPressed: !_seekable
                        ? null
                        : precise
                        ? _confirmSeek
                        : _openPrecise,
                  ),
              ],
            );
            return !apart
                ? bar
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        textDirection: TextDirection.ltr,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          for (final time in [current, end])
                            Flexible(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: time,
                              ),
                            ),
                        ],
                      ),
                      bar,
                    ],
                  );
          },
        ),
      ],
    );
  }

  Widget _preciseButton({
    required Key key,
    required FocusNode focusNode,
    required String tooltip,
    required IconData icon,
    required VoidCallback? onPressed,
  }) => PlayerIconButton(
    key: key,
    focusNode: focusNode,
    tooltip: tooltip,
    icon: icon,
    size: _mobileDisplay ? 44 : 32,
    iconSize: 18,
    onPressed: onPressed,
  );

  Widget _transportControls(PlayerSnapshot value, {bool compact = false}) {
    final playing = value.status == PlaybackStatus.playing;
    final back = _prefs.jumpBack, forward = _prefs.jumpForward;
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
    final small = compact ? 44.0 : 48.0;
    final queue = !_episodes.isEmpty;
    Widget episode(
      Key key,
      String label,
      IconData icon,
      QueueEpisode? target,
      PlayerAction action,
    ) => round(
      PlayerIconButton(
        key: key,
        tooltip: label,
        icon: icon,
        size: small,
        iconSize: 20,
        onPressed: target != null && _canSwitch
            ? () => unawaited(_perform(action))
            : null,
      ),
      small,
    );
    Widget row(double gap) => Row(
      mainAxisSize: MainAxisSize.min,
      // The next one is to the right, like later in the timeline.
      textDirection: queue ? TextDirection.ltr : null,
      children: [
        if (queue) ...[
          episode(
            const ValueKey('episode-previous'),
            l.plPreviousEpisode,
            AppIcons.previousEpisode,
            _episodes.previous,
            PlayerAction.previousEpisode,
          ),
          SizedBox(width: gap / 2),
        ],
        round(
          PlayerIconButton(
            tooltip: l.rewind(back.inSeconds),
            icon: AppIcons.rewind,
            badge: '${back.inSeconds}',
            size: side,
            iconSize: 28,
            onPressed: _seekable ? () => _jump(-back) : null,
          ),
          side,
        ),
        SizedBox(width: gap),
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
        SizedBox(width: gap),
        round(
          PlayerIconButton(
            tooltip: l.forward(forward.inSeconds),
            icon: AppIcons.forward,
            badge: '${forward.inSeconds}',
            size: side,
            iconSize: 28,
            onPressed: _seekable ? () => _jump(forward) : null,
          ),
          side,
        ),
        if (queue) ...[
          SizedBox(width: gap / 2),
          episode(
            const ValueKey('episode-next'),
            l.plNextEpisode,
            AppIcons.nextEpisode,
            _episodes.next,
            PlayerAction.nextEpisode,
          ),
        ],
      ],
    );
    final gap = compact ? 32.0 : 48.0;
    if (!queue) return row(gap);
    return LayoutBuilder(
      builder: (context, box) => row(
        ((box.maxWidth - side * 2 - main - small * 2) / 3).clamp(4.0, gap),
      ),
    );
  }
}
