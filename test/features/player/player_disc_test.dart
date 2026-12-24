import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openplayx/capabilities/playback/controllers/disc_controller.dart';
import 'package:openplayx/capabilities/playback/models/subtitle_state.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/foundations/icons/app_icons.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';

const _menu = PlayerDiscTitle(id: 0, isMenu: true);
const _film = PlayerDiscTitle(id: 1, duration: Duration(minutes: 10));
const _extra = PlayerDiscTitle(id: 2, duration: Duration(minutes: 2));
const _titles = [_menu, _film, _extra];

Future<PlayerHarness> _open(
  WidgetTester tester,
  AppInteraction interaction, {
  bool menu = false,
  String name = 'film.iso',
}) async {
  final h = await PlayerHarness.open(tester, interaction);
  h.backend.disc = PlayerDiscState(
    titles: _titles,
    current: menu ? 0 : 1,
    menuActive: menu,
  );
  await h.page.playSelection(
    SourceSelection(name, PlayableStream(Uri.file('/discs/$name'))),
  );
  await _poll(tester);
  return h;
}

Future<void> _poll(WidgetTester tester) async {
  await tester.pump(const Duration(milliseconds: 600));
  await tester.pump(const Duration(milliseconds: 100));
}

Future<void> _end(PlayerHarness h) async {
  await h.tester.pumpWidget(const SizedBox());
  await h.tester.pumpAndSettle();
}

DiscController _disc(PlayerHarness h) => h.page.controller.disc;

void main() {
  test('only discs are asked for titles', () {
    for (final uri in ['dvd:///a', 'bluray:///a', 'file:///a/B.ISO']) {
      expect(DiscController.mayBeDisc(Uri.parse(uri)), isTrue, reason: uri);
    }
    for (final uri in ['file:///a/b.mkv', 'https://a.test/b.mp4']) {
      expect(DiscController.mayBeDisc(Uri.parse(uri)), isFalse, reason: uri);
    }
  });

  testWidgets('a file has no titles and is not asked', (tester) async {
    final h = await _open(tester, AppInteraction.desktop, name: 'film.mkv');
    expect(h.backend.discRequests, 0);
    expect(find.byKey(const Key('player-titles')), findsNothing);
    expect(_disc(h).tracksPosition, isTrue);
    await _end(h);
  });

  testWidgets('titles are listed and chosen', (tester) async {
    final h = await _open(tester, AppInteraction.desktop);
    await h.tap(find.byKey(const Key('player-titles')));
    await tester.pumpAndSettle();
    await h.tap(find.byKey(const ValueKey('title-2')));
    await _poll(tester);
    expect(h.backend.discTitles, [2]);
    expect(_disc(h).current, 2);
    await _end(h);
  });

  testWidgets('what is in a new title is asked for until it settles', (
    tester,
  ) async {
    final h = await _open(tester, AppInteraction.desktop, menu: true);
    var changed = 0, settling = 0;
    final disc = DiscController(
      backend: h.backend,
      attempt: (action) async => true,
      onTitleChanged: () => changed++,
      onTitleSettling: () => settling++,
    )..open(Uri.parse('dvd:///a'));
    await _poll(tester);
    expect((changed, settling), (0, 0));
    await disc.select(_film);
    expect((changed, settling), (1, 0));
    await _poll(tester);
    expect((changed, settling), (1, 1));
    for (var i = 0; i < 20; i++) {
      await _poll(tester);
    }
    expect((changed, settling), (1, 8));
    disc.dispose();
    await _end(h);
  });

  testWidgets('the subtitle chosen in the menu shows in the player', (
    tester,
  ) async {
    final h = await _open(tester, AppInteraction.desktop);
    final subtitles = h.page.controller.subtitles;
    List<PlayerSubtitleTrack> tracks(int? shown) => [
      for (final id in [1, 2])
        PlayerSubtitleTrack(id: id, name: '$id', isSelected: id == shown),
    ];
    h.backend.subtitleTracks = tracks(1);
    await subtitles.refresh();
    await subtitles.choose(SubtitleOption.embeddedKey(1));

    await _disc(h).select(_extra);
    h.backend.subtitleTracks = tracks(2);
    await _poll(tester);
    await _poll(tester);
    expect(subtitles.state.selected?.playerId, 1, reason: 'not from a menu');

    for (final shown in [2, null]) {
      await _disc(h).select(_menu);
      await _poll(tester);
      await _disc(h).select(_film);
      h.backend.subtitleTracks = tracks(shown);
      await _poll(tester);
      await _poll(tester);
      expect(subtitles.state.selected?.playerId, shown);
      expect(subtitles.state.isOff, shown == null);
    }
    await _end(h);
  });

  for (final menu in [true, false]) {
    testWidgets(
      'subtitle settings ${menu ? 'leave a menu alone' : 'apply to '
                'a film that starts by itself'}',
      (tester) async {
        final h = await _open(tester, AppInteraction.desktop, menu: menu);
        List<PlayerSubtitleTrack> tracks({required bool shown}) => [
          PlayerSubtitleTrack(
            id: 1,
            name: '1',
            isDefault: false,
            isForced: false,
            isSelected: shown,
          ),
        ];
        // The buttons of a menu are a subtitle, which "off" would hide.
        h.backend.subtitleTracks = tracks(shown: true);
        final subtitles = h.page.controller.subtitles;
        h.page.controller.history.onTracked();
        await _poll(tester);
        expect(subtitles.state.isOff, !menu);
        if (menu) {
          await _disc(h).select(_film);
          await _poll(tester);
          await _poll(tester);
          expect(subtitles.state.selected?.playerId, 1, reason: 'by the menu');
        }
        await _end(h);
      },
    );
  }

  testWidgets('only the main film counts for the history', (tester) async {
    final h = await _open(tester, AppInteraction.desktop, menu: true);
    expect(_disc(h).tracksPosition, isFalse);
    await _disc(h).select(_film);
    expect(_disc(h).tracksPosition, isTrue);
    await _disc(h).select(_extra);
    expect(_disc(h).tracksPosition, isFalse);
    await _end(h);
  });

  for (final (start, resumes) in [(0, true), (120, false)]) {
    testWidgets('a film started in the menu at ${start}s '
        '${resumes ? 'goes on from last time' : 'stays there'}', (
      tester,
    ) async {
      final h = await _open(tester, AppInteraction.desktop, menu: true);
      h.page.controller.history.resumeAt(const Duration(minutes: 5));
      h.backend.report(
        position: const Duration(minutes: 1),
        duration: const Duration(minutes: 2),
      );
      await _disc(h).select(_film);
      h.backend.report(position: const Duration(seconds: 61));
      await tester.pump();
      expect(h.backend.records, isEmpty, reason: 'still the time of the menu');

      h.backend.report(
        position: Duration(seconds: start),
        duration: const Duration(minutes: 10),
      );
      await _poll(tester);
      expect(h.backend.records.map((seek) => seek.target.inMinutes), [
        if (resumes) 5,
      ]);
      await _end(h);
    });
  }

  testWidgets('a click and the mouse go to an open menu', (tester) async {
    final h = await _open(tester, AppInteraction.desktop, menu: true);
    final status = h.backend.value.status;
    final center = tester.getCenter(find.byKey(const Key('video-gestures')));
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: center - const Offset(20, 0));
    await mouse.moveTo(center);
    await tester.pump();
    expect(h.backend.discPointers, isNotEmpty);
    expect(h.backend.discPointers.last.$2, isFalse);
    await h.click(center);
    await tester.pump();
    final (at, click) = h.backend.discPointers.last;
    expect(click, isTrue);
    expect(at.dx, closeTo(.5, .02));
    expect(at.dy, closeTo(.5, .02));
    expect(h.backend.value.status, status);
    await mouse.removePointer();
    await _end(h);
  });

  for (final interaction in [AppInteraction.desktop, AppInteraction.mobile]) {
    testWidgets('the bars leave the menu below them: ${interaction.name}', (
      tester,
    ) async {
      final h = await _open(tester, interaction, menu: true);
      final desktop = interaction == AppInteraction.desktop;
      expect(h.seekBar, findsNothing);
      final bar = tester.getRect(find.byKey(const Key('player-control-bar')));
      final at = Offset(bar.left + 60, bar.center.dy);
      expect(
        find
            .byKey(const Key('player-control-bar'))
            .hitTestable(at: Alignment.centerLeft),
        findsOneWidget,
      );
      await (desktop ? h.click(at) : h.tapAt(at));
      await tester.pump();
      expect(h.backend.discPointers.last.$2, isTrue);
      if (desktop) {
        await h.tap(find.byKey(const ValueKey('player-subtitles')));
        await tester.pumpAndSettle();
        expect(h.backend.discPointers.where((sent) => sent.$2), hasLength(1));
      }
      await tester.pump(const Duration(seconds: 2));
      await _end(h);
    });
  }

  testWidgets('a click in the film is not sent to the disc', (tester) async {
    final h = await _open(tester, AppInteraction.desktop);
    await h.click(tester.getCenter(find.byKey(const Key('video-gestures'))));
    await tester.pump(const Duration(milliseconds: 400));
    expect(h.backend.discPointers, isEmpty);
    await _end(h);
  });

  for (final interaction in [AppInteraction.desktop, AppInteraction.tv]) {
    testWidgets('keys move in an open menu: ${interaction.name}', (
      tester,
    ) async {
      final h = await _open(tester, interaction, menu: true);
      // Controls that are open keep the keys; they leave by themselves.
      await tester.pump(const Duration(seconds: 10));
      await tester.pumpAndSettle();
      await h.press(LogicalKeyboardKey.arrowRight);
      await h.press(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(h.backend.discActions, [
        PlayerDiscAction.right,
        PlayerDiscAction.select,
      ]);
      expect(h.backend.seeks, isEmpty);
      await _end(h);
    });
  }

  testWidgets('keys seek in the film', (tester) async {
    final h = await _open(tester, AppInteraction.desktop);
    await h.press(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle(const Duration(seconds: 1));
    expect(h.backend.discActions, isEmpty);
    expect(h.backend.seeks, isNotEmpty);
    await _end(h);
  });

  testWidgets('a tap goes to the menu, and one that does nothing also shows '
      'the controls', (tester) async {
    final h = await _open(tester, AppInteraction.mobile, menu: true);
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();
    await h.tapAt(tester.getCenter(find.byKey(const Key('video-gestures'))));
    await tester.pump();
    expect(h.backend.discPointers.single.$2, isTrue);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('player-bottom')), findsOneWidget);
    await _end(h);
  });

  testWidgets('deinterlacing changes from the settings', (tester) async {
    final h = await _open(tester, AppInteraction.desktop);
    await h.tap(find.byIcon(AppIcons.effects));
    await tester.pumpAndSettle();
    final row = find.byKey(const Key('playback-menu-deinterlace'));
    await tester.ensureVisible(row);
    await h.tap(row);
    await tester.pumpAndSettle();
    expect(h.backend.deinterlaceModes, [PlayerDeinterlace.on]);
    expect(_disc(h).deinterlace, PlayerDeinterlace.on);
    await _end(h);
  });
}
