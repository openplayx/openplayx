import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

import '../../../capabilities/library/library_service.dart';
import '../../../capabilities/library/file_source.dart';
import '../model/home_shelves.dart';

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
  String? _posterRevision, _loadingRevision;
  Future<void> _loadAsync() async {
    if (_disposed || service.isClosing) return;
    final revision = service.repository.posterRevision;
    if (_loadingRevision == revision) return;
    if (_posterRevision == revision) {
      await _loadScanStatesAsync();
      final resume = await service.continueWatchingAsync();
      if (_disposed || service.isClosing) return;
      _shelves = HomeShelves(
        continueWatching: resume,
        recentlyAdded: _shelves.recentlyAdded,
        movies: _shelves.movies,
        series: _shelves.series,
      );
      notifyListeners();
      return;
    }
    if (_posterRevision != null &&
        jsonEncode((jsonDecode(_posterRevision!) as List).skip(1).toList()) !=
            jsonEncode((jsonDecode(revision) as List).skip(1).toList())) {
      _shelves = const HomeShelves();
      notifyListeners();
    }
    _loadingRevision = revision;
    final generation = ++_generation;
    try {
      final rows = await Future.wait([
        for (final kind in <String?>[null, 'movie', 'series'])
          service.queryAsync(
            contentType: kind,
            limit: kind == 'movie' ? shelfLimit * 2 : shelfLimit,
          ),
      ]);
      if (_disposed || generation != _generation) return;
      if (!_visible) {
        _stale = true;
        return;
      }
      _posterRevision = revision;
      await _loadScanStatesAsync();
      final resume = await service.continueWatchingAsync();
      if (_disposed || generation != _generation) return;
      _shelves = _distinctShelves(resume, rows[0], rows[1], rows[2]);
      for (final page in [
        _shelves.recentlyAdded,
        _shelves.movies,
        _shelves.series,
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
    List<dynamic> posters(String? contentType) => service.query(
      contentType: contentType,
      limit: contentType == 'movie' ? shelfLimit * 2 : shelfLimit,
    );
    final shelves = _distinctShelves(
      service.continueWatching(limit: 200),
      posters(null),
      posters('movie'),
      posters('series'),
    );
    for (final rows in [
      shelves.recentlyAdded,
      shelves.movies,
      shelves.series,
    ]) {
      for (final row in rows) {
        _boost(row['id'] as String);
      }
    }
    return shelves;
  }

  // Keep the movie preview from repeating the recent shelf.
  // Rows keep their original totals; “All” still opens the full category.
  HomeShelves _distinctShelves(
    List<dynamic> resume,
    List<dynamic> recent,
    List<dynamic> movies,
    List<dynamic> series,
  ) {
    final shown = {for (final row in recent) row['id']};
    List<dynamic> remaining(List<dynamic> rows) => rows
        .where((row) => !shown.contains(row['id']))
        .take(shelfLimit)
        .toList();
    // A small library fits entirely in the recent shelf; skipping its movies
    // would hide the movie category, so show them again rather than nothing.
    final distinct = remaining(movies);
    return HomeShelves(
      continueWatching: resume,
      recentlyAdded: recent,
      movies: distinct.isNotEmpty ? distinct : movies.take(shelfLimit).toList(),
      series: series,
    );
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
