import 'dart:convert';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/library/library_database.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/data/sync/space_crypto.dart';
import 'package:openplayx/data/sync/sync_service.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/presentation/settings/account_sync_page.dart';
import 'package:openplayx/presentation/settings/sync_space_page.dart';

import '../../space_test_model.dart';
import '../../app_test_host.dart';
import '../../data/sync/sync_space_identity_test.dart'
    show spaceSession, spaceUid;

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 200));
  }
  await tester.pumpAndSettle();
}

AccountSyncService fixture(
  WidgetTester tester,
  Future<http.Response> Function(http.Request) handler,
) {
  final config = sqlite3.openInMemory(), db = sqlite3.openInMemory();
  ConfigurationDatabase.initialize(config);
  LibraryDatabase.initialize(db);
  final account = RelaySubscription(
    config,
    namespace: 'sync_space',
    client: MockClient(handler),
  );
  final sync = AccountSyncService(config, db, spaceAccount: account);
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox());
    await settle(tester);
    sync.dispose();
    account.close();
    db.close();
    config.close();
  });
  return sync;
}

class _Library implements LibraryService {
  _Library(this.space);
  @override
  final SpaceModel space;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Sources extends SourceManager {
  @override
  Future<void> load() async {}
}

void main() {
  testWidgets(
    'creating from the Space landing page still shows the recovery key and then enables sync',
    (tester) async {
      tester.view.physicalSize = const Size(390, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final paths = <String>[];
      final sync = fixture(tester, (request) async {
        paths.add(request.url.path);
        if (request.url.path.endsWith('/changes')) {
          return http.Response('{"items":[],"cursor":0,"until":0}', 200);
        }
        if (request.url.path.endsWith('/devices')) {
          return http.Response('{"items":[]}', 200);
        }
        return http.Response(jsonEncode(spaceSession()), 200);
      });
      final sources = _Sources();
      addTearDown(sources.dispose);
      await tester.pumpWidget(
        TestApp(
          home: AccountSyncPage(
            library: _Library(spaceTestModel(sync)),
            sources: sources,
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('sync-space-create')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('sync-coverage-accept')));
      await settle(tester);
      // The space already exists here, but onboarding must not be swapped
      // out before the person has seen the key.
      expect(sync.accountId, isNotNull);
      expect(find.text('已保存密钥'), findsOneWidget);
      expect(
        tester.widget<SelectableText>(find.byType(SelectableText)).data,
        startsWith('OPX1.$spaceUid.'),
      );
      await tester.tap(find.text('已保存密钥'));
      await settle(tester);
      expect(sync.enabled, isTrue);
      expect(find.byKey(const ValueKey('sync-space-onboarding')), findsNothing);
      expect(paths.where((p) => p.endsWith('/spaces/create')), hasLength(1));
      expect(tester.takeException(), isNull);
      sync.disable();
      // Let the event socket's connect timeout lapse.
      await tester.pump(const Duration(seconds: 16));
    },
  );

  testWidgets(
    'slow creation keeps visible progress and registration retry reuses the created Space',
    (tester) async {
      final created = Completer<http.Response>(),
          registered = Completer<http.Response>();
      final paths = <String>[];
      var registrations = 0;
      final sync = fixture(tester, (request) async {
        paths.add(request.url.path);
        if (request.url.path.endsWith('/spaces/create')) return created.future;
        if (request.url.path.endsWith('/devices/register')) {
          registrations++;
          return registrations == 1
              ? registered.future
              : http.Response('{}', 200);
        }
        throw StateError('First creation must not reread the recovery key');
      });
      await tester.pumpWidget(
        TestApp(
          home: SyncSpaceSetupPage(
            space: spaceTestModel(sync),
            loginWithEmail: () async => false,
          ),
        ),
      );
      await tester.pumpAndSettle();
      final button = find.byKey(const ValueKey('sync-space-create'));
      await tester.tap(button);
      await tester.pump();
      expect(find.text('正在创建空间…'), findsOneWidget);
      expect(tester.widget<FilledButton>(button).onPressed, isNull);
      created.complete(http.Response(jsonEncode(spaceSession()), 200));
      for (var i = 0; i < 3; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(find.text('正在为此设备准备同步和远程访问权限…'), findsOneWidget);
      expect(tester.widget<FilledButton>(button).onPressed, isNull);
      registered.complete(
        http.Response('{"error":{"code":"temporarily_unavailable"}}', 503),
      );
      await settle(tester);
      expect(find.textContaining('暂时无法完成'), findsOneWidget);
      await tester.tap(button);
      await settle(tester);
      expect(paths.where((p) => p.endsWith('/spaces/create')), hasLength(1));
      expect(paths.where((p) => p.endsWith('/devices/register')), hasLength(2));
      expect(find.byType(SelectableText), findsOneWidget);
      expect(sync.anonymous, isTrue);
      expect(tester.takeException(), isNull);
    },
  );

  for (final revoked in [false, true]) {
    testWidgets(
      'rotate during setup registers only a missing device (revoked=$revoked)',
      (tester) async {
        final paths = <String>[];
        final rotations = <Map<String, dynamic>>[];
        var registered = false;
        final sync = fixture(tester, (request) async {
          paths.add(request.url.path);
          if (request.url.path.endsWith('/recovery/rotate')) {
            rotations.add(jsonDecode(request.body) as Map<String, dynamic>);
            if (!registered) {
              return http.Response(
                jsonEncode({
                  'error': {
                    'code': revoked
                        ? 'sync_device_revoked'
                        : 'sync_device_required',
                  },
                }),
                403,
              );
            }
            return http.Response(jsonEncode({'recoveryVersion': 2}), 200);
          }
          if (request.url.path.endsWith('/devices/register')) {
            registered = true;
            return http.Response('{}', 200);
          }
          return http.Response(jsonEncode(spaceSession()), 200);
        });
        await tester.pumpWidget(
          TestApp(
            home: SyncSpaceSetupPage(
              space: spaceTestModel(sync),
              loginWithEmail: () async => false,
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('sync-space-create')));
        await settle(tester);
        final original = tester
            .widget<SelectableText>(find.byType(SelectableText))
            .data!;
        expect(
          registered,
          isTrue,
        ); // Creation now registers the shared Space/Relay identity.
        registered =
            false; // Simulate a missing/revoked server binding before rotation.
        paths.clear();
        await tester.tap(find.text('更换恢复密钥'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('更换恢复密钥').hitTestable().last);
        await settle(tester);
        final displayed = tester
            .widget<SelectableText>(find.byType(SelectableText))
            .data!;
        if (revoked) {
          expect(registered, isFalse);
          expect(displayed, original);
          expect(rotations, hasLength(1));
          expect(find.textContaining('暂时无法完成'), findsOneWidget);
        } else {
          expect(paths, [
            '/v1/spaces/recovery/rotate',
            '/v1/spaces/devices/register',
            '/v1/spaces/recovery/rotate',
          ]);
          expect(rotations, hasLength(2));
          expect(rotations[0], rotations[1]);
          expect(displayed, startsWith('OPX1.$spaceUid.'));
          // The API receives a proof derived from the shown key, never it.
          expect(
            rotations.last['recoverySecret'],
            await SpaceCrypto.recoveryProof(displayed.split('.').last),
          );
          expect(displayed, isNot(original));
          expect(find.textContaining('暂时无法完成'), findsNothing);
        }
        expect(sync.enabled, isFalse);
        expect(tester.takeException(), isNull);
      },
    );
  }
  for (final width in [360.0, 1100.0]) {
    testWidgets('create without email shows recovery key and fits at $width', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 1400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      var emailOpened = false;
      final paths = <String>[];
      final sync = fixture(tester, (request) async {
        paths.add(request.url.path);
        return http.Response(jsonEncode(spaceSession()), 200);
      });
      await tester.pumpWidget(
        TestApp(
          home: SyncSpaceSetupPage(
            space: spaceTestModel(sync),
            loginWithEmail: () async {
              emailOpened = true;
              return false;
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('sync-space-create')));
      await settle(tester);
      expect(paths, ['/v1/spaces/create', '/v1/spaces/devices/register']);
      expect(emailOpened, isFalse);
      expect(sync.anonymous, isTrue);
      expect(sync.enabled, isFalse);
      expect(find.byType(SelectableText), findsOneWidget);
      expect(
        tester.widget<SelectableText>(find.byType(SelectableText)).data,
        startsWith('OPX1.$spaceUid.'),
      );
      expect(tester.takeException(), isNull);
    });
  }
  testWidgets(
    'new device QR contains only the approval code and closing cancels the request',
    (tester) async {
      final paths = <String>[];
      final sync = fixture(tester, (request) async {
        paths.add(request.url.path);
        return http.Response(
          jsonEncode(
            request.url.path.endsWith('/start')
                ? {
                    'pairing_id': spaceUid,
                    'code': 'ABCDEFGH23',
                    'expiresAt': DateTime.now().millisecondsSinceEpoch + 300000,
                  }
                : {'status': 'cancelled'},
          ),
          200,
        );
      });
      await tester.pumpWidget(
        TestApp(home: SyncSpaceJoinPage(space: spaceTestModel(sync))),
      );
      await settle(tester);
      expect(find.byType(QrImageView), findsOneWidget);
      expect(find.text('ABCDE FGH23'), findsOneWidget);
      expect(sync.accountId, isNull);
      await tester.pumpWidget(const SizedBox());
      await settle(tester);
      expect(paths, [
        '/v1/spaces/devices/pairings/start',
        '/v1/spaces/devices/pairings/cancel',
      ]);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets('existing device must review a pairing request before approval', (
    tester,
  ) async {
    final paths = <String>[];
    final sync = fixture(tester, (request) async {
      paths.add(request.url.path);
      return http.Response(
        jsonEncode(
          request.url.path.endsWith('/lookup')
              ? {
                  'code': 'ABCDEFGH23',
                  'name': 'Living room TV',
                  'platform': 'tvos',
                }
              : {'status': 'approved'},
        ),
        200,
      );
    });
    sync.spaces.transport.adoptSpaceSession(spaceSession());
    sync.store.put(sync.accountId!, 'meta', 'device', {'role': 'admin'});
    await tester.pumpWidget(
      TestApp(home: SyncSpaceApprovePage(space: spaceTestModel(sync))),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('pairing-manual-entry')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('sync-space-pair-code')),
      'ABCDE FGH23',
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const ValueKey('sync-space-lookup')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('sync-space-lookup')));
    await settle(tester);
    expect(paths, [
      '/v1/spaces/devices/pairings/lookup',
      '/v1/spaces/watch-groups',
    ]);
    expect(find.textContaining('Living room TV'), findsAtLeastNWidgets(1));
    await tester.tap(find.text('连接新设备').hitTestable().last);
    await settle(tester);
    expect(paths.last, '/v1/spaces/devices/pairings/approve');
    expect(tester.takeException(), isNull);
  });
}
