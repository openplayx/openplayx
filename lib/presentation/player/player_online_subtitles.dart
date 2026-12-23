part of 'player_page.dart';

extension _PlayerOnlineSubtitles on PlayerPageState {
  ({
    String query,
    int? tmdbId,
    int? parentTmdbId,
    int? seasonNumber,
    int? episodeNumber,
  })
  _resolveOnlineSubtitleContext() {
    String cleanName(String raw) => raw
        .replaceFirst(RegExp(r'\.[^./\\]{2,5}$'), '')
        .replaceAll(RegExp(r'[._]+'), ' ')
        .trim();

    var query = (_displayTitle ?? '').trim();
    if (query.isEmpty && _name != null) {
      query = cleanName(_name!);
    }
    int? tmdbId;
    int? parentTmdbId;
    int? seasonNumber;
    int? episodeNumber;

    final library = widget.libraryService;
    final ref = _history.session.ref;
    if (library != null && ref != null) {
      try {
        final resource = library.resourceFor(ref);
        final mediaId = resource?['media_id'] as String?;
        if (mediaId != null) {
          for (final obs in library.metadata.observations(mediaId)) {
            if (obs.ref.provider != 'tmdb') continue;
            if (obs.ref.kind == MediaKind.movie) {
              tmdbId ??= int.tryParse(obs.ref.id);
            } else if (obs.ref.kind == MediaKind.episode) {
              parentTmdbId ??= int.tryParse(obs.ref.seriesId ?? '');
              seasonNumber ??= obs.ref.season;
              episodeNumber ??= obs.ref.episode;
            }
          }
        }
      } catch (_) {
        // Fall back to title query when library metadata cannot be read.
      }
    }

    return (
      query: query,
      tmdbId: tmdbId,
      parentTmdbId: parentTmdbId,
      seasonNumber: seasonNumber,
      episodeNumber: episodeNumber,
    );
  }

  OpenSubtitlesTransport _createOpenSubtitlesTransport() {
    final library = widget.libraryService;
    if (library == null) return OpenSubtitlesTransport.platform();
    final config = OpenSubtitlesConfig.fromSettings(library.metadata.setting);
    return OpenSubtitlesTransport.fromConfig(config);
  }

  Widget _onlineSubtitlesSurface({
    bool landscape = false,
    bool mobile = false,
  }) {
    final ctx = _resolveOnlineSubtitleContext();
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
          Expanded(
            child: OnlineSubtitlePanel(
              transport: _createOpenSubtitlesTransport(),
              initialQuery: ctx.query,
              tmdbId: ctx.tmdbId,
              parentTmdbId: ctx.parentTmdbId,
              seasonNumber: ctx.seasonNumber,
              episodeNumber: ctx.episodeNumber,
              initialLanguage: l.localeName,
              onDownloadAndApply: (transport, item) async {
                final library = widget.libraryService;
                final ref = _history.session.ref;
                if (library != null && ref != null) {
                  var saved = OnlineSubtitleStore.findExisting(
                    library,
                    ref,
                    item.fileId,
                  );
                  if (saved == null) {
                    final download = await transport.requestDownload(
                      item.fileId,
                    );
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
            ),
          ),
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
