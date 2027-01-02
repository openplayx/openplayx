import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/metadata/metadata_queue_runner.dart';
import 'package:openplayx/capabilities/playback/models/episode_queue.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/media_server_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/presentation/library/controllers/media_detail_controller.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:sqlite3/sqlite3.dart';

import '../support/player_harness.dart';

const _config = SourceConfig(
  id: 'jellyfin',
  kind: SourceKind.jellyfin,
  name: 'Test',
  address: 'https://jellyfin.example.test',
  userId: 'user',
);
const _primary = ResourceRef('jellyfin', 'version:film:1080p');
const _otherVersion = ResourceRef('jellyfin', 'version:film:720p');
const _secondPart = ResourceRef('jellyfin', 'film-part-2');

class _Catalog extends SourceHttp {
  _Catalog() : super(_config, 'fixture');

  bool hasParts = true;
  int partRequests = 0;

  Map<String, dynamic> get _movie => {
    'Id': 'film',
    'Name': 'Multipart movie',
    'Type': 'Movie',
    'MediaType': 'Video',
    'MediaSources': [
      {'Id': '1080p', 'Name': 'Film 1080p', 'Size': 1000},
      {'Id': '720p', 'Name': 'Film 720p', 'Size': 800},
    ],
    'PartCount': hasParts ? 2 : 1,
    'SpecialFeatureCount': 1,
  };

  @override
  Future<Map<String, dynamic>> json(
    String path, [
    Map<String, String> query = const {},
  ]) async => switch (path) {
    'Users/user/Items' => {
      'Items': [
        query['Fields']?.contains('PartCount') == true
            ? _movie
            : (_movie..remove('PartCount')),
      ],
    },
    'Users/user/Items/film' => _movie,
    'Videos/film/AdditionalParts' => _parts(query),
    _ => throw StateError('Unexpected request $path'),
  };

  Map<String, dynamic> _parts(Map<String, String> query) {
    expect(query, {'userId': 'user'});
    partRequests++;
    return {
      'Items': [
        if (hasParts)
          {
            'Id': 'film-part-2',
            'Name': 'Film Part 2',
            'Type': 'Video',
            'MediaType': 'Video',
            'Path': '/videos/Film Part 2.mkv',
            'ParentId': 'folder',
          },
      ],
    };
  }

  @override
  Future<List<dynamic>> jsonList(
    String path, [
    Map<String, String> query = const {},
  ]) async {
    expect(path, 'Users/user/Items/film/SpecialFeatures');
    return [
      {
        'Id': 'feature',
        'Name': 'Making Of',
        'Type': 'Video',
        'MediaType': 'Video',
      },
    ];
  }
}

class _Sources extends SourceManager {
  _Sources(this.plugin);
  final JellyfinPlugin plugin;

  @override
  List<SourceConfig> get configs => [_config];

  @override
  Future<void> load() async {}

  @override
  Future<void> reload() async {}

  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) =>
      plugin.browse(request, CallContext.forInstance(_config.id));
}

Future<
  ({LibraryService library, _Sources sources, _Catalog catalog, String scope})
>
_scan({bool previouslyPlayedPart = false}) async {
  final library = LibraryService(sqlite3.openInMemory(), startSync: false);
  final catalog = _Catalog();
  final sources = _Sources(JellyfinPlugin(_config, catalog));
  addTearDown(sources.plugin.dispose);
  addTearDown(sources.dispose);
  addTearDown(library.close);
  if (previouslyPlayedPart) {
    library.register(const SourceEntry(_secondPart, 'Part 2', isFolder: false));
  }
  final scope = library.addFileSource(_config.id);
  await library.scan(scope, sources);
  return (library: library, sources: sources, catalog: catalog, scope: scope);
}

void main() {
  test(
    'movie parts share a card, resume the recorded part, and complete in order',
    () async {
      final fixture = await _scan(previouslyPlayedPart: true);
      final library = fixture.library;
      final poster = (await library.queryAsync(topLevel: true)).single;
      final film = poster['id'] as String;
      final detail = MediaDetailController(service: library, media: poster);
      addTearDown(detail.dispose);

      final second = detail.movieParts.last;
      expect(detail.movieParts.map((part) => part.episode ?? 1), [1, 2]);
      expect(fixture.catalog.partRequests, 1);
      expect(detail.extras.single.title, 'Making Of');
      expect(library.versionList(film).map((file) => file.ref.id), [
        _primary.id,
        _otherVersion.id,
      ]);
      expect(library.versionList(second.id).single.ref.id, _secondPart.id);
      expect(detail.summary().target, film);
      expect(
        EpisodeQueue.load(library, _otherVersion).next?.ref.id,
        _secondPart.id,
      );
      final metadata = MetadataQueueRunner(
        library,
        fixture.sources,
        report: (_, _) {},
      );
      addTearDown(metadata.dispose);
      metadata.queue.boost([second.id]);
      await metadata.runBatch(allowOnline: false, maxItems: 1);
      expect(metadata.queue.item(second.id)?['error_code'], 'moviePart');

      void save(ResourceRef ref, Duration position, {bool completed = false}) {
        final id = library.resourceFor(ref)!['id'] as String;
        library.saveProgress(
          id,
          library.beginSession(id),
          position,
          const Duration(minutes: 5),
          completed: completed,
        );
      }

      save(_primary, const Duration(minutes: 5), completed: true);
      expect(detail.summary().target, second.id);
      expect(library.isWatched(film), isFalse);
      expect(await library.queryAsync(topLevel: true, watched: true), isEmpty);

      save(_secondPart, const Duration(minutes: 2));
      expect(detail.summary().target, second.id);
      expect(detail.summary().progress?.position, const Duration(minutes: 2));
      final history = (await library.continueWatchingAsync()).single;
      expect(history['id'], film);
      expect(history['resource_media_id'], second.id);
      expect(history['resource_id'], library.resourceFor(_secondPart)!['id']);

      // Deleting the record takes both parts, and undoing brings both back.
      final deletion = await library.records.delete(film, undoable: true);
      expect(await library.continueWatchingAsync(), isEmpty);
      expect(library.records.has(film), isFalse);
      expect(await library.records.undo(deletion!), isTrue);
      expect(detail.summary().target, second.id);
      expect((await library.continueWatchingAsync()).single['id'], film);

      save(_secondPart, const Duration(minutes: 5), completed: true);
      expect(library.isWatched(film), isTrue);
      expect(
        (await library.queryAsync(topLevel: true, watched: true)).single['id'],
        film,
      );
      expect(await library.continueWatchingAsync(), isEmpty);

      fixture.catalog.hasParts = false;
      await library.scan(fixture.scope, fixture.sources);
      expect(detail.movieParts, isEmpty);
      expect(detail.extras.single.title, 'Making Of');
      expect((await library.queryAsync(topLevel: true)).single['id'], film);
    },
  );

  testWidgets('natural end opens the next movie part once', (tester) async {
    final fixture = await _scan();
    final requests = <(String, bool)>[];
    SourceSelection selection(ResourceRef ref) => SourceSelection(
      ref.id,
      PlayableStream(Uri.https('example.test', '/${ref.id}')),
      ref: ref,
    );
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.desktop,
      library: fixture.library,
      seekBehavior: const SeekBehavior.after(Duration(milliseconds: 200)),
      selectMedia:
          (ref, name, {entry, startFromBeginning = false, wanted}) async {
            requests.add((ref.id, startFromBeginning));
            return SourceSelection(
              ref.id,
              PlayableStream(Uri.https('example.test', '/${ref.id}')),
              ref: ref,
              startFromBeginning: startFromBeginning,
            );
          },
    );
    await h.page.playSelection(selection(_primary));
    await tester.pumpAndSettle();
    expect(h.page.controller.episodes.movieParts, isTrue);

    h.backend.report(status: PlaybackStatus.paused);
    await tester.pump();
    expect(requests, isEmpty);
    h.backend.report(status: PlaybackStatus.playing);
    unawaited(h.page.controller.tools.seekAbsolute(h.backend.value.duration));
    expect(h.page.controller.tools.seekStatus.waiting, isTrue);
    h.backend.report(
      status: PlaybackStatus.ended,
      position: h.backend.value.duration,
    );
    await tester.pumpAndSettle();
    expect(requests, isEmpty);

    await h.page.playSelection(selection(_primary));
    await tester.pumpAndSettle();
    h.backend.report(
      status: PlaybackStatus.ended,
      position: h.backend.value.duration,
    );
    h.backend.report(status: PlaybackStatus.ended);
    await tester.pumpAndSettle();
    expect(requests, [(_secondPart.id, true)]);
    expect(h.backend.opened.last.path, '/${_secondPart.id}');

    h.backend.report(
      status: PlaybackStatus.ended,
      position: h.backend.value.duration,
    );
    await tester.pumpAndSettle();
    expect(requests, [(_secondPart.id, true)]);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });
}
