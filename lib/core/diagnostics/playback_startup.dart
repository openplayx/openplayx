import 'dart:async';

/// One user playback attempt, shared by source resolution and the player.
/// Contains only bounded measurements and enum-like labels, never media data.
class PlaybackStartup {
  PlaybackStartup({
    required this.emit,
    Duration Function()? clock,
    this.id,
    this.requestedAt,
    Duration initialElapsed = Duration.zero,
    Map<String, Object> initial = const {},
    bool reportRequest = true,
    Duration timeout = const Duration(seconds: 30),
  }) {
    id ??=
        '${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}-${_sequence++}';
    requestedAt ??= DateTime.now().toUtc();
    final watch = Stopwatch()..start();
    _clock = clock ?? (() => initialElapsed + watch.elapsed);
    _data.addAll({
      'startup_metric_version': 2,
      'cache_read_bytes': 0,
      'source_read_bytes': 0,
      'cache_status': 'unknown',
      'route': 'unknown',
      'source_type': 'unknown',
      'playback_engine': 'unknown',
      ...initial,
    });
    if (reportRequest) _send('playback_requested');
    final remaining = timeout - elapsed;
    _timer = Timer(
      remaining.isNegative ? Duration.zero : remaining,
      () => finish('timeout'),
    );
  }

  static int _sequence = 0;
  static final zoneKey = Object();
  static PlaybackStartup? get current =>
      Zone.current[zoneKey] as PlaybackStartup?;
  final void Function(String, Map<String, Object>) emit;
  String? id;
  DateTime? requestedAt;
  late final Duration Function() _clock;
  Timer? _timer;
  bool _done = false, _claimed = false;
  final _data = <String, Object>{};
  Duration get elapsed => _clock();
  bool get pending => !_done;
  Map<String, Object> get properties => {'playback_id': id!, ..._data};

  void context(Map<String, Object> values) {
    if (_done) return;
    _data.addAll(values);
  }

  void mark(String name) {
    if (!_done) _data.putIfAbsent(name, () => elapsed.inMilliseconds);
  }

  void bytes(int count, {required bool cached}) {
    if (_done || count <= 0) return;
    final key = cached ? 'cache_read_bytes' : 'source_read_bytes';
    _data[key] = (_data[key] as int? ?? 0) + count;
    if (cached) _data['cache_status'] = 'hit';
    if (!cached &&
        _data['cache_status'] != 'hit' &&
        _data['cache_status'] != 'disabled') {
      _data['cache_status'] = 'miss';
    }
    if (!cached) mark('first_source_byte_ms');
  }

  void claim() => _claimed = true;
  void cancelIfUnclaimed() {
    if (!_claimed) finish('cancelled');
  }

  void presented(String boundary, {int? sampleIntervalMs}) {
    if (_done) return;
    _data['startup_boundary'] = boundary;
    if (sampleIntervalMs != null) {
      _data['sample_interval_ms'] = sampleIntervalMs;
    }
    finish('success');
  }

  void finish(String status) {
    if (_done) return;
    _done = true;
    _timer?.cancel();
    _data['status'] = status;
    final milliseconds = elapsed.inMilliseconds;
    _data['duration_ms'] = milliseconds;
    if (status == 'success') {
      _data['startup_ms'] = milliseconds;
      _send('playback_started');
    } else if (status == 'timeout' || status == 'failed') {
      _data.putIfAbsent('error_category', () => status == 'timeout' ? 'timeout' : 'playback');
    }
    _send('playback_startup_completed');
  }

  void _send(String event) {
    try {
      emit(event, properties);
    } catch (_) {
      /* Never delay playback. */
    }
  }

  Map<String, Object> snapshot() => {
    'id': id!,
    'requested_at': requestedAt!.toIso8601String(),
    'elapsed_us': elapsed.inMicroseconds,
    'properties': Map<String, Object>.of(_data),
  };

  /// The receiving engine resumes the same attempt without another request.
  void transfer() {
    _claimed = true;
    _timer?.cancel();
  }

  void completeTransfer() {
    _done = true;
    _timer?.cancel();
  }
}
