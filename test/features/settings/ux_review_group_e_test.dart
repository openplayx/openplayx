import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/assistant/conversation/assistant_store.dart';
import 'package:openplayx/assistant/conversation/conversation_coordinator.dart';
import 'package:openplayx/assistant/plugins/external/external_file_transfer.dart';
import 'package:openplayx/assistant/plugins/external/external_service_registry.dart';
import 'package:openplayx/assistant/plugins/external/external_service_setup.dart';
import 'package:openplayx/assistant/plugins/external/external_video_capabilities.dart';
import 'package:openplayx/assistant/plugins/external/official_provider.dart';
import 'package:openplayx/assistant/plugins/external_health.dart';
import 'package:openplayx/assistant/plugins/plugin_manager.dart';
import 'package:openplayx/assistant/plugins/tools/tool_registry.dart';
import 'package:openplayx/capabilities/diagnostics/system_health.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/models/text_model.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/presentation/assistant/plugins/external_service_config_page.dart';
import 'package:openplayx/presentation/assistant/plugins/external_service_detail_view.dart';
import 'package:openplayx/presentation/assistant/plugins/plugin_management_page.dart';
import 'package:openplayx/presentation/assistant/state/ai_chat_part.dart';
import 'package:openplayx/presentation/assistant/widgets/ai_tool_execution_group.dart';
import 'package:openplayx/presentation/assistant/widgets/external_download_tasks_view.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';
import '../../services/plugins/plugin_manager_test.dart' show FakeSources;

class _DirectHttpOverrides extends HttpOverrides {}

class _StubSources extends SourceManager {
  _StubSources(this._configs);
  final List<SourceConfig> _configs;

  @override
  List<SourceConfig> get configs => _configs;
}

class _StubModel implements TextModelCapability {
  @override
  Stream<ModelDelta> infer(ModelInferenceRequest request) =>
      const Stream.empty();
}

class _FakeSetup extends ExternalServiceSetup {
  _FakeSetup({
    required super.registry,
    required this.onProbe,
  });

  final Future<ExternalServiceProbe> Function(String rawUrl, String token)
      onProbe;

  @override
  Future<ExternalServiceProbe> probe(String rawUrl, String token) =>
      onProbe(rawUrl, token);
}

Future<HttpServer> _fakeMcpServer({
  required String expectedToken,
  List<Map<String, dynamic>> tools = const [
    {'name': 'search_videos', 'description': 'Search videos'},
  ],
}) async {
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
  server.listen((req) async {
    final res = req.response;
    if (req.uri.path != '/mcp') {
      res.statusCode = 404;
      await res.close();
      return;
    }
    if (req.headers.value('authorization') != 'Bearer $expectedToken') {
      res.statusCode = 401;
      await res.close();
      return;
    }
    final msg = jsonDecode(await utf8.decoder.bind(req).join()) as Map;
    final result = switch (msg['method']) {
      'initialize' => {
        'protocolVersion': '2025-11-25',
        'capabilities': {'tools': <String, Object?>{}},
        'serverInfo': {'name': 'test-mcp', 'title': 'Test MCP', 'version': '1.0'},
      },
      'tools/list' => {'tools': tools},
      _ => <String, Object?>{},
    };
    res.headers.contentType = ContentType.json;
    res.write(
      jsonEncode({'jsonrpc': '2.0', 'id': msg['id'], 'result': result}),
    );
    await res.close();
  });
  return server;
}

SourceConfig _writableSmb(String id, String name) => SourceConfig(
  id: id,
  kind: SourceKind.smb,
  name: name,
  address: 'smb://192.168.1.10/media',
  enabled: true,
);

ExternalService _downloadService({String id = 'ext-dl'}) => ExternalService(
  id: id,
  name: 'Remote Downloader',
  baseUrl: 'https://dl.example.test',
  endpoint: 'https://dl.example.test/mcp',
  serverName: 'dl-srv',
  tools: const ['start_download'],
  toolDefs: const [
    {'name': 'start_download', 'description': 'Create a download job'},
  ],
  available: true,
);

void main() {
  group('08-03 External download confirmation dialog & tool group forwarding', () {
    testWidgets(
      'preserves selection on failure, allows immediate retry, and opens task page on success',
      (tester) async {
        tester.view.physicalSize = const Size(900, 1200);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        final configDb = sqlite3.openInMemory();
        final libDb = sqlite3.openInMemory();
        addTearDown(configDb.close);
        addTearDown(libDb.close);

        final registry = ExternalServiceRegistry(db: configDb)
          ..loaded = true
          ..services = [_downloadService()];
        final sources = _StubSources([
          _writableSmb('src-1', 'Home NAS'),
          _writableSmb('src-2', 'Office NAS'),
        ]);
        final transfers = ExternalFileTransfers(
          db: libDb,
          services: registry,
          sources: sources,
        );

        final capabilities = ExternalVideoCapabilities(
          services: registry,
          sources: sources,
        );
        final item = <String, dynamic>{
          'title': 'Big Buck Bunny 4K',
          'magnet': 'magnet:?xt=urn:btih:abcdef123456',
          'job_id': 'job-1',
        };

        var attempts = 0;
        String? submittedSource;
        String? submittedFolder;

        await tester.pumpWidget(
          TestApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: Center(
                  child: ElevatedButton(
                    key: const ValueKey('open-confirm'),
                    onPressed: () {
                      unawaited(
                        showExternalDownloadConfirmDialog(
                          context,
                          item: item,
                          capabilities: capabilities,
                          transfers: transfers,
                          onSubmit: (sourceId, folder) async {
                            attempts++;
                            submittedSource = sourceId;
                            submittedFolder = folder;
                            if (attempts == 1) {
                              throw Exception('temporary network error');
                            }
                          },
                        ),
                      );
                    },
                    child: const Text('Open'),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const ValueKey('open-confirm')));
        await tester.pumpAndSettle();

        expect(find.text('确认下载任务'), findsOneWidget);
        expect(find.text('目标视频'), findsOneWidget);
        expect(find.text('Big Buck Bunny 4K'), findsOneWidget);
        expect(find.text('目标来源'), findsOneWidget);
        expect(find.text('保存位置'), findsOneWidget);
        expect(find.text('任务摘要'), findsOneWidget);
        expect(find.text('OpenPlayX/Downloads'), findsOneWidget);

        // Select second source and edit folder.
        await tester.tap(find.byKey(const ValueKey('ext-download-source-src-2')));
        await tester.pump();
        await tester.enterText(
          find.byKey(const ValueKey('ext-download-folder-input')),
          'Movies/4K',
        );
        await tester.pump();

        // First attempt fails: dialog stays open, selections preserved, retry shown.
        await tester.tap(find.byKey(const ValueKey('ext-download-confirm-submit')));
        await tester.pumpAndSettle();

        expect(attempts, 1);
        expect(submittedSource, 'src-2');
        expect(submittedFolder, 'Movies/4K');
        expect(
          find.byKey(const ValueKey('ext-download-confirm-error')),
          findsOneWidget,
        );
        expect(find.text('重试'), findsOneWidget);
        expect(find.text('Movies/4K'), findsOneWidget);
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('ext-download-confirm-summary')),
            matching: find.textContaining('Office NAS'),
          ),
          findsOneWidget,
        );

        // Retry succeeds: dialog closes and navigates to ExternalDownloadTasksPage.
        await tester.tap(find.byKey(const ValueKey('ext-download-confirm-submit')));
        await tester.pumpAndSettle();

        expect(attempts, 2);
        expect(submittedSource, 'src-2');
        expect(submittedFolder, 'Movies/4K');
        expect(find.byType(ExternalDownloadTasksPage), findsOneWidget);

        await tester.pumpWidget(const SizedBox());
        await tester.runAsync(transfers.dispose);
      },
    );

    testWidgets(
      'gates submit button when item is ineligible or no writable source exists',
      (tester) async {
        final configDb = sqlite3.openInMemory();
        addTearDown(configDb.close);

        final registry = ExternalServiceRegistry(db: configDb)
          ..loaded = true
          ..services = [_downloadService()];

        // No writable sources.
        final noSourcesCaps = ExternalVideoCapabilities(
          services: registry,
          sources: _StubSources(const []),
        );
        await tester.pumpWidget(
          TestApp(
            home: Scaffold(
              body: ExternalDownloadConfirmDialog(
                item: const {
                  'title': 'Movie A',
                  'magnet': 'magnet:?xt=urn:btih:1111',
                },
                capabilities: noSourcesCaps,
                onSubmit: (_, _) async {},
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey('ext-download-confirm-submit')),
          findsNothing,
        );

        // Writable source exists, but item has no downloadable locator.
        final withSourceCaps = ExternalVideoCapabilities(
          services: registry,
          sources: _StubSources([_writableSmb('src-1', 'Home NAS')]),
        );
        await tester.pumpWidget(
          TestApp(
            home: Scaffold(
              body: ExternalDownloadConfirmDialog(
                item: const {'title': 'Non-downloadable entry'},
                capabilities: withSourceCaps,
                onSubmit: (_, _) async {},
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey('ext-download-confirm-submit')),
          findsNothing,
        );
      },
    );

    testWidgets(
      'AiToolExecutionGroup forwards onCreateDownload and videoCapabilities to cards',
      (tester) async {
        final db = sqlite3.openInMemory();
        final configDb = sqlite3.openInMemory();
        addTearDown(db.close);
        addTearDown(configDb.close);

        final registry = ExternalServiceRegistry(db: configDb)
          ..loaded = true
          ..services = [_downloadService()];
        final sources = _StubSources([_writableSmb('src-1', 'Home NAS')]);
        final capabilities = ExternalVideoCapabilities(
          services: registry,
          sources: sources,
        );

        final coordinator = ConversationCoordinator(
          store: AssistantStore(db, configuration: configDb),
          gateway: ToolGateway(ToolRegistry()),
          model: () async => _StubModel(),
          context: () => <String, dynamic>{},
        );
        addTearDown(coordinator.dispose);

        final turn = ConversationTurn('t1', const [], status: 'completed');
        final toolPart = AiChatPart(
          id: 'p1',
          turn: turn,
          kind: AiPartKind.tool,
          tool: 'search_videos',
          phase: AiToolPhase.success,
          data: const {
            'results': [
              {
                'title': 'Sample Film',
                'magnet': 'magnet:?xt=urn:btih:deadbeef',
              },
            ],
          },
        );

        Map<String, dynamic>? createdItem;
        await tester.pumpWidget(
          TestApp(
            home: Scaffold(
              body: SingleChildScrollView(
                child: AiToolExecutionGroup(
                  parts: [toolPart],
                  coordinator: coordinator,
                  videoCapabilities: capabilities,
                  onCreateDownload: (item) async {
                    createdItem = item;
                  },
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Expand group, then expand child tool card.
        await tester.tap(find.byKey(const ValueKey('tool-group-disclosure')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('p1')));
        await tester.pumpAndSettle();

        final createButton = find.byKey(const ValueKey('create-download-task'));
        expect(createButton, findsOneWidget);
        await tester.tap(createButton);
        await tester.pumpAndSettle();

        expect(createdItem?['title'], 'Sample Film');
      },
    );
  });

  group('09-02.1-子1 External service status, persistence, health & badges', () {
    test('ExternalService.status maps error codes accurately and round-trips JSON/DB', () async {
      ExternalService make({required bool available, String? code}) =>
          ExternalService(
            id: 's1',
            name: 'My Service',
            baseUrl: 'https://s.example.test',
            endpoint: 'https://s.example.test/mcp',
            serverName: 'srv',
            available: available,
            lastErrorCode: code,
          );

      expect(
        make(available: true, code: 'unauthorized').status,
        ExternalServiceStatus.available,
      );
      for (final code in ['unauthorized', 'token_missing', 'external_unauthorized']) {
        expect(
          make(available: false, code: code).status,
          ExternalServiceStatus.needsAuth,
        );
      }
      for (final code in [
        'timeout',
        'unreachable',
        'tls_failed',
        'network_unavailable',
        'external_timeout',
        'external_unreachable',
      ]) {
        expect(
          make(available: false, code: code).status,
          ExternalServiceStatus.connectionFailed,
        );
      }
      expect(
        make(available: false, code: null).status,
        ExternalServiceStatus.unknown,
      );
      expect(
        make(available: false, code: 'incompatible').status,
        ExternalServiceStatus.unknown,
      );

      final failed = make(available: false, code: 'unauthorized');
      final roundTripped = ExternalService.fromJson(failed.toJson());
      expect(roundTripped.lastErrorCode, 'unauthorized');
      expect(roundTripped.status, ExternalServiceStatus.needsAuth);

      final cleared = failed.copyWith(available: true, clearError: true);
      expect(cleared.lastErrorCode, isNull);
      expect(cleared.status, ExternalServiceStatus.available);

      // Idempotent migration on legacy external_services table without last_error_code.
      final db = sqlite3.openInMemory();
      addTearDown(db.close);
      db.execute('''CREATE TABLE external_services (
        id TEXT PRIMARY KEY, name TEXT NOT NULL,
        base_url TEXT NOT NULL, endpoint TEXT NOT NULL,
        server_name TEXT NOT NULL DEFAULT '',
        server_title TEXT NOT NULL DEFAULT '',
        version TEXT NOT NULL DEFAULT '',
        tools_json TEXT NOT NULL DEFAULT '[]',
        tool_defs_json TEXT NOT NULL DEFAULT '[]',
        available INTEGER NOT NULL DEFAULT 0,
        checked_at TEXT,
        created INTEGER NOT NULL, token TEXT)''');
      db.execute('PRAGMA user_version = 6');
      ConfigurationDatabase.initialize(db);
      ConfigurationDatabase.initialize(db); // idempotent second call

      final registry = ExternalServiceRegistry(db: db);
      await registry.save(failed, token: 'tok');
      final reloaded = ExternalServiceRegistry(db: db);
      await reloaded.load();
      expect(reloaded.get('s1')!.lastErrorCode, 'unauthorized');
      expect(reloaded.get('s1')!.status, ExternalServiceStatus.needsAuth);
    });

    test('ExternalServiceSetup populates error codes and updates lastErrorCode on recheck', () async {
      final db = sqlite3.openInMemory();
      addTearDown(db.close);
      final registry = ExternalServiceRegistry(db: db);
      final setup = ExternalServiceSetup(
        registry: registry,
        http: () => HttpOverrides.runWithHttpOverrides(
          HttpClient.new,
          _DirectHttpOverrides(),
        ),
      );

      await expectLater(
        setup.probe('not-a-url', 'tok'),
        throwsA(
          isA<ExternalServiceException>().having(
            (e) => e.code,
            'code',
            'invalid_url',
          ),
        ),
      );
      await expectLater(
        setup.probe('http://example.com', 'tok'),
        throwsA(
          isA<ExternalServiceException>().having(
            (e) => e.code,
            'code',
            'https_required',
          ),
        ),
      );
      await expectLater(
        setup.probe('https://example.com', '   '),
        throwsA(
          isA<ExternalServiceException>().having(
            (e) => e.code,
            'code',
            'token_missing',
          ),
        ),
      );

      final server = await _fakeMcpServer(expectedToken: 'good-secret');
      final url = 'http://127.0.0.1:${server.port}';
      final probe = await setup.probe(url, 'good-secret');
      final saved = await setup.save(probe, 'good-secret');
      expect(saved.available, isTrue);
      expect(saved.lastErrorCode, isNull);

      // Update stored token to invalid and recheck -> unauthorized persisted.
      await registry.save(saved, token: 'wrong-secret');
      await expectLater(
        setup.recheck(registry.get(saved.id)!),
        throwsA(
          isA<ExternalServiceException>().having(
            (e) => e.code,
            'code',
            'unauthorized',
          ),
        ),
      );
      expect(registry.get(saved.id)!.available, isFalse);
      expect(registry.get(saved.id)!.lastErrorCode, 'unauthorized');
      expect(registry.get(saved.id)!.status, ExternalServiceStatus.needsAuth);

      // Restore valid token and recheck -> error cleared.
      await registry.save(registry.get(saved.id)!, token: 'good-secret');
      final recovered = await setup.recheck(registry.get(saved.id)!);
      expect(recovered.available, isTrue);
      expect(recovered.lastErrorCode, isNull);
      expect(recovered.status, ExternalServiceStatus.available);

      // Stop server -> unreachable persisted.
      await server.close(force: true);
      await expectLater(
        setup.recheck(recovered),
        throwsA(
          isA<ExternalServiceException>().having(
            (e) => e.code,
            'code',
            'unreachable',
          ),
        ),
      );
      expect(registry.get(saved.id)!.status, ExternalServiceStatus.connectionFailed);
    });

    test('external_health maps skipped service statuses and token_missing accurately', () async {
      expect(
        classifyExternalError(
          const ExternalServiceException('missing', code: 'token_missing'),
        ),
        HealthEvidence.accessDenied,
      );

      final db = sqlite3.openInMemory();
      addTearDown(db.close);
      final registry = ExternalServiceRegistry(db: db)
        ..loaded = true
        ..services = [
          ExternalService(
            id: OfficialProvider.tavily.id,
            name: 'Tavily',
            baseUrl: 'https://api.tavily.com',
            endpoint: 'https://api.tavily.com/search',
            serverName: 'tavily',
            available: false,
            lastErrorCode: 'external_unauthorized',
          ),
          ExternalService(
            id: OfficialProvider.tvmaze.id,
            name: 'TVMaze',
            baseUrl: 'https://api.tvmaze.com',
            endpoint: 'https://api.tvmaze.com',
            serverName: 'tvmaze',
            available: false,
            lastErrorCode: 'external_timeout',
          ),
          ExternalService(
            id: OfficialProvider.anilist.id,
            name: 'AniList',
            baseUrl: 'https://graphql.anilist.co',
            endpoint: 'https://graphql.anilist.co',
            serverName: 'anilist',
            available: false,
            lastErrorCode: 'external_unreachable',
          ),
          const ExternalService(
            id: 'connector:c1:s1',
            name: 'Connector Unknown',
            baseUrl: 'https://c.invalid',
            endpoint: 'https://c.invalid/mcp',
            serverName: 'c',
            available: false,
          ),
        ];

      final reading = await probeExternalHealth(
        manager: null,
        modelStore: null,
        registry: registry,
      );
      final byService = {
        for (final item in reading.services) item.serviceId: item,
      };
      expect(
        byService[OfficialProvider.tavily.id]?.evidence,
        HealthEvidence.accessDenied,
      );
      expect(
        byService[OfficialProvider.tvmaze.id]?.evidence,
        HealthEvidence.timedOut,
      );
      expect(
        byService[OfficialProvider.anilist.id]?.evidence,
        HealthEvidence.networkUnavailable,
      );
      expect(
        byService['connector:c1:s1']?.evidence,
        HealthEvidence.unchecked,
      );
    });

    testWidgets('PluginGroupPage renders distinct status badges for all 4 states', (
      tester,
    ) async {
      final db = sqlite3.openInMemory();
      addTearDown(db.close);
      final registry = ExternalServiceRegistry(db: db)
        ..loaded = true
        ..services = const [
          ExternalService(
            id: 's-ok',
            name: 'Service OK',
            baseUrl: 'https://ok.test',
            endpoint: 'https://ok.test/mcp',
            serverName: 'ok',
            available: true,
          ),
          ExternalService(
            id: 's-auth',
            name: 'Service Auth',
            baseUrl: 'https://auth.test',
            endpoint: 'https://auth.test/mcp',
            serverName: 'auth',
            available: false,
            lastErrorCode: 'unauthorized',
          ),
          ExternalService(
            id: 's-net',
            name: 'Service Net',
            baseUrl: 'https://net.test',
            endpoint: 'https://net.test/mcp',
            serverName: 'net',
            available: false,
            lastErrorCode: 'unreachable',
          ),
          ExternalService(
            id: 's-unk',
            name: 'Service Unknown',
            baseUrl: 'https://unk.test',
            endpoint: 'https://unk.test/mcp',
            serverName: 'unk',
            available: false,
          ),
        ];
      final fakeSources = FakeSources();
      final manager = PluginManager(
        sources: fakeSources,
        switches: fakeSources.switches,
      );
      addTearDown(manager.dispose);

      await tester.pumpWidget(
        TestApp(
          home: PluginGroupPage(
            group: PluginGroup.external,
            manager: manager,
            setup: ExternalServiceSetup(registry: registry),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.descendant(
          of: find.byKey(const ValueKey('external-status-s-ok')),
          matching: find.text('可用'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('external-status-s-auth')),
          matching: find.text('需要授权'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('external-status-s-net')),
          matching: find.text('连接失败'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('external-status-s-unk')),
          matching: find.text('状态未知'),
        ),
        findsOneWidget,
      );
    });
  });

  group('09-03.1-子1 ExternalServiceConfigPage field errors, retry & token redaction', () {
    testWidgets(
      'routes URL/token/global errors inline, preserves inputs, clears on edit, and redacts secrets',
      (tester) async {
        tester.view.physicalSize = const Size(900, 1200);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        final db = sqlite3.openInMemory();
        addTearDown(db.close);
        final registry = ExternalServiceRegistry(db: db)..loaded = true;

        var probeCalls = 0;
        late ExternalServiceException nextError;
        final setup = _FakeSetup(
          registry: registry,
          onProbe: (rawUrl, token) async {
            probeCalls++;
            throw nextError;
          },
        );

        await tester.pumpWidget(
          TestApp(home: ExternalServiceConfigPage(setup: setup)),
        );
        await tester.pumpAndSettle();

        final urlField = find.byKey(const ValueKey('external-url'));
        final tokenField = find.byKey(const ValueKey('external-token'));
        final nameField = find.byKey(const ValueKey('external-name'));
        final connectBtn = find.byKey(const ValueKey('external-connect'));

        await tester.enterText(urlField, 'http://public.example.com');
        await tester.enterText(tokenField, 'super-secret-tok-999');
        await tester.enterText(nameField, 'My Custom MCP');
        await tester.pump();

        // 1) URL error routed inline below external-url.
        nextError = const ExternalServiceException(
          '需要 HTTPS 地址',
          code: 'https_required',
        );
        await tester.scrollUntilVisible(
          connectBtn,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(connectBtn);
        await tester.pumpAndSettle();

        expect(find.byKey(const ValueKey('external-url-error')), findsOneWidget);
        expect(find.byKey(const ValueKey('external-token-error')), findsNothing);
        expect(find.byKey(const ValueKey('external-global-error')), findsNothing);

        // Editing URL clears _urlError and preserves other fields.
        await tester.scrollUntilVisible(
          urlField,
          -200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.enterText(urlField, 'https://public.example.com');
        await tester.pump();
        expect(find.byKey(const ValueKey('external-url-error')), findsNothing);

        // 2) Token error routed inline & secret redacted.
        nextError = const ExternalServiceException(
          'Rejected Bearer super-secret-tok-999 and raw super-secret-tok-999',
          code: 'unauthorized',
        );
        await tester.scrollUntilVisible(
          connectBtn,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(connectBtn);
        await tester.pumpAndSettle();

        final tokenErrFinder = find.byKey(const ValueKey('external-token-error'));
        expect(tokenErrFinder, findsOneWidget);
        final tokenErrText = tester.widget<Text>(tokenErrFinder).data!;
        expect(tokenErrText, isNot(contains('super-secret-tok-999')));
        expect(tokenErrText, contains('[REDACTED]'));
        expect(find.byKey(const ValueKey('external-global-error')), findsNothing);

        // Editing token clears _tokenError.
        await tester.scrollUntilVisible(
          tokenField,
          -200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.enterText(tokenField, 'super-secret-tok-999-v2');
        await tester.pump();
        expect(find.byKey(const ValueKey('external-token-error')), findsNothing);

        // 3) Global error shown in AppAlert.error with retry button & secret redaction.
        nextError = const ExternalServiceException(
          'Timeout using Bearer super-secret-tok-999-v2',
          code: 'timeout',
        );
        await tester.scrollUntilVisible(
          connectBtn,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(connectBtn);
        await tester.pumpAndSettle();

        await tester.scrollUntilVisible(
          find.byKey(const ValueKey('external-global-error')),
          -200,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.byKey(const ValueKey('external-global-error')), findsOneWidget);
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('external-global-error')),
            matching: find.textContaining('super-secret-tok-999-v2'),
          ),
          findsNothing,
        );
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('external-global-error')),
            matching: find.textContaining('[REDACTED]'),
          ),
          findsOneWidget,
        );
        expect(find.byKey(const ValueKey('external-global-retry')), findsOneWidget);

        // Tapping retry re-invokes probe while preserving inputs.
        final callsBeforeRetry = probeCalls;
        await tester.tap(find.byKey(const ValueKey('external-global-retry')));
        await tester.pumpAndSettle();
        expect(probeCalls, callsBeforeRetry + 1);
        expect(find.text('My Custom MCP'), findsOneWidget);
      },
    );
  });

  group('09-04.1-子1 ExternalServiceDetailView default-collapsed raw tools', () {
    testWidgets(
      'displays name, status, exact tool count initially and toggles raw tools on tap',
      (tester) async {
        final db = sqlite3.openInMemory();
        addTearDown(db.close);
        final registry = ExternalServiceRegistry(db: db)
          ..loaded = true
          ..services = const [
            ExternalService(
              id: 'ext-detail-1',
              name: 'Media Helper',
              baseUrl: 'https://helper.example.test',
              endpoint: 'https://helper.example.test/mcp',
              serverName: 'helper',
              tools: ['alpha_tool', 'beta_tool'],
              toolDefs: [
                {
                  'name': 'alpha_tool',
                  'description': 'Alpha description',
                  'annotations': {'readOnlyHint': true},
                },
                {
                  'name': 'beta_tool',
                  'description': 'Beta description',
                },
              ],
              available: false,
              lastErrorCode: 'timeout',
            ),
          ];

        await tester.pumpWidget(
          TestApp(
            home: Scaffold(
              body: ExternalServiceDetailView(
                setup: ExternalServiceSetup(registry: registry),
                serviceId: 'ext-detail-1',
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Always visible on initial render: service name, status badge, exact tool count.
        expect(find.text('Media Helper'), findsOneWidget);
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('external-detail-status-ext-detail-1')),
            matching: find.text('连接失败'),
          ),
          findsOneWidget,
        );
        expect(find.text('工具（2 个）'), findsOneWidget);
        expect(find.byKey(const ValueKey('external-tools-toggle')), findsOneWidget);

        // Raw tools are collapsed by default.
        expect(find.text('alpha_tool'), findsNothing);
        expect(find.text('beta_tool'), findsNothing);

        // Expand raw tools.
        await tester.tap(find.byKey(const ValueKey('external-tools-toggle')));
        await tester.pumpAndSettle();
        expect(find.text('alpha_tool'), findsOneWidget);
        expect(find.text('Alpha description'), findsOneWidget);
        expect(find.text('beta_tool'), findsOneWidget);
        expect(find.textContaining('Beta description'), findsOneWidget);

        // Collapse again.
        await tester.tap(find.byKey(const ValueKey('external-tools-toggle')));
        await tester.pumpAndSettle();
        expect(find.text('alpha_tool'), findsNothing);
      },
    );
  });
}
