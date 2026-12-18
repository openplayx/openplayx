import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/data/updates/app_update_policy.dart';
import 'package:openplayx/data/updates/app_update_service.dart';

void main() {
  late Directory directory;
  late File state;
  late DateTime now;
  late int requests;
  late String version;
  late String tag;
  late String platform;
  late int status;
  late AppUpdateService service;

  AppUpdateService create() => AppUpdateService(
    stateFile: () async => state,
    currentVersion: () async => version,
    platform: 'macos',
    now: () => now,
    fetch: (_) async {
      requests++;
      return http.Response(
        jsonEncode({
          'tag': tag,
          'url': 'https://github.com/openplayx/openplayx/releases/tag/$tag',
          'assets': [
            {'platform': platform},
          ],
        }),
        status,
      );
    },
  );

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('openplayx-updates-');
    state = File('${directory.path}/state.json');
    now = DateTime.utc(2026, 11, 30);
    requests = 0;
    version = '0.0.8';
    tag = 'v0.0.9';
    platform = 'macos';
    status = 200;
    service = create();
  });
  tearDown(() async {
    service.dispose();
    await directory.delete(recursive: true);
  });

  test('compares numeric versions, build numbers and prereleases', () {
    expect(AppUpdateService.isNewerRelease('v0.10.0', '0.9.9+123'), isTrue);
    expect(AppUpdateService.isNewerRelease('v0.0.8', '0.0.8+99'), isFalse);
    expect(AppUpdateService.isNewerRelease('v0.0.8', '0.0.8-beta.1'), isTrue);
    expect(AppUpdateService.isNewerRelease('v0.0.7', '0.0.8'), isFalse);
    expect(
      () => AppUpdateService.isNewerRelease('bad', '0.0.8'),
      throwsFormatException,
    );
  });

  test(
    'throttles automatic checks, restores reminders and allows manual checks',
    () async {
      expect(await service.check(), UpdateCheckResult.available);
      expect(
        service.available!.url.toString(),
        'https://openplayx.com/download/',
      );
      expect(service.reminder, isNull);
      expect(service.available?.tag, 'v0.0.9');
      expect(await service.check(), UpdateCheckResult.skipped);
      final restarted = create();
      expect(await restarted.check(), UpdateCheckResult.skipped);
      expect(restarted.reminder, isNull);
      expect(restarted.available?.tag, 'v0.0.9');
      restarted.dispose();
      expect(requests, 1);
      expect(await service.check(manual: true), UpdateCheckResult.available);
      now = now.add(const Duration(hours: 24));
      expect(await service.check(), UpdateCheckResult.available);
      expect(requests, 3);
    },
  );

  test('ignore persists, manual checks expose it, and a newer release reminds again', () async {
    await service.check();
    await service.ignore();
    expect(service.reminder, isNull);
    final restarted = create();
    await restarted.check();
    expect(restarted.reminder, isNull);
    expect(await restarted.check(manual: true), UpdateCheckResult.available);
    expect(restarted.available?.tag, tag);
    expect(restarted.reminder, isNull);
    tag = 'v0.0.10';
    await restarted.check(manual: true);
    expect(restarted.reminder, isNull);
    now = now.add(const Duration(days: 3));
    expect(restarted.reminder?.tag, tag);
    restarted.dispose();
  });

  test('first reminder waits three days, then repeats every seven days across restarts', () async {
    await service.check();
    now = now.add(const Duration(days: 3) - const Duration(seconds: 1));
    expect(service.reminder, isNull);
    now = now.add(const Duration(seconds: 1));
    expect(service.reminder?.tag, tag);
    await service.markReminded(tag);
    expect(service.reminder?.tag, tag);
    service.dismiss();
    expect(service.reminder, isNull);
    final restarted = create();
    await restarted.check();
    expect(restarted.reminder, isNull);
    now = now.add(const Duration(days: 7) - const Duration(seconds: 1));
    expect(restarted.reminder, isNull);
    now = now.add(const Duration(seconds: 1));
    expect(restarted.reminder?.tag, tag);
    await restarted.markReminded(tag);
    restarted.dismiss();
    now = now.add(const Duration(days: 6));
    expect(restarted.reminder, isNull);
    now = now.add(const Duration(days: 1));
    expect(restarted.reminder?.tag, tag);
    restarted.dispose();
  });

  test(
    'manual checks do not count as automatic reminders or reset their schedule',
    () async {
      await service.check(manual: true);
      now = now.add(const Duration(days: 2));
      await service.check(manual: true);
      expect(service.reminder, isNull);
      now = now.add(const Duration(days: 1));
      await service.check(manual: true);
      expect(service.reminder?.tag, tag);
    },
  );

  test('discovery time persists before the first reminder', () async {
    await service.check();
    now = now.add(const Duration(days: 2));
    final restarted = create();
    await restarted.check();
    expect(restarted.reminder, isNull);
    now = now.add(const Duration(days: 1));
    expect(restarted.reminder?.tag, tag);
    restarted.dispose();
  });

  test('an installed update clears the cached reminder', () async {
    await service.check();
    version = '0.0.9';
    final restarted = create();
    await restarted.check();
    expect(restarted.reminder, isNull);
    restarted.dispose();
  });

  test(
    'does not offer older releases or releases without this platform',
    () async {
      tag = 'v0.0.7';
      expect(await service.check(), UpdateCheckResult.current);
      expect(service.available, isNull);
      tag = 'v0.0.9';
      platform = 'windows';
      expect(await service.check(manual: true), UpdateCheckResult.current);
      expect(service.available, isNull);
    },
  );

  test(
    'network failures and corrupt preferences do not break checking',
    () async {
      await state.writeAsString('not json');
      status = 503;
      expect(await service.check(), UpdateCheckResult.failed);
      expect(service.checking, isFalse);
      status = 200;
      expect(await service.check(), UpdateCheckResult.available);
    },
  );

  test('rejects unexpected release links', () async {
    final invalid = AppUpdateService(
      stateFile: () async => state,
      currentVersion: () async => version,
      fetch: (_) async => http.Response(
        jsonEncode({
          'tag': 'v0.0.9',
          'url': 'https://example.com/update',
          'assets': <Object?>[],
        }),
        200,
      ),
    );
    expect(await invalid.check(), UpdateCheckResult.failed);
    expect(invalid.available, isNull);
    invalid.dispose();
  });

  test('uses the app release API before the legacy website manifest', () async {
    final urls = <Uri>[];
    final policy = AppUpdatePolicyService(installation: () async => null);
    final migrated = AppUpdateService(
      policy: policy,
      stateFile: () async => state,
      currentVersion: () async => version,
      platform: 'macos',
      fetch: (url) async {
        urls.add(url);
        if (urls.length == 1) return http.Response('{}', 503);
        return http.Response(
          jsonEncode({
            'tag': tag,
            'url': 'https://github.com/openplayx/openplayx/releases/tag/$tag',
            'assets': [
              {'platform': 'macos'},
            ],
          }),
          200,
        );
      },
    );
    expect(await migrated.check(), UpdateCheckResult.available);
    expect(urls.map((url) => url.path), [
      '/v1/app/releases/latest',
      '/release.json',
    ]);
    migrated.dispose();
    policy.dispose();
  });

  test('coalesces simultaneous requests', () async {
    final response = Completer<http.Response>();
    var calls = 0;
    final concurrent = AppUpdateService(
      stateFile: () async => state,
      currentVersion: () async => version,
      fetch: (_) {
        calls++;
        return response.future;
      },
    );
    final first = concurrent.check();
    final second = concurrent.check(manual: true);
    await Future<void>.delayed(Duration.zero);
    expect(concurrent.checking, isTrue);
    response.complete(http.Response('{}', 500));
    expect(await first, UpdateCheckResult.failed);
    expect(await second, UpdateCheckResult.failed);
    expect(calls, 1);
    expect(concurrent.checking, isFalse);
    concurrent.dispose();
  });
}
