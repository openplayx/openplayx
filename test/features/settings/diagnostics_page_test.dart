import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/diagnostics/system_health.dart';
import 'package:openplayx/capabilities/playback/playback_launcher.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/presentation/settings/settings_page.dart';

import '../../app_test_host.dart';

class _DiagnosticSources extends SourceManager {
  _DiagnosticSources(this.failures);

  final List<String> failures;
  var calls = 0;
  final offsets = <int>[];
  @override
  List<SourceConfig> get visibleConfigs => [
    const SourceConfig(
      id: 'source',
      kind: SourceKind.local,
      name: '',
      address: '/test',
    ),
  ];

  @override
  Future<void> testConnection(String id) async {
    if (calls++ < failures.length) {
      throw PluginException(failures[calls - 1], 'private details');
    }
  }

  @override
  Future<ResourceRef?> parent(ResourceRef ref) async =>
      ResourceRef(ref.instanceId, '/test');

  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) async {
    offsets.add(request.offset);
    expect(request.node?.instanceId, 'source');
    expect(request.node?.id, '/test');
    if (request.offset == 0) return const BrowseResult([], nextOffset: 1);
    return const BrowseResult([
      SourceEntry(
        ResourceRef('source', '/test/film.mkv'),
        'film.mkv',
        isFolder: false,
      ),
    ]);
  }
}

class _DiagnosticSpace extends Fake implements SpaceModel {
  @override
  String? accountId = 'space-test';
  @override
  bool enabled = true;
  @override
  bool busy = false;
  @override
  bool spaceKeyMissing = false;
  @override
  int configurationConflicts = 0;
  @override
  int pendingCount = 0;
  @override
  String? error;
  @override
  DateTime? lastSyncAt;
  @override
  bool get spaceAdmin => true;
  @override
  bool get hasConnectorStatus => true;
  @override
  List<Map<String, dynamic>> spaceConnectors = [];

  int refreshes = 0;
  int connectorRefreshes = 0;

  @override
  Future<void> refresh() async {
    if (++refreshes == 1) {
      error = 'sync_unavailable';
    } else {
      error = null;
      lastSyncAt = DateTime.now();
    }
  }

  @override
  Future<void> refreshConnectors() async => connectorRefreshes++;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'media checks browse only the parent and distinguish hidden from missing',
    () async {
      final sources = _DiagnosticSources([]);
      addTearDown(sources.dispose);
      final health = SystemHealth(sources: sources);
      final found = await health.checkMedia(
        const ResourceRef('source', '/test/film.mkv'),
        compatibilityTried: true,
      );
      expect(found.checks[MediaCheck.file], HealthEvidence.fileReachable);
      expect(sources.offsets, [0, 1]);
      final hidden = await health.checkMedia(
        const ResourceRef('source', '/test/hidden.mkv'),
      );
      expect(hidden.checks[MediaCheck.file], HealthEvidence.unchecked);
      final unknown = await health.checkMedia(
        const ResourceRef('unknown', '/test/film.mkv'),
      );
      expect(unknown.evidence, HealthEvidence.noRoute);
      expect(sources.offsets, [0, 1, 0, 1]);
      expect(sources.calls, 0);
    },
  );

  test(
    'sync checks report conflicts, revoked access and transient retry',
    () async {
      final space = _DiagnosticSpace()..configurationConflicts = 2;
      final health = SystemHealth(space: space);
      Future<HealthReading> read() => health.read(HealthArea.sync);
      final conflict = await read();
      expect(conflict.evidence, HealthEvidence.syncConflict);
      expect(conflict.affected, 2);
      space.configurationConflicts = 0;
      space.spaceKeyMissing = true;
      expect(
        (await health.retrySync()).evidence,
        HealthEvidence.spaceKeyMissing,
      );
      expect(space.refreshes, 0);
      space.spaceKeyMissing = false;
      space.error = 'content_confirmation_required';
      expect((await read()).evidence, HealthEvidence.pendingSync);
      space.error = 'sync_device_revoked';
      expect((await read()).evidence, HealthEvidence.accessDenied);
      space.error = null;
      space.pendingCount = 3;
      expect((await read()).pending, 3);
      space.pendingCount = 0;
      space.busy = true;
      expect((await read()).status, HealthStatus.unknown);
      space.busy = false;
      final recovered = await health.retrySync();
      expect(space.refreshes, 2);
      expect(recovered.status, HealthStatus.healthy);
      expect(recovered.observedAt, space.lastSyncAt);
      expect(
        recovered.toJson(),
        containsPair('last_observed_at', isA<String>()),
      );
    },
  );

  test(
    'Connector checks count enabled devices and distinguish stale reports',
    () async {
      final sources = _DiagnosticSources([]);
      addTearDown(sources.dispose);
      final now = DateTime.now().toUtc();
      final space = _DiagnosticSpace()
        ..spaceConnectors = [
          {'status': 'enabled', 'activeNodeAt': now.toIso8601String()},
          {
            'status': 'enabled',
            'activeNodeAt': now
                .subtract(const Duration(hours: 1))
                .toIso8601String(),
          },
          {'status': 'disabled'},
        ];
      final health = SystemHealth(sources: sources, space: space);
      final stale = await health.read(HealthArea.connector);
      expect(stale.evidence, HealthEvidence.connectorStale);
      expect(stale.configured, 2);
      expect(stale.affected, 1);
      expect(stale.observedAt, now);
      space.spaceConnectors.removeAt(1);
      final fresh = await health.read(
        HealthArea.connector,
        refreshRemote: true,
      );
      expect(fresh.evidence, HealthEvidence.connectorRecent);
      expect(space.connectorRefreshes, 1);
      space.spaceConnectors.first['activeNodeAt'] = 'unknown';
      expect(
        (await health.read(HealthArea.connector)).status,
        HealthStatus.unknown,
      );
    },
  );

  test(
    'external checks share an in-flight probe and redact failures',
    () async {
      final probe = Completer<HealthReading>();
      var calls = 0;
      final health = SystemHealth(
        externalReading: () =>
            HealthReading(HealthStatus.unknown, HealthEvidence.unchecked),
        externalProbe: () {
          if (++calls == 1) return probe.future;
          throw const SocketException('private host');
        },
      );
      expect(
        (await health.read(HealthArea.external)).evidence,
        HealthEvidence.unchecked,
      );
      final first = health.read(HealthArea.external, refreshRemote: true);
      final second = health.read(HealthArea.external, refreshRemote: true);
      probe.complete(
        HealthReading(HealthStatus.healthy, HealthEvidence.externalVerified),
      );
      expect((await first).status, HealthStatus.healthy);
      expect((await second).status, HealthStatus.healthy);
      expect(calls, 1);
      final failed = await health.read(
        HealthArea.external,
        refreshRemote: true,
      );
      expect(failed.evidence, HealthEvidence.networkUnavailable);
      expect(jsonEncode(failed.toJson()), isNot(contains('private host')));
    },
  );

  test('playback reports low capacity without a media probe', () async {
    const storage = MethodChannel('openplayx/transfer_storage');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    var free = 128 * 1024 * 1024;
    messenger.setMockMethodCallHandler(storage, (call) async {
      expect(call.method, 'availableBytes');
      return free;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(storage, null));
    final health = SystemHealth();
    final low = await health.read(HealthArea.playback);
    expect(low.evidence, HealthEvidence.storageLow);
    expect(low.availableBytes, free);
    free = 1024 * 1024 * 1024;
    expect(
      (await health.read(HealthArea.playback)).status,
      HealthStatus.healthy,
    );
  });
  test('a source retries one temporary failure and never retries an authentication failure', () async {
    final recovered = _DiagnosticSources(['timeout']);
    final success = await SystemHealth(sources: recovered)
        .checkSource('source');
    expect(success.evidence, HealthEvidence.folderReachable);
    expect(recovered.calls, 2);

    final stillOffline = _DiagnosticSources(['timeout', 'timeout']);
    final timedOut = await SystemHealth(sources: stillOffline)
        .checkSource('source');
    expect(timedOut.evidence, HealthEvidence.timedOut);
    expect(stillOffline.calls, 2);

    final denied = _DiagnosticSources(['authRequired']);
    final failed = await SystemHealth(sources: denied).checkSource('source');
    expect(failed.evidence, HealthEvidence.accessDenied);
    expect(denied.calls, 1);
  });

  test('report serializes classified evidence without the media reference', () {
    const path = '/private/media/private-name.mkv';
    final failure = HealthEvidence.fromFailure(
      const MediaUnavailable(ResourceRef('@local', path)),
    );
    final report = encodeHealthReport({
      HealthArea.external: HealthReading(
        HealthStatus.unconfigured,
        HealthEvidence.none,
      ),
    }, playbackFailure: failure);

    final json = jsonDecode(report) as Map<String, dynamic>;
    expect(json['playback_failure'], 'fileMissing');
    expect(json['checks']['external']['status'], 'unconfigured');
    expect(json['checks']['external']['checked_at'], isA<String>());
    expect(json, isNot(contains('environment')));
    expect(report, isNot(contains(path)));
    expect(HealthStatus.unconfigured.hasIssue, isFalse);
    expect(HealthStatus.unknown.hasIssue, isFalse);
  });

  test(
    'media diagnostics verify local file access and redact private paths',
    () async {
      final directory = await Directory.systemTemp.createTemp('opx-health-');
      addTearDown(() => directory.delete(recursive: true));
      final file = await File('${directory.path}/private-media.mkv')
          .writeAsString('data');
      final service = SystemHealth();
      final readable = await service.checkMedia(
        ResourceRef('@local', file.path),
        protectedMedia: true,
      );
      final missing = await service.checkMedia(
        ResourceRef('@local', '${directory.path}/missing.mkv'),
      );
      expect(readable.checks[MediaCheck.file], HealthEvidence.fileReachable);
      expect(
        readable.checks[MediaCheck.decoder],
        HealthEvidence.protectedMedia,
      );
      expect(missing.checks[MediaCheck.file], HealthEvidence.fileMissing);
      final report = encodeHealthReport({}, mediaReading: readable);
      expect(report, contains('fileReachable'));
      expect(report, isNot(contains(directory.path)));
      expect(HealthEvidence.networkUnavailable.transient, isTrue);
      expect(HealthEvidence.accessDenied.transient, isFalse);
      expect(HealthEvidence.quotaExhausted.transient, isFalse);
    },
  );

  testWidgets('settings opens health, check details and report preview', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(402, 874);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(TestApp(home: const SettingsPage()));
    await tester.pumpAndSettle();
    final diagnostics = find.byKey(const ValueKey('settings-diagnostics'));
    await tester.ensureVisible(diagnostics);
    await tester.tap(diagnostics);
    await tester.pumpAndSettle();

    final sources = find.byKey(const ValueKey('diagnostics-sources'));
    expect(sources, findsOneWidget);
    await tester.tap(sources);
    await tester.pumpAndSettle();
    final technical = find.text('技术详情');
    await tester.ensureVisible(technical);
    await tester.tap(technical);
    await tester.pumpAndSettle();
    expect(find.byType(SelectableText), findsOneWidget);
    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();

    final report = find.byKey(const ValueKey('diagnostics-report'));
    await tester.ensureVisible(report);
    await tester.pumpAndSettle();
    await tester.tap(report);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('diagnostics-preview-report')));
    await tester.pumpAndSettle();
    expect(find.textContaining('"schema_version"'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
