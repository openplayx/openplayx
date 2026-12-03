import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_platform_interface/in_app_purchase_platform_interface.dart';
import 'package:openplayx/data/remote_access/billing_client.dart';

class _Platform extends InAppPurchasePlatform {
  final updates = StreamController<List<PurchaseDetails>>.broadcast();
  Set<String>? requested;
  PurchaseParam? bought;
  PurchaseDetails? completed;
  int restored = 0;
  final product = ProductDetails(
    id: 'relay30',
    title: 'Relay',
    description: 'Relay',
    price: '7.99',
    rawPrice: 7.99,
    currencyCode: 'USD',
  );
  @override
  Stream<List<PurchaseDetails>> get purchaseStream => updates.stream;
  @override
  Future<bool> isAvailable() async => true;
  @override
  Future<ProductDetailsResponse> queryProductDetails(Set<String> ids) async {
    requested = ids;
    return ProductDetailsResponse(productDetails: [product], notFoundIDs: []);
  }

  @override
  Future<bool> buyNonConsumable({required PurchaseParam purchaseParam}) async {
    bought = purchaseParam;
    return true;
  }

  @override
  Future<void> completePurchase(PurchaseDetails purchase) async {
    completed = purchase;
  }

  @override
  Future<void> restorePurchases({String? applicationUserName}) async {
    restored++;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('native billing adapter preserves store callbacks and delegates purchase acknowledgement', () async {
    // Avoid registering a real store plugin: this test exercises the adapter,
    // while the provider is a deterministic platform test double.
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    final platform = _Platform();
    InAppPurchasePlatform.instance = platform;
    addTearDown(() async {
      debugDefaultTargetPlatformOverride = null;
      await platform.updates.close();
    });
    final adapter = NativeBillingStore();
    expect(await adapter.isAvailable(), isTrue);
    final products = await adapter.queryProductDetails({'relay30'});
    expect(platform.requested, {'relay30'});
    expect(products.productDetails.single, same(platform.product));
    final parameter = PurchaseParam(
      productDetails: platform.product,
      applicationUserName: 'owner-intent',
    );
    expect(await adapter.buyNonConsumable(purchaseParam: parameter), isTrue);
    expect(platform.bought, same(parameter));
    final purchase = PurchaseDetails(
      productID: 'relay30',
      verificationData: PurchaseVerificationData(
        localVerificationData: '',
        serverVerificationData: 'proof',
        source: 'fixture',
      ),
      transactionDate: null,
      status: PurchaseStatus.purchased,
    );
    final callback = adapter.purchaseStream.first;
    platform.updates.add([purchase]);
    expect((await callback).single, same(purchase));
    await adapter.completePurchase(purchase);
    expect(platform.completed, same(purchase));
    await adapter.restorePurchases();
    expect(platform.restored, 1);
  });
}
