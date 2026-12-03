import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/remote_access/billing_client.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';

class Store implements BillingStore {
  final controller = StreamController<List<PurchaseDetails>>.broadcast();
  Future<void> close() => controller.close();
  int completed = 0, bought = 0;
  String? owner;
  @override
  Stream<List<PurchaseDetails>> get purchaseStream => controller.stream;
  @override
  Future<bool> isAvailable() async => true;
  @override
  Future<ProductDetailsResponse> queryProductDetails(Set<String> ids) async =>
      ProductDetailsResponse(
        productDetails: [
          ProductDetails(
            id: 'relay30',
            title: 'Relay',
            description: 'Relay',
            price: '\$7.99',
            rawPrice: 7.99,
            currencyCode: 'USD',
          ),
        ],
        notFoundIDs: [],
      );
  @override
  Future<bool> buyNonConsumable({required PurchaseParam purchaseParam}) async {
    bought++;
    owner = purchaseParam.applicationUserName;
    return true;
  }

  @override
  Future<void> completePurchase(PurchaseDetails p) async {
    completed++;
  }

  @override
  Future<void> restorePurchases() async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('store callbacks grant no local access and are finished only after server verification', () async {
    final db = sqlite3.openInMemory();
    ConfigurationDatabase.initialize(db);
    ConfigurationDatabase.writeSetting(db, 'relay_account', 'session', {
      'userId': 'payer_a',
      'syncSpaceId': 'space_a',
      'accessToken': 'account-token',
      'refreshToken': 'refresh',
      'expiresAt': DateTime.now()
          .add(const Duration(hours: 1))
          .toIso8601String(),
    });
    var verified = false, paid = false;
    final requests = <String>[];
    final account = RelaySubscription(
      db,
      client: MockClient((request) async {
        expect(request.followRedirects, false);
        expect(request.headers['Authorization'], 'Bearer account-token');
        requests.add(request.url.path);
        if (request.url.path.endsWith('/me'))
          return http.Response(
            jsonEncode({
              'spaceId': 'space_a',
              'purchasesEnabled': true,
              'entitlement': {
                'plan': {'id': paid ? 'relay30' : 'free'},
              },
              'products': [
                {
                  'provider': 'apple',
                  'productId': 'relay30',
                  'planId': 'relay30',
                },
              ],
            }),
            200,
          );
        if (request.url.path.endsWith('/intents'))
          return http.Response(
            jsonEncode({
              'intentId': '11111111-1111-4111-8111-111111111111',
              'productId': 'relay30',
            }),
            200,
          );
        expect(request.url.path, '/v1/billing/verify');
        expect(jsonDecode(request.body)['reference'], '123');
        if (!verified)
          return http.Response(
            '{"error":{"code":"purchase_owner_mismatch"}}',
            403,
          );
        paid = true;
        return http.Response('{"status":"applied"}', 200);
      }),
    );
    final store = Store(),
        client = BillingClient(
          account,
          expectedSpaceId: 'space_a',
          providerOverride: 'apple',
          store: store,
        );
    try {
      await client.load();
      await client.buy('relay30');
      expect(store.bought, 1);
      expect(store.owner, '11111111-1111-4111-8111-111111111111');
      PurchaseDetails purchase(PurchaseStatus status) => PurchaseDetails(
        purchaseID: '123',
        productID: 'relay30',
        verificationData: PurchaseVerificationData(
          localVerificationData: '',
          serverVerificationData: 'signed-proof',
          source: 'app_store',
        ),
        transactionDate: '123',
        status: status,
      )..pendingCompletePurchase = true;
      Future<void> until(bool Function() f) async {
        for (var i = 0; i < 100 && !f(); i++) {
          await Future<void>.delayed(const Duration(milliseconds: 5));
        }
        expect(f(), true);
      }

      store.controller.add([purchase(PurchaseStatus.purchased)]);
      await until(() => client.errorCode == 'purchase_owner_mismatch');
      expect(store.completed, 0);
      expect((client.summary!['entitlement'] as Map)['plan']['id'], 'free');
      verified = true;
      store.controller.add([purchase(PurchaseStatus.restored)]);
      await until(() => store.completed == 1 && !client.busy);
      expect((client.summary!['entitlement'] as Map)['plan']['id'], 'relay30');
      expect(requests.where((p) => p.endsWith('/verify')).length, 2);
    } finally {
      client.dispose();
      await store.controller.close();
      account.close();
      db.close();
    }
  });
  test('a different server Space disables purchase rather than billing the wrong family', () async {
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
    final account = RelaySubscription(
          db,
          client: MockClient(
            (_) async => http.Response(
              '{"spaceId":"space_b","purchasesEnabled":true}',
              200,
            ),
          ),
        ),
        store = Store(),
        client = BillingClient(
          account,
          expectedSpaceId: 'space_a',
          providerOverride: 'apple',
          store: store,
        );
    try {
      await client.load();
      expect(client.errorCode, 'billing_space_mismatch');
      expect(client.summary, isNull);
      await client.buy('relay30');
      expect(store.bought, 0);
    } finally {
      client.dispose();
      await store.controller.close();
      account.close();
      db.close();
    }
  });
}
