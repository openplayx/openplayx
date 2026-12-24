import 'dart:async';
import 'dart:io';

import '../../../data/analytics/analytics_device.dart';
import '../../../data/analytics/analytics_service.dart';
import '../../../data/analytics/playback_analytics.dart';
import '../../../data/analytics/playback_startup_reporting.dart';
import '../../../core/diagnostics/playback_startup.dart';
import '../adapters/file_chapters.dart';
import '../adapters/player_engines.dart';
import '../adapters/video_decoding.dart';
import '../../display/screen_awake.dart';

import 'package:flutter/foundation.dart';
import 'package:openplayx_playback/playback.dart';

import '../../../data/diagnostics/diagnostics_bootstrap.dart';
import '../playback_launcher.dart';
import '../smart_playlist.dart';
import '../../../core/capabilities/media_chapter.dart';
import '../../../core/capabilities/source_capability.dart';
import '../../../data/files/local_media_picker.dart';
import '../../../data/remote_access/remote_transport.dart';
import '../../../data/sources/source_config.dart';
import '../../sources/source_manager.dart';
import '../../library/library_service.dart';
import '../../speech/recognized_subtitles.dart';
import '../../speech/subtitle_generation_service.dart';
import '../models/chapter_list.dart';
import '../models/episode_queue.dart';
import '../models/playback_intent.dart';
import '../models/player_state.dart';
import 'audio_track_controller.dart';
import 'media_info_controller.dart';
import 'media_preview_controller.dart';
import 'playback_history.dart';
import 'playback_tools_controller.dart';
import 'disc_controller.dart';
import 'player_attempt.dart';
import 'subtitle_controller.dart';
import 'subtitle_alignment_controller.dart';

/// Entry point of the player logic: holds the backend and the media being
/// played, opens and stops media, and owns the feature controllers, which
/// it resets whenever the media changes. The view drives the UI around it
/// (controls, panels, dialogs) through the callbacks.
class PlayerController extends ChangeNotifier {
  PlayerController({
    required this.backend,
    required this.sources,
    required PlayerAttempt attempt,
    required bool Function() canControl,
    required void Function() onSaveFailed,
    required void Function(String title) onTitle,
    required void Function() onSleepFinished,
    required this.onCommandFailed,
    required this.onStatusChanged,
    required this.onBoostEnded,
    LibraryService? library,
    RecognizedSubtitleRepository? recognizedSubtitles,
    ScreenAwakeSession? screenAwake,
    PlaybackIntentObserver? onIntent,
    Duration Function()? resumeRewind,
    DateTime Function() now = DateTime.now,
  }) : _screenAwake = screenAwake ?? ScreenAwakeSession() {
    history = PlaybackHistory(
      backend: backend,
      attempt: attempt,
      library: library,
      onSaveFailed: onSaveFailed,
      onTitle: onTitle,
      onRegistered: refreshEpisodes,
      currentStream: () => _stream,
      seek: (target) => tools.seekToResume(target),
      position: () => tools.confirmedPosition,
      resumeRewind: resumeRewind,
      tracksPosition: () => disc.tracksPosition,
      choseStart: () => disc.choseStart,
      onTracked: () {
        onPlayback();
        unawaited(subtitles.reloadSaved());
        _tracked = true;
        _restoreSubtitle();
      },
    );
    tools = PlaybackToolsController(
      backend: backend,
      attempt: attempt,
      command: command,
      canControl: canControl,
      resumeAt: history.resumeAt,
      onSleepFinished: onSleepFinished,
      onSeek: history.sought,
      onSeekFailed: _reportSeekFailure,
      now: now,
      onIntent: onIntent == null
          ? null
          : (kind, {target}) => onIntent(
              PlaybackIntent(kind, session: _mediaEpoch, target: target),
            ),
    );
    audio = AudioTrackController(backend: backend, attempt: attempt);
    subtitles = SubtitleController(
      backend: backend,
      attempt: attempt,
      currentRef: () => history.session.ref,
      choices: history,
      repository:
          recognizedSubtitles ??
          LibraryRecognizedSubtitles(
            () async => (await history.ensureLibrary()).db,
            changes: () => SubtitleGenerationService.current?.changes,
          ),
    );
    alignment = SubtitleAlignmentController(
      subtitles: subtitles,
      duration: () => backend.value.duration,
    );
    info = MediaInfoController(backend: backend);
    previews = MediaPreviewController(now: now);
    disc = DiscController(
      backend: backend,
      attempt: attempt,
      onTitleChanged: _discTitleChanged,
      onTitleSettling: () {
        unawaited(_readTitleChapters());
        if (disc.cameFromMenu && !disc.menuActive) {
          unawaited(subtitles.follow());
        }
        _restoreSubtitle();
      },
    );
    disc.addListener(_restoreSubtitle);
    backend.addListener(onPlayback);
  }

  /// Chapters and the loop belong to the title that was left.
  void _discTitleChanged() {
    if (_disposed) return;
    tools.clearAb();
    _openChapters(const []);
    notifyListeners();
  }

  /// The first answers may still be about the title that was left.
  Future<void> _readTitleChapters() async {
    final epoch = _mediaEpoch, title = disc.current;
    final chapters = await readFileChapters(backend);
    if (_disposed || epoch != _mediaEpoch || title != disc.current) return;
    if (listEquals(
      [for (final chapter in chapters) (chapter.start, chapter.name)],
      [for (final chapter in _rawChapters) (chapter.start, chapter.name)],
    )) {
      return;
    }
    _rawChapters = chapters;
    notifyListeners();
  }

  final PlayerBackend backend;
  final SourceManager sources;
  final ScreenAwakeSession _screenAwake;

  void _syncScreenAwake() => _screenAwake.setPlaying(
    !_disposed &&
        !_state.closing &&
        !_state.background &&
        _state.hasMedia &&
        backend.value.status == PlaybackStatus.playing,
  );

  /// A playback command failed; the controls should show the error.
  final void Function() onCommandFailed;

  /// The playback status changed (playing, paused, ended…).
  final void Function() onStatusChanged;

  /// The long-press boost ended because playback stopped playing.
  final void Function() onBoostEnded;

  late final PlaybackHistory history;
  late final PlaybackToolsController tools;
  late final AudioTrackController audio;
  late final SubtitleController subtitles;
  late final SubtitleAlignmentController alignment;
  late final MediaInfoController info;
  late final DiscController disc;

  /// Thumbnails of the current stream; they never touch the [backend].
  late final MediaPreviewController previews;

  /// As the source or the file lists them.
  List<MediaChapter> _rawChapters = const [];

  /// Until the new file is open the engine may still tell those of the old.
  bool _askFile = false;
  ({List<MediaChapter> raw, Duration duration, ChapterList list})? _chapters;

  /// Chapters of the current media, checked against its duration.
  ChapterList get chapters {
    final raw = _rawChapters, duration = backend.value.duration;
    final last = _chapters;
    if (last != null && last.raw == raw && last.duration == duration) {
      return last.list;
    }
    final list = ChapterList(raw, duration);
    _chapters = (raw: raw, duration: duration, list: list);
    return list;
  }

  void _openChapters(List<MediaChapter> chapters) {
    _rawChapters = chapters;
    _askFile = false;
  }

  /// Asks the engine once per opened media, when the source knew none.
  void _readFileChapters(PlayerSnapshot snapshot) {
    if (!_askFile ||
        _rawChapters.isNotEmpty ||
        snapshot.duration <= Duration.zero ||
        snapshot.status != PlaybackStatus.playing &&
            snapshot.status != PlaybackStatus.paused) {
      return;
    }
    _askFile = false;
    final epoch = _mediaEpoch, before = _rawChapters;
    unawaited(
      readFileChapters(backend).then((chapters) {
        if (_disposed ||
            epoch != _mediaEpoch ||
            !identical(before, _rawChapters) ||
            chapters.isEmpty) {
          return;
        }
        _rawChapters = chapters;
        notifyListeners();
      }),
    );
  }

  EpisodeQueue _episodes = EpisodeQueue.empty;

  /// The episodes around the current media; empty when it has none.
  EpisodeQueue get episodes => _episodes;

  /// Reads them again, as the library may have changed. Does nothing before
  /// the library is open: it calls this once it knows the media.
  void refreshEpisodes() {
    final library = history.library, ref = history.session.ref;
    if (_disposed || library == null || ref == null) return;
    try {
      _episodes = EpisodeQueue.load(library, ref);
    } catch (_) {
      // Playback goes on without them.
      _episodes = EpisodeQueue.empty;
    }
    notifyListeners();
  }

  PlayerState _state = const PlayerState();
  PlayerState get state => _state;
  bool _disposed = false;
  PlayableStream? _stream;
  Future<void>? _streamRecovery;
  int _mediaEpoch = 0;

  /// Identity of the current media; changes when media is opened or stopped.
  int get mediaEpoch => _mediaEpoch;

  /// Source of the current stream, watched for LAN / remote access moves.
  String? _remoteSource;
  StreamSubscription<String>? _pathChanges;

  /// A non-local path for the current source means remote access through a
  /// relay (server traffic).
  void _refreshRemote() {
    if (_disposed) return;
    _pathChanges ??= RemoteTransport.pathChanges.listen((id) {
      if (id == _remoteSource) _refreshRemote();
    });
    final path = _remoteSource == null
        ? null
        : RemoteTransport.selectedPaths[_remoteSource];
    final config = sources.configs
        .where((c) => c.id == _remoteSource)
        .firstOrNull;
    final route = _remoteSource == '@local' || config?.kind == SourceKind.local
        ? 'local'
        : path != null
        ? (path.$1 ? 'direct' : 'relay')
        : config != null && config.remoteAccess == null
        ? 'direct'
        : null;
    if (route != null) _analytics.startup?.context({'route': route});
    final remote = path != null && !path.$1;
    if (remote != _state.remote) _set(_state.copyWith(remote: remote));
  }

  PlaybackStatus _lastStatus = PlaybackStatus.idle;

  // The remembered subtitle is applied once per media, when it plays and
  // its library record is known.
  bool _tracked = false, _played = false, _restored = false;
  late final _analytics = PlaybackAnalytics(
    emit: (event, properties) {
      unawaited(AnalyticsService.instance.capture(event, properties));
    },
    readDecoding: () => readVideoDecoding(backend),
    readDevice: AnalyticsDevice.properties,
  );

  Timer? _presentationTimer;
  bool _presentationReady = false;
  PlaybackStartup? _presentationInFlight;
  bool? _presentationAudioOnly;

  Future<void> _openBackend(Uri uri) async {
    final startup = _analytics.startup;
    final epoch = _mediaEpoch;
    if (startup?.pending == true) {
      startup!.mark('open_started_ms');
      startup.context({'startup_stage': 'player_open'});
      _presentationReady = false;
      _presentationTimer?.cancel();
      _presentationTimer = Timer.periodic(const Duration(milliseconds: 100), (
        _,
      ) {
        unawaited(_samplePresentation());
      });
    }
    disc.open(uri);
    await backend.open(uri);
    if (!_disposed && epoch == _mediaEpoch) {
      _askFile = true;
      _readFileChapters(backend.value);
    }
    if (!_disposed &&
        epoch == _mediaEpoch &&
        identical(startup, _analytics.startup)) {
      _presentationReady = true;
      startup?.context({'startup_stage': 'first_output'});
      unawaited(_samplePresentation());
    }
  }

  Future<void> _samplePresentation() async {
    final startup = _analytics.startup;
    if (_disposed || startup == null || !startup.pending) {
      _presentationTimer?.cancel();
      return;
    }
    if (identical(_presentationInFlight, startup) || !_presentationReady) {
      return;
    }
    final epoch = _mediaEpoch;
    final engine = playbackEngineName(backend);
    _presentationInFlight = startup;
    bool current() =>
        !_disposed &&
        epoch == _mediaEpoch &&
        identical(startup, _analytics.startup) &&
        startup.pending &&
        engine == playbackEngineName(backend);
    startup.context({'playback_engine': engine});
    try {
      final stats = await backend.getStats();
      if (!current()) return;
      if (stats != null && stats.displayedPictures > 0) {
        startup.context({'media_kind': 'video'});
        startup.presented(
          engine == 'mpv' ? 'estimated_frame' : 'displayed_frame',
          sampleIntervalMs: 100,
        );
      } else if (backend.value.videoSize == null &&
          backend.value.status == PlaybackStatus.playing &&
          !backend.value.isBuffering) {
        if (_presentationAudioOnly == null) {
          final info = await backend.getMediaInfo();
          if (!current()) return;
          if (info.tracks.isNotEmpty) {
            _presentationAudioOnly =
                info.tracks.any((t) => t.type == 'audio') &&
                !info.tracks.any((t) => t.type == 'video');
          }
        }
        if (_presentationAudioOnly == true) {
          startup.context({'media_kind': 'audio'});
          startup.presented(
            stats != null && stats.playedAudioBuffers > 0
                ? 'audio_output'
                : 'playing_state',
            sampleIntervalMs: 100,
          );
        }
      }
    } on UnsupportedError {
      // Keep unsupported engines distinguishable from observed video output.
      if (current() &&
          backend.value.status == PlaybackStatus.playing &&
          !backend.value.isBuffering) {
        startup.presented('playing_state');
      }
    } catch (_) {
      // Optional counters can fail transiently during opening; retry later.
    } finally {
      if (identical(_presentationInFlight, startup))
        _presentationInFlight = null;
      if (!startup.pending && identical(startup, _analytics.startup)) {
        _presentationTimer?.cancel();
      }
    }
  }

  void _restoreSubtitle() {
    if (_restored || !_tracked || !_played || _disposed) return;
    // A disc menu draws its buttons as a subtitle and chooses the one of the
    // film, which [SubtitleController.follow] takes over.
    if (!disc.tracksPosition || disc.cameFromMenu) return;
    _restored = true;
    unawaited(subtitles.restore());
  }

  /// True once the owning view is gone.
  bool get disposed => _disposed;

  void _recordLifecycle(String event, {Map<String, Object> data = const {}}) {
    unawaited(
      recordDiagnosticBreadcrumb(
        'playback',
        event,
        data: {
          'media_epoch': _mediaEpoch,
          if (_analytics.startup?.id case final id?) 'playback_id': id,
          'status': backend.value.status.name,
          'has_media': _state.hasMedia,
          'background': _state.background,
          ...data,
        },
      ),
    );
  }

  void _set(PlayerState state) {
    if (_disposed) return;
    _state = state;
    _syncScreenAwake();
    notifyListeners();
  }

  /// Whether the media accepts commands (the view adds its own lock).
  bool get canControlMedia =>
      _state.hasMedia &&
      !_state.busy &&
      !_state.closing &&
      !_state.background &&
      _state.error == null &&
      switch (backend.value.status) {
        PlaybackStatus.playing ||
        PlaybackStatus.paused ||
        PlaybackStatus.ended => true,
        _ => false,
      };

  /// Classifies a playback or open failure into an actionable [PlayerError].
  static PlayerError classifyError(
    Object error, {
    PlayerError fallback = PlayerError.playbackCommand,
  }) {
    if (error is MediaInputUnsupported) {
      return switch (error.problem) {
        MediaInputProblem.audioDiscRequired => PlayerError.audioDiscRequired,
        MediaInputProblem.protectedAudio => PlayerError.protectedAudio,
      };
    }
    if (error is MediaUnavailable) {
      return PlayerError.notFound;
    }
    if (error is PluginException) {
      return switch (error.code) {
        'networkUnavailable' ||
        'remoteUnavailable' ||
        'localIdentityUnavailable' ||
        'timeout' ||
        'rateLimited' ||
        'offline' => PlayerError.network,
        'authRequired' ||
        'permissionDenied' ||
        'unauthorized' ||
        'forbidden' => PlayerError.authOrPermission,
        'notFound' => PlayerError.notFound,
        'unsupported' ||
        'unsupportedFormat' ||
        'codecUnsupported' => PlayerError.unsupportedFormat,
        _ => fallback,
      };
    }
    if (error is SocketException || error is TimeoutException) {
      return PlayerError.network;
    }
    if (error is HttpException) {
      final msg = error.message.toLowerCase();
      if (msg.contains('401') ||
          msg.contains('403') ||
          msg.contains('unauthorized') ||
          msg.contains('forbidden')) {
        return PlayerError.authOrPermission;
      }
      if (msg.contains('404') ||
          msg.contains('410') ||
          msg.contains('not found')) {
        return PlayerError.notFound;
      }
      return PlayerError.network;
    }
    if (error is FileSystemException) {
      final code = error.osError?.errorCode;
      final msg = '${error.message} ${error.osError?.message ?? ''}'
          .toLowerCase();
      if (code == 13 ||
          code == 1 ||
          msg.contains('permission') ||
          msg.contains('access denied') ||
          msg.contains('operation not permitted')) {
        return PlayerError.authOrPermission;
      }
      return PlayerError.notFound;
    }
    if (error is UnsupportedError) {
      return PlayerError.unsupportedFormat;
    }
    final text = error.toString().toLowerCase();
    if (text.contains('401') ||
        text.contains('403') ||
        text.contains('unauthorized') ||
        text.contains('forbidden') ||
        text.contains('permission denied') ||
        text.contains('authrequired')) {
      return PlayerError.authOrPermission;
    }
    if (text.contains('404') ||
        text.contains('not found') ||
        text.contains('no such file') ||
        text.contains('enoent') ||
        text.contains('does not exist')) {
      return PlayerError.notFound;
    }
    if (text.contains('codec') ||
        text.contains('unsupported') ||
        text.contains('demux') ||
        text.contains('decoder') ||
        text.contains('unrecognized format') ||
        text.contains('invalid format')) {
      return PlayerError.unsupportedFormat;
    }
    if (text.contains('timeout') ||
        text.contains('timed out') ||
        text.contains('network') ||
        text.contains('socket') ||
        text.contains('connection refused') ||
        text.contains('connection reset') ||
        text.contains('unreachable') ||
        text.contains('failed host lookup')) {
      return PlayerError.network;
    }
    return fallback;
  }

  /// Runs a playback command; a failure is reported and shown as an error.
  Future<void> command(Future<void> Function() action) async {
    try {
      await action();
    } catch (error, stack) {
      final classified = classifyError(error);
      if (classified == PlayerError.network) {
        _analytics.startup?.context({'error_category': 'network'});
      }
      _analytics.startup?.finish('failed');
      if (error is MediaInputUnsupported) {
        if (!_disposed) {
          _set(_state.copyWith(error: () => classified));
          onCommandFailed();
        }
        return;
      }
      unawaited(
        reportDiagnostic(
          error,
          DiagnosticRole.player,
          stack,
          playbackId: _analytics.startup?.id,
        ),
      );
      debugPrint('Playback command failed: $error\n$stack');
      if (!_disposed) {
        _set(_state.copyWith(error: () => classified));
        onCommandFailed();
      }
    }
  }

  /// A failed seek leaves playback running: it is only recorded. Its error
  /// text can hold a URL and is not logged.
  void _reportSeekFailure(Object? error, StackTrace? stack) {
    _recordLifecycle(
      'seek_failed',
      data: {'reason': error == null ? 'timeout' : '${error.runtimeType}'},
    );
    if (error == null) return;
    unawaited(
      reportDiagnostic(
        error,
        DiagnosticRole.player,
        stack ?? StackTrace.empty,
        playbackId: _analytics.startup?.id,
      ),
    );
  }

  void setBusy(bool busy) => _set(_state.copyWith(busy: busy));
  void setClosing(bool closing) => _set(_state.copyWith(closing: closing));

  /// The picked file could not be opened.
  void failOpen([Object? error]) {
    _analytics.startup?.finish('failed');
    _set(
      _state.copyWith(
        error: () => error == null
            ? PlayerError.openFile
            : classifyError(error, fallback: PlayerError.openFile),
      ),
    );
  }

  /// Phones pause in the background and stay paused until they return.
  void setBackground(bool background) {
    _state = _state.copyWith(background: background);
    _syncScreenAwake();
    if (background && _state.hasMedia) unawaited(command(backend.pause));
  }

  void _resetFeatures() {
    tools.reset();
    audio.reset();
    alignment.reset();
    subtitles.reset();
    info.reset();
    previews.open(null);
    disc.reset();
    _openChapters(const []);
  }

  /// Switches to a new media named [name]: saves and forgets the previous
  /// one, clears the error and every per-media state.
  Duration _lastPlayablePosition = Duration.zero;
  Duration get lastPlayablePosition => _lastPlayablePosition;

  void beginMedia(
    String name, {
    PlaybackStartup? startup,
    Duration? retryPosition,
  }) {
    _recordLifecycle(
      'media_selected',
      data: {'replacing_media': _state.hasMedia},
    );
    _mediaEpoch++;
    _tracked = _played = _restored = false;
    _remoteSource = null;
    _presentationTimer?.cancel();
    _presentationReady = false;
    _presentationAudioOnly = null;
    _analytics.begin(attempt: startup ?? createPlaybackStartup());
    history.finish();
    _lastPlayablePosition = retryPosition ?? Duration.zero;
    if (retryPosition != null) history.resumeRetryAt(retryPosition);
    _resetFeatures();
    _set(_state.copyWith(name: () => name, error: () => null, remote: false));
  }

  /// Opens a picked local file (after [beginMedia]).
  Future<void> openLocal(LocalMedia media) async {
    _analytics.startup?.context({'source_type': 'local', 'route': 'local'});
    _recordLifecycle('open_started', data: {'source': 'local_picker'});
    _episodes = EpisodeQueue.empty;
    if (media.uri.isScheme('file') &&
        media.uri.path.toLowerCase().endsWith('.xsp')) {
      final epoch = _mediaEpoch;
      await command(() async {
        final next = await openSongSmartPlaylist(
          File.fromUri(media.uri),
          await history.ensureLibrary(),
          sources,
        );
        if (_disposed || epoch != _mediaEpoch) {
          await next.release();
          return;
        }
        final previous = _stream;
        _stream = next;
        try {
          await _openBackend(next.uri);
          await tools.restoreSpeed();
        } finally {
          await previous?.release();
        }
      });
      _recordLifecycle('open_finished', data: {'failed': _state.error != null});
      if (_state.background && !_disposed) await command(backend.pause);
      return;
    }
    await command(() async {
      await _openBackend(media.uri);
      await tools.restoreSpeed();
      await _stream?.release();
      _stream = null;
    });
    _recordLifecycle('open_finished', data: {'failed': _state.error != null});
    if (_state.error == null && media.uri.scheme == 'file') {
      unawaited(history.trackLocal(media));
    }
    if (_state.background && !_disposed) await command(backend.pause);
  }

  /// Opens a stream picked from a source (after [beginMedia]); the player
  /// holds the stream until the next media or stop.
  Future<void> openSelection(SourceSelection selection) async {
    _remoteSource = selection.ref?.instanceId;
    _refreshRemote();
    final sourceType = sources.configs
        .where((c) => c.id == _remoteSource)
        .firstOrNull
        ?.kind
        .name;
    if (_remoteSource == '@local' || sourceType != null) {
      _analytics.startup?.context({
        'source_type': _remoteSource == '@local' ? 'local' : sourceType!,
      });
    }
    _recordLifecycle('open_started', data: {'source': 'source_selection'});
    final previous = _stream;
    _stream = selection.stream;
    previews.open(selection.stream.previews);
    _openChapters(selection.stream.chapters);
    _episodes = _episodes.moveTo(selection.ref);
    await command(() async {
      try {
        await _openBackend(selection.stream.uri);
      } catch (_) {
        if (selection.stream.fallback == null) rethrow;
        await _recoverStream(selection.stream);
      }
      if (backend.value.status == PlaybackStatus.error &&
          selection.stream.fallback != null) {
        await _recoverStream(selection.stream);
      }
      await tools.restoreSpeed();
    });
    _recordLifecycle('open_finished', data: {'failed': _state.error != null});
    await previous?.release();
    final ref = selection.ref;
    _remoteSource = ref?.instanceId;
    _refreshRemote();
    if (_state.error == null && ref != null) {
      String? localPath;
      final config = sources.configs
          .where((c) => c.id == ref.instanceId)
          .firstOrNull;
      if (config?.kind == SourceKind.local || ref.instanceId == '@local') {
        localPath = ref.id;
      }
      unawaited(
        history.track(
          ref,
          selection.name,
          localPath: localPath,
          entry: selection.entry,
          startFromBeginning: selection.startFromBeginning,
        ),
      );
    }
    if (_state.background && !_disposed) await command(backend.pause);
  }

  /// Stops the backend and saves the history; [restoreDisplay] runs in
  /// between (screen orientation). Throws when the backend fails.
  Future<void> stopMedia({
    required Future<void> Function() restoreDisplay,
  }) async {
    _recordLifecycle('stop_started');
    _mediaEpoch++;
    previews.open(null);
    history
      ..checkpoint(force: true)
      ..leave();
    tools.clearSeek();
    _presentationTimer?.cancel();
    _analytics.finish();
    try {
      await backend.stop();
    } catch (_) {
      history.stay();
      rethrow;
    }
    await restoreDisplay();
    history.finish();
    await releaseStream();
    _recordLifecycle('stop_finished');
  }

  /// Forgets the stopped media.
  void endMedia() {
    _presentationTimer?.cancel();
    _analytics.finish();
    tools.cancelSleep();
    _resetFeatures();
    _episodes = EpisodeQueue.empty;
    _set(_state.copyWith(name: () => null, error: () => null));
  }

  Future<void> releaseStream() async {
    _mediaEpoch++;
    final stream = _stream;
    _stream = null;
    previews.open(null);
    _openChapters(const []);
    await stream?.release();
  }

  /// Follows every playback change: resume, progress, seeks, loops, end of
  /// the media, boost and background pause.
  void onPlayback() {
    _syncScreenAwake();
    final snapshot = backend.value;
    tools.trackPosition(snapshot);
    _readFileChapters(snapshot);
    final stream = _stream;
    if (snapshot.status == PlaybackStatus.error &&
        stream?.canRetry == true &&
        _streamRecovery == null &&
        !_disposed &&
        !_state.closing) {
      unawaited(command(() => _recoverStream(stream!)));
    } else if (snapshot.status == PlaybackStatus.error &&
        _state.error == null &&
        _streamRecovery == null &&
        !_disposed &&
        !_state.closing &&
        playbackCompatibilityTried(backend)) {
      _set(_state.copyWith(error: () => PlayerError.unsupportedFormat));
    }
    if (snapshot.status == PlaybackStatus.opening) _presentationReady = true;
    if (snapshot.status != PlaybackStatus.error || _streamRecovery == null) {
      _analytics.update(snapshot);
    }
    // Resuming history consumes the progress update, not the status change.
    // A paused backend may emit no more events after this seek, so the view
    // and background/boost handling must still see this snapshot.
    final resuming = history.onPlayback(snapshot);
    if (!resuming) {
      if (!history.resuming &&
          snapshot.canSeek &&
          (snapshot.status == PlaybackStatus.playing ||
              snapshot.status == PlaybackStatus.paused)) {
        _lastPlayablePosition = tools.confirmedPosition;
      }
      tools.onPlayback(snapshot);
    }
    if (_lastStatus != snapshot.status) {
      final previous = _lastStatus;
      _lastStatus = snapshot.status;
      _recordLifecycle(
        'status_changed',
        data: {'previous_status': previous.name},
      );
      if (snapshot.status == PlaybackStatus.ended &&
          previous != PlaybackStatus.ended) {
        tools.onEnded(hasMedia: _state.hasMedia);
      }
      if (snapshot.status == PlaybackStatus.playing) {
        tools.playbackStarted(snapshot);
      }
      if (!_disposed) onStatusChanged();
    }
    if (!_played && snapshot.status == PlaybackStatus.playing) {
      _played = true;
      _restoreSubtitle();
    }
    if (tools.state.boosting && snapshot.status != PlaybackStatus.playing) {
      if (tools.endBoost()) onBoostEnded();
    }
    if (_state.background && snapshot.status == PlaybackStatus.playing) {
      unawaited(command(backend.pause));
    }
  }

  /// A manual retry must wait for any automatic fallback using the same backend.
  Future<void> waitForStreamRecovery() async {
    try {
      await _streamRecovery;
    } catch (_) {
      // The playback command that started recovery reports its failure.
    }
  }

  Future<void> _recoverStream(PlayableStream stream) {
    final pending = _streamRecovery;
    if (pending != null) return pending;
    final epoch = _mediaEpoch;
    // Defer until the backend has finished notifying listeners.
    final recovery = Future<void>(() async {
      if (_disposed || epoch != _mediaEpoch || _stream != stream) return;
      _recordLifecycle('stream_recovery_started');
      await backend.stop();
      final next = await stream.retry(releaseCurrent: true);
      if (next == null) return;
      if (_disposed || epoch != _mediaEpoch || _stream != stream) {
        await next.release();
        return;
      }
      await stream.release();
      if (_disposed || epoch != _mediaEpoch || _stream != stream) {
        await next.release();
        return;
      }
      _stream = next;
      previews.open(next.previews);
      _openChapters(next.chapters);
      await _openBackend(next.uri);
      if (backend.value.status == PlaybackStatus.error) {
        _analytics.startup?.finish('failed');
      }
      await tools.restoreSpeed();
      _recordLifecycle('stream_recovery_opened');
      if (_state.background && !_disposed) await backend.pause();
    });
    _streamRecovery = recovery;
    return recovery.whenComplete(() {
      if (_streamRecovery == recovery) _streamRecovery = null;
    });
  }

  /// Saves the last position and stops listening; the stream and the
  /// backend are released by their owner afterwards.
  @override
  void dispose() {
    _recordLifecycle('controller_disposing');
    _mediaEpoch++;
    _presentationTimer?.cancel();
    _analytics.finish();
    history.dispose();
    _disposed = true;
    _screenAwake.dispose();
    unawaited(_pathChanges?.cancel());
    backend.removeListener(onPlayback);
    tools.dispose();
    audio.dispose();
    alignment.dispose();
    subtitles.dispose();
    info.dispose();
    previews.dispose();
    disc.dispose();
    super.dispose();
  }
}
