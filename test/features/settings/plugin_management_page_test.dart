import 'package:openplayx/app/app.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/shared/foundations/theme/app_theme.dart';

import '../../app_test_host.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:openplayx/presentation/assistant/plugins/plugin_management_page.dart';
import 'package:openplayx/presentation/assistant/plugins/plugin_ai_methods.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_section.dart'
    show SettingsRow, SettingsSection;
import 'package:openplayx/presentation/settings/settings_page.dart';
import 'package:openplayx/assistant/plugins/external/external_tools.dart';
import 'package:openplayx/assistant/plugins/external/external_service_setup.dart';
import 'package:openplayx/assistant/plugins/external/official_provider.dart';
import 'package:openplayx/assistant/conversation/assistant_store.dart';
import 'package:openplayx/assistant/voice/voice_settings.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/metadata/tmdb_credentials.dart';
import 'package:openplayx/assistant/plugins/external/external_service_registry.dart';
import 'package:openplayx/assistant/plugins/tools/tool_registry.dart';
import 'package:openplayx/assistant/plugins/plugin_manager.dart';
import 'package:sqlite3/sqlite3.dart' show sqlite3;

import '../../services/plugins/plugin_manager_test.dart' show FakeSources;

class _WebSearchSetup extends ExternalServiceSetup {
  _WebSearchSetup({required super.registry});

  int checks = 0;

  @override
  Future<void> verifyOfficial(OfficialProvider provider, String key) async {
    checks++;
    if (key != 'test-key') {
      throw const ExternalServiceException('Invalid key', code: 'unauthorized');
    }
  }
}

void main() {
  Future<PluginManager> pump(
    WidgetTester tester, {
    Size size = const Size(400, 900),
    FakeSources? sources,
    AssistantStore? assistant,
    ExternalServiceRegistry? external,
    ExternalServiceSetup? externalSetup,
    ExternalTools? externalTools,
    PluginGroup? directGroup,
    ToolRegistry? toolRegistry,
    String? language,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final fake = sources ?? FakeSources();
    // The plugins follow the capability switches of the sources.
    final manager = PluginManager(sources: fake, switches: fake.switches);
    addTearDown(manager.dispose);
    await tester.runAsync(manager.refresh);
    final setup =
        externalSetup ??
        ExternalServiceSetup(
          registry:
              external ??
              (ExternalServiceRegistry(db: sqlite3.openInMemory())
                ..loaded = true),
        );
    final db = sqlite3.openInMemory();
    final library = LibraryService(db, configuration: assistant?.configuration);
    addTearDown(db.close);
    Widget groupPage(PluginGroup group) => PluginGroupPage(
      key: ValueKey('plugin-group-page-${group.name}'),
      group: group,
      manager: manager,
      toolRegistry: toolRegistry,
      externalTools: externalTools,
      setup: setup,
      sources: manager.sources,
      assistantStore: assistant,
      tmdbUsesPlatform: () =>
          TmdbConfig.fromSettings(library.metadata.setting).usePlatform,
      openEditor: pluginEditorOpener(
        library: library,
        verifyTmdbToken: (_) async {},
      ),
    );
    final home = directGroup == null
        ? SettingsPage(
            library: library,
            aiGroupBuilder: groupPage,
            plugins: manager,
            externalServices: setup.registry,
            toolRegistry: toolRegistry,
          )
        : groupPage(directGroup);
    await tester.pumpWidget(
      language == null
          ? TestApp(home: home)
          : OpenPlayXApp(
              appearance: AppThemeController(initialLanguage: language),
              home: home,
            ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    return manager;
  }

  Future<void> openGroup(WidgetTester tester, String name) async {
    final entry = find.byKey(ValueKey('plugin-group-$name'));
    await tester.ensureVisible(entry);
    await tester.tap(entry);
    await tester.pumpAndSettle();
  }

  Future<void> openPlugins(WidgetTester tester) async {
    final entry = find.byKey(const ValueKey('settings-plugins'));
    await tester.ensureVisible(entry);
    await tester.tap(entry);
    await tester.pumpAndSettle();
  }

  Future<void> verifyToolDisclosure(WidgetTester tester, String name) async {
    final toggle = find.byKey(const ValueKey('ai-tools-details-toggle'));
    final details = find.textContaining(name);
    expect(find.text('展开查看 AI 工具高级信息说明'), findsOneWidget);
    expect(details, findsNothing);
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(find.text('收起 AI 工具高级信息说明'), findsOneWidget);
    expect(details, findsOneWidget);
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(details, findsNothing);
  }

  testWidgets('subtitle advanced information lists available AI tools', (
    tester,
  ) async {
    final registry = ToolRegistry();
    const available = [
      'speech_recognition_status',
      'subtitle_generate',
      'transcript_generate',
      'subtitle_task_get',
      'subtitle_save',
    ];
    for (final name in [...available, 'subtitle_task_cancel', 'media_probe']) {
      registry.register(
        RegisteredTool(
          name,
          '',
          const {},
          (_) async => {},
          available: () => name != 'subtitle_task_cancel',
        ),
      );
    }

    await pump(tester, toolRegistry: registry);
    await openPlugins(tester);
    await openGroup(tester, 'subtitleRecognition');
    final advanced = find.text('高级信息');
    await tester.ensureVisible(advanced);
    await tester.tap(advanced);
    await tester.pumpAndSettle();

    final tools = tester.widget<AiToolMethodsSection>(
      find.byType(AiToolMethodsSection),
    );
    final l = AppLocalizations.of(
      tester.element(find.byType(AiToolMethodsSection)),
    );
    expect(find.text(l.plgLocation), findsNothing);
    expect(find.text(l.plgDependencies), findsNothing);
    expect(find.byType(PluginStatusBadges), findsNothing);
    expect(find.text(l.catAsrSummary), findsOneWidget);
    expect(tools.title, 'AI 工具');
    expect(tools.methods.map((tool) => tool.name), available);
    expect(find.byKey(const ValueKey('plugin-runtime')), findsNothing);
  });

  for (final brightness in Brightness.values) {
    testWidgets(
      'plugin origin badges have readable contrast in ${brightness.name}',
      (tester) async {
        await tester.pumpWidget(
          ShadApp(
            theme: AppTheme.build(brightness),
            darkTheme: AppTheme.build(brightness),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Scaffold(
              body: Row(
                children: [
                  PluginOriginBadge.preset(),
                  PluginOriginBadge.local(),
                  PluginOriginBadge.custom(),
                ],
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final badges = find.byType(PluginOriginBadge);
        expect(badges, findsNWidgets(3));
        for (var i = 0; i < 3; i++) {
          final badge = badges.at(i);
          final text = tester.widget<Text>(
            find.descendant(of: badge, matching: find.byType(Text)),
          );
          final container = tester.widget<Container>(
            find.descendant(of: badge, matching: find.byType(Container)),
          );
          final decoration = container.decoration! as BoxDecoration;
          final card = ShadTheme.of(tester.element(badge)).colorScheme.card;
          final fill = decoration.color!.computeLuminance();
          final ink = text.style!.color!.computeLuminance();
          final outline = (decoration.border! as Border).top.color
              .computeLuminance();
          final surface = card.computeLuminance();

          double contrast(double a, double b) =>
              a > b ? (a + .05) / (b + .05) : (b + .05) / (a + .05);

          expect(contrast(ink, fill), greaterThanOrEqualTo(7));
          expect(contrast(outline, surface), greaterThanOrEqualTo(3));
        }
      },
    );
  }

  testWidgets(
    'Plugins groups adjacent entries and shows built-in capabilities by default',
    (tester) async {
      final db = sqlite3.openInMemory();
      final setup = ExternalServiceSetup(
        registry: ExternalServiceRegistry(db: db),
      );
      final registry = ToolRegistry();
      registry.register(
        RegisteredTool('nfo_read', 'Read NFO metadata', const {
          'resource_ref': ToolField('string', required: true),
        }, (_) async => {}),
      );
      final externalTools = ExternalTools(registry: registry, setup: setup);
      addTearDown(db.close);
      addTearDown(externalTools.dispose);
      await externalTools.start(recheck: false);
      await pump(
        tester,
        externalSetup: setup,
        externalTools: externalTools,
        toolRegistry: registry,
      );
      expect(find.byKey(const ValueKey('settings-tmdb')), findsNothing);
      expect(find.byKey(const ValueKey('plugin-group-external')), findsNothing);
      expect(
        find.byKey(const ValueKey('assistant-advanced-settings')),
        findsNothing,
      );
      await openPlugins(tester);
      final order = [
        for (final group in [
          'assistant',
          'subtitleRecognition',
          'opensubtitles',
          'metadataLookup',
          'web',
          'mcp',
          'sources',
          'mediaProcessing',
        ])
          tester.getCenter(find.byKey(ValueKey('plugin-group-$group'))).dy,
      ];
      expect(order, List.of(order)..sort());
      expect(
        find.byKey(const ValueKey('plugins-built-in-expand')),
        findsNothing,
      );
      expect(
        find.byKey(const ValueKey('plugins-built-in-collapse')),
        findsNothing,
      );
      for (final (first, others) in [
        ('assistant', ['subtitleRecognition', 'opensubtitles']),
        ('web', ['mcp']),
        ('sources', ['mediaProcessing']),
      ]) {
        final section = find.ancestor(
          of: find.byKey(ValueKey('plugin-group-$first')),
          matching: find.byType(SettingsSection),
        );
        for (final other in others) {
          expect(
            find.descendant(
              of: section,
              matching: find.byKey(ValueKey('plugin-group-$other')),
            ),
            findsOneWidget,
          );
        }
        expect(
          find.descendant(of: section, matching: find.byType(Divider)),
          findsNWidgets(others.length),
        );
      }
      await openGroup(tester, 'metadataLookup');
      for (final provider in [
        OfficialProvider.tvmaze,
        OfficialProvider.anilist,
      ]) {
        final row = find.byKey(ValueKey('external-service-${provider.id}'));
        expect(row, findsOneWidget);
        final ai = find.descendant(of: row, matching: find.text('AI'));
        expect(ai, findsNothing);
        expect(
          find.descendant(of: row, matching: find.textContaining('公共服务')),
          findsOneWidget,
        );
        expect(
          find.byKey(ValueKey('external-status-${provider.id}')),
          findsNothing,
        );
        expect(
          find.descendant(of: row, matching: find.text('已配置')),
          findsNothing,
        );
        expect(
          find.byKey(ValueKey('plugin-provider-${provider.name}')),
          findsNothing,
        );
        await tester.tap(row);
        await tester.pumpAndSettle();
        final methods = tester.widget<AiToolMethodsSection>(
          find.byType(AiToolMethodsSection),
        );
        expect(methods.title, 'AI 工具');
        final name = 'official_${provider.name}_${provider.tool}';
        expect(methods.methods.map((method) => method.name), [name]);
        await verifyToolDisclosure(tester, name);
        expect(
          find.byKey(const ValueKey('external-tools-toggle')),
          findsNothing,
        );
        expect(find.byKey(const ValueKey('external-recheck')), findsNothing);
        expect(find.byKey(const ValueKey('external-remove')), findsNothing);
        await tester.tap(find.byTooltip('返回'));
        await tester.pumpAndSettle();
      }
      expect(
        find.byKey(const ValueKey('plugin-provider-tavily')),
        findsNothing,
      );
      final tmdb = find.byKey(const ValueKey('settings-tmdb'));
      final metadataList = find.ancestor(
        of: tmdb,
        matching: find.byType(SettingsSection),
      );
      expect(metadataList, findsOneWidget);
      expect(
        find.descendant(of: metadataList, matching: find.byType(Divider)),
        findsNWidgets(2),
      );
      expect(
        tester.widget<SettingsSection>(metadataList).children,
        hasLength(3),
      );
      for (final provider in [
        OfficialProvider.tvmaze,
        OfficialProvider.anilist,
      ]) {
        expect(
          find.descendant(
            of: metadataList,
            matching: find.byKey(ValueKey('external-service-${provider.id}')),
          ),
          findsOneWidget,
        );
      }
      final nfo = find.byKey(const ValueKey('plugin-row-metadata.nfo'));
      expect(nfo, findsOneWidget);
      expect(find.descendant(of: metadataList, matching: nfo), findsNothing);
      expect(
        find.descendant(of: tmdb, matching: find.textContaining('平台预设')),
        findsOneWidget,
      );
      await tester.tap(nfo);
      await tester.pumpAndSettle();
      expect(find.textContaining('读取媒体文件旁的 NFO'), findsOneWidget);
      expect(find.byKey(const ValueKey('plugin-overview')), findsNothing);
      final nfoMethods = tester.widget<AiToolMethodsSection>(
        find.byType(AiToolMethodsSection),
      );
      expect(nfoMethods.title, 'AI 工具');
      expect(nfoMethods.methods.map((tool) => tool.name), ['nfo_read']);
      await verifyToolDisclosure(tester, 'nfo_read');
      await tester.tap(find.byTooltip('返回'));
      await tester.pumpAndSettle();

      await tester.tap(tmdb);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('tmdb-mode-tabs')), findsNothing);
      expect(find.text('高级信息'), findsNothing);
      await tester.tap(find.byKey(const ValueKey('tmdb-configure')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
          of: find.byKey(const ValueKey('tmdb-token')),
          matching: find.byType(EditableText),
        ),
        'test-tmdb-token',
      );
      await tester.tap(find.byKey(const ValueKey('tmdb-save')));
      await tester.pumpAndSettle();
      await tester.pump(const Duration(seconds: 6));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('返回'));
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: tmdb, matching: find.textContaining('自定义服务')),
        findsOneWidget,
      );

      await tester.tap(tmdb);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('tmdb-platform')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('tmdb-set-platform')));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('返回'));
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: tmdb, matching: find.textContaining('平台预设')),
        findsOneWidget,
      );
    },
  );

  testWidgets('Media processing lists AI methods in advanced information', (
    tester,
  ) async {
    var calls = 0;
    final registry = ToolRegistry();
    for (final name in [
      'media_extract_subtitle',
      'media_read_subtitle',
      'media_probe',
      'media_snapshot',
      'source_browse',
    ]) {
      registry.register(
        RegisteredTool(
          name,
          'Description for $name',
          const {'resource_ref': ToolField('string', required: true)},
          (_) async {
            calls++;
            return {};
          },
          available: () => name != 'media_snapshot',
        ),
      );
    }

    await pump(tester, toolRegistry: registry);
    await openPlugins(tester);
    await openGroup(tester, 'mediaProcessing');
    final extract = find.byKey(
      const ValueKey('plugin-capability-media.extract_subtitle'),
    );
    expect(extract, findsOneWidget);
    expect(find.text('AI'), findsNothing);
    final capabilities = find.ancestor(
      of: extract,
      matching: find.byType(SettingsSection),
    );
    expect(tester.widget<SettingsSection>(capabilities).children, hasLength(6));
    expect(
      find.descendant(of: capabilities, matching: find.byType(Divider)),
      findsNWidgets(5),
    );
    final advanced = find.text('高级信息');
    await tester.ensureVisible(advanced);
    await tester.tap(advanced);
    await tester.pumpAndSettle();
    final tools = tester.widget<AiToolMethodsSection>(
      find.byType(AiToolMethodsSection),
    );
    expect(tools.title, 'AI 工具');
    expect(tools.methods.map((tool) => tool.name), [
      'media_extract_subtitle',
      'media_read_subtitle',
      'media_probe',
    ]);
    expect(find.byKey(const ValueKey('plugin-capabilities')), findsNothing);
    expect(find.byKey(const ValueKey('plugin-runtime')), findsNothing);
    expect(find.byType(PluginStatusBadges), findsNothing);
    expect(
      find.textContaining('Description for media_extract_subtitle'),
      findsOneWidget,
    );
    expect(
      find.textContaining('Description for media_read_subtitle'),
      findsOneWidget,
    );
    expect(find.textContaining('resource_ref'), findsNWidgets(3));
    expect(calls, 0);
    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();
    expect(extract, findsOneWidget);

    expect(find.byKey(const ValueKey('plugin-row-media.ffmpeg')), findsNothing);
  });

  testWidgets('wide media processing shows the six capabilities in one pane', (
    tester,
  ) async {
    await pump(
      tester,
      size: const Size(1400, 1000),
      directGroup: PluginGroup.mediaProcessing,
    );
    final capabilities = find.byWidgetPredicate((widget) {
      final key = widget.key;
      return key is ValueKey<String> &&
          key.value.startsWith('plugin-capability-media.');
    });
    expect(capabilities, findsNWidgets(6));
    expect(find.byKey(const ValueKey('plugin-row-media.ffmpeg')), findsNothing);
    expect(find.byKey(const ValueKey('plugin-detail-empty')), findsNothing);
  });

  testWidgets('configured external services are listed with their tools', (
    tester,
  ) async {
    final db = sqlite3.openInMemory();
    addTearDown(db.close);
    final registry = ExternalServiceRegistry(db: db);
    await registry.save(
      const ExternalService(
        id: 'ext-1',
        name: '家里下载',
        baseUrl: 'https://bt.example.test',
        endpoint: 'https://bt.example.test/api/mcp',
        serverName: 'openplayx-bittorrent',
        serverTitle: 'OpenPlayX BitTorrent',
        tools: ['create_plan', 'start_download'],
        toolDefs: [
          {
            'name': 'create_plan',
            'inputSchema': {'type': 'object'},
          },
          {
            'name': 'start_download',
            'inputSchema': {'type': 'object'},
          },
        ],
        available: true,
      ),
    );
    final toolRegistry = ToolRegistry();
    final setup = ExternalServiceSetup(registry: registry);
    final externalTools = ExternalTools(setup: setup, registry: toolRegistry);
    externalTools.sync();
    addTearDown(externalTools.dispose);
    expect(externalTools.registeredNames('ext-1'), hasLength(2));
    await pump(
      tester,
      size: const Size(1400, 1000),
      externalSetup: setup,
      externalTools: externalTools,
      toolRegistry: toolRegistry,
    );
    await openPlugins(tester);
    expect(find.text('MCP 扩展'), findsOneWidget);
    await openGroup(tester, 'mcp');
    expect(find.text('MCP 扩展'), findsOneWidget);
    expect(find.text('已连接服务'), findsOneWidget);
    expect(find.text('AI'), findsNothing);
    expect(
      find.byKey(const ValueKey('external-service-ext-1')),
      findsOneWidget,
    );
    expect(find.textContaining('2 个工具'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('external-service-ext-1')));
    await tester.pump();
    final aiSwitch = find.byKey(const ValueKey('external-ai-switch'));
    expect(registry.allowsAi('ext-1'), isTrue);
    await tester.tap(aiSwitch);
    await tester.pumpAndSettle();
    expect(registry.allowsAi('ext-1'), isFalse);
    await tester.tap(aiSwitch);
    await tester.pumpAndSettle();
    expect(registry.allowsAi('ext-1'), isTrue);
    expect(find.text('工具（2 个）'), findsOneWidget);
    expect(find.text('start_download'), findsNothing);
    expect(find.text('展开查看 AI 工具高级信息说明'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('external-tools-toggle')));
    await tester.pump();
    expect(find.text('start_download'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('external-remove')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('external-remove-confirm')));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
    expect(registry.services, isEmpty);
    expect(
      find.byKey(const ValueKey('external-configure-empty')),
      findsOneWidget,
    );
    await tester.tap(find.byKey(const ValueKey('external-configure-empty')));
    await tester.pumpAndSettle();
    final connector = find.byKey(const ValueKey('mcp-connect-connector'));
    final manual = find.byKey(const ValueKey('mcp-connect-manual'));
    final methodsSection = find.ancestor(
      of: connector,
      matching: find.byType(SettingsSection),
    );
    expect(
      find.descendant(of: methodsSection, matching: manual),
      findsOneWidget,
    );
    expect(
      find.descendant(of: methodsSection, matching: find.byType(Divider)),
      findsOneWidget,
    );
    await tester.tap(manual);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('external-url')), findsOneWidget);
  });

  Future<void> showUnconfigured(WidgetTester tester) async {
    final toggle = find.byKey(const ValueKey('plugin-unconfigured-toggle'));
    await tester.scrollUntilVisible(
      toggle,
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.ensureVisible(toggle);
    await tester.pumpAndSettle();
    await tester.tap(toggle);
    await tester.pumpAndSettle();
  }

  testWidgets('Tavily shows setup steps and connects for the current session', (
    tester,
  ) async {
    final db = sqlite3.openInMemory();
    addTearDown(db.close);
    final registry = ExternalServiceRegistry(db: db)..loaded = true;
    final setup = _WebSearchSetup(registry: registry);
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    final messenger = tester.binding.defaultBinaryMessenger;
    final launched = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'launch');
      launched.add(call.arguments['url'] as String);
      return true;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final toolRegistry = ToolRegistry();
    toolRegistry.register(
      RegisteredTool('web_fetch', '', const {}, (_) async => {}),
    );
    final externalTools = ExternalTools(setup: setup, registry: toolRegistry);
    await externalTools.start(recheck: false);
    addTearDown(externalTools.dispose);
    await pump(
      tester,
      externalSetup: setup,
      externalTools: externalTools,
      toolRegistry: toolRegistry,
    );
    await openPlugins(tester);
    await openGroup(tester, 'web');
    final openCloud = find.byKey(const ValueKey('web-search-open-cloud'));
    final openCustom = find.byKey(const ValueKey('web-search-open-custom'));
    final save = find.byKey(const ValueKey('web-search-save'));

    await tester.tap(find.text('高级信息'));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<AiToolMethodsSection>(find.byType(AiToolMethodsSection))
          .methods
          .map((method) => method.name),
      ['web_fetch'],
    );
    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();
    await tester.tap(openCloud);
    await tester.pumpAndSettle();
    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(registry.get(WebSearchMode.cloud.serviceId), isNotNull);
    expect(tester.widget<SettingsRow>(openCloud).radioSelected, isTrue);
    await tester.tap(openCustom);
    await tester.pumpAndSettle();
    final input = find.descendant(
      of: find.byKey(const ValueKey('web-search-tavily-key')),
      matching: find.byType(EditableText),
    );
    expect(find.byKey(const ValueKey('web-search-test')), findsNothing);
    expect(find.text('改用平台服务'), findsNothing);
    expect(find.text('配置步骤'), findsOneWidget);
    expect(find.text('验证并连接'), findsOneWidget);
    expect(find.textContaining('完全退出 App 后'), findsOneWidget);
    final getKey = find.byKey(const ValueKey('web-search-get-key'));
    expect(
      tester.getTopLeft(getKey).dy,
      greaterThan(tester.getBottomLeft(save).dy),
    );
    await tester.ensureVisible(getKey);
    await tester.tap(getKey);
    await tester.pumpAndSettle();
    expect(launched, [OfficialProvider.tavilyKeyPage.toString()]);
    expect(setup.checks, 0);
    await tester.ensureVisible(input);
    await tester.enterText(input, 'invalid');
    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(find.text('Invalid key'), findsOneWidget);
    expect(tester.widget<EditableText>(input).controller.text, 'invalid');
    expect(registry.webSearchMode, WebSearchMode.cloud);
    expect(registry.get(WebSearchMode.custom.serviceId), isNull);

    await tester.enterText(input, 'test-key');
    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(setup.checks, 2);
    expect(registry.webSearchMode, WebSearchMode.custom);
    final restarted = ExternalServiceRegistry(db: db);
    await restarted.load();
    expect(restarted.webSearchMode, WebSearchMode.cloud);
    expect(await restarted.token(WebSearchMode.custom.serviceId), isNull);
    expect(tester.widget<SettingsRow>(openCustom).radioSelected, isTrue);
    expect(tester.widget<SettingsRow>(openCloud).radioSelected, isFalse);
    expect(
      find.descendant(of: openCustom, matching: find.textContaining('当前选择')),
      findsOneWidget,
    );
    await tester.tap(find.text('高级信息'));
    await tester.pumpAndSettle();
    final methods = tester.widget<AiToolMethodsSection>(
      find.byType(AiToolMethodsSection),
    );
    expect(methods.methods.map((method) => method.name), [
      'official_tavily_web_search',
      'web_fetch',
    ]);
    expect(find.byKey(const ValueKey('external-recheck')), findsNothing);
    await tester.pump(const Duration(seconds: 6));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();

    await tester.tap(openCloud);
    await tester.pumpAndSettle();
    expect(registry.webSearchMode, WebSearchMode.custom);
    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(registry.webSearchMode, WebSearchMode.cloud);
    expect(await registry.token(WebSearchMode.custom.serviceId), 'test-key');
    await tester.tap(find.text('高级信息'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('external-remove')), findsNothing);
    expect(find.textContaining('mcp_tavily_web_search'), findsOneWidget);
    expect(find.textContaining('web_fetch'), findsOneWidget);
  });

  testWidgets('内部能力 page is read-only and opens the detail', (tester) async {
    await pump(tester, directGroup: PluginGroup.builtIn);
    expect(find.textContaining('默认全部开放'), findsNothing);
    expect(find.textContaining('内置'), findsWidgets);
    // Only configured capabilities show up front; the rest are folded.
    expect(find.byKey(const ValueKey('plugin-row-source.smb')), findsOneWidget);
    expect(find.byKey(const ValueKey('plugin-row-source.plex')), findsNothing);
    await showUnconfigured(tester);
    expect(
      find.byKey(const ValueKey('plugin-row-source.plex')),
      findsOneWidget,
    );
    // Two status dimensions on every row.
    expect(
      find.byKey(const ValueKey('plugin-configured-source.smb')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('plugin-available-source.smb')),
      findsOneWidget,
    );
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('plugin-row-asr.whisper')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('语音识别'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('plugin-row-metadata.tmdb')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.byKey(const ValueKey('plugin-row-model.llm')), findsNothing);
    expect(find.byType(ShadSwitch), findsNothing);
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('plugin-row-source.smb')),
      -200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.byKey(const ValueKey('plugin-row-source.smb')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('plugin-overview')), findsOneWidget);
    // Connections are listed with a count; nothing can be added here.
    expect(find.text('连接（2 个）'), findsOneWidget);
    expect(find.byKey(const ValueKey('plugin-add-instance')), findsNothing);
    expect(find.text('添加实例'), findsNothing);
  });

  testWidgets('status badges wrap instead of overflowing on a phone', (
    tester,
  ) async {
    // English badge labels are the longest; two of them used to overflow the
    // row's trailing slot at phone width.
    await pump(tester, size: const Size(375, 812), language: 'en');
    await openPlugins(tester);
    await openGroup(tester, 'sources');
    final list = find.byType(Scrollable).first;
    for (final id in ['source.local', 'source.onedrive', 'source.dropbox']) {
      await tester.scrollUntilVisible(
        find.byKey(ValueKey('plugin-row-$id')),
        200,
        scrollable: list,
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('source write requires an explicit per-instance opt-in', (
    tester,
  ) async {
    final manager = await pump(
      tester,
      size: const Size(1400, 1000),
      directGroup: PluginGroup.builtIn,
    );
    await tester.tap(find.byKey(const ValueKey('plugin-row-source.smb')));
    await tester.pumpAndSettle();
    const key = ValueKey('source-write-switch-home');
    await tester.scrollUntilVisible(
      find.byKey(key),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(
      manager.aiAllows(
        'source.smb',
        instanceId: 'home',
        capability: 'source.write',
      ),
      isFalse,
    );
    await tester.tap(find.byKey(key));
    await tester.pumpAndSettle();
    expect(
      manager.aiAllows(
        'source.smb',
        instanceId: 'home',
        capability: 'source.write',
      ),
      isTrue,
    );
    expect(
      manager.aiAllows(
        'source.smb',
        instanceId: 'office',
        capability: 'source.write',
      ),
      isFalse,
    );
  });

  testWidgets('wide windows show list and detail without AI or permission '
      'sections', (tester) async {
    await pump(
      tester,
      size: const Size(1400, 1000),
      directGroup: PluginGroup.builtIn,
    );
    // First entry asks for a selection instead of opening an arbitrary one.
    expect(find.byKey(const ValueKey('plugin-detail-empty')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('plugin-row-source.smb')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(const ValueKey('plugin-overview')), findsOneWidget);
    expect(find.byKey(const ValueKey('plugin-ai')), findsNothing);
    expect(find.byKey(const ValueKey('plugin-permissions')), findsNothing);
    expect(find.textContaining('已配置 · 连接待验证'), findsWidgets);
  });

  testWidgets('LLM page is the model settings form', (tester) async {
    final db = sqlite3.openInMemory();
    final configuration = sqlite3.openInMemory();
    addTearDown(db.close);
    addTearDown(configuration.close);
    await pump(
      tester,
      assistant: AssistantStore(db, configuration: configuration),
    );
    expect(find.byKey(const ValueKey('plugin-model-settings')), findsNothing);
    await openPlugins(tester);
    await openGroup(tester, 'assistant');
    await openGroup(tester, 'model');
    expect(find.byKey(const ValueKey('plugin-model-settings')), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('ai-model-fields')),
        matching: find.byType(EditableText),
      ),
      findsNWidgets(3),
    );
    expect(find.byKey(const ValueKey('ai-test')), findsNothing);
    expect(find.byKey(const ValueKey('ai-mode-tabs')), findsNothing);
    expect(find.byKey(const ValueKey('ai-save')), findsOneWidget);
  });
  for (final width in [390.0, 1400.0]) {
    testWidgets(
      'AI chat and voice share an overview with separate editors at width $width',
      (tester) async {
        final db = sqlite3.openInMemory();
        final configuration = sqlite3.openInMemory();
        addTearDown(db.close);
        addTearDown(configuration.close);
        final store = AssistantStore(db, configuration: configuration);
        await pump(tester, size: Size(width, 1000), assistant: store);
        expect(find.text('问问对话模型'), findsNothing);
        await openPlugins(tester);
        expect(find.text('AI 对话与语音输入'), findsOneWidget);
        expect(find.byKey(const ValueKey('plugin-group-model')), findsNothing);
        expect(
          find.byKey(const ValueKey('plugin-group-whisper')),
          findsNothing,
        );
        await openGroup(tester, 'assistant');
        expect(find.text('语言模型'), findsOneWidget);
        expect(find.text('语音输入'), findsOneWidget);
        Finder platformRow(String group) =>
            find.byKey(ValueKey('plugin-platform-$group'));
        void expectModes(String group, {required bool platform}) {
          final builtIn = platformRow(group);
          final custom = find.byKey(ValueKey('plugin-group-$group'));
          final section = find.ancestor(
            of: builtIn,
            matching: find.byType(SettingsSection),
          );
          expect(
            find.descendant(of: section, matching: custom),
            findsOneWidget,
          );
          expect(
            find.descendant(of: section, matching: find.byType(Divider)),
            findsOneWidget,
          );
          expect(tester.widget<SettingsRow>(builtIn).radioSelected, platform);
          expect(tester.widget<SettingsRow>(custom).radioSelected, !platform);
        }

        expectModes('model', platform: true);
        expectModes('whisper', platform: true);
        await openGroup(tester, 'model');
        expect(
          find.byKey(const ValueKey('plugin-model-settings')),
          findsOneWidget,
        );
        expect(find.byKey(const ValueKey('ai-mode-tabs')), findsNothing);
        expect(find.byKey(const ValueKey('voice-mode-tabs')), findsNothing);
        expect(find.byKey(const ValueKey('voice-settings-save')), findsNothing);
        expect(find.byKey(const ValueKey('ai-save')), findsOneWidget);
        expect(find.text('改用平台服务'), findsNothing);
        expect(find.text('高级信息'), findsNothing);
        await tester.tap(find.byTooltip('返回'));
        await tester.pumpAndSettle();
        await openGroup(tester, 'whisper');
        expect(find.text('自定义语音服务'), findsOneWidget);
        expect(
          find.byKey(const ValueKey('plugin-whisper-settings')),
          findsOneWidget,
        );
        expect(find.byKey(const ValueKey('voice-mode-tabs')), findsNothing);
        expect(
          find.byKey(const ValueKey('voice-settings-save')),
          findsOneWidget,
        );
        expect(find.byKey(const ValueKey('ai-mode-tabs')), findsNothing);
        expect(find.byKey(const ValueKey('ai-save')), findsNothing);
        expect(find.byKey(const ValueKey('plugin-detail-empty')), findsNothing);
        expect(find.text('改用平台服务'), findsNothing);
        expect(
          configuration.select(
            "SELECT * FROM settings WHERE namespace='assistant'",
          ),
          isEmpty,
        );
        final voice = VoiceSettings(configuration);
        await store.saveConfig(
          const AssistantConfig(model: 'custom-chat'),
          'chat-key',
        );
        await voice.save(const VoiceConfig(model: 'custom-voice'), 'voice-key');
        for (var i = 0; i < 2; i++) {
          await tester.tap(find.byTooltip('返回'));
          await tester.pumpAndSettle();
        }
        await openGroup(tester, 'assistant');
        expectModes('model', platform: false);
        expectModes('whisper', platform: false);

        for (final group in ['model', 'whisper']) {
          final row = platformRow(group);
          await tester.ensureVisible(row);
          await tester.tap(row);
          await tester.pumpAndSettle();
          expect(
            group == 'model'
                ? store.loadConfig().usePlatform
                : voice.load().usePlatform,
            isFalse,
          );
          await tester.tap(find.text('设为默认'));
          await tester.pumpAndSettle();
          expectModes(group, platform: true);
          expectModes('whisper', platform: group == 'whisper');
        }
        expect(store.loadConfig().usePlatform, isTrue);
        expect(voice.load().usePlatform, isTrue);
        expect(store.loadConfig().model, 'custom-chat');
        expect(voice.load().model, 'custom-voice');
        expect(await store.key(), 'chat-key');
        expect(await voice.key(), 'voice-key');
        await tester.pumpWidget(const SizedBox());
        await tester.pumpAndSettle();
      },
    );
  }
}
