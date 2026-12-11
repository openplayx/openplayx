import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/presentation/library/adaptations/mobile/home_hero_mobile.dart';
import 'package:openplayx/presentation/library/widgets/home_hero.dart';
import 'package:openplayx/presentation/shared/components/surfaces/glass.dart';

import '../../app_test_host.dart';

class _PendingArtwork implements ArtworkService {
  @override
  File? cachedFile(ArtworkDescriptor artwork) => null;

  @override
  String cacheKey(ArtworkDescriptor artwork) => artwork.id;

  @override
  ArtworkLoad acquire(ArtworkDescriptor artwork) =>
      ArtworkLoad.unmanaged(Completer<File>().future);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  for (final size in [
    const Size(320, 568),
    const Size(390, 844),
    const Size(430, 932),
    const Size(768, 1024),
    const Size(1024, 1366),
  ]) {
    testWidgets('portrait hero leaves room for shelves at $size', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.reset);
      final controller = HomeHeroController()..count = 2;
      addTearDown(controller.dispose);
      final item = HomeHeroItem(
        row: const {'id': 'portrait'},
        title: '这是一个很长的电影名称：手机首页精选',
        backdrop: const ArtworkDescriptor(id: 'portrait', type: 'backdrop'),
        logos: const [],
        meta: const ['电影', '纪录', '2026', '175 分钟', '★ 8.3'],
      );
      await tester.pumpWidget(
        TestApp(
          home: Scaffold(
            body: MediaQuery(
              data: MediaQueryData(
                size: size,
                padding: const EdgeInsets.only(top: 59, bottom: 34),
              ),
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  MobileHomeHero(
                    data: HomeHeroData(
                      items: [item, item],
                      controller: controller,
                      artwork: _PendingArtwork(),
                      onPlay: (_) {},
                      onDetails: (_) {},
                      playLabel: (_) => '继续观看',
                    ),
                  ),
                  const SizedBox(height: 220, child: Text('继续观看')),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final hero = tester.getRect(find.byType(MobileHomeHero));
      // Small screens may grow to fit the title and safe-area padding.
      expect(hero.height, lessThanOrEqualTo(size.width * 1.15));
      expect(hero.height, lessThanOrEqualTo(size.height * .65));
      expect(
        tester.getRect(find.byType(HomeHeroTitle)).top,
        greaterThanOrEqualTo(59 + 64),
      );
      expect(
        tester.getRect(find.byType(PageDots)).bottom,
        lessThanOrEqualTo(hero.bottom),
      );
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }
  for (final size in [
    const Size(844, 390),
    const Size(932, 430),
    const Size(1024, 768),
    const Size(1366, 1024),
  ]) {
    testWidgets(
      'landscape hero stays below toolbar and inside content pane at $size',
      (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = size;
        addTearDown(tester.view.reset);
        final controller = HomeHeroController()..count = 1;
        addTearDown(controller.dispose);
        final item = HomeHeroItem(
          row: const {'id': 'landscape'},
          title: '这是一个很长的电影名称：横屏布局不能覆盖顶部工具栏或侧栏',
          overview: '很长的电影简介，需要在侧栏以外的内容区域内换行，不应超出屏幕或覆盖其他操作。' * 3,
          backdrop: const ArtworkDescriptor(id: 'landscape', type: 'backdrop'),
          logos: const [],
          meta: const ['电影', '科幻', '2026'],
        );
        await tester.pumpWidget(
          TestApp(
            home: Scaffold(
              body: Row(
                children: [
                  const SizedBox(width: 220),
                  Expanded(
                    child: ListView(
                      children: [
                        MobileHomeHero(
                          data: HomeHeroData(
                            items: [item],
                            controller: controller,
                            artwork: _PendingArtwork(),
                            onPlay: (_) {},
                            onDetails: (_) {},
                            playLabel: (_) => '继续观看',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final title = tester.getRect(find.byType(HomeHeroTitle));
        expect(title.top, greaterThanOrEqualTo(64));
        expect(title.left, greaterThanOrEqualTo(220 + 32));
        expect(title.right, lessThanOrEqualTo(size.width - 32));
        final hero = tester.getRect(find.byType(MobileHomeHero));
        final play = tester.getRect(
          find.byKey(const ValueKey('home-hero-play')),
        );
        expect(play.bottom, lessThanOrEqualTo(hero.bottom));
        if (size.height < 600) {
          expect(hero.height, lessThanOrEqualTo(size.height - 64));
          expect(find.text(item.overview!), findsNothing);
        } else {
          expect(hero.height, lessThanOrEqualTo(size.height * .6));
        }
        expect(play.right, lessThanOrEqualTo(size.width - 32));
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
      },
    );
  }
  for (final width in [390.0, 800.0]) {
    testWidgets('hero actions and metadata stay anchored at width $width', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 900);
      addTearDown(tester.view.reset);
      final controller = HomeHeroController()..count = 2;
      addTearDown(controller.dispose);
      final items = [
        for (final title in ['短片名', '这是一个很长很长很长很长很长很长很长很长的片名'])
          HomeHeroItem(
            row: {'id': title},
            title: title,
            backdrop: ArtworkDescriptor(id: title, type: 'backdrop'),
            logos: const [],
            meta: const ['电影', '2026'],
          ),
      ];
      await tester.pumpWidget(
        TestApp(
          home: Scaffold(
            body: MobileHomeHero(
              data: HomeHeroData(
                items: items,
                controller: controller,
                artwork: _PendingArtwork(),
                onPlay: (_) {},
                onDetails: (_) {},
                playLabel: (_) => '播放',
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final play = find.byKey(const ValueKey('home-hero-play'));
      final meta = find.byType(HomeHeroMeta);
      final playPosition = tester.getTopLeft(play);
      final metaPosition = tester.getTopLeft(meta);
      for (final index in [1, 0]) {
        controller.jump(index);
        await tester.pump();
        // Check both entries during the fade, then after the taller entry
        // has been removed. Either direction used to shift the lower rows.
        for (final duration in [
          const Duration(milliseconds: 190),
          const Duration(milliseconds: 250),
        ]) {
          await tester.pump(duration);
          for (final element in play.evaluate()) {
            expect(
              tester.getTopLeft(find.byElementPredicate((e) => e == element)),
              playPosition,
            );
          }
          for (final element in meta.evaluate()) {
            expect(
              tester
                  .getTopLeft(find.byElementPredicate((e) => e == element))
                  .dy,
              metaPosition.dy,
            );
          }
        }
        await tester.pumpAndSettle();
      }
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }
}
