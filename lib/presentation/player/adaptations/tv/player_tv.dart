part of '../../player_page.dart';

extension _TvPlayer on PlayerPageState {
  TvInputMode _tvMode() => resolveTvInputMode(
    locked: _locked,
    modal: _hasPlaybackError,
    panel: _panel != PlayerPanel.none || _openPanels > 0,
    scrubbing: _seek.current != null,
    controls: _controlsVisible,
    controlFocused: _playerFocus.hasFocus && !_playerFocus.hasPrimaryFocus,
  );

  /// Used by Android's system Back as well as remote key events.
  void _tvBack() {
    if (_cancelSeek()) return;
    if (_locked) {
      _unlock();
      _tvFocusPlay();
    } else if (_panel != PlayerPanel.none) {
      _closePanel();
    } else if (_controlsVisible && _name != null) {
      _hideTimer?.cancel();
      _update(() => _controlsVisible = false);
      if (!_hasPlaybackError) _playerFocus.requestFocus();
    } else {
      unawaited(_exitPlayback());
    }
  }

  /// Shows the controls with the focus on play, wherever it was.
  void _tvShowControls() {
    _showControls();
    _tvFocusPlay();
  }

  /// Gives the focus to play, or to the error that covers it.
  void _tvFocusPlay() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!mounted || !widget.active) return;
    switch (_tvMode()) {
      case TvInputMode.modal:
        _tvFocusError();
      case TvInputMode.navigation when _tvFocus['play']!.context != null:
        _tvFocus['play']!.requestFocus();
      default:
        break;
    }
  });

  void _tvFocusError() =>
      _tvErrorScope.traversalDescendants.firstOrNull?.requestFocus();

  /// The player takes the keys over from the controls that disappear. The
  /// retry button of a failed seek stays, with its focus.
  void _tvLeaveControls() {
    if (_tvFocus.entries.any((e) => e.key != 'retry' && e.value.hasFocus)) {
      _playerFocus.requestFocus();
    }
  }

  /// Entry of every remote key. Layers are asked in the order of
  /// [TvInputMode]; a focused [TvAction] has had its OK before.
  KeyEventResult _handleTvKey(KeyEvent event) {
    final held = _tvHeldKey == event.logicalKey;
    if (event is! KeyRepeatEvent && (held || event is KeyDownEvent)) {
      _tvHeldKey = null;
    }
    if (!widget.active ||
        ModalRoute.of(context)?.isCurrent != true ||
        event is KeyUpEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.escape || key == LogicalKeyboardKey.goBack) {
      if (event is! KeyRepeatEvent) _tvBack();
      return KeyEventResult.handled;
    }
    if (_openPanels > 0) return KeyEventResult.ignored;
    if (held && event is KeyRepeatEvent) return KeyEventResult.handled;
    if ({
      LogicalKeyboardKey.mediaPlayPause,
      LogicalKeyboardKey.mediaPlay,
      LogicalKeyboardKey.mediaPause,
    }.contains(key)) {
      if (event is KeyRepeatEvent || !_enabled) return KeyEventResult.handled;
      final playing = _backend.value.status == PlaybackStatus.playing;
      if (key == LogicalKeyboardKey.mediaPlayPause ||
          key == LogicalKeyboardKey.mediaPlay && !playing ||
          key == LogicalKeyboardKey.mediaPause && playing) {
        _togglePlayback();
      }
      _controlsVisible ? _showControls() : _tvShowControls();
      return KeyEventResult.handled;
    }
    final direction = switch (key) {
      LogicalKeyboardKey.arrowLeft => TraversalDirection.left,
      LogicalKeyboardKey.arrowRight => TraversalDirection.right,
      LogicalKeyboardKey.arrowUp => TraversalDirection.up,
      LogicalKeyboardKey.arrowDown => TraversalDirection.down,
      _ => null,
    };
    final activate = {
      LogicalKeyboardKey.select,
      LogicalKeyboardKey.enter,
      LogicalKeyboardKey.space,
      LogicalKeyboardKey.gameButtonA,
    }.contains(key);
    if (direction == null && !activate) return KeyEventResult.ignored;
    final mode = _tvMode();
    switch (mode) {
      case TvInputMode.locked:
        return KeyEventResult.handled;
      case TvInputMode.modal:
        return _handleTvErrorKey(event, direction);
      case TvInputMode.viewing:
        return _handleTvViewingKey(event, direction);
      case TvInputMode.navigation when !_controlsVisible:
        // Only the retry button or the skip prompt is there.
        if (direction == null) return _tvFocusedOk(event);
        _tvShowControls();
        return KeyEventResult.handled;
      case TvInputMode.panel || TvInputMode.scrubbing || TvInputMode.navigation:
        break;
    }
    _scheduleHide();
    if (direction != null) {
      if (_panel == PlayerPanel.none &&
          _tvFocus['seek']!.hasFocus &&
          (direction == TraversalDirection.left ||
              direction == TraversalDirection.right)) {
        final session = _seek.current ?? _seek.begin(_position);
        if (session != null) {
          final step = Duration(seconds: event is KeyRepeatEvent ? 30 : 10);
          session.update(
            direction == TraversalDirection.left
                ? session.target - step
                : session.target + step,
          );
        }
      } else if (_tvFocusRetry(direction)) {
        // Handled.
      } else if (mode != TvInputMode.scrubbing) {
        FocusManager.instance.primaryFocus?.focusInDirection(direction);
      }
      return KeyEventResult.handled;
    }
    // Child TvAction consumes confirmation. If the player itself owns focus,
    // the first confirmation moves to the primary action without toggling it.
    if (event is! KeyRepeatEvent && _panel == PlayerPanel.none) {
      _tvFocus['play']!.requestFocus();
    }
    return KeyEventResult.handled;
  }

  /// Keys on the bare video. A null [direction] is OK.
  ///
  /// One press is one action: repeats do nothing, here or in controls the
  /// press brought up.
  KeyEventResult _handleTvViewingKey(
    KeyEvent event,
    TraversalDirection? direction,
  ) {
    if (!_prefs.tvDirectControl) {
      _tvShowControls();
      return KeyEventResult.handled;
    }
    if (event is KeyRepeatEvent) return KeyEventResult.handled;
    _tvHeldKey = event.logicalKey;
    final status = _backend.value.status;
    final playing = status == PlaybackStatus.playing;
    // Ended or opening media has nothing to jump in or to pause.
    if (_enabled && (playing || status == PlaybackStatus.paused)) {
      if (direction == null) {
        _togglePlayback();
        // Resuming leaves the picture alone until playback reports it.
        if (playing) _tvShowControls();
        return KeyEventResult.handled;
      }
      final forward = direction == TraversalDirection.right;
      if ((forward || direction == TraversalDirection.left) &&
          _seekable &&
          // A swipe is meant to navigate, not to leave the scene.
          remoteKeySource(event) == RemoteKeySource.press) {
        _jump(forward ? _prefs.shortJump : -_prefs.shortJump);
        return KeyEventResult.handled;
      }
    }
    _tvShowControls();
    return KeyEventResult.handled;
  }

  /// The error card keeps the focus to itself.
  KeyEventResult _handleTvErrorKey(
    KeyEvent event,
    TraversalDirection? direction,
  ) {
    if (!_tvErrorScope.hasFocus || _tvErrorScope.hasPrimaryFocus) {
      _tvFocusError();
      return KeyEventResult.handled;
    }
    if (direction == null) return _tvFocusedOk(event);
    FocusManager.instance.primaryFocus?.focusInDirection(direction);
    return KeyEventResult.handled;
  }

  /// OK on a focused button that is no [TvAction] reaches it through the
  /// app's shortcuts, once per press.
  KeyEventResult _tvFocusedOk(KeyEvent event) =>
      event is KeyRepeatEvent ? KeyEventResult.handled : KeyEventResult.ignored;

  /// Up from the controls reaches the button of a failed seek, down leaves
  /// it. The player's own focus node covers the screen between them, where a
  /// search by direction would stop.
  bool _tvFocusRetry(TraversalDirection direction) {
    if (!_canRetrySeek || _panel != PlayerPanel.none) return false;
    final retry = _tvFocus['retry']!;
    if (retry.hasFocus) {
      if (direction == TraversalDirection.down) {
        _tvFocus['play']!.requestFocus();
      }
      return true;
    }
    if (direction != TraversalDirection.up ||
        _tvFocus['seek']!.hasFocus ||
        retry.context == null) {
      return false;
    }
    retry.requestFocus();
    return true;
  }

  void _tvOpenPanel(PlayerPanel panel, String control) {
    _tvPanelReturn = _tvFocus[control];
    _openPanel(panel);
  }

  Widget _tvControl(
    String id,
    String label,
    IconData icon,
    VoidCallback? action, {
    bool autofocus = false,
  }) => TvAction(
    key: ValueKey('tv-player-$id'),
    focusNode: _tvFocus[id],
    autofocus: autofocus,
    onPressed: action,
    label: label,
    shape: const CircleBorder(),
    padding: const EdgeInsets.all(14),
    child: Tooltip(message: label, child: Icon(icon, size: 26)),
  );

  Widget _tvBody() => ValueListenableBuilder<PlayerSnapshot>(
    valueListenable: _backend,
    builder: (context, value, _) => Stack(
      fit: StackFit.expand,
      children: [
        _videoLayer(),
        _skipPromptLayer(),
        ..._statusLayers(),
        if (_controlsVisible) ...[
          const Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0x90000000),
                      Color(0x00000000),
                      Color(0xF0000000),
                    ],
                    stops: [0, .4, 1],
                  ),
                ),
              ),
            ),
          ),
          ExcludeFocus(
            excluding: _panel != PlayerPanel.none,
            child: FocusTraversalGroup(
              child: SafeArea(
                minimum: const EdgeInsets.fromLTRB(48, 24, 48, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        _tvControl(
                          'back',
                          MaterialLocalizations.of(context).backButtonTooltip,
                          AppIcons.back,
                          () => unawaited(_exitPlayback()),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(child: _playbackHeading(fontSize: 34)),
                        const SizedBox(width: 24),
                        Expanded(
                          child: Wrap(
                            alignment: WrapAlignment.end,
                            spacing: 8,
                            runSpacing: 12,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              _tvControl(
                                'rewind',
                                '−10 s',
                                AppIcons.rewindOsd,
                                _seekable
                                    ? () {
                                        _jump(const Duration(seconds: -10));
                                        _scheduleHide();
                                      }
                                    : null,
                              ),
                              _tvControl(
                                'play',
                                value.status == PlaybackStatus.playing
                                    ? l.pause
                                    : l.play,
                                value.status == PlaybackStatus.playing
                                    ? AppIcons.pause
                                    : AppIcons.play,
                                _enabled
                                    ? () {
                                        _togglePlayback();
                                        _scheduleHide();
                                      }
                                    : null,
                                autofocus: widget.active,
                              ),
                              _tvControl(
                                'forward',
                                '+10 s',
                                AppIcons.forwardOsd,
                                _seekable
                                    ? () {
                                        _jump(const Duration(seconds: 10));
                                        _scheduleHide();
                                      }
                                    : null,
                              ),
                              _tvControl(
                                'audio',
                                l.audioTrack,
                                AppIcons.audio,
                                _enabled
                                    ? () => _tvOpenPanel(
                                        PlayerPanel.audio,
                                        'audio',
                                      )
                                    : null,
                              ),
                              _tvControl(
                                'subtitles',
                                l.subtitleTrack,
                                AppIcons.captions,
                                _enabled
                                    ? () => _tvOpenPanel(
                                        PlayerPanel.subtitles,
                                        'subtitles',
                                      )
                                    : null,
                              ),
                              _tvControl(
                                'speed',
                                formatSpeed(_speed),
                                AppIcons.speed,
                                _enabled
                                    ? () => _tvOpenPanel(
                                        PlayerPanel.speed,
                                        'speed',
                                      )
                                    : null,
                              ),
                              _tvControl(
                                'more',
                                l.plSettingsAndEffects,
                                AppIcons.settings,
                                _enabled
                                    ? () =>
                                          _tvOpenPanel(PlayerPanel.more, 'more')
                                    : null,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    TvAction.lift(
                      key: const ValueKey('tv-player-seek'),
                      focusNode: _tvFocus['seek'],
                      label: l.playbackPosition,
                      onPressed: !_seekable
                          ? null
                          : () {
                              _seek.current?.commit();
                              _scheduleHide();
                            },
                      builder: (focused) => Column(
                        children: [
                          LinearProgressIndicator(
                            minHeight: focused ? 8 : 4,
                            value: value.duration.inMilliseconds <= 0
                                ? 0
                                : _shownPosition(value) /
                                      value.duration.inMilliseconds,
                            color: Colors.white,
                            backgroundColor: Colors.white24,
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _timeLabels(
                                  value,
                                  _shownPosition(value),
                                ).current,
                                style: const TextStyle(fontSize: 20),
                              ),
                              Text(
                                _timeLabels(value, _shownPosition(value)).end,
                                style: const TextStyle(fontSize: 20),
                              ),
                            ],
                          ),
                          if (_seek.current != null) ...[
                            const SizedBox(height: 14),
                            Text(
                              l.tvSeekHint,
                              style: const TextStyle(
                                fontSize: 18,
                                color: AppSemanticColors.playerForeground,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
        ..._osdLayers(),
        _playbackErrorLayer(),
        if (_panel != PlayerPanel.none) _tvPanel(),
      ],
    ),
  );

  Widget _tvPanel() {
    final audio = _panel == PlayerPanel.audio;
    final subtitles = _panel == PlayerPanel.subtitles;
    Widget option(
      String id,
      String label,
      bool selected,
      VoidCallback action, {
      bool autofocus = false,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TvAction(
        key: ValueKey('tv-option-$id'),
        autofocus: autofocus,
        selected: selected,
        onPressed: action,
        child: Row(
          children: [
            Expanded(child: Text(label, style: const TextStyle(fontSize: 22))),
            if (selected) const Icon(Icons.check),
          ],
        ),
      ),
    );
    return Align(
      alignment: AlignmentDirectional.bottomEnd,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 48, 150),
        child: SizedBox(
          width: math.min(400, MediaQuery.sizeOf(context).width - 72),
          child: PlayerGlass(
            radius: BorderRadius.circular(20),
            padding: EdgeInsets.zero,
            child: FocusScope(
              key: ValueKey('tv-panel-scope-${_panel.name}'),
              autofocus: true,
              node: _tvPanelScope,
              child: ListView(
                key: ValueKey('tv-panel-${_panel.name}'),
                shrinkWrap: true,
                padding: const EdgeInsets.all(24),
                children: [
                  TvAction(
                    autofocus: true,
                    onPressed: _closePanel,
                    child: Row(
                      children: [
                        const Icon(AppIcons.close),
                        const SizedBox(width: 12),
                        Text(l.close),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(_panelTitle, style: const TextStyle(fontSize: 28)),
                  const SizedBox(height: 24),
                  if (audio) ...[
                    if (_audioState.tracks.isEmpty) Text(l.noAudioTracks),
                    for (final track in _audioState.tracks)
                      option(
                        'audio-${track.id}',
                        _audioName(track),
                        _audioState.current == track.id,
                        () => unawaited(_selectAudio(track.id)),
                      ),
                  ] else if (subtitles) ...[
                    option(
                      'off',
                      l.subtitleOff,
                      _subtitleState.isOff,
                      () => unawaited(_subtitleOff()),
                    ),
                    for (final track in _subtitleState.options)
                      option(
                        'subtitle-${track.key}',
                        _subtitleName(track),
                        _subtitleState.isSelected(track),
                        () => unawaited(_chooseSubtitle(track)),
                      ),
                    if (_backend.supportsSubtitleScale) _subtitleSizeContent(),
                  ] else if (_panel == PlayerPanel.speed) ...[
                    for (final speed in speedPresets)
                      option(
                        'speed-$speed',
                        formatSpeed(speed),
                        speed == _speed,
                        () => unawaited(_setSpeed(speed)),
                      ),
                  ] else
                    _sharedPanelContent(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
