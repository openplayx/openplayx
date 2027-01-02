/// Public HTTP routes. Durable outbox operation paths remain local identifiers.
abstract final class SyncRoutes {
  static String data(String path) {
    if (path.startsWith('/devices') || path.startsWith('/watch-groups')) {
      return '/v1/spaces$path';
    }
    if (path.startsWith('/playback/') &&
        path != '/playback/clear' &&
        !path.startsWith('/playback/resources/')) {
      path = '/playback/resources/${path.substring('/playback/'.length)}';
    }
    return '/v1/data$path';
  }

  static const _space = {
    '/password': '/password',
    '/password/lookup': '/password/lookup',
    '/password/recover': '/password/recover',
    '/create': '/create',
    '/recover': '/recover',
    '/refresh': '/sessions/refresh',
    '/me': '/sessions/current',
    '/logout': '/sessions/logout',
    '/recovery/rotate': '/recovery/rotate',
    '/keys/establish': '/keys/establish',
  };
  static String space(String path) {
    if (path.startsWith('/pairings/') ||
        path == '/sign-ins' ||
        path.startsWith('/sign-ins/')) {
      return '/v1/spaces/devices$path';
    }
    final route = _space[path];
    if (route == null) throw ArgumentError('Unsupported space route');
    return '/v1/spaces$route';
  }
}
