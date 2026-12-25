import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/data/sources/cloud_oauth.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/l10n/l10n.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_section.dart';
import 'package:openplayx/presentation/sources/add_video_page.dart';
import 'package:openplayx/presentation/sources/controllers/source_form_controller.dart';
import 'package:openplayx/presentation/sources/source_instance_form.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';
import 'source_flow_test.dart' show MemorySources;

void main() {
  tearDown(() => CloudOAuth.debugDesktopApp = null);

  SettingsRow row(WidgetTester tester, String key) =>
      tester.widget<SettingsRow>(find.byKey(ValueKey(key)));

  testWidgets(
    'drives this device cannot sign in to say so and keep saved ones listed',
    (tester) async {
      tester.view.physicalSize = const Size(1200, 4000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final library = LibraryService(sqlite3.openInMemory());
      addTearDown(library.close);
      final sources = MemorySources();
      addTearDown(sources.dispose);
      sources.saved.add(
        const SourceConfig(
          id: 'drive',
          kind: SourceKind.dropbox,
          name: 'Shared drive',
          address: 'dropbox://account',
        ),
      );
      await tester.pumpWidget(
        TestApp(
          home: AddVideoPage(
            sources: sources,
            library: library,
            canSignIn: (kind) => kind != SourceKind.dropbox,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(row(tester, 'add-video-dropbox').onTap, isNull);
      expect(
        row(tester, 'add-video-dropbox').description,
        appStrings.cloudNotConfigured,
      );
      expect(row(tester, 'add-video-onedrive').onTap, isNotNull);
      expect(row(tester, 'add-video-onedrive').description, isNull);
      expect(find.text('Shared drive'), findsOneWidget);
    },
  );

  testWidgets('the form offers no sign-in without the settings of a desktop', (
    tester,
  ) async {
    CloudOAuth.debugDesktopApp = CloudOAuthApp.desktop;
    final sources = MemorySources();
    addTearDown(sources.dispose);
    await tester.pumpWidget(
      TestApp(
        home: Scaffold(
          body: SourceInstanceForm(
            manager: sources,
            initialKind: SourceKind.onedrive,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(row(tester, 'cloud-auth-action').onTap, isNull);
    expect(
      row(tester, 'cloud-auth-action').description,
      appStrings.cloudNotConfigured,
    );
    expect(find.byKey(const ValueKey('cloud-auth-cancel')), findsNothing);
  });

  test('a sign-in waiting for the browser can be cancelled', () async {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    var opened = Completer<Uri>();
    binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      if (call.method == 'launch') {
        opened.complete(Uri.parse((call.arguments as Map)['url'] as String));
      }
      return true;
    });
    addTearDown(
      () => binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        null,
      ),
    );
    CloudOAuth.debugDesktopApp = (kind) =>
        CloudOAuthApp.desktop(kind, clientId: 'id', clientSecret: 'secret');
    final failures = <String>[];
    final sources = MemorySources();
    addTearDown(sources.dispose);
    final form = SourceFormController(
      manager: sources,
      initialKind: SourceKind.googledrive,
      onFailure: failures.add,
    );
    Future<bool> closed(Uri login) async {
      final port = Uri.parse(login.queryParameters['redirect_uri']!).port;
      try {
        (await Socket.connect('127.0.0.1', port)).destroy();
        return false;
      } on SocketException {
        return true;
      }
    }

    final login = form.loginCloud();
    final uri = await opened.future;
    expect(form.canCancelCloudLogin, isTrue);
    expect(form.authorizing, isTrue);
    form.cancelCloudLogin();
    await login;
    expect(form.canCancelCloudLogin, isFalse);
    expect(form.busy, isFalse);
    expect(form.cloudAuthStatus, CloudAuthStatus.unauthorized);
    expect(failures, isEmpty);
    expect(await closed(uri), isTrue);

    // Leaving the page ends the wait as well.
    opened = Completer<Uri>();
    final second = form.loginCloud();
    final next = await opened.future;
    form.dispose();
    await second;
    expect(await closed(next), isTrue);
  });
}
