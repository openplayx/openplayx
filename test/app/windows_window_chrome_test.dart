import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/app/windows_window_chrome.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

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
              background: Colors.black,
            ),
          );
        },
      ),
    );
    expect(calls, ['isMaximized', 'setBorder']);
    await tester.tap(find.byIcon(Icons.remove));
    await tester.tap(find.byIcon(Icons.crop_square));
    await tester.dragFrom(const Offset(100, 16), const Offset(80, 0));
    await tester.tap(find.byIcon(Icons.close));
    expect(calls, [
      'isMaximized',
      'setBorder',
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

  // The runner reclaims the system caption, so an App without this chrome has
  // no usable window buttons and cannot be dragged.
  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    testWidgets('the App shows usable window controls on Windows ($mode)', (
      tester,
    ) async {
      final calls = await _pumpApp(tester, TargetPlatform.windows, mode);

      final window = tester.getRect(find.byType(OpenPlayXApp));
      final page = tester.getRect(find.byKey(_home));
      expect(page.top, window.top + 32);
      for (final (icon, method) in [
        (Icons.remove, 'minimize'),
        (Icons.crop_square, 'toggleMaximize'),
        (Icons.close, 'close'),
      ]) {
        final button = find.widgetWithIcon(IconButton, icon);
        expect(tester.getSize(button), const Size(46, 32));
        final color = IconTheme.of(tester.element(find.byIcon(icon))).color!;
        expect(
          ThemeData.estimateBrightnessForColor(color),
          mode == ThemeMode.dark ? Brightness.light : Brightness.dark,
        );
        calls.clear();
        await tester.tap(button);
        expect(calls, [method]);
      }
      calls.clear();
      await tester.dragFrom(const Offset(100, 16), const Offset(80, 0));
      expect(calls, ['startDrag']);
      // Let the double-tap recognizer's countdown finish.
      await tester.pump(const Duration(milliseconds: 100));
    });
  }

  // The system draws a thin border above the App. Left to the system theme it
  // is a white line over a dark App.
  testWidgets('the window border follows the App theme', (tester) async {
    final borders = <Map<Object?, Object?>>[];
    final appearance = AppThemeController(initialMode: ThemeMode.light);
    addTearDown(appearance.dispose);
    await _pumpApp(
      tester,
      TargetPlatform.windows,
      ThemeMode.light,
      appearance: appearance,
      borders: borders,
    );
    int background() =>
        ShadTheme.of(tester.element(find.byKey(_home))).colorScheme.background
            .toARGB32() &
        0xFFFFFF;

    expect(borders.last, {'rgb': background(), 'dark': false});
    // Saving the choice uses real files, which never finish in fake time.
    unawaited(appearance.setMode(ThemeMode.dark));
    await tester.pumpAndSettle();
    expect(borders.last, {'rgb': background(), 'dark': true});
    unawaited(appearance.setMode(ThemeMode.light));
    await tester.pumpAndSettle();
    expect(borders.last, {'rgb': background(), 'dark': false});
  });

  for (final platform in [TargetPlatform.macOS, TargetPlatform.android]) {
    testWidgets('the App adds no window controls on $platform', (tester) async {
      await _pumpApp(tester, platform, ThemeMode.light);
      expect(find.byType(WindowsWindowChrome), findsNothing);
      expect(tester.getRect(find.byKey(_home)).top, 0);
    });
  }
}

const _home = Key('home');

Future<List<String>> _pumpApp(
  WidgetTester tester,
  TargetPlatform platform,
  ThemeMode mode, {
  AppThemeController? appearance,
  List<Map<Object?, Object?>>? borders,
}) async {
  debugDefaultTargetPlatformOverride = platform;
  addTearDown(() => debugDefaultTargetPlatformOverride = null);
  const channel = MethodChannel('openplayx/window_chrome');
  final messenger = tester.binding.defaultBinaryMessenger;
  final calls = <String>[];
  messenger.setMockMethodCallHandler(channel, (call) async {
    calls.add(call.method);
    if (call.method == 'setBorder') borders?.add(call.arguments as Map);
    return call.method == 'isMaximized' ? false : null;
  });
  addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
  if (appearance == null) {
    appearance = AppThemeController(initialMode: mode);
    addTearDown(appearance.dispose);
  }
  await tester.pumpWidget(
    OpenPlayXApp(
      appearance: appearance,
      home: const SizedBox.expand(key: _home),
    ),
  );
  await tester.pumpAndSettle();
  return calls;
}
