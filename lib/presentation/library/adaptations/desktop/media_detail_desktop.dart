part of '../../media_detail_page.dart';

/// Desktop header of the detail page, after the macOS TV app: title, facts
/// and overview at the lower left of the artwork, a white play button with a
/// version pill and round secondary actions, short credits at the right.
extension _DesktopMediaDetail on _MediaDetailPageState {
  Widget _wideInfo(String title, Map<String, dynamic> fields) {
    final summary = _summary;
    final overview = fields['overview']?.toString().trim() ?? '';
    final actions = _secondaryActions(summary, includeVersion: false);
    final credits = _credits(summary);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Align(
            alignment: AlignmentDirectional.bottomStart,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: _heroTitle(title, maxHeight: 120, fontSize: 52),
                  ),
                  const SizedBox(height: 12),
                  _metaLine(summary, fields),
                  if (overview.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    _Overview(
                      title: title,
                      overview: overview,
                      onMore: () => _showOverview(title, overview),
                    ),
                  ],
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      _playButton(summary, height: 40, fontSize: 15),
                      if (_versionLabel2(summary) case final String label)
                        PillButton(
                          key: const ValueKey('media-detail-versions'),
                          glass: true,
                          onMedia: !_C.light(context),
                          height: 40,
                          fontSize: 14,
                          icon: LucideIcons.layers,
                          label: label,
                          onPressed: _busy ? null : _chooseAndPlay,
                        ),
                      for (final a in actions)
                        GlassIconButton(
                          key: a.key,
                          icon: a.icon,
                          size: 40,
                          tooltip: a.label,
                          onMedia: !_C.light(context),
                          onPressed: a.onPressed,
                        ),
                    ],
                  ),
                  if (summary.progressLabel(l) != null) ...[
                    const SizedBox(height: 12),
                    _progressLine(summary),
                  ],
                ],
              ),
            ),
          ),
        ),
        if (credits.isNotEmpty) ...[
          const SizedBox(width: 40),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 320),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final line in credits)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      line,
                      textAlign: TextAlign.end,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: _C.secondary(context).withValues(alpha: .7),
                        fontSize: 12.5,
                        height: 1.35,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
