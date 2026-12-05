import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/capabilities/display/screen_awake.dart';
import 'package:openplayx/capabilities/playback/controllers/player_controller.dart';
import 'package:openplayx/capabilities/playback/models/player_state.dart';
import 'package:openplayx_playback/playback.dart';

import 'player_page_test.dart' show FakeBackend;

void main() {
  for (final entry in {
    MediaInputProblem.audioDiscRequired: PlayerError.audioDiscRequired,
    MediaInputProblem.protectedAudio: PlayerError.protectedAudio,
  }.entries) {
    test('shows the specific input error for ${entry.key}', () async {
      final backend = FakeBackend();
      final sources = SourceManager();
      var failures = 0;
      final controller = PlayerController(
        backend: backend,
        screenAwake: ScreenAwakeSession(
          coordinator: ScreenAwakeCoordinator(setEnabled: (_) async {}),
        ),
        sources: sources,
        attempt: (action) async {
          await action();
          return true;
        },
        canControl: () => true,
        onSaveFailed: () {},
        onTitle: (_) {},
        onSleepFinished: () {},
        onCommandFailed: () {
          failures++;
        },
        onStatusChanged: () {},
        onBoostEnded: () {},
      );
      try {
        await controller.command(
          () async => throw MediaInputUnsupported(entry.key),
        );
        expect(controller.state.error, entry.value);
        expect(failures, 1);
      } finally {
        controller.dispose();
        await controller.releaseStream();
        backend.dispose();
        await sources.dispose();
      }
    });
  }
}
