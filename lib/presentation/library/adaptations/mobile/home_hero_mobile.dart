import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../../../shared/components/surfaces/glass.dart';
import '../../../shared/foundations/icons/app_icons.dart';
import '../../../shared/foundations/tokens/app_motion.dart';
import '../../widgets/home_hero.dart';

/// Phone hero: full-bleed under the status bar, swiped sideways, content
/// centred at the bottom (the iPhone TV app's home). Wide phones and tablets
/// keep the swipe but align the content to the leading edge.
class MobileHomeHero extends StatefulWidget {
  const MobileHomeHero({super.key, required this.data});
  final HomeHeroData data;

  @override
  State<MobileHomeHero> createState() => _MobileHomeHeroState();
}

class _MobileHomeHeroState extends State<MobileHomeHero> {
  late final PageController _pages = PageController(
    initialPage: widget.data.controller.index,
  );
  HomeHeroController get _controller => widget.data.controller;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_follow);
  }

  @override
  void didUpdateWidget(MobileHomeHero oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.data.controller != _controller) {
      oldWidget.data.controller.removeListener(_follow);
      _controller.addListener(_follow);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_follow);
    _pages.dispose();
    super.dispose();
  }

  void _follow() {
    if (!mounted) return;
    setState(() {});
    if (!_pages.hasClients) return;
    final page = _pages.page?.round() ?? _controller.index;
    if (page == _controller.index) return;
    final duration = AppMotion.duration(context, AppMotion.page);
    if (duration == Duration.zero) {
      _pages.jumpToPage(_controller.index);
    } else {
      _pages.animateToPage(
        _controller.index,
        duration: duration,
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    final size = MediaQuery.sizeOf(context);
    final wide = size.width >= 600;
    final shortLandscape = size.width > size.height && size.height < 600;
    final height = wide
        ? math.min(size.height * .55, size.width * .56).clamp(0.0, 480.0)
        : math.min(size.width * 1.05, size.height * .55).clamp(340.0, 480.0);
    final item = data.current;
    final background = ShadTheme.of(context).colorScheme.background;
    final l = AppLocalizations.of(context);
    final content = Column(
      key: ValueKey('mobile-hero-content-${item.id}'),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: wide
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        const HomeHeroBadge(fontSize: 11),
        const SizedBox(height: 10),
        HomeHeroTitle(
          artwork: data.artwork,
          item: item,
          maxHeight: shortLandscape ? 56 : (wide ? 90 : 72),
          fontSize: shortLandscape ? 28 : (wide ? 38 : 32),
          align: wide ? TextAlign.start : TextAlign.center,
        ),
        const SizedBox(height: 8),
        HomeHeroMeta(
          item: item,
          fontSize: 13,
          align: wide ? TextAlign.start : TextAlign.center,
        ),
        if (wide && !shortLandscape && item.overview != null) ...[
          const SizedBox(height: 8),
          SizedBox(
            width: 460,
            child: Text(
              item.overview!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white.withValues(alpha: .8),
                fontSize: 14,
                height: 1.45,
              ),
            ),
          ),
        ],
        const SizedBox(height: 16),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: wide ? null : 200,
              child: PillButton(
                key: const ValueKey('home-hero-play'),
                label: data.playLabel(item),
                icon: AppIcons.play,
                height: 46,
                fontSize: 17,
                expand: !wide,
                onPressed: () => data.onPlay(item),
              ),
            ),
            const SizedBox(width: 10),
            GlassIconButton(
              key: const ValueKey('home-hero-details'),
              icon: AppIcons.info,
              tooltip: l.homeHeroDetails,
              size: 46,
              onPressed: () => data.onDetails(item),
            ),
          ],
        ),
      ],
    );
    return Stack(
      children: [
        Positioned.fill(
          child: NotificationListener<ScrollNotification>(
            onNotification: (n) {
              if (n is ScrollStartNotification && n.dragDetails != null) {
                _controller.hold(this);
              } else if (n is ScrollEndNotification) {
                _controller.release(this);
              }
              return false;
            },
            child: PageView.builder(
              key: const ValueKey('home-hero-pages'),
              controller: _pages,
              itemCount: data.items.length,
              onPageChanged: (i) {
                if (i != _controller.index) _controller.jump(i);
              },
              itemBuilder: (context, i) => GestureDetector(
                onTap: () => data.onDetails(data.items[i]),
                child: HomeHeroBackdrop(
                  artwork: data.artwork,
                  item: data.items[i],
                  alignment: wide ? Alignment.center : const Alignment(.15, 0),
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
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0, .22, .45, .86, 1],
                  colors: [
                    Colors.black.withValues(alpha: .45),
                    Colors.black.withValues(alpha: 0),
                    Colors.black.withValues(alpha: 0),
                    Colors.black.withValues(alpha: .62),
                    background,
                  ],
                ),
              ),
            ),
          ),
        ),
        ConstrainedBox(
          constraints: BoxConstraints(minHeight: height),
          child: Padding(
            // Keep content below the overlaid home title and toolbar. In
            // landscape the hero can grow and scroll instead of painting
            // its title over the toolbar or outside the content pane.
            padding: EdgeInsets.fromLTRB(
              wide ? 32 : 20,
              MediaQuery.paddingOf(context).top + 64,
              wide ? 32 : 20,
              20,
            ),
            child: Align(
              alignment: wide ? Alignment.bottomLeft : Alignment.bottomCenter,
              heightFactor: 1,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: wide
                    ? CrossAxisAlignment.start
                    : CrossAxisAlignment.center,
                children: [
                  AnimatedSwitcher(
                    duration: AppMotion.duration(context, AppMotion.page),
                    // Titles/logos can have different heights. Keep both
                    // entries anchored to the actions while they cross-fade,
                    // including when the outgoing entry is removed.
                    layoutBuilder: (current, previous) => Stack(
                      alignment: wide
                          ? Alignment.bottomLeft
                          : Alignment.bottomCenter,
                      children: [...previous, ?current],
                    ),
                    child: content,
                  ),
                  const SizedBox(height: 14),
                  if (data.items.length > 1)
                    PageDots(
                      count: data.items.length,
                      index: _controller.index,
                      color: ShadTheme.of(context).colorScheme.foreground,
                      onSelected: _controller.jump,
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
