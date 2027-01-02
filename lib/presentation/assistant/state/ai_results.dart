import '../../../assistant/plugins/external/remote_downloads.dart';
import 'ai_chat_part.dart';

/// A page a search found, opened in its own app or in the browser.
class AiWebResult {
  const AiWebResult({
    required this.uri,
    required this.title,
    required this.video,
    this.duration,
    this.views,
    this.live = false,
  });

  /// The page that [item] comes from.
  factory AiWebResult.ofDownload(RemoteDownload item) => AiWebResult(
    uri: item.url,
    title: item.title.isEmpty || item.title == '${item.url}'
        ? item.url.host
        : item.title,
    video: true,
  );

  final Uri uri;
  final String title;

  /// Something to watch, unlike an article about it.
  final bool video;
  final Duration? duration;
  final int? views;

  /// Still on air, so there is no whole video yet.
  final bool live;

  static const _platforms = {
    'youtube.com': 'YouTube',
    'youtu.be': 'YouTube',
    'vimeo.com': 'Vimeo',
    'bilibili.com': 'Bilibili',
    'dailymotion.com': 'Dailymotion',
    'twitch.tv': 'Twitch',
    'wikipedia.org': 'Wikipedia',
    'archive.org': 'Internet Archive',
    'imdb.com': 'IMDb',
    'douban.com': 'Douban',
    'themoviedb.org': 'TMDB',
    'netflix.com': 'Netflix',
  };

  /// Whether [uri] is on [domain] or one of its subdomains.
  static bool _on(Uri uri, String domain) =>
      uri.host == domain || uri.host.endsWith('.$domain');

  /// The name people know the site by, or else its address.
  String get platform {
    for (final MapEntry(key: domain, value: name) in _platforms.entries) {
      if (_on(uri, domain)) return name;
    }
    // The end of an address tells whose site it is, so a long one loses its
    // start.
    final labels = uri.host.replaceFirst(RegExp(r'^(www|m)\.'), '').split('.');
    while (labels.length > 2 && labels.join('.').length > 30) {
      labels.removeAt(0);
    }
    return labels.join('.');
  }

  static String? _youTubeId(Uri uri) {
    final path = uri.pathSegments;
    final id = _on(uri, 'youtu.be')
        ? path.firstOrNull
        : !_on(uri, 'youtube.com')
        ? null
        : uri.path == '/watch'
        ? uri.queryParameters['v']
        : path.length == 2 && const {'shorts', 'live'}.contains(path.first)
        ? path.last
        : null;
    return id != null && RegExp(r'^[\w-]{11}$').hasMatch(id) ? id : null;
  }

  /// The same for every address of one video.
  String get key => switch (_youTubeId(uri)) {
    final id? => 'youtube:$id',
    null => '${uri.removeFragment()}',
  };

  /// A still from the platform's own image server. Addresses of pictures in
  /// tool results are never followed.
  Uri? get thumbnail => switch (_youTubeId(uri)) {
    final id? => Uri.https('i.ytimg.com', '/vi/$id/mqdefault.jpg'),
    null => null,
  };

  static bool _isVideoPage(Uri uri) =>
      _youTubeId(uri) != null ||
      _on(uri, 'vimeo.com') && RegExp(r'^/\d+').hasMatch(uri.path) ||
      _on(uri, 'bilibili.com') && uri.path.startsWith('/video/') ||
      _on(uri, 'dailymotion.com') && uri.path.startsWith('/video/');

  /// Null unless [row] names a page that is safe to hand to a browser.
  static AiWebResult? fromRow(Map<Object?, Object?> row) {
    // Links for a download service are not pages to visit.
    if (row['magnet'] != null || row['info_hash'] != null) return null;
    final address = row['webpage_url'] ?? row['url'] ?? row['link'];
    if (address is! String || address.length > 2000) return null;
    final uri = Uri.tryParse(address.trim());
    if (uri == null ||
        !(uri.isScheme('https') || uri.isScheme('http')) ||
        !uri.host.contains('.') ||
        uri.userInfo.isNotEmpty ||
        uri.path.endsWith('.torrent')) {
      return null;
    }
    final seconds = row['duration'], views = row['view_count'];
    final title = row['title'] ?? row['name'];
    final text = title is String ? title.trim() : '';
    return AiWebResult(
      uri: uri,
      title: text.isEmpty
          ? uri.host
          : text.substring(0, text.length.clamp(0, 200)),
      video: _isVideoPage(uri) || seconds is num || views is num,
      duration: seconds is num && seconds.isFinite && seconds > 0
          ? Duration(seconds: seconds.round())
          : null,
      views: views is num && views.isFinite && views > 0 ? views.round() : null,
      live: row['live'] == true,
    );
  }
}

/// A source that did not answer, with the search to repeat on it.
typedef AiFailedSource = ({String id, String query});

/// A download that a tool call handed to a service.
typedef AiStartedDownload = ({
  String service,
  Map<String, dynamic> arguments,
  Map<String, dynamic> result,
});

/// What the searches of one reply found, in the order it is shown: library
/// titles first, then files, videos and pages. Built from tool records on
/// the host, never from model text; the text only narrows the choice.
class AiResults {
  const AiResults({
    this.library = const [],
    this.files = const [],
    this.videos = const [],
    this.pages = const [],
    this.downloads = const [],
    this.failedSources = const [],
    this.searched = false,
    this.resuming = false,
    this.webQuotaReached = false,
  });

  /// Library media ids.
  final List<String> library;

  /// Playable files of sources: `ref` and `title`.
  final List<Map<String, dynamic>> files;
  final List<AiWebResult> videos, pages;
  final List<AiStartedDownload> downloads;
  final List<AiFailedSource> failedSources;

  /// A search finished, even when it found nothing.
  final bool searched;
  final bool webQuotaReached;

  /// The titles are ones the user has started.
  final bool resuming;

  bool get foundNothing =>
      searched &&
      library.isEmpty &&
      files.isEmpty &&
      videos.isEmpty &&
      pages.isEmpty &&
      failedSources.isEmpty &&
      !webQuotaReached;

  bool get isEmpty =>
      !searched &&
      !webQuotaReached &&
      failedSources.isEmpty &&
      downloads.isEmpty;

  static const _libraryTools = {
    'library_query',
    'search_media',
    'progress_query',
    'media_get',
  };
  static final _searchName = RegExp(r'(^|_)(search|find|lookup)(_|$)');

  /// Whether [tool] looks for something to watch or read.
  static bool isSearch(String? tool) =>
      tool != null &&
      (_libraryTools.contains(tool) || _isWeb(tool) || tool == 'web_fetch');

  /// Whether [part] made a service download the video behind an address.
  static bool startsDownload(AiChatPart part) =>
      part.phase == AiToolPhase.success &&
      (part.tool?.startsWith('mcp_') ?? false) &&
      RemoteDownloads.idOf(part.arguments, part.data) != null;

  static bool _isWeb(String tool) =>
      (tool.startsWith('mcp_') || tool.startsWith('official_')) &&
      _searchName.hasMatch(tool);

  static Iterable<Map<Object?, Object?>> _list(Object? value) =>
      value is List ? value.whereType<Map<Object?, Object?>>() : const [];

  /// Lower case, with every run of other characters as one space.
  static String _plain(String text) =>
      ' ${text.toLowerCase().replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), ' ').trim()} ';

  static final _cjk = RegExp(
    r'[\p{Script=Han}\p{Script=Hiragana}\p{Script=Katakana}]',
    unicode: true,
  );

  /// Whether [reply], already plain, names [title]. Chinese and Japanese put
  /// no spaces around a title.
  static bool _names(String reply, String title) {
    final plain = _plain(title);
    if (plain.trim().isEmpty) return false;
    return reply.contains(_cjk.hasMatch(plain) ? plain.trim() : plain);
  }

  /// The items the reply names, or all of them when it names none.
  static List<T> _named<T>(
    List<T> items,
    String reply,
    String Function(T) title,
  ) {
    final named = [
      for (final item in items)
        if (_names(reply, title(item))) item,
    ];
    return named.isEmpty ? items : named;
  }

  /// [tools] are the finished calls of one turn, [reply] its answer.
  static AiResults collect(Iterable<AiChatPart> tools, String reply) {
    final library = <String, String>{}, browsed = <String, String>{};
    final files = <String, Map<String, dynamic>>{};
    final web = <String, AiWebResult>{};
    final failed = <String, AiFailedSource>{};
    final downloads = <String, AiStartedDownload>{};
    var searched = false, quota = false, resuming = false;

    for (final part in tools) {
      final tool = part.tool, data = part.data;
      if (startsDownload(part)) {
        downloads[RemoteDownloads.idOf(part.arguments, data)!] = (
          service: data['service_id'] as String,
          arguments: part.arguments,
          result: data,
        );
        continue;
      }
      if (tool == null || !isSearch(tool)) continue;
      if (part.phase == AiToolPhase.failed) {
        quota |= _isWeb(tool) && part.text == 'quota_exceeded';
        continue;
      }
      if (part.phase != AiToolPhase.success) continue;
      // Reading one page or one title is not a search that can find nothing.
      searched |= tool != 'web_fetch' && tool != 'media_get';

      if (_libraryTools.contains(tool)) {
        resuming |= tool == 'progress_query' && data['progress'] != null;
        final query = part.arguments['query'];
        final filtered =
            tool != 'library_query' ||
            query is String && query.trim().isNotEmpty ||
            part.arguments['watched'] != null ||
            part.arguments['year'] != null;
        for (final row in [
          if (tool == 'media_get') data,
          ..._list(data['media']),
          ..._list(data['library']),
          ..._list(data['progress']),
        ]) {
          final id = row['media_id'], title = row['title'];
          if (id is! String || title is! String) continue;
          (filtered ? library : browsed)[id] = title;
        }
        for (final source in _list(data['sources'])) {
          final id = source['source_id'];
          if (id is! String) continue;
          if (source['error_code'] != null) {
            failed[id] = (id: id, query: query is String ? query : '');
            continue;
          }
          // A later search on the same source did answer.
          failed.remove(id);
          for (final entry in _list(source['entries'])) {
            final ref = entry['ref'];
            if (ref is! String || entry['is_folder'] == true) continue;
            files[ref] = {
              'ref': ref,
              'title': '${entry['title'] ?? ''}',
              'source_id': id,
            };
          }
        }
        continue;
      }
      for (final row in [
        if (tool == 'web_fetch') data,
        for (final key in const ['results', 'videos', 'items', 'entries'])
          ..._list(data[key]),
      ]) {
        final result = AiWebResult.fromRow(row);
        if (result != null) web.putIfAbsent(result.key, () => result);
      }
    }

    final plain = _plain(reply);
    // A plain listing of the library is a step on the way, unless the answer
    // is about it or it is all there is.
    final all = {...browsed, ...library};
    final namesLibrary = all.values.any((title) => _names(plain, title));
    final shown = namesLibrary
        ? all
        : library.isNotEmpty || web.isNotEmpty || files.isNotEmpty
        ? library
        : browsed;
    final videos = [
      for (final w in web.values)
        if (w.video) w,
    ];
    final pages = [
      for (final w in web.values)
        if (!w.video) w,
    ];
    return AiResults(
      library: [
        for (final e in _named([...shown.entries], plain, (e) => e.value))
          e.key,
      ],
      files: _named([...files.values], plain, (f) => f['title'] as String),
      videos: _named(videos, plain, (w) => w.title),
      pages: pages,
      downloads: [...downloads.values],
      failedSources: [...failed.values],
      searched: searched || web.isNotEmpty || all.isNotEmpty,
      resuming: resuming,
      webQuotaReached: quota && web.isEmpty,
    );
  }
}
