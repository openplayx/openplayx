import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../../../shared/adaptations/tv/tv_action.dart';
import '../../../shared/components/surfaces/glass.dart';
import '../../../shared/foundations/icons/app_icons.dart';
import '../../../shared/foundations/tokens/app_motion.dart';
import '../../widgets/home_hero.dart';

/// Television hero: leaves part of the screen for the first shelf (the
/// Apple TV home). The play button takes focus; ← on it and → on the details
/// button page through the featured items, and rotation continues meanwhile.
class TvHomeHero extends StatefulWidget {
  const TvHomeHero({super.key, required this.data, this.peek = 100});
  final HomeHeroData data;

  /// Height left for the shelf below so the viewer sees there is more.
  final double peek;

  @override
  State<TvHomeHero> createState() => _TvHomeHeroState();
}

class _TvHomeHeroState extends State<TvHomeHero> {
  final _play = FocusNode(debugLabel: 'TV hero play');
  final _details = FocusNode(debugLabel: 'TV hero details');
  HomeHeroController get _controller => widget.data.controller;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_changed);
  }

  @override
  void didUpdateWidget(TvHomeHero oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.data.controller != _controller) {
      oldWidget.data.controller.removeListener(_changed);
      _controller.addListener(_changed);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_changed);
    _play.dispose();
    _details.dispose();
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  KeyEventResult _key(FocusNode _, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    if (_controller.count < 2) return KeyEventResult.ignored;
    if (event.logicalKey == LogicalKeyboardKey.arrowRight &&
        _details.hasFocus) {
      _controller.next();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    final l = AppLocalizations.of(context);
    final item = data.current;
    final background = ShadTheme.of(context).colorScheme.background;
    final size = MediaQuery.sizeOf(context);
    final portrait = size.height > size.width;
    final height = math.max(
      420.0,
      math.min(
        size.height - widget.peek,
        portrait ? size.width * .75 : size.height * .78,
      ),
    );
    return SizedBox(
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          HomeHeroBackdrop(artwork: data.artwork, item: item, cacheWidth: 1920),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                stops: const [0, .38, .62],
                colors: [
                  Colors.black.withValues(alpha: .72),
                  Colors.black.withValues(alpha: .35),
                  Colors.black.withValues(alpha: 0),
                ],
              ),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                stops: const [0, .4],
                colors: [background, background.withValues(alpha: 0)],
              ),
            ),
          ),
          Positioned(
            left: MediaQuery.paddingOf(context).left + 54,
            bottom: 36,
            width: 560,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedSwitcher(
                  duration: AppMotion.duration(context, AppMotion.page),
                  child: Column(
                    key: ValueKey('tv-hero-content-${item.id}'),
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const HomeHeroBadge(fontSize: 14),
                      const SizedBox(height: 14),
                      HomeHeroTitle(
                        artwork: data.artwork,
                        item: item,
                        maxHeight: 110,
                        fontSize: 52,
                      ),
                      const SizedBox(height: 12),
                      HomeHeroMeta(item: item, fontSize: 18),
                      if (item.overview != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          item.overview!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: .8),
                            fontSize: 18,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 26),
                Focus(
                  canRequestFocus: false,
                  skipTraversal: true,
                  onKeyEvent: _key,
                  child: FocusTraversalGroup(
                    child: Row(
                      children: [
                        TvAction(
                          key: const ValueKey('tv-home-hero-play'),
                          focusNode: _play,
                          autofocus: true,
                          primary: true,
                          shape: const StadiumBorder(),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 14,
                          ),
                          onPressed: () => data.onPlay(item),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(AppIcons.play, size: 24),
                              const SizedBox(width: 10),
                              Text(
                                data.playLabel(item),
                                style: const TextStyle(
                                  fontSize: 21,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 18),
                        TvAction(
                          key: const ValueKey('tv-home-hero-details'),
                          focusNode: _details,
                          primary: true,
                          label: l.homeHeroDetails,
                          shape: const CircleBorder(),
                          padding: const EdgeInsets.all(14),
                          onPressed: () => data.onDetails(item),
                          child: const Icon(AppIcons.info, size: 26),
                        ),
                      ],
                    ),
                  ),
                ),
                if (data.items.length > 1) ...[
                  const SizedBox(height: 20),
                  PageDots(
                    count: data.items.length,
                    index: _controller.index,
                    dot: 8,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
