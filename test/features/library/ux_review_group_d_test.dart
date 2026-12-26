import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/playback/controllers/playback_history.dart';
import 'package:openplayx/capabilities/playback/playback_launcher.dart';
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/files/local_media_picker.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/library/home_page.dart';
import 'package:openplayx/presentation/library/library_browse_page.dart';
import 'package:openplayx/presentation/library/library_search_page.dart';
import 'package:openplayx/presentation/library/media_detail_page.dart';
import 'package:openplayx/presentation/library/media_tiles.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/widgets/player_widgets.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_action.dart';
import 'package:openplayx/presentation/shared/components/surfaces/media_canvas.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';
import '../../support/fake_sources.dart';
import '../../support/library_test_helpers.dart';
import '../player/player_page_test.dart' show FakeBackend;

class _TrackBackend extends FakeBackend {
  _TrackBackend({
    this.audioTracks = const [],
    this.subtitleTracks = const [],
  });

  final List<PlayerAudioTrack> audioTracks;
  final List<PlayerSubtitleTrack> subtitleTracks;
  int audioListCalls = 0;
  int subtitleListCalls = 0;

  @override
  Future<List<PlayerAudioTrack>> getAudioTracks() async {
    audioListCalls++;
    return audioTracks;
  }

  @override
  Future<List<PlayerSubtitleTrack>> getSubtitleTracks() async {
    subtitleListCalls++;
    return subtitleTracks;
  }
}

void main() {
  group('06-01.1-子1: HomePage shared sync failure offline local fallback', () {
    testWidgets(
      'offers continue local when onOpenFile is provided and shows offline local empty state without leaving space',
      (tester) async {
        final library = LibraryService(sqlite3.openInMemory(), startSync: false);
        final sources = Sources();
        addTearDown(() async {
          await tester.pumpWidget(const SizedBox());
          SpaceModel.debugDisplayOverride.value = const {};
          await sources.dispose();
          library.close();
        });

        SpaceModel.debugDisplayOverride.value = const {
          'usesSpaceSession': true,
          'spaceAdmin': false,
          'error': 'sync_unavailable',
        };

        var openedFile = 0;
        var wentBack = 0;
        await tester.pumpWidget(
          TestApp(
            home: HomePage(
              sources: sources,
              service: library,
              onPlay: (_) {},
              onResume: (_) {},
              onOpenFile: () => openedFile++,
              onBackToWelcome: () => wentBack++,
            ),
          ),
        );
        await tester.pumpAndSettle();

        final l = AppLocalizations.of(tester.element(find.byType(HomePage)));
        expect(find.byKey(const ValueKey('sync-continue-local')), findsOneWidget);
        expect(find.text(l.syncContinueLocal), findsOneWidget);

        await tester.tap(find.byKey(const ValueKey('sync-continue-local')));
        await tester.pumpAndSettle();

        // Still in space session, never cleared/left.
        expect(library.space.usesSpaceSession, isTrue);
        expect(wentBack, 0);
        // Offline local empty state message and Open File button shown.
        expect(find.text(l.homeSyncOfflineLocalEmpty), findsOneWidget);
        final openBtn = find.byKey(const ValueKey('home-open-local-file'));
        expect(openBtn, findsOneWidget);
        expect(find.text(l.openFile), findsOneWidget);

        await tester.tap(openBtn);
        await tester.pumpAndSettle();
        expect(openedFile, 1);
      },
    );

    testWidgets(
      'falls back to back-to-welcome when neither local media nor onOpenFile exists',
      (tester) async {
        final library = LibraryService(sqlite3.openInMemory(), startSync: false);
        final sources = Sources();
        addTearDown(() async {
          await tester.pumpWidget(const SizedBox());
          SpaceModel.debugDisplayOverride.value = const {};
          await sources.dispose();
          library.close();
        });

        SpaceModel.debugDisplayOverride.value = const {
          'usesSpaceSession': true,
          'error': 'sync_unavailable',
        };

        await tester.pumpWidget(
          TestApp(
            home: HomePage(
              sources: sources,
              service: library,
              onPlay: (_) {},
              onResume: (_) {},
              onBackToWelcome: () {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byKey(const ValueKey('sync-continue-local')), findsNothing);
        expect(find.byKey(const ValueKey('sync-back-to-welcome')), findsOneWidget);
      },
    );
  });

  group('06-02.1-子1: LibrarySearchPage clear button and empty state', () {
    testWidgets(
      'shows clear icon when input has text and actionable empty state on no results',
      (tester) async {
        final library = LibraryService(sqlite3.openInMemory(), startSync: false);
        final sources = Sources();
        addTearDown(() async {
          await tester.pumpWidget(const SizedBox());
          await sources.dispose();
          library.close();
        });

        for (final name in ['Alpha', 'Beta']) {
          final id = library.register(
            SourceEntry(ResourceRef('s', '/$name.mp4'), name, isFolder: false),
          );
          addToLibrary(library, id);
        }

        await tester.pumpWidget(
          TestApp(
            home: MediaCanvas(
              child: LibrarySearchPage(
                service: library,
                sources: sources,
                onPlay: (_) {},
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final l = AppLocalizations.of(
          tester.element(find.byType(LibrarySearchPage)),
        );
        final input = find.byKey(const ValueKey('library-search-input'));
        final clearIcon = find.byKey(const ValueKey('library-search-clear'));
        final emptyClear = find.byKey(
          const ValueKey('library-search-empty-clear'),
        );

        expect(find.byType(LibraryBrowseView), findsOneWidget);
        expect(clearIcon, findsNothing);

        // Enter non-matching search query.
        await tester.enterText(input, 'NoSuchMovie');
        await tester.pump();
        expect(clearIcon, findsOneWidget);

        await tester.pump(const Duration(milliseconds: 250));
        await tester.pumpAndSettle();

        expect(find.byType(LibraryPosterTile), findsNothing);
        expect(find.text(l.aiNoResults), findsOneWidget);
        expect(find.text(l.librarySearchNoResultsHint), findsOneWidget);
        expect(emptyClear, findsOneWidget);

        // Tap clear button in empty state.
        await tester.tap(emptyClear);
        await tester.pumpAndSettle();

        expect(find.byType(LibraryBrowseView), findsOneWidget);
        expect(clearIcon, findsNothing);

        // Enter matching query and clear via input trailing clear button.
        await tester.enterText(input, 'Alpha');
        await tester.pump(const Duration(milliseconds: 250));
        await tester.pumpAndSettle();
        expect(find.byType(LibraryPosterTile), findsOneWidget);
        expect(clearIcon, findsOneWidget);

        await tester.tap(clearIcon);
        await tester.pumpAndSettle();
        expect(find.byType(LibraryBrowseView), findsOneWidget);
        expect(clearIcon, findsNothing);
      },
    );
  });

  group('06-03.1-子1: Play from beginning', () {
    String seedMovie(
      LibraryService library, {
      List<String> files = const ['/movie.mkv'],
      Duration? position,
      Duration duration = const Duration(minutes: 100),
    }) {
      late String firstId;
      for (final (index, file) in files.indexed) {
        final id = library.register(
          SourceEntry(
            ResourceRef('s', file),
            file.split('/').last,
            isFolder: false,
          ),
        );
        if (index == 0) firstId = id;
        addToLibrary(library, id);
        library.transaction(
          () => library.metadata.apply(
            id,
            const MetadataRecord(
              ref: MetadataRef('tmdb', MediaKind.movie, '42'),
              fields: {'kind': 'movie', 'title': 'Inception', 'year': 2010},
            ),
            sourceKey: 'tmdb',
            authority: 100,
            expectedRevision: 0,
            operationId: 'seed-inception-$index',
            select: true,
          ),
        );
      }
      if (position != null) {
        final resourceId = library.resources(firstId).first['id'] as String;
        final session = library.beginSession(resourceId);
        library.saveProgress(resourceId, session, position, duration);
      }
      return firstId;
    }

    testWidgets(
      'shows Play from beginning only when in progress, and routes primary vs restart callbacks',
      (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(900, 844);
        addTearDown(tester.view.reset);

        final library = LibraryService(sqlite3.openInMemory(), startSync: false);
        final sources = Sources();
        addTearDown(() async {
          await tester.pumpWidget(const SizedBox());
          await sources.dispose();
          library.close();
        });

        final id = seedMovie(library);
        var resumeCalls = 0;
        var restartCalls = 0;

        await tester.pumpWidget(
          TestApp(
            home: MediaDetailPage(
              service: library,
              sources: sources,
              artwork: ArtworkService(sources),
              media: {'id': id, 'title': 'Inception'},
              play: (_, _) async => resumeCalls++,
              playFromBeginning: (_, _) async => restartCalls++,
              resourceLabel: (_) => '',
            ),
          ),
        );
        await tester.pumpAndSettle();

        final restartKey = const ValueKey('media-detail-play-from-beginning');
        // Hidden when no in-progress watch history.
        expect(find.byKey(restartKey), findsNothing);

        // Record in-progress watch position and reopen detail page.
        final resourceId = library.resources(id).first['id'] as String;
        final session = library.beginSession(resourceId);
        library.saveProgress(
          resourceId,
          session,
          const Duration(minutes: 30),
          const Duration(minutes: 100),
        );
        await tester.pumpWidget(
          TestApp(
            home: MediaDetailPage(
              key: const ValueKey('detail-with-progress'),
              service: library,
              sources: sources,
              artwork: ArtworkService(sources),
              media: {'id': id, 'title': 'Inception'},
              play: (_, _) async => resumeCalls++,
              playFromBeginning: (_, _) async => restartCalls++,
              resourceLabel: (_) => '',
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byKey(restartKey), findsOneWidget);

        // Primary button still resumes.
        await tester.tap(find.byKey(const ValueKey('media-detail-play')));
        await tester.pumpAndSettle();
        expect(resumeCalls, 1);
        expect(restartCalls, 0);

        // Restart button invokes playFromBeginning.
        await tester.tap(find.byKey(restartKey));
        await tester.pumpAndSettle();
        expect(resumeCalls, 1);
        expect(restartCalls, 1);
      },
    );

    testWidgets(
      'cancelling version picker on Play from beginning does not play or alter progress',
      (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(900, 844);
        addTearDown(tester.view.reset);

        final library = LibraryService(sqlite3.openInMemory(), startSync: false);
        final sources = Sources();
        addTearDown(() async {
          await tester.pumpWidget(const SizedBox());
          await sources.dispose();
          library.close();
        });

        final id = seedMovie(
          library,
          files: const ['/Inception.1080p.mkv', '/Inception.2160p.mkv'],
          position: const Duration(minutes: 25),
        );
        final resourceId = library.resources(id).first['id'] as String;
        var calls = 0;

        await tester.pumpWidget(
          TestApp(
            home: MediaDetailPage(
              service: library,
              sources: sources,
              artwork: ArtworkService(sources),
              media: {'id': id, 'title': 'Inception'},
              play: (_, _) async => calls++,
              playFromBeginning: (_, _) async => calls++,
              resourceLabel: (_) => '',
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(
          find.byKey(const ValueKey('media-detail-play-from-beginning')),
        );
        await tester.pumpAndSettle();

        // Version picker dialog is shown; dismiss it with Escape.
        expect(find.byKey(const ValueKey('media-version-0')), findsOneWidget);
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();

        expect(calls, 0);
        expect(
          library.progressOf(resourceId)?.position,
          const Duration(minutes: 25),
        );
      },
    );

    testWidgets('TV detail page shows tv-detail-play-from-beginning when resuming', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(1280, 720);
      addTearDown(tester.view.reset);

      final library = LibraryService(sqlite3.openInMemory(), startSync: false);
      final sources = Sources();
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        await sources.dispose();
        library.close();
      });

      final id = seedMovie(library, position: const Duration(minutes: 20));
      var restartCalls = 0;

      await tester.pumpWidget(
        AppExperience(
          television: true,
          child: TestApp(
            home: MediaDetailPage(
              service: library,
              sources: sources,
              artwork: ArtworkService(sources),
              media: {'id': id, 'title': 'Inception'},
              play: (_, _) async {},
              playFromBeginning: (_, _) async => restartCalls++,
              resourceLabel: (_) => '',
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final restartBtn = find.byKey(
        const ValueKey('tv-detail-play-from-beginning'),
      );
      expect(restartBtn, findsOneWidget);

      await tester.tap(restartBtn);
      await tester.pumpAndSettle();
      expect(restartCalls, 1);
    });

    test('PlaybackHistory.track skips resume seek when startFromBeginning is true', () async {
      final library = LibraryService(sqlite3.openInMemory(), startSync: false);
      addTearDown(library.close);

      const ref = ResourceRef('s', '/resume_test.mp4');
      final id = library.register(
        const SourceEntry(ref, 'resume_test.mp4', isFolder: false),
      );
      final resourceId = library.resources(id).first['id'] as String;
      final session = library.beginSession(resourceId);
      library.saveProgress(
        resourceId,
        session,
        const Duration(minutes: 12),
        const Duration(minutes: 60),
      );

      final backend = FakeBackend();
      addTearDown(backend.dispose);
      final history = PlaybackHistory(
        backend: backend,
        attempt: (action) async {
          await action();
          return true;
        },
        onSaveFailed: () {},
        onTitle: (_) {},
        onTracked: () {},
        library: library,
      );
      addTearDown(history.dispose);

      await history.track(ref, 'resume_test.mp4', startFromBeginning: true);
      final resumed = history.onPlayback(
        const PlayerSnapshot(
          status: PlaybackStatus.playing,
          duration: Duration(minutes: 60),
          position: Duration.zero,
          canSeek: true,
        ),
      );
      expect(resumed, isFalse);
      expect(backend.seeks, isEmpty);

      // Without startFromBeginning, it seeks to the saved checkpoint.
      history.finish();
      await history.track(ref, 'resume_test.mp4', startFromBeginning: false);
      final resumedNormal = history.onPlayback(
        const PlayerSnapshot(
          status: PlaybackStatus.playing,
          duration: Duration(minutes: 60),
          position: Duration.zero,
          canSeek: true,
        ),
      );
      expect(resumedNormal, isTrue);
      expect(backend.seeks, [const Duration(minutes: 12)]);
    });

    test('PlaybackLauncher.select forwards startFromBeginning onto SourceSelection', () async {
      final dir = Directory.systemTemp.createTempSync('openplayx_group_d_');
      addTearDown(() => dir.deleteSync(recursive: true));
      final file = File('${dir.path}/demo.mp4')..writeAsBytesSync([0]);
      final sources = Sources();
      addTearDown(sources.dispose);
      final launcher = PlaybackLauncher(sources);
      final selection = await launcher.select(
        ResourceRef('@local', file.path),
        'demo.mp4',
        startFromBeginning: true,
      );
      expect(selection, isNotNull);
      expect(selection!.startFromBeginning, isTrue);
      await selection.stream.release();
    });
  });

  group('07-02.1-子1: Player more menu subtitle/audio values and overflow guard', () {
    testWidgets(
      'opening PlayerPanel.more loads tracks and shows current subtitle and audio values',
      (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(1280, 720);
        addTearDown(tester.view.reset);

        final backend = _TrackBackend(
          audioTracks: const [
            PlayerAudioTrack(id: 1, name: 'English DTS-HD MA 7.1', language: 'en'),
            PlayerAudioTrack(id: 2, name: 'Japanese AC3', language: 'ja'),
          ],
          subtitleTracks: const [
            PlayerSubtitleTrack(
              id: 10,
              name: 'Very.Long.Subtitle.Filename.2026.BluRay.Remux.1080p.CHS.ENG.ass',
              language: 'zh',
            ),
          ],
        );

        await tester.pumpWidget(
          AppExperience(
            television: true,
            child: TestApp(
              home: PlayerPage(
                backend: backend,
                pickMedia: () async => LocalMedia(Uri.file('/demo.mp4'), 'Demo'),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.state<PlayerPageState>(find.byType(PlayerPage)).openFile();
        await tester.pumpAndSettle();

        final l = AppLocalizations.of(tester.element(find.byType(PlayerPage)));

        // Open more menu via TV action.
        final moreBtn = find.byKey(const ValueKey('tv-player-more'));
        final gesture = find
            .descendant(of: moreBtn, matching: find.byType(GestureDetector))
            .first;
        Focus.of(tester.element(gesture)).requestFocus();
        await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.select);
        await tester.pumpAndSettle();

        expect(backend.audioListCalls, greaterThanOrEqualTo(1));
        expect(backend.subtitleListCalls, greaterThanOrEqualTo(1));

        final subRow = find.byKey(const Key('playback-menu-subtitles'));
        final audioRow = find.byKey(const Key('playback-menu-audio'));
        expect(subRow, findsOneWidget);
        expect(audioRow, findsOneWidget);
        expect(
          find.descendant(of: subRow, matching: find.text(l.subtitleOff)),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: audioRow,
            matching: find.text('English DTS-HD MA 7.1'),
          ),
          findsOneWidget,
        );

        // Select the long subtitle track, return to the more menu, and confirm value updates without overflow.
        final subGesture = find
            .descendant(of: subRow, matching: find.byType(TvAction))
            .first;
        Focus.of(
          tester.element(
            find.descendant(of: subGesture, matching: find.byType(GestureDetector)).first,
          ),
        ).requestFocus();
        await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.select);
        await tester.pumpAndSettle();

        final longSubText = find.text(
          'Very.Long.Subtitle.Filename.2026.BluRay.Remux.1080p.CHS.ENG.ass',
        );
        expect(longSubText, findsOneWidget);
        final longSubAction = find.ancestor(
          of: longSubText,
          matching: find.byType(TvAction),
        );
        Focus.of(
          tester.element(
            find
                .descendant(
                  of: longSubAction,
                  matching: find.byType(GestureDetector),
                )
                .first,
          ),
        ).requestFocus();
        await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.select);
        await tester.pumpAndSettle();

        // Back from the subtitles panel returns to the more menu.
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();

        expect(
          find.descendant(
            of: find.byKey(const Key('playback-menu-subtitles')),
            matching: find.text(
              'Very.Long.Subtitle.Filename.2026.BluRay.Remux.1080p.CHS.ENG.ass',
            ),
          ),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
      },
    );

    testWidgets('PlayerMenuRow constrains long value text without overflow', (
      tester,
    ) async {
      await tester.pumpWidget(
        TestApp(
          home: Scaffold(
            // Menu rows only appear on the player's dark panels.
            backgroundColor: Colors.black,
            body: Center(
              child: SizedBox(
                width: 260,
                child: PlayerMenuRow(
                  key: const Key('long-value-row'),
                  label: 'Subtitles',
                  value:
                      'Extremely.Long.External.Subtitle.Track.Filename.For.Testing.Ellipsis.2026.srt',
                  chevron: true,
                  onTap: () {},
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final valueText = tester.widget<Text>(
        find.text(
          'Extremely.Long.External.Subtitle.Track.Filename.For.Testing.Ellipsis.2026.srt',
        ),
      );
      expect(valueText.maxLines, 1);
      expect(valueText.overflow, TextOverflow.ellipsis);
    });
  });
}
