import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../core/capabilities/source_capability.dart';
import '../../core/diagnostics/playback_startup.dart';
import '../sources/source_config.dart';
import 'remote_config.dart';
import 'remote_native.dart';
import '../../l10n/l10n.dart';

/// Each client owns a path lease. Existing playback holds it through the source
/// runtime; expiry or a network change affects only newly created clients.
class RemotePathLease {
  RemotePathLease(
    this.address, {
    this.loopbackPort,
    this.localTlsSha256,
    this.onClose,
    this.retryAttempts = 0,
    this.retryDelayMs = 1000,
    this.beforeConnect,
  });
  final Uri address;
  final int? loopbackPort;
  final int retryAttempts, retryDelayMs;
  final Future<void> Function()? beforeConnect;
  final String? localTlsSha256;
  final void Function()? onClose;
  bool _closed = false;
  void configure(HttpClient client, {SecurityContext? securityContext}) {
    client.findProxy = (_) => 'DIRECT';
    client.connectionFactory = (uri, proxyHost, proxyPort) async {
      if (uri.host != address.host ||
          uri.port != address.port ||
          uri.scheme != address.scheme ||
          proxyHost != null) {
        throw PluginException(
          'permissionDenied',
          appStrings.errRemoteOutsideEndpoint,
        );
      }
      // HttpClient still handles TLS with uri.host: SNI and certificate checks
      // are unchanged even though this raw socket uses a local forwarding port.
      final task = _connectRaw(
        loopbackPort == null ? uri.host : '127.0.0.1',
        loopbackPort ?? uri.port,
      );
      Socket? connected;
      var cancelled = false;
      final socket = (() async {
        final raw = await task.socket;
        if (cancelled) {
          raw.destroy();
          throw const SocketException('cancelled');
        }
        connected = raw;
        if (uri.scheme != 'https') return raw;
        try {
          final secure = await SecureSocket.secure(
            raw,
            host: uri.host,
            context: securityContext,
          );
          connected = secure;
          if (cancelled ||
              (localTlsSha256 != null &&
                  (secure.peerCertificate == null ||
                      sha256.convert(secure.peerCertificate!.der).toString() !=
                          localTlsSha256!.toLowerCase()))) {
            secure.destroy();
            throw PluginException(
              'serviceIdentityMismatch',
              appStrings.errRemoteCertMismatch,
            );
          }
          return secure;
        } catch (_) {
          raw.destroy();
          rethrow;
        }
      })();
      return ConnectionTask.fromSocket(socket, () {
        cancelled = true;
        task.cancel();
        connected?.destroy();
      });
    };
  }

  ConnectionTask<Socket> _connectRaw(String host, int port) {
    ConnectionTask<Socket>? pending;
    var cancelled = false;
    final socket = (() async {
      for (var attempt = 0; ; attempt++) {
        if (cancelled || _closed) throw const SocketException('cancelled');
        try {
          await beforeConnect?.call();
          if (cancelled || _closed) throw const SocketException('cancelled');
          pending = await Socket.startConnect(host, port);
          final result = await pending!.socket;
          if (cancelled || _closed) {
            result.destroy();
            throw const SocketException('cancelled');
          }
          return result;
        } on SocketException {
          if (attempt >= retryAttempts || cancelled || _closed) rethrow;
          await Future<void>.delayed(Duration(milliseconds: retryDelayMs));
        }
      }
    })();
    return ConnectionTask.fromSocket(socket, () {
      cancelled = true;
      pending?.cancel();
    });
  }

  /// Limits a client's Socket.connect calls to one logical TCP service. Used
  /// for SMB's fixed port API without modifying the dependency or global IO.
  Future<T> runWithTcp<T>(
    Future<T> Function() action, {
    required String logicalHost,
    required int logicalPort,
  }) {
    return IOOverrides.runZoned(
      action,
      socketConnect:
          (
            target,
            port, {
            sourceAddress,
            int sourcePort = 0,
            Duration? timeout,
          }) async {
            if (_closed ||
                target != logicalHost ||
                port != logicalPort ||
                loopbackPort == null) {
              throw PluginException(
                'permissionDenied',
                appStrings.errRemoteOutsidePaired,
              );
            }
            final task = _connectRaw('127.0.0.1', loopbackPort!);
            return task.socket.timeout(
              timeout ?? const Duration(seconds: 15),
              onTimeout: () {
                task.cancel();
                throw const SocketException('Remote transport timed out');
              },
            );
          },
    );
  }

  void close() {
    if (!_closed) {
      _closed = true;
      onClose?.call();
    }
  }
}

typedef LocalIdentityProbe = Future<bool> Function(Uri, String);

class RemotePathSelector {
  RemotePathSelector({this._probe, DateTime Function()? now})
    : _now = now ?? DateTime.now;
  final LocalIdentityProbe? _probe;
  Duration probeTimeout = const Duration(seconds: 2);
  Duration stabilityWindow = const Duration(seconds: 30);
  final DateTime Function() _now;
  final _checks = <String, Future<bool>>{};
  // Last completed probe result per key (same network generation).
  final _results = <String, bool>{};
  final _until = <String, DateTime>{};
  int _generation = 0;
  void networkChanged() {
    _generation++;
    _checks.clear();
    _until.clear();
    _results.clear();
  }

  Future<bool> localAvailable(
    String sourceId,
    RemoteAccessConfig c, {
    RemoteRuntimePolicy? policy,
    bool staleRemote = true,
  }) {
    final timeout = policy == null
        ? probeTimeout
        : Duration(milliseconds: policy.probeTimeoutMs);
    final window = policy == null
        ? stabilityWindow
        : Duration(seconds: policy.stabilitySeconds);
    final key =
        '$sourceId:$_generation:${timeout.inMilliseconds}:${window.inSeconds}:${jsonEncode(c.toJson())}';
    if ((_until[key] ?? DateTime.fromMillisecondsSinceEpoch(0)).isBefore(
      _now(),
    )) {
      _until[key] = _now().add(window);
      final check =
          (_probe ??
                  ((uri, expected) => verifyLocalTls(
                    uri,
                    expected,
                    timeout: timeout,
                  )))(Uri.parse(c.localAddress!), c.localTlsSha256!)
              .timeout(timeout, onTimeout: () => false)
              .catchError((_) => false);
      unawaited(check.then((local) => _results[key] = local));
      _checks[key] = check;
    }
    // Away from home the probe only ends at its timeout (2 s). If the last
    // answer on this network was "remote", keep using the Relay while the
    // probe runs again in the background: the Relay always works, and a LAN
    // that came back is picked up once that probe answers. A network change
    // clears this, so a stale "remote" never outlives the network.
    if (staleRemote && _results[key] == false) return Future.value(false);
    return _checks[key]!;
  }

  Future<bool> useLocal(
    String sourceId,
    RemoteAccessConfig c, {
    RemoteRuntimePolicy? policy,
  }) async {
    c.validate();
    if (c.mode == RemoteConnectionMode.remoteOnly) return false;
    // localOnly has no Relay to fall back to: it always waits for the probe.
    final available = await localAvailable(
      sourceId,
      c,
      policy: policy,
      staleRemote: c.mode != RemoteConnectionMode.localOnly,
    );
    if (!available && c.mode == RemoteConnectionMode.localOnly) {
      throw PluginException(
        'localIdentityUnavailable',
        appStrings.errRemoteLanUnreachable,
      );
    }
    return available;
  }

  static Future<bool> verifyLocalTls(
    Uri endpoint,
    String expected, {
    Duration timeout = const Duration(seconds: 2),
  }) async {
    final client = HttpClient()
      ..connectionTimeout = timeout
      ..findProxy = (_) => 'DIRECT';
    try {
      final request = await client.openUrl('HEAD', endpoint);
      request.followRedirects =
          false; // no credentials, even on the configured host
      final response = await request.close().timeout(timeout);
      final cert = response.certificate;
      return cert != null &&
          sha256.convert(cert.der).toString() == expected.toLowerCase();
    } catch (_) {
      return false;
    } finally {
      client.close(force: true);
    }
  }
}

class RemoteSessionLease {
  RemoteSessionLease(
    this.credential, {
    required this.beforeConnect,
    required this.onClose,
  });
  final Map<String, dynamic> credential;
  final Future<void> Function() beforeConnect;
  final void Function() onClose;
}

class _RemoteCoreEntry {
  _RemoteCoreEntry(this.ready);
  final Future<(RemoteNative, int, RemoteSessionLease?)> ready;
  int users = 0;
}

class RemoteTransport {
  static Future<RemoteSessionLease> Function(RemoteAccessConfig)?
  openManagedSession;
  static int _retryAttempts = 0, _retryDelayMs = 1000;
  static bool _allowCellular = true;
  static const _network = MethodChannel('openplayx/network_policy');
  static final _networkChanges = StreamController<void>.broadcast();
  static bool _listening = false;
  static Stream<void> get networkChanges {
    if (!_listening) {
      _listening = true;
      _network.setMethodCallHandler((call) async {
        if (call.method == 'networkChanged') _networkChanges.add(null);
      });
    }
    return _networkChanges.stream;
  }

  static void configurePolicy({
    required int probeTimeoutMs,
    required int stabilitySeconds,
    required bool allowCellular,
    required int reconnectAttempts,
    required int reconnectDelayMs,
  }) {
    selector.probeTimeout = Duration(milliseconds: probeTimeoutMs);
    selector.stabilityWindow = Duration(seconds: stabilitySeconds);
    networkChanged();
    _allowCellular = allowCellular;
    _retryAttempts = reconnectAttempts;
    _retryDelayMs = reconnectDelayMs;
  }

  static Future<void> checkNetworkPolicy({bool? allowCellular}) async {
    if ((allowCellular ?? _allowCellular) ||
        (!Platform.isAndroid && !Platform.isIOS)) {
      return;
    }
    try {
      final cellular = await _network
          .invokeMethod<bool>('usingCellular')
          .timeout(const Duration(seconds: 3));
      if (cellular != false) {
        throw PluginException(
          'cellularDenied',
          appStrings.errRemoteCellularBlocked,
        );
      }
    } on PluginException {
      rethrow;
    } catch (_) {
      throw PluginException(
        'networkPolicyUnavailable',
        appStrings.errRemoteCellularUnknown,
      );
    }
  }

  static final selector = RemotePathSelector();

  /// Path of each source's most recent lease. An entry outlives network
  /// changes while that source still holds an open lease, because existing
  /// playback keeps its lease (and path) until it is closed.
  static final selectedPaths = <String, (bool local, DateTime observedAt)>{};
  static final _openLeases = <String, int>{};
  static final _pathChanges = StreamController<String>.broadcast();

  /// Source ids whose path was just (re)selected; reconnects can move a
  /// source between LAN and remote access in the middle of playback.
  static Stream<String> get pathChanges => _pathChanges.stream;

  /// Record a selected path, including updates forwarded to a player engine.
  static void selectPath(String sourceId, bool local) {
    selectedPaths[sourceId] = (local, DateTime.now());
    _pathChanges.add(sourceId);
  }

  static void networkChanged() {
    selector.networkChanged();
    selectedPaths.removeWhere((id, _) => (_openLeases[id] ?? 0) == 0);
  }

  /// Counts [sourceId]'s open leases; the returned callback releases one.
  static void Function() _holdPath(String sourceId) {
    _openLeases.update(sourceId, (n) => n + 1, ifAbsent: () => 1);
    return () {
      final n = (_openLeases[sourceId] ?? 1) - 1;
      if (n > 0) {
        _openLeases[sourceId] = n;
      } else {
        _openLeases.remove(sourceId);
      }
    };
  }

  @visibleForTesting
  static void Function() holdPathForTest(String sourceId, bool local) {
    selectPath(sourceId, local);
    return _holdPath(sourceId);
  }

  static final _cores = <String, _RemoteCoreEntry>{};
  static Future<RemotePathLease> acquire(SourceConfig source) => acquireRoute(
    id: source.id,
    address: source.address,
    access: source.remoteAccess!,
    policy: source.remoteRuntimePolicy,
  );

  /// A lease for any Connector service reached at [address] through
  /// [access]; [id] keys its path and shared core like a source id. Used
  /// directly by Connector services that are not media sources (MCP).
  static Future<RemotePathLease> acquireRoute({
    required String id,
    required String address,
    required RemoteAccessConfig access,
    RemoteRuntimePolicy? policy,
  }) async {
    final c = access;
    final startup = PlaybackStartup.current;
    startup?.context({'startup_stage': 'route_selection'});
    if (await selector.useLocal(id, c, policy: policy)) {
      selectPath(id, true);
      startup?.context({'route': 'direct', 'startup_stage': 'source_connection'});
      return RemotePathLease(
        Uri.parse(c.localAddress!),
        localTlsSha256: c.localTlsSha256,
        onClose: _holdPath(id),
      );
    }
    if (!c.remoteReady) {
      throw PluginException(
        'remoteUnavailable',
        appStrings.connectorSourceNotReady,
      );
    }
    startup?.context({'route': 'relay'});
    await checkNetworkPolicy(allowCellular: policy?.allowCellular);
    startup?.context({'startup_stage': 'relay_session'});
    final key = '$id:${jsonEncode(c.toJson())}';
    final entry = _cores.putIfAbsent(
      key,
      () => _RemoteCoreEntry(
        (() async {
          final resolver = openManagedSession;
          if (c.managedSession != null && resolver == null)
            throw StateError('Managed session transport unavailable');
          final session = c.managedSession == null ? null : await resolver!(c);
          final core = RemoteNative.instance;
          try {
            return (
              core,
              core.start({
                ...c.credential,
                ...?session?.credential,
                ...c.outbound,
              }, c.remotePort),
              session,
            );
          } catch (_) {
            session?.onClose();
            rethrow;
          }
        })(),
      ),
    );
    entry.users++;
    void release() {
      if (--entry.users == 0) {
        _cores.remove(key);
        unawaited(
          entry.ready.then((value) {
            value.$3?.onClose();
            value.$1.stop(value.$2);
          }, onError: (Object _) {}),
        );
      }
    }

    try {
      final (_, port, session) = await entry.ready;
      selectPath(id, false);
      startup?.context({'startup_stage': 'source_connection'});
      final releasePath = _holdPath(id);
      return RemotePathLease(
        Uri.parse(address),
        loopbackPort: port,
        onClose: () {
          releasePath();
          release();
        },
        beforeConnect: () async {
          await session?.beforeConnect();
          await checkNetworkPolicy(
            allowCellular:
                (policy?.allowCellular ?? _allowCellular) && _allowCellular,
          );
        },
        retryAttempts: policy?.reconnectAttempts ?? _retryAttempts,
        retryDelayMs: policy?.reconnectDelayMs ?? _retryDelayMs,
      );
    } catch (_) {
      release();
      rethrow;
    }
  }
}
