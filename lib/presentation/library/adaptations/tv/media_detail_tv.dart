part of '../../media_detail_page.dart';

/// Television detail page, after tvOS: the artwork fills the screen, the
/// title, facts and a white focused play button sit at its lower left with
/// short credits at the right, and the seasons, episode stills, collection,
/// extras, cast and genres follow below. Files without catalog data keep this layout
/// and show what is known about the file. Shares the controller, summary, resource resolution and
/// season selection with phone and desktop.
extension _TvMediaDetail on _MediaDetailPageState {
  Widget _tvDetail() {
    final colors = ShadTheme.of(context).colorScheme;
    final fields = _fields;
    final file = _c.usesFileDetails;
    final art =
        service.metadata.selectedArtwork(_id, type: 'backdrop') ??
        (file
            ? service.metadata.selectedArtwork(_id, type: 'thumbnail')
            : null) ??
        service.metadata.selectedArtwork(_id);
    final summary = _summary;
    final target = summary.target;
    final seasons = _c.seasons;
    final season = _c.selectedSeason(seasons, resume: _series ? target : null);
    final episodes = _series ? _c.episodesOf(season) : <MediaItem>[];
    final versions = summary.versions;
    final collection = _series ? const <MediaItem>[] : _c.collection;
    final extras = _c.extras;
    final parts = _c.movieParts;
    final genres = {
      for (final g in fields['genres'] as List? ?? [])
        if (g is String && g.trim().isNotEmpty) g,
    };
    final overview = fields['overview']?.toString().trim() ?? '';
    final credits = _credits(summary);
    final versionLabel = _versionLabel2(summary);
    final screen = MediaQuery.sizeOf(context);
    final inset = MediaQuery.paddingOf(context).left;
    final edge = EdgeInsets.only(left: inset + 48, right: 48);
    final assistant = AssistantAction.maybeOf(context);
    final developer = AppAppearance.maybeOf(context)?.developerMode ?? false;
    const headline = TextStyle(fontSize: 24, fontWeight: FontWeight.w600);
    return PageContextScope(
      data: PageContextData(
        pageType: 'media_detail',
        title: _c.title,
        entity: {'media_id': _id, 'kind': fields['kind']},
      ),
      child: Scaffold(
        backgroundColor: colors.background,
        body: DefaultTextStyle.merge(
          style: TextStyle(color: colors.foreground),
          child: Stack(
            children: [
              if (art != null)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: screen.height,
                  child: _Hero(service: widget.artwork, art: art),
                ),
              // Readable text at the lower left, melting into the page.
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        colors.background.withValues(
                          alpha: _C.light(context) ? .7 : .8,
                        ),
                        colors.background.withValues(alpha: 0),
                      ],
                      stops: const [0, .65],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                top: screen.height * .45,
                height: screen.height * .55,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        colors.background.withValues(alpha: 0),
                        colors.background,
                      ],
                    ),
                  ),
                ),
              ),
              FocusTraversalGroup(
                child: ListView(
                  key: PageStorageKey('tv-detail-$_id'),
                  scrollCacheExtent: ScrollCacheExtent.pixels(screen.height),
                  padding: const EdgeInsets.only(top: 24, bottom: 56),
                  clipBehavior: Clip.none,
                  children: [
                    Padding(
                      padding: edge,
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: TvPageChrome(
                          child: TvAction(
                            key: const ValueKey('tv-detail-back'),
                            label: MaterialLocalizations.of(context)
                                .backButtonTooltip,
                            shape: const CircleBorder(),
                            padding: const EdgeInsets.all(10),
                            onPressed: () => Navigator.of(context).maybePop(),
                            child: const Icon(
                              Icons.chevron_left_rounded,
                              size: 28,
                            ),
                          ),
                        ),
                      ),
                    ),
                    // The header sits at the lower part of the first screen.
                    SizedBox(height: (screen.height * .26).clamp(80, 260)),
                    TvPageTop(
                      child: Padding(
                        padding: edge,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Align(
                                alignment: AlignmentDirectional.bottomStart,
                                child: ConstrainedBox(
                                  // Room for all buttons in one row; the
                                  // text beside the backdrop stays narrower.
                                  constraints: const BoxConstraints(
                                    maxWidth: 820,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (file)
                                        ..._tvFileFacts()
                                      else ...[
                                        ConstrainedBox(
                                          constraints: const BoxConstraints(
                                            maxWidth: 460,
                                          ),
                                          child: _heroTitle(
                                            _c.title,
                                            maxHeight: 120,
                                            fontSize: 56,
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        ConstrainedBox(
                                          constraints: const BoxConstraints(
                                            maxWidth: 580,
                                          ),
                                          child: _metaLine(
                                            summary,
                                            fields,
                                            fontSize: 18,
                                          ),
                                        ),
                                        if (overview.isNotEmpty) ...[
                                          const SizedBox(height: 12),
                                          ConstrainedBox(
                                            constraints: const BoxConstraints(
                                              maxWidth: 580,
                                            ),
                                            child: _TvOverview(
                                              title: _c.title,
                                              overview: overview,
                                            ),
                                          ),
                                        ],
                                      ],
                                      const SizedBox(height: 24),
                                      Wrap(
                                        spacing: 14,
                                        runSpacing: 12,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.center,
                                        children: [
                                          TvAction(
                                            key: const ValueKey(
                                              'tv-detail-play',
                                            ),
                                            primary: true,
                                            autofocus: _c.playable,
                                            shape: const StadiumBorder(),
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 26,
                                              vertical: 13,
                                            ),
                                            onPressed:
                                                !_c.playable ||
                                                    _busy ||
                                                    target == null
                                                ? null
                                                : () => _playSummary(summary),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                const Icon(
                                                  Icons.play_arrow_rounded,
                                                  size: 28,
                                                ),
                                                const SizedBox(width: 8),
                                                Text(
                                                  summary.playLabel(l),
                                                  style: const TextStyle(
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          if (summary.resumes &&
                                              target != null &&
                                              _c.playable)
                                            TvAction(
                                              key: const ValueKey(
                                                'tv-detail-play-from-beginning',
                                              ),
                                              label: l.detailPlayFromBeginning,
                                              primary: true,
                                              shape: const StadiumBorder(),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 22,
                                                    vertical: 14,
                                                  ),
                                              onPressed: _busy
                                                  ? null
                                                  : () => _playSummary(
                                                      summary,
                                                      startFromBeginning: true,
                                                    ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  const Icon(
                                                    LucideIcons.rotateCcw,
                                                    size: 22,
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Text(
                                                    l.detailPlayFromBeginning,
                                                    style: const TextStyle(
                                                      fontSize: 19,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          if (versionLabel != null)
                                            TvAction(
                                              key: const ValueKey(
                                                'tv-detail-versions',
                                              ),
                                              primary: true,
                                              shape: const StadiumBorder(),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 22,
                                                    vertical: 14,
                                                  ),
                                              onPressed: _busy
                                                  ? null
                                                  : _chooseAndPlay,
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  const Icon(
                                                    LucideIcons.layers,
                                                    size: 22,
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Text(
                                                    versionLabel,
                                                    style: const TextStyle(
                                                      fontSize: 19,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          TvAction(
                                            key: const ValueKey(
                                              'tv-detail-sync-history',
                                            ),
                                            label: l.syncHistory,
                                            primary: true,
                                            shape: const CircleBorder(),
                                            padding: const EdgeInsets.all(14),
                                            onPressed: _busy
                                                ? null
                                                : _openWatchRecord,
                                            child: Icon(
                                              AppIcons.history,
                                              size: 24,
                                            ),
                                          ),
                                          if (developer)
                                            TvAction(
                                              key: const ValueKey(
                                                'tv-detail-metadata',
                                              ),
                                              label: l.metadata,
                                              primary: true,
                                              shape: const CircleBorder(),
                                              padding: const EdgeInsets.all(14),
                                              onPressed: _openMetadata,
                                              child: const Icon(
                                                AppIcons.metadata,
                                                size: 24,
                                              ),
                                            ),
                                          if (assistant != null)
                                            // Below the page's context scope,
                                            // so the chat knows the title.
                                            Builder(
                                              builder: (context) => TvAction(
                                                key: const ValueKey(
                                                  'tv-detail-assistant',
                                                ),
                                                label: assistant.label,
                                                primary: true,
                                                shape: const CircleBorder(),
                                                padding: const EdgeInsets.all(
                                                  14,
                                                ),
                                                onPressed: () =>
                                                    assistant.open(context),
                                                child: const Icon(
                                                  AppIcons.assistant,
                                                  size: 24,
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                      if (!file &&
                                          summary.progressLabel(l) != null) ...[
                                        const SizedBox(height: 14),
                                        _progressLine(summary),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            if (credits.isNotEmpty) ...[
                              const SizedBox(width: 48),
                              ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxWidth: 360,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    for (final line in credits)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 6),
                                        child: Text(
                                          line,
                                          textAlign: TextAlign.end,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: colors.foreground.withValues(
                                              alpha: .62,
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                    if (_busy)
                      Padding(
                        padding: edge.add(const EdgeInsets.only(top: 16)),
                        child: Text(
                          l.loading,
                          key: const ValueKey('media-opening'),
                        ),
                      ),
                    if (!_c.playable)
                      Padding(
                        padding: edge.add(const EdgeInsets.only(top: 20)),
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: TvAction(
                            autofocus: true,
                            shape: const StadiumBorder(),
                            onPressed: () => Navigator.of(context).maybePop(),
                            child: Text(
                              MaterialLocalizations.of(context)
                                  .backButtonTooltip,
                            ),
                          ),
                        ),
                      ),
                    if (seasons.isNotEmpty) ...[
                      const SizedBox(height: 44),
                      Padding(
                        padding: edge,
                        child: Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            for (final s in seasons)
                              TvAction(
                                key: ValueKey('tv-season-${s.id}'),
                                selected: season?.id == s.id,
                                shape: const StadiumBorder(),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 10,
                                ),
                                onPressed: () => _c.selectSeason(s.id),
                                child: Text(
                                  l.seasonLabel(s.season ?? 0),
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                    if (episodes.isNotEmpty) ...[
                      SizedBox(height: seasons.isEmpty ? 48 : 24),
                      _TvEpisodes(
                        key: ValueKey('tv-episodes-${season?.id}'),
                        episodes: episodes,
                        resume: target,
                        edge: edge,
                        // Finishing an episode of it must not bring up the
                        // season of the next one under the viewer.
                        onEntered: season == null
                            ? null
                            : () => _c.selectSeason(season.id),
                        tile: (episode, node) =>
                            _tvEpisode(episode, focusNode: node),
                      ),
                    ],
                    if (collection.length > 1) ...[
                      const SizedBox(height: 28),
                      Padding(
                        padding: edge.add(const EdgeInsets.only(bottom: 18)),
                        child: Text(l.detailCollection, style: headline),
                      ),
                      _tvShelf(
                        key: const ValueKey('tv-detail-collection'),
                        height: 340,
                        edge: edge,
                        count: collection.length,
                        item: (i) => _tvPoster(collection[i]),
                      ),
                    ],
                    if (parts.isNotEmpty) ...[
                      const SizedBox(height: 28),
                      Padding(
                        padding: edge.add(const EdgeInsets.only(bottom: 18)),
                        child: Text(l.detailMovieParts, style: headline),
                      ),
                      _tvShelf(
                        key: const ValueKey('tv-detail-movie-parts'),
                        height: 260,
                        edge: edge,
                        count: parts.length,
                        item: (i) => _tvEpisode(
                          parts[i],
                          label: l.moviePartNumber(parts[i].episode ?? 1),
                        ),
                      ),
                    ],
                    if (extras.isNotEmpty) ...[
                      const SizedBox(height: 28),
                      Padding(
                        padding: edge.add(const EdgeInsets.only(bottom: 18)),
                        child: Text(l.detailExtras, style: headline),
                      ),
                      _tvShelf(
                        key: const ValueKey('tv-detail-extras'),
                        height: 260,
                        edge: edge,
                        count: extras.length,
                        item: (i) => _tvEpisode(
                          extras[i],
                          // Without catalog data the title is the file's name.
                          label: MediaDetailController.extraTitle(
                            (service.metadata.fields(extras[i].id)['title'] ??
                                    extras[i].title)
                                .toString(),
                          ),
                        ),
                      ),
                    ],
                    if ((fields['cast'] as List? ?? []).isNotEmpty) ...[
                      const SizedBox(height: 28),
                      Padding(
                        padding: edge.add(const EdgeInsets.only(bottom: 18)),
                        child: Text(l.detailCastAndCrew, style: headline),
                      ),
                      SizedBox(
                        height: 200,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          clipBehavior: Clip.none,
                          padding: edge,
                          children: [
                            for (final person
                                in (fields['cast'] as List)
                                    .whereType<Map<Object?, Object?>>()
                                    .take(20))
                              if (person['name'] is String)
                                Padding(
                                  padding: const EdgeInsets.only(right: 28),
                                  child: _tvPerson(person),
                                ),
                          ],
                        ),
                      ),
                    ],
                    if (genres.isNotEmpty) ...[
                      const SizedBox(height: 28),
                      Padding(
                        padding: edge.add(const EdgeInsets.only(bottom: 18)),
                        child: Text(l.detailGenres, style: headline),
                      ),
                      Padding(
                        padding: edge,
                        child: Wrap(
                          key: const ValueKey('tv-detail-genres'),
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            for (final genre in genres)
                              TvAction(
                                key: ValueKey('tv-genre-$genre'),
                                primary: true,
                                shape: const StadiumBorder(),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 10,
                                ),
                                onPressed: () => _openGenre(genre),
                                child: Text(
                                  genre,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                    if (file
                        ? versions.isNotEmpty
                        : !_series && versions.length > 1) ...[
                      const SizedBox(height: 28),
                      Padding(
                        padding: edge.add(const EdgeInsets.only(bottom: 14)),
                        child: Text(
                          file ? l.detailFiles : l.detailVersions,
                          style: headline,
                        ),
                      ),
                      for (final version in versions)
                        Padding(
                          padding: edge.add(const EdgeInsets.only(bottom: 12)),
                          child: Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: TvAction(
                              onPressed: _busy ? null : () => _play(version),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    version.name,
                                    style: const TextStyle(fontSize: 20),
                                  ),
                                  if (_versionLabel(version).isNotEmpty)
                                    // The focused row is filled with the
                                    // opposite color, so dim its own.
                                    Builder(
                                      builder: (context) => Text(
                                        _versionLabel(version),
                                        style: TextStyle(
                                          fontSize: 18,
                                          color: DefaultTextStyle.of(context)
                                              .style
                                              .color
                                              ?.withValues(alpha: .7),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// A row of tiles. Its viewport keeps the page's margins, so a tile the
  /// remote scrolls to never sits against the edge of the screen, where its
  /// raised state would be cut off; the others run on to the edge.
  Widget _tvShelf({
    Key? key,
    required double height,
    required EdgeInsets edge,
    required int count,
    required Widget Function(int) item,
  }) => Padding(
    padding: edge,
    child: SizedBox(
      height: height,
      child: ListView.separated(
        key: key,
        scrollDirection: Axis.horizontal,
        // Otherwise a list adds the margin of the screen once more.
        padding: EdgeInsets.zero,
        clipBehavior: Clip.none,
        itemCount: count,
        separatorBuilder: (_, _) => const SizedBox(width: 24),
        itemBuilder: (_, i) => item(i),
      ),
    ),
  );

  /// Title block of a file without catalog data.
  List<Widget> _tvFileFacts() {
    final progress = _c.latestProgress(_id);
    final secondary = TextStyle(fontSize: 18, color: _C.secondary(context));
    return [
      Text(l.detailVideoFile, style: secondary),
      const SizedBox(height: 10),
      // The list of files below has the whole name of an even longer one.
      Text(
        _c.title,
        key: const ValueKey('media-file-title'),
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          fontSize: 36,
          fontWeight: FontWeight.w700,
          height: 1.25,
        ),
      ),
      const SizedBox(height: 12),
      Text(l.detailNoCatalogInfo, style: secondary),
      if (progress != null && progress.duration > Duration.zero) ...[
        const SizedBox(height: 16),
        SizedBox(
          width: 420,
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(l.detailPlaybackProgress, style: secondary),
                  ),
                  Text(
                    '${_fileTime(progress.position)} / ${_fileTime(progress.duration)}',
                    style: secondary,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value:
                    (progress.position.inMilliseconds /
                            progress.duration.inMilliseconds)
                        .clamp(0.0, 1.0),
                minHeight: 4,
                borderRadius: BorderRadius.circular(2),
                color: _C.text(context),
                backgroundColor: _C.chip(context),
              ),
            ],
          ),
        ),
      ],
    ];
  }

  /// A film of the same collection. The one this page shows has a ring and
  /// is no target.
  Widget _tvPoster(MediaItem media) {
    final colors = ShadTheme.of(context).colorScheme;
    final id = media.id;
    final fields = service.metadata.fields(id);
    final title = (fields['title'] ?? media.title).toString();
    final poster = service.metadata.displayArtwork(id);
    final current = id == _id;
    final year =
        DateTime.tryParse('${fields['airDate'] ?? ''}')?.year ?? fields['year'];
    return SizedBox(
      width: 176,
      child: Semantics(
        selected: current,
        child: TvAction.lift(
          key: ValueKey('tv-collection-$id'),
          label: title,
          onPressed: current ? null : () => _openMedia(media),
          builder: (focused) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedContainer(
                duration: AppMotion.duration(context, AppMotion.feedback),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: focused
                      ? const [
                          BoxShadow(
                            color: Color(0x99000000),
                            blurRadius: 28,
                            offset: Offset(0, 14),
                          ),
                        ]
                      : const [],
                ),
                foregroundDecoration: focused || current
                    ? BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: colors.foreground.withValues(
                            alpha: current ? 1 : .35,
                          ),
                          width: current ? 3 : 1.5,
                        ),
                      )
                    : null,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: AspectRatio(
                    aspectRatio: 2 / 3,
                    child: poster == null
                        ? const _ArtPlaceholder()
                        : MetadataArtwork(
                            service: widget.artwork,
                            artwork: poster,
                            placeholder: const _ArtPlaceholder(),
                          ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: focused || current
                      ? FontWeight.w700
                      : FontWeight.w600,
                ),
              ),
              if (year != null)
                Text(
                  '$year',
                  maxLines: 1,
                  style: TextStyle(fontSize: 15, color: colors.mutedForeground),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// An episode still that lifts when focused, with its number, runtime,
  /// title and a line of overview under it. Extras pass their own [label].
  Widget _tvEpisode(MediaItem episode, {String? label, FocusNode? focusNode}) {
    final colors = ShadTheme.of(context).colorScheme;
    final id = episode.id;
    final fields = service.metadata.fields(id);
    final title = label ?? (fields['title'] ?? episode.title).toString();
    final still =
        service.metadata.selectedArtwork(id, type: 'thumbnail') ??
        service.metadata.displayArtwork(id);
    final checkpoint = _c.latestProgress(id);
    final progress =
        checkpoint != null &&
            !checkpoint.completed &&
            checkpoint.duration > Duration.zero
        ? checkpoint.position.inMilliseconds /
              checkpoint.duration.inMilliseconds
        : null;
    final overview = fields['overview']?.toString().trim() ?? '';
    return SizedBox(
      width: 300,
      child: TvAction.lift(
        key: ValueKey('tv-episode-$id'),
        focusNode: focusNode,
        label: title,
        onPressed: _busy || _c.versions(id).isEmpty
            ? null
            : () => _playMedia(id),
        builder: (focused) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: AppMotion.duration(context, AppMotion.feedback),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                boxShadow: focused
                    ? const [
                        BoxShadow(
                          color: Color(0x99000000),
                          blurRadius: 28,
                          offset: Offset(0, 14),
                        ),
                      ]
                    : const [],
              ),
              foregroundDecoration: focused
                  ? BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: colors.foreground.withValues(alpha: .35),
                        width: 1.5,
                      ),
                    )
                  : null,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (still != null)
                        MetadataArtwork(
                          service: widget.artwork,
                          artwork: still,
                          placeholder: const _ArtPlaceholder(),
                        )
                      else
                        const _ArtPlaceholder(),
                      if (checkpoint?.completed ?? false)
                        const Positioned(
                          top: 8,
                          right: 8,
                          child: _Badge(icon: Icons.check_rounded),
                        ),
                      if (progress != null && progress > 0)
                        Positioned(
                          left: 12,
                          right: 12,
                          bottom: 10,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(2),
                            child: LinearProgressIndicator(
                              value: progress.clamp(.02, 1),
                              minHeight: 4,
                              backgroundColor: const Color(0x55FFFFFF),
                              valueColor: const AlwaysStoppedAnimation(
                                Colors.white,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (_episodeCaption(episode.episode ?? 0, fields)
                case final String caption)
              Text(
                caption,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 15, color: colors.mutedForeground),
              ),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 19,
                fontWeight: focused ? FontWeight.w700 : FontWeight.w600,
              ),
            ),
            if (overview.isNotEmpty)
              Text(
                overview,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 15, color: colors.mutedForeground),
              ),
          ],
        ),
      ),
    );
  }

  /// A round portrait that lifts when focused, the name and role under it.
  Widget _tvPerson(Map<Object?, Object?> person) {
    final colors = ShadTheme.of(context).colorScheme;
    final name = person['name'] as String;
    final role = person['role'];
    return SizedBox(
      width: 130,
      child: TvAction.lift(
        label: name,
        onPressed: () => showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(name),
            content: Text(role is String ? role : ''),
            actions: [
              TvAction(
                autofocus: true,
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  MaterialLocalizations.of(context).closeButtonTooltip,
                ),
              ),
            ],
          ),
        ),
        builder: (focused) => Column(
          children: [
            AnimatedContainer(
              duration: AppMotion.duration(context, AppMotion.feedback),
              width: 116,
              height: 116,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: focused
                    ? Border.all(
                        color: colors.foreground.withValues(alpha: .5),
                        width: 2,
                      )
                    : null,
              ),
              child: ClipOval(
                child: PersonPortrait(
                  service: widget.artwork,
                  profile: person['profile'] is String
                      ? person['profile'] as String
                      : null,
                  placeholder: ColoredBox(
                    color: colors.card,
                    child: Center(
                      child: Text(
                        name.characters.first,
                        style: const TextStyle(fontSize: 40),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
            ),
            if (role is String)
              Text(
                role,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 14, color: colors.mutedForeground),
              ),
          ],
        ),
      ),
    );
  }
}

/// The episodes of a season, opened at the one to resume. A long season has
/// buttons above it for every ten episodes, as on phone and desktop: OK on one
/// moves the row, Down enters it there, and Up returns to the button of the
/// episode the viewer is at.
class _TvEpisodes extends StatefulWidget {
  const _TvEpisodes({
    super.key,
    required this.episodes,
    required this.resume,
    required this.edge,
    required this.tile,
    this.onEntered,
  });
  final List<MediaItem> episodes;

  /// The episode the play button starts; it may be in another season.
  final String? resume;
  final EdgeInsets edge;
  final Widget Function(MediaItem episode, FocusNode node) tile;
  final VoidCallback? onEntered;

  @override
  State<_TvEpisodes> createState() => _TvEpisodesState();
}

class _TvEpisodesState extends State<_TvEpisodes>
    with AutomaticKeepAliveClientMixin {
  static const _gap = 24.0, _stride = 300 + _gap;

  // The page's storage bucket holds the position of the page itself.
  late final _scroll = ScrollController(
    initialScrollOffset: _offsetOf(
      _index,
      MediaQuery.sizeOf(context).width - widget.edge.horizontal,
    ),
    keepScrollOffset: false,
  );
  final _segments = ScrollController(keepScrollOffset: false);
  final _row = FocusNode(
    debugLabel: 'TV episodes',
    canRequestFocus: false,
    skipTraversal: true,
  );
  final _episodeNodes = <String, FocusNode>{};
  final _segmentNodes = <int, FocusNode>{};

  /// The episode the viewer is at.
  late String? _current = widget.resume;

  int get _index => _indexOf(widget, _current);
  int get _segment => _index ~/ _M.episodeChunk;
  int get _segmentCount => (widget.episodes.length / _M.episodeChunk).ceil();

  static int _indexOf(_TvEpisodes row, String? id) =>
      math.max(0, row.episodes.indexWhere((e) => e.id == id));

  double _offsetOf(int index, double viewport) => math.min(
    index * _stride,
    math.max(0, widget.episodes.length * _stride - viewport),
  );

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _showSegment();
  }

  @override
  void didUpdateWidget(_TvEpisodes old) {
    super.didUpdateWidget(old);
    // Playback went on to another episode, or a scan added earlier ones.
    // Never moves the row away from a viewer who was choosing in it.
    if ((old.resume != widget.resume || _indexOf(old, _current) != _index) &&
        !_row.descendants.contains(FocusScope.of(context).focusedChild)) {
      if (old.resume != widget.resume) _current = widget.resume;
      _showCurrent();
      _showSegment();
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    _segments.dispose();
    _row.dispose();
    for (final node in [..._episodeNodes.values, ..._segmentNodes.values]) {
      node.dispose();
    }
    super.dispose();
  }

  /// Jumps, so the episodes in between are never built and load no images.
  void _showCurrent() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!mounted || !_scroll.hasClients) return;
    _scroll.jumpTo(_offsetOf(_index, _scroll.position.viewportDimension));
  });

  /// The buttons are about equally wide, so this keeps the current one in view.
  void _showSegment() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!mounted || !_segments.hasClients || _segmentCount < 2) return;
    _segments.jumpTo(
      _segments.position.maxScrollExtent * _segment / (_segmentCount - 1),
    );
  });

  void _episodeFocused(String id) {
    if (id == _current) return;
    final segment = _segment;
    _current = id;
    if (segment == _segment) return;
    setState(() {});
    _showSegment();
  }

  KeyEventResult _move(KeyEvent event, LogicalKeyboardKey key, FocusNode? to) {
    if (event is KeyUpEvent ||
        event.logicalKey != key ||
        to == null ||
        !(to.context?.mounted ?? false) ||
        !to.canRequestFocus) {
      return KeyEventResult.ignored;
    }
    to.requestFocus();
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final episodes = widget.episodes;
    return Focus(
      focusNode: _row,
      onFocusChange: (focused) {
        if (focused) widget.onEntered?.call();
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_segmentCount > 1) ...[
            Focus(
              canRequestFocus: false,
              skipTraversal: true,
              onKeyEvent: (_, event) => _move(
                event,
                LogicalKeyboardKey.arrowDown,
                _episodeNodes[episodes[_index].id],
              ),
              child: Padding(
                padding: widget.edge,
                child: SingleChildScrollView(
                  key: const ValueKey('tv-segments'),
                  controller: _segments,
                  scrollDirection: Axis.horizontal,
                  clipBehavior: Clip.none,
                  child: Row(
                    spacing: 12,
                    children: [
                      for (var i = 0; i < _segmentCount; i++)
                        TvAction(
                          key: ValueKey('tv-segment-$i'),
                          focusNode: _segmentNodes.putIfAbsent(
                            i,
                            FocusNode.new,
                          ),
                          selected: i == _segment,
                          shape: const StadiumBorder(),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          onPressed: () {
                            setState(
                              () => _current = episodes[i * _M.episodeChunk].id,
                            );
                            _showCurrent();
                          },
                          child: Text(
                            '${i * _M.episodeChunk + 1}-'
                            '${math.min((i + 1) * _M.episodeChunk, episodes.length)}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
          Focus(
            canRequestFocus: false,
            skipTraversal: true,
            onKeyEvent: (_, event) => _move(
              event,
              LogicalKeyboardKey.arrowUp,
              _segmentCount > 1 ? _segmentNodes[_segment] : null,
            ),
            child: Padding(
              padding: widget.edge,
              child: SizedBox(
                height: 300,
                child: ListView.builder(
                  key: const ValueKey('tv-detail-episodes'),
                  controller: _scroll,
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.zero,
                  clipBehavior: Clip.none,
                  // A fixed extent, so far episodes open without the others.
                  itemExtent: _stride,
                  itemCount: episodes.length,
                  itemBuilder: (_, i) {
                    final episode = episodes[i];
                    return Padding(
                      padding: const EdgeInsetsDirectional.only(end: _gap),
                      child: Focus(
                        canRequestFocus: false,
                        skipTraversal: true,
                        onFocusChange: (focused) {
                          if (focused) _episodeFocused(episode.id);
                        },
                        child: widget.tile(
                          episode,
                          _episodeNodes.putIfAbsent(episode.id, FocusNode.new),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Two lines of the overview. Only when that is not all of it, the remote can
/// stop here and OK opens the rest.
class _TvOverview extends StatelessWidget {
  const _TvOverview({required this.title, required this.overview});
  final String title, overview;

  static const _inset = 12.0;

  @override
  Widget build(BuildContext context) {
    final style = DefaultTextStyle.of(context).style.merge(
      TextStyle(
        fontSize: 18,
        height: 1.45,
        color: ShadTheme.of(context).colorScheme.foreground
            .withValues(alpha: .8),
      ),
    );
    final text = Text(
      overview,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: style,
    );
    return LayoutBuilder(
      builder: (context, box) {
        final painter = TextPainter(
          text: TextSpan(text: overview, style: style),
          maxLines: 2,
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
          locale: Localizations.maybeLocaleOf(context),
        )..layout(maxWidth: box.maxWidth);
        final truncated = painter.didExceedMaxLines;
        painter.dispose();
        if (!truncated) return text;
        // The text stays in line with the title above it.
        return Transform.translate(
          offset: Offset(
            Directionality.of(context) == TextDirection.rtl ? _inset : -_inset,
            0,
          ),
          child: TvAction(
            key: const ValueKey('tv-detail-overview'),
            quiet: true,
            focusScale: 1,
            padding: const EdgeInsets.symmetric(
              horizontal: _inset,
              vertical: 6,
            ),
            onPressed: () => showDialog<void>(
              context: context,
              builder: (_) =>
                  _TvOverviewDialog(title: title, overview: overview),
            ),
            child: text,
          ),
        );
      },
    );
  }
}

/// The whole overview: up and down scroll it, OK and Back close it.
class _TvOverviewDialog extends StatefulWidget {
  const _TvOverviewDialog({required this.title, required this.overview});
  final String title, overview;

  @override
  State<_TvOverviewDialog> createState() => _TvOverviewDialogState();
}

class _TvOverviewDialogState extends State<_TvOverviewDialog> {
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  KeyEventResult _key(FocusNode _, KeyEvent event) {
    final down = event.logicalKey == LogicalKeyboardKey.arrowDown;
    if (!down && event.logicalKey != LogicalKeyboardKey.arrowUp) {
      return KeyEventResult.ignored;
    }
    if (event is! KeyUpEvent && _scroll.hasClients) {
      final position = _scroll.position;
      final target = (position.pixels + (down ? 120 : -120)).clamp(
        position.minScrollExtent,
        position.maxScrollExtent,
      );
      final duration = AppMotion.duration(context, AppMotion.feedback);
      if (duration == Duration.zero) {
        position.jumpTo(target);
      } else {
        unawaited(
          position.animateTo(target, duration: duration, curve: Curves.easeOut),
        );
      }
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) => Focus(
    canRequestFocus: false,
    skipTraversal: true,
    onKeyEvent: _key,
    child: AlertDialog(
      key: const ValueKey('tv-overview-dialog'),
      title: Text(widget.title),
      content: SizedBox(
        width: 760,
        child: Scrollbar(
          controller: _scroll,
          thumbVisibility: true,
          child: SingleChildScrollView(
            controller: _scroll,
            padding: const EdgeInsetsDirectional.only(end: 20),
            child: Text(
              widget.overview,
              style: const TextStyle(fontSize: 22, height: 1.5),
            ),
          ),
        ),
      ),
      actions: [
        TvAction(
          autofocus: true,
          onPressed: () => Navigator.of(context).pop(),
          child: Text(MaterialLocalizations.of(context).closeButtonTooltip),
        ),
      ],
    ),
  );
}
