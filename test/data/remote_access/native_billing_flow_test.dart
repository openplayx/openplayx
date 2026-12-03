import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_platform_interface/in_app_purchase_platform_interface.dart';
import 'package:openplayx/data/remote_access/billing_client.dart';

class _Platform extends InAppPurchasePlatform {
  final updates = StreamController<List<PurchaseDetails>>.broadcast();
  Future<void> close() => updates.close();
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
  test('the native store flow acknowledges a purchase only after server ownership verification', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    final platform = _Platform();
    InAppPurchasePlatform.instance = platform;
    final db = sqlite3.openInMemory();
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
    var verified = false;
    final account = RelaySubscription(
      db,
      client: MockClient((request) async {
        if (request.url.path.endsWith('/me'))
          return http.Response(
            jsonEncode({
              'spaceId': 'space_a',
              'purchasesEnabled': true,
              'products': [
                {'provider': 'apple', 'productId': 'relay30'},
              ],
            }),
            200,
          );
        if (request.url.path.endsWith('/intents'))
          return http.Response(
            '{"intentId":"owner-intent","productId":"relay30"}',
            200,
          );
        expect(request.url.path, '/v1/billing/verify');
        expect(jsonDecode(request.body)['reference'], 'transaction');
        return verified
            ? http.Response('{"status":"applied"}', 200)
            : http.Response(
                '{"error":{"code":"purchase_owner_mismatch"}}',
                403,
              );
      }),
    );
    final client = BillingClient(
      account,
      expectedSpaceId: 'space_a',
      providerOverride: 'apple',
    );
    try {
      await client.load();
      await client.buy('relay30');
      expect(platform.bought!.applicationUserName, 'owner-intent');
      await client.restore(); // Busy purchases cannot start a parallel restore.
      expect(platform.restored, 0);
      final purchase = PurchaseDetails(
        purchaseID: 'transaction',
        productID: 'relay30',
        verificationData: PurchaseVerificationData(
          localVerificationData: '',
          serverVerificationData: 'proof',
          source: 'fixture',
        ),
        transactionDate: null,
        status: PurchaseStatus.purchased,
      )..pendingCompletePurchase = true;
      Future<void> until(bool Function() condition) async {
        for (var i = 0; i < 100 && !condition(); i++) {
          await Future<void>.delayed(const Duration(milliseconds: 5));
        }
        expect(condition(), isTrue);
      }

      platform.updates.add([purchase]);
      await until(() => client.errorCode == 'purchase_owner_mismatch');
      expect(platform.completed, isNull);
      await client.restore();
      expect(platform.restored, 1);
      verified = true;
      platform.updates.add([purchase]);
      await until(() => platform.completed != null && !client.busy);
      expect(platform.completed, same(purchase));
      expect(client.errorCode, isNull);
    } finally {
      client.dispose();
      account.close();
      db.close();
      await platform.updates.close();
      debugDefaultTargetPlatformOverride = null;
    }
  });
}
