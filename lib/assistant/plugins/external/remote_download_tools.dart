import 'connector_mcp.dart';
import 'external_service_registry.dart';
import 'official_provider.dart';

/// What a service offers for fetching the video behind a page address. The
/// App knows no service by name: it reads the tool definitions, and whatever
/// is missing here is left out on screen.
class RemoteDownloadTools {
  const RemoteDownloadTools._({
    required this.start,
    required this.urlKey,
    this.qualityKey,
    this.qualities = const [],
    this.defaultQuality,
    this.subtitlesKey,
    this.info,
    this.infoKey = '',
    this.get,
    this.getKey = '',
    this.cancel,
    this.cancelKey = '',
    this.list,
  });

  final String start, urlKey;

  /// The argument that picks a quality, and the values it accepts.
  final String? qualityKey;
  final List<String> qualities;
  final String? defaultQuality;

  /// The argument that takes a list of subtitle languages.
  final String? subtitlesKey;

  /// Reads sizes and limits without downloading.
  final String? info;
  final String infoKey;
  final String? get, cancel, list;
  final String getKey, cancelKey;

  /// Whether the service tells how a job is going.
  bool get reports => get != null || list != null;

  static const _urlKeys = ['url', 'link', 'page_url', 'video_url'];
  static const _jobKeys = ['job_id', 'task_id', 'download_id', 'id'];
  static const _qualityKeys = ['preset', 'quality', 'resolution'];
  static final _startName = RegExp(
    r'(^|_)(start|create|add|submit|enqueue|new)?_?(download|fetch_video)(_|$)',
  );
  static final _torrent = RegExp(r'torrent|magnet', caseSensitive: false);

  static Map<String, Map<Object?, Object?>> _fields(Map<String, dynamic> def) {
    final schema = def['inputSchema'];
    final properties = schema is Map ? schema['properties'] : null;
    return {
      if (properties is Map)
        for (final e in properties.entries)
          if (e.value is Map) '${e.key}': e.value as Map<Object?, Object?>,
    };
  }

  /// The one argument out of [keys] that [def] needs; null when it needs
  /// another one, which the App could not fill in.
  static String? _only(Map<String, dynamic> def, List<String> keys) {
    final fields = _fields(def);
    final key = keys
        .where((k) => fields[k] != null && fields[k]!['type'] == 'string')
        .firstOrNull;
    final schema = def['inputSchema'];
    final required = schema is Map ? schema['required'] : null;
    return key != null && (required is! List || required.every((r) => r == key))
        ? key
        : null;
  }

  /// The page address in the arguments of a start, or in a job's report.
  static Uri? urlOf(Map<Object?, Object?> data) {
    for (final key in _urlKeys) {
      if (data[key] case final String text when text.length <= 2048) {
        final uri = Uri.tryParse(text);
        if (uri != null &&
            (uri.isScheme('https') || uri.isScheme('http')) &&
            uri.host.isNotEmpty) {
          return uri;
        }
      }
    }
    return null;
  }

  static bool _readOnly(Map<String, dynamic> def) {
    final annotations = def['annotations'];
    return annotations is Map && annotations['readOnlyHint'] == true;
  }

  /// Null when [service] does not take page addresses. Whether it can be
  /// reached right now is [ExternalService.available].
  static RemoteDownloadTools? of(ExternalService service) {
    if (OfficialProvider.forService(service.id) != null ||
        service.id == WebSearchMode.cloudServiceId) {
      return null;
    }
    if (ConnectorMcpServices.owns(service.id)) {
      final declared =
          ConnectorMcpServices.current?.categories(service.id) ?? const [];
      if (declared.isNotEmpty && !declared.contains('download')) return null;
    }
    Map<String, dynamic>? start, info, get, cancel, list;
    String? urlKey, infoKey, getKey, cancelKey;
    for (final def in service.toolDefs) {
      final name = '${def['name'] ?? ''}'.toLowerCase();
      final url = _only(def, _urlKeys), job = _only(def, _jobKeys);
      if (!_readOnly(def)) {
        if (start == null &&
            url != null &&
            _startName.hasMatch(name) &&
            !_torrent.hasMatch('$name ${def['description'] ?? ''}')) {
          (start, urlKey) = (def, url);
        } else if (cancel == null &&
            job != null &&
            RegExp(r'(^|_)(cancel|stop|abort)(_|$)').hasMatch(name)) {
          (cancel, cancelKey) = (def, job);
        }
        continue;
      }
      if (url != null &&
          info == null &&
          RegExp(r'info|probe|inspect|format|metadata').hasMatch(name)) {
        (info, infoKey) = (def, url);
      } else if (job != null &&
          get == null &&
          RegExp(r'download|job|task|status|progress').hasMatch(name)) {
        (get, getKey) = (def, job);
      } else if (list == null &&
          RegExp(r'(^|_)list(_|$)').hasMatch(name) &&
          RegExp(r'download|job|task').hasMatch(name)) {
        final schema = def['inputSchema'];
        final required = schema is Map ? schema['required'] : null;
        if (required is! List || required.isEmpty) list = def;
      }
    }
    if (start == null) return null;
    final fields = _fields(start);
    List<String> values(String key) => [
      for (final v in fields[key]?['enum'] as List? ?? const [])
        if (v is String) v,
    ];
    final qualityKey = _qualityKeys
        .where((k) => values(k).isNotEmpty)
        .firstOrNull;
    final preset = qualityKey == null ? null : fields[qualityKey]!['default'];
    return RemoteDownloadTools._(
      start: start['name'] as String,
      urlKey: urlKey!,
      qualityKey: qualityKey,
      qualities: qualityKey == null ? const [] : values(qualityKey),
      defaultQuality: preset is String ? preset : null,
      subtitlesKey: fields['subtitles']?['type'] == 'array'
          ? 'subtitles'
          : null,
      info: info?['name'] as String?,
      infoKey: infoKey ?? '',
      get: get?['name'] as String?,
      getKey: getKey ?? '',
      cancel: cancel?['name'] as String?,
      cancelKey: cancelKey ?? '',
      list: list?['name'] as String?,
    );
  }
}

/// One quality to choose, with its size when the service knows it.
typedef RemoteQuality = ({String id, int? bytes, bool fits});

/// What the service says about a video before downloading it.
class RemoteDownloadOffer {
  const RemoteDownloadOffer({
    this.qualities = const [],
    this.preferred,
    this.subtitles,
    this.refusal,
  });

  /// Best for most people first, then from large to small.
  final List<RemoteQuality> qualities;
  final String? preferred;

  /// Languages of the subtitles that come with the video; null when the
  /// service does not say.
  final List<String>? subtitles;

  /// An error code when this page cannot be downloaded at all.
  final String? refusal;

  Map<String, int> get sizes => {
    for (final q in qualities)
      if (q.bytes case final bytes?) q.id: bytes,
  };

  static int? _lines(String id) =>
      int.tryParse(RegExp(r'^(\d{3,4})p$').firstMatch(id)?.group(1) ?? '');

  static int? _count(Object? value) =>
      value is num && value.isFinite && value > 0 ? value.round() : null;

  /// [info] is null when the service cannot inspect an address.
  factory RemoteDownloadOffer.from(
    RemoteDownloadTools tools,
    Map<String, dynamic>? info,
  ) {
    final live = info?['live_status'];
    final refusal = info?['kind'] == 'playlist'
        ? 'playlist_not_supported'
        : live == 'is_live' || live == 'is_upcoming'
        ? 'live_not_supported'
        : null;
    final rows = <String, Map<Object?, Object?>>{
      for (final row in info?['presets'] as List? ?? const [])
        if (row is Map && row['preset'] is String) row['preset'] as String: row,
    };
    var ids = tools.qualities;
    // "best" and sound alone are for people who ask for them in words.
    if (ids.any((id) => _lines(id) != null)) {
      ids = [
        for (final id in ids)
          if (_lines(id) != null) id,
      ]..sort((a, b) => _lines(b)!.compareTo(_lines(a)!));
      final heights = [
        for (final h in info?['available_heights'] as List? ?? const [])
          if (h is num) h.toInt(),
      ];
      if (heights.isNotEmpty) {
        // A wide film has fewer lines than its quality is named for, and a
        // small one is the same file in every larger quality.
        int reach(String id) => heights
            .where((h) => h <= _lines(id)!)
            .fold(0, (a, b) => a > b ? a : b);
        final distinct = [
          for (final (i, id) in ids.indexed)
            if (reach(id) > 0 &&
                (i == ids.length - 1 || reach(ids[i + 1]) != reach(id)))
              id,
        ];
        ids = distinct.isEmpty ? [ids.last] : distinct;
      }
    }
    final preferred = ids.contains(tools.defaultQuality)
        ? tools.defaultQuality
        : ids.where((id) => (_lines(id) ?? 9999) <= 1080).firstOrNull ??
              ids.firstOrNull;
    return RemoteDownloadOffer(
      qualities: [
        for (final id in [
          ?preferred,
          for (final id in ids)
            if (id != preferred) id,
        ])
          (
            id: id,
            bytes: _count(rows[id]?['estimated_bytes']),
            fits: rows[id]?['within_limit'] != false,
          ),
      ],
      preferred: preferred,
      subtitles: tools.subtitlesKey == null
          ? null
          : switch (info?['subtitle_languages']) {
              final List<Object?> tags => [...tags.whereType<String>()],
              _ => null,
            },
      refusal: refusal,
    );
  }
}
