part of 'sync_service.dart';

/// Background-only transport for durable local data commands.
extension _SpaceDataUpload on AccountSyncService {
  void _scheduleDataSync() {
    _dataRevision++;
    if (_closed || !enabled || _dataSyncTimer != null) return;
    _dataSyncTimer = Timer(const Duration(milliseconds: 100), () async {
      _dataSyncTimer = null;
      final revision = _dataRevision;
      await synchronize();
      if (!_closed && revision != _dataRevision) _scheduleDataSync();
    });
  }

  Future<void> _uploadConfigurations(String owner) async {
    final documents = store
        .all(owner, 'proposal')
        .map((p) => p['document'] as String)
        .toSet();
    for (final document in documents) {
      checkAccount(owner);
      await retryConfig(document);
    }
  }

  List<Map<String, dynamic>> _orderedData(String owner) =>
      store.all(owner, 'data_operation')
        ..sort((a, b) => (a['created'] as int).compareTo(b['created'] as int));

  Future<void> _uploadDeferredData(String owner) async {
    for (final entry in store.all(owner, 'replacement')) {
      checkAccount(owner);
      final local = (entry['local_id'] as String?) ?? '';
      if (local.isEmpty) continue;
      final row = library.select('SELECT * FROM resources WHERE id=?', [
        local,
      ]).firstOrNull;
      if (row == null) continue;
      final binding = store.get(
        owner,
        'source_binding',
        row['source'] as String,
      );
      if (binding == null) continue;
      await registerResource(
        owner,
        binding,
        row,
        generation: entry['generation'] as String,
        bindLocal: true,
      );
      store.remove(owner, 'replacement', 'replace:$local');
    }
    for (final edit in store.all(owner, 'subtitle_edit')) {
      final local = edit['local_id'] as String;
      if (resourceBinding(local) == null) continue;
      await ensureSeries(local);
      checkAccount(owner);
      // A later local edit must survive a slow series lookup.
      if (_canonical(store.get(owner, 'subtitle_edit', local)) !=
          _canonical(edit))
        continue;
      final binding = resourceBinding(local)!;
      final document = edit['only_resource'] == true
          ? null
          : seriesDocument(local);
      _stageConfig(
        document ?? 'subtitle:resource:${binding['resource_uid']}',
        Map<String, dynamic>.from(edit['rule'] as Map),
        latestOnly: true,
        occurredAt: edit['local_time'] as int?,
        clockId: edit['clock_id'] as String?,
      );
      store.remove(owner, 'subtitle_edit', local);
    }
    for (final operation in _orderedData(owner)) {
      checkAccount(owner);
      if (operation['kind'] == WatchRecordSync._clearAll) {
        await _uploadClear(owner, operation);
        continue;
      }
      final id = operation['id'] as String;
      var resource = operation['resource_uid'] as String?;
      if (resource == null) {
        final local = operation['local_id'] as String?;
        resource = local == null
            ? null
            : resourceBinding(local)?['resource_uid'] as String?;
        if (resource == null) continue;
        store.put(owner, 'data_operation', id, {
          ...operation,
          'resource_uid': resource,
        });
      }
      // Drain earlier playback checkpoints; later ones remain behind this action.
      await flush(owner, playbackOnly: true);
      var body = await _clockedBody(owner, {
        'watch_group_id': operation['watch_group_id'] ?? 'default',
        ...Map<String, dynamic>.from(operation['body'] as Map),
      }, created: operation['created'] as int);
      store.put(owner, 'data_operation', id, {
        ...operation,
        'resource_uid': resource,
        'body': body,
        'conflict': false,
      });
      // Earlier queued actions on the same resource are this device's own
      // predecessor. Rebase only after that predecessor was acknowledged.
      final predecessor = operation['predecessor'] as String?;
      final ack = predecessor == null
          ? null
          : store.get(owner, 'data_ack', predecessor);
      if (ack != null) {
        body = {...body, 'base_version': ack['version']};
        store.put(owner, 'data_operation', id, {
          ...operation,
          'resource_uid': resource,
          'body': body,
        });
      }
      try {
        final result = await request(
          owner,
          '/playback/$resource/${operation['kind']}',
          body: body,
        );
        final current = Map<String, dynamic>.from(result['current'] as Map);
        store.transaction(() {
          store.remove(owner, 'data_operation', id);
          store.put(owner, 'data_ack', id, {
            'id': id,
            'version': current['version'],
          });
          store.put(owner, 'progress_remote', resource!, current);
          if (!store.inWatchGroup(owner, current)) {
            store.remove(
              owner,
              'progress_local',
              resource,
              watchGroup: current['watch_group_id'] as String?,
            );
            cacheProgress(owner, current);
            return;
          }
          final remaining = _pendingActions(owner, resource);
          if (remaining.isEmpty) {
            store.remove(owner, 'progress_local', resource);
            cacheProgress(owner, current, localAction: true);
          } else {
            final desired = Map<String, dynamic>.from(
              remaining.last['current'] as Map,
            );
            store.put(owner, 'progress_local', resource, {
              ...desired,
              'resource_uid': resource,
            });
          }
        });
      } on RelayApiException {
        rethrow;
      }
    }
    await flush(owner, playbackOnly: true);
    // Retain acknowledgements only while a queued successor references them.
    configuration.execute(
      "DELETE FROM account_sync WHERE account=? AND kind='data_ack' AND id NOT IN "
      "(SELECT json_extract(data,'\$.predecessor') FROM account_sync WHERE account=? AND kind='data_operation' "
      "AND json_extract(data,'\$.predecessor') IS NOT NULL UNION SELECT json_extract(data,'\$.operation_id') FROM account_sync WHERE account=? AND kind='playback_dependency')",
      [owner, owner, owner],
    );
  }

  void _materializeImports(String owner) {
    for (final row in store.all(owner, 'import_pending')) {
      final local = row['local_id'] as String;
      final binding = store.get(owner, 'resource_binding', local);
      if (binding == null) continue;
      final resource = binding['resource_uid'] as String,
          session = row['session_id'] as String;
      store.transaction(() {
        final startId = SyncStore.newId(), reportId = SyncStore.newId();
        final clockId = row['clock_id'] as String?;
        if (clockId != null) {
          store.put(owner, 'operation_clock_alias', startId, {'id': clockId});
          store.put(owner, 'operation_clock_alias', reportId, {'id': clockId});
        }
        store.enqueue(owner, '/playback/$resource/start', {
          'mutation_id': startId,
          'watch_group_id': row['watch_group_id'] ?? 'default',
          'session_id': session,
          'base_version': 0,
          'offline': true,
        }, created: row['created'] as int?);
        store.enqueue(
          owner,
          '/playback/$resource/report',
          {
            'mutation_id': reportId,
            'watch_group_id': row['watch_group_id'] ?? 'default',
            'session_id': session,
            'playback_epoch': null,
            'seq': 1,
            'position_ms': row['position_ms'],
            'duration_ms': row['duration_ms'],
            'completed': row['completed'],
            'event': 'exit',
            'checkpoint_id': SyncStore.newId(),
          },
          created: row['created'] == null ? null : (row['created'] as int) + 1,
        );
        store.put(owner, 'imported', local, {
          'session_id': session,
          'watch_group_id': row['watch_group_id'] ?? 'default',
        });
        store.remove(
          owner,
          'import_pending',
          local,
          watchGroup: row['watch_group_id'] as String? ?? 'default',
        );
      });
    }
  }
}
