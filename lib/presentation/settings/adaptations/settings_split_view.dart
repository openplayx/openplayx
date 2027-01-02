part of '../settings_page.dart';

/// Wide settings keep category navigation beside the current editor.
class _SettingsSplitView extends StatefulWidget {
  const _SettingsSplitView({required this.groupsBuilder, this.action});

  /// Shown at the top, at the end of the page.
  final Widget? action;
  final List<_SettingsGroup> Function(BuildContext) groupsBuilder;

  @override
  State<_SettingsSplitView> createState() => _SettingsSplitViewState();
}

class _SettingsSplitViewState extends State<_SettingsSplitView> {
  final _selection = ValueNotifier(0);
  int get _selected => _selection.value;

  @override
  void dispose() {
    _selection.dispose();
    super.dispose();
  }

  final _editor = GlobalKey<NavigatorState>();
  BuildContext? _editorContext;
  String _category = 'settings';
  late final _analytics = AnalyticsNavigationObserver(
    within: () => mounted ? AnalyticsNavigationObserver.of(context) : null,
    fallback: () => _category,
  );

  @override
  Widget build(BuildContext context) {
    final television = AppExperience.isTelevision(context);
    final categories = [
      for (final group in widget.groupsBuilder(context)) ...group.categories,
    ];
    final selected = _selected.clamp(0, categories.length - 1);
    final colors = ShadTheme.of(context).colorScheme;
    final current = categories[selected];
    final accents = [
      const Color(0xff636366),
      const Color(0xff2ba550),
      const Color(0xff5856d6),
      const Color(0xffff375f),
      const Color(0xff8a4df5),
      const Color(0xff3a6df0),
      const Color(0xffff9f0a),
    ];
    void select(int index) {
      final item = categories[index];
      if (item.sections.isEmpty && item.detailBuilder == null) {
        final inner = _editorContext;
        final entries = inner == null
            ? categories
            : [
                for (final group in widget.groupsBuilder(inner))
                  ...group.categories,
              ];
        entries[index].onOpen?.call();
        return;
      }
      setState(() => _selection.value = index);
      _category = item.screenName;
      _editor.currentState?.popUntil((route) => route.isFirst);
      _analytics.show(_category);
    }

    Widget entry(int index) {
      final item = categories[index];
      final active = index == selected;
      final content = Row(
        children: [
          Container(
            width: television ? 28 : 22,
            height: television ? 28 : 22,
            decoration: BoxDecoration(
              color: accents[index % accents.length],
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(
              item.icon,
              size: television ? 17 : 14,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              item.title,
              maxLines: 2,
              style: TextStyle(
                fontSize: television ? 17 : 13.5,
                fontWeight: active ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        ],
      );
      final key = item.rowKey ?? ValueKey('settings-${item.title}');
      final inline = item.sections.isNotEmpty || item.detailBuilder != null;
      Widget snapshot(Widget child) => SnapshotPageLink(
        id: item.id,
        open: item.snapshotEnabled ? () => select(index) : null,
        restore: inline ? () => select(selected) : null,
        child: child,
      );
      if (television) {
        return snapshot(
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: TvAction(
              key: key,
              selected: active,
              quiet: true,
              autofocus: index == 0,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
              onPressed: () => select(index),
              child: content,
            ),
          ),
        );
      }
      return snapshot(
        Padding(
          padding: const EdgeInsets.only(bottom: 2),
          child: Semantics(
            selected: active,
            child: Material(
              color: active
                  ? colors.foreground.withValues(alpha: .09)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              child: InkWell(
                key: key,
                borderRadius: BorderRadius.circular(8),
                onTap: () => select(index),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 7,
                  ),
                  child: content,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return PageContextScope(
      data: PageContextData(pageType: 'settings', title: current.title),
      child: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                television ? 32 : 40,
                television ? 78 : 44,
                television ? 32 : 40,
                24,
              ),
              child: Row(
                key: const ValueKey('settings-split-view'),
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: television ? 232 : 210,
                    child: FocusTraversalGroup(
                      child: SingleChildScrollView(
                        key: const PageStorageKey('settings-categories'),
                        child: Column(
                          children: [
                            for (var i = 0; i < categories.length; i++)
                              entry(i),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: television ? 44 : 40),
                  Expanded(
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 760),
                        child: FocusTraversalGroup(
                          child: Navigator(
                            key: _editor,
                            observers: [_analytics],
                            // Reported as the category it shows.
                            onGenerateRoute: (_) => MaterialPageRoute<void>(
                              settings: const RouteSettings(
                                name: Navigator.defaultRouteName,
                              ),
                              builder: (context) => ValueListenableBuilder<int>(
                                valueListenable: _selection,
                                builder: (context, selected, _) {
                                  _editorContext = context;
                                  final entries = [
                                    for (final group in widget.groupsBuilder(
                                      context,
                                    ))
                                      ...group.categories,
                                  ];
                                  final item =
                                      entries[selected.clamp(
                                        0,
                                        entries.length - 1,
                                      )];
                                  return SnapshotPageContent(
                                    key: ValueKey('settings-content-$selected'),
                                    id: item.id,
                                    child:
                                        item.detailBuilder?.call(context) ??
                                        _SettingsSubPage(
                                          title: item.title,
                                          sections: item.sections,
                                          embedded: true,
                                        ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (widget.action case final action?)
              PositionedDirectional(top: 0, end: 40, child: action),
          ],
        ),
      ),
    );
  }
}
