import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/data/remote_access/billing_client.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/data/remote_access/remote_access_service.dart';
import 'package:openplayx/l10n/l10n.dart';
import 'package:openplayx/l10n/generated/app_localizations_en.dart';
import 'package:openplayx/presentation/shared/foundations/theme/app_theme.dart';
import 'package:openplayx/presentation/settings/billing_shared.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';

class _TestBillingAccount extends RelaySubscription {
  _TestBillingAccount(super.db, {required this.isSignedIn, this.onRequest});
  final bool isSignedIn;
  final Future<Map<String, dynamic>> Function(String path)? onRequest;
  int requests = 0;

  @override
  bool get signedIn => isSignedIn;

  @override
  String? get syncSpaceId => isSignedIn ? 'space_1' : null;

  @override
  void load() {}

  @override
  Future<Map<String, dynamic>> requestBilling(
    String path, {
    String method = 'GET',
    Map<String, dynamic>? body,
    String? expectedSpace,
  }) async {
    requests++;
    if (onRequest != null) return onRequest!(path);
    throw StateError('unavailable');
  }
}

class _TestRemote extends RemoteAccessService {
  _TestRemote(super.db, this.sub);
  final _TestBillingAccount sub;
  @override
  Future<void> load() async {}
  @override
  RelaySubscription get account => sub;
  @override
  RelaySubscription get billingAccount => sub;
}

class _TestSources extends SourceManager {
  _TestSources({this.remote, this.failRemote = false});
  final RemoteAccessService? remote;
  final bool failRemote;

  @override
  Future<RemoteAccessService> get remoteSettings async {
    if (failRemote) throw StateError('remote failed');
    return remote!;
  }
}

void main() {
  test('billingPlanName, billingAmount, and billingError cover all codes', () {
    final l = AppLocalizationsEn();
    expect(billingPlanName(l, 'family6'), l.billingPlanFamily6);
    expect(billingPlanName(l, 'family12'), l.billingPlanFamily12);
    expect(billingPlanName(l, 'relay30'), l.billingPlanRelay30);
    expect(billingPlanName(l, 'relay100'), l.billingPlanRelay100);
    expect(billingPlanName(l, 'relay500'), l.billingPlanRelay500);
    expect(billingPlanName(l, 'unknown'), l.billingPlanFree);
    expect(billingAmount(1500000000), '1.5');
    expect(billingAmount(null), '0');

    expect(billingError(l, 'billing_space_mismatch'), l.billingLoginRequired);
    expect(billingError(l, 'login_required'), l.billingLoginRequired);
    expect(billingError(l, 'unauthorized'), l.billingLoginRequired);
    expect(billingError(l, 'payments_not_enabled'), l.billingNotConfigured);
    expect(billingError(l, 'product_not_configured'), l.billingNotConfigured);
    expect(
      billingError(l, 'restore_before_change'),
      l.billingRestoreBeforeChange,
    );
    expect(
      billingError(l, 'purchase_in_progress'),
      l.billingPurchaseInProgress,
    );
    expect(billingError(l, 'store_unavailable'), l.billingStoreUnavailable);
    expect(
      billingError(l, 'store_products_unavailable'),
      l.billingStoreUnavailable,
    );
    expect(
      billingError(l, 'manage_subscription_in_original_channel'),
      l.billingOriginalChannel,
    );
    expect(billingError(l, 'subscription_conflict'), l.billingOriginalChannel);
    expect(billingError(l, 'purchase_failed'), l.billingPurchaseFailed);
    expect(
      billingError(l, 'purchase_verification_failed'),
      l.billingPurchaseFailed,
    );
    expect(billingError(l, 'other'), l.billingUnavailable);
  });

  testWidgets(
    'BillingStatus keeps restore problems visible without a success banner',
    (tester) async {
      final db = sqlite3.openInMemory();
      final account = _TestBillingAccount(db, isSignedIn: true);
      final client = BillingClient(account, expectedSpaceId: 'space_1');
      addTearDown(() {
        client.dispose();
        db.close();
      });
      Future<void> showStatus() async {
        await tester.pumpWidget(
          ShadApp(
            theme: AppTheme.light,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: BillingStatus(client: client),
          ),
        );
        await tester.pumpAndSettle();
      }

      final l = AppLocalizationsEn();
      client.restoreNotice = 'restored';
      await showStatus();
      expect(find.text(l.billingRestoreDone), findsNothing);

      client.restoreNotice = 'nothing_to_restore';
      await showStatus();
      expect(find.text(l.billingRestoreNothing), findsOneWidget);

      client.errorCode = 'store_unavailable';
      await showStatus();
      expect(find.text(l.billingStoreUnavailable), findsOneWidget);
      expect(find.text(l.billingRestoreNothing), findsNothing);
    },
  );

  testWidgets('BillingFrame shows login required when signed out or remote fails', (
    tester,
  ) async {
    final db = sqlite3.openInMemory();
    final subDb = sqlite3.openInMemory();
    final account = _TestBillingAccount(subDb, isSignedIn: false);
    final remote = _TestRemote(db, account);
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      remote.dispose();
      subDb.close();
      db.close();
    });

    await tester.pumpWidget(
      TestApp(
        home: BillingFrame(
          sources: _TestSources(remote: remote),
          title: 'Billing',
          usage: true,
          builder: (_, _) => const SizedBox.shrink(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.lock_outline_rounded), findsOneWidget);

    await tester.pumpWidget(
      TestApp(
        home: BillingFrame(
          sources: _TestSources(failRemote: true),
          title: 'Billing',
          builder: (_, _) => const SizedBox.shrink(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.lock_outline_rounded), findsOneWidget);
  });

  testWidgets('BillingFrame shows error retry, busy indicator, error banner, and reloads on resume', (
    tester,
  ) async {
    final db = sqlite3.openInMemory();
    final subDb = sqlite3.openInMemory();
    var call = 0;
    final pendingRefresh = Completer<Map<String, dynamic>>();
    final account = _TestBillingAccount(
      subDb,
      isSignedIn: true,
      onRequest: (path) async {
        call++;
        if (call == 1) {
          throw StateError('network_down');
        }
        if (call == 2) {
          return {
            'spaceId': 'space_1',
            'purchasesEnabled': false,
            'entitlement': {
              'source': 'free',
              'plan': {'id': 'free', 'allowanceBytes': 1000000000},
              'end': '2027-01-01T00:00:00Z',
            },
            'period': {
              'grantedBytes': 1000000000,
              'usedBytes': 100000000,
              'availableBytes': 900000000,
            },
            'plans': const <Object>[],
            'products': const <Object>[],
          };
        }
        return pendingRefresh.future;
      },
    );
    final remote = _TestRemote(db, account);
    addTearDown(() async {
      if (!pendingRefresh.isCompleted) {
        pendingRefresh.completeError(StateError('cancelled'));
      }
      await tester.pumpWidget(const SizedBox.shrink());
      remote.dispose();
      subDb.close();
      db.close();
    });

    await tester.pumpWidget(
      TestApp(
        home: BillingFrame(
          sources: _TestSources(remote: remote),
          title: 'Usage',
          usage: true,
          builder: (context, client) => BillingPanel(
            accent: true,
            child: Text(billingDate(context, '2027-01-01T00:00:00Z')),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.cloud_off_rounded), findsOneWidget);

    // Retry succeeds and renders builder content.
    await tester.tap(
      find.descendant(
        of: find.byType(BillingMessage),
        matching: find.byType(ShadButton),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(BillingPanel), findsOneWidget);

    // Resuming lifecycle triggers reload -> shows LinearProgressIndicator while busy.
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(find.byType(LinearProgressIndicator), findsOneWidget);

    // Failing refresh keeps existing summary and displays error banner.
    pendingRefresh.completeError(StateError('refresh_failed'));
    await tester.pumpAndSettle();
    expect(find.byType(BillingPanel), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (w) => w is Semantics && w.properties.liveRegion == true,
      ),
      findsOneWidget,
    );
  });
}
