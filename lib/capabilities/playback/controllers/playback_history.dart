import 'dart:async';
import 'dart:io';

import 'package:openplayx_playback/playback.dart';

import '../../../core/capabilities/source_capability.dart';
import '../../../data/files/local_media_picker.dart';
import '../../library/library_service.dart';
import '../models/playback_session.dart';
import '../models/subtitle_choice.dart';
import 'player_attempt.dart';
import 'subtitle_controller.dart';

/// Registers what plays in the library, resumes from the last position and
/// saves watch progress and the chosen subtitle.
class PlaybackHistory implements SubtitleChoiceStore {
  PlaybackHistory({
    required this.backend,
    required this.attempt,
    required this.onSaveFailed,
    required this.onTitle,
    required this.onTracked,
    this.onRegistered,
    this.currentStream,
    this.seek,
    this.position,
    LibraryService? library,
  }) : _library = library,
       _ownsLibrary = library == null;

  final PlayerBackend backend;
  final PlayerAttempt attempt;

  /// The library could not be opened or written.
  final void Function() onSaveFailed;

  /// The library knows a display title for the media.
  final void Function(String title) onTitle;

  /// Tracking started; playback state should be re-evaluated (resume).
  final void Function() onTracked;

  /// The library knows the media now, before its history is read.
  final void Function()? onRegistered;

  /// The stream now playing, which may report progress to its source.
  final PlayableStream? Function()? currentStream;

  /// Seeks to the resume position; completes once it is reached (true) or
  /// given up. Defaults to the backend's seek.
  final Future<bool> Function(Duration target)? seek;

  /// Position to save; defaults to the one last reported.
  final Duration Function()? position;
  Duration get _position => position?.call() ?? backend.value.position;

  LibraryService? _library;

  /// The library, once it is open.
  LibraryService? get library => _library;
  final bool _ownsLibrary;
  Future<LibraryService>? _openingLibrary;
  bool _disposed = false;

  PlaybackSession _session = const PlaybackSession();
  PlaybackSession get session => _session;
  Duration? _resume;
  bool _retrying = false;
  bool _resuming = false;

  /// The resume position is being sought; the player still reports the start.
  bool get resuming => _resuming;
  DateTime? _lastCheckpoint;
  DateTime? _lastCloudCheckpoint;
  PlaybackStatus? _lastCloudStatus;
  Duration? _lastPosition;
  bool subtitleOnlyThisResource = false;
  Future<void>? sharedSubtitleSave;

  /// Bumped for every new media; late results of an older one are dropped.
  int _generation = 0;
  int get generation => _generation;

  Future<LibraryService> ensureLibrary() async {
    if (_library != null) return _library!;
    try {
      final service = await (_openingLibrary ??= LibraryService.open());
      if (_disposed) {
        service.close();
        throw StateError('Player is closed');
      }
      return _library = service;
    } catch (_) {
      _openingLibrary = null;
      rethrow;
    }
  }

  /// Continue from [target] once the media plays (also used to seek after
  /// the end, which the player ignores until it restarts).
  void resumeAt(Duration target) => _resume = target;

  /// A retry resumes the in-memory position ahead of saved history.
  void resumeRetryAt(Duration target) {
    _retrying = true;
    resumeAt(target);
  }

  void checkpoint({bool force = false, String? event}) {
    final value = backend.value, position = _position;
    final resource = _session.resourceId, session = _session.sessionId;
    if (resource == null ||
        session == null ||
        _resume != null ||
        _resuming ||
        ![
          PlaybackStatus.playing,
          PlaybackStatus.paused,
          PlaybackStatus.ended,
        ].contains(value.status)) {
      return;
    }
    final now = DateTime.now();
    if (!force &&
        _lastCheckpoint != null &&
        now.difference(_lastCheckpoint!).inSeconds < 5) {
      return;
    }
    _lastCheckpoint = now;
    try {
      final cloudEvent =
          event ??
          (value.status == PlaybackStatus.ended
              ? 'complete'
              : value.status == PlaybackStatus.paused
              ? 'pause'
              : null);
      final previous = _lastPosition;
      if (previous != null && (position - previous).abs().inSeconds > 20) {
        _library?.space.sample(
          resource,
          session,
          previous.inMilliseconds,
          value.duration.inMilliseconds,
          event: 'seek_before',
        );
      }
      _lastPosition = position;
      final changedStatus = value.status != _lastCloudStatus;
      if (event != null ||
          (cloudEvent != null && changedStatus) ||
          _lastCloudCheckpoint == null ||
          now.difference(_lastCloudCheckpoint!).inSeconds >= 15) {
        _library?.space.sample(
          resource,
          session,
          position.inMilliseconds,
          value.duration.inMilliseconds,
          event: changedStatus || event != null ? cloudEvent : null,
          completed: value.status == PlaybackStatus.ended,
        );
        _lastCloudCheckpoint = now;
        _lastCloudStatus = value.status;
        unawaited(
          currentStream?.call()?.report(
                position,
                value.duration,
                paused: value.status == PlaybackStatus.paused,
                completed: value.status == PlaybackStatus.ended,
              ) ??
              Future.value(),
        );
      }
    } catch (_) {
      if (!_disposed) onSaveFailed();
    }
    final library = _library;
    if (library == null) return;
    unawaited(
      library
          .saveProgressAsync(
            resource,
            session,
            position,
            value.duration,
            completed: value.status == PlaybackStatus.ended,
          )
          .catchError((Object _) {
            if (_session.sessionId == session) {
              _session = _session.detached();
            }
            if (!_disposed) onSaveFailed();
          }),
    );
  }

  @override
  SubtitleChoice? loadSubtitleChoice() {
    final resource = _session.resourceId;
    if (resource == null) return null;
    try {
      final rule = _library?.space.subtitleRule(resource);
      if (rule != null) return SubtitleRuleChoice(rule);
      final text = _library?.subtitleChoice(resource);
      return text == null ? null : SubtitleChoice.decode(text);
    } catch (_) {
      return null;
    }
  }

  @override
  void saveSubtitleChoice(SubtitleChoice choice) {
    final resource = _session.resourceId;
    if (resource == null) return;
    try {
      final saved = _library?.saveSubtitleChoiceAsync(
        resource,
        choice.encode(),
      );
      if (saved != null) unawaited(saved.catchError((Object _) {}));
      final sync = _library?.space;
      if (sync != null && sync.enabled) {
        final rule = switch (choice) {
          OffChoice() => <String, dynamic>{'enabled': false},
          EmbeddedChoice(:final language)
              when language != null && language.isNotEmpty =>
            <String, dynamic>{'enabled': true, 'language': language},
          _ => null,
        };
        if (rule != null) {
          sharedSubtitleSave = sync.saveSubtitleRule(
            resource,
            rule,
            onlyResource: subtitleOnlyThisResource,
          );
          // Also mark as handled when the selection came from an AI/tool path.
          unawaited(sharedSubtitleSave!.catchError((Object _) {}));
        }
      }
    } catch (_) {
      // Remembering the subtitle is a convenience; playback goes on.
    }
  }

  /// Saves the final position and forgets the current media.
  void finish() {
    checkpoint(force: true, event: 'exit');
    final resource = _session.resourceId, session = _session.sessionId;
    if (resource != null && session != null) {
      _library?.space.end(resource, session);
    }
    _generation++;
    _session = const PlaybackSession();
    _resuming = false;
    _resume = null;
    _retrying = false;
    _lastCheckpoint = null;
    subtitleOnlyThisResource = false;
    sharedSubtitleSave = null;
    _lastCloudCheckpoint = null;
    _lastCloudStatus = null;
    _lastPosition = null;
  }

  Future<void> track(
    ResourceRef ref,
    String name, {
    String? localPath,
    int? generation,
    SourceEntry? entry,
    bool startFromBeginning = false,
  }) async {
    generation ??= _generation;
    _session = PlaybackSession(ref: ref);
    try {
      final service = await ensureLibrary();
      if (_disposed || generation != _generation) return;
      final media = await service.registerAsync(
        entry ?? SourceEntry(ref, name, isFolder: false),
        localPath: localPath,
      );
      if (_disposed || generation != _generation) return;
      final resource =
          service.resourceFor(ref) ?? service.resources(media).first;
      final id = resource['id'] as String;
      final checkpoint = service.checkpoint(id);
      _session = _session.copyWith(resourceId: id);
      onRegistered?.call();
      final title = service.metadata.fields(media)['title']?.toString().trim();
      if (!_disposed && title != null && title.isNotEmpty) onTitle(title);
      if (!_retrying &&
          !startFromBeginning &&
          checkpoint != null &&
          checkpoint['completed'] == 0 &&
          (checkpoint['position'] as int) > 0) {
        _resume = Duration(milliseconds: checkpoint['position'] as int);
      }
      final localSession = await service.beginSessionAsync(id);
      if (_disposed || generation != _generation) return;
      _session = _session.copyWith(sessionId: localSession);
      try {
        final cloud = await service.space.begin(id, localSession);
        if (_disposed || generation != _generation) return;
        if (!_retrying && !startFromBeginning && cloud != null) {
          _resume = cloud['completed'] == true
              ? null
              : Duration(milliseconds: cloud['position_ms'] as int);
        }
      } catch (_) {
        /* Offline/error must not block local playback. */
      }
      onTracked();
    } catch (_) {
      _openingLibrary = null;
      // A storage error must not prevent direct playback.
      if (!_disposed) onSaveFailed();
    }
  }

  Future<void> trackLocal(LocalMedia media) async {
    final generation = _generation;
    var path = media.uri.toFilePath();
    try {
      path = await File(path).resolveSymbolicLinks();
    } catch (_) {}
    if (_disposed || generation != _generation) return;
    await track(
      ResourceRef('@local', path),
      media.name,
      localPath: path,
      generation: generation,
    );
  }

  /// Follows a playback change: seeks to the resume position once the media
  /// can seek (returns true then), otherwise saves progress.
  bool onPlayback(PlayerSnapshot snapshot) {
    if (_resume != null &&
        snapshot.canSeek &&
        snapshot.duration > Duration.zero &&
        [
          PlaybackStatus.playing,
          PlaybackStatus.paused,
        ].contains(snapshot.status)) {
      final target = _resume!;
      _resume = null;
      _resuming = true;
      // Only this exact resource's timeline is eligible for continuation.
      final generation = _generation;
      final start = target < snapshot.duration ? target : Duration.zero;
      unawaited(
        (seek?.call(start) ?? attempt(() => backend.seek(start))).whenComplete(
          () {
            if (generation == _generation) {
              _resuming = false;
              checkpoint(force: true);
            }
          },
        ),
      );
      return true;
    }
    checkpoint(
      force:
          snapshot.status == PlaybackStatus.paused ||
          snapshot.status == PlaybackStatus.ended,
    );
    return false;
  }

  /// Saves the last position; closes the library if this player opened it.
  void dispose() {
    finish();
    _disposed = true;
    if (_ownsLibrary) _library?.close();
  }
}
