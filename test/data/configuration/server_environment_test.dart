import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/data/configuration/server_environment.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/assistant/conversation/assistant_store.dart';
import 'package:openplayx/assistant/voice/voice_settings.dart';
import 'package:openplayx/capabilities/speech/asr_backend_config.dart';
import 'package:openplayx/app/player_window.dart';

void main() {
  late Directory root;
  setUp(() async {
    root = await Directory.systemTemp.createTemp('openplayx-environment-');
    ServerEnvironment.resetForTesting();
  });
  tearDown(() async {
    ServerEnvironment.resetForTesting();
    await root.delete(recursive: true);
  });

  test('production keeps existing paths and keychain names', () async {
    await ServerEnvironment.initialize(root);
    expect(ServerEnvironment.origin.host, 'api.openplayx.com');
    expect(ServerEnvironment.directoryFor(root).path, root.path);
    expect(ServerEnvironment.secureKey('session'), 'session');
    expect(ServerEnvironment.restartRequired, false);
  });

  test(
    'saving selection does not change running requests or data paths',
    () async {
      await ServerEnvironment.initialize(root);
      await ServerEnvironment.select(ServerTarget.test, root);
      expect(ServerEnvironment.active, ServerTarget.production);
      expect(ServerEnvironment.selected, ServerTarget.test);
      expect(ServerEnvironment.restartRequired, true);
      expect(ServerEnvironment.origin.host, 'api.openplayx.com');
      expect(ServerEnvironment.directoryFor(root).path, root.path);
      expect(ServerEnvironment.secureKey('session'), 'session');
      await ServerEnvironment.initialize(root);
      expect(ServerEnvironment.active, ServerTarget.production);
    },
  );

  test(
    'next launch isolates test data and switching back preserves both sets',
    () async {
      final production = File('${root.path}/configuration.sqlite3');
      await production.writeAsString('production credentials');
      await ServerEnvironment.select(ServerTarget.test, root);
      ServerEnvironment.resetForTesting();
      await ServerEnvironment.initialize(root);
      expect(ServerEnvironment.origin.host, 'api-local.openplayx.com');
      expect(
        ServerEnvironment.secureKey('session'),
        'environment.test.session',
      );
      final testDirectory = ServerEnvironment.directoryFor(root);
      expect(
        await testDirectory.exists(),
        false,
        reason: 'first test launch starts empty',
      );
      await testDirectory.create(recursive: true);
      final testFile = File('${testDirectory.path}/configuration.sqlite3');
      await testFile.writeAsString('test credentials');
      await ServerEnvironment.select(ServerTarget.production, root);
      expect(ServerEnvironment.origin.host, 'api-local.openplayx.com');
      ServerEnvironment.resetForTesting();
      await ServerEnvironment.initialize(root);
      expect(ServerEnvironment.directoryFor(root).path, root.path);
      expect(await production.readAsString(), 'production credentials');
      expect(await testFile.readAsString(), 'test credentials');
      expect(ServerEnvironment.secureKey('session'), 'session');
    },
  );

  test('selecting the active target cancels a pending switch', () async {
    await ServerEnvironment.select(ServerTarget.test, root);
    await ServerEnvironment.select(ServerTarget.production, root);
    expect(ServerEnvironment.restartRequired, false);
    ServerEnvironment.resetForTesting();
    await ServerEnvironment.initialize(root);
    expect(ServerEnvironment.active, ServerTarget.production);
  });

  test(
    'a child player engine keeps its parent environment after selection',
    () async {
      await ServerEnvironment.select(ServerTarget.test, root);
      ServerEnvironment.resetForTesting();
      final target = playerWindowServerTarget([
        playerWindowEntryArgument,
        '1',
        '{"serverEnvironment":"production"}',
      ]);
      await ServerEnvironment.initialize(root, activeOverride: target);
      expect(ServerEnvironment.active, ServerTarget.production);
      expect(ServerEnvironment.selected, ServerTarget.test);
      expect(ServerEnvironment.directoryFor(root).path, root.path);
    },
  );

  test(
    'invalid saved targets fail instead of opening another environment',
    () async {
      await File('${root.path}/server-environment.txt')
          .writeAsString('unknown');
      await expectLater(ServerEnvironment.initialize(root), throwsStateError);
    },
  );

  test(
    'platform AI, voice and subtitles use the selected running origin',
    () async {
      await ServerEnvironment.select(ServerTarget.test, root);
      ServerEnvironment.resetForTesting();
      await ServerEnvironment.initialize(root);
      expect(
        const AssistantConfig(usePlatform: true).effectiveEndpoint,
        'https://api-local.openplayx.com/v1/llm',
      );
      expect(
        const VoiceConfig(usePlatform: true).effectiveEndpoint,
        'https://api-local.openplayx.com/v1',
      );
      expect(
        AsrBackendRegistry.platform.url,
        'https://api-local.openplayx.com/v1/subtitles/transcriptions',
      );
      expect(
        const AssistantConfig(endpoint: 'https://custom.test/v1')
            .effectiveEndpoint,
        'https://custom.test/v1',
      );
    },
  );

  test(
    'space requests stay on the active server until the next launch',
    () async {
      final db = sqlite3.openInMemory();
      ConfigurationDatabase.initialize(db);
      final hosts = <String>[];
      final subscription = RelaySubscription(
        db,
        namespace: 'sync_space',
        client: MockClient((request) async {
          hosts.add(request.url.host);
          return http.Response('{"status":"pending"}', 200);
        }),
      );
      try {
        await ServerEnvironment.select(ServerTarget.test, root);
        await subscription.requestSpacePublic('/pairings/claim', {});
        ServerEnvironment.resetForTesting();
        await ServerEnvironment.initialize(root);
        await subscription.requestSpacePublic('/pairings/claim', {});
        expect(hosts, ['api.openplayx.com', 'api-local.openplayx.com']);
      } finally {
        subscription.close();
        db.close();
      }
    },
  );
}
