import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../assistant/plugins/external/external_file_transfer.dart';
import '../../assistant/plugins/external/external_service_registry.dart';
import '../../assistant/plugins/external/external_video_capabilities.dart';
import '../../capabilities/artwork/artwork_service.dart';
import '../../capabilities/library/library_service.dart';
import '../../capabilities/sources/source_manager.dart';
import '../../l10n/generated/app_localizations.dart';
import '../assistant/widgets/external_download_tasks_view.dart';
import '../shared/adaptive/app_experience.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/adaptations/tv/tv_text_input.dart';
import '../shared/components/forms/text_context_menu.dart';
import '../shared/foundations/icons/app_icons.dart';
import 'library_browse_page.dart';
import 'media_opener.dart';
import 'media_tiles.dart';

/// Library categories until something is typed, then matching titles on the
/// same paged poster wall and detail/play flow as home.
class LibrarySearchPage extends StatefulWidget {
  const LibrarySearchPage({
    super.key,
    required this.service,
    required this.sources,
    required this.onPlay,
    this.contentType,
    this.showBackButton = true,
    this.externalServices,
    this.transfers,
    this.onExternalSearch,
    this.onOpenDownloads,
  });
  final String? contentType;
  final bool showBackButton;
  final LibraryService service;
  final SourceManager sources;
  final ValueChanged<SourceSelection> onPlay;
  final ExternalServiceRegistry? externalServices;
  final ExternalFileTransfers? transfers;
  final VoidCallback? onExternalSearch;
  final VoidCallback? onOpenDownloads;
  @override
  State<LibrarySearchPage> createState() => _LibrarySearchPageState();
}

class _LibrarySearchPageState extends State<LibrarySearchPage>
    with MediaOpener<LibrarySearchPage> {
  late final _artwork = ArtworkService(widget.sources);
  final _input = TextEditingController();
  Timer? _debounce;
  StreamSubscription<void>? _externalChanges;
  StreamSubscription<String>? _transferChanges;
  String _query = '';
  @override
  LibraryService get openerService => widget.service;
  @override
  SourceManager get openerSources => widget.sources;
  @override
  ArtworkService get openerArtwork => _artwork;
  @override
  ValueChanged<SourceSelection> get openerPlay => widget.onPlay;

  @override
  void initState() {
    super.initState();
    _externalChanges = widget.externalServices?.changes.stream.listen((_) {
      if (mounted) setState(() {});
    });
    _transferChanges = widget.transfers?.changes.listen((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    unawaited(_externalChanges?.cancel());
    unawaited(_transferChanges?.cancel());
    _input.dispose();
    _artwork.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _debounce?.cancel();
    _input.clear();
    if (mounted) setState(() => _query = '');
  }

  void _openDownloads() {
    if (widget.onOpenDownloads != null) {
      widget.onOpenDownloads!();
      return;
    }
    final transfers = widget.transfers;
    if (transfers == null) return;
    unawaited(
      Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          settings: const RouteSettings(name: 'ExternalDownloadTasksPage'),
          builder: (_) => ExternalDownloadTasksPage(
            transfers: transfers,
            sources: widget.sources,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final query = _query;
    final windowsSearch =
        widget.contentType == null &&
        // LG and Samsung televisions also run on Linux.
        !AppExperience.isTelevision(context) &&
        switch (Theme.of(context).platform) {
          TargetPlatform.windows ||
          TargetPlatform.macOS ||
          TargetPlatform.linux => true,
          _ => false,
        };
    final title = widget.contentType == null
        ? l.libraryBrowseSearch
        : widget.contentType == 'movie'
        ? l.movie
        : l.tvShows;
    final capabilities = ExternalVideoCapabilities(
      services: widget.externalServices,
      sources: widget.sources,
    );
    final showExternalSearch =
        widget.contentType == null && capabilities.hasVideoSearch;
    final showDownloadTasks =
        widget.contentType == null &&
        (capabilities.hasVideoDownload ||
            (widget.transfers?.tasks().isNotEmpty ?? false));
    return AppPage(
      pageContext: const PageContextData(pageType: 'library_search'),
      title: Text(title),
      showBackButton: widget.showBackButton,
      trailing: [
        if (showDownloadTasks)
          Tooltip(
            message: l.extDownloadTasksTitle,
            child: ShadIconButton.ghost(
              key: const ValueKey('video-download-tasks-entry'),
              icon: const Icon(AppIcons.download),
              onPressed: _openDownloads,
            ),
          ),
      ],
      body: Column(
        children: [
          if (widget.contentType == null)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TvTextInput(
                    child: ShadInput(
                      contextMenuBuilder: buildTextContextMenu,
                      key: const ValueKey('library-search-input'),
                      controller: _input,
                      onPressedOutside: (_) =>
                          FocusManager.instance.primaryFocus?.unfocus(),
                      placeholder: Text(l.searchLibrary),
                      leading: const Padding(
                        padding: EdgeInsets.all(4),
                        child: Icon(AppIcons.search, size: 18),
                      ),
                      trailing: ValueListenableBuilder<TextEditingValue>(
                        valueListenable: _input,
                        builder: (context, value, _) => value.text.isEmpty
                            ? const SizedBox.shrink()
                            : Tooltip(
                                message: l.librarySearchClear,
                                child: ShadIconButton.ghost(
                                  key: const ValueKey('library-search-clear'),
                                  width: 28,
                                  height: 28,
                                  padding: EdgeInsets.zero,
                                  icon: const Icon(AppIcons.close, size: 16),
                                  onPressed: _clearSearch,
                                ),
                              ),
                      ),
                      onChanged: (value) {
                        _debounce?.cancel();
                        _debounce = Timer(
                          const Duration(milliseconds: 200),
                          () {
                            if (mounted) setState(() => _query = value.trim());
                          },
                        );
                      },
                    ),
                  ),
                  if (showExternalSearch && query.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: ShadButton.outline(
                          key: const ValueKey('external-video-search-entry'),
                          size: ShadButtonSize.sm,
                          leading: const Icon(AppIcons.search, size: 15),
                          onPressed: widget.onExternalSearch,
                          child: Text(l.extVideoSearchEntry),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          Expanded(
            child: widget.contentType == null && query.isEmpty
                ? LibraryBrowseView(
                    service: widget.service,
                    artwork: _artwork,
                    onExternalSearch: showExternalSearch
                        ? widget.onExternalSearch
                        : null,
                    onOpen: (context, row) =>
                        unawaited(openDetail(row, from: context)),
                  )
                : LibraryGridPage(
                    key: ValueKey(query),
                    embedded: true,
                    desktopSearch: windowsSearch,
                    showSearchTotal: windowsSearch && query.isNotEmpty,
                    emptyLabel: l.aiNoResults,
                    emptyState: query.isEmpty
                        ? null
                        : Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  l.aiNoResults,
                                  textAlign: TextAlign.center,
                                  style: ShadTheme.of(context).textTheme.p,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  l.librarySearchNoResultsHint,
                                  textAlign: TextAlign.center,
                                  style: ShadTheme.of(context).textTheme.muted,
                                ),
                                const SizedBox(height: 16),
                                ShadButton.outline(
                                  key: const ValueKey(
                                    'library-search-empty-clear',
                                  ),
                                  onPressed: _clearSearch,
                                  child: Text(l.librarySearchClear),
                                ),
                              ],
                            ),
                          ),
                    title: title,
                    contentType: widget.contentType,
                    posterQuery: true,
                    service: widget.service,
                    fetch: (offset, limit) => widget.service.queryAsync(
                      search: query,
                      contentType: widget.contentType,
                      offset: offset,
                      limit: limit,
                    ),
                    tileBuilder: (context, row) => LibraryPosterTile(
                      service: widget.service,
                      artwork: _artwork,
                      media: row,
                      titleLines: windowsSearch ? 2 : 1,
                      onTap: () => openDetail(row),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
