import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/capabilities/space/space_model.dart';

import 'account_sync_test.dart' show setup, source, resource;

void main() {
  test('history registers only the selected resource and preserves a rejected outbox', () async {
    final paths = <String>[];
    final h = setup((request) async {
      paths.add(request.url.path);
      if (!request.url.path.endsWith('/resources/register')) {
        return http.Response('{"error":{"code":"invalid_request"}}', 400);
      }
      final body = jsonDecode(request.body) as Map;
      expect(body['itemId'], 'selected');
      return http.Response(
        jsonEncode({
          'resourceId': resource,
          'sourceId': source,
          'name': 'Selected',
          'generation': 'initial',
        }),
        200,
      );
    });
    h.library.execute('INSERT INTO media VALUES (?,?)', ['m', 'Movie']);
    for (final item in ['selected', 'unrelated']) {
      h.library.execute(
        'INSERT INTO resources(id,media_id,source,item,name) VALUES (?,?,?,?,?)',
        [item, 'm', 'src', item, 'Selected'],
      );
    }
    h.sync.store.put('a', 'source', source, {'protocol': 'jellyfin'});
    h.sync.store.put('a', 'source_binding', 'src', {'source_uid': source});
    h.sync.store.enqueue('a', '/playback/$resource/report', {
      'mutation_id': 'rejected-mutation',
    });
    final pending = h.sync.store.pending('a');
    h.sync.error = 'invalid_request';
    final model = SpaceModel(h.sync);
    addTearDown(model.dispose);
    final binding = await model.resourceForHistory('selected');
    expect(binding?['resource_uid'], resource);
    expect(binding?['local_id'], 'selected');
    expect(() => binding!['name'] = 'Changed', throwsUnsupportedError);
    expect(await model.resourceForHistory('selected'), binding);
    expect(paths, ['/v1/data/resources/register']);
    expect(h.sync.store.pending('a'), pending);
    expect(h.sync.resourceBinding('unrelated'), isNull);
  });

  test(
    'disabled or missing resources do not trigger synchronization',
    () async {
      final h = setup((_) async => throw StateError('unexpected request'));
      var sourceSyncs = 0;
      h.sync.sourceSync = (_) async {
        sourceSyncs++;
        return false;
      };
      expect(await h.sync.resourceForHistory('missing'), isNull);
      h.sync.disable();
      expect(await h.sync.resourceForHistory('missing'), isNull);
      expect(sourceSyncs, 0);
    },
  );
}
