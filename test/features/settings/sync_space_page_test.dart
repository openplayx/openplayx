import 'dart:convert';
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

import 'package:openplayx/data/sync/sync_space_identity.dart';

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 150; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 200));
    if (i >= 5 && find.byType(LinearProgressIndicator).evaluate().isEmpty)
      break;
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
  Object? passwordBackup;
  final account = RelaySubscription(
    config,
    namespace: 'sync_space',
    client: MockClient((request) async {
      if (request.url.path.endsWith('/password')) {
        if (request.method == 'POST') {
          passwordBackup =
              (jsonDecode(request.body) as Map<String, dynamic>)['backup'];
        }
        return http.Response(
          jsonEncode({
            'revision': passwordBackup == null ? 0 : 1,
            'key_id': SyncSpaceIdentity.storedSpaceKey(
              config,
              'space_$spaceUid',
            )?.id,
            'backup': passwordBackup,
          }),
          200,
        );
      }
      return handler(request);
    }),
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

Future<void> enterPassword(WidgetTester tester) async {
  await tester.tap(find.byKey(const ValueKey('space-password-submit')));
  await tester.pumpAndSettle();
  expect(find.byKey(const ValueKey('space-password-input')), findsOneWidget);
  await tester.enterText(
    find.descendant(
      of: find.byKey(const ValueKey('space-password-input')),
      matching: find.byType(EditableText),
    ),
    'test space password',
  );
  await tester.tap(find.byKey(const ValueKey('space-password-submit')));
  await tester.pumpAndSettle();
  await tester.enterText(
    find.descendant(
      of: find.byKey(const ValueKey('space-password-confirm')),
      matching: find.byType(EditableText),
    ),
    'test space password',
  );
  await tester.tap(find.byKey(const ValueKey('space-password-submit')));
  await tester.pump();
}

void main() {
  testWidgets(
    'snapshot pairing code opens and closes without a service request',
    (tester) async {
      final requests = <String>[];
      final sync = fixture(tester, (request) async {
        requests.add(request.url.path);
        return http.Response('{}', 500);
      });
      final model = spaceTestModel(sync);
      await tester.pumpWidget(
        TestApp(home: SyncSpaceJoinPage(space: model, snapshotPreview: true)),
      );
      await tester.pumpAndSettle();
      expect(find.byType(QrImageView), findsOneWidget);
      expect(find.text('SNAPS HOT00'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 4));
      expect(requests, isEmpty);
      expect(sync.accountId, isNull);
    },
  );

  testWidgets('creation can skip space password without abandoning the space', (
    tester,
  ) async {
    final paths = <String>[];
    final sync = fixture(tester, (request) async {
      paths.add(request.url.path);
      return http.Response(jsonEncode(spaceSession()), 200);
    });
    final model = spaceTestModel(sync);
    await tester.pumpWidget(
      TestApp(
        home: SyncSpaceSetupPage(
          space: model,
          loginWithEmail: () async => false,
        ),
      ),
    );
    await settle(tester);
    await tester.tap(find.byKey(const ValueKey('sync-space-create')));
    await settle(tester);
    expect(sync.accountId, isNull);
    await tester.tap(find.byKey(const ValueKey('space-password-skip')));
    await settle(tester);
    expect(sync.anonymous, isTrue);
    expect(paths.where((p) => p.endsWith('/spaces/create')), hasLength(1));
    expect(find.byKey(const ValueKey('space-password-input')), findsNothing);
    final status = await tester.runAsync(model.spacePasswordStatus);
    expect(status!['backup'], isNull);
    expect(await sync.spaces.spaceKey(), isNull);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'creating from the Space landing page offers a password and then enables sync',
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
      await settle(tester);
      expect(sync.accountId, isNull);
      expect(find.text('已保存密钥'), findsNothing);
      await enterPassword(tester);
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
        if (request.url.path.endsWith('/spaces/current'))
          return http.Response(jsonEncode(spaceSession()), 200);
        throw StateError('Unexpected request: ${request.url.path}');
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
      await tester.pumpAndSettle();
      await enterPassword(tester);
      expect(find.text('正在创建空间…'), findsOneWidget);
      expect(tester.widget<ButtonStyleButton>(button).onPressed, isNull);
      created.complete(http.Response(jsonEncode(spaceSession()), 200));
      for (var i = 0; i < 3; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(find.text('正在为此设备准备同步和远程访问权限…'), findsOneWidget);
      expect(tester.widget<ButtonStyleButton>(button).onPressed, isNull);
      registered.complete(
        http.Response('{"error":{"code":"temporarily_unavailable"}}', 503),
      );
      await settle(tester);
      expect(find.textContaining('请检查网络和输入的密钥或配对码'), findsOneWidget);
      await tester.tap(button);
      await tester.pumpAndSettle();
      await enterPassword(tester);
      await settle(tester);
      expect(paths.where((p) => p.endsWith('/spaces/create')), hasLength(1));
      expect(
        paths.where((p) => p.endsWith('/devices/register')).length,
        greaterThanOrEqualTo(2),
      );
      expect(find.byType(SelectableText), findsNothing);
      expect(await sync.spaces.spaceKey(), isNotNull);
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
        final model = spaceTestModel(sync);
        await tester.runAsync(() async {
          final key = await model.createSpace();
          await model.prepareCreatedSpace(key);
        });
        await tester.pumpWidget(
          TestApp(
            home: Builder(
              builder: (context) => TextButton(
                onPressed: () => showSyncRecoveryKey(context, model),
                child: const Text('Legacy recovery'),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Legacy recovery'));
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
          expect(find.textContaining('请检查网络和输入的密钥或配对码'), findsOneWidget);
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
          expect(find.textContaining('请检查网络和输入的密钥或配对码'), findsNothing);
        }
        expect(sync.enabled, isFalse);
        expect(tester.takeException(), isNull);
      },
    );
  }
  for (final width in [360.0, 1100.0]) {
    testWidgets(
      'create without email offers optional space password and fits at $width',
      (tester) async {
        final windows = width > 1000;
        if (windows) {
          debugDefaultTargetPlatformOverride = TargetPlatform.windows;
          addTearDown(() => debugDefaultTargetPlatformOverride = null);
        }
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
        if (windows) {
          expect(
            find.byKey(const ValueKey('sync-space-email-login')),
            findsOneWidget,
          );
          expect(find.byKey(const ValueKey('sync-space-join')), findsOneWidget);
          expect(
            find.byKey(const ValueKey('sync-coverage-entry')).hitTestable(),
            findsOneWidget,
          );
          expect(find.textContaining('网络共享与媒体服务器'), findsOneWidget);
          expect(paths, isEmpty);
        }
        await tester.tap(find.byKey(const ValueKey('sync-space-create')));
        await settle(tester);
        expect(paths, isEmpty);
        await enterPassword(tester);
        await settle(tester);
        expect(paths.where((p) => p.endsWith('/spaces/create')), hasLength(1));
        expect(paths.where((p) => p.endsWith('/devices/register')), isNotEmpty);
        expect(emailOpened, isFalse);
        expect(sync.anonymous, isTrue);
        expect(sync.enabled, isFalse);
        expect(find.byType(SelectableText), findsNothing);
        expect(await sync.spaces.spaceKey(), isNotNull);
        expect(tester.takeException(), isNull);
      },
    );
  }
  testWidgets(
    'refresh replaces the QR and closing cancels the current request',
    (tester) async {
      final clipboard = <String>[];
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') {
          clipboard.add((call.arguments as Map)['text'] as String);
        }
        return null;
      });
      addTearDown(
        () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
      );
      final paths = <String>[];
      var starts = 0;
      final sync = fixture(tester, (request) async {
        paths.add(request.url.path);
        return http.Response(
          jsonEncode(
            request.url.path.endsWith('/start')
                ? {
                    'pairing_id': spaceUid,
                    'code': ++starts == 1 ? 'ABCDEFGH23' : 'BCDEFGHJ34',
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
      final copy = find.byKey(const ValueKey('space-join-copy-code'));
      await tester.ensureVisible(copy);
      await tester.tap(copy);
      await settle(tester);
      expect(clipboard, ['ABCDEFGH23']);
      expect(
        find.descendant(of: copy, matching: find.byIcon(Icons.check)),
        findsOneWidget,
      );
      final refresh = find.byKey(const ValueKey('space-join-refresh-code'));
      await tester.ensureVisible(refresh);
      await tester.tap(refresh);
      await settle(tester);
      expect(find.text('BCDEF GHJ34'), findsOneWidget);
      expect(
        find.descendant(of: copy, matching: find.byIcon(Icons.copy_outlined)),
        findsOneWidget,
      );

      expect(sync.accountId, isNull);
      await tester.pumpWidget(const SizedBox());
      await settle(tester);
      expect(paths, [
        '/v1/spaces/devices/pairings/start',
        '/v1/spaces/devices/pairings/cancel',
        '/v1/spaces/devices/pairings/start',
        '/v1/spaces/devices/pairings/cancel',
      ]);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets('an expired pairing hides its QR and can get a fresh code', (
    tester,
  ) async {
    var starts = 0;
    final sync = fixture(tester, (request) async {
      if (request.url.path.endsWith('/start')) {
        starts++;
        return http.Response(
          jsonEncode({
            'pairing_id': spaceUid,
            'code': starts == 1 ? 'ABCDEFGH23' : 'BCDEFGHJ34',
            'expiresAt': DateTime.now().millisecondsSinceEpoch + 300000,
          }),
          200,
        );
      }
      if (request.url.path.endsWith('/claim')) {
        return http.Response('{"error":{"code":"pairing_expired"}}', 410);
      }
      return http.Response('{"status":"cancelled"}', 200);
    });
    await tester.pumpWidget(
      TestApp(home: SyncSpaceJoinPage(space: spaceTestModel(sync))),
    );
    await settle(tester);
    expect(find.text('ABCDE FGH23'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await settle(tester);
    expect(find.byType(QrImageView), findsNothing);
    expect(find.text('二维码已过期，请生成新的二维码。'), findsOneWidget);
    final refresh = find.byType(FilledButton);
    await tester.ensureVisible(refresh);
    await tester.tap(refresh);
    await settle(tester);
    expect(find.text('BCDEF GHJ34'), findsOneWidget);
    expect(starts, 2);
    expect(sync.accountId, isNull);
  });

  for (final choice in ['existing', 'new', 'reject']) {
    testWidgets('admin reviews the request before submitting: $choice', (
      tester,
    ) async {
      final reject = choice == 'reject';
      final paths = <String>[];
      final submissions = <Map<String, dynamic>>[];
      final sync = fixture(tester, (request) async {
        paths.add(request.url.path);
        if (request.url.path.endsWith('/watch-groups')) {
          return http.Response(
            '{"items":[{"watchGroupId":"family","name":"Family"}]}',
            200,
          );
        }
        if (request.url.path.endsWith('/approve')) {
          submissions.add(jsonDecode(request.body) as Map<String, dynamic>);
          if (choice == 'new' && submissions.length == 1) {
            return http.Response(
              '{"error":{"code":"temporarily_unavailable"}}',
              503,
            );
          }
        }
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
      await tester.ensureVisible(
        find.byKey(const ValueKey('sync-space-lookup')),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('sync-space-lookup')));
      await settle(tester);
      expect(paths, [
        '/v1/spaces/devices/pairings/lookup',
        '/v1/spaces/watch-groups',
      ]);
      expect(find.textContaining('Living room TV'), findsAtLeastNWidgets(1));
      final confirm = find.byKey(const ValueKey('watch-group-confirm'));
      expect(tester.widget<FilledButton>(confirm).onPressed, isNull);
      if (choice == 'existing') {
        await tester.tap(find.text('Family'));
      } else if (choice == 'new') {
        final newGroup = find.byKey(const ValueKey('space-pair-group-new'));
        await tester.ensureVisible(newGroup);
        await tester.pumpAndSettle();
        await tester.tap(newGroup);
        await tester.pumpAndSettle();
        final name = find.byKey(const ValueKey('watch-group-name'));
        await tester.ensureVisible(name);
        await tester.enterText(name, '  Kids  ');
      }
      await tester.pumpAndSettle();
      final action = reject
          ? find.byKey(const ValueKey('watch-group-reject'))
          : confirm;
      await tester.ensureVisible(action);
      await tester.tap(action);
      await settle(tester);
      if (choice == 'new') {
        expect(find.textContaining('请检查网络和输入的密钥或配对码'), findsOneWidget);
        await tester.ensureVisible(confirm);
        await tester.tap(confirm);
        await settle(tester);
        expect(submissions, hasLength(2));
        expect(submissions.first, submissions.last);
        expect(submissions.last['watchGroupName'], 'Kids');
        expect(submissions.last['watchGroupId'], isNot('family'));
      } else if (choice == 'existing') {
        expect(submissions.single['watchGroupId'], 'family');
        expect(submissions.single, isNot(contains('watchGroupName')));
      }
      expect(
        paths.last,
        '/v1/spaces/devices/pairings/${reject ? 'reject' : 'approve'}',
      );
      expect(tester.takeException(), isNull);
    });
  }
}
