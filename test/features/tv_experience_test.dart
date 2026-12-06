import 'dart:io';
import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/shell/app_shell.dart';
import 'package:openplayx/presentation/shell/navigation/app_navigation.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/data/files/local_media_picker.dart';
import 'package:openplayx/presentation/library/media_detail_page.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_action.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_style.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import '../app_test_host.dart';
import '../support/fake_sources.dart';
import '../support/library_test_helpers.dart';
import 'player/player_page_test.dart' show FakeBackend;

class TvPreviewPaths extends PathProviderPlatform {
  TvPreviewPaths(this.directory);
  final String directory;
  @override
  Future<String?> getApplicationCachePath() async => directory;
  @override
  Future<String?> getApplicationSupportPath() async => '$directory/support';
}

class TvSources extends Sources {
  TvSources({this.images = const {}});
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

void main() {
  void screenSize(WidgetTester tester, Size size) {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.reset);
  }

  Future<void> key(WidgetTester tester, LogicalKeyboardKey key) async {
    await tester.sendKeyEvent(key);
    await tester.pumpAndSettle();
  }

  Widget host(Widget child) =>
      AppExperience(television: true, child: TestApp(home: child));

  testWidgets(
    'TV canvas and navigation proportions agree across runner densities',
    (tester) async {
      final positions = <Rect>[];
      for (final size in [const Size(960, 540), const Size(1920, 1080)]) {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = size;
        await tester.pumpWidget(
          host(
            Scaffold(
              body: Column(
                children: [
                  TvNavigation(selected: 0, onSelected: (_) {}),
                  Expanded(
                    child: Builder(
                      builder: (context) {
                        expect(
                          MediaQuery.sizeOf(context),
                          const Size(1280, 720),
                        );
                        expect(
                          MediaQuery.devicePixelRatioOf(context),
                          size.width / TvStyle.canvasWidth,
                        );
                        return const SizedBox.expand();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final rect = tester.getRect(find.byKey(const ValueKey('tv-nav-home')));
        positions.add(
          Rect.fromLTWH(
            rect.left / size.width,
            rect.top / size.height,
            rect.width / size.width,
            rect.height / size.height,
          ),
        );
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
      }
      expect(positions[0].left, closeTo(positions[1].left, .001));
      expect(positions[0].width, closeTo(positions[1].width, .001));
      tester.view.reset();
    },
  );

  testWidgets('remote select activates once; route pop restores tile focus', (
    tester,
  ) async {
    final node = FocusNode();
    addTearDown(node.dispose);
    var opens = 0;
    await tester.pumpWidget(
      host(
        Builder(
          builder: (context) => Scaffold(
            body: TvAction(
              focusNode: node,
              autofocus: true,
              onPressed: () {
                opens++;
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => Scaffold(
                      body: TvAction(
                        autofocus: true,
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Back'),
                      ),
                    ),
                  ),
                );
              },
              child: const Text('Movie'),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.select);
    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.select);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(opens, 1);
    await key(tester, LogicalKeyboardKey.enter);
    expect(node.hasFocus, isTrue);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
    'TV seek previews, cancels, commits; panel traps and restores focus',
    (tester) async {
      screenSize(tester, const Size(1280, 720));
      final backend = FakeBackend();
      await tester.pumpWidget(
        host(
          PlayerPage(
            backend: backend,
            pickMedia: () async => LocalMedia(Uri.file('/demo.mp4'), 'Demo'),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.state<PlayerPageState>(find.byType(PlayerPage)).openFile();
      await tester.pumpAndSettle();
      void focus(String id) => tester
          .widget<TvAction>(find.byKey(ValueKey('tv-player-$id')))
          .focusNode!
          .requestFocus();
      focus('play');
      await tester.pump();
      await key(tester, LogicalKeyboardKey.arrowRight);
      expect(backend.seeks, isEmpty, reason: 'arrows navigate controls');
      expect(backend.volumes, isEmpty, reason: 'arrows do not change volume');
      focus('seek');
      await tester.pump();
      await key(tester, LogicalKeyboardKey.arrowRight);
      expect(backend.seeks, isEmpty, reason: 'preview is not a backend seek');
      await key(tester, LogicalKeyboardKey.escape);
      expect(backend.seeks, isEmpty);
      await key(tester, LogicalKeyboardKey.arrowRight);
      await key(tester, LogicalKeyboardKey.select);
      expect(backend.seeks, [const Duration(seconds: 10)]);
      focus('subtitles');
      await tester.pump();
      await key(tester, LogicalKeyboardKey.select);
      expect(find.byKey(const ValueKey('tv-panel-subtitles')), findsOneWidget);
      for (var i = 0; i < 4; i++) {
        await key(tester, LogicalKeyboardKey.arrowLeft);
      }
      final focused = FocusManager.instance.primaryFocus!.context!;
      expect(focused.findAncestorWidgetOfExactType<FocusScope>(), isNotNull);
      expect(
        find.ancestor(
          of: find.byWidget(focused.widget),
          matching: find.byKey(const ValueKey('tv-panel-subtitles')),
        ),
        findsOneWidget,
      );
      await key(tester, LogicalKeyboardKey.escape);
      expect(
        tester
            .widget<TvAction>(find.byKey(const ValueKey('tv-player-subtitles')))
            .focusNode!
            .hasFocus,
        isTrue,
      );
      await key(tester, LogicalKeyboardKey.escape);
      expect(find.byKey(const ValueKey('tv-player-play')), findsNothing);
      await key(tester, LogicalKeyboardKey.enter);
      expect(find.byKey(const ValueKey('tv-player-play')), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'real library: home to detail to playback and back using remote',
    (tester) async {
      screenSize(tester, const Size(1280, 720));
      final library = LibraryService(sqlite3.openInMemory());
      addTearDown(library.close);
      final id = library.register(
        const SourceEntry(
          ResourceRef('test', '/movie.mkv'),
          'TV movie',
          isFolder: false,
        ),
      );
      addToLibrary(library, id);
      final backend = FakeBackend();
      final capture = GlobalKey();
      const previewDirectory = String.fromEnvironment('OPX_TV_PREVIEW_DIR');
      const artDirectory = String.fromEnvironment('OPX_TV_PREVIEW_ART_DIR');
      final images = <String, List<int>>{};
      if (artDirectory.isNotEmpty) {
        final previousPaths = PathProviderPlatform.instance;
        final cache = await tester.runAsync(
          () => Directory.systemTemp.createTemp('tv-preview-art-'),
        );
        PathProviderPlatform.instance = TvPreviewPaths(cache!.path);
        addTearDown(() async {
          PathProviderPlatform.instance = previousPaths;
          await cache.delete(recursive: true);
        });
        await tester.runAsync(() async {
          for (final name in [
            'backdrop.png',
            for (var i = 0; i < 6; i++) 'poster$i.png',
          ]) {
            images[name] = await File('$artDirectory/$name').readAsBytes();
          }
        });
        void metadata(String media, String title, int index) =>
            library.transaction(
              () => library.metadata.apply(
                media,
                MetadataRecord(
                  ref: MetadataRef('tmdb', MediaKind.movie, 'preview-$index'),
                  fields: {
                    'kind': 'movie',
                    'title': title,
                    'year': 2026,
                    'overview': '沿着山脊与海岸，寻找一段被时间遗忘的旅程。一次意外的相遇，让远方的故事重新开始。',
                    'genres': ['剧情', '冒险'],
                    'runtime': 124,
                    'ratings': {
                      'tmdb': {'value': 8.2, 'max': 10},
                    },
                  },
                  artwork: [
                    ArtworkDescriptor(
                      id: 'tv-preview-backdrop-$index',
                      type: 'backdrop',
                      source: const ResourceRef('test', 'backdrop.png'),
                    ),
                    ArtworkDescriptor(
                      id: 'tv-preview-poster-$index',
                      type: 'poster',
                      source: ResourceRef('test', 'poster$index.png'),
                    ),
                  ],
                ),
                sourceKey: 'tmdb',
                authority: 100,
                expectedRevision: 0,
                operationId: 'tv-preview-$index',
                select: true,
              ),
            );
        metadata(id, '远山来信', 0);
        for (final (index, title) in [
          '海岸线',
          '夜航',
          '山间的风',
          '最后一站',
          '漫长的夏日',
        ].indexed) {
          final media = library.register(
            SourceEntry(
              ResourceRef('test', '/preview-$index.mkv'),
              title,
              isFolder: false,
            ),
          );
          addToLibrary(library, media);
          metadata(media, title, index + 1);
        }
        await tester.runAsync(() async {
          final directory = Directory('${cache.path}/artwork');
          await directory.create(recursive: true);
          final service = ArtworkService(
            TvSources(images: images),
            directory: directory,
          );
          for (final row in library.query()) {
            for (final type in ['poster', 'backdrop']) {
              final art = library.metadata.selectedArtwork(
                row['id'] as String,
                type: type,
              );
              if (art == null) continue;
              final bytes = images[art.source?.id];
              if (bytes != null) {
                await File('${directory.path}/${service.cacheKey(art)}')
                    .writeAsBytes(bytes);
              }
            }
          }
          service.dispose();
        });
        library.db.execute(
          'UPDATE memberships SET added_at=? WHERE media_id=?',
          [DateTime.now().millisecondsSinceEpoch + 60000, id],
        );
      }
      if (previewDirectory.isNotEmpty) {
        await tester.runAsync(() async {
          final manifest = jsonDecode(
            await rootBundle.loadString('FontManifest.json'),
          ) as List;
          for (final font in manifest) {
            final loader = FontLoader(font['family'] as String);
            for (final asset in font['fonts'] as List) {
              loader.addFont(
                rootBundle.load(Uri.decodeFull(asset['asset'] as String)),
              );
            }
            await loader.load();
          }
          const fontPath = String.fromEnvironment('OPX_TV_PREVIEW_FONT');
          if (fontPath.isNotEmpty) {
            final bytes = ByteData.sublistView(
              await File(fontPath).readAsBytes(),
            );
            for (final family in ['PingFang SC', 'Ahem']) {
              await (FontLoader(family)..addFont(Future.value(bytes))).load();
            }
          }
        });
      }
      Future<void> screenshot(String name) async {
        const directory = String.fromEnvironment('OPX_TV_PREVIEW_DIR');
        if (directory.isEmpty) return;
        await tester.runAsync(() async {
          final boundary =
              capture.currentContext!.findRenderObject()!
                  as RenderRepaintBoundary;
          final image = await boundary.toImage();
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          await File('$directory/$name.png')
              .writeAsBytes(bytes!.buffer.asUint8List());
          image.dispose();
        });
      }

      await tester.pumpWidget(
        RepaintBoundary(
          key: capture,
          child: host(
            AppShell(
              library: library,
              sources: TvSources(images: images),
              backend: backend,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(TvNavigation), findsOneWidget);
      expect(find.byType(AppBottomBar), findsNothing);
      if (images.isNotEmpty) {
        await tester.runAsync(() async {
          for (var i = 0; i < 8; i++) {
            await Future<void>.delayed(const Duration(milliseconds: 100));
            await tester.pump(const Duration(milliseconds: 150));
          }
        });
      }
      await screenshot('tv-home');
      // With artwork the featured hero takes the first focus; the rows are
      // one press below it.
      if (find
          .byKey(const ValueKey('tv-home-hero-play'))
          .evaluate()
          .isNotEmpty) {
        await key(tester, LogicalKeyboardKey.arrowDown);
      }
      await key(tester, LogicalKeyboardKey.select);
      expect(find.byType(MediaDetailPage), findsOneWidget);
      expect(find.byKey(const ValueKey('tv-detail-play')), findsOneWidget);
      await screenshot('tv-detail');
      await key(tester, LogicalKeyboardKey.select);
      expect(backend.opened, [Uri.parse('https://example.test/movie.mp4')]);
      expect(find.byKey(const ValueKey('tv-player-play')), findsOneWidget);
      await screenshot('tv-player');
      await key(tester, LogicalKeyboardKey.escape);
      await key(tester, LogicalKeyboardKey.escape);
      expect(find.byKey(const ValueKey('tv-detail-play')), findsOneWidget);
      expect(backend.stops, 1);
      await key(tester, LogicalKeyboardKey.select);
      expect(
        backend.opened.length,
        2,
        reason: 'return restores detail play focus',
      );
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('tv-player-play')), findsNothing);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(backend.stops, 2);
      await key(tester, LogicalKeyboardKey.escape);
      expect(find.byType(MediaDetailPage), findsNothing);
      await key(tester, LogicalKeyboardKey.select);
      expect(
        find.byKey(const ValueKey('tv-detail-play')),
        findsOneWidget,
        reason: 'detail pop restores the original home tile',
      );
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );
}
