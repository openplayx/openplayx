// Standalone real-device acceptance app. Launch without a debugger/test runner
// so the runner cannot keep the device awake on the app's behalf.
import 'dart:async';
import 'dart:convert';
import 'dart:io';

// Keep the same Material facade as the production app while Flutter migrates it.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:openplayx_media/openplayx_media.dart';
import 'package:path_provider/path_provider.dart';

import 'package:openplayx/capabilities/display/screen_awake.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/features/player/controller/player_controller.dart';

import 'support/test_video.dart';

const _seconds = int.fromEnvironment('SCREEN_AWAKE_SECONDS', defaultValue: 600);
const _pauseSeconds = int.fromEnvironment(
  'SCREEN_AWAKE_PAUSE_SECONDS',
  defaultValue: 180,
);
const _channel = MethodChannel('openplayx/screen_awake');

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MaterialApp(home: _Probe()));
}

class _Probe extends StatefulWidget {
  const _Probe();
  @override
  State<_Probe> createState() => _ProbeState();
}

class _ProbeState extends State<_Probe> with WidgetsBindingObserver {
  PlayerBackend? _backend;
  PlayerController? _controller;
  late File _report;
  String _label = 'Preparing';
  bool _away = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => unawaited(_run()));
  }

  Future<void> _record(
    String event, [
    Map<String, Object?> data = const {},
  ]) async {
    final entry = {
      'at': DateTime.now().toUtc().toIso8601String(),
      'event': event,
      ...data,
    };
    await _report.writeAsString(
      '${jsonEncode(entry)}\n',
      mode: FileMode.append,
      flush: true,
    );
    debugPrint('SCREEN_AWAKE ${jsonEncode(entry)}');
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _away =
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden ||
        state == AppLifecycleState.detached;
    _controller?.setBackground(_away);
  }

  Future<void> _run() async {
    final directory = await getApplicationDocumentsDirectory();
    _report = File('${directory.path}/screen_awake_acceptance.jsonl');
    await _report.writeAsString('');
    try {
      final file = await createTestVideo(directory);
      await _record('started', {
        'os': Platform.operatingSystem,
        'version': Platform.operatingSystemVersion,
        'seconds': _seconds,
      });
      for (final engine in ['libvlc', 'mpv']) {
        final backend = engine == 'libvlc' ? LibVlcBackend() : MpvBackend();
        await _record('backend_created', {'engine': engine});
        final controller = PlayerController(
          backend: backend,
          sources: SourceManager(),
          attempt: (action) async {
            await action();
            return true;
          },
          canControl: () => true,
          onSaveFailed: () {},
          onTitle: (_) {},
          onSleepFinished: () {},
          onCommandFailed: () {},
          onStatusChanged: () {},
          onBoostEnded: () {},
        );
        _controller = controller;
        await _record('controller_created', {'engine': engine});
        setState(() {
          _backend = backend;
          _label = '$engine: opening';
        });
        await WidgetsBinding.instance.endOfFrame;
        await _record('view_attached', {'engine': engine});
        controller.beginMedia('wake-lock-acceptance.mp4');
        await _record('open_requested', {'engine': engine});
        await backend.open(file.uri).timeout(const Duration(seconds: 45));
        await _record('opened', {'engine': engine});
        final opening = Stopwatch()..start();
        while (backend.value.status != PlaybackStatus.playing ||
            backend.value.position < const Duration(milliseconds: 300)) {
          if (opening.elapsed > const Duration(seconds: 45)) {
            throw StateError('$engine did not start: ${backend.value.status}');
          }
          await Future<void>.delayed(const Duration(milliseconds: 200));
        }
        await ScreenAwakeCoordinator.shared.settled;
        await _record('playing_started', {'engine': engine});
        final elapsed = Stopwatch()..start();
        var lastLog = -1;
        while (elapsed.elapsed.inSeconds < _seconds) {
          await Future<void>.delayed(const Duration(seconds: 1));
          if (_away) {
            throw StateError('App left the foreground during $engine playback');
          }
          if (backend.value.status != PlaybackStatus.playing) {
            throw StateError('$engine stopped: ${backend.value.status}');
          }
          if (await _channel.invokeMethod<bool>('isEnabled') != true) {
            throw StateError('$engine lost native screen wake lock');
          }
          if (backend.value.position > const Duration(seconds: 8)) {
            await backend.seek(Duration.zero);
          }
          if (elapsed.elapsed.inSeconds ~/ 30 != lastLog) {
            lastLog = elapsed.elapsed.inSeconds ~/ 30;
            await _record('playing_sample', {
              'engine': engine,
              'seconds': elapsed.elapsed.inSeconds,
              'nativeEnabled': true,
              'positionMs': backend.value.position.inMilliseconds,
            });
            if (mounted) {
              setState(() {
                _label =
                    '$engine: ${elapsed.elapsed.inSeconds}s / ${_seconds}s';
              });
            }
          }
        }
        await backend.pause();
        final pausing = Stopwatch()..start();
        while (backend.value.status != PlaybackStatus.paused) {
          if (pausing.elapsed > const Duration(seconds: 15)) {
            throw StateError('$engine did not pause');
          }
          await Future<void>.delayed(const Duration(milliseconds: 100));
        }
        await ScreenAwakeCoordinator.shared.settled;
        if (await _channel.invokeMethod<bool>('isEnabled') != false) {
          throw StateError('$engine did not release native screen wake lock');
        }
        await _record('paused', {
          'engine': engine,
          'playedSeconds': elapsed.elapsed.inSeconds,
          'nativeEnabled': false,
          'observeScreenOffForSeconds': _pauseSeconds,
        });
        if (mounted) {
          setState(() {
            _label = '$engine: paused — observing automatic screen off';
          });
        }
        await Future<void>.delayed(const Duration(seconds: _pauseSeconds));
        // The host records actual display-off state and wakes the device for
        // the next engine. The app itself never simulates a user touch.
        while (_away) {
          await Future<void>.delayed(const Duration(seconds: 1));
        }
        controller.dispose();
        _controller = null;
        setState(() {
          _backend = null;
        });
        await WidgetsBinding.instance.endOfFrame;
        await backend.stop();
        backend.dispose();
        await _record('engine_completed', {'engine': engine});
      }
      await _record('completed');
      if (mounted) {
        setState(() {
          _label =
              'Acceptance playback complete. Check host display observations.';
        });
      }
    } catch (error, stack) {
      _controller?.dispose();
      _controller = null;
      await _record('failed', {'error': '$error', 'stack': '$stack'});
      if (mounted) {
        setState(() {
          _label = 'Failed: $error';
        });
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    _backend?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.black,
    body: Stack(
      children: [
        if (_backend case final backend?)
          Positioned.fill(child: PlayerVideoView(backend: backend)),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(_label, style: const TextStyle(color: Colors.white)),
          ),
        ),
      ],
    ),
  );
}
