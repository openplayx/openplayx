part of 'sync_service.dart';

/// Ordinary Space commands commit locally. Only the background uploader may
/// issue data requests; registration and device authorization use separate APIs.
extension LocalSpaceData on AccountSyncService {
  void restoreLocalProjections() {
    final owner = accountId;
    if (owner == null) return;
    for (final value
        in store
            .all(owner, 'progress_local')
            .where((v) => store.inWatchGroup(owner, v))) {
      _applyLocalProgressAction(owner, value);
    }
    for (final operation in store.all(owner, 'data_operation')) {
      if (!store.inWatchGroup(owner, operation)) continue;
      if (operation['resource_uid'] != null || operation['local_id'] == null)
        continue;
      final current = operation['current'] as Map;
      _queueLibrary(
        '''INSERT INTO account_progress(account_id,resource_id,session,position,duration,updated_at,completed)
        VALUES (?,?,?,?,?,?,?) ON CONFLICT(account_id,resource_id) DO UPDATE SET session=excluded.session,
        position=excluded.position,duration=excluded.duration,updated_at=excluded.updated_at,completed=excluded.completed''',
        [
          progressOwner(owner),
          operation['local_id'],
          current['session_id'],
          current['position_ms'],
          current['duration_ms'],
          DateTime.now().millisecondsSinceEpoch,
          current['completed'] == true ? 1 : 0,
        ],
      );
    }
  }

  void captureSourceConfigurationEdit(String source) {
    final id = SyncStore.newId(), time = DateTime.now().millisecondsSinceEpoch;
    ConfigurationDatabase.writeSetting(
      configuration,
      'source_edit_clocks',
      source,
      {'id': id, 'time': time},
    );
    captureSourceEditClock(id, time);
  }

  /// Apply an explicit connection switch to the local Space view immediately.
  /// Listing queries also honor that view, so waiting for source reconciliation
  /// over the network would leave a re-enabled connection's media hidden.
  void setSourceEnabled(String source, bool enabled) {
    final owner = accountId;
    if (_closed || owner == null) return;
    final binding = store.get(owner, 'source_binding', source);
    if (binding == null) return;
    final clock = ConfigurationDatabase.readSetting(
      configuration,
      'source_edit_clocks',
      source,
    );
    _stageConfig(
      'source:${binding['source_uid']}',
      {'scan_enabled': enabled},
      latestOnly: true,
      occurredAt: clock is Map ? clock['time'] as int? : null,
      clockId: clock is Map ? clock['id'] as String? : null,
    );
    _notifyDataChanged();
    _scheduleDataSync();
  }

  /// Adds or removes an administrator's folder in the shared scope of a
  /// Connector source. Saved locally first, with its own clock: the scan that
  /// follows already sees the new scope, also offline.
  void shareFolder(String source, String? root, {required bool selected}) {
    final owner = accountId;
    if (_closed || owner == null || !spaceAdmin) return;
    final binding = store.get(owner, 'source_binding', source);
    if (binding == null) return;
    final uid = binding['source_uid'] as String;
    final namespace = store.get(owner, 'source', uid)?['namespace'];
    if (namespace is! String || !namespace.startsWith('connector:')) return;
    final shared = (config('source:$uid')['values'] as Map)['scan_roots'];
    // Not published yet: source sync publishes the whole selection at once.
    if (shared is! List) return;
    final String path;
    try {
      path = sharedFolder(binding, root);
    } on StateError {
      return; // Outside this binding: no shared identity.
    }
    final roots = shared
        .cast<String>()
        .map(SourceVisibility.folderPath)
        .toSet();
    if (selected ? !roots.add(path) : !roots.remove(path)) return;
    saveConfiguration('source:$uid', {'scan_roots': roots.toList()..sort()});
  }

  /// A local folder as spelled in `scan_roots`.
  String sharedFolder(Map<String, dynamic> binding, String? root) =>
      SourceVisibility.folderPath(canonicalItem(binding, root ?? ''));

  /// The Space only accepts relative folders. Plex libraries start with a
  /// slash, and one refused edit would hold back every later one, so saved
  /// edits of older versions are corrected as they are sent.
  Map<String, dynamic> _relativeFolders(Map<dynamic, dynamic> patch) => {
    for (final MapEntry(:key, :value) in patch.entries)
      key as String:
          const {'scan_roots', 'scan_exclusions'}.contains(key) && value is List
          ? value
                .cast<String>()
                .map(SourceVisibility.folderPath)
                .toSet()
                .toList()
          : value,
  };

  void captureScanClock(String scope) {
    final row = library.select(
      'SELECT operation_id,completed FROM scan_clocks WHERE file_source_id=?',
      [scope],
    ).firstOrNull;
    if (row != null)
      captureSourceEditClock(
        row['operation_id'] as String,
        row['completed'] as int,
      );
  }

  void captureSourceEditClock(String id, int localTime) {
    final owner = accountId;
    if (!_closed && owner != null) _captureClock(owner, id, localTime);
  }

  void requestDataSync() => _scheduleDataSync();

  List<Map<String, dynamic>> _pendingActions(String owner, String resource) {
    final locals = store
        .bindingsFor(owner, resource)
        .map((b) => b['local_id'])
        .toSet();
    return store
        .all(owner, 'data_operation')
        .where(
          (p) =>
              store.inWatchGroup(owner, p) &&
              (p['resource_uid'] == resource ||
                  p['kind'] == WatchRecordSync._clearAll ||
                  p['resource_uid'] == null && locals.contains(p['local_id'])),
        )
        .toList()
      ..sort((a, b) => (a['created'] as int).compareTo(b['created'] as int));
  }

  void saveConfiguration(
    String document,
    Map<String, dynamic> patch, {
    bool resolve = false,
  }) {
    _stageConfig(document, patch, resolve: resolve, latestOnly: true);
    _notifyDataChanged();
    _scheduleDataSync();
  }

  Map<String, dynamic>? beginLocalPlayback(String local, String localSession) {
    final owner = accountId;
    if (_closed || owner == null) return null;
    final binding = resourceBinding(local), session = SyncStore.newId();
    final resource = binding?['resource_uid'] as String?;
    final baseline = resource == null
        ? null
        : store.get(owner, 'progress', resource);
    final state = {
      'owner': owner,
      'local_id': local,
      'local_session': localSession,
      'resource_uid': resource,
      'session_id': session,
      'playback_epoch': null,
      'report_epoch': null,
      'pending_online': false,
      'seq': 0,
      'closed': false,
      'runtime_id': _runtime,
      'active_at': DateTime.now().millisecondsSinceEpoch,
      'created': DateTime.now().microsecondsSinceEpoch,
    };
    store.transaction(() {
      store.put(owner, 'active', local, state);
      store.put(owner, 'session', session, state);
      if (resource != null) {
        final startId = SyncStore.newId();
        final dependencies = _pendingActions(owner, resource);
        if (dependencies.isNotEmpty)
          store.put(owner, 'playback_dependency', startId, {
            'operation_id': dependencies.last['id'],
          });
        store.enqueue(owner, '/playback/$resource/start', {
          'mutation_id': startId,
          'session_id': session,
          'base_version': baseline?['version'] ?? 0,
          'offline': true,
        });
      }
    });
    if (resource != null) {
      final start = store
          .pending(owner)
          .where(
            (r) =>
                (jsonDecode(r['body'] as String) as Map)['session_id'] ==
                session,
          )
          .last;
      _captureClock(
        owner,
        start['id'] as String,
        DateTime.now().millisecondsSinceEpoch,
      );
    }
    _scheduleDataSync();
    // The player already read its device checkpoint; cached remote state cannot
    // displace a local checkpoint before those edits have reached the server.
    return resource == null || _hasLocalCheckpoint(owner, local, resource)
        ? null
        : baseline;
  }

  void sampleLocalPlayback(
    String local,
    String localSession,
    int position,
    int duration, {
    String? event,
    bool completed = false,
  }) {
    _sample(
      local,
      localSession,
      position,
      duration,
      event: event,
      completed: completed,
      flush: false,
    );
    _scheduleDataSync();
  }

  void saveLocalSubtitleRule(
    String local,
    Map<String, dynamic> rule, {
    bool onlyResource = false,
  }) {
    final owner = accountId;
    if (_closed || owner == null) return;
    store.put(owner, 'subtitle_edit', local, {
      'local_id': local,
      'rule': rule,
      'clock_id': SyncStore.newId(),
      'local_time': DateTime.now().millisecondsSinceEpoch,
      'only_resource': onlyResource,
    });
    final edit = store.get(owner, 'subtitle_edit', local)!;
    _captureClock(owner, edit['clock_id'] as String, edit['local_time'] as int);
    _notifyDataChanged();
    _scheduleDataSync();
  }

  Map<String, dynamic>? localSubtitleRule(String local) {
    final owner = accountId;
    final edit = owner == null
        ? null
        : store.get(owner, 'subtitle_edit', local);
    return edit == null
        ? subtitleRule(local)
        : Map<String, dynamic>.from(edit['rule'] as Map);
  }

  void queueReplacement(String local) {
    final owner = accountId;
    if (owner == null) throw StateError('space_required');
    if (library.select('SELECT id FROM resources WHERE id=?', [
      local,
    ]).isEmpty) {
      throw StateError('resource_not_found');
    }
    final key = 'replace:$local';
    store.put(
      owner,
      'replacement',
      key,
      store.get(owner, 'replacement', key) ??
          {'local_id': local, 'generation': SyncStore.newId()},
    );
    _notifyDataChanged();
    _scheduleDataSync();
  }

  List<Map<String, dynamic>> localHistory(String resource) {
    final owner = accountId;
    if (owner == null) return [];
    return store
        .all(owner, 'checkpoint')
        .where(
          (p) => p['resource_uid'] == resource && store.inWatchGroup(owner, p),
        )
        .toList()
      ..sort(
        (a, b) => ((b['playback_epoch'] as int?) ?? 0).compareTo(
          (a['playback_epoch'] as int?) ?? 0,
        ),
      );
  }

  Map<String, dynamic> localProgress(String resource) {
    final owner = accountId;
    if (owner != null) {
      final pending = _pendingActions(owner, resource);
      if (pending.isNotEmpty) {
        final known = store.get(owner, 'progress', resource);
        return {
          ...Map<String, dynamic>.from(pending.last['current'] as Map),
          'resource_uid': resource,
          if (pending.last['kind'] == WatchRecordSync._clearAll) ...{
            'version': known?['version'] ?? 0,
            'duration_ms': known?['duration_ms'] ?? 0,
          },
        };
      }
      for (final mapping in store.bindingsFor(owner, resource)) {
        final local = mapping['local_id'] as String;
        if (!_recordHeld(owner, local) &&
            !_hasLocalCheckpoint(owner, local, resource))
          continue;
        final checkpoint = library.select(
          'SELECT * FROM account_progress WHERE account_id=? AND resource_id=?',
          [progressOwner(owner), local],
        ).firstOrNull;
        if (checkpoint != null) {
          return {
            ...?store.get(owner, 'progress', resource),
            'resource_uid': resource,
            'version': store.get(owner, 'progress', resource)?['version'] ?? 0,
            'position_ms': checkpoint['position'],
            'duration_ms': checkpoint['duration'],
            'completed': checkpoint['completed'] == 1,
            'session_id': checkpoint['session'],
          };
        }
      }
      final cached =
          store.get(owner, 'progress_local', resource) ??
          store.get(owner, 'progress', resource);
      if (cached != null) return cached;
    }
    return {
      'resource_uid': resource,
      'version': 0,
      'position_ms': 0,
      'duration_ms': 0,
      'completed': false,
    };
  }

  void saveLocalState(String local, String state) {
    if (!{'watched', 'unwatched', 'clear'}.contains(state))
      throw ArgumentError.value(state);
    final owner = accountId;
    if (owner == null) throw StateError('space_required');
    final resource = resourceBinding(local)?['resource_uid'] as String?;
    final checkpoint = library.select(
      'SELECT * FROM account_progress WHERE account_id=? AND resource_id=?',
      [progressOwner(owner), local],
    ).firstOrNull;
    final current = resource == null
        ? <String, dynamic>{
            'version': 0,
            'position_ms': checkpoint?['position'] ?? 0,
            'duration_ms': checkpoint?['duration'] ?? 0,
            'completed': checkpoint?['completed'] == 1,
          }
        : localProgress(resource);
    final desired = {
      ...current,
      'position_ms': state == 'watched' ? current['duration_ms'] : 0,
      'completed': state == 'watched',
    };
    _saveLocalAction(owner, 'state', resource, local, {
      'state': state,
    }, desired);
  }

  void restoreLocal(String resource, String checkpoint, int baseVersion) {
    final owner = accountId;
    if (owner == null) throw StateError('space_required');
    final point = store.get(owner, 'checkpoint', checkpoint);
    if (point == null ||
        point['resource_uid'] != resource ||
        !store.inWatchGroup(owner, point))
      throw StateError('checkpoint_not_cached');
    _saveLocalAction(
      owner,
      'restore',
      resource,
      null,
      {'checkpoint_id': checkpoint, 'base_version': baseVersion},
      {...localProgress(resource), ...point},
    );
  }

  void acceptLocalCandidate(Map<String, dynamic> candidate, int baseVersion) {
    final owner = accountId;
    if (owner == null) throw StateError('space_required');
    if (!store.inWatchGroup(owner, candidate))
      throw StateError('watch_group_changed');
    final resource = candidate['resource_uid'] as String;
    _saveLocalAction(
      owner,
      'resume',
      resource,
      null,
      {
        'base_version': baseVersion,
        'source_session_id': candidate['session_id'],
        'source_seq': candidate['seq'],
      },
      {...localProgress(resource), ...candidate},
    );
    store.remove(owner, 'candidate', candidate['session_id'] as String);
  }

  void _saveLocalAction(
    String owner,
    String kind,
    String? resource,
    String? local,
    Map<String, dynamic> fields,
    Map<String, dynamic> desired, {
    int? time,
  }) {
    final id = SyncStore.newId(), session = SyncStore.newId();
    final localTime = time ?? DateTime.now().millisecondsSinceEpoch;
    final order = _nextDataOrder(owner);
    final predecessors =
        store
            .all(owner, 'data_operation')
            .where(
              (p) => resource != null
                  ? p['resource_uid'] == resource &&
                        store.inWatchGroup(owner, p)
                  : p['local_id'] == local && store.inWatchGroup(owner, p),
            )
            .toList()
          ..sort(
            (a, b) => (a['created'] as int).compareTo(b['created'] as int),
          );
    final earlierPlayback = resource == null
        ? <Row>[]
        : store
              .pending(owner)
              .where(
                (r) =>
                    (r['path'] as String).startsWith('/playback/$resource/') &&
                    store.inWatchGroup(
                      owner,
                      jsonDecode(r['body'] as String) as Map,
                    ),
              )
              .toList();
    final predecessor =
        earlierPlayback.isNotEmpty &&
            (predecessors.isEmpty ||
                (earlierPlayback.last['created'] as int) >
                    (predecessors.last['created'] as int))
        ? earlierPlayback.last['id']
        : predecessors.isEmpty
        ? null
        : predecessors.last['id'];
    final current = {
      ...desired,
      'watch_group_id': store.watchGroup(owner),
      if (resource != null) 'resource_uid': resource,
      'session_id': session,
      'version': resource == null ? 0 : localProgress(resource)['version'],
    };
    store.transaction(() {
      store.put(owner, 'data_operation', id, {
        'id': id,
        'kind': kind,
        'resource_uid': resource,
        'local_id': local,
        'created': order,
        'current': current,
        if (predecessor != null) 'predecessor': predecessor,
        'body': {
          'watch_group_id': store.watchGroup(owner),
          'mutation_id': id,
          'session_id': session,
          'base_version': current['version'],
          ...fields,
        },
      });
      if (kind == 'resume')
        store.remove(owner, 'candidate', fields['source_session_id'] as String);
      if (resource != null) {
        store.put(owner, 'progress_local', resource, current);
      }
    });
    if (resource != null) _applyLocalProgressAction(owner, current);
    if (resource == null && local != null) {
      _queueLibrary(
        '''INSERT INTO account_progress(account_id,resource_id,session,position,duration,updated_at,completed)
        VALUES (?,?,?,?,?,?,?) ON CONFLICT(account_id,resource_id) DO UPDATE SET
        session=excluded.session,position=excluded.position,duration=excluded.duration,updated_at=excluded.updated_at,completed=excluded.completed''',
        [
          progressOwner(owner),
          local,
          session,
          current['position_ms'],
          current['duration_ms'],
          DateTime.now().millisecondsSinceEpoch,
          current['completed'] == true ? 1 : 0,
        ],
      );
    }
    _captureClock(owner, id, localTime);
    _notifyDataChanged();
    _scheduleDataSync();
  }

  int _nextDataOrder(String owner) {
    final previous = store
        .all(owner, 'data_operation')
        .fold<int>(
          0,
          (v, row) => (row['created'] as int) > v ? row['created'] as int : v,
        );
    final now = DateTime.now().microsecondsSinceEpoch;
    return now > previous ? now : previous + 1;
  }

  void queueProgressImport() {
    final owner = accountId;
    if (owner == null) throw StateError('space_required');
    final rows = library.select(
      '''SELECT r.id,a.position,a.duration,a.completed
      FROM resources r JOIN account_progress a ON a.resource_id=r.id AND a.account_id=?
      WHERE a.duration>0''',
      [progressOwner(owner)],
    );
    store.transaction(() {
      for (final row in rows) {
        final local = row['id'] as String;
        if (store.get(owner, 'imported', local) != null ||
            store.get(owner, 'import_pending', local) != null)
          continue;
        store.put(owner, 'import_pending', local, {
          'local_id': local,
          'session_id': SyncStore.newId(),
          'clock_id': SyncStore.newId(),
          'local_time': DateTime.now().millisecondsSinceEpoch,
          'created': DateTime.now().microsecondsSinceEpoch,
          'position_ms': row['position'],
          'duration_ms': row['duration'],
          'completed': row['completed'] == 1,
        });
      }
    });
    for (final pending in store.all(owner, 'import_pending')) {
      final id = pending['clock_id'] as String?;
      if (id != null) _captureClock(owner, id, pending['local_time'] as int);
    }
    _notifyDataChanged();
    _scheduleDataSync();
  }
}
