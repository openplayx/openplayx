import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
// Flutter 3.47, which the LG and Samsung SDKs use, exports it only from here.
// ignore: unnecessary_import
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:flutter/services.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../settings/app_theme_controller.dart';
import '../settings/account_sync_page.dart';
import '../shared/components/feedback/app_feedback.dart';
import '../../core/capabilities/metadata_capability.dart';
import '../../core/models/media_genres.dart';
import '../../core/capabilities/source_capability.dart';
import '../../data/sources/source_config.dart';
import '../../capabilities/sources/source_manager.dart';
import '../../l10n/l10n.dart';
import '../../capabilities/artwork/artwork_service.dart';
import '../../capabilities/library/library_service.dart';
import '../../capabilities/library/media_models.dart';
import '../../capabilities/space/space_model.dart';
import 'controllers/media_detail_controller.dart';
import '../shared/adaptive/snapshot_navigation.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/adaptive/assistant_action.dart';
import '../shared/components/media/content_row.dart';
import '../shared/foundations/icons/app_icons.dart';
import '../shared/foundations/tokens/app_motion.dart';
import '../shared/foundations/tokens/app_spacing.dart';
import 'audio_subtitle_debug_page.dart';
import '../../capabilities/speech/subtitle_generation_service.dart';
import 'library_browse_page.dart';
import 'metadata_artwork.dart';
import 'widgets/person_portrait.dart';
import 'metadata_page.dart';
import 'title_logo.dart';
import 'media_tiles.dart' show MediaTileInfo;
import '../../core/format/byte_size.dart';
import '../shared/adaptive/app_experience.dart';
import '../shared/adaptations/tv/tv_action.dart';
import '../shared/adaptations/tv/tv_focus_guard.dart';
import '../shared/adaptations/tv/tv_page_top.dart';
import '../shared/components/surfaces/glass.dart';
import 'state/detail_summary.dart';
import '../shared/components/surfaces/media_canvas.dart';

part 'media_detail_sections.dart';
part 'media_detail_widgets.dart';
part 'media_file_detail.dart';
part 'adaptations/desktop/media_detail_desktop.dart';
part 'adaptations/mobile/media_detail_mobile.dart';
part 'adaptations/tv/media_detail_tv.dart';

/// Plays one resource of a media item; supplied by the library page.
typedef PlayResource = Future<void> Function(
  BuildContext context,
  MediaVersion version,
);

/// Cinematic detail page: a full-bleed backdrop that melts into a blurred
/// wash of its own colours, the title (logo when available) above a glass
/// play button, facts and overview beside it, then horizontal shelves for
/// episodes, the film collection, cast and crew, versions and genres.
///
/// Surfaces and text share the application theme; artwork supplies the wash.
class MediaDetailPage extends StatefulWidget {
  const MediaDetailPage({
    super.key,
    required this.service,
    required this.sources,
    required this.artwork,
    required this.media,
    required this.play,
    this.playFromBeginning,
    required this.resourceLabel,
  });
  final LibraryService service;
  final SourceManager sources;
  final ArtworkService artwork;
  final dynamic media;
  final PlayResource play;
  final PlayResource? playFromBeginning;
  final String Function(MediaVersion version) resourceLabel;

  static bool isSeries(LibraryService service, String id) =>
      MediaDetailController.isSeries(service, id);

  @override
  State<MediaDetailPage> createState() => _MediaDetailPageState();
}

class _MediaDetailPageState extends State<MediaDetailPage>
    with WidgetsBindingObserver {
  AppLocalizations get l => AppLocalizations.of(context);
  LibraryService get service => widget.service;
  late final MediaDetailController _c = MediaDetailController(
    service: widget.service,
    media: widget.media,
  )..addListener(_changed);
  String get _id => _c.id;
  bool get _busy => _c.busy;
  final _episodeScroll = ScrollController();
  int _episodeChunk = 0;
  Timer? _preparationTimer;
  PlaybackPreparationCancellation? _preparation;
  (String, String)? _preparedResource;
  bool _foreground = true;
  Animation<double>? _coverAnimation;

  void _routeAnimationChanged(AnimationStatus status) {
    if (status == AnimationStatus.dismissed) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _schedulePreparation();
      });
    } else {
      _cancelPreparation();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final animation = ModalRoute.of(context)?.secondaryAnimation;
    if (!identical(animation, _coverAnimation)) {
      _coverAnimation?.removeStatusListener(_routeAnimationChanged);
      _coverAnimation = animation;
      animation?.addStatusListener(_routeAnimationChanged);
    }
  }

  void _cancelPreparation() {
    _preparationTimer?.cancel();
    _preparation?.cancel();
    _preparation = null;
    _preparedResource = null;
  }

  void _schedulePreparation() {
    if (!mounted ||
        !_foreground ||
        _busy ||
        ModalRoute.of(context)?.isCurrent != true) {
      return;
    }
    final target = _c.snapshotMedia;
    if (target == null) return;
    final configs = {for (final c in widget.sources.configs) c.id: c};
    final candidates = _c.versions(target).where((v) {
      final source = configs[v.ref.instanceId];
      return source?.kind == SourceKind.smb &&
          source!.enabled &&
          (source.remote != null || source.remoteAccess != null) &&
          ['.mp4', '.m4v', '.mov'].any(v.ref.id.toLowerCase().endsWith);
    });
    if (candidates.isEmpty) {
      _cancelPreparation();
      return;
    }
    final resource = candidates.first.ref;
    final key = (resource.instanceId, resource.id);
    if (_preparedResource == key && _preparation?.cancelled == false) return;
    _cancelPreparation();
    _preparedResource = key;
    final cancellation = _preparation = PlaybackPreparationCancellation(
      wanted: () =>
          mounted && _foreground && ModalRoute.of(context)?.isCurrent == true,
    );
    _preparationTimer = Timer(const Duration(milliseconds: 350), () {
      if (mounted && _foreground && ModalRoute.of(context)?.isCurrent == true) {
        unawaited(widget.sources.preparePlayback(resource, cancellation));
      } else {
        cancellation.cancel();
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _foreground = state == AppLifecycleState.resumed;
    if (_foreground) {
      _schedulePreparation();
    } else {
      _cancelPreparation();
    }
  }

  Map<String, dynamic> get _fields => _c.fields;
  bool get _series => _c.series;

  void _changed() {
    if (mounted) {
      setState(() {});
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _schedulePreparation();
      });
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _foreground =
        WidgetsBinding.instance.lifecycleState == null ||
        WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;
    WidgetsBinding.instance.addPostFrameCallback((_) => _schedulePreparation());
    _episodeScroll.addListener(_trackEpisodeChunk);
  }

  @override
  void dispose() {
    _coverAnimation?.removeStatusListener(_routeAnimationChanged);
    WidgetsBinding.instance.removeObserver(this);
    _cancelPreparation();
    _c.dispose();
    _episodeScroll.dispose();
    super.dispose();
  }

  void _trackEpisodeChunk() {
    final stride = _M.stillWidth + _M.stillGap;
    final chunk = (_episodeScroll.offset / stride + 0.5) ~/ _M.episodeChunk;
    if (chunk != _episodeChunk) setState(() => _episodeChunk = chunk);
  }

  Future<void> _play(MediaVersion version, {bool startFromBeginning = false}) {
    _cancelPreparation();
    final play = startFromBeginning
        ? (widget.playFromBeginning ?? widget.play)
        : widget.play;
    return _c.play(() => play(context, version));
  }

  /// File size (when known) and where the version plays from.
  String _versionLabel(MediaVersion version) {
    final size = version.size;
    final label = widget.resourceLabel(version);
    if (size == null) return label;
    final formatted = formatBytes(size, locale: l.localeName);
    return label.isEmpty ? formatted : '$formatted · $label';
  }

  /// Plays a media item, asking which version when it has several, largest
  /// first.
  Future<void> _playMedia(
    String media, {
    bool startFromBeginning = false,
  }) async {
    final versions = _c.versions(media);
    if (versions.isEmpty) return;
    if (versions.length == 1) {
      return _play(versions.first, startFromBeginning: startFromBeginning);
    }
    final picked = await _chooseVersion(media);
    if (picked != null && mounted) {
      await _play(picked, startFromBeginning: startFromBeginning);
    }
  }

  Future<MediaVersion?> _chooseVersion(String media) =>
      showShadDialog<MediaVersion>(
        context: context,
        builder: (c) => ShadDialog(
          title: Text(
            AppExperience.isTelevision(context)
                ? l.detailVersions
                : l.chooseVersion,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480, maxHeight: 360),
            child: ListView(
              shrinkWrap: true,
              children: [
                for (final (index, version) in _c.versions(media).indexed)
                  ContentRow(
                    key: ValueKey('media-version-$index'),
                    leading: Icon(AppIcons.playMedia),
                    title: Text(version.name),
                    subtitle: Text(_versionLabel(version)),
                    onTap: () => Navigator.pop(c, version),
                  ),
              ],
            ),
          ),
        ),
      );

  Future<void> _openSyncHistory() async {
    var media = _id;
    if (_series) {
      final episode = await _pickEpisode();
      if (episode == null) return;
      media = episode.id;
    }
    final versions = _c.versions(media);
    if (versions.isEmpty) return;
    final selected = versions.length == 1
        ? versions.first
        : await _chooseVersion(media);
    if (selected == null || !mounted) return;
    Map<String, dynamic>? binding;
    try {
      binding = await service.space.resourceForHistory(selected.id);
    } catch (e) {
      if (!mounted) return;
      showAppToast(
        context,
        syncFailureText(l, SpaceModel.failureCode(e)),
        kind: FeedbackKind.error,
      );
      return;
    }
    if (!mounted) return;
    if (binding == null) {
      showAppToast(context, l.syncHistoryNotSynced, kind: FeedbackKind.info);
      return;
    }
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SyncHistoryPage(
          space: service.space,
          resource: binding!,
          onResume: (_) => _play(selected),
        ),
      ),
    );
  }

  Widget _syncHistoryButton() => Padding(
    padding: const EdgeInsets.only(top: 10),
    child: _GlassButton(
      height: 44,
      semanticLabel: l.syncHistory,
      onPressed: _busy ? null : _openSyncHistory,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(AppIcons.history, size: 18, color: _C.text(context)),
          const SizedBox(width: 8),
          Text(l.syncHistory, style: TextStyle(color: _C.text(context))),
        ],
      ),
    ),
  );

  Future<void> _openMetadata() async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'MetadataPage'),
        builder: (_) =>
            MetadataPage(library: service, sources: widget.sources, media: _id),
      ),
    );
    if (mounted) setState(() {});
  }

  bool get _debuggable => _c.debuggable;

  /// Series/season: choose a season and an episode first; a whole series
  /// is never processed as one video (design §3.1).
  Future<MediaItem?> _pickEpisode() async {
    final groups = _c.playableEpisodes();
    if (groups.isEmpty) return null;
    return showShadDialog<MediaItem>(
      context: context,
      builder: (c) => ShadDialog(
        title: Text(l.asrChooseEpisode),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480, maxHeight: 420),
          child: ListView(
            shrinkWrap: true,
            children: [
              for (final (:season, :episodes) in groups) ...[
                if (season != null)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 12, 8, 4),
                    child: Text(
                      l.seasonLabel(season.season ?? 0),
                      style: ShadTheme.of(c).textTheme.small,
                    ),
                  ),
                for (final e in episodes)
                  ContentRow(
                    key: ValueKey('asr-episode-${e.id}'),
                    title: Text(
                      (e.episode ?? 0) > 0
                          ? '${l.episodeLabel(e.episode!)}  ${e.title}'
                          : e.title,
                    ),
                    onTap: () => Navigator.pop(c, e),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openAudioSubtitleDebug() async {
    if (_busy) return;
    MediaItem? episode;
    var media = _id;
    if (_series) {
      episode = await _pickEpisode();
      if (episode == null || !mounted) return;
      media = episode.id;
    }
    final versions = _c.versions(media);
    if (versions.isEmpty) return;
    // Show the chosen version explicitly; never switch sources silently.
    final version = versions.length == 1
        ? versions.first
        : await _chooseVersion(media);
    if (version == null || !mounted) return;
    String? episodeLabel;
    if (episode != null) {
      final season = service.metadata.fields(media)['season'];
      final number = episode.episode ?? 0;
      episodeLabel = [
        if (season is int) l.seasonLabel(season),
        if (number > 0) l.episodeLabel(number),
        episode.title,
      ].join(' · ');
    }
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'AudioSubtitleDebugPage'),
        builder: (_) => AudioSubtitleDebugPage(
          service: SubtitleGenerationService.current,
          target: AudioSubtitleTarget(
            resource: version.ref,
            title: _c.title,
            resourceName: version.name,
            episodeLabel: episodeLabel,
            versionLabel: '${version.name} · ${widget.resourceLabel(version)}',
          ),
        ),
      ),
    );
  }

  void _openMedia(MediaItem media) {
    if (media.id == _id) return;
    _pushDetail(context, media.toRow());
  }

  /// Library titles of the same genre.
  void _openGenre(String name) => openLibraryCategory(
    context,
    title: name,
    genre: MediaGenres.keyOf(name),
    service: service,
    artwork: widget.artwork,
    onOpen: _pushDetail,
  );

  void _pushDetail(BuildContext context, dynamic media) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'MediaDetailPage'),
        builder: (_) => MediaDetailPage(
          service: service,
          sources: widget.sources,
          artwork: widget.artwork,
          media: media,
          play: widget.play,
          playFromBeginning: widget.playFromBeginning,
          resourceLabel: widget.resourceLabel,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final media = _c.snapshotMedia;
    final version = media == null ? null : _c.versions(media).firstOrNull;
    return SnapshotPageLink(
      id: 'player',
      open: version == null ? null : () => _play(version),
      child: SnapshotPageLink(
        id: 'media-metadata',
        open:
            snapshotTourRequested &&
                media != null &&
                !AppExperience.isTelevision(context)
            ? _openMetadata
            : null,
        child: _buildPage(context),
      ),
    );
  }

  Widget _buildPage(BuildContext context) =>
      MediaCanvas(child: Builder(builder: _buildDetail));

  Widget _buildDetail(BuildContext context) {
    if (AppExperience.isTelevision(context)) return _tvDetail();
    final fields = _fields;
    final title = _c.title;
    final backdrop =
        service.metadata.selectedArtwork(_id, type: 'backdrop') ??
        service.metadata.selectedArtwork(_id, type: 'thumbnail');
    final poster = service.metadata.selectedArtwork(_id);
    final wash = backdrop ?? poster;
    final developer = AppAppearance.maybeOf(context)?.developerMode ?? false;
    final top = MediaQuery.paddingOf(context).top;
    final assistant = AssistantAction.maybeOf(context);
    return PageContextScope(
      data: PageContextData(
        pageType: 'media_detail',
        title: title,
        entity: {'media_id': _id, 'kind': fields['kind']},
        state: {
          'watched': _c.watched,
          'isSeries': _series,
          'playable': _c.playable,
        },
      ),
      child: Scaffold(
        backgroundColor: _C.base(context),
        body: DefaultTextStyle.merge(
          style: TextStyle(
            color: _C.text(context),
            fontFamily: ShadTheme.of(context).textTheme.p.fontFamily,
            fontFamilyFallback: ShadTheme.of(context)
                .textTheme
                .p
                .fontFamilyFallback,
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: _Wash(service: widget.artwork, art: wash),
              ),
              LayoutBuilder(
                builder: (context, box) {
                  final width = box.maxWidth;
                  final wide = width >= 640;
                  if (_c.usesFileDetails) {
                    return _fileDetails(title, backdrop ?? poster, top, wide);
                  }
                  final maxHeroHeight = box.maxHeight * 0.85;
                  final heroHeight = backdrop == null
                      ? (wide ? 420.0 : 300.0)
                      : (width * 9 / 16)
                            .clamp(
                              math.min(260.0, maxHeroHeight),
                              maxHeroHeight,
                            )
                            .toDouble();
                  return Stack(
                    children: [
                      if (backdrop != null)
                        Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          height: heroHeight,
                          child: _Hero(service: widget.artwork, art: backdrop),
                        ),
                      ListView(
                        padding: EdgeInsets.only(bottom: _M.sectionGap + 16),
                        children: [
                          Container(
                            constraints: BoxConstraints(
                              minHeight: math.max(0.0, heroHeight - 42),
                            ),
                            alignment: Alignment.bottomLeft,
                            padding: EdgeInsets.fromLTRB(
                              _M.gutter + (wide ? _M.columnInset : 0),
                              top + 72,
                              wide ? _M.rightPadding : _M.gutter,
                              0,
                            ),
                            child: wide
                                ? _wideInfo(title, fields)
                                : _narrowInfo(title, fields),
                          ),
                          const SizedBox(height: 52),
                          ..._sections(fields, title),
                        ],
                      ),
                    ],
                  );
                },
              ),
              // Resolving a remote file can take seconds; show it instead of
              // silently ignoring taps. The back button stays usable above it.
              if (_busy)
                Positioned.fill(
                  child: ColoredBox(
                    key: const ValueKey('media-opening'),
                    color: _C.base(context).withValues(alpha: .78),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox.square(
                            dimension: 32,
                            child: CircularProgressIndicator(strokeWidth: 3),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          Text(l.loading),
                        ],
                      ),
                    ),
                  ),
                ),
              Positioned(
                top: top + AppSpacing.md + 2,
                left: AppSpacing.md,
                child: _CircleButton(
                  icon: Icons.chevron_left_rounded,
                  iconSize: 26,
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
              ),
              if (assistant != null || developer)
                Positioned(
                  top: top + AppSpacing.md + 2,
                  left: AppSpacing.md + 48,
                  right: AppSpacing.md,
                  child: PageHeaderActions(
                    children: [
                      if (developer)
                        _CircleButton(
                          key: const ValueKey('media-metadata'),
                          icon: AppIcons.metadata,
                          iconSize: 18,
                          tooltip: l.metadata,
                          onPressed: _openMetadata,
                        ),
                      if (assistant != null)
                        AssistantButton(
                          builder: (context, action) => _CircleButton(
                            icon: AppIcons.assistant,
                            iconSize: 20,
                            onPressed: () => action.open(context),
                          ),
                        ),
                    ],
                  ),
                ),
              // Audio extraction / subtitle recognition debug (developer, §3).
              if (developer && _debuggable)
                Positioned(
                  top: top + AppSpacing.md + 2,
                  right:
                      AppSpacing.md +
                      (assistant != null ? 36 + AppSpacing.sm : 0) +
                      36 +
                      AppSpacing.sm,
                  child: _CircleButton(
                    key: const ValueKey('media-audio-subtitle-debug'),
                    icon: Icons.subtitles_outlined,
                    iconSize: 18,
                    tooltip: l.asrDebugTitle,
                    onPressed: _openAudioSubtitleDebug,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------- header

  /// setState for the section builders in the part files.
  void _update(VoidCallback fn) => setState(fn);
}
