import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/capabilities/diagnostics/system_health.dart';
import 'package:openplayx/capabilities/playback/playback_launcher.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/presentation/settings/settings_page.dart';

class _DiagnosticSources extends SourceManager {
  _DiagnosticSources(this.failures);

  final List<String> failures;
  var calls = 0;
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
}

void main() {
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
    await tester.pumpWidget(const OpenPlayXApp(home: SettingsPage()));
    await tester.pumpAndSettle();
    final diagnostics = find.byKey(const ValueKey('settings-diagnostics'));
    await tester.ensureVisible(diagnostics);
    await tester.tap(diagnostics);
    await tester.pumpAndSettle();

    final sources = find.byKey(const ValueKey('diagnostics-sources'));
    expect(sources, findsOneWidget);
    await tester.tap(sources);
    await tester.pumpAndSettle();
    expect(find.text('Technical details'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    final report = find.byKey(const ValueKey('diagnostics-report'));
    await tester.ensureVisible(report);
    await tester.pumpAndSettle();
    await tester.tap(report);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('diagnostics-preview-report')));
    await tester.pumpAndSettle();
    expect(find.textContaining('"schema_version"'), findsOneWidget);
  });
}
