import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/assistant/plugins/external/external_presets.dart';
import 'package:openplayx/assistant/plugins/external/external_service_registry.dart';
import 'package:openplayx/assistant/plugins/external/external_service_setup.dart';
import 'package:openplayx/assistant/plugins/external/external_tools.dart';
import 'package:openplayx/assistant/plugins/plugin_catalog.dart';
import 'package:openplayx/assistant/plugins/tools/tool_registry.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/presentation/assistant/ai_tools_page.dart';
import 'package:openplayx/presentation/assistant/plugins/plugin_ai_methods.dart';
import 'package:openplayx/presentation/settings/settings_page.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';

void main() {
  testWidgets('Ask groups registered NFO, subtitle and web tools', (
    tester,
  ) async {
    final db = sqlite3.openInMemory();
    addTearDown(db.close);
    final library = LibraryService(sqlite3.openInMemory());
    addTearDown(library.close);
    final services = ExternalServiceRegistry(db: db);
    addTearDown(services.changes.close);
    await ExternalPresets.restore(services, ExternalPresets.tavily);
    final registry = ToolRegistry();
    for (final name in [
      'nfo_read',
      'subtitle_generate',
      'subtitle_task_get',
      'web_fetch',
    ]) {
      registry.register(RegisteredTool(name, '', const {}, (_) async => {}));
    }
    final external = ExternalTools(
      registry: registry,
      setup: ExternalServiceSetup(registry: services),
    );
    external.sync();
    addTearDown(external.dispose);
    var openedSources = false;
    await tester.pumpWidget(
      TestApp(
        home: AiToolsPage(
          catalog: PluginCatalog.builtIn(),
          external: external,
          openPlugin: (group) => Scaffold(body: Text(group.label)),
          openSubtitleSettings: (_) =>
              SubtitleRecognitionSettingsPage(library: library),
          openLibrarySearch: (_) {},
          openSources: (_) => openedSources = true,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('读取网页'), findsNothing);
    expect(find.text('平台服务 · 搜索网页或读取指定链接的内容。'), findsOneWidget);

    for (final (label, names, destination) in [
      ('读取 NFO 元数据', ['nfo_read'], find.text('刮削与媒体信息')),
      (
        '字幕识别',
        ['subtitle_generate', 'subtitle_task_get'],
        find.byKey(const ValueKey('asr-mode-platform')),
      ),
      ('网络搜索', ['mcp_tavily_web_search', 'web_fetch'], find.text('网络搜索')),
    ]) {
      final entry = find.text(label);
      await tester.ensureVisible(entry);
      await tester.pumpAndSettle();
      await tester.tap(entry);
      await tester.pumpAndSettle();
      final tools = tester.widget<AiToolMethodsSection>(
        find.byType(AiToolMethodsSection),
      );
      expect(tools.methods.map((tool) => tool.name), names);
      expect(find.text('在问问中使用'), findsOneWidget);
      await tester.tap(find.text('去设置'));
      await tester.pumpAndSettle();
      expect(destination, findsOneWidget);
      expect(find.byType(AiToolMethodsSection), findsNothing);
      Navigator.of(tester.element(destination)).pop();
      await tester.pumpAndSettle();
    }
    final browse = find.text('浏览文件夹');
    await tester.ensureVisible(browse);
    await tester.pumpAndSettle();
    await tester.tap(browse);
    await tester.pumpAndSettle();
    expect(find.text('去设置'), findsNothing);
    await tester.tap(find.text('打开工具'));
    expect(openedSources, isTrue);
  });
}
