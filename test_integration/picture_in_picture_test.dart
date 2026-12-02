import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:openplayx/data/files/local_media_picker.dart';
import 'package:openplayx/features/player/adapters/player_engines.dart';
import 'package:openplayx/features/player/controller/picture_in_picture_controller.dart';
import 'package:openplayx/features/player/view/player_page.dart';
import 'package:openplayx_playback/playback.dart';

import '../test/app_test_host.dart';
import 'support/test_video.dart';

/// Drives the platform's real PiP (AVKit on iOS, the activity's PiP on
/// Android) through the app's own player, engine and channel, so failures in
/// the native layer show up here rather than only on a phone in someone's
/// hand. Widget tests mock the channel and the video view and cannot.
void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('system PiP starts, keeps playing in the background and exits', (
    tester,
  ) async {
    final directory = await Directory.systemTemp.createTemp('openplayx-pip-');
    final file = await createTestVideo(directory);
    final backend = createPlayerBackend();
    final pip = PictureInPictureController();
    final phases = <PictureInPicturePhase>[];
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      backend.dispose();
      await directory.delete(recursive: true);
    });

    Future<void> waitFor(String what, bool Function() condition) async {
      for (var i = 0; i < 150; i++) {
        await tester.pump(const Duration(milliseconds: 100));
        if (condition()) return;
      }
      fail(
        'Timed out waiting for $what: ${backend.value.status} '
        '${backend.value.position} pip=${pip.active}/${pip.entering}',
      );
    }

    await tester.pumpWidget(
      TestApp(
        home: PlayerPage(
          backend: backend,
          pictureInPicture: pip,
          onPictureInPicture: phases.add,
          pickMedia: () async =>
              LocalMedia(Uri.file(file.path), 'openplayx-test.mp4'),
        ),
      ),
    );
    // A live player never settles; pump frames instead of pumpAndSettle.
    await tester.pump(const Duration(milliseconds: 500));
    unawaited(
      tester.state<PlayerPageState>(find.byType(PlayerPage)).openFile(),
    );
    await waitFor(
      'playback',
      () =>
          backend.value.status == PlaybackStatus.playing &&
          backend.value.position > Duration.zero,
    );

    final button = find.byTooltip('画中画');
    debugPrint(
      'PiP test: supported=${pip.supported} '
      'output=${backend.supportsPictureInPictureOutput} '
      'button=${button.evaluate().length}',
    );
    if (!pip.supported || button.evaluate().isEmpty) {
      markTestSkipped('No system picture in picture on this device');
      return;
    }
    debugPrint('PiP test: playing, entering PiP');
    await tester.tap(button);
    await waitFor('PiP to start', () => pip.active);
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      expect(phases, [PictureInPicturePhase.started]);
    }

    // Leaving the app must not pause a video that plays in the PiP window.
    // Every lifecycle observer sees this, the video view's included.
    debugPrint('PiP test: PiP active, sending the app to the background');
    final before = backend.value.position;
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pump(const Duration(seconds: 3));
    expect(backend.value.status, PlaybackStatus.playing);
    expect(
      backend.value.position - before,
      greaterThan(const Duration(seconds: 1)),
    );
    for (final state in [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      binding.handleAppLifecycleStateChanged(state);
    }

    await pip.exit();
    await waitFor('PiP to end', () => !pip.keepsPlaying);
    expect(backend.value.status, PlaybackStatus.playing);
  });
}
