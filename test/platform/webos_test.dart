import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/adapters/webos_video_platform.dart';
import 'package:openplayx/platform/input/remote_back.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_style.dart';

void main() {
  testWidgets('Back leaves pages one by one, then asks webOS to exit', (
    tester,
  ) async {
    final navigator = GlobalKey<NavigatorState>();
    var exits = 0;
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: navigator,
        builder: (_, child) => RemoteBack(
          navigator: navigator,
          exit: () async => exits++,
          child: child!,
        ),
        home: const Focus(autofocus: true, child: Text('home')),
      ),
    );
    navigator.currentState!.push(
      MaterialPageRoute<void>(
        builder: (_) => const Focus(autofocus: true, child: Text('details')),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('details'), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('home'), findsOneWidget);
    expect(find.text('details'), findsNothing);
    expect(exits, 0);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(exits, 1);
  });

  testWidgets('Video covers its area on the scaled television canvas', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(1920, 1080)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final resized = <Map<Object?, Object?>>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('webos/exported_windows'),
      (call) async {
        if (call.method == 'resize') resized.add(call.arguments as Map);
        return null;
      },
    );
    final platform = WebosVideoPlatform();
    await tester.pumpWidget(
      MaterialApp(
        home: TvViewport(
          child: Builder(
            builder: (context) {
              WebosVideoPlatform.updateScale(context);
              return const SizedBox.expand();
            },
          ),
        ),
      ),
    );
    await platform.viewRect(1, 0, 0, 1280, 720);
    expect(resized.single['dstRect'], [0, 0, 1920, 1080]);
    // Applied by VideoPlayerController after every open; must not throw.
    await platform.setVolume(1, 1);
  });
}
