import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/speech/asr_backend_config.dart';
import 'package:openplayx/capabilities/speech/asr_model_store.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_section.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/settings/settings_page.dart';
import 'package:openplayx/presentation/settings/asr_settings_section.dart';
import 'package:openplayx/presentation/settings/tmdb_settings_section.dart';
import 'package:openplayx/presentation/settings/scrape_management_section.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/shared/foundations/theme/app_palette.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../support/fake_sources.dart';
import '../../support/temp_paths.dart';

class _OfflineClient implements HttpClient {
  @override
  Future<HttpClientRequest> getUrl(Uri url) async =>
      throw const SocketException('offline fixture');
  @override
  void close({bool force = false}) {}
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Models extends AsrModelStore {
  _Models(Directory root)
    : super(Future.value(root), client: _OfflineClient.new);
  final available = {asrModelCatalog[0].id, asrModelCatalog[1].id};
  @override
  Future<Set<String>> installed() async => {...available};
  @override
  Future<void> remove(String id) async => available.remove(id);
}

void main() {
  testWidgets(
    'local speech model selection, removal and failed download preserve settings usability',
    (tester) async {
      final root = Directory.systemTemp.createTempSync('opx_asr_controls');
      final db = sqlite3.openInMemory();
      final models = _Models(root);
      final registry = AsrBackendRegistry(db: db, models: models);
      registry.save(
        registry.get('embedded')!.copyWith(modelId: asrModelCatalog[0].id),
      );
      registry.selectDefault('embedded');
      addTearDown(() {
        db.close();
        root.deleteSync(recursive: true);
      });
      await tester.pumpWidget(
        OpenPlayXApp(
          appearance: AppThemeController(initialLanguage: 'en'),
          home: Scaffold(
            body: SettingsListView(
              children: [AsrSettingsSection(registry: registry)],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final l = AppLocalizations.of(
        tester.element(find.byType(AsrSettingsSection)),
      );
      final second = find.byKey(ValueKey('asr-model-${asrModelCatalog[1].id}'));
      await tester.ensureVisible(second);
      await tester.tap(
        find.descendant(of: second, matching: find.text(l.pluginSetAsDefault)),
      );
      await tester.pumpAndSettle();
      expect(registry.get('embedded')!.modelId, asrModelCatalog[1].id);
      await tester.tap(
        find.descendant(of: second, matching: find.text(l.asrModelRemove)),
      );
      await tester.pumpAndSettle();
      expect(models.available, isNot(contains(asrModelCatalog[1].id)));
      await tester.runAsync(() async {
        final downloadButton = find
            .widgetWithText(ShadButton, l.asrModelDownload)
            .first;
        tester.widget<ShadButton>(downloadButton).onPressed!();
        await models
            .activeDownload(asrModelCatalog[1].id)
            ?.done
            .then<void>((_) {}, onError: (Object _) {});
      });
      await tester.pumpAndSettle();
      expect(find.textContaining(l.asrModelDownloadFailed), findsOneWidget);
      expect(find.text(l.retry), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets(
    'appearance and developer preferences and plugin editors use their dedicated settings pages',
    (tester) async {
      tester.view.physicalSize = const Size(390, 1200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final temp = Directory.systemTemp.createTempSync('opx_settings_editors');
      final originalPaths = PathProviderPlatform.instance;
      PathProviderPlatform.instance = TempPaths(temp.path);
      final library = LibraryService(sqlite3.openInMemory());
      final sources = Sources();
      final appearance = AppThemeController(
        initialLanguage: 'en',
        initialDeveloperMode: true,
      );
      addTearDown(() {
        appearance.dispose();
        library.close();
        PathProviderPlatform.instance = originalPaths;
        temp.deleteSync(recursive: true);
      });
      await tester.pumpWidget(
        OpenPlayXApp(
          appearance: appearance,
          home: SettingsPage(library: library, sources: sources),
        ),
      );
      await tester.pumpAndSettle();
      final l = AppLocalizations.of(tester.element(find.byType(SettingsPage)));
      await tester.tap(find.text(l.appearance));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l.themeMode));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('choice-${AppPalette.light}')));
      await tester.pumpAndSettle();
      expect(appearance.palette, AppPalette.light);
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.ensureVisible(
        find.byKey(const ValueKey('settings-developer')),
      );
      await tester.tap(find.byKey(const ValueKey('settings-developer')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('developer-mode')));
      await tester.pumpAndSettle();
      expect(appearance.developerMode, isFalse);
      await tester.pageBack();
      await tester.pumpAndSettle();
      var modelOpens = 0;
      final open = pluginEditorOpener(
        library: library,
        sources: sources,
        onModelSettings: () => modelOpens++,
      );
      final context = tester.element(find.byType(SettingsPage));
      await open(context, 'model.llm');
      expect(modelOpens, 1);
      await open(context, 'unknown');
      for (final (id, type) in [
        ('metadata.tmdb', TmdbSettingsSection),
        ('metadata.nfo', ScrapeManagementSection),
        ('asr.whisper', AsrSettingsSection),
      ]) {
        final pending = open(context, id);
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 25)),
        );
        await tester.pumpAndSettle();
        expect(find.byType(type), findsOneWidget);
        expect(tester.takeException(), isNull, reason: id);
        Navigator.of(tester.element(find.byType(type))).pop();
        await tester.pumpAndSettle();
        await pending;
      }
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
    },
  );
}
