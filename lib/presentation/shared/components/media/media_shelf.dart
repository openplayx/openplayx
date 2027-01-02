import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../../foundations/icons/app_icons.dart';
import '../../foundations/tokens/app_motion.dart';
import '../../adaptive/app_experience.dart';
import '../../adaptations/tv/tv_action.dart';

/// Keeps small white text readable over a bright picture.
const _pictureShadows = [
  Shadow(blurRadius: 6, color: Colors.black87),
  Shadow(blurRadius: 3, color: Colors.black87),
  Shadow(blurRadius: 3, color: Colors.black87),
];

/// Visual metrics shared by the home shelves and the library poster wall.
abstract final class ShelfMetrics {
  static const radius = BorderRadius.all(Radius.circular(12));
  static const posterWidth = 120.0;
  static const landscapeWidth = 220.0;
  static const gap = 20.0;
  // "All" page grids: three posters a row on phones.
  static const gridGap = 12.0;
  static const gridMinWidth = 88.0;
  static const landscapeGridMinWidth = 147.0;
  // On a television about the size of the home shelves: seven posters or four
  // stills across its canvas.
  static const tvGridMinWidth = 160.0;
  static const tvLandscapeGridMinWidth = 260.0;
  static const captionGap = 8.0;

  /// Height of the title + subtitle block under a tile, scaled with text.
  static double captionHeight(BuildContext context) {
    final scaler = MediaQuery.textScalerOf(context);
    if (AppExperience.isTelevision(context)) {
      return captionGap + scaler.scale(20) * 1.35 + 2 + scaler.scale(17) * 1.35;
    }
    return captionGap + scaler.scale(15) * 1.35 + 2 + scaler.scale(12.5) * 1.35;
  }

  /// Room below the caption of a focused [LandscapeTile] on a television for
  /// the line that tells of its further actions.
  static double hintHeight(BuildContext context) =>
      AppExperience.isTelevision(context)
      ? MediaQuery.textScalerOf(context).scale(15) * 1.35 + 4
      : 0;
}

/// Section header: bold title on the left, muted "All · N ›" on the right.
class ShelfHeader extends StatelessWidget {
  const ShelfHeader({
    super.key,
    required this.title,
    this.trailing,
    this.onViewAll,
  });
  final String title;
  final String? trailing;
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final muted = theme.colorScheme.mutedForeground;
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: AppExperience.isTelevision(context) ? 24 : 19,
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.foreground,
            ),
          ),
        ),
        if (trailing != null)
          _Hoverable(
            onTap: onViewAll,
            builder: (hover) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  trailing!,
                  style: TextStyle(
                    fontSize: 15,
                    color: hover ? theme.colorScheme.foreground : muted,
                  ),
                ),
                const SizedBox(width: 2),
                Icon(
                  AppIcons.next,
                  size: 18,
                  color: hover ? theme.colorScheme.foreground : muted,
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// A titled horizontal row of tiles. On hover, round previous/next buttons
/// page the row by however many tiles are fully visible, snapping so the next
/// group starts at the leading edge.
class MediaShelf extends StatefulWidget {
  const MediaShelf({
    super.key,
    required this.title,
    required this.itemCount,
    required this.itemBuilder,
    required this.tileWidth,
    required this.tileHeight,
    this.trailing,
    this.onViewAll,
    this.padding = EdgeInsets.zero,
    this.hints = false,
  });

  /// Whether the tiles have further actions, see [ShelfMetrics.hintHeight].
  final bool hints;
  final String title;
  final String? trailing;
  final VoidCallback? onViewAll;
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final double tileWidth;

  /// Artwork height; the caption height is added automatically.
  final double tileHeight;

  /// Horizontal page padding, applied inside the scroll view so tiles can
  /// scroll under the edge like VidHub.
  final EdgeInsets padding;

  @override
  State<MediaShelf> createState() => _MediaShelfState();
}

class _MediaShelfState extends State<MediaShelf> {
  final _controller = ScrollController();
  bool _hover = false;
  bool _canBack = false;
  bool _canForward = false;

  double get _stride => widget.tileWidth + ShelfMetrics.gap;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_updateEdges);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _updateEdges() {
    if (!_controller.hasClients) return;
    final position = _controller.position;
    final back = position.pixels > position.minScrollExtent + 1;
    final forward = position.pixels < position.maxScrollExtent - 1;
    if (back != _canBack || forward != _canForward) {
      setState(() {
        _canBack = back;
        _canForward = forward;
      });
    }
  }

  /// Scrolls one group of fully visible tiles in [direction] (-1 or 1).
  void _page(int direction) {
    if (!_controller.hasClients) return;
    final position = _controller.position;
    final visible =
        position.viewportDimension - widget.padding.left - widget.padding.right;
    final tiles = ((visible + ShelfMetrics.gap) / _stride).floor().clamp(
      1,
      1 << 20,
    );
    final index = (position.pixels / _stride).round() + direction * tiles;
    final target = (index * _stride).clamp(
      position.minScrollExtent,
      position.maxScrollExtent,
    );
    final duration = AppMotion.duration(context, AppMotion.page);
    if (duration == Duration.zero) {
      _controller.jumpTo(target);
    } else {
      _controller.animateTo(
        target,
        duration: duration,
        curve: Curves.easeOutCubic,
      );
    }
  }

  Widget _tvTile(BuildContext context, int index) {
    final tile = widget.itemBuilder(context, index);
    return SizedBox(key: tile.key, width: widget.tileWidth, child: tile);
  }

  @override
  Widget build(BuildContext context) {
    final padding = widget.padding;
    final television = AppExperience.isTelevision(context);
    final captionHeight =
        ShelfMetrics.captionHeight(context) +
        (widget.hints ? ShelfMetrics.hintHeight(context) : 0);
    // Let the transformed card and focus rim paint into the vertical row
    // gaps without letting horizontally scrolled cards escape the viewport.
    final focusInset = television
        ? (widget.tileHeight + captionHeight) *
                  (TvAction.artworkFocusScale - 1) /
                  2 +
              4
        : 0.0;
    // Recompute edges after layout (item count or window width changes).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _updateEdges();
    });
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.only(left: padding.left, right: padding.right),
          child: ShelfHeader(
            title: widget.title,
            // On a television "All" is the last tile: up here the remote
            // would have to pass it between any two rows.
            trailing: television ? null : widget.trailing,
            onViewAll: widget.onViewAll,
          ),
        ),
        const SizedBox(height: 20),
        MouseRegion(
          onEnter: (_) => setState(() => _hover = true),
          onExit: (_) => setState(() => _hover = false),
          child: SizedBox(
            height: widget.tileHeight + captionHeight + (television ? 12 : 4),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: television
                      ? ClipRect(
                          clipper: _ShelfFocusClipper(focusInset),
                          child: SingleChildScrollView(
                            controller: _controller,
                            scrollDirection: Axis.horizontal,
                            clipBehavior: Clip.none,
                            padding: padding,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                for (var i = 0; i < widget.itemCount; i++) ...[
                                  if (i > 0)
                                    const SizedBox(width: ShelfMetrics.gap),
                                  _tvTile(context, i),
                                ],
                                if (widget.trailing case final label?
                                    when widget.onViewAll != null) ...[
                                  const SizedBox(width: ShelfMetrics.gap),
                                  _ViewAllTile(
                                    label: label,
                                    width: widget.tileWidth,
                                    height: widget.tileHeight,
                                    onTap: widget.onViewAll!,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        )
                      : ListView.separated(
                          controller: _controller,
                          scrollDirection: Axis.horizontal,
                          padding: EdgeInsets.only(
                            left: padding.left,
                            right: padding.right,
                          ),
                          clipBehavior: Clip.none,
                          itemCount: widget.itemCount,
                          separatorBuilder: (_, _) =>
                              const SizedBox(width: ShelfMetrics.gap),
                          itemBuilder: (context, index) => SizedBox(
                            width: widget.tileWidth,
                            child: widget.itemBuilder(context, index),
                          ),
                        ),
                ),
                if (!television)
                  Positioned(
                    left: (padding.left - _ShelfArrow.size / 2).clamp(
                      4.0,
                      double.infinity,
                    ),
                    top: widget.tileHeight / 2 - _ShelfArrow.size / 2,
                    child: _ShelfArrow(
                      icon: AppIcons.previous,
                      label: AppLocalizations.of(context).previousPage,
                      visible: _hover && _canBack,
                      onTap: () => _page(-1),
                    ),
                  ),
                if (!television)
                  Positioned(
                    right: (padding.right - _ShelfArrow.size / 2).clamp(
                      4.0,
                      double.infinity,
                    ),
                    top: widget.tileHeight / 2 - _ShelfArrow.size / 2,
                    child: _ShelfArrow(
                      icon: AppIcons.next,
                      label: AppLocalizations.of(context).nextPage,
                      visible: _hover && _canForward,
                      onTap: () => _page(1),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Ends a television row: opens everything the row is a selection of.
class _ViewAllTile extends StatelessWidget {
  const _ViewAllTile({
    required this.label,
    required this.width,
    required this.height,
    required this.onTap,
  });
  final String label;
  final double width, height;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    return SizedBox(
      key: const ValueKey('shelf-view-all'),
      width: width,
      height: height,
      child: _Hoverable(
        onTap: onTap,
        semanticLabel: label,
        builder: (focused) {
          final color = focused ? colors.foreground : colors.mutedForeground;
          return DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: ShelfMetrics.radius,
              color: colors.muted,
              border: Border.all(
                color: focused ? colors.foreground : colors.border,
                width: 1.5,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(AppIcons.next, size: 36, color: color),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 20, color: color),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Allow the focus lift above and below the row while keeping horizontally
/// scrolled cards clipped at the page edges.
class _ShelfFocusClipper extends CustomClipper<Rect> {
  const _ShelfFocusClipper(this.overflow);
  final double overflow;

  @override
  Rect getClip(Size size) =>
      Rect.fromLTRB(0, -overflow, size.width, size.height + overflow);

  @override
  bool shouldReclip(_ShelfFocusClipper oldClipper) =>
      overflow != oldClipper.overflow;
}

/// Round translucent paging button over a shelf.
class _ShelfArrow extends StatelessWidget {
  const _ShelfArrow({
    required this.icon,
    required this.label,
    required this.visible,
    required this.onTap,
  });
  static const size = 44.0;
  final IconData icon;
  final String label;
  final bool visible;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    ignoring: !visible,
    child: AnimatedOpacity(
      opacity: visible ? 1 : 0,
      duration: AppMotion.duration(context, AppMotion.feedback),
      child: _Hoverable(
        onTap: onTap,
        semanticLabel: label,
        builder: (hover) => AnimatedContainer(
          duration: AppMotion.duration(context, AppMotion.feedback),
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black.withValues(alpha: hover ? .78 : .55),
            border: Border.all(color: Colors.white.withValues(alpha: .18)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x40000000),
                blurRadius: 10,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Icon(icon, size: 22, color: Colors.white),
        ),
      ),
    ),
  );
}

/// Portrait 2:3 poster with an optional rating badge, title and subtitle.
class PosterTile extends StatelessWidget {
  const PosterTile({
    super.key,
    required this.title,
    this.subtitle,
    this.artwork,
    this.rating,
    this.onTap,
    this.autofocus = false,
    this.titleLines = 1,
  });
  final String title;
  final String? subtitle;
  final Widget? artwork;
  final String? rating;
  final VoidCallback? onTap;
  final bool autofocus;
  final int titleLines;

  @override
  Widget build(BuildContext context) => _Hoverable(
    autofocus: autofocus,
    onTap: onTap,
    semanticLabel: title,
    contextActionLabel: AppLocalizations.of(context).detailOverview,
    builder: (hover) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AspectRatio(
          aspectRatio: 2 / 3,
          child: _Cover(
            hover: hover,
            artwork: artwork,
            overlay: rating == null
                ? null
                : Positioned(right: 8, bottom: 6, child: _RatingBadge(rating!)),
          ),
        ),
        _Caption(title: title, subtitle: subtitle, titleLines: titleLines),
      ],
    ),
  );
}

/// Landscape 16:9 still with "position / duration" and a progress bar.
class LandscapeTile extends StatelessWidget {
  const LandscapeTile({
    super.key,
    required this.title,
    this.subtitle,
    this.artwork,
    this.timeLabel,
    this.progress,
    this.onTap,
    this.onMore,
    this.moreKey,
    this.autofocus = false,
  });
  final String title;
  final String? subtitle;
  final Widget? artwork;
  final String? timeLabel;
  final double? progress;
  final VoidCallback? onTap;

  /// Opens further actions: a button beside the caption, a right click or a
  /// long press, on a television holding OK. Gets where a menu belongs.
  final ValueChanged<Offset?>? onMore;
  final Key? moreKey;
  final bool autofocus;

  @override
  Widget build(BuildContext context) => _Hoverable(
    autofocus: autofocus,
    onTap: onTap,
    semanticLabel: title,
    contextActionLabel: AppLocalizations.of(context).continueWatching,
    onMore: onMore,
    builder: (hover) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: _Cover(
            hover: hover,
            artwork: artwork,
            scrim: true,
            overlay: Positioned(
              left: 10,
              right: 10,
              bottom: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (timeLabel != null)
                    Text(
                      timeLabel!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        fontFeatures: [FontFeature.tabularFigures()],
                        shadows: _pictureShadows,
                      ),
                    ),
                  if (progress != null) ...[
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(2),
                      child: SizedBox(
                        height: 3,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            const ColoredBox(color: Color(0x4DFFFFFF)),
                            FractionallySizedBox(
                              alignment: Alignment.centerLeft,
                              widthFactor: progress!.clamp(0.0, 1.0),
                              child: const ColoredBox(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        if (onMore == null)
          _Caption(title: title, subtitle: subtitle)
        else if (AppExperience.isTelevision(context))
          _Caption(
            title: title,
            subtitle: subtitle,
            hint: hover ? AppLocalizations.of(context).recordMoreHint : null,
          )
        else
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _Caption(title: title, subtitle: subtitle),
              ),
              _MoreButton(key: moreKey, onPressed: onMore!),
            ],
          ),
      ],
    ),
  );
}

/// The "⋯" beside a caption; no taller than the caption it stands by.
class _MoreButton extends StatelessWidget {
  const _MoreButton({super.key, required this.onPressed});
  final ValueChanged<Offset?> onPressed;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: AppLocalizations.of(context).detailMore,
    excludeSemantics: true,
    onTap: () => onPressed(null),
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        final box = context.findRenderObject()! as RenderBox;
        onPressed(box.localToGlobal(box.size.bottomLeft(Offset.zero)));
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: SizedBox(
          width: 44,
          height: ShelfMetrics.captionHeight(context).clamp(0, 44),
          child: Icon(
            AppIcons.more,
            size: 20,
            color: ShadTheme.of(context).colorScheme.mutedForeground,
          ),
        ),
      ),
    ),
  );
}

class _Cover extends StatelessWidget {
  const _Cover({
    required this.hover,
    this.artwork,
    this.overlay,
    this.scrim = false,
  });
  final bool hover;
  final Widget? artwork;
  final Widget? overlay;
  final bool scrim;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final dark = theme.brightness == Brightness.dark;
    // A focused TV tile is raised by TvAction.lift; it adds the hairline rim.
    final raised = hover && AppExperience.isTelevision(context);
    return AnimatedContainer(
      duration: AppMotion.duration(context, AppMotion.feedback),
      foregroundDecoration: raised
          ? BoxDecoration(
              borderRadius: ShelfMetrics.radius,
              border: Border.all(
                color: Colors.white.withValues(alpha: .35),
                width: 1.5,
              ),
            )
          : null,
      decoration: BoxDecoration(
        borderRadius: ShelfMetrics.radius,
        color: theme.colorScheme.muted,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: hover ? (dark ? .55 : .28) : (dark ? .35 : .14),
            ),
            blurRadius: hover ? 18 : 10,
            offset: Offset(0, hover ? 8 : 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: ShelfMetrics.radius,
        child: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedScale(
              scale: hover ? 1.04 : 1,
              duration: AppMotion.duration(context, AppMotion.panel),
              curve: Curves.easeOut,
              child:
                  artwork ??
                  Center(
                    child: Icon(
                      AppIcons.movie,
                      size: 36,
                      color: theme.colorScheme.mutedForeground,
                    ),
                  ),
            ),
            if (scrim)
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [.45, 1],
                    colors: [Color(0x00000000), Color(0x99000000)],
                  ),
                ),
              ),
            ?overlay,
          ],
        ),
      ),
    );
  }
}

class _RatingBadge extends StatelessWidget {
  const _RatingBadge(this.value);
  final String value;

  @override
  Widget build(BuildContext context) => Text(
    value,
    style: const TextStyle(
      color: Colors.white,
      fontSize: 15,
      height: 1,
      fontWeight: FontWeight.w800,
      fontStyle: FontStyle.italic,
      letterSpacing: -.5,
      shadows: _pictureShadows,
    ),
  );
}

class _Caption extends StatelessWidget {
  const _Caption({
    required this.title,
    this.subtitle,
    this.hint,
    this.titleLines = 1,
  });
  final String title;

  /// A line under the caption that takes no room in the layout.
  final String? subtitle, hint;
  final int titleLines;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final caption = Padding(
      padding: const EdgeInsets.fromLTRB(6, ShelfMetrics.captionGap, 4, 0),
      child: Column(
        crossAxisAlignment: AppExperience.isTelevision(context)
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          Text(
            title,
            textAlign: AppExperience.isTelevision(context)
                ? TextAlign.center
                : TextAlign.start,
            maxLines: titleLines,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: AppExperience.isTelevision(context) ? 20 : 15,
              height: 1.35,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.foreground,
            ),
          ),
          if (subtitle != null && subtitle!.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              subtitle!,
              textAlign: AppExperience.isTelevision(context)
                  ? TextAlign.center
                  : TextAlign.start,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: AppExperience.isTelevision(context) ? 17 : 12.5,
                height: 1.35,
                color: theme.colorScheme.mutedForeground,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ],
      ),
    );
    if (hint case final hint?) {
      return Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          SizedBox(width: double.infinity, child: caption),
          Positioned(
            left: 0,
            right: 0,
            bottom: -ShelfMetrics.hintHeight(context),
            child: Text(
              hint,
              maxLines: 1,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 15,
                height: 1.35,
                color: theme.colorScheme.mutedForeground,
              ),
            ),
          ),
        ],
      );
    }
    return titleLines > 1 ? Tooltip(message: title, child: caption) : caption;
  }
}

/// Hover + press feedback with a pointer cursor; no ink splash.
class _Hoverable extends StatefulWidget {
  const _Hoverable({
    required this.builder,
    this.onTap,
    this.semanticLabel,
    this.contextActionLabel,
    this.onMore,
    this.autofocus = false,
  });
  final Widget Function(bool hover) builder;
  final VoidCallback? onTap;
  final String? semanticLabel, contextActionLabel;
  final ValueChanged<Offset?>? onMore;
  final bool autofocus;

  @override
  State<_Hoverable> createState() => _HoverableState();
}

class _HoverableState extends State<_Hoverable> {
  bool _hover = false;

  Future<void> _showContextAction(TapDownDetails event) async {
    if (widget.onMore case final more?) {
      more(event.globalPosition);
      return;
    }
    final action = widget.onTap;
    final overlay =
        Navigator.of(context).overlay!.context.findRenderObject()! as RenderBox;
    final point = overlay.globalToLocal(event.globalPosition);
    final selected = await showMenu<bool>(
      context: context,
      position: RelativeRect.fromSize(point & Size.zero, overlay.size),
      items: [
        PopupMenuItem(value: true, child: Text(widget.contextActionLabel!)),
      ],
    );
    if (selected == true && mounted) action?.call();
  }

  @override
  Widget build(BuildContext context) => AppExperience.isTelevision(context)
      ? TvAction.lift(
          autofocus: widget.autofocus,
          onPressed: widget.onTap,
          onLongPress: widget.onMore == null
              ? null
              : () => widget.onMore!(null),
          label: widget.semanticLabel,
          builder: widget.builder,
        )
      : Semantics(
          button: widget.onTap != null,
          label: widget.semanticLabel,
          child: FocusableActionDetector(
            enabled: widget.onTap != null,
            mouseCursor: widget.onTap == null
                ? MouseCursor.defer
                : SystemMouseCursors.click,
            onShowHoverHighlight: (v) => setState(() => _hover = v),
            onShowFocusHighlight: (v) => setState(() => _hover = v),
            actions: {
              ActivateIntent: CallbackAction<ActivateIntent>(
                onInvoke: (_) {
                  widget.onTap?.call();
                  return null;
                },
              ),
            },
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: widget.onTap,
              onLongPressStart: widget.onMore == null
                  ? null
                  : (details) => widget.onMore!(details.globalPosition),
              onSecondaryTapDown:
                  switch (Theme.of(context).platform) {
                        TargetPlatform.windows ||
                        TargetPlatform.macOS ||
                        TargetPlatform.linux => true,
                        _ => false,
                      } &&
                      widget.onTap != null &&
                      widget.contextActionLabel != null
                  ? _showContextAction
                  : null,
              child: widget.builder(_hover && widget.onTap != null),
            ),
          ),
        );
}
