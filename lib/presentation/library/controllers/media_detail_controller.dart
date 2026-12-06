import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../../../capabilities/library/library_service.dart';
import '../../../capabilities/library/media_models.dart';
import '../state/detail_summary.dart';

/// A season with the episodes of it that can be played.
typedef EpisodeGroup = ({MediaItem? season, List<MediaItem> episodes});

/// One movie or series page: its seasons, episodes, extras, versions and
/// progress and watched state. Follows library changes
/// (background scraping publishes titles, artwork and episodes).
class MediaDetailController extends ChangeNotifier {
  MediaDetailController({required this.service, required dynamic media})
    : item = MediaItem.fromRow(media) {
    // Opening a detail page makes this item (and its episodes) top priority.
    service.prioritizeMetadata([
      id,
      for (final c in service.childItems(id, limit: 50)) c.id,
    ]);
    _changes = service.changes.listen((_) => _notify());
  }

  final LibraryService service;
  final MediaItem item;
  String get id => item.id;
  StreamSubscription<void>? _changes;
  bool _disposed = false;

  int _dataRevision = -1, _overlayRevision = -1, _externalRevision = -1;
  String? _scope;
  Map<String, dynamic>? _fields;
  final _childCache = <String, List<MediaItem>>{};
  final _versionCache = <String, List<MediaVersion>>{};
  List<MediaItem>? _collection;
  void _ensureData() {
    final revision =
        service.db
                .select(
                  "SELECT revision FROM library_revision WHERE domain='listing'",
                )
                .single['revision']
            as int;
    final overlay = service.space.mediaRevision;
    final external =
        service.configuration.select('PRAGMA data_version').single.values.single
            as int;
    final scope = jsonEncode(
      (jsonDecode(service.repository.posterRevision) as List).skip(1).toList(),
    );
    if (_dataRevision == revision &&
        _overlayRevision == overlay &&
        _externalRevision == external &&
        _scope == scope)
      return;
    var invalidate =
        _dataRevision < 0 ||
        _overlayRevision != overlay ||
        _externalRevision != external ||
        _scope != scope;
    if (!invalidate) {
      final changes = service.repository.listingChangesSince(_dataRevision);
      final related = {
        id,
        ..._childCache.keys,
        ..._versionCache.keys,
        for (final children in _childCache.values)
          for (final child in children) child.id,
        for (final child in _collection ?? <MediaItem>[]) child.id,
      };
      invalidate = changes.structural || changes.ids.any(related.contains);
    }
    _dataRevision = revision;
    _overlayRevision = overlay;
    _externalRevision = external;
    _scope = scope;
    if (invalidate) {
      _fields = null;
      _childCache.clear();
      _versionCache.clear();
      _collection = null;
    }
  }

  List<MediaItem> _childrenOf(String media) {
    _ensureData();
    return _childCache.putIfAbsent(
      media,
      () => service.childItems(media, limit: 500),
    );
  }

  void _notify() {
    if (!_disposed && !service.isClosing) {
      notifyListeners();
    }
  }

  static bool isSeries(LibraryService service, String id) {
    final kind = service.metadata.fields(id)['kind'];
    if (kind == 'series' || kind == 'season') return true;
    if (kind == 'movie' || kind == 'episode') return false;
    return service.children(id, limit: 1).isNotEmpty;
  }

  bool get series {
    final kind = fields['kind'];
    if (kind == 'series' || kind == 'season') return true;
    if (kind == 'movie' || kind == 'episode') return false;
    return _children.isNotEmpty;
  }

  /// Scraped metadata (free-form JSON fields).
  Map<String, dynamic> get fields {
    _ensureData();
    return _fields ??= service.metadata.fields(id);
  }

  /// File-derived titles and generated covers do not constitute catalog data.
  /// Re-evaluated as background metadata arrives while the page is open.
  bool get usesFileDetails {
    if (series || service.metadata.association(id) != null) return false;
    final data = fields;
    return !['overview', 'ratings', 'genres', 'cast', 'directors'].any((key) {
      final value = data[key];
      return value is String && value.trim().isNotEmpty ||
          value is Iterable && value.isNotEmpty ||
          value is Map && value.isNotEmpty;
    });
  }

  String get title => (fields['title'] ?? item.title).toString();

  // ---- Seasons, episodes, extras ----------------------------------------------

  List<MediaItem> get _children => _childrenOf(id);

  List<MediaItem> get seasons => [
    for (final c in _children)
      if (c.isSeason) c,
  ]..sort((a, b) => (a.season ?? 0).compareTo(b.season ?? 0));

  String? _seasonId;

  /// The chosen season, else the first.
  MediaItem? selectedSeason(List<MediaItem> seasons) => seasons.isEmpty
      ? null
      : seasons.firstWhere(
          (s) => s.id == _seasonId,
          orElse: () => seasons.first,
        );

  void selectSeason(String id) {
    _seasonId = id;
    _notify();
  }

  /// Episodes of [season], or the series' own episodes without seasons.
  List<MediaItem> episodesOf(MediaItem? season) => [
    ...(season == null
        ? _children.where((c) => !c.isExtra)
        : _childrenOf(season.id)),
  ]..sort((a, b) => (a.episode ?? 0).compareTo(b.episode ?? 0));

  List<MediaItem> get extras => [
    for (final c in _children)
      if (c.isExtra) c,
  ];

  /// "Show - S01 Extra - Making Of.mkv" shows as "Making Of".
  static String extraTitle(String name) {
    final stem = name.replaceFirst(
      RegExp(r'\.[a-z0-9]{2,5}$', caseSensitive: false),
      '',
    );
    final marker = RegExp(
      r'^.*?\b(?:S|Season\s*)\d{1,2}\s*Extras?\b[\s\d]*[-–:]?\s*',
      caseSensitive: false,
    ).firstMatch(stem);
    final rest = marker == null ? stem : stem.substring(marker.end).trim();
    return rest.isEmpty ? stem : rest;
  }

  /// Seasons with their playable episodes (seasonless series: one group).
  List<EpisodeGroup> playableEpisodes() {
    final seasons = this.seasons;
    return [
      for (final season in seasons.isEmpty ? [null] : seasons)
        (
          season: season,
          episodes: episodesOf(season)
              .where((e) => versions(e.id).isNotEmpty)
              .toList(),
        ),
    ].where((g) => g.episodes.isNotEmpty).toList();
  }

  /// The episode the play button starts: one in progress, else the first
  /// unfinished, else the first.
  String? nextEpisode() {
    final episodes = [for (final g in playableEpisodes()) ...g.episodes];
    if (episodes.isEmpty) return null;
    WatchProgress? state(MediaItem e) => latestProgress(e.id);
    for (final e in episodes) {
      if (state(e)?.inProgress ?? false) return e.id;
    }
    for (final e in episodes) {
      if (!(state(e)?.completed ?? false)) return e.id;
    }
    return episodes.first.id;
  }

  /// The primary action and facts every layout shows; [sourceName] names
  /// the connection a version plays from.
  DetailSummary summary({String Function(MediaVersion version)? sourceName}) {
    final target = series ? nextEpisode() : (playable ? id : null);
    MediaItem? episode;
    if (series && target != null) {
      for (final g in playableEpisodes()) {
        for (final e in g.episodes) {
          if (e.id == target) episode = e;
        }
      }
    }
    final versions = target == null
        ? const <MediaVersion>[]
        : this.versions(target);
    return DetailSummary(
      series: series,
      fields: fields,
      target: target,
      episode: episode,
      progress: target == null ? null : latestProgress(target),
      versions: versions,
      seasonCount: seasons.length,
      sources: [
        if (sourceName != null) ...{
          for (final v in versions)
            if (sourceName(v).trim().isNotEmpty) sourceName(v).trim(),
        },
      ],
    );
  }

  // ---- Versions and progress --------------------------------------------------

  List<MediaVersion> versions(String media) {
    _ensureData();
    return _versionCache.putIfAbsent(media, () => service.versionList(media));
  }

  /// The most recent progress over [media]'s versions.
  WatchProgress? latestProgress(String media) {
    WatchProgress? latest;
    for (final v in versions(media)) {
      final p = service.progressOf(v.id);
      if (p != null && (latest == null || p.updatedAt > latest.updatedAt)) {
        latest = p;
      }
    }
    return latest;
  }

  /// The media whose versions the debug tools use: the movie itself, or the
  /// episode the play button would start.
  String? get snapshotMedia => series ? nextEpisode() : id;
  bool get debuggable {
    final media = snapshotMedia;
    return media != null && versions(media).isNotEmpty;
  }

  bool get playable => series ? nextEpisode() != null : versions(id).isNotEmpty;

  List<MediaItem> get collection {
    _ensureData();
    return _collection ??= service.collectionItems(id);
  }

  // ---- Watched -------------------------------------------------------------

  bool get watched => service.isWatched(id);

  /// Watched can be marked once something can be played.
  bool get canMarkWatched => service.playableResources(id).isNotEmpty;
  Future<void> toggleWatched() async {
    await service.setWatchedAsync(id, !watched);
    _notify();
  }

  // ---- Playing ---------------------------------------------------------------

  bool _busy = false;
  bool get busy => _busy;

  /// Runs [play] unless a play is already starting.
  Future<void> play(Future<void> Function() play) async {
    if (_busy) return;
    _busy = true;
    _notify();
    try {
      await play();
    } finally {
      _busy = false;
      _notify();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    unawaited(_changes?.cancel());
    super.dispose();
  }
}
