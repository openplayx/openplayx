import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/library/library_repository.dart';
import 'package:openplayx/data/sync/sync_service.dart';

import 'account_sync_test.dart' show setup, progress, resource;

void main() {
  test('group changes isolate cached progress and preserve legacy records', () {
    final h = setup((_) async => http.Response('{}', 503));
    h.sync.cacheProgress('a', progress(version: 8, position: 60000));
    h.sync.store.put('a', 'meta', 'device', {'watch_group_id': 'mom'});
    expect(h.sync.localProgress(resource)['position_ms'], 0);
    h.sync.cacheProgress('a', {
      ...progress(version: 1, position: 10000),
      'watch_group_id': 'mom',
    });
    expect(h.sync.localProgress(resource)['position_ms'], 10000);
    h.sync.cacheProgress('a', progress(version: 9, position: 70000));
    h.sync.cacheProgress('a', progress(version: 3, position: 20000));
    expect(h.sync.localProgress(resource)['position_ms'], 10000);
    h.sync.store.put('a', 'meta', 'device', {'watch_group_id': 'default'});
    expect(h.sync.localProgress(resource)['position_ms'], 70000);
  });

  test(
    'player and projection partitions stay separate after a group change',
    () {
      final h = setup((_) async => http.Response('{}', 503));
      final repo = LibraryRepository(h.library, configuration: h.configuration);
      repo.beginSession('local', 'original-session', 1);
      repo.saveProgress(3000, 10000, 2, 0, 'local', 'original-session');
      h.sync.store.put('a', 'meta', 'device', {'watch_group_id': 'mom'});
      expect(repo.checkpoint('local'), isEmpty);
      repo.beginSession('local', 'mom-session', 3);
      repo.saveProgress(7000, 10000, 4, 0, 'local', 'mom-session');
      repo.saveProgress(4000, 10000, 5, 0, 'local', 'original-session');
      expect(repo.checkpoint('local').single['position'], 7000);
      expect(
        ConfigurationDatabase.progressOwner(h.configuration),
        'a:watch:mom',
      );
      h.sync.store.put('a', 'meta', 'device', {'watch_group_id': 'default'});
      expect(repo.checkpoint('local').single['position'], 4000);
    },
  );

  test(
    'queued offline playback and deferred state keep their original group',
    () {
      final h = setup((_) async => http.Response('{}', 503));
      final store = h.sync.store;
      store.put('a', 'meta', 'device', {'watch_group_id': 'mom'});
      store.put('a', 'resource_binding', 'local', {
        'local_id': 'local',
        'resource_uid': resource,
      });
      h.sync.beginLocalPlayback('local', 'player-session');
      h.sync.sampleLocalPlayback('local', 'player-session', 4000, 10000);
      h.sync.saveLocalState('local', 'watched');
      store.put('a', 'meta', 'device', {'watch_group_id': 'default'});
      expect(h.sync.localProgress(resource)['completed'], false);
      final writes = store
          .pending('a')
          .map((r) => jsonDecode(r['body'] as String) as Map)
          .toList();
      expect(writes, isNotEmpty);
      expect(writes.every((b) => b['watch_group_id'] == 'mom'), true);
      expect(
        store.all('a', 'data_operation').single['body']['watch_group_id'],
        'mom',
      );
    },
  );

  test('old cache restores cannot copy another group’s checkpoint', () {
    final h = setup((_) async => http.Response('{}', 503));
    h.sync.store.put('a', 'checkpoint', 'old', {
      ...progress(position: 45000),
      'watch_group_id': 'default',
    });
    h.sync.store.put('a', 'meta', 'device', {'watch_group_id': 'mom'});
    expect(h.sync.localHistory(resource), isEmpty);
    expect(() => h.sync.restoreLocal(resource, 'old', 0), throwsStateError);
  });
  test(
    'legacy offline queues remain in the default group after reassignment',
    () async {
      final bodies = <Map<String, dynamic>>[];
      final h = setup((request) async {
        bodies.add(jsonDecode(request.body) as Map<String, dynamic>);
        return http.Response('{}', 200);
      });
      h.configuration.execute(
        'INSERT INTO account_sync_outbox VALUES (?,?,?,?,?)',
        [
          'a',
          'legacy-mutation',
          '/playback/$resource/start',
          jsonEncode({
            'mutation_id': 'legacy-mutation',
            'session_id': 'legacy-session',
            'base_version': 0,
            'offline': true,
          }),
          1,
        ],
      );
      h.sync.store.put('a', 'meta', 'device', {'watch_group_id': 'mom'});
      await h.sync.flush('a');
      expect(bodies.single['watchGroupId'], 'default');
    },
  );
  test(
    'joining starts shared watching without importing device history',
    () async {
      final h = setup((_) async => http.Response('{}', 503));
      h.sync.disable();
      expect(h.sync.enabled, false);
      h.sync.store.put('a', 'meta', 'device', {
        'device_id': 'joined-device',
        'watch_group_id': 'mom',
      });
      h.sync.startJoinedSpace();
      expect(h.sync.enabled, true);
      expect(h.sync.store.all('a', 'import_pending'), isEmpty);
      await h.sync.synchronize();
    },
  );
}
