import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openplayx/capabilities/playback/models/playback_intent.dart';
import 'package:openplayx/core/capabilities/media_chapter.dart';
import 'package:openplayx/presentation/player/state/tv_input_mode.dart';
import 'package:openplayx/presentation/player/widgets/player_widgets.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_action.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';

import '../../support/player_harness.dart';

const _chapters = [
  MediaChapter(Duration.zero, 'Opening'),
  MediaChapter(Duration(minutes: 2), 'The road'),
  MediaChapter(Duration(minutes: 5)),
];
const _n = LogicalKeyboardKey.keyN;
const _p = LogicalKeyboardKey.keyP;

final _button = find.byKey(const Key('player-chapters'));
final _ticks = find.byKey(const Key('seek-chapters'));

Future<void> _end(PlayerHarness h) async {
  await h.tester.pumpWidget(const SizedBox());
  await h.tester.pumpAndSettle();
}

Future<void> _shift(PlayerHarness h, LogicalKeyboardKey key) async {
  await h.keyDown(LogicalKeyboardKey.shiftLeft);
  await h.press(key);
  await h.keyUp(LogicalKeyboardKey.shiftLeft);
  await h.tester.pump();
  await h.tester.pump();
}

int _jumps(PlayerHarness h) =>
    h.log.intents(PlaybackIntentKind.chapterJump).length;

/// No key, button or gesture of a time jump did anything else.
void _expectOnlySeeks(PlayerHarness h) {
  for (final kind in [
    PlaybackIntentKind.chapterJump,
    PlaybackIntentKind.previousEpisode,
    PlaybackIntentKind.nextEpisode,
    PlaybackIntentKind.selectEpisode,
  ]) {
    expect(h.log.intents(kind), isEmpty, reason: kind.name);
  }
  expect(h.backend.session, 1);
}

void main() {
  testWidgets('nothing of chapters is shown without them', (tester) async {
    for (final (chapters, duration) in [
      (const <MediaChapter>[], const Duration(minutes: 10)),
      ([_chapters.first], const Duration(minutes: 10)),
      (_chapters, Duration.zero),
    ]) {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        chapters: chapters,
        duration: duration,
      );
      expect(_button, findsNothing);
      expect(_ticks, findsNothing);
      await _shift(h, _n);
      await _shift(h, _p);
      expect(h.backend.seeks, isEmpty);
      expect(_jumps(h), 0);
      await _end(h);
    }
  });

  testWidgets('they appear once the duration is known', (tester) async {
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.desktop,
      chapters: _chapters,
      duration: Duration.zero,
    );
    expect(_ticks, findsNothing);
    h.backend.report(duration: const Duration(minutes: 10), canSeek: true);
    await tester.pump();
    await tester.pump();
    expect(_ticks, findsOneWidget);
    expect(_button, findsOneWidget);
    // They belong to their media.
    h.chapters = const [];
    await h.openNext();
    expect(_ticks, findsNothing);
    expect(_button, findsNothing);
    await _end(h);
  });

  testWidgets('desktop: the list shows the current one and jumps', (
    tester,
  ) async {
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.desktop,
      chapters: _chapters,
      position: const Duration(minutes: 3),
    );
    await h.tap(_button);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('panel-chapters')), findsOneWidget);
    expect(
      [
        for (final ms in [0, 120000, 300000])
          tester.widget<PlayerMenuRow>(find.byKey(Key('chapter-$ms'))).selected,
      ],
      [false, true, false],
    );
    expect(find.text('The road'), findsOneWidget);
    expect(find.text(h.page.l.plChapterNumber(3)), findsOneWidget);
    await h.tap(find.byKey(const Key('chapter-300000')));
    await tester.pumpAndSettle();
    expect(h.backend.seeks, [const Duration(minutes: 5)]);
    expect(_jumps(h), 1);
    expect(h.log.intents(PlaybackIntentKind.seek), hasLength(1));
    expect(h.backend.session, 1);
    expect(find.byKey(const Key('panel-chapters')), findsNothing);
    await _end(h);
  });

  testWidgets('keys go to the previous and next one and stop at the ends', (
    tester,
  ) async {
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.desktop,
      chapters: _chapters,
      position: const Duration(seconds: 125),
    );
    await _shift(h, _p);
    expect(h.backend.seeks.last, const Duration(minutes: 2));
    await _shift(h, _p);
    expect(h.backend.seeks.last, Duration.zero);
    await _shift(h, _p);
    expect(h.backend.seeks, hasLength(2));
    await _shift(h, _n);
    await _shift(h, _n);
    expect(h.backend.seeks.last, const Duration(minutes: 5));
    await _shift(h, _n);
    expect(h.backend.seeks, hasLength(4));
    expect(_jumps(h), 4);
    // Held keys jump once.
    await h.keyDown(LogicalKeyboardKey.shiftLeft);
    await h.keyDown(_p);
    await h.keyRepeat(_p);
    await h.keyRepeat(_p);
    await h.keyUp(_p);
    await h.keyUp(LogicalKeyboardKey.shiftLeft);
    await tester.pump();
    expect(_jumps(h), 5);
    await _end(h);
  });

  testWidgets('jumps by time never become one', (tester) async {
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.desktop,
      chapters: _chapters,
      position: const Duration(minutes: 2),
    );
    for (final key in [
      LogicalKeyboardKey.arrowRight,
      LogicalKeyboardKey.arrowLeft,
      LogicalKeyboardKey.arrowRight,
    ]) {
      await h.press(key);
      await tester.pump();
    }
    await h.tap(find.byTooltip(h.page.l.forward(10)));
    await tester.pump();
    await h.scroll(tester.getCenter(h.seekBar), const Offset(0, 120));
    await tester.pump(const Duration(milliseconds: 500));
    expect(h.backend.seeks, isNotEmpty);
    _expectOnlySeeks(h);
    await _end(h);
  });

  testWidgets('phone: double taps stay jumps, the menu has the list', (
    tester,
  ) async {
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.mobile,
      chapters: _chapters,
      position: const Duration(minutes: 3),
    );
    for (var i = 0; i < 2; i++) {
      await h.tapAt(h.videoAt(.95, .5));
      await tester.pump(const Duration(milliseconds: 80));
    }
    await tester.pump(const Duration(seconds: 1));
    expect(h.backend.seeks, hasLength(1));
    _expectOnlySeeks(h);
    if (find.byKey(const Key('seek-chapters')).evaluate().isEmpty) {
      await h.tapAt(h.videoAt(.5, .2));
      await tester.pumpAndSettle();
    }
    expect(_ticks, findsOneWidget);
    await h.tap(find.byTooltip(h.page.l.morePlaybackSettings));
    await tester.pumpAndSettle();
    final row = find.byKey(const Key('playback-menu-chapters'));
    await tester.ensureVisible(row);
    expect(tester.widget<PlayerMenuRow>(row).value, 'The road');
    await h.tap(row);
    await tester.pumpAndSettle();
    await h.tap(find.byKey(const Key('chapter-0')));
    await tester.pumpAndSettle();
    expect(h.backend.seeks.last, Duration.zero);
    expect(_jumps(h), 1);
    await _end(h);
  });

  testWidgets('the timeline names the chapter under the mouse', (tester) async {
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.desktop,
      chapters: _chapters,
    );
    final bar = tester.getRect(h.seekBar);
    final mouse = await h.mouse(bar.centerLeft);
    await mouse.moveTo(bar.centerLeft + Offset(bar.width * .3, 0));
    await tester.pump();
    final name = find.byKey(const Key('seek-hover-chapter'));
    expect(tester.widget<Text>(name).data, 'The road');
    await mouse.moveTo(bar.centerLeft + Offset(bar.width * .1, 0));
    await tester.pump();
    expect(tester.widget<Text>(name).data, 'Opening');
    await _end(h);
  });

  testWidgets('a precise preview keeps the ticks of its range', (tester) async {
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.desktop,
      chapters: _chapters,
      position: const Duration(minutes: 5, seconds: 5),
      duration: const Duration(hours: 2),
    );
    List<double> ticks() => tester
        .widgetList<PlayerSeekBar>(find.byType(PlayerSeekBar))
        .single
        .marks
        .chapters;
    expect(ticks(), hasLength(2));
    expect(ticks().first, closeTo(2 / 120, .001));
    await h.press(LogicalKeyboardKey.keyD);
    await tester.pump();
    expect(ticks(), hasLength(1));
    expect(ticks().single, inExclusiveRange(.2, .6));
    await _end(h);
  });

  testWidgets('TV: the list opens at the current one', (tester) async {
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.tv,
      chapters: _chapters,
      position: const Duration(minutes: 3),
    );
    expect(_ticks, findsOneWidget);
    Future<void> press(LogicalKeyboardKey key) async {
      await h.press(key);
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
    }

    Key? row() => FocusManager.instance.primaryFocus!.context
        ?.findAncestorWidgetOfExactType<PlayerMenuRow>()
        ?.key;
    await h.focusTv('more');
    await press(LogicalKeyboardKey.select);
    final menu = find.byKey(const Key('playback-menu-chapters'));
    tester
        .widget<TvAction>(
          find.descendant(of: menu, matching: find.byType(TvAction)),
        )
        .onPressed!();
    await tester.pump();
    await tester.pump();
    expect(h.page.tvInputMode, TvInputMode.panel);
    expect(row(), const Key('chapter-120000'));
    await press(LogicalKeyboardKey.arrowDown);
    expect(row(), const Key('chapter-300000'));
    await press(LogicalKeyboardKey.goBack);
    expect(row(), const Key('playback-menu-chapters'));
    await press(LogicalKeyboardKey.select);
    await press(LogicalKeyboardKey.arrowDown);
    await press(LogicalKeyboardKey.select);
    expect(h.backend.seeks, [const Duration(minutes: 5)]);
    expect(_jumps(h), 1);
    expect(h.page.tvInputMode, TvInputMode.navigation);
    await _end(h);
  });

  testWidgets('fits narrow screens, large text and right to left', (
    tester,
  ) async {
    for (final (interaction, size) in [
      (AppInteraction.mobile, const Size(320, 640)),
      (AppInteraction.desktop, const Size(520, 400)),
      (AppInteraction.tv, const Size(960, 540)),
    ]) {
      final h = await PlayerHarness.open(
        tester,
        interaction,
        size: size,
        chapters: [
          for (var i = 0; i < 40; i++)
            MediaChapter(
              Duration(seconds: 10 * i),
              'A very long name of a chapter that never fits, part $i',
            ),
        ],
        position: const Duration(minutes: 3),
        wrap: (page) => Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(1.5)),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: page,
            ),
          ),
        ),
      );
      expect(tester.takeException(), isNull, reason: interaction.name);
      if (interaction == AppInteraction.desktop) {
        await h.click(h.videoAt(.2, .2), button: kSecondaryButton);
        await tester.pumpAndSettle();
        await h.press(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();
      }
      expect(tester.takeException(), isNull, reason: interaction.name);
      await _end(h);
    }
  });
}
