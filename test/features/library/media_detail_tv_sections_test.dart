import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/presentation/library/media_detail_page.dart';
import 'package:openplayx/presentation/library/media_tiles.dart';
import 'package:openplayx/presentation/library/metadata_artwork.dart';
import 'package:openplayx/presentation/library/metadata_page.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/adaptive/assistant_action.dart';
import 'package:openplayx/presentation/shared/adaptive/page_context_scope.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_action.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../support/fake_sources.dart';
import '../../support/library_test_helpers.dart';
import '../../support/series_library.dart';
import '../../support/tv_remote_audit.dart';

const _down = LogicalKeyboardKey.arrowDown, _up = LogicalKeyboardKey.arrowUp;
const _right = LogicalKeyboardKey.arrowRight, _ok = LogicalKeyboardKey.select;

Finder _key(String key) => find.byKey(ValueKey(key));

String _movie(
  LibraryService library,
  String title, {
  Map<String, Object?>? fields,
}) {
  final id = library.register(
    SourceEntry(
      ResourceRef('s', '/$title.mkv'),
      title,
      isFolder: false,
      size: 1073741824,
    ),
  );
  addToLibrary(library, id);
  if (fields != null) {
    library.metadata.apply(
      id,
      MetadataRecord(
        ref: MetadataRef('tmdb', MediaKind.movie, title),
        fields: {'kind': 'movie', 'title': title, ...fields},
      ),
      sourceKey: 'tmdb',
      authority: 100,
      expectedRevision: 0,
      operationId: title,
      select: true,
    );
  }
  return id;
}

Future<TvRemoteAudit> _open(
  WidgetTester tester,
  LibraryService library,
  String media, {
  List<String>? played,
  bool television = true,
  bool developer = false,
  Widget Function(Widget page)? around,
}) async {
  tester.view.physicalSize = const Size(1280, 720);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final sources = Sources();
  final artwork = ArtworkService(sources);
  addTearDown(artwork.dispose);
  addTearDown(sources.dispose);
  final page = MediaDetailPage(
    service: library,
    sources: sources,
    artwork: artwork,
    media: {'id': media},
    resourceLabel: (_) => 'NAS',
    play: (_, version) async => played?.add(version.ref.id),
  );
  await tester.pumpWidget(
    AppExperience(
      television: television,
      child: OpenPlayXApp(
        appearance: AppThemeController(
          initialLanguage: 'zh-Hans',
          initialDeveloperMode: developer,
        ),
        home: around?.call(page) ?? page,
      ),
    ),
  );
  final remote = TvRemoteAudit(tester);
  await remote.settle();
  return remote;
}

bool _focused(String key) {
  final focus = FocusManager.instance.primaryFocus?.context;
  var found = false;
  focus?.visitAncestorElements((element) {
    found = element.widget.key == ValueKey(key);
    return !found;
  });
  return found;
}

/// The focused tile, raised as it is, is inside the screen.
void _expectOnScreen(WidgetTester tester) {
  final box =
      FocusManager.instance.primaryFocus!.context!.findRenderObject()!
          as RenderBox;
  final rect = MatrixUtils.transformRect(
    box.getTransformTo(null),
    (Offset.zero & box.size).inflate(box.size.width * .04),
  );
  expect(rect.left, greaterThanOrEqualTo(0));
  expect(rect.right, lessThanOrEqualTo(1280));
}

void main() {
  for (final television in [true, false]) {
    testWidgets(
      television
          ? 'TV draws the backdrop without full-screen layers'
          : 'other devices keep the masked, fading backdrop',
      (tester) async {
        final library = LibraryService(
          sqlite3.openInMemory(),
          startSync: false,
        );
        addTearDown(library.close);
        final id = _movie(library, 'Film');
        library.metadata.apply(
          id,
          MetadataRecord(
            ref: MetadataRef('tmdb', MediaKind.movie, 'Film'),
            fields: const {'kind': 'movie', 'title': 'Film'},
            artwork: const [ArtworkDescriptor(id: 'art', type: 'backdrop')],
          ),
          sourceKey: 'tmdb',
          authority: 100,
          expectedRevision: 0,
          operationId: 'art',
          select: true,
        );
        await _open(tester, library, id, television: television);
        final image = tester
            .widgetList<MetadataArtwork>(find.byType(MetadataArtwork))
            .where((w) => w.alignment == const Alignment(0, -.35))
            .single;
        expect(image.fadeIn, !television);
        expect(image.cacheWidth, television ? 1920 : null);
        expect(
          find.ancestor(
            of: find.byWidget(image),
            matching: find.byType(ShaderMask),
          ),
          television ? findsNothing : findsOneWidget,
        );
        await tester.pumpWidget(const SizedBox());
      },
    );
  }

  testWidgets('TV shows the collection and opens another film of it', (
    tester,
  ) async {
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    addTearDown(library.close);
    const collection = {
      'collection': {'id': '9', 'name': 'Films'},
      'overview': 'Short.',
    };
    final ids = [
      for (var i = 1; i <= 9; i++)
        _movie(library, 'Film $i', fields: {...collection, 'year': 2000 + i}),
    ];
    final remote = await _open(tester, library, ids.first);
    expect(find.text('系列电影'), findsOneWidget);
    expect(_focused('tv-detail-play'), isTrue);
    expect(_key('tv-detail-overview'), findsNothing);

    await remote.press(_down);
    // The film on screen is marked and no target.
    expect(_focused('tv-collection-${ids[1]}'), isTrue);
    final current = _key('tv-collection-${ids.first}');
    expect(
      find.ancestor(
        of: current,
        matching: find.byWidgetPredicate(
          (w) => w is Semantics && (w.properties.selected ?? false),
        ),
      ),
      findsOneWidget,
    );
    for (var i = 2; i < ids.length; i++) {
      await remote.press(_right);
      expect(_focused('tv-collection-${ids[i]}'), isTrue);
      _expectOnScreen(tester);
    }
    await remote.press(_ok);
    await tester.pumpAndSettle();
    expect(find.byType(MediaDetailPage), findsOneWidget);
    expect(
      tester.widget<MediaDetailPage>(find.byType(MediaDetailPage)).media['id'],
      ids.last,
    );
    await remote.menu();
    await tester.pumpAndSettle();
    expect(_focused('tv-collection-${ids.last}'), isTrue);
    await remote.press(_up);
    // The nearest button from the far right.
    expect(_focused('tv-detail-sync-history'), isTrue);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('TV shows no collection of a single film', (tester) async {
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    addTearDown(library.close);
    final id = _movie(
      library,
      'Alone',
      fields: {
        'collection': {'id': '9', 'name': 'Films'},
      },
    );
    await _open(tester, library, id);
    expect(_key('tv-detail-collection'), findsNothing);
    expect(_key('tv-detail-extras'), findsNothing);
    expect(_key('tv-detail-genres'), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
    'TV shows genre tags, opens same-genre poster wall, and restores focus',
    (tester) async {
      final library = LibraryService(sqlite3.openInMemory(), startSync: false);
      addTearDown(library.close);
      final id = _movie(
        library,
        'Solaris',
        fields: {
          'genres': ['剧情', '科幻'],
          'overview': 'Short.',
          'cast': [
            {'name': 'Kris', 'role': 'Psychologist'},
          ],
        },
      );
      _movie(
        library,
        'Arrival',
        fields: {
          'genres': ['Science Fiction'],
        },
      );
      _movie(
        library,
        'Comedy Night',
        fields: {
          'genres': ['喜剧'],
        },
      );
      final remote = await _open(tester, library, id);
      expect(_focused('tv-detail-play'), isTrue);

      // Navigate down past cast to the first genre tag, then right to 科幻.
      await remote.press(_down);
      await remote.press(_down);
      expect(find.text('风格'), findsOneWidget);
      expect(_key('tv-detail-genres'), findsOneWidget);
      expect(_focused('tv-genre-剧情'), isTrue);
      _expectOnScreen(tester);
      await remote.press(_right);
      expect(_focused('tv-genre-科幻'), isTrue);
      _expectOnScreen(tester);

      // OK opens the same-genre poster wall, matching across genre languages.
      await remote.press(_ok);
      await tester.pumpAndSettle();
      expect(find.byType(LibraryGridPage), findsOneWidget);
      expect(find.byType(LibraryPosterTile), findsNWidgets(2));
      expect(find.text('Solaris'), findsOneWidget);
      expect(find.text('Arrival'), findsOneWidget);
      expect(find.text('Comedy Night'), findsNothing);
      expect(await remote.page(), isEmpty);

      // Back returns to the detail page with focus on the original genre tag.
      await remote.menu();
      await tester.pumpAndSettle();
      expect(find.byType(LibraryGridPage), findsNothing);
      expect(find.byType(MediaDetailPage), findsOneWidget);
      expect(_focused('tv-genre-科幻'), isTrue);
      expect(await remote.page(), isEmpty);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets('TV plays extras of a series with the remote', (tester) async {
    final series = SeriesLibrary.season(8);
    final library = series.service;
    addTearDown(library.close);
    library.metadata.apply(
      'season-1',
      const MetadataRecord(
        ref: MetadataRef('tmdb', MediaKind.season, '1'),
        fields: {'kind': 'season', 'title': 'Season 1', 'season': 1},
      ),
      sourceKey: 'tmdb',
      authority: 100,
      expectedRevision: 0,
      operationId: 'season',
      select: true,
    );
    final extras = [
      for (final name in ['Making Of', 'Bloopers'])
        library.register(
          SourceEntry(
            ResourceRef('test', '/show/$name.mkv'),
            'Show - S01 Extra - $name.mkv',
            isFolder: false,
          ),
        ),
    ];
    for (final id in extras) {
      addToLibrary(library, id);
      library.db.execute('INSERT INTO metadata_relations VALUES (?,?)', [
        'show',
        id,
      ]);
    }
    final played = <String>[];
    final remote = await _open(tester, library, 'show', played: played);
    expect(_focused('tv-detail-play'), isTrue);

    bool atExtra() => extras.any((id) => _focused('tv-episode-$id'));
    for (var i = 0; i < 5 && !atExtra(); i++) {
      await remote.press(_down);
    }
    expect(atExtra(), isTrue);
    expect(find.text('花絮'), findsOneWidget);
    expect(find.text('Making Of'), findsOneWidget);
    // On the way are the seasons and the episodes.
    expect(find.text('Part 1', skipOffstage: false), findsOneWidget);
    _expectOnScreen(tester);
    await remote.press(_ok);
    expect(played.single, startsWith('/show/'));
    expect(played.single, isNot(contains('s1e')));
    expect(await remote.page(), isEmpty);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('TV opens, scrolls and closes a long overview', (tester) async {
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    addTearDown(library.close);
    final overview = List.filled(120, 'A long story about the sea.').join(' ');
    final id = _movie(library, 'Long', fields: {'overview': overview});
    final remote = await _open(tester, library, id);
    expect(_focused('tv-detail-play'), isTrue);
    await remote.press(_up);
    expect(_focused('tv-detail-overview'), isTrue);

    for (final close in ['back', 'ok']) {
      await remote.press(_ok);
      final dialog = _key('tv-overview-dialog');
      expect(dialog, findsOneWidget);
      final position = tester
          .state<ScrollableState>(
            find.descendant(of: dialog, matching: find.byType(Scrollable)),
          )
          .position;
      expect(position.maxScrollExtent, greaterThan(0));
      await remote.press(_down);
      await remote.press(_down);
      expect(position.pixels, 240);
      await remote.press(_up);
      expect(position.pixels, 120);
      for (var i = 0; i < 40; i++) {
        await tester.sendKeyEvent(_down);
        await tester.pumpAndSettle();
      }
      expect(position.pixels, position.maxScrollExtent);
      close == 'back' ? await remote.menu() : await remote.press(_ok);
      await tester.pumpAndSettle();
      expect(dialog, findsNothing);
      expect(_focused('tv-detail-overview'), isTrue);
    }
    await remote.press(_down);
    expect(_focused('tv-detail-play'), isTrue);
    expect(await remote.page(), isEmpty);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('TV describes a file without catalog data', (tester) async {
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    addTearDown(library.close);
    final title = 'A very long recording name ' * 12;
    final id = _movie(library, title.trim());
    final resource = library.versionList(id).single;
    library.saveProgress(
      resource.id,
      library.beginSession(resource.id),
      const Duration(minutes: 12),
      const Duration(minutes: 48),
    );
    final played = <String>[];
    final remote = await _open(tester, library, id, played: played);
    expect(find.text('视频文件'), findsNWidgets(2));
    expect(find.text('暂无影片资料，可直接播放视频。'), findsOneWidget);
    expect(find.text('12:00 / 48:00'), findsOneWidget);
    expect(_key('media-file-title'), findsOneWidget);
    // The play button is on the first screen even below a long name.
    expect(_focused('tv-detail-play'), isTrue);
    expect(
      tester.getRect(_key('tv-detail-play')).bottom,
      lessThanOrEqualTo(720),
    );
    expect(find.textContaining('NAS'), findsWidgets);
    await remote.press(_down);
    expect(_focused('tv-detail-play'), isFalse);
    await remote.press(_ok);
    expect(played, [resource.ref.id]);
    expect(await remote.page(), isEmpty);

    // Catalog data that arrives later brings the usual layout.
    library.metadata.apply(
      id,
      const MetadataRecord(
        ref: MetadataRef('tmdb', MediaKind.movie, '1'),
        fields: {'kind': 'movie', 'title': 'Known', 'overview': 'Found.'},
      ),
      sourceKey: 'tmdb',
      authority: 100,
      expectedRevision: 0,
      operationId: 'late',
      select: true,
    );
    library.notifyChanged();
    await remote.settle();
    expect(_key('media-file-title'), findsNothing);
    expect(find.text('Found.'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('TV opens a long season at the episode to resume', (
    tester,
  ) async {
    final series = SeriesLibrary();
    final library = series.service;
    addTearDown(library.close);
    for (var i = 1; i <= 3; i++) {
      series.add(i, title: 'First $i');
    }
    final ids = [
      for (var i = 1; i <= 57; i++) series.add(i, season: 2, title: 'Part $i'),
    ];
    for (final season in [1, 2]) {
      library.metadata.apply(
        'season-$season',
        MetadataRecord(
          ref: MetadataRef('tmdb', MediaKind.season, '$season'),
          fields: {
            'kind': 'season',
            'title': 'Season $season',
            'season': season,
          },
        ),
        sourceKey: 'tmdb',
        authority: 100,
        expectedRevision: 0,
        operationId: 'season-$season',
        select: true,
      );
    }
    final resource = library.versionList(ids[33]).single;
    library.saveProgress(
      resource.id,
      library.beginSession(resource.id),
      const Duration(minutes: 12),
      const Duration(minutes: 48),
    );
    final remote = await _open(tester, library, 'show');
    // The row is still below the first screen.
    Finder tile(int episode) => find.byKey(
      ValueKey('tv-episode-${ids[episode - 1]}'),
      skipOffstage: false,
    );
    bool selected(int segment) => tester
        .widget<TvAction>(
          find.byKey(ValueKey('tv-segment-$segment'), skipOffstage: false),
        )
        .selected;

    // Its season and ten episodes are chosen, and no others were built.
    expect(tile(34), findsOneWidget);
    expect(tile(1), findsNothing);
    expect(
      tester
          .widgetList(find.textContaining('Part ', skipOffstage: false))
          .length,
      lessThan(8),
    );
    expect(find.text('51-57', skipOffstage: false), findsOneWidget);
    expect(selected(3), isTrue);
    expect(_focused('tv-detail-play'), isTrue);
    await remote.press(_down); // seasons
    await remote.press(_down); // episode numbers
    await remote.press(_down);
    expect(_focused('tv-episode-${ids[33]}'), isTrue);
    _expectOnScreen(tester);

    // Up is the button of these episodes; OK on another moves the row.
    await remote.press(_up);
    expect(_focused('tv-segment-3'), isTrue);
    await remote.press(_right);
    await remote.press(_right);
    await remote.press(_ok);
    expect(_focused('tv-segment-5'), isTrue);
    expect(selected(5), isTrue);
    await remote.press(_down);
    expect(_focused('tv-episode-${ids[50]}'), isTrue);
    _expectOnScreen(tester);
    // Walking out of the ten changes the button with it.
    await remote.press(LogicalKeyboardKey.arrowLeft);
    expect(_focused('tv-episode-${ids[49]}'), isTrue);
    expect(selected(4), isTrue);

    // Playback went on while another page was open, not while choosing here.
    library.saveProgress(
      resource.id,
      library.beginSession(resource.id),
      const Duration(minutes: 48),
      const Duration(minutes: 48),
      completed: true,
    );
    library.notifyChanged();
    await remote.settle();
    expect(_focused('tv-episode-${ids[49]}'), isTrue);

    // A short season has no such buttons and starts at its first episode.
    await remote.press(_up);
    await remote.press(_up);
    final season = _key('tv-season-season-1');
    await tester.tap(season);
    await remote.settle();
    expect(_key('tv-segments'), findsNothing);
    expect(find.text('First 1'), findsOneWidget);
    await tester.tap(_key('tv-season-season-2'));
    await remote.settle();
    expect(_key('tv-segments'), findsOneWidget);
    expect(await remote.page(), isEmpty);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('TV asks the assistant about the film and returns to it', (
    tester,
  ) async {
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    addTearDown(library.close);
    final id = _movie(library, 'Film', fields: {'overview': 'Short.'});
    PageContextSource? origin;
    final remote = await _open(
      tester,
      library,
      id,
      around: (page) => Builder(
        builder: (context) => AssistantAction(
          label: '问问',
          onContext: (source) => origin = source,
          onPressed: () => Navigator.of(context).push<void>(
            MaterialPageRoute(
              builder: (_) => Scaffold(
                body: TvAction(
                  autofocus: true,
                  onPressed: () {},
                  child: const Text('chat'),
                ),
              ),
            ),
          ),
          child: page,
        ),
      ),
    );
    expect(_key('tv-detail-metadata'), findsNothing);
    await remote.press(_right);
    expect(_focused('tv-detail-sync-history'), isTrue);
    await remote.press(_right);
    expect(_focused('tv-detail-assistant'), isTrue);
    await remote.press(_ok);
    await tester.pumpAndSettle();
    expect(find.text('chat'), findsOneWidget);
    expect(origin!.read()['pageType'], 'media_detail');
    expect(origin!.read()['entity']['media_id'], id);
    await remote.menu();
    await tester.pumpAndSettle();
    expect(_focused('tv-detail-assistant'), isTrue);
    expect(await remote.page(), isEmpty);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('TV shows metadata to developers and no absent assistant', (
    tester,
  ) async {
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    addTearDown(library.close);
    final id = _movie(library, 'Film', fields: {'overview': 'Short.'});
    final remote = await _open(tester, library, id, developer: true);
    expect(_key('tv-detail-assistant'), findsNothing);
    await remote.press(_right);
    expect(_focused('tv-detail-sync-history'), isTrue);
    await remote.press(_right);
    expect(_focused('tv-detail-metadata'), isTrue);
    await remote.press(_ok);
    await tester.pumpAndSettle();
    expect(find.byType(MetadataPage), findsOneWidget);
    await remote.menu();
    await tester.pumpAndSettle();
    expect(_focused('tv-detail-metadata'), isTrue);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });
}
