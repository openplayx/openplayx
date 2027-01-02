import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/data/configuration/watch_record_store.dart';
import 'package:openplayx/data/sync/sync_routes.dart';
import 'package:openplayx/data/sync/sync_service.dart';
import 'package:sqlite3/sqlite3.dart';

import 'account_sync_test.dart' show progress, resource, setup;

typedef _Harness = ({
  Database configuration,
  Database library,
  AccountSyncService sync,
});

void main() {
  /// Answers like the server; [writes] gets what it was sent.
  ({_Harness h, List<(String, Map<String, dynamic>)> writes}) start({
    List<Map<String, dynamic>> Function()? changes,
  }) {
    final writes = <(String, Map<String, dynamic>)>[];
    var page = 0;
    final h = setup((request) async {
      final path = request.url.path;
      if (request.method == 'POST' && path.contains('/playback/')) {
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        writes.add((path.split('/').last, body));
        final gone = {
          ...progress(version: 5, epoch: 2),
          'session_id': null,
          'history_cleared': body['writeClock'],
        };
        return http.Response(
          jsonEncode(
            path.endsWith('/clear')
                ? {
                    'items': page == 0 ? <Object>[] : [gone],
                    'nextCursor': page++ == 0 ? 'next' : null,
                  }
                : {'applied': true, 'current': gone},
          ),
          200,
        );
      }
      if (path.endsWith('/changes')) {
        return http.Response(
          jsonEncode({
            'items': [
              for (final data in changes?.call() ?? const [])
                {'kind': 'progress', 'id': resource, 'data': data},
            ],
            'cursor': 1,
            'until': 1,
            'hasMore': false,
          }),
          200,
        );
      }
      return http.Response('{"items":[]}', 200);
    });
    h.library.execute('INSERT INTO media VALUES (?,?)', ['m', 'Movie']);
    h.library.execute(
      'INSERT INTO resources(id,media_id,source,item,name) VALUES (?,?,?,?,?)',
      ['local', 'm', 'nas', 'movie', 'Movie'],
    );
    h.sync.store.put('a', 'resource_binding', 'local', {
      'local_id': 'local',
      'media_id': 'm',
      'resource_uid': resource,
    });
    h.sync.cacheProgress('a', progress(version: 1, position: 9000));
    h.sync.store.put('a', 'checkpoint', 'point', {
      ...progress(position: 2000),
      'checkpoint_id': 'point',
      'seq': 1,
    });
    return (h: h, writes: writes);
  }

  Object? position(_Harness h) => h.library
      .select("SELECT position FROM account_progress WHERE resource_id='local'")
      .single['position'];

  test('the clear route is not a resource', () {
    expect(SyncRoutes.data('/playback/clear'), '/v1/data/playback/clear');
    expect(
      SyncRoutes.data('/playback/id/delete'),
      '/v1/data/playback/resources/id/delete',
    );
  });

  test('a deletion takes the history along and keeps its own time', () async {
    final (:h, :writes) = start();
    h.sync.deleteLocalRecord('local', 1234);
    expect(h.sync.localProgress(resource)['position_ms'], 0);
    expect(h.sync.localHistory(resource), isEmpty);
    expect(position(h), 0);
    // An older state still on its way does not count.
    h.sync.cacheProgress('a', progress(version: 2, position: 9500));
    expect(position(h), 0);

    await h.sync.synchronize();
    final (path, body) = writes.single;
    expect(path, 'delete');
    expect((body['writeClock'] as Map)['time'], 1234);
    expect(h.sync.store.all('a', 'data_operation'), isEmpty);
    expect(h.sync.localProgress(resource)['version'], 5);
    expect(position(h), 0);
  });

  test('clearing covers titles this device has not seen', () async {
    final (:h, :writes) = start();
    h.sync.store.put('a', 'unmapped_sample', 's:1', {
      'local_id': 'other',
      'session_id': 's',
    });
    h.sync.clearLocalRecords(1234);
    expect(h.sync.localHistory(resource), isEmpty);
    expect(h.sync.localProgress(resource)['position_ms'], 0);
    expect(h.sync.localProgress(resource)['version'], 1);
    expect(h.sync.localProgress('elsewhere')['position_ms'], 0);
    expect(h.sync.store.all('a', 'unmapped_sample'), isEmpty);
    await h.sync.synchronize();
    expect(writes.map((w) => w.$1), ['clear', 'clear']);
    expect(writes[0].$2['writeClock'], writes[1].$2['writeClock']);
    expect(writes[0].$2['mutationId'], isNot(writes[1].$2['mutationId']));
    expect(writes[1].$2['cursor'], 'next');
    expect(h.sync.store.all('a', 'data_operation'), isEmpty);
    expect(h.sync.localProgress(resource)['version'], 5);
  });

  test('what another device watched after a clearing stays', () async {
    final (:h, :writes) = start(
      changes: () => [progress(version: 9, position: 7000, epoch: 3)],
    );
    h.sync.clearLocalRecords(1234);
    await h.sync.synchronize();
    expect(writes, hasLength(2));
    expect(h.sync.localProgress(resource)['position_ms'], 7000);
    expect(position(h), 7000);
  });

  test('the Space does not bring back what can still be undone', () {
    final (:h, writes: _) = start();
    WatchRecordStore(h.configuration).hold(
      h.sync.progressOwner('a'),
      const HeldRecord(
        resource: 'local',
        deletion: 'd',
        deletedAt: 1,
        due: 2,
        session: 'reset-d',
        before: {},
      ),
    );
    h.library.execute('UPDATE account_progress SET position=0');
    h.sync.cacheProgress('a', progress(version: 2, position: 9500));
    expect(position(h), 0);
    expect(h.sync.localProgress(resource)['position_ms'], 0);
  });
}
