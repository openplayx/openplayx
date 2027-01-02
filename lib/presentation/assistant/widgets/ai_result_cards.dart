import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../assistant/plugins/external/external_service_registry.dart';
import '../../../assistant/plugins/external/remote_downloads.dart';
import '../../../capabilities/artwork/artwork_service.dart';
import '../../../capabilities/library/library_service.dart';
import '../../../capabilities/library/media_models.dart';
import '../../../core/capabilities/source_capability.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../library/controllers/media_detail_controller.dart';
import '../../library/media_tiles.dart';
import '../../library/state/detail_summary.dart';
import '../../shared/adaptive/app_experience.dart';
import '../../shared/components/external_link.dart';
import '../../shared/components/feedback/app_feedback.dart';
import '../../shared/components/media/media_shelf.dart';
import '../../shared/foundations/icons/app_icons.dart';
import '../../shared/foundations/tokens/app_metrics.dart';
import '../../shared/foundations/tokens/app_semantic_colors.dart';
import '../state/ai_results.dart';
import 'ai_download_card.dart';
import 'ai_download_sheet.dart';
import 'ai_result_parts.dart';
import 'ai_version_sheet.dart';

/// What the cards below a reply need from the App. Their buttons act at once
/// and never go through the model.
class AiResultActions {
  const AiResultActions({
    required this.library,
    required this.artwork,
    required this.sourceName,
    required this.play,
    required this.playFile,
    required this.searchSource,
    this.downloads,
    this.playEntry,
    this.addSource,
    this.recheckService,
  });

  final LibraryService library;
  final ArtworkService artwork;

  /// Null when the source was removed.
  final String? Function(String source) sourceName;
  final Future<void> Function(MediaVersion version, {bool fromBeginning}) play;
  final Future<void> Function(Map<String, dynamic> file) playFile;

  /// Repeats a search on one source; the files have a `ref` and a `title`.
  final Future<List<Map<String, dynamic>>> Function(AiFailedSource source)
  searchSource;

  /// Downloads by connected services; null where the App offers none.
  final RemoteDownloads? downloads;
  final Future<void> Function(SourceEntry entry)? playEntry;

  /// Null for people who may not add one.
  final Future<void> Function()? addSource;
  final Future<void> Function(ExternalService service)? recheckService;
}

/// A download that a card handed over, to keep in the conversation.
typedef AiHandedOver = ({
  String title,
  String? quality,
  String service,
  String tool,
  Map<String, dynamic> arguments,
  Map<String, dynamic> result,
});

/// Everything the searches of one reply found.
class AiResultCards extends StatefulWidget {
  const AiResultCards({
    super.key,
    required this.results,
    this.actions,
    this.opened = const {},
    this.onOpened,
    this.onSuggest,
    this.onHandedOver,
    this.onOpenServices,
    this.latest = false,
    this.focusDownload,
  });

  final AiResults results;
  final AiResultActions? actions;

  /// Pages already visited from the chat.
  final Set<Uri> opened;
  final ValueChanged<Uri>? onOpened;

  /// Asks another question; null while that is not possible.
  final ValueChanged<String>? onSuggest;

  /// Told about a download started here; null while nothing can be started.
  final ValueChanged<AiHandedOver>? onHandedOver;

  /// Opens the page that connects services.
  final VoidCallback? onOpenServices;

  /// Below the newest reply, the only one that says what could be set up.
  final bool latest;

  /// The download just started with a remote, which takes the focus.
  final String? focusDownload;

  @override
  State<AiResultCards> createState() => _AiResultCardsState();
}

class _AiResultCardsState extends State<AiResultCards> {
  static const _libraryLimit = 6, _rowLimit = 5;
  final _expanded = <String>{};
  final _answered = <String, List<Map<String, dynamic>>>{};
  String? _retrying;
  bool _acting = false, _rechecking = false;
  RemoteDownloads? get _downloads => widget.actions?.downloads;

  @override
  void initState() {
    super.initState();
    _adopt();
  }

  @override
  void didUpdateWidget(AiResultCards oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.results, widget.results)) _adopt();
  }

  /// A download the assistant started, or one from an older conversation, is
  /// followed like one from a card.
  void _adopt() {
    final downloads = _downloads;
    if (downloads == null) return;
    for (final started in widget.results.downloads) {
      final id = RemoteDownloads.idOf(started.arguments, started.result);
      if (id == null || downloads[id]?.foreign == false) continue;
      downloads.adopt(started.service, started.arguments, started.result);
    }
  }

  Future<void> _download(AiWebResult page) async {
    final downloads = _downloads, done = widget.onHandedOver;
    if (downloads == null || done == null) return;
    final started = await showAiDownloadSheet(
      context,
      page: page,
      downloads: downloads,
      artwork: widget.actions?.artwork,
      onOpen: () => unawaited(_open(page)),
    );
    if (started != null) done(started);
  }

  /// With a remote, a video first asks where to watch it.
  Future<void> _select(AiWebResult page) async {
    if (_downloads?.service == null ||
        page.live ||
        widget.onHandedOver == null) {
      return _open(page);
    }
    final choice = await showTvVideoChoice(
      context,
      page: page,
      artwork: widget.actions?.artwork,
    );
    if (!mounted || choice == null) return;
    await (choice == TvVideoChoice.phone ? _open(page) : _download(page));
  }

  Future<void> _recheck(ExternalService service) async {
    if (_rechecking) return;
    setState(() => _rechecking = true);
    try {
      await widget.actions!.recheckService!(service);
    } catch (_) {
      if (mounted) {
        showAppToast(
          context,
          AppLocalizations.of(context).aiDownloadServiceOffline,
          kind: FeedbackKind.error,
        );
      }
    }
    if (mounted) setState(() => _rechecking = false);
  }

  /// What keeps videos from being downloaded, with the way to change it.
  Widget? _serviceNotice(bool television) {
    final downloads = _downloads, l = AppLocalizations.of(context);
    if (!widget.latest ||
        downloads == null ||
        downloads.service != null ||
        !widget.results.videos.any((video) => !video.live)) {
      return null;
    }
    final open = television ? null : widget.onOpenServices;
    final service = downloads.unavailable;
    if (service == null) {
      return AiResultNotice(
        key: const ValueKey('ai-download-no-service'),
        icon: AppIcons.server,
        title: l.aiDownloadNoService,
        message: television
            ? l.aiDownloadNoServiceTvHelp
            : l.aiDownloadNoServiceHelp,
        action: open == null
            ? null
            : ShadButton.outline(
                onPressed: open,
                child: Text(l.aiDownloadConnect),
              ),
      );
    }
    return switch (service.status) {
      ExternalServiceStatus.needsAuth => AiResultNotice(
        key: const ValueKey('ai-download-needs-auth'),
        icon: AppIcons.lock,
        title: l.aiDownloadNeedsAuth,
        message: l.aiDownloadNeedsAuthHelp,
        action: open == null
            ? null
            : ShadButton(onPressed: open, child: Text(l.aiDownloadAuthorize)),
      ),
      ExternalServiceStatus.connectionFailed => AiResultNotice(
        key: const ValueKey('ai-download-offline'),
        icon: AppIcons.unlink,
        title: l.aiDownloadServiceOffline,
        message: l.aiDownloadServiceOfflineHelp,
        action: widget.actions?.recheckService == null
            ? null
            : ShadButton.outline(
                enabled: !_rechecking,
                leading: const Icon(AppIcons.refresh, size: 16),
                onPressed: () => unawaited(_recheck(service)),
                child: Text(l.retry),
              ),
      ),
      // Still being checked.
      _ => null,
    };
  }

  Future<void> _act(Future<void> Function() action) async {
    if (_acting) return;
    _acting = true;
    try {
      await action();
    } catch (error) {
      if (!mounted) return;
      showAppToast(
        context,
        error is PluginException && error.message.isNotEmpty
            ? error.message
            : AppLocalizations.of(context).aiActionExpired,
        kind: FeedbackKind.error,
      );
    } finally {
      _acting = false;
    }
  }

  Future<void> _open(AiWebResult page) async {
    final opened = await openExternalLink(
      context,
      page.uri,
      title: AppLocalizations.of(context).aiViewOnPhone(page.platform),
    );
    if (opened && mounted) widget.onOpened?.call(page.uri);
  }

  Future<void> _retry(AiFailedSource source) async {
    if (_retrying != null) return;
    setState(() => _retrying = source.id);
    List<Map<String, dynamic>>? files;
    try {
      files = await widget.actions!.searchSource(source);
    } catch (_) {
      if (mounted) {
        showAppToast(
          context,
          AppLocalizations.of(context).actionFailedRetry,
          kind: FeedbackKind.error,
        );
      }
    }
    if (!mounted) return;
    setState(() {
      _retrying = null;
      if (files != null) _answered[source.id] = files;
    });
  }

  List<T> _limited<T>(String section, List<T> items, int limit) =>
      _expanded.contains(section) ? items : items.take(limit).toList();

  Widget _more(String section) => Align(
    alignment: AlignmentDirectional.centerStart,
    child: ShadButton.ghost(
      key: ValueKey('ai-results-more-$section'),
      onPressed: () => setState(() => _expanded.add(section)),
      child: Text(AppLocalizations.of(context).detailViewAll),
    ),
  );

  Widget _heading(String text) =>
      Text(text, style: ShadTheme.of(context).textTheme.muted);

  List<Widget> _library(AiResultActions actions, bool television) {
    final ids = widget.results.library;
    if (ids.isEmpty) return const [];
    final shown = _limited('library', ids, _libraryLimit);
    // Several titles of the library alone read best as posters; a title next
    // to web results, or one to go on with, as a card with its button.
    final posters =
        ids.length > 1 &&
        !widget.results.resuming &&
        widget.results.videos.isEmpty &&
        widget.results.pages.isEmpty;
    Widget item(String id, {required bool poster, double? width}) =>
        _LibraryResult(
          key: ValueKey('ai-library-$id'),
          id: id,
          actions: actions,
          poster: poster,
          width: width,
          act: _act,
        );
    return [
      if (posters)
        LayoutBuilder(
          builder: (context, box) {
            const gap = 16.0;
            final tile = television ? 160.0 : 150.0;
            final columns = ((box.maxWidth + gap) / (tile + gap)).floor().clamp(
              2,
              6,
            );
            final width = (box.maxWidth - gap * (columns - 1)) / columns;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final id in shown)
                  item(id, poster: true, width: width.clamp(0, 180)),
              ],
            );
          },
        )
      else
        for (final id in shown) item(id, poster: false),
      if (shown.length < ids.length) _more('library'),
    ];
  }

  List<Widget> _web(
    String section,
    List<AiWebResult> items,
    bool television, {
    String? heading,
  }) {
    if (items.isEmpty) return const [];
    final shown = _limited(section, items, _rowLimit);
    final l = AppLocalizations.of(context);
    return [
      if (heading != null) _heading(heading),
      if (television && section == 'videos')
        _VideoShelf(
          videos: shown,
          artwork: widget.actions?.artwork,
          opened: widget.opened,
          onOpen: _select,
        )
      else
        AiPanel(
          children: [
            for (final page in shown)
              _WebRow(
                key: ValueKey('ai-web-${page.uri}'),
                page: page,
                artwork: widget.actions?.artwork,
                note: widget.opened.contains(page.uri)
                    ? l.aiJustOpened
                    : page.views == null
                    ? null
                    : l.aiViews(
                        NumberFormat.compact(locale: l.localeName)
                            .format(page.views),
                      ),
                onOpen: () => _open(page),
                download:
                    page.video && !page.live && _downloads?.service != null
                    ? ShadButton.ghost(
                        key: ValueKey('ai-download-${page.uri}'),
                        enabled: widget.onHandedOver != null,
                        size: ShadButtonSize.sm,
                        onPressed: () => unawaited(_download(page)),
                        child: Text(l.aiDownload),
                      )
                    : null,
              ),
          ],
        ),
      if (shown.length < items.length) _more(section),
    ];
  }

  @override
  Widget build(BuildContext context) => switch (_downloads) {
    null => _content(context),
    final downloads => ListenableBuilder(
      listenable: downloads,
      builder: (context, _) => _content(context),
    ),
  };

  Widget _content(BuildContext context) {
    final l = AppLocalizations.of(context);
    final results = widget.results, actions = widget.actions;
    final television = AppExperience.isTelevision(context);
    final files = [
      ...results.files,
      for (final found in _answered.values) ...found,
    ];
    final shownFiles = _limited('files', files, _rowLimit);
    final ask = widget.onSuggest;
    final downloads = [
      for (final started in results.downloads)
        ?_downloads?[RemoteDownloads.idOf(started.arguments, started.result) ??
            ''],
    ];
    final children = <Widget>[
      for (final item in downloads)
        AiPanel(
          children: [
            AiDownloadCard(
              key: ValueKey('ai-task-${item.id}'),
              item: item,
              actions: actions!,
              focus: item.id == widget.focusDownload,
            ),
          ],
        ),
      if (downloads.any((item) => item.state.active))
        _heading(l.aiDownloadKeepsGoing),
      if (actions != null) ..._library(actions, television),
      if (actions != null && files.isNotEmpty) ...[
        _heading(l.aiResultFiles),
        AiPanel(
          children: [
            for (final file in shownFiles)
              _FileRow(
                title: '${file['title']}',
                source: actions.sourceName('${file['source_id']}'),
                onPlay: () => _act(() => actions.playFile(file)),
              ),
          ],
        ),
        if (shownFiles.length < files.length) _more('files'),
      ],
      ..._web(
        'videos',
        results.videos,
        television,
        heading: television ? l.aiResultVideos : null,
      ),
      ..._web('pages', results.pages, television, heading: l.aiResultPages),
      if (actions != null)
        for (final source in results.failedSources)
          if (!_answered.containsKey(source.id))
            if (actions.sourceName(source.id) case final name?)
              AiResultNotice(
                icon: AppIcons.server,
                title: l.aiPartialFailure,
                message: l.aiSourceNoAnswer(name),
                // Without the words searched for there is nothing to repeat.
                action: source.query.trim().isEmpty
                    ? null
                    : ShadButton.outline(
                        key: ValueKey('ai-retry-source-${source.id}'),
                        enabled: _retrying == null,
                        leading: const Icon(AppIcons.refresh, size: 16),
                        onPressed: () => unawaited(_retry(source)),
                        child: Text(l.aiRetrySource),
                      ),
              ),
      ?_serviceNotice(television),
      if (results.webQuotaReached)
        AiResultNotice(icon: LucideIcons.globe, message: l.aiWebQuotaReached),
      if (results.foundNothing && ask != null) ...[
        _heading(l.aiTryAnother),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final prompt in [l.aiSuggestWeb, l.aiSuggestSciFi])
              ShadButton.outline(
                onPressed: () => ask(prompt),
                child: Text(prompt),
              ),
          ],
        ),
      ],
    ];
    if (children.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (index, child) in children.indexed) ...[
          if (index > 0) const SizedBox(height: 12),
          child,
        ],
      ],
    );
  }
}

/// Grey rows in the place of the cards while a search runs.
class AiResultPlaceholder extends StatelessWidget {
  const AiResultPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    final color = aiEmptyColor(context);
    Widget bar(double? width, double height) => Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
    );
    return ExcludeSemantics(
      child: AiPanel(
        children: [
          for (var i = 0; i < 3; i++)
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  bar(112, 63),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        bar(double.infinity, 14),
                        const SizedBox(height: 8),
                        bar(120, 12),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// A short explanation with at most one button.
class AiResultNotice extends StatelessWidget {
  const AiResultNotice({
    super.key,
    required this.icon,
    this.title,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String? title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    return AiPanel(
      children: [
        Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                icon,
                size: 20,
                color: AppSemanticColors.of(context).warning,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (title != null) ...[
                      Text(title!, style: theme.textTheme.small),
                      const SizedBox(height: 4),
                    ],
                    Text(message, style: theme.textTheme.muted),
                    if (action != null) ...[
                      const SizedBox(height: 12),
                      action!,
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LibraryResult extends StatefulWidget {
  const _LibraryResult({
    super.key,
    required this.id,
    required this.actions,
    required this.poster,
    required this.act,
    this.width,
  });

  final String id;
  final AiResultActions actions;
  final bool poster;
  final double? width;
  final Future<void> Function(Future<void> Function() action) act;

  @override
  State<_LibraryResult> createState() => _LibraryResultState();
}

class _LibraryResultState extends State<_LibraryResult> {
  MediaDetailController? _media;
  LibraryService get _library => widget.actions.library;

  @override
  void initState() {
    super.initState();
    final row = _library.db.select('SELECT * FROM media WHERE id=?', [
      widget.id,
    ]).firstOrNull;
    // An old conversation can name something no longer in the library.
    if (row != null) {
      _media = MediaDetailController(service: _library, media: row);
    }
  }

  @override
  void dispose() {
    _media?.dispose();
    super.dispose();
  }

  Future<void> _choose(DetailSummary summary) async {
    final choice = await showAiVersionSheet(
      context,
      title: _media!.title,
      versions: summary.versions,
      progressOf: (version) => _library.progressOf(version.id),
    );
    if (choice == null || !mounted) return;
    await widget.actions.play(
      choice.version,
      fromBeginning: choice.fromBeginning,
    );
  }

  /// Goes on with the version watched last; asks when none was started.
  Future<void> _play(DetailSummary summary) async {
    final versions = summary.versions;
    final latest = summary.resumes
        ? versions
              .where(
                (v) =>
                    _library.progressOf(v.id)?.updatedAt ==
                    summary.progress!.updatedAt,
              )
              .firstOrNull
        : null;
    final version = latest ?? (versions.length == 1 ? versions.single : null);
    if (version == null) return _choose(summary);
    await widget.actions.play(version, fromBeginning: false);
  }

  @override
  Widget build(BuildContext context) {
    final media = _media;
    if (media == null) return const SizedBox.shrink();
    return ListenableBuilder(
      listenable: media,
      builder: (context, _) {
        final l = AppLocalizations.of(context), theme = ShadTheme.of(context);
        final colors = theme.colorScheme;
        final summary = media.summary();
        final year = media.fields['year'], runtime = media.fields['runtime'];
        final left = summary.progressLabel(l);
        final facts = [
          if (year != null) '$year',
          if (left != null)
            left
          else if (!summary.series && runtime is int && runtime > 0)
            l.detailRuntime(runtime),
        ];
        final playable = summary.versions.isNotEmpty;
        void play() => unawaited(widget.act(() => _play(summary)));
        final artwork = MediaTileInfo.artwork(
          _library,
          widget.actions.artwork,
          widget.id,
        );
        if (widget.poster) {
          return SizedBox(
            width: widget.width,
            child: PosterTile(
              title: media.title,
              subtitle: facts.join(' · '),
              artwork: artwork,
              onTap: playable ? play : null,
            ),
          );
        }
        return AiPanel(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: AppMetrics.controlRadius,
                    child: Container(
                      width: 72,
                      height: 108,
                      color: aiEmptyColor(context),
                      child:
                          artwork ??
                          Icon(AppIcons.movie, color: colors.mutedForeground),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          media.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.large.copyWith(fontSize: 16),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          [...facts, l.aiInLibrary].join(' · '),
                          style: theme.textTheme.muted,
                        ),
                        if (summary.fraction case final value?) ...[
                          const SizedBox(height: 8),
                          ShadProgress(value: value, minHeight: 4),
                        ],
                        if (playable) ...[
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              ShadButton(
                                key: ValueKey('ai-play-${widget.id}'),
                                leading: const Icon(AppIcons.play, size: 16),
                                onPressed: play,
                                child: Text(summary.playLabel(l)),
                              ),
                              if (summary.versions.length > 1)
                                ShadButton.outline(
                                  key: ValueKey('ai-versions-${widget.id}'),
                                  onPressed: () => unawaited(
                                    widget.act(() => _choose(summary)),
                                  ),
                                  child: Text(l.detailVersions),
                                ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _FileRow extends StatelessWidget {
  const _FileRow({required this.title, this.source, required this.onPlay});
  final String title;
  final String? source;
  final VoidCallback onPlay;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context), theme = ShadTheme.of(context);
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.small,
                ),
                if (source != null) Text(source!, style: theme.textTheme.muted),
              ],
            ),
          ),
          const SizedBox(width: 12),
          ShadButton.outline(
            leading: const Icon(AppIcons.play, size: 16),
            onPressed: onPlay,
            child: Text(l.play),
          ),
        ],
      ),
    );
  }
}

/// The whole row opens the page; the last line says where that is.
class _WebRow extends StatelessWidget {
  const _WebRow({
    super.key,
    required this.page,
    required this.onOpen,
    this.artwork,
    this.note,
    this.download,
  });
  final AiWebResult page;
  final ArtworkService? artwork;
  final String? note;
  final VoidCallback onOpen;

  /// A button next to the link, not a part of it.
  final Widget? download;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context), theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    final link = MergeSemantics(
      child: Semantics(
        link: true,
        child: InkWell(
          onTap: onOpen,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: AppMetrics.controlRadius,
                  child: SizedBox(
                    width: page.video ? 112 : 36,
                    height: page.video ? 63 : 36,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        AiStill(page: page, artwork: artwork),
                        if (page.duration case final length?)
                          PositionedDirectional(
                            end: 4,
                            bottom: 4,
                            child: AiLength(length),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        page.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.small,
                      ),
                      if (note != null)
                        Text(
                          note!,
                          style: theme.textTheme.muted.copyWith(fontSize: 12),
                        ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              l.aiViewOn(page.platform),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.small.copyWith(
                                color: colors.primary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            LucideIcons.externalLink,
                            size: 14,
                            color: colors.primary,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    return download == null
        ? link
        : Row(
            children: [
              Expanded(child: link),
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: download,
              ),
            ],
          );
  }
}

/// Videos side by side for the remote's left and right keys. OK shows the
/// code that opens the page on a phone.
class _VideoShelf extends StatelessWidget {
  const _VideoShelf({
    required this.videos,
    required this.opened,
    required this.onOpen,
    this.artwork,
  });
  final List<AiWebResult> videos;
  final Set<Uri> opened;
  final ArtworkService? artwork;
  final ValueChanged<AiWebResult> onOpen;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    const width = ShelfMetrics.landscapeWidth;
    return SizedBox(
      // Room above and below for the raised, focused tile.
      height: width * 9 / 16 + ShelfMetrics.captionHeight(context) + 34,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.symmetric(vertical: 16),
        itemCount: videos.length,
        separatorBuilder: (_, _) => const SizedBox(width: ShelfMetrics.gap),
        itemBuilder: (context, index) {
          final video = videos[index];
          return SizedBox(
            width: width,
            child: LandscapeTile(
              key: ValueKey('ai-web-${video.uri}'),
              title: video.title,
              subtitle: opened.contains(video.uri)
                  ? l.aiJustOpened
                  : video.platform,
              artwork: AiStill(page: video, artwork: artwork),
              timeLabel: switch (video.duration) {
                final length? => MediaTileInfo.clock(length.inMilliseconds),
                null => null,
              },
              onTap: () => onOpen(video),
            ),
          );
        },
      ),
    );
  }
}
