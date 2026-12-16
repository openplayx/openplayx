import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/assistant/plugins/plugin_catalog.dart';
import 'package:openplayx/assistant/plugins/plugin_manager.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/l10n/l10n.dart';
import 'package:openplayx/presentation/assistant/plugins/plugin_detail_view.dart';
import 'package:openplayx/presentation/assistant/plugins/plugin_management_page.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/shared/adaptive/app_page.dart';
import 'package:openplayx/presentation/shared/adaptive/assistant_action.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_adaptive.dart';
import 'package:openplayx/presentation/shared/foundations/theme/app_theme.dart';
import 'package:openplayx/presentation/sources/widgets/source_kind_icon.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../services/plugins/plugin_manager_test.dart' show FakeSources;

Widget _wrap(
  Widget child, {
  ShadThemeData? theme,
  Locale locale = const Locale('zh'),
}) => AppAppearance(
  controller: AppThemeController(),
  child: ShadApp(
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    theme: theme ?? AppTheme.light,
    home: child,
  ),
);

void main() {
  group('[补-G-01] AppPage assistant button visibility & semantics', () {
    testWidgets('shows AssistantButton with label & context when enabled', (
      tester,
    ) async {
      PageContextSource? captured;
      var opened = false;
      await tester.pumpWidget(
        _wrap(
          AssistantAction(
            label: 'AI 助手',
            onContext: (source) => captured = source,
            onPressed: () => opened = true,
            child: const AppPage(
              pageContext: PageContextData(pageType: 'sources'),
              title: Text('来源'),
              body: SizedBox.shrink(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(AssistantButton), findsOneWidget);
      expect(find.byTooltip('AI 助手'), findsOneWidget);
      await tester.tap(find.byType(AssistantButton));
      await tester.pump();
      expect(opened, isTrue);
      expect(captured?.read()['pageType'], 'sources');
    });

    testWidgets('hides AssistantButton when showAssistant is false', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          AssistantAction(
            label: 'AI 助手',
            onPressed: () {},
            child: const AppPage(
              showAssistant: false,
              pageContext: PageContextData(pageType: 'platform_login'),
              title: Text('登录'),
              body: SizedBox.shrink(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(AssistantButton), findsNothing);
    });
  });

  group('[G-04] & [09-11.1] PluginLeadingIcon & Plex PluginDetailView', () {
    testWidgets('uses SourceKindIcon for source plugins in light & dark themes', (
      tester,
    ) async {
      final catalog = PluginCatalog.builtIn();
      final plex = catalog['source.plex']!;
      final jellyfin = catalog['source.jellyfin']!;
      final emby = catalog['source.emby']!;

      for (final theme in [AppTheme.light, AppTheme.dark]) {
        await tester.pumpWidget(
          _wrap(
            theme: theme,
            Scaffold(
              body: Row(
                children: [
                  PluginLeadingIcon(plex),
                  PluginLeadingIcon(jellyfin),
                  PluginLeadingIcon(emby),
                ],
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.byType(SourceKindIcon), findsNWidgets(3));
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets('Plex PluginDetailView shows brand icon and manage sources row', (
      tester,
    ) async {
      final fake = FakeSources();
      final manager = PluginManager(sources: fake, switches: fake.switches);
      addTearDown(manager.dispose);
      await tester.runAsync(manager.refresh);
      SourceKind? managedKind;

      await tester.pumpWidget(
        _wrap(
          Scaffold(
            body: PluginDetailView(
              manager: manager,
              pluginId: 'source.plex',
              onManageSources: (_, kind) async {
                managedKind = kind;
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(SourceKindIcon), findsOneWidget);
      final manageRow = find.byKey(const ValueKey('plugin-manage-sources'));
      await tester.ensureVisible(manageRow);
      await tester.pumpAndSettle();
      expect(manageRow, findsOneWidget);
      expect(find.text(appStrings.plgManageSources), findsOneWidget);

      await tester.tap(manageRow);
      await tester.pumpAndSettle();
      expect(managedKind, SourceKind.plex);
    });
  });

  group('[补-G-02] Unified terminology across locales', () {
    test('zh, zh_Hans, zh_Hant, and en use consistent terms', () async {
      final zh = await AppLocalizations.delegate.load(const Locale('zh'));
      final zhHans = await AppLocalizations.delegate.load(
        const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      );
      final zhHant = await AppLocalizations.delegate.load(
        const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
      );
      final en = await AppLocalizations.delegate.load(const Locale('en'));

      expect(zh.plgGroupBuiltIn, '内置能力');
      expect(zhHans.plgGroupBuiltIn, '内置能力');
      expect(zhHant.plgGroupBuiltIn, '內建能力');
      expect(en.plgGroupBuiltIn, 'Built-in capabilities');

      expect(zh.defaultBrowse, '默认浏览来源');
      expect(zhHant.defaultBrowse, '預設瀏覽來源');
      expect(zh.syncTitle, '共享空间');
      expect(zhHant.syncTitle, '共享空間');
      expect(en.syncTitle, 'Shared space');

      expect(zh.syncWatchGroup, '观看组');
      expect(zh.spaceViewingGroups, '观看组');
      expect(zhHant.syncWatchGroup, '觀看組');
      expect(zhHant.spaceViewingGroups, '觀看組');
      expect(en.spaceViewingGroups, 'Watch groups');
    });
  });

  group('[补-G-03] showAppConfirmDialog standard layout & behavior', () {
    testWidgets('places outline cancel on left and destructive confirm on right', (
      tester,
    ) async {
      bool? result;
      await tester.pumpWidget(
        _wrap(
          Builder(
            builder: (context) => Scaffold(
              body: ShadButton(
                onPressed: () async {
                  result = await showAppConfirmDialog(
                    context,
                    title: '删除来源',
                    description: '确定要删除吗？',
                    cancelLabel: '取消',
                    confirmLabel: '删除',
                    destructive: true,
                  );
                },
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.byType(ShadDialog), findsOneWidget);
      final cancelPos = tester.getTopLeft(find.text('取消'));
      final confirmPos = tester.getTopLeft(find.text('删除'));
      expect(cancelPos.dx, lessThan(confirmPos.dx));

      await tester.tap(find.text('删除'));
      await tester.pumpAndSettle();
      expect(result, isTrue);
    });
  });
}
