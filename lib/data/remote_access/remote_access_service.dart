import 'dart:async';
import 'dart:math';

import 'package:sqlite3/sqlite3.dart';

import '../configuration/configuration_database.dart';
import '../sources/source_config.dart';
import 'remote_config.dart';
import 'remote_transport.dart';
import 'relay_subscription.dart';
import 'discovered_source.dart';
import 'relay_node_probe.dart';
import '../../l10n/l10n.dart';

/// The App's network layer, in sing-box / frp terms: one Relay entry point
/// (a sing-box [outbound] without `uuid`, plus the App user's [credential]
/// `{"uuid": ...}`) and the frpc [proxies] Home registered there.
/// Sources only name a proxy; see [SourceRemote].
class RemoteNetwork {
  const RemoteNetwork({
    this.outbound,
    this.credential,
    this.proxies = const [],
    this.probeTimeoutMs = 2000,
    this.stabilitySeconds = 30,
    this.reconnectAttempts = 2,
    this.reconnectDelayMs = 1000,
    this.allowCellular = true,
  });
  static const schemaVersion = 3;

  final Map<String, dynamic>? outbound;
  final Map<String, dynamic>? credential;
  final List<RemoteProxy> proxies;
  final int probeTimeoutMs,
      stabilitySeconds,
      reconnectAttempts,
      reconnectDelayMs;
  final bool allowCellular;

  bool get configured => outbound != null && credential != null;

  RemoteRuntimePolicy get runtimePolicy => RemoteRuntimePolicy(
    probeTimeoutMs: probeTimeoutMs,
    stabilitySeconds: stabilitySeconds,
    reconnectAttempts: reconnectAttempts,
    reconnectDelayMs: reconnectDelayMs,
    allowCellular: allowCellular,
  );

  RemoteProxy? proxy(String name) =>
      proxies.where((p) => p.name == name).firstOrNull;

  Map<String, dynamic> toJson() => {
    'schemaVersion': schemaVersion,
    if (outbound != null) 'outbound': outbound,
    if (credential != null) 'credential': credential,
    'proxies': proxies.map((p) => p.toJson()).toList(),
    'policy': {
      'probeTimeoutMs': probeTimeoutMs,
      'stabilitySeconds': stabilitySeconds,
      'reconnectAttempts': reconnectAttempts,
      'reconnectDelayMs': reconnectDelayMs,
      'allowCellular': allowCellular,
    },
  };

  factory RemoteNetwork.fromJson(Map<String, dynamic> j) {
    const keys = {
      'schemaVersion',
      'outbound',
      'credential',
      'proxies',
      'policy',
    };
    if (j['schemaVersion'] != schemaVersion ||
        j.keys.any((k) => !keys.contains(k))) {
      throw FormatException(appStrings.errRemoteConfigVersion);
    }
    final p = j['policy'] as Map<String, dynamic>;
    final network = RemoteNetwork(
      outbound: j['outbound'] as Map<String, dynamic>?,
      credential: j['credential'] == null
          ? null
          : Map<String, dynamic>.from(j['credential'] as Map),
      proxies: [
        for (final item in j['proxies'] as List)
          RemoteProxy(
            (item as Map)['name'] as String,
            item['remotePort'] as int,
            label: item['label'] as String?,
            kind: item['kind'] as String?,
          ),
      ],
      probeTimeoutMs: p['probeTimeoutMs'] as int,
      stabilitySeconds: p['stabilitySeconds'] as int,
      reconnectAttempts: p['reconnectAttempts'] as int,
      reconnectDelayMs: p['reconnectDelayMs'] as int,
      // Cellular access is always enabled, including for older saved settings.
      allowCellular: true,
    );
    network.validate();
    return network;
  }

  void validate() {
    if ((outbound == null) != (credential == null)) {
      throw FormatException(appStrings.errRemoteOutboundCredential);
    }
    if (outbound != null) {
      if (outbound!.containsKey('uuid')) {
        throw FormatException(appStrings.errRemoteUuidPlacement);
      }
      RemotePairing.validateOutbound({
        ...outbound!,
        'uuid': '11111111-1111-4111-8111-111111111111',
      });
      if (credential!['uuid'] is! String) {
        throw FormatException(appStrings.errRemoteCredentialInvalid);
      }
    }
    if (proxies.map((p) => p.name).toSet().length != proxies.length ||
        proxies.any(
          (p) =>
              p.name.trim().isEmpty || p.remotePort < 1 || p.remotePort > 65535,
        )) {
      throw FormatException(appStrings.errRemoteProxiesInvalid);
    }
    if (probeTimeoutMs < 200 ||
        probeTimeoutMs > 10000 ||
        stabilitySeconds < 5 ||
        stabilitySeconds > 300 ||
        reconnectAttempts < 0 ||
        reconnectAttempts > 5 ||
        reconnectDelayMs < 100 ||
        reconnectDelayMs > 10000) {
      throw FormatException(appStrings.errRemotePolicyUnsupported);
    }
  }

  RemoteNetwork copyWith({
    int? probeTimeoutMs,
    int? stabilitySeconds,
    int? reconnectAttempts,
    int? reconnectDelayMs,
    bool? allowCellular,
  }) => RemoteNetwork(
    outbound: outbound,
    credential: credential,
    proxies: proxies,
    probeTimeoutMs: probeTimeoutMs ?? this.probeTimeoutMs,
    stabilitySeconds: stabilitySeconds ?? this.stabilitySeconds,
    reconnectAttempts: reconnectAttempts ?? this.reconnectAttempts,
    reconnectDelayMs: reconnectDelayMs ?? this.reconnectDelayMs,
    allowCellular: allowCellular ?? this.allowCellular,
  );

  /// The route a source uses, or null when it has no remote access or its
  /// proxy is not (or no longer) available.
  RemoteAccessConfig? routeFor(SourceRemote? remote) {
    if (remote == null || !configured) return null;
    final match = proxy(remote.proxy);
    if (match == null) return null;
    return RemoteAccessConfig(
      proxy: match.name,
      remotePort: match.remotePort,
      credential: credential!,
      outbound: outbound!,
      mode: remote.mode,
      localAddress: remote.localAddress,
      localTlsSha256: remote.localTlsSha256,
    );
  }
}

/// Resolves the App's remote connections from its Space device profile.
/// Only connection policy is editable locally; saved mode choices and imported
/// connections never determine the active route.
class RemoteAccessService {
  RemoteAccessService(
    this.db, {
    RelaySubscription? subscription,
    RelaySubscription? spaceSubscription,
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now {
    _emailAccount = subscription ?? RelaySubscription(db);
    _spaceAccount =
        spaceSubscription ?? RelaySubscription(db, namespace: 'sync_space');
    _identitySubscription = RelaySubscription.identityChanges.listen((_) async {
      if (_closed) return;
      final identity = _currentIdentity;
      if (_observedIdentity == identity) return;
      _observedIdentity = identity;
      platformProfile = null;
      platformCheckedAt = null;
      ConfigurationDatabase.writeSetting(db, _namespace, 'profile', null);
      _configureTransport();
      await onChanged?.call();
      try {
        await _syncing;
      } catch (_) {}
      if (_closed) return;
      startSubscription();
      unawaited(refreshPlatform().catchError((Object _) {}));
    });
    ConfigurationDatabase.initialize(db);
  }

  /// A throwaway configuration (tests, and managers without one).
  RemoteAccessService.memory() : this(sqlite3.openInMemory());

  final Database db;
  RemoteNetwork _policy = const RemoteNetwork();
  late final RelaySubscription _emailAccount, _spaceAccount;
  RelaySubscription get billingAccount {
    _emailAccount.load();
    return _emailAccount;
  }

  late final StreamSubscription<void> _identitySubscription;
  RelaySubscription get account {
    _spaceAccount.load();
    if (_spaceAccount.signedIn ||
        ConfigurationDatabase.readSetting(db, _namespace, 'identity') ==
            'space') {
      return _spaceAccount;
    }
    _emailAccount.load();
    // Email login is managed by Space settings. An unassociated legacy
    // account session must never enroll this device into Relay.
    return ConfigurationDatabase.remoteSpaceId(db) != null
        ? _emailAccount
        : _spaceAccount;
  }

  String? _observedIdentity;
  String get _currentIdentity {
    final transport = account;
    return '${transport.namespace}:${transport.syncSpaceId ?? transport.userId}';
  }

  final DateTime Function() _now;
  RelayDeviceProfile? platformProfile;
  String? platformError;
  DateTime? platformCheckedAt;
  Future<void> Function()? onChanged;
  Timer? _refreshTimer;
  Future<void>? _syncing;
  bool _closed = false;

  RemoteNetwork get network => platformNetwork;

  List<DiscoveredSource> get discoveredSources {
    if (!account.signedIn) return const [];
    final profile = platformProfile;
    if (profile == null || account.syncSpaceId != profile.userId) {
      return const [];
    }
    return profile.sources;
  }

  bool canMigrateSource(SourceRemote source) => discoveredSources.any(
    (entry) =>
        entry.serviceId == source.proxy &&
        entry.connectorId == source.connectorId &&
        source.accountId != null &&
        entry.migratedFromAccountId == source.accountId,
  );

  bool isSourceHidden(DiscoveredSource source) {
    final value = ConfigurationDatabase.readSetting(
      db,
      'source_discovery',
      'hidden:${source.accountId}',
    );
    if (value is List && value.contains(source.identity)) return true;
    final previous = source.migratedFromAccountId;
    if (previous == null) return false;
    final old = ConfigurationDatabase.readSetting(
      db,
      'source_discovery',
      'hidden:$previous',
    );
    return old is List &&
        old.contains('$previous/${source.connectorId}/${source.serviceId}');
  }

  Future<void> setSourceHidden(DiscoveredSource source, bool hidden) async {
    final key = 'hidden:${source.accountId}';
    final saved = ConfigurationDatabase.readSetting(
      db,
      'source_discovery',
      key,
    );
    final ids = saved is List ? saved.whereType<String>().toSet() : <String>{};
    hidden ? ids.add(source.identity) : ids.remove(source.identity);
    ConfigurationDatabase.writeSetting(
      db,
      'source_discovery',
      key,
      ids.toList(),
    );
    if (!hidden && source.migratedFromAccountId != null) {
      final previous = source.migratedFromAccountId!;
      final old = ConfigurationDatabase.readSetting(
        db,
        'source_discovery',
        'hidden:$previous',
      );
      if (old is List) {
        ConfigurationDatabase.writeSetting(
          db,
          'source_discovery',
          'hidden:$previous',
          old
              .where(
                (id) =>
                    id != '$previous/${source.connectorId}/${source.serviceId}',
              )
              .toList(),
        );
      }
    }
    await onChanged?.call();
  }

  bool ownsSource(SourceRemote? source) =>
      source?.accountId == null ||
      account.signedIn &&
          platformProfile?.userId == source!.accountId &&
          (account.userId == null ||
              account.userId == source.accountId ||
              account.syncSpaceId == source.accountId);

  bool sourceAuthorized(SourceRemote source) =>
      ownsSource(source) &&
      platformProfile?.valid == true &&
      discoveredSources.any(
        (s) =>
            s.serviceId == source.proxy &&
            s.connectorId == source.connectorId &&
            s.enabled,
      );

  RemoteAccessConfig? routeFor(SourceRemote? source) {
    if (source == null) return null;
    final profile = platformProfile;
    if (!account.signedIn ||
        profile == null ||
        profile.userId != account.syncSpaceId ||
        !profile.valid ||
        source.accountId != null && !sourceAuthorized(source)) {
      return null;
    }
    final proxy = profile.proxies
        .where((p) => p.name == source.proxy)
        .firstOrNull;
    if (proxy == null) return null;
    var mode = source.mode;
    var localAddress = source.localAddress;
    var localPin = source.localTlsSha256;
    if (source.managedLocal) {
      final entry = discoveredSources
          .where(
            (s) =>
                s.serviceId == source.proxy &&
                s.connectorId == source.connectorId,
          )
          .firstOrNull;
      if (entry?.supportsLocal != true) {
        if (mode == RemoteConnectionMode.localOnly) return null;
        mode = RemoteConnectionMode.remoteOnly;
        localAddress = null;
        localPin = null;
      } else {
        localAddress = entry!.localAccess!['endpoint'] as String;
        localPin = (entry.localAccess!['identity'] as Map)['value'] as String;
      }
    }
    final observations = profile.data['serviceStatus'];
    Map<String, dynamic>? node;
    if (observations is List) {
      final status = observations
          .whereType<Map<Object?, Object?>>()
          .where((s) => s['serviceId'] == source.proxy)
          .firstOrNull;
      final ids = status?['readyNodeIds'];
      if (ids is List) {
        node = profile.nodes
            .where((n) => ids.contains(n['nodeId']))
            .firstOrNull;
      }
    } else {
      // Older manually paired profiles did not report per-service nodes.
      node = activeNode;
    }
    if (node == null && mode == RemoteConnectionMode.remoteOnly) return null;
    return RemoteAccessConfig(
      proxy: proxy.name,
      remotePort: proxy.remotePort,
      managedSession: profile.data['meteringRequired'] == true && node != null
          ? {
              'spaceId': profile.userId,
              'nodeId': node['nodeId'] as String,
              'serviceId': proxy.name,
            }
          : null,
      credential: {'uuid': profile.uuid},
      remoteReady: node != null,
      outbound: node == null
          ? const {}
          : {
              'type': 'vless',
              'server': node['host'],
              'server_port': node['port'],
              'tls': {'enabled': true, 'server_name': node['tlsServerName']},
            },
      mode: mode,
      localAddress: localAddress,
      localTlsSha256: localPin,
    );
  }

  /// Connection details issued to this device by its Space.
  RemoteNetwork get platformNetwork {
    final p = platformProfile;
    if (p == null || !account.signedIn || p.userId != account.syncSpaceId) {
      return _policy;
    }
    final node = activeNode;
    if (node == null) return _policy;
    return RemoteNetwork(
      outbound: {
        'type': 'vless',
        'server': node['host'],
        'server_port': node['port'],
        'tls': {'enabled': true, 'server_name': node['tlsServerName']},
      },
      credential: {'uuid': p.uuid},
      proxies: p.proxies,
      probeTimeoutMs: _policy.probeTimeoutMs,
      stabilitySeconds: _policy.stabilitySeconds,
      reconnectAttempts: _policy.reconnectAttempts,
      reconnectDelayMs: _policy.reconnectDelayMs,
    );
  }

  /// The node this device uses: the one the Connector reported, else the
  /// first listed node until a report arrives. There is no manual choice.
  Map<String, dynamic>? get activeNode {
    final p = platformProfile;
    if (p == null) return null;
    final id = p.activeNodeId;
    return (id == null
            ? null
            : p.nodes.where((n) => n['nodeId'] == id).firstOrNull) ??
        p.nodes.firstOrNull;
  }

  /// True when [activeNode] comes from a Connector report.
  bool get followsConnector => platformProfile?.activeNodeId != null;

  void startSubscription() {
    if (_closed || _refreshTimer != null || !account.signedIn) return;
    _refreshTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      unawaited(refreshPlatform().catchError((Object _) {}));
    });
    unawaited(refreshPlatform().catchError((Object _) {}));
  }

  Future<void> refreshPlatform() =>
      _syncing ??= _refreshPlatform().whenComplete(() => _syncing = null);
  Future<void> _refreshPlatform() async {
    final transport = account;
    final expected = transport.syncSpaceId ?? transport.userId;
    try {
      transport.load();
      if (!transport.signedIn) {
        platformProfile = null;
        platformError = null;
        platformCheckedAt = null;
        _refreshTimer?.cancel();
        _refreshTimer = null;
        ConfigurationDatabase.writeSetting(db, _namespace, 'profile', null);
        return;
      }
      if (platformProfile != null &&
          platformProfile!.userId != account.syncSpaceId) {
        platformProfile = null;
        platformCheckedAt = null;
        ConfigurationDatabase.writeSetting(db, _namespace, 'profile', null);
      }
      final next = await transport.fetchProfile();
      if (_closed ||
          !identical(transport, account) ||
          expected != (transport.syncSpaceId ?? transport.userId)) {
        return;
      }
      final old = platformProfile;
      if (old != null &&
          (next.userId != old.userId ||
              next.deviceId != old.deviceId ||
              next.revision < old.revision)) {
        throw const FormatException('Invalid Relay profile revision or lease');
      }
      platformProfile = next;
      platformError = null;
      platformCheckedAt = _now();
      ConfigurationDatabase.writeSetting(db, _namespace, 'profile', next.data);
    } catch (e) {
      platformError = e is RelayApiException ? e.code : 'profile_unavailable';
      if (!account.signedIn ||
          (e is RelayApiException &&
              const [
                'relay_device_revoked',
                'sync_device_revoked',
                'unauthorized',
              ].contains(e.code))) {
        platformProfile = null;
        platformCheckedAt = null;
        ConfigurationDatabase.writeSetting(db, _namespace, 'profile', null);
        _refreshTimer?.cancel();
        _refreshTimer = null;
      }
      rethrow;
    } finally {
      if (!_closed) {
        _configureTransport();
        await onChanged?.call();
      }
    }
  }

  final Map<String, int?> nodeLatencyMs = {};

  Future<void> testPlatformNodes({
    Future<Duration> Function(Map<String, dynamic>)? probe,
  }) async {
    final nodes = platformProfile?.nodes.toList() ?? [];
    final measure = probe ?? probeRelayNode;
    final results = <String, int?>{};
    // Bound concurrent handshakes; results are informational only.
    for (var offset = 0; offset < nodes.length; offset += 4) {
      await Future.wait(
        nodes.skip(offset).take(4).map((node) async {
          final id = node['nodeId'] as String;
          try {
            results[id] = (await measure(node)).inMilliseconds;
          } catch (_) {
            results[id] = null;
          }
        }),
      );
    }
    if (!_closed) {
      nodeLatencyMs
        ..clear()
        ..addAll(results);
    }
  }

  void dispose() {
    _closed = true;
    _refreshTimer?.cancel();
    unawaited(_identitySubscription.cancel());
    _emailAccount.close();
    _spaceAccount.close();
  }

  bool _loaded = false;

  static const _namespace = 'remote_access';
  static const _key = 'network';

  static Future<RemoteAccessService> locate() async =>
      RemoteAccessService(await ConfigurationDatabase.open());

  Future<void> load() async {
    if (_loaded) return;
    final value = ConfigurationDatabase.readSetting(db, _namespace, _key);
    if (value is Map) {
      try {
        final saved = RemoteNetwork.fromJson(Map<String, dynamic>.from(value));
        _policy = RemoteNetwork(
          probeTimeoutMs: saved.probeTimeoutMs,
          stabilitySeconds: saved.stabilitySeconds,
          reconnectAttempts: saved.reconnectAttempts,
          reconnectDelayMs: saved.reconnectDelayMs,
          allowCellular: saved.allowCellular,
        );
      } catch (_) {
        // Unreadable or incompatible settings are dropped: remote access
        // starts unconfigured.
        _policy = const RemoteNetwork();
      }
    }
    account.load();
    try {
      final cached = ConfigurationDatabase.readSetting(
        db,
        _namespace,
        'profile',
      );
      final cachedOwner = cached is Map
          ? cached['spaceId'] ?? cached['userId']
          : null;
      if (account.signedIn &&
          cached is Map &&
          cachedOwner == account.syncSpaceId) {
        platformProfile = RelayDeviceProfile.parse(
          Map<String, dynamic>.from(cached),
        );
      }
    } catch (_) {
      platformProfile = null;
    }
    _configureTransport();
    _observedIdentity = _currentIdentity;
    _loaded = true;
  }

  void _configureTransport() {
    RemoteTransport.openManagedSession = _openManagedSession;
    RemoteTransport.configurePolicy(
      probeTimeoutMs: network.probeTimeoutMs,
      stabilitySeconds: network.stabilitySeconds,
      allowCellular: network.allowCellular,
      reconnectAttempts: network.reconnectAttempts,
      reconnectDelayMs: network.reconnectDelayMs,
    );
  }

  Future<RemoteSessionLease> _openManagedSession(
    RemoteAccessConfig config,
  ) async {
    final scope = config.managedSession!, owner = account;
    final requestId =
        '${DateTime.now().microsecondsSinceEpoch}_${Random.secure().nextInt(1 << 32)}';
    final body = {
      'requestId': requestId,
      'serviceId': scope['serviceId'],
      'nodeId': scope['nodeId'],
    };
    Map<String, dynamic> value = await owner.playbackSession(
      scope['spaceId']!,
      body,
    );
    final sessionId = value['sessionId'] as String;
    try {
      for (var attempt = 0; value['ready'] != true; attempt++) {
        if (attempt >= 30)
          throw const RelayApiException('relay_policy_pending', 503);
        await Future<void>.delayed(const Duration(seconds: 1));
        value = await owner.playbackSession(scope['spaceId']!, body);
      }
    } catch (_) {
      unawaited(
        owner
            .playbackSession(scope['spaceId']!, {
              'action': 'close',
            }, sessionId: sessionId)
            .catchError((Object _) => <String, dynamic>{}),
      );
      rethrow;
    }
    var expires = DateTime.parse(value['expiresAt'] as String),
        closed = false,
        renewing = false;
    final timer = Timer.periodic(const Duration(seconds: 40), (_) async {
      if (closed || renewing) return;
      renewing = true;
      try {
        final next = await owner.playbackSession(scope['spaceId']!, {
          'action': 'renew',
        }, sessionId: sessionId);
        expires = DateTime.parse(next['expiresAt'] as String);
      } catch (_) {
      } finally {
        renewing = false;
      }
    });
    return RemoteSessionLease(
      Map<String, dynamic>.from(value['credential'] as Map),
      beforeConnect: () async {
        if (closed || !expires.isAfter(DateTime.now()))
          throw const RelayApiException('session_expired', 403);
      },
      onClose: () {
        closed = true;
        timer.cancel();
        unawaited(
          owner
              .playbackSession(scope['spaceId']!, {
                'action': 'close',
              }, sessionId: sessionId)
              .catchError((Object _) => <String, dynamic>{}),
        );
      },
    );
  }

  Future<void> _write(RemoteNetwork next) async {
    next.validate();
    ConfigurationDatabase.writeSetting(db, _namespace, _key, next.toJson());
    _policy = next;
    _configureTransport();
  }

  Future<RemoteNetwork> savePolicy(RemoteNetwork next) async {
    await load();
    await _write(
      _policy.copyWith(
        probeTimeoutMs: next.probeTimeoutMs,
        stabilitySeconds: next.stabilitySeconds,
        reconnectAttempts: next.reconnectAttempts,
        reconnectDelayMs: next.reconnectDelayMs,
        allowCellular: next.allowCellular,
      ),
    );
    return network;
  }

  /// Joins a source with the network layer for its runtime.
  SourceConfig attach(SourceConfig source) {
    final route = routeFor(source.remote);
    return source.copyWith(
      remoteAccess: route,
      clearRemoteAccess: route == null,
      remoteRuntimePolicy: network.runtimePolicy,
    );
  }
}
