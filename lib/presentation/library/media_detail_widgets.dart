part of 'media_detail_page.dart';

// Palette, measurements and the private building blocks of the detail
// page; the page itself lays them out.

/// Detail surfaces and text follow the application's selected palette.
abstract final class _C {
  static Color base(BuildContext c) => ShadTheme.of(c).colorScheme.background;
  // A white tint washes out artwork sooner than a dark tint. Keep more of
  // the image in light mode while retaining contrast beneath page content.
  static bool light(BuildContext c) =>
      ShadTheme.of(c).brightness == Brightness.light;
  static Color text(BuildContext c) => ShadTheme.of(c).colorScheme.foreground;
  static Color body(BuildContext c) => text(c).withValues(alpha: .92);
  static Color secondary(BuildContext c) => text(c).withValues(alpha: .85);
  static Color muted(BuildContext c) =>
      ShadTheme.of(c).colorScheme.mutedForeground;
  static Color surface(BuildContext c) => ShadTheme.of(c).colorScheme.card;
  static Color mutedSurface(BuildContext c) =>
      ShadTheme.of(c).colorScheme.muted;
  static Color border(BuildContext c) => ShadTheme.of(c).colorScheme.border;
  static Color glass(BuildContext c) => text(c).withValues(alpha: .22);
  static Color glassHover(BuildContext c) => text(c).withValues(alpha: .30);
  static Color chip(BuildContext c) => text(c).withValues(alpha: .12);
  static Color chipHover(BuildContext c) => text(c).withValues(alpha: .20);
}

/// Measurements taken from the reference design (logical pixels).
abstract final class _M {
  static const gutter = 24.0;
  static const columnInset = 6.0;
  static const rightPadding = 40.0;
  static const buttonHeight = 35.0;
  static const sectionGap = 36.0;
  static const headerGap = 16.0;
  static const posterWidth = 110.0;
  static const posterGap = 16.0;
  static const avatar = 80.0;
  static const avatarGap = 12.0;
  static const stillWidth = 248.0;
  static const stillGap = 16.0;
  static const cardRadius = 10.0;
  static const episodeChunk = 10;
}

TextStyle _sectionTitle(BuildContext context) => TextStyle(
  color: _C.text(context),
  fontSize: 15,
  fontWeight: FontWeight.w600,
  height: 1.3,
);

/// The page background: the artwork scaled up and blurred into a colour wash,
/// tinted for readable text in the selected theme.
class _Wash extends StatelessWidget {
  const _Wash({required this.service, required this.art});
  final ArtworkService service;
  final ArtworkDescriptor? art;

  @override
  Widget build(BuildContext context) {
    if (art == null) {
      return DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [ShadTheme.of(context).colorScheme.card, _C.base(context)],
          ),
        ),
      );
    }
    return RepaintBoundary(
      // Blur paints beyond its layout bounds. Keep the wash (including its
      // tint) inside the page while an interactive back gesture translates it.
      child: ClipRect(
        child: Stack(
          fit: StackFit.expand,
          children: [
            ImageFiltered(
              imageFilter: ui.ImageFilter.blur(
                sigmaX: 70,
                sigmaY: 70,
                tileMode: TileMode.mirror,
              ),
              child: MetadataArtwork(
                service: service,
                artwork: art!,
                cacheWidth: 96,
                fadeIn: true,
                placeholder: ColoredBox(color: _C.base(context)),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    _C
                        .base(context)
                        .withValues(alpha: _C.light(context) ? .60 : .78),
                    _C
                        .base(context)
                        .withValues(alpha: _C.light(context) ? .86 : .94),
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

/// The full-width backdrop, fading out at the bottom into the wash and
/// tinted bottom-left where the title and buttons sit.
class _Hero extends StatelessWidget {
  const _Hero({required this.service, required this.art});
  final ArtworkService service;
  final ArtworkDescriptor art;

  @override
  Widget build(BuildContext context) {
    // Television chips share little memory with their GPU. A full-screen mask,
    // a cross-fade and a larger decode each need further full-screen buffers,
    // which stalled an LG TV for seconds. The page's own gradient covers the
    // bottom edge there.
    final television = AppExperience.isTelevision(context);
    final picture = Stack(
      fit: StackFit.expand,
      children: [
        MetadataArtwork(
          service: service,
          artwork: art,
          alignment: const Alignment(0, -0.35),
          cacheWidth: television ? 1920 : null,
          fadeIn: !television,
          placeholder: const SizedBox.shrink(),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                _C
                    .base(context)
                    .withValues(alpha: _C.light(context) ? .32 : .6),
                _C
                    .base(context)
                    .withValues(alpha: _C.light(context) ? .08 : .25),
                _C
                    .base(context)
                    .withValues(alpha: _C.light(context) ? .68 : .85),
              ],
              stops: [0, 0.3, 1],
            ),
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(-0.85, 0.75),
              radius: 1.0,
              colors: [
                _C
                    .base(context)
                    .withValues(alpha: _C.light(context) ? .45 : .65),
                _C.base(context).withValues(alpha: 0),
              ],
            ),
          ),
        ),
      ],
    );
    return RepaintBoundary(
      child: television
          ? picture
          : ShaderMask(
              blendMode: BlendMode.dstIn,
              shaderCallback: (rect) => const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFFFFFFF),
                  Color(0xFFFFFFFF),
                  Color(0x00FFFFFF),
                ],
                stops: [0, 0.6, 1],
              ).createShader(rect),
              child: picture,
            ),
    );
  }
}

// ---------------------------------------------------------------- controls

/// Hover/focus/press handling shared by the page's custom controls.
class _Pressable extends StatefulWidget {
  const _Pressable({
    required this.onPressed,
    required this.builder,
    this.semanticLabel,
  });
  final VoidCallback? onPressed;
  final Widget Function(bool highlighted) builder;
  final String? semanticLabel;

  @override
  State<_Pressable> createState() => _PressableState();
}

class _PressableState extends State<_Pressable> {
  bool _hover = false;
  bool _focus = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null;
    return Semantics(
      button: enabled,
      enabled: widget.semanticLabel == null ? null : enabled,
      label: widget.semanticLabel,
      child: FocusableActionDetector(
        enabled: enabled,
        mouseCursor: enabled ? SystemMouseCursors.click : MouseCursor.defer,
        onShowHoverHighlight: (v) => setState(() => _hover = v),
        onShowFocusHighlight: (v) => setState(() => _focus = v),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) => widget.onPressed?.call(),
          ),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onPressed,
          child: widget.builder(enabled && (_hover || _focus)),
        ),
      ),
    );
  }
}

/// Frosted translucent pill used for play and the icon actions.
class _GlassButton extends StatelessWidget {
  const _GlassButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.height = _M.buttonHeight,
    this.width,
    this.tooltip,
    this.semanticLabel,
  });
  final VoidCallback? onPressed;
  final Widget child;
  final double height;
  final double? width;
  final String? tooltip;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final button = _Pressable(
      onPressed: onPressed,
      semanticLabel: semanticLabel ?? tooltip,
      builder: (hover) => GlassSurface(
        onMedia: false,
        blur: 18,
        highlighted: hover,
        color: hover ? _C.glassHover(context) : _C.glass(context),
        stroke: BorderSide(color: _C.border(context)),
        child: Container(
          width: width,
          constraints: BoxConstraints(minHeight: height),
          alignment: Alignment.center,
          child: Opacity(opacity: onPressed == null ? 0.45 : 1, child: child),
        ),
      ),
    );
    return tooltip == null ? button : Tooltip(message: tooltip, child: button);
  }
}

/// Round dark button floating over the artwork (back, more).
class _CircleButton extends StatelessWidget {
  const _CircleButton({
    super.key,
    required this.icon,
    this.tooltip,
    required this.onPressed,
    this.iconSize = 22,
  });
  final IconData icon;
  final String? tooltip;
  final VoidCallback onPressed;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final button = _Pressable(
      onPressed: onPressed,
      semanticLabel: tooltip,
      builder: (hover) => GlassSurface(
        shape: const CircleBorder(),
        onMedia: false,
        blur: 16,
        highlighted: hover,
        color: _C.surface(context).withValues(alpha: hover ? .92 : .76),
        stroke: BorderSide(color: _C.border(context)),
        child: SizedBox.square(
          dimension: 36,
          child: Icon(icon, size: iconSize, color: _C.text(context)),
        ),
      ),
    );
    return tooltip == null ? button : Tooltip(message: tooltip!, child: button);
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    super.key,
    required this.label,
    this.onPressed,
    this.selected = false,
    this.bold = false,
  });
  final String label;
  final VoidCallback? onPressed;
  final bool selected;
  final bool bold;

  @override
  Widget build(BuildContext context) => _Pressable(
    onPressed: onPressed,
    semanticLabel: label,
    builder: (hover) => AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      constraints: const BoxConstraints(minHeight: 30, minWidth: 56),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      decoration: BoxDecoration(
        color: selected || hover ? _C.chipHover(context) : _C.chip(context),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: selected ? _C.text(context) : _C.secondary(context),
          fontSize: 13.5,
          fontWeight: bold ? FontWeight.w600 : FontWeight.w500,
        ),
      ),
    ),
  );
}

/// Rounded artwork frame that gains a white outline on hover or focus.
class _Card extends StatelessWidget {
  const _Card({
    required this.width,
    required this.aspectRatio,
    required this.child,
    this.highlighted = false,
  });
  final double width;
  final double aspectRatio;
  final Widget child;
  final bool highlighted;

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 150),
    width: width,
    height: width / aspectRatio,
    foregroundDecoration: BoxDecoration(
      borderRadius: BorderRadius.circular(_M.cardRadius),
      border: Border.all(
        color: highlighted ? _C.text(context) : _C.border(context),
        width: highlighted ? 2.5 : 1,
      ),
    ),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(_M.cardRadius),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: _C.light(context) ? .12 : .25),
          blurRadius: 14,
          offset: const Offset(0, 6),
        ),
      ],
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(_M.cardRadius),
      child: ColoredBox(color: _C.surface(context), child: child),
    ),
  );
}

class _ArtPlaceholder extends StatelessWidget {
  const _ArtPlaceholder();
  @override
  Widget build(BuildContext context) => ColoredBox(
    color: _C.mutedSurface(context),
    child: Center(
      child: Icon(LucideIcons.clapperboard, size: 28, color: _C.muted(context)),
    ),
  );
}

class _Badge extends StatelessWidget {
  const _Badge({required this.icon});
  final IconData icon;
  @override
  Widget build(BuildContext context) => Container(
    width: 22,
    height: 22,
    decoration: BoxDecoration(
      color: _C.surface(context).withValues(alpha: .9),
      shape: BoxShape.circle,
      border: Border.all(color: _C.border(context)),
    ),
    child: Icon(icon, size: 15, color: _C.text(context)),
  );
}

class _Certification extends StatelessWidget {
  const _Certification(this.value);
  final String value;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
    decoration: BoxDecoration(
      border: Border.all(color: _C.text(context), width: 1.3),
      borderRadius: BorderRadius.circular(3),
    ),
    child: Text(
      value,
      style: TextStyle(
        color: _C.text(context),
        fontSize: 11.5,
        fontWeight: FontWeight.w800,
        height: 1.2,
      ),
    ),
  );
}

/// Three lines of overview led by the title; tapping opens the full text.
class _Overview extends StatelessWidget {
  const _Overview({
    required this.title,
    required this.overview,
    required this.onMore,
  });
  final String title;
  final String overview;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) => _Pressable(
    onPressed: onMore,
    builder: (hover) => Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '「$title」',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          TextSpan(text: overview),
        ],
      ),
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: hover ? _C.text(context) : _C.body(context),
        fontSize: 13.5,
        fontWeight: FontWeight.w500,
        height: 1.3,
      ),
    ),
  );
}

/// A round glass button with a caption and an optional value under it
/// (版本 / 4K HDR), the secondary actions of the phone detail header.
class _RoundAction extends StatelessWidget {
  const _RoundAction({
    super.key,
    required this.icon,
    required this.label,
    this.detail,
    this.onPressed,
  });
  final IconData icon;
  final String label;
  final String? detail;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => Semantics(
    button: onPressed != null,
    label: [label, ?detail].join(', '),
    child: ExcludeSemantics(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onPressed,
        child: Column(
          children: [
            GlassIconButton(
              icon: icon,
              size: 46,
              tooltip: '',
              onMedia: false,
              onPressed: onPressed ?? () {},
            ),
            const SizedBox(height: 7),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: _C.text(context),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            if (detail != null)
              Text(
                detail!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: _C.muted(context), fontSize: 11),
              ),
          ],
        ),
      ),
    ),
  );
}
