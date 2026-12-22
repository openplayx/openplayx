import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:path_provider/path_provider.dart';

import '../models/playback_intent.dart';
import '../models/playback_tools_state.dart';
import '../models/seek_status.dart';
import 'player_attempt.dart';
import 'seek_dispatcher.dart';

/// Speed and long-press boost, seeking, A-B loop, sleep timer,
/// repeat, volume and snapshots.
class PlaybackToolsController extends ChangeNotifier {
  PlaybackToolsController({
    required this.backend,
    required this.attempt,
    required this.command,
    required this.canControl,
    required this.resumeAt,
    required this.onSleepFinished,
    this.onIntent,
    this.onSeek,
    this.onSeekFailed,
    this.seekTimeout = const Duration(seconds: 10),
    this.now = DateTime.now,
  });

  final PlayerBackend backend;
  final PlayerAttempt attempt;
  final PlayerCommand command;

  /// Whether the player accepts user commands right now.
  final bool Function() canControl;

  /// Continue from a position once the media plays again.
  final void Function(Duration target) resumeAt;

  /// The sleep timer paused playback.
  final void Function() onSleepFinished;

  /// Observes interactions (tests, diagnostics); null costs nothing.
  final void Function(PlaybackIntentKind kind, {Duration? target})? onIntent;

  /// A seek other than [seekToResume] was asked for.
  final void Function()? onSeek;

  /// The latest seek failed, or timed out when `error` is null. Playback
  /// itself goes on.
  final void Function(Object? error, StackTrace? stack)? onSeekFailed;

  /// Longest wait for a seek command, and again for its position.
  final Duration seekTimeout;

  /// Wall clock of the seek and sleep deadlines; tests pass a virtual one.
  final DateTime Function() now;

  PlaybackToolsState _state = const PlaybackToolsState();
  PlaybackToolsState get state => _state;
  bool _disposed = false;
  Timer? _sleepTimer;
  int _volumeBeforeMute = 100;

  void _set(PlaybackToolsState state) {
    if (_disposed) return;
    _state = state;
    notifyListeners();
  }

  // ---- Speed ---------------------------------------------------------------

  /// The last speed command that waits or runs, null when all are done.
  Future<void>? _speedQueue;

  /// The speed the engine took last; engines start at 1.
  double _appliedSpeed = 1;
  int _speedMedia = 0;
  bool _speedWorks = true;

  /// False once this media refused a speed, until it takes one again.
  bool get speedWorks => _speedWorks;

  /// Completes once earlier native rate changes are done.
  Future<void> get speedCommands => _speedQueue ?? Future.value();

  // Serialize native rate changes so a slow press cannot overtake its release.
  Future<T> _queueSpeed<T>(Future<T> Function() action) {
    final done = _speedQueue?.then((_) => action()) ?? Future.microtask(action);
    late final Future<void> last;
    void finish([Object? _]) {
      if (identical(_speedQueue, last)) _speedQueue = null;
    }

    _speedQueue = last = done.then<void>(finish, onError: finish);
    return done;
  }

  /// Returns the failure, if any.
  Future<(Object, StackTrace)?> _sendSpeed(double speed) async {
    try {
      await backend.setSpeed(speed);
      _appliedSpeed = speed;
      return null;
    } catch (error, stack) {
      return (error, stack);
    }
  }

  /// Whether a failure still concerns the user: the [media] it happened in
  /// can play. Other media gets its speed when it opens.
  bool _speedMatters(int media) =>
      !_disposed &&
      media == _speedMedia &&
      switch (backend.value.status) {
        PlaybackStatus.playing ||
        PlaybackStatus.paused ||
        PlaybackStatus.ended => true,
        _ => false,
      };

  /// The engine stays at [real]: shows that, and the error.
  Future<void> _speedFailed(double real, (Object, StackTrace) failure) async {
    _speedWorks = false;
    _set(_state.copyWith(speed: real, boosting: false));
    await attempt(() => Future.error(failure.$1, failure.$2));
  }

  /// Brings the engine to the speed of the state, whatever it is by the time
  /// earlier commands are done; steps that are over by then are skipped.
  Future<void> _followSpeed() => _queueSpeed(() async {
    final speed = _state.boosting ? boostSpeed(_state.speed) : _state.speed;
    if (_disposed || speed == _appliedSpeed) return;
    final before = _appliedSpeed, media = _speedMedia;
    final restores = speed < before;
    var failure = await _sendSpeed(speed);
    if (failure != null && restores && _speedMatters(media)) {
      // Rather than leaving the viewer with the boost.
      failure = await _sendSpeed(speed);
    }
    if (failure == null) {
      _speedWorks = true;
      return;
    }
    if (!_speedMatters(media)) return;
    await _speedFailed(before, failure);
    // The engine may have taken half of it.
    if (!restores && !_disposed) await _sendSpeed(before);
  });

  /// Gives media that was just opened, or whose engine started over, the
  /// persistent speed. Media that refuses it plays on at 1×.
  Future<void> restoreSpeed() => _queueSpeed(() async {
    if (_disposed) return;
    final speed = _state.speed, media = _speedMedia;
    final failure = await _sendSpeed(speed);
    if (failure == null || !_speedMatters(media)) return;
    _appliedSpeed = 1;
    if (speed == 1) {
      _speedWorks = false;
      return;
    }
    await _speedFailed(1, failure);
    if (!_disposed) await _sendSpeed(1);
  });

  /// Playback started: an engine that was replaced or opened the media again
  /// by itself does not know the speed.
  void playbackStarted(PlayerSnapshot snapshot) {
    if (!_state.boosting && (snapshot.speed - _state.speed).abs() > .01) {
      unawaited(restoreSpeed());
    }
  }

  /// Sets the persistent speed; returns it once applied, null otherwise. It
  /// takes the place of a boost.
  Future<double?> setSpeed(double speed) {
    speed = clampSpeed(speed);
    onIntent?.call(PlaybackIntentKind.speed);
    endBoost();
    return _queueSpeed(() async {
      if (_disposed || !canControl()) return null;
      final failure = await _sendSpeed(speed);
      if (_disposed) return null;
      if (failure != null) {
        _speedWorks = false;
        await attempt(() => Future.error(failure.$1, failure.$2));
        return null;
      }
      _speedWorks = true;
      _set(_state.copyWith(speed: speed));
      return speed;
    });
  }

  /// Records a speed the player was set to elsewhere (the assistant).
  void speedChanged(double speed) {
    _appliedSpeed = speed;
    _set(_state.copyWith(speed: speed, boosting: false));
  }

  /// Whether a long press can play faster now.
  bool get canBoost =>
      canControl() &&
      backend.value.status == PlaybackStatus.playing &&
      boostSpeed(_state.speed) > _state.speed;

  /// Starts the long-press boost; false when the player cannot boost now.
  bool startBoost() {
    if (_state.boosting || !canBoost) return false;
    onIntent?.call(PlaybackIntentKind.boostStart);
    _set(_state.copyWith(boosting: true));
    unawaited(_followSpeed());
    return true;
  }

  /// Keeps the boost speed as the persistent speed (design MG10); returns
  /// it, or null without a boost.
  double? lockBoost() {
    if (!_state.boosting) return null;
    final speed = boostSpeed(_state.speed);
    // The command of the boost applies it.
    _set(_state.copyWith(boosting: false, speed: speed));
    return speed;
  }

  /// Ends the boost; false when none was running.
  bool endBoost() {
    if (!_state.boosting) return false;
    onIntent?.call(PlaybackIntentKind.boostEnd);
    _set(_state.copyWith(boosting: false));
    unawaited(_followSpeed());
    return true;
  }

  // ---- Seeking -------------------------------------------------------------

  late final _seeks = SeekDispatcher(
    backend: backend,
    now: now,
    timeout: seekTimeout,
    onChanged: () {
      if (!_disposed) notifyListeners();
    },
    onFailed: (error, stack) => onSeekFailed?.call(error, stack),
    resumeAt: resumeAt,
    restart: () => command(backend.play),
  );

  /// The latest submitted target: waiting, failed or timed out.
  SeekStatus get seekStatus => _seeks.status;

  /// Position the current media last reported; never a target.
  Duration get confirmedPosition => _seeks.confirmed;

  /// Position to show and to build relative seeks on: the submitted target
  /// while it is waiting, else the confirmed position.
  Duration get position => _seeks.position;

  /// Absolute seek through the shared path (keys, bar, gestures, menus).
  /// Completes with the command, or once a newer target replaces it; a
  /// failure is reported by [seekStatus], not thrown.
  Future<void> seekAbsolute(Duration target) async {
    final value = backend.value;
    if (!value.canSeek &&
        value.status != PlaybackStatus.ended &&
        !_seeks.status.waiting) {
      return;
    }
    if (target.isNegative) target = Duration.zero;
    final max = value.duration;
    if (max > Duration.zero && target > max) target = max;
    onIntent?.call(PlaybackIntentKind.seek, target: target);
    onSeek?.call();
    return _seeks.request(target);
  }

  /// Submits the target that failed or timed out again.
  Future<void> retrySeek() async {
    final status = _seeks.status;
    if (status.canRetry) await seekAbsolute(status.target!);
  }

  /// Seeks to the resume position of the media; completes once it is
  /// reached (true) or given up.
  Future<bool> seekToResume(Duration target) => _seeks.resume(target);

  /// Play/pause toggled by the user.
  void playToggled() => onIntent?.call(PlaybackIntentKind.playToggle);

  /// Follows the position before anything else uses it.
  void trackPosition(PlayerSnapshot snapshot) {
    _seeks.observe(snapshot);
    // Reported, it is done: a later volume comes from elsewhere.
    if (_volumeCommands == null && snapshot.volume == _volumeTarget) {
      _volumeTarget = null;
    }
  }

  /// Runs the A-B loop after a playback change.
  void onPlayback(PlayerSnapshot snapshot) {
    // While a loop jump is in flight the stale position must not re-trigger.
    if (snapshot.status != PlaybackStatus.playing ||
        _seeks.status.waiting ||
        _seeks.holding) {
      return;
    }
    final jump = _state.ab.jumpFor(_seeks.confirmed);
    if (jump == null) return;
    final failedAt = _seeks.failedAt;
    if (_seeks.status.canRetry &&
        failedAt != null &&
        now().difference(failedAt) < _loopRetryDelay) {
      return;
    }
    unawaited(seekAbsolute(jump));
  }

  /// Pause between attempts of a loop jump that does not work.
  static const _loopRetryDelay = Duration(seconds: 5);

  /// Forgets the submitted targets; the media stops.
  void clearSeek() => _seeks.clear();

  /// Pauses and returns to the start; false when the media cannot seek
  /// (then it is only paused).
  Future<bool> stopToStart({required bool seekable}) async {
    await command(backend.pause);
    if (!seekable) return false;
    onSeek?.call();
    if (backend.value.status == PlaybackStatus.ended) {
      // Must not restart playback.
      await command(() => backend.seek(Duration.zero));
    } else {
      await _seeks.request(Duration.zero);
    }
    return true;
  }

  // ---- A-B loop ----------------------------------------------------------------

  AbLoop advanceAb() {
    _set(_state.copyWith(ab: _state.ab.advance(position)));
    return _state.ab;
  }

  void clearAb() => _set(_state.copyWith(ab: const AbLoop()));

  // ---- Sleep timer and repeat ------------------------------------------------

  /// Minutes until playback pauses; -1 for the end of the item, null to
  /// cancel.
  void setSleep(int? minutes) {
    _sleepTimer?.cancel();
    DateTime? at;
    if (minutes != null && minutes != -1) {
      at = now().add(Duration(minutes: minutes));
      _sleepTimer = Timer(Duration(minutes: minutes), _sleepNow);
    }
    _set(_state.copyWith(sleepAt: () => at, sleepAtEnd: minutes == -1));
  }

  void _sleepNow() {
    if (_disposed) return;
    _set(_state.copyWith(sleepAt: () => null, sleepAtEnd: false));
    unawaited(command(backend.pause));
    onSleepFinished();
  }

  /// Stops the sleep timer without pausing.
  void cancelSleep() {
    _sleepTimer?.cancel();
    _set(_state.copyWith(sleepAt: () => null, sleepAtEnd: false));
  }

  bool toggleRepeat() {
    _set(_state.copyWith(repeatOne: !_state.repeatOne));
    return _state.repeatOne;
  }

  void setRepeat(bool repeatOne) => _set(_state.copyWith(repeatOne: repeatOne));

  /// The media reached its end: finishes a sleep-at-end timer, or repeats.
  void onEnded({required bool hasMedia}) {
    if (_state.sleepAtEnd) {
      _set(_state.copyWith(sleepAtEnd: false));
      onSleepFinished();
      return;
    }
    if (_state.repeatOne && hasMedia) unawaited(command(backend.play));
  }

  // ---- Volume and snapshot ---------------------------------------------------

  /// Longest time a volume report may lag behind its command.
  static const _volumeReportLag = Duration(seconds: 1);

  /// A command that takes longer does not hold back the next one.
  static const _volumeTimeout = Duration(seconds: 5);

  int? _volumeTarget;
  int _volumeRequest = 0;
  Future<bool>? _volumeCommands;
  DateTime? _volumeSentAt, _volumeSetAt;

  /// Volume to build relative steps on: the one asked for last until the
  /// backend had time to report it, then the reported one.
  int get volume {
    final target = _volumeTarget, setAt = _volumeSetAt;
    final reported = backend.value.volume;
    if (target == null || _volumeCommands != null) return target ?? reported;
    if (reported == target ||
        setAt == null ||
        now().difference(setAt).abs() >= _volumeReportLag) {
      _volumeTarget = null;
      return reported;
    }
    return target;
  }

  /// Sets the volume (0–100); returns it once applied, null when it failed
  /// or a newer one took its place. One command runs at a time and only the
  /// newest volume follows it.
  Future<int?> setVolume(int volume) async {
    volume = volume.clamp(0, 100);
    onIntent?.call(PlaybackIntentKind.volume);
    _volumeTarget = volume;
    final request = ++_volumeRequest;
    final sentAt = _volumeSentAt;
    final stuck =
        sentAt != null && now().difference(sentAt).abs() >= _volumeTimeout;
    var commands = _volumeCommands;
    if (commands == null || stuck) {
      commands = _volumeCommands = _sendVolume();
    }
    final applied = await commands;
    return applied && request == _volumeRequest ? volume : null;
  }

  Future<bool> _sendVolume() async {
    while (true) {
      final request = _volumeRequest, volume = _volumeTarget!;
      final sentAt = _volumeSentAt = now();
      final applied = await attempt(() => backend.setVolume(volume));
      // Given up on; a later command took over.
      if (!identical(sentAt, _volumeSentAt)) return false;
      if (request != _volumeRequest && !_disposed) continue;
      _volumeCommands = null;
      _volumeSentAt = null;
      _volumeSetAt = now();
      if (!applied) _volumeTarget = null;
      return applied;
    }
  }

  /// Mutes, or restores the volume before muting; returns the new volume
  /// once applied, null otherwise.
  Future<int?> toggleMute() {
    final volume = _volumeCommands == null
        ? backend.value.volume
        : _volumeTarget!;
    if (volume > 0) _volumeBeforeMute = volume.clamp(1, 100);
    return setVolume(volume == 0 ? _volumeBeforeMute : 0);
  }

  /// Saves the current frame as a PNG named after [title] and returns the
  /// file: in Screenshots under the documents on phones, in Downloads
  /// elsewhere. Throws when the player or the file system fails.
  Future<File> saveSnapshot({
    required String title,
    required bool mobile,
  }) async {
    final bytes = await backend.takeSnapshot();
    final directory = mobile
        ? Directory(
            '${(await getApplicationDocumentsDirectory()).path}/Screenshots',
          )
        : (await getDownloadsDirectory() ??
              await getApplicationDocumentsDirectory());
    await directory.create(recursive: true);
    final stamp = DateTime.now()
        .toIso8601String()
        .replaceAll(RegExp(r'[:.]'), '-')
        .substring(0, 19);
    final base = title
        .replaceFirst(RegExp(r'\.[A-Za-z0-9]{2,4}$'), '')
        .replaceAll(RegExp(r'[\\/:*?"<>|]'), '_');
    final file = File('${directory.path}/$base-$stamp.png');
    await file.writeAsBytes(bytes);
    return file;
  }

  /// Forgets the previous media's seek and loop; speed, sleep
  /// timer and repeat carry over.
  void reset() {
    _seeks.clear();
    _speedMedia++;
    _speedWorks = true;
    _set(_state.copyWith(ab: const AbLoop()));
  }

  @override
  void dispose() {
    _disposed = true;
    _seeks.clear();
    _sleepTimer?.cancel();
    super.dispose();
  }
}
