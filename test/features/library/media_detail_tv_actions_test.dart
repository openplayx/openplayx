import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/presentation/library/media_detail_page.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_action.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';
import '../../support/fake_sources.dart';
import '../../support/library_test_helpers.dart';
import 'media_detail_preview_test.dart' show SeasonSources;

void main() {
  testWidgets('TV movie plays its resource and opens and closes cast details', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final library = LibraryService(sqlite3.openInMemory());
    final sources = Sources();
    final artwork = ArtworkService(sources);
    addTearDown(library.close);
    addTearDown(artwork.dispose);
    addTearDown(sources.dispose);
    final id = library.register(
      const SourceEntry(
        ResourceRef('s', '/movie.mkv'),
        'Movie',
        isFolder: false,
        size: 2048,
      ),
    );
    addToLibrary(library, id);
    library.metadata.apply(
      id,
      const MetadataRecord(
        ref: MetadataRef('tmdb', MediaKind.movie, '1'),
        fields: {
          'kind': 'movie',
          'title': 'TV movie',
          'year': 2026,
          'runtime': 90,
          'certification': 'PG',
          'genres': ['Drama'],
          'overview': 'A TV synopsis',
          'ratings': {
            'tmdb': {'value': 8.5, 'max': 10},
          },
          'cast': [
            {'name': 'Actor', 'role': 'Detective'},
          ],
        },
      ),
      sourceKey: 'tmdb',
      authority: 100,
      expectedRevision: 0,
      operationId: 'tv-movie',
      select: true,
    );
    final played = <String>[];
    await tester.pumpWidget(
      AppExperience(
        television: true,
        child: TestApp(
          home: MediaDetailPage(
            service: library,
            sources: sources,
            artwork: artwork,
            media: {'id': id},
            resourceLabel: (_) => 'NAS',
            play: (_, version) async {
              played.add(version.ref.id);
            },
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('TV movie'), findsOneWidget);
    expect(find.text('A TV synopsis'), findsOneWidget);
    expect(find.text('★ 8.5'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('tv-detail-play')));
    await tester.pumpAndSettle();
    expect(played, ['/movie.mkv']);
    await tester.ensureVisible(find.text('Actor'));
    await tester.tap(find.text('Actor'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('Detective'),
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('关闭'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);

    library.db.execute(
      'INSERT INTO resources(id,media_id,source,item,name,size) VALUES (?,?,?,?,?,?)',
      ['movie-4k', id, 's', '/movie-4k.mkv', 'Movie 4K', 4096],
    );
    library.repository.insertLocator('s', '/movie-4k.mkv', 'movie-4k');
    addToLibrary(library, id);
    expect(library.versionList(id), hasLength(2));
    library.notifyChanged();
    await tester.pumpAndSettle();
    final play = find.byKey(const ValueKey('tv-detail-play'));
    await tester.ensureVisible(play);
    await tester.tap(play);
    await tester.pumpAndSettle();
    expect(find.byType(ShadDialog), findsOneWidget);
    await tester.tap(
      find.descendant(
        of: find.byType(ShadDialog),
        matching: find.text('Movie 4K'),
      ),
    );
    await tester.pumpAndSettle();
    expect(played, ['/movie.mkv', '/movie-4k.mkv']);

    final l = AppLocalizations.of(tester.element(find.byType(MediaDetailPage)));
    final versions = find.widgetWithText(TvAction, l.detailVersions);
    await tester.ensureVisible(versions);
    await tester.tap(versions);
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(ShadDialog),
        matching: find.text('Movie'),
      ),
    );
    await tester.pumpAndSettle();
    expect(played, ['/movie.mkv', '/movie-4k.mkv', '/movie.mkv']);
    await tester.tap(versions);
    await tester.pumpAndSettle();
    Navigator.of(tester.element(find.byType(ShadDialog))).pop();
    await tester.pumpAndSettle();
    expect(played, hasLength(3));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('TV series selects a season and plays the selected episode', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final library = LibraryService(sqlite3.openInMemory());
    final sources = SeasonSources();
    final artwork = ArtworkService(sources);
    addTearDown(library.close);
    addTearDown(artwork.dispose);
    addTearDown(sources.dispose);
    final binding = library.addFileSource('s', name: 'TV');
    await tester.runAsync(() => library.scan(binding, sources));
    final show = library
        .query(search: 'Show')
        .firstWhere((m) => m['title'] == 'Show');
    String? played;
    await tester.pumpWidget(
      AppExperience(
        television: true,
        child: TestApp(
          home: MediaDetailPage(
            service: library,
            sources: sources,
            artwork: artwork,
            media: show,
            resourceLabel: (_) => 'NAS',
            play: (_, version) async => played = version.ref.id,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final season = find.byWidgetPredicate(
      (w) =>
          w.key is ValueKey<String> &&
          (w.key as ValueKey<String>).value.startsWith('tv-season-'),
    );
    await tester.ensureVisible(season);
    await tester.tap(season);
    await tester.pumpAndSettle();
    final episode = find
        .byWidgetPredicate(
          (w) =>
              w.key is ValueKey<String> &&
              (w.key as ValueKey<String>).value.startsWith('tv-episode-'),
        )
        .first;
    await tester.ensureVisible(episode);
    await tester.tap(episode);
    await tester.pumpAndSettle();
    expect(played, 'e1.mkv');
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });
}
