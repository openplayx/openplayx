import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/media_server_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/presentation/library/controllers/media_detail_controller.dart';
import 'package:openplayx/presentation/library/state/detail_summary.dart';
import 'package:sqlite3/sqlite3.dart';

const _plex = SourceConfig(
  id: 'plex-parity',
  name: 'Plex',
  kind: SourceKind.plex,
  address: 'https://plex.example.test',
);

class _PlexCatalog extends SourceHttp {
  _PlexCatalog() : super(_plex, 'fixture');

  final List<(String path, Map<String, String> query)> jsonCalls = [];
  final List<String> attachmentPaths = [];

  static const _movie = <String, dynamic>{
    'ratingKey': '101',
    'key': '/library/metadata/101',
    'type': 'movie',
    'title': 'Harbor Lights',
    'originalTitle': 'Les lumières du port',
    'summary': 'A sailor returns home.',
    'year': 2024,
    'originallyAvailableAt': '2024-02-17',
    'duration': 6150000, // 102.5 min -> rounds to 103
    'contentRating': 'PG-13',
    'audienceRating': 8.2,
    'thumb': '/library/metadata/101/thumb/1',
    'art': '/library/metadata/101/art/1',
    'Image': [
      {'type': 'clearLogo', 'url': '/library/metadata/101/clearLogo/9'},
    ],
    'Genre': [
      {'tag': 'Drama'},
      {'tag': 'Adventure'},
    ],
    'Country': [
      {'tag': 'United States'},
    ],
    'Role': [
      {
        'tag': 'Avery Lane',
        'role': 'Sailor',
        'thumb': 'https://metadata-static.plex.tv/actor.jpg',
      },
      {'tag': 'Silent Extra', 'role': '   '},
      {
        'id': 88,
        'tag': 'Local Actor',
        'role': 'Mate',
        'thumb': '/library/metadata/88/thumb/1',
      },
    ],
    'Director': [
      {
        'tag': 'Robin Shore',
        'thumb': 'https://metadata-static.plex.tv/director.jpg',
      },
    ],
    'Collection': [
      {'id': 42, 'tag': 'Harbor Saga'},
    ],
    'Guid': [
      {'id': 'tmdb://101'},
      {'id': 'imdb://tt0101010'},
    ],
    'Media': [
      {
        'Part': [
          {
            'key': '/library/parts/101/file.mkv',
            'file':
                '/movies/Harbor Lights (2024)/Harbor Lights (2024).1080p.mkv',
            'size': 123456789,
            'container': 'mkv',
          },
        ],
      },
    ],
  };

  static const _onlineTrailer = <String, dynamic>{
    'ratingKey': '1018',
    'key': '/library/metadata/1018',
    'type': 'clip',
    'title': 'Online Trailer',
    'Media': [
      {
        'Part': [
          {'key': '/services/iva/assets/1/video.mp4'},
        ],
      },
    ],
  };

  /// Whether the extras are not found, as in an App before OPENP-409.
  bool asBefore = false;

  static const _multipartMovie = <String, dynamic>{
    'ratingKey': '202',
    'key': '/library/metadata/202',
    'type': 'movie',
    'title': 'The Best of Youth',
    'year': 2003,
    'summary': '   ',
    'originalTitle': '',
    'Media': [
      {
        'Part': [
          {
            'key': '/library/parts/2021/part1.mkv',
            'file': '/movies/The Best of Youth (2003) Part 1.mkv',
            'size': 2000,
            'container': 'mkv',
          },
          {
            'key': '/library/parts/2022/part2.mkv',
            'file': '/movies/The Best of Youth (2003) Part 2.mkv',
            'size': 2500,
            'container': 'mkv',
          },
        ],
      },
    ],
  };

  static const _multiVersionMovie = <String, dynamic>{
    'ratingKey': '303',
    'key': '/library/metadata/303',
    'type': 'movie',
    'title': 'The Great Escape',
    'year': 1963,
    'Media': [
      {
        'Part': [
          {
            'key': '/library/parts/3031/4k.mkv',
            'file': '/movies/The.Great.Escape.1963.2160p.mkv',
            'size': 8000,
            'container': 'mkv',
          },
        ],
      },
      {
        'Part': [
          {
            'key': '/library/parts/3032/1080p.mkv',
            'file': '/movies/The.Great.Escape.1963.1080p.mkv',
            'size': 4000,
            'container': 'mkv',
          },
        ],
      },
    ],
  };

  static const _audioTrack = <String, dynamic>{
    'ratingKey': '404',
    'key': '/library/metadata/404',
    'type': 'track',
    'title': 'Soundtrack Track 01',
    'Media': [
      {
        'Part': [
          {
            'key': '/library/parts/404/track.flac',
            'file': '/music/01.flac',
            'size': 500,
          },
        ],
      },
    ],
  };

  static const _episode = <String, dynamic>{
    'ratingKey': '505',
    'key': '/library/metadata/505',
    'type': 'episode',
    'title': 'Pilot',
    'parentRatingKey': '500',
    'parentIndex': 1,
    'index': 1,
    'thumb': '/library/metadata/505/thumb/1',
    'Media': [
      {
        'Part': [
          {
            'key': '/library/parts/505/s01e01.mkv',
            'file': '/tv/Show.S01E01.mkv',
            'size': 1000,
          },
        ],
      },
    ],
  };

  Map<String, dynamic> _harborLights(Map<String, String> query) {
    if (!asBefore && query['includeExtras'] == '1') {
      return {
        'MediaContainer': {
          'Metadata': [
            {
              ..._movie,
              'Extras': {
                'size': 1,
                'Metadata': [
                  _onlineTrailer,
                  {
                    'ratingKey': '1019',
                    'key': '/library/metadata/1019',
                    'type': 'clip',
                    'title': 'Making Of',
                    'Media': [
                      {
                        'Part': [
                          {
                            'key': '/library/parts/1019/extra.mkv',
                            'file': '/movies/Harbor Lights (2024)/Extras/Harbor Lights (2024) - Making Of.mkv',
                            'size': 900,
                          },
                        ],
                      },
                    ],
                  },
                ],
              },
            },
          ],
        },
      };
    }
    return {
      'MediaContainer': {
        'Metadata': [_movie],
      },
    };
  }

  @override
  Future<Map<String, dynamic>> json(
    String path, [
    Map<String, String> query = const {},
  ]) async {
    jsonCalls.add((path, Map<String, String>.from(query)));
    switch (path) {
      case '/library/sections':
        return {
          'MediaContainer': {
            'Directory': [
              {'key': '1', 'type': 'movie', 'title': 'Movies'},
              {'key': '2', 'type': 'artist', 'title': 'Music'},
              {'key': '3', 'type': 'photo', 'title': 'Photos'},
            ],
            'totalSize': 3,
          },
        };
      case '/library/sections/1/all':
        return {
          'MediaContainer': {
            'Metadata': [
              _movie,
              _multipartMovie,
              _multiVersionMovie,
              _audioTrack,
            ],
            'totalSize': 4,
          },
        };
      case '/library/metadata/101,202,303':
        // As a real server: no listing says anything about extras.
        final movie = _harborLights(query);
        return {
          'MediaContainer': {
            'Metadata': [
              ...(movie['MediaContainer'] as Map)['Metadata'] as List,
              {
                ..._multipartMovie,
                'Extras': {
                  'Metadata': [_onlineTrailer],
                },
              },
              _multiVersionMovie,
            ],
          },
        };
      case '/library/metadata/101':
        return _harborLights(query);
      case '/library/metadata/202':
        return {
          'MediaContainer': {
            'Metadata': [_multipartMovie],
          },
        };
      case '/library/metadata/303':
        return {
          'MediaContainer': {
            'Metadata': [_multiVersionMovie],
          },
        };
      case '/library/recentlyAdded':
        return {
          'MediaContainer': {
            'Metadata': [_movie, _audioTrack],
          },
        };
      case 'library/metadata/505':
        return {
          'MediaContainer': {
            'Metadata': [_episode],
          },
        };
      case '/library/metadata/500/children':
        return {
          'MediaContainer': {
            'Metadata': [
              {
                'key': '/library/metadata/500/allLeaves',
                'type': 'season',
                'title': 'All episodes',
              },
              {
                'ratingKey': '501',
                'key': '/library/metadata/501/children',
                'type': 'season',
                'title': 'Season 1',
              },
            ],
            'totalSize': 2,
          },
        };
      case '/library/metadata/901':
      case '/library/sections/9/all':
        return {
          'MediaContainer': {
            'Metadata': [
              {
                'ratingKey': '901',
                'key': '/library/metadata/901',
                'guid': 'com.plexapp.agents.none://abc123?lang=xn',
                'type': 'movie',
                'title': '2001.A.Space.Odyssey.1968.1080p.BluRay.x264-[YTS.AM]',
                'summary': 'Embedded container description tag.',
                'year': 2026,
                'originallyAvailableAt': '2026-12-28',
                'thumb': '/library/metadata/901/thumb/1',
                'art': '/library/metadata/901/art/1',
                'Media': [
                  {
                    'Part': [
                      {
                        'key': '/library/parts/901/file.mkv',
                        'file': '/movies/2001.A.Space.Odyssey.1968.1080p.BluRay.x264-[YTS.AM].mkv',
                        'size': 2200000000,
                      },
                    ],
                  },
                ],
              },
            ],
            'totalSize': 1,
          },
        };
      default:
        throw StateError('Unexpected Plex request: $path ($query)');
    }
  }

  @override
  Future<List<int>> attachment(
    String path, {
    required int maxBytes,
    Map<String, String> query = const {},
    bool subtitle = false,
    Future<void>? cancelled,
  }) async {
    attachmentPaths.add(path);
    return const [1, 2, 3, 4];
  }
}

class _Sources extends SourceManager {
  _Sources(this.plugin);
  final PlexPlugin plugin;

  @override
  List<SourceConfig> get configs => [_plex];

  @override
  Future<void> load() async {}

  @override
  Future<void> reload() async {}

  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) =>
      plugin.browse(request, CallContext.forInstance(_plex.id));
}

void main() {
  test('Plex scan aligns filenames, sizes, guids, extras, multipart, collections, audio filter, and artwork', () async {
    final catalog = _PlexCatalog();
    final plugin = PlexPlugin(_plex, catalog);
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    final sources = _Sources(plugin);
    addTearDown(plugin.dispose);
    addTearDown(sources.dispose);
    addTearDown(library.close);

    final scope = library.addFileSource(_plex.id);
    await library.scan(scope, sources);

    // 1. Section scan passes includeGuids=1, asks for the extras of a page at once, skips Music section and Audio tracks.
    final sectionCall = catalog.jsonCalls.firstWhere(
      (c) => c.$1 == '/library/sections/1/all',
    );
    expect(sectionCall.$2['includeGuids'], '1');
    expect(
      catalog.jsonCalls.where((c) => c.$1.contains(',')).map((c) => c.$1),
      ['/library/metadata/101,202,303'],
    );
    // Only the movie with a file as an extra is asked for again.
    expect(
      catalog.jsonCalls.where((c) => c.$1.startsWith('/library/metadata/10')),
      hasLength(2),
    );
    expect(
      catalog.jsonCalls.any((c) => c.$1 == '/library/sections/2/all'),
      isFalse,
    );
    expect(
      catalog.jsonCalls.any((c) => c.$1 == '/library/sections/3/all'),
      isFalse,
    );

    final wall = await library.queryAsync(topLevel: true);
    expect(wall.map((r) => r['title']).toSet(), {
      'Harbor Lights',
      'The Best of Youth',
      'The Great Escape',
    });
    expect(wall, hasLength(3));

    // 2. Single movie: real filename, size, quality, external IDs, rounded runtime, profiles, logo, collection, extras.
    final harborRow = wall.singleWhere((r) => r['title'] == 'Harbor Lights');
    final harborId = harborRow['id'] as String;
    final harborVersions = library.versionList(harborId);
    expect(harborVersions, hasLength(1));
    expect(harborVersions.single.name, 'Harbor Lights (2024).1080p.mkv');
    expect(harborVersions.single.size, 123456789);
    expect(DetailSummary.qualityOf(harborVersions.single.name), '1080p');

    final fields = library.metadata.fields(harborId);
    expect(fields['runtime'], 103);
    expect(fields['overview'], 'A sailor returns home.');
    expect(fields['originalTitle'], 'Les lumières du port');
    expect(fields['collection'], {
      'id': 'server:plex-parity:collection:42',
      'name': 'Harbor Saga',
    });
    expect(fields['cast'], [
      {
        'name': 'Avery Lane',
        'role': 'Sailor',
        'profile': 'https://metadata-static.plex.tv/actor.jpg',
      },
      {'name': 'Silent Extra'},
      {
        'name': 'Local Actor',
        'role': 'Mate',
        'profile': 'source-artwork:plex-parity:artwork:poster:person-88',
      },
    ]);
    final personBytes = await plugin.readAttachment(
      const ResourceRef('plex-parity', 'artwork:poster:person-88'),
      CallContext.forInstance(_plex.id),
      maxBytes: 1024,
    );
    expect(personBytes, isNotEmpty);
    expect(catalog.attachmentPaths, contains('/library/metadata/88/thumb/1'));
    expect(fields['directorProfiles'], {
      'Robin Shore': 'https://metadata-static.plex.tv/director.jpg',
    });

    final externalIds = {
      for (final record in library.metadata.observations(harborId))
        for (final ext in record.externalIds) ext.provider: ext.id,
    };
    expect(externalIds, {'tmdb': '101', 'imdb': 'tt0101010'});

    final logo = ArtworkService.orderedLogos(
      library.metadata.artworkCandidates(harborId),
      'en',
    ).firstOrNull;
    expect(logo, isNotNull);
    final logoBytes = await plugin.readAttachment(
      logo!.source!,
      CallContext.forInstance(_plex.id),
      maxBytes: 1024,
    );
    expect(logoBytes, isNotEmpty);
    expect(
      catalog.attachmentPaths,
      contains('/library/metadata/101/clearLogo/9'),
    );

    final detail = MediaDetailController(service: library, media: harborRow);
    addTearDown(detail.dispose);
    expect(detail.extras.map((e) => e.title), ['Making Of']);

    // 3. Multipart movie (single Media with 2 Parts): 1 card, 2 linked movieParts, empty overview/originalTitle omitted.
    final youthId =
        wall.singleWhere((r) => r['title'] == 'The Best of Youth')['id']
            as String;
    final parts = library.movieParts(youthId);
    expect(parts, hasLength(2));
    expect(parts.first.id, youthId);
    expect(
      library.versionList(parts[0].id).single.name,
      'The Best of Youth (2003) Part 1.mkv',
    );
    expect(library.versionList(parts[0].id).single.size, 2000);
    expect(
      library.versionList(parts[1].id).single.name,
      'The Best of Youth (2003) Part 2.mkv',
    );
    expect(library.versionList(parts[1].id).single.size, 2500);
    expect(library.metadata.fields(youthId).containsKey('overview'), isFalse);
    expect(
      library.metadata.fields(youthId).containsKey('originalTitle'),
      isFalse,
    );

    // 4. Multi-version movie (2 Media entries): 1 card, 2 versions with real filenames & sizes, largest first.
    final escapeId =
        wall.singleWhere((r) => r['title'] == 'The Great Escape')['id']
            as String;
    final escapeVersions = library.versionList(escapeId);
    expect(escapeVersions.map((v) => v.name), [
      'The.Great.Escape.1963.2160p.mkv',
      'The.Great.Escape.1963.1080p.mkv',
    ]);
    expect(escapeVersions.map((v) => v.size), [8000, 4000]);

    // 5. recent() filters out Audio tracks.
    final recent = await plugin.recent(10, CallContext.forInstance(_plex.id));
    expect(recent, hasLength(1));
    expect(recent.single.name, 'Harbor Lights (2024).1080p.mkv');
  });

  test('a Plex library from before gets the extras, a rescan nothing twice', () async {
    final catalog = _PlexCatalog()..asBefore = true;
    final plugin = PlexPlugin(_plex, catalog);
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    final sources = _Sources(plugin);
    addTearDown(plugin.dispose);
    addTearDown(sources.dispose);
    addTearDown(library.close);
    final scope = library.addFileSource(_plex.id);
    Future<Map<Object?, Object?>> wall() async {
      await library.scan(scope, sources);
      return {
        for (final row in await library.queryAsync(topLevel: true))
          row['title']: row['id'],
      };
    }

    final before = await wall();
    final movie = before['Harbor Lights'] as String;
    expect(before, hasLength(3));
    expect(library.childItems(movie), isEmpty);
    catalog.asBefore = false;
    for (var i = 0; i < 2; i++) {
      expect(await wall(), before);
      expect(library.childItems(movie).map((e) => e.title), ['Making Of']);
    }
  });

  test('Plex Episode maps thumb to thumbnail artwork and readAttachment fetches /thumb', () async {
    final catalog = _PlexCatalog();
    final plugin = PlexPlugin(_plex, catalog);
    addTearDown(plugin.dispose);

    final result = await plugin.lookup(
      MetadataRequest(
        action: MetadataAction.details,
        kind: MediaKind.episode,
        ref: const MetadataRef('server:plex-parity', MediaKind.episode, '505'),
      ),
      CallContext.forInstance(_plex.id),
    );
    final record = result.records.single;
    expect(record.artwork.map((a) => a.type), ['thumbnail']);

    final bytes = await plugin.readAttachment(
      record.artwork.single.source!,
      CallContext.forInstance(_plex.id),
      maxBytes: 1024,
    );
    expect(bytes, isNotEmpty);
    expect(catalog.attachmentPaths, contains('library/metadata/505/thumb'));

    final seasons = await plugin.browse(
      const BrowseRequest(
        node: ResourceRef('plex-parity', '/library/metadata/500/children'),
        forLibraryScan: true,
      ),
      CallContext.forInstance(_plex.id),
    );
    expect(seasons.entries, hasLength(1));
    expect(seasons.entries.single.name, 'Season 1');
  });

  test('unscraped Plex items leave metadata unassociated for app TMDB scraping', () async {
    final catalog = _PlexCatalog();
    final plugin = PlexPlugin(_plex, catalog);
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    final sources = _Sources(plugin);
    addTearDown(plugin.dispose);
    addTearDown(sources.dispose);
    addTearDown(library.close);

    final scope = library.addFileSource(
      _plex.id,
      root: '/library/sections/9/all',
    );
    await library.scan(scope, sources);

    final wall = await library.queryAsync(topLevel: true);
    expect(wall, hasLength(1));
    final id = wall.single['id'] as String;
    // Must not lock server association or fake file-mtime year/airDate/frame thumb.
    expect(library.metadata.association(id), isNull);
    expect(library.metadata.observations(id), isEmpty);
    expect(library.metadata.artworkCandidates(id), isEmpty);
    expect(library.metadata.fields(id)['year'], isNull);
    expect(library.metadata.fields(id)['airDate'], isNull);
    // Real filename & size are still preserved for MediaNameParser + playback.
    final version = library.versionList(id).single;
    expect(
      version.name,
      '2001.A.Space.Odyssey.1968.1080p.BluRay.x264-[YTS.AM].mkv',
    );
    expect(version.size, 2200000000);
  });
}
