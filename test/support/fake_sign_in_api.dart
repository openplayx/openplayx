import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/library/library_database.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/data/sync/sync_service.dart';
import 'package:sqlite3/sqlite3.dart';

const _spaceId = '11111111-1111-4111-8111-111111111111';

/// The sign-in routes of the API, kept in memory. Every device of a test
/// talks to the same one; the real service has its own tests in `api`.
class FakeSignInApi {
  /// Without the feature the API answers 404, like the versions before it.
  bool supported = true;
  bool offline = false;

  /// Makes the next lookup fail with this code and status.
  (String, int)? lookupError;
  Map<String, dynamic>? request;
  String status = 'waiting';
  Object? envelope;
  String? forgedKey;
  final bodies = <String>[];
  final paths = <String>[];
  int starts = 0;

  http.Response _json(Object value, [int code = 200]) =>
      http.Response.bytes(utf8.encode(jsonEncode(value)), code);
  http.Response _error(String code, int status) => _json({
    'error': {'code': code},
  }, status);

  Future<http.Response> handle(http.Request call) async {
    final path = call.url.path;
    if (!path.startsWith('/v1/spaces/devices/sign-ins')) {
      return _error('not_found', 404);
    }
    if (offline) throw http.ClientException('offline');
    if (!supported) return _error('not_found', 404);
    final action = path.split('/').last;
    paths.add(action);
    if (action == 'sign-ins') {
      return _json({
        'kinds': ['googledrive', 'dropbox'],
      });
    }
    bodies.add(call.body);
    final body = jsonDecode(call.body) as Map<String, dynamic>;
    if (action == 'start') {
      starts++;
      request = body;
      status = 'waiting';
      envelope = null;
      return _json({
        'requestId': body['requestId'],
        'code': 'K7M4Q2XR9T',
        'expiresIn': 600,
      });
    }
    if (status == 'expired') return _error('sign_in_expired', 410);
    if (action == 'lookup' && lookupError != null) {
      final (code, number) = lookupError!;
      return _error(code, number);
    }
    switch (action) {
      case 'lookup':
        if (status == 'waiting') status = 'scanned';
        return _json({
          'requestId': request!['requestId'],
          'kind': request!['kind'],
          'account': request!['account'],
          'name': '客厅电视',
          'platform': 'tizen',
          'publicKey': forgedKey ?? request!['publicKey'],
          'expiresIn': 600,
        });
      case 'deliver':
        status = 'delivered';
        envelope = body['envelope'];
      case 'finish':
        status = 'received';
        envelope = null;
      case 'reject':
        status = 'rejected';
      case 'cancel':
        status = 'cancelled';
    }
    return _json({
      'status': status,
      if (action == 'claim' && envelope != null) 'envelope': envelope,
    });
  }

  /// Puts a device in the Space all of them share.
  static void join(RelaySubscription account) => account.adoptSpaceSession({
    'userId': 'space_$_spaceId',
    'identityType': 'sync-space',
    'accessToken': 'opxs_a_${'a' * 43}',
    'refreshToken': 'opxs_r_${'r' * 43}',
    'expiresIn': 86400,
  });

  /// One device, already in the Space unless [joined] is false.
  SpaceModel device({bool joined = true}) {
    final config = sqlite3.openInMemory(), db = sqlite3.openInMemory();
    ConfigurationDatabase.initialize(config);
    LibraryDatabase.initialize(db);
    final account = RelaySubscription(
      config,
      namespace: 'sync_space',
      client: MockClient(handle),
      deviceKey: () async => null,
    );
    if (joined) join(account);
    // The same transport serves the account of a device without a Space, so
    // that no test reaches the real API.
    final service = AccountSyncService(
      config,
      db,
      account: joined ? null : account,
      spaceAccount: account,
    );
    final model = SpaceModel(service);
    addTearDown(() {
      model.dispose();
      service.dispose();
      account.close();
      db.close();
      config.close();
    });
    return model;
  }
}
