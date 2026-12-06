part of '../../media_detail_page.dart';

/// Phone header of the detail page, after the iOS TV app: the title centred
/// over the artwork, one full-width play button with the progress under it,
/// a row of round secondary actions, then the overview.
extension _MobileMediaDetail on _MediaDetailPageState {
  Widget _narrowInfo(String title, Map<String, dynamic> fields) {
    final summary = _summary;
    final actions = _secondaryActions(summary);
    final overview = fields['overview']?.toString().trim() ?? '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 300),
            child: _heroTitle(
              title,
              maxHeight: 96,
              fontSize: 40,
              align: TextAlign.center,
            ),
          ),
        ),
        const SizedBox(height: 10),
        _metaLine(summary, fields, align: TextAlign.center),
        const SizedBox(height: 20),
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: _playButton(summary, height: 52, fontSize: 17, expand: true),
          ),
        ),
        if (summary.progressLabel(l) != null) ...[
          const SizedBox(height: 12),
          Center(child: _progressLine(summary)),
        ],
        if (actions.isNotEmpty) ...[
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final a in actions)
                Expanded(
                  child: _RoundAction(
                    key: a.key,
                    icon: a.icon,
                    label: a.label,
                    detail: a.detail,
                    onPressed: a.onPressed,
                  ),
                ),
            ],
          ),
        ],
        if (overview.isNotEmpty) ...[
          const SizedBox(height: 24),
          _Overview(
            title: title,
            overview: overview,
            onMore: () => _showOverview(title, overview),
          ),
        ],
      ],
    );
  }
}
