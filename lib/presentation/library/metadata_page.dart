import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';

import '../../capabilities/metadata/tmdb_credentials.dart';

import 'package:shadcn_ui/shadcn_ui.dart';

import '../../core/capabilities/metadata_capability.dart';
import '../../core/capabilities/source_capability.dart';
import '../../data/analytics/analytics_service.dart';
import '../../data/analytics/failure_reason.dart';
import '../../capabilities/sources/source_manager.dart';
import '../../capabilities/metadata/providers/bangumi_metadata_plugin.dart';
import '../../capabilities/metadata/providers/tmdb_metadata_plugin.dart';
import '../../capabilities/artwork/artwork_service.dart';
import '../../capabilities/library/library_service.dart';
import '../../capabilities/metadata/metadata_service.dart';
import '../shared/adaptive/app_experience.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/feedback/app_feedback.dart';
import '../shared/components/forms/text_context_menu.dart';
import '../shared/components/media/content_row.dart';
import 'metadata_artwork.dart';
import '../../l10n/l10n.dart';

class MetadataPage extends StatefulWidget {
  const MetadataPage({
    super.key,
    required this.library,
    required this.sources,
    required this.media,
    this.service,
  });
  final LibraryService library;
  final SourceManager sources;
  final String media;
  final MetadataService? service;

  @override
  State<MetadataPage> createState() => _MetadataPageState();
}

class _MetadataPageState extends State<MetadataPage> {
  AppLocalizations get l => AppLocalizations.of(context);
  StreamSubscription<void>? _libraryChanges;
  late MetadataService _service;
  late ArtworkService _artwork;
  final _query = TextEditingController(),
      _year = TextEditingController(),
      _providerId = TextEditingController();
  MediaKind _kind = MediaKind.movie;
  String _provider = 'tmdb';
  bool _busy = false, _tmdbConfigured = false;
  bool get _providerReady => _provider == 'bangumi' || _tmdbConfigured;
  String? _error;
  String? _job;
  int _artworkLimit = 12;
  @override
  void initState() {
    super.initState();
    _service =
        widget.service ?? MetadataService(widget.library, widget.sources);
    _artwork = ArtworkService(
      widget.sources,
      retainedArtwork: () => widget.library.metadata.retainedArtwork,
      retainedLibraryPath: widget.library.databasePath,
    );
    final evidence = _service.evidence(widget.media);
    _query.text = evidence.title;
    _year.text = evidence.year?.toString() ?? '';
    _kind = evidence.kind == MediaKind.movie
        ? MediaKind.movie
        : MediaKind.series;
    if (_service.repository.association(widget.media)?.provider == 'bangumi') {
      _provider = 'bangumi';
    }
    _job = _service.repository.latestJob(widget.media)?['id'] as String?;
    _libraryChanges = widget.library.changes.listen((_) {
      if (mounted) {
        setState(() {
          if (!_busy) {
            _job =
                _service.repository.latestJob(widget.media)?['id'] as String?;
          }
        });
      }
    });
    if (widget.service == null) {
      unawaited(_initialize());
    } else {
      _tmdbConfigured = true;
    }
  }

  Future<void> _initialize() async {
    try {
      if (!_service.registry.contains('bangumi')) {
        final transport = BangumiTransport();
        _service.registry.register(
          'bangumi',
          BangumiMetadataPlugin(transport.request, onDispose: transport.close),
        );
      }
      final config = TmdbConfig.fromSettings(widget.library.metadata.setting);
      if (!mounted) return;
      if (config.configured) {
        final transport = config.usePlatform
            ? TmdbTransport.platform()
            : TmdbTransport(config.token);
        _service.registry.register(
          'tmdb',
          TmdbMetadataPlugin(transport.get, onDispose: transport.close),
        );
        setState(() => _tmdbConfigured = true);
      }
    } catch (_) {
      if (mounted) setState(() => _error = 'authRequired');
    }
  }

  @override
  void dispose() {
    unawaited(_libraryChanges?.cancel());
    _service.cancelActive();
    if (widget.service == null) unawaited(_service.dispose());
    _artwork.dispose();
    _query.dispose();
    _year.dispose();
    _providerId.dispose();
    super.dispose();
  }

  String _message(String? code) => switch (code) {
    'authRequired' || 'unsupported' => l.metadataAuth,
    'networkUnavailable' || 'timeout' => l.metadataOffline,
    'permissionDenied' => l.metadataPermission,
    'rateLimited' => l.metadataRateLimited,
    'conflict' || 'cancelled' => l.metadataStale,
    'identityConflict' => l.metadataConflict,
    _ => l.metadataFailed,
  };
  String _status(String? stage) => switch (stage) {
    'completed' => l.metadataCompleted,
    'unmatched' => l.metadataUnmatched,
    'awaitingSelection' => l.metadataAwaiting,
    'failed' => l.metadataFailed,
    'cancelled' => l.metadataCancelled,
    'queued' ||
    'collecting' ||
    'fetching' ||
    'searching' ||
    'applying' => l.metadataBusy,
    _ => l.metadataNotStarted,
  };
  Future<void> _run(Future<void> Function() operation) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await operation();
    } catch (error) {
      if (mounted) {
        setState(
          () => _error = error is PluginException
              ? error.code
              : 'invalidMetadata',
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
          _job = _service.repository.latestJob(widget.media)?['id'] as String?;
        });
      }
    }
  }

  Future<void> _confirm(MetadataRecord candidate, int index) async {
    final current = _service.repository.fields(widget.media);
    final yes = await showShadDialog<bool>(
      context: context,
      builder: (c) => ShadDialog(
        title: Text(l.metadataConfirm),
        actions: [
          ShadButton.ghost(
            onPressed: () => Navigator.pop(c),
            child: Text(l.cancel),
          ),
          ShadButton(
            autofocus: AppExperience.isTelevision(c),
            onPressed: () => Navigator.pop(c, true),
            child: Text(l.metadataConfirm),
          ),
        ],
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520, maxHeight: 400),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${current['title'] ?? ''} → ${candidate.title}'),
                Text(
                  '${candidate.ref.provider} · ${candidate.ref.kind.name} · ${candidate.ref.id}',
                ),
                if (candidate.fields['year'] != null)
                  Text('${candidate.fields['year']}'),
                if (candidate.fields['overview'] != null)
                  Text(candidate.fields['overview'] as String),
                const SizedBox(height: 16),
                Text(l.metadataKeepLocks),
              ],
            ),
          ),
        ),
      ),
    );
    if (yes != true || !mounted) return;
    await _run(() async {
      if (candidate.ref.provider.startsWith('nfo:')) {
        await _service.chooseLocal(_job!, index);
      } else {
        await _service.confirm(_job!, candidate.ref);
      }
    });
  }

  Future<String> _reportSearch(Future<String> Function() search) async {
    final timer = Stopwatch()..start();
    Object? failure;
    int? found;
    try {
      final job = await search();
      found = (jsonDecode(
        _service.repository.job(job)['candidates'] as String,
      ) as List).length;
      return job;
    } catch (error) {
      failure = error;
      rethrow;
    } finally {
      unawaited(
        AnalyticsService.instance.capture('metadata_search_completed', {
          ...taskOutcome(failure),
          'duration_ms': timer.elapsedMilliseconds,
          'item_count': ?found,
        }),
      );
    }
  }

  Future<void> _edit(String field, String label) async {
    final repository = _service.repository;
    final revision = repository.revision(widget.media);
    var text = '${repository.fields(widget.media)[field] ?? ''}';
    final value = await showShadDialog<String>(
      context: context,
      builder: (c) => ShadDialog(
        title: Text(label),
        actions: [
          ShadButton.ghost(
            onPressed: () => Navigator.pop(c),
            child: Text(l.cancel),
          ),
          ShadButton(
            onPressed: () => Navigator.pop(c, text),
            child: Text(l.save),
          ),
        ],
        child: ShadInput(
          contextMenuBuilder: buildTextContextMenu,
          initialValue: text,
          maxLines: field == 'overview' ? 6 : 1,
          onChanged: (v) => text = v,
        ),
      ),
    );
    if (value == null || !mounted) return;
    await _run(() async {
      final dynamic parsed = field == 'year' ? int.tryParse(value) : value;
      if (field == 'year' && parsed == null) {
        throw PluginException('invalidInput', appStrings.errInvalidYear);
      }
      await _service.overrideField(
        widget.media,
        field,
        parsed,
        expectedRevision: revision,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final repo = _service.repository;
    final fields = repo.fields(widget.media);
    final sources = repo.provenance(widget.media);
    final locks = repo.lockedFields(widget.media);
    final job = _job == null ? null : repo.job(_job!);
    final candidates = job?['stage'] == 'awaitingSelection'
        ? (jsonDecode(job!['candidates'] as String) as List)
              .map((e) => MetadataRecord.fromJson(e as Map<String, dynamic>))
              .toList()
        : <MetadataRecord>[];
    final selected = repo.association(widget.media);
    final evidence = _service.evidence(widget.media);
    final target = evidence.kind;
    final poster = repo.selectedArtwork(widget.media);
    final backdrop = repo.selectedArtwork(widget.media, type: 'backdrop');
    final artworkCandidates = repo.artworkCandidates(widget.media);
    return AppPage(
      pageContext: PageContextData(
        pageType: 'metadata_editor',
        entity: {'media_id': widget.media},
      ),
      title: Text(l.metadata),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (backdrop != null) ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: SizedBox(
                      height: 160,
                      width: double.infinity,
                      child: MetadataArtwork(
                        service: _artwork,
                        artwork: backdrop,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (poster != null) ...[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: MetadataArtwork(
                          service: _artwork,
                          artwork: poster,
                          width: 110,
                          height: 165,
                        ),
                      ),
                      const SizedBox(width: 16),
                    ],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            fields['title'] as String? ?? evidence.title,
                            style: ShadTheme.of(context).textTheme.h3,
                          ),
                          Text(
                            _status(
                              selected == null && job?['stage'] == 'completed'
                                  ? null
                                  : job?['stage'] as String? ??
                                        (selected != null ? 'completed' : null),
                            ),
                          ),
                          if (selected != null)
                            Text(
                              '${selected.provider} · ${selected.kind.name} · ${selected.id}',
                            ),
                          if (evidence.evidence.isNotEmpty)
                            Text(evidence.evidence.join(' · ')),
                          if (fields['overview'] is String)
                            Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(
                                fields['overview'] as String,
                                maxLines: 4,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (_busy) const ShadProgress(),
                if (_busy)
                  ShadButton.ghost(
                    onPressed: _service.cancelActive,
                    child: Text(l.cancel),
                  ),
                if (_error != null || job?['error_code'] == 'identityConflict')
                  AppAlert.error(title: _message(_error ?? 'identityConflict')),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ShadButton.outline(
                      enabled: !_busy,
                      onPressed: () =>
                          _run(() => _service.importSidecars(widget.media)),
                      child: Text(l.metadataImport),
                    ),
                    ShadButton.outline(
                      enabled: !_busy && selected != null,
                      onPressed: () =>
                          _run(() => _service.refresh(widget.media)),
                      child: Text(l.metadataRefresh),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  l.metadataIdentify,
                  style: ShadTheme.of(context).textTheme.h4,
                ),
                Text(l.metadataPrivacy),
                // The token is managed only in Settings → TMDB.
                if (_provider == 'tmdb' && !_tmdbConfigured)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: AppAlert(
                      kind: FeedbackKind.warning,
                      title: l.metadataTokenMissing,
                      description: l.metadataConfigureInSettings,
                    ),
                  ),
                const SizedBox(height: 12),
                ShadInput(
                  contextMenuBuilder: buildTextContextMenu,
                  controller: _query,
                  placeholder: Text(l.metadataQuery),
                  enabled: !_busy,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    SizedBox(
                      width: 150,
                      child: ShadInput(
                        contextMenuBuilder: buildTextContextMenu,
                        controller: _year,
                        placeholder: Text(l.metadataYear),
                        enabled: !_busy,
                      ),
                    ),
                    SizedBox(
                      width: 180,
                      child: ShadInput(
                        contextMenuBuilder: buildTextContextMenu,
                        controller: _providerId,
                        placeholder: Text(l.metadataProviderId),
                        enabled: !_busy,
                      ),
                    ),
                    ShadSelect<String>(
                      key: const ValueKey('metadata-provider-select'),
                      initialValue: _provider,
                      enabled: !_busy,
                      options: const [
                        ShadOption(value: 'tmdb', child: Text('TMDB')),
                        ShadOption(value: 'bangumi', child: Text('Bangumi')),
                      ],
                      selectedOptionBuilder: (_, v) =>
                          Text(v == 'bangumi' ? 'Bangumi' : 'TMDB'),
                      onChanged: (v) {
                        if (v != null) setState(() => _provider = v);
                      },
                    ),
                    ShadSelect<MediaKind>(
                      initialValue: _kind,
                      enabled: !_busy,
                      options: [
                        ShadOption(
                          value: MediaKind.movie,
                          child: Text(l.movie),
                        ),
                        ShadOption(
                          value: MediaKind.series,
                          child: Text(l.series),
                        ),
                      ],
                      selectedOptionBuilder: (_, v) =>
                          Text(v == MediaKind.movie ? l.movie : l.series),
                      onChanged: (v) {
                        if (v != null) setState(() => _kind = v);
                      },
                    ),
                    ShadButton(
                      enabled: !_busy && _providerReady,
                      onPressed: () => _run(() async {
                        if (_year.text.isNotEmpty &&
                            int.tryParse(_year.text) == null) {
                          throw PluginException(
                            'invalidInput',
                            appStrings.errInvalidYear,
                          );
                        }
                        _job = await _reportSearch(
                          () => _service.search(
                            widget.media,
                            query: _query.text,
                            year: int.tryParse(_year.text),
                            kind: _kind,
                            provider: _provider,
                            providerId: _providerId.text.trim().isEmpty
                                ? null
                                : _providerId.text.trim(),
                          ),
                        );
                      }),
                      child: Text(l.metadataSearch),
                    ),
                  ],
                ),
                if (candidates.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(
                    l.metadataCandidates,
                    style: ShadTheme.of(context).textTheme.h4,
                  ),
                  for (var i = 0; i < candidates.length; i++)
                    ShadCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (candidates[i].artwork.isNotEmpty)
                            Align(
                              alignment: Alignment.centerLeft,
                              child: MetadataArtwork(
                                service: _artwork,
                                artwork: candidates[i].artwork.first,
                                width: 90,
                                height: 135,
                              ),
                            ),
                          Text(
                            '${candidates[i].title} · ${candidates[i].fields['year'] ?? ''}',
                          ),
                          Text(
                            '${candidates[i].ref.provider} · ${candidates[i].ref.id} · ${candidates[i].ref.kind.name}',
                          ),
                          if (candidates[i].fields['overview'] != null)
                            Text(
                              candidates[i].fields['overview'] as String,
                              maxLines: 4,
                              overflow: TextOverflow.ellipsis,
                            ),
                          Wrap(
                            spacing: 8,
                            children: [
                              if (!MetadataService.onlineProviders.contains(
                                    candidates[i].ref.provider,
                                  ) ||
                                  ![
                                    MediaKind.episode,
                                    MediaKind.season,
                                  ].contains(target) ||
                                  candidates[i].ref.kind == target)
                                ShadButton.outline(
                                  enabled: !_busy,
                                  onPressed: () => _confirm(candidates[i], i),
                                  child: Text(l.metadataConfirm),
                                ),
                              if (MetadataService.onlineProviders.contains(
                                    candidates[i].ref.provider,
                                  ) &&
                                  [
                                    MediaKind.series,
                                    MediaKind.season,
                                  ].contains(candidates[i].ref.kind))
                                ShadButton.ghost(
                                  enabled: !_busy,
                                  onPressed: () => _run(
                                    () => _service.children(
                                      _job!,
                                      candidates[i].ref,
                                    ),
                                  ),
                                  child: Text(l.metadataChooseChildren),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ShadButton.ghost(
                    enabled: !_busy,
                    onPressed: () => setState(() => _service.cancel(_job!)),
                    child: Text(l.cancel),
                  ),
                ],
                const SizedBox(height: 24),
                Text(l.metadataEdit, style: ShadTheme.of(context).textTheme.h4),
                for (final entry in {
                  'title': l.correctTitle,
                  'originalTitle': l.metadataOriginalTitle,
                  'year': l.metadataYear,
                  'overview': l.metadataOverview,
                }.entries)
                  ContentRow(
                    title: Text(entry.value),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${fields[entry.key] ?? '—'}'),
                        Text(
                          '${sources[entry.key]?['source'] ?? l.metadataFilename}${locks.contains(entry.key) ? ' 🔒' : ''}${sources[entry.key]?['missing'] == true ? ' · ${l.metadataMissingSource}' : ''}',
                        ),
                      ],
                    ),
                    onTap: _busy ? null : () => _edit(entry.key, entry.value),
                    trailing: locks.contains(entry.key)
                        ? ShadButton.ghost(
                            enabled: !_busy,
                            onPressed: () => _run(
                              () => _service.restoreField(
                                widget.media,
                                entry.key,
                              ),
                            ),
                            child: Text(l.metadataRestore),
                          )
                        : null,
                  ),
                if (fields['genres'] is List)
                  Text((fields['genres'] as List).join(' · ')),
                if (fields['directors'] is List)
                  Text((fields['directors'] as List).join(' · ')),
                if (fields['cast'] is List)
                  Text(
                    (fields['cast'] as List)
                        .map((a) => '${a['name']} (${a['role'] ?? ''})')
                        .join(' · '),
                  ),
                if (fields['ratings'] is Map)
                  Text(
                    (fields['ratings'] as Map).entries
                        .map(
                          (e) =>
                              '${e.key}: ${e.value['value']}/${e.value['max']}',
                        )
                        .join(' · '),
                  ),
                const SizedBox(height: 24),
                Text(
                  l.metadataArtwork,
                  style: ShadTheme.of(context).textTheme.h4,
                ),
                if (repo.artworkLocked(widget.media))
                  Text(l.metadataArtworkLocked),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final artwork in artworkCandidates.take(_artworkLimit))
                      SizedBox(
                        width: artwork.type == 'poster' ? 150 : 240,
                        child: Column(
                          children: [
                            MetadataArtwork(
                              service: _artwork,
                              artwork: artwork,
                              width: artwork.type == 'poster' ? 150 : 240,
                              height: artwork.type == 'poster' ? 225 : 135,
                            ),
                            Text(
                              '${artwork.type} · ${artwork.language ?? 'und'}',
                            ),
                            ShadButton.outline(
                              enabled: !_busy,
                              onPressed: () => _run(
                                () => _service.selectArtwork(
                                  widget.media,
                                  artwork,
                                ),
                              ),
                              child: Text(
                                repo
                                            .selectedArtwork(
                                              widget.media,
                                              type: artwork.type,
                                            )
                                            ?.id ==
                                        artwork.id
                                    ? l.metadataCompleted
                                    : l.metadataConfirm,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                if (artworkCandidates.length > _artworkLimit)
                  ShadButton.ghost(
                    onPressed: () => setState(() => _artworkLimit += 12),
                    child: Text(l.loadMore),
                  ),
                Wrap(
                  spacing: 8,
                  children: [
                    if (['poster', 'backdrop', 'thumbnail'].any(
                      (type) => repo.artworkLocked(widget.media, type: type),
                    ))
                      ShadButton.ghost(
                        enabled: !_busy,
                        onPressed: () =>
                            _run(() => _service.unlockArtwork(widget.media)),
                        child: Text(l.metadataRestore),
                      ),
                    ShadButton.ghost(
                      enabled: !_busy,
                      onPressed: () => _run(_artwork.clear),
                      child: Text(l.metadataClearCache),
                    ),
                    ShadButton.ghost(
                      enabled: !_busy,
                      onPressed: () async {
                        final expectedRevision = repo.revision(widget.media);
                        final yes = await showShadDialog<bool>(
                          context: context,
                          builder: (c) => ShadDialog(
                            title: Text(l.metadataReset),
                            actions: [
                              ShadButton.ghost(
                                onPressed: () => Navigator.pop(c),
                                child: Text(l.cancel),
                              ),
                              ShadButton(
                                onPressed: () => Navigator.pop(c, true),
                                child: Text(l.metadataReset),
                              ),
                            ],
                            child: Text(l.metadataResetDescription),
                          ),
                        );
                        if (yes == true && mounted) {
                          await _run(
                            () => _service.reset(
                              widget.media,
                              expectedRevision: expectedRevision,
                            ),
                          );
                        }
                      },
                      child: Text(l.metadataReset),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
