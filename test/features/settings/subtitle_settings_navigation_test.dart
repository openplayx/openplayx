import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/speech/asr_backend_config.dart';
import 'package:openplayx/capabilities/speech/asr_model_store.dart';
import 'package:openplayx/presentation/assistant/plugins/plugin_management_page.dart'
    show PluginOriginBadge;
import 'package:openplayx/presentation/settings/asr_http_service_settings_page.dart';
import 'package:openplayx/presentation/settings/asr_settings_section.dart';
import 'package:openplayx/presentation/settings/settings_page.dart';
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
      Finder overviewBadge(String text) =>
          find.descendant(of: subtitleEntry, matching: find.text(text));
      expect(overviewBadge('预置'), findsOneWidget);
      expect(find.byType(AsrSettingsSection), findsNothing);
      await tester.tap(subtitleEntry);
      await tester.pumpAndSettle();
      expect(registry.defaultBackendId, 'platform');
      for (final mode in ['platform', 'embedded', 'http']) {
        final row = find.byKey(ValueKey('asr-mode-$mode'));
        expect(row, findsOneWidget);
        expect(
          find.descendant(of: row, matching: find.byType(PluginOriginBadge)),
          mode == 'http' ? findsNothing : findsOneWidget,
        );
        if (mode != 'http') {
          expect(
            find.descendant(
              of: row,
              matching: find.text(mode == 'platform' ? '预置' : '本地'),
            ),
            findsOneWidget,
          );
        }
      }
      await tester.tap(find.byKey(const ValueKey('asr-mode-embedded')));
      await tester.pumpAndSettle();
      // Local model is not downloaded yet: tapping only expands the download
      // section without switching away from the active platform backend.
      expect(registry.defaultBackendId, 'platform');
      expect(find.byKey(const ValueKey('asr-models')), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('asr-mode-platform')));
      await tester.pumpAndSettle();
      expect(registry.defaultBackendId, 'platform');
      expect(find.byKey(const ValueKey('asr-models')), findsNothing);
      final add = find.byKey(const ValueKey('asr-add-service'));
      await tester.ensureVisible(add);
      await tester.tap(add);
      await tester.pumpAndSettle();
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
      final url = find.descendant(
        of: find.byKey(const ValueKey('asr-service-url')),
        matching: find.byType(EditableText),
      );
      await tester.ensureVisible(url);
      await tester.enterText(url, 'https://asr.example.com');
      await tester.ensureVisible(save);
      await tester.tap(save);
      await tester.pumpAndSettle();
      expect(find.byType(AsrHttpServiceSettingsPage), findsNothing);
      expect(
        registry.list().where((c) => c.kind == 'http').single.url,
        'https://asr.example.com',
      );
      expect(
        registry.defaultBackendId,
        registry.list().where((c) => c.kind == 'http').single.id,
      );
      expect(registry.get(registry.defaultBackendId)!.protocol, 'openai');
      expect(find.text('asr.example.com'), findsOneWidget);
      await tester.tap(find.byTooltip('返回'));
      await tester.pumpAndSettle();
      expect(overviewBadge('自定义'), findsOneWidget);

      await tester.tap(subtitleEntry);
      await tester.pumpAndSettle();
      // Simulate a previously downloaded model becoming the saved default.
      registry.selectDefault('embedded');
      await tester.tap(find.byTooltip('返回'));
      await tester.pumpAndSettle();
      expect(overviewBadge('本地'), findsOneWidget);

      await tester.tap(subtitleEntry);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('asr-mode-platform')));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('返回'));
      await tester.pumpAndSettle();
      expect(overviewBadge('预置'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
