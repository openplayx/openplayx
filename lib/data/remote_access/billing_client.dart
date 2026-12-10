import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart'
    show ReplacementMode;
import 'package:url_launcher/url_launcher.dart';

import 'relay_subscription.dart';
import '../analytics/analytics_service.dart';

abstract interface class BillingStore {
  Stream<List<PurchaseDetails>> get purchaseStream;
  Future<bool> isAvailable();
  Future<ProductDetailsResponse> queryProductDetails(Set<String> ids);
  Future<bool> buyNonConsumable({required PurchaseParam purchaseParam});
  Future<void> completePurchase(PurchaseDetails purchase);
  Future<void> restorePurchases();
}

class NativeBillingStore implements BillingStore {
  @override
  Stream<List<PurchaseDetails>> get purchaseStream =>
      InAppPurchase.instance.purchaseStream;
  @override
  Future<bool> isAvailable() => InAppPurchase.instance.isAvailable();
  @override
  Future<ProductDetailsResponse> queryProductDetails(Set<String> ids) =>
      InAppPurchase.instance.queryProductDetails(ids);
  @override
  Future<bool> buyNonConsumable({required PurchaseParam purchaseParam}) =>
      InAppPurchase.instance.buyNonConsumable(purchaseParam: purchaseParam);
  @override
  Future<void> completePurchase(PurchaseDetails purchase) =>
      InAppPurchase.instance.completePurchase(purchase);
  @override
  Future<void> restorePurchases() => InAppPurchase.instance.restorePurchases();
}

/// Prices and purchase confirmation come from the store; access comes only
/// from our server. A local purchase callback never grants Space privileges.
class BillingClient extends ChangeNotifier {
  BillingClient(
    this.account, {
    required this.expectedSpaceId,
    BillingStore? store,
    this.providerOverride,
  }) : store = store ?? NativeBillingStore();
  final BillingStore store;
  final String? providerOverride;
  final RelaySubscription account;
  final String expectedSpaceId;
  Map<String, dynamic>? summary;
  bool _pricingObserved = false;
  void _track(String event, [String? planId]) {
    unawaited(
      AnalyticsService.instance.capture(event, {
        'provider': provider ?? 'stripe',
        'plan_id': ?planId,
      }),
    );
  }

  List<ProductDetails> storeProducts = [];
  String? errorCode;

  /// Outcome of the last restore: `restored` or `nothing_to_restore`.
  String? restoreNotice;
  bool available = false, busy = false, _disposed = false;

  /// Restored transactions reach [purchaseStream] after the store call
  /// returns; this grace period lets them land before the outcome is judged.
  @visibleForTesting
  static Duration restoreSettle = const Duration(milliseconds: 300);
  bool _restoring = false;
  int _restoredCount = 0;
  StreamSubscription<List<PurchaseDetails>>? _purchases;
  Future<void> _purchaseQueue = Future<void>.value();
  GooglePlayPurchaseDetails? _ownedGooglePurchase;
  String? get provider {
    if (providerOverride != null) {
      return providerOverride == 'stripe' ? null : providerOverride;
    }
    if (Platform.isIOS ||
        Platform.operatingSystem == 'tvos' ||
        Platform.isMacOS &&
            const bool.fromEnvironment('OPENPLAYX_STORE_BILLING')) {
      return 'apple';
    }
    return Platform.isAndroid ? 'google' : null;
  }

  ProductDetails? productFor(Map<Object?, Object?> mapping) =>
      storeProducts.where((p) {
        if (p.id != mapping['productId']) return false;
        if (p is GooglePlayProductDetails && p.subscriptionIndex != null) {
          final offer =
              p.productDetails.subscriptionOfferDetails![p.subscriptionIndex!];
          return offer.offerId == null &&
              (mapping['basePlanId'] == null ||
                  offer.basePlanId == mapping['basePlanId']);
        }
        return true;
      }).firstOrNull;
  void _changed() {
    if (!_disposed) notifyListeners();
  }

  Future<void> load({bool includeStore = true}) async {
    busy = true;
    errorCode = null;
    _changed();
    try {
      summary = await account.requestBilling(
        '/me',
        expectedSpace: expectedSpaceId,
      );
      if (summary!['spaceId'] != expectedSpaceId) {
        summary = null;
        throw const RelayApiException('billing_space_mismatch', 403);
      }
      if (!_pricingObserved) {
        _pricingObserved = true;
        _track('pricing_viewed');
      }
      if (includeStore && provider != null) {
        _purchases ??= store.purchaseStream.listen(
          (items) {
            _purchaseQueue = _purchaseQueue
                .then((_) => _process(items))
                .catchError((Object _) {
                  errorCode = 'purchase_verification_failed';
                  _changed();
                });
          },
          onError: (Object _) {
            errorCode = 'store_unavailable';
            _changed();
          },
        );
        available = await store.isAvailable();
        if (available) {
          final ids = (summary!['products'] as List)
              .whereType<Map<Object?, Object?>>()
              .where((p) => p['provider'] == provider)
              .map((p) => p['productId'] as String)
              .toSet();
          if (ids.isNotEmpty) {
            final response = await store.queryProductDetails(ids);
            storeProducts = response.productDetails;
            if (response.error != null || response.notFoundIDs.isNotEmpty)
              errorCode = 'store_products_unavailable';
          }
        }
      }
    } on RelayApiException catch (e) {
      errorCode = e.code;
    } catch (_) {
      errorCode = 'billing_unavailable';
    } finally {
      busy = false;
      _changed();
    }
  }

  Future<void> _process(List<PurchaseDetails> items) async {
    for (final purchase in items) {
      if (_disposed) return;
      if (purchase.status == PurchaseStatus.error) {
        _track('checkout_failed');
        errorCode = 'purchase_failed';
        busy = _restoring;
        _changed();
        continue;
      }
      if (purchase.status == PurchaseStatus.canceled) {
        _track('checkout_cancelled');
        busy = _restoring;
        _changed();
        continue;
      }
      if (purchase.status == PurchaseStatus.pending) {
        busy = true;
        _changed();
        continue;
      }
      if (purchase.status != PurchaseStatus.purchased &&
          purchase.status != PurchaseStatus.restored)
        continue;
      try {
        final reference = provider == 'apple'
            ? purchase.purchaseID
            : purchase.verificationData.serverVerificationData;
        if (reference == null || reference.isEmpty)
          throw const RelayApiException('invalid_transaction', 400);
        final result = await account.requestBilling(
          '/verify',
          method: 'POST',
          body: {'provider': provider, 'reference': reference},
          expectedSpace: expectedSpaceId,
        );
        if (result['status'] == 'review_required')
          throw const RelayApiException('subscription_conflict', 409);
        if (result['purchaseStatus'] == 'active' &&
            purchase is GooglePlayPurchaseDetails) {
          _ownedGooglePurchase = purchase;
        }
        // Finish/acknowledge only after authoritative server verification.
        if (purchase.pendingCompletePurchase)
          await store.completePurchase(purchase);
        summary = await account.requestBilling(
          '/me',
          expectedSpace: expectedSpaceId,
        );
        errorCode = null;
        if (_restoring) _restoredCount++;
      } on RelayApiException catch (e) {
        errorCode = e.code;
      } catch (_) {
        errorCode = 'purchase_verification_failed';
      } finally {
        busy = _restoring;
        _changed();
      }
    }
  }

  Future<void> buy(String planId) async {
    if (busy || summary?['purchasesEnabled'] != true) return;
    busy = true;
    errorCode = null;
    restoreNotice = null;
    _changed();
    _track('plan_selected', planId);
    try {
      final analytics = await AnalyticsService.instance.billingContext();
      final requestId =
          '${DateTime.now().microsecondsSinceEpoch}_${Random.secure().nextInt(1 << 32)}';
      if (provider == null) {
        final result = await account.requestBilling(
          '/checkout',
          method: 'POST',
          body: {
            'planId': planId,
            'requestId': requestId,
            'analytics': ?analytics,
          },
          expectedSpace: expectedSpaceId,
        );
        final uri = Uri.parse(result['url'] as String);
        if (uri.scheme != 'https' || uri.host != 'checkout.stripe.com')
          throw const RelayApiException('invalid_checkout_url', 502);
        if (!await launchUrl(uri, mode: LaunchMode.externalApplication))
          throw const RelayApiException('checkout_unavailable', 503);
        busy = false;
      } else {
        if (!available) throw const RelayApiException('store_unavailable', 503);
        final intent = await account.requestBilling(
          '/intents',
          method: 'POST',
          body: {
            'provider': provider,
            'planId': planId,
            'requestId': requestId,
            'analytics': ?analytics,
          },
          expectedSpace: expectedSpaceId,
        );
        final product = productFor(intent);
        if (product == null)
          throw const RelayApiException('store_products_unavailable', 503);
        final source = (summary?['entitlement'] as Map?)?['source'];
        if (provider == 'google' &&
            source == 'google' &&
            _ownedGooglePurchase == null) {
          await store.restorePurchases();
          throw const RelayApiException('restore_before_change', 409);
        }
        final PurchaseParam parameter =
            provider == 'google' && _ownedGooglePurchase != null
            ? GooglePlayPurchaseParam(
                productDetails: product,
                applicationUserName: intent['intentId'] as String,
                changeSubscriptionParam: ChangeSubscriptionParam(
                  oldPurchaseDetails: _ownedGooglePurchase!,
                  replacementMode: ReplacementMode.withTimeProration,
                ),
              )
            : PurchaseParam(
                productDetails: product,
                applicationUserName: intent['intentId'] as String,
              );
        if (!await store.buyNonConsumable(purchaseParam: parameter))
          throw const RelayApiException('purchase_failed', 503);
      }
    } on RelayApiException catch (e) {
      _track('checkout_failed', planId);
      errorCode = e.code;
      busy = false;
    } catch (_) {
      _track('checkout_failed', planId);
      errorCode = 'purchase_failed';
      busy = false;
    }
    _changed();
  }

  Future<void> restore() async {
    if (provider == null || busy) return;
    busy = true;
    _restoring = true;
    _restoredCount = 0;
    errorCode = null;
    restoreNotice = null;
    _changed();
    try {
      await store.restorePurchases();
      await Future<void>.delayed(restoreSettle);
      // Wait until every restored transaction has been verified server-side.
      Future<void> queue;
      do {
        queue = _purchaseQueue;
        await queue;
      } while (!identical(queue, _purchaseQueue));
      if (errorCode == null)
        restoreNotice = _restoredCount > 0 ? 'restored' : 'nothing_to_restore';
    } catch (_) {
      errorCode = 'store_unavailable';
    } finally {
      _restoring = false;
      busy = false;
      _changed();
    }
  }

  Future<void> manage() async {
    try {
      final source = (summary?['entitlement'] as Map?)?['source'];
      if (provider != null &&
          ['stripe', 'apple', 'google'].contains(source) &&
          source != provider)
        throw const RelayApiException(
          'manage_subscription_in_original_channel',
          409,
        );
      final target = ['stripe', 'apple', 'google'].contains(source)
          ? source
          : provider;
      Uri uri;
      if (target == 'apple') {
        uri = Uri.parse('https://apps.apple.com/account/subscriptions');
      } else if (target == 'google') {
        uri = Uri.parse('https://play.google.com/store/account/subscriptions');
      } else {
        final result = await account.requestBilling(
          '/portal',
          method: 'POST',
          body: {},
          expectedSpace: expectedSpaceId,
        );
        uri = Uri.parse(result['url'] as String);
        if (uri.scheme != 'https' || uri.host != 'billing.stripe.com')
          throw const RelayApiException('invalid_checkout_url', 502);
      }
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } on RelayApiException catch (e) {
      errorCode = e.code;
      _changed();
    } catch (_) {
      errorCode = 'billing_unavailable';
      _changed();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    unawaited(_purchases?.cancel());
    super.dispose();
  }
}
