import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:openplayx_recognition/openplayx_recognition.dart'
    show RecognitionMatcher;

import 'tmdb_credentials.dart';

import '../../core/capabilities/metadata_capability.dart';
import '../../core/capabilities/source_capability.dart';
import '../../data/analytics/analytics_service.dart';
import '../../data/analytics/failure_category.dart';
import '../../data/library/library_work_executor.dart';
import '../../data/metadata/auto_match_policy.dart';
import '../../data/metadata/metadata_queue.dart';
import '../../data/metadata/metadata_retry_policy.dart';
import '../../data/metadata/metadata_reconciler.dart';
import '../../data/sources/source_config.dart' show SourceKind;
import '../sources/source_manager.dart';
import 'providers/bangumi_metadata_plugin.dart';
import 'providers/tmdb_metadata_plugin.dart';
import '../artwork/artwork_service.dart';
import '../library/library_service.dart';
import 'media_name_parser.dart';
import 'metadata_service.dart';
import 'server_metadata_prefs.dart';
import '../../l10n/l10n.dart';

typedef MetadataCredentialReader = Future<String?> Function();
typedef MetadataReporter = void Function(
  String event,
  Map<String, Object> properties,
);

/// A bounded runner, usable by Android WorkManager and foreground desktop hosts.
/// It owns no widgets; fallback covers resolve videos through the artwork service.
class MetadataQueueRunner {
  MetadataQueueRunner(
    this.library,
    this.sources, {
    MetadataRegistry? registry,
    MetadataCredentialReader? credentials,
    ArtworkService? artwork,
    MetadataRetryPolicy? retryPolicy,
    DateTime Function()? clock,
    MetadataReporter? report,
  }) : queue = MetadataQueue(
         library.db,
         retryPolicy: retryPolicy,
         clock: clock,
       ),
       // ignore: prefer_initializing_formals
       _registry = registry,
       _report = report ?? AnalyticsService.instance.capture,
       _clock = clock,
       _usePlatform =
           credentials == null &&
           registry == null &&
           TmdbConfig.fromSettings(library.metadata.setting).usePlatform,
       _autoBangumi = credentials == null && registry == null,
       _credentials =
           credentials ?? (() async => library.metadata.setting(tmdbTokenKey)),
       artwork =
           artwork ??
           ArtworkService(
             sources,
             retainedArtwork: () => library.metadata.retainedArtwork,
             retainedLibraryPath: library.repository.databasePath,
           );
  final LibraryService library;
  final SourceManager sources;
  final MetadataQueue queue;
  final ArtworkService artwork;
  final MetadataRegistry? _registry;

  /// The default needs the SDK, which a background engine does not have.
  final MetadataReporter _report;
  final DateTime Function()? _clock;
  final MetadataCredentialReader _credentials;
  final bool _usePlatform;
  final bool _autoBangumi;
  MetadataService? _service;
  bool _configured = false;
  bool _stopped = false;
  String? _owner;
  String? _activeMedia;

  /// How the items of the current batch ended, by queue state.
  final _tally = <String, int>{};
  String? _lastCategory;
  static const matchRule = RecognitionMatcher.matchRule;

  Future<int> reconcile({bool full = true}) async {
    await sources.load();
    if (library.isClosing || _stopped) return 0;
    final rule =
        '${MediaNameEvidence.ruleVersion}/$matchRule/cover-one-fifth-v2/sidecars-v2';
    final revisions = {for (final c in sources.configs) c.id: c.revision};
    final executor = library.repository.workExecutor;
    if (executor != null) {
      return await executor.request('metadataReconcile', {
        'full': full,
        'revisions': revisions,
        'rule': rule,
      }) as int;
    }
    return MetadataReconciler.run(
      library.db,
      library.configuration,
      revisions,
      rule,
      full: full,
    );
  }

  Future<MetadataService> _metadata({required bool allowOnline}) async {
    if (_service != null) {
      if (allowOnline && !_configured) {
        String? token;
        try {
          token = await _credentials();
        } catch (_) {}
        if (_usePlatform || token?.trim().isNotEmpty == true) {
          final transport = _usePlatform
              ? TmdbTransport.platform()
              : TmdbTransport(token!.trim());
          _service!.registry.register(
            'tmdb',
            TmdbMetadataPlugin(transport.get, onDispose: transport.close),
          );
          _configured = true;
        }
      }
      if (allowOnline &&
          _autoBangumi &&
          !_service!.registry.contains('bangumi')) {
        final transport = BangumiTransport();
        _service!.registry.register(
          'bangumi',
          BangumiMetadataPlugin(transport.request, onDispose: transport.close),
        );
      }
      return _service!;
    }
    final registry = _registry ?? MetadataRegistry();
    if (registry.contains('tmdb')) {
      _configured = true;
    } else if (allowOnline) {
      String? token;
      try {
        token = await _credentials();
      } catch (_) {
        /* Local import remains available. */
      }
      if (_usePlatform || token?.trim().isNotEmpty == true) {
        final transport = _usePlatform
            ? TmdbTransport.platform()
            : TmdbTransport(token!.trim());
        registry.register(
          'tmdb',
          TmdbMetadataPlugin(transport.get, onDispose: transport.close),
        );
        _configured = true;
      }
    }
    if (allowOnline && _autoBangumi && !registry.contains('bangumi')) {
      final transport = BangumiTransport();
      registry.register(
        'bangumi',
        BangumiMetadataPlugin(transport.request, onDispose: transport.close),
      );
    }
    _service = MetadataService(
      library,
      sources,
      registry: registry,
      canApply: (media) =>
          !_stopped &&
          _owner != null &&
          _activeMedia == media &&
          queue.owns(media, _owner!) &&
          AutoMatchPolicy.isMediaAllowed(
            library.db,
            library.configuration,
            media,
          ),
    );
    return _service!;
  }

  Future<void> runBatch({
    bool allowOnline = true,
    int maxItems = 12,
    Duration budget = const Duration(minutes: 3),
  }) async {
    if (_stopped || library.isClosing || _owner != null) return;
    final owner =
        '${DateTime.now().microsecondsSinceEpoch}-${Random.secure().nextInt(1 << 32)}';
    _owner = owner;
    library.beginMetadataWork(owner);
    final until = DateTime.now().add(budget);
    final timer = Stopwatch()..start();
    _tally.clear();
    _lastCategory = null;
    try {
      for (
        var index = 0;
        index < maxItems && DateTime.now().isBefore(until);
        index++
      ) {
        if (_stopped ||
            library.isClosing ||
            !AutoMatchPolicy.globalEnabled(library.metadata)) {
          break;
        }
        final work = await library.writer.write(_claim, (
          owner,
          allowOnline,
          _clock?.call().millisecondsSinceEpoch,
        ));
        if (work == null) break;
        final media = work['media_id'] as String;
        if (!AutoMatchPolicy.isMediaAllowed(
          library.db,
          library.configuration,
          media,
        )) {
          await _finish(media, owner, 'cancelled', error: 'cancelled');
          library.notifyChanged();
          continue;
        }
        _activeMedia = media;
        try {
          await _process(
            media,
            owner,
            work['phase'] as int,
            allowOnline: allowOnline,
          );
        } catch (error) {
          if (queue.owns(media, owner)) {
            final failure = error is PluginException
                ? error
                : PluginException(
                    'metadataFailed',
                    appStrings.errBackgroundIdentify,
                    retryable: true,
                  );
            final retryable =
                failure.code != 'authRequired' &&
                (failure.retryable ||
                    MetadataRetryPolicy.transientCodes.contains(failure.code));
            // A catalog outage must not leave readable videos without covers.
            // Keep the original error and retry deadline even if extraction
            // fails too. Do not perform network work in a local-only batch.
            if (allowOnline &&
                _valid(media, owner) &&
                _service?.evidence(media).extra != true) {
              try {
                await _fallbackCover(media, owner);
              } catch (_) {
                // A cover is optional; retry the original operation.
              }
            }
            if (!_valid(media, owner)) continue;
            await _finish(
              media,
              owner,
              failure.code == 'authRequired'
                  ? 'waitingConfiguration'
                  : retryable
                  ? 'queued'
                  : 'failed',
              error: failure.code,
              retryable: retryable,
            );
          }
        } finally {
          _activeMedia = null;
          library.notifyChanged();
        }
      }
    } finally {
      _reportBatch(timer.elapsed);
      try {
        await library.writer.write(_release, owner);
      } catch (_) {
        // The library is closing; the lease expires and the item is retried.
      }
      _owner = null;
      _activeMedia = null;
      library.endMetadataWork(owner);
    }
  }

  /// One report for the whole batch: a library has thousands of items.
  void _reportBatch(Duration elapsed) {
    int count(String state) => _tally[state] ?? 0;
    final matched = count('completed'),
        unmatched = count('unmatched'),
        selection = count('awaitingSelection'),
        failed = count('failed');
    final total = matched + unmatched + selection + failed;
    if (total == 0) return;
    _report('metadata_batch_completed', {
      'status': failed == total ? 'failed' : 'success',
      'duration_ms': elapsed.inMilliseconds,
      'item_count': total,
      'matched_count': matched,
      'unmatched_count': unmatched,
      'selection_count': selection,
      'failed_count': failed,
      if (failed > 0) 'error_category': ?_lastCategory,
    });
  }

  bool _valid(String media, String owner) =>
      !_stopped &&
      !library.isClosing &&
      queue.owns(media, owner) &&
      AutoMatchPolicy.isMediaAllowed(library.db, library.configuration, media);

  Future<void> _fallbackCover(
    String media,
    String owner, {
    String? pendingJob,
  }) async {
    final metadata = library.metadata;
    if (metadata.displayArtwork(media) != null ||
        metadata.association(media) != null) {
      return;
    }
    final resource = library.resources(media).firstOrNull;
    if (resource == null) return;
    final revision = metadata.revision(media);
    final image = ArtworkDescriptor(
      id: '${ArtworkService.videoCoverPrefix}${resource['id']}',
      type: 'poster',
      source: ResourceRef(
        resource['source'] as String,
        resource['item'] as String,
      ),
    );
    try {
      await artwork.load(image);
    } catch (_) {
      // A missing decoder or unreadable video does not change a catalog miss.
      return;
    }
    if (!_valid(media, owner) || metadata.revision(media) != revision) return;
    await library.write(_applyFallbackCover, (
      media,
      revision,
      image,
      pendingJob,
    ));
  }

  static void _applyFallbackCover(
    LibraryWriteScope scope,
    (String, int, ArtworkDescriptor, String?) a,
  ) {
    final (media, revision, image, pendingJob) = a;
    if (!AutoMatchPolicy.isMediaAllowed(
      scope.library,
      scope.configuration,
      media,
    )) {
      return;
    }
    final metadata = scope.get<LibraryService>().metadata;
    final applied = metadata.apply(
      media,
      MetadataRecord(
        ref: MetadataRef('video-cover', MediaKind.movie, media),
        fields: const {},
        artwork: [image],
      ),
      sourceKey: 'video-cover',
      authority: 0,
      expectedRevision: revision,
      operationId: 'video-cover:$media:$revision',
    );
    if (applied && pendingJob != null) {
      // Artwork alone does not invalidate the candidates we just fetched.
      // Rebase only this job from the exact revision used for our cover;
      // concurrent user edits must still make a candidate job stale.
      scope.library.execute(
        'UPDATE metadata_jobs SET revision=? WHERE id=? AND revision=?',
        [metadata.revision(media), pendingJob, revision],
      );
    }
  }

  static Map<String, Object?>? _claim(
    LibraryWriteScope scope,
    (String owner, bool allowOnline, int? now) a,
  ) {
    final row = MetadataQueue(
      scope.library,
      clock: a.$3 == null
          ? null
          : () => DateTime.fromMillisecondsSinceEpoch(a.$3!),
    ).claim(a.$1, allowOnline: a.$2);
    return row == null ? null : Map.of(row);
  }

  static void _release(LibraryWriteScope scope, String owner) =>
      MetadataQueue(scope.library).release(owner);

  static void _retryBlocked(LibraryWriteScope scope, void _) =>
      MetadataQueue(scope.library).retryBlocked();

  /// [MetadataQueue.retryBlocked] on the library writer.
  Future<void> retryBlocked() => library.writer.write(_retryBlocked, null);

  static bool _finishItem(
    LibraryWriteScope scope,
    (String, String, String, String?, String?, int?, Duration, bool, int?) a,
  ) =>
      MetadataQueue(
        scope.library,
        clock: a.$9 == null
            ? null
            : () => DateTime.fromMillisecondsSinceEpoch(a.$9!),
      ).finish(
        a.$1,
        a.$2,
        a.$3,
        error: a.$4,
        job: a.$5,
        phase: a.$6,
        delay: a.$7,
        retryable: a.$8,
      );

  /// [MetadataQueue.finish] on the library writer.
  Future<bool> _finish(
    String media,
    String owner,
    String state, {
    String? error,
    String? job,
    int? phase,
    Duration delay = Duration.zero,
    bool retryable = false,
  }) async {
    final retryDelay = retryable
        ? queue.retryPolicy.delay(queue.item(media)?['attempts'] as int? ?? 0)
        : Duration.zero;
    final finished = await library.writer.write(_finishItem, (
      media,
      owner,
      state,
      error,
      job,
      phase,
      delay > retryDelay ? delay : retryDelay,
      retryable,
      _clock?.call().millisecondsSinceEpoch,
    ));
    // Taken over by another batch, which counts it.
    if (!finished) return false;
    // Interrupted, for example by a changed source: no result either way.
    if (error == 'cancelled') return true;
    // A failure that will be retried goes back to the queue with its error.
    final failed =
        state == 'failed' ||
        state == 'waitingConfiguration' ||
        state == 'queued' && error != null;
    final outcome = failed ? 'failed' : state;
    _tally[outcome] = (_tally[outcome] ?? 0) + 1;
    if (failed) {
      _lastCategory = state == 'waitingConfiguration' && !_configured
          ? 'configuration'
          : analyticsFailureCategory(error);
    }
    return true;
  }

  Future<void> _images(String media, String owner) async {
    final selected = [
      for (final type in ['poster', 'backdrop', 'thumbnail'])
        library.metadata.selectedArtwork(media, type: type),
    ].whereType<ArtworkDescriptor>();
    for (final image in selected) {
      if (!_valid(media, owner)) return;
      await artwork.load(image);
    }
    // Pre-fetch the title logo too (and vet its transparency) so the detail
    // page can show it on first open. The UI may use a different language;
    // that pick is then resolved lazily.
    final logos = ArtworkService.orderedLogos(
      library.metadata.artworkCandidates(media),
      library.metadata.language,
    );
    if (logos.isNotEmpty && _valid(media, owner)) {
      await artwork.resolveLogo(logos);
    }
  }

  List<MetadataRecord> _candidates(String job) =>
      (jsonDecode(library.metadata.job(job)['candidates'] as String) as List)
          .map((e) => MetadataRecord.fromJson(e as Map<String, dynamic>))
          .toList();
  // Compatibility adapters for App callers and existing evaluation tools.
  static MetadataRecord? uniqueMatch(
    MediaNameEvidence evidence,
    List<MetadataRecord> candidates, {
    bool completePage = true,
  }) => RecognitionMatcher.uniqueMatch(
    evidence,
    candidates,
    completePage: completePage,
  );

  static double get popularityLead => RecognitionMatcher.popularityLead;
  static set popularityLead(double value) =>
      RecognitionMatcher.popularityLead = value;

  static MetadataRecord? dominant(List<MetadataRecord> tied) =>
      RecognitionMatcher.dominant(tied);

  static int? episodeByTitle(
    String title,
    int number,
    Map<int, List<String>> names,
  ) => RecognitionMatcher.episodeByTitle(title, number, names);

  static bool hasTitleMatch(
    MediaNameEvidence evidence,
    List<MetadataRecord> candidates,
  ) => RecognitionMatcher.hasTitleMatch(evidence, candidates);

  static const aliasCandidates = RecognitionMatcher.aliasCandidates;

  static Future<MetadataRecord?> aliasMatch(
    MediaNameEvidence evidence,
    List<MetadataRecord> candidates,
    Future<List<String>> Function(MetadataRef ref) alternativeTitles, {
    bool completePage = true,
  }) => RecognitionMatcher.aliasMatch(
    evidence,
    candidates,
    (candidate) => alternativeTitles(candidate.ref),
    completePage: completePage,
  );

  static MediaNameEvidence _withoutYear(MediaNameEvidence e) =>
      MediaNameEvidence(
        original: e.original,
        title: e.title,
        kind: e.kind,
        season: e.season,
        episodes: e.episodes,
        tags: e.tags,
        evidence: e.evidence,
        extra: e.extra,
        episodeTitle: e.episodeTitle,
      );

  static String _normTitle(String title) => title.toLowerCase().replaceAll(
    RegExp(r"[\s._\-\[\](){}:：·,!！?？、，。'’‘]"),
    '',
  );

  /// Matches Bangumi candidates by Chinese name, native name, and infobox
  /// aliases (romaji / English) even when the file name omits a release year.
  Future<MetadataRecord?> _bangumiAliasMatch(
    MediaNameEvidence evidence,
    List<MetadataRecord> candidates,
    MetadataService service,
  ) async {
    final wanted = _normTitle(evidence.title);
    if (wanted.isEmpty) return null;
    final eligible = [
      for (final c in candidates)
        if (evidence.year == null || c.fields['year'] == evidence.year) c,
    ];
    if (eligible.isEmpty || eligible.length > aliasCandidates) return null;
    final matches = <MetadataRecord>[];
    for (final c in eligible) {
      final aliases = await service.alternativeTitles(c.ref);
      if (aliases.map(_normTitle).contains(wanted)) matches.add(c);
    }
    return matches.length == 1 ? matches.single : null;
  }

  /// The exact-title match, else the alternative-title one, for a search job.
  Future<MetadataRecord?> _match(
    String job,
    MediaNameEvidence evidence,
    MetadataService service, {
    int? nearYear,
    String provider = 'tmdb',
  }) async {
    final input = jsonDecode(library.metadata.job(job)['input'] as String);
    return _matchAmong(
      _candidates(job),
      evidence,
      service,
      complete: input['nextPage'] == null,
      query: input['query'] as String,
      kind: MediaKind.values.byName(input['kind'] as String),
      year: input['year'] as int?,
      nearYear: nearYear,
      provider: provider,
    );
  }

  /// [_match] among the results of a search for [query], [complete] when there
  /// is no further page of them.
  Future<MetadataRecord?> _matchAmong(
    List<MetadataRecord> candidates,
    MediaNameEvidence evidence,
    MetadataService service, {
    required bool complete,
    required String query,
    required MediaKind kind,
    int? year,
    int? nearYear,
    String provider = 'tmdb',
  }) async {
    if (nearYear != null) {
      // Year-less retry: only titles released within a year of the file's.
      candidates = [
        for (final c in candidates)
          if (c.fields['year'] is int &&
              ((c.fields['year'] as int) - nearYear).abs() <= 1)
            c,
      ];
      evidence = _withoutYear(evidence);
    }
    final match =
        uniqueMatch(evidence, candidates, completePage: complete) ??
        await aliasMatch(
          evidence,
          candidates,
          service.alternativeTitles,
          completePage: complete,
        );
    if (match != null || !complete || candidates.isEmpty) return match;
    if (provider == 'bangumi') {
      return _bangumiAliasMatch(evidence, candidates, service);
    }
    if (provider != 'tmdb') return null;
    // Release names carry English titles; in another UI language the
    // candidates show translated titles and an original in the source
    // language ("Castle in the Sky" vs 天空之城 / 天空の城ラピュタ). Compare
    // with the same search's English titles before giving up.
    if (service.language.startsWith('en') ||
        !RegExp(r'[A-Za-z]{2}').hasMatch(evidence.title)) {
      return null;
    }
    final english = await service.searchTitles(
      query,
      kind: kind,
      year: year,
      provider: provider,
    );
    final byKey = {for (final c in candidates) c.ref.key: c};
    final translated = [
      for (final r in english.records)
        if (byKey.containsKey(r.ref.key)) r,
    ];
    final found = uniqueMatch(
      evidence,
      translated,
      completePage: english.nextPage == null,
    );
    return found == null ? null : byKey[found.ref.key];
  }

  Future<void> _process(
    String media,
    String owner,
    int phase, {
    required bool allowOnline,
  }) async {
    final member = library.db.select(
      'SELECT 1 FROM memberships WHERE media_id=?',
      [media],
    );
    final resources = library.resources(media);
    if (member.isEmpty) return;
    if (library.isMoviePart(media)) {
      await _finish(media, owner, 'skipped', error: 'moviePart');
      return;
    }
    if (resources.isNotEmpty &&
        resources.every(
          (r) => RegExp(
            r'\.(mp3|flac|wav|ogg|m4a)$',
            caseSensitive: false,
          ).hasMatch(r['name'] as String),
        )) {
      await _finish(media, owner, 'skipped', error: 'notFilmMedia');
      return;
    }
    final service = await _metadata(allowOnline: allowOnline);
    if (!_valid(media, owner)) return;
    var selected = library.metadata.association(media);
    if (phase != 1 && resources.isNotEmpty) {
      final needsNetwork = resources.any(
        (r) => sources.configs.any(
          (c) => c.id == r['source'] && c.kind != SourceKind.local,
        ),
      );
      if (!allowOnline && needsNetwork) {
        await _finish(media, owner, 'queued', phase: 2);
        return;
      }
      await service.importSidecars(media, skipUnreadable: true);
      if (!_valid(media, owner)) return;
      final local = library.metadata.latestJob(media);
      if (local?['stage'] == 'awaitingSelection' &&
          (jsonDecode(local!['input'] as String) as Map).containsKey(
            'sidecars',
          )) {
        await _finish(
          media,
          owner,
          'awaitingSelection',
          error: local['error_code'] as String?,
          job: local['id'] as String?,
        );
        return;
      }
      selected = library.metadata.association(media);
    }
    final serverPriority = ServerMetadataPrefs.priorityOf(library.metadata);
    final serverFallback = ServerMetadataPrefs.fallbackOf(library.metadata);
    final reuseServer =
        selected != null &&
        selected.provider.startsWith('server:') &&
        serverPriority == ServerMetadataPriority.server;
    if (selected != null &&
        (reuseServer ||
            selected.provider.startsWith('nfo:') ||
            selected.provider.startsWith('local:') ||
            library.metadata
                .observations(media)
                .any(
                  (r) =>
                      r.ref.provider.startsWith('nfo:') &&
                      library.metadata.compatible(r, selected!),
                ))) {
      // Reuse existing server/NFO organization, without launching a title search.
      var fields = library.metadata.fields(media);
      if (reuseServer &&
          (fields['overview'] == null ||
              fields['cast'] == null ||
              fields['ratings'] == null ||
              library.metadata.selectedArtwork(media) == null)) {
        if (!allowOnline) {
          await _finish(media, owner, 'queued', phase: 1);
          return;
        }
        await service.refresh(media);
        fields = library.metadata.fields(media);
      }
      // Best-effort TMDB enrichment for media servers (Jellyfin/Emby/Plex)
      // when enabled and server metadata is missing cover, overview, ratings,
      // or cast. Applied at authority 100 (< server 300) with select=false so
      // server fields and ItemId associations are never overwritten.
      if (reuseServer &&
          serverFallback &&
          allowOnline &&
          _configured &&
          service.registry.contains('tmdb') &&
          (fields['overview'] == null ||
              library.metadata.artworkCandidates(media).isEmpty ||
              fields['ratings'] == null ||
              fields['cast'] == null)) {
        await _enrichServerFromTmdb(media, selected, service);
      }
      if (!allowOnline &&
          library.metadata
              .artworkCandidates(media)
              .any(
                (a) =>
                    a.remote != null ||
                    sources.configs
                            .where((c) => c.id == a.source?.instanceId)
                            .firstOrNull
                            ?.isFileSource ==
                        false,
              )) {
        await _finish(media, owner, 'queued', phase: 1);
        return;
      }
      if (MetadataService.onlineProviders.contains(selected.provider) &&
          (fields['overview'] == null ||
              library.metadata.selectedArtwork(media) == null)) {
        if (!allowOnline) {
          await _finish(media, owner, 'queued', phase: 1);
          return;
        }
        if (!service.registry.contains(selected.provider)) {
          await _finish(
            media,
            owner,
            'waitingConfiguration',
            phase: 1,
            error: 'authRequired',
          );
          return;
        }
        await service.refresh(media);
      }
      await _images(media, owner);
      if (_valid(media, owner)) await _finish(media, owner, 'completed');
      return;
    }
    final evidence = service.evidence(media);
    if (selected == null && evidence.extra) {
      await _extra(media, owner, service, evidence, allowOnline: allowOnline);
      return;
    }
    if (!allowOnline) {
      await _finish(media, owner, 'queued', phase: 1);
      return;
    }
    final hasTmdb = _configured && service.registry.contains('tmdb');
    final hasBangumi = service.registry.contains('bangumi');
    if (!hasTmdb && !hasBangumi) {
      await _finish(
        media,
        owner,
        'waitingConfiguration',
        phase: 1,
        error: 'authRequired',
      );
      return;
    }
    if (selected != null &&
        MetadataService.onlineProviders.contains(selected.provider)) {
      if (!service.registry.contains(selected.provider)) {
        await _finish(
          media,
          owner,
          'waitingConfiguration',
          phase: 1,
          error: 'authRequired',
        );
        return;
      }
      await service.refresh(media);
      await _images(media, owner);
      if (_valid(media, owner)) {
        await _finish(media, owner, 'completed', phase: 1);
      }
      return;
    }
    final queryKind =
        [MediaKind.episode, MediaKind.season].contains(evidence.kind)
        ? MediaKind.series
        : evidence.kind;
    final providers = [if (hasTmdb) 'tmdb', if (hasBangumi) 'bangumi'];
    ({String state, String job, String error})? fallbackOutcome;
    for (final provider in providers) {
      final outcome = await _matchWithProvider(
        provider: provider,
        media: media,
        owner: owner,
        service: service,
        evidence: evidence,
        queryKind: queryKind,
      );
      if (!_valid(media, owner)) return;
      if (outcome == null) return; // Completed.
      // Keep the first outcome that produced candidates (awaitingSelection),
      // else keep the most informative outcome.
      if (fallbackOutcome == null ||
          (fallbackOutcome.state == 'unmatched' &&
              outcome.state == 'awaitingSelection')) {
        fallbackOutcome = outcome;
      }
    }
    if (fallbackOutcome != null) {
      if (fallbackOutcome.state == 'awaitingSelection' &&
          fallbackOutcome.error == 'ambiguousMatch') {
        await _fallbackCover(media, owner, pendingJob: fallbackOutcome.job);
      } else if (fallbackOutcome.state == 'unmatched') {
        await _fallbackCover(media, owner);
      }
      if (!_valid(media, owner)) return;
      await _finish(
        media,
        owner,
        fallbackOutcome.state,
        phase: 1,
        job: fallbackOutcome.job,
        error: fallbackOutcome.error,
      );
    }
  }

  /// Attempts automatic matching with a single online [provider].
  /// Returns `null` when the item was matched and completed (or invalidated);
  /// otherwise returns the unresolved outcome so the caller can try a fallback
  /// provider or finish the queue item.
  Future<({String state, String job, String error})?> _matchWithProvider({
    required String provider,
    required String media,
    required String owner,
    required MetadataService service,
    required MediaNameEvidence evidence,
    required MediaKind queryKind,
  }) async {
    var job = await service.search(
      media,
      query: evidence.title,
      year: evidence.year,
      kind: queryKind,
      provider: provider,
    );
    if (!_valid(media, owner)) return null;
    final jobInput = jsonDecode(
      library.metadata.job(job)['input'] as String,
    ) as Map<String, dynamic>;
    await library.writer.write(LibraryStatements.execute, (
      'UPDATE metadata_jobs SET input=? WHERE id=?',
      [
        jsonEncode({...jobInput, 'automaticMatchRule': matchRule}),
        job,
      ],
    ));
    var match = await _match(job, evidence, service, provider: provider);
    if (!_valid(media, owner)) return null;
    // Release names can carry a year the catalog does not (festival vs.
    // release year, "God of Gamblers II 1991" for TMDB's 1990). When no
    // candidate of that year even has the title, search again without the
    // year and accept a unique title within one year of the file's.
    if (match == null &&
        evidence.year != null &&
        !hasTitleMatch(evidence, _candidates(job))) {
      final retry = await service.search(
        media,
        query: evidence.title,
        kind: queryKind,
        provider: provider,
      );
      if (!_valid(media, owner)) return null;
      final retryInput = jsonDecode(
        library.metadata.job(retry)['input'] as String,
      ) as Map<String, dynamic>;
      await library.writer.write(LibraryStatements.execute, (
        'UPDATE metadata_jobs SET input=? WHERE id=?',
        [
          jsonEncode({
            ...retryInput,
            'automaticMatchRule': matchRule,
            'yearRetry': evidence.year,
          }),
          retry,
        ],
      ));
      match = await _match(
        retry,
        evidence,
        service,
        nearYear: evidence.year,
        provider: provider,
      );
      if (!_valid(media, owner)) return null;
      if (match != null || _candidates(retry).isNotEmpty) {
        job = retry;
        jobInput
          ..clear()
          ..addAll(retryInput);
      }
    }
    if (match == null) {
      final noResults =
          _candidates(job).isEmpty && jobInput['nextPage'] == null;
      return (
        state: noResults ? 'unmatched' : 'awaitingSelection',
        job: job,
        error: noResults ? 'noResults' : 'ambiguousMatch',
      );
    }
    if ([MediaKind.episode, MediaKind.season].contains(evidence.kind)) {
      await service.children(job, match.ref);
      if (!_valid(media, owner)) return null;
      final season = _candidates(job)
          .where((c) => c.ref.season == evidence.season)
          .firstOrNull;
      if (season == null) {
        return (state: 'awaitingSelection', job: job, error: 'seasonUnclear');
      }
      match = season;
      if (evidence.kind == MediaKind.episode) {
        await service.children(job, season.ref);
        if (!_valid(media, owner)) return null;
        if (evidence.episodes.length != 1) {
          return (
            state: 'awaitingSelection',
            job: job,
            error: 'multipleEpisodes',
          );
        }
        final episodes = _candidates(job);
        var number = evidence.episodes.single;
        final title = evidence.episodeTitle;
        if (title != null && episodes.isNotEmpty) {
          final names = <int, List<String>>{
            for (final c in episodes)
              if (c.ref.episode != null) c.ref.episode!: [c.title],
          };
          if (provider == 'tmdb' && !service.language.startsWith('en')) {
            final english = await service.episodeTitles(season.ref);
            if (!_valid(media, owner)) return null;
            english.forEach((e, t) => (names[e] ??= []).add(t));
          }
          number = episodeByTitle(title, number, names) ?? number;
        }
        match =
            episodes.where((c) => c.ref.episode == number).firstOrNull ??
            episodes
                .where((c) => c.fields['absoluteEpisode'] == number)
                .firstOrNull;
        if (match == null) {
          return (state: 'unmatched', job: job, error: 'episodeMissing');
        }
      }
    }
    await service.confirm(job, match.ref, userConfirmed: false);
    await _images(media, owner);
    if (_valid(media, owner)) {
      await _finish(media, owner, 'completed', phase: 1, job: job);
    }
    return null;
  }

  /// Bonus clips are never matched as titles of their own: they are filed
  /// under the movie or series in their folder, or under the TMDB series
  /// their name points to. Until then they stay out of matching.
  Future<void> _extra(
    String media,
    String owner,
    MetadataService service,
    MediaNameEvidence evidence, {
    required bool allowOnline,
  }) async {
    final host = service.extraHost(media);
    if (host != null) {
      await service.attachExtra(media, host);
      await _finish(media, owner, 'skipped', phase: 1, error: 'extra');
      return;
    }
    if (allowOnline) {
      for (final provider in [
        if (_configured && service.registry.contains('tmdb')) 'tmdb',
        if (service.registry.contains('bangumi')) 'bangumi',
      ]) {
        final job = await service.search(
          media,
          query: evidence.title,
          year: evidence.year,
          kind: MediaKind.series,
          provider: provider,
        );
        if (!_valid(media, owner)) return;
        final match = await _match(job, evidence, service, provider: provider);
        if (!_valid(media, owner)) return;
        if (match != null) {
          await service.attachExtraToSeries(job, match.ref);
          if (_valid(media, owner)) {
            await _finish(media, owner, 'skipped', phase: 1, error: 'extra');
          }
          return;
        }
      }
    }
    if (!allowOnline) {
      await _finish(media, owner, 'queued', phase: 1);
      return;
    }
    // The movie or episodes beside it may be identified later.
    if (service.extraHostPending(media)) {
      await _finish(
        media,
        owner,
        'queued',
        phase: 1,
        delay: const Duration(minutes: 2),
        retryable: true,
      );
      return;
    }
    await _finish(media, owner, 'unmatched', phase: 1, error: 'extraNoHost');
  }

  /// The title on TMDB that a media server knows little about: the one with the
  /// IMDb or TVDB ID that the server has, else the one that automatic matching
  /// would take for a file. Null when neither is certain.
  Future<MetadataRef?> _serverTitleOnTmdb(
    String media,
    MediaNameEvidence evidence,
    MetadataService service,
  ) async {
    final ids = {
      for (final record in library.metadata.observations(media))
        if (record.ref.provider.startsWith('server:'))
          for (final id in record.externalIds)
            if (const {'imdb', 'tvdb'}.contains(id.provider) &&
                id.id.isNotEmpty)
              id.provider: id.id,
    };
    final others = <String>{}, looked = <String>{};
    // The year of a server may be that of a festival, or of the file.
    for (final year in {evidence.year, null}) {
      final found = await service.registry.lookup(
        'tmdb',
        MetadataRequest(
          action: MetadataAction.search,
          kind: evidence.kind,
          query: evidence.title,
          year: year,
          language: service.language,
        ),
      );
      if (ids.isNotEmpty) {
        // A search does not tell these IDs, the details of a title do.
        for (final candidate in found.records.take(_idCandidates)) {
          if (!looked.add(candidate.ref.key)) continue;
          final details = await service.registry.lookup(
            'tmdb',
            MetadataRequest(
              action: MetadataAction.details,
              kind: evidence.kind,
              ref: candidate.ref,
              language: service.language,
            ),
          );
          final known = [
            for (final id
                in details.records.firstOrNull?.externalIds ??
                    const <MetadataRef>[])
              if (ids.containsKey(id.provider)) id,
          ];
          if (known.any((id) => ids[id.provider] == id.id)) {
            return candidate.ref;
          }
          if (known.isNotEmpty) others.add(candidate.ref.key);
        }
      }
      final match = await _matchAmong(
        [
          for (final candidate in found.records)
            if (!others.contains(candidate.ref.key)) candidate,
        ],
        evidence,
        service,
        complete: found.nextPage == null,
        query: evidence.title,
        kind: evidence.kind,
        year: year,
        nearYear: year == null ? evidence.year : null,
      );
      if (match != null) return match.ref;
    }
    return null;
  }

  /// How many results are asked for their IDs.
  static const _idCandidates = 5;

  Future<void> _enrichServerFromTmdb(
    String media,
    MetadataRef selected,
    MetadataService service,
  ) async {
    if (selected.kind != MediaKind.movie && selected.kind != MediaKind.series) {
      return;
    }
    try {
      MetadataRef? tmdbRef;
      for (final obs in library.metadata.observations(media)) {
        for (final ext in obs.externalIds) {
          if ((ext.provider == 'tmdb' || ext.provider == 'themoviedb') &&
              ext.id.isNotEmpty) {
            tmdbRef = MetadataRef('tmdb', selected.kind, ext.id);
            break;
          }
        }
        if (tmdbRef != null) break;
      }

      final fields = library.metadata.fields(media);
      final unscrapedByServer =
          fields['overview'] == null &&
          fields['genres'] == null &&
          fields['cast'] == null;
      if (tmdbRef == null) {
        if (!unscrapedByServer) return;
        final rawTitle = (fields['title'] as String? ?? '').trim();
        if (rawTitle.isEmpty) return;
        final parsed = const MediaNameParser().parse(rawTitle);
        final query = parsed.title.trim().isNotEmpty ? parsed.title : rawTitle;
        // Prefer the year parsed from the filename (e.g. Yojimbo.1961...) over
        // server file-mtime year (e.g. 2013) when the server didn't scrape it.
        final year = parsed.year ?? (fields['year'] as int?);
        tmdbRef = await _serverTitleOnTmdb(
          media,
          MediaNameEvidence(
            original: rawTitle,
            title: query,
            kind: selected.kind,
            year: year,
          ),
          service,
        );
        // Nothing certain: what the server says stays as it is.
        if (tmdbRef == null) return;
      }

      final detailRes = await service.registry.lookup(
        'tmdb',
        MetadataRequest(
          action: MetadataAction.details,
          kind: selected.kind,
          ref: tmdbRef,
          language: service.language,
        ),
      );
      if (detailRes.records.length != 1) return;
      final detail = detailRes.records.single;
      // Tag the enrichment record with the selected server ref so
      // MetadataRepository.compatible() includes it during rebuild().
      final tagged = MetadataRecord(
        ref: detail.ref,
        fields: detail.fields,
        language: detail.language,
        externalIds: [
          ...detail.externalIds,
          if (!detail.externalIds.any((e) => e.key == selected.key)) selected,
        ],
        artwork: detail.artwork,
        children: detail.children,
        warnings: detail.warnings,
        contentRevision: detail.contentRevision,
      );
      // When the server left the item completely unscraped (raw filename +
      // video-frame thumb), let TMDB win at authority 350 while keeping
      // select=false so server ItemId & playback sync remain intact.
      await library.write(_applyServerEnrichment, (
        media,
        tagged,
        unscrapedByServer ? 350 : 100,
      ));
    } catch (_) {
      // Best-effort enrichment: server metadata remains intact on TMDB errors.
    }
  }

  static void _applyServerEnrichment(
    LibraryWriteScope scope,
    (String media, MetadataRecord record, int authority) a,
  ) {
    final (media, record, authority) = a;
    if (!AutoMatchPolicy.isMediaAllowed(
      scope.library,
      scope.configuration,
      media,
    )) {
      return;
    }
    final repo = scope.get<LibraryService>().metadata;
    repo.apply(
      media,
      record,
      sourceKey: 'tmdb',
      authority: authority,
      expectedRevision: repo.revision(media),
      operationId: 'enrich-tmdb-${DateTime.now().microsecondsSinceEpoch}',
      select: false,
    );
  }

  void stop() {
    _stopped = true;
    _service?.cancelActive();
    final owner = _owner;
    if (owner != null && !library.isClosing) {
      unawaited(
        library.writer.write(_release, owner).catchError((Object _) {}),
      );
    }
  }

  Future<void> dispose() async {
    stop();
    artwork.dispose();
    await _service?.dispose();
  }
}
