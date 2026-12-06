import 'package:sentry_flutter/sentry_flutter.dart';

import '../analytics/analytics_service.dart';

/// Reconstruct monotonic startup milestones as a bounded performance trace.
/// Retrospective spans also work when resolution and playback use two engines.
Future<void> reportPlaybackStartup(
  DateTime requestedAt,
  Map<String, Object> properties,
) async {
  if (!Sentry.isEnabled) return;
  try {
    final safe = AnalyticsService.sanitize(properties);
    final total = safe['duration_ms'] as int?;
    if (total == null || total < 0) return;
    final trace = Sentry.startTransaction(
      'playback.startup',
      'media.startup',
      startTimestamp: requestedAt,
      bindToScope: false,
      trimEnd: false,
    );
    for (final entry in safe.entries) {
      trace.setData(entry.key, entry.value);
    }
    for (final key in [
      'status',
      'source_type',
      'route',
      'playback_engine',
      'cache_status',
      'startup_boundary',
    ]) {
      if (safe[key] case final String value) trace.setTag(key, value);
    }
    // These are boundaries, not sums: source reads can overlap player open.
    final boundaries = <(String, int)>[
      if (safe['resolve_ms'] case final int ms) ('source.resolve', ms),
      if (safe['open_started_ms'] case final int ms) ('player.prepare', ms),
      (
        safe['resolve_ms'] == null
            ? 'source.resolve'
            : safe['open_started_ms'] == null
            ? 'player.prepare'
            : 'player.first_output',
        total,
      ),
    ];
    var previous = 0;
    for (final (operation, boundary) in boundaries) {
      final end = boundary.clamp(previous, total);
      final child = trace.startChild(
        operation,
        startTimestamp: requestedAt.add(Duration(milliseconds: previous)),
      );
      await child.finish(
        endTimestamp: requestedAt.add(Duration(milliseconds: end)),
      );
      previous = end;
    }
    for (final (operation, startKey, endKey) in [
      ('source.connection', '', 'connection_ms'),
      ('source.first_read', 'first_source_read_ms', 'first_source_byte_ms'),
      ('player.ready', 'open_started_ms', 'ready_ms'),
    ]) {
      final start = startKey.isEmpty ? 0 : safe[startKey] as int?;
      final end = safe[endKey] as int?;
      if (start == null || end == null || end < start || end > total) continue;
      await trace
          .startChild(
            operation,
            startTimestamp: requestedAt.add(Duration(milliseconds: start)),
          )
          .finish(endTimestamp: requestedAt.add(Duration(milliseconds: end)));
    }
    final status = switch (safe['status']) {
      'success' => const SpanStatus.ok(),
      'cancelled' => const SpanStatus.cancelled(),
      'timeout' => const SpanStatus.deadlineExceeded(),
      _ => const SpanStatus.internalError(),
    };
    await trace.finish(
      status: status,
      endTimestamp: requestedAt.add(Duration(milliseconds: total)),
    );
  } catch (_) {
    // Performance reporting cannot fail or delay playback.
  }
}
