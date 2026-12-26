import '../../../capabilities/sources/source_manager.dart';
import '../../../data/sources/source_config.dart';
import '../../../data/sources/source_schema.dart';
import '../plugin_access.dart';
import 'connector_mcp.dart';
import 'external_service_registry.dart';
import 'official_provider.dart';

/// Why a search result can or cannot create a download task.
enum CreateDownloadEligibility {
  /// Compatible download MCP, writable target source, and downloadable locator
  /// are all present.
  eligible,

  /// No compatible external video download MCP service is connected/available.
  noDownloadService,

  /// No enabled target source with `source.write` permission is available.
  noWritableSource,

  /// The search result does not contain a downloadable locator (e.g. link/magnet/id).
  resultNotDownloadable,
}

/// Separation between remote transfer completion and local/source playability.
class ExternalTransferStatus {
  const ExternalTransferStatus({
    required this.isCompleted,
    required this.isPlayable,
    required this.awaitingAccessiblePath,
    this.playableRef,
  });

  /// Remote transfer reached 100% / completed / succeeded.
  final bool isCompleted;

  /// Completed AND has an accessible playable path, stream URL, or media/resource ref.
  final bool isPlayable;

  /// Completed (100% / succeeded / completed) WITHOUT an accessible playable path or stream URL.
  final bool awaitingAccessiblePath;

  /// Accessible playable identifier/path/URL when [isPlayable] is true.
  final String? playableRef;

  static const _terminalNonSuccess = {'failed', 'cancelled', 'interrupted'};

  static String? _nonEmptyString(Object? value) {
    if (value is! String) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  /// Extracts an accessible video path, stream URL, or host-issued reference
  /// from [task], or null if none is available yet.
  static String? extractPlayableRef(Map<String, dynamic> task) {
    for (final key in const [
      'media_id',
      'resource_id',
      'ref',
      'local_path',
      'file_path',
      'playable_path',
    ]) {
      final value = _nonEmptyString(task[key]);
      if (value != null) return value;
    }
    for (final key in const ['stream_url', 'playback_url', 'playable_url']) {
      final value = _nonEmptyString(task[key]);
      if (value != null &&
          (value.startsWith('http://') ||
              value.startsWith('https://') ||
              value.startsWith('file://'))) {
        return value;
      }
    }
    return null;
  }

  /// Classifies a transfer task map so UI never conflates 100% transfer
  /// completion with immediate playability.
  factory ExternalTransferStatus.classify(Map<String, dynamic> task) {
    final status = (task['status'] as String? ?? '').toLowerCase();
    final progress = task['progress'];
    final reachedFull =
        progress is num &&
        progress >= 1 &&
        !_terminalNonSuccess.contains(status) &&
        status != 'cancelling';
    final isCompleted =
        status == 'succeeded' || status == 'completed' || reachedFull;
    final playableRef = extractPlayableRef(task);
    final isPlayable = isCompleted && playableRef != null;
    return ExternalTransferStatus(
      isCompleted: isCompleted,
      isPlayable: isPlayable,
      awaitingAccessiblePath: isCompleted && !isPlayable,
      playableRef: isPlayable ? playableRef : null,
    );
  }
}

/// Inspects configured & available external MCP services and writable sources
/// without hardcoding any fixed downloader or search brand.
class ExternalVideoCapabilities {
  const ExternalVideoCapabilities({
    this.services,
    this.sources,
    this.access,
  });

  final ExternalServiceRegistry? services;
  final SourceManager? sources;
  final PluginAccess? access;

  static final _searchNameRe = RegExp(
    r'(^|_)(search|find|lookup|query)(_|$)',
    caseSensitive: false,
  );
  static final _nonSearchActionRe = RegExp(
    r'(download|cancel|delete|remove|retry|pause|resume|list_tasks|task_status)',
    caseSensitive: false,
  );
  static final _videoContextRe = RegExp(
    r'(video|media|movie|film|series|episode|torrent|magnet|resource|anime|drama)',
    caseSensitive: false,
  );
  static final _downloadNameRe = RegExp(
    r'(download|add_task|create_task|submit_download|start_download|enqueue|add_magnet|add_torrent|fetch_video|create_job|submit_job|transfer)',
    caseSensitive: false,
  );
  static final _readOnlyTaskRe = RegExp(
    r'(^|_)(get|list|status|info|search|find|query)(_|$)',
    caseSensitive: false,
  );

  static bool _isCustomAvailableService(ExternalService s) =>
      s.available &&
      OfficialProvider.forService(s.id) == null &&
      s.id != 'preset-tavily';

  static Iterable<Map<String, dynamic>> _effectiveToolDefs(ExternalService s) {
    if (s.toolDefs.isNotEmpty) return s.toolDefs;
    return s.tools.map((name) => <String, dynamic>{'name': name});
  }

  /// Whether [def] on [service] is a compatible external video search tool.
  static bool isVideoSearchTool(
    ExternalService service,
    Map<String, dynamic> def,
  ) {
    if (!_isCustomAvailableService(service)) return false;
    final name = (def['name'] as String? ?? '').trim();
    if (name.isEmpty) return false;
    if (!_searchNameRe.hasMatch(name) || _nonSearchActionRe.hasMatch(name)) {
      return false;
    }
    final description = (def['description'] as String? ?? '').trim();
    if (_videoContextRe.hasMatch(name) ||
        _videoContextRe.hasMatch(description)) {
      return true;
    }
    // Generic search tool on a custom MCP service that accepts a query/keyword.
    final schema = def['inputSchema'];
    if (schema is Map && schema['properties'] is Map) {
      final props = (schema['properties'] as Map).keys
          .map((k) => '$k'.toLowerCase())
          .toSet();
      if (props.contains('query') ||
          props.contains('keyword') ||
          props.contains('q')) {
        return true;
      }
    }
    return false;
  }

  /// Whether [def] on [service] is a compatible external video download tool.
  static bool isVideoDownloadTool(
    ExternalService service,
    Map<String, dynamic> def,
  ) {
    if (!_isCustomAvailableService(service)) return false;
    final name = (def['name'] as String? ?? '').trim();
    if (name.isEmpty) return false;
    final annotations = def['annotations'];
    if (annotations is Map && annotations['readOnlyHint'] == true) {
      return false;
    }
    if (!_downloadNameRe.hasMatch(name)) return false;
    // Exclude pure read-only status/list tools whose name also contains 'download'
    // (e.g. `get_download_status`, `list_downloads`).
    if (_readOnlyTaskRe.hasMatch(name) &&
        !RegExp(
          r'(create|add|start|submit|enqueue|new)',
          caseSensitive: false,
        ).hasMatch(name)) {
      return false;
    }
    return true;
  }

  /// Whether the Connector declares [category] for [service]; null when it
  /// says nothing and the tools have to be inspected.
  static bool? _declared(ExternalService service, String category) {
    if (!ConnectorMcpServices.owns(service.id)) return null;
    final declared =
        ConnectorMcpServices.current?.categories(service.id) ?? const [];
    return declared.isEmpty
        ? null
        : _isCustomAvailableService(service) && declared.contains(category);
  }

  static bool _isFor(
    ExternalService service,
    String category,
    bool Function(ExternalService, Map<String, dynamic>) tool,
  ) =>
      _declared(service, category) ??
      _effectiveToolDefs(service).any((def) => tool(service, def));

  /// Available custom MCP services that expose a compatible video search tool.
  List<ExternalService> get videoSearchServices {
    final list = services?.services ?? const <ExternalService>[];
    return [
      for (final s in list)
        if (_isFor(s, 'search', isVideoSearchTool)) s,
    ];
  }

  /// The purposes of [service] to show: declared, otherwise from its tools.
  static List<String> categoriesOf(ExternalService service) => [
    if (_isFor(service, 'search', isVideoSearchTool)) 'search',
    if (_isFor(service, 'download', isVideoDownloadTool)) 'download',
    if (_declared(service, 'watch') ?? false) 'watch',
  ];

  /// Available custom MCP services that expose a compatible video download
  /// tool. A library manager is also "for downloading" but takes no links, so
  /// the tool is required besides the declared purpose.
  List<ExternalService> get videoDownloadServices {
    final list = services?.services ?? const <ExternalService>[];
    return [
      for (final s in list)
        if ((_declared(s, 'download') ?? true) &&
            _effectiveToolDefs(s).any((def) => isVideoDownloadTool(s, def)))
          s,
    ];
  }

  bool get hasVideoSearch => videoSearchServices.isNotEmpty;
  bool get hasVideoDownload => videoDownloadServices.isNotEmpty;

  /// Enabled target sources that support `source.write` (and are permitted by
  /// [access] when supplied).
  List<SourceConfig> get writableSources {
    final configs = sources?.configs ?? const <SourceConfig>[];
    return [
      for (final c in configs)
        if (c.enabled &&
            SourceSchemas.forKind(
              c.kind,
            ).capabilities.contains('source.write') &&
            (access?.aiAllows(
                  c.providerId,
                  instanceId: c.id,
                  capability: 'source.write',
                ) ??
                true))
          c,
    ];
  }

  bool get hasWritableSource => writableSources.isNotEmpty;

  /// Whether [item] contains a downloadable remote locator (magnet, link,
  /// torrent URL, info hash, or remote download ID).
  static bool hasDownloadableLocator(Map<String, dynamic> item) {
    if (item['is_folder'] == true) return false;
    for (final key in const [
      'magnet',
      'magnet_url',
      'download_url',
      'torrent_url',
      'file_url',
      'url',
      'link',
      'uri',
      'info_hash',
      'hash',
      'download_id',
      'job_id',
    ]) {
      final value = item[key];
      if (value is String && value.trim().isNotEmpty) return true;
    }
    return false;
  }

  /// Evaluates whether a "Create download task" action may be offered for
  /// [item]. Strictly decouples search capability from download capability.
  CreateDownloadEligibility downloadEligibilityFor(Map<String, dynamic> item) {
    if (!hasVideoDownload) return CreateDownloadEligibility.noDownloadService;
    if (!hasWritableSource) return CreateDownloadEligibility.noWritableSource;
    if (!hasDownloadableLocator(item)) {
      return CreateDownloadEligibility.resultNotDownloadable;
    }
    return CreateDownloadEligibility.eligible;
  }

  bool canCreateDownloadForResult(Map<String, dynamic> item) =>
      downloadEligibilityFor(item) == CreateDownloadEligibility.eligible;
}
