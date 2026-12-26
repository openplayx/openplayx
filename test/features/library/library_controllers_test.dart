import 'dart:io';
import 'dart:convert';
import 'dart:async';

import 'package:flutter/widgets.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/presentation/library/controllers/home_controller.dart';
import 'package:openplayx/presentation/library/controllers/media_detail_controller.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../support/library_test_helpers.dart';
import 'media_detail_preview_test.dart' show SeasonSources;

import 'package:openplayx/l10n/generated/app_localizations.dart';

class _PausedQueryLibrary extends LibraryService {
  _PausedQueryLibrary(Directory directory)
    : super(
        sqlite3.open('${directory.path}/library.sqlite3'),
        configuration: sqlite3.open('${directory.path}/configuration.sqlite3'),
        ownWriter: true,
        startSync: false,
      );

  Completer<void>? queryGate;
  int pausedQueries = 0;
  int resumeQueries = 0;

  @override
  Future<List<Map<String, Object?>>> continueWatchingAsync({
    int limit = 200,
    int offset = 0,
  }) {
    resumeQueries++;
    return super.continueWatchingAsync(limit: limit, offset: offset);
  }

  @override
  Future<List<Map<String, Object?>>> queryAsync({
    String? contentType,
    String search = '',
    String? genre,
    int? year,
    int? age,
    int? score,
    bool? watched,
    bool topLevel = false,
    Set<String>? onlyGroups,
    bool includeTotal = true,
    int offset = 0,
    int limit = 40,
  }) async {
    final gate = queryGate;
    final rows = await super.queryAsync(
      contentType: contentType,
      search: search,
      genre: genre,
      year: year,
      age: age,
      score: score,
      watched: watched,
      topLevel: topLevel,
      onlyGroups: onlyGroups,
      includeTotal: includeTotal,
      offset: offset,
      limit: limit,
    );
    if (gate != null) {
      pausedQueries++;
      await gate.future;
      pausedQueries--;
    }
    return rows;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late LibraryService library;

  setUp(() => library = LibraryService(sqlite3.openInMemory()));
  tearDown(() => library.close());

  String film() {
    final id = library.register(
      const SourceEntry(
        ResourceRef('nas', '/films/Film.mp4'),
        'Film.mp4',
        isFolder: false,
      ),
    );
    addToLibrary(library, id);
    return id;
  }

  group('MediaDetailController', () {
    test('a movie plays its version and tracks progress', () {
      final id = film();
      final controller = MediaDetailController(
        service: library,
        media: {'id': id, 'title': 'Film'},
      );
      addTearDown(controller.dispose);
      expect(controller.series, isFalse);
      expect(controller.playable, isTrue);
      final version = controller.versions(id).single;
      expect(
        (version.ref.instanceId, version.ref.id),
        ('nas', '/films/Film.mp4'),
      );
      expect(controller.latestProgress(id), isNull);

      final session = library.beginSession(version.id);
      library.saveProgress(
        version.id,
        session,
        const Duration(minutes: 3),
        const Duration(minutes: 90),
      );
      final progress = controller.latestProgress(id)!;
      expect(progress.inProgress, isTrue);
      expect(progress.position, const Duration(minutes: 3));
    });

    testWidgets('series resumes progress from another version of an episode', (
      tester,
    ) async {
      final sources = SeasonSources();
      addTearDown(sources.dispose);
      final binding = library.addFileSource('s', name: 'NAS');
      await tester.runAsync(() => library.scan(binding, sources));
      final show = library
          .query(search: 'Show')
          .firstWhere((m) => m['title'] == 'Show');
      final controller = MediaDetailController(service: library, media: show);
      addTearDown(controller.dispose);
      final episodes = controller.playableEpisodes().single.episodes;
      library.setWatched(episodes.first.id, true);
      final episode = episodes[1];
      library.db.execute(
        'INSERT INTO resources(id,media_id,source,item,name,size) VALUES (?,?,?,?,?,?)',
        [
          'alternate',
          episode.id,
          's',
          '/alternate.mkv',
          'Episode 1080p HDR',
          4096,
        ],
      );
      library.repository.insertLocator('s', '/alternate.mkv', 'alternate');
      addToLibrary(library, episode.id);
      library.saveProgress(
        'alternate',
        library.beginSession('alternate'),
        const Duration(minutes: 12),
        const Duration(minutes: 50),
      );
      final summary = controller.summary(sourceName: (_) => 'NAS');
      final l = lookupAppLocalizations(const Locale('en'));
      expect(summary.target, episode.id);
      expect(summary.episode?.episode, 2);
      expect(summary.resumes, isTrue);
      expect(summary.fraction, closeTo(.24, .001));
      expect(summary.playLabel(l), l.detailResumeEpisode(1, 2));
      expect(summary.sources, ['NAS']);
      library.setWatched(episode.id, true);
      expect(controller.nextEpisode(), episodes[2].id);
    });

    test('extras show without the series prefix', () {
      expect(
        MediaDetailController.extraTitle('Show - S01 Extra - Making Of.mkv'),
        'Making Of',
      );
      expect(MediaDetailController.extraTitle('Trailer.mp4'), 'Trailer');
    });
  });

  group('HomeController', () {
    for (final hideDuringDisable in [false, true]) {
      test(
        're-enabling restores shelves during a pending disable (hidden: $hideDuringDisable)',
        () async {
          final directory = Directory.systemTemp.createTempSync('opx-toggle-');
          final service = _PausedQueryLibrary(directory);
          final id = service.register(
            const SourceEntry(
              ResourceRef('nas', '/film.mp4'),
              'Film.mp4',
              isFolder: false,
            ),
          );
          addToLibrary(service, id);
          service.repository.configuration.execute(
            'INSERT INTO plugin_instance_configs(instance_id,plugin_id,config_json,config_version,revision,enabled_desired) VALUES (?,?,?,?,?,?)',
            ['test', 'source.local', '{}', 1, 1, 1],
          );
          final controller = HomeController(service);
          addTearDown(() {
            controller.dispose();
            service.close();
            directory.deleteSync(recursive: true);
          });
          Future<void> until(bool Function() ready) async {
            for (var i = 0; i < 200 && !ready(); i++) {
              await Future<void>.delayed(const Duration(milliseconds: 10));
            }
            expect(ready(), isTrue);
          }

          await until(() => controller.shelves.recentlyAdded.isNotEmpty);
          final gate = service.queryGate = Completer<void>();
          service.repository.configuration.execute(
            'UPDATE plugin_instance_configs SET enabled_desired=0',
          );
          controller.refresh();
          expect(controller.shelves.recentlyAdded, isEmpty);
          await until(() => service.pausedQueries == 3);
          if (hideDuringDisable) {
            controller.setVisible(false);
            gate.complete();
            await until(() => service.pausedQueries == 0);
            await pumpEventQueue();
          }
          service.queryGate = null;
          service.repository.configuration.execute(
            'UPDATE plugin_instance_configs SET enabled_desired=1',
          );
          controller.refresh();
          controller.setVisible(true);
          await until(() => controller.shelves.recentlyAdded.isNotEmpty);
          expect(controller.shelves.recentlyAdded.single['id'], id);
          if (!hideDuringDisable) {
            // The old disabled snapshot must not overwrite the restored list.
            gate.complete();
            await until(() => service.pausedQueries == 0);
            await pumpEventQueue();
            expect(controller.shelves.recentlyAdded.single['id'], id);
          }
        },
      );
    }

    for (final quick in [true, false]) {
      test(
        'closing the library during a ${quick ? "progress" : "full"} refresh is silent',
        () async {
          final directory = Directory.systemTemp.createTempSync('opx-closing-');
          addTearDown(() => directory.deleteSync(recursive: true));
          final service = _PausedQueryLibrary(directory);
          void add(String name) => addToLibrary(
            service,
            service.register(
              SourceEntry(
                ResourceRef('nas', '/$name.mp4'),
                '$name.mp4',
                isFolder: false,
              ),
            ),
          );
          final errors = <Object>[];
          await runZonedGuarded(() async {
            add('one');
            final controller = HomeController(service);
            for (
              var i = 0;
              i < 200 && controller.shelves.recentlyAdded.isEmpty;
              i++
            ) {
              await Future<void>.delayed(const Duration(milliseconds: 10));
            }
            expect(controller.shelves.recentlyAdded, hasLength(1));
            await pumpEventQueue();
            final resumes = service.resumeQueries;
            if (!quick) add('two');
            var notified = 0;
            controller.addListener(() => notified++);
            controller.refresh();
            // The library closes while the read worker still owes a reply.
            service.close();
            await Future<void>.delayed(const Duration(milliseconds: 200));
            controller.dispose();
            expect(notified, 0);
            expect(service.resumeQueries, resumes);
          }, (error, _) => errors.add(error));
          expect(errors, isEmpty);
        },
      );
    }

    for (final persisted in [false, true]) {
      test(
        'category previews repeat recent movies (${persisted ? "file" : "memory"})',
        () async {
          final directory = Directory.systemTemp.createTempSync(
            'opx-distinct-shelves-',
          );
          final service = persisted
              ? LibraryService(
                  sqlite3.open('${directory.path}/library.sqlite3'),
                  configuration: sqlite3.open(
                    '${directory.path}/configuration.sqlite3',
                  ),
                  ownWriter: true,
                  startSync: false,
                )
              : LibraryService(sqlite3.openInMemory(), startSync: false);
          service.transaction(() {
            for (var i = 0; i < 45; i++) {
              final id = 'film-$i';
              service.db.execute('INSERT INTO media VALUES (?,?)', [id, id]);
              service.db.execute('INSERT INTO memberships VALUES (?,?)', [
                id,
                i,
              ]);
              service.metadata.ensure(id);
              service.db.execute(
                'INSERT INTO metadata_projection VALUES (?,?,?)',
                [
                  id,
                  jsonEncode({'title': id, 'kind': 'movie'}),
                  '{}',
                ],
              );
            }
          });
          final controller = HomeController(service);
          addTearDown(() {
            controller.dispose();
            service.close();
            directory.deleteSync(recursive: true);
          });
          for (var i = 0; i < 200 && controller.shelves.movies.isEmpty; i++) {
            await Future<void>.delayed(const Duration(milliseconds: 10));
          }
          final recent = controller.shelves.recentlyAdded;
          final movies = controller.shelves.movies;
          expect(recent, hasLength(20));
          expect(movies, hasLength(20));
          expect(recent.first['id'], 'film-44');
          expect(movies.first['id'], 'film-44');
          expect(movies.first['total'], 45);
          expect(
            service.query(contentType: 'movie', limit: 100),
            hasLength(45),
          );
        },
      );
    }

    test(
      'file-backed shelves refresh progress and defer hidden listing changes',
      () async {
        final directory = Directory.systemTemp.createTempSync(
          'opx-home-worker-',
        );
        final persisted = LibraryService(
          sqlite3.open('${directory.path}/library.sqlite3'),
          configuration: sqlite3.open(
            '${directory.path}/configuration.sqlite3',
          ),
          ownWriter: true,
          startSync: false,
        );
        final id = persisted.register(
          const SourceEntry(
            ResourceRef('nas', '/one.mp4'),
            'First film',
            isFolder: false,
          ),
        );
        addToLibrary(persisted, id);
        final controller = HomeController(persisted);
        var notifications = 0;
        controller.addListener(() => notifications++);
        addTearDown(() {
          controller.dispose();
          persisted.close();
          directory.deleteSync(recursive: true);
        });
        Future<void> until(bool Function() ready) async {
          for (var i = 0; i < 200 && !ready(); i++) {
            await Future<void>.delayed(const Duration(milliseconds: 10));
          }
          expect(ready(), isTrue);
        }

        await until(() => controller.shelves.recentlyAdded.length == 1);
        expect(controller.scanStates, isNotEmpty);
        expect(controller.hasFileSources, isTrue);
        final resource = persisted.versionList(id).single.id;
        persisted.saveProgress(
          resource,
          persisted.beginSession(resource),
          const Duration(minutes: 2),
          const Duration(minutes: 30),
        );
        persisted.notifyChanged();
        await until(() => controller.shelves.continueWatching.isNotEmpty);
        expect(controller.shelves.recentlyAdded.single['id'], id);
        controller.setVisible(false);
        final second = persisted.register(
          const SourceEntry(
            ResourceRef('nas', '/two.mp4'),
            'Second film',
            isFolder: false,
          ),
        );
        addToLibrary(persisted, second);
        persisted.notifyChanged();
        await pumpEventQueue();
        expect(controller.shelves.recentlyAdded, hasLength(1));
        controller.setVisible(true);
        await until(() => controller.shelves.recentlyAdded.length == 2);
        final beforeReload = notifications;
        controller.reload();
        await until(() => notifications > beforeReload);
        expect(
          controller.shelves.recentlyAdded.map((m) => m['id']),
          containsAll([id, second]),
        );
      },
    );
    test('changes while hidden reload once the page is visible', () async {
      final controller = HomeController(library);
      addTearDown(controller.dispose);
      var notified = 0;
      controller.addListener(() => notified++);
      controller.setVisible(false);
      film();
      library.notifyChanged();
      await pumpEventQueue();
      expect(notified, 0);
      expect(controller.shelves.recentlyAdded, isEmpty);

      controller.setVisible(true);
      expect(notified, 1);
      expect(controller.shelves.recentlyAdded, hasLength(1));
      expect(controller.hasFileSources, isTrue);
    });
  });
}
