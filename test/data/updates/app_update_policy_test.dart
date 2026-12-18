import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/data/updates/app_update_installation.dart';
import 'package:openplayx/data/updates/app_update_policy.dart';
import 'package:openplayx/data/updates/app_update_service.dart';

void main() {
  late Directory directory;
  late DateTime time;
  late Map<String, Object> document;
  late int status;
  late int requests;
  late int installedBuild;

  AppUpdatePolicyService createPolicy() => AppUpdatePolicyService(
    installation: () async =>
        AppUpdateInstallation('ios-app-store', installedBuild),
    cache: () async => File('${directory.path}/policy.json'),
    now: () => time,
    fetch: (url) async {
      expect(url.path, '/v1/app/update-policy');
      expect(url.queryParameters, {'channel': 'ios-app-store'});
      requests++;
      return http.Response(jsonEncode(document), status);
    },
  );

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('openplayx-policy-');
    time = DateTime.utc(2026, 12, 19);
    requests = 0;
    status = 200;
    installedBuild = 119;
    document = {
      'channel': 'ios-app-store',
      'latestVersion': '1.2.3',
      'latestBuild': 125,
      'minSupportedBuild': 120,
      'scope': 'app',
      'updateUrl': 'https://apps.apple.com/app/openplayx/id6844934668',
    };
  });

  tearDown(() => directory.delete(recursive: true));

  test(
    'uses a fresh cached policy offline, expires it and supports rollback',
    () async {
      var service = createPolicy();
      expect(await service.refresh(), isTrue);
      expect(service.requiredScope, AppUpdateScope.app);
      await service.refresh();
      expect(requests, 1);
      service.dispose();

      status = 503;
      service = createPolicy();
      expect(await service.refresh(), isFalse);
      expect(service.requiredScope, AppUpdateScope.app);
      time = time.add(AppUpdatePolicyService.cacheLifetime);
      expect(service.requiredScope, AppUpdateScope.none);

      status = 200;
      document['scope'] = 'sync';
      expect(await service.refresh(manual: true), isTrue);
      expect(service.requiredScope, AppUpdateScope.sync);
      document['scope'] = 'none';
      document['minSupportedBuild'] = 0;
      expect(await service.refresh(manual: true), isTrue);
      expect(service.requiredScope, AppUpdateScope.none);
      service.dispose();
    },
  );

  test(
    'compares same-version builds and uses the original channel URL',
    () async {
      installedBuild = 120;
      final policy = createPolicy();
      final service = AppUpdateService(
        policy: policy,
        stateFile: () async => File('${directory.path}/reminders.json'),
        now: () => time,
        currentVersion: () async => '1.2.3',
        platform: 'ios',
        fetch: (_) async => throw StateError('Store builds use the API'),
      );
      expect(await service.check(), UpdateCheckResult.available);
      expect(service.available?.tag, 'v1.2.3');
      expect(service.available?.build, 125);
      expect(service.available?.url.host, 'apps.apple.com');
      expect(policy.requiredScope, AppUpdateScope.none);
      await service.ignore();
      document['latestBuild'] = 126;
      expect(await service.check(manual: true), UpdateCheckResult.available);
      time = time.add(const Duration(days: 3));
      expect(service.reminder?.build, 126);
      service.dispose();
      policy.dispose();
    },
  );

  test('rejects invalid scopes, cross-channel responses and destinations', () {
    for (final invalid in [
      {'scope': 'none'},
      {'channel': 'macos'},
      {'updateUrl': 'https://example.com/download/'},
    ]) {
      expect(
        () => AppUpdatePolicy.fromJson({
          ...document,
          ...invalid,
        }, 'ios-app-store'),
        throwsFormatException,
      );
    }
  });
}
