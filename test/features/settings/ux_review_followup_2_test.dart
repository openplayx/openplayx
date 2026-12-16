import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/assistant/conversation/assistant_store.dart';
import 'package:openplayx/assistant/plugins/plugin_catalog.dart';
import 'package:openplayx/assistant/plugins/plugin_manager.dart';
import 'package:openplayx/capabilities/diagnostics/system_health.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/source_credential_broker.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/presentation/assistant/assistant_settings_page.dart';
import 'package:openplayx/presentation/assistant/controllers/model_config_controller.dart';
import 'package:openplayx/presentation/assistant/plugins/plugin_detail_view.dart';
import 'package:openplayx/presentation/assistant/plugins/plugin_management_page.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/settings/diagnostics_page.dart';
import 'package:openplayx/presentation/sources/widgets/source_kind_icon.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';

class _ConfigurableSources extends SourceManager {
  _ConfigurableSources(
    this._configs, {
    this.statuses = const {},
    this.credentials = const {},
    this.applications = const {},
    this.failIds = const {},
  });

  final List<SourceConfig> _configs;
  final Map<String, SourceApplicationStatus> statuses;
  final Map<String, SourceAuthorization> credentials;
  final Map<String, Map<String, Object?>> applications;
  final Set<String> failIds;

  @override
  List<SourceConfig> get configs => List.unmodifiable(_configs);

  @override
  List<SourceConfig> get visibleConfigs => List.unmodifiable(_configs);

  @override
  Future<void> load() async {}

  @override
  SourceApplicationStatus applicationStatus(String id) =>
      statuses[id] ?? SourceApplicationStatus.saved;

  @override
  SourceCredentialStatus credentialStatus(String id) => SourceCredentialStatus(
    credentials[id] ?? SourceAuthorization.configured,
  );

  @override
  Map<String, Object?>? application(String id) => applications[id];

  @override
  String applicationLabel(String id) => switch (applicationStatus(id)) {
    SourceApplicationStatus.ready => '已就绪',
    SourceApplicationStatus.failed => '连接失败',
    SourceApplicationStatus.disabled => '已停用',
    SourceApplicationStatus.initialized => '已初始化',
    SourceApplicationStatus.saved => '已保存（待验证）',
  };

  @override
  Future<void> testConnection(String id) async {
    if (failIds.contains(id)) {
      throw const PluginException('authRequired', 'bad credentials');
    }
  }
}

void main() {
  tearDown(SystemHealth.clearRememberedSourceProbes);

  group('[09-21.1] 对话模型测试与保存流', () {
    testWidgets(
      'places Test Connection above Save on compact screens, shows hint, and displays unsaved-test banner until saved',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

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

        // Switch to Custom API tab.
        await tester.tap(find.byKey(const ValueKey('ai-tab-local')));
        await tester.pumpAndSettle();

        // Hint above FormActions explains testing does not save automatically.
        expect(find.textContaining('测试不会自动保存'), findsOneWidget);

        // On compact mobile screens, Test Connection appears above Save.
        final testY = tester.getCenter(find.byKey(const ValueKey('ai-test'))).dy;
        final saveY = tester.getCenter(find.byKey(const ValueKey('ai-save'))).dy;
        expect(testY, lessThan(saveY));

        // Fill custom API fields and test connection.
        final inputs = find.descendant(
          of: find.byKey(const ValueKey('ai-model-fields')),
          matching: find.byType(EditableText),
        );
        await tester.enterText(inputs.at(0), 'https://api.example.com/v1');
        await tester.enterText(inputs.at(1), 'gpt-4o-mini');
        await tester.enterText(inputs.at(2), 'sk-test-key');
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.byKey(const ValueKey('ai-test')));
        await tester.tap(find.byKey(const ValueKey('ai-test')));
        await tester.pumpAndSettle();

        // Unmistakable unsaved-test banner appears and config is still platform.
        expect(
          find.byKey(const ValueKey('ai-model-tested-unsaved-banner')),
          findsOneWidget,
        );
        expect(find.textContaining('测试通过，尚未保存生效'), findsOneWidget);
        expect(store.loadConfig().usePlatform, isTrue);

        // Saving clears the unsaved banner and persists custom API config.
        await tester.ensureVisible(find.byKey(const ValueKey('ai-save')));
        await tester.tap(find.byKey(const ValueKey('ai-save')));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey('ai-model-tested-unsaved-banner')),
          findsNothing,
        );
        expect(store.loadConfig().usePlatform, isFalse);
      },
    );

    test('ModelConfigController.setSnapshotPreviewResult updates result', () {
      final db = sqlite3.openInMemory();
      final configuration = sqlite3.openInMemory();
      addTearDown(db.close);
      addTearDown(configuration.close);
      final controller = ModelConfigController(
        store: AssistantStore(db, configuration: configuration),
      );
      addTearDown(controller.dispose);

      var notified = 0;
      controller.addListener(() => notified++);

      controller.setSnapshotPreviewResult(
        const ModelConfigResult(ModelConfigOutcome.connectionOk),
      );
      expect(controller.result?.outcome, ModelConfigOutcome.connectionOk);
      expect(notified, 1);

      controller.setSnapshotPreviewResult(null);
      expect(controller.result, isNull);
      expect(notified, 2);
    });
  });

  group('[补-09-01 & 补-G-02 & G-04] 插件连接状态、术语与开发者信息隐藏', () {
    testWidgets(
      'distinguishes 连接待验证 vs 当前可用 vs 不可用 and renders TmdbBrandIcon for metadata.tmdb',
      (tester) async {
        final sources = _ConfigurableSources(
          const [
            SourceConfig(
              id: 'smb-unverified',
              kind: SourceKind.smb,
              name: '家里 NAS',
              address: 'smb://nas.home/media',
            ),
            SourceConfig(
              id: 'local-ready',
              kind: SourceKind.local,
              name: '本机影片',
              address: '/movies',
            ),
          ],
          statuses: const {
            'smb-unverified': SourceApplicationStatus.saved,
            'local-ready': SourceApplicationStatus.ready,
          },
        );
        final manager = PluginManager(
          sources: sources,
          switches: sources.switches,
          tmdbConfigured: () async => true,
        );
        addTearDown(manager.dispose);
        await tester.runAsync(manager.refresh);

        final smbSnap = manager.snapshot('source.smb')!;
        final localSnap = manager.snapshot('source.local')!;
        final jellyfinSnap = manager.snapshot('source.jellyfin')!;

        expect(smbSnap.available, isTrue);
        expect(smbSnap.connectionUnverified, isTrue);
        expect(localSnap.available, isTrue);
        expect(localSnap.connectionUnverified, isFalse);
        expect(jellyfinSnap.available, isFalse);
        expect(jellyfinSnap.connectionUnverified, isFalse);

        final tmdbDef = PluginCatalog.builtIn()['metadata.tmdb']!;
        await tester.pumpWidget(
          TestApp(
            home: Scaffold(
              body: Column(
                children: [
                  PluginStatusBadges(snapshot: smbSnap),
                  PluginStatusBadges(snapshot: localSnap),
                  PluginStatusBadges(snapshot: jellyfinSnap),
                  PluginLeadingIcon(tmdbDef),
                ],
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(
          find.descendant(
            of: find.byKey(const ValueKey('plugin-available-source.smb')),
            matching: find.text('连接待验证'),
          ),
          findsOneWidget,
        );
        final smbBadge = tester.widget<StatusBadge>(
          find.byKey(const ValueKey('plugin-available-source.smb')),
        );
        expect(smbBadge.warning, isTrue);
        expect(smbBadge.positive, isFalse);

        expect(
          find.descendant(
            of: find.byKey(const ValueKey('plugin-available-source.local')),
            matching: find.text('当前可用'),
          ),
          findsOneWidget,
        );
        final localBadge = tester.widget<StatusBadge>(
          find.byKey(const ValueKey('plugin-available-source.local')),
        );
        expect(localBadge.positive, isTrue);
        expect(localBadge.warning, isFalse);

        expect(
          find.descendant(
            of: find.byKey(const ValueKey('plugin-available-source.jellyfin')),
            matching: find.text('不可用'),
          ),
          findsOneWidget,
        );

        expect(find.byType(TmdbBrandIcon), findsOneWidget);
      },
    );

    testWidgets(
      'PluginDetailView distinguishes ready/unverified/unavailable connections and hides revisions & error codes outside developer mode',
      (tester) async {
        final sources = _ConfigurableSources(
          const [
            SourceConfig(
              id: 'smb-ready',
              kind: SourceKind.smb,
              name: '已就绪 NAS',
              address: 'smb://nas1/media',
              revision: 3,
            ),
            SourceConfig(
              id: 'smb-unverified',
              kind: SourceKind.smb,
              name: '待验证 NAS',
              address: 'smb://nas2/media',
              revision: 5,
            ),
            SourceConfig(
              id: 'smb-failed',
              kind: SourceKind.smb,
              name: '异常 NAS',
              address: 'smb://nas3/media',
              revision: 7,
            ),
          ],
          statuses: const {
            'smb-ready': SourceApplicationStatus.ready,
            'smb-unverified': SourceApplicationStatus.saved,
            'smb-failed': SourceApplicationStatus.failed,
          },
          applications: const {
            'smb-ready': {'applied_revision': 3},
            'smb-unverified': {'applied_revision': 5},
            'smb-failed': {
              'applied_revision': 7,
              'error_code': 'E_SMB_AUTH_FAILED',
            },
          },
        );
        final manager = PluginManager(
          sources: sources,
          switches: sources.switches,
        );
        addTearDown(manager.dispose);
        await tester.runAsync(manager.refresh);

        // Normal mode (developerMode = false).
        await tester.pumpWidget(
          OpenPlayXApp(
            appearance: AppThemeController(
              initialLanguage: 'zh-Hans',
              initialDeveloperMode: false,
            ),
            home: Scaffold(
              body: PluginDetailView(
                manager: manager,
                pluginId: 'source.smb',
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.scrollUntilVisible(
          find.byKey(const ValueKey('plugin-instances')),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();

        expect(find.text('连接（3 个）'), findsOneWidget);
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('plugin-instance-smb-ready')),
            matching: find.textContaining('已配置 · 可用'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('plugin-instance-smb-unverified')),
            matching: find.textContaining('已配置 · 连接待验证'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('plugin-instance-smb-failed')),
            matching: find.textContaining('已配置 · 不可用'),
          ),
          findsOneWidget,
        );

        await tester.scrollUntilVisible(
          find.byKey(const ValueKey('plugin-runtime')),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();

        // Technical identifiers are hidden in normal mode.
        expect(find.textContaining('E_SMB_AUTH_FAILED'), findsNothing);
        expect(find.textContaining('已保存修订'), findsNothing);

        // Developer mode reveals revisions and raw error code.
        final devAppearance = AppThemeController(
          initialLanguage: 'zh-Hans',
          initialDeveloperMode: true,
        );
        await devAppearance.unlockDeveloperEntry();
        await tester.pumpWidget(
          OpenPlayXApp(
            key: const ValueKey('dev-mode-app'),
            appearance: devAppearance,
            home: Scaffold(
              body: PluginDetailView(
                manager: manager,
                pluginId: 'source.smb',
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.scrollUntilVisible(
          find.byKey(const ValueKey('plugin-runtime')),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();

        expect(find.textContaining('E_SMB_AUTH_FAILED'), findsOneWidget);
        expect(find.textContaining('已保存修订 7 · 实际生效 7'), findsOneWidget);
      },
    );
  });

  group('[补-其他-02] 来源诊断逐项状态与批量验证汇总', () {
    testWidgets(
      'always shows status label on every source row before probing and shows batch verify summary after verifying all',
      (tester) async {
        tester.view.physicalSize = const Size(500, 1200);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        final sources = _ConfigurableSources(
          const [
            SourceConfig(
              id: 'local-saved',
              kind: SourceKind.local,
              name: '电影目录',
              address: '/movies',
            ),
            SourceConfig(
              id: 'local-fail',
              kind: SourceKind.local,
              name: '剧集目录',
              address: '/shows',
            ),
            SourceConfig(
              id: 'smb-ready',
              kind: SourceKind.smb,
              name: '客厅 NAS',
              address: 'smb://nas/video',
            ),
            SourceConfig(
              id: 'plex-failed',
              kind: SourceKind.plex,
              name: 'Plex 媒体库',
              address: 'https://plex.example.com',
            ),
            SourceConfig(
              id: 'onedrive-saved',
              kind: SourceKind.onedrive,
              name: 'OneDrive 网盘',
              address: 'onedrive://root',
            ),
            SourceConfig(
              id: 'jellyfin-expired',
              kind: SourceKind.jellyfin,
              name: 'Jellyfin',
              address: 'https://jf.example.com',
            ),
          ],
          statuses: const {
            'local-saved': SourceApplicationStatus.saved,
            'local-fail': SourceApplicationStatus.saved,
            'smb-ready': SourceApplicationStatus.ready,
            'plex-failed': SourceApplicationStatus.failed,
            'onedrive-saved': SourceApplicationStatus.saved,
            'jellyfin-expired': SourceApplicationStatus.saved,
          },
          credentials: const {
            'jellyfin-expired': SourceAuthorization.expired,
          },
          failIds: const {'local-fail'},
        );
        addTearDown(sources.dispose);

        final health = SystemHealth(sources: sources);
        await tester.pumpWidget(TestApp(home: DiagnosticsPage(health: health)));
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const ValueKey('diagnostics-sources')));
        await tester.pumpAndSettle();

        // Check initial per-row status labels and descriptions before probing.
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('diagnostics-source-local-saved')),
            matching: find.text('尚未验证 · 点击验证检查连接'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('diagnostics-source-local-saved')),
            matching: find.text('未知'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('diagnostics-source-smb-ready')),
            matching: find.text('上次访问正常 · 本次尚未重新验证'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('diagnostics-source-smb-ready')),
            matching: find.text('正常'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('diagnostics-source-plex-failed')),
            matching: find.text('上次连接失败 · 点击验证重新排查'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('diagnostics-source-plex-failed')),
            matching: find.text('需关注'),
          ),
          findsOneWidget,
        );

        await tester.scrollUntilVisible(
          find.byKey(const ValueKey('diagnostics-source-jellyfin-expired')),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();

        expect(
          find.descendant(
            of: find.byKey(const ValueKey('diagnostics-source-onedrive-saved')),
            matching: find.text('尚未验证 · 远程/云端来源将在下次访问时记录结果'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('diagnostics-source-jellyfin-expired')),
            matching: find.text('不可用'),
          ),
          findsOneWidget,
        );

        // Scroll back to batch verify row and run batch verification.
        await tester.scrollUntilVisible(
          find.byKey(const ValueKey('diagnostics-verify-all-sources')),
          -200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();

        await tester.tap(
          find.byKey(const ValueKey('diagnostics-verify-all-sources')),
        );
        await tester.pumpAndSettle();

        // Batch verify summary is rendered on the verify-all row
        // (5 checkable sources: 4 healthy, 1 failed).
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('diagnostics-verify-all-sources')),
            matching: find.text('上次批量验证：4 项正常，1 项异常'),
          ),
          findsOneWidget,
        );
      },
    );
  });
}
