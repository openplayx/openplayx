import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

import '../../../capabilities/library/library_service.dart';
import '../../../capabilities/library/file_source.dart';
import '../state/home_hero.dart';
import '../state/home_shelves.dart';

/// Home snapshots use the read worker for file databases, refresh only while
/// visible, and prioritize shown items for metadata.
class HomeController extends ChangeNotifier {
  HomeController(this.service) {
    _shelves = service.repository.backgroundQueries
        ? const HomeShelves()
        : _load();
    if (service.repository.backgroundQueries) unawaited(_loadAsync());
    _changes = service.changes.listen((_) => refresh());
  }

  static const shelfLimit = 20;

  final LibraryService service;
  late HomeShelves _shelves;
  HomeShelves get shelves => _shelves;
  List<({FileSource source, int count})> scanStates = [];
  StreamSubscription<void>? _changes;
  bool _visible = true;

  /// The library changed while the page was hidden (another tab, a pushed
  /// route); reloaded once it becomes visible again.
  bool _stale = false;
  bool _disposed = false;
  final _boosted = <String>{};
  final _boostPending = <String>[];

  /// Whether the page is on screen.
  void setVisible(bool visible) {
    _visible = visible;
    if (visible && _stale) refresh();
  }

  void refresh() {
    if (_disposed || service.isClosing) return;
    if (!_visible) {
      _stale = true;
      return;
    }
    _stale = false;
    if (service.repository.backgroundQueries) {
      unawaited(_loadAsync());
    } else {
      _shelves = _load();
      notifyListeners();
    }
  }

  /// Reloads at once (the shell recreates the page when the home tab is
  /// selected again).
  void reload() {
    _stale = false;
    if (service.repository.backgroundQueries) {
      unawaited(_loadAsync());
    } else {
      _shelves = _load();
    }
  }

  int _generation = 0;

  /// Whether the load [generation] must stop: the page is gone, the library is
  /// closing (its databases may no longer be read) or a newer load started.
  bool _outdated(int generation) =>
      _disposed || service.isClosing || generation != _generation;

  String? _posterRevision, _loadingRevision;
  Future<void> _loadAsync() async {
    if (_disposed || service.isClosing) return;
    final revision = service.repository.posterRevision;
    if (_loadingRevision == revision) return;
    if (_posterRevision == revision && _loadingRevision == null) {
      final generation = ++_generation;
      try {
        await _loadScanStatesAsync();
        if (_outdated(generation)) return;
        final resume = await service.continueWatchingAsync();
        if (_outdated(generation)) return;
        if (!_visible) {
          _stale = true;
          return;
        }
        _shelves = HomeShelves(
          continueWatching: resume,
          recentlyAdded: _shelves.recentlyAdded,
          movies: _shelves.movies,
          series: _shelves.series,
          hero: _shelves.hero,
        );
        notifyListeners();
      } catch (_) {
        // The library closed under the pending read, or the read failed:
        // keep the last snapshot; the next library event/resume retries.
        _stale = true;
      }
      return;
    }
    if (_posterRevision != null &&
        jsonEncode((jsonDecode(_posterRevision!) as List).skip(1).toList()) !=
            jsonEncode((jsonDecode(revision) as List).skip(1).toList())) {
      _shelves = const HomeShelves();
      // The cached revision describes the discarded shelves. In particular,
      // re-enabling a source must reload even if it restores that revision.
      _posterRevision = null;
      notifyListeners();
    }
    _loadingRevision = revision;
    final generation = ++_generation;
    try {
      final rows = await Future.wait([
        for (final kind in <String?>[null, 'movie', 'series'])
          service.queryAsync(contentType: kind, limit: shelfLimit),
      ]);
      if (_outdated(generation)) return;
      if (!_visible) {
        _stale = true;
        return;
      }
      await _loadScanStatesAsync();
      if (_outdated(generation)) return;
      final resume = await service.continueWatchingAsync();
      if (_outdated(generation)) return;
      final hero = await _heroAsync(rows[1], rows[2]);
      if (_outdated(generation)) return;
      if (!_visible) {
        _stale = true;
        return;
      }
      _posterRevision = revision;
      _shelves = HomeShelves(
        continueWatching: resume,
        recentlyAdded: rows[0],
        movies: rows[1],
        series: rows[2],
        hero: hero,
      );
      for (final page in [
        _shelves.recentlyAdded,
        _shelves.movies,
        _shelves.series,
        _shelves.hero,
      ]) {
        for (final row in page) {
          _boost(row['id'] as String);
        }
      }
      notifyListeners();
    } catch (_) {
      // Preserve the last snapshot; the next library event/resume retries.
      _stale = true;
    } finally {
      if (generation == _generation) _loadingRevision = null;
    }
  }

  Future<void> _loadScanStatesAsync() async {
    final rows = await service.repository.homeDataAsync('counts');
    if (_disposed || service.isClosing) return;
    final counts = {for (final r in rows) r['id']: r['count'] as int};
    scanStates = [
      for (final source in service.fileSourceList().where((s) => s.enabled))
        (source: source, count: counts[source.id] ?? 0),
    ];
  }

  void _loadScanStates() {
    scanStates = [
      for (final source in service.fileSourceList().where((f) => f.enabled))
        (
          source: source,
          count: source.scanning
              ? service.scannedMediaCount(source.id)
              : service.fileSourceMediaCount(source.id),
        ),
    ];
  }

  /// Queues on-screen items for metadata once, flushed after the frame.
  void _boost(String id) {
    if (!_boosted.add(id)) return;
    if (_boostPending.isEmpty) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        final ids = List<String>.of(_boostPending);
        _boostPending.clear();
        if (!_disposed) service.prioritizeMetadata(ids);
      });
    }
    _boostPending.add(id);
  }

  HomeShelves _load() {
    _loadScanStates();
    List<dynamic> posters(String? contentType) =>
        service.query(contentType: contentType, limit: shelfLimit);
    final movies = posters('movie'), series = posters('series');
    final shelves = HomeShelves(
      continueWatching: service.continueWatching(limit: 200),
      recentlyAdded: posters(null),
      movies: movies,
      series: series,
      hero: _hero([
        _heroPool('movie', movies, (offset) {
          return service.query(contentType: 'movie', offset: offset, limit: 1);
        }),
        _heroPool('series', series, (offset) {
          return service.query(contentType: 'series', offset: offset, limit: 1);
        }),
      ]),
    );
    for (final rows in [
      shelves.recentlyAdded,
      shelves.movies,
      shelves.series,
      shelves.hero,
    ]) {
      for (final row in rows) {
        _boost(row['id'] as String);
      }
    }
    return shelves;
  }

  bool _hasBackdrop(dynamic row) =>
      service.metadata.selectedArtwork(row['id'] as String, type: 'backdrop') !=
      null;

  /// The newest page of [kind] plus a few rows at random library positions.
  List<dynamic> _heroPool(
    String kind,
    List<dynamic> first,
    List<dynamic> Function(int offset) at,
  ) {
    final pool = {for (final row in first) row['id']: row};
    final total = first.isEmpty
        ? 0
        : first.first['total'] as int? ?? first.length;
    for (final offset in HomeHeroPicker.offsets(total, kind: kind)) {
      if (offset < first.length) continue;
      for (final row in at(offset)) {
        pool[row['id']] = row;
      }
    }
    return pool.values.toList();
  }

  Future<List<dynamic>> _heroAsync(
    List<dynamic> movies,
    List<dynamic> series,
  ) async {
    final extra = <String, List<dynamic>>{};
    for (final (kind, first) in [('movie', movies), ('series', series)]) {
      final total = first.isEmpty
          ? 0
          : first.first['total'] as int? ?? first.length;
      extra[kind] = [
        for (final offset in HomeHeroPicker.offsets(total, kind: kind))
          if (offset >= first.length)
            ...await service.queryAsync(
              contentType: kind,
              offset: offset,
              limit: 1,
              includeTotal: false,
            ),
      ];
      if (_disposed || service.isClosing) return const [];
    }
    return _hero([
      [...movies, ...extra['movie']!],
      [...series, ...extra['series']!],
    ]);
  }

  /// Featured rows: backdrop art required, see [HomeHeroPicker.pick].
  List<dynamic> _hero(List<List<dynamic>> pools) {
    final byId = <String, dynamic>{};
    final groups = <List<String>>[];
    for (final pool in pools) {
      final ids = <String>[];
      for (final row in pool) {
        final id = row['id'] as String;
        if (byId.containsKey(id) || !_hasBackdrop(row)) continue;
        byId[id] = row;
        ids.add(id);
      }
      groups.add(ids);
    }
    return [for (final id in HomeHeroPicker.pick(groups)) byId[id]];
  }

  /// Whether any file source exists (explains an empty home).
  bool get hasFileSources => service.fileSources().isNotEmpty;

  @override
  void dispose() {
    _disposed = true;
    unawaited(_changes?.cancel());
    super.dispose();
  }
}
