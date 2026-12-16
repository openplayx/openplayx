import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:intl/intl.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/data/remote_access/remote_access_service.dart';
import 'package:openplayx/l10n/l10n.dart';
import 'package:openplayx/presentation/settings/account_sync_page.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/settings/billing_page.dart';
import 'package:openplayx/presentation/settings/connector_connection_details.dart';
import 'package:openplayx/presentation/settings/pairing_setup_content.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';
import '../../data/remote_access/relay_subscription_test.dart'
    show profile, joinSpace;

class _FakeSpaceModel extends ChangeNotifier implements SpaceModel {
  _FakeSpaceModel({
    this.spaceConnectors = const [],
    this.spaceServices = const [],
  });

  @override
  final List<Map<String, dynamic>> spaceConnectors;

  @override
  final List<Map<String, dynamic>> spaceServices;

  @override
  String? get accountId => 'space_test';

  @override
  String? get spaceId => 'space_test';

  @override
  bool get spaceAdmin => true;

  @override
  bool get usesSpaceSession => true;

  @override
  String? get deviceRole => 'admin';

  @override
  String? get error => null;

  @override
  ({int done, int total})? get catalogProgress => null;

  @override
  Map<String, dynamic> get spaceProfile => const {};

  @override
  Future<void> prepareDevice([String? owner]) async {}

  @override
  Future<void> loadSpaceOverview() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeLibrary implements LibraryService {
  _FakeLibrary(this.space);

  @override
  final SpaceModel space;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _BillingTestAccount extends RelaySubscription {
  _BillingTestAccount(super.db, this._summary);

  final Map<String, dynamic> _summary;

  @override
  bool get signedIn => true;

  @override
  String get syncSpaceId => 'space_billing_test';

  @override
  void load() {}

  @override
  Future<Map<String, dynamic>> requestBilling(
    String path, {
    String method = 'GET',
    Map<String, dynamic>? body,
    String? expectedSpace,
  }) async => _summary;
}

class _BillingTestRemote extends RemoteAccessService {
  _BillingTestRemote(super.db, this._account);

  final _BillingTestAccount _account;

  @override
  Future<void> load() async {}

  @override
  RelaySubscription get account => _account;

  @override
  RelaySubscription get billingAccount => _account;
}

class _BillingTestSources extends SourceManager {
  _BillingTestSources(this._remote);

  final RemoteAccessService _remote;

  @override
  Future<RemoteAccessService> get remoteSettings async => _remote;
}

Map<String, dynamic> _billingSummary({
  Map<String, dynamic>? period,
  bool omitPeriod = false,
  Object? allowanceBytes = 2000000000,
}) {
  final plan = <String, dynamic>{
    'id': 'free',
    'usdCents': 0,
    'memberLimit': 2,
    'allowanceBytes': allowanceBytes,
    'sessionBytesPerSecond': 1000000,
  };
  return {
    'spaceId': 'space_billing_test',
    'purchasesEnabled': true,
    'memberCount': 1,
    'entitlement': {
      'source': 'free',
      'plan': plan,
      'end': '2027-01-01T00:00:00Z',
    },
    if (!omitPeriod && period != null) 'period': period,
    'plans': [plan],
    'products': const <Map<String, dynamic>>[],
  };
}

void main() {
  group('04-01.1-子1: Space connections unbound empty hint', () {
    testWidgets('shows spaceRemoteEmpty and spaceRemoteEmptyHint when unbound', (
      tester,
    ) async {
      final db = sqlite3.openInMemory();
      final config = SourceConfigurationService(db);
      final remote = RemoteAccessService(db);
      final sources = SourceManager(
        configuration: config,
        remoteAccess: remote,
      );
      final space = _FakeSpaceModel();
      final library = _FakeLibrary(space);
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        space.dispose();
        await sources.dispose();
        config.close();
      });

      await tester.pumpWidget(
        TestApp(
          home: AccountSyncPage(
            library: library,
            sources: sources,
            section: SpaceSettingsSection.connections,
          ),
        ),
      );
      await tester.pumpAndSettle();

      final statusRow = find.byKey(const ValueKey('space-remote-status'));
      expect(statusRow, findsOneWidget);
      final l = AppLocalizations.of(tester.element(statusRow));
      expect(
        find.descendant(of: statusRow, matching: find.text(l.spaceRemoteEmpty)),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: statusRow,
          matching: find.text(l.spaceRemoteEmptyHint),
        ),
        findsOneWidget,
      );
    });

    testWidgets(
      'keeps bound-no-service and published status states unchanged',
      (tester) async {
        final db = sqlite3.openInMemory();
        final config = SourceConfigurationService(db);
        final remote = RemoteAccessService(db);
        final sources = SourceManager(
          configuration: config,
          remoteAccess: remote,
        );
        final boundNoService = _FakeSpaceModel(
          spaceConnectors: const [
            {'connectorId': 'conn-1', 'name': 'Home', 'status': 'enabled'},
          ],
        );
        final published = _FakeSpaceModel(
          spaceConnectors: const [
            {'connectorId': 'conn-1', 'name': 'Home', 'status': 'enabled'},
          ],
          spaceServices: const [
            {
              'serviceId': 'svc-1',
              'connectorId': 'conn-1',
              'name': 'NAS',
              'type': 'jellyfin',
              'status': 'enabled',
            },
          ],
        );
        addTearDown(() async {
          await tester.pumpWidget(const SizedBox());
          boundNoService.dispose();
          published.dispose();
          await sources.dispose();
          config.close();
        });

        await tester.pumpWidget(
          TestApp(
            home: AccountSyncPage(
              library: _FakeLibrary(boundNoService),
              sources: sources,
              section: SpaceSettingsSection.connections,
            ),
          ),
        );
        await tester.pumpAndSettle();
        var statusRow = find.byKey(const ValueKey('space-remote-status'));
        var l = AppLocalizations.of(tester.element(statusRow));
        expect(
          find.descendant(
            of: statusRow,
            matching: find.text(l.spaceRemoteNoPublishedServices),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: statusRow,
            matching: find.text(l.spaceRemoteEmptyHint),
          ),
          findsNothing,
        );

        await tester.pumpWidget(
          TestApp(
            home: AccountSyncPage(
              key: const ValueKey('published-connections'),
              library: _FakeLibrary(published),
              sources: sources,
              section: SpaceSettingsSection.connections,
            ),
          ),
        );
        await tester.pumpAndSettle();
        statusRow = find.byKey(const ValueKey('space-remote-status'));
        l = AppLocalizations.of(tester.element(statusRow));
        expect(
          find.descendant(
            of: statusRow,
            matching: find.text(l.spaceRemoteServicesPublished),
          ),
          findsOneWidget,
        );
      },
    );
  });

  group('04-02.1-子1: Relay status last check timestamp', () {
    test(
      'RemoteAccessService tracks platformCheckedAt without fabricating on load or failure',
      () async {
        final db = sqlite3.openInMemory();
        var shouldFail = false;
        var statusCode = 503;
        var errorCode = 'service_unavailable';
        var currentTime = DateTime.utc(2026, 6, 15, 10, 30);

        final service = RemoteAccessService(
          db,
          now: () => currentTime,
          spaceSubscription: RelaySubscription(
            db,
            namespace: 'sync_space',
            client: MockClient((_) async {
              if (shouldFail) {
                return http.Response(
                  jsonEncode({
                    'error': {'code': errorCode},
                  }),
                  statusCode,
                );
              }
              return http.Response(jsonEncode(profile()), 200);
            }),
          ),
        );
        addTearDown(() {
          service.dispose();
          db.close();
        });

        await service.load();
        expect(service.platformCheckedAt, isNull);

        await joinSpace(service);
        expect(service.platformCheckedAt, currentTime);

        // Reopening and loading cached profile must NOT fabricate platformCheckedAt.
        final reopened = RemoteAccessService(
          db,
          now: () => DateTime.utc(2026, 6, 15, 11, 0),
        );
        addTearDown(reopened.dispose);
        await reopened.load();
        expect(reopened.platformProfile, isNotNull);
        expect(reopened.platformCheckedAt, isNull);

        // Transient error must set platformError and not fabricate a new timestamp.
        shouldFail = true;
        currentTime = DateTime.utc(2026, 6, 15, 12, 0);
        await expectLater(
          service.refreshPlatform(),
          throwsA(isA<RelayApiException>()),
        );
        expect(service.platformError, 'service_unavailable');
        expect(service.platformCheckedAt, DateTime.utc(2026, 6, 15, 10, 30));

        // Revoked / unauthorized clears platformCheckedAt.
        errorCode = 'relay_device_revoked';
        statusCode = 401;
        await expectLater(
          service.refreshPlatform(),
          throwsA(isA<RelayApiException>()),
        );
        expect(service.platformCheckedAt, isNull);
        expect(service.platformProfile, isNull);
      },
    );

    testWidgets(
      'ConnectorConnectionDetails displays all 4 relay-last-check states',
      (tester) async {
        // 1. Unconfigured (!signedIn)
        final db1 = sqlite3.openInMemory();
        final config1 = SourceConfigurationService(db1);
        final remote1 = RemoteAccessService(db1);
        final manager1 = SourceManager(
          configuration: config1,
          remoteAccess: remote1,
        );
        addTearDown(() async {
          await tester.pumpWidget(const SizedBox());
          await manager1.dispose();
          config1.close();
        });

        await tester.pumpWidget(
          TestApp(
            home: Scaffold(
              body: SingleChildScrollView(
                child: ConnectorConnectionDetails(sources: manager1),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        var checkRow = find.byKey(const ValueKey('relay-last-check'));
        expect(checkRow, findsOneWidget);
        var l = AppLocalizations.of(tester.element(checkRow));
        expect(
          find.descendant(
            of: checkRow,
            matching: find.text(l.remoteRelayLastCheck),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: checkRow,
            matching: find.text(l.remoteRelayUnconfigured),
          ),
          findsOneWidget,
        );

        // 2. Signed in, not checked yet (cached profile loaded, no refresh yet)
        final db2 = sqlite3.openInMemory();
        var failRefresh = false;
        final checkedTime = DateTime.utc(2026, 4, 10, 8, 45);
        final sub2 = RelaySubscription(
          db2,
          namespace: 'sync_space',
          client: MockClient((_) async {
            if (failRefresh) {
              return http.Response(
                jsonEncode({
                  'error': {'code': 'network_error'},
                }),
                503,
              );
            }
            return http.Response(jsonEncode(profile()), 200);
          }),
        );
        final remote2 = RemoteAccessService(
          db2,
          spaceSubscription: sub2,
          now: () => checkedTime,
        );
        final config2 = SourceConfigurationService(db2);
        final manager2 = SourceManager(
          configuration: config2,
          remoteAccess: remote2,
        );
        addTearDown(() async {
          await tester.pumpWidget(const SizedBox());
          await manager2.dispose();
          config2.close();
        });

        await tester.runAsync(() async {
          // Adopt a signed-in space session without calling refreshPlatform().
          sub2.adoptSpaceSession({
            'identityType': 'sync-space',
            'userId': 'space_a',
            'spaceId': 'space_a',
            'accessToken': 'opxs_a_test',
            'refreshToken': 'opxs_r_test',
            'expiresIn': 900,
          });
          await remote2.load();
        });

        await tester.pumpWidget(
          TestApp(
            home: Scaffold(
              body: SingleChildScrollView(
                child: ConnectorConnectionDetails(
                  key: const ValueKey('details-signed-in'),
                  sources: manager2,
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        checkRow = find.byKey(const ValueKey('relay-last-check'));
        expect(checkRow, findsOneWidget);
        l = AppLocalizations.of(tester.element(checkRow));
        expect(
          find.descendant(
            of: checkRow,
            matching: find.text(l.remoteRelayNotChecked),
          ),
          findsOneWidget,
        );

        // 3. Checked with real timestamp after refresh
        await tester.tap(find.byKey(const ValueKey('relay-platform-refresh')));
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)),
        );
        await tester.pumpAndSettle();

        final ctx = tester.element(checkRow);
        final locale = Localizations.localeOf(ctx).toLanguageTag();
        final localChecked = checkedTime.toLocal();
        final expectedDate = localChecked.year == DateTime.now().year
            ? DateFormat.MMMd(locale)
            : DateFormat.yMMMd(locale);
        final expectedTime =
            '${expectedDate.format(localChecked)} ${DateFormat.Hm(locale).format(localChecked)}';
        expect(
          find.descendant(
            of: checkRow,
            matching: find.text(l.remoteRelayLastCheckedAt(expectedTime)),
          ),
          findsOneWidget,
        );

        // 4. Check failed
        failRefresh = true;
        await tester.tap(find.byKey(const ValueKey('relay-platform-refresh')));
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)),
        );
        await tester.pumpAndSettle();

        expect(
          find.descendant(
            of: checkRow,
            matching: find.text(l.remoteRelayCheckFailed),
          ),
          findsOneWidget,
        );
      },
    );
  });

  group('04-05.1-子1: Pairing code hint and helperMaxLines', () {
    testWidgets(
      'manual code TextField uses helperMaxLines=4 and shows updated pairingCodeHint under large text',
      (tester) async {
        tester.view.physicalSize = const Size(360, 1000);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        final controller = TextEditingController();
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          TestApp(
            home: Scaffold(
              body: MediaQuery(
                data: const MediaQueryData(
                  size: Size(360, 1000),
                  textScaler: TextScaler.linear(1.8),
                ),
                child: PairingSetupContent(
                  icon: Icons.devices_outlined,
                  heading: 'Add device',
                  preparation: 'Open pairing on other device',
                  reviewHint: 'Review device name',
                  scanLabel: 'Scan QR',
                  controller: controller,
                  validate: SpaceModel.pairingCode,
                  onChanged: (_) {},
                  onReview: () {},
                  inputKey: const ValueKey('pairing-code-input'),
                  scanKey: const ValueKey('pairing-scan'),
                  reviewKey: const ValueKey('pairing-review'),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final fieldFinder = find.byKey(const ValueKey('pairing-code-input'));
        expect(fieldFinder, findsOneWidget);
        final field = tester.widget<TextField>(fieldFinder);
        final l = AppLocalizations.of(tester.element(fieldFinder));
        expect(field.decoration?.helperMaxLines, 4);
        expect(field.decoration?.helperText, l.pairingCodeHint);
        expect(tester.takeException(), isNull);
      },
    );
  });

  group('05-01.1-子1: BillingPage remaining quota & edge cases', () {
    Future<void> pumpBilling(
      WidgetTester tester,
      Map<String, dynamic> summary,
    ) async {
      final db = sqlite3.openInMemory();
      final accountDb = sqlite3.openInMemory();
      final account = _BillingTestAccount(accountDb, summary);
      final remote = _BillingTestRemote(db, account);
      final sources = _BillingTestSources(remote);
      final appearance = AppThemeController(
        initialMode: ThemeMode.light,
        initialLanguage: 'zh-Hans',
      );
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        remote.dispose();
        accountDb.close();
        db.close();
        appearance.dispose();
      });

      await tester.pumpWidget(
        OpenPlayXApp(
          appearance: appearance,
          home: BillingPage(sources: sources),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('shows remaining quota alongside usage meter when hasQuota', (
      tester,
    ) async {
      await pumpBilling(
        tester,
        _billingSummary(
          period: {
            'grantedBytes': 2000000000,
            'usedBytes': 600000000,
            'availableBytes': 1400000000,
          },
        ),
      );
      expect(find.text('0.6 / 2 GB'), findsOneWidget);
      final remaining = find.byKey(const ValueKey('billing-remaining-quota'));
      expect(remaining, findsOneWidget);
      expect(tester.widget<Text>(remaining).data, '剩余 1.4 GB');
    });

    testWidgets('shows usageExhausted when quota is exhausted', (tester) async {
      await pumpBilling(
        tester,
        _billingSummary(
          period: {
            'grantedBytes': 2000000000,
            'usedBytes': 2000000000,
            'availableBytes': 0,
          },
        ),
      );
      expect(find.text('2 / 2 GB'), findsOneWidget);
      final remaining = find.byKey(const ValueKey('billing-remaining-quota'));
      expect(remaining, findsOneWidget);
      final l = AppLocalizations.of(tester.element(remaining));
      expect(tester.widget<Text>(remaining).data, l.usageExhausted);
    });

    testWidgets(
      'shows plan allowance without remaining quota when period is missing',
      (tester) async {
        await pumpBilling(
          tester,
          _billingSummary(omitPeriod: true, allowanceBytes: 2000000000),
        );
        final card = find.byKey(const ValueKey('billing-free-plan'));
        final l = AppLocalizations.of(tester.element(card));
        expect(find.text(l.billingMonthlyTraffic('2')), findsOneWidget);
        expect(
          find.byKey(const ValueKey('billing-remaining-quota')),
          findsNothing,
        );
      },
    );

    testWidgets(
      'does not show fake 0 GB or remaining quota when unlimited or missing allowance',
      (tester) async {
        await pumpBilling(
          tester,
          _billingSummary(omitPeriod: true, allowanceBytes: 0),
        );
        expect(
          find.byKey(const ValueKey('billing-remaining-quota')),
          findsNothing,
        );
        expect(find.textContaining('0 GB'), findsNothing);
        expect(find.textContaining('0 / 0'), findsNothing);
      },
    );
  });
}
