import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';

import '../settings/app_theme_controller.dart';
import '../settings/diagnostics_page.dart';
import '../../capabilities/diagnostics/system_health.dart';
import '../../core/app_platform.dart';
import '../../core/capabilities/media_chapter.dart';
import '../../core/capabilities/source_capability.dart' show ResourceRef;
import '../../capabilities/playback/adapters/player_assistant.dart';
import '../../capabilities/playback/adapters/player_engines.dart';
import '../../capabilities/playback/controllers/audio_track_controller.dart';
import '../../capabilities/playback/controllers/media_info_controller.dart';
import '../../capabilities/playback/controllers/media_preview_controller.dart';
import '../../capabilities/playback/controllers/playback_history.dart';
import '../../capabilities/playback/controllers/playback_tools_controller.dart';
import '../../capabilities/playback/controllers/player_controller.dart';
import '../../capabilities/playback/online_subtitle_context.dart';
import '../../capabilities/playback/playback_launcher.dart';
import '../../capabilities/playback/smooth_motion_model.dart';
import '../../platform/picture_in_picture/picture_in_picture_controller.dart';
import '../../platform/input/tvos_remote_input.dart';
import '../../platform/orientation/player_orientation_session.dart';
import '../../platform/photos/photo_library.dart';
import '../../capabilities/playback/controllers/subtitle_controller.dart';
import '../../capabilities/playback/models/audio_track_state.dart';
import '../../capabilities/playback/controllers/disc_controller.dart';
import '../../capabilities/playback/models/chapter_list.dart';
import '../../capabilities/playback/models/episode_queue.dart';
import '../../capabilities/playback/models/subtitle_language.dart';
import '../../capabilities/playback/models/subtitle_state.dart';
import '../../capabilities/playback/models/playback_intent.dart';
import '../../capabilities/playback/models/playback_tools_state.dart';
import 'state/desktop_chrome.dart';
import 'state/player_action.dart';
import 'state/player_osd.dart';
import '../../platform/orientation/player_orientation.dart';
import 'state/player_prefs.dart';
import '../../capabilities/playback/models/player_state.dart';
import 'state/player_ui_state.dart';
import 'state/seek_session.dart';
import 'state/tv_input_mode.dart';
import 'state/video_frame.dart';
import 'input/player_keymap.dart';
import 'input/remote_hold.dart';
import 'input/scroll_region.dart';
import 'input/tap_burst.dart';
import 'widgets/controls_top_marker.dart';
import 'widgets/player_theme.dart';
import 'widgets/player_picture_probe.dart';
import 'widgets/player_enhancement_row.dart';
import 'widgets/player_widgets.dart';
import 'widgets/media_preview_image.dart';
import 'widgets/player_search_list.dart';
import 'widgets/player_segmented_tabs.dart';
import 'widgets/online_subtitle_panel.dart';
import 'widgets/subtitle_alignment_panel.dart';
import 'widgets/player_skip_prompt.dart';
import 'widgets/player_notice.dart';
import 'widgets/player_strain_notice.dart';
import '../../platform/window/window_fullscreen.dart';
import '../../app/snapshot_tour.dart';
import '../../core/format/byte_size.dart';
import '../../l10n/generated/app_localizations.dart';

import 'package:shadcn_ui/shadcn_ui.dart';

import '../shared/components/forms/text_context_menu.dart';
import '../shared/foundations/theme/app_theme.dart';
import '../shared/foundations/theme/system_ui.dart';
import '../shared/adaptive/app_experience.dart';
import '../shared/adaptive/snapshot_navigation.dart';
import '../shared/adaptations/tv/tv_action.dart';
import '../shared/adaptations/tv/tv_traversal_policy.dart';
import '../shared/foundations/tokens/app_semantic_colors.dart';
import '../shared/foundations/tokens/app_motion.dart';
import '../shared/foundations/icons/app_icons.dart';

import 'package:flutter/services.dart';
import 'package:openplayx_media/openplayx_media.dart'
    show MacOSMpvBackend, MpvBackend, RoutedPlayerBackend, SubtitleStage;
import 'package:openplayx_playback/playback.dart';

import '../../data/analytics/analytics_service.dart';
import '../../data/analytics/failure_reason.dart';
import '../../data/analytics/fullscreen_analytics.dart';
import '../../data/files/local_media_picker.dart';
import '../../data/diagnostics/diagnostics_bootstrap.dart';
import '../../capabilities/sources/source_manager.dart';
import '../../capabilities/library/library_service.dart';
import '../../capabilities/subtitles/online_subtitle_store.dart';
import '../../capabilities/subtitles/opensubtitles_credentials.dart';
import '../../capabilities/subtitles/opensubtitles_service.dart';
import '../../capabilities/speech/recognized_subtitles.dart';
import '../shared/components/feedback/app_feedback.dart';

part 'player_actions.dart';
part 'widgets/player_chrome.dart';
part 'adaptations/desktop/player_desktop.dart';
part 'adaptations/mobile/player_mobile.dart';
part 'player_disc.dart';
part 'player_navigation.dart';
part 'player_panels.dart';
part 'player_alignment.dart';
part 'player_online_subtitles.dart';
part 'adaptations/tv/player_tv.dart';

/// iOS PiP plays in its own system window, so the host can leave the player
/// while it runs: [started] once the window is up, [restoring] when the user
/// asks for the full player back, [closed] when the window was dismissed.
enum PictureInPicturePhase { started, restoring, closed }

class PlayerPage extends StatefulWidget {
  const PlayerPage({
    super.key,
    this.backend,
    this.onExit,
    this.onFileSelected,
    this.showBack = true,
    this.pickMedia = pickLocalMedia,
    this.pickSubtitle = pickSubtitleFile,
    this.sourceManager,
    this.libraryService,
    this.active = true,
    this.prefs,
    this.fullscreen,
    this.pictureInPicture,
    this.controlsVisibility,
    this.onAssistantPressed,
    this.onPictureInPicture,
    this.onIntent,
    this.selectMedia,
    this.now = DateTime.now,
  });
  final VoidCallback? onExit;

  /// Whether the player is on screen. The app shell keeps the player mounted
  /// (offstage) while the user browses, so phone immersive mode follows this
  /// flag rather than the widget's lifetime.
  final bool active;
  final VoidCallback? onFileSelected;

  /// False in a dedicated player window, which is closed with its own
  /// window controls instead of navigating back.
  final bool showBack;
  final PlayerBackend? backend;
  final SourceManager? sourceManager;
  final LibraryService? libraryService;
  final Future<LocalMedia?> Function() pickMedia;
  final Future<Uri?> Function() pickSubtitle;

  /// Replaces the settings of this device, see [AppThemeController.playerPrefs].
  final PlayerPrefs? prefs;
  final WindowFullscreen? fullscreen;
  final PictureInPictureController? pictureInPicture;

  /// Optional shared visibility for controls drawn by the host. The host owns
  /// and disposes this notifier when supplied.
  final ValueNotifier<bool>? controlsVisibility;

  /// Optional assistant action in the mobile top bar, after playback settings.
  final VoidCallback? onAssistantPressed;

  /// iOS only: system PiP transitions the host may follow (Android PiP shows
  /// this activity itself, so the player has to stay on screen there).
  final ValueChanged<PictureInPicturePhase>? onPictureInPicture;

  /// Observes interactions (tests, diagnostics); unset by default.
  final PlaybackIntentObserver? onIntent;

  /// Opens other media for this player; by default through [sourceManager].
  final MediaSelector? selectMedia;

  /// Clock of the seek, sleep and multi-touch deadlines; tests pass a
  /// virtual one.
  final DateTime Function() now;
  @override
  State<PlayerPage> createState() => PlayerPageState();
}

class PlayerPageState extends State<PlayerPage> with WidgetsBindingObserver {
  AppLocalizations get l => AppLocalizations.of(context);
  // Read first by initState, which cannot depend on the settings yet.
  late PlayerPrefs _prefs =
      widget.prefs ??
      context
          .getInheritedWidgetOfExactType<AppAppearance>()
          ?.notifier
          ?.playerPrefs ??
      const PlayerPrefs();

  /// Shortcuts; only those of the desktop can be changed.
  PlayerKeymap _keymap = PlayerKeymap.standard;

  /// Takes over changed preferences, also while media plays. What is under
  /// way (a drag, a boost, a held key) ends as it began.
  void _syncPrefs() {
    if (_desktop) {
      _keymap =
          AppAppearance.maybeOf(context)?.playerKeymap ?? PlayerKeymap.standard;
    }
    final old = _prefs;
    _prefs =
        widget.prefs ??
        AppAppearance.maybeOf(context)?.playerPrefs ??
        const PlayerPrefs();
    if (identical(_prefs, old)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_mobileDisplay && old.swipeGestures && !_prefs.swipeGestures) {
        // Nothing else in the player could undo what they changed.
        setState(() => _brightness = 1);
        final volume = _tools.volume;
        if (volume > 0 && volume < 100) unawaited(_tools.setVolume(100));
      }
      if (old.normalizeLoudness != _prefs.normalizeLoudness) {
        unawaited(
          _adjust(
            () => setPlaybackLoudnessNormalization(
              _backend,
              _prefs.normalizeLoudness,
            ),
          ),
        );
      }
      if (old.volumeLeveling != _prefs.volumeLeveling) {
        _applyVolumeLeveling(_prefs.volumeLeveling);
      }
      _syncChromeMode();
      _scheduleHide();
    });
  }

  late final PlayerBackend _backend;
  final _videoSize = ValueNotifier<Size?>(null);
  final _pictureKind = ValueNotifier(PlayerPictureKind.none);
  void _syncVideoSize() {
    final size = _backend.value.videoSize;
    if (_videoSize.value != size) _videoSize.value = size;
  }

  late final SourceManager _sources;
  late final WindowFullscreen _window;
  late final _fullscreenReports = FullscreenAnalytics(
    playbackId: () => _player.playbackId,
  );
  late final PictureInPictureController _pip;
  bool _appAway = false;

  /// Phones and televisions pause when the user leaves the app, unless picture
  /// in picture goes on. Desktop windows report "hidden" when minimised or
  /// covered by another window; like VLC they keep playing.
  bool get _pausesAway => _appAway && !_desktop && !_pip.keepsPlaying;
  bool _changingPip = false;
  bool get _pipVideoOnly => _mobileDisplay && _pip.keepsPlaying;
  bool get _canPictureInPicture =>
      _pip.supported &&
      (!_mobileDisplay ||
          !_pip.requiresVideoHandle ||
          _backend.supportsPictureInPictureOutput);

  /// Leaving the app while a video plays enters PiP on its own.
  bool get _autoEnters =>
      mounted &&
      _mobileDisplay &&
      _canPictureInPicture &&
      widget.active &&
      // iOS gets ready again once the window is gone.
      !(_pip.requiresVideoHandle && (_pip.active || _pip.restoring)) &&
      _backend.value.status == PlaybackStatus.playing;

  Future<void> _syncAutoEnter() async {
    if (!mounted || !_pip.supportsAutoEnter) return;
    int? handle;
    if (_autoEnters && _pip.requiresVideoHandle) {
      handle = await _backend.pictureInPictureHandle();
      if (!mounted) return;
    }
    // Asked again: playback may have stopped meanwhile.
    await _pip.setAutoEnter(
      enabled: _autoEnters && (handle != null || !_pip.requiresVideoHandle),
      aspectRatio: _pipAspectRatio,
      handle: handle,
    );
  }

  /// Shape of the picture in the small window. Android shows the page itself
  /// there, so a picture turned on its side needs an upright window; iOS shows
  /// the unturned output of the player.
  double get _pipAspectRatio {
    final size = _backend.value.videoSize;
    if (size == null || size.isEmpty) return 16 / 9;
    return _mobileDisplay &&
            !_pip.requiresVideoHandle &&
            _videoQuarterTurns.isOdd
        ? size.height / size.width
        : size.width / size.height;
  }

  bool _pipWasActive = false;

  void _reportPip() {
    final callback = widget.onPictureInPicture;
    final was = _pipWasActive;
    _pipWasActive = _pip.active;
    if (!was && _pip.active) _reportPipStart(null);
    if (callback == null || !_mobileDisplay || !_pip.requiresVideoHandle) {
      return;
    }
    if (!was && _pip.active) {
      callback(PictureInPicturePhase.started);
    } else if (was && _pip.restoring) {
      callback(PictureInPicturePhase.restoring);
    } else if (was && !_pip.keepsPlaying) {
      callback(PictureInPicturePhase.closed);
    }
  }

  /// Also covers Android entering it by itself on Home.
  void _reportPipStart(Object? error) => unawaited(
    AnalyticsService.instance.capture('picture_in_picture_started', {
      'playback_id': ?_player.playbackId,
      ...taskOutcome(error),
    }),
  );

  void _pipChanged() {
    if (!mounted) return;
    _recordViewLifecycle('picture_in_picture_changed');
    _reportPip();
    unawaited(_syncAutoEnter());
    if (_pip.active || _pip.keepsPlaying) _cancelSeek();
    if (!_appAway && _pip.restoring) {
      _pip.completeRestore();
      return;
    }
    _player.setBackground(_pausesAway);
    setState(() {});
    _syncChromeMode();
    if (!_pip.keepsPlaying) _showControls();
  }

  Future<void> _togglePictureInPicture() async {
    if (_changingPip || !_enabled) return;
    _changingPip = true;
    try {
      if (_pip.active) {
        await _pip.exit();
      } else {
        _cancelSeek();
        _closePanel();
        final ratio = _pipAspectRatio;
        final handle = _mobileDisplay && _pip.requiresVideoHandle
            ? await _backend.pictureInPictureHandle()
            : null;
        if (!mounted) return;
        _pip.prepare();
        await WidgetsBinding.instance.endOfFrame;
        if (!mounted) return;
        if (!widget.active || _closing) {
          // Left meanwhile: the small window would show the library.
          _pip.cancelPrepare();
          return;
        }
        await _pip.enter(aspectRatio: ratio, handle: handle);
      }
    } catch (error, stack) {
      debugPrint('Picture in picture failed: $error\n$stack');
      _reportPipStart(error);
      if (mounted) {
        showAppToast(
          context,
          l.plPictureInPictureFailed,
          kind: FeedbackKind.error,
        );
      }
    } finally {
      if (mounted) setState(() => _changingPip = false);
    }
  }

  Widget _pictureInPictureButton({double size = 40}) => PlayerIconButton(
    size: size,
    tooltip: _pip.active ? l.plExitPictureInPicture : l.plPictureInPicture,
    icon: _pip.active
        ? AppIcons.exitPictureInPicture
        : AppIcons.pictureInPicture,
    active: _pip.active,
    onPressed: _enabled && !_changingPip
        ? () => unawaited(_togglePictureInPicture())
        : null,
  );
  late final PlayerController _player;
  @visibleForTesting
  PlayerController get controller => _player;
  late final Listenable _playerListeners;
  late final PlayerAssistant _assistant;
  PlayerState get _playerState => _player.state;
  PlaybackHistory get _history => _player.history;
  PlaybackToolsController get _tools => _player.tools;
  AudioTrackController get _audio => _player.audio;
  SubtitleController get _subtitles => _player.subtitles;
  MediaInfoController get _info => _player.info;
  MediaPreviewController get _previews => _player.previews;
  String? get _name => _playerState.name;
  PlayerError? get _error => _playerState.error;
  bool get _busy => _playerState.busy;
  bool get _loading => _busy || _backend.value.status == PlaybackStatus.opening;
  bool get _closing => _playerState.closing;
  PlayerMediaInfo? get _mediaInfo => _info.state.info;
  PlayerStats? get _stats => _info.state.stats;

  // Scraped/edited library title, preferred over the file name in the header.
  String? _displayTitle;
  Timer? _hideTimer;

  /// The position being previewed by a drag or the TV timeline.
  late final _seek = SeekPreview(
    generation: () => _player.mediaEpoch,
    canSeek: () => _seekable,
    duration: () => _backend.value.duration,
    onPreview: (target) =>
        _tools.onIntent?.call(PlaybackIntentKind.seekPreview, target: target),
    onCommit: (target) {
      // The controls stay until the seek command is done.
      _hideTimer?.cancel();
      unawaited(_seekAbsolute(target).whenComplete(_scheduleHide));
    },
    onCancel: () => _tools.onIntent?.call(PlaybackIntentKind.seekCancel),
    onChanged: () {
      if (!mounted) return;
      _wantPicture(previewTarget);
      _syncPrecise();
      setState(() {});
      _scheduleHide();
    },
    // Does nothing where there is no haptic feedback; the text is there too.
    onSnap: () => unawaited(HapticFeedback.selectionClick()),
  );

  /// The open precise preview.
  SeekSession? get _precise {
    final session = _seek.current;
    return session?.range == null ? null : session;
  }

  /// Whether it stays open without a finger, with buttons that end it.
  bool get _preciseKept => _precise?.kept ?? false;

  bool _wasPrecise = false;
  DateTime? _preciseSwitchedAt;

  /// The button that opens a precise preview and then confirms it, and the
  /// one that discards it.
  final _preciseFocus = FocusNode(debugLabel: 'player-precise');
  final _discardFocus = FocusNode(debugLabel: 'player-precise-discard');

  /// Whether a tap may still be the second half of the one that opened or
  /// closed the precise preview, whose buttons share their places with others.
  bool get _preciseJustSwitched {
    final at = _preciseSwitchedAt;
    return at != null &&
        widget.now().difference(at).abs() < const Duration(milliseconds: 400);
  }

  /// Whether a button opens the precise preview. Others drag up from the
  /// timeline, or use the key or the menu; a screen reader needs the button.
  bool get _offersPrecise => MediaQuery.accessibleNavigationOf(context);

  void _syncPrecise() {
    final precise = _preciseKept;
    if (precise == _wasPrecise) return;
    _wasPrecise = precise;
    _preciseSwitchedAt = widget.now();
    if (!precise && (_discardFocus.hasFocus || _preciseFocus.hasFocus)) {
      (_seekable && _offersPrecise ? _preciseFocus : _playerFocus)
          .requestFocus();
    }
  }

  /// Zooms in on the preview, or on the position without one. A seek that is
  /// still on its way counts as arrived: discarding leaves it alone.
  void _openPrecise() {
    if (!_seekable || _precise != null || _preciseJustSwitched) return;
    if (!_edgeControls) _showControls();
    (_seek.current ?? _seek.begin(_position))?.keep();
  }

  /// Confirms the preview once.
  void _confirmSeek() {
    final session = _seek.current;
    if (session == null ||
        _preciseJustSwitched && session.target == session.origin) {
      return;
    }
    session.commit();
  }

  /// Something took the current drag away. An open precise preview stays, as
  /// nothing but its button submits it.
  void _interruptSeek() {
    if (_preciseKept) {
      _dropInput();
      _seek.current?.interrupt();
    } else {
      _cancelSeek();
    }
  }

  /// The time that a drag, the timeline or its keys preview now.
  @visibleForTesting
  Duration? get previewTarget => _seek.current?.target;

  bool get _picturesAllowed =>
      _previews.grid != null &&
      _seekable &&
      _panel == PlayerPanel.none &&
      _openPanels == 0 &&
      !_appAway &&
      !_pip.active &&
      !_pip.keepsPlaying;

  /// Loads the thumbnail of [time], or none.
  void _wantPicture(Duration? time) => time != null && _picturesAllowed
      ? _previews.request(time)
      : _previews.cancel();

  /// Largest size of a thumbnail within [bounds], null when it would be too
  /// small to be of use or is not shown now.
  Size? _pictureSize(Size bounds) {
    final grid = _previews.grid;
    if (grid == null || !_picturesAllowed) return null;
    final wide = _precise == null ? 1.0 : MediaPreviewStrip.widths;
    final size = applyBoxFit(
      BoxFit.contain,
      Size(grid.width * wide, grid.height.toDouble()),
      Size(bounds.width * wide, bounds.height),
    ).destination;
    return size.shortestSide < 40 ? null : size;
  }

  /// The picture of [time] in [size]. A precise preview has smaller ones of
  /// the times before and after it, as far as they are loaded.
  Widget? _picture(Duration time, Size size) {
    final frame = _previews.frameAt(time);
    if (_precise == null) {
      return frame == null
          ? null
          : MediaPreviewImage(
              key: const Key('seek-preview-image'),
              frame: frame,
              size: size,
            );
    }
    final step = _previews.grid!.interval;
    return MediaPreviewStrip(
      size: size,
      before: time < step ? null : _previews.frameAt(time - step),
      frame: frame,
      after: time + step > _backend.value.duration
          ? null
          : _previews.frameAt(time + step),
    );
  }

  /// Whether the overlay controls are shown; the shell fades the assistant
  /// button with them. On the desktop this means all of them: a bar that
  /// [DesktopControlsMode.edge] shows alone does not count, see
  /// [desktopLayers].
  late final controlsVisibility =
      widget.controlsVisibility ?? ValueNotifier(true);
  bool get _controlsVisible => controlsVisibility.value;
  set _controlsVisible(bool value) {
    controlsVisibility.value = value;
    if (value) _openedBare = false;
  }

  /// The controls were hidden for media that opens, which is not a fade: the
  /// player would begin with a glimpse of them.
  bool _openedBare = false;
  Duration get _controlsFade => _openedBare
      ? Duration.zero
      : AppMotion.duration(context, AppMotion.controls);
  bool _pointerDown = false;

  /// Desktop: the last press came while another pointer was down.
  bool _severalPointers = false;

  /// Right-click menu of the desktop video, except on Windows.
  final _contextMenu = ShadContextMenuController();
  bool _windowsMenuOpen = false;
  bool _hoveringControls = false;
  final _desktopChrome = _DesktopChrome();

  /// The desktop controls on screen.
  @visibleForTesting
  Set<ChromeLayer> get desktopLayers => _desktopLayers;
  int _openPanels = 0;

  /// Whether another page, such as the assistant, lies over the player.
  bool _covered = false;
  bool _locked = false;
  double _brightness = 1;
  PlaybackToolsState get _toolsState => _tools.state;
  double get _speed => _toolsState.speed;
  bool get _boosting => _toolsState.boosting;
  AbLoop get _ab => _toolsState.ab;
  DateTime? get _sleepAt => _toolsState.sleepAt;
  bool get _sleepAtEnd => _toolsState.sleepAtEnd;
  bool get _repeatOne => _toolsState.repeatOne;
  Duration get _position => _tools.position;
  AudioTrackState get _audioState => _audio.state;
  SubtitleState get _subtitleState => _subtitles.state;

  /// Has the focus whenever no control was given it with Tab: presses of a
  /// pointer, closed panels, menus and dialogs, and hidden controls all hand
  /// it back, so that shortcuts work and the controls can leave.
  final _playerFocus = FocusNode(debugLabel: 'player-keyboard');

  /// The timeline outside TV, and the preview its keys made.
  final _timelineFocus = FocusNode(debugLabel: 'player-timeline');
  SeekSession? _timelinePreview;

  /// The control that opened the last panel by keyboard; the next Tab
  /// continues there.
  FocusNode? _panelTrigger;
  final _helpScroll = ScrollController();

  /// Text that filters the list of the open panel.
  final _listSearch = TextEditingController();
  final _tvFocus = <String, FocusNode>{
    for (final key in [
      'back',
      'seek',
      'play',
      'rewind',
      'forward',
      'episodes',
      'audio',
      'subtitles',
      'speed',
      'assistant',
      'more',
      'retry',
    ])
      key: FocusNode(debugLabel: 'tv-player-$key'),
  };
  final _skipKey = GlobalKey();
  final _skipFocus = FocusNode(debugLabel: 'player-skip');
  final _strainFocus = FocusNode(debugLabel: 'player-strain');
  Timer? _strainHide;

  /// The notice goes away by itself, but not from under the focus.
  static const _strainHold = Duration(seconds: 20);

  /// Of the buttons of the notice about the enhancement layer.
  final _layerFocus = FocusNode(
    debugLabel: 'player-layer',
    canRequestFocus: false,
    skipTraversal: true,
  );
  Timer? _layerHide;

  /// The media whose notice was decided on, shown or not.
  int? _layerMedia;
  bool _layerShown = false;
  final _tvPanelScope = FocusScopeNode(
    debugLabel: 'tv-player-panel',
    traversalEdgeBehavior: TraversalEdgeBehavior.closedLoop,
    directionalTraversalEdgeBehavior: TraversalEdgeBehavior.closedLoop,
  );
  FocusNode? _tvPanelReturn;

  /// The panels the open one was reached through. Back returns to the last of
  /// them, to the row of [_tvPanelLeft].
  final _tvPanelPath = <PlayerPanel>[];
  PlayerPanel? _tvPanelLeft;

  /// The open online subtitle search. It owns its transport, so it is built
  /// once and not again with every playback update.
  Widget? _tvOnlineSubtitles;

  /// A key was pressed in the open panel: its focus is the viewer's now.
  bool _tvPanelTouched = false;

  /// What [_TvPlayer._tvSettlePanel] focused in the open panel.
  FocusNode? _tvPanelPlaced;
  final _tvErrorScope = FocusScopeNode(
    debugLabel: 'player-error',
    traversalEdgeBehavior: TraversalEdgeBehavior.closedLoop,
    directionalTraversalEdgeBehavior: TraversalEdgeBehavior.closedLoop,
  );

  /// The remote key that is down. A press on the bare video claims it, so
  /// its repeats do not reach the controls that the press brought up.
  final _tvHold = RemoteHold();

  /// The viewer moves through the controls, rather than having them shown.
  bool _tvNavigating = false;

  /// Runs for a moment after the controls left by themselves.
  Timer? _tvJustHidden;

  /// The last play or pause from a media key; see [_TvPlayer._tvPlayPause].
  ({LogicalKeyboardKey key, DateTime at})? _tvPlayKey;

  /// Who gets the remote's keys now. A focused control without the overlay is
  /// the retry button of a failed seek or the skip prompt.
  @visibleForTesting
  TvInputMode get tvInputMode => _tvMode();

  /// A screen reader or the like is on. Nothing tells which control it is at,
  /// so the controls that are shown stay.
  bool _screenReader = false;

  // ---- Design v0.2 state -------------------------------------------------
  PlayerPanel _panel = PlayerPanel.none;
  SettingsTab _settingsTab = SettingsTab.picture;
  bool _showRemaining = false;
  final _tracksButtonKey = GlobalKey();
  final _audioButtonKey = GlobalKey();
  final _subtitlesButtonKey = GlobalKey();
  final _speedButtonKey = GlobalKey();
  final _chaptersButtonKey = GlobalKey();
  final _titlesButtonKey = GlobalKey();

  /// The box the picture fills.
  final _pictureKey = GlobalKey();
  final _episodesButtonKey = GlobalKey();
  bool _fullscreen = false;
  bool _statsOverlay = false;
  bool _advancedTools = false;
  VideoFrameSettings _frame = const VideoFrameSettings();
  bool _invertCompositedVideo = false;
  bool _changingColorInversion = false;
  Timer? _clockTimer;
  final _osd = PlayerOsdController();
  int _osdMedia = 0;
  final _gestures = _MobileGestures();

  /// Taps on the video of phones.
  late final _taps = TapBurst(
    now: widget.now,
    window: () => _prefs.tapBurstWindow,
    onSingle: _onSingleTap,
    onCenter: _togglePlayback,
    onSide: _onSideTap,
  );
  Timer? _unlockTimer;
  bool _showUnlock = false;

  // dispose also restores native state, after ancestor lookups become unsafe.
  late final AppInteraction _interaction = AppExperience.interactionOf(context);
  bool get _television => _interaction == AppInteraction.tv;
  bool get _desktop => _interaction == AppInteraction.desktop;

  bool get _mobileDisplay => _interaction == AppInteraction.mobile;

  void _togglePlayback() {
    if (!_enabled) return;
    _endBoost();
    _tools.playToggled();
    unawaited(
      _command(
        _backend.value.status == PlaybackStatus.playing
            ? _backend.pause
            : _backend.play,
      ),
    );
  }

  final _orientationSession = PlayerOrientationSession();
  StreamSubscription<dynamic>? _deviceOrientationSubscription;
  bool _followSystemOrientation = true;

  /// Last subtitle size given to the player.
  double _subtitleScale = 1;
  PlayerEnhancement _enhancement = PlayerEnhancement.off;
  bool _highlights = false;
  late PlayerVolumeLeveling _volumeLeveling = _prefs.volumeLeveling;

  /// Without [AppAppearance], which otherwise keeps the choice.
  bool _smoothMotionChosen = false;
  final _smoothMotionModel = SmoothMotionModel.instance;
  String? _smoothMotionPath;

  /// As last shown; the support is only asked once the settings need it.
  (bool?, PlayerSmoothMotion) _smoothMotionShown = (
    null,
    PlayerSmoothMotion.off,
  );
  PlayerScreenOrientation get _currentOrientation =>
      MediaQuery.orientationOf(context) == Orientation.landscape
      ? PlayerScreenOrientation.landscape
      : PlayerScreenOrientation.portrait;
  PlayerScreenOrientation get _targetOrientation =>
      _currentOrientation == PlayerScreenOrientation.portrait
      ? PlayerScreenOrientation.landscape
      : PlayerScreenOrientation.portrait;
  String get _rotateLabel =>
      _targetOrientation == PlayerScreenOrientation.landscape
      ? l.plSwitchToLandscape
      : l.plSwitchToPortrait;

  Future<void> _toggleOrientation() async {
    if (!_enabled || _changingDisplay) return;
    final target = _targetOrientation;
    setState(() => _changingDisplay = true);
    try {
      await _adjust(() => _orientationSession.choose(target));
    } finally {
      if (mounted) setState(() => _changingDisplay = false);
    }
  }

  int _videoQuarterTurns = 0;
  bool _changingDisplay = false;

  /// Turns the picture alone; [_toggleOrientation] turns the whole screen.
  void _rotateVideo(int quarterTurns) {
    setState(() => _videoQuarterTurns = quarterTurns);
    unawaited(_syncAutoEnter());
  }

  bool get _enabled => _player.canControlMedia && !_locked;

  bool get _seekable {
    final value = _backend.value;
    return _enabled && value.canSeek && value.duration > Duration.zero;
  }

  Future<bool> _adjust(Future<void> Function() action) async {
    try {
      await action();
      return true;
    } catch (error, stack) {
      debugPrint('Player adjustment failed: $error\n$stack');
      if (mounted) {
        if (_osdAllowed) {
          _flash(
            AppIcons.error,
            l.adjustFailed,
            kind: OsdKind.error,
            hold: PlayerOsdController.errorHold,
          );
        } else {
          showAppToast(context, l.adjustFailed, kind: FeedbackKind.error);
        }
      }
      return false;
    }
  }

  Future<void> _setSpeed(double speed) async {
    final since = _osd.generation;
    final applied = await _tools.setSpeed(speed);
    if (applied != null) {
      _flash(
        AppIcons.speed,
        formatSpeed(applied),
        kind: OsdKind.speed,
        since: since,
      );
    }
  }

  /// Plays faster until [_endBoost], which every layer above the bare video
  /// calls through [_cancelSeek]. False when that is not possible now.
  bool _startBoost() {
    if (!_prefs.holdToBoost ||
        !widget.active ||
        _panel != PlayerPanel.none ||
        _openPanels > 0 ||
        _menuOpen ||
        _pipVideoOnly ||
        _seek.current != null ||
        !_tools.startBoost()) {
      return false;
    }
    _hideTimer?.cancel();
    unawaited(HapticFeedback.selectionClick());
    return true;
  }

  /// Swipe up during a long press keeps the boost speed (design MG10).
  void _lockBoost() {
    final speed = _tools.lockBoost();
    if (speed == null) return;
    unawaited(HapticFeedback.mediumImpact());
    _flash(
      AppIcons.speed,
      l.plSpeedLocked(formatSpeed(speed)),
      kind: OsdKind.speed,
    );
    _scheduleHide();
  }

  void _endBoost() {
    if (_tools.endBoost()) _scheduleHide();
  }

  /// Every absolute seek of the user; shows the target until it is reached.
  /// [label] names what begins there.
  Future<void> _seekAbsolute(Duration target, {String? label}) {
    // Another way to seek, such as a skip prompt, replaces it.
    _precise?.cancel();
    if (_seekable && _osdAllowed) {
      final end = _backend.value.duration;
      if (target > end) target = end;
      if (target.isNegative) target = Duration.zero;
      _osd.seek(target, label: label);
    }
    return _tools.seekAbsolute(target);
  }

  /// Submits the seek that failed or timed out again.
  void _retrySeek() {
    if (_enabled) unawaited(_tools.retrySeek());
  }

  /// Drops the seek preview, if any, and a held speed before something else
  /// takes over. True when there was a preview. The
  /// finger that made it stays without effect until it is lifted, and so does
  /// a held remote key. A burst of taps is over.
  bool _cancelSeek() {
    _dropInput();
    _previews.cancel();
    return _seek.cancel();
  }

  void _dropInput() {
    _taps.reset();
    _gestures.dragStart = null;
    _tvHold.cancel();
    _endBoost();
  }

  /// Relative seek with OSD feedback; clamps to the media.
  void _jump(Duration delta, {bool touch = false}) {
    if (!_seekable) return;
    _precise?.cancel();
    final from = _position, end = _backend.value.duration;
    var target = from + delta;
    if (target > end) target = end;
    if (target.isNegative) target = Duration.zero;
    final forward = !delta.isNegative;
    // A position past the reported end must not turn a jump around.
    if ((target - from).isNegative == forward) target = from;
    if (_osdAllowed) {
      _osd.jump(
        moved: target - from,
        target: target,
        forward: forward,
        touch: touch,
      );
    }
    // At its end, ended media has nowhere to go; a seek would restart it.
    if (target == from && _backend.value.status == PlaybackStatus.ended) {
      return;
    }
    unawaited(_tools.seekAbsolute(target));
  }

  void _seekTo(Duration position) {
    if (!_seekable) return;
    unawaited(_seekAbsolute(position));
  }

  Future<void> _setVolume(int volume) async {
    final since = _osd.generation;
    final applied = await _tools.setVolume(volume);
    if (applied != null) _flashVolume(applied, since: since);
  }

  Future<void> _toggleMute() async {
    final since = _osd.generation;
    final next = await _tools.toggleMute();
    if (next != null) {
      _flashVolume(next, text: next == 0 ? l.plMuted : null, since: since);
    }
  }

  void _flashVolume(int volume, {String? text, required int since}) => _flash(
    volume == 0 ? AppIcons.muted : AppIcons.volume,
    text ?? '$volume%',
    kind: OsdKind.volume,
    level: volume / 100,
    since: since,
  );

  Future<void> _setAudioDelay(Duration delay) async {
    final since = _osd.generation;
    if (await _audio.setDelay(delay) && mounted) {
      _flash(
        AppIcons.audio,
        '${l.plAudioDelay} ${formatDelay(delay)}',
        since: since,
      );
    }
  }

  /// Saves the size for this device; [didChangeDependencies] applies it.
  void _setSubtitleScale(double scale) {
    final preferences = AppAppearance.maybeOf(context);
    if (preferences != null) {
      unawaited(preferences.setSubtitleScale(scale));
    } else {
      setState(() => _subtitleScale = scale);
      unawaited(_adjust(() => _backend.setSubtitleScale(scale)));
    }
    _flash(
      AppIcons.captions,
      '${l.subtitleSize} ${formatSubtitleScale(scale)}',
    );
  }

  /// Saves the choice for this device. Choosing a mode the device was too slow
  /// for, also the same one again, gives it another try.
  void _setEnhancement(PlayerEnhancement mode) {
    final preferences = AppAppearance.maybeOf(context);
    if (preferences != null) unawaited(preferences.setVideoEnhancement(mode));
    unawaited(() async {
      await _applyEnhancement(mode);
      if (!mounted ||
          mode != _enhancement ||
          _backend.enhancementLimit != PlayerEnhancementLimit.tooSlow) {
        return;
      }
      await _adjust(_backend.retryEnhancement);
      if (mounted) setState(() {});
    }());
  }

  /// What the panel shows of the engine.
  Object? _enhancementShown;
  Map<String, PlayerEnhancement> _enhancementLimits = const {};

  void _syncEnhancement() {
    if (!mounted) return;
    final limits = _backend.enhancementLimits;
    if (!mapEquals(limits, _enhancementLimits)) {
      final lowered = limits.entries.any((limit) {
        final before = _enhancementLimits[limit.key];
        return before == null || limit.value.index < before.index;
      });
      _enhancementLimits = limits;
      if (AppAppearance.maybeOf(context) case final preferences?) {
        unawaited(preferences.setEnhancementLimits(limits));
      }
      _enhancementLowered = lowered;
    }
    final now = (
      _backend.supportsEnhancement,
      _backend.enhancementAvailable,
      _backend.activeEnhancement,
      _backend.enhancementLimit,
    );
    if (now == _enhancementShown) return;
    setState(() => _enhancementShown = now);
    // The lighter mode is in use now.
    if (!_enhancementLowered ||
        _backend.enhancementLimit != PlayerEnhancementLimit.tooSlow) {
      return;
    }
    _enhancementLowered = false;
    final active = _backend.activeEnhancement;
    _flash(
      AppIcons.enhancement,
      active == PlayerEnhancement.off
          ? l.plEnhancementLoweredOff
          : l.plEnhancementLowered(_enhancementLabel(active)),
      hold: const Duration(milliseconds: 2500),
    );
  }

  bool _enhancementLowered = false;

  void _setHighlights(bool enabled) {
    final preferences = AppAppearance.maybeOf(context);
    if (preferences != null) {
      unawaited(preferences.setVideoHighlights(enabled));
    } else {
      _applyHighlights(enabled);
      setState(() {});
    }
  }

  void _applyHighlights(bool enabled) {
    if (enabled == _highlights) return;
    _highlights = enabled;
    unawaited(_adjust(() => _backend.setHighlights(enabled)));
  }

  void _setVolumeLeveling(PlayerVolumeLeveling mode) {
    if (!_backend.supportsVolumeLeveling) return;
    final preferences = AppAppearance.maybeOf(context);
    if (preferences != null) {
      unawaited(
        preferences.setPlayerPrefs(
          preferences.playerPrefs.copyWith(volumeLeveling: mode),
        ),
      );
    }
    _applyVolumeLeveling(mode);
    setState(() {});
    _flash(
      AppIcons.audio,
      '${l.plVolumeLeveling} · ${_volumeLevelingLabel(mode)}',
    );
  }

  void _applyVolumeLeveling(PlayerVolumeLeveling mode) {
    if (mode == _volumeLeveling) return;
    _volumeLeveling = mode;
    unawaited(
      _adjust(() => _backend.setVolumeLeveling(mode)).then((_) {
        if (mounted) setState(() {});
      }),
    );
  }

  bool get _supportsSmoothMotion {
    final supported = _backend.supportsSmoothMotion;
    _smoothMotionShown = (supported, _backend.smoothMotion);
    return supported;
  }

  /// On only with the model, which may have been removed in the settings.
  bool get _smoothMotion => _smoothMotionPath != null;

  void _applySmoothMotion() {
    final chosen =
        AppAppearance.maybeOf(context)?.smoothMotion ?? _smoothMotionChosen;
    final path = chosen ? _smoothMotionModel.path : null;
    if (path == _smoothMotionPath) return;
    _smoothMotionPath = path;
    unawaited(_adjust(() => _backend.setSmoothMotion(path)));
  }

  void _smoothMotionModelChanged() {
    if (mounted) setState(_applySmoothMotion);
  }

  void _syncSmoothMotion() {
    final (supported, status) = _smoothMotionShown;
    final now = (
      supported == null ? null : _backend.supportsSmoothMotion,
      _backend.smoothMotion,
    );
    if (now == (supported, status) || !mounted) return;
    setState(() => _smoothMotionShown = now);
  }

  Future<void> _toggleSmoothMotion() async {
    final model = _smoothMotionModel;
    if (model.progress != null) return model.cancel();
    final preferences = AppAppearance.maybeOf(context);
    void choose(bool on) {
      unawaited(
        AnalyticsService.instance.capture('smooth_motion_changed', {
          'playback_id': ?_player.playbackId,
          'smooth_motion': on,
        }),
      );
      if (preferences != null) {
        unawaited(preferences.setSmoothMotion(on));
      } else if (mounted) {
        setState(() {
          _smoothMotionChosen = on;
          _applySmoothMotion();
        });
      }
    }

    if (_smoothMotion) return choose(false);
    if (model.path == null) {
      _panelOpened();
      final bool confirmed;
      try {
        confirmed = await _confirmSmoothMotionDownload(model.bytes);
      } finally {
        _panelClosed();
      }
      if (!confirmed) return;
      final timer = Stopwatch()..start();
      void report(Object? error, {bool cancelled = false}) => unawaited(
        AnalyticsService.instance.capture('smooth_motion_download_completed', {
          ...taskOutcome(error, cancelled: cancelled),
          'duration_ms': timer.elapsedMilliseconds,
        }),
      );
      try {
        await model.download();
        report(null);
      } on SmoothMotionCancelled {
        report(null, cancelled: true);
        return;
      } catch (error) {
        report(error);
        debugPrint('Smooth motion model: $error');
        if (mounted) {
          showAppToast(
            context,
            l.asrModelDownloadFailed,
            kind: FeedbackKind.error,
          );
        }
        return;
      }
    }
    choose(true);
  }

  Future<bool> _confirmSmoothMotionDownload(int bytes) async =>
      await showShadDialog<bool>(
        context: context,
        builder: (context) => PlayerTheme(
          child: ShadDialog(
            title: Text(l.plSmoothMotionDownload),
            description: Text(
              l.plSmoothMotionDownloadMessage(
                formatBytes(bytes, locale: l.localeName),
              ),
            ),
            actions: [
              PlayerFocusRing(
                radius: 8,
                child: ShadButton.outline(
                  onPressed: () => Navigator.pop(context, false),
                  child: Text(l.cancel),
                ),
              ),
              PlayerFocusRing(
                radius: 8,
                child: ShadButton(
                  key: const Key('smooth-motion-download'),
                  autofocus: true,
                  onPressed: () => Navigator.pop(context, true),
                  child: Text(l.plSmoothMotionDownloadConfirm),
                ),
              ),
            ],
          ),
        ),
      ) ??
      false;

  Future<void> _applyEnhancement(PlayerEnhancement mode) async {
    if (mode == _enhancement) return;
    _enhancement = mode;
    await _adjust(() => _backend.setEnhancement(mode));
    // What the video really gets shows in the settings.
    if (mounted) setState(() {});
  }

  Future<void> _setSubtitleDelay(Duration delay) async {
    final since = _osd.generation;
    if (await _subtitles.setDelay(delay) && mounted) {
      _flash(
        AppIcons.captions,
        '${l.plSubtitleDelay} ${formatDelay(delay)}',
        since: since,
      );
    }
  }

  void _setFrame(VideoFrameSettings frame) {
    setState(() => _frame = frame);
    final aspect = videoAspectLabels[frame.aspectIndex] ?? l.plAspectDefault;
    _flash(
      AppIcons.aspect,
      '${_fitLabel(frame.mode)} · $aspect'
      '${frame.zoom == 1 ? '' : ' · ${_zoomLabel(frame.zoom)}'}',
    );
  }

  String _fitLabel(VideoFitMode mode) => switch (mode) {
    VideoFitMode.fit => l.plFitBest,
    VideoFitMode.fill => l.plFitFill,
    VideoFitMode.original => l.plFitOriginal,
  };

  String _zoomLabel(double zoom) => switch (zoom) {
    0.25 => '1/4',
    0.5 => '1/2',
    1.0 => l.plZoomOriginal,
    2.0 => '2×',
    _ => '${(zoom * 100).round()}%',
  };

  Future<void> _stopToStart() async {
    _cancelSeek();
    _osd.clear();
    final since = _osd.generation;
    if (await _tools.stopToStart(seekable: _seekable) && mounted) {
      _flash(AppIcons.stop, l.plStop, since: since);
    }
  }

  Future<void> _setFullscreen(bool value) async {
    if (_mobileDisplay || !_window.isSupported) return;
    if (_pip.active) {
      await _pip.exit();
      return;
    }
    final result = await _window.setFullscreen(value);
    if (mounted) _fullscreenChanged(result, requested: value);
  }

  void _fullscreenChanged(bool value, {bool? requested}) {
    _fullscreenReports.changed(
      value,
      requested: requested,
      view: View.of(context),
    );
    setState(() => _fullscreen = value);
    _syncChromeMode();
  }

  void _advanceAb() {
    if (!_seekable) return;
    final ab = _tools.advanceAb();
    _flash(AppIcons.repeatOne, switch (ab.phase) {
      AbPhase.off => l.plAbCleared,
      AbPhase.aSet => l.plAbASet(formatTime(ab.a!)),
      AbPhase.looping => l.plAbLooping(formatTime(ab.a!), formatTime(ab.b!)),
    });
  }

  void _setSleep(int? minutes) {
    _tools.setSleep(minutes);
    _ensureClock();
  }

  /// Refreshes the sleep countdown chip once a second while it is shown.
  void _ensureClock() {
    final needed = _sleepAt != null;
    if (needed && _clockTimer == null) {
      _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (mounted) setState(() {});
      });
    } else if (!needed) {
      _clockTimer?.cancel();
      _clockTimer = null;
    }
  }

  Future<void> _snapshot() async {
    final status = _backend.value.status;
    if (!_backend.supportsSnapshot || !_enabled) return;
    if (status != PlaybackStatus.playing && status != PlaybackStatus.paused) {
      // Nothing is on screen after the end; native snapshots would fail.
      showAppToast(context, l.plSnapshotFailed, kind: FeedbackKind.error);
      return;
    }
    try {
      final file = await _tools.saveSnapshot(
        title: _displayTitle ?? _name ?? 'OpenPlayX',
        mobile: _mobileDisplay,
      );
      if (mounted) {
        unawaited(HapticFeedback.mediumImpact());
        showAppToast(
          context,
          file == null
              ? l.plSnapshotSavedToPhotos
              : l.plSnapshotSaved(file.path),
        );
      }
    } on PhotoLibraryDenied {
      if (mounted) {
        showAppToast(
          context,
          l.plSnapshotPhotosDenied,
          kind: FeedbackKind.error,
        );
      }
    } catch (error, stack) {
      debugPrint('Snapshot failed: $error\n$stack');
      if (mounted) {
        showAppToast(context, l.plSnapshotFailed, kind: FeedbackKind.error);
      }
    }
  }

  /// Whether messages have a place now; a locked or covered player has none.
  bool get _osdAllowed => mounted && widget.active && !_locked && !_closing;

  /// Shows a short message in the shared OSD. Results of a slow command pass
  /// the OSD generation it started in as [since], so that they do not reach
  /// other media or a locked player.
  void _flash(
    IconData? icon,
    String text, {
    String? detail,
    OsdKind kind = OsdKind.message,
    double? level,
    bool touch = false,
    Duration? hold = PlayerOsdController.messageHold,
    int? since,
  }) {
    if (!_osdAllowed || since != null && since != _osd.generation) return;
    _osd.show(
      TextOsd(
        kind,
        text,
        icon: icon,
        detail: detail,
        level: level,
        touch: touch,
      ),
      hold: hold,
    );
  }

  /// Keeps the OSD in step with playback.
  void _syncOsd() {
    if (!mounted) return;
    if (_osdMedia != _player.mediaEpoch) {
      _osdMedia = _player.mediaEpoch;
      _osd.clear();
    }
    // What failed meanwhile is shown once there is a place for it again.
    if (!_osdAllowed) return;
    _osd.follow(_tools.seekStatus, _backend.value, _tools.confirmedPosition);
  }

  void _osdChanged() {
    if (!mounted) return;
    setState(() {});
    final retry = _tvFocus['retry']!;
    if (!retry.hasFocus || _canRetrySeek) return;
    // The focused button goes away: keep the remote and keys working.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_canRetrySeek) _focusReturns();
    });
  }

  bool get _canRetrySeek => switch (_osd.current) {
    SeekOsd(:final phase) => phase.isFailure,
    _ => false,
  };

  void _syncOsdHold() => _osd.held =
      _tvFocus['retry']!.hasFocus || MediaQuery.accessibleNavigationOf(context);

  // ---- Tracks ------------------------------------------------------------

  Future<void> _loadTracks() async {
    try {
      await _audio.refresh();
      await _subtitles.refresh();
    } catch (error) {
      debugPrint('Track listing failed: $error');
    }
  }

  String _audioName(PlayerAudioTrack track) {
    if (!isCodecTrackName(track.name)) return track.name;
    String? label(PlayerAudioTrack t) {
      final language = languageDisplayName(t.language, l.localeName);
      if (language == null) return null;
      return [language, ?t.format].join(' · ');
    }

    final name = label(track);
    if (name == null) {
      // The player's ids can be far from 1, 2, 3.
      final number = _audioState.tracks.indexWhere((t) => t.id == track.id) + 1;
      return [
        l.numberedAudioTrack(number > 0 ? number : track.id),
        ?track.format,
      ].join(' · ');
    }
    return _numberedDuplicate(name, track.id, [
      for (final t in _audioState.tracks)
        if (isCodecTrackName(t.name)) (t.id, label(t)),
    ]);
  }

  /// [label] as is when it is unique among [labels] (player id, label),
  /// otherwise with its position among the tracks sharing it.
  String _numberedDuplicate(String label, int id, List<(int, String?)> labels) {
    final same = [
      for (final (otherId, other) in labels)
        if (other == label) otherId,
    ];
    return same.length < 2 ? label : '$label ${same.indexOf(id) + 1}';
  }

  /// Display name of a subtitle option in lists, menus and the OSD.
  String _subtitleName(SubtitleOption option) => switch (option.source) {
    EmbeddedSubtitle() =>
      !isCodecTrackName(option.name)
          ? option.name
          : switch (languageDisplayName(option.language, l.localeName)) {
              final language? => _numberedDuplicate(
                language,
                option.playerId ?? 0,
                [
                  for (final o in _subtitleState.options)
                    if (o.source is EmbeddedSubtitle &&
                        isCodecTrackName(o.name))
                      (
                        o.playerId ?? 0,
                        languageDisplayName(o.language, l.localeName),
                      ),
                ],
              ),
              null => l.numberedSubtitleTrack(
                [
                      for (final o in _subtitleState.options)
                        if (o.source is EmbeddedSubtitle) o.playerId,
                    ].indexOf(option.playerId) +
                    1,
              ),
            },
    ExternalSubtitle() => option.name,
    RecognizedSubtitleSource(:final saved) =>
      '${l.recognizedSubtitleBadge} · ${l.recognizedSubtitleTitle(DateFormat.yMMMd(l.localeName).add_jm().format(saved.created.toLocal()))}',
  };

  /// Second line of a media track: the language a title such as "SDH" or
  /// "Commentary" leaves out, as a name rather than a code like `jpn`.
  String? _trackLanguage(String title, String? tag) {
    if (subtitleLanguageBase(tag) == null) return null;
    final name = languageDisplayName(tag, l.localeName);
    if (name == null) return tag;
    // An untitled track is already named after its language, and a title may
    // well include it.
    if (isCodecTrackName(title) ||
        title.toLowerCase().contains(name.toLowerCase())) {
      return null;
    }
    // Names leave out the region, except for Chinese.
    final regional = tag!.contains(RegExp('[-_]'));
    return regional && subtitleLanguageBase(tag) != 'zh'
        ? '$name ($tag)'
        : name;
  }

  /// Second line of a subtitle option: loading, language or recognition
  /// details.
  String? _subtitleDetail(SubtitleOption option) => option.loading
      ? l.loading
      : switch (option.source) {
          EmbeddedSubtitle() => _trackLanguage(option.name, option.language),
          ExternalSubtitle() => null,
          RecognizedSubtitleSource(:final saved) => _recognizedDetail(saved),
        };

  Future<void> _selectAudio(int id) async {
    if (!_enabled) return;
    final since = _osd.generation;
    if (await _audio.select(id) && mounted) {
      final track = _audioState.tracks.where((t) => t.id == id).firstOrNull;
      _flash(
        AppIcons.audio,
        track == null ? l.audioTrack : _audioName(track),
        since: since,
      );
    }
  }

  /// Applies a subtitle choice from the UI (off or an option): a saved
  /// recognised subtitle is loaded only when the user picks it.
  Future<void> _applySubtitle(SubtitleSelection target) async {
    if (!_enabled) return;
    final since = _osd.generation;
    if (!await _subtitles.apply(target) || !mounted) return;
    try {
      await _history.sharedSubtitleSave;
    } catch (_) {
      if (mounted) {
        showAppToast(context, l.syncRuleSaveFailed, kind: FeedbackKind.error);
      }
    }
    if (!mounted) return;
    final option = target is SubtitleChosen
        ? _subtitleState.option(target.key)
        : null;
    _flash(
      AppIcons.captions,
      target is SubtitleOff
          ? l.subtitleOff
          : option == null
          ? l.subtitleTrack
          : _subtitleName(option),
      since: since,
    );
  }

  Future<void> _chooseSubtitle(SubtitleOption option) =>
      _applySubtitle(SubtitleChosen(option.key));

  Future<void> _subtitleOff() => _applySubtitle(const SubtitleOff());

  Future<void> _cycleAudioTrack() async {
    await _loadTracks();
    final next = _audioState.nextTrack;
    if (next == null) {
      _flash(AppIcons.audio, _noAudioTracks);
      return;
    }
    await _selectAudio(next);
  }

  Future<void> _cycleSubtitle(int direction) async {
    await _loadTracks();
    final target = _subtitleState.cycleTarget(direction);
    if (target == null) {
      _flash(AppIcons.captions, l.noSubtitleTracks);
      return;
    }
    await _applySubtitle(target);
  }

  Future<void> _toggleSubtitles() async {
    if (_subtitleState.isOff) await _loadTracks();
    final target = _subtitleState.toggleTarget;
    if (target != null) await _applySubtitle(target);
  }

  Future<void> _addSubtitleFile() async {
    if (!_backend.supportsExternalSubtitles || !_enabled) return;
    _panelOpened();
    Uri? uri;
    try {
      uri = await widget.pickSubtitle();
    } catch (error) {
      debugPrint('Subtitle selection failed: $error');
    } finally {
      _panelClosed();
    }
    if (uri == null || !mounted) return;
    if (await _subtitles.addFile(uri)) {
      _flash(AppIcons.captions, uri.pathSegments.lastOrNull ?? l.subtitleTrack);
    }
  }

  static String _clock(int ms) {
    String two(int n) => n.toString().padLeft(2, '0');
    final h = ms ~/ 3600000;
    return h > 0
        ? '$h:${two(ms ~/ 60000 % 60)}:${two(ms ~/ 1000 % 60)}'
        : '${two(ms ~/ 60000)}:${two(ms ~/ 1000 % 60)}';
  }

  String _recognizedDetail(RecognizedSubtitle s) => [
    if (s.language != null && s.language!.isNotEmpty)
      languageDisplayName(s.language, l.localeName) ?? s.language!,
    if (s.backend == OnlineSubtitleStore.backendId)
      l.onlineSubtitles
    else
      s.partial
          ? l.recognizedSubtitlePartial(
              _clock(s.rangeStartMs),
              _clock(s.rangeEndMs),
            )
          : l.recognizedSubtitleFull,
    if (s.modelId != null) s.modelId!,
  ].join(' · ');

  // ---- Info & statistics ---------------------------------------------------

  Future<void> _loadInfo() async {
    if (!_backend.supportsMediaInfo) return;
    await _info.load();
    _updateStatsPolling();
  }

  void _updateStatsPolling() => _info.updatePolling(
    _statsOverlay ||
        _panel == PlayerPanel.info ||
        (_panel == PlayerPanel.settings && _settingsTab == SettingsTab.info),
  );

  void _toggleStatsOverlay() {
    setState(() => _statsOverlay = !_statsOverlay);
    if (_statsOverlay) unawaited(_loadInfo());
    _updateStatsPolling();
  }

  // ---- Lifecycle ---------------------------------------------------------

  void _recordViewLifecycle(String event) {
    unawaited(
      recordDiagnosticBreadcrumb(
        'player_view',
        event,
        data: {
          'active': widget.active,
          'status': _backend.value.status.name,
          'picture_in_picture': _pip.active,
          'picture_in_picture_entering': _pip.entering,
          'picture_in_picture_restoring': _pip.restoring,
          'app_away': _appAway,
        },
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _backend = widget.backend ?? createPlayerBackend();
    if (_prefs.normalizeLoudness) {
      unawaited(
        _adjust(() => setPlaybackLoudnessNormalization(_backend, true)),
      );
    }
    if (_volumeLeveling != PlayerVolumeLeveling.off) {
      unawaited(_adjust(() => _backend.setVolumeLeveling(_volumeLeveling)));
    }
    _videoSize.value = _backend.value.videoSize;
    _backend.addListener(_syncVideoSize);
    _backend.addListener(_seek.sync);
    _backend.restoreEnhancementLimits(
      context
              .getInheritedWidgetOfExactType<AppAppearance>()
              ?.notifier
              ?.enhancementLimits ??
          const {},
    );
    _enhancementLimits = _backend.enhancementLimits;
    _backend.addListener(_syncEnhancement);
    _backend.addListener(_syncSmoothMotion);
    _smoothMotionModel.addListener(_smoothMotionModelChanged);
    _sources = widget.sourceManager ?? SourceManager();
    _window = widget.fullscreen ?? WindowFullscreen();
    _pip = widget.pictureInPicture ?? PictureInPictureController();
    _desktopChrome.mode = _controlsMode;
    _recordViewLifecycle('mounted');
    // Every media layout starts with the remaining time, matching the design.
    _showRemaining = true;
    if (!_mobileDisplay) {
      // Probe native support once; unsupported platforms hide the control.
      unawaited(
        _window.isFullscreen().then((value) {
          if (mounted) _fullscreenChanged(value);
        }),
      );
      _window.listen((value) {
        if (mounted) _fullscreenChanged(value);
      });
    }
    _player = PlayerController(
      backend: _backend,
      sources: _sources,
      library: widget.libraryService,
      attempt: _adjust,
      canControl: () => _enabled,
      resumeRewind: () => _prefs.resumeRewind,
      onSaveFailed: () {
        if (mounted) {
          showAppToast(context, l.historySaveFailed, kind: FeedbackKind.error);
        }
      },
      onTitle: (title) {
        if (mounted) setState(() => _displayTitle = title);
      },
      onSleepFinished: () {
        if (mounted) showAppToast(context, l.plSleepFinished);
      },
      onCommandFailed: () {
        if (mounted) setState(() => _controlsVisible = true);
      },
      onStatusChanged: () {
        if (_mobileDisplay) {
          if (_backend.value.status == PlaybackStatus.ended) {
            unawaited(_adjust(_orientationSession.restore));
          } else if (_backend.value.status == PlaybackStatus.playing &&
              !_orientationSession.active) {
            unawaited(
              _adjust(
                () => _orientationSession.start(
                  followSystem: _followSystemOrientation,
                  current: _currentOrientation,
                ),
              ),
            );
          }
        }
        unawaited(_syncAutoEnter());
        _statusControls();
        // Paused and ended media offer their play button, a failure its card.
        if (_television &&
            (_playerFocus.hasPrimaryFocus || _hasPlaybackError)) {
          _tvFocusPlay();
        }
      },
      onBoostEnded: _scheduleHide,
      onMoviePartEnded: (next) => unawaited(
        _openEpisode(next, PlaybackIntentKind.nextEpisode, automatic: true),
      ),
      onIntent: widget.onIntent,
      now: widget.now,
    );
    _osdMedia = _player.mediaEpoch;
    _osd.addListener(_osdChanged);
    _tvFocus['retry']!.addListener(_syncOsdHold);
    _player
      ..addListener(_syncStrain)
      ..addListener(_syncLayerNotice)
      ..refreshRate = () => mounted ? View.of(context).display.refreshRate : 0;
    _contextMenu.addListener(_menuChanged);
    // After the controller, which tracks the position first.
    _backend.addListener(_syncOsd);
    _assistant = PlayerAssistant(player: _player, stop: stopPlayback);
    _playerListeners = Listenable.merge([
      _player,
      _tools,
      _audio,
      _subtitles,
      _player.alignment,
      _info,
      _previews,
      _player.disc,
    ])..addListener(_rebuild);
    _pip.addListener(_pipChanged);
    SnapshotTour.pinnedControls.addListener(_controlsPinned);
    unawaited(_pip.initialize());
    // tvOS reports as iOS but has no orientation channel; a failed listen is
    // reported as an uncaught FlutterError, not through onError.
    if (_mobileDisplay && _orientationSession.canObserveDeviceOrientation) {
      _deviceOrientationSubscription = _orientationSession.deviceOrientations
          .listen(
            (event) {
              unawaited(
                _adjust(
                  () => _orientationSession.deviceOrientationChanged(event),
                ),
              );
            },
            onError: (Object error) {
              debugPrint('Device orientation unavailable: $error');
            },
          );
    }
    WidgetsBinding.instance.addObserver(this);
    _timelineFocus.addListener(_timelineFocusChanged);
    if (!_television) {
      FocusManager.instance.addEarlyKeyEventHandler(_handleHeldKey);
    }
    if (_television) {
      HardwareKeyboard.instance.addHandler(_trackTvKey);
      _playerFocus.addListener(_tvFocusChanged);
    }
    if (widget.active) _enterImmersive();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Another route covers the player.
    final covered = ModalRoute.isCurrentOf(context) == false;
    if (covered) _cancelSeek();
    if (covered != _covered) {
      _covered = covered;
      if (_television) _tvCoverChanged();
    }
    _syncPrefs();
    _syncOsdHold();
    final screenReader = MediaQuery.accessibleNavigationOf(context);
    if (screenReader != _screenReader) {
      _screenReader = screenReader;
      _scheduleHide();
    }
    _followSystemOrientation =
        AppAppearance.maybeOf(context)?.followSystemOrientation ?? true;
    _subtitles.defaultLanguage =
        AppAppearance.maybeOf(context)?.subtitleLanguage ?? 'system';
    final subtitleScale = AppAppearance.maybeOf(context)?.subtitleScale ?? 1;
    if (subtitleScale != _subtitleScale) {
      _subtitleScale = subtitleScale;
      unawaited(_adjust(() => _backend.setSubtitleScale(subtitleScale)));
    }
    _applyHighlights(AppAppearance.maybeOf(context)?.videoHighlights ?? false);
    _applySmoothMotion();
    unawaited(
      _applyEnhancement(
        AppAppearance.maybeOf(context)?.videoEnhancement ??
            PlayerEnhancement.off,
      ),
    );
    if (_mobileDisplay) {
      unawaited(
        _adjust(
          () => _orientationSession.setFollowSystem(
            _followSystemOrientation,
            _currentOrientation,
          ),
        ),
      );
    }
  }

  @override
  void didUpdateWidget(PlayerPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncPrefs();
    if (widget.active == oldWidget.active) return;
    if (!widget.active) {
      _cancelSeek();
      _osd.clear();
    }
    if (widget.active && !_television) {
      // Shortcuts work before the first touch.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && widget.active && !_typing) _playerFocus.requestFocus();
      });
    }
    _recordViewLifecycle('visibility_changed');
    unawaited(_syncAutoEnter());
    widget.active ? _enterImmersive() : _exitImmersive();
    if (!widget.active &&
        _fullscreen &&
        defaultTargetPlatform == TargetPlatform.windows) {
      unawaited(_setFullscreen(false));
    }
  }

  /// Hides the status and navigation bars on phones so the video gets the
  /// whole screen; a swipe from the edge brings them back temporarily.
  void _enterImmersive() {
    if (!_mobileDisplay) return;
    unawaited(
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky)
          .catchError((Object error) {
            debugPrint('Could not enter immersive mode: $error');
          }),
    );
  }

  void _exitImmersive() {
    if (!_mobileDisplay) return;
    unawaited(
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge)
          .catchError((Object error) {
            debugPrint('Could not restore system UI: $error');
          }),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final away =
        state == AppLifecycleState.hidden ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached;
    if (away || state == AppLifecycleState.inactive) {
      _endBoost();
      // The release may go to another window.
      _tvHold.cancel();
      _taps.reset();
    }
    if (away) {
      _cancelSeek();
      _history.checkpoint(force: true);
    }
    _appAway = away;
    if (away) _pip.leavingApp();
    _player.pictureVisible =
        !away && (state != AppLifecycleState.inactive || !_mobileDisplay);
    // Native breadcrumbs already record the app lifecycle; this snapshot adds
    // the player state needed to investigate surface recreation on resume.
    _recordViewLifecycle('app_${state.name}');
    if (state == AppLifecycleState.resumed) {
      _pip.completeRestore();
      if (!_changingPip) _pip.cancelPrepare();
    }
    _player.setBackground(_pausesAway);
    // The OS may restore the bars while the app is away.
    if (state == AppLifecycleState.resumed && widget.active) _enterImmersive();
  }

  Future<void> _command(Future<void> Function() action) =>
      _player.command(action);

  /// Per-media state that must not leak into the next file.
  void _resetMediaState() {
    // An episode still being asked for no longer blocks the next one.
    _switching = null;
    _panel = PlayerPanel.none;
    _releaseFocus();
    _tvNavigating = false;
    if (_mobileDisplay && _name != null) {
      unawaited(
        _adjust(
          () => _orientationSession.start(
            followSystem: _followSystemOrientation,
            current: _currentOrientation,
          ),
        ),
      );
    }
  }

  Future<void> _open({
    VoidCallback? onPickerError,
    LocalMedia? droppedMedia,
  }) async {
    _cancelSeek();
    await _tools.speedCommands;
    if (!mounted) return;
    _hideTimer?.cancel();
    _player.setBusy(true);
    try {
      final media = droppedMedia ?? await widget.pickMedia();
      if (media == null || !mounted) return;
      widget.onFileSelected?.call();
      _retryMedia = (position) => _playLocal(media, retryPosition: position);
      await _playLocal(media);
    } catch (error, stack) {
      debugPrint('File selection failed: $error\n$stack');
      if (mounted) {
        if (widget.active || onPickerError == null) {
          _player.failOpen(error);
        } else {
          onPickerError();
        }
      }
    } finally {
      if (mounted) {
        _player.setBusy(false);
        _statusControls();
      }
    }
  }

  Future<void> _playLocal(LocalMedia media, {Duration? retryPosition}) async {
    _diagnosticResource = media.uri.isScheme('file')
        ? ResourceRef('@local', media.uri.toFilePath())
        : null;
    _player.beginMedia(media.name, retryPosition: retryPosition);
    setState(_resetMediaState);
    _hideForOpening();
    await _player.openLocal(media);
  }

  Future<void>? _openingMedia;
  Future<void> Function(Duration?)? _retryMedia;
  ResourceRef? _diagnosticResource;

  late final MediaSelector _selectMedia =
      widget.selectMedia ?? PlaybackLauncher(_sources).select;

  /// The request for another episode that is under way.
  Object? _switching;
  bool _snapshotRetry = false;
  bool _snapshotHints = false;

  /// Holds the volume message and the seek bar's hover time for a snapshot.
  void _showSnapshotHints(bool value) {
    setState(() => _snapshotHints = value);
    _osd.clear();
    if (value) {
      final volume = _backend.value.volume;
      _flash(
        AppIcons.volume,
        '$volume%',
        kind: OsdKind.volume,
        level: volume / 100,
        hold: null,
      );
    }
  }

  PlayerError? _snapshotError;

  void _showSnapshotRetry(bool value, {PlayerError? error}) => setState(() {
    _snapshotRetry = value;
    _snapshotError = value ? error : null;
  });

  void _retryPlayback() {
    final retry = _retryMedia;
    if (_busy || _closing || retry == null || _snapshotRetry) return;
    _player.setBusy(true);
    _openingMedia = _player
        .command(() async {
          await _player.waitForStreamRecovery();
          if (!mounted || _closing) return;
          final status = _backend.value.status;
          if (_error == null &&
              (status == PlaybackStatus.playing ||
                  status == PlaybackStatus.paused)) {
            return;
          }
          final position = _player.lastPlayablePosition;
          await retry(position > Duration.zero ? position : null);
        })
        .whenComplete(() {
          if (mounted) {
            _player.setBusy(false);
            _statusControls();
          }
        });
  }

  Future<void> openDroppedFile(LocalMedia media) {
    if (_closing || _busy) return Future.value();
    return _openingMedia = _open(droppedMedia: media);
  }

  Future<void> openFile({VoidCallback? onPickerError}) {
    if (_closing || _busy) return Future.value();
    return _openingMedia = _open(onPickerError: onPickerError);
  }

  Future<void> _exitPlayback() async {
    _cancelSeek();
    _osd.clear();
    if (_fullscreen) await _setFullscreen(false);
    if (widget.onExit != null) {
      widget.onExit!();
    } else if (await stopPlayback() && mounted) {
      Navigator.of(context).maybePop();
    }
  }

  /// AI and UI share the same player state and backend command path.
  Map<String, dynamic> assistantSnapshot() => _assistant.snapshot();

  Future<Map<String, dynamic>> assistantControl(
    String command,
    Map<String, dynamic> args,
  ) => _assistant.control(command, args);

  /// Route system Back through the TV overlay/seek state before leaving.
  void handleTelevisionBack() => _tvBack();

  /// System Back outside TV drops a seek preview, else closes the panel of a
  /// phone. True when it did one of these, so the player stays open. Dialogs
  /// are routes of their own; a locked player has nothing to close.
  bool handleBack() {
    if (_cancelSeek()) return true;
    // An error covers the panel.
    if (!_mobileDisplay || _panel == PlayerPanel.none || _hasPlaybackError) {
      return false;
    }
    _closePanel();
    return true;
  }

  Future<bool> stopPlayback() async {
    if (_closing) return false;
    _cancelSeek();
    _osd.clear();
    _player.setClosing(true);
    try {
      if (_pip.keepsPlaying) {
        try {
          await _pip.exit();
        } catch (error) {
          debugPrint(
            'Could not leave picture in picture while stopping: $error',
          );
        }
      }
      await _openingMedia;
      await _tools.speedCommands;
      if (!mounted) return false;
      await _player.stopMedia(
        restoreDisplay: () async {
          // Native orientation replies can be delayed, including by an earlier
          // queued change. Restore in order without blocking cleanup or exit.
          unawaited(_adjust(_orientationSession.restore));
        },
      );
      if (!mounted) return false;
      _hideTimer?.cancel();
      _player.endMedia();
      setState(() {
        _displayTitle = null;
        _retryMedia = null;
        _diagnosticResource = null;
        _locked = false;
        _videoQuarterTurns = 0;
        _frame = const VideoFrameSettings();
        _controlsVisible = true;
        _statsOverlay = false;
        _resetMediaState();
      });
      _ensureClock();
      _updateStatsPolling();
      return true;
    } catch (_) {
      if (mounted) {
        showAppToast(context, l.stopPlaybackFailed, kind: FeedbackKind.error);
      }
      return false;
    } finally {
      _player.setClosing(false);
    }
  }

  Future<void> playSelection(SourceSelection selection, {Duration? at}) {
    if (_closing || _busy) return selection.stream.release();
    final ref = selection.ref;
    _diagnosticResource = ref;
    final name = selection.name;
    final entry = selection.entry;
    final startFromBeginning = selection.startFromBeginning;
    _retryMedia = ref == null
        ? null
        : (position) async {
            final replacement = await _selectMedia(
              ref,
              name,
              entry: entry,
              startFromBeginning: startFromBeginning,
              wanted: () => mounted && !_closing,
            );
            if (replacement != null) {
              await _playSelection(replacement, retryPosition: position);
            }
          };
    return _openingMedia = _playSelection(selection, retryPosition: at);
  }

  Future<void> _playSelection(
    SourceSelection selection, {
    Duration? retryPosition,
  }) async {
    if (!mounted) {
      await selection.stream.release();
      return;
    }
    _cancelSeek();
    _osd.clear();
    if (_pip.keepsPlaying) {
      // A new title opens in the full player, not in the old PiP window.
      try {
        await _pip.exit();
      } catch (error) {
        debugPrint('Could not leave picture in picture: $error');
      }
    }
    _endBoost();
    await _tools.speedCommands;
    if (!mounted) {
      await selection.stream.release();
      return;
    }
    _player.setBusy(true);
    try {
      _player.beginMedia(
        selection.name,
        startup: selection.stream.startup,
        retryPosition: retryPosition,
      );
      setState(() {
        _displayTitle = null;
        _resetMediaState();
      });
      _hideForOpening();
      if (SnapshotTour.requested) await SnapshotTour.playerOpenHold();
      await _player.openSelection(selection);
    } finally {
      if (mounted) {
        _player.setBusy(false);
        _statusControls();
      }
    }
  }

  @override
  void dispose() {
    _recordViewLifecycle('disposing');
    _backend.removeListener(_seek.sync);
    _backend.removeListener(_syncEnhancement);
    _backend.removeListener(_syncSmoothMotion);
    _smoothMotionModel.removeListener(_smoothMotionModelChanged);
    _backend.removeListener(_syncOsd);
    _seek.dispose();
    _taps.reset();
    // Before a held key is given up, which changes the state once more.
    _playerListeners.removeListener(_rebuild);
    HardwareKeyboard.instance.removeHandler(_trackTvKey);
    FocusManager.instance.removeEarlyKeyEventHandler(_handleHeldKey);
    _timelineFocus.dispose();
    _preciseFocus.dispose();
    _discardFocus.dispose();
    _helpScroll.dispose();
    _listSearch.dispose();
    _tvHold.cancel();
    _tvJustHidden?.cancel();
    _osd.dispose();
    _pip.removeListener(_pipChanged);
    SnapshotTour.pinnedControls.removeListener(_controlsPinned);
    _pip.dispose();
    unawaited(_deviceOrientationSubscription?.cancel());
    if (widget.active) _exitImmersive();
    unawaited(
      _orientationSession.restore().catchError((Object error) {
        debugPrint('Could not restore screen orientation: $error');
      }),
    );
    if (!_mobileDisplay) {
      _window.stopListening();
      _fullscreenReports.dispose();
    }
    if (_fullscreen && defaultTargetPlatform == TargetPlatform.windows) {
      unawaited(
        _window.setFullscreen(false).catchError((Object error) {
          debugPrint('Could not restore the Windows window: $error');
          return false;
        }),
      );
    }
    _playerFocus.dispose();
    _contextMenu.dispose();
    _skipFocus.dispose();
    _strainHide?.cancel();
    _strainFocus.dispose();
    _layerHide?.cancel();
    _layerFocus.dispose();
    _tvPanelScope.dispose();
    _tvErrorScope.dispose();
    for (final node in _tvFocus.values) {
      node.dispose();
    }
    _controlsHeight.dispose();
    if (widget.controlsVisibility == null) controlsVisibility.dispose();
    _player.dispose();
    _hideTimer?.cancel();
    _desktopChrome.cursorTimer?.cancel();
    _desktopChrome.volumeTimer?.cancel();
    _clockTimer?.cancel();
    _unlockTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    _backend.removeListener(_syncVideoSize);
    _videoSize.dispose();
    _pictureKind.dispose();
    _backend.dispose();
    unawaited(
      recordDiagnosticBreadcrumb('player_view', 'backend_dispose_called'),
    );
    unawaited(_releaseSources());
    super.dispose();
  }

  Future<void> _releaseSources() async {
    await _player.releaseStream();
    if (widget.sourceManager == null) await _sources.dispose();
  }

  /// setState for the layout extensions in the part files.
  void _update(VoidCallback fn) => setState(fn);

  bool _alignmentWasRunning = false;

  /// Rebuilds after a controller changed its state.
  void _rebuild() {
    final alignment = _player.alignment;
    if (_alignmentWasRunning &&
        !alignment.running &&
        alignment.result != null) {
      final generation = alignment.generation;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted &&
            generation == alignment.generation &&
            alignment.result != null) {
          showAppToast(
            context,
            alignment.result!.safe ? l.alignResult : l.alignReview,
          );
        }
      });
    }
    _alignmentWasRunning = alignment.running;
    _seek.sync();
    _syncOsd();
    if (mounted) setState(() {});
  }

  // ---- Controls visibility (design §3.6) ---------------------------------

  Duration get _hideDelay => _mobileDisplay
      ? _prefs.mobileHideDelay
      : _television && _tvNavigating
      ? _prefs.tvNavigationHideDelay
      : _prefs.desktopHideDelay;

  /// Whether something keeps the controls that are shown.
  bool get _controlsHeld =>
      _locked ||
      SnapshotTour.pinPlayerControls ||
      _busy ||
      _boosting ||
      _screenReader ||
      _seek.current != null ||
      _pointerDown ||
      _hoveringControls ||
      _mobileDisplay && _desktopChrome.focused.isNotEmpty ||
      _openPanels > 0 ||
      _television && _covered ||
      _panel != PlayerPanel.none ||
      _menuOpen ||
      _error != null ||
      _backend.value.status != PlaybackStatus.playing;

  void _scheduleHide() {
    _hideTimer?.cancel();
    if (!mounted || _controlsHeld) return;
    if (_desktop && !_desktopExpires) return;
    _hideTimer = Timer(_hideDelay, () {
      if (!mounted) return;
      if (_desktop) return _desktopTimedOut();
      setState(() => _controlsVisible = false);
      if (_television) _tvControlsTimedOut();
    });
  }

  void _controlsPinned() =>
      SnapshotTour.pinPlayerControls ? _showControls() : _scheduleHide();

  /// Media was handed to the engine and nothing came of it yet. libVLC stays
  /// idle until its player exists, long after it took the media.
  bool _starting = false;

  /// Shows the controls when playback stops: paused, at its end or with an
  /// error. Neither its start nor its return after buffering does, so that the
  /// viewer sees the picture alone until they ask for the controls.
  void _statusControls() {
    if (!mounted) return;
    final stopped = switch (_backend.value.status) {
      PlaybackStatus.opening || PlaybackStatus.playing => _error != null,
      // Media that is being opened may report these on its way.
      PlaybackStatus.idle => _error != null || !_busy && !_starting,
      _ => !_busy,
    };
    if (!_busy && _backend.value.status != PlaybackStatus.idle) {
      _starting = false;
    }
    if (stopped) setState(() => _controlsVisible = true);
    _scheduleHide();
  }

  /// What a tap, the mouse or the remote does.
  @visibleForTesting
  void showControls() =>
      _television ? _tvShowControls(navigating: false) : _showControls();

  /// Media opens without the controls, unless the viewer is using them.
  void _hideForOpening() {
    _starting = true;
    if (!_controlsVisible ||
        _name == null ||
        _screenReader ||
        SnapshotTour.pinPlayerControls ||
        _hoveringControls ||
        _desktopChrome.hovered.isNotEmpty ||
        !_television && _desktopChrome.focused.isNotEmpty ||
        _openPanels > 0 ||
        _menuOpen) {
      return;
    }
    _hideTimer?.cancel();
    setState(() {
      _controlsVisible = false;
      _openedBare = true;
    });
    if (_television) _tvControlsTimedOut();
  }

  void _showControls() {
    if (_locked) return;
    if (!_controlsVisible) setState(() => _controlsVisible = true);
    _scheduleHide();
  }

  void _toggleControls() {
    // They have the buttons that end a precise preview.
    if (_precise != null) return;
    if (_controlsVisible && _name != null && _error == null) {
      _hideTimer?.cancel();
      setState(() => _controlsVisible = false);
      if (_edgeControls) _dismissEdges();
      _releaseFocus();
    } else {
      _showControls();
    }
  }

  /// Takes the focus back from a control or panel, except on TV.
  void _releaseFocus() {
    _panelTrigger = null;
    if (!_television && _playerFocus.hasFocus) _playerFocus.requestFocus();
  }

  /// Gives the focus back to the control whose panel was closed.
  bool _resumeFocus() {
    final trigger = _panelTrigger;
    if (trigger == null || _panel != PlayerPanel.none || _locked) return false;
    _panelTrigger = null;
    if (trigger.context == null || !trigger.canRequestFocus) return false;
    trigger.requestFocus();
    return true;
  }

  void _timelineFocusChanged() {
    if (_timelineFocus.hasFocus || _precise != null) return;
    _timelinePreview?.cancel();
  }

  /// The focus moved into or out of a layer of the controls. It shows them,
  /// so it is never on something hidden, and keeps them.
  void _layerFocused(ChromeLayer layer, bool focused) {
    if (!mounted) return;
    setState(() {
      final layers = _desktopChrome.focused;
      focused ? layers.add(layer) : layers.remove(layer);
    });
    focused && !_edgeControls ? _showControls() : _scheduleHide();
  }

  void _panelOpened() {
    _cancelSeek();
    _openPanels++;
    _hideTimer?.cancel();
    if (_edgeControls) setState(() => _controlsVisible = true);
  }

  void _panelClosed() {
    if (_openPanels > 0) _openPanels--;
    if (mounted && _panel == PlayerPanel.none) {
      _television
          ? _tvFocusPlay(first: _tvPanelReturn)
          : _playerFocus.requestFocus();
    }
    _scheduleHide();
  }

  void _openPanel(PlayerPanel panel) {
    if (_locked) return;
    _cancelSeek();
    _listSearch.clear();
    _hideTimer?.cancel();
    if (!_television) {
      final focus = FocusManager.instance.primaryFocus;
      final trigger = _panel != PlayerPanel.none
          ? _panelTrigger
          : _desktopChrome.focused.isNotEmpty
          ? focus
          : null;
      _releaseFocus();
      _panelTrigger = trigger;
    } else {
      _tvPanelOpening(panel);
    }
    setState(() {
      _panel = _panel == panel ? PlayerPanel.none : panel;
      // The edge mode holds the bar of the panel, not all controls.
      if (!_edgeControls) _controlsVisible = true;
    });
    if (const {
      PlayerPanel.more,
      PlayerPanel.tracks,
      PlayerPanel.audio,
      PlayerPanel.subtitles,
      PlayerPanel.sync,
    }.contains(_panel)) {
      unawaited(_loadTracks());
    }
    if (_panel == PlayerPanel.episodes) _player.refreshEpisodes();
    if (_panel == PlayerPanel.info ||
        (_panel == PlayerPanel.settings && _settingsTab == SettingsTab.info)) {
      unawaited(_loadInfo());
    }
    _updateStatsPolling();
    _scheduleHide();
  }

  void _closePanel() {
    if (_panel == PlayerPanel.none) return;
    setState(() => _panel = PlayerPanel.none);
    _updateStatsPolling();
    _scheduleHide();
    if (_television) {
      _tvFocusPlay(first: _tvPanelReturn);
    } else {
      _playerFocus.requestFocus();
    }
  }

  void _lock() {
    _cancelSeek();
    _osd.clear();
    _hideTimer?.cancel();
    setState(() {
      _locked = true;
      _hoveringControls = false;
      _panel = PlayerPanel.none;
      _showUnlock = true;
    });
    _releaseFocus();
    _armUnlockHint();
  }

  void _unlock() {
    _unlockTimer?.cancel();
    setState(() {
      _locked = false;
      _showUnlock = false;
      _controlsVisible = true;
    });
    _syncOsd();
    _scheduleHide();
    _syncLayerNotice();
  }

  /// Fading control layer of phones; the desktop has [_desktopLayer].
  /// [opaque] false lets touches outside the controls fall through to the
  /// video (full-screen layers); touches on the controls still stop here
  /// (MouseRegion.opaque false would let them reach the video's recognizers
  /// too).
  Widget _chrome(ChromeLayer layer, Widget child, {bool opaque = true}) =>
      _ChromeRegion(
        opaque: opaque,
        focusable: _panel == PlayerPanel.none,
        onHover: (inside) {
          _hoveringControls = inside;
          inside ? _hideTimer?.cancel() : _scheduleHide();
        },
        onFocus: (focused) => _layerFocused(layer, focused),
        onGone: () => _desktopChrome.focused.remove(layer),
        child: IgnorePointer(
          ignoring: !_controlsVisible,
          child: ExcludeSemantics(
            excluding: !_controlsVisible,
            child: AnimatedOpacity(
              opacity: _controlsVisible ? 1 : 0,
              duration: _controlsFade,
              child: layer == ChromeLayer.center ? child : _discBehind(child),
            ),
          ),
        ),
      );

  /// macOS draws the native window buttons over the top-left of the player.
  /// They disappear in native full screen, where no space needs reserving.
  bool _reservesWindowButtons(BuildContext context) {
    final view = View.of(context);
    final size = MediaQuery.sizeOf(context) * view.devicePixelRatio;
    return _window.reservesWindowButtons(
      fullscreen: _fullscreen,
      windowHeight: size.height,
      displayHeight: view.display.size.height,
    );
  }

  /// System insets (status bar, camera cutout, home indicator) the controls
  /// keep clear of. Read from the page context, above the player's own
  /// padding removal, so the video itself can run edge to edge.
  EdgeInsets get _insets => MediaQuery.paddingOf(context);

  String get _title => _displayTitle ?? _name ?? 'OpenPlayX';

  /// Current position text, honouring the remaining-time preference.
  /// Player input read speed shown beside the time (docs: 读取速度), tagged
  /// when the stream goes through remote access and uses server traffic.
  String _formatReadSpeed(double? speed) => l.readSpeed(
    speed == null ? '--' : NumberFormat('0.00', l.localeName).format(speed),
  );

  Widget _readSpeedLabel(PlayerSnapshot value) {
    final speed = Text(
      _formatReadSpeed(value.readSpeedMBps),
      key: const Key('playback-read-speed'),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        color: PlayerStyle.muted,
        fontSize: 12,
        fontFeatures: PlayerStyle.tabular,
        shadows: PlayerStyle.shadow,
      ),
    );
    if (!_playerState.remote) return speed;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(child: speed),
        const SizedBox(width: 6),
        Tooltip(
          message: l.plRemoteBadgeTip,
          triggerMode: TooltipTriggerMode.tap,
          child: Container(
            key: const Key('playback-remote-badge'),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1.5),
            decoration: BoxDecoration(
              color: PlayerStyle.remote.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(3),
            ),
            child: Text(
              l.plRemoteBadge,
              maxLines: 1,
              style: const TextStyle(
                color: PlayerStyle.remote,
                fontSize: 10,
                fontWeight: FontWeight.w600,
                height: 1.2,
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Shared labels for every layout; only their placement differs.
  ({String current, String end}) _timeLabels(
    PlayerSnapshot value,
    double position,
  ) {
    final duration = value.duration;
    if (_precise?.range case final range?) {
      return (
        current: formatClock(range.start, duration),
        end: formatClock(range.end, duration),
      );
    }
    final at = Duration(milliseconds: position.round());
    final current = formatClock(at, duration);
    if (duration <= Duration.zero) return (current: current, end: '--:--');
    if (_showRemaining) {
      final rest = duration - at;
      return (
        current: current,
        end:
            '-${formatClock(rest.isNegative ? Duration.zero : rest, duration)}',
      );
    }
    return (current: current, end: formatClock(duration, duration));
  }

  SeekMarks _marks(PlayerSnapshot value) {
    final precise = _precise;
    final start = precise?.range?.start ?? Duration.zero;
    final end = precise?.range?.end ?? value.duration;
    final total = (end - start).inMilliseconds;
    if (total <= 0) return const SeekMarks();
    double f(Duration d) => ((d - start).inMilliseconds / total).clamp(0, 1);
    bool inside(Duration d) => d >= start && d <= end;
    final a = _ab.a, b = _ab.b;
    final loops = a != null && a <= end && (b == null ? inside(a) : b >= start);
    return SeekMarks(
      a: loops ? f(a) : null,
      b: loops && b != null ? f(b) : null,
      origin: precise != null && inside(precise.origin)
          ? f(precise.origin)
          : null,
    );
  }

  /// Position shown by the bar and time labels: drag preview, then a
  /// pending seek target, then the player's position.
  double _shownPosition(PlayerSnapshot value) {
    final duration = value.duration.inMilliseconds.toDouble();
    return (_seek.current?.target ?? _position).inMilliseconds.toDouble().clamp(
      0.0,
      duration > 0 ? duration : 1.0,
    );
  }

  Widget _seekBar(PlayerSnapshot value, {double lane = 20}) {
    final duration = value.duration.inMilliseconds.toDouble();
    String time(double ms) =>
        formatClock(Duration(milliseconds: ms.round()), value.duration);
    return PlayerSeekBar(
      key: const Key('playback-progress'),
      value: _shownPosition(value),
      max: duration > 0 ? duration : 1,
      enabled: _seekable,
      label: l.playbackPosition,
      focusNode: _timelineFocus,
      lane: lane,
      alwaysShowThumb: _mobileDisplay,
      snapshotHover: _snapshotHints,
      marks: _marks(value),
      timeLabel: time,
      hoverLabel: _mobileDisplay ? null : time,
      hoverChapter: _mobileDisplay || _chapters.isEmpty ? null : _chapterAt,
      onHover: _mobileDisplay
          ? null
          : (time) {
              // A drag or the keys own the picture.
              if (_seek.current == null) _wantPicture(time);
            },
      pictureSize: _mobileDisplay
          ? null
          : _pictureSize(
              Size(200, math.min(120, MediaQuery.sizeOf(context).height * .3)),
            ),
      picture: _picture,
      previewing: _seek.current != null,
      precise: _precise,
      held: _seek.current?.atOrigin ?? false,
      // The bar may lie where the button that ended a precise preview was.
      onSeekStart: () => _preciseJustSwitched ? null : _seek.begin(_position),
    );
  }

  /// Status pills for settings away from their defaults (design L3).
  List<Widget> _statusChips() {
    final chips = <Widget>[];
    final alignment = _player.alignment;
    if (alignment.running || alignment.result != null || alignment.applied) {
      chips.add(
        PlayerChip(
          icon: AppIcons.assistant,
          label: alignment.running
              ? l.alignMatching
              : alignment.applied
              ? l.alignApplied
              : alignment.result!.safe
              ? l.alignResult
              : l.alignReview,
          tooltip: l.alignTitle,
          onTap: () => _openPanel(PlayerPanel.alignment),
        ),
      );
    }
    if (_speed != 1) {
      chips.add(
        PlayerChip(
          icon: AppIcons.speed,
          label: formatSpeed(_speed),
          tooltip: l.playbackSpeed,
          onTap: () => _openPanel(PlayerPanel.speed),
          onReset: () => _setSpeed(1),
        ),
      );
    }
    if (_sleepAt != null || _sleepAtEnd) {
      final left = _sleepAt?.difference(widget.now());
      chips.add(
        PlayerChip(
          icon: AppIcons.sleep,
          label: left == null
              ? l.plSleepEndOfItem
              : formatTime(left.isNegative ? Duration.zero : left),
          tooltip: l.plSleepTimer,
          onTap: () => _openPanel(PlayerPanel.sleep),
          onReset: () => _setSleep(null),
        ),
      );
    }
    if (_ab.phase != AbPhase.off) {
      chips.add(
        PlayerChip(
          icon: AppIcons.repeatOne,
          label: _ab.phase == AbPhase.aSet ? 'A-' : 'A-B',
          tooltip: l.plAbLoop,
          onTap: _advanceAb,
          onReset: _tools.clearAb,
        ),
      );
    }
    if (_audioState.delay != Duration.zero) {
      chips.add(
        PlayerChip(
          icon: AppIcons.audio,
          label: formatDelay(_audioState.delay),
          tooltip: l.plAudioDelay,
          onTap: () => _openSync(),
          onReset: () => _setAudioDelay(Duration.zero),
        ),
      );
    }
    if (_subtitleState.delay != Duration.zero) {
      chips.add(
        PlayerChip(
          icon: AppIcons.captions,
          label: formatDelay(_subtitleState.delay),
          tooltip: l.plSubtitleDelay,
          onTap: () => _openSync(),
          onReset: () => _setSubtitleDelay(Duration.zero),
        ),
      );
    }
    if (!_frame.isDefault) {
      chips.add(
        PlayerChip(
          icon: AppIcons.aspect,
          label:
              videoAspectLabels[_frame.aspectIndex] ?? _fitLabel(_frame.mode),
          tooltip: l.plPicture,
          onTap: () => _openFrame(),
          onReset: () => setState(() => _frame = const VideoFrameSettings()),
        ),
      );
    }
    if (_repeatOne) {
      chips.add(
        PlayerChip(
          icon: AppIcons.repeatOne,
          label: l.plRepeatOne,
          onTap: () => _perform(PlayerAction.cycleRepeat),
          onReset: () => _tools.setRepeat(false),
        ),
      );
    }
    return chips;
  }

  void _openSync() {
    if (_interaction != AppInteraction.desktop) {
      _openPanel(PlayerPanel.sync);
    } else {
      _settingsTab = SettingsTab.sync;
      if (_panel != PlayerPanel.settings) _openPanel(PlayerPanel.settings);
    }
  }

  void _openFrame() {
    if (_interaction != AppInteraction.desktop) {
      _openPanel(PlayerPanel.frame);
    } else {
      _settingsTab = SettingsTab.picture;
      if (_panel != PlayerPanel.settings) _openPanel(PlayerPanel.settings);
    }
  }

  Future<void> _askJumpToTime() async {
    if (!_seekable) return;
    final controller = TextEditingController(
      text: formatTime(_backend.value.position),
    );
    _panelOpened();
    String? error;
    try {
      final target = await showShadDialog<Duration>(
        context: context,
        builder: (context) => PlayerTheme(
          child: StatefulBuilder(
            builder: (context, update) {
              void submit() {
                final parsed = parseClock(controller.text);
                if (parsed == null) {
                  update(() => error = l.plJumpToTimeInvalid);
                } else {
                  Navigator.pop(context, parsed);
                }
              }

              return ShadDialog(
                title: Text(l.plJumpToTime),
                actions: [
                  PlayerFocusRing(
                    radius: 8,
                    child: ShadButton.outline(
                      onPressed: () => Navigator.pop(context),
                      child: Text(l.cancel),
                    ),
                  ),
                  PlayerFocusRing(
                    radius: 8,
                    child: ShadButton(onPressed: submit, child: Text(l.plGo)),
                  ),
                ],
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ShadInput(
                        contextMenuBuilder: buildTextContextMenu,
                        key: const Key('jump-to-time-input'),
                        controller: controller,
                        autofocus: true,
                        placeholder: const Text('1:23:45'),
                        onSubmitted: (_) => submit(),
                      ),
                      if (error != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          error!,
                          style: TextStyle(
                            color: ShadTheme.of(context)
                                .colorScheme
                                .destructive,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      );
      if (target != null && mounted) _seekTo(target);
    } finally {
      controller.dispose();
      _panelClosed();
    }
  }

  // ---- Build -----------------------------------------------------------

  /// Portrait phones center the picture between overlay controls.
  bool get _portraitPhone {
    if (!_mobileDisplay || _pipVideoOnly) return false;
    final size = MediaQuery.sizeOf(context);
    return size.height > size.width;
  }

  double get _portraitMargin =>
      math.max(_insets.top + 56, _insets.bottom + 120);

  /// Use the same centered rectangle for the video and playback controls. It
  /// has the shape of the picture as it is shown, turned or not.
  Rect _portraitVideoRect(Size screen) {
    final video = _backend.value.videoSize;
    return portraitVideoRect(
      screen,
      _portraitMargin,
      _videoQuarterTurns.isOdd ? video?.flipped ?? const Size(9, 16) : video,
    );
  }

  PlayerBackend? get _activeVideoBackend => switch (_backend) {
    RoutedPlayerBackend routed => routed.inner,
    final backend => backend,
  };

  bool get _canFilterVideoLayer => switch (_activeVideoBackend) {
    MpvBackend() || MacOSMpvBackend() || null => false,
    LibVlcBackend() => switch (defaultTargetPlatform) {
      TargetPlatform.windows || TargetPlatform.linux => true,
      _ => false,
    },
    _ => _backend.supportsVideoEffects,
  };

  bool get _colorsInverted => switch (_activeVideoBackend) {
    MpvBackend backend => backend.colorsInverted,
    MacOSMpvBackend backend => backend.colorsInverted,
    _ => _canFilterVideoLayer && _invertCompositedVideo,
  };

  bool get _supportsColorInversion =>
      _activeVideoBackend is MpvBackend ||
      _activeVideoBackend is MacOSMpvBackend ||
      _canFilterVideoLayer;

  Future<void> _toggleColorInversion() async {
    if (!_enabled || _changingColorInversion || !_supportsColorInversion) {
      return;
    }
    final inverted = !_colorsInverted;
    final apply = switch (_activeVideoBackend) {
      MpvBackend backend => backend.setColorsInverted,
      MacOSMpvBackend backend => backend.setColorsInverted,
      _ => null,
    };
    if (apply == null) {
      setState(() => _invertCompositedVideo = inverted);
      return;
    }
    setState(() => _changingColorInversion = true);
    try {
      await apply(inverted);
    } catch (error) {
      debugPrint('Could not change video color inversion: $error');
      if (mounted) {
        showAppToast(context, l.plInvertColorsFailed, kind: FeedbackKind.error);
      }
    } finally {
      if (mounted) setState(() => _changingColorInversion = false);
    }
  }

  static const _invertColorsFilter = ColorFilter.matrix([
    -1, 0, 0, 0, 255, // Red
    0, -1, 0, 0, 255, // Green
    0, 0, -1, 0, 255, // Blue
    0, 0, 0, 1, 0, // Alpha
  ]);

  /// Height of the lower controls above the bottom of the video area; 0 while
  /// they are not in the layout. They may be faded out.
  final _controlsHeight = ValueNotifier<double>(0);
  final _videoAreaKey = GlobalKey();

  void _controlsTopChanged(Offset? top) {
    if (!mounted) return;
    final area = _videoAreaKey.currentContext?.findRenderObject();
    _controlsHeight.value = top == null || area is! RenderBox || !area.hasSize
        ? 0
        : math.max(0, area.size.height - area.globalToLocal(top).dy);
  }

  bool get _lowerControlsVisible =>
      !_locked &&
      !_pipVideoOnly &&
      (_desktop
          ? _desktopLayers.contains(ChromeLayer.bottom)
          : _controlsVisible);

  /// What the subtitles keep clear of at their edge of the [frame], which
  /// turns with the video. The controls are at the bottom of the [screen].
  double _subtitleClearance(Size screen, Rect frame, double controls) =>
      switch (_videoQuarterTurns % 4) {
        1 => _insets.left - frame.left,
        2 => _insets.top - frame.top,
        3 => _insets.right - (screen.width - frame.right),
        _ =>
          math.max(
                _insets.bottom,
                _lowerControlsVisible && controls > 0 ? controls + 8 : 0,
              ) -
              (screen.height - frame.bottom),
      };

  Widget _video() => LayoutBuilder(
    builder: (context, box) {
      final screen = Size(box.maxWidth, box.maxHeight);
      final portrait = _portraitPhone;
      final frame = portrait
          ? _portraitVideoRect(screen)
          : Offset.zero & screen;
      final rotated = _videoQuarterTurns.isOdd;
      final area = rotated
          ? Size(frame.height, frame.width)
          : Size(frame.width, frame.height);
      final layout = layoutVideo(area, _backend.value.videoSize, _frame);
      // The same widget structure for every layout and orientation: changing
      // the tree around the native view would recreate it and reload the
      // media. Update the layout and filter through widget properties.
      final view = OverflowBox(
        alignment: Alignment.center,
        minWidth: 0,
        minHeight: 0,
        maxWidth: double.infinity,
        maxHeight: double.infinity,
        child: Transform.scale(
          scaleX: layout.scaleX,
          scaleY: layout.scaleY,
          child: SizedBox.fromSize(
            key: _pictureKey,
            size: layout.size,
            child: ImageFiltered(
              enabled: _canFilterVideoLayer && _invertCompositedVideo,
              imageFilter: _invertColorsFilter,
              // A native view brings a focus node of its own, as large as the
              // screen: remotes and keyboards would get lost on it.
              child: ExcludeFocus(
                child: ValueListenableBuilder<double>(
                  valueListenable: _controlsHeight,
                  builder: (context, controls, child) => SubtitleStage(
                    view: area,
                    stretch: layout.scaleX,
                    clearance: math.max(
                      0,
                      _subtitleClearance(screen, frame, controls),
                    ),
                    child: child!,
                  ),
                  child: PlayerVideoView(backend: _backend),
                ),
              ),
            ),
          ),
        ),
      );
      return ClipRect(
        child: Padding(
          padding: EdgeInsets.only(
            top: frame.top,
            bottom: math.max(0, screen.height - frame.bottom),
          ),
          child: SizedBox(
            height: portrait ? frame.height : null,
            child: ClipRect(
              child: RotatedBox(
                key: const Key('video-rotation'),
                quarterTurns: _videoQuarterTurns,
                child: view,
              ),
            ),
          ),
        ),
      );
    },
  );

  Widget _videoLayer() => Stack(
    key: _videoAreaKey,
    fit: StackFit.expand,
    children: [
      IgnorePointer(
        child: ValueListenableBuilder<Size?>(
          valueListenable: _videoSize,
          builder: (context, _, _) => PlayerPictureProbe(
            listenable: _backend,
            kind: _pictureKind,
            child: _video(),
          ),
        ),
      ),
      IgnorePointer(
        child: ColoredBox(
          key: const Key('video-dimming'),
          color: AppSemanticColors.playerSurface.withValues(
            alpha: (1 - _brightness) * 0.85,
          ),
        ),
      ),
    ],
  );

  Widget _skipPromptLayer() => Positioned(
    right: 24 + _insets.right,
    bottom: 112 + _insets.bottom,
    child: _skipPrompt(),
  );

  /// Keeps its state where the TV controls move it.
  Widget _skipPrompt() => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      if (_player.strained && !_locked && _player.canControlMedia)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _strainNotice(),
        )
      else if (_layerShown && !_locked && _player.canControlMedia)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _layerNotice(),
        ),
      PlayerSkipPrompt(
        key: _skipKey,
        backend: _backend,
        ref: _history.session.ref,
        enabled: !_locked && _player.canControlMedia,
        seek: _seekAbsolute,
        focusNode: _skipFocus,
        onFocusLost: _focusReturns,
      ),
    ],
  );

  Widget _strainNotice() {
    final lighter = _player.lighter;
    return PlayerStrainNotice(
      television: _television,
      lines: lighter?.lines,
      focusNode: _strainFocus,
      onSwitch: lighter == null ? null : () => unawaited(_playLighter()),
      onDismiss: _dismissStrain,
    );
  }

  void _dismissStrain() {
    final focused = _strainFocus.hasFocus;
    _player.dismissStrain();
    if (focused) _focusReturns();
  }

  void _syncStrain() {
    if (!_player.strained) {
      _strainHide?.cancel();
      _strainHide = null;
      return;
    }
    _strainHide ??= Timer.periodic(_strainHold, (_) {
      if (!_strainFocus.hasFocus) _dismissStrain();
    });
  }

  bool get _layerMissing =>
      _player.enhancementLayer == PlayerEnhancementLayer.baseOnly;

  Widget _layerNotice() => Focus(
    focusNode: _layerFocus,
    child: PlayerNotice(
      key: const Key('player-layer-notice'),
      television: _television,
      text: l.plLayerNotice,
      actions: [
        if (!_television) ...[
          TextButton(
            key: const Key('player-layer-dismiss'),
            onPressed: _hideLayerNotice,
            child: Text(l.plTooSlowDismiss),
          ),
          TextButton(
            key: const Key('player-layer-never'),
            onPressed: _neverLayerNotice,
            child: Text(l.plLayerNoticeNever),
          ),
        ],
      ],
    ),
  );

  void _hideLayerNotice() {
    _layerHide?.cancel();
    _layerHide = null;
    if (!_layerShown || !mounted) return;
    final focused = _layerFocus.hasFocus;
    setState(() => _layerShown = false);
    if (focused) _focusReturns();
  }

  void _neverLayerNotice() {
    _hideLayerNotice();
    final preferences = AppAppearance.maybeOf(context);
    if (preferences == null) return;
    unawaited(
      preferences.setPlayerPrefs(
        preferences.playerPrefs.copyWith(enhancementLayerNotice: false),
      ),
    );
    _flash(AppIcons.info, l.plLayerNoticeOff);
  }

  /// Tells the viewer once per video that its enhancement layer is missing.
  /// Advice for a device that is too slow goes first.
  void _syncLayerNotice() {
    if (!mounted) return;
    if (!_layerMissing) {
      if (_layerShown) _hideLayerNotice();
      return;
    }
    final media = _player.mediaEpoch;
    if (_layerMedia == media || _locked || _player.strained) return;
    _layerMedia = media;
    if (_prefs.enhancementLayerNotice) unawaited(_showLayerNotice(media));
  }

  Future<void> _showLayerNotice(int media) async {
    final ref = _history.session.ref;
    final preferences = AppAppearance.maybeOf(context);
    if (ref != null &&
        await preferences?.enhancementLayerNoticed(ref) == true) {
      return;
    }
    if (!mounted || media != _player.mediaEpoch || !_layerMissing) return;
    setState(() => _layerShown = true);
    // Text is all there is on TV.
    final hold = _television ? const Duration(seconds: 8) : _strainHold;
    _layerHide?.cancel();
    _layerHide = Timer.periodic(hold, (_) {
      if (!_layerFocus.hasFocus) _hideLayerNotice();
    });
  }

  /// The focused button above the video went away: keeps the remote and the
  /// keys working.
  void _focusReturns() {
    if (!mounted || !widget.active) return;
    final play = _tvFocus['play']!;
    (_television && play.context != null && play.canRequestFocus
            ? play
            : _playerFocus)
        .requestFocus();
  }

  /// The one message shown now: a held speed, then the seek preview, then
  /// what [_osd] holds.
  PlayerOsdState? get _currentOsd {
    if (_locked) return null;
    if (_boosting) {
      final speed = formatSpeed(boostSpeed(_speed));
      return TextOsd(
        OsdKind.boost,
        _mobileDisplay ? l.plBoostingShort(speed) : l.plBoosting(speed),
        icon: AppIcons.forwardOsd,
        detail: _mobileDisplay ? l.plSwipeUpToLock : null,
      );
    }
    if (_seek.current case final seek?) {
      final moved = seek.target - seek.origin;
      return TextOsd(
        OsdKind.preview,
        formatTime(seek.target),
        icon: moved.isNegative ? AppIcons.rewindOsd : AppIcons.forwardOsd,
        detail: !seek.atOrigin
            ? [
                '${moved.isNegative ? '-' : '+'}${formatTime(moved.abs())}',
                ?_chapterAt(seek.target),
              ].join(' · ')
            : _preciseKept
            ? l.plSeekOrigin
            : l.plSeekReleaseToCancel,
      );
    }
    return _osd.current;
  }

  Widget _osdCard(PlayerOsdState osd) => switch (osd) {
    TextOsd(:final kind) => PlayerOsd(
      key: const Key('player-osd'),
      icon: osd.icon,
      text: osd.text,
      detail: osd.detail,
      level: osd.level,
      large: _television,
      // The seek bar reads its own preview, but not where that is held.
      announce: kind == OsdKind.preview
          ? _seek.current?.atOrigin ?? false
          : (kind == OsdKind.boost || kind == OsdKind.error || _osd.settled),
      semanticLabel: switch (kind) {
        OsdKind.volume => '${l.volume} ${osd.text}',
        OsdKind.brightness => '${l.brightness} ${osd.text}',
        _ => null,
      },
    ),
    SeekOsd() => _seekOsdCard(osd),
  };

  Widget _seekOsdCard(SeekOsd osd) {
    final phase = osd.phase;
    final time = formatTime(osd.target);
    final moved = osd.moved;
    final seconds = moved == null ? 0 : (moved.inMilliseconds / 1000).round();
    final jump = moved == null
        ? null
        : seconds == 0
        ? (osd.forward ? l.plAtEnd : l.plAtStart)
        : l.plJumpSeconds('${seconds > 0 ? '+' : ''}$seconds');
    final state = switch (phase) {
      OsdSeekPhase.waiting => l.plSeekWaiting,
      OsdSeekPhase.buffering => l.plSeekBuffering,
      OsdSeekPhase.failed => l.plSeekFailed,
      OsdSeekPhase.timedOut => l.plSeekTimedOut,
      _ => null,
    };
    final text = phase.isFailure ? state! : jump ?? osd.label ?? time;
    return PlayerOsd(
      key: const Key('player-osd'),
      icon: phase.isFailure
          ? AppIcons.error
          : jump == null
          ? AppIcons.clock
          : osd.forward
          ? AppIcons.forwardOsd
          : AppIcons.rewindOsd,
      text: text,
      detail: text == time ? null : time,
      // Only a longer wait is spelled out; quick seeks would flicker.
      note: phase.isWaiting && _osd.settled ? state : null,
      // Still, so that a long wait neither distracts nor redraws the video.
      status: phase.isWaiting
          ? const FittedBox(
              child: Icon(AppIcons.waiting, key: Key('player-osd-waiting')),
            )
          : phase == OsdSeekPhase.confirmed
          ? const FittedBox(
              child: Icon(AppIcons.success, key: Key('player-osd-confirmed')),
            )
          : null,
      large: _television,
      announce: _osd.settled,
      semanticLabel: phase == OsdSeekPhase.confirmed
          ? l.plSeekDone([?osd.label, time].join(' '))
          : [?state, if (state == null) ?jump ?? osd.label, time].join(' '),
      action: !phase.isFailure
          ? null
          : _television
          ? TvAction(
              key: const Key('player-osd-retry'),
              focusNode: _tvFocus['retry'],
              onPressed: _retrySeek,
              child: Text(l.retry, style: const TextStyle(fontSize: 20)),
            )
          : CallbackShortcuts(
              // Before the player's own Space and Enter.
              bindings: {
                const SingleActivator(LogicalKeyboardKey.enter): _retrySeek,
                const SingleActivator(LogicalKeyboardKey.space): _retrySeek,
              },
              child: PlayerFocusRing(
                radius: 8,
                child: ShadButton.ghost(
                  key: const Key('player-osd-retry'),
                  focusNode: _tvFocus['retry'],
                  height: _mobileDisplay ? 44 : 32,
                  foregroundColor: PlayerStyle.fg,
                  hoverForegroundColor: PlayerStyle.fg,
                  hoverBackgroundColor: PlayerStyle.hover,
                  onPressed: _retrySeek,
                  child: Text(
                    l.retry,
                    style: const TextStyle(
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ),
            ),
    );
  }

  /// The current message. Layouts add it after the controls, so it is never
  /// hidden behind a button. It lets input through and keeps clear of the
  /// subtitles, shrinking when large text does not fit.
  List<Widget> _osdLayers() {
    final osd = _currentOsd;
    if (osd == null) return const [];
    return [
      Positioned.fill(
        child: LayoutBuilder(
          builder: (context, box) {
            final screen = box.biggest;
            final area = osdArea(
              screen: screen,
              frame: _portraitPhone
                  ? _portraitVideoRect(screen)
                  : Offset.zero & screen,
              video: _backend.value.videoSize,
              settings: _frame,
              quarterTurns: _videoQuarterTurns,
              subtitleScale: _subtitleScale,
              insets: _insets,
            );
            return Stack(
              children: [
                Positioned.fromRect(
                  rect: area,
                  child: Column(
                    children: [
                      ConstrainedBox(
                        constraints: BoxConstraints(maxHeight: area.height),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: math.min(
                                area.width,
                                _television ? 800 : 520,
                              ),
                            ),
                            child: KeyedSubtree(
                              key: switch (osd.kind) {
                                OsdKind.preview => const Key('seek-feedback'),
                                OsdKind.volume => const Key('volume-feedback'),
                                OsdKind.brightness => const Key(
                                  'brightness-feedback',
                                ),
                                _ => null,
                              },
                              child: _osdCard(osd),
                            ),
                          ),
                        ),
                      ),
                      // Below the time, which stays where it is. The desktop
                      // has the picture at its timeline.
                      if (osd.kind == OsdKind.preview && !_desktop)
                        Expanded(child: _osdPicture(screen)),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    ];
  }

  /// The picture of the previewed time in the room that is left for it.
  Widget _osdPicture(Size screen) => IgnorePointer(
    child: Padding(
      padding: const EdgeInsets.only(top: 8),
      child: LayoutBuilder(
        builder: (context, box) {
          final time = previewTarget;
          final size = _pictureSize(
            Size(
              // A strip is wider than what it is asked for.
              math.min(
                box.maxWidth /
                    (_precise == null ? 1 : MediaPreviewStrip.widths),
                _television ? 360 : 240,
              ),
              math.min(box.maxHeight, screen.height * .4),
            ),
          );
          return Align(
            alignment: Alignment.topCenter,
            child: time == null || size == null ? null : _picture(time, size),
          );
        },
      ),
    ),
  );

  List<Widget> _statusLayers() => [
    if (_name == null)
      IgnorePointer(
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  AppIcons.playMedia,
                  size: 56,
                  color: AppSemanticColors.playerMuted,
                ),
                const SizedBox(height: 12),
                Text(
                  l.playerEmpty,
                  style: AppTheme.dark.textTheme.large.copyWith(
                    color: AppSemanticColors.playerMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    // VLCKit keeps reporting buffering during normal playback, so only the
    // opening phase shows the loading spinner. Phone and desktop transport
    // controls already replace play with a spinner; TV and hidden controls
    // use the separate overlay instead.
    if (_loading && (_television || !_controlsVisible || _pip.active))
      IgnorePointer(
        child: Center(
          child: PlayerLoadingSpinner(
            key: const ValueKey('player-loading-overlay'),
            size: _television ? 56 : 40,
            semanticsLabel: l.loading,
          ),
        ),
      ),
    if (_statsOverlay)
      Positioned(
        top: 56 + _insets.top,
        left: 16 + _insets.left,
        child: ValueListenableBuilder<PlayerSnapshot>(
          valueListenable: _backend,
          builder: (context, _, _) => _statsCard(),
        ),
      ),
  ];

  bool get _hasPlaybackError =>
      _snapshotRetry ||
      !_busy &&
          (_error != null || _backend.value.status == PlaybackStatus.error);

  Future<void> _diagnosePlayback() async {
    if (_busy || _closing) return;
    final protected =
        _error == PlayerError.protectedAudio ||
        _error == PlayerError.audioDiscRequired;
    final tried = playbackCompatibilityTried(_backend);
    final retry = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'DiagnosticsPage'),
        builder: (_) => DiagnosticsPage(
          health: SystemHealth(
            sources: _sources,
            space: widget.libraryService?.space,
          ),
          resource: _diagnosticResource,
          compatibilityTried: tried,
          protectedMedia: protected,
          canRetryPlayback: _retryMedia != null && !protected,
          playbackFailure: protected
              ? HealthEvidence.protectedMedia
              : tried
              ? HealthEvidence.compatibilityTried
              : HealthEvidence.checkFailed,
        ),
      ),
    );
    if (mounted && retry == true) _retryPlayback();
  }

  Widget _playbackErrorLayer() {
    if (!_hasPlaybackError) return const SizedBox.shrink();
    final error = _snapshotRetry ? _snapshotError : _error;
    final canRetry =
        _snapshotRetry ||
        (_retryMedia != null &&
            !_closing &&
            error != PlayerError.protectedAudio &&
            error != PlayerError.audioDiscRequired);
    final (message, hint) = switch (error) {
      PlayerError.network => (l.plErrorNetworkTitle, l.plErrorNetworkHint),
      PlayerError.authOrPermission => (l.plErrorAuthTitle, l.plErrorAuthHint),
      PlayerError.notFound => (l.plErrorNotFoundTitle, l.plErrorNotFoundHint),
      PlayerError.unsupportedFormat => (
        l.plErrorFormatTitle,
        l.plErrorFormatHint,
      ),
      PlayerError.openFile => (l.openFileFailed, l.plErrorFallbackHint),
      PlayerError.playbackCommand => (
        l.playbackCommandFailed,
        l.plErrorFallbackHint,
      ),
      PlayerError.audioDiscRequired => (l.plAudioCdRequired, null),
      PlayerError.protectedAudio => (l.plProtectedAudioUnsupported, null),
      null when _mobileDisplay && canRetry => (
        l.filePlayFailed,
        l.plErrorFallbackHint,
      ),
      null => (l.playbackFailed, l.plErrorFallbackHint),
    };
    final canDiagnose =
        !_snapshotRetry && !_closing && _diagnosticResource != null;
    final canBack = widget.showBack && !_closing;
    if (_mobileDisplay) {
      return _mobilePlaybackError(
        message,
        hint: hint,
        canRetry: canRetry,
        canDiagnose: canDiagnose,
        canBack: canBack,
      );
    }
    final card = Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: ShadCard(
            padding: const EdgeInsets.all(20),
            child: Semantics(
              liveRegion: true,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    // The card is dark whatever the App's theme.
                    style: const TextStyle(
                      color: PlayerStyle.error,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (hint != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      hint,
                      textAlign: TextAlign.center,
                      style: ShadTheme.of(context).textTheme.muted
                          .copyWith(color: PlayerStyle.muted),
                    ),
                  ],
                  if (canRetry) ...[
                    const SizedBox(height: 16),
                    if (_television)
                      TvAction(
                        key: const ValueKey('player-retry'),
                        autofocus: true,
                        primary: true,
                        onPressed: _retryPlayback,
                        child: Text(l.retry),
                      )
                    else
                      PlayerFocusRing(
                        radius: 8,
                        child: ShadButton(
                          key: const ValueKey('player-retry'),
                          onPressed: _retryPlayback,
                          child: Text(l.retry),
                        ),
                      ),
                  ],
                  if (canBack || canDiagnose) ...[
                    const SizedBox(height: 8),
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
                              onPressed: _exitPlayback,
                              child: Text(l.plErrorBackToDetail),
                            ),
                          ),
                        if (canDiagnose)
                          PlayerFocusRing(
                            radius: 8,
                            child: ShadButton.ghost(
                              key: const ValueKey('player-diagnose'),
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
        ),
      ),
    );
    return _television ? FocusScope(node: _tvErrorScope, child: card) : card;
  }

  @override
  Widget build(BuildContext context) => SnapshotPageLink(
    id: 'player-retry',
    state: SnapshotState.error,
    open: SnapshotTour.requested && widget.active && !_snapshotRetry
        ? () => _showSnapshotRetry(true)
        : null,
    child: SnapshotPageContent(
      id: 'player-retry',
      active: _snapshotRetry && _snapshotError == null,
      close: () => _showSnapshotRetry(false),
      child: SnapshotPageLink(
        id: 'player-error-network',
        state: SnapshotState.error,
        open: SnapshotTour.requested && widget.active && !_snapshotRetry
            ? () => _showSnapshotRetry(true, error: PlayerError.network)
            : null,
        child: SnapshotPageContent(
          id: 'player-error-network',
          active: _snapshotRetry && _snapshotError == PlayerError.network,
          close: () => _showSnapshotRetry(false),
          child: SnapshotPageLink(
            id: 'player-error-auth',
            state: SnapshotState.error,
            open: SnapshotTour.requested && widget.active && !_snapshotRetry
                ? () => _showSnapshotRetry(
                    true,
                    error: PlayerError.authOrPermission,
                  )
                : null,
            child: SnapshotPageContent(
              id: 'player-error-auth',
              active:
                  _snapshotRetry &&
                  _snapshotError == PlayerError.authOrPermission,
              close: () => _showSnapshotRetry(false),
              child: SnapshotPageLink(
                id: 'player-error-not-found',
                state: SnapshotState.error,
                open: SnapshotTour.requested && widget.active && !_snapshotRetry
                    ? () =>
                          _showSnapshotRetry(true, error: PlayerError.notFound)
                    : null,
                child: SnapshotPageContent(
                  id: 'player-error-not-found',
                  active:
                      _snapshotRetry && _snapshotError == PlayerError.notFound,
                  close: () => _showSnapshotRetry(false),
                  child: SnapshotPageLink(
                    id: 'player-more',
                    state: SnapshotState.menu,
                    open:
                        SnapshotTour.requested &&
                            widget.active &&
                            !_snapshotRetry &&
                            _enabled
                        ? () => _openPanel(PlayerPanel.more)
                        : null,
                    child: SnapshotPageContent(
                      id: 'player-more',
                      active: _panel == PlayerPanel.more,
                      close: _closePanel,
                      child: SnapshotPageLink(
                        id: 'player-hints',
                        state: SnapshotState.expanded,
                        open:
                            SnapshotTour.requested &&
                                widget.active &&
                                !_snapshotRetry &&
                                _panel == PlayerPanel.none &&
                                _enabled
                            ? () => _showSnapshotHints(true)
                            : null,
                        child: SnapshotPageContent(
                          id: 'player-hints',
                          active: _snapshotHints,
                          close: () => _showSnapshotHints(false),
                          child: SnapshotPageLink(
                            id: 'player-online-subtitles',
                            state: SnapshotState.menu,
                            open:
                                SnapshotTour.requested &&
                                    widget.active &&
                                    !_snapshotRetry &&
                                    _panel == PlayerPanel.none &&
                                    _enabled &&
                                    _backend.supportsExternalSubtitles
                                ? () => _openPanel(PlayerPanel.onlineSubtitles)
                                : null,
                            child: SnapshotPageContent(
                              id: 'player-online-subtitles',
                              active: _panel == PlayerPanel.onlineSubtitles,
                              close: _closePanel,
                              child: SnapshotPageLink(
                                id: 'player-alignment',
                                state: SnapshotState.menu,
                                open:
                                    SnapshotTour.requested &&
                                        widget.active &&
                                        !_snapshotRetry &&
                                        _panel == PlayerPanel.none &&
                                        _enabled &&
                                        _backend.supportsExternalSubtitles
                                    ? () => _openPanel(PlayerPanel.alignment)
                                    : null,
                                child: SnapshotPageContent(
                                  id: 'player-alignment',
                                  active: _panel == PlayerPanel.alignment,
                                  close: _closePanel,
                                  child: _buildPlayer(),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );

  Widget _buildPlayer() => AnnotatedRegion<SystemUiOverlayStyle>(
    // The player is always dark, so bars revealed by an edge swipe need
    // light icons whatever the app theme is.
    value: appSystemUiStyle(Brightness.dark),
    child: PlayerTheme(
      child: Focus(
        focusNode: _playerFocus,
        autofocus: true,
        onKeyEvent: _handlePlayerKey,
        child: Scaffold(
          backgroundColor: AppSemanticColors.playerSurface,
          // The video fills the whole screen, camera cutout included; the
          // controls add the system insets themselves (see [_insets]).
          body: MediaQuery.removePadding(
            context: context,
            removeTop: true,
            removeBottom: true,
            removeLeft: true,
            removeRight: true,
            child: PlayerPictureScope(
              kind: _pictureKind,
              child: _television
                  ? _tvBody()
                  : _mobileDisplay
                  ? _mobileBody()
                  : _desktopBody(),
            ),
          ),
        ),
      ),
    ),
  );
}

/// Time label sized by the media length: "00:41:22" for media of an hour
/// or more (VLC style), "41:22" otherwise.
String formatClock(Duration time, Duration reference) {
  if (reference < const Duration(hours: 1)) return formatTime(time);
  final seconds = time.inSeconds.clamp(0, 999999999);
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(seconds ~/ 3600)}:${two(seconds ~/ 60 % 60)}:${two(seconds % 60)}';
}

String formatTime(Duration time) {
  final seconds = time.inSeconds.clamp(0, 999999999);
  final minutes = (seconds ~/ 60 % 60).toString().padLeft(2, '0');
  final rest = (seconds % 60).toString().padLeft(2, '0');
  return seconds >= 3600
      ? '${seconds ~/ 3600}:$minutes:$rest'
      : '$minutes:$rest';
}

/// Parses "ss", "mm:ss" or "h:mm:ss" into a duration.
Duration? parseClock(String text) {
  final parts = text.trim().split(':');
  if (parts.isEmpty || parts.length > 3) return null;
  final numbers = [for (final p in parts) int.tryParse(p.trim())];
  if (numbers.any((n) => n == null || n < 0)) return null;
  var seconds = 0;
  for (final n in numbers) {
    seconds = seconds * 60 + n!;
  }
  return Duration(seconds: seconds);
}

/// Convenience used by the mobile gesture layer.
double _clamp01(double value) => math.min(1, math.max(0, value));
