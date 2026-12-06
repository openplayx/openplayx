import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/rendering.dart';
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
    this.padding = const EdgeInsets.all(12),
    this.shape,
    this.focusScale = 1.06,
  }) : builder = null;

  /// An artwork tile: scales up when focused and lets [builder] show it.
  const TvAction.lift({
    super.key,
    required Widget Function(bool focused) this.builder,
    required this.onPressed,
    this.label,
    this.autofocus = false,
    this.focusNode,
    this.focusScale = 1.08,
  }) : child = null,
       selected = false,
       primary = false,
       padding = EdgeInsets.zero,
       shape = null;

  final Widget? child;
  final Widget Function(bool focused)? builder;
  final VoidCallback? onPressed;
  final String? label;
  final bool autofocus, selected, primary;
  final FocusNode? focusNode;
  final double focusScale;
  final EdgeInsetsGeometry padding;

  /// Outline of the fill; rounded rectangle by default.
  final OutlinedBorder? shape;

  @override
  State<TvAction> createState() => _TvActionState();
}

class _TvActionState extends State<TvAction> {
  bool _focused = false;

  void _focusChanged(bool value) {
    setState(() => _focused = value);
    if (!value) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_focused) return;
      final target = context.findRenderObject();
      final viewport = target == null
          ? null
          : RenderAbstractViewport.maybeOf(target);
      var leading = false;
      if (target is RenderBox && viewport is RenderBox) {
        final origin = target.localToGlobal(Offset.zero, ancestor: viewport);
        leading = origin.dx < 0 || origin.dy < 0;
      }
      Scrollable.ensureVisible(
        context,
        alignmentPolicy: leading
            ? ScrollPositionAlignmentPolicy.keepVisibleAtStart
            : ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
        duration: AppMotion.duration(context, AppMotion.feedback),
        alignment: .35,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final enabled = widget.onPressed != null;
    final foreground = !enabled
        ? colors.mutedForeground
        : _focused
        ? colors.background
        : colors.foreground;
    return MergeSemantics(
      child: Semantics(
        button: true,
        enabled: widget.onPressed != null,
        selected: widget.selected,
        label: widget.label,
        onTap: widget.onPressed,
        child: Focus(
          // Consume activation here, before the global select-as-enter fallback.
          onKeyEvent: (_, event) {
            if (!{
              LogicalKeyboardKey.select,
              LogicalKeyboardKey.enter,
              LogicalKeyboardKey.space,
              LogicalKeyboardKey.gameButtonA,
            }.contains(event.logicalKey)) {
              return KeyEventResult.ignored;
            }
            if (event is KeyDownEvent) widget.onPressed?.call();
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
                              ? colors.foreground
                              : widget.selected
                              ? colors.foreground.withValues(alpha: .14)
                              : widget.primary
                              ? colors.foreground.withValues(alpha: .2)
                              : Colors.transparent,
                          shape:
                              widget.shape ??
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  TvStyle.radius,
                                ),
                              ),
                          shadows: _focused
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
