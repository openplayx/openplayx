import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/data/library/library_repository.dart';

import 'account_sync_test.dart' show setup, source, resource, progress;

void main() {
  for (final localPosition in [40000, 10000]) {
    test(
      'a closed local checkpoint at $localPosition survives pull and uploads before the next start',
      () async {
        var current = progress(version: 1, position: 20000, epoch: 1);
        final reports = <Map<String, dynamic>>[];
        final h = setup((req) async {
          if (req.url.path.contains('/configs/'))
            return http.Response('{"version":0,"values":{}}', 200);
          if (req.url.path.endsWith('/report')) {
            final body = jsonDecode(req.body) as Map<String, dynamic>;
            reports.add(body);
            current = progress(
              version: 2,
              position: body['positionMs'] as int,
              epoch: 1,
            );
            return http.Response(
              jsonEncode({'accepted': true, 'current': current}),
              200,
            );
          }
          if (req.url.path.endsWith('/start')) {
            final body = jsonDecode(req.body) as Map<String, dynamic>;
            return http.Response(
              jsonEncode({
                'session': {'session_id': body['sessionId'], 'report_epoch': 1},
                'current': current,
              }),
              200,
            );
          }
          return http.Response(jsonEncode(current), 200);
        });
        final repo = LibraryRepository.reader(h.library, h.configuration);
        repo.insertMedia('m', 'Movie');
        repo.insertResource('local', 'm', 'nas', '/film.mkv', 'film.mkv');
        h.sync.store.put('a', 'resource_binding', 'local', {
          'local_id': 'local',
          'media_id': 'm',
          'resource_uid': resource,
          'source_uid': source,
        });
        repo.beginSession('local', 'old-player', 1);
        await h.sync.begin('local', 'old-player');
        repo.saveProgress(localPosition, 100000, 2, 0, 'local', 'old-player');
        h.sync.recordLocalCheckpoint('local', 'old-player');
        h.sync.end('local', 'old-player');
        expect(
          h.sync.pendingCount,
          0,
          reason: 'A local tail can exist between periodic upload samples',
        );
        h.sync.cacheProgress('a', progress(version: 1, position: 20000));
        expect(
          h.library
              .select('SELECT position FROM account_progress')
              .single['position'],
          localPosition,
        );
        repo.beginSession('local', 'new-player', 3);
        final resumed = await h.sync.begin('local', 'new-player');
        expect(resumed?['position_ms'], localPosition);
        expect(reports.single['positionMs'], localPosition);
        expect(h.sync.store.get('a', 'local_checkpoint', 'local'), isNull);
        expect(
          h.library
              .select('SELECT session FROM account_progress')
              .single['session'],
          'new-player',
          reason:
              'Flushing old samples must not break the new local session fence',
        );
        repo.saveProgress(
          localPosition + 1000,
          100000,
          4,
          0,
          'local',
          'new-player',
        );
        h.sync.recordLocalCheckpoint('local', 'new-player');
        expect(
          h.library
              .select('SELECT position FROM account_progress')
              .single['position'],
          localPosition + 1000,
        );
      },
    );
  }

  test(
    'an older upload acknowledgement cannot clear a later local checkpoint',
    () async {
      final reportGate = Completer<http.Response>();
      final h = setup((req) async {
        if (req.url.path.endsWith('/report')) return reportGate.future;
        if (req.url.path.contains('/configs/'))
          return http.Response('{"version":0,"values":{}}', 200);
        if (req.url.path.endsWith('/start')) {
          final body = jsonDecode(req.body) as Map;
          return http.Response(
            jsonEncode({
              'session': {'session_id': body['sessionId'], 'report_epoch': 1},
              'current': progress(version: 1, position: 20000, epoch: 1),
            }),
            200,
          );
        }
        return http.Response(jsonEncode(progress(position: 20000)), 200);
      });
      final repo = LibraryRepository.reader(h.library, h.configuration);
      repo.insertMedia('m', 'Movie');
      repo.insertResource('local', 'm', 'nas', '/film.mkv', 'film.mkv');
      h.sync.store.put('a', 'resource_binding', 'local', {
        'local_id': 'local',
        'media_id': 'm',
        'resource_uid': resource,
        'source_uid': source,
      });
      repo.beginSession('local', 'player', 1);
      await h.sync.begin('local', 'player');
      h.sync.sample('local', 'player', 30000, 100000);
      repo.saveProgress(40000, 100000, 2, 0, 'local', 'player');
      h.sync.recordLocalCheckpoint('local', 'player');
      h.sync.end('local', 'player');
      reportGate.complete(
        http.Response(
          jsonEncode({
            'accepted': true,
            'current': progress(version: 2, position: 30000),
          }),
          200,
        ),
      );
      await h.sync.synchronizeProgress();
      expect(
        h.sync.store.get('a', 'local_checkpoint', 'local')!['position_ms'],
        40000,
      );
      expect(
        h.library
            .select('SELECT position FROM account_progress')
            .single['position'],
        40000,
      );
    },
  );
  test('legacy pending reports without a marker still keep the local resume point on conflict', () async {
    final remote = progress(version: 5, position: 20000, epoch: 2);
    final h = setup((req) async {
      if (req.url.path.endsWith('/report'))
        return http.Response(
          jsonEncode({'accepted': false, 'current': remote}),
          200,
        );
      if (req.url.path.contains('/configs/'))
        return http.Response('{"version":0,"values":{}}', 200);
      if (req.url.path.endsWith('/start')) {
        final body = jsonDecode(req.body) as Map;
        return http.Response(
          jsonEncode({
            'session': {'session_id': body['sessionId'], 'report_epoch': 3},
            'current': remote,
          }),
          200,
        );
      }
      return http.Response(jsonEncode(remote), 200);
    });
    final repo = LibraryRepository.reader(h.library, h.configuration);
    repo.insertMedia('m', 'Movie');
    repo.insertResource('local', 'm', 'nas', '/film.mkv', 'film.mkv');
    h.sync.store.put('a', 'resource_binding', 'local', {
      'local_id': 'local',
      'media_id': 'm',
      'resource_uid': resource,
      'source_uid': source,
    });
    final old = {
      'local_id': 'local',
      'local_session': 'old-player',
      'session_id': 'old-cloud-session',
      'closed': true,
      'resource_uid': resource,
    };
    h.sync.store.put('a', 'active', 'local', old);
    h.sync.store.put('a', 'session', 'old-cloud-session', old);
    h.sync.store.enqueue('a', '/playback/$resource/report', {
      'mutation_id': 'legacy-report',
      'session_id': 'old-cloud-session',
      'playback_epoch': 1,
      'seq': 1,
      'position_ms': 40000,
      'duration_ms': 100000,
      'completed': false,
    });
    repo.beginSession('local', 'new-player', 1);
    repo.saveProgress(40000, 100000, 2, 0, 'local', 'new-player');
    expect(await h.sync.begin('local', 'new-player'), isNull);
    expect(
      h.library
          .select('SELECT position,session FROM account_progress')
          .single['position'],
      40000,
    );
    expect(
      h.library
          .select('SELECT position,session FROM account_progress')
          .single['session'],
      'new-player',
    );
    expect(h.sync.store.all('a', 'candidate'), hasLength(1));
  });
}
