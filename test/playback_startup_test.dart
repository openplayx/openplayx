import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/diagnostics/playback_startup.dart';
import 'package:openplayx/data/analytics/playback_analytics.dart';
import 'package:openplayx/data/analytics/playback_startup_reporting.dart';
import 'package:openplayx/data/analytics/analytics_service.dart';
import 'package:openplayx_playback/playback.dart';

void main() {
  test('one attempt includes resolution, player preparation and first output; playing is not presentation', () {
    var clock = Duration.zero;
    final events = <(String, Map<String, Object>)>[];
    final startup = PlaybackStartup(
      clock: () => clock,
      emit: (e, p) => events.add((e, p)),
    );
    addTearDown(() => startup.finish('cancelled'));
    clock = const Duration(seconds: 2);
    startup.mark('resolve_ms');
    final tracker = PlaybackAnalytics(
      clock: () => clock,
      emit: (e, p) => events.add((e, p)),
    );
    tracker.begin(attempt: startup);
    clock = const Duration(seconds: 3);
    startup.mark('open_started_ms');
    clock = const Duration(seconds: 5);
    tracker.update(const PlayerSnapshot(status: PlaybackStatus.playing));
    expect(events.where((e) => e.$1 == 'playback_started'), isEmpty);
    clock = const Duration(seconds: 7);
    startup.presented('displayed_frame', sampleIntervalMs: 100);
    startup.presented('displayed_frame');
    tracker.finish();
    final result = events
        .where((e) => e.$1 == 'playback_startup_completed')
        .single
        .$2;
    expect(result['resolve_ms'], 2000);
    expect(result['open_started_ms'], 3000);
    expect(result['ready_ms'], 5000);
    expect(result['startup_ms'], 7000);
    expect(result['status'], 'success');
    expect(events.where((e) => e.$1 == 'playback_requested').length, 1);
    expect(events.where((e) => e.$1 == 'playback_started').length, 1);
    expect(events.map((e) => e.$2['playback_id']).toSet(), {startup.id});
  });

  test(
    'failure/cancellation finish once without a misleading successful duration',
    () {
      for (final status in ['failed', 'cancelled']) {
        final events = <(String, Map<String, Object>)>[];
        final s = PlaybackStartup(emit: (e, p) => events.add((e, p)));
        s.finish(status);
        s.presented('displayed_frame');
        s.cancelIfUnclaimed();
        expect(events.where((e) => e.$1 == 'playback_started'), isEmpty);
        expect(events.last.$2['status'], status);
        expect(events.last.$2.containsKey('startup_ms'), isFalse);
        expect(
          events.where((e) => e.$1 == 'playback_startup_completed').length,
          1,
        );
      }
    },
  );

  testWidgets('timeout reports an attempt that never reaches first output', (
    tester,
  ) async {
    final events = <(String, Map<String, Object>)>[];
    final s = PlaybackStartup(
      emit: (e, p) => events.add((e, p)),
      timeout: const Duration(seconds: 2),
    );
    await tester.pump(const Duration(seconds: 2));
    expect(s.pending, isFalse);
    expect(events.last.$2['status'], 'timeout');
    expect(events.where((e) => e.$1 == 'playback_started'), isEmpty);
  });

  test(
    'cache/source counters stop at first output and disabled stays distinct',
    () {
      final s = PlaybackStartup(emit: (_, _) {});
      s.context({'cache_status': 'disabled'});
      s.bytes(1024, cached: false);
      expect(s.properties['cache_status'], 'disabled');
      s.context({'cache_status': 'unknown'});
      s.bytes(1024, cached: false);
      s.bytes(256, cached: true);
      s.presented('displayed_frame');
      s.bytes(10000, cached: false);
      expect(s.properties['cache_status'], 'hit');
      expect(s.properties['cache_read_bytes'], 256);
      expect(s.properties['source_read_bytes'], 2048);
    },
  );

  test(
    'ownership transfer retains metrics and does not report another request',
    () {
      final events = <String>[];
      final s = PlaybackStartup(emit: (e, _) => events.add(e));
      s.mark('resolve_ms');
      final snapshot = s.snapshot();
      s.transfer();
      s.cancelIfUnclaimed();
      s.bytes(7, cached: true);
      expect(s.properties['cache_read_bytes'], 7);
      expect(snapshot['id'], s.id);
      expect(events, ['playback_requested']);
      s.completeTransfer();
      s.presented('displayed_frame');
      expect(events, ['playback_requested']);
    },
  );

  test(
    'telemetry labels and metrics survive filtering without source details',
    () {
      final safe = AnalyticsService.sanitize({
        'route': 'relay',
        'source_type': 'smb',
        'cache_status': 'hit',
        'playback_engine': 'vlc',
        'startup_boundary': 'displayed_frame',
        'startup_ms': 7200,
        'first_byte_ms': 200,
        'cache_read_bytes': 123,
        'status': 'timeout',
        'startup_metric_version': 2,
        'url': 'smb://private/secret.mp4',
        'route_address': 'private-host',
        'moov_contents': 'private',
        'playback_engine_debug': 'secret',
      });
      expect(safe.length, 10);
      expect(safe['startup_boundary'], 'displayed_frame');
      expect(
        AnalyticsService.sanitize({
          'route': 'private-host',
          'startup_boundary': '/private/movie',
          'cache_read_bytes': double.nan,
        }),
        isEmpty,
      );
    },
  );
  test('a terminal attempt handed to another engine stays terminal', () {
    final original = PlaybackStartup(emit: (_, _) {});
    original.mark('resolve_ms');
    original.finish('timeout');
    final restored = createPlaybackStartup(snapshot: original.snapshot());
    expect(restored.id, original.id);
    expect(restored.requestedAt, original.requestedAt);
    expect(restored.pending, isFalse);
    expect(restored.properties['status'], 'timeout');
    restored.presented('displayed_frame');
    expect(restored.properties['status'], 'timeout');
  });
}
