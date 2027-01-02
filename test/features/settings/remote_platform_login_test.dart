import 'dart:convert';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/remote_access/remote_access_service.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/data/remote_access/social_sign_in.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/l10n/l10n.dart';

import 'package:openplayx/presentation/settings/platform_login_page.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../app_test_host.dart';
import '../../data/remote_access/relay_subscription_test.dart' show profile;

void main() {
  testWidgets('a desktop sign-in that waits for the browser can be cancelled', (
    tester,
  ) async {
    SocialSignIn.debugDesktop = true;
    SocialSignIn.debugLaunch = (_) async => true;
    addTearDown(() {
      SocialSignIn.debugDesktop = false;
      SocialSignIn.debugLaunch = null;
    });
    await tester.pumpWidget(
      TestApp(
        home: PlatformLoginPage(
          login: (_, _) async {},
          socialProviders: SocialProvider.values,
          socialLogin: (provider) async =>
              await SocialSignIn.signIn(provider) != null,
        ),
      ),
    );
    final l = AppLocalizations.of(
      tester.element(find.byType(PlatformLoginPage)),
    );
    final apple = find.byKey(const ValueKey('social-login-apple'));
    ShadButton button(Finder of) => tester.widget(
      find.descendant(of: of, matching: find.byType(ShadButton)),
    );
    Finder label(String text) =>
        find.descendant(of: apple, matching: find.text(text));
    // The listener is a real one.
    Future<void> settle(Finder finder) async {
      for (var i = 0; i < 100 && finder.evaluate().isEmpty; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump();
      }
      expect(finder, findsOneWidget);
    }

    // A block body: returning the call would wait for the whole sign-in.
    Future<void> press() => tester.runAsync(() async {
      button(apple).onPressed!();
    });

    for (var i = 0; i < 2; i++) {
      await settle(label(l.remotePlatformApple));
      await press();
      await settle(label(l.cancel));
      final google = find.byKey(const ValueKey('social-login-google'));
      expect(button(google).onPressed, isNull);
      await press();
      await settle(label(l.remotePlatformApple));
      expect(button(apple).onPressed, isNotNull);
      expect(button(google).onPressed, isNotNull);
      expect(find.text(l.remotePlatformSocialFailed), findsNothing);
    }
  });

  for (final television in [true, false]) {
    testWidgets('browser sign-in is offered: television=$television', (
      tester,
    ) async {
      late List<SocialProvider> providers;
      await tester.pumpWidget(
        AppExperience(
          television: television,
          child: Builder(
            builder: (context) {
              providers = socialProvidersFor(context, available: (_) => true);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(providers, television ? isEmpty : SocialProvider.values);
    });
  }

  testWidgets(
    'Google/Apple sign-in requires email, stays on cancel, pops on success',
    (tester) async {
      final results = <Object>[
        false,
        const RelayApiException('oauth_email_required', 400),
        true,
      ];
      final used = <SocialProvider>[];
      bool? popped;
      await tester.pumpWidget(
        TestApp(
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                popped = await Navigator.of(context).push<bool>(
                  MaterialPageRoute(
                    builder: (_) => PlatformLoginPage(
                      login: (_, _) async {},
                      socialProviders: SocialProvider.values,
                      socialLogin: (provider) async {
                        used.add(provider);
                        final next = results.removeAt(0);
                        if (next is Exception) throw next;
                        return next as bool;
                      },
                    ),
                  ),
                );
              },
              child: const Text('open'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      final google = find.byKey(const ValueKey('social-login-google'));
      final apple = find.byKey(const ValueKey('social-login-apple'));
      expect(google, findsOneWidget);
      expect(apple, findsOneWidget);
      expect(
        find.descendant(of: google, matching: find.byType(Image)),
        findsOneWidget,
      );
      expect(
        find.descendant(of: apple, matching: find.byIcon(Icons.apple)),
        findsOneWidget,
      );
      await tester.tap(google);
      await tester.pumpAndSettle();
      expect(google, findsOneWidget, reason: 'cancel keeps the page');
      await tester.tap(apple);
      await tester.pumpAndSettle();
      final l = AppLocalizations.of(tester.element(apple));
      expect(find.text(l.remotePlatformSocialEmailRequired), findsOneWidget);
      await tester.tap(apple);
      await tester.pumpAndSettle();
      expect(used, [
        SocialProvider.google,
        SocialProvider.apple,
        SocialProvider.apple,
      ]);
      expect(popped, isTrue);
    },
  );

  testWidgets(
    'pending login shows progress, blocks duplicates, and retries in place',
    (tester) async {
      final first = Completer<void>();
      var calls = 0;
      await tester.pumpWidget(
        TestApp(
          home: PlatformLoginPage(
            login: (email, password) async {
              calls++;
              if (calls == 1) await first.future;
              throw const RelayApiException('invalid_login', 401);
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      for (final field in [
        ('relay-account-email', 'owner@example.com'),
        ('relay-account-password', 'fixture-only'),
      ]) {
        await tester.enterText(
          find.descendant(
            of: find.byKey(ValueKey(field.$1)),
            matching: find.byType(EditableText),
          ),
          field.$2,
        );
      }
      final submit = find.byKey(const ValueKey('relay-login-submit'));
      await tester.ensureVisible(submit);
      await tester.tap(submit);
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.tap(submit);
      expect(calls, 1);
      first.complete();
      await tester.pumpAndSettle();
      expect(find.textContaining('登录失败，请检查账号和密码'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('relay-account-email')),
          matching: find.byType(EditableText),
        ),
        findsOneWidget,
      );
      await tester.tap(submit);
      await tester.pumpAndSettle();
      expect(calls, 2);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Space email registration returns to login with the registered address',
    (tester) async {
      await tester.pumpWidget(
        TestApp(
          home: PlatformLoginPage(
            login: (_, _) async {},
            register: () async => 'registered@example.com',
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('space-email-register')));
      await tester.pumpAndSettle();
      final field = tester.widget<EditableText>(
        find.descendant(
          of: find.byKey(const ValueKey('relay-account-email')),
          matching: find.byType(EditableText),
        ),
      );
      expect(field.controller.text, 'registered@example.com');
      expect(tester.takeException(), isNull);
    },
  );

  for (final rejected in [false, true]) {
    testWidgets(
      'login form submission reports ${rejected ? 'failure' : 'success'}',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final requests = <http.Request>[];
        final db = sqlite3.openInMemory();
        final account = RelaySubscription(
          db,
          client: MockClient((req) async {
            requests.add(req);
            if (req.url.path == '/v1/auth/sessions/login') {
              return http.Response(
                jsonEncode(
                  rejected
                      ? {
                          'error': {'code': 'invalid_login'},
                        }
                      : {
                          'accessToken': 'fixture-access',
                          'refreshToken': 'fixture-refresh',
                          'expiresIn': 900,
                        },
                ),
                rejected ? 401 : 200,
              );
            }
            return http.Response(jsonEncode(profile()), 200);
          }),
        );
        final config = SourceConfigurationService(sqlite3.openInMemory());
        final manager = SourceManager(
          configuration: config,
          remoteAccess: RemoteAccessService(db),
        );
        addTearDown(() async {
          account.close();
          await manager.dispose();
          config.close();
          db.close();
        });
        await tester.pumpWidget(
          TestApp(home: PlatformLoginPage(login: account.login)),
        );
        await tester.pumpAndSettle();
        for (final field in [
          ('relay-account-email', 'owner@example.com'),
          ('relay-account-password', 'fixture-only'),
        ]) {
          await tester.enterText(
            find.descendant(
              of: find.byKey(ValueKey(field.$1)),
              matching: find.byType(EditableText),
            ),
            field.$2,
          );
        }
        await tester.runAsync(() async {
          await tester.tap(find.byKey(const ValueKey('relay-login-submit')));
          await Future<void>.delayed(const Duration(milliseconds: 30));
        });
        await tester.pump(const Duration(seconds: 1));
        await tester.runAsync(() async {
          await Future<void>.delayed(const Duration(milliseconds: 100));
        });
        await tester.pump(const Duration(seconds: 1));
        expect(
          requests.where((r) => r.url.path == '/v1/auth/sessions/login'),
          hasLength(1),
        );
        expect(account.signedIn, !rejected);
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey('relay-account-password')),
          rejected ? findsOneWidget : findsNothing,
        );
        if (rejected) {
          expect(find.textContaining('登录失败，请检查账号和密码'), findsOneWidget);
        }
        expect(tester.takeException(), isNull);
      },
    );
  }
}
