import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../../capabilities/sources/source_manager.dart';
import '../../../core/app_platform.dart';
import '../../../core/capabilities/source_capability.dart';
import '../../../data/library/library_task_tables.dart';
import '../../../data/library/library_work_executor.dart';
import '../../../data/sources/source_config.dart';
import '../tools/tool_registry.dart';
import 'connector_mcp.dart';
import 'external_service_registry.dart';
import 'remote_download_tools.dart';

export 'remote_download_tools.dart';

enum RemoteDownloadState {
  queued,
  running,

  /// Everything arrived; the service puts the file together.
  finishing,
  completed,
  failed,
  cancelled,

  /// The service stopped or forgot the job.
  interrupted;

  bool get active => index <= finishing.index;
}

/// Whether a finished file can be opened from a source of this device.
enum RemoteFileSearch { none, running, missing }

/// One video a download service fetches on its own side. Only what the
/// service reported is kept; the App holds neither the file nor a credential.
class RemoteDownload {
  RemoteDownload({
    required this.id,
    required this.service,
    required this.job,
    required this.url,
    required this.title,
    this.quality,
    this.subtitles = const [],
    this.sizes = const {},
    this.state = RemoteDownloadState.queued,
    DateTime? created,
  }) : created = created ?? DateTime.now();

  /// Stays the same when the download starts again as another [job].
  final String id;
  final String service;
  String job;
  final Uri url;
  String title;
  String? quality;
  List<String> subtitles;
  Map<String, int> sizes;
  RemoteDownloadState state;
  DateTime created;

  /// Null while the service does not say how far it is.
  double? fraction;
  int? done, total, speed, secondsLeft;
  String? error;

  /// The video, below the download folder of the service.
  String? path;
  int? bytes;

  /// The same video in a source of this device.
  SourceEntry? file;
  RemoteFileSearch search = RemoteFileSearch.none;

  /// The last question to the service got no answer.
  bool unreachable = false;

  /// Listed by the service, not started on this device.
  bool foreign = false;

  /// A smaller quality to offer when there is no room for this one.
  ({String id, int bytes})? get smaller {
    final own = sizes[quality];
    final less = [
      for (final e in sizes.entries)
        if (own == null || e.value < own) (id: e.key, bytes: e.value),
    ]..sort((a, b) => b.bytes.compareTo(a.bytes));
    return own == null ? null : less.firstOrNull;
  }

  static final _video = RegExp(
    r'\.(mp4|m4v|mkv|webm|mov|avi|ts|m2ts|wmv|flv|mpg|mpeg|m4a|mp3|flac|opus|aac|ogg|wav)$',
    caseSensitive: false,
  );

  static int? _int(Object? value) =>
      value is num && value.isFinite && value >= 0 ? value.round() : null;

  static RemoteDownloadState _state(Object? value, Object? phase) =>
      switch ('$value'.toLowerCase()) {
        'queued' || 'pending' || 'waiting' => RemoteDownloadState.queued,
        'completed' ||
        'complete' ||
        'succeeded' ||
        'success' ||
        'finished' ||
        'done' => RemoteDownloadState.completed,
        'failed' || 'error' => RemoteDownloadState.failed,
        'canceled' || 'cancelled' => RemoteDownloadState.cancelled,
        'interrupted' => RemoteDownloadState.interrupted,
        _ =>
          phase == 'postprocessing'
              ? RemoteDownloadState.finishing
              : RemoteDownloadState.running,
      };

  /// The record of a job in [data], a tool result.
  static Map<Object?, Object?>? jobIn(Map<Object?, Object?> data) {
    for (final key in const ['job', 'task', 'download']) {
      if (data[key] case final Map<Object?, Object?> job) return job;
    }
    return data;
  }

  static String? jobId(Map<Object?, Object?>? job) {
    for (final key in const ['job_id', 'task_id', 'download_id', 'id']) {
      if (job?[key] case final String id
          when RegExp(r'^[\w.:-]{1,128}$').hasMatch(id)) {
        return id;
      }
    }
    return null;
  }

  /// Takes over what the service reports about the job.
  void update(Map<Object?, Object?> report) {
    final progress = report['progress'];
    final details = progress is Map ? progress : report;
    final next = _state(report['state'] ?? report['status'], details['phase']);
    if (next != state) {
      speed = secondsLeft = null;
      if (next == RemoteDownloadState.completed) {
        search = RemoteFileSearch.none;
        file = null;
      }
    }
    state = next;
    if (report['title'] case final String name when name.trim().isNotEmpty) {
      title = name.trim();
    }
    quality ??= switch (report['preset'] ?? report['quality']) {
      final String value => value,
      _ => null,
    };
    final failure = report['error'];
    error = switch (failure) {
      {'code': final String code} => code,
      final String code => code,
      _ => null,
    };
    if (state == RemoteDownloadState.running) {
      // Sound and picture often arrive one after the other, each with its own
      // percentage. The sum over the expected size moves only forwards.
      final sum = _int(details['overall_downloaded_bytes']);
      final expected = _int(report['estimated_bytes']);
      speed = _int(details['speed_bps']);
      if (sum != null && expected != null && expected > 0) {
        done = sum;
        total = expected > sum ? expected : sum;
        fraction = (sum / total!).clamp(0.0, 0.99);
        secondsLeft = (speed ?? 0) > 0 && total! > sum
            ? ((total! - sum) / speed!).ceil()
            : null;
      } else if (details['scope'] == 'current_stream') {
        // The size of the whole is unknown, so a percentage would jump back.
        done = sum;
        total = fraction = secondsLeft = null;
      } else {
        final percent =
            details['percent'] ?? (progress is num ? progress : null);
        fraction = percent is num && percent.isFinite
            ? (percent > 1 || details['percent'] != null
                      ? percent / 100
                      : percent.toDouble())
                  .clamp(0.0, 1.0)
                  .toDouble()
            : null;
        done = _int(details['downloaded_bytes']);
        total = _int(details['total_bytes']);
        secondsLeft = _int(details['eta_seconds']);
      }
    }
    if (state != RemoteDownloadState.completed) return;
    fraction = 1;
    (String, int?)? best;
    for (final f in report['files'] as List? ?? const []) {
      if (f is! Map) continue;
      final name = f['relative_path'] ?? f['path'];
      if (name is! String || !isPlainPath(name) || !_video.hasMatch(name)) {
        continue;
      }
      final size = _int(f['bytes'] ?? f['size']);
      if (best == null || (size ?? 0) > (best.$2 ?? 0)) best = (name, size);
    }
    path = best?.$1;
    bytes = best?.$2;
  }

  /// A path of a service can name only something below its folder.
  static bool isPlainPath(String path) =>
      path.isNotEmpty &&
      path.length < 2000 &&
      !path.contains(RegExp(r'[\\\x00-\x1f]')) &&
      path.split('/').every((s) => s.isNotEmpty && s != '.' && s != '..');

  Map<String, Object?> toJson() => {
    'service': service,
    'job': job,
    'url': '$url',
    'title': title,
    'quality': quality,
    'subtitles': subtitles,
    'sizes': sizes,
    'state': state.name,
    'created': created.millisecondsSinceEpoch,
    'fraction': fraction,
    'done': done,
    'total': total,
    'error': error,
    'path': path,
    'bytes': bytes,
    if (file case final f?)
      'file': {'source': f.ref.instanceId, 'item': f.ref.id, 'name': f.name},
  };

  static RemoteDownload? fromJson(String id, Object? json) {
    if (json is! Map) return null;
    final url = Uri.tryParse('${json['url']}');
    if (url == null || json['service'] is! String || json['job'] is! String) {
      return null;
    }
    final file = json['file'];
    return RemoteDownload(
        id: id,
        service: json['service'] as String,
        job: json['job'] as String,
        url: url,
        title: '${json['title'] ?? ''}',
        quality: json['quality'] as String?,
        subtitles: [...(json['subtitles'] as List? ?? const []).cast<String>()],
        sizes: Map<String, int>.from(json['sizes'] as Map? ?? const {}),
        state:
            RemoteDownloadState.values.asNameMap()[json['state']] ??
            RemoteDownloadState.interrupted,
        created: DateTime.fromMillisecondsSinceEpoch(
          json['created'] as int? ?? 0,
        ),
      )
      ..fraction = (json['fraction'] as num?)?.toDouble()
      ..done = json['done'] as int?
      ..total = json['total'] as int?
      ..error = json['error'] as String?
      ..path = json['path'] as String?
      ..bytes = json['bytes'] as int?
      ..file = file is Map
          ? SourceEntry(
              ResourceRef('${file['source']}', '${file['item']}'),
              '${file['name']}',
              isFolder: false,
              size: json['bytes'] as int?,
            )
          : null;
  }
}

/// Downloads that a connected service does on its own side, started from a
/// card or by the assistant. The App hands over the page address, asks how it
/// goes while somebody looks, and then finds the file in the sources of this
/// device. Closing the App only stops the asking.
class RemoteDownloads extends ChangeNotifier {
  RemoteDownloads({
    required this.db,
    required this.services,
    required this.sources,
    required this.call,
    LibraryWriter? writer,
    this.pollInterval = const Duration(seconds: 2),
  }) : writer = writer ?? InlineLibraryWriter.of(db) {
    if (writer == null) LibraryTaskTables.ensure(db);
    for (final row in db.select('SELECT id,data FROM remote_downloads')) {
      final id = row['id'] as String;
      try {
        final item = RemoteDownload.fromJson(
          id,
          jsonDecode(row['data'] as String),
        );
        if (item != null) _items[id] = item;
      } catch (_) {
        // A damaged record is one card less, not a broken chat.
      }
    }
    _serviceChanges = services.changes.stream.listen((_) => _changed());
    _sourceChanges = sources.changes.listen((_) {
      // A source that was just added may hold what was missing.
      _sourcesSettled?.cancel();
      _sourcesSettled = Timer(const Duration(seconds: 1), () {
        for (final item in _items.values) {
          if (item.search == RemoteFileSearch.missing) {
            item.search = RemoteFileSearch.none;
          }
        }
        _watch();
        _changed();
      });
    });
  }

  /// Apple does not let an App save what other services publish.
  static bool get supported =>
      !const {'ios', 'tvos'}.contains(AppPlatform.operatingSystem);

  final Database db;
  final LibraryWriter writer;
  final ExternalServiceRegistry services;
  final SourceManager sources;
  final Duration pollInterval;

  /// Runs a tool of a service at the user's request, without the model.
  final Future<Map<String, dynamic>> Function(
    String service,
    String tool,
    Map<String, dynamic> arguments,
  )
  call;

  final _items = <String, RemoteDownload>{};
  late final StreamSubscription<void> _serviceChanges;
  late final StreamSubscription<SourceChange> _sourceChanges;
  Timer? _timer, _sourcesSettled;
  bool _asking = false, _disposed = false;

  Iterable<(ExternalService, RemoteDownloadTools)> get _offering sync* {
    for (final s in services.services) {
      if (!services.allowsAi(s.id)) continue;
      if (RemoteDownloadTools.of(s) case final tools?) yield (s, tools);
    }
  }

  /// The service that takes new downloads.
  (ExternalService, RemoteDownloadTools)? get service =>
      _offering.where((s) => s.$1.available).firstOrNull;

  /// One that is connected but does not answer, when there is no other.
  ExternalService? get unavailable =>
      service != null ? null : _offering.firstOrNull?.$1;

  RemoteDownloadTools? _tools(String id) {
    final s = services.get(id);
    return s == null ? null : RemoteDownloadTools.of(s);
  }

  RemoteDownload? operator [](String id) => _items[id];

  /// Newest first.
  List<RemoteDownload> get items =>
      [..._items.values]..sort((a, b) => b.created.compareTo(a.created));

  bool canCancel(RemoteDownload item) => _tools(item.service)?.cancel != null;
  bool reports(RemoteDownload item) => _tools(item.service)?.reports ?? false;
  bool connected(RemoteDownload item) => _tools(item.service) != null;

  /// The source that shares the download folder of [service], as far as the
  /// service says so.
  SourceConfig? destination(String service) {
    final entry = ConnectorMcpServices.current?.downloaded(service, 'x');
    return entry == null
        ? null
        : sources.configs
              .where((c) => c.id == entry.ref.instanceId)
              .firstOrNull;
  }

  Future<RemoteDownloadOffer> inspect(Uri url) async {
    final (s, tools) = _required();
    final info = tools.info;
    return RemoteDownloadOffer.from(
      tools,
      info == null ? null : await call(s.id, info, {tools.infoKey: '$url'}),
    );
  }

  (ExternalService, RemoteDownloadTools) _required() =>
      service ?? (throw const ToolFailure('external_service_removed'));

  static Map<String, dynamic> _arguments(
    RemoteDownloadTools tools,
    Uri url,
    String? quality,
    List<String> subtitles,
  ) => {
    tools.urlKey: '$url',
    if (tools.qualityKey != null && quality != null) tools.qualityKey!: quality,
    if (tools.subtitlesKey != null && subtitles.isNotEmpty)
      tools.subtitlesKey!: subtitles,
  };

  /// Hands [url] to the service. Returns the exchange as well, to keep it in
  /// the conversation like a call of the model.
  Future<
    ({
      RemoteDownload item,
      String service,
      String tool,
      Map<String, dynamic> arguments,
      Map<String, dynamic> result,
    })
  >
  start(
    Uri url, {
    required String title,
    String? quality,
    List<String> subtitles = const [],
    Map<String, int> sizes = const {},
  }) async {
    final (s, tools) = _required();
    final arguments = _arguments(tools, url, quality, subtitles);
    final result = await call(s.id, tools.start, arguments);
    final item = adopt(s.id, arguments, result, title: title);
    if (item == null) throw const ToolFailure('external_tool_error');
    item
      ..sizes = sizes
      ..subtitles = subtitles;
    _save(item);
    _changed();
    return (
      item: item,
      service: s.id,
      tool: tools.start,
      arguments: arguments,
      result: result,
    );
  }

  /// The identity of the job in a tool [result], if it started one.
  static String? idOf(
    Map<String, dynamic> arguments,
    Map<String, dynamic> result,
  ) {
    final service = result['service_id'];
    final url = RemoteDownloadTools.urlOf(arguments);
    final job = RemoteDownload.jobId(RemoteDownload.jobIn(result));
    return service is String && url != null && job != null
        ? '$service $job'
        : null;
  }

  /// The record for the job that [result] reports, made when it is new.
  RemoteDownload? adopt(
    String service,
    Map<String, dynamic> arguments,
    Map<String, dynamic> result, {
    String title = '',
  }) {
    final id = idOf(arguments, {...result, 'service_id': service});
    if (id == null) return null;
    final report = RemoteDownload.jobIn(result)!;
    final existing = _items[id];
    final item =
        existing ??
        RemoteDownload(
          id: id,
          service: service,
          job: RemoteDownload.jobId(report)!,
          url: RemoteDownloadTools.urlOf(arguments)!,
          title: title,
        );
    if (existing == null) {
      item.update(report);
      if (DateTime.tryParse('${report['created_at']}') case final at?) {
        item.created = at.toLocal();
      }
      _items[id] = item;
    }
    item.foreign = false;
    _save(item);
    _watch();
    return item;
  }

  /// Starts [item] over in its place, in another [quality] if given.
  Future<void> again(RemoteDownload item, {String? quality}) async {
    final tools = _tools(item.service);
    if (tools == null) throw const ToolFailure('external_service_removed');
    final wanted = quality ?? item.quality;
    final result = await call(
      item.service,
      tools.start,
      _arguments(tools, item.url, wanted, item.subtitles),
    );
    final report = RemoteDownload.jobIn(result);
    final job = RemoteDownload.jobId(report);
    if (job == null) throw const ToolFailure('external_tool_error');
    item
      ..job = job
      ..quality = wanted
      ..created = DateTime.now()
      ..fraction = null
      ..done = null
      ..total = null
      ..path = null
      ..file = null
      ..search = RemoteFileSearch.none
      ..unreachable = false
      ..update(report!);
    _save(item);
    _watch();
    _changed();
  }

  Future<void> cancel(RemoteDownload item) async {
    final tools = _tools(item.service), name = tools?.cancel;
    if (name == null) throw const ToolFailure('external_service_removed');
    final result = await call(item.service, name, {tools!.cancelKey: item.job});
    // A running job may take a moment to stop; the service has the last word.
    item.update(RemoteDownload.jobIn(result)!);
    _save(item);
    _watch();
    _changed();
  }

  /// Takes in every job the services know, for the list of downloads.
  Future<void> refresh() async {
    await Future.wait([
      for (final (s, tools) in _offering.toList())
        if (s.available && tools.list != null)
          call(
            s.id,
            tools.list!,
            const {},
          ).then((result) => _listed(s.id, result)).catchError((Object _) {}),
    ]);
    _watch();
    _changed();
  }

  void _listed(String service, Map<String, dynamic> result) {
    for (final key in const ['jobs', 'downloads', 'tasks', 'items']) {
      for (final report in result[key] as List? ?? const []) {
        if (report is! Map) continue;
        final job = RemoteDownload.jobId(report);
        final url = RemoteDownloadTools.urlOf(report);
        if (job == null) continue;
        final known = _items.values
            .where((i) => i.service == service && i.job == job)
            .firstOrNull;
        if (known != null) {
          _apply(known, report);
        } else if (url != null) {
          _items['$service $job'] =
              RemoteDownload(
                  id: '$service $job',
                  service: service,
                  job: job,
                  url: url,
                  title: '$url',
                  created: DateTime.tryParse('${report['created_at']}')
                      ?.toLocal(),
                )
                ..foreign = true
                ..update(report);
        }
      }
    }
  }

  void _apply(RemoteDownload item, Map<Object?, Object?> report) {
    final before = item.state;
    item
      ..unreachable = false
      ..update(report);
    if (item.state != before) _save(item);
  }

  @override
  void addListener(VoidCallback listener) {
    super.addListener(listener);
    _watch();
  }

  @override
  void removeListener(VoidCallback listener) {
    super.removeListener(listener);
    if (!_disposed && !hasListeners) {
      _timer?.cancel();
      _timer = null;
    }
  }

  /// Keeps asking while somebody looks and something is still going on.
  void _watch({Duration? after}) {
    if (_disposed || !hasListeners) return;
    for (final item in _items.values) {
      if (_lost(item)) unawaited(_locate(item));
    }
    if (_asking || !_items.values.any((i) => i.state.active && reports(i))) {
      return;
    }
    _timer?.cancel();
    _timer = Timer(after ?? Duration.zero, () => unawaited(_ask()));
  }

  Future<void> _ask() async {
    _timer = null;
    if (_asking || _disposed) return;
    _asking = true;
    var failed = false;
    try {
      await Future.wait([
        for (final item in [..._items.values])
          if (item.state.active && reports(item))
            _question(item).catchError((Object _) {
              failed = true;
              item.unreachable = true;
            }),
      ]);
    } finally {
      _asking = false;
    }
    if (_disposed) return;
    _changed();
    _watch(after: failed ? pollInterval * 5 : pollInterval);
  }

  Future<void> _question(RemoteDownload item) async {
    final tools = _tools(item.service)!;
    final job = item.job;
    Map<Object?, Object?>? report;
    try {
      if (tools.get case final get?) {
        report = RemoteDownload.jobIn(
          await call(item.service, get, {tools.getKey: job}),
        );
      } else {
        final result = await call(item.service, tools.list!, const {});
        report = [
          for (final key in const ['jobs', 'downloads', 'tasks', 'items'])
            ...(result[key] as List? ?? const []).whereType<Map>(),
        ].where((r) => RemoteDownload.jobId(r) == job).firstOrNull;
      }
    } on ToolFailure catch (e) {
      if (!const {
        'not_found',
        'job_not_found',
        'task_not_found',
      }.contains(e.code)) {
        rethrow;
      }
    }
    // Started over or cancelled meanwhile: this answer is out of date.
    if (item.job != job || !item.state.active) return;
    _apply(item, report ?? const {'state': 'interrupted'});
  }

  bool _readable(SourceEntry entry) =>
      sources.configs.any((c) => c.id == entry.ref.instanceId && c.enabled);

  bool _lost(RemoteDownload item) =>
      item.state == RemoteDownloadState.completed &&
      item.search == RemoteFileSearch.none &&
      (item.file == null || !_readable(item.file!));

  /// Looks for the file again, e.g. after a shared folder came back.
  Future<void> locate(RemoteDownload item) {
    item.search = RemoteFileSearch.none;
    return _locate(item);
  }

  Future<void> _locate(RemoteDownload item) async {
    if (item.search == RemoteFileSearch.running) return;
    final path = item.path, job = item.job;
    item
      ..file = null
      ..search = RemoteFileSearch.running;
    scheduleMicrotask(_changed);
    SourceEntry? found;
    if (path != null) {
      try {
        await sources.load();
        found =
            ConnectorMcpServices.current?.downloaded(
              item.service,
              path,
              size: item.bytes,
            ) ??
            await _find(path, item.bytes);
      } catch (_) {
        // Said on the card: the file cannot be reached from here.
      }
    }
    if (_disposed || item.job != job) return;
    item
      ..file = found
      ..search = found == null
          ? RemoteFileSearch.missing
          : RemoteFileSearch.none;
    if (found != null) _save(item);
    _changed();
  }

  /// The first source that has the file, asking them all at once.
  Future<SourceEntry?> _find(String path, int? bytes) async {
    final result = Completer<SourceEntry?>();
    final asked = [
      for (final c in sources.configs)
        if (c.enabled && c.isFileSource)
          _findIn(c, path.split('/'), bytes)
              .timeout(const Duration(seconds: 30))
              .then<void>((found) {
                if (found != null && !result.isCompleted) {
                  result.complete(found);
                }
              })
              .catchError((Object _) {}),
    ];
    unawaited(
      Future.wait(asked).then((_) {
        if (!result.isCompleted) result.complete(null);
      }),
    );
    return result.future;
  }

  static const _depth = 2, _folders = 40;

  /// The source may share the download folder itself, a folder above it or
  /// one inside it, so the path can begin anywhere near the top.
  Future<SourceEntry?> _findIn(
    SourceConfig source,
    List<String> path,
    int? bytes,
  ) async {
    Future<List<SourceEntry>> read(ResourceRef? folder) async => folder == null
        ? (await sources.browse(
            source.id,
            const BrowseRequest(limit: 200),
          )).entries
        : await sources.browseDirectory(folder);

    Future<SourceEntry?> follow(List<SourceEntry> entries, int from) async {
      for (var i = from; ; i++) {
        final last = i == path.length - 1;
        final next = entries
            .where((e) => e.name == path[i] && e.isFolder != last)
            .firstOrNull;
        if (next == null) return null;
        if (last) {
          return bytes == null || next.size == null || next.size == bytes
              ? next
              : null;
        }
        entries = await read(next.ref);
      }
    }

    var level = <ResourceRef?>[null], opened = 0;
    for (var depth = 0; depth <= _depth; depth++) {
      final below = <ResourceRef?>[];
      for (final folder in level) {
        if (opened++ >= _folders) return null;
        final List<SourceEntry> entries;
        try {
          entries = await read(folder);
        } on PluginException {
          if (folder == null) rethrow;
          continue;
        }
        for (var i = 0; i < path.length; i++) {
          final found = await follow(entries, i);
          if (found != null) return found;
        }
        below.addAll([
          for (final e in entries)
            if (e.isFolder && !SourceConfig.isSystemIgnoredFolder(e.name))
              e.ref,
        ]);
      }
      level = below;
    }
    return null;
  }

  void _save(RemoteDownload item) {
    if (_disposed || item.foreign) return;
    unawaited(
      writer
          .write(LibraryStatements.execute, (
            'INSERT OR REPLACE INTO remote_downloads(id,data) VALUES (?,?)',
            [item.id, jsonEncode(item.toJson())],
          ))
          .catchError((Object _) {}),
    );
  }

  void _changed() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _timer?.cancel();
    _sourcesSettled?.cancel();
    unawaited(_serviceChanges.cancel());
    unawaited(_sourceChanges.cancel());
    super.dispose();
  }
}
