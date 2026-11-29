import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/sync/sync_routes.dart';

void main() {
  test('data wire paths preserve encoded document IDs, queries and resource IDs', () {
    expect(
      SyncRoutes.data('/configs/subtitle%3Adefault'),
      '/v1/data/configs/subtitle%3Adefault',
    );
    expect(SyncRoutes.data('/sources?limit=10'), '/v1/data/sources?limit=10');
    expect(SyncRoutes.data('/resources/batch'), '/v1/data/resources/batch');
    expect(
      SyncRoutes.data('/playback/resource-id/history?limit=100&cursor=a%2Fb'),
      '/v1/data/playback/resources/resource-id/history?limit=100&cursor=a%2Fb',
    );
    expect(
      SyncRoutes.data('/playback/resources/resource-id/report'),
      '/v1/data/playback/resources/resource-id/report',
    );
    expect(SyncRoutes.data('/devices/register'), '/v1/spaces/devices/register');
    expect(SyncRoutes.data('/changes?cursor=12'), '/v1/data/changes?cursor=12');
  });
  test('identity and pairing use separate groups under one sync prefix', () {
    expect(SyncRoutes.space('/create'), '/v1/spaces/create');
    expect(SyncRoutes.space('/recover'), '/v1/spaces/recover');
    expect(SyncRoutes.space('/me'), '/v1/spaces/sessions/current');
    expect(SyncRoutes.space('/refresh'), '/v1/spaces/sessions/refresh');
    expect(SyncRoutes.space('/logout'), '/v1/spaces/sessions/logout');
    expect(SyncRoutes.space('/recovery/rotate'), '/v1/spaces/recovery/rotate');
    expect(
      SyncRoutes.space('/pairings/approve'),
      '/v1/spaces/devices/pairings/approve',
    );
    expect(() => SyncRoutes.space('/unsupported'), throwsArgumentError);
  });
}
