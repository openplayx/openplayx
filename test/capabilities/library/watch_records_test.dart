import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/configuration/watch_record_store.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../support/library_test_helpers.dart';
import '../../support/series_library.dart';

const _length = Duration(minutes: 40);

void _watch(LibraryService library, String media, {bool finished = false}) {
  for (final resource in library.playableResources(media)) {
    library.saveProgress(
      resource,
      library.beginSession(resource),
      finished ? _length : const Duration(minutes: 10),
      _length,
      completed: finished,
    );
  }
}

Set<Object?> _continuing(LibraryService library) => {
  for (final row in library.continueWatching()) row['id'],
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = null;
  late SeriesLibrary series;
  late LibraryService library;
  late List<String> episodes;
  setUp(() {
    series = SeriesLibrary();
    library = series.service;
    addTearDown(library.close);
    episodes = [for (var i = 1; i <= 3; i++) series.add(i, title: 'Part $i')];
  });

  test('a deleted record can be brought back until its time is up', () async {
    _watch(library, episodes[0]);
    _watch(library, episodes[1]);
    final resource = library.playableResources(episodes[0]).single;
    final before = Map.of(library.checkpoint(resource)!);

    final deletion = await library.records.delete(episodes[0], undoable: true);
    expect(_continuing(library), {episodes[1]});
    expect(library.records.has(episodes[0]), isFalse);
    expect(library.progressOf(resource)!.position, Duration.zero);

    expect(await library.records.undo(deletion!), isTrue);
    expect(library.checkpoint(resource), before);
    expect(_continuing(library), {episodes[0], episodes[1]});

    final again = await library.records.delete(episodes[0], undoable: true);
    library.records.settle(all: true);
    expect(await library.records.undo(again!), isFalse);
    expect(_continuing(library), {episodes[1]});
    expect(WatchRecordStore(library.configuration).allHeld(), isEmpty);
    expect(await library.records.delete(episodes[0]), isNull);
  });

  test('playing again ends the time to undo', () async {
    _watch(library, episodes[0]);
    final resource = library.playableResources(episodes[0]).single;
    final deletion = await library.records.delete(episodes[0], undoable: true);
    final session = await library.beginSessionAsync(resource);
    await library.saveProgressAsync(
      resource,
      session,
      const Duration(minutes: 2),
      _length,
    );
    expect(await library.records.undo(deletion!), isFalse);
    expect(library.progressOf(resource)!.position, const Duration(minutes: 2));

    // Another window writes its progress without settling the deletion.
    final again = await library.records.delete(episodes[0], undoable: true);
    _watch(library, episodes[0]);
    expect(await library.records.undo(again!), isFalse);
    expect(library.progressOf(resource)!.position, const Duration(minutes: 10));
  });

  test(
    'a series goes with every season, and clearing takes the rest',
    () async {
      _watch(library, episodes[0], finished: true);
      _watch(library, episodes[1]);
      final film = library.register(
        const SourceEntry(
          ResourceRef('test', '/f.mkv'),
          'f.mkv',
          isFolder: false,
        ),
      );
      addToLibrary(library, film);
      _watch(library, film, finished: true);
      expect(library.records.counts(), (started: 1, finished: 1));

      await library.records.delete('show');
      expect(library.isWatched(episodes[0]), isFalse);
      expect(_continuing(library), isEmpty);
      expect(library.records.counts(), (started: 0, finished: 1));

      await library.records.clear();
      expect(library.isWatched(film), isFalse);
      expect(library.records.counts(), (started: 0, finished: 0));
    },
  );

  test('what a server still knows does not bring a record back', () async {
    _watch(library, episodes[0]);
    final resource = library.playableResources(episodes[0]).single;
    final old = SourceWatchState(
      position: const Duration(minutes: 10),
      duration: _length,
      at: DateTime.now(),
    );
    await library.records.clear();
    expect(library.adoptWatchState(resource, old), isFalse);
    expect(_continuing(library), isEmpty);
  });

  group('media servers', () {
    late HttpServer http;
    late SourceManager sources;
    late String media;
    final calls = <String>[];
    var status = 200;

    setUp(() async {
      calls.clear();
      status = 200;
      http = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      http.listen((request) async {
        if (request.uri.path.contains('PlayedItems')) {
          calls.add('${request.method} ${request.uri.pathSegments.last}');
          request.response.statusCode = status;
        }
        request.response.headers.contentType = ContentType.json;
        request.response.write(jsonEncode(const {}));
        await request.response.close();
      });
      final configuration = SourceConfigurationService(sqlite3.openInMemory());
      sources = SourceManager(configuration: configuration);
      addTearDown(() async {
        library.close();
        await sources.dispose();
        configuration.close();
        await http.close(force: true);
      });
      await sources.save(
        SourceConfig(
          id: 'server',
          kind: SourceKind.jellyfin,
          name: 'Home',
          address: 'http://127.0.0.1:${http.port}',
          userId: 'user',
        ),
        'secret',
      );
      media = library.register(
        const SourceEntry(ResourceRef('server', 'm'), 'M', isFolder: false),
      );
      addToLibrary(library, media);
      library.followSources(sources);
      _watch(library, media);
    });

    List<PendingMark> waiting() =>
        WatchRecordStore(library.configuration).marks();
    Future<void> until(bool Function() done) async {
      for (var i = 0; i < 200 && !done(); i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      expect(done(), isTrue);
    }

    test('hear of a deletion only when it is final', () async {
      expect(library.records.reach(media).servers, ['Jellyfin']);
      final deletion = await library.records.delete(media, undoable: true);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      await library.records.deliver();
      expect(calls, isEmpty);
      await library.records.undo(deletion!);
      library.records.settle(all: true);
      await library.records.deliver();
      expect(calls, isEmpty);

      await library.records.delete(media);
      await until(() => waiting().isEmpty);
      expect(calls, ['DELETE m']);
    });

    test('hear of it after a restart in the time to undo', () async {
      await library.records.delete(media, undoable: true);
      expect(calls, isEmpty);
      // The App is gone before the time is up; the next start settles it.
      final restarted = LibraryService(
        library.db,
        configuration: library.configuration,
        startSync: false,
      );
      library.configuration.execute(
        "UPDATE settings SET value_json=json_set(value_json,'\$.due',1) "
        "WHERE namespace='watch_record_deletions'",
      );
      restarted.followSources(sources);
      await until(() => calls.isNotEmpty);
      expect(calls, ['DELETE m']);
      expect(WatchRecordStore(library.configuration).allHeld(), isEmpty);
      restarted.records.settle(all: true);
    });

    test('that do not answer are told later', () async {
      status = 503;
      await library.records.delete(media);
      await until(() => calls.isNotEmpty);
      await library.records.deliver();
      expect(library.records.waitingServers, ['Jellyfin']);
      calls.clear();
      status = 200;
      await until(
        () => library.records.waitingServers.isEmpty || calls.isEmpty,
      );
      await library.records.deliver();
      await until(() => waiting().isEmpty);
      expect(calls, contains('DELETE m'));
    });

    test('are not told once it was played again', () async {
      status = 503;
      await library.records.delete(media);
      await until(() => calls.isNotEmpty);
      await library.records.deliver();
      status = 200;
      calls.clear();
      await Future<void>.delayed(const Duration(milliseconds: 5));
      _watch(library, media);
      await library.records.deliver();
      await until(() => waiting().isEmpty);
      expect(calls, isEmpty);
    });

    test('without the item any more are not asked again', () async {
      status = 404;
      await library.records.delete(media);
      await until(() => calls.isNotEmpty && waiting().isEmpty);
    });
  });
}
