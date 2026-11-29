import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/sync/sync_routes.dart';

void main() {
  test('data wire paths preserve encoded document IDs, queries and resource IDs', () {
    expect(
      SyncRoutes.data('/configs/subtitle%3Adefault'),
      '/v1/sync/settings/subtitle%3Adefault',
    );
    expect(
      SyncRoutes.data('/sources?limit=10'),
      '/v1/sync/catalog/sources?limit=10',
    );
    expect(
      SyncRoutes.data('/resources/batch'),
      '/v1/sync/catalog/resources/batch',
    );
    expect(
      SyncRoutes.data('/playback/resource-id/history?limit=100&cursor=a%2Fb'),
      '/v1/sync/playback/resources/resource-id/history?limit=100&cursor=a%2Fb',
    );
    expect(
      SyncRoutes.data('/playback/resources/resource-id/report'),
      '/v1/sync/playback/resources/resource-id/report',
    );
    expect(SyncRoutes.data('/devices/register'), '/v1/sync/devices/register');
    expect(SyncRoutes.data('/changes?cursor=12'), '/v1/sync/changes?cursor=12');
  });
  test('identity and pairing use separate groups under one sync prefix', () {
    expect(SyncRoutes.space('/create'), '/v1/sync/identity/spaces/create');
    expect(SyncRoutes.space('/recover'), '/v1/sync/identity/spaces/recover');
    expect(SyncRoutes.space('/me'), '/v1/sync/identity/sessions/current');
    expect(SyncRoutes.space('/refresh'), '/v1/sync/identity/sessions/refresh');
    expect(SyncRoutes.space('/logout'), '/v1/sync/identity/sessions/logout');
    expect(
      SyncRoutes.space('/recovery/rotate'),
      '/v1/sync/identity/recovery/rotate',
    );
    expect(
      SyncRoutes.space('/pairings/approve'),
      '/v1/sync/devices/pairings/approve',
    );
    expect(() => SyncRoutes.space('/unsupported'), throwsArgumentError);
  });
}
