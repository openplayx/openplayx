import 'dart:async';
import 'dart:io';

import '../../../capabilities/sources/source_manager.dart';
import '../../../core/capabilities/source_capability.dart';
import '../../../data/remote_access/discovered_source.dart';
import '../../../data/remote_access/remote_transport.dart';
import 'external_service_registry.dart';
import 'mcp_client.dart';

/// An open Relay route to one Connector MCP server. Every [client] connects
/// only to that service; [close] releases the route.
class ConnectorMcpRoute {
  ConnectorMcpRoute(this._lease);
  final RemotePathLease _lease;

  HttpClient client() {
    final http = HttpClient();
    _lease.configure(http);
    return http;
  }

  void close() => _lease.close();
}

/// MCP servers that the Space's Connectors publish (service type `mcp`)
/// become external capabilities (AI → 外部能力) on every device of the
/// Space: no address or token to type in. The bearer token comes sealed
/// with the Space key, and requests travel over the Relay route of that
/// service, so they work wherever the device is.
///
/// Such services are kept in [ExternalServiceRegistry] under
/// `connector:<space>/<connector>/<service>` and follow the directory:
/// they appear, change and disappear with the Connector's service.
class ConnectorMcpServices {
  ConnectorMcpServices(this.sources);

  final SourceManager sources;

  /// Set once by the assistant; null while no Connector bridge exists.
  static ConnectorMcpServices? current;

  static const prefix = 'connector:';
  static bool owns(String serviceId) => serviceId.startsWith(prefix);
  static String idFor(DiscoveredSource entry) => '$prefix${entry.identity}';

  /// The default MCP paths tried when the Connector published none.
  static const paths = ['/mcp', '/api/mcp'];

  DiscoveredSource? entryFor(String serviceId) => sources.discoveredSources
      .where((s) => s.isMcp && idFor(s) == serviceId)
      .firstOrNull;

  /// What the Connector says [serviceId] is for; empty when unknown.
  List<String> categories(String serviceId) =>
      entryFor(serviceId)?.categories ?? const [];

  /// A finished download of [serviceId] as an entry of the source that shares
  /// its download folder, so it plays without being copied. Null when the
  /// Connector publishes no location, or this device has no such enabled
  /// source or may not open that folder.
  SourceEntry? downloaded(String serviceId, String relativePath, {int? size}) {
    final entry = entryFor(serviceId);
    final path = entry?.downloadedPath(relativePath);
    if (entry == null || path == null) return null;
    final target = entry.downloadLocation!.serviceId;
    final source = sources.configs
        .where(
          (c) =>
              c.enabled &&
              c.isFileSource &&
              c.remote?.proxy == target &&
              c.remote?.accountId == entry.accountId &&
              c.remote?.connectorId == entry.connectorId,
        )
        .firstOrNull;
    if (source == null || !source.allows(path)) return null;
    final root = source.rootPath;
    return SourceEntry(
      ResourceRef(source.id, root == '/' ? '/$path' : '$root/$path'),
      path.split('/').last,
      isFolder: false,
      size: size,
    );
  }

  /// The endpoints to try for [entry]: its published base path, otherwise
  /// the conventional MCP paths.
  static List<Uri> endpoints(DiscoveredSource entry) {
    final base = Uri.parse(entry.applicationAddress());
    return base.path.isNotEmpty && base.path != '/'
        ? [base]
        : [for (final p in paths) base.replace(path: p)];
  }

  /// Opens the Relay route of [serviceId]. Throws [McpException]
  /// (`connector_service_removed`, `unreachable`) when it cannot be used.
  Future<ConnectorMcpRoute> open(String serviceId) async {
    final entry = entryFor(serviceId);
    if (entry == null || !entry.enabled) {
      throw const McpException('connector_service_removed');
    }
    final route = await sources.connectorServiceRoute(entry);
    if (route == null) throw const McpException('unreachable');
    try {
      final lease = await RemoteTransport.acquireRoute(
        id: serviceId,
        address: Uri.parse(entry.applicationAddress())
            .replace(path: '')
            .toString(),
        access: route.$1,
        policy: route.$2,
      );
      return ConnectorMcpRoute(lease);
    } on PluginException catch (e) {
      throw McpException('unreachable', e.message);
    }
  }

  /// Set by the assistant to [follow] its registry. Called on directory and
  /// network changes and whenever 外部能力 opens, so a service that failed
  /// (Connector offline, other network) recovers without a manual re-check.
  Future<void> Function()? refresh;

  final _checking = <String>{};

  /// [sync]s [registry], then re-checks the services that are new, changed
  /// or unavailable; one check per service at a time. Completes when the
  /// checks it started are done.
  Future<void> follow(
    ExternalServiceRegistry registry,
    Future<Object?> Function(ExternalService) recheck,
  ) async {
    final changed = await sync(registry);
    final due = {
      for (final s in changed) s.id: s,
      for (final s in registry.services)
        if (owns(s.id) && !s.available) s.id: s,
    };
    await Future.wait([
      for (final s in due.values)
        if (_checking.add(s.id))
          recheck(s)
              .then((_) {}, onError: (_) {})
              .whenComplete(() => _checking.remove(s.id)),
    ]);
  }

  /// Brings [registry] in line with the Connector directory and returns the
  /// services that are new or changed (to be checked again). Does nothing
  /// until the directory is known, so a slow start never drops services.
  Future<List<ExternalService>> sync(ExternalServiceRegistry registry) async {
    if (!registry.loaded) await registry.load();
    if (!sources.platformSignedIn) {
      for (final s in [...registry.services]) {
        if (owns(s.id)) await registry.remove(s.id);
      }
      return const [];
    }
    if (!sources.discoveredSourcesReady) return const [];
    final active = <String>{};
    final changed = <ExternalService>[];
    for (final entry in sources.discoveredSources) {
      if (!entry.isMcp || !entry.enabled) continue;
      final id = idFor(entry);
      active.add(id);
      final baseUrl = Uri.parse(entry.applicationAddress())
          .replace(path: '')
          .toString();
      final existing = registry.get(id);
      final stored = existing == null ? null : await registry.token(id);
      // Without a Space key, keep credentials entered on this device rather
      // than erasing them on every directory refresh.
      final token = await sources.connectorSecret(entry) ?? stored ?? '';
      if (existing != null &&
          existing.name == entry.name &&
          existing.baseUrl == baseUrl &&
          endpoints(entry).any((e) => e.toString() == existing.endpoint) &&
          stored == token) {
        continue;
      }
      final service = ExternalService(
        id: id,
        name: entry.name,
        baseUrl: baseUrl,
        endpoint: endpoints(entry).first.toString(),
        serverName: existing?.serverName ?? '',
        serverTitle: existing?.serverTitle ?? '',
        version: existing?.version ?? '',
        tools: existing?.tools ?? const [],
        toolDefs: existing?.toolDefs ?? const [],
        available: false,
        checkedAt: existing?.checkedAt,
      );
      await registry.save(service, token: token);
      changed.add(service);
    }
    for (final s in [...registry.services]) {
      if (owns(s.id) && !active.contains(s.id)) await registry.remove(s.id);
    }
    return changed;
  }
}
