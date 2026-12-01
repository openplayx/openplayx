// Background delivery protocol tests. Foreground completion is covered by
// capabilities/space/local_data_commands_test.dart.
import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/data/sync/sync_service.dart';

import 'account_sync_test.dart' show setup, session;

http.Response config(int version, Map<String, dynamic> values) =>
    http.Response(jsonEncode({'version': version, 'values': values}), 200);

void main() {
  test(
    'local commit precedes HTTP and completion waits for remote confirmation',
    () async {
      final gate = Completer<http.Response>(), entered = Completer<void>();
      late AccountSyncService sync;
      final h = setup((_) {
        expect(
          sync.store.get('a', 'config', 'appearance')!['values']['language'],
          'en',
        );
        expect(sync.pendingConfigUploads, 1);
        entered.complete();
        return gate.future;
      });
      sync = h.sync;
      var completed = false;
      final save = sync
          .patchConfig('appearance', {'language': 'en'})
          .then((_) => completed = true);
      await entered.future;
      expect(completed, isFalse);
      gate.complete(config(1, {'language': 'en'}));
      await save;
      expect(completed, isTrue);
      expect(sync.pendingConfigUploads, 0);
    },
  );

  test(
    'failed save remains local after reopen and retries the identical mutation',
    () async {
      final writes = <String>[];
      var offline = true;
      final h = setup((request) async {
        writes.add(request.body);
        if (offline) throw http.ClientException('offline');
        return config(1, {'language': 'en'});
      });
      await expectLater(
        h.sync.patchConfig('appearance', {'language': 'en'}),
        throwsA(isA<http.ClientException>()),
      );
      final reopened = AccountSyncService(
        h.configuration,
        h.library,
        account: h.sync.account,
      );
      addTearDown(reopened.dispose);
      expect(reopened.config('appearance')['values']['language'], 'en');
      expect(reopened.pendingConfigUploads, 1);
      offline = false;
      await reopened.patchConfig('appearance', {'language': 'en'});
      expect(writes, hasLength(2));
      expect(writes[0], writes[1]);
      expect(reopened.pendingConfigUploads, 0);
    },
  );

  test(
    'remote refresh preserves unconfirmed local edits including deletions',
    () async {
      var offline = true;
      final h = setup((request) async {
        if (request.method == 'GET')
          return config(2, {'language': 'zh', 'themeMode': 'light'});
        if (offline) throw http.ClientException('offline');
        return config(3, {'language': 'en'});
      });
      h.sync.cacheConfig('a', 'appearance', {
        'version': 1,
        'values': {'language': 'zh', 'themeMode': 'dark'},
      });
      final patch = {'language': 'en', 'themeMode': null};
      await expectLater(
        h.sync.patchConfig('appearance', patch),
        throwsA(isA<http.ClientException>()),
      );
      expect((await h.sync.readConfig('appearance'))['values'], {
        'language': 'en',
      });
      expect(
        h.sync.store.get(
          'a',
          'config_remote',
          'appearance',
        )!['values']['language'],
        'zh',
      );
      h.sync.discardProposal('appearance', patch);
      expect(h.sync.config('appearance')['values'], {
        'language': 'zh',
        'themeMode': 'light',
      });
      offline = false;
    },
  );

  test(
    'consecutive saves serialize remote writes and keep the newest local value',
    () async {
      final first = Completer<http.Response>(), entered = Completer<void>();
      final writes = <Map<String, dynamic>>[];
      final h = setup((request) async {
        if (request.method == 'GET') return config(1, {'language': 'en'});
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        writes.add(body);
        if (writes.length == 1) {
          entered.complete();
          return first.future;
        }
        return config(2, {'language': 'zh-Hans'});
      });
      final one = h.sync.patchConfig('appearance', {'language': 'en'});
      await entered.future;
      final two = h.sync.patchConfig('appearance', {'language': 'zh-Hans'});
      expect(h.sync.config('appearance')['values']['language'], 'zh-Hans');
      expect(writes, hasLength(1));
      first.complete(config(1, {'language': 'en'}));
      await one;
      expect(h.sync.config('appearance')['values']['language'], 'zh-Hans');
      await two;
      expect(writes.last['writeClock'], isNotNull);
      expect(h.sync.pendingConfigUploads, 0);
    },
  );

  test('a queued retry cannot report success after the earlier write rebases and fails', () async {
    final first = Completer<http.Response>(), entered = Completer<void>();
    final writes = <Map<String, dynamic>>[];
    final h = setup((request) async {
      if (request.method == 'GET') return config(1, {'themeMode': 'dark'});
      writes.add(jsonDecode(request.body) as Map<String, dynamic>);
      if (writes.length == 1) {
        entered.complete();
        return first.future;
      }
      return http.Response('{"error":{"code":"sync_unavailable"}}', 503);
    });
    final one = h.sync.patchConfig('appearance', {'language': 'en'});
    final firstFailure = expectLater(one, throwsA(anything));
    await entered.future;
    final two = h.sync.patchConfig('appearance', {'language': 'en'});
    final secondFailure = expectLater(two, throwsA(anything));
    first.complete(http.Response('{"error":{"code":"sync_unavailable"}}', 503));
    await Future.wait([firstFailure, secondFailure]);
    expect(writes, hasLength(2));
    expect(writes[0], writes[1]);
    expect(h.sync.pendingConfigUploads, 1);
  });

  test(
    'late remote confirmation never saves into a newly selected space',
    () async {
      final gate = Completer<http.Response>(), entered = Completer<void>();
      final h = setup((_) {
        entered.complete();
        return gate.future;
      });
      final save = h.sync.patchConfig('appearance', {'language': 'en'});
      final rejected = expectLater(save, throwsStateError);
      await entered.future;
      session(h.configuration, 'b');
      gate.complete(config(1, {'language': 'en'}));
      await rejected;
      expect(
        h.sync.store.get('a', 'config', 'appearance')!['values']['language'],
        'en',
      );
      expect(h.sync.store.get('b', 'config', 'appearance'), isNull);
      expect(h.sync.store.all('a', 'proposal'), hasLength(1));
    },
  );
  test(
    'retry preserves local order without recreating an acknowledged older edit',
    () async {
      final writes = <String>[];
      final h = setup((request) async {
        final language =
            (jsonDecode(request.body) as Map)['patch']['language'] as String;
        writes.add(language);
        return config(writes.length, {'language': language});
      });
      for (final row in [
        (id: 'z', order: 1, language: 'en'),
        (id: 'a', order: 2, language: 'zh-Hans'),
      ]) {
        h.sync.store.put('a', 'proposal', row.id, {
          'document': 'appearance',
          'created': row.order,
          'baseline': {'version': 0, 'values': <String, dynamic>{}},
          'body': {
            'mutation_id': row.id,
            'base_version': 0,
            'patch': {'language': row.language},
          },
        });
      }
      await h.sync.retryConfig('appearance');
      expect(writes, ['en', 'zh-Hans']);
      expect(h.sync.pendingConfigUploads, 0);
      expect(h.sync.config('appearance')['values']['language'], 'zh-Hans');
    },
  );
}
