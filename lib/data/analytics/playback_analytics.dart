import 'dart:async';

import 'package:openplayx_playback/playback.dart';

import '../../core/diagnostics/playback_startup.dart';

/// Measures wall time in each playback state, excluding paused time and seeks.
/// Does not retain media names, URLs, paths or resource identities.
class PlaybackAnalytics {
  PlaybackAnalytics({
    required this.emit,
    this.readDecoding,
    this.readDevice,
    Duration Function()? clock,
  }) {
    final timer = Stopwatch()..start();
    _clock = clock ?? (() => timer.elapsed);
  }
  final void Function(String, Map<String, Object>) emit;

  /// Reads the active video decoder; null when no video is being decoded.
  final Future<Map<String, Object>?> Function()? readDecoding;
  final Future<Map<String, Object>> Function()? readDevice;

  /// A hardware decoder can still fall back to software on its first frames.
  static const _decodingSettleMs = 3000;
  static const _decodingAttempts = 5;
  int _decodingReads = 0;
  bool _decodingBusy = false, _decodingDone = false;
  late final Duration Function() _clock;
  Duration? _last, _lastReport;
  PlaybackStartup? startup;
  PlayerSnapshot _previous = const PlayerSnapshot();
  int _playing = 0, _buffering = 0, _bufferCount = 0;
  bool _hasPlayed = false;
  String? _id;

  void begin({PlaybackStartup? attempt}) {
    finish();
    _last = _lastReport = _clock();
    final origin = _clock();
    startup =
        attempt ?? PlaybackStartup(emit: emit, clock: () => _clock() - origin);
    startup!.claim();
    _playing = _buffering = _bufferCount = 0;
    _hasPlayed = false;
    _decodingReads = 0;
    _decodingBusy = _decodingDone = false;
    _previous = const PlayerSnapshot();
    _id = startup!.id;
  }

  void _account(Duration now) {
    if (_last == null) return;
    final ms = (now - _last!).inMilliseconds;
    if (_hasPlayed && _previous.isBuffering) {
      _buffering += ms;
    } else if (_hasPlayed && _previous.status == PlaybackStatus.playing) {
      _playing += ms;
    }
    _last = now;
  }

  Map<String, Object> get _summary => {
    'playback_id': _id!,
    'playing_ms': _playing,
    'buffering_ms': _buffering,
    'buffering_count': _bufferCount,
    'position_ms': _previous.position.inMilliseconds,
    'media_duration_ms': _previous.duration.inMilliseconds,
    if (_previous.duration.inMilliseconds > 0)
      'progress_percent':
          (_previous.position.inMilliseconds /
                  _previous.duration.inMilliseconds *
                  100)
              .clamp(0, 100),
  };

  void update(PlayerSnapshot value) {
    if (_id == null) return;
    final now = _clock();
    _account(now);
    if (_hasPlayed && value.isBuffering && !_previous.isBuffering) {
      _bufferCount++;
    }
    _previous = value;
    if (!_hasPlayed &&
        value.status == PlaybackStatus.playing &&
        !value.isBuffering) {
      _hasPlayed = true;
      startup?.mark('ready_ms');
    }
    if (value.status == PlaybackStatus.ended) {
      finish(completed: true);
    } else if (value.status == PlaybackStatus.error) {
      startup?.finish('failed');
      emit('playback_failed', {
        'playback_id': _id!,
        'error_category': 'playback',
      });
      finish();
    } else if (now - _lastReport! >= const Duration(minutes: 1)) {
      _lastReport = now;
      // Progress reports are cumulative; final summaries are a separate event.
      emit('playback_progress', _summary);
    }
    // Later reads, for a decoder that was not ready, are a second apart.
    if (_id != null &&
        !_decodingDone &&
        !_decodingBusy &&
        _decodingReads < _decodingAttempts &&
        value.status == PlaybackStatus.playing &&
        _playing >= _decodingSettleMs + _decodingReads * 1000) {
      unawaited(_reportDecoding());
    }
  }

  /// Reports once per playback how its video is decoded.
  Future<void> _reportDecoding() async {
    final read = readDecoding;
    if (read == null) return;
    final attempt = startup;
    bool current() => _id != null && identical(attempt, startup);
    _decodingReads++;
    _decodingBusy = true;
    try {
      final decoding = await read();
      if (!current() || decoding == null) return;
      final device = await readDevice?.call();
      if (!current()) return;
      _decodingDone = true;
      emit('playback_video_decoding', {
        'playback_id': _id!,
        'source_type': ?attempt?.properties['source_type'],
        ...?device,
        ...decoding,
      });
    } catch (_) {
      // Optional diagnostics must never interrupt playback.
    } finally {
      if (identical(attempt, startup)) _decodingBusy = false;
    }
  }

  void finish({bool completed = false}) {
    if (_id == null) return;
    _account(_clock());
    startup?.finish('cancelled');
    emit('playback_finished', {..._summary, 'completed': completed});
    _id = null;
    _last = null;
  }
}
