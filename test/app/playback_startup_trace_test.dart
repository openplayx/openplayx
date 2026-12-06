import 'package:flutter_test/flutter_test.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:openplayx/data/diagnostics/playback_startup_trace.dart';

class NoNetwork implements Transport {
  @override
  Future<SentryId?> send(SentryEnvelope envelope) async => null;
}

void main() {
  tearDown(Sentry.close);
  test('Sentry receives original phase timestamps, outcome and safe correlation properties', () async {
    SentryTransaction? result;
    await Sentry.init((options) {
      options
        ..dsn = 'https://public@example.invalid/1'
        ..transport = NoNetwork()
        ..traceLifecycle = SentryTraceLifecycle.static
        ..tracesSampleRate = 1.0
        ..beforeSendTransaction = (transaction, hint) {
          result = transaction;
          return null;
        };
      options.integrations.clear();
    });
    final start = DateTime.now().toUtc().subtract(const Duration(seconds: 8));
    await reportPlaybackStartup(start, {
      'playback_id': 'attempt-1',
      'source_type': 'smb',
      'route': 'relay',
      'status': 'success',
      'startup_boundary': 'displayed_frame',
      'duration_ms': 8000,
      'startup_ms': 8000,
      'resolve_ms': 2000,
      'open_started_ms': 3000,
      'connection_ms': 1500,
      'first_source_read_ms': 3500,
      'first_source_byte_ms': 4000,
      'url': 'smb://secret/private.mp4',
      'password': 'secret',
    });
    expect(result, isNotNull);
    expect(result!.startTimestamp, start);
    expect(result!.timestamp, start.add(const Duration(seconds: 8)));
    expect(result!.tags!['route'], 'relay');
    expect(result!.contexts.trace!.data!['playback_id'], 'attempt-1');
    final phases = result!.spans;
    final resolve = phases.singleWhere(
      (s) => s.context.operation == 'source.resolve',
    );
    expect(
      resolve.endTimestamp!.difference(resolve.startTimestamp),
      const Duration(seconds: 2),
    );
    final read = phases.singleWhere(
      (s) => s.context.operation == 'source.first_read',
    );
    expect(
      read.endTimestamp!.difference(read.startTimestamp),
      const Duration(milliseconds: 500),
    );
    expect(result!.contexts.trace!.data!.containsKey('url'), isFalse);
    expect(result!.contexts.trace!.data!.containsKey('password'), isFalse);
  });
}
