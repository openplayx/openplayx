import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/windows_window_chrome.dart';

void main() {
  testWidgets('Windows caption buttons and drag use the main window channel', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    const channel = MethodChannel('openplayx/window_chrome');
    final messenger = tester.binding.defaultBinaryMessenger;
    final calls = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      return call.method == 'isMaximized' ? false : null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    const content = Key('content');

    await tester.pumpWidget(
      WidgetsApp(
        color: Colors.black,
        builder: (context, _) {
          expect(
            Localizations.of<MaterialLocalizations>(
              context,
              MaterialLocalizations,
            ),
            isNull,
          );
          return Theme(
            data: ThemeData(),
            child: WindowsWindowChrome.wrap(
              const SizedBox.expand(key: content),
            ),
          );
        },
      ),
    );
    expect(calls, ['isMaximized']);
    await tester.tap(find.byIcon(Icons.remove));
    await tester.tap(find.byIcon(Icons.crop_square));
    await tester.dragFrom(const Offset(100, 16), const Offset(80, 0));
    await tester.tap(find.byIcon(Icons.close));
    expect(calls, [
      'isMaximized',
      'minimize',
      'toggleMaximize',
      'startDrag',
      'close',
    ]);

    Future<void> notify(String method, bool value) async {
      await messenger.handlePlatformMessage(
        channel.name,
        const StandardMethodCodec().encodeMethodCall(MethodCall(method, value)),
        (_) {},
      );
      await tester.pumpAndSettle();
    }

    await notify('maximizedChanged', true);
    expect(find.byIcon(Icons.filter_none), findsOneWidget);
    final contentElement = tester.element(find.byKey(content));
    final windowSize = tester.getSize(find.byType(WindowsWindowChrome));
    await notify('fullScreenChanged', true);
    expect(find.byIcon(Icons.close), findsNothing);
    expect(tester.element(find.byKey(content)), same(contentElement));
    expect(tester.getSize(find.byKey(content)), windowSize);

    await notify('fullScreenChanged', false);
    expect(find.byIcon(Icons.filter_none), findsOneWidget);
    expect(tester.element(find.byKey(content)), same(contentElement));
    expect(tester.getSize(find.byKey(content)).height, windowSize.height - 32);
  });
}
