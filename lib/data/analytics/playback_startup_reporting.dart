import 'dart:async';

import '../../core/diagnostics/playback_startup.dart';
import '../diagnostics/playback_startup_trace.dart';
import 'analytics_service.dart';

PlaybackStartup createPlaybackStartup({Map<String, dynamic>? snapshot}) {
  final requestedAt = snapshot == null
      ? DateTime.now().toUtc()
      : DateTime.parse(snapshot['requested_at'] as String);
  // Across engine startup include time spent creating the player window.
  final elapsed = snapshot == null
      ? Duration.zero
      : DateTime.now().toUtc().difference(requestedAt);
  final attempt = PlaybackStartup(
    requestedAt: requestedAt,
    id: snapshot?['id'] as String?,
    initialElapsed: elapsed.isNegative ? Duration.zero : elapsed,
    initial: snapshot == null
        ? const {}
        : Map<String, Object>.from(snapshot['properties'] as Map),
    reportRequest: snapshot == null,
    emit: (event, properties) {
      unawaited(AnalyticsService.instance.capture(event, properties));
      if (event == 'playback_startup_completed' &&
          !AnalyticsService.instance.forwarding) {
        unawaited(reportPlaybackStartup(requestedAt, properties));
      }
    },
  );
  if (snapshot != null && attempt.properties.containsKey('status')) {
    attempt.completeTransfer();
  }
  return attempt;
}
