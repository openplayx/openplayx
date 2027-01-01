import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/files/local_media_picker.dart';
import 'package:openplayx/presentation/player/state/desktop_chrome.dart';
import 'package:openplayx/presentation/player/state/player_prefs.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';

/// When the controls appear by themselves (OPENP-461): not when media starts
/// or plays on after buffering, but when it is paused, ends or fails.
void main() {
  const edge = PlayerPrefs(
    windowControls: DesktopControlsMode.edge,
    fullscreenControls: DesktopControlsMode.edge,
  );
  final players = {
    'phone': (AppInteraction.mobile, const Size(390, 844), const PlayerPrefs()),
    'tablet': (
      AppInteraction.mobile,
      const Size(1180, 820),
      const PlayerPrefs(),
    ),
    'desktop': (AppInteraction.desktop, null, const PlayerPrefs()),
    'desktop with edge controls': (AppInteraction.desktop, null, edge),
    'TV': (AppInteraction.tv, null, const PlayerPrefs()),
  };

  for (final MapEntry(key: name, value: (interaction, size, prefs))
      in players.entries) {
    group(name, () {
      Future<PlayerHarness> open(WidgetTester tester) => PlayerHarness.open(
        tester,
        interaction,
        size: size,
        prefs: prefs,
        showsControls: false,
      );

      /// Every change of the controls from now on.
      List<bool> changes(PlayerHarness h) {
        final shown = h.page.controlsVisibility;
        final seen = <bool>[];
        void add() => seen.add(shown.value);
        shown.addListener(add);
        addTearDown(() => shown.removeListener(add));
        return seen;
      }

      bool shown(PlayerHarness h) => h.page.controlsVisibility.value;

      testWidgets('media starts with the picture alone', (tester) async {
        final h = await open(tester);
        expect(h.backend.value.status, PlaybackStatus.playing);
        expect(shown(h), isFalse);

        final seen = changes(h);
        // Engines report paused media before the first picture.
        h.backend.opening = [PlaybackStatus.opening, PlaybackStatus.paused];
        final gate = Completer<void>();
        h.backend.openGate = gate.future;
        final opened = h.page.playSelection(h.nextSelection());
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        expect(
          find.byKey(const ValueKey('player-loading-overlay')),
          findsOneWidget,
        );
        gate.complete();
        await opened;
        await tester.pumpAndSettle();
        expect(h.backend.value.status, PlaybackStatus.playing);
        expect(seen, isEmpty);
        expect(shown(h), isFalse);
      });

      testWidgets('nor while an engine that took the media is still idle', (
        tester,
      ) async {
        final h = await open(tester);
        final seen = changes(h);
        h.backend.startsLate = true;
        await h.page.playSelection(h.nextSelection());
        await tester.pump(const Duration(seconds: 30));
        expect(h.backend.value.status, PlaybackStatus.idle);
        expect(seen, isEmpty);
        h.backend.report(status: PlaybackStatus.opening);
        await tester.pump(const Duration(seconds: 1));
        h.backend.report(status: PlaybackStatus.playing);
        await tester.pump(const Duration(seconds: 1));
        expect(seen, isEmpty);
      });

      for (final late in [false, true]) {
        final engine = late ? 'an engine that is still idle' : 'an engine';
        testWidgets('media that $engine gives up shows them to stay', (
          tester,
        ) async {
          final h = await open(tester);
          h.backend.startsLate = late;
          if (!late) h.backend.fail = true;
          await h.page.playSelection(h.nextSelection());
          await tester.pump();
          if (late) {
            expect(shown(h), isFalse);
            h.backend.report(status: PlaybackStatus.error);
            await tester.pump();
          }
          expect(shown(h), isTrue);
          await tester.pump(const Duration(minutes: 1));
          expect(shown(h), isTrue);
        });
      }

      testWidgets('controls on screen leave at once for other media', (
        tester,
      ) async {
        final h = await open(tester);
        await h.backend.pause();
        await tester.pumpAndSettle();
        final seen = changes(h);
        final opened = h.page.playSelection(h.nextSelection());
        await tester.pump();
        await tester.pump();
        expect(seen, [false]);
        // Not even a fade.
        expect(
          find.byWidgetPredicate(
            (w) =>
                w is FadeTransition &&
                w.opacity.value > 0 &&
                w.opacity.value < 1,
          ),
          findsNothing,
        );
        await opened;
        await tester.pumpAndSettle();
        expect(seen, [false]);
      });

      testWidgets('neither does a file dropped on playing media', (
        tester,
      ) async {
        final h = await open(tester);
        final seen = changes(h);
        await h.page.openDroppedFile(
          LocalMedia(Uri.file('/other.mp4'), 'other.mp4'),
        );
        await tester.pumpAndSettle();
        expect(h.backend.opened.last, Uri.file('/other.mp4'));
        expect(seen, isEmpty);
      });

      testWidgets('playing on after buffering does not show them', (
        tester,
      ) async {
        final h = await open(tester);
        final seen = changes(h);
        h.backend.report(status: PlaybackStatus.opening);
        await tester.pump(const Duration(seconds: 1));
        h.backend.report(status: PlaybackStatus.playing);
        await tester.pumpAndSettle();
        expect(seen, isEmpty);
        expect(shown(h), isFalse);
      });

      for (final status in [
        PlaybackStatus.paused,
        PlaybackStatus.ended,
        PlaybackStatus.error,
        // The engine stopped or was closed.
        PlaybackStatus.idle,
      ]) {
        testWidgets('${status.name} shows them to stay', (tester) async {
          final h = await open(tester);
          h.backend.report(status: status);
          await tester.pump();
          expect(shown(h), isTrue);
          await tester.pump(const Duration(minutes: 1));
          expect(shown(h), isTrue);
        });
      }

      testWidgets('resuming lets them leave after their usual time', (
        tester,
      ) async {
        final h = await open(tester);
        await h.backend.pause();
        await tester.pump();
        await h.backend.play();
        await tester.pump(const Duration(milliseconds: 500));
        expect(shown(h), isTrue);
        await tester.pump(const Duration(seconds: 16));
        expect(shown(h), isFalse);
      });

      testWidgets('the viewer calls them, and they leave again', (
        tester,
      ) async {
        final h = await open(tester);
        // Beside the buttons: a mouse at rest on them keeps them.
        final beside = tester.view.physicalSize.center(const Offset(90, -130));
        switch (interaction) {
          case AppInteraction.mobile:
            await h.tapAt(beside);
          case AppInteraction.desktop:
            final mouse = await tester.createGesture(
              kind: PointerDeviceKind.mouse,
            );
            addTearDown(mouse.removePointer);
            await mouse.addPointer(location: beside);
            await mouse.moveBy(const Offset(0, 40));
            if (prefs == edge) {
              // There the bar at the mouse comes, not all controls. A click
              // pauses, and the next one plays on.
              expect(shown(h), isFalse);
              await tester.tapAt(beside, kind: PointerDeviceKind.mouse);
              await tester.pump(const Duration(milliseconds: 500));
              expect(shown(h), isTrue);
              await tester.tapAt(beside, kind: PointerDeviceKind.mouse);
              await tester.pump(const Duration(milliseconds: 500));
              expect(h.backend.value.status, PlaybackStatus.playing);
            }
          case AppInteraction.tv:
            await h.press(LogicalKeyboardKey.arrowDown);
        }
        await tester.pump(const Duration(milliseconds: 500));
        expect(shown(h), isTrue);
        await tester.pump(const Duration(seconds: 16));
        expect(shown(h), isFalse);
      });
    });
  }

  testWidgets('screen readers keep the controls from the start', (
    tester,
  ) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(accessibleNavigation: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.mobile,
      showsControls: false,
    );
    expect(h.page.controlsVisibility.value, isTrue);
    await tester.pump(const Duration(minutes: 1));
    expect(h.page.controlsVisibility.value, isTrue);
  });
}
