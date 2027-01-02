part of 'player_page.dart';

const _onlineSubtitlesKey = Key('open-online-subtitles');
const _alignmentKey = Key('open-subtitle-alignment');

/// Panel contents shared by the desktop popovers/side panel and the mobile
/// sheets (design §5): the same functions, different containers.
extension _PlayerPanels on PlayerPageState {
  /// Shown in place of the audio tracks while there are none to choose from.
  /// The player of LG televisions never lists any and plays the default one,
  /// so nothing is said about the media there.
  String get _noAudioTracks =>
      AppPlatform.operatingSystem == AppPlatform.webos.name
      ? l.plDefaultAudioTrackOnly
      : l.noAudioTracks;

  String _currentSubtitleValue() {
    if (_subtitleState.isOff) return l.subtitleOff;
    final selected = _subtitleState.selected;
    if (selected != null) return _subtitleName(selected);
    return l.subtitleOff;
  }

  String _currentAudioValue() {
    final current = _audioState.current;
    if (current != null) {
      final track = _audioState.tracks
          .where((t) => t.id == current)
          .firstOrNull;
      if (track != null) return _audioName(track);
    }
    return _noAudioTracks;
  }

  /// One capability-aware feature menu for every device. Layouts only decide
  /// whether speed/sleep are already exposed as compact quick actions.
  Widget _playbackSettingsContent({bool includeQuickActions = true}) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (includeQuickActions) ...[
        PlayerMenuRow(
          key: const Key('playback-menu-speed'),
          icon: AppIcons.speed,
          label: l.playbackSpeed,
          value: formatSpeed(_speed),
          chevron: true,
          enabled: _enabled,
          onTap: () => _openPanel(PlayerPanel.speed),
        ),
        PlayerMenuRow(
          key: const Key('playback-menu-sleep'),
          icon: AppIcons.sleep,
          label: l.plSleepTimer,
          chevron: true,
          enabled: _enabled,
          onTap: () => _openPanel(PlayerPanel.sleep),
        ),
      ],
      PlayerSectionLabel(l.plMenuPlayback),
      if (!_episodes.isEmpty)
        PlayerMenuRow(
          key: const Key('playback-menu-episodes'),
          icon: AppIcons.playlist,
          label: _episodesLabel,
          value: _episodeLabel(_episodes.current!),
          chevron: true,
          height: 44,
          enabled: _enabled,
          onTap: () => _openPanel(PlayerPanel.episodes),
        ),
      if (!_disc.isEmpty)
        PlayerMenuRow(
          key: const Key('playback-menu-titles'),
          icon: AppIcons.disc,
          label: l.plDiscTitles,
          value: _currentDiscTitle,
          chevron: true,
          height: 44,
          enabled: _enabled,
          onTap: () => _openPanel(PlayerPanel.titles),
        ),
      if (_disc.menu case final menu?)
        PlayerMenuRow(
          key: const Key('playback-menu-disc-menu'),
          icon: AppIcons.disc,
          label: l.plDiscMenu,
          height: 44,
          enabled: _enabled && !_disc.menuActive,
          onTap: () {
            _closePanel();
            _openDiscTitle(menu);
          },
        ),
      if (!_chapters.isEmpty)
        PlayerMenuRow(
          key: const Key('playback-menu-chapters'),
          icon: AppIcons.chapters,
          label: l.plChapters,
          value: _chapterAt(_position),
          chevron: true,
          height: 44,
          enabled: _seekable,
          onTap: () => _openPanel(PlayerPanel.chapters),
        ),
      PlayerMenuRow(
        key: const Key('playback-menu-subtitles'),
        icon: AppIcons.captions,
        label: l.subtitleTrack,
        value: _currentSubtitleValue(),
        chevron: true,
        height: 44,
        enabled: _enabled,
        onTap: () => _openPanel(PlayerPanel.subtitles),
      ),
      PlayerMenuRow(
        icon: AppIcons.clock,
        label: l.plJumpToTime,
        chevron: true,
        height: 44,
        enabled: _seekable,
        onTap: () {
          _closePanel();
          unawaited(_askJumpToTime());
        },
      ),
      PlayerMenuRow(
        icon: AppIcons.repeatOne,
        key: const Key('playback-menu-ab-loop'),
        label: l.plAbLoop,
        value: _abTooltip,
        height: 44,
        enabled: _seekable,
        onTap: _advanceAb,
      ),
      // Elsewhere the status pill clears a loop that has only its start.
      if (_television && _ab.phase == AbPhase.aSet)
        PlayerMenuRow(
          key: const Key('playback-menu-ab-clear'),
          icon: AppIcons.close,
          label: l.plAbClear,
          height: 44,
          onTap: () {
            // This row goes away; the one above it keeps the focus.
            FocusManager.instance.primaryFocus?.previousFocus();
            _tools.clearAb();
          },
        ),
      PlayerMenuRow(
        icon: AppIcons.repeat,
        key: const Key('playback-menu-repeat'),
        label: l.plRepeatMode,
        value: _repeatOne ? l.plRepeatOne : l.plRepeatOff,
        height: 44,
        onTap: () => _perform(PlayerAction.cycleRepeat),
      ),
      PlayerSectionLabel(l.plPictureAndSound),
      PlayerMenuRow(
        key: const Key('playback-menu-audio'),
        icon: AppIcons.audio,
        label: l.audioTrack,
        value: _currentAudioValue(),
        chevron: true,
        height: 44,
        enabled: _enabled,
        onTap: () => _openPanel(PlayerPanel.audio),
      ),
      if (playbackLoudnessSupported || _backend.supportsVolumeLeveling)
        _volumeLevelingRow(),
      PlayerMenuRow(
        icon: AppIcons.aspect,
        key: const Key('playback-menu-frame'),
        label: l.plPicture,
        value: _frame.isDefault
            ? l.plFitBest
            : videoAspectLabels[_frame.aspectIndex] ?? _fitLabel(_frame.mode),
        chevron: true,
        height: 44,
        onTap: () => _openPanel(PlayerPanel.frame),
      ),
      if (_backend.supportsEnhancement || _supportsSmoothMotion)
        _enhancementRow(),
      if (_backend.supportsVideoEffects) _colorInversionRow(),
      if (_backend.supportsDeinterlace) _deinterlaceRow(),
      if (_backend.supportsAudioDelay || _backend.supportsSubtitleDelay)
        PlayerMenuRow(
          icon: AppIcons.audio,
          key: const Key('playback-menu-sync'),
          label: l.plSync,
          value: [
            if (_backend.supportsAudioDelay) formatDelay(_audioState.delay),
            if (_backend.supportsSubtitleDelay)
              formatDelay(_subtitleState.delay),
          ].join(' / '),
          chevron: true,
          height: 44,
          onTap: () => _openPanel(PlayerPanel.sync),
        ),
      if (_backend.supportsMediaInfo)
        PlayerMenuRow(
          icon: AppIcons.stats,
          key: const Key('playback-menu-info'),
          label: l.plMediaInfo,
          chevron: true,
          height: 44,
          onTap: () => _openPanel(PlayerPanel.info),
        ),
    ],
  );

  Widget _colorInversionRow() => PlayerMenuRow(
    key: const Key('playback-menu-invert-colors'),
    icon: AppIcons.invertColors,
    label: l.plInvertColors,
    value: !_supportsColorInversion
        ? l.plInvertColorsUnavailable
        : _colorsInverted
        ? l.plInvertColorsOn
        : l.plInvertColorsOff,
    selected: _colorsInverted,
    height: 44,
    enabled: _enabled && _supportsColorInversion && !_changingColorInversion,
    onTap: _toggleColorInversion,
  );

  String _volumeLevelingLabel(PlayerVolumeLeveling mode) => switch (mode) {
    PlayerVolumeLeveling.off => l.plInvertColorsOff,
    PlayerVolumeLeveling.standard => l.plVolumeLevelingStandard,
    PlayerVolumeLeveling.strong => l.plVolumeLevelingStrong,
  };

  Widget _volumeLevelingRow() {
    final supported = _backend.supportsVolumeLeveling;
    return PlayerMenuRow(
      key: const Key('playback-menu-volume-leveling'),
      icon: AppIcons.audio,
      label: l.plVolumeLeveling,
      value: !supported
          ? l.plUnsupported
          : _volumeLevelingLabel(_volumeLeveling),
      selected: supported && _volumeLeveling != PlayerVolumeLeveling.off,
      chevron: supported,
      height: 44,
      enabled: _enabled && supported,
      onTap: () => _openPanel(PlayerPanel.volumeLeveling),
    );
  }

  Widget _volumeLevelingContent() {
    final bypassed =
        _volumeLeveling != PlayerVolumeLeveling.off &&
        !_backend.activeVolumeLeveling;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final mode in PlayerVolumeLeveling.values)
          PlayerMenuRow(
            key: Key('volume-leveling-${mode.name}'),
            label: _volumeLevelingLabel(mode),
            selected: _volumeLeveling == mode,
            height: 44,
            enabled: _enabled && _backend.supportsVolumeLeveling,
            onTap: () => _setVolumeLeveling(mode),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(10, 8, 10, 4),
          child: Text(
            bypassed
                ? '${l.plVolumeLevelingBypassed}\n${l.plVolumeLevelingHint}'
                : l.plVolumeLevelingHint,
            style: const TextStyle(color: PlayerStyle.muted, fontSize: 12),
          ),
        ),
      ],
    );
  }

  Widget _volumeLevelingInlineContent() => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      PlayerSectionLabel(l.plVolumeLeveling),
      if (_backend.supportsVolumeLeveling) ...[
        PlayerChoiceWrap<PlayerVolumeLeveling>(
          key: const Key('volume-leveling-choices'),
          options: PlayerVolumeLeveling.values,
          selected: _volumeLeveling,
          label: _volumeLevelingLabel,
          onSelected: _setVolumeLeveling,
        ),
        if (_volumeLeveling != PlayerVolumeLeveling.off &&
            !_backend.activeVolumeLeveling)
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 6, 10, 2),
            child: Text(
              l.plVolumeLevelingBypassed,
              style: const TextStyle(color: PlayerStyle.muted, fontSize: 11.5),
            ),
          ),
      ] else
        PlayerMenuRow(
          key: const Key('audio-volume-leveling-unavailable'),
          label: l.plVolumeLeveling,
          value: l.plUnsupported,
          enabled: false,
        ),
    ],
  );

  String _enhancementLabel(PlayerEnhancement mode) => switch (mode) {
    PlayerEnhancement.off => l.plInvertColorsOff,
    PlayerEnhancement.standard => l.plEnhancementStandard,
    PlayerEnhancement.movie => l.plEnhancementMovie,
    PlayerEnhancement.anime => l.plEnhancementAnime,
  };

  String _enhancementNote(PlayerEnhancement mode) => switch (mode) {
    PlayerEnhancement.off => l.plEnhancementOffNote,
    PlayerEnhancement.standard => l.plEnhancementStandardNote,
    PlayerEnhancement.movie => l.plEnhancementMovieNote,
    PlayerEnhancement.anime => l.plEnhancementAnimeNote,
  };

  /// False while a format plays in an engine that cannot change the picture.
  bool get _enhancementWorks =>
      _backend.supportsEnhancement && _backend.enhancementAvailable ||
      _supportsSmoothMotion;

  bool get _enhanced =>
      _enhancement != PlayerEnhancement.off || _highlights || _smoothMotion;

  Widget _enhancementRow() => PlayerMenuRow(
    icon: AppIcons.enhancement,
    key: const Key('playback-menu-enhancement'),
    label: l.plEnhancement,
    value: !_enhancementWorks
        ? _backend.enhancementLimit == PlayerEnhancementLimit.noGpu
              ? l.plEnhancementNoGpu
              : l.plEnhancementUnsupported
        : [
            if (_backend.enhancementLimit == PlayerEnhancementLimit.tooSlow)
              l.plEnhancementReduced(
                _enhancementLabel(_enhancement),
                _enhancementLabel(_backend.activeEnhancement),
              )
            else if (_enhancement != PlayerEnhancement.off || !_enhanced)
              _enhancementLabel(_enhancement),
            if (_highlights) l.plHighlights,
            if (_smoothMotion) l.plSmoothMotion,
          ].join(' + '),
    selected: _enhancementWorks && _enhanced,
    enabled: _enhancementWorks,
    chevron: _enhancementWorks,
    height: 44,
    onTap: () => _openPanel(PlayerPanel.enhancement),
  );

  Widget _enhancementContent() {
    final active = _backend.activeEnhancement;
    final limit = _backend.enhancementLimit;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_backend.supportsEnhancement) ...[
          Padding(
            padding: _television
                ? const EdgeInsets.only(bottom: 8)
                : const EdgeInsets.fromLTRB(10, 8, 10, 6),
            child: Text(
              switch (limit) {
                PlayerEnhancementLimit.hdr => l.plEnhancementHdr,
                PlayerEnhancementLimit.noGpu => l.plEnhancementNoGpu,
                PlayerEnhancementLimit.tooSlow =>
                  active == PlayerEnhancement.off
                      ? l.plEnhancementTooSlowOff
                      : l.plEnhancementTooSlow(_enhancementLabel(active)),
                // Television sets have no battery.
                null =>
                  _television ? l.plEnhancementHintTv : l.plEnhancementHint,
              },
              key: const Key('enhancement-hint'),
              style: TextStyle(
                color: limit == null ? PlayerStyle.muted : PlayerStyle.remote,
                fontSize: _television ? 16 : 12,
              ),
            ),
          ),
          for (final mode in PlayerEnhancement.values)
            PlayerEnhancementRow(
              key: Key('enhancement-${mode.name}'),
              label: _enhancementLabel(mode),
              note: _enhancementNote(mode),
              inUse: limit != null && mode == active
                  ? l.plEnhancementInUse
                  : null,
              selected: _enhancement == mode,
              onTap: () => _setEnhancement(mode),
            ),
        ],
        if (_backend.supportsHighlights) ...[
          PlayerMenuRow(
            key: const Key('enhancement-highlights'),
            label: l.plHighlights,
            value: _highlights ? l.plInvertColorsOn : l.plInvertColorsOff,
            selected: _highlights,
            height: 44,
            onTap: () => _setHighlights(!_highlights),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 4),
            child: Text(
              l.plHighlightsHint,
              style: const TextStyle(color: PlayerStyle.muted, fontSize: 12),
            ),
          ),
        ],
        if (_supportsSmoothMotion) ...[
          PlayerMenuRow(
            key: const Key('enhancement-smooth-motion'),
            label: l.plSmoothMotion,
            value: _smoothMotionValue,
            selected: _smoothMotion,
            height: 44,
            onTap: () => unawaited(_toggleSmoothMotion()),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 4),
            child: Text(
              _smoothMotionModel.progress != null
                  ? l.plSmoothMotionCancelHint
                  : l.plSmoothMotionHint,
              style: const TextStyle(color: PlayerStyle.muted, fontSize: 12),
            ),
          ),
        ],
      ],
    );
  }

  String get _smoothMotionValue {
    if (_smoothMotionModel.progress case final progress?) {
      return l.plSmoothMotionDownloading('${(progress * 100).floor()}');
    }
    if (!_smoothMotion) return l.plInvertColorsOff;
    return switch (_backend.smoothMotion) {
      PlayerSmoothMotion.off || PlayerSmoothMotion.active => l.plInvertColorsOn,
      PlayerSmoothMotion.starting => l.plSmoothMotionStarting,
      PlayerSmoothMotion.notNeeded => l.plSmoothMotionNotNeeded,
      PlayerSmoothMotion.paused => l.plSmoothMotionPaused,
      PlayerSmoothMotion.unsupported => l.plSmoothMotionUnsupported,
      PlayerSmoothMotion.tooSlow => l.plSmoothMotionTooSlow,
      PlayerSmoothMotion.failed => l.plSmoothMotionFailed,
    };
  }

  String get _panelTitle => switch (_panel) {
    PlayerPanel.audio => l.audioTrack,
    PlayerPanel.subtitles => l.subtitleTrack,
    PlayerPanel.onlineSubtitles => l.onlineSubtitles,
    PlayerPanel.alignment => l.alignTitle,
    PlayerPanel.speed => l.playbackSpeed,
    PlayerPanel.sleep => l.plSleepTimer,
    PlayerPanel.frame => l.plPicture,
    PlayerPanel.enhancement => l.plEnhancement,
    PlayerPanel.volumeLeveling => l.plVolumeLeveling,
    PlayerPanel.sync => l.plSync,
    PlayerPanel.info => l.plMediaInfo,
    PlayerPanel.chapters => l.plChapters,
    PlayerPanel.episodes => _episodesLabel,
    PlayerPanel.titles => l.plDiscTitles,
    _ => l.plSettingsAndEffects,
  };

  Widget _sharedPanelContent() => switch (_panel) {
    PlayerPanel.more => _playbackSettingsContent(),
    PlayerPanel.audio => _singleTrackContent(audio: true),
    PlayerPanel.subtitles => _singleTrackContent(audio: false),
    PlayerPanel.sleep => _sleepContent(),
    PlayerPanel.frame => _frameContent(),
    PlayerPanel.enhancement => _enhancementContent(),
    PlayerPanel.volumeLeveling => _volumeLevelingContent(),
    PlayerPanel.sync => _syncContent(),
    PlayerPanel.info => _infoContent(),
    PlayerPanel.speed => _speedContent(),
    PlayerPanel.chapters => _chaptersContent(),
    PlayerPanel.episodes => _episodesContent(),
    PlayerPanel.titles => _titlesContent(),
    _ => const SizedBox.shrink(),
  };

  String get _abTooltip => switch (_ab.phase) {
    AbPhase.off => l.plAbSetA,
    AbPhase.aSet => l.plAbSetB,
    AbPhase.looping => l.plAbClear,
  };

  Widget _speedContent() {
    final accent = PlayerStyle.accent(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PlayerSectionLabel(
          l.playbackSpeed,
          trailing: Text(
            formatSpeed(_speed),
            style: TextStyle(
              color: accent,
              fontWeight: FontWeight.w600,
              fontFeatures: PlayerStyle.tabular,
            ),
          ),
        ),
        if (!_tools.speedWorks)
          PlayerMenuRow(label: l.plUnsupported, enabled: false),
        PlayerChoiceWrap<double>(
          options: speedPresets,
          selected: _speed,
          label: formatSpeed,
          onSelected: (speed) => unawaited(_setSpeed(speed)),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(10, 8, 10, 0),
          child: Row(
            children: [
              PlayerIconButton(
                tooltip: l.plSlower,
                icon: AppIcons.minus,
                size: 32,
                iconSize: 16,
                onPressed: _enabled
                    ? () => _setSpeed(_speed - fineSpeedStep)
                    : null,
              ),
              Expanded(
                child: Semantics(
                  slider: true,
                  label: l.playbackSpeed,
                  value: formatSpeed(_speed),
                  increasedValue: formatSpeed(
                    clampSpeed(_speed + fineSpeedStep),
                  ),
                  decreasedValue: formatSpeed(
                    clampSpeed(_speed - fineSpeedStep),
                  ),
                  onIncrease: () => _setSpeed(_speed + fineSpeedStep),
                  onDecrease: () => _setSpeed(_speed - fineSpeedStep),
                  excludeSemantics: true,
                  child: ShadSlider(
                    key: ValueKey('speed-slider-$_speed'),
                    initialValue: _speed,
                    min: minSpeed,
                    max: maxSpeed,
                    divisions: ((maxSpeed - minSpeed) / fineSpeedStep).round(),
                    onChangeEnd: (value) => unawaited(_setSpeed(value)),
                  ),
                ),
              ),
              PlayerIconButton(
                tooltip: l.plFaster,
                icon: AppIcons.plus,
                size: 32,
                iconSize: 16,
                onPressed: _enabled
                    ? () => _setSpeed(_speed + fineSpeedStep)
                    : null,
              ),
            ],
          ),
        ),
        PlayerMenuRow(
          label: l.plNormalSpeed,
          value: '1×',
          enabled: _enabled && _speed != 1,
          onTap: () => _setSpeed(1),
        ),
      ],
    );
  }

  /// A list that can be searched on the desktop once it is long.
  Widget _choiceList(List<PlayerListItem> items) => PlayerSearchList(
    items: items,
    rowHeight: _mobileDisplay ? 48 : 36,
    // The panel with both kinds of tracks has two lists.
    search: _desktop && _panel != PlayerPanel.tracks ? _listSearch : null,
    onClose: _closePanel,
  );

  /// Subtitles by where they come from.
  List<(String, List<SubtitleOption>)> get _subtitleGroups => [
    (l.embeddedSubtitles, _subtitleState.embedded),
    (l.externalSubtitles, _subtitleState.external),
    (l.recognizedSubtitles, _subtitleState.recognized),
  ];

  /// Group labels appear once there is more than the media's own tracks.
  bool get _subtitlesGrouped =>
      _subtitleState.external.isNotEmpty ||
      _subtitleState.recognized.isNotEmpty;

  /// What the subtitle panel of every device offers below the tracks.
  List<Widget> _subtitleToolRows() => [
    if (_history.session.resourceId != null)
      PlayerMenuRow(
        key: const Key('subtitle-scope'),
        label: _history.subtitleOnlyThisResource
            ? l.syncOnlyEpisode
            : l.syncWholeSeries,
        height: 48,
        onTap: () => _update(
          () => _history.subtitleOnlyThisResource =
              !_history.subtitleOnlyThisResource,
        ),
      ),
    if (_backend.supportsExternalSubtitles) ...[
      PlayerMenuRow(
        key: _onlineSubtitlesKey,
        icon: AppIcons.search,
        label: l.onlineSubtitles,
        height: 48,
        onTap: () => _openPanel(PlayerPanel.onlineSubtitles),
      ),
      PlayerMenuRow(
        key: _alignmentKey,
        icon: AppIcons.assistant,
        label: l.alignTitle,
        height: 48,
        onTap: () => _openPanel(PlayerPanel.alignment),
      ),
    ],
  ];

  /// Second line of an audio track.
  String? _audioDetail(PlayerAudioTrack track) =>
      _trackLanguage(track.name, track.language);

  Widget _trackList({required bool audio}) {
    final state = _subtitleState;
    PlayerListItem subtitle(SubtitleOption option) => PlayerListItem(
      id: switch (option.source) {
        RecognizedSubtitleSource(:final saved) =>
          'recognized-${saved.bindingId}',
        _ => 'subtitle-${option.key}',
      },
      label: _subtitleName(option),
      detail: _subtitleDetail(option),
      keywords: option.language,
      selected: state.isSelected(option),
      onTap: () => _chooseSubtitle(option),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: audio
          ? [
              if (_audioState.tracks.isEmpty)
                PlayerMenuRow(label: _noAudioTracks, enabled: false),
              _choiceList([
                for (final track in _audioState.tracks)
                  PlayerListItem(
                    id: 'audio-${track.id}',
                    label: _audioName(track),
                    detail: _audioDetail(track),
                    keywords: track.language,
                    selected: _audioState.current == track.id,
                    onTap: () => _selectAudio(track.id),
                  ),
              ]),
            ]
          : [
              _choiceList([
                PlayerListItem(
                  id: 'subtitle-off',
                  label: l.subtitleOff,
                  selected: state.isOff,
                  onTap: _subtitleOff,
                ),
                for (final (index, (label, options)) in _subtitleGroups.indexed)
                  if (options.isNotEmpty) ...[
                    if (_subtitlesGrouped)
                      PlayerListItem.caption(
                        const [
                          'embedded-subtitles',
                          'external-subtitles',
                          'recognized-subtitles',
                        ][index],
                        label,
                      ),
                    ...options.map(subtitle),
                  ],
              ]),
              if (state.options.isEmpty)
                PlayerMenuRow(label: l.noSubtitleTracks, enabled: false),
              // Phones offer this in the column header (design M-5).
              if (_backend.supportsExternalSubtitles && !_mobileDisplay)
                PlayerMenuRow(
                  icon: AppIcons.addSubtitle,
                  label: l.plLoadSubtitle,
                  onTap: _addSubtitleFile,
                ),
            ],
    );
  }

  Widget _audioColumn() => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      PlayerSectionLabel(l.audioTrack),
      _trackList(audio: true),
      if (playbackLoudnessSupported || _backend.supportsVolumeLeveling)
        _volumeLevelingInlineContent(),
    ],
  );

  Widget _subtitleColumn() => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      PlayerSectionLabel(
        l.subtitleTrack,
        trailing: _mobileDisplay && _backend.supportsExternalSubtitles
            ? TextButton(
                key: const Key('add-subtitle-header'),
                onPressed: _enabled ? _addSubtitleFile : null,
                child: Text(
                  l.plExternalSubtitleShort,
                  style: TextStyle(
                    color: PlayerStyle.accent(context),
                    fontSize: 12,
                  ),
                ),
              )
            : null,
      ),
      _trackList(audio: false),
      ..._subtitleToolRows(),
      if (_backend.supportsSubtitleScale) _subtitleSizeContent(),
    ],
  );

  Widget _subtitleSizeContent() => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      PlayerSectionLabel(l.subtitleSize),
      PlayerChoiceWrap<double>(
        key: const Key('subtitle-size'),
        options: subtitleScales,
        selected: _subtitleScale,
        label: formatSubtitleScale,
        onSelected: _setSubtitleScale,
      ),
    ],
  );

  /// Shows a delay and opens the sync panel to change it.
  Widget _delayCard(IconData icon, String label, Duration value) => Semantics(
    button: true,
    child: PlayerFocusRing(
      radius: 10,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: _openSync,
        child: Container(
          height: _mobileDisplay ? 46 : 38,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: const Color(0x0FFFFFFF),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Icon(icon, size: 16, color: PlayerStyle.muted),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13.5),
                ),
              ),
              Text(
                formatDelay(value),
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontFeatures: PlayerStyle.tabular,
                  color: value == Duration.zero
                      ? PlayerStyle.fg
                      : PlayerStyle.accent(context),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );

  Widget _audioDelayCard() =>
      _delayCard(AppIcons.audio, l.plAudioDelay, _audioState.delay);
  Widget _subtitleDelayCard() =>
      _delayCard(AppIcons.captions, l.plSubtitleDelay, _subtitleState.delay);

  /// One kind of track with its delay below (phones open them separately).
  Widget _singleTrackContent({required bool audio}) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      audio ? _audioColumn() : _subtitleColumn(),
      if (audio
          ? _backend.supportsAudioDelay
          : _backend.supportsSubtitleDelay) ...[
        const Divider(color: PlayerStyle.glassStroke, height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: audio ? _audioDelayCard() : _subtitleDelayCard(),
        ),
      ],
    ],
  );

  /// Audio tracks and subtitles side by side (desktop popover).
  Widget _tracksContent() {
    final audio = _audioColumn();
    final subtitles = _subtitleColumn();
    final audioDelay = _backend.supportsAudioDelay;
    final subtitleDelay = _backend.supportsSubtitleDelay;
    final delays = audioDelay || subtitleDelay
        ? Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              children: [
                if (audioDelay) Expanded(child: _audioDelayCard()),
                if (audioDelay && subtitleDelay) const SizedBox(width: 8),
                if (subtitleDelay) Expanded(child: _subtitleDelayCard()),
              ],
            ),
          )
        : null;
    return LayoutBuilder(
      builder: (context, box) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (box.maxWidth >= 420)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: audio),
                const SizedBox(width: 12),
                Expanded(child: subtitles),
              ],
            )
          else ...[
            audio,
            subtitles,
          ],
          if (delays != null) ...[
            const Divider(color: PlayerStyle.glassStroke, height: 12),
            delays,
          ],
        ],
      ),
    );
  }

  Widget _delayRow(
    String label,
    Duration value,
    Future<void> Function(Duration) apply,
    String key,
  ) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    child: Row(
      children: [
        Expanded(child: Text(label, style: const TextStyle(fontSize: 13.5))),
        PlayerIconButton(
          key: Key('$key-minus'),
          tooltip: '$label −${_prefs.delayStep.inMilliseconds} ms',
          icon: AppIcons.minus,
          size: 36,
          iconSize: 16,
          onPressed: _enabled ? () => apply(value - _prefs.delayStep) : null,
        ),
        SizedBox(
          width: 72,
          child: Text(
            formatDelay(value),
            key: Key('$key-value'),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              fontFeatures: PlayerStyle.tabular,
              color: value == Duration.zero
                  ? PlayerStyle.fg
                  : PlayerStyle.accent(context),
            ),
          ),
        ),
        PlayerIconButton(
          key: Key('$key-plus'),
          tooltip: '$label +${_prefs.delayStep.inMilliseconds} ms',
          icon: AppIcons.plus,
          size: 36,
          iconSize: 16,
          onPressed: _enabled ? () => apply(value + _prefs.delayStep) : null,
        ),
        TextButton(
          onPressed: _enabled && value != Duration.zero
              ? () => apply(Duration.zero)
              : null,
          child: Text(l.plReset),
        ),
      ],
    ),
  );

  Widget _syncContent() {
    if (!_backend.supportsAudioDelay && !_backend.supportsSubtitleDelay) {
      return PlayerMenuRow(label: l.plUnsupported, enabled: false);
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PlayerSectionLabel(l.plSync),
        if (_backend.supportsAudioDelay)
          _delayRow(
            l.plAudioDelay,
            _audioState.delay,
            _setAudioDelay,
            'audio-delay',
          ),
        if (_backend.supportsSubtitleDelay)
          _delayRow(
            l.plSubtitleDelay,
            _subtitleState.delay,
            _setSubtitleDelay,
            'subtitle-delay',
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(10, 4, 10, 4),
          child: Text(
            l.plDelayHint,
            style: const TextStyle(color: PlayerStyle.muted, fontSize: 11.5),
          ),
        ),
      ],
    );
  }

  Widget _frameContent() => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      PlayerSectionLabel(
        l.plFitMode,
        trailing: _frame.isDefault
            ? null
            : _television
            ? TvAction(
                onPressed: () => _setFrame(const VideoFrameSettings()),
                child: Text(l.plReset),
              )
            : TextButton(
                onPressed: () => _setFrame(const VideoFrameSettings()),
                child: Text(
                  l.plReset,
                  style: TextStyle(
                    color: PlayerStyle.accent(context),
                    fontSize: 12,
                  ),
                ),
              ),
      ),
      PlayerChoiceWrap<VideoFitMode>(
        options: VideoFitMode.values,
        selected: _frame.mode,
        label: _fitLabel,
        onSelected: (mode) => _setFrame(_frame.copyWith(mode: mode)),
      ),
      if (_backend.supportsVideoEffects) ...[
        PlayerSectionLabel(l.plAspectRatio),
        PlayerChoiceWrap<int>(
          options: [for (var i = 0; i < videoAspectRatios.length; i++) i],
          selected: _frame.aspectIndex,
          label: (i) => videoAspectLabels[i] ?? l.plAspectDefault,
          onSelected: (i) => _setFrame(_frame.copyWith(aspectIndex: i)),
        ),
      ],
      PlayerSectionLabel(l.plZoom),
      PlayerChoiceWrap<double>(
        options: videoZoomSteps,
        selected: _frame.zoom,
        label: _zoomLabel,
        onSelected: (zoom) => _setFrame(_frame.copyWith(zoom: zoom)),
      ),
      if (_backend.supportsEnhancement || _supportsSmoothMotion)
        _enhancementRow(),
      if (_backend.supportsVideoEffects) _colorInversionRow(),
      if (_backend.supportsDeinterlace) _deinterlaceRow(),
      if (_mobileDisplay) ...[
        PlayerSectionLabel(l.screenOrientation),
        PlayerMenuRow(
          icon: AppIcons.screenOrientation,
          label: _rotateLabel,
          onTap: _enabled && !_changingDisplay ? _toggleOrientation : null,
        ),
      ],
      if (_backend.supportsVideoEffects) ...[
        PlayerSectionLabel(l.videoRotation),
        PlayerChoiceWrap<int>(
          key: const Key('rotation-choices'),
          options: const [0, 1, 2, 3],
          selected: _videoQuarterTurns,
          label: (turns) => turns == 0 ? l.rotationOriginal : '${turns * 90}°',
          onSelected: _rotateVideo,
        ),
      ],
    ],
  );

  String _videoDecodingLabel(PlayerStats? stats) {
    if (stats?.hardwareDecoding == null) return l.plDecodingUnknown;
    if (!stats!.hardwareDecoding!) return l.plDecodingSoftware;
    final decoder = stats.hardwareDecoder;
    return decoder == null || decoder.isEmpty
        ? l.plDecodingHardware
        : '${l.plDecodingHardware} ($decoder)';
  }

  Widget _infoContent() {
    final info = _mediaInfo;
    final stats = _stats;
    String kbps(double value) => value <= 0
        ? '--'
        : value >= 1000
        ? '${NumberFormat('0.00', l.localeName).format(value / 1000)} Mb/s'
        : '${NumberFormat('0', l.localeName).format(value)} kb/s';
    final value = _backend.value;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PlayerSectionLabel(l.plMediaInfo),
        PlayerMenuRow(label: l.plInfoTitle, value: info?.title ?? _title),
        if (value.videoSize != null)
          PlayerMenuRow(
            label: l.plInfoResolution,
            value:
                '${value.videoSize!.width.round()} × ${value.videoSize!.height.round()}',
          ),
        PlayerMenuRow(
          label: l.plInfoDuration,
          value: value.duration > Duration.zero
              ? formatTime(value.duration)
              : '--:--',
        ),
        if (value.videoOutput.source != 'unknown') ...[
          PlayerMenuRow(
            label: l.plInfoDynamicRange,
            value: value.videoOutput.source,
          ),
          PlayerMenuRow(
            label: l.plInfoVideoOutput,
            value: value.videoOutput.hdr
                ? (value.videoOutput.edrReady ? 'HDR (EDR)' : 'HDR')
                : 'SDR',
          ),
          PlayerMenuRow(
            label: l.plInfoRenderer,
            value: value.videoOutput.renderer,
          ),
        ],
        for (final track in info?.tracks ?? const <PlayerTrackInfo>[])
          PlayerMenuRow(
            label: switch (track.type) {
              'video' => l.plTrackVideo,
              'audio' => l.plTrackAudio,
              'subtitle' || 'text' => l.plTrackSubtitle,
              _ => track.type,
            },
            value: [
              if (track.codec != null) track.codec!,
              if (track.width != null && track.height != null)
                '${track.width}×${track.height}',
              if (track.channels != null) l.asrChannels(track.channels!),
              if (track.sampleRate != null) '${track.sampleRate} Hz',
              if (track.language != null)
                languageDisplayName(track.language, l.localeName) ??
                    track.language!,
            ].join(' · '),
          ),
        PlayerSectionLabel(l.plStatistics),
        PlayerMenuRow(
          label: l.plStatsDecoding,
          value: _videoDecodingLabel(stats),
        ),
        PlayerMenuRow(
          label: l.plStatsRead,
          value: _formatReadSpeed(value.readSpeedMBps),
        ),
        PlayerMenuRow(
          label: l.plStatsInput,
          value: kbps(stats?.inputKbps ?? 0),
        ),
        PlayerMenuRow(
          label: l.plStatsDemux,
          value: kbps(stats?.demuxKbps ?? 0),
        ),
        PlayerMenuRow(
          label: l.plStatsFrames,
          value: stats == null
              ? '--'
              : '${stats.displayedPictures} / ${stats.lostPictures}',
        ),
        PlayerMenuRow(
          label: l.plStatsAudio,
          value: stats == null
              ? '--'
              : '${stats.playedAudioBuffers} / ${stats.lostAudioBuffers}',
        ),
        if (_backend.supportsMediaInfo)
          PlayerMenuRow(
            icon: AppIcons.stats,
            label: l.plStatsOverlay,
            selected: _statsOverlay,
            onTap: _toggleStatsOverlay,
          ),
      ],
    );
  }

  /// Floating "stats for nerds" card (design §5.7).
  Widget _statsCard() {
    final value = _backend.value;
    final stats = _stats;
    String kbps(double v) =>
        v <= 0 ? '--' : '${NumberFormat('0', l.localeName).format(v)} kb/s';
    final rows = <(String, String)>[
      (l.plStatsDecoding, _videoDecodingLabel(stats)),
      (
        l.plInfoResolution,
        value.videoSize == null
            ? '--'
            : '${value.videoSize!.width.round()}×${value.videoSize!.height.round()}',
      ),
      if (_player.enhancementLayer case final layer?)
        (
          l.plStatsLayer,
          layer == PlayerEnhancementLayer.composited
              ? l.plStatsLayerCombined
              : l.plStatsLayerMissing,
        ),
      (l.plStatsRead, _formatReadSpeed(value.readSpeedMBps)),
      (l.plStatsInput, kbps(stats?.inputKbps ?? 0)),
      (l.plStatsDemux, kbps(stats?.demuxKbps ?? 0)),
      (
        l.plStatsFrames,
        stats == null
            ? '--'
            : '${stats.displayedPictures} / ${stats.lostPictures}',
      ),
      (
        l.plStatsAudio,
        stats == null
            ? '--'
            : '${stats.playedAudioBuffers} / ${stats.lostAudioBuffers}',
      ),
    ];
    return PlayerGlass(
      key: const Key('stats-overlay'),
      padding: const EdgeInsets.fromLTRB(12, 8, 4, 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l.plStatistics,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(width: 24),
              PlayerIconButton(
                tooltip: l.close,
                icon: AppIcons.close,
                size: 28,
                iconSize: 14,
                onPressed: _toggleStatsOverlay,
              ),
            ],
          ),
          for (final (label, text) in rows)
            Padding(
              padding: const EdgeInsets.only(right: 8, top: 2),
              child: Text(
                '$label  $text',
                style: const TextStyle(
                  fontSize: 12,
                  fontFeatures: PlayerStyle.tabular,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _sleepContent() {
    String label(int minutes) =>
        minutes < 0 ? l.plSleepEndOfItem : l.plSleepMinutes(minutes);
    final active = _sleepAt != null || _sleepAtEnd;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PlayerSectionLabel(
          l.plSleepTimer,
          trailing: _sleepAt == null
              ? null
              : Text(
                  formatTime(_sleepAt!.difference(widget.now())),
                  style: TextStyle(
                    color: PlayerStyle.accent(context),
                    fontFeatures: PlayerStyle.tabular,
                  ),
                ),
        ),
        PlayerMenuRow(
          key: const Key('sleep-off'),
          label: l.plSleepOff,
          selected: !active,
          onTap: () {
            _setSleep(null);
            _closePanel();
          },
        ),
        for (final minutes in sleepTimerChoices)
          PlayerMenuRow(
            key: ValueKey('sleep-choice-$minutes'),
            label: label(minutes),
            height: _mobileDisplay ? 44 : 34,
            selected: minutes < 0 && _sleepAtEnd,
            onTap: () {
              _setSleep(minutes);
              _closePanel();
              _flash(AppIcons.sleep, label(minutes));
            },
          ),
      ],
    );
  }

  /// What the keys do, from the tables that handle them.
  Widget _helpContent() {
    final groups = <(String, List<(String, String?)>)>[
      for (final MapEntry(key: group, value: rows) in playerKeyHelp.entries)
        (
          playerKeyGroupName(l, group),
          [
            for (final actions in rows)
              if (_actionSupported(actions.first))
                (_actionsLabel(actions), _keymap.label(actions)),
            if (group == PlayerKeyGroup.view) ...[
              (l.plShortcutFocus, playerKeyName(LogicalKeyboardKey.tab)),
              (l.plShortcutClose, playerKeyName(LogicalKeyboardKey.escape)),
            ],
          ],
        ),
      (
        l.plShortcutTimeline,
        [
          (
            l.plShortcutPreview,
            _keymap.label(const [
              PlayerAction.jumpBackShort,
              PlayerAction.jumpForwardShort,
            ]),
          ),
          (
            l.plShortcutEnds,
            [
              for (final MapEntry(:key, :value) in timelineKeys.entries)
                if (value != TimelineCommand.commit) playerKeyName(key),
            ].join(' / '),
          ),
          (
            l.plShortcutCommit,
            playerKeyName(
              timelineKeys.entries
                  .firstWhere((entry) => entry.value == TimelineCommand.commit)
                  .key,
            ),
          ),
          (l.plShortcutDiscard, playerKeyName(LogicalKeyboardKey.escape)),
        ],
      ),
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PlayerSectionLabel(l.plShortcuts),
        Wrap(
          children: [
            for (final (title, rows) in groups)
              SizedBox(
                width: 270,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    PlayerSectionLabel(title),
                    for (final (label, keys) in rows)
                      PlayerMenuRow(height: 28, label: label, value: keys),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }

  /// Whether the key of [action] can do anything on this device now.
  bool _actionSupported(PlayerAction action) => switch (action) {
    PlayerAction.toggleFullscreen => !_mobileDisplay && _window.isSupported,
    PlayerAction.snapshot => _backend.supportsSnapshot,
    PlayerAction.audioDelayUp ||
    PlayerAction.audioDelayDown => _backend.supportsAudioDelay,
    PlayerAction.subtitleDelayUp ||
    PlayerAction.subtitleDelayDown => _backend.supportsSubtitleDelay,
    PlayerAction.cycleAspectRatio => _backend.supportsVideoEffects,
    _ => _digitSeek || !percentActions.contains(action),
  };

  /// Names a row of [playerKeyHelp]. Jumps that differ by direction are both
  /// named, in the order of their keys.
  String _actionsLabel(List<PlayerAction> actions) {
    final jumps = {
      for (final action in actions)
        if (_jumpDelta(action) case final delta?) formatTime(delta.abs()),
    };
    return jumps.isEmpty
        ? _actionLabel(actions.first)
        : l.plShortcutJump(jumps.join(' / '));
  }

  /// Names a row whose two keys do the opposite.
  String _actionLabel(PlayerAction action) => switch (action) {
    PlayerAction.faster ||
    PlayerAction.slower => '${l.plSlower} / ${l.plFaster}',
    PlayerAction.fasterFine || PlayerAction.slowerFine => l.plSpeedFine,
    PlayerAction.previousChapter ||
    PlayerAction.nextChapter => '${l.plPreviousChapter} / ${l.plNextChapter}',
    PlayerAction.previousEpisode ||
    PlayerAction.nextEpisode => '${l.plPreviousEpisode} / ${l.plNextEpisode}',
    PlayerAction.volumeUp || PlayerAction.volumeDown => '${l.volume} − / +',
    PlayerAction.subtitleDelayUp ||
    PlayerAction.subtitleDelayDown => '${l.plSubtitleDelay} − / +',
    PlayerAction.audioDelayUp ||
    PlayerAction.audioDelayDown => '${l.plAudioDelay} − / +',
    PlayerAction.cycleZoom || PlayerAction.cycleZoomReverse => l.plZoom,
    _ => playerActionName(l, action),
  };
}
