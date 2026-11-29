import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/remote_access/api_contract.dart';

void main() {
  test(
    'data requests use IDs and camelCase while local queue keys stay intact',
    () {
      final local = <String, dynamic>{
        'mutation_id': 'm',
        'source_uid': 's',
        'item_id': 'movie.mkv',
        'duration_ms': 120,
        'patch': {
          'scan_roots': ['Movies'],
        },
      };
      expect(ApiContract.request(local, '/v1/data/resources/register'), {
        'mutationId': 'm',
        'sourceId': 's',
        'itemId': 'movie.mkv',
        'durationMs': 120,
        'patch': {
          'scanRoots': ['Movies'],
        },
      });
      expect(local['source_uid'], 's');
    },
  );
  test('space identity and linked email identity remain independent', () {
    final result = ApiContract.response({
      'spaceId': 'space_a',
      'accountId': 'account_a',
      'identityType': 'space',
      'sessionId': 'session_a',
    }, '/v1/spaces/current');
    expect(result['userId'], 'space_a');
    expect(result['accountId'], 'account_a');
    expect(result['session_id'], 'session_a');
    expect(
      ApiContract.request({
        'space_id': 'space_a',
        'recovery_secret': 'secret',
      }, '/v1/spaces/recover'),
      {'spaceId': 'space_a', 'recoverySecret': 'secret'},
    );
  });
  test(
    'email and remote-access accountId do not rewrite device or expiry fields',
    () {
      expect(
        ApiContract.response({
          'accountId': 'a',
          'deviceId': 'd',
          'expiresAt': 'later',
        }, '/v1/remote-access/app/config'),
        {'userId': 'a', 'deviceId': 'd', 'expiresAt': 'later'},
      );
      expect(
        ApiContract.request({
          'installId': 'i',
        }, '/v1/remote-access/app/devices'),
        {'installId': 'i'},
      );
    },
  );
  test(
    'incremental snapshots are converted recursively for the local cache',
    () {
      expect(
        ApiContract.response({
          'hasMore': false,
          'items': [
            {
              'kind': 'resource',
              'id': 'r',
              'data': {
                'resourceId': 'r',
                'sourceId': 's',
                'mediaId': 'm',
                'version': 3,
              },
            },
          ],
        }, '/v1/data/changes'),
        {
          'has_more': false,
          'items': [
            {
              'kind': 'resource',
              'id': 'r',
              'data': {
                'resource_uid': 'r',
                'source_uid': 's',
                'media_uid': 'm',
                'version': 3,
              },
            },
          ],
        },
      );
    },
  );
}
