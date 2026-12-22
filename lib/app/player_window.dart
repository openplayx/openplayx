import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:desktop_multi_window/desktop_multi_window.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/app_platform.dart';
import '../core/capabilities/media_preview_capability.dart';
import '../core/capabilities/source_capability.dart';
import '../data/configuration/server_environment.dart';
import '../data/remote_access/remote_transport.dart';
import '../capabilities/sources/source_manager.dart';
import '../presentation/player/player_page.dart';
import '../capabilities/playback/adapters/player_engines.dart';
import 'app.dart';
import '../presentation/settings/app_theme_controller.dart';
import '../presentation/player/state/player_prefs.dart';
import '../data/analytics/analytics_service.dart';
import '../data/analytics/playback_startup_reporting.dart';
import '../core/diagnostics/playback_startup.dart';
import '../data/diagnostics/playback_startup_trace.dart';

/// First dart-entrypoint argument desktop_multi_window gives to a sub-window.
const playerWindowEntryArgument = 'multi_window';

/// Native bridge registered by the macOS runner for every sub-window.
const _nativeChannel = MethodChannel('openplayx/player_window');

String? _analyticsOwner;
final _windowStartups = <String, PlaybackStartup>{};
Future<void> initializeAnalyticsWindowBridge() async {
  if (!supportsPlayerWindow) return;
  try {
    final owner = await WindowController.fromCurrentEngine();
    _analyticsOwner = owner.windowId;
    await owner.setWindowMethodHandler((call) async {
      if (_previewCalls.contains(call.method)) return _servePreview(call);
      if (call.method != 'analytics_event') throw MissingPluginException();
      final data = Map<String, dynamic>.from(call.arguments as Map);
      final properties = <String, Object>{};
      for (final entry in (data['properties'] as Map).entries) {
        if (entry.value is String ||
            entry.value is bool ||
            entry.value is num) {
          properties[entry.key as String] = entry.value as Object;
        }
      }
      final event = data['event'] as String;
      final startup = _windowStartups[properties['playback_id']];
      if (startup != null &&
          {'playback_started', 'playback_startup_completed'}.contains(event)) {
        for (final entry in startup.properties.entries) {
          if ({
            'cache_read_bytes',
            'source_read_bytes',
            'cache_status',
            'first_byte_ms',
            'first_source_read_ms',
            'first_source_byte_ms',
          }.contains(entry.key)) {
            properties[entry.key] = entry.value;
          }
        }
      }
      if (startup != null && event == 'playback_started') {
        startup.completeTransfer();
      }
      if (startup != null && event == 'playback_startup_completed') {
        _windowStartups.remove(startup.id);
        startup.completeTransfer();
        unawaited(reportPlaybackStartup(startup.requestedAt!, properties));
      }
      await AnalyticsService.instance.capture(event, properties);
      return null;
    });
  } catch (_) {
    /* Secondary-engine telemetry is best effort. */
  }
}

// The source and its credentials stay in the main engine. A player window gets
// the layout of the thumbnails and asks here for their sheets.
const _previewCalls = {'preview_sheet', 'preview_cancel'};
final _windowPreviews = <String, MediaPreviews>{};
final _windowPreviewLoads = <(String, int), Completer<void>>{};
int _windowPreviewKeys = 0;

Future<Uint8List?> _servePreview(MethodCall call) async {
  final args = Map<String, dynamic>.from(call.arguments as Map);
  final key = args['key'] as String;
  final load = (key, args['request'] as int);
  if (call.method == 'preview_cancel') {
    _cancelPreview(load);
    return null;
  }
  final cancelled = _windowPreviewLoads[load] = Completer<void>();
  try {
    return await _windowPreviews[key]!.load(
      args['sheet'] as int,
      cancelled.future,
    );
  } catch (_) {
    // The reason may name the server and is of no use to the window.
    throw PlatformException(code: 'previewUnavailable');
  } finally {
    _windowPreviewLoads.remove(load);
  }
}

void _cancelPreview((String, int) load) {
  final cancelled = _windowPreviewLoads.remove(load);
  if (cancelled != null && !cancelled.isCompleted) cancelled.complete();
}

void _closePreviews(String? key) {
  if (key == null) return;
  _windowPreviews.remove(key);
  _windowPreviewLoads.keys
      .where((load) => load.$1 == key)
      .toList()
      .forEach(_cancelPreview);
}

/// The thumbnails that the owner of this window serves, see [_servePreview].
MediaPreviews? _ownerPreviews(Map<String, dynamic> request) {
  final owner = request['analyticsOwner'];
  final description = request['previews'];
  if (owner is! String || description is! Map) return null;
  final grid = MediaPreviewGrid.fromJson(description['grid']);
  final key = description['key'];
  if (grid == null || key is! String) return null;
  final window = WindowController.fromWindowId(owner);
  var requests = 0;
  return MediaPreviews(
    id: key,
    grid: grid,
    load: (sheet, cancelled) async {
      final id = {'key': key, 'request': requests++};
      var done = false;
      unawaited(
        cancelled.then((_) async {
          if (done) return;
          try {
            await window.invokeMethod<void>('preview_cancel', id);
          } catch (_) {
            // The owner is gone, and the request with it.
          }
        }),
      );
      try {
        final bytes = await window.invokeMethod<Uint8List>('preview_sheet', {
          ...id,
          'sheet': sheet,
        });
        return bytes!;
      } finally {
        done = true;
      }
    },
  );
}

/// Each desktop runner registers the plugins and the close bridge for these.
/// Keep Windows playback on the main engine while Flutter's ANGLE multi-engine
/// fix is pending on stable (flutter/flutter#197347).
bool get supportsPlayerWindow =>
    !kIsWeb &&
    !AppPlatform.isSmartTv &&
    (Platform.isMacOS || Platform.isLinux) &&
    playbackEngineSupported;

/// Keep new playback engines on the main process environment until restart.
ServerTarget? playerWindowServerTarget(List<String> args) {
  if (args.length < 3 || args.first != playerWindowEntryArgument) return null;
  final target = (jsonDecode(args[2]) as Map)['serverEnvironment'];
  if (target == null) return null;
  return ServerTarget.values.firstWhere((value) => value.name == target);
}

/// Entry point for engines that desktop_multi_window created for playback.
Future<bool> runPlayerWindowIfRequested(List<String> args) async {
  if (args.isEmpty || args.first != playerWindowEntryArgument) return false;
  WidgetsFlutterBinding.ensureInitialized();
  final request = jsonDecode(args.length > 2 ? args[2] : '{}');
  final ownerId = request['analyticsOwner'] as String?;
  if (ownerId != null) {
    AnalyticsService.instance.forwardTo((event, properties) async {
      await WindowController.fromWindowId(ownerId).invokeMethod<void>(
        'analytics_event',
        {'event': event, 'properties': properties},
      );
    });
  }
  final appearance = AppThemeController();
  await appearance.load();
  // Also what the main window could not save.
  if (request['playerPrefs'] case final String prefs) {
    appearance.followPlayerPrefs(prefs);
  }
  runApp(
    OpenPlayXApp(
      appearance: appearance,
      home: PlayerWindowPage(request: request as Map<String, dynamic>),
    ),
  );
  return true;
}

/// Opens playback requests from the main window in their own OS windows.
class PlayerWindows {
  WindowController? _active;
  Map<String, dynamic>? lastSnapshot;
  bool get hasActive => _active != null;

  final _open = <WindowController>{};
  PlayerPrefs? _prefs;

  /// Hands changed preferences to every open window and those to come.
  void setPrefs(PlayerPrefs prefs) {
    if (identical(prefs, _prefs)) return;
    _prefs = prefs;
    for (final window in _open) {
      unawaited(
        window.invokeMethod<void>('player_prefs', prefs.encode()).catchError((
          Object error,
        ) {
          debugPrint('Player window preferences update failed: $error');
        }),
      );
    }
  }

  /// Ask the actual playback engine rather than the main window's idle
  /// embedded player. Wait only when opening while the child engine starts.
  Future<Map<String, dynamic>> snapshot({bool waitForSession = false}) async {
    final window = _active;
    if (window == null) return {'status': 'idle', 'session_id': null};
    for (var i = 0; i < (waitForSession ? 100 : 1); i++) {
      try {
        final raw = await window
            .invokeMethod<Map<Object?, Object?>>('assistant_snapshot')
            .timeout(const Duration(seconds: 2));
        if (_active != window) throw StateError('staleSession');
        if (raw != null) {
          lastSnapshot = Map<String, dynamic>.from(raw);
          if (!waitForSession || lastSnapshot!['session_id'] != null) {
            return lastSnapshot!;
          }
        }
      } on PlatformException {
        // The child may not have installed its handler yet.
      } on MissingPluginException {
        // The child engine is still starting.
      } on WindowChannelException catch (e) {
        if (!waitForSession ||
            !{
              'CHANNEL_NOT_FOUND',
              'CHANNEL_UNREGISTERED',
              'NO_HANDLER',
            }.contains(e.code)) {
          rethrow;
        }
      } on TimeoutException {
        if (!waitForSession) rethrow;
      }
      if (waitForSession) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
    }
    throw StateError('playbackNotReady');
  }

  Future<Map<String, dynamic>> control(
    String command,
    Map<String, dynamic> args,
  ) async {
    final window = _active;
    if (window == null) throw StateError('staleSession');
    try {
      final raw = await window.invokeMethod<Map<Object?, Object?>>(
        'assistant_control',
        {'command': command, 'arguments': args},
      );
      if (_active != window || raw == null) throw StateError('staleSession');
      return lastSnapshot = Map<String, dynamic>.from(raw);
    } on WindowChannelException catch (e) {
      throw StateError(
        RegExp(r'^[a-zA-Z]{1,40}$').hasMatch(e.code)
            ? e.code
            : 'playbackRejected',
      );
    }
  }

  /// Returns false when the window could not be created, so the caller can fall
  /// back to the embedded player. [selection]'s stream stays owned by the main
  /// window and is released once the player window closes.
  Future<bool> open(SourceSelection selection) async {
    final sourceId = selection.ref?.instanceId;
    final startup = selection.stream.startup;
    if (startup != null && _analyticsOwner != null) {
      _windowStartups[startup.id!] = startup;
    }
    final previews = selection.stream.previews;
    String? previewKey;
    if (previews != null && _analyticsOwner != null) {
      previewKey = '${_windowPreviewKeys++}';
      _windowPreviews[previewKey] = previews;
    }
    try {
      final controller = await WindowController.create(
        WindowConfiguration(
          hiddenAtLaunch: true,
          arguments: jsonEncode({
            'serverEnvironment': ServerEnvironment.active.name,
            if (_analyticsOwner != null) 'analyticsOwner': _analyticsOwner,
            'uri': selection.stream.uri.toString(),
            if (_prefs case final prefs?) 'playerPrefs': prefs.encode(),
            if (selection.stream.startup case final startup?)
              'startup': startup.snapshot(),
            'name': selection.name,
            if (previewKey != null)
              'previews': {'key': previewKey, 'grid': previews!.grid.toJson()},
            if (sourceId != null)
              'localPath': RemoteTransport.selectedPaths[sourceId]?.$1 ?? true,
            if (selection.ref != null)
              'ref': {
                'instance': selection.ref!.instanceId,
                'id': selection.ref!.id,
              },
            if (selection.startFromBeginning) 'startFromBeginning': true,
          }),
        ),
      );
      startup?.transfer();
      _active = controller;
      _open.add(controller);
      lastSnapshot = null;
      final path = sourceId == null
          ? null
          : _PlayerWindowPath(controller, sourceId);
      unawaited(
        _releaseWhenClosed(controller, selection.stream, path, previewKey),
      );
      return true;
    } catch (_) {
      if (startup != null) _windowStartups.remove(startup.id);
      _closePreviews(previewKey);
      return false;
    }
  }

  Future<void> _releaseWhenClosed(
    WindowController window,
    PlayableStream stream,
    _PlayerWindowPath? path,
    String? previewKey,
  ) async {
    try {
      // The window exists as soon as create() returns; wait until it is gone.
      await for (final _ in onWindowsChanged) {
        final open = (await WindowController.getAll()).any(
          (w) => w.windowId == window.windowId,
        );
        if (!open) break;
      }
    } finally {
      _closePreviews(previewKey);
      await path?.dispose();
      _open.remove(window);
      if (_active?.windowId == window.windowId) {
        _active = null;
        lastSnapshot = null;
      }
      final startup = stream.startup;
      if (startup != null && _windowStartups.remove(startup.id) != null) {
        startup.finish('cancelled');
      }
      await stream.release();
    }
  }
}

/// Transport state lives in the main engine, which also owns the stream.
/// Keep each child updated independently, including changes during startup.
class _PlayerWindowPath {
  _PlayerWindowPath(this.window, this.sourceId) {
    _changes = RemoteTransport.pathChanges.listen((id) {
      if (id == sourceId) _schedule();
    });
    _schedule();
  }

  final WindowController window;
  final String sourceId;
  late final StreamSubscription<String> _changes;
  bool _disposed = false;
  bool _sending = false;
  bool _pending = false;

  void _schedule() {
    _pending = true;
    if (!_sending) unawaited(_send());
  }

  Future<void> _send() async {
    _sending = true;
    try {
      while (!_disposed && _pending) {
        _pending = false;
        try {
          await window
              .invokeMethod<void>('playback_path', {
                'sourceId': sourceId,
                'local': RemoteTransport.selectedPaths[sourceId]?.$1 ?? true,
              })
              .timeout(const Duration(seconds: 2));
        } on MissingPluginException {
          _pending = true;
        } on TimeoutException {
          _pending = true;
        } on WindowChannelException catch (e) {
          if (!{
            'CHANNEL_NOT_FOUND',
            'CHANNEL_UNREGISTERED',
            'NO_HANDLER',
          }.contains(e.code)) {
            debugPrint('Player window path update failed: $e');
            return;
          }
          _pending = true;
        }
        if (_pending && !_disposed) {
          await Future<void>.delayed(const Duration(milliseconds: 100));
        }
      }
    } finally {
      _sending = false;
    }
  }

  Future<void> dispose() async {
    _disposed = true;
    await _changes.cancel();
  }
}

/// Root of a player window: one [PlayerPage] playing the requested stream.
class PlayerWindowPage extends StatefulWidget {
  const PlayerWindowPage({super.key, required this.request, this.backend});
  final Map<String, dynamic> request;
  final PlayerBackend? backend;
  @override
  State<PlayerWindowPage> createState() => _PlayerWindowPageState();
}

class _PlayerWindowPageState extends State<PlayerWindowPage> {
  final _player = GlobalKey<PlayerPageState>();
  late final _backend = widget.backend ?? createPlayerBackend();
  bool _closing = false;

  @override
  void initState() {
    super.initState();
    // The runner holds back a native close request (title-bar button, Alt+F4)
    // and asks us to stop playback first; `close` then really closes it.
    _nativeChannel.setMethodCallHandler((call) async {
      if (call.method == 'windowClosing') await _close();
      return null;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _start());
  }

  Future<void> _start() async {
    final request = widget.request;
    final ref = request['ref'] as Map<String, dynamic>?;
    if (ref != null && request['localPath'] is bool) {
      RemoteTransport.selectPath(
        ref['instance'] as String,
        request['localPath'] as bool,
      );
    }
    final selection = SourceSelection(
      request['name'] as String? ?? '',
      PlayableStream(
        Uri.parse(request['uri'] as String),
        startup: request['startup'] is Map
            ? createPlaybackStartup(
                snapshot: Map<String, dynamic>.from(request['startup'] as Map),
              )
            : null,
        previews: _ownerPreviews(request),
      ),
      ref: ref == null
          ? null
          : ResourceRef(ref['instance'] as String, ref['id'] as String),
      startFromBeginning: request['startFromBeginning'] == true,
    );
    final window = await WindowController.fromCurrentEngine();
    await window.setWindowMethodHandler((call) async {
      if (call.method == 'playback_path') {
        if (_closing) return null;
        final args = Map<String, dynamic>.from(call.arguments as Map);
        if (args['sourceId'] == selection.ref?.instanceId) {
          RemoteTransport.selectPath(
            args['sourceId'] as String,
            args['local'] as bool,
          );
        }
        return null;
      }

      if (call.method == 'player_prefs') {
        if (mounted) {
          AppAppearance.maybeOf(context)
              ?.followPlayerPrefs(call.arguments as String);
        }
        return null;
      }

      final player = _player.currentState;
      if (player == null || _closing) {
        throw PlatformException(code: 'staleSession');
      }
      if (call.method == 'assistant_snapshot') {
        return player.assistantSnapshot();
      }
      if (call.method == 'assistant_control') {
        final args = Map<String, dynamic>.from(call.arguments as Map);
        try {
          return await player.assistantControl(
            args['command'] as String,
            Map<String, dynamic>.from(args['arguments'] as Map),
          );
        } on StateError catch (e) {
          throw PlatformException(code: e.message);
        }
      }
      throw MissingPluginException();
    });
    await window.show();
    await _player.currentState?.playSelection(selection);
  }

  Future<void> _stop() async {
    if (_closing) return;
    _closing = true;
    await _player.currentState?.stopPlayback();
  }

  Future<void> _close() async {
    await _stop();
    await _nativeChannel.invokeMethod<void>('close');
  }

  @override
  void dispose() {
    _nativeChannel.setMethodCallHandler(null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PlayerPage(
    key: _player,
    backend: _backend,
    showBack: false,
    onExit: () => unawaited(_close()),
  );
}
