import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/library/scan_status.dart';
import 'package:openplayx/presentation/library/adaptations/desktop/home_hero_desktop.dart';
import 'package:openplayx/presentation/library/adaptations/mobile/home_hero_mobile.dart';
import 'package:openplayx/presentation/library/adaptations/tv/home_hero_tv.dart';
import 'package:openplayx/presentation/library/home_page.dart';
import 'package:openplayx/presentation/library/media_detail_page.dart';
import 'package:openplayx/presentation/library/media_tiles.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/components/media/media_shelf.dart';
import 'package:openplayx/presentation/shared/foundations/icons/app_icons.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';
import '../../support/library_test_helpers.dart';

void main() {
  late LibraryService library;
  late SourceManager sources;

  setUp(() {
    library = LibraryService(sqlite3.openInMemory());
    sources = SourceManager();
  });

  tearDown(() async {
    library.close();
    await sources.dispose();
  });

  String seedMovie(String name, {bool withBackdrop = true}) {
    final id = library.register(
      SourceEntry(
        ResourceRef('nas', '/movies/$name.mp4'),
        '$name.mp4',
        isFolder: false,
      ),
    );
    addToLibrary(library, id);
    library.transaction(
      () => library.metadata.apply(
        id,
        MetadataRecord(
          ref: MetadataRef('tmdb', MediaKind.movie, name),
          fields: {
            'title': name,
            'kind': 'movie',
            'year': 2026,
            'runtime': 118,
            'genres': const ['Sci-Fi'],
            'overview': 'Overview for $name.',
            'rating': 8.4,
          },
          artwork: [
            ArtworkDescriptor(id: 'poster-$name', type: 'poster'),
            if (withBackdrop)
              ArtworkDescriptor(id: 'backdrop-$name', type: 'backdrop'),
          ],
        ),
        sourceKey: 'tmdb',
        authority: 100,
        expectedRevision: 0,
        operationId: 'seed-$name',
        select: true,
      ),
    );
    return id;
  }

  testWidgets(
    'HomePage renders hero on mobile/desktop/TV, handles view-all, play/details, and failed scan rows',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(1280, 900);
      addTearDown(() {
        debugDefaultTargetPlatformOverride = null;
        tester.view.reset();
      });

      final movieId = seedMovie('Interstellar');
      final resourceId =
          library.db.select('SELECT id FROM resources WHERE media_id=?', [
                movieId,
              ]).first['id']
              as String;
      final session = library.beginSession(resourceId);
      library.saveProgress(
        resourceId,
        session,
        const Duration(minutes: 15),
        const Duration(minutes: 118),
      );

      // Add a failed file source alongside media to exercise _failedScanRow.
      final failedSourceId = library.addFileSource('nas', name: 'Broken NAS');
      library.db.execute(
        'INSERT OR REPLACE INTO file_source_state(file_source_id, status, error) VALUES (?, ?, ?)',
        [
          failedSourceId,
          ScanStatus.failed,
          'connection_refused: host unreachable',
        ],
      );

      var headerTapped = false;
      var resumed = false;
      var reveal = 0;

      Widget buildHome({bool television = false}) => TestApp(
        home: AppExperience(
          television: television,
          child: MediaQuery(
            data: const MediaQueryData(
              size: Size(1280, 900),
              padding: EdgeInsets.only(top: 44, bottom: 20),
            ),
            child: Material(
              type: MaterialType.transparency,
              child: HomePage(
                sources: sources,
                service: library,
                revealRevision: reveal,
                onPlay: (_) {},
                onResume: (_) => resumed = true,
                onAddVideo: () {},
                headerActions: [
                  HomeHeaderAction(
                    key: const ValueKey('test-header-action'),
                    icon: AppIcons.add,
                    tooltip: 'Add',
                    onPressed: () => headerTapped = true,
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      // Desktop layout with hero, header actions, and failed scan row.
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      await tester.pumpWidget(buildHome());
      await tester.pumpAndSettle();

      expect(find.byType(DesktopHomeHero), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('test-header-action')));
      expect(headerTapped, isTrue);

      // Expand and collapse the failed scan row, and tap its retry button.
      final failedRow = find.byKey(
        ValueKey('home-scan-failed-$failedSourceId'),
      );
      expect(failedRow, findsOneWidget);
      await tester.tap(find.textContaining('Broken NAS'));
      await tester.pump();
      await tester.tap(find.textContaining('Broken NAS'));
      await tester.pump();

      // Tap "View All" on the continue-watching shelf to open LibraryGridPage.
      final viewAllButtons = find.descendant(
        of: find.byType(ShelfHeader),
        matching: find.byType(GestureDetector),
      );
      await tester.ensureVisible(viewAllButtons.first);
      await tester.pumpAndSettle();
      await tester.tap(viewAllButtons.first);
      await tester.pumpAndSettle();
      expect(find.byType(LibraryGridPage), findsOneWidget);
      await tester.tap(find.byType(LibraryResumeTile).first);
      expect(resumed, isTrue);
      Navigator.of(tester.element(find.byType(LibraryGridPage))).pop();
      await tester.pumpAndSettle();

      // Tap "View All" on a poster shelf to open poster LibraryGridPage.
      await tester.scrollUntilVisible(
        viewAllButtons.at(1),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(viewAllButtons.at(1));
      await tester.pumpAndSettle();
      expect(find.byType(LibraryGridPage), findsOneWidget);
      await tester.tap(find.byType(LibraryPosterTile).first);
      await tester.pumpAndSettle();
      expect(find.byType(MediaDetailPage), findsOneWidget);
      Navigator.of(tester.element(find.byType(MediaDetailPage))).pop();
      await tester.pumpAndSettle();
      Navigator.of(tester.element(find.byType(LibraryGridPage))).pop();
      await tester.pumpAndSettle();

      // Trigger didUpdateWidget revealRevision jump-to-top.
      reveal++;
      await tester.pumpWidget(buildHome());
      await tester.pumpAndSettle();

      // Tap hero play & details to exercise _playHero and openDetail.
      await tester.tap(find.byKey(const ValueKey('home-hero-play')));
      await tester.pump(const Duration(seconds: 31));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('home-hero-details')));
      await tester.pumpAndSettle();
      expect(find.byType(MediaDetailPage), findsOneWidget);
      Navigator.of(tester.element(find.byType(MediaDetailPage))).pop();
      await tester.pumpAndSettle();

      // Mobile layout renders MobileHomeHero and status bar fade overlay.
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      await tester.pumpWidget(buildHome());
      await tester.pumpAndSettle();
      expect(find.byType(MobileHomeHero), findsOneWidget);

      // TV layout renders TvHomeHero.
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      await tester.pumpWidget(buildHome(television: true));
      await tester.pumpAndSettle();
      expect(find.byType(TvHomeHero), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets(
    'HomePage gains a hero while its previous list is still attached',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.reset);

      seedMovie('Without backdrop', withBackdrop: false);
      Widget buildHome({int reveal = 0}) => TestApp(
        home: MediaQuery(
          data: const MediaQueryData(
            size: Size(390, 844),
            padding: EdgeInsets.only(top: 44),
          ),
          child: HomePage(
            sources: sources,
            service: library,
            revealRevision: reveal,
            onPlay: (_) {},
            onResume: (_) {},
          ),
        ),
      );

      await tester.pumpWidget(buildHome());
      await tester.pumpAndSettle();
      expect(find.byType(MobileHomeHero), findsNothing);

      // Metadata arriving changes the list's ancestors from AppPage to the
      // full-bleed hero layout. The old list detaches at the end of this frame.
      seedMovie('With backdrop');
      await tester.pumpWidget(buildHome());
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(MobileHomeHero), findsOneWidget);

      final listFinder = find.byKey(const PageStorageKey('home'));
      final scroll = tester.widget<ListView>(listFinder).controller!;
      scroll.jumpTo(280);
      await tester.pump();
      final overlay = find.descendant(
        of: find.byType(HomePage),
        matching: find.byWidgetPredicate(
          (widget) => widget is Opacity && widget.opacity == .5,
        ),
      );
      expect(overlay, findsOneWidget);

      await tester.pumpWidget(buildHome(reveal: 1));
      await tester.pumpAndSettle();
      expect(scroll.offset, 0);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets(
    'HomePage empty state shows failed scan status card and retry/adjust buttons',
    (tester) async {
      final failedId = library.addFileSource('nas', name: 'Empty NAS');
      library.db.execute(
        'INSERT OR REPLACE INTO file_source_state(file_source_id, status, error) VALUES (?, ?, ?)',
        [failedId, ScanStatus.interrupted, 'timeout'],
      );
      var adjustTapped = false;

      await tester.pumpWidget(
        TestApp(
          home: HomePage(
            sources: sources,
            service: library,
            onPlay: (_) {},
            onResume: (_) {},
            onAddVideo: () => adjustTapped = true,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Empty NAS'), findsOneWidget);
      final buttons = find.byType(ShadButton);
      expect(buttons, findsNWidgets(2));
      await tester.tap(buttons.last);
      expect(adjustTapped, isTrue);

      await tester.pumpWidget(const SizedBox.shrink());
    },
  );
}
