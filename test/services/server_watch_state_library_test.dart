import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/media_server_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:sqlite3/sqlite3.dart';

const _config = SourceConfig(
  id: 'jf',
  kind: SourceKind.jellyfin,
  name: 'Jellyfin',
  address: 'https://jellyfin.example.test',
  userId: 'user',
);

Map<String, Object?> _movie(
  String id, {
  Map<String, Object?>? user,
  Map<String, Object?> also = const {},
}) => {
  'Id': id,
  'Name': id,
  'Type': 'Movie',
  'MediaType': 'Video',
  'RunTimeTicks': 36000000000,
  'UserData': ?user,
  'MediaSources': [
    {'Id': id, 'Path': '/movies/$id.mkv', 'Size': 1},
  ],
  ...also,
};

class _Http extends SourceHttp {
  _Http(this.items) : super(_config, 'fixture');
  final List<Map<String, Object?>> items;
  final boxSets = <String, List<String>>{};
  int pageSize = 200;

  /// Holds back the movies of the collections.
  Future<void>? hold;
  int open = 0, mostOpen = 0;
  final asked = <Map<String, String>>[];

  @override
  Future<Map<String, dynamic>> json(
    String path, [
    Map<String, String> query = const {},
  ]) async {
    if (query['IncludeItemTypes'] == 'BoxSet') {
      return {
        'Items': [
          for (final id in boxSets.keys)
            {'Id': id, 'Name': 'Box $id', 'Type': 'BoxSet'},
        ],
      };
    }
    if (boxSets[query['ParentId']] case final members?) {
      open++;
      if (open > mostOpen) mostOpen = open;
      await (hold ?? Future<void>.delayed(const Duration(milliseconds: 1)));
      open--;
      return {
        'Items': [for (final id in members) _movie(id)],
      };
    }
    asked.add(query);
    final offset = int.parse(query['StartIndex'] ?? '0');
    final parent = query['ParentId'];
    final all = items.where((i) => i['ParentId'] == parent).toList();
    return {
      'Items': all.skip(offset).take(pageSize).toList(),
      'TotalRecordCount': all.length,
    };
  }
}

class _Sources extends SourceManager {
  _Sources(this.plugin);
  final JellyfinPlugin plugin;
  final marked = <(List<String>, bool)>[];
  Object? failure;
  @override
  List<SourceConfig> get configs => [_config];
  @override
  Future<void> load() async {}
  @override
  Future<void> reload() async {}
  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) =>
      plugin.browse(request, CallContext.forInstance(_config.id));
  @override
  Future<void> setWatched(
    List<ResourceRef> resources,
    bool watched, {
    void Function(List<ResourceRef> settled)? onSettled,
  }) async {
    marked.add(([for (final r in resources) r.id], watched));
    if (failure case final error?) throw error;
    onSettled?.call(resources);
  }
}

void main() {
  late LibraryService library;
  late _Http http;
  late _Sources sources;
  late String scope;
  void start(List<Map<String, Object?>> items, {Duration? wait}) {
    library = LibraryService(sqlite3.openInMemory(), startSync: false);
    http = _Http(items);
    final plugin = JellyfinPlugin(_config, http, collectionsWait: wait);
    sources = _Sources(plugin);
    addTearDown(plugin.dispose);
    addTearDown(sources.dispose);
    addTearDown(library.close);
    scope = library.addFileSource(_config.id);
  }

  Future<void> scan() => library.scan(scope, sources);
  String resource(String item) =>
      library.resourceFor(ResourceRef('jf', item))!['id'] as String;
  String media(String item) =>
      library.resourceFor(ResourceRef('jf', item))!['media_id'] as String;

  group('what the server knows', () {
    final long = DateTime.now().subtract(const Duration(days: 3));
    final user = <String, Object?>{
      'PlaybackPositionTicks': 6000000000,
      'Played': false,
      'LastPlayedDate': long.toUtc().toIso8601String(),
    };

    test('is the start for a title without a record here', () async {
      start([
        _movie('begun', user: user),
        _movie('seen', user: {'PlaybackPositionTicks': 0, 'Played': true}),
        _movie('new', user: {'PlaybackPositionTicks': 0, 'Played': false}),
      ]);
      await scan();
      expect(http.asked.last['EnableUserData'], 'true');
      final begun = library.progressOf(resource('begun'))!;
      expect(begun.position, const Duration(minutes: 10));
      expect(begun.updatedAt, long.millisecondsSinceEpoch);
      expect(library.continueWatching().map((r) => r['title']), ['begun']);
      expect(library.isWatched(media('seen')), isTrue);
      expect(library.checkpoint(resource('new')), isNull);
    });

    test(
      'does not replace something newer here, but something older',
      () async {
        start([_movie('m', user: user)]);
        await scan();
        final id = resource('m');
        library.saveProgress(
          id,
          library.beginSession(id),
          const Duration(minutes: 30),
          const Duration(hours: 1),
        );
        await scan();
        expect(library.progressOf(id)!.position, const Duration(minutes: 30));
        // Taken back here, while the server still says otherwise.
        library.setWatched(media('m'), false);
        await scan();
        expect(library.progressOf(id)!.position, Duration.zero);

        user['PlaybackPositionTicks'] = 12000000000;
        user['LastPlayedDate'] = DateTime.now()
            .add(const Duration(minutes: 5))
            .toUtc()
            .toIso8601String();
        await scan();
        expect(library.progressOf(id)!.position, const Duration(minutes: 20));
      },
    );
  });

  test('marking a title tells the server, whose failure stays there', () async {
    start([_movie('m')]);
    library.followSources(sources);
    await scan();
    await library.setWatchedAsync(media('m'), true);
    expect(sources.marked.single.$1, ['m']);
    expect(sources.marked.single.$2, isTrue);
    sources.failure = StateError('offline');
    await library.setWatchedAsync(media('m'), false);
    await pumpEventQueue();
    expect(sources.marked, hasLength(2));
    expect(library.isWatched(media('m')), isFalse);
  });

  test('the detail page and the filter agree about versions', () async {
    start([
      _movie(
        'm',
        also: {
          'MediaSourceCount': 2,
          'MediaSources': [
            {'Id': 'a', 'Path': '/m/a.mkv'},
            {'Id': 'b', 'Path': '/m/b.mkv'},
          ],
        },
      ),
      _movie('other'),
    ]);
    // The versions are listed from the item itself.
    final item = http.items.first;
    await sources.dispose();
    final plugin = JellyfinPlugin(_config, _Versions(http.items, item));
    sources = _Sources(plugin);
    addTearDown(plugin.dispose);
    await scan();
    final movie = media('version:m:a');
    expect(media('version:m:b'), movie);
    void agree(bool watched) {
      expect(library.isWatched(movie), watched);
      expect(
        library.query(watched: true).map((r) => r['id']).contains(movie),
        watched,
      );
      expect(library.isWatched(media('other')), isFalse);
    }

    agree(false);
    final version = resource('version:m:a');
    library.saveProgress(
      version,
      library.beginSession(version),
      const Duration(hours: 1),
      const Duration(hours: 1),
      completed: true,
    );
    agree(true);
    library.setWatched(movie, false);
    agree(false);
  });

  group('titles the server found nothing about', () {
    const nothing = <String, Object?>{
      'ProviderIds': <String, Object?>{},
      'Genres': <Object?>[],
      'People': <Object?>[],
      'ImageTags': {'Primary': 'frame'},
      'ProductionYear': 2010,
    };
    test('are left to the App, all others are not', () async {
      start([
        _movie('plain', also: nothing),
        _movie('described', also: {...nothing, 'Overview': 'Mine.'}),
        _movie(
          'known',
          also: {
            ...nothing,
            'ProviderIds': {'Tmdb': '1'},
          },
        ),
        // Says nothing about the fields.
        _movie('silent'),
        for (final (id, known) in [('raw', false), ('show', true)]) ...[
          {
            'Id': id,
            'Name': id,
            'Type': 'Series',
            'IsFolder': true,
            ...nothing,
            if (known) 'Overview': 'A show.',
          },
          {
            ..._movie('$id-1', also: nothing),
            'Type': 'Episode',
            'ParentId': id,
            'SeriesId': id,
          },
        ],
      ]);
      await scan();
      String? provider(String item) =>
          library.metadata.association(media(item))?.provider;
      expect(provider('plain'), isNull);
      expect(provider('raw-1'), isNull);
      for (final id in ['described', 'known', 'silent', 'show-1']) {
        expect(provider(id), 'server:jf', reason: id);
      }
      expect(library.mediaTitle(media('plain')), 'plain.mkv');
    });
  });

  group('collections', () {
    Object? collection(String item) =>
        (library.metadata.fields(media(item))['collection'] as Map?)?['name'];

    test('are read a few at a time', () async {
      start([_movie('m9')]);
      for (var i = 0; i < 12; i++) {
        http.boxSets['b$i'] = ['m$i'];
      }
      await scan();
      expect(collection('m9'), 'Box b9');
      expect(http.mostOpen, inInclusiveRange(2, 4));
    });

    test('that take long neither stop the scan nor get lost', () async {
      final arrived = Completer<void>();
      start([
        for (var i = 0; i < 6; i++) _movie('m$i'),
      ], wait: const Duration(milliseconds: 20));
      http
        ..pageSize = 2
        ..boxSets['b'] = ['m0', 'm5']
        ..hold = arrived.future;
      final scanning = scan();
      // The first page goes out without them.
      while (http.asked.length < 2) {
        await Future<void>.delayed(const Duration(milliseconds: 2));
      }
      expect(collection('m0'), isNull);
      arrived.complete();
      await scanning;
      expect(collection('m0'), 'Box b');
      expect(collection('m1'), isNull);
      expect(collection('m5'), 'Box b');
      expect(library.query(), hasLength(6));
    });

    test('that never come leave a complete scan', () async {
      start([_movie('m')], wait: const Duration(milliseconds: 20));
      http
        ..boxSets['b'] = ['m']
        ..hold = Completer<void>().future;
      await scan();
      expect(library.query(), hasLength(1));
      expect(library.fileSourceList().single.error, isNull);
    });
  });
}

class _Versions extends _Http {
  _Versions(super.items, this.item);
  final Map<String, Object?> item;
  @override
  Future<Map<String, dynamic>> json(
    String path, [
    Map<String, String> query = const {},
  ]) async => path.endsWith('/Items/m') ? item : super.json(path, query);
}
