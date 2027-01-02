import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../foundations/tokens/app_motion.dart';
import 'tv_style.dart';

/// One remote target: visible focus, single activation, and scroll-into-view.
/// Descendants are excluded from traversal so a tile never has two stops.
///
/// Focus follows tvOS: the focused control turns solid light with dark
/// content and grows slightly; [selected] (the current choice) and [primary]
/// (the screen's main action) are quiet translucent fills, so focus and
/// selection never look alike. Artwork tiles use [TvAction.lift]: no fill,
/// the tile itself draws its raised state from the focus it is given.
class TvAction extends StatefulWidget {
  const TvAction({
    super.key,
    required Widget this.child,
    required this.onPressed,
    this.label,
    this.autofocus = false,
    this.focusNode,
    this.selected = false,
    this.primary = false,
    this.quiet = false,
    this.padding = const EdgeInsets.all(12),
    this.shape,
    this.focusScale = 1.06,
  }) : builder = null,
       onLongPress = null;

  /// An artwork tile: scales up when focused and lets [builder] show it.
  const TvAction.lift({
    super.key,
    required Widget Function(bool focused) this.builder,
    required this.onPressed,
    this.onLongPress,
    this.label,
    this.autofocus = false,
    this.focusNode,
    this.focusScale = artworkFocusScale,
  }) : child = null,
       selected = false,
       primary = false,
       quiet = false,
       padding = EdgeInsets.zero,
       shape = null;

  static const artworkFocusScale = 1.08;

  final Widget? child;
  final Widget Function(bool focused)? builder;
  final VoidCallback? onPressed;

  /// Holding OK, or the remote's menu key. [onPressed] then waits for the
  /// key to be released.
  final VoidCallback? onLongPress;
  final String? label;
  final bool autofocus, selected, primary;

  /// List rows: focus is the theme's accent fill with a ring and unchanged
  /// content colors, like the other platforms, instead of the solid light fill.
  final bool quiet;
  final FocusNode? focusNode;
  final double focusScale;
  final EdgeInsetsGeometry padding;

  /// Outline of the fill; rounded rectangle by default.
  final OutlinedBorder? shape;

  @override
  State<TvAction> createState() => _TvActionState();
}

class _TvActionState extends State<TvAction> {
  static const _holdTime = Duration(milliseconds: 600);
  bool _focused = false;
  Timer? _hold;

  @override
  void dispose() {
    _hold?.cancel();
    super.dispose();
  }

  /// A remote without repeat events still reports when OK is released, so
  /// the time since it went down decides.
  void _confirmKey(KeyEvent event) {
    final longPress = widget.onLongPress;
    if (longPress == null) {
      if (event is KeyDownEvent) widget.onPressed?.call();
      return;
    }
    if (event is KeyDownEvent) {
      _hold?.cancel();
      _hold = Timer(_holdTime, () {
        _hold = null;
        if (mounted && _focused) longPress();
      });
    } else if (event is KeyUpEvent && _hold != null) {
      _hold!.cancel();
      _hold = null;
      widget.onPressed?.call();
    }
  }

  void _focusChanged(bool value) {
    setState(() => _focused = value);
    if (!value) {
      _hold?.cancel();
      _hold = null;
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_focused) return;
      // Shelves nest in the page's list and each may need to scroll either
      // way; a policy does nothing where the tile is already past its edge.
      for (final policy in const [
        ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
        ScrollPositionAlignmentPolicy.keepVisibleAtStart,
      ]) {
        Scrollable.ensureVisible(
          context,
          alignmentPolicy: policy,
          duration: AppMotion.duration(context, AppMotion.feedback),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final enabled = widget.onPressed != null;
    final foreground = !enabled
        ? colors.mutedForeground
        : _focused && !widget.quiet
        ? colors.background
        : colors.foreground;
    return MergeSemantics(
      child: Semantics(
        button: true,
        enabled: widget.onPressed != null,
        selected: widget.selected,
        label: widget.label,
        onTap: widget.onPressed,
        onLongPress: widget.onLongPress,
        child: Focus(
          // Consume activation here, before the global select-as-enter fallback.
          onKeyEvent: (_, event) {
            if (widget.onLongPress != null &&
                event.logicalKey == LogicalKeyboardKey.contextMenu) {
              if (event is KeyDownEvent) widget.onLongPress!();
              return KeyEventResult.handled;
            }
            if (!{
              LogicalKeyboardKey.select,
              LogicalKeyboardKey.enter,
              LogicalKeyboardKey.space,
              LogicalKeyboardKey.gameButtonA,
            }.contains(event.logicalKey)) {
              return KeyEventResult.ignored;
            }
            _confirmKey(event);
            return KeyEventResult.handled;
          },
          canRequestFocus: false,
          skipTraversal: true,
          child: FocusableActionDetector(
            enabled: widget.onPressed != null,
            autofocus: widget.autofocus,
            focusNode: widget.focusNode,
            onFocusChange: _focusChanged,
            actions: {
              ActivateIntent: CallbackAction<ActivateIntent>(
                onInvoke: (_) {
                  widget.onPressed?.call();
                  return null;
                },
              ),
            },
            child: GestureDetector(
              onTap: widget.onPressed,
              onLongPress: widget.onLongPress,
              behavior: HitTestBehavior.opaque,
              child: widget.builder != null
                  ? AnimatedScale(
                      scale: _focused ? widget.focusScale : 1,
                      duration: AppMotion.duration(context, AppMotion.feedback),
                      child: ExcludeFocus(child: widget.builder!(_focused)),
                    )
                  : AnimatedScale(
                      scale: _focused ? widget.focusScale : 1,
                      duration: AppMotion.duration(context, AppMotion.feedback),
                      child: AnimatedContainer(
                        duration: AppMotion.duration(
                          context,
                          AppMotion.feedback,
                        ),
                        padding: widget.padding,
                        decoration: ShapeDecoration(
                          color: !enabled
                              ? colors.muted
                              : _focused
                              ? (widget.quiet
                                    ? colors.accent
                                    : colors.foreground)
                              : widget.selected
                              ? colors.foreground.withValues(alpha: .14)
                              : widget.primary
                              ? colors.foreground.withValues(alpha: .2)
                              : Colors.transparent,
                          shape: () {
                            final base =
                                widget.shape ??
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    TvStyle.radius,
                                  ),
                                );
                            return _focused && widget.quiet
                                ? base.copyWith(
                                    side: BorderSide(
                                      color: colors.foreground,
                                      width: 2,
                                    ),
                                  )
                                : base;
                          }(),
                          shadows: _focused && !widget.quiet
                              ? const [
                                  BoxShadow(
                                    color: Color(0x73000000),
                                    blurRadius: 24,
                                    offset: Offset(0, 10),
                                  ),
                                ]
                              : const [],
                        ),
                        child: DefaultTextStyle.merge(
                          style: TextStyle(color: foreground),
                          child: IconTheme.merge(
                            data: IconThemeData(color: foreground),
                            child: ExcludeFocus(child: widget.child!),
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
