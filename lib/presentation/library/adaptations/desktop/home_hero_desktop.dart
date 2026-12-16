import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../../../shared/components/surfaces/glass.dart';
import '../../../shared/foundations/icons/app_icons.dart';
import '../../../shared/foundations/tokens/app_motion.dart';
import '../../widgets/home_hero.dart';

/// Desktop hero: edge to edge across the content area (the Mac TV app's
/// home), content at the lower left, arrows and dots for the pointer. Rotation
/// pauses while the pointer rests on it.
class DesktopHomeHero extends StatefulWidget {
  const DesktopHomeHero({super.key, required this.data, this.inset = 56});
  final HomeHeroData data;

  /// Leading edge of the text, aligned with the shelves below.
  final double inset;

  @override
  State<DesktopHomeHero> createState() => _DesktopHomeHeroState();
}

class _DesktopHomeHeroState extends State<DesktopHomeHero> {
  bool _hover = false;
  HomeHeroController get _controller => widget.data.controller;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_changed);
  }

  @override
  void didUpdateWidget(DesktopHomeHero oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.data.controller != _controller) {
      oldWidget.data.controller.removeListener(_changed);
      _controller.addListener(_changed);
    }
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_changed)
      ..release(this);
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  void _setHover(bool value) {
    setState(() => _hover = value);
    value ? _controller.hold(this) : _controller.release(this);
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    final l = AppLocalizations.of(context);
    final item = data.current;
    final background = ShadTheme.of(context).colorScheme.background;
    final size = MediaQuery.sizeOf(context);
    final many = data.items.length > 1;
    return MouseRegion(
      onEnter: (_) => _setHover(true),
      onExit: (_) => _setHover(false),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.hasBoundedWidth
              ? constraints.maxWidth
              : size.width;
          final height = math
              .min(width * .4, size.height * .55)
              .clamp(320.0, 600.0);
          return Stack(
            children: [
              Positioned.fill(
                child: HomeHeroBackdrop(
                  artwork: data.artwork,
                  item: item,
                  alignment: const Alignment(.3, -.2),
                  cacheWidth: 2400,
                ),
              ),
              Positioned.fill(
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        stops: const [0, .45, .7],
                        colors: [
                          Colors.black.withValues(alpha: .72),
                          Colors.black.withValues(alpha: .25),
                          Colors.black.withValues(alpha: 0),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Positioned.fill(
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        stops: const [0, .32],
                        colors: [background, background.withValues(alpha: 0)],
                      ),
                    ),
                  ),
                ),
              ),
              ConstrainedBox(
                constraints: BoxConstraints(minHeight: height),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    widget.inset,
                    MediaQuery.paddingOf(context).top + 64,
                    24,
                    56,
                  ),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    heightFactor: 1,
                    child: SizedBox(
                      width: 540,
                      child: AnimatedSwitcher(
                        duration: AppMotion.duration(context, AppMotion.page),
                        child: Column(
                          key: ValueKey('desktop-hero-content-${item.id}'),
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const HomeHeroBadge(),
                            const SizedBox(height: 12),
                            HomeHeroTitle(
                              artwork: data.artwork,
                              item: item,
                              maxHeight: 100,
                              fontSize: 44,
                            ),
                            const SizedBox(height: 10),
                            HomeHeroMeta(item: item),
                            if (size.height >= 700 &&
                                item.overview != null) ...[
                              const SizedBox(height: 10),
                              Text(
                                item.overview!,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: .8),
                                  fontSize: 14,
                                  height: 1.55,
                                ),
                              ),
                            ],
                            const SizedBox(height: 20),
                            Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              children: [
                                PillButton(
                                  key: const ValueKey('home-hero-play'),
                                  label: data.playLabel(item),
                                  icon: AppIcons.play,
                                  height: 38,
                                  fontSize: 14,
                                  onPressed: () => data.onPlay(item),
                                ),
                                PillButton(
                                  key: const ValueKey('home-hero-details'),
                                  label: l.homeHeroDetails,
                                  icon: AppIcons.info,
                                  glass: true,
                                  height: 38,
                                  fontSize: 14,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                  ),
                                  onPressed: () => data.onDetails(item),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              if (many) ...[
                Positioned.fill(
                  child: _Arrow(
                    visible: _hover,
                    alignment: Alignment.centerLeft,
                    icon: AppIcons.previous,
                    tooltip: l.previousPage,
                    onPressed: _controller.previous,
                  ),
                ),
                Positioned.fill(
                  child: _Arrow(
                    visible: _hover,
                    alignment: Alignment.centerRight,
                    icon: AppIcons.next,
                    tooltip: l.nextPage,
                    onPressed: _controller.next,
                  ),
                ),
                Positioned(
                  right: widget.inset,
                  bottom: 20,
                  child: PageDots(
                    count: data.items.length,
                    index: _controller.index,
                    color: ShadTheme.of(context).colorScheme.foreground,
                    onSelected: _controller.jump,
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _Arrow extends StatelessWidget {
  const _Arrow({
    required this.visible,
    required this.alignment,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });
  final bool visible;
  final Alignment alignment;
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Align(
    alignment: alignment,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: IgnorePointer(
        ignoring: !visible,
        child: AnimatedOpacity(
          opacity: visible ? 1 : 0,
          duration: AppMotion.duration(context, AppMotion.feedback),
          child: GlassIconButton(
            icon: icon,
            tooltip: tooltip,
            size: 38,
            onPressed: onPressed,
          ),
        ),
      ),
    ),
  );
}
