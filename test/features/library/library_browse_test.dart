import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/presentation/library/library_browse_page.dart';
import 'package:openplayx/presentation/library/library_search_page.dart';
import 'package:openplayx/presentation/library/media_detail_page.dart';
import 'package:openplayx/presentation/library/media_tiles.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/components/surfaces/media_canvas.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';
import '../../support/fake_sources.dart';
import '../../support/library_test_helpers.dart';

/// Adds [file] identified as movie [tmdb]; returns its media id.
String addMovie(
  LibraryService library,
  String file, {
  required String tmdb,
  required List<String> genres,
  int year = 2010,
  String? certification,
  double? score,
  String? fileSource,
}) {
  final id = library.register(
    SourceEntry(ResourceRef('s', '/$file'), file, isFolder: false),
  );
  addToLibrary(library, id, fileSource: fileSource);
  library.transaction(
    () => library.metadata.apply(
      id,
      MetadataRecord(
        ref: MetadataRef('tmdb', MediaKind.movie, tmdb),
        fields: {
          'kind': 'movie',
          'title': 'Movie $tmdb',
          'year': year,
          'genres': genres,
          'certification': ?certification,
          if (score != null)
            'ratings': {
              'tmdb': {'value': score, 'max': 10},
            },
        },
      ),
      sourceKey: 'tmdb',
      authority: 100,
      expectedRevision: 0,
      operationId: 'seed-$file',
      select: true,
    ),
  );
  return id;
}

/// Adds a series of two episodes as a media server lists it; returns the
/// episodes' media ids.
List<String> addSeries(LibraryService library) {
  String add(String key, String kind, {String? parent, int? episode}) {
    final id = library.register(
      SourceEntry(
        ResourceRef('server', key),
        key,
        isFolder: kind != 'episode',
        media: SourceMediaInfo(
          id: key,
          title: key,
          kind: kind,
          parentId: parent,
          year: 2020,
          season: episode == null ? null : 1,
          episode: episode,
        ),
      ),
    );
    addToLibrary(library, id);
    return id;
  }

  add('show', 'series');
  add('season', 'season', parent: 'show');
  return [
    for (final n in [1, 2]) add('e$n', 'episode', parent: 'season', episode: n),
  ];
}

void watch(LibraryService library, String media) {
  final resource = library.resources(media).first['id'] as String;
  library.saveProgress(
    resource,
    library.beginSession(resource),
    const Duration(minutes: 10),
    const Duration(minutes: 10),
    completed: true,
  );
}

void main() {
  late LibraryService library;

  setUp(
    () => library = LibraryService(sqlite3.openInMemory(), startSync: false),
  );
  tearDown(() => library.close());

  List<String> titles({String? genre, int? year, bool? watched}) => [
    for (final row in library.repository.query(
      genre: genre,
      year: year,
      watched: watched,
      topLevel: true,
    ))
      row['title'] as String,
  ];

  test('genres match across languages and count versions once', () async {
    addMovie(library, 'a-4k.mkv', tmdb: '1', genres: ['科幻', '动作']);
    addMovie(library, 'a-hd.mkv', tmdb: '1', genres: ['Science Fiction']);
    addMovie(library, 'b.mkv', tmdb: '2', genres: ['Science Fiction']);
    addMovie(library, 'c.mkv', tmdb: '3', genres: ['Film-Noir'], year: 1950);
    final facets = await library.browseFacetsAsync();
    expect(facets.all, 3);
    expect(facets.movies, 3);
    expect(facets.series, 0);
    expect(
      {for (final genre in facets.genres) genre.value: genre.count},
      {'science fiction': 2, 'action': 1, 'film-noir': 1},
    );
    expect(facets.genres.first.value, 'science fiction');
    expect(
      [for (final y in facets.years) (y.value, y.count)],
      [(2010, 2), (1950, 1)],
    );
    for (final genre in facets.genres) {
      expect(titles(genre: genre.value), hasLength(genre.count));
    }
    for (final year in facets.years) {
      expect(titles(year: year.value), hasLength(year.count));
    }
  });

  test('age ratings and scores fall into groups', () async {
    for (final (i, (certification, score)) in [
      ('PG-13', 7.96),
      ('+13', 9.0),
      ('R', 7.94),
      ('NR', 5.1),
      (null, 0.0),
    ].indexed) {
      addMovie(
        library,
        '$i.mkv',
        tmdb: '$i',
        genres: ['动作'],
        certification: certification,
        score: score,
      );
    }
    final facets = await library.browseFacetsAsync();
    expect(
      [for (final f in facets.ages) (f.value, f.count)],
      [(12, 2), (16, 1)],
    );
    expect(
      [for (final f in facets.scores) (f.value, f.count)],
      [(9, 1), (8, 1), (7, 1), (0, 1)],
    );
    expect(library.repository.query(age: 12), hasLength(2));
    expect(library.repository.query(score: 8), hasLength(1));
    expect(library.repository.query(score: 0), hasLength(1));
  });

  test('a series is unwatched until every episode is watched', () async {
    final episodes = addSeries(library);
    expect(titles(watched: false), ['show']);
    expect(titles(watched: true), isEmpty);
    watch(library, episodes.first);
    expect(titles(watched: false), ['show']);
    expect(titles(watched: true), isEmpty);
    expect((await library.browseFacetsAsync()).unwatched, 1);
    watch(library, episodes.last);
    expect(titles(watched: false), isEmpty);
    expect(titles(watched: true), ['show']);
    expect((await library.browseFacetsAsync()).unwatched, 0);
    // A year lists the series, not its episodes.
    expect(titles(year: 2020), ['show']);
  });

  test('watching one version of a movie covers the others', () {
    final id = addMovie(library, 'a-4k.mkv', tmdb: '1', genres: ['动作']);
    addMovie(library, 'a-hd.mkv', tmdb: '1', genres: ['动作']);
    watch(library, id);
    expect(titles(watched: false), isEmpty);
    expect(titles(watched: true), hasLength(1));
  });

  test('titles of a disabled file source are not offered', () async {
    final source = library.addFileSource('other', name: 'Other');
    addMovie(library, 'a.mkv', tmdb: '1', genres: ['动作'], fileSource: source);
    expect((await library.browseFacetsAsync()).genres, hasLength(1));
    library.repository.setFileSourceEnabled(source, false);
    final facets = await library.browseFacetsAsync();
    expect(facets.all, 0);
    expect(facets.genres, isEmpty);
    expect(facets.years, isEmpty);
  });

  test('the background query worker gives the same results', () async {
    final directory = Directory.systemTemp.createTempSync('opx-browse-');
    addTearDown(() => directory.deleteSync(recursive: true));
    final configuration = sqlite3.open('${directory.path}/configuration.db');
    ConfigurationDatabase.initialize(configuration);
    final stored = LibraryService(
      sqlite3.open('${directory.path}/library.db'),
      configuration: configuration,
      startSync: false,
      ownWriter: true,
    );
    addTearDown(configuration.close);
    addTearDown(stored.close);
    addMovie(stored, 'a.mkv', tmdb: '1', genres: ['科幻']);
    final watched = addMovie(stored, 'b.mkv', tmdb: '2', genres: ['科幻']);
    watch(stored, watched);
    expect(stored.repository.backgroundQueries, isTrue);
    final facets = await stored.browseFacetsAsync();
    expect(facets.all, 2);
    expect(facets.unwatched, 1);
    expect(facets.genres.single.count, 2);
    final rows = await stored.queryAsync(
      genre: 'science fiction',
      year: 2010,
      watched: false,
      topLevel: true,
    );
    expect(rows.single['title'], 'Movie 1');
  });

  Future<void> pumpSearch(
    WidgetTester tester, {
    bool television = false,
  }) async {
    final sources = Sources();
    addTearDown(sources.dispose);
    addTearDown(() => tester.pumpWidget(const SizedBox()));
    await tester.pumpWidget(
      AppExperience(
        television: television,
        child: TestApp(
          home: MediaCanvas(
            child: LibrarySearchPage(
              service: library,
              sources: sources,
              onPlay: (_) {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder choice(String id) => find.byKey(ValueKey('library-browse-$id'));

  testWidgets('categories lead to a genre and its titles', (tester) async {
    addMovie(library, 'a.mkv', tmdb: '1', genres: ['Science Fiction']);
    addMovie(library, 'b.mkv', tmdb: '2', genres: ['动作']);
    await pumpSearch(tester);
    expect(choice('movies'), findsOneWidget);
    expect(choice('series'), findsNothing);
    await tester.tap(choice('genres'));
    await tester.pumpAndSettle();
    expect(find.text('科幻'), findsOneWidget);
    await tester.tap(choice('genre-science fiction'));
    await tester.pumpAndSettle();
    expect(find.byType(LibraryPosterTile), findsOneWidget);
    expect(find.text('Movie 1'), findsOneWidget);
    // The detail page's genre leads to the same titles.
    await tester.tap(find.byType(LibraryPosterTile));
    await tester.pumpAndSettle();
    expect(find.byType(MediaDetailPage), findsOneWidget);
    final chip = find.byKey(const ValueKey('detail-genre-Science Fiction'));
    await tester.ensureVisible(chip);
    await tester.pumpAndSettle();
    await tester.tap(chip);
    await tester.pumpAndSettle();
    expect(find.byType(LibraryPosterTile), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('age groups name the US rating', (tester) async {
    addMovie(library, 'a.mkv', tmdb: '1', genres: ['动作'], certification: '+13');
    addMovie(library, 'b.mkv', tmdb: '2', genres: ['动作'], certification: 'G');
    await pumpSearch(tester);
    await tester.ensureVisible(choice('ages'));
    await tester.tap(choice('ages'));
    await tester.pumpAndSettle();
    expect(find.text('全年龄（G）'), findsOneWidget);
    expect(find.text('12+（PG-13）'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the unwatched page drops a title once it is watched', (
    tester,
  ) async {
    final id = addMovie(library, 'a.mkv', tmdb: '1', genres: ['动作']);
    await pumpSearch(tester);
    await tester.tap(choice('unwatched'));
    await tester.pumpAndSettle();
    expect(find.byType(LibraryPosterTile), findsOneWidget);
    library.setWatched(id, true);
    // The change arrives first, then the pause before counting again ends.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();
    expect(find.byType(LibraryPosterTile), findsNothing);
    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();
    expect(choice('unwatched'), findsNothing);
    expect(choice('movies'), findsOneWidget);
  });

  for (final size in const [Size(390, 844), Size(1280, 800)]) {
    testWidgets('categories fit ${size.width.toInt()} wide', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.reset);
      addMovie(library, 'a.mkv', tmdb: '1', genres: ['动作']);
      addSeries(library);
      await pumpSearch(tester);
      final first = tester.getRect(choice('movies'));
      final second = tester.getRect(choice('series'));
      expect(second.top == first.top, size.width > 600);
      expect(find.byType(LibraryBrowseView), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('a remote moves through the categories', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(960, 540);
    addTearDown(tester.view.reset);
    addMovie(library, 'a.mkv', tmdb: '1', genres: ['动作']);
    await pumpSearch(tester, television: true);
    Rect? focused() => FocusManager.instance.primaryFocus?.rect;
    // From the search field, down into the list and back up in it.
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pumpAndSettle();
    expect(focused(), tester.getRect(choice('movies')));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(focused(), tester.getRect(choice('genres')));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(focused(), tester.getRect(choice('movies')));
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.byType(LibraryPosterTile), findsOneWidget);
  });
}
