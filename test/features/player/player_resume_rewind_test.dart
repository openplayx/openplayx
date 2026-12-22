import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/playback/controllers/playback_history.dart';
import 'package:openplayx/capabilities/playback/models/seek_status.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/sync/sync_store.dart';
import 'package:openplayx/presentation/player/state/player_prefs.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../data/sync/account_sync_test.dart' as sync_test;
import '../../support/player_harness.dart';
import '../../support/series_library.dart';
import 'player_page_test.dart' show FakeBackend;

Duration _s(num seconds) => Duration(milliseconds: (seconds * 1000).round());
PlayerPrefs _rewind(int seconds) => PlayerPrefs(resumeRewind: _s(seconds));

/// The page over a library whose episodes have a watch history.
class _Player {
  _Player(this.h, this.service);
  final PlayerHarness h;
  final LibraryService service;

  /// What the server of the media was told.
  final reports = <Duration>[];

  static Future<_Player> open(
    WidgetTester tester, {
    int? saved = 120,
    int rewind = 5,
    bool completed = false,
    int duration = 600,
    AppInteraction interaction = AppInteraction.tv,
  }) async {
    final service = SeriesLibrary.season(3).service;
    addTearDown(service.close);
    late final _Player player;
    final h = await PlayerHarness.open(
      tester,
      interaction,
      duration: _s(duration),
      prefs: _rewind(rewind),
      library: service,
      selectMedia: (
        ref,
        name, {
        entry,
        startFromBeginning = false,
        wanted,
      }) async => player.selection(startFromBeginning: startFromBeginning),
    );
    player = _Player(h, service);
    if (saved != null) player.watched(saved, completed: completed);
    return player;
  }

  String resource(int episode) =>
      service.resourceFor(SeriesLibrary.ref(episode))!['id'] as String;

  void watched(int seconds, {int episode = 1, bool completed = false}) {
    final id = resource(episode);
    service.saveProgress(
      id,
      service.beginSession(id),
      _s(seconds),
      _s(600),
      completed: completed,
    );
  }

  /// Seconds in the history.
  double? saved([int episode = 1]) =>
      switch (service.checkpoint(resource(episode))?['position']) {
        final int ms => ms / 1000,
        _ => null,
      };

  SourceSelection selection({
    int episode = 1,
    bool startFromBeginning = false,
    Future<PlayableStream> Function()? fallback,
  }) => SourceSelection(
    'e$episode',
    PlayableStream(
      Uri.https('media.example.test', '/e$episode'),
      fallback: fallback,
      progress: (position, _, {paused = false, completed = false}) async =>
          reports.add(position),
    ),
    ref: SeriesLibrary.ref(episode),
    startFromBeginning: startFromBeginning,
  );

  Future<void> play([SourceSelection? selection]) async {
    h.backend.seeks.clear();
    await h.page.playSelection(selection ?? this.selection());
    await settle();
  }

  /// Lets the library, which is real, catch up.
  Future<void> settle() async {
    for (var i = 0; i < 5; i++) {
      await h.tester.runAsync(() => Future<void>.delayed(_s(.005)));
      await h.tester.pump(_s(.02));
    }
  }

  Future<void> close() async {
    expect(await h.page.stopPlayback(), isTrue);
    await settle();
  }

  List<Duration> get seeks => h.backend.seeks;

  Future<void> end() async {
    await h.tester.pumpWidget(const SizedBox());
    await h.tester.pumpAndSettle();
  }
}

void main() {
  for (final interaction in AppInteraction.values) {
    testWidgets('${interaction.name}: history resumes earlier, once', (
      tester,
    ) async {
      final p = await _Player.open(tester, interaction: interaction);
      await p.play();
      expect(p.seeks, [_s(115)]);
      expect(p.h.tools.position, _s(115));
      // A pause, playing on, a repeated Play and buffering.
      for (var i = 0; i < 2; i++) {
        await p.h.backend.pause();
        await tester.pump(_s(3));
        await p.h.backend.play();
        await p.h.backend.play();
        p.h.backend.report(isBuffering: true);
        await tester.pump(_s(3));
        p.h.backend.report(isBuffering: false);
        await p.h.playFor(_s(1));
      }
      expect(p.seeks, [_s(115)]);
      expect(p.h.tools.position, _s(117));
      await p.end();
    });
  }

  for (final (saved, rewind, target) in [
    (120, 0, 120),
    (120, 5, 115),
    (120, 10, 110),
    (3, 0, 3),
    (3, 5, 0),
    (5, 5, 0),
    (598, 5, 593),
    // Where the history already started over.
    (600, 5, 0),
  ]) {
    testWidgets('$saved s less $rewind s resumes at $target s', (tester) async {
      final p = await _Player.open(tester, saved: saved, rewind: rewind);
      await p.play();
      expect(p.seeks, [_s(target)]);
      await p.end();
    });
  }

  testWidgets('nothing to resume, nothing to rewind', (tester) async {
    final p = await _Player.open(tester, saved: null);
    await p.play();
    expect(p.seeks, isEmpty);
    p.watched(120);
    await p.play(p.selection(startFromBeginning: true));
    expect(p.seeks, isEmpty);
    p.watched(120, completed: true);
    await p.play();
    expect(p.seeks, isEmpty);
    await p.end();
  });

  testWidgets('without a length nothing is sought and the history stays', (
    tester,
  ) async {
    final p = await _Player.open(tester, duration: 0);
    await p.play();
    await p.h.playFor(_s(10));
    expect(p.seeks, isEmpty);
    await p.close();
    expect(p.saved(), 120);
    await p.end();
  });

  group('history', () {
    testWidgets('stays when the title is opened and left again', (
      tester,
    ) async {
      for (final rewind in [5, 10]) {
        final p = await _Player.open(tester, rewind: rewind);
        for (var i = 0; i < 4; i++) {
          await p.play();
          expect(p.seeks, [_s(120 - rewind)]);
          await p.h.playFor(_s(i));
          await p.h.backend.pause();
          await p.settle();
          expect(p.saved(), 120);
          await p.close();
          expect(p.saved(), 120);
        }
        // The server of the media keeps it too.
        expect(p.reports, isNotEmpty);
        expect(p.reports.toSet(), {_s(120)});
        await p.end();
      }
    });

    testWidgets('of less than the rewind stays too', (tester) async {
      final p = await _Player.open(tester, saved: 3);
      for (var i = 0; i < 3; i++) {
        await p.play();
        expect(p.seeks, [Duration.zero]);
        await p.h.playFor(_s(1));
        await p.close();
        expect(p.saved(), 3);
      }
      await p.end();
    });

    testWidgets('stays when the engine lands on an earlier picture', (
      tester,
    ) async {
      final p = await _Player.open(tester);
      p.h.backend.seekBehavior = const SeekBehavior.silent();
      await p.play();
      p.h.backend.report(position: _s(108));
      await p.settle();
      expect(p.h.tools.position, _s(108));
      await p.close();
      expect(p.saved(), 120);
      await p.end();
    });

    testWidgets('goes on where the new part starts', (tester) async {
      final p = await _Player.open(tester);
      await p.play();
      await p.h.playFor(_s(7));
      await p.close();
      expect(p.saved(), 122);
      await p.play();
      expect(p.seeks, [_s(117)]);
      await p.end();
    });

    testWidgets('follows a seek of the viewer, also within the rewind', (
      tester,
    ) async {
      final p = await _Player.open(tester, rewind: 10);
      for (final (saved, target) in [(120, 113), (120, 40), (120, 300)]) {
        p.watched(saved);
        await p.play();
        await p.h.tools.seekAbsolute(_s(target));
        await p.settle();
        expect(p.seeks, [_s(110), _s(target)]);
        await p.h.backend.pause();
        await p.close();
        expect(p.saved(), target);
      }
      p.watched(8);
      await p.play();
      await p.h.playFor(_s(2));
      await p.h.tools.stopToStart(seekable: true);
      await p.close();
      expect(p.saved(), 0);
      await p.end();
    });

    testWidgets('off: follows playback from the first moment', (tester) async {
      final p = await _Player.open(tester, rewind: 0);
      await p.play();
      await p.h.playFor(_s(1));
      await p.close();
      expect(p.saved(), 121);
      await p.end();
    });
  });

  group('unfinished resume', () {
    testWidgets('a seek of the viewer wins', (tester) async {
      final p = await _Player.open(tester);
      p.h.backend.seekBehavior = SeekBehavior.after(_s(2), accept: _s(1));
      await p.play();
      unawaited(p.h.tools.seekAbsolute(_s(118)));
      await tester.pump(_s(1));
      await tester.pump(_s(3));
      await p.settle();
      expect(p.seeks, [_s(115), _s(118)]);
      expect(p.h.tools.seekStatus, const SeekStatus.idle());
      await p.h.backend.pause();
      await p.close();
      expect(p.saved(), 118);
      await p.end();
    });

    testWidgets('leaving keeps the history', (tester) async {
      final p = await _Player.open(tester);
      p.h.backend.seekBehavior = const SeekBehavior.silent();
      await p.play();
      expect(p.seeks, [_s(115)]);
      await p.h.playFor(_s(1));
      await p.close();
      expect(p.saved(), 120);
      await p.end();
    });

    for (final rewind in [0, 5]) {
      testWidgets('leaving keeps it while the engine stops, less $rewind s', (
        tester,
      ) async {
        final p = await _Player.open(tester, rewind: rewind);
        p.h.backend
          ..seekBehavior = const SeekBehavior.silent()
          ..stopTime = _s(.05);
        await p.play();
        expect(p.seeks, [_s(120 - rewind)]);
        final stopped = p.h.page.stopPlayback();
        await p.settle();
        expect(await stopped, isTrue);
        await p.settle();
        expect(p.saved(), 120);
        await p.end();
      });
    }

    for (final paused in [true, false]) {
      testWidgets('leaving with a late seek keeps the position, '
          '${paused ? 'paused' : 'playing'}', (tester) async {
        final p = await _Player.open(tester, rewind: 0);
        await p.play();
        if (paused) await p.h.backend.pause();
        await p.settle();
        expect(p.h.tools.confirmedPosition, _s(120));
        p.h.backend
          ..seekBehavior = SeekBehavior.after(_s(.05))
          ..stopTime = _s(.1);
        unawaited(p.h.tools.seekAbsolute(_s(300)));
        final stopped = p.h.page.stopPlayback();
        await p.settle();
        expect(await stopped, isTrue);
        await p.settle();
        expect(p.saved(), 120);
        expect(p.reports, everyElement(_s(120)));
        await p.end();
      });
    }

    testWidgets('a stop that fails goes on saving', (tester) async {
      final p = await _Player.open(tester);
      p.h.backend
        ..seekBehavior = const SeekBehavior.silent()
        ..stopError = StateError('busy');
      await p.play();
      expect(await p.h.page.stopPlayback(), isFalse);
      await p.settle();
      expect(p.saved(), 120);
      p.h.backend.report(position: _s(130));
      await p.h.backend.pause();
      await p.settle();
      expect(p.saved(), 130);
      p.h.backend.stopError = null;
      await p.end();
    });

    testWidgets('failed or timed out, the real position is saved', (
      tester,
    ) async {
      for (final behavior in [
        SeekBehavior.fails(StateError('offline')),
        const SeekBehavior.silent(),
      ]) {
        final p = await _Player.open(tester);
        p.h.backend.seekBehavior = behavior;
        await p.play();
        await p.h.playFor(p.h.tools.seekTimeout + _s(5));
        expect(p.h.tools.seekStatus.target, _s(115));
        expect(p.h.tools.seekStatus.canRetry, isTrue);
        final at = p.h.tools.confirmedPosition;
        await p.close();
        expect(_s(p.saved()!), at);
        await p.end();
      }
    });
  });

  testWidgets('a retry goes on where playback failed', (tester) async {
    final p = await _Player.open(tester);
    await p.play();
    await p.h.playFor(_s(60));
    p.h.backend.report(status: PlaybackStatus.error);
    await p.settle();
    p.seeks.clear();
    await tester.tap(find.byKey(const ValueKey('player-retry')));
    await p.settle();
    expect(p.seeks, [_s(175)]);
    await p.end();
  });

  testWidgets('a recovered stream is not rewound again', (tester) async {
    final p = await _Player.open(tester);
    await p.play(
      p.selection(fallback: () async => p.selection(episode: 2).stream),
    );
    await p.h.playFor(_s(60));
    p.h.backend.report(status: PlaybackStatus.error);
    await p.settle();
    expect(p.h.backend.opened.last.path, '/e2');
    expect(p.seeks, [_s(115)]);
    await p.end();
  });

  testWidgets('a seek after the end goes where it was asked to', (
    tester,
  ) async {
    final p = await _Player.open(tester);
    await p.play();
    p.h.backend.report(status: PlaybackStatus.ended, position: _s(600));
    await p.settle();
    unawaited(p.h.tools.seekAbsolute(_s(300)));
    await p.settle();
    expect(p.seeks, [_s(115), _s(300)]);
    await p.end();
  });

  testWidgets('every title resumes from its own history', (tester) async {
    final p = await _Player.open(tester);
    p.watched(200, episode: 2);
    await p.play();
    expect(p.seeks, [_s(115)]);
    await p.play(p.selection(episode: 2));
    expect(p.seeks, [_s(195)]);
    await p.play(p.selection(episode: 3));
    expect(p.seeks, isEmpty);
    expect(p.saved(), 120);
    expect(p.saved(2), 200);
    await p.end();
  });

  testWidgets('a changed setting applies to the next title', (tester) async {
    final p = await _Player.open(tester);
    await p.play();
    await p.h.setPrefs(_rewind(10));
    await p.settle();
    await p.h.playFor(_s(1));
    expect(p.seeks, [_s(115)]);
    await p.play();
    expect(p.seeks, [_s(110)]);
    await p.h.setPrefs(const PlayerPrefs());
    await p.play();
    expect(p.seeks, [_s(120)]);
    await p.end();
  });

  testWidgets('a skip out of the rewound part is a seek like others', (
    tester,
  ) async {
    final p = await _Player.open(tester, interaction: AppInteraction.desktop);
    await p.play();
    await p.h.press(LogicalKeyboardKey.arrowRight);
    await p.settle();
    expect(p.seeks, [_s(115), _s(125)]);
    await p.close();
    expect(p.saved(), 125);
    await p.end();
  });

  test('the shared position of a Space is rewound the same way', () async {
    final configuration = sqlite3.openInMemory();
    ConfigurationDatabase.initialize(configuration);
    sync_test.session(configuration, 'a');
    final library = LibraryService(
      sqlite3.openInMemory(),
      configuration: configuration,
      startSync: false,
    );
    addTearDown(() {
      library.close();
      configuration.close();
    });
    const ref = ResourceRef('s', '/shared.mp4');
    final media = library.register(
      const SourceEntry(ref, 'shared.mp4', isFolder: false),
    );
    final local = library.resources(media).first['id'] as String;
    SyncStore(configuration)
      ..put('a', 'meta', 'consent', {'enabled': true})
      ..put('a', 'resource_binding', local, {
        'local_id': local,
        'media_id': media,
        'resource_uid': sync_test.resource,
      })
      ..put(
        'a',
        'progress',
        sync_test.resource,
        sync_test.progress(version: 1, position: 60000),
      );
    final backend = FakeBackend();
    addTearDown(backend.dispose);
    final history = PlaybackHistory(
      backend: backend,
      attempt: (action) async {
        await action();
        return true;
      },
      onSaveFailed: () => fail('not saved'),
      onTitle: (_) {},
      onTracked: () {},
      resumeRewind: () => _s(5),
      library: library,
    );
    addTearDown(history.dispose);
    await history.track(ref, 'shared.mp4');
    backend.value = PlayerSnapshot(
      status: PlaybackStatus.playing,
      duration: _s(100),
      canSeek: true,
    );
    expect(history.onPlayback(backend.value), isTrue);
    expect(backend.seeks, [_s(55)]);
  });
}
