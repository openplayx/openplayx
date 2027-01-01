part of 'player_page.dart';

extension _PlayerOnlineSubtitles on PlayerPageState {
  /// What the library knows about the media, and a way to ask its source for
  /// the rest: played from the folders of a media server, an episode is in no
  /// series yet.
  (OnlineSubtitleTarget, Future<OnlineSubtitleTarget> Function()?)
  _resolveOnlineSubtitleContext() {
    String cleanName(String raw) => raw
        .replaceFirst(RegExp(r'\.[^./\\]{2,5}$'), '')
        .replaceAll(RegExp(r'[._]+'), ' ')
        .trim();

    var query = (_displayTitle ?? '').trim();
    if (query.isEmpty && _name != null) {
      query = cleanName(_name!);
    }
    OnlineSubtitleContext? known;
    // A separate window is given no library and opens it by itself.
    final library = _history.library;
    final ref = _history.session.ref;
    if (library != null && ref != null) {
      try {
        known = onlineSubtitleContext(library, ref);
      } catch (_) {
        // Fall back to title query when library metadata cannot be read.
      }
    }

    OnlineSubtitleTarget target(OnlineSubtitleContext? context) => (
      query: context?.seriesTitle ?? query,
      tmdbId: context?.tmdbId,
      parentTmdbId: context?.parentTmdbId,
      seasonNumber: context?.seasonNumber,
      episodeNumber: context?.episodeNumber,
    );
    final ask = needsSourceWork(known) ? _player.sourceWork : null;
    return (
      target(known),
      ask == null
          ? null
          : () async {
              final work = await ask();
              return target(work == null ? known : withSourceWork(known, work));
            },
    );
  }

  OpenSubtitlesTransport _createOpenSubtitlesTransport() {
    final library = _history.library;
    if (library == null) return OpenSubtitlesTransport.platform();
    final config = OpenSubtitlesConfig.fromSettings(library.metadata.setting);
    return OpenSubtitlesTransport.fromConfig(config);
  }

  Widget _onlineSubtitlePanel() {
    final (target, complete) = _resolveOnlineSubtitleContext();
    return OnlineSubtitlePanel(
      transport: _createOpenSubtitlesTransport(),
      initialQuery: target.query,
      fileName: _name,
      tmdbId: target.tmdbId,
      parentTmdbId: target.parentTmdbId,
      seasonNumber: target.seasonNumber,
      episodeNumber: target.episodeNumber,
      complete: complete,
      initialLanguage: l.localeName,
      onDownloadAndApply: (transport, item) async {
        final library = _history.library;
        final ref = _history.session.ref;
        if (library != null && ref != null) {
          var saved = OnlineSubtitleStore.findExisting(
            library,
            ref,
            item.fileId,
          );
          if (saved == null) {
            final download = await transport.requestDownload(item.fileId);
            final bytes = await transport.downloadBytes(download);
            saved = await OnlineSubtitleStore.save(
              library: library,
              ref: ref,
              item: item,
              download: download,
              bytes: bytes,
            );
          }
          final ok = await _subtitles.chooseRecognized(saved);
          if (ok && mounted) {
            _flash(AppIcons.captions, item.displayTitle);
          }
          return ok;
        }
        final download = await transport.requestDownload(item.fileId);
        final localUri = await transport.downloadToFile(download);
        final ok = await _subtitles.addFile(localUri);
        if (ok && mounted) {
          _flash(AppIcons.captions, item.displayTitle);
        }
        return ok;
      },
      onApplySubtitle: (uri, label) async {
        final ok = await _subtitles.addFile(uri);
        if (ok && mounted) {
          _flash(AppIcons.captions, label);
        }
        return ok;
      },
      close: _closePanel,
      onTvChanged: _tvToolChanged,
    );
  }

  Widget _onlineSubtitlesSurface({
    bool landscape = false,
    bool mobile = false,
  }) {
    return PlayerGlass(
      key: const Key('panel-online-subtitles'),
      padding: EdgeInsets.only(
        bottom: mobile ? _insets.bottom : 0,
        right: mobile && landscape ? _insets.right : 0,
      ),
      radius: mobile && !landscape
          ? const BorderRadius.vertical(top: Radius.circular(20))
          : BorderRadius.zero,
      child: Column(
        children: [
          if (mobile && !landscape)
            Semantics(
              button: true,
              label: l.close,
              child: GestureDetector(
                key: const Key('online-subtitles-handle'),
                behavior: HitTestBehavior.opaque,
                onTap: _closePanel,
                onVerticalDragEnd: (details) {
                  if ((details.primaryVelocity ?? 0) > 200) _closePanel();
                },
                child: SizedBox(
                  height: 44,
                  width: double.infinity,
                  child: Center(
                    child: Container(
                      width: 36,
                      height: 5,
                      decoration: BoxDecoration(
                        color: PlayerStyle.track,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          Expanded(child: _onlineSubtitlePanel()),
        ],
      ),
    );
  }

  List<Widget> _mobileOnlineSubtitlesSheet(bool landscape) {
    final size = MediaQuery.sizeOf(context);
    return [
      Positioned.fill(
        child: _panelBarrier(closeButton: true, color: const Color(0x59000000)),
      ),
      if (landscape)
        Positioned(
          top: 0,
          bottom: 0,
          right: 0,
          width: math.min(size.width * .6, 380),
          child: _onlineSubtitlesSurface(mobile: true, landscape: true),
        )
      else
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: size.height * .68,
          child: _onlineSubtitlesSurface(mobile: true),
        ),
    ];
  }
}
