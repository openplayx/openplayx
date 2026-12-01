import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/data/remote_access/relay_subscription.dart';

import 'account_sync_test.dart' show setup, source, resource;

void main() {
  const target = 'tmdb:movie:157336';
  for (final remoteKey in [target, null, 'tmdb:movie:42']) {
    test(
      'metadata catalog reconciles a stale version with remote identity $remoteKey',
      () async {
        final patches = <Map<String, dynamic>>[];
        var reads = 0;
        final current = {
          'resource_uid': resource,
          'media_uid': 'identified-media',
          'metadata_key': remoteKey,
          'version': 2,
        };
        final h = setup((request) async {
          expect(request.url.path, '/v1/data/resources/$resource');
          if (request.method == 'GET') {
            reads++;
            return http.Response(jsonEncode(current), 200);
          }
          expect(request.method, 'PATCH');
          final patch = jsonDecode(request.body) as Map<String, dynamic>;
          patches.add(patch);
          if (patches.length == 1) {
            return http.Response('{"error":{"code":"version_conflict"}}', 409);
          }
          expect(patch['baseVersion'], 2);
          expect(patch['metadataKey'], target);
          return http.Response(
            jsonEncode({...current, 'metadata_key': target, 'version': 3}),
            200,
          );
        });
        h.sync.store.put('a', 'source', source, {'protocol': 'smb'});
        h.sync.store.put('a', 'source_binding', 'nas', {
          'local_id': 'nas',
          'source_uid': source,
          'root': '',
        });
        h.library.execute('INSERT INTO media VALUES (?,?)', [
          'movie',
          'Unprocessed filename',
        ]);
        h.library.execute(
          'INSERT INTO resources(id,media_id,source,item,name) VALUES (?,?,?,?,?)',
          ['local', 'movie', 'nas', '/film.mkv', 'film.mkv'],
        );
        h.library.execute(
          'INSERT INTO metadata_state(media_id,fallback_title,association) VALUES (?,?,?)',
          [
            'movie',
            'Interstellar',
            jsonEncode({'provider': 'tmdb', 'kind': 'movie', 'id': '157336'}),
          ],
        );
        h.sync.store.put('a', 'resource_binding', 'local', {
          'local_id': 'local',
          'media_id': 'movie',
          'resource_uid': resource,
          'metadata_key': null,
          'version': 1,
        });
        if (remoteKey != null && remoteKey != target) {
          await expectLater(
            h.sync.catalog('a'),
            throwsA(
              isA<RelayApiException>().having(
                (e) => e.code,
                'code',
                'version_conflict',
              ),
            ),
          );
          expect(
            patches,
            hasLength(1),
            reason: 'Do not overwrite a concurrent different identification',
          );
          expect(h.sync.resourceBinding('local')!['version'], 1);
        } else {
          await h.sync.catalog('a');
          expect(h.sync.resourceBinding('local')!['resource_uid'], resource);
          expect(h.sync.resourceBinding('local')!['metadata_key'], target);
          expect(
            h.sync.resourceBinding('local')!['version'],
            remoteKey == target ? 2 : 3,
          );
          expect(patches, hasLength(remoteKey == target ? 1 : 2));
          if (patches.length == 2)
            expect(patches[0]['mutationId'], isNot(patches[1]['mutationId']));
        }
        expect(reads, 1);
      },
    );
  }
}
