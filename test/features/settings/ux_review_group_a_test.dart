import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/library/library_database.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/data/sync/sync_service.dart';
import 'package:openplayx/l10n/l10n.dart';
import 'package:openplayx/presentation/settings/platform_login_page.dart';
import 'package:openplayx/presentation/settings/space_password_page.dart';
import 'package:openplayx/presentation/settings/sync_space_page.dart';
import 'package:openplayx/presentation/shared/adaptive/app_page.dart';
import 'package:openplayx/presentation/shared/adaptive/assistant_action.dart';
import 'package:openplayx/presentation/shared/foundations/icons/app_icons.dart';
import 'package:openplayx/presentation/shell/welcome_page.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';
import '../../space_test_model.dart';

class _FakeSpaceModel extends SpaceModel {
  _FakeSpaceModel(
    super.sync, {
    required this.onStartPairing,
    this.onLeaveSpace,
    this.fakeUsesSpaceSession = false,
  });

  final Future<Map<String, dynamic>> Function({bool keyOnly}) onStartPairing;
  final Future<void> Function()? onLeaveSpace;
  final bool fakeUsesSpaceSession;

  @override
  bool get usesSpaceSession => fakeUsesSpaceSession || super.usesSpaceSession;

  @override
  Future<Map<String, dynamic>> startPairing({bool keyOnly = false}) =>
      onStartPairing(keyOnly: keyOnly);

  @override
  Future<bool> claimPairing({bool keyOnly = false, VoidCallback? onApproved}) =>
      Future.value(false);

  @override
  Future<void> cancelPairing() => Future.value();

  @override
  Future<void> leaveSpace() => onLeaveSpace?.call() ?? Future.value();
}

AccountSyncService _makeSync(WidgetTester tester) {
  final config = sqlite3.openInMemory();
  final db = sqlite3.openInMemory();
  ConfigurationDatabase.initialize(config);
  LibraryDatabase.initialize(db);
  final account = RelaySubscription(
    config,
    namespace: 'sync_space',
    client: MockClient((_) async => http.Response(jsonEncode({}), 200)),
  );
  final sync = AccountSyncService(config, db, spaceAccount: account);
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox());
    sync.dispose();
    account.close();
    db.close();
    config.close();
  });
  return sync;
}

void main() {
  group('[G-07-子1] AppPage header back button and AssistantButton 44x44', () {
    testWidgets('narrow AppPage wraps all trailing actions and Ask together', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(300, 640);
      addTearDown(tester.view.reset);
      var askOpened = false;
      await tester.pumpWidget(
        TestApp(
          home: AssistantAction(
            label: 'Ask',
            onPressed: () => askOpened = true,
            child: AppPage(
              pageContext: const PageContextData(pageType: 'test'),
              title: const Text(
                'A very long title with several header actions',
              ),
              trailing: [
                for (var i = 0; i < 5; i++)
                  ShadIconButton.ghost(
                    key: ValueKey('header-action-$i'),
                    width: AppPage.headerHeight,
                    height: AppPage.headerHeight,
                    icon: const Icon(Icons.refresh),
                    onPressed: () {},
                  ),
              ],
              body: const SizedBox.shrink(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final finders = [
        for (var i = 0; i < 5; i++) find.byKey(ValueKey('header-action-$i')),
        find.byType(AssistantButton),
      ];
      final rects = finders.map(tester.getRect).toList();
      expect(rects.map((rect) => rect.top).toSet().length, greaterThan(1));
      for (var i = 0; i < finders.length; i++) {
        expect(finders[i].hitTestable(), findsOneWidget);
        expect(rects[i].left, greaterThanOrEqualTo(0));
        expect(rects[i].right, lessThanOrEqualTo(300));
        for (final prior in rects.take(i)) {
          expect(rects[i].overlaps(prior), isFalse);
        }
      }
      await tester.tap(find.byType(AssistantButton));
      expect(askOpened, isTrue);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      'back button and AssistantButton are >= 44x44, edge-clickable, and do not overlap adjacent trailing controls',
      (tester) async {
        var assistantOpened = false;
        var trailingTapped = false;
        var popped = false;

        await tester.pumpWidget(
          TestApp(
            home: Builder(
              builder: (context) => TextButton(
                onPressed: () async {
                  await Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (_) => AssistantAction(
                        label: 'AI 助手',
                        onPressed: () => assistantOpened = true,
                        child: AppPage(
                          pageContext: const PageContextData(pageType: 'test'),
                          title: const Text('测试页面'),
                          trailing: [
                            ShadIconButton.ghost(
                              key: const ValueKey('header-trailing-btn'),
                              width: AppPage.headerHeight,
                              height: AppPage.headerHeight,
                              icon: const Icon(Icons.refresh),
                              onPressed: () => trailingTapped = true,
                            ),
                          ],
                          body: const SizedBox.shrink(),
                        ),
                      ),
                    ),
                  );
                  popped = true;
                },
                child: const Text('open'),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(AppPage.headerHeight, greaterThanOrEqualTo(44.0));
        expect(const AssistantButton().size, greaterThanOrEqualTo(44.0));

        await tester.tap(find.text('open'));
        await tester.pumpAndSettle();

        final backButton = find.ancestor(
          of: find.byIcon(AppIcons.back),
          matching: find.byType(ShadIconButton),
        );
        final assistantButton = find.byType(AssistantButton);
        final trailingButton = find.byKey(
          const ValueKey('header-trailing-btn'),
        );

        final backRect = tester.getRect(backButton);
        final assistantRect = tester.getRect(assistantButton);
        final trailingRect = tester.getRect(trailingButton);

        expect(backRect.width, greaterThanOrEqualTo(44.0));
        expect(backRect.height, greaterThanOrEqualTo(44.0));
        expect(assistantRect.width, greaterThanOrEqualTo(44.0));
        expect(assistantRect.height, greaterThanOrEqualTo(44.0));
        expect(trailingRect.right, lessThanOrEqualTo(assistantRect.left));

        // Edge-click trailing button (near top-left corner inside hit area)
        await tester.tapAt(trailingRect.topLeft + const Offset(2, 2));
        await tester.pump();
        expect(trailingTapped, isTrue);
        expect(assistantOpened, isFalse);

        // Edge-click assistant button (near bottom-right corner inside hit area)
        await tester.tapAt(assistantRect.bottomRight - const Offset(2, 2));
        await tester.pump();
        expect(assistantOpened, isTrue);

        // Edge-click back button (near top-left corner inside hit area)
        await tester.tapAt(backRect.topLeft + const Offset(2, 2));
        await tester.pumpAndSettle();
        expect(popped, isTrue);
      },
    );
  });

  group('[01-02.1-子1] PlatformLoginPage title reflects login or register', () {
    testWidgets(
      'shows login-or-register title when register callback is provided and not reauthenticating',
      (tester) async {
        var registerCalls = 0;
        await tester.pumpWidget(
          TestApp(
            home: PlatformLoginPage(
              login: (_, _) async {},
              register: () async {
                registerCalls++;
                return 'newuser@example.com';
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        final l = AppLocalizations.of(
          tester.element(find.byType(PlatformLoginPage)),
        );
        expect(find.text(l.remotePlatformLoginOrRegister), findsOneWidget);
        expect(
          find.byKey(const ValueKey('space-email-register')),
          findsOneWidget,
        );

        await tester.tap(find.byKey(const ValueKey('space-email-register')));
        await tester.pumpAndSettle();
        expect(registerCalls, 1);
        final emailField = tester.widget<EditableText>(
          find.descendant(
            of: find.byKey(const ValueKey('relay-account-email')),
            matching: find.byType(EditableText),
          ),
        );
        expect(emailField.controller.text, 'newuser@example.com');
      },
    );

    testWidgets(
      'keeps login title when register is null and verify title when reauthenticating',
      (tester) async {
        await tester.pumpWidget(
          TestApp(home: PlatformLoginPage(login: (_, _) async {})),
        );
        await tester.pumpAndSettle();
        final l = AppLocalizations.of(
          tester.element(find.byType(PlatformLoginPage)),
        );
        expect(find.text(l.remotePlatformLoginOrRegister), findsNothing);
        expect(find.text(l.remotePlatformLogin), findsWidgets);

        await tester.pumpWidget(
          TestApp(
            home: PlatformLoginPage(
              email: 'owner@example.com',
              reauthenticate: true,
              login: (_, _) async {},
              register: () async => null,
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text(l.flowResetVerify), findsWidgets);
        expect(find.text(l.remotePlatformLoginOrRegister), findsNothing);
      },
    );
  });

  group('[01-03.1-子1] PlatformLoginPage inline email error & safe error map', () {
    testWidgets(
      'invalid email focuses email input, shows liveRegion error below input, preserves text, and clears on edit',
      (tester) async {
        var loginCalls = 0;
        await tester.pumpWidget(
          TestApp(
            home: PlatformLoginPage(
              login: (_, _) async {
                loginCalls++;
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        final emailEditable = find.descendant(
          of: find.byKey(const ValueKey('relay-account-email')),
          matching: find.byType(EditableText),
        );
        await tester.enterText(emailEditable, 'bad-email');
        await tester.tap(find.byKey(const ValueKey('relay-login-submit')));
        await tester.pumpAndSettle();

        final l = AppLocalizations.of(
          tester.element(find.byType(PlatformLoginPage)),
        );
        expect(loginCalls, 0);
        final errorFinder = find.byKey(
          const ValueKey('relay-account-email-error'),
        );
        expect(errorFinder, findsOneWidget);
        expect(find.text(l.remotePlatformInvalidEmail), findsOneWidget);

        // Verify liveRegion semantics
        final semantics = tester.widget<Semantics>(
          find
              .ancestor(of: errorFinder, matching: find.byType(Semantics))
              .first,
        );
        expect(semantics.properties.liveRegion, isTrue);

        // Input text preserved & focused
        final editable = tester.widget<EditableText>(emailEditable);
        expect(editable.controller.text, 'bad-email');
        expect(editable.focusNode.hasFocus, isTrue);

        // Editing clears email error
        await tester.enterText(emailEditable, 'bad-email@');
        await tester.pump();
        expect(errorFinder, findsNothing);
      },
    );

    testWidgets(
      'maps network errors to retryable network message and auth/other errors to unified errSignInFailed without leaking raw details',
      (tester) async {
        final errors = <Object>[
          const SocketException('Connection refused to 10.0.0.1'),
          const HandshakeException('TLS handshake failed'),
          TimeoutException('Request timed out after 30s'),
          http.ClientException('Client failed'),
          const RelayApiException('gateway_down', 503),
          const RelayApiException('offline', 0),
          const RelayApiException('user_not_found', 404),
          const FormatException('RAW_FORMAT_SECRET_MESSAGE'),
          StateError('RAW_STATE_ERROR_SECRET'),
        ];
        var index = 0;
        await tester.pumpWidget(
          TestApp(
            home: PlatformLoginPage(
              email: 'owner@example.com',
              login: (_, _) async {
                throw errors[index++];
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        final l = AppLocalizations.of(
          tester.element(find.byType(PlatformLoginPage)),
        );
        await tester.enterText(
          find.descendant(
            of: find.byKey(const ValueKey('relay-account-password')),
            matching: find.byType(EditableText),
          ),
          'secret123',
        );

        final submit = find.byKey(const ValueKey('relay-login-submit'));
        // First 6 errors are network/connectivity -> remotePlatformNetworkRetry
        for (var i = 0; i < 6; i++) {
          await tester.tap(submit);
          await tester.pumpAndSettle();
          expect(find.text(l.remotePlatformNetworkRetry), findsOneWidget);
          expect(find.textContaining('Connection refused'), findsNothing);
          expect(find.textContaining('TLS handshake'), findsNothing);
        }

        // Next 3 errors are auth/format/other -> unified errSignInFailed
        for (var i = 0; i < 3; i++) {
          await tester.tap(submit);
          await tester.pumpAndSettle();
          expect(find.text(l.errSignInFailed), findsOneWidget);
          expect(
            find.textContaining('RAW_FORMAT_SECRET_MESSAGE'),
            findsNothing,
          );
          expect(find.textContaining('RAW_STATE_ERROR_SECRET'), findsNothing);
          expect(find.textContaining('user_not_found'), findsNothing);
        }
      },
    );
  });

  group('[01-05.1-子1 & 01-05.2-子1] SyncSpaceJoinPage countdown & waiting', () {
    testWidgets(
      'ticks countdown from epoch ms expiresAt, expires immediately when <= 0, and supports regenerate',
      (tester) async {
        final sync = _makeSync(tester);
        var startCount = 0;
        final model = _FakeSpaceModel(
          sync,
          onStartPairing: ({bool keyOnly = false}) async {
            startCount++;
            final expires = DateTime.now()
                .add(Duration(seconds: startCount == 1 ? 2 : 120))
                .millisecondsSinceEpoch;
            return {
              'code': startCount == 1 ? 'ABCDEF2345' : 'ABCDEF2346',
              'safety_code': '4321',
              'expiresAt': expires,
            };
          },
        );

        await tester.pumpWidget(TestApp(home: SyncSpaceJoinPage(space: model)));
        await tester.pumpAndSettle();

        final l = AppLocalizations.of(
          tester.element(find.byType(SyncSpaceJoinPage)),
        );
        expect(find.text(l.syncSpaceWaiting), findsOneWidget);
        expect(
          find.byKey(const ValueKey('sync-space-safety-code')),
          findsOneWidget,
        );
        expect(find.text(l.syncSpaceSafetyCode('4321')), findsOneWidget);

        final expiresText = tester.widget<Text>(
          find.byKey(const ValueKey('sync-space-expires')),
        );
        expect(expiresText.data, contains('0:0'));

        // Wait real wall-clock > 2s via runAsync then pump timer tick
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 2200)),
        );
        await tester.pump(const Duration(seconds: 1));

        expect(find.text(l.welcomePairExpired), findsOneWidget);
        expect(find.text(l.syncSpaceRetry), findsOneWidget);

        // Tap regenerate -> starts a new pairing
        await tester.tap(find.text(l.syncSpaceRetry));
        await tester.pump();
        await tester.pump();
        expect(startCount, 2);
        expect(find.text(l.welcomePairExpired), findsNothing);
      },
    );

    testWidgets(
      'parses ISO string expiresAt and recalculates immediately on AppLifecycleState.resumed',
      (tester) async {
        final sync = _makeSync(tester);
        final model = _FakeSpaceModel(
          sync,
          onStartPairing: ({bool keyOnly = false}) async => {
            'code': 'GHJKMN2345',
            'safety_code': '9999',
            'expiresAt': DateTime.now()
                .add(const Duration(milliseconds: 400))
                .toIso8601String(),
          },
        );

        await tester.pumpWidget(TestApp(home: SyncSpaceJoinPage(space: model)));
        await tester.pumpAndSettle();

        final l = AppLocalizations.of(
          tester.element(find.byType(SyncSpaceJoinPage)),
        );
        expect(
          find.byKey(const ValueKey('sync-space-expires')),
          findsOneWidget,
        );

        // Wait for expiration without advancing the 1s timer, then trigger resume
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 500)),
        );
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        );
        await tester.pump();

        expect(find.text(l.welcomePairExpired), findsOneWidget);
        expect(find.text(l.syncSpaceRetry), findsOneWidget);
      },
    );

    testWidgets(
      'shows fallback text when expiresAt is missing without fabricating a countdown',
      (tester) async {
        final sync = _makeSync(tester);
        final model = _FakeSpaceModel(
          sync,
          onStartPairing: ({bool keyOnly = false}) async => {
            'code': 'PQRSTV2345',
            'safety_code': '1111',
          },
        );

        await tester.pumpWidget(TestApp(home: SyncSpaceJoinPage(space: model)));
        await tester.pumpAndSettle();

        final l = AppLocalizations.of(
          tester.element(find.byType(SyncSpaceJoinPage)),
        );
        expect(find.text(l.syncSpaceExpiresFallback), findsOneWidget);
      },
    );
  });

  group('[01-07.1-子1] WelcomePage recovering mode copy & disconnect guard', () {
    testWidgets(
      'shows recovery title & action, hides onboarding, and cancel on disconnect preserves binding',
      (tester) async {
        final sync = _makeSync(tester);
        var leftSpace = false;
        final model = _FakeSpaceModel(
          sync,
          fakeUsesSpaceSession: true,
          onStartPairing: ({bool keyOnly = false}) async => {},
          onLeaveSpace: () async {
            leftSpace = true;
          },
        );

        await tester.pumpWidget(
          TestApp(
            home: WelcomePage(
              space: model,
              recovering: true,
              onContinue: ({required bool joinedSpace}) {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        final l = AppLocalizations.of(tester.element(find.byType(WelcomePage)));
        expect(find.text(l.welcomeSyncRecoveryTitle), findsOneWidget);
        expect(find.text(l.welcome), findsNothing);
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('welcome-retry-sync')),
            matching: find.text(l.welcomeSyncRecoveryAction),
          ),
          findsOneWidget,
        );
        expect(find.byKey(const ValueKey('welcome-email')), findsNothing);
        expect(find.byKey(const ValueKey('welcome-join')), findsNothing);
        expect(find.byKey(const ValueKey('welcome-skip')), findsNothing);

        // Open disconnect confirmation and cancel -> binding preserved
        await tester.tap(
          find.byKey(const ValueKey('welcome-disconnect-space')),
        );
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.text(l.syncSpaceLeaveWarning), findsOneWidget);
        await tester.tap(find.text(l.cancel));
        await tester.pumpAndSettle();
        expect(leftSpace, isFalse);
      },
    );
  });

  group('[03-15.1-子1] SpacePasswordPage choice/new hints, skip & warning', () {
    testWidgets('shows updated hints, anonymous warning, and skip button', (
      tester,
    ) async {
      await tester.pumpWidget(
        TestApp(home: const SpacePasswordPage(allowSkip: true)),
      );
      await tester.pumpAndSettle();

      final l = AppLocalizations.of(
        tester.element(find.byType(SpacePasswordPage)),
      );
      expect(find.text(l.flowSyncHint), findsOneWidget);
      expect(find.text(l.flowAnonymousWarning), findsOneWidget);
      expect(find.byKey(const ValueKey('space-password-skip')), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('space-password-submit')));
      await tester.pumpAndSettle();
      expect(find.text(l.flowNewHint), findsOneWidget);
    });
  });

  group('[03-17.1-子1 & 03-18.1-子1] SpacePasswordPage recovery validation & boundaries', () {
    testWidgets(
      'empty spaceId shows inline error without duplicating, focuses input, clears on edit, and recovery details show boundaries collapsed by default',
      (tester) async {
        final sync = _makeSync(tester);
        final model = spaceTestModel(sync);

        await tester.pumpWidget(
          TestApp(home: SpacePasswordPage(space: model, recover: true)),
        );
        await tester.pumpAndSettle();

        final l = AppLocalizations.of(
          tester.element(find.byType(SpacePasswordPage)),
        );

        // Recovery boundary details are collapsed by default
        expect(find.text(l.syncCoverageSummaryAutoTitle), findsNothing);
        expect(find.text(l.syncCoverageSummaryReloginTitle), findsNothing);
        expect(find.text(l.syncCoverageSummaryLocalTitle), findsNothing);

        // Submit with empty spaceId -> inline error, focused, not duplicated
        await tester.tap(find.byKey(const ValueKey('space-password-submit')));
        await tester.pumpAndSettle();
        expect(find.text(l.spacePasswordSpaceIdRequired), findsOneWidget);

        final spaceIdField = find.byKey(
          const ValueKey('space-password-space-id'),
        );
        final tf = tester.widget<TextField>(spaceIdField);
        expect(tf.decoration?.errorText, l.spacePasswordSpaceIdRequired);
        expect(tf.focusNode?.hasFocus, isTrue);

        // Expand space-recover-details -> shows hint, 3 boundary items, and legacy recovery
        await tester.tap(find.text(l.flowDetails));
        await tester.pumpAndSettle();
        expect(find.text(l.spacePasswordRecoverHint), findsOneWidget);
        expect(find.text(l.syncCoverageSummaryAutoTitle), findsOneWidget);
        expect(find.text(l.syncCoverageSummaryAutoBody), findsOneWidget);
        expect(find.text(l.syncCoverageSummaryReloginTitle), findsOneWidget);
        expect(find.text(l.syncCoverageSummaryReloginBody), findsOneWidget);
        expect(find.text(l.syncCoverageSummaryLocalTitle), findsOneWidget);
        expect(find.text(l.syncCoverageSummaryLocalBody), findsOneWidget);
        expect(find.text(l.spacePasswordLegacyRecovery), findsOneWidget);

        // Entering non-empty spaceId clears inline error and allows proceeding
        await tester.enterText(spaceIdField, 'space_demo123');
        await tester.pump();
        expect(find.text(l.spacePasswordSpaceIdRequired), findsNothing);

        await tester.tap(find.byKey(const ValueKey('space-password-submit')));
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey('space-password-input')),
          findsOneWidget,
        );
      },
    );
  });
}
