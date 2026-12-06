import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/controllers/player_controller.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/core/diagnostics/playback_startup.dart';
import 'package:openplayx_playback/playback.dart';

import 'player_page_test.dart' show FakeBackend;

class Frames extends FakeBackend {
  int frames = 0;
  Completer<PlayerStats?>? pendingStats;
  @override
  Future<PlayerStats?> getStats() async => pendingStats == null
      ? PlayerStats(displayedPictures: frames)
      : pendingStats!.future;
}

void main() {
  late Frames backend;
  late PlayerController controller;
  late SourceManager sources;
  setUp(() {
    backend = Frames();
    sources = SourceManager();
    controller = PlayerController(
      backend: backend,
      sources: sources,
      attempt: (action) async {
        await action();
        return true;
      },
      canControl: () => true,
      onSaveFailed: () {},
      onTitle: (_) {},
      onSleepFinished: () {},
      onCommandFailed: () {},
      onStatusChanged: () {},
      onBoostEnded: () {},
    );
  });
  tearDown(() async {
    controller.dispose();
    await controller.releaseStream();
    backend.dispose();
    await sources.dispose();
  });

  testWidgets('playing waits for displayed pictures and completes only once', (
    tester,
  ) async {
    final events = <(String, Map<String, Object>)>[];
    var clock = const Duration(seconds: 4);
    final startup = PlaybackStartup(
      clock: () => clock,
      emit: (e, p) => events.add((e, p)),
      initial: {'source_type': 'smb', 'route': 'relay'},
    );
    startup.mark('resolve_ms');
    controller.beginMedia('Private movie', startup: startup);
    await controller.openSelection(
      SourceSelection(
        'Private movie',
        PlayableStream(Uri.parse('http://127.0.0.1/video'), startup: startup),
        ref: const ResourceRef('source', '/private.mp4'),
      ),
    );
    expect(backend.value.status, PlaybackStatus.playing);
    expect(events.where((e) => e.$1 == 'playback_started'), isEmpty);
    clock = const Duration(seconds: 6);
    backend.frames = 1;
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 500));
    final result = events.where((e) => e.$1 == 'playback_started').single.$2;
    expect(result['startup_ms'], 6000);
    expect(result['startup_boundary'], 'displayed_frame');
    expect(result['sample_interval_ms'], 100);
    expect(result['route'], 'relay');
    expect(result['source_type'], 'smb');
    expect(events.where((e) => e.$1 == 'playback_requested').length, 1);
  });

  testWidgets(
    'a late stats reply from replaced media cannot start the next attempt',
    (tester) async {
      final oldEvents = <String>[], newEvents = <String>[];
      final old = PlaybackStartup(emit: (e, _) => oldEvents.add(e));
      controller.beginMedia('old', startup: old);
      backend.pendingStats = Completer<PlayerStats?>();
      await controller.openSelection(
        SourceSelection(
          'old',
          PlayableStream(Uri.parse('http://127.0.0.1/old')),
        ),
      );
      final oldStats = backend.pendingStats!;
      final fresh = PlaybackStartup(emit: (e, _) => newEvents.add(e));
      controller.beginMedia('new', startup: fresh);
      backend.pendingStats = null;
      await controller.openSelection(
        SourceSelection(
          'new',
          PlayableStream(Uri.parse('http://127.0.0.1/new')),
        ),
      );
      oldStats.complete(const PlayerStats(displayedPictures: 99));
      await tester.pump();
      expect(oldEvents.where((e) => e == 'playback_started'), isEmpty);
      expect(newEvents.where((e) => e == 'playback_started'), isEmpty);
      expect(old.pending, isFalse);
      backend.frames = 1;
      await tester.pump(const Duration(milliseconds: 100));
      expect(newEvents.where((e) => e == 'playback_started').length, 1);
      controller.endMedia();
    },
  );
}
