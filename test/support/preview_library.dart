import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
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
  '北岸灯塔',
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
  Future<List<int>> readAttachment(
    ResourceRef ref, {
    int maxBytes = 1024 * 1024,
  }) async =>
      images[ref.id] ?? await super.readAttachment(ref, maxBytes: maxBytes);
  @override
  Future<PlayableStream> resolve(ResourceRef ref) async =>
      PlayableStream(Uri.parse('https://example.test/movie.mp4'));
}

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
      for (final name in ['poster$i.jpg', 'backdrop$i.jpg', 'logo$i.png']) {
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
