import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/presentation/library/media_detail_page.dart';
import 'package:openplayx/presentation/library/metadata_page.dart';
import 'package:openplayx/presentation/library/audio_subtitle_debug_page.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../support/fake_sources.dart';

class _Seasons extends Sources {
  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) async {
    final node = request.node?.id;
    if (node == null) {
      return const BrowseResult([
        SourceEntry(
          ResourceRef('s', 'show'),
          'Breaking Bad',
          isFolder: true,
          // Series and first episodes are from the local IMDb TSV fixture.
          media: SourceMediaInfo(
            id: 'show',
            title: 'Breaking Bad',
            kind: 'series',
            year: 2008,
            externalIds: {'imdb': 'tt0903747'},
          ),
        ),
      ]);
    }
    if (node == 'show') {
      return BrowseResult([
        for (var season = 1; season <= 2; season++)
          SourceEntry(
            ResourceRef('s', 's$season'),
            'Season $season',
            isFolder: true,
            media: SourceMediaInfo(
              id: 's$season',
              title: 'Season $season',
              kind: 'season',
              parentId: 'show',
              season: season,
            ),
          ),
      ]);
    }
    final season = int.parse(node.substring(1));
    return BrowseResult([
      for (var episode = 1; episode <= 30; episode++)
        SourceEntry(
          ResourceRef('s', '$node-e$episode.mkv'),
          's$season-e$episode.mkv',
          isFolder: false,
          media: SourceMediaInfo(
            id: '$node-e$episode',
            title: switch ((season, episode)) {
              (1, 1) => 'Pilot',
              (2, 1) => 'Seven Thirty-Seven',
              _ => 'Episode $season.$episode',
            },
            externalIds: switch ((season, episode)) {
              (1, 1) => {'imdb': 'tt0959621'},
              (2, 1) => {'imdb': 'tt1232244'},
              _ => const {},
            },
            kind: 'episode',
            parentId: node,
            season: season,
            episode: episode,
          ),
        ),
    ]);
  }
}

void main() {
  testWidgets(
    'series navigation switches seasons, pages shelves and opens episode and developer tools',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final library = LibraryService(sqlite3.openInMemory());
      final sources = _Seasons();
      final artwork = ArtworkService(sources);
      addTearDown(library.close);
      addTearDown(artwork.dispose);
      addTearDown(sources.dispose);
      final binding = library.addFileSource('s', name: 'Series');
      await tester.runAsync(() => library.scan(binding, sources));
      final show = library
          .query(search: 'Breaking Bad')
          .firstWhere((m) => m['title'] == 'Breaking Bad');
      final showId = show['id'] as String;
      expect(MediaDetailPage.isSeries(library, showId), isTrue);
      final resource =
          library.db
                  .select('SELECT id FROM resources ORDER BY name LIMIT 1')
                  .single['id']
              as String;
      library.saveProgress(
        resource,
        library.beginSession(resource),
        const Duration(seconds: 20),
        const Duration(seconds: 100),
      );
      final played = <String>[];
      await tester.pumpWidget(
        OpenPlayXApp(
          appearance: AppThemeController(
            initialLanguage: 'en',
            initialDeveloperMode: true,
          ),
          home: MediaDetailPage(
            service: library,
            sources: sources,
            artwork: artwork,
            media: show,
            resourceLabel: (_) => 'NAS',
            play: (_, version) async => played.add(version.ref.id),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final l = AppLocalizations.of(
        tester.element(find.byType(MediaDetailPage)),
      );
      Future<void> tap(Finder target) async {
        await tester.ensureVisible(target);
        await tester.tap(target);
        await tester.pumpAndSettle();
      }

      await tap(find.byTooltip(l.detailScrollEnd));
      await tap(find.byTooltip(l.detailScrollStart));
      await tap(find.text(l.seasonLabel(1)).first);
      await tap(find.widgetWithText(MenuItemButton, l.seasonLabel(2)));
      expect(find.textContaining('Seven Thirty-Seven'), findsWidgets);
      final viewAllFinder = find.byKey(
        const ValueKey('detail-view-all-episodes'),
      );
      expect(
        find.descendant(
          of: viewAllFinder,
          matching: find.text(
            l.detailViewAllSeasonEpisodes(l.seasonLabel(2), 30),
          ),
        ),
        findsOneWidget,
      );
      final verticalScroll = Scrollable.of(tester.element(viewAllFinder));
      if (verticalScroll.position.maxScrollExtent > 40) {
        verticalScroll.position.jumpTo(40);
        await tester.pumpAndSettle();
      }
      final offsetBefore = verticalScroll.position.pixels;
      await tap(viewAllFinder);
      expect(find.textContaining('Episode 2.'), findsWidgets);
      expect(find.text(l.unwatched), findsWidgets);

      await tap(find.textContaining('Seven Thirty-Seven').first);
      expect(played.single, 's2-e1.mkv');
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(
        Scrollable.of(tester.element(viewAllFinder)).position.pixels,
        offsetBefore,
      );
      await tap(find.byTooltip(l.metadata));
      expect(find.byType(MetadataPage), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tap(find.byKey(const ValueKey('media-audio-subtitle-debug')));
      expect(find.byType(AudioSubtitleDebugPage), findsNothing);
      final picker = find
          .byWidgetPredicate(
            (w) =>
                w.key is ValueKey<String> &&
                (w.key as ValueKey<String>).value.startsWith('asr-episode-'),
          )
          .first;
      await tap(picker);
      expect(find.byType(AudioSubtitleDebugPage), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
    },
  );
}
