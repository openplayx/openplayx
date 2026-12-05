import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/display/screen_awake.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/capabilities/playback/controllers/player_controller.dart';
import 'package:openplayx_playback/playback.dart';

import 'player_page_test.dart' show FakeBackend;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeBackend backend;
  late PlayerController controller;
  late ScreenAwakeCoordinator coordinator;
  late List<bool> requests;

  setUp(() {
    requests = [];
    coordinator = ScreenAwakeCoordinator(
      setEnabled: (value) async {
        requests.add(value);
      },
    );
    backend = FakeBackend();
    controller = PlayerController(
      backend: backend,
      sources: SourceManager(),
      screenAwake: ScreenAwakeSession(coordinator: coordinator),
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
    controller.beginMedia('test.mp4');
  });

  tearDown(() async {
    if (!controller.disposed) controller.dispose();
    await coordinator.settled;
    backend.dispose();
  });

  test(
    'playing acquires; progress retains; pause and all terminal states release',
    () async {
      for (final status in [
        PlaybackStatus.paused,
        PlaybackStatus.ended,
        PlaybackStatus.error,
        PlaybackStatus.idle,
        PlaybackStatus.opening,
      ]) {
        backend.value = const PlayerSnapshot(status: PlaybackStatus.playing);
        await coordinator.settled;
        expect(requests.last, true);
        final count = requests.length;
        backend.value = const PlayerSnapshot(
          status: PlaybackStatus.playing,
          position: Duration(seconds: 1),
        );
        await coordinator.settled;
        expect(requests.length, count);
        backend.value = PlayerSnapshot(status: status);
        await coordinator.settled;
        expect(requests.last, false, reason: status.name);
      }
    },
  );

  test(
    'background and closing release before the backend finishes pausing',
    () async {
      backend.value = const PlayerSnapshot(status: PlaybackStatus.playing);
      await coordinator.settled;
      controller.setBackground(true);
      await coordinator.settled;
      expect(requests.last, false);
      // A late playing event in the background must not reacquire.
      backend.value = const PlayerSnapshot(status: PlaybackStatus.playing);
      await coordinator.settled;
      expect(requests.last, false);
      controller.setBackground(false);
      await backend.play();
      await coordinator.settled;
      expect(requests.last, true);
      controller.setClosing(true);
      await coordinator.settled;
      expect(requests.last, false);
    },
  );

  test(
    'disposing a playing controller releases and ignores later events',
    () async {
      backend.value = const PlayerSnapshot(status: PlaybackStatus.playing);
      await coordinator.settled;
      controller.dispose();
      await coordinator.settled;
      expect(requests.last, false);
      final count = requests.length;
      await backend.play();
      await coordinator.settled;
      expect(requests.length, count);
    },
  );
}
