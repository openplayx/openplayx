import 'dart:async';

import 'package:flutter/material.dart';

import '../../../capabilities/subtitles/online_subtitle_ranking.dart';
import '../../../capabilities/subtitles/opensubtitles_service.dart';
import '../../../core/capabilities/source_capability.dart';
import '../../../data/analytics/analytics_service.dart';
import '../../../data/analytics/failure_reason.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../shared/adaptations/tv/tv_action.dart';
import '../../shared/adaptations/tv/tv_text_input.dart';
import '../../shared/adaptive/app_experience.dart';
import '../../shared/components/forms/text_context_menu.dart';
import '../../shared/foundations/icons/app_icons.dart';
import 'player_widgets.dart';

/// What to search for.
typedef OnlineSubtitleTarget = ({
  String query,
  int? tmdbId,
  int? parentTmdbId,
  int? seasonNumber,
  int? episodeNumber,
});

class OnlineSubtitlePanel extends StatefulWidget {
  const OnlineSubtitlePanel({
    super.key,
    required this.transport,
    required this.initialQuery,
    required this.onApplySubtitle,
    required this.close,
    this.onDownloadAndApply,
    this.fileName,
    this.tmdbId,
    this.parentTmdbId,
    this.seasonNumber,
    this.episodeNumber,
    this.complete,
    this.initialLanguage = '',
    this.ownsTransport = true,
    this.onTvChanged,
  });

  final OpenSubtitlesTransport transport;
  final String initialQuery;

  /// Name of the playing file, to prefer subtitles of the same release.
  final String? fileName;
  final int? tmdbId;
  final int? parentTmdbId;
  final int? seasonNumber;
  final int? episodeNumber;

  /// Asks the source of the media for a better target than the one above. The
  /// first search waits for it, but not for long.
  final Future<OnlineSubtitleTarget> Function()? complete;
  final String initialLanguage;
  final Future<bool> Function(Uri file, String displayName) onApplySubtitle;
  final Future<bool> Function(
    OpenSubtitlesTransport transport,
    OpenSubtitlesResult item,
  )?
  onDownloadAndApply;
  final VoidCallback close;
  final bool ownsTransport;

  /// On a television the content changed; `fresh` once a new search began.
  final void Function({bool fresh})? onTvChanged;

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

  static const _completeTimeout = Duration(seconds: 5);

  late OnlineSubtitleTarget _target = (
    query: widget.initialQuery,
    tmdbId: widget.tmdbId,
    parentTmdbId: widget.parentTmdbId,
    seasonNumber: widget.seasonNumber,
    episodeNumber: widget.episodeNumber,
  );

  /// Under way until [_target] is complete; every search waits for it.
  Future<void>? _completing;
  bool get _hasIds => _target.tmdbId != null || _target.parentTmdbId != null;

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
    if (widget.complete case final complete?) {
      _completing = _complete(complete);
    }
    if (_completing != null || _hasIds || _target.query.trim().isNotEmpty) {
      unawaited(_search(useIds: _completing != null || _hasIds));
    }
  }

  Future<void> _complete(
    Future<OnlineSubtitleTarget> Function() complete,
  ) async {
    try {
      final target = await complete().timeout(_completeTimeout);
      if (!mounted) return;
      // Not over what the viewer typed meanwhile.
      if (_queryController.text == _target.query) {
        _queryController.text = target.query;
      }
      _target = target;
    } catch (_) {
      // Search with what is known.
    } finally {
      _completing = null;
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
    final epoch = ++_searchEpoch;
    if (_completing case final completing?) {
      setState(() {
        _useMetadataIds = useIds;
        _loading = true;
        _error = null;
        _searched = true;
      });
      await completing;
      if (!mounted || epoch != _searchEpoch) return;
    }
    final query = _queryController.text.trim();
    final canUseIds = useIds && _hasIds;
    if (!canUseIds && query.isEmpty) {
      setState(() {
        _results = const [];
        _error = null;
        _loading = false;
        _searched = false;
      });
      return;
    }
    setState(() {
      _useMetadataIds = canUseIds;
      _loading = true;
      _error = null;
      _searched = true;
    });
    // The numbers belong to what plays, not to another title typed here.
    final playing = query == _target.query.trim();
    final season = canUseIds || playing ? _target.seasonNumber : null;
    final episode = canUseIds || playing ? _target.episodeNumber : null;
    final timer = Stopwatch()..start();
    void report({int? found, Object? error}) => unawaited(
      AnalyticsService.instance.capture('online_subtitle_search_completed', {
        // Another search or closing the panel replaced this one.
        ...taskOutcome(error, cancelled: !mounted || epoch != _searchEpoch),
        'duration_ms': timer.elapsedMilliseconds,
        'item_count': ?found,
      }),
    );
    try {
      var list = await widget.transport.search(
        query: canUseIds ? null : query,
        tmdbId: canUseIds ? _target.tmdbId : null,
        parentTmdbId: canUseIds ? _target.parentTmdbId : null,
        seasonNumber: season,
        episodeNumber: episode,
        languages: _language.isEmpty ? null : _language,
      );
      var byIds = canUseIds;
      // If TMDB ID search returned nothing, fall back to title query.
      if (canUseIds && list.isEmpty && query.isNotEmpty && mounted && epoch == _searchEpoch) {
        byIds = false;
        list = await widget.transport.search(
          query: query,
          seasonNumber: playing ? season : null,
          episodeNumber: playing ? episode : null,
          languages: _language.isEmpty ? null : _language,
        );
      }
      report(found: list.length);
      if (!mounted || epoch != _searchEpoch) return;
      setState(() {
        _results = rankOnlineSubtitles(
          list,
          query: byIds ? null : query,
          fileName: widget.fileName,
          queryIsPlaying: playing,
          season: _target.seasonNumber,
          episode: _target.episodeNumber,
          localeName: widget.initialLanguage,
        );
        _loading = false;
      });
    } on PluginException catch (e) {
      report(error: e);
      if (!mounted || epoch != _searchEpoch) return;
      setState(() {
        _error = e.message;
        _loading = false;
      });
    } catch (error) {
      report(error: error);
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
    final timer = Stopwatch()..start();
    void report(Map<String, Object> outcome) => unawaited(
      AnalyticsService.instance.capture('online_subtitle_download_completed', {
        ...outcome,
        'duration_ms': timer.elapsedMilliseconds,
      }),
    );
    try {
      final bool applied;
      if (widget.onDownloadAndApply case final custom?) {
        applied = await custom(widget.transport, item);
      } else {
        final download = await widget.transport.requestDownload(item.fileId);
        final localUri = await widget.transport.downloadToFile(download);
        if (!mounted) {
          report(taskOutcome(null, cancelled: true));
          return;
        }
        applied = await widget.onApplySubtitle(localUri, item.displayTitle);
      }
      // Downloaded, but the player refused the file, or the panel was closed.
      report(
        applied || !mounted
            ? taskOutcome(null, cancelled: !applied)
            : const {'status': 'failed', 'error_category': 'unsupported'},
      );
      if (!mounted) return;
      if (applied) {
        widget.close();
      } else {
        setState(() => _error = l.errOpenSubtitlesUnavailable);
      }
    } on PluginException catch (e) {
      report(taskOutcome(e, cancelled: !mounted));
      if (mounted) setState(() => _error = e.message);
    } catch (error) {
      report(taskOutcome(error, cancelled: !mounted));
      if (mounted) setState(() => _error = l.errOpenSubtitlesUnavailable);
    } finally {
      if (mounted) setState(() => _downloadingFileId = null);
    }
  }

  List<String> _tags(OpenSubtitlesResult item) => [
    if (item.language.isNotEmpty) item.language.toUpperCase(),
    if (item.downloadCount > 0) '↓ ${item.downloadCount}',
    if (item.hd) 'HD',
    if (item.hearingImpaired) 'HI',
    if (item.fromTrusted) 'Trusted',
    if (item.aiTranslated || item.machineTranslated) 'AI',
  ];

  void _selectLanguage(String code) {
    if (_language == code) return;
    setState(() => _language = code);
    unawaited(_search(useIds: _useMetadataIds));
  }

  void _tvSearch({bool useIds = false}) {
    widget.onTvChanged?.call(fresh: true);
    unawaited(_search(useIds: useIds));
  }

  /// The same search for the remote. The player's panel around it has the
  /// title and scrolls; every row is built, so that any can be focused.
  Widget _tvBuild() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onTvChanged?.call();
    });
    Widget note(String text) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Text(
        text,
        style: const TextStyle(color: PlayerStyle.muted, fontSize: 20),
      ),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: TvTextInput(
                child: TextField(
                  contextMenuBuilder: buildTextContextMenu,
                  key: const Key('online-subtitles-query'),
                  controller: _queryController,
                  style: const TextStyle(color: PlayerStyle.fg, fontSize: 20),
                  textInputAction: TextInputAction.search,
                  onSubmitted: (_) => _tvSearch(),
                  decoration: InputDecoration(
                    hintText: l.openSubtitlesSearchHint,
                    hintStyle: const TextStyle(
                      color: PlayerStyle.muted,
                      fontSize: 20,
                    ),
                    filled: true,
                    fillColor: PlayerStyle.hover,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: PlayerStyle.glassStroke,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: PlayerStyle.fg,
                        width: 3,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            TvAction(
              key: const Key('online-subtitles-search-btn'),
              label: l.openSubtitlesSearchHint,
              shape: const CircleBorder(),
              onPressed: _tvSearch,
              child: const Icon(AppIcons.search, size: 26),
            ),
          ],
        ),
        const SizedBox(height: 16),
        PlayerChoiceWrap<String>(
          options: [for (final (code, _) in _languageFilters) code],
          selected: _language,
          label: (code) => code.isEmpty
              ? l.openSubtitlesAllLanguages
              : _languageFilters.firstWhere((f) => f.$1 == code).$2,
          onSelected: _selectLanguage,
        ),
        const SizedBox(height: 8),
        if (_error case final error?) ...[
          note(error),
          TvAction(
            key: const Key('online-subtitles-retry'),
            onPressed: () => _tvSearch(useIds: _useMetadataIds),
            child: Text(l.retry, style: const TextStyle(fontSize: 20)),
          ),
        ],
        if (_loading)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (_results.isEmpty && _error == null)
          note(_searched ? l.openSubtitlesEmpty : l.openSubtitlesSearchHint)
        else
          for (final item in _results)
            // Stays focusable during a download, which takes no other.
            PlayerMenuRow(
              key: ValueKey('online-sub-item-${item.fileId}'),
              icon: Icons.download_rounded,
              label: item.displayTitle,
              subtitle: _tags(item).join(' · '),
              value: _downloadingFileId == item.fileId ? l.loading : null,
              onTap: () => unawaited(_downloadAndApply(item)),
            ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (AppExperience.isTelevision(context)) return _tvBuild();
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
                  contextMenuBuilder: buildTextContextMenu,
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
                onSelected: (_) => _selectLanguage(code),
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
                    final tags = _tags(item);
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
