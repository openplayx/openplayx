import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/storage/app_directories.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:sqlite3/sqlite3.dart';

import 'fake_sources.dart';
import 'library_test_helpers.dart';

/// Fictional titles of the design previews.
const previewTitles = [
  '远山来信',
  '潮汐之后',
  '夜航者',
  '雾林',
  '沙海',
  '极光站',
  '第七个冬天',
  '霓虹边境',
];

class PreviewPaths extends PathProviderPlatform {
  PreviewPaths(this.directory);
  final String directory;
  @override
  Future<String?> getApplicationCachePath() async => '$directory/cache';
  @override
  Future<String?> getApplicationSupportPath() async => '$directory/support';
}

/// Serves the preview artwork by file name.
class PreviewSources extends Sources {
  PreviewSources(this.images);
  final Map<String, List<int>> images;
  @override
  List<SourceConfig> get configs => [
    const SourceConfig(
      id: 's',
      kind: SourceKind.smb,
      name: '家庭 NAS',
      address: 'smb://nas/media',
    ),
  ];
  @override
  Future<List<int>> readAttachment(
    ResourceRef ref, {
    int maxBytes = 1024 * 1024,
  }) async =>
      images[ref.id] ?? await super.readAttachment(ref, maxBytes: maxBytes);
  @override
  Future<PlayableStream> resolve(ResourceRef ref) async =>
      PlayableStream(Uri.parse('https://example.test/movie.mp4'));

  /// One series ([previewSeries]) with a season of [previewEpisodes].
  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) async {
    final node = request.node?.id;
    if (node == null) {
      return const BrowseResult([
        SourceEntry(
          ResourceRef('s', 'show'),
          previewSeries,
          isFolder: true,
          media: SourceMediaInfo(
            id: 'show',
            title: previewSeries,
            kind: 'series',
          ),
        ),
      ]);
    }
    if (node == 'show') {
      return const BrowseResult([
        SourceEntry(
          ResourceRef('s', 'season'),
          'Season 1',
          isFolder: true,
          media: SourceMediaInfo(
            id: 'season',
            title: 'Season 1',
            kind: 'season',
            parentId: 'show',
            season: 1,
          ),
        ),
      ]);
    }
    return BrowseResult([
      for (final (i, (title, _)) in previewEpisodes.indexed)
        SourceEntry(
          ResourceRef('s', '/show/e${i + 1}.mkv'),
          'e${i + 1}.mkv',
          isFolder: false,
          media: SourceMediaInfo(
            id: 'e${i + 1}',
            title: title,
            kind: 'episode',
            parentId: 'season',
            season: 1,
            episode: i + 1,
          ),
        ),
    ]);
  }
}

const previewSeries = '北岸灯塔';
const previewEpisodes = [
  ('风暴前夜', '看守人在旧档案里找到一封未寄出的信。'),
  ('回信', '小镇邮局收到来自过去的地址。'),
  ('第三盏灯', '灯塔第三层的灯在午夜自行亮起。'),
  ('退潮', '退潮后，海滩上露出一艘旧船的残骸。'),
  ('守望', '所有人都在等待那艘不会回来的船。'),
  ('雾钟', '雾里传来一阵不属于任何人的钟声。'),
  ('北风', '北风过境，镇长终于说出了当年的事。'),
  ('归航', '灯塔重新亮起，指引最后一艘船回家。'),
];

/// Loads the bundled fonts plus [cjkFont] as the Chinese fallback, so
/// screenshots show text instead of test boxes.
Future<void> loadPreviewFonts(String cjkFont) async {
  final manifest =
      jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
  for (final font in manifest) {
    final loader = FontLoader(font['family'] as String);
    for (final asset in font['fonts'] as List) {
      loader.addFont(rootBundle.load(Uri.decodeFull(asset['asset'] as String)));
    }
    await loader.load();
  }
  if (cjkFont.isEmpty) return;
  final bytes = ByteData.sublistView(await File(cjkFont).readAsBytes());
  for (final family in ['PingFang SC', 'Ahem']) {
    await (FontLoader(family)..addFont(Future.value(bytes))).load();
  }
}

/// A library of [previewTitles] movies with metadata, posters, backdrops and
/// logos read from [artDirectory] (`poster$i.jpg`, `backdrop$i.jpg`,
/// `logo$i.png`, `still$i.jpg`), the artwork already in the cache, and a
/// couple of titles half watched.
Future<({LibraryService library, Map<String, List<int>> images})>
seedPreviewLibrary(WidgetTester tester, String artDirectory) async {
  final library = LibraryService(sqlite3.openInMemory(), startSync: false);
  final images = <String, List<int>>{};
  final cache = await tester.runAsync(
    () => Directory.systemTemp.createTemp('preview-art-'),
  );
  final previous = PathProviderPlatform.instance;
  PathProviderPlatform.instance = PreviewPaths(cache!.path);
  addTearDown(() async {
    PathProviderPlatform.instance = previous;
    await cache.delete(recursive: true);
  });
  await tester.runAsync(() async {
    for (var i = 0; i < previewTitles.length; i++) {
      for (final name in [
        'poster$i.jpg',
        'backdrop$i.jpg',
        'logo$i.png',
        'ep$i.jpg',
      ]) {
        final file = File('$artDirectory/$name');
        if (await file.exists()) images[name] = await file.readAsBytes();
      }
    }
  });
  final ids = <String>[];
  for (final (index, title) in previewTitles.indexed) {
    final media = library.register(
      SourceEntry(
        ResourceRef('test', '/preview-$index.mkv'),
        title,
        isFolder: false,
      ),
    );
    addToLibrary(library, media);
    ids.add(media);
    library.transaction(
      () => library.metadata.apply(
        media,
        MetadataRecord(
          ref: MetadataRef('tmdb', MediaKind.movie, 'preview-$index'),
          fields: {
            'kind': 'movie',
            'title': title,
            'year': 2020 + index % 7,
            'overview': '沿着山脊与海岸，寻找一段被时间遗忘的旅程。一次意外的相遇，让远方的故事重新开始。',
            'genres': [
              ['剧情', '悬疑', '冒险', '科幻'][index % 4],
            ],
            'runtime': 96 + index * 7,
            'ratings': {
              'tmdb': {'value': 7.1 + index % 5 * .3, 'max': 10},
            },
          },
          artwork: [
            ArtworkDescriptor(
              id: 'preview-backdrop-$index',
              type: 'backdrop',
              source: ResourceRef('test', 'backdrop$index.jpg'),
            ),
            ArtworkDescriptor(
              id: 'preview-poster-$index',
              type: 'poster',
              source: ResourceRef('test', 'poster$index.jpg'),
            ),
            // logo1 spells the series title.
            if (index != 1)
              ArtworkDescriptor(
                id: 'preview-logo-$index',
                type: 'logo',
                language: 'zh',
                source: ResourceRef('test', 'logo$index.png'),
              ),
          ],
        ),
        sourceKey: 'tmdb',
        authority: 100,
        expectedRevision: 0,
        operationId: 'preview-$index',
        select: true,
      ),
    );
  }
  for (final (index, fraction) in [(1, .4), (3, .7), (5, .2)]) {
    final resource = library.versionList(ids[index]).first.id;
    library.saveProgress(
      resource,
      library.beginSession(resource),
      Duration(minutes: (110 * fraction).round()),
      const Duration(minutes: 110),
    );
  }
  final sources = PreviewSources(images);
  final binding = library.addFileSource('s', name: '家庭 NAS');
  await tester.runAsync(() => library.scan(binding, sources));
  final show =
      library
              .query(search: previewSeries)
              .firstWhere((m) => m['title'] == previewSeries)['id']
          as String;
  ids.add(show);
  library.transaction(
    () => library.metadata.apply(
      show,
      MetadataRecord(
        ref: const MetadataRef('tmdb', MediaKind.series, 'preview-show'),
        fields: {
          'kind': 'series',
          'title': previewSeries,
          'year': 2025,
          'genres': ['悬疑', '剧情'],
          'overview': '风暴季来临前，灯塔看守人收到一封寄往二十年前的信。北岸小镇的每个人，似乎都在守着同一个秘密。',
          'ratings': {
            'tmdb': {'value': 8.6, 'max': 10},
          },
          'cast': [
            for (final (name, role) in [
              ('林初', '灯塔看守人'),
              ('周默', '邮差'),
              ('何远', '渔夫'),
              ('苏棠', '记者'),
              ('陈野', '镇长'),
            ])
              {'name': name, 'role': role},
          ],
        },
        artwork: const [
          ArtworkDescriptor(
            id: 'preview-backdrop-show',
            type: 'backdrop',
            source: ResourceRef('test', 'backdrop1.jpg'),
          ),
          ArtworkDescriptor(
            id: 'preview-poster-show',
            type: 'poster',
            source: ResourceRef('test', 'poster1.jpg'),
          ),
          ArtworkDescriptor(
            id: 'preview-logo-show',
            type: 'logo',
            language: 'zh',
            source: ResourceRef('test', 'logo1.png'),
          ),
        ],
      ),
      sourceKey: 'tmdb',
      authority: 100,
      expectedRevision: library.metadata.revision(show),
      operationId: 'preview-show',
      select: true,
    ),
  );
  for (final (i, (title, overview)) in previewEpisodes.indexed) {
    final episode =
        library
                .query(search: title)
                .firstWhere((m) => m['title'] == title)['id']
            as String;
    ids.add(episode);
    library.transaction(
      () => library.metadata.apply(
        episode,
        MetadataRecord(
          ref: MetadataRef('tmdb', MediaKind.episode, 'preview-e$i'),
          fields: {
            'kind': 'episode',
            'title': title,
            'overview': overview,
            'runtime': 46 + i * 2,
            'season': 1,
            'episode': i + 1,
          },
          artwork: [
            ArtworkDescriptor(
              id: 'preview-still-$i',
              type: 'thumbnail',
              source: ResourceRef('test', 'ep$i.jpg'),
            ),
          ],
        ),
        sourceKey: 'tmdb',
        authority: 100,
        expectedRevision: library.metadata.revision(episode),
        operationId: 'preview-e$i',
        select: true,
      ),
    );
    if (i < 2) {
      library.setWatched(episode, true);
    } else if (i == 2) {
      final resource = library.versionList(episode).first.id;
      library.saveProgress(
        resource,
        library.beginSession(resource),
        Duration(minutes: i < 2 ? 46 + i * 2 : 12),
        Duration(minutes: 46 + i * 2),
      );
    }
  }
  await tester.runAsync(() async {
    // The app's artwork cache, wherever the server environment puts it.
    final directory = Directory('${(await appCacheDirectory()).path}/artwork');
    await directory.create(recursive: true);
    final service = ArtworkService(
      PreviewSources(images),
      directory: directory,
    );
    for (final id in ids) {
      for (final art in library.metadata.artworkCandidates(id)) {
        final bytes = images[art.source?.id];
        if (bytes != null) {
          await File('${directory.path}/${service.cacheKey(art)}')
              .writeAsBytes(bytes);
        }
      }
    }
    service.dispose();
  });
  return (library: library, images: images);
}
