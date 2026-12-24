part of 'player_page.dart';

/// Input entry: keys and the shared [PlayerAction] dispatch used by keys,
/// menus, buttons and gestures. Each action calls the matching controller
/// or view operation.
extension _PlayerActions on PlayerPageState {
  // ---- Keyboard (design §6) ---------------------------------------------

  bool get _typing {
    final context = FocusManager.instance.primaryFocus?.context;
    return context?.widget is EditableText ||
        context?.findAncestorWidgetOfExactType<EditableText>() != null;
  }

  /// Sees keys before the focused control. Held, those that press it or close
  /// something count once, wherever the focus is.
  KeyEventResult _handleHeldKey(KeyEvent event) =>
      event is KeyRepeatEvent &&
          {
            LogicalKeyboardKey.space,
            LogicalKeyboardKey.enter,
            LogicalKeyboardKey.numpadEnter,
            LogicalKeyboardKey.escape,
          }.contains(event.logicalKey) &&
          _playerFocus.hasFocus &&
          !_typing
      ? KeyEventResult.handled
      : KeyEventResult.ignored;

  KeyEventResult _handlePlayerKey(FocusNode node, KeyEvent event) {
    if (_television) return _handleTvKey(event);
    if (event is KeyUpEvent ||
        ModalRoute.of(context)?.isCurrent != true ||
        _busy ||
        _openPanels > 0) {
      return KeyEventResult.ignored;
    }
    if (_typing) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.goBack &&
        event is KeyDownEvent &&
        _cancelSeek()) {
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.escape) {
      if (event is KeyRepeatEvent) return KeyEventResult.handled;
      if (_cancelSeek()) return KeyEventResult.handled;
      if (_contextMenu.isOpen) {
        _contextMenu.hide();
      } else if (_panel != PlayerPanel.none) {
        // A search that a click took the focus from goes first, too.
        _listSearch.text.isEmpty ? _closePanel() : _listSearch.clear();
      } else if (_locked) {
        _unlock();
      } else if (_desktopChrome.volumeHolds.contains(_VolumeHold.focus)) {
        // Closes its slider; Tab comes back to it.
        final button = FocusManager.instance.primaryFocus;
        _releaseFocus();
        _panelTrigger = button;
      } else if (_pip.active) {
        _playerFocus.requestFocus();
        unawaited(_pip.exit());
      } else if (_fullscreen) {
        _playerFocus.requestFocus();
        unawaited(_setFullscreen(false));
      } else {
        unawaited(_exitPlayback());
      }
      return KeyEventResult.handled;
    }
    // An open menu keeps the keys for itself.
    if (_contextMenu.isOpen) return KeyEventResult.ignored;
    // Remote Back closes an open panel; otherwise the system handles it.
    if (key == LogicalKeyboardKey.goBack && _panel != PlayerPanel.none) {
      if (event is! KeyRepeatEvent) _closePanel();
      return KeyEventResult.handled;
    }
    if (_handleDiscKey(event)) return KeyEventResult.handled;
    // Separate Play and Pause keys (TV remotes) only ever go one way.
    if (key == LogicalKeyboardKey.mediaPlay ||
        key == LogicalKeyboardKey.mediaPause) {
      if (event is KeyRepeatEvent ||
          _locked ||
          !_enabled ||
          _panel != PlayerPanel.none) {
        return KeyEventResult.handled;
      }
      final playing = _backend.value.status == PlaybackStatus.playing;
      if (playing == (key == LogicalKeyboardKey.mediaPause)) {
        _showControls();
        unawaited(_perform(PlayerAction.togglePlay));
      }
      return KeyEventResult.handled;
    }
    if (_panel == PlayerPanel.help && _scrollHelp(key)) {
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.tab && _resumeFocus()) {
      return KeyEventResult.handled;
    }
    final keyboard = HardwareKeyboard.instance;
    final apple = isApplePlatform;
    final pressed = _keymap.resolve(
      key,
      shift: keyboard.isShiftPressed,
      alt: keyboard.isAltPressed,
      primary: apple ? keyboard.isMetaPressed : keyboard.isControlPressed,
      otherModifier: apple ? keyboard.isControlPressed : keyboard.isMetaPressed,
      character: event.character,
    );
    final action = _digitSeek || !percentActions.contains(pressed)
        ? pressed
        : null;
    if (_handleTimelineKey(event, action)) return KeyEventResult.handled;
    if (action == null) return KeyEventResult.ignored;
    // An open panel keeps arrows and letters for itself; Escape closes it.
    if (_panel != PlayerPanel.none) return KeyEventResult.ignored;
    if (action == PlayerAction.openFile) {
      if (event is! KeyRepeatEvent) unawaited(openFile());
      return KeyEventResult.handled;
    }
    if (_locked || !_enabled) return KeyEventResult.handled;
    if (event is KeyRepeatEvent && isTogglePlayerAction(action)) {
      return KeyEventResult.handled;
    }
    if (action == PlayerAction.toggleControls) {
      _toggleControls();
      return KeyEventResult.handled;
    } else {
      // Hidden controls stay hidden: the action shows its own message.
      if (_controlsVisible) _scheduleHide();
      unawaited(_perform(action));
    }
    return KeyEventResult.handled;
  }

  /// Keys of the focused timeline, the digits included: they move a preview,
  /// which only Enter submits. Escape drops it before this, and so does losing
  /// the focus. An open precise preview gets them wherever the focus is.
  bool _handleTimelineKey(KeyEvent event, PlayerAction? action) {
    final focused = _timelineFocus.hasPrimaryFocus;
    final precise = _panel == PlayerPanel.none || focused ? _precise : null;
    if (!focused && precise == null || !_seekable) return false;
    final keyboard = HardwareKeyboard.instance;
    final modified =
        keyboard.isShiftPressed ||
        keyboard.isAltPressed ||
        keyboard.isControlPressed ||
        keyboard.isMetaPressed;
    final command = modified ? null : timelineKeys[event.logicalKey];
    final delta = action == null
        ? null
        : precise == null
        ? _jumpDelta(action)
        : _preciseDelta(action);
    final percent = action == null ? null : _percentOf(action);
    if (command == null && delta == null && percent == null) return false;
    var preview = precise ?? _timelinePreview;
    if (command == TimelineCommand.commit) {
      // Enter also presses a focused button, such as the one that discards.
      if (!focused && !_playerFocus.hasPrimaryFocus) return false;
      if (event is! KeyRepeatEvent && (preview?.active ?? false)) {
        _confirmSeek();
      }
      return true;
    }
    if (preview == null || !preview.active) {
      preview = _timelinePreview = _seek.begin(_position);
    }
    preview?.update(switch (command) {
      TimelineCommand.start => Duration.zero,
      TimelineCommand.end => _backend.value.duration,
      _ => percent ?? preview.target + delta!,
    });
    return true;
  }

  /// What a jump action moves a precise preview by.
  Duration? _preciseDelta(PlayerAction action) => switch (action) {
    PlayerAction.jumpBackShort => -preciseStep,
    PlayerAction.jumpForwardShort => preciseStep,
    _ => _jumpDelta(action),
  };

  /// Whether the digits are keys of the player: an option of the desktop.
  bool get _digitSeek => _desktop && _prefs.digitSeek;

  /// Where a digit leads in the current media; null for any other action.
  Duration? _percentOf(PlayerAction action) {
    final tenths = percentActions.indexOf(action);
    return tenths < 0 ? null : _backend.value.duration * (tenths / 10);
  }

  /// Relative seek of a jump action; null for any other.
  Duration? _jumpDelta(PlayerAction action) => switch (action) {
    PlayerAction.jumpBackExtraShort => -_prefs.extraShortJump,
    PlayerAction.jumpForwardExtraShort => _prefs.extraShortJump,
    PlayerAction.jumpBackShort => -_prefs.jumpBack,
    PlayerAction.jumpForwardShort => _prefs.jumpForward,
    PlayerAction.jumpBackMedium => -_prefs.mediumJump,
    PlayerAction.jumpForwardMedium => _prefs.mediumJump,
    PlayerAction.jumpBackLong => -_prefs.longJump,
    PlayerAction.jumpForwardLong => _prefs.longJump,
    _ => null,
  };

  /// The help has nothing to focus: these keys scroll it.
  bool _scrollHelp(LogicalKeyboardKey key) {
    if (!_helpScroll.hasClients) return false;
    final position = _helpScroll.position;
    final page = position.viewportDimension * .8;
    final delta = switch (key) {
      LogicalKeyboardKey.arrowUp => -40.0,
      LogicalKeyboardKey.arrowDown => 40.0,
      LogicalKeyboardKey.pageUp => -page,
      LogicalKeyboardKey.pageDown => page,
      _ => null,
    };
    if (delta == null) return false;
    position.jumpTo(
      (position.pixels + delta).clamp(0.0, position.maxScrollExtent),
    );
    return true;
  }

  /// Runs one player command; shared by keys, menus, buttons and gestures.
  Future<void> _perform(PlayerAction action) async {
    if (!_enabled && action != PlayerAction.openFile) return;
    switch (action) {
      case PlayerAction.togglePlay:
        _togglePlayback();
      case PlayerAction.stop:
        await _stopToStart();
      case PlayerAction.toggleFullscreen:
        await _setFullscreen(!_fullscreen);
      case PlayerAction.jumpBackExtraShort ||
          PlayerAction.jumpForwardExtraShort ||
          PlayerAction.jumpBackShort ||
          PlayerAction.jumpForwardShort ||
          PlayerAction.jumpBackMedium ||
          PlayerAction.jumpForwardMedium ||
          PlayerAction.jumpBackLong ||
          PlayerAction.jumpForwardLong:
        _jump(_jumpDelta(action)!);
      case PlayerAction.seek0 ||
          PlayerAction.seek10 ||
          PlayerAction.seek20 ||
          PlayerAction.seek30 ||
          PlayerAction.seek40 ||
          PlayerAction.seek50 ||
          PlayerAction.seek60 ||
          PlayerAction.seek70 ||
          PlayerAction.seek80 ||
          PlayerAction.seek90:
        _seekTo(_percentOf(action)!);
      case PlayerAction.previousChapter:
        _openChapter(_chapters.previous(_position));
      case PlayerAction.nextChapter:
        _openChapter(_chapters.next(_position));
      case PlayerAction.previousEpisode:
        await _openEpisode(
          _episodes.previous,
          PlaybackIntentKind.previousEpisode,
        );
      case PlayerAction.nextEpisode:
        await _openEpisode(_episodes.next, PlaybackIntentKind.nextEpisode);
      case PlayerAction.faster:
        await _setSpeed(nextSpeedPreset(_speed, faster: true));
      case PlayerAction.slower:
        await _setSpeed(nextSpeedPreset(_speed, faster: false));
      case PlayerAction.fasterFine:
        await _setSpeed(clampSpeed(_speed + fineSpeedStep));
      case PlayerAction.slowerFine:
        await _setSpeed(clampSpeed(_speed - fineSpeedStep));
      case PlayerAction.normalSpeed:
        await _setSpeed(1);
      case PlayerAction.showPosition:
        final value = _backend.value;
        _flash(
          AppIcons.clock,
          '${formatTime(value.position)} / ${value.duration > Duration.zero ? formatTime(value.duration) : '--:--'}',
        );
      case PlayerAction.jumpToTime:
        await _askJumpToTime();
      case PlayerAction.preciseSeek:
        _openPrecise();
      case PlayerAction.volumeUp:
        await _setVolume(_tools.volume + _prefs.volumeStep);
      case PlayerAction.volumeDown:
        await _setVolume(_tools.volume - _prefs.volumeStep);
      case PlayerAction.mute:
        await _toggleMute();
      case PlayerAction.nextAudioTrack:
        await _cycleAudioTrack();
      case PlayerAction.nextSubtitle:
        await _cycleSubtitle(1);
      case PlayerAction.previousSubtitle:
        await _cycleSubtitle(-1);
      case PlayerAction.toggleSubtitles:
        await _toggleSubtitles();
      case PlayerAction.subtitleDelayUp:
        await _setSubtitleDelay(_subtitleState.delay + _prefs.delayStep);
      case PlayerAction.subtitleDelayDown:
        await _setSubtitleDelay(_subtitleState.delay - _prefs.delayStep);
      case PlayerAction.audioDelayUp:
        await _setAudioDelay(_audioState.delay + _prefs.delayStep);
      case PlayerAction.audioDelayDown:
        await _setAudioDelay(_audioState.delay - _prefs.delayStep);
      case PlayerAction.cycleAspectRatio:
        _setFrame(
          _frame.copyWith(
            aspectIndex: (_frame.aspectIndex + 1) % videoAspectRatios.length,
          ),
        );
      case PlayerAction.cycleZoom:
        _setFrame(_frame.copyWith(zoom: nextZoomStep(_frame.zoom)));
      case PlayerAction.cycleZoomReverse:
        _setFrame(
          _frame.copyWith(zoom: nextZoomStep(_frame.zoom, reverse: true)),
        );
      case PlayerAction.cycleFitMode:
        _setFrame(
          _frame.copyWith(
            mode: VideoFitMode
                .values[(_frame.mode.index + 1) % VideoFitMode.values.length],
          ),
        );
      case PlayerAction.toggleControls:
        _toggleControls();
      case PlayerAction.snapshot:
        await _snapshot();
      case PlayerAction.cycleRepeat:
        final repeatOne = _tools.toggleRepeat();
        _flash(
          repeatOne ? AppIcons.repeatOne : AppIcons.repeat,
          repeatOne ? l.plRepeatOne : l.plRepeatOff,
        );
      case PlayerAction.openFile:
        await openFile();
      case PlayerAction.shortcutHelp:
        _openPanel(PlayerPanel.help);
    }
  }
}
