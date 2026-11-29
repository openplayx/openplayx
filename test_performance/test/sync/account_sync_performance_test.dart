import 'dart:convert';
import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

import '../../../test/data/sync/account_sync_test.dart'
    show setup, resource, source, progress;

void main() {
  test(
    'progress delivery does not wait for the full synchronization pipeline',
    () async {
      final entered = Completer<void>(), release = Completer<void>();
      var reports = 0;
      final h = setup((req) async {
        if (req.url.path.endsWith('/devices/register')) {
          entered.complete();
          await release.future;
        }
        if (req.url.path.endsWith('/report')) reports++;
        return http.Response('{}', 200);
      });
      h.sync.store.put('a', 'active', 'local', {
        'local_id': 'local',
        'local_session': 'local-session',
        'session_id': 'session',
        'resource_uid': resource,
        'seq': 0,
        'playback_epoch': 1,
        'closed': false,
      });
      final catalog = h.sync.synchronize();
      await entered.future;
      try {
        h.sync.sample('local', 'local-session', 400, 1000);
        await h.sync.synchronizeProgress().timeout(const Duration(seconds: 2));
        expect(reports, 1);
      } finally {
        release.complete();
        await catalog;
      }
    },
  );

  test('playback samples flush only playback outbox without catalog or device calls', () async {
    final paths = <String>[];
    final h = setup((req) async {
      paths.add(req.url.path);
      return http.Response('{}', 200);
    });
    h.sync.store.put('a', 'active', 'local', {
      'local_id': 'local',
      'local_session': 'local-session',
      'session_id': 'session',
      'resource_uid': resource,
      'seq': 0,
      'playback_epoch': 1,
      'closed': false,
    });
    h.sync.store.enqueue('a', '/config/update', {
      'mutation_id': 'config-stays-pending',
    });
    h.sync.sample('local', 'local-session', 400, 1000);
    await h.sync.synchronizeProgress();
    expect(paths, ['/v1/sync/playback/resources/$resource/report']);
    expect(h.sync.store.pending('a').single['path'], '/config/update');
  });

  test(
    'a restored/reset library cannot skip new resources behind an old cursor',
    () async {
      var registrations = 0;
      final h = setup((req) async {
        expect(req.url.path.endsWith('/resources/batch'), isTrue);
        registrations++;
        return http.Response(
          jsonEncode({
            'items': [
              {
                'resource_uid': resource,
                'media_uid': 'movie',
                'source_uid': source,
                'item_id': 'movie.mkv',
                'name': 'Movie',
                'generation': 'initial',
                'version': 1,
              },
            ],
          }),
          200,
        );
      });
      final binding = {
        'local_id': 'nas',
        'root': '/Media',
        'source_uid': source,
      };
      h.sync.store.put('a', 'source_binding', 'nas', binding);
      h.library.execute("INSERT INTO media VALUES ('movie','Movie')");
      h.library.execute(
        "INSERT INTO resources(id,media_id,source,item,name) VALUES ('local','movie','nas','/Media/movie.mkv','Movie')",
      );
      final instance = h.library
          .select('SELECT value FROM library_instance')
          .single['value'];
      h.sync.store.put('a', 'catalog_cursor', 'nas', {
        'binding': jsonEncode([binding, instance]),
        'revision': 1000000,
      });
      await h.sync.catalog('a');
      expect(registrations, 1);
      expect(h.sync.store.get('a', 'resource_binding', 'local'), isNotNull);
    },
  );

  test(
    'unchanged catalog projection does no writes; missing evidence is repaired',
    () {
      final h = setup((_) async => http.Response('{}', 200));
      h.configuration.execute(
        'INSERT INTO plugin_instance_configs VALUES (?,?,?,?,?,?,?)',
        ['nas', 'smb', '{}', 2, 1, 1, null],
      );
      h.sync.store.put('a', 'source_binding', 'nas', {
        'local_id': 'nas',
        'source_uid': source,
        'root': '/Media',
      });
      h.sync.store.put('a', 'resource', resource, {
        'resource_uid': resource,
        'media_uid': 'movie',
        'source_uid': source,
        'item_id': 'movie.mkv',
        'name': 'Movie',
        'generation': 'initial',
        'version': 1,
      });
      h.sync.store.put('a', 'locator', 'locator', {
        'source_uid': source,
        'item_id': 'movie.mkv',
        'resource_uid': resource,
        'version': 1,
      });
      h.sync.projectCatalog('a');
      int writes() =>
          h.library.select('SELECT total_changes() AS n').single['n'] as int;
      final before = writes();
      h.sync.projectCatalog('a');
      expect(writes(), before);
      h.sync.store.put('a', 'progress', resource, progress(version: 1));
      h.sync.projectCatalog('a');
      expect(writes(), before);
      h.library.execute('DELETE FROM evidence');
      h.sync.projectCatalog('a');
      expect(
        h.library.select('SELECT available FROM evidence').single['available'],
        1,
      );
    },
  );

  test('a remote resource change projects only its locators', () {
    final h = setup((_) async => http.Response('{}', 200));
    h.configuration.execute(
      'INSERT INTO plugin_instance_configs VALUES (?,?,?,?,?,?,?)',
      ['nas', 'smb', '{}', 2, 1, 1, null],
    );
    h.sync.store.put('a', 'source_binding', 'nas', {
      'local_id': 'nas',
      'source_uid': source,
      'root': '/Media',
    });
    for (final uid in [resource, 'other']) {
      h.sync.store.put('a', 'resource', uid, {
        'resource_uid': uid,
        'media_uid': uid,
        'source_uid': source,
        'item_id': '$uid.mkv',
        'name': uid,
        'generation': 'initial',
        'version': 1,
      });
      h.sync.store.put('a', 'locator', uid, {
        'source_uid': source,
        'item_id': '$uid.mkv',
        'resource_uid': uid,
        'version': 1,
      });
    }
    h.sync.projectCatalog('a');
    h.library.execute('CREATE TEMP TABLE applied(resource_id TEXT)');
    h.library.execute(
      'CREATE TEMP TRIGGER capture_evidence AFTER INSERT ON evidence BEGIN INSERT INTO applied VALUES (NEW.resource_id); END',
    );
    final changed = h.sync.store.get('a', 'resource', resource)!;
    h.sync.store.put('a', 'resource', resource, {...changed, 'version': 2});
    h.sync.projectCatalog('a');
    expect(
      h.library.select('SELECT resource_id FROM applied').single['resource_id'],
      'sync-$resource',
    );
    h.sync.store.remove('a', 'resource_binding', 'sync-$resource');
    h.sync.projectCatalog('a');
    expect(
      h.sync.store.get('a', 'resource_binding', 'sync-$resource'),
      isNotNull,
    );
  });

  test('progress uses the reverse binding index and does not invalidate media overlays', () {
    final h = setup((_) async => http.Response('{}', 200));
    for (var i = 0; i < 500; i++) {
      h.sync.store.put('a', 'resource_binding', '$i', {
        'local_id': '$i',
        'media_id': 'm$i',
        'resource_uid': i == 42 ? resource : 'remote-$i',
      });
    }
    final revision = h.sync.store.mediaRevision;
    h.sync.cacheProgress('a', progress(version: 2, position: 500));
    expect(
      h.library
          .select('SELECT resource_id FROM account_progress')
          .single['resource_id'],
      '42',
    );
    expect(h.sync.store.mediaRevision, revision);
    final plan = h.configuration
        .select(
          "EXPLAIN QUERY PLAN SELECT data FROM account_sync WHERE account='a' AND kind='resource_binding' AND json_extract(data,'\$.resource_uid')=?",
          [resource],
        )
        .map((r) => r['detail'])
        .join('\n');
    expect(plan, contains('account_sync_catalog_uid'));
  });
}
