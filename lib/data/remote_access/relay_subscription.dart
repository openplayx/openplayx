import 'api_contract.dart';

import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:crypto/crypto.dart' show sha256;

import '../configuration/configuration_database.dart';
import '../configuration/server_environment.dart';
import '../sync/sync_routes.dart';
import '../updates/app_update_installation.dart';

import 'package:sqlite3/sqlite3.dart';

import '../../l10n/l10n.dart';
import 'remote_config.dart';
import 'discovered_source.dart';
import 'connector_binding.dart';
import '../sync/device_descriptor.dart';
import '../sync/device_identity.dart';

class RelayApiException implements Exception {
  const RelayApiException(this.code, this.status);
  final String code;
  final int status;
  @override
  String toString() => code == 'relay_quota_exhausted'
      ? appStrings.billingQuotaExhausted
      : appStrings.remotePlatformRequestFailed(code);
}

/// Only the fixed first-party API receives account credentials. Redirects are
/// never followed. Session preparation is serialized to prevent concurrent
/// refresh-token reuse; independent sync requests may use the captured token.
class RelaySubscription {
  RelaySubscription(
    this.db, {
    http.Client? client,
    this.namespace = 'relay_account',
    Future<String?> Function()? deviceKey,
  }) : _client = client ?? http.Client(),
       _deviceKey = deviceKey ?? DeviceIdentity.current;
  final Database db;
  final String namespace;
  final http.Client _client;
  final Future<String?> Function() _deviceKey;
  Map<String, dynamic>? _session;
  // All product clients in this isolate share the refresh queue.
  static Future<void>? _tail;
  static final _identityChanges = StreamController<void>.broadcast();
  static Stream<void> get identityChanges => _identityChanges.stream;
  static Uri get _origin => ServerEnvironment.origin;
  String? get userId => _session?['userId'] as String?;
  String? get syncSpaceId =>
      (_session?['spaceId'] ?? _session?['syncSpaceId']) as String?;
  bool _matchesIdentity(String expected) =>
      userId == expected || syncSpaceId == expected;
  void rememberSyncSpace(
    String spaceId, {
    required String expectedAccount,
    bool activate = false,
  }) {
    load();
    if (!_matchesIdentity(expectedAccount) || !spaceId.startsWith('space_')) {
      throw StateError('account_changed');
    }
    _session!['syncSpaceId'] = spaceId;
    if (activate && namespace != 'sync_space') {
      ConfigurationDatabase.writeSetting(
        db,
        'remote_access',
        'identity',
        'email_space',
      );
    }
    _save();
  }

  /// The email proof is sent only to the fixed first-party space endpoint.
  Future<Map<String, dynamic>> linkSpaceAccount(
    RelaySubscription space, {
    required String expectedSpace,
  }) async {
    final token = await _serial(() => _accountToken(null));
    return space.requestAccount(
      '/v1/spaces/accounts/link',
      method: 'POST',
      expectedAccount: expectedSpace,
      body: {'account_access_token': token},
    );
  }

  String? get email => _session?['email'] as String?;
  String? get displayName => _session?['displayName'] as String?;
  bool get signedIn => _session != null;
  void load() {
    final saved = ConfigurationDatabase.readSetting(db, namespace, 'session');
    _session = null;
    if (saved is Map &&
        saved['accessToken'] is String &&
        saved['refreshToken'] is String) {
      _session = Map<String, dynamic>.from(saved);
      if (namespace != 'sync_space' &&
          _session!['syncSpaceId'] == null &&
          userId != null) {
        final space = ConfigurationDatabase.readSetting(
          db,
          'sync_space_migrations',
          userId!,
        );
        if (space is String) _session!['syncSpaceId'] = space;
      }
    }
  }

  void _save() {
    final previous = ConfigurationDatabase.readSetting(
      db,
      namespace,
      'session',
    );
    ConfigurationDatabase.writeSetting(db, namespace, 'session', _session);
    if (namespace == 'sync_space' && _session != null) {
      ConfigurationDatabase.writeSetting(
        db,
        'remote_access',
        'identity',
        'space',
      );
    }
    if ((previous is Map
            ? (previous['spaceId'] ??
                  previous['syncSpaceId'] ??
                  previous['userId'])
            : null) !=
        (syncSpaceId ?? userId)) {
      _identityChanges.add(null);
    }
  }

  Future<T> _serial<T>(Future<T> Function() run) async {
    final previous = _tail;
    final done = Completer<void>();
    _tail = done.future;
    if (previous != null) await previous;
    try {
      return await run();
    } finally {
      done.complete();
      if (identical(_tail, done.future)) _tail = null;
    }
  }

  Future<Map<String, dynamic>> _request(
    String path, {
    String method = 'GET',
    Map<String, dynamic>? body,
    String? token,
    Map<String, String>? headers,
  }) async {
    final request = http.Request(method, _origin.resolve(path))
      ..followRedirects = false;
    request.headers['Accept'] = 'application/json';
    if (headers != null) request.headers.addAll(headers);
    if (kReleaseMode &&
        (path.startsWith('/v1/data/') || path.startsWith('/v1/spaces/'))) {
      final installed = await AppUpdateInstallation.installed();
      if (installed != null) request.headers.addAll(installed.headers);
    }
    if (token != null) request.headers['Authorization'] = 'Bearer $token';
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(ApiContract.request(body, path));
    }
    final response = await _client
        .send(request)
        .timeout(const Duration(seconds: 20));
    final bytes = <int>[];
    await for (final chunk in response.stream.timeout(
      const Duration(seconds: 20),
    )) {
      bytes.addAll(chunk);
      if (bytes.length > 1024 * 1024) {
        throw const FormatException('Relay response too large');
      }
    }
    final Object? data;
    try {
      data = jsonDecode(utf8.decode(bytes));
    } catch (_) {
      throw RelayApiException('invalid_response', response.statusCode);
    }
    if (response.statusCode < 200 ||
        response.statusCode >= 300 ||
        data is! Map<String, dynamic>) {
      final error = data is Map ? data['error'] : null;
      final code = error is Map && error['code'] is String
          ? error['code'] as String
          : 'request_failed';
      throw RelayApiException(
        RegExp(r'^[a-z0-9_]{1,80}$').hasMatch(code) ? code : 'request_failed',
        response.statusCode,
      );
    }
    return ApiContract.response(data, path);
  }

  /// Only anonymous sync bootstrap endpoints may be called without a session.
  Future<Map<String, dynamic>> requestSpacePublic(
    String path,
    Map<String, dynamic> body,
  ) {
    if (namespace != 'sync_space' ||
        !const [
          '/create',
          '/recover',
          '/password/lookup',
          '/password/recover',
          '/pairings/start',
          '/pairings/claim',
          '/pairings/cancel',
        ].contains(path)) {
      throw ArgumentError('Unsupported sync space route');
    }
    return _serial(
      () => _request(SyncRoutes.space(path), method: 'POST', body: body),
    );
  }

  /// The cloud drives a phone can sign in to for a television. Needs no
  /// session; an API without this feature answers 404.
  Future<Map<String, dynamic>> requestSignInKinds() =>
      _request(SyncRoutes.space('/sign-ins'));

  void adoptSpaceSession(Map<String, dynamic> value) {
    if (namespace != 'sync_space' ||
        value['identityType'] != 'sync-space' ||
        value['userId'] is! String ||
        !(value['userId'] as String).startsWith('space_') ||
        value['accessToken'] is! String ||
        !(value['accessToken'] as String).startsWith('opxs_a_') ||
        value['refreshToken'] is! String ||
        !(value['refreshToken'] as String).startsWith('opxs_r_')) {
      throw const FormatException('Invalid sync space session');
    }
    _session = {
      ...value,
      'expiresAt': DateTime.now()
          .add(Duration(seconds: value['expiresIn'] as int))
          .toIso8601String(),
    };
    _save();
  }

  Future<void> requestRegistration(String email) => _serial(() async {
    await _request(
      '/v1/auth/registrations/request',
      method: 'POST',
      body: {'email': email.trim()},
    );
  });

  /// Proves the email with the emailed 6-digit code and sets the password.
  /// The account still needs a separate sign-in afterwards.
  Future<void> completeRegistration(
    String email,
    String code,
    String password,
  ) => _serial(() async {
    await _request(
      '/v1/auth/registrations/complete',
      method: 'POST',
      body: {'email': email.trim(), 'code': code.trim(), 'password': password},
    );
  });

  Future<void> login(String email, String password) => _serial(() async {
    // Keep the previous session until a new login succeeds.
    final tokens = await _request(
      '/v1/auth/sessions/login',
      method: 'POST',
      body: {'email': email.trim(), 'password': password, 'clientType': 'app'},
    );
    await _adopt(tokens, email.trim());
  });

  /// Google/Apple sign-in. The API verifies the provider ID token and only
  /// accepts a provider-verified email; the account email comes from the API.
  Future<void> loginWithProvider(
    String provider,
    String idToken, {
    String? nonce,
    String? displayName,
  }) => _serial(() async {
    final tokens = await _request(
      '/v1/auth/sessions/oauth',
      method: 'POST',
      body: {
        'provider': provider,
        'idToken': idToken,
        'clientType': 'app',
        if (nonce != null) 'nonce': nonce,
        if (displayName != null) 'displayName': displayName,
      },
    );
    await _adopt(tokens, null);
  });

  Future<void> _adopt(Map<String, dynamic> tokens, String? email) async {
    final profile = await _request(
      '/v1/auth/accounts/current',
      token: tokens['accessToken'] as String,
    );
    final displayName = (profile['displayName'] as String?)?.trim();
    _session = {
      ...tokens,
      'userId': profile['userId'],
      'email': email ?? profile['email'] as String?,
      if (displayName != null && displayName.isNotEmpty)
        'displayName': displayName,
      'expiresAt': DateTime.now()
          .add(Duration(seconds: tokens['expiresIn'] as int))
          .toIso8601String(),
    };
    _save();
  }

  Future<Map<String, dynamic>> _authenticated(
    String path, {
    String method = 'GET',
    Map<String, dynamic>? body,
    Map<String, String>? headers,
    String? expectedAccount,
  }) async {
    final token = await _accountToken(expectedAccount);
    return _request(
      path,
      method: method,
      body: body,
      headers: headers,
      token: token,
    );
  }

  Future<String> _accountToken(String? expectedAccount) async {
    // Other windows/services can replace or clear the persisted account.
    load();
    if (_session == null) throw const RelayApiException('login_required', 401);
    if (expectedAccount != null && !_matchesIdentity(expectedAccount)) {
      throw StateError('account_changed');
    }
    if (!_freshSession) {
      await _refreshSession(expectedAccount);
    }
    if (expectedAccount != null) {
      load();
      if (!_matchesIdentity(expectedAccount))
        throw StateError('account_changed');
    }
    return _session!['accessToken'] as String;
  }

  bool get _freshSession =>
      DateTime.tryParse(_session?['expiresAt'] as String? ?? '')
          ?.isAfter(DateTime.now().add(const Duration(seconds: 30))) ==
      true;
  final String _refreshOwner =
      '${DateTime.now().microsecondsSinceEpoch}-${Random.secure().nextInt(1 << 32)}';
  T _refreshTransaction<T>(T Function() run) {
    db.execute('BEGIN IMMEDIATE');
    try {
      final result = run();
      db.execute('COMMIT');
      return result;
    } catch (_) {
      db.execute('ROLLBACK');
      rethrow;
    }
  }

  Future<void> _refreshSession(String? expectedAccount) async {
    for (var attempt = 0; attempt < 225; attempt++) {
      load();
      if (_session == null) {
        throw const RelayApiException('login_required', 401);
      }
      if (expectedAccount != null && !_matchesIdentity(expectedAccount)) {
        throw StateError('account_changed');
      }
      if (_freshSession) return;
      final originalRefresh = _session!['refreshToken'] as String;
      final fingerprint = sha256
          .convert(utf8.encode(originalRefresh))
          .toString();
      final claimed = _refreshTransaction(() {
        final lease = ConfigurationDatabase.readSetting(
          db,
          'account_transport',
          'refresh_lease',
        );
        if (lease is Map &&
            lease['session'] == fingerprint &&
            lease['owner'] != _refreshOwner &&
            (lease['until'] as int) > DateTime.now().millisecondsSinceEpoch) {
          return false;
        }
        ConfigurationDatabase.writeSetting(
          db,
          'account_transport',
          'refresh_lease',
          {
            'owner': _refreshOwner,
            'session': fingerprint,
            'until': DateTime.now().millisecondsSinceEpoch + 45000,
          },
        );
        return true;
      });
      if (!claimed) {
        await Future<void>.delayed(const Duration(milliseconds: 200));
        continue;
      }
      try {
        // Re-check after acquiring the lease: another engine may have refreshed
        // between our first read and this short SQLite transaction.
        load();
        if (expectedAccount != null && !_matchesIdentity(expectedAccount)) {
          throw StateError('account_changed');
        }
        if (_freshSession) return;
        if (_session?['refreshToken'] != originalRefresh) continue;
        final tokens = await _request(
          namespace == 'sync_space'
              ? SyncRoutes.space('/refresh')
              : '/v1/auth/sessions/refresh',
          method: 'POST',
          body: {'refreshToken': originalRefresh},
        );
        final persisted = ConfigurationDatabase.readSetting(
          db,
          namespace,
          'session',
        );
        if (persisted is! Map || persisted['refreshToken'] != originalRefresh) {
          throw StateError('account_changed');
        }
        _session = {
          ...tokens,
          if (syncSpaceId != null) 'syncSpaceId': syncSpaceId,
          'email': email,
          if (displayName != null) 'displayName': displayName,
          if (userId != null) 'userId': userId,
          'expiresAt': DateTime.now()
              .add(Duration(seconds: tokens['expiresIn'] as int))
              .toIso8601String(),
        };
        _save();
        return;
      } on RelayApiException catch (e) {
        final persisted = ConfigurationDatabase.readSetting(
          db,
          namespace,
          'session',
        );
        if (e.status == 401 &&
            persisted is Map &&
            persisted['refreshToken'] == originalRefresh) {
          _session = null;
          _save();
        }
        rethrow;
      } finally {
        _refreshTransaction(() {
          final lease = ConfigurationDatabase.readSetting(
            db,
            'account_transport',
            'refresh_lease',
          );
          if (lease is Map && lease['owner'] == _refreshOwner) {
            ConfigurationDatabase.writeSetting(
              db,
              'account_transport',
              'refresh_lease',
              null,
            );
          }
        });
      }
    }
    throw const RelayApiException('account_refresh_busy', 503);
  }

  /// Shared first-party account transport, independent of Relay enrollment.
  Future<Map<String, dynamic>> requestAccount(
    String path, {
    String method = 'GET',
    Map<String, dynamic>? body,
    String? expectedAccount,
  }) async {
    if (namespace == 'sync_space' && path == '/v1/auth/accounts/current') {
      path = SyncRoutes.space('/me');
    }
    if (!((path.startsWith('/v1/spaces/') || path.startsWith('/v1/data/')) ||
        path == '/v1/auth/accounts/current')) {
      throw ArgumentError('Unsupported account route');
    }
    if ((path.startsWith('/v1/spaces/') || path.startsWith('/v1/data/')) &&
        path != SyncRoutes.space('/me')) {
      final token = await _serial(() => _accountToken(expectedAccount));
      final value = await _request(
        path,
        method: method,
        body: body,
        token: token,
      );
      if (expectedAccount != null) {
        load();
        if (!_matchesIdentity(expectedAccount))
          throw StateError('account_changed');
      }
      return value;
    }
    return _serial(() async {
      final value = await _authenticated(
        path,
        method: method,
        body: body,
        expectedAccount: expectedAccount,
      );
      if ((path == '/v1/auth/accounts/current' ||
              path == SyncRoutes.space('/me')) &&
          _session != null) {
        final persisted = ConfigurationDatabase.readSetting(
          db,
          namespace,
          'session',
        );
        if (persisted is! Map ||
            persisted['refreshToken'] != _session!['refreshToken']) {
          throw StateError('account_changed');
        }
        _session!['userId'] = value['userId'];
        _save();
      }
      return value;
    });
  }

  /// URL and a fresh access token for the Space change-hint socket
  /// (`GET /v1/data/events` upgraded to a WebSocket).
  Future<({Uri url, String token})> eventChannel(String expectedAccount) async {
    final token = await _serial(() => _accountToken(expectedAccount));
    final url = _origin.resolve(SyncRoutes.data('/events'));
    return (
      url: url.replace(scheme: url.scheme == 'https' ? 'wss' : 'ws'),
      token: token,
    );
  }

  Future<Map<String, dynamic>> connectorBinding(
    String code, {
    required String expectedSpace,
    bool approve = false,
    Map<String, dynamic>? keyEnvelope,
  }) => _serial(() async {
    final value = await _authenticated(
      '/v1/remote-access/account/connector-bindings/${approve ? 'approve' : 'lookup'}',
      method: 'POST',
      body: {
        'userCode': ConnectorBindingCode.parse(code),
        if (approve && keyEnvelope != null) 'keyEnvelope': keyEnvelope,
      },
      expectedAccount: expectedSpace,
    );
    load();
    if (!_matchesIdentity(expectedSpace)) throw StateError('account_changed');
    return value;
  });

  /// Connectors or media services bound to the current space, all pages.
  Future<List<Map<String, dynamic>>> spaceResources(
    String kind, {
    required String expectedSpace,
  }) => _serial(() async {
    if (kind != 'connectors' && kind != 'services') {
      throw ArgumentError.value(kind, 'kind');
    }
    final items = <Map<String, dynamic>>[];
    String? cursor;
    do {
      final value = await _authenticated(
        '/v1/remote-access/account/$kind'
        '${cursor == null ? '' : '?cursor=${Uri.encodeQueryComponent(cursor)}'}',
        expectedAccount: expectedSpace,
      );
      items.addAll(
        (value['items'] as List? ?? []).map(
          (v) => Map<String, dynamic>.from(v as Map),
        ),
      );
      cursor = value['nextCursor'] as String?;
    } while (cursor != null && items.length < 1000);
    load();
    if (!_matchesIdentity(expectedSpace)) throw StateError('account_changed');
    return items;
  });

  Future<Map<String, dynamic>> playbackSession(
    String spaceId,
    Map<String, dynamic> body, {
    String? sessionId,
  }) => _serial(
    () => _authenticated(
      '/v1/remote-access/app/playback-sessions${sessionId == null ? '' : '/$sessionId'}',
      method: 'POST',
      body: body,
      expectedAccount: spaceId,
    ),
  );
  Future<Map<String, dynamic>> requestBilling(
    String path, {
    String method = 'GET',
    Map<String, dynamic>? body,
    String? expectedSpace,
  }) {
    if (!['/me', '/intents', '/checkout', '/portal', '/verify'].contains(path))
      throw ArgumentError('Unsupported billing route');
    return _serial(() async {
      // Space sessions and email sessions are persisted separately. Linking
      // an existing Space can leave older email sessions without this cache.
      // Resolve through the authenticated server before applying the guard;
      // the selected Space itself is never evidence of the payer's ownership.
      load();
      if (expectedSpace != null && syncSpaceId != expectedSpace) {
        final payer = userId;
        if (!signedIn || payer == null) {
          throw const RelayApiException('login_required', 401);
        }
        final profile = await _authenticated(
          '/v1/spaces/current',
          expectedAccount: payer,
        );
        if (profile['spaceId'] != expectedSpace) {
          throw const RelayApiException('billing_space_mismatch', 403);
        }
        rememberSyncSpace(expectedSpace, expectedAccount: payer);
      }
      return _authenticated(
        '/v1/billing$path',
        method: method,
        body: body,
        expectedAccount: expectedSpace,
      );
    });
  }

  Future<Map<String, dynamic>> relayEntitlements() =>
      _serial(() => _authenticated('/v1/remote-access/app/entitlements'));

  Future<RelayDeviceProfile> fetchProfile() => _serial(() async {
    load();
    if (syncSpaceId == null)
      throw const RelayApiException('space_required', 403);
    try {
      Map<String, dynamic> data;
      try {
        data = await _authenticated('/v1/remote-access/app/config');
      } on RelayApiException catch (e) {
        if (e.code != 'device_session_required' &&
            e.code != 'sync_device_required')
          rethrow;
        try {
          final registered = await _authenticated(
            '/v1/spaces/devices/register',
            method: 'POST',
            body: {
              'mutation_id': _operationId(),
              ...await deviceRegistration(),
            },
          );
          rememberDeviceRegistration(registered);
        } on RelayApiException catch (e) {
          if (e.code != 'session_already_bound') rethrow;
        }
        data = await _authenticated('/v1/remote-access/app/config');
      }
      final profile = RelayDeviceProfile.parse(data);
      final persisted = ConfigurationDatabase.readSetting(
        db,
        namespace,
        'session',
      );
      if (persisted is! Map ||
          persisted['refreshToken'] != _session?['refreshToken']) {
        throw StateError('account_changed');
      }
      load();
      if (syncSpaceId != profile.userId) {
        throw const FormatException('Relay account mismatch');
      }
      if (data['spaceId'] is String) {
        _session!['syncSpaceId'] = data['spaceId'];
      } else {
        _session!['userId'] = profile.userId;
      }
      _save();
      return profile;
    } on RelayApiException catch (e) {
      if ((e.status == 401 && e.code != 'relay_device_revoked') ||
          e.code == 'account_inactive') {
        final persisted = ConfigurationDatabase.readSetting(
          db,
          namespace,
          'session',
        );
        if (persisted is Map &&
            persisted['refreshToken'] == _session?['refreshToken']) {
          _session = null;
          _save();
        }
      }
      rethrow;
    }
  });

  static String _operationId() => List.generate(
    16,
    (_) => Random.secure().nextInt(256).toRadixString(16).padLeft(2, '0'),
  ).join();

  /// A random ID for this App install, kept across sign-ins, so signing in
  /// again replaces this install's device instead of taking another slot.
  String get installId {
    final saved = ConfigurationDatabase.readSetting(
      db,
      namespace,
      'install_id',
    );
    if (saved is String && RegExp(r'^[A-Za-z0-9_-]{16,128}$').hasMatch(saved)) {
      return saved;
    }
    final random = Random.secure();
    final id = [
      for (var i = 0; i < 16; i++)
        random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ].join();
    ConfigurationDatabase.writeSetting(db, namespace, 'install_id', id);
    return id;
  }

  Future<Map<String, String>> deviceRegistration() async {
    final key = await _deviceKey();
    return {
      'install_id': installId,
      'device_key': ?key,
      ...(await DeviceDescriptor.current()).registration,
    };
  }

  /// Reinstall can match an older device through its persisted system key.
  /// Retain the server's original install alias too, so temporary Keychain
  /// unavailability can still use that device instead of a new local alias.
  void rememberDeviceRegistration(Map<String, dynamic> registration) {
    final id = registration['install_id'];
    if (id is String && RegExp(r'^[A-Za-z0-9_-]{16,128}$').hasMatch(id)) {
      ConfigurationDatabase.writeSetting(db, namespace, 'install_id', id);
    }
  }

  Future<void> logout() {
    final expected = userId;
    return _serial(() async {
      try {
        if (_session != null) {
          await _authenticated(
            namespace == 'sync_space'
                ? SyncRoutes.space('/logout')
                : '/v1/auth/sessions/logout',
            method: 'POST',
            body: {},
            expectedAccount: expected,
          );
        }
      } finally {
        load();
        if (userId == expected) {
          _session = null;
          _save();
        }
      }
    });
  }

  Future<void> deleteAccount() {
    final expected = userId;
    return _serial(() async {
      await _authenticated(
        '/v1/auth/accounts/current',
        method: 'DELETE',
        expectedAccount: expected,
      );
      load();
      if (userId == expected) {
        _session = null;
        _save();
      }
    });
  }

  void close() => _client.close();
}

class RelayDeviceProfile {
  RelayDeviceProfile._(
    this.data,
    this.validUntil,
    this.revision,
    this.nodes,
    this.proxies,
    this.uuid,
  );
  final Map<String, dynamic> data;
  final DateTime validUntil;
  final BigInt revision;
  final List<Map<String, dynamic>> nodes;
  final List<RemoteProxy> proxies;
  final String uuid;
  bool get valid => validUntil.isAfter(DateTime.now());
  String get userId => data['userId'] as String;
  String get deviceId => data['deviceId'] as String;
  List<DiscoveredSource> get sources => DiscoveredSource.parseCatalog(data);

  /// The Relay node the owning Connector reported (serviceStatus.readyNodeIds).
  /// Connectors choose their node; devices follow it. With services on several
  /// nodes the one carrying the most services wins (ties: node order). Null
  /// while no Connector has reported a node that is still listed.
  String? get activeNodeId {
    final status = data['serviceStatus'];
    if (status is! List) return null;
    final counts = <String, int>{
      for (final n in nodes) n['nodeId'] as String: 0,
    };
    for (final entry in status) {
      final ids = entry is Map ? entry['readyNodeIds'] : null;
      if (ids is! List) continue;
      for (final id in ids.toSet()) {
        if (id is String && counts.containsKey(id)) {
          counts[id] = counts[id]! + 1;
        }
      }
    }
    String? best;
    counts.forEach((id, count) {
      if (count > 0 && (best == null || count > counts[best]!)) best = id;
    });
    return best;
  }

  factory RelayDeviceProfile.parse(Map<String, dynamic> data) {
    final expiry = DateTime.tryParse(data['validUntil'] as String? ?? '');
    final revision = BigInt.tryParse(data['revision'] as String? ?? '');
    if (data['schemaVersion'] != 1 ||
        expiry == null ||
        expiry.isAfter(DateTime.now().add(const Duration(minutes: 31))) ||
        revision == null ||
        revision < BigInt.zero ||
        data['userId'] is! String ||
        data['deviceId'] is! String ||
        data['nodes'] is! List ||
        data['services'] is! List) {
      throw const FormatException('Invalid Relay profile');
    }
    // Validate the entire directory before replacing a previously good snapshot.
    // Older servers may omit descriptive service fields.
    if (data['sourceCatalog'] != null) DiscoveredSource.parseCatalog(data);
    final credential = data['credential'];
    if (credential is! Map ||
        credential['type'] != 'vless' ||
        credential['uuid'] is! String) {
      throw const FormatException('Invalid Relay credential');
    }
    final uuid = credential['uuid'] as String;
    final nodes = <Map<String, dynamic>>[];
    for (final n in data['nodes'] as List) {
      if (n is! Map<String, dynamic> ||
          n['status'] != 'enabled' ||
          n['nodeId'] is! String ||
          n['name'] is! String ||
          n['sortOrder'] is! int) {
        throw const FormatException('Invalid Relay node');
      }
      RemotePairing.validateOutbound({
        'type': 'vless',
        'server': n['host'],
        'server_port': n['port'],
        'uuid': uuid,
        'tls': {'enabled': true, 'server_name': n['tlsServerName']},
      });
      nodes.add(n);
    }
    // Validate the UUID even when the platform currently has no ready nodes.
    RemotePairing.validateOutbound({
      'type': 'vless',
      'server': 'relay.invalid',
      'server_port': 443,
      'uuid': uuid,
      'tls': {'enabled': true, 'server_name': 'relay.invalid'},
    });
    nodes.sort((a, b) {
      final order = (a['sortOrder'] as int).compareTo(b['sortOrder'] as int);
      return order == 0
          ? (a['nodeId'] as String).compareTo(b['nodeId'] as String)
          : order;
    });
    if (nodes.map((n) => n['nodeId']).toSet().length != nodes.length) {
      throw const FormatException('Duplicate Relay node');
    }
    final proxies = <RemoteProxy>[];
    for (final s in data['services'] as List) {
      if (s is! Map ||
          s['serviceId'] is! String ||
          s['remotePort'] is! int ||
          (s['remotePort'] as int) < 1 ||
          (s['remotePort'] as int) > 65535) {
        throw const FormatException('Invalid Relay service');
      }
      proxies.add(
        RemoteProxy(
          s['serviceId'] as String,
          s['remotePort'] as int,
          label: s['name'] is String
              ? '${s['connectorName'] ?? ''} · ${s['name']}'
              : null,
          kind: s['type'] as String?,
        ),
      );
    }
    if (proxies.map((p) => p.name).toSet().length != proxies.length) {
      throw const FormatException('Duplicate Relay service');
    }
    return RelayDeviceProfile._(data, expiry, revision, nodes, proxies, uuid);
  }
}
