import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/files/local_media_picker.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/shell/app_shell.dart';
import 'package:openplayx/presentation/shell/navigation/shell_navigation.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';
import '../../support/fake_sources.dart';
import 'player_page_test.dart' show FakeBackend;
import '../../support/shown_controls.dart';

class _VideoProbe extends StatefulWidget {
  const _VideoProbe();
  @override
  State<_VideoProbe> createState() => _VideoProbeState();
}

class _VideoProbeState extends State<_VideoProbe> {
  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}

class _Backend extends FakeBackend {
  _Backend({this.pictureInPictureOutput = false});
  final bool pictureInPictureOutput;
  int pauses = 0;
  @override
  bool get supportsPictureInPictureOutput => pictureInPictureOutput;
  @override
  Future<int?> pictureInPictureHandle() async => 1;
  @override
  Widget buildVideo() => const _VideoProbe();
  @override
  Future<void> pause() async {
    pauses++;
    final before = value;
    await super.pause();
    if (before.duration > Duration.zero) {
      value = PlayerSnapshot(
        status: value.status,
        position: before.position,
        duration: before.duration,
        canSeek: before.canSeek,
      );
    }
  }
}

void main() {
  const channel = MethodChannel('openplayx/picture_in_picture');
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  final messenger = binding.defaultBinaryMessenger;
  Future<void> changed(bool active, {String method = 'changed'}) async {
    final done = Completer<void>();
    binding.channelBuffers.push(
      channel.name,
      const StandardMethodCodec().encodeMethodCall(MethodCall(method, active)),
      (_) => done.complete(),
    );
    await done.future;
  }

  Future<_Backend> open(
    WidgetTester tester, {
    TargetPlatform platform = TargetPlatform.android,
    bool pictureInPictureOutput = false,
    ValueChanged<PictureInPicturePhase>? onPictureInPicture,
    LibraryService? library,
  }) async {
    debugDefaultTargetPlatformOverride = platform;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final backend = _Backend(pictureInPictureOutput: pictureInPictureOutput);
    await tester.pumpWidget(
      TestApp(
        home: PlayerPage(
          backend: backend,
          onPictureInPicture: onPictureInPicture,
          libraryService: library,
          pickMedia: () async => LocalMedia(Uri.file('/demo.mp4'), 'demo.mp4'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester
        .state<PlayerPageState>(find.byType(PlayerPage))
        .openFileShown();
    await tester.pumpAndSettle();
    return backend;
  }

  tearDown(() {
    messenger.setMockMethodCallHandler(channel, null);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
  });

  testWidgets('unsupported platform and iOS engine hide the PiP action', (
    tester,
  ) async {
    messenger.setMockMethodCallHandler(channel, (_) async => false);
    await open(tester);
    expect(find.byTooltip('画中画'), findsNothing);
    await tester.pumpWidget(const SizedBox());
    messenger.setMockMethodCallHandler(channel, (_) async => true);
    await open(tester, platform: TargetPlatform.iOS);
    // A VLC fallback exposes no AVSampleBufferDisplayLayer output.
    expect(find.byTooltip('画中画'), findsNothing);
  });

  testWidgets('entering PiP ends a held speed', (tester) async {
    messenger.setMockMethodCallHandler(channel, (_) async => true);
    await open(tester);
    final tools = tester
        .state<PlayerPageState>(find.byType(PlayerPage))
        .controller
        .tools;
    final press = await tester.startGesture(const Offset(150, 300));
    await tester.pump(const Duration(milliseconds: 550));
    expect(tools.state.boosting, isTrue);
    await changed(true);
    await tester.pump();
    expect(tools.state.boosting, isFalse);
    await press.up();
    await tester.pumpAndSettle();
  });

  testWidgets(
    'PiP keeps one video view and preserves playback across background and restore',
    (tester) async {
      final calls = <String>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call.method);
        if (call.method == 'isSupported') return true;
        if (call.method == 'enter') {
          await changed(true);
          return true;
        }
        if (call.method == 'exit') await changed(false);
        return null;
      });
      final backend = await open(tester);
      final original = tester.state(find.byType(_VideoProbe));
      final pip = find.byTooltip('画中画');
      final bar = tester.getRect(find.byKey(const Key('player-control-bar')));
      expect(pip, findsOneWidget);
      expect(tester.getCenter(pip).dx, greaterThan(bar.center.dx));
      expect(tester.getCenter(pip).dy, greaterThan(bar.top));
      expect(find.byTooltip('字幕'), findsOneWidget);
      expect(find.byTooltip('播放速度'), findsNothing);
      await tester.tap(find.byTooltip('画中画'));
      await tester.pumpAndSettle();
      expect(calls, contains('enter'));
      expect(find.byKey(const Key('player-control-bar')), findsNothing);
      expect(tester.state(find.byType(_VideoProbe)), same(original));
      binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      await tester.pump();
      expect(backend.pauses, 0);
      expect(backend.value.status, PlaybackStatus.playing);
      binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await changed(false);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('player-control-bar')), findsOneWidget);
      expect(tester.state(find.byType(_VideoProbe)), same(original));
      expect(backend.opened, hasLength(1));
    },
  );

  testWidgets('dismissing PiP while backgrounded pauses audio', (tester) async {
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'isSupported') return true;
      if (call.method == 'enter') {
        await changed(true);
        return true;
      }
      return null;
    });
    final backend = await open(tester);
    await tester.tap(find.byTooltip('画中画'));
    await tester.pumpAndSettle();
    binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await changed(false);
    await tester.pump();
    expect(backend.pauses, greaterThan(0));
    expect(backend.value.status, PlaybackStatus.paused);
  });

  testWidgets(
    'system restore before foreground lifecycle does not pause video',
    (tester) async {
      messenger.setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'isSupported') return true;
        if (call.method == 'enter') {
          await changed(true);
          return true;
        }
        return null;
      });
      final backend = await open(tester);
      await tester.tap(find.byTooltip('画中画'));
      await tester.pumpAndSettle();
      binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      await changed(false, method: 'restoring');
      await tester.pump();
      expect(backend.pauses, 0);
      binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(backend.pauses, 0);
      expect(find.byKey(const Key('player-control-bar')), findsOneWidget);
    },
  );

  testWidgets(
    'failed PiP entry restores controls and normal background pause',
    (tester) async {
      messenger.setMockMethodCallHandler(
        channel,
        (call) async => call.method == 'isSupported',
      );
      final backend = await open(tester);
      await tester.tap(find.byTooltip('画中画'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('player-control-bar')), findsOneWidget);
      binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      await tester.pump();
      expect(backend.pauses, greaterThan(0));
    },
  );

  testWidgets(
    'background transition before native acknowledgement keeps playing',
    (tester) async {
      final entered = Completer<bool>();
      messenger.setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'isSupported') return true;
        if (call.method == 'enter') {
          binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
          return entered.future;
        }
        return null;
      });
      final backend = await open(tester);
      await tester.tap(find.byTooltip('画中画'));
      await tester.pumpAndSettle();
      expect(backend.pauses, 0);
      await changed(true);
      entered.complete(true);
      await tester.pump();
      expect(backend.value.status, PlaybackStatus.playing);
    },
  );

  testWidgets(
    'paused playback can enter PiP and restore using its enabled button',
    (tester) async {
      messenger.setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'isSupported') return true;
        if (call.method == 'enter') {
          await changed(true);
          return true;
        }
        if (call.method == 'exit') await changed(false);
        return null;
      });
      final backend = await open(tester, platform: TargetPlatform.windows);
      await backend.pause();
      await tester.pump();
      await tester.tap(find.byTooltip('画中画'));
      await tester.pumpAndSettle();
      expect(backend.value.status, PlaybackStatus.paused);
      await tester.tap(find.byTooltip('退出画中画'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('画中画'), findsOneWidget);
      expect(backend.value.status, PlaybackStatus.paused);
    },
  );

  testWidgets(
    'desktop mini player restores with Escape without reopening media',
    (tester) async {
      final calls = <String>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call.method);
        if (call.method == 'isSupported') return true;
        if (call.method == 'enter') {
          await changed(true);
          return true;
        }
        if (call.method == 'exit') await changed(false);
        return null;
      });
      final backend = await open(tester, platform: TargetPlatform.windows);
      final original = tester.state(find.byType(_VideoProbe));
      await tester.tap(find.byTooltip('画中画'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('退出画中画'), findsOneWidget);
      expect(tester.state(find.byType(_VideoProbe)), same(original));
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(calls, contains('exit'));
      expect(find.byTooltip('画中画'), findsOneWidget);
      expect(backend.opened, hasLength(1));
    },
  );

  // Windows opens no player windows, so a channel that only they had would
  // hide the button.
  test('the Windows main window answers the PiP channel', () {
    final runner = File('windows/runner/flutter_window.cpp').readAsStringSync();
    final main = runner.substring(
      runner.indexOf('bool FlutterWindow::OnCreate()'),
      runner.indexOf('void FlutterWindow::SetFullscreen('),
    );
    expect(main, contains('"${channel.name}"'));
    expect(main, contains('pip_channel_->SetMethodCallHandler('));
  });

  // Windows plays in the main window, so the App around the player shrinks too.
  Future<(_Backend, List<String>)> openShell(
    WidgetTester tester, {
    bool leaving = false,
  }) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1280, 720);
    final calls = <String>[];
    Future<void> titleBar(bool small) => messenger.handlePlatformMessage(
      'openplayx/window_chrome',
      const StandardMethodCodec().encodeMethodCall(
        MethodCall('pictureInPictureChanged', small),
      ),
      (_) {},
    );
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      if (call.method == 'isSupported') return true;
      if (call.method == 'enter') {
        tester.view.physicalSize = const Size(420, 236);
        await titleBar(true);
        await changed(true);
        return true;
      }
      if (call.method == 'exit' && tester.view.physicalSize.width == 420) {
        tester.view.physicalSize = const Size(1280, 720);
        await titleBar(false);
        await changed(false);
      }
      return null;
    });
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    final sources = Sources();
    final backend = _Backend();
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      debugDefaultTargetPlatformOverride = null;
      tester.view.reset();
      await sources.dispose();
      library.close();
    });
    await tester.pumpWidget(
      TestApp(
        home: AppShell(
          library: library,
          sources: sources,
          backend: backend,
          pickMedia: () async => LocalMedia(Uri.file('/demo.mp4'), 'demo.mp4'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byTooltip('画中画').hitTestable(), findsNothing);
    await tester.tap(find.byKey(const ValueKey('home-open-local-file')));
    await tester.pumpAndSettle();
    tester.state<PlayerPageState>(find.byType(PlayerPage)).showControls();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('画中画'));
    if (leaving) await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();
    return (backend, calls);
  }

  testWidgets('the small Windows window shows only the player and its close '
      'button leaves playback and restores the window', (tester) async {
    final (backend, _) = await openShell(tester);
    expect(tester.view.physicalSize, const Size(420, 236));
    expect(tester.getSize(find.byType(_VideoProbe)), const Size(420, 236));
    expect(find.byType(ShellNavigation).hitTestable(), findsNothing);
    expect(find.byTooltip('AI 助手').hitTestable(), findsNothing);
    expect(find.byTooltip('退出画中画').hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byTooltip('关闭').hitTestable());
    await tester.pumpAndSettle();
    expect(tester.view.physicalSize, const Size(1280, 720));
    expect(find.byType(ShellNavigation).hitTestable(), findsOneWidget);
    expect(find.byTooltip('退出画中画'), findsNothing);
    expect(backend.value.status, isNot(PlaybackStatus.playing));
  });

  testWidgets('leaving playback while PiP starts keeps the library full size', (
    tester,
  ) async {
    final (_, calls) = await openShell(tester, leaving: true);
    expect(calls, isNot(contains('enter')));
    expect(tester.view.physicalSize, const Size(1280, 720));
    expect(find.byType(ShellNavigation).hitTestable(), findsOneWidget);
  });

  testWidgets('Android arms PiP auto-enter only while a video is playing', (
    tester,
  ) async {
    final autoEnter = <bool>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'isSupported') return true;
      if (call.method == 'setAutoEnter') {
        autoEnter.add((call.arguments as Map)['enabled'] == true);
        return true;
      }
      return null;
    });
    final backend = await open(tester);
    expect(autoEnter, isNotEmpty);
    expect(autoEnter.last, isTrue);
    await backend.pause();
    await tester.pumpAndSettle();
    expect(autoEnter.last, isFalse);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
    expect(autoEnter.last, isFalse);
  });

  testWidgets('iOS without a video output never arms PiP auto-enter', (
    tester,
  ) async {
    final armed = <bool>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'setAutoEnter') {
        armed.add((call.arguments as Map)['enabled'] == true);
      }
      return call.method == 'isSupported';
    });
    await open(tester, platform: TargetPlatform.iOS);
    expect(armed, isNot(contains(true)));
  });

  group('iOS auto-enter', () {
    // What the native side is told last: the armed video output, or null.
    String? armed;
    Future<_Backend> openArmed(
      WidgetTester tester, {
      LibraryService? library,
    }) async {
      armed = null;
      messenger.setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'isSupported') return true;
        if (call.method == 'setAutoEnter') {
          final args = call.arguments as Map;
          armed = args['enabled'] == true ? args['handle'] as String : null;
          return armed != null;
        }
        if (call.method == 'enter') return false;
        return null;
      });
      final backend = await open(
        tester,
        platform: TargetPlatform.iOS,
        pictureInPictureOutput: true,
        library: library,
      );
      expect(armed, '1');
      return backend;
    }

    void away() {
      for (final state in [
        AppLifecycleState.inactive,
        AppLifecycleState.hidden,
        AppLifecycleState.paused,
      ]) {
        binding.handleAppLifecycleStateChanged(state);
      }
    }

    testWidgets('is armed only while a video plays', (tester) async {
      final backend = await openArmed(tester);
      await backend.pause();
      await tester.pumpAndSettle();
      expect(armed, isNull);
      away();
      await tester.pump();
      expect(backend.pauses, greaterThan(1));
    });

    testWidgets('keeps playing until the window opens, and is armed again '
        'after the user returns', (tester) async {
      final backend = await openArmed(tester);
      away();
      await tester.pump();
      expect(backend.pauses, 0);
      expect(armed, '1', reason: 'the system may start only now');
      await changed(true, method: 'starting');
      await changed(true);
      await tester.pump();
      expect(backend.value.status, PlaybackStatus.playing);
      await changed(false, method: 'restoring');
      binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(backend.pauses, 0);
      expect(armed, '1');
    });

    testWidgets('pauses when the system opens no window', (tester) async {
      final backend = await openArmed(tester);
      away();
      await changed(false, method: 'closed');
      await tester.pump();
      expect(backend.value.status, PlaybackStatus.paused);
      expect(armed, isNull);
    });

    testWidgets('closing the window pauses', (tester) async {
      final backend = await openArmed(tester);
      away();
      await changed(true, method: 'starting');
      await changed(true);
      await changed(false, method: 'closed');
      await tester.pump();
      expect(backend.value.status, PlaybackStatus.paused);
    });

    testWidgets('closing the window saves how far it played', (tester) async {
      final library = LibraryService(sqlite3.openInMemory(), startSync: false);
      addTearDown(library.close);
      // The library is real; let it catch up.
      Future<void> settle() async {
        for (var i = 0; i < 5; i++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 5)),
          );
          await tester.pump(const Duration(milliseconds: 20));
        }
      }

      final backend = await openArmed(tester, library: library);
      await settle();
      void playTo(int seconds) => backend.value = PlayerSnapshot(
        status: PlaybackStatus.playing,
        position: Duration(seconds: seconds),
        duration: const Duration(seconds: 600),
        canSeek: true,
      );
      Object? saved() {
        final resource = library.resourceFor(
          ResourceRef('@local', '/demo.mp4'),
        );
        return library.checkpoint(resource!['id'] as String)?['position'];
      }

      playTo(60);
      away();
      await settle();
      await changed(true, method: 'starting');
      await changed(true);
      playTo(61);
      playTo(300);
      await changed(false, method: 'closed');
      await settle();
      expect(backend.value.status, PlaybackStatus.paused);
      expect(saved(), 300000);
      await tester.pumpWidget(const SizedBox());
      await settle();
    });

    testWidgets('a glance at the control centre changes nothing', (
      tester,
    ) async {
      final backend = await openArmed(tester);
      binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(backend.pauses, 0);
      expect(armed, '1');
    });

    testWidgets('is armed again after the button failed', (tester) async {
      await openArmed(tester);
      armed = null; // `enter` gives it up.
      tester.state<PlayerPageState>(find.byType(PlayerPage)).showControls();
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('画中画'));
      await tester.pumpAndSettle();
      expect(armed, '1');
    });
  });

  for (final platform in [TargetPlatform.iOS, TargetPlatform.android]) {
    final ios = platform == TargetPlatform.iOS;
    testWidgets('${platform.name}: the host ${ios ? 'follows' : 'never sees'} '
        'PiP phases', (tester) async {
      messenger.setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'isSupported') return true;
        if (call.method == 'enter') {
          await changed(true);
          return true;
        }
        return null;
      });
      final phases = <PictureInPicturePhase>[];
      await open(
        tester,
        platform: platform,
        pictureInPictureOutput: true,
        onPictureInPicture: phases.add,
      );
      Future<void> roundTrip(String ending) async {
        await tester.tap(find.byTooltip('画中画'));
        await tester.pumpAndSettle();
        await changed(false, method: ending);
        await tester.pumpAndSettle();
      }

      await roundTrip('restoring');
      await roundTrip('closed');
      expect(
        phases,
        platform == TargetPlatform.iOS
            ? [
                PictureInPicturePhase.started,
                PictureInPicturePhase.restoring,
                PictureInPicturePhase.started,
                PictureInPicturePhase.closed,
              ]
            : isEmpty,
      );
    });
  }
}
