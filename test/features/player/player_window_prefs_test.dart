import 'dart:async';
import 'dart:convert';

import 'package:desktop_multi_window/desktop_multi_window.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/player_window.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/player/input/player_keymap.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/state/player_action.dart';
import 'package:openplayx/presentation/player/state/player_prefs.dart';

import '../../app_test_host.dart';
import 'player_page_test.dart' show FakeBackend;

const _native = MethodChannel('mixin.one/desktop_multi_window');
const _ipc = MethodChannel('mixin.one/desktop_multi_window/channels');

final _changed = const PlayerPrefs().copyWith(
  jumpBack: const Duration(seconds: 5),
  jumpForward: const Duration(seconds: 30),
);

final _keymap = PlayerKeymap.standard
    .change(PlayerAction.togglePlay, LogicalKeyboardKey.keyU)
    .keymap!;

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  final messenger = binding.defaultBinaryMessenger;
  tearDown(() {
    messenger.setMockMethodCallHandler(_native, null);
    messenger.setMockMethodCallHandler(_ipc, null);
  });

  test('windows open with the preferences and hear of changes until they '
      'close', () async {
    final requests = <Map<String, dynamic>>[];
    final open = <String>[];
    final sent = <(String, Object?)>[];
    messenger.setMockMethodCallHandler(_native, (call) async {
      if (call.method == 'createWindow') {
        requests.add(
          jsonDecode((call.arguments as Map)['arguments'] as String)
              as Map<String, dynamic>,
        );
        open.add('window-${requests.length}');
        return open.last;
      }
      return [
        for (final id in open) {'windowId': id, 'windowArgument': ''},
      ];
    });
    messenger.setMockMethodCallHandler(_ipc, (call) async {
      final payload = call.arguments as Map;
      expect(payload['method'], isIn(['player_prefs', 'player_keymap']));
      final window = (payload['channel'] as String).split('/').last;
      sent.add((window, payload['arguments']));
      // One that does not answer must not matter to the other.
      if (window == 'window-1') throw PlatformException(code: 'NO_HANDLER');
      return null;
    });
    Future<void> settle() => Future<void>.delayed(Duration.zero);
    SourceSelection clip() => SourceSelection(
      'clip',
      PlayableStream(Uri.parse('http://127.0.0.1/clip')),
    );

    final windows = PlayerWindows()..setPrefs(const PlayerPrefs());
    expect(await windows.open(clip()), isTrue);
    expect(requests.single['playerPrefs'], const PlayerPrefs().encode());
    windows.setPrefs(_changed);
    await settle();
    expect(sent, [('window-1', _changed.encode())]);
    // Other settings change too; nothing new for the player.
    windows.setPrefs(_changed);
    await settle();
    expect(sent, hasLength(1));

    expect(await windows.open(clip()), isTrue);
    expect(requests.last['playerPrefs'], _changed.encode());
    sent.clear();
    const initial = PlayerPrefs();
    windows.setPrefs(initial);
    await settle();
    expect(sent, [
      ('window-1', initial.encode()),
      ('window-2', initial.encode()),
    ]);

    open.remove('window-1');
    await messenger.handlePlatformMessage(
      _native.name,
      const StandardMethodCodec().encodeMethodCall(
        const MethodCall('onWindowsChanged'),
      ),
      (_) {},
    );
    await settle();
    await settle();
    sent.clear();
    windows.setPrefs(_changed);
    await settle();
    expect(sent, [('window-2', _changed.encode())]);

    // Changed keys go the same way.
    sent.clear();
    windows.setKeymap(_keymap);
    windows.setKeymap(_keymap);
    await settle();
    expect(sent, [('window-2', _keymap.encode())]);
    expect(await windows.open(clip()), isTrue);
    expect(requests.last['playerKeymap'], _keymap.encode());
  });

  testWidgets('an open window takes changed preferences over', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    tester.view.physicalSize = const Size(1100, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    messenger.setMockMethodCallHandler(
      _native,
      (call) async => call.method == 'getWindowDefinition'
          ? {'windowId': 'prefs-child', 'windowArgument': ''}
          : null,
    );
    messenger.setMockMethodCallHandler(_ipc, (_) async => null);
    await tester.pumpWidget(
      TestApp(
        home: PlayerWindowPage(
          backend: FakeBackend(),
          request: const {'name': 'clip', 'uri': 'http://127.0.0.1/clip'},
        ),
      ),
    );
    await tester.pumpAndSettle();
    final l = AppLocalizations.of(tester.element(find.byType(PlayerPage)));
    expect(find.byTooltip(l.rewind(10)), findsOneWidget);
    Future<void> tell(String method, String data) async {
      final done = Completer<void>();
      await messenger.handlePlatformMessage(
        _ipc.name,
        const StandardMethodCodec().encodeMethodCall(
          MethodCall('methodCall', {
            'channel': 'mixin.one/window_controller/prefs-child',
            'method': method,
            'arguments': data,
          }),
        ),
        (_) => done.complete(),
      );
      await done.future;
      await tester.pumpAndSettle();
    }

    await tell('player_prefs', _changed.encode());
    expect(find.byTooltip(l.rewind(5)), findsOneWidget);
    expect(find.byTooltip(l.forward(30)), findsOneWidget);
    // The open help shows at once that the digits work.
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.slash);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.pumpAndSettle();
    expect(find.text(l.plShortcutPercent), findsNothing);
    await tell('player_prefs', _changed.copyWith(digitSeek: true).encode());
    expect(find.text(l.plShortcutPercent), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    await tell('player_keymap', _keymap.encode());
    expect(find.byTooltip(l.pause), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pumpAndSettle();
    expect(find.byTooltip(l.pause), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyU);
    await tester.pumpAndSettle();
    expect(find.byTooltip(l.pause), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
    await WindowController.fromWindowId('prefs-child')
        .setWindowMethodHandler(null);
  });
}
