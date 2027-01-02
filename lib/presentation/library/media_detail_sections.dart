part of 'media_detail_page.dart';

/// The sections of the detail page: title block, facts, actions, episodes,
/// extras, collection, cast and genres.
extension _DetailSections on _MediaDetailPageState {
  DetailSummary get _summary => _c.summary(sourceName: _sourceName);

  /// The connection a version plays from, for the credits.
  String _sourceName(MediaVersion version) {
    final source = version.ref.instanceId;
    if (source == '@local') return l.localResource('');
    return widget.sources.configs
            .where((c) => c.id == source)
            .firstOrNull
            ?.displayName ??
        '';
  }

  /// The title logo in the UI language (or a language-neutral one), else
  /// an English logo, else the title set in large type. Logos with an
  /// opaque background box are skipped.
  Widget _heroTitle(
    String title, {
    required double maxHeight,
    required double fontSize,
    TextAlign align = TextAlign.start,
  }) {
    final logos = ArtworkService.orderedLogos(
      service.metadata.artworkCandidates(_id),
      l.localeName,
    );
    final text = Text(
      title,
      textAlign: align,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: _C.text(context),
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        height: 1.12,
        letterSpacing: -fontSize * .02,
        shadows: const [Shadow(color: Color(0x66000000), blurRadius: 12)],
      ),
    );
    if (logos.isEmpty) return Tooltip(message: title, child: text);
    return Tooltip(
      message: title,
      child: Semantics(
        label: title,
        image: true,
        child: ExcludeSemantics(
          child: TitleLogo(
            service: widget.artwork,
            logos: logos,
            maxHeight: maxHeight,
            alignment: align == TextAlign.center
                ? Alignment.bottomCenter
                : AlignmentDirectional.bottomStart,
            fallback: text,
          ),
        ),
      ),
    );
  }

  /// "剧集 · 悬疑 · 2025 · 2 季 · ★ 8.6".
  Widget _metaLine(
    DetailSummary summary,
    Map<String, dynamic> fields, {
    TextAlign align = TextAlign.start,
    double fontSize = 13.5,
  }) {
    final rating = MediaTileInfo.rating(fields);
    final certification = fields['certification']?.toString();
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: summary.meta(l).join(' · ')),
          if (certification != null && certification.isNotEmpty) ...[
            const TextSpan(text: '  '),
            WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: _Certification(certification),
            ),
          ],
          if (rating != null) TextSpan(text: '  ★ $rating'),
          if (summary.versionTag case final String tag)
            TextSpan(text: '  $tag'),
        ],
      ),
      textAlign: align,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: _C.secondary(context),
        fontSize: fontSize,
        fontWeight: FontWeight.w500,
        height: 1.35,
      ),
    );
  }

  void _playSummary(DetailSummary summary, {bool startFromBeginning = false}) {
    if (startFromBeginning && _c.movieParts.isNotEmpty) {
      unawaited(_playMedia(_id, startFromBeginning: true));
      return;
    }
    final target = summary.target;
    if (target != null) {
      final resume = startFromBeginning
          ? null
          : _c.moviePartResumeVersion(target);
      unawaited(
        resume == null
            ? _playMedia(target, startFromBeginning: startFromBeginning)
            : _play(resume),
      );
    }
  }

  /// The white primary button: 播放, 继续播放 or 继续播放 S1 · E3.
  Widget _playButton(
    DetailSummary summary, {
    required double height,
    required double fontSize,
    bool expand = false,
  }) => PillButton(
    key: const ValueKey('media-detail-play'),
    label: summary.playLabel(l),
    icon: Icons.play_arrow_rounded,
    height: height,
    fontSize: fontSize,
    expand: expand,
    onMedia: false,
    onPressed: !_c.playable || _busy || summary.target == null
        ? null
        : () => _playSummary(summary),
  );

  /// A short bar of the watched part and the time left.
  Widget _progressLine(DetailSummary summary) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      SizedBox(
        width: 92,
        height: 3,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: LinearProgressIndicator(
            value: (summary.fraction ?? 0).clamp(.02, 1),
            backgroundColor: _C.text(context).withValues(alpha: .25),
            valueColor: AlwaysStoppedAnimation(_C.text(context)),
          ),
        ),
      ),
      const SizedBox(width: 10),
      Text(
        summary.progressLabel(l)!,
        style: TextStyle(color: _C.secondary(context), fontSize: 12.5),
      ),
    ],
  );

  /// A version picker only appears when there is a real choice.
  String? _versionLabel2(DetailSummary summary) {
    if (summary.versions.length < 2) return null;
    final tag = summary.versionTag;
    return tag == null ? l.detailVersions : l.detailVersionTag(tag);
  }

  Future<void> _chooseAndPlay() async {
    final target = _summary.target;
    if (target == null) return;
    final versions = _c.versions(target);
    if (versions.length == 1) return _play(versions.first);
    final picked = await _chooseVersion(target);
    if (picked != null && mounted) await _play(picked);
  }

  /// Round secondary actions: versions, sync history and where it plays
  /// from. Watched is not toggled here; playback records it.
  List<
    ({
      Key key,
      IconData icon,
      String label,
      String? detail,
      VoidCallback? onPressed,
    })
  >
  _secondaryActions(DetailSummary summary, {bool includeVersion = true}) => [
    if (summary.resumes && summary.target != null && _c.playable)
      (
        key: const ValueKey('media-detail-play-from-beginning'),
        icon: LucideIcons.rotateCcw,
        label: l.detailPlayFromBeginning,
        detail: null,
        onPressed: _busy
            ? null
            : () => _playSummary(summary, startFromBeginning: true),
      ),
    if (includeVersion && _versionLabel2(summary) != null)
      (
        key: const ValueKey('media-detail-versions'),
        icon: LucideIcons.layers,
        label: l.detailVersions,
        detail:
            summary.versionTag ??
            (summary.versions.length > 1 ? '${summary.versions.length}' : null),
        onPressed: _busy ? null : _chooseAndPlay,
      ),
    (
      key: const ValueKey('media-detail-sync-history'),
      icon: AppIcons.history,
      label: l.syncHistory,
      detail: null,
      onPressed: _busy ? null : _openWatchRecord,
    ),
    if (summary.sources.isNotEmpty && includeVersion)
      (
        key: const ValueKey('media-detail-source'),
        icon: LucideIcons.folder,
        label: l.detailSource,
        detail: summary.sources.first,
        onPressed: null,
      ),
  ];

  /// 主演 / 导演 / 来源 lines.
  List<String> _credits(DetailSummary summary) => [
    if (summary.cast.isNotEmpty)
      '${l.detailStarring}  ${summary.cast.join(' · ')}',
    if (summary.directors.isNotEmpty)
      '${l.detailDirectors}  ${summary.directors.join(' · ')}',
    if (summary.sources.isNotEmpty)
      '${l.detailSource}  ${summary.sources.join(' · ')}',
  ];

  void _showOverview(String title, String overview) => showShadDialog<void>(
    context: context,
    builder: (c) => ShadDialog(
      title: Text(title),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560, maxHeight: 420),
        child: SingleChildScrollView(child: Text(overview)),
      ),
    ),
  );

  // -------------------------------------------------------------- sections

  List<Widget> _sections(Map<String, dynamic> fields, String title) {
    final sections = <Widget>[
      if (_series) ..._episodeSection(),
      ..._moviePartsSection(),
      if (!_series) ..._collectionSection(),
      ..._extrasSection(),
      ..._castSection(fields),
      ..._genreSection(fields),
    ];
    return [
      for (final (i, s) in sections.indexed) ...[
        if (i > 0) const SizedBox(height: _M.sectionGap),
        s,
      ],
    ];
  }

  Widget _header(Widget title, {List<Widget> trailing = const []}) => Padding(
    padding: const EdgeInsets.fromLTRB(_M.gutter, 0, _M.gutter, _M.headerGap),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          flex: 2,
          child: DefaultTextStyle.merge(
            style: _sectionTitle(context),
            child: title,
          ),
        ),
        if (trailing.isNotEmpty)
          Flexible(
            flex: 3,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(start: AppSpacing.sm),
              child: Row(mainAxisSize: MainAxisSize.min, children: trailing),
            ),
          ),
      ],
    ),
  );

  Widget _shelf({
    required double height,
    required int count,
    required double itemWidth,
    required double gap,
    required Widget Function(int) item,
    ScrollController? controller,
  }) => SizedBox(
    height: height,
    child: ListView.separated(
      controller: controller,
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: _M.gutter),
      clipBehavior: Clip.none,
      itemCount: count,
      separatorBuilder: (_, _) => SizedBox(width: gap),
      itemBuilder: (_, i) => SizedBox(width: itemWidth, child: item(i)),
    ),
  );

  /// Height of a caption block below a card, growing with text scaling.
  double _lines(double fontSize, int lines, {double height = 1.35}) =>
      MediaQuery.textScalerOf(context).scale(fontSize) * height * lines;

  List<Widget> _episodeSection() {
    final seasons = _c.seasons;
    final season = _c.selectedSeason(seasons);
    final episodes = _c.episodesOf(season);
    final label = season == null
        ? l.detailNoEpisodes
        : l.seasonLabel(season.season ?? 0);
    final seasonTitle = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
        if (seasons.length > 1) ...[
          const SizedBox(width: 4),
          Icon(LucideIcons.chevronDown, size: 18, color: _C.text(context)),
        ],
      ],
    );
    final header = _header(
      seasons.length > 1
          ? MenuAnchor(
              style: MenuStyle(
                backgroundColor: WidgetStatePropertyAll(
                  ShadTheme.of(context).colorScheme.popover,
                ),
                side: WidgetStatePropertyAll(
                  BorderSide(color: _C.border(context)),
                ),
                shape: const WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
              ),
              menuChildren: [
                for (final s in seasons)
                  MenuItemButton(
                    onPressed: () {
                      _update(() => _episodeChunk = 0);
                      if (_episodeScroll.hasClients) _episodeScroll.jumpTo(0);
                      _c.selectSeason(s.id);
                    },
                    leadingIcon: SizedBox(
                      width: 18,
                      child: s.id == season?.id
                          ? Icon(Icons.check, size: 16, color: _C.text(context))
                          : null,
                    ),
                    child: Text(
                      l.seasonLabel(s.season ?? 0),
                      style: TextStyle(color: _C.text(context), fontSize: 14),
                    ),
                  ),
              ],
              builder: (context, menu, _) => _Pressable(
                onPressed: () => menu.isOpen ? menu.close() : menu.open(),
                builder: (_) => seasonTitle,
              ),
            )
          : seasonTitle,
      trailing: [
        if (episodes.length > 3) ...[
          _GlassButton(
            width: 39,
            height: 31,
            tooltip: l.detailScrollStart,
            onPressed: () => _scrollEpisodes(0),
            child: Icon(
              LucideIcons.arrowLeftToLine,
              size: 17,
              color: _C.text(context),
            ),
          ),
          const SizedBox(width: 9),
          _GlassButton(
            width: 39,
            height: 31,
            tooltip: l.detailScrollEnd,
            onPressed: () => _scrollEpisodes(double.infinity),
            child: Icon(
              LucideIcons.arrowRightToLine,
              size: 17,
              color: _C.text(context),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
        ],
        if (episodes.isNotEmpty)
          Flexible(
            child: KeyedSubtree(
              key: const ValueKey('detail-view-all-episodes'),
              child: _Pressable(
                onPressed: () => _openEpisodeList(label, episodes),
                builder: (hover) => Text(
                  l.detailViewAllSeasonEpisodes(label, episodes.length),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: hover ? _C.text(context) : _C.secondary(context),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
    if (episodes.isEmpty) {
      return [_header(Text(l.detailNoEpisodes, style: _sectionTitle(context)))];
    }
    final chunks = (episodes.length / _M.episodeChunk).ceil();
    final stillHeight = _M.stillWidth * 9 / 16;
    return [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          header,
          _shelf(
            controller: _episodeScroll,
            height: stillHeight + 10 + _lines(12, 2) + _lines(13.5, 1) + 4,
            count: episodes.length,
            itemWidth: _M.stillWidth,
            gap: _M.stillGap,
            item: (i) => _episodeCard(episodes[i]),
          ),
          if (chunks > 1)
            Padding(
              padding: const EdgeInsets.fromLTRB(_M.gutter, 22, _M.gutter, 0),
              child: Wrap(
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.sm,
                children: [
                  for (var c = 0; c < chunks; c++)
                    _Chip(
                      label:
                          '${c * _M.episodeChunk + 1}-${((c + 1) * _M.episodeChunk).clamp(0, episodes.length)}',
                      selected: c == _episodeChunk.clamp(0, chunks - 1),
                      bold: true,
                      onPressed: () => _scrollEpisodes(
                        c * _M.episodeChunk * (_M.stillWidth + _M.stillGap),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    ];
  }

  List<Widget> _extrasSection() {
    final extras = _c.extras;
    if (extras.isEmpty) return const [];
    final stillHeight = _M.stillWidth * 9 / 16;
    return [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _header(Text(l.detailExtras)),
          _shelf(
            height: stillHeight + 10 + _lines(13.5, 1) + 2,
            count: extras.length,
            itemWidth: _M.stillWidth,
            gap: _M.stillGap,
            item: (i) => _episodeCard(
              extras[i],
              label:
                  service.metadata.fields(extras[i].id)['title'] as String? ??
                  MediaDetailController.extraTitle(extras[i].title),
            ),
          ),
        ],
      ),
    ];
  }

  List<Widget> _moviePartsSection() {
    final parts = _c.movieParts;
    if (parts.isEmpty) return const [];
    final stillHeight = _M.stillWidth * 9 / 16;
    return [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _header(Text(l.detailMovieParts)),
          _shelf(
            height: stillHeight + 10 + _lines(13.5, 1) + 2,
            count: parts.length,
            itemWidth: _M.stillWidth,
            gap: _M.stillGap,
            item: (i) => _episodeCard(
              parts[i],
              label: l.moviePartNumber(parts[i].episode ?? 1),
            ),
          ),
        ],
      ),
    ];
  }

  void _scrollEpisodes(double offset) {
    if (!_episodeScroll.hasClients) return;
    final position = _episodeScroll.position;
    _episodeScroll.animateTo(
      offset.clamp(0, position.maxScrollExtent),
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
    );
  }

  Widget _episodeCard(MediaItem episode, {String? label}) {
    final id = episode.id;
    final number = episode.episode ?? 0;
    final fields = service.metadata.fields(id);
    final title = label ?? (fields['title'] ?? episode.title).toString();
    final still =
        service.metadata.selectedArtwork(id, type: 'thumbnail') ??
        service.metadata.displayArtwork(id);
    final resources = _c.versions(id);
    // Progress of whichever version was played last.
    final checkpoint = _c.latestProgress(id);
    final progress =
        checkpoint != null &&
            !checkpoint.completed &&
            checkpoint.duration > Duration.zero
        ? checkpoint.position.inMilliseconds /
              checkpoint.duration.inMilliseconds
        : null;
    return _Pressable(
      onPressed: _busy || resources.isEmpty ? null : () => _playMedia(id),
      semanticLabel: title,
      builder: (hover) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Card(
            width: _M.stillWidth,
            aspectRatio: 16 / 9,
            highlighted: hover,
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
                    top: 6,
                    right: 6,
                    child: _Badge(icon: Icons.check_rounded),
                  ),
                if (progress != null && progress > 0)
                  Positioned(
                    left: 8,
                    right: 8,
                    bottom: 7,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(2),
                      child: LinearProgressIndicator(
                        value: progress.clamp(0.02, 1),
                        minHeight: 3,
                        backgroundColor: const Color(0x55FFFFFF),
                        valueColor: const AlwaysStoppedAnimation(
                          Glass.mediaForeground,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          if (_episodeCaption(number, fields) case final String caption)
            Text(
              caption,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: _C.muted(context),
                fontSize: 12,
                height: 1.35,
              ),
            ),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: hover ? _C.text(context) : _C.body(context),
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              height: 1.35,
            ),
          ),
          if (fields['overview'] case final String overview
              when overview.trim().isNotEmpty)
            Text(
              overview.trim(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: _C.muted(context),
                fontSize: 12,
                height: 1.35,
              ),
            ),
        ],
      ),
    );
  }

  /// "第 3 集 · 46 分钟".
  String? _episodeCaption(int number, Map<String, dynamic> fields) {
    final runtime = fields['runtime'];
    final parts = [
      if (number > 0) l.episodeLabel(number),
      if (runtime is int && runtime > 0) l.detailRuntime(runtime),
    ];
    return parts.isEmpty ? null : parts.join(' · ');
  }

  void _openEpisodeList(String label, List<MediaItem> episodes) {
    final header = '$label · ${l.detailEpisodeCount(episodes.length)}';
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'EpisodeListPage'),
        builder: (_) => AppPage(
          pageContext: PageContextData(
            pageType: 'episode_list',
            entity: {'media_id': _id},
            state: {'episodeCount': episodes.length},
          ),
          title: Text(header),
          body: ListView(
            key: PageStorageKey<String>('episode-list-$_id-$label'),
            padding: AppSpacing.page(context),
            children: [for (final e in episodes) _episodeRow(e)],
          ),
        ),
      ),
    );
  }

  Widget _episodeRow(MediaItem episode) {
    final id = episode.id;
    final number = episode.episode ?? 0;
    final still = service.metadata.displayArtwork(id);
    final playable = _c.versions(id).isNotEmpty;
    final checkpoint = _c.latestProgress(id);
    final overview = (service.metadata.fields(id)['overview'] ?? '').toString();
    final status = checkpoint?.completed == true
        ? l.watched
        : checkpoint != null && checkpoint.position > Duration.zero
        ? l.continueWatching
        : l.unwatched;
    final title = number > 0
        ? '${l.episodeLabel(number)}  ${episode.title}'
        : episode.title;
    return Builder(
      builder: (context) => ContentRow(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: SizedBox(
            width: 112,
            height: 63,
            child: ColoredBox(
              color: ShadTheme.of(context).colorScheme.muted,
              child: still == null
                  ? Center(child: Icon(AppIcons.playMedia))
                  : MetadataArtwork(
                      service: widget.artwork,
                      artwork: still,
                      width: 112,
                      height: 63,
                    ),
            ),
          ),
        ),
        title: Tooltip(
          message: title,
          child: Text(title, maxLines: 2, overflow: TextOverflow.ellipsis),
        ),
        subtitle: Text(
          overview.isEmpty ? status : '$status · $overview',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        onTap: !playable ? null : () => _playMedia(id),
      ),
    );
  }

  List<Widget> _collectionSection() {
    final members = _c.collection;
    if (members.length < 2) return const [];
    final posterHeight = _M.posterWidth * 1.5;
    return [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _header(Text(l.detailCollection)),
          _shelf(
            height: posterHeight + 9 + _lines(13.5, 1) + _lines(12.5, 1) + 2,
            count: members.length,
            itemWidth: _M.posterWidth,
            gap: _M.posterGap,
            item: (i) => _posterCard(members[i]),
          ),
        ],
      ),
    ];
  }

  Widget _posterCard(MediaItem media) {
    final id = media.id;
    final fields = service.metadata.fields(id);
    final title = (fields['title'] ?? media.title).toString();
    final poster = service.metadata.displayArtwork(id);
    final score = MediaTileInfo.rating(fields);
    final date = DateTime.tryParse('${fields['airDate'] ?? ''}');
    final current = id == _id;
    return _Pressable(
      onPressed: current ? null : () => _openMedia(media),
      semanticLabel: title,
      builder: (hover) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Card(
            width: _M.posterWidth,
            aspectRatio: 2 / 3,
            highlighted: hover || current,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (poster != null)
                  MetadataArtwork(
                    service: widget.artwork,
                    artwork: poster,
                    placeholder: const _ArtPlaceholder(),
                  )
                else
                  const _ArtPlaceholder(),
                if (score != null) ...[
                  const Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    height: 44,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0x00000000), Color(0x99000000)],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 7,
                    bottom: 4,
                    child: Text(
                      score,
                      style: const TextStyle(
                        color: Glass.mediaForeground,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        fontStyle: FontStyle.italic,
                        shadows: [
                          Shadow(color: Color(0x99000000), blurRadius: 4),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 9),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: _C.body(context),
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              height: 1.35,
            ),
          ),
          Text(
            date != null
                ? MaterialLocalizations.of(context).formatCompactDate(date)
                : '${fields['year'] ?? ''}',
            maxLines: 1,
            style: TextStyle(
              color: _C.muted(context),
              fontSize: 12.5,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _castSection(Map<String, dynamic> fields) {
    final directorProfiles = fields['directorProfiles'] is Map
        ? fields['directorProfiles'] as Map
        : const <Object?, Object?>{};
    final people = <({String name, String? role, String? photo})>[
      for (final d in (fields['directors'] as List? ?? []).take(2))
        if (d is String)
          (
            name: d,
            role: l.detailDirectors,
            photo: directorProfiles[d] as String?,
          ),
      for (final c in (fields['cast'] as List? ?? []).take(30))
        if (c is Map && c['name'] is String)
          (
            name: c['name'] as String,
            role: c['role'] as String?,
            photo: c['profile'] as String?,
          ),
    ];
    if (people.isEmpty) return const [];
    return [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _header(Text(l.detailCastAndCrew)),
          _shelf(
            height:
                _M.avatar +
                10 +
                _lines(13.5, 1) +
                _lines(12, 2, height: 1.25) +
                2,
            count: people.length,
            itemWidth: _M.avatar,
            gap: _M.avatarGap,
            item: (i) => _person(people[i]),
          ),
        ],
      ),
    ];
  }

  Widget _person(({String name, String? role, String? photo}) person) {
    final initials = person.name.trim().isEmpty
        ? '?'
        : person.name.trim().characters.first.toUpperCase();
    final fallback = ColoredBox(
      color: _C.chip(context),
      child: Center(
        child: Text(
          initials,
          style: TextStyle(
            color: _C.secondary(context),
            fontSize: 28,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
    return Semantics(
      label: [person.name, if (person.role != null) person.role].join(', '),
      excludeSemantics: true,
      child: Column(
        children: [
          ClipOval(
            child: SizedBox.square(
              dimension: _M.avatar,
              child: PersonPortrait(
                service: widget.artwork,
                profile: person.photo,
                placeholder: fallback,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            person.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _C.body(context),
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              height: 1.35,
            ),
          ),
          if (person.role != null && person.role!.isNotEmpty)
            Text(
              person.role!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _C.muted(context),
                fontSize: 12,
                height: 1.25,
              ),
            ),
        ],
      ),
    );
  }

  List<Widget> _genreSection(Map<String, dynamic> fields) {
    final genres = [
      for (final g in fields['genres'] as List? ?? [])
        if (g is String && g.isNotEmpty) g,
    ];
    if (genres.isEmpty) return const [];
    return [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _header(Text(l.detailGenres)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: _M.gutter),
            child: Wrap(
              spacing: 11.5,
              runSpacing: AppSpacing.sm,
              children: [
                for (final g in genres)
                  _Chip(
                    key: ValueKey('detail-genre-$g'),
                    label: g,
                    onPressed: () => _openGenre(g),
                  ),
              ],
            ),
          ),
        ],
      ),
    ];
  }
}
