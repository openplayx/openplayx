part of '../../media_detail_page.dart';

/// Television detail page, after tvOS: the artwork fills the screen, the
/// title, facts and a white focused play button sit at its lower left with
/// short credits at the right, and the seasons, episode stills and cast
/// follow below. Shares the controller, summary, resource resolution and
/// season selection with phone and desktop.
extension _TvMediaDetail on _MediaDetailPageState {
  Widget _tvDetail() {
    final colors = ShadTheme.of(context).colorScheme;
    final fields = _fields;
    final art =
        service.metadata.selectedArtwork(_id, type: 'backdrop') ??
        service.metadata.selectedArtwork(_id);
    final summary = _summary;
    final target = summary.target;
    final seasons = _c.seasons;
    final season = _c.selectedSeason(seasons);
    final episodes = _series ? _c.episodesOf(season) : <MediaItem>[];
    final versions = summary.versions;
    final overview = fields['overview']?.toString().trim() ?? '';
    final credits = _credits(summary);
    final versionLabel = _versionLabel2(summary);
    final screen = MediaQuery.sizeOf(context);
    final inset = MediaQuery.paddingOf(context).left;
    final edge = EdgeInsets.only(left: inset + 48, right: 48);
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
                                  constraints: const BoxConstraints(
                                    maxWidth: 580,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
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
                                      _metaLine(summary, fields, fontSize: 18),
                                      if (overview.isNotEmpty) ...[
                                        const SizedBox(height: 12),
                                        Text(
                                          overview,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 18,
                                            height: 1.45,
                                            color: colors.foreground.withValues(
                                              alpha: .8,
                                            ),
                                          ),
                                        ),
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
                                                : () => _playMedia(target),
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
                                                  : () => _playMedia(
                                                      target,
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
                                          if (service.space.enabled)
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
                                                  : _openSyncHistory,
                                              child: Icon(
                                                AppIcons.history,
                                                size: 24,
                                              ),
                                            ),
                                        ],
                                      ),
                                      if (summary.progressLabel(l) != null) ...[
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
                      SizedBox(
                        height: 300,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          clipBehavior: Clip.none,
                          padding: edge,
                          itemCount: episodes.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 24),
                          itemBuilder: (_, i) => _tvEpisode(episodes[i]),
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
                    if (!_series && versions.length > 1) ...[
                      const SizedBox(height: 28),
                      Padding(
                        padding: edge.add(const EdgeInsets.only(bottom: 14)),
                        child: Text(l.detailVersions, style: headline),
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
                                  Text(
                                    _versionLabel(version),
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: colors.mutedForeground,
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

  /// An episode still that lifts when focused, with its number, runtime,
  /// title and a line of overview under it.
  Widget _tvEpisode(MediaItem episode) {
    final colors = ShadTheme.of(context).colorScheme;
    final id = episode.id;
    final fields = service.metadata.fields(id);
    final title = (fields['title'] ?? episode.title).toString();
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
