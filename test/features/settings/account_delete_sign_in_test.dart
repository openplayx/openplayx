import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/data/sync/sync_service.dart';
import 'package:openplayx/presentation/settings/account_sync_page.dart';

import '../../app_test_host.dart';
import '../../data/sync/account_sync_test.dart' show setup;
import '../../space_test_model.dart';

class _Library implements LibraryService {
  _Library(AccountSyncService sync) : space = spaceTestModel(sync);
  @override
  final SpaceModel space;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Sources extends SourceManager {
  @override
  Future<void> load() async {}
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  // The server refuses to delete an account whose sign-in is not recent.
  // Returns the tokens of the delete requests and the service.
  Future<(List<String?>, AccountSyncService)> deleteAccount(
    WidgetTester tester, {
    required String signsInAs,
  }) async {
    tester.view.physicalSize = const Size(1200, 3600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final deletions = <String?>[];
    final h = setup((req) async {
      final path = req.url.path, token = req.headers['authorization'];
      if (path.endsWith('/sessions/login')) {
        return http.Response(
          '{"accessToken":"fresh","refreshToken":"fresh-r","expiresIn":900}',
          200,
        );
      }
      if (path.endsWith('/auth/accounts/current')) {
        if (req.method == 'DELETE') {
          deletions.add(token);
          return token == 'Bearer fresh'
              ? http.Response('{"status":"deleted"}', 200)
              : http.Response(
                  '{"error":{"code":"reauthentication_required"}}',
                  403,
                );
        }
        return http.Response(
          jsonEncode({'userId': signsInAs, 'email': 'owner@example.test'}),
          200,
        );
      }
      if (path.endsWith('/spaces/current')) {
        return http.Response('{"spaceId":"space_1","accountId":"a"}', 200);
      }
      if (path.endsWith('/devices/register')) {
        return http.Response('{"device_id":"phone","role":"admin"}', 200);
      }
      return http.Response('{"items":[],"cursor":0,"until":0}', 200);
    });
    final sources = _Sources();
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      await sources.dispose();
    });
    await tester.pumpWidget(
      TestApp(
        home: AccountSyncPage(library: _Library(h.sync), sources: sources),
      ),
    );
    await _settle(tester);
    Future<void> tap(String key) async {
      await tester.tap(find.byKey(ValueKey(key)));
      await _settle(tester);
    }

    await tap('space-home-advanced');
    await tap('space-email-delete-account');
    await tap('space-email-delete-account-confirm');
    expect(deletions, hasLength(1));
    expect(find.textContaining('请重新登录这个账号'), findsOneWidget);
    await tap('space-email-delete-account-sign-in');
    await tester.enterText(
      find.byKey(const ValueKey('relay-account-email')),
      'owner@example.test',
    );
    await tester.enterText(
      find.byKey(const ValueKey('relay-account-password')),
      'test-password-123',
    );
    await tap('relay-login-submit');
    expect(tester.takeException(), isNull);
    return (deletions, h.sync);
  }

  testWidgets('deleting an account asks for a fresh sign-in, then deletes', (
    tester,
  ) async {
    final (deletions, sync) = await deleteAccount(tester, signsInAs: 'a');
    expect(deletions, ['Bearer access-a', 'Bearer fresh']);
    expect(sync.emailAccount.signedIn, isFalse);
  });

  testWidgets('signing in to another account does not delete it', (
    tester,
  ) async {
    final (deletions, sync) = await deleteAccount(tester, signsInAs: 'b');
    expect(deletions, ['Bearer access-a']);
    expect(sync.emailAccount.userId, 'b');
  });
}
