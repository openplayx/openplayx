import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/app_platform.dart';
import 'package:openplayx/capabilities/space/cloud_sign_in_handoff.dart';
import 'package:openplayx/data/sources/cloud_oauth.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/l10n/l10n.dart';
import 'package:openplayx/presentation/settings/television_sign_in_page.dart';

import '../../app_test_host.dart';
import '../../support/fake_sign_in_api.dart';
import '../sources/source_flow_test.dart' show MemorySources;

final _tokens = CloudTokens('access', 'refresh', DateTime.utc(2030));

void main() {
  setUp(() => AppPlatform.debugOperatingSystem = 'ios');
  tearDown(() => AppPlatform.debugOperatingSystem = null);

  late FakeSignInApi api;
  late CloudSignInHandoff tv;
  late CloudSignInRequest request;

  Future<void> settle(WidgetTester tester, [int seconds = 0]) async {
    for (var i = 0; i < 10 + seconds * 2; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 5)),
      );
      await tester.pump(
        seconds == 0
            ? const Duration(milliseconds: 20)
            : const Duration(milliseconds: 500),
      );
    }
  }

  Finder step(String name) => find.byKey(ValueKey('tv-sign-in-$name'));
  Future<void> tap(WidgetTester tester, String which) async {
    await tester.tap(find.byKey(ValueKey('tv-sign-in-$which')));
    await settle(tester);
  }

  Future<void> start(WidgetTester tester, {String? account}) async {
    api = FakeSignInApi();
    tv = api.device().cloudSignIn;
    request = (await tester.runAsync(
      () => tv.start(SourceKind.googledrive, account: account),
    ))!;
  }

  Future<void> open(
    WidgetTester tester, {
    bool joined = true,
    Future<CloudTokens?> Function(SourceKind)? signIn,
    String account = 'lin@example.com',
  }) async {
    tester.view.physicalSize = const Size(440, 956);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final sources = MemorySources();
    addTearDown(sources.dispose);
    await tester.pumpWidget(
      TestApp(
        home: TelevisionSignInPage(
          space: api.device(joined: joined),
          sources: sources,
          input: request.qr,
          signIn: signIn ?? (_) async => _tokens,
          accountName: (_, _) async => account,
          patience: 3,
        ),
      ),
    );
    await settle(tester);
  }

  testWidgets('shows the television, signs in and waits for it', (
    tester,
  ) async {
    await start(tester);
    await open(tester);
    expect(find.text('客厅电视'), findsOneWidget);
    expect(find.textContaining('Samsung'), findsOneWidget);
    expect(find.text(request.safetyCode), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tap(tester, 'primary');
    expect(step('delivering'), findsOneWidget);
    final (_, tokens) = (await tester.runAsync(() => tv.claim(request)))!;
    expect(tokens?.refreshToken, 'refresh');
    await tester.runAsync(() => tv.finish(request));
    await settle(tester, 3);
    expect(step('done'), findsOneWidget);
    expect(
      find.text(appStrings.tvSignInDone('客厅电视', 'Google Drive')),
      findsOneWidget,
    );
  });

  testWidgets('rejecting tells the television', (tester) async {
    await start(tester);
    await open(tester);
    await tap(tester, 'secondary');
    expect(api.status, 'rejected');
  });

  testWidgets('a cancelled sign-in can be repeated', (tester) async {
    await start(tester);
    var attempts = 0;
    await open(tester, signIn: (_) async => attempts++ == 0 ? null : _tokens);
    await tap(tester, 'primary');
    expect(step('unfinished'), findsOneWidget);
    expect(api.envelope, isNull);
    await tap(tester, 'primary');
    expect(api.status, 'delivered');
    await settle(tester, 8);
  });

  testWidgets('another account is asked about before it is handed over', (
    tester,
  ) async {
    await start(tester, account: 'LIN@example.com');
    await open(tester, account: 'movies@example.com');
    await tap(tester, 'primary');
    expect(step('otherAccount'), findsOneWidget);
    expect(
      find.text(
        appStrings.tvSignInOtherAccountHint(
          'movies@example.com',
          'LIN@example.com',
        ),
      ),
      findsOneWidget,
    );
    expect(api.envelope, isNull);
    await tap(tester, 'primary');
    expect(api.status, 'delivered');
    await settle(tester, 8);
  });

  testWidgets('the same account is not asked about', (tester) async {
    await start(tester, account: 'LIN@example.com');
    await open(tester);
    await tap(tester, 'primary');
    expect(api.status, 'delivered');
    await settle(tester, 8);
  });

  testWidgets('a silent television is retried without a new sign-in', (
    tester,
  ) async {
    await start(tester);
    var signIns = 0;
    await open(
      tester,
      signIn: (_) async {
        signIns++;
        return _tokens;
      },
    );
    await tap(tester, 'primary');
    await settle(tester, 8);
    expect(step('undelivered'), findsOneWidget);
    await tap(tester, 'primary');
    await tester.runAsync(() => tv.finish(request));
    await settle(tester, 3);
    expect(step('done'), findsOneWidget);
    expect(signIns, 1);
  });

  testWidgets('explains why a television cannot be served', (tester) async {
    await start(tester);
    api.lookupError = ('sign_in_space_mismatch', 403);
    await open(tester);
    expect(step('otherSpace'), findsOneWidget);

    await open(tester, joined: false);
    await tester.pumpWidget(const SizedBox());
    await open(tester, joined: false);
    expect(step('otherSpace'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    api.lookupError = ('sign_in_expired', 410);
    await open(tester);
    expect(step('expired'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    api
      ..lookupError = null
      ..offline = true;
    await open(tester);
    expect(step('lookupFailed'), findsOneWidget);
    api.offline = false;
    await tap(tester, 'primary');
    expect(find.text('客厅电视'), findsOneWidget);
  });

  testWidgets('a wrong typed code is corrected in place', (tester) async {
    await start(tester);
    final sources = MemorySources();
    addTearDown(sources.dispose);
    await tester.pumpWidget(
      TestApp(
        home: TelevisionSignInCodePage(space: api.device(), sources: sources),
      ),
    );
    await settle(tester);
    final field = find.byKey(const ValueKey('tv-sign-in-code'));
    await tester.enterText(field, 'K7M4Q 2XR9I');
    await tap(tester, 'code-next');
    expect(find.text(appStrings.tvSignInCodeInvalid), findsOneWidget);
    await tester.enterText(field, 'k7m4q 2xr9t');
    await settle(tester);
    expect(find.text(appStrings.tvSignInCodeInvalid), findsNothing);
    await tap(tester, 'code-next');
    await settle(tester, 2);
    expect(find.text('客厅电视'), findsOneWidget);
  });

  testWidgets('the entry shows only where it works', (tester) async {
    await start(tester);
    final entry = find.byKey(const ValueKey('settings-tv-sign-in'));
    Future<void> show() async {
      final sources = MemorySources();
      addTearDown(sources.dispose);
      await tester.pumpWidget(
        TestApp(
          home: Scaffold(
            body: TelevisionSignInButton(
              key: UniqueKey(),
              space: api.device(),
              sources: sources,
              openSpace: () {},
            ),
          ),
        ),
      );
      await settle(tester);
    }

    await show();
    expect(entry, findsOneWidget);
    api.supported = false;
    await show();
    expect(entry, findsNothing);
    api.supported = true;
    for (final system in ['windows', 'linux', 'tizen', 'tvos']) {
      AppPlatform.debugOperatingSystem = system;
      await show();
      expect(entry, findsNothing, reason: system);
    }
  });
}
