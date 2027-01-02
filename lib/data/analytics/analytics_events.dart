/// Every event the App may send, with the properties it may carry. The key
/// whitelist and value checks of `AnalyticsService` apply on top.
///
/// An event or property missing here fails in debug builds and tests, and is
/// dropped in release builds. When it is sent, on which platforms and by which
/// other repositories is in `build/analytics/events.json`, which must list the
/// same events.
///
/// One fact is one event, and an outcome is always `status`, with
/// `error_category` and, where known, `failure_reason` when it failed.
library;

const _outcome = {'status', 'error_category', 'failure_reason', 'duration_ms'};

const _device = {
  'device_model',
  'device_identifier',
  'device_chip',
  'gpu_model',
  'gpu_driver',
  'os_version',
  'physical_device',
};

const _startup = {
  'playback_id',
  'source_type',
  'connector_source',
  'remote_source',
  'route',
  'cache_status',
  'cache_read_bytes',
  'source_read_bytes',
  'playback_engine',
  'startup_metric_version',
  'startup_stage',
  'startup_boundary',
  'startup_ms',
  'resolve_ms',
  'open_started_ms',
  'ready_ms',
  'first_byte_ms',
  'first_source_byte_ms',
  'first_source_read_ms',
  'connection_ms',
  'route_ms',
  'relay_session_ms',
  'relay_session_ready_ms',
  'relay_core_ms',
  'warm_connection',
  'sample_interval_ms',
  'media_kind',
  'playback_method',
  'disc_content',
  'bookmark_retry',
  ..._outcome,
};

const _playback = {
  'playback_id',
  'playing_ms',
  'buffering_ms',
  'buffering_count',
  'seek_count',
  'seek_recovery_ms',
  'expected_media_ms',
  'advanced_media_ms',
  'playback_speed_percent',
  'shown_frames',
  'dropped_frames',
  'disc_content',
  'disc_menu_ms',
  'position_ms',
  'media_duration_ms',
  'progress_percent',
};

const _billing = {'provider', 'plan_id'};

const analyticsEvents = <String, Set<String>>{
  // Use of the App.
  'app_first_observed': {},
  'app_session_started': _device,
  r'$screen': {r'$screen_name', 'source_count', 'ai_configured'},
  'screen_usage': {
    'screen_name',
    'duration_ms',
    'usage_end',
    'tap_count',
    'key_count',
  },
  r'$exception': {
    'engine_role',
    'error_type',
    'error_code',
    'error_module',
    'error_function',
    'error_line',
    'handled',
  },

  // First use.
  'welcome_choice': {'welcome_choice'},
  'sign_in_completed': {
    'sign_in_method',
    'status',
    'error_category',
    'failure_reason',
    'input_started',
  },

  // Sources and the library.
  'source_picker_closed': {
    'selected',
    'source_type',
    'focused_source_type',
    'scroll_percent',
  },
  'source_form_opened': {'source_type'},
  'source_form_detail': {
    'source_type',
    'source_stage',
    'source_field',
    'status',
    'error_category',
    'failure_reason',
  },
  'source_connect_attempted': {'source_type', ..._outcome},
  'source_form_closed': {
    'source_type',
    'form_step',
    'input_started',
    'attempt_count',
    'duration_ms',
  },
  'source_connection_completed': {'source_type', ..._outcome},
  'source_added': {'source_type', 'connector_source'},
  'source_removed': {'source_type', 'connector_source'},
  'library_scan_completed': {'source_type', 'item_count', ..._outcome},
  'metadata_batch_completed': {
    'item_count',
    'matched_count',
    'unmatched_count',
    'selection_count',
    'failed_count',
    ..._outcome,
  },
  'metadata_search_completed': {'item_count', ..._outcome},

  // Playback.
  'playback_requested': _startup,
  'playback_startup_completed': _startup,
  'playback_video_decoding': {
    'playback_id',
    'source_type',
    'playback_engine',
    'decode_mode',
    'hardware_decoder',
    'software_reason',
    'video_codec',
    'video_profile',
    'video_level',
    'video_width',
    'video_height',
    'video_fps',
    'video_bit_depth',
    'video_bitrate_kbps',
    'pixel_format',
    'dynamic_range',
    'dolby_vision_profile',
    'container',
    ..._device,
  },
  'playback_progress': _playback,
  'playback_failed': {
    'playback_id',
    'error_category',
    'failure_reason',
    'source_type',
    'playback_engine',
    'position_ms',
  },
  'playback_finished': {..._playback, 'completed'},
  'playback_cache_finished': {
    'playback_id',
    'source_type',
    'route',
    'duration_ms',
    'cache_read_bytes',
    'source_read_bytes',
    'video_bitrate_kbps',
    'prefetched_bytes',
    'unused_prefetch_bytes',
    'read_ahead_seconds',
    'throughput_kbps',
    'cache_used_mb',
    'cache_limit_mb',
    'low_space_count',
    'write_failure_count',
    'process_memory_peak_mb',
  },
  'player_fullscreen_changed': {
    'playback_id',
    'fullscreen',
    'status',
    'duration_ms',
    'viewport_display_percent',
  },
  'picture_in_picture_started': {'playback_id', ..._outcome},
  'smooth_motion_changed': {'playback_id', 'smooth_motion'},
  'smooth_motion_download_completed': _outcome,
  'web_playback_enabled': _outcome,
  'web_playback_started': _outcome,

  // Subtitles, AI and voice.
  'online_subtitle_search_completed': {'item_count', ..._outcome},
  'online_subtitle_download_completed': _outcome,
  'subtitle_generation_completed': {'backend', ..._outcome},
  'ai_request_submitted': {},
  'ai_task_completed': {'task_type', 'ai_failure_stage', ..._outcome},
  'voice_input_completed': {'voice_purpose', ..._outcome},
  'mcp_configured': {'activation_id'},
  'mcp_first_call_succeeded': {'activation_id'},
  'mcp_probe_completed': _outcome,
  'mcp_call_completed': _outcome,
  'builtin_plugin_enabled': {'activation_id', 'builtin_plugin_kind'},
  'builtin_plugin_first_use_succeeded': {
    'activation_id',
    'builtin_plugin_kind',
  },

  // Space and purchases.
  'space_pairing_completed': {},
  'connector_binding_approved': {},
  'space_sync_completed': _outcome,
  'pricing_viewed': _billing,
  'plan_selected': _billing,
  'checkout_failed': _billing,
  'checkout_cancelled': _billing,
};

/// Every page name reported. Route names double as page names, so these stay
/// as they are when a widget class is renamed: a new name splits its history.
const analyticsScreens = {
  // Tabs and what is shown over them.
  'home',
  'sources',
  'plugins',
  'settings',
  'welcome',
  'player',
  'ai-chat',

  // Library.
  'LibraryCategoryPage',
  'LibraryChoicesPage',
  'LibraryGridPage',
  'LibrarySearchPage',
  'MediaDetailPage',
  'MetadataPage',
  'EpisodeListPage',
  'AudioSubtitleDebugPage',
  'ExternalDownloadTasksPage',

  // Sources.
  'AddVideoPage',
  'ConnectorSourceSetup',
  'FileSourceBrowserPage',
  'ScanExtensionsPage',
  'ScanScopePage',
  'SourceInstanceForm',
  'SourcePage',

  // AI and plugins.
  'AiToolDetails',
  'AiToolsPage',
  'ExternalServiceConfigPage',
  'ExternalServiceDetails',
  'PluginAiMethodsPage',
  'PluginDetails',
  'PluginPlatformServicePage',
  'PluginMcpConnectorsPage',
  'PluginDiagnosticsPage',
  'PluginGroupPage',
  'WebSearchSettings',

  // Settings.
  'AsrHttpServiceSettingsPage',
  'DiagnosticsPage',
  'HealthDetailPage',
  'DiagnosticReportPage',
  'OpenSubtitlesCustomSettings',
  'OpenSubtitlesPlatformDetails',
  'OpenSubtitlesSettingsPage',
  'SettingsChoicePage',
  'SettingsFormPage',
  'SettingsInputPage',
  'SpeechModelSettings',
  'SpeechRecognitionSettingsPage',
  'SubtitleRecognitionServicePage',
  'TmdbCustomSettings',
  'TmdbPlatformDetails',
  'UserFeedbackPage',
  'WebPlaybackSettingsPage',

  // Account and Space.
  'platform_login',
  'platform_register',
  'UsagePage',
  'SyncSpaceSetupPage',
  'SyncSpaceApprovePage',
  'SyncHistoryPage',
  'WatchRecordPage',
  'SpacePasswordPage',
  'SpaceDeviceReviewPage',
  'PairingScanPage',
  'DeviceEnrollmentPage',
  'ConnectorBindingPage',
  'BillingPlansPage',
  'BillingPage',
  'AccountSyncPage',
  'TelevisionSignInCodePage',
  'TelevisionSignInPage',
  'sync_coverage',
  'sync_space_join',
};

/// Pages named after a fixed identifier: `settings_player`, `space_devices`.
const analyticsScreenPrefixes = {'settings_', 'space_', 'diagnostics_'};
