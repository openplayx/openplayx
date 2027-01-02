import 'dart:async';
import 'dart:io';
import 'dart:ui' show ImageFilter, TileMode;

import '../../data/analytics/analytics_service.dart';
import '../../data/configuration/configuration_database.dart';
import '../shared/foundations/theme/app_background.dart';
import '../../app/snapshot_tour.dart';
import '../shared/adaptive/snapshot_navigation.dart';
import '../../data/analytics/analytics_navigation_observer.dart';

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../l10n/generated/app_localizations.dart';

import 'package:shadcn_ui/shadcn_ui.dart';

import '../shared/components/states/content_state.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/adaptive/app_experience.dart';

import 'package:openplayx_playback/playback.dart';

import '../../core/capabilities/source_capability.dart';
import '../../core/models/text_model.dart';
import '../../data/files/local_media_picker.dart';
import '../../capabilities/playback/playback_launcher.dart';
import '../../capabilities/sources/source_manager.dart';
import '../library/home_page.dart';
import '../library/library_search_page.dart';
import '../shared/components/surfaces/media_canvas.dart';
import '../sources/add_video_page.dart';
import 'navigation/app_destination.dart';
import 'adaptations/desktop/app_sidebar.dart';
import '../../data/sources/source_config.dart';
import '../player/player_page.dart';
import '../../capabilities/playback/adapters/player_engines.dart';
import '../sources/source_page.dart';
import '../../capabilities/artwork/artwork_service.dart';
import '../../capabilities/library/library_service.dart';
import '../../capabilities/metadata/metadata_runtime.dart';
import 'adaptations/tv/tv_navigation.dart';
import 'navigation/shell_navigation.dart';
import 'state/shell_layout.dart';
import 'state/snapshot_media.dart';
import 'welcome_page.dart';
import '../settings/settings_page.dart';
import '../settings/billing_page.dart';
import '../settings/app_update_widgets.dart';
import '../../data/updates/app_update_service.dart';
import '../settings/app_theme_controller.dart';
import '../../capabilities/web_playback/web_playback_service.dart';
import '../../capabilities/web_playback/web_playback_catalog.dart';
import '../assistant/plugins/external_service_detail_view.dart';
import '../assistant/ai_tools_page.dart';
import '../assistant/plugins/plugin_management_page.dart';
import '../../app/player_window.dart';

import '../../assistant/plugins/library/media_tools.dart';
import '../../capabilities/speech/asr_backend_config.dart';
import '../../capabilities/speech/asr_model_store.dart';
import '../../capabilities/speech/subtitle_generation_service.dart';
import '../../capabilities/media_processing/media_processing_service.dart';
import '../../assistant/plugins/external/external_service_registry.dart';
import '../../assistant/plugins/external/external_service_setup.dart';
import '../../capabilities/metadata/tmdb_credentials.dart';
import '../../assistant/assistant_module.dart';
import '../../assistant/playback_port.dart';
import '../../assistant/plugins/plugin_manager.dart';
import '../../assistant/plugins/external_health.dart';
import '../../assistant/conversation/assistant_store.dart';
import '../../assistant/conversation/conversation_coordinator.dart';
import '../assistant/assistant_page.dart';
import '../assistant/controllers/ai_chat_controller.dart';
import '../assistant/ai_chat_panel.dart';
import '../assistant/remote_downloads_page.dart';
import '../assistant/widgets/ai_result_cards.dart';
import '../shared/foundations/icons/app_icons.dart';
import '../shared/adaptive/assistant_action.dart';
import '../shared/components/feedback/app_feedback.dart';

class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    this.sources,
    this.library,
    this.backend,
    this.assistantModel,
    this.pickMedia = pickLocalMedia,
    this.onboardNewInstalls = false,
  });
  final SourceManager? sources;
  final LibraryService? library;
  final PlayerBackend? backend;
  final Future<TextModelCapability> Function()? assistantModel;
  final Future<LocalMedia?> Function() pickMedia;
  final bool onboardNewInstalls;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> with WidgetsBindingObserver {
  AppLocalizations get l => AppLocalizations.of(context);
  late final _sources = widget.sources ?? SourceManager();
  late final _launcher = PlaybackLauncher(_sources);
  final _revision = ValueNotifier(0);
  final _player = GlobalKey<PlayerPageState>();
  final _branches = List.generate(
    AppDestination.values.length,
    (_) => GlobalKey<NavigatorState>(),
  );
  // Page depth per tab; the bottom bar only shows on a tab's root page.
  late final _depths = List.generate(
    AppDestination.values.length,
    (_) => _PageDepthObserver(_depthChanged),
  );
  late final _analyticsObservers = List.generate(
    AppDestination.values.length,
    (index) => AnalyticsNavigationObserver(
      active: () => index == _destination,
      onScreen: (name) => AnalyticsService.instance.tabScreen = name,
    ),
  );
  LibraryService? _library;
  MetadataRuntime? _metadataRuntime;
  ArtworkService? _artwork;
  AssistantModule? _assistantModule;
  AssistantStore? get _assistantStore => _assistantModule?.store;
  ConversationCoordinator? get _assistant => _assistantModule?.coordinator;
  AiChatController? _chat;
  MediaTools? get _mediaTools => _assistantModule?.mediaTools;
  MediaProcessingService? _mediaProcessing;
  WebPlaybackService? _webPlayback;
  SubtitleGenerationService? _subtitles;
  PluginManager? _plugins;
  PlayerBackend? _backend;
  // Desktop playback opens in its own window; tests inject a backend and keep
  // the embedded player. Snapshot tours also keep it, since they can only
  // drive and wait on the main engine.
  late final PlayerWindows? _playerWindows =
      widget.backend == null &&
          !SnapshotTour.requested &&
          supportsPlayerWindow &&
          !AppExperience.isTelevision(context)
      ? PlayerWindows(
          select: _launcher.select,
          onActiveChanged: _syncBackgroundWorkForPlayback,
          assistant: () => _assistant == null ? null : _openWindowAssistant,
          onPrefs: (prefs) =>
              unawaited(AppAppearance.maybeOf(context)?.setPlayerPrefs(prefs)),
        )
      : null;
  int _destination = 0;
  int _homeRevealRevision = 0;
  // Build chat on first visit and retain its state when switching tabs.
  bool _chatVisited = false;
  bool _showPlayer = false;
  bool _showWelcome = false;
  FocusNode? _playbackReturnFocus;
  bool _opening = false;
  bool _exitingPlayer = false;
  static const _fileDrop = MethodChannel('openplayx/file_drop');
  late final bool _acceptsDrops;

  /// The player is hidden because its video moved to the iOS PiP window.
  bool _pipHidden = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _acceptsDrops = supportsFileDrop && !AppExperience.isTelevision(context);
    if (_acceptsDrops) {
      _fileDrop.setMethodCallHandler(_receiveDrop);
    }
    unawaited(_load());
    unawaited(_sources.warmUp());
    if (AppUpdateService.instance.policy == null) {
      unawaited(AppUpdateService.instance.check());
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _sources.networkChanged();
      // Sockets were likely dropped in the background: prepare the Relay
      // connections again before the user picks something to play.
      unawaited(_sources.warmUp());
      if (AppUpdateService.instance.policy == null) {
        unawaited(AppUpdateService.instance.check());
      }
      unawaited(_library?.space.refresh());
    } else if (state == AppLifecycleState.paused) {
      unawaited(_sources.coolDown());
    }
  }

  Future<void> _load() async {
    try {
      final library = widget.library ?? await LibraryService.open();
      if (!mounted) {
        if (widget.library == null) library.close();
        return;
      }
      // The library drops what a removed connection brought in.
      library.followSources(_sources);
      unawaited(library.recoverScans(_sources).catchError((Object _) {}));
      setState(() {
        _library = library;
        _showWelcome =
            widget.onboardNewInstalls &&
            !SnapshotTour.requested &&
            library.space.accountId == null &&
            !ConfigurationDatabase.hasSeenWelcome(library.configuration);
        AnalyticsService.instance.screenState = _analyticsState;
        if (_showWelcome) {
          // Shown in place of the tabs, so no route reports it. Pages opened
          // from it return here until the home tab mounts.
          AnalyticsService.instance.tabScreen = 'welcome';
          unawaited(AnalyticsService.instance.screen('welcome'));
        }
        if (Platform.isMacOS || Platform.isWindows || Platform.isLinux) {
          _webPlayback = WebPlaybackService(
            LibraryWebPlaybackCatalog(library, _sources),
          );
        }
        final media = _mediaProcessing = MediaProcessingService(
          db: library.db,
          writer: library.writer,
          sources: _sources,
          root: MediaProcessingService.defaultRoot(),
          switches: _sources.switches,
        );
        MediaProcessingService.current = media;
        unawaited(media.recover().catchError((_) {}));
        try {
          final subtitles = _subtitles = SubtitleGenerationService(
            db: library.db,
            writer: library.writer,
            media: media,
            backends: AsrBackendRegistry(
              db: library.configuration,
              models: AsrModelStore(asrModelRoot()),
            ),
            root: SubtitleGenerationService.defaultRoot(),
            switches: _sources.switches,
          );
          SubtitleGenerationService.current = subtitles;
          unawaited(subtitles.recover().catchError((_) {}));
        } catch (_) {
          // Optional: subtitle generation must not block playback.
          _subtitles = null;
        }
        // Plugin Manager: the AI's view of the capabilities above, following
        // their App-wide switches.
        final plugins = _plugins = PluginManager(
          sources: _sources,
          asr: () => _subtitles?.backends,
          media: () => _mediaProcessing,
          tmdbConfigured: () async {
            try {
              return TmdbConfig.fromSettings(library.metadata.setting)
                  .configured;
            } catch (_) {
              return false;
            }
          },
          model: () {
            final store = _assistantStore;
            if (store == null) return null;
            final config = store.loadConfig();
            final host = Uri.tryParse(config.endpoint)?.host ?? '';
            return (
              host.isEmpty ? config.model : '${config.model} · $host',
              config.configured,
            );
          },
        );
        unawaited(plugins.refresh().catchError((_) {}));
        _artwork = ArtworkService(
          _sources,
          retainedArtwork: () => library.metadata.retainedArtwork,
          retainedLibraryPath: library.databasePath,
        );
        // Before the first scrape, so it fetches in the UI language.
        _followUiLanguage(library);
        _metadataRuntime = MetadataRuntime(library, _sources);
        _syncBackgroundWorkForPlayback();
        unawaited(_metadataRuntime!.start());
        _backend =
            widget.backend ??
            (playbackEngineSupported ? createPlayerBackend() : null);
        _error = null;
        try {
          _initializeAssistant(library);
        } catch (_) {
          // Optional AI storage must not prevent traditional playback.
          _assistantModule = null;
        }
      });
    } catch (_) {
      if (mounted) setState(() => _error = l.libraryOpenFailed);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Runs again when the App's language changes.
    final library = _library;
    if (library != null) _followUiLanguage(library);
    final appearance = AppAppearance.maybeOf(context);
    if (appearance != null) {
      _playerWindows
        ?..setPrefs(appearance.playerPrefs)
        ..setKeymap(appearance.playerKeymap);
    }
  }

  /// TMDB metadata follows the UI language. Only new scrapes (and refreshes
  /// the user asks for) use it; existing metadata is kept.
  void _followUiLanguage(LibraryService library) {
    // Applying a cached account theme can notify an ancestor. Do so after
    // mounting/building, including when tests provide a library synchronously.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && identical(_library, library)) {
        AppAppearance.maybeOf(context)?.bindSpace(library.space);
      }
    });
    try {
      library.metadata.followUiLanguage(Localizations.localeOf(context));
    } catch (_) {
      // Settings storage unavailable: keep the previous language.
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    if (_acceptsDrops) {
      _fileDrop.setMethodCallHandler(null);
    }
    unawaited(_metadataRuntime?.dispose());
    _artwork?.dispose();
    _chat?.dispose();
    _assistantModule?.dispose();
    _plugins?.dispose();
    if (SubtitleGenerationService.current == _subtitles) {
      SubtitleGenerationService.current = null;
    }
    _subtitles?.dispose();
    if (MediaProcessingService.current == _mediaProcessing) {
      MediaProcessingService.current = null;
    }
    _mediaProcessing?.dispose();
    _revision.dispose();
    // Stop incoming requests and drain pending source resolves before closing
    // the library / source manager that the playback service uses.
    final web = _webPlayback;
    unawaited(() async {
      await web?.shutdown();
      web?.dispose();
      if (widget.library == null) _library?.close();
      if (widget.sources == null) await _sources.dispose();
    }());
    super.dispose();
  }

  PageContextSource? _originPage;

  Map<String, dynamic> _aiContext() => {
    'pageContext':
        _originPage?.read() ??
        PageContextData(
          pageType: _showPlayer
              ? 'player'
              : AppDestination.values[_destination].name,
        ).toJson(),
    'page': _showPlayer ? 'player' : AppDestination.values[_destination].name,
    'playback':
        _playerWindows?.lastSnapshot ??
        _player.currentState?.assistantSnapshot() ??
        {'status': 'idle'},
  };

  Future<Map<String, dynamic>> _playbackSnapshot({
    bool waitForSession = false,
  }) async {
    if (_playerWindows?.hasActive ?? false) {
      return _playerWindows!.snapshot(waitForSession: waitForSession);
    }
    return _player.currentState?.assistantSnapshot() ?? {'status': 'idle'};
  }

  void _initializeAssistant(LibraryService library) {
    final module = _assistantModule = AssistantModule(
      library: library,
      sources: _sources,
      context: _aiContext,
      playback: _backend == null ? null : _ShellPlayback(this),
      media: _mediaProcessing,
      subtitles: _subtitles,
      plugins: _plugins,
      model: widget.assistantModel,
    );
    _chat = AiChatController(module.coordinator);
  }

  Future<void> _modelSettings() async {
    if (_assistantStore == null || (_assistant?.busy ?? false)) return;
    final root = Navigator.of(context, rootNavigator: true);
    var navigator = root;
    if (switch (Theme.of(context).platform) {
      TargetPlatform.windows ||
      TargetPlatform.macOS ||
      TargetPlatform.linux => false,
      _ => true,
    }) {
      root.popUntil((r) => r.isFirst);
      final settings = AppDestination.settings.index;
      _select(settings);
      navigator = _branches[settings].currentState!;
      navigator.popUntil((r) => r.isFirst);
    }
    await navigator.push<void>(
      assistantServiceSettingsRoute(
        library: _library,
        plugins: _plugins,
        onOpenGroup: (group) => navigator.push<void>(
          MaterialPageRoute<void>(
            settings: const RouteSettings(name: 'PluginGroupPage'),
            builder: (_) => _pluginGroupPage(group),
          ),
        ),
      ),
    );
  }

  Future<void> _openSourcesTab() async {
    Navigator.of(context, rootNavigator: true).popUntil((r) => r.isFirst);
    final sourcesIndex = AppDestination.sources.index;
    _select(sourcesIndex);
    _branches[sourcesIndex].currentState?.popUntil((r) => r.isFirst);
  }

  Future<void> _openAiTools(BuildContext chatContext) async {
    final module = _assistantModule;
    final chat = _chat;
    final plugins = _plugins;
    final library = _library;
    if (module == null || chat == null || plugins == null || library == null) {
      return;
    }
    final navigator = Navigator.of(chatContext);
    final chatRoute = ModalRoute.of(chatContext);

    void playFromTool(SourceSelection selection) {
      if (!mounted) return;
      if (chatRoute != null) {
        navigator.popUntil((route) => identical(route, chatRoute));
      }
      _closeAssistant();
      unawaited(_play(selection));
    }

    final draft = await navigator.push<String>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'AiToolsPage'),
        builder: (_) => AiToolsPage(
          catalog: plugins.catalog,
          external: module.externalTools,
          openPlugin: _pluginGroupPage,
          openSubtitleSettings: (_) => SubtitleRecognitionSettingsPage(
            library: library,
            plugins: plugins,
            toolRegistry: module.externalTools.registry,
          ),
          openLibrarySearch: (context) => _openLibrarySearch(
            navigator: Navigator.of(context),
            onPlay: playFromTool,
          ),
          openSources: (context) => Navigator.of(context).push<void>(
            MaterialPageRoute(
              settings: const RouteSettings(name: 'SourcePage'),
              builder: (_) => SourcePage(
                manager: _sources,
                library: _library,
                onPlay: playFromTool,
              ),
            ),
          ),
        ),
      ),
    );
    if (!mounted || draft == null || _chat != chat) return;
    final existing = chat.draft.text;
    chat.suggest(existing.isEmpty ? draft : '$existing\n$draft');
    chat.showChat();
  }

  Widget _assistantView({VoidCallback? onBack}) => AssistantView(
    showGreetingIcon: onBack != null,
    onBack: onBack,
    coordinator: _assistant!,
    controller: _chat,
    // toolsSupported records a connection probe, not a user permission.
    // A skipped/failed/stale probe must not silently turn actions into chat.
    // The registry and gateway still enforce per-plugin AI permissions.
    toolsEnabled: () => _assistant!.configured,
    onSettings: _modelSettings,
    onOpenTools: _openAiTools,
    onOpenMedia: _openChatMedia,
    resultActions: _resultActions,
  );

  AiResultActions? get _resultActions {
    final library = _library, artwork = _artwork, tools = _mediaTools;
    if (library == null || artwork == null || tools == null) return null;
    return AiResultActions(
      library: library,
      artwork: artwork,
      sourceName: (id) => _sources.configs
          .where((source) => source.id == id)
          .firstOrNull
          ?.displayName,
      play: (version, {fromBeginning = false}) => _playFromChat(
        SourceEntry(version.ref, version.name, isFolder: false),
        fromBeginning: fromBeginning,
      ),
      playFile: _openChatMedia,
      searchSource: (source) async {
        final page = await _sources.search(source.id, source.query);
        return [
          for (final entry in page.entries)
            if (!entry.isFolder) tools.issueReference(entry),
        ];
      },
      downloads: _assistantModule?.downloads,
      playEntry: _playFromChat,
      addSource: _canAddVideo ? _addVideo : null,
      recheckService: switch (_assistantModule) {
        null => null,
        final module =>
          (service) async => module.externalTools.setup.recheck(service),
      },
    );
  }

  Future<void> _openChatMedia(Map<String, dynamic> item) async {
    SourceEntry? entry;
    if (item['ref'] is String) {
      entry = _mediaTools!.entryForReference(item['ref'] as String);
    }
    if (item['media_id'] is String || item['resource_id'] is String) {
      final resources = item['resource_id'] is String
          ? _library!.db.select('SELECT * FROM resources WHERE id=?', [
              item['resource_id'],
            ])
          : _library!.versions(item['media_id'] as String);
      if (resources.isEmpty || !mounted) {
        throw StateError('Resource unavailable');
      }
      String? id = resources.length == 1
          ? resources.single['id'] as String
          : null;
      id ??= await showShadDialog<String>(
        context: context,
        builder: (context) => ShadDialog(
          title: Text(l.chooseVersion),
          child: SizedBox(
            width: 480,
            height: 320,
            child: ListView(
              children: [
                for (final resource in resources)
                  ShadButton.ghost(
                    onPressed: () =>
                        Navigator.pop(context, resource['id'] as String),
                    child: Text(
                      MediaTools.safeText(resource['name'] as String),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
      if (id == null) return;
      final fresh = _library!.db.select('SELECT * FROM resources WHERE id=?', [
        id,
      ]);
      if (fresh.isEmpty) throw StateError('Resource unavailable');
      final r = fresh.single;
      entry = SourceEntry(
        ResourceRef(r['source'] as String, r['item'] as String),
        r['name'] as String,
        isFolder: false,
      );
    }
    if (entry == null || entry.isFolder || !mounted) {
      throw StateError('Resource unavailable');
    }
    await _playFromChat(entry);
  }

  Future<void> _playFromChat(
    SourceEntry entry, {
    bool fromBeginning = false,
  }) async {
    final selection = await _launcher.select(
      entry.ref,
      entry.name,
      entry: entry,
      startFromBeginning: fromBeginning,
      wanted: () => mounted,
    );
    if (selection == null) return;
    _closeAssistant();
    await _play(selection);
  }

  bool _assistantOpen = false;

  Future<void> _openAssistant() async {
    _assistantOpen = true;
    try {
      await showAiChatPage(
        context,
        builder: (_, close) => _assistantView(onBack: close),
      );
    } finally {
      _assistantOpen = false;
    }
  }

  // Media opened from the chat plays in the shell, so leave the chat page.
  void _closeAssistant() => Navigator.of(
    context,
    rootNavigator: true,
  ).popUntil(
    (r) =>
        r is PageRoute &&
        r.settings.name != aiChatRouteName &&
        r.settings.name != remoteDownloadsRouteName,
  );

  // Pages draw the assistant button in their own header (see AppPage), so it
  // moves with route transitions.
  Widget _withAssistant(Widget child) => _assistant == null
      ? child
      : AssistantAction(
          label: l.aiAssistant,
          onContext: (source) => _originPage = source,
          onPressed: _openAssistant,
          child: child,
        );

  void _openPlayerAssistant() {
    _originPage = PageContextSource(const PageContextData(pageType: 'player'));
    unawaited(_openAssistant());
  }

  /// Asked for in a player window. The chat may still be open from before.
  void _openWindowAssistant() {
    if (!mounted) return;
    if (_assistantOpen) {
      _originPage = PageContextSource(
        const PageContextData(pageType: 'player'),
      );
    } else {
      _openPlayerAssistant();
    }
  }

  bool get _playbackActive =>
      _showPlayer || _pipHidden || (_playerWindows?.hasActive ?? false);

  /// Pauses background library scans and metadata scraping while video
  /// playback is active so LAN/NAS bandwidth and CPU stay dedicated to the
  /// player, then seamlessly resumes when playback ends.
  void _syncBackgroundWorkForPlayback() {
    final paused = _playbackActive;
    _library?.setScansPaused(paused);
    _metadataRuntime?.setPaused(paused);
  }

  /// iOS PiP: go back to the page the player was opened from while the
  /// system window plays; bring the player back when the user restores it,
  /// and end playback when the window is closed.
  void _onPictureInPicture(PictureInPicturePhase phase) {
    if (!mounted) return;
    switch (phase) {
      case PictureInPicturePhase.started:
        if (!_showPlayer) return;
        setState(() {
          _showPlayer = false;
          _pipHidden = true;
        });
        _syncBackgroundWorkForPlayback();
        AnalyticsService.instance.tabScreen =
            _analyticsObservers[_destination].current;
      case PictureInPicturePhase.restoring:
        if (!_pipHidden) return;
        _closeAssistant();
        setState(() {
          _showPlayer = true;
          _pipHidden = false;
        });
        _syncBackgroundWorkForPlayback();
        AnalyticsService.instance.tabScreen = 'player';
      case PictureInPicturePhase.closed:
        if (!_pipHidden) return;
        _pipHidden = false;
        _syncBackgroundWorkForPlayback();
        unawaited(_exitPlayer());
    }
  }

  Future<void> _exitPlayer() async {
    if (_exitingPlayer) return;
    _exitingPlayer = true;
    try {
      if (await _player.currentState!.stopPlayback() && mounted) {
        setState(() => _showPlayer = false);
        _syncBackgroundWorkForPlayback();
        if (AppExperience.isTelevision(context)) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            final target = _playbackReturnFocus;
            if (mounted && target?.context != null && target!.canRequestFocus) {
              target.requestFocus();
            }
          });
        }
        AnalyticsService.instance.tabScreen =
            _analyticsObservers[_destination].current;
        unawaited(
          AnalyticsService.instance.screen(AnalyticsService.instance.tabScreen),
        );
        _revision.value++;
      }
    } finally {
      _exitingPlayer = false;
    }
  }

  Future<void> _play(SourceSelection selection) async {
    if (_playerWindows != null &&
        !SnapshotTour.discovering &&
        !_opening &&
        !_exitingPlayer) {
      _opening = true;
      try {
        if (await _playerWindows.open(selection)) return;
      } finally {
        _opening = false;
      }
    }
    if (_opening || _exitingPlayer || _backend == null) {
      await selection.stream.release();
      if (mounted && _backend == null) _message(l.platformUnsupported);
      return;
    }
    if (!mounted) {
      await selection.stream.release();
      return;
    }
    _opening = true;
    // On mobile the player lives below the assistant's full-page route.
    // Reveal it for tool opens as well as media-card taps, without stopping
    // the app-owned coordinator that may still need to select subtitles.
    if (AppExperience.isTelevision(context)) {
      _playbackReturnFocus = FocusManager.instance.primaryFocus;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    _closeAssistant();
    setState(() {
      _showPlayer = true;
      _pipHidden = false;
      AnalyticsService.instance.tabScreen = 'player';
      unawaited(AnalyticsService.instance.screen('player'));
    });
    _syncBackgroundWorkForPlayback();
    try {
      await _player.currentState!.playSelection(selection);
    } finally {
      _opening = false;
    }
  }

  void _message(String message) =>
      showAppToast(context, message, kind: FeedbackKind.error);

  Future<void> _playHistory(dynamic media) async {
    if (_opening) return;
    // Continue the exact recorded resource, rather than selecting another version.
    final resources = _library!
        .resources((media['resource_media_id'] ?? media['id']) as String)
        .where((r) => r['id'] == media['resource_id']);
    if (resources.isEmpty) {
      _message(l.historyUnavailable);
      return;
    }
    final resource = resources.first;
    final ref = ResourceRef(
      resource['source'] as String,
      resource['item'] as String,
    );
    _opening = true;
    try {
      final selection = await _launcher.select(
        ref,
        resource['name'] as String,
        wanted: () => mounted,
      );
      if (selection == null) return;
      _opening = false;
      await _play(selection);
    } catch (error) {
      if (!mounted) return;
      if (await showRelayQuotaIfNeeded(
        context,
        error,
        sources: _sources,
        space: _library?.space,
      )) {
        return;
      }
      if (mounted) _message(l.historyOpenFailed);
    } finally {
      _opening = false;
    }
  }

  Widget _home() => ValueListenableBuilder<int>(
    valueListenable: _revision,
    builder: (_, _, _) => _homeContent(),
  );

  /// Phone and desktop draw the header themselves: over the hero when there
  /// is one, otherwise as the regular page header.
  Widget _homeContent() => PageContextScope(
    data: const PageContextData(pageType: 'home'),
    child: SnapshotPageLink(
      id: 'welcome',
      open: SnapshotTour.requested ? () => _previewWelcome() : null,
      child: SnapshotPageLink(
        id: 'space-sync-error',
        state: SnapshotState.error,
        open: SnapshotTour.requested ? _previewSyncFailure : null,
        child: SnapshotPageLink(
          id: 'search',
          open: _openLibrarySearch,
          child: SnapshotPageLink(
            id: 'add-video',
            open: _canAddVideo ? _addVideo : null,
            child: _homeMedia(),
          ),
        ),
      ),
    ),
  );

  void _previewWelcome({bool recovering = false}) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'welcome'),
        builder: (routeContext) => WelcomePage(
          space: _library!.space,
          snapshotPreview: true,
          recovering: recovering,
          onContinue: ({required joinedSpace}) =>
              Navigator.of(routeContext).pop(),
        ),
      ),
    );
  }

  void _previewSyncFailure() {
    void openWelcome() => _previewWelcome(recovering: true);
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'home'),
        builder: (_) => AppPage(
          pageContext: const PageContextData(pageType: 'home'),
          title: Text(l.home),
          body: SnapshotPageLink(
            id: 'welcome-sync-recovery',
            open: openWelcome,
            child: SharedLibrarySyncFailure(
              error: 'sync_unavailable',
              onRetry: () {},
              onContinueLocal:
                  _sources.configs.any((c) => c.kind == SourceKind.local)
                  ? () => Navigator.of(context).pop()
                  : null,
              onBackToWelcome: openWelcome,
            ),
          ),
        ),
      ),
    );
  }

  void _returnToWelcome() {
    final space = _library!.space;
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'welcome'),
        builder: (routeContext) => WelcomePage(
          space: space,
          recovering: true,
          onContinue: ({required joinedSpace}) {
            if (joinedSpace) unawaited(space.refresh());
            _revision.value++;
            Navigator.of(routeContext).pop();
          },
        ),
      ),
    );
  }

  Map<String, Object> _analyticsState() => {
    'source_count': _sources.configs.length,
    'ai_configured': ?_assistant?.configured,
  };

  void _completeWelcome({required bool joinedSpace}) {
    final library = _library!;
    ConfigurationDatabase.completeWelcome(library.configuration);
    setState(() => _showWelcome = false);
    if (joinedSpace) unawaited(library.space.refresh());
  }

  Future<void> _receiveDrop(MethodCall call) async {
    if (call.method != 'open' || call.arguments is! List) {
      throw MissingPluginException();
    }
    if (!mounted || _library == null || _backend == null) return;
    if (ModalRoute.of(context)?.isCurrent != true) return;
    final media = (call.arguments as List)
        .whereType<String>()
        .map(droppedMedia)
        .nonNulls
        .firstOrNull;
    if (media == null) {
      _message(l.plErrorFormatHint);
      return;
    }
    void open() => unawaited(_player.currentState?.openDroppedFile(media));
    if (_showWelcome) {
      _startWelcomeMediaAction(open);
    } else {
      open();
    }
  }

  void _openLocalFile() {
    unawaited(
      _player.currentState?.openFile(
        onPickerError: () => _message(l.openFileFailed),
      ),
    );
  }

  void _startWelcomeMediaAction(VoidCallback action) {
    _completeWelcome(joinedSpace: false);
    // The inline player and branch navigators mount after the welcome closes.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) action();
    });
  }

  bool get _canAddVideo {
    final space = _library!.space;
    return !space.usesSpaceSession || space.spaceAdmin;
  }

  Future<void> _addVideo() async {
    if (!_canAddVideo) return;
    final added = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'AddVideoPage'),
        builder: (_) => AddVideoPage(sources: _sources, library: _library!),
      ),
    );
    if (mounted) {
      if (added == true) _homeRevealRevision++;
      _revision.value++;
    }
  }

  Widget _homeMedia() => MediaCanvas(
    child: HomePage(
      sources: _sources,
      service: _library!,
      onPlay: _play,
      onResume: _playHistory,
      onAddVideo: _addVideo,
      onBackToWelcome: _returnToWelcome,
      showAddVideoHeader: true,
      revealRevision: _homeRevealRevision,
      onOpenFile: _backend == null || AppExperience.isTelevision(context)
          ? null
          : _openLocalFile,
    ),
  );

  String? _desktopContentType;
  Route<void>? _desktopSearchRoute;

  void _openLibrarySearch({
    String? contentType,
    NavigatorState? navigator,
    ValueChanged<SourceSelection>? onPlay,
  }) {
    final library = _library;
    if (library == null) return;
    final windowsSearch =
        contentType == null &&
        navigator == null &&
        // Smart televisions run on Linux; search opens there as on Android TV.
        !AppExperience.isTelevision(context) &&
        switch (Theme.of(context).platform) {
          TargetPlatform.windows ||
          TargetPlatform.macOS ||
          TargetPlatform.linux => true,
          _ => false,
        };
    if (windowsSearch) {
      if (_destination == AppDestination.home.index &&
          (_desktopSearchRoute?.isCurrent ?? false))
        return;
      _select(AppDestination.home.index);
    }
    if (contentType != null) {
      _select(AppDestination.home.index);
      setState(() => _desktopContentType = contentType);
    }
    final target = navigator ?? _branches[_destination].currentState;
    if (target == null) return;
    Widget page(BuildContext context) => MediaCanvas(
      child: LibrarySearchPage(
        service: library,
        sources: _sources,
        onPlay: onPlay ?? _play,
        contentType: contentType,
        showBackButton: contentType == null,
        externalServices: ExternalServiceRegistry.forDb(library.configuration),
        transfers: _assistantModule?.transfers,
        onExternalSearch: _assistant == null ? null : _openAssistant,
      ),
    );
    const settings = RouteSettings(name: 'LibrarySearchPage');
    if (contentType != null) {
      // Sidebar categories are destinations, so switching them is immediate.
      target.popUntil((route) => route.isFirst);
      unawaited(
        target
            .push<void>(
              PageRouteBuilder<void>(
                settings: settings,
                transitionDuration: Duration.zero,
                reverseTransitionDuration: Duration.zero,
                pageBuilder: (context, animation, secondaryAnimation) =>
                    page(context),
              ),
            )
            .then((_) {
              if (mounted &&
                  _desktopContentType == contentType &&
                  !target.canPop()) {
                setState(() => _desktopContentType = null);
              }
            }),
      );
    } else {
      final route = MaterialPageRoute<void>(settings: settings, builder: page);
      if (windowsSearch) setState(() => _desktopSearchRoute = route);
      unawaited(
        target.push<void>(route).then((_) {
          if (mounted && identical(_desktopSearchRoute, route)) {
            setState(() => _desktopSearchRoute = null);
          }
        }),
      );
    }
  }

  void _openSidebarSource(SourceConfig source) {
    _select(AppDestination.sources.index);
    final navigator = _branches[AppDestination.sources.index].currentState!;
    navigator.popUntil((route) => route.isFirst);
    navigator.push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'SourcePage'),
        builder: (_) => SourcePage(
          manager: _sources,
          library: _library,
          onPlay: _play,
          initialSource: source,
        ),
      ),
    );
  }

  Widget _desktopNavigation(ShellLayout layout) => StreamBuilder(
    stream: _sources.changes,
    builder: (context, _) => ShellNavigation(
      layout: layout,
      selected: _destination,
      onSelected: (index) {
        setState(() => _desktopContentType = null);
        if (index == AppDestination.home.index) {
          _branches[index].currentState?.popUntil((route) => route.isFirst);
        }
        _select(index);
      },
      onSearch: _openLibrarySearch,
      searchSelected:
          _destination == AppDestination.home.index &&
          (_desktopSearchRoute?.isActive ?? false),
      libraryLinks: [
        SidebarLink(
          id: 'movies',
          label: l.movie,
          icon: AppIcons.movie,
          selected:
              _destination == 0 &&
              _desktopSearchRoute == null &&
              _desktopContentType == 'movie',
          onPressed: () => _openLibrarySearch(contentType: 'movie'),
        ),
        SidebarLink(
          id: 'series',
          label: l.tvShows,
          icon: AppIcons.movie,
          selected:
              _destination == 0 &&
              _desktopSearchRoute == null &&
              _desktopContentType == 'series',
          onPressed: () => _openLibrarySearch(contentType: 'series'),
        ),
      ],
      sourceLinks: [
        for (final source in _sources.visibleConfigs)
          SidebarLink(
            id: 'source-${source.id}',
            label: source.displayName,
            icon: AppIcons.folder,
            onPressed: () => _openSidebarSource(source),
          ),
      ],
      onAccount: () {
        _select(AppDestination.settings.index);
        final navigator =
            _branches[AppDestination.settings.index].currentState!;
        navigator.popUntil((route) => route.isFirst);
        navigator.push<void>(
          MaterialPageRoute(
            settings: const RouteSettings(name: 'settings'),
            builder: (_) => _settings(),
          ),
        );
      },
    ),
  );

  Widget _settings() => SettingsPage(
    library: _library,
    sources: _sources,
    plugins: _plugins,
    webPlayback: _webPlayback,
    aiGroupBuilder: _pluginGroupPage,
    openMediaSources: _openSourcesTab,
    toolRegistry: _assistant?.gateway.registry,
    externalServices: _assistantModule?.externalTools.services,
    externalServiceDestination: (item) {
      if (item.serviceId case final serviceId? when _library != null) {
        final setup = _externalSetup ??= ExternalServiceSetup(
          registry: ExternalServiceRegistry.forDb(_library!.configuration),
        );
        return (context) => AppPage(
          pageContext: const PageContextData(pageType: 'external_service'),
          title: Text(item.name),
          body: ExternalServiceDetailView(
            setup: setup,
            serviceId: serviceId,
            externalTools: _assistantModule?.externalTools,
            onRemoved: () {
              if (Navigator.of(context).canPop()) {
                Navigator.of(context).pop();
              }
            },
          ),
        );
      }
      return switch (item.pluginId) {
        'model.llm' => (_) => _pluginGroupPage(PluginGroup.model),
        'asr.whisper' => (_) => _pluginGroupPage(PluginGroup.whisper),
        _ => (_) => _pluginGroupPage(PluginGroup.external),
      };
    },
    probeDiagnosticsExternal: () => probeExternalHealth(
      manager: _plugins,
      modelStore: _assistantStore,
      registry: _library == null
          ? null
          : ExternalServiceRegistry.forDb(_library!.configuration),
    ),
    onSyncResume: (resource) => _playHistory({
      'id': resource['media_id'],
      'resource_id': resource['local_id'],
    }),
  );

  Widget _chatPage() => AppBackground(
    child: Scaffold(
      body: SafeArea(
        child: _assistant == null
            ? ContentState(message: l.statusUnavailable)
            : _assistantView(),
      ),
    ),
  );

  ExternalServiceSetup? _externalSetup;

  Widget _pluginGroupPage(PluginGroup group) => _plugins == null
      ? AppPage(
          pageContext: const PageContextData(pageType: 'plugin_group'),
          title: Text(group.label),
          body: ContentState(message: l.loading, loading: true),
        )
      : PluginGroupPage(
          key: ValueKey('plugin-group-page-${group.name}'),
          group: group,
          manager: _plugins!,
          toolRegistry: _assistant?.gateway.registry,
          externalTools: _assistantModule?.externalTools,
          setup: _externalSetup ??= ExternalServiceSetup(
            registry: ExternalServiceRegistry.forDb(_library!.configuration),
          ),
          sources: _sources,
          assistantStore: _assistantStore,
          onManageSources: (_, _) => _openSourcesTab(),
          tmdbUsesPlatform: () =>
              TmdbConfig.fromSettings(_library!.metadata.setting).usePlatform,
          openEditor: pluginEditorOpener(
            library: _library,
            sources: _sources,
            onModelSettings: _assistantStore == null ? null : _modelSettings,
          ),
        );

  // Observers fire while the navigator is mid-update, so rebuild after it.
  void _depthChanged() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (mounted) setState(() {});
  });

  // Hidden tabs keep their state but stop animating.
  Widget _branch(int index) => ExcludeFocus(
    excluding: _showPlayer || index != _destination,
    child: TickerMode(enabled: index == _destination, child: _navigator(index)),
  );

  Widget _navigator(int index) => Semantics(
    // Contain a route's semantics barrier so sibling TV tabs stay visible
    // to the native focus engine and accessibility services.
    container: true,
    explicitChildNodes: true,
    child: Navigator(
      key: _branches[index],
      // Focus must stop at a route's edge: leaving it would land on the pages
      // underneath. The TV navigation is opened explicitly instead.
      observers: [_depths[index], _analyticsObservers[index]],
      onGenerateRoute: (_) => MaterialPageRoute<void>(
        settings: RouteSettings(name: AppDestination.values[index].name),
        builder: (_) => switch (AppDestination.values[index]) {
          AppDestination.home => _home(),
          AppDestination.sources => SourcePage(
            manager: _sources,
            library: _library,
            onPlay: _play,
          ),
          AppDestination.plugins => _chatPage(),
          AppDestination.settings => _settings(),
        },
      ),
    ),
  );

  /// The update reminder above the current tab's navigator.
  Widget _shellPages() => SnapshotTabs(
    tabs: [for (final destination in AppDestination.values) destination.name],
    selected: _destination,
    select: _select,
    prepareMedia: (fixture) =>
        prepareSnapshotMedia(_library!, _sources, fixture),
    child: _shellPageContent(),
  );

  Widget _shellPageContent() => Column(
    children: [
      if (_destination == 0 &&
          _depths[0].depth <= 1 &&
          !(_playerWindows?.hasActive ?? false))
        AppUpdateReminder(
          service: AppUpdateService.instance,
          visible: !_showPlayer,
        ),
      Expanded(
        child: _withAssistant(
          IndexedStack(
            index: _destination,
            children: [
              for (final d in AppDestination.values)
                d == AppDestination.plugins && !_chatVisited
                    ? const SizedBox.shrink()
                    : _branch(d.index),
            ],
          ),
        ),
      ),
    ],
  );

  /// The TV sidebar floats over the page: pages reserve its collapsed width
  /// through their leading padding, full-bleed art runs underneath it.
  bool _tvNavigationOpen = false;
  final _tvNavigation = GlobalKey<TvNavigationState>();

  /// [context] must come from inside the shell's Scaffold, which has already
  /// made room for the on-screen keyboard; the pages would do so again.
  Widget _televisionLayout(
    BuildContext context,
    ShellLayout layout,
    Widget content,
  ) {
    final rail = _depths[_destination].depth <= 1;
    final media = MediaQuery.of(context);
    return Stack(
      children: [
        Positioned.fill(
          child: MediaQuery(
            data: media.copyWith(
              padding: media.padding.copyWith(
                left: media.padding.left + (rail ? TvNavigation.reserved : 0),
              ),
            ),
            child: ImageFiltered(
              enabled: _tvNavigationOpen,
              imageFilter: ImageFilter.blur(
                sigmaX: 18,
                sigmaY: 18,
                tileMode: TileMode.clamp,
              ),
              child: content,
            ),
          ),
        ),
        if (rail)
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: ExcludeFocus(
              excluding: _showPlayer,
              child: ShellNavigation(
                tvKey: _tvNavigation,
                layout: layout,
                selected: _destination,
                onSelected: _select,
                onSearch: _library == null ? null : _openLibrarySearch,
                onExpandedChanged: (open) {
                  if (mounted && _tvNavigationOpen != open)
                    setState(() => _tvNavigationOpen = open);
                },
              ),
            ),
          ),
      ],
    );
  }

  void _select(int index) {
    final screen = _analyticsObservers[index].current == 'home'
        ? AppDestination.values[index].name
        : _analyticsObservers[index].current;
    AnalyticsService.instance.tabScreen = screen;
    unawaited(AnalyticsService.instance.screen(screen));
    setState(() {
      _destination = index;
      if (index == AppDestination.plugins.index) {
        _chatVisited = true;
        _originPage = null;
      }
    });
    if (index == 0) _revision.value++;
  }

  @override
  Widget build(BuildContext context) {
    if (_library == null) {
      return Scaffold(
        body: Center(
          child: _error == null
              ? ContentState(message: l.loading, loading: true)
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(_error!),
                    ShadButton.ghost(onPressed: _load, child: Text(l.retry)),
                  ],
                ),
        ),
      );
    }
    if (_showWelcome) {
      return WelcomePage(space: _library!.space, onContinue: _completeWelcome);
    }
    return PopScope(
      canPop:
          !_showPlayer &&
          !_tvNavigationOpen &&
          _destination == 0 &&
          _depths[_destination].depth <= 1,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (_showPlayer) {
          if (AppExperience.isTelevision(context)) {
            _player.currentState?.handleTelevisionBack();
          } else if (!(_player.currentState?.handleBack() ?? false)) {
            await _exitPlayer();
          }
        } else if (_tvNavigation.currentState?.close() ?? false) {
          return;
        } else if (!await _branches[_destination].currentState!.maybePop()) {
          if (mounted) _select(0);
        }
      },
      child: Focus(
        canRequestFocus: false,
        skipTraversal: true,
        onKeyEvent: (_, event) {
          if (!AppExperience.isTelevision(context) ||
              _showPlayer ||
              ModalRoute.of(context)?.isCurrent != true) {
            return KeyEventResult.ignored;
          }
          final navigation = _tvNavigation.currentState;
          // Holding an arrow runs along the page but stops at its edge.
          if (event is KeyDownEvent &&
              (navigation?.leavePage(event.logicalKey) ?? false)) {
            return KeyEventResult.handled;
          }
          if ((event.logicalKey != LogicalKeyboardKey.escape &&
              event.logicalKey != LogicalKeyboardKey.goBack)) {
            return KeyEventResult.ignored;
          }
          if (_tvNavigationOpen) {
            if (event is KeyDownEvent) navigation?.close();
            return KeyEventResult.handled;
          }
          if (_depths[_destination].depth <= 1 && _destination == 0) {
            return KeyEventResult.ignored;
          }
          if (event is KeyDownEvent) {
            unawaited(() async {
              if (!await _branches[_destination].currentState!.maybePop() &&
                  mounted) {
                _select(0);
              }
            }());
          }
          return KeyEventResult.handled;
        },
        child: LayoutBuilder(
          builder: (context, constraints) {
            final layout = ShellLayout.resolve(
              width: constraints.maxWidth,
              textScale: MediaQuery.textScalerOf(context).scale(16) / 16,
              television: AppExperience.isTelevision(context),
            );
            final television = layout.television;
            final sidebar = layout.sidebar;
            return Scaffold(
              // The home shelves paint underneath the frosted capsule. Other
              // tabs retain their reserved space for forms and the chat composer.
              extendBody:
                  !sidebar &&
                  !_showPlayer &&
                  _destination == 0 &&
                  _depths[_destination].depth == 1,
              body: Stack(
                children: [
                  Offstage(
                    offstage: _showPlayer,
                    // Pauses animations and deferred page refreshes under the player.
                    child: TickerMode(
                      enabled: !_showPlayer,
                      child: television
                          ? Builder(
                              builder: (context) => _televisionLayout(
                                context,
                                layout,
                                _shellPages(),
                              ),
                            )
                          // Tab in the player stays there.
                          : ExcludeFocus(
                              excluding: _showPlayer,
                              child: Flex(
                                direction: Axis.horizontal,
                                children: [
                                  if (sidebar) _desktopNavigation(layout),
                                  Expanded(child: _shellPages()),
                                ],
                              ),
                            ),
                    ),
                  ),
                  if (_backend != null)
                    Offstage(
                      offstage: !_showPlayer,
                      child: ExcludeFocus(
                        excluding: !_showPlayer,
                        child: SnapshotPageContent(
                          id: 'player',
                          close: _exitPlayer,
                          child: PlayerPage(
                            key: _player,
                            backend: _backend,
                            onAssistantPressed: _assistant == null
                                ? null
                                : _openPlayerAssistant,
                            sourceManager: _sources,
                            libraryService: _library,
                            active: _showPlayer,
                            onExit: _exitPlayer,
                            onPictureInPicture: _onPictureInPicture,
                            pickMedia: widget.pickMedia,
                            onFileSelected: () {
                              setState(() => _showPlayer = true);
                              _syncBackgroundWorkForPlayback();
                            },
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              bottomNavigationBar:
                  sidebar || _showPlayer || _depths[_destination].depth > 1
                  ? null
                  : ShellNavigation(
                      layout: layout,
                      selected: _destination,
                      onSelected: _select,
                      onSearch: _library == null ? null : _openLibrarySearch,
                    ),
            );
          },
        ),
      ),
    );
  }
}

/// Counts the page routes on a tab's navigator (dialogs use the root one).
/// The player as the assistant reaches it: the active player window on
/// desktop, else the embedded player.
class _ShellPlayback implements PlaybackPort {
  _ShellPlayback(this._shell);
  final _AppShellState _shell;

  @override
  FutureOr<Map<String, dynamic>> snapshot({bool waitForSession = false}) =>
      _shell._playbackSnapshot(waitForSession: waitForSession);

  @override
  Future<Map<String, dynamic>> control(
    String command,
    Map<String, dynamic> args,
  ) async {
    final windows = _shell._playerWindows;
    if (windows?.hasActive ?? false) return windows!.control(command, args);
    final player = _shell._player.currentState;
    if (player == null ||
        player.assistantSnapshot()['session_id'] != args['session_id']) {
      throw StateError('staleSession');
    }
    return player.assistantControl(command, args);
  }

  @override
  bool get ready =>
      _shell.mounted && !_shell._opening && !_shell._exitingPlayer;

  @override
  Future<void> play(SourceSelection selection) => _shell._play(selection);
}

class _PageDepthObserver extends NavigatorObserver {
  _PageDepthObserver(this.onChanged);
  final VoidCallback onChanged;
  int depth = 0;

  void _change(Route<dynamic> route, int delta) {
    if (route is! PageRoute) return;
    depth += delta;
    onChanged();
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _change(route, 1);

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _change(route, -1);

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _change(route, -1);
}
