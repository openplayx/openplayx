import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart' as play;
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/remote_access/billing_client.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';

class _Store implements BillingStore {
  final updates = StreamController<List<PurchaseDetails>>.broadcast();
  Future<void> close() => updates.close();
  bool available = true, accepted = true, failRestore = false, missing = false;
  int restored = 0, completed = 0;
  PurchaseParam? lastPurchase;
  List<PurchaseDetails>? restoreEmits;
  bool throwProducts = false, throwBuy = false, throwComplete = false;
  @override
  Stream<List<PurchaseDetails>> get purchaseStream => updates.stream;
  @override
  Future<bool> isAvailable() async => available;
  @override
  Future<ProductDetailsResponse> queryProductDetails(Set<String> ids) async {
    if (throwProducts) throw StateError("store query failed");
    return ProductDetailsResponse(
      productDetails: [
        ProductDetails(
          id: 'relay30',
          title: 'Relay',
          description: 'Relay',
          price: '7.99',
          rawPrice: 7.99,
          currencyCode: 'USD',
        ),
      ],
      notFoundIDs: missing ? ['missing'] : [],
    );
  }

  @override
  Future<bool> buyNonConsumable({required PurchaseParam purchaseParam}) async {
    if (throwBuy) throw StateError("purchase launch failed");
    lastPurchase = purchaseParam;
    return accepted;
  }

  @override
  Future<void> completePurchase(PurchaseDetails purchase) async {
    if (throwComplete) throw StateError("acknowledgement failed");
    completed++;
  }

  @override
  Future<void> restorePurchases() async {
    restored++;
    if (failRestore) throw StateError('store offline');
    if (restoreEmits != null) updates.add(restoreEmits!);
  }
}

class _Billing {
  _Billing(String provider) {
    db = sqlite3.openInMemory();
    ConfigurationDatabase.initialize(db);
    ConfigurationDatabase.writeSetting(db, 'relay_account', 'session', {
      'userId': 'payer',
      'syncSpaceId': 'space_a',
      'accessToken': 'access',
      'refreshToken': 'refresh',
      'expiresAt': DateTime.now()
          .add(const Duration(hours: 1))
          .toIso8601String(),
    });
    account = RelaySubscription(db, client: MockClient(_request));
    client = BillingClient(
      account,
      expectedSpaceId: 'space_a',
      providerOverride: provider,
      store: store,
    );
  }
  late final Database db;
  late final RelaySubscription account;
  late final BillingClient client;
  final store = _Store();
  String source = 'free', product = 'relay30';
  String checkout = 'https://checkout.stripe.com/c/pay/fixture',
      portal = 'https://billing.stripe.com/p/session';
  Map<String, dynamic> verification = {'status': 'review_required'};
  bool failLoad = false;
  int summaryReads = 0;
  int? activeAfterRead;
  Future<http.Response> _request(http.Request request) async {
    if (request.url.path.endsWith('/me')) {
      summaryReads++;
      final paid = activeAfterRead != null && summaryReads >= activeAfterRead!;
      if (failLoad)
        return http.Response(
          '{"error":{"code":"billing_temporarily_unavailable"}}',
          503,
        );
      return http.Response(
        jsonEncode({
          'spaceId': 'space_a',
          'purchasesEnabled': true,
          'entitlement': {
            'source': paid ? 'stripe' : source,
            if (paid) 'plan': {'id': 'relay30'},
          },
          'products': [
            {'provider': 'apple', 'productId': 'relay30'},
            {'provider': 'google', 'productId': 'relay30'},
          ],
        }),
        200,
      );
    }
    if (request.url.path.endsWith('/intents'))
      return http.Response(
        jsonEncode({'intentId': 'intent', 'productId': product}),
        200,
      );
    if (request.url.path.endsWith('/verify'))
      return http.Response(jsonEncode(verification), 200);
    if (request.url.path.endsWith('/checkout'))
      return http.Response(jsonEncode({'url': checkout}), 200);
    if (request.url.path.endsWith('/portal'))
      return http.Response(jsonEncode({'url': portal}), 200);
    throw StateError('Unexpected billing path');
  }

  PurchaseDetails purchase(
    PurchaseStatus status, {
    String? id = 'transaction',
  }) => PurchaseDetails(
    purchaseID: id,
    productID: 'relay30',
    verificationData: PurchaseVerificationData(
      localVerificationData: '',
      serverVerificationData: 'proof',
      source: 'store',
    ),
    transactionDate: '123',
    status: status,
  )..pendingCompletePurchase = true;
  Future<void> close() async {
    client.dispose();
    await store.updates.close();
    account.close();
    db.close();
  }
}

Future<void> _until(bool Function() condition) async {
  for (var i = 0; i < 100 && !condition(); i++) {
    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
  expect(condition(), isTrue);
}

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  final launched = <String>[];
  var launchAccepted = true, launchThrows = false;
  setUp(() {
    launched.clear();
    launchAccepted = true;
    launchThrows = false;
    binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/url_launcher'),
      (call) async {
        if (call.method == 'launch') {
          launched.add((call.arguments as Map)['url'] as String);
          if (launchThrows) throw PlatformException(code: 'launch_failed');
          return launchAccepted;
        }
        return true;
      },
    );
  });
  tearDown(
    () => binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/url_launcher'),
      null,
    ),
  );
  test('pending, canceled and rejected store callbacks never finish an unverified purchase', () async {
    final f = _Billing('apple');
    addTearDown(f.close);
    await f.client.load();
    f.store.updates.add([f.purchase(PurchaseStatus.pending)]);
    await _until(() => f.client.busy);
    f.store.updates.add([f.purchase(PurchaseStatus.canceled)]);
    await _until(() => !f.client.busy);
    f.store.updates.add([f.purchase(PurchaseStatus.error)]);
    await _until(() => f.client.errorCode == 'purchase_failed');
    f.store.updates.add([f.purchase(PurchaseStatus.purchased, id: null)]);
    await _until(() => f.client.errorCode == 'invalid_transaction');
    f.store.updates.add([f.purchase(PurchaseStatus.restored)]);
    await _until(() => f.client.errorCode == 'subscription_conflict');
    expect(f.store.completed, 0);
    f.store.updates.addError(StateError('store offline'));
    await _until(() => f.client.errorCode == 'store_unavailable');
  });
  test(
    'restore stays busy until verification and reports its outcome',
    () async {
      final f = _Billing('apple');
      addTearDown(f.close);
      await f.client.load();
      await f.client.restore();
      expect(f.client.busy, isFalse);
      expect(f.client.errorCode, isNull);
      expect(f.client.restoreNotice, 'nothing_to_restore');

      f.verification = {'status': 'verified', 'purchaseStatus': 'active'};
      f.store.restoreEmits = [f.purchase(PurchaseStatus.restored)];
      final busyStates = <bool>[];
      f.client.addListener(() => busyStates.add(f.client.busy));
      await f.client.restore();
      expect(f.store.completed, 1);
      expect(
        busyStates.sublist(0, busyStates.length - 1),
        everyElement(isTrue),
      );
      expect(f.client.busy, isFalse);
      expect(f.client.restoreNotice, 'restored');

      f.verification = {'status': 'review_required'};
      await f.client.restore();
      expect(f.client.errorCode, 'subscription_conflict');
      expect(f.client.restoreNotice, isNull);
    },
  );
  test('unavailable products, rejected purchases and restoration failures remain recoverable', () async {
    final f = _Billing('apple');
    addTearDown(f.close);
    f.store.available = false;
    await f.client.load();
    await f.client.buy('relay30');
    expect(f.client.errorCode, 'store_unavailable');
    f.store.available = true;
    f.store.missing = true;
    await f.client.load();
    expect(f.client.errorCode, 'store_products_unavailable');
    f.store.missing = false;
    await f.client.load();
    f.product = 'missing';
    await f.client.buy('relay30');
    expect(f.client.errorCode, 'store_products_unavailable');
    f.product = 'relay30';
    f.store.accepted = false;
    await f.client.buy('relay30');
    expect(f.client.errorCode, 'purchase_failed');
    expect(f.client.busy, isFalse);
    await f.client.restore();
    expect(f.store.restored, 1);
    expect(f.client.busy, isFalse);
    f.store.failRestore = true;
    await f.client.restore();
    expect(f.client.errorCode, 'store_unavailable');
    expect(f.client.busy, isFalse);
    f.failLoad = true;
    await f.client.load(includeStore: false);
    expect(f.client.errorCode, 'billing_temporarily_unavailable');
  });
  test(
    'Google subscriptions require a restore before changing an existing plan',
    () async {
      final f = _Billing('google');
      addTearDown(f.close);
      f.source = 'google';
      await f.client.load();
      await f.client.buy('relay30');
      expect(f.store.restored, 1);
      expect(f.client.errorCode, 'restore_before_change');
      expect(f.client.busy, isFalse);
    },
  );
  test(
    'web checkout and portal accept only the expected provider hosts',
    () async {
      final f = _Billing('stripe');
      addTearDown(f.close);
      await f.client.load();
      await f.client.buy('relay30');
      expect(f.client.errorCode, isNull);
      expect(launched.single, startsWith('https://checkout.stripe.com/'));
      f.checkout = 'https://foreign.example/pay';
      await f.client.buy('relay30');
      expect(f.client.errorCode, 'invalid_checkout_url');
      expect(launched.length, 1);
      await f.client.manage();
      expect(launched.last, startsWith('https://billing.stripe.com/'));
      f.portal = 'http://billing.stripe.com/p/session';
      await f.client.manage();
      expect(f.client.errorCode, 'invalid_checkout_url');
      expect(launched.length, 2);
      await f.client.restore();
      expect(f.store.restored, 0);
    },
  );
  test(
    'Stripe return waits for the server without starting another checkout',
    () async {
      final f = _Billing('stripe');
      addTearDown(f.close);
      final delay = BillingClient.checkoutCheckDelay;
      BillingClient.checkoutCheckDelay = Duration.zero;
      addTearDown(() => BillingClient.checkoutCheckDelay = delay);
      await f.client.load();
      await f.client.buy('relay30');
      expect(f.client.purchasePending, isTrue);
      expect(f.client.purchaseConfirmed, isFalse);

      await f.client.refresh();
      expect(f.summaryReads, 5);
      expect(f.client.purchaseConfirmed, isFalse);
      expect(f.client.busy, isFalse);

      f.activeAfterRead = f.summaryReads + 2;
      await Future.wait([f.client.refresh(), f.client.refresh()]);
      expect(f.summaryReads, 7);
      expect(f.client.purchaseConfirmed, isTrue);
      expect(f.client.purchasePending, isFalse);
      expect(launched, hasLength(1));
    },
  );

  test('subscriptions are managed in their original store rather than another billing channel', () async {
    for (final provider in ['apple', 'google']) {
      final f = _Billing(provider);
      addTearDown(f.close);
      f.source = provider;
      await f.client.load();
      await f.client.manage();
      expect(f.client.errorCode, isNull);
      expect(
        launched.last,
        provider == 'apple'
            ? 'https://apps.apple.com/account/subscriptions'
            : 'https://play.google.com/store/account/subscriptions',
      );
      f.client.summary!['entitlement'] = {'source': 'stripe'};
      await f.client.manage();
      expect(f.client.errorCode, 'manage_subscription_in_original_channel');
    }
  });
  test('Google base-plan selection excludes discount offers and upgrades only a verified owned subscription', () async {
    final f = _Billing('google');
    addTearDown(f.close);
    f.source = 'google';
    await f.client.load();
    play.SubscriptionOfferDetailsWrapper offer(
      String plan, {
      String? discount,
    }) => play.SubscriptionOfferDetailsWrapper(
      basePlanId: plan,
      offerId: discount,
      offerTags: [],
      offerIdToken: 'token-$plan',
      pricingPhases: const [
        play.PricingPhaseWrapper(
          billingCycleCount: 0,
          billingPeriod: 'P1M',
          formattedPrice: '7.99',
          priceAmountMicros: 7990000,
          priceCurrencyCode: 'USD',
          recurrenceMode: play.RecurrenceMode.infiniteRecurring,
        ),
      ],
    );
    f.client.storeProducts = GooglePlayProductDetails.fromProductDetails(
      play.ProductDetailsWrapper(
        description: 'Relay',
        name: 'Relay',
        productId: 'relay30',
        productType: play.ProductType.subs,
        title: 'Relay',
        subscriptionOfferDetails: [
          offer('monthly', discount: 'trial'),
          offer('yearly'),
          offer('monthly'),
        ],
      ),
    );
    expect(
      (f.client.productFor({
        'productId': 'relay30',
        'basePlanId': 'monthly',
      }) as GooglePlayProductDetails).subscriptionIndex,
      2,
    );
    expect(
      f.client.productFor({'productId': 'relay30', 'basePlanId': 'absent'}),
      isNull,
    );
    f.verification = {'status': 'applied', 'purchaseStatus': 'active'};
    final purchase = GooglePlayPurchaseDetails.fromPurchase(
      const play.PurchaseWrapper(
        orderId: 'order',
        packageName: 'com.openplayx.client',
        purchaseTime: 123,
        purchaseToken: 'owned-token',
        signature: 'signature',
        products: ['relay30'],
        isAutoRenewing: true,
        originalJson: '{}',
        isAcknowledged: false,
        purchaseState: play.PurchaseStateWrapper.purchased,
      ),
    ).single;
    f.store.updates.add([purchase]);
    await _until(() => f.store.completed == 1 && !f.client.busy);
    await f.client.buy('relay30');
    final change = (f.store.lastPurchase as GooglePlayPurchaseParam)
        .changeSubscriptionParam!;
    expect(change.oldPurchaseDetails, same(purchase));
    expect(change.replacementMode, play.ReplacementMode.withTimeProration);
    expect(f.client.errorCode, isNull);
  });
  test('unexpected store failures reset busy state without acknowledging a purchase', () async {
    final f = _Billing('apple');
    addTearDown(f.close);
    f.store.throwProducts = true;
    await f.client.load();
    expect(f.client.errorCode, 'billing_unavailable');
    expect(f.client.busy, isFalse);
    f.store.throwProducts = false;
    await f.client.load();
    f.store.throwBuy = true;
    await f.client.buy('relay30');
    expect(f.client.errorCode, 'purchase_failed');
    expect(f.client.busy, isFalse);
    f.verification = {'status': 'applied'};
    f.store.throwComplete = true;
    f.store.updates.add([f.purchase(PurchaseStatus.purchased)]);
    await _until(() => f.client.errorCode == 'purchase_verification_failed');
    expect(f.store.completed, 0);
    expect(f.client.busy, isFalse);
  });
  test(
    'external checkout and subscription-manager launch failures remain visible',
    () async {
      final f = _Billing('stripe');
      addTearDown(f.close);
      await f.client.load();
      launchAccepted = false;
      await f.client.buy('relay30');
      expect(f.client.errorCode, 'checkout_unavailable');
      expect(f.client.busy, isFalse);
      launchThrows = true;
      await f.client.manage();
      expect(f.client.errorCode, 'billing_unavailable');
    },
  );
}
