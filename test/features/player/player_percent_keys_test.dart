import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/models/playback_intent.dart';
import 'package:openplayx/presentation/player/state/player_action.dart';
import 'package:openplayx/presentation/player/state/player_prefs.dart';
import 'package:openplayx/presentation/player/widgets/player_widgets.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';

const _enter = LogicalKeyboardKey.enter;
const _escape = LogicalKeyboardKey.escape;
const _shift = LogicalKeyboardKey.shiftLeft;
const _five = LogicalKeyboardKey.digit5;

final _row = [
  LogicalKeyboardKey.digit0,
  LogicalKeyboardKey.digit1,
  LogicalKeyboardKey.digit2,
  LogicalKeyboardKey.digit3,
  LogicalKeyboardKey.digit4,
  LogicalKeyboardKey.digit5,
  LogicalKeyboardKey.digit6,
  LogicalKeyboardKey.digit7,
  LogicalKeyboardKey.digit8,
  LogicalKeyboardKey.digit9,
];
final _pad = [
  LogicalKeyboardKey.numpad0,
  LogicalKeyboardKey.numpad1,
  LogicalKeyboardKey.numpad2,
  LogicalKeyboardKey.numpad3,
  LogicalKeyboardKey.numpad4,
  LogicalKeyboardKey.numpad5,
  LogicalKeyboardKey.numpad6,
  LogicalKeyboardKey.numpad7,
  LogicalKeyboardKey.numpad8,
  LogicalKeyboardKey.numpad9,
];

const _on = PlayerPrefs(digitSeek: true);

Duration _s(int seconds) => Duration(seconds: seconds);

Future<PlayerHarness> _open(
  WidgetTester tester, {
  AppInteraction interaction = AppInteraction.desktop,
  Duration duration = const Duration(minutes: 10),
  PlayerPrefs prefs = _on,
}) => PlayerHarness.open(
  tester,
  interaction,
  position: duration == Duration.zero ? Duration.zero : _s(90),
  duration: duration,
  prefs: prefs,
);

Future<void> _press(PlayerHarness h, LogicalKeyboardKey key) async {
  await h.press(key);
  await h.tester.pump();
  await h.tester.pump();
}

/// Time for the message and the timers to go.
Future<void> _end(PlayerHarness h) async {
  await h.tester.pumpWidget(const SizedBox());
  await h.tester.pumpAndSettle();
}

Future<void> _chord(
  PlayerHarness h,
  LogicalKeyboardKey modifier,
  LogicalKeyboardKey key,
) async {
  await h.keyDown(modifier);
  await _press(h, key);
  await h.keyUp(modifier);
  await h.tester.pump();
}

void _focusTimeline() => FocusManager.instance.rootScope.descendants
    .firstWhere((node) => node.debugLabel == 'player-timeline')
    .requestFocus();

void main() {
  testWidgets('without the setting they are no keys of the player', (
    tester,
  ) async {
    final h = await _open(tester, prefs: const PlayerPrefs());
    Future<void> nothing() async {
      final target = h.page.previewTarget;
      for (final key in [..._row, ..._pad]) {
        // Not handled: whoever else wants them gets them.
        expect(await tester.sendKeyEvent(key), isFalse, reason: '$key');
        await tester.pump();
        expect(h.page.previewTarget, target, reason: '$key');
      }
      expect(h.backend.seeks, isEmpty);
      expect(find.byKey(const Key('player-osd')), findsNothing);
    }

    await nothing();
    expect(h.page.previewTarget, isNull);
    _focusTimeline();
    await tester.pump();
    await nothing();
    expect(h.page.previewTarget, isNull);
    await _press(h, _escape);
    await _end(h);

    final precise = await _open(tester, prefs: const PlayerPrefs());
    await _press(precise, LogicalKeyboardKey.space);
    await _press(precise, LogicalKeyboardKey.keyD);
    final target = precise.page.previewTarget;
    expect(target, isNotNull);
    await _press(precise, _five);
    await _press(precise, LogicalKeyboardKey.numpad7);
    expect(precise.page.previewTarget, target);
    expect(precise.backend.seeks, isEmpty);
    await _end(precise);
  });

  testWidgets('the setting works at once, also in the open help', (
    tester,
  ) async {
    final h = await _open(tester, prefs: const PlayerPrefs());
    final row = find.text(h.page.l.plShortcutPercent);
    await _press(h, _five);
    expect(h.backend.seeks, isEmpty);
    await _chord(h, _shift, LogicalKeyboardKey.slash);
    await tester.pumpAndSettle();
    expect(find.byType(PlayerMenuRow), findsWidgets);
    expect(row, findsNothing);
    await h.setPrefs(_on);
    await tester.pump();
    expect(row, findsOneWidget);
    await _press(h, _escape);
    await tester.pumpAndSettle();
    await _press(h, _five);
    expect(h.backend.seeks, [_s(300)]);
    await h.setPrefs(const PlayerPrefs());
    await tester.pump();
    await _press(h, LogicalKeyboardKey.digit7);
    expect(h.backend.seeks, hasLength(1));
    await _end(h);
  });

  testWidgets('digits go to 0% to 90%, once each and with the message of '
      'every jump', (tester) async {
    final h = await _open(tester);
    for (final keys in [_row, _pad]) {
      for (final (i, key) in keys.indexed) {
        h.backend.seeks.clear();
        await h.keyDown(key);
        await h.keyRepeat(key);
        await h.keyRepeat(key);
        await h.keyUp(key);
        await tester.pump();
        expect(h.backend.seeks, [_s(60 * i)], reason: '$key');
        expect(find.byKey(const Key('player-osd')), findsOneWidget);
        await tester.pump(_s(3));
      }
    }
    expect(h.log.intents(PlaybackIntentKind.seek), hasLength(20));
    expect(h.log.intents(PlaybackIntentKind.chapterJump), isEmpty);
    // Paused media stays paused.
    await _press(h, LogicalKeyboardKey.space);
    await _press(h, _five);
    expect(h.backend.seeks.last, _s(300));
    expect(h.backend.value.status, PlaybackStatus.paused);
    await _end(h);
  });

  testWidgets('they do nothing in media that cannot seek or has no length', (
    tester,
  ) async {
    final h = await _open(tester);
    h.backend.report(canSeek: false);
    await tester.pump();
    await _press(h, _five);
    h.backend.report(canSeek: true, duration: Duration.zero);
    await tester.pump();
    await _press(h, _five);
    expect(h.backend.seeks, isEmpty);
    expect(h.page.previewTarget, isNull);
    expect(find.byKey(const Key('player-osd')), findsNothing);
    await _end(h);
  });

  testWidgets('modifiers, panels, menus and text keep them away', (
    tester,
  ) async {
    final h = await _open(tester);
    for (final modifier in [
      LogicalKeyboardKey.controlLeft,
      LogicalKeyboardKey.metaLeft,
      LogicalKeyboardKey.altLeft,
      _shift,
    ]) {
      await _chord(h, modifier, _five);
      expect(h.backend.seeks, isEmpty, reason: '$modifier');
    }
    await h.tap(find.byTooltip(h.page.l.subtitleTrack));
    await tester.pumpAndSettle();
    await _press(h, _five);
    await _press(h, _escape);
    await tester.pumpAndSettle();
    await h.click(h.videoAt(.2, .3), button: kSecondaryButton);
    await tester.pumpAndSettle();
    await _press(h, _five);
    await _press(h, _escape);
    await tester.pumpAndSettle();
    await _chord(h, LogicalKeyboardKey.metaLeft, LogicalKeyboardKey.keyT);
    await tester.pumpAndSettle();
    expect(find.byType(EditableText), findsOneWidget);
    await _press(h, _five);
    await _press(h, _escape);
    await tester.pumpAndSettle();
    expect(h.backend.seeks, isEmpty);
    await _press(h, _five);
    expect(h.backend.seeks, [_s(300)]);
    await _end(h);
  });

  testWidgets('in a precise preview they move it, like Home and End', (
    tester,
  ) async {
    final h = await _open(tester);
    await _press(h, LogicalKeyboardKey.space);
    await _press(h, LogicalKeyboardKey.keyD);
    expect(h.page.previewTarget, isNotNull);
    await _press(h, _five);
    await _press(h, LogicalKeyboardKey.numpad7);
    expect(h.page.previewTarget, _s(420));
    expect(h.backend.seeks, isEmpty);
    await _press(h, LogicalKeyboardKey.arrowRight);
    expect(h.page.previewTarget, _s(421));
    await tester.pump(const Duration(milliseconds: 500));
    await _press(h, _enter);
    expect(h.backend.seeks, [_s(421)]);
    // Discarded, nothing happened.
    await tester.pump(const Duration(milliseconds: 500));
    await _press(h, LogicalKeyboardKey.keyD);
    await _press(h, _five);
    await _press(h, _escape);
    expect(h.page.previewTarget, isNull);
    expect(h.backend.seeks, hasLength(1));
    await _end(h);
  });

  testWidgets('on the focused timeline they preview, Enter submits', (
    tester,
  ) async {
    final h = await _open(tester);
    _focusTimeline();
    await tester.pump();
    await _press(h, _five);
    expect(h.page.previewTarget, _s(300));
    expect(h.backend.seeks, isEmpty);
    await _press(h, _enter);
    expect(h.backend.seeks, [_s(300)]);
    await _end(h);
  });

  testWidgets('a phone with a keyboard and a television have none', (
    tester,
  ) async {
    for (final interaction in [AppInteraction.mobile, AppInteraction.tv]) {
      final h = await _open(tester, interaction: interaction);
      await _press(h, _five);
      await _press(h, LogicalKeyboardKey.numpad5);
      expect(h.backend.seeks, isEmpty);
      if (interaction == AppInteraction.mobile) {
        await _chord(h, _shift, LogicalKeyboardKey.slash);
        await tester.pumpAndSettle();
        expect(find.byType(PlayerMenuRow), findsWidgets);
        expect(find.text(h.page.l.plShortcutPercent), findsNothing);
      }
      await _end(h);
    }
  });

  testWidgets('the help has them in one row, and no frame steps', (
    tester,
  ) async {
    final h = await _open(tester);
    await _chord(h, _shift, LogicalKeyboardKey.slash);
    await tester.pumpAndSettle();
    final row = tester.widget<PlayerMenuRow>(
      find.widgetWithText(PlayerMenuRow, h.page.l.plShortcutPercent),
    );
    expect(row.value, '0 – 9');
    // No engine offers a frame step through the shared backend.
    expect(
      PlayerAction.values.where((a) => a.name.toLowerCase().contains('frame')),
      isEmpty,
    );
    for (final key in [LogicalKeyboardKey.comma, LogicalKeyboardKey.period]) {
      expect(
        tester
            .widgetList<PlayerMenuRow>(find.byType(PlayerMenuRow))
            .where((row) => row.value == key.keyLabel),
        isEmpty,
      );
    }
    await _end(h);
  });
}
