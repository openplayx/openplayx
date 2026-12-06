import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../foundations/tokens/app_motion.dart';

/// Apple-style surfaces shared by every device: frosted "glass" that blurs
/// what lies behind it, the solid white pill for the one primary action, and
/// round glass buttons for secondary ones. Over artwork and video the glass is
/// a neutral grey with white content whatever the theme; elsewhere it follows
/// the theme's card colour.
abstract final class Glass {
  /// Neutral translucent grey used over imagery (hero, detail, player).
  static const media = Color(0x52787880);
  static const mediaStroke = Color(0x2EFFFFFF);
  static const mediaForeground = Colors.white;

  static Color tint(BuildContext context, {required bool onMedia}) => onMedia
      ? media
      : ShadTheme.of(context).colorScheme.card.withValues(alpha: .78);
}

class GlassSurface extends StatelessWidget {
  const GlassSurface({
    super.key,
    required this.child,
    this.shape = const StadiumBorder(),
    this.onMedia = true,
    this.blur = 24,
    this.padding,
    this.color,
    this.shadow = false,
  });
  final Widget child;
  final OutlinedBorder shape;
  final bool onMedia;
  final double blur;
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final bool shadow;

  @override
  Widget build(BuildContext context) {
    final stroke = onMedia
        ? Glass.mediaStroke
        : ShadTheme.of(context).colorScheme.border;
    Widget body = ClipPath(
      clipper: ShapeBorderClipper(shape: shape),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: DecoratedBox(
          decoration: ShapeDecoration(
            color: color ?? Glass.tint(context, onMedia: onMedia),
            shape: shape.copyWith(side: BorderSide(color: stroke, width: .5)),
          ),
          child: padding == null
              ? child
              : Padding(padding: padding!, child: child),
        ),
      ),
    );
    if (shadow) {
      body = DecoratedBox(
        decoration: ShapeDecoration(
          shape: shape,
          shadows: const [
            BoxShadow(
              color: Color(0x40000000),
              blurRadius: 24,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: body,
      );
    }
    return body;
  }
}

/// Pointer/keyboard target with hover and press feedback and no ink splash.
class _Pressable extends StatefulWidget {
  const _Pressable({
    required this.builder,
    required this.onPressed,
    this.label,
    this.tooltip,
  });
  final Widget Function(bool hover, bool pressed) builder;
  final VoidCallback? onPressed;
  final String? label;
  final String? tooltip;

  @override
  State<_Pressable> createState() => _PressableState();
}

class _PressableState extends State<_Pressable> {
  bool _hover = false, _pressed = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null;
    Widget child = Semantics(
      button: true,
      enabled: enabled,
      label: widget.label,
      child: FocusableActionDetector(
        enabled: enabled,
        mouseCursor: enabled ? SystemMouseCursors.click : MouseCursor.defer,
        onShowHoverHighlight: (v) => setState(() => _hover = v),
        onShowFocusHighlight: (v) => setState(() => _hover = v),
        shortcuts: const {
          SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
          SingleActivator(LogicalKeyboardKey.space): ActivateIntent(),
        },
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              widget.onPressed?.call();
              return null;
            },
          ),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
          onTapCancel: () => setState(() => _pressed = false),
          onTapUp: (_) => setState(() => _pressed = false),
          onTap: widget.onPressed,
          child: AnimatedScale(
            scale: _pressed ? .96 : 1,
            duration: AppMotion.duration(context, AppMotion.feedback),
            child: widget.builder(_hover && enabled, _pressed),
          ),
        ),
      ),
    );
    if (widget.tooltip != null) {
      child = Tooltip(message: widget.tooltip!, child: child);
    }
    return child;
  }
}

/// The one primary action of a screen (播放 / 继续播放): a solid light pill
/// with dark content. [glass] gives the secondary, translucent variant.
class PillButton extends StatelessWidget {
  const PillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.glass = false,
    this.onMedia = true,
    this.height = 44,
    this.fontSize = 16,
    this.expand = false,
    this.padding = const EdgeInsets.symmetric(horizontal: 22),
  });
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool glass, onMedia, expand;
  final double height, fontSize;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final solid = onMedia ? Colors.white : colors.foreground;
    final onSolid = onMedia ? const Color(0xFF111113) : colors.background;
    final foreground = glass
        ? (onMedia ? Glass.mediaForeground : colors.foreground)
        : onSolid;
    return _Pressable(
      onPressed: onPressed,
      label: label,
      builder: (hover, _) {
        final content = Padding(
          padding: padding,
          child: Row(
            mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: fontSize + 2, color: foreground),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: foreground,
                    fontSize: fontSize,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        );
        final body = SizedBox(height: height, child: content);
        return Opacity(
          opacity: onPressed == null ? .5 : 1,
          child: glass
              ? GlassSurface(
                  onMedia: onMedia,
                  color: hover
                      ? Glass.tint(
                          context,
                          onMedia: onMedia,
                        ).withValues(alpha: .7)
                      : null,
                  child: body,
                )
              : AnimatedContainer(
                  duration: AppMotion.duration(context, AppMotion.feedback),
                  decoration: ShapeDecoration(
                    shape: const StadiumBorder(),
                    color: hover ? solid.withValues(alpha: .86) : solid,
                  ),
                  child: body,
                ),
        );
      },
    );
  }
}

/// Round glass button with a single icon (详情, ⋯, player transport).
class GlassIconButton extends StatelessWidget {
  const GlassIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.tooltip,
    this.size = 44,
    this.iconSize,
    this.onMedia = true,
    this.selected = false,
  });
  final IconData icon;
  final VoidCallback? onPressed;
  final String tooltip;
  final double size;
  final double? iconSize;
  final bool onMedia;

  /// Shown as a solid light circle (an open menu's button).
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final foreground = selected
        ? (onMedia ? const Color(0xFF111113) : colors.background)
        : (onMedia ? Glass.mediaForeground : colors.foreground);
    return _Pressable(
      onPressed: onPressed,
      label: tooltip,
      tooltip: tooltip,
      builder: (hover, _) {
        final glyph = SizedBox.square(
          dimension: size,
          child: Icon(icon, size: iconSize ?? size * .48, color: foreground),
        );
        if (selected) {
          return DecoratedBox(
            decoration: ShapeDecoration(
              shape: const CircleBorder(),
              color: onMedia ? Colors.white : colors.foreground,
            ),
            child: glyph,
          );
        }
        return GlassSurface(
          shape: const CircleBorder(),
          onMedia: onMedia,
          color: hover
              ? Glass.tint(context, onMedia: onMedia).withValues(alpha: .7)
              : null,
          child: glyph,
        );
      },
    );
  }
}

/// Carousel position: small dots with the current one stretched into a bar.
class PageDots extends StatelessWidget {
  const PageDots({
    super.key,
    required this.count,
    required this.index,
    this.onSelected,
    this.dot = 6,
    this.color = Colors.white,
  });
  final int count, index;
  final ValueChanged<int>? onSelected;
  final double dot;
  final Color color;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (var i = 0; i < count; i++)
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onSelected == null ? null : () => onSelected!(i),
          child: MouseRegion(
            cursor: onSelected == null
                ? MouseCursor.defer
                : SystemMouseCursors.click,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: dot / 2, vertical: 6),
              child: AnimatedContainer(
                duration: AppMotion.duration(context, AppMotion.panel),
                width: i == index ? dot * 3 : dot,
                height: dot,
                decoration: BoxDecoration(
                  color: i == index ? color : color.withValues(alpha: .4),
                  borderRadius: BorderRadius.circular(dot / 2),
                ),
              ),
            ),
          ),
        ),
    ],
  );
}
