import 'package:openplayx/assistant/plugins/external/external_service_registry.dart';
import 'package:openplayx/assistant/plugins/external/remote_downloads.dart';
import 'package:openplayx/assistant/plugins/tools/tool_registry.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:sqlite3/sqlite3.dart';

Map<String, dynamic> _def(
  String name,
  Map<String, Object> properties, {
  List<String> required = const [],
  bool readOnly = true,
}) => {
  'name': name,
  'description': name,
  'inputSchema': {
    'type': 'object',
    'properties': properties,
    if (required.isNotEmpty) 'required': required,
  },
  'annotations': {'readOnlyHint': readOnly},
};

/// The tools of mcp-yt-dlp as it lists them.
final downloadToolDefs = [
  _def('get_status', const {}),
  _def(
    'search_videos',
    const {
      'query': {'type': 'string'},
    },
    required: const ['query'],
  ),
  _def(
    'get_media_info',
    const {
      'url': {'type': 'string'},
    },
    required: const ['url'],
  ),
  _def(
    'start_download',
    const {
      'url': {'type': 'string'},
      'preset': {
        'type': 'string',
        'enum': ['best', '2160p', '1080p', '720p', '480p', 'audio'],
        'default': '1080p',
      },
      'subtitles': {
        'type': 'array',
        'items': {'type': 'string'},
      },
    },
    required: const ['url'],
    readOnly: false,
  ),
  _def('list_downloads', const {
    'state': {'type': 'string'},
    'limit': {'type': 'integer'},
  }),
  for (final (name, readOnly) in const [
    ('get_download', true),
    ('cancel_download', false),
  ])
    _def(
      name,
      const {
        'job_id': {'type': 'string'},
      },
      required: const ['job_id'],
      readOnly: readOnly,
    ),
  _def(
    'remove_download',
    const {
      'job_id': {'type': 'string'},
      'delete_files': {'type': 'boolean'},
    },
    required: const ['job_id'],
    readOnly: false,
  ),
];

/// What it says about the open film CHARGE, shortened.
Map<String, dynamic> chargeInfo({
  List<String> subtitles = const [],
  String live = 'not_live',
}) => {
  'kind': 'video',
  'title': 'CHARGE - Blender Open Movie',
  'duration': 263,
  'live_status': live,
  'available_heights': [1608, 1072, 804, 536, 358, 268, 178, 128],
  'subtitle_languages': subtitles,
  'presets': [
    for (final (id, bytes) in const [
      ('best', 441504341),
      ('2160p', 441504341),
      ('1080p', 182933359),
      ('720p', 51244131),
      ('480p', 29113010),
      ('audio', 4376019),
    ])
      {'preset': id, 'estimated_bytes': bytes, 'within_limit': true},
  ],
};

/// A folder tree: a null value is a file of 100 bytes.
class TreeSources extends SourceManager {
  TreeSources([Map<String, Object?>? tree]) : tree = tree ?? {};
  Map<String, Object?> tree;
  final read = <String>[];
  bool failing = false;

  @override
  List<SourceConfig> configs = const [
    SourceConfig(
      id: 's',
      kind: SourceKind.smb,
      name: '客厅 NAS',
      address: 'smb://host/share',
    ),
  ];
  @override
  Future<void> load() async {}

  List<SourceEntry> _at(String path) {
    read.add(path);
    if (failing) throw PluginException('offline', 'offline');
    var folder = tree;
    for (final name in path.split('/').where((s) => s.isNotEmpty)) {
      folder = folder[name]! as Map<String, Object?>;
    }
    return [
      for (final e in folder.entries)
        SourceEntry(
          ResourceRef('s', '$path/${e.key}'),
          e.key,
          isFolder: e.value is Map,
          size: e.value is Map ? null : 100,
        ),
    ];
  }

  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) async =>
      BrowseResult(_at(''));
  @override
  Future<List<SourceEntry>> browseDirectory(
    ResourceRef ref, {
    bool Function()? active,
  }) async => _at(ref.id);
}

/// A download service in memory. Tests change [jobs] and wait for the App to
/// ask again.
class FakeDownloadService {
  FakeDownloadService({List<Map<String, dynamic>>? tools})
    : defs = tools ?? downloadToolDefs;

  final List<Map<String, dynamic>> defs;
  final db = sqlite3.openInMemory();
  late final registry = ExternalServiceRegistry(db: db);
  final sources = TreeSources();
  final calls = <(String, Map<String, dynamic>)>[];
  final jobs = <String, Map<String, dynamic>>{};
  Map<String, dynamic> info = chargeInfo();

  /// Makes the next calls of a tool fail with a code.
  final failures = <String, String>{};

  Future<void> connect({bool available = true, String? error}) async {
    await registry.save(
      ExternalService(
        id: 'video',
        name: 'yt-dlp',
        baseUrl: 'http://127.0.0.1:1',
        endpoint: 'http://127.0.0.1:1/mcp',
        serverName: 'yt-dlp',
        tools: [for (final d in defs) d['name'] as String],
        toolDefs: defs,
        available: available,
        lastErrorCode: error,
      ),
    );
    registry.changes.add(null);
  }

  /// The App after a start, with what it kept from before.
  RemoteDownloads open() => RemoteDownloads(
    db: db,
    services: registry,
    sources: sources,
    call: call,
    pollInterval: const Duration(milliseconds: 20),
  );

  Future<Map<String, dynamic>> call(
    String service,
    String tool,
    Map<String, dynamic> arguments,
  ) async {
    calls.add((tool, arguments));
    if (failures[tool] case final code?) throw ToolFailure(code);
    Map<String, dynamic> job() => switch (jobs[arguments['job_id']]) {
      final job? => {'job': Map<String, dynamic>.of(job)},
      null => throw const ToolFailure('not_found'),
    };
    final result = switch (tool) {
      'get_media_info' => info,
      'start_download' => () {
        final id = 'job${jobs.length + 1}';
        jobs[id] = {
          'job_id': id,
          'url': arguments['url'],
          'title': 'CHARGE - Blender Open Movie',
          'preset': arguments['preset'],
          'state': 'queued',
          'estimated_bytes': 200,
          'created_at': '2027-01-02T09:38:00Z',
        };
        return {'created': true, 'job': Map<String, dynamic>.of(jobs[id]!)};
      }(),
      'get_download' => job(),
      'cancel_download' => () {
        jobs[arguments['job_id']]?['state'] = 'canceled';
        return job();
      }(),
      'list_downloads' => {
        'jobs': [for (final j in jobs.values) Map<String, dynamic>.of(j)],
      },
      _ => throw const ToolFailure('unknown_tool'),
    };
    return {...result, 'service_id': service};
  }

  void progress(String job, int done, {int speed = 10, String? phase}) =>
      jobs[job]!.addAll({
        'state': 'running',
        'progress': {
          'phase': phase ?? 'downloading',
          'scope': 'current_stream',
          'percent': 100,
          'overall_downloaded_bytes': done,
          'speed_bps': speed,
        },
      });

  void complete(String job, {String path = 'job/CHARGE.mp4'}) =>
      jobs[job]!.addAll({
        'state': 'completed',
        'files': [
          {'path': '${path.substring(0, path.length - 4)}.en.srt', 'bytes': 1},
          {'path': path, 'bytes': 100},
        ],
      });

  void fail(String job, String code) => jobs[job]!.addAll({
    'state': 'failed',
    'error': {'code': code, 'message': 'yt-dlp: raw words of the tool'},
  });

  void dispose() {
    registry.changes.close();
    sources.dispose();
    db.close();
  }
}
