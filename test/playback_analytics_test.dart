import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/analytics/playback_analytics.dart';
import 'package:openplayx_playback/playback.dart';

void main() {
  test('measures startup, playing, buffering and pause separately; ending emits once', () {
    var clock = Duration.zero;
    final events = <(String, Map<String, Object>)>[];
    final tracker = PlaybackAnalytics(
      clock: () => clock,
      emit: (e, p) => events.add((e, p)),
    );
    tracker.begin();
    clock = const Duration(seconds: 2);
    tracker.update(const PlayerSnapshot(status: PlaybackStatus.playing));
    expect(events.where((e) => e.$1 == 'playback_started'), isEmpty);
    tracker.startup!.presented('displayed_frame', sampleIntervalMs: 100);
    expect(
      events.where((e) => e.$1 == 'playback_started').single.$2['startup_ms'],
      2000,
    );
    clock = const Duration(seconds: 12);
    tracker.update(
      const PlayerSnapshot(status: PlaybackStatus.playing, isBuffering: true),
    );
    clock = const Duration(seconds: 15);
    tracker.update(const PlayerSnapshot(status: PlaybackStatus.paused));
    clock = const Duration(seconds: 25);
    tracker.update(const PlayerSnapshot(status: PlaybackStatus.playing));
    clock = const Duration(seconds: 30);
    tracker.update(
      const PlayerSnapshot(
        status: PlaybackStatus.ended,
        position: Duration(seconds: 15),
        duration: Duration(seconds: 15),
      ),
    );
    tracker.finish();
    tracker.update(const PlayerSnapshot(status: PlaybackStatus.ended));
    final result = events.where((e) => e.$1 == 'playback_finished').single.$2;
    expect(result['playing_ms'], 15000);
    expect(result['buffering_ms'], 3000);
    expect(result['buffering_count'], 1);
    expect(result['completed'], true);
    expect(result['progress_percent'], 100);
  });
  test(
    'seek does not imply completion; switching media finalizes old attempt',
    () {
      var clock = Duration.zero;
      final events = <(String, Map<String, Object>)>[];
      final tracker = PlaybackAnalytics(
        clock: () => clock,
        emit: (e, p) => events.add((e, p)),
      );
      tracker.begin();
      tracker.update(const PlayerSnapshot(status: PlaybackStatus.playing));
      clock = const Duration(seconds: 1);
      tracker.update(
        const PlayerSnapshot(
          status: PlaybackStatus.paused,
          position: Duration(hours: 2),
          duration: Duration(hours: 2),
        ),
      );
      tracker.begin();
      final summaries = events
          .where((e) => e.$1 == 'playback_finished')
          .toList();
      expect(summaries.single.$2['playing_ms'], 1000);
      expect(summaries.single.$2['completed'], false);
      expect(
        events.first.$2['playback_id'],
        isNot(events.last.$2['playback_id']),
      );
      tracker.update(const PlayerSnapshot(status: PlaybackStatus.error));
      expect(events.where((e) => e.$1 == 'playback_failed').length, 1);
      expect(events.where((e) => e.$1 == 'playback_finished').length, 2);
    },
  );

  group('video decoding', () {
    late Duration clock;
    late List<(String, Map<String, Object>)> events;
    late Future<Map<String, Object>?> Function() read;
    late PlaybackAnalytics tracker;
    const playing = PlayerSnapshot(status: PlaybackStatus.playing);
    Iterable<Map<String, Object>> reports() =>
        events.where((e) => e.$1 == 'playback_video_decoding').map((e) => e.$2);
    Future<void> playUntil(int seconds) async {
      clock = Duration(seconds: seconds);
      tracker.update(playing);
      await pumpEventQueue();
    }

    setUp(() {
      clock = Duration.zero;
      events = [];
      read = () async => {'decode_mode': 'software', 'video_codec': 'av1'};
      tracker = PlaybackAnalytics(
        clock: () => clock,
        emit: (e, p) => events.add((e, p)),
        readDecoding: () => read(),
        readDevice: () async => {'device_model': 'Apple TV'},
      );
      tracker.begin();
      tracker.update(playing);
    });
    tearDown(() => tracker.finish());

    test('is reported once, after the decoder settled', () async {
      await playUntil(2);
      expect(reports(), isEmpty);
      await playUntil(3);
      await playUntil(10);
      final report = reports().single;
      expect(report['playback_id'], tracker.startup!.id);
      expect(report['decode_mode'], 'software');
      expect(report['video_codec'], 'av1');
      expect(report['device_model'], 'Apple TV');
      tracker.begin();
      tracker.update(playing);
      await playUntil(14);
      expect(reports().length, 2);
    });

    test('audio is never reported and reads are bounded', () async {
      var reads = 0;
      read = () async {
        reads++;
        return null;
      };
      for (var i = 1; i < 30; i++) {
        await playUntil(i);
      }
      expect(reports(), isEmpty);
      expect(reads, 5);
    });

    test('a late reply for replaced media is dropped', () async {
      final pending = Completer<Map<String, Object>?>();
      read = () => pending.future;
      await playUntil(3);
      tracker.begin();
      pending.complete({'decode_mode': 'hardware'});
      await pumpEventQueue();
      expect(reports(), isEmpty);
    });

    test('a failing read does not interrupt playback tracking', () async {
      read = () async => throw StateError('closing');
      await playUntil(3);
      expect(reports(), isEmpty);
      tracker.finish();
      expect(events.last.$1, 'playback_finished');
    });
  });
}
