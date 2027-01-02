import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/models/text_model.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/assistant/plugins/library/media_tools.dart';
import 'package:openplayx/assistant/plugins/tools/tool_registry.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:sqlite3/sqlite3.dart';

import '../support/library_test_helpers.dart';

class SearchSources extends SourceManager {
  final enabled = <String>{'1', '2', '3', '4', '5'};
  int active = 0;
  int maxActive = 0;
  @override
  List<SourceConfig> get configs => [
    for (final id in enabled)
      SourceConfig(
        id: id,
        name: 'Provider $id',
        kind: SourceKind.jellyfin,
        address: 'https://private.test/?token=SECRET',
      ),
  ];
  @override
  Future<void> load() async {}
  @override
  Future<BrowseResult> search(
    String id,
    String query, {
    int offset = 0,
    int limit = 20,
  }) async {
    active++;
    if (active > maxActive) maxActive = active;
    try {
      await Future<void>.delayed(const Duration(milliseconds: 5));
      if (id == '2') throw StateError('SECRET');
      return BrowseResult([
        SourceEntry(
          ResourceRef(id, '/PRIVATE/film.mp4'),
          'Film',
          isFolder: false,
        ),
      ], nextOffset: 20);
    } finally {
      active--;
    }
  }
}

class NfoSources extends SourceManager {
  static const video = SourceEntry(
    ResourceRef('movies', '/private/Film.mp4'),
    'Film.mp4',
    isFolder: false,
  );
  static const sidecar = SourceEntry(
    ResourceRef('movies', '/private/Film.nfo'),
    'Film.nfo',
    isFolder: false,
  );
  static const generic = SourceEntry(
    ResourceRef('movies', '/private/movie.nfo'),
    'movie.nfo',
    isFolder: false,
  );
  bool enabled = true;
  final reads = <String>[];
  final entries = [video, generic, sidecar];

  @override
  List<SourceConfig> get configs => [
    SourceConfig(
      id: 'movies',
      kind: SourceKind.local,
      name: 'Movies',
      address: '/private',
      enabled: enabled,
    ),
  ];

  @override
  Future<void> load() async {}

  @override
  Future<ResourceRef?> parent(ResourceRef ref) async =>
      const ResourceRef('movies', '/private');

  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) async =>
      BrowseResult(
        request.offset == 0
            ? entries.take(2).toList()
            : entries.skip(2).toList(),
        nextOffset: request.offset == 0 ? 2 : null,
      );

  @override
  Future<List<int>> readAttachment(ResourceRef ref, {int maxBytes = 0}) async {
    expect(maxBytes, 1024 * 1024);
    reads.add(ref.id);
    return utf8.encode(
      ref.id == sidecar.ref.id
          ? '<movie><title>Film title</title><plot>Film summary</plot>'
                '<year>2025</year><thumb>poster.jpg</thumb></movie>'
          : '<movie><title>Fallback title</title></movie>',
    );
  }
}

void main() {
  test('nfo_read uses authorized refs and reads the matching sidecar without importing', () async {
    final library = LibraryService(sqlite3.openInMemory());
    addTearDown(library.close);
    final sources = NfoSources();
    final mediaId = library.register(NfoSources.video);
    final resourceId = library.resources(mediaId).single['id'];
    final tools = MediaTools(
      library: library,
      sources: sources,
      context: () => {},
    );
    final gateway = ToolGateway(tools.registry);
    Future<ToolResult> read(Object? ref) => gateway.invoke(
      turn: 'nfo',
      call: ModelToolCall(
        'call',
        'nfo_read',
        jsonEncode({'resource_ref': ref}),
      ),
      allowed: {'nfo_read'},
      active: () => true,
      confirm: (_, _) async => fail('Reading must not require confirmation'),
    );

    final result = await read(resourceId);
    expect(result.status, 'success', reason: result.error);
    expect(result.data, {
      'kind': 'movie',
      'title': 'Film title',
      'overview': 'Film summary',
      'year': 2025,
    });
    expect(sources.reads, [NfoSources.sidecar.ref.id]);
    expect(library.metadata.fields(mediaId)['overview'], isNull);
    expect((await read('/private/Film.nfo')).error, 'staleReference');
    expect(sources.reads, hasLength(1));

    final direct = tools.issueReference(NfoSources.sidecar)['ref'];
    expect((await read(direct)).data['title'], 'Film title');
    sources.entries.remove(NfoSources.sidecar);
    expect((await read(resourceId)).data['title'], 'Fallback title');
    sources.enabled = false;
    expect((await read(direct)).error, 'permissionDenied');
    expect(sources.reads, hasLength(3));
  });

  test('multi-provider search has bounded concurrency, per-source errors, opaque refs and live availability', () async {
    final library = LibraryService(sqlite3.openInMemory());
    addTearDown(library.close);
    final sources = SearchSources();
    final catalog = MediaTools(
      library: library,
      sources: sources,
      context: () => {},
    );
    final gateway = ToolGateway(catalog.registry);
    Future<ToolResult> call(String name, Map<String, dynamic> args) =>
        gateway.invoke(
          turn: 'turn',
          call: ModelToolCall('call', name, jsonEncode(args)),
          allowed: catalog.registry.available.map((t) => t.name).toSet(),
          active: () => true,
          confirm: (_, _) async => true,
        );
    final result = await call('search_media', {'query': 'Film'});
    final data = result.data['sources'] as List;
    expect(data.length, 5);
    expect(sources.maxActive, 3);
    expect(data.where((r) => r['error_code'] != null).length, 1);
    expect(jsonEncode(result.toJson()), isNot(contains('PRIVATE')));
    expect(jsonEncode(result.toJson()), isNot(contains('SECRET')));
    final ref = data.first['entries'][0]['ref'];
    sources.enabled.remove('1');
    final unavailable = await call('source_browse', {
      'source_id': '1',
      'folder_ref': ref,
    });
    expect(unavailable.error, 'unavailable');
    final unknown = await call('source_browse', {
      'source_id': '3',
      'folder_ref': '/etc/passwd',
    });
    expect(unknown.error, 'staleReference');
  });

  test('library query and media_get use real business state without exposing local locators', () async {
    final library = LibraryService(sqlite3.openInMemory());
    addTearDown(library.close);
    final id = library.register(
      const SourceEntry(
        ResourceRef('@local', '/private/film.mp4'),
        'Film',
        isFolder: false,
      ),
    );
    addToLibrary(library, id);
    final catalog = MediaTools(
      library: library,
      sources: SearchSources(),
      context: () => {},
    );
    final query = await catalog.registry['library_query']!.execute({
      'query': 'Film',
    });
    expect((query['media'] as List).single['media_id'], id);
    final detail = await catalog.registry['media_get']!.execute({
      'media_id': id,
    });
    expect((detail['resources'] as List).single['resource_id'], isNotEmpty);
    expect(detail, isNot(contains('original_title')));
    // Found by its original title, which tells the model it is that film
    // (OPENP-507).
    library.transaction(
      () => library.metadata.apply(
        id,
        const MetadataRecord(
          ref: MetadataRef('tmdb', MediaKind.movie, '1'),
          fields: {'title': '寻龙记', 'originalTitle': 'Sintel'},
        ),
        sourceKey: 'tmdb',
        authority: 100,
        expectedRevision: library.metadata.revision(id),
        operationId: 'identify',
        select: true,
      ),
    );
    final translated = await catalog.registry['library_query']!.execute({
      'query': 'Sintel',
    });
    expect((translated['media'] as List).single, {
      'media_id': id,
      'title': '寻龙记',
      'original_title': 'Sintel',
    });
    expect(jsonEncode(detail), isNot(contains('/private/')));
    expect(
      catalog.registry.available.any((t) => t.name == 'subtitle_generate'),
      false,
    );
    expect(
      catalog.registry.available.any((t) => t.name == 'playback_open'),
      false,
    );
  });
}
