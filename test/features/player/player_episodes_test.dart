import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openplayx/capabilities/playback/models/playback_intent.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/presentation/player/state/tv_input_mode.dart';
import 'package:openplayx/presentation/player/widgets/player_widgets.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_action.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';
import '../../support/series_library.dart';

const _n = LogicalKeyboardKey.keyN;
const _p = LogicalKeyboardKey.keyP;
final _next = find.byKey(const ValueKey('episode-next'));
final _previous = find.byKey(const ValueKey('episode-previous'));

/// The page with an episode of a season, and what it asks its host to open.
class _Series {
  _Series(this.h, this.library);
  final PlayerHarness h;
  final SeriesLibrary library;
  final requests = <(ResourceRef, String, bool Function())>[];
  final _replies = <Completer<SourceSelection?>>[];
  final released = <String>[];

  static Future<_Series> open(
    WidgetTester tester,
    AppInteraction interaction, {
    int episode = 2,
    int count = 3,
    Size? size,
    Widget Function(Widget)? wrap,
  }) async {
    final library = SeriesLibrary.season(count);
    late final _Series series;
    final h = await PlayerHarness.open(
      tester,
      interaction,
      size: size,
      wrap: wrap,
      library: library.service,
      selectMedia: (ref, name, {entry, startFromBeginning = false, wanted}) {
        series.requests.add((ref, name, wanted!));
        final reply = Completer<SourceSelection?>();
        series._replies.add(reply);
        return reply.future;
      },
    );
    series = _Series(h, library);
    addTearDown(library.service.close);
    await h.page.playSelection(series.selection(episode));
    await series.settle();
    return series;
  }

  SourceSelection selection(int episode) => SourceSelection(
    's1e$episode.mkv',
    PlayableStream(
      Uri.https('media.example.test', '/e$episode'),
      release: () async => released.add('e$episode'),
    ),
    ref: SeriesLibrary.ref(episode),
  );

  /// Lets the library, which is real, catch up.
  Future<void> settle() async {
    for (var i = 0; i < 5; i++) {
      await h.tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 10)),
      );
      await h.tester.pump(const Duration(milliseconds: 50));
    }
  }

  /// Answers the last request the way the launcher does.
  Future<void> reply(int episode) async {
    final next = selection(episode);
    if (!requests.last.$3()) {
      await next.stream.release();
      _replies.last.complete(null);
    } else {
      _replies.last.complete(next);
    }
    await settle();
  }

  Future<void> fail() async {
    _replies.last.completeError(
      const PluginException('offline', 'https://server/?token=secret'),
    );
    await settle();
  }

  /// Of the episode at [index] in the list.
  Key row(int index) =>
      Key('episode-${h.page.controller.episodes.episodes[index].mediaId}');

  String get opened => h.backend.opened.last.path;
  int intents(PlaybackIntentKind kind) => h.log.intents(kind).length;

  Future<void> end() async {
    await h.tester.pumpWidget(const SizedBox());
    await h.tester.pumpAndSettle();
  }
}

void main() {
  testWidgets('no queue without a season', (tester) async {
    for (final count in [0, 1]) {
      final s = await _Series.open(
        tester,
        AppInteraction.desktop,
        episode: 1,
        count: count,
      );
      expect(_next, findsNothing);
      expect(_previous, findsNothing);
      expect(find.byKey(const Key('player-episodes')), findsNothing);
      await s.h.press(_n);
      await s.h.press(_p);
      await tester.pump();
      expect(s.requests, isEmpty);
      expect(s.intents(PlaybackIntentKind.nextEpisode), 0);
      await s.end();
    }
  });

  testWidgets('next is asked for once and plays once', (tester) async {
    final s = await _Series.open(tester, AppInteraction.desktop);
    s.h.backend.report(position: const Duration(minutes: 1));
    await tester.pump();
    for (var i = 0; i < 3; i++) {
      await s.h.tap(_next);
      await tester.pump(const Duration(milliseconds: 60));
    }
    await s.h.keyDown(_n);
    await s.h.keyRepeat(_n);
    await s.h.keyUp(_n);
    await tester.pump();
    expect(s.requests, hasLength(1));
    expect(s.requests.single.$1.id, '/show/s1e3.mkv');
    expect(s.requests.single.$2, 's1e3.mkv');
    expect(s.intents(PlaybackIntentKind.nextEpisode), 1);
    // The old one plays until the new one is there.
    expect(s.opened, '/e2');
    expect(s.h.backend.value.status, PlaybackStatus.playing);
    expect(s.released, isEmpty);
    await s.reply(3);
    expect(s.opened, '/e3');
    expect(s.released, ['e2']);
    expect(s.h.backend.session, 3);
    expect(s.intents(PlaybackIntentKind.seek), 0);
    final old = s.library.service.resourceFor(SeriesLibrary.ref(2))!['id'];
    expect(s.library.service.checkpoint(old as String)!['position'], 60000);
    // The last one has no next.
    expect(tester.widget<PlayerIconButton>(_next).onPressed, isNull);
    expect(tester.widget<PlayerIconButton>(_previous).onPressed, isNotNull);
    await s.h.press(_n);
    await tester.pump();
    expect(s.requests, hasLength(1));
    expect(s.intents(PlaybackIntentKind.nextEpisode), 1);
    await s.end();
  });

  testWidgets('the first one has no previous', (tester) async {
    final s = await _Series.open(tester, AppInteraction.desktop, episode: 1);
    expect(tester.widget<PlayerIconButton>(_previous).onPressed, isNull);
    await s.h.press(_p);
    await tester.pump();
    expect(s.requests, isEmpty);
    await s.end();
  });

  testWidgets('jumps by time never switch, not even at the end', (
    tester,
  ) async {
    final s = await _Series.open(tester, AppInteraction.desktop);
    s.h.backend.report(position: const Duration(minutes: 9, seconds: 58));
    await tester.pump();
    for (var i = 0; i < 3; i++) {
      await s.h.press(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      await s.h.scroll(tester.getCenter(s.h.seekBar), const Offset(0, -120));
      await tester.pump(const Duration(milliseconds: 500));
    }
    s.h.backend.report(status: PlaybackStatus.ended);
    await tester.pump(const Duration(seconds: 5));
    expect(s.h.backend.seeks, isNotEmpty);
    expect(s.requests, isEmpty);
    expect(s.opened, '/e2');
    // Ended media still has a next one, for whoever asks.
    await s.h.tap(_next);
    await tester.pump();
    expect(s.requests, hasLength(1));
    await s.reply(3);
    await s.end();
  });

  testWidgets('a failure keeps playing and can be tried again', (tester) async {
    final s = await _Series.open(tester, AppInteraction.desktop);
    await s.h.press(_p);
    await tester.pump();
    expect(s.intents(PlaybackIntentKind.previousEpisode), 1);
    await s.fail();
    expect(find.byKey(const Key('player-osd')), findsOneWidget);
    expect(find.textContaining('secret'), findsNothing);
    expect(s.opened, '/e2');
    expect(s.h.page.controller.state.error, isNull);
    await s.h.press(_p);
    await tester.pump();
    expect(s.requests, hasLength(2));
    await s.reply(1);
    expect(s.opened, '/e1');
    await s.end();
  });

  testWidgets('a late answer never replaces what came after it', (
    tester,
  ) async {
    final s = await _Series.open(tester, AppInteraction.desktop);
    await s.h.press(_n);
    await tester.pump();
    await s.h.openNext();
    await s.settle();
    final opened = s.opened;
    expect(s.requests.single.$3(), isFalse);
    await s.reply(3);
    expect(s.opened, opened);
    expect(s.released, containsAll(['e2', 'e3']));
    await s.end();
  });

  testWidgets('stopping while it opens plays nothing', (tester) async {
    final s = await _Series.open(tester, AppInteraction.desktop);
    await s.h.press(_n);
    await tester.pump();
    await s.h.page.stopPlayback();
    await tester.pump();
    await s.reply(3);
    expect(s.opened, '/e2');
    expect(s.released, containsAll(['e2', 'e3']));
    await s.end();
  });

  testWidgets('a request left behind does not block the next title', (
    tester,
  ) async {
    for (final stop in [false, true]) {
      final s = await _Series.open(tester, AppInteraction.desktop);
      await s.h.press(_n);
      await tester.pump();
      final late = s._replies.single;
      if (stop) await s.h.page.stopPlayback();
      await s.h.page.playSelection(s.selection(1));
      await s.settle();
      await s.h.press(_n);
      await tester.pump();
      expect(s.requests, hasLength(2));
      // The old one ends without taking the new one with it.
      late.complete(null);
      await s.settle();
      await s.h.press(_n);
      await tester.pump();
      expect(s.requests, hasLength(2));
      await s.reply(2);
      expect(s.opened, '/e2');
      await s.end();
    }
  });

  testWidgets('a request given up leaves no message', (tester) async {
    final s = await _Series.open(tester, AppInteraction.desktop);
    await s.h.press(_n);
    await tester.pump();
    expect(find.byKey(const Key('player-osd')), findsOneWidget);
    s._replies.last.complete(null);
    await s.settle();
    expect(find.byKey(const Key('player-osd')), findsNothing);
    await s.h.press(_n);
    await tester.pump();
    expect(s.requests, hasLength(2));
    await s.end();
  });

  testWidgets('leaving the player drops the request', (tester) async {
    final s = await _Series.open(tester, AppInteraction.desktop);
    await s.h.press(_n);
    await tester.pump();
    final reply = s._replies.last;
    await s.end();
    expect(s.requests.single.$3(), isFalse);
    // Even when it was opened regardless.
    reply.complete(s.selection(3));
    await s.settle();
    expect(s.released, contains('e3'));
  });

  testWidgets('nothing of the old one is left', (tester) async {
    final s = await _Series.open(tester, AppInteraction.desktop);
    await s.h.press(LogicalKeyboardKey.keyD);
    await tester.pump();
    expect(s.h.page.previewTarget, isNotNull);
    await s.h.press(_n);
    await tester.pump();
    expect(s.h.page.previewTarget, isNull);
    await s.h.tap(find.byKey(const Key('player-episodes')));
    await tester.pump();
    await s.reply(3);
    expect(find.byKey(const Key('panel-episodes')), findsNothing);
    expect(s.h.page.previewTarget, isNull);
    expect(s.h.backend.seeks, isEmpty);
    expect(find.byKey(const Key('player-osd')), findsNothing);
    await s.end();
  });

  testWidgets('desktop: the list shows the current one and switches', (
    tester,
  ) async {
    final s = await _Series.open(tester, AppInteraction.desktop);
    await s.h.tap(find.byKey(const Key('player-episodes')));
    await tester.pumpAndSettle();
    expect(
      [
        for (var i = 0; i < 3; i++)
          tester.widget<PlayerMenuRow>(find.byKey(s.row(i))).selected,
      ],
      [false, true, false],
    );
    expect(find.textContaining('Part 3'), findsOneWidget);
    // The playing one is not opened again.
    await s.h.tap(find.byKey(s.row(1)));
    await tester.pumpAndSettle();
    expect(s.requests, isEmpty);
    await s.h.tap(find.byKey(const Key('player-episodes')));
    await tester.pumpAndSettle();
    await s.h.tap(find.byKey(s.row(0)));
    await tester.pump();
    expect(s.intents(PlaybackIntentKind.selectEpisode), 1);
    expect(s.intents(PlaybackIntentKind.previousEpisode), 0);
    await s.reply(1);
    expect(s.opened, '/e1');
    await s.end();
  });

  testWidgets('phone: beside the jumps, and in the menu', (tester) async {
    final s = await _Series.open(
      tester,
      AppInteraction.mobile,
      size: const Size(320, 640),
    );
    expect(tester.takeException(), isNull);
    expect(_next.hitTestable(), findsOneWidget);
    await s.h.tap(find.byTooltip(s.h.page.l.forward(10)));
    await tester.pump(const Duration(milliseconds: 500));
    expect(s.requests, isEmpty);
    await s.h.tap(_next);
    await tester.pump();
    expect(s.requests, hasLength(1));
    await s.reply(3);
    expect(s.opened, '/e3');
    await s.h.tap(find.byTooltip(s.h.page.l.morePlaybackSettings));
    await tester.pumpAndSettle();
    final row = find.byKey(const Key('playback-menu-episodes'));
    await tester.ensureVisible(row);
    await s.h.tap(row);
    await tester.pumpAndSettle();
    expect(tester.widget<PlayerMenuRow>(find.byKey(s.row(2))).selected, isTrue);
    await s.end();
  });

  testWidgets('a locked phone ignores the keys', (tester) async {
    final s = await _Series.open(tester, AppInteraction.mobile);
    await s.h.tap(find.byTooltip(s.h.page.l.morePlaybackSettings));
    await tester.pumpAndSettle();
    await s.h.tap(find.text(s.h.page.l.plLockShort));
    await tester.pumpAndSettle();
    await s.h.press(_n);
    await tester.pump();
    expect(s.requests, isEmpty);
    await s.end();
  });

  group('TV', () {
    Future<void> press(PlayerHarness h, LogicalKeyboardKey key) async {
      await h.press(key);
      await h.tester.pump();
      await h.tester.pump();
      await h.tester.pump(const Duration(milliseconds: 400));
    }

    String? focused() {
      final key = FocusManager.instance.primaryFocus!.context
          ?.findAncestorWidgetOfExactType<TvAction>()
          ?.key;
      return key is ValueKey<String> ? key.value : null;
    }

    testWidgets('the control and the media keys ask once', (tester) async {
      final s = await _Series.open(tester, AppInteraction.tv, episode: 1);
      await s.h.focusTv('next');
      await press(s.h, LogicalKeyboardKey.select);
      await press(s.h, LogicalKeyboardKey.select);
      await press(s.h, LogicalKeyboardKey.mediaTrackNext);
      expect(s.requests, hasLength(1));
      await s.reply(2);
      expect(s.opened, '/e2');
      expect(focused(), startsWith('tv-player-'));
      await press(s.h, LogicalKeyboardKey.mediaTrackNext);
      expect(s.requests, hasLength(2));
      await s.reply(3);
      expect(s.opened, '/e3');
      // Nothing after the last one; the focus is on something that works.
      await press(s.h, LogicalKeyboardKey.mediaTrackNext);
      expect(s.requests, hasLength(2));
      expect(focused(), startsWith('tv-player-'));
      expect(focused(), isNot('tv-player-next'));
      await press(s.h, LogicalKeyboardKey.mediaTrackPrevious);
      expect(s.requests.last.$1.id, '/show/s1e2.mkv');
      await s.end();
    });

    testWidgets('left and right never switch', (tester) async {
      final s = await _Series.open(tester, AppInteraction.tv, episode: 1);
      await press(s.h, LogicalKeyboardKey.goBack);
      expect(s.h.page.tvInputMode, TvInputMode.viewing);
      for (var i = 0; i < 4; i++) {
        await press(s.h, LogicalKeyboardKey.arrowRight);
      }
      expect(s.h.backend.seeks, hasLength(4));
      expect(s.requests, isEmpty);
      await s.end();
    });

    testWidgets('the list opens at the current one', (tester) async {
      final s = await _Series.open(tester, AppInteraction.tv, count: 12);
      await s.h.focusTv('more');
      await press(s.h, LogicalKeyboardKey.select);
      final menu = find.byKey(const Key('playback-menu-episodes'));
      tester
          .widget<TvAction>(
            find.descendant(of: menu, matching: find.byType(TvAction)),
          )
          .onPressed!();
      await tester.pump();
      await tester.pump();
      Key? row() => FocusManager.instance.primaryFocus!.context
          ?.findAncestorWidgetOfExactType<PlayerMenuRow>()
          ?.key;
      expect(row(), s.row(1));
      await press(s.h, LogicalKeyboardKey.arrowUp);
      await press(s.h, LogicalKeyboardKey.select);
      expect(s.requests.single.$1.id, '/show/s1e1.mkv');
      expect(s.h.page.tvInputMode, TvInputMode.navigation);
      expect(focused(), startsWith('tv-player-'));
      await s.end();
    });
  });

  testWidgets('fits large text and right to left', (tester) async {
    for (final (interaction, size) in [
      (AppInteraction.mobile, const Size(320, 640)),
      (AppInteraction.desktop, const Size(520, 400)),
      (AppInteraction.tv, const Size(960, 540)),
    ]) {
      final s = await _Series.open(
        tester,
        interaction,
        size: size,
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
      if (interaction != AppInteraction.tv) {
        // The next one is to the right, as its icon points.
        expect(
          tester.getCenter(_next).dx,
          greaterThan(tester.getCenter(_previous).dx),
        );
      }
      await s.end();
    }
  });
}
