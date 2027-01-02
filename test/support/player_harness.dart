import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/capabilities/playback/controllers/playback_tools_controller.dart';
import 'package:openplayx/capabilities/playback/controllers/player_controller.dart';
import 'package:openplayx/capabilities/playback/models/playback_intent.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/playback/playback_launcher.dart';
import 'package:openplayx/core/capabilities/media_chapter.dart';
import 'package:openplayx/core/capabilities/media_preview_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/platform/window/window_fullscreen.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/state/player_prefs.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_action.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';

import '../app_test_host.dart';
import '../features/player/player_page_test.dart' show FakeBackend;
import 'shown_controls.dart';

/// Shared player interaction test kit: [PlayerHarness] drives the real page,
/// [ControllerHarness] the controllers alone. Both use a [ControlledBackend]
/// with injectable seek behaviour, the virtual clock of `tester.pump`, and
/// one [InteractionLog] from input to first frame.
///
/// Run with `--dart-define=PLAYER_INTERACTION_LOG=true` to print every log.

enum InteractionEvent {
  /// A key, pointer or button event sent by the test.
  input,

  /// A [PlaybackIntent] reported by the app.
  intent,
  open,
  stop,
  play,
  pause,
  seekSubmitted,

  /// The seek command's future completed; the position may still be old.
  seekAccepted,
  seekFailed,

  /// The backend reported the target position.
  seekConfirmed,

  /// A late confirmation was discarded with its media.
  seekDropped,

  /// A late confirmation of the previous media reached the current one.
  staleReport,
  report,
  firstFrame,
}

@immutable
class InteractionEntry {
  const InteractionEntry(
    this.at,
    this.event, {
    required this.session,
    required this.submissions,
    this.label,
    this.seek,
    this.target,
  });

  /// Virtual time since the log started.
  final Duration at;
  final InteractionEvent event;

  /// Media session: the backend's number of opened media, or for intents the
  /// app's own counter, which also changes on stop.
  final int session;

  /// Seeks submitted so far, this event included.
  final int submissions;

  /// Fixed names only (key, intent kind, error type), never user data.
  final String? label;

  /// 1-based number of the seek this event belongs to.
  final int? seek;

  /// Target or reported position.
  final Duration? target;

  @override
  String toString() => [
    '+${at.inMilliseconds}ms',
    's$session',
    event.name,
    ?label,
    if (seek != null) '#$seek',
    if (target != null) 'target=${target!.inMilliseconds}ms',
    'submissions=$submissions',
  ].join(' ');
}

/// Ordered record of one interaction. It never receives URLs, names or error
/// messages, only their types and counters.
class InteractionLog {
  InteractionLog(this._now) : _start = _now();
  final DateTime Function() _now;
  final DateTime _start;
  final entries = <InteractionEntry>[];
  int _submissions = 0;

  Duration get elapsed => _now().difference(_start);

  void add(
    InteractionEvent event, {
    required int session,
    String? label,
    int? seek,
    Duration? target,
  }) {
    if (event == InteractionEvent.seekSubmitted) _submissions++;
    entries.add(
      InteractionEntry(
        elapsed,
        event,
        session: session,
        submissions: _submissions,
        label: label,
        seek: seek,
        target: target,
      ),
    );
  }

  Iterable<InteractionEntry> of(InteractionEvent event) =>
      entries.where((entry) => entry.event == event);

  Iterable<InteractionEntry> intents(PlaybackIntentKind kind) =>
      of(InteractionEvent.intent).where((entry) => entry.label == kind.name);

  void intent(PlaybackIntent intent) => add(
    InteractionEvent.intent,
    session: intent.session,
    label: intent.kind.name,
    target: intent.target,
  );

  @override
  String toString() => entries.join('\n');
}

/// What the backend does with one seek. Times count from the submission.
@immutable
class SeekBehavior {
  /// Completes the command after [accept] and reports the target after
  /// [confirm]. With [survivesMedia] a report that is still due when other
  /// media opens reaches that media, like an expired native callback.
  const SeekBehavior.after(
    this.confirm, {
    this.accept = Duration.zero,
    this.survivesMedia = false,
  }) : error = null;

  /// Fails the command after [accept] and never moves.
  const SeekBehavior.fails(this.error, {this.accept = Duration.zero})
    : confirm = null,
      survivesMedia = false;

  /// Completes the command but never reports the target.
  const SeekBehavior.silent({this.accept = Duration.zero})
    : confirm = null,
      error = null,
      survivesMedia = false;

  final Duration accept;
  final Duration? confirm;
  final Object? error;
  final bool survivesMedia;
}

/// Timeline of one submitted seek; times are [InteractionLog.elapsed].
class SeekRecord {
  SeekRecord(this.number, this.session, this.target, this.submittedAt);
  final int number;
  final int session;
  final Duration target;
  final Duration submittedAt;
  Duration? acceptedAt, failedAt, confirmedAt, firstFrameAt;

  @override
  String toString() {
    String ms(Duration? at, [String none = '-']) =>
        at == null ? none : '${at.inMilliseconds}ms';
    return '#$number s$session target=${ms(target)} '
        'submitted=${ms(submittedAt)} accepted=${ms(acceptedAt)} '
        'failed=${ms(failedAt)} confirmed=${ms(confirmedAt)} '
        'firstFrame=${ms(firstFrameAt, 'N/A')}';
  }
}

/// [FakeBackend] with a real session: play and pause keep the position,
/// and every seek follows a [SeekBehavior] on the virtual clock.
class ControlledBackend extends FakeBackend {
  ControlledBackend(
    this.log, {
    this.startPosition = Duration.zero,
    this.duration = const Duration(minutes: 10),
    this.seekBehavior = const SeekBehavior.after(Duration.zero),
    this.reportsFrames = false,
  });

  final InteractionLog log;

  /// Applied to the media opened next.
  Duration startPosition, duration;

  /// Used once [nextSeeks] is empty.
  SeekBehavior seekBehavior;

  /// Behaviour of the next seeks, in order. Different [SeekBehavior.confirm]
  /// times deliver the reports out of order.
  final nextSeeks = <SeekBehavior>[];

  /// Whether the engine counts displayed pictures. Without that signal the
  /// first frame of a seek is unknown (N/A), as on some real engines.
  final bool reportsFrames;

  /// Time from the confirmed position to the first frame.
  Duration frameDelay = Duration.zero;

  /// The disc that plays, if any, and what was asked of it.
  PlayerDiscState? disc;
  int discRequests = 0;
  final discTitles = <int>[];
  final discActions = <PlayerDiscAction>[];
  final discPointers = <(Offset, bool)>[];
  final deinterlaceModes = <PlayerDeinterlace>[];

  @override
  Future<PlayerDiscState?> getDiscState() async {
    discRequests++;
    return disc;
  }

  @override
  Future<void> setDiscTitle(int id) async {
    discTitles.add(id);
    disc = PlayerDiscState(
      titles: disc!.titles,
      current: id,
      menuActive: id == 0,
    );
  }

  @override
  Future<void> sendDiscAction(PlayerDiscAction action) async =>
      discActions.add(action);

  @override
  bool get supportsDiscPointer => true;

  @override
  Future<void> sendDiscPointer(Offset position, {bool click = false}) async =>
      discPointers.add((position, click));

  final enhancements = <PlayerEnhancement>[];

  /// What the engine makes of the chosen mode, if not the same.
  PlayerEnhancement? limitedEnhancement;

  @override
  bool get supportsEnhancement => true;

  @override
  bool enhancementAvailable = true;

  @override
  PlayerEnhancementLimit? enhancementLimit;

  @override
  Map<String, PlayerEnhancement> enhancementLimits = const {};

  @override
  void restoreEnhancementLimits(Map<String, PlayerEnhancement> limits) =>
      enhancementLimits = limits;

  int enhancementRetries = 0;

  @override
  Future<void> retryEnhancement() async {
    enhancementRetries++;
    changeEnhancement();
  }

  /// What the engine makes of the chosen mode changes while it plays.
  void changeEnhancement({
    PlayerEnhancement? active,
    PlayerEnhancementLimit? limit,
    Map<String, PlayerEnhancement> limits = const {},
    bool available = true,
  }) {
    limitedEnhancement = active;
    enhancementLimit = limit;
    enhancementLimits = limits;
    enhancementAvailable = available;
    notifyListeners();
  }

  @override
  PlayerEnhancement get activeEnhancement =>
      limitedEnhancement ?? enhancements.lastOrNull ?? PlayerEnhancement.off;

  @override
  Future<void> setEnhancement(PlayerEnhancement mode) async =>
      enhancements.add(mode);

  final highlights = <bool>[];

  @override
  bool get supportsHighlights => true;

  @override
  bool get activeHighlights => highlights.lastOrNull ?? false;

  @override
  Future<void> setHighlights(bool enabled) async => highlights.add(enabled);

  /// The models that [setSmoothMotion] got, null for off.
  final smoothMotionModels = <String?>[];
  bool smoothMotionSupported = false;
  PlayerSmoothMotion? smoothMotionStatus;

  void changeSmoothMotion({bool? supported, PlayerSmoothMotion? status}) {
    smoothMotionSupported = supported ?? smoothMotionSupported;
    smoothMotionStatus = status ?? smoothMotionStatus;
    notifyListeners();
  }

  @override
  bool get supportsSmoothMotion => smoothMotionSupported;

  @override
  PlayerSmoothMotion get smoothMotion => smoothMotionModels.lastOrNull == null
      ? PlayerSmoothMotion.off
      : smoothMotionStatus ?? PlayerSmoothMotion.active;

  @override
  Future<void> setSmoothMotion(String? model) async =>
      smoothMotionModels.add(model);

  final volumeLevelings = <PlayerVolumeLeveling>[];
  bool volumeLevelingSupported = true;
  bool? volumeLevelingActiveOverride;

  @override
  bool get supportsVolumeLeveling => volumeLevelingSupported;

  @override
  bool get activeVolumeLeveling =>
      volumeLevelingActiveOverride ??
      (volumeLevelings.lastOrNull ?? PlayerVolumeLeveling.off) !=
          PlayerVolumeLeveling.off;

  @override
  Future<void> setVolumeLeveling(PlayerVolumeLeveling mode) async {
    volumeLevelings.add(mode);
    notifyListeners();
  }

  @override
  bool get supportsDeinterlace => true;

  @override
  Future<void> setDeinterlace(PlayerDeinterlace mode) async =>
      deinterlaceModes.add(mode);

  /// Media opened so far.
  int session = 0;
  int _displayed = 0;
  final records = <SeekRecord>[];

  /// Seek commands whose future has not completed, and their maximum.
  int inFlight = 0, maxInFlight = 0;

  final _timers = <Timer>{};
  void _after(Duration delay, void Function() action) {
    if (delay <= Duration.zero) {
      scheduleMicrotask(() {
        if (!released) action();
      });
      return;
    }
    late final Timer timer;
    timer = Timer(delay, () {
      _timers.remove(timer);
      action();
    });
    _timers.add(timer);
  }

  void _log(InteractionEvent event, {String? label, SeekRecord? seek}) =>
      log.add(
        event,
        session: session,
        label: label,
        seek: seek?.number,
        target: seek?.target,
      );

  /// Reports a snapshot as the engine would; omitted fields keep their value.
  /// Use an old [position] for a stale report.
  void report({
    PlaybackStatus? status,
    Duration? position,
    Duration? duration,
    bool? canSeek,
    bool? isBuffering,
  }) {
    log.add(
      InteractionEvent.report,
      session: session,
      label: status?.name,
      target: position,
    );
    _emit(
      status: status,
      position: position,
      duration: duration,
      canSeek: canSeek,
      isBuffering: isBuffering,
    );
  }

  void _emit({
    PlaybackStatus? status,
    Duration? position,
    Duration? duration,
    bool? canSeek,
    bool? isBuffering,
    double? speed,
    int? volume,
  }) => value = PlayerSnapshot(
    status: status ?? value.status,
    position: position ?? value.position,
    duration: duration ?? value.duration,
    canSeek: canSeek ?? value.canSeek,
    isBuffering: isBuffering ?? value.isBuffering,
    speed: speed ?? value.speed,
    volume: volume ?? value.volume,
    videoSize: value.videoSize,
    readSpeedMBps: value.readSpeedMBps,
    videoOutput: value.videoOutput,
  );

  /// Reported while media opens, before it plays once [openGate] is done.
  List<PlaybackStatus> opening = const [];
  Future<void>? openGate;

  /// Takes media and stays idle, like libVLC until its player exists.
  bool startsLate = false;

  @override
  Future<void> open(Uri uri) async {
    if (this.fail) throw StateError('test failure');
    opened.add(uri);
    session++;
    _displayed = 1;
    _log(InteractionEvent.open);
    for (final status in opening) {
      value = PlayerSnapshot(status: status);
    }
    await openGate;
    if (startsLate) {
      value = const PlayerSnapshot();
      return;
    }
    value = PlayerSnapshot(
      status: PlaybackStatus.playing,
      position: startPosition,
      duration: duration,
      canSeek: duration > Duration.zero,
      speed: value.speed,
      volume: value.volume,
    );
  }

  @override
  Future<void> play() async {
    _log(InteractionEvent.play);
    _emit(
      status: PlaybackStatus.playing,
      position: value.status == PlaybackStatus.ended ? Duration.zero : null,
    );
  }

  @override
  Future<void> pause() async {
    _log(InteractionEvent.pause);
    _emit(status: PlaybackStatus.paused);
  }

  /// Time a stop takes, with the media still reported, on the virtual clock.
  Duration stopTime = Duration.zero;

  /// Thrown by [stop] once [stopTime] is over.
  Object? stopError;

  @override
  Future<void> stop() async {
    _log(InteractionEvent.stop);
    if (stopTime > Duration.zero) await Future<void>.delayed(stopTime);
    if (stopError case final error?) throw error;
    await super.stop();
  }

  /// Speed commands sent, also those that fail or are still running.
  final speedRequests = <double>[];

  /// Time each speed command takes on the virtual clock.
  Duration speedDelay = Duration.zero;

  /// Error of a command for this speed, null when it works.
  Object? Function(double speed)? speedError;

  /// Speed commands that run now, and their maximum.
  int speedsInFlight = 0, maxSpeedsInFlight = 0;

  @override
  Future<void> setSpeed(double speed) async {
    speedRequests.add(speed);
    if (++speedsInFlight > maxSpeedsInFlight) {
      maxSpeedsInFlight = speedsInFlight;
    }
    try {
      if (speedDelay > Duration.zero) {
        final done = Completer<void>();
        _after(speedDelay, done.complete);
        await done.future;
      }
      if (speedError?.call(speed) case final error?) throw error;
    } finally {
      speedsInFlight--;
    }
    await super.setSpeed(speed);
    _emit(speed: speed);
  }

  /// Tracks of the media, when not those of [FakeBackend]; listing them waits
  /// for [tracksGate].
  List<PlayerAudioTrack>? audioTracks;
  List<PlayerSubtitleTrack>? subtitleTracks;
  Future<void>? tracksGate;

  @override
  Future<List<PlayerAudioTrack>> getAudioTracks() async {
    await tracksGate;
    return audioTracks ?? await super.getAudioTracks();
  }

  @override
  Future<List<PlayerSubtitleTrack>> getSubtitleTracks() async {
    await tracksGate;
    return subtitleTracks ?? await super.getSubtitleTracks();
  }

  /// Holds volume commands back until it completes.
  Future<void>? volumeGate;

  /// Whether subtitle files can be added, and so aligned.
  bool externalSubtitles = false;

  @override
  bool get supportsExternalSubtitles => externalSubtitles;

  /// Whether pictures can be saved and subtitles resized.
  bool snapshots = false, subtitleSizes = false;

  @override
  bool get supportsSnapshot => snapshots;

  @override
  bool get supportsSubtitleScale => subtitleSizes;

  /// Error of every volume command, null when they work.
  Object? volumeError;

  @override
  Future<void> setVolume(int volume) async {
    await volumeGate;
    if (volumeError case final error?) throw error;
    await super.setVolume(volume);
    _emit(volume: volume);
  }

  /// Counters of the engine; without it only [reportsFrames] counts.
  PlayerStats Function()? stats;

  @override
  Future<PlayerStats?> getStats() => stats != null
      ? Future.value(stats!())
      : reportsFrames
      ? Future.value(PlayerStats(displayedPictures: _displayed))
      : super.getStats();

  @override
  Future<void> seek(Duration position) {
    seeks.add(position);
    final behavior = nextSeeks.isEmpty ? seekBehavior : nextSeeks.removeAt(0);
    final record = SeekRecord(
      records.length + 1,
      session,
      position,
      log.elapsed,
    );
    records.add(record);
    _log(InteractionEvent.seekSubmitted, seek: record);
    if (++inFlight > maxInFlight) maxInFlight = inFlight;
    final command = Completer<void>();
    _after(behavior.accept, () {
      inFlight--;
      final error = behavior.error;
      if (error == null) {
        record.acceptedAt = log.elapsed;
        _log(InteractionEvent.seekAccepted, seek: record);
        command.complete();
      } else {
        record.failedAt = log.elapsed;
        _log(
          InteractionEvent.seekFailed,
          seek: record,
          label: '${error.runtimeType}',
        );
        command.completeError(error);
      }
    });
    final confirm = behavior.confirm;
    if (confirm != null) {
      _after(confirm, () => _confirm(record, behavior.survivesMedia));
    }
    return command.future;
  }

  void _confirm(SeekRecord record, bool survivesMedia) {
    final stale = record.session != session;
    final active =
        value.status == PlaybackStatus.playing ||
        value.status == PlaybackStatus.paused;
    if (!active || stale && !survivesMedia) {
      _log(InteractionEvent.seekDropped, seek: record);
      return;
    }
    if (stale) {
      _log(InteractionEvent.staleReport, seek: record);
    } else {
      record.confirmedAt = log.elapsed;
      _log(InteractionEvent.seekConfirmed, seek: record);
    }
    _emit(position: record.target);
    if (stale) return;
    if (!reportsFrames) {
      _log(InteractionEvent.firstFrame, seek: record, label: 'N/A');
      return;
    }
    _after(frameDelay, () {
      if (record.session != session) return;
      _displayed++;
      record.firstFrameAt = log.elapsed;
      _log(InteractionEvent.firstFrame, seek: record);
    });
  }

  @override
  void dispose() {
    for (final timer in _timers) {
      timer.cancel();
    }
    _timers.clear();
    super.dispose();
  }
}

abstract class _Harness {
  _Harness(this.tester, this.log, this.backend) {
    addTearDown(() {
      if (const bool.fromEnvironment('PLAYER_INTERACTION_LOG')) {
        debugPrint('${tester.testDescription}\n$log\n$_records');
      }
    });
  }
  final WidgetTester tester;
  final InteractionLog log;
  final ControlledBackend backend;
  int _media = 0;

  String get _records => backend.records.join('\n');

  /// The app's shown position: a pending seek target, else the backend's.
  PlaybackToolsController get tools;

  /// Thumbnails of the media opened next; none by default.
  MediaPreviews? previews;

  /// Chapters of the media opened next.
  List<MediaChapter> chapters = const [];

  SourceSelection nextSelection() {
    final id = ++_media;
    return SourceSelection(
      'media-$id',
      PlayableStream(
        Uri.https('media.example.test', '/$id'),
        previews: previews,
        chapters: chapters,
      ),
    );
  }

  /// Lets [total] of virtual time pass while the playing media advances and
  /// reports its position every [every]. `tester.pump(d)` passes time without
  /// position reports.
  Future<void> playFor(
    Duration total, {
    Duration every = const Duration(milliseconds: 250),
  }) async {
    for (var left = total; left > Duration.zero; left -= every) {
      final step = left < every ? left : every;
      await tester.pump(step);
      final value = backend.value;
      if (value.status == PlaybackStatus.playing) {
        backend.report(position: value.position + step * value.speed);
      }
    }
    await tester.pump();
  }
}

/// The controllers without a page, for command and state tests.
class ControllerHarness extends _Harness {
  ControllerHarness._(super.tester, super.log, super.backend) {
    controller = PlayerController(
      backend: backend,
      sources: _sources,
      attempt: (action) async {
        try {
          await action();
          return true;
        } catch (_) {
          return false;
        }
      },
      canControl: () => controller.canControlMedia,
      onSaveFailed: () {},
      onTitle: (_) {},
      onSleepFinished: () {},
      onCommandFailed: () {},
      onStatusChanged: () {},
      onBoostEnded: () {},
      onIntent: log.intent,
      now: tester.binding.clock.now,
    );
    addTearDown(() async {
      controller.dispose();
      await controller.releaseStream();
      backend.dispose();
      await _sources.dispose();
    });
  }

  /// Opens a first media, playing at [position].
  static Future<ControllerHarness> open(
    WidgetTester tester, {
    Duration position = Duration.zero,
    Duration duration = const Duration(minutes: 10),
    SeekBehavior seekBehavior = const SeekBehavior.after(Duration.zero),
    bool reportsFrames = false,
  }) async {
    final log = InteractionLog(tester.binding.clock.now);
    final harness = ControllerHarness._(
      tester,
      log,
      ControlledBackend(
        log,
        startPosition: position,
        duration: duration,
        seekBehavior: seekBehavior,
        reportsFrames: reportsFrames,
      ),
    );
    await harness.openNext();
    return harness;
  }

  final _sources = SourceManager();
  late final PlayerController controller;
  @override
  PlaybackToolsController get tools => controller.tools;

  /// Switches to another media.
  Future<void> openNext() async {
    final media = nextSelection();
    controller.beginMedia(media.name);
    await controller.openSelection(media);
    await tester.pump();
  }
}

/// The real [PlayerPage] for one kind of input, playing its first media.
class PlayerHarness extends _Harness {
  PlayerHarness._(super.tester, super.log, super.backend);

  static const _window = MethodChannel('openplayx/window-harness');

  /// Whether the controls are asked for after media was opened.
  bool showsControls = true;

  /// With [appearance] the player follows its settings instead of [prefs].
  static Future<PlayerHarness> open(
    WidgetTester tester,
    AppInteraction interaction, {
    Duration position = Duration.zero,
    Duration duration = const Duration(minutes: 10),
    SeekBehavior seekBehavior = const SeekBehavior.after(Duration.zero),
    bool reportsFrames = false,
    PlayerPrefs prefs = const PlayerPrefs(),
    AppThemeController? appearance,
    TargetPlatform? platform,
    Size? size,
    Widget Function(Widget page)? wrap,
    MediaPreviews? previews,
    List<MediaChapter> chapters = const [],
    LibraryService? library,
    MediaSelector? selectMedia,
    VoidCallback? onAssistantPressed,
    bool showsControls = true,
  }) async {
    final desktop = interaction == AppInteraction.desktop;
    debugDefaultTargetPlatformOverride =
        platform ?? (desktop ? TargetPlatform.macOS : TargetPlatform.android);
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize =
        size ??
        (interaction == AppInteraction.mobile
            ? const Size(844, 390)
            : const Size(1280, 720));
    addTearDown(tester.view.reset);

    final log = InteractionLog(tester.binding.clock.now);
    final backend = ControlledBackend(
      log,
      startPosition: position,
      duration: duration,
      seekBehavior: seekBehavior,
      reportsFrames: reportsFrames,
    );
    final harness = PlayerHarness._(tester, log, backend)
      ..showsControls = showsControls
      ..previews = previews
      ..chapters = chapters;
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(_window, (call) async {
      if (call.method != 'setFullScreen') return false;
      harness.fullscreenCalls.add(call.arguments as bool);
      return call.arguments;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(_window, null));

    Widget page(PlayerPrefs prefs) => PlayerPage(
      backend: backend,
      prefs: appearance == null ? prefs : null,
      fullscreen: desktop ? WindowFullscreen(channel: _window) : null,
      onExit: () => harness.exits++,
      onIntent: log.intent,
      now: tester.binding.clock.now,
      libraryService: library,
      selectMedia: selectMedia,
      onAssistantPressed: onAssistantPressed,
    );
    harness._show = (prefs) => tester.pumpWidget(
      AppExperience(
        television: interaction == AppInteraction.tv,
        child: appearance == null
            ? TestApp(home: wrap?.call(page(prefs)) ?? page(prefs))
            : OpenPlayXApp(
                appearance: appearance,
                home: wrap?.call(page(prefs)) ?? page(prefs),
              ),
      ),
    );
    await harness._show(prefs);
    await tester.pumpAndSettle();
    await harness.openNext();
    return harness;
  }

  late final Future<void> Function(PlayerPrefs prefs) _show;

  /// Changes the preferences of the open player.
  Future<void> setPrefs(PlayerPrefs prefs) => _show(prefs);

  final fullscreenCalls = <bool>[];

  /// Times the page asked its host to leave the player.
  int exits = 0;

  PlayerPageState get page => tester.state(find.byType(PlayerPage));
  @override
  PlaybackToolsController get tools => page.controller.tools;

  /// Switches to another media.
  Future<void> openNext() async {
    showsControls
        ? await page.playSelectionShown(nextSelection())
        : await page.playSelection(nextSelection());
    await tester.pumpAndSettle();
  }

  // ---- Logged input. None of these waits; pump afterwards. ---------------

  void _input(String label) =>
      log.add(InteractionEvent.input, session: backend.session, label: label);

  String _name(LogicalKeyboardKey key) => key.debugName ?? '${key.keyId}';

  /// Remote keys without a physical key of the same name, which the test
  /// framework needs; any known key serves, the player reads logical keys.
  static final _physical = {
    LogicalKeyboardKey.goBack: PhysicalKeyboardKey.escape,
    LogicalKeyboardKey.mediaAudioTrack: PhysicalKeyboardKey.keyB,
    LogicalKeyboardKey.question: PhysicalKeyboardKey.slash,
  };

  Future<void> keyDown(LogicalKeyboardKey key) {
    _input('down ${_name(key)}');
    return tester.sendKeyDownEvent(key, physicalKey: _physical[key]);
  }

  Future<void> keyRepeat(LogicalKeyboardKey key) {
    _input('repeat ${_name(key)}');
    return tester.sendKeyRepeatEvent(key, physicalKey: _physical[key]);
  }

  Future<void> keyUp(LogicalKeyboardKey key) {
    _input('up ${_name(key)}');
    return tester.sendKeyUpEvent(key, physicalKey: _physical[key]);
  }

  /// Down and up.
  Future<void> press(LogicalKeyboardKey key) async {
    await keyDown(key);
    await keyUp(key);
  }

  Future<void> tap(Finder finder) => tapAt(tester.getCenter(finder));

  Future<void> tapAt(Offset at) {
    _input('tap');
    return tester.tapAt(at);
  }

  /// A mouse click with [button], e.g. [kSecondaryButton].
  Future<void> click(Offset at, {int button = kPrimaryButton}) {
    _input('click $button');
    return tester.tapAt(at, kind: PointerDeviceKind.mouse, buttons: button);
  }

  /// One wheel event, or one of a trackpad the system presents as a wheel.
  Future<void> scroll(Offset at, Offset delta) {
    _input('scroll');
    return tester.sendEventToBinding(
      PointerScrollEvent(position: at, scrollDelta: delta),
    );
  }

  Future<HarnessPointer> pointerDown(
    Offset at, {
    PointerDeviceKind kind = PointerDeviceKind.touch,
    int buttons = kPrimaryButton,
  }) async {
    _input('pointer down');
    final pointer = tester.nextPointer;
    final gesture = await tester.startGesture(at, kind: kind, buttons: buttons);
    return HarnessPointer._(this, gesture, pointer, kind, at, buttons);
  }

  /// A mouse resting at [at], without a button.
  Future<HarnessMouse> mouse(Offset at) async {
    _input('mouse enter');
    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(gesture.removePointer);
    await gesture.addPointer(location: at);
    return HarnessMouse._(this, gesture);
  }

  /// Two fingers on a trackpad: the engines report them as a pan and zoom of
  /// their own, never as [scroll].
  Future<HarnessTrackpad> trackpad(Offset at) async {
    _input('trackpad start');
    final gesture = await tester.createGesture(
      kind: PointerDeviceKind.trackpad,
    );
    await gesture.panZoomStart(at);
    return HarnessTrackpad._(this, gesture, at);
  }

  Finder get seekBar => find.byKey(const Key('playback-progress'));

  /// A point on the video, as fractions of its size.
  Offset videoAt(double x, double y) {
    final rect = tester.getRect(find.byKey(const Key('video-gestures')));
    return rect.topLeft + Offset(rect.width * x, rect.height * y);
  }

  /// Gives a TV control ('play', 'seek', 'subtitles', …) the focus.
  Future<void> focusTv(String control) async {
    tester
        .widget<TvAction>(find.byKey(ValueKey('tv-player-$control')))
        .focusNode!
        .requestFocus();
    await tester.pump();
  }
}

/// A pointer held down, with every event logged.
class HarnessPointer {
  HarnessPointer._(
    this._harness,
    this._gesture,
    this._pointer,
    this._kind,
    this._at,
    this._buttons,
  );
  final PlayerHarness _harness;
  final TestGesture _gesture;
  final int _pointer;
  final PointerDeviceKind _kind;
  Offset _at;
  int _buttons;

  Future<void> moveBy(Offset delta) {
    _harness._input('pointer move');
    return _move(delta);
  }

  /// Presses or releases further mouse buttons. While any button is held the
  /// engines report that as a move with other [buttons], not a down or up.
  Future<void> setButtons(int buttons) {
    _harness._input('pointer buttons $buttons');
    _buttons = buttons;
    return _move(Offset.zero);
  }

  Future<void> _move(Offset delta) => _gesture.updateWithCustomEvent(
    PointerMoveEvent(
      viewId: _harness.tester.view.viewId,
      pointer: _pointer,
      kind: _kind,
      device: _kind == PointerDeviceKind.mouse ? 1 : 0,
      position: _at += delta,
      delta: delta,
      buttons: _buttons,
    ),
  );

  Future<void> up() {
    _harness._input('pointer up');
    return _gesture.up();
  }

  Future<void> cancel() {
    _harness._input('pointer cancel');
    return _gesture.cancel();
  }
}

/// A mouse that hovers, with every event logged.
class HarnessMouse {
  HarnessMouse._(this._harness, this._gesture);
  final PlayerHarness _harness;
  final TestGesture _gesture;

  /// Hovers, or drags while the button is down.
  Future<void> moveTo(Offset at) {
    _harness._input('mouse move');
    return _gesture.moveTo(at);
  }

  Future<void> down(Offset at) {
    _harness._input('mouse down');
    return _gesture.down(at);
  }

  Future<void> up() {
    _harness._input('mouse up');
    return _gesture.up();
  }

  /// Leaves the window.
  Future<void> leave() {
    _harness._input('mouse leave');
    return _gesture.removePointer();
  }
}

/// Fingers on a trackpad, with every event logged. The cursor stays in place.
class HarnessTrackpad {
  HarnessTrackpad._(this._harness, this._gesture, this._at);
  final PlayerHarness _harness;
  final TestGesture _gesture;
  final Offset _at;
  Offset _pan = Offset.zero;

  /// [scale] is the total one since the start.
  Future<void> moveBy(Offset delta, {double scale = 1}) {
    _harness._input('trackpad move');
    return _gesture.panZoomUpdate(_at, pan: _pan += delta, scale: scale);
  }

  Future<void> up() {
    _harness._input('trackpad end');
    return _gesture.panZoomEnd();
  }
}
