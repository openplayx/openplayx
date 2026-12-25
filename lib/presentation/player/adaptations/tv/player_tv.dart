part of '../../player_page.dart';

/// An arrow this soon after the controls left was still meant for them.
const _tvLatePress = Duration(seconds: 1);

/// How long OK is held before it plays faster.
const _tvBoostAfter = Duration(milliseconds: 450);

/// Longest boost with a remote that sends no repeats, in case its release got
/// lost. Longer than for jumps: this is a way of watching.
const _tvBoostLimit = Duration(seconds: 30);

/// The tvOS engine reports the remote's Play/Pause button as a key and turns
/// `MPRemoteCommandCenter` commands into the same keys, without telling them
/// apart. Two of them this close are one press.
const _tvSamePress = Duration(milliseconds: 300);

/// Keys that act on playback whatever is on screen. Few remotes have them.
final _tvMediaKeys = {
  LogicalKeyboardKey.mediaPlayPause,
  LogicalKeyboardKey.mediaPlay,
  LogicalKeyboardKey.mediaPause,
  LogicalKeyboardKey.mediaFastForward,
  LogicalKeyboardKey.mediaRewind,
  LogicalKeyboardKey.mediaStop,
  LogicalKeyboardKey.mediaTrackNext,
  LogicalKeyboardKey.mediaTrackPrevious,
  LogicalKeyboardKey.mediaAudioTrack,
  LogicalKeyboardKey.closedCaptionToggle,
};

/// Each further step of a precise preview while left or right is held.
const _tvPreciseHold = Duration(seconds: 5);

const _tvPanelClose = ValueKey('tv-panel-close');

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
      _tvPanelPath.isEmpty ? _closePanel() : _openPanel(_tvPanelPath.last);
    } else if (_controlsVisible && _name != null) {
      _hideTimer?.cancel();
      _tvNavigating = false;
      _update(() => _controlsVisible = false);
      if (!_hasPlaybackError) _playerFocus.requestFocus();
    } else {
      unawaited(_exitPlayback());
    }
  }

  /// Shows the controls with the focus on play, wherever it was. With
  /// [navigating] the viewer asked for them and gets time to use them.
  void _tvShowControls({bool navigating = true}) {
    if (navigating) _tvNavigating = true;
    _tvJustHidden?.cancel();
    _showControls();
    _tvFocusPlay();
  }

  /// Gives the focus to [first] or else play, or to the error that covers
  /// them. The player itself keeps it while neither can be used.
  void _tvFocusPlay({FocusNode? first}) =>
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !widget.active || _covered) return;
        switch (_tvMode()) {
          case TvInputMode.modal:
            _tvFocusError();
          case TvInputMode.navigation:
            [?first, _tvFocus['play']!]
                .firstWhere(
                  (node) => node.context != null && node.canRequestFocus,
                  orElse: () => _playerFocus,
                )
                .requestFocus();
          default:
            break;
        }
      });

  /// Another page, such as the assistant, came over the player or went away.
  /// The controls stay below it, so that Back returns to the button that
  /// opened it.
  void _tvCoverChanged() {
    if (_controlsVisible) _scheduleHide();
    if (_covered) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // The page gave the focus back, unless what had it went away meanwhile.
      if (!mounted || !widget.active || _covered || _playerFocus.hasFocus) {
        return;
      }
      _playerFocus.requestFocus();
      _tvFocusPlay();
    });
  }

  void _tvFocusError() =>
      _tvErrorScope.traversalDescendants.firstOrNull?.requestFocus();

  /// The controls went away by themselves: the player takes the keys over.
  /// The retry button of a failed seek stays, with its focus.
  void _tvControlsTimedOut() {
    _tvNavigating = false;
    _tvJustHidden?.cancel();
    _tvJustHidden = Timer(_tvLatePress, () {});
    if (_tvFocus.entries.any((e) => e.key != 'retry' && e.value.hasFocus)) {
      _playerFocus.requestFocus();
    }
  }

  /// Sees every key before the focus does, so that a release counts wherever
  /// the focus went meanwhile. It never takes a key.
  bool _trackTvKey(KeyEvent event) {
    final key = event.logicalKey;
    switch (event) {
      case KeyDownEvent():
        _tvPanelTouched = true;
        _tvHold.press(key);
      case KeyRepeatEvent():
        _tvHold.repeat(key);
      case KeyUpEvent():
        _tvHold.release(key, synthesized: event.synthesized);
    }
    return false;
  }

  void _tvFocusChanged() {
    if (!_playerFocus.hasPrimaryFocus) _tvHold.cancel();
  }

  /// Entry of every remote key. Layers are asked in the order of
  /// [TvInputMode]; a focused [TvAction] has had its OK before.
  KeyEventResult _handleTvKey(KeyEvent event) {
    if (!widget.active || ModalRoute.of(context)?.isCurrent != true) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (_openPanels == 0 && _tvMediaKeys.contains(key)) {
      // Taken in any case, also when there is nothing to do: Android offers
      // media keys that nobody handled, releases included, to other apps.
      if (event is KeyDownEvent) _handleTvMediaKey(key);
      return KeyEventResult.handled;
    }
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    if (key == LogicalKeyboardKey.escape || key == LogicalKeyboardKey.goBack) {
      if (event is! KeyRepeatEvent) _tvBack();
      return KeyEventResult.handled;
    }
    if (_openPanels > 0) return KeyEventResult.ignored;
    if (event is KeyRepeatEvent && _tvHold.claims(key)) {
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
        if (_handleDiscKey(event)) return KeyEventResult.handled;
        return _handleTvViewingKey(event, direction);
      case TvInputMode.navigation when !_controlsVisible:
        // Only the retry button or the skip prompt is there.
        if (direction == null) return _tvFocusedOk(event);
        _tvShowControls();
        return KeyEventResult.handled;
      case TvInputMode.panel || TvInputMode.scrubbing || TvInputMode.navigation:
        break;
    }
    if (direction != null) _tvNavigating = true;
    _scheduleHide();
    if (direction != null) {
      if (_panel == PlayerPanel.none &&
          _tvFocus['seek']!.hasFocus &&
          (direction == TraversalDirection.left ||
              direction == TraversalDirection.right)) {
        final repeat = event is KeyRepeatEvent;
        if (repeat && !_tvHold.repeatDue(widget.now())) {
          return KeyEventResult.handled;
        }
        final session = _seek.current ?? _seek.begin(_position);
        if (session != null) {
          final forward = direction == TraversalDirection.right;
          final step = session.range != null
              ? (repeat ? _tvPreciseHold : preciseStep)
              : repeat
              ? _prefs.tvFastJump
              : forward
              ? _prefs.jumpForward
              : _prefs.jumpBack;
          session.update(session.target + (forward ? step : -step));
        }
      } else if (mode == TvInputMode.scrubbing && _tvFocus['seek']!.hasFocus) {
        // Up zooms in on the preview, like a drag up does.
        if (direction == TraversalDirection.up) {
          _seek.current?.keep();
        } else {
          _seek.current?.coarsen();
        }
      } else if (_tvFocusRetry(direction) || _tvFocusSkip(direction)) {
        // Handled.
      } else if (mode != TvInputMode.scrubbing) {
        FocusManager.instance.primaryFocus?.focusInDirection(direction);
      }
      return KeyEventResult.handled;
    }
    // Child TvAction consumes confirmation, other buttons (the skip prompt)
    // get it from here. If the player itself owns focus, the first
    // confirmation moves to the primary action without toggling it.
    final focus = FocusManager.instance.primaryFocus;
    if (focus is! FocusScopeNode && !identical(focus, _playerFocus)) {
      return _tvFocusedOk(event);
    }
    if (event is! KeyRepeatEvent && _panel == PlayerPanel.none) {
      _tvFocus['play']!.requestFocus();
    }
    return KeyEventResult.handled;
  }

  /// Keys on the bare video. A null [direction] is OK.
  ///
  /// One press is one action, taken as the key goes down, or for OK as it
  /// goes up: see [_tvOk]. Only left and right repeat while they are held.
  KeyEventResult _handleTvViewingKey(
    KeyEvent event,
    TraversalDirection? direction,
  ) {
    if (!_prefs.tvDirectControl) {
      _tvShowControls();
      return KeyEventResult.handled;
    }
    if (event is KeyRepeatEvent) return KeyEventResult.handled;
    _tvHold.claim();
    final status = _backend.value.status;
    final playing = status == PlaybackStatus.playing;
    final forward = direction == TraversalDirection.right;
    final sideways = forward || direction == TraversalDirection.left;
    // Ended or opening media has nothing to jump in or to pause.
    if (_enabled &&
        (playing || status == PlaybackStatus.paused) &&
        !(sideways && (_tvJustHidden?.isActive ?? false))) {
      if (direction == null) {
        _tvOk();
        return KeyEventResult.handled;
      }
      if (sideways &&
          _seekable &&
          // A swipe is meant to navigate, not to leave the scene.
          remoteKeySource(event) == RemoteKeySource.press) {
        _tvJumpHeld(
          forward,
          forward ? _prefs.jumpForward : _prefs.jumpBack,
          _prefs.tvFastJump,
        );
        return KeyEventResult.handled;
      }
    }
    _tvShowControls();
    return KeyEventResult.handled;
  }

  /// OK on the video, or on the play button of media that does not play.
  ///
  /// A short press toggles playback. Holding it over playing video plays
  /// faster until the release; over paused media it does nothing. Telling them
  /// apart takes the release, so where only a short press makes sense, or the
  /// release cannot be relied on, OK acts as it goes down.
  void _tvOk() {
    final playing = _backend.value.status == PlaybackStatus.playing;
    void toggle() {
      if (!mounted ||
          !widget.active ||
          !_enabled ||
          playing != (_backend.value.status == PlaybackStatus.playing)) {
        return;
      }
      // Playing on means watching.
      if (!playing) _tvNavigating = false;
      _togglePlayback();
      // Resuming leaves the picture alone until playback reports it.
      playing ? _tvShowControls(navigating: false) : _scheduleHide();
    }

    if (!_prefs.tvDirectControl ||
        !_prefs.holdToBoost ||
        !_tools.speedWorks ||
        !_tvHold.tellsReleases ||
        playing && !_tools.canBoost) {
      return toggle();
    }
    _tvHold.claim(
      after: _tvBoostAfter,
      lostAfter: _tvBoostLimit,
      onShort: toggle,
      onHold: () =>
          playing &&
          mounted &&
          _tvMode() == TvInputMode.viewing &&
          _startBoost(),
      onEnd: _endBoost,
    );
  }

  /// Jumps by [first] now and by [then] for as long as the key is held over
  /// the video, up to the edge of the media.
  void _tvJumpHeld(bool forward, Duration first, Duration then) {
    bool jump(Duration by) {
      _jump(forward ? by : -by);
      final at = _position;
      return forward ? at < _backend.value.duration : at > Duration.zero;
    }

    final goesOn = jump(first);
    final media = _player.mediaEpoch;
    _tvHold.claim(
      every: RemoteHold.interval,
      onHold: !goesOn
          ? null
          : () =>
                mounted &&
                widget.active &&
                media == _player.mediaEpoch &&
                _tvMode() == TvInputMode.viewing &&
                _seekable &&
                !_canRetrySeek &&
                jump(then),
    );
  }

  /// Media keys act on playback and leave the focus where it is.
  void _handleTvMediaKey(LogicalKeyboardKey key) {
    if (!_enabled || _hasPlaybackError) return;
    switch (key) {
      case LogicalKeyboardKey.mediaFastForward ||
          LogicalKeyboardKey.mediaRewind:
        if (!_seekable) return;
        final forward = key == LogicalKeyboardKey.mediaFastForward;
        final step = _prefs.tvFastJump;
        _cancelSeek();
        if (_tvMode() == TvInputMode.viewing) {
          _tvJumpHeld(forward, step, step);
        } else {
          _jump(forward ? step : -step);
        }
      case LogicalKeyboardKey.mediaStop:
        unawaited(_perform(PlayerAction.stop));
      case LogicalKeyboardKey.mediaAudioTrack:
        unawaited(_perform(PlayerAction.nextAudioTrack));
      case LogicalKeyboardKey.closedCaptionToggle:
        unawaited(_perform(PlayerAction.nextSubtitle));
      case LogicalKeyboardKey.mediaTrackNext ||
          LogicalKeyboardKey.mediaTrackPrevious:
        unawaited(
          _perform(
            key == LogicalKeyboardKey.mediaTrackNext
                ? PlayerAction.nextEpisode
                : PlayerAction.previousEpisode,
          ),
        );
      default:
        _tvPlayPause(key);
        return;
    }
    if (_controlsVisible) _scheduleHide();
  }

  void _tvPlayPause(LogicalKeyboardKey key) {
    const toggle = LogicalKeyboardKey.mediaPlayPause;
    final last = _tvPlayKey, now = widget.now();
    if (last != null &&
        // Separate Play and Pause keys are two presses.
        (key == last.key || key == toggle || last.key == toggle) &&
        now.difference(last.at).abs() < _tvSamePress) {
      return;
    }
    final playing = _backend.value.status == PlaybackStatus.playing;
    if (key == toggle || playing == (key == LogicalKeyboardKey.mediaPause)) {
      _tvPlayKey = (key: key, at: now);
      _togglePlayback();
    }
    _controlsVisible ? _showControls() : _tvShowControls(navigating: false);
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

  /// Up from the controls reaches the skip prompt above them, down leaves it.
  /// It never comes to the viewer by itself.
  bool _tvFocusSkip(TraversalDirection direction) {
    if (_panel != PlayerPanel.none || _skipFocus.context == null) return false;
    final focused = FocusManager.instance.primaryFocus?.context
        ?.findAncestorWidgetOfExactType<PlayerSkipPrompt>();
    if (focused != null) {
      if (direction != TraversalDirection.down) return false;
      _tvFocus['play']!.requestFocus();
      return true;
    }
    if (direction != TraversalDirection.up ||
        _tvFocus['seek']!.hasFocus ||
        _tvFocus['back']!.hasFocus) {
      return false;
    }
    _skipFocus.requestFocus();
    return true;
  }

  void _tvOpenPanel(PlayerPanel panel, String control) {
    _tvPanelReturn = _tvFocus[control];
    _tvNavigating = true;
    _openPanel(panel);
  }

  void _tvPanelOpening(PlayerPanel panel) {
    if (_panel == PlayerPanel.none) _tvPanelPath.clear();
    final back = _tvPanelPath.indexOf(panel);
    _tvPanelLeft = back < 0 ? null : _panel;
    if (back >= 0) {
      _tvPanelPath.length = back;
    } else if (_panel == PlayerPanel.more || _panel == PlayerPanel.subtitles) {
      _tvPanelPath.add(_panel);
    }
    _tvOnlineSubtitles = null;
    _tvPanelTouched = false;
    _tvPanelPlaced = null;
  }

  /// Runs after every build of the open panel, as tracks come and go. Focuses
  /// the current choice, and again when that changes, until the viewer uses
  /// the panel; from then on only when the focused row went away.
  void _tvSettlePanel() {
    if (!mounted ||
        !widget.active ||
        _panel == PlayerPanel.none ||
        _openPanels > 0 ||
        ModalRoute.of(context)?.isCurrent == false) {
      return;
    }
    // An error covers the panel.
    if (_hasPlaybackError) return _closePanel();
    final focused = _tvPanelScope.focusedChild;
    final kept =
        focused != null &&
        focused.hasFocus &&
        focused.context != null &&
        focused.canRequestFocus;
    if (kept &&
        (_tvPanelTouched ||
            _tvPanelPlaced != null && !identical(focused, _tvPanelPlaced))) {
      return;
    }
    final target = _tvPanelTarget();
    if (target == null || kept && identical(focused, target)) return;
    _tvPanelPlaced = target;
    target.requestFocus();
    unawaited(Scrollable.ensureVisible(target.context!, alignment: .5));
  }

  /// The content of a subtitle tool changed by itself. After a [fresh] search
  /// the focus goes to what it finds, unless the viewer moves it before.
  void _tvToolChanged({bool fresh = false}) {
    if (fresh) {
      _tvPanelTouched = false;
      _tvPanelPlaced = null;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _tvSettlePanel());
  }

  /// The row that opened the panel Back came from, else the option marked as
  /// current (the first match of a subtitle search), else the first one, else
  /// Close.
  FocusNode? _tvPanelTarget() {
    final left = switch (_tvPanelLeft) {
      null => null,
      PlayerPanel.onlineSubtitles => _onlineSubtitlesKey,
      PlayerPanel.alignment => _alignmentKey,
      final panel => Key('playback-menu-${panel.name}'),
    };
    final search = _panel == PlayerPanel.onlineSubtitles;
    FocusNode? current, first, close;
    for (final node in _tvPanelScope.traversalDescendants) {
      final action = node.context?.findAncestorWidgetOfExactType<TvAction>();
      final row = node.context?.findAncestorWidgetOfExactType<PlayerMenuRow>();
      if (left != null && row?.key == left) return node;
      if (action?.key == _tvPanelClose) {
        close = node;
        continue;
      }
      first ??= node;
      if (search) {
        // Its rows are the matches; the languages are no choice to start on.
        if (row != null) current ??= node;
      } else if (action != null &&
          (action.autofocus ||
              // Rows of the settings menu are no choices.
              _panel != PlayerPanel.more && action.selected)) {
        current ??= node;
      }
    }
    return current ?? first ?? close;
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

  /// Stays focusable while its request is under way, which takes no other.
  Widget _tvEpisode(
    String id,
    String label,
    IconData icon,
    QueueEpisode? target,
    PlayerAction action,
  ) => _tvControl(
    id,
    label,
    icon,
    _enabled && target != null
        ? () {
            unawaited(_perform(action));
            _scheduleHide();
          }
        : null,
  );

  /// What televisions may cut off: what the system reports, at least a
  /// twentieth at every edge.
  EdgeInsets get _tvInsets {
    final size = MediaQuery.sizeOf(context);
    return EdgeInsets.fromLTRB(
      math.max(_insets.left, size.width / 20),
      math.max(_insets.top, size.height / 20),
      math.max(_insets.right, size.width / 20),
      math.max(_insets.bottom, size.height / 20),
    );
  }

  /// How far the timeline is filled.
  double _tvTimeline(PlayerSnapshot value) {
    final range = _precise?.range;
    final start = range?.start.inMilliseconds ?? 0;
    final span = (range?.end ?? value.duration).inMilliseconds - start;
    return span <= 0 ? 0 : ((_shownPosition(value) - start) / span).clamp(0, 1);
  }

  Widget _tvBody() => ValueListenableBuilder<PlayerSnapshot>(
    valueListenable: _backend,
    builder: (context, value, _) => Stack(
      fit: StackFit.expand,
      children: [
        _videoLayer(),
        if (!_controlsVisible) _skipPromptLayer(),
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
                minimum: _tvInsets,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _tvControl(
                          'back',
                          MaterialLocalizations.of(context).backButtonTooltip,
                          AppIcons.back,
                          () => unawaited(_exitPlayback()),
                        ),
                        const Spacer(),
                        // Clear of the messages in the middle; the picture of
                        // a seek preview is wider.
                        if (_seek.current == null && !_hasPlaybackError)
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 480),
                            child: Wrap(
                              key: const ValueKey('tv-player-status'),
                              alignment: WrapAlignment.end,
                              spacing: 8,
                              runSpacing: 8,
                              children: _statusChips(),
                            ),
                          ),
                      ],
                    ),
                    const Spacer(),
                    Align(
                      alignment: Alignment.centerRight,
                      child: _skipPrompt(),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // Every button fits in one line of the 1280 wide
                        // design, episodes and assistant included.
                        Expanded(
                          flex: widget.onAssistantPressed == null ? 1 : 5,
                          child: _playbackHeading(fontSize: 34),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          flex: widget.onAssistantPressed == null ? 1 : 6,
                          child: Wrap(
                            alignment: WrapAlignment.end,
                            spacing: 8,
                            runSpacing: 12,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              if (!_episodes.isEmpty)
                                _tvEpisode(
                                  'previous',
                                  l.plPreviousEpisode,
                                  AppIcons.previousEpisode,
                                  _episodes.previous,
                                  PlayerAction.previousEpisode,
                                ),
                              _tvControl(
                                'rewind',
                                l.rewind(_prefs.jumpBack.inSeconds),
                                AppIcons.rewindOsd,
                                _seekable
                                    ? () {
                                        _jump(-_prefs.jumpBack);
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
                                        if (value.status !=
                                            PlaybackStatus.playing) {
                                          return _tvOk();
                                        }
                                        _togglePlayback();
                                        _scheduleHide();
                                      }
                                    : null,
                                autofocus: widget.active,
                              ),
                              _tvControl(
                                'forward',
                                l.forward(_prefs.jumpForward.inSeconds),
                                AppIcons.forwardOsd,
                                _seekable
                                    ? () {
                                        _jump(_prefs.jumpForward);
                                        _scheduleHide();
                                      }
                                    : null,
                              ),
                              if (!_episodes.isEmpty)
                                _tvEpisode(
                                  'next',
                                  l.plNextEpisode,
                                  AppIcons.nextEpisode,
                                  _episodes.next,
                                  PlayerAction.nextEpisode,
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
                                '${l.playbackSpeed} ${formatSpeed(_speed)}',
                                AppIcons.speed,
                                _enabled
                                    ? () => _tvOpenPanel(
                                        PlayerPanel.speed,
                                        'speed',
                                      )
                                    : null,
                              ),
                              if (widget.onAssistantPressed != null)
                                _tvControl(
                                  'assistant',
                                  l.aiAssistant,
                                  AppIcons.assistant,
                                  widget.onAssistantPressed,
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
                              _seek.current == null
                                  ? _openPrecise()
                                  : _confirmSeek();
                              _scheduleHide();
                            },
                      builder: (focused) => Column(
                        children: [
                          // Right is later, as its key is.
                          Directionality(
                            textDirection: TextDirection.ltr,
                            child: LinearProgressIndicator(
                              minHeight: focused ? 8 : 4,
                              value: _tvTimeline(value),
                              color: Colors.white,
                              backgroundColor: Colors.white24,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            textDirection: TextDirection.ltr,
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
                              _precise == null
                                  ? '${l.tvSeekHint} · ${l.tvPreciseHint}'
                                  : l.tvSeekHint,
                              textAlign: TextAlign.center,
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

  /// Steps between the fixed speeds. The buttons stay enabled at the ends of
  /// the range, where a disabled one would drop the focus.
  Widget _tvFineSpeed() => Padding(
    key: const ValueKey('tv-speed-fine'),
    padding: const EdgeInsets.only(bottom: 16),
    child: Row(
      children: [
        Expanded(
          child: Text(l.plSpeedFine, style: const TextStyle(fontSize: 20)),
        ),
        PlayerIconButton(
          key: const ValueKey('tv-speed-slower'),
          tooltip: l.plSlower,
          icon: AppIcons.minus,
          onPressed: () => unawaited(_setSpeed(_speed - fineSpeedStep)),
        ),
        SizedBox(
          width: 88,
          child: Text(
            formatSpeed(_speed),
            key: const ValueKey('tv-speed-value'),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 22,
              fontFeatures: PlayerStyle.tabular,
            ),
          ),
        ),
        PlayerIconButton(
          key: const ValueKey('tv-speed-faster'),
          tooltip: l.plFaster,
          icon: AppIcons.plus,
          onPressed: () => unawaited(_setSpeed(_speed + fineSpeedStep)),
        ),
      ],
    ),
  );

  Widget _tvPanel() {
    WidgetsBinding.instance.addPostFrameCallback((_) => _tvSettlePanel());
    final audio = _panel == PlayerPanel.audio;
    final subtitles = _panel == PlayerPanel.subtitles;
    final tool =
        _panel == PlayerPanel.onlineSubtitles ||
        _panel == PlayerPanel.alignment;
    // Autofocus marks what [_tvPanelTarget] looks for.
    Widget option(
      String id,
      String label,
      bool selected,
      VoidCallback action, {
      bool? autofocus,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TvAction(
        key: ValueKey('tv-option-$id'),
        autofocus: autofocus ?? selected,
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
    final subtitlesOn = !_subtitleState.isOff;
    final nearestSpeed = speedPresets.reduce(
      (a, b) => (b - _speed).abs() < (a - _speed).abs() ? b : a,
    );
    return Align(
      alignment: AlignmentDirectional.bottomEnd,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          _tvInsets.left,
          _tvInsets.top,
          _tvInsets.right,
          150,
        ),
        child: SizedBox(
          width: math.min(
            tool ? 620 : 400,
            MediaQuery.sizeOf(context).width - 72,
          ),
          child: PlayerGlass(
            radius: BorderRadius.circular(20),
            padding: EdgeInsets.zero,
            child: FocusScope(
              key: ValueKey('tv-panel-scope-${_panel.name}'),
              autofocus: true,
              node: _tvPanelScope,
              child: Column(
                key: ValueKey('tv-panel-${_panel.name}'),
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Stays in place above a long list.
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            _panelTitle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 28),
                          ),
                        ),
                        const SizedBox(width: 12),
                        TvAction(
                          key: _tvPanelClose,
                          label: l.close,
                          shape: const CircleBorder(),
                          onPressed: _closePanel,
                          child: const Icon(AppIcons.close),
                        ),
                      ],
                    ),
                  ),
                  if (subtitles)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
                      child: MergeSemantics(
                        child: Semantics(
                          toggled: subtitlesOn,
                          child: TvAction(
                            key: const ValueKey('tv-subtitle-switch'),
                            // Nothing below is marked without a choice.
                            autofocus: _subtitleState.selected == null,
                            onPressed: () => unawaited(_toggleSubtitles()),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    l.plToggleSubtitles,
                                    style: const TextStyle(fontSize: 22),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Icon(
                                  subtitlesOn
                                      ? Icons.toggle_on
                                      : Icons.toggle_off_outlined,
                                  size: 40,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  Flexible(
                    // Builds every row, so that any of them can be focused.
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (audio) ...[
                            if (_audioState.tracks.isEmpty)
                              Text(l.noAudioTracks),
                            for (final track in _audioState.tracks)
                              option(
                                'audio-${track.id}',
                                _audioName(track),
                                _audioState.current == track.id,
                                () => unawaited(_selectAudio(track.id)),
                              ),
                          ] else if (subtitles) ...[
                            if (_subtitleState.options.isEmpty)
                              Text(l.noSubtitleTracks),
                            for (final (label, tracks) in _subtitleGroups)
                              if (tracks.isNotEmpty) ...[
                                if (_subtitlesGrouped)
                                  PlayerSectionLabel(label),
                                for (final track in tracks)
                                  option(
                                    'subtitle-${track.key}',
                                    _subtitleName(track),
                                    _subtitleState.isSelected(track),
                                    () => unawaited(_chooseSubtitle(track)),
                                  ),
                              ],
                            ..._subtitleToolRows(),
                            if (_backend.supportsSubtitleScale)
                              _subtitleSizeContent(),
                          ] else if (_panel == PlayerPanel.speed) ...[
                            if (!_tools.speedWorks)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: Text(
                                  l.plUnsupported,
                                  style: const TextStyle(fontSize: 20),
                                ),
                              ),
                            if (_tools.speedWorks) _tvFineSpeed(),
                            for (final speed in speedPresets)
                              option(
                                'speed-$speed',
                                formatSpeed(speed),
                                speed == _speed,
                                () => unawaited(_setSpeed(speed)),
                                autofocus: speed == nearestSpeed,
                              ),
                          ] else if (_panel == PlayerPanel.onlineSubtitles)
                            _tvOnlineSubtitles ??= _onlineSubtitlePanel()
                          else if (_panel == PlayerPanel.alignment)
                            _alignmentPanel()
                          else
                            _sharedPanelContent(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
