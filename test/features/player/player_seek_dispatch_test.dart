import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/models/player_state.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';

Duration _s(num seconds) => Duration(milliseconds: (seconds * 1000).round());
Duration _ms(int ms) => Duration(milliseconds: ms);

/// Submitted targets as seen from outside: commands, shown position and the
/// player's error state.
void main() {
  group('four right and one left from 120 s end at 150 s', () {
    Future<void> jump(PlayerHarness h, {required bool play}) async {
      for (final key in [
        for (var i = 0; i < 4; i++) LogicalKeyboardKey.arrowRight,
        LogicalKeyboardKey.arrowLeft,
      ]) {
        await h.press(key);
        play ? await h.playFor(_ms(80)) : await h.tester.pump(_ms(80));
      }
    }

    for (final delay in [0, 500, 2000, 5000]) {
      for (final slowCommand in [false, true]) {
        testWidgets('${slowCommand ? 'command' : 'report'} after $delay ms', (
          tester,
        ) async {
          final h = await PlayerHarness.open(
            tester,
            AppInteraction.desktop,
            position: _s(120),
            seekBehavior: SeekBehavior.after(
              _ms(delay),
              accept: slowCommand ? _ms(delay) : Duration.zero,
            ),
          );
          // Without a delay every jump lands before the next one, so playback
          // time would add up.
          await jump(h, play: delay > 0);
          expect(h.tools.position, _s(150));
          for (var i = 0; i < 50 && h.backend.value.position < _s(149); i++) {
            // Playback goes on at the old position until the seek is done.
            expect(h.tools.position, _s(150));
            await h.playFor(_ms(250));
          }
          expect(h.backend.seeks.last, _s(150));
          expect(h.tools.position, h.backend.value.position);
          await h.playFor(_s(3));
          expect(h.tools.position, h.backend.value.position);
          expect(h.tools.position, greaterThanOrEqualTo(_s(150)));
          expect(h.tools.position, lessThan(_s(160)));
          expect(h.backend.maxInFlight, 1);
          expect(h.page.controller.state.error, isNull);
        });
      }
    }

    testWidgets('reports out of order', (tester) async {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        position: _s(120),
      );
      h.backend.nextSeeks.addAll([
        SeekBehavior.after(_ms(2500)),
        SeekBehavior.after(_ms(1700)),
        SeekBehavior.after(_ms(1900)),
        SeekBehavior.after(_ms(2100)),
        SeekBehavior.after(_ms(500)),
      ]);
      for (final key in [
        for (var i = 0; i < 4; i++) LogicalKeyboardKey.arrowRight,
        LogicalKeyboardKey.arrowLeft,
      ]) {
        await h.press(key);
      }
      for (var i = 0; i < 30; i++) {
        await tester.pump(_ms(100));
        expect(h.tools.position, _s(150));
      }
    });
  });

  testWidgets('a late older report does not move back a confirmed target', (
    tester,
  ) async {
    final h = await ControllerHarness.open(tester, position: _s(120));
    h.backend.nextSeeks.addAll([
      SeekBehavior.after(_ms(1500)),
      SeekBehavior.after(_ms(500)),
    ]);
    unawaited(h.tools.seekAbsolute(_s(130)));
    unawaited(h.tools.seekAbsolute(_s(160)));
    await tester.pump(_ms(600));
    expect(h.tools.position, _s(160));
    await tester.pump(_s(1));
    expect(h.backend.value.position, _s(130));
    expect(h.tools.position, _s(160));
    h.backend.report(position: _s(121));
    expect(h.tools.position, _s(160));
    h.backend.report(position: _s(161.5));
    expect(h.tools.position, _s(161.5));
  });

  testWidgets('a position that keeps playing is believed after a while', (
    tester,
  ) async {
    final h = await ControllerHarness.open(tester, position: _s(120));
    unawaited(h.tools.seekAbsolute(_s(160)));
    await tester.pump();
    h.backend.report(position: _s(121));
    expect(h.tools.position, _s(160));
    await h.playFor(_s(3));
    expect(h.tools.position, h.backend.value.position);
  });

  testWidgets('a seek from another path is followed at once', (tester) async {
    final h = await ControllerHarness.open(tester, position: _s(120));
    unawaited(h.tools.seekAbsolute(_s(160)));
    await tester.pump();
    h.backend.report(position: _s(300));
    expect(h.tools.position, _s(300));
  });

  testWidgets('jumps during a slow seek build on the latest target', (
    tester,
  ) async {
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.desktop,
      position: _s(120),
      seekBehavior: SeekBehavior.after(_s(5)),
    );
    await h.press(LogicalKeyboardKey.arrowRight);
    await h.playFor(_ms(2250));
    expect(h.tools.position, _s(130));
    await h.press(LogicalKeyboardKey.arrowRight);
    expect(h.backend.seeks, [_s(130), _s(140)]);
    // The first target is reached on the way and plays on for a while.
    await h.playFor(_s(4));
    expect(h.backend.value.position, greaterThan(_s(130)));
    expect(h.tools.position, _s(140));
    await h.playFor(_s(2));
    expect(h.tools.position, h.backend.value.position);
    expect(h.tools.position, greaterThanOrEqualTo(_s(140)));
  });

  testWidgets('only the latest target waits for a running command', (
    tester,
  ) async {
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.desktop,
      position: _s(120),
      seekBehavior: SeekBehavior.after(_s(1), accept: _s(1)),
    );
    for (var i = 0; i < 20; i++) {
      await h.press(LogicalKeyboardKey.arrowRight);
    }
    expect(h.tools.position, _s(320));
    await tester.pump(_s(3));
    expect(h.backend.seeks, [_s(130), _s(320)]);
    expect(h.backend.maxInFlight, 1);
    expect(h.tools.position, _s(320));
  });

  testWidgets('a lost command stops blocking later keys', (tester) async {
    final h = await ControllerHarness.open(
      tester,
      position: _s(120),
      seekBehavior: SeekBehavior.silent(accept: _s(60)),
    );
    unawaited(h.tools.seekAbsolute(_s(130)));
    unawaited(h.tools.seekAbsolute(_s(140)));
    h.backend.seekBehavior = SeekBehavior.after(_ms(100));
    await tester.pump(_s(11));
    expect(h.backend.seeks, [_s(130), _s(140)]);
    expect(h.tools.position, _s(140));
    // The first command completes at last; nothing changes.
    await tester.pump(_s(60));
    expect(h.tools.position, _s(140));
  });

  group('failure', () {
    testWidgets('keys keep working and playback goes on', (tester) async {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        position: _s(120),
        seekBehavior: SeekBehavior.fails(TimeoutException('offline')),
      );
      await h.press(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(h.page.controller.state.error, isNull);
      expect(h.backend.value.status, PlaybackStatus.playing);
      expect(h.tools.position, _s(120));
      await h.playFor(_s(2));
      expect(h.tools.position, _s(122));
      h.backend.seekBehavior = const SeekBehavior.after(Duration.zero);
      await h.press(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(h.backend.seeks, [_s(130), _s(132)]);
      expect(h.tools.position, _s(132));
    });

    testWidgets('does not matter once a newer target waits', (tester) async {
      final h = await ControllerHarness.open(tester, position: _s(120));
      h.backend.nextSeeks.add(
        SeekBehavior.fails(StateError('x'), accept: _s(1)),
      );
      unawaited(h.tools.seekAbsolute(_s(130)));
      unawaited(h.tools.seekAbsolute(_s(140)));
      await tester.pump(_s(1));
      expect(h.backend.seeks, [_s(130), _s(140)]);
      expect(h.tools.position, _s(140));
      expect(h.controller.state.error, isNull);
    });

    testWidgets('of the media still is an error', (tester) async {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        position: _s(120),
        seekBehavior: const SeekBehavior.silent(),
      );
      await h.press(LogicalKeyboardKey.arrowRight);
      h.backend.report(status: PlaybackStatus.error, position: Duration.zero);
      await tester.pump();
      expect(h.page.controller.canControlMedia, isFalse);
      expect(h.page.controller.lastPlayablePosition, _s(120));
      await tester.pump(_s(20));
      expect(h.backend.seeks, [_s(130)]);
      await h.page.controller.command(() async => throw StateError('decoder'));
      expect(h.page.controller.state.error, PlayerError.unsupportedFormat);
    });
  });

  group('other media', () {
    for (final accept in [Duration.zero, _s(3)]) {
      testWidgets('ignores a late report, command ${accept.inSeconds} s', (
        tester,
      ) async {
        final h = await ControllerHarness.open(tester, position: _s(120));
        h.backend.nextSeeks.add(
          SeekBehavior.after(_s(1), accept: accept, survivesMedia: true),
        );
        unawaited(h.tools.seekAbsolute(_s(130)));
        unawaited(h.tools.seekAbsolute(_s(140)));
        final before = h.backend.seeks.length;
        h.backend.startPosition = Duration.zero;
        await h.openNext();
        expect(h.tools.position, Duration.zero);
        await tester.pump(_s(1));
        expect(h.backend.value.position, _s(130));
        expect(h.tools.position, Duration.zero);
        expect(h.controller.lastPlayablePosition, Duration.zero);
        h.backend.report(position: _s(1));
        expect(h.tools.position, _s(1));
        // The queued target of the old media is never submitted.
        await tester.pump(_s(5));
        expect(h.backend.seeks, hasLength(before));
        unawaited(h.tools.seekAbsolute(_s(20)));
        await tester.pump();
        expect(h.tools.position, _s(20));
      });
    }

    testWidgets('ignores the failure of an old command', (tester) async {
      final h = await ControllerHarness.open(tester, position: _s(120));
      h.backend.nextSeeks.add(
        SeekBehavior.fails(StateError('x'), accept: _s(1)),
      );
      unawaited(h.tools.seekAbsolute(_s(130)));
      h.backend.startPosition = Duration.zero;
      await h.openNext();
      unawaited(h.tools.seekAbsolute(_s(50)));
      await tester.pump(_s(2));
      expect(h.tools.position, _s(50));
      expect(h.controller.state.error, isNull);
    });
  });

  testWidgets('stop and leaving the page drop targets and timers', (
    tester,
  ) async {
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.desktop,
      position: _s(120),
      seekBehavior: SeekBehavior.silent(accept: _s(1)),
    );
    await h.press(LogicalKeyboardKey.arrowRight);
    await h.press(LogicalKeyboardKey.arrowRight);
    await h.page.stopPlayback();
    await tester.pump(_s(20));
    expect(h.backend.seeks, [_s(130)]);
    expect(h.tools.position, Duration.zero);

    await h.openNext();
    await h.press(LogicalKeyboardKey.arrowRight);
    await tester.pumpWidget(const SizedBox());
    // The test framework fails on any timer left after this.
  });

  group('kept behaviour', () {
    testWidgets('a paused target waits for playback', (tester) async {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        position: _s(120),
        seekBehavior: const SeekBehavior.silent(),
      );
      await h.press(LogicalKeyboardKey.space);
      await h.press(LogicalKeyboardKey.arrowRight);
      await tester.pump(_s(60));
      await h.press(LogicalKeyboardKey.arrowRight);
      expect(h.backend.seeks, [_s(130), _s(140)]);
      await tester.pump(_s(60));
      expect(h.tools.position, _s(140));
      expect(h.backend.value.status, PlaybackStatus.paused);
      await h.press(LogicalKeyboardKey.space);
      await tester.pump(_ms(500));
      expect(h.tools.position, _s(140));
      h.backend.report(position: _s(140.2));
      expect(h.tools.position, _s(140.2));
      await tester.pump(_s(1));
    });

    testWidgets('jumps after the end restart once and continue there', (
      tester,
    ) async {
      final h = await ControllerHarness.open(tester, position: _s(598));
      h.backend.report(status: PlaybackStatus.ended, position: _s(600));
      final plays = h.log.of(InteractionEvent.play).length;
      h.backend.seekBehavior = SeekBehavior.after(_s(1));
      unawaited(h.tools.seekAbsolute(_s(590)));
      unawaited(h.tools.seekAbsolute(_s(580)));
      await tester.pump();
      expect(h.log.of(InteractionEvent.play), hasLength(plays + 1));
      await h.playFor(_ms(750));
      expect(h.tools.position, _s(580));
      await h.playFor(_ms(500));
      expect(h.backend.seeks.last, _s(580));
      expect(h.tools.position, h.backend.value.position);
      expect(h.tools.position, greaterThanOrEqualTo(_s(580)));
      expect(h.backend.maxInFlight, 1);
    });

    testWidgets('media that cannot seek ignores targets', (tester) async {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        position: _s(120),
        duration: Duration.zero,
      );
      await h.press(LogicalKeyboardKey.arrowRight);
      await h.tools.seekAbsolute(_s(130));
      expect(h.backend.seeks, isEmpty);
      expect(h.tools.position, _s(120));
    });

    testWidgets('the A-B loop jumps once per round', (tester) async {
      final h = await ControllerHarness.open(tester, position: _s(100));
      h.tools.advanceAb();
      h.backend.report(position: _s(110));
      h.tools.advanceAb();
      h.backend.seekBehavior = SeekBehavior.after(_s(3));
      h.backend.report(position: _s(110.2));
      await h.playFor(_ms(2750));
      expect(h.backend.seeks, [_s(100)]);
      await h.playFor(_s(9));
      expect(h.backend.seeks, [_s(100)]);
      await h.playFor(_s(3));
      expect(h.backend.seeks, [_s(100), _s(100)]);
      await tester.pump(_s(4));
    });

    testWidgets('a failing A-B jump is not repeated on every report', (
      tester,
    ) async {
      final h = await ControllerHarness.open(tester, position: _s(100));
      h.tools.advanceAb();
      h.backend.report(position: _s(110));
      h.tools.advanceAb();
      h.backend.seekBehavior = SeekBehavior.fails(StateError('x'));
      await h.playFor(_s(4));
      expect(h.backend.seeks, hasLength(1));
      h.backend.seekBehavior = const SeekBehavior.after(Duration.zero);
      await h.playFor(_s(2));
      expect(h.backend.seeks, hasLength(2));
      expect(h.tools.position, lessThan(_s(103)));
    });
  });
}
