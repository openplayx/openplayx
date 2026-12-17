import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/assistant/conversation/assistant_store.dart';
import 'package:openplayx/assistant/conversation/conversation_coordinator.dart';
import 'package:openplayx/assistant/plugins/external/external_file_transfer.dart';
import 'package:openplayx/assistant/plugins/external/external_service_registry.dart';
import 'package:openplayx/assistant/plugins/external/external_video_capabilities.dart';
import 'package:openplayx/assistant/plugins/tools/tool_registry.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/playback/controllers/player_controller.dart';
import 'package:openplayx/capabilities/playback/models/player_state.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/core/models/text_model.dart';
import 'package:openplayx/data/files/local_media_picker.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/assistant/state/ai_chat_part.dart';
import 'package:openplayx/presentation/assistant/widgets/ai_tool_execution_card.dart';
import 'package:openplayx/presentation/assistant/widgets/external_download_tasks_view.dart';
import 'package:openplayx/presentation/library/library_search_page.dart';
import 'package:openplayx/presentation/library/media_detail_page.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/shared/foundations/theme/app_theme.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:sqlite3/sqlite3.dart';

import '../support/fake_sources.dart';
import 'player/player_page_test.dart' show FakeBackend;

class _NoopModel implements TextModelCapability {
  @override
  Stream<ModelDelta> infer(ModelInferenceRequest request) =>
      const Stream.empty();
}

class _VolumeFakeBackend extends FakeBackend {
  @override
  Future<void> setVolume(int volume) async {
    await super.setVolume(volume);
    value = PlayerSnapshot(
      status: value.status,
      position: value.position,
      duration: value.duration,
      canSeek: value.canSeek,
      videoSize: value.videoSize,
      isBuffering: value.isBuffering,
      speed: value.speed,
      volume: volume,
    );
  }
}

class _FailingBackend extends FakeBackend {
  _FailingBackend(this.errorToThrow);
  final Object errorToThrow;
  @override
  Future<void> open(Uri uri) async {
    throw errorToThrow;
  }
}

class _StaticSources extends SourceManager {
  _StaticSources(this._configs);
  final List<SourceConfig> _configs;
  @override
  List<SourceConfig> get configs => _configs;
  @override
  Future<void> load() async {}
}

class _ManyEpisodesSources extends Sources {
  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) async {
    if (request.node == null) {
      return const BrowseResult([
        SourceEntry(
          ResourceRef('s', 'show'),
          'Test Series',
          isFolder: true,
          media: SourceMediaInfo(
            id: 'show',
            title: 'Test Series',
            kind: 'series',
          ),
        ),
      ]);
    }
    if (request.node!.id == 'show') {
      return const BrowseResult([
        SourceEntry(
          ResourceRef('s', 's1'),
          'Season 1',
          isFolder: true,
          media: SourceMediaInfo(
            id: 's1',
            title: 'Season 1',
            kind: 'season',
            parentId: 'show',
            season: 1,
          ),
        ),
      ]);
    }
    return BrowseResult([
      for (var i = 1; i <= 25; i++)
        SourceEntry(
          ResourceRef('s', 'e$i.mkv'),
          'e$i.mkv',
          isFolder: false,
          size: 1024 * 1024 * 100,
          media: SourceMediaInfo(
            id: 'e$i',
            title: 'Episode Title $i',
            kind: 'episode',
            parentId: 's1',
            season: 1,
            episode: i,
          ),
        ),
    ]);
  }
}

Widget _host(Widget child) => ShadApp.custom(
  theme: AppTheme.light,
  darkTheme: AppTheme.dark,
  themeMode: ThemeMode.light,
  appBuilder: (context) => MaterialApp(
    theme: Theme.of(context),
    locale: const Locale('en'),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const [
      GlobalShadLocalizations.delegate,
      ...AppLocalizations.localizationsDelegates,
    ],
    builder: (context, child) => ShadAppBuilder(child: child!),
    home: child,
  ),
);

void main() {
  group('[06-04.2] Episode list header and scroll preservation', () {
    testWidgets(
      'shows season + episode count and preserves scroll position after playing an episode',
      (tester) async {
        tester.view.physicalSize = const Size(1000, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        final db = sqlite3.openInMemory();
        final cfgDb = sqlite3.openInMemory();
        final sources = _ManyEpisodesSources();
        final library = LibraryService(db, configuration: cfgDb);
        final artwork = ArtworkService(sources);
        addTearDown(() async {
          artwork.dispose();
          library.close();
          await sources.dispose();
          db.close();
          cfgDb.close();
        });

        final fs = library.addFileSource('s');
        await tester.runAsync(() => library.scan(fs, sources));
        final seriesItem = library.query().firstWhere(
          (m) => m['title'] == 'Test Series',
        );
        final played = <String>[];

        await tester.pumpWidget(
          _host(
            MediaDetailPage(
              service: library,
              sources: sources,
              artwork: artwork,
              media: seriesItem,
              resourceLabel: (_) => 'NAS',
              play: (context, version) async {
                played.add(version.ref.id);
                await Navigator.of(context).push<void>(
                  MaterialPageRoute(
                    builder: (c) => Scaffold(
                      body: Center(
                        child: ElevatedButton(
                          key: const ValueKey('mock-player-back'),
                          onPressed: () => Navigator.of(c).pop(),
                          child: const Text('Close Player'),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Tap "View all" to open the episode list.
        final viewAll = find.byKey(const ValueKey('detail-view-all-episodes'));
        await tester.ensureVisible(viewAll);
        await tester.tap(viewAll);
        await tester.pumpAndSettle();

        // Header shows both season and episode count.
        expect(find.text('Season 1 · 25 episodes'), findsOneWidget);

        // Scroll down the episode list.
        final listView = find.byType(ListView);
        await tester.drag(listView, const Offset(0, -600));
        await tester.pumpAndSettle();
        final scrollable = tester.state<ScrollableState>(
          find.descendant(of: listView, matching: find.byType(Scrollable)),
        );
        final offsetBeforePlay = scrollable.position.pixels;
        expect(offsetBeforePlay, greaterThan(100));

        // Tap an episode row cleanly inside the visible viewport to play.
        final visibleEpisode = find.textContaining('Episode Title 12');
        await tester.tap(visibleEpisode);
        await tester.pumpAndSettle();

        expect(played, isNotEmpty);
        expect(find.byKey(const ValueKey('mock-player-back')), findsOneWidget);

        // Return from playback.
        await tester.tap(find.byKey(const ValueKey('mock-player-back')));
        await tester.pumpAndSettle();

        // Still on the episode list route with the exact scroll offset preserved.
        expect(find.text('Season 1 · 25 episodes'), findsOneWidget);
        final scrollableAfter = tester.state<ScrollableState>(
          find.descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          ),
        );
        expect(scrollableAfter.position.pixels, closeTo(offsetBeforePlay, 1.0));
      },
    );
  });

  group('[07-01.2] Mobile player clarity & direct subtitle/audio entries', () {
    testWidgets(
      'shows clear top bar tooltips/mute toggle and direct subtitle/audio buttons',
      (tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          debugDefaultTargetPlatformOverride = null;
          tester.view.reset();
        });

        final backend = _VolumeFakeBackend();
        final sources = SourceManager();
        addTearDown(() async {
          await sources.dispose();
        });

        final playerKey = GlobalKey<PlayerPageState>();
        await tester.pumpWidget(
          _host(
            PlayerPage(
              key: playerKey,
              backend: backend,
              sourceManager: sources,
              onAssistantPressed: () {},
              pickMedia: () async =>
                  LocalMedia(Uri.file('/tmp/demo.mp4'), 'demo.mp4'),
            ),
          ),
        );
        await tester.pump();
        await playerKey.currentState!.openFile();
        await tester.pump(const Duration(milliseconds: 100));

        // Top bar tooltips are clear and accurate.
        expect(find.byTooltip('Back'), findsOneWidget);
        expect(find.byTooltip('Mute'), findsOneWidget);
        expect(find.byTooltip('More playback settings'), findsOneWidget);
        expect(find.byTooltip('Ask'), findsOneWidget);

        // Tapping Mute updates tooltip to Unmute.
        await tester.tap(find.byKey(const ValueKey('player-mute')));
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.byTooltip('Unmute'), findsOneWidget);

        // Direct Audio Track & Subtitles buttons exist in mobile controls.
        expect(find.byKey(const ValueKey('player-audio')), findsOneWidget);
        expect(find.byKey(const ValueKey('player-subtitles')), findsOneWidget);
        expect(find.byTooltip('Audio track'), findsOneWidget);
        expect(find.byTooltip('Subtitles'), findsOneWidget);

        // Tapping Subtitles opens the subtitles sheet directly.
        await tester.tap(find.byKey(const ValueKey('player-subtitles')));
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.byKey(const Key('panel-subtitles')), findsOneWidget);

        // Close sheet and tap Audio Track to open audio sheet directly.
        await tester.tap(find.byKey(const Key('panel-barrier')));
        await tester.pump(const Duration(milliseconds: 100));
        await tester.tap(find.byKey(const ValueKey('player-audio')));
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.byKey(const Key('panel-audio')), findsOneWidget);
      },
    );
  });

  group('[07-03.1] Playback error classification & recovery UI', () {
    test('PlayerController.classifyError maps network, auth, notFound, format', () {
      expect(
        PlayerController.classifyError(const SocketException('unreachable')),
        PlayerError.network,
      );
      expect(
        PlayerController.classifyError(TimeoutException('timed out')),
        PlayerError.network,
      );
      expect(
        PlayerController.classifyError(const HttpException('502 Bad Gateway')),
        PlayerError.network,
      );
      expect(
        PlayerController.classifyError(
          const PluginException('networkUnavailable', 'offline'),
        ),
        PlayerError.network,
      );
      expect(
        PlayerController.classifyError(
          const PluginException('rateLimited', '429'),
        ),
        PlayerError.network,
      );
      expect(
        PlayerController.classifyError(
          const PluginException('authRequired', 'expired'),
        ),
        PlayerError.authOrPermission,
      );
      expect(
        PlayerController.classifyError(
          const PluginException('permissionDenied', 'denied'),
        ),
        PlayerError.authOrPermission,
      );
      expect(
        PlayerController.classifyError(const HttpException('403 Forbidden')),
        PlayerError.authOrPermission,
      );
      expect(
        PlayerController.classifyError(
          const FileSystemException('No such file', '/a.mkv'),
        ),
        PlayerError.notFound,
      );
      expect(
        PlayerController.classifyError(const HttpException('404 Not Found')),
        PlayerError.notFound,
      );
      expect(
        PlayerController.classifyError(
          const PluginException('notFound', 'missing'),
        ),
        PlayerError.notFound,
      );
      expect(
        PlayerController.classifyError(
          const PluginException('unsupported', 'codec'),
        ),
        PlayerError.unsupportedFormat,
      );
      expect(
        PlayerController.classifyError(UnsupportedError('hevc unsupported')),
        PlayerError.unsupportedFormat,
      );
      expect(
        PlayerController.classifyError(
          const MediaInputUnsupported(MediaInputProblem.protectedAudio),
        ),
        PlayerError.protectedAudio,
      );
    });

    testWidgets(
      'mobile playback error shows classified reason, hint, retry and back to details',
      (tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          debugDefaultTargetPlatformOverride = null;
          tester.view.reset();
        });

        final backend = _FailingBackend(const SocketException('network down'));
        final sources = SourceManager();
        addTearDown(() async {
          await sources.dispose();
        });

        var exited = false;
        final playerKey = GlobalKey<PlayerPageState>();
        await tester.pumpWidget(
          _host(
            PlayerPage(
              key: playerKey,
              backend: backend,
              sourceManager: sources,
              showBack: true,
              onExit: () => exited = true,
              pickMedia: () async =>
                  LocalMedia(Uri.file('/tmp/broken.mp4'), 'broken.mp4'),
            ),
          ),
        );
        await tester.pump();
        await playerKey.currentState!.openFile();
        await tester.pumpAndSettle();

        expect(find.text('Network connection failed'), findsOneWidget);
        expect(
          find.text('Check your network or server connection and try again.'),
          findsOneWidget,
        );
        expect(find.byKey(const ValueKey('player-retry')), findsOneWidget);
        expect(find.byKey(const ValueKey('player-error-back')), findsOneWidget);

        await tester.tap(find.byKey(const ValueKey('player-error-back')));
        await tester.pumpAndSettle();
        expect(exited, isTrue);
      },
    );
  });

  group('[08-01][08-02][补-08-01][补-08-02] External video search & downloads', () {
    ExternalService searchOnlyService() => const ExternalService(
      id: 'ext-search-1',
      name: 'Media Index',
      baseUrl: 'https://search.example.com',
      endpoint: 'https://search.example.com/mcp',
      serverName: 'media-index',
      tools: ['video_search'],
      toolDefs: [
        {
          'name': 'video_search',
          'description': 'Search external videos',
          'inputSchema': {
            'type': 'object',
            'properties': {
              'query': {'type': 'string'},
            },
          },
          'annotations': {'readOnlyHint': true},
        },
      ],
      available: true,
    );

    ExternalService downloadService() => const ExternalService(
      id: 'ext-dl-1',
      name: 'Remote Downloader',
      baseUrl: 'https://dl.example.com',
      endpoint: 'https://dl.example.com/mcp',
      serverName: 'remote-dl',
      tools: ['create_download_task'],
      toolDefs: [
        {
          'name': 'create_download_task',
          'description': 'Create a video download task',
          'inputSchema': {
            'type': 'object',
            'properties': {
              'url': {'type': 'string'},
            },
          },
        },
      ],
      available: true,
    );

    testWidgets(
      '[08-01][08-02] LibrarySearchPage hides external search & download entries when no compatible MCP is configured',
      (tester) async {
        final db = sqlite3.openInMemory();
        final cfgDb = sqlite3.openInMemory();
        final sources = _StaticSources(const []);
        final library = LibraryService(
          db,
          configuration: cfgDb,
          startSync: false,
          ownWriter: true,
        );
        final registry = ExternalServiceRegistry(db: cfgDb);
        await registry.load();
        final transfers = ExternalFileTransfers(
          db: db,
          services: registry,
          sources: sources,
        );
        addTearDown(() async {
          library.close();
          await sources.dispose();
          db.close();
          cfgDb.close();
        });

        await tester.pumpWidget(
          _host(
            LibrarySearchPage(
              service: library,
              sources: sources,
              onPlay: (_) {},
              externalServices: registry,
              transfers: transfers,
              onExternalSearch: () {},
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 100));

        // Local library search is present.
        expect(find.byKey(const ValueKey('library-search-input')), findsOneWidget);
        // Neither external search nor download tasks entry is shown.
        expect(
          find.byKey(const ValueKey('external-video-search-entry')),
          findsNothing,
        );
        expect(
          find.byKey(const ValueKey('video-download-tasks-entry')),
          findsNothing,
        );

        // Configure a search-only MCP -> external search appears, download entry stays hidden.
        await registry.save(searchOnlyService(), token: 'tok');
        await tester.pump(const Duration(milliseconds: 100));
        expect(
          find.byKey(const ValueKey('external-video-search-entry')),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey('video-download-tasks-entry')),
          findsNothing,
        );

        // Configure a download MCP -> download tasks entry appears.
        await registry.save(downloadService(), token: 'tok2');
        await tester.pump(const Duration(milliseconds: 100));
        expect(
          find.byKey(const ValueKey('video-download-tasks-entry')),
          findsOneWidget,
        );

        await tester.pumpWidget(const SizedBox.shrink());
        await tester.runAsync(transfers.dispose);
      },
    );

    test(
      '[补-08-01] ExternalVideoCapabilities decouples search and download + requires writable source & locator',
      () async {
        final cfgDb = sqlite3.openInMemory();
        final registry = ExternalServiceRegistry(db: cfgDb);
        await registry.load();
        await registry.save(searchOnlyService(), token: 'tok');

        final readOnlySources = _StaticSources(const [
          SourceConfig(
            id: 'src-plex',
            kind: SourceKind.plex,
            name: 'Plex',
            address: 'https://plex.example.com',
            enabled: true,
          ),
        ]);

        final writableSources = _StaticSources(const [
          SourceConfig(
            id: 'src-smb',
            kind: SourceKind.smb,
            name: 'Home NAS',
            address: 'smb://nas.local/media',
            enabled: true,
          ),
        ]);

        addTearDown(() async {
          await readOnlySources.dispose();
          await writableSources.dispose();
          cfgDb.close();
        });

        final downloadableItem = {
          'title': 'Sample Movie',
          'magnet': 'magnet:?xt=urn:btih:12345',
        };
        final nonDownloadableItem = {'title': 'Info Only', 'year': 2025};

        // 1. Search-only MCP (no download service) -> cannot create download.
        final capSearchOnly = ExternalVideoCapabilities(
          services: registry,
          sources: writableSources,
        );
        expect(capSearchOnly.hasVideoSearch, isTrue);
        expect(capSearchOnly.hasVideoDownload, isFalse);
        expect(
          capSearchOnly.downloadEligibilityFor(downloadableItem),
          CreateDownloadEligibility.noDownloadService,
        );

        // 2. Add download MCP, but only read-only source -> noWritableSource.
        await registry.save(downloadService(), token: 'tok2');
        final capNoWritable = ExternalVideoCapabilities(
          services: registry,
          sources: readOnlySources,
        );
        expect(capNoWritable.hasVideoDownload, isTrue);
        expect(capNoWritable.hasWritableSource, isFalse);
        expect(
          capNoWritable.downloadEligibilityFor(downloadableItem),
          CreateDownloadEligibility.noWritableSource,
        );

        // 3. Download MCP + writable source + item without locator -> resultNotDownloadable.
        final capReady = ExternalVideoCapabilities(
          services: registry,
          sources: writableSources,
        );
        expect(
          capReady.downloadEligibilityFor(nonDownloadableItem),
          CreateDownloadEligibility.resultNotDownloadable,
        );

        // 4. Download MCP + writable source + downloadable item -> eligible!
        expect(
          capReady.downloadEligibilityFor(downloadableItem),
          CreateDownloadEligibility.eligible,
        );
        expect(capReady.canCreateDownloadForResult(downloadableItem), isTrue);
      },
    );

    testWidgets(
      '[补-08-01][补-08-02] AiToolExecutionCard hides create-download without downloader and separates transfer completion from playability',
      (tester) async {
        tester.view.physicalSize = const Size(900, 1200);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        final db = sqlite3.openInMemory();
        final cfgDb = sqlite3.openInMemory();
        final registry = ExternalServiceRegistry(db: cfgDb);
        await registry.load();
        await registry.save(searchOnlyService(), token: 'tok');
        final sources = _StaticSources(const [
          SourceConfig(
            id: 'src-smb',
            kind: SourceKind.smb,
            name: 'My Home NAS',
            address: 'smb://nas.local/media',
            enabled: true,
          ),
        ]);
        final store = AssistantStore(db, configuration: cfgDb);
        final coordinator = ConversationCoordinator(
          store: store,
          gateway: ToolGateway(ToolRegistry()),
          model: () async => _NoopModel(),
          context: () => {},
        );
        addTearDown(() async {
          coordinator.dispose();
          await sources.dispose();
          db.close();
          cfgDb.close();
        });

        final turn = ConversationTurn('t1', const [], status: 'completed');

        // Case A: Search result with search-only MCP -> NO create-download button.
        final searchPart = AiChatPart(
          id: 'p-search',
          turn: turn,
          kind: AiPartKind.tool,
          tool: 'mcp_search_video_search',
          phase: AiToolPhase.success,
          data: const {
            'results': [
              {
                'title': 'Dune Part Two',
                'magnet': 'magnet:?xt=urn:btih:abcdef',
              },
            ],
          },
        );

        await tester.pumpWidget(
          _host(
            Scaffold(
              body: AiToolExecutionCard(
                part: searchPart,
                coordinator: coordinator,
                onCreateDownload: (_) async {},
                videoCapabilities: ExternalVideoCapabilities(
                  services: registry,
                  sources: sources,
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byType(AiToolExecutionCard));
        await tester.pumpAndSettle();

        expect(find.text('Dune Part Two'), findsOneWidget);
        expect(find.byKey(const ValueKey('create-download-task')), findsNothing);

        // Case B: Completed transfer (100% / succeeded) WITHOUT accessible path ->
        // shows awaiting path notice, hides Play Now & Add to Library!
        final awaitingPart = AiChatPart(
          id: 'p-awaiting',
          turn: turn,
          kind: AiPartKind.tool,
          tool: 'external_file_save_to_source',
          phase: AiToolPhase.success,
          data: const {
            'task_id': 'transfer-1',
            'resource_name': 'movie.mkv',
            'status': 'succeeded',
            'progress': 1.0,
            'transferred_bytes': 10485760,
            'total_bytes': 10485760,
          },
        );

        await tester.pumpWidget(
          _host(
            Scaffold(
              body: AiToolExecutionCard(
                part: awaitingPart,
                coordinator: coordinator,
                onOpenMedia: (_) async {},
                onAddToLibrary: (_) async {},
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byType(AiToolExecutionCard));
        await tester.pumpAndSettle();

        // Human-readable formatted bytes (10.0 MB / 10.0 MB), not raw bytes.
        expect(find.text('10.0 MB / 10.0 MB'), findsOneWidget);
        expect(
          find.byKey(const ValueKey('transfer-awaiting-path')),
          findsOneWidget,
        );
        expect(
          find.text('Transfer completed, waiting for an accessible path'),
          findsOneWidget,
        );
        expect(find.byKey(const ValueKey('transfer-play-now')), findsNothing);
        expect(
          find.byKey(const ValueKey('transfer-add-to-library')),
          findsNothing,
        );

        // Case C: Completed transfer WITH accessible playable path ->
        // shows Play Now and Add to Library, hides awaiting path notice.
        final playableTask = <String, dynamic>{
          'task_id': 'transfer-2',
          'resource_name': 'movie_ready.mkv',
          'status': 'succeeded',
          'progress': 1.0,
          'transferred_bytes': 10485760,
          'total_bytes': 10485760,
          'target_instance_id': 'src-smb',
          'folder': 'OpenPlayX/Downloads',
          'ref': 'ref-ready-1',
        };
        await tester.pumpWidget(
          _host(
            Scaffold(
              body: ExternalTransferDetailSheet(
                task: playableTask,
                sources: sources,
                onPlayMedia: (_) async {},
                onAddToLibrary: (_) async {},
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byKey(const ValueKey('transfer-awaiting-path')), findsNothing);
        expect(find.byKey(const ValueKey('transfer-play-now')), findsOneWidget);
        expect(
          find.byKey(const ValueKey('transfer-add-to-library')),
          findsOneWidget,
        );
        expect(find.textContaining('My Home NAS'), findsOneWidget);
      },
    );
  });
}
