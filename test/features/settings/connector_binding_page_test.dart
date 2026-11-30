import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/data/remote_access/connector_binding.dart';
import 'package:openplayx/features/settings/connector_binding_page.dart';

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
      for (final invalid in [
        'https://evil.example/?code=ABCDEFGH23',
        'openplayx://connector-bind?v=1&code=ABCDEFGH23&proof=secret',
        'openplayx://connector-bind?v=2&code=ABCDEFGH23',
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
          TestApp(home: ConnectorBindingPage(sync: sync)),
        );
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const ValueKey('connector-binding-code')),
          'ABCDEFGH23',
        );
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

  testWidgets('member cannot approve a Connector', (tester) async {
    final sync = fixture(tester, (_) async {
      fail('member sent binding request');
    });
    sync.spaces.transport.adoptSpaceSession(spaceSession());
    sync.store.put('space_$spaceUid', 'meta', 'device', {'role': 'member'});
    await tester.pumpWidget(TestApp(home: ConnectorBindingPage(sync: sync)));
    await tester.pumpAndSettle();
    final button = tester.widget<FilledButton>(
      find.byKey(const ValueKey('connector-binding-review')),
    );
    expect(button.onPressed, isNull);
  });
}
