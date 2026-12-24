import 'dart:async';

import 'package:flutter/material.dart';

import '../../../capabilities/artwork/artwork_service.dart';
import '../../../capabilities/library/library_service.dart';
import '../../../core/capabilities/metadata_capability.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../shared/foundations/theme/app_palette.dart';
import '../../shared/foundations/tokens/app_motion.dart';
import '../media_tiles.dart';
import '../metadata_artwork.dart';
import '../title_logo.dart';

/// What every device shows for one featured item. Layout lives in the
/// device adaptations; the data, actions and rotation are shared here.
class HomeHeroItem {
  const HomeHeroItem({
    required this.row,
    required this.title,
    required this.backdrop,
    required this.logos,
    required this.meta,
    this.overview,
    this.rating,
  });

  final dynamic row;
  String get id => row['id'] as String;
  final String title;
  final ArtworkDescriptor backdrop;
  final List<ArtworkDescriptor> logos;

  /// "电影 · 冒险 · 2024 · 1 小时 58 分"-style facts, already localized.
  final List<String> meta;
  final String? overview;
  final String? rating;

  static HomeHeroItem? of(
    BuildContext context,
    LibraryService service,
    dynamic row,
  ) {
    final l = AppLocalizations.of(context);
    final id = row['id'] as String;
    final backdrop = service.metadata.selectedArtwork(id, type: 'backdrop');
    if (backdrop == null) return null;
    final fields = service.metadata.fields(id);
    final series = fields['kind'] == 'series' || row['kind'] == 'series';
    final genres = fields['genres'];
    final runtime = fields['runtime'];
    final subtitle = series
        ? MediaTileInfo.subtitle(context, service, id, fields)
        : null;
    final overview = fields['overview'];
    return HomeHeroItem(
      row: row,
      title: (fields['title'] ?? row['title']).toString(),
      backdrop: backdrop,
      logos: ArtworkService.orderedLogos(
        service.metadata.artworkCandidates(id),
        l.localeName,
      ),
      meta: [
        series ? l.tvShows : l.movie,
        if (genres is List && genres.isNotEmpty) '${genres.first}',
        if (fields['year'] != null) '${fields['year']}',
        if (!series && runtime is int && runtime > 0) l.detailRuntime(runtime),
        ?subtitle,
      ],
      overview: overview is String && overview.trim().isNotEmpty
          ? overview.trim()
          : null,
      rating: MediaTileInfo.rating(fields),
    );
  }
}

/// Rotation of the hero carousel: advances every [interval] while visible and
/// not held (pointer over it, a focused hero button, an ongoing swipe).
class HomeHeroController extends ChangeNotifier {
  HomeHeroController({this.interval = const Duration(seconds: 8)});
  final Duration interval;

  int _count = 0;
  int _index = 0;
  int get index => _index;
  int get count => _count;
  bool _visible = true;
  final _holds = <Object>{};
  Timer? _timer;

  set count(int value) {
    if (value == _count) return;
    _count = value;
    if (_index >= value) _index = 0;
    _restart();
  }

  void setVisible(bool visible) {
    _visible = visible;
    _restart();
  }

  /// Stops rotation while [reason] holds; [release] resumes it.
  void hold(Object reason) {
    if (_holds.add(reason)) _restart();
  }

  void release(Object reason) {
    if (_holds.remove(reason)) _restart();
  }

  void jump(int index) {
    if (_count == 0) return;
    _index = index % _count;
    if (_index < 0) _index += _count;
    notifyListeners();
    _restart();
  }

  void next() => jump(_index + 1);
  void previous() => jump(_index - 1);

  void _restart() {
    _timer?.cancel();
    _timer = null;
    if (_count > 1 && _visible && _holds.isEmpty) {
      _timer = Timer(interval, next);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

/// Full-bleed backdrop that cross-fades between items.
class HomeHeroBackdrop extends StatelessWidget {
  const HomeHeroBackdrop({
    super.key,
    required this.artwork,
    required this.item,
    this.alignment = Alignment.center,
    this.cacheWidth = 1600,
  });
  final ArtworkService artwork;
  final HomeHeroItem item;
  final Alignment alignment;
  final int cacheWidth;

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
    duration: AppMotion.duration(context, const Duration(milliseconds: 600)),
    layoutBuilder: (current, previous) =>
        Stack(fit: StackFit.expand, children: [...previous, ?current]),
    child: MetadataArtwork(
      key: ValueKey('home-hero-art-${item.id}'),
      service: artwork,
      artwork: item.backdrop,
      alignment: alignment,
      cacheWidth: cacheWidth,
      // The hero's text is white in every theme, as on artwork.
      placeholder: ColoredBox(color: AppPalette.dark.panel),
    ),
  );
}

/// Title art, falling back to the title in large type.
class HomeHeroTitle extends StatelessWidget {
  const HomeHeroTitle({
    super.key,
    required this.artwork,
    required this.item,
    required this.maxHeight,
    required this.fontSize,
    this.align = TextAlign.start,
  });
  final ArtworkService artwork;
  final HomeHeroItem item;
  final double maxHeight, fontSize;
  final TextAlign align;

  @override
  Widget build(BuildContext context) => TitleLogo(
    key: ValueKey('home-hero-title-${item.id}'),
    service: artwork,
    logos: item.logos,
    maxHeight: maxHeight,
    fallback: Text(
      item.title,
      maxLines: 2,
      textAlign: align,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: Colors.white,
        fontSize: fontSize,
        height: 1.1,
        fontWeight: FontWeight.w700,
        letterSpacing: -fontSize * .02,
        shadows: const [Shadow(blurRadius: 12, color: Color(0x80000000))],
      ),
    ),
  );
}

/// Small caps badge above the title ("片库精选").
class HomeHeroBadge extends StatelessWidget {
  const HomeHeroBadge({super.key, this.fontSize = 12});
  final double fontSize;

  @override
  Widget build(BuildContext context) => Text(
    AppLocalizations.of(context).homeFeatured,
    style: TextStyle(
      color: Colors.white.withValues(alpha: .78),
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      letterSpacing: fontSize * .06,
    ),
  );
}

/// Facts line plus the TMDB rating.
class HomeHeroMeta extends StatelessWidget {
  const HomeHeroMeta({
    super.key,
    required this.item,
    this.fontSize = 14,
    this.align = TextAlign.start,
  });
  final HomeHeroItem item;
  final double fontSize;
  final TextAlign align;

  @override
  Widget build(BuildContext context) => Text(
    [...item.meta, if (item.rating != null) '★ ${item.rating}'].join(' · '),
    maxLines: 1,
    textAlign: align,
    overflow: TextOverflow.ellipsis,
    style: TextStyle(
      color: Colors.white.withValues(alpha: .86),
      fontSize: fontSize,
      shadows: const [Shadow(blurRadius: 8, color: Color(0x80000000))],
    ),
  );
}

/// The content of the hero shared by every layout: items, the controller and
/// what the buttons do. Built by `HomePage`, rendered by a device layout.
class HomeHeroData {
  const HomeHeroData({
    required this.items,
    required this.controller,
    required this.artwork,
    required this.onPlay,
    required this.onDetails,
    required this.playLabel,
  });
  final List<HomeHeroItem> items;
  final HomeHeroController controller;
  final ArtworkService artwork;
  final ValueChanged<HomeHeroItem> onPlay;
  final ValueChanged<HomeHeroItem> onDetails;

  /// 播放 or 继续播放 for an item.
  final String Function(HomeHeroItem item) playLabel;

  HomeHeroItem get current =>
      items[controller.index.clamp(0, items.length - 1)];
}
