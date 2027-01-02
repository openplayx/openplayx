// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get home => 'Home';

  @override
  String get library => 'Library';

  @override
  String get sources => 'Sources';

  @override
  String get plugins => 'Ask';

  @override
  String get settingsPlugins => 'Plugins';

  @override
  String get pluginPresetBadge => 'Preset';

  @override
  String get pluginLocalBadge => 'Local';

  @override
  String get pluginCustomBadge => 'Custom';

  @override
  String get pluginSubtitleRecognition => 'Subtitle recognition';

  @override
  String get pluginMetadataLookup => 'Scraping and media information';

  @override
  String get pluginMetadataExtraction => 'Extract film and TV information';

  @override
  String get pluginWebExploration => 'Web search';

  @override
  String get pluginMediaProcessing => 'Media processing';

  @override
  String get pluginAskModel => 'Ask chat model';

  @override
  String get pluginAskVoiceInput => 'Ask voice input';

  @override
  String get pluginCustomPlugins => 'MCP extensions';

  @override
  String get pluginCustomPluginsHint =>
      'Connect custom services through the MCP protocol to see the AI tools they provide.';

  @override
  String get pluginConnectMcp => 'Add MCP service';

  @override
  String get pluginAiAndVoiceSection => 'AI and voice';

  @override
  String get pluginAiAndVoiceTitle => 'AI chat and voice input';

  @override
  String get pluginAiAndVoiceSummary => 'Language model and voice input';

  @override
  String get pluginRecognitionSummary => 'Convert video speech to subtitles';

  @override
  String get pluginMetadataSection => 'Media information';

  @override
  String get pluginMetadataOnline => 'Online metadata';

  @override
  String get pluginMetadataLocal => 'Local metadata';

  @override
  String get pluginMetadataFooter =>
      'Providers cover different types of media.';

  @override
  String get pluginMetadataTmdbSummary => 'Movies and series';

  @override
  String get pluginMetadataNfoSummary => 'Read NFO files next to your media';

  @override
  String get pluginNetworkSection => 'Network and extensions';

  @override
  String get pluginWebSummary => 'Web search for AI';

  @override
  String get pluginWebServiceSection => 'Search service';

  @override
  String get pluginWebCustomTitle => 'Custom Tavily';

  @override
  String get pluginWebCustomSummary => 'Enter a Tavily API key';

  @override
  String get pluginMcpEmptyTitle => 'No connections yet';

  @override
  String get pluginMcpEmptySummary =>
      'Connect external tools and services to the AI assistant.';

  @override
  String get pluginMcpTrustFooter =>
      'Only connect to services you trust. Manage tools and access after connecting.';

  @override
  String get pluginMcpServicesTitle => 'Connected services';

  @override
  String pluginMcpServiceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count connected services',
      one: '1 connected service',
    );
    return '$_temp0';
  }

  @override
  String get pluginMediaSources => 'Media sources';

  @override
  String get pluginSourcesSummary => 'Manage existing media sources';

  @override
  String get pluginMediaProcessingSummary => 'FFmpeg · On-device';

  @override
  String get pluginLanguageModelSection => 'Language model';

  @override
  String get pluginVoiceInputSection => 'Voice input';

  @override
  String get pluginCurrentSelection => 'Current selection';

  @override
  String get pluginModelPlatformSummary =>
      'No setup needed. Provided by OpenPlayX.';

  @override
  String get pluginVoicePlatformSummary =>
      'No setup needed. Voice recordings are uploaded for transcription.';

  @override
  String get pluginCustomServiceTitle => 'Custom service';

  @override
  String get pluginCustomVoiceTitle => 'Custom voice service';

  @override
  String get pluginModelCustomSummary => 'Bring your own API key and model';

  @override
  String get pluginVoiceCustomSummary => 'Set the address, model and API key';

  @override
  String get pluginAsrDefaultSection => 'Default recognition service';

  @override
  String get pluginAsrLocalSummary =>
      'Audio is processed on this device without uploading it.';

  @override
  String get pluginAdvancedInfo => 'Advanced information';

  @override
  String get pluginAsrLocalTitle => 'On-device recognition';

  @override
  String get pluginAsrModelsTitle => 'Whisper models';

  @override
  String get pluginAsrCustomTitle => 'Custom recognition';

  @override
  String get pluginSourcesPermissions =>
      'Manage connections and write permissions per source.';

  @override
  String get pluginSourcesOpen => 'Open source management';

  @override
  String get pluginMediaProcessingAvailability =>
      'Availability depends on this device.';

  @override
  String get pluginSupportedCapabilities => 'Supported capabilities';

  @override
  String get pluginMcpConnectionMethod => 'Connection method';

  @override
  String get pluginMcpManualTitle => 'Custom HTTP / MCP';

  @override
  String get pluginMcpManualSummary => 'Enter the service address';

  @override
  String get pluginMcpConnectorTitle => 'Home Connector';

  @override
  String get pluginMcpConnectorSummary => 'Choose a published MCP service';

  @override
  String get pluginMcpConnectionFooter =>
      'The service must be reachable from this device.';

  @override
  String get pluginMcpPublishedServices => 'Published MCP services';

  @override
  String get pluginMcpConnectorEmpty =>
      'Publish an MCP service in Remote Access to use it here.';

  @override
  String get pluginMcpManualPage => 'Connect MCP service';

  @override
  String get pluginMcpDetect => 'Detect service';

  @override
  String get pluginMcpConfirm => 'Confirm connection';

  @override
  String get pluginMcpEditDetails => 'Edit connection details';

  @override
  String get pluginMcpAllowAi => 'Allow AI access';

  @override
  String get pluginMcpAllowAiLater =>
      'Manage AI access in the service details after connecting.';

  @override
  String get pluginMcpUpdateToken => 'Update access token';

  @override
  String get pluginMcpTokenOptional => 'Access token (optional)';

  @override
  String get pluginVerifyAndSave => 'Verify and save';

  @override
  String get pluginUsePlatform => 'Use platform service';

  @override
  String get pluginPlatformService => 'Platform service';

  @override
  String get pluginServiceMode => 'Service mode';

  @override
  String get pluginPlatformPreset => 'Platform preset';

  @override
  String get pluginPublicService => 'Public service';

  @override
  String get pluginVoiceUploadNotice =>
      'Recordings are sent to your configured service. The API key is stored only on this device.';

  @override
  String get pluginNfoContents =>
      'Read titles, summaries, and other details from NFO files next to your media.';

  @override
  String get pluginTmdbCustomKey => 'Custom API key';

  @override
  String get pluginSetAsDefault => 'Set as default';

  @override
  String get pluginWhisperAvailable => 'Available to download';

  @override
  String get pluginWhisperTiny => 'Fastest, uses the least resources';

  @override
  String get pluginWhisperBase => 'Balances speed and recognition quality';

  @override
  String get pluginWhisperSmall =>
      'Higher recognition quality, uses more resources';

  @override
  String get pluginWhisperRecommended => 'Recommended starting point';

  @override
  String get aiTools => 'AI tools';

  @override
  String get aiToolsTvLookup => 'Look up TV shows and air dates';

  @override
  String get aiToolsAnimeLookup => 'Look up anime';

  @override
  String get extCategorySearch => 'Search';

  @override
  String get extCategoryDownload => 'Download';

  @override
  String get extCategoryWatch => 'Watch';

  @override
  String get aiToolsLibrary => 'Library and playback';

  @override
  String get aiToolsWebSummary =>
      'Search the web or read the content of a specific page.';

  @override
  String get aiToolsOpen => 'Open tool';

  @override
  String get aiToolsSettings => 'Go to settings';

  @override
  String get aiToolsUse => 'Use in Ask';

  @override
  String aiToolsDraft(String tool) {
    return 'Please use $tool to help me: ';
  }

  @override
  String get pluginAiMethods => 'AI callable methods';

  @override
  String get settings => 'Settings';

  @override
  String get settingsGeneral => 'General';

  @override
  String get settingsAccount => 'Account';

  @override
  String get settingsMediaLibrary => 'Media library';

  @override
  String get settingsApplication => 'Application';

  @override
  String get system => 'System';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get themeAppleTv => 'Apple TV';

  @override
  String get themeBlueRadiance => 'Blue Radiance';

  @override
  String get themePurpleHaze => 'Purple Haze';

  @override
  String get themeWmc => 'WMC';

  @override
  String get appearance => 'Appearance';

  @override
  String get themeMode => 'Theme';

  @override
  String get themeDescription => 'Applies now and is restored at next launch';

  @override
  String get language => 'Language';

  @override
  String get preferenceSaveFailed => 'Could not save preferences';

  @override
  String get preferenceSaveRetry =>
      'Your change was not saved. Check the connection or resolve the conflict in Account sync, then retry.';

  @override
  String get manage => 'Manage';

  @override
  String get about => 'About OpenPlayX';

  @override
  String get aboutDescription =>
      'Your media library.\nKeep watching across devices.';

  @override
  String get aboutWebsite => 'Official website';

  @override
  String get aboutWebsiteOpenFailed => 'Could not open the OpenPlayX website.';

  @override
  String get retry => 'Retry';

  @override
  String get cancel => 'Cancel';

  @override
  String get aiSettingsSaved => 'Saved.';

  @override
  String get save => 'Save';

  @override
  String get add => 'Add';

  @override
  String get delete => 'Delete';

  @override
  String get remove => 'Remove';

  @override
  String get close => 'Close';

  @override
  String get openFile => 'Open file';

  @override
  String get welcome => 'Welcome to OpenPlayX';

  @override
  String get welcomeDescription =>
      'Pick up where you left off, or explore your library.';

  @override
  String get welcomeStartDescription => 'Choose how to get started.';

  @override
  String get welcomeAccount => 'Sign in or create an account';

  @override
  String get welcomeEmail => 'Continue with email';

  @override
  String get welcomeJoinHint =>
      'Ask a space admin to scan your QR code and approve this device. No account needed.';

  @override
  String get welcomeShowQr => 'Show QR code';

  @override
  String get welcomeSkip => 'Skip for now';

  @override
  String get welcomeBack => 'Back to welcome';

  @override
  String get welcomeSyncRecoveryHint =>
      'This device is still connected to the space. You can retry sync or disconnect to choose another way to get started.';

  @override
  String get welcomeWaitingApproval => 'Waiting for admin approval';

  @override
  String get welcomePairExpired =>
      'This QR code has expired. Get a new one to try again.';

  @override
  String get welcomePairDeclined =>
      'This pairing request has ended. Get a new code to try again.';

  @override
  String get welcomeLibrarySyncing => 'Syncing your shared library…';

  @override
  String get welcomeSharedEmptyAdmin =>
      'No media in this space yet. Add a media source.';

  @override
  String get welcomeSharedEmptyMember =>
      'There’s no media in this space yet. Ask a space admin to add media.';

  @override
  String get continueWatching => 'Continue watching';

  @override
  String get continueEmpty => 'Videos you haven’t finished will appear here.';

  @override
  String get recentEmpty =>
      'No playback history yet. Choose a video from your library or sources.';

  @override
  String get rewatch => 'Finished · Play again';

  @override
  String get libraryOpenFailed => 'Could not open the library. Try again.';

  @override
  String get platformUnsupported => 'Playback is unavailable on this platform.';

  @override
  String get historyUnavailable =>
      'The file from this playback record is unavailable.';

  @override
  String get fileUnavailable => 'File unavailable';

  @override
  String get historyOpenFailed =>
      'Couldn’t play this item. Check the file and its source.';

  @override
  String get libraryLoadFailed =>
      'Could not open the library. Go back and try again.';

  @override
  String get createLibrary => 'Create library';

  @override
  String get contentType => 'Content type';

  @override
  String get mixed => 'Mixed';

  @override
  String get movie => 'Movies';

  @override
  String get series => 'Series';

  @override
  String get homeVideos => 'Home videos';

  @override
  String get audio => 'Audio';

  @override
  String get chooseScopeSource => 'Choose a source to scan';

  @override
  String get addEnabledSource => 'Add and enable a source first.';

  @override
  String get bindFailed =>
      'Could not add the source. Check the connection and retry.';

  @override
  String get scanFailedRetained =>
      'Scan failed. Previously indexed media stays in the library. Try again.';

  @override
  String get localUnavailable => 'Local file unavailable';

  @override
  String get watchedSuffix => ' · Finished';

  @override
  String get missingOnScan => 'Last scan couldn’t find this file';

  @override
  String get verifyOnPlay => 'File availability checked on playback';

  @override
  String get chooseVersion =>
      'Choose a version. Playback positions are separate.';

  @override
  String get season => 'Season';

  @override
  String get episode => 'Episode';

  @override
  String get media => 'Media';

  @override
  String get previousPage => 'Previous';

  @override
  String get nextPage => 'Next';

  @override
  String get versionOpenFailed =>
      'Could not open this version. Check its source or choose another.';

  @override
  String get addToLibrary => 'Add to another library';

  @override
  String get chooseLibrary => 'Choose library';

  @override
  String get correctTitle => 'Edit title';

  @override
  String get continueIncludingHistory =>
      'Continue watching (including items outside your library)';

  @override
  String get allLibraries => 'All libraries';

  @override
  String get renameLibrary => 'Rename library';

  @override
  String get addSourceScope => 'Add source scope';

  @override
  String get deleteLibrary => 'Delete library';

  @override
  String get deleteLibraryConfirm => 'Delete this library?';

  @override
  String get deleteLibraryDescription =>
      'This removes the library. Your media, original files, and favorites stay.';

  @override
  String get searchLibrary => 'Search library';

  @override
  String get allSources => 'All sources';

  @override
  String get allTypes => 'All types';

  @override
  String get video => 'Video';

  @override
  String get allWatchStates => 'All watch states';

  @override
  String get watched => 'Finished';

  @override
  String get unwatched => 'Unfinished';

  @override
  String get restoreIgnored => 'Restore ignored items on next scan';

  @override
  String get sourceNeedsSetup => 'Source setup required';

  @override
  String get rescan => 'Rescan';

  @override
  String get removeBinding => 'Remove file source';

  @override
  String get removeBindingConfirm => 'Remove this file source?';

  @override
  String get createFirstLibrary => 'Create your first library';

  @override
  String get noMatchingMedia => 'No matching media';

  @override
  String get libraryEmpty =>
      'No media yet. Choose where to scan or scan again.';

  @override
  String get browseFailed => 'Could not browse. Check the source and retry.';

  @override
  String get scopeDescription =>
      'Choose a folder or server library you can access. Scanning adds media to your library without downloading it.';

  @override
  String get parent => 'Parent folder';

  @override
  String get loadMore => 'Load more';

  @override
  String get rootFolder => 'Root folder';

  @override
  String get confirmScanScope => 'Scan this scope';

  @override
  String get chooseScanScope => 'Choose scan scope';

  @override
  String get defaultDescription =>
      'Defaults apply when no source is selected. Existing resources keep their original source and account.';

  @override
  String get defaultBrowse => 'Default browsing source';

  @override
  String get defaultResolve => 'Default resolution source';

  @override
  String get localFolder => 'Local folder';

  @override
  String get pickFolderFailed => 'Could not choose a folder. Try again.';

  @override
  String get pickFolderUnavailable =>
      'This device has no system folder picker, so local folders can\'t be added. Use another type of source.';

  @override
  String get openBrowserFailed =>
      'Could not open the browser. Use the sign-in link to retry.';

  @override
  String get noPlexServers => 'No accessible servers in this Plex account.';

  @override
  String get plexSignInFailed => 'Plex sign-in failed. Try again.';

  @override
  String get enterToken => 'Enter an access token to connect.';

  @override
  String get signInPlexFirst => 'Sign in to Plex and choose a server first.';

  @override
  String get connectionFormFailed =>
      'Connection failed. Check the address and credentials.';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get showPassword => 'Show password';

  @override
  String get copyPassword => 'Copy password';

  @override
  String get passwordCopied => 'Password copied';

  @override
  String get address => 'Address';

  @override
  String get addressHint => '192.168.1.10 or https://media.example.com';

  @override
  String get username => 'Username';

  @override
  String get guestHelp => 'Leave username and password blank for guest access.';

  @override
  String get password => 'Password';

  @override
  String get keepCredentials => 'Leave blank to keep the current sign-in.';

  @override
  String get advanced => 'Advanced';

  @override
  String get port => 'Port';

  @override
  String get optionalPath => 'Path (optional)';

  @override
  String get smbPathHint => 'Share/video-folder';

  @override
  String get serverPathHint => 'For example jellyfin; otherwise leave blank.';

  @override
  String get scanExtensions => 'File extensions to scan';

  @override
  String get scanExtensionsHelp =>
      'Choose which file extensions to scan. Hidden files are skipped.';

  @override
  String get scanExtensionsAllFiles =>
      'With none selected, files are scanned regardless of extension.';

  @override
  String get scanExtensionsVideo => 'Video';

  @override
  String get scanExtensionsAudio => 'Audio';

  @override
  String get scanExtensionsCustom => 'Custom';

  @override
  String scanExtensionsSelected(int count, int total) {
    return '$count of $total selected';
  }

  @override
  String get scanExtensionsSelectAll => 'Select all';

  @override
  String get scanExtensionsSelectNone => 'Clear';

  @override
  String get scanExtensionsAddHint => 'e.g. iso';

  @override
  String get scanExtensionsInvalid =>
      'Use letters, digits, - and + only, starting with a letter or digit, up to 16 characters each.';

  @override
  String scanExtensionsRemove(String extension) {
    return 'Remove $extension';
  }

  @override
  String get scanExtensionsRestoreDefaults => 'Restore defaults';

  @override
  String get optionalDomain => 'Workgroup (optional)';

  @override
  String get waitingPlex => 'Waiting for Plex authorization…';

  @override
  String get signInPlex => 'Sign in to Plex';

  @override
  String get signInPlexAgain => 'Sign in to Plex again';

  @override
  String get plexBrowserHelp =>
      'Sign in to Plex in your browser, then choose a server.';

  @override
  String get reopenSignIn => 'Reopen sign-in page';

  @override
  String get server => 'Server';

  @override
  String get manualServer => 'Connect manually';

  @override
  String get serverAddress => 'Server address';

  @override
  String get portInAddress => 'Include a custom port in the address.';

  @override
  String get accessToken => 'Access token';

  @override
  String get addSource => 'Add media source';

  @override
  String get editSource => 'Edit media source';

  @override
  String get type => 'Type';

  @override
  String get optionalName => 'Name (optional)';

  @override
  String get chooseFolder => 'Choose folder';

  @override
  String get folderAccessHelp =>
      'Choose a folder this app is allowed to access.';

  @override
  String get loadSourcesFailed => 'Could not load sources. Try again.';

  @override
  String get filePlayFailed => 'Could not play this file.';

  @override
  String get backToParent => 'Back to parent folder';

  @override
  String get disableSourceConfirm => 'Disable media source?';

  @override
  String get disable => 'Disable';

  @override
  String get toggleSourceFailed => 'Could not change source status. Try again.';

  @override
  String get connectionFailed => 'Connection failed.';

  @override
  String get deleteSourceFailed => 'Could not delete the source. Try again.';

  @override
  String get folderEmpty => 'No browsable media in this folder.';

  @override
  String get addSourceShort => 'Add source';

  @override
  String get playerClosed => 'Player is closed';

  @override
  String get historySaveFailed =>
      'Could not save history. Playback can continue.';

  @override
  String get adjustFailed => 'Adjustment failed. Try again.';

  @override
  String get audioTrack => 'Audio track';

  @override
  String get noAudioTracks => 'No selectable audio tracks';

  @override
  String get plDefaultAudioTrackOnly =>
      'This TV plays the video\'s default audio track';

  @override
  String get subtitleTrack => 'Subtitles';

  @override
  String get noSubtitleTracks => 'No selectable subtitles';

  @override
  String get subtitleOff => 'Subtitles off';

  @override
  String numberedSubtitleTrack(int id) {
    return 'Subtitle $id';
  }

  @override
  String get playbackCommandFailed => 'Couldn’t play this. Try reopening it.';

  @override
  String get openFileFailed => 'Could not open the file. Choose again.';

  @override
  String get stopPlaybackFailed =>
      'Couldn’t stop playback. Try going back again.';

  @override
  String get volume => 'Volume';

  @override
  String get brightness => 'Brightness';

  @override
  String rewind(int seconds) {
    return 'Back $seconds seconds';
  }

  @override
  String get pause => 'Pause';

  @override
  String get play => 'Play';

  @override
  String forward(int seconds) {
    return 'Forward $seconds seconds';
  }

  @override
  String get playbackSpeed => 'Playback speed';

  @override
  String get morePlaybackSettings => 'More playback settings';

  @override
  String get lockControls => 'Lock controls';

  @override
  String get playerVolume => 'Player volume';

  @override
  String get playerEmpty => 'Open a video to start watching';

  @override
  String get back => 'Back';

  @override
  String get playbackFailed =>
      'Couldn’t play this file. Check it or try another.';

  @override
  String get boost => 'Temporary 2× · Release to restore';

  @override
  String get unlockControls => 'Unlock controls';

  @override
  String get saving => 'Saving…';

  @override
  String get loading => 'Loading…';

  @override
  String watchProgress(int position, int duration) {
    return 'Watched $position / $duration min';
  }

  @override
  String metadataProgressLabel(int done, int total) {
    return 'Finding media info $done/$total';
  }

  @override
  String watchedMinutes(int minutes) {
    return ' · Watched $minutes min';
  }

  @override
  String localResource(String progress) {
    return 'Local file (access checked on playback)$progress';
  }

  @override
  String setupResource(String progress) {
    return 'Configure or enable the source$progress';
  }

  @override
  String removeBindingDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return 'This source links $_temp0. Removing it deletes file records, playback progress, and media info for items found only here. Original files are kept.';
  }

  @override
  String disableSourceDescription(int playing, int running) {
    return '$playing playing, $running requests in progress. Playback can finish. This source stops accepting new requests. Settings, favorites, and generated files are kept.';
  }

  @override
  String deleteSourceDescription(int fileSources, int playing, int running) {
    return 'This deletes the connection settings, sign-in details, and $fileSources file sources with their file records, progress, and media info. Original files are kept. The $playing active playbacks and $running requests can finish.';
  }

  @override
  String deleteNamedSource(String name) {
    return 'Delete $name?';
  }

  @override
  String numberedAudioTrack(int id) {
    return 'Audio track $id';
  }

  @override
  String remainingTime(String time) {
    return '$time remaining';
  }

  @override
  String readSpeed(String speed) {
    return '$speed MB/s';
  }

  @override
  String get plRemoteBadge => 'Remote';

  @override
  String get plRemoteBadgeTip =>
      'Streaming through remote access. Uses server traffic.';

  @override
  String get notVerified => 'Not verified yet';

  @override
  String get disabled => 'Disabled';

  @override
  String get pendingApply => 'Pending';

  @override
  String get applied => 'Applied';

  @override
  String get applyFailed => 'Could not apply';

  @override
  String get credentialsMissing => 'Sign-in required';

  @override
  String get credentialsReady => 'Credentials saved';

  @override
  String get localSource => 'Local folder';

  @override
  String get credentialsUnknown => 'Credential status unknown';

  @override
  String get screenOrientation => 'Screen orientation';

  @override
  String get orientationSystem => 'Follow system';

  @override
  String get orientationPortrait => 'Portrait';

  @override
  String get orientationLandscape => 'Landscape';

  @override
  String get videoRotation => 'Video rotation';

  @override
  String get rotationOriginal => 'Original (0°)';

  @override
  String get sourceReady => 'Ready';

  @override
  String get sourceConnectionFailed => 'Connection failed';

  @override
  String get sourceInitialized => 'Ready to test connection';

  @override
  String get sourceSaved => 'Saved · Not yet verified';

  @override
  String get credentialsNotRequired => 'No credentials required';

  @override
  String get credentialsUnverified => 'Credentials saved · Not verified';

  @override
  String get credentialsExpiring => 'Token expires within 7 days';

  @override
  String get credentialsExpired => 'Token expired';

  @override
  String get credentialsRejected =>
      'Authentication failed · Update credentials';

  @override
  String get credentialsVerified => 'Connection verified';

  @override
  String get playbackPosition => 'Playback position';

  @override
  String get shadHours => 'Hours';

  @override
  String get shadMinutes => 'Minutes';

  @override
  String get shadSeconds => 'Seconds';

  @override
  String get shadPeriod => 'Period';

  @override
  String get shadMorning => 'AM';

  @override
  String get shadSelectDate => 'Select date';

  @override
  String get shadCut => 'Cut';

  @override
  String get shadCopy => 'Copy';

  @override
  String get shadPaste => 'Paste';

  @override
  String get shadSelectAll => 'Select all';

  @override
  String get shadDone => 'Done';

  @override
  String scanFoundMedia(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n media files found',
      one: '1 media file found',
    );
    return '$_temp0';
  }

  @override
  String get detailOverview => 'Overview';

  @override
  String get detailCast => 'Cast';

  @override
  String get detailDirectors => 'Director';

  @override
  String seasonLabel(int n) {
    return 'Season $n';
  }

  @override
  String episodeLabel(int n) {
    return 'Episode $n';
  }

  @override
  String get detailNoEpisodes => 'No playable episodes yet.';

  @override
  String get detailExtras => 'Extras';

  @override
  String get metadata => 'Metadata';

  @override
  String get metadataIdentify => 'Identify / rematch';

  @override
  String get metadataImport => 'Import NFO and artwork from this folder';

  @override
  String get metadataRefresh => 'Refresh matched details';

  @override
  String get metadataSource => 'Field sources';

  @override
  String get metadataFilename => 'Filename';

  @override
  String get metadataQuery => 'Title or name';

  @override
  String get metadataYear => 'Year (optional)';

  @override
  String get metadataProviderId => 'TMDB ID (optional)';

  @override
  String get metadataLanguage => 'Metadata language';

  @override
  String get metadataToken => 'TMDB read access token';

  @override
  String get metadataConfigure => 'Configure TMDB';

  @override
  String get metadataPrivacy =>
      'Automatically identifies media. Only titles, years, IDs and language are sent to TMDB.';

  @override
  String get metadataSaved => 'TMDB configuration saved';

  @override
  String get metadataCandidates => 'Choose a work';

  @override
  String get metadataChooseChildren => 'Choose a season and episode';

  @override
  String get metadataConfirm => 'Confirm this match';

  @override
  String get metadataKeepLocks =>
      'Locked details, artwork, playback progress, and media versions are kept.';

  @override
  String get metadataOverview => 'Overview';

  @override
  String get metadataOriginalTitle => 'Original title';

  @override
  String get metadataGenres => 'Genres';

  @override
  String get metadataEdit => 'Edit and lock details';

  @override
  String get metadataRestore => 'Use automatic value';

  @override
  String get metadataArtwork => 'Choose artwork';

  @override
  String get metadataArtworkLocked => 'Artwork locked';

  @override
  String get metadataReset => 'Reset match';

  @override
  String get metadataResetDescription =>
      'This removes imported details and the match. Your edits, locked artwork, and playback data are kept.';

  @override
  String get metadataClearCache => 'Clear artwork cache';

  @override
  String get metadataBatch => 'Import library metadata';

  @override
  String get metadataBatchDone =>
      'Library metadata import finished. See each item for status.';

  @override
  String get metadataUnmatched => 'No matching metadata found';

  @override
  String get metadataAwaiting => 'Choose a match';

  @override
  String get metadataCompleted => 'Metadata saved';

  @override
  String get metadataCancelled =>
      'Cancelled or interrupted; saved information is retained';

  @override
  String get metadataBusy => 'Looking up metadata…';

  @override
  String get metadataNotStarted => 'Not identified';

  @override
  String get metadataFailed =>
      'Metadata could not be read. Existing media remains available.';

  @override
  String get metadataConflict =>
      'Media details point to different titles. Choose the right match.';

  @override
  String get metadataStale =>
      'Information changed during lookup. Search again.';

  @override
  String get metadataAuth => 'Configure a valid TMDB read access token.';

  @override
  String get metadataOffline =>
      'Network request failed. Please retry when connected.';

  @override
  String get metadataPermission =>
      'The source does not allow reading this attachment.';

  @override
  String get metadataRateLimited => 'Too many TMDB requests. Try again later.';

  @override
  String get metadataMissingSource => 'Source file missing';

  @override
  String get metadataForgetToken => 'Remove TMDB token';

  @override
  String get metadataTokenSaved => 'TMDB token saved on this device.';

  @override
  String get metadataTokenMissing => 'No TMDB token configured.';

  @override
  String get metadataTokenStatusSaved => 'Saved';

  @override
  String get metadataTokenStatusMissing => 'Not set';

  @override
  String get metadataSearch => 'Search TMDB';

  @override
  String get aiAssistant => 'Ask';

  @override
  String get aiPrivacyNotice =>
      'Your messages, selected context, and tool results go to the model provider you set up.';

  @override
  String get aiWelcome =>
      'Ask me to find media, continue watching, or control playback. Configure a model to begin.';

  @override
  String get aiYou => 'You';

  @override
  String get aiToolResult => 'Tool result';

  @override
  String get aiConfirmAction => 'Confirm this change';

  @override
  String get aiApprove => 'Approve';

  @override
  String get aiInputHint => 'What would you like to watch?';

  @override
  String get aiStop => 'Stop generating';

  @override
  String get aiSend => 'Send';

  @override
  String get aiToolFailed => 'Tool did not complete';

  @override
  String get aiConfigureFirst =>
      'In Model settings, enter the API URL, model name, and API key.';

  @override
  String get aiSendFailed =>
      'Unable to send. Check the input length and try again.';

  @override
  String get aiCancelled =>
      'Generation stopped. Completed actions are retained.';

  @override
  String get aiTimeout =>
      'The request timed out. Completed actions are retained.';

  @override
  String get aiBudgetReached =>
      'Turn limit reached. Completed results are retained.';

  @override
  String get aiProviderFailed =>
      'The model request failed. Check your API key, URL, and model.';

  @override
  String get aiInterrupted =>
      'The app closed before this finished. Actions won’t run again.';

  @override
  String aiTokenUsage(int count) {
    return 'Reported tokens: $count';
  }

  @override
  String get aiModelSettings => 'Model settings';

  @override
  String get aiProviderDescription =>
      'OpenAI-compatible API. Keys are stored only on this device.';

  @override
  String get aiEndpoint => 'API URL';

  @override
  String get aiModel => 'Model name';

  @override
  String get aiApiKey => 'API key';

  @override
  String get aiKeyRequired => 'Enter an API key';

  @override
  String get aiKeySaved => 'Leave blank to keep the saved key';

  @override
  String get aiSaveFailed =>
      'Unable to save. Check the configuration and credential store access.';

  @override
  String aiExecuting(String name) {
    return 'Running $name…';
  }

  @override
  String get aiAuthenticationFailed =>
      'Couldn’t authenticate. Check that your API key and URL are from the same provider.';

  @override
  String get aiRateLimited => 'Provider rate limit reached. Try again later.';

  @override
  String get aiRequestRateLimited =>
      'Requests are too frequent. Wait a minute and try again.';

  @override
  String get aiDailyQuotaExceeded =>
      'Today\'s free allowance is used up. Try again tomorrow, or use your own model service in Settings.';

  @override
  String get aiProviderBusy => 'The model service is busy. Try again later.';

  @override
  String get aiProtocolMismatch =>
      'This API URL or model doesn’t support the request. Check the connection test results.';

  @override
  String get aiTextToolCall =>
      'The model still returned tool calls as text after retrying. Check whether the model and API support tool calls.';

  @override
  String get metadataAutomaticQueued => 'Queued for identification';

  @override
  String get metadataAutomaticWaitingConfig =>
      'Add a valid TMDB token to find media info automatically. Local NFO import and playback are still available.';

  @override
  String get metadataAutomaticRetry => 'Retry unfinished lookups';

  @override
  String metadataAutomaticStatus(
    int queued,
    int running,
    int waiting,
    int failed,
  ) {
    return 'Background lookup · $queued queued · $running checking · $waiting need a choice · $failed failed';
  }

  @override
  String get fileSources => 'File sources';

  @override
  String get nameFileSource => 'Name this file source';

  @override
  String get fileSourceEnable => 'Enable';

  @override
  String get fileSourceDisable => 'Disable';

  @override
  String get fileSourceDisabled => 'Disabled';

  @override
  String get noFileSources =>
      'No file sources yet. Add a folder to build your library.';

  @override
  String get removeFileSourceConfirm => 'Remove this file source?';

  @override
  String get libraryEmptyNoMedia =>
      'No media found. Scan again or check your file names.';

  @override
  String get chooseFolderDescription =>
      'Choose a folder as a file source. Scanning adds media to your library without downloading it.';

  @override
  String get confirmFolder => 'Use this folder';

  @override
  String get libraryNoFileSources =>
      'No file sources yet. Add a folder to a connection under Sources.';

  @override
  String get sourceTabConnections => 'Connections';

  @override
  String get sourceTabFileSources => 'File sources';

  @override
  String get aiNewChat => 'New conversation';

  @override
  String get aiChatHistory => 'Conversations';

  @override
  String get aiShowMedia => 'Show home content';

  @override
  String get aiExpandChat => 'Expand on Home';

  @override
  String get aiLatest => 'Back to latest';

  @override
  String get aiDraftNext => 'Replying. You can draft your next message.';

  @override
  String get aiSuggestMedia => 'Help me find a movie';

  @override
  String get aiSuggestResume => 'Where did I leave off?';

  @override
  String get aiToolPreparing => 'Preparing';

  @override
  String get aiToolRunning => 'Running';

  @override
  String get aiToolWaiting => 'Awaiting confirmation';

  @override
  String get aiToolSucceeded => 'Completed';

  @override
  String get aiToolCancelled => 'Not executed or cancelled';

  @override
  String get aiActionExpired =>
      'This action is no longer available. Select again.';

  @override
  String get aiRemoteImageBlocked => 'Remote image not loaded';

  @override
  String get aiOpenLink => 'Open external link?';

  @override
  String get aiLinkBlocked => 'This link cannot be opened';

  @override
  String get aiTaskSubmitted => 'Task submitted';

  @override
  String get aiPartialFailure => 'Some sources are unavailable';

  @override
  String get aiMoreResults =>
      'More results are available. Ask to see another page.';

  @override
  String get aiNoResults => 'No matching results';

  @override
  String get aiUntitledChat => 'New conversation';

  @override
  String get aiHistoryEmpty => 'No conversations yet';

  @override
  String get aiReplying => 'Replying…';

  @override
  String get aiToolSummary => 'Actions and results come from local services';

  @override
  String get aiEarlier => 'Load earlier messages';

  @override
  String get anonymousHelp =>
      'Leave username and password blank for anonymous access.';

  @override
  String get s3AccessKey => 'Access Key ID';

  @override
  String get s3SecretKey => 'Secret Access Key';

  @override
  String get s3AnonymousHelp => 'Public buckets need no keys.';

  @override
  String get s3Region => 'Region (optional, default us-east-1)';

  @override
  String get s3PathHint => 'bucket/optional-prefix, e.g. media/movies';

  @override
  String get remotePathHint => 'e.g. media/movies; leave blank for the root';

  @override
  String get dlnaSearch => 'Search local network';

  @override
  String get dlnaSearching => 'Searching…';

  @override
  String get dlnaNoDevices =>
      'No media servers found. You can enter the device description URL manually.';

  @override
  String get lanDiscoveryNoServices =>
      'No services found on your local network. You can enter the server address manually.';

  @override
  String get dlnaDevice => 'Device';

  @override
  String get dlnaAddress => 'Device description URL';

  @override
  String get dlnaAddressHelp =>
      'Filled in when you pick a discovered device; you can also enter it manually.';

  @override
  String get aiOpenExternal => 'Open link';

  @override
  String get serverBrowseAll => 'All';

  @override
  String get serverUnavailable => 'Can\'t reach this server';

  @override
  String get serverEmpty => 'Nothing here yet';

  @override
  String get serverLoadMore => 'Load more';

  @override
  String get localLibrary => 'Local library';

  @override
  String get remoteHomeAccess => 'Home remote access';

  @override
  String get remoteProxy => 'Service (frpc proxy)';

  @override
  String get remoteNoProxies =>
      'No remote services are available. Join a Space in Settings → Sharing & Sync, then refresh the remote services.';

  @override
  String remoteProxyMissing(String name) {
    return '$name (missing from app settings)';
  }

  @override
  String get remoteLanAddress => 'Paired LAN HTTPS address';

  @override
  String get remoteLanFingerprint => 'LAN service certificate SHA-256';

  @override
  String get remoteLanIdentityHelp =>
      'Confirm the 64-digit hexadecimal fingerprint through a trusted channel. The certificate must also pass system trust checks.';

  @override
  String get remoteAutomatic => 'Automatic: verified LAN, otherwise remote';

  @override
  String get remoteLocalOnly => 'LAN only';

  @override
  String get remoteRemoteOnly => 'Remote only';

  @override
  String get developerMode => 'Developer mode';

  @override
  String get developerModeDescription => 'Show debugging tools.';

  @override
  String get debugToolsSwitch => 'Debug tools';

  @override
  String get developerEntryUnlocked =>
      'Developer entry is now shown in Settings.';

  @override
  String get developerEntryAlreadyUnlocked =>
      'Developer entry is already shown.';

  @override
  String developerUnlockRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more taps to show the developer entry',
      one: '1 more tap to show the developer entry',
    );
    return '$_temp0';
  }

  @override
  String get metadataConfigureInSettings =>
      'Add a read access token in Settings → TMDB to search.';

  @override
  String get scrapeManagement => 'Imported media info';

  @override
  String get scrapedCount => 'Items with imported info';

  @override
  String scrapedCountValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get scrapeStorage => 'Storage used';

  @override
  String scrapeStorageDetail(String database, String artwork) {
    return 'Database $database · Image cache $artwork';
  }

  @override
  String get scrapeLoading => 'Calculating…';

  @override
  String get scrapeClear => 'Clear imported media info';

  @override
  String get scrapeClearHint =>
      'Deletes TMDB and NFO details and cached posters.';

  @override
  String get scrapeClearTitle => 'Clear imported media info?';

  @override
  String get scrapeClearDescription =>
      'This permanently deletes TMDB and NFO details, matches, and downloaded posters. It keeps video files, playback progress, server-provided details, and your edits. Automatic lookup restarts if TMDB is set up.';

  @override
  String get scrapeCleared => 'Imported media info cleared.';

  @override
  String get scrapeClearFailed => 'Could not clear. Try again later.';

  @override
  String get artworkCacheLimit => 'Image cache limit';

  @override
  String get artworkCacheLimitDescription =>
      'Removes oldest downloads when full. Locked images are kept.';

  @override
  String get metadataProgressDone => 'Media lookup complete';

  @override
  String get edit => 'Edit';

  @override
  String get refresh => 'Refresh';

  @override
  String get addFileSourceShort => 'Add folder';

  @override
  String shelfViewAll(int count) {
    return 'All · $count';
  }

  @override
  String get recentlyAdded => 'Recently added';

  @override
  String get homeFeatured => 'Featured';

  @override
  String get homeHeroDetails => 'Details';

  @override
  String get detailResume => 'Resume';

  @override
  String detailResumeEpisode(int season, int episode) {
    return 'Resume S$season · E$episode';
  }

  @override
  String get detailMovieParts => 'Movie parts';

  @override
  String moviePartNumber(int number) {
    return 'Part $number';
  }

  @override
  String detailPlayEpisode(int season, int episode) {
    return 'Play S$season · E$episode';
  }

  @override
  String detailMinutesLeft(int n) {
    return '$n min left';
  }

  @override
  String detailVersionTag(String tag) {
    return 'Version · $tag';
  }

  @override
  String get detailStarring => 'Starring';

  @override
  String get detailSource => 'Source';

  @override
  String get detailMore => 'More';

  @override
  String get tvShows => 'TV shows';

  @override
  String seasonCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n seasons',
      one: '1 season',
    );
    return '$_temp0';
  }

  @override
  String seasonEpisodeShort(int season, int episode) {
    return 'S$season E$episode';
  }

  @override
  String get detailCastAndCrew => 'Cast & Crew';

  @override
  String get detailGenres => 'Genres';

  @override
  String get detailCollection => 'Collection';

  @override
  String get detailVersions => 'Versions';

  @override
  String get detailViewAll => 'View all';

  @override
  String get detailScrollStart => 'Back to start';

  @override
  String get detailScrollEnd => 'Jump to end';

  @override
  String detailEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodes',
      one: '1 episode',
    );
    return '$_temp0';
  }

  @override
  String detailMovieCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n movies',
      one: '1 movie',
    );
    return '$_temp0';
  }

  @override
  String detailRuntime(int n) {
    return '$n min';
  }

  @override
  String get markWatched => 'Mark as watched';

  @override
  String get markUnwatched => 'Mark as unwatched';

  @override
  String get aiMore => 'More';

  @override
  String get aiGreeting => 'What would you like to watch tonight?';

  @override
  String get aiSuggestTonight => 'Recommend a movie for tonight';

  @override
  String get aiSuggestContinue => 'Continue what I was watching';

  @override
  String get aiSuggestSciFi => 'What sci-fi is in my library?';

  @override
  String get aiTestConnection => 'Test connection';

  @override
  String get aiCheckingConnection => 'Testing connection…';

  @override
  String get aiConnectionOk =>
      'Connection test passed (not saved yet). Tap Save to apply.';

  @override
  String get aiConnectionOkNoTools =>
      'Connection test passed without tool support (not saved yet). Tap Save to apply.';

  @override
  String get aiInvalidSettings =>
      'Enter a valid HTTPS API URL and a model name.';

  @override
  String get remoteConnectionMode => 'Connection mode';

  @override
  String get ffmpegSnapshotDebug => 'FFmpeg snapshot debug';

  @override
  String get ffmpegSnapshotAgain => 'Take another';

  @override
  String ffmpegSnapshotAt(String time, String duration) {
    return 'Frame at $time of $duration';
  }

  @override
  String ffmpegSnapshotFailed(String reason) {
    return 'Snapshot failed ($reason).';
  }

  @override
  String get ffmpegUnavailable =>
      'FFmpeg processing is not available in this build.';

  @override
  String get asrDebugTitle => 'Audio & subtitle debug';

  @override
  String get asrChooseEpisode => 'Choose an episode';

  @override
  String get asrSectionResource => 'Current resource';

  @override
  String get asrSectionInput => 'Input';

  @override
  String get asrSectionBackend => 'Recognition';

  @override
  String get asrSectionActions => 'Actions';

  @override
  String get asrSectionStatus => 'Status';

  @override
  String get asrSectionAudio => 'Audio result';

  @override
  String get asrSectionSubtitles => 'Subtitles';

  @override
  String get asrSectionDebug => 'Debug info';

  @override
  String get asrTitle => 'Title';

  @override
  String get asrEpisode => 'Episode';

  @override
  String get asrVersion => 'Version';

  @override
  String get asrDuration => 'Duration';

  @override
  String get asrUnknown => 'Unknown';

  @override
  String get asrStart => 'Start (s or mm:ss)';

  @override
  String get asrEnd => 'End (s or mm:ss)';

  @override
  String get asrWhole => 'Whole episode';

  @override
  String get asrRangeHint =>
      'The first 60 seconds are selected. Choose Whole episode to process it all.';

  @override
  String get asrWholeUnavailable =>
      'The duration is unknown. Choose a range to process.';

  @override
  String get asrRangeInvalid =>
      'Choose an end time after the start and within the video’s duration.';

  @override
  String asrChannels(int n) {
    return '$n ch';
  }

  @override
  String get asrNotDecodable => 'not decodable';

  @override
  String get asrEmbedded => 'On device';

  @override
  String get asrHttp => 'HTTP service';

  @override
  String get asrNoBackends => 'Set up a recognition service or model.';

  @override
  String get asrChecking => 'Checking…';

  @override
  String asrBackendReady(String engine, String revision) {
    return 'Ready · $engine · model $revision';
  }

  @override
  String asrBackendUnavailable(String reason) {
    return 'Unavailable: $reason';
  }

  @override
  String get asrExtractOnly => 'Extract audio only';

  @override
  String get asrExtractAndTranscribe => 'Extract audio and make subtitles';

  @override
  String get asrStagePreparing => 'Preparing media';

  @override
  String get asrStageExtracting => 'Extracting audio';

  @override
  String get asrStageUploading => 'Uploading';

  @override
  String get asrStageQueued => 'Queued';

  @override
  String get asrStageTranscribing => 'Transcribing speech';

  @override
  String get asrStageFormatting => 'Building subtitles';

  @override
  String get asrCancelling => 'Cancelling…';

  @override
  String get asrCancelled => 'Cancelled';

  @override
  String get asrSucceeded => 'Finished';

  @override
  String asrFailed(String reason) {
    return 'Failed: $reason';
  }

  @override
  String get asrAudioTrack => 'Track';

  @override
  String get asrAudioFormat => 'Format';

  @override
  String get asrAudioSize => 'Size';

  @override
  String get asrAudioReused => 'Using audio from a matching extraction';

  @override
  String get asrNoSpeech => 'No speech recognized in this range.';

  @override
  String get asrWholeResult => 'Whole episode';

  @override
  String asrPartialResult(String start, String end) {
    return 'Selected range: $start – $end';
  }

  @override
  String get asrSave => 'Save subtitle';

  @override
  String get asrExport => 'Export…';

  @override
  String get asrExported => 'Exported.';

  @override
  String get asrSaved => 'Saved. Look for “Recognized” in the subtitle list.';

  @override
  String get asrSavedPartial =>
      'Saved this range. Look for “Recognized” in the subtitle list.';

  @override
  String get asrSaveHint =>
      'Save before leaving to keep a new subtitle. Existing subtitles and playback stay the same.';

  @override
  String get asrTaskId => 'Task ID';

  @override
  String get asrBackendLabel => 'Backend';

  @override
  String get asrModel => 'Model';

  @override
  String get asrEngine => 'Engine';

  @override
  String get asrLanguage => 'Language (auto / zh / en …)';

  @override
  String get asrRemoteJob => 'Remote job';

  @override
  String get asrError => 'Error';

  @override
  String get asrContinue => 'Continue';

  @override
  String get asrWholeTitle => 'Process the full video?';

  @override
  String asrWholeBody(String duration, String size) {
    return 'Duration $duration, about $size of audio. This may take a while.';
  }

  @override
  String get asrUploadTitle => 'Upload audio to a recognition service?';

  @override
  String asrUploadBody(String host, String range, String insecure) {
    return 'Audio of $range will be uploaded to $host. $insecure';
  }

  @override
  String get asrUploadInsecure =>
      'This service uses HTTP, so your audio travels unencrypted.';

  @override
  String get asrUploadAllow => 'Allow upload';

  @override
  String get asrUploadAuthorized => 'uploads allowed';

  @override
  String get asrErrorNoAudio => 'This file has no audio track.';

  @override
  String get asrErrorDurationUnknown => 'Duration unknown.';

  @override
  String get asrErrorModelMissing => 'Model not installed.';

  @override
  String get asrErrorEngineUnavailable =>
      'On-device recognition is not supported in this version.';

  @override
  String get asrErrorUnreachable => 'Couldn’t reach the service.';

  @override
  String get asrErrorUnauthorized =>
      'The service couldn’t sign you in. Check your access token.';

  @override
  String get asrErrorUploadConsent =>
      'Upload to this service has not been authorized.';

  @override
  String get asrErrorTls => 'The service certificate could not be verified.';

  @override
  String get asrErrorRemoteStream => 'This source cannot be read locally yet.';

  @override
  String get asrErrorTrackChanged =>
      'The file changed. Choose the audio track again.';

  @override
  String get asrSettingsTitle => 'Speech recognition';

  @override
  String get asrModelFooter =>
      'Download a model to use it. OpenPlayX checks the file first.';

  @override
  String get asrModelDownload => 'Download';

  @override
  String asrModelDownloading(String done, String total) {
    return 'Downloading $done / $total';
  }

  @override
  String get asrModelDownloadFailed =>
      'Download failed or the file did not verify.';

  @override
  String get asrModelImport => 'Import model file…';

  @override
  String get asrModelImportRejected =>
      'The model file’s size or checksum does not match.';

  @override
  String get asrModelInstalled => 'Installed';

  @override
  String get asrModelInUse => 'Installed · in use';

  @override
  String get asrModelNotInstalled => 'Not installed';

  @override
  String get asrModelUse => 'Use';

  @override
  String get asrModelRemove => 'Remove';

  @override
  String get asrServicesTitle => 'Recognition services';

  @override
  String get asrAddService => 'Add HTTP service';

  @override
  String get asrEditService => 'Edit service';

  @override
  String get asrRemoveService => 'Remove';

  @override
  String get asrServicePrivacy =>
      'Uploads audio with your permission; excludes video links and NAS credentials.';

  @override
  String get asrServiceName => 'Name';

  @override
  String get asrServiceUrl => 'Service URL';

  @override
  String get asrServiceToken => 'Access token';

  @override
  String get asrServiceUrlInvalid =>
      'Enter an https:// URL without credentials (http:// only when allowed below).';

  @override
  String get asrServiceInvalid => 'Check the model and language.';

  @override
  String get asrAllowHttp => 'Allow plain HTTP (LAN only)';

  @override
  String get asrAllowHttpHint =>
      'Audio would travel unencrypted. HTTPS certificate checks are never disabled.';

  @override
  String get asrInstallModel => 'Install or choose a model';

  @override
  String get asrRecheck => 'Check again';

  @override
  String asrTranscribeBlocked(String reason) {
    return 'Recognition unavailable: $reason';
  }

  @override
  String get embeddedSubtitles => 'Embedded subtitles';

  @override
  String get externalSubtitles => 'External subtitles';

  @override
  String get recognizedSubtitles => 'Recognized subtitles';

  @override
  String get recognizedSubtitleBadge => 'Recognized';

  @override
  String recognizedSubtitleTitle(String time) {
    return 'Saved $time';
  }

  @override
  String recognizedSubtitlePartial(String start, String end) {
    return 'Partial $start–$end';
  }

  @override
  String get recognizedSubtitleFull => 'Whole episode';

  @override
  String get addSourceConnection => 'Add connection';

  @override
  String get sourcesDescription => 'Connect a server, cloud drive, or folder.';

  @override
  String sourceActions(String name) {
    return 'Actions for $name';
  }

  @override
  String get browseSourceFiles => 'Browse files';

  @override
  String get sourceAwaitingVerification => 'Awaiting verification';

  @override
  String sourceFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file sources',
      one: '1 file source',
    );
    return '$_temp0';
  }

  @override
  String get sourceRootFolder => 'Root folder';

  @override
  String get rescanFileSource => 'Rescan';

  @override
  String plAbASet(String time) {
    return 'A set at $time';
  }

  @override
  String get plAbClear => 'Clear A-B loop';

  @override
  String get plAbCleared => 'A-B loop cleared';

  @override
  String get plAbLoop => 'A-B loop';

  @override
  String plAbLooping(String a, String b) {
    return 'Looping $a – $b';
  }

  @override
  String get plAbSetA => 'Set point A';

  @override
  String get plAbSetB => 'Set point B';

  @override
  String get plAdvancedTools => 'Advanced tools row';

  @override
  String get plAspectDefault => 'Default';

  @override
  String get plAspectRatio => 'Aspect ratio';

  @override
  String get plAudioDelay => 'Audio delay';

  @override
  String plBoosting(String speed) {
    return '$speed fast forward · release to restore';
  }

  @override
  String get plDelayHint =>
      'Positive values play audio or show subtitles later.';

  @override
  String get plExitFullscreen => 'Exit full screen';

  @override
  String get plFaster => 'Faster';

  @override
  String get plFitBest => 'Best fit';

  @override
  String get plFitFill => 'Fill';

  @override
  String get plFitMode => 'Picture size';

  @override
  String get plFitOriginal => 'Original size';

  @override
  String get plFullscreen => 'Full screen';

  @override
  String get plGo => 'Go';

  @override
  String get plInfo => 'Info';

  @override
  String get plInfoDuration => 'Duration';

  @override
  String get plInfoResolution => 'Resolution';

  @override
  String get plInfoTitle => 'Title';

  @override
  String get plJumpBackMedium => 'Back 1 minute';

  @override
  String get plJumpExtraShort => 'Jump 3 seconds';

  @override
  String get plJumpForwardMedium => 'Forward 1 minute';

  @override
  String get plJumpLong => 'Jump 5 minutes';

  @override
  String plJumpSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get plJumpToTime => 'Jump to time';

  @override
  String get plJumpToTimeInvalid => 'Enter a time like 1:23:45 or 12:30.';

  @override
  String get plLoadSubtitle => 'Load subtitle file…';

  @override
  String get plLockShort => 'Lock';

  @override
  String get plMediaInfo => 'Media info';

  @override
  String get plMenuAudio => 'Audio';

  @override
  String get plMenuPlayback => 'Playback';

  @override
  String get plMenuSubtitle => 'Subtitles';

  @override
  String get plMenuVideo => 'Video';

  @override
  String get plMenuView => 'View';

  @override
  String get plMute => 'Mute';

  @override
  String get plMuted => 'Muted';

  @override
  String get plNextAudioTrack => 'Next audio track';

  @override
  String get plNextSubtitle => 'Next subtitle';

  @override
  String get plNormalSpeed => 'Normal speed';

  @override
  String get plOrientationShort => 'Rotate';

  @override
  String get plPicture => 'Picture';

  @override
  String get plPictureAndSound => 'Picture & sound';

  @override
  String get plInvertColors => 'Invert colors';

  @override
  String get plInvertColorsOn => 'On';

  @override
  String get plInvertColorsOff => 'Off';

  @override
  String get plInvertColorsUnavailable => 'Unavailable';

  @override
  String get plInvertColorsFailed => 'Could not change video color inversion.';

  @override
  String get plRepeatMode => 'Repeat';

  @override
  String get plRepeatOff => 'No repeat';

  @override
  String get plRepeatOne => 'Repeat this item';

  @override
  String get plReset => 'Reset';

  @override
  String get plSettingsAndEffects => 'Settings & effects';

  @override
  String get plShortcuts => 'Keyboard shortcuts';

  @override
  String plShortcutJump(String time) {
    return 'Jump $time';
  }

  @override
  String get plSpeedFine => 'Speed, fine steps';

  @override
  String get plPreviousSubtitle => 'Previous subtitle';

  @override
  String get plShortcutFocus => 'Next control';

  @override
  String get plShortcutClose => 'Close or go back one level';

  @override
  String get plShortcutTimeline => 'Timeline (Tab to it first)';

  @override
  String get plShortcutPreview => 'Preview a position';

  @override
  String get plShortcutEnds => 'Preview the start / end';

  @override
  String get plShortcutCommit => 'Go to the preview';

  @override
  String get plShortcutDiscard => 'Discard the preview';

  @override
  String get plShowPosition => 'Show position';

  @override
  String get plSleepEndOfItem => 'End of item';

  @override
  String get plSleepFinished => 'Sleep timer paused playback';

  @override
  String plSleepMinutes(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get plSleepOff => 'Off';

  @override
  String get plSleepShort => 'Sleep';

  @override
  String get plSleepTimer => 'Sleep timer';

  @override
  String get plSlideToUnlock => 'Slide right to unlock';

  @override
  String get plSlower => 'Slower';

  @override
  String get plSnapshot => 'Snapshot';

  @override
  String get plSnapshotFailed => 'Could not save the snapshot';

  @override
  String plSnapshotSaved(String path) {
    return 'Snapshot saved: $path';
  }

  @override
  String get plSnapshotSavedToPhotos => 'Snapshot saved to your photos';

  @override
  String get plSnapshotPhotosDenied =>
      'OpenPlayX is not allowed to add photos. Allow it in system settings, then try again.';

  @override
  String get plSpeedShort => 'Speed';

  @override
  String get plStatistics => 'Statistics';

  @override
  String get plStatsAudio => 'Audio played / lost';

  @override
  String get plStatsDemux => 'Demux bitrate';

  @override
  String get plStatsDecoding => 'Video decoding';

  @override
  String get plDecodingHardware => 'Hardware';

  @override
  String get plDecodingSoftware => 'Software';

  @override
  String get plDecodingUnknown => 'Unknown';

  @override
  String get plStatsFrames => 'Frames shown / lost';

  @override
  String get plStatsInput => 'Input bitrate';

  @override
  String get plStatsOverlay => 'Statistics overlay';

  @override
  String get plStatsRead => 'Read speed';

  @override
  String get plStop => 'Stop';

  @override
  String get plSubtitleDelay => 'Subtitle delay';

  @override
  String get plSync => 'Sync';

  @override
  String get plTimeTooltip =>
      'Click: total/remaining · Double-click: jump to time';

  @override
  String get plToggleControls => 'Show/hide controls';

  @override
  String get plToggleSubtitles => 'Subtitles on/off';

  @override
  String get plTrackAudio => 'Audio';

  @override
  String get plTracks => 'Audio & subtitles';

  @override
  String get plTracksShort => 'Tracks';

  @override
  String get plTrackSubtitle => 'Subtitle';

  @override
  String get plTrackVideo => 'Video';

  @override
  String get plUnsupported => 'Not available for this player';

  @override
  String get plZoom => 'Zoom';

  @override
  String get plZoomOriginal => 'Original';

  @override
  String get plMenuPlaybackControl => 'Playback controls';

  @override
  String plBoostingShort(String speed) {
    return '$speed fast forward';
  }

  @override
  String get plSeekWaiting => 'Seeking…';

  @override
  String get plSeekBuffering => 'Buffering…';

  @override
  String get plSeekFailed => 'Seek failed';

  @override
  String get plSeekTimedOut => 'Seek timed out';

  @override
  String get plTooSlow =>
      'This video is too demanding for this device to play smoothly. Try a version with a lower bit rate or a more powerful device.';

  @override
  String plTooSlowSwitch(String quality) {
    return 'Switch to $quality';
  }

  @override
  String get plTooSlowSwitchLighter => 'Switch to a lower bit rate';

  @override
  String get plLayerNotice =>
      'This video has a Dolby Vision enhancement layer (FEL). This device is not combining it and is playing the base picture.';

  @override
  String get plLayerNoticeNever => 'Don\'t remind me';

  @override
  String get plLayerNoticeOff =>
      'Reminder turned off. You can turn it back on in Settings > Player.';

  @override
  String get plStatsLayer => 'Dolby Vision enhancement layer';

  @override
  String get plStatsLayerCombined => 'Combined';

  @override
  String get plStatsLayerMissing => 'Not combined';

  @override
  String get plPrefLayerNotice => 'Dolby Vision enhancement layer reminder';

  @override
  String get plPrefLayerNoticeHint =>
      'Tells you once per video when its enhancement layer (FEL) is not combined.';

  @override
  String get plTooSlowDismiss => 'Got it';

  @override
  String get plTooSlowFailed => 'Could not switch versions';

  @override
  String plSeekDone(String time) {
    return 'Moved to $time';
  }

  @override
  String get plPreciseSeek => 'Precise seek';

  @override
  String get plSeekReleaseToCancel => 'Release to cancel';

  @override
  String get plSeekOrigin => 'Original position';

  @override
  String get plAtStart => 'Already at the start';

  @override
  String get plAtEnd => 'Already at the end';

  @override
  String get plSwipeUpToLock => 'Swipe up to lock';

  @override
  String plSpeedLocked(String speed) {
    return 'Speed locked at $speed';
  }

  @override
  String get plExternalSubtitleShort => '+ External';

  @override
  String get listSeparator => ', ';

  @override
  String get remoteAccess => 'Remote access';

  @override
  String get remoteHomeAndRoutes => 'Home and connection routes';

  @override
  String get remoteImportTitle => 'Import remote configuration';

  @override
  String get remoteImportFooter =>
      'Paste the App configuration exported by Relay. It takes effect right after import.';

  @override
  String get remoteImportPlaceholder => 'App configuration JSON';

  @override
  String get remoteImport => 'Import';

  @override
  String get remoteImporting => 'Importing…';

  @override
  String get remoteImported => 'Imported and applied.';

  @override
  String get remoteClearConfirmTitle => 'Clear remote configuration?';

  @override
  String get remoteClearConfirmMessage =>
      'Removes the remote configuration and credentials from this device. Import again to restore remote access.';

  @override
  String get remoteClear => 'Clear';

  @override
  String get remoteClearing => 'Clearing…';

  @override
  String get remoteCleared => 'Remote configuration cleared.';

  @override
  String get remoteNotImported => 'Not imported yet';

  @override
  String get remoteNotImportedHint =>
      'Tap “Import” to add a remote configuration.';

  @override
  String get remoteServerName => 'Server name';

  @override
  String get remoteCredentials => 'Credentials';

  @override
  String get remoteCredentialsSecure => 'Saved in system secure storage';

  @override
  String get remoteProxyUnused => 'Not used by any source';

  @override
  String remoteProxyUsedBy(String sources) {
    return 'Sources: $sources';
  }

  @override
  String remoteProxyPort(int port) {
    return 'Port $port';
  }

  @override
  String get remoteConnectionDetails => 'Connection details';

  @override
  String get remoteRelayServer => 'Relay server';

  @override
  String get remoteRelayFooter =>
      'The whole App shares this connection. Credentials are kept in system secure storage.';

  @override
  String get remoteAvailableServices => 'Available services';

  @override
  String get remoteAvailableServicesFooter =>
      'Services are provided by the current Space. Choose one under Edit media source → Home remote access.';

  @override
  String get remoteNeedsAttention => 'Needs attention';

  @override
  String get remoteSourceProxyMissing =>
      'This service isn’t available remotely in this Space.';

  @override
  String get statusConfigured => 'Configured';

  @override
  String get statusNotConfigured => 'Not configured';

  @override
  String get statusAvailable => 'Available';

  @override
  String get statusUnavailable => 'Unavailable';

  @override
  String get plgGroupModel => 'Models';

  @override
  String get plgGroupExternal => 'External capabilities';

  @override
  String get plgGroupBuiltIn => 'Built-in capabilities';

  @override
  String get plgGroupModelDescription => 'Configure the model the agent uses';

  @override
  String get plgGroupExternalDescription =>
      'Self-hosted or cloud services you add';

  @override
  String get plgGroupBuiltInDescription =>
      'Ships with the App, all open by default';

  @override
  String plgCount(int count) {
    return '$count';
  }

  @override
  String extToolCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tools',
      one: '1 tool',
    );
    return '$_temp0';
  }

  @override
  String plgInstanceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count connections',
      one: '1 connection',
    );
    return '$_temp0';
  }

  @override
  String get plgExternalHint =>
      'Enter an address and token to detect and set up a service automatically';

  @override
  String get plgExternalEmpty => 'No external services yet';

  @override
  String get extConfigureTitle => 'Set up external capability';

  @override
  String plgBuiltInHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count built-in capabilities',
      one: '1 built-in capability',
    );
    return '$_temp0. Built-in support means this app provides the capability; remote sources still need connection verification.';
  }

  @override
  String plgShowUnconfigured(int count) {
    return 'Show $count not configured';
  }

  @override
  String get plgHideUnconfigured => 'Hide not configured';

  @override
  String get plgNoneConfigured => 'Nothing configured yet';

  @override
  String plgGroupEmpty(String group) {
    return 'No $group yet';
  }

  @override
  String get plgNoAssistant => 'This build does not include the AI assistant';

  @override
  String get plgSelectForDetail => 'Select an item to see details';

  @override
  String get plgDeviceUnsupported => 'Not supported on this device';

  @override
  String get plgTemporarilyUnavailable => 'Temporarily unavailable';

  @override
  String get plgDisabled => 'Plugin disabled';

  @override
  String plgDisableConfirmTitle(String name) {
    return 'Disable “$name”?';
  }

  @override
  String get plgImpactIntro =>
      'New calls are blocked right away. Instance settings, generated subtitles and history are kept.';

  @override
  String plgImpactPlaying(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count playing sessions continue until playback ends, then release their connections.',
      one: '1 playing session continues until playback ends, then releases its connection.',
    );
    return '$_temp0';
  }

  @override
  String plgImpactRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count running requests are released when they finish.',
      one: '1 running request is released when it finishes.',
    );
    return '$_temp0';
  }

  @override
  String plgImpactInstances(String instances) {
    return 'Affected instances: $instances.';
  }

  @override
  String get actionFailedRetry => 'Something went wrong. Please try again.';

  @override
  String get plgUnavailableReason => 'Why it\'s unavailable';

  @override
  String get plgSwitch => 'Plugin switch';

  @override
  String get plgSwitchOn => 'Accepting new calls';

  @override
  String get plgSwitchOff =>
      'New calls are blocked; instance settings are kept';

  @override
  String get plgLocation => 'Where it runs';

  @override
  String get plgLocationDevice => 'Runs on this device';

  @override
  String get plgLocationNetwork =>
      'The App connects from this device to the storage you configured';

  @override
  String get plgLocationSelfHosted =>
      'The App runs the adapter on this device; the work happens on the server you configured';

  @override
  String get plgLocationCloudApi =>
      'The App calls a cloud API from this device';

  @override
  String get plgDependencies => 'Dependencies';

  @override
  String plgDependency(String name, String status) {
    return '$name ($status)';
  }

  @override
  String get plgCapabilities => 'Capabilities';

  @override
  String get plgCapabilitiesFooter =>
      'Only methods this plugin actually implements are listed.';

  @override
  String plgInstancesTitle(int count) {
    return 'Connections ($count)';
  }

  @override
  String plgInstanceBusy(int playing, int running) {
    return 'In use: $playing playing · $running requests';
  }

  @override
  String get plgNoInstances => 'No connections';

  @override
  String get plgOpenSettings => 'Open settings';

  @override
  String get plgManageSources => 'Manage connections';

  @override
  String get plgRuntime => 'Status and diagnostics';

  @override
  String plgRevisions(String saved, String applied) {
    return 'Saved revision $saved · In effect $applied';
  }

  @override
  String get plgNotApplied => 'not yet';

  @override
  String get plgPendingApply =>
      'New settings pending; the old revision still serves calls in progress';

  @override
  String plgActivity(int playing, int running) {
    return 'Active playback $playing · Running requests $running';
  }

  @override
  String plgLastError(String code) {
    return 'Last error: $code';
  }

  @override
  String get plgRefreshStatus => 'Refresh status';

  @override
  String get plgCopyDiagnostics => 'Copy redacted diagnostics';

  @override
  String get plgCopyDiagnosticsHint => 'No addresses, accounts, paths or keys';

  @override
  String get plgDiagnosticsCopied => 'Diagnostics copied';

  @override
  String get extConnectionOk => 'Connection OK';

  @override
  String extRemoveConfirmTitle(String name) {
    return 'Remove “$name”?';
  }

  @override
  String get extRemoveConfirmMessage =>
      'This removes the address and token from the app. Server data stays as it is.';

  @override
  String get extNeedsRecheck => 'Refresh tools to use this';

  @override
  String extToolAiUnavailable(String problem) {
    return 'Not available to AI: $problem';
  }

  @override
  String get extToolNeedsConfirm => 'Asks for your confirmation first';

  @override
  String get extAiServiceUnavailable =>
      'The service is unavailable, so AI can\'t call it right now';

  @override
  String get extAiNeedsRecheck =>
      'Select “Refresh tools” to load the tool details.';

  @override
  String extAiSummary(int usable, int total) {
    return 'AI can use $usable of $total tools. You’ll confirm any changes first.';
  }

  @override
  String get extRemoved => 'This external capability was removed';

  @override
  String extVersion(String version) {
    return 'Version $version';
  }

  @override
  String get extAiCalls => 'AI calls';

  @override
  String extToolsTitle(int count) {
    return 'Tools ($count)';
  }

  @override
  String get extNoTools => 'No tools';

  @override
  String get extRecheck => 'Refresh tools';

  @override
  String get extCheckAccess => 'Check service access';

  @override
  String get extConnecting => 'Connecting and detecting…';

  @override
  String extAdded(String name) {
    return 'Added “$name”';
  }

  @override
  String get extConfigureFooter =>
      'Enter the service address and token. The app uses MCP to find the service’s tools.';

  @override
  String get extOfficialProviders => 'Official providers';

  @override
  String get extOfficialTvmaze =>
      'Search TV shows and upcoming episodes. Queries go directly to TVmaze.';

  @override
  String get extOfficialAnilist =>
      'Search public anime information. Queries go directly to AniList.';

  @override
  String get extOfficialTavily =>
      'Search the web with your own Tavily key and quota.';

  @override
  String get extOfficialEnable => 'Enable';

  @override
  String get extOfficialConnectTavily => 'Connect Tavily';

  @override
  String get extOfficialGetKey => 'Get an API key';

  @override
  String get extOfficialKey => 'Tavily API key';

  @override
  String get extOfficialKeyNotice =>
      'OpenPlayX keeps the API key only for the current app session. Enter it again after quitting the app. Verification runs one Tavily search and may use your account credits.';

  @override
  String get tavilyGetKeyStep => '1. Get a Tavily API key';

  @override
  String get tavilyGetKeyStepHint =>
      'Sign in to the Tavily dashboard and copy your API key.';

  @override
  String get tavilyConnectStep => '2. Paste the key and connect';

  @override
  String get tavilyConnectStepHint =>
      'Paste the key into the field above, then select Verify and connect.';

  @override
  String get extOfficialVerify => 'Verify and connect';

  @override
  String get extOfficialQuota =>
      'The service has reached its request limit or quota. Try again later.';

  @override
  String get extOfficialUpdateKey => 'Update API key';

  @override
  String get extOfficialEnableTvmaze => 'Enable TVmaze';

  @override
  String get extOfficialEnableAnilist => 'Enable AniList';

  @override
  String get extOfficialSearchTvmaze => 'Search TVmaze';

  @override
  String get extOfficialSearchAnilist => 'Search AniList';

  @override
  String get extOfficialSearchTavily => 'Search Tavily';

  @override
  String get extPresets => 'Included with OpenPlayX';

  @override
  String get extPresetHint => 'Tap to add. No address or token needed.';

  @override
  String get extServiceAddress => 'Service address';

  @override
  String get extAccessToken => 'Access token';

  @override
  String get extNameOptional => 'Name (optional)';

  @override
  String get extDetected => 'Detected';

  @override
  String get extTools => 'Tools';

  @override
  String get extConnect => 'Connect and detect';

  @override
  String get scanStatusPending => 'Not scanned';

  @override
  String get scanStatusScanning => 'Scanning';

  @override
  String get scanStatusDone => 'Scan complete';

  @override
  String get scanStatusFailed => 'Scan failed';

  @override
  String get scanStatusInterrupted => 'Scan interrupted';

  @override
  String get scanRescanHint => 'Please scan again';

  @override
  String get libraryDbTooNew =>
      'The library was created by a newer version. Please update the App.';

  @override
  String get errConfigUnknownFields =>
      'The configuration contains unknown fields; the original must be kept.';

  @override
  String get errRemoteKinds =>
      'Remote access supports Jellyfin, Emby, Plex, SMB, WebDAV and SFTP.';

  @override
  String get errRemoteProtocolMismatch =>
      'The remote service protocol does not match; SMB currently supports remote-only mode.';

  @override
  String get errConfigVersionNoOverwrite =>
      'Incompatible configuration version; it cannot be overwritten.';

  @override
  String get errAddressRequired => 'Please enter an address.';

  @override
  String get errTimeoutConcurrency =>
      'Request timeout must be 1–120 seconds and concurrency 1–8.';

  @override
  String get errScopeCount =>
      'Set at least one access scope; at most 100 scopes and 100 exclusions.';

  @override
  String get errScopeRelative =>
      'Scopes and exclusions must be relative paths inside the root; .. and absolute paths are not allowed.';

  @override
  String get errBrowseModeUnsupported =>
      'This plugin does not support that browsing mode.';

  @override
  String get errNoSearchIndex =>
      'This plugin does not provide search or background indexing yet.';

  @override
  String get errLibraryNoDirPolicy =>
      'Library sources do not support folder policies yet.';

  @override
  String get errChooseLocalFolder => 'Please choose a local folder.';

  @override
  String get errAddressRelativeSegments =>
      'The address cannot contain relative path segments.';

  @override
  String get errInvalidServerAddress =>
      'Enter a valid server address; put credentials in their own fields.';

  @override
  String get errSmbAddressFormat =>
      'SMB uses the standard port 445: smb://host/share/optional-folder.';

  @override
  String errUserIdRequired(String kind) {
    return 'Please enter the $kind user ID.';
  }

  @override
  String get errSftpUsernameRequired => 'Please enter the SFTP username.';

  @override
  String get errServerAddressRequired => 'Please enter the server address.';

  @override
  String get errInvalidHost => 'Enter a valid IP, host name or server address.';

  @override
  String get errPortRange => 'Port must be 1–65535.';

  @override
  String get errSmbPort =>
      'Only standard SMB port 445 is supported. Use an address without a custom port, e.g. 192.168.1.10 or smb://192.168.1.10/Movies.';

  @override
  String get errPathDots => 'The path cannot contain “.” or “..”.';

  @override
  String get errSignInFailed =>
      'Sign-in failed. Check the account and password, or authorize again.';

  @override
  String get errAddressRedirected =>
      'The address redirects. Enter the server\'s actual entry point.';

  @override
  String get errCannotConnectService =>
      'Cannot connect to the service. Check the address and network.';

  @override
  String get errConnectTimeout => 'Connection timed out. Please try again.';

  @override
  String errKindUsernameRequired(String kind) {
    return 'Please enter the $kind username.';
  }

  @override
  String get errNoValidSignIn =>
      'The server did not return a valid sign-in result.';

  @override
  String get errPlexSessionExpired =>
      'Your sign-in expired. Please sign in to Plex again.';

  @override
  String get errPlexServerUnreachable =>
      'Cannot connect to this Plex server. Make sure it is online.';

  @override
  String errDlnaHttp(int status) {
    return 'DLNA device request failed (HTTP $status).';
  }

  @override
  String get errDlnaForeignHost =>
      'The DLNA device returned an address on another host.';

  @override
  String get errDlnaNotMediaServer =>
      'This device is not a media server (no content directory service).';

  @override
  String get errChooseFolder => 'Please choose a folder.';

  @override
  String get untitled => 'Untitled';

  @override
  String get errChooseVideoOrAudio => 'Please choose a video or audio item.';

  @override
  String get errNoPlayableAddress => 'This item has no playable address.';

  @override
  String get plexPartMedia => 'Media';

  @override
  String get errPathOutsideRoot => 'The path is outside the configured root.';

  @override
  String get errOutsideScope =>
      'This folder is outside the area this connection can access.';

  @override
  String get errAttachmentTooLarge => 'Attachment too large';

  @override
  String errServiceAccessDenied(String service, int status) {
    return '$service denied access (HTTP $status). Check the username and password.';
  }

  @override
  String get errFileNotFound => 'The file or folder does not exist.';

  @override
  String errServiceRequestFailed(String service, int status) {
    return '$service request failed (HTTP $status).';
  }

  @override
  String get errFtpRefused => 'The FTP server refused the connection.';

  @override
  String get errFtpLogin =>
      'FTP sign-in failed. Check the username and password.';

  @override
  String get errFtpNoBinary =>
      'The FTP server does not support binary transfers.';

  @override
  String get errPathChars => 'The path contains unsupported characters.';

  @override
  String get errFtpNoPassive => 'The FTP server does not support passive mode.';

  @override
  String get errFolderNotFoundOrDenied =>
      'The folder does not exist or you lack access.';

  @override
  String get errFtpList => 'FTP could not list the folder.';

  @override
  String get errFtpNoResume =>
      'The FTP server does not support resuming, so seeking is unavailable.';

  @override
  String get errFtpRead => 'Cannot read this FTP file.';

  @override
  String get errFtpNoSize =>
      'The FTP server did not report the file size, so the file cannot be played.';

  @override
  String get errSftpLogin =>
      'SFTP sign-in failed. Check the username and password.';

  @override
  String get errSftpDisabled => 'SFTP is not enabled on the server.';

  @override
  String get errPathDenied => 'No permission to access this path.';

  @override
  String get errSftpRequest => 'SFTP request failed.';

  @override
  String get errSftpConnect => 'SFTP connection failed.';

  @override
  String get errSftpPlay => 'Cannot play this SFTP file.';

  @override
  String get errChooseFile => 'Please choose a file.';

  @override
  String get errConnectionClosed => 'The connection is closed.';

  @override
  String get errUnsafeResourceUrl =>
      'The media service returned an unsafe resource address.';

  @override
  String errMediaServerHttp(int status) {
    return 'Media service request failed (HTTP $status). Check the address and credentials.';
  }

  @override
  String get errServerArtworkUnavailable => 'Server artwork is unavailable';

  @override
  String get errImageTooLarge => 'Image too large';

  @override
  String get errNoPlayableVersion => 'This media has no playable version.';

  @override
  String get errReselectVersion =>
      'Go back to the library and choose a version again.';

  @override
  String get errServerIdentityMismatch => 'Server item identity does not match';

  @override
  String plexPartLabel(int index, String container) {
    return 'File $index · $container';
  }

  @override
  String get errNoPlayableFile => 'This media has no playable file.';

  @override
  String get errMultiPartUnsupported =>
      'This media has multiple versions or parts, which cannot be played directly yet.';

  @override
  String get errMetadataNotThisServer =>
      'The metadata query does not belong to this server instance';

  @override
  String get errArtworkNotThisServer =>
      'The artwork does not belong to this server instance';

  @override
  String get srcFieldFolder => 'Folder';

  @override
  String get srcFieldWorkgroup => 'Workgroup (optional)';

  @override
  String get srcFieldRegion => 'Region (optional)';

  @override
  String srcFieldRequired(String field) {
    return 'Please enter $field.';
  }

  @override
  String get errResourceNotThisSource =>
      'The resource does not belong to this media source.';

  @override
  String get errOutsideAuthorizedFolder =>
      'The file is outside the authorized folder.';

  @override
  String get errOutsideSmbShare =>
      'The path is outside the configured SMB share.';

  @override
  String get errSmbListShares =>
      'Cannot read the share list. Enter the shared folder path under “Advanced” and try again.';

  @override
  String get errSmbPlay => 'Cannot play this SMB file.';

  @override
  String get errAttachmentNotFound => 'Attachment not found';

  @override
  String get errInvalidFileName => 'Invalid file name.';

  @override
  String get errUnknownWriteShare =>
      'Cannot determine which share to write to.';

  @override
  String get errOpenPlayXFolderBlocked =>
      'A file with the same name exists in the share, so the OpenPlayX folder cannot be created.';

  @override
  String get errTooManySameName =>
      'Too many files with the same name. Tidy up the OpenPlayX folder first.';

  @override
  String get errTempNameConflict =>
      'Temporary file name conflict. Please try again.';

  @override
  String get errUploadIncomplete =>
      'The upload was incomplete; the temporary file was discarded.';

  @override
  String get errSmbWrite =>
      'Writing to SMB failed. Make sure the account can write to this share.';

  @override
  String get errAttachmentTypeOrLimit =>
      'Unsupported attachment type or read limit';

  @override
  String get errSourceMissing =>
      'The media source does not exist or its configuration is incompatible.';

  @override
  String get errSourceKindChange =>
      'The source type cannot be changed while editing.';

  @override
  String get errTokenRequired => 'Please enter the access token.';

  @override
  String get srcStatusDisabled => 'Disabled';

  @override
  String get srcStatusReady => 'Ready';

  @override
  String get srcStatusFailed => 'Connection failed';

  @override
  String get srcStatusInitialized => 'Ready to test connection';

  @override
  String get srcStatusSaved => 'Saved · Not yet verified';

  @override
  String get errArtworkCacheLimit => 'Unsupported image cache limit.';

  @override
  String get errExtensions =>
      'File extensions may contain only letters, digits, - and +, up to 256.';

  @override
  String get errSourceDisabled =>
      'The media source is disabled; its configuration is kept.';

  @override
  String get errPluginDisabled =>
      'This plugin is disabled; instance settings are kept.';

  @override
  String get errTokenExpired =>
      'The token has expired. Please update the credentials.';

  @override
  String get errReselectLocalFolder =>
      'Choose the local folder again to restore access.';

  @override
  String get errCredentialsUnavailable =>
      'Credentials are unavailable. Sign in again or update them.';

  @override
  String get errInstanceChanged =>
      'The instance settings changed. Please try again.';

  @override
  String get errRequestTimedOut => 'The request timed out.';

  @override
  String get errSourceUnreachable =>
      'Cannot reach the media source. Check the address, permissions and credentials.';

  @override
  String get errSourceBusy =>
      'The media source is busy or has too many requests. Try again shortly.';

  @override
  String get errCloudQuota =>
      'The cloud drive\'s download or access quota is used up. Try again in a few hours or tomorrow.';

  @override
  String get errInvalidPaging => 'Invalid paging parameters.';

  @override
  String get errInvalidSearchPaging => 'Invalid search or paging';

  @override
  String get errSearchUnsupported => 'This source does not support search';

  @override
  String get errMetadataUnsupported =>
      'This source does not support metadata lookup';

  @override
  String get errAttachmentsUnsupported =>
      'This source does not support reading attachments';

  @override
  String get errWriteUnsupported => 'This source does not support writing.';

  @override
  String get errWriteTimeout =>
      'Writing timed out. Temporary files starting with .openplayx- may remain on the server.';

  @override
  String get errSourceProxyMissing =>
      'This remote service is unavailable in the current Space. Check the service and refresh in Settings → Remote access.';

  @override
  String get errReloadBeforeTest => 'Reload the configuration before testing.';

  @override
  String get errTestTimeout => 'Connection test timed out.';

  @override
  String get errTestFailed =>
      'Connection test failed. Check the address, permissions and credentials.';

  @override
  String get errManualScanDisabled =>
      'Manual file scanning is not enabled for this source.';

  @override
  String get errScanLimit => 'The scan limit must be 1–5000.';

  @override
  String get errScanPageLimit =>
      'The scan reached the limit of 1000 folder pages. Narrow the access scope.';

  @override
  String get errScanConfigChanged =>
      'Source settings changed during the scan. Scan again.';

  @override
  String get errTooManyQueued =>
      'Too many queued requests for this source. Try again later.';

  @override
  String get credNotRequired => 'No account credentials needed';

  @override
  String get credMissing => 'Credentials missing';

  @override
  String get credConfigured => 'Credentials saved · Not yet verified';

  @override
  String get credExpiring => 'Token expires within 7 days';

  @override
  String get credExpired => 'Token expired';

  @override
  String get credRejected => 'Authentication failed · Update credentials';

  @override
  String get credVerified => 'Connection verified';

  @override
  String get errConfigDbTooNew =>
      'The local configuration database is from a newer version. Please update the App.';

  @override
  String get errConfigVersionKept =>
      'Incompatible configuration version; the original data is kept.';

  @override
  String get errInstanceMetaMismatch =>
      'The instance configuration does not match its metadata.';

  @override
  String get errInstanceQuarantined =>
      'The instance configuration is incompatible or damaged; it was isolated and the original data kept.';

  @override
  String get errInstanceNoOverwrite =>
      'An instance configuration with an incompatible version cannot be overwritten.';

  @override
  String get errConfigChangedElsewhereEdit =>
      'The configuration was changed in another window. Reload before editing.';

  @override
  String get errConfigChangedDelete =>
      'The configuration was updated. Reload before deleting.';

  @override
  String get errDefaultInstanceChanged =>
      'The default source setting was updated. Please reload.';

  @override
  String get errSettingsChangedElsewhere =>
      'Settings were changed in another window. Please reload.';

  @override
  String get pickerVideoAudio => 'Video and audio';

  @override
  String get pickerAllFiles => 'All files';

  @override
  String get errSeriesIdentityConflict =>
      'The series or season identity conflicts';

  @override
  String get errInfoChangedReload =>
      'The information changed. Reload and try again';

  @override
  String get errWorkIdConflict =>
      'Work ID conflict; manual confirmation needed';

  @override
  String get errInvalidFieldValue => 'Invalid field value';

  @override
  String get errPosterNotThisWork => 'The poster does not belong to this work';

  @override
  String get errRemoteConfigVersion =>
      'The remote access configuration has an incompatible version or unknown fields.';

  @override
  String get errRemoteOutboundCredential =>
      'Include both the “outbound” setting and its credentials.';

  @override
  String get errRemoteUuidPlacement =>
      'The UUID may only be stored in the credential.';

  @override
  String get errRemoteCredentialInvalid => 'Invalid remote credential.';

  @override
  String get errRemoteProxiesInvalid =>
      'Proxy names must be non-empty and unique, and remotePort must be a valid port.';

  @override
  String get errRemotePolicyUnsupported =>
      'The remote connection policy is not supported.';

  @override
  String get errRemoteLanNeedsHttps =>
      'Automatic LAN access needs an HTTPS endpoint and a paired certificate SHA-256.';

  @override
  String get errRemoteUnknownField => 'Unknown remote access field.';

  @override
  String get errRemoteChooseProxy =>
      'Choose the proxy to use for remote access.';

  @override
  String get errRemoteEndpoint =>
      'Remote access needs a valid HTTP(S) or SMB service endpoint.';

  @override
  String get errRemoteProxyRef =>
      'Check the proxy name, remotePort, and credential reference.';

  @override
  String get errRemoteProxyHost =>
      'Invalid proxy host or configuration length.';

  @override
  String get errRemoteTlsName => 'Invalid proxy TLS server name.';

  @override
  String get errRemoteNeedsVless =>
      'Pairing needs a VLESS TLS/REALITY outbound with certificate verification on.';

  @override
  String get errRemoteCaPrivateKey =>
      'The CA configuration cannot contain a private key.';

  @override
  String get errRemoteRealityPublic =>
      'The REALITY client stores only public parameters.';

  @override
  String get errRemoteAuthHeader =>
      'Transport auth headers cannot be written into the public route configuration.';

  @override
  String get errRemoteTlsField => 'Unsupported TLS configuration field.';

  @override
  String get errRemoteConfigTooLarge => 'The configuration is too large.';

  @override
  String get errRemoteInvalidJson =>
      'Invalid JSON. Paste the complete settings exported by Relay.';

  @override
  String get errRemoteAppConfigShape =>
      'The App configuration must be a JSON object with only “outbound” (object) and “proxies” (array).';

  @override
  String get errRemoteProxyShape =>
      'Each proxy must have only “name” (string) and “remotePort” (port).';

  @override
  String get errRemoteProxiesEmpty =>
      'Proxies cannot be empty and names must be unique.';

  @override
  String get errRemoteOutsideEndpoint =>
      'The request is outside the authorized service endpoint.';

  @override
  String get errRemoteRedirectElsewhere =>
      'This file cannot be played remotely: the server hands it over to another website. Play it on your home network.';

  @override
  String get errRemoteCertMismatch =>
      'The service certificate does not match the paired identity.';

  @override
  String get errRemoteOutsidePaired =>
      'The connection is outside the paired service.';

  @override
  String get errRemoteLanUnreachable =>
      'The LAN service is unreachable or failed identity verification.';

  @override
  String get errRemoteCellularBlocked =>
      'Remote access over cellular is disabled, or the current network cannot be determined.';

  @override
  String get errRemoteCellularUnknown =>
      'Cannot determine the cellular state, so the remote connection was blocked.';

  @override
  String get errRemoteNoCore =>
      'This build lacks the remote connection core. Install a build that includes sing-box.';

  @override
  String get errRemoteNativeConfigTooLarge =>
      'The remote connection configuration is too large.';

  @override
  String get errRemoteCoreStart =>
      'The remote core failed to start. Check the route configuration.';

  @override
  String get rtDisabled => 'Disabled';

  @override
  String get rtUnchecked => 'Not checked';

  @override
  String get rtStarting => 'Starting';

  @override
  String get rtBlocked => 'Needs attention';

  @override
  String get rtError => 'Error';

  @override
  String get rtDraining => 'Finishing up';

  @override
  String get healthLastOk => 'Last connection succeeded';

  @override
  String get healthLocal => 'This device';

  @override
  String get plgDraining =>
      'New calls blocked; waiting for playback or tasks to finish';

  @override
  String plgDependencyBlocked(String name) {
    return 'The dependency “$name” is disabled or unavailable';
  }

  @override
  String get plgNoInstanceAdded => 'No connection added yet';

  @override
  String get plgAllInstancesDisabled => 'All connections are disabled';

  @override
  String get plgInstanceFailing => 'A connection failed';

  @override
  String get plgSomeInstancesBlocked => 'Some connections need attention';

  @override
  String get plgNfoInstance => 'Adjacent file rules';

  @override
  String get plgNoTmdb => 'This build does not include TMDB settings';

  @override
  String get plgTmdbInstance => 'TMDB settings';

  @override
  String get plgTmdbNoToken => 'No access token configured';

  @override
  String get plgNoFfmpeg =>
      'This platform or build does not include FFmpeg media processing';

  @override
  String get plgFfmpegInstance => 'On-device processing';

  @override
  String get plgModelNotConfigured => 'No model or key configured';

  @override
  String get plgNoSources => 'This build does not include media sources';

  @override
  String get plgNoAsr => 'This build does not include speech recognition';

  @override
  String plgModelDetail(String model) {
    return 'Model $model';
  }

  @override
  String get plgLocalAsrUnavailable =>
      'The local recognition engine is unavailable';

  @override
  String get errTmdbTokenRequired => 'Configure a TMDB read access token';

  @override
  String get errQueryCancelled => 'The query was cancelled';

  @override
  String get errTmdbResponseTooLarge => 'The TMDB response is too large';

  @override
  String get errTmdbAuth => 'TMDB authentication failed. Update the token';

  @override
  String get errTmdbNotFound => 'The TMDB item does not exist';

  @override
  String get errTmdbRateLimited => 'Too many TMDB requests. Try again later.';

  @override
  String get errTmdbUnavailable => 'TMDB is temporarily unavailable';

  @override
  String get errTmdbRequestFailed => 'The TMDB request failed';

  @override
  String get errTmdbInvalidResponse => 'Invalid TMDB response format';

  @override
  String get errTmdbUnreachable => 'Cannot connect to TMDB. Check the network';

  @override
  String get errTmdbNoAttachments => 'TMDB does not read source attachments';

  @override
  String get errTmdbInvalidIds => 'Invalid TMDB ID or season/episode number';

  @override
  String get errIdentifySeriesFirst =>
      'Identify the series first, then choose the season and episode';

  @override
  String get errTmdbRefRequired => 'Details need a TMDB reference';

  @override
  String get errTmdbInvalidIdentity => 'Invalid TMDB item identity or title';

  @override
  String get errBangumiResponseTooLarge => 'Bangumi response is too large';

  @override
  String get errBangumiAuth => 'Bangumi access denied';

  @override
  String get errBangumiNotFound => 'Bangumi item not found';

  @override
  String get errBangumiRateLimited =>
      'Too many Bangumi requests. Please try again later.';

  @override
  String get errBangumiUnavailable => 'Bangumi is temporarily unavailable';

  @override
  String get errBangumiRequestFailed => 'Bangumi request failed';

  @override
  String get errBangumiInvalidResponse => 'Invalid Bangumi response format';

  @override
  String get errBangumiUnreachable =>
      'Cannot reach Bangumi. Check your network.';

  @override
  String get errBangumiNoAttachments =>
      'Bangumi does not read source attachments';

  @override
  String get errBangumiInvalidIds =>
      'Invalid Bangumi ID or season/episode number';

  @override
  String get errBangumiRefRequired => 'Details require a Bangumi reference';

  @override
  String get errBangumiInvalidIdentity =>
      'Invalid Bangumi item identity or title';

  @override
  String get errNfoRefRequired => 'NFO details need an attachment reference';

  @override
  String get errNfoParse => 'Could not parse the NFO';

  @override
  String get errNfoTooLarge => 'The NFO is larger than 1 MiB';

  @override
  String get errNfoDtd => 'DTD and entity declarations are not allowed in NFO';

  @override
  String get errNfoTooManyNodes => 'The NFO has too many nodes';

  @override
  String get errNfoTooDeep => 'The NFO is nested too deeply';

  @override
  String get errNfoType => 'Unsupported NFO item type';

  @override
  String get errNfoFieldTooLong => 'An NFO field is too long';

  @override
  String get errInvalidMetadataQuery => 'Invalid metadata query parameters';

  @override
  String get errMetadataQueryUnsupported =>
      'This metadata instance does not support that query';

  @override
  String get errMediaKindUnsupported =>
      'Metadata for this media type is not supported';

  @override
  String get errBackgroundIdentify => 'Background identification failed';

  @override
  String get errQueryStale => 'The query expired or was cancelled';

  @override
  String get errTmdbConfigChanged => 'The TMDB settings changed';

  @override
  String get errRequeryCandidates => 'Search for candidates again';

  @override
  String get errChooseEpisodeFirst =>
      'Choose a specific season and episode first';

  @override
  String get errCandidateNotThisQuery =>
      'The candidate does not belong to this query';

  @override
  String get errDetailIdentityMismatch => 'Detail identity does not match';

  @override
  String get errReloadCandidates => 'Reload the candidates';

  @override
  String get errInvalidLocalCandidate => 'Invalid local candidate';

  @override
  String get errChooseSeriesFirst => 'Choose a series first';

  @override
  String get errConfirmMatchFirst => 'Confirm the match first';

  @override
  String get errCatalogTooLarge =>
      'The catalog is too large. Narrow the metadata scope';

  @override
  String get errCursorStuck => 'The paging cursor did not advance';

  @override
  String get errEpisodeSeasonMissing => 'The episode\'s season does not exist';

  @override
  String get errSourceConfigChanged => 'The source configuration changed';

  @override
  String get errInvalidYear => 'Invalid year';

  @override
  String get catSourceBrowse => 'Browse folders';

  @override
  String get catSourceBrowseDesc => 'List this source\'s folders and files';

  @override
  String get catSourceResolve => 'Play';

  @override
  String get catSourceResolveDesc =>
      'Hand the selected item to the player, strictly bound to its instance';

  @override
  String get catSourceAttachments => 'Read attachments';

  @override
  String get catSourceAttachmentsDesc =>
      'Read small files such as NFO and external subtitles (size-limited)';

  @override
  String get catSearchMedia => 'Search media';

  @override
  String get catSearchMediaDesc => 'Search movies and shows on the server';

  @override
  String get catMetadataLookup => 'Metadata';

  @override
  String get catMetadataLookupDesc =>
      'Read metadata organized by the media server';

  @override
  String get catSourceWrite => 'Write new files';

  @override
  String get catSourceWriteDesc =>
      'Save clips made in the App and external downloads as new files in a source folder; never overwrites existing files and requires confirmation each time';

  @override
  String get catSummaryLocal => 'Folders on this device or mounted';

  @override
  String get catSummarySmb => 'Windows shares and NAS SMB shares';

  @override
  String get catSummaryWebdav => 'WebDAV cloud drives or NAS folders';

  @override
  String get catSummaryFtp => 'FTP server folders';

  @override
  String get catSummarySftp => 'Server folders over SSH';

  @override
  String get catSummaryS3 => 'S3-compatible object storage buckets';

  @override
  String get catSummaryPlex => 'Plex media server';

  @override
  String get catSummaryJellyfin => 'Jellyfin media server';

  @override
  String get catSummaryEmby => 'Emby media server';

  @override
  String get catSummaryDlna => 'DLNA media servers on the local network';

  @override
  String get catDataLocal => 'Reads only the folders you authorize.';

  @override
  String get catDataRemote =>
      'The App connects from this device to the server you configured; file and folder names appear in AI chats (only when AI use is allowed).';

  @override
  String get catNfoName => 'NFO metadata';

  @override
  String get catNfoSummary => 'Reads .nfo files stored beside your videos';

  @override
  String get catNfoToggle =>
      'Clear imported info in “Imported media info”. Automatic lookup has no separate switch.';

  @override
  String get catNfoCap => 'Local metadata';

  @override
  String get catNfoCapDesc =>
      'Matches movie details using NFO files in the same folder';

  @override
  String get catTmdbSummary =>
      'Look up movies and shows from The Movie Database';

  @override
  String get catTmdbToggle =>
      'Remove the access token to stop using TMDB. Automatic lookup has no separate switch.';

  @override
  String get catTmdbData =>
      'Lookups send the parsed title and year to TMDB, never file contents.';

  @override
  String get catTmdbCap => 'Look up metadata';

  @override
  String get catTmdbCapDesc =>
      'Search and match movies and shows; the App does the writing';

  @override
  String get catFfmpegName => 'FFmpeg media processing';

  @override
  String get catFfmpegSummary =>
      'Snapshots, probing, transcoding and audio extraction';

  @override
  String get catFfmpegData =>
      'Processes media on this device; output is kept in the app folder.';

  @override
  String get catProbe => 'Probe';

  @override
  String get catProbeDesc => 'Read duration, codecs and tracks';

  @override
  String get catTranscode => 'Transcode';

  @override
  String get catTranscodeDesc => 'Transcode to a new file with a preset';

  @override
  String get dvHdr10LossWarning =>
      'HDR10 export only. Dolby Vision metadata and the enhancement layer were removed; FEL detail is lost.';

  @override
  String get catDetectSkips => 'Detect intros and outros';

  @override
  String get catDetectSkipsDesc =>
      'Compare season audio locally and correct skip intervals';

  @override
  String get skipIntro => 'Skip intro';

  @override
  String get skipOutro => 'Skip outro';

  @override
  String get skipAdjust => 'Adjust skip interval';

  @override
  String get skipStartHere => 'Set start to current position';

  @override
  String get skipEndHere => 'Set end to current position';

  @override
  String get skipDismiss => 'Hide for this playback';

  @override
  String get catExtractSubtitle => 'Extract subtitles';

  @override
  String get catExtractSubtitleDesc =>
      'Export embedded text or bitmap subtitle tracks';

  @override
  String get catExtractAudio => 'Extract audio';

  @override
  String get catExtractAudioDesc =>
      'Export an audio track for recognition or saving';

  @override
  String get catSnapshot => 'Snapshot';

  @override
  String get catSnapshotDesc => 'Capture the frame at a given time';

  @override
  String get catAsrName => 'Speech recognition';

  @override
  String get catAsrSummary =>
      'Generate original-language subtitles and transcripts for videos';

  @override
  String get catAsrCapDesc =>
      'Generate original-language subtitles/transcripts; no translation';

  @override
  String get catLlmName => 'Chat model';

  @override
  String get catLlmSummary =>
      'Provides the large language model for the AI assistant';

  @override
  String get catLlmToggle =>
      'Configure or clear the model under “AI chat and voice input”; it never creates reasoning tools that call itself.';

  @override
  String get catLlmData =>
      'Chat content, page summaries and tool results are sent to the configured model service, which may cost money.';

  @override
  String get catLlmCap => 'Chat reasoning';

  @override
  String get catLlmCapDesc =>
      'Generate replies and tool calls for the AI assistant';

  @override
  String get catCategorySource => 'Media sources';

  @override
  String get catCategoryMetadata => 'Metadata';

  @override
  String get catCategoryMediaProcessing => 'Media processing';

  @override
  String get catCategorySpeech => 'Subtitle recognition';

  @override
  String get catLocationNetwork => 'Network storage';

  @override
  String get catLocationSelfHosted => 'Self-hosted service';

  @override
  String get catLocationCloudApi => 'Cloud API';

  @override
  String get webSearchPresetName => 'Web search';

  @override
  String get webSearchCloudHint =>
      'Use OpenPlayX web search without an API key. Platform usage limits apply.';

  @override
  String get errAssistantConfig =>
      'Enter a valid HTTPS API base URL (http only for a server on this device, such as http://localhost:11434/v1), model and output limit (128–16384)';

  @override
  String get errExtRootAddress =>
      'Enter the service root address, e.g. https://bt.example.com';

  @override
  String get errExtHttpsRequired =>
      'Public addresses must use HTTPS; HTTP is only allowed for LAN or local addresses';

  @override
  String get errExtTokenRequired => 'Please enter the access token';

  @override
  String get errExtTimeout => 'Connection timed out';

  @override
  String get errExtUnreachable => 'Cannot connect to this address';

  @override
  String get errExtConnectorKeyMissing =>
      'No access token on this device. Enter one here or allow this Connector to sync passwords.';

  @override
  String get errExtTls => 'TLS certificate verification failed';

  @override
  String get errExtTooLarge => 'The service returned too much data';

  @override
  String errExtRejected(String reason) {
    return 'The service rejected the request: $reason';
  }

  @override
  String errExtError(String code) {
    return 'The service returned an error ($code)';
  }

  @override
  String get errExtTokenInvalid => 'Invalid access token';

  @override
  String get errExtNoMcp => 'This address does not offer an MCP endpoint';

  @override
  String get errArtworkCancelled => 'Image loading was cancelled';

  @override
  String get errArtworkQuota => 'Not enough image cache space';

  @override
  String get errArtworkUnauthorized => 'The image address is not authorized';

  @override
  String get errArtworkTypeSize => 'Invalid image type or size';

  @override
  String get errArtworkEmptyOrLarge => 'The image is empty or too large';

  @override
  String get errArtworkContentType => 'Unsupported image content type';

  @override
  String get errArtworkDecodeSize => 'The decoded image is too large';

  @override
  String get errArtworkWait => 'Wait for the image to finish loading';

  @override
  String get errLibraryClosing => 'The library is closing';

  @override
  String get errNameRequired => 'Please enter a name';

  @override
  String get errSeasonCycle =>
      'The source returned a circular season/episode relation';

  @override
  String get errInvalidPagingShort => 'Invalid paging';

  @override
  String get errTitleRequired => 'Please enter a title';

  @override
  String get errScanRunning => 'A scan is already in progress.';

  @override
  String get errFileSourceMissing => 'The file source does not exist';

  @override
  String get errFileSourceDisabled => 'The file source is disabled';

  @override
  String get errSourceScanDisabled => 'Scanning is not enabled for this source';

  @override
  String get errScanTooLarge => 'The scan scope is too large. Narrow it down';

  @override
  String get errScanBindingChanged =>
      'The connection or file source changed. Scan again.';

  @override
  String get errSourceIdentityMismatch => 'Source identity does not match';

  @override
  String get errSourceCursorStuck => 'The source paging cursor did not advance';

  @override
  String get errScanIncomplete =>
      'The scan did not finish. Check the source and try again';

  @override
  String get aiToolContextGet => 'Read current page';

  @override
  String get aiToolSourceList => 'List media sources';

  @override
  String get aiToolSourceBrowse => 'Browse folder';

  @override
  String get aiToolLibraryQuery => 'Query library';

  @override
  String get aiToolMediaGet => 'View media details';

  @override
  String get aiToolNfoRead => 'Read NFO metadata';

  @override
  String get aiToolSearchMedia => 'Search media';

  @override
  String get aiToolProgressQuery => 'View watch progress';

  @override
  String get aiToolPlaybackGet => 'Read playback state';

  @override
  String get aiToolPlaybackOpen => 'Open playback';

  @override
  String get aiToolPlaybackPause => 'Pause';

  @override
  String get aiToolPlaybackResume => 'Resume playback';

  @override
  String get aiToolPlaybackStop => 'Stop playback';

  @override
  String get aiToolPlaybackSeek => 'Seek';

  @override
  String get aiToolPlaybackSetSpeed => 'Set speed';

  @override
  String get aiToolPlaybackSetVolume => 'Set volume';

  @override
  String get aiToolPlaybackSetSubtitle => 'Set subtitles';

  @override
  String get aiToolMediaProcessingCapabilities =>
      'Query media processing capabilities';

  @override
  String get aiToolMediaProbe => 'Analyze media';

  @override
  String get aiToolMediaTranscode => 'Transcode / clip';

  @override
  String get aiToolMediaExtractAudio => 'Extract audio';

  @override
  String get aiToolMediaSnapshot => 'Snapshot';

  @override
  String get aiToolMediaSaveToSource => 'Save back to source';

  @override
  String get aiToolTaskGet => 'Query processing task';

  @override
  String get aiToolTaskList => 'List processing tasks';

  @override
  String get aiToolTaskCancel => 'Cancel processing task';

  @override
  String get aiToolTaskRetry => 'Retry processing task';

  @override
  String get aiToolSpeechRecognitionStatus => 'Query speech recognition status';

  @override
  String get aiToolSubtitleGenerate => 'Recognize subtitles';

  @override
  String get aiToolTranscriptGenerate => 'Generate transcript';

  @override
  String get aiToolSubtitleTaskGet => 'Query subtitle task';

  @override
  String get aiToolSubtitleTaskCancel => 'Cancel subtitle task';

  @override
  String get aiToolSubtitleSave => 'Save subtitles';

  @override
  String get aiToolPluginStatus => 'View plugin status';

  @override
  String get aiToolMcpTavilyWebSearch => 'Web search';

  @override
  String get aiToolWebFetch => 'Read web page';

  @override
  String get aiArgQuery => 'Query';

  @override
  String get aiArgUrl => 'URL';

  @override
  String get aiArgRange => 'Range';

  @override
  String get aiArgEnd => 'end';

  @override
  String get aiArgWholeMedia => 'whole media';

  @override
  String get aiArgTime => 'Time';

  @override
  String get aiArgPosition => 'Position';

  @override
  String get aiArgPreset => 'Preset';

  @override
  String get aiArgLanguage => 'Language';

  @override
  String get aiArgFormat => 'Format';

  @override
  String get aiArgSpeed => 'Speed';

  @override
  String get aiArgVolume => 'Volume';

  @override
  String get aiArgSwitch => 'Switch';

  @override
  String get aiArgOff => 'off';

  @override
  String get aiArgWait => 'Wait';

  @override
  String get aiToolInput => 'INPUT';

  @override
  String get aiToolOutput => 'OUTPUT';

  @override
  String get aiActivityThinking => 'Thinking';

  @override
  String get aiActivityAnswering => 'Replying';

  @override
  String get aiActivityRunningDefault => 'Running';

  @override
  String get aiReasoningStreaming => 'Thinking...';

  @override
  String get aiReasoningDone => 'Thought';

  @override
  String get aiReasoningUnderSecond => 'Thought for less than a second';

  @override
  String get aiStillRunning => 'The task is still running in the background.';

  @override
  String get aiStatusQueued => 'queued';

  @override
  String get aiStatusPreparing => 'preparing';

  @override
  String get aiStatusRunning => 'running';

  @override
  String get aiStatusCancelling => 'cancelling';

  @override
  String get aiStatusSucceeded => 'succeeded';

  @override
  String get aiStatusFailed => 'failed';

  @override
  String get aiStatusCancelled => 'cancelled';

  @override
  String get aiStatusInterrupted => 'interrupted';

  @override
  String get aiStageExtracting => 'extracting';

  @override
  String get aiStageUploading => 'uploading';

  @override
  String get aiStageQueued => 'queued';

  @override
  String get aiStageTranscribing => 'transcribing';

  @override
  String get aiStageFormatting => 'formatting';

  @override
  String aiArgWaitValue(String seconds) {
    return 'wait ≤${seconds}s';
  }

  @override
  String aiStepPreparing(String name) {
    return 'Preparing $name...';
  }

  @override
  String aiStepRunning(String name) {
    return 'Executing $name...';
  }

  @override
  String aiStepWaiting(String name) {
    return 'Allow $name?';
  }

  @override
  String aiStepFailed(String name) {
    return '$name failed';
  }

  @override
  String aiStepCancelled(String name) {
    return 'Cancelled $name';
  }

  @override
  String aiShowAll(int count) {
    return 'Show all ($count characters)';
  }

  @override
  String aiActivityPreparingTool(String name) {
    return 'Preparing: $name';
  }

  @override
  String aiActivityTool(String name) {
    return 'Running: $name';
  }

  @override
  String aiActivityConfirm(String name) {
    return 'Waiting for you: $name';
  }

  @override
  String aiStepNumber(int step) {
    return 'step $step';
  }

  @override
  String aiReasoningSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds seconds',
      one: '1 second',
    );
    return 'Thought for $_temp0';
  }

  @override
  String aiReasoningMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: 'a minute',
    );
    return 'Thought for $_temp0';
  }

  @override
  String get cloudJianguoyun => 'Jianguoyun';

  @override
  String get cloud123 => '123 Cloud Drive';

  @override
  String get cloudJianguoyunHelp =>
      'Use your account and a third-party app password. The default WebDAV folder can be changed.';

  @override
  String get cloud123Help =>
      'Make sure your 123 account includes WebDAV access first. Enter the exact URL and credentials supplied by the official console; availability depends on your plan.';

  @override
  String get cloudPreset => 'WebDAV preset';

  @override
  String get cloudCustom => 'Custom WebDAV';

  @override
  String get catSummaryCloudDrive =>
      'Browse and play files in your cloud drive.';

  @override
  String get cloudSignIn => 'Sign in with browser';

  @override
  String get cloudSignInHelp =>
      'Read-only access. Choose the root folder below. To fully disconnect OneDrive, also remove this app in your Microsoft account permissions.';

  @override
  String get cloudNotConfigured =>
      'Cloud sign-in is unavailable in this build. The publisher must configure an OAuth application.';

  @override
  String get cloudSignInFailed => 'Cloud sign-in failed. Please try again.';

  @override
  String get cloudUnsupportedOnTv =>
      'This TV can’t sign in to this cloud drive. Use it on your phone or computer, or add your files here through WebDAV or SMB.';

  @override
  String get cloudNoBrowser =>
      'No browser is available on this device for cloud sign-in. Install one and try again, or add your files through WebDAV or SMB.';

  @override
  String cloudDeviceCodeHint(String url) {
    return 'Scan the QR code with your phone or open $url, then enter this code and sign in.';
  }

  @override
  String get cloudCallbackInvalid =>
      'The authorization callback could not be verified.';

  @override
  String get cloudBrowserDone =>
      'Sign-in received. You can close this page and return to OpenPlayX.';

  @override
  String get cloudSignInTimedOut => 'Sign-in timed out. Please try again.';

  @override
  String get cloudPortInUse =>
      'The port needed for sign-in is used by another program. Close it and try again.';

  @override
  String get cloudRoot => 'Selected root folder';

  @override
  String get cloudRootHelp =>
      'Open a folder to select it as the root. Only files below this folder will be browsed and scanned.';

  @override
  String get cloudReauthorize =>
      'Authorization expired or was revoked. Please sign in again.';

  @override
  String get cloudPersonalOnly =>
      'Only personal OneDrive accounts are supported.';

  @override
  String get cloudDisconnect => 'Disconnect account';

  @override
  String get cloudDisconnectHelp =>
      'Removes this source with its library records and the sign-in saved on this device. Playback from it stops; the files in your drive stay untouched. Also remove this app in your Microsoft or Dropbox account permissions to revoke the platform grant.';

  @override
  String get plSwitchToLandscape => 'Switch to landscape';

  @override
  String get plSwitchToPortrait => 'Switch to portrait';

  @override
  String get followSystemOrientation => 'Follow system orientation';

  @override
  String get aiUsePlatform => 'Use platform default service';

  @override
  String get aiUsePlatformHint => 'No API URL, model, or key needed.';

  @override
  String get aiPlatformService => 'Platform service';

  @override
  String get aiPlatformPrivacy =>
      'Conversations and tool context are sent to OpenPlayX Cloud. No API key needed; subject to platform quota and rate limits.';

  @override
  String get aiCustomService => 'Use your own AI service';

  @override
  String get aiCustomServiceHint =>
      'Conversations and tool context are sent directly to your configured API endpoint. Usage is billed or limited by your provider (or local resources for localhost). Your API key stays on this device.';

  @override
  String get detailVideoFile => 'Video file';

  @override
  String get detailNoCatalogInfo =>
      'No movie or TV details yet. This video can be played directly.';

  @override
  String get detailPlaybackProgress => 'Playback progress';

  @override
  String get detailFiles => 'Video files';

  @override
  String get voiceSettings => 'Voice transcription';

  @override
  String get voiceSettingsHint =>
      'Audio uploads after recording. Stop to edit the text, or Send to transcribe and send.';

  @override
  String get voiceSettingsError =>
      'Check the transcription address, model and API key in settings. The key must be saved in secure local storage.';

  @override
  String get voiceStart => 'Start voice input';

  @override
  String get voiceStop => 'Stop and transcribe';

  @override
  String get voiceSend => 'Transcribe and send';

  @override
  String get voiceRecording =>
      'Recording… Click stop to transcribe, or cancel to discard.';

  @override
  String get voiceTranscribing => 'Transcribing…';

  @override
  String get voicePreparing => 'Preparing microphone…';

  @override
  String get voiceUnsupported =>
      'Voice recording is not supported on this platform or device.';

  @override
  String get voiceRecorderMissing =>
      'Voice input needs the parecord command. Install the pulseaudio-utils package and try again.';

  @override
  String get voicePermission =>
      'Microphone permission denied. Allow microphone access in system settings and try again.';

  @override
  String get voiceEmpty => 'No speech was recognized. Please try again.';

  @override
  String get voiceTooLarge =>
      'The recording is too large. Please record a shorter message.';

  @override
  String get voiceRecordingError =>
      'Could not record audio. Check your microphone and try again.';

  @override
  String get voiceTranscriptionError =>
      'Transcription failed. Check your network and transcription settings, then try again.';

  @override
  String get sourceCategoryMediaServer => 'Media servers';

  @override
  String get sourceCategoryCloud => 'Cloud storage';

  @override
  String get sourceCategoryLocal => 'Local storage';

  @override
  String get sourcePickerHelp =>
      'Choose a source and a media folder. Scanning only builds an index without downloading files, and videos appear on Home as they’re found.';

  @override
  String get sourceChooseMediaFolder => 'Choose media folder';

  @override
  String get sourceAddFolderToLibrary => 'Add folder to library';

  @override
  String get sourceConnect => 'Connect';

  @override
  String get homeAddSourceHelp =>
      'Add a media source and your videos will appear here.';

  @override
  String get addVideo => 'Add videos';

  @override
  String get addAndShowHome => 'Add and show on Home';

  @override
  String get homeScanScope => 'Video folder or library';

  @override
  String get homeScanScopeHelp =>
      'Videos here and in subfolders appear on Home. Pick a share, bucket, or library next if prompted.';

  @override
  String get homeSavedConnections => 'Saved connections';

  @override
  String get homeBindingFailed =>
      'Connection saved, but videos have not been added to Home. Retry here or choose the saved connection from Add videos.';

  @override
  String homeFindingVideos(int count) {
    return 'Finding videos · $count found';
  }

  @override
  String get homeScanInterrupted =>
      'Scan interrupted. Videos already found are available.';

  @override
  String get homeNoVideos => 'No videos found in this scope.';

  @override
  String get homeAdjustScope => 'Choose another folder';

  @override
  String get remotePlatformTitle => 'Platform default';

  @override
  String get remotePlatformHint =>
      'Sign in to load platform Relay nodes and services granted to this device.';

  @override
  String get remotePlatformLogin => 'Sign in';

  @override
  String get remotePlatformGoogle => 'Continue with Google';

  @override
  String get remotePlatformApple => 'Continue with Apple';

  @override
  String get remotePlatformSocialEmailRequired =>
      'Allow email access and try again. With Apple, either sharing or hiding your email works.';

  @override
  String get remotePlatformSocialFailed =>
      'Sign-in did not complete. Please try again.';

  @override
  String get remotePlatformSocialUnavailable =>
      'This sign-in method is not available yet.';

  @override
  String get remotePlatformLogout => 'Sign out';

  @override
  String get remotePlatformRestore => 'Use platform default';

  @override
  String get remotePlatformActive => 'Using platform configuration';

  @override
  String get remoteCustomActive => 'Using custom configuration';

  @override
  String get remotePlatformEmail => 'Account email';

  @override
  String get remotePlatformAutomatic =>
      'Chosen automatically by your Connector';

  @override
  String get remotePlatformNode => 'Relay node';

  @override
  String get remotePlatformEmpty =>
      'No Relay nodes are ready. Refresh after an administrator enables one.';

  @override
  String get remotePlatformNoServices =>
      'This device doesn’t have access to any services yet.';

  @override
  String get remotePlatformExpired =>
      'Refresh to get the latest platform settings. The last settings are still in use.';

  @override
  String remotePlatformRequestFailed(String code) {
    return 'Platform request failed: $code';
  }

  @override
  String get remotePlatformNodeUnavailable =>
      'Waiting for your Connector to report its Relay node';

  @override
  String get remoteNodeTest => 'Test nodes';

  @override
  String get remoteNodeTestHint =>
      'Checks this device’s TCP/TLS connection to Relay nodes. Check home services separately. The app uses the node your Connector picks.';

  @override
  String get remoteNodeUnreachable => 'Unreachable';

  @override
  String remoteNodeLatency(int ms) {
    return '$ms ms';
  }

  @override
  String get remotePlatformNotLoaded =>
      'Can’t load platform settings. Refresh to try again.';

  @override
  String get remotePlatformRegister => 'Register platform account';

  @override
  String get remotePlatformRegisterHint =>
      'Enter your email. We’ll send a 6-digit code to finish signing up.';

  @override
  String get remotePlatformSendRegistration => 'Send verification code';

  @override
  String get remotePlatformRegistrationSent =>
      'If this email can be registered, a verification code has been sent. Check your inbox and spam folder.';

  @override
  String remotePlatformCodeSentTo(String email) {
    return 'Enter the 6-digit code sent to $email and set a password. The code expires in 30 minutes.';
  }

  @override
  String get remotePlatformCode => 'Verification code';

  @override
  String get remotePlatformNewPassword => 'Password (at least 12 characters)';

  @override
  String get remotePlatformConfirmPassword => 'Confirm password';

  @override
  String get remotePlatformCompleteRegistration => 'Create account';

  @override
  String get remotePlatformResendCode => 'Resend code';

  @override
  String remotePlatformResendCodeIn(int seconds) {
    return 'Resend in ${seconds}s';
  }

  @override
  String get remotePlatformChangeEmail => 'Change email';

  @override
  String get remotePlatformInvalidCode => 'The verification code is incorrect.';

  @override
  String get remotePlatformCodeExpired =>
      'This code has expired or had too many wrong attempts. Send a new code.';

  @override
  String get remotePlatformPasswordTooShort =>
      'Password must be at least 12 characters.';

  @override
  String get remotePlatformPasswordMismatch => 'Passwords do not match.';

  @override
  String get remotePlatformRegistered =>
      'Account created. Sign in with your new password.';

  @override
  String get remotePlatformInvalidEmail => 'Enter a valid email address.';

  @override
  String get remotePlatformRegistrationFailed =>
      'Could not complete registration. Please try again.';

  @override
  String get remoteTabCloud => 'Cloud';

  @override
  String get remoteTabLocal => 'Local import';

  @override
  String get remoteModeActive => 'In use';

  @override
  String get remoteModeInactive => 'Not in use';

  @override
  String get remoteCloudInactiveHint =>
      'Remote access is using the local import. Enable cloud settings to switch over.';

  @override
  String get remoteLocalInactiveHint =>
      'Remote access is using cloud settings. Enable the local import to switch over.';

  @override
  String get remoteLocalEmptyHint =>
      'Import settings from Relay to use them for remote access right away.';

  @override
  String get remoteEnableCloud => 'Enable cloud configuration';

  @override
  String get remoteEnableLocal => 'Enable local import';

  @override
  String get remoteEnableCloudConfirmTitle =>
      'Switch to the cloud configuration?';

  @override
  String get remoteEnableCloudConfirmMessage =>
      'The local settings stay on this device. You can switch back anytime.';

  @override
  String get remoteEnableLocalConfirmTitle => 'Switch to the local import?';

  @override
  String get remoteEnableLocalConfirmMessage =>
      'Your cloud account stays signed in. You can switch back anytime.';

  @override
  String get remoteImportReplaceCloudTitle => 'Import and switch to it?';

  @override
  String get remoteImportReplaceCloudMessage =>
      'Remote access switches to the imported settings right away. Switch back on the Cloud tab.';

  @override
  String get remoteClearActiveMessage =>
      'Removes the local import and its credentials from this device. Remote access switches to the cloud configuration.';

  @override
  String get remoteSwitched => 'Switched.';

  @override
  String get remoteSwitch => 'Switch';

  @override
  String get tmdbCloudHint =>
      'OpenPlayX looks up TMDB for you without an API key. Only titles, years, IDs, and language are sent.';

  @override
  String get tmdbLocalHint =>
      'Connect directly to TMDB using your own API key. The key stays on this device.';

  @override
  String get voiceCloudHint =>
      'Audio is sent through OpenPlayX to OpenAI for transcription. No API key needed.';

  @override
  String get voiceConnectionOk =>
      'Connected. The transcription service accepted the test audio.';

  @override
  String get voiceConnectionTimeout =>
      'The connection test timed out. Check the endpoint and network, then try again.';

  @override
  String get voiceConnectionTestHint =>
      'Sends one second of silence. Does not use the microphone or save changes.';

  @override
  String get llmModelSettings => 'Chat Model (LLM)';

  @override
  String get whisperModelSettings => 'Whisper Model';

  @override
  String get assistantAdvancedSettings => 'Advanced settings';

  @override
  String get settingsPlayer => 'Player';

  @override
  String get settingsSubtitles => 'Subtitles';

  @override
  String get connectorSources => 'From Connector';

  @override
  String get connectorSourceDiscovered =>
      'Discovered automatically. Sign in to choose a folder.';

  @override
  String get connectorSourceLogin => 'Sign in and connect';

  @override
  String get connectorSourceSetup => 'Connect service';

  @override
  String get connectorSourceManaged =>
      'Service settings are managed by Connector. Login and folders stay on this device.';

  @override
  String get connectorSourceHide => 'Hide on this device';

  @override
  String get connectorSourceHideHelp =>
      'This hides the source from this list. Login and folders are kept, and existing home content remains available. Disable the connection to stop using it.';

  @override
  String get connectorSourcesHidden => 'Hidden sources';

  @override
  String get connectorSourceRestore => 'Restore';

  @override
  String get connectorSourceNoneHidden => 'No hidden sources';

  @override
  String get connectorSourceDisabled => 'Service disabled';

  @override
  String get connectorSourceRemoved => 'Service removed';

  @override
  String get connectorSourceSync => 'Sync sources';

  @override
  String get connectorSourceSyncFailed =>
      'Could not sync. Your last successful source list is retained.';

  @override
  String get connectorSourceConnectionSettings => 'Connection settings';

  @override
  String get connectorSourceLoginHelp =>
      'Use the media server account. Leave both fields empty for guest access when supported.';

  @override
  String get connectorSourceRemoteOnlyHelp =>
      'This service is reached over remote access and does not switch to the local network.';

  @override
  String get connectorSourcePending => 'Not connected yet';

  @override
  String get connectorSourceLan => 'LAN connection';

  @override
  String get connectorSourceRemote => 'Remote connection';

  @override
  String get connectorSourceLoginDiscover => 'Sign in to discover sources';

  @override
  String get connectorSourceDetails => 'Service details';

  @override
  String get connectorSourceAccount => 'Account verification required';

  @override
  String get connectorSourceProtocolChanged =>
      'Service type changed. Set up the connection again.';

  @override
  String get connectorSourceNotReady =>
      'The Connector hasn’t reported a route yet.';

  @override
  String get connectorSourceClearLocal => 'Clear device configuration';

  @override
  String get connectorSourceClearLocalHelp =>
      'Clear this device’s sign-in and folders, and hide the source. The Connector still shares the service. Restore the source to set it up again.';

  @override
  String get asrPlatform => 'Built-in cloud recognition';

  @override
  String get asrPlatformHint =>
      'No setup needed. Audio is uploaded to the cloud.';

  @override
  String get asrLocal => 'On-device model';

  @override
  String get asrLocalHint =>
      'Download a model first. Audio stays on this device.';

  @override
  String get asrCustom => 'Custom API';

  @override
  String get asrCustomHint =>
      'Connect your own speech recognition service using an OpenAI-compatible API.';

  @override
  String get asrProtocol => 'API protocol';

  @override
  String get asrGenerateWhole => 'Generate full subtitles';

  @override
  String asrChunkProgress(String done, String total) {
    return '$done of $total segments done. Retry to continue.';
  }

  @override
  String get asrBusyRetry =>
      'The service is busy. Retry to pick up where it stopped.';

  @override
  String get asrPlatformUnavailable =>
      'Online recognition limit reached. Retry later or switch services.';

  @override
  String get plPictureInPicture => 'Picture in picture';

  @override
  String get plExitPictureInPicture => 'Exit picture in picture';

  @override
  String get plPictureInPictureFailed =>
      'Couldn’t start picture in picture. Try again.';

  @override
  String get alignTitle => 'Subtitle alignment';

  @override
  String get alignAuto => 'Reference alignment';

  @override
  String get alignManual => 'Manual offset';

  @override
  String get alignHistory => 'Alignment history';

  @override
  String get alignIntro =>
      'Choose an SRT that already matches this video and uses the same dialogue language. Alignment runs on this device.';

  @override
  String get alignSource => 'Current subtitle';

  @override
  String get alignReference => 'Choose reference SRT';

  @override
  String get alignStart => 'Start alignment';

  @override
  String get alignReading => 'Reading subtitle files…';

  @override
  String get alignMatching => 'Matching dialogue and checking timing…';

  @override
  String get alignResult => 'Alignment ready to preview';

  @override
  String get alignReview => 'Alignment needs a check';

  @override
  String get alignReviewHelp =>
      'Subtitles unchanged. Check the reference version and language, or adjust the delay manually.';

  @override
  String get alignApply => 'Use aligned copy';

  @override
  String get alignPreview => 'Preview in player';

  @override
  String get alignOriginal => 'Return to original';

  @override
  String get alignApplied => 'Aligned subtitle applied';

  @override
  String get alignPreviewing => 'Previewing aligned subtitle';

  @override
  String get alignRetained => 'You can switch back to the original subtitles.';

  @override
  String get alignCoverage => 'Matched dialogue';

  @override
  String get alignError => 'Held-out anchor error P95';

  @override
  String get alignScale => 'Timeline scale';

  @override
  String get alignOffset => 'Timeline offset';

  @override
  String get alignInvalid => 'Invalid cues after alignment';

  @override
  String get alignEvidence =>
      'Metrics measure agreement with the reference, not a probability of correctness. Only fixed and linear corrections are supported.';

  @override
  String get alignChooseFiles =>
      'Select a local SRT subtitle and a different reference SRT first.';

  @override
  String get alignInsufficient =>
      'Too few distinct lines match. Try a reference in the same language and version.';

  @override
  String get alignReadFailed =>
      'Could not read or process these subtitles. Use valid UTF-8 SRT files up to 4 MB and 12,000 cues.';

  @override
  String get alignApplyFailed =>
      'Couldn’t switch subtitles. Check the selected track and retry.';

  @override
  String get alignSourceChanged =>
      'The selected subtitle changed. Restore it or run alignment again.';

  @override
  String get alignDelayHelp =>
      'Positive values show subtitles later. Negative values show them earlier. The file stays unchanged.';

  @override
  String get alignHistoryEmpty =>
      'No alignment has been applied in this playback session.';

  @override
  String get alignHistorySession =>
      'History is for this playback session. Generated copies are retained in application storage.';

  @override
  String get alignCollapse => 'Collapse and continue watching';

  @override
  String get alignPreviewAnchor => 'Jump to a timing check';

  @override
  String get alignReset => 'Reset delay';

  @override
  String get alignReferenceSaved => 'Use saved speech-recognition subtitle';

  @override
  String get alignTvNoReference =>
      'No reference subtitle yet. Get a matching SRT from Online subtitles first, or use Manual offset.';

  @override
  String get alignNoSource =>
      'Choose an external or saved SRT subtitle to align. Embedded and image subtitles are not supported here.';

  @override
  String get webPlaybackTitle => 'Web playback';

  @override
  String get webPlaybackDescription =>
      'Watch shared media in a browser on the same local network.';

  @override
  String get webPlaybackEnabled => 'Enable Web playback';

  @override
  String get webPlaybackInterface => 'Network interface';

  @override
  String get webPlaybackNoNetwork =>
      'No local IPv4 address found. Connect to your local network and retry.';

  @override
  String get webPlaybackAddress => 'Browser address';

  @override
  String get webPlaybackPreview => 'Open browser';

  @override
  String get webPlaybackPairing => 'Connect a device';

  @override
  String get webPlaybackCode => 'Pairing code';

  @override
  String get webPlaybackCodeHelp =>
      'Open the address above on another device and enter this code. It lasts 5 minutes.';

  @override
  String get webPlaybackRefreshCode => 'New pairing code';

  @override
  String get webPlaybackExpired => 'Code expired. Get a new pairing code.';

  @override
  String get webPlaybackShare => 'Shared folders';

  @override
  String get webPlaybackShareHelp =>
      'Only selected, enabled folders are shared. Unsharing stops playback.';

  @override
  String get webPlaybackNoScopes =>
      'Add a folder to your library and scan it before sharing.';

  @override
  String get webPlaybackSessions => 'Now watching';

  @override
  String get webPlaybackNoSessions => 'No devices are currently watching.';

  @override
  String get webPlaybackEndSession => 'End remote playback';

  @override
  String get webPlaybackDirect => 'Direct Play · Original quality';

  @override
  String get webPlaybackKeepOpen =>
      'Keep the app open. Supported formats vary by browser.';

  @override
  String get webPlaybackHttpNotice =>
      'Use on a trusted local network. HTTP traffic is not encrypted. Stopping the service disconnects all devices.';

  @override
  String get webPlaybackFailed =>
      'Couldn’t update Web playback. Check the network and make sure port 8090 is free.';

  @override
  String get webPlaybackCopied => 'Address copied';

  @override
  String get webPlaybackStopped => 'Service is off';

  @override
  String get tvViewDetails => 'View details';

  @override
  String get tvSeekHint =>
      'Left / right to preview · Confirm to seek · Back to cancel';

  @override
  String get tvPreciseHint => 'Up for precise';

  @override
  String get syncTitle => 'Shared space';

  @override
  String get syncDescription =>
      'Share preferences, resource identities and watch history. Device credentials and permissions stay local.';

  @override
  String get syncEnable => 'Enable space sync';

  @override
  String get syncDisable => 'Pause sync';

  @override
  String get syncNow => 'Sync now';

  @override
  String get syncEnabled => 'Space sync enabled';

  @override
  String get syncDisabled => 'Space sync not enabled';

  @override
  String get syncCoverageTitle => 'What syncs';

  @override
  String get syncCoverageEntry => 'What syncs';

  @override
  String get syncCoverageEntryHint =>
      'See, by source type, whether connections, passwords, media catalogs and watch history sync.';

  @override
  String get syncCoverageIntro =>
      'Once syncing starts, the space handles this device\'s media sources as shown below. Devices that join the space get these sources automatically.';

  @override
  String get syncCoverageSource => 'Source';

  @override
  String get syncCoverageConnection => 'Connection';

  @override
  String get syncCoverageSecret => 'Password';

  @override
  String get syncCoverageLibrary => 'Media & history';

  @override
  String get syncCoverageNetwork => 'SMB, WebDAV, FTP, SFTP, S3';

  @override
  String get syncCoverageMediaServers => 'Jellyfin, Emby, Plex';

  @override
  String get syncCoverageCloudDrives => 'OneDrive, Dropbox, Google Drive';

  @override
  String get syncCoverageLocal => 'Local folders, DLNA';

  @override
  String get syncCoverageAuto => 'Automatic';

  @override
  String get syncCoverageEncrypted => 'Encrypted';

  @override
  String get syncCoverageSynced => 'Synced';

  @override
  String get syncCoverageAccountFolder => 'Account & folder';

  @override
  String get syncCoverageSignInEach => 'Sign in on each';

  @override
  String get syncCoverageStaysLocal => 'This device';

  @override
  String get syncCoverageNotSynced => 'Not synced';

  @override
  String get syncCoverageNoteSecrets =>
      'Passwords and media server tokens sync encrypted with the space key; the server never sees them. Cloud drive sign-ins rotate, so each device signs in to the same account itself.';

  @override
  String get syncCoverageNoteWebdav =>
      'WebDAV includes Jianguoyun and 123 Cloud Drive.';

  @override
  String get syncCoverageNoteHistory =>
      'Existing local watch history is not imported automatically.';

  @override
  String get syncCoverageNoteJoin =>
      'When joining an existing space, this device\'s existing sources stay out of it and come back if you leave.';

  @override
  String get syncCoverageNoteDelete =>
      'Deleting a synced connection on one device only removes it from that device.';

  @override
  String get syncCoverageAccept => 'Agree and continue';

  @override
  String syncCatalogProgress(int done, int total) {
    return 'Uploading media catalog: $done / $total';
  }

  @override
  String syncFailure(String code) {
    return 'Sync could not finish ($code). Cached data is retained.';
  }

  @override
  String get syncMemberPaused =>
      'The Space\'s plan has expired or changed, so sync is paused for you. Contact the Space admin.';

  @override
  String get syncSources => 'Shared sources';

  @override
  String get syncResources => 'Resources and watch history';

  @override
  String get syncHistory => 'Watch history';

  @override
  String get syncHistoryNotSynced =>
      'This media is not synced yet, so its shared watch history is unavailable. Check its source and sync status in Settings.';

  @override
  String get syncHistoryEmpty => 'No watch history yet.';

  @override
  String get syncRestore => 'Restore this point';

  @override
  String get syncRestoreConfirm =>
      'Save the current point to history and start a new session at the selected point?';

  @override
  String get syncConflict => 'Another device changed this data';

  @override
  String get syncConflictDescription =>
      'Your proposal is retained. Review the latest state before choosing which change to keep.';

  @override
  String get syncKeepMine => 'Keep my change';

  @override
  String get syncKeepCloud => 'Use cloud state';

  @override
  String get syncCandidates => 'Offline resume candidates';

  @override
  String get syncEmpty => 'No shared records yet.';

  @override
  String get syncOnlyEpisode => 'Subtitle choice: this episode or item only';

  @override
  String get syncWholeSeries => 'Subtitle choice: whole series';

  @override
  String get syncReplace => 'Confirm content replacement';

  @override
  String get syncReplaceConfirm =>
      'Register a new resource identity for this content? Its old watch history will remain with the original resource.';

  @override
  String get syncLegacyDatabase =>
      'This older library requires an explicit migration. Its data has been preserved; back it up before conversion.';

  @override
  String get syncPublicTemplate => 'Shared source template and scan rules';

  @override
  String get syncScanRoots => 'Relative scan roots (one per line)';

  @override
  String get syncScanExclusions => 'Relative exclusions (one per line)';

  @override
  String get syncMediaOverrides => 'Shared artwork and metadata';

  @override
  String get syncHidden => 'Hide in this account';

  @override
  String get syncTitleOverride => 'Display title';

  @override
  String get syncOverviewOverride => 'Description';

  @override
  String get syncArtworkKey => 'TMDB poster path (optional)';

  @override
  String get syncDiscardCandidate => 'Keep cloud point and retain history';

  @override
  String get syncStateWatched => 'Mark watched';

  @override
  String get syncStateUnwatched => 'Mark unwatched';

  @override
  String get syncStateClear => 'Clear current progress';

  @override
  String get syncDevice => 'Device';

  @override
  String get syncEvent => 'Event';

  @override
  String get syncCurrent => 'Current resume point';

  @override
  String get syncRuleSaveFailed =>
      'Shared subtitle rule was not saved; this playback selection remains local.';

  @override
  String get syncRevoke => 'Revoke sync access';

  @override
  String get syncRevokeConfirm =>
      'Revoke sync access for this device? Its cached data stays local. Account sign-in and Relay access are independent.';

  @override
  String get syncReactivate => 'Sign in again to restore this device';

  @override
  String get syncDevices => 'Sync devices';

  @override
  String get syncThisDevice => 'This device';

  @override
  String get syncSpaceTitle => 'Shared space';

  @override
  String get syncSpaceDescription =>
      'Share your media and watch history across devices.';

  @override
  String get syncSpaceCreating => 'Creating your Space…';

  @override
  String get syncSpacePreparingDevice =>
      'Preparing this device for sync and remote access…';

  @override
  String get syncSpaceCreate => 'Create a shared space';

  @override
  String get syncSpaceJoin => 'Join from a new device';

  @override
  String get syncSpaceCreateHint =>
      'No email needed. You can set a space password. This device becomes an admin, and its sources and watch history move into the new space.';

  @override
  String get syncSpaceJoinHint =>
      'On a device already in the space, scan the QR code or enter the pairing code to approve. This device’s sources and history are hidden for now and return if you leave.';

  @override
  String get syncSpaceRecover => 'Recover space';

  @override
  String get syncSpaceEmailRegisterAction => 'Register';

  @override
  String get syncSpaceEmailLoginAction => 'Sign in';

  @override
  String get syncSpaceRecoverAction => 'Recover';

  @override
  String get syncSpaceJoinAction => 'Join';

  @override
  String get syncSpaceCreateAction => 'Create';

  @override
  String get syncSpaceEmailRegisterHint =>
      'Register with a code sent to your email, then sign in.';

  @override
  String get syncSpaceEmailRegister => 'Create an email account';

  @override
  String get syncSpaceEmailLoginHint =>
      'For people who already have an email account.';

  @override
  String get syncSpaceEmailLogin => 'Sign in with email';

  @override
  String get syncSpaceEmailFooter =>
      'Sign in with email. You can set a space password to unlock saved service passwords on new devices.';

  @override
  String get syncSpaceEmailSection => 'Email account';

  @override
  String get syncSpaceRecoverHint =>
      'If you linked an email, sign in with it. Otherwise, enter the Space ID and space password. Find the Space ID in Space settings.';

  @override
  String get syncSpaceJoinByDevice => 'Join from another device';

  @override
  String get syncSpaceJoinExisting => 'Join an existing space';

  @override
  String get syncSpaceRecommended => 'Without email';

  @override
  String get syncSpaceRecoveryKey => 'Recovery key';

  @override
  String get syncSpaceRecoveryKeyFormat =>
      'Check the recovery key. Enter the whole key, starting with OPX1.';

  @override
  String get syncSpaceRecoveryKeyInvalid =>
      'This recovery key is not valid for the space. Check that you are using the latest key.';

  @override
  String get syncSpaceRecoveryWarning =>
      'Keep this key somewhere safe. It can grant access to your shared space. If every device and this key are lost, the space cannot be recovered.';

  @override
  String get syncSpaceNoKey =>
      'This device has no saved recovery key. You can create a replacement key.';

  @override
  String get syncSpaceCopyKey => 'Copy key';

  @override
  String get syncSpaceSavedKey => 'I have saved the key';

  @override
  String get syncSpaceRotateKey => 'Replace recovery key';

  @override
  String get syncSpaceRotateWarning =>
      'The previous recovery key will stop working. Paired devices remain connected. Save the replacement key.';

  @override
  String get syncSpaceWaiting =>
      'Ask an admin to open Sharing & Sync → Add a device on an existing device and scan or enter this code.';

  @override
  String get syncSpaceExpires =>
      'Valid for 5 minutes. No data is shared until an existing device approves.';

  @override
  String syncSpaceSafetyCode(String code) {
    return 'Safety code $code';
  }

  @override
  String get syncSpaceKeyWaiting =>
      'On a device that already syncs passwords, open Sharing & Sync → Device management → Add a device. Scan this QR code and approve.';

  @override
  String get syncSpaceKeyMissing =>
      'Passwords are not synced to this device yet';

  @override
  String get syncSpaceKeyMissingDescription =>
      'Unlock this device with your space password.';

  @override
  String get syncSpaceGetKey => 'Get from another device';

  @override
  String get syncSpaceApprove => 'Add a device';

  @override
  String get syncSpaceVerify =>
      'Check the device name and pairing code. Approval gives this device access to the shared library and remote media services.';

  @override
  String get syncSpaceReject => 'Reject';

  @override
  String get syncSpaceCode => 'Pairing code';

  @override
  String get syncSpaceScan => 'Scan the new device QR code';

  @override
  String get syncSpaceCameraFallback =>
      'Camera unavailable or access denied. Go back and enter the pairing code.';

  @override
  String get syncSpaceRequestFailed =>
      'Check your connection and the key or code. If pairing expired or was declined, get a new code.';

  @override
  String get syncSpaceRetry => 'Get a new code';

  @override
  String get syncSpaceLeave => 'Disconnect this space';

  @override
  String get syncSpaceLeaveWarning =>
      'To rejoin, sign in with your linked email or use the Space ID and space password. Disconnecting ends sync and remote access on this device. It removes the space’s sources, watch history, and settings here and restores your previous local content.';

  @override
  String get syncSpaceLinkAccount => 'Link an email account';

  @override
  String get syncSpaceAccountLinked => 'Email account linked';

  @override
  String get syncSpaceAccountDescription =>
      'Link an email to access this space with it.';

  @override
  String get syncSpaceAccountConflict =>
      'This account or space is already linked. Use the existing space; data from different spaces is not merged automatically.';

  @override
  String get remoteSpaceHint =>
      'Remote access is granted by your space. Manage devices and access in Space settings.';

  @override
  String get remoteSpaceJoinHint =>
      'Join a space in Settings to automatically access its remote media services.';

  @override
  String get userFeedback => 'User feedback';

  @override
  String get userFeedbackPlaceholder =>
      'What happened? What did you expect? Please avoid passwords or other sensitive information.';

  @override
  String get userFeedbackName => 'Name (optional)';

  @override
  String get userFeedbackEmail => 'Email (optional)';

  @override
  String get userFeedbackSubmit => 'Send feedback';

  @override
  String get userFeedbackSuccess => 'Thank you for your feedback!';

  @override
  String get userFeedbackError => 'Unable to send feedback. Please try again.';

  @override
  String get userFeedbackRequired => 'Please enter a description.';

  @override
  String get userFeedbackRequiredLabel => ' (Required)';

  @override
  String get userFeedbackUnavailable =>
      'Feedback is currently unavailable. Please try again later.';

  @override
  String get userFeedbackMessage => 'Description';

  @override
  String get updateCheck => 'Check for updates';

  @override
  String get updateChecking => 'Checking…';

  @override
  String updateAvailable(String version) {
    return 'A new version $version is available';
  }

  @override
  String get updateViewRelease => 'View update';

  @override
  String get updateLater => 'Later';

  @override
  String get updateIgnore => 'Ignore this version';

  @override
  String get updateCurrent => 'You’re using the latest available version.';

  @override
  String get updateRequiredTitle => 'Update required';

  @override
  String get updateRequiredSync => 'Update OpenPlayX to resume Space sync.';

  @override
  String get updateAppleTvInstructions =>
      'On Apple TV, open the App Store, search for OpenPlayX, and select Update.';

  @override
  String get updateCheckFailed =>
      'Could not check for updates. Please try again.';

  @override
  String get updateOpenFailed => 'Could not open the update page.';

  @override
  String get connectorBindTitle => 'Bind a Connector';

  @override
  String get connectorBindHint =>
      'Generate a pairing code on the Connector page, then scan or enter it here.';

  @override
  String connectorBindConfirm(String name, String space, String code) {
    return 'Bind “$name” to this Space?\n\nSpace: $space\nPairing code: $code\n\nDevices in this Space will be able to access the media services published by this Connector.';
  }

  @override
  String get connectorBindApprove => 'Review and bind';

  @override
  String get connectorBindScan => 'Scan Connector QR code';

  @override
  String get connectorBindDone =>
      'Binding approved. The Connector will finish connecting automatically.';

  @override
  String get connectorBindInvalid =>
      'Enter a valid 10-character Connector pairing code or scan its QR code.';

  @override
  String get connectorBindExpired =>
      'This pairing code has expired or was already used. Create a new code on the Connector.';

  @override
  String get connectorBindFailed =>
      'Could not bind this Connector. Check your connection and make sure this device is a Space administrator.';

  @override
  String get connectorBindAdminRequired =>
      'Scan the Connector code on a space administrator device.';

  @override
  String get connectorKeyTitle => 'Authorize password sync';

  @override
  String connectorKeyConfirm(String name) {
    return 'Let “$name” sync media passwords?\n\nThe app encrypts the Space key for this Connector only. It uses the key to share its service passwords securely so your devices can sign in. It can also decrypt other passwords saved in the Space.';
  }

  @override
  String get connectorKeyApprove => 'Authorize';

  @override
  String get connectorKeyNeedsScan =>
      'Scan the QR code on the Connector, or paste the pairing link copied from that page. The 10-character code alone cannot share the encryption key.';

  @override
  String get connectorKeyMissing =>
      'Unlock the Space on this device, then try again.';

  @override
  String get syncCurrentAccountRole => 'Current account role';

  @override
  String get syncDeviceRoleAdmin => 'Administrator';

  @override
  String get syncDeviceRoleMember => 'Family member';

  @override
  String get syncDeviceRoleUnknown => 'Not confirmed — sync to check';

  @override
  String get syncDeviceRolesHint =>
      'A Space can have several administrator devices. Administrators approve devices and Connector bindings; members can sync and play shared media.';

  @override
  String get syncSpaceOverview => 'Space details';

  @override
  String get syncSpaceOverviewHint =>
      'Everything associated with this Space: account, devices, Connectors, services and shared resources.';

  @override
  String get syncSpaceId => 'Space ID';

  @override
  String get syncSpaceLinkedEmail => 'Linked email';

  @override
  String get syncSpaceNoEmail => 'Not linked';

  @override
  String get syncSpaceE2eeKey => 'End-to-end key';

  @override
  String get syncSpaceKeyReady => 'Established';

  @override
  String get syncSpaceKeyBackedUp =>
      'Established · recoverable with the recovery key';

  @override
  String get syncSpaceKeyNone => 'Not set up';

  @override
  String get syncSpaceRecoveryVersion => 'Recovery key version';

  @override
  String get syncSpaceRoles => 'Roles';

  @override
  String syncSpaceRoleCounts(int admins, int members) {
    return 'Admins $admins · Members $members';
  }

  @override
  String get syncSpaceResourceSummary => 'Resources';

  @override
  String syncSpaceResourceCounts(int sources, int resources) {
    return 'Shared sources $sources · Resources $resources';
  }

  @override
  String get syncSpaceConnectors => 'Bound Connectors';

  @override
  String get syncSpaceNoConnectors => 'No Connector is bound to this Space.';

  @override
  String get syncSpaceServices => 'Media services';

  @override
  String get syncSpaceNoServices => 'No media services yet.';

  @override
  String get syncSpaceStatusEnabled => 'Enabled';

  @override
  String get syncSpaceStatusDisabled => 'Disabled';

  @override
  String get syncSpaceDeviceRevoked => 'Revoked';

  @override
  String syncSpaceServiceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count services',
      one: '1 service',
    );
    return '$_temp0';
  }

  @override
  String get syncProgressUploads => 'Playback progress uploads';

  @override
  String get syncProgressQueued => 'Waiting to upload';

  @override
  String get syncProgressQueuedHint => 'Uploads automatically when connected.';

  @override
  String get syncProgressUnmapped => 'Waiting for media registration';

  @override
  String get syncProgressUnmappedHint =>
      'Queued automatically once the resource is registered.';

  @override
  String get syncProgressUploadsFooter =>
      'Playback progress only. Catalog upload progress appears at the top.';

  @override
  String get serverEnvironment => 'Server environment';

  @override
  String get serverProduction => 'Production server';

  @override
  String get serverTest => 'Test server (api-local)';

  @override
  String get serverEnvironmentDescription =>
      'Restart the app after switching servers.';

  @override
  String get serverSwitchTitle => 'Change server on next launch?';

  @override
  String get serverSwitchDescription =>
      'Each server has separate local data and credentials. The first visit to the test server starts empty. Switching back restores your production data. Media files are not deleted. Fully quit all app windows and reopen to apply the change.';

  @override
  String get serverRestartRequired => 'Restart required';

  @override
  String get serverRestartDescription =>
      'The selection is saved. Fully quit all app windows and reopen. Until then, this app continues using its current server and data.';

  @override
  String get syncWatchGroup => 'Watch group';

  @override
  String get syncWatchGroupDefault => 'Default watch group';

  @override
  String get syncWatchGroupIndependent => 'Watch independently (new group)';

  @override
  String get syncWatchGroupName => 'Group name';

  @override
  String get syncWatchGroupHint =>
      'Devices in a group share watch progress. All groups can watch shared media.';

  @override
  String get syncWatchGroupChangeHint =>
      'This device will use the new group’s watch progress. Earlier progress and anything playing now stay with the old group.';

  @override
  String get syncScanImage => 'Scan QR code from photos';

  @override
  String get syncScanImageFailed =>
      'No valid QR code found. Choose a current pairing screenshot.';

  @override
  String get spaceManagementTitle => 'Sharing & Sync';

  @override
  String get spaceHomeHint =>
      'Manage shared media, watch groups and connected devices.';

  @override
  String get spaceFamilyWatching => 'Family watching';

  @override
  String get spaceViewingGroups => 'Watch groups';

  @override
  String get spaceDevicesTitle => 'Device management';

  @override
  String get spaceMediaConnections => 'Media and connections';

  @override
  String get spaceSharedMedia => 'Shared content';

  @override
  String get spaceConnections => 'Remote access';

  @override
  String get spaceConnectionDetails => 'Relay connection & diagnostics';

  @override
  String get spaceSettingsTitle => 'Space settings';

  @override
  String get spaceSyncPreferences => 'Sync details';

  @override
  String get spaceAccountRecovery => 'Account management';

  @override
  String get spaceThisViewingGroup => 'This device’s group';

  @override
  String get spaceSearchResources => 'Search resources by name';

  @override
  String get spaceShowMore => 'Show more';

  @override
  String get subtitleSize => 'Subtitle size';

  @override
  String get subtitleDefaultLanguage => 'Default subtitle language';

  @override
  String get asrOpenAiCompatible => 'OpenAI-compatible';

  @override
  String get errSelectSmbShare => 'Select an SMB share first.';

  @override
  String get errConfigureSmbShare => 'Configure a target SMB share.';

  @override
  String get errTargetFolderIsFile =>
      'A file with the same name already exists at the target folder location.';

  @override
  String get errPartialDestinationChanged =>
      'The partly transferred target file has changed. Transfer it again.';

  @override
  String get errInvalidDestinationName => 'Invalid destination filename.';

  @override
  String get errWriteFolderRelative =>
      'Folder must be relative to the source root.';

  @override
  String get errTransferTooLarge => 'File is larger than expected.';

  @override
  String get errTransferIncomplete => 'File transfer was incomplete.';

  @override
  String get errDestinationNotDirectory => 'Destination is not a directory.';

  @override
  String get errSourceNotWritable => 'Target source is not writable.';

  @override
  String get errTransferCancelled => 'Transfer cancelled.';

  @override
  String get errTransferSameNameLimit => 'Too many files with the same name.';

  @override
  String get syncEventPause => 'Paused';

  @override
  String get syncEventComplete => 'Completed';

  @override
  String get syncEventExit => 'Player closed';

  @override
  String get syncEventSeekBefore => 'Before seeking';

  @override
  String get syncEventProgress => 'Progress saved';

  @override
  String get syncEventStart => 'Playback started';

  @override
  String get syncEventBackground => 'App backgrounded';

  @override
  String get syncEventMarkWatched => 'Marked as watched';

  @override
  String get syncEventMarkUnwatched => 'Marked as unwatched';

  @override
  String get syncEventClear => 'Progress cleared';

  @override
  String get syncEventRestoreBefore => 'Before restoring progress';

  @override
  String get syncEventRestore => 'Progress restored';

  @override
  String get billingPaymentIssue =>
      'There’s a problem with your renewal payment. Update your payment method where you subscribed.';

  @override
  String get billingConfirmed => 'Your subscription has been updated.';

  @override
  String get billingMemberCount => 'Space members';

  @override
  String get billingRelayTraffic => 'Relay traffic';

  @override
  String billingRelayUsage(String used, String total) {
    return '$used / $total GB';
  }

  @override
  String billingRenewsOn(String date) {
    return 'Renews $date';
  }

  @override
  String billingAccessEnds(String date) {
    return 'Auto-renewal is off. Access ends $date.';
  }

  @override
  String get billingContactAdmin =>
      'Contact your Space administrator to change the plan.';

  @override
  String get billingRelayContactAdmin =>
      'This Space ran out of Relay traffic. Contact a Space admin or wait for the next billing period.';

  @override
  String get billingMemberLimit =>
      'This Space has reached its member limit. Choose an existing member for this device or review your plans.';

  @override
  String get billingLocalPlayback =>
      'Members share this plan. Local playback is always available.';

  @override
  String get billingFamilyPlans => 'Family';

  @override
  String get billingContinue => 'Continue';

  @override
  String get billingConfirmPlan => 'Confirm plan';

  @override
  String billingChannel(String channel) {
    return 'Payment channel: $channel';
  }

  @override
  String get billingRenewalTerms =>
      'Billed monthly and renews automatically. Check the final total and renewal date where you pay.';

  @override
  String get billingChangeTerms =>
      'At checkout, check the final charge, any proration, and when the change takes effect.';

  @override
  String get billingCancelTerms =>
      'Turn off auto-renewal where you subscribed. Your paid plan lasts through this billing period, then Free limits apply.';

  @override
  String get billingManageTerms =>
      'Manage renewal, update your payment method, or view bills where you subscribed.';

  @override
  String get billingManageOnOtherDevice =>
      'Manage your plan in OpenPlayX on your phone or computer.';

  @override
  String get billingManageAppleTv =>
      'On Apple TV, open Settings, go to your account, and select Subscriptions.';

  @override
  String get billingTitle => 'Subscription';

  @override
  String get billingLoginRequired =>
      'Sign in and link your account in Space settings before purchasing.';

  @override
  String get billingUnavailable =>
      'Subscription information is unavailable. Please try again later.';

  @override
  String get billingNotConfigured => 'Subscriptions are not available yet.';

  @override
  String get billingRefresh => 'Refresh usage';

  @override
  String get billingRestore => 'Restore purchases';

  @override
  String get billingRestoreDone => 'Subscription restored.';

  @override
  String get billingRestoreNothing => 'No purchases to restore.';

  @override
  String get billingManage => 'Manage subscription';

  @override
  String get billingBuy => 'Subscribe';

  @override
  String get billingUsed => 'Used';

  @override
  String get billingAvailable => 'Available';

  @override
  String get billingReserved => 'Reserved for active sessions';

  @override
  String get billingHeld => 'Awaiting usage reconciliation';

  @override
  String get billingExpiry => 'Current period ends';

  @override
  String billingNextPlan(String plan, String date) {
    return 'Changes to $plan on $date';
  }

  @override
  String get billingScheduledPlan => 'Scheduled';

  @override
  String get billingMonthly => 'per month';

  @override
  String get billingProcessing => 'Waiting for purchase confirmation…';

  @override
  String get billingOriginalChannel =>
      'Manage this subscription where you bought it.';

  @override
  String get billingStoreUnavailable =>
      'The store or subscription products are unavailable on this device right now. Try again later.';

  @override
  String get billingPurchaseFailed =>
      'Couldn’t confirm the purchase. Refresh or restore purchases and try again.';

  @override
  String get billingPlanFree => 'Free';

  @override
  String get billingPlanFamily6 => 'Family Basic';

  @override
  String get billingPlanFamily12 => 'Family Plus';

  @override
  String get billingPlanRelay30 => 'Relay Light';

  @override
  String get billingPlanRelay100 => 'Relay Standard';

  @override
  String get billingPlanRelay500 => 'Relay Large';

  @override
  String get billingRestoreBeforeChange =>
      'Restore your purchases before changing this subscription.';

  @override
  String get billingPurchaseInProgress =>
      'A purchase is already in progress. Finish it or try again later.';

  @override
  String get billingQuotaExhausted =>
      'This Space ran out of Relay traffic. Upgrade or wait for the next billing period.';

  @override
  String get billingIntro =>
      'Choose a plan for family sharing and remote playback.';

  @override
  String get billingCurrentPlan => 'Current plan';

  @override
  String get billingNoSubscription => 'No subscription needed';

  @override
  String get billingFreeDescription =>
      'Yours to use, even without a subscription.';

  @override
  String get billingChoosePlan => 'Choose your plan';

  @override
  String get billingPricePending => 'Price unavailable';

  @override
  String billingMonthlyTraffic(String amount) {
    return '$amount GB / month';
  }

  @override
  String billingMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count family members',
      one: '1 family member',
    );
    return '$_temp0';
  }

  @override
  String billingSpeed(String amount) {
    return 'Up to $amount MB/s';
  }

  @override
  String get usageTitle => 'Usage';

  @override
  String usageAmount(String amount) {
    return '$amount GB';
  }

  @override
  String usageTotal(String amount) {
    return 'of $amount GB this cycle';
  }

  @override
  String usageUsed(String amount) {
    return '$amount GB used';
  }

  @override
  String get usageExhausted => 'Used up';

  @override
  String usageProgress(String used, String total) {
    return '$used GB used of $total GB.';
  }

  @override
  String usageRenews(String date) {
    return 'Allowance refreshes $date';
  }

  @override
  String usageEnds(String date) {
    return 'Current cycle ends $date';
  }

  @override
  String get usageViewPlans => 'Plans';

  @override
  String get usageScope =>
      'Only transfers through the official Relay use this allowance. Local connections and your own Relay are separate.';

  @override
  String get usageNotEnabled =>
      'Usage tracking is not available yet. Your remaining allowance will appear here once it is enabled.';

  @override
  String get plAudioCdRequired =>
      'CDA files point to an audio CD. Open the track from a Windows optical drive with the original disc inserted.';

  @override
  String get plProtectedAudioUnsupported =>
      'This audio is encrypted. Protected Audible/AAX playback is not supported; choose an authorized unencrypted audio file.';

  @override
  String get tvSettingsDescription =>
      'Adjust playback, subtitles, appearance and sharing.\nOpen a setting for more options.';

  @override
  String get videoCacheTitle => 'Video cache';

  @override
  String get videoCacheDescription =>
      'Stores video indexes, recently watched video, and preloaded segments on this device. Kept when the app quits or restarts.';

  @override
  String get videoCacheSize => 'Cache limit';

  @override
  String get videoCacheLimitDescription =>
      'Least recently used video data is removed automatically when full.';

  @override
  String get videoCacheUsed => 'Cached data';

  @override
  String get videoCacheClear => 'Clear video cache';

  @override
  String get videoCacheClearTitle => 'Clear video cache?';

  @override
  String get videoCacheClearDescription =>
      'Removes cached indexes and video segments. Source videos and playback history are kept. Currently playing videos may briefly re-buffer.';

  @override
  String get videoCacheCleared => 'Video cache cleared.';

  @override
  String get videoCacheClearFailed =>
      'Could not clear the video cache. Try again.';

  @override
  String get videoCacheDisabled => 'Off';

  @override
  String get videoCacheUnavailable => 'Unavailable';

  @override
  String get videoCacheAuto => 'Automatic (recommended)';

  @override
  String get videoCacheAutoDescription =>
      'Adjusts to the free space on this device. Least recently used video data is removed automatically when full.';

  @override
  String get videoCacheFree => 'Free space on this device';

  @override
  String get videoCacheActiveLimit => 'Limit in effect';

  @override
  String get videoCacheLowSpace =>
      'This device is low on space, so the cache was reduced automatically.';

  @override
  String get videoCachePaused =>
      'This device is low on space, so caching is paused. Playback is not affected.';

  @override
  String get plInfoDynamicRange => 'Source dynamic range';

  @override
  String get plInfoVideoOutput => 'Display output';

  @override
  String get plInfoRenderer => 'Video renderer';

  @override
  String aiViewOn(String platform) {
    return 'View on $platform';
  }

  @override
  String aiViewOnPhone(String platform) {
    return 'View on $platform with your phone';
  }

  @override
  String aiViews(String count) {
    return '$count views';
  }

  @override
  String get aiInLibrary => 'In your library';

  @override
  String get aiJustOpened => 'Just opened';

  @override
  String get aiDownload => 'Download';

  @override
  String aiDownloadFrom(String platform) {
    return 'From $platform';
  }

  @override
  String get aiDownloadQuality => 'Quality';

  @override
  String get aiDownloadRecommended => 'Recommended, good for most screens';

  @override
  String get aiDownloadSharper => 'Sharper picture, larger file';

  @override
  String get aiDownloadSmall => 'Small file';

  @override
  String get aiDownloadSmallest => 'Smallest file';

  @override
  String get aiDownloadNoRoom => 'Too large for the download service';

  @override
  String get aiDownloadSubtitles => 'Subtitles';

  @override
  String get aiDownloadNoSubtitles => 'None';

  @override
  String get aiDownloadSaveTo => 'Saved to';

  @override
  String aiDownloadInSource(String source) {
    return 'Source “$source”';
  }

  @override
  String get aiDownloadServiceDecides => 'Chosen by the download service';

  @override
  String get aiDownloadAfterwards => 'When it is done';

  @override
  String get aiDownloadPlaysAfterwards => 'Plays right here';

  @override
  String get aiDownloadPlaysIfReachable =>
      'Plays once the App can reach the file';

  @override
  String get aiDownloadNote =>
      'The download service fetches and keeps the file on its side. It takes no space on this device.';

  @override
  String get aiDownloadStart => 'Let the service download';

  @override
  String aiDownloadStartSize(String size) {
    return 'Let the service download · about $size';
  }

  @override
  String get aiDownloadTv => 'Let the service download it to watch on TV';

  @override
  String aiDownloadRequest(String title) {
    return 'Download “$title”';
  }

  @override
  String aiDownloadRequestQuality(String title, String quality) {
    return 'Download “$title” in $quality';
  }

  @override
  String get aiDownloadHandedOver => 'The download service has it now.';

  @override
  String get aiDownloadQueued => 'Waiting at the download service';

  @override
  String get aiDownloadRunning => 'The download service is downloading';

  @override
  String aiDownloadRunningPercent(String percent) {
    return 'The download service is downloading: $percent';
  }

  @override
  String get aiDownloadFinishing => 'Almost done, putting the file together';

  @override
  String aiDownloadSince(String time) {
    return 'Started $time';
  }

  @override
  String get aiDownloadKeepsGoing =>
      'The download service keeps going, even when you close the App.';

  @override
  String get aiDownloadCancel => 'Cancel download';

  @override
  String get aiDownloadCannotCancel =>
      'To stop it, go to the download service.';

  @override
  String get aiDownloadUnreachable =>
      'The download service is not answering. The App will try again shortly.';

  @override
  String get aiDownloadSearching => 'Downloaded, looking for the file';

  @override
  String get aiDownloadReady => 'Ready to play';

  @override
  String get aiDownloadMissing => 'Downloaded, but not playable here yet';

  @override
  String get aiDownloadMissingHelp =>
      'The file is with the download service, and none of your sources has it. Add the folder that holds it as a source to play it here.';

  @override
  String get aiDownloadMissingTvHelp =>
      'The file is with the download service, and none of your sources has it. Add the folder that holds it as a source in OpenPlayX on a phone or computer.';

  @override
  String get aiDownloadAddSource => 'Add source';

  @override
  String get aiDownloadSearchAgain => 'Look again';

  @override
  String get aiDownloadFailed => 'Download failed';

  @override
  String aiDownloadFailedHelp(String platform) {
    return 'The download service could not get the video from $platform. You can try again later.';
  }

  @override
  String get aiDownloadNoSpace => 'The download service is out of space';

  @override
  String get aiDownloadNoSpaceHelp =>
      'Choose a smaller quality, or free up some space there.';

  @override
  String aiDownloadUseQuality(String quality, String size) {
    return 'Use $quality · about $size';
  }

  @override
  String get aiDownloadOtherQuality => 'Other quality';

  @override
  String get aiDownloadCancelled => 'Cancelled';

  @override
  String get aiDownloadCancelledHelp => 'The download service stopped it.';

  @override
  String get aiDownloadInterrupted => 'Interrupted';

  @override
  String get aiDownloadInterruptedHelp =>
      'The download service restarted or removed this download. Start it again.';

  @override
  String get aiDownloadAgain => 'Download again';

  @override
  String get aiDownloadLive =>
      'The download service cannot download live streams.';

  @override
  String get aiDownloadPlaylist =>
      'This is a playlist. Choose one of its videos.';

  @override
  String get aiDownloadTooLong =>
      'The video is longer than the download service allows.';

  @override
  String get aiDownloadTooLarge =>
      'The file is larger than the download service allows.';

  @override
  String get aiDownloadUnsupported =>
      'The download service does not support this video.';

  @override
  String get aiDownloadBusy =>
      'The download service is full. Try again when a download has finished.';

  @override
  String get aiDownloadServiceGone =>
      'This download service is no longer connected.';

  @override
  String get aiDownloadNoService => 'No download service available';

  @override
  String get aiDownloadNoServiceHelp =>
      'Connect one to download videos remotely.';

  @override
  String get aiDownloadNoServiceTvHelp =>
      'Connect one in OpenPlayX on a phone or computer to download videos and watch them on TV.';

  @override
  String get aiDownloadConnect => 'Connect';

  @override
  String get aiDownloadNeedsAuth => 'The download service needs authorization';

  @override
  String get aiDownloadNeedsAuthHelp => 'Authorize it, then download again.';

  @override
  String get aiDownloadAuthorize => 'Authorize';

  @override
  String get aiDownloadServiceOffline => 'Cannot reach the download service';

  @override
  String get aiDownloadServiceOfflineHelp =>
      'It may be switched off, or this device is not on its network.';

  @override
  String get aiDownloadTasks => 'Remote downloads';

  @override
  String get aiDownloadTasksEmpty => 'No remote downloads yet';

  @override
  String get aiDownloadTasksActive => 'In progress';

  @override
  String get aiDownloadTasksEnded => 'Finished';

  @override
  String get aiResultPages => 'Sources';

  @override
  String get aiResultFiles => 'Files in your sources';

  @override
  String get aiResultVideos => 'Videos online';

  @override
  String aiSourceNoAnswer(String source) {
    return '“$source” did not respond, so some results may be missing.';
  }

  @override
  String get aiRetrySource => 'Try this source again';

  @override
  String get aiWebQuotaReached =>
      'Today’s web searches are used up. You can search again tomorrow.';

  @override
  String get aiTryAnother => 'Try asking another way:';

  @override
  String get aiSuggestWeb => 'Find some open-source short films online';

  @override
  String aiVersionProgress(int position, int duration) {
    return 'Watched $position of $duration min';
  }

  @override
  String aiToolCallsSummary(int count) {
    return 'Tool calls · $count';
  }

  @override
  String get aiReasoningDetails => 'Reasoning';

  @override
  String get deviceEnrollmentTitle => 'Set up this device';

  @override
  String deviceEnrollmentCount(int used, int limit) {
    return 'Devices: $used/$limit';
  }

  @override
  String get deviceEnrollmentFull =>
      'Your device limit has been reached. Select a device to sign out and replace with this one.';

  @override
  String get deviceEnrollmentAvailable =>
      'You can continue on this device, or select an old device to replace.';

  @override
  String get deviceEnrollmentReplace => 'Replace selected device and continue';

  @override
  String get deviceEnrollmentContinue => 'Continue on this device';

  @override
  String get deviceEnrollmentConfirm =>
      'The selected device will be signed out and lose access. Its watch history stays, and this device will use its watch group.';

  @override
  String get deviceEnrollmentAuthRequired =>
      'Sign in again with a space administrator account to manage devices.';

  @override
  String get deviceEnrollmentRefresh => 'Refresh devices';

  @override
  String get spaceAutomaticSync => 'Automatic sync is on';

  @override
  String get spaceAutomaticSyncHint =>
      'Changes sync automatically in the background.';

  @override
  String get spaceSyncWaiting => 'Waiting to sync';

  @override
  String get spaceSyncWorking => 'Syncing';

  @override
  String get pairingDeviceHeading => 'Add a viewing device';

  @override
  String get pairingDevicePrepare =>
      'On the new device, choose Join an existing space and leave the QR code on screen.';

  @override
  String get pairingDeviceReview =>
      'Check the device name and choose its watch group. It joins only after you confirm.';

  @override
  String get pairingConnectorHeading => 'Connect your media services';

  @override
  String get pairingConnectorPrepare =>
      'In the Connector manager, open Settings → Space binding → Create pairing code. Keep the code on screen.';

  @override
  String get pairingConnectorReview =>
      'Check the Connector name before confirming. Its published media services will then be available to this Space.';

  @override
  String get pairingPrepare => 'Prepare on the other device';

  @override
  String get pairingConfirm => 'Review before confirming';

  @override
  String get pairingManual => 'Enter a pairing code instead';

  @override
  String get pairingCodeHint =>
      'Enter the 10-character code shown on the other device, or paste its pairing link. The other device shows how long the code is valid; if it expires, generate a new code there.';

  @override
  String get pairingReview => 'Next: review details';

  @override
  String get pairingScanHint =>
      'Scan the QR code shown on the other device. You will review the details before anything is added.';

  @override
  String get billingPrivacyPolicy => 'Privacy Policy';

  @override
  String get billingTermsOfUse => 'Terms of Use';

  @override
  String get accountDeleteTitle => 'Delete account';

  @override
  String get accountDeleteDescription =>
      'Permanently delete your account and sign out across devices.';

  @override
  String get accountDeleteConfirmBody =>
      'Your OpenPlayX account will be permanently deleted and signed out on all devices. Cancel any active subscription separately in the App Store, Google Play, or on the website where you subscribed.';

  @override
  String get accountDeleteConfirmAction => 'Delete permanently';

  @override
  String get accountDeleteSignInAgain =>
      'To protect your account, sign in to it again. It will be deleted right after you sign in.';

  @override
  String get spacePasswordTitle => 'Space password';

  @override
  String get spacePasswordSetup => 'Set space password';

  @override
  String get spacePasswordUnlock => 'Unlock space';

  @override
  String get spacePasswordChange => 'Change space password';

  @override
  String get spacePasswordHint =>
      'Optional. Use at least 12 characters to unlock supported saved service credentials on new devices. Your space password is not sent to the server.';

  @override
  String get spacePasswordUnlockHint =>
      'Enter your space password once to unlock saved service passwords on this device.';

  @override
  String get spacePasswordConfirm => 'Confirm space password';

  @override
  String get spacePasswordPrevious => 'Current space password';

  @override
  String get spacePasswordInvalid =>
      'The password is incorrect, or the encrypted backup has changed. Please try again.';

  @override
  String get spacePasswordLength =>
      'Use at least 12 characters and no more than 1,024 bytes (UTF-8).';

  @override
  String get spacePasswordMismatch => 'The passwords do not match.';

  @override
  String get spacePasswordForgot => 'Forgot space password';

  @override
  String get spacePasswordReset => 'Reset space password';

  @override
  String get spacePasswordResetWarning =>
      'Resetting replaces the encryption key. Saved encrypted service credentials will need to be entered again; library and watch history remain. You must sign in to the linked email account again.';

  @override
  String get spacePasswordLegacyMissing =>
      'This device does not hold the existing encryption key. Get access from an existing device, or reset with your linked email account and enter service credentials again.';

  @override
  String get spacePasswordFailed =>
      'Check your connection and try again. If another device changed the password, reopen this page.';

  @override
  String get spacePasswordRemember =>
      'Keep this password. There is no separate recovery key. If no device can unlock the space, a linked email account can reset it, but saved service credentials must be entered again.';

  @override
  String get spacePasswordSpaceId => 'Space ID';

  @override
  String get spacePasswordRecoverHint =>
      'If you linked an email, sign in with it. Otherwise, enter the Space ID and space password. Find the Space ID in Space settings.';

  @override
  String get spacePasswordLegacyRecovery => 'Legacy recovery key';

  @override
  String get spacePasswordSkip => 'Not now';

  @override
  String get spacePasswordSkipHint =>
      'New devices need a password or token for each service. This device can remember them.';

  @override
  String get extLocalToken => 'Token on this device';

  @override
  String get extLocalTokenHint =>
      'This token stays on this device. You can use the service without your space password.';

  @override
  String get spacePasswordAnonymousSkipHint =>
      'Without linked email or a space password, losing all joined devices means this space cannot be recovered. You can link email later in space settings.';

  @override
  String get sourceAuthentication => 'Authentication';

  @override
  String get sourceAccountAndPassword => 'Username and password';

  @override
  String sourceReuseSignInTitle(String host) {
    return 'Use the saved sign-in for $host?';
  }

  @override
  String get sourceReuseSignInHelp =>
      'The address points to another host, or the connection method changed. If this is still your own server, keep the current sign-in. If you are not sure, enter the password again.';

  @override
  String get sourceReuseSignInUse => 'Keep the sign-in';

  @override
  String get sourceReuseSignInAgain => 'Enter password';

  @override
  String get errPasswordForNewAddress =>
      'No saved sign-in works at this address. Enter the password, then connect.';

  @override
  String get sourceGuestAccess => 'Guest access';

  @override
  String get sourceAddressDnsFailed =>
      'Could not resolve this hostname. Check the spelling or try the server IP address.';

  @override
  String get sourceAddressProtocolMismatch =>
      'This address did not respond as the selected source type. Check the address and port.';

  @override
  String get sourceSftpFingerprint => 'SSH host key fingerprint (optional)';

  @override
  String get sourceSftpFingerprintInvalid =>
      'Enter an OpenSSH SHA256 host key fingerprint.';

  @override
  String get sourceSftpFingerprintMismatch =>
      'The SSH host key does not match the configured fingerprint. Verify the server identity.';

  @override
  String get flowNext => 'Continue';

  @override
  String get flowDetails => 'Learn more';

  @override
  String get flowEmailTitle => 'What’s your email?';

  @override
  String get flowEmailHint => 'We’ll email you a verification code.';

  @override
  String get flowCodeTitle => 'Check your email';

  @override
  String get flowAccountTitle => 'Choose a login password';

  @override
  String get flowAccountHint =>
      'At least 12 characters, to sign in to your account.';

  @override
  String get flowSyncTitle => 'Sync your service passwords?';

  @override
  String get flowSyncHint =>
      'Used to recover this space and unlock saved service credentials on new devices—separate from your email login password.';

  @override
  String get flowEnableSync => 'Enable password sync';

  @override
  String get flowNewTitle => 'Choose a space password';

  @override
  String get flowNewHint =>
      'At least 12 characters. Used for space recovery on new devices, separate from your email login password.';

  @override
  String get flowConfirmTitle => 'Enter it once more';

  @override
  String get flowConfirmHint => 'Enter your new space password again.';

  @override
  String get flowUnlockTitle => 'Unlock saved service passwords';

  @override
  String get flowUnlockHint => 'You only need to unlock once on this device.';

  @override
  String get flowCurrentTitle => 'Enter your current space password';

  @override
  String get flowCurrentHint => 'Verify it, then choose a new password.';

  @override
  String get flowResetTitle => 'Start password sync again?';

  @override
  String get flowResetHint =>
      'You’ll need to enter service passwords again. Your library and watch history stay.';

  @override
  String get flowResetContinue => 'Continue to verify account';

  @override
  String get flowResetVerify => 'Verify your email account';

  @override
  String get flowResetVerifyHint => 'Enter your account login password.';

  @override
  String get flowSpaceIdTitle => 'Enter your space ID';

  @override
  String get flowSpaceIdHint =>
      'Find it in Space settings on your original device.';

  @override
  String get flowPasswordSaved => 'Password sync enabled';

  @override
  String get flowPasswordChanged => 'Space password changed';

  @override
  String get flowPasswordReset => 'Space password reset';

  @override
  String get flowPasswordUnlocked => 'This device is unlocked';

  @override
  String get flowAnonymousWarning =>
      'If you skip the password, keep a joined device. Without email or a password, losing all devices means you cannot recover this space.';

  @override
  String get flowNotNow => 'Not now';

  @override
  String flowStep(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get flowSyncOff => 'Password sync off';

  @override
  String get flowSyncOn => 'Password sync on';

  @override
  String get flowDeviceLocked => 'Unlock on this device';

  @override
  String get spaceHomeIdentity => 'My space';

  @override
  String get spaceHomeDaily => 'Use on your devices';

  @override
  String get spaceHomeManage => 'Manage your space';

  @override
  String get spaceHomeDevicesHint => 'View devices in this space';

  @override
  String get spaceHomeMediaHint =>
      'Choose media sources to share and browse shared media';

  @override
  String get spaceHomeRemoteHint =>
      'Manage home Connectors, shared services and Relay usage';

  @override
  String get spaceHomeAccountHint => 'Manage email and sign-in';

  @override
  String get spaceRemotePurpose => 'Reach home services while away';

  @override
  String get spaceRemoteHint =>
      'Bind your home Connector, then use the services it publishes.';

  @override
  String get spaceConnectorMeaning =>
      'Connector connects to your home services';

  @override
  String get spaceConnectorMeaningHint =>
      'Connects home services such as your NAS to this space.';

  @override
  String get spaceRelayMeaning => 'Relay provides the remote path';

  @override
  String get spaceRelayMeaningHint =>
      'Forwards connections between the app and Connector; the node is selected automatically.';

  @override
  String get spaceRemoteEmpty => 'No home device connected yet';

  @override
  String get spaceRemoteEmptyHint =>
      'Follow the steps below to install and bind Connector on your home computer or NAS.';

  @override
  String get spaceDiagramPhone => 'Your phone';

  @override
  String get spaceDiagramForward => 'Remote forwarding';

  @override
  String get spaceDiagramHome => 'At home';

  @override
  String get spaceDiagramConnect => 'Connects services';

  @override
  String get spaceDiagramServices => 'Home services';

  @override
  String get spaceDiagramAutomatic => 'Relay node is selected automatically';

  @override
  String get spaceDiagramAccessible =>
      'Remote access: your phone app connects through Relay to your home Connector to access files or use download services. The Relay node is selected automatically.';

  @override
  String get spaceDiagramExamples => 'Files / Media / Downloads';

  @override
  String get spaceConnectorDownload => 'Download and install Connector';

  @override
  String get spaceConnectorDownloadStep => '1. Download and install Connector';

  @override
  String get spaceConnectorBindStep => '2. Bind to this Space';

  @override
  String get spaceConnectorDownloadFailed =>
      'Could not open the download page. Please try again.';

  @override
  String get spaceConnectorAdd => 'Add Connector';

  @override
  String get spaceAddDeviceHint => 'Scan the QR code shown on the new device.';

  @override
  String get spaceReviewDevice => 'Review device';

  @override
  String get spaceDeviceGroupQuestion => 'Which group should this device use?';

  @override
  String get spaceDeviceNewGroup => 'Create a watch group';

  @override
  String get spaceDeviceConfirm => 'Confirm and add device';

  @override
  String get spaceDeviceApproved =>
      'Device approved. It will join automatically.';

  @override
  String get syncSpaceJoining => 'Approval received. Setting up this device…';

  @override
  String get spacePairingUnavailable =>
      'This request is no longer available. Ask the new device for a fresh code.';

  @override
  String get spacePairingKeyMismatch =>
      'The QR code and request do not match. Ask the new device for a fresh code.';

  @override
  String get spaceRemoteStatusUnavailable => 'Couldn’t load Connector status';

  @override
  String get spaceRemoteNoPublishedServices => 'No active services';

  @override
  String get spaceRemoteServicesPublished => 'Home services published';

  @override
  String get spaceRemotePublishedHint =>
      'Test a published service from another network to check remote access.';

  @override
  String get spaceRemoteSetupTitle => 'Set up a Connector';

  @override
  String get spaceRemoteInstallStepHint =>
      'Install and start Connector on a device that stays on at home.';

  @override
  String get spaceRemoteBindStepHint =>
      'Scan the QR code or enter the pairing code shown by Connector.';

  @override
  String get spaceRemotePublishStep => '3. Publish a service';

  @override
  String get spaceRemotePublishStepHint =>
      'In the Connector manager, add and enable the services you want to share. Then refresh this page.';

  @override
  String get spaceRemoteHowItWorks => 'How remote access works';

  @override
  String get spaceRemoteMediaAccess => 'Media access';

  @override
  String get spaceRemoteMediaAccessHint =>
      'Play from your library as usual. OpenPlayX uses a direct connection when available and Relay for published sources when needed.';

  @override
  String get spaceRemoteServiceAccess => 'API / MCP access';

  @override
  String get spaceRemoteServiceAccessHint =>
      'Open a published MCP service in Settings → Plugins → MCP extensions to check its connection.';

  @override
  String get spaceRemoteOtherServices => 'Other published services';

  @override
  String get spaceRemoteConnectorStatus => 'Connector status';

  @override
  String get spaceRemoteNoRelayReport => 'No Relay connection reported yet.';

  @override
  String spaceRemoteLastRelayReport(String time) {
    return 'Last Relay report $time';
  }

  @override
  String get diagTitle => 'Diagnostics';

  @override
  String get diagHealth => 'System health';

  @override
  String get diagChecking => 'Checking…';

  @override
  String diagIssues(int count) {
    return 'Items needing attention: $count';
  }

  @override
  String get diagNoIssues => 'No issues in verified checks';

  @override
  String get diagNoVerifiedIssues => 'Waiting for verified results';

  @override
  String diagLastChecked(String time) {
    return 'Checked $time';
  }

  @override
  String diagLastSync(String time) {
    return 'Last sync attempt: $time';
  }

  @override
  String get diagPlaybackIssue => 'Playback and access';

  @override
  String get diagSources => 'Media sources';

  @override
  String get diagSync => 'Space sync';

  @override
  String get diagPlayerStorage => 'Player and storage';

  @override
  String get diagExternal => 'AI and external services';

  @override
  String get diagHealthy => 'Normal';

  @override
  String get diagAttention => 'Needs attention';

  @override
  String get diagUnavailable => 'Unavailable';

  @override
  String get diagUnconfigured => 'Not configured';

  @override
  String get diagUnknown => 'Unknown';

  @override
  String get diagRecorded =>
      'Based on the latest status available to this device.';

  @override
  String get diagUnchecked => 'The latest status has not been verified.';

  @override
  String get diagTimeout =>
      'The check timed out. Try again or review the connection settings.';

  @override
  String get diagCheckFailed => 'The check could not confirm a cause.';

  @override
  String get diagAccessDenied =>
      'Access was denied. Review the source permissions or sign in again.';

  @override
  String get diagFileMissing => 'The requested media could not be found.';

  @override
  String get diagNoRoute => 'The requested connection route is unavailable.';

  @override
  String get diagSyncPending => 'This device has changes waiting to sync.';

  @override
  String get diagSyncFailed => 'The last sync reported a problem.';

  @override
  String get diagSpaceKey =>
      'Unlock the Space on this device to sync protected data.';

  @override
  String get diagProfile =>
      'The Relay profile could not be loaded or has expired.';

  @override
  String get diagRelayConfigured =>
      'A Relay route is configured. Live reachability has not been verified.';

  @override
  String get diagPaymentIssue => 'The subscription reported a payment issue.';

  @override
  String get diagLowDisk => 'Available device storage is low.';

  @override
  String get diagUnknownDisk =>
      'Playback is supported. Storage capacity is unavailable on this device.';

  @override
  String get diagUnsupportedPlayer =>
      'This device has no supported playback engine.';

  @override
  String get diagFolderReachable =>
      'Could list the source folder using your current access.';

  @override
  String diagConfiguredCount(int count) {
    return 'Configured: $count';
  }

  @override
  String diagPending(int count) {
    return 'Pending changes: $count';
  }

  @override
  String diagDisk(String amount) {
    return 'Available on this device: $amount GB';
  }

  @override
  String diagQuota(String amount) {
    return 'Relay allowance remaining: $amount GB';
  }

  @override
  String get diagSourceHint =>
      'Folder checks are available for supported direct sources. Remote and cloud sources use their most recent recorded status.';

  @override
  String get diagCheckFolder => 'Verify';

  @override
  String get diagRetrySync => 'Retry sync';

  @override
  String get diagOpenSettings => 'Open related settings';

  @override
  String get diagTechnical => 'Technical details';

  @override
  String get diagReport => 'Report and feedback';

  @override
  String get diagReportHint => 'Preview, copy, or attach a diagnostic report.';

  @override
  String get diagReportPreview => 'Preview report';

  @override
  String get diagPrivacy =>
      'The report includes check results and timestamps. It excludes source names, paths, addresses, credentials, and media content.';

  @override
  String get diagEnvironment => 'Include app and OS versions';

  @override
  String get diagSaveReport => 'Save JSON report';

  @override
  String get diagExportFailed => 'Could not export the report. Try again.';

  @override
  String get diagFeedbackPrivacy =>
      'OpenPlayX sends your message and any selected report when you choose Send. Keep private details out of your message.';

  @override
  String get diagReproSteps => 'Steps to reproduce (optional)';

  @override
  String get diagAttach => 'Attach diagnostic report';

  @override
  String diagLastObserved(String time) {
    return 'Last Relay report: $time';
  }

  @override
  String get diagConnectorReported =>
      'A Connector reported a Relay node. Live reachability has not been verified.';

  @override
  String get diagRecheckMedia => 'Check this media again';

  @override
  String get diagRetryPlayback => 'Return and retry playback';

  @override
  String get diagMediaAccess => 'File access';

  @override
  String get diagDirectPath => 'Direct path';

  @override
  String get diagRelayPath => 'Relay path';

  @override
  String get diagDecoder => 'Decoding';

  @override
  String get diagFileReachable =>
      'The source listed this item or the device opened the local file.';

  @override
  String get diagDirectReachable =>
      'The direct endpoint answered with its paired identity.';

  @override
  String get diagDirectUnavailable =>
      'Could not verify the direct endpoint from this device.';

  @override
  String get diagRelayEntryReachable =>
      'The Relay entry passed the TLS check. Media access still needs verification.';

  @override
  String get diagRelayEntryUnavailable =>
      'The Relay entry could not be reached or verified.';

  @override
  String get diagConnectorRecent =>
      'The Connector recently reported its Relay node.';

  @override
  String get diagConnectorStale =>
      'A Connector has not reported its Relay node recently. Check the server if playback is affected.';

  @override
  String get diagSyncConflict =>
      'A configuration change conflicts with another change. Review it in Space sync.';

  @override
  String get diagCodecUnverified =>
      'Codec compatibility can only be verified by opening the media in the player.';

  @override
  String get diagCompatibilityTried =>
      'The player already tried a second decoding engine.';

  @override
  String get diagProtectedMedia =>
      'This media requires an audio disc or uses unsupported copy protection.';

  @override
  String get diagExternalVerified =>
      'The model directory or tool list confirmed the configured capability.';

  @override
  String get diagExternalIncompatible =>
      'The service responded, but its model directory or tool list did not match the configuration.';

  @override
  String get diagNetworkUnavailable =>
      'The source could not be reached over the current connection.';

  @override
  String get diagCodecs => 'Detected codecs';

  @override
  String get diagCodecIdentified =>
      'The file metadata identified these codecs. The playback engine still needs to verify decoding.';

  @override
  String get remotePlatformForgotPassword => 'Forgot password?';

  @override
  String get remotePlatformForgotPasswordHelp =>
      'In-app password reset is not available yet. If you linked Google or Apple, sign in with that provider. To recover a Space, you can also join from another device or use your Space password or recovery key.';

  @override
  String get remotePlatformEmailAlreadyRegistered =>
      'This email is already registered. You can switch directly to sign in.';

  @override
  String get remotePlatformSwitchToLogin => 'Switch to sign in';

  @override
  String get syncFailureUnavailable =>
      'Unable to reach the sync service right now. Check your network and try again. Cached data is kept on this device.';

  @override
  String get syncFailureNetwork =>
      'Network connection failed while syncing. Check your network and try again.';

  @override
  String get syncFailureStorageFull =>
      'This Space’s storage is full, so new changes can’t sync for now. They are kept on this device and sync automatically once there is room.';

  @override
  String get syncFailureAuth =>
      'Your sync session expired or needs verification. Please sign in or re-verify this device.';

  @override
  String get syncContinueLocal => 'Continue with local / cached media';

  @override
  String get spaceNotJoinedStatus => 'Not in a Space';

  @override
  String get pairingApproveAdminRequired =>
      'Only a Space administrator can add devices. Approve from an admin device or ask your Space admin for help.';

  @override
  String get pairingScanUnsupportedTv =>
      'QR scanning is unavailable on TV devices. Enter the pairing code manually below.';

  @override
  String get pairingScanUnsupportedPlatform =>
      'QR scanning is not supported on this platform. Enter the pairing code manually below.';

  @override
  String get pairingScanErrorPermission =>
      'Camera permission was denied. Allow camera access in system settings, choose a QR image below, or go back to enter the pairing code manually.';

  @override
  String get pairingScanErrorUnsupported =>
      'No usable camera was detected on this device or simulator. Choose a QR image below, or go back to enter the pairing code manually.';

  @override
  String get pairingScanBackToManual => 'Go back to enter code manually';

  @override
  String get syncCoverageSummaryAutoTitle => 'Syncs automatically';

  @override
  String get syncCoverageSummaryAutoBody =>
      'Network shares and media servers (Jellyfin, Emby, Plex): connection settings, encrypted credentials, library catalog, and watch history within the same watch group.';

  @override
  String get syncCoverageSummaryReloginTitle => 'Sign in again on each device';

  @override
  String get syncCoverageSummaryReloginBody =>
      'Cloud drives sync their account and folder setup, but sign-in authorization stays per device.';

  @override
  String get syncCoverageSummaryLocalTitle => 'Stays on this device only';

  @override
  String get syncCoverageSummaryLocalBody =>
      'Local folders and files on this device are never uploaded or synced.';

  @override
  String get syncCoverageDetailsTitle => 'Full sync table & details';

  @override
  String get syncSpaceRolesPending => 'Pending sync confirmation';

  @override
  String get spaceRemotePlainIntro =>
      'Access and stream your home media library while you are away from home. Follow the setup steps below to connect your home server.';

  @override
  String get spaceRemoteStepDone => 'Done';

  @override
  String get spaceRemoteStepPending => 'Not done';

  @override
  String get spaceRemoteBindDoneHint =>
      'Bound to this Space. You can bind another Connector if needed.';

  @override
  String get removeSource => 'Remove source';

  @override
  String removeSourceTitle(String name) {
    return 'Remove source \"$name\"?';
  }

  @override
  String get removeSourceWillClearTitle => 'Removed from OpenPlayX';

  @override
  String get removeSourceWillKeepTitle => 'Your files stay safe';

  @override
  String removeSourceClearConnectionItems(int fileSources) {
    String _temp0 = intl.Intl.pluralLogic(
      fileSources,
      locale: localeName,
      other:
          'Saved connection, sign-in, and $fileSources folders’ library records.',
      one: 'Saved connection, sign-in, and 1 folder’s library records.',
      zero: 'Saved connection and sign-in.',
    );
    return '$_temp0';
  }

  @override
  String removeSourceActiveWorkNote(int playing, int running) {
    return 'Ongoing playback ($playing) and tasks ($running) will finish normally.';
  }

  @override
  String removeSourceClearFileSourceItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items’ library records and watch progress.',
      one: '1 item’s library record and watch progress.',
      zero: 'Library records for this folder.',
    );
    return '$_temp0';
  }

  @override
  String get removeSourceKeepFilesDetail =>
      'Your original media files will not be touched.';

  @override
  String get sourceCommonSection => 'Common sources';

  @override
  String get scopeOverlapTitle => 'Folder range overlaps';

  @override
  String scopeOverlapExact(String name, String path) {
    return 'Already added as \"$name\" ($path).';
  }

  @override
  String scopeOverlapCoveredBy(String name, String path) {
    return 'Already covered by parent folder \"$name\" ($path).';
  }

  @override
  String scopeOverlapCovers(String name, String path) {
    return 'Contains already added subfolder \"$name\" ($path).';
  }

  @override
  String scopeOverlapMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more overlapping folders',
      one: '1 more overlapping folder',
    );
    return '$_temp0';
  }

  @override
  String get scopeOverlapReuse => 'Reuse existing';

  @override
  String get scopeOverlapAdjust => 'Adjust selection';

  @override
  String get scopeOverlapContinue => 'Import anyway';

  @override
  String get scanProgressTitle => 'Scanning folder';

  @override
  String get scanProgressDoneTitle => 'Scan complete';

  @override
  String get scanProgressFailedTitle => 'Scan failed';

  @override
  String get scanProgressScanningHint =>
      'Videos appear as they are found. You can start browsing now or continue in the background.';

  @override
  String get scanProgressDoneEmptyHint =>
      'No supported video files were found in this folder yet.';

  @override
  String get scanProgressStartBrowsing => 'Start browsing';

  @override
  String get scanProgressContinueInBackground => 'Continue in background';

  @override
  String get localChangeFolder => 'Change folder';

  @override
  String get localSelectedFolderLabel => 'Selected folder';

  @override
  String get localFolderPickCancelled =>
      'Folder selection was cancelled. Tap above to choose a folder.';

  @override
  String get localFolderPermissionDenied =>
      'Permission to access this folder was denied. Allow storage access in system settings and try again.';

  @override
  String get localFolderNoVideos =>
      'No supported video files were found in this folder. You can choose another folder or add videos later.';

  @override
  String get cloudSignInHelpOneDrive =>
      'Read-only access. Choose the root folder below. To fully disconnect OneDrive, also remove this app in your Microsoft account permissions.';

  @override
  String get cloudSignInHelpGoogleDrive =>
      'Read-only access to Google Drive. Choose the root folder below after signing in. To fully revoke access, also remove this app in your Google Account permissions.';

  @override
  String get cloudSignInHelpDropbox =>
      'Read-only access to Dropbox. Choose the root folder below after signing in. To fully revoke access, also remove this app in your Dropbox Connected Apps settings.';

  @override
  String get cloudDisconnectHelpOneDrive =>
      'Removes this source with its library records and the sign-in saved on this device. Playback from it stops; the files in your drive stay untouched. Also remove this app in your Microsoft account permissions to revoke the platform grant.';

  @override
  String get cloudDisconnectHelpGoogleDrive =>
      'Removes this source with its library records and the sign-in saved on this device. Playback from it stops; the files in your drive stay untouched. Also remove this app in your Google Account permissions to revoke the platform grant.';

  @override
  String get cloudDisconnectHelpDropbox =>
      'Removes this source with its library records and the sign-in saved on this device. Playback from it stops; the files in your drive stay untouched. Also remove this app in your Dropbox Connected Apps settings to revoke the platform grant.';

  @override
  String get cloudAuthStatusUnauthorized => 'Not authorized';

  @override
  String get cloudAuthStatusAuthorizing => 'Authorizing…';

  @override
  String get cloudAuthStatusAuthorized => 'Authorized';

  @override
  String get cloudAuthStatusExpired => 'Expired or revoked';

  @override
  String get cloudReauthorizeAction => 'Reauthorize';

  @override
  String cloudAuthorizedAccount(String account) {
    return 'Account: $account';
  }

  @override
  String get cloudFolderSelectPrompt =>
      'Authorization complete. Select a folder below to limit access, or save now to use all files.';

  @override
  String get cloudUseAllFiles => 'Use all files (root)';

  @override
  String get webdavPresetRequiredAccountHelp =>
      'Required. Enter the account for this WebDAV service.';

  @override
  String get webdavPresetRequiredPasswordHelp =>
      'Required. Enter the WebDAV app password.';

  @override
  String webdavPresetUrlExample(String url) {
    return 'Example URL: $url';
  }

  @override
  String get webdavPresetCredentialsRequired =>
      'Enter the WebDAV username and password.';

  @override
  String get s3AccessModeLabel => 'Access mode';

  @override
  String get s3ModeCredentials => 'Credentials';

  @override
  String get s3ModePublic => 'Public access';

  @override
  String get s3ModeCredentialsHelp =>
      'Requires Access Key ID and Secret Access Key to sign requests.';

  @override
  String get s3ModePublicHelp =>
      'For public-read buckets. No access keys are required or sent.';

  @override
  String get s3AccessKeyHelp =>
      'Required. Identifies your S3 account or IAM user.';

  @override
  String get s3SecretKeyHelp =>
      'Private access key used to sign requests (required).';

  @override
  String get s3AccessKeyRequired => 'Enter Access Key ID.';

  @override
  String get s3SecretKeyRequired => 'Enter Secret Access Key.';

  @override
  String get plexSignedInAccount => 'Signed-in Plex account';

  @override
  String get plexConnectDisabledSignIn =>
      'Sign in to your Plex account first to enable connecting.';

  @override
  String get plexConnectDisabledSelectServer =>
      'Select a Plex server above to enable connecting.';

  @override
  String get plUnmute => 'Unmute';

  @override
  String get plErrorNetworkTitle => 'Network connection failed';

  @override
  String get plErrorNetworkHint =>
      'Check your network or server connection and try again.';

  @override
  String get plErrorAuthTitle => 'Sign-in expired or access denied';

  @override
  String get plErrorAuthHint =>
      'Sign in to this source again or check your file permissions.';

  @override
  String get plErrorNotFoundTitle => 'File not found';

  @override
  String get plErrorNotFoundHint =>
      'The file may have been moved, renamed, or deleted. Go back to choose another source.';

  @override
  String get plErrorFormatTitle => 'Unsupported format or codec';

  @override
  String get plErrorFormatHint =>
      'This player could not decode the video format. Try another version or run diagnostics.';

  @override
  String get plErrorFallbackHint =>
      'You can retry playback, return to details to switch sources, or run diagnostics.';

  @override
  String get plErrorBackToDetail => 'Back to details';

  @override
  String get extVideoSearchEntry => 'External video search';

  @override
  String get extDownloadTasksTitle => 'Video download tasks';

  @override
  String get extDownloadTasksEmpty => 'No video download tasks yet.';

  @override
  String get extCreateDownloadTask => 'Create download task';

  @override
  String get extTransferAwaitingPath =>
      'Transfer completed, waiting for an accessible path';

  @override
  String get extTransferPlayNow => 'Play now';

  @override
  String get extTransferAddToLibrary => 'Add to library';

  @override
  String get extTransferViewDetails => 'Details';

  @override
  String get extTransferTargetSource => 'Target source';

  @override
  String get extTransferTargetFolder => 'Target folder';

  @override
  String extTransferLeftover(String path) {
    return 'An unfinished file was left on the server: $path';
  }

  @override
  String get aiStageConnecting => 'Connecting';

  @override
  String get aiStageDownloading => 'Downloading';

  @override
  String get aiStageWriting => 'Writing';

  @override
  String get aiStageComplete => 'Completed';

  @override
  String get assistantAdvancedSettingsHint =>
      'Chat model and voice transcription are configured independently.';

  @override
  String get advancedModeCloud => 'Current: Cloud service';

  @override
  String advancedModeCustom(String model) {
    return 'Current: Custom API · $model';
  }

  @override
  String get aiTabCustomApi => 'Custom API';

  @override
  String get aiEnableCustomApi => 'Enable custom API';

  @override
  String get aiSettingsApplied => 'Saved and active.';

  @override
  String get statusBuiltInSupported => 'Built-in';

  @override
  String get statusInstanceConfigured => 'Connection configured';

  @override
  String get statusNoInstanceConfigured => 'No connection';

  @override
  String get statusCurrentlyAvailable => 'Available now';

  @override
  String get plgLocalModelNotInstalled => 'Local model not installed';

  @override
  String get plgInstallOrConfigure => 'Install / Configure';

  @override
  String get asrProtocolOpenAiHint =>
      'Required: Service URL and Model. Uses /audio/transcriptions (access token optional for self-hosted servers).';

  @override
  String get asrProtocolOpenPlayXHint =>
      'Required: Service URL and Model. Uses OpenPlayX /v1/capabilities and /v1/transcription-jobs API.';

  @override
  String get asrServiceModelRequired => 'Enter a model name.';

  @override
  String get asrServiceLanguageInvalid =>
      'Enter \'auto\' or a 2-3 letter language code (e.g. zh, en).';

  @override
  String get asrServiceTestOk => 'Connection test passed. Tap Save to apply.';

  @override
  String get asrServiceTestUnauthorized =>
      'Authentication failed. Check your access token.';

  @override
  String get asrServiceTestModelMissing =>
      'Connected, but the specified model is not available on this service.';

  @override
  String get asrServiceTestUnreachable =>
      'Could not reach the service. Check the URL and network.';

  @override
  String get asrServiceTestTimeout => 'Connection timed out. Try again later.';

  @override
  String get asrServiceTestTlsFailed => 'TLS certificate verification failed.';

  @override
  String get asrServiceTestFailed =>
      'Connection test failed. Check the protocol, URL, and credentials.';

  @override
  String get asrModeReady => 'Ready';

  @override
  String get asrModeNeedDownload => 'Model download required';

  @override
  String get asrModeNeedConfig => 'Service setup required';

  @override
  String get pluginSetupSteps => 'Setup steps';

  @override
  String get tmdbGoogleSignIn => '1. Sign in to TMDB with Google';

  @override
  String get tmdbGoogleSignInHint =>
      'Sign in in your browser, then return here. Skip this step if you’re already signed in.';

  @override
  String get tmdbRequestToken => '2. Request and copy the token';

  @override
  String get tmdbRequestTokenHint =>
      'Open TMDB API Settings and copy your API Read Access Token once it’s available.';

  @override
  String get tmdbPasteToken => '3. Paste and verify the token';

  @override
  String get tmdbPasteTokenHint =>
      'Paste it into the TMDB read access token field above, then select Verify and save.';

  @override
  String get tmdbTabCustomToken => 'Custom token (Direct)';

  @override
  String get tmdbEnableCustomToken => 'Enable custom token';

  @override
  String get followSystemOrientationDescription =>
      'When off, playback stays in the current screen orientation instead of auto-rotating; you can still rotate manually in the player. Takes effect immediately (manual rotation holds for the current playback).';

  @override
  String get videoCacheEmptyHint => 'No cached video data to clear.';

  @override
  String videoCacheClearedDetail(String freed, String remaining) {
    return 'Freed $freed, remaining $remaining.';
  }

  @override
  String get subtitleDefaultLanguageDescription =>
      'Only affects automatic subtitle selection (separate from App UI language). \"System\" follows the device language. If no match is found, falls back to forced or default tracks, otherwise turns subtitles off.';

  @override
  String get subtitleSizePreviewLabel => 'Preview';

  @override
  String get subtitleSizePreviewSample => 'Subtitle preview · 字幕效果预览';

  @override
  String get updateAppTitle => 'App updates';

  @override
  String get updateNotChecked => 'Tap to check for new versions.';

  @override
  String get userFeedbackContextTitle => 'Diagnostic context';

  @override
  String get userFeedbackDraftRestored =>
      'Draft preserved. It will clear after submission.';

  @override
  String get diagHealthyWithOthers =>
      'Checked items are healthy; some items are unchecked or not configured.';

  @override
  String get diagNoCheckedItems =>
      'No verified healthy items yet; some items are unchecked or not configured.';

  @override
  String diagCountHealthy(int count) {
    return 'Healthy $count';
  }

  @override
  String diagCountIssues(int count) {
    return 'Issues $count';
  }

  @override
  String diagCountUnknown(int count) {
    return 'Unchecked $count';
  }

  @override
  String diagCountUnconfigured(int count) {
    return 'Not configured $count';
  }

  @override
  String get diagVerifyAllSources => 'Verify all sources';

  @override
  String diagVerifyingSourcesProgress(int completed, int total) {
    return 'Verifying $completed/$total…';
  }

  @override
  String get diagExternalServices => 'Configured external services';

  @override
  String get remotePlatformLoginOrRegister => 'Sign in or register with email';

  @override
  String get remotePlatformNetworkRetry =>
      'Network unavailable. Check your connection and try again.';

  @override
  String syncSpaceExpiresIn(String remaining) {
    return 'Code expires in $remaining. No data is shared until an existing device approves.';
  }

  @override
  String get syncSpaceExpiresFallback =>
      'This pairing code is time-limited. No data is shared until an existing device approves.';

  @override
  String get welcomeSyncRecoveryTitle => 'Resume space sync';

  @override
  String get welcomeSyncRecoveryAction => 'Retry sync recovery';

  @override
  String get spacePasswordSpaceIdRequired => 'Please enter the Space ID.';

  @override
  String get sourceVerifyAction => 'Verify';

  @override
  String get sourceRepairAction => 'Fix';

  @override
  String get browseFullPathTitle => 'Full path';

  @override
  String get browseViewFullPath => 'View full path';

  @override
  String get savedConnectionIndexOnlyHelp =>
      'Select a saved connection to choose a folder. Scanning only builds an index and does not download or modify your files.';

  @override
  String scanScopeCurrentTarget(String path) {
    return 'Target path: $path';
  }

  @override
  String get smbUnsupportedPortInline =>
      'Only standard SMB port 445 is supported right now. Remove the custom port, e.g. 192.168.1.10 or smb://192.168.1.10/Movies.';

  @override
  String get remoteRelayLastCheck => 'Relay status check';

  @override
  String remoteRelayLastCheckedAt(String time) {
    return 'Last checked: $time';
  }

  @override
  String get remoteRelayNotChecked =>
      'Not checked yet. Refresh to check Relay status.';

  @override
  String get remoteRelayUnconfigured =>
      'Relay is not configured for this Space.';

  @override
  String get remoteRelayCheckFailed => 'Check failed. Refresh to try again.';

  @override
  String billingRelayRemaining(String amount) {
    return '$amount GB remaining';
  }

  @override
  String get homeSyncOfflineLocalEmpty =>
      'Sync is unavailable right now. Your space settings are kept—you can open a local video file to play.';

  @override
  String get librarySearchNoResultsHint =>
      'Try a different keyword or clear the search to browse your library.';

  @override
  String get libraryBrowseAllMovies => 'All movies';

  @override
  String get libraryBrowseAllShows => 'All TV shows';

  @override
  String get libraryBrowseUnwatched => 'Unwatched';

  @override
  String get libraryBrowseByGenre => 'By genre';

  @override
  String get libraryBrowseByYear => 'By year';

  @override
  String get libraryBrowseSearch => 'Search';

  @override
  String get libraryBrowseByScore => 'By score';

  @override
  String get libraryBrowseByAge => 'By age rating';

  @override
  String get libraryBrowseAllAges => 'All ages';

  @override
  String get librarySearchClear => 'Clear search';

  @override
  String get detailPlayFromBeginning => 'Play from beginning';

  @override
  String get extDownloadConfirmTitle => 'Confirm download task';

  @override
  String get extDownloadTargetVideo => 'Target video';

  @override
  String get extDownloadSummary => 'Task summary';

  @override
  String get extDownloadSubmit => 'Start download';

  @override
  String get extDownloadCreateFailed =>
      'Could not create download task. Check the settings and try again.';

  @override
  String get extStatusNeedsAuth => 'Authorization required';

  @override
  String get extStatusConnectFailed => 'Connection failed';

  @override
  String get extStatusUnknown => 'Status unknown';

  @override
  String get aiToolsExpandDetails => 'Show advanced AI tool details';

  @override
  String get aiToolsCollapseDetails => 'Hide advanced AI tool details';

  @override
  String detailViewAllSeasonEpisodes(String season, int count) {
    return 'View all $count in $season';
  }

  @override
  String get aiTestBeforeSaveHint =>
      'You can test the connection first. Testing does not save automatically—tap Save to apply.';

  @override
  String get statusConnectionUnverified => 'Connection unverified';

  @override
  String get diagSourceNotVerified =>
      'Not verified yet · Tap Verify to check connection';

  @override
  String get diagSourceNotVerifiedRemote =>
      'Not verified yet · Remote and cloud sources record their result on next access';

  @override
  String get diagSourceLastOk =>
      'Last access succeeded · Not re-verified in this session';

  @override
  String get diagSourceLastFailed =>
      'Last connection failed · Tap Verify to recheck';

  @override
  String diagBatchVerifySummary(int healthy, int issues) {
    return 'Last batch check: $healthy healthy, $issues with issues';
  }

  @override
  String get plPrefBack => 'Skip back';

  @override
  String get plPrefForward => 'Skip forward';

  @override
  String get plPrefDoubleTap => 'Double-tap the left or right side';

  @override
  String get plPrefSameAsButtons => 'Same as the buttons';

  @override
  String get plPrefSwipe => 'Swipe on the video';

  @override
  String get plPrefNormalizeLoudness => 'Automatic volume leveling';

  @override
  String get plPrefNormalizeLoudnessHint =>
      'Makes supported tracks sound closer in loudness after analysis.';

  @override
  String get plVolumeLeveling => 'Volume leveling';

  @override
  String get plVolumeLevelingStandard => 'Standard';

  @override
  String get plVolumeLevelingStrong => 'Strong';

  @override
  String get plVolumeLevelingHint =>
      'Raises quiet dialogue and tames sudden loud effects for night viewing. Pauses automatically for music and audio passthrough.';

  @override
  String get plVolumeLevelingBypassed =>
      'Paused for music or audio passthrough.';

  @override
  String get plPrefSwipeHint =>
      'Sideways to seek, up or down for brightness and volume. When off, use the timeline and the device’s own controls.';

  @override
  String get plPrefBoost => 'Hold the video to play faster';

  @override
  String get plPrefBoostTv => 'Hold OK to play faster';

  @override
  String get plPrefBoostHint =>
      'Ends when you let go. The speed button works either way.';

  @override
  String get plPrefWindowControls => 'Controls in a window';

  @override
  String get plPrefFullscreenControls => 'Controls in full screen';

  @override
  String get plPrefControlsAnywhere => 'Any mouse movement';

  @override
  String get plPrefControlsEdge => 'Near the top or bottom';

  @override
  String get plPrefCenterButtons =>
      'Playback buttons in the middle of the video';

  @override
  String get plPrefCenterButtonsHint =>
      'When off, play, pause and skip are in the bottom bar.';

  @override
  String get plPrefEdgeProgress => 'Thin progress line';

  @override
  String get plPrefEdgeProgressHint =>
      'At the bottom of the video while the controls are hidden.';

  @override
  String get plPrefClickPause => 'Click the video to pause or play';

  @override
  String get plPrefClickPauseHint =>
      'When off, a click shows or hides the controls.';

  @override
  String get plPrefDigitSeek => 'Jump with the number keys';

  @override
  String get plPrefDigitSeekHint => '0–9 jump to 0% – 90% of the video.';

  @override
  String get plPrefResumeRewind => 'Rewind when resuming';

  @override
  String get plPrefResumeRewindHint =>
      'Starts a little before where you left off when a video continues from your watch history. Not after a pause.';

  @override
  String get plPrefHideDelay => 'Hide controls after';

  @override
  String get plPrefTvDirect => 'Control playback directly';

  @override
  String get plPrefTvDirectHint =>
      'While the controls are hidden, left and right skip and OK pauses or plays. When off, these keys first show the controls.';

  @override
  String get plPrefTvFastJump => 'Fast skip';

  @override
  String get plPrefTvFastJumpHint =>
      'Each step while left or right is held, and the remote’s rewind and fast-forward keys.';

  @override
  String get plPrefResetMessage =>
      'Only the playback controls on this page are reset. Subtitles and other settings stay as they are.';

  @override
  String get plChapters => 'Chapters';

  @override
  String plChapterNumber(int number) {
    return 'Chapter $number';
  }

  @override
  String get plDiscTitles => 'Titles';

  @override
  String plDiscTitleNumber(int number) {
    return 'Title $number';
  }

  @override
  String get plDiscMenu => 'Disc menu';

  @override
  String get plEnhancement => 'Picture enhancement';

  @override
  String get plEnhancementStandard => 'Standard';

  @override
  String get plEnhancementMovie => 'Upscaling (film)';

  @override
  String get plEnhancementAnime => 'Upscaling (animation)';

  @override
  String get plEnhancementHint =>
      'For SDR video. Upscaling uses more battery. Switches to a lighter mode when playback is not smooth.';

  @override
  String get plEnhancementHintTv =>
      'For SDR video. Switches to a lighter mode when playback is not smooth.';

  @override
  String get plEnhancementOffNote => 'Original picture';

  @override
  String get plEnhancementStandardNote => 'Sharper picture, less banding';

  @override
  String get plEnhancementMovieNote =>
      'Clearer low-resolution films and series';

  @override
  String get plEnhancementAnimeNote => 'Crisper lines, made for animation';

  @override
  String get plEnhancementInUse => 'In use';

  @override
  String get plEnhancementHdr => 'This is HDR video, shown as it is.';

  @override
  String plEnhancementTooSlow(String mode) {
    return 'Using “$mode” because playback was not smooth. Choose again to retry.';
  }

  @override
  String get plEnhancementTooSlowOff =>
      'Turned off because playback was not smooth. Choose again to retry.';

  @override
  String plEnhancementLowered(String mode) {
    return 'Playback was not smooth. Picture enhancement is now “$mode”';
  }

  @override
  String get plEnhancementLoweredOff =>
      'Playback was not smooth. Picture enhancement is now off';

  @override
  String plEnhancementReduced(String chosen, String active) {
    return '$chosen, reduced to $active';
  }

  @override
  String get plEnhancementUnsupported => 'Not available for this video';

  @override
  String get plEnhancementNoGpu => 'Needs graphics acceleration';

  @override
  String get plHighlights => 'HDR highlights';

  @override
  String get plHighlightsHint =>
      'Shows lamps, the sun and reflections in SDR video brighter. Weaker at high screen brightness; uses more battery.';

  @override
  String get plSmoothMotion => 'Smooth motion';

  @override
  String get plSmoothMotionHint =>
      'Makes motion in 24 and 30 fps video smoother without adding detail. Fast action may show flaws; uses more battery.';

  @override
  String get plSmoothMotionDownload => 'Download the smooth motion model?';

  @override
  String plSmoothMotionDownloadMessage(String size) {
    return '$size, downloaded once and then available offline.';
  }

  @override
  String get plSmoothMotionDownloadConfirm => 'Download and turn on';

  @override
  String plSmoothMotionDownloading(String percent) {
    return 'Downloading $percent%';
  }

  @override
  String get plSmoothMotionCancelHint => 'Tap to cancel the download.';

  @override
  String get plSmoothMotionStarting => 'Starting';

  @override
  String get plSmoothMotionNotNeeded => 'Not needed for this video';

  @override
  String get plSmoothMotionPaused => 'Paused during faster playback';

  @override
  String get plSmoothMotionUnsupported => 'Not available for this video';

  @override
  String get plSmoothMotionTooSlow => 'Paused: device too slow';

  @override
  String get plSmoothMotionFailed => 'Could not start';

  @override
  String get plSmoothMotionModel => 'Smooth motion model';

  @override
  String get plSmoothMotionModelRemove =>
      'This turns smooth motion off. Turning it on again downloads the model again.';

  @override
  String get plDeinterlace => 'Deinterlacing';

  @override
  String get plDeinterlaceAuto => 'Auto';

  @override
  String get plPreviousChapter => 'Previous chapter';

  @override
  String get plNextChapter => 'Next chapter';

  @override
  String get plEpisodes => 'Episodes';

  @override
  String get plPreviousEpisode => 'Previous episode';

  @override
  String get plNextEpisode => 'Next episode';

  @override
  String get plListSearch => 'Search';

  @override
  String get plListNoMatch => 'No matches';

  @override
  String get plShortcutPercent => 'Jump to 0% – 90%';

  @override
  String get plKeyHint =>
      'Select a command, then press its new key: a letter or a sign, alone or with Shift. Esc cancels. Keys of other commands cannot be taken.';

  @override
  String get plKeyPress => 'Press a key…';

  @override
  String plKeyTaken(String key, String command) {
    return '$key belongs to “$command”. The key was not changed.';
  }

  @override
  String plKeyUnusable(String key) {
    return '$key cannot be used here. The key was not changed.';
  }

  @override
  String get plKeyResetMessage =>
      'All commands of the player get their built-in keys back. Other settings stay as they are.';

  @override
  String get onlineSubtitles => 'Online subtitles';

  @override
  String get openSubtitlesTitle => 'Online subtitles (OpenSubtitles)';

  @override
  String get openSubtitlesSummary =>
      'Search and download subtitles from OpenSubtitles.com';

  @override
  String get openSubtitlesCloudHint =>
      'Ready to use without an API key. Shared free download quota may be limited.';

  @override
  String get openSubtitlesLocalHint =>
      'Use your own OpenSubtitles.com API key to connect directly.';

  @override
  String get openSubtitlesApiKey => 'API key';

  @override
  String get openSubtitlesRequestKey => 'Create an OpenSubtitles API key';

  @override
  String get openSubtitlesRequestKeyHint =>
      'Sign in on opensubtitles.com, open API Consumers, and create a consumer key.';

  @override
  String get openSubtitlesPasteKey => 'Paste your API key';

  @override
  String get openSubtitlesPasteKeyHint =>
      'Paste the consumer API key above and tap Verify and save.';

  @override
  String get openSubtitlesForgetKey => 'Forget saved API key';

  @override
  String get openSubtitlesSearchHint => 'Search subtitles by title';

  @override
  String get openSubtitlesAllLanguages => 'All';

  @override
  String get openSubtitlesEmpty => 'No matching subtitles found.';

  @override
  String get errOpenSubtitlesKeyRequired =>
      'Enter an OpenSubtitles API key first.';

  @override
  String get errOpenSubtitlesAuth => 'OpenSubtitles rejected this API key.';

  @override
  String get errOpenSubtitlesNotFound => 'Subtitle not found on OpenSubtitles.';

  @override
  String get errOpenSubtitlesQuotaExceeded =>
      'Daily OpenSubtitles download limit reached. Try again later or configure your own API key in Settings.';

  @override
  String get errOpenSubtitlesRateLimited =>
      'OpenSubtitles is rate-limiting requests. Try again shortly.';

  @override
  String get errOpenSubtitlesUnavailable =>
      'OpenSubtitles is temporarily unavailable.';

  @override
  String get sourceVoiceFill => 'Fill in by voice';

  @override
  String get sourceVoiceFillHint =>
      'Say the address, username and password, then check them before connecting';

  @override
  String get sourceVoiceExample =>
      'Say the type, address, username and password, for example: “Jellyfin, address 192.168.1.10, port 8096, username admin, password a b c 1 2 3”.';

  @override
  String get sourceVoiceCloudNotice =>
      'Details like these mix digits, letters and symbols, so a cloud speech model recognizes them. Recording starts as soon as you tap OK. The recording goes through OpenPlayX to Microsoft Azure for recognition; OpenPlayX keeps neither the recording nor the result. You can leave out the password and say only the rest, or tap Cancel to fill in the form by hand.';

  @override
  String get sourceVoiceConfirm => 'OK';

  @override
  String get sourceVoiceFinish => 'Done speaking';

  @override
  String get sourceVoiceSpellHint =>
      'Say usernames and passwords one character at a time, for example “capital K, hash, 3”.';

  @override
  String get sourceVoiceRecognizing => 'Recognizing…';

  @override
  String get sourceVoiceFilled =>
      'Filled in from what was heard. Check it before connecting, especially the username and password.';

  @override
  String get sourceVoiceNothingHeard =>
      'Nothing to fill in was heard. Say it again, or fill in the form by hand.';

  @override
  String get sourceVoiceUnavailable =>
      'Voice recognition is unavailable right now. Try again later, or fill in the form by hand.';

  @override
  String get sourceVoiceQuotaExceeded =>
      'Today\'s voice recognitions are used up. Try again tomorrow, or fill in the form by hand.';

  @override
  String get sourceVoiceFailed =>
      'Recognition did not succeed. Check your network and try again, or fill in the form by hand.';

  @override
  String get sourceVoiceChooseType =>
      'Your details are noted. Choose a source type and they go into its form.';

  @override
  String get pluginMetadataBangumiSummary => 'Anime & shows';

  @override
  String get plgBangumiInstance => 'Bangumi public API';

  @override
  String get catBangumiSummary =>
      'Look up anime and show metadata from Bangumi';

  @override
  String get catBangumiToggle =>
      'Built-in public service; no access token required. Automatic lookup has no separate toggle yet.';

  @override
  String get catBangumiData =>
      'Lookups send the parsed title and year to Bangumi, never file contents.';

  @override
  String get catBangumiCap => 'Look up metadata';

  @override
  String get catBangumiCapDesc =>
      'Search and match anime and episode metadata; the App does the writing';

  @override
  String get serverMetadataPriority => 'Media server metadata';

  @override
  String get serverMetadataPriorityDescription =>
      'Choose whether Jellyfin, Emby, and Plex show artwork and details from your server first.';

  @override
  String get serverMetadataPriorityServer => 'Prefer server details';

  @override
  String get serverMetadataPriorityApp => 'Prefer local matching';

  @override
  String get serverMetadataFallback => 'Fill in missing details';

  @override
  String get serverMetadataFallbackDescription =>
      'Automatically fill in missing posters, overviews, ratings, or cast when your server doesn\'t have them.';

  @override
  String get scrapePolicySection => 'Matching policy';

  @override
  String get scrapeStorageSection => 'Storage';

  @override
  String get autoFetchMediaInfo => 'Automatically fetch media info';

  @override
  String get autoFetchMediaInfoDescription =>
      'Automatically match posters, synopses, and details for movies and TV shows.';

  @override
  String get serverMetadataFallbackPausedByGlobal =>
      'Automatic fallback is paused while global fetching is off.';

  @override
  String get autoFetchPausedTitle => 'Automatic fetching is off';

  @override
  String get autoFetchPausedDescription =>
      'Automatic matching is paused for all servers and file sources. Existing metadata, server info, manual matching, and playback are unaffected.';

  @override
  String get autoMatchMedia => 'Auto-match media';

  @override
  String get autoMatchOffInSettings => 'Off in Settings';

  @override
  String get autoMatchOffForServer => 'Off for this server';

  @override
  String get autoMatchOffStatus => 'Auto-match off';

  @override
  String get cloudPhoneSignIn => 'Sign in with your phone';

  @override
  String get cloudPhoneSignInHint => 'Scan with your phone to sign in';

  @override
  String get cloudPhoneFooter =>
      'Files are only read. The sign-in is encrypted for this TV alone and is not kept on the phone or in the Space.';

  @override
  String get cloudPhoneBadgeScan => 'Waiting for scan';

  @override
  String get cloudPhoneBadgeSignIn => 'Waiting for sign-in';

  @override
  String get cloudPhoneBadgePreparing => 'Preparing';

  @override
  String get cloudPhoneTitle => 'Finish signing in on your phone';

  @override
  String get cloudPhoneStepOpen => 'Open “Settings” in OpenPlayX on your phone';

  @override
  String get cloudPhoneStepScan =>
      'Tap the scan icon at the top and scan this QR code';

  @override
  String cloudPhoneStepSignIn(String service) {
    return 'Follow the phone to sign in to $service';
  }

  @override
  String get cloudPhoneCodeHint =>
      'Or tap “Enter pairing code” on the scan page';

  @override
  String cloudPhoneExpiresIn(String remaining) {
    return 'QR code expires in $remaining';
  }

  @override
  String get cloudPhoneConnected => 'Phone connected. Continue on your phone';

  @override
  String cloudPhoneConnectedHint(String service) {
    return 'Sign in to $service only if your phone shows the same safety code. This screen then continues by itself.';
  }

  @override
  String get cloudPhonePreparing => 'Creating QR code…';

  @override
  String get cloudPhonePreparingHint => 'This takes only a few seconds.';

  @override
  String get cloudPhoneSpaceTitle =>
      'First, put the TV and your phone in the same Space';

  @override
  String cloudPhoneSpaceHint(String service) {
    return 'After joining, you return here to sign in to $service.';
  }

  @override
  String get cloudPhoneSpaceJoin => 'Join the phone’s Space';

  @override
  String get cloudPhoneSpaceFooter =>
      'No Space yet? Create one on your phone in “Settings → Sharing & Sync”. No email needed.';

  @override
  String get cloudPhoneExpired => 'QR code expired';

  @override
  String get cloudPhoneExpiredHint =>
      'For your security, the QR code works for 10 minutes only.';

  @override
  String get cloudPhoneRegenerate => 'Create a new QR code';

  @override
  String get cloudPhoneRejected => 'This sign-in was rejected on the phone';

  @override
  String get cloudPhoneRejectedHint =>
      'If that was a mistake, create a new QR code and try again.';

  @override
  String get cloudPhoneFailed => 'Can’t create a QR code right now';

  @override
  String get cloudPhoneFailedHint =>
      'Check the TV’s network connection, then try again.';

  @override
  String get cloudSourceSignInNeeded => 'Sign-in needed';

  @override
  String get cloudSourceSignInNeededHint =>
      'From your Space. Sign in on this TV to watch';

  @override
  String get cloudSourceReauthorize => 'Reauthorize';

  @override
  String get cloudSourceReauthorizeHint =>
      'The authorization expired or was revoked';

  @override
  String get tvSignInTitle => 'Sign in to a cloud drive for your TV';

  @override
  String get tvSignInScanHint =>
      'Point at the QR code on the TV. On the TV, choose Google Drive or Dropbox, then “Sign in with your phone”.';

  @override
  String get tvSignInEnterCode => 'Enter pairing code';

  @override
  String get tvSignInCodeHelp =>
      'Enter the 10-character code shown on the TV. Upper or lower case both work.';

  @override
  String get tvSignInCodeNext => 'Next: check the details';

  @override
  String get tvSignInCodeInvalid =>
      'The code is wrong or has expired. Check it against the TV, or create a new one there.';

  @override
  String tvSignInBrand(String brand) {
    return '$brand TV';
  }

  @override
  String get tvSignInSameSpace => 'In the same Space as this device';

  @override
  String get tvSignInDrive => 'Cloud drive';

  @override
  String get tvSignInSafety => 'Safety code';

  @override
  String tvSignInSafetyHint(String code) {
    return 'Continue only if the TV also shows $code. Otherwise, reject.';
  }

  @override
  String get tvSignInOnlyTv => 'For this TV only';

  @override
  String tvSignInOnlyTvHint(String name) {
    return 'The sign-in is encrypted and handed to $name. Neither this device nor the Space keeps it.';
  }

  @override
  String get tvSignInReadOnly => 'Read-only access';

  @override
  String get tvSignInReadOnlyHint =>
      'OpenPlayX never changes or deletes anything in the drive.';

  @override
  String tvSignInAction(String service) {
    return 'Sign in to $service';
  }

  @override
  String tvSignInDelivering(String name) {
    return 'Handing over to $name…';
  }

  @override
  String get tvSignInDeliveringHint => 'Keep OpenPlayX open.';

  @override
  String tvSignInDone(String name, String service) {
    return '$name is signed in to $service';
  }

  @override
  String get tvSignInDoneHint => 'Now choose the folder to watch on the TV.';

  @override
  String get tvSignInFinish => 'Done';

  @override
  String get tvSignInOtherSpace =>
      'This device and the TV are in different Spaces';

  @override
  String get tvSignInOtherSpaceHint =>
      'Scan with a phone in the TV’s Space, or join that Space with this device first.';

  @override
  String get tvSignInOpenSpace => 'Open Sharing & Sync';

  @override
  String tvSignInUnfinished(String service) {
    return '$service sign-in not finished';
  }

  @override
  String get tvSignInUnfinishedHint =>
      'The TV is still waiting, so you can try again.';

  @override
  String get tvSignInAgain => 'Sign in again';

  @override
  String get tvSignInExpired => 'The QR code on the TV has expired';

  @override
  String get tvSignInExpiredHint =>
      'Choose “Create a new QR code” on the TV, then scan again.';

  @override
  String get tvSignInRescan => 'Scan again';

  @override
  String get tvSignInOtherAccount => 'You signed in with a different account';

  @override
  String tvSignInOtherAccountHint(String current, String previous) {
    return 'The TV used $previous; this is $current. With the new account, choose the folder on the TV again.';
  }

  @override
  String get tvSignInKeepAccount => 'Use the previous account';

  @override
  String get tvSignInUseAccount => 'Use the new account';

  @override
  String tvSignInUndelivered(String name) {
    return 'Couldn’t hand over to $name';
  }

  @override
  String get tvSignInUndeliveredHint =>
      'Check the network of this device and the TV. Retrying needs no new sign-in.';

  @override
  String get tvSignInLookupFailed => 'Can’t reach the TV right now';

  @override
  String get tvSignInLookupFailedHint =>
      'Check this device’s network connection, then try again.';

  @override
  String get recordDelete => 'Delete watch history';

  @override
  String get recordDeleteSeries => 'Delete the whole show\'s watch history';

  @override
  String recordDeleteTitle(String title) {
    return 'Delete the watch history of “$title”?';
  }

  @override
  String get recordDeleteBody =>
      'Its progress and watched mark will be deleted. Next time it plays from the beginning. This can\'t be undone.';

  @override
  String recordDeleteSeriesBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'The progress and watched marks of $count episodes will be deleted. This can\'t be undone.',
      one: 'The progress and watched mark of 1 episode will be deleted. This can\'t be undone.',
    );
    return '$_temp0';
  }

  @override
  String recordReachAll(String servers) {
    return 'Also deleted on other devices in the same watch group and on $servers. Video files are kept.';
  }

  @override
  String get recordReachDevices =>
      'Also deleted on other devices in the same watch group. Video files are kept.';

  @override
  String recordReachServers(String servers) {
    return 'Also deleted on $servers. Video files are kept.';
  }

  @override
  String get recordReachLocal => 'Video files are kept.';

  @override
  String get recordStartsOver => 'Plays from the beginning next time.';

  @override
  String recordDeleted(String title) {
    return 'Deleted the watch history of “$title”';
  }

  @override
  String get recordDeleteFailed =>
      'Couldn\'t delete. Your watch history hasn\'t changed.';

  @override
  String get recordUndo => 'Undo';

  @override
  String get recordUndoTooLate => 'It\'s too late to undo';

  @override
  String recordPosition(String time) {
    return 'Watched to $time';
  }

  @override
  String get recordLastWatched => 'Last watched';

  @override
  String get recordHistory => 'Viewing history';

  @override
  String get recordStarted => 'In progress';

  @override
  String recordTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titles',
      one: '1 title',
    );
    return '$_temp0';
  }

  @override
  String get recordClearAlso => 'Also cleared';

  @override
  String recordClearGroup(String name) {
    return 'Watch group “$name”';
  }

  @override
  String recordClearDevices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count devices share this watch history',
      one: '1 device uses this watch history',
    );
    return '$_temp0';
  }

  @override
  String get recordClearServers =>
      'Matching titles are marked unwatched and lose their progress';

  @override
  String recordClearWaiting(String servers) {
    return '$servers can\'t be reached right now. Clearing continues once it\'s back.';
  }

  @override
  String get recordClearAll => 'Clear all watch history';

  @override
  String get recordClearAllAction => 'Clear all';

  @override
  String recordClearBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'The progress, watched marks and viewing history of $count titles will be deleted. This can\'t be undone.',
      one: 'The progress, watched mark and viewing history of 1 title will be deleted. This can\'t be undone.',
    );
    return '$_temp0';
  }

  @override
  String get recordClearing => 'Clearing…';

  @override
  String get recordCleared => 'All watch history cleared';

  @override
  String get recordClearFailed =>
      'Couldn\'t clear. Your watch history hasn\'t changed.';

  @override
  String get recordClearNote =>
      'Only clears progress, watched marks and viewing history. Video files, sources and media info are kept.';

  @override
  String get recordMoreHint => 'Hold OK for more';

  @override
  String get recordClearAllTitle => 'Clear all watch history?';
}
