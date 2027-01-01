import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/media_server_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:sqlite3/sqlite3.dart';

SourceConfig _config(SourceKind kind) => SourceConfig(
  id: kind.name,
  kind: kind,
  name: kind.label,
  address: 'https://${kind.name}.example.test',
  userId: 'user',
);

Map<String, Object?> _file(String item, String name) => {
  'Id': 'mediasource_$item',
  'ItemId': item,
  'Path': '/movies/$name',
  'Size': int.parse(item),
  'Container': 'mp4',
  'SupportsDirectPlay': true,
};

/// Answers as Emby 4.10.2 does: a list holds no field of [_onRequest] that the
/// request does not name, a single item holds them all. Every version is an
/// item of its own. As Jellyfin it always sends everything.
class _Emby extends SourceHttp {
  _Emby([SourceKind kind = SourceKind.emby]) : super(_config(kind), 'fixture');

  static const _onRequest = {
    'ProductionYear',
    'AlternateMediaSources',
    'Taglines',
    'MediaSources',
    'ProviderIds',
    'Overview',
  };

  /// What the App asked for before it knew of these fields.
  bool asBefore = false;
  final items = <String, Map<String, Object?>>{};

  /// The movies of the only collection.
  List<String> collection = const [];
  final played = <(String path, String? source)>[];

  void movie(
    String id,
    String title,
    List<Map<String, Object?>> files, {
    Map<String, Object?> also = const {},
  }) => items[id] = {
    'Id': id,
    'Name': title,
    'Type': 'Movie',
    'MediaType': 'Video',
    'IsFolder': false,
    'RunTimeTicks': 36000000000,
    'ProductionYear': 2024,
    'Overview': 'A film.',
    'ProviderIds': {'Tmdb': '603'},
    'MediaSources': files,
    'UserData': {'PlaybackPositionTicks': 0, 'Played': false},
    ...also,
  };

  Map<String, Object?> _listed(
    Map<String, Object?> item,
    Map<String, String> query,
  ) {
    final asked = {...?query['Fields']?.split(',')};
    if (asBefore) {
      asked.removeAll({'ProductionYear', 'AlternateMediaSources', 'Taglines'});
    }
    return {
      for (final MapEntry(:key, :value) in item.entries)
        if (config.kind == SourceKind.jellyfin ||
            !_onRequest.contains(key) ||
            asked.contains(key))
          key: key == 'MediaSources' && !asked.contains('AlternateMediaSources')
              ? [(value! as List).first]
              : value,
    };
  }

  @override
  Future<Map<String, dynamic>> json(
    String path, [
    Map<String, String> query = const {},
  ]) async {
    final parts = path.split('/');
    if (parts.last == 'AdditionalParts') {
      return {
        'Items': [_listed(_extra('91', 'Film-cd2.mp4'), query)],
      };
    }
    if (parts.last != 'Items') return items[parts.last]!;
    final listed = switch (query) {
      {'IncludeItemTypes': 'BoxSet'} => [
        if (collection.isNotEmpty)
          {'Id': 'box', 'Name': 'The Box', 'Type': 'BoxSet'},
      ],
      // Without an order, a collection names any version of a movie.
      {'ParentId': 'box'} => [
        for (final id in collection) {...items.values.first, 'Id': id},
      ],
      _ => items.values,
    };
    return {
      'Items': [for (final item in listed) _listed(item, query)],
    };
  }

  static Map<String, Object?> _extra(String id, String file) => {
    'Id': id,
    'Name': 'Extra $id',
    'Type': 'Video',
    'MediaType': 'Video',
    'MediaSources': [_file(id, file)],
  };

  @override
  Future<List<dynamic>> jsonList(
    String path, [
    Map<String, String> query = const {},
  ]) async => [
    if (path.endsWith('/SpecialFeatures'))
      _listed(_extra('90', 'Making Of.mp4'), query)
    else
      for (final item in items.values) _listed(item, query),
  ];

  @override
  Future<Object?> request(
    String path, {
    String method = 'POST',
    Map<String, String> query = const {},
    Map<String, dynamic>? body,
  }) async => path.endsWith('/PlaybackInfo')
      ? {
          'MediaSources': [
            for (final item in items.values) ...item['MediaSources']! as List,
          ],
        }
      : null;

  @override
  Future<PlayableStream> stream(
    String path, {
    Map<String, String> query = const {},
    String? filename,
    int? contentLength,
    Object? cacheVersion,
  }) async {
    played.add((path, query['MediaSourceId']));
    return PlayableStream(Uri.parse('http://127.0.0.1/stream'));
  }
}

class _Sources extends SourceManager {
  _Sources(Iterable<SourceHttp> servers)
    : plugins = {
        for (final http in servers)
          http.config.id: JellyfinPlugin(http.config, http),
      };
  final Map<String, JellyfinPlugin> plugins;
  @override
  List<SourceConfig> get configs => [for (final p in plugins.values) p.config];
  @override
  Future<void> load() async {}
  @override
  Future<void> reload() async {}
  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) =>
      plugins[id]!.browse(request, CallContext.forInstance(id));
}

const _large = 'Film (2024) - 2160p.mp4', _small = 'Film (2024) - 1080p.mp4';

void main() {
  late LibraryService library;
  late _Emby emby;
  late _Sources sources;
  late List<String> scopes;
  void start([List<_Emby> others = const []]) {
    library = LibraryService(sqlite3.openInMemory(), startSync: false);
    addTearDown(library.close);
    sources = _Sources([emby, ...others]);
    addTearDown(sources.dispose);
    for (final plugin in sources.plugins.values) {
      addTearDown(plugin.dispose);
    }
    scopes = [for (final c in sources.configs) library.addFileSource(c.id)];
  }

  Future<void> scan() async {
    for (final scope in scopes) {
      await library.scan(scope, sources);
    }
  }

  setUp(() => emby = _Emby());
  void film({Map<String, Object?> also = const {}}) =>
      emby.movie('16', 'Film', [
        // The other version may come first.
        _file('17', _small),
        _file('16', _large),
      ], also: also);
  String resource(String item) =>
      library.resourceFor(ResourceRef('emby', item))!['id'] as String;
  Future<List<SourceEntry>> versions() async => (await sources.browse(
    'emby',
    const BrowseRequest(node: ResourceRef('emby', 'versions:16')),
  )).entries;

  test('every list shows all versions and the year', () async {
    film();
    start();
    final plugin = sources.plugins['emby']!;
    final context = CallContext.forInstance('emby');
    for (final entry in [
      for (final scan in [true, false])
        (await sources.browse(
          'emby',
          BrowseRequest(forLibraryScan: scan),
        )).entries.single,
      (await plugin.search(
        'Film',
        const BrowseRequest(),
        context,
      )).entries.single,
      (await plugin.recent(5, context)).single,
    ]) {
      expect(entry.ref.id, 'versions:16');
      expect(entry.media!.year, 2024);
    }
    expect((await versions()).map((e) => (e.name, e.size)), [
      (_small, 17),
      (_large, 16),
    ]);
  });

  test('each version plays its own file', () async {
    film();
    start();
    final plugin = sources.plugins['emby']!;
    for (final entry in await versions()) {
      await (await plugin.resolve(
        ResolveRequest(entry.ref),
        CallContext.forInstance('emby'),
      )).release();
    }
    expect(emby.played, [
      ('Videos/16/stream', 'mediasource_17'),
      ('Videos/16/stream', 'mediasource_16'),
    ]);
  });

  test('a library from before gets them with the next scan', () async {
    film(
      also: {
        'MediaSources': [_file('16', _large), _file('17', _small)],
      },
    );
    emby.asBefore = true;
    start();
    await scan();
    final id = resource('16');
    final movie = library.query().single['id'] as String;
    expect(library.versionList(movie), hasLength(1));
    expect(library.query(year: 2024), isEmpty);
    library.saveProgress(
      id,
      library.beginSession(id),
      const Duration(minutes: 30),
      const Duration(hours: 1),
    );

    emby.asBefore = false;
    await scan();
    expect(library.query(year: 2024).single['id'], movie);
    expect(library.versionList(movie).map((v) => v.name), {_large, _small});
    // The file it had is still the same one, with its progress.
    expect(resource('16'), id);
    expect(library.progressOf(id)!.position, const Duration(minutes: 30));
    expect(library.continueWatching(), hasLength(1));

    final other = resource('version:16:mediasource_17');
    library.saveProgress(
      other,
      library.beginSession(other),
      const Duration(hours: 1),
      const Duration(hours: 1),
      completed: true,
    );
    expect(library.isWatched(movie), isTrue);
    library.setWatched(movie, false);
    expect(library.isWatched(movie), isFalse);
  });

  test('a movie joins the same one of another server', () async {
    film();
    final jellyfin = _Emby(SourceKind.jellyfin)
      ..movie('5', 'Film', [_file('5', 'Film (2024).mp4')]);
    emby.asBefore = true;
    start([jellyfin]);
    await scan();
    expect(library.query(), hasLength(2));
    emby.asBefore = false;
    await scan();
    final movie = library.query().single['id'] as String;
    expect(library.versionList(movie), hasLength(3));
  });

  test('a collection may name another version of its movie', () async {
    film();
    emby.collection = ['17'];
    start();
    await scan();
    final movie = library.query().single['id'] as String;
    expect(
      (library.metadata.fields(movie)['collection'] as Map?)?['name'],
      'The Box',
    );
  });

  test('a movie with nothing but a tag line is known to the server', () async {
    emby.movie(
      '3',
      'Film',
      [_file('3', 'Film (2024).mp4')],
      also: {
        'Overview': null,
        'ProviderIds': <String, Object?>{},
        'Taglines': ['Mine.'],
      },
    );
    start();
    await scan();
    final movie = library.query().single['id'] as String;
    expect(library.metadata.association(movie)?.provider, 'server:emby');
  });

  test('extras and further parts have a file name and a size', () async {
    film();
    start();
    for (final (node, name, size) in [
      ('extras:16', 'Making Of.mp4', 90),
      ('parts:16', 'Film-cd2.mp4', 91),
    ]) {
      final entry = (await sources.browse(
        'emby',
        BrowseRequest(node: ResourceRef('emby', node), forLibraryScan: true),
      )).entries.single;
      expect((entry.name, entry.size), (name, size));
    }
  });
}
