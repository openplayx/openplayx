import 'dart:io';
import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/adaptive/app_page.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_section.dart';
import 'package:openplayx/presentation/shared/foundations/theme/app_palette.dart';
import 'package:openplayx/presentation/shared/foundations/theme/app_theme.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_action.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:sqlite3/sqlite3.dart' show sqlite3;
import 'package:http/http.dart' as http;

import '../space_test_model.dart';
import '../data/sync/account_sync_test.dart' as sync_test;

void main() {
  var fontsLoaded = false;
  test(
    'all palettes restore after restart; unknown preferences default to Dark',
    () async {
      // Checks the default itself, also when the suites run in another theme.
      final theme = AppThemeController.debugDefaultPalette;
      AppThemeController.debugDefaultPalette = null;
      addTearDown(() => AppThemeController.debugDefaultPalette = theme);
      final config = SourceConfigurationService(sqlite3.openInMemory());
      final controller = AppThemeController(configuration: config);
      await controller.load();
      expect(controller.palette, AppPalette.dark);
      for (final palette in AppPalette.values) {
        await controller.setPalette(palette);
        final restarted = AppThemeController(configuration: config);
        await restarted.load();
        expect(restarted.palette, palette);
        expect(restarted.mode, palette.mode);
        restarted.dispose();
      }
      config.saveAppearance('themeMode', 'unknown');
      await controller.load();
      expect(controller.palette, AppPalette.dark);
      controller.dispose();
      config.close();
    },
  );

  test('extra palettes stay local with sync enabled and keep the legacy mode intact', () async {
    var requests = 0;
    final harness = sync_test.setup((request) async {
      requests++;
      return http.Response('{}', 500);
    });
    final config = SourceConfigurationService(harness.configuration);
    config.saveAppearance('themeMode', 'light');
    final controller = AppThemeController(configuration: config);
    await controller.load();
    controller.bindSpace(spaceTestModel(harness.sync));
    await controller.setPalette(AppPalette.purplehaze);
    expect(controller.palette, AppPalette.purplehaze);
    expect(config.appearance('themePalette'), 'purplehaze');
    expect(config.appearance('themeMode'), 'light');
    expect(controller.saveError, isNull);
    expect(requests, 0);
    // Other shared appearance updates cannot overwrite a device-local palette.
    harness.sync.store.put('a', 'config', 'appearance', {
      'version': 2,
      'values': {'themeMode': 'dark', 'language': 'en'},
    });
    controller.bindSpace(spaceTestModel(harness.sync));
    final restarted = AppThemeController(configuration: config);
    await restarted.load();
    restarted.bindSpace(spaceTestModel(harness.sync));
    expect(restarted.palette, AppPalette.purplehaze);
    expect(requests, 0);
    restarted.dispose();
    controller.dispose();
  });

  test('appearance and language stay on this device, never synced', () async {
    final harness = sync_test.setup(
      (request) async => http.Response('{}', 200),
    );
    final configuration = SourceConfigurationService(harness.configuration);
    final controller = AppThemeController(configuration: configuration);
    addTearDown(controller.dispose);
    await controller.load();
    controller.bindSpace(spaceTestModel(harness.sync));
    await controller.setLanguage('en');
    await controller.setMode(ThemeMode.dark);
    await controller.setSubtitleLanguage('off');
    await harness.sync.synchronize();
    expect(configuration.appearance('language'), 'en');
    expect(controller.language, 'en');
    expect(controller.mode, ThemeMode.dark);
    expect(controller.subtitleLanguage, 'off');
    expect(harness.sync.pendingConfigUploads, 0);
    expect(
      harness.sync.store.get('a', 'config', 'appearance'),
      isNull,
      reason: 'nothing is written to the shared appearance document',
    );

    // A shared appearance document from older versions is ignored.
    harness.sync.store.put('a', 'config', 'appearance', {
      'version': 2,
      'values': {'themeMode': 'light', 'language': 'zh-Hant'},
    });
    final restarted = AppThemeController(configuration: configuration);
    addTearDown(restarted.dispose);
    await restarted.load();
    restarted.bindSpace(spaceTestModel(harness.sync));
    expect(restarted.language, 'en');
    expect(restarted.mode, ThemeMode.dark);
  });

  test('text and primary actions stay readable across every palette', () {
    double contrast(Color a, Color b) {
      final x = a.computeLuminance(), y = b.computeLuminance();
      return ((x > y ? x : y) + .05) / ((x > y ? y : x) + .05);
    }

    for (final palette in AppPalette.values.where(
      (p) => p != AppPalette.system,
    )) {
      final theme = AppTheme.build(palette.brightness, palette: palette);
      final colors = theme.colorScheme;
      for (final background in [
        colors.background,
        colors.card,
        ...?palette.backdrop,
      ]) {
        expect(
          contrast(colors.foreground, background),
          greaterThanOrEqualTo(4.5),
          reason: palette.name,
        );
      }
      for (final surface in [
        colors.background,
        colors.card,
        colors.popover,
        ...?palette.backdrop,
      ]) {
        expect(
          contrast(colors.mutedForeground, surface),
          greaterThanOrEqualTo(4.5),
          reason: '${palette.name}: secondary text',
        );
        expect(
          contrast(theme.inputTheme.placeholderStyle!.color!, surface),
          greaterThanOrEqualTo(4.5),
          reason: '${palette.name}: placeholder',
        );
      }
      expect(
        contrast(colors.destructive, colors.destructiveForeground),
        greaterThanOrEqualTo(4.5),
        reason: '${palette.name}: destructive action',
      );
      expect(
        contrast(colors.primary, colors.primaryForeground),
        greaterThanOrEqualTo(4.5),
        reason: palette.name,
      );
    }
  });

  for (final layout in ['mobile', 'desktop', 'tv']) {
    final tv = layout == 'tv';
    testWidgets('all theme palettes render and switch in $layout layout', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = layout == 'mobile'
          ? const Size(390, 844)
          : const Size(1280, 720);
      addTearDown(tester.view.reset);
      if (!fontsLoaded &&
          Platform.environment.containsKey('OPX_THEME_PREVIEWS')) {
        fontsLoaded = true;
        final manifest = jsonDecode(
          await rootBundle.loadString('FontManifest.json'),
        ) as List;
        for (final entry in manifest.cast<Map<String, dynamic>>()) {
          final loader = FontLoader(entry['family'] as String);
          for (final font
              in (entry['fonts'] as List).cast<Map<String, dynamic>>()) {
            loader.addFont(
              rootBundle.load(Uri.decodeFull(font['asset'] as String)),
            );
          }
          await tester.runAsync(loader.load);
        }
      }
      final config = SourceConfigurationService(sqlite3.openInMemory());
      final controller = AppThemeController(configuration: config);
      final key = GlobalKey();
      await tester.pumpWidget(
        RepaintBoundary(
          key: key,
          child: AppExperience(
            television: tv,
            child: OpenPlayXApp(
              appearance: controller,
              home: Builder(
                builder: (context) => AppPage(
                  pageContext: const PageContextData(
                    pageType: 'settings_detail',
                  ),
                  title: const Text('Appearance'),
                  body: ListView(
                    padding: const EdgeInsets.all(24),
                    children: [
                      SettingsChoiceRow<AppPalette>(
                        title: 'Theme',
                        value: AppAppearance.of(context).palette,
                        options: {
                          for (final palette in AppPalette.values)
                            palette: palette.label,
                        },
                        onChanged: controller.setPalette,
                      ),
                      const SizedBox(height: 24),
                      ShadCard(
                        title: const Text('Your library'),
                        description: const Text('Pick up where you left off.'),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const ShadInput(
                              placeholder: Text('Search your library'),
                            ),
                            const SizedBox(height: 16),
                            Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children: [
                                ShadButton(
                                  onPressed: () {},
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.play_arrow),
                                      SizedBox(width: 8),
                                      Text('Play'),
                                    ],
                                  ),
                                ),
                                ShadButton.outline(
                                  onPressed: () {},
                                  child: const Text('Details'),
                                ),
                                ShadButton.destructive(
                                  onPressed: () {},
                                  child: const Text('Remove'),
                                ),
                                const ShadButton(
                                  enabled: false,
                                  onPressed: null,
                                  child: Text('Unavailable'),
                                ),
                              ],
                            ),
                            if (tv) ...[
                              const SizedBox(height: 16),
                              TvAction(
                                primary: true,
                                onPressed: () {},
                                child: const Text('Play on TV'),
                              ),
                              const TvAction(
                                primary: true,
                                onPressed: null,
                                child: Text('Unavailable on TV'),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      for (final palette in AppPalette.values.where(
        (p) => p != AppPalette.system,
      )) {
        await controller.setPalette(palette);
        await tester.pumpAndSettle();
        final context = tester.element(find.text('Appearance'));
        expect(
          ShadTheme.of(context).colorScheme.background,
          palette.background,
        );
        final material = Theme.of(context);
        final colors = ShadTheme.of(context).colorScheme;
        expect(material.brightness, palette.brightness);
        expect(material.colorScheme.surfaceContainerHigh, colors.popover);
        expect(material.colorScheme.onSurfaceVariant, colors.mutedForeground);
        expect(material.iconTheme.color, colors.foreground);
        expect(material.hintColor, colors.mutedForeground);
        expect(material.colorScheme.onError, colors.destructiveForeground);
        expect(tester.takeException(), isNull);
        if (Platform.environment['OPX_THEME_PREVIEWS']
            case final String directory) {
          await tester.runAsync(() async {
            final boundary =
                key.currentContext!.findRenderObject()!
                    as RenderRepaintBoundary;
            final picture = await boundary.toImage();
            final data = await picture.toByteData(
              format: ui.ImageByteFormat.png,
            );
            await Directory(directory).create(recursive: true);
            await File('$directory/$layout-${palette.name}.png')
                .writeAsBytes(data!.buffer.asUint8List());
            picture.dispose();
          });
        }
      }
      await tester.pumpWidget(const SizedBox());
      controller.dispose();
      config.close();
    });
  }
}
