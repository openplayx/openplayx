import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/assistant/plugins/external/external_service_setup.dart';
import 'package:openplayx/assistant/plugins/external_health.dart';
import 'package:openplayx/capabilities/diagnostics/system_health.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sources/video_cache_pool.dart';
import 'package:openplayx/data/updates/app_update_service.dart';
import 'package:openplayx/presentation/settings/app_update_widgets.dart';
import 'package:openplayx/presentation/settings/diagnostics_page.dart';
import 'package:openplayx/presentation/settings/settings_page.dart';
import 'package:openplayx/presentation/settings/user_feedback.dart';
import 'package:openplayx/presentation/settings/video_cache_section.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_section.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:sqlite3/sqlite3.dart' show sqlite3;

import '../../app_test_host.dart';

class _EmptyCachePool extends VideoCachePool {
  _EmptyCachePool({this.used = 0})
    : super(directory: () async => throw StateError('No filesystem'));
  int used;
  int limit = VideoCachePool.defaultLimitBytes;
  int clears = 0;
  final events = StreamController<void>.broadcast();

  @override
  Stream<void> get changes => events.stream;

  @override
  Future<VideoCacheStats> stats() async => VideoCacheStats(used, limit, 0);

  @override
  Future<void> clear() async {
    clears++;
    used = 0;
    events.add(null);
  }

  @override
  Future<void> close() => events.close();
}

class _SequentialSources extends SourceManager {
  _SequentialSources(this._configs, {this.failIds = const {}});
  final List<SourceConfig> _configs;
  final Set<String> failIds;
  final order = <String>[];
  var inFlight = 0;
  var maxInFlight = 0;

  @override
  List<SourceConfig> get visibleConfigs => _configs;

  @override
  SourceApplicationStatus applicationStatus(String id) =>
      SourceApplicationStatus.saved;

  @override
  String applicationLabel(String id) => '未验证';

  @override
  Future<void> testConnection(String id) async {
    inFlight++;
    if (inFlight > maxInFlight) maxInFlight = inFlight;
    order.add(id);
    await Future<void>.delayed(const Duration(milliseconds: 15));
    inFlight--;
    if (failIds.contains(id)) {
      throw const PluginException('authRequired', 'bad credentials');
    }
  }
}

class _FakeHealth extends SystemHealth {
  _FakeHealth(this.readings);
  final Map<HealthArea, HealthReading> readings;

  @override
  Future<HealthReading> read(HealthArea area, {bool refreshRemote = false}) async =>
      readings[area] ?? HealthReading(HealthStatus.unknown, HealthEvidence.unchecked);
}

class _NoopTransport implements Transport {
  @override
  Future<SentryId?> send(SentryEnvelope envelope) async =>
      envelope.header.eventId;
}

void main() {
  tearDown(() async {
    SystemHealth.clearRememberedSourceProbes();
    UserFeedbackForm.clearDraft();
    await Sentry.close();
  });

  testWidgets(
    '[10A-01.2] settings home appearance and plugins show titles only',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final library = LibraryService(sqlite3.openInMemory());
      addTearDown(library.close);
      await tester.pumpWidget(TestApp(home: SettingsPage(library: library)));
      await tester.pumpAndSettle();

      for (final (id, title) in [
        ('settings-appearance', '外观'),
        ('settings-plugins', '插件'),
      ]) {
        final row = tester.widget<SettingsRow>(find.byKey(ValueKey(id)));
        expect(row.title, title);
        expect(row.description, isNull);
      }
    },
  );

  testWidgets('[10A-03.1] player settings followSystemOrientation has behavior description', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(TestApp(home: const SettingsPage()));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('settings-player')));
    await tester.pumpAndSettle();

    expect(find.text('横竖屏跟随系统'), findsOneWidget);
    expect(find.textContaining('保持当前屏幕方向'), findsOneWidget);
    expect(find.textContaining('立即生效'), findsOneWidget);
  });

  testWidgets('[补-10A-01] video cache disables clear when 0 B and shows details when clearing non-zero', (
    tester,
  ) async {
    final cache = _EmptyCachePool(used: 0);
    final config = SourceConfigurationService(sqlite3.openInMemory());
    final sources = SourceManager(configuration: config, videoCache: cache);
    addTearDown(() async {
      await sources.dispose();
      config.close();
      await cache.close();
    });
    await sources.load();

    await tester.pumpWidget(
      TestApp(
        home: Scaffold(
          body: SingleChildScrollView(child: VideoCacheSection(sources: sources)),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final clearRow = tester.widget<SettingsRow>(
      find.byKey(const ValueKey('video-cache-clear')),
    );
    expect(clearRow.onTap, isNull);
    expect(clearRow.destructive, isFalse);
    expect(find.text('当前无缓存，无需清理。'), findsOneWidget);

    // Non-zero cache enables destructive clear and confirm mentions active playback.
    cache.used = 2 * 1024 * 1024;
    cache.events.add(null);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    final enabledRow = tester.widget<SettingsRow>(
      find.byKey(const ValueKey('video-cache-clear')),
    );
    expect(enabledRow.onTap, isNotNull);
    expect(enabledRow.destructive, isTrue);

    await tester.tap(find.byKey(const ValueKey('video-cache-clear')));
    await tester.pumpAndSettle();
    expect(find.textContaining('正在播放的视频缓存'), findsOneWidget);
    await tester.tap(find.text('清理视频缓存').last);
    await tester.pumpAndSettle();
    expect(cache.clears, 1);
    expect(find.text('视频缓存已清理。'), findsOneWidget);
    expect(find.textContaining('已释放 2.0 MB'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('[补-10A-02] subtitles explain system language vs UI language and show live size preview', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    addTearDown(library.close);

    await tester.pumpWidget(
      TestApp(home: SettingsPage(library: library)),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('settings-subtitles')));
    await tester.pumpAndSettle();

    expect(find.textContaining('与 App 界面语言相互独立'), findsOneWidget);
    expect(find.byKey(const ValueKey('settings-subtitle-preview')), findsOneWidget);

    final initialText = tester.widget<Text>(
      find.byKey(const ValueKey('settings-subtitle-preview-text')),
    );
    expect(initialText.style?.fontSize, 16.0);

    await tester.tap(find.byKey(const ValueKey('settings-subtitle-size')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('150%').last);
    await tester.pumpAndSettle();

    final updatedText = tester.widget<Text>(
      find.byKey(const ValueKey('settings-subtitle-preview-text')),
    );
    expect(updatedText.style?.fontSize, 24.0);
  });

  testWidgets('[补-10A-06] about update row avoids duplicate check-update labels', (
    tester,
  ) async {
    final directory = Directory.systemTemp.createTempSync('opx-upd-6b-');
    final service = AppUpdateService(
      platform: 'macos',
      currentVersion: () async => '1.0.0',
      stateFile: () async => File('${directory.path}/state.json'),
      fetch: (_) async => http.Response('{}', 503),
    );
    addTearDown(() {
      service.dispose();
      directory.deleteSync(recursive: true);
    });

    await tester.pumpWidget(
      TestApp(home: Scaffold(body: AppUpdateSettings(service: service))),
    );
    await tester.pumpAndSettle();

    expect(find.text('应用更新'), findsOneWidget);
    expect(find.text('检查更新'), findsOneWidget);
    expect(find.text('点击检查是否有可用更新。'), findsOneWidget);
  });

  testWidgets('[补-其他-01] diagnostics overview summarizes counts and warns about unchecked/unconfigured items', (
    tester,
  ) async {
    final health = _FakeHealth({
      HealthArea.sources: HealthReading(HealthStatus.healthy, HealthEvidence.recorded),
      HealthArea.sync: HealthReading(HealthStatus.unconfigured, HealthEvidence.none),
      HealthArea.connector: HealthReading(HealthStatus.unconfigured, HealthEvidence.none),
      HealthArea.relay: HealthReading(HealthStatus.unknown, HealthEvidence.unchecked),
      HealthArea.subscription: HealthReading(HealthStatus.unconfigured, HealthEvidence.none),
      HealthArea.playback: HealthReading(HealthStatus.healthy, HealthEvidence.recorded),
      HealthArea.external: HealthReading(HealthStatus.unknown, HealthEvidence.unchecked),
    });

    await tester.pumpWidget(TestApp(home: DiagnosticsPage(health: health)));
    await tester.pumpAndSettle();

    expect(find.text('已检查项正常，另有未检查或未配置项。'), findsOneWidget);
    expect(find.text('已验证项目未发现异常'), findsNothing);
    expect(find.text('正常 2'), findsOneWidget);
    expect(find.text('异常 0'), findsOneWidget);
    expect(find.text('未检查 2'), findsOneWidget);
    expect(find.text('未配置 3'), findsOneWidget);
  });

  testWidgets('[补-其他-02] source diagnostics uses Verify label, retains results, and batch-verifies sequentially', (
    tester,
  ) async {
    final sources = _SequentialSources(
      const [
        SourceConfig(id: 's1', kind: SourceKind.local, name: '电影库', address: '/movies'),
        SourceConfig(id: 's2', kind: SourceKind.local, name: '剧集库', address: '/shows'),
      ],
      failIds: const {'s2'},
    );
    addTearDown(sources.dispose);

    final health = SystemHealth(sources: sources);
    await tester.pumpWidget(TestApp(home: DiagnosticsPage(health: health)));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('diagnostics-sources')));
    await tester.pumpAndSettle();

    // Unified button text "验证" instead of "检查目录"
    expect(find.text('检查目录'), findsNothing);
    expect(find.text('验证'), findsNWidgets(2));
    expect(find.byKey(const ValueKey('diagnostics-verify-all-sources')), findsOneWidget);

    await tester.runAsync(() async {
      await tester.tap(find.byKey(const ValueKey('diagnostics-verify-all-sources')));
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pumpAndSettle();

    expect(sources.order, ['s1', 's2']);
    expect(sources.maxInFlight, 1);
    expect(find.textContaining('已用当前权限成功读取来源目录'), findsOneWidget);
    expect(find.textContaining('访问被拒绝'), findsOneWidget);

    // Navigate back and re-enter: previous probe results are retained!
    Navigator.of(
      tester.element(find.byKey(const ValueKey('diagnostics-verify-all-sources'))),
    ).pop();
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('diagnostics-sources')));
    await tester.pumpAndSettle();
    expect(find.textContaining('已用当前权限成功读取来源目录'), findsOneWidget);
    expect(find.textContaining('访问被拒绝'), findsOneWidget);
  });

  testWidgets('[其他-08.1] external diagnostics lists configured services with failure kinds and navigates directly', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    expect(
      classifyExternalError(const ExternalServiceException('auth', code: 'unauthorized')),
      HealthEvidence.accessDenied,
    );
    expect(
      classifyExternalError(const ExternalServiceException('net', code: 'unreachable')),
      HealthEvidence.networkUnavailable,
    );
    expect(
      classifyExternalError(const ExternalServiceException('time', code: 'timeout')),
      HealthEvidence.timedOut,
    );
    expect(
      classifyExternalError(const ExternalServiceException('proto', code: 'incompatible')),
      HealthEvidence.externalIncompatible,
    );

    final health = _FakeHealth({
      for (final area in HealthArea.values)
        area: HealthReading(HealthStatus.unconfigured, HealthEvidence.none),
      HealthArea.external: HealthReading(
        HealthStatus.attention,
        HealthEvidence.accessDenied,
        configured: 2,
        affected: 2,
        services: const [
          ExternalServiceHealthItem(
            id: 'ext:svc-1',
            name: '自建搜索服务',
            status: HealthStatus.unavailable,
            evidence: HealthEvidence.accessDenied,
            pluginId: 'ext:svc-1',
            serviceId: 'svc-1',
          ),
          ExternalServiceHealthItem(
            id: 'model.llm',
            name: 'gpt-4o · api.example.com',
            status: HealthStatus.attention,
            evidence: HealthEvidence.externalIncompatible,
            pluginId: 'model.llm',
          ),
        ],
      ),
    });

    String? openedServiceId;
    await tester.pumpWidget(
      TestApp(
        home: DiagnosticsPage(
          health: health,
          externalServiceDestination: (item) => (_) {
            openedServiceId = item.id;
            return Scaffold(body: Text('Service config: ${item.name}'));
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('diagnostics-external')));
    await tester.pumpAndSettle();

    expect(find.text('已配置的外部服务'), findsOneWidget);
    expect(find.text('自建搜索服务'), findsOneWidget);
    expect(find.text('gpt-4o · api.example.com'), findsOneWidget);
    expect(find.text('访问被拒绝，请检查来源权限或重新授权。'), findsWidgets);
    expect(find.text('服务已响应，但模型目录或工具列表与配置不符。'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('diagnostics-external-ext:svc-1')));
    await tester.pumpAndSettle();
    expect(openedServiceId, 'ext:svc-1');
    expect(find.text('Service config: 自建搜索服务'), findsOneWidget);
  });

  testWidgets('[补-10B-02] diagnostic report uses unified UserFeedbackForm with context and optional attach switch', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await Sentry.init(
      (options) {
        options
          ..dsn = 'https://public@example.invalid/1'
          ..transport = _NoopTransport();
        options.integrations.clear();
      },
      // ignore: invalid_use_of_internal_member
      options: SentryFlutterOptions(),
    );

    final health = _FakeHealth({
      for (final area in HealthArea.values)
        area: HealthReading(HealthStatus.healthy, HealthEvidence.recorded),
    });

    await tester.pumpWidget(
      TestApp(
        home: DiagnosticsPage(
          health: health,
          playbackFailure: HealthEvidence.fileMissing,
        ),
      ),
    );
    await tester.pumpAndSettle();

    final reportEntry = find.byKey(const ValueKey('diagnostics-report'));
    await tester.ensureVisible(reportEntry);
    await tester.tap(reportEntry);
    await tester.pumpAndSettle();

    expect(find.byType(UserFeedbackForm), findsOneWidget);
    expect(find.byKey(const ValueKey('user-feedback-context')), findsOneWidget);
    expect(
      find.byKey(const ValueKey('user-feedback-attach-diagnostics')),
      findsOneWidget,
    );
    expect(find.textContaining('找不到要打开的媒体'), findsWidgets);
  });
}
