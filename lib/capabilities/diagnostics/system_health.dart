import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';

import '../../core/app_platform.dart';
import '../../core/capabilities/source_capability.dart';
import '../../data/remote_access/relay_subscription.dart';
import '../../data/remote_access/relay_node_probe.dart';
import '../../data/remote_access/remote_config.dart';
import '../../data/remote_access/remote_transport.dart';
import '../../data/sources/source_config.dart';
import '../../data/sync/device_descriptor.dart';
import '../media_processing/media_processing_service.dart';
import '../playback/adapters/player_engines.dart';
import '../playback/playback_launcher.dart';
import '../sources/source_manager.dart';
import '../space/space_model.dart';

enum HealthArea {
  sources,
  sync,
  connector,
  relay,
  subscription,
  playback,
  external,
}

enum HealthStatus {
  healthy,
  attention,
  unavailable,
  unconfigured,
  unknown;

  bool get hasIssue => this == attention || this == unavailable;
}

// Only app-defined codes and typed metrics may enter the report.
enum HealthEvidence {
  none,
  recorded,
  unchecked,
  timedOut,
  checkFailed,
  accessDenied,
  fileMissing,
  noRoute,
  quotaExhausted,
  pendingSync,
  syncFailed,
  spaceKeyMissing,
  profileUnavailable,
  routeConfigured,
  connectorReported,
  paymentIssue,
  storageLow,
  storageUnknown,
  engineUnsupported,
  folderReachable,
  fileReachable,
  directReachable,
  directUnavailable,
  relayEntryReachable,
  relayEntryUnavailable,
  connectorRecent,
  connectorStale,
  syncConflict,
  codecUnverified,
  codecIdentified,
  compatibilityTried,
  protectedMedia,
  externalVerified,
  externalIncompatible,
  networkUnavailable;

  bool get transient => this == timedOut || this == networkUnavailable;

  HealthStatus get status => switch (this) {
    none => HealthStatus.unconfigured,
    fileReachable ||
    folderReachable ||
    directReachable ||
    relayEntryReachable ||
    connectorRecent ||
    externalVerified => HealthStatus.healthy,
    accessDenied ||
    fileMissing ||
    noRoute ||
    directUnavailable ||
    protectedMedia ||
    engineUnsupported => HealthStatus.unavailable,
    quotaExhausted ||
    relayEntryUnavailable ||
    connectorStale ||
    syncConflict ||
    pendingSync ||
    syncFailed ||
    spaceKeyMissing ||
    externalIncompatible ||
    profileUnavailable ||
    paymentIssue ||
    storageLow ||
    compatibilityTried => HealthStatus.attention,
    _ => HealthStatus.unknown,
  };

  static HealthEvidence fromFailure(Object error) => switch (error) {
    MediaUnavailable() || PluginException(code: 'notFound') => fileMissing,
    PluginException(code: 'authRequired' || 'permissionDenied') => accessDenied,
    PluginException(code: 'remoteUnavailable' || 'localIdentityUnavailable') =>
      noRoute,
    SocketException() ||
    PluginException(code: 'networkUnavailable') => networkUnavailable,
    RelayApiException(code: 'relay_quota_exhausted') => quotaExhausted,
    TimeoutException() || PluginException(code: 'timeout') => timedOut,
    _ => checkFailed,
  };
}

enum MediaCheck { file, directPath, relayPath, decoder }

/// Per-service external diagnostic result (UI-only; not exported into JSON
/// reports so private service names/addresses remain redacted).
class ExternalServiceHealthItem {
  const ExternalServiceHealthItem({
    required this.id,
    required this.name,
    required this.status,
    required this.evidence,
    this.pluginId,
    this.serviceId,
  });

  final String id;
  final String name;
  final HealthStatus status;
  final HealthEvidence evidence;
  final String? pluginId;
  final String? serviceId;
}

class HealthReading {
  HealthReading(
    this.status,
    this.evidence, {
    this.configured,
    this.affected,
    this.pending,
    this.availableBytes,
    this.remainingBytes,
    this.observedAt,
    this.checks = const {},
    this.codecs = const [],
    this.services = const [],
  }) : checkedAt = DateTime.now().toUtc();

  final HealthStatus status;
  final HealthEvidence evidence;
  final DateTime checkedAt;
  final DateTime? observedAt;
  final Map<MediaCheck, HealthEvidence> checks;
  final List<String> codecs;
  final List<ExternalServiceHealthItem> services;
  final int? configured, affected, pending, availableBytes, remainingBytes;

  Map<String, Object> toJson() => {
    'status': status.name,
    'evidence': evidence.name,
    'checked_at': checkedAt.toIso8601String(),
    if (observedAt != null)
      'last_observed_at': observedAt!.toUtc().toIso8601String(),
    'configured': ?configured,
    'affected': ?affected,
    'pending': ?pending,
    'available_bytes': ?availableBytes,
    'remaining_bytes': ?remainingBytes,
    if (codecs.isNotEmpty) 'codecs': codecs,
    if (checks.isNotEmpty)
      'evidence_by_check': checks.map(
        (check, result) => MapEntry(check.name, result.name),
      ),
  };
}

class SystemHealth {
  SystemHealth({
    this.sources,
    this.space,
    this.externalReading,
    this.externalProbe,
  });

  final SourceManager? sources;
  final SpaceModel? space;
  final HealthReading Function()? externalReading;
  final Future<HealthReading> Function()? externalProbe;
  static const timeout = Duration(seconds: 8);
  Future<HealthReading>? _externalCheck, _relayCheck;
  Future<HealthReading>? _mediaCheck;
  DateTime? _relayCheckedAt;
  HealthReading? _lastRelay;
  String? _relayOwner;
  final _sourceChecks = <String, Future<HealthReading>>{};
  static final _rememberedSourceProbes =
      <String, ({int revision, HealthReading reading})>{};
  Future<HealthReading>? _billingCheck;
  Future<void>? _connectorRefresh;

  static void clearRememberedSourceProbes() => _rememberedSourceProbes.clear();

  String _sourceProbeKey(String id) => '${sources?.partition ?? ''}:$id';

  /// Returns the most recent verification result for [source] in this session,
  /// if the source configuration revision has not changed since then.
  HealthReading? lastSourceProbe(SourceConfig source) {
    final entry = _rememberedSourceProbes[_sourceProbeKey(source.id)];
    if (entry == null || entry.revision != source.revision) return null;
    return entry.reading;
  }

  Future<Map<HealthArea, HealthReading>> check({
    bool refreshRemote = false,
  }) async {
    final values = await Future.wait([
      for (final area in HealthArea.values)
        read(area, refreshRemote: refreshRemote),
    ]);
    return Map.fromIterables(HealthArea.values, values);
  }

  Future<HealthReading> read(HealthArea area, {bool refreshRemote = false}) =>
      _bounded(
        Future.sync(
          () => switch (area) {
            HealthArea.sources => _sources(),
            HealthArea.sync => _sync(),
            HealthArea.connector => _connector(refreshRemote),
            HealthArea.relay => _relay(refreshRemote),
            HealthArea.subscription => _subscription(refreshRemote),
            HealthArea.playback => _playback(),
            HealthArea.external =>
              refreshRemote && externalProbe != null
                  ? _externalCheck ??= externalProbe!().whenComplete(
                      () => _externalCheck = null,
                    )
                  : externalReading?.call() ?? _unknown(),
          },
        ),
      );

  Future<HealthReading> _bounded(Future<HealthReading> operation) async {
    try {
      return await operation.timeout(timeout);
    } catch (error) {
      final evidence = HealthEvidence.fromFailure(error);
      return HealthReading(evidence.status, evidence);
    }
  }

  HealthReading _sources() {
    final manager = sources;
    if (manager == null) return _unknown();
    final states = [
      for (final source in manager.visibleConfigs)
        if (source.enabled) manager.applicationStatus(source.id),
    ];
    if (states.isEmpty) return _unconfigured();
    final failed = states
        .where((state) => state == SourceApplicationStatus.failed)
        .length;
    final allReady = states.every(
      (state) => state == SourceApplicationStatus.ready,
    );
    return HealthReading(
      failed > 0
          ? HealthStatus.attention
          : allReady
          ? HealthStatus.healthy
          : HealthStatus.unknown,
      failed > 0 || allReady
          ? HealthEvidence.recorded
          : HealthEvidence.unchecked,
      configured: states.length,
      affected: failed,
    );
  }

  // A folder listing on an explicitly selected direct source uses its normal
  // credential and permission checks. No automatic Relay, cloud or object-store probes.
  bool canCheckSource(SourceConfig source) =>
      source.enabled &&
      source.remote == null &&
      source.remoteAccess == null &&
      !source.kind.oauth &&
      source.kind != SourceKind.s3;

  Future<HealthReading> checkSource(String id) {
    final source = sources?.visibleConfigs
        .where((item) => item.id == id)
        .firstOrNull;
    if (source == null || !canCheckSource(source)) {
      return Future.value(_unknown());
    }
    if (_sourceChecks.isNotEmpty && !_sourceChecks.containsKey(id)) {
      return Future.value(_unknown());
    }
    final owner = sources!.partition;
    final operation = _sourceChecks.putIfAbsent(id, () async {
      try {
        try {
          await sources!.testConnection(id);
        } catch (error) {
          if (!HealthEvidence.fromFailure(error).transient) rethrow;
          await Future<void>.delayed(const Duration(milliseconds: 350));
          final current = sources!.visibleConfigs
              .where((item) => item.id == id)
              .firstOrNull;
          if (current == null ||
              sources!.partition != owner ||
              current.revision != source.revision ||
              !canCheckSource(current)) {
            rethrow;
          }
          await sources!.testConnection(id);
        }
        return HealthReading(
          HealthStatus.healthy,
          HealthEvidence.folderReachable,
        );
      } finally {
        unawaited(_sourceChecks.remove(id));
      }
    });
    return _bounded(operation).then((reading) {
      if (sources?.partition == owner) {
        _rememberedSourceProbes[_sourceProbeKey(id)] = (
          revision: source.revision,
          reading: reading,
        );
      }
      return reading;
    });
  }

  HealthReading _sync() {
    final model = space;
    if (model == null) return _unknown();
    if (!model.enabled) return _unconfigured();
    final pending = model.pendingCount;
    final (status, evidence) = switch (model) {
      SpaceModel(configurationConflicts: > 0) => (
        HealthStatus.attention,
        HealthEvidence.syncConflict,
      ),
      SpaceModel(spaceKeyMissing: true) => (
        HealthStatus.attention,
        HealthEvidence.spaceKeyMissing,
      ),
      SpaceModel(error: 'content_confirmation_required') => (
        HealthStatus.attention,
        HealthEvidence.pendingSync,
      ),
      SpaceModel(
        error: 'unauthorized' ||
            'sync_device_revoked' ||
            'device_session_required',
      ) =>
        (HealthStatus.attention, HealthEvidence.accessDenied),
      SpaceModel(error: final String _) => (
        HealthStatus.attention,
        HealthEvidence.syncFailed,
      ),
      _ when pending > 0 => (
        HealthStatus.attention,
        HealthEvidence.pendingSync,
      ),
      SpaceModel(busy: true) => (
        HealthStatus.unknown,
        HealthEvidence.unchecked,
      ),
      _ when model.lastSyncAt == null => (
        HealthStatus.unknown,
        HealthEvidence.unchecked,
      ),
      _ => (HealthStatus.healthy, HealthEvidence.recorded),
    };
    return HealthReading(
      status,
      evidence,
      pending: pending,
      affected: model.configurationConflicts,
      observedAt: model.lastSyncAt,
    );
  }

  Future<HealthReading> retrySync() async {
    final model = space;
    if (model == null || !model.enabled || model.spaceKeyMissing) {
      return _sync();
    }
    final identity = model.accountId;
    final result = await _bounded(() async {
      await model.refresh();
      if (model.accountId == identity &&
          model.enabled &&
          !model.spaceKeyMissing &&
          model.configurationConflicts == 0 &&
          model.error == 'sync_unavailable') {
        await Future<void>.delayed(const Duration(milliseconds: 350));
        if (model.accountId == identity &&
            model.enabled &&
            !model.spaceKeyMissing &&
            model.configurationConflicts == 0 &&
            model.error == 'sync_unavailable') {
          await model.refresh();
        }
      }
      return _sync();
    }());
    return model.accountId == identity ? result : _unknown();
  }

  Future<HealthReading> _connector(bool refresh) async {
    final model = space;
    final manager = sources;
    if (model == null || manager == null) return _unknown();
    if (model.accountId == null) return _unconfigured();
    if (refresh && model.spaceAdmin) {
      await (_connectorRefresh ??= model.refreshConnectors().whenComplete(
        () => _connectorRefresh = null,
      ));
    }
    if (!model.spaceAdmin || !model.hasConnectorStatus) {
      final services = manager.discoveredSources.where(
        (source) => source.enabled && !manager.sourceHidden(source),
      );
      if (services.isEmpty) {
        return manager.discoveredSourcesReady ? _unconfigured() : _unknown();
      }
      final remote = await manager.remoteSettings;
      if (refresh && remote.account.syncSpaceId != null) {
        await remote.refreshPlatform();
      }
      final raw = remote.platformProfile?.data['serviceStatus'];
      if (raw is! List) return _unknown();
      final observations = raw.whereType<Map<Object?, Object?>>();
      final byConnector = <String, DateTime?>{};
      for (final service in services) {
        final observed = observations
            .where((item) => item['serviceId'] == service.serviceId)
            .firstOrNull?['observedAt'];
        final time = observed is String ? DateTime.tryParse(observed) : null;
        final latest = byConnector[service.connectorId];
        if (latest == null || time != null && time.isAfter(latest)) {
          byConnector[service.connectorId] = time;
        }
      }
      return _connectorObservations(byConnector.values.toList());
    }
    return _connectorObservations([
      for (final connector in model.spaceConnectors)
        if (connector['status'] == 'enabled')
          DateTime.tryParse(connector['activeNodeAt']?.toString() ?? ''),
    ]);
  }

  HealthReading _connectorObservations(List<DateTime?> reports) {
    if (reports.isEmpty) return _unconfigured();
    // Reports normally arrive every ten minutes. Staleness is advisory.
    final now = DateTime.now();
    final timestamps = reports.whereType<DateTime>().toList()..sort();
    final oldestFresh = now.subtract(const Duration(minutes: 25));
    final stale = timestamps.where((time) => time.isBefore(oldestFresh)).length;
    final evidence = stale > 0
        ? HealthEvidence.connectorStale
        : reports.every(
            (time) =>
                time != null &&
                !time.isAfter(now.add(const Duration(minutes: 2))),
          )
        ? HealthEvidence.connectorRecent
        : HealthEvidence.unchecked;
    return HealthReading(
      evidence.status,
      evidence,
      configured: reports.length,
      affected: stale,
      observedAt: timestamps.lastOrNull,
    );
  }

  Future<HealthReading> _relay(bool refresh) async {
    final manager = sources;
    if (manager == null) return _unknown();
    final owner = space?.accountId;
    if (owner == null) return _unconfigured();
    final remote = await manager.remoteSettings;
    if (refresh &&
        remote.account.signedIn &&
        remote.account.syncSpaceId != null) {
      if (_relayOwner == owner &&
          _lastRelay != null &&
          DateTime.now().difference(_relayCheckedAt!) <
              const Duration(seconds: 15)) {
        return _lastRelay!;
      }
      return _relayCheck ??= (() async {
        try {
          await remote.refreshPlatform();
        } catch (_) {
          return HealthReading(
            HealthStatus.attention,
            HealthEvidence.profileUnavailable,
          );
        }
        if (owner != space?.accountId) return _unknown();
        final node = remote.activeNode;
        if (node == null) return _unconfigured();
        final evidence = await _probeRelay(node);
        if (owner != space?.accountId) return _unknown();
        final result = HealthReading(evidence.status, evidence);
        _relayOwner = owner;
        _relayCheckedAt = DateTime.now();
        return _lastRelay = result;
      })().whenComplete(() => _relayCheck = null);
    }
    if (_relayOwner == owner &&
        _lastRelay != null &&
        DateTime.now().difference(_relayCheckedAt!) <
            const Duration(seconds: 30)) {
      return _lastRelay!;
    }
    if (remote.platformError != null ||
        remote.platformProfile?.valid == false) {
      return HealthReading(
        HealthStatus.attention,
        HealthEvidence.profileUnavailable,
      );
    }
    if (remote.network.configured) {
      final observed = manager.visibleConfigs.any(
        (source) =>
            source.enabled &&
            source.remote != null &&
            manager.connectionUsesLocal(source.id) == false,
      );
      if (observed) {
        return HealthReading(HealthStatus.healthy, HealthEvidence.recorded);
      }
      return HealthReading(
        HealthStatus.unknown,
        HealthEvidence.routeConfigured,
      );
    }
    return remote.platformProfile?.valid == true ? _unconfigured() : _unknown();
  }

  Future<HealthEvidence> _probeRelay(Map<String, dynamic> node) async {
    try {
      await probeRelayNode(node);
      return HealthEvidence.relayEntryReachable;
    } catch (_) {
      return HealthEvidence.relayEntryUnavailable;
    }
  }

  /// Inspect one resource without opening a stream, downloading media or
  /// creating a metered Relay playback session.
  Future<HealthReading> checkMedia(
    ResourceRef resource, {
    bool compatibilityTried = false,
    bool protectedMedia = false,
  }) => _bounded(
    _mediaCheck ??= _inspectMedia(
      resource,
      compatibilityTried: compatibilityTried,
      protectedMedia: protectedMedia,
    ).whenComplete(() => _mediaCheck = null),
  );

  Future<HealthReading> _inspectMedia(
    ResourceRef resource, {
    required bool compatibilityTried,
    required bool protectedMedia,
  }) async {
    final checks = <MediaCheck, HealthEvidence>{
      MediaCheck.decoder: protectedMedia
          ? HealthEvidence.protectedMedia
          : !playbackEngineSupported
          ? HealthEvidence.engineUnsupported
          : compatibilityTried
          ? HealthEvidence.compatibilityTried
          : HealthEvidence.codecUnverified,
    };
    final manager = sources;
    final source = manager?.visibleConfigs
        .where((item) => item.id == resource.instanceId)
        .firstOrNull;
    var codecs = const <String>[];
    if (resource.instanceId == '@local') {
      checks[MediaCheck.file] = await _inspectLocalFile(resource.id);
      if (checks[MediaCheck.file] == HealthEvidence.fileReachable &&
          !protectedMedia &&
          File(resource.id).isAbsolute) {
        codecs = await _probeLocalCodecs(resource.id);
        if (codecs.isNotEmpty &&
            checks[MediaCheck.decoder] == HealthEvidence.codecUnverified) {
          checks[MediaCheck.decoder] = HealthEvidence.codecIdentified;
        }
      }
    } else if (source?.enabled != true || manager == null || source == null) {
      checks[MediaCheck.file] = HealthEvidence.noRoute;
    } else if (canCheckSource(source)) {
      checks[MediaCheck.file] = await _listResource(manager, resource);
    } else if (source.remote != null || source.remoteAccess != null) {
      final remote = await manager.remoteSettings;
      final route = source.remote == null
          ? source.remoteAccess
          : remote.routeFor(source.remote);
      checks[MediaCheck.file] = HealthEvidence.unchecked;
      if (route == null) {
        checks[MediaCheck.relayPath] = HealthEvidence.noRoute;
      } else {
        await Future.wait([
          if (route.mode != RemoteConnectionMode.remoteOnly)
            RemoteTransport.selector
                .localAvailable(
                  source.id,
                  route,
                  policy: remote.network.runtimePolicy,
                  staleRemote: false,
                )
                .then(
                  (reachable) => checks[MediaCheck.directPath] = reachable
                      ? HealthEvidence.directReachable
                      : HealthEvidence.directUnavailable,
                ),
          if (route.mode != RemoteConnectionMode.localOnly)
            (() async {
              final host = route.outbound['server'];
              final port = route.outbound['server_port'];
              final tls = route.outbound['tls'];
              if (!route.remoteReady ||
                  host is! String ||
                  port is! int ||
                  tls is! Map ||
                  tls['server_name'] is! String) {
                checks[MediaCheck.relayPath] = HealthEvidence.noRoute;
                return;
              }
              checks[MediaCheck.relayPath] = await _probeRelay({
                'host': host,
                'port': port,
                'tlsServerName': tls['server_name'],
              });
            })(),
        ]);
      }
    } else {
      checks[MediaCheck.file] = HealthEvidence.unchecked;
    }
    final file = checks[MediaCheck.file]!;
    final decoder = checks[MediaCheck.decoder]!;
    final route =
        checks[MediaCheck.directPath] == HealthEvidence.directReachable ||
        checks[MediaCheck.relayPath] == HealthEvidence.relayEntryReachable;
    final evidence = file.status.hasIssue
        ? file
        : decoder.status.hasIssue
        ? decoder
        : !route && checks.containsKey(MediaCheck.relayPath)
        ? checks[MediaCheck.relayPath]!
        : !route && checks.containsKey(MediaCheck.directPath)
        ? checks[MediaCheck.directPath]!
        : HealthEvidence.codecUnverified;
    return HealthReading(
      evidence.status,
      evidence,
      checks: Map.unmodifiable(checks),
      codecs: List.unmodifiable(codecs),
    );
  }

  Future<List<String>> _probeLocalCodecs(String path) async {
    final processor = MediaProcessingService.sharedProcessor;
    try {
      if (!processor.available) return const [];
      final probe = await processor.probe(
        path,
        timeout: const Duration(seconds: 3),
      );
      final codecName = RegExp(r'^[a-z0-9_]{1,32}$');
      return probe.streams
          .where((stream) => stream.type == 'audio' || stream.type == 'video')
          .map((stream) => stream.codec)
          .where(codecName.hasMatch)
          .toSet()
          .take(8)
          .toList(growable: false);
    } catch (_) {
      return const [];
    }
  }

  Future<HealthEvidence> _inspectLocalFile(String path) async {
    try {
      final file = await File(path).open();
      await file.close();
      return HealthEvidence.fileReachable;
    } on FileSystemException catch (error) {
      return switch (error.osError?.errorCode) {
        2 || 3 => HealthEvidence.fileMissing,
        5 || 13 => HealthEvidence.accessDenied,
        _ => HealthEvidence.checkFailed,
      };
    }
  }

  Future<HealthEvidence> _listResource(
    SourceManager manager,
    ResourceRef resource,
  ) async {
    try {
      final parent = await manager.parent(resource);
      if (parent == null) return HealthEvidence.unchecked;
      int? offset = 0;
      for (var page = 0; page < 3 && offset != null; page++) {
        final result = await manager.browse(
          resource.instanceId,
          BrowseRequest(node: parent, offset: offset, limit: 100),
        );
        if (result.entries.any(
          (item) => !item.isFolder && item.ref.id == resource.id,
        )) {
          return HealthEvidence.fileReachable;
        }
        if (result.nextOffset != null && result.nextOffset! <= offset) break;
        offset = result.nextOffset;
      }
      // An empty listing cannot prove a missing item when a provider applies
      // server-side visibility or filters. The playback error remains evidence.
      return HealthEvidence.unchecked;
    } catch (error) {
      return HealthEvidence.fromFailure(error);
    }
  }

  Future<HealthReading> _subscription(bool refresh) async {
    if (space == null || sources == null) return _unknown();
    if (space!.accountId == null) return _unconfigured();
    if (!refresh) return _unknown();
    return _billingCheck ??= _readEntitlements().whenComplete(
      () => _billingCheck = null,
    );
  }

  Future<HealthReading> _readEntitlements() async {
    final remote = await sources!.remoteSettings;
    final account = remote.account;
    final spaceId = account.syncSpaceId;
    if (spaceId == null || !account.signedIn) return _unconfigured();
    final summary = await account.relayEntitlements();
    if (summary['spaceId'] != spaceId ||
        remote.account.syncSpaceId != spaceId) {
      return _unknown();
    }
    if (summary['enabled'] == false) return _unconfigured();
    final remaining = (summary['period'] as Map?)?['availableBytes'] as num?;
    final paymentIssue =
        (summary['entitlement'] as Map?)?['paymentIssue'] == true;
    return HealthReading(
      paymentIssue || remaining != null && remaining <= 0
          ? HealthStatus.attention
          : HealthStatus.healthy,
      paymentIssue
          ? HealthEvidence.paymentIssue
          : remaining != null && remaining <= 0
          ? HealthEvidence.quotaExhausted
          : HealthEvidence.recorded,
      remainingBytes: remaining?.toInt(),
    );
  }

  Future<HealthReading> _playback() async {
    int? free;
    try {
      free = await const MethodChannel('openplayx/transfer_storage')
          .invokeMethod<int>('availableBytes');
    } catch (_) {
      // Some runners do not expose volume capacity.
    }
    final low = free != null && free < 512 * 1024 * 1024;
    return HealthReading(
      !playbackEngineSupported
          ? HealthStatus.unavailable
          : low
          ? HealthStatus.attention
          : free == null
          ? HealthStatus.unknown
          : HealthStatus.healthy,
      !playbackEngineSupported
          ? HealthEvidence.engineUnsupported
          : low
          ? HealthEvidence.storageLow
          : free == null
          ? HealthEvidence.storageUnknown
          : HealthEvidence.recorded,
      availableBytes: free,
    );
  }

  HealthReading _unknown() =>
      HealthReading(HealthStatus.unknown, HealthEvidence.unchecked);
  HealthReading _unconfigured() =>
      HealthReading(HealthStatus.unconfigured, HealthEvidence.none);
}

class DiagnosticEnvironment {
  const DiagnosticEnvironment({
    required this.platform,
    this.osVersion,
    this.appVersion,
  });

  final String platform;
  final String? osVersion, appVersion;

  static Future<DiagnosticEnvironment> read() async {
    final device = await DeviceDescriptor.current().timeout(
      SystemHealth.timeout,
      onTimeout: DeviceDescriptor.fallback,
    );
    return DiagnosticEnvironment(
      platform: AppPlatform.operatingSystem,
      osVersion: device.osVersion,
      appVersion: device.appVersion,
    );
  }

  Map<String, String> toJson() => {
    'platform': platform,
    'os_version': ?osVersion,
    'app_version': ?appVersion,
  };
}

String encodeHealthReport(
  Map<HealthArea, HealthReading> readings, {
  DiagnosticEnvironment? environment,
  HealthEvidence? playbackFailure,
  HealthReading? sourceProbe,
  HealthReading? mediaReading,
}) => const JsonEncoder.withIndent('  ').convert({
  'schema_version': 1,
  'environment': ?environment?.toJson(),
  if (playbackFailure != null) 'playback_failure': playbackFailure.name,
  if (sourceProbe != null) 'selected_source_check': sourceProbe.toJson(),
  if (mediaReading != null) 'media_checks': mediaReading.toJson(),
  'checks': {
    for (final entry in readings.entries) entry.key.name: entry.value.toJson(),
  },
});
