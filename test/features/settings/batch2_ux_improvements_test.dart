import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:sqlite3/sqlite3.dart';

import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sync/sync_service.dart';
import 'package:openplayx/presentation/library/home_page.dart';
import 'package:openplayx/presentation/settings/account_sync_page.dart';
import 'package:openplayx/presentation/settings/pairing_setup_content.dart';
import 'package:openplayx/presentation/settings/platform_login_page.dart';
import 'package:openplayx/presentation/settings/platform_register_page.dart';
import 'package:openplayx/presentation/settings/sync_coverage_page.dart';
import 'package:openplayx/presentation/settings/sync_space_page.dart';

import '../../app_test_host.dart';
import '../../data/sync/account_sync_test.dart' show setup;
import '../../space_test_model.dart';
import 'sync_space_page_test.dart' show settle;

class _FakeLibrary implements LibraryService {
  _FakeLibrary(AccountSyncService sync) : space = spaceTestModel(sync);
  @override
  final SpaceModel space;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _EmptySources extends SourceManager {
  @override
  Future<void> load() async {}
  @override
  List<SourceConfig> get configs => const [];
}

void main() {
  testWidgets(
    '[01-02.2] email login supports password reveal, forgot password, and keyboard submit',
    (tester) async {
      String? submittedEmail;
      String? submittedPassword;
      await tester.pumpWidget(
        TestApp(
          home: PlatformLoginPage(
            login: (email, password) async {
              submittedEmail = email;
              submittedPassword = password;
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      final passwordField = find.descendant(
        of: find.byKey(const ValueKey('relay-account-password')),
        matching: find.byType(EditableText),
      );
      expect(tester.widget<EditableText>(passwordField).obscureText, isTrue);

      // Reveal password using SecretInput eye button.
      await tester.tap(find.byKey(const ValueKey('secret-input-reveal')));
      await tester.pump();
      expect(tester.widget<EditableText>(passwordField).obscureText, isFalse);

      // Forgot password entry opens recovery help dialog.
      await tester.tap(
        find.byKey(const ValueKey('relay-login-forgot-password')),
      );
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('relay-forgot-password-dialog')),
        findsOneWidget,
      );
      await tester.tap(find.text('关闭'));
      await tester.pumpAndSettle();

      // Keyboard submit on password field triggers login.
      await tester.enterText(
        find.descendant(
          of: find.byKey(const ValueKey('relay-account-email')),
          matching: find.byType(EditableText),
        ),
        'user@example.com',
      );
      await tester.enterText(passwordField, 'secret-pass-123');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();

      expect(submittedEmail, 'user@example.com');
      expect(submittedPassword, 'secret-pass-123');
    },
  );

  testWidgets(
    '[补-01-02] registration switches back to login with prefilled email when email already exists',
    (tester) async {
      final loginKey = GlobalKey<PlatformLoginPageState>();
      var loginPopped = false;

      await tester.pumpWidget(
        TestApp(
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                final ok = await Navigator.of(context).push<bool>(
                  MaterialPageRoute(
                    builder: (routeContext) => PlatformLoginPage(
                      key: loginKey,
                      login: (_, _) async {},
                      registrationSignsIn: true,
                      register: () async {
                        String? switched;
                        await Navigator.of(routeContext).push<String>(
                          MaterialPageRoute(
                            builder: (regContext) => PlatformRegisterPage(
                              request: (_) async {
                                throw const RelayApiException(
                                  'email_exists',
                                  409,
                                );
                              },
                              complete: (_, _, _) async {},
                              onSwitchToLogin: (email) {
                                switched = email;
                                Navigator.of(regContext).pop();
                              },
                            ),
                          ),
                        );
                        if (switched != null) {
                          loginKey.currentState?.prefillEmail(switched!);
                        }
                        return null;
                      },
                    ),
                  ),
                );
                loginPopped = ok == true;
              },
              child: const Text('open'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('space-email-register')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.descendant(
          of: find.byKey(const ValueKey('relay-registration-email')),
          matching: find.byType(EditableText),
        ),
        'existing@example.com',
      );
      await tester.tap(find.byKey(const ValueKey('relay-registration-submit')));
      await tester.pumpAndSettle();

      expect(find.textContaining('该邮箱已注册'), findsOneWidget);
      final switchBtn = find.byKey(
        const ValueKey('relay-registration-switch-login'),
      );
      expect(switchBtn, findsOneWidget);

      await tester.tap(switchBtn);
      await tester.pumpAndSettle();

      // Returned to PlatformLoginPage without auto-popping, email prefilled.
      expect(loginPopped, isFalse);
      expect(find.byKey(const ValueKey('relay-login-submit')), findsOneWidget);
      final emailText = tester
          .widget<EditableText>(
            find.descendant(
              of: find.byKey(const ValueKey('relay-account-email')),
              matching: find.byType(EditableText),
            ),
          )
          .controller
          .text;
      expect(emailText, 'existing@example.com');
    },
  );

  testWidgets(
    '[01-06.1] sync failure shows readable message and prefers continue local when available',
    (tester) async {
      var retried = 0;
      var continuedLocal = 0;
      var wentWelcome = 0;

      await tester.pumpWidget(
        TestApp(
          home: Scaffold(
            body: SharedLibrarySyncFailure(
              error: 'sync_unavailable',
              onRetry: () => retried++,
              onContinueLocal: () => continuedLocal++,
              onBackToWelcome: () => wentWelcome++,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.textContaining('sync_unavailable'), findsNothing);
      expect(find.textContaining('暂时无法连接同步服务'), findsOneWidget);
      expect(find.byKey(const ValueKey('sync-continue-local')), findsOneWidget);
      expect(find.byKey(const ValueKey('sync-back-to-welcome')), findsNothing);

      await tester.tap(find.text('重试'));
      await tester.tap(find.byKey(const ValueKey('sync-continue-local')));
      expect(retried, 1);
      expect(continuedLocal, 1);
      expect(wentWelcome, 0);
    },
  );

  testWidgets(
    '[03-01.2] not-joined space page shows explicit title and distinguishes media, watch history, and account',
    (tester) async {
      final library = LibraryService(sqlite3.openInMemory());
      final config = SourceConfigurationService(sqlite3.openInMemory());
      final sources = SourceManager(configuration: config);
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        library.close();
        await sources.dispose();
        config.close();
      });

      await tester.pumpWidget(
        TestApp(
          home: AccountSyncPage(library: library, sources: sources),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('共享与同步（未加入空间）'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('space-not-joined-banner')),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey('space-not-joined-explainer')),
        findsOneWidget,
      );
      expect(find.text('共享媒体库'), findsOneWidget);
      expect(find.text('观看记录按观看组同步'), findsOneWidget);
      expect(find.text('加入空间不等于登录账号'), findsOneWidget);
    },
  );

  testWidgets(
    '[03-07.1] pairing setup explains real reason when scan is disabled or unsupported',
    (tester) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);

      // Non-admin disabled state shows real reason.
      await tester.pumpWidget(
        TestApp(
          home: Scaffold(
            body: PairingSetupContent(
              icon: Icons.devices_outlined,
              heading: '添加设备',
              preparation: '准备',
              reviewHint: '核对',
              scanLabel: '扫描二维码',
              controller: controller,
              validate: SpaceModel.pairingCode,
              onChanged: (_) {},
              onReview: () {},
              onScan: () {},
              enabled: false,
              scanDisabledReason: '仅空间管理员可以添加设备。',
              inputKey: const ValueKey('code'),
              reviewKey: const ValueKey('review'),
              scanKey: const ValueKey('scan'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('pairing-scan-disabled-reason')),
        findsOneWidget,
      );
      expect(find.text('仅空间管理员可以添加设备。'), findsOneWidget);

      // Unsupported platform (onScan == null) shows real reason and opens manual input.
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(
        TestApp(
          home: Scaffold(
            body: PairingSetupContent(
              icon: Icons.devices_outlined,
              heading: '添加设备',
              preparation: '准备',
              reviewHint: '核对',
              scanLabel: '扫描二维码',
              controller: controller,
              validate: SpaceModel.pairingCode,
              onChanged: (_) {},
              onReview: () {},
              onScan: null,
              scanDisabledReason: '电视设备不支持摄像头扫码，请在下方手动输入配对码。',
              inputKey: const ValueKey('code'),
              reviewKey: const ValueKey('review'),
              scanKey: const ValueKey('scan'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('scan')), findsNothing);
      expect(find.text('电视设备不支持摄像头扫码，请在下方手动输入配对码。'), findsOneWidget);
      expect(find.byKey(const ValueKey('code')), findsOneWidget);

      // SyncSpaceApprovePage shows admin-required reason for non-admin member.
      final h = setup((_) async => http.Response('{"items":[]}', 200));
      h.sync.store.put('a', 'meta', 'device', {
        'device_id': 'tv',
        'role': 'member',
      });
      await tester.pumpWidget(
        TestApp(home: SyncSpaceApprovePage(space: spaceTestModel(h.sync))),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('仅空间管理员可以添加设备'), findsOneWidget);
    },
  );

  testWidgets(
    '[03-13.1] sync coverage shows 3-category summary first and full table inside expandable details',
    (tester) async {
      await tester.pumpWidget(TestApp(home: const SyncCoveragePage()));
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('sync-coverage-summary')), findsOneWidget);
      expect(find.text('会自动同步'), findsOneWidget);
      expect(find.text('需在各设备重新登录'), findsOneWidget);
      expect(find.text('仅保留在本机'), findsOneWidget);
      expect(find.byKey(const ValueKey('sync-coverage-table')), findsNothing);

      await tester.ensureVisible(
        find.byKey(const ValueKey('sync-coverage-details')),
      );
      await tester.tap(find.byKey(const ValueKey('sync-coverage-details')));
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('sync-coverage-table')), findsOneWidget);
    },
  );

  testWidgets(
    '[补-03-01] account overview shows pending sync confirmation when devices are not yet synced',
    (tester) async {
      tester.view.physicalSize = const Size(1100, 1800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final h = setup((_) async => http.Response('{"items":[]}', 200));
      h.sync.store.put('a', 'meta', 'device', {
        'device_id': 'phone',
        'role': 'admin',
      });
      final sources = _EmptySources();
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        await sources.dispose();
      });

      await tester.pumpWidget(
        TestApp(
          home: AccountSyncPage(
            library: _FakeLibrary(h.sync),
            sources: sources,
            section: SpaceSettingsSection.account,
          ),
        ),
      );
      await settle(tester);

      await tester.tap(find.text('高级'));
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('sync-space-overview')), findsOneWidget);
      expect(find.text('待同步确认'), findsOneWidget);
      expect(find.text('管理员 0 · 成员 0'), findsNothing);
    },
  );

  testWidgets(
    '[04-01.2 & 补-04-01] remote access explains purpose in plain language, marks step progress, and refreshes on app resume',
    (tester) async {
      tester.view.physicalSize = const Size(1100, 1800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      var published = false;
      var servicesRequests = 0;
      final h = setup((req) async {
        if (req.url.path.endsWith('/connectors')) {
          return http.Response(
            jsonEncode({
              'items': [
                {
                  'connectorId': 'conn_1',
                  'name': 'Home NAS',
                  'status': 'enabled',
                },
              ],
            }),
            200,
          );
        }
        if (req.url.path.endsWith('/services')) {
          servicesRequests++;
          return http.Response(
            jsonEncode({
              'items': published
                  ? [
                      {
                        'serviceId': 'svc_1',
                        'connectorId': 'conn_1',
                        'name': 'Movies',
                        'type': 'smb',
                        'status': 'enabled',
                      },
                    ]
                  : <Object?>[],
            }),
            200,
          );
        }
        return http.Response('{"items":[]}', 200);
      });
      h.sync.store.put('a', 'meta', 'device', {
        'device_id': 'phone',
        'role': 'admin',
      });
      final sources = _EmptySources();
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        await sources.dispose();
      });

      await tester.pumpWidget(
        TestApp(
          home: AccountSyncPage(
            library: _FakeLibrary(h.sync),
            sources: sources,
            section: SpaceSettingsSection.connections,
          ),
        ),
      );
      await settle(tester);

      // Plain-language explanation without technical jargon.
      expect(
        find.byKey(const ValueKey('space-remote-plain-intro')),
        findsOneWidget,
      );
      expect(find.textContaining('在外面也能访问家中的影片和媒体库'), findsOneWidget);

      // All 3 steps stay visible with accurate completion states:
      // install=done, bind=done, publish=pending.
      expect(
        find.byKey(const ValueKey('space-remote-setup-steps')),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('space-download-connector')),
          matching: find.text('已完成'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('space-bind-connector')),
          matching: find.text('已完成'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('space-remote-publish-step')),
          matching: find.text('待完成'),
        ),
        findsOneWidget,
      );

      final beforeResume = servicesRequests;
      published = true;

      // Returning from external Connector manager triggers automatic refresh.
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await settle(tester);

      expect(servicesRequests, greaterThan(beforeResume));
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('space-remote-publish-step')),
          matching: find.text('已完成'),
        ),
        findsOneWidget,
      );
    },
  );
}
