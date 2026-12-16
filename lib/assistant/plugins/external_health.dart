import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../../capabilities/diagnostics/system_health.dart';
import '../conversation/assistant_store.dart';
import 'external/connector_mcp.dart';
import 'external/external_service_registry.dart';
import 'external/external_service_setup.dart';
import 'external/official_provider.dart';
import 'plugin_catalog.dart';
import 'plugin_manager.dart';

bool _isExternalPlugin(PluginSnapshot plugin) =>
    (plugin.definition.category == PluginCategory.model ||
        plugin.definition.location == ExecutionLocation.selfHosted ||
        plugin.definition.location == ExecutionLocation.cloudApi) &&
    plugin.definition.sourceKind == null &&
    plugin.definition.category != PluginCategory.metadata &&
    plugin.enabled;

ExternalServiceHealthItem _snapshotItem(
  PluginSnapshot plugin,
  PluginInstanceView instance,
) {
  final (status, evidence) =
      instance.state.needsAttention ||
          instance.health == InstanceHealth.failing
      ? (HealthStatus.attention, HealthEvidence.checkFailed)
      : instance.state == PluginRuntimeState.ready &&
            (instance.health == InstanceHealth.lastOk ||
                instance.health == InstanceHealth.local)
      ? (HealthStatus.healthy, HealthEvidence.recorded)
      : (HealthStatus.unknown, HealthEvidence.unchecked);
  final pluginId = plugin.definition.id;
  final serviceId = pluginId.startsWith('ext:')
      ? pluginId.substring(4)
      : instance.id.startsWith('ext:')
      ? instance.id.substring(4)
      : null;
  final name = instance.name.trim().isNotEmpty
      ? instance.name.trim()
      : plugin.definition.name;
  return ExternalServiceHealthItem(
    id: '$pluginId:${instance.id}',
    name: name,
    status: status,
    evidence: evidence,
    pluginId: pluginId,
    serviceId: serviceId,
  );
}

HealthReading externalHealth(PluginManager? manager) {
  if (manager == null || manager.snapshots.isEmpty) {
    return HealthReading(HealthStatus.unknown, HealthEvidence.unchecked);
  }
  final items = <ExternalServiceHealthItem>[
    for (final plugin in manager.snapshots)
      if (_isExternalPlugin(plugin))
        for (final instance in plugin.instances)
          if (instance.enabled && instance.configured)
            _snapshotItem(plugin, instance),
  ];
  if (items.isEmpty) {
    return HealthReading(HealthStatus.unconfigured, HealthEvidence.none);
  }
  final affected = items.where((item) => item.status.hasIssue).length;
  final verified = items.every((item) => item.status == HealthStatus.healthy);
  return HealthReading(
    affected > 0
        ? HealthStatus.attention
        : verified
        ? HealthStatus.healthy
        : HealthStatus.unknown,
    affected > 0 || verified
        ? HealthEvidence.recorded
        : HealthEvidence.unchecked,
    configured: items.length,
    affected: affected,
    services: items,
  );
}

// Use only metadata endpoints. A provider whose model directory is unavailable
// remains unverified. Connector/official checks can consume metered traffic.
Future<HealthReading> probeExternalHealth({
  required PluginManager? manager,
  required AssistantStore? modelStore,
  required ExternalServiceRegistry? registry,
}) async {
  final config = modelStore?.loadConfig();
  final checks = <Future<ExternalServiceHealthItem> Function()>[];
  final staticItems = <ExternalServiceHealthItem>[];
  var skipped = 0;

  if (config?.configured == true &&
      manager?.pluginEnabled('model.llm') != false) {
    final host = Uri.tryParse(config!.effectiveEndpoint)?.host ?? '';
    final modelName = host.isEmpty
        ? config.effectiveModel
        : '${config.effectiveModel} · $host';
    if (config.usePlatform ||
        !config.cloudAllowed &&
            !AssistantConfig.isLoopback(
              Uri.tryParse(config.effectiveEndpoint) ?? Uri(),
            )) {
      skipped++;
      staticItems.add(
        ExternalServiceHealthItem(
          id: 'model.llm',
          name: modelName.isEmpty ? 'LLM' : modelName,
          status: HealthStatus.unknown,
          evidence: HealthEvidence.unchecked,
          pluginId: 'model.llm',
        ),
      );
    } else {
      checks.add(() async {
        final evidence = await _modelMetadata(modelStore!, config);
        return ExternalServiceHealthItem(
          id: 'model.llm',
          name: modelName.isEmpty ? 'LLM' : modelName,
          status: evidence.status,
          evidence: evidence,
          pluginId: 'model.llm',
        );
      });
    }
  }

  if (registry != null) {
    if (!registry.loaded) await registry.load();
    for (final service in registry.services) {
      if (ConnectorMcpServices.owns(service.id) ||
          OfficialProvider.forService(service.id) != null ||
          checks.length >= 3) {
        skipped++;
        final evidence = _skippedServiceEvidence(service);
        staticItems.add(
          ExternalServiceHealthItem(
            id: 'ext:${service.id}',
            name: service.displayName,
            status: evidence.status,
            evidence: evidence,
            pluginId: 'ext:${service.id}',
            serviceId: service.id,
          ),
        );
        continue;
      }
      checks.add(() async {
        final evidence = await _mcpMetadata(registry, service);
        return ExternalServiceHealthItem(
          id: 'ext:${service.id}',
          name: service.displayName,
          status: evidence.status,
          evidence: evidence,
          pluginId: 'ext:${service.id}',
          serviceId: service.id,
        );
      });
    }
  }

  if (checks.isEmpty && skipped == 0) return externalHealth(manager);
  final probed = await Future.wait([for (final check in checks) check()]);
  final allItems = [...probed, ...staticItems];
  final results = [for (final item in probed) item.evidence];
  final affectedItems = allItems.where((item) => item.status.hasIssue).toList();
  final evidence =
      affectedItems.map((item) => item.evidence).firstOrNull ??
      (results.isNotEmpty &&
              skipped == 0 &&
              results.every(
                (result) => result == HealthEvidence.externalVerified,
              )
          ? HealthEvidence.externalVerified
          : allItems.any(
              (item) => item.evidence == HealthEvidence.networkUnavailable,
            )
          ? HealthEvidence.networkUnavailable
          : allItems.any((item) => item.evidence == HealthEvidence.timedOut)
          ? HealthEvidence.timedOut
          : HealthEvidence.unchecked);
  return HealthReading(
    evidence.status,
    evidence,
    configured: allItems.length,
    affected: affectedItems.length,
    services: allItems,
  );
}

HealthEvidence _skippedServiceEvidence(ExternalService service) =>
    switch (service.status) {
      ExternalServiceStatus.available => HealthEvidence.unchecked,
      ExternalServiceStatus.needsAuth => HealthEvidence.accessDenied,
      ExternalServiceStatus.connectionFailed =>
        service.lastErrorCode == 'timeout' ||
                service.lastErrorCode == 'external_timeout'
            ? HealthEvidence.timedOut
            : HealthEvidence.networkUnavailable,
      ExternalServiceStatus.unknown => HealthEvidence.unchecked,
    };

HealthEvidence classifyExternalError(Object error) => switch (error) {
  ExternalServiceException(
    code: 'unauthorized' || 'token_missing' || 'external_unauthorized',
  ) =>
    HealthEvidence.accessDenied,
  ExternalServiceException(code: 'timeout' || 'external_timeout') ||
  TimeoutException() => HealthEvidence.timedOut,
  ExternalServiceException(
    code: 'unreachable' ||
        'tls_failed' ||
        'network_unavailable' ||
        'external_unreachable',
  ) ||
  SocketException() ||
  HttpException() ||
  HandshakeException() => HealthEvidence.networkUnavailable,
  ExternalServiceException(code: 'incompatible') ||
  FormatException() => HealthEvidence.externalIncompatible,
  _ => HealthEvidence.checkFailed,
};

Future<HealthEvidence> _mcpMetadata(
  ExternalServiceRegistry registry,
  ExternalService service,
) async {
  final token = await registry.token(service.id);
  if (token == null || token.trim().isEmpty) return HealthEvidence.accessDenied;
  try {
    final info = await ExternalServiceSetup(
      registry: registry,
      timeout: const Duration(seconds: 2),
    ).probe(service.baseUrl, token);
    return service.tools.every(info.tools.contains)
        ? HealthEvidence.externalVerified
        : HealthEvidence.externalIncompatible;
  } catch (error) {
    return classifyExternalError(error);
  }
}

Future<HealthEvidence> _modelMetadata(
  AssistantStore store,
  AssistantConfig config,
) async {
  final limit = const Duration(seconds: 4);
  final client = HttpClient()..connectionTimeout = limit;
  try {
    config.validate();
    final key = await store.key(config);
    if (key.isEmpty) return HealthEvidence.accessDenied;
    final uri = Uri.parse(config.effectiveEndpoint);
    final target = uri.replace(
      path: '${uri.path.replaceFirst(RegExp(r'/+$'), '')}/models',
    );
    return await (() async {
      final request = await client.getUrl(target);
      request.followRedirects = false;
      request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $key');
      final response = await request.close();
      if (response.statusCode == 401 || response.statusCode == 403) {
        return HealthEvidence.accessDenied;
      }
      if (response.statusCode == 404 || response.statusCode == 405) {
        return HealthEvidence.externalIncompatible;
      }
      if (response.statusCode != 200) return HealthEvidence.unchecked;
      final body = <int>[];
      await for (final part in response) {
        if (body.length + part.length > 1024 * 1024) {
          return HealthEvidence.externalIncompatible;
        }
        body.addAll(part);
      }
      final payload = jsonDecode(utf8.decode(body));
      if (payload is! Map || payload['data'] is! List) {
        return HealthEvidence.externalIncompatible;
      }
      final models = payload['data'] as List<dynamic>;
      return models.whereType<Map<dynamic, dynamic>>().any(
            (model) => model['id'] == config.effectiveModel,
          )
          ? HealthEvidence.externalVerified
          : HealthEvidence.externalIncompatible;
    })().timeout(limit);
  } catch (error) {
    return classifyExternalError(error);
  } finally {
    client.close(force: true);
  }
}
