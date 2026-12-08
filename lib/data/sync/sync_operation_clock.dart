part of 'sync_service.dart';

extension _OperationClocks on AccountSyncService {
  void _captureClock(
    String owner,
    String id,
    int localTime, {
    bool online = true,
  }) {
    if (store.get(owner, 'operation_clock', id) != null) return;
    store.put(owner, 'operation_clock', id, {
      'id': id,
      'time': localTime,
      'source': 'local',
      'local_time': localTime,
    });
    // This probe belongs to the original edit. Persisted/restarted work never
    // requests a fresh clock merely because connectivity has returned.
    if (!online || !enabled || _closed) return;
    final pending = Completer<void>();
    _clockRequests[(owner, id)] = pending.future;
    Timer.run(() async {
      try {
        if (_closed ||
            accountId != owner ||
            _discardClockResults.contains((owner, id)))
          return;
        final result = await request(
          owner,
          '/clock',
          body: {'mutation_id': 'clock_$id', 'operation_id': id},
        ).timeout(const Duration(seconds: 2));
        final stamp = result['write_clock'];
        if (stamp is Map &&
            stamp['id'] == id &&
            stamp['time'] is int &&
            stamp['source'] == 'server') {
          checkAccount(owner);
          if (_discardClockResults.contains((owner, id))) return;
          store.put(owner, 'operation_clock', id, {
            ...Map<String, dynamic>.from(stamp),
            'local_time': localTime,
          });
        }
      } catch (error) {
        if (!_closed &&
            accountId == owner &&
            !_discardClockResults.contains((owner, id)) &&
            error is RelayApiException &&
            error.status >= 500) {
          // The server was reachable but its clock service failed. The data
          // transaction may supply server time atomically, after replay lookup.
          store.put(owner, 'operation_clock', id, {
            'id': id,
            'time': localTime,
            'source': 'prefer_server',
            'local_time': localTime,
          });
        }
        // The immutable local fallback was committed before starting the probe.
      } finally {
        unawaited(_clockRequests.remove((owner, id)));
        _discardClockResults.remove((owner, id));
        pending.complete();
      }
    });
  }

  // A clear/restore/resume is later than playback already in this outbox.
  // A delayed probe for that older edit must retain its captured local clock,
  // rather than acquiring a new server timestamp after the explicit action.
  void _fencePendingPlaybackClocks(String owner, String resource) {
    for (final row in store.pending(owner)) {
      if (!(row['path'] as String).startsWith('/playback/$resource/')) continue;
      final body = jsonDecode(row['body'] as String) as Map;
      final stamp = body['write_clock'];
      final id = stamp is Map
          ? stamp['id'] as String
          : store.get(
                      owner,
                      'operation_clock_alias',
                      body['mutation_id'] as String,
                    )?['id']
                    as String? ??
                body['mutation_id'] as String;
      if (_clockRequests.containsKey((owner, id))) {
        _discardClockResults.add((owner, id));
      }
    }
  }

  void _collectOperationClocks(String owner) {
    final keep = <String>{};
    for (final row in store.pending(owner)) {
      final body = jsonDecode(row['body'] as String) as Map;
      keep.add(body['mutation_id'] as String);
      final stamp = body['write_clock'];
      if (stamp is Map) keep.add(stamp['id'] as String);
    }
    for (final kind in [
      'proposal',
      'data_operation',
      'subtitle_edit',
      'import_pending',
      'operation_clock_alias',
    ]) {
      for (final value in store.all(owner, kind)) {
        final body = value['body'];
        for (final id in [
          value['clock_id'],
          value['operation_id'],
          body is Map ? body['mutation_id'] : null,
          body is Map && body['write_clock'] is Map
              ? body['write_clock']['id']
              : null,
          kind == 'operation_clock_alias' ? value['id'] : null,
        ]) {
          if (id is String) keep.add(id);
        }
      }
    }
    keep.addAll(
      library
          .select('SELECT operation_id FROM scan_clocks')
          .map((r) => r['operation_id'] as String),
    );
    for (final row in configuration.select(
      "SELECT value_json FROM settings WHERE namespace='source_edit_clocks'",
    )) {
      final value = jsonDecode(row['value_json'] as String);
      if (value is Map && value['id'] is String)
        keep.add(value['id'] as String);
    }
    keep.addAll(
      _clockRequests.keys.where((key) => key.$1 == owner).map((key) => key.$2),
    );
    for (final value in store.all(owner, 'operation_clock')) {
      if (!keep.contains(value['id']))
        store.remove(owner, 'operation_clock', value['id'] as String);
    }
  }

  Future<Map<String, dynamic>> _clockedBody(
    String owner,
    Map<String, dynamic> body, {
    int? created,
    String? clockId,
  }) async {
    if (body['write_clock'] is Map) return body;
    final id =
        clockId ??
        store.get(
              owner,
              'operation_clock_alias',
              body['mutation_id'] as String,
            )?['id']
            as String? ??
        body['mutation_id'] as String;
    await _clockRequests[(owner, id)];
    checkAccount(owner);
    final stamp =
        store.get(owner, 'operation_clock', id) ??
        {
          'id': id,
          'time': created == null ? 0 : created ~/ 1000,
          'source': 'local',
        };
    return {
      ...body,
      'write_clock': {
        'id': stamp['id'],
        'time': stamp['time'],
        'source': stamp['source'],
      },
    };
  }
}
