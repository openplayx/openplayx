import 'dart:async';
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../../../shared/foundations/icons/app_icons.dart';

import '../../../shared/components/surfaces/media_canvas.dart';

import '../../navigation/app_destination.dart';
import '../../../shared/adaptations/tv/tv_action.dart';
import '../../../shared/foundations/tokens/app_motion.dart';

/// Television navigation: a compact current-page entry when collapsed and
/// a full-height frosted sidebar while focused. Remote targets stay laid out
/// so Left from content can reach the selected item without an extra tap.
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
  State<TvNavigation> createState() => _TvNavigationState();
}

class _TvNavigationState extends State<TvNavigation> {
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
    if (delta == 0) return KeyEventResult.ignored;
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

  void _select(int index) {
    widget.onSelected(index);
    // A newly mounted page may autofocus its own controls. Keep the remote
    // on the selected tab until the viewer explicitly moves to the content.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // New pages register their own autofocus callbacks during this frame.
      // Restore the selected navigation item after those callbacks have run.
      scheduleMicrotask(() {
        if (mounted) _nodes[index].requestFocus();
      });
    });
  }

  /// Entering the sidebar lands on the current page's item, wherever the
  /// remote came from, as on tvOS.
  void _focusChanged(bool focused) {
    if (focused && !_open) {
      final current = _nodes[widget.selected];
      if (!current.hasPrimaryFocus) current.requestFocus();
    }
    if (_open != focused) {
      setState(() => _open = focused);
      widget.onExpandedChanged?.call(focused);
    }
  }

  @override
  void dispose() {
    for (final node in _nodes) {
      node.dispose();
    }
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final duration = AppMotion.duration(context, AppMotion.panel);
    final current = AppDestination.values[widget.selected];
    final settings = current == AppDestination.settings;
    final inset = settings ? 26.7 : 20.0;
    return SizedBox(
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
                      // Keep remote targets laid out while collapsed. Directional focus
                      // opens the panel; hidden controls never receive pointer taps.
                      IgnorePointer(
                        ignoring: !_open,
                        child: ExcludeSemantics(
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
                                          key: const ValueKey('tv-nav-search'),
                                          focusNode: _search,
                                          onPressed: widget.onSearch,
                                          label: AppLocalizations.of(context)
                                              .searchLibrary,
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
                                                  AppLocalizations.of(context)
                                                      .searchLibrary,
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
                                            label: destination.label(context),
                                            shape: const StadiumBorder(),
                                            onPressed: () =>
                                                _select(destination.index),
                                            padding: const EdgeInsets.symmetric(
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
                                                    destination.label(context),
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                      fontSize: 19,
                                                      fontWeight:
                                                          FontWeight.w600,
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
                              label: current.label(context),
                              primary: true,
                              shape: const StadiumBorder(),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              onPressed: () =>
                                  _nodes[widget.selected].requestFocus(),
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
    );
  }
}
