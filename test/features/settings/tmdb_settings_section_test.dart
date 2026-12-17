import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/metadata/tmdb_credentials.dart';
import 'package:openplayx/presentation/settings/tmdb_settings_section.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';

void main() {
  test('new installations use cloud; existing tokens retain local mode', () {
    final settings = <String, String>{};
    TmdbConfig config() =>
        TmdbConfig.fromSettings((key) => settings[key] ?? '');
    expect(config().usePlatform, true);
    expect(config().configured, true);
    settings[tmdbTokenKey] = 'legacy-token';
    expect(config().usePlatform, false);
    settings[tmdbModeKey] = 'cloud';
    expect(config().usePlatform, true);
    settings[tmdbModeKey] = 'local';
    settings[tmdbTokenKey] = '';
    expect(config().configured, false);
  });

  for (final width in [390.0, 1100.0]) {
    testWidgets(
      'TMDB verifies before activating custom credentials at $width',
      (tester) async {
        tester.view.physicalSize = Size(width, 1000);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final library = LibraryService(sqlite3.openInMemory());
        addTearDown(library.close);
        library.metadata.setSettings({
          tmdbModeKey: 'cloud',
          tmdbTokenKey: 'old-key',
        });
        var allow = false;
        var calls = 0;
        await tester.pumpWidget(
          TestApp(
            home: Scaffold(
              body: TmdbSettingsSection(
                library: library,
                verifyToken: (token) async {
                  calls++;
                  expect(token, 'new-key');
                  if (!allow) throw StateError('rejected');
                },
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final configure = find.byKey(const ValueKey('tmdb-configure'));
        await tester.tap(configure);
        await tester.pumpAndSettle();
        final input = find.descendant(
          of: find.byKey(const ValueKey('tmdb-token')),
          matching: find.byType(EditableText),
        );
        final save = find.byKey(const ValueKey('tmdb-save'));
        await tester.enterText(input, 'new-key');
        await tester.tap(save);
        await tester.pumpAndSettle();
        expect(calls, 1);
        expect(library.metadata.setting(tmdbModeKey), 'cloud');
        expect(library.metadata.setting(tmdbTokenKey), 'old-key');
        expect(tester.widget<EditableText>(input).controller.text, 'new-key');

        allow = true;
        await tester.tap(save);
        await tester.pumpAndSettle();
        expect(calls, 2);
        expect(library.metadata.setting(tmdbModeKey), 'local');
        expect(library.metadata.setting(tmdbTokenKey), 'new-key');
        expect(library.metadata.setting('tmdbRevision'), isNotEmpty);
        await tester.pump(const Duration(seconds: 6));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('tmdb-platform')));
        await tester.pumpAndSettle();
        expect(library.metadata.setting(tmdbModeKey), 'local');
        await tester.tap(find.byKey(const ValueKey('tmdb-set-platform')));
        await tester.pumpAndSettle();
        expect(library.metadata.setting(tmdbModeKey), 'cloud');
        expect(library.metadata.setting(tmdbTokenKey), 'new-key');
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('custom token mode opens Google sign-in then TMDB API settings', (
    tester,
  ) async {
    final library = LibraryService(sqlite3.openInMemory());
    addTearDown(library.close);
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    final messenger = tester.binding.defaultBinaryMessenger;
    final launched = <Map<Object?, Object?>>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'launch');
      launched.add(call.arguments as Map<Object?, Object?>);
      return true;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    await tester.pumpWidget(
      TestApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: TmdbSettingsSection(library: library),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final login = find.byKey(const ValueKey('tmdb-google-sign-in'));
    final apply = find.byKey(const ValueKey('tmdb-request-token'));
    expect(login, findsNothing);
    expect(apply, findsNothing);

    await tester.tap(find.byKey(const ValueKey('tmdb-configure')));
    await tester.pumpAndSettle();
    expect(find.text('配置步骤'), findsOneWidget);
    expect(find.text('3. 粘贴并验证令牌'), findsOneWidget);
    expect(find.textContaining('粘贴到上方'), findsOneWidget);
    await tester.ensureVisible(login);
    await tester.tap(login);
    await tester.pumpAndSettle();
    await tester.ensureVisible(apply);
    await tester.tap(apply);
    await tester.pumpAndSettle();

    expect(launched.map((call) => call['url']), [
      'https://www.themoviedb.org/login/google/start',
      'https://www.themoviedb.org/settings/api',
    ]);
    expect(launched.every((call) => call['useWebView'] == false), isTrue);
    expect(library.metadata.setting(tmdbTokenKey), isEmpty);
    expect(
      TmdbConfig.fromSettings(library.metadata.setting).usePlatform,
      isTrue,
    );
  });

  testWidgets('cannot enable local mode without a token', (tester) async {
    final library = LibraryService(sqlite3.openInMemory());
    await tester.pumpWidget(
      TestApp(
        home: Scaffold(body: TmdbSettingsSection(library: library)),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('tmdb-configure')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('tmdb-save')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('form-status')), findsOneWidget);
    expect(library.metadata.setting(tmdbTokenKey), isEmpty);
    expect(TmdbConfig.fromSettings(library.metadata.setting).usePlatform, true);
    await tester.pumpWidget(const SizedBox());
    library.close();
  });
}
