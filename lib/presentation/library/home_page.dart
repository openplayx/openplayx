import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../shared/adaptive/snapshot_navigation.dart';
import '../../data/library/scan_status.dart';
import '../../data/sources/source_config.dart';

import '../../capabilities/sources/source_manager.dart';
import '../../l10n/l10n.dart';
import '../../capabilities/artwork/artwork_service.dart';
import '../../capabilities/library/file_source.dart';
import '../../capabilities/library/library_service.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/adaptive/assistant_action.dart';
import '../shared/components/feedback/app_feedback.dart';
import '../shared/components/media/media_shelf.dart';
import '../shared/components/surfaces/glass.dart';
import '../shared/components/states/content_state.dart';
import '../shared/foundations/icons/app_icons.dart';
import '../shared/foundations/theme/app_background.dart';
import 'adaptations/desktop/home_hero_desktop.dart';
import 'adaptations/mobile/home_hero_mobile.dart';
import 'adaptations/tv/home_hero_tv.dart';
import 'controllers/home_controller.dart';
import 'controllers/media_detail_controller.dart';
import 'media_opener.dart';
import 'state/home_shelves.dart';
import 'media_tiles.dart';
import 'widgets/home_hero.dart';
import '../shared/adaptive/app_experience.dart';
import '../shared/adaptations/tv/tv_action.dart';
import '../shared/adaptations/tv/tv_page_top.dart';

const _hideRecentlyAdded = bool.fromEnvironment(
  'OPENPLAYX_HIDE_RECENTLY_ADDED',
);

/// A header button of the phone/desktop home ("添加视频").
class HomeHeaderAction {
  const HomeHeaderAction({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.key,
  });
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final Key? key;
}

/// Home: VidHub-style shelves — continue watching, recently added, movies
/// and TV shows — each with an "All · N" entry into a full poster wall.
class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.sources,
    required this.service,
    required this.onPlay,
    required this.onResume,
    this.onAddVideo,
    this.onOpenFile,
    this.onBackToWelcome,
    this.showAddVideoHeader = false,
    this.revealRevision = 0,
    this.headerActions = const [],
  });
  final VoidCallback? onAddVideo, onOpenFile, onBackToWelcome;
  final bool showAddVideoHeader;

  /// Phone and desktop header buttons; drawn as glass circles over the hero,
  /// or in the regular page header when there is no hero.
  final List<HomeHeaderAction> headerActions;
  final int revealRevision;
  final SourceManager sources;
  final LibraryService service;
  final ValueChanged<SourceSelection> onPlay;

  /// Continues the exact recorded resource of a progress row.
  final ValueChanged<dynamic> onResume;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with MediaOpener<HomePage> {
  late final ArtworkService _artwork = ArtworkService(
    widget.sources,
    retainedArtwork: () => widget.service.metadata.retainedArtwork,
    retainedLibraryPath: widget.service.databasePath,
  );
  @override
  SourceManager get openerSources => widget.sources;
  @override
  LibraryService? get openerService => widget.service;
  @override
  ArtworkService get openerArtwork => _artwork;
  @override
  ValueChanged<SourceSelection>? get openerPlay => widget.onPlay;

  late final HomeController _controller = HomeController(widget.service)
    ..addListener(_changed);
  HomeShelves get _shelves => _controller.shelves;
  ValueListenable<TickerModeData>? _visible;
  final _scroll = ScrollController();
  final _hero = HomeHeroController();
  String? _dismissedSyncError;

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final visible = TickerMode.getValuesNotifier(context);
    if (!identical(visible, _visible)) {
      _visible?.removeListener(_onVisibility);
      _visible = visible..addListener(_onVisibility);
      _onVisibility();
    }
  }

  @override
  void didUpdateWidget(HomePage oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The shell recreates the page when the home tab is selected again.
    _controller.reload();
    if (widget.revealRevision != oldWidget.revealRevision) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _scroll.hasClients) _scroll.jumpTo(0);
      });
    }
  }

  void _onVisibility() {
    final visible = _visible?.value.enabled ?? true;
    _controller.setVisible(visible);
    _hero.setVisible(visible);
  }

  @override
  void dispose() {
    _visible?.removeListener(_onVisibility);
    _controller.dispose();
    _hero.dispose();
    _scroll.dispose();
    _artwork.dispose();
    super.dispose();
  }

  void _openAll(
    String title,
    FutureOr<List<dynamic>> Function(int offset, int limit) fetch, {
    bool landscape = false,
    bool posterQuery = false,
    String? contentType,
  }) => Navigator.of(context).push<void>(
    MaterialPageRoute(
      settings: const RouteSettings(name: 'LibraryGridPage'),
      builder: (_) => LibraryGridPage(
        title: title,
        service: widget.service,
        fetch: fetch,
        landscape: landscape,
        posterQuery: posterQuery,
        contentType: contentType,
        tileBuilder: (context, row) => landscape
            ? LibraryResumeTile(
                service: widget.service,
                artwork: _artwork,
                row: row,
                onTap: () => widget.onResume(row),
                onDetails: () => openDetail(row, from: context),
              )
            : LibraryPosterTile(
                service: widget.service,
                artwork: _artwork,
                media: row,
                fullDate: true,
                onTap: () => openDetail(row, from: context),
              ),
      ),
    ),
  );

  Widget _posterShelf(String title, String? contentType, List<dynamic> rows) {
    final service = widget.service;
    if (rows.isEmpty) return const SizedBox.shrink();
    final total = rows.first['total'] as int? ?? rows.length;
    return _section(
      MediaShelf(
        title: title,
        trailing: AppLocalizations.of(context).shelfViewAll(total),
        onViewAll: () => _openAll(
          title,
          (offset, limit) => service.queryAsync(
            contentType: contentType,
            offset: offset,
            limit: limit,
          ),
          posterQuery: true,
          contentType: contentType,
        ),
        padding: _padding,
        tileWidth: _television ? 176 : ShelfMetrics.posterWidth,
        tileHeight: (_television ? 176 : ShelfMetrics.posterWidth) * 1.5,
        itemCount: rows.length,
        itemBuilder: (_, i) => LibraryPosterTile(
          key: ValueKey(rows[i]['id']),
          autofocus:
              _television &&
              _shelves.hero.isEmpty &&
              contentType == null &&
              _shelves.continueWatching.isEmpty &&
              i == 0,
          service: service,
          artwork: _artwork,
          media: rows[i],
          onTap: () => openDetail(rows[i]),
        ),
      ),
    );
  }

  Widget _resumeShelf(
    String title,
    List<dynamic> rows,
    List<dynamic> Function(int) load,
  ) {
    if (rows.isEmpty) return const SizedBox.shrink();
    final shown = rows.take(HomeController.shelfLimit).toList();
    return _section(
      MediaShelf(
        title: title,
        trailing: AppLocalizations.of(context).shelfViewAll(rows.length),
        onViewAll: () => _openAll(
          title,
          (offset, limit) => widget.service.continueWatchingAsync(
            offset: offset,
            limit: limit,
          ),
          landscape: true,
        ),
        padding: _padding,
        tileWidth: _television ? 300 : ShelfMetrics.landscapeWidth,
        tileHeight: (_television ? 300 : ShelfMetrics.landscapeWidth) * 9 / 16,
        hints: true,
        itemCount: shown.length,
        itemBuilder: (_, i) => LibraryResumeTile(
          key: ValueKey(shown[i]['resource_id'] ?? shown[i]['id']),
          autofocus: _television && _shelves.hero.isEmpty && i == 0,
          service: widget.service,
          artwork: _artwork,
          row: shown[i],
          onTap: () => widget.onResume(shown[i]),
          onDetails: () => openDetail(shown[i]),
        ),
      ),
    );
  }

  /// On TV the leading inset includes the space the sidebar reserves.
  EdgeInsets get _padding => _television
      ? EdgeInsets.only(
          left: MediaQuery.paddingOf(context).left + 54,
          right: 48,
        )
      : EdgeInsets.symmetric(
          horizontal: MediaQuery.sizeOf(context).width < 600 ? 16 : 30,
        );

  bool get _television => AppExperience.isTelevision(context);

  Widget _section(Widget child) =>
      Padding(padding: const EdgeInsets.only(bottom: 28), child: child);

  @override
  Widget build(BuildContext context) {
    final movie = _shelves.movies.firstOrNull;
    final series = _shelves.series.firstOrNull;
    return SnapshotPageLink(
      id: 'movie-detail',
      open: movie == null ? null : () => openDetail(movie),
      child: SnapshotPageLink(
        id: 'series-detail',
        open: series == null ? null : () => openDetail(series),
        child: ListenableBuilder(
          listenable: widget.service.space,
          builder: (context, _) => _buildHome(context),
        ),
      ),
    );
  }

  VoidCallback? get _addVideo {
    final space = widget.service.space;
    return space.usesSpaceSession && !space.spaceAdmin
        ? null
        : widget.onAddVideo;
  }

  /// A shared library that failed to sync, used with local media meanwhile.
  bool get _offlineLocal {
    final space = widget.service.space;
    final error = space.error;
    return space.usesSpaceSession &&
        (_dismissedSyncError != null ||
            (_windows &&
                error != null &&
                error != 'content_confirmation_required'));
  }

  VoidCallback? get _openFile =>
      _television || (widget.service.space.usesSpaceSession && !_offlineLocal)
      ? null
      : widget.onOpenFile;

  /// The empty home offers [openFile] in its body instead.
  List<HomeHeaderAction> _headerActions({bool openFile = true}) => [
    ...widget.headerActions,
    if (_openFile case final open? when openFile)
      HomeHeaderAction(
        key: const ValueKey('home-open-file'),
        icon: AppIcons.openFile,
        tooltip: AppLocalizations.of(context).openFile,
        onPressed: open,
      ),
    if (_addVideo case final add? when widget.showAddVideoHeader)
      HomeHeaderAction(
        key: const ValueKey('home-add-video'),
        icon: AppIcons.add,
        tooltip: AppLocalizations.of(context).addSource,
        onPressed: add,
      ),
  ];

  /// A desktop; televisions may run on one of its systems.
  bool get _windows =>
      !_television &&
      switch (Theme.of(context).platform) {
        TargetPlatform.windows ||
        TargetPlatform.macOS ||
        TargetPlatform.linux => true,
        _ => false,
      };

  /// The failure of the last sync of a shared library, if it needs a warning.
  String? get _shownSyncError {
    final space = widget.service.space;
    final error = space.usesSpaceSession ? space.error : null;
    return error == 'content_confirmation_required' ? null : error;
  }

  Widget _syncWarning(AppLocalizations l, String error) {
    final space = widget.service.space;
    void retry() {
      if (!space.busy) unawaited(space.refresh());
    }

    // On TV the button stays enabled during a sync, so it keeps the focus.
    Widget button(Key key, String label, VoidCallback? onPressed) => _television
        ? TvAction(
            key: key,
            primary: true,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            onPressed: onPressed,
            child: Text(label, style: const TextStyle(fontSize: 18)),
          )
        : ShadButton.ghost(key: key, onPressed: onPressed, child: Text(label));
    return Padding(
      padding: _windows
          ? _padding
          : _padding.add(const EdgeInsets.only(top: 8, bottom: 20)),
      child: AppAlert(
        key: const ValueKey('home-sync-warning'),
        kind: FeedbackKind.warning,
        title: syncFailureText(l, error),
        action: Wrap(
          spacing: _television ? 16 : 8,
          children: [
            button(
              const ValueKey('home-retry-sync'),
              l.retry,
              space.busy && !_television ? null : retry,
            ),
            if (widget.onBackToWelcome case final recover?)
              button(
                const ValueKey('home-sync-recover'),
                l.welcomeBack,
                recover,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHome(BuildContext context) {
    // Continuing with local media hides that failure until a sync succeeds.
    if (widget.service.space.error == null && !widget.service.space.busy) {
      _dismissedSyncError = null;
    }
    final content = _buildHomeContent(context);
    if (!_windows) return content;
    final l = AppLocalizations.of(context);
    final space = widget.service.space;
    final syncing = space.usesSpaceSession && space.busy;
    return AppBackground(
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (syncing) const LinearProgressIndicator(),
            if (_shownSyncError case final shown?) _syncWarning(l, shown),
            Expanded(child: content),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeContent(BuildContext context) {
    final l = AppLocalizations.of(context);
    final service = widget.service;
    final shelves = [
      _resumeShelf(
        l.continueWatching,
        _shelves.continueWatching,
        (limit) => service.continueWatching(limit: limit),
      ),
      if (!_hideRecentlyAdded)
        _posterShelf(l.recentlyAdded, null, _shelves.recentlyAdded),
      _posterShelf(l.movie, 'movie', _shelves.movies),
      _posterShelf(l.tvShows, 'series', _shelves.series),
    ];
    final empty = shelves.every((s) => s is SizedBox);
    final statuses = _controller.scanStates.map((state) {
      final f = state.source;
      final count = state.count;
      final retry =
          f.status == ScanStatus.failed || f.status == ScanStatus.interrupted;
      if (!f.scanning &&
          !retry &&
          !(f.status == ScanStatus.done && count == 0)) {
        return const SizedBox.shrink();
      }
      // Once videos show, a failed source is one quiet row instead of a card
      // pushing the shelves down; tapping it reveals the full reason.
      if (retry && !empty) return _failedScanRow(l, f);
      if (f.scanning && !empty) {
        return Padding(
          padding: _padding.add(const EdgeInsets.only(bottom: 8)),
          child: Text(
            '${f.name ?? l.sourceRootFolder} · ${l.homeFindingVideos(count)}',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: ShadTheme.of(context).textTheme.muted,
          ),
        );
      }
      return Padding(
        padding: _padding.add(const EdgeInsets.only(bottom: 16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(f.name ?? l.sourceRootFolder),
            Semantics(
              liveRegion: f.scanning,
              child: Text(
                f.scanning
                    ? l.homeFindingVideos(count)
                    : retry
                    ? l.homeScanInterrupted
                    : l.homeNoVideos,
              ),
            ),
            if (retry && f.error != null) Text(ScanStatus.error(f.error)!),
            if (retry)
              ShadButton.ghost(
                onPressed: () => service.startScan(f.id, widget.sources),
                child: Text(l.retry),
              ),
            if (!f.scanning && _addVideo != null)
              ShadButton.ghost(
                onPressed: _addVideo,
                child: Text(l.homeAdjustScope),
              ),
          ],
        ),
      );
    }).toList();
    final sharedSync = empty && !_windows ? _sharedSyncStatus(l) : null;
    if (sharedSync != null) return _framed(sharedSync, openFile: false);
    if (empty && statuses.every((s) => s is SizedBox)) {
      return _framed(_emptyHome(l), openFile: false);
    }
    final heroItems = [
      for (final row in _shelves.hero) ?HomeHeroItem.of(context, service, row),
    ];
    _hero.count = heroItems.length;
    final hero = heroItems.isEmpty ? null : _heroData(heroItems);
    final list = ListView(
      key: const PageStorageKey('home'),
      controller: _scroll,
      // Keep the last shelf reachable above the floating bar while allowing
      // earlier shelves to scroll behind its backdrop filter.
      padding: EdgeInsets.only(
        top: hero == null ? 20 : 0,
        bottom: 12 + MediaQuery.paddingOf(context).bottom,
      ),
      children: [
        if (hero != null) ...[
          switch (AppExperience.interactionOf(context)) {
            AppInteraction.tv => TvPageTop(child: TvHomeHero(data: hero)),
            AppInteraction.mobile => _withHeader(MobileHomeHero(data: hero)),
            AppInteraction.desktop => _withHeader(
              DesktopHomeHero(data: hero, inset: _padding.left + 26),
            ),
          },
          SizedBox(height: _television ? 8 : 4),
        ],
        // Desktops keep it above the page. An empty home shows it in full.
        if (!_windows && !empty)
          if (_shownSyncError case final error?
              when error != _dismissedSyncError)
            _syncWarning(l, error),
        ...statuses,
        ...shelves,
      ],
    );
    if (hero == null) return _framed(list);
    if (_television) return list;
    // The hero runs under the status bar; once it has scrolled away, a strip
    // of page colour keeps the status bar legible over the shelves.
    final top = MediaQuery.paddingOf(context).top;
    final background = ShadTheme.of(context).colorScheme.background;
    return AppBackground(
      child: Stack(
        children: [
          MediaQuery.removePadding(
            context: context,
            removeTop: true,
            child: list,
          ),
          if (top > 0)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: top,
              child: IgnorePointer(
                child: ListenableBuilder(
                  listenable: _scroll,
                  builder: (_, _) {
                    // Gaining a hero reparents the list. Until the old list
                    // detaches, use the newly attached position rather than
                    // ScrollController.offset, which requires a single client.
                    final position = _scroll.positions.lastOrNull;
                    final offset = position != null && position.hasPixels
                        ? position.pixels
                        : 0.0;
                    return Opacity(
                      opacity: ((offset - 240) / 80).clamp(0.0, 1.0),
                      child: ColoredBox(color: background),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget? _sharedSyncStatus(AppLocalizations l) {
    final space = widget.service.space;
    if (!space.usesSpaceSession) return null;
    if (space.busy) {
      return ContentState(message: l.welcomeLibrarySyncing, loading: true);
    }
    final error = space.error;
    if (error == null || error == 'content_confirmation_required') return null;
    if (_dismissedSyncError == error) return null;
    final hasLocalMedia =
        widget.sources.configs.any((c) => c.kind == SourceKind.local) ||
        _controller.hasFileSources ||
        space.resources.isNotEmpty;
    final canContinueLocal = hasLocalMedia || widget.onOpenFile != null;
    return SharedLibrarySyncFailure(
      error: error,
      onRetry: () {
        _dismissedSyncError = null;
        final refresh = space.refresh();
        _changed();
        unawaited(refresh);
      },
      onContinueLocal: canContinueLocal
          ? () => setState(() => _dismissedSyncError = error)
          : null,
      onBackToWelcome: widget.onBackToWelcome,
    );
  }

  Widget _emptyHome(AppLocalizations l) {
    final space = widget.service.space;
    final shared = space.usesSpaceSession;
    final offlineLocal = _offlineLocal;
    final add = _addVideo;
    final open = _openFile;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              offlineLocal
                  ? l.homeSyncOfflineLocalEmpty
                  : shared
                  ? (space.spaceAdmin
                        ? l.welcomeSharedEmptyAdmin
                        : l.welcomeSharedEmptyMember)
                  : !_controller.hasFileSources
                  ? (_addVideo == null
                        ? l.libraryNoFileSources
                        : l.homeAddSourceHelp)
                  : l.libraryEmptyNoMedia,
              textAlign: TextAlign.center,
            ),
            if (add != null || open != null) const SizedBox(height: 16),
            if (_television && add != null)
              TvAction(
                key: const ValueKey('tv-home-add-video'),
                autofocus: true,
                primary: true,
                onPressed: add,
                child: Text(l.addSource, style: const TextStyle(fontSize: 22)),
              )
            else
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (add != null)
                    ShadButton(
                      key: const ValueKey('home-add-video-empty'),
                      onPressed: add,
                      child: Text(l.addSource),
                    ),
                  if (open != null)
                    ShadButton.outline(
                      key: const ValueKey('home-open-local-file'),
                      onPressed: open,
                      child: Text(l.openFile),
                    ),
                  if (!_windows &&
                      offlineLocal &&
                      widget.onBackToWelcome != null)
                    ShadButton.ghost(
                      key: const ValueKey('sync-back-to-welcome'),
                      onPressed: () {
                        setState(() => _dismissedSyncError = null);
                        widget.onBackToWelcome?.call();
                      },
                      child: Text(l.welcomeBack),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  /// Without a hero, phones and desktops keep the regular page header.
  Widget _framed(Widget body, {bool openFile = true}) => _television
      ? body
      : AppPage(
          bottomSafeArea: false,
          pageContext: const PageContextData(pageType: 'home'),
          title: Text(AppLocalizations.of(context).home),
          trailing: [
            for (final action in _headerActions(openFile: openFile))
              Tooltip(
                message: action.tooltip,
                child: Semantics(
                  label: action.tooltip,
                  button: true,
                  excludeSemantics: true,
                  child: ShadIconButton.ghost(
                    key: action.key,
                    width: 40,
                    height: 40,
                    icon: Icon(action.icon),
                    onPressed: action.onPressed,
                  ),
                ),
              ),
          ],
          body: body,
        );

  /// Header buttons float over the top of the hero and
  /// scroll away with it.
  Widget _withHeader(Widget hero) {
    final mobile =
        AppExperience.interactionOf(context) == AppInteraction.mobile;
    final top = MediaQuery.paddingOf(context).top;
    return Stack(
      children: [
        hero,
        Positioned(
          top: top + (mobile ? 6 : 14),
          left: _padding.left + (mobile ? 4 : 26),
          right: _padding.right + (mobile ? 0 : 14),
          child: PageHeaderActions(
            children: [
              for (final action in _headerActions())
                GlassIconButton(
                  key: action.key,
                  icon: action.icon,
                  tooltip: action.tooltip,
                  size: 38,
                  onPressed: action.onPressed,
                ),
              AssistantButton(
                builder: (context, action) => GlassIconButton(
                  icon: AppIcons.assistant,
                  tooltip: action.label,
                  size: 38,
                  onPressed: () => action.open(context),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  HomeHeroData _heroData(List<HomeHeroItem> items) {
    final l = AppLocalizations.of(context);
    final resuming = {for (final row in _shelves.continueWatching) row['id']};
    return HomeHeroData(
      items: items,
      controller: _hero,
      artwork: _artwork,
      onPlay: _playHero,
      onDetails: (item) => openDetail(item.row),
      playLabel: (item) =>
          resuming.contains(item.id) ? l.continueWatching : l.play,
    );
  }

  /// Plays the featured movie, or the series' next episode; a choice of
  /// versions goes through the detail page instead.
  Future<void> _playHero(HomeHeroItem item) async {
    final detail = MediaDetailController(
      service: widget.service,
      media: item.row,
    );
    final target = detail.series ? detail.nextEpisode() : detail.id;
    final versions = target == null ? null : detail.versions(target);
    detail.dispose();
    if (versions != null && versions.length == 1) {
      await playResource(context, versions.first);
    } else {
      await openDetail(item.row);
    }
  }

  final _expandedScanErrors = <Object>{};

  Widget _failedScanRow(AppLocalizations l, FileSource f) {
    final theme = ShadTheme.of(context);
    final reason = ScanStatus.error(f.error);
    final expanded = _expandedScanErrors.contains(f.id);
    final status = f.status == ScanStatus.failed
        ? l.scanStatusFailed
        : l.scanStatusInterrupted;
    final toggle = reason == null
        ? null
        : () => setState(() {
            if (!_expandedScanErrors.remove(f.id)) {
              _expandedScanErrors.add(f.id);
            }
          });
    final focusable = _television && toggle != null;
    // Inside a TvAction the text takes the color that contrasts with its fill.
    Widget text(BuildContext context) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${f.name ?? l.sourceRootFolder} · $status',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: focusable
              ? theme.textTheme.small.copyWith(
                  color: DefaultTextStyle.of(context).style.color,
                )
              : theme.textTheme.small,
        ),
        if (reason != null)
          Text(
            reason,
            maxLines: expanded ? null : 1,
            overflow: expanded ? null : TextOverflow.ellipsis,
            style: theme.textTheme.muted.copyWith(
              fontSize: 12,
              color: focusable
                  ? DefaultTextStyle.of(context).style.color
                        ?.withValues(alpha: .7)
                  : null,
            ),
          ),
      ],
    );
    return Padding(
      key: ValueKey('home-scan-failed-${f.id}'),
      padding: _padding.add(const EdgeInsets.only(bottom: 12)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(
              AppIcons.warning,
              size: 16,
              color: theme.colorScheme.mutedForeground,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: focusable
                ? TvAction(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    focusScale: 1,
                    onPressed: toggle,
                    child: Builder(builder: text),
                  )
                : GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: toggle,
                    child: text(context),
                  ),
          ),
          ShadButton.ghost(
            size: ShadButtonSize.sm,
            onPressed: () => widget.service.startScan(f.id, widget.sources),
            child: Text(l.retry),
          ),
        ],
      ),
    );
  }
}

class SharedLibrarySyncFailure extends StatelessWidget {
  const SharedLibrarySyncFailure({
    super.key,
    required this.error,
    required this.onRetry,
    this.onContinueLocal,
    required this.onBackToWelcome,
  });

  final String error;
  final VoidCallback onRetry;
  final VoidCallback? onContinueLocal;
  final VoidCallback? onBackToWelcome;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return ContentState(
      message: syncFailureText(l, error),
      error: true,
      retryLabel: l.retry,
      onRetry: onRetry,
      secondaryAction: onContinueLocal != null
          ? ShadButton.ghost(
              key: const ValueKey('sync-continue-local'),
              onPressed: onContinueLocal,
              child: Text(l.syncContinueLocal),
            )
          : onBackToWelcome == null
          ? null
          : ShadButton.ghost(
              key: const ValueKey('sync-back-to-welcome'),
              onPressed: onBackToWelcome,
              child: Text(l.welcomeBack),
            ),
    );
  }
}
