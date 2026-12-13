import '../../support/space_key_fixture.dart';

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/remote_access/connector_binding.dart';
import 'package:openplayx/data/sync/space_crypto.dart';
import 'package:openplayx/presentation/settings/connector_binding_page.dart';

import '../../space_test_model.dart';
import '../../app_test_host.dart';
import '../../data/sync/sync_space_identity_test.dart'
    show spaceSession, spaceUid;
import 'sync_space_page_test.dart' show fixture, settle;

void main() {
  test(
    'Connector QR parser accepts only the Connector protocol and bounded codes',
    () {
      expect(ConnectorBindingCode.parse('abcde-fgh23'), 'ABCDEFGH23');
      expect(
        ConnectorBindingCode.parse(
          'openplayx://connector-bind?v=1&code=ABCDEFGH23',
        ),
        'ABCDEFGH23',
      );
      final pk = 'B6N8vBQgk8i3VdwbEOhstCY3StFqqFPtC9_AsrhtHHw';
      final v2 = ConnectorBindingCode.read(
        'openplayx://connector-bind?v=2&code=ABCDEFGH23&pk=$pk',
      );
      expect(v2.code, 'ABCDEFGH23');
      expect(v2.publicKey, pk);
      expect(ConnectorBindingCode.publicKey('ABCDEFGH23'), isNull);
      for (final invalid in [
        'https://evil.example/?code=ABCDEFGH23',
        'openplayx://connector-bind?v=1&code=ABCDEFGH23&proof=secret',
        'openplayx://connector-bind?v=2&code=ABCDEFGH23',
        'openplayx://connector-bind?v=2&code=ABCDEFGH23&pk=short',
        'openplayx://connector-bind?v=1&code=ABCDEFGH23&pk=B6N8vBQgk8i3VdwbEOhstCY3StFqqFPtC9_AsrhtHHw',
        'openplayx://connector-bind?v=1&code=ABCDEFGH23&code=JKLMNPQR23',
        'openplayx://connector-bind/extra?v=1&code=ABCDEFGH23',
        'openplayx://connector-bind?v=1&code=ABCDEFGH23#secret',
        'ABCDEFGHIJ',
      ]) {
        expect(
          () => ConnectorBindingCode.parse(invalid),
          throwsFormatException,
        );
      }
    },
  );

  for (final approve in [false, true]) {
    testWidgets(
      'anonymous binding requires explicit confirmation (approve=$approve)',
      (tester) async {
        final paths = <String>[];
        final sync = fixture(tester, (request) async {
          expect(
            request.headers['Authorization'],
            startsWith('Bearer opxs_a_'),
          );
          expect(jsonDecode(request.body), {'userCode': 'ABCDEFGH23'});
          paths.add(request.url.path);
          return http.Response(
            jsonEncode(
              request.url.path.endsWith('/lookup')
                  ? {
                      'name': 'VM Test Connector',
                      'expiresAt': DateTime.now()
                          .add(const Duration(minutes: 10))
                          .toIso8601String(),
                    }
                  : {'status': 'approved'},
            ),
            200,
          );
        });
        sync.spaces.transport.adoptSpaceSession(spaceSession());
        sync.store.put('space_$spaceUid', 'meta', 'device', {'role': 'admin'});
        await tester.pumpWidget(
          TestApp(home: ConnectorBindingPage(space: spaceTestModel(sync))),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('pairing-manual-entry')));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const ValueKey('connector-binding-code')),
          'ABCDEFGH23',
        );
        await tester.pumpAndSettle();
        await tester.ensureVisible(
          find.byKey(const ValueKey('connector-binding-review')),
        );
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(const ValueKey('connector-binding-review')),
        );
        await settle(tester);
        expect(paths, ['/v1/remote-access/account/connector-bindings/lookup']);
        expect(find.textContaining('VM Test Connector'), findsOneWidget);
        expect(find.textContaining('space_$spaceUid'), findsAtLeastNWidgets(1));
        await tester.tap(
          find.text(approve ? '核对并绑定' : '取消').hitTestable().last,
        );
        await settle(tester);
        expect(paths, hasLength(approve ? 2 : 1));
        if (approve)
          expect(
            paths.last,
            '/v1/remote-access/account/connector-bindings/approve',
          );
        expect(tester.takeException(), isNull);
      },
    );
  }

  for (final scanned in [true, false]) {
    testWidgets(
      'password sync shares the space key only to the scanned Connector key (scanned=$scanned)',
      (tester) async {
        final pair = await SpaceCrypto.newPairingKeyPair();
        final key = spaceKeyFixture();
        final bodies = <Map<String, dynamic>>[];
        final sync = fixture(tester, (request) async {
          bodies.add(jsonDecode(request.body) as Map<String, dynamic>);
          return http.Response(
            jsonEncode(
              request.url.path.endsWith('/lookup')
                  ? {
                      'name': 'NAS Connector',
                      'purpose': 'space_key',
                      'expiresAt': DateTime.now()
                          .add(const Duration(minutes: 10))
                          .toIso8601String(),
                    }
                  : {'status': 'approved', 'purpose': 'space_key'},
            ),
            200,
          );
        });
        sync.spaces.transport.adoptSpaceSession(spaceSession());
        sync.store.put('space_$spaceUid', 'meta', 'device', {'role': 'admin'});
        final space = sync.accountId!;
        ConfigurationDatabase.writeSetting(
          sync.configuration,
          'sync_space_keys',
          space,
          key.toJson(),
        );
        await tester.pumpWidget(
          TestApp(home: ConnectorBindingPage(space: spaceTestModel(sync))),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('pairing-manual-entry')));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const ValueKey('connector-binding-code')),
          scanned
              ? 'openplayx://connector-bind?v=2&code=ABCDEFGH23&pk=${pair.publicKey}'
              : 'ABCDEFGH23',
        );
        await tester.pumpAndSettle();
        await tester.ensureVisible(
          find.byKey(const ValueKey('connector-binding-review')),
        );
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(const ValueKey('connector-binding-review')),
        );
        await settle(tester);
        if (!scanned) {
          expect(bodies, hasLength(1));
          expect(find.textContaining('二维码'), findsAtLeastNWidgets(1));
          return;
        }
        expect(find.textContaining('NAS Connector'), findsOneWidget);
        await tester.tap(find.text('授权').hitTestable().last);
        await settle(tester);
        expect(bodies, hasLength(2));
        final envelope = bodies.last['keyEnvelope'] as Map<String, dynamic>;
        expect(bodies.last['userCode'], 'ABCDEFGH23');
        final opened = await SpaceCrypto.openEnvelope(
          envelope,
          pair.seed,
          space,
        );
        expect(opened.id, key.id);
        expect(opened.bytes, key.bytes);
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('member cannot approve a Connector', (tester) async {
    final sync = fixture(tester, (_) async {
      fail('member sent binding request');
    });
    sync.spaces.transport.adoptSpaceSession(spaceSession());
    sync.store.put('space_$spaceUid', 'meta', 'device', {'role': 'member'});
    await tester.pumpWidget(
      TestApp(home: ConnectorBindingPage(space: spaceTestModel(sync))),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('pairing-manual-entry')));
    await tester.pumpAndSettle();
    final button = tester.widget<OutlinedButton>(
      find.byKey(const ValueKey('connector-binding-review')),
    );
    expect(button.onPressed, isNull);
  });
}
