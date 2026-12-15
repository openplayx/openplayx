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

HealthReading externalHealth(PluginManager? manager) {
  if (manager == null || manager.snapshots.isEmpty) {
    return HealthReading(HealthStatus.unknown, HealthEvidence.unchecked);
  }
  final configured = [
    for (final plugin in manager.snapshots)
      if ((plugin.definition.category == PluginCategory.model ||
              plugin.definition.location == ExecutionLocation.selfHosted ||
              plugin.definition.location == ExecutionLocation.cloudApi) &&
          plugin.definition.sourceKind == null &&
          plugin.definition.category != PluginCategory.metadata &&
          plugin.enabled)
        ...plugin.instances.where(
          (instance) => instance.enabled && instance.configured,
        ),
  ];
  if (configured.isEmpty) {
    return HealthReading(HealthStatus.unconfigured, HealthEvidence.none);
  }
  final affected = configured
      .where(
        (instance) =>
            instance.state.needsAttention ||
            instance.health == InstanceHealth.failing,
      )
      .length;
  final verified = configured.every(
    (instance) =>
        instance.state == PluginRuntimeState.ready &&
        (instance.health == InstanceHealth.lastOk ||
            instance.health == InstanceHealth.local),
  );
  return HealthReading(
    affected > 0
        ? HealthStatus.attention
        : verified
        ? HealthStatus.healthy
        : HealthStatus.unknown,
    affected > 0 || verified
        ? HealthEvidence.recorded
        : HealthEvidence.unchecked,
    configured: configured.length,
    affected: affected,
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
  final instances = <Future<HealthEvidence> Function()>[];
  var skipped = 0;
  if (config?.configured == true &&
      manager?.pluginEnabled('model.llm') != false) {
    if (config!.usePlatform ||
        !config.cloudAllowed &&
            !AssistantConfig.isLoopback(
              Uri.tryParse(config.effectiveEndpoint) ?? Uri(),
            )) {
      skipped++;
    } else {
      instances.add(() => _modelMetadata(modelStore!, config));
    }
  }
  if (registry != null) {
    if (!registry.loaded) await registry.load();
    for (final service in registry.services) {
      if (ConnectorMcpServices.owns(service.id) ||
          OfficialProvider.forService(service.id) != null ||
          instances.length >= 3) {
        skipped++;
        continue;
      }
      instances.add(() => _mcpMetadata(registry, service));
    }
  }
  if (instances.isEmpty && skipped == 0) return externalHealth(manager);
  final results = await Future.wait([for (final check in instances) check()]);
  final affected = results.where((result) => result.status.hasIssue);
  final evidence =
      affected.firstOrNull ??
      (results.isNotEmpty &&
              skipped == 0 &&
              results.every(
                (result) => result == HealthEvidence.externalVerified,
              )
          ? HealthEvidence.externalVerified
          : results.contains(HealthEvidence.timedOut)
          ? HealthEvidence.timedOut
          : HealthEvidence.unchecked);
  return HealthReading(
    evidence.status,
    evidence,
    configured: results.length + skipped,
    affected: affected.length,
  );
}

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
  } catch (_) {
    return HealthEvidence.checkFailed;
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
      if (response.statusCode != 200) return HealthEvidence.unchecked;
      final body = <int>[];
      await for (final part in response) {
        if (body.length + part.length > 1024 * 1024) {
          return HealthEvidence.unchecked;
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
  } on TimeoutException {
    return HealthEvidence.timedOut;
  } catch (_) {
    return HealthEvidence.checkFailed;
  } finally {
    client.close(force: true);
  }
}
