part of 'player_page.dart';

/// Chapters of the media and episodes around it. Both are chosen, by name or
/// by a button of their own; a jump by time never becomes one of them.
extension _PlayerNavigation on PlayerPageState {
  ChapterList get _chapters => _player.chapters;
  EpisodeQueue get _episodes => _player.episodes;

  String _chapterName(int index) =>
      _chapters.items[index].name ?? l.plChapterNumber(index + 1);

  /// Name of the chapter at [position], null outside them.
  String? _chapterAt(Duration position) =>
      switch (_chapters.indexAt(position)) {
        final index? => _chapterName(index),
        null => null,
      };

  void _openChapter(MediaChapter? chapter) {
    if (chapter == null || !_seekable) return;
    _tools.onIntent?.call(
      PlaybackIntentKind.chapterJump,
      target: chapter.start,
    );
    unawaited(
      _seekAbsolute(
        chapter.start,
        label: _chapterName(_chapters.items.indexOf(chapter)),
      ),
    );
  }

  String _episodeLabel(QueueEpisode episode) {
    final number = episode.season == null
        ? l.episodeLabel(episode.episode)
        : l.seasonEpisodeShort(episode.season!, episode.episode);
    return [number, ?episode.title].join(' · ');
  }

  /// Whether another episode may be asked for now.
  bool get _canSwitch => _enabled && _switching == null;

  /// Opens [episode] in place of the playing one, which plays on until the
  /// new one is there. One request at a time: until it is done, more of them
  /// are the same press again.
  Future<void> _openEpisode(
    QueueEpisode? episode,
    PlaybackIntentKind kind,
  ) async {
    if (episode == null || !_canSwitch) return;
    final request = _switching = Object();
    final media = _player.mediaEpoch;
    bool wanted() =>
        mounted &&
        !_closing &&
        !_busy &&
        identical(_switching, request) &&
        media == _player.mediaEpoch;
    var failed = false;
    _cancelSeek();
    _tools.onIntent?.call(kind);
    _update(() {});
    _flash(
      AppIcons.playlist,
      _episodeLabel(episode),
      detail: l.loading,
      hold: null,
    );
    try {
      final next = await _selectMedia(
        episode.ref,
        episode.name,
        wanted: wanted,
      );
      if (next == null) return;
      // The automatic retry of the old media uses the same engine.
      await _player.waitForStreamRecovery();
      if (!wanted()) {
        await next.stream.release();
        return;
      }
      await playSelection(next);
    } catch (error) {
      // The text of an error may hold an address.
      debugPrint('Episode could not be opened: ${error.runtimeType}');
      failed = true;
      if (wanted()) {
        _flash(
          AppIcons.error,
          l.historyOpenFailed,
          kind: OsdKind.error,
          hold: PlayerOsdController.errorHold,
        );
      }
    } finally {
      if (identical(_switching, request)) _switching = null;
      if (mounted) {
        // Given up without a word: the message must not stay.
        if (media == _player.mediaEpoch && !failed) _osd.clear();
        _update(() {});
      }
    }
  }

  // ---- Lists ---------------------------------------------------------------

  Widget _chaptersContent() {
    final current = _chapters.indexAt(_position);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!_television) PlayerSectionLabel(l.plChapters),
        for (final (index, chapter) in _chapters.items.indexed)
          PlayerMenuRow(
            key: Key('chapter-$index'),
            label: _chapterName(index),
            value: formatClock(chapter.start, _backend.value.duration),
            height: _mobileDisplay ? 48 : 36,
            selected: index == current,
            enabled: _seekable,
            onTap: () {
              _closePanel();
              _openChapter(chapter);
            },
          ),
      ],
    );
  }

  Widget _episodesContent() => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (!_television) PlayerSectionLabel(l.plEpisodes),
      for (final (index, episode) in _episodes.episodes.indexed)
        PlayerMenuRow(
          key: Key('episode-$index'),
          label: _episodeLabel(episode),
          height: _mobileDisplay ? 48 : 36,
          selected: index == _episodes.index,
          enabled: _canSwitch,
          onTap: () {
            _closePanel();
            if (index != _episodes.index) {
              unawaited(
                _openEpisode(episode, PlaybackIntentKind.selectEpisode),
              );
            }
          },
        ),
    ],
  );
}
