import 'dart:async';

import 'package:flutter/material.dart';

import '../../../capabilities/subtitles/opensubtitles_service.dart';
import '../../../core/capabilities/source_capability.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../shared/foundations/icons/app_icons.dart';
import 'player_widgets.dart';

class OnlineSubtitlePanel extends StatefulWidget {
  const OnlineSubtitlePanel({
    super.key,
    required this.transport,
    required this.initialQuery,
    required this.onApplySubtitle,
    required this.close,
    this.onDownloadAndApply,
    this.tmdbId,
    this.parentTmdbId,
    this.seasonNumber,
    this.episodeNumber,
    this.initialLanguage = '',
    this.ownsTransport = true,
  });

  final OpenSubtitlesTransport transport;
  final String initialQuery;
  final int? tmdbId;
  final int? parentTmdbId;
  final int? seasonNumber;
  final int? episodeNumber;
  final String initialLanguage;
  final Future<bool> Function(Uri file, String displayName) onApplySubtitle;
  final Future<bool> Function(
    OpenSubtitlesTransport transport,
    OpenSubtitlesResult item,
  )?
  onDownloadAndApply;
  final VoidCallback close;
  final bool ownsTransport;

  @override
  State<OnlineSubtitlePanel> createState() => _OnlineSubtitlePanelState();
}

class _OnlineSubtitlePanelState extends State<OnlineSubtitlePanel> {
  static const _languageFilters = <(String, String)>[
    ('', 'All'),
    ('zh-cn,zh-tw', '中文'),
    ('en', 'English'),
    ('ja', '日本語'),
    ('ko', '한국어'),
    ('es', 'Español'),
    ('fr', 'Français'),
  ];

  late final TextEditingController _queryController = TextEditingController(
    text: widget.initialQuery,
  );
  late String _language = _normalizeInitialLanguage(widget.initialLanguage);
  List<OpenSubtitlesResult> _results = const [];
  bool _loading = false;
  int? _downloadingFileId;
  String? _error;
  bool _searched = false;
  bool _useMetadataIds = true;
  int _searchEpoch = 0;

  AppLocalizations get l => AppLocalizations.of(context);

  static String _normalizeInitialLanguage(String raw) {
    final lower = raw.trim().toLowerCase();
    if (lower.startsWith('zh')) return 'zh-cn,zh-tw';
    for (final (code, _) in _languageFilters) {
      if (code.isNotEmpty && lower.startsWith(code)) return code;
    }
    return '';
  }

  @override
  void initState() {
    super.initState();
    final hasIds = widget.tmdbId != null || widget.parentTmdbId != null;
    if (hasIds || widget.initialQuery.trim().isNotEmpty) {
      unawaited(_search(useIds: hasIds));
    }
  }

  @override
  void dispose() {
    _queryController.dispose();
    if (widget.ownsTransport) {
      widget.transport.close();
    }
    super.dispose();
  }

  Future<void> _search({required bool useIds}) async {
    final query = _queryController.text.trim();
    final canUseIds =
        useIds && (widget.tmdbId != null || widget.parentTmdbId != null);
    if (!canUseIds && query.isEmpty) {
      setState(() {
        _results = const [];
        _error = null;
        _searched = false;
      });
      return;
    }
    final epoch = ++_searchEpoch;
    setState(() {
      _useMetadataIds = canUseIds;
      _loading = true;
      _error = null;
      _searched = true;
    });
    try {
      var list = await widget.transport.search(
        query: canUseIds ? null : query,
        tmdbId: canUseIds ? widget.tmdbId : null,
        parentTmdbId: canUseIds ? widget.parentTmdbId : null,
        seasonNumber: canUseIds ? widget.seasonNumber : null,
        episodeNumber: canUseIds ? widget.episodeNumber : null,
        languages: _language.isEmpty ? null : _language,
      );
      // If TMDB ID search returned nothing, fall back to title query.
      if (canUseIds && list.isEmpty && query.isNotEmpty && mounted && epoch == _searchEpoch) {
        list = await widget.transport.search(
          query: query,
          languages: _language.isEmpty ? null : _language,
        );
      }
      if (!mounted || epoch != _searchEpoch) return;
      setState(() {
        _results = list;
        _loading = false;
      });
    } on PluginException catch (e) {
      if (!mounted || epoch != _searchEpoch) return;
      setState(() {
        _error = e.message;
        _loading = false;
      });
    } catch (_) {
      if (!mounted || epoch != _searchEpoch) return;
      setState(() {
        _error = l.errOpenSubtitlesUnavailable;
        _loading = false;
      });
    }
  }

  Future<void> _downloadAndApply(OpenSubtitlesResult item) async {
    if (_downloadingFileId != null) return;
    setState(() {
      _downloadingFileId = item.fileId;
      _error = null;
    });
    try {
      final bool applied;
      if (widget.onDownloadAndApply case final custom?) {
        applied = await custom(widget.transport, item);
      } else {
        final download = await widget.transport.requestDownload(item.fileId);
        final localUri = await widget.transport.downloadToFile(download);
        if (!mounted) return;
        applied = await widget.onApplySubtitle(localUri, item.displayTitle);
      }
      if (!mounted) return;
      if (applied) {
        widget.close();
      } else {
        setState(() => _error = l.errOpenSubtitlesUnavailable);
      }
    } on PluginException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (_) {
      if (mounted) setState(() => _error = l.errOpenSubtitlesUnavailable);
    } finally {
      if (mounted) setState(() => _downloadingFileId = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final accent = PlayerStyle.accent(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
          child: Row(
            children: [
              const Icon(AppIcons.captions, size: 18, color: PlayerStyle.fg),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l.onlineSubtitles,
                  style: const TextStyle(
                    color: PlayerStyle.fg,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              IconButton(
                key: const Key('online-subtitles-close'),
                icon: const Icon(AppIcons.close, size: 18),
                color: PlayerStyle.muted,
                onPressed: widget.close,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  key: const Key('online-subtitles-query'),
                  controller: _queryController,
                  style: const TextStyle(color: PlayerStyle.fg, fontSize: 13),
                  textInputAction: TextInputAction.search,
                  onSubmitted: (_) => unawaited(_search(useIds: false)),
                  decoration: InputDecoration(
                    hintText: l.openSubtitlesSearchHint,
                    hintStyle: const TextStyle(
                      color: PlayerStyle.muted,
                      fontSize: 13,
                    ),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    filled: true,
                    fillColor: PlayerStyle.hover,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(
                        color: PlayerStyle.glassStroke,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(
                        color: PlayerStyle.glassStroke,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: accent),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                key: const Key('online-subtitles-search-btn'),
                onPressed: _loading
                    ? null
                    : () => unawaited(_search(useIds: false)),
                icon: const Icon(AppIcons.search, size: 18),
                color: PlayerStyle.fg,
              ),
            ],
          ),
        ),
        SizedBox(
          height: 36,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: _languageFilters.length,
            separatorBuilder: (_, _) => const SizedBox(width: 6),
            itemBuilder: (_, index) {
              final (code, label) = _languageFilters[index];
              final selected = _language == code;
              return ChoiceChip(
                key: ValueKey('online-sub-lang-${code.isEmpty ? 'all' : code}'),
                label: Text(
                  code.isEmpty ? l.openSubtitlesAllLanguages : label,
                  style: TextStyle(
                    fontSize: 12,
                    color: selected ? Colors.black : PlayerStyle.fg,
                  ),
                ),
                selected: selected,
                selectedColor: accent,
                backgroundColor: PlayerStyle.hover,
                side: const BorderSide(color: PlayerStyle.glassStroke),
                showCheckmark: false,
                visualDensity: VisualDensity.compact,
                onSelected: (_) {
                  if (_language == code) return;
                  setState(() => _language = code);
                  unawaited(_search(useIds: _useMetadataIds));
                },
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.red.withValues(alpha: 0.4)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _error!,
                      style: const TextStyle(
                        color: PlayerStyle.fg,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: _loading
                        ? null
                        : () => unawaited(_search(useIds: _useMetadataIds)),
                    child: Text(
                      l.retry,
                      style: TextStyle(color: accent, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),
        Expanded(
          child: _loading
              ? const Center(child: CircularProgressIndicator(strokeWidth: 2))
              : _results.isEmpty && _error != null
              ? const SizedBox.shrink()
              : _results.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      _searched
                          ? l.openSubtitlesEmpty
                          : l.openSubtitlesSearchHint,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: PlayerStyle.muted,
                        fontSize: 13,
                      ),
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
                  itemCount: _results.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 6),
                  itemBuilder: (_, index) {
                    final item = _results[index];
                    final busy = _downloadingFileId == item.fileId;
                    final tags = <String>[
                      if (item.language.isNotEmpty) item.language.toUpperCase(),
                      if (item.downloadCount > 0) '↓ ${item.downloadCount}',
                      if (item.hd) 'HD',
                      if (item.hearingImpaired) 'HI',
                      if (item.fromTrusted) 'Trusted',
                      if (item.aiTranslated || item.machineTranslated) 'AI',
                    ];
                    return Material(
                      color: PlayerStyle.hover,
                      borderRadius: BorderRadius.circular(8),
                      child: InkWell(
                        key: ValueKey('online-sub-item-${item.fileId}'),
                        borderRadius: BorderRadius.circular(8),
                        onTap: _downloadingFileId != null
                            ? null
                            : () => unawaited(_downloadAndApply(item)),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.displayTitle,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: PlayerStyle.fg,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    if (tags.isNotEmpty) ...[
                                      const SizedBox(height: 4),
                                      Text(
                                        tags.join(' · '),
                                        style: const TextStyle(
                                          color: PlayerStyle.muted,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              if (busy)
                                const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              else
                                Icon(
                                  Icons.download_rounded,
                                  size: 18,
                                  color: accent,
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
