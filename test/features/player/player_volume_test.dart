import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/state/desktop_chrome.dart';
import 'package:openplayx/presentation/player/state/player_prefs.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../support/player_harness.dart';

const _edge = PlayerPrefs(
  windowControls: DesktopControlsMode.edge,
  fullscreenControls: DesktopControlsMode.edge,
);
const _tab = LogicalKeyboardKey.tab;
const _escape = LogicalKeyboardKey.escape;
const _up = LogicalKeyboardKey.arrowUp;
const _down = LogicalKeyboardKey.arrowDown;

final _popup = find.byKey(const Key('volume-popup'));
final _slider = find.byKey(const Key('playback-volume'));

AppLocalizations _l(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(PlayerPage)));

Finder _button(WidgetTester tester) => find.byTooltip(_l(tester).playerVolume);

String? get _focused {
  final node = FocusManager.instance.primaryFocus;
  return node?.debugLabel == 'player-keyboard'
      ? node?.debugLabel
      : node?.context?.findAncestorWidgetOfExactType<Tooltip>()?.message;
}

Future<PlayerHarness> _open(
  WidgetTester tester, {
  PlayerPrefs prefs = const PlayerPrefs(),
  Size? size,
  Widget Function(Widget)? wrap,
}) => PlayerHarness.open(
  tester,
  AppInteraction.desktop,
  position: const Duration(minutes: 2),
  prefs: prefs,
  size: size,
  wrap: wrap,
);

/// Tab until the volume button has the focus.
Future<void> _tabToVolume(PlayerHarness h) async {
  for (var i = 0; i < 20 && _focused != _l(h.tester).playerVolume; i++) {
    await h.press(_tab);
    await h.tester.pump();
  }
  expect(_focused, _l(h.tester).playerVolume);
  await h.tester.pumpAndSettle();
}

Future<void> _settle(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 1));
  await tester.pumpAndSettle();
}

/// Centres of every control of the bar, by its tooltip.
Map<String, Offset> _centers(WidgetTester tester) => {
  for (final element
      in find
          .descendant(
            of: find.byKey(const Key('player-control-bar')),
            matching: find.byType(Tooltip),
          )
          .evaluate())
    (element.widget as Tooltip).message!: tester.getCenter(
      find.byWidget(element.widget),
    ),
};

void main() {
  for (final prefs in [const PlayerPrefs(), _edge]) {
    final mode = prefs.windowControls.name;
    for (final size in const [
      Size(1280, 720),
      Size(640, 320),
      Size(480, 400),
      Size(320, 568),
    ]) {
      testWidgets('hovering moves no neighbour '
          '($mode, ${size.width.round()}×${size.height.round()})', (
        tester,
      ) async {
        final h = await _open(tester, prefs: prefs, size: size);
        final before = _centers(tester);
        expect(before.length, greaterThan(4));
        final mouse = await h.mouse(tester.getCenter(_button(tester)));
        await mouse.moveTo(
          tester.getCenter(_button(tester)) + const Offset(1, 0),
        );
        await tester.pumpAndSettle();
        expect(_slider, findsOneWidget);
        void expectStill() {
          final after = _centers(tester);
          expect(after.keys, before.keys);
          for (final MapEntry(:key, :value) in before.entries) {
            expect((after[key]! - value).distance, lessThan(1), reason: key);
          }
        }

        expectStill();
        final popup = tester.getRect(_popup);
        final button = tester.getRect(_button(tester));
        expect(popup.left, greaterThanOrEqualTo(0));
        expect(popup.top, greaterThanOrEqualTo(0));
        expect(popup.right, lessThanOrEqualTo(size.width));
        // It touches the button and covers none.
        expect(popup.bottom, closeTo(button.top, 1));
        for (final center in before.values) {
          expect(popup.contains(center), isFalse);
        }
        await mouse.moveTo(h.videoAt(.1, .3));
        await _settle(tester);
        expect(_popup, findsNothing);
        expectStill();
      });
    }

    testWidgets('the mouse reaches the slider and rests there ($mode)', (
      tester,
    ) async {
      final h = await _open(tester, prefs: prefs);
      final start = tester.getCenter(_button(tester));
      final mouse = await h.mouse(start);
      await mouse.moveTo(start + const Offset(1, 0));
      await tester.pumpAndSettle();
      final end = tester.getCenter(_slider);
      // Straight there, which leaves both for a moment.
      for (var i = 1; i <= 8; i++) {
        await mouse.moveTo(Offset.lerp(start, end, i / 8)!);
        await tester.pump(const Duration(milliseconds: 20));
        expect(_slider, findsOneWidget, reason: 'step $i');
      }
      await tester.pump(const Duration(seconds: 6));
      await tester.pumpAndSettle();
      expect(_slider.hitTestable(), findsOneWidget);
      expect(h.page.desktopLayers, contains(ChromeLayer.bottom));
      await mouse.down(end);
      await mouse.moveTo(end + const Offset(10, 0));
      await mouse.moveTo(end + const Offset(20, 0));
      await mouse.up();
      await tester.pump();
      expect(h.backend.value.volume, inExclusiveRange(50, 100));
      expect(h.backend.seeks, isEmpty);
      expect(_focused, 'player-keyboard');
      await mouse.moveTo(h.videoAt(.2, .4));
      await tester.pump(const Duration(seconds: 6));
      await tester.pumpAndSettle();
      expect(_popup, findsNothing);
      expect(h.page.desktopLayers, isEmpty);
    });

    testWidgets('the keyboard opens it, sets the volume and leaves ($mode)', (
      tester,
    ) async {
      final h = await _open(tester, prefs: prefs);
      final l = _l(tester);
      final before = _centers(tester);
      await _tabToVolume(h);
      expect(_popup, findsOneWidget);
      expect(_centers(tester), before);
      await h.press(_down);
      await h.press(_down);
      await h.press(_up);
      await tester.pump();
      expect(h.backend.value.volume, 95);
      expect(
        find.descendant(of: _popup, matching: find.text('95%')),
        findsOneWidget,
      );
      // It stays as long as the focus does.
      await tester.pump(const Duration(seconds: 6));
      expect(_popup, findsOneWidget);
      await h.press(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(h.backend.value.volume, 0);
      await h.press(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(h.backend.value.volume, 95);

      await h.press(_tab);
      await tester.pumpAndSettle();
      expect(_focused, l.audioTrack);
      expect(_popup, findsNothing);
      await h.keyDown(LogicalKeyboardKey.shiftLeft);
      await h.press(_tab);
      await h.keyUp(LogicalKeyboardKey.shiftLeft);
      await tester.pumpAndSettle();
      expect(_focused, l.playerVolume);

      // Escape closes this layer only, and Tab knows the way back.
      await h.press(_escape);
      await tester.pumpAndSettle();
      expect(_popup, findsNothing);
      expect(_focused, 'player-keyboard');
      expect(h.exits, 0);
      await h.press(_tab);
      await tester.pumpAndSettle();
      expect(_focused, l.playerVolume);
      await h.press(_escape);
      await h.press(_escape);
      await tester.pumpAndSettle();
      expect(h.exits, 1);
    });
  }

  testWidgets('shows the volume that others set, also at its ends', (
    tester,
  ) async {
    final h = await _open(tester);
    final button = tester.getCenter(_button(tester));
    final mouse = await h.mouse(button);
    await mouse.moveTo(button + const Offset(1, 0));
    await tester.pumpAndSettle();
    double shown() => tester.widget<ShadSlider>(_slider).controller!.value;
    expect(shown(), 100);
    await h.press(_down);
    await tester.pumpAndSettle();
    expect(shown(), 95);
    await h.backend.setVolume(0);
    await tester.pumpAndSettle();
    expect(shown(), 0);
    expect(find.text('0%'), findsWidgets);
    await h.press(_down);
    await tester.pump();
    expect(h.backend.value.volume, 0);
    await _settle(tester);
  });

  testWidgets('a player without volume says so and keeps the real one', (
    tester,
  ) async {
    final h = await _open(tester);
    h.backend.volumeError = UnsupportedError('volume');
    final button = tester.getCenter(_button(tester));
    final mouse = await h.mouse(button);
    await mouse.moveTo(button + const Offset(1, 0));
    await tester.pumpAndSettle();
    await h.click(tester.getRect(_slider).centerLeft + const Offset(20, 0));
    await tester.pumpAndSettle();
    expect(find.text(_l(tester).adjustFailed), findsOneWidget);
    expect(
      find.descendant(of: _popup, matching: find.text('100%')),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('follows its button while the window changes, and gives way '
      'to panels', (tester) async {
    final h = await _open(tester);
    await _tabToVolume(h);
    for (final size in const [Size(700, 400), Size(320, 568), Size(900, 500)]) {
      tester.view.physicalSize = size;
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final popup = tester.getRect(_popup);
      expect(popup.bottom, closeTo(tester.getRect(_button(tester)).top, 1));
      expect(popup.right, lessThanOrEqualTo(size.width));
      expect(_focused, _l(tester).playerVolume);
    }
    await h.click(tester.getCenter(find.byTooltip(_l(tester).playbackSpeed)));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('panel-speed')), findsOneWidget);
    expect(_popup, findsNothing);
    await h.press(_escape);
    await tester.pumpAndSettle();
    expect(_popup, findsNothing);
  });

  testWidgets('hiding the controls takes it along', (tester) async {
    final h = await _open(tester);
    await _tabToVolume(h);
    await h.press(LogicalKeyboardKey.keyI);
    await tester.pumpAndSettle();
    expect(h.page.desktopLayers, isEmpty);
    expect(_popup, findsNothing);
    expect(_focused, 'player-keyboard');
  });

  testWidgets('right to left and large text', (tester) async {
    for (final width in [1280.0, 480.0, 320.0]) {
      final h = await _open(
        tester,
        size: Size(width, 568),
        wrap: (page) => Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(2)),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: page,
            ),
          ),
        ),
      );
      await _tabToVolume(h);
      expect(tester.takeException(), isNull, reason: '$width');
      final popup = tester.getRect(_popup);
      expect(popup.left, greaterThanOrEqualTo(0), reason: '$width');
      expect(popup.right, lessThanOrEqualTo(width), reason: '$width');
      // Louder is always to the right, as its key and the wheel are.
      final rect = tester.getRect(_slider);
      await h.click(rect.centerLeft + const Offset(10, 0));
      await tester.pump();
      expect(h.backend.value.volume, lessThan(20));
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
    }
  });
}
