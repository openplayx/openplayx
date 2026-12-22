import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/state/desktop_chrome.dart';

import 'package:openplayx/presentation/player/state/player_prefs.dart';
import 'package:openplayx/presentation/player/state/tv_input_mode.dart';
import 'package:openplayx/presentation/player/widgets/player_widgets.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:sqlite3/sqlite3.dart' show sqlite3;

import '../../support/player_harness.dart';

const _left = LogicalKeyboardKey.arrowLeft;
const _right = LogicalKeyboardKey.arrowRight;

Duration _s(int seconds) => Duration(seconds: seconds);
const _ms = Duration(milliseconds: 1);

/// Back 5 s, forward 30 s: no two directions are alike anywhere.
final _uneven = PlayerPrefs(jumpBack: _s(5), jumpForward: _s(30));

AppLocalizations _l(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(PlayerPage)));

/// The player with the settings of an app, which [settings] changes.
Future<(PlayerHarness, AppThemeController)> _open(
  WidgetTester tester,
  AppInteraction interaction, {
  PlayerPrefs prefs = const PlayerPrefs(),
  int at = 300,
  Size? size,
}) async {
  final store = SourceConfigurationService(sqlite3.openInMemory());
  final settings = AppThemeController(
    configuration: store,
    initialLanguage: 'zh-Hans',
  )..followPlayerPrefs(prefs.encode());
  addTearDown(() {
    settings.dispose();
    store.close();
  });
  final h = await PlayerHarness.open(
    tester,
    interaction,
    position: _s(at),
    appearance: settings,
    size: size,
  );
  return (h, settings);
}

extension on PlayerHarness {
  /// Seconds that [act] moved the target by.
  Future<int> moved(Future<void> Function() act) async {
    final from = tools.position;
    await act();
    await tester.pump(_ms * 20);
    return (tools.position - from).inSeconds;
  }

  bool get controls => page.controlsVisibility.value;

  Future<void> doubleTap(Offset at) async {
    await tapAt(at);
    await tester.pump(_ms * 80);
    await tapAt(at);
  }
}

void main() {
  for (final interaction in [AppInteraction.desktop, AppInteraction.mobile]) {
    testWidgets('buttons, keys and their labels jump as set '
        '(${interaction.name})', (tester) async {
      final (h, _) = await _open(tester, interaction, prefs: _uneven);
      final l = _l(tester);
      // Paused, the controls stay.
      await h.press(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      for (final (tip, seconds) in [(l.rewind(5), -5), (l.forward(30), 30)]) {
        final button = find.byTooltip(tip);
        expect(
          find.descendant(of: button, matching: find.text('${seconds.abs()}')),
          findsOneWidget,
        );
        expect(await h.moved(() => h.tap(button)), seconds);
        await tester.pumpAndSettle();
      }
      for (final (key, seconds) in [(_left, -5), (_right, 30)]) {
        expect(await h.moved(() => h.press(key)), seconds, reason: '$key');
        await tester.pump(_s(5));
      }
      // The message says what happened.
      await h.press(_right);
      await tester.pump(_ms * 20);
      expect(find.textContaining('30'), findsWidgets);
      expect(find.byType(PlayerOsd), findsOneWidget);
      await tester.pump(_s(5));
      // The key help names both, in the order of its keys.
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.slash);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await tester.pumpAndSettle();
      expect(
        find.widgetWithText(
          PlayerMenuRow,
          l.plShortcutJump('${formatTime(_s(5))} / ${formatTime(_s(30))}'),
        ),
        findsOneWidget,
      );
      expect(
        find.widgetWithText(
          PlayerMenuRow,
          l.plShortcutJump(formatTime(_s(60))),
        ),
        findsOneWidget,
      );
    });
  }

  testWidgets(
    'desktop: arrows preview the focused timeline by the same steps',
    (tester) async {
      final (h, _) = await _open(
        tester,
        AppInteraction.desktop,
        prefs: _uneven,
      );
      FocusManager.instance.rootScope.descendants
          .firstWhere((node) => node.debugLabel == 'player-timeline')
          .requestFocus();
      await tester.pump();
      await h.press(_right);
      await h.press(_left);
      await tester.pump();
      expect(h.page.previewTarget, _s(325));
      await h.press(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(h.backend.seeks, isEmpty);
    },
  );

  group('touch', () {
    testWidgets('a double tap follows the buttons, or its own length', (
      tester,
    ) async {
      final (h, settings) = await _open(
        tester,
        AppInteraction.mobile,
        prefs: _uneven,
      );
      final left = h.videoAt(.1, .3), right = h.videoAt(.9, .3);
      expect(await h.moved(() => h.doubleTap(left)), -5);
      await tester.pump(_s(2));
      expect(await h.moved(() => h.doubleTap(right)), 30);
      // The next tap of the running burst already takes the new length.
      await settings.setPlayerPrefs(
        settings.playerPrefs.copyWith(doubleTapJump: () => _s(15)),
      );
      await tester.pump();
      expect(await h.moved(() => h.tapAt(right)), 15);
      await tester.pump(_s(2));
      expect(await h.moved(() => h.doubleTap(left)), -15);
      await tester.pump(_s(2));
      expect(find.byTooltip(_l(tester).forward(30)), findsOneWidget);
    });

    testWidgets('without double taps the middle and single taps still work', (
      tester,
    ) async {
      final (h, _) = await _open(
        tester,
        AppInteraction.mobile,
        prefs: PlayerPrefs(doubleTapJump: Duration.zero),
      );
      for (final x in [.1, .9]) {
        expect(await h.moved(() => h.doubleTap(h.videoAt(x, .3))), 0);
        await tester.pump(_s(1));
      }
      expect(h.backend.seeks, isEmpty);
      final shown = h.controls;
      await h.tapAt(h.videoAt(.9, .3));
      await tester.pump(_ms * 400);
      expect(h.controls, !shown);
      await h.doubleTap(h.videoAt(.5, .25));
      await tester.pump(_ms * 400);
      expect(h.backend.value.status, PlaybackStatus.paused);
      // The buttons do what the gesture did.
      expect(
        await h.moved(() => h.tap(find.byTooltip(_l(tester).forward(10)))),
        10,
      );
    });

    testWidgets('turned off during a burst, the next tap is a single one', (
      tester,
    ) async {
      final (h, settings) = await _open(tester, AppInteraction.mobile);
      final right = h.videoAt(.9, .3);
      expect(await h.moved(() => h.doubleTap(right)), 10);
      await settings.setPlayerPrefs(
        settings.playerPrefs.copyWith(doubleTapJump: () => Duration.zero),
      );
      await tester.pump();
      final shown = h.controls;
      expect(await h.moved(() => h.tapAt(right)), 0);
      await tester.pump(_ms * 400);
      expect(h.controls, !shown);
      expect(h.backend.seeks, hasLength(1));
    });

    testWidgets('swipes can be turned off; the timeline still seeks', (
      tester,
    ) async {
      final (h, settings) = await _open(
        tester,
        AppInteraction.mobile,
        prefs: const PlayerPrefs(swipeGestures: false),
      );
      Future<void> swipe(Offset by) async {
        final finger = await h.pointerDown(h.videoAt(.3, .4));
        for (var i = 0; i < 5; i++) {
          await finger.moveBy(by / 5);
          await tester.pump(_ms * 16);
        }
        await finger.up();
        await tester.pump(_s(1));
      }

      final volume = h.backend.value.volume;
      await swipe(const Offset(200, 0));
      await swipe(const Offset(0, 120));
      expect(h.backend.seeks, isEmpty);
      expect(h.backend.value.volume, volume);
      expect(find.byType(PlayerOsd), findsNothing);
      if (!h.controls) {
        await h.tapAt(h.videoAt(.5, .25));
        await tester.pump(_ms * 400);
      }
      // An explicit precise preview still follows the finger.
      await h.tap(find.byKey(const Key('seek-precise')));
      await tester.pump(_s(1));
      final from = h.page.previewTarget!;
      await swipe(const Offset(200, 0));
      expect(h.page.previewTarget, greaterThan(from));
      await h.tap(find.byKey(const Key('seek-discard')));
      await tester.pumpAndSettle();
      await settings.setPlayerPrefs(const PlayerPrefs());
      await tester.pump();
      await swipe(const Offset(200, 0));
      expect(h.backend.seeks, hasLength(1));
    });

    testWidgets('a swipe that is under way ends as it began', (tester) async {
      final (h, settings) = await _open(tester, AppInteraction.mobile);
      final finger = await h.pointerDown(h.videoAt(.3, .4));
      for (var i = 0; i < 4; i++) {
        await finger.moveBy(const Offset(30, 0));
        await tester.pump(_ms * 16);
      }
      final before = h.page.previewTarget!;
      await settings.setPlayerPrefs(
        settings.playerPrefs.copyWith(swipeGestures: false),
      );
      await tester.pump();
      await finger.moveBy(const Offset(60, 0));
      await tester.pump();
      expect(h.page.previewTarget, greaterThan(before));
      await finger.up();
      await tester.pumpAndSettle();
      expect(h.backend.seeks, hasLength(1));
      expect(h.page.previewTarget, isNull);
    });

    testWidgets('turning swipes off undoes the volume they changed', (
      tester,
    ) async {
      final (h, settings) = await _open(tester, AppInteraction.mobile);
      final finger = await h.pointerDown(h.videoAt(.7, .3));
      for (var i = 0; i < 5; i++) {
        await finger.moveBy(const Offset(0, 30));
        await tester.pump(_ms * 16);
      }
      await finger.up();
      await tester.pumpAndSettle();
      expect(h.backend.value.volume, lessThan(100));
      await settings.setPlayerPrefs(
        settings.playerPrefs.copyWith(swipeGestures: false),
      );
      await tester.pumpAndSettle();
      expect(h.backend.value.volume, 100);
    });

    testWidgets('the hide time follows a change at once', (tester) async {
      final (h, settings) = await _open(tester, AppInteraction.mobile);
      await h.tapAt(h.videoAt(.5, .25));
      await tester.pump(_ms * 400);
      if (!h.controls) {
        await h.tapAt(h.videoAt(.5, .25));
        await tester.pump(_ms * 400);
      }
      expect(h.controls, isTrue);
      await settings.setPlayerPrefs(
        settings.playerPrefs.copyWith(mobileHideDelay: _s(10)),
      );
      await tester.pump();
      await tester.pump(_s(9));
      expect(h.controls, isTrue);
      await tester.pump(_s(2));
      expect(h.controls, isFalse);
    });
  });

  testWidgets('a boost that is under way ends with the release', (
    tester,
  ) async {
    final (h, settings) = await _open(tester, AppInteraction.mobile);
    final finger = await h.pointerDown(h.videoAt(.3, .4));
    await tester.pump(_ms * 600);
    expect(h.tools.state.boosting, isTrue);
    await settings.setPlayerPrefs(
      settings.playerPrefs.copyWith(holdToBoost: false),
    );
    await tester.pump(_ms * 100);
    expect(h.tools.state.boosting, isTrue);
    await finger.up();
    await tester.pumpAndSettle();
    expect(h.tools.state.boosting, isFalse);
    expect(h.tools.state.speed, 1);
    final again = await h.pointerDown(h.videoAt(.3, .4));
    await tester.pump(_ms * 600);
    expect(h.tools.state.boosting, isFalse);
    await again.up();
    await tester.pumpAndSettle();
  });

  testWidgets('desktop: the mode and the click follow the settings', (
    tester,
  ) async {
    final (h, settings) = await _open(tester, AppInteraction.desktop);
    final mouse = await h.mouse(h.videoAt(.4, .25));
    await tester.pump(_s(3));
    await settings.setPlayerPrefs(
      settings.playerPrefs.copyWith(
        windowControls: DesktopControlsMode.edge,
        clickToPause: false,
      ),
    );
    await tester.pump();
    await tester.pump(_s(3));
    await mouse.moveTo(h.videoAt(.3, .3));
    await tester.pump();
    expect(h.page.desktopLayers, isEmpty);
    await mouse.moveTo(h.videoAt(.5, .97));
    await tester.pump();
    expect(h.page.desktopLayers, {ChromeLayer.bottom});
    await mouse.moveTo(h.videoAt(.3, .3));
    await tester.pump(_s(3));
    await h.click(h.videoAt(.3, .3));
    await tester.pump(_ms * 400);
    expect(h.backend.value.status, PlaybackStatus.playing);
    expect(h.controls, isTrue);
    await settings.setPlayerPrefs(const PlayerPrefs());
    await tester.pump();
    await h.click(h.videoAt(.3, .3));
    await tester.pump(_ms * 400);
    expect(h.backend.value.status, PlaybackStatus.paused);
    await mouse.leave();
    await tester.pumpAndSettle();
  });

  group('TV', () {
    final prefs = _uneven.copyWith(tvFastJump: _s(60));

    Future<(PlayerHarness, AppThemeController)> viewing(
      WidgetTester tester,
    ) async {
      final result = await _open(tester, AppInteraction.tv, prefs: prefs);
      await tester.pump(_s(3));
      await tester.pump();
      expect(result.$1.page.tvInputMode, TvInputMode.viewing);
      return result;
    }

    testWidgets('left, right, their holds and the media keys', (tester) async {
      final (h, _) = await viewing(tester);
      expect(await h.moved(() => h.press(_right)), 30);
      expect(await h.moved(() => h.press(_left)), -5);
      expect(
        await h.moved(() => h.press(LogicalKeyboardKey.mediaFastForward)),
        60,
      );
      expect(await h.moved(() => h.press(LogicalKeyboardKey.mediaRewind)), -60);
      await tester.pump(_s(5));
      expect(
        await h.moved(() async {
          await h.keyDown(_left);
          await tester.pump(_ms * 510);
          await h.keyUp(_left);
        }),
        -65,
      );
    });

    testWidgets('a hold keeps its steps when the settings change', (
      tester,
    ) async {
      final (h, settings) = await viewing(tester);
      await h.keyDown(_right);
      await tester.pump(_ms * 100);
      await settings.setPlayerPrefs(const PlayerPrefs());
      await tester.pump(_ms * 410);
      await h.keyUp(_right);
      await tester.pump(_s(1));
      expect(h.tools.position, _s(390));
      expect(h.backend.seeks, hasLength(2));
      expect(await h.moved(() => h.press(_right)), 10);
    });

    testWidgets('the buttons and the timeline', (tester) async {
      final (h, _) = await viewing(tester);
      await h.press(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      final l = _l(tester);
      for (final (id, tip, seconds) in [
        ('rewind', l.rewind(5), -5),
        ('forward', l.forward(30), 30),
      ]) {
        final button = find.byKey(ValueKey('tv-player-$id'));
        expect(
          find.descendant(of: button, matching: find.byTooltip(tip)),
          findsOneWidget,
        );
        await h.focusTv(id);
        expect(
          await h.moved(() => h.press(LogicalKeyboardKey.select)),
          seconds,
        );
        await tester.pump(_s(1));
      }
      final from = h.tools.position;
      await h.focusTv('seek');
      await h.press(_right);
      await h.press(_left);
      await tester.pump();
      expect(h.page.previewTarget, from + _s(25));
      await h.press(LogicalKeyboardKey.goBack);
      await tester.pump();
    });
  });
}
