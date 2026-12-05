import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/capabilities/playback/controllers/player_controller.dart';
import 'package:openplayx_playback/playback.dart';

import 'player_page_test.dart' show FakeBackend;

void main() {
  test('resuming history still reports a simultaneous playback status change', () async {
    final backend = FakeBackend();
    final sources = SourceManager();
    final statuses = <PlaybackStatus>[];
    final controller = PlayerController(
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
      onStatusChanged: () => statuses.add(backend.value.status),
      onBoostEnded: () {},
    );
    addTearDown(() async {
      controller.dispose();
      backend.dispose();
      await sources.dispose();
    });
    controller.beginMedia('video');
    backend.value = const PlayerSnapshot(status: PlaybackStatus.playing);
    controller.history.resumeAt(const Duration(seconds: 20));
    backend.value = const PlayerSnapshot(
      status: PlaybackStatus.paused,
      duration: Duration(minutes: 1),
      canSeek: true,
    );
    // A paused player need not emit any further progress events to refresh UI.
    expect(statuses, [PlaybackStatus.playing, PlaybackStatus.paused]);
    await Future<void>.delayed(Duration.zero);
    expect(backend.seeks, [const Duration(seconds: 20)]);
  });
}
