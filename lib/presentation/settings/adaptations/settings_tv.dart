part of '../settings_page.dart';

class _TvSettingsEntry {
  const _TvSettingsEntry({
    required this.id,
    required this.key,
    required this.title,
    required this.open,
    this.value,
    this.snapshotEnabled = true,
  });
  final String id;
  final bool snapshotEnabled;
  final Key key;
  final String title;
  final String? value;
  final VoidCallback open;
}

/// TV settings are an overview, rather than an editor beside a navigation rail.
/// Detailed editors keep their existing routes and behavior.
class _TvSettingsView extends StatelessWidget {
  const _TvSettingsView({required this.groups});
  final List<_SettingsGroup> groups;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final appearance = AppAppearance.of(context);
    final palette = switch (appearance.palette) {
      AppPalette.dark => l.dark,
      AppPalette.light => l.light,
      AppPalette.appletv => l.themeAppleTv,
      AppPalette.blueradiance => l.themeBlueRadiance,
      AppPalette.purplehaze => l.themePurpleHaze,
      AppPalette.wmc => l.themeWmc,
      AppPalette.system => l.system,
    };
    _TvSettingsEntry category(_Category item) => _TvSettingsEntry(
      id: item.id,
      snapshotEnabled: item.snapshotEnabled,
      key: item.rowKey ?? ValueKey('settings-${item.title}'),
      title: item.title,
      value: item.title == l.appearance ? palette : null,
      open:
          item.onOpen ??
          () => Navigator.of(context).push<void>(
            MaterialPageRoute(
              settings: const RouteSettings(name: 'settings_page'),
              builder: (_) =>
                  _SettingsSubPage(title: item.title, sections: item.sections),
            ),
          ),
    );
    final entries = <_TvSettingsEntry>[];
    for (final group in groups) {
      // The short, frequently used settings stay on the overview. Larger
      // collections have a second overview before their individual editors.
      final id = group.id;
      if (const {'account', 'general', 'playback'}.contains(id)) {
        entries.addAll(group.categories.map(category));
        continue;
      }
      final icon = switch (id) {
        'library' => AppIcons.library,
        'plugins' => AppIcons.assistant,
        _ => AppIcons.info,
      };
      final summary = group.categories.take(2).map((c) => c.title).join(' · ');
      entries.add(
        _TvSettingsEntry(
          id: 'settings-group-$id',
          key: ValueKey('settings-group-$id'),
          title: group.title,
          value: summary,
          open: () => Navigator.of(context).push<void>(
            MaterialPageRoute(
              settings: RouteSettings(name: 'settings_$id'),
              builder: (_) => _TvSettingsMenu(
                title: group.title,
                icon: icon,
                description: group.categories.map((c) => c.title).join(' · '),
                entries: group.categories.map(category).toList(),
              ),
            ),
          ),
        ),
      );
    }
    return _TvSettingsMenu(
      key: const ValueKey('tv-settings-overview'),
      title: l.settings,
      icon: AppIcons.settings,
      description: l.tvSettingsDescription,
      entries: entries,
    );
  }
}

/// Positions follow the original 1920×1080 TV source/settings mockup,
/// expressed in TvViewport's 1280×720 design coordinates.
class _TvSettingsMenu extends StatelessWidget {
  const _TvSettingsMenu({
    super.key,
    required this.title,
    required this.icon,
    required this.description,
    required this.entries,
  });
  final String title, description;
  final IconData icon;
  final List<_TvSettingsEntry> entries;

  @override
  Widget build(BuildContext context) {
    final light = ShadTheme.of(context).brightness == Brightness.light;
    return PageContextScope(
      data: PageContextData(pageType: 'settings', title: title),
      child: MediaCanvas(
        background: false,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(-.8, .7),
              radius: 1.2,
              colors: light
                  ? const [Color(0xffdde5f2), Color(0xfff5f5f7)]
                  : const [Color(0xff283344), Color(0xff1c1c21)],
              stops: const [0, .7],
            ),
          ),
          child: LayoutBuilder(
            builder: (context, box) {
              final x = box.maxWidth / 1280;
              final y = box.maxHeight / 720;
              final rowHeight =
                  MediaQuery.textScalerOf(context).scale(20.7) * 1.3;
              return Stack(
                key: const ValueKey('tv-settings-menu'),
                children: [
                  Positioned(
                    top: 41.3 * y,
                    left: 0,
                    right: 0,
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 33.3,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff6e6f78),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 166.7 * x,
                    top: 200 * y,
                    width: 346.7 * x,
                    height: 266.7 * y,
                    child: ExcludeSemantics(
                      child: DecoratedBox(
                        key: const ValueKey('tv-settings-symbol'),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(26.7),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xff3a6df0), Color(0xff7a4df5)],
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x66000000),
                              offset: Offset(0, 20),
                              blurRadius: 46.7,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Icon(
                            icon,
                            size: 146.7 * y,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 126.7 * x,
                    top: 500 * y,
                    width: 426.7 * x,
                    bottom: 40 * y,
                    child: Text(
                      description,
                      textAlign: TextAlign.center,
                      maxLines: 5,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16.7,
                        height: 1.5,
                        color: light
                            ? const Color(0xff5f6068)
                            : const Color(0xff8b8c92),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 681.3 * x,
                    top: 125.3 * y,
                    width: 557.3 * x,
                    bottom: 53.3 * y,
                    child: FocusTraversalGroup(
                      child: SingleChildScrollView(
                        key: const PageStorageKey('tv-settings-entries'),
                        // Give scaled focus targets enough room on every edge.
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        child: Column(
                          children: [
                            for (final (i, entry) in entries.indexed)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 10.7),
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: light
                                        ? const Color(0x0d000000)
                                        : const Color(0x10ffffff),
                                    borderRadius: BorderRadius.circular(13.3),
                                  ),
                                  child: SnapshotPageLink(
                                    id: entry.id,
                                    open: entry.snapshotEnabled
                                        ? entry.open
                                        : null,
                                    child: TvAction(
                                      key: entry.key,
                                      autofocus: i == 0,
                                      focusScale: 1.03,
                                      quiet: true,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          13.3,
                                        ),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                      ),
                                      onPressed: entry.open,
                                      child: SizedBox(
                                        height: rowHeight > 50.7
                                            ? rowHeight
                                            : 50.7,
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                entry.title,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  fontSize: 20.7,
                                                ),
                                              ),
                                            ),
                                            if (entry.value
                                                case final value?) ...[
                                              const SizedBox(width: 16),
                                              Expanded(
                                                child: Opacity(
                                                  opacity: .6,
                                                  child: Text(
                                                    value,
                                                    textAlign: TextAlign.end,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                      fontSize: 19.3,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                            const SizedBox(width: 8),
                                            const Opacity(
                                              opacity: .6,
                                              child: Icon(
                                                AppIcons.next,
                                                size: 20,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
