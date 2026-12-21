import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../../core/capabilities/source_capability.dart';
import 'source_config.dart';
import '../remote_access/remote_transport.dart';
import '../../l10n/l10n.dart';

class JellyfinSession {
  const JellyfinSession(this.userId, this.token);
  final String userId;
  final String token;
}

class PlexPin {
  const PlexPin(this.id, this.code, this.expiresAt, this.loginUri);
  final int id;
  final String code;
  final DateTime expiresAt;
  final Uri loginUri;
}

class PlexServer {
  const PlexServer({
    required this.id,
    required this.name,
    required this.token,
    required this.connections,
  });
  final String id;
  final String name;
  final String token;
  final List<Uri> connections;
}

/// Host-only account flow. Passwords and the Plex account token stay in memory;
/// only the selected server's session token is passed to the credential broker.
class SourceSignIn {
  SourceSignIn({Uri? plexApi, Uri? plexResources})
    : _plexApi = plexApi ?? Uri.parse('https://plex.tv/api/v2/'),
      _plexResources =
          plexResources ??
          Uri.parse('https://clients.plex.tv/api/v2/resources');
  final Uri _plexApi;
  final Uri _plexResources;
  final _client = HttpClient()..connectionTimeout = const Duration(seconds: 15);
  Map<String, String> _plexHeaders(String id) => {
    'Accept': 'application/json',
    'X-Plex-Product': 'OpenPlayX',
    'X-Plex-Version': '1',
    'X-Plex-Client-Identifier': 'openplayx-$id',
  };
  Future<Object?> _json(
    Uri uri, {
    String method = 'GET',
    HttpClient? client,
    Map<String, String> headers = const {},
    Object? body,
  }) async {
    try {
      final request = await (client ?? _client).openUrl(method, uri);
      request.followRedirects = false;
      headers.forEach(request.headers.set);
      if (body != null) {
        // Plain application/json with an explicit length: Emby parses neither
        // the charset variant nor a chunked request body.
        final bytes = utf8.encode(jsonEncode(body));
        request.headers.set(HttpHeaders.contentTypeHeader, 'application/json');
        request.contentLength = bytes.length;
        request.add(bytes);
      }
      final response = await request.close().timeout(
        const Duration(seconds: 15),
        onTimeout: () {
          request.abort();
          throw TimeoutException('sign-in');
        },
      );
      if (response.statusCode < 200 || response.statusCode >= 300) {
        await response.drain<void>();
        throw PluginException(
          switch (response.statusCode) {
            401 => 'authRequired',
            403 => 'permissionDenied',
            404 => 'notFound',
            _ => 'networkUnavailable',
          },
          switch (response.statusCode) {
            401 => appStrings.errSignInFailed,
            403 => appStrings.errPathDenied,
            _ when response.isRedirect => appStrings.errAddressRedirected,
            _ => appStrings.errCannotConnectService,
          },
        );
      }
      final content = await utf8.decoder
          .bind(response)
          .timeout(const Duration(seconds: 15))
          .join();
      return content.isEmpty ? null : jsonDecode(content);
    } on PluginException {
      rethrow;
    } on TimeoutException {
      throw PluginException('timeout', appStrings.errConnectTimeout);
    } catch (_) {
      throw PluginException(
        'networkUnavailable',
        appStrings.errCannotConnectService,
      );
    }
  }

  Future<JellyfinSession> jellyfin(SourceConfig config, String password) async {
    if (config.remoteAccess == null) return _authenticate(config, password);
    final lease = await RemoteTransport.acquire(config);
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 15);
    lease.configure(client);
    try {
      return await _authenticate(
        config,
        password,
        client: client,
        address: lease.address,
      );
    } finally {
      client.close(force: true);
      lease.close();
    }
  }

  Future<JellyfinSession> _authenticate(
    SourceConfig config,
    String password, {
    HttpClient? client,
    Uri? address,
  }) async {
    if (config.username.trim().isEmpty) {
      throw PluginException(
        'invalidInput',
        appStrings.errKindUsernameRequired(config.kind.label),
      );
    }
    final base = Uri.parse(
      '${(address?.toString() ?? config.address).replaceFirst(RegExp(r'/+$'), '')}/',
    );
    final data = await _json(
      base.resolve('Users/AuthenticateByName'),
      client: client,
      method: 'POST',
      headers: {
        'Authorization':
            'MediaBrowser Client="OpenPlayX", Device="OpenPlayX", DeviceId="${config.id}", Version="1"',
        'X-Emby-Authorization':
            'MediaBrowser Client="OpenPlayX", Device="OpenPlayX", DeviceId="${config.id}", Version="1"',
      },
      body: {'Username': config.username, 'Pw': password},
    ) as Map<String, dynamic>;
    final id = (data['User'] as Map?)?['Id'];
    final token = data['AccessToken'];
    if (id is! String || id.isEmpty || token is! String || token.isEmpty) {
      throw PluginException('authRequired', appStrings.errNoValidSignIn);
    }
    return JellyfinSession(id, token);
  }

  Future<PlexPin> startPlex(String instanceId) async {
    final data = await _json(
      _plexApi.resolve('pins').replace(queryParameters: {'strong': 'true'}),
      method: 'POST',
      headers: _plexHeaders(instanceId),
    ) as Map<String, dynamic>;
    final expires =
        DateTime.tryParse('${data['expiresAt']}') ??
        DateTime.now().add(Duration(seconds: data['expiresIn'] as int? ?? 300));
    final query = Uri(
      queryParameters: {
        'clientID': 'openplayx-$instanceId',
        'code': data['code'] as String,
        'context[device][product]': 'OpenPlayX',
      },
    ).query;
    return PlexPin(
      data['id'] as int,
      data['code'] as String,
      expires,
      Uri.parse('https://app.plex.tv/auth#?$query'),
    );
  }

  Future<String?> pollPlex(String instanceId, PlexPin pin) async {
    if (!pin.expiresAt.isAfter(DateTime.now())) {
      throw PluginException('authRequired', appStrings.errPlexSessionExpired);
    }
    final data = await _json(
      _plexApi.resolve('pins/${pin.id}'),
      headers: _plexHeaders(instanceId),
    ) as Map<String, dynamic>;
    final token = data['authToken'];
    return token is String && token.isNotEmpty ? token : null;
  }

  /// Fetches the signed-in Plex account label (`username`, `title`, or `email`),
  /// returning null gracefully if the endpoint is unavailable.
  Future<String?> plexUser(String instanceId, String accountToken) async {
    try {
      final data = await _json(
        _plexApi.resolve('user'),
        headers: {..._plexHeaders(instanceId), 'X-Plex-Token': accountToken},
      );
      if (data is! Map<String, dynamic>) return null;
      for (final key in const ['username', 'title', 'email']) {
        final value = (data[key] as String?)?.trim();
        if (value != null && value.isNotEmpty) return value;
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  Future<List<PlexServer>> plexServers(
    String instanceId,
    String accountToken,
  ) async {
    final data = await _json(
      _plexResources.replace(
        queryParameters: {
          'includeHttps': '1',
          'includeRelay': '1',
          'includeIPv6': '1',
        },
      ),
      headers: {..._plexHeaders(instanceId), 'X-Plex-Token': accountToken},
    ) as List;
    final servers = <PlexServer>[];
    for (final item in data.cast<Map<String, dynamic>>()) {
      if (!'${item['provides']}'.split(',').contains('server') ||
          item['accessToken'] is! String) {
        continue;
      }
      final connections = (item['connections'] as List? ?? [])
          .cast<Map<String, dynamic>>()
          .toList();
      int priority(Map<String, dynamic> c) =>
          (c['relay'] == true ? 4 : 0) +
          (c['local'] == true ? 0 : 2) +
          (c['protocol'] == 'https' ? 0 : 1);
      connections.sort((a, b) => priority(a).compareTo(priority(b)));
      final urls = connections
          .map((c) => Uri.tryParse('${c['uri']}'))
          .whereType<Uri>()
          .where(
            (u) =>
                ['http', 'https'].contains(u.scheme) &&
                u.host.isNotEmpty &&
                u.userInfo.isEmpty &&
                !u.hasQuery &&
                !u.hasFragment,
          )
          .toList();
      if (urls.isNotEmpty) {
        servers.add(
          PlexServer(
            id: '${item['clientIdentifier']}',
            name: item['name'] as String? ?? 'Plex',
            token: item['accessToken'] as String,
            connections: List.unmodifiable(urls),
          ),
        );
      }
    }
    return servers;
  }

  Future<Uri> connectPlex(String instanceId, PlexServer server) async {
    for (final base in server.connections.take(8)) {
      try {
        final request = await _client
            .getUrl(
              base.replace(
                path: '${base.path.replaceFirst(RegExp(r'/+$'), '')}/identity',
              ),
            )
            .timeout(const Duration(seconds: 3));
        request.followRedirects = false;
        ({
          ..._plexHeaders(instanceId),
          'X-Plex-Token': server.token,
        }).forEach(request.headers.set);
        final response = await request.close().timeout(
          const Duration(seconds: 3),
          onTimeout: () {
            request.abort();
            throw TimeoutException('Plex server');
          },
        );
        final success = response.statusCode == 200;
        await response.drain<void>().timeout(const Duration(seconds: 3));
        if (success) return base;
      } catch (_) {
        /* Try the next connection for this explicitly chosen server. */
      }
    }
    throw PluginException(
      'networkUnavailable',
      appStrings.errPlexServerUnreachable,
    );
  }

  void close() => _client.close(force: true);
}
