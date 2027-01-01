import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/metadata/metadata_queue_runner.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:sqlite3/sqlite3.dart';

import '../support/library_test_helpers.dart';
import 'metadata_background_test.dart' show TestArtwork;
import 'metadata_page_test.dart' show OfflineSources;

typedef _Film = ({String id, String title, int year, String? imdb});

/// Answers every search with [films], whatever was asked for.
class _Catalog implements Plugin, MetadataCapability {
  _Catalog(this.films, this.aliases);
  final List<_Film> films;
  final Map<String, List<String>> aliases;
  int searches = 0;
  @override
  PluginManifest get manifest =>
      const PluginManifest('metadata.test', 'Test', browseExperience: 'none');
  @override
  Set<MetadataAction> get actions => MetadataAction.values.toSet();
  MetadataRecord _record(_Film film, {bool details = false}) => MetadataRecord(
    ref: MetadataRef('tmdb', MediaKind.movie, film.id),
    fields: {
      'title': film.title,
      'originalTitle': film.title,
      'year': film.year,
      if (details) 'overview': 'Plot ${film.id}',
    },
    externalIds: [
      if (details && film.imdb != null)
        MetadataRef('imdb', MediaKind.movie, film.imdb!),
    ],
  );
  @override
  Future<MetadataResult> lookup(
    MetadataRequest request,
    CallContext context,
  ) async {
    if (request.action == MetadataAction.search) {
      searches++;
      return MetadataResult([for (final film in films) _record(film)]);
    }
    final id = request.ref!.id;
    if (request.action == MetadataAction.alternativeTitles) {
      return MetadataResult([
        MetadataRecord(
          ref: request.ref!,
          fields: {'alternativeTitles': aliases[id] ?? const <String>[]},
        ),
      ]);
    }
    return MetadataResult([
      _record(films.firstWhere((f) => f.id == id), details: true),
    ]);
  }

  @override
  Future<void> dispose() async {}
}

class _Server extends OfflineSources {
  _Server(this.kind, this.film);
  final SourceKind kind;
  final SourceMediaInfo film;
  @override
  Future<MetadataResult> lookupMetadata(
    String id,
    MetadataRequest request,
  ) async => MetadataResult([metadataFromSource(film, id)]);
  @override
  List<SourceConfig> get configs => [
    SourceConfig(
      id: 'server',
      kind: kind,
      name: kind.label,
      address: 'https://server.example.test',
    ),
  ];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const other = (id: '1', title: 'Other Film', year: 2024, imdb: 'tt1');
  const another = (id: '2', title: 'Another Film', year: 2024, imdb: 'tt2');
  const film = (id: '3', title: 'Quiet Harbour', year: 2024, imdb: 'tt3');
  const translated = (id: '3', title: 'Port calme', year: 2024, imdb: 'tt3');

  /// The plot and title that "Quiet Harbour", of which the server knows the
  /// year and [ids] only, has after looking among [films].
  Future<({String title, String? plot, int searches})> enrich(
    SourceKind kind,
    List<_Film> films, {
    Map<String, String> ids = const {},
    Map<String, List<String>> aliases = const {},
  }) async {
    final library = LibraryService(
      sqlite3.openInMemory(),
      watchExternalChanges: false,
    );
    final info = SourceMediaInfo(
      id: 'film',
      title: 'Quiet Harbour',
      kind: 'movie',
      year: 2024,
      externalIds: ids,
      metadata: const {'airDate': '2024-03-02'},
    );
    final sources = _Server(kind, info);
    final catalog = _Catalog(films, aliases);
    final media = library.register(
      SourceEntry(
        const ResourceRef('server', 'film'),
        'Quiet Harbour (2024).mkv',
        isFolder: false,
        media: info,
      ),
    );
    addToLibrary(library, media);
    final worker = MetadataQueueRunner(
      library,
      sources,
      registry: MetadataRegistry()..register('tmdb', catalog),
      artwork: TestArtwork(sources),
    );
    try {
      await worker.reconcile();
      await worker.runBatch();
      expect(worker.queue.item(media)!['state'], 'completed');
      // The film stays that of the server, which keeps its playback state.
      expect(library.metadata.association(media)!.provider, 'server:server');
      final fields = library.metadata.fields(media);
      return (
        title: fields['title'] as String,
        plot: fields['overview'] as String?,
        searches: catalog.searches,
      );
    } finally {
      await worker.dispose();
      library.close();
    }
  }

  for (final kind in [SourceKind.jellyfin, SourceKind.emby, SourceKind.plex]) {
    group('a film that ${kind.name} knows little about', () {
      test('does not take a film with another title', () async {
        for (final films in [
          [other, another],
          [other],
        ]) {
          final result = await enrich(kind, films);
          expect(result.title, 'Quiet Harbour');
          expect(result.plot, isNull);
        }
      });

      test('takes the one with its title', () async {
        final result = await enrich(kind, [other, film]);
        expect(result.plot, 'Plot 3');
      });

      test('takes the one with its IMDb ID under any title', () async {
        final result = await enrich(
          kind,
          [other, another, translated],
          ids: {'imdb': 'tt3'},
        );
        expect(result.plot, 'Plot 3');
      });

      test('does not take one with another IMDb ID', () async {
        final result = await enrich(kind, [film], ids: {'imdb': 'tt4'});
        expect(result.title, 'Quiet Harbour');
        expect(result.plot, isNull);
      });

      test('takes a translated title of its year', () async {
        final result = await enrich(
          kind,
          [other, translated],
          aliases: {
            '3': ['Quiet Harbour'],
          },
        );
        expect(result.plot, 'Plot 3');
      });

      test('needs no search with a TMDB ID', () async {
        final result = await enrich(
          kind,
          [other, translated],
          ids: {'tmdb': '3'},
        );
        expect(result.plot, 'Plot 3');
        expect(result.searches, 0);
      });
    });
  }
}
