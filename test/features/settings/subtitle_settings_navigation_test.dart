import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/speech/asr_backend_config.dart';
import 'package:openplayx/capabilities/speech/asr_model_store.dart';
import 'package:openplayx/core/capabilities/speech_recognition_capability.dart';
import 'package:openplayx/presentation/settings/asr_http_service_settings_page.dart';
import 'package:openplayx/presentation/settings/asr_settings_section.dart';
import 'package:openplayx/presentation/settings/settings_page.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_section.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';

void main() {
  for (final width in [390.0, 1100.0]) {
    testWidgets('subtitle recognition lives under Plugins at $width', (
      tester,
    ) async {
      final desktop = width >= 1000;
      debugDefaultTargetPlatformOverride = desktop
          ? TargetPlatform.macOS
          : TargetPlatform.iOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      tester.view.physicalSize = Size(width, 1200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final db = sqlite3.openInMemory();
      final library = LibraryService(db);
      final registry = AsrBackendRegistry(
        db: library.configuration,
        models: AsrModelStore(Future.value(null)),
      );
      await tester.pumpWidget(TestApp(home: SettingsPage(library: library)));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('settings-subtitles')));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('settings-subtitle-language')),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey('settings-subtitle-size')),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey('settings-speech-recognition')),
        findsNothing,
      );
      expect(find.byType(AsrSettingsSection), findsNothing);
      if (!desktop) {
        await tester.tap(find.byTooltip('返回'));
        await tester.pumpAndSettle();
      }

      await tester.tap(find.byKey(const ValueKey('settings-plugins')));
      await tester.pumpAndSettle();
      final subtitleEntry = find.byKey(
        const ValueKey('plugin-group-subtitleRecognition'),
      );
      expect(find.byType(AsrSettingsSection), findsNothing);
      await tester.tap(subtitleEntry);
      await tester.pumpAndSettle();
      final platform = find.byKey(const ValueKey('asr-mode-platform'));
      final custom = find.byKey(const ValueKey('asr-mode-http'));
      final local = find.byKey(const ValueKey('asr-mode-embedded'));
      void expectDefault(Finder active) {
        final section = find.ancestor(
          of: platform,
          matching: find.byType(SettingsSection),
        );
        expect(section, findsOneWidget);
        expect(tester.widget<SettingsSection>(section).children, hasLength(3));
        expect(
          find.descendant(of: section, matching: find.byType(Divider)),
          findsNWidgets(2),
        );
        expect(find.text('本地模型'), findsNothing);
        final localRow = tester.widget<SettingsRow>(local);
        final customRow = tester.widget<SettingsRow>(custom);
        expect(localRow.title, '本机识别');
        expect(localRow.description, '音频在本机处理，无需上传。');
        expect(customRow.title, '自定义识别');
        expect(
          customRow.description,
          contains('连接你自己的语音识别服务，支持兼容 OpenAI 的接口。'),
        );
        for (final option in [platform, custom, local]) {
          expect(
            find.descendant(of: section, matching: option),
            findsOneWidget,
          );
          expect(
            tester.widget<SettingsRow>(option).radioSelected,
            option == active,
          );
          expect(
            find.descendant(of: option, matching: find.textContaining('当前选择')),
            option == active && option != local ? findsOneWidget : findsNothing,
          );
        }
      }

      expectDefault(platform);
      expect(registry.defaultBackendId, 'platform');
      await tester.tap(local);
      await tester.pumpAndSettle();
      expect(registry.defaultBackendId, 'platform');
      expect(find.byKey(const ValueKey('asr-models')), findsOneWidget);
      expect(platform, findsNothing);
      await tester.tap(find.byTooltip('返回'));
      await tester.pumpAndSettle();
      expectDefault(platform);
      expect(find.byKey(const ValueKey('asr-models')), findsNothing);
      await tester.tap(custom);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('asr-add-service')), findsNothing);
      expect(find.byKey(const ValueKey('asr-protocol-select')), findsNothing);
      expect(find.byType(AsrHttpServiceSettingsPage), findsOneWidget);
      expect(find.byType(ShadDialog), findsNothing);
      final l = AppLocalizations.of(
        tester.element(find.byType(AsrHttpServiceSettingsPage)),
      );
      final save = find.byKey(const ValueKey('asr-service-save'));
      await tester.ensureVisible(save);
      await tester.tap(save);
      await tester.pumpAndSettle();
      expect(find.text(l.asrServiceUrlInvalid), findsOneWidget);
      expect(registry.list().where((c) => c.kind == 'http'), isEmpty);
      await tester.tap(find.byTooltip('返回'));
      await tester.pumpAndSettle();
      expect(registry.defaultBackendId, 'platform');
      expectDefault(platform);

      registry.saveAsDefault(
        AsrBackendConfig(
          id: 'custom-service',
          kind: 'http',
          name: 'Example ASR',
          url: 'https://asr.example.com',
          modelId: 'whisper-1',
          protocol: 'openai',
        ),
      );
      // Returning from a service editor reloads the effective default.
      await tester.tap(custom);
      await tester.pumpAndSettle();
      expect(find.byType(AsrHttpServiceSettingsPage), findsOneWidget);
      await tester.tap(find.byTooltip('返回'));
      await tester.pumpAndSettle();
      expectDefault(custom);
      expect(
        find.descendant(
          of: custom,
          matching: find.textContaining('Example ASR'),
        ),
        findsOneWidget,
      );

      await tester.tap(local);
      await tester.pumpAndSettle();
      registry.selectDefault('embedded');
      await tester.tap(find.byTooltip('返回'));
      await tester.pumpAndSettle();
      expectDefault(local);

      await tester.tap(platform);
      await tester.pumpAndSettle();
      expect(registry.defaultBackendId, 'embedded');
      await tester.tap(find.text(l.pluginSetAsDefault));
      await tester.pumpAndSettle();
      expect(registry.defaultBackendId, 'platform');
      expectDefault(platform);
      expect(tester.takeException(), isNull);
    });
  }
  testWidgets('custom subtitle service verifies before replacing the default', (
    tester,
  ) async {
    final db = sqlite3.openInMemory();
    addTearDown(db.close);
    final registry = AsrBackendRegistry(
      db: db,
      models: AsrModelStore(Future.value(null)),
    );
    var approved = false;
    await tester.pumpWidget(
      TestApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              child: const Text('Open'),
              onPressed: () => Navigator.of(context).push<bool>(
                MaterialPageRoute(
                  builder: (_) => AsrHttpServiceSettingsPage(
                    registry: registry,
                    verifyBeforeSave: true,
                    testConnection: (config, token) async => AsrBackendStatus(
                      available: approved,
                      reason: approved ? null : 'backend_unauthorized',
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    final input = find.descendant(
      of: find.byKey(const ValueKey('asr-service-url')),
      matching: find.byType(EditableText),
    );
    const address = 'https://asr.example.com/v1';
    final save = find.byKey(const ValueKey('asr-service-save'));
    await tester.enterText(input, address);
    await tester.ensureVisible(save);
    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(registry.defaultBackendId, 'platform');
    expect(registry.list().where((c) => c.kind == 'http'), isEmpty);
    expect(tester.widget<EditableText>(input).controller.text, address);
    expect(find.text('认证失败，请检查访问令牌。'), findsOneWidget);

    approved = true;
    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(registry.get(registry.defaultBackendId)?.url, address);
    expect(find.byType(AsrHttpServiceSettingsPage), findsNothing);
  });
}
