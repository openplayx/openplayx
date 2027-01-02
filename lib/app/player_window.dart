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
import '../core/capabilities/source_subtitle.dart';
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
      if (call.method == 'player_prefs') {
        final args = Map<String, dynamic>.from(call.arguments as Map);
        final save = _windowSessions[args['session']]?.savePrefs;
        if (save == null) throw PlatformException(code: 'unavailable');
        save(PlayerPrefs.decode(args['prefs'] as String));
        return null;
      }
      if (call.method == 'assistant_open') {
        await _windowSessions[call.arguments]?.openAssistant?.call();
        return null;
      }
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
      if (event == AnalyticsService.windowTap) {
        AnalyticsService.instance.countWindowTap();
        return null;
      }
      if (event == r'$screen') {
        AnalyticsService.instance.windowScreen(
          properties[r'$screen_name'] as String? ?? 'player',
        );
        return null;
      }
      if (event == AnalyticsService.windowVisibility) {
        final window = properties['window'] as String;
        final visible = properties['visible'] == true;
        // A message can arrive after its window is gone.
        if (!visible || _windowSessions.containsKey(window)) {
          AnalyticsService.instance.windowVisible(window, visible);
        }
        return null;
      }
      final startup = _windowStartups[properties['playback_id']];
      if (startup != null && event == 'playback_startup_completed') {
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
const _mediaCalls = {
  'media_open',
  'media_release',
  'media_playhead',
  'media_progress',
  'media_fallback',
  'media_lighter',
  'media_subtitles',
  'media_subtitle',
  'media_work',
};
final _windowSessions = <String, _WindowSession>{};
int _windowSessionKeys = 0;

Future<Object?> _serveMedia(MethodCall call) async {
  final args = Map<String, dynamic>.from(call.arguments as Map);
  final session = _windowSessions[args['session']];
  if (call.method == 'media_release') {
    await session?.release(args['media'] as String);
    return null;
  }
  if (call.method == 'media_playhead') {
    session?.follow(args);
    return null;
  }
  if (call.method == 'media_progress') {
    await session?.report(args);
    return null;
  }
  if (session == null) throw PlatformException(code: 'unavailable');
  try {
    final SourceSelection? selection;
    switch (call.method) {
      case 'media_subtitles':
        return jsonEncode(await session.listSubtitles(args['media'] as String));
      case 'media_subtitle':
        return await session.readSubtitle(args);
      case 'media_work':
        return jsonEncode(await session.work(args['media'] as String));
      case 'media_fallback':
        selection = await session.fallback(args['media'] as String);
      case 'media_lighter':
        selection = await session.lighter(
          args['media'] as String,
          args['lines'] as int,
        );
      default:
        final select = session.select;
        if (select == null) throw const PluginException('unavailable', '');
        selection = await select(
          ResourceRef(args['instance'] as String, args['id'] as String),
          args['name'] as String,
          startFromBeginning: args['startFromBeginning'] == true,
          wanted: () => !session.closed,
        );
    }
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

  /// Shows the assistant of the main window; null without an assistant.
  Future<void> Function()? openAssistant;

  /// Saves what the viewer chose in the window.
  void Function(PlayerPrefs prefs)? savePrefs;
  final _media = <String, _WindowMedia>{};

  /// The media released last while it could still be retried: the window
  /// releases a stream before it asks for the fallback.
  ({String id, _WindowMedia media, Future<void> released})? _retired;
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
    _media[id] = _WindowMedia(selection, previewKey);
    _sourceId = ref?.instanceId;
    _followPath();
    return {
      'media': id,
      'uri': stream.uri.toString(),
      if (stream.playhead != null) 'followsPlayhead': true,
      if (stream.progress != null) 'reportsProgress': true,
      if (stream.fallback != null) 'canFallback': true,
      if (stream.lighter != null) 'canLighter': true,
      if (stream.subtitles != null) 'hasSubtitles': true,
      if (stream.work != null) 'knowsWork': true,
      'playbackMethod': ?stream.playbackMethod,
      if (startup != null) 'startup': startup.snapshot(),
      'name': selection.name,
      if (previewKey != null)
        'previews': {'key': previewKey, 'grid': stream.previews!.grid.toJson()},
      if (stream.chapters.isNotEmpty)
        'chapters': MediaChapter.toJson(stream.chapters),
      'watchState': ?stream.watchState?.toJson(),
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

  /// The window reports where it plays; the source reads ahead from there.
  void follow(Map<String, dynamic> args) => _media[args['media']]?.stream
      .follow(
        Duration(milliseconds: args['position'] as int),
        Duration(milliseconds: args['duration'] as int),
        paused: args['paused'] == true,
      );

  /// The window reports the position to the server that keeps it.
  Future<void> report(Map<String, dynamic> args) async =>
      _media[args['media']]?.stream.report(
        Duration(milliseconds: args['position'] as int),
        Duration(milliseconds: args['duration'] as int),
        paused: args['paused'] == true,
        completed: args['completed'] == true,
      );

  /// The compatible version of [id] once the failed one is closed: a source
  /// may allow only one stream.
  Future<SourceSelection> fallback(String id) async {
    final retired = _retired?.id == id ? _retired : null;
    final media = _media[id] ?? retired?.media;
    final open = media?.stream.fallback;
    if (media == null || open == null || media.retried) {
      throw const PluginException('unavailable', '');
    }
    media.retried = true;
    if (retired != null) {
      _retired = null;
      try {
        await retired.released;
      } catch (_) {
        // The retry does not depend on it.
      }
    }
    return media.replacedBy(await open());
  }

  /// Another stream of [id], which stays open.
  Future<SourceSelection> lighter(String id, int lines) async {
    final media = _media[id], convert = media?.stream.lighter;
    if (convert == null) throw const PluginException('unavailable', '');
    return media!.replacedBy(await convert(lines));
  }

  Future<List<Object?>> listSubtitles(String id) async {
    final media = _media[id], list = media?.stream.subtitles;
    if (list == null) return const [];
    final subtitles = media!.subtitles = await list(media.cancelled.future);
    return [for (final subtitle in subtitles) _describeSubtitle(subtitle)];
  }

  Future<Map<String, Object?>?> work(String id) async =>
      (await _media[id]?.stream.work?.call())?.toJson();

  Future<Uint8List> readSubtitle(Map<String, dynamic> args) async {
    final media = _media[args['media']];
    final subtitle = media?.subtitles[args['index'] as int];
    final read = args['companion'] == true
        ? subtitle?.companion?.read
        : subtitle?.read;
    if (read == null) throw const PluginException('unavailable', '');
    return Uint8List.fromList(await read(media!.cancelled.future));
  }

  Future<void> release(String id) {
    final media = _media.remove(id);
    if (media == null) return Future.value();
    final released = _release(media);
    if (!closed && media.stream.fallback != null && !media.retried) {
      _retired = (id: id, media: media, released: released);
    }
    return released;
  }

  Future<void> _release(_WindowMedia media) async {
    media.cancelled.complete();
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
    _retired = null;
    _windowSessions.remove(key);
    AnalyticsService.instance.windowVisible(key, false);
    await _path?.dispose();
    await Future.wait(_media.keys.toList().map(release));
  }
}

class _WindowMedia {
  _WindowMedia(this.selection, this.previews);
  final SourceSelection selection;
  final String? previews;
  bool retried = false;

  /// Completed by the release, which ends the requests for subtitles.
  final cancelled = Completer<void>();

  /// As the window listed them last.
  List<SourceSubtitle> subtitles = const [];
  PlayableStream get stream => selection.stream;

  SourceSelection replacedBy(PlayableStream stream) =>
      SourceSelection(selection.name, stream, ref: selection.ref);
}

/// Without a way to read it: the window asks by position.
Map<String, Object?> _describeSubtitle(SourceSubtitle subtitle) => {
  'id': subtitle.id,
  'name': subtitle.name,
  'language': ?subtitle.language,
  if (subtitle.isDefault) 'default': true,
  if (subtitle.isForced) 'forced': true,
  if (subtitle.matchesTitle) 'title': true,
  if (subtitle.file case final file?) 'file': '$file',
  if (subtitle.companion case final companion?)
    'companion': _describeSubtitle(companion),
};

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
  if (request['session'] case final String session when ownerId != null) {
    appearance.sharePlayerPrefs = (prefs) =>
        WindowController.fromWindowId(ownerId).invokeMethod<void>(
          'player_prefs',
          {'session': session, 'prefs': prefs.encode()},
        );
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
  PlayerWindows({
    this.select,
    this.onActiveChanged,
    this.assistant,
    this.onPrefs,
  });

  /// Saves preferences that the viewer changed in a window.
  final void Function(PlayerPrefs prefs)? onPrefs;

  /// What opens the assistant in the main window; null while there is none.
  /// Asked when a window opens and when its button is pressed.
  final VoidCallback? Function()? assistant;

  /// Opens other media for a window, which has no sources of its own.
  final MediaSelector? select;

  /// Notified whenever [hasActive] transitions (e.g. to pause/resume
  /// background scanning and metadata scraping during playback).
  final VoidCallback? onActiveChanged;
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

  /// The assistant talks about the window that asked for it and shows in the
  /// main window, which comes to the front.
  Future<void> _openAssistant(WindowController? window) async {
    if (window == null || !_open.contains(window)) return;
    if (_active != window) {
      final wasActive = hasActive;
      _active = window;
      lastSnapshot = null;
      if (!wasActive) onActiveChanged?.call();
    }
    try {
      // The assistant reads what plays from here.
      await snapshot();
    } catch (_) {
      // It can still ask later.
    }
    final open = assistant?.call();
    if (open == null) return;
    open();
    try {
      await _presentMainWindow();
    } catch (error) {
      debugPrint('Could not bring the main window to the front: $error');
    }
  }

  static Future<void> _presentMainWindow() async {
    final owner = _analyticsOwner;
    if (owner == null) return;
    await WindowController.fromWindowId(owner).show();
    if (defaultTargetPlatform != TargetPlatform.linux) return;
    // On Linux the plugin only shows a hidden window; the runner raises it.
    await const MethodChannel('openplayx/window_chrome')
        .invokeMethod<void>('present');
  }

  /// Returns false when the window could not be created, so the caller can fall
  /// back to the embedded player. [selection]'s stream stays owned by the main
  /// window and is released once the player window closes.
  Future<bool> open(SourceSelection selection) async {
    final session = _WindowSession('${_windowSessionKeys++}', select);
    _windowSessions[session.key] = session;
    session.savePrefs = onPrefs;
    if (assistant?.call() != null) {
      session.openAssistant = () => _openAssistant(session._window);
    }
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
              if (session.openAssistant != null) 'assistant': true,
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
      onActiveChanged?.call();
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
        onActiveChanged?.call();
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

  late final AppLifecycleListener _lifecycle;
  void _visible(bool visible) {
    if (widget.request['session'] case final String session) {
      AnalyticsService.instance.windowVisible(session, visible);
    }
  }

  @override
  void initState() {
    super.initState();
    _visible(true);
    _lifecycle = AppLifecycleListener(
      onShow: () => _visible(true),
      onHide: () => _visible(false),
    );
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
    final served = owner is String && session is String;
    return SourceSelection(
      media['name'] as String? ?? '',
      PlayableStream(
        Uri.parse(media['uri'] as String),
        playbackMethod: media['playbackMethod'] as String?,
        progress: !served || media['reportsProgress'] != true
            ? null
            : (position, duration, {required paused, required completed}) =>
                  _ask('media_progress', media, {
                    'position': position.inMilliseconds,
                    'duration': duration.inMilliseconds,
                    'paused': paused,
                    'completed': completed,
                  }),
        fallback: !served || media['canFallback'] != true
            ? null
            : () => _askStream('media_fallback', media),
        lighter: !served || media['canLighter'] != true
            ? null
            : (lines) => _askStream('media_lighter', media, {'lines': lines}),
        subtitles: !served || media['hasSubtitles'] != true
            ? null
            : (_) => _askSubtitles(media),
        work: !served || media['knowsWork'] != true
            ? null
            : () async => SourceWork.fromJson(
                jsonDecode(await _ask<String>('media_work', media) ?? 'null'),
              ),
        startup: media['startup'] is Map
            ? createPlaybackStartup(
                snapshot: Map<String, dynamic>.from(media['startup'] as Map),
              )
            : null,
        previews: _ownerPreviews(owner, media),
        chapters: MediaChapter.fromJson(media['chapters']),
        watchState: SourceWatchState.fromJson(media['watchState']),
        playhead:
            owner is! String ||
                session is! String ||
                media['followsPlayhead'] != true
            ? null
            : (position, duration, {required paused}) => unawaited(
                WindowController.fromWindowId(owner)
                    .invokeMethod<void>('media_playhead', {
                      'session': session,
                      'media': media['media'],
                      'position': position.inMilliseconds,
                      'duration': duration.inMilliseconds,
                      'paused': paused,
                    })
                    // Only an optimization; the next report follows soon.
                    .catchError((Object _) {}),
              ),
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

  /// Asks the main window about [media], which it holds open.
  Future<T?> _ask<T>(
    String method,
    Map<String, dynamic> media, [
    Map<String, Object?> arguments = const {},
  ]) async {
    try {
      return await WindowController.fromWindowId(
        widget.request['analyticsOwner'] as String,
      ).invokeMethod<T>(method, {
        'session': widget.request['session'],
        'media': media['media'],
        ...arguments,
      });
    } on WindowChannelException catch (error) {
      throw PluginException(error.code, '');
    }
  }

  Future<PlayableStream> _askStream(
    String method,
    Map<String, dynamic> media, [
    Map<String, Object?> arguments = const {},
  ]) async {
    final reply = await _ask<String>(method, media, arguments);
    if (reply == null) throw const PluginException('unavailable', '');
    return _selection(jsonDecode(reply) as Map<String, dynamic>).stream;
  }

  Future<List<SourceSubtitle>> _askSubtitles(Map<String, dynamic> media) async {
    final reply = await _ask<String>('media_subtitles', media);
    SourceSubtitle subtitle(
      Map<dynamic, dynamic> json,
      int index,
      bool companion,
    ) {
      final file = json['file'] as String?;
      return SourceSubtitle(
        id: json['id'] as String,
        name: json['name'] as String,
        language: json['language'] as String?,
        isDefault: json['default'] == true,
        isForced: json['forced'] == true,
        matchesTitle: json['title'] == true,
        file: file == null ? null : Uri.parse(file),
        read: (_) async => (await _ask<Uint8List>('media_subtitle', media, {
          'index': index,
          if (companion) 'companion': true,
        }))!,
        companion: json['companion'] is Map
            ? subtitle(json['companion'] as Map, index, true)
            : null,
      );
    }

    return [
      for (final (index, json) in (jsonDecode(reply ?? '[]') as List).indexed)
        subtitle(json as Map, index, false),
    ];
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

  /// The main window has the assistant; null without one.
  VoidCallback? get _openAssistant {
    final owner = widget.request['analyticsOwner'];
    final session = widget.request['session'];
    if (widget.request['assistant'] != true ||
        owner is! String ||
        session is! String) {
      return null;
    }
    return () => unawaited(
      WindowController.fromWindowId(owner)
          .invokeMethod<void>('assistant_open', session)
          .catchError((Object error) {
            debugPrint('Could not open the assistant: $error');
          }),
    );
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
    _lifecycle.dispose();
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
          onAssistantPressed: _openAssistant,
          showBack: false,
          onExit: () => unawaited(_close()),
        );
}
