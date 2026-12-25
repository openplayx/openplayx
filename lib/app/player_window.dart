import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:desktop_multi_window/desktop_multi_window.dart';
import 'package:openplayx_media/openplayx_media.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/app_platform.dart';
import '../core/capabilities/media_chapter.dart';
import '../core/capabilities/media_preview_capability.dart';
import '../core/capabilities/source_capability.dart';
import '../data/configuration/server_environment.dart';
import '../data/remote_access/remote_transport.dart';
import '../capabilities/playback/playback_launcher.dart';
import '../capabilities/sources/source_manager.dart';
import '../presentation/player/player_page.dart';
import '../capabilities/playback/adapters/player_engines.dart';
import 'app.dart';
import '../presentation/settings/app_theme_controller.dart';
import '../presentation/player/input/player_keymap.dart';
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
      if (_mediaCalls.contains(call.method)) return _serveMedia(call);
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

// Other media, such as the next episode, is opened in the main engine too.
const _mediaCalls = {'media_open', 'media_release'};
final _windowSessions = <String, _WindowSession>{};
int _windowSessionKeys = 0;

Future<String?> _serveMedia(MethodCall call) async {
  final args = Map<String, dynamic>.from(call.arguments as Map);
  final session = _windowSessions[args['session']];
  if (call.method == 'media_release') {
    await session?.release(args['media'] as String);
    return null;
  }
  final select = session?.select;
  if (session == null || select == null) {
    throw PlatformException(code: 'unavailable');
  }
  try {
    final selection = await select(
      ResourceRef(args['instance'] as String, args['id'] as String),
      args['name'] as String,
      startFromBeginning: args['startFromBeginning'] == true,
      wanted: () => !session.closed,
    );
    if (selection == null) return null;
    if (session.closed) {
      await selection.stream.release();
      return null;
    }
    final media = jsonEncode(session.add(selection));
    selection.stream.startup?.transfer();
    return media;
  } catch (error) {
    // The text may name the server; the code is enough for the window.
    final code = switch (error) {
      PluginException(:final code) => code,
      MediaUnavailable() => 'notFound',
      _ => 'unavailable',
    };
    throw PlatformException(
      code: RegExp(r'^[a-zA-Z]{1,40}$').hasMatch(code) ? code : 'unavailable',
    );
  }
}

/// What the main engine holds open for one player window.
class _WindowSession {
  _WindowSession(this.key, this.select);
  final String key;
  final MediaSelector? select;
  final _media = <String, ({PlayableStream stream, String? previews})>{};
  int _keys = 0;
  WindowController? _window;
  String? _sourceId;
  _PlayerWindowPath? _path;
  bool closed = false;

  /// Takes over [selection]; returns what the window needs to play it.
  Map<String, Object?> add(SourceSelection selection) {
    final stream = selection.stream, ref = selection.ref;
    final startup = stream.startup;
    if (startup != null && _analyticsOwner != null) {
      _windowStartups[startup.id!] = startup;
    }
    String? previewKey;
    if (stream.previews case final previews? when _analyticsOwner != null) {
      previewKey = '${_windowPreviewKeys++}';
      _windowPreviews[previewKey] = previews;
    }
    final id = '${_keys++}';
    _media[id] = (stream: stream, previews: previewKey);
    _sourceId = ref?.instanceId;
    _followPath();
    return {
      'media': id,
      'uri': stream.uri.toString(),
      if (startup != null) 'startup': startup.snapshot(),
      'name': selection.name,
      if (previewKey != null)
        'previews': {'key': previewKey, 'grid': stream.previews!.grid.toJson()},
      if (stream.chapters.isNotEmpty)
        'chapters': MediaChapter.toJson(stream.chapters),
      if (ref != null) ...{
        'localPath': RemoteTransport.selectedPaths[ref.instanceId]?.$1 ?? true,
        'ref': {'instance': ref.instanceId, 'id': ref.id},
      },
      if (selection.startFromBeginning) 'startFromBeginning': true,
    };
  }

  void attach(WindowController window) {
    _window = window;
    _followPath();
  }

  /// Keeps the window up to date about the connection it plays from.
  void _followPath() {
    final window = _window, sourceId = _sourceId;
    if (window == null || _path?.sourceId == sourceId) return;
    unawaited(_path?.dispose());
    _path = sourceId == null ? null : _PlayerWindowPath(window, sourceId);
  }

  Future<void> release(String id) async {
    final media = _media.remove(id);
    if (media == null) return;
    _closePreviews(media.previews);
    final startup = media.stream.startup;
    if (startup != null && _windowStartups.remove(startup.id) != null) {
      startup.finish('cancelled');
    }
    await media.stream.release();
  }

  /// Forgets everything without releasing it: the window was never there.
  void abandon() {
    closed = true;
    _windowSessions.remove(key);
    for (final media in _media.values) {
      _windowStartups.remove(media.stream.startup?.id);
      _closePreviews(media.previews);
    }
  }

  Future<void> close() async {
    closed = true;
    _windowSessions.remove(key);
    await _path?.dispose();
    await Future.wait(_media.keys.toList().map(release));
  }
}

/// The thumbnails that the owner of this window serves, see [_servePreview].
MediaPreviews? _ownerPreviews(Object? owner, Map<String, dynamic> request) {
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
  if (request['playerKeymap'] case final String keymap) {
    appearance.followPlayerKeymap(keymap);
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
  PlayerWindows({this.select});

  /// Opens other media for a window, which has no sources of its own.
  final MediaSelector? select;
  WindowController? _active;
  Map<String, dynamic>? lastSnapshot;
  bool get hasActive => _active != null;

  final _open = <WindowController>{};

  /// The open windows of all instances, for [closeAll].
  static final _allOpen = <WindowController>{};

  /// Closes every player window the way its close button does, which saves the
  /// progress and releases the engine. Gives up after [timeout].
  static Future<void> closeAll({
    Duration timeout = const Duration(seconds: 8),
  }) async {
    final asked = <WindowController>{};
    const interval = Duration(milliseconds: 50);
    for (
      var waited = Duration.zero;
      _allOpen.isNotEmpty && waited < timeout;
      waited += interval
    ) {
      for (final window in _allOpen.difference(asked)) {
        asked.add(window);
        unawaited(
          window.invokeMethod<void>('close_window').catchError((Object _) {
            // Still starting: ask again.
            asked.remove(window);
          }),
        );
      }
      await Future<void>.delayed(interval);
    }
  }

  PlayerPrefs? _prefs;
  PlayerKeymap? _keymap;

  /// Hands changed preferences to every open window and those to come.
  void setPrefs(PlayerPrefs prefs) {
    if (identical(prefs, _prefs)) return;
    _prefs = prefs;
    _tellAll('player_prefs', prefs.encode());
  }

  /// Like [setPrefs].
  void setKeymap(PlayerKeymap keymap) {
    if (identical(keymap, _keymap)) return;
    _keymap = keymap;
    _tellAll('player_keymap', keymap.encode());
  }

  void _tellAll(String method, String data) {
    for (final window in _open) {
      unawaited(
        window.invokeMethod<void>(method, data).catchError((Object error) {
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
    final session = _WindowSession('${_windowSessionKeys++}', select);
    _windowSessions[session.key] = session;
    final startup = selection.stream.startup;
    try {
      final media = session.add(selection);
      final controller = await WindowController.create(
        WindowConfiguration(
          hiddenAtLaunch: true,
          arguments: jsonEncode({
            'serverEnvironment': ServerEnvironment.active.name,
            if (_analyticsOwner != null) ...{
              'analyticsOwner': _analyticsOwner,
              'session': session.key,
            },
            if (_prefs case final prefs?) 'playerPrefs': prefs.encode(),
            if (_keymap case final keymap?) 'playerKeymap': keymap.encode(),
            ...media,
          }),
        ),
      );
      startup?.transfer();
      _active = controller;
      _open.add(controller);
      _allOpen.add(controller);
      lastSnapshot = null;
      session.attach(controller);
      unawaited(_releaseWhenClosed(controller, session));
      return true;
    } catch (_) {
      session.abandon();
      return false;
    }
  }

  Future<void> _releaseWhenClosed(
    WindowController window,
    _WindowSession session,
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
      _open.remove(window);
      _allOpen.remove(window);
      if (_active?.windowId == window.windowId) {
        _active = null;
        lastSnapshot = null;
      }
      await session.close();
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

  /// The player page is gone, so nothing shows the backend any more.
  bool _unmounted = false;
  Future<void>? _closed;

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

  /// The connections that this window played from.
  final _sourceIds = <String>{};

  SourceSelection _selection(Map<String, dynamic> media) {
    final ref = media['ref'] as Map<String, dynamic>?;
    if (ref != null) {
      final sourceId = ref['instance'] as String;
      _sourceIds.add(sourceId);
      if (media['localPath'] is bool) {
        RemoteTransport.selectPath(sourceId, media['localPath'] as bool);
      }
    }
    final owner = widget.request['analyticsOwner'];
    final session = widget.request['session'];
    return SourceSelection(
      media['name'] as String? ?? '',
      PlayableStream(
        Uri.parse(media['uri'] as String),
        startup: media['startup'] is Map
            ? createPlaybackStartup(
                snapshot: Map<String, dynamic>.from(media['startup'] as Map),
              )
            : null,
        previews: _ownerPreviews(owner, media),
        chapters: MediaChapter.fromJson(media['chapters']),
        release: owner is! String || session is! String
            ? null
            : () async => unawaited(
                WindowController.fromWindowId(owner)
                    .invokeMethod<void>('media_release', {
                      'session': session,
                      'media': media['media'],
                    })
                    // Closing this window releases it as well.
                    .catchError((Object _) {}),
              ),
      ),
      ref: ref == null
          ? null
          : ResourceRef(ref['instance'] as String, ref['id'] as String),
      startFromBeginning: media['startFromBeginning'] == true,
    );
  }

  /// The main window has the sources, see [_serveMedia].
  Future<SourceSelection?> _select(
    ResourceRef ref,
    String name, {
    SourceEntry? entry,
    bool startFromBeginning = false,
    bool Function()? wanted,
  }) async {
    final owner = widget.request['analyticsOwner'];
    final session = widget.request['session'];
    if (owner is! String || session is! String) {
      throw const PluginException('unavailable', '');
    }
    final String? reply;
    try {
      reply = await WindowController.fromWindowId(owner)
          .invokeMethod<String>('media_open', {
            'session': session,
            'instance': ref.instanceId,
            'id': ref.id,
            'name': name,
            'startFromBeginning': startFromBeginning,
          });
    } on WindowChannelException catch (error) {
      throw PluginException(error.code, '');
    }
    if (reply == null) return null;
    final selection = _selection(jsonDecode(reply) as Map<String, dynamic>);
    if (wanted?.call() == false) {
      await selection.stream.release();
      return null;
    }
    return selection;
  }

  Future<void> _start() async {
    final selection = _selection(widget.request);
    final window = await WindowController.fromCurrentEngine();
    await window.setWindowMethodHandler((call) async {
      if (call.method == 'playback_path') {
        if (_closing) return null;
        final args = Map<String, dynamic>.from(call.arguments as Map);
        if (_sourceIds.contains(args['sourceId'])) {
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

      if (call.method == 'player_keymap') {
        if (mounted) {
          AppAppearance.maybeOf(context)
              ?.followPlayerKeymap(call.arguments as String);
        }
        return null;
      }

      if (call.method == 'close_window') {
        // The reply would not outlive the window.
        unawaited(_close());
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

  /// A second request (double click on the close button) must not close the
  /// window while the first one is still releasing the engine.
  Future<void> _close() => _closed ??= _releaseAndClose();

  Future<void> _releaseAndClose() async {
    // Both limits together stay below the one of [PlayerWindows.closeAll].
    try {
      await _stop().timeout(const Duration(seconds: 3));
    } catch (error) {
      debugPrint('Could not stop playback while closing: $error');
    }
    await _releaseBackend();
    await _nativeChannel.invokeMethod<void>('close');
  }

  /// Closing the window shuts down this isolate without disposing widgets.
  /// libmpv would keep its wakeup callback into the isolate, and FFmpeg's log
  /// is shared by the whole process: the next line that any player logs then
  /// calls the deleted callback, which aborts the app.
  Future<void> _releaseBackend() async {
    if (mounted) {
      setState(() => _unmounted = true);
      // A hidden or minimized window may not draw another frame.
      await WidgetsBinding.instance.endOfFrame.timeout(
        const Duration(milliseconds: 500),
        onTimeout: () {},
      );
    }
    try {
      // Never leave a window that cannot be closed.
      await _backend.close().timeout(const Duration(seconds: 4));
    } catch (error) {
      debugPrint('Could not release the player while closing: $error');
    }
    // Whatever could not be closed in time must not call back any more.
    MpvBackend.detachAll();
  }

  @override
  void dispose() {
    _nativeChannel.setMethodCallHandler(null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _unmounted
      ? const ColoredBox(color: Colors.black)
      : PlayerPage(
          key: _player,
          backend: _backend,
          selectMedia: _select,
          showBack: false,
          onExit: () => unawaited(_close()),
        );
}
