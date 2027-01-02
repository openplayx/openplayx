import 'dart:async';
import 'dart:convert';

import '../../../core/capabilities/source_capability.dart';
import '../../../core/models/text_model.dart';
import '../../../data/analytics/activation_analytics.dart';
import '../../../data/analytics/analytics_service.dart';
import '../../../data/analytics/failure_category.dart';
import 'connector_mcp.dart';
import 'external_service_registry.dart';
import 'external_service_setup.dart';
import 'mcp_client.dart';
import 'official_provider.dart';
import '../tools/json_schema_lite.dart';
import '../tools/tool_registry.dart';

/// Offers the tools of user-configured external services (外部能力, MCP over
/// Streamable HTTP) to the assistant and forwards calls to them.
///
/// Each tool is registered under a host alias `mcp_<service>_<tool>` so
/// services never shadow built-in tools or each other. Its own input schema
/// is passed to the model and checked before every call; a schema outside
/// [JsonSchemaLite] leaves the tool unregistered with a recorded reason.
/// Tools not marked read-only ask the user to confirm in the chat first.
class ExternalTools {
  ExternalTools({
    required this.registry,
    required this.setup,
    this.canExecute,
    this.issueReference,
    McpClient Function(Uri endpoint, String token)? client,
  }) : _newClient = client ?? _defaultClient;

  final ToolRegistry registry;
  final ExternalServiceSetup setup;
  final bool Function()? canExecute;

  /// Issues a `ref` for playback_open (see MediaTools.issueReference).
  final Map<String, dynamic> Function(SourceEntry)? issueReference;
  final McpClient Function(Uri endpoint, String token) _newClient;

  static McpClient _defaultClient(Uri endpoint, String token) =>
      McpClient(endpoint: endpoint, token: token);

  ExternalServiceRegistry get services => setup.registry;

  /// Registered alias → (service id, original tool name).
  final _aliases = <String, (String, String)>{};
  final _clients = <String, (String, McpClient)>{};

  /// Connector services hold a Relay route while their client is open;
  /// an idle client is closed so the route does not stay up.
  final _idle = <String, Timer>{};
  static const _idleTimeout = Duration(minutes: 3);

  /// Service id → tool name → why it is not offered.
  final unsupported = <String, Map<String, String>>{};
  StreamSubscription<void>? _changes;

  static const _resultLimit = 20000;

  /// Registers the available services and refreshes remote tool lists.
  /// Public providers have fixed tools and are contacted on demand.
  Future<void> start({bool recheck = true}) async {
    await setup.ensurePublicProviders();
    for (final provider in OfficialProvider.values.where((p) => p.isPublic)) {
      if (registry[provider.enableTool] == null &&
          registry.names.length < ToolRegistry.maxTools) {
        _registerEnable(provider);
      }
    }
    sync();
    _changes ??= services.changes.stream.listen((_) => sync());
    if (recheck) {
      for (final s in services.services) {
        if (OfficialProvider.forService(s.id)?.isPublic == true) continue;
        unawaited(setup.recheck(s).then((_) {}, onError: (_) {}));
      }
    }
  }

  void dispose() {
    unawaited(_changes?.cancel());
    for (final provider in OfficialProvider.values.where((p) => p.isPublic)) {
      registry.unregister(provider.enableTool);
    }
    for (final t in _idle.values) {
      t.cancel();
    }
    _idle.clear();
    for (final (_, c) in _clients.values) {
      c.close();
    }
    _clients.clear();
  }

  static String _slug(String text) =>
      text.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_');

  /// Stable, model-safe alias for [tool] of [service].
  static String alias(ExternalService service, String tool) {
    final id = service.id.replaceAll(RegExp(r'[^a-z0-9]'), '');
    final short = id.length > 6 ? id.substring(id.length - 6) : id;
    final provider = OfficialProvider.forService(service.id);
    if (provider != null) return 'official_${provider.name}_$tool';
    final name = 'mcp_${short}_${_slug(tool)}'.replaceAll(RegExp('_+'), '_');
    return name.length > 64 ? name.substring(0, 64) : name;
  }

  Iterable<String> registeredNames(String serviceId) sync* {
    if (!services.allowsAi(serviceId)) return;
    for (final entry in _aliases.entries) {
      if (entry.value.$1 == serviceId) yield entry.key;
    }
  }

  /// The active search service and the built-in reader for public web pages.
  List<ModelTool> availableWebTools({String? serviceId}) {
    final searchId = serviceId ?? services.webSearchMode.serviceId;
    final available = {for (final tool in registry.available) tool.name: tool};
    return [
      for (final name in [...registeredNames(searchId), 'web_fetch'])
        if (available[name] case final tool?) tool,
    ];
  }

  /// The service a registered alias belongs to (for confirmation cards).
  String? describe(String alias) {
    final target = _aliases[alias];
    if (target == null) return null;
    final s = services.get(target.$1);
    return s == null ? null : '${s.displayName} · ${target.$2}';
  }

  void sync() {
    for (final name in _aliases.keys) {
      registry.unregister(name);
    }
    _aliases.clear();
    unsupported.clear();
    final ids = {for (final s in services.services) s.id};
    _clients.removeWhere((id, entry) {
      final s = services.get(id);
      final stale = !ids.contains(id) || s?.endpoint != entry.$1;
      if (stale) {
        _idle.remove(id)?.cancel();
        entry.$2.close();
      }
      return stale;
    });
    for (final s in services.services) {
      for (final def in s.toolDefs) {
        final tool = def['name'];
        if (tool is! String) continue;
        final reason = _register(s, tool, def);
        if (reason != null) (unsupported[s.id] ??= {})[tool] = reason;
      }
    }
  }

  void _registerEnable(OfficialProvider provider) {
    registry.register(
      RegisteredTool(
        provider.enableTool,
        'Offer to enable ${provider.label} for this request. ${provider.description} '
        'Use only when relevant and unconnected. If declined or unsuccessful, '
        'do not ask again in this turn. If enabled, continue with its search tool.',
        const {},
        (_) async {
          if (!ToolExecution.active || !(canExecute?.call() ?? true)) {
            throw const ToolFailure('cancelled');
          }
          try {
            await setup.connectOfficial(
              provider,
              active: () =>
                  ToolExecution.active && (canExecute?.call() ?? true),
            );
          } on ExternalServiceException {
            throw const ToolFailure('external_provider_error');
          }
          sync();
          return {'provider': provider.label, 'enabled': true};
        },
        available: () => services.get(provider.id) == null,
        confirmation: true,
        readOnly: false,
      ),
    );
  }

  String? _register(ExternalService s, String tool, Map<String, dynamic> def) {
    final raw = def['inputSchema'];
    final schema = raw is Map
        ? Map<String, dynamic>.from(raw)
        : <String, dynamic>{'type': 'object'};
    schema['type'] ??= 'object';
    if (schema['type'] != 'object') return 'input is not an object';
    final problem = JsonSchemaLite.unsupported(schema);
    if (problem != null) return problem;
    final name = alias(s, tool);
    if (_aliases.containsKey(name) || registry[name] != null) {
      return 'name conflict';
    }
    final annotations = def['annotations'] is Map
        ? def['annotations'] as Map
        : const <Object?, Object?>{};
    final readOnly = annotations['readOnlyHint'] == true;
    final text = def['description'] is String
        ? def['description'] as String
        : (def['title'] as String? ?? tool);
    final description = '[External capability: ${s.displayName}] $text';
    final id = s.id;
    final publicProvider = OfficialProvider.forService(id)?.isPublic == true;
    try {
      registry.register(
        RegisteredTool(
          name,
          description.length > 1000
              ? description.substring(0, 1000)
              : description,
          const {},
          (args) => _call(id, tool, args),
          schema: schema,
          readOnly: readOnly,
          confirmation: !readOnly,
          available: () =>
              services.allowsAi(id) &&
              (publicProvider
                  ? services.get(id) != null
                  : services.get(id)?.available == true),
          timeout: const Duration(seconds: 75),
        ),
      );
    } on StateError {
      return 'tool limit reached';
    } on ArgumentError {
      return 'unsupported definition';
    }
    _aliases[name] = (id, tool);
    return null;
  }

  Future<McpClient> _client(ExternalService s) async {
    final token = await services.token(s.id) ?? '';
    final existing = _clients[s.id];
    if (existing != null &&
        existing.$1 == s.endpoint &&
        existing.$2.token == token) {
      _touch(s.id);
      return existing.$2;
    }
    existing?.$2.close();
    final McpClient client;
    if (ConnectorMcpServices.owns(s.id)) {
      final bridge = ConnectorMcpServices.current;
      if (bridge == null) throw const ToolFailure('external_service_removed');
      final route = await bridge.open(s.id);
      client = McpClient(
        endpoint: Uri.parse(s.endpoint),
        token: token,
        http: route.client(),
        onClose: route.close,
      );
    } else {
      client = _newClient(Uri.parse(s.endpoint), token);
    }
    _clients[s.id] = (s.endpoint, client);
    _touch(s.id);
    return client;
  }

  void _touch(String id) {
    if (!ConnectorMcpServices.owns(id)) return;
    _idle.remove(id)?.cancel();
    _idle[id] = Timer(_idleTimeout, () {
      _idle.remove(id);
      _clients.remove(id)?.$2.close();
    });
  }

  Future<Map<String, dynamic>> _call(
    String serviceId,
    String tool,
    Map<String, dynamic> args,
  ) async {
    if (!ToolExecution.active || !(canExecute?.call() ?? true)) {
      throw const ToolFailure('cancelled');
    }
    final s = services.get(serviceId);
    if (s == null || !services.allowsAi(serviceId)) {
      throw const ToolFailure('external_service_removed');
    }
    final provider = OfficialProvider.forService(serviceId);
    if (provider != null) {
      final key = provider.isPublic
          ? ''
          : await services.token(serviceId) ?? '';
      if ((!provider.isPublic && services.get(serviceId)?.available != true) ||
          !services.allowsAi(serviceId) ||
          !ToolExecution.active) {
        throw const ToolFailure('external_service_removed');
      }
      final data = await setup.official.search(
        provider,
        args['query'] as String,
        key: key,
      );
      return {...fit(data), 'service_id': serviceId};
    }
    final timer = Stopwatch()..start();
    String? failure;
    try {
      return await _callMcp(s, tool, args);
    } catch (error) {
      failure = analyticsFailureCategory(error is ToolFailure ? error.code : null);
      rethrow;
    } finally {
      final active = ToolExecution.active;
      unawaited(AnalyticsService.instance.capture('mcp_call_completed', {
        'duration_ms': timer.elapsedMilliseconds,
        'status': !active ? 'cancelled' : failure == null ? 'success' : 'failed',
        if (active && failure != null) 'error_category': failure,
      }));
    }
  }

  /// Calls a tool because the user pressed a button for it, outside a turn of
  /// the assistant.
  Future<Map<String, dynamic>> callForUser(
    String serviceId,
    String tool,
    Map<String, dynamic> args,
  ) async {
    final s = services.get(serviceId);
    if (s == null || !services.allowsAi(serviceId)) {
      throw const ToolFailure('external_service_removed');
    }
    return _callMcp(s, tool, args);
  }

  Future<Map<String, dynamic>> _callMcp(
    ExternalService s,
    String tool,
    Map<String, dynamic> args,
  ) async {
    final serviceId = s.id;
    final activationId = ActivationAnalytics.mcp.pending(services.db, serviceId);
    final Map<String, dynamic> result;
    try {
      final client = await _client(s);
      if (!services.allowsAi(serviceId)) {
        throw const ToolFailure('external_service_removed');
      }
      result = await client.callTool(tool, args);
    } on McpException catch (e) {
      throw ToolFailure('external_${e.code}');
    }
    final structured = result['structuredContent'];
    final text = [
      for (final c in (result['content'] as List? ?? const []))
        if (c is Map && c['type'] == 'text' && c['text'] is String) c['text'],
    ].join('\n');
    if (result['isError'] == true) {
      final error = structured is Map ? structured['error'] : null;
      final code = error is Map ? error['code'] : null;
      throw ToolFailure(
        code is String && RegExp(r'^[a-z][a-z0-9_]{0,63}$').hasMatch(code)
            ? code
            : 'external_tool_error',
      );
    }
    final data = structured is Map
        ? Map<String, dynamic>.from(structured)
        : <String, dynamic>{'text': text};
    final output = {
      ...fit(_withPlayableFiles(serviceId, data)),
      'service_id': serviceId,
    };
    if (ToolExecution.active && services.allowsAi(serviceId)) {
      ActivationAnalytics.mcp.succeed(services.db, serviceId, activationId);
    }
    return output;
  }

  static const _maxPlayableFiles = 50;
  static final _playable = RegExp(
    r'\.(mp4|m4v|mkv|webm|mov|avi|ts|m2ts|wmv|flv|mpg|mpeg|m4a|mp3|flac|opus|aac|ogg|wav)$',
    caseSensitive: false,
  );

  /// Finished files of a Connector download service (`relative_path`, below
  /// its download folder) that are also in a source of this device get a
  /// `ref`, so they open directly instead of being transferred again.
  Map<String, dynamic> _withPlayableFiles(
    String serviceId,
    Map<String, dynamic> data,
  ) {
    final issue = issueReference;
    final connector = ConnectorMcpServices.current;
    if (issue == null ||
        connector?.entryFor(serviceId)?.downloadLocation == null) {
      return data;
    }
    var left = _maxPlayableFiles;
    Object? walk(Object? node) {
      if (node is List) return [for (final item in node) walk(item)];
      if (node is! Map) return node;
      final out = <String, dynamic>{
        for (final e in node.entries) '${e.key}': walk(e.value),
      };
      final path = node['relative_path'];
      if (left > 0 && path is String && _playable.hasMatch(path)) {
        final entry = connector!.downloaded(serviceId, path);
        if (entry != null) {
          left--;
          final reference = issue(entry);
          out['ref'] = reference['ref'];
          out['source_id'] = reference['source_id'];
        }
      }
      return out;
    }

    final out = walk(data)! as Map<String, dynamic>;
    if (left < _maxPlayableFiles) {
      out['_playback'] =
          'A file with a ref is already in a source: open it with '
          'playback_open(ref). Do not save it to a source again.';
    }
    return out;
  }

  /// Keeps a result within the gateway's size limit by trimming its longest
  /// lists (marked `_truncated`) instead of failing the call.
  static Map<String, dynamic> fit(Map<String, dynamic> data) {
    if (jsonEncode(data).length <= _resultLimit) return data;
    final out = jsonDecode(jsonEncode(data)) as Map<String, dynamic>;
    List<dynamic>? longest(Object? node) {
      List<dynamic>? best;
      void walk(Object? n) {
        if (n is List) {
          if (best == null || n.length > best!.length) best = n;
          n.forEach(walk);
        } else if (n is Map) {
          n.values.forEach(walk);
        }
      }

      walk(node);
      return best;
    }

    for (var i = 0; i < 500 && jsonEncode(out).length > _resultLimit; i++) {
      final list = longest(out);
      if (list == null || list.isEmpty) break;
      list.removeRange((list.length / 2).ceil(), list.length);
      out['_truncated'] = true;
    }
    if (jsonEncode(out).length > _resultLimit) {
      final text = jsonEncode(data);
      return {
        'text': text.substring(0, _resultLimit - 200),
        '_truncated': true,
      };
    }
    return out;
  }
}
