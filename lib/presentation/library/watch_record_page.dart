import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../capabilities/library/library_service.dart';
import '../../capabilities/library/media_models.dart';
import '../../core/ai/page_context.dart';
import '../../l10n/generated/app_localizations.dart';
import '../settings/account_sync_page.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/feedback/app_feedback.dart';
import '../shared/components/settings/settings_section.dart';
import 'media_tiles.dart' show MediaTileInfo;
import 'watch_record_actions.dart';

/// What was watched of one title, and where to delete it: the position, in a
/// shared Space also the history to go back to; of a series its episodes.
class WatchRecordPage extends StatefulWidget {
  const WatchRecordPage({
    super.key,
    required this.service,
    required this.media,
    required this.title,
    this.series = false,
    this.canDelete = true,
    this.onPlay,
  });
  final LibraryService service;
  final String media, title;
  final bool series;

  /// An episode opened from its series: only the whole series is deleted.
  final bool canDelete;

  /// Plays a version from the position it was restored to.
  final Future<void> Function(MediaVersion version)? onPlay;

  @override
  State<WatchRecordPage> createState() => _WatchRecordPageState();
}

class _WatchRecordPageState extends State<WatchRecordPage> {
  StreamSubscription<void>? _changes;
  bool _resolving = false, _busy = false;

  /// The shared resources of the title with the version that plays them.
  List<(Map<String, dynamic>, MediaVersion)> _shared = const [];
  List<(MediaItem, WatchProgress?)> _episodes = const [];
  WatchProgress? _latest;
  bool _any = false;
  late WatchRecordReach _reach;
  LibraryService get service => widget.service;

  void _read() {
    final records = service.records, media = widget.media;
    _any = records.has(media);
    _reach = records.reach(media);
    if (widget.series) {
      _episodes = records.episodes(media);
    } else {
      _latest = records.latest(media);
    }
  }

  @override
  void initState() {
    super.initState();
    _read();
    _changes = service.changes.listen((_) {
      if (mounted && !service.isClosing) setState(_read);
    });
    if (!widget.series && service.space.enabled) unawaited(_resolve());
  }

  @override
  void dispose() {
    unawaited(_changes?.cancel());
    super.dispose();
  }

  Future<void> _resolve() async {
    setState(() => _resolving = true);
    final found = <Object?, (Map<String, dynamic>, MediaVersion)>{};
    for (final version in service.records.versions(widget.media)) {
      try {
        final binding = await service.space.resourceForHistory(version.id);
        if (!mounted) return;
        if (binding != null) {
          found.putIfAbsent(binding['resource_uid'], () => (binding, version));
        }
      } catch (_) {
        // Not reachable now: the page shows what this device knows.
      }
    }
    if (!mounted) return;
    setState(() {
      _resolving = false;
      _shared = found.values.toList();
    });
  }

  Future<void> _delete(int episodes) async {
    setState(() => _busy = true);
    final deleted = await deleteWatchRecord(
      context,
      service: service,
      media: widget.media,
      title: widget.title,
      series: widget.series,
      episodes: episodes,
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (deleted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final latest = _latest, any = _any;
    return AppPage(
      pageContext: const PageContextData(pageType: 'watch_record'),
      title: Text(l.syncHistory),
      body: SettingsListView(
        children: [
          SettingsSection(
            title: widget.title,
            children: [
              if (latest != null && latest.inProgress) ...[
                SettingsRow(
                  key: const ValueKey('watch-record-position'),
                  title: l.recordPosition(
                    MediaTileInfo.clock(latest.position.inMilliseconds),
                  ),
                  control: Text(_left(l, latest)),
                ),
              ] else if (latest?.completed ?? false)
                SettingsRow(title: l.watched),
              if (latest != null && latest.updatedAt > 0)
                SettingsRow(
                  title: l.recordLastWatched,
                  control: Text(_when(context, latest.updatedAt)),
                ),
              for (final (episode, progress) in _episodes)
                SettingsRow(
                  key: ValueKey('watch-record-${episode.id}'),
                  title: (episode.episode ?? 0) > 0
                      ? l.seasonEpisodeShort(
                          episode.season ?? 1,
                          episode.episode!,
                        )
                      : episode.title,
                  description: (episode.episode ?? 0) > 0
                      ? episode.title
                      : null,
                  control: Text(
                    progress == null
                        ? ''
                        : progress.completed
                        ? l.watched
                        : _left(l, progress),
                  ),
                  chevron: true,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      settings: const RouteSettings(name: 'WatchRecordPage'),
                      builder: (_) => WatchRecordPage(
                        service: service,
                        media: episode.id,
                        title: episode.title,
                        canDelete: false,
                        onPlay: widget.onPlay,
                      ),
                    ),
                  ),
                ),
              if (!any) SettingsRow(title: l.syncHistoryEmpty),
            ],
          ),
          if (any && widget.canDelete)
            SettingsSection(
              footer: [
                if (!widget.series) l.recordStartsOver,
                watchRecordReachText(l, _reach),
              ].join('\n'),
              children: [
                SettingsRow(
                  key: const ValueKey('watch-record-delete'),
                  title: widget.series ? l.recordDeleteSeries : l.recordDelete,
                  destructive: true,
                  onTap: _busy ? null : () => _delete(_episodes.length),
                ),
              ],
            ),
          if (_resolving) const LinearProgressIndicator(),
          if (!widget.series &&
              service.space.enabled &&
              !_resolving &&
              _shared.isEmpty)
            AppAlert(title: l.syncHistoryNotSynced),
          for (final (binding, version) in _shared)
            SyncHistoryList(
              key: ValueKey(binding['resource_uid']),
              space: service.space,
              resource: binding,
              title: _shared.length > 1 ? version.name : l.recordHistory,
              onResume: widget.onPlay == null
                  ? null
                  : (_) => widget.onPlay!(version),
            ),
        ],
      ),
    );
  }

  static String _left(AppLocalizations l, WatchProgress progress) =>
      l.detailMinutesLeft(
        ((progress.duration - progress.position).inSeconds.clamp(0, 1 << 31) /
                60)
            .ceil(),
      );

  static String _when(BuildContext context, int at) {
    final time = DateTime.fromMillisecondsSinceEpoch(at);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final date = time.year == DateTime.now().year
        ? DateFormat.MMMd(locale)
        : DateFormat.yMMMd(locale);
    return '${date.format(time)} ${DateFormat.Hm(locale).format(time)}';
  }
}
