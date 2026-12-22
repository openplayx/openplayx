import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/playback/controllers/playback_history.dart';
import 'package:openplayx/capabilities/playback/models/seek_status.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../support/player_harness.dart';
import 'player_page_test.dart' show FakeBackend;

const _s120 = Duration(seconds: 120);
const _s130 = Duration(seconds: 130);
const _second = Duration(seconds: 1);

void main() {
  testWidgets('follows a seek from submission to confirmation', (tester) async {
    final h = await ControllerHarness.open(
      tester,
      position: _s120,
      seekBehavior: const SeekBehavior.after(
        Duration(seconds: 2),
        accept: _second,
      ),
    );
    final phases = <SeekPhase>[];
    h.tools.addListener(() => phases.add(h.tools.seekStatus.phase));
    unawaited(h.tools.seekAbsolute(_s130));
    expect(h.tools.seekStatus.waiting, isTrue);
    expect(h.tools.seekStatus.target, _s130);
    expect(h.tools.confirmedPosition, _s120);
    await tester.pump(_second);
    expect(h.tools.confirmedPosition, _s120);
    await tester.pump(_second);
    expect(phases, [
      SeekPhase.submitting,
      SeekPhase.confirming,
      SeekPhase.idle,
    ]);
    expect(h.tools.confirmedPosition, _s130);
    expect(h.tools.seekStatus, const SeekStatus.idle());
  });

  testWidgets('a target at the current position is confirmed', (tester) async {
    final h = await ControllerHarness.open(tester, position: _s120);
    h.backend.seekBehavior = const SeekBehavior.silent(accept: _second);
    unawaited(h.tools.seekAbsolute(_s120));
    h.backend.report(position: _s120);
    expect(h.tools.seekStatus.phase, SeekPhase.submitting);
    await tester.pump(_second);
    expect(h.tools.seekStatus, const SeekStatus.idle());
  });

  testWidgets('a failed target can be retried until it works', (tester) async {
    final h = await ControllerHarness.open(tester, position: _s120);
    h.backend.seekBehavior = SeekBehavior.fails(StateError('offline'));
    unawaited(h.tools.seekAbsolute(_s130));
    for (var i = 0; i < 2; i++) {
      await tester.pump();
      expect(h.tools.seekStatus, const SeekStatus(SeekPhase.failed, _s130));
      expect(h.tools.position, _s120);
      if (i == 0) unawaited(h.tools.retrySeek());
    }
    h.backend.seekBehavior = const SeekBehavior.after(_second);
    unawaited(h.tools.retrySeek());
    expect(h.tools.position, _s130);
    await tester.pump(_second);
    expect(h.tools.seekStatus, const SeekStatus.idle());
    expect(h.backend.seeks, [_s130, _s130, _s130]);
    await h.tools.retrySeek();
    expect(h.backend.seeks, hasLength(3));
  });

  testWidgets('a target that timed out may still be reached', (tester) async {
    final h = await ControllerHarness.open(
      tester,
      position: _s120,
      seekBehavior: const SeekBehavior.silent(),
    );
    unawaited(h.tools.seekAbsolute(_s130));
    await tester.pump(h.tools.seekTimeout);
    expect(h.tools.seekStatus, const SeekStatus(SeekPhase.timedOut, _s130));
    expect(h.tools.seekStatus.canRetry, isTrue);
    expect(h.tools.position, _s120);
    expect(h.controller.state.error, isNull);
    // No timer runs on after the timeout.
    await tester.pump(h.tools.seekTimeout * 3);
    expect(h.tools.seekStatus.phase, SeekPhase.timedOut);
    h.backend.report(position: _s130);
    expect(h.tools.seekStatus, const SeekStatus.idle());
    expect(h.tools.position, _s130);
  });

  testWidgets('only playback times an accepted target', (tester) async {
    final h = await ControllerHarness.open(
      tester,
      position: _s120,
      seekBehavior: const SeekBehavior.silent(),
    );
    unawaited(h.tools.seekAbsolute(_s130));
    await tester.pump();
    await h.backend.pause();
    await tester.pump(h.tools.seekTimeout * 2);
    expect(h.tools.seekStatus.phase, SeekPhase.confirming);
    await h.backend.play();
    await tester.pump(h.tools.seekTimeout);
    expect(h.tools.seekStatus.phase, SeekPhase.timedOut);
  });

  testWidgets('other media, stop and media errors reset it', (tester) async {
    final h = await ControllerHarness.open(
      tester,
      position: _s120,
      seekBehavior: const SeekBehavior.silent(),
    );
    for (final reset in <Future<void> Function()>[
      h.openNext,
      () => h.controller.stopMedia(restoreDisplay: () async {}),
      () async {
        await h.openNext();
        unawaited(h.tools.seekAbsolute(_s130));
        h.backend.report(status: PlaybackStatus.error);
      },
    ]) {
      unawaited(h.tools.seekAbsolute(_s130));
      expect(h.tools.seekStatus.waiting, isTrue);
      await reset();
      expect(h.tools.seekStatus, const SeekStatus.idle());
      await tester.pump(h.tools.seekTimeout * 2);
      expect(h.tools.seekStatus, const SeekStatus.idle());
      if (h.backend.value.status == PlaybackStatus.idle) await h.openNext();
    }
  });

  group('resume', () {
    testWidgets('shares the seek path with keys', (tester) async {
      final h = await ControllerHarness.open(
        tester,
        seekBehavior: const SeekBehavior.after(_second, accept: _second),
      );
      h.controller.beginMedia('next', retryPosition: _s120);
      await h.controller.openSelection(
        SourceSelection(
          'next',
          PlayableStream(Uri.https('media.example.test', '/next')),
        ),
      );
      expect(h.tools.position, _s120);
      expect(h.controller.lastPlayablePosition, _s120);
      unawaited(h.tools.seekAbsolute(_s130));
      await tester.pump(_second);
      await tester.pump(_second);
      expect(h.backend.seeks, [_s120, _s130]);
      expect(h.backend.maxInFlight, 1);
      expect(h.tools.position, _s130);
    });

    test('keeps the saved position until it is reached', () async {
      final library = LibraryService(sqlite3.openInMemory(), startSync: false);
      addTearDown(library.close);
      const ref = ResourceRef('s', '/resume.mp4');
      final id = library.register(
        const SourceEntry(ref, 'resume.mp4', isFolder: false),
      );
      final resource = library.resources(id).first['id'] as String;
      const length = Duration(minutes: 60);
      library.saveProgress(
        resource,
        library.beginSession(resource),
        _s120,
        length,
      );
      final backend = FakeBackend();
      addTearDown(backend.dispose);
      final reached = Completer<bool>();
      var position = Duration.zero;
      final history = PlaybackHistory(
        backend: backend,
        attempt: (_) async => fail('the shared seek path is used'),
        onSaveFailed: () {},
        onTitle: (_) {},
        onTracked: () {},
        seek: (target) {
          expect(target, _s120);
          return reached.future;
        },
        position: () => position,
        library: library,
      );
      addTearDown(history.dispose);
      await history.track(ref, 'resume.mp4');
      backend.value = const PlayerSnapshot(
        status: PlaybackStatus.playing,
        duration: length,
        canSeek: true,
      );
      expect(history.onPlayback(backend.value), isTrue);
      history.checkpoint(force: true);
      int saved() => library.checkpoint(resource)!['position'] as int;
      expect(saved(), _s120.inMilliseconds);
      // The confirmed position is saved, not the raw report.
      position = _s130;
      reached.complete(true);
      for (var i = 0; i < 50 && saved() == _s120.inMilliseconds; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      expect(saved(), _s130.inMilliseconds);
    });
  });
}
