part of '../../home_page.dart';

extension _TvHome on _HomePageState {
  Widget _tvHero(dynamic media) {
    final id = media['id'] as String;
    final fields = widget.service.metadata.fields(id);
    final title = (fields['title'] ?? media['title']).toString();
    final art = widget.service.metadata.selectedArtwork(id, type: 'backdrop');
    final colors = ShadTheme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(48, 0, 48, 32),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            Positioned.fill(
              child: art == null
                  ? ColoredBox(color: colors.muted)
                  : MetadataArtwork(
                      service: _artwork,
                      artwork: art,
                      cacheWidth: 1600,
                    ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    stops: const [0, .16, .42, 1],
                    colors: [
                      colors.background.withValues(alpha: .58),
                      colors.background.withValues(alpha: .40),
                      colors.background.withValues(alpha: .06),
                      colors.background.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(32),
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  minHeight: 276,
                  maxWidth: 380,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppLocalizations.of(context).recentlyAdded,
                      style: TextStyle(color: colors.primary, fontSize: 14),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (fields['overview'] case final String overview
                        when overview.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Text(
                        overview,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 15,
                          color: colors.mutedForeground,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
