import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/assistant/conversation/assistant_store.dart';
import 'package:openplayx/assistant/plugins/external/external_service_registry.dart';
import 'package:openplayx/assistant/plugins/external/external_service_setup.dart';
import 'package:openplayx/assistant/plugins/plugin_manager.dart';
import 'package:openplayx/assistant/voice/voice_settings.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/media_processing/media_processing_service.dart';
import 'package:openplayx/capabilities/speech/asr_backend_config.dart';
import 'package:openplayx/capabilities/speech/asr_model_store.dart';
import 'package:openplayx/capabilities/speech/http_asr_backend.dart';
import 'package:openplayx/capabilities/speech/openai_asr_backend.dart';
import 'package:openplayx/core/capabilities/speech_recognition_capability.dart';
import 'package:openplayx/presentation/assistant/assistant_settings_page.dart';
import 'package:openplayx/presentation/assistant/plugins/plugin_detail_view.dart';
import 'package:openplayx/presentation/assistant/plugins/plugin_management_page.dart';
import 'package:openplayx/presentation/settings/asr_http_service_settings_page.dart';
import 'package:openplayx/presentation/settings/asr_settings_section.dart';
import 'package:openplayx/presentation/settings/settings_page.dart';
import 'package:openplayx/presentation/settings/tmdb_settings_section.dart';
import 'package:sqlite3/sqlite3.dart';

import '../app_test_host.dart';
import '../services/plugins/plugin_manager_test.dart' show FakeSources;
import '../support/fake_media_processor.dart';

class _EmbeddedStatusBackend extends FakeAsrBackend {
  _EmbeddedStatusBackend({this.reason});
  final String? reason;

  @override
  Future<AsrBackendStatus> status() async =>
      AsrBackendStatus(available: available, reason: available ? null : reason);
}

void main() {
  group('[09-20.1] 问问高级设置', () {
    testWidgets(
      'shows 对话模型（LLM）and Whisper separately with current mode summary',
      (tester) async {
        tester.view.physicalSize = const Size(500, 1200);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final db = sqlite3.openInMemory();
        final library = LibraryService(db);
        addTearDown(library.close);
        final assistantStore = AssistantStore(
          db,
          configuration: library.configuration,
        );
        await assistantStore.saveConfig(
          const AssistantConfig(
            usePlatform: false,
            endpoint: 'https://api.example.com/v1',
            model: 'gpt-4o-mini',
            cloudAllowed: true,
            toolsSupported: true,
          ),
          'sk-test',
        );
        await VoiceSettings(library.configuration).save(
          const VoiceConfig(
            usePlatform: true,
            endpoint: 'https://api.openai.com/v1',
            model: 'whisper-1',
          ),
          '',
        );

        final manager = PluginManager(sources: FakeSources());
        addTearDown(manager.dispose);
        await tester.runAsync(manager.refresh);
        final setup = ExternalServiceSetup(
          registry: ExternalServiceRegistry(db: sqlite3.openInMemory())
            ..loaded = true,
        );

        await tester.pumpWidget(
          TestApp(
            home: SettingsPage(
              library: library,
              aiGroupBuilder: (group) => PluginGroupPage(
                group: group,
                manager: manager,
                setup: setup,
                assistantStore: assistantStore,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const ValueKey('settings-plugins')));
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const ValueKey('plugin-group-assistant')));
        await tester.pumpAndSettle();
        expect(find.text('语言模型'), findsOneWidget);
        expect(find.text('语音输入'), findsOneWidget);
        expect(find.textContaining('当前选择 · gpt-4o-mini'), findsOneWidget);
        expect(find.text('当前选择 · 无需配置。录音会上传至云端转成文字。'), findsOneWidget);
      },
    );
  });

  group('[09-21.1] 对话模型（LLM）', () {
    testWidgets(
      'uses 自定义 API labels, clarifies data/quota, and separates test vs saved',
      (tester) async {
        final db = sqlite3.openInMemory();
        final configuration = sqlite3.openInMemory();
        addTearDown(db.close);
        addTearDown(configuration.close);
        final store = AssistantStore(db, configuration: configuration);

        await tester.pumpWidget(
          TestApp(
            home: Scaffold(
              body: SingleChildScrollView(
                child: AssistantModelSettings(
                  store: store,
                  probe: (_, _) async => (replies: true, tools: true),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Tab label is 自定义 API, never 本地导入.
        expect(find.text('自定义 API'), findsOneWidget);
        expect(find.text('本地导入'), findsNothing);
        // Cloud hint clarifies data destination and quota.
        expect(find.textContaining('OpenPlayX 云端'), findsOneWidget);
        expect(find.textContaining('配额'), findsOneWidget);

        // Switch to Custom API tab.
        await tester.tap(find.byKey(const ValueKey('ai-tab-local')));
        await tester.pumpAndSettle();
        expect(find.text('启用自定义 API'), findsOneWidget);
        expect(find.text('启用本地导入配置'), findsNothing);
        expect(find.textContaining('直接发送至你配置的接口地址'), findsOneWidget);

        final inputs = find.descendant(
          of: find.byKey(const ValueKey('ai-model-fields')),
          matching: find.byType(EditableText),
        );
        await tester.enterText(inputs.at(0), 'https://api.example.com/v1');
        await tester.enterText(inputs.at(1), 'deepseek-chat');
        await tester.enterText(inputs.at(2), 'sk-secret');
        await tester.pumpAndSettle();

        // Test connection succeeds, explicitly states unsaved, and does not
        // activate custom mode yet.
        await tester.tap(find.byKey(const ValueKey('ai-test')));
        await tester.pumpAndSettle();
        expect(find.textContaining('测试通过，尚未保存生效'), findsOneWidget);
        expect(store.loadConfig().usePlatform, isTrue);

        // Save applies the configuration and shows applied status.
        await tester.tap(find.byKey(const ValueKey('ai-save')));
        await tester.pumpAndSettle();
        expect(store.loadConfig().usePlatform, isFalse);
        expect(find.text('已保存并生效。'), findsOneWidget);
      },
    );
  });

  group('[补-09-01] 内置能力列表', () {
    testWidgets(
      'distinguishes 内置支持 / 实例已配置 / 当前可用 and keeps unconnected Jellyfin unconfigured',
      (tester) async {
        final fake = FakeSources();
        final manager = PluginManager(sources: fake, switches: fake.switches);
        addTearDown(manager.dispose);
        await tester.runAsync(manager.refresh);
        final setup = ExternalServiceSetup(
          registry: ExternalServiceRegistry(db: sqlite3.openInMemory())
            ..loaded = true,
        );

        await tester.pumpWidget(
          TestApp(
            home: PluginGroupPage(
              group: PluginGroup.builtIn,
              manager: manager,
              setup: setup,
              sources: fake,
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.textContaining('默认全部开放'), findsNothing);
        expect(find.textContaining('远程来源仍需验证连接后才确认可用'), findsOneWidget);

        // SMB has connected instances -> 内置支持 + 连接已配置 + 连接待验证 (saved, unverified).
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('plugin-builtin-source.smb')),
            matching: find.text('内置支持'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('plugin-configured-source.smb')),
            matching: find.text('连接已配置'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('plugin-available-source.smb')),
            matching: find.text('连接待验证'),
          ),
          findsOneWidget,
        );

        // Expand unconfigured capabilities and check Jellyfin (no connected source).
        final toggle = find.byKey(const ValueKey('plugin-unconfigured-toggle'));
        await tester.scrollUntilVisible(
          toggle,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.ensureVisible(toggle);
        await tester.tap(toggle);
        await tester.pumpAndSettle();

        final jellyfin = find.byKey(
          const ValueKey('plugin-row-source.jellyfin'),
        );
        await tester.scrollUntilVisible(
          jellyfin,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();

        expect(
          find.descendant(
            of: find.byKey(const ValueKey('plugin-builtin-source.jellyfin')),
            matching: find.text('内置支持'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('plugin-configured-source.jellyfin')),
            matching: find.text('未配置连接'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('plugin-available-source.jellyfin')),
            matching: find.text('不可用'),
          ),
          findsOneWidget,
        );
      },
    );
  });

  group('[补-09-03] Whisper 转写能力', () {
    testWidgets(
      'localizes model_not_installed, marks embedded unconfigured, keeps ASR available via cloud, and offers install/configure action',
      (tester) async {
        final db = sqlite3.openInMemory();
        final root = Directory.systemTemp.createTempSync('opx_asr_plugin');
        addTearDown(db.close);
        addTearDown(() => root.deleteSync(recursive: true));

        final registry = AsrBackendRegistry(
          db: db,
          models: AsrModelStore(Future.value(root)),
          backendFactory: (c) =>
              _EmbeddedStatusBackend(reason: 'model_not_installed')
                ..available = c.kind != 'embedded',
        );
        final fake = FakeSources();
        final media = MediaProcessingService(
          db: db,
          sources: fake,
          root: Future.value(root),
          processor: FakeMediaProcessor(),
        );
        final manager = PluginManager(
          sources: fake,
          asr: () => registry,
          media: () => media,
        );
        addTearDown(manager.dispose);
        await tester.runAsync(manager.refresh);

        final snapshot = manager.snapshot('asr.whisper')!;
        // Cloud instance is usable, so the whole speech capability remains available.
        expect(snapshot.available, isTrue);
        expect(snapshot.configured, isTrue);

        final embedded = snapshot.instances.firstWhere(
          (i) => i.id == 'embedded',
        );
        expect(embedded.configured, isFalse);
        expect(embedded.state, PluginRuntimeState.blocked);
        expect(embedded.detail, '尚未安装本地模型');
        expect(embedded.detail, isNot(contains('model_not_installed')));

        String? openedPluginId;
        await tester.pumpWidget(
          TestApp(
            home: Scaffold(
              body: PluginDetailView(
                manager: manager,
                pluginId: 'asr.whisper',
                openEditor: (_, pluginId) async {
                  openedPluginId = pluginId;
                },
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final action = find.byKey(
          const ValueKey('plugin-instance-action-embedded'),
        );
        await tester.scrollUntilVisible(
          action,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.ensureVisible(action);
        expect(find.textContaining('尚未安装本地模型'), findsOneWidget);
        expect(find.textContaining('model_not_installed'), findsNothing);

        await tester.tap(action);
        await tester.pumpAndSettle();
        expect(openedPluginId, 'asr.whisper');
      },
    );
  });

  group('[10A-07.1] 添加转写服务', () {
    test('OpenAiAsrBackend.probe checks reachability and auth', () async {
      final previous = HttpOverrides.current;
      HttpOverrides.global = null;
      addTearDown(() => HttpOverrides.global = previous);
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      addTearDown(() => server.close(force: true));
      server.listen((req) async {
        final auth = req.headers.value(HttpHeaders.authorizationHeader);
        if (req.uri.path == '/v1/models') {
          if (auth == 'Bearer valid-key') {
            req.response
              ..statusCode = 200
              ..write(jsonEncode({'data': <Object?>[]}));
          } else {
            req.response.statusCode = 401;
          }
        } else if (req.uri.path == '/fallback/models') {
          req.response.statusCode = 404;
        } else if (req.uri.path == '/fallback/audio/transcriptions') {
          req.response.statusCode = 405;
        } else {
          req.response.statusCode = 404;
        }
        await req.response.close();
      });

      final okBackend = OpenAiAsrBackend(
        config: AsrBackendConfig(
          id: 'test-ok',
          kind: 'http',
          protocol: 'openai',
          name: 'Test',
          url: 'http://127.0.0.1:${server.port}/v1',
          modelId: 'whisper-1',
          allowInsecureHttp: true,
        ),
        token: () async => 'valid-key',
      );
      expect((await okBackend.probe()).available, isTrue);

      final unauthBackend = OpenAiAsrBackend(
        config: okBackend.config,
        token: () async => 'bad-key',
      );
      final unauth = await unauthBackend.probe();
      expect(unauth.available, isFalse);
      expect(unauth.reason, 'backend_unauthorized');

      final fallbackBackend = OpenAiAsrBackend(
        config: okBackend.config.copyWith(
          url: 'http://127.0.0.1:${server.port}/fallback',
        ),
        token: () async => null,
      );
      expect((await fallbackBackend.probe()).available, isTrue);
    });

    test('HttpAsrBackend.status probes OpenPlayX /v1/capabilities', () async {
      final previous = HttpOverrides.current;
      HttpOverrides.global = null;
      addTearDown(() => HttpOverrides.global = previous);
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      addTearDown(() => server.close(force: true));
      server.listen((req) async {
        if (req.uri.path == '/v1/capabilities') {
          req.response
            ..statusCode = 200
            ..headers.contentType = ContentType.json
            ..write(
              jsonEncode({
                'engine': 'openplayx-asr',
                'engine_version': '1.0',
                'models': [
                  {'id': 'whisper-large-v3', 'revision': 'v1'},
                ],
                'limits': {'max_audio_ms': 600000},
              }),
            );
        } else {
          req.response.statusCode = 404;
        }
        await req.response.close();
      });

      final backend = HttpAsrBackend(
        config: AsrBackendConfig(
          id: 'test-opx',
          kind: 'http',
          protocol: 'openplayx',
          name: 'OpenPlayX',
          url: 'http://127.0.0.1:${server.port}',
          modelId: 'whisper-large-v3',
          allowInsecureHttp: true,
        ),
        token: () async => null,
      );
      expect((await backend.status()).available, isTrue);
    });

    testWidgets(
      'tests connection before save and shows success/failure feedback',
      (tester) async {
        tester.view.physicalSize = const Size(500, 1200);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final db = sqlite3.openInMemory();
        addTearDown(db.close);
        final registry = AsrBackendRegistry(
          db: db,
          models: AsrModelStore(Future.value(null)),
        );
        var shouldSucceed = false;

        await tester.pumpWidget(
          TestApp(
            home: AsrHttpServiceSettingsPage(
              registry: registry,
              testConnection: (_, _) async => AsrBackendStatus(
                available: shouldSucceed,
                reason: shouldSucceed ? null : 'backend_unauthorized',
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.textContaining('必填：服务地址、模型'), findsOneWidget);
        expect(find.byKey(const ValueKey('asr-service-test')), findsOneWidget);

        final urlField = find.descendant(
          of: find.byKey(const ValueKey('asr-service-url')),
          matching: find.byType(EditableText),
        );
        await tester.enterText(urlField, 'https://asr.example.com/v1');
        await tester.pumpAndSettle();

        final testButton = find.byKey(const ValueKey('asr-service-test'));
        await tester.ensureVisible(testButton);
        await tester.tap(testButton);
        await tester.pumpAndSettle();
        expect(find.text('认证失败，请检查访问令牌。'), findsOneWidget);

        shouldSucceed = true;
        await tester.tap(testButton);
        await tester.pumpAndSettle();
        expect(find.text('连接测试通过，保存后生效。'), findsOneWidget);
        // Testing alone does not save to registry.
        expect(registry.list().where((c) => c.kind == 'http'), isEmpty);
      },
    );
  });

  group('[补-10A-03] 语音识别', () {
    testWidgets(
      'shows readiness status per mode and does not switch active backend before unavailable mode is ready',
      (tester) async {
        final db = sqlite3.openInMemory();
        addTearDown(db.close);
        final registry = AsrBackendRegistry(
          db: db,
          models: AsrModelStore(Future.value(null)),
        );

        await tester.pumpWidget(
          TestApp(
            home: Scaffold(
              body: SingleChildScrollView(
                child: AsrSettingsSection(registry: registry),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(registry.defaultBackendId, 'platform');
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('asr-mode-status-platform')),
            matching: find.text('就绪'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('asr-mode-status-embedded')),
            matching: find.text('需下载模型'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('asr-mode-status-http')),
            matching: find.text('需配置服务'),
          ),
          findsOneWidget,
        );

        // Tap unavailable Local model -> expands download section, keeps active
        // backend on 'platform'.
        await tester.tap(find.byKey(const ValueKey('asr-mode-embedded')));
        await tester.pumpAndSettle();
        expect(registry.defaultBackendId, 'platform');
        expect(find.byKey(const ValueKey('asr-models')), findsOneWidget);

        // Tap unconfigured Custom API -> opens service setup page without
        // switching active backend.
        await tester.tap(find.byKey(const ValueKey('asr-mode-http')));
        await tester.pumpAndSettle();
        expect(find.byType(AsrHttpServiceSettingsPage), findsOneWidget);
        expect(registry.defaultBackendId, 'platform');
      },
    );
  });

  group('[补-10A-05] TMDB 设置', () {
    testWidgets(
      'explains data sending for both TMDB service modes',
      (tester) async {
        final library = LibraryService(sqlite3.openInMemory());
        addTearDown(library.close);

        await tester.pumpWidget(
          TestApp(
            home: Scaffold(
              body: SingleChildScrollView(
                child: TmdbSettingsSection(library: library),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('自定义 API Key'), findsOneWidget);
        expect(find.text('本地导入'), findsNothing);
        expect(find.textContaining('由 OpenPlayX 代理查询 TMDB'), findsOneWidget);
        expect(find.textContaining('仅发送片名、年份、ID 和语言'), findsOneWidget);

        await tester.tap(find.byKey(const ValueKey('tmdb-configure')));
        await tester.pumpAndSettle();

        expect(find.text('验证并保存'), findsOneWidget);
        expect(find.text('启用本地导入配置'), findsNothing);
        expect(find.textContaining('用自己的 API Key 直连 TMDB'), findsOneWidget);
        expect(find.textContaining('密钥仅保存在本机'), findsOneWidget);
      },
    );
  });
}
