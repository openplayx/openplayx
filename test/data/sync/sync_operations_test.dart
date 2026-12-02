import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/data/remote_access/relay_subscription.dart';

import 'account_sync_test.dart' show setup, source, resource, progress;

void main() {
  test(
    'catalog batches fresh resources and skips unchanged revisions',
    () async {
      final batches = <List<dynamic>>[];
      final h = setup((request) async {
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        final items = body['items'] as List;
        batches.add(items);
        return http.Response(
          jsonEncode({
            'items': [
              for (final item in items)
                {
                  ...item as Map,
                  'resource_uid': 'uid-${item['itemId']}',
                  'media_uid': 'media-${item['itemId']}',
                  'version': 1,
                },
            ],
          }),
          200,
        );
      });
      h.sync.store.put('a', 'source', source, {'protocol': 'smb'});
      h.sync.store.put('a', 'source_binding', 'nas', {
        'local_id': 'nas',
        'source_uid': source,
        'root': '/Media',
      });
      for (var i = 0; i < 26; i++) {
        h.library.execute('INSERT INTO media VALUES (?,?)', [
          'm$i',
          'Movie $i',
        ]);
        h.library.execute(
          'INSERT INTO resources(id,media_id,source,item,name) VALUES (?,?,?,?,?)',
          ['r$i', 'm$i', 'nas', '/Media/movie$i.mp4', 'Movie $i'],
        );
      }
      final progress = <({int done, int total})>[];
      h.sync.addListener(() {
        if (h.sync.catalogProgress case final p?) progress.add(p);
      });
      await h.sync.catalog('a');
      expect(batches.map((b) => b.length), [25, 1]);
      expect(progress.first, (done: 0, total: 26));
      expect(progress.map((p) => p.done), [0, 25, 26]);
      expect(h.sync.catalogProgress, isNull, reason: 'cleared when done');
      expect(batches.first.first['itemId'], startsWith('movie'));
      expect(h.sync.store.all('a', 'resource_binding'), hasLength(26));
      await h.sync.catalog('a');
      expect(batches, hasLength(2));
      expect(h.sync.store.get('a', 'catalog_cursor', 'nas'), isNotNull);
    },
  );

  test('source scan rules honor roots, exclusions and disabled scans', () {
    final h = setup((_) async => http.Response('{}', 200));
    h.sync.store.put('a', 'source', source, {'protocol': 'smb'});
    h.sync.store.put('a', 'source_binding', 'nas', {
      'local_id': 'nas',
      'source_uid': source,
      'root': '/Media',
    });
    void rules(Map<String, dynamic> values) => h.sync.cacheConfig(
      'a',
      'source:$source',
      {'version': 1, 'values': values},
    );
    rules({
      'scan_roots': ['Movies/Drama'],
      'scan_exclusions': ['Movies/Drama/private'],
    });
    expect(h.sync.scanAllows('nas', '/Media/Movies', folder: true), isTrue);
    expect(h.sync.scanAllows('nas', '/Media/Movies/Drama/film.mp4'), isTrue);
    expect(
      h.sync.scanAllows('nas', '/Media/Movies/Drama/private/film.mp4'),
      isFalse,
    );
    expect(h.sync.scanAllows('nas', '/Media/TV/film.mp4'), isFalse);
    expect(h.sync.scanAllows('unbound', '/any'), isTrue);
    rules({'scan_enabled': false});
    expect(h.sync.scanAllows('nas', '/Media/Movies'), isFalse);
    expect(
      () => h.sync.canonicalItem(
        {'root': '/Media'},
        '/Other/file',
        pathProtocol: true,
      ),
      throwsStateError,
    );
    expect(
      h.sync.canonicalItem({'root': '/Media'}, '/Media', pathProtocol: true),
      '',
    );
    expect(
      h.sync.canonicalItem({'root': ''}, r'\Movies\Film', pathProtocol: true),
      'Movies/Film',
    );
  });

  test(
    'paged pull caches settings and progress and keeps a stable upper cursor',
    () async {
      final requests = <Uri>[];
      final h = setup((req) async {
        requests.add(req.url);
        return http.Response(
          jsonEncode(
            requests.length == 1
                ? {
                    'items': [
                      {
                        'kind': 'config',
                        'id': 'appearance',
                        'data': {
                          'version': 2,
                          'values': {'themeMode': 'dark'},
                        },
                      },
                      {
                        'kind': 'source',
                        'id': source,
                        'data': {'source_uid': source, 'protocol': 'smb'},
                      },
                    ],
                    'cursor': 2,
                    'until': 3,
                    'has_more': true,
                  }
                : {
                    'items': [
                      {
                        'kind': 'progress',
                        'id': resource,
                        'data': progress(version: 3, position: 600),
                      },
                    ],
                    'cursor': 3,
                    'until': 3,
                    'has_more': false,
                  },
          ),
          200,
        );
      });
      await h.sync.pull('a');
      expect(requests.last.queryParameters['until'], '3');
      expect(h.sync.config('appearance')['values']['themeMode'], 'dark');
      expect(h.sync.store.get('a', 'progress', resource)?['position_ms'], 600);
      expect(h.sync.store.get('a', 'meta', 'cursor')?['value'], 3);
      h.sync.cacheConfig('a', 'appearance', {
        'version': 1,
        'values': <String, Object?>{},
      });
      expect(h.sync.config('appearance')['version'], 2);
      await h.sync.replayProgress('a');
    },
  );

  test('idempotent operations retain transient failures and clear rejected payloads', () async {
    var status = 503;
    final bodies = <String>[];
    final h = setup((req) async {
      bodies.add(req.body);
      return http.Response(
        status == 200 ? '{}' : '{"error":{"code":"test_error"}}',
        status,
      );
    });
    await expectLater(
      h.sync.mutation('a', '/test', 'operation', {'value': 1}),
      throwsA(isA<RelayApiException>()),
    );
    expect(h.sync.store.get('a', 'operation', 'operation'), isNotNull);
    status = 200;
    await h.sync.mutation('a', '/test', 'operation', {'value': 2});
    expect(bodies[0], bodies[1]);
    expect(h.sync.store.get('a', 'operation', 'operation'), isNull);
    status = 400;
    await expectLater(
      h.sync.mutation('a', '/test', 'operation', {}),
      throwsA(isA<RelayApiException>()),
    );
    expect(h.sync.store.get('a', 'operation', 'operation'), isNull);
  });

  test('device-required response registers once before retrying the original request', () async {
    final paths = <String>[];
    final h = setup((req) async {
      paths.add(req.url.path);
      if (paths.length == 1) {
        return http.Response('{"error":{"code":"sync_device_required"}}', 403);
      }
      return http.Response(
        req.url.path.endsWith('/register')
            ? '{"device_id":"device"}'
            : '{"items":[]}',
        200,
      );
    });
    expect(await h.sync.sources(), isEmpty);
    expect(paths, [
      '/v1/data/sources',
      '/v1/spaces/devices/register',
      '/v1/data/sources',
    ]);
    expect(h.sync.store.get('a', 'meta', 'device')?['device_id'], 'device');
  });

  test('subtitle precedence and media overrides remain account scoped', () {
    final h = setup((_) async => http.Response('{}', 200));
    h.sync.store.put('a', 'resource_binding', 'local', {
      'local_id': 'local',
      'media_id': 'm',
      'media_uid': 'movie',
      'resource_uid': resource,
    });
    h.sync.store.put('a', 'series_binding', 'm', {'media_uid': 'series'});
    // The default subtitle language is a device preference: a synced
    // default document is ignored.
    h.sync.cacheConfig('a', 'subtitle:default', {
      'version': 1,
      'values': {'language': 'en'},
    });
    expect(h.sync.subtitleRule('local'), isNull);
    h.sync.cacheConfig('a', 'subtitle:series:series', {
      'version': 1,
      'values': {'language': 'zh'},
    });
    expect(h.sync.seriesDocument('local'), 'subtitle:series:series');
    expect(h.sync.subtitleRule('local')?['language'], 'zh');
    h.sync.cacheConfig('a', 'media:movie', {
      'version': 1,
      'values': {'title': 'Shared title', 'hidden': true},
    });
    expect(h.sync.mediaOverrides('m')['title'], 'Shared title');
    expect(h.sync.hiddenMedia(), contains('m'));
    expect(h.sync.subtitleRule('unbound'), isNull);
    h.sync.store.put('a', 'proposal', 'p', {
      'document': 'appearance',
      'body': {
        'mutation_id': 'p',
        'patch': {'language': 'en'},
      },
      'baseline': <String, Object?>{},
    });
    expect(h.sync.proposals, hasLength(1));
    h.sync.discardProposal('appearance', {'language': 'en'});
    expect(h.sync.proposals, isEmpty);
  });
}
