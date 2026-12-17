import 'package:openplayx/app/app.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/shared/foundations/theme/app_theme.dart';

import '../../app_test_host.dart';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:openplayx/presentation/assistant/plugins/plugin_management_page.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_section.dart'
    show SettingsSection;
import 'package:openplayx/presentation/settings/settings_page.dart';
import 'package:openplayx/assistant/plugins/external/external_tools.dart';
import 'package:openplayx/assistant/plugins/external/external_service_setup.dart';
import 'package:openplayx/assistant/plugins/external/official_provider.dart';
import 'package:openplayx/assistant/conversation/assistant_store.dart';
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
    final library = LibraryService(db);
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
      openEditor: pluginEditorOpener(library: library),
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
    await tester.tap(find.byKey(ValueKey('plugin-group-$name')));
    await tester.pumpAndSettle();
  }

  Future<void> openPlugins(WidgetTester tester) async {
    final entry = find.byKey(const ValueKey('settings-plugins'));
    await tester.ensureVisible(entry);
    await tester.tap(entry);
    await tester.pumpAndSettle();
  }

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

  testWidgets('Settings puts all nine categories behind Plugins', (
    tester,
  ) async {
    final db = sqlite3.openInMemory();
    final setup = ExternalServiceSetup(
      registry: ExternalServiceRegistry(db: db),
    );
    final registry = ToolRegistry();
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
        'subtitleRecognition',
        'metadataLookup',
        'metadataExtraction',
        'web',
        'mcp',
        'sources',
        'mediaProcessing',
        'model',
        'whisper',
      ])
        tester.getCenter(find.byKey(ValueKey('plugin-group-$group'))).dy,
    ];
    expect(order, List.of(order)..sort());
    await openGroup(tester, 'metadataLookup');
    for (final provider in [
      OfficialProvider.tvmaze,
      OfficialProvider.anilist,
    ]) {
      final row = find.byKey(ValueKey('external-service-${provider.id}'));
      expect(row, findsOneWidget);
      final ai = find.descendant(of: row, matching: find.text('AI'));
      expect(ai, findsOneWidget);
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
    }
    expect(find.byKey(const ValueKey('plugin-provider-tavily')), findsNothing);
    final tmdb = find.byKey(const ValueKey('settings-tmdb'));
    final metadataList = find.ancestor(
      of: tmdb,
      matching: find.byType(SettingsSection),
    );
    expect(metadataList, findsOneWidget);
    expect(tester.widget<SettingsSection>(metadataList).children, hasLength(3));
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
    final badge = find.descendant(
      of: tmdb,
      matching: find.byType(PluginOriginBadge),
    );
    expect(badge, findsOneWidget);
    expect(
      find.descendant(of: badge, matching: find.text('预置')),
      findsOneWidget,
    );
    expect(
      tester.getCenter(badge).dx,
      lessThan(tester.getCenter(find.text('TMDB')).dx),
    );
    await tester.tap(tmdb);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('tmdb-mode-tabs')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('tmdb-tab-local')));
    await tester.pumpAndSettle();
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
    await tester.tap(find.byKey(const ValueKey('tmdb-enable-mode')));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: tmdb, matching: find.text('自定义')),
      findsOneWidget,
    );

    await tester.tap(tmdb);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('tmdb-tab-cloud')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('tmdb-enable-mode')));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: tmdb, matching: find.text('预置')),
      findsOneWidget,
    );
  });

  testWidgets(
    'AI badge opens only the selected capability’s registered methods',
    (tester) async {
      var calls = 0;
      final registry = ToolRegistry();
      for (final name in [
        'media_extract_subtitle',
        'media_read_subtitle',
        'media_probe',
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
          ),
        );
      }

      await pump(tester, toolRegistry: registry);
      await openPlugins(tester);
      await openGroup(tester, 'mediaProcessing');
      final extract = find.byKey(
        const ValueKey('plugin-capability-media.extract_subtitle'),
      );
      final badge = find.descendant(of: extract, matching: find.text('AI'));
      expect(badge, findsOneWidget);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('plugin-capability-media.snapshot')),
          matching: find.text('AI'),
        ),
        findsNothing,
      );
      await tester.tap(badge);
      await tester.pumpAndSettle();
      expect(find.text('AI 调用方法'), findsOneWidget);
      expect(
        find.textContaining('Description for media_extract_subtitle'),
        findsOneWidget,
      );
      expect(
        find.textContaining('Description for media_read_subtitle'),
        findsOneWidget,
      );
      expect(find.textContaining('media_probe'), findsNothing);
      expect(find.textContaining('source_browse'), findsNothing);
      expect(calls, 0);
      await tester.tap(find.byTooltip('返回'));
      await tester.pumpAndSettle();
      expect(extract, findsOneWidget);

      expect(
        find.byKey(const ValueKey('plugin-row-media.ffmpeg')),
        findsNothing,
      );
    },
  );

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
    final registry = ExternalServiceRegistry(db: sqlite3.openInMemory())
      ..loaded = true
      ..services = const [
        ExternalService(
          id: 'ext-1',
          name: '家里下载',
          baseUrl: 'https://bt.example.test',
          endpoint: 'https://bt.example.test/api/mcp',
          serverName: 'openplayx-bittorrent',
          serverTitle: 'OpenPlayX BitTorrent',
          tools: ['create_plan', 'start_download'],
          available: true,
        ),
      ];
    await pump(tester, size: const Size(1400, 1000), external: registry);
    await openPlugins(tester);
    expect(find.text('自定义插件'), findsOneWidget);
    await openGroup(tester, 'mcp');
    expect(find.text('自定义插件'), findsOneWidget);
    expect(find.textContaining('MCP 协议'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('external-service-ext-1')),
      findsOneWidget,
    );
    expect(find.textContaining('2 个工具'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('external-service-ext-1')));
    await tester.pump();
    expect(find.text('工具（2 个）'), findsOneWidget);
    expect(find.text('start_download'), findsNothing);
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

  testWidgets('web search combines cloud and Tavily with explicit activation', (
    tester,
  ) async {
    final registry = ExternalServiceRegistry(db: sqlite3.openInMemory())
      ..loaded = true;
    final setup = _WebSearchSetup(registry: registry);
    await pump(tester, externalSetup: setup);
    await openPlugins(tester);
    await openGroup(tester, 'web');

    final save = find.byKey(const ValueKey('web-search-save'));
    final cloud = find.byKey(const ValueKey('web-search-cloud'));
    final custom = find.byKey(const ValueKey('web-search-custom'));
    final status = find.byKey(const ValueKey('web-search-active-mode'));
    expect(cloud, findsOneWidget);
    expect(custom, findsOneWidget);
    expect(
      find.byKey(const ValueKey('external-service-preset-tavily')),
      findsNothing,
    );
    expect(find.byKey(const ValueKey('plugin-provider-tavily')), findsNothing);
    expect(registry.get(WebSearchMode.cloud.serviceId), isNull);
    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(registry.get(WebSearchMode.cloud.serviceId), isNotNull);
    expect(
      find.descendant(of: status, matching: find.text('生效中')),
      findsOneWidget,
    );

    await tester.tap(custom);
    await tester.pumpAndSettle();
    expect(registry.webSearchMode, WebSearchMode.cloud);
    expect(
      find.descendant(of: status, matching: find.text('未生效')),
      findsOneWidget,
    );
    await tester.enterText(
      find.descendant(
        of: find.byKey(const ValueKey('web-search-tavily-key')),
        matching: find.byType(EditableText),
      ),
      'test-key',
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('web-search-test')));
    await tester.pumpAndSettle();
    expect(setup.checks, 1);
    expect(registry.get(WebSearchMode.custom.serviceId), isNull);
    expect(registry.webSearchMode, WebSearchMode.cloud);
    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(registry.webSearchMode, WebSearchMode.custom);
    expect(
      find.descendant(of: status, matching: find.text('生效中')),
      findsOneWidget,
    );

    await tester.tap(cloud);
    await tester.pumpAndSettle();
    expect(registry.webSearchMode, WebSearchMode.custom);
    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(registry.webSearchMode, WebSearchMode.cloud);
    await tester.tap(custom);
    await tester.pumpAndSettle();
    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(registry.webSearchMode, WebSearchMode.custom);
    expect(setup.checks, 2, reason: 'Switching back reuses the session key');
    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('plugin-group-web')),
        matching: find.text('自定义'),
      ),
      findsOneWidget,
    );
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
    await openGroup(tester, 'model');
    expect(find.byKey(const ValueKey('plugin-model-settings')), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('ai-model-fields')),
        matching: find.byType(EditableText),
      ),
      findsNothing,
    );
    expect(find.byKey(const ValueKey('ai-test')), findsOneWidget);
    expect(find.byKey(const ValueKey('ai-save')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('ai-tab-local')));
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('ai-model-fields')),
        matching: find.byType(EditableText),
      ),
      findsNWidgets(3),
    );
  });
  for (final width in [390.0, 1400.0]) {
    testWidgets(
      'LLM and Whisper have separate entries under Plugins at width $width',
      (tester) async {
        final db = sqlite3.openInMemory();
        final configuration = sqlite3.openInMemory();
        addTearDown(db.close);
        addTearDown(configuration.close);
        final store = AssistantStore(db, configuration: configuration);
        await pump(tester, size: Size(width, 1000), assistant: store);
        expect(find.text('问问对话模型'), findsNothing);
        await openPlugins(tester);
        expect(find.text('问问对话模型'), findsOneWidget);
        expect(find.text('问问语音输入转写'), findsOneWidget);
        await openGroup(tester, 'model');
        expect(
          find.byKey(const ValueKey('plugin-model-settings')),
          findsOneWidget,
        );
        expect(find.byKey(const ValueKey('ai-mode-tabs')), findsOneWidget);
        expect(find.byKey(const ValueKey('voice-mode-tabs')), findsNothing);
        expect(find.byKey(const ValueKey('voice-settings-save')), findsNothing);
        await tester.tap(find.byTooltip('返回'));
        await tester.pumpAndSettle();
        await openGroup(tester, 'whisper');
        expect(find.text('问问语音输入转写'), findsOneWidget);
        expect(
          find.byKey(const ValueKey('plugin-whisper-settings')),
          findsOneWidget,
        );
        expect(find.byKey(const ValueKey('voice-mode-tabs')), findsOneWidget);
        expect(
          find.byKey(const ValueKey('voice-settings-save')),
          findsOneWidget,
        );
        expect(find.byKey(const ValueKey('ai-mode-tabs')), findsNothing);
        expect(find.byKey(const ValueKey('ai-save')), findsNothing);
        expect(find.byKey(const ValueKey('plugin-detail-empty')), findsNothing);
        expect(
          configuration.select(
            "SELECT * FROM settings WHERE namespace='assistant'",
          ),
          isEmpty,
        );
        await tester.pumpWidget(const SizedBox());
        await tester.pumpAndSettle();
      },
    );
  }
}
