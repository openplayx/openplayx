import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/artwork/artwork_service.dart';
import '../../capabilities/library/library_service.dart';
import '../../capabilities/sources/source_manager.dart';
import '../../l10n/generated/app_localizations.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/adaptations/tv/tv_text_input.dart';
import '../shared/foundations/icons/app_icons.dart';
import 'media_opener.dart';
import 'media_tiles.dart';

/// Search uses the same paged poster wall and detail/play flow as home.
class LibrarySearchPage extends StatefulWidget {
  const LibrarySearchPage({
    super.key,
    required this.service,
    required this.sources,
    required this.onPlay,
    this.contentType,
    this.showBackButton = true,
  });
  final String? contentType;
  final bool showBackButton;
  final LibraryService service;
  final SourceManager sources;
  final ValueChanged<SourceSelection> onPlay;
  @override
  State<LibrarySearchPage> createState() => _LibrarySearchPageState();
}

class _LibrarySearchPageState extends State<LibrarySearchPage>
    with MediaOpener<LibrarySearchPage> {
  late final _artwork = ArtworkService(widget.sources);
  final _input = TextEditingController();
  Timer? _debounce;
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
  void dispose() {
    _debounce?.cancel();
    _input.dispose();
    _artwork.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final query = _query;
    final title = widget.contentType == null
        ? l.searchLibrary
        : widget.contentType == 'movie'
        ? l.movie
        : l.tvShows;
    return AppPage(
      pageContext: const PageContextData(pageType: 'library_search'),
      title: Text(title),
      showBackButton: widget.showBackButton,
      body: Column(
        children: [
          if (widget.contentType == null)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: TvTextInput(
                child: ShadInput(
                  key: const ValueKey('library-search-input'),
                  controller: _input,
                  onPressedOutside: (_) =>
                      FocusManager.instance.primaryFocus?.unfocus(),
                  placeholder: Text(l.searchLibrary),
                  leading: const Padding(
                    padding: EdgeInsets.all(4),
                    child: Icon(AppIcons.search, size: 18),
                  ),
                  onChanged: (value) {
                    _debounce?.cancel();
                    _debounce = Timer(const Duration(milliseconds: 200), () {
                      if (mounted) setState(() => _query = value.trim());
                    });
                  },
                ),
              ),
            ),
          Expanded(
            child: LibraryGridPage(
              key: ValueKey(query),
              embedded: true,
              emptyLabel: l.aiNoResults,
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
                onTap: () => openDetail(row),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
