import 'dart:async';
import 'dart:io';

import '../../../core/capabilities/source_capability.dart';
import '../../../data/analytics/analytics_service.dart';
import '../../../data/analytics/failure_category.dart';
import '../../../data/configuration/configuration_database.dart';
import 'connector_mcp.dart';
import 'external_service_registry.dart';
import 'mcp_client.dart';
import 'official_provider.dart';
import '../tools/tool_registry.dart';
import '../../../l10n/l10n.dart';

/// What an address turned out to be after the MCP handshake.
class ExternalServiceProbe {
  const ExternalServiceProbe({
    required this.baseUrl,
    required this.endpoint,
    required this.serverName,
    required this.title,
    required this.version,
    required this.tools,
    this.toolDefs = const [],
  });

  /// Full tool definitions as listed by the service.
  final List<Map<String, dynamic>> toolDefs;

  /// Service root (without the MCP path).
  final String baseUrl;

  /// The MCP endpoint that answered.
  final String endpoint;
  final String serverName;
  final String title;
  final String version;
  final List<String> tools;
}

class ExternalServiceException implements Exception {
  const ExternalServiceException(this.message, {this.code});
  final String message;
  final String? code;
  @override
  String toString() => message;
}

/// Configures a custom external capability from its address and token: the
/// App connects over MCP (Streamable HTTP), reads `serverInfo` and the tool
/// list, and saves the service in [ExternalServiceRegistry]. The user never
/// picks a service type.
class ExternalServiceSetup {
  ExternalServiceSetup({
    required this.registry,
    HttpClient Function()? http,
    this.timeout = const Duration(seconds: 10),
  }) : _http = http ?? HttpClient.new,
       official = OfficialProviderClient(http: http, timeout: timeout);

  final ExternalServiceRegistry registry;
  final HttpClient Function() _http;
  final Duration timeout;
  final OfficialProviderClient official;

  /// MCP paths tried in order (torrent-search / ASR use /mcp, the
  /// BitTorrent server keeps its API under /api).
  static const _paths = ['/mcp', '/api/mcp'];

  /// Loopback, RFC 1918 / unique-local addresses and .local/.lan names: the
  /// only hosts plain HTTP is accepted for.
  static bool isLanHost(String host) {
    final h = host.toLowerCase();
    if (h == 'localhost' || h.endsWith('.local') || h.endsWith('.lan')) {
      return true;
    }
    final v4 = RegExp(r'^(\d+)\.(\d+)\.\d+\.\d+$').firstMatch(h);
    if (v4 != null) {
      final a = int.parse(v4.group(1)!), b = int.parse(v4.group(2)!);
      return a == 10 ||
          a == 127 ||
          (a == 172 && b >= 16 && b <= 31) ||
          (a == 192 && b == 168);
    }
    return h.contains(':') &&
        (h == '::1' || h.startsWith('fd') || h.startsWith('fc'));
  }

  /// Accepts a pasted root or MCP URL; returns the service root.
  static Uri normalize(String raw) {
    var text = raw.trim();
    while (text.endsWith('/')) {
      text = text.substring(0, text.length - 1);
    }
    for (final suffix in ['/api/mcp', '/mcp']) {
      if (text.endsWith(suffix)) {
        text = text.substring(0, text.length - suffix.length);
        break;
      }
    }
    final uri = Uri.tryParse(text);
    if (uri == null ||
        !(uri.scheme == 'https' || uri.scheme == 'http') ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        uri.hasQuery ||
        uri.hasFragment ||
        (uri.path.isNotEmpty && uri.path != '/')) {
      throw ExternalServiceException(
        appStrings.errExtRootAddress,
        code: 'invalid_url',
      );
    }
    if (uri.scheme == 'http' && !isLanHost(uri.host)) {
      throw ExternalServiceException(
        appStrings.errExtHttpsRequired,
        code: 'https_required',
      );
    }
    return uri.replace(path: '');
  }

  Future<ExternalServiceProbe> probe(String rawUrl, String token) async {
    final timer = Stopwatch()..start();
    String? failure;
    try {
      return await _probeAddress(rawUrl, token);
    } catch (error) {
      failure = analyticsFailureCategory(
        error is ExternalServiceException ? error.code : null,
      );
      rethrow;
    } finally {
      unawaited(AnalyticsService.instance.capture('mcp_probe_completed', {
        'duration_ms': timer.elapsedMilliseconds,
        'status': failure == null ? 'success' : 'failed',
        if (failure != null) 'error_category': failure,
      }));
    }
  }

  Future<ExternalServiceProbe> _probeAddress(String rawUrl, String token) async {
    final base = normalize(rawUrl);
    return _probe(base, [
      for (final p in _paths) base.replace(path: p),
    ], token.trim());
  }

  /// A Connector MCP server, through its Relay route.
  Future<ExternalServiceProbe> _probeConnector(
    ExternalService service,
    String token,
  ) async {
    final connector = ConnectorMcpServices.current;
    final entry = connector?.entryFor(service.id);
    if (connector == null || entry == null) {
      throw ExternalServiceException(appStrings.extRemoved, code: 'removed');
    }
    // Use either a decrypted shared token or one entered on this device.
    if (token.trim().isEmpty) {
      throw ExternalServiceException(
        appStrings.errExtConnectorKeyMissing,
        code: 'token_missing',
      );
    }
    final ConnectorMcpRoute route;
    try {
      route = await connector.open(service.id);
    } on McpException catch (e) {
      throw ExternalServiceException(
        e.code == 'unreachable'
            ? _unreachable(e.message)
            : appStrings.extRemoved,
        code: e.code == 'unreachable' ? 'unreachable' : 'removed',
      );
    }
    try {
      return await _probe(
        Uri.parse(service.baseUrl),
        ConnectorMcpServices.endpoints(entry),
        token.trim(),
        http: route.client,
      );
    } on PluginException catch (e) {
      // Raised by the route itself while connecting (network policy, a
      // Relay that refused the session).
      throw ExternalServiceException(
        _unreachable(e.message),
        code: 'unreachable',
      );
    } finally {
      route.close();
    }
  }

  /// The reason a Connector route failed is worth showing: there is no
  /// address the user could have mistyped.
  static String _unreachable(String? detail) =>
      detail == null || detail.trim().isEmpty
      ? appStrings.errExtUnreachable
      : '${appStrings.errExtUnreachable} (${detail.trim()})';

  Future<ExternalServiceProbe> _probe(
    Uri base,
    List<Uri> endpoints,
    String secret, {
    HttpClient Function()? http,
  }) async {
    var rejected = false;
    for (final endpoint in endpoints) {
      final client = McpClient(
        endpoint: endpoint,
        token: secret,
        http: (http ?? _http)(),
        timeout: timeout,
      );
      try {
        final info = await client.initialize();
        final listed = await client.listTools();
        final defs = [
          for (final t in listed)
            if (t['name'] is String)
              {
                'name': t['name'],
                if (t['title'] is String) 'title': t['title'],
                if (t['description'] is String) 'description': t['description'],
                if (t['inputSchema'] is Map) 'inputSchema': t['inputSchema'],
                if (t['annotations'] is Map) 'annotations': t['annotations'],
              },
        ];
        final name = info['name'] is String ? info['name'] as String : '';
        return ExternalServiceProbe(
          baseUrl: base.toString(),
          endpoint: endpoint.toString(),
          serverName: name,
          title: info['title'] is String ? info['title'] as String : name,
          version: info['version'] is String ? info['version'] as String : '',
          tools: [for (final d in defs) d['name'] as String],
          toolDefs: defs,
        );
      } on McpException catch (e) {
        switch (e.code) {
          // Another app on this path (e.g. a WebUI) may also refuse us.
          case 'unauthorized':
            rejected = true;
          // Not an MCP endpoint at this path: try the next one.
          case 'http_404' || 'http_405' || 'invalid_response':
            break;
          case 'timeout':
            throw ExternalServiceException(
              appStrings.errExtTimeout,
              code: 'timeout',
            );
          case 'unreachable':
            throw ExternalServiceException(
              http == null
                  ? appStrings.errExtUnreachable
                  : _unreachable(e.message),
              code: 'unreachable',
            );
          case 'tls_failed':
            throw ExternalServiceException(
              appStrings.errExtTls,
              code: 'tls_failed',
            );
          case 'response_too_large':
            throw ExternalServiceException(
              appStrings.errExtTooLarge,
              code: 'incompatible',
            );
          default:
            throw ExternalServiceException(
              e.code.startsWith('rpc_')
                  ? appStrings.errExtRejected(e.message ?? e.code)
                  : appStrings.errExtError(e.code),
              code: e.code.startsWith('rpc_') ? 'incompatible' : e.code,
            );
        }
      } finally {
        client.close();
      }
    }
    if (rejected && secret.isEmpty) {
      throw ExternalServiceException(
        appStrings.errExtTokenRequired,
        code: 'token_missing',
      );
    }
    throw ExternalServiceException(
      rejected ? appStrings.errExtTokenInvalid : appStrings.errExtNoMcp,
      code: rejected ? 'unauthorized' : 'incompatible',
    );
  }

  /// Saves a probed service. The same address again updates it instead of
  /// adding a duplicate.
  Future<ExternalService> save(
    ExternalServiceProbe probe,
    String token, {
    String? name,
    bool allowAiOnInsert = true,
  }) async {
    if (!registry.loaded) await registry.load();
    final existing = registry.byBaseUrl(probe.baseUrl);
    final label = name?.trim().isNotEmpty == true
        ? name!.trim()
        : existing?.name ??
              (probe.title.isNotEmpty
                  ? probe.title
                  : Uri.parse(probe.baseUrl).host);
    final service = ExternalService(
      id: existing?.id ?? ExternalServiceRegistry.newId(),
      name: label,
      baseUrl: probe.baseUrl,
      endpoint: probe.endpoint,
      serverName: probe.serverName,
      serverTitle: probe.title,
      version: probe.version,
      tools: probe.tools,
      toolDefs: probe.toolDefs,
      available: true,
      checkedAt: DateTime.now(),
      lastErrorCode: null,
      aiEnabled: existing?.aiEnabled ?? allowAiOnInsert,
    );
    await registry.save(service, token: token, trackMcpConfiguration: true);
    return service;
  }

  /// Installs the public providers once without sending a network request.
  /// Removing one after setup keeps it off until explicitly added again.
  Future<void> ensurePublicProviders() async {
    if (!registry.loaded) await registry.load();
    const namespace = 'external_presets';
    for (final provider in OfficialProvider.values.where((p) => p.isPublic)) {
      final seeded = ConfigurationDatabase.readSetting(
        registry.db,
        namespace,
        provider.id,
      );
      if (seeded == true) continue;
      if (registry.get(provider.id) == null) {
        await registry.save(provider.connection(verified: false));
      }
      ConfigurationDatabase.writeSetting(
        registry.db,
        namespace,
        provider.id,
        true,
      );
    }
  }

  Future<ExternalService> connectOfficial(
    OfficialProvider provider, {
    String key = '',
    bool Function()? active,
  }) async {
    final token = key.trim();
    await verifyOfficial(provider, token);
    if (active != null && !active()) throw const ToolFailure('cancelled');
    final service = provider.connection();
    if (provider.needsKey) {
      await registry.saveForSession(
        service,
        token,
        activateWebSearch: provider == OfficialProvider.tavily,
      );
    } else {
      await registry.save(service);
    }
    return service;
  }

  /// Tests credentials without changing the current service or search mode.
  Future<void> verifyOfficial(OfficialProvider provider, String key) async {
    final token = key.trim();
    if (provider.needsKey && token.isEmpty) {
      throw ExternalServiceException(
        appStrings.errExtTokenRequired,
        code: 'token_missing',
      );
    }
    await _verifyOfficial(provider, token);
  }

  Future<void> _verifyOfficial(OfficialProvider provider, String token) async {
    try {
      await official.verify(provider, token);
    } on ToolFailure catch (e) {
      throw ExternalServiceException(switch (e.code) {
        'external_timeout' => appStrings.errExtTimeout,
        'external_unreachable' => appStrings.errExtUnreachable,
        'external_unauthorized' => appStrings.errExtTokenInvalid,
        'quota_exceeded' => appStrings.extOfficialQuota,
        'external_response_too_large' => appStrings.errExtTooLarge,
        _ => appStrings.errExtError(e.code),
      }, code: e.code);
    }
  }

  Future<ExternalService> _recheckOfficial(
    OfficialProvider provider,
    ExternalService service,
    String token,
  ) async {
    ExternalServiceException? error;
    try {
      await _verifyOfficial(provider, token);
    } on ExternalServiceException catch (e) {
      error = e;
    }
    final current = registry.get(service.id);
    if (current == null) {
      throw ExternalServiceException(appStrings.extRemoved, code: 'removed');
    }
    if (current.checkedAt != service.checkedAt) return current;
    final next = current.copyWith(
      available: error == null,
      checkedAt: DateTime.now(),
      lastErrorCode: error?.code,
      clearError: error == null,
    );
    if (provider.needsKey) {
      await registry.saveForSession(next, token);
    } else {
      await registry.save(next);
    }
    if (error != null) throw error;
    return next;
  }

  /// Connects again with the stored token and refreshes tools and status.
  Future<ExternalService> recheck(ExternalService service) async {
    final token = await registry.token(service.id) ?? '';
    final provider = OfficialProvider.forService(service.id);
    if (provider != null) return _recheckOfficial(provider, service, token);
    try {
      final probe = ConnectorMcpServices.owns(service.id)
          ? await _probeConnector(service, token)
          : await _probeAddress(service.baseUrl, token);
      final next = service.copyWith(
        endpoint: probe.endpoint,
        serverName: probe.serverName,
        serverTitle: probe.title,
        version: probe.version,
        tools: probe.tools,
        toolDefs: probe.toolDefs,
        available: true,
        checkedAt: DateTime.now(),
        clearError: true,
      );
      await registry.save(next);
      return next;
    } on ExternalServiceException catch (e) {
      await registry.save(
        service.copyWith(
          available: false,
          checkedAt: DateTime.now(),
          lastErrorCode: e.code,
        ),
      );
      rethrow;
    }
  }
}
