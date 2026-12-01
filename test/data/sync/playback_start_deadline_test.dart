import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/data/library/library_repository.dart';
import 'package:openplayx/data/sync/sync_service.dart';

import 'account_sync_test.dart' show setup, source, resource, progress;

typedef _Fixture = ({
  Database configuration,
  Database library,
  AccountSyncService sync,
});

_Fixture _fixture(
  Future<http.Response> Function(http.Request) handler, {
  bool mapped = true,
}) {
  final h = setup(handler);
  h.library.execute('INSERT INTO media VALUES (?,?)', ['m', 'Movie']);
  h.library.execute(
    'INSERT INTO resources(id,media_id,source,item,name) VALUES (?,?,?,?,?)',
    ['local', 'm', 'src', '/film.mkv', 'Movie'],
  );
  h.sync.store.put('a', 'source', source, {'protocol': 'smb'});
  h.sync.store.put('a', 'source_binding', 'src', {
    'local_id': 'src',
    'source_uid': source,
    'root': '',
  });
  if (mapped)
    h.sync.store.put('a', 'resource_binding', 'local', {
      'local_id': 'local',
      'media_id': 'm',
      'resource_uid': resource,
      'source_uid': source,
      'generation': 'initial',
    });
  h.sync.store.put('a', 'progress', resource, progress(position: 17000));
  final repo = LibraryRepository.reader(h.library, h.configuration);
  repo.beginSession('local', 'player-session', 1);
  repo.saveProgress(17000, 100000, 2, 0, 'local', 'player-session');
  return h;
}

Future<void> _pump([Duration duration = Duration.zero]) =>
    Future<void>.delayed(duration);

void main() {
  test(
    'resume stops at two seconds and ignores a late cloud position',
    () async {
      final gate = Completer<http.Response>();
      final paths = <String>[];
      final h = _fixture((req) {
        paths.add(req.url.path);
        return gate.future;
      });
      var finished = false;
      final elapsed = Stopwatch()..start();
      final start = h.sync.begin('local', 'player-session').then((result) {
        finished = true;
        return result;
      });
      await _pump();
      await _pump(const Duration(milliseconds: 1800));
      expect(finished, isFalse);
      await _pump(const Duration(milliseconds: 1));
      await start;
      expect(finished, isTrue);
      expect(elapsed.elapsedMilliseconds, lessThan(2800));
      expect(
        await start,
        isNull,
        reason: 'Keep the player on its local checkpoint',
      );
      expect(
        h.library
            .select('SELECT position FROM account_progress')
            .single['position'],
        17000,
      );
      final active = h.sync.store.get('a', 'active', 'local')!;
      expect(active['local_session'], 'player-session');
      expect(h.sync.pendingCount, 1);
      gate.complete(
        http.Response(jsonEncode(progress(version: 9, position: 90000)), 200),
      );
      await _pump();
      expect(paths, ['/v1/data/playback/resources/$resource']);
      expect(h.sync.store.get('a', 'active', 'local'), active);
      expect(
        h.sync.store.get('a', 'progress', resource)!['position_ms'],
        17000,
      );
    },
  );

  test('progress and subtitle requests share one two-second budget', () async {
    final subtitle = Completer<http.Response>();
    final paths = <String>[];
    final h = _fixture((req) {
      paths.add(req.url.path);
      if (req.url.path.endsWith('/playback/resources/$resource'))
        return Future.delayed(
          const Duration(milliseconds: 1200),
          () => http.Response(jsonEncode(progress(position: 23000)), 200),
        );
      return subtitle.future;
    });
    var finished = false;
    final elapsed = Stopwatch()..start();
    final start = h.sync.begin('local', 'player-session').then((result) {
      finished = true;
      return result;
    });
    await _pump();
    await _pump(const Duration(milliseconds: 1200));
    for (var i = 0; i < 8; i++) {
      await _pump();
    }
    expect(paths, hasLength(2));
    await _pump(const Duration(milliseconds: 500));
    expect(finished, isFalse);
    await _pump(const Duration(milliseconds: 1));
    expect(await start, isNull);
    expect(finished, isTrue);
    expect(elapsed.elapsedMilliseconds, lessThan(2800));
    subtitle.complete(http.Response('{"version":0,"values":{}}', 200));
    await _pump();
    expect(paths.any((p) => p.endsWith('/start')), isFalse);
    expect(
      h.library
          .select('SELECT position FROM account_progress')
          .single['position'],
      17000,
    );
  });

  test('timed-out online start retains its exact retry and ignores its late response', () async {
    final gate = Completer<http.Response>();
    final starts = <Map<String, dynamic>>[];
    final h = _fixture((req) async {
      if (req.url.path.endsWith('/start')) {
        final body = jsonDecode(req.body) as Map<String, dynamic>;
        starts.add(body);
        if (starts.length == 1) return gate.future;
        return http.Response(
          jsonEncode({
            'session': {'session_id': body['sessionId'], 'report_epoch': 4},
            'current': progress(version: 4, position: 17000, epoch: 4),
          }),
          200,
        );
      }
      if (req.url.path.contains('/configs/'))
        return http.Response('{"version":0,"values":{}}', 200);
      return http.Response(jsonEncode(progress(position: 17000)), 200);
    });
    final start = h.sync.begin('local', 'player-session');
    await _pump();
    for (var i = 0; i < 8; i++) {
      await _pump();
    }
    expect(starts, hasLength(1));
    await _pump(const Duration(seconds: 2));
    expect(await start, isNull);
    final active = h.sync.store.get('a', 'active', 'local')!;
    expect(active['pending_online'], isTrue);
    final queued = h.sync.store.pending('a').single['body'];
    gate.complete(
      http.Response(
        jsonEncode({
          'session': {
            'session_id': starts.first['sessionId'],
            'report_epoch': 99,
          },
          'current': progress(version: 99, position: 90000, epoch: 99),
        }),
        200,
      ),
    );
    await _pump();
    expect(h.sync.store.get('a', 'active', 'local'), active);
    expect(h.sync.store.pending('a').single['body'], queued);
    await h.sync.flush('a');
    expect(starts, hasLength(2));
    expect({...starts.last}..remove('writeClock'), starts.first);
    expect(h.sync.pendingCount, 0);
    expect(h.sync.store.get('a', 'active', 'local')!['report_epoch'], 4);
  });

  test('catalog registration shares the budget and preserves early offline progress', () async {
    final gate = Completer<http.Response>();
    final h = _fixture((req) {
      expect(req.url.path, '/v1/data/resources/batch');
      return gate.future;
    }, mapped: false);
    final start = h.sync.begin('local', 'player-session');
    await _pump();
    await _pump(const Duration(seconds: 2));
    expect(await start, isNull);
    expect(h.sync.store.get('a', 'active', 'local')!['resource_uid'], isNull);
    h.sync.sample('local', 'player-session', 21000, 100000);
    expect(
      h.sync.store.all('a', 'unmapped_sample').single['position_ms'],
      21000,
    );
    gate.complete(
      http.Response(
        jsonEncode({
          'items': [
            {
              'resource_uid': resource,
              'media_uid': 'media-uid',
              'source_uid': source,
              'item_id': 'film.mkv',
              'generation': 'initial',
              'version': 1,
            },
          ],
        }),
        200,
      ),
    );
    await _pump();
    for (var i = 0; i < 8; i++) {
      await _pump();
    }
    h.sync.materializeOfflineSessions('a');
    expect(h.sync.store.pending('a'), hasLength(2));
    expect(
      h.sync.store.get('a', 'active', 'local')!['local_session'],
      'player-session',
    );
  });
}
