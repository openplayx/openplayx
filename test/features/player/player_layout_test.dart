import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/media_chapter.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/state/player_prefs.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';

import '../../support/player_harness.dart';
import '../../support/series_library.dart';

AppLocalizations _l(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(PlayerPage)));

/// An episode in the middle of a season, with chapters: every control there is.
Future<PlayerHarness> _open(
  WidgetTester tester,
  AppInteraction interaction,
  Size size, {
  double text = 1,
  bool rtl = false,
  EdgeInsets padding = EdgeInsets.zero,
  PlayerPrefs prefs = const PlayerPrefs(),
}) async {
  final library = SeriesLibrary.season(3);
  addTearDown(library.service.close);
  tester.view.padding = FakeViewPadding(
    left: padding.left,
    top: padding.top,
    right: padding.right,
    bottom: padding.bottom,
  );
  final h = await PlayerHarness.open(
    tester,
    interaction,
    size: size,
    prefs: prefs,
    position: const Duration(minutes: 2),
    duration: const Duration(hours: 2),
    library: library.service,
    selectMedia: (ref, name, {entry, startFromBeginning = false, wanted}) =>
        Future.value(),
    wrap: (page) => Builder(
      builder: (context) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(text)),
        child: Directionality(
          textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
          child: page,
        ),
      ),
    ),
  );
  await h.page.playSelection(
    SourceSelection(
      's1e2.mkv',
      PlayableStream(
        Uri.https('media.example.test', '/e2'),
        chapters: [
          for (var i = 0; i < 4; i++)
            MediaChapter(Duration(minutes: 20 * i), 'Chapter $i'),
        ],
      ),
      ref: SeriesLibrary.ref(2),
    ),
  );
  for (var i = 0; i < 5; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pump(const Duration(milliseconds: 50));
  }
  await h.press(LogicalKeyboardKey.keyI);
  await h.press(LogicalKeyboardKey.keyI);
  await tester.pumpAndSettle();
  return h;
}

Future<void> _end(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 1));
}

/// The controls nobody may lose, whatever the window.
Map<String, Finder> _main(PlayerHarness h, AppInteraction interaction) {
  final l = _l(h.tester);
  if (interaction == AppInteraction.tv) {
    return {
      for (final id in const [
        'back',
        'previous',
        'rewind',
        'play',
        'forward',
        'next',
        'audio',
        'subtitles',
        'speed',
        'more',
        'seek',
      ])
        id: find.byKey(ValueKey('tv-player-$id')),
    };
  }
  final desktop = interaction == AppInteraction.desktop;
  return {
    'back': find.byTooltip(l.back),
    'previous': find.byKey(const ValueKey('episode-previous')),
    'rewind': find.byTooltip(l.rewind(10)),
    'play': find.byKey(const ValueKey('player-play-pause')),
    'forward': find.byTooltip(l.forward(10)),
    'next': find.byKey(const ValueKey('episode-next')),
    'volume': desktop
        ? find.byTooltip(l.playerVolume)
        : find.byKey(const ValueKey('player-mute')),
    'subtitles': find.byTooltip(l.subtitleTrack),
    if (desktop) 'speed': find.byTooltip(l.playbackSpeed),
    'more': find.byWidgetPredicate(
      (widget) =>
          widget is Tooltip &&
          {
            l.morePlaybackSettings,
            l.plSettingsAndEffects,
          }.contains(widget.message),
    ),
    'timeline': h.seekBar,
  };
}

/// Inside the screen, apart from each other, and hit at the middle and near
/// every edge.
void _expectUsable(PlayerHarness h, Map<String, Finder> controls, Rect area) {
  final tester = h.tester;
  final rects = <String, Rect>{};
  for (final MapEntry(key: name, value: finder) in controls.entries) {
    expect(finder, findsOneWidget, reason: name);
    final rect = rects[name] = tester.getRect(finder);
    expect(
      area.inflate(.5).expandToInclude(rect),
      area.inflate(.5),
      reason: '$name $rect leaves $area',
    );
    final target = tester.renderObject(finder);
    final inner = rect.deflate(5);
    for (final at in [
      inner.center,
      inner.centerLeft,
      inner.topCenter,
      inner.centerRight,
      inner.bottomCenter,
    ]) {
      expect(
        tester.hitTestOnBinding(at).path.any((entry) => entry.target == target),
        isTrue,
        reason: '$name $rect is covered at $at',
      );
    }
  }
  for (final a in rects.entries) {
    for (final b in rects.entries) {
      if (a.key == b.key) continue;
      final shared = a.value.deflate(.5).intersect(b.value.deflate(.5));
      expect(
        shared.width > 0 && shared.height > 0,
        isFalse,
        reason: '${a.key} ${a.value} lies on ${b.key} ${b.value}',
      );
    }
  }
}

void main() {
  for (final (interaction, size, padding) in const [
    (AppInteraction.desktop, Size(1280, 720), EdgeInsets.zero),
    (AppInteraction.desktop, Size(800, 600), EdgeInsets.zero),
    (AppInteraction.desktop, Size(560, 400), EdgeInsets.zero),
    (AppInteraction.desktop, Size(480, 400), EdgeInsets.zero),
    (AppInteraction.desktop, Size(400, 500), EdgeInsets.zero),
    (AppInteraction.desktop, Size(320, 568), EdgeInsets.zero),
    (AppInteraction.desktop, Size(640, 320), EdgeInsets.zero),
    (AppInteraction.mobile, Size(320, 568), EdgeInsets.only(top: 20)),
    (AppInteraction.mobile, Size(390, 844), EdgeInsets.fromLTRB(0, 47, 0, 34)),
    (AppInteraction.mobile, Size(640, 320), EdgeInsets.zero),
    (AppInteraction.mobile, Size(844, 390), EdgeInsets.fromLTRB(47, 0, 47, 21)),
    (AppInteraction.mobile, Size(1180, 820), EdgeInsets.only(top: 24)),
    (AppInteraction.tv, Size(960, 540), EdgeInsets.zero),
    (AppInteraction.tv, Size(1280, 720), EdgeInsets.zero),
    (AppInteraction.tv, Size(1920, 1080), EdgeInsets.zero),
    // tvOS reports its overscan.
    (AppInteraction.tv, Size(1920, 1080), EdgeInsets.fromLTRB(80, 60, 80, 60)),
  ]) {
    for (final text in [1.0, 2.0]) {
      for (final rtl in [false, true]) {
        final name =
            '${interaction.name} ${size.width.round()}×${size.height.round()}'
            '${padding == EdgeInsets.zero ? '' : ' $padding'}'
            ', text ×$text${rtl ? ', rtl' : ''}';
        testWidgets(name, (tester) async {
          final h = await _open(
            tester,
            interaction,
            size,
            text: text,
            rtl: rtl,
            padding: padding,
          );
          final broken = tester.takeException();
          final screen = Offset.zero & size;
          // Televisions may cut off a twentieth at every edge.
          final area = interaction == AppInteraction.tv
              ? Rect.fromLTRB(
                  [size.width * .05, padding.left].reduce(_max),
                  [size.height * .05, padding.top].reduce(_max),
                  size.width - [size.width * .05, padding.right].reduce(_max),
                  size.height -
                      [size.height * .05, padding.bottom].reduce(_max),
                )
              : padding.deflateRect(screen);
          try {
            expect(broken, isNull);
            _expectUsable(h, _main(h, interaction), area);
          } finally {
            await _end(tester);
          }
        });
      }
    }
  }

  for (final size in const [
    Size(1280, 720),
    Size(800, 600),
    Size(640, 320),
    Size(560, 400),
    Size(480, 300),
    Size(400, 500),
    Size(320, 568),
  ]) {
    for (final text in [1.0, 2.0]) {
      for (final rtl in [false, true]) {
        testWidgets('desktop ${size.width.round()}×${size.height.round()}, '
            'buttons in the bar, text ×$text${rtl ? ', rtl' : ''}', (
          tester,
        ) async {
          final h = await _open(
            tester,
            AppInteraction.desktop,
            size,
            text: text,
            rtl: rtl,
            prefs: const PlayerPrefs(centerButtons: false),
          );
          try {
            expect(tester.takeException(), isNull);
            _expectUsable(
              h,
              _main(h, AppInteraction.desktop),
              Offset.zero & size,
            );
            expect(tester.getSize(h.seekBar).width, greaterThan(100));
          } finally {
            await _end(tester);
          }
        });
      }
    }
  }

  testWidgets('narrow windows keep the order and put the rest in the menu', (
    tester,
  ) async {
    final orders = <double, List<String>>{};
    final wide = <String>[];
    for (final width in [1280.0, 700.0, 560.0, 480.0, 400.0, 320.0]) {
      final h = await _open(tester, AppInteraction.desktop, Size(width, 568));
      final l = _l(tester);
      final row = <(double, String)>[];
      for (final tip in tester.widgetList<Tooltip>(
        find.descendant(
          of: find.byKey(const Key('player-control-bar')),
          matching: find.byType(Tooltip),
        ),
      )) {
        final message = tip.message!;
        row.add((tester.getCenter(find.byWidget(tip)).dx, message));
      }
      row.sort((a, b) => a.$1.compareTo(b.$1));
      final order = orders[width] = [
        for (final (_, name) in row)
          name == l.morePlaybackSettings ? l.plSettingsAndEffects : name,
      ];
      if (width == 1280) wide.addAll(order);
      // Nothing changes places.
      expect(order, wide.where(order.contains), reason: '$width');
      if (order.length < wide.length) {
        await h.click(tester.getCenter(find.byTooltip(l.morePlaybackSettings)));
        await tester.pumpAndSettle();
        for (final name in wide.toSet().difference(order.toSet())) {
          final item = find.descendant(
            of: find.byKey(const Key('panel-more')),
            matching: find.text(name),
          );
          expect(item, findsOneWidget, reason: '$name at $width');
        }
      }
      expect(tester.takeException(), isNull);
      await _end(tester);
    }
    expect(orders[1280], hasLength(8));
    expect(orders[320]!.length, lessThan(orders[1280]!.length));
  });

  testWidgets('an error card fits low screens with large text', (tester) async {
    for (final (interaction, size) in const [
      (AppInteraction.desktop, Size(640, 320)),
      (AppInteraction.mobile, Size(568, 320)),
      (AppInteraction.mobile, Size(320, 568)),
      (AppInteraction.tv, Size(960, 540)),
    ]) {
      final h = await _open(tester, interaction, size, text: 2);
      h.backend.fail = true;
      await h.page.playSelection(
        SourceSelection(
          's1e3.mkv',
          PlayableStream(Uri.https('media.example.test', '/e3')),
          ref: SeriesLibrary.ref(3),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: '$interaction $size');
      final retry = find.byKey(const ValueKey('player-retry'));
      await tester.ensureVisible(retry);
      await tester.pumpAndSettle();
      expect(retry.hitTestable(), findsOneWidget);
      await _end(tester);
    }
  });
}

double _max(double a, double b) => a > b ? a : b;
