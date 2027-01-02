import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/analytics/analytics_service.dart';
import 'package:openplayx/data/analytics/background_reports.dart';
import 'package:openplayx/data/metadata/metadata_queue.dart';
import 'package:openplayx/data/metadata/metadata_retry_policy.dart';
import 'package:openplayx/data/metadata/metadata_repository.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/metadata/media_name_parser.dart';
import 'package:openplayx/capabilities/metadata/metadata_background.dart';
import 'package:openplayx/capabilities/metadata/metadata_queue_runner.dart';
import 'package:openplayx/capabilities/metadata/metadata_runtime.dart';
import 'package:openplayx/capabilities/metadata/metadata_service.dart';

import 'metadata_page_test.dart' show OfflineSources;
import 'metadata_test.dart' show FixtureSources;
import '../support/library_test_helpers.dart';
import '../support/analytics_recorder.dart';

class TestMetadataProvider implements Plugin, MetadataCapability {
  int calls = 0;
  bool remake = false;
  String searchTitle = 'Film';
  String detailTitle = '已识别影片';
  Map<String, List<String>> aliases = {};
  final aliasLookups = <String>[];
  final languages = <String>[];
  PluginException? failure;
  Completer<MetadataResult>? pending;
  @override
  PluginManifest get manifest =>
      const PluginManifest('metadata.test', 'Test', browseExperience: 'none');
  @override
  Set<MetadataAction> get actions => MetadataAction.values.toSet();
  MetadataRecord movie(String id, {bool details = false}) => MetadataRecord(
    ref: MetadataRef('tmdb', MediaKind.movie, id),
    fields: {
      'title': details ? detailTitle : searchTitle,
      'originalTitle': searchTitle,
      'year': 2014,
      if (details) 'overview': 'Provider synopsis',
    },
    artwork: details
        ? const [ArtworkDescriptor(id: 'poster', type: 'poster', remote: null)]
        : [],
  );
  @override
  Future<MetadataResult> lookup(
    MetadataRequest request,
    CallContext context,
  ) async {
    calls++;
    languages.add(request.language);
    if (failure != null) throw failure!;
    if (request.action == MetadataAction.search) {
      if (pending != null) return pending!.future;
      return MetadataResult([movie('1'), if (remake) movie('2')]);
    }
    if (request.action == MetadataAction.alternativeTitles) {
      aliasLookups.add(request.ref!.id);
      return MetadataResult([
        MetadataRecord(
          ref: request.ref!,
          fields: {'alternativeTitles': aliases[request.ref!.id] ?? []},
        ),
      ]);
    }
    return MetadataResult([movie(request.ref!.id, details: true)]);
  }

  @override
  Future<void> dispose() async {}
}

class TestArtwork extends ArtworkService {
  @override
  ArtworkLoad acquire(ArtworkDescriptor artwork) =>
      ArtworkLoad.unmanaged(load(artwork));
  TestArtwork(super.sources);
  final fetched = <String>[];
  @override
  Future<File> load(ArtworkDescriptor artwork) async {
    fetched.add(artwork.id);
    return File('/test-artwork');
  }
}

class TestScheduler implements MetadataScheduler {
  TestScheduler(this.native);
  @override
  final bool native;
  int starts = 0, schedules = 0;
  @override
  Future<void> initialize() async {
    starts++;
  }

  @override
  Future<void> schedule({bool collect = true, bool online = true}) async {
    schedules++;
  }
}

class RemoteSources extends OfflineSources {
  int reads = 0;
  @override
  List<SourceConfig> get configs => const [
    SourceConfig(
      id: 'nas',
      kind: SourceKind.smb,
      name: 'NAS',
      address: 'smb://host/share',
    ),
  ];
  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) async {
    reads++;
    return const BrowseResult([]);
  }
}

class WebDavSources extends RemoteSources {
  @override
  List<SourceConfig> get configs => const [
    SourceConfig(
      id: 'nas',
      kind: SourceKind.webdav,
      name: 'NAS',
      address: 'https://host/share',
    ),
  ];
}

class CountingMetadataRunner extends MetadataQueueRunner {
  CountingMetadataRunner(
    super.library,
    super.sources, {
    super.registry,
    super.artwork,
    super.retryPolicy,
    super.clock,
  });
  int batches = 0;
  @override
  Future<void> runBatch({
    bool allowOnline = true,
    int maxItems = 12,
    Duration budget = const Duration(minutes: 3),
  }) {
    batches++;
    return super.runBatch(
      allowOnline: allowOnline,
      maxItems: maxItems,
      budget: budget,
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late LibraryService library;
  late OfflineSources sources;
  late String media;
  late TestMetadataProvider provider;
  late TestArtwork artwork;
  MetadataQueueRunner runner() => MetadataQueueRunner(
    library,
    sources,
    registry: MetadataRegistry()..register('tmdb', provider),
    artwork: artwork,
  );
  setUp(() {
    library = LibraryService(
      sqlite3.openInMemory(),
      watchExternalChanges: false,
    );
    sources = OfflineSources();
    provider = TestMetadataProvider();
    artwork = TestArtwork(sources);
    media = library.register(
      const SourceEntry(
        ResourceRef('@local', '/Film.2014.mkv'),
        'Film.2014.mkv',
        isFolder: false,
      ),
    );
  });
  tearDown(() => library.close());
  test(
    'SMB sidecars wait for a network worker and are still inspected there',
    () async {
      final remote = RemoteSources();
      final item = library.register(
        const SourceEntry(
          ResourceRef('nas', '/share/Film.2014.mkv'),
          'Film.2014.mkv',
          isFolder: false,
        ),
      );
      addToLibrary(library, item);
      final worker = MetadataQueueRunner(
        library,
        remote,
        registry: MetadataRegistry()..register('tmdb', provider),
        artwork: artwork,
      );
      try {
        await worker.reconcile();
        await worker.runBatch(allowOnline: false);
        expect(remote.reads, 0);
        expect(worker.queue.item(item)!['phase'], 2);
        await worker.runBatch();
        expect(remote.reads, 1);
        expect(worker.queue.item(item)!['state'], 'completed');
        expect(library.metadata.fields(item)['title'], '已识别影片');
      } finally {
        await worker.dispose();
      }
    },
  );

  test('WebDAV sidecars wait for a network worker as well', () async {
    final remote = WebDavSources();
    final item = library.register(
      const SourceEntry(
        ResourceRef('nas', '/share/Film.2014.mkv'),
        'Film.2014.mkv',
        isFolder: false,
      ),
    );
    addToLibrary(library, item);
    final worker = MetadataQueueRunner(
      library,
      remote,
      registry: MetadataRegistry()..register('tmdb', provider),
      artwork: artwork,
    );
    try {
      await worker.reconcile();
      await worker.runBatch(allowOnline: false);
      expect(remote.reads, 0);
      expect(worker.queue.item(item)!['phase'], 2);
    } finally {
      await worker.dispose();
    }
  });

  test('direct open never enqueues; every library membership persists pending work', () {
    final queue = MetadataQueue(library.db);
    expect(queue.item(media), isNull);
    addToLibrary(library, media);
    expect(queue.item(media)!['state'], 'queued');
    addToLibrary(library, media);
    expect(library.db.select('SELECT * FROM metadata_queue'), hasLength(1));
  });
  test('unique exact match automatically updates title, association and image cache', () async {
    final events = recordAnalytics();
    addToLibrary(library, media);
    final worker = runner();
    try {
      await worker.reconcile();
      await worker.runBatch();
      expect(worker.queue.item(media)!['state'], 'completed');
      expect(library.query().single['title'], '已识别影片');
      expect(library.metadata.association(media)!.id, '1');
      expect(library.metadata.confirmed(media), isFalse);
      expect(library.metadata.selectedArtwork(media)!.id, 'poster');
      expect(artwork.fetched, ['poster']);
      final before = provider.calls;
      await worker.reconcile();
      await worker.runBatch();
      expect(provider.calls, before);
      // One report per batch that did something.
      final batch = events.of('metadata_batch_completed').single;
      expect(batch['status'], 'success');
      expect(batch['item_count'], 1);
      expect(batch['matched_count'], 1);
      expect(batch['failed_count'], 0);
    } finally {
      await worker.dispose();
    }
  });
  test('TMDB language follows the UI locale', () {
    String lang(Locale l) => MetadataRepository.tmdbLanguageFor(l);
    expect(lang(const Locale('en')), 'en-US');
    expect(lang(const Locale('es')), 'es-ES');
    expect(lang(const Locale('fr', 'FR')), 'fr-FR');
    expect(lang(const Locale('de')), 'de-DE');
    expect(lang(const Locale('ja')), 'ja-JP');
    expect(lang(const Locale('pt', 'BR')), 'pt-BR');
    expect(lang(const Locale('hi')), 'hi-IN');
    expect(lang(const Locale('ar')), 'ar-SA');
    expect(lang(const Locale('nl')), 'en-US');
    expect(
      lang(const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans')),
      'zh-CN',
    );
    expect(
      lang(const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')),
      'zh-TW',
    );
    expect(lang(const Locale('zh', 'HK')), 'zh-TW');
    library.metadata.followUiLanguage(const Locale('en'));
    expect(library.metadata.language, 'en-US');
  });
  test('Portuguese applies to new scrapes and explicit refreshes', () async {
    library.metadata.followUiLanguage(
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    );
    addToLibrary(library, media);
    final worker = runner();
    final manual = MetadataService(
      library,
      sources,
      registry: MetadataRegistry()..register('tmdb', provider),
    );
    try {
      await worker.reconcile();
      await worker.runBatch();
      expect(worker.queue.item(media)!['state'], 'completed');
      expect(provider.languages.toSet(), {'zh-CN'});
      final calls = provider.calls;
      library.metadata.followUiLanguage(const Locale('pt', 'BR'));
      await worker.reconcile();
      await worker.runBatch();
      // Nothing is scraped again and the existing title stays.
      expect(provider.calls, calls);
      expect(worker.queue.item(media)!['state'], 'completed');
      expect(library.metadata.fields(media)['title'], '已识别影片');
      // A newly added item is fetched in the new language.
      final added = library.register(
        const SourceEntry(
          ResourceRef('@local', '/Other.2014.mkv'),
          'Other.2014.mkv',
          isFolder: false,
        ),
      );
      addToLibrary(library, added);
      provider.searchTitle = 'Other';
      await worker.reconcile();
      await worker.runBatch();
      expect(provider.calls, greaterThan(calls));
      expect(
        provider.languages.skip(provider.languages.length - 1).single,
        'pt-BR',
      );

      // Refreshing just this item replaces the cached provider title.
      provider.detailTitle = 'O Fiorde';
      await manual.refresh(media);
      expect(provider.languages.last, 'pt-BR');
      expect(library.metadata.fields(media)['title'], 'O Fiorde');
    } finally {
      await manual.dispose();
      await worker.dispose();
    }
  });
  test('multiple exact candidates await selection instead of adopting the first result', () async {
    provider.remake = true;
    addToLibrary(library, media);
    final worker = runner();
    try {
      await worker.reconcile();
      await worker.runBatch();
      expect(worker.queue.item(media)!['state'], 'awaitingSelection');
      expect(library.metadata.association(media), isNull);
      expect(library.metadata.latestJob(media)!['stage'], 'awaitingSelection');
      expect(artwork.fetched, [startsWith(ArtworkService.videoCoverPrefix)]);
      expect(library.metadata.selectedArtwork(media), isNotNull);
    } finally {
      await worker.dispose();
    }
  });
  test('manual confirmation clears a waiting badge and completes the selected artwork', () async {
    provider.remake = true;
    addToLibrary(library, media);
    final worker = runner();
    final manual = MetadataService(
      library,
      sources,
      registry: MetadataRegistry()..register('tmdb', provider),
    );
    try {
      await worker.reconcile();
      await worker.runBatch();
      expect(worker.queue.item(media)!['state'], 'awaitingSelection');
      final job = worker.queue.item(media)!['job_id'] as String;
      await manual.confirm(job, provider.movie('2').ref);
      await worker.reconcile();
      await worker.runBatch();
      expect(worker.queue.item(media)!['state'], 'completed');
      expect(library.metadata.association(media)!.id, '2');
      expect(library.metadata.confirmed(media), isTrue);
      expect(artwork.fetched, [
        startsWith(ArtworkService.videoCoverPrefix),
        'poster',
      ]);
    } finally {
      await manual.dispose();
      await worker.dispose();
    }
  });
  test(
    'system stop releases work and prevents a late response from applying',
    () async {
      provider.pending = Completer<MetadataResult>();
      addToLibrary(library, media);
      final worker = runner();
      try {
        await worker.reconcile();
        final task = worker.runBatch();
        await Future<void>.delayed(Duration.zero);
        worker.stop();
        provider.pending!.complete(MetadataResult([provider.movie('1')]));
        await task;
        expect(library.metadata.association(media), isNull);
        expect(worker.queue.item(media)!['state'], 'queued');
        expect(worker.queue.item(media)!['lease_owner'], isNull);
      } finally {
        await worker.dispose();
      }
    },
  );
  test('match policy requires exact title, consistent year and a complete result page', () {
    final evidence = const MediaNameParser().parse('Film.2014.mkv');
    expect(
      MetadataQueueRunner.uniqueMatch(evidence, [provider.movie('1')])!.ref.id,
      '1',
    );
    expect(
      MetadataQueueRunner.uniqueMatch(evidence, [
        provider.movie('1'),
      ], completePage: false),
      isNull,
    );
    expect(
      MetadataQueueRunner.uniqueMatch(evidence, [
        const MetadataRecord(
          ref: MetadataRef('tmdb', MediaKind.movie, '2'),
          fields: {'title': 'Film', 'year': 1984},
        ),
      ]),
      isNull,
    );
    expect(
      MetadataQueueRunner.uniqueMatch(evidence, [
        const MetadataRecord(
          ref: MetadataRef('tmdb', MediaKind.movie, '3'),
          fields: {'title': 'Film sequel', 'year': 2014},
        ),
      ]),
      isNull,
    );
    final f1 = const MetadataRecord(
      ref: MetadataRef('tmdb', MediaKind.movie, '911430'),
      fields: {'title': 'F1：狂飙飞车', 'originalTitle': 'F1', 'year': 2025},
    );
    expect(
      MetadataQueueRunner.uniqueMatch(
        const MediaNameParser().parse(
          'F1 The Movie 2025 1080p WEB-DL HEVC x265 5.1 BONE.mkv',
        ),
        [f1],
      )?.ref.id,
      '911430',
    );
    expect(
      MetadataQueueRunner.uniqueMatch(
        const MediaNameParser().parse('F1 Sequel 2025.mkv'),
        [f1],
      ),
      isNull,
    );
  });
  test(
    'original titles disambiguate translated names in either UI language',
    () {
      final evidence = const MediaNameParser().parse(
        'Modern Family S01E01 Pilot.mkv',
      );
      MetadataRecord show(String id, String title, String original, int year) =>
          MetadataRecord(
            ref: MetadataRef('tmdb', MediaKind.series, id),
            fields: {'title': title, 'originalTitle': original, 'year': year},
          );
      for (final title in ['Modern Family', '摩登家庭']) {
        final us = show('1421', title, 'Modern Family', 2009);
        final greek = show(
          '102126',
          'Modern Family',
          'Μοντέρνα Οικογένεια',
          2014,
        );
        final korean = show('134175', 'Modern Family', '모던 패밀리', 2019);
        expect(
          MetadataQueueRunner.uniqueMatch(evidence, [
            greek,
            korean,
            us,
          ])?.ref.id,
          '1421',
        );
        expect(
          MetadataQueueRunner.uniqueMatch(evidence, [
            us,
            greek,
          ], completePage: false),
          isNull,
        );
        expect(
          MetadataQueueRunner.uniqueMatch(
            const MediaNameParser().parse('Modern Family 2014 S01E01.mkv'),
            [us, greek],
          )?.ref.id,
          '102126',
        );
        // An actual original-title collision must still ask the user.
        expect(
          MetadataQueueRunner.uniqueMatch(evidence, [
            us,
            show('other', title, 'Modern Family', 2020),
          ]),
          isNull,
        );
      }
      // Localized-title matching still works when there is no original match.
      expect(
        MetadataQueueRunner.uniqueMatch(
          const MediaNameParser().parse('摩登家庭 S01E01.mkv'),
          [show('1421', '摩登家庭', 'Modern Family', 2009)],
        )?.ref.id,
        '1421',
      );
    },
  );
  test(
    'new match rule retries old misses and leaves confirmed matches alone',
    () async {
      addToLibrary(library, media);
      final worker = runner();
      try {
        await worker.reconcile();
        library.db.execute(
          "UPDATE metadata_queue SET state='awaitingSelection',error_code='ambiguousMatch' WHERE media_id=?",
          [media],
        );
        library.metadata.setSetting(
          'nameRule',
          '3/title-alias-year-v3/cover-one-fifth-v2',
        );
        await worker.reconcile();
        expect(worker.queue.item(media)!['state'], 'queued');
        await worker.runBatch();
        expect(worker.queue.item(media)!['state'], 'completed');
        library.db.execute(
          'UPDATE metadata_state SET confirmed=1 WHERE media_id=?',
          [media],
        );
        library.metadata.setSetting(
          'nameRule',
          '3/title-alias-year-v3/cover-one-fifth-v2',
        );
        final calls = provider.calls;
        await worker.reconcile();
        await worker.runBatch();
        expect(provider.calls, calls);
        expect(library.metadata.confirmed(media), isTrue);
      } finally {
        await worker.dispose();
      }
    },
  );
  test(
    'TMDB ancestors keep their canonical identity instead of an external ID',
    () {
      addToLibrary(library, media);
      library.metadata.attachHierarchy(media, [
        (
          scope: 'tmdb:test:1421',
          record: const MetadataRecord(
            ref: MetadataRef('tmdb', MediaKind.series, '1421'),
            fields: {'kind': 'series', 'title': 'Modern Family'},
            externalIds: [MetadataRef('imdb', MediaKind.series, 'tt1442437')],
          ),
        ),
      ], operationId: 'ancestor-identity');
      final id =
          library.db.select(
                'SELECT parent_id FROM metadata_relations WHERE child_id=?',
                [media],
              ).single['parent_id']
              as String;
      expect(library.metadata.association(id)?.provider, 'tmdb');
      expect(library.metadata.association(id)?.id, '1421');
    },
  );
  test('alias fallback needs one same-year candidate whose alternative title is the file title', () async {
    final evidence = const MediaNameParser().parse('Le Film 2014.mkv');
    MetadataRecord rec(String id, int year) => MetadataRecord(
      ref: MetadataRef('tmdb', MediaKind.movie, id),
      fields: {'title': 'Film', 'year': year},
    );
    final aliases = {
      '1': ['Le Film', 'Das Film'],
      '2': ['Other'],
      '3': ['Le-Film'],
    };
    final fetched = <String>[];
    Future<List<String>> titles(MetadataRef ref) async {
      fetched.add(ref.id);
      return aliases[ref.id] ?? [];
    }

    expect(
      (await MetadataQueueRunner.aliasMatch(evidence, [
        rec('1', 2014),
        rec('2', 2014),
        rec('9', 1990),
      ], titles))?.ref.id,
      '1',
    );
    // Only same-year candidates are looked up.
    expect(fetched, ['1', '2']);
    // Two candidates share the alias: ambiguous.
    expect(
      await MetadataQueueRunner.aliasMatch(evidence, [
        rec('1', 2014),
        rec('3', 2014),
      ], titles),
      isNull,
    );
    fetched.clear();
    // Too many same-year candidates, no year in the name, or a page cut
    // short: uniqueness cannot be shown, so nothing is fetched.
    expect(
      await MetadataQueueRunner.aliasMatch(evidence, [
        for (var i = 0; i < 4; i++) rec('$i', 2014),
      ], titles),
      isNull,
    );
    expect(
      await MetadataQueueRunner.aliasMatch(
        const MediaNameParser().parse('Le Film.mkv'),
        [rec('1', 2014)],
        titles,
      ),
      isNull,
    );
    expect(
      await MetadataQueueRunner.aliasMatch(
        evidence,
        [rec('1', 2014)],
        titles,
        completePage: false,
      ),
      isNull,
    );
    expect(fetched, isEmpty);
  });
  test(
    'background matching confirms a title found through its alternative title',
    () async {
      provider.searchTitle = 'Der Film';
      provider.aliases = {
        '1': ['Film'],
      };
      addToLibrary(library, media);
      final worker = runner();
      try {
        await worker.reconcile();
        await worker.runBatch();
        expect(provider.aliasLookups, ['1']);
        expect(worker.queue.item(media)!['state'], 'completed');
        expect(library.metadata.association(media)!.id, '1');
        expect(library.metadata.confirmed(media), isFalse);
      } finally {
        await worker.dispose();
      }
    },
  );
  test(
    'background matching still asks when no alternative title fits',
    () async {
      provider.searchTitle = 'Der Film';
      addToLibrary(library, media);
      final worker = runner();
      try {
        await worker.reconcile();
        await worker.runBatch();
        expect(provider.aliasLookups, ['1']);
        expect(worker.queue.item(media)!['state'], 'awaitingSelection');
      } finally {
        await worker.dispose();
      }
    },
  );
  test('no configured provider waits for configuration without retrying authentication forever', () async {
    addToLibrary(library, media);
    final worker = MetadataQueueRunner(
      library,
      sources,
      credentials: () async => null,
      artwork: artwork,
    );
    try {
      await worker.reconcile();
      await worker.runBatch();
      expect(worker.queue.item(media)!['state'], 'waitingConfiguration');
      expect(worker.queue.pending(), isFalse);
      expect(library.resources(media), hasLength(1));
    } finally {
      await worker.dispose();
    }
    library.metadata.setSetting('tmdbRevision', 'new-test-configuration');
    final configured = runner();
    try {
      await configured.reconcile();
      await configured.runBatch();
      expect(configured.queue.item(media)!['state'], 'completed');
    } finally {
      await configured.dispose();
    }
  });
  test(
    'transient failures keep retrying with capped backoff and recover',
    () async {
      provider.failure = const PluginException(
        'timeout',
        'timeout',
        retryable: true,
      );
      addToLibrary(library, media);
      var now = DateTime(2026);
      final policy = MetadataRetryPolicy(
        initialDelay: const Duration(milliseconds: 5),
        maxDelay: const Duration(milliseconds: 40),
        jitterRatio: 0,
      );
      MetadataQueueRunner create() => MetadataQueueRunner(
        library,
        sources,
        registry: MetadataRegistry()..register('tmdb', provider),
        artwork: artwork,
        retryPolicy: policy,
        clock: () => now,
      );
      var worker = create();
      try {
        await worker.reconcile();
        for (var index = 0; index < 12; index++) {
          await worker.runBatch();
          final row = worker.queue.item(media)!;
          expect(row['state'], 'queued');
          expect(row['attempts'], index + 1);
          expect(row['error_code'], 'timeout');
          final expectedMs = index < 3 ? 5 * (1 << index) : 40;
          expect(row['next_at'], now.millisecondsSinceEpoch + expectedMs);
          expect(worker.queue.pending(), isTrue);
          expect(worker.queue.ready(), isFalse);
          await worker.runBatch();
          expect(provider.calls, index + 1);
          now = now.add(Duration(milliseconds: expectedMs - 1));
          await worker.runBatch();
          expect(provider.calls, index + 1);
          now = now.add(const Duration(milliseconds: 1));
          if (index == 5) {
            await worker.dispose();
            worker = create();
            await worker.reconcile();
            expect(worker.queue.item(media)!['attempts'], 6);
          }
        }
        provider.failure = null;
        await worker.runBatch();
        expect(worker.queue.item(media)!['state'], 'completed');
        expect(worker.queue.item(media)!['attempts'], 0);
        expect(library.metadata.association(media)?.provider, 'tmdb');
        expect(worker.queue.pending(), isFalse);
      } finally {
        await worker.dispose();
      }
    },
  );
  test(
    'user editing while search runs invalidates the background result',
    () async {
      provider.pending = Completer<MetadataResult>();
      addToLibrary(library, media);
      final worker = runner();
      try {
        await worker.reconcile();
        final task = worker.runBatch();
        await Future<void>.delayed(Duration.zero);
        library.rename(media, 'User title');
        provider.pending!.complete(MetadataResult([provider.movie('1')]));
        await task;
        expect(library.metadata.fields(media)['title'], 'User title');
        expect(library.metadata.association(media), isNull);
        expect(worker.queue.item(media)!['state'], 'queued');
      } finally {
        await worker.dispose();
      }
    },
  );
  test('removing media during a query prevents the result from being applied or retried', () async {
    provider.pending = Completer<MetadataResult>();
    addToLibrary(library, media);
    final worker = runner();
    try {
      await worker.reconcile();
      final task = worker.runBatch();
      await Future<void>.delayed(Duration.zero);
      library.hide(media);
      provider.pending!.complete(MetadataResult([provider.movie('1')]));
      await task;
      expect(library.metadata.association(media), isNull);
      expect(worker.queue.item(media)!['state'], 'cancelled');
    } finally {
      await worker.dispose();
    }
  });
  test(
    'local-only batch imports NFO offline and never reads online credentials',
    () async {
      final root = await Directory.systemTemp.createTemp(
        'openplayx-background-local-',
      );
      final file = await File('${root.path}/Film.mkv').writeAsString('fixture');
      await File('${root.path}/Film.nfo').writeAsString(
        '<movie><title>Offline NFO title</title><plot>Local synopsis</plot></movie>',
      );
      final local = FixtureSources(root);
      final item = library.register(
        SourceEntry(
          ResourceRef('files', file.path),
          'Film.mkv',
          isFolder: false,
        ),
      );
      addToLibrary(library, item);
      var credentialReads = 0;
      final worker = MetadataQueueRunner(
        library,
        local,
        credentials: () async {
          credentialReads++;
          return null;
        },
        artwork: TestArtwork(local),
      );
      try {
        await worker.reconcile();
        await worker.runBatch(allowOnline: false);
        expect(library.metadata.fields(item)['title'], 'Offline NFO title');
        expect(worker.queue.item(item)!['state'], 'completed');
        expect(credentialReads, 0);
        expect(worker.queue.item(media), isNull);
      } finally {
        await worker.dispose();
        await root.delete(recursive: true);
      }
    },
  );
  group('a poster beside a film', () {
    late Directory root;
    late String film;
    late FixtureSources local;
    late MetadataQueueRunner worker;
    late String poster;
    setUp(() async {
      final folder = await Directory.systemTemp.createTemp(
        'openplayx-poster-',
      );
      // The source gives the real path of a file.
      root = Directory(await folder.resolveSymbolicLinks());
      final file = await File('${root.path}/Film.2014.mkv').writeAsString('x');
      poster = '${root.path}/Film.2014-poster.jpg';
      await File(poster).writeAsString('x');
      local = FixtureSources(root);
      film = library.register(
        SourceEntry(
          ResourceRef('files', file.path),
          'Film.2014.mkv',
          isFolder: false,
        ),
      );
      addToLibrary(library, film);
      worker = MetadataQueueRunner(
        library,
        local,
        registry: MetadataRegistry()..register('tmdb', provider),
        artwork: TestArtwork(local),
      );
    });
    tearDown(() async {
      await worker.dispose();
      await root.delete(recursive: true);
    });
    void expectBoth() {
      expect(worker.queue.item(film)!['state'], 'completed');
      expect(library.metadata.association(film)!.provider, 'tmdb');
      expect(library.metadata.fields(film)['overview'], 'Provider synopsis');
      expect(library.metadata.selectedArtwork(film)!.source!.id, poster);
      expect(library.metadata.artworkCandidates(film).map((a) => a.id), [
        'files:$poster',
        'poster',
      ]);
    }

    test('stays the poster while the film is matched online', () async {
      await worker.reconcile();
      await worker.runBatch();
      expectBoth();
      // Read again, and then without the file.
      final service = MetadataService(library, local);
      addTearDown(service.dispose);
      await service.importSidecars(film);
      expectBoth();
      await File(poster).delete();
      await service.importSidecars(film);
      expect(library.metadata.selectedArtwork(film)!.id, 'poster');
      expect(library.metadata.association(film)!.provider, 'tmdb');
    });

    test('shows before the film is looked up, and without a match', () async {
      await worker.reconcile();
      provider.searchTitle = 'Another';
      await worker.runBatch();
      expect(library.metadata.association(film), isNull);
      expect(worker.queue.item(film)!['state'], 'awaitingSelection');
      expect(library.metadata.selectedArtwork(film)!.source!.id, poster);
    });

    test('a film that v1.2.9 took as matched by it is looked up', () async {
      await worker.reconcile();
      final old = MetadataRecord(
        ref: MetadataRef('local:files', MediaKind.movie, film),
        fields: const {'kind': 'movie'},
        artwork: [
          ArtworkDescriptor(
            id: 'files:$poster',
            type: 'poster',
            source: ResourceRef('files', poster),
          ),
        ],
      );
      library.transaction(
        () => library.metadata.apply(
          film,
          old,
          sourceKey: 'filename:files:${root.path}/Film.2014.mkv',
          authority: 0,
          expectedRevision: library.metadata.revision(film),
          operationId: 'old',
          select: true,
        ),
      );
      library.db.execute(
        "UPDATE metadata_queue SET state='completed' WHERE media_id=?",
        [film],
      );
      await worker.reconcile();
      expect(worker.queue.item(film)!['state'], 'completed');
      library.metadata.setSetting('nameRule', 'v1.2.9');
      await worker.reconcile();
      expect(worker.queue.item(film)!['state'], 'queued');
      await worker.runBatch();
      expectBoth();
    });

    test('an episode under a tvshow.nfo keeps its show', () async {
      await File('${root.path}/tvshow.nfo')
          .writeAsString('<tvshow><title>Example Show</title></tvshow>');
      final file = await File('${root.path}/Show.S01E02.mkv')
          .writeAsString('x');
      final episode = library.register(
        SourceEntry(
          ResourceRef('files', file.path),
          'Show.S01E02.mkv',
          isFolder: false,
        ),
      );
      addToLibrary(library, episode);
      await worker.reconcile();
      await worker.runBatch();
      library.metadata.setSetting('nameRule', 'v1.2.9');
      await worker.reconcile();
      expect(library.metadata.association(episode)!.provider, 'local:files');
      expect(worker.queue.item(episode)!['state'], 'completed');
    });
  });
  test(
    'an unreadable NFO named like the video does not stop the catalog search',
    () async {
      final root = await Directory.systemTemp.createTemp(
        'openplayx-background-nfo-',
      );
      try {
        final file = await File('${root.path}/Film.2014.mkv')
            .writeAsString('fixture');
        // Release-group NFO: ASCII art, not Kodi XML.
        await File(
          '${root.path}/Film.2014.nfo',
        ).writeAsString("[font=Courier New]\n| '||''''|  release notes  |\n");
        final local = FixtureSources(root);
        final item = library.register(
          SourceEntry(
            ResourceRef('files', file.path),
            'Film.2014.mkv',
            isFolder: false,
          ),
        );
        addToLibrary(library, item);
        // An explicit import still reports the broken file.
        await expectLater(
          MetadataService(library, local).importSidecars(item),
          throwsA(
            isA<PluginException>().having(
              (e) => e.code,
              'code',
              'invalidMetadata',
            ),
          ),
        );
        final worker = MetadataQueueRunner(
          library,
          local,
          registry: MetadataRegistry()..register('tmdb', provider),
          artwork: TestArtwork(local),
        );
        try {
          await worker.reconcile();
          await worker.runBatch();
          expect(worker.queue.item(item)!['state'], 'completed');
          expect(library.metadata.association(item)!.id, '1');
        } finally {
          await worker.dispose();
        }
      } finally {
        await root.delete(recursive: true);
      }
    },
  );
  test('an English file title matches the English catalog title in another UI language', () async {
    final translated = _TranslatedProvider();
    final file = library.register(
      const SourceEntry(
        ResourceRef('@local', '/Castle.in.the.Sky.1986.mkv'),
        'Castle.in.the.Sky.1986.mkv',
        isFolder: false,
      ),
    );
    addToLibrary(library, file);
    library.metadata.setSetting(MetadataRepository.uiLanguageKey, 'zh-CN');
    final worker = MetadataQueueRunner(
      library,
      sources,
      registry: MetadataRegistry()..register('tmdb', translated),
      artwork: artwork,
    );
    try {
      await worker.reconcile();
      await worker.runBatch();
      expect(worker.queue.item(file)!['state'], 'completed');
      expect(library.metadata.association(file)!.id, '10515');
      expect(translated.searchLanguages, ['zh-CN', 'en-US']);
    } finally {
      await worker.dispose();
    }
  });
  test('a release year one off the catalog still matches through a year-less search', () async {
    Future<(String?, MetadataQueueRunner, _YearProvider)> run(
      String name,
    ) async {
      final provider = _YearProvider();
      final file = library.register(
        SourceEntry(ResourceRef('@local', '/$name'), name, isFolder: false),
      );
      addToLibrary(library, file);
      final worker = MetadataQueueRunner(
        library,
        sources,
        registry: MetadataRegistry()..register('tmdb', provider),
        artwork: artwork,
      );
      await worker.reconcile();
      await worker.runBatch(maxItems: 100);
      final id = library.metadata.association(file)?.id;
      return (id, worker, provider);
    }

    // TMDB lists God of Gamblers II as 1990; the release says 1991.
    final (near, w1, p1) = await run('God.of.Gamblers.II.1991.720p.mkv');
    await w1.dispose();
    expect(near, '57663');
    expect(p1.searchYears, [1991, null]);
    // Two years off is not accepted.
    final (far, w2, _) = await run('God.of.Gamblers.II.1992.720p.mkv');
    await w2.dispose();
    expect(far, isNull);
  });
  test('a far more popular same-name, same-year title is taken; close ones are not', () {
    MetadataRecord c(String id, double popularity, int votes) => MetadataRecord(
      ref: MetadataRef('tmdb', MediaKind.movie, id),
      fields: {
        'title': 'The Odyssey',
        'year': 2026,
        'popularity': popularity,
        'ratings': {
          'tmdb': {'value': 7.0, 'max': 10, 'votes': votes},
        },
      },
    );
    const evidence = MediaNameEvidence(
      original: 'The.Odyssey.2026.mkv',
      title: 'The Odyssey',
      kind: MediaKind.movie,
      year: 2026,
    );
    // 316 vs 12: leads by more than 10x and has the most votes.
    expect(
      MetadataQueueRunner.uniqueMatch(evidence, [
        c('1368337', 316, 900),
        c('1756234', 12, 3),
        c('1698863', 7, 0),
      ])!.ref.id,
      '1368337',
    );
    // 50 vs 12: not a clear lead.
    expect(
      MetadataQueueRunner.uniqueMatch(evidence, [c('a', 50, 9), c('b', 12, 3)]),
      isNull,
    );
    // Popular now but another entry has more votes: ask the user.
    expect(
      MetadataQueueRunner.uniqueMatch(evidence, [
        c('a', 300, 5),
        c('b', 3, 800),
      ]),
      isNull,
    );
  });
  test('a year-filtered search that already has the title is not retried', () {
    const evidence = MediaNameEvidence(
      original: 'Film.2014.mkv',
      title: 'Film',
      kind: MediaKind.movie,
      year: 2014,
    );
    final candidate = const MetadataRecord(
      ref: MetadataRef('tmdb', MediaKind.movie, '1'),
      fields: {'title': 'Film', 'year': 2014},
    );
    expect(MetadataQueueRunner.hasTitleMatch(evidence, [candidate]), isTrue);
    expect(MetadataQueueRunner.hasTitleMatch(evidence, const []), isFalse);
  });
  test(
    'episode titles correct release numbers that differ from the catalog',
    () {
      const parser = MediaNameParser();
      expect(
        parser
            .parse(
              'Friends (1994) - S06E17 - The One With Unagi (1080p BluRay x265).mkv',
            )
            .episodeTitle,
        'The One With Unagi',
      );
      expect(
        parser.parse('Chernobyl.S01E01.INTERNAL.1080p.BluRay.mkv').episodeTitle,
        isNull,
      );
      expect(parser.parse('Show.S01E02.720p.mkv').episodeTitle, isNull);
      final names = {
        15: ['The One That Could Have Been'],
        16: ['The One with Unagi'],
        17: ['The One Where Ross Dates a Student'],
      };
      // The catalog merged a two-parter, so release S06E17 is its E16.
      expect(
        MetadataQueueRunner.episodeByTitle('The One With Unagi', 17, names),
        16,
      );
      expect(
        MetadataQueueRunner.episodeByTitle(
          'The One That Could Have Been (2)',
          16,
          names,
        ),
        15,
      );
      // A shared opening ("The One with the ...") is not a match.
      expect(
        MetadataQueueRunner.episodeByTitle('The One With The Ring', 23, {
          22: ['The One with the Ring'],
          23: ['The One with the Proposal'],
        }),
        22,
      );
      // A matching title, or one matching nothing, keeps the number.
      expect(
        MetadataQueueRunner.episodeByTitle('The One with Unagi', 16, names),
        isNull,
      );
      expect(MetadataQueueRunner.episodeByTitle('Pilot', 16, names), isNull);
      // A merged finale "Part A; Part B" matches either part.
      expect(
        MetadataQueueRunner.episodeByTitle('Come on Over for Dinner', 23, {
          21: ['Then I Really Got Scared'],
          22: ['And Lots of Security...; Come on Over for Dinner'],
        }),
        22,
      );
      // Two catalog episodes with that title: ambiguous, keep the number.
      expect(
        MetadataQueueRunner.episodeByTitle('Reunion', 3, {
          1: ['Reunion'],
          2: ['Reunion'],
          3: ['Something Else'],
        }),
        isNull,
      );
    },
  );
  test(
    'foreground refresh leaves delayed work asleep and retries when due',
    () async {
      addToLibrary(library, media);
      provider.failure = const PluginException('timeout', 'offline');
      var now = DateTime.now();
      final worker = CountingMetadataRunner(
        library,
        sources,
        registry: MetadataRegistry()..register('tmdb', provider),
        artwork: artwork,
        clock: () => now,
        retryPolicy: MetadataRetryPolicy(
          initialDelay: const Duration(milliseconds: 5),
          maxDelay: const Duration(milliseconds: 40),
          jitterRatio: 0,
        ),
      );
      final runtime = MetadataRuntime(
        library,
        sources,
        scheduler: TestScheduler(false),
        runnerFactory: () => worker,
      );
      Future<void> settle() async {
        for (var i = 0; i < 30; i++) {
          await Future<void>.delayed(Duration.zero);
        }
      }

      try {
        await runtime.start();
        await settle();
        expect(provider.calls, 1);
        expect(worker.batches, 1);
        for (var i = 0; i < 10; i++) {
          await runtime.refresh();
          await settle();
        }
        expect(worker.batches, 1);
        now = now.add(const Duration(milliseconds: 5));
        provider.failure = null;
        await runtime.refresh();
        await settle();
        expect(worker.batches, 2);
        expect(worker.queue.item(media)!['state'], 'completed');
      } finally {
        await runtime.dispose();
      }
    },
  );

  test('native runtime schedules persistent workers without depending on a library page', () async {
    addToLibrary(library, media);
    final scheduler = TestScheduler(true);
    final runtime = MetadataRuntime(
      library,
      sources,
      scheduler: scheduler,
      runnerFactory: runner,
    );
    try {
      await runtime.start();
      expect(scheduler.starts, 1);
      expect(scheduler.schedules, 1);
      expect(provider.calls, 0);
      expect(MetadataQueue(library.db).item(media)!['state'], 'queued');
    } finally {
      await runtime.dispose();
    }
  });
  test('a background batch is reported once by the App itself', () async {
    // A cold start: nothing can be sent yet, so nothing may be dropped.
    if (!AnalyticsService.instance.forwarding) {
      BackgroundReports.add(library.configuration, 'metadata_batch_completed', {
        'item_count': 7,
      });
      BackgroundReports.send(library.configuration);
      final early = recordAnalytics();
      BackgroundReports.send(library.configuration);
      expect(early.single.$2['item_count'], 7);
    }
    final events = recordAnalytics();
    addToLibrary(library, media);
    final worker = backgroundMetadataRunner(
      library,
      sources,
      registry: MetadataRegistry()..register('tmdb', provider),
      artwork: artwork,
    );
    await worker.reconcile();
    await worker.runBatch();
    await worker.dispose();
    // Its engine has no SDK: nothing may be sent, and so lost, there.
    expect(events.of('metadata_batch_completed'), isEmpty);
    final runtime = MetadataRuntime(
      library,
      sources,
      scheduler: TestScheduler(true),
      runnerFactory: runner,
    );
    try {
      await runtime.start();
      await runtime.refresh();
      final batch = events.of('metadata_batch_completed').single;
      expect(batch['matched_count'], 1);
    } finally {
      await runtime.dispose();
    }
  });
  test('an interrupted match is no failure', () async {
    final events = recordAnalytics();
    addToLibrary(library, media);
    provider.failure = const PluginException('cancelled', '');
    final interrupted = runner();
    await interrupted.reconcile();
    await interrupted.runBatch();
    await interrupted.dispose();
    expect(provider.calls, greaterThan(0));
    expect(events.of('metadata_batch_completed'), isEmpty);
  });
  test('a batch without a provider fails for its configuration', () async {
    final events = recordAnalytics();
    addToLibrary(library, media);
    final worker = MetadataQueueRunner(
      library,
      sources,
      credentials: () async => null,
      artwork: artwork,
    );
    await worker.reconcile();
    await worker.runBatch();
    await worker.dispose();
    final batch = events.of('metadata_batch_completed').single;
    expect(batch['status'], 'failed');
    expect(batch['failed_count'], 1);
    expect(batch['error_category'], 'configuration');
  });
  test('foreground host uses the same automatic pipeline when native scheduling is unavailable', () async {
    addToLibrary(library, media);
    final runtime = MetadataRuntime(
      library,
      sources,
      scheduler: TestScheduler(false),
      runnerFactory: runner,
    );
    try {
      await runtime.start();
      await Future<void>.delayed(Duration.zero);
      expect(library.metadata.fields(media)['title'], '已识别影片');
    } finally {
      await runtime.dispose();
    }
  });

  test('configuration change retries blocked queue items through library writer', () async {
    addToLibrary(library, media);
    final runtime = MetadataRuntime(
      library,
      sources,
      scheduler: TestScheduler(true),
      runnerFactory: runner,
    );
    try {
      await runtime.start();
      library.db.execute(
        "UPDATE metadata_queue SET state='waitingConfiguration' WHERE media_id=?",
        [media],
      );
      library.metadata.setSetting('language', 'en-US');
      await runtime.refresh();
      expect(MetadataQueue(library.db).item(media)!['state'], 'queued');
    } finally {
      await runtime.dispose();
    }
  });

  test('setPaused suspends metadata scraping during playback and resumes afterward', () async {
    addToLibrary(library, media);
    final runtime = MetadataRuntime(
      library,
      sources,
      scheduler: TestScheduler(false),
      runnerFactory: runner,
    );
    try {
      runtime.setPaused(true);
      await runtime.start();
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(runtime.paused, isTrue);
      expect(
        library.metadata.fields(media)['title'],
        isNot('已识别影片'),
        reason: 'metadata must not scrape while paused',
      );

      runtime.setPaused(false);
      // Wait for debounce (200ms) + batch completion.
      for (var i = 0; i < 40; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 50));
        if (library.metadata.fields(media)['title'] == '已识别影片') break;
      }
      expect(runtime.paused, isFalse);
      expect(library.metadata.fields(media)['title'], '已识别影片');
    } finally {
      await runtime.dispose();
    }
  });
}

/// TMDB stand-in whose search titles follow the request language.
class _TranslatedProvider implements Plugin, MetadataCapability {
  final searchLanguages = <String>[];
  @override
  PluginManifest get manifest =>
      const PluginManifest('metadata.test', 'Test', browseExperience: 'none');
  @override
  Set<MetadataAction> get actions => MetadataAction.values.toSet();
  MetadataRecord _movie(String id, String title, String original) =>
      MetadataRecord(
        ref: MetadataRef('tmdb', MediaKind.movie, id),
        fields: {'title': title, 'originalTitle': original, 'year': 1986},
      );
  @override
  Future<MetadataResult> lookup(
    MetadataRequest request,
    CallContext context,
  ) async {
    if (request.action == MetadataAction.search) {
      searchLanguages.add(request.language);
      final english = request.language.startsWith('en');
      return MetadataResult([
        _movie('10515', english ? 'Castle in the Sky' : '天空之城', '天空の城ラピュタ'),
        _movie('99', english ? 'Castle Keep' : '城堡', 'Castle Keep'),
      ]);
    }
    if (request.action == MetadataAction.alternativeTitles) {
      return MetadataResult([
        MetadataRecord(
          ref: request.ref!,
          fields: {'alternativeTitles': <String>[]},
        ),
      ]);
    }
    return MetadataResult([_movie(request.ref!.id, '天空之城', '天空の城ラピュタ')]);
  }

  @override
  Future<void> dispose() async {}
}

/// TMDB stand-in whose search honours the year filter like TMDB does.
class _YearProvider implements Plugin, MetadataCapability {
  final searchYears = <int?>[];
  @override
  PluginManifest get manifest =>
      const PluginManifest('metadata.test', 'Test', browseExperience: 'none');
  @override
  Set<MetadataAction> get actions => MetadataAction.values.toSet();
  static MetadataRecord _movie(String id, int year) => MetadataRecord(
    ref: MetadataRef('tmdb', MediaKind.movie, id),
    fields: {
      'title': 'God of Gamblers II',
      'originalTitle': 'God of Gamblers II',
      'year': year,
    },
  );
  @override
  Future<MetadataResult> lookup(
    MetadataRequest request,
    CallContext context,
  ) async {
    if (request.action == MetadataAction.search) {
      searchYears.add(request.year);
      final all = [_movie('57663', 1990), _movie('99', 1995)];
      return MetadataResult([
        for (final m in all)
          if (request.year == null || m.fields['year'] == request.year) m,
      ]);
    }
    if (request.action == MetadataAction.alternativeTitles) {
      return MetadataResult([
        MetadataRecord(
          ref: request.ref!,
          fields: {'alternativeTitles': <String>[]},
        ),
      ]);
    }
    return MetadataResult([_movie(request.ref!.id, 1990)]);
  }

  @override
  Future<void> dispose() async {}
}
