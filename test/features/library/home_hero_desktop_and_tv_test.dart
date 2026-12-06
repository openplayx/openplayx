import 'dart:async';
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/presentation/library/adaptations/desktop/home_hero_desktop.dart';
import 'package:openplayx/presentation/library/adaptations/tv/home_hero_tv.dart';
import 'package:openplayx/presentation/library/widgets/home_hero.dart';
import 'package:openplayx/presentation/shared/components/surfaces/glass.dart';

import '../../app_test_host.dart';

class _PendingArtwork implements ArtworkService {
  @override
  String cacheKey(ArtworkDescriptor artwork) => artwork.id;

  @override
  ArtworkLoad acquire(ArtworkDescriptor artwork) =>
      ArtworkLoad.unmanaged(Completer<File>().future);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

List<HomeHeroItem> _sampleItems() => [
  const HomeHeroItem(
    row: {'id': 'm1'},
    title: 'First Feature',
    backdrop: ArtworkDescriptor(id: 'b1', type: 'backdrop'),
    logos: [],
    meta: ['Movie', '2026'],
    overview: 'A concise overview for the first featured title.',
    rating: '8.7',
  ),
  const HomeHeroItem(
    row: {'id': 'm2'},
    title: 'Second Feature',
    backdrop: ArtworkDescriptor(id: 'b2', type: 'backdrop'),
    logos: [],
    meta: ['Series', '2025'],
    overview: 'Another featured overview.',
  ),
];

void main() {
  test('HomeHeroController rotates, wraps, holds, and releases', () async {
    final controller = HomeHeroController(
      interval: const Duration(milliseconds: 50),
    );
    addTearDown(controller.dispose);
    var notifications = 0;
    controller.addListener(() => notifications++);

    // Empty count ignores jump.
    controller.jump(2);
    expect(controller.index, 0);
    expect(notifications, 0);

    controller.count = 3;
    controller.jump(-1);
    expect(controller.index, 2);
    controller.next();
    expect(controller.index, 0);
    controller.previous();
    expect(controller.index, 2);

    controller.hold('hover');
    controller.setVisible(false);
    controller.setVisible(true);
    controller.release('hover');

    // Reducing count resets out-of-range index to 0.
    controller.count = 1;
    expect(controller.index, 0);
  });

  testWidgets('DesktopHomeHero handles hover, arrows, dots, actions, and controller swap', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1440, 900);
    addTearDown(tester.view.reset);

    final firstController = HomeHeroController()..count = 2;
    final secondController = HomeHeroController()..count = 2;
    addTearDown(firstController.dispose);
    addTearDown(secondController.dispose);

    final items = _sampleItems();
    HomeHeroItem? played;
    HomeHeroItem? detailed;

    Widget buildHero(HomeHeroController controller) => TestApp(
      home: Scaffold(
        body: DesktopHomeHero(
          data: HomeHeroData(
            items: items,
            controller: controller,
            artwork: _PendingArtwork(),
            onPlay: (item) => played = item,
            onDetails: (item) => detailed = item,
            playLabel: (item) => 'Play ${item.title}',
          ),
        ),
      ),
    );

    await tester.pumpWidget(buildHero(firstController));
    await tester.pumpAndSettle();

    expect(find.text('First Feature'), findsOneWidget);
    expect(find.textContaining('★ 8.7'), findsOneWidget);
    expect(
      find.text('A concise overview for the first featured title.'),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const ValueKey('home-hero-play')));
    await tester.tap(find.byKey(const ValueKey('home-hero-details')));
    expect(played?.id, 'm1');
    expect(detailed?.id, 'm1');

    // Hover to reveal navigation arrows and hold rotation.
    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: Offset.zero);
    addTearDown(gesture.removePointer);
    await gesture.moveTo(tester.getCenter(find.byType(DesktopHomeHero)));
    await tester.pumpAndSettle();

    final arrows = find.byType(GlassIconButton);
    expect(arrows, findsNWidgets(2));
    await tester.tap(arrows.last);
    await tester.pumpAndSettle();
    expect(firstController.index, 1);
    expect(find.text('Second Feature'), findsOneWidget);

    await tester.tap(arrows.first);
    await tester.pumpAndSettle();
    expect(firstController.index, 0);

    // Tap PageDots to jump to second item.
    final dot = find.descendant(
      of: find.byType(PageDots),
      matching: find.byType(GestureDetector),
    );
    await tester.tap(dot.last);
    await tester.pumpAndSettle();
    expect(firstController.index, 1);

    // Move pointer out to release hover hold.
    await gesture.moveTo(const Offset(1439, 899));
    await tester.pumpAndSettle();

    // Swap controller to exercise didUpdateWidget.
    await tester.pumpWidget(buildHero(secondController));
    await tester.pumpAndSettle();
    secondController.next();
    await tester.pumpAndSettle();
    expect(find.text('Second Feature'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('TvHomeHero handles actions, D-pad right on details, and controller swap', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1280, 720);
    addTearDown(tester.view.reset);

    final firstController = HomeHeroController()..count = 2;
    final secondController = HomeHeroController()..count = 2;
    addTearDown(firstController.dispose);
    addTearDown(secondController.dispose);

    final items = _sampleItems();
    HomeHeroItem? played;
    HomeHeroItem? detailed;

    Widget buildHero(HomeHeroController controller) => TestApp(
      home: Scaffold(
        body: TvHomeHero(
          data: HomeHeroData(
            items: items,
            controller: controller,
            artwork: _PendingArtwork(),
            onPlay: (item) => played = item,
            onDetails: (item) => detailed = item,
            playLabel: (_) => 'Play',
          ),
        ),
      ),
    );

    await tester.pumpWidget(buildHero(firstController));
    await tester.pumpAndSettle();

    expect(find.text('First Feature'), findsOneWidget);
    expect(find.byType(PageDots), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('tv-home-hero-play')));
    await tester.tap(find.byKey(const ValueKey('tv-home-hero-details')));
    expect(played?.id, 'm1');
    expect(detailed?.id, 'm1');

    // Move focus to details button and press ArrowRight to advance hero.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(firstController.index, 1);
    expect(find.text('Second Feature'), findsOneWidget);

    // Swap controller to exercise didUpdateWidget.
    await tester.pumpWidget(buildHero(secondController));
    await tester.pumpAndSettle();
    secondController.next();
    await tester.pumpAndSettle();
    expect(find.text('Second Feature'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });
}
