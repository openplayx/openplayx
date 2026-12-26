import 'dart:ui' show ImageFilter;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart'
    show
        AdaptiveGlass,
        GlassQuality,
        LiquidGlassSettings,
        LiquidGlassWidgets,
        LiquidOval,
        LiquidRoundedRectangle,
        PlatformViewGlassMode;
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../adaptive/app_experience.dart';
import '../../foundations/tokens/app_motion.dart';

/// How a glass surface is drawn, from the richest to the cheapest.
enum GlassMaterial {
  /// Refracts and frosts what lies behind it, like Apple's Liquid Glass.
  liquid,

  /// Blurs what lies behind it.
  frosted,

  /// Translucent fill with a lit rim. Reads nothing back from the screen, so
  /// it stays cheap on television chips.
  flat,
}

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

  /// Denser than [media]: without blur the picture shows through sharply.
  static const flatMedia = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xB83A3A42), Color(0xD01C1C22)],
  );

  static Color tint(BuildContext context, {required bool onMedia}) => onMedia
      ? media
      : ShadTheme.of(context).colorScheme.card.withValues(alpha: .78);

  /// The best material this device draws well. [refract] is false where the
  /// backdrop may be a native view (video), which a shader cannot sample.
  static GlassMaterial materialOf(BuildContext context, {bool refract = true}) {
    // First: Apple TV also reports TargetPlatform.iOS.
    if (AppExperience.isTelevision(context)) return GlassMaterial.flat;
    return refract &&
            _refracts &&
            !(MediaQuery.maybeHighContrastOf(context) ?? false)
        ? GlassMaterial.liquid
        : GlassMaterial.frosted;
  }

  /// Android runs on Skia (see AndroidManifest.xml) and the desktop drivers on
  /// Windows and Linux vary too much, so only Apple devices refract.
  static bool get _refracts =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS) &&
      (debugShadersSupported ?? ImageFilter.isShaderFilterSupported);

  /// The test engine has no shader filters.
  @visibleForTesting
  static bool? debugShadersSupported;

  /// Loads the shaders early, so the first glass does not appear late.
  static Future<void> preload({required bool television}) async {
    if (television || !_refracts) return;
    try {
      await LiquidGlassWidgets.initialize(enablePerformanceMonitor: false);
    } catch (error) {
      // Each surface loads its shader again when it is first shown.
      debugPrint('Glass shaders were not preloaded: $error');
    }
  }
}

/// Bright at the top and fading downwards, like light on a glass edge.
class _GlassRim extends ShapeBorder {
  const _GlassRim(this.shape);
  final OutlinedBorder shape;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;
  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      shape.getInnerPath(rect, textDirection: textDirection);
  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) =>
      shape.getOuterPath(rect, textDirection: textDirection);
  @override
  ShapeBorder scale(double t) => _GlassRim(shape.scale(t) as OutlinedBorder);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    canvas.drawPath(
      shape.getOuterPath(rect.deflate(.6), textDirection: textDirection),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x8CFFFFFF), Color(0x1AFFFFFF)],
        ).createShader(rect),
    );
  }

  @override
  bool operator ==(Object other) => other is _GlassRim && other.shape == shape;
  @override
  int get hashCode => shape.hashCode;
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
    this.gradient,
    this.stroke,
    this.shadow = false,
    this.refract = true,
    this.clear = false,
    this.highlighted = false,
  });
  final Widget child;
  final OutlinedBorder shape;
  final bool onMedia;
  final double blur;
  final EdgeInsetsGeometry? padding;

  /// Fill of the frosted glass, and of the flat one except over imagery;
  /// liquid glass takes its colour from the backdrop. [gradient] wins.
  final Color? color;
  final Gradient? gradient;
  final BorderSide? stroke;
  final bool shadow;

  /// See [Glass.materialOf].
  final bool refract;

  /// Lets the picture behind show through sharply, as on Apple's video
  /// controls. Where glass cannot refract it gets a lit rim instead.
  final bool clear;

  /// Hovered: brightens liquid glass, which ignores [color].
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final content = padding == null
        ? child
        : Padding(padding: padding!, child: child);
    final side =
        stroke ??
        BorderSide(
          color: onMedia
              ? Glass.mediaStroke
              : ShadTheme.of(context).colorScheme.border,
          width: .5,
        );
    final fill = gradient == null
        ? color ?? Glass.tint(context, onMedia: onMedia)
        : null;
    Widget body = switch (Glass.materialOf(context, refract: refract)) {
      GlassMaterial.liquid => _LiquidGlass(
        shape: shape,
        onMedia: onMedia,
        clear: clear,
        highlighted: highlighted,
        child: content,
      ),
      GlassMaterial.frosted => ClipPath(
        clipper: ShapeBorderClipper(shape: shape),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: DecoratedBox(
            decoration: ShapeDecoration(
              color: fill,
              gradient: gradient,
              shape: clear ? _GlassRim(shape) : shape.copyWith(side: side),
            ),
            child: content,
          ),
        ),
      ),
      GlassMaterial.flat => ClipPath(
        clipper: ShapeBorderClipper(shape: shape),
        child: DecoratedBox(
          decoration: ShapeDecoration(
            color: onMedia && gradient == null ? null : fill,
            gradient: onMedia ? gradient ?? Glass.flatMedia : gradient,
            shape: _GlassRim(shape),
          ),
          child: content,
        ),
      ),
    };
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

class _LiquidGlass extends StatelessWidget {
  const _LiquidGlass({
    required this.shape,
    required this.onMedia,
    required this.clear,
    required this.highlighted,
    required this.child,
  });
  final OutlinedBorder shape;
  final bool onMedia, clear, highlighted;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dark = onMedia || ShadTheme.of(context).brightness == Brightness.dark;
    final settings = clear
        ? LiquidGlassSettings.ios27Clear.copyWith(
            // Keeps white icons readable over a bright picture.
            glassColor: const Color(0x2E000000),
            // Shows a native video view instead of black, should one replace
            // the picture while this is on screen.
            platformViewMode: PlatformViewGlassMode.passthrough,
          )
        : dark
        ? LiquidGlassSettings.ios27Dark
        : LiquidGlassSettings.ios27Light.copyWith(
            // Denser than Apple's: muted labels must stay readable over dark
            // posters.
            glassColor: const Color(0xBFF8F8F8),
          );
    return AdaptiveGlass(
      shape: switch (shape) {
        CircleBorder() => const LiquidOval(),
        RoundedRectangleBorder(:final borderRadius) => LiquidRoundedRectangle(
          borderRadius: borderRadius
              .resolve(Directionality.of(context))
              .topLeft
              .x,
        ),
        // Clamped to half the height.
        _ => const LiquidRoundedRectangle(borderRadius: 999),
      },
      settings: highlighted
          ? settings.copyWith(
              glassColor: settings.glassColor.withValues(
                alpha: settings.glassColor.a + .14,
              ),
            )
          : settings,
      quality: GlassQuality.premium,
      child: child,
    );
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
                  highlighted: hover,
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
          highlighted: hover,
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
