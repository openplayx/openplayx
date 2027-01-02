part of 'sync_service.dart';

/// Deleting watch records of this device's watch group: one title, or all.
/// Saved locally first like every other Space command; the server then also
/// drops the history points, for every device of the group.
extension WatchRecordSync on AccountSyncService {
  static const _clearAll = 'clear_all';

  /// Deletes what the Space knows about the shared resource of [local], as of
  /// [time] (the moment the viewer chose to delete it).
  void deleteLocalRecord(String local, int time) {
    final owner = accountId;
    if (_closed || owner == null) return;
    final resource = resourceBinding(local)?['resource_uid'] as String?;
    final current = resource == null
        ? const <String, dynamic>{'duration_ms': 0}
        : localProgress(resource);
    _saveLocalAction(
      owner,
      'delete',
      resource,
      local,
      const <String, dynamic>{},
      {
        ...current,
        'position_ms': 0,
        'completed': false,
        'reset': 'delete',
        'updated_at': DateTime.fromMillisecondsSinceEpoch(
          time,
          isUtc: true,
        ).toIso8601String(),
      },
      time: time,
    );
    if (resource != null) {
      _forgetHistory(owner, resource);
      for (final candidate in store.all(owner, 'candidate')) {
        if (candidate['resource_uid'] == resource &&
            store.inWatchGroup(owner, candidate)) {
          store.remove(owner, 'candidate', candidate['session_id'] as String);
        }
      }
    }
  }

  /// Deletes every record of the watch group as of [time]. One operation
  /// covers all resources, also those this device has not seen.
  void clearLocalRecords(int time) {
    final owner = accountId;
    if (_closed || owner == null) return;
    final id = SyncStore.newId(), group = store.watchGroup(owner);
    store.transaction(() {
      store.put(owner, 'data_operation', id, {
        'id': id,
        'kind': _clearAll,
        'resource_uid': null,
        'local_id': null,
        'created': _nextDataOrder(owner),
        'current': {
          'watch_group_id': group,
          'position_ms': 0,
          'duration_ms': 0,
          'completed': false,
          'reset': 'delete',
          'version': 0,
        },
        'body': {'watch_group_id': group, 'mutation_id': id},
      });
      // Records not uploaded yet have nothing left to say. Playback already
      // queued for a resource still goes first and is then cleared with it.
      configuration.execute(
        "DELETE FROM account_sync WHERE account=? AND COALESCE(json_extract(data,'\$.watch_group_id'),'default')=? AND "
        "(kind IN ('progress_local','local_checkpoint','unmapped_sample','import_pending','candidate','checkpoint') "
        "OR kind='data_operation' AND json_extract(data,'\$.resource_uid') IS NULL AND json_extract(data,'\$.kind')<>?)",
        [owner, group, _clearAll],
      );
    });
    store.revision++;
    _captureClock(owner, id, time);
    _notifyDataChanged();
    _scheduleDataSync();
  }

  void _forgetHistory(String owner, String resource, {Set<String>? keep}) {
    for (final point in store.all(owner, 'checkpoint')) {
      final id = point['checkpoint_id'];
      if (point['resource_uid'] == resource &&
          store.inWatchGroup(owner, point) &&
          id is String &&
          !(keep?.contains(id) ?? false)) {
        store.remove(owner, 'checkpoint', id);
      }
    }
  }

  /// Every page repeats the clock of the deletion, so an interrupted upload
  /// starts over without touching what was watched since.
  Future<void> _uploadClear(
    String owner,
    Map<String, dynamic> operation,
  ) async {
    final id = operation['id'] as String;
    await flush(owner, playbackOnly: true);
    final body = await _clockedBody(owner, {
      ...Map<String, dynamic>.from(operation['body'] as Map),
    }, created: operation['created'] as int);
    store.put(owner, 'data_operation', id, {...operation, 'body': body});
    final changed = <Map<String, dynamic>>[];
    String? cursor;
    do {
      final result = await request(
        owner,
        '/playback/clear',
        body: {
          ...body,
          if (cursor != null) ...{
            'mutation_id': SyncStore.newId(),
            'cursor': cursor,
          },
        },
      );
      checkAccount(owner);
      changed.addAll(
        (result['items'] as List).map(
          (v) => Map<String, dynamic>.from(v as Map),
        ),
      );
      cursor = result['next_cursor'] as String?;
    } while (cursor != null);
    store.transaction(() {
      store.remove(owner, 'data_operation', id);
      // Changes pulled meanwhile waited behind this operation.
      for (final current in [
        ...changed,
        ...store
            .all(owner, 'progress_remote')
            .where((v) => store.inWatchGroup(owner, v)),
      ]) {
        cacheProgress(owner, current);
      }
    });
  }

  /// A deletion that can still be undone: the Space does not know about it,
  /// so what it reports must not bring the record back.
  bool _recordHeld(String owner, String local) =>
      WatchRecordStore(configuration).held(progressOwner(owner), local);
}
