import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/data/library/library_database.dart';
import 'package:openplayx/data/sync/sync_service.dart';

import '../../data/sync/sync_space_identity_test.dart'
    show spaceFixture, spaceSession;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('space creation, recovery rotation and leaving preserve their identity boundaries', () async {
    var id = '', rotations = 0, registrations = 0, version = 1;
    final f = spaceFixture((request) async {
      if (request.url.path.endsWith('/create')) {
        id = (jsonDecode(request.body) as Map)['requestId'] as String;
        return http.Response(jsonEncode(spaceSession(id)), 200);
      }
      if (request.url.path.endsWith('/devices/register')) {
        registrations++;
        return http.Response('{"deviceId":"phone","role":"admin"}', 200);
      }
      if (request.url.path.endsWith('/recovery/rotate')) {
        if (++rotations == 1) {
          return http.Response(
            '{"error":{"code":"sync_device_required"}}',
            409,
          );
        }
        version = 2;
        return http.Response(
          jsonEncode({...spaceSession(id), 'recoveryVersion': version}),
          200,
        );
      }
      if (request.url.path.endsWith('/sessions/current')) {
        return http.Response(
          jsonEncode({...spaceSession(id), 'recoveryVersion': version}),
          200,
        );
      }
      return http.Response('{}', 200);
    });
    final library = sqlite3.openInMemory();
    LibraryDatabase.initialize(library);
    final sync = AccountSyncService(
      f.db,
      library,
      spaceAccount: f.account,
      spaceSecrets: f.secrets,
    );
    final model = SpaceModel(sync);
    addTearDown(() {
      model.dispose();
      sync.dispose();
      library.close();
    });
    final original = await model.createSpace();
    await model.prepareCreatedSpace(original);
    expect(model.accountId, 'space_$id');
    expect(model.spaceAdmin, isTrue);
    expect(model.anonymous, isTrue);
    expect(model.hasLinkedAccount, isFalse);
    expect(await model.recoveryKey(), original);
    final replacement = await model.rotateRecovery();
    expect(replacement, isNot(original));
    expect(await model.recoveryKey(), replacement);
    expect(rotations, 2);
    expect(registrations, 2);
    await expectLater(
      model.recover(replacement, reactivate: true, expectedSpace: 'other'),
      throwsStateError,
    );
    expect(await model.recoveryKey(), replacement);
    sync.store.put('space_$id', 'config', 'appearance', {
      'version': 1,
      'values': {'language': 'en'},
    });
    await model.leaveSpace();
    expect(model.accountId, isNull);
    expect(sync.store.get('space_$id', 'config', 'appearance'), isNull);
    expect(model.resources, isEmpty);
    expect(await model.recoveryKey(), isNull);
  });
}
