import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/capabilities/web_playback/web_playback_service.dart';
import 'package:openplayx/presentation/settings/settings_page.dart';
import 'package:openplayx/presentation/settings/web_playback_settings_page.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../app_test_host.dart';
import '../../capabilities/web_playback/web_playback_service_test.dart'
    show TestCatalog;

class _RunningService extends WebPlaybackService {
  _RunningService(super.catalog);
  bool active = true;
  bool failStop = false;
  String? code = '123456';
  final activeSessions = <WebPlaybackSession>[];
  @override
  bool get running => active;
  @override
  String? get address => active ? 'http://127.0.0.1:8090' : null;
  @override
  String? get pairingCode => code;
  @override
  List<WebPlaybackSession> get sessions => activeSessions;
  @override
  void refreshPairingCode() {
    code = '654321';
    notifyListeners();
  }

  @override
  Future<void> endSession(String id) async {
    final session = activeSessions.singleWhere((s) => s.id == id);
    await session.close();
    activeSessions.remove(session);
    notifyListeners();
  }

  @override
  Future<void> stop() async {
    if (failStop) throw StateError('stop failed');
    active = false;
    notifyListeners();
  }
}

void main() {
  testWidgets(
    'running service exposes sharing, pairing, clipboard and session controls',
    (tester) async {
      tester.view.physicalSize = const Size(1100, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final catalog = TestCatalog(File('test/fixtures/test_video.mp4'));
      final service = _RunningService(catalog);
      var released = false;
      final session =
          WebPlaybackSession(
              id: 'session',
              owner: 'browser',
              media: catalog.item,
              device: 'Living room',
              progressSession: 'progress',
              stream: PlayableStream(
                Uri.parse('http://127.0.0.1/movie'),
                release: () async => released = true,
              ),
            )
            ..positionMs = 65000
            ..durationMs = 3661000;
      service.activeSessions.add(session);
      addTearDown(() async {
        await session.close();
        service.dispose();
      });
      final clipboard = <String>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData')
            clipboard.add((call.arguments as Map)['text'] as String);
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      await tester.pumpWidget(
        TestApp(home: WebPlaybackSettingsPage(service: service)),
      );
      await tester.pumpAndSettle();
      final l = AppLocalizations.of(
        tester.element(find.byType(WebPlaybackSettingsPage)),
      );
      expect(find.text('123 456'), findsOneWidget);
      expect(find.textContaining('00:01:05 / 01:01:01'), findsOneWidget);
      await tester.tap(find.widgetWithText(ShadButton, l.shadCopy));
      await tester.pumpAndSettle();
      expect(clipboard, [service.address]);
      await tester.tap(find.text(l.webPlaybackRefreshCode));
      await tester.pumpAndSettle();
      expect(find.text('654 321'), findsOneWidget);
      final share = find.byType(ShadSwitch).last;
      await tester.tap(share);
      await tester.pumpAndSettle();
      expect(service.sharedScopes, {'movies'});
      await tester.tap(find.text(l.webPlaybackEndSession));
      await tester.pumpAndSettle();
      expect(released, isTrue);
      expect(service.sessions, isEmpty);
      expect(find.text(l.webPlaybackNoSessions), findsOneWidget);
      await tester.tap(share);
      await tester.pumpAndSettle();
      expect(service.sharedScopes, isEmpty);
      service.code = null;
      // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
      service.notifyListeners();
      await tester.pump();
      expect(find.text(l.webPlaybackExpired), findsOneWidget);
      service.failStop = true;
      await tester.tap(find.byKey(const ValueKey('web-playback-toggle')));
      await tester.pumpAndSettle();
      expect(find.text(l.webPlaybackFailed), findsWidgets);
      expect(service.running, isTrue);
      service.failStop = false;
      await tester.tap(find.byKey(const ValueKey('web-playback-toggle')));
      await tester.pumpAndSettle();
      expect(service.running, isFalse);
      expect(find.text(l.webPlaybackStopped), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    },
  );
  for (final width in [390.0, 1100.0]) {
    testWidgets('Web service settings navigates and fits at $width', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 1300);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final service = WebPlaybackService(
        TestCatalog(File('test/fixtures/test_video.mp4')),
      );
      addTearDown(service.dispose);
      await tester.pumpWidget(
        TestApp(home: SettingsPage(webPlayback: service)),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('settings-web-playback')));
      await tester.pumpAndSettle();
      expect(find.byType(WebPlaybackSettingsPage), findsOneWidget);
      final l = AppLocalizations.of(
        tester.element(find.byType(WebPlaybackSettingsPage)),
      );
      expect(find.text(l.webPlaybackStopped), findsOneWidget);
      expect(find.text('Movies'), findsOneWidget);
      expect(find.text(l.webPlaybackCode), findsNothing);
      expect(service.running, isFalse);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });
  }
}
