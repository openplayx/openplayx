import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/models/playback_intent.dart';
import 'package:openplayx/capabilities/playback/models/seek_status.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';

const _s120 = Duration(seconds: 120);
const _s130 = Duration(seconds: 130);
const _s140 = Duration(seconds: 140);
const _s150 = Duration(seconds: 150);

void main() {
  group('fault injection', () {
    for (final ms in [0, 500, 2000, 5000]) {
      testWidgets('a seek is confirmed after exactly $ms ms', (tester) async {
        final delay = Duration(milliseconds: ms);
        final h = await ControllerHarness.open(
          tester,
          position: _s120,
          seekBehavior: SeekBehavior.after(delay),
        );
        unawaited(h.tools.seekAbsolute(_s130));
        if (ms > 0) {
          await tester.pump(delay - const Duration(milliseconds: 1));
          expect(h.backend.records.single.confirmedAt, isNull);
          expect(h.backend.value.position, _s120);
          await tester.pump(const Duration(milliseconds: 1));
        } else {
          await tester.pump();
        }
        final seek = h.backend.records.single;
        expect(seek.confirmedAt! - seek.submittedAt, delay);
        expect(h.backend.value.position, _s130);
        expect(h.tools.position, _s130);
      });
    }

    testWidgets('an unconfirmed target times out on the virtual clock', (
      tester,
    ) async {
      final h = await ControllerHarness.open(
        tester,
        position: _s120,
        seekBehavior: const SeekBehavior.silent(),
      );
      unawaited(h.tools.seekAbsolute(_s130));
      await tester.pump(h.tools.seekTimeout - const Duration(milliseconds: 1));
      expect(h.tools.position, _s130);
      expect(h.tools.seekStatus.phase, SeekPhase.confirming);
      await tester.pump(const Duration(milliseconds: 1));
      expect(h.tools.position, _s120);
      expect(h.tools.seekStatus, const SeekStatus(SeekPhase.timedOut, _s130));
      expect(h.log.of(InteractionEvent.seekAccepted), hasLength(1));
      expect(h.log.of(InteractionEvent.seekConfirmed), isEmpty);
    });

    testWidgets('a failing seek keeps the player usable, later ones work', (
      tester,
    ) async {
      final h = await ControllerHarness.open(tester, position: _s120);
      h.backend.nextSeeks.add(
        SeekBehavior.fails(
          TimeoutException('https://user:secret@nas.test/private.mkv'),
          accept: const Duration(milliseconds: 500),
        ),
      );
      unawaited(h.tools.seekAbsolute(_s130));
      await tester.pump(const Duration(milliseconds: 499));
      expect(h.tools.seekStatus.phase, SeekPhase.submitting);
      await tester.pump(const Duration(milliseconds: 1));
      expect(h.tools.seekStatus, const SeekStatus(SeekPhase.failed, _s130));
      expect(h.controller.state.error, isNull);
      expect(h.controller.canControlMedia, isTrue);
      expect(h.backend.value.position, _s120);

      unawaited(h.tools.seekAbsolute(_s140));
      await tester.pump();
      expect(h.backend.value.position, _s140);
      expect(
        h.log.of(InteractionEvent.seekFailed).single.label,
        'TimeoutException',
      );
    });

    testWidgets('reports can arrive out of order', (tester) async {
      final h = await ControllerHarness.open(tester, position: _s120);
      h.backend.nextSeeks.addAll(const [
        SeekBehavior.after(
          Duration(milliseconds: 1500),
          accept: Duration(milliseconds: 1500),
        ),
        SeekBehavior.after(
          Duration(milliseconds: 500),
          accept: Duration(milliseconds: 500),
        ),
      ]);
      // Straight to the backend: the app itself never overlaps two seeks.
      unawaited(h.backend.seek(_s130));
      unawaited(h.backend.seek(_s140));
      expect(h.backend.inFlight, 2);
      await tester.pump(const Duration(milliseconds: 1500));
      expect(
        h.log.of(InteractionEvent.seekConfirmed).map((e) => (e.seek, e.at)),
        [
          (2, const Duration(milliseconds: 500)),
          (1, const Duration(milliseconds: 1500)),
        ],
      );
      expect(h.backend.inFlight, 0);
      expect(h.backend.maxInFlight, 2);
    });

    testWidgets('an old position report keeps the pending target', (
      tester,
    ) async {
      final h = await ControllerHarness.open(
        tester,
        position: _s120,
        seekBehavior: const SeekBehavior.after(Duration(seconds: 1)),
      );
      unawaited(h.tools.seekAbsolute(_s130));
      h.backend.report(position: _s120 + const Duration(milliseconds: 250));
      expect(h.tools.position, _s130);
      await tester.pump(const Duration(seconds: 1));
      expect(h.backend.value.position, _s130);
    });

    testWidgets('an expired callback is dropped, or injected on request', (
      tester,
    ) async {
      const late = Duration(seconds: 1);
      final h = await ControllerHarness.open(
        tester,
        position: _s120,
        seekBehavior: const SeekBehavior.after(late),
      );
      unawaited(h.tools.seekAbsolute(_s130));
      h.backend.startPosition = Duration.zero;
      await h.openNext();
      await tester.pump(late);
      expect(h.log.of(InteractionEvent.seekDropped).single.seek, 1);
      expect(h.backend.value.position, Duration.zero);

      h.backend.nextSeeks.add(
        const SeekBehavior.after(late, survivesMedia: true),
      );
      unawaited(h.tools.seekAbsolute(_s140));
      await h.openNext();
      expect(h.backend.session, 3);
      await tester.pump(late);
      final stale = h.log.of(InteractionEvent.staleReport).single;
      expect((stale.seek, stale.session, stale.target), (2, 3, _s140));
      expect(h.backend.value.position, _s140);
      expect(h.backend.records.last.confirmedAt, isNull);
    });

    testWidgets('the first frame is timed, or N/A without a signal', (
      tester,
    ) async {
      final counted = await ControllerHarness.open(
        tester,
        reportsFrames: true,
        seekBehavior: const SeekBehavior.after(Duration(milliseconds: 500)),
      );
      counted.backend.frameDelay = const Duration(milliseconds: 80);
      unawaited(counted.tools.seekAbsolute(_s130));
      await tester.pump(const Duration(milliseconds: 580));
      final seek = counted.backend.records.single;
      expect(
        seek.firstFrameAt! - seek.submittedAt,
        const Duration(milliseconds: 580),
      );
      expect((await counted.backend.getStats())!.displayedPictures, 2);

      final unknown = await ControllerHarness.open(tester);
      unawaited(unknown.tools.seekAbsolute(_s130));
      await tester.pump();
      expect(unknown.backend.records.single.firstFrameAt, isNull);
      expect(unknown.log.of(InteractionEvent.firstFrame).single.label, 'N/A');
      expect('${unknown.backend.records.single}', contains('firstFrame=N/A'));
    });
  });

  group('interaction log', () {
    testWidgets('follows one key from input to frame', (tester) async {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        position: _s120,
        seekBehavior: const SeekBehavior.after(Duration(milliseconds: 500)),
      );
      final from = h.log.entries.length;
      final start = h.log.elapsed;
      await h.keyDown(LogicalKeyboardKey.arrowRight);
      await tester.pump(const Duration(milliseconds: 500));
      final entries = h.log.entries.skip(from).toList();
      expect(
        [for (final e in entries) (e.event, e.label, e.target)],
        [
          (InteractionEvent.input, 'down Arrow Right', null),
          (InteractionEvent.intent, 'seek', _s130),
          (InteractionEvent.seekSubmitted, null, _s130),
          (InteractionEvent.seekAccepted, null, _s130),
          (InteractionEvent.seekConfirmed, null, _s130),
          (InteractionEvent.firstFrame, 'N/A', _s130),
        ],
      );
      expect(entries.map((e) => e.submissions), [0, 0, 1, 1, 1, 1]);
      expect(entries.map((e) => e.session).toSet(), {1});
      expect(entries.last.at - start, const Duration(milliseconds: 500));
      await h.keyUp(LogicalKeyboardKey.arrowRight);
    });

    testWidgets('holds no URL, media name or error text', (tester) async {
      final h = await PlayerHarness.open(tester, AppInteraction.desktop);
      h.backend.nextSeeks.add(
        SeekBehavior.fails(StateError('token=secret /private/movie.mkv')),
      );
      await h.press(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      await h.openNext();
      final text = '${h.log}\n${h.backend.records.join('\n')}';
      expect(text, contains('StateError'));
      for (final private in [
        for (final uri in h.backend.opened) ...['$uri', uri.host],
        'media-',
        'secret',
        'movie',
        '://',
      ]) {
        expect(text, isNot(contains(private)));
      }
    });
  });

  // Behaviour the interaction rework has to keep.
  group('baseline', () {
    testWidgets('desktop keys: 120 s, four right and one left end at 150 s', (
      tester,
    ) async {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        position: _s120,
        seekBehavior: const SeekBehavior.after(Duration(milliseconds: 500)),
      );
      for (final key in [
        for (var i = 0; i < 4; i++) LogicalKeyboardKey.arrowRight,
        LogicalKeyboardKey.arrowLeft,
      ]) {
        await h.press(key);
        await tester.pump(const Duration(milliseconds: 80));
      }
      expect(h.tools.position, _s150);
      expect(h.backend.value.position, _s120, reason: 'not confirmed yet');
      await tester.pump(const Duration(seconds: 1));
      expect(h.backend.value.position, _s150);
      expect(h.tools.position, _s150);
      expect(h.log.intents(PlaybackIntentKind.seek).map((e) => e.target), [
        _s130,
        _s140,
        _s150,
        const Duration(seconds: 160),
        _s150,
      ]);
      expect(h.backend.value.status, PlaybackStatus.playing);
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets('TV buttons: 120 s, four forward and one back end at 150 s', (
      tester,
    ) async {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.tv,
        position: _s120,
        seekBehavior: const SeekBehavior.after(Duration(milliseconds: 500)),
      );
      await h.focusTv('forward');
      for (var i = 0; i < 4; i++) {
        await h.press(LogicalKeyboardKey.select);
        await tester.pump(const Duration(milliseconds: 80));
      }
      await h.focusTv('rewind');
      await h.press(LogicalKeyboardKey.select);
      expect(h.tools.position, _s150);
      await tester.pump(const Duration(seconds: 1));
      expect(h.backend.value.position, _s150);
      await tester.pump(const Duration(seconds: 1));
    });

    for (final interaction in [AppInteraction.desktop, AppInteraction.mobile]) {
      testWidgets(
        '${interaction.name} seek bar: 100 drag updates submit once on release',
        (tester) async {
          final h = await PlayerHarness.open(
            tester,
            interaction,
            position: _s120,
          );
          final pointer = await h.pointerDown(tester.getCenter(h.seekBar));
          await pointer.moveBy(const Offset(30, 0));
          for (var i = 0; i < 100; i++) {
            await pointer.moveBy(const Offset(1, 0));
          }
          await tester.pump();
          expect(h.backend.seeks, isEmpty);
          expect(h.backend.value.status, PlaybackStatus.playing);
          final previews = h.log.intents(PlaybackIntentKind.seekPreview);
          expect(previews.length, greaterThanOrEqualTo(100));
          final target = previews.last.target;
          await pointer.up();
          await tester.pumpAndSettle();
          expect(h.backend.seeks, [target]);
          expect(h.log.intents(PlaybackIntentKind.seek), hasLength(1));
          expect(h.backend.value.status, PlaybackStatus.playing);
        },
      );
    }

    testWidgets('mobile swipe: 100 updates submit once on release', (
      tester,
    ) async {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.mobile,
        position: _s120,
      );
      final pointer = await h.pointerDown(h.videoAt(.3, .3));
      await pointer.moveBy(const Offset(40, 0));
      for (var i = 0; i < 100; i++) {
        await pointer.moveBy(const Offset(2, 0));
      }
      await tester.pump();
      expect(h.backend.seeks, isEmpty);
      final target = h.log.intents(PlaybackIntentKind.seekPreview).last.target;
      expect(target, greaterThan(_s120));
      await pointer.up();
      await tester.pumpAndSettle();
      expect(h.backend.seeks, [target]);
    });

    testWidgets('TV timeline: arrows preview, Back drops, select submits', (
      tester,
    ) async {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.tv,
        position: _s120,
      );
      await h.focusTv('seek');
      await h.keyDown(LogicalKeyboardKey.arrowRight);
      await h.keyRepeat(LogicalKeyboardKey.arrowRight);
      await h.keyUp(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(
        h.log.intents(PlaybackIntentKind.seekPreview).map((e) => e.target),
        [_s130, const Duration(seconds: 160)],
      );
      await h.press(LogicalKeyboardKey.goBack);
      await tester.pump();
      expect(h.log.intents(PlaybackIntentKind.seekCancel), hasLength(1));
      expect(h.backend.seeks, isEmpty);
      expect(h.exits, 0);

      await h.press(LogicalKeyboardKey.arrowRight);
      await h.press(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(h.backend.seeks, [_s130]);
    });

    testWidgets('a seek while paused stays paused and shows its target', (
      tester,
    ) async {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        position: _s120,
        seekBehavior: const SeekBehavior.silent(),
      );
      await h.press(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      expect(h.log.intents(PlaybackIntentKind.playToggle), hasLength(1));
      await h.press(LogicalKeyboardKey.arrowRight);
      await tester.pump(const Duration(seconds: 5));
      expect(h.backend.value.status, PlaybackStatus.paused);
      expect(h.tools.position, _s130);
    });

    testWidgets('jumps stop at the end of the media', (tester) async {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        position: const Duration(seconds: 595),
      );
      await h.press(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(h.backend.seeks, [const Duration(minutes: 10)]);
    });
  });
}
