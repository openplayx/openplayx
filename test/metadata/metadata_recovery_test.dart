import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:openplayx/features/library/view/metadata_page.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';

import '../app_test_host.dart';

import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/metadata/metadata_service.dart';
import 'package:sqlite3/sqlite3.dart';

import '../support/library_test_helpers.dart';
import 'metadata_test.dart' show FixtureSources;

class _Catalog implements Plugin, MetadataCapability {
  final requests = <MetadataRequest>[];
  String? failure;
  bool wrongIdentity = false;
  static const show = MetadataRef('tmdb', MediaKind.series, 'show');
  static const season = MetadataRef(
    'tmdb',
    MediaKind.season,
    'season',
    season: 1,
    seriesId: 'show',
  );
  static const episode = MetadataRef(
    'tmdb',
    MediaKind.episode,
    'episode',
    season: 1,
    episode: 2,
    seriesId: 'show',
  );
  MetadataRecord record(MetadataRef ref) => MetadataRecord(
    ref: ref,
    fields: {
      'title': ref.id,
      'overview': 'Updated plot',
      'kind': ref.kind.name,
    },
    artwork: const [ArtworkDescriptor(id: 'selected', type: 'poster')],
    children: ref.kind == MediaKind.series ? [record(season)] : [],
  );
  @override
  PluginManifest get manifest => PluginManifest(
    'tmdb',
    'Fixture catalog',
    browseExperience: 'library',
    capabilities: ['metadata.lookup'],
  );
  @override
  Set<MetadataAction> get actions => MetadataAction.values.toSet();
  @override
  Future<void> dispose() async {}
  @override
  Future<MetadataResult> lookup(
    MetadataRequest request,
    CallContext context,
  ) async {
    requests.add(request);
    if (failure != null) throw PluginException(failure!, 'Fixture failure');
    if (request.action == MetadataAction.alternativeTitles) {
      return MetadataResult([
        MetadataRecord(
          ref: request.ref!,
          fields: {
            'alternativeTitles': ['Alternate', 12],
          },
        ),
      ]);
    }
    if (request.action == MetadataAction.search) {
      return MetadataResult([
        record(
          request.kind == MediaKind.movie
              ? const MetadataRef('tmdb', MediaKind.movie, 'movie')
              : show,
        ),
      ]);
    }
    if (request.action == MetadataAction.children) {
      return MetadataResult([
        record(request.ref!.kind == MediaKind.series ? season : episode),
      ]);
    }
    return MetadataResult([record(wrongIdentity ? show : request.ref!)]);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory root;
  late LibraryService library;
  late MetadataService service;
  late _Catalog catalog;
  late String movie;
  String add(String path) {
    final file = File('${root.path}/$path')..createSync(recursive: true);
    final media = library.register(
      SourceEntry(
        ResourceRef('files', file.path),
        file.uri.pathSegments.last,
        isFolder: false,
      ),
    );
    addToLibrary(library, media);
    return media;
  }

  setUp(() {
    root = Directory.systemTemp.createTempSync('opx_metadata_recovery');
    library = LibraryService(sqlite3.openInMemory());
    service = MetadataService(library, FixtureSources(root));
    catalog = _Catalog();
    service.registry.register('tmdb', catalog);
    movie = add('Movie.2020.mkv');
  });
  tearDown(() async {
    await service.dispose();
    library.close();
    root.deleteSync(recursive: true);
  });
  testWidgets(
    'metadata page searches, previews, confirms, restores edits and reports provider errors',
    (tester) async {
      tester.view.physicalSize = const Size(1000, 2000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        TestApp(
          home: MetadataPage(
            library: library,
            sources: service.sources,
            media: movie,
            service: service,
          ),
        ),
      );
      await tester.pumpAndSettle();
      final l = AppLocalizations.of(tester.element(find.byType(MetadataPage)));
      Future<void> press(String label, {bool last = false}) async {
        final button = find.widgetWithText(ShadButton, label);
        await tester.ensureVisible(button.last);
        await tester.tap(button.last);
        await tester.pump(const Duration(milliseconds: 350));
        await tester.pumpAndSettle();
      }

      await press(l.metadataSearch);
      expect(find.text('tmdb · movie · movie'), findsOneWidget);
      await press(l.metadataConfirm);
      expect(find.textContaining('→ movie'), findsOneWidget);
      await press(l.cancel);
      expect(library.metadata.association(movie), isNull);
      await press(l.metadataConfirm);
      await press(l.metadataConfirm, last: true);
      expect(library.metadata.association(movie)!.id, 'movie');
      await press(l.metadataRefresh);
      expect(library.metadata.fields(movie)['overview'], 'Updated plot');
      // A failed search keeps the previous confirmed match.
      for (final code in [
        'networkUnavailable',
        'permissionDenied',
        'rateLimited',
        'conflict',
        'identityConflict',
        'invalidMetadata',
        'authRequired',
      ]) {
        catalog.failure = code;
        await press(l.metadataSearch);
        expect(library.metadata.association(movie)!.id, 'movie');
        expect(tester.takeException(), isNull);
      }
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
    },
  );

  test(
    'episode titles cache by language and recover from provider errors',
    () async {
      expect(await service.episodeTitles(_Catalog.season), {2: 'episode'});
      expect(await service.episodeTitles(_Catalog.season), {2: 'episode'});
      expect(catalog.requests, hasLength(1));
      await service.episodeTitles(_Catalog.season, language: 'fr-FR');
      expect(catalog.requests, hasLength(2));
      for (final code in ['notFound', 'unsupported', 'networkUnavailable']) {
        catalog.failure = code;
        if (code == 'networkUnavailable') {
          await expectLater(
            service.episodeTitles(_Catalog.season, language: code),
            throwsA(isA<PluginException>()),
          );
          await expectLater(
            service.alternativeTitles(_Catalog.show),
            throwsA(isA<PluginException>()),
          );
        } else {
          expect(
            await service.episodeTitles(_Catalog.season, language: code),
            isEmpty,
          );
          expect(await service.alternativeTitles(_Catalog.show), isEmpty);
        }
      }
      catalog.failure = null;
      expect(await service.alternativeTitles(_Catalog.show), ['Alternate']);
      for (var i = 0; i < 65; i++) {
        await service.episodeTitles(
          MetadataRef('tmdb', MediaKind.season, '$i'),
        );
      }
      final before = catalog.requests.length;
      await service.episodeTitles(_Catalog.season);
      expect(
        catalog.requests.length,
        before + 1,
        reason: 'Bounded cache evicts older seasons',
      );
    },
  );
  test('series drill down attaches episode ancestry and refresh preserves overrides', () async {
    final episode = add('Show.S01E02.mkv');
    final job = await service.search(
      episode,
      query: 'Show',
      kind: MediaKind.series,
      providerId: 'show',
    );
    await expectLater(
      service.confirm(job, _Catalog.show),
      throwsA(isA<PluginException>()),
    );
    await service.children(job, _Catalog.show);
    await service.children(job, _Catalog.season);
    await service.confirm(job, _Catalog.episode);
    expect(library.metadata.association(episode)!.key, _Catalog.episode.key);
    expect(library.db.select('SELECT * FROM metadata_relations'), hasLength(2));
    await service.overrideField(
      episode,
      'title',
      'My episode',
      expectedRevision: library.metadata.revision(episode),
    );
    await service.refresh(episode);
    expect(library.metadata.fields(episode)['title'], 'My episode');
    await service.restoreField(episode, 'title');
    expect(library.metadata.fields(episode)['title'], 'episode');
    const poster = ArtworkDescriptor(id: 'selected', type: 'poster');
    await service.selectArtwork(episode, poster);
    expect(library.metadata.artworkLocked(episode), isTrue);
    await service.unlockArtwork(episode);
    expect(library.metadata.artworkLocked(episode), isFalse);
    await expectLater(
      service.confirm(job, _Catalog.episode),
      throwsA(isA<PluginException>()),
    );
  });
  test(
    'invalid candidates and identity changes do not overwrite a match',
    () async {
      final job = await service.search(movie, query: 'Movie');
      await expectLater(
        service.chooseLocal(job, -1),
        throwsA(isA<PluginException>()),
      );
      await expectLater(
        service.chooseLocal(job, 0),
        throwsA(isA<PluginException>()),
      );
      await expectLater(
        service.children(job, _Catalog.show),
        throwsA(isA<PluginException>()),
      );
      await expectLater(
        service.confirm(job, _Catalog.show),
        throwsA(isA<PluginException>()),
      );
      catalog.wrongIdentity = true;
      await expectLater(
        service.confirm(
          job,
          const MetadataRef('tmdb', MediaKind.movie, 'movie'),
        ),
        throwsA(isA<PluginException>()),
      );
      expect(library.metadata.association(movie), isNull);
      catalog.wrongIdentity = false;
      final retry = await service.search(movie, query: 'Movie');
      await service.confirm(
        retry,
        const MetadataRef('tmdb', MediaKind.movie, 'movie'),
      );
      catalog.wrongIdentity = true;
      await expectLater(
        service.refresh(movie),
        throwsA(isA<PluginException>()),
      );
      expect(library.metadata.association(movie)!.id, 'movie');
      library.metadata.setSetting('tmdbRevision', 'changed');
      await expectLater(
        service.search(movie, query: 'Movie'),
        throwsA(isA<PluginException>()),
      );
    },
  );
  test(
    'bonus clips find one identified host and can attach to an online series',
    () async {
      final main = add('Show (2020)/Show.S01E01.mkv');
      final extra = add('Show (2020)/Extras/Making Of.mkv');
      expect(service.extraHostPending(extra), isTrue);
      final job = await service.search(
        main,
        query: 'Show',
        kind: MediaKind.series,
      );
      await service.attachExtraToSeries(job, _Catalog.show);
      final host =
          library.db.select(
                'SELECT parent_id FROM metadata_relations WHERE child_id=?',
                [main],
              ).single['parent_id']
              as String;
      expect(service.extraHost(extra), host);
      await service.attachExtra(extra, host);
      expect(
        library.db.select(
          'SELECT parent_id FROM metadata_relations WHERE child_id=?',
          [extra],
        ).single['parent_id'],
        host,
      );
      expect(service.extraHost('absent'), isNull);
      expect(service.extraHostPending('absent'), isFalse);
    },
  );
  test(
    'batch import reports counts and can stop from progress callback',
    () async {
      add('Second.mkv');
      final updates = <int>[];
      final result = await service.importLibrary(
        onProgress: (done, total) {
          updates.add(done);
          service.cancelActive();
        },
      );
      expect(updates, [1]);
      expect(result.values.reduce((a, b) => a + b), 1);
      final all = await service.importLibrary();
      expect(all.values.reduce((a, b) => a + b), 2);
      expect(library.resources(movie), hasLength(1));
    },
  );
}
