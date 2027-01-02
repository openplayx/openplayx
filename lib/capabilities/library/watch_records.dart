part of 'library_service.dart';

/// Whom deleting watch records reaches besides this device.
typedef WatchRecordReach = ({
  /// Other devices that watch with this one; null without a shared Space.
  int? devices,

  /// Name of the watch group; null for the default group.
  String? group,

  /// Product names of the media servers that are told.
  List<String> servers,
});

/// Started and finished titles; a series counts once.
typedef WatchRecordCounts = ({int started, int finished});

/// Deletes watch records: progress, watched marks and history.
///
/// The emptied progress row stays as the time of the deletion, or the older
/// position a media server still has would come back. A deletion that can be
/// undone is held on this device; only afterwards do the Space and the media
/// servers hear of it. What they were not told yet is kept and tried again.
class WatchRecords {
  WatchRecords._(this._library);
  final LibraryService _library;

  /// How long a single title can be brought back.
  static const undoTime = Duration(seconds: 6);

  static const _firstRetry = Duration(minutes: 1),
      _lastRetry = Duration(minutes: 30);

  SourceManager? _sources;
  Timer? _due, _retry;
  Duration _retryDelay = _firstRetry;
  bool _delivering = false, _deliverAgain = false;

  WatchRecordStore get _store => WatchRecordStore(_library.configuration);
  LibraryRepository get _repository => _library.repository;

  void _follow(SourceManager sources) {
    _sources = sources;
    _schedule();
    unawaited(deliver());
  }

  void _close() {
    _due?.cancel();
    _retry?.cancel();
  }

  /// Whether [media], or anything below it, has a record to delete.
  bool has(String media) => _recorded(media).isNotEmpty;

  /// Library resources of [media] in all its versions that have a record.
  List<String> _recorded(String media) {
    final playable = {
      for (final version in _repository.versionGroup(media))
        ..._library.playableResources(version),
    };
    return _repository.recordedResources(
      playable,
      also: {
        for (final resource in playable)
          if (_hasHistory(resource)) resource,
      },
    );
  }

  /// Played before and reset since, other than by deleting the record: the
  /// Space still has points to go back to.
  bool _hasHistory(String resource) {
    final space = _library.space;
    final shared = space.resourceBinding(resource)?['resource_uid'];
    if (shared is! String) return false;
    final progress = space.cachedProgress(shared);
    return (progress['version'] as int? ?? 0) > 0 &&
        progress['reset'] != 'delete';
  }

  /// Every file that plays [media], a movie with its parts or an episode.
  List<MediaVersion> versions(String media) {
    final seen = <String>{};
    return [
      for (final version in _repository.versionGroup(media))
        for (final part in switch (_library.movieParts(version)) {
          final parts when parts.isNotEmpty => [for (final p in parts) p.id],
          _ => [version],
        })
          for (final file in _library.versionList(part))
            if (seen.add(file.id)) file,
    ];
  }

  /// The newest record of [media], which is no series.
  WatchProgress? latest(String media) {
    WatchProgress? newest;
    for (final version in versions(media)) {
      final progress = _library.progressOf(version.id);
      if (progress == null || !progress.inProgress && !progress.completed) {
        continue;
      }
      if (newest == null || progress.updatedAt > newest.updatedAt) {
        newest = progress;
      }
    }
    return newest;
  }

  /// The episodes of [series] with a record. The progress is null when only
  /// its history is left.
  List<(MediaItem, WatchProgress?)> episodes(String series) {
    final recorded = _recorded(series).toSet();
    if (recorded.isEmpty) return const [];
    final found = <(MediaItem, WatchProgress?)>[], seen = <String>{series};
    void visit(String parent, int depth) {
      for (final item in _library.childItems(parent, limit: 500)) {
        if (!seen.add(item.id)) continue;
        if (_library.versionList(item.id).any((v) => recorded.contains(v.id))) {
          found.add((item, latest(item.id)));
        } else if (depth < 2) {
          visit(item.id, depth + 1);
        }
      }
    }

    visit(series, 0);
    return found;
  }

  /// Deletes the record of [media]: a movie, an episode, or a whole series.
  /// Returns what [undo] takes, or null when there was nothing to delete.
  Future<String?> delete(String media, {bool undoable = false}) async {
    final resources = _recorded(media);
    if (resources.isEmpty) return null;
    final now = DateTime.now().millisecondsSinceEpoch;
    final deletion = LibraryService._id();
    await _library.write(_hold, (
      resources,
      deletion,
      now,
      undoable ? now + undoTime.inMilliseconds : now,
    ));
    if (undoable) {
      _schedule();
    } else {
      settle(deletion: deletion);
    }
    return deletion;
  }

  static void _hold(
    LibraryWriteScope scope,
    (List<String> resources, String deletion, int at, int due) a,
  ) {
    final (resources, deletion, at, due) = a;
    final repository = scope.get<LibraryService>().repository;
    final store = WatchRecordStore(repository.configuration);
    final owner = ConfigurationDatabase.progressOwner(repository.configuration);
    for (final resource in resources) {
      final row = repository.checkpoint(resource).firstOrNull;
      final session = 'reset-$deletion';
      store.hold(
        owner,
        HeldRecord(
          resource: resource,
          deletion: deletion,
          deletedAt: at,
          due: due,
          session: session,
          before: {
            'session': row?['session'] ?? '',
            'position': row?['position'] ?? 0,
            'duration': row?['duration'] ?? 0,
            'completed': row?['completed'] ?? 0,
            'updated_at': row?['updated_at'] ?? 0,
          },
        ),
      );
      repository.beginSession(resource, session, at);
      repository.saveProgress(
        0,
        row?['duration'] as int? ?? 0,
        at,
        0,
        resource,
        session,
      );
    }
  }

  /// Brings the records of [deletion] back. False when it is too late.
  Future<bool> undo(String deletion) => _library.write(_undo, deletion);

  static bool _undo(LibraryWriteScope scope, String deletion) {
    final repository = scope.get<LibraryService>().repository;
    final store = WatchRecordStore(repository.configuration);
    final owner = ConfigurationDatabase.progressOwner(repository.configuration);
    var restored = false;
    for (final (account, record) in store.allHeld(deletion: deletion)) {
      if (!store.release(account, record) || account != owner) continue;
      final row = repository.checkpoint(record.resource).firstOrNull;
      if (row?['session'] != record.session) continue; // Played since.
      final before = record.before, at = before['updated_at'] as int;
      final session = before['session'] as String;
      repository.beginSession(record.resource, session, at);
      repository.saveProgress(
        before['position'] as int,
        before['duration'] as int,
        at,
        before['completed'] as int,
        record.resource,
        session,
      );
      restored = true;
    }
    return restored;
  }

  /// Makes deletions final: [deletion], the ones due by [until] (now), or [all].
  void settle({String? deletion, bool all = false, int? until}) {
    if (_library.isClosing) return;
    final store = _store;
    final time = until ?? DateTime.now().millisecondsSinceEpoch;
    final owner = ConfigurationDatabase.progressOwner(_library.configuration);
    final shared = <Object?>{};
    final told = <(String, int)>[];
    for (final (account, record) in store.allHeld(deletion: deletion)) {
      if (deletion == null && !all && record.due > time) continue;
      if (!store.release(account, record)) continue;
      final session = _repository
          .checkpoint(record.resource)
          .firstOrNull?['session'];
      // Another window went on playing, or this device watches with others now.
      if (account != owner || session != record.session) continue;
      final resource = _library.space.resourceBinding(
        record.resource,
      )?['resource_uid'];
      if (resource == null || shared.add(resource)) {
        _library._sync.deleteLocalRecord(record.resource, record.deletedAt);
      }
      if (record.before['position'] != 0 || record.before['completed'] == 1) {
        told.add((record.resource, record.deletedAt));
      }
    }
    _tell(told, watched: false);
    _schedule();
  }

  void _schedule() {
    _due?.cancel();
    _due = null;
    final due = [for (final (_, record) in _store.allHeld()) record.due];
    if (due.isEmpty) return;
    final next = due.reduce(min);
    final wait = next - DateTime.now().millisecondsSinceEpoch;
    _due = Timer(
      Duration(milliseconds: max(0, wait)),
      () => settle(until: next),
    );
  }

  /// Deletes every record of the viewer, for good.
  Future<void> clear() async {
    settle(all: true);
    final now = DateTime.now().millisecondsSinceEpoch;
    final cleared = await _library.write(_clear, now);
    _library._sync.clearLocalRecords(now);
    _tell([for (final id in cleared) (id, now)], watched: false);
  }

  static List<String> _clear(LibraryWriteScope scope, int at) =>
      scope.get<LibraryService>().repository.clearProgress(at);

  WatchRecordCounts counts() => _repository.recordCounts();

  /// Whom a deletion of [media], or of everything, reaches.
  WatchRecordReach reach([String? media]) {
    final space = _library.space, group = space.watchGroupId;
    final sources = media == null
        ? _repository.recordedSources()
        : {
            for (final id in _recorded(media))
              ?_repository.locatorOf(id)?.instanceId,
          };
    bool grouped(Map<String, dynamic> row) =>
        (row['watch_group_id'] ?? 'default') == group;
    return (
      devices: !space.enabled
          ? null
          : space.devices
                .where((d) => grouped(d) && d['status'] != 'revoked')
                .length,
      group: group == 'default'
          ? null
          : space.watchGroups.where(grouped).firstOrNull?['name'] as String?,
      servers: {
        for (final config in _sources?.configs ?? const <SourceConfig>[])
          if (sources.contains(config.id) && config.kind.keepsWatchState)
            config.kind.label,
      }.toList()..sort(),
    );
  }

  /// Servers that could not be told yet, by product name.
  List<String> get waitingServers {
    final waiting = {for (final mark in _store.marks()) mark.source};
    return {
      for (final config in _sources?.configs ?? const <SourceConfig>[])
        if (waiting.contains(config.id)) config.kind.label,
    }.toList()..sort();
  }

  /// Passes marks on to the media servers among the sources of [resources].
  void _tell(
    List<(String resource, int at)> resources, {
    required bool watched,
  }) {
    final servers = {
      for (final config in _sources?.configs ?? const <SourceConfig>[])
        if (config.kind.keepsWatchState) config.id,
    };
    if (servers.isEmpty) return;
    final store = _store;
    var added = false;
    LibraryDatabase.transaction(_library.configuration, () {
      for (final (resource, at) in resources) {
        final ref = _repository.locatorOf(resource);
        if (ref == null || !servers.contains(ref.instanceId)) continue;
        store.addMark(
          PendingMark(
            source: ref.instanceId,
            item: ref.id,
            resource: resource,
            watched: watched,
            at: at,
          ),
        );
        added = true;
      }
    });
    if (added) unawaited(deliver());
  }

  /// Tells the media servers what is still waiting. What does not get through
  /// is tried again, sooner when a source changes.
  Future<void> deliver() async {
    final sources = _sources;
    if (sources == null || _library.isClosing) return;
    if (_delivering) {
      _deliverAgain = true;
      return;
    }
    _delivering = true;
    _retry?.cancel();
    try {
      do {
        _deliverAgain = false;
        final store = _store;
        final waiting = <(String, bool), List<PendingMark>>{};
        for (final mark in store.marks()) {
          // Played again since: the server has newer news than this mark.
          final row = _repository.checkpoint(mark.resource).firstOrNull;
          if (!mark.watched &&
              row != null &&
              (row['position'] != 0 || row['completed'] == 1) &&
              (row['updated_at'] as int) > mark.at) {
            store.removeMark(mark);
            continue;
          }
          (waiting[(mark.source, mark.watched)] ??= []).add(mark);
        }
        for (final MapEntry(key: (_, watched), value: marks)
            in waiting.entries) {
          try {
            await sources.setWatched(
              [for (final m in marks) ResourceRef(m.source, m.item)],
              watched,
              onSettled: (settled) {
                if (_library.isClosing) return;
                final items = {for (final ref in settled) ref.id};
                for (final mark in marks) {
                  if (items.contains(mark.item)) store.removeMark(mark);
                }
              },
            );
          } catch (_) {
            // Stays in the queue.
          }
          if (_library.isClosing) return;
        }
      } while (_deliverAgain);
      if (_store.marks().isEmpty) {
        _retryDelay = _firstRetry;
        return;
      }
      _retry = Timer(_retryDelay, () => unawaited(deliver()));
      _retryDelay = Duration(
        seconds: min(_retryDelay.inSeconds * 2, _lastRetry.inSeconds),
      );
    } finally {
      _delivering = false;
      if (!_library.isClosing) _library.notifyChanged();
    }
  }
}
