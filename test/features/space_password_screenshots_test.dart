// Opt-in visual walkthrough. Production widgets, offline demonstration state.
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/app/snapshot_tour.dart';
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/library/library_database.dart';
import 'package:openplayx/data/sync/sync_service.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/settings/account_sync_page.dart';
import 'package:openplayx/presentation/settings/space_password_page.dart';
import 'package:openplayx/presentation/settings/sync_space_page.dart';
import 'package:openplayx/presentation/settings/platform_register_page.dart';
import 'package:openplayx/presentation/settings/platform_login_page.dart';
import 'package:openplayx/presentation/assistant/plugins/external_service_detail_view.dart';
import 'package:openplayx/assistant/plugins/external/external_service_registry.dart';
import 'package:openplayx/assistant/plugins/external/external_service_setup.dart';
import 'package:openplayx/l10n/l10n.dart';

import '../app_test_host.dart';

const _out = String.fromEnvironment('OPENPLAYX_SPACE_PASSWORD_SCREENSHOTS');
const _spaceId = 'space_11111111-1111-4111-8111-111111111111';

class _DemoSpace extends SpaceModel {
  _DemoSpace(super.service);
  bool joined = true, linked = true, backup = false, unlocked = true;
  bool orphan = false, withHomeServices = false;
  String password = 'DemoSpacePass2026';
  @override
  String? get accountId => joined ? _spaceId : null;
  @override
  String? get spaceId => accountId;
  @override
  bool get enabled => joined;
  @override
  bool get busy => false;
  @override
  String? get error => null;
  @override
  bool get anonymous => !linked;
  @override
  bool get usesSpaceSession => !linked;
  @override
  bool get hasLinkedAccount => linked;
  @override
  bool get spaceAdmin => true;
  @override
  String? get email => linked ? 'demo@example.com' : null;
  @override
  String? get linkedEmail => email;
  @override
  String? get localDeviceId => 'demo-phone';
  @override
  String? get deviceRole => 'admin';
  @override
  String get watchGroupId => 'default';
  @override
  bool get spaceKeyMissing => joined && !unlocked;
  @override
  List<Map<String, dynamic>> get devices => [
    {
      'device_id': 'demo-phone',
      'name': '我的手机',
      'platform': 'ios',
      'role': 'admin',
    },
  ];
  @override
  List<Map<String, dynamic>> get watchGroups => [
    {'watch_group_id': 'default', 'name': '默认观看组'},
  ];
  @override
  Map<String, dynamic> get spaceProfile => {
    'spaceId': accountId,
    'accountId': 'demo-account',
    'accountEmail': email,
    'accountLinked': linked,
    'key_id': unlocked || backup || orphan ? 'demo-key' : null,
    'has_key_backup': backup,
  };
  @override
  List<Map<String, dynamic>> get resources => [];
  @override
  List<Map<String, dynamic>> get spaceConnectors => withHomeServices
      ? [
          {'connectorId': 'home-nas', 'name': '家中的 NAS', 'status': 'enabled'},
        ]
      : [];
  @override
  List<Map<String, dynamic>> get spaceServices => withHomeServices
      ? [
          {
            'connectorId': 'home-nas',
            'serviceId': 'home-smb',
            'name': '家庭影片',
            'type': 'smb',
            'status': 'enabled',
          },
          {
            'connectorId': 'home-nas',
            'serviceId': 'home-qb',
            'name': '下载服务',
            'type': 'mcp',
            'status': 'enabled',
          },
        ]
      : [];
  @override
  Future<void> loadSpaceOverview() async {}
  @override
  Future<void> prepareDevice([String? expectedOwner]) async {}
  @override
  Future<void> enable() async {}
  @override
  Future<String> createSpace() async {
    joined = true;
    linked = false;
    unlocked = false;
    return 'OPX1.11111111-1111-4111-8111-111111111111.${'a' * 43}';
  }

  @override
  Future<void> prepareCreatedSpace(String key) async {}
  @override
  Future<Map<String, dynamic>> spacePasswordStatus() async => {
    'revision': backup ? 1 : 0,
    'key_id': unlocked || backup || orphan ? 'demo-key' : null,
    'backup': backup ? {'v': 1} : null,
    'unlocked': unlocked,
    'reset_allowed': linked,
  };
  @override
  Future<void> login(String email, String password) async {
    joined = true;
    linked = true;
  }

  @override
  Future<void> unlockSpacePassword(String value) async {
    if (value != password) throw StateError('invalid_space_password');
    unlocked = true;
    notifyListeners();
  }

  @override
  Future<void> recoverSpaceWithPassword(String id, String value) async {
    if (id != _spaceId || value != password || !backup || linked) {
      throw StateError('invalid_space_password');
    }
    joined = true;
    unlocked = true;
    notifyListeners();
  }

  @override
  Future<void> setSpacePassword(
    String value, {
    String? previous,
    bool reset = false,
    String? expectedSpace,
  }) async {
    if (previous != null && previous != password)
      throw StateError('invalid_space_password');
    password = value;
    backup = true;
    unlocked = true;
    notifyListeners();
  }
}

class _Library implements LibraryService {
  _Library(this.space);
  @override
  final SpaceModel space;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Sources extends SourceManager {
  @override
  Future<void> load() async {}
}

class _DemoSetup extends ExternalServiceSetup {
  _DemoSetup(ExternalServiceRegistry registry) : super(registry: registry);
  @override
  Future<ExternalService> recheck(ExternalService service) async {
    if ((await registry.token(service.id) ?? '').isEmpty)
      throw ExternalServiceException(appStrings.errExtConnectorKeyMissing);
    final next = service.copyWith(available: true);
    await registry.save(next);
    return next;
  }
}

Future<void> _fonts() async {
  final manifest =
      jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
  for (final entry in manifest) {
    final font = FontLoader(entry['family'] as String);
    for (final asset in entry['fonts'] as List) {
      font.addFont(rootBundle.load(Uri.decodeFull(asset['asset'] as String)));
    }
    await font.load();
  }
  final cjk = File('/System/Library/Fonts/Hiragino Sans GB.ttc')
      .readAsBytesSync();
  // Widget tests disable system font fallback. Load CJK coverage under the
  // platform families used by Material inputs as well as the app text theme.
  for (final family in [
    'PingFang SC',
    'PingFang TC',
    'sans-serif',
    'Roboto',
    '.SF Pro Text',
    '.SF Pro Display',
    '.SF UI Text',
    '.SF UI Display',
    'CupertinoSystemText',
    'CupertinoSystemDisplay',
    'Ahem',
  ]) {
    final font = FontLoader(family)
      ..addFont(Future.value(ByteData.sublistView(cjk)));
    await font.load();
  }
}

void main() {
  testWidgets(
    'password wizard preserves input, skips safely and cancels reset before mutation',
    (tester) async {
      final config = sqlite3.openInMemory(), library = sqlite3.openInMemory();
      ConfigurationDatabase.initialize(config);
      LibraryDatabase.initialize(library);
      final service = AccountSyncService(config, library);
      final model = _DemoSpace(service)..unlocked = false;
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        model.dispose();
        service.dispose();
        config.close();
        library.close();
      });
      bool? result;
      Future<void> mount() async {
        await tester.pumpWidget(const SizedBox());
        await tester.pumpWidget(
          TestApp(
            home: Builder(
              builder: (context) => TextButton(
                onPressed: () async {
                  result = await Navigator.of(context).push<bool>(
                    MaterialPageRoute(
                      builder: (_) => SpacePasswordPage(
                        space: model,
                        initial: {
                          'backup': model.backup ? {'v': 1} : null,
                          'unlocked': false,
                          'reset_allowed': true,
                        },
                        allowSkip: true,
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
      }

      Future<void> tap(String key) async {
        await tester.tap(find.byKey(ValueKey(key)));
        await tester.pumpAndSettle();
      }

      Finder input(String key) => find.descendant(
        of: find.byKey(ValueKey(key)),
        matching: find.byType(EditableText),
      );
      await mount();
      expect(find.byType(EditableText), findsNothing);
      await tap('space-password-skip');
      expect(result, isTrue);
      expect(model.backup, isFalse);
      await mount();
      await tap('space-password-submit');
      expect(find.byType(EditableText), findsOneWidget);
      await tester.enterText(input('space-password-input'), 'short');
      await tap('space-password-submit');
      expect(
        find.byKey(const ValueKey('space-password-confirm')),
        findsNothing,
      );
      await tester.enterText(
        input('space-password-input'),
        'NewSpacePassword2026',
      );
      await tap('space-password-submit');
      await tester
          .state<NavigatorState>(find.byType(Navigator).first)
          .maybePop();
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<EditableText>(input('space-password-input'))
            .controller
            .text,
        'NewSpacePassword2026',
      );
      await tap('space-password-submit');
      await tester.enterText(input('space-password-confirm'), 'different');
      await tap('space-password-submit');
      expect(model.backup, isFalse);
      await tester.enterText(
        input('space-password-confirm'),
        'NewSpacePassword2026',
      );
      await tap('space-password-submit');
      expect(model.backup, isTrue);
      await mount();
      await tester.tap(find.text('忘记空间密码'));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('space-password-skip')), findsNothing);
      await tap('space-password-submit');
      expect(
        find.byKey(const ValueKey('relay-account-password')),
        findsOneWidget,
      );
      await tester
          .state<NavigatorState>(find.byType(Navigator).first)
          .maybePop();
      await tester.pumpAndSettle();
      expect(model.password, 'NewSpacePassword2026');
      expect(find.byKey(const ValueKey('space-password-input')), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'capture the space password user journeys with Flutter layers',
    (tester) async {
      await _fonts();
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      final config = sqlite3.openInMemory(), library = sqlite3.openInMemory();
      ConfigurationDatabase.initialize(config);
      LibraryDatabase.initialize(library);
      final service = AccountSyncService(config, library);
      final model = _DemoSpace(service), sources = _Sources();
      final appearance = AppThemeController(
        initialMode: ThemeMode.dark,
        initialLanguage: 'zh-Hans',
      );
      final root = Directory(_out)..createSync(recursive: true);
      final ack = Directory('${root.path}/ack');
      final original = debugPrint;
      debugPrint = (message, {wrapWidth}) {
        if (message?.startsWith('${SnapshotTour.marker} ') == true) {
          final payload = jsonDecode(
            utf8.decode(base64.decode(message!.split(' ').last)),
          ) as Map;
          File('${ack.path}/ack-${payload['seq']}').writeAsStringSync('ok');
        } else if (message?.startsWith('OPX_SNAPSHOT') == true) {
          original(message, wrapWidth: wrapWidth);
        }
      };
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        debugPrint = original;
        debugDefaultTargetPlatformOverride = null;
        model.dispose();
        service.dispose();
        await sources.dispose();
        config.close();
        library.close();
        appearance.dispose();
        tester.view.reset();
      });
      Widget home([
        SpaceSettingsSection section = SpaceSettingsSection.overview,
      ]) => AccountSyncPage(
        library: _Library(model),
        sources: sources,
        section: section,
      );
      Future<void> settle() async {
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }

      Future<void> mount(Widget widget, {bool push = true}) async {
        await tester.pumpWidget(const SizedBox());
        await tester.pumpWidget(
          OpenPlayXApp(
            key: UniqueKey(),
            appearance: appearance,
            home: push ? home() : widget,
          ),
        );
        await settle();
        if (push) {
          unawaited(
            tester
                .state<NavigatorState>(find.byType(Navigator).first)
                .push(MaterialPageRoute<void>(builder: (_) => widget)),
          );
          await settle();
        }
      }

      Future<void> shot(String name, {bool dismissToast = true}) async {
        if (dismissToast) await tester.pump(const Duration(seconds: 6));
        await tester.pumpAndSettle();
        FocusManager.instance.primaryFocus?.unfocus();
        await tester.pump();
        var done = false;
        final future = SnapshotTour.runPlan(appearance, {
          'startDelayMs': 0,
          'ackTimeoutMs': 200,
          'shotDelayMs': 0,
          'settleTimeoutMs': 0,
          'capture': 'layer',
          'outDir': root.path,
          'pixelRatio': 2,
          'steps': [
            {'shot': name},
          ],
        }, ack).then((_) => done = true);
        for (var i = 0; i < 250 && !done; i++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 20)),
          );
          await tester.pump(const Duration(milliseconds: 50));
        }
        await future;
        expect(File('${root.path}/$name.png').existsSync(), isTrue);
        expect(tester.takeException(), isNull);
      }

      Future<void> enter(String key, String text) async {
        final finder = find.byKey(ValueKey(key));
        await tester.ensureVisible(finder);
        await tester.enterText(finder, text);
        await tester.pump();
      }

      Future<void> tapKey(String key) async {
        final finder = find.byKey(ValueKey(key));
        await tester.ensureVisible(finder);
        await tester.tap(finder);
        await settle();
      }

      Future<void> tapText(String text) async {
        final finder = find.text(text).hitTestable().last;
        await tester.ensureVisible(finder);
        await tester.tap(finder);
        await settle();
      }

      model.joined = false;
      await mount(home(), push: false);
      await shot('01-space-start');
      await tester.ensureVisible(
        find.byKey(const ValueKey('sync-space-email-register')),
      );
      await settle();
      await shot('02-email-entry');
      await mount(
        PlatformRegisterPage(
          email: 'demo@example.com',
          request: (_) async {},
          complete: (_, __, ___) async {},
        ),
      );
      await shot('03-register-email');
      await tapKey('relay-registration-submit');
      expect(
        find.byKey(const ValueKey('relay-registration-password')),
        findsNothing,
      );
      await shot('04-register-code');
      await enter('relay-registration-code', '123456');
      await tapKey('relay-registration-next');
      await shot('05-register-login-password');
      await mount(
        PlatformLoginPage(email: 'demo@example.com', login: model.login),
      );
      await shot('06-email-login');

      model.joined = true;
      model.linked = true;
      model.backup = false;
      model.unlocked = false;
      await mount(
        SpacePasswordPage(
          space: model,
          initial: await model.spacePasswordStatus(),
          allowSkip: true,
        ),
      );
      expect(find.byType(EditableText), findsNothing);
      await shot('07-choose-password-sync');
      await tapKey('space-password-submit');
      expect(find.byType(EditableText), findsOneWidget);
      await shot('08-choose-space-password');
      await enter('space-password-input', 'short');
      await tapKey('space-password-submit');
      await shot('09-password-too-short');
      await enter('space-password-input', 'DemoSpacePass2026');
      await tapKey('space-password-submit');
      expect(find.byKey(const ValueKey('space-password-input')), findsNothing);
      await shot('10-confirm-space-password');
      // Going back preserves the password, without committing a backup.
      await tester
          .state<NavigatorState>(find.byType(Navigator).first)
          .maybePop();
      await settle();
      expect(
        tester
            .widget<EditableText>(
              find.descendant(
                of: find.byKey(const ValueKey('space-password-input')),
                matching: find.byType(EditableText),
              ),
            )
            .controller
            .text,
        'DemoSpacePass2026',
      );
      expect(model.backup, isFalse);
      await tapKey('space-password-submit');
      await enter('space-password-confirm', 'AnotherPass2026');
      await tapKey('space-password-submit');
      await shot('11-password-mismatch');
      await enter('space-password-confirm', 'DemoSpacePass2026');
      await tapKey('space-password-submit');
      expect(model.backup, isTrue);
      await shot('12-password-set-home', dismissToast: false);

      model.backup = false;
      model.unlocked = false;
      await mount(
        SpacePasswordPage(
          space: model,
          initial: await model.spacePasswordStatus(),
          allowSkip: true,
        ),
      );
      await tapKey('space-password-skip');
      expect(model.backup, isFalse);
      await shot('13-skipped-home');
      await mount(home(SpaceSettingsSection.account), push: false);
      expect(find.text('未开启密码同步'), findsOneWidget);
      await shot('14-account-password-status');
      await tapText('空间密码');
      await shot('15-set-password-later');

      model.backup = true;
      model.unlocked = false;
      model.password = 'DemoSpacePass2026';
      await mount(
        SpacePasswordPage(
          space: model,
          initial: await model.spacePasswordStatus(),
          allowSkip: true,
        ),
      );
      await shot('16-new-device-unlock');
      await enter('space-password-input', 'wrong password');
      await tapKey('space-password-submit');
      await shot('17-wrong-space-password');
      await tapText('忘记空间密码');
      await shot('18-reset-impact');
      expect(find.byKey(const ValueKey('space-password-skip')), findsNothing);
      await tapKey('space-password-submit');
      await shot('19-reset-email-verification');
      // Cancelling verification leaves the old password intact.
      await tester
          .state<NavigatorState>(find.byType(Navigator).first)
          .maybePop();
      await settle();
      expect(model.password, 'DemoSpacePass2026');
      await tapKey('space-password-submit');
      await enter('relay-account-password', 'DemoAccountPass2026');
      await tapKey('relay-login-submit');
      await shot('20-reset-new-password');
      await enter('space-password-input', 'NewSpacePassword2026');
      await tapKey('space-password-submit');
      await shot('21-reset-confirm-password');
      await enter('space-password-confirm', 'NewSpacePassword2026');
      await tapKey('space-password-submit');
      expect(model.password, 'NewSpacePassword2026');
      await shot('22-reset-completed', dismissToast: false);

      await mount(
        SpacePasswordPage(
          space: model,
          initial: await model.spacePasswordStatus(),
          change: true,
        ),
      );
      await shot('23-change-current-password');
      await enter('space-password-previous', 'wrong old password');
      await tapKey('space-password-submit');
      await shot('24-change-wrong-current');
      expect(find.byKey(const ValueKey('space-password-input')), findsNothing);
      await enter('space-password-previous', 'NewSpacePassword2026');
      await tapKey('space-password-submit');
      await shot('25-change-new-password');
      await enter('space-password-input', 'ChangedSpacePass2026');
      await tapKey('space-password-submit');
      await shot('26-change-confirm-password');
      await enter('space-password-confirm', 'ChangedSpacePass2026');
      await tapKey('space-password-submit');
      await shot('27-change-completed', dismissToast: false);
      await mount(home(SpaceSettingsSection.account), push: false);
      expect(find.text('已开启密码同步'), findsOneWidget);
      await shot('28-account-sync-enabled');

      model.joined = false;
      model.linked = false;
      model.backup = false;
      model.unlocked = false;
      await mount(
        SyncSpaceSetupPage(space: model, loginWithEmail: () async => false),
      );
      await tapKey('sync-space-create');
      await shot('29-anonymous-optional-sync');
      await tapKey('space-password-submit');
      await shot('37-anonymous-create-password');
      await enter('space-password-input', 'AnonymousSpacePass2026');
      await tapKey('space-password-submit');
      await shot('38-anonymous-confirm-password');
      await enter('space-password-confirm', 'AnonymousSpacePass2026');
      await tapKey('space-password-submit');
      expect(model.joined, isTrue);
      expect(model.backup, isTrue);
      expect(model.linked, isFalse);
      await shot('39-anonymous-created-home', dismissToast: false);

      // A separate journey: reinstall/new device, using only ID and password.
      model.joined = false;
      model.unlocked = false;
      await mount(SpacePasswordPage(space: model, recover: true));
      await shot('30-recover-space-id');
      await enter('space-password-space-id', _spaceId);
      await tapKey('space-password-submit');
      await shot('31-recover-space-password');
      await enter('space-password-input', 'AnonymousSpacePass2026');
      await tapKey('space-password-submit');
      expect(model.joined, isTrue);
      expect(model.unlocked, isTrue);
      expect(model.linked, isFalse);
      await shot('40-anonymous-recovered-home', dismissToast: false);

      // Another creation branch: explicitly skip password sync.
      model.joined = false;
      model.backup = false;
      model.unlocked = false;
      await mount(
        SyncSpaceSetupPage(space: model, loginWithEmail: () async => false),
      );
      await tapKey('sync-space-create');
      await tapKey('space-password-skip');
      expect(model.joined, isTrue);
      expect(model.backup, isFalse);
      await shot('41-anonymous-created-without-password');
      model.joined = true;
      model.backup = true;
      model.unlocked = false;
      await mount(
        SpacePasswordPage(
          space: model,
          initial: await model.spacePasswordStatus(),
          allowSkip: true,
        ),
      );
      await shot('32-unlinked-no-email-reset');
      model.backup = false;
      model.linked = true;
      model.orphan = true;
      await mount(
        SpacePasswordPage(
          space: model,
          initial: await model.spacePasswordStatus(),
          allowSkip: true,
        ),
      );
      await shot('33-legacy-key-unavailable');
      model.backup = true;
      model.orphan = false;
      await mount(
        SpacePasswordPage(
          space: model,
          initial: await model.spacePasswordStatus(),
          allowSkip: true,
        ),
      );
      await tapKey('space-password-skip');
      await shot('34-skipped-unlock-home');

      model.joined = true;
      model.linked = true;
      model.backup = true;
      model.unlocked = true;
      await mount(home(), push: false);
      await shot('42-space-home-clear-actions');
      await tapKey('space-nav-connections');
      expect(
        find.byKey(const ValueKey('space-remote-diagram')),
        findsOneWidget,
      );
      await shot('43-home-services-first-setup');
      model.withHomeServices = true;
      await mount(home(SpaceSettingsSection.connections));
      await tapKey('sync-connector-home-nas');
      await shot('44-home-services-connected');
      model.withHomeServices = false;

      final registry = ExternalServiceRegistry(db: config);
      const external = ExternalService(
        id: 'connector:$_spaceId/connector_demo/service_demo',
        name: 'qBittorrent',
        baseUrl: 'http://demo.opx.invalid',
        endpoint: 'http://demo.opx.invalid/api/mcp',
        serverName: 'qbittorrent',
      );
      await registry.save(external);
      await mount(
        ExternalServiceDetailView(
          setup: _DemoSetup(registry),
          serviceId: external.id,
        ),
      );
      await tapKey('external-recheck');
      await shot('35-service-needs-local-token');
      await tapKey('external-local-token');
      await shot('36-enter-local-token');
      await tester.pumpWidget(const SizedBox());
      await registry.changes.close();
    },
    skip: _out.isEmpty,
    timeout: const Timeout(Duration(minutes: 5)),
  );
}
