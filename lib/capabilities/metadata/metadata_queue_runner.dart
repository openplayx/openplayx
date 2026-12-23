import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:openplayx_recognition/openplayx_recognition.dart'
    show RecognitionMatcher;

import 'tmdb_credentials.dart';

import '../../core/capabilities/metadata_capability.dart';
import '../../core/capabilities/source_capability.dart';
import '../../data/library/library_work_executor.dart';
import '../../data/metadata/metadata_queue.dart';
import '../../data/metadata/metadata_retry_policy.dart';
import '../../data/metadata/metadata_reconciler.dart';
import '../sources/source_manager.dart';
import 'providers/tmdb_metadata_plugin.dart';
import '../artwork/artwork_service.dart';
import '../library/library_service.dart';
import 'media_name_parser.dart';
import 'metadata_service.dart';
import '../../l10n/l10n.dart';

typedef MetadataCredentialReader = Future<String?> Function();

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
  }) : queue = MetadataQueue(
         library.db,
         retryPolicy: retryPolicy,
         clock: clock,
       ),
       // ignore: prefer_initializing_formals
       _registry = registry,
       _clock = clock,
       _usePlatform =
           credentials == null &&
           TmdbConfig.fromSettings(library.metadata.setting).usePlatform,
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
  final DateTime Function()? _clock;
  final MetadataCredentialReader _credentials;
  final bool _usePlatform;
  MetadataService? _service;
  bool _configured = false;
  bool _stopped = false;
  String? _owner;
  String? _activeMedia;
  static const matchRule = RecognitionMatcher.matchRule;

  Future<int> reconcile({bool full = true}) async {
    await sources.load();
    if (library.isClosing || _stopped) return 0;
    final rule =
        '${MediaNameEvidence.ruleVersion}/$matchRule/cover-one-fifth-v2';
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
    _service = MetadataService(
      library,
      sources,
      registry: registry,
      canApply: (media) =>
          !_stopped &&
          _owner != null &&
          _activeMedia == media &&
          queue.owns(media, _owner!),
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
    try {
      for (
        var index = 0;
        index < maxItems && DateTime.now().isBefore(until);
        index++
      ) {
        if (_stopped || library.isClosing) break;
        final work = await library.writer.write(_claim, (
          owner,
          allowOnline,
          _clock?.call().millisecondsSinceEpoch,
        ));
        if (work == null) break;
        final media = work['media_id'] as String;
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

  bool _valid(String media, String owner) =>
      !_stopped && !library.isClosing && queue.owns(media, owner);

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
  }) {
    final retryDelay = retryable
        ? queue.retryPolicy.delay(queue.item(media)?['attempts'] as int? ?? 0)
        : Duration.zero;
    return library.writer.write(_finishItem, (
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

  /// The exact-title match, else the alternative-title one, for a search job.
  Future<MetadataRecord?> _match(
    String job,
    MediaNameEvidence evidence,
    MetadataService service, {
    int? nearYear,
  }) async {
    final input = jsonDecode(library.metadata.job(job)['input'] as String);
    final complete = input['nextPage'] == null;
    var candidates = _candidates(job);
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
    // Release names carry English titles; in another UI language the
    // candidates show translated titles and an original in the source
    // language ("Castle in the Sky" vs 天空之城 / 天空の城ラピュタ). Compare
    // with the same search's English titles before giving up.
    if (service.language.startsWith('en') ||
        !RegExp(r'[A-Za-z]{2}').hasMatch(evidence.title)) {
      return null;
    }
    final english = await service.searchTitles(
      input['query'] as String,
      kind: MediaKind.values.byName(input['kind'] as String),
      year: input['year'] as int?,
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
          (c) => c.id == r['source'] && c.kind.name == 'smb',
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
    if (selected != null &&
        (selected.provider.startsWith('server:') ||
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
      final fields = library.metadata.fields(media);
      if (selected.provider.startsWith('server:') &&
          (fields['overview'] == null ||
              library.metadata.selectedArtwork(media) == null)) {
        if (!allowOnline) {
          await _finish(media, owner, 'queued', phase: 1);
          return;
        }
        await service.refresh(media);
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
      if (selected.provider == 'tmdb' &&
          (fields['overview'] == null ||
              library.metadata.selectedArtwork(media) == null)) {
        if (!allowOnline) {
          await _finish(media, owner, 'queued', phase: 1);
          return;
        }
        if (!_configured) {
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
    if (!_configured) {
      await _finish(
        media,
        owner,
        'waitingConfiguration',
        phase: 1,
        error: 'authRequired',
      );
      return;
    }
    if (selected?.provider == 'tmdb') {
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
    var job = await service.search(
      media,
      query: evidence.title,
      year: evidence.year,
      kind: queryKind,
    );
    if (!_valid(media, owner)) return;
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
    var match = await _match(job, evidence, service);
    if (!_valid(media, owner)) return;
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
      );
      if (!_valid(media, owner)) return;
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
      match = await _match(retry, evidence, service, nearYear: evidence.year);
      if (!_valid(media, owner)) return;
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
      // An ambiguous catalog title still needs a local video cover. Keep
      // candidates and awaitingSelection while supplying the artwork.
      await _fallbackCover(media, owner, pendingJob: job);
      if (!_valid(media, owner)) return;
      await _finish(
        media,
        owner,
        noResults ? 'unmatched' : 'awaitingSelection',
        phase: 1,
        job: job,
        error: noResults ? 'noResults' : 'ambiguousMatch',
      );
      return;
    }
    if ([MediaKind.episode, MediaKind.season].contains(evidence.kind)) {
      await service.children(job, match.ref);
      if (!_valid(media, owner)) return;
      final season = _candidates(job)
          .where((c) => c.ref.season == evidence.season)
          .firstOrNull;
      if (season == null) {
        await _finish(
          media,
          owner,
          'awaitingSelection',
          phase: 1,
          job: job,
          error: 'seasonUnclear',
        );
        return;
      }
      match = season;
      if (evidence.kind == MediaKind.episode) {
        await service.children(job, season.ref);
        if (!_valid(media, owner)) return;
        if (evidence.episodes.length != 1) {
          await _finish(
            media,
            owner,
            'awaitingSelection',
            phase: 1,
            job: job,
            error: 'multipleEpisodes',
          );
          return;
        }
        final episodes = _candidates(job);
        var number = evidence.episodes.single;
        final title = evidence.episodeTitle;
        if (title != null && episodes.isNotEmpty) {
          final names = <int, List<String>>{
            for (final c in episodes)
              if (c.ref.episode != null) c.ref.episode!: [c.title],
          };
          if (!service.language.startsWith('en')) {
            final english = await service.episodeTitles(season.ref);
            if (!_valid(media, owner)) return;
            english.forEach((e, t) => (names[e] ??= []).add(t));
          }
          number = episodeByTitle(title, number, names) ?? number;
        }
        match = episodes.where((c) => c.ref.episode == number).firstOrNull;
        if (match == null) {
          await _fallbackCover(media, owner);
          if (!_valid(media, owner)) return;
          await _finish(
            media,
            owner,
            'unmatched',
            phase: 1,
            job: job,
            error: 'episodeMissing',
          );
          return;
        }
      }
    }
    await service.confirm(job, match.ref, userConfirmed: false);
    await _images(media, owner);
    if (_valid(media, owner)) {
      await _finish(media, owner, 'completed', phase: 1, job: job);
    }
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
    if (allowOnline && _configured) {
      final job = await service.search(
        media,
        query: evidence.title,
        year: evidence.year,
        kind: MediaKind.series,
      );
      if (!_valid(media, owner)) return;
      final match = await _match(job, evidence, service);
      if (!_valid(media, owner)) return;
      if (match != null) {
        await service.attachExtraToSeries(job, match.ref);
        if (_valid(media, owner)) {
          await _finish(media, owner, 'skipped', phase: 1, error: 'extra');
        }
        return;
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
