import 'dart:async';
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../../../shared/foundations/icons/app_icons.dart';

import '../../../shared/components/surfaces/media_canvas.dart';

import '../../navigation/app_destination.dart';
import '../../../shared/adaptations/tv/tv_action.dart';
import '../../../shared/adaptations/tv/tv_focus_guard.dart';
import '../../../shared/foundations/theme/app_theme.dart';
import '../../../shared/foundations/tokens/app_motion.dart';

/// Television navigation: a compact current-page entry when collapsed and a
/// full-height frosted sidebar when the viewer opens it, with Left at the
/// page's edge or Select on the entry. Focus passing by never opens it, and
/// choosing a page closes it and hands the remote to that page.
class TvNavigation extends StatefulWidget {
  const TvNavigation({
    super.key,
    required this.selected,
    required this.onSelected,
    this.onSearch,
    this.onExpandedChanged,
  });
  final int selected;
  final ValueChanged<int> onSelected;
  final VoidCallback? onSearch;
  final ValueChanged<bool>? onExpandedChanged;

  static const _railWidth = 76.0;
  static const _margin = 14.0;

  /// Leading space the collapsed rail occupies.
  static const reserved = _railWidth + _margin;

  @override
  State<TvNavigation> createState() => TvNavigationState();
}

class TvNavigationState extends State<TvNavigation> {
  final _nodes = [
    for (final destination in AppDestination.values)
      FocusNode(debugLabel: 'TV navigation ${destination.name}'),
  ];
  bool _open = false;
  final _search = FocusNode(debugLabel: 'TV navigation search');

  KeyEventResult _navigate(FocusNode _, KeyEvent event) {
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    final delta = event.logicalKey == LogicalKeyboardKey.arrowDown
        ? 1
        : event.logicalKey == LogicalKeyboardKey.arrowUp
        ? -1
        : 0;
    final right = event.logicalKey == LogicalKeyboardKey.arrowRight;
    if (!_open) {
      // On the collapsed entry: Left opens it, Right and Down go back.
      if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
        if (event is KeyDownEvent) open();
      } else if (right || delta > 0) {
        _returnToPage();
      } else if (delta == 0) {
        return KeyEventResult.ignored;
      }
      return KeyEventResult.handled;
    }
    if (right) close();
    if (delta == 0) {
      return right || event.logicalKey == LogicalKeyboardKey.arrowLeft
          ? KeyEventResult.handled
          : KeyEventResult.ignored;
    }
    final index = _nodes.indexWhere((node) => node.hasFocus);
    if (_search.hasFocus) {
      if (delta > 0) _nodes.first.requestFocus();
    } else if (index >= 0) {
      if (index == 0 && delta < 0 && widget.onSearch != null) {
        _search.requestFocus();
      } else {
        _nodes[(index + delta).clamp(0, _nodes.length - 1)].requestFocus();
      }
    }
    return KeyEventResult.handled;
  }

  /// Only [leavePage] focuses it, so it never comes before the page's header.
  final _toggle = FocusNode(
    debugLabel: 'TV navigation toggle',
    skipTraversal: true,
  );
  FocusNode? _returnTo;

  /// Focus has reached an item since the sidebar opened.
  bool _entered = false;

  /// Opens the sidebar on the current page's item, as on tvOS.
  void open() {
    if (_open) return;
    final focus = FocusManager.instance.primaryFocus;
    if (!identical(focus, _toggle)) _returnTo = focus;
    _setOpen(true);
    // The items take focus only once the open sidebar is built.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_open) return;
      _nodes[widget.selected].requestFocus();
      scheduleMicrotask(() => _entered = _open);
    });
  }

  /// Closes the sidebar and returns the remote to the page. Returns false
  /// when it was not open.
  bool close() {
    if (!_open) return false;
    _setOpen(false);
    _returnToPage();
    return true;
  }

  void _setOpen(bool value) {
    setState(() {
      _open = value;
      _entered = false;
    });
    widget.onExpandedChanged?.call(value);
  }

  /// Moves the remote from the page's edge to the navigation: Left opens the
  /// sidebar, Up reaches the collapsed entry. Returns false for other keys and
  /// while the page itself has no focus to move.
  bool leavePage(LogicalKeyboardKey key) {
    final left = key == LogicalKeyboardKey.arrowLeft;
    if (_open || !left && key != LogicalKeyboardKey.arrowUp) return false;
    final focus = FocusManager.instance.primaryFocus;
    if (focus == null || focus is FocusScopeNode) {
      if (left) open();
      return left;
    }
    if (focus.focusInDirection(
      left ? TraversalDirection.left : TraversalDirection.up,
    )) {
      return true;
    }
    if (left) {
      open();
    } else if (!_scrolledDown(focus)) {
      _returnTo = focus;
      _toggle.requestFocus();
    } else {
      return false;
    }
    return true;
  }

  /// Text above the first control is scrolled into view before Up leaves.
  bool _scrolledDown(FocusNode focus) {
    final position = Scrollable.maybeOf(
      focus.context!,
      axis: Axis.vertical,
    )?.position;
    return position != null && position.extentBefore > 1;
  }

  void _returnToPage() {
    final target = _returnTo;
    _returnTo = null;
    if (target?.context != null && target!.canRequestFocus) {
      target.requestFocus();
    } else {
      // TvFocusGuard finds the page's own control.
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }

  void _select(int index) {
    if (index != widget.selected) _returnTo = null;
    widget.onSelected(index);
    close();
  }

  void _searchLibrary() {
    close();
    widget.onSearch!();
  }

  void _focusChanged(bool focused) {
    // A pointer or a new page took the focus away.
    if (!focused && _open && _entered) _setOpen(false);
  }

  @override
  void dispose() {
    for (final node in _nodes) {
      node.dispose();
    }
    _search.dispose();
    _toggle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final duration = AppMotion.duration(context, AppMotion.panel);
    final current = AppDestination.values[widget.selected];
    final settings = current == AppDestination.settings;
    final inset = settings ? 26.7 : 20.0;
    final theme = ShadTheme.of(context);
    // The panel and its entry are dark in every theme, as they float over
    // artwork.
    return TvPageChrome(
      child: ShadTheme(
        data: theme.brightness == Brightness.light ? AppTheme.dark : theme,
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height,
          child: MediaCanvas(
            background: false,
            child: SafeArea(
              left: !settings,
              top: !settings,
              bottom: !settings,
              right: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(inset, inset, 0, inset),
                child: Focus(
                  canRequestFocus: false,
                  skipTraversal: true,
                  onFocusChange: _focusChanged,
                  onKeyEvent: _navigate,
                  child: FocusTraversalGroup(
                    child: SizedBox(
                      width: _open ? 252 : 172,
                      child: Stack(
                        children: [
                          // Hidden items take no focus, so the remote can never end
                          // up in a collapsed sidebar.
                          IgnorePointer(
                            ignoring: !_open,
                            child: ExcludeSemantics(
                              excluding: !_open,
                              child: ExcludeFocus(
                                excluding: !_open,
                                child: AnimatedOpacity(
                                  opacity: _open ? 1 : 0,
                                  duration: duration,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(24),
                                    child: BackdropFilter(
                                      filter: ImageFilter.blur(
                                        sigmaX: 24,
                                        sigmaY: 24,
                                      ),
                                      child: Container(
                                        height: double.infinity,
                                        width: 252,
                                        color: const Color(0xD92A2A2E),
                                        padding: const EdgeInsets.all(12),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.stretch,
                                          children: [
                                            const Padding(
                                              padding: EdgeInsets.fromLTRB(
                                                14,
                                                14,
                                                14,
                                                24,
                                              ),
                                              child: Text(
                                                'OpenPlayX',
                                                style: TextStyle(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                            if (widget.onSearch != null)
                                              TvAction(
                                                key: const ValueKey(
                                                  'tv-nav-search',
                                                ),
                                                focusNode: _search,
                                                onPressed: _searchLibrary,
                                                label: AppLocalizations.of(
                                                  context,
                                                ).searchLibrary,
                                                shape: const StadiumBorder(),
                                                child: Row(
                                                  children: [
                                                    const Icon(
                                                      AppIcons.search,
                                                      size: 22,
                                                    ),
                                                    const SizedBox(width: 14),
                                                    Expanded(
                                                      child: Text(
                                                        AppLocalizations.of(
                                                          context,
                                                        ).searchLibrary,
                                                        style: const TextStyle(
                                                          fontSize: 18,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            for (final destination
                                                in AppDestination.values)
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                  bottom: 6,
                                                ),
                                                child: TvAction(
                                                  key: ValueKey(
                                                    'tv-nav-${destination.name}',
                                                  ),
                                                  focusNode:
                                                      _nodes[destination.index],
                                                  selected:
                                                      widget.selected ==
                                                      destination.index,
                                                  label: destination.label(
                                                    context,
                                                  ),
                                                  shape: const StadiumBorder(),
                                                  onPressed: () => _select(
                                                    destination.index,
                                                  ),
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 16,
                                                        vertical: 12,
                                                      ),
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                        destination.icon,
                                                        size: 22,
                                                      ),
                                                      const SizedBox(width: 14),
                                                      Expanded(
                                                        child: Text(
                                                          destination.label(
                                                            context,
                                                          ),
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 19,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          if (!_open)
                            Align(
                              alignment: AlignmentDirectional.topStart,
                              child: DecoratedBox(
                                // Keep the current-page entry readable over light
                                // settings and source pages as well as artwork.
                                decoration: const ShapeDecoration(
                                  color: Color(0xC02A2A2E),
                                  shape: StadiumBorder(),
                                ),
                                child: TvAction(
                                  key: const ValueKey('tv-nav-toggle'),
                                  focusNode: _toggle,
                                  label: current.label(context),
                                  primary: true,
                                  shape: const StadiumBorder(),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  onPressed: open,
                                  child: ExcludeSemantics(
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(AppIcons.back, size: 16),
                                        const SizedBox(width: 8),
                                        Icon(current.icon, size: 20),
                                        const SizedBox(width: 8),
                                        Flexible(
                                          child: Text(
                                            current.label(context),
                                            maxLines: 1,
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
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
              ),
            ),
          ),
        ),
      ),
    );
  }
}
