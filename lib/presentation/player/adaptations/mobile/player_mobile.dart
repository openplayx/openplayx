part of '../../player_page.dart';

/// A long press this close to the edge of the screen does not boost, also
/// where the system reports no gesture area of its own (iOS).
const _edgeGuard = 20.0;

/// Mobile gesture bookkeeping (design §4.3). Lives outside the state class
/// so the layout extension can update it.
class _MobileGestures {
  /// The last pointer that went down on the bare video, not on a control.
  int? videoPointer;

  // One-finger drag: undecided until it passes the slop.
  Offset? dragStart;
  Axis? dragAxis;
  bool dragLeftHalf = false;
  Duration dragFrom = Duration.zero;

  /// Preview of the current horizontal swipe.
  SeekSession? seek;
  double levelFrom = 0;

  // Pinch.
  double pinchFrom = 1;
  bool pinching = false;

  // Multi-finger taps (two: play/pause, three: snapshot).
  final pointers = <int, Offset>{};
  int maxPointers = 0;
  bool moved = false;
  DateTime? downAt;
  DateTime? multiTouchAt;
}

extension _MobilePlayer on PlayerPageState {
  _MobileGestures get _g => _gestures;

  Widget _mobileBody() {
    final size = MediaQuery.sizeOf(context);
    final landscape = size.width > size.height;
    final showError = !_pipVideoOnly && _hasPlaybackError;
    final flatBackground =
        !_pipVideoOnly &&
        (_loading || _backend.value.status == PlaybackStatus.idle);
    // The centre buttons make room while a gesture shows its result.
    final showGestureFeedback =
        (_g.seek?.active ?? false) ||
        _precise != null ||
        switch (_osd.current) {
          SeekOsd(:final touch) => touch && !_osd.settled,
          TextOsd(:final touch) => touch,
          null => false,
        };
    final topBar = _mobileTopBar(showScrim: landscape && !flatBackground);
    return Listener(
      onPointerDown: _onTouchDown,
      onPointerMove: _onTouchMove,
      onPointerUp: _onTouchUp,
      onPointerCancel: (event) {
        _g.pointers.remove(event.pointer);
        _pointerDown = _g.pointers.isNotEmpty;
        _taps.interrupt();
        // Runs before the recognizers, which end a cancelled drag like a
        // released one.
        _interruptSeek();
        _scheduleHide();
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          _videoSemantics(
            onTap: _locked && _showUnlock ? null : _onVideoTap,
            GestureDetector(
              key: const Key('video-gestures'),
              behavior: HitTestBehavior.opaque,
              onTap: _discPointer ? null : _onVideoTap,
              onTapUp: _discPointer
                  ? (details) {
                      if (!_multiTouch) _discTap(details.globalPosition);
                    }
                  : null,
              onLongPressStart: _locked
                  ? null
                  : (details) {
                      _taps.interrupt();
                      // Two resting fingers may still pinch.
                      if (_g.maxPointers > 1) return;
                      if (_atScreenEdge(details.globalPosition)) return;
                      _startBoost();
                    },
              onLongPressMoveUpdate: _locked
                  ? null
                  : (details) {
                      if (details.offsetFromOrigin.dy < -48) _lockBoost();
                    },
              onLongPressEnd: (_) => _endBoost(),
              onLongPressCancel: _endBoost,
              onScaleStart: _locked ? null : _onScaleStart,
              onScaleUpdate: _locked ? null : _onScaleUpdate,
              onScaleEnd: _locked ? null : _onScaleEnd,
              child: Listener(
                behavior: HitTestBehavior.opaque,
                onPointerDown: (event) => _g.videoPointer = event.pointer,
                child: _videoLayer(),
              ),
            ),
          ),
          // Cover the empty video surface without detaching the native view.
          if (flatBackground)
            const IgnorePointer(
              child: ColoredBox(color: AppSemanticColors.playerSurface),
            ),
          if (showError)
            const Positioned.fill(
              child: AbsorbPointer(child: ColoredBox(color: Color(0xE809090B))),
            ),
          if (!_pipVideoOnly && !showError) ...[
            _skipPromptLayer(),
            ..._statusLayers(),
          ],
          if ((!_locked || showError) && !_pipVideoOnly) ...[
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: showError ? topBar : _chrome(ChromeLayer.top, topBar),
            ),
            if (!showError) ...[
              // Named, as this stays while the centre comes and goes: a drag
              // may be on it.
              Positioned(
                key: const Key('player-bottom'),
                bottom: 0,
                left: 0,
                right: 0,
                child: _chrome(
                  ChromeLayer.bottom,
                  ValueListenableBuilder<PlayerSnapshot>(
                    valueListenable: _backend,
                    builder: (context, value, _) => _mobileBottomBar(
                      value,
                      showScrim: !flatBackground,
                      low: size.height < _lowHeight,
                    ),
                  ),
                ),
              ),
              // Above the bar, whose upper padding reaches it on low screens.
              if (!showGestureFeedback && !_discNeedsPicture)
                Positioned.fromRect(
                  key: const Key('player-center'),
                  rect: landscape
                      ? Offset.zero & size
                      : _portraitVideoRect(size),
                  child: _chrome(
                    ChromeLayer.center,
                    IgnorePointer(
                      ignoring: _name == null,
                      child: Center(
                        child: ValueListenableBuilder<PlayerSnapshot>(
                          valueListenable: _backend,
                          builder: (context, value, _) =>
                              _centerControls(value, compact: !landscape),
                        ),
                      ),
                    ),
                    opaque: false,
                  ),
                ),
            ],
          ],
          if (!_pipVideoOnly && !showError) ..._osdLayers(),
          if (showError) _playbackErrorLayer(),
          if (_panel != PlayerPanel.none && !_pipVideoOnly && !showError)
            ..._mobileSheet(landscape),
          if (_locked && _showUnlock && !_pipVideoOnly && !showError)
            Positioned(
              left: 0,
              right: 0,
              bottom: 40 + _insets.bottom,
              child: Center(
                child: _SlideToUnlock(
                  label: l.plSlideToUnlock,
                  semanticLabel: l.unlockControls,
                  onUnlock: _unlock,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ---- Raw pointers: multi-finger taps -----------------------------------

  void _onTouchDown(PointerDownEvent event) {
    _panelTrigger = null;
    _playerFocus.requestFocus();
    _pointerDown = true;
    _hideTimer?.cancel();
    if (_g.pointers.isEmpty) {
      _g.maxPointers = 0;
      _g.moved = false;
      _g.downAt = widget.now();
    } else {
      _interruptSeek();
    }
    _g.pointers[event.pointer] = event.position;
    _g.maxPointers = math.max(_g.maxPointers, _g.pointers.length);
    if (_g.maxPointers > 1) {
      _g.multiTouchAt = widget.now();
    } else if (_g.videoPointer == event.pointer &&
        event.buttons == kPrimaryButton &&
        !_locked) {
      final width = MediaQuery.sizeOf(context).width;
      _taps.down(TapZone.at(event.localPosition.dx, width));
    } else {
      _taps.interrupt();
    }
  }

  void _onTouchMove(PointerMoveEvent event) {
    final start = _g.pointers[event.pointer];
    if (start != null && (event.position - start).distance > 18) {
      _g.moved = true;
    }
  }

  void _onTouchUp(PointerUpEvent event) {
    _g.pointers.remove(event.pointer);
    if (_g.pointers.isNotEmpty) return;
    _pointerDown = false;
    _endBoost();
    final quick =
        _g.downAt != null &&
        widget.now().difference(_g.downAt!) < const Duration(milliseconds: 350);
    if (!_locked &&
        quick &&
        !_g.moved &&
        _panel == PlayerPanel.none &&
        _precise == null) {
      if (_g.maxPointers == 2) {
        _togglePlayback();
      } else if (_g.maxPointers == 3) {
        unawaited(_perform(PlayerAction.snapshot));
      }
    }
    _scheduleHide();
  }

  /// Where the system has its own gestures, or the hand holds the device.
  bool _atScreenEdge(Offset at) {
    final system = MediaQuery.systemGestureInsetsOf(context);
    final size = MediaQuery.sizeOf(context);
    return at.dx < math.max(_edgeGuard, system.left) ||
        at.dy < math.max(_edgeGuard, system.top) ||
        at.dx > size.width - math.max(_edgeGuard, system.right) ||
        at.dy > size.height - math.max(_edgeGuard, system.bottom);
  }

  /// Whether a tap belongs to the fingers of a multi-finger gesture.
  bool get _multiTouch =>
      _g.maxPointers > 1 &&
      _g.multiTouchAt != null &&
      widget.now().difference(_g.multiTouchAt!) <
          const Duration(milliseconds: 600);

  // ---- Taps --------------------------------------------------------------

  /// Every accepted tap on the video, and those of screen readers.
  void _onVideoTap() {
    if (_multiTouch) return;
    if (_locked) {
      _update(() => _showUnlock = true);
      _armUnlockHint();
      return;
    }
    // Only its buttons end a precise preview.
    if (_precise != null) return _taps.reset();
    _taps.tap();
  }

  void _onSingleTap() {
    if (_panel != PlayerPanel.none) {
      _closePanel();
      return;
    }
    _toggleControls();
  }

  void _armUnlockHint() {
    _unlockTimer?.cancel();
    _unlockTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) _update(() => _showUnlock = false);
    });
  }

  bool _onSideTap(TapZone side) {
    final forward = side == TapZone.right;
    final step = _prefs.tapJump(forward);
    if (!_seekable || step == Duration.zero) return false;
    _jump(forward ? step : -step, touch: true);
    return true;
  }

  // ---- Drag and pinch ----------------------------------------------------

  void _onScaleStart(ScaleStartDetails details) {
    _taps.interrupt();
    _g.dragStart = details.localFocalPoint;
    _g.dragAxis = null;
    _g.pinching = details.pointerCount > 1;
    _g.pinchFrom = _frame.zoom;
    _g.dragLeftHalf =
        details.localFocalPoint.dx < MediaQuery.sizeOf(context).width / 2;
    _g.dragFrom = _position;
  }

  void _onScaleUpdate(ScaleUpdateDetails details) {
    if (_panel != PlayerPanel.none || !_enabled) return;
    final precise = _precise;
    if (details.pointerCount > 1) {
      _g.pinching = true;
      if (precise == null && (details.scale - 1).abs() > 0.04) {
        _update(
          () => _frame = _frame.copyWith(
            zoom: clampPinchZoom(_g.pinchFrom * details.scale),
          ),
        );
      }
      return;
    }
    if (_g.pinching || _g.dragStart == null) return;
    final delta = details.localFocalPoint - _g.dragStart!;
    final size = MediaQuery.sizeOf(context);
    if (_g.dragAxis == null) {
      if (delta.distance < 16) return;
      // An open precise preview was asked for, it follows the finger anyway.
      if (precise == null && !_prefs.swipeGestures) {
        _g.dragStart = null;
        return;
      }
      _g.dragAxis = delta.dx.abs() > delta.dy.abs()
          ? Axis.horizontal
          : Axis.vertical;
      _g.levelFrom = _g.dragLeftHalf
          ? _brightness
          : _backend.value.volume / 100;
      _hideTimer?.cancel();
    }
    if (_g.dragAxis == Axis.horizontal) {
      // The finger left over from a multi-finger gesture does not seek.
      if (!_seekable || _g.maxPointers > 1) return;
      final duration = _backend.value.duration;
      // A full-width swipe covers 90 s (or the whole of a shorter media), over
      // a precise preview its range.
      final range = precise?.range;
      final span = range != null
          ? range.end - range.start
          : duration < const Duration(seconds: 90)
          ? duration
          : const Duration(seconds: 90);
      final seek = _g.seek ??= (precise ?? _seek.begin(_g.dragFrom))?..grab();
      final from = seek?.grabbed;
      if (seek == null || from == null) return;
      seek.drag(
        from + span * (delta.dx / size.width),
        perPixel: span * (1 / size.width),
      );
    } else if (precise == null) {
      final level = _clamp01(_g.levelFrom - delta.dy / (size.height * 0.7));
      final percent = (level * 100).round();
      // Stays until the finger is lifted.
      if (_g.dragLeftHalf) {
        _update(() => _brightness = math.max(0.15, level));
        _flash(
          AppIcons.brightness,
          '$percent%',
          kind: OsdKind.brightness,
          level: level,
          touch: true,
          hold: null,
        );
      } else {
        _flash(
          percent == 0 ? AppIcons.muted : AppIcons.volume,
          '$percent%',
          kind: OsdKind.volume,
          level: level,
          touch: true,
          hold: null,
        );
        unawaited(_adjust(() => _backend.setVolume(percent)));
      }
    }
  }

  void _onScaleEnd(ScaleEndDetails details) {
    _g.seek?.letGo();
    _g
      ..dragStart = null
      ..dragAxis = null
      ..seek = null
      ..pinching = false;
    if (_osd.current case TextOsd(touch: true)) {
      _osd.release(const Duration(milliseconds: 500));
    }
    _scheduleHide();
  }

  // ---- Chrome ------------------------------------------------------------

  Widget _mobileTopBar({required bool showScrim}) => Container(
    // The chips reach into their gaps, to be tall enough without taking more
    // of the picture.
    padding: EdgeInsets.fromLTRB(
      8,
      4,
      8,
      !_hasPlaybackError && _statusChips().isNotEmpty ? 14 : 28,
    ).add(_insets.copyWith(bottom: 0)),
    decoration: showScrim
        ? const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xA8000000), Colors.transparent],
            ),
          )
        : null,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            if (widget.showBack)
              PlayerIconButton(
                key: const ValueKey('player-back'),
                tooltip: l.back,
                icon: AppIcons.back,
                size: 44,
                iconSize: 24,
                onPressed: _closing ? null : _exitPlayback,
              )
            else
              const SizedBox(height: 44, width: 8),
            const SizedBox(width: 4),
            if (_hasPlaybackError)
              Expanded(child: _playbackHeading(fontSize: 17))
            else ...[
              // The assistant gives way first.
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (!_episodes.isEmpty) ...[
                      PlayerControlSurface(
                        child: PlayerIconButton(
                          key: const ValueKey('player-episodes'),
                          tooltip: _episodesLabel,
                          icon: AppIcons.playlist,
                          size: 44,
                          onPressed: _enabled
                              ? () => _openPanel(PlayerPanel.episodes)
                              : null,
                        ),
                      ),
                      const SizedBox(width: 4),
                    ],
                    PlayerControlSurface(
                      child: ValueListenableBuilder<PlayerSnapshot>(
                        valueListenable: _backend,
                        builder: (context, value, _) {
                          final muted = value.volume == 0;
                          return _volumeSemantics(
                            value,
                            PlayerIconButton(
                              key: const ValueKey('player-mute'),
                              tooltip: muted ? l.plUnmute : l.plMute,
                              icon: muted ? AppIcons.muted : AppIcons.volume,
                              active: muted,
                              size: 44,
                              onPressed: _enabled ? _toggleMute : null,
                            ),
                          );
                        },
                      ),
                    ),
                    PlayerIconButton(
                      key: const ValueKey('player-more'),
                      tooltip: l.morePlaybackSettings,
                      icon: AppIcons.more,
                      size: 44,
                      onPressed: _enabled
                          ? () => _openPanel(PlayerPanel.more)
                          : null,
                    ),
                    if (widget.onAssistantPressed != null)
                      Flexible(
                        child: Tooltip(
                          message: l.aiAssistant,
                          child: Semantics(
                            button: true,
                            label: l.aiAssistant,
                            excludeSemantics: true,
                            child: PlayerFocusRing(
                              radius: 18,
                              child: InkWell(
                                key: const ValueKey('player-assistant'),
                                onTap: widget.onAssistantPressed,
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(18),
                                ),
                                child: SizedBox(
                                  height: 44,
                                  child: Center(
                                    // Hug the pill; a full-width Center would
                                    // float it mid-bar instead of at the end.
                                    widthFactor: 1,
                                    child: Container(
                                      height: 34,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 11,
                                      ),
                                      decoration: BoxDecoration(
                                        color: PlayerStyle.glass,
                                        borderRadius: const BorderRadius.all(
                                          Radius.circular(17),
                                        ),
                                        border: Border.all(
                                          color: PlayerStyle.glassStroke,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            AppIcons.assistant,
                                            size: 16,
                                            color: PlayerStyle.fg,
                                          ),
                                          const SizedBox(width: 5),
                                          Flexible(
                                            child: Text(
                                              l.aiAssistant,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                color: PlayerStyle.fg,
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500,
                                                shadows: PlayerStyle.shadow,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ],
        ),
        if (!_hasPlaybackError && _statusChips().isNotEmpty)
          Wrap(
            spacing: 8,
            alignment: WrapAlignment.center,
            children: _statusChips(),
          ),
      ],
    ),
  );

  Widget _mobilePlaybackError(
    String message, {
    String? hint,
    required bool canRetry,
    required bool canDiagnose,
    required bool canBack,
  }) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(24).add(_insets),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 340),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Semantics(
              liveRegion: true,
              header: true,
              child: Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: PlayerStyle.fg,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  height: 1.3,
                ),
              ),
            ),
            if (hint != null) ...[
              const SizedBox(height: 10),
              Text(
                hint,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: PlayerStyle.muted,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ],
            if (canRetry) ...[
              const SizedBox(height: 24),
              PlayerFocusRing(
                radius: 24,
                child: ShadButton(
                  key: const ValueKey('player-retry'),
                  width: 160,
                  height: 48,
                  backgroundColor: PlayerStyle.fg,
                  foregroundColor: AppSemanticColors.playerSurface,
                  hoverBackgroundColor: const Color(0xFFE4E4E7),
                  hoverForegroundColor: AppSemanticColors.playerSurface,
                  decoration: const ShadDecoration(
                    border: ShadBorder(
                      radius: BorderRadius.all(Radius.circular(24)),
                    ),
                  ),
                  onPressed: _retryPlayback,
                  child: Text(l.retry),
                ),
              ),
            ],
            if (canBack || canDiagnose) ...[
              const SizedBox(height: 12),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 4,
                children: [
                  if (canBack)
                    PlayerFocusRing(
                      radius: 8,
                      child: ShadButton.outline(
                        key: const ValueKey('player-error-back'),
                        foregroundColor: PlayerStyle.fg,
                        onPressed: _exitPlayback,
                        child: Text(l.plErrorBackToDetail),
                      ),
                    ),
                  if (canDiagnose)
                    PlayerFocusRing(
                      radius: 8,
                      child: ShadButton.ghost(
                        key: const ValueKey('player-diagnose'),
                        foregroundColor: PlayerStyle.fg,
                        onPressed: _diagnosePlayback,
                        child: Text(l.diagTitle),
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    ),
  );

  Widget _centerControls(PlayerSnapshot value, {bool compact = false}) =>
      _transportControls(value, compact: true);

  /// A single compact control row; secondary actions live in More.
  Widget _mobileBottomBar(
    PlayerSnapshot value, {
    required bool showScrim,
    required bool low,
  }) => Container(
    key: const Key('player-control-bar'),
    padding: EdgeInsets.fromLTRB(
      20 + _insets.left,
      16,
      20 + _insets.right,
      4 + _insets.bottom,
    ),
    decoration: showScrim
        ? const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, Color(0xB8000000)],
            ),
          )
        : null,
    child: ControlsTopMarker(
      onChanged: _controlsTopChanged,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: _discNeedsPicture
                    ? const SizedBox.shrink()
                    : _playbackHeading(fontSize: 20, facts: !low),
              ),
              const SizedBox(width: 12),
              PlayerControlSurface(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PlayerIconButton(
                      key: const ValueKey('player-audio'),
                      tooltip: l.audioTrack,
                      icon: AppIcons.audio,
                      size: 44,
                      onPressed: _enabled
                          ? () => _openPanel(PlayerPanel.audio)
                          : null,
                    ),
                    PlayerIconButton(
                      key: const ValueKey('player-subtitles'),
                      tooltip: l.subtitleTrack,
                      icon: AppIcons.captions,
                      active: !_subtitleState.isOff,
                      size: 44,
                      onPressed: _enabled
                          ? () => _openPanel(PlayerPanel.subtitles)
                          : null,
                    ),
                    if (_backend.supportsEnhancement && _roomForEnhancement)
                      PlayerIconButton(
                        key: const ValueKey('player-enhancement'),
                        tooltip: l.plEnhancement,
                        icon: AppIcons.enhancement,
                        active: _enhancementWorks && _enhanced,
                        size: 44,
                        onPressed: _enabled && _enhancementWorks
                            ? () => _openPanel(PlayerPanel.enhancement)
                            : null,
                      ),
                    if (_canPictureInPicture) _pictureInPictureButton(size: 44),
                    _rotationButton(),
                  ],
                ),
              ),
            ],
          ),
          if (!_discNeedsPicture) ...[
            const SizedBox(height: 10),
            PlayerControlSurface(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: _timelineRow(value),
            ),
          ],
        ],
      ),
    ),
  );

  /// With large text on a very low screen the row would reach the buttons in
  /// the middle; the settings have it as well.
  bool get _roomForEnhancement =>
      MediaQuery.sizeOf(context).height >= 360 ||
      MediaQuery.textScalerOf(context).scale(10) <= 15;

  Widget _rotationButton() => Tooltip(
    key: const ValueKey('player-rotation'),
    message: _rotateLabel,
    child: Semantics(
      button: true,
      label: _rotateLabel,
      enabled: _enabled && !_changingDisplay,
      child: PlayerFocusRing(
        radius: 10,
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: _enabled && !_changingDisplay ? _toggleOrientation : null,
          child: SizedBox(
            width: 44,
            height: 44,
            child: Center(
              child: RotatedBox(
                quarterTurns:
                    _targetOrientation == PlayerScreenOrientation.landscape
                    ? 1
                    : 0,
                child: Icon(
                  AppIcons.screenOrientation,
                  size: 22,
                  color: _enabled && !_changingDisplay
                      ? PlayerStyle.fg
                      : PlayerStyle.muted,
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );

  // ---- Sheets ------------------------------------------------------------

  List<Widget> _mobileSheet(bool landscape) {
    if (_panel == PlayerPanel.alignment) {
      return _mobileAlignmentSheet(landscape);
    }
    if (_panel == PlayerPanel.onlineSubtitles) {
      return _mobileOnlineSubtitlesSheet(landscape);
    }
    Widget content() => switch (_panel) {
      PlayerPanel.more => _moreContent(),
      PlayerPanel.tracks => _tracksContent(),
      PlayerPanel.audio => _singleTrackContent(audio: true),
      PlayerPanel.subtitles => _singleTrackContent(audio: false),
      PlayerPanel.speed => _speedContent(),
      PlayerPanel.sleep => _sleepContent(),
      PlayerPanel.frame => _frameContent(),
      PlayerPanel.enhancement => _enhancementContent(),
      PlayerPanel.volumeLeveling => _volumeLevelingContent(),
      PlayerPanel.sync => _syncContent(),
      PlayerPanel.info => _infoContent(),
      PlayerPanel.help => _helpContent(),
      PlayerPanel.chapters => _chaptersContent(),
      PlayerPanel.episodes => _episodesContent(),
      PlayerPanel.titles => _titlesContent(),
      // Opened above, or never on phones. Without a default, a new panel that
      // is missing here does not compile.
      PlayerPanel.none ||
      PlayerPanel.settings ||
      PlayerPanel.alignment ||
      PlayerPanel.onlineSubtitles => _frameContent(),
    };
    var handleDrag = 0.0;
    final sheet = PlayerGlass(
      key: Key('panel-${_panel.name}'),
      radius: landscape
          ? const BorderRadius.all(Radius.circular(20))
          : const BorderRadius.vertical(top: Radius.circular(20)),
      padding: EdgeInsets.fromLTRB(
        12,
        landscape ? 12 : 8,
        12,
        12 + (landscape ? 0 : _insets.bottom),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!landscape)
            Semantics(
              button: true,
              label: l.close,
              child: GestureDetector(
                key: const Key('panel-handle'),
                behavior: HitTestBehavior.opaque,
                onTap: _closePanel,
                onVerticalDragStart: (_) => handleDrag = 0,
                onVerticalDragUpdate: (details) =>
                    handleDrag += details.delta.dy,
                onVerticalDragEnd: (details) {
                  if (handleDrag > 40 || (details.primaryVelocity ?? 0) > 300) {
                    _closePanel();
                  }
                },
                child: SizedBox(
                  height: 44,
                  child: Center(
                    child: Container(
                      width: 36,
                      height: 5,
                      decoration: BoxDecoration(
                        color: const Color(0x4DFFFFFF),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          Flexible(
            child: SingleChildScrollView(
              controller: _panel == PlayerPanel.help ? _helpScroll : null,
              // Panels show live values (position, read speed...).
              child: ValueListenableBuilder<PlayerSnapshot>(
                valueListenable: _backend,
                builder: (context, _, _) => content(),
              ),
            ),
          ),
        ],
      ),
    );
    final size = MediaQuery.sizeOf(context);
    return [
      Positioned.fill(
        child: _panelBarrier(
          closeButton: !landscape,
          color: const Color(0x59000000),
        ),
      ),
      if (landscape)
        Positioned(
          top: 16 + _insets.top,
          right: 16 + _insets.right,
          width: math.min(
            size.width * .48,
            _panel == PlayerPanel.tracks ? 480 : 320,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: size.height - _insets.top - _insets.bottom - 32,
            ),
            child: sheet,
          ),
        )
      else
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: size.height * 0.7),
            child: sheet,
          ),
        ),
    ];
  }

  Widget _moreContent() {
    final accent = PlayerStyle.accent(context);
    Widget quick(
      IconData icon,
      String label,
      VoidCallback? onTap, {
      String? value,
      bool on = false,
    }) => Expanded(
      child: Semantics(
        button: true,
        label: label,
        child: PlayerFocusRing(
          radius: 12,
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: onTap,
            child: Container(
              margin: const EdgeInsets.all(4),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: on
                    ? accent.withValues(alpha: 0.2)
                    : const Color(0x12FFFFFF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Icon(icon, size: 22, color: on ? accent : PlayerStyle.fg),
                  const SizedBox(height: 6),
                  Text(
                    label,
                    semanticsLabel: '',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 11.5),
                  ),
                  if (value != null)
                    Text(
                      value,
                      style: TextStyle(
                        fontSize: 10.5,
                        color: accent,
                        fontFeatures: PlayerStyle.tabular,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    final sleeping = _sleepAt != null || _sleepAtEnd;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            quick(
              AppIcons.speed,
              l.plSpeedShort,
              () => _openPanel(PlayerPanel.speed),
              value: _speed == 1 ? null : formatSpeed(_speed),
              on: _speed != 1,
            ),
            quick(
              AppIcons.sleep,
              l.plSleepShort,
              () => _openPanel(PlayerPanel.sleep),
              value: _sleepAt != null
                  ? formatTime(_sleepAt!.difference(widget.now()))
                  : _sleepAtEnd
                  ? l.plSleepEndOfItem
                  : null,
              on: sleeping,
            ),
            quick(AppIcons.lock, l.plLockShort, _lock),
            if (_backend.supportsSnapshot)
              quick(AppIcons.snapshot, l.plSnapshot, () {
                _closePanel();
                unawaited(_perform(PlayerAction.snapshot));
              }),
          ],
        ),
        _playbackSettingsContent(includeQuickActions: false),
      ],
    );
  }
}

/// Slide the knob to the right to unlock (design MG13). Screen readers get
/// a plain tap action instead.
class _SlideToUnlock extends StatefulWidget {
  const _SlideToUnlock({
    required this.label,
    required this.semanticLabel,
    required this.onUnlock,
  });
  final String label, semanticLabel;
  final VoidCallback onUnlock;
  @override
  State<_SlideToUnlock> createState() => _SlideToUnlockState();
}

class _SlideToUnlockState extends State<_SlideToUnlock> {
  static const _width = 260.0, _knob = 44.0;
  double _offset = 0;
  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: widget.semanticLabel,
    onTap: widget.onUnlock,
    excludeSemantics: true,
    child: PlayerGlass(
      key: const Key('slide-to-unlock'),
      width: _width,
      padding: const EdgeInsets.all(4),
      radius: BorderRadius.circular(26),
      child: SizedBox(
        height: _knob,
        child: Stack(
          children: [
            Center(
              child: Text(
                widget.label,
                style: const TextStyle(color: PlayerStyle.muted),
              ),
            ),
            const Positioned(
              right: 12,
              top: 0,
              bottom: 0,
              child: Icon(
                AppIcons.chevronsRight,
                size: 18,
                color: PlayerStyle.muted,
              ),
            ),
            Positioned(
              left: _offset,
              child: GestureDetector(
                key: const Key('unlock-knob'),
                onHorizontalDragUpdate: (details) => setState(
                  () => _offset = (_offset + details.delta.dx).clamp(
                    0,
                    _width - _knob - 10,
                  ),
                ),
                onHorizontalDragEnd: (_) {
                  if (_offset > (_width - _knob) * 0.7) {
                    widget.onUnlock();
                  } else {
                    setState(() => _offset = 0);
                  }
                },
                child: Container(
                  width: _knob,
                  height: _knob,
                  decoration: const BoxDecoration(
                    color: PlayerStyle.fg,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(AppIcons.lock, size: 20, color: Colors.black),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
