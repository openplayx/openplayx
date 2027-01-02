import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/models/media_score.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../capabilities/artwork/artwork_service.dart';
import '../../capabilities/library/library_service.dart';
import '../shared/adaptive/app_experience.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/media/media_shelf.dart';
import 'metadata_artwork.dart';
import 'watch_record_actions.dart';

/// Derives tile captions and badges from projected metadata.
abstract final class MediaTileInfo {
  static String? rating(Map<String, dynamic> fields) =>
      MediaScore.of(fields['ratings'])?.toStringAsFixed(1);

  static bool _series(LibraryService service, String id, Object? kind) {
    if (kind == 'series' || kind == 'season') return true;
    if (kind == 'movie' || kind == 'episode') return false;
    return service.children(id, limit: 1).isNotEmpty;
  }

  /// "共 N 季" for series, otherwise the release date (or year).
  static String? subtitle(
    BuildContext context,
    LibraryService service,
    String id,
    Map<String, dynamic> fields, {
    bool fullDate = false,
    int? childCount,
    int? seasonCount,
  }) {
    final l = AppLocalizations.of(context);
    final kind = fields['kind'];
    if (kind == 'episode') {
      final season = fields['season'], episode = fields['episode'];
      if (season is int && episode is int) {
        return l.seasonEpisodeShort(season, episode);
      }
    }
    if (childCount != null) {
      if (kind == 'series' ||
          kind == 'season' ||
          (kind != 'movie' && kind != 'episode' && childCount > 0)) {
        if ((seasonCount ?? 0) > 0) return l.seasonCount(seasonCount!);
        if (childCount > 0) return l.seasonCount(1);
      }
    } else if (_series(service, id, kind)) {
      final children = service.children(id, limit: 200);
      final seasons = children.where((c) => c['kind'] == 'season').length;
      if (seasons > 0) return l.seasonCount(seasons);
      if (children.isNotEmpty) return l.seasonCount(1);
    }
    final date = fields['airDate'];
    if (fullDate && date is String && date.length >= 10) {
      return date.substring(0, 10);
    }
    final year = fields['year'];
    if (year != null) return '$year';
    if (date is String && date.length >= 4) return date.substring(0, 4);
    return null;
  }

  static Widget? artwork(
    LibraryService service,
    ArtworkService artwork,
    String id, {
    bool landscape = false,
    dynamic snapshot,
  }) {
    final metadata = service.metadata;
    final hasSnapshot = snapshot != null && snapshot['metadata_fields'] != null;
    if (hasSnapshot) {
      final descriptor =
          metadata.selectedArtwork(
            id,
            snapshot: snapshot['poster_artwork'] as String?,
            fromSnapshot: true,
          ) ??
          metadata.selectedArtwork(
            id,
            type: 'thumbnail',
            snapshot: snapshot['thumbnail_artwork'] as String?,
            fromSnapshot: true,
          ) ??
          metadata.selectedArtwork(
            id,
            type: 'backdrop',
            snapshot: snapshot['backdrop_artwork'] as String?,
            fromSnapshot: true,
          );
      return descriptor == null
          ? null
          : MetadataArtwork(service: artwork, artwork: descriptor);
    }
    final descriptor = landscape
        ? metadata.selectedArtwork(id, type: 'thumbnail') ??
              metadata.selectedArtwork(id, type: 'backdrop') ??
              metadata.selectedArtwork(id)
        : metadata.displayArtwork(id);
    return descriptor == null
        ? null
        : MetadataArtwork(service: artwork, artwork: descriptor);
  }

  static String clock(int ms) {
    final total = ms ~/ 1000;
    final h = total ~/ 3600, m = total % 3600 ~/ 60, s = total % 60;
    String two(int v) => v.toString().padLeft(2, '0');
    return h > 0 ? '$h:${two(m)}:${two(s)}' : '${two(m)}:${two(s)}';
  }
}

/// Poster tile bound to a library row.
class LibraryPosterTile extends StatelessWidget {
  const LibraryPosterTile({
    super.key,
    required this.service,
    required this.artwork,
    required this.media,
    this.onTap,
    this.fullDate = false,
    this.autofocus = false,
    this.titleLines = 1,
  });
  final LibraryService service;
  final ArtworkService artwork;
  final dynamic media;
  final VoidCallback? onTap;
  final bool fullDate;
  final bool autofocus;
  final int titleLines;

  @override
  Widget build(BuildContext context) {
    final id = media['id'] as String;
    final raw = media['metadata_fields'];
    final fields = raw is String
        ? service.metadata.applySharedFields(
            id,
            jsonDecode(raw) as Map<String, dynamic>,
          )
        : service.metadata.fields(id);
    return PosterTile(
      autofocus: autofocus,
      titleLines: titleLines,
      title: (fields['title'] ?? media['title']).toString(),
      subtitle: MediaTileInfo.subtitle(
        context,
        service,
        id,
        fields,
        fullDate: fullDate,
      ),
      rating: MediaTileInfo.rating(fields),
      artwork: MediaTileInfo.artwork(service, artwork, id, snapshot: media),
      onTap: onTap,
    );
  }
}

/// Continue-watching tile bound to a progress row.
class LibraryResumeTile extends StatelessWidget {
  const LibraryResumeTile({
    super.key,
    required this.service,
    required this.artwork,
    required this.row,
    this.onTap,
    this.onDetails,
    this.autofocus = false,
  });
  final LibraryService service;
  final ArtworkService artwork;
  final dynamic row;
  final VoidCallback? onTap;

  /// Opens the title's page; offered together with deleting the record.
  final VoidCallback? onDetails;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final id = row['id'] as String;
    final fields = service.metadata.fields(id);
    final position = row['position'] as int;
    final duration = row['duration'] as int;
    final title = (fields['title'] ?? row['title']).toString();
    final subtitle = MediaTileInfo.subtitle(context, service, id, fields);
    final left = duration > 0
        ? AppLocalizations.of(context).detailMinutesLeft(
            ((duration - position).clamp(0, duration) / 60000).ceil(),
          )
        : null;
    Widget? cover() =>
        MediaTileInfo.artwork(service, artwork, id, landscape: true);
    return LandscapeTile(
      autofocus: autofocus,
      title: title,
      subtitle: subtitle,
      artwork: cover(),
      timeLabel: left,
      moreKey: ValueKey('resume-more-$id'),
      onMore: onTap == null
          ? null
          : (anchor) => showResumeMenu(
              // The card itself is gone once its record is.
              Navigator.of(context).context,
              service: service,
              media: id,
              title: title,
              detail: [?subtitle, ?left].join(' · '),
              artwork: cover(),
              anchor: anchor,
              onResume: onTap!,
              onDetails: onDetails,
            ),
      progress: duration > 0 ? position / duration : null,
      onTap: onTap,
    );
  }
}

/// Fills the width with equal columns no narrower than [minWidth], and at
/// least [minColumns] of them.
class AdaptiveTileGrid extends StatelessWidget {
  const AdaptiveTileGrid({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.minWidth = ShelfMetrics.gridMinWidth,
    this.minColumns = 2,
    this.aspectRatio = 2 / 3,
    this.extraCaptionHeight = 0,
  });
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final double minWidth;
  final int minColumns;

  /// Artwork width / height.
  final double aspectRatio;
  final double extraCaptionHeight;

  @override
  Widget build(BuildContext context) => SliverLayoutBuilder(
    builder: (context, constraints) {
      const gap = ShelfMetrics.gridGap;
      final width = constraints.crossAxisExtent;
      final columns = math.max(
        minColumns,
        ((width + gap) / (minWidth + gap)).floor(),
      );
      final tile = (width - gap * (columns - 1)) / columns;
      return SliverGrid.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: columns,
          crossAxisSpacing: gap,
          mainAxisSpacing: 18,
          mainAxisExtent:
              tile / aspectRatio +
              ShelfMetrics.captionHeight(context) +
              extraCaptionHeight +
              4,
        ),
        itemCount: itemCount,
        itemBuilder: itemBuilder,
      );
    },
  );
}

/// "All" page behind a home shelf: an endless poster (or still) wall.
class LibraryGridPage extends StatefulWidget {
  const LibraryGridPage({
    super.key,
    required this.title,
    required this.service,
    required this.fetch,
    required this.tileBuilder,
    this.embedded = false,
    this.emptyLabel,
    this.emptyState,
    this.landscape = false,
    this.posterQuery = false,
    this.refreshOnProgress = false,
    this.contentType,
    this.desktopSearch = false,
    this.showSearchTotal = false,
  });
  final String title;
  final LibraryService service;
  final FutureOr<List<dynamic>> Function(int offset, int limit) fetch;
  final Widget Function(BuildContext context, dynamic row) tileBuilder;
  final bool landscape, posterQuery;

  /// Loads again when something was watched, for lists that depend on it.
  final bool refreshOnProgress;
  final bool embedded;
  final bool desktopSearch, showSearchTotal;
  final String? emptyLabel;
  final Widget? emptyState;
  final String? contentType;

  @override
  State<LibraryGridPage> createState() => _LibraryGridPageState();
}

class _LibraryGridPageState extends State<LibraryGridPage> {
  static const _page = 60;
  static const _tvFocusRoom = 20.0;
  final _rows = <dynamic>[];
  bool _more = true;
  bool _loading = false;
  bool _failed = false, _retryRefresh = false;

  final _gridKey = GlobalKey();
  bool _fillScheduled = false;

  int _generation = 0;
  late LibraryListingRevision _revision;
  int _progressRevision = 0;
  StreamSubscription<void>? _changes;

  /// Loads on while there is nothing left to scroll. A page that fits a large
  /// window cannot scroll, so waiting for a scroll notification would never
  /// show the rest. Only zero is reliable here: rows added beyond the cache
  /// extent do not update the scroll range until the next layout.
  void _scheduleFill() {
    if (_fillScheduled) return;
    _fillScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fillScheduled = false;
      final grid = _gridKey.currentContext;
      if (!mounted || grid == null) return;
      if (!_more || _loading || _failed || _rows.isEmpty) return;
      final position = Scrollable.maybeOf(grid)?.position;
      if (position == null ||
          !position.hasContentDimensions ||
          position.viewportDimension <= 0) {
        return;
      }
      if (position.extentAfter <= 0) unawaited(_loadNext());
    });
  }

  Future<void> _loadNext() async {
    if (_loading || !_more) return;
    final generation = _generation;
    _loading = true;
    _failed = false;
    try {
      final page = await widget.fetch(_rows.length, _page);
      if (!mounted || generation != _generation) return;
      setState(() {
        _rows.addAll(page);
        _more = page.length == _page;
      });
    } catch (_) {
      if (mounted && generation == _generation) {
        setState(() {
          _failed = true;
          _retryRefresh = false;
        });
      }
    } finally {
      if (generation == _generation) _loading = false;
    }
  }

  Future<void> _refresh() async {
    final generation = ++_generation;
    final target = math.max(_page, _rows.length);
    _loading = true;
    _failed = false;
    try {
      final replacement = <dynamic>[];
      var more = true;
      while (more && replacement.length < target) {
        final page = await widget.fetch(replacement.length, _page);
        if (!mounted || generation != _generation) return;
        replacement.addAll(page);
        more = page.length == _page;
      }
      setState(() {
        _rows
          ..clear()
          ..addAll(replacement);
        _more = more;
      });
    } catch (_) {
      if (mounted && generation == _generation) {
        setState(() {
          _failed = true;
          _retryRefresh = true;
        });
      }
    } finally {
      if (generation == _generation) _loading = false;
    }
  }

  Future<void> _repairGroups(Set<String> ids) async {
    final generation = ++_generation;
    _loading = true;
    var target = math.max(_page, _rows.length);
    ids = widget.service.affectedListingIds(ids);
    if (ids.length > 200) {
      _loading = false;
      await _refresh();
      return;
    }
    final groups = widget.service.listingGroupKeys(ids);
    for (final row in _rows) {
      if (ids.contains(row['id'])) groups.add(row['version_group'] as String);
    }
    try {
      final replacements = await widget.service.queryAsync(
        contentType: widget.contentType,
        onlyGroups: groups,
        includeTotal: false,
        limit: 200,
      );
      if (!mounted || generation != _generation) return;
      final boundary = _rows.isEmpty ? null : _rows.last;
      bool inside(dynamic row) =>
          !_more ||
          boundary == null ||
          (row['added_at'] as int) > (boundary['added_at'] as int) ||
          (row['added_at'] == boundary['added_at'] &&
              (row['id'] as String).compareTo(boundary['id'] as String) <= 0);
      final merged = [
        for (final row in _rows)
          if (!groups.contains(row['version_group'])) row,
        ...replacements.where(inside),
      ];
      merged.sort((dynamic a, dynamic b) {
        final order = (b['added_at'] as int).compareTo(a['added_at'] as int);
        return order != 0
            ? order
            : (a['id'] as String).compareTo(b['id'] as String);
      });
      if (!_more && merged.length > target) target = merged.length;
      if (merged.length > target) merged.removeRange(target, merged.length);
      var more = _more;
      while (merged.length < target && more) {
        final page = await widget.service.queryAsync(
          contentType: widget.contentType,
          offset: merged.length,
          limit: math.min(200, target - merged.length),
        );
        if (!mounted || generation != _generation) return;
        merged.addAll(page);
        more = page.isNotEmpty;
      }
      setState(() {
        _rows
          ..clear()
          ..addAll(merged);
        _more = more;
      });
    } catch (_) {
      if (mounted && generation == _generation) {
        _loading = false;
        await _refresh();
      }
    } finally {
      if (generation == _generation) _loading = false;
    }
  }

  @override
  void initState() {
    super.initState();
    _revision = widget.service.listingRevision;
    _progressRevision = widget.service.progressRevision;
    unawaited(_loadNext());
    _changes = widget.service.changes.listen((_) {
      if (!mounted || widget.service.isClosing) return;
      final revision = widget.service.listingRevision;
      final progressRevision = widget.service.progressRevision;
      final progressChanged =
          (widget.landscape || widget.refreshOnProgress) &&
          progressRevision != _progressRevision;
      _progressRevision = progressRevision;
      if (progressChanged) {
        _revision = revision;
        unawaited(_refresh());
        return;
      }
      if (revision == _revision) return;
      final previous = _revision;
      _revision = revision;
      final changes = widget.service.listingChangesSince(previous.content);
      final sameContext = previous.visibility == revision.visibility;
      if (sameContext && !changes.structural && !_loading) {
        final loaded = _rows.map((r) => r['id'] as String).toSet();
        final snapshots = {
          for (final row in widget.service.posterSnapshots(
            changes.ids.intersection(loaded),
          ))
            row['id']: row,
        };
        if (snapshots.isNotEmpty) {
          setState(() {
            for (var i = 0; i < _rows.length; i++) {
              final snapshot = snapshots[_rows[i]['id']];
              if (snapshot != null) {
                _rows[i] = {
                  ...Map<String, Object?>.from(_rows[i] as Map),
                  ...snapshot,
                };
              }
            }
          });
        }
      } else if (sameContext &&
          changes.ids.length <= 200 &&
          widget.posterQuery &&
          !_loading) {
        unawaited(_repairGroups(changes.ids));
      } else {
        if (!sameContext) setState(_rows.clear);
        unawaited(_refresh());
      }
    });
  }

  @override
  void dispose() {
    unawaited(_changes?.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rows = _rows;
    final television = AppExperience.isTelevision(context);
    // After every page, and (through the metrics listener) after a resize.
    _scheduleFill();
    final scrollView = NotificationListener<ScrollNotification>(
      onNotification: (n) {
        if (_more && !_loading && !_failed && n.metrics.extentAfter < 600) {
          final offset = rows.length;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && offset == _rows.length) {
              unawaited(_loadNext());
            }
          });
        }
        return false;
      },
      child: CustomScrollView(
        clipBehavior: television ? Clip.none : Clip.hardEdge,
        slivers: [
          if (rows.isEmpty &&
              !_loading &&
              !_failed &&
              (widget.emptyState != null || widget.emptyLabel != null))
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: widget.emptyState ?? Text(widget.emptyLabel!),
              ),
            ),
          if (_failed)
            SliverToBoxAdapter(
              child: Center(
                child: TextButton(
                  onPressed: _loading
                      ? null
                      : () =>
                            unawaited(_retryRefresh ? _refresh() : _loadNext()),
                  child: Text(AppLocalizations.of(context).retry),
                ),
              ),
            ),
          if (widget.showSearchTotal &&
              rows.isNotEmpty &&
              rows.first['total'] is int)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                child: Text('${widget.title} · ${rows.first['total']}'),
              ),
            ),
          SliverPadding(
            key: _gridKey,
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
            sliver: AdaptiveTileGrid(
              minWidth: television
                  ? (widget.landscape
                        ? ShelfMetrics.tvLandscapeGridMinWidth
                        : ShelfMetrics.tvGridMinWidth)
                  : widget.desktopSearch || widget.landscape
                  ? ShelfMetrics.landscapeGridMinWidth
                  : ShelfMetrics.gridMinWidth,
              minColumns: widget.desktopSearch
                  ? 1
                  : widget.landscape
                  ? 2
                  : 3,
              extraCaptionHeight: widget.desktopSearch
                  ? MediaQuery.textScalerOf(context).scale(15) * 1.35
                  : widget.landscape
                  ? ShelfMetrics.hintHeight(context)
                  : 0,
              aspectRatio: widget.landscape ? 16 / 9 : 2 / 3,
              itemCount: rows.length,
              itemBuilder: (context, i) => widget.tileBuilder(context, rows[i]),
            ),
          ),
        ],
      ),
    );
    final body = NotificationListener<ScrollMetricsNotification>(
      onNotification: (_) {
        _scheduleFill();
        return false;
      },
      child: television
          // The remote scrolls a tile right to the edge of the list; this
          // leaves room there for its raised state.
          ? ClipRect(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: _tvFocusRoom),
                child: scrollView,
              ),
            )
          : scrollView,
    );
    if (widget.embedded) return body;
    return AppPage(
      pageContext: const PageContextData(pageType: 'library_grid'),
      title: Text(widget.title),
      body: body,
    );
  }
}
