/// Public HTTP names only. Persisted outbox paths retain their original form
/// so upgrades never change the meaning or identity of an already queued write.
abstract final class SyncRoutes {
  static String data(String path) {
    if (path.startsWith('/configs/')) {
      path = '/settings/${path.substring('/configs/'.length)}';
    } else if (RegExp(r'^/(sources|media|resources)(/|\?|$)').hasMatch(path)) {
      path = '/catalog$path';
    } else if (path.startsWith('/playback/') &&
        !path.startsWith('/playback/resources/')) {
      path = '/playback/resources/${path.substring('/playback/'.length)}';
    }
    return '/v1/sync$path';
  }

  static const _space = {
    '/create': '/identity/spaces/create',
    '/recover': '/identity/spaces/recover',
    '/refresh': '/identity/sessions/refresh',
    '/me': '/identity/sessions/current',
    '/logout': '/identity/sessions/logout',
    '/recovery/rotate': '/identity/recovery/rotate',
  };
  static String space(String path) {
    if (path.startsWith('/pairings/')) return '/v1/sync/devices$path';
    final route = _space[path];
    if (route == null) throw ArgumentError('Unsupported sync identity route');
    return '/v1/sync$route';
  }
}
