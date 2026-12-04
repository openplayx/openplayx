import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/remote_access/billing_client.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';

Map<String, dynamic> session(String payer, {String? space}) => {
  'userId': payer,
  'syncSpaceId': ?space,
  'accessToken': 'test-access-$payer',
  'refreshToken': 'test-refresh-$payer',
  'expiresAt': DateTime.now().add(const Duration(hours: 1)).toIso8601String(),
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('linked email session recovers its Space before loading billing without store configuration', () async {
    final db = sqlite3.openInMemory();
    ConfigurationDatabase.initialize(db);
    ConfigurationDatabase.writeSetting(
      db,
      'relay_account',
      'session',
      session('payer_a'),
    );
    final calls = <String>[];
    final account = RelaySubscription(
      db,
      client: MockClient((request) async {
        calls.add(request.url.path);
        expect(request.headers['Authorization'], 'Bearer test-access-payer_a');
        expect(request.followRedirects, false);
        if (request.url.path == '/v1/spaces/current') {
          return http.Response('{"spaceId":"space_a"}', 200);
        }
        expect(request.url.path, '/v1/billing/me');
        return http.Response(
          jsonEncode({
            'spaceId': 'space_a',
            'enabled': false,
            'entitlement': null,
            'purchasesEnabled': false,
            'plans': [
              {'id': 'free'},
            ],
            'products': <Object?>[],
          }),
          200,
        );
      }),
    );
    final client = BillingClient(account, expectedSpaceId: 'space_a');
    try {
      await client.load(includeStore: false);
      expect(client.errorCode, isNull);
      expect(client.summary?['spaceId'], 'space_a');
      expect(account.syncSpaceId, 'space_a');
      await client.load(includeStore: false);
      expect(calls, ['/v1/spaces/current', '/v1/billing/me', '/v1/billing/me']);
    } finally {
      client.dispose();
      account.close();
      db.close();
    }
  });

  test(
    'a different payer Space cannot be substituted for the selected Space',
    () async {
      final db = sqlite3.openInMemory();
      ConfigurationDatabase.initialize(db);
      ConfigurationDatabase.writeSetting(
        db,
        'relay_account',
        'session',
        session('payer_b', space: 'space_b'),
      );
      final calls = <String>[];
      final account = RelaySubscription(
        db,
        client: MockClient((request) async {
          calls.add(request.url.path);
          expect(request.url.path, '/v1/spaces/current');
          return http.Response('{"spaceId":"space_b"}', 200);
        }),
      );
      final client = BillingClient(account, expectedSpaceId: 'space_a');
      try {
        await client.load(includeStore: false);
        expect(client.errorCode, 'billing_space_mismatch');
        expect(client.summary, isNull);
        expect(account.syncSpaceId, 'space_b');
        expect(calls, ['/v1/spaces/current']);
      } finally {
        client.dispose();
        account.close();
        db.close();
      }
    },
  );

  test(
    'Space resolution never writes its result into a replaced login',
    () async {
      final db = sqlite3.openInMemory();
      ConfigurationDatabase.initialize(db);
      ConfigurationDatabase.writeSetting(
        db,
        'relay_account',
        'session',
        session('payer_a'),
      );
      final calls = <String>[];
      final account = RelaySubscription(
        db,
        client: MockClient((request) async {
          calls.add(request.url.path);
          ConfigurationDatabase.writeSetting(
            db,
            'relay_account',
            'session',
            session('payer_b'),
          );
          return http.Response('{"spaceId":"space_a"}', 200);
        }),
      );
      try {
        await expectLater(
          account.requestBilling('/me', expectedSpace: 'space_a'),
          throwsStateError,
        );
        final saved = ConfigurationDatabase.readSetting(
          db,
          'relay_account',
          'session',
        ) as Map;
        expect(saved['userId'], 'payer_b');
        expect(saved['syncSpaceId'], isNull);
        expect(calls, ['/v1/spaces/current']);
      } finally {
        account.close();
        db.close();
      }
    },
  );
}
