import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:posthog_flutter/posthog_flutter.dart';
import 'package:posthog_flutter/posthog_flutter_dart.dart';

import '../../core/app_platform.dart';
import '../configuration/configuration_database.dart';

/// Only the main engine owns the SDK. Other engines forward bounded events.
class AnalyticsService with WidgetsBindingObserver {
  AnalyticsService._();
  static final instance = AnalyticsService._();
  static const token = String.fromEnvironment(
    'POSTHOG_PROJECT_TOKEN',
    defaultValue: kReleaseMode
        ? 'phc_zduHr5ANVHceCeoTiMsp5EfWcFEjeDtTMhzDEvjrpCNc'
        : '',
  );
  static const host = String.fromEnvironment(
    'POSTHOG_INGEST_HOST',
    defaultValue: 'https://us.i.posthog.com',
  );
  static const environment = String.fromEnvironment(
    'ANALYTICS_ENVIRONMENT',
    defaultValue: kReleaseMode ? 'production' : 'development',
  );
  static const events = {
    'pricing_viewed',
    'plan_selected',
    'checkout_failed',
    'checkout_cancelled',
    'app_first_observed',
    'app_session_started',
    'app_usage',
    'screen_usage',
    'ui_interaction',
    'playback_progress',
    'playback_finished',
    'playback_video_decoding',
    r'$screen',
    r'$exception',
    'source_connection_completed',
    'source_added',
    'space_pairing_completed',
    'connector_binding_approved',
    'library_scan_completed',
    'playback_requested',
    'playback_started',
    'playback_startup_completed',
    'playback_failed',
    'ai_request_submitted',
    'ai_task_completed',
    'mcp_configured',
    'mcp_first_call_succeeded',
    'mcp_probe_completed',
    'mcp_call_completed',
    'builtin_plugin_enabled',
    'builtin_plugin_first_use_succeeded',
    'subtitle_generation_completed',
  };
  static const values = <String, Set<String>>{
    'provider': {'stripe', 'apple', 'google'},
    'plan_id': {'family6', 'family12', 'relay30', 'relay100', 'relay500'},
    'source_type': {
      'local',
      'smb',
      'webdav',
      'ftp',
      'sftp',
      's3',
      'plex',
      'jellyfin',
      'emby',
      'dlna',
      'onedrive',
      'dropbox',
      'googledrive',
      'unknown',
    },
    'status': {'success', 'failed', 'cancelled', 'timeout'},
    'media_kind': {'video', 'audio', 'unknown'},
    'route': {'local', 'direct', 'relay', 'unknown'},
    'startup_stage': {
      'source_resolution',
      'route_selection',
      'relay_session',
      'source_connection',
      'player_open',
      'first_output',
    },
    'playback_engine': {'vlc', 'mpv', 'unknown'},
    'decode_mode': {'hardware', 'software', 'unknown'},
    'software_reason': {
      'disabled',
      'codec_not_allowed',
      'no_decoder',
      'no_usable_decoder',
      'device_unavailable',
      'format_unsupported',
      'init_failed',
      'decode_failed',
      'unknown',
    },
    'dynamic_range': {
      'sdr',
      'hdr10',
      'hdr10_plus',
      'hlg',
      'dolby_vision',
      'unknown',
    },
    'cache_status': {'hit', 'miss', 'disabled', 'unknown'},
    'startup_boundary': {
      'displayed_frame',
      'estimated_frame',
      'audio_output',
      'playing_state',
    },
    'backend': {'local', 'http', 'platform', 'unknown'},
    'task_type': {'agent', 'subtitle'},
    'ai_failure_stage': {'model_configuration', 'response', 'history'},
    'builtin_plugin_kind': {'source', 'embedded_whisper'},
    'error_category': {
      'network',
      'authentication',
      'timeout',
      'playback',
      'configuration',
      'policy',
      'protocol',
      'budget',
      'provider',
      'storage',
      'not_found',
      'unsupported',
      'invalid_input',
      'cancelled',
      'unknown',
    },
  };
  static const numericKeys = {
    'duration_ms',
    'startup_ms',
    'startup_metric_version',
    'resolve_ms',
    'open_started_ms',
    'ready_ms',
    'first_byte_ms',
    'first_source_byte_ms',
    'first_source_read_ms',
    'connection_ms',
    'sample_interval_ms',
    'cache_read_bytes',
    'source_read_bytes',
    'playing_ms',
    'buffering_ms',
    'buffering_count',
    'position_ms',
    'media_duration_ms',
    'progress_percent',
    'screen_width',
    'screen_height',
    'viewport_width',
    'viewport_height',
    'x',
    'y',
    'timezone_offset_minutes',
    'item_count',
    'video_width',
    'video_height',
    'video_fps',
    'video_bit_depth',
    'video_level',
    'video_bitrate_kbps',
    'dolby_vision_profile',
  };
  static const labelKeys = {
    'screen_name',
    r'$screen_name',
    'playback_id',
    'engine_role',
    'error_type',
    'locale',
    'hardware_decoder',
    'video_codec',
    'pixel_format',
    'container',
  };

  /// Hardware and codec profile names, which contain spaces.
  static const descriptionKeys = {
    'video_profile',
    'device_model',
    'device_identifier',
    'device_chip',
    'gpu_model',
    'gpu_driver',
    'os_version',
  };
  static bool _safeValue(String key, Object value) =>
      values[key]?.contains(value) == true ||
      (key == 'activation_id' &&
          value is String &&
          RegExp(r'^[a-f0-9]{32}$').hasMatch(value)) ||
      ({
            'success',
            'completed',
            'connector_source',
            'remote_source',
            'physical_device',
          }.contains(key) &&
          value is bool) ||
      (numericKeys.contains(key) &&
          value is num &&
          value.isFinite &&
          value.abs() <= 2592000000) ||
      (labelKeys.contains(key) &&
          value is String &&
          RegExp(r'^[a-zA-Z0-9_.:-]{1,100}$').hasMatch(value)) ||
      (descriptionKeys.contains(key) &&
          value is String &&
          RegExp(r'^[a-zA-Z0-9][a-zA-Z0-9 _.,:()+-]{0,99}$').hasMatch(value));
  static Map<String, Object> sanitize(Map<String, Object> properties) => {
    for (final entry in properties.entries)
      if (_safeValue(entry.key, entry.value)) entry.key: entry.value,
  };
  bool _ready = false;
  bool get enabled => _ready;
  bool get configured => token.isNotEmpty;
  String _version = 'unknown';
  final _foreground = Stopwatch();
  final _screenTime = Stopwatch();
  String _screen = 'home';
  String tabScreen = 'home';
  DateTime? _backgroundAt;
  Timer? _usageTimer;
  bool get forwarding => _forward != null;
  bool get ownsSdk => _ready && _forward == null;

  Map<String, Object> get _context {
    final view = WidgetsBinding.instance.platformDispatcher.views.firstOrNull;
    return {
      'origin': 'app',
      'environment': environment,
      'schema_version': 2,
      'app_version': _version,
      'platform': AppPlatform.operatingSystem,
      'locale': WidgetsBinding.instance.platformDispatcher.locale
          .toLanguageTag(),
      'timezone_offset_minutes': DateTime.now().timeZoneOffset.inMinutes,
      if (view != null) ...{
        'screen_width': view.display.size.width / view.display.devicePixelRatio,
        'screen_height':
            view.display.size.height / view.display.devicePixelRatio,
        'viewport_width': view.physicalSize.width / view.devicePixelRatio,
        'viewport_height': view.physicalSize.height / view.devicePixelRatio,
      },
    };
  }

  Future<void> _flushUsage() async {
    final sends = <Future<void>>[];
    if (_foreground.isRunning && _foreground.elapsedMilliseconds > 0) {
      sends.add(
        capture('app_usage', {'duration_ms': _foreground.elapsedMilliseconds}),
      );
      _foreground.reset();
    }
    if (_screenTime.isRunning && _screenTime.elapsedMilliseconds > 0) {
      sends.add(
        capture('screen_usage', {
          'screen_name': _screen,
          'duration_ms': _screenTime.elapsedMilliseconds,
        }),
      );
      _screenTime.reset();
    }
    await Future.wait(sends);
  }

  Future<void> screen(String name) async {
    if (!_safeValue('screen_name', name) ||
        name == _screen && _screenTime.isRunning) {
      return;
    }
    unawaited(_flushUsage());
    _screen = name;
    if (_foreground.isRunning) _screenTime.start();
    await capture(r'$screen', {r'$screen_name': name});
  }

  void interaction(Offset position) {
    unawaited(
      capture('ui_interaction', {
        'screen_name': _screen,
        'x': position.dx,
        'y': position.dy,
      }),
    );
  }

  Future<void>? _initialization;
  bool _tizenAdapterRegistered = false;
  Future<void> Function(String, Map<String, Object>)? _forward;

  void forwardTo(Future<void> Function(String, Map<String, Object>) callback) {
    _forward = callback;
  }

  /// Configured builds start analytics automatically; there is no user setting.
  Future<void> load() => _initialization ??= _initialize();

  Future<void> _initialize() async {
    if (!configured) return;
    try {
      _version = (await PackageInfo.fromPlatform()).version;
    } catch (_) {
      // Version metadata is optional and must not prevent initialization.
    }
    try {
      // Tizen has no native PostHog plugin in the generated registrant.
      if (AppPlatform.isSmartTv && !_tizenAdapterRegistered) {
        PosthogFlutterDart.registerWith();
        _tizenAdapterRegistered = true;
      }
      final config = PostHogConfig(token)
        ..host = host
        ..captureApplicationLifecycleEvents = false
        ..sessionReplay = !AppPlatform.isSmartTv
        ..surveys = false
        ..personProfiles = PostHogPersonProfiles.always
        ..preloadFeatureFlags = false
        ..sendFeatureFlagEvent = false
        ..capturePushNotificationOpened = false
        ..capturePushNotificationSubscriptions = false
        ..disableGeoIp = false
        ..maxQueueSize = 100
        ..debug = false;
      config.sessionReplayConfig
        ..maskAllTexts = true
        ..maskAllImages = true
        ..maskAllPlatformViews = true
        ..maskCustomPaint = true
        ..sampleRate = 1;
      config.beforeSend = [
        (event) {
          if (!_ready || !events.contains(event.event)) return null;
          event.properties = {...?event.properties, ..._context};
          event.userProperties = {
            'app_version': _version,
            'platform': AppPlatform.operatingSystem,
          };
          event.userPropertiesSetOnce = null;
          return event;
        },
      ];
      await Posthog().setup(config).timeout(const Duration(seconds: 4));
      // Clear any SDK opt-out persisted by earlier builds. The obsolete
      // analytics/enabled preference no longer controls collection.
      await Posthog().optIn();
      _ready = true;
      WidgetsBinding.instance.addObserver(this);
    } catch (_) {
      // Local playback never depends on analytics initialization.
      return;
    }
    await _captureFirstObserved();
    await capture('app_session_started');
    _foreground.start();
    _screenTime.start();
    await capture(r'$screen', {r'$screen_name': _screen});
    _usageTimer = Timer.periodic(
      const Duration(minutes: 1),
      (_) => _flushUsage(),
    );
  }

  /// Link server-verified purchase events to this installation, without account data.
  Future<Map<String, Object>?> billingContext() async {
    if (!ownsSdk) return null;
    try {
      final distinctId = await Posthog().getDistinctId().timeout(
        const Duration(milliseconds: 250),
      );
      if (!RegExp(r'^[0-9a-fA-F-]{36}$').hasMatch(distinctId)) return null;
      return {
        'distinctId': distinctId,
        'origin': 'app',
        'environment': environment,
      };
    } catch (_) {
      return null;
    }
  }

  Future<void> _captureFirstObserved() async {
    try {
      final db = await ConfigurationDatabase.open();
      try {
        if (ConfigurationDatabase.readSetting(
              db,
              'analytics',
              'observed:$environment',
            ) !=
            true) {
          await capture('app_first_observed');
          ConfigurationDatabase.writeSetting(
            db,
            'analytics',
            'observed:$environment',
            true,
          );
        }
      } finally {
        db.close();
      }
    } catch (_) {
      // A local marker failure must not stop session or business events.
    }
  }

  Future<void> close() async {
    await _flushUsage();
    _foreground.stop();
    _screenTime.stop();
    _usageTimer?.cancel();
    _usageTimer = null;
    WidgetsBinding.instance.removeObserver(this);
    if (_ready) await Posthog().flush();
    _ready = false;
    _initialization = null;
  }

  Future<void> capture(
    String event, [
    Map<String, Object> properties = const {},
  ]) async {
    if (!events.contains(event)) return;
    try {
      final safe = sanitize(properties);
      if (_forward != null) {
        await _forward!(event, safe).timeout(const Duration(seconds: 1));
        return;
      }
      if (!_ready) return;
      await Posthog()
          .capture(
            eventName: event,
            properties: {
              ...safe,
              if (event == r'$exception')
                r'$exception_list': [
                  {
                    'type': safe['error_type'] ?? 'Exception',
                    'value': safe['error_type'] ?? 'Exception',
                    'mechanism': {'type': 'generic', 'handled': true},
                  },
                ],
              ..._context,
            },
          )
          .timeout(const Duration(seconds: 2));
    } catch (_) {
      /* Never log event payloads or interrupt the caller. */
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_ready) return;
    if (state == AppLifecycleState.resumed) {
      if (_backgroundAt != null &&
          DateTime.now().difference(_backgroundAt!) >=
              const Duration(minutes: 30)) {
        unawaited(capture('app_session_started'));
      }
      _backgroundAt = null;
      _foreground.start();
      _screenTime.start();
      _usageTimer ??= Timer.periodic(
        const Duration(minutes: 1),
        (_) => _flushUsage(),
      );
    } else if ({
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.detached,
    }.contains(state)) {
      unawaited(_flushUsage());
      _foreground.stop();
      _screenTime.stop();
      _backgroundAt ??= DateTime.now();
      _usageTimer?.cancel();
      _usageTimer = null;
      unawaited(Posthog().flush());
    }
  }
}
