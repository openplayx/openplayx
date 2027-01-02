import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('ja'),
    Locale('pt'),
    Locale('ru'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @library.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get library;

  /// No description provided for @sources.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get sources;

  /// No description provided for @plugins.
  ///
  /// In en, this message translates to:
  /// **'Ask'**
  String get plugins;

  /// No description provided for @settingsPlugins.
  ///
  /// In en, this message translates to:
  /// **'Plugins'**
  String get settingsPlugins;

  /// No description provided for @pluginPresetBadge.
  ///
  /// In en, this message translates to:
  /// **'Preset'**
  String get pluginPresetBadge;

  /// No description provided for @pluginLocalBadge.
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get pluginLocalBadge;

  /// No description provided for @pluginCustomBadge.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get pluginCustomBadge;

  /// No description provided for @pluginSubtitleRecognition.
  ///
  /// In en, this message translates to:
  /// **'Subtitle recognition'**
  String get pluginSubtitleRecognition;

  /// No description provided for @pluginMetadataLookup.
  ///
  /// In en, this message translates to:
  /// **'Scraping and media information'**
  String get pluginMetadataLookup;

  /// No description provided for @pluginMetadataExtraction.
  ///
  /// In en, this message translates to:
  /// **'Extract film and TV information'**
  String get pluginMetadataExtraction;

  /// No description provided for @pluginWebExploration.
  ///
  /// In en, this message translates to:
  /// **'Web search'**
  String get pluginWebExploration;

  /// No description provided for @pluginMediaProcessing.
  ///
  /// In en, this message translates to:
  /// **'Media processing'**
  String get pluginMediaProcessing;

  /// No description provided for @pluginAskModel.
  ///
  /// In en, this message translates to:
  /// **'Ask chat model'**
  String get pluginAskModel;

  /// No description provided for @pluginAskVoiceInput.
  ///
  /// In en, this message translates to:
  /// **'Ask voice input'**
  String get pluginAskVoiceInput;

  /// No description provided for @pluginCustomPlugins.
  ///
  /// In en, this message translates to:
  /// **'MCP extensions'**
  String get pluginCustomPlugins;

  /// No description provided for @pluginCustomPluginsHint.
  ///
  /// In en, this message translates to:
  /// **'Connect custom services through the MCP protocol to see the AI tools they provide.'**
  String get pluginCustomPluginsHint;

  /// No description provided for @pluginConnectMcp.
  ///
  /// In en, this message translates to:
  /// **'Add MCP service'**
  String get pluginConnectMcp;

  /// No description provided for @pluginAiAndVoiceSection.
  ///
  /// In en, this message translates to:
  /// **'AI and voice'**
  String get pluginAiAndVoiceSection;

  /// No description provided for @pluginAiAndVoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'AI chat and voice input'**
  String get pluginAiAndVoiceTitle;

  /// No description provided for @pluginAiAndVoiceSummary.
  ///
  /// In en, this message translates to:
  /// **'Language model and voice input'**
  String get pluginAiAndVoiceSummary;

  /// No description provided for @pluginRecognitionSummary.
  ///
  /// In en, this message translates to:
  /// **'Convert video speech to subtitles'**
  String get pluginRecognitionSummary;

  /// No description provided for @pluginMetadataSection.
  ///
  /// In en, this message translates to:
  /// **'Media information'**
  String get pluginMetadataSection;

  /// No description provided for @pluginMetadataOnline.
  ///
  /// In en, this message translates to:
  /// **'Online metadata'**
  String get pluginMetadataOnline;

  /// No description provided for @pluginMetadataLocal.
  ///
  /// In en, this message translates to:
  /// **'Local metadata'**
  String get pluginMetadataLocal;

  /// No description provided for @pluginMetadataFooter.
  ///
  /// In en, this message translates to:
  /// **'Providers cover different types of media.'**
  String get pluginMetadataFooter;

  /// No description provided for @pluginMetadataTmdbSummary.
  ///
  /// In en, this message translates to:
  /// **'Movies and series'**
  String get pluginMetadataTmdbSummary;

  /// No description provided for @pluginMetadataNfoSummary.
  ///
  /// In en, this message translates to:
  /// **'Read NFO files next to your media'**
  String get pluginMetadataNfoSummary;

  /// No description provided for @pluginNetworkSection.
  ///
  /// In en, this message translates to:
  /// **'Network and extensions'**
  String get pluginNetworkSection;

  /// No description provided for @pluginWebSummary.
  ///
  /// In en, this message translates to:
  /// **'Web search for AI'**
  String get pluginWebSummary;

  /// No description provided for @pluginWebServiceSection.
  ///
  /// In en, this message translates to:
  /// **'Search service'**
  String get pluginWebServiceSection;

  /// No description provided for @pluginWebCustomTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom Tavily'**
  String get pluginWebCustomTitle;

  /// No description provided for @pluginWebCustomSummary.
  ///
  /// In en, this message translates to:
  /// **'Enter a Tavily API key'**
  String get pluginWebCustomSummary;

  /// No description provided for @pluginMcpEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No connections yet'**
  String get pluginMcpEmptyTitle;

  /// No description provided for @pluginMcpEmptySummary.
  ///
  /// In en, this message translates to:
  /// **'Connect external tools and services to the AI assistant.'**
  String get pluginMcpEmptySummary;

  /// No description provided for @pluginMcpTrustFooter.
  ///
  /// In en, this message translates to:
  /// **'Only connect to services you trust. Manage tools and access after connecting.'**
  String get pluginMcpTrustFooter;

  /// No description provided for @pluginMcpServicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Connected services'**
  String get pluginMcpServicesTitle;

  /// No description provided for @pluginMcpServiceCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 connected service} other{{count} connected services}}'**
  String pluginMcpServiceCount(int count);

  /// No description provided for @pluginMediaSources.
  ///
  /// In en, this message translates to:
  /// **'Media sources'**
  String get pluginMediaSources;

  /// No description provided for @pluginSourcesSummary.
  ///
  /// In en, this message translates to:
  /// **'Manage existing media sources'**
  String get pluginSourcesSummary;

  /// No description provided for @pluginMediaProcessingSummary.
  ///
  /// In en, this message translates to:
  /// **'FFmpeg · On-device'**
  String get pluginMediaProcessingSummary;

  /// No description provided for @pluginLanguageModelSection.
  ///
  /// In en, this message translates to:
  /// **'Language model'**
  String get pluginLanguageModelSection;

  /// No description provided for @pluginVoiceInputSection.
  ///
  /// In en, this message translates to:
  /// **'Voice input'**
  String get pluginVoiceInputSection;

  /// No description provided for @pluginCurrentSelection.
  ///
  /// In en, this message translates to:
  /// **'Current selection'**
  String get pluginCurrentSelection;

  /// No description provided for @pluginModelPlatformSummary.
  ///
  /// In en, this message translates to:
  /// **'No setup needed. Provided by OpenPlayX.'**
  String get pluginModelPlatformSummary;

  /// No description provided for @pluginVoicePlatformSummary.
  ///
  /// In en, this message translates to:
  /// **'No setup needed. Voice recordings are uploaded for transcription.'**
  String get pluginVoicePlatformSummary;

  /// No description provided for @pluginCustomServiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom service'**
  String get pluginCustomServiceTitle;

  /// No description provided for @pluginCustomVoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom voice service'**
  String get pluginCustomVoiceTitle;

  /// No description provided for @pluginModelCustomSummary.
  ///
  /// In en, this message translates to:
  /// **'Bring your own API key and model'**
  String get pluginModelCustomSummary;

  /// No description provided for @pluginVoiceCustomSummary.
  ///
  /// In en, this message translates to:
  /// **'Set the address, model and API key'**
  String get pluginVoiceCustomSummary;

  /// No description provided for @pluginAsrDefaultSection.
  ///
  /// In en, this message translates to:
  /// **'Default recognition service'**
  String get pluginAsrDefaultSection;

  /// No description provided for @pluginAsrLocalSummary.
  ///
  /// In en, this message translates to:
  /// **'Audio is processed on this device without uploading it.'**
  String get pluginAsrLocalSummary;

  /// No description provided for @pluginAdvancedInfo.
  ///
  /// In en, this message translates to:
  /// **'Advanced information'**
  String get pluginAdvancedInfo;

  /// No description provided for @pluginAsrLocalTitle.
  ///
  /// In en, this message translates to:
  /// **'On-device recognition'**
  String get pluginAsrLocalTitle;

  /// No description provided for @pluginAsrModelsTitle.
  ///
  /// In en, this message translates to:
  /// **'Whisper models'**
  String get pluginAsrModelsTitle;

  /// No description provided for @pluginAsrCustomTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom recognition'**
  String get pluginAsrCustomTitle;

  /// No description provided for @pluginSourcesPermissions.
  ///
  /// In en, this message translates to:
  /// **'Manage connections and write permissions per source.'**
  String get pluginSourcesPermissions;

  /// No description provided for @pluginSourcesOpen.
  ///
  /// In en, this message translates to:
  /// **'Open source management'**
  String get pluginSourcesOpen;

  /// No description provided for @pluginMediaProcessingAvailability.
  ///
  /// In en, this message translates to:
  /// **'Availability depends on this device.'**
  String get pluginMediaProcessingAvailability;

  /// No description provided for @pluginSupportedCapabilities.
  ///
  /// In en, this message translates to:
  /// **'Supported capabilities'**
  String get pluginSupportedCapabilities;

  /// No description provided for @pluginMcpConnectionMethod.
  ///
  /// In en, this message translates to:
  /// **'Connection method'**
  String get pluginMcpConnectionMethod;

  /// No description provided for @pluginMcpManualTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom HTTP / MCP'**
  String get pluginMcpManualTitle;

  /// No description provided for @pluginMcpManualSummary.
  ///
  /// In en, this message translates to:
  /// **'Enter the service address'**
  String get pluginMcpManualSummary;

  /// No description provided for @pluginMcpConnectorTitle.
  ///
  /// In en, this message translates to:
  /// **'Home Connector'**
  String get pluginMcpConnectorTitle;

  /// No description provided for @pluginMcpConnectorSummary.
  ///
  /// In en, this message translates to:
  /// **'Choose a published MCP service'**
  String get pluginMcpConnectorSummary;

  /// No description provided for @pluginMcpConnectionFooter.
  ///
  /// In en, this message translates to:
  /// **'The service must be reachable from this device.'**
  String get pluginMcpConnectionFooter;

  /// No description provided for @pluginMcpPublishedServices.
  ///
  /// In en, this message translates to:
  /// **'Published MCP services'**
  String get pluginMcpPublishedServices;

  /// No description provided for @pluginMcpConnectorEmpty.
  ///
  /// In en, this message translates to:
  /// **'Publish an MCP service in Remote Access to use it here.'**
  String get pluginMcpConnectorEmpty;

  /// No description provided for @pluginMcpManualPage.
  ///
  /// In en, this message translates to:
  /// **'Connect MCP service'**
  String get pluginMcpManualPage;

  /// No description provided for @pluginMcpDetect.
  ///
  /// In en, this message translates to:
  /// **'Detect service'**
  String get pluginMcpDetect;

  /// No description provided for @pluginMcpConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm connection'**
  String get pluginMcpConfirm;

  /// No description provided for @pluginMcpEditDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit connection details'**
  String get pluginMcpEditDetails;

  /// No description provided for @pluginMcpAllowAi.
  ///
  /// In en, this message translates to:
  /// **'Allow AI access'**
  String get pluginMcpAllowAi;

  /// No description provided for @pluginMcpAllowAiLater.
  ///
  /// In en, this message translates to:
  /// **'Manage AI access in the service details after connecting.'**
  String get pluginMcpAllowAiLater;

  /// No description provided for @pluginMcpUpdateToken.
  ///
  /// In en, this message translates to:
  /// **'Update access token'**
  String get pluginMcpUpdateToken;

  /// No description provided for @pluginMcpTokenOptional.
  ///
  /// In en, this message translates to:
  /// **'Access token (optional)'**
  String get pluginMcpTokenOptional;

  /// No description provided for @pluginVerifyAndSave.
  ///
  /// In en, this message translates to:
  /// **'Verify and save'**
  String get pluginVerifyAndSave;

  /// No description provided for @pluginUsePlatform.
  ///
  /// In en, this message translates to:
  /// **'Use platform service'**
  String get pluginUsePlatform;

  /// No description provided for @pluginPlatformService.
  ///
  /// In en, this message translates to:
  /// **'Platform service'**
  String get pluginPlatformService;

  /// No description provided for @pluginServiceMode.
  ///
  /// In en, this message translates to:
  /// **'Service mode'**
  String get pluginServiceMode;

  /// No description provided for @pluginPlatformPreset.
  ///
  /// In en, this message translates to:
  /// **'Platform preset'**
  String get pluginPlatformPreset;

  /// No description provided for @pluginPublicService.
  ///
  /// In en, this message translates to:
  /// **'Public service'**
  String get pluginPublicService;

  /// No description provided for @pluginVoiceUploadNotice.
  ///
  /// In en, this message translates to:
  /// **'Recordings are sent to your configured service. The API key is stored only on this device.'**
  String get pluginVoiceUploadNotice;

  /// No description provided for @pluginNfoContents.
  ///
  /// In en, this message translates to:
  /// **'Read titles, summaries, and other details from NFO files next to your media.'**
  String get pluginNfoContents;

  /// No description provided for @pluginTmdbCustomKey.
  ///
  /// In en, this message translates to:
  /// **'Custom API key'**
  String get pluginTmdbCustomKey;

  /// No description provided for @pluginSetAsDefault.
  ///
  /// In en, this message translates to:
  /// **'Set as default'**
  String get pluginSetAsDefault;

  /// No description provided for @pluginWhisperAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available to download'**
  String get pluginWhisperAvailable;

  /// No description provided for @pluginWhisperTiny.
  ///
  /// In en, this message translates to:
  /// **'Fastest, uses the least resources'**
  String get pluginWhisperTiny;

  /// No description provided for @pluginWhisperBase.
  ///
  /// In en, this message translates to:
  /// **'Balances speed and recognition quality'**
  String get pluginWhisperBase;

  /// No description provided for @pluginWhisperSmall.
  ///
  /// In en, this message translates to:
  /// **'Higher recognition quality, uses more resources'**
  String get pluginWhisperSmall;

  /// No description provided for @pluginWhisperRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended starting point'**
  String get pluginWhisperRecommended;

  /// No description provided for @aiTools.
  ///
  /// In en, this message translates to:
  /// **'AI tools'**
  String get aiTools;

  /// No description provided for @aiToolsTvLookup.
  ///
  /// In en, this message translates to:
  /// **'Look up TV shows and air dates'**
  String get aiToolsTvLookup;

  /// No description provided for @aiToolsAnimeLookup.
  ///
  /// In en, this message translates to:
  /// **'Look up anime'**
  String get aiToolsAnimeLookup;

  /// No description provided for @extCategorySearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get extCategorySearch;

  /// No description provided for @extCategoryDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get extCategoryDownload;

  /// No description provided for @extCategoryWatch.
  ///
  /// In en, this message translates to:
  /// **'Watch'**
  String get extCategoryWatch;

  /// No description provided for @aiToolsLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library and playback'**
  String get aiToolsLibrary;

  /// No description provided for @aiToolsWebSummary.
  ///
  /// In en, this message translates to:
  /// **'Search the web or read the content of a specific page.'**
  String get aiToolsWebSummary;

  /// No description provided for @aiToolsOpen.
  ///
  /// In en, this message translates to:
  /// **'Open tool'**
  String get aiToolsOpen;

  /// No description provided for @aiToolsSettings.
  ///
  /// In en, this message translates to:
  /// **'Go to settings'**
  String get aiToolsSettings;

  /// No description provided for @aiToolsUse.
  ///
  /// In en, this message translates to:
  /// **'Use in Ask'**
  String get aiToolsUse;

  /// No description provided for @aiToolsDraft.
  ///
  /// In en, this message translates to:
  /// **'Please use {tool} to help me: '**
  String aiToolsDraft(String tool);

  /// No description provided for @pluginAiMethods.
  ///
  /// In en, this message translates to:
  /// **'AI callable methods'**
  String get pluginAiMethods;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @settingsGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get settingsGeneral;

  /// No description provided for @settingsAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settingsAccount;

  /// No description provided for @settingsMediaLibrary.
  ///
  /// In en, this message translates to:
  /// **'Media library'**
  String get settingsMediaLibrary;

  /// No description provided for @settingsApplication.
  ///
  /// In en, this message translates to:
  /// **'Application'**
  String get settingsApplication;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @themeAppleTv.
  ///
  /// In en, this message translates to:
  /// **'Apple TV'**
  String get themeAppleTv;

  /// No description provided for @themeBlueRadiance.
  ///
  /// In en, this message translates to:
  /// **'Blue Radiance'**
  String get themeBlueRadiance;

  /// No description provided for @themePurpleHaze.
  ///
  /// In en, this message translates to:
  /// **'Purple Haze'**
  String get themePurpleHaze;

  /// No description provided for @themeWmc.
  ///
  /// In en, this message translates to:
  /// **'WMC'**
  String get themeWmc;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @themeMode.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeMode;

  /// No description provided for @themeDescription.
  ///
  /// In en, this message translates to:
  /// **'Applies now and is restored at next launch'**
  String get themeDescription;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @preferenceSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save preferences'**
  String get preferenceSaveFailed;

  /// No description provided for @preferenceSaveRetry.
  ///
  /// In en, this message translates to:
  /// **'Your change was not saved. Check the connection or resolve the conflict in Account sync, then retry.'**
  String get preferenceSaveRetry;

  /// No description provided for @manage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get manage;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About OpenPlayX'**
  String get about;

  /// No description provided for @aboutDescription.
  ///
  /// In en, this message translates to:
  /// **'Your media library.\nKeep watching across devices.'**
  String get aboutDescription;

  /// No description provided for @aboutWebsite.
  ///
  /// In en, this message translates to:
  /// **'Official website'**
  String get aboutWebsite;

  /// No description provided for @aboutWebsiteOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the OpenPlayX website.'**
  String get aboutWebsiteOpenFailed;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @aiSettingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved.'**
  String get aiSettingsSaved;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @openFile.
  ///
  /// In en, this message translates to:
  /// **'Open file'**
  String get openFile;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to OpenPlayX'**
  String get welcome;

  /// No description provided for @welcomeDescription.
  ///
  /// In en, this message translates to:
  /// **'Pick up where you left off, or explore your library.'**
  String get welcomeDescription;

  /// No description provided for @welcomeStartDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose how to get started.'**
  String get welcomeStartDescription;

  /// No description provided for @welcomeAccount.
  ///
  /// In en, this message translates to:
  /// **'Sign in or create an account'**
  String get welcomeAccount;

  /// No description provided for @welcomeEmail.
  ///
  /// In en, this message translates to:
  /// **'Continue with email'**
  String get welcomeEmail;

  /// No description provided for @welcomeJoinHint.
  ///
  /// In en, this message translates to:
  /// **'Ask a space admin to scan your QR code and approve this device. No account needed.'**
  String get welcomeJoinHint;

  /// No description provided for @welcomeShowQr.
  ///
  /// In en, this message translates to:
  /// **'Show QR code'**
  String get welcomeShowQr;

  /// No description provided for @welcomeSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get welcomeSkip;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Back to welcome'**
  String get welcomeBack;

  /// No description provided for @welcomeSyncRecoveryHint.
  ///
  /// In en, this message translates to:
  /// **'This device is still connected to the space. You can retry sync or disconnect to choose another way to get started.'**
  String get welcomeSyncRecoveryHint;

  /// No description provided for @welcomeWaitingApproval.
  ///
  /// In en, this message translates to:
  /// **'Waiting for admin approval'**
  String get welcomeWaitingApproval;

  /// No description provided for @welcomePairExpired.
  ///
  /// In en, this message translates to:
  /// **'This QR code has expired. Get a new one to try again.'**
  String get welcomePairExpired;

  /// No description provided for @welcomePairDeclined.
  ///
  /// In en, this message translates to:
  /// **'This pairing request has ended. Get a new code to try again.'**
  String get welcomePairDeclined;

  /// No description provided for @welcomeLibrarySyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing your shared library…'**
  String get welcomeLibrarySyncing;

  /// No description provided for @welcomeSharedEmptyAdmin.
  ///
  /// In en, this message translates to:
  /// **'No media in this space yet. Add a media source.'**
  String get welcomeSharedEmptyAdmin;

  /// No description provided for @welcomeSharedEmptyMember.
  ///
  /// In en, this message translates to:
  /// **'There’s no media in this space yet. Ask a space admin to add media.'**
  String get welcomeSharedEmptyMember;

  /// No description provided for @continueWatching.
  ///
  /// In en, this message translates to:
  /// **'Continue watching'**
  String get continueWatching;

  /// No description provided for @continueEmpty.
  ///
  /// In en, this message translates to:
  /// **'Videos you haven’t finished will appear here.'**
  String get continueEmpty;

  /// No description provided for @recentEmpty.
  ///
  /// In en, this message translates to:
  /// **'No playback history yet. Choose a video from your library or sources.'**
  String get recentEmpty;

  /// No description provided for @rewatch.
  ///
  /// In en, this message translates to:
  /// **'Finished · Play again'**
  String get rewatch;

  /// No description provided for @libraryOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the library. Try again.'**
  String get libraryOpenFailed;

  /// No description provided for @platformUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Playback is unavailable on this platform.'**
  String get platformUnsupported;

  /// No description provided for @historyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The file from this playback record is unavailable.'**
  String get historyUnavailable;

  /// No description provided for @fileUnavailable.
  ///
  /// In en, this message translates to:
  /// **'File unavailable'**
  String get fileUnavailable;

  /// No description provided for @historyOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t play this item. Check the file and its source.'**
  String get historyOpenFailed;

  /// No description provided for @libraryLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the library. Go back and try again.'**
  String get libraryLoadFailed;

  /// No description provided for @createLibrary.
  ///
  /// In en, this message translates to:
  /// **'Create library'**
  String get createLibrary;

  /// No description provided for @contentType.
  ///
  /// In en, this message translates to:
  /// **'Content type'**
  String get contentType;

  /// No description provided for @mixed.
  ///
  /// In en, this message translates to:
  /// **'Mixed'**
  String get mixed;

  /// No description provided for @movie.
  ///
  /// In en, this message translates to:
  /// **'Movies'**
  String get movie;

  /// No description provided for @series.
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get series;

  /// No description provided for @homeVideos.
  ///
  /// In en, this message translates to:
  /// **'Home videos'**
  String get homeVideos;

  /// No description provided for @audio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get audio;

  /// No description provided for @chooseScopeSource.
  ///
  /// In en, this message translates to:
  /// **'Choose a source to scan'**
  String get chooseScopeSource;

  /// No description provided for @addEnabledSource.
  ///
  /// In en, this message translates to:
  /// **'Add and enable a source first.'**
  String get addEnabledSource;

  /// No description provided for @bindFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not add the source. Check the connection and retry.'**
  String get bindFailed;

  /// No description provided for @scanFailedRetained.
  ///
  /// In en, this message translates to:
  /// **'Scan failed. Previously indexed media stays in the library. Try again.'**
  String get scanFailedRetained;

  /// No description provided for @localUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Local file unavailable'**
  String get localUnavailable;

  /// No description provided for @watchedSuffix.
  ///
  /// In en, this message translates to:
  /// **' · Finished'**
  String get watchedSuffix;

  /// No description provided for @missingOnScan.
  ///
  /// In en, this message translates to:
  /// **'Last scan couldn’t find this file'**
  String get missingOnScan;

  /// No description provided for @verifyOnPlay.
  ///
  /// In en, this message translates to:
  /// **'File availability checked on playback'**
  String get verifyOnPlay;

  /// No description provided for @chooseVersion.
  ///
  /// In en, this message translates to:
  /// **'Choose a version. Playback positions are separate.'**
  String get chooseVersion;

  /// No description provided for @season.
  ///
  /// In en, this message translates to:
  /// **'Season'**
  String get season;

  /// No description provided for @episode.
  ///
  /// In en, this message translates to:
  /// **'Episode'**
  String get episode;

  /// No description provided for @media.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get media;

  /// No description provided for @previousPage.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previousPage;

  /// No description provided for @nextPage.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextPage;

  /// No description provided for @versionOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open this version. Check its source or choose another.'**
  String get versionOpenFailed;

  /// No description provided for @addToLibrary.
  ///
  /// In en, this message translates to:
  /// **'Add to another library'**
  String get addToLibrary;

  /// No description provided for @chooseLibrary.
  ///
  /// In en, this message translates to:
  /// **'Choose library'**
  String get chooseLibrary;

  /// No description provided for @correctTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit title'**
  String get correctTitle;

  /// No description provided for @continueIncludingHistory.
  ///
  /// In en, this message translates to:
  /// **'Continue watching (including items outside your library)'**
  String get continueIncludingHistory;

  /// No description provided for @allLibraries.
  ///
  /// In en, this message translates to:
  /// **'All libraries'**
  String get allLibraries;

  /// No description provided for @renameLibrary.
  ///
  /// In en, this message translates to:
  /// **'Rename library'**
  String get renameLibrary;

  /// No description provided for @addSourceScope.
  ///
  /// In en, this message translates to:
  /// **'Add source scope'**
  String get addSourceScope;

  /// No description provided for @deleteLibrary.
  ///
  /// In en, this message translates to:
  /// **'Delete library'**
  String get deleteLibrary;

  /// No description provided for @deleteLibraryConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this library?'**
  String get deleteLibraryConfirm;

  /// No description provided for @deleteLibraryDescription.
  ///
  /// In en, this message translates to:
  /// **'This removes the library. Your media, original files, and favorites stay.'**
  String get deleteLibraryDescription;

  /// No description provided for @searchLibrary.
  ///
  /// In en, this message translates to:
  /// **'Search library'**
  String get searchLibrary;

  /// No description provided for @allSources.
  ///
  /// In en, this message translates to:
  /// **'All sources'**
  String get allSources;

  /// No description provided for @allTypes.
  ///
  /// In en, this message translates to:
  /// **'All types'**
  String get allTypes;

  /// No description provided for @video.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get video;

  /// No description provided for @allWatchStates.
  ///
  /// In en, this message translates to:
  /// **'All watch states'**
  String get allWatchStates;

  /// No description provided for @watched.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get watched;

  /// No description provided for @unwatched.
  ///
  /// In en, this message translates to:
  /// **'Unfinished'**
  String get unwatched;

  /// No description provided for @restoreIgnored.
  ///
  /// In en, this message translates to:
  /// **'Restore ignored items on next scan'**
  String get restoreIgnored;

  /// No description provided for @sourceNeedsSetup.
  ///
  /// In en, this message translates to:
  /// **'Source setup required'**
  String get sourceNeedsSetup;

  /// No description provided for @rescan.
  ///
  /// In en, this message translates to:
  /// **'Rescan'**
  String get rescan;

  /// No description provided for @removeBinding.
  ///
  /// In en, this message translates to:
  /// **'Remove file source'**
  String get removeBinding;

  /// No description provided for @removeBindingConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove this file source?'**
  String get removeBindingConfirm;

  /// No description provided for @createFirstLibrary.
  ///
  /// In en, this message translates to:
  /// **'Create your first library'**
  String get createFirstLibrary;

  /// No description provided for @noMatchingMedia.
  ///
  /// In en, this message translates to:
  /// **'No matching media'**
  String get noMatchingMedia;

  /// No description provided for @libraryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No media yet. Choose where to scan or scan again.'**
  String get libraryEmpty;

  /// No description provided for @browseFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not browse. Check the source and retry.'**
  String get browseFailed;

  /// No description provided for @scopeDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose a folder or server library you can access. Scanning adds media to your library without downloading it.'**
  String get scopeDescription;

  /// No description provided for @parent.
  ///
  /// In en, this message translates to:
  /// **'Parent folder'**
  String get parent;

  /// No description provided for @loadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get loadMore;

  /// No description provided for @rootFolder.
  ///
  /// In en, this message translates to:
  /// **'Root folder'**
  String get rootFolder;

  /// No description provided for @confirmScanScope.
  ///
  /// In en, this message translates to:
  /// **'Scan this scope'**
  String get confirmScanScope;

  /// No description provided for @chooseScanScope.
  ///
  /// In en, this message translates to:
  /// **'Choose scan scope'**
  String get chooseScanScope;

  /// No description provided for @defaultDescription.
  ///
  /// In en, this message translates to:
  /// **'Defaults apply when no source is selected. Existing resources keep their original source and account.'**
  String get defaultDescription;

  /// No description provided for @defaultBrowse.
  ///
  /// In en, this message translates to:
  /// **'Default browsing source'**
  String get defaultBrowse;

  /// No description provided for @defaultResolve.
  ///
  /// In en, this message translates to:
  /// **'Default resolution source'**
  String get defaultResolve;

  /// No description provided for @localFolder.
  ///
  /// In en, this message translates to:
  /// **'Local folder'**
  String get localFolder;

  /// No description provided for @pickFolderFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not choose a folder. Try again.'**
  String get pickFolderFailed;

  /// No description provided for @pickFolderUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This device has no system folder picker, so local folders can\'t be added. Use another type of source.'**
  String get pickFolderUnavailable;

  /// No description provided for @openBrowserFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the browser. Use the sign-in link to retry.'**
  String get openBrowserFailed;

  /// No description provided for @noPlexServers.
  ///
  /// In en, this message translates to:
  /// **'No accessible servers in this Plex account.'**
  String get noPlexServers;

  /// No description provided for @plexSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Plex sign-in failed. Try again.'**
  String get plexSignInFailed;

  /// No description provided for @enterToken.
  ///
  /// In en, this message translates to:
  /// **'Enter an access token to connect.'**
  String get enterToken;

  /// No description provided for @signInPlexFirst.
  ///
  /// In en, this message translates to:
  /// **'Sign in to Plex and choose a server first.'**
  String get signInPlexFirst;

  /// No description provided for @connectionFormFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection failed. Check the address and credentials.'**
  String get connectionFormFailed;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @copyPassword.
  ///
  /// In en, this message translates to:
  /// **'Copy password'**
  String get copyPassword;

  /// No description provided for @passwordCopied.
  ///
  /// In en, this message translates to:
  /// **'Password copied'**
  String get passwordCopied;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @addressHint.
  ///
  /// In en, this message translates to:
  /// **'192.168.1.10 or https://media.example.com'**
  String get addressHint;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @guestHelp.
  ///
  /// In en, this message translates to:
  /// **'Leave username and password blank for guest access.'**
  String get guestHelp;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @keepCredentials.
  ///
  /// In en, this message translates to:
  /// **'Leave blank to keep the current sign-in.'**
  String get keepCredentials;

  /// No description provided for @advanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get advanced;

  /// No description provided for @port.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get port;

  /// No description provided for @optionalPath.
  ///
  /// In en, this message translates to:
  /// **'Path (optional)'**
  String get optionalPath;

  /// No description provided for @smbPathHint.
  ///
  /// In en, this message translates to:
  /// **'Share/video-folder'**
  String get smbPathHint;

  /// No description provided for @serverPathHint.
  ///
  /// In en, this message translates to:
  /// **'For example jellyfin; otherwise leave blank.'**
  String get serverPathHint;

  /// No description provided for @scanExtensions.
  ///
  /// In en, this message translates to:
  /// **'File extensions to scan'**
  String get scanExtensions;

  /// No description provided for @scanExtensionsHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose which file extensions to scan. Hidden files are skipped.'**
  String get scanExtensionsHelp;

  /// No description provided for @scanExtensionsAllFiles.
  ///
  /// In en, this message translates to:
  /// **'With none selected, files are scanned regardless of extension.'**
  String get scanExtensionsAllFiles;

  /// No description provided for @scanExtensionsVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get scanExtensionsVideo;

  /// No description provided for @scanExtensionsAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get scanExtensionsAudio;

  /// No description provided for @scanExtensionsCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get scanExtensionsCustom;

  /// No description provided for @scanExtensionsSelected.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} selected'**
  String scanExtensionsSelected(int count, int total);

  /// No description provided for @scanExtensionsSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get scanExtensionsSelectAll;

  /// No description provided for @scanExtensionsSelectNone.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get scanExtensionsSelectNone;

  /// No description provided for @scanExtensionsAddHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. iso'**
  String get scanExtensionsAddHint;

  /// No description provided for @scanExtensionsInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use letters, digits, - and + only, starting with a letter or digit, up to 16 characters each.'**
  String get scanExtensionsInvalid;

  /// No description provided for @scanExtensionsRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove {extension}'**
  String scanExtensionsRemove(String extension);

  /// No description provided for @scanExtensionsRestoreDefaults.
  ///
  /// In en, this message translates to:
  /// **'Restore defaults'**
  String get scanExtensionsRestoreDefaults;

  /// No description provided for @optionalDomain.
  ///
  /// In en, this message translates to:
  /// **'Workgroup (optional)'**
  String get optionalDomain;

  /// No description provided for @waitingPlex.
  ///
  /// In en, this message translates to:
  /// **'Waiting for Plex authorization…'**
  String get waitingPlex;

  /// No description provided for @signInPlex.
  ///
  /// In en, this message translates to:
  /// **'Sign in to Plex'**
  String get signInPlex;

  /// No description provided for @signInPlexAgain.
  ///
  /// In en, this message translates to:
  /// **'Sign in to Plex again'**
  String get signInPlexAgain;

  /// No description provided for @plexBrowserHelp.
  ///
  /// In en, this message translates to:
  /// **'Sign in to Plex in your browser, then choose a server.'**
  String get plexBrowserHelp;

  /// No description provided for @reopenSignIn.
  ///
  /// In en, this message translates to:
  /// **'Reopen sign-in page'**
  String get reopenSignIn;

  /// No description provided for @server.
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get server;

  /// No description provided for @manualServer.
  ///
  /// In en, this message translates to:
  /// **'Connect manually'**
  String get manualServer;

  /// No description provided for @serverAddress.
  ///
  /// In en, this message translates to:
  /// **'Server address'**
  String get serverAddress;

  /// No description provided for @portInAddress.
  ///
  /// In en, this message translates to:
  /// **'Include a custom port in the address.'**
  String get portInAddress;

  /// No description provided for @accessToken.
  ///
  /// In en, this message translates to:
  /// **'Access token'**
  String get accessToken;

  /// No description provided for @addSource.
  ///
  /// In en, this message translates to:
  /// **'Add media source'**
  String get addSource;

  /// No description provided for @editSource.
  ///
  /// In en, this message translates to:
  /// **'Edit media source'**
  String get editSource;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @optionalName.
  ///
  /// In en, this message translates to:
  /// **'Name (optional)'**
  String get optionalName;

  /// No description provided for @chooseFolder.
  ///
  /// In en, this message translates to:
  /// **'Choose folder'**
  String get chooseFolder;

  /// No description provided for @folderAccessHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose a folder this app is allowed to access.'**
  String get folderAccessHelp;

  /// No description provided for @loadSourcesFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load sources. Try again.'**
  String get loadSourcesFailed;

  /// No description provided for @filePlayFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not play this file.'**
  String get filePlayFailed;

  /// No description provided for @backToParent.
  ///
  /// In en, this message translates to:
  /// **'Back to parent folder'**
  String get backToParent;

  /// No description provided for @disableSourceConfirm.
  ///
  /// In en, this message translates to:
  /// **'Disable media source?'**
  String get disableSourceConfirm;

  /// No description provided for @disable.
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get disable;

  /// No description provided for @toggleSourceFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not change source status. Try again.'**
  String get toggleSourceFailed;

  /// No description provided for @connectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection failed.'**
  String get connectionFailed;

  /// No description provided for @deleteSourceFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the source. Try again.'**
  String get deleteSourceFailed;

  /// No description provided for @folderEmpty.
  ///
  /// In en, this message translates to:
  /// **'No browsable media in this folder.'**
  String get folderEmpty;

  /// No description provided for @addSourceShort.
  ///
  /// In en, this message translates to:
  /// **'Add source'**
  String get addSourceShort;

  /// No description provided for @playerClosed.
  ///
  /// In en, this message translates to:
  /// **'Player is closed'**
  String get playerClosed;

  /// No description provided for @historySaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save history. Playback can continue.'**
  String get historySaveFailed;

  /// No description provided for @adjustFailed.
  ///
  /// In en, this message translates to:
  /// **'Adjustment failed. Try again.'**
  String get adjustFailed;

  /// No description provided for @audioTrack.
  ///
  /// In en, this message translates to:
  /// **'Audio track'**
  String get audioTrack;

  /// No description provided for @noAudioTracks.
  ///
  /// In en, this message translates to:
  /// **'No selectable audio tracks'**
  String get noAudioTracks;

  /// No description provided for @plDefaultAudioTrackOnly.
  ///
  /// In en, this message translates to:
  /// **'This TV plays the video\'s default audio track'**
  String get plDefaultAudioTrackOnly;

  /// No description provided for @subtitleTrack.
  ///
  /// In en, this message translates to:
  /// **'Subtitles'**
  String get subtitleTrack;

  /// No description provided for @noSubtitleTracks.
  ///
  /// In en, this message translates to:
  /// **'No selectable subtitles'**
  String get noSubtitleTracks;

  /// No description provided for @subtitleOff.
  ///
  /// In en, this message translates to:
  /// **'Subtitles off'**
  String get subtitleOff;

  /// No description provided for @numberedSubtitleTrack.
  ///
  /// In en, this message translates to:
  /// **'Subtitle {id}'**
  String numberedSubtitleTrack(int id);

  /// No description provided for @playbackCommandFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t play this. Try reopening it.'**
  String get playbackCommandFailed;

  /// No description provided for @openFileFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the file. Choose again.'**
  String get openFileFailed;

  /// No description provided for @stopPlaybackFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t stop playback. Try going back again.'**
  String get stopPlaybackFailed;

  /// No description provided for @volume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get volume;

  /// No description provided for @brightness.
  ///
  /// In en, this message translates to:
  /// **'Brightness'**
  String get brightness;

  /// No description provided for @rewind.
  ///
  /// In en, this message translates to:
  /// **'Back {seconds} seconds'**
  String rewind(int seconds);

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// No description provided for @forward.
  ///
  /// In en, this message translates to:
  /// **'Forward {seconds} seconds'**
  String forward(int seconds);

  /// No description provided for @playbackSpeed.
  ///
  /// In en, this message translates to:
  /// **'Playback speed'**
  String get playbackSpeed;

  /// No description provided for @morePlaybackSettings.
  ///
  /// In en, this message translates to:
  /// **'More playback settings'**
  String get morePlaybackSettings;

  /// No description provided for @lockControls.
  ///
  /// In en, this message translates to:
  /// **'Lock controls'**
  String get lockControls;

  /// No description provided for @playerVolume.
  ///
  /// In en, this message translates to:
  /// **'Player volume'**
  String get playerVolume;

  /// No description provided for @playerEmpty.
  ///
  /// In en, this message translates to:
  /// **'Open a video to start watching'**
  String get playerEmpty;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @playbackFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t play this file. Check it or try another.'**
  String get playbackFailed;

  /// No description provided for @boost.
  ///
  /// In en, this message translates to:
  /// **'Temporary 2× · Release to restore'**
  String get boost;

  /// No description provided for @unlockControls.
  ///
  /// In en, this message translates to:
  /// **'Unlock controls'**
  String get unlockControls;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get saving;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// No description provided for @watchProgress.
  ///
  /// In en, this message translates to:
  /// **'Watched {position} / {duration} min'**
  String watchProgress(int position, int duration);

  /// No description provided for @metadataProgressLabel.
  ///
  /// In en, this message translates to:
  /// **'Finding media info {done}/{total}'**
  String metadataProgressLabel(int done, int total);

  /// No description provided for @watchedMinutes.
  ///
  /// In en, this message translates to:
  /// **' · Watched {minutes} min'**
  String watchedMinutes(int minutes);

  /// No description provided for @localResource.
  ///
  /// In en, this message translates to:
  /// **'Local file (access checked on playback){progress}'**
  String localResource(String progress);

  /// No description provided for @setupResource.
  ///
  /// In en, this message translates to:
  /// **'Configure or enable the source{progress}'**
  String setupResource(String progress);

  /// No description provided for @removeBindingDescription.
  ///
  /// In en, this message translates to:
  /// **'This source links {count, plural, =1{1 item} other{{count} items}}. Removing it deletes file records, playback progress, and media info for items found only here. Original files are kept.'**
  String removeBindingDescription(int count);

  /// No description provided for @disableSourceDescription.
  ///
  /// In en, this message translates to:
  /// **'{playing} playing, {running} requests in progress. Playback can finish. This source stops accepting new requests. Settings, favorites, and generated files are kept.'**
  String disableSourceDescription(int playing, int running);

  /// No description provided for @deleteSourceDescription.
  ///
  /// In en, this message translates to:
  /// **'This deletes the connection settings, sign-in details, and {fileSources} file sources with their file records, progress, and media info. Original files are kept. The {playing} active playbacks and {running} requests can finish.'**
  String deleteSourceDescription(int fileSources, int playing, int running);

  /// No description provided for @deleteNamedSource.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String deleteNamedSource(String name);

  /// No description provided for @numberedAudioTrack.
  ///
  /// In en, this message translates to:
  /// **'Audio track {id}'**
  String numberedAudioTrack(int id);

  /// No description provided for @remainingTime.
  ///
  /// In en, this message translates to:
  /// **'{time} remaining'**
  String remainingTime(String time);

  /// No description provided for @readSpeed.
  ///
  /// In en, this message translates to:
  /// **'{speed} MB/s'**
  String readSpeed(String speed);

  /// No description provided for @plRemoteBadge.
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get plRemoteBadge;

  /// No description provided for @plRemoteBadgeTip.
  ///
  /// In en, this message translates to:
  /// **'Streaming through remote access. Uses server traffic.'**
  String get plRemoteBadgeTip;

  /// No description provided for @notVerified.
  ///
  /// In en, this message translates to:
  /// **'Not verified yet'**
  String get notVerified;

  /// No description provided for @disabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get disabled;

  /// No description provided for @pendingApply.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pendingApply;

  /// No description provided for @applied.
  ///
  /// In en, this message translates to:
  /// **'Applied'**
  String get applied;

  /// No description provided for @applyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not apply'**
  String get applyFailed;

  /// No description provided for @credentialsMissing.
  ///
  /// In en, this message translates to:
  /// **'Sign-in required'**
  String get credentialsMissing;

  /// No description provided for @credentialsReady.
  ///
  /// In en, this message translates to:
  /// **'Credentials saved'**
  String get credentialsReady;

  /// No description provided for @localSource.
  ///
  /// In en, this message translates to:
  /// **'Local folder'**
  String get localSource;

  /// No description provided for @credentialsUnknown.
  ///
  /// In en, this message translates to:
  /// **'Credential status unknown'**
  String get credentialsUnknown;

  /// No description provided for @screenOrientation.
  ///
  /// In en, this message translates to:
  /// **'Screen orientation'**
  String get screenOrientation;

  /// No description provided for @orientationSystem.
  ///
  /// In en, this message translates to:
  /// **'Follow system'**
  String get orientationSystem;

  /// No description provided for @orientationPortrait.
  ///
  /// In en, this message translates to:
  /// **'Portrait'**
  String get orientationPortrait;

  /// No description provided for @orientationLandscape.
  ///
  /// In en, this message translates to:
  /// **'Landscape'**
  String get orientationLandscape;

  /// No description provided for @videoRotation.
  ///
  /// In en, this message translates to:
  /// **'Video rotation'**
  String get videoRotation;

  /// No description provided for @rotationOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original (0°)'**
  String get rotationOriginal;

  /// No description provided for @sourceReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get sourceReady;

  /// No description provided for @sourceConnectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection failed'**
  String get sourceConnectionFailed;

  /// No description provided for @sourceInitialized.
  ///
  /// In en, this message translates to:
  /// **'Ready to test connection'**
  String get sourceInitialized;

  /// No description provided for @sourceSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved · Not yet verified'**
  String get sourceSaved;

  /// No description provided for @credentialsNotRequired.
  ///
  /// In en, this message translates to:
  /// **'No credentials required'**
  String get credentialsNotRequired;

  /// No description provided for @credentialsUnverified.
  ///
  /// In en, this message translates to:
  /// **'Credentials saved · Not verified'**
  String get credentialsUnverified;

  /// No description provided for @credentialsExpiring.
  ///
  /// In en, this message translates to:
  /// **'Token expires within 7 days'**
  String get credentialsExpiring;

  /// No description provided for @credentialsExpired.
  ///
  /// In en, this message translates to:
  /// **'Token expired'**
  String get credentialsExpired;

  /// No description provided for @credentialsRejected.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed · Update credentials'**
  String get credentialsRejected;

  /// No description provided for @credentialsVerified.
  ///
  /// In en, this message translates to:
  /// **'Connection verified'**
  String get credentialsVerified;

  /// No description provided for @playbackPosition.
  ///
  /// In en, this message translates to:
  /// **'Playback position'**
  String get playbackPosition;

  /// No description provided for @shadHours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get shadHours;

  /// No description provided for @shadMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get shadMinutes;

  /// No description provided for @shadSeconds.
  ///
  /// In en, this message translates to:
  /// **'Seconds'**
  String get shadSeconds;

  /// No description provided for @shadPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get shadPeriod;

  /// No description provided for @shadMorning.
  ///
  /// In en, this message translates to:
  /// **'AM'**
  String get shadMorning;

  /// No description provided for @shadSelectDate.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get shadSelectDate;

  /// No description provided for @shadCut.
  ///
  /// In en, this message translates to:
  /// **'Cut'**
  String get shadCut;

  /// No description provided for @shadCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get shadCopy;

  /// No description provided for @shadPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get shadPaste;

  /// No description provided for @shadSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get shadSelectAll;

  /// No description provided for @shadDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get shadDone;

  /// No description provided for @scanFoundMedia.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 media file found} other{{n} media files found}}'**
  String scanFoundMedia(int n);

  /// No description provided for @detailOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get detailOverview;

  /// No description provided for @detailCast.
  ///
  /// In en, this message translates to:
  /// **'Cast'**
  String get detailCast;

  /// No description provided for @detailDirectors.
  ///
  /// In en, this message translates to:
  /// **'Director'**
  String get detailDirectors;

  /// No description provided for @seasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Season {n}'**
  String seasonLabel(int n);

  /// No description provided for @episodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Episode {n}'**
  String episodeLabel(int n);

  /// No description provided for @detailNoEpisodes.
  ///
  /// In en, this message translates to:
  /// **'No playable episodes yet.'**
  String get detailNoEpisodes;

  /// No description provided for @detailExtras.
  ///
  /// In en, this message translates to:
  /// **'Extras'**
  String get detailExtras;

  /// No description provided for @metadata.
  ///
  /// In en, this message translates to:
  /// **'Metadata'**
  String get metadata;

  /// No description provided for @metadataIdentify.
  ///
  /// In en, this message translates to:
  /// **'Identify / rematch'**
  String get metadataIdentify;

  /// No description provided for @metadataImport.
  ///
  /// In en, this message translates to:
  /// **'Import NFO and artwork from this folder'**
  String get metadataImport;

  /// No description provided for @metadataRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh matched details'**
  String get metadataRefresh;

  /// No description provided for @metadataSource.
  ///
  /// In en, this message translates to:
  /// **'Field sources'**
  String get metadataSource;

  /// No description provided for @metadataFilename.
  ///
  /// In en, this message translates to:
  /// **'Filename'**
  String get metadataFilename;

  /// No description provided for @metadataQuery.
  ///
  /// In en, this message translates to:
  /// **'Title or name'**
  String get metadataQuery;

  /// No description provided for @metadataYear.
  ///
  /// In en, this message translates to:
  /// **'Year (optional)'**
  String get metadataYear;

  /// No description provided for @metadataProviderId.
  ///
  /// In en, this message translates to:
  /// **'TMDB ID (optional)'**
  String get metadataProviderId;

  /// No description provided for @metadataLanguage.
  ///
  /// In en, this message translates to:
  /// **'Metadata language'**
  String get metadataLanguage;

  /// No description provided for @metadataToken.
  ///
  /// In en, this message translates to:
  /// **'TMDB read access token'**
  String get metadataToken;

  /// No description provided for @metadataConfigure.
  ///
  /// In en, this message translates to:
  /// **'Configure TMDB'**
  String get metadataConfigure;

  /// No description provided for @metadataPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Automatically identifies media. Only titles, years, IDs and language are sent to TMDB.'**
  String get metadataPrivacy;

  /// No description provided for @metadataSaved.
  ///
  /// In en, this message translates to:
  /// **'TMDB configuration saved'**
  String get metadataSaved;

  /// No description provided for @metadataCandidates.
  ///
  /// In en, this message translates to:
  /// **'Choose a work'**
  String get metadataCandidates;

  /// No description provided for @metadataChooseChildren.
  ///
  /// In en, this message translates to:
  /// **'Choose a season and episode'**
  String get metadataChooseChildren;

  /// No description provided for @metadataConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm this match'**
  String get metadataConfirm;

  /// No description provided for @metadataKeepLocks.
  ///
  /// In en, this message translates to:
  /// **'Locked details, artwork, playback progress, and media versions are kept.'**
  String get metadataKeepLocks;

  /// No description provided for @metadataOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get metadataOverview;

  /// No description provided for @metadataOriginalTitle.
  ///
  /// In en, this message translates to:
  /// **'Original title'**
  String get metadataOriginalTitle;

  /// No description provided for @metadataGenres.
  ///
  /// In en, this message translates to:
  /// **'Genres'**
  String get metadataGenres;

  /// No description provided for @metadataEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit and lock details'**
  String get metadataEdit;

  /// No description provided for @metadataRestore.
  ///
  /// In en, this message translates to:
  /// **'Use automatic value'**
  String get metadataRestore;

  /// No description provided for @metadataArtwork.
  ///
  /// In en, this message translates to:
  /// **'Choose artwork'**
  String get metadataArtwork;

  /// No description provided for @metadataArtworkLocked.
  ///
  /// In en, this message translates to:
  /// **'Artwork locked'**
  String get metadataArtworkLocked;

  /// No description provided for @metadataReset.
  ///
  /// In en, this message translates to:
  /// **'Reset match'**
  String get metadataReset;

  /// No description provided for @metadataResetDescription.
  ///
  /// In en, this message translates to:
  /// **'This removes imported details and the match. Your edits, locked artwork, and playback data are kept.'**
  String get metadataResetDescription;

  /// No description provided for @metadataClearCache.
  ///
  /// In en, this message translates to:
  /// **'Clear artwork cache'**
  String get metadataClearCache;

  /// No description provided for @metadataBatch.
  ///
  /// In en, this message translates to:
  /// **'Import library metadata'**
  String get metadataBatch;

  /// No description provided for @metadataBatchDone.
  ///
  /// In en, this message translates to:
  /// **'Library metadata import finished. See each item for status.'**
  String get metadataBatchDone;

  /// No description provided for @metadataUnmatched.
  ///
  /// In en, this message translates to:
  /// **'No matching metadata found'**
  String get metadataUnmatched;

  /// No description provided for @metadataAwaiting.
  ///
  /// In en, this message translates to:
  /// **'Choose a match'**
  String get metadataAwaiting;

  /// No description provided for @metadataCompleted.
  ///
  /// In en, this message translates to:
  /// **'Metadata saved'**
  String get metadataCompleted;

  /// No description provided for @metadataCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled or interrupted; saved information is retained'**
  String get metadataCancelled;

  /// No description provided for @metadataBusy.
  ///
  /// In en, this message translates to:
  /// **'Looking up metadata…'**
  String get metadataBusy;

  /// No description provided for @metadataNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Not identified'**
  String get metadataNotStarted;

  /// No description provided for @metadataFailed.
  ///
  /// In en, this message translates to:
  /// **'Metadata could not be read. Existing media remains available.'**
  String get metadataFailed;

  /// No description provided for @metadataConflict.
  ///
  /// In en, this message translates to:
  /// **'Media details point to different titles. Choose the right match.'**
  String get metadataConflict;

  /// No description provided for @metadataStale.
  ///
  /// In en, this message translates to:
  /// **'Information changed during lookup. Search again.'**
  String get metadataStale;

  /// No description provided for @metadataAuth.
  ///
  /// In en, this message translates to:
  /// **'Configure a valid TMDB read access token.'**
  String get metadataAuth;

  /// No description provided for @metadataOffline.
  ///
  /// In en, this message translates to:
  /// **'Network request failed. Please retry when connected.'**
  String get metadataOffline;

  /// No description provided for @metadataPermission.
  ///
  /// In en, this message translates to:
  /// **'The source does not allow reading this attachment.'**
  String get metadataPermission;

  /// No description provided for @metadataRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many TMDB requests. Try again later.'**
  String get metadataRateLimited;

  /// No description provided for @metadataMissingSource.
  ///
  /// In en, this message translates to:
  /// **'Source file missing'**
  String get metadataMissingSource;

  /// No description provided for @metadataForgetToken.
  ///
  /// In en, this message translates to:
  /// **'Remove TMDB token'**
  String get metadataForgetToken;

  /// No description provided for @metadataTokenSaved.
  ///
  /// In en, this message translates to:
  /// **'TMDB token saved on this device.'**
  String get metadataTokenSaved;

  /// No description provided for @metadataTokenMissing.
  ///
  /// In en, this message translates to:
  /// **'No TMDB token configured.'**
  String get metadataTokenMissing;

  /// No description provided for @metadataTokenStatusSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get metadataTokenStatusSaved;

  /// No description provided for @metadataTokenStatusMissing.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get metadataTokenStatusMissing;

  /// No description provided for @metadataSearch.
  ///
  /// In en, this message translates to:
  /// **'Search TMDB'**
  String get metadataSearch;

  /// No description provided for @aiAssistant.
  ///
  /// In en, this message translates to:
  /// **'Ask'**
  String get aiAssistant;

  /// No description provided for @aiPrivacyNotice.
  ///
  /// In en, this message translates to:
  /// **'Your messages, selected context, and tool results go to the model provider you set up.'**
  String get aiPrivacyNotice;

  /// No description provided for @aiWelcome.
  ///
  /// In en, this message translates to:
  /// **'Ask me to find media, continue watching, or control playback. Configure a model to begin.'**
  String get aiWelcome;

  /// No description provided for @aiYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get aiYou;

  /// No description provided for @aiToolResult.
  ///
  /// In en, this message translates to:
  /// **'Tool result'**
  String get aiToolResult;

  /// No description provided for @aiConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Confirm this change'**
  String get aiConfirmAction;

  /// No description provided for @aiApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get aiApprove;

  /// No description provided for @aiInputHint.
  ///
  /// In en, this message translates to:
  /// **'What would you like to watch?'**
  String get aiInputHint;

  /// No description provided for @aiStop.
  ///
  /// In en, this message translates to:
  /// **'Stop generating'**
  String get aiStop;

  /// No description provided for @aiSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get aiSend;

  /// No description provided for @aiToolFailed.
  ///
  /// In en, this message translates to:
  /// **'Tool did not complete'**
  String get aiToolFailed;

  /// No description provided for @aiConfigureFirst.
  ///
  /// In en, this message translates to:
  /// **'In Model settings, enter the API URL, model name, and API key.'**
  String get aiConfigureFirst;

  /// No description provided for @aiSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to send. Check the input length and try again.'**
  String get aiSendFailed;

  /// No description provided for @aiCancelled.
  ///
  /// In en, this message translates to:
  /// **'Generation stopped. Completed actions are retained.'**
  String get aiCancelled;

  /// No description provided for @aiTimeout.
  ///
  /// In en, this message translates to:
  /// **'The request timed out. Completed actions are retained.'**
  String get aiTimeout;

  /// No description provided for @aiBudgetReached.
  ///
  /// In en, this message translates to:
  /// **'Turn limit reached. Completed results are retained.'**
  String get aiBudgetReached;

  /// No description provided for @aiProviderFailed.
  ///
  /// In en, this message translates to:
  /// **'The model request failed. Check your API key, URL, and model.'**
  String get aiProviderFailed;

  /// No description provided for @aiInterrupted.
  ///
  /// In en, this message translates to:
  /// **'The app closed before this finished. Actions won’t run again.'**
  String get aiInterrupted;

  /// No description provided for @aiTokenUsage.
  ///
  /// In en, this message translates to:
  /// **'Reported tokens: {count}'**
  String aiTokenUsage(int count);

  /// No description provided for @aiModelSettings.
  ///
  /// In en, this message translates to:
  /// **'Model settings'**
  String get aiModelSettings;

  /// No description provided for @aiProviderDescription.
  ///
  /// In en, this message translates to:
  /// **'OpenAI-compatible API. Keys are stored only on this device.'**
  String get aiProviderDescription;

  /// No description provided for @aiEndpoint.
  ///
  /// In en, this message translates to:
  /// **'API URL'**
  String get aiEndpoint;

  /// No description provided for @aiModel.
  ///
  /// In en, this message translates to:
  /// **'Model name'**
  String get aiModel;

  /// No description provided for @aiApiKey.
  ///
  /// In en, this message translates to:
  /// **'API key'**
  String get aiApiKey;

  /// No description provided for @aiKeyRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter an API key'**
  String get aiKeyRequired;

  /// No description provided for @aiKeySaved.
  ///
  /// In en, this message translates to:
  /// **'Leave blank to keep the saved key'**
  String get aiKeySaved;

  /// No description provided for @aiSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to save. Check the configuration and credential store access.'**
  String get aiSaveFailed;

  /// No description provided for @aiExecuting.
  ///
  /// In en, this message translates to:
  /// **'Running {name}…'**
  String aiExecuting(String name);

  /// No description provided for @aiAuthenticationFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t authenticate. Check that your API key and URL are from the same provider.'**
  String get aiAuthenticationFailed;

  /// No description provided for @aiRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Provider rate limit reached. Try again later.'**
  String get aiRateLimited;

  /// No description provided for @aiRequestRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Requests are too frequent. Wait a minute and try again.'**
  String get aiRequestRateLimited;

  /// No description provided for @aiDailyQuotaExceeded.
  ///
  /// In en, this message translates to:
  /// **'Today\'s free allowance is used up. Try again tomorrow, or use your own model service in Settings.'**
  String get aiDailyQuotaExceeded;

  /// No description provided for @aiProviderBusy.
  ///
  /// In en, this message translates to:
  /// **'The model service is busy. Try again later.'**
  String get aiProviderBusy;

  /// No description provided for @aiProtocolMismatch.
  ///
  /// In en, this message translates to:
  /// **'This API URL or model doesn’t support the request. Check the connection test results.'**
  String get aiProtocolMismatch;

  /// No description provided for @aiTextToolCall.
  ///
  /// In en, this message translates to:
  /// **'The model still returned tool calls as text after retrying. Check whether the model and API support tool calls.'**
  String get aiTextToolCall;

  /// No description provided for @metadataAutomaticQueued.
  ///
  /// In en, this message translates to:
  /// **'Queued for identification'**
  String get metadataAutomaticQueued;

  /// No description provided for @metadataAutomaticWaitingConfig.
  ///
  /// In en, this message translates to:
  /// **'Add a valid TMDB token to find media info automatically. Local NFO import and playback are still available.'**
  String get metadataAutomaticWaitingConfig;

  /// No description provided for @metadataAutomaticRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry unfinished lookups'**
  String get metadataAutomaticRetry;

  /// No description provided for @metadataAutomaticStatus.
  ///
  /// In en, this message translates to:
  /// **'Background lookup · {queued} queued · {running} checking · {waiting} need a choice · {failed} failed'**
  String metadataAutomaticStatus(
    int queued,
    int running,
    int waiting,
    int failed,
  );

  /// No description provided for @fileSources.
  ///
  /// In en, this message translates to:
  /// **'File sources'**
  String get fileSources;

  /// No description provided for @nameFileSource.
  ///
  /// In en, this message translates to:
  /// **'Name this file source'**
  String get nameFileSource;

  /// No description provided for @fileSourceEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get fileSourceEnable;

  /// No description provided for @fileSourceDisable.
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get fileSourceDisable;

  /// No description provided for @fileSourceDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get fileSourceDisabled;

  /// No description provided for @noFileSources.
  ///
  /// In en, this message translates to:
  /// **'No file sources yet. Add a folder to build your library.'**
  String get noFileSources;

  /// No description provided for @removeFileSourceConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove this file source?'**
  String get removeFileSourceConfirm;

  /// No description provided for @libraryEmptyNoMedia.
  ///
  /// In en, this message translates to:
  /// **'No media found. Scan again or check your file names.'**
  String get libraryEmptyNoMedia;

  /// No description provided for @chooseFolderDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose a folder as a file source. Scanning adds media to your library without downloading it.'**
  String get chooseFolderDescription;

  /// No description provided for @confirmFolder.
  ///
  /// In en, this message translates to:
  /// **'Use this folder'**
  String get confirmFolder;

  /// No description provided for @libraryNoFileSources.
  ///
  /// In en, this message translates to:
  /// **'No file sources yet. Add a folder to a connection under Sources.'**
  String get libraryNoFileSources;

  /// No description provided for @sourceTabConnections.
  ///
  /// In en, this message translates to:
  /// **'Connections'**
  String get sourceTabConnections;

  /// No description provided for @sourceTabFileSources.
  ///
  /// In en, this message translates to:
  /// **'File sources'**
  String get sourceTabFileSources;

  /// No description provided for @aiNewChat.
  ///
  /// In en, this message translates to:
  /// **'New conversation'**
  String get aiNewChat;

  /// No description provided for @aiChatHistory.
  ///
  /// In en, this message translates to:
  /// **'Conversations'**
  String get aiChatHistory;

  /// No description provided for @aiShowMedia.
  ///
  /// In en, this message translates to:
  /// **'Show home content'**
  String get aiShowMedia;

  /// No description provided for @aiExpandChat.
  ///
  /// In en, this message translates to:
  /// **'Expand on Home'**
  String get aiExpandChat;

  /// No description provided for @aiLatest.
  ///
  /// In en, this message translates to:
  /// **'Back to latest'**
  String get aiLatest;

  /// No description provided for @aiDraftNext.
  ///
  /// In en, this message translates to:
  /// **'Replying. You can draft your next message.'**
  String get aiDraftNext;

  /// No description provided for @aiSuggestMedia.
  ///
  /// In en, this message translates to:
  /// **'Help me find a movie'**
  String get aiSuggestMedia;

  /// No description provided for @aiSuggestResume.
  ///
  /// In en, this message translates to:
  /// **'Where did I leave off?'**
  String get aiSuggestResume;

  /// No description provided for @aiToolPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing'**
  String get aiToolPreparing;

  /// No description provided for @aiToolRunning.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get aiToolRunning;

  /// No description provided for @aiToolWaiting.
  ///
  /// In en, this message translates to:
  /// **'Awaiting confirmation'**
  String get aiToolWaiting;

  /// No description provided for @aiToolSucceeded.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get aiToolSucceeded;

  /// No description provided for @aiToolCancelled.
  ///
  /// In en, this message translates to:
  /// **'Not executed or cancelled'**
  String get aiToolCancelled;

  /// No description provided for @aiActionExpired.
  ///
  /// In en, this message translates to:
  /// **'This action is no longer available. Select again.'**
  String get aiActionExpired;

  /// No description provided for @aiRemoteImageBlocked.
  ///
  /// In en, this message translates to:
  /// **'Remote image not loaded'**
  String get aiRemoteImageBlocked;

  /// No description provided for @aiOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Open external link?'**
  String get aiOpenLink;

  /// No description provided for @aiLinkBlocked.
  ///
  /// In en, this message translates to:
  /// **'This link cannot be opened'**
  String get aiLinkBlocked;

  /// No description provided for @aiTaskSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Task submitted'**
  String get aiTaskSubmitted;

  /// No description provided for @aiPartialFailure.
  ///
  /// In en, this message translates to:
  /// **'Some sources are unavailable'**
  String get aiPartialFailure;

  /// No description provided for @aiMoreResults.
  ///
  /// In en, this message translates to:
  /// **'More results are available. Ask to see another page.'**
  String get aiMoreResults;

  /// No description provided for @aiNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matching results'**
  String get aiNoResults;

  /// No description provided for @aiUntitledChat.
  ///
  /// In en, this message translates to:
  /// **'New conversation'**
  String get aiUntitledChat;

  /// No description provided for @aiHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get aiHistoryEmpty;

  /// No description provided for @aiReplying.
  ///
  /// In en, this message translates to:
  /// **'Replying…'**
  String get aiReplying;

  /// No description provided for @aiToolSummary.
  ///
  /// In en, this message translates to:
  /// **'Actions and results come from local services'**
  String get aiToolSummary;

  /// No description provided for @aiEarlier.
  ///
  /// In en, this message translates to:
  /// **'Load earlier messages'**
  String get aiEarlier;

  /// No description provided for @anonymousHelp.
  ///
  /// In en, this message translates to:
  /// **'Leave username and password blank for anonymous access.'**
  String get anonymousHelp;

  /// No description provided for @s3AccessKey.
  ///
  /// In en, this message translates to:
  /// **'Access Key ID'**
  String get s3AccessKey;

  /// No description provided for @s3SecretKey.
  ///
  /// In en, this message translates to:
  /// **'Secret Access Key'**
  String get s3SecretKey;

  /// No description provided for @s3AnonymousHelp.
  ///
  /// In en, this message translates to:
  /// **'Public buckets need no keys.'**
  String get s3AnonymousHelp;

  /// No description provided for @s3Region.
  ///
  /// In en, this message translates to:
  /// **'Region (optional, default us-east-1)'**
  String get s3Region;

  /// No description provided for @s3PathHint.
  ///
  /// In en, this message translates to:
  /// **'bucket/optional-prefix, e.g. media/movies'**
  String get s3PathHint;

  /// No description provided for @remotePathHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. media/movies; leave blank for the root'**
  String get remotePathHint;

  /// No description provided for @dlnaSearch.
  ///
  /// In en, this message translates to:
  /// **'Search local network'**
  String get dlnaSearch;

  /// No description provided for @dlnaSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching…'**
  String get dlnaSearching;

  /// No description provided for @dlnaNoDevices.
  ///
  /// In en, this message translates to:
  /// **'No media servers found. You can enter the device description URL manually.'**
  String get dlnaNoDevices;

  /// No description provided for @lanDiscoveryNoServices.
  ///
  /// In en, this message translates to:
  /// **'No services found on your local network. You can enter the server address manually.'**
  String get lanDiscoveryNoServices;

  /// No description provided for @dlnaDevice.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get dlnaDevice;

  /// No description provided for @dlnaAddress.
  ///
  /// In en, this message translates to:
  /// **'Device description URL'**
  String get dlnaAddress;

  /// No description provided for @dlnaAddressHelp.
  ///
  /// In en, this message translates to:
  /// **'Filled in when you pick a discovered device; you can also enter it manually.'**
  String get dlnaAddressHelp;

  /// No description provided for @aiOpenExternal.
  ///
  /// In en, this message translates to:
  /// **'Open link'**
  String get aiOpenExternal;

  /// No description provided for @serverBrowseAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get serverBrowseAll;

  /// No description provided for @serverUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach this server'**
  String get serverUnavailable;

  /// No description provided for @serverEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get serverEmpty;

  /// No description provided for @serverLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get serverLoadMore;

  /// No description provided for @localLibrary.
  ///
  /// In en, this message translates to:
  /// **'Local library'**
  String get localLibrary;

  /// No description provided for @remoteHomeAccess.
  ///
  /// In en, this message translates to:
  /// **'Home remote access'**
  String get remoteHomeAccess;

  /// No description provided for @remoteProxy.
  ///
  /// In en, this message translates to:
  /// **'Service (frpc proxy)'**
  String get remoteProxy;

  /// No description provided for @remoteNoProxies.
  ///
  /// In en, this message translates to:
  /// **'No remote services are available. Join a Space in Settings → Sharing & Sync, then refresh the remote services.'**
  String get remoteNoProxies;

  /// No description provided for @remoteProxyMissing.
  ///
  /// In en, this message translates to:
  /// **'{name} (missing from app settings)'**
  String remoteProxyMissing(String name);

  /// No description provided for @remoteLanAddress.
  ///
  /// In en, this message translates to:
  /// **'Paired LAN HTTPS address'**
  String get remoteLanAddress;

  /// No description provided for @remoteLanFingerprint.
  ///
  /// In en, this message translates to:
  /// **'LAN service certificate SHA-256'**
  String get remoteLanFingerprint;

  /// No description provided for @remoteLanIdentityHelp.
  ///
  /// In en, this message translates to:
  /// **'Confirm the 64-digit hexadecimal fingerprint through a trusted channel. The certificate must also pass system trust checks.'**
  String get remoteLanIdentityHelp;

  /// No description provided for @remoteAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic: verified LAN, otherwise remote'**
  String get remoteAutomatic;

  /// No description provided for @remoteLocalOnly.
  ///
  /// In en, this message translates to:
  /// **'LAN only'**
  String get remoteLocalOnly;

  /// No description provided for @remoteRemoteOnly.
  ///
  /// In en, this message translates to:
  /// **'Remote only'**
  String get remoteRemoteOnly;

  /// No description provided for @developerMode.
  ///
  /// In en, this message translates to:
  /// **'Developer mode'**
  String get developerMode;

  /// No description provided for @developerModeDescription.
  ///
  /// In en, this message translates to:
  /// **'Show debugging tools.'**
  String get developerModeDescription;

  /// No description provided for @debugToolsSwitch.
  ///
  /// In en, this message translates to:
  /// **'Debug tools'**
  String get debugToolsSwitch;

  /// No description provided for @developerEntryUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Developer entry is now shown in Settings.'**
  String get developerEntryUnlocked;

  /// No description provided for @developerEntryAlreadyUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Developer entry is already shown.'**
  String get developerEntryAlreadyUnlocked;

  /// No description provided for @developerUnlockRemaining.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more tap to show the developer entry} other{{count} more taps to show the developer entry}}'**
  String developerUnlockRemaining(int count);

  /// No description provided for @metadataConfigureInSettings.
  ///
  /// In en, this message translates to:
  /// **'Add a read access token in Settings → TMDB to search.'**
  String get metadataConfigureInSettings;

  /// No description provided for @scrapeManagement.
  ///
  /// In en, this message translates to:
  /// **'Imported media info'**
  String get scrapeManagement;

  /// No description provided for @scrapedCount.
  ///
  /// In en, this message translates to:
  /// **'Items with imported info'**
  String get scrapedCount;

  /// No description provided for @scrapedCountValue.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String scrapedCountValue(int count);

  /// No description provided for @scrapeStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage used'**
  String get scrapeStorage;

  /// No description provided for @scrapeStorageDetail.
  ///
  /// In en, this message translates to:
  /// **'Database {database} · Image cache {artwork}'**
  String scrapeStorageDetail(String database, String artwork);

  /// No description provided for @scrapeLoading.
  ///
  /// In en, this message translates to:
  /// **'Calculating…'**
  String get scrapeLoading;

  /// No description provided for @scrapeClear.
  ///
  /// In en, this message translates to:
  /// **'Clear imported media info'**
  String get scrapeClear;

  /// No description provided for @scrapeClearHint.
  ///
  /// In en, this message translates to:
  /// **'Deletes TMDB and NFO details and cached posters.'**
  String get scrapeClearHint;

  /// No description provided for @scrapeClearTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear imported media info?'**
  String get scrapeClearTitle;

  /// No description provided for @scrapeClearDescription.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes TMDB and NFO details, matches, and downloaded posters. It keeps video files, playback progress, server-provided details, and your edits. Automatic lookup restarts if TMDB is set up.'**
  String get scrapeClearDescription;

  /// No description provided for @scrapeCleared.
  ///
  /// In en, this message translates to:
  /// **'Imported media info cleared.'**
  String get scrapeCleared;

  /// No description provided for @scrapeClearFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not clear. Try again later.'**
  String get scrapeClearFailed;

  /// No description provided for @artworkCacheLimit.
  ///
  /// In en, this message translates to:
  /// **'Image cache limit'**
  String get artworkCacheLimit;

  /// No description provided for @artworkCacheLimitDescription.
  ///
  /// In en, this message translates to:
  /// **'Removes oldest downloads when full. Locked images are kept.'**
  String get artworkCacheLimitDescription;

  /// No description provided for @metadataProgressDone.
  ///
  /// In en, this message translates to:
  /// **'Media lookup complete'**
  String get metadataProgressDone;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @addFileSourceShort.
  ///
  /// In en, this message translates to:
  /// **'Add folder'**
  String get addFileSourceShort;

  /// No description provided for @shelfViewAll.
  ///
  /// In en, this message translates to:
  /// **'All · {count}'**
  String shelfViewAll(int count);

  /// No description provided for @recentlyAdded.
  ///
  /// In en, this message translates to:
  /// **'Recently added'**
  String get recentlyAdded;

  /// Badge above the randomly featured title on the home hero.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get homeFeatured;

  /// Secondary home hero button opening the featured title's detail page.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get homeHeroDetails;

  /// Detail play button when the title is in progress.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get detailResume;

  /// No description provided for @detailResumeEpisode.
  ///
  /// In en, this message translates to:
  /// **'Resume S{season} · E{episode}'**
  String detailResumeEpisode(int season, int episode);

  /// No description provided for @detailMovieParts.
  ///
  /// In en, this message translates to:
  /// **'Movie parts'**
  String get detailMovieParts;

  /// No description provided for @moviePartNumber.
  ///
  /// In en, this message translates to:
  /// **'Part {number}'**
  String moviePartNumber(int number);

  /// No description provided for @detailPlayEpisode.
  ///
  /// In en, this message translates to:
  /// **'Play S{season} · E{episode}'**
  String detailPlayEpisode(int season, int episode);

  /// No description provided for @detailMinutesLeft.
  ///
  /// In en, this message translates to:
  /// **'{n} min left'**
  String detailMinutesLeft(int n);

  /// No description provided for @detailVersionTag.
  ///
  /// In en, this message translates to:
  /// **'Version · {tag}'**
  String detailVersionTag(String tag);

  /// No description provided for @detailStarring.
  ///
  /// In en, this message translates to:
  /// **'Starring'**
  String get detailStarring;

  /// No description provided for @detailSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get detailSource;

  /// No description provided for @detailMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get detailMore;

  /// No description provided for @tvShows.
  ///
  /// In en, this message translates to:
  /// **'TV shows'**
  String get tvShows;

  /// No description provided for @seasonCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 season} other{{n} seasons}}'**
  String seasonCount(int n);

  /// No description provided for @seasonEpisodeShort.
  ///
  /// In en, this message translates to:
  /// **'S{season} E{episode}'**
  String seasonEpisodeShort(int season, int episode);

  /// No description provided for @detailCastAndCrew.
  ///
  /// In en, this message translates to:
  /// **'Cast & Crew'**
  String get detailCastAndCrew;

  /// No description provided for @detailGenres.
  ///
  /// In en, this message translates to:
  /// **'Genres'**
  String get detailGenres;

  /// No description provided for @detailCollection.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get detailCollection;

  /// No description provided for @detailVersions.
  ///
  /// In en, this message translates to:
  /// **'Versions'**
  String get detailVersions;

  /// No description provided for @detailViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get detailViewAll;

  /// No description provided for @detailScrollStart.
  ///
  /// In en, this message translates to:
  /// **'Back to start'**
  String get detailScrollStart;

  /// No description provided for @detailScrollEnd.
  ///
  /// In en, this message translates to:
  /// **'Jump to end'**
  String get detailScrollEnd;

  /// No description provided for @detailEpisodeCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 episode} other{{count} episodes}}'**
  String detailEpisodeCount(int count);

  /// No description provided for @detailMovieCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 movie} other{{n} movies}}'**
  String detailMovieCount(int n);

  /// No description provided for @detailRuntime.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String detailRuntime(int n);

  /// No description provided for @markWatched.
  ///
  /// In en, this message translates to:
  /// **'Mark as watched'**
  String get markWatched;

  /// No description provided for @markUnwatched.
  ///
  /// In en, this message translates to:
  /// **'Mark as unwatched'**
  String get markUnwatched;

  /// No description provided for @aiMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get aiMore;

  /// No description provided for @aiGreeting.
  ///
  /// In en, this message translates to:
  /// **'What would you like to watch tonight?'**
  String get aiGreeting;

  /// No description provided for @aiSuggestTonight.
  ///
  /// In en, this message translates to:
  /// **'Recommend a movie for tonight'**
  String get aiSuggestTonight;

  /// No description provided for @aiSuggestContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue what I was watching'**
  String get aiSuggestContinue;

  /// No description provided for @aiSuggestSciFi.
  ///
  /// In en, this message translates to:
  /// **'What sci-fi is in my library?'**
  String get aiSuggestSciFi;

  /// No description provided for @aiTestConnection.
  ///
  /// In en, this message translates to:
  /// **'Test connection'**
  String get aiTestConnection;

  /// No description provided for @aiCheckingConnection.
  ///
  /// In en, this message translates to:
  /// **'Testing connection…'**
  String get aiCheckingConnection;

  /// No description provided for @aiConnectionOk.
  ///
  /// In en, this message translates to:
  /// **'Connection test passed (not saved yet). Tap Save to apply.'**
  String get aiConnectionOk;

  /// No description provided for @aiConnectionOkNoTools.
  ///
  /// In en, this message translates to:
  /// **'Connection test passed without tool support (not saved yet). Tap Save to apply.'**
  String get aiConnectionOkNoTools;

  /// No description provided for @aiInvalidSettings.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid HTTPS API URL and a model name.'**
  String get aiInvalidSettings;

  /// No description provided for @remoteConnectionMode.
  ///
  /// In en, this message translates to:
  /// **'Connection mode'**
  String get remoteConnectionMode;

  /// No description provided for @ffmpegSnapshotDebug.
  ///
  /// In en, this message translates to:
  /// **'FFmpeg snapshot debug'**
  String get ffmpegSnapshotDebug;

  /// No description provided for @ffmpegSnapshotAgain.
  ///
  /// In en, this message translates to:
  /// **'Take another'**
  String get ffmpegSnapshotAgain;

  /// No description provided for @ffmpegSnapshotAt.
  ///
  /// In en, this message translates to:
  /// **'Frame at {time} of {duration}'**
  String ffmpegSnapshotAt(String time, String duration);

  /// No description provided for @ffmpegSnapshotFailed.
  ///
  /// In en, this message translates to:
  /// **'Snapshot failed ({reason}).'**
  String ffmpegSnapshotFailed(String reason);

  /// No description provided for @ffmpegUnavailable.
  ///
  /// In en, this message translates to:
  /// **'FFmpeg processing is not available in this build.'**
  String get ffmpegUnavailable;

  /// No description provided for @asrDebugTitle.
  ///
  /// In en, this message translates to:
  /// **'Audio & subtitle debug'**
  String get asrDebugTitle;

  /// No description provided for @asrChooseEpisode.
  ///
  /// In en, this message translates to:
  /// **'Choose an episode'**
  String get asrChooseEpisode;

  /// No description provided for @asrSectionResource.
  ///
  /// In en, this message translates to:
  /// **'Current resource'**
  String get asrSectionResource;

  /// No description provided for @asrSectionInput.
  ///
  /// In en, this message translates to:
  /// **'Input'**
  String get asrSectionInput;

  /// No description provided for @asrSectionBackend.
  ///
  /// In en, this message translates to:
  /// **'Recognition'**
  String get asrSectionBackend;

  /// No description provided for @asrSectionActions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get asrSectionActions;

  /// No description provided for @asrSectionStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get asrSectionStatus;

  /// No description provided for @asrSectionAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio result'**
  String get asrSectionAudio;

  /// No description provided for @asrSectionSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Subtitles'**
  String get asrSectionSubtitles;

  /// No description provided for @asrSectionDebug.
  ///
  /// In en, this message translates to:
  /// **'Debug info'**
  String get asrSectionDebug;

  /// No description provided for @asrTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get asrTitle;

  /// No description provided for @asrEpisode.
  ///
  /// In en, this message translates to:
  /// **'Episode'**
  String get asrEpisode;

  /// No description provided for @asrVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get asrVersion;

  /// No description provided for @asrDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get asrDuration;

  /// No description provided for @asrUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get asrUnknown;

  /// No description provided for @asrStart.
  ///
  /// In en, this message translates to:
  /// **'Start (s or mm:ss)'**
  String get asrStart;

  /// No description provided for @asrEnd.
  ///
  /// In en, this message translates to:
  /// **'End (s or mm:ss)'**
  String get asrEnd;

  /// No description provided for @asrWhole.
  ///
  /// In en, this message translates to:
  /// **'Whole episode'**
  String get asrWhole;

  /// No description provided for @asrRangeHint.
  ///
  /// In en, this message translates to:
  /// **'The first 60 seconds are selected. Choose Whole episode to process it all.'**
  String get asrRangeHint;

  /// No description provided for @asrWholeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The duration is unknown. Choose a range to process.'**
  String get asrWholeUnavailable;

  /// No description provided for @asrRangeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Choose an end time after the start and within the video’s duration.'**
  String get asrRangeInvalid;

  /// No description provided for @asrChannels.
  ///
  /// In en, this message translates to:
  /// **'{n} ch'**
  String asrChannels(int n);

  /// No description provided for @asrNotDecodable.
  ///
  /// In en, this message translates to:
  /// **'not decodable'**
  String get asrNotDecodable;

  /// No description provided for @asrEmbedded.
  ///
  /// In en, this message translates to:
  /// **'On device'**
  String get asrEmbedded;

  /// No description provided for @asrHttp.
  ///
  /// In en, this message translates to:
  /// **'HTTP service'**
  String get asrHttp;

  /// No description provided for @asrNoBackends.
  ///
  /// In en, this message translates to:
  /// **'Set up a recognition service or model.'**
  String get asrNoBackends;

  /// No description provided for @asrChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get asrChecking;

  /// No description provided for @asrBackendReady.
  ///
  /// In en, this message translates to:
  /// **'Ready · {engine} · model {revision}'**
  String asrBackendReady(String engine, String revision);

  /// No description provided for @asrBackendUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable: {reason}'**
  String asrBackendUnavailable(String reason);

  /// No description provided for @asrExtractOnly.
  ///
  /// In en, this message translates to:
  /// **'Extract audio only'**
  String get asrExtractOnly;

  /// No description provided for @asrExtractAndTranscribe.
  ///
  /// In en, this message translates to:
  /// **'Extract audio and make subtitles'**
  String get asrExtractAndTranscribe;

  /// No description provided for @asrStagePreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing media'**
  String get asrStagePreparing;

  /// No description provided for @asrStageExtracting.
  ///
  /// In en, this message translates to:
  /// **'Extracting audio'**
  String get asrStageExtracting;

  /// No description provided for @asrStageUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading'**
  String get asrStageUploading;

  /// No description provided for @asrStageQueued.
  ///
  /// In en, this message translates to:
  /// **'Queued'**
  String get asrStageQueued;

  /// No description provided for @asrStageTranscribing.
  ///
  /// In en, this message translates to:
  /// **'Transcribing speech'**
  String get asrStageTranscribing;

  /// No description provided for @asrStageFormatting.
  ///
  /// In en, this message translates to:
  /// **'Building subtitles'**
  String get asrStageFormatting;

  /// No description provided for @asrCancelling.
  ///
  /// In en, this message translates to:
  /// **'Cancelling…'**
  String get asrCancelling;

  /// No description provided for @asrCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get asrCancelled;

  /// No description provided for @asrSucceeded.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get asrSucceeded;

  /// No description provided for @asrFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed: {reason}'**
  String asrFailed(String reason);

  /// No description provided for @asrAudioTrack.
  ///
  /// In en, this message translates to:
  /// **'Track'**
  String get asrAudioTrack;

  /// No description provided for @asrAudioFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get asrAudioFormat;

  /// No description provided for @asrAudioSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get asrAudioSize;

  /// No description provided for @asrAudioReused.
  ///
  /// In en, this message translates to:
  /// **'Using audio from a matching extraction'**
  String get asrAudioReused;

  /// No description provided for @asrNoSpeech.
  ///
  /// In en, this message translates to:
  /// **'No speech recognized in this range.'**
  String get asrNoSpeech;

  /// No description provided for @asrWholeResult.
  ///
  /// In en, this message translates to:
  /// **'Whole episode'**
  String get asrWholeResult;

  /// No description provided for @asrPartialResult.
  ///
  /// In en, this message translates to:
  /// **'Selected range: {start} – {end}'**
  String asrPartialResult(String start, String end);

  /// No description provided for @asrSave.
  ///
  /// In en, this message translates to:
  /// **'Save subtitle'**
  String get asrSave;

  /// No description provided for @asrExport.
  ///
  /// In en, this message translates to:
  /// **'Export…'**
  String get asrExport;

  /// No description provided for @asrExported.
  ///
  /// In en, this message translates to:
  /// **'Exported.'**
  String get asrExported;

  /// No description provided for @asrSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved. Look for “Recognized” in the subtitle list.'**
  String get asrSaved;

  /// No description provided for @asrSavedPartial.
  ///
  /// In en, this message translates to:
  /// **'Saved this range. Look for “Recognized” in the subtitle list.'**
  String get asrSavedPartial;

  /// No description provided for @asrSaveHint.
  ///
  /// In en, this message translates to:
  /// **'Save before leaving to keep a new subtitle. Existing subtitles and playback stay the same.'**
  String get asrSaveHint;

  /// No description provided for @asrTaskId.
  ///
  /// In en, this message translates to:
  /// **'Task ID'**
  String get asrTaskId;

  /// No description provided for @asrBackendLabel.
  ///
  /// In en, this message translates to:
  /// **'Backend'**
  String get asrBackendLabel;

  /// No description provided for @asrModel.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get asrModel;

  /// No description provided for @asrEngine.
  ///
  /// In en, this message translates to:
  /// **'Engine'**
  String get asrEngine;

  /// No description provided for @asrLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language (auto / zh / en …)'**
  String get asrLanguage;

  /// No description provided for @asrRemoteJob.
  ///
  /// In en, this message translates to:
  /// **'Remote job'**
  String get asrRemoteJob;

  /// No description provided for @asrError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get asrError;

  /// No description provided for @asrContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get asrContinue;

  /// No description provided for @asrWholeTitle.
  ///
  /// In en, this message translates to:
  /// **'Process the full video?'**
  String get asrWholeTitle;

  /// No description provided for @asrWholeBody.
  ///
  /// In en, this message translates to:
  /// **'Duration {duration}, about {size} of audio. This may take a while.'**
  String asrWholeBody(String duration, String size);

  /// No description provided for @asrUploadTitle.
  ///
  /// In en, this message translates to:
  /// **'Upload audio to a recognition service?'**
  String get asrUploadTitle;

  /// No description provided for @asrUploadBody.
  ///
  /// In en, this message translates to:
  /// **'Audio of {range} will be uploaded to {host}. {insecure}'**
  String asrUploadBody(String host, String range, String insecure);

  /// No description provided for @asrUploadInsecure.
  ///
  /// In en, this message translates to:
  /// **'This service uses HTTP, so your audio travels unencrypted.'**
  String get asrUploadInsecure;

  /// No description provided for @asrUploadAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow upload'**
  String get asrUploadAllow;

  /// No description provided for @asrUploadAuthorized.
  ///
  /// In en, this message translates to:
  /// **'uploads allowed'**
  String get asrUploadAuthorized;

  /// No description provided for @asrErrorNoAudio.
  ///
  /// In en, this message translates to:
  /// **'This file has no audio track.'**
  String get asrErrorNoAudio;

  /// No description provided for @asrErrorDurationUnknown.
  ///
  /// In en, this message translates to:
  /// **'Duration unknown.'**
  String get asrErrorDurationUnknown;

  /// No description provided for @asrErrorModelMissing.
  ///
  /// In en, this message translates to:
  /// **'Model not installed.'**
  String get asrErrorModelMissing;

  /// No description provided for @asrErrorEngineUnavailable.
  ///
  /// In en, this message translates to:
  /// **'On-device recognition is not supported in this version.'**
  String get asrErrorEngineUnavailable;

  /// No description provided for @asrErrorUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t reach the service.'**
  String get asrErrorUnreachable;

  /// No description provided for @asrErrorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'The service couldn’t sign you in. Check your access token.'**
  String get asrErrorUnauthorized;

  /// No description provided for @asrErrorUploadConsent.
  ///
  /// In en, this message translates to:
  /// **'Upload to this service has not been authorized.'**
  String get asrErrorUploadConsent;

  /// No description provided for @asrErrorTls.
  ///
  /// In en, this message translates to:
  /// **'The service certificate could not be verified.'**
  String get asrErrorTls;

  /// No description provided for @asrErrorRemoteStream.
  ///
  /// In en, this message translates to:
  /// **'This source cannot be read locally yet.'**
  String get asrErrorRemoteStream;

  /// No description provided for @asrErrorTrackChanged.
  ///
  /// In en, this message translates to:
  /// **'The file changed. Choose the audio track again.'**
  String get asrErrorTrackChanged;

  /// No description provided for @asrSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition'**
  String get asrSettingsTitle;

  /// No description provided for @asrModelFooter.
  ///
  /// In en, this message translates to:
  /// **'Download a model to use it. OpenPlayX checks the file first.'**
  String get asrModelFooter;

  /// No description provided for @asrModelDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get asrModelDownload;

  /// No description provided for @asrModelDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading {done} / {total}'**
  String asrModelDownloading(String done, String total);

  /// No description provided for @asrModelDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Download failed or the file did not verify.'**
  String get asrModelDownloadFailed;

  /// No description provided for @asrModelImport.
  ///
  /// In en, this message translates to:
  /// **'Import model file…'**
  String get asrModelImport;

  /// No description provided for @asrModelImportRejected.
  ///
  /// In en, this message translates to:
  /// **'The model file’s size or checksum does not match.'**
  String get asrModelImportRejected;

  /// No description provided for @asrModelInstalled.
  ///
  /// In en, this message translates to:
  /// **'Installed'**
  String get asrModelInstalled;

  /// No description provided for @asrModelInUse.
  ///
  /// In en, this message translates to:
  /// **'Installed · in use'**
  String get asrModelInUse;

  /// No description provided for @asrModelNotInstalled.
  ///
  /// In en, this message translates to:
  /// **'Not installed'**
  String get asrModelNotInstalled;

  /// No description provided for @asrModelUse.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get asrModelUse;

  /// No description provided for @asrModelRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get asrModelRemove;

  /// No description provided for @asrServicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Recognition services'**
  String get asrServicesTitle;

  /// No description provided for @asrAddService.
  ///
  /// In en, this message translates to:
  /// **'Add HTTP service'**
  String get asrAddService;

  /// No description provided for @asrEditService.
  ///
  /// In en, this message translates to:
  /// **'Edit service'**
  String get asrEditService;

  /// No description provided for @asrRemoveService.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get asrRemoveService;

  /// No description provided for @asrServicePrivacy.
  ///
  /// In en, this message translates to:
  /// **'Uploads audio with your permission; excludes video links and NAS credentials.'**
  String get asrServicePrivacy;

  /// No description provided for @asrServiceName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get asrServiceName;

  /// No description provided for @asrServiceUrl.
  ///
  /// In en, this message translates to:
  /// **'Service URL'**
  String get asrServiceUrl;

  /// No description provided for @asrServiceToken.
  ///
  /// In en, this message translates to:
  /// **'Access token'**
  String get asrServiceToken;

  /// No description provided for @asrServiceUrlInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an https:// URL without credentials (http:// only when allowed below).'**
  String get asrServiceUrlInvalid;

  /// No description provided for @asrServiceInvalid.
  ///
  /// In en, this message translates to:
  /// **'Check the model and language.'**
  String get asrServiceInvalid;

  /// No description provided for @asrAllowHttp.
  ///
  /// In en, this message translates to:
  /// **'Allow plain HTTP (LAN only)'**
  String get asrAllowHttp;

  /// No description provided for @asrAllowHttpHint.
  ///
  /// In en, this message translates to:
  /// **'Audio would travel unencrypted. HTTPS certificate checks are never disabled.'**
  String get asrAllowHttpHint;

  /// No description provided for @asrInstallModel.
  ///
  /// In en, this message translates to:
  /// **'Install or choose a model'**
  String get asrInstallModel;

  /// No description provided for @asrRecheck.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get asrRecheck;

  /// No description provided for @asrTranscribeBlocked.
  ///
  /// In en, this message translates to:
  /// **'Recognition unavailable: {reason}'**
  String asrTranscribeBlocked(String reason);

  /// No description provided for @embeddedSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Embedded subtitles'**
  String get embeddedSubtitles;

  /// No description provided for @externalSubtitles.
  ///
  /// In en, this message translates to:
  /// **'External subtitles'**
  String get externalSubtitles;

  /// No description provided for @recognizedSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Recognized subtitles'**
  String get recognizedSubtitles;

  /// No description provided for @recognizedSubtitleBadge.
  ///
  /// In en, this message translates to:
  /// **'Recognized'**
  String get recognizedSubtitleBadge;

  /// No description provided for @recognizedSubtitleTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved {time}'**
  String recognizedSubtitleTitle(String time);

  /// No description provided for @recognizedSubtitlePartial.
  ///
  /// In en, this message translates to:
  /// **'Partial {start}–{end}'**
  String recognizedSubtitlePartial(String start, String end);

  /// No description provided for @recognizedSubtitleFull.
  ///
  /// In en, this message translates to:
  /// **'Whole episode'**
  String get recognizedSubtitleFull;

  /// No description provided for @addSourceConnection.
  ///
  /// In en, this message translates to:
  /// **'Add connection'**
  String get addSourceConnection;

  /// No description provided for @sourcesDescription.
  ///
  /// In en, this message translates to:
  /// **'Connect a server, cloud drive, or folder.'**
  String get sourcesDescription;

  /// No description provided for @sourceActions.
  ///
  /// In en, this message translates to:
  /// **'Actions for {name}'**
  String sourceActions(String name);

  /// No description provided for @browseSourceFiles.
  ///
  /// In en, this message translates to:
  /// **'Browse files'**
  String get browseSourceFiles;

  /// No description provided for @sourceAwaitingVerification.
  ///
  /// In en, this message translates to:
  /// **'Awaiting verification'**
  String get sourceAwaitingVerification;

  /// No description provided for @sourceFileCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 file source} other{{count} file sources}}'**
  String sourceFileCount(int count);

  /// No description provided for @sourceRootFolder.
  ///
  /// In en, this message translates to:
  /// **'Root folder'**
  String get sourceRootFolder;

  /// No description provided for @rescanFileSource.
  ///
  /// In en, this message translates to:
  /// **'Rescan'**
  String get rescanFileSource;

  /// No description provided for @plAbASet.
  ///
  /// In en, this message translates to:
  /// **'A set at {time}'**
  String plAbASet(String time);

  /// No description provided for @plAbClear.
  ///
  /// In en, this message translates to:
  /// **'Clear A-B loop'**
  String get plAbClear;

  /// No description provided for @plAbCleared.
  ///
  /// In en, this message translates to:
  /// **'A-B loop cleared'**
  String get plAbCleared;

  /// No description provided for @plAbLoop.
  ///
  /// In en, this message translates to:
  /// **'A-B loop'**
  String get plAbLoop;

  /// No description provided for @plAbLooping.
  ///
  /// In en, this message translates to:
  /// **'Looping {a} – {b}'**
  String plAbLooping(String a, String b);

  /// No description provided for @plAbSetA.
  ///
  /// In en, this message translates to:
  /// **'Set point A'**
  String get plAbSetA;

  /// No description provided for @plAbSetB.
  ///
  /// In en, this message translates to:
  /// **'Set point B'**
  String get plAbSetB;

  /// No description provided for @plAdvancedTools.
  ///
  /// In en, this message translates to:
  /// **'Advanced tools row'**
  String get plAdvancedTools;

  /// No description provided for @plAspectDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get plAspectDefault;

  /// No description provided for @plAspectRatio.
  ///
  /// In en, this message translates to:
  /// **'Aspect ratio'**
  String get plAspectRatio;

  /// No description provided for @plAudioDelay.
  ///
  /// In en, this message translates to:
  /// **'Audio delay'**
  String get plAudioDelay;

  /// No description provided for @plBoosting.
  ///
  /// In en, this message translates to:
  /// **'{speed} fast forward · release to restore'**
  String plBoosting(String speed);

  /// No description provided for @plDelayHint.
  ///
  /// In en, this message translates to:
  /// **'Positive values play audio or show subtitles later.'**
  String get plDelayHint;

  /// No description provided for @plExitFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Exit full screen'**
  String get plExitFullscreen;

  /// No description provided for @plFaster.
  ///
  /// In en, this message translates to:
  /// **'Faster'**
  String get plFaster;

  /// No description provided for @plFitBest.
  ///
  /// In en, this message translates to:
  /// **'Best fit'**
  String get plFitBest;

  /// No description provided for @plFitFill.
  ///
  /// In en, this message translates to:
  /// **'Fill'**
  String get plFitFill;

  /// No description provided for @plFitMode.
  ///
  /// In en, this message translates to:
  /// **'Picture size'**
  String get plFitMode;

  /// No description provided for @plFitOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original size'**
  String get plFitOriginal;

  /// No description provided for @plFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Full screen'**
  String get plFullscreen;

  /// No description provided for @plGo.
  ///
  /// In en, this message translates to:
  /// **'Go'**
  String get plGo;

  /// No description provided for @plInfo.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get plInfo;

  /// No description provided for @plInfoDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get plInfoDuration;

  /// No description provided for @plInfoResolution.
  ///
  /// In en, this message translates to:
  /// **'Resolution'**
  String get plInfoResolution;

  /// No description provided for @plInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get plInfoTitle;

  /// No description provided for @plJumpBackMedium.
  ///
  /// In en, this message translates to:
  /// **'Back 1 minute'**
  String get plJumpBackMedium;

  /// No description provided for @plJumpExtraShort.
  ///
  /// In en, this message translates to:
  /// **'Jump 3 seconds'**
  String get plJumpExtraShort;

  /// No description provided for @plJumpForwardMedium.
  ///
  /// In en, this message translates to:
  /// **'Forward 1 minute'**
  String get plJumpForwardMedium;

  /// No description provided for @plJumpLong.
  ///
  /// In en, this message translates to:
  /// **'Jump 5 minutes'**
  String get plJumpLong;

  /// No description provided for @plJumpSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String plJumpSeconds(String seconds);

  /// No description provided for @plJumpToTime.
  ///
  /// In en, this message translates to:
  /// **'Jump to time'**
  String get plJumpToTime;

  /// No description provided for @plJumpToTimeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a time like 1:23:45 or 12:30.'**
  String get plJumpToTimeInvalid;

  /// No description provided for @plLoadSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Load subtitle file…'**
  String get plLoadSubtitle;

  /// No description provided for @plLockShort.
  ///
  /// In en, this message translates to:
  /// **'Lock'**
  String get plLockShort;

  /// No description provided for @plMediaInfo.
  ///
  /// In en, this message translates to:
  /// **'Media info'**
  String get plMediaInfo;

  /// No description provided for @plMenuAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get plMenuAudio;

  /// No description provided for @plMenuPlayback.
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get plMenuPlayback;

  /// No description provided for @plMenuSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Subtitles'**
  String get plMenuSubtitle;

  /// No description provided for @plMenuVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get plMenuVideo;

  /// No description provided for @plMenuView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get plMenuView;

  /// No description provided for @plMute.
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get plMute;

  /// No description provided for @plMuted.
  ///
  /// In en, this message translates to:
  /// **'Muted'**
  String get plMuted;

  /// No description provided for @plNextAudioTrack.
  ///
  /// In en, this message translates to:
  /// **'Next audio track'**
  String get plNextAudioTrack;

  /// No description provided for @plNextSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Next subtitle'**
  String get plNextSubtitle;

  /// No description provided for @plNormalSpeed.
  ///
  /// In en, this message translates to:
  /// **'Normal speed'**
  String get plNormalSpeed;

  /// No description provided for @plOrientationShort.
  ///
  /// In en, this message translates to:
  /// **'Rotate'**
  String get plOrientationShort;

  /// No description provided for @plPicture.
  ///
  /// In en, this message translates to:
  /// **'Picture'**
  String get plPicture;

  /// No description provided for @plPictureAndSound.
  ///
  /// In en, this message translates to:
  /// **'Picture & sound'**
  String get plPictureAndSound;

  /// No description provided for @plInvertColors.
  ///
  /// In en, this message translates to:
  /// **'Invert colors'**
  String get plInvertColors;

  /// No description provided for @plInvertColorsOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get plInvertColorsOn;

  /// No description provided for @plInvertColorsOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get plInvertColorsOff;

  /// No description provided for @plInvertColorsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get plInvertColorsUnavailable;

  /// No description provided for @plInvertColorsFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not change video color inversion.'**
  String get plInvertColorsFailed;

  /// No description provided for @plRepeatMode.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get plRepeatMode;

  /// No description provided for @plRepeatOff.
  ///
  /// In en, this message translates to:
  /// **'No repeat'**
  String get plRepeatOff;

  /// No description provided for @plRepeatOne.
  ///
  /// In en, this message translates to:
  /// **'Repeat this item'**
  String get plRepeatOne;

  /// No description provided for @plReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get plReset;

  /// No description provided for @plSettingsAndEffects.
  ///
  /// In en, this message translates to:
  /// **'Settings & effects'**
  String get plSettingsAndEffects;

  /// No description provided for @plShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Keyboard shortcuts'**
  String get plShortcuts;

  /// No description provided for @plShortcutJump.
  ///
  /// In en, this message translates to:
  /// **'Jump {time}'**
  String plShortcutJump(String time);

  /// No description provided for @plSpeedFine.
  ///
  /// In en, this message translates to:
  /// **'Speed, fine steps'**
  String get plSpeedFine;

  /// No description provided for @plPreviousSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Previous subtitle'**
  String get plPreviousSubtitle;

  /// No description provided for @plShortcutFocus.
  ///
  /// In en, this message translates to:
  /// **'Next control'**
  String get plShortcutFocus;

  /// No description provided for @plShortcutClose.
  ///
  /// In en, this message translates to:
  /// **'Close or go back one level'**
  String get plShortcutClose;

  /// No description provided for @plShortcutTimeline.
  ///
  /// In en, this message translates to:
  /// **'Timeline (Tab to it first)'**
  String get plShortcutTimeline;

  /// No description provided for @plShortcutPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview a position'**
  String get plShortcutPreview;

  /// No description provided for @plShortcutEnds.
  ///
  /// In en, this message translates to:
  /// **'Preview the start / end'**
  String get plShortcutEnds;

  /// No description provided for @plShortcutCommit.
  ///
  /// In en, this message translates to:
  /// **'Go to the preview'**
  String get plShortcutCommit;

  /// No description provided for @plShortcutDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard the preview'**
  String get plShortcutDiscard;

  /// No description provided for @plShowPosition.
  ///
  /// In en, this message translates to:
  /// **'Show position'**
  String get plShowPosition;

  /// No description provided for @plSleepEndOfItem.
  ///
  /// In en, this message translates to:
  /// **'End of item'**
  String get plSleepEndOfItem;

  /// No description provided for @plSleepFinished.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer paused playback'**
  String get plSleepFinished;

  /// No description provided for @plSleepMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes'**
  String plSleepMinutes(int minutes);

  /// No description provided for @plSleepOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get plSleepOff;

  /// No description provided for @plSleepShort.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get plSleepShort;

  /// No description provided for @plSleepTimer.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer'**
  String get plSleepTimer;

  /// No description provided for @plSlideToUnlock.
  ///
  /// In en, this message translates to:
  /// **'Slide right to unlock'**
  String get plSlideToUnlock;

  /// No description provided for @plSlower.
  ///
  /// In en, this message translates to:
  /// **'Slower'**
  String get plSlower;

  /// No description provided for @plSnapshot.
  ///
  /// In en, this message translates to:
  /// **'Snapshot'**
  String get plSnapshot;

  /// No description provided for @plSnapshotFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the snapshot'**
  String get plSnapshotFailed;

  /// No description provided for @plSnapshotSaved.
  ///
  /// In en, this message translates to:
  /// **'Snapshot saved: {path}'**
  String plSnapshotSaved(String path);

  /// No description provided for @plSnapshotSavedToPhotos.
  ///
  /// In en, this message translates to:
  /// **'Snapshot saved to your photos'**
  String get plSnapshotSavedToPhotos;

  /// No description provided for @plSnapshotPhotosDenied.
  ///
  /// In en, this message translates to:
  /// **'OpenPlayX is not allowed to add photos. Allow it in system settings, then try again.'**
  String get plSnapshotPhotosDenied;

  /// No description provided for @plSpeedShort.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get plSpeedShort;

  /// No description provided for @plStatistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get plStatistics;

  /// No description provided for @plStatsAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio played / lost'**
  String get plStatsAudio;

  /// No description provided for @plStatsDemux.
  ///
  /// In en, this message translates to:
  /// **'Demux bitrate'**
  String get plStatsDemux;

  /// No description provided for @plStatsDecoding.
  ///
  /// In en, this message translates to:
  /// **'Video decoding'**
  String get plStatsDecoding;

  /// No description provided for @plDecodingHardware.
  ///
  /// In en, this message translates to:
  /// **'Hardware'**
  String get plDecodingHardware;

  /// No description provided for @plDecodingSoftware.
  ///
  /// In en, this message translates to:
  /// **'Software'**
  String get plDecodingSoftware;

  /// No description provided for @plDecodingUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get plDecodingUnknown;

  /// No description provided for @plStatsFrames.
  ///
  /// In en, this message translates to:
  /// **'Frames shown / lost'**
  String get plStatsFrames;

  /// No description provided for @plStatsInput.
  ///
  /// In en, this message translates to:
  /// **'Input bitrate'**
  String get plStatsInput;

  /// No description provided for @plStatsOverlay.
  ///
  /// In en, this message translates to:
  /// **'Statistics overlay'**
  String get plStatsOverlay;

  /// No description provided for @plStatsRead.
  ///
  /// In en, this message translates to:
  /// **'Read speed'**
  String get plStatsRead;

  /// No description provided for @plStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get plStop;

  /// No description provided for @plSubtitleDelay.
  ///
  /// In en, this message translates to:
  /// **'Subtitle delay'**
  String get plSubtitleDelay;

  /// No description provided for @plSync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get plSync;

  /// No description provided for @plTimeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Click: total/remaining · Double-click: jump to time'**
  String get plTimeTooltip;

  /// No description provided for @plToggleControls.
  ///
  /// In en, this message translates to:
  /// **'Show/hide controls'**
  String get plToggleControls;

  /// No description provided for @plToggleSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Subtitles on/off'**
  String get plToggleSubtitles;

  /// No description provided for @plTrackAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get plTrackAudio;

  /// No description provided for @plTracks.
  ///
  /// In en, this message translates to:
  /// **'Audio & subtitles'**
  String get plTracks;

  /// No description provided for @plTracksShort.
  ///
  /// In en, this message translates to:
  /// **'Tracks'**
  String get plTracksShort;

  /// No description provided for @plTrackSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Subtitle'**
  String get plTrackSubtitle;

  /// No description provided for @plTrackVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get plTrackVideo;

  /// No description provided for @plUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Not available for this player'**
  String get plUnsupported;

  /// No description provided for @plZoom.
  ///
  /// In en, this message translates to:
  /// **'Zoom'**
  String get plZoom;

  /// No description provided for @plZoomOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get plZoomOriginal;

  /// No description provided for @plMenuPlaybackControl.
  ///
  /// In en, this message translates to:
  /// **'Playback controls'**
  String get plMenuPlaybackControl;

  /// No description provided for @plBoostingShort.
  ///
  /// In en, this message translates to:
  /// **'{speed} fast forward'**
  String plBoostingShort(String speed);

  /// No description provided for @plSeekWaiting.
  ///
  /// In en, this message translates to:
  /// **'Seeking…'**
  String get plSeekWaiting;

  /// No description provided for @plSeekBuffering.
  ///
  /// In en, this message translates to:
  /// **'Buffering…'**
  String get plSeekBuffering;

  /// No description provided for @plSeekFailed.
  ///
  /// In en, this message translates to:
  /// **'Seek failed'**
  String get plSeekFailed;

  /// No description provided for @plSeekTimedOut.
  ///
  /// In en, this message translates to:
  /// **'Seek timed out'**
  String get plSeekTimedOut;

  /// No description provided for @plTooSlow.
  ///
  /// In en, this message translates to:
  /// **'This video is too demanding for this device to play smoothly. Try a version with a lower bit rate or a more powerful device.'**
  String get plTooSlow;

  /// No description provided for @plTooSlowSwitch.
  ///
  /// In en, this message translates to:
  /// **'Switch to {quality}'**
  String plTooSlowSwitch(String quality);

  /// No description provided for @plTooSlowSwitchLighter.
  ///
  /// In en, this message translates to:
  /// **'Switch to a lower bit rate'**
  String get plTooSlowSwitchLighter;

  /// No description provided for @plLayerNotice.
  ///
  /// In en, this message translates to:
  /// **'This video has a Dolby Vision enhancement layer (FEL). This device is not combining it and is playing the base picture.'**
  String get plLayerNotice;

  /// No description provided for @plLayerNoticeNever.
  ///
  /// In en, this message translates to:
  /// **'Don\'t remind me'**
  String get plLayerNoticeNever;

  /// No description provided for @plLayerNoticeOff.
  ///
  /// In en, this message translates to:
  /// **'Reminder turned off. You can turn it back on in Settings > Player.'**
  String get plLayerNoticeOff;

  /// No description provided for @plStatsLayer.
  ///
  /// In en, this message translates to:
  /// **'Dolby Vision enhancement layer'**
  String get plStatsLayer;

  /// No description provided for @plStatsLayerCombined.
  ///
  /// In en, this message translates to:
  /// **'Combined'**
  String get plStatsLayerCombined;

  /// No description provided for @plStatsLayerMissing.
  ///
  /// In en, this message translates to:
  /// **'Not combined'**
  String get plStatsLayerMissing;

  /// No description provided for @plPrefLayerNotice.
  ///
  /// In en, this message translates to:
  /// **'Dolby Vision enhancement layer reminder'**
  String get plPrefLayerNotice;

  /// No description provided for @plPrefLayerNoticeHint.
  ///
  /// In en, this message translates to:
  /// **'Tells you once per video when its enhancement layer (FEL) is not combined.'**
  String get plPrefLayerNoticeHint;

  /// No description provided for @plTooSlowDismiss.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get plTooSlowDismiss;

  /// No description provided for @plTooSlowFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not switch versions'**
  String get plTooSlowFailed;

  /// No description provided for @plSeekDone.
  ///
  /// In en, this message translates to:
  /// **'Moved to {time}'**
  String plSeekDone(String time);

  /// No description provided for @plPreciseSeek.
  ///
  /// In en, this message translates to:
  /// **'Precise seek'**
  String get plPreciseSeek;

  /// No description provided for @plSeekReleaseToCancel.
  ///
  /// In en, this message translates to:
  /// **'Release to cancel'**
  String get plSeekReleaseToCancel;

  /// No description provided for @plSeekOrigin.
  ///
  /// In en, this message translates to:
  /// **'Original position'**
  String get plSeekOrigin;

  /// No description provided for @plAtStart.
  ///
  /// In en, this message translates to:
  /// **'Already at the start'**
  String get plAtStart;

  /// No description provided for @plAtEnd.
  ///
  /// In en, this message translates to:
  /// **'Already at the end'**
  String get plAtEnd;

  /// No description provided for @plSwipeUpToLock.
  ///
  /// In en, this message translates to:
  /// **'Swipe up to lock'**
  String get plSwipeUpToLock;

  /// No description provided for @plSpeedLocked.
  ///
  /// In en, this message translates to:
  /// **'Speed locked at {speed}'**
  String plSpeedLocked(String speed);

  /// No description provided for @plExternalSubtitleShort.
  ///
  /// In en, this message translates to:
  /// **'+ External'**
  String get plExternalSubtitleShort;

  /// No description provided for @listSeparator.
  ///
  /// In en, this message translates to:
  /// **', '**
  String get listSeparator;

  /// No description provided for @remoteAccess.
  ///
  /// In en, this message translates to:
  /// **'Remote access'**
  String get remoteAccess;

  /// No description provided for @remoteHomeAndRoutes.
  ///
  /// In en, this message translates to:
  /// **'Home and connection routes'**
  String get remoteHomeAndRoutes;

  /// No description provided for @remoteImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import remote configuration'**
  String get remoteImportTitle;

  /// No description provided for @remoteImportFooter.
  ///
  /// In en, this message translates to:
  /// **'Paste the App configuration exported by Relay. It takes effect right after import.'**
  String get remoteImportFooter;

  /// No description provided for @remoteImportPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'App configuration JSON'**
  String get remoteImportPlaceholder;

  /// No description provided for @remoteImport.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get remoteImport;

  /// No description provided for @remoteImporting.
  ///
  /// In en, this message translates to:
  /// **'Importing…'**
  String get remoteImporting;

  /// No description provided for @remoteImported.
  ///
  /// In en, this message translates to:
  /// **'Imported and applied.'**
  String get remoteImported;

  /// No description provided for @remoteClearConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear remote configuration?'**
  String get remoteClearConfirmTitle;

  /// No description provided for @remoteClearConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Removes the remote configuration and credentials from this device. Import again to restore remote access.'**
  String get remoteClearConfirmMessage;

  /// No description provided for @remoteClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get remoteClear;

  /// No description provided for @remoteClearing.
  ///
  /// In en, this message translates to:
  /// **'Clearing…'**
  String get remoteClearing;

  /// No description provided for @remoteCleared.
  ///
  /// In en, this message translates to:
  /// **'Remote configuration cleared.'**
  String get remoteCleared;

  /// No description provided for @remoteNotImported.
  ///
  /// In en, this message translates to:
  /// **'Not imported yet'**
  String get remoteNotImported;

  /// No description provided for @remoteNotImportedHint.
  ///
  /// In en, this message translates to:
  /// **'Tap “Import” to add a remote configuration.'**
  String get remoteNotImportedHint;

  /// No description provided for @remoteServerName.
  ///
  /// In en, this message translates to:
  /// **'Server name'**
  String get remoteServerName;

  /// No description provided for @remoteCredentials.
  ///
  /// In en, this message translates to:
  /// **'Credentials'**
  String get remoteCredentials;

  /// No description provided for @remoteCredentialsSecure.
  ///
  /// In en, this message translates to:
  /// **'Saved in system secure storage'**
  String get remoteCredentialsSecure;

  /// No description provided for @remoteProxyUnused.
  ///
  /// In en, this message translates to:
  /// **'Not used by any source'**
  String get remoteProxyUnused;

  /// No description provided for @remoteProxyUsedBy.
  ///
  /// In en, this message translates to:
  /// **'Sources: {sources}'**
  String remoteProxyUsedBy(String sources);

  /// No description provided for @remoteProxyPort.
  ///
  /// In en, this message translates to:
  /// **'Port {port}'**
  String remoteProxyPort(int port);

  /// No description provided for @remoteConnectionDetails.
  ///
  /// In en, this message translates to:
  /// **'Connection details'**
  String get remoteConnectionDetails;

  /// No description provided for @remoteRelayServer.
  ///
  /// In en, this message translates to:
  /// **'Relay server'**
  String get remoteRelayServer;

  /// No description provided for @remoteRelayFooter.
  ///
  /// In en, this message translates to:
  /// **'The whole App shares this connection. Credentials are kept in system secure storage.'**
  String get remoteRelayFooter;

  /// No description provided for @remoteAvailableServices.
  ///
  /// In en, this message translates to:
  /// **'Available services'**
  String get remoteAvailableServices;

  /// No description provided for @remoteAvailableServicesFooter.
  ///
  /// In en, this message translates to:
  /// **'Services are provided by the current Space. Choose one under Edit media source → Home remote access.'**
  String get remoteAvailableServicesFooter;

  /// No description provided for @remoteNeedsAttention.
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get remoteNeedsAttention;

  /// No description provided for @remoteSourceProxyMissing.
  ///
  /// In en, this message translates to:
  /// **'This service isn’t available remotely in this Space.'**
  String get remoteSourceProxyMissing;

  /// No description provided for @statusConfigured.
  ///
  /// In en, this message translates to:
  /// **'Configured'**
  String get statusConfigured;

  /// No description provided for @statusNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Not configured'**
  String get statusNotConfigured;

  /// No description provided for @statusAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get statusAvailable;

  /// No description provided for @statusUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get statusUnavailable;

  /// No description provided for @plgGroupModel.
  ///
  /// In en, this message translates to:
  /// **'Models'**
  String get plgGroupModel;

  /// No description provided for @plgGroupExternal.
  ///
  /// In en, this message translates to:
  /// **'External capabilities'**
  String get plgGroupExternal;

  /// No description provided for @plgGroupBuiltIn.
  ///
  /// In en, this message translates to:
  /// **'Built-in capabilities'**
  String get plgGroupBuiltIn;

  /// No description provided for @plgGroupModelDescription.
  ///
  /// In en, this message translates to:
  /// **'Configure the model the agent uses'**
  String get plgGroupModelDescription;

  /// No description provided for @plgGroupExternalDescription.
  ///
  /// In en, this message translates to:
  /// **'Self-hosted or cloud services you add'**
  String get plgGroupExternalDescription;

  /// No description provided for @plgGroupBuiltInDescription.
  ///
  /// In en, this message translates to:
  /// **'Ships with the App, all open by default'**
  String get plgGroupBuiltInDescription;

  /// No description provided for @plgCount.
  ///
  /// In en, this message translates to:
  /// **'{count}'**
  String plgCount(int count);

  /// No description provided for @extToolCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 tool} other{{count} tools}}'**
  String extToolCount(int count);

  /// No description provided for @plgInstanceCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 connection} other{{count} connections}}'**
  String plgInstanceCount(int count);

  /// No description provided for @plgExternalHint.
  ///
  /// In en, this message translates to:
  /// **'Enter an address and token to detect and set up a service automatically'**
  String get plgExternalHint;

  /// No description provided for @plgExternalEmpty.
  ///
  /// In en, this message translates to:
  /// **'No external services yet'**
  String get plgExternalEmpty;

  /// No description provided for @extConfigureTitle.
  ///
  /// In en, this message translates to:
  /// **'Set up external capability'**
  String get extConfigureTitle;

  /// No description provided for @plgBuiltInHint.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 built-in capability} other{{count} built-in capabilities}}. Built-in support means this app provides the capability; remote sources still need connection verification.'**
  String plgBuiltInHint(int count);

  /// No description provided for @plgShowUnconfigured.
  ///
  /// In en, this message translates to:
  /// **'Show {count} not configured'**
  String plgShowUnconfigured(int count);

  /// No description provided for @plgHideUnconfigured.
  ///
  /// In en, this message translates to:
  /// **'Hide not configured'**
  String get plgHideUnconfigured;

  /// No description provided for @plgNoneConfigured.
  ///
  /// In en, this message translates to:
  /// **'Nothing configured yet'**
  String get plgNoneConfigured;

  /// No description provided for @plgGroupEmpty.
  ///
  /// In en, this message translates to:
  /// **'No {group} yet'**
  String plgGroupEmpty(String group);

  /// No description provided for @plgNoAssistant.
  ///
  /// In en, this message translates to:
  /// **'This build does not include the AI assistant'**
  String get plgNoAssistant;

  /// No description provided for @plgSelectForDetail.
  ///
  /// In en, this message translates to:
  /// **'Select an item to see details'**
  String get plgSelectForDetail;

  /// No description provided for @plgDeviceUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Not supported on this device'**
  String get plgDeviceUnsupported;

  /// No description provided for @plgTemporarilyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Temporarily unavailable'**
  String get plgTemporarilyUnavailable;

  /// No description provided for @plgDisabled.
  ///
  /// In en, this message translates to:
  /// **'Plugin disabled'**
  String get plgDisabled;

  /// No description provided for @plgDisableConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Disable “{name}”?'**
  String plgDisableConfirmTitle(String name);

  /// No description provided for @plgImpactIntro.
  ///
  /// In en, this message translates to:
  /// **'New calls are blocked right away. Instance settings, generated subtitles and history are kept.'**
  String get plgImpactIntro;

  /// No description provided for @plgImpactPlaying.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 playing session continues until playback ends, then releases its connection.} other{{count} playing sessions continue until playback ends, then release their connections.}}'**
  String plgImpactPlaying(int count);

  /// No description provided for @plgImpactRunning.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 running request is released when it finishes.} other{{count} running requests are released when they finish.}}'**
  String plgImpactRunning(int count);

  /// No description provided for @plgImpactInstances.
  ///
  /// In en, this message translates to:
  /// **'Affected instances: {instances}.'**
  String plgImpactInstances(String instances);

  /// No description provided for @actionFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get actionFailedRetry;

  /// No description provided for @plgUnavailableReason.
  ///
  /// In en, this message translates to:
  /// **'Why it\'s unavailable'**
  String get plgUnavailableReason;

  /// No description provided for @plgSwitch.
  ///
  /// In en, this message translates to:
  /// **'Plugin switch'**
  String get plgSwitch;

  /// No description provided for @plgSwitchOn.
  ///
  /// In en, this message translates to:
  /// **'Accepting new calls'**
  String get plgSwitchOn;

  /// No description provided for @plgSwitchOff.
  ///
  /// In en, this message translates to:
  /// **'New calls are blocked; instance settings are kept'**
  String get plgSwitchOff;

  /// No description provided for @plgLocation.
  ///
  /// In en, this message translates to:
  /// **'Where it runs'**
  String get plgLocation;

  /// No description provided for @plgLocationDevice.
  ///
  /// In en, this message translates to:
  /// **'Runs on this device'**
  String get plgLocationDevice;

  /// No description provided for @plgLocationNetwork.
  ///
  /// In en, this message translates to:
  /// **'The App connects from this device to the storage you configured'**
  String get plgLocationNetwork;

  /// No description provided for @plgLocationSelfHosted.
  ///
  /// In en, this message translates to:
  /// **'The App runs the adapter on this device; the work happens on the server you configured'**
  String get plgLocationSelfHosted;

  /// No description provided for @plgLocationCloudApi.
  ///
  /// In en, this message translates to:
  /// **'The App calls a cloud API from this device'**
  String get plgLocationCloudApi;

  /// No description provided for @plgDependencies.
  ///
  /// In en, this message translates to:
  /// **'Dependencies'**
  String get plgDependencies;

  /// No description provided for @plgDependency.
  ///
  /// In en, this message translates to:
  /// **'{name} ({status})'**
  String plgDependency(String name, String status);

  /// No description provided for @plgCapabilities.
  ///
  /// In en, this message translates to:
  /// **'Capabilities'**
  String get plgCapabilities;

  /// No description provided for @plgCapabilitiesFooter.
  ///
  /// In en, this message translates to:
  /// **'Only methods this plugin actually implements are listed.'**
  String get plgCapabilitiesFooter;

  /// No description provided for @plgInstancesTitle.
  ///
  /// In en, this message translates to:
  /// **'Connections ({count})'**
  String plgInstancesTitle(int count);

  /// No description provided for @plgInstanceBusy.
  ///
  /// In en, this message translates to:
  /// **'In use: {playing} playing · {running} requests'**
  String plgInstanceBusy(int playing, int running);

  /// No description provided for @plgNoInstances.
  ///
  /// In en, this message translates to:
  /// **'No connections'**
  String get plgNoInstances;

  /// No description provided for @plgOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get plgOpenSettings;

  /// No description provided for @plgManageSources.
  ///
  /// In en, this message translates to:
  /// **'Manage connections'**
  String get plgManageSources;

  /// No description provided for @plgRuntime.
  ///
  /// In en, this message translates to:
  /// **'Status and diagnostics'**
  String get plgRuntime;

  /// No description provided for @plgRevisions.
  ///
  /// In en, this message translates to:
  /// **'Saved revision {saved} · In effect {applied}'**
  String plgRevisions(String saved, String applied);

  /// No description provided for @plgNotApplied.
  ///
  /// In en, this message translates to:
  /// **'not yet'**
  String get plgNotApplied;

  /// No description provided for @plgPendingApply.
  ///
  /// In en, this message translates to:
  /// **'New settings pending; the old revision still serves calls in progress'**
  String get plgPendingApply;

  /// No description provided for @plgActivity.
  ///
  /// In en, this message translates to:
  /// **'Active playback {playing} · Running requests {running}'**
  String plgActivity(int playing, int running);

  /// No description provided for @plgLastError.
  ///
  /// In en, this message translates to:
  /// **'Last error: {code}'**
  String plgLastError(String code);

  /// No description provided for @plgRefreshStatus.
  ///
  /// In en, this message translates to:
  /// **'Refresh status'**
  String get plgRefreshStatus;

  /// No description provided for @plgCopyDiagnostics.
  ///
  /// In en, this message translates to:
  /// **'Copy redacted diagnostics'**
  String get plgCopyDiagnostics;

  /// No description provided for @plgCopyDiagnosticsHint.
  ///
  /// In en, this message translates to:
  /// **'No addresses, accounts, paths or keys'**
  String get plgCopyDiagnosticsHint;

  /// No description provided for @plgDiagnosticsCopied.
  ///
  /// In en, this message translates to:
  /// **'Diagnostics copied'**
  String get plgDiagnosticsCopied;

  /// No description provided for @extConnectionOk.
  ///
  /// In en, this message translates to:
  /// **'Connection OK'**
  String get extConnectionOk;

  /// No description provided for @extRemoveConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove “{name}”?'**
  String extRemoveConfirmTitle(String name);

  /// No description provided for @extRemoveConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'This removes the address and token from the app. Server data stays as it is.'**
  String get extRemoveConfirmMessage;

  /// No description provided for @extNeedsRecheck.
  ///
  /// In en, this message translates to:
  /// **'Refresh tools to use this'**
  String get extNeedsRecheck;

  /// No description provided for @extToolAiUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Not available to AI: {problem}'**
  String extToolAiUnavailable(String problem);

  /// No description provided for @extToolNeedsConfirm.
  ///
  /// In en, this message translates to:
  /// **'Asks for your confirmation first'**
  String get extToolNeedsConfirm;

  /// No description provided for @extAiServiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The service is unavailable, so AI can\'t call it right now'**
  String get extAiServiceUnavailable;

  /// No description provided for @extAiNeedsRecheck.
  ///
  /// In en, this message translates to:
  /// **'Select “Refresh tools” to load the tool details.'**
  String get extAiNeedsRecheck;

  /// No description provided for @extAiSummary.
  ///
  /// In en, this message translates to:
  /// **'AI can use {usable} of {total} tools. You’ll confirm any changes first.'**
  String extAiSummary(int usable, int total);

  /// No description provided for @extRemoved.
  ///
  /// In en, this message translates to:
  /// **'This external capability was removed'**
  String get extRemoved;

  /// No description provided for @extVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String extVersion(String version);

  /// No description provided for @extAiCalls.
  ///
  /// In en, this message translates to:
  /// **'AI calls'**
  String get extAiCalls;

  /// No description provided for @extToolsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tools ({count})'**
  String extToolsTitle(int count);

  /// No description provided for @extNoTools.
  ///
  /// In en, this message translates to:
  /// **'No tools'**
  String get extNoTools;

  /// No description provided for @extRecheck.
  ///
  /// In en, this message translates to:
  /// **'Refresh tools'**
  String get extRecheck;

  /// No description provided for @extCheckAccess.
  ///
  /// In en, this message translates to:
  /// **'Check service access'**
  String get extCheckAccess;

  /// No description provided for @extConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting and detecting…'**
  String get extConnecting;

  /// No description provided for @extAdded.
  ///
  /// In en, this message translates to:
  /// **'Added “{name}”'**
  String extAdded(String name);

  /// No description provided for @extConfigureFooter.
  ///
  /// In en, this message translates to:
  /// **'Enter the service address and token. The app uses MCP to find the service’s tools.'**
  String get extConfigureFooter;

  /// No description provided for @extOfficialProviders.
  ///
  /// In en, this message translates to:
  /// **'Official providers'**
  String get extOfficialProviders;

  /// No description provided for @extOfficialTvmaze.
  ///
  /// In en, this message translates to:
  /// **'Search TV shows and upcoming episodes. Queries go directly to TVmaze.'**
  String get extOfficialTvmaze;

  /// No description provided for @extOfficialAnilist.
  ///
  /// In en, this message translates to:
  /// **'Search public anime information. Queries go directly to AniList.'**
  String get extOfficialAnilist;

  /// No description provided for @extOfficialTavily.
  ///
  /// In en, this message translates to:
  /// **'Search the web with your own Tavily key and quota.'**
  String get extOfficialTavily;

  /// No description provided for @extOfficialEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get extOfficialEnable;

  /// No description provided for @extOfficialConnectTavily.
  ///
  /// In en, this message translates to:
  /// **'Connect Tavily'**
  String get extOfficialConnectTavily;

  /// No description provided for @extOfficialGetKey.
  ///
  /// In en, this message translates to:
  /// **'Get an API key'**
  String get extOfficialGetKey;

  /// No description provided for @extOfficialKey.
  ///
  /// In en, this message translates to:
  /// **'Tavily API key'**
  String get extOfficialKey;

  /// No description provided for @extOfficialKeyNotice.
  ///
  /// In en, this message translates to:
  /// **'OpenPlayX keeps the API key only for the current app session. Enter it again after quitting the app. Verification runs one Tavily search and may use your account credits.'**
  String get extOfficialKeyNotice;

  /// No description provided for @tavilyGetKeyStep.
  ///
  /// In en, this message translates to:
  /// **'1. Get a Tavily API key'**
  String get tavilyGetKeyStep;

  /// No description provided for @tavilyGetKeyStepHint.
  ///
  /// In en, this message translates to:
  /// **'Sign in to the Tavily dashboard and copy your API key.'**
  String get tavilyGetKeyStepHint;

  /// No description provided for @tavilyConnectStep.
  ///
  /// In en, this message translates to:
  /// **'2. Paste the key and connect'**
  String get tavilyConnectStep;

  /// No description provided for @tavilyConnectStepHint.
  ///
  /// In en, this message translates to:
  /// **'Paste the key into the field above, then select Verify and connect.'**
  String get tavilyConnectStepHint;

  /// No description provided for @extOfficialVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify and connect'**
  String get extOfficialVerify;

  /// No description provided for @extOfficialQuota.
  ///
  /// In en, this message translates to:
  /// **'The service has reached its request limit or quota. Try again later.'**
  String get extOfficialQuota;

  /// No description provided for @extOfficialUpdateKey.
  ///
  /// In en, this message translates to:
  /// **'Update API key'**
  String get extOfficialUpdateKey;

  /// No description provided for @extOfficialEnableTvmaze.
  ///
  /// In en, this message translates to:
  /// **'Enable TVmaze'**
  String get extOfficialEnableTvmaze;

  /// No description provided for @extOfficialEnableAnilist.
  ///
  /// In en, this message translates to:
  /// **'Enable AniList'**
  String get extOfficialEnableAnilist;

  /// No description provided for @extOfficialSearchTvmaze.
  ///
  /// In en, this message translates to:
  /// **'Search TVmaze'**
  String get extOfficialSearchTvmaze;

  /// No description provided for @extOfficialSearchAnilist.
  ///
  /// In en, this message translates to:
  /// **'Search AniList'**
  String get extOfficialSearchAnilist;

  /// No description provided for @extOfficialSearchTavily.
  ///
  /// In en, this message translates to:
  /// **'Search Tavily'**
  String get extOfficialSearchTavily;

  /// No description provided for @extPresets.
  ///
  /// In en, this message translates to:
  /// **'Included with OpenPlayX'**
  String get extPresets;

  /// No description provided for @extPresetHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to add. No address or token needed.'**
  String get extPresetHint;

  /// No description provided for @extServiceAddress.
  ///
  /// In en, this message translates to:
  /// **'Service address'**
  String get extServiceAddress;

  /// No description provided for @extAccessToken.
  ///
  /// In en, this message translates to:
  /// **'Access token'**
  String get extAccessToken;

  /// No description provided for @extNameOptional.
  ///
  /// In en, this message translates to:
  /// **'Name (optional)'**
  String get extNameOptional;

  /// No description provided for @extDetected.
  ///
  /// In en, this message translates to:
  /// **'Detected'**
  String get extDetected;

  /// No description provided for @extTools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get extTools;

  /// No description provided for @extConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect and detect'**
  String get extConnect;

  /// No description provided for @scanStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Not scanned'**
  String get scanStatusPending;

  /// No description provided for @scanStatusScanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning'**
  String get scanStatusScanning;

  /// No description provided for @scanStatusDone.
  ///
  /// In en, this message translates to:
  /// **'Scan complete'**
  String get scanStatusDone;

  /// No description provided for @scanStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Scan failed'**
  String get scanStatusFailed;

  /// No description provided for @scanStatusInterrupted.
  ///
  /// In en, this message translates to:
  /// **'Scan interrupted'**
  String get scanStatusInterrupted;

  /// No description provided for @scanRescanHint.
  ///
  /// In en, this message translates to:
  /// **'Please scan again'**
  String get scanRescanHint;

  /// No description provided for @libraryDbTooNew.
  ///
  /// In en, this message translates to:
  /// **'The library was created by a newer version. Please update the App.'**
  String get libraryDbTooNew;

  /// No description provided for @errConfigUnknownFields.
  ///
  /// In en, this message translates to:
  /// **'The configuration contains unknown fields; the original must be kept.'**
  String get errConfigUnknownFields;

  /// No description provided for @errRemoteKinds.
  ///
  /// In en, this message translates to:
  /// **'Remote access supports Jellyfin, Emby, Plex, SMB, WebDAV and SFTP.'**
  String get errRemoteKinds;

  /// No description provided for @errRemoteProtocolMismatch.
  ///
  /// In en, this message translates to:
  /// **'The remote service protocol does not match; SMB currently supports remote-only mode.'**
  String get errRemoteProtocolMismatch;

  /// No description provided for @errConfigVersionNoOverwrite.
  ///
  /// In en, this message translates to:
  /// **'Incompatible configuration version; it cannot be overwritten.'**
  String get errConfigVersionNoOverwrite;

  /// No description provided for @errAddressRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter an address.'**
  String get errAddressRequired;

  /// No description provided for @errTimeoutConcurrency.
  ///
  /// In en, this message translates to:
  /// **'Request timeout must be 1–120 seconds and concurrency 1–8.'**
  String get errTimeoutConcurrency;

  /// No description provided for @errScopeCount.
  ///
  /// In en, this message translates to:
  /// **'Set at least one access scope; at most 100 scopes and 100 exclusions.'**
  String get errScopeCount;

  /// No description provided for @errScopeRelative.
  ///
  /// In en, this message translates to:
  /// **'Scopes and exclusions must be relative paths inside the root; .. and absolute paths are not allowed.'**
  String get errScopeRelative;

  /// No description provided for @errBrowseModeUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This plugin does not support that browsing mode.'**
  String get errBrowseModeUnsupported;

  /// No description provided for @errNoSearchIndex.
  ///
  /// In en, this message translates to:
  /// **'This plugin does not provide search or background indexing yet.'**
  String get errNoSearchIndex;

  /// No description provided for @errLibraryNoDirPolicy.
  ///
  /// In en, this message translates to:
  /// **'Library sources do not support folder policies yet.'**
  String get errLibraryNoDirPolicy;

  /// No description provided for @errChooseLocalFolder.
  ///
  /// In en, this message translates to:
  /// **'Please choose a local folder.'**
  String get errChooseLocalFolder;

  /// No description provided for @errAddressRelativeSegments.
  ///
  /// In en, this message translates to:
  /// **'The address cannot contain relative path segments.'**
  String get errAddressRelativeSegments;

  /// No description provided for @errInvalidServerAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid server address; put credentials in their own fields.'**
  String get errInvalidServerAddress;

  /// No description provided for @errSmbAddressFormat.
  ///
  /// In en, this message translates to:
  /// **'SMB uses the standard port 445: smb://host/share/optional-folder.'**
  String get errSmbAddressFormat;

  /// No description provided for @errUserIdRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter the {kind} user ID.'**
  String errUserIdRequired(String kind);

  /// No description provided for @errSftpUsernameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter the SFTP username.'**
  String get errSftpUsernameRequired;

  /// No description provided for @errServerAddressRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter the server address.'**
  String get errServerAddressRequired;

  /// No description provided for @errInvalidHost.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid IP, host name or server address.'**
  String get errInvalidHost;

  /// No description provided for @errPortRange.
  ///
  /// In en, this message translates to:
  /// **'Port must be 1–65535.'**
  String get errPortRange;

  /// No description provided for @errSmbPort.
  ///
  /// In en, this message translates to:
  /// **'Only standard SMB port 445 is supported. Use an address without a custom port, e.g. 192.168.1.10 or smb://192.168.1.10/Movies.'**
  String get errSmbPort;

  /// No description provided for @errPathDots.
  ///
  /// In en, this message translates to:
  /// **'The path cannot contain “.” or “..”.'**
  String get errPathDots;

  /// No description provided for @errSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed. Check the account and password, or authorize again.'**
  String get errSignInFailed;

  /// No description provided for @errAddressRedirected.
  ///
  /// In en, this message translates to:
  /// **'The address redirects. Enter the server\'s actual entry point.'**
  String get errAddressRedirected;

  /// No description provided for @errCannotConnectService.
  ///
  /// In en, this message translates to:
  /// **'Cannot connect to the service. Check the address and network.'**
  String get errCannotConnectService;

  /// No description provided for @errConnectTimeout.
  ///
  /// In en, this message translates to:
  /// **'Connection timed out. Please try again.'**
  String get errConnectTimeout;

  /// No description provided for @errKindUsernameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter the {kind} username.'**
  String errKindUsernameRequired(String kind);

  /// No description provided for @errNoValidSignIn.
  ///
  /// In en, this message translates to:
  /// **'The server did not return a valid sign-in result.'**
  String get errNoValidSignIn;

  /// No description provided for @errPlexSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your sign-in expired. Please sign in to Plex again.'**
  String get errPlexSessionExpired;

  /// No description provided for @errPlexServerUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Cannot connect to this Plex server. Make sure it is online.'**
  String get errPlexServerUnreachable;

  /// No description provided for @errDlnaHttp.
  ///
  /// In en, this message translates to:
  /// **'DLNA device request failed (HTTP {status}).'**
  String errDlnaHttp(int status);

  /// No description provided for @errDlnaForeignHost.
  ///
  /// In en, this message translates to:
  /// **'The DLNA device returned an address on another host.'**
  String get errDlnaForeignHost;

  /// No description provided for @errDlnaNotMediaServer.
  ///
  /// In en, this message translates to:
  /// **'This device is not a media server (no content directory service).'**
  String get errDlnaNotMediaServer;

  /// No description provided for @errChooseFolder.
  ///
  /// In en, this message translates to:
  /// **'Please choose a folder.'**
  String get errChooseFolder;

  /// No description provided for @untitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled'**
  String get untitled;

  /// No description provided for @errChooseVideoOrAudio.
  ///
  /// In en, this message translates to:
  /// **'Please choose a video or audio item.'**
  String get errChooseVideoOrAudio;

  /// No description provided for @errNoPlayableAddress.
  ///
  /// In en, this message translates to:
  /// **'This item has no playable address.'**
  String get errNoPlayableAddress;

  /// No description provided for @plexPartMedia.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get plexPartMedia;

  /// No description provided for @errPathOutsideRoot.
  ///
  /// In en, this message translates to:
  /// **'The path is outside the configured root.'**
  String get errPathOutsideRoot;

  /// No description provided for @errOutsideScope.
  ///
  /// In en, this message translates to:
  /// **'This folder is outside the area this connection can access.'**
  String get errOutsideScope;

  /// No description provided for @errAttachmentTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Attachment too large'**
  String get errAttachmentTooLarge;

  /// No description provided for @errServiceAccessDenied.
  ///
  /// In en, this message translates to:
  /// **'{service} denied access (HTTP {status}). Check the username and password.'**
  String errServiceAccessDenied(String service, int status);

  /// No description provided for @errFileNotFound.
  ///
  /// In en, this message translates to:
  /// **'The file or folder does not exist.'**
  String get errFileNotFound;

  /// No description provided for @errServiceRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'{service} request failed (HTTP {status}).'**
  String errServiceRequestFailed(String service, int status);

  /// No description provided for @errFtpRefused.
  ///
  /// In en, this message translates to:
  /// **'The FTP server refused the connection.'**
  String get errFtpRefused;

  /// No description provided for @errFtpLogin.
  ///
  /// In en, this message translates to:
  /// **'FTP sign-in failed. Check the username and password.'**
  String get errFtpLogin;

  /// No description provided for @errFtpNoBinary.
  ///
  /// In en, this message translates to:
  /// **'The FTP server does not support binary transfers.'**
  String get errFtpNoBinary;

  /// No description provided for @errPathChars.
  ///
  /// In en, this message translates to:
  /// **'The path contains unsupported characters.'**
  String get errPathChars;

  /// No description provided for @errFtpNoPassive.
  ///
  /// In en, this message translates to:
  /// **'The FTP server does not support passive mode.'**
  String get errFtpNoPassive;

  /// No description provided for @errFolderNotFoundOrDenied.
  ///
  /// In en, this message translates to:
  /// **'The folder does not exist or you lack access.'**
  String get errFolderNotFoundOrDenied;

  /// No description provided for @errFtpList.
  ///
  /// In en, this message translates to:
  /// **'FTP could not list the folder.'**
  String get errFtpList;

  /// No description provided for @errFtpNoResume.
  ///
  /// In en, this message translates to:
  /// **'The FTP server does not support resuming, so seeking is unavailable.'**
  String get errFtpNoResume;

  /// No description provided for @errFtpRead.
  ///
  /// In en, this message translates to:
  /// **'Cannot read this FTP file.'**
  String get errFtpRead;

  /// No description provided for @errFtpNoSize.
  ///
  /// In en, this message translates to:
  /// **'The FTP server did not report the file size, so the file cannot be played.'**
  String get errFtpNoSize;

  /// No description provided for @errSftpLogin.
  ///
  /// In en, this message translates to:
  /// **'SFTP sign-in failed. Check the username and password.'**
  String get errSftpLogin;

  /// No description provided for @errSftpDisabled.
  ///
  /// In en, this message translates to:
  /// **'SFTP is not enabled on the server.'**
  String get errSftpDisabled;

  /// No description provided for @errPathDenied.
  ///
  /// In en, this message translates to:
  /// **'No permission to access this path.'**
  String get errPathDenied;

  /// No description provided for @errSftpRequest.
  ///
  /// In en, this message translates to:
  /// **'SFTP request failed.'**
  String get errSftpRequest;

  /// No description provided for @errSftpConnect.
  ///
  /// In en, this message translates to:
  /// **'SFTP connection failed.'**
  String get errSftpConnect;

  /// No description provided for @errSftpPlay.
  ///
  /// In en, this message translates to:
  /// **'Cannot play this SFTP file.'**
  String get errSftpPlay;

  /// No description provided for @errChooseFile.
  ///
  /// In en, this message translates to:
  /// **'Please choose a file.'**
  String get errChooseFile;

  /// No description provided for @errConnectionClosed.
  ///
  /// In en, this message translates to:
  /// **'The connection is closed.'**
  String get errConnectionClosed;

  /// No description provided for @errUnsafeResourceUrl.
  ///
  /// In en, this message translates to:
  /// **'The media service returned an unsafe resource address.'**
  String get errUnsafeResourceUrl;

  /// No description provided for @errMediaServerHttp.
  ///
  /// In en, this message translates to:
  /// **'Media service request failed (HTTP {status}). Check the address and credentials.'**
  String errMediaServerHttp(int status);

  /// No description provided for @errServerArtworkUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Server artwork is unavailable'**
  String get errServerArtworkUnavailable;

  /// No description provided for @errImageTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Image too large'**
  String get errImageTooLarge;

  /// No description provided for @errNoPlayableVersion.
  ///
  /// In en, this message translates to:
  /// **'This media has no playable version.'**
  String get errNoPlayableVersion;

  /// No description provided for @errReselectVersion.
  ///
  /// In en, this message translates to:
  /// **'Go back to the library and choose a version again.'**
  String get errReselectVersion;

  /// No description provided for @errServerIdentityMismatch.
  ///
  /// In en, this message translates to:
  /// **'Server item identity does not match'**
  String get errServerIdentityMismatch;

  /// No description provided for @plexPartLabel.
  ///
  /// In en, this message translates to:
  /// **'File {index} · {container}'**
  String plexPartLabel(int index, String container);

  /// No description provided for @errNoPlayableFile.
  ///
  /// In en, this message translates to:
  /// **'This media has no playable file.'**
  String get errNoPlayableFile;

  /// No description provided for @errMultiPartUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This media has multiple versions or parts, which cannot be played directly yet.'**
  String get errMultiPartUnsupported;

  /// No description provided for @errMetadataNotThisServer.
  ///
  /// In en, this message translates to:
  /// **'The metadata query does not belong to this server instance'**
  String get errMetadataNotThisServer;

  /// No description provided for @errArtworkNotThisServer.
  ///
  /// In en, this message translates to:
  /// **'The artwork does not belong to this server instance'**
  String get errArtworkNotThisServer;

  /// No description provided for @srcFieldFolder.
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get srcFieldFolder;

  /// No description provided for @srcFieldWorkgroup.
  ///
  /// In en, this message translates to:
  /// **'Workgroup (optional)'**
  String get srcFieldWorkgroup;

  /// No description provided for @srcFieldRegion.
  ///
  /// In en, this message translates to:
  /// **'Region (optional)'**
  String get srcFieldRegion;

  /// No description provided for @srcFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter {field}.'**
  String srcFieldRequired(String field);

  /// No description provided for @errResourceNotThisSource.
  ///
  /// In en, this message translates to:
  /// **'The resource does not belong to this media source.'**
  String get errResourceNotThisSource;

  /// No description provided for @errOutsideAuthorizedFolder.
  ///
  /// In en, this message translates to:
  /// **'The file is outside the authorized folder.'**
  String get errOutsideAuthorizedFolder;

  /// No description provided for @errOutsideSmbShare.
  ///
  /// In en, this message translates to:
  /// **'The path is outside the configured SMB share.'**
  String get errOutsideSmbShare;

  /// No description provided for @errSmbListShares.
  ///
  /// In en, this message translates to:
  /// **'Cannot read the share list. Enter the shared folder path under “Advanced” and try again.'**
  String get errSmbListShares;

  /// No description provided for @errSmbPlay.
  ///
  /// In en, this message translates to:
  /// **'Cannot play this SMB file.'**
  String get errSmbPlay;

  /// No description provided for @errAttachmentNotFound.
  ///
  /// In en, this message translates to:
  /// **'Attachment not found'**
  String get errAttachmentNotFound;

  /// No description provided for @errInvalidFileName.
  ///
  /// In en, this message translates to:
  /// **'Invalid file name.'**
  String get errInvalidFileName;

  /// No description provided for @errUnknownWriteShare.
  ///
  /// In en, this message translates to:
  /// **'Cannot determine which share to write to.'**
  String get errUnknownWriteShare;

  /// No description provided for @errOpenPlayXFolderBlocked.
  ///
  /// In en, this message translates to:
  /// **'A file with the same name exists in the share, so the OpenPlayX folder cannot be created.'**
  String get errOpenPlayXFolderBlocked;

  /// No description provided for @errTooManySameName.
  ///
  /// In en, this message translates to:
  /// **'Too many files with the same name. Tidy up the OpenPlayX folder first.'**
  String get errTooManySameName;

  /// No description provided for @errTempNameConflict.
  ///
  /// In en, this message translates to:
  /// **'Temporary file name conflict. Please try again.'**
  String get errTempNameConflict;

  /// No description provided for @errUploadIncomplete.
  ///
  /// In en, this message translates to:
  /// **'The upload was incomplete; the temporary file was discarded.'**
  String get errUploadIncomplete;

  /// No description provided for @errSmbWrite.
  ///
  /// In en, this message translates to:
  /// **'Writing to SMB failed. Make sure the account can write to this share.'**
  String get errSmbWrite;

  /// No description provided for @errAttachmentTypeOrLimit.
  ///
  /// In en, this message translates to:
  /// **'Unsupported attachment type or read limit'**
  String get errAttachmentTypeOrLimit;

  /// No description provided for @errSourceMissing.
  ///
  /// In en, this message translates to:
  /// **'The media source does not exist or its configuration is incompatible.'**
  String get errSourceMissing;

  /// No description provided for @errSourceKindChange.
  ///
  /// In en, this message translates to:
  /// **'The source type cannot be changed while editing.'**
  String get errSourceKindChange;

  /// No description provided for @errTokenRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter the access token.'**
  String get errTokenRequired;

  /// No description provided for @srcStatusDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get srcStatusDisabled;

  /// No description provided for @srcStatusReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get srcStatusReady;

  /// No description provided for @srcStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection failed'**
  String get srcStatusFailed;

  /// No description provided for @srcStatusInitialized.
  ///
  /// In en, this message translates to:
  /// **'Ready to test connection'**
  String get srcStatusInitialized;

  /// No description provided for @srcStatusSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved · Not yet verified'**
  String get srcStatusSaved;

  /// No description provided for @errArtworkCacheLimit.
  ///
  /// In en, this message translates to:
  /// **'Unsupported image cache limit.'**
  String get errArtworkCacheLimit;

  /// No description provided for @errExtensions.
  ///
  /// In en, this message translates to:
  /// **'File extensions may contain only letters, digits, - and +, up to 256.'**
  String get errExtensions;

  /// No description provided for @errSourceDisabled.
  ///
  /// In en, this message translates to:
  /// **'The media source is disabled; its configuration is kept.'**
  String get errSourceDisabled;

  /// No description provided for @errPluginDisabled.
  ///
  /// In en, this message translates to:
  /// **'This plugin is disabled; instance settings are kept.'**
  String get errPluginDisabled;

  /// No description provided for @errTokenExpired.
  ///
  /// In en, this message translates to:
  /// **'The token has expired. Please update the credentials.'**
  String get errTokenExpired;

  /// No description provided for @errReselectLocalFolder.
  ///
  /// In en, this message translates to:
  /// **'Choose the local folder again to restore access.'**
  String get errReselectLocalFolder;

  /// No description provided for @errCredentialsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Credentials are unavailable. Sign in again or update them.'**
  String get errCredentialsUnavailable;

  /// No description provided for @errInstanceChanged.
  ///
  /// In en, this message translates to:
  /// **'The instance settings changed. Please try again.'**
  String get errInstanceChanged;

  /// No description provided for @errRequestTimedOut.
  ///
  /// In en, this message translates to:
  /// **'The request timed out.'**
  String get errRequestTimedOut;

  /// No description provided for @errSourceUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Cannot reach the media source. Check the address, permissions and credentials.'**
  String get errSourceUnreachable;

  /// No description provided for @errSourceBusy.
  ///
  /// In en, this message translates to:
  /// **'The media source is busy or has too many requests. Try again shortly.'**
  String get errSourceBusy;

  /// No description provided for @errCloudQuota.
  ///
  /// In en, this message translates to:
  /// **'The cloud drive\'s download or access quota is used up. Try again in a few hours or tomorrow.'**
  String get errCloudQuota;

  /// No description provided for @errInvalidPaging.
  ///
  /// In en, this message translates to:
  /// **'Invalid paging parameters.'**
  String get errInvalidPaging;

  /// No description provided for @errInvalidSearchPaging.
  ///
  /// In en, this message translates to:
  /// **'Invalid search or paging'**
  String get errInvalidSearchPaging;

  /// No description provided for @errSearchUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This source does not support search'**
  String get errSearchUnsupported;

  /// No description provided for @errMetadataUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This source does not support metadata lookup'**
  String get errMetadataUnsupported;

  /// No description provided for @errAttachmentsUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This source does not support reading attachments'**
  String get errAttachmentsUnsupported;

  /// No description provided for @errWriteUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This source does not support writing.'**
  String get errWriteUnsupported;

  /// No description provided for @errWriteTimeout.
  ///
  /// In en, this message translates to:
  /// **'Writing timed out. Temporary files starting with .openplayx- may remain on the server.'**
  String get errWriteTimeout;

  /// No description provided for @errSourceProxyMissing.
  ///
  /// In en, this message translates to:
  /// **'This remote service is unavailable in the current Space. Check the service and refresh in Settings → Remote access.'**
  String get errSourceProxyMissing;

  /// No description provided for @errReloadBeforeTest.
  ///
  /// In en, this message translates to:
  /// **'Reload the configuration before testing.'**
  String get errReloadBeforeTest;

  /// No description provided for @errTestTimeout.
  ///
  /// In en, this message translates to:
  /// **'Connection test timed out.'**
  String get errTestTimeout;

  /// No description provided for @errTestFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection test failed. Check the address, permissions and credentials.'**
  String get errTestFailed;

  /// No description provided for @errManualScanDisabled.
  ///
  /// In en, this message translates to:
  /// **'Manual file scanning is not enabled for this source.'**
  String get errManualScanDisabled;

  /// No description provided for @errScanLimit.
  ///
  /// In en, this message translates to:
  /// **'The scan limit must be 1–5000.'**
  String get errScanLimit;

  /// No description provided for @errScanPageLimit.
  ///
  /// In en, this message translates to:
  /// **'The scan reached the limit of 1000 folder pages. Narrow the access scope.'**
  String get errScanPageLimit;

  /// No description provided for @errScanConfigChanged.
  ///
  /// In en, this message translates to:
  /// **'Source settings changed during the scan. Scan again.'**
  String get errScanConfigChanged;

  /// No description provided for @errTooManyQueued.
  ///
  /// In en, this message translates to:
  /// **'Too many queued requests for this source. Try again later.'**
  String get errTooManyQueued;

  /// No description provided for @credNotRequired.
  ///
  /// In en, this message translates to:
  /// **'No account credentials needed'**
  String get credNotRequired;

  /// No description provided for @credMissing.
  ///
  /// In en, this message translates to:
  /// **'Credentials missing'**
  String get credMissing;

  /// No description provided for @credConfigured.
  ///
  /// In en, this message translates to:
  /// **'Credentials saved · Not yet verified'**
  String get credConfigured;

  /// No description provided for @credExpiring.
  ///
  /// In en, this message translates to:
  /// **'Token expires within 7 days'**
  String get credExpiring;

  /// No description provided for @credExpired.
  ///
  /// In en, this message translates to:
  /// **'Token expired'**
  String get credExpired;

  /// No description provided for @credRejected.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed · Update credentials'**
  String get credRejected;

  /// No description provided for @credVerified.
  ///
  /// In en, this message translates to:
  /// **'Connection verified'**
  String get credVerified;

  /// No description provided for @errConfigDbTooNew.
  ///
  /// In en, this message translates to:
  /// **'The local configuration database is from a newer version. Please update the App.'**
  String get errConfigDbTooNew;

  /// No description provided for @errConfigVersionKept.
  ///
  /// In en, this message translates to:
  /// **'Incompatible configuration version; the original data is kept.'**
  String get errConfigVersionKept;

  /// No description provided for @errInstanceMetaMismatch.
  ///
  /// In en, this message translates to:
  /// **'The instance configuration does not match its metadata.'**
  String get errInstanceMetaMismatch;

  /// No description provided for @errInstanceQuarantined.
  ///
  /// In en, this message translates to:
  /// **'The instance configuration is incompatible or damaged; it was isolated and the original data kept.'**
  String get errInstanceQuarantined;

  /// No description provided for @errInstanceNoOverwrite.
  ///
  /// In en, this message translates to:
  /// **'An instance configuration with an incompatible version cannot be overwritten.'**
  String get errInstanceNoOverwrite;

  /// No description provided for @errConfigChangedElsewhereEdit.
  ///
  /// In en, this message translates to:
  /// **'The configuration was changed in another window. Reload before editing.'**
  String get errConfigChangedElsewhereEdit;

  /// No description provided for @errConfigChangedDelete.
  ///
  /// In en, this message translates to:
  /// **'The configuration was updated. Reload before deleting.'**
  String get errConfigChangedDelete;

  /// No description provided for @errDefaultInstanceChanged.
  ///
  /// In en, this message translates to:
  /// **'The default source setting was updated. Please reload.'**
  String get errDefaultInstanceChanged;

  /// No description provided for @errSettingsChangedElsewhere.
  ///
  /// In en, this message translates to:
  /// **'Settings were changed in another window. Please reload.'**
  String get errSettingsChangedElsewhere;

  /// No description provided for @pickerVideoAudio.
  ///
  /// In en, this message translates to:
  /// **'Video and audio'**
  String get pickerVideoAudio;

  /// No description provided for @pickerAllFiles.
  ///
  /// In en, this message translates to:
  /// **'All files'**
  String get pickerAllFiles;

  /// No description provided for @errSeriesIdentityConflict.
  ///
  /// In en, this message translates to:
  /// **'The series or season identity conflicts'**
  String get errSeriesIdentityConflict;

  /// No description provided for @errInfoChangedReload.
  ///
  /// In en, this message translates to:
  /// **'The information changed. Reload and try again'**
  String get errInfoChangedReload;

  /// No description provided for @errWorkIdConflict.
  ///
  /// In en, this message translates to:
  /// **'Work ID conflict; manual confirmation needed'**
  String get errWorkIdConflict;

  /// No description provided for @errInvalidFieldValue.
  ///
  /// In en, this message translates to:
  /// **'Invalid field value'**
  String get errInvalidFieldValue;

  /// No description provided for @errPosterNotThisWork.
  ///
  /// In en, this message translates to:
  /// **'The poster does not belong to this work'**
  String get errPosterNotThisWork;

  /// No description provided for @errRemoteConfigVersion.
  ///
  /// In en, this message translates to:
  /// **'The remote access configuration has an incompatible version or unknown fields.'**
  String get errRemoteConfigVersion;

  /// No description provided for @errRemoteOutboundCredential.
  ///
  /// In en, this message translates to:
  /// **'Include both the “outbound” setting and its credentials.'**
  String get errRemoteOutboundCredential;

  /// No description provided for @errRemoteUuidPlacement.
  ///
  /// In en, this message translates to:
  /// **'The UUID may only be stored in the credential.'**
  String get errRemoteUuidPlacement;

  /// No description provided for @errRemoteCredentialInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid remote credential.'**
  String get errRemoteCredentialInvalid;

  /// No description provided for @errRemoteProxiesInvalid.
  ///
  /// In en, this message translates to:
  /// **'Proxy names must be non-empty and unique, and remotePort must be a valid port.'**
  String get errRemoteProxiesInvalid;

  /// No description provided for @errRemotePolicyUnsupported.
  ///
  /// In en, this message translates to:
  /// **'The remote connection policy is not supported.'**
  String get errRemotePolicyUnsupported;

  /// No description provided for @errRemoteLanNeedsHttps.
  ///
  /// In en, this message translates to:
  /// **'Automatic LAN access needs an HTTPS endpoint and a paired certificate SHA-256.'**
  String get errRemoteLanNeedsHttps;

  /// No description provided for @errRemoteUnknownField.
  ///
  /// In en, this message translates to:
  /// **'Unknown remote access field.'**
  String get errRemoteUnknownField;

  /// No description provided for @errRemoteChooseProxy.
  ///
  /// In en, this message translates to:
  /// **'Choose the proxy to use for remote access.'**
  String get errRemoteChooseProxy;

  /// No description provided for @errRemoteEndpoint.
  ///
  /// In en, this message translates to:
  /// **'Remote access needs a valid HTTP(S) or SMB service endpoint.'**
  String get errRemoteEndpoint;

  /// No description provided for @errRemoteProxyRef.
  ///
  /// In en, this message translates to:
  /// **'Check the proxy name, remotePort, and credential reference.'**
  String get errRemoteProxyRef;

  /// No description provided for @errRemoteProxyHost.
  ///
  /// In en, this message translates to:
  /// **'Invalid proxy host or configuration length.'**
  String get errRemoteProxyHost;

  /// No description provided for @errRemoteTlsName.
  ///
  /// In en, this message translates to:
  /// **'Invalid proxy TLS server name.'**
  String get errRemoteTlsName;

  /// No description provided for @errRemoteNeedsVless.
  ///
  /// In en, this message translates to:
  /// **'Pairing needs a VLESS TLS/REALITY outbound with certificate verification on.'**
  String get errRemoteNeedsVless;

  /// No description provided for @errRemoteCaPrivateKey.
  ///
  /// In en, this message translates to:
  /// **'The CA configuration cannot contain a private key.'**
  String get errRemoteCaPrivateKey;

  /// No description provided for @errRemoteRealityPublic.
  ///
  /// In en, this message translates to:
  /// **'The REALITY client stores only public parameters.'**
  String get errRemoteRealityPublic;

  /// No description provided for @errRemoteAuthHeader.
  ///
  /// In en, this message translates to:
  /// **'Transport auth headers cannot be written into the public route configuration.'**
  String get errRemoteAuthHeader;

  /// No description provided for @errRemoteTlsField.
  ///
  /// In en, this message translates to:
  /// **'Unsupported TLS configuration field.'**
  String get errRemoteTlsField;

  /// No description provided for @errRemoteConfigTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The configuration is too large.'**
  String get errRemoteConfigTooLarge;

  /// No description provided for @errRemoteInvalidJson.
  ///
  /// In en, this message translates to:
  /// **'Invalid JSON. Paste the complete settings exported by Relay.'**
  String get errRemoteInvalidJson;

  /// No description provided for @errRemoteAppConfigShape.
  ///
  /// In en, this message translates to:
  /// **'The App configuration must be a JSON object with only “outbound” (object) and “proxies” (array).'**
  String get errRemoteAppConfigShape;

  /// No description provided for @errRemoteProxyShape.
  ///
  /// In en, this message translates to:
  /// **'Each proxy must have only “name” (string) and “remotePort” (port).'**
  String get errRemoteProxyShape;

  /// No description provided for @errRemoteProxiesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Proxies cannot be empty and names must be unique.'**
  String get errRemoteProxiesEmpty;

  /// No description provided for @errRemoteOutsideEndpoint.
  ///
  /// In en, this message translates to:
  /// **'The request is outside the authorized service endpoint.'**
  String get errRemoteOutsideEndpoint;

  /// No description provided for @errRemoteRedirectElsewhere.
  ///
  /// In en, this message translates to:
  /// **'This file cannot be played remotely: the server hands it over to another website. Play it on your home network.'**
  String get errRemoteRedirectElsewhere;

  /// No description provided for @errRemoteCertMismatch.
  ///
  /// In en, this message translates to:
  /// **'The service certificate does not match the paired identity.'**
  String get errRemoteCertMismatch;

  /// No description provided for @errRemoteOutsidePaired.
  ///
  /// In en, this message translates to:
  /// **'The connection is outside the paired service.'**
  String get errRemoteOutsidePaired;

  /// No description provided for @errRemoteLanUnreachable.
  ///
  /// In en, this message translates to:
  /// **'The LAN service is unreachable or failed identity verification.'**
  String get errRemoteLanUnreachable;

  /// No description provided for @errRemoteCellularBlocked.
  ///
  /// In en, this message translates to:
  /// **'Remote access over cellular is disabled, or the current network cannot be determined.'**
  String get errRemoteCellularBlocked;

  /// No description provided for @errRemoteCellularUnknown.
  ///
  /// In en, this message translates to:
  /// **'Cannot determine the cellular state, so the remote connection was blocked.'**
  String get errRemoteCellularUnknown;

  /// No description provided for @errRemoteNoCore.
  ///
  /// In en, this message translates to:
  /// **'This build lacks the remote connection core. Install a build that includes sing-box.'**
  String get errRemoteNoCore;

  /// No description provided for @errRemoteNativeConfigTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The remote connection configuration is too large.'**
  String get errRemoteNativeConfigTooLarge;

  /// No description provided for @errRemoteCoreStart.
  ///
  /// In en, this message translates to:
  /// **'The remote core failed to start. Check the route configuration.'**
  String get errRemoteCoreStart;

  /// No description provided for @rtDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get rtDisabled;

  /// No description provided for @rtUnchecked.
  ///
  /// In en, this message translates to:
  /// **'Not checked'**
  String get rtUnchecked;

  /// No description provided for @rtStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting'**
  String get rtStarting;

  /// No description provided for @rtBlocked.
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get rtBlocked;

  /// No description provided for @rtError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get rtError;

  /// No description provided for @rtDraining.
  ///
  /// In en, this message translates to:
  /// **'Finishing up'**
  String get rtDraining;

  /// No description provided for @healthLastOk.
  ///
  /// In en, this message translates to:
  /// **'Last connection succeeded'**
  String get healthLastOk;

  /// No description provided for @healthLocal.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get healthLocal;

  /// No description provided for @plgDraining.
  ///
  /// In en, this message translates to:
  /// **'New calls blocked; waiting for playback or tasks to finish'**
  String get plgDraining;

  /// No description provided for @plgDependencyBlocked.
  ///
  /// In en, this message translates to:
  /// **'The dependency “{name}” is disabled or unavailable'**
  String plgDependencyBlocked(String name);

  /// No description provided for @plgNoInstanceAdded.
  ///
  /// In en, this message translates to:
  /// **'No connection added yet'**
  String get plgNoInstanceAdded;

  /// No description provided for @plgAllInstancesDisabled.
  ///
  /// In en, this message translates to:
  /// **'All connections are disabled'**
  String get plgAllInstancesDisabled;

  /// No description provided for @plgInstanceFailing.
  ///
  /// In en, this message translates to:
  /// **'A connection failed'**
  String get plgInstanceFailing;

  /// No description provided for @plgSomeInstancesBlocked.
  ///
  /// In en, this message translates to:
  /// **'Some connections need attention'**
  String get plgSomeInstancesBlocked;

  /// No description provided for @plgNfoInstance.
  ///
  /// In en, this message translates to:
  /// **'Adjacent file rules'**
  String get plgNfoInstance;

  /// No description provided for @plgNoTmdb.
  ///
  /// In en, this message translates to:
  /// **'This build does not include TMDB settings'**
  String get plgNoTmdb;

  /// No description provided for @plgTmdbInstance.
  ///
  /// In en, this message translates to:
  /// **'TMDB settings'**
  String get plgTmdbInstance;

  /// No description provided for @plgTmdbNoToken.
  ///
  /// In en, this message translates to:
  /// **'No access token configured'**
  String get plgTmdbNoToken;

  /// No description provided for @plgNoFfmpeg.
  ///
  /// In en, this message translates to:
  /// **'This platform or build does not include FFmpeg media processing'**
  String get plgNoFfmpeg;

  /// No description provided for @plgFfmpegInstance.
  ///
  /// In en, this message translates to:
  /// **'On-device processing'**
  String get plgFfmpegInstance;

  /// No description provided for @plgModelNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'No model or key configured'**
  String get plgModelNotConfigured;

  /// No description provided for @plgNoSources.
  ///
  /// In en, this message translates to:
  /// **'This build does not include media sources'**
  String get plgNoSources;

  /// No description provided for @plgNoAsr.
  ///
  /// In en, this message translates to:
  /// **'This build does not include speech recognition'**
  String get plgNoAsr;

  /// No description provided for @plgModelDetail.
  ///
  /// In en, this message translates to:
  /// **'Model {model}'**
  String plgModelDetail(String model);

  /// No description provided for @plgLocalAsrUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The local recognition engine is unavailable'**
  String get plgLocalAsrUnavailable;

  /// No description provided for @errTmdbTokenRequired.
  ///
  /// In en, this message translates to:
  /// **'Configure a TMDB read access token'**
  String get errTmdbTokenRequired;

  /// No description provided for @errQueryCancelled.
  ///
  /// In en, this message translates to:
  /// **'The query was cancelled'**
  String get errQueryCancelled;

  /// No description provided for @errTmdbResponseTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The TMDB response is too large'**
  String get errTmdbResponseTooLarge;

  /// No description provided for @errTmdbAuth.
  ///
  /// In en, this message translates to:
  /// **'TMDB authentication failed. Update the token'**
  String get errTmdbAuth;

  /// No description provided for @errTmdbNotFound.
  ///
  /// In en, this message translates to:
  /// **'The TMDB item does not exist'**
  String get errTmdbNotFound;

  /// No description provided for @errTmdbRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many TMDB requests. Try again later.'**
  String get errTmdbRateLimited;

  /// No description provided for @errTmdbUnavailable.
  ///
  /// In en, this message translates to:
  /// **'TMDB is temporarily unavailable'**
  String get errTmdbUnavailable;

  /// No description provided for @errTmdbRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'The TMDB request failed'**
  String get errTmdbRequestFailed;

  /// No description provided for @errTmdbInvalidResponse.
  ///
  /// In en, this message translates to:
  /// **'Invalid TMDB response format'**
  String get errTmdbInvalidResponse;

  /// No description provided for @errTmdbUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Cannot connect to TMDB. Check the network'**
  String get errTmdbUnreachable;

  /// No description provided for @errTmdbNoAttachments.
  ///
  /// In en, this message translates to:
  /// **'TMDB does not read source attachments'**
  String get errTmdbNoAttachments;

  /// No description provided for @errTmdbInvalidIds.
  ///
  /// In en, this message translates to:
  /// **'Invalid TMDB ID or season/episode number'**
  String get errTmdbInvalidIds;

  /// No description provided for @errIdentifySeriesFirst.
  ///
  /// In en, this message translates to:
  /// **'Identify the series first, then choose the season and episode'**
  String get errIdentifySeriesFirst;

  /// No description provided for @errTmdbRefRequired.
  ///
  /// In en, this message translates to:
  /// **'Details need a TMDB reference'**
  String get errTmdbRefRequired;

  /// No description provided for @errTmdbInvalidIdentity.
  ///
  /// In en, this message translates to:
  /// **'Invalid TMDB item identity or title'**
  String get errTmdbInvalidIdentity;

  /// No description provided for @errBangumiResponseTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Bangumi response is too large'**
  String get errBangumiResponseTooLarge;

  /// No description provided for @errBangumiAuth.
  ///
  /// In en, this message translates to:
  /// **'Bangumi access denied'**
  String get errBangumiAuth;

  /// No description provided for @errBangumiNotFound.
  ///
  /// In en, this message translates to:
  /// **'Bangumi item not found'**
  String get errBangumiNotFound;

  /// No description provided for @errBangumiRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many Bangumi requests. Please try again later.'**
  String get errBangumiRateLimited;

  /// No description provided for @errBangumiUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Bangumi is temporarily unavailable'**
  String get errBangumiUnavailable;

  /// No description provided for @errBangumiRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Bangumi request failed'**
  String get errBangumiRequestFailed;

  /// No description provided for @errBangumiInvalidResponse.
  ///
  /// In en, this message translates to:
  /// **'Invalid Bangumi response format'**
  String get errBangumiInvalidResponse;

  /// No description provided for @errBangumiUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Cannot reach Bangumi. Check your network.'**
  String get errBangumiUnreachable;

  /// No description provided for @errBangumiNoAttachments.
  ///
  /// In en, this message translates to:
  /// **'Bangumi does not read source attachments'**
  String get errBangumiNoAttachments;

  /// No description provided for @errBangumiInvalidIds.
  ///
  /// In en, this message translates to:
  /// **'Invalid Bangumi ID or season/episode number'**
  String get errBangumiInvalidIds;

  /// No description provided for @errBangumiRefRequired.
  ///
  /// In en, this message translates to:
  /// **'Details require a Bangumi reference'**
  String get errBangumiRefRequired;

  /// No description provided for @errBangumiInvalidIdentity.
  ///
  /// In en, this message translates to:
  /// **'Invalid Bangumi item identity or title'**
  String get errBangumiInvalidIdentity;

  /// No description provided for @errNfoRefRequired.
  ///
  /// In en, this message translates to:
  /// **'NFO details need an attachment reference'**
  String get errNfoRefRequired;

  /// No description provided for @errNfoParse.
  ///
  /// In en, this message translates to:
  /// **'Could not parse the NFO'**
  String get errNfoParse;

  /// No description provided for @errNfoTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The NFO is larger than 1 MiB'**
  String get errNfoTooLarge;

  /// No description provided for @errNfoDtd.
  ///
  /// In en, this message translates to:
  /// **'DTD and entity declarations are not allowed in NFO'**
  String get errNfoDtd;

  /// No description provided for @errNfoTooManyNodes.
  ///
  /// In en, this message translates to:
  /// **'The NFO has too many nodes'**
  String get errNfoTooManyNodes;

  /// No description provided for @errNfoTooDeep.
  ///
  /// In en, this message translates to:
  /// **'The NFO is nested too deeply'**
  String get errNfoTooDeep;

  /// No description provided for @errNfoType.
  ///
  /// In en, this message translates to:
  /// **'Unsupported NFO item type'**
  String get errNfoType;

  /// No description provided for @errNfoFieldTooLong.
  ///
  /// In en, this message translates to:
  /// **'An NFO field is too long'**
  String get errNfoFieldTooLong;

  /// No description provided for @errInvalidMetadataQuery.
  ///
  /// In en, this message translates to:
  /// **'Invalid metadata query parameters'**
  String get errInvalidMetadataQuery;

  /// No description provided for @errMetadataQueryUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This metadata instance does not support that query'**
  String get errMetadataQueryUnsupported;

  /// No description provided for @errMediaKindUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Metadata for this media type is not supported'**
  String get errMediaKindUnsupported;

  /// No description provided for @errBackgroundIdentify.
  ///
  /// In en, this message translates to:
  /// **'Background identification failed'**
  String get errBackgroundIdentify;

  /// No description provided for @errQueryStale.
  ///
  /// In en, this message translates to:
  /// **'The query expired or was cancelled'**
  String get errQueryStale;

  /// No description provided for @errTmdbConfigChanged.
  ///
  /// In en, this message translates to:
  /// **'The TMDB settings changed'**
  String get errTmdbConfigChanged;

  /// No description provided for @errRequeryCandidates.
  ///
  /// In en, this message translates to:
  /// **'Search for candidates again'**
  String get errRequeryCandidates;

  /// No description provided for @errChooseEpisodeFirst.
  ///
  /// In en, this message translates to:
  /// **'Choose a specific season and episode first'**
  String get errChooseEpisodeFirst;

  /// No description provided for @errCandidateNotThisQuery.
  ///
  /// In en, this message translates to:
  /// **'The candidate does not belong to this query'**
  String get errCandidateNotThisQuery;

  /// No description provided for @errDetailIdentityMismatch.
  ///
  /// In en, this message translates to:
  /// **'Detail identity does not match'**
  String get errDetailIdentityMismatch;

  /// No description provided for @errReloadCandidates.
  ///
  /// In en, this message translates to:
  /// **'Reload the candidates'**
  String get errReloadCandidates;

  /// No description provided for @errInvalidLocalCandidate.
  ///
  /// In en, this message translates to:
  /// **'Invalid local candidate'**
  String get errInvalidLocalCandidate;

  /// No description provided for @errChooseSeriesFirst.
  ///
  /// In en, this message translates to:
  /// **'Choose a series first'**
  String get errChooseSeriesFirst;

  /// No description provided for @errConfirmMatchFirst.
  ///
  /// In en, this message translates to:
  /// **'Confirm the match first'**
  String get errConfirmMatchFirst;

  /// No description provided for @errCatalogTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The catalog is too large. Narrow the metadata scope'**
  String get errCatalogTooLarge;

  /// No description provided for @errCursorStuck.
  ///
  /// In en, this message translates to:
  /// **'The paging cursor did not advance'**
  String get errCursorStuck;

  /// No description provided for @errEpisodeSeasonMissing.
  ///
  /// In en, this message translates to:
  /// **'The episode\'s season does not exist'**
  String get errEpisodeSeasonMissing;

  /// No description provided for @errSourceConfigChanged.
  ///
  /// In en, this message translates to:
  /// **'The source configuration changed'**
  String get errSourceConfigChanged;

  /// No description provided for @errInvalidYear.
  ///
  /// In en, this message translates to:
  /// **'Invalid year'**
  String get errInvalidYear;

  /// No description provided for @catSourceBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse folders'**
  String get catSourceBrowse;

  /// No description provided for @catSourceBrowseDesc.
  ///
  /// In en, this message translates to:
  /// **'List this source\'s folders and files'**
  String get catSourceBrowseDesc;

  /// No description provided for @catSourceResolve.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get catSourceResolve;

  /// No description provided for @catSourceResolveDesc.
  ///
  /// In en, this message translates to:
  /// **'Hand the selected item to the player, strictly bound to its instance'**
  String get catSourceResolveDesc;

  /// No description provided for @catSourceAttachments.
  ///
  /// In en, this message translates to:
  /// **'Read attachments'**
  String get catSourceAttachments;

  /// No description provided for @catSourceAttachmentsDesc.
  ///
  /// In en, this message translates to:
  /// **'Read small files such as NFO and external subtitles (size-limited)'**
  String get catSourceAttachmentsDesc;

  /// No description provided for @catSearchMedia.
  ///
  /// In en, this message translates to:
  /// **'Search media'**
  String get catSearchMedia;

  /// No description provided for @catSearchMediaDesc.
  ///
  /// In en, this message translates to:
  /// **'Search movies and shows on the server'**
  String get catSearchMediaDesc;

  /// No description provided for @catMetadataLookup.
  ///
  /// In en, this message translates to:
  /// **'Metadata'**
  String get catMetadataLookup;

  /// No description provided for @catMetadataLookupDesc.
  ///
  /// In en, this message translates to:
  /// **'Read metadata organized by the media server'**
  String get catMetadataLookupDesc;

  /// No description provided for @catSourceWrite.
  ///
  /// In en, this message translates to:
  /// **'Write new files'**
  String get catSourceWrite;

  /// No description provided for @catSourceWriteDesc.
  ///
  /// In en, this message translates to:
  /// **'Save clips made in the App and external downloads as new files in a source folder; never overwrites existing files and requires confirmation each time'**
  String get catSourceWriteDesc;

  /// No description provided for @catSummaryLocal.
  ///
  /// In en, this message translates to:
  /// **'Folders on this device or mounted'**
  String get catSummaryLocal;

  /// No description provided for @catSummarySmb.
  ///
  /// In en, this message translates to:
  /// **'Windows shares and NAS SMB shares'**
  String get catSummarySmb;

  /// No description provided for @catSummaryWebdav.
  ///
  /// In en, this message translates to:
  /// **'WebDAV cloud drives or NAS folders'**
  String get catSummaryWebdav;

  /// No description provided for @catSummaryFtp.
  ///
  /// In en, this message translates to:
  /// **'FTP server folders'**
  String get catSummaryFtp;

  /// No description provided for @catSummarySftp.
  ///
  /// In en, this message translates to:
  /// **'Server folders over SSH'**
  String get catSummarySftp;

  /// No description provided for @catSummaryS3.
  ///
  /// In en, this message translates to:
  /// **'S3-compatible object storage buckets'**
  String get catSummaryS3;

  /// No description provided for @catSummaryPlex.
  ///
  /// In en, this message translates to:
  /// **'Plex media server'**
  String get catSummaryPlex;

  /// No description provided for @catSummaryJellyfin.
  ///
  /// In en, this message translates to:
  /// **'Jellyfin media server'**
  String get catSummaryJellyfin;

  /// No description provided for @catSummaryEmby.
  ///
  /// In en, this message translates to:
  /// **'Emby media server'**
  String get catSummaryEmby;

  /// No description provided for @catSummaryDlna.
  ///
  /// In en, this message translates to:
  /// **'DLNA media servers on the local network'**
  String get catSummaryDlna;

  /// No description provided for @catDataLocal.
  ///
  /// In en, this message translates to:
  /// **'Reads only the folders you authorize.'**
  String get catDataLocal;

  /// No description provided for @catDataRemote.
  ///
  /// In en, this message translates to:
  /// **'The App connects from this device to the server you configured; file and folder names appear in AI chats (only when AI use is allowed).'**
  String get catDataRemote;

  /// No description provided for @catNfoName.
  ///
  /// In en, this message translates to:
  /// **'NFO metadata'**
  String get catNfoName;

  /// No description provided for @catNfoSummary.
  ///
  /// In en, this message translates to:
  /// **'Reads .nfo files stored beside your videos'**
  String get catNfoSummary;

  /// No description provided for @catNfoToggle.
  ///
  /// In en, this message translates to:
  /// **'Clear imported info in “Imported media info”. Automatic lookup has no separate switch.'**
  String get catNfoToggle;

  /// No description provided for @catNfoCap.
  ///
  /// In en, this message translates to:
  /// **'Local metadata'**
  String get catNfoCap;

  /// No description provided for @catNfoCapDesc.
  ///
  /// In en, this message translates to:
  /// **'Matches movie details using NFO files in the same folder'**
  String get catNfoCapDesc;

  /// No description provided for @catTmdbSummary.
  ///
  /// In en, this message translates to:
  /// **'Look up movies and shows from The Movie Database'**
  String get catTmdbSummary;

  /// No description provided for @catTmdbToggle.
  ///
  /// In en, this message translates to:
  /// **'Remove the access token to stop using TMDB. Automatic lookup has no separate switch.'**
  String get catTmdbToggle;

  /// No description provided for @catTmdbData.
  ///
  /// In en, this message translates to:
  /// **'Lookups send the parsed title and year to TMDB, never file contents.'**
  String get catTmdbData;

  /// No description provided for @catTmdbCap.
  ///
  /// In en, this message translates to:
  /// **'Look up metadata'**
  String get catTmdbCap;

  /// No description provided for @catTmdbCapDesc.
  ///
  /// In en, this message translates to:
  /// **'Search and match movies and shows; the App does the writing'**
  String get catTmdbCapDesc;

  /// No description provided for @catFfmpegName.
  ///
  /// In en, this message translates to:
  /// **'FFmpeg media processing'**
  String get catFfmpegName;

  /// No description provided for @catFfmpegSummary.
  ///
  /// In en, this message translates to:
  /// **'Snapshots, probing, transcoding and audio extraction'**
  String get catFfmpegSummary;

  /// No description provided for @catFfmpegData.
  ///
  /// In en, this message translates to:
  /// **'Processes media on this device; output is kept in the app folder.'**
  String get catFfmpegData;

  /// No description provided for @catProbe.
  ///
  /// In en, this message translates to:
  /// **'Probe'**
  String get catProbe;

  /// No description provided for @catProbeDesc.
  ///
  /// In en, this message translates to:
  /// **'Read duration, codecs and tracks'**
  String get catProbeDesc;

  /// No description provided for @catTranscode.
  ///
  /// In en, this message translates to:
  /// **'Transcode'**
  String get catTranscode;

  /// No description provided for @catTranscodeDesc.
  ///
  /// In en, this message translates to:
  /// **'Transcode to a new file with a preset'**
  String get catTranscodeDesc;

  /// No description provided for @dvHdr10LossWarning.
  ///
  /// In en, this message translates to:
  /// **'HDR10 export only. Dolby Vision metadata and the enhancement layer were removed; FEL detail is lost.'**
  String get dvHdr10LossWarning;

  /// No description provided for @catDetectSkips.
  ///
  /// In en, this message translates to:
  /// **'Detect intros and outros'**
  String get catDetectSkips;

  /// No description provided for @catDetectSkipsDesc.
  ///
  /// In en, this message translates to:
  /// **'Compare season audio locally and correct skip intervals'**
  String get catDetectSkipsDesc;

  /// No description provided for @skipIntro.
  ///
  /// In en, this message translates to:
  /// **'Skip intro'**
  String get skipIntro;

  /// No description provided for @skipOutro.
  ///
  /// In en, this message translates to:
  /// **'Skip outro'**
  String get skipOutro;

  /// No description provided for @skipAdjust.
  ///
  /// In en, this message translates to:
  /// **'Adjust skip interval'**
  String get skipAdjust;

  /// No description provided for @skipStartHere.
  ///
  /// In en, this message translates to:
  /// **'Set start to current position'**
  String get skipStartHere;

  /// No description provided for @skipEndHere.
  ///
  /// In en, this message translates to:
  /// **'Set end to current position'**
  String get skipEndHere;

  /// No description provided for @skipDismiss.
  ///
  /// In en, this message translates to:
  /// **'Hide for this playback'**
  String get skipDismiss;

  /// No description provided for @catExtractSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Extract subtitles'**
  String get catExtractSubtitle;

  /// No description provided for @catExtractSubtitleDesc.
  ///
  /// In en, this message translates to:
  /// **'Export embedded text or bitmap subtitle tracks'**
  String get catExtractSubtitleDesc;

  /// No description provided for @catExtractAudio.
  ///
  /// In en, this message translates to:
  /// **'Extract audio'**
  String get catExtractAudio;

  /// No description provided for @catExtractAudioDesc.
  ///
  /// In en, this message translates to:
  /// **'Export an audio track for recognition or saving'**
  String get catExtractAudioDesc;

  /// No description provided for @catSnapshot.
  ///
  /// In en, this message translates to:
  /// **'Snapshot'**
  String get catSnapshot;

  /// No description provided for @catSnapshotDesc.
  ///
  /// In en, this message translates to:
  /// **'Capture the frame at a given time'**
  String get catSnapshotDesc;

  /// No description provided for @catAsrName.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition'**
  String get catAsrName;

  /// No description provided for @catAsrSummary.
  ///
  /// In en, this message translates to:
  /// **'Generate original-language subtitles and transcripts for videos'**
  String get catAsrSummary;

  /// No description provided for @catAsrCapDesc.
  ///
  /// In en, this message translates to:
  /// **'Generate original-language subtitles/transcripts; no translation'**
  String get catAsrCapDesc;

  /// No description provided for @catLlmName.
  ///
  /// In en, this message translates to:
  /// **'Chat model'**
  String get catLlmName;

  /// No description provided for @catLlmSummary.
  ///
  /// In en, this message translates to:
  /// **'Provides the large language model for the AI assistant'**
  String get catLlmSummary;

  /// No description provided for @catLlmToggle.
  ///
  /// In en, this message translates to:
  /// **'Configure or clear the model under “AI chat and voice input”; it never creates reasoning tools that call itself.'**
  String get catLlmToggle;

  /// No description provided for @catLlmData.
  ///
  /// In en, this message translates to:
  /// **'Chat content, page summaries and tool results are sent to the configured model service, which may cost money.'**
  String get catLlmData;

  /// No description provided for @catLlmCap.
  ///
  /// In en, this message translates to:
  /// **'Chat reasoning'**
  String get catLlmCap;

  /// No description provided for @catLlmCapDesc.
  ///
  /// In en, this message translates to:
  /// **'Generate replies and tool calls for the AI assistant'**
  String get catLlmCapDesc;

  /// No description provided for @catCategorySource.
  ///
  /// In en, this message translates to:
  /// **'Media sources'**
  String get catCategorySource;

  /// No description provided for @catCategoryMetadata.
  ///
  /// In en, this message translates to:
  /// **'Metadata'**
  String get catCategoryMetadata;

  /// No description provided for @catCategoryMediaProcessing.
  ///
  /// In en, this message translates to:
  /// **'Media processing'**
  String get catCategoryMediaProcessing;

  /// No description provided for @catCategorySpeech.
  ///
  /// In en, this message translates to:
  /// **'Subtitle recognition'**
  String get catCategorySpeech;

  /// No description provided for @catLocationNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network storage'**
  String get catLocationNetwork;

  /// No description provided for @catLocationSelfHosted.
  ///
  /// In en, this message translates to:
  /// **'Self-hosted service'**
  String get catLocationSelfHosted;

  /// No description provided for @catLocationCloudApi.
  ///
  /// In en, this message translates to:
  /// **'Cloud API'**
  String get catLocationCloudApi;

  /// No description provided for @webSearchPresetName.
  ///
  /// In en, this message translates to:
  /// **'Web search'**
  String get webSearchPresetName;

  /// No description provided for @webSearchCloudHint.
  ///
  /// In en, this message translates to:
  /// **'Use OpenPlayX web search without an API key. Platform usage limits apply.'**
  String get webSearchCloudHint;

  /// No description provided for @errAssistantConfig.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid HTTPS API base URL (http only for a server on this device, such as http://localhost:11434/v1), model and output limit (128–16384)'**
  String get errAssistantConfig;

  /// No description provided for @errExtRootAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter the service root address, e.g. https://bt.example.com'**
  String get errExtRootAddress;

  /// No description provided for @errExtHttpsRequired.
  ///
  /// In en, this message translates to:
  /// **'Public addresses must use HTTPS; HTTP is only allowed for LAN or local addresses'**
  String get errExtHttpsRequired;

  /// No description provided for @errExtTokenRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter the access token'**
  String get errExtTokenRequired;

  /// No description provided for @errExtTimeout.
  ///
  /// In en, this message translates to:
  /// **'Connection timed out'**
  String get errExtTimeout;

  /// No description provided for @errExtUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Cannot connect to this address'**
  String get errExtUnreachable;

  /// No description provided for @errExtConnectorKeyMissing.
  ///
  /// In en, this message translates to:
  /// **'No access token on this device. Enter one here or allow this Connector to sync passwords.'**
  String get errExtConnectorKeyMissing;

  /// No description provided for @errExtTls.
  ///
  /// In en, this message translates to:
  /// **'TLS certificate verification failed'**
  String get errExtTls;

  /// No description provided for @errExtTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The service returned too much data'**
  String get errExtTooLarge;

  /// No description provided for @errExtRejected.
  ///
  /// In en, this message translates to:
  /// **'The service rejected the request: {reason}'**
  String errExtRejected(String reason);

  /// No description provided for @errExtError.
  ///
  /// In en, this message translates to:
  /// **'The service returned an error ({code})'**
  String errExtError(String code);

  /// No description provided for @errExtTokenInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid access token'**
  String get errExtTokenInvalid;

  /// No description provided for @errExtNoMcp.
  ///
  /// In en, this message translates to:
  /// **'This address does not offer an MCP endpoint'**
  String get errExtNoMcp;

  /// No description provided for @errArtworkCancelled.
  ///
  /// In en, this message translates to:
  /// **'Image loading was cancelled'**
  String get errArtworkCancelled;

  /// No description provided for @errArtworkQuota.
  ///
  /// In en, this message translates to:
  /// **'Not enough image cache space'**
  String get errArtworkQuota;

  /// No description provided for @errArtworkUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'The image address is not authorized'**
  String get errArtworkUnauthorized;

  /// No description provided for @errArtworkTypeSize.
  ///
  /// In en, this message translates to:
  /// **'Invalid image type or size'**
  String get errArtworkTypeSize;

  /// No description provided for @errArtworkEmptyOrLarge.
  ///
  /// In en, this message translates to:
  /// **'The image is empty or too large'**
  String get errArtworkEmptyOrLarge;

  /// No description provided for @errArtworkContentType.
  ///
  /// In en, this message translates to:
  /// **'Unsupported image content type'**
  String get errArtworkContentType;

  /// No description provided for @errArtworkDecodeSize.
  ///
  /// In en, this message translates to:
  /// **'The decoded image is too large'**
  String get errArtworkDecodeSize;

  /// No description provided for @errArtworkWait.
  ///
  /// In en, this message translates to:
  /// **'Wait for the image to finish loading'**
  String get errArtworkWait;

  /// No description provided for @errLibraryClosing.
  ///
  /// In en, this message translates to:
  /// **'The library is closing'**
  String get errLibraryClosing;

  /// No description provided for @errNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name'**
  String get errNameRequired;

  /// No description provided for @errSeasonCycle.
  ///
  /// In en, this message translates to:
  /// **'The source returned a circular season/episode relation'**
  String get errSeasonCycle;

  /// No description provided for @errInvalidPagingShort.
  ///
  /// In en, this message translates to:
  /// **'Invalid paging'**
  String get errInvalidPagingShort;

  /// No description provided for @errTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a title'**
  String get errTitleRequired;

  /// No description provided for @errScanRunning.
  ///
  /// In en, this message translates to:
  /// **'A scan is already in progress.'**
  String get errScanRunning;

  /// No description provided for @errFileSourceMissing.
  ///
  /// In en, this message translates to:
  /// **'The file source does not exist'**
  String get errFileSourceMissing;

  /// No description provided for @errFileSourceDisabled.
  ///
  /// In en, this message translates to:
  /// **'The file source is disabled'**
  String get errFileSourceDisabled;

  /// No description provided for @errSourceScanDisabled.
  ///
  /// In en, this message translates to:
  /// **'Scanning is not enabled for this source'**
  String get errSourceScanDisabled;

  /// No description provided for @errScanTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The scan scope is too large. Narrow it down'**
  String get errScanTooLarge;

  /// No description provided for @errScanBindingChanged.
  ///
  /// In en, this message translates to:
  /// **'The connection or file source changed. Scan again.'**
  String get errScanBindingChanged;

  /// No description provided for @errSourceIdentityMismatch.
  ///
  /// In en, this message translates to:
  /// **'Source identity does not match'**
  String get errSourceIdentityMismatch;

  /// No description provided for @errSourceCursorStuck.
  ///
  /// In en, this message translates to:
  /// **'The source paging cursor did not advance'**
  String get errSourceCursorStuck;

  /// No description provided for @errScanIncomplete.
  ///
  /// In en, this message translates to:
  /// **'The scan did not finish. Check the source and try again'**
  String get errScanIncomplete;

  /// No description provided for @aiToolContextGet.
  ///
  /// In en, this message translates to:
  /// **'Read current page'**
  String get aiToolContextGet;

  /// No description provided for @aiToolSourceList.
  ///
  /// In en, this message translates to:
  /// **'List media sources'**
  String get aiToolSourceList;

  /// No description provided for @aiToolSourceBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse folder'**
  String get aiToolSourceBrowse;

  /// No description provided for @aiToolLibraryQuery.
  ///
  /// In en, this message translates to:
  /// **'Query library'**
  String get aiToolLibraryQuery;

  /// No description provided for @aiToolMediaGet.
  ///
  /// In en, this message translates to:
  /// **'View media details'**
  String get aiToolMediaGet;

  /// No description provided for @aiToolNfoRead.
  ///
  /// In en, this message translates to:
  /// **'Read NFO metadata'**
  String get aiToolNfoRead;

  /// No description provided for @aiToolSearchMedia.
  ///
  /// In en, this message translates to:
  /// **'Search media'**
  String get aiToolSearchMedia;

  /// No description provided for @aiToolProgressQuery.
  ///
  /// In en, this message translates to:
  /// **'View watch progress'**
  String get aiToolProgressQuery;

  /// No description provided for @aiToolPlaybackGet.
  ///
  /// In en, this message translates to:
  /// **'Read playback state'**
  String get aiToolPlaybackGet;

  /// No description provided for @aiToolPlaybackOpen.
  ///
  /// In en, this message translates to:
  /// **'Open playback'**
  String get aiToolPlaybackOpen;

  /// No description provided for @aiToolPlaybackPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get aiToolPlaybackPause;

  /// No description provided for @aiToolPlaybackResume.
  ///
  /// In en, this message translates to:
  /// **'Resume playback'**
  String get aiToolPlaybackResume;

  /// No description provided for @aiToolPlaybackStop.
  ///
  /// In en, this message translates to:
  /// **'Stop playback'**
  String get aiToolPlaybackStop;

  /// No description provided for @aiToolPlaybackSeek.
  ///
  /// In en, this message translates to:
  /// **'Seek'**
  String get aiToolPlaybackSeek;

  /// No description provided for @aiToolPlaybackSetSpeed.
  ///
  /// In en, this message translates to:
  /// **'Set speed'**
  String get aiToolPlaybackSetSpeed;

  /// No description provided for @aiToolPlaybackSetVolume.
  ///
  /// In en, this message translates to:
  /// **'Set volume'**
  String get aiToolPlaybackSetVolume;

  /// No description provided for @aiToolPlaybackSetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set subtitles'**
  String get aiToolPlaybackSetSubtitle;

  /// No description provided for @aiToolMediaProcessingCapabilities.
  ///
  /// In en, this message translates to:
  /// **'Query media processing capabilities'**
  String get aiToolMediaProcessingCapabilities;

  /// No description provided for @aiToolMediaProbe.
  ///
  /// In en, this message translates to:
  /// **'Analyze media'**
  String get aiToolMediaProbe;

  /// No description provided for @aiToolMediaTranscode.
  ///
  /// In en, this message translates to:
  /// **'Transcode / clip'**
  String get aiToolMediaTranscode;

  /// No description provided for @aiToolMediaExtractAudio.
  ///
  /// In en, this message translates to:
  /// **'Extract audio'**
  String get aiToolMediaExtractAudio;

  /// No description provided for @aiToolMediaSnapshot.
  ///
  /// In en, this message translates to:
  /// **'Snapshot'**
  String get aiToolMediaSnapshot;

  /// No description provided for @aiToolMediaSaveToSource.
  ///
  /// In en, this message translates to:
  /// **'Save back to source'**
  String get aiToolMediaSaveToSource;

  /// No description provided for @aiToolTaskGet.
  ///
  /// In en, this message translates to:
  /// **'Query processing task'**
  String get aiToolTaskGet;

  /// No description provided for @aiToolTaskList.
  ///
  /// In en, this message translates to:
  /// **'List processing tasks'**
  String get aiToolTaskList;

  /// No description provided for @aiToolTaskCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel processing task'**
  String get aiToolTaskCancel;

  /// No description provided for @aiToolTaskRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry processing task'**
  String get aiToolTaskRetry;

  /// No description provided for @aiToolSpeechRecognitionStatus.
  ///
  /// In en, this message translates to:
  /// **'Query speech recognition status'**
  String get aiToolSpeechRecognitionStatus;

  /// No description provided for @aiToolSubtitleGenerate.
  ///
  /// In en, this message translates to:
  /// **'Recognize subtitles'**
  String get aiToolSubtitleGenerate;

  /// No description provided for @aiToolTranscriptGenerate.
  ///
  /// In en, this message translates to:
  /// **'Generate transcript'**
  String get aiToolTranscriptGenerate;

  /// No description provided for @aiToolSubtitleTaskGet.
  ///
  /// In en, this message translates to:
  /// **'Query subtitle task'**
  String get aiToolSubtitleTaskGet;

  /// No description provided for @aiToolSubtitleTaskCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel subtitle task'**
  String get aiToolSubtitleTaskCancel;

  /// No description provided for @aiToolSubtitleSave.
  ///
  /// In en, this message translates to:
  /// **'Save subtitles'**
  String get aiToolSubtitleSave;

  /// No description provided for @aiToolPluginStatus.
  ///
  /// In en, this message translates to:
  /// **'View plugin status'**
  String get aiToolPluginStatus;

  /// No description provided for @aiToolMcpTavilyWebSearch.
  ///
  /// In en, this message translates to:
  /// **'Web search'**
  String get aiToolMcpTavilyWebSearch;

  /// No description provided for @aiToolWebFetch.
  ///
  /// In en, this message translates to:
  /// **'Read web page'**
  String get aiToolWebFetch;

  /// No description provided for @aiArgQuery.
  ///
  /// In en, this message translates to:
  /// **'Query'**
  String get aiArgQuery;

  /// No description provided for @aiArgUrl.
  ///
  /// In en, this message translates to:
  /// **'URL'**
  String get aiArgUrl;

  /// No description provided for @aiArgRange.
  ///
  /// In en, this message translates to:
  /// **'Range'**
  String get aiArgRange;

  /// No description provided for @aiArgEnd.
  ///
  /// In en, this message translates to:
  /// **'end'**
  String get aiArgEnd;

  /// No description provided for @aiArgWholeMedia.
  ///
  /// In en, this message translates to:
  /// **'whole media'**
  String get aiArgWholeMedia;

  /// No description provided for @aiArgTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get aiArgTime;

  /// No description provided for @aiArgPosition.
  ///
  /// In en, this message translates to:
  /// **'Position'**
  String get aiArgPosition;

  /// No description provided for @aiArgPreset.
  ///
  /// In en, this message translates to:
  /// **'Preset'**
  String get aiArgPreset;

  /// No description provided for @aiArgLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get aiArgLanguage;

  /// No description provided for @aiArgFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get aiArgFormat;

  /// No description provided for @aiArgSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get aiArgSpeed;

  /// No description provided for @aiArgVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get aiArgVolume;

  /// No description provided for @aiArgSwitch.
  ///
  /// In en, this message translates to:
  /// **'Switch'**
  String get aiArgSwitch;

  /// No description provided for @aiArgOff.
  ///
  /// In en, this message translates to:
  /// **'off'**
  String get aiArgOff;

  /// No description provided for @aiArgWait.
  ///
  /// In en, this message translates to:
  /// **'Wait'**
  String get aiArgWait;

  /// No description provided for @aiToolInput.
  ///
  /// In en, this message translates to:
  /// **'INPUT'**
  String get aiToolInput;

  /// No description provided for @aiToolOutput.
  ///
  /// In en, this message translates to:
  /// **'OUTPUT'**
  String get aiToolOutput;

  /// No description provided for @aiActivityThinking.
  ///
  /// In en, this message translates to:
  /// **'Thinking'**
  String get aiActivityThinking;

  /// No description provided for @aiActivityAnswering.
  ///
  /// In en, this message translates to:
  /// **'Replying'**
  String get aiActivityAnswering;

  /// No description provided for @aiActivityRunningDefault.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get aiActivityRunningDefault;

  /// No description provided for @aiReasoningStreaming.
  ///
  /// In en, this message translates to:
  /// **'Thinking...'**
  String get aiReasoningStreaming;

  /// No description provided for @aiReasoningDone.
  ///
  /// In en, this message translates to:
  /// **'Thought'**
  String get aiReasoningDone;

  /// No description provided for @aiReasoningUnderSecond.
  ///
  /// In en, this message translates to:
  /// **'Thought for less than a second'**
  String get aiReasoningUnderSecond;

  /// No description provided for @aiStillRunning.
  ///
  /// In en, this message translates to:
  /// **'The task is still running in the background.'**
  String get aiStillRunning;

  /// No description provided for @aiStatusQueued.
  ///
  /// In en, this message translates to:
  /// **'queued'**
  String get aiStatusQueued;

  /// No description provided for @aiStatusPreparing.
  ///
  /// In en, this message translates to:
  /// **'preparing'**
  String get aiStatusPreparing;

  /// No description provided for @aiStatusRunning.
  ///
  /// In en, this message translates to:
  /// **'running'**
  String get aiStatusRunning;

  /// No description provided for @aiStatusCancelling.
  ///
  /// In en, this message translates to:
  /// **'cancelling'**
  String get aiStatusCancelling;

  /// No description provided for @aiStatusSucceeded.
  ///
  /// In en, this message translates to:
  /// **'succeeded'**
  String get aiStatusSucceeded;

  /// No description provided for @aiStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'failed'**
  String get aiStatusFailed;

  /// No description provided for @aiStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'cancelled'**
  String get aiStatusCancelled;

  /// No description provided for @aiStatusInterrupted.
  ///
  /// In en, this message translates to:
  /// **'interrupted'**
  String get aiStatusInterrupted;

  /// No description provided for @aiStageExtracting.
  ///
  /// In en, this message translates to:
  /// **'extracting'**
  String get aiStageExtracting;

  /// No description provided for @aiStageUploading.
  ///
  /// In en, this message translates to:
  /// **'uploading'**
  String get aiStageUploading;

  /// No description provided for @aiStageQueued.
  ///
  /// In en, this message translates to:
  /// **'queued'**
  String get aiStageQueued;

  /// No description provided for @aiStageTranscribing.
  ///
  /// In en, this message translates to:
  /// **'transcribing'**
  String get aiStageTranscribing;

  /// No description provided for @aiStageFormatting.
  ///
  /// In en, this message translates to:
  /// **'formatting'**
  String get aiStageFormatting;

  /// No description provided for @aiArgWaitValue.
  ///
  /// In en, this message translates to:
  /// **'wait ≤{seconds}s'**
  String aiArgWaitValue(String seconds);

  /// No description provided for @aiStepPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing {name}...'**
  String aiStepPreparing(String name);

  /// No description provided for @aiStepRunning.
  ///
  /// In en, this message translates to:
  /// **'Executing {name}...'**
  String aiStepRunning(String name);

  /// No description provided for @aiStepWaiting.
  ///
  /// In en, this message translates to:
  /// **'Allow {name}?'**
  String aiStepWaiting(String name);

  /// No description provided for @aiStepFailed.
  ///
  /// In en, this message translates to:
  /// **'{name} failed'**
  String aiStepFailed(String name);

  /// No description provided for @aiStepCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled {name}'**
  String aiStepCancelled(String name);

  /// No description provided for @aiShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all ({count} characters)'**
  String aiShowAll(int count);

  /// No description provided for @aiActivityPreparingTool.
  ///
  /// In en, this message translates to:
  /// **'Preparing: {name}'**
  String aiActivityPreparingTool(String name);

  /// No description provided for @aiActivityTool.
  ///
  /// In en, this message translates to:
  /// **'Running: {name}'**
  String aiActivityTool(String name);

  /// No description provided for @aiActivityConfirm.
  ///
  /// In en, this message translates to:
  /// **'Waiting for you: {name}'**
  String aiActivityConfirm(String name);

  /// No description provided for @aiStepNumber.
  ///
  /// In en, this message translates to:
  /// **'step {step}'**
  String aiStepNumber(int step);

  /// No description provided for @aiReasoningSeconds.
  ///
  /// In en, this message translates to:
  /// **'Thought for {seconds, plural, =1{1 second} other{{seconds} seconds}}'**
  String aiReasoningSeconds(int seconds);

  /// No description provided for @aiReasoningMinutes.
  ///
  /// In en, this message translates to:
  /// **'Thought for {minutes, plural, =1{a minute} other{{minutes} minutes}}'**
  String aiReasoningMinutes(int minutes);

  /// No description provided for @cloudJianguoyun.
  ///
  /// In en, this message translates to:
  /// **'Jianguoyun'**
  String get cloudJianguoyun;

  /// No description provided for @cloud123.
  ///
  /// In en, this message translates to:
  /// **'123 Cloud Drive'**
  String get cloud123;

  /// No description provided for @cloudJianguoyunHelp.
  ///
  /// In en, this message translates to:
  /// **'Use your account and a third-party app password. The default WebDAV folder can be changed.'**
  String get cloudJianguoyunHelp;

  /// No description provided for @cloud123Help.
  ///
  /// In en, this message translates to:
  /// **'Make sure your 123 account includes WebDAV access first. Enter the exact URL and credentials supplied by the official console; availability depends on your plan.'**
  String get cloud123Help;

  /// No description provided for @cloudPreset.
  ///
  /// In en, this message translates to:
  /// **'WebDAV preset'**
  String get cloudPreset;

  /// No description provided for @cloudCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom WebDAV'**
  String get cloudCustom;

  /// No description provided for @catSummaryCloudDrive.
  ///
  /// In en, this message translates to:
  /// **'Browse and play files in your cloud drive.'**
  String get catSummaryCloudDrive;

  /// No description provided for @cloudSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in with browser'**
  String get cloudSignIn;

  /// No description provided for @cloudSignInHelp.
  ///
  /// In en, this message translates to:
  /// **'Read-only access. Choose the root folder below. To fully disconnect OneDrive, also remove this app in your Microsoft account permissions.'**
  String get cloudSignInHelp;

  /// No description provided for @cloudNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Cloud sign-in is unavailable in this build. The publisher must configure an OAuth application.'**
  String get cloudNotConfigured;

  /// No description provided for @cloudSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Cloud sign-in failed. Please try again.'**
  String get cloudSignInFailed;

  /// No description provided for @cloudUnsupportedOnTv.
  ///
  /// In en, this message translates to:
  /// **'This TV can’t sign in to this cloud drive. Use it on your phone or computer, or add your files here through WebDAV or SMB.'**
  String get cloudUnsupportedOnTv;

  /// No description provided for @cloudNoBrowser.
  ///
  /// In en, this message translates to:
  /// **'No browser is available on this device for cloud sign-in. Install one and try again, or add your files through WebDAV or SMB.'**
  String get cloudNoBrowser;

  /// No description provided for @cloudDeviceCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Scan the QR code with your phone or open {url}, then enter this code and sign in.'**
  String cloudDeviceCodeHint(String url);

  /// No description provided for @cloudCallbackInvalid.
  ///
  /// In en, this message translates to:
  /// **'The authorization callback could not be verified.'**
  String get cloudCallbackInvalid;

  /// No description provided for @cloudBrowserDone.
  ///
  /// In en, this message translates to:
  /// **'Sign-in received. You can close this page and return to OpenPlayX.'**
  String get cloudBrowserDone;

  /// No description provided for @cloudSignInTimedOut.
  ///
  /// In en, this message translates to:
  /// **'Sign-in timed out. Please try again.'**
  String get cloudSignInTimedOut;

  /// No description provided for @cloudPortInUse.
  ///
  /// In en, this message translates to:
  /// **'The port needed for sign-in is used by another program. Close it and try again.'**
  String get cloudPortInUse;

  /// No description provided for @cloudRoot.
  ///
  /// In en, this message translates to:
  /// **'Selected root folder'**
  String get cloudRoot;

  /// No description provided for @cloudRootHelp.
  ///
  /// In en, this message translates to:
  /// **'Open a folder to select it as the root. Only files below this folder will be browsed and scanned.'**
  String get cloudRootHelp;

  /// No description provided for @cloudReauthorize.
  ///
  /// In en, this message translates to:
  /// **'Authorization expired or was revoked. Please sign in again.'**
  String get cloudReauthorize;

  /// No description provided for @cloudPersonalOnly.
  ///
  /// In en, this message translates to:
  /// **'Only personal OneDrive accounts are supported.'**
  String get cloudPersonalOnly;

  /// No description provided for @cloudDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect account'**
  String get cloudDisconnect;

  /// No description provided for @cloudDisconnectHelp.
  ///
  /// In en, this message translates to:
  /// **'Removes this source with its library records and the sign-in saved on this device. Playback from it stops; the files in your drive stay untouched. Also remove this app in your Microsoft or Dropbox account permissions to revoke the platform grant.'**
  String get cloudDisconnectHelp;

  /// No description provided for @plSwitchToLandscape.
  ///
  /// In en, this message translates to:
  /// **'Switch to landscape'**
  String get plSwitchToLandscape;

  /// No description provided for @plSwitchToPortrait.
  ///
  /// In en, this message translates to:
  /// **'Switch to portrait'**
  String get plSwitchToPortrait;

  /// No description provided for @followSystemOrientation.
  ///
  /// In en, this message translates to:
  /// **'Follow system orientation'**
  String get followSystemOrientation;

  /// No description provided for @aiUsePlatform.
  ///
  /// In en, this message translates to:
  /// **'Use platform default service'**
  String get aiUsePlatform;

  /// No description provided for @aiUsePlatformHint.
  ///
  /// In en, this message translates to:
  /// **'No API URL, model, or key needed.'**
  String get aiUsePlatformHint;

  /// No description provided for @aiPlatformService.
  ///
  /// In en, this message translates to:
  /// **'Platform service'**
  String get aiPlatformService;

  /// No description provided for @aiPlatformPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Conversations and tool context are sent to OpenPlayX Cloud. No API key needed; subject to platform quota and rate limits.'**
  String get aiPlatformPrivacy;

  /// No description provided for @aiCustomService.
  ///
  /// In en, this message translates to:
  /// **'Use your own AI service'**
  String get aiCustomService;

  /// No description provided for @aiCustomServiceHint.
  ///
  /// In en, this message translates to:
  /// **'Conversations and tool context are sent directly to your configured API endpoint. Usage is billed or limited by your provider (or local resources for localhost). Your API key stays on this device.'**
  String get aiCustomServiceHint;

  /// No description provided for @detailVideoFile.
  ///
  /// In en, this message translates to:
  /// **'Video file'**
  String get detailVideoFile;

  /// No description provided for @detailNoCatalogInfo.
  ///
  /// In en, this message translates to:
  /// **'No movie or TV details yet. This video can be played directly.'**
  String get detailNoCatalogInfo;

  /// No description provided for @detailPlaybackProgress.
  ///
  /// In en, this message translates to:
  /// **'Playback progress'**
  String get detailPlaybackProgress;

  /// No description provided for @detailFiles.
  ///
  /// In en, this message translates to:
  /// **'Video files'**
  String get detailFiles;

  /// No description provided for @voiceSettings.
  ///
  /// In en, this message translates to:
  /// **'Voice transcription'**
  String get voiceSettings;

  /// No description provided for @voiceSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'Audio uploads after recording. Stop to edit the text, or Send to transcribe and send.'**
  String get voiceSettingsHint;

  /// No description provided for @voiceSettingsError.
  ///
  /// In en, this message translates to:
  /// **'Check the transcription address, model and API key in settings. The key must be saved in secure local storage.'**
  String get voiceSettingsError;

  /// No description provided for @voiceStart.
  ///
  /// In en, this message translates to:
  /// **'Start voice input'**
  String get voiceStart;

  /// No description provided for @voiceStop.
  ///
  /// In en, this message translates to:
  /// **'Stop and transcribe'**
  String get voiceStop;

  /// No description provided for @voiceSend.
  ///
  /// In en, this message translates to:
  /// **'Transcribe and send'**
  String get voiceSend;

  /// No description provided for @voiceRecording.
  ///
  /// In en, this message translates to:
  /// **'Recording… Click stop to transcribe, or cancel to discard.'**
  String get voiceRecording;

  /// No description provided for @voiceTranscribing.
  ///
  /// In en, this message translates to:
  /// **'Transcribing…'**
  String get voiceTranscribing;

  /// No description provided for @voicePreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing microphone…'**
  String get voicePreparing;

  /// No description provided for @voiceUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Voice recording is not supported on this platform or device.'**
  String get voiceUnsupported;

  /// No description provided for @voiceRecorderMissing.
  ///
  /// In en, this message translates to:
  /// **'Voice input needs the parecord command. Install the pulseaudio-utils package and try again.'**
  String get voiceRecorderMissing;

  /// No description provided for @voicePermission.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission denied. Allow microphone access in system settings and try again.'**
  String get voicePermission;

  /// No description provided for @voiceEmpty.
  ///
  /// In en, this message translates to:
  /// **'No speech was recognized. Please try again.'**
  String get voiceEmpty;

  /// No description provided for @voiceTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The recording is too large. Please record a shorter message.'**
  String get voiceTooLarge;

  /// No description provided for @voiceRecordingError.
  ///
  /// In en, this message translates to:
  /// **'Could not record audio. Check your microphone and try again.'**
  String get voiceRecordingError;

  /// No description provided for @voiceTranscriptionError.
  ///
  /// In en, this message translates to:
  /// **'Transcription failed. Check your network and transcription settings, then try again.'**
  String get voiceTranscriptionError;

  /// No description provided for @sourceCategoryMediaServer.
  ///
  /// In en, this message translates to:
  /// **'Media servers'**
  String get sourceCategoryMediaServer;

  /// No description provided for @sourceCategoryCloud.
  ///
  /// In en, this message translates to:
  /// **'Cloud storage'**
  String get sourceCategoryCloud;

  /// No description provided for @sourceCategoryLocal.
  ///
  /// In en, this message translates to:
  /// **'Local storage'**
  String get sourceCategoryLocal;

  /// No description provided for @sourcePickerHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose a source and a media folder. Scanning only builds an index without downloading files, and videos appear on Home as they’re found.'**
  String get sourcePickerHelp;

  /// No description provided for @sourceChooseMediaFolder.
  ///
  /// In en, this message translates to:
  /// **'Choose media folder'**
  String get sourceChooseMediaFolder;

  /// No description provided for @sourceAddFolderToLibrary.
  ///
  /// In en, this message translates to:
  /// **'Add folder to library'**
  String get sourceAddFolderToLibrary;

  /// No description provided for @sourceConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get sourceConnect;

  /// No description provided for @homeAddSourceHelp.
  ///
  /// In en, this message translates to:
  /// **'Add a media source and your videos will appear here.'**
  String get homeAddSourceHelp;

  /// No description provided for @addVideo.
  ///
  /// In en, this message translates to:
  /// **'Add videos'**
  String get addVideo;

  /// No description provided for @addAndShowHome.
  ///
  /// In en, this message translates to:
  /// **'Add and show on Home'**
  String get addAndShowHome;

  /// No description provided for @homeScanScope.
  ///
  /// In en, this message translates to:
  /// **'Video folder or library'**
  String get homeScanScope;

  /// No description provided for @homeScanScopeHelp.
  ///
  /// In en, this message translates to:
  /// **'Videos here and in subfolders appear on Home. Pick a share, bucket, or library next if prompted.'**
  String get homeScanScopeHelp;

  /// No description provided for @homeSavedConnections.
  ///
  /// In en, this message translates to:
  /// **'Saved connections'**
  String get homeSavedConnections;

  /// No description provided for @homeBindingFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection saved, but videos have not been added to Home. Retry here or choose the saved connection from Add videos.'**
  String get homeBindingFailed;

  /// No description provided for @homeFindingVideos.
  ///
  /// In en, this message translates to:
  /// **'Finding videos · {count} found'**
  String homeFindingVideos(int count);

  /// No description provided for @homeScanInterrupted.
  ///
  /// In en, this message translates to:
  /// **'Scan interrupted. Videos already found are available.'**
  String get homeScanInterrupted;

  /// No description provided for @homeNoVideos.
  ///
  /// In en, this message translates to:
  /// **'No videos found in this scope.'**
  String get homeNoVideos;

  /// No description provided for @homeAdjustScope.
  ///
  /// In en, this message translates to:
  /// **'Choose another folder'**
  String get homeAdjustScope;

  /// No description provided for @remotePlatformTitle.
  ///
  /// In en, this message translates to:
  /// **'Platform default'**
  String get remotePlatformTitle;

  /// No description provided for @remotePlatformHint.
  ///
  /// In en, this message translates to:
  /// **'Sign in to load platform Relay nodes and services granted to this device.'**
  String get remotePlatformHint;

  /// No description provided for @remotePlatformLogin.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get remotePlatformLogin;

  /// No description provided for @remotePlatformGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get remotePlatformGoogle;

  /// No description provided for @remotePlatformApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get remotePlatformApple;

  /// No description provided for @remotePlatformSocialEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Allow email access and try again. With Apple, either sharing or hiding your email works.'**
  String get remotePlatformSocialEmailRequired;

  /// No description provided for @remotePlatformSocialFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in did not complete. Please try again.'**
  String get remotePlatformSocialFailed;

  /// No description provided for @remotePlatformSocialUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This sign-in method is not available yet.'**
  String get remotePlatformSocialUnavailable;

  /// No description provided for @remotePlatformLogout.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get remotePlatformLogout;

  /// No description provided for @remotePlatformRestore.
  ///
  /// In en, this message translates to:
  /// **'Use platform default'**
  String get remotePlatformRestore;

  /// No description provided for @remotePlatformActive.
  ///
  /// In en, this message translates to:
  /// **'Using platform configuration'**
  String get remotePlatformActive;

  /// No description provided for @remoteCustomActive.
  ///
  /// In en, this message translates to:
  /// **'Using custom configuration'**
  String get remoteCustomActive;

  /// No description provided for @remotePlatformEmail.
  ///
  /// In en, this message translates to:
  /// **'Account email'**
  String get remotePlatformEmail;

  /// No description provided for @remotePlatformAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Chosen automatically by your Connector'**
  String get remotePlatformAutomatic;

  /// No description provided for @remotePlatformNode.
  ///
  /// In en, this message translates to:
  /// **'Relay node'**
  String get remotePlatformNode;

  /// No description provided for @remotePlatformEmpty.
  ///
  /// In en, this message translates to:
  /// **'No Relay nodes are ready. Refresh after an administrator enables one.'**
  String get remotePlatformEmpty;

  /// No description provided for @remotePlatformNoServices.
  ///
  /// In en, this message translates to:
  /// **'This device doesn’t have access to any services yet.'**
  String get remotePlatformNoServices;

  /// No description provided for @remotePlatformExpired.
  ///
  /// In en, this message translates to:
  /// **'Refresh to get the latest platform settings. The last settings are still in use.'**
  String get remotePlatformExpired;

  /// No description provided for @remotePlatformRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Platform request failed: {code}'**
  String remotePlatformRequestFailed(String code);

  /// No description provided for @remotePlatformNodeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Waiting for your Connector to report its Relay node'**
  String get remotePlatformNodeUnavailable;

  /// No description provided for @remoteNodeTest.
  ///
  /// In en, this message translates to:
  /// **'Test nodes'**
  String get remoteNodeTest;

  /// No description provided for @remoteNodeTestHint.
  ///
  /// In en, this message translates to:
  /// **'Checks this device’s TCP/TLS connection to Relay nodes. Check home services separately. The app uses the node your Connector picks.'**
  String get remoteNodeTestHint;

  /// No description provided for @remoteNodeUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Unreachable'**
  String get remoteNodeUnreachable;

  /// No description provided for @remoteNodeLatency.
  ///
  /// In en, this message translates to:
  /// **'{ms} ms'**
  String remoteNodeLatency(int ms);

  /// No description provided for @remotePlatformNotLoaded.
  ///
  /// In en, this message translates to:
  /// **'Can’t load platform settings. Refresh to try again.'**
  String get remotePlatformNotLoaded;

  /// No description provided for @remotePlatformRegister.
  ///
  /// In en, this message translates to:
  /// **'Register platform account'**
  String get remotePlatformRegister;

  /// No description provided for @remotePlatformRegisterHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email. We’ll send a 6-digit code to finish signing up.'**
  String get remotePlatformRegisterHint;

  /// No description provided for @remotePlatformSendRegistration.
  ///
  /// In en, this message translates to:
  /// **'Send verification code'**
  String get remotePlatformSendRegistration;

  /// No description provided for @remotePlatformRegistrationSent.
  ///
  /// In en, this message translates to:
  /// **'If this email can be registered, a verification code has been sent. Check your inbox and spam folder.'**
  String get remotePlatformRegistrationSent;

  /// No description provided for @remotePlatformCodeSentTo.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code sent to {email} and set a password. The code expires in 30 minutes.'**
  String remotePlatformCodeSentTo(String email);

  /// No description provided for @remotePlatformCode.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get remotePlatformCode;

  /// No description provided for @remotePlatformNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Password (at least 12 characters)'**
  String get remotePlatformNewPassword;

  /// No description provided for @remotePlatformConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get remotePlatformConfirmPassword;

  /// No description provided for @remotePlatformCompleteRegistration.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get remotePlatformCompleteRegistration;

  /// No description provided for @remotePlatformResendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get remotePlatformResendCode;

  /// No description provided for @remotePlatformResendCodeIn.
  ///
  /// In en, this message translates to:
  /// **'Resend in {seconds}s'**
  String remotePlatformResendCodeIn(int seconds);

  /// No description provided for @remotePlatformChangeEmail.
  ///
  /// In en, this message translates to:
  /// **'Change email'**
  String get remotePlatformChangeEmail;

  /// No description provided for @remotePlatformInvalidCode.
  ///
  /// In en, this message translates to:
  /// **'The verification code is incorrect.'**
  String get remotePlatformInvalidCode;

  /// No description provided for @remotePlatformCodeExpired.
  ///
  /// In en, this message translates to:
  /// **'This code has expired or had too many wrong attempts. Send a new code.'**
  String get remotePlatformCodeExpired;

  /// No description provided for @remotePlatformPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 12 characters.'**
  String get remotePlatformPasswordTooShort;

  /// No description provided for @remotePlatformPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get remotePlatformPasswordMismatch;

  /// No description provided for @remotePlatformRegistered.
  ///
  /// In en, this message translates to:
  /// **'Account created. Sign in with your new password.'**
  String get remotePlatformRegistered;

  /// No description provided for @remotePlatformInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get remotePlatformInvalidEmail;

  /// No description provided for @remotePlatformRegistrationFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not complete registration. Please try again.'**
  String get remotePlatformRegistrationFailed;

  /// No description provided for @remoteTabCloud.
  ///
  /// In en, this message translates to:
  /// **'Cloud'**
  String get remoteTabCloud;

  /// No description provided for @remoteTabLocal.
  ///
  /// In en, this message translates to:
  /// **'Local import'**
  String get remoteTabLocal;

  /// No description provided for @remoteModeActive.
  ///
  /// In en, this message translates to:
  /// **'In use'**
  String get remoteModeActive;

  /// No description provided for @remoteModeInactive.
  ///
  /// In en, this message translates to:
  /// **'Not in use'**
  String get remoteModeInactive;

  /// No description provided for @remoteCloudInactiveHint.
  ///
  /// In en, this message translates to:
  /// **'Remote access is using the local import. Enable cloud settings to switch over.'**
  String get remoteCloudInactiveHint;

  /// No description provided for @remoteLocalInactiveHint.
  ///
  /// In en, this message translates to:
  /// **'Remote access is using cloud settings. Enable the local import to switch over.'**
  String get remoteLocalInactiveHint;

  /// No description provided for @remoteLocalEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Import settings from Relay to use them for remote access right away.'**
  String get remoteLocalEmptyHint;

  /// No description provided for @remoteEnableCloud.
  ///
  /// In en, this message translates to:
  /// **'Enable cloud configuration'**
  String get remoteEnableCloud;

  /// No description provided for @remoteEnableLocal.
  ///
  /// In en, this message translates to:
  /// **'Enable local import'**
  String get remoteEnableLocal;

  /// No description provided for @remoteEnableCloudConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Switch to the cloud configuration?'**
  String get remoteEnableCloudConfirmTitle;

  /// No description provided for @remoteEnableCloudConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'The local settings stay on this device. You can switch back anytime.'**
  String get remoteEnableCloudConfirmMessage;

  /// No description provided for @remoteEnableLocalConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Switch to the local import?'**
  String get remoteEnableLocalConfirmTitle;

  /// No description provided for @remoteEnableLocalConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Your cloud account stays signed in. You can switch back anytime.'**
  String get remoteEnableLocalConfirmMessage;

  /// No description provided for @remoteImportReplaceCloudTitle.
  ///
  /// In en, this message translates to:
  /// **'Import and switch to it?'**
  String get remoteImportReplaceCloudTitle;

  /// No description provided for @remoteImportReplaceCloudMessage.
  ///
  /// In en, this message translates to:
  /// **'Remote access switches to the imported settings right away. Switch back on the Cloud tab.'**
  String get remoteImportReplaceCloudMessage;

  /// No description provided for @remoteClearActiveMessage.
  ///
  /// In en, this message translates to:
  /// **'Removes the local import and its credentials from this device. Remote access switches to the cloud configuration.'**
  String get remoteClearActiveMessage;

  /// No description provided for @remoteSwitched.
  ///
  /// In en, this message translates to:
  /// **'Switched.'**
  String get remoteSwitched;

  /// No description provided for @remoteSwitch.
  ///
  /// In en, this message translates to:
  /// **'Switch'**
  String get remoteSwitch;

  /// No description provided for @tmdbCloudHint.
  ///
  /// In en, this message translates to:
  /// **'OpenPlayX looks up TMDB for you without an API key. Only titles, years, IDs, and language are sent.'**
  String get tmdbCloudHint;

  /// No description provided for @tmdbLocalHint.
  ///
  /// In en, this message translates to:
  /// **'Connect directly to TMDB using your own API key. The key stays on this device.'**
  String get tmdbLocalHint;

  /// No description provided for @voiceCloudHint.
  ///
  /// In en, this message translates to:
  /// **'Audio is sent through OpenPlayX to OpenAI for transcription. No API key needed.'**
  String get voiceCloudHint;

  /// No description provided for @voiceConnectionOk.
  ///
  /// In en, this message translates to:
  /// **'Connected. The transcription service accepted the test audio.'**
  String get voiceConnectionOk;

  /// No description provided for @voiceConnectionTimeout.
  ///
  /// In en, this message translates to:
  /// **'The connection test timed out. Check the endpoint and network, then try again.'**
  String get voiceConnectionTimeout;

  /// No description provided for @voiceConnectionTestHint.
  ///
  /// In en, this message translates to:
  /// **'Sends one second of silence. Does not use the microphone or save changes.'**
  String get voiceConnectionTestHint;

  /// No description provided for @llmModelSettings.
  ///
  /// In en, this message translates to:
  /// **'Chat Model (LLM)'**
  String get llmModelSettings;

  /// No description provided for @whisperModelSettings.
  ///
  /// In en, this message translates to:
  /// **'Whisper Model'**
  String get whisperModelSettings;

  /// No description provided for @assistantAdvancedSettings.
  ///
  /// In en, this message translates to:
  /// **'Advanced settings'**
  String get assistantAdvancedSettings;

  /// No description provided for @settingsPlayer.
  ///
  /// In en, this message translates to:
  /// **'Player'**
  String get settingsPlayer;

  /// No description provided for @settingsSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Subtitles'**
  String get settingsSubtitles;

  /// No description provided for @connectorSources.
  ///
  /// In en, this message translates to:
  /// **'From Connector'**
  String get connectorSources;

  /// No description provided for @connectorSourceDiscovered.
  ///
  /// In en, this message translates to:
  /// **'Discovered automatically. Sign in to choose a folder.'**
  String get connectorSourceDiscovered;

  /// No description provided for @connectorSourceLogin.
  ///
  /// In en, this message translates to:
  /// **'Sign in and connect'**
  String get connectorSourceLogin;

  /// No description provided for @connectorSourceSetup.
  ///
  /// In en, this message translates to:
  /// **'Connect service'**
  String get connectorSourceSetup;

  /// No description provided for @connectorSourceManaged.
  ///
  /// In en, this message translates to:
  /// **'Service settings are managed by Connector. Login and folders stay on this device.'**
  String get connectorSourceManaged;

  /// No description provided for @connectorSourceHide.
  ///
  /// In en, this message translates to:
  /// **'Hide on this device'**
  String get connectorSourceHide;

  /// No description provided for @connectorSourceHideHelp.
  ///
  /// In en, this message translates to:
  /// **'This hides the source from this list. Login and folders are kept, and existing home content remains available. Disable the connection to stop using it.'**
  String get connectorSourceHideHelp;

  /// No description provided for @connectorSourcesHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden sources'**
  String get connectorSourcesHidden;

  /// No description provided for @connectorSourceRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get connectorSourceRestore;

  /// No description provided for @connectorSourceNoneHidden.
  ///
  /// In en, this message translates to:
  /// **'No hidden sources'**
  String get connectorSourceNoneHidden;

  /// No description provided for @connectorSourceDisabled.
  ///
  /// In en, this message translates to:
  /// **'Service disabled'**
  String get connectorSourceDisabled;

  /// No description provided for @connectorSourceRemoved.
  ///
  /// In en, this message translates to:
  /// **'Service removed'**
  String get connectorSourceRemoved;

  /// No description provided for @connectorSourceSync.
  ///
  /// In en, this message translates to:
  /// **'Sync sources'**
  String get connectorSourceSync;

  /// No description provided for @connectorSourceSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not sync. Your last successful source list is retained.'**
  String get connectorSourceSyncFailed;

  /// No description provided for @connectorSourceConnectionSettings.
  ///
  /// In en, this message translates to:
  /// **'Connection settings'**
  String get connectorSourceConnectionSettings;

  /// No description provided for @connectorSourceLoginHelp.
  ///
  /// In en, this message translates to:
  /// **'Use the media server account. Leave both fields empty for guest access when supported.'**
  String get connectorSourceLoginHelp;

  /// No description provided for @connectorSourceRemoteOnlyHelp.
  ///
  /// In en, this message translates to:
  /// **'This service is reached over remote access and does not switch to the local network.'**
  String get connectorSourceRemoteOnlyHelp;

  /// No description provided for @connectorSourcePending.
  ///
  /// In en, this message translates to:
  /// **'Not connected yet'**
  String get connectorSourcePending;

  /// No description provided for @connectorSourceLan.
  ///
  /// In en, this message translates to:
  /// **'LAN connection'**
  String get connectorSourceLan;

  /// No description provided for @connectorSourceRemote.
  ///
  /// In en, this message translates to:
  /// **'Remote connection'**
  String get connectorSourceRemote;

  /// No description provided for @connectorSourceLoginDiscover.
  ///
  /// In en, this message translates to:
  /// **'Sign in to discover sources'**
  String get connectorSourceLoginDiscover;

  /// No description provided for @connectorSourceDetails.
  ///
  /// In en, this message translates to:
  /// **'Service details'**
  String get connectorSourceDetails;

  /// No description provided for @connectorSourceAccount.
  ///
  /// In en, this message translates to:
  /// **'Account verification required'**
  String get connectorSourceAccount;

  /// No description provided for @connectorSourceProtocolChanged.
  ///
  /// In en, this message translates to:
  /// **'Service type changed. Set up the connection again.'**
  String get connectorSourceProtocolChanged;

  /// No description provided for @connectorSourceNotReady.
  ///
  /// In en, this message translates to:
  /// **'The Connector hasn’t reported a route yet.'**
  String get connectorSourceNotReady;

  /// No description provided for @connectorSourceClearLocal.
  ///
  /// In en, this message translates to:
  /// **'Clear device configuration'**
  String get connectorSourceClearLocal;

  /// No description provided for @connectorSourceClearLocalHelp.
  ///
  /// In en, this message translates to:
  /// **'Clear this device’s sign-in and folders, and hide the source. The Connector still shares the service. Restore the source to set it up again.'**
  String get connectorSourceClearLocalHelp;

  /// No description provided for @asrPlatform.
  ///
  /// In en, this message translates to:
  /// **'Built-in cloud recognition'**
  String get asrPlatform;

  /// No description provided for @asrPlatformHint.
  ///
  /// In en, this message translates to:
  /// **'No setup needed. Audio is uploaded to the cloud.'**
  String get asrPlatformHint;

  /// No description provided for @asrLocal.
  ///
  /// In en, this message translates to:
  /// **'On-device model'**
  String get asrLocal;

  /// No description provided for @asrLocalHint.
  ///
  /// In en, this message translates to:
  /// **'Download a model first. Audio stays on this device.'**
  String get asrLocalHint;

  /// No description provided for @asrCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom API'**
  String get asrCustom;

  /// No description provided for @asrCustomHint.
  ///
  /// In en, this message translates to:
  /// **'Connect your own speech recognition service using an OpenAI-compatible API.'**
  String get asrCustomHint;

  /// No description provided for @asrProtocol.
  ///
  /// In en, this message translates to:
  /// **'API protocol'**
  String get asrProtocol;

  /// No description provided for @asrGenerateWhole.
  ///
  /// In en, this message translates to:
  /// **'Generate full subtitles'**
  String get asrGenerateWhole;

  /// No description provided for @asrChunkProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} segments done. Retry to continue.'**
  String asrChunkProgress(String done, String total);

  /// No description provided for @asrBusyRetry.
  ///
  /// In en, this message translates to:
  /// **'The service is busy. Retry to pick up where it stopped.'**
  String get asrBusyRetry;

  /// No description provided for @asrPlatformUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Online recognition limit reached. Retry later or switch services.'**
  String get asrPlatformUnavailable;

  /// No description provided for @plPictureInPicture.
  ///
  /// In en, this message translates to:
  /// **'Picture in picture'**
  String get plPictureInPicture;

  /// No description provided for @plExitPictureInPicture.
  ///
  /// In en, this message translates to:
  /// **'Exit picture in picture'**
  String get plExitPictureInPicture;

  /// No description provided for @plPictureInPictureFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t start picture in picture. Try again.'**
  String get plPictureInPictureFailed;

  /// No description provided for @alignTitle.
  ///
  /// In en, this message translates to:
  /// **'Subtitle alignment'**
  String get alignTitle;

  /// No description provided for @alignAuto.
  ///
  /// In en, this message translates to:
  /// **'Reference alignment'**
  String get alignAuto;

  /// No description provided for @alignManual.
  ///
  /// In en, this message translates to:
  /// **'Manual offset'**
  String get alignManual;

  /// No description provided for @alignHistory.
  ///
  /// In en, this message translates to:
  /// **'Alignment history'**
  String get alignHistory;

  /// No description provided for @alignIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose an SRT that already matches this video and uses the same dialogue language. Alignment runs on this device.'**
  String get alignIntro;

  /// No description provided for @alignSource.
  ///
  /// In en, this message translates to:
  /// **'Current subtitle'**
  String get alignSource;

  /// No description provided for @alignReference.
  ///
  /// In en, this message translates to:
  /// **'Choose reference SRT'**
  String get alignReference;

  /// No description provided for @alignStart.
  ///
  /// In en, this message translates to:
  /// **'Start alignment'**
  String get alignStart;

  /// No description provided for @alignReading.
  ///
  /// In en, this message translates to:
  /// **'Reading subtitle files…'**
  String get alignReading;

  /// No description provided for @alignMatching.
  ///
  /// In en, this message translates to:
  /// **'Matching dialogue and checking timing…'**
  String get alignMatching;

  /// No description provided for @alignResult.
  ///
  /// In en, this message translates to:
  /// **'Alignment ready to preview'**
  String get alignResult;

  /// No description provided for @alignReview.
  ///
  /// In en, this message translates to:
  /// **'Alignment needs a check'**
  String get alignReview;

  /// No description provided for @alignReviewHelp.
  ///
  /// In en, this message translates to:
  /// **'Subtitles unchanged. Check the reference version and language, or adjust the delay manually.'**
  String get alignReviewHelp;

  /// No description provided for @alignApply.
  ///
  /// In en, this message translates to:
  /// **'Use aligned copy'**
  String get alignApply;

  /// No description provided for @alignPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview in player'**
  String get alignPreview;

  /// No description provided for @alignOriginal.
  ///
  /// In en, this message translates to:
  /// **'Return to original'**
  String get alignOriginal;

  /// No description provided for @alignApplied.
  ///
  /// In en, this message translates to:
  /// **'Aligned subtitle applied'**
  String get alignApplied;

  /// No description provided for @alignPreviewing.
  ///
  /// In en, this message translates to:
  /// **'Previewing aligned subtitle'**
  String get alignPreviewing;

  /// No description provided for @alignRetained.
  ///
  /// In en, this message translates to:
  /// **'You can switch back to the original subtitles.'**
  String get alignRetained;

  /// No description provided for @alignCoverage.
  ///
  /// In en, this message translates to:
  /// **'Matched dialogue'**
  String get alignCoverage;

  /// No description provided for @alignError.
  ///
  /// In en, this message translates to:
  /// **'Held-out anchor error P95'**
  String get alignError;

  /// No description provided for @alignScale.
  ///
  /// In en, this message translates to:
  /// **'Timeline scale'**
  String get alignScale;

  /// No description provided for @alignOffset.
  ///
  /// In en, this message translates to:
  /// **'Timeline offset'**
  String get alignOffset;

  /// No description provided for @alignInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid cues after alignment'**
  String get alignInvalid;

  /// No description provided for @alignEvidence.
  ///
  /// In en, this message translates to:
  /// **'Metrics measure agreement with the reference, not a probability of correctness. Only fixed and linear corrections are supported.'**
  String get alignEvidence;

  /// No description provided for @alignChooseFiles.
  ///
  /// In en, this message translates to:
  /// **'Select a local SRT subtitle and a different reference SRT first.'**
  String get alignChooseFiles;

  /// No description provided for @alignInsufficient.
  ///
  /// In en, this message translates to:
  /// **'Too few distinct lines match. Try a reference in the same language and version.'**
  String get alignInsufficient;

  /// No description provided for @alignReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read or process these subtitles. Use valid UTF-8 SRT files up to 4 MB and 12,000 cues.'**
  String get alignReadFailed;

  /// No description provided for @alignApplyFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t switch subtitles. Check the selected track and retry.'**
  String get alignApplyFailed;

  /// No description provided for @alignSourceChanged.
  ///
  /// In en, this message translates to:
  /// **'The selected subtitle changed. Restore it or run alignment again.'**
  String get alignSourceChanged;

  /// No description provided for @alignDelayHelp.
  ///
  /// In en, this message translates to:
  /// **'Positive values show subtitles later. Negative values show them earlier. The file stays unchanged.'**
  String get alignDelayHelp;

  /// No description provided for @alignHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No alignment has been applied in this playback session.'**
  String get alignHistoryEmpty;

  /// No description provided for @alignHistorySession.
  ///
  /// In en, this message translates to:
  /// **'History is for this playback session. Generated copies are retained in application storage.'**
  String get alignHistorySession;

  /// No description provided for @alignCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse and continue watching'**
  String get alignCollapse;

  /// No description provided for @alignPreviewAnchor.
  ///
  /// In en, this message translates to:
  /// **'Jump to a timing check'**
  String get alignPreviewAnchor;

  /// No description provided for @alignReset.
  ///
  /// In en, this message translates to:
  /// **'Reset delay'**
  String get alignReset;

  /// No description provided for @alignReferenceSaved.
  ///
  /// In en, this message translates to:
  /// **'Use saved speech-recognition subtitle'**
  String get alignReferenceSaved;

  /// No description provided for @alignTvNoReference.
  ///
  /// In en, this message translates to:
  /// **'No reference subtitle yet. Get a matching SRT from Online subtitles first, or use Manual offset.'**
  String get alignTvNoReference;

  /// No description provided for @alignNoSource.
  ///
  /// In en, this message translates to:
  /// **'Choose an external or saved SRT subtitle to align. Embedded and image subtitles are not supported here.'**
  String get alignNoSource;

  /// No description provided for @webPlaybackTitle.
  ///
  /// In en, this message translates to:
  /// **'Web playback'**
  String get webPlaybackTitle;

  /// No description provided for @webPlaybackDescription.
  ///
  /// In en, this message translates to:
  /// **'Watch shared media in a browser on the same local network.'**
  String get webPlaybackDescription;

  /// No description provided for @webPlaybackEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enable Web playback'**
  String get webPlaybackEnabled;

  /// No description provided for @webPlaybackInterface.
  ///
  /// In en, this message translates to:
  /// **'Network interface'**
  String get webPlaybackInterface;

  /// No description provided for @webPlaybackNoNetwork.
  ///
  /// In en, this message translates to:
  /// **'No local IPv4 address found. Connect to your local network and retry.'**
  String get webPlaybackNoNetwork;

  /// No description provided for @webPlaybackAddress.
  ///
  /// In en, this message translates to:
  /// **'Browser address'**
  String get webPlaybackAddress;

  /// No description provided for @webPlaybackPreview.
  ///
  /// In en, this message translates to:
  /// **'Open browser'**
  String get webPlaybackPreview;

  /// No description provided for @webPlaybackPairing.
  ///
  /// In en, this message translates to:
  /// **'Connect a device'**
  String get webPlaybackPairing;

  /// No description provided for @webPlaybackCode.
  ///
  /// In en, this message translates to:
  /// **'Pairing code'**
  String get webPlaybackCode;

  /// No description provided for @webPlaybackCodeHelp.
  ///
  /// In en, this message translates to:
  /// **'Open the address above on another device and enter this code. It lasts 5 minutes.'**
  String get webPlaybackCodeHelp;

  /// No description provided for @webPlaybackRefreshCode.
  ///
  /// In en, this message translates to:
  /// **'New pairing code'**
  String get webPlaybackRefreshCode;

  /// No description provided for @webPlaybackExpired.
  ///
  /// In en, this message translates to:
  /// **'Code expired. Get a new pairing code.'**
  String get webPlaybackExpired;

  /// No description provided for @webPlaybackShare.
  ///
  /// In en, this message translates to:
  /// **'Shared folders'**
  String get webPlaybackShare;

  /// No description provided for @webPlaybackShareHelp.
  ///
  /// In en, this message translates to:
  /// **'Only selected, enabled folders are shared. Unsharing stops playback.'**
  String get webPlaybackShareHelp;

  /// No description provided for @webPlaybackNoScopes.
  ///
  /// In en, this message translates to:
  /// **'Add a folder to your library and scan it before sharing.'**
  String get webPlaybackNoScopes;

  /// No description provided for @webPlaybackSessions.
  ///
  /// In en, this message translates to:
  /// **'Now watching'**
  String get webPlaybackSessions;

  /// No description provided for @webPlaybackNoSessions.
  ///
  /// In en, this message translates to:
  /// **'No devices are currently watching.'**
  String get webPlaybackNoSessions;

  /// No description provided for @webPlaybackEndSession.
  ///
  /// In en, this message translates to:
  /// **'End remote playback'**
  String get webPlaybackEndSession;

  /// No description provided for @webPlaybackDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct Play · Original quality'**
  String get webPlaybackDirect;

  /// No description provided for @webPlaybackKeepOpen.
  ///
  /// In en, this message translates to:
  /// **'Keep the app open. Supported formats vary by browser.'**
  String get webPlaybackKeepOpen;

  /// No description provided for @webPlaybackHttpNotice.
  ///
  /// In en, this message translates to:
  /// **'Use on a trusted local network. HTTP traffic is not encrypted. Stopping the service disconnects all devices.'**
  String get webPlaybackHttpNotice;

  /// No description provided for @webPlaybackFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t update Web playback. Check the network and make sure port 8090 is free.'**
  String get webPlaybackFailed;

  /// No description provided for @webPlaybackCopied.
  ///
  /// In en, this message translates to:
  /// **'Address copied'**
  String get webPlaybackCopied;

  /// No description provided for @webPlaybackStopped.
  ///
  /// In en, this message translates to:
  /// **'Service is off'**
  String get webPlaybackStopped;

  /// No description provided for @tvViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get tvViewDetails;

  /// No description provided for @tvSeekHint.
  ///
  /// In en, this message translates to:
  /// **'Left / right to preview · Confirm to seek · Back to cancel'**
  String get tvSeekHint;

  /// No description provided for @tvPreciseHint.
  ///
  /// In en, this message translates to:
  /// **'Up for precise'**
  String get tvPreciseHint;

  /// No description provided for @syncTitle.
  ///
  /// In en, this message translates to:
  /// **'Shared space'**
  String get syncTitle;

  /// No description provided for @syncDescription.
  ///
  /// In en, this message translates to:
  /// **'Share preferences, resource identities and watch history. Device credentials and permissions stay local.'**
  String get syncDescription;

  /// No description provided for @syncEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable space sync'**
  String get syncEnable;

  /// No description provided for @syncDisable.
  ///
  /// In en, this message translates to:
  /// **'Pause sync'**
  String get syncDisable;

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNow;

  /// No description provided for @syncEnabled.
  ///
  /// In en, this message translates to:
  /// **'Space sync enabled'**
  String get syncEnabled;

  /// No description provided for @syncDisabled.
  ///
  /// In en, this message translates to:
  /// **'Space sync not enabled'**
  String get syncDisabled;

  /// No description provided for @syncCoverageTitle.
  ///
  /// In en, this message translates to:
  /// **'What syncs'**
  String get syncCoverageTitle;

  /// No description provided for @syncCoverageEntry.
  ///
  /// In en, this message translates to:
  /// **'What syncs'**
  String get syncCoverageEntry;

  /// No description provided for @syncCoverageEntryHint.
  ///
  /// In en, this message translates to:
  /// **'See, by source type, whether connections, passwords, media catalogs and watch history sync.'**
  String get syncCoverageEntryHint;

  /// No description provided for @syncCoverageIntro.
  ///
  /// In en, this message translates to:
  /// **'Once syncing starts, the space handles this device\'s media sources as shown below. Devices that join the space get these sources automatically.'**
  String get syncCoverageIntro;

  /// No description provided for @syncCoverageSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get syncCoverageSource;

  /// No description provided for @syncCoverageConnection.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get syncCoverageConnection;

  /// No description provided for @syncCoverageSecret.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get syncCoverageSecret;

  /// No description provided for @syncCoverageLibrary.
  ///
  /// In en, this message translates to:
  /// **'Media & history'**
  String get syncCoverageLibrary;

  /// No description provided for @syncCoverageNetwork.
  ///
  /// In en, this message translates to:
  /// **'SMB, WebDAV, FTP, SFTP, S3'**
  String get syncCoverageNetwork;

  /// No description provided for @syncCoverageMediaServers.
  ///
  /// In en, this message translates to:
  /// **'Jellyfin, Emby, Plex'**
  String get syncCoverageMediaServers;

  /// No description provided for @syncCoverageCloudDrives.
  ///
  /// In en, this message translates to:
  /// **'OneDrive, Dropbox, Google Drive'**
  String get syncCoverageCloudDrives;

  /// No description provided for @syncCoverageLocal.
  ///
  /// In en, this message translates to:
  /// **'Local folders, DLNA'**
  String get syncCoverageLocal;

  /// No description provided for @syncCoverageAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get syncCoverageAuto;

  /// No description provided for @syncCoverageEncrypted.
  ///
  /// In en, this message translates to:
  /// **'Encrypted'**
  String get syncCoverageEncrypted;

  /// No description provided for @syncCoverageSynced.
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get syncCoverageSynced;

  /// No description provided for @syncCoverageAccountFolder.
  ///
  /// In en, this message translates to:
  /// **'Account & folder'**
  String get syncCoverageAccountFolder;

  /// No description provided for @syncCoverageSignInEach.
  ///
  /// In en, this message translates to:
  /// **'Sign in on each'**
  String get syncCoverageSignInEach;

  /// No description provided for @syncCoverageStaysLocal.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get syncCoverageStaysLocal;

  /// No description provided for @syncCoverageNotSynced.
  ///
  /// In en, this message translates to:
  /// **'Not synced'**
  String get syncCoverageNotSynced;

  /// No description provided for @syncCoverageNoteSecrets.
  ///
  /// In en, this message translates to:
  /// **'Passwords and media server tokens sync encrypted with the space key; the server never sees them. Cloud drive sign-ins rotate, so each device signs in to the same account itself.'**
  String get syncCoverageNoteSecrets;

  /// No description provided for @syncCoverageNoteWebdav.
  ///
  /// In en, this message translates to:
  /// **'WebDAV includes Jianguoyun and 123 Cloud Drive.'**
  String get syncCoverageNoteWebdav;

  /// No description provided for @syncCoverageNoteHistory.
  ///
  /// In en, this message translates to:
  /// **'Existing local watch history is not imported automatically.'**
  String get syncCoverageNoteHistory;

  /// No description provided for @syncCoverageNoteJoin.
  ///
  /// In en, this message translates to:
  /// **'When joining an existing space, this device\'s existing sources stay out of it and come back if you leave.'**
  String get syncCoverageNoteJoin;

  /// No description provided for @syncCoverageNoteDelete.
  ///
  /// In en, this message translates to:
  /// **'Deleting a synced connection on one device only removes it from that device.'**
  String get syncCoverageNoteDelete;

  /// No description provided for @syncCoverageAccept.
  ///
  /// In en, this message translates to:
  /// **'Agree and continue'**
  String get syncCoverageAccept;

  /// No description provided for @syncCatalogProgress.
  ///
  /// In en, this message translates to:
  /// **'Uploading media catalog: {done} / {total}'**
  String syncCatalogProgress(int done, int total);

  /// No description provided for @syncFailure.
  ///
  /// In en, this message translates to:
  /// **'Sync could not finish ({code}). Cached data is retained.'**
  String syncFailure(String code);

  /// No description provided for @syncMemberPaused.
  ///
  /// In en, this message translates to:
  /// **'The Space\'s plan has expired or changed, so sync is paused for you. Contact the Space admin.'**
  String get syncMemberPaused;

  /// No description provided for @syncSources.
  ///
  /// In en, this message translates to:
  /// **'Shared sources'**
  String get syncSources;

  /// No description provided for @syncResources.
  ///
  /// In en, this message translates to:
  /// **'Resources and watch history'**
  String get syncResources;

  /// No description provided for @syncHistory.
  ///
  /// In en, this message translates to:
  /// **'Watch history'**
  String get syncHistory;

  /// No description provided for @syncHistoryNotSynced.
  ///
  /// In en, this message translates to:
  /// **'This media is not synced yet, so its shared watch history is unavailable. Check its source and sync status in Settings.'**
  String get syncHistoryNotSynced;

  /// No description provided for @syncHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No watch history yet.'**
  String get syncHistoryEmpty;

  /// No description provided for @syncRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore this point'**
  String get syncRestore;

  /// No description provided for @syncRestoreConfirm.
  ///
  /// In en, this message translates to:
  /// **'Save the current point to history and start a new session at the selected point?'**
  String get syncRestoreConfirm;

  /// No description provided for @syncConflict.
  ///
  /// In en, this message translates to:
  /// **'Another device changed this data'**
  String get syncConflict;

  /// No description provided for @syncConflictDescription.
  ///
  /// In en, this message translates to:
  /// **'Your proposal is retained. Review the latest state before choosing which change to keep.'**
  String get syncConflictDescription;

  /// No description provided for @syncKeepMine.
  ///
  /// In en, this message translates to:
  /// **'Keep my change'**
  String get syncKeepMine;

  /// No description provided for @syncKeepCloud.
  ///
  /// In en, this message translates to:
  /// **'Use cloud state'**
  String get syncKeepCloud;

  /// No description provided for @syncCandidates.
  ///
  /// In en, this message translates to:
  /// **'Offline resume candidates'**
  String get syncCandidates;

  /// No description provided for @syncEmpty.
  ///
  /// In en, this message translates to:
  /// **'No shared records yet.'**
  String get syncEmpty;

  /// No description provided for @syncOnlyEpisode.
  ///
  /// In en, this message translates to:
  /// **'Subtitle choice: this episode or item only'**
  String get syncOnlyEpisode;

  /// No description provided for @syncWholeSeries.
  ///
  /// In en, this message translates to:
  /// **'Subtitle choice: whole series'**
  String get syncWholeSeries;

  /// No description provided for @syncReplace.
  ///
  /// In en, this message translates to:
  /// **'Confirm content replacement'**
  String get syncReplace;

  /// No description provided for @syncReplaceConfirm.
  ///
  /// In en, this message translates to:
  /// **'Register a new resource identity for this content? Its old watch history will remain with the original resource.'**
  String get syncReplaceConfirm;

  /// No description provided for @syncLegacyDatabase.
  ///
  /// In en, this message translates to:
  /// **'This older library requires an explicit migration. Its data has been preserved; back it up before conversion.'**
  String get syncLegacyDatabase;

  /// No description provided for @syncPublicTemplate.
  ///
  /// In en, this message translates to:
  /// **'Shared source template and scan rules'**
  String get syncPublicTemplate;

  /// No description provided for @syncScanRoots.
  ///
  /// In en, this message translates to:
  /// **'Relative scan roots (one per line)'**
  String get syncScanRoots;

  /// No description provided for @syncScanExclusions.
  ///
  /// In en, this message translates to:
  /// **'Relative exclusions (one per line)'**
  String get syncScanExclusions;

  /// No description provided for @syncMediaOverrides.
  ///
  /// In en, this message translates to:
  /// **'Shared artwork and metadata'**
  String get syncMediaOverrides;

  /// No description provided for @syncHidden.
  ///
  /// In en, this message translates to:
  /// **'Hide in this account'**
  String get syncHidden;

  /// No description provided for @syncTitleOverride.
  ///
  /// In en, this message translates to:
  /// **'Display title'**
  String get syncTitleOverride;

  /// No description provided for @syncOverviewOverride.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get syncOverviewOverride;

  /// No description provided for @syncArtworkKey.
  ///
  /// In en, this message translates to:
  /// **'TMDB poster path (optional)'**
  String get syncArtworkKey;

  /// No description provided for @syncDiscardCandidate.
  ///
  /// In en, this message translates to:
  /// **'Keep cloud point and retain history'**
  String get syncDiscardCandidate;

  /// No description provided for @syncStateWatched.
  ///
  /// In en, this message translates to:
  /// **'Mark watched'**
  String get syncStateWatched;

  /// No description provided for @syncStateUnwatched.
  ///
  /// In en, this message translates to:
  /// **'Mark unwatched'**
  String get syncStateUnwatched;

  /// No description provided for @syncStateClear.
  ///
  /// In en, this message translates to:
  /// **'Clear current progress'**
  String get syncStateClear;

  /// No description provided for @syncDevice.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get syncDevice;

  /// No description provided for @syncEvent.
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get syncEvent;

  /// No description provided for @syncCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current resume point'**
  String get syncCurrent;

  /// No description provided for @syncRuleSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Shared subtitle rule was not saved; this playback selection remains local.'**
  String get syncRuleSaveFailed;

  /// No description provided for @syncRevoke.
  ///
  /// In en, this message translates to:
  /// **'Revoke sync access'**
  String get syncRevoke;

  /// No description provided for @syncRevokeConfirm.
  ///
  /// In en, this message translates to:
  /// **'Revoke sync access for this device? Its cached data stays local. Account sign-in and Relay access are independent.'**
  String get syncRevokeConfirm;

  /// No description provided for @syncReactivate.
  ///
  /// In en, this message translates to:
  /// **'Sign in again to restore this device'**
  String get syncReactivate;

  /// No description provided for @syncDevices.
  ///
  /// In en, this message translates to:
  /// **'Sync devices'**
  String get syncDevices;

  /// No description provided for @syncThisDevice.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get syncThisDevice;

  /// No description provided for @syncSpaceTitle.
  ///
  /// In en, this message translates to:
  /// **'Shared space'**
  String get syncSpaceTitle;

  /// No description provided for @syncSpaceDescription.
  ///
  /// In en, this message translates to:
  /// **'Share your media and watch history across devices.'**
  String get syncSpaceDescription;

  /// No description provided for @syncSpaceCreating.
  ///
  /// In en, this message translates to:
  /// **'Creating your Space…'**
  String get syncSpaceCreating;

  /// No description provided for @syncSpacePreparingDevice.
  ///
  /// In en, this message translates to:
  /// **'Preparing this device for sync and remote access…'**
  String get syncSpacePreparingDevice;

  /// No description provided for @syncSpaceCreate.
  ///
  /// In en, this message translates to:
  /// **'Create a shared space'**
  String get syncSpaceCreate;

  /// No description provided for @syncSpaceJoin.
  ///
  /// In en, this message translates to:
  /// **'Join from a new device'**
  String get syncSpaceJoin;

  /// No description provided for @syncSpaceCreateHint.
  ///
  /// In en, this message translates to:
  /// **'No email needed. You can set a space password. This device becomes an admin, and its sources and watch history move into the new space.'**
  String get syncSpaceCreateHint;

  /// No description provided for @syncSpaceJoinHint.
  ///
  /// In en, this message translates to:
  /// **'On a device already in the space, scan the QR code or enter the pairing code to approve. This device’s sources and history are hidden for now and return if you leave.'**
  String get syncSpaceJoinHint;

  /// No description provided for @syncSpaceRecover.
  ///
  /// In en, this message translates to:
  /// **'Recover space'**
  String get syncSpaceRecover;

  /// No description provided for @syncSpaceEmailRegisterAction.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get syncSpaceEmailRegisterAction;

  /// No description provided for @syncSpaceEmailLoginAction.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get syncSpaceEmailLoginAction;

  /// No description provided for @syncSpaceRecoverAction.
  ///
  /// In en, this message translates to:
  /// **'Recover'**
  String get syncSpaceRecoverAction;

  /// No description provided for @syncSpaceJoinAction.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get syncSpaceJoinAction;

  /// No description provided for @syncSpaceCreateAction.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get syncSpaceCreateAction;

  /// No description provided for @syncSpaceEmailRegisterHint.
  ///
  /// In en, this message translates to:
  /// **'Register with a code sent to your email, then sign in.'**
  String get syncSpaceEmailRegisterHint;

  /// No description provided for @syncSpaceEmailRegister.
  ///
  /// In en, this message translates to:
  /// **'Create an email account'**
  String get syncSpaceEmailRegister;

  /// No description provided for @syncSpaceEmailLoginHint.
  ///
  /// In en, this message translates to:
  /// **'For people who already have an email account.'**
  String get syncSpaceEmailLoginHint;

  /// No description provided for @syncSpaceEmailLogin.
  ///
  /// In en, this message translates to:
  /// **'Sign in with email'**
  String get syncSpaceEmailLogin;

  /// No description provided for @syncSpaceEmailFooter.
  ///
  /// In en, this message translates to:
  /// **'Sign in with email. You can set a space password to unlock saved service passwords on new devices.'**
  String get syncSpaceEmailFooter;

  /// No description provided for @syncSpaceEmailSection.
  ///
  /// In en, this message translates to:
  /// **'Email account'**
  String get syncSpaceEmailSection;

  /// No description provided for @syncSpaceRecoverHint.
  ///
  /// In en, this message translates to:
  /// **'If you linked an email, sign in with it. Otherwise, enter the Space ID and space password. Find the Space ID in Space settings.'**
  String get syncSpaceRecoverHint;

  /// No description provided for @syncSpaceJoinByDevice.
  ///
  /// In en, this message translates to:
  /// **'Join from another device'**
  String get syncSpaceJoinByDevice;

  /// No description provided for @syncSpaceJoinExisting.
  ///
  /// In en, this message translates to:
  /// **'Join an existing space'**
  String get syncSpaceJoinExisting;

  /// No description provided for @syncSpaceRecommended.
  ///
  /// In en, this message translates to:
  /// **'Without email'**
  String get syncSpaceRecommended;

  /// No description provided for @syncSpaceRecoveryKey.
  ///
  /// In en, this message translates to:
  /// **'Recovery key'**
  String get syncSpaceRecoveryKey;

  /// No description provided for @syncSpaceRecoveryKeyFormat.
  ///
  /// In en, this message translates to:
  /// **'Check the recovery key. Enter the whole key, starting with OPX1.'**
  String get syncSpaceRecoveryKeyFormat;

  /// No description provided for @syncSpaceRecoveryKeyInvalid.
  ///
  /// In en, this message translates to:
  /// **'This recovery key is not valid for the space. Check that you are using the latest key.'**
  String get syncSpaceRecoveryKeyInvalid;

  /// No description provided for @syncSpaceRecoveryWarning.
  ///
  /// In en, this message translates to:
  /// **'Keep this key somewhere safe. It can grant access to your shared space. If every device and this key are lost, the space cannot be recovered.'**
  String get syncSpaceRecoveryWarning;

  /// No description provided for @syncSpaceNoKey.
  ///
  /// In en, this message translates to:
  /// **'This device has no saved recovery key. You can create a replacement key.'**
  String get syncSpaceNoKey;

  /// No description provided for @syncSpaceCopyKey.
  ///
  /// In en, this message translates to:
  /// **'Copy key'**
  String get syncSpaceCopyKey;

  /// No description provided for @syncSpaceSavedKey.
  ///
  /// In en, this message translates to:
  /// **'I have saved the key'**
  String get syncSpaceSavedKey;

  /// No description provided for @syncSpaceRotateKey.
  ///
  /// In en, this message translates to:
  /// **'Replace recovery key'**
  String get syncSpaceRotateKey;

  /// No description provided for @syncSpaceRotateWarning.
  ///
  /// In en, this message translates to:
  /// **'The previous recovery key will stop working. Paired devices remain connected. Save the replacement key.'**
  String get syncSpaceRotateWarning;

  /// No description provided for @syncSpaceWaiting.
  ///
  /// In en, this message translates to:
  /// **'Ask an admin to open Sharing & Sync → Add a device on an existing device and scan or enter this code.'**
  String get syncSpaceWaiting;

  /// No description provided for @syncSpaceExpires.
  ///
  /// In en, this message translates to:
  /// **'Valid for 5 minutes. No data is shared until an existing device approves.'**
  String get syncSpaceExpires;

  /// No description provided for @syncSpaceSafetyCode.
  ///
  /// In en, this message translates to:
  /// **'Safety code {code}'**
  String syncSpaceSafetyCode(String code);

  /// No description provided for @syncSpaceKeyWaiting.
  ///
  /// In en, this message translates to:
  /// **'On a device that already syncs passwords, open Sharing & Sync → Device management → Add a device. Scan this QR code and approve.'**
  String get syncSpaceKeyWaiting;

  /// No description provided for @syncSpaceKeyMissing.
  ///
  /// In en, this message translates to:
  /// **'Passwords are not synced to this device yet'**
  String get syncSpaceKeyMissing;

  /// No description provided for @syncSpaceKeyMissingDescription.
  ///
  /// In en, this message translates to:
  /// **'Unlock this device with your space password.'**
  String get syncSpaceKeyMissingDescription;

  /// No description provided for @syncSpaceGetKey.
  ///
  /// In en, this message translates to:
  /// **'Get from another device'**
  String get syncSpaceGetKey;

  /// No description provided for @syncSpaceApprove.
  ///
  /// In en, this message translates to:
  /// **'Add a device'**
  String get syncSpaceApprove;

  /// No description provided for @syncSpaceVerify.
  ///
  /// In en, this message translates to:
  /// **'Check the device name and pairing code. Approval gives this device access to the shared library and remote media services.'**
  String get syncSpaceVerify;

  /// No description provided for @syncSpaceReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get syncSpaceReject;

  /// No description provided for @syncSpaceCode.
  ///
  /// In en, this message translates to:
  /// **'Pairing code'**
  String get syncSpaceCode;

  /// No description provided for @syncSpaceScan.
  ///
  /// In en, this message translates to:
  /// **'Scan the new device QR code'**
  String get syncSpaceScan;

  /// No description provided for @syncSpaceCameraFallback.
  ///
  /// In en, this message translates to:
  /// **'Camera unavailable or access denied. Go back and enter the pairing code.'**
  String get syncSpaceCameraFallback;

  /// No description provided for @syncSpaceRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and the key or code. If pairing expired or was declined, get a new code.'**
  String get syncSpaceRequestFailed;

  /// No description provided for @syncSpaceRetry.
  ///
  /// In en, this message translates to:
  /// **'Get a new code'**
  String get syncSpaceRetry;

  /// No description provided for @syncSpaceLeave.
  ///
  /// In en, this message translates to:
  /// **'Disconnect this space'**
  String get syncSpaceLeave;

  /// No description provided for @syncSpaceLeaveWarning.
  ///
  /// In en, this message translates to:
  /// **'To rejoin, sign in with your linked email or use the Space ID and space password. Disconnecting ends sync and remote access on this device. It removes the space’s sources, watch history, and settings here and restores your previous local content.'**
  String get syncSpaceLeaveWarning;

  /// No description provided for @syncSpaceLinkAccount.
  ///
  /// In en, this message translates to:
  /// **'Link an email account'**
  String get syncSpaceLinkAccount;

  /// No description provided for @syncSpaceAccountLinked.
  ///
  /// In en, this message translates to:
  /// **'Email account linked'**
  String get syncSpaceAccountLinked;

  /// No description provided for @syncSpaceAccountDescription.
  ///
  /// In en, this message translates to:
  /// **'Link an email to access this space with it.'**
  String get syncSpaceAccountDescription;

  /// No description provided for @syncSpaceAccountConflict.
  ///
  /// In en, this message translates to:
  /// **'This account or space is already linked. Use the existing space; data from different spaces is not merged automatically.'**
  String get syncSpaceAccountConflict;

  /// No description provided for @remoteSpaceHint.
  ///
  /// In en, this message translates to:
  /// **'Remote access is granted by your space. Manage devices and access in Space settings.'**
  String get remoteSpaceHint;

  /// No description provided for @remoteSpaceJoinHint.
  ///
  /// In en, this message translates to:
  /// **'Join a space in Settings to automatically access its remote media services.'**
  String get remoteSpaceJoinHint;

  /// No description provided for @userFeedback.
  ///
  /// In en, this message translates to:
  /// **'User feedback'**
  String get userFeedback;

  /// No description provided for @userFeedbackPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'What happened? What did you expect? Please avoid passwords or other sensitive information.'**
  String get userFeedbackPlaceholder;

  /// No description provided for @userFeedbackName.
  ///
  /// In en, this message translates to:
  /// **'Name (optional)'**
  String get userFeedbackName;

  /// No description provided for @userFeedbackEmail.
  ///
  /// In en, this message translates to:
  /// **'Email (optional)'**
  String get userFeedbackEmail;

  /// No description provided for @userFeedbackSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send feedback'**
  String get userFeedbackSubmit;

  /// No description provided for @userFeedbackSuccess.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your feedback!'**
  String get userFeedbackSuccess;

  /// No description provided for @userFeedbackError.
  ///
  /// In en, this message translates to:
  /// **'Unable to send feedback. Please try again.'**
  String get userFeedbackError;

  /// No description provided for @userFeedbackRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a description.'**
  String get userFeedbackRequired;

  /// No description provided for @userFeedbackRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **' (Required)'**
  String get userFeedbackRequiredLabel;

  /// No description provided for @userFeedbackUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Feedback is currently unavailable. Please try again later.'**
  String get userFeedbackUnavailable;

  /// No description provided for @userFeedbackMessage.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get userFeedbackMessage;

  /// No description provided for @updateCheck.
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get updateCheck;

  /// No description provided for @updateChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get updateChecking;

  /// No description provided for @updateAvailable.
  ///
  /// In en, this message translates to:
  /// **'A new version {version} is available'**
  String updateAvailable(String version);

  /// No description provided for @updateViewRelease.
  ///
  /// In en, this message translates to:
  /// **'View update'**
  String get updateViewRelease;

  /// No description provided for @updateLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get updateLater;

  /// No description provided for @updateIgnore.
  ///
  /// In en, this message translates to:
  /// **'Ignore this version'**
  String get updateIgnore;

  /// No description provided for @updateCurrent.
  ///
  /// In en, this message translates to:
  /// **'You’re using the latest available version.'**
  String get updateCurrent;

  /// No description provided for @updateRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Update required'**
  String get updateRequiredTitle;

  /// No description provided for @updateRequiredSync.
  ///
  /// In en, this message translates to:
  /// **'Update OpenPlayX to resume Space sync.'**
  String get updateRequiredSync;

  /// No description provided for @updateAppleTvInstructions.
  ///
  /// In en, this message translates to:
  /// **'On Apple TV, open the App Store, search for OpenPlayX, and select Update.'**
  String get updateAppleTvInstructions;

  /// No description provided for @updateCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not check for updates. Please try again.'**
  String get updateCheckFailed;

  /// No description provided for @updateOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the update page.'**
  String get updateOpenFailed;

  /// No description provided for @connectorBindTitle.
  ///
  /// In en, this message translates to:
  /// **'Bind a Connector'**
  String get connectorBindTitle;

  /// No description provided for @connectorBindHint.
  ///
  /// In en, this message translates to:
  /// **'Generate a pairing code on the Connector page, then scan or enter it here.'**
  String get connectorBindHint;

  /// No description provided for @connectorBindConfirm.
  ///
  /// In en, this message translates to:
  /// **'Bind “{name}” to this Space?\n\nSpace: {space}\nPairing code: {code}\n\nDevices in this Space will be able to access the media services published by this Connector.'**
  String connectorBindConfirm(String name, String space, String code);

  /// No description provided for @connectorBindApprove.
  ///
  /// In en, this message translates to:
  /// **'Review and bind'**
  String get connectorBindApprove;

  /// No description provided for @connectorBindScan.
  ///
  /// In en, this message translates to:
  /// **'Scan Connector QR code'**
  String get connectorBindScan;

  /// No description provided for @connectorBindDone.
  ///
  /// In en, this message translates to:
  /// **'Binding approved. The Connector will finish connecting automatically.'**
  String get connectorBindDone;

  /// No description provided for @connectorBindInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid 10-character Connector pairing code or scan its QR code.'**
  String get connectorBindInvalid;

  /// No description provided for @connectorBindExpired.
  ///
  /// In en, this message translates to:
  /// **'This pairing code has expired or was already used. Create a new code on the Connector.'**
  String get connectorBindExpired;

  /// No description provided for @connectorBindFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not bind this Connector. Check your connection and make sure this device is a Space administrator.'**
  String get connectorBindFailed;

  /// No description provided for @connectorBindAdminRequired.
  ///
  /// In en, this message translates to:
  /// **'Scan the Connector code on a space administrator device.'**
  String get connectorBindAdminRequired;

  /// No description provided for @connectorKeyTitle.
  ///
  /// In en, this message translates to:
  /// **'Authorize password sync'**
  String get connectorKeyTitle;

  /// No description provided for @connectorKeyConfirm.
  ///
  /// In en, this message translates to:
  /// **'Let “{name}” sync media passwords?\n\nThe app encrypts the Space key for this Connector only. It uses the key to share its service passwords securely so your devices can sign in. It can also decrypt other passwords saved in the Space.'**
  String connectorKeyConfirm(String name);

  /// No description provided for @connectorKeyApprove.
  ///
  /// In en, this message translates to:
  /// **'Authorize'**
  String get connectorKeyApprove;

  /// No description provided for @connectorKeyNeedsScan.
  ///
  /// In en, this message translates to:
  /// **'Scan the QR code on the Connector, or paste the pairing link copied from that page. The 10-character code alone cannot share the encryption key.'**
  String get connectorKeyNeedsScan;

  /// No description provided for @connectorKeyMissing.
  ///
  /// In en, this message translates to:
  /// **'Unlock the Space on this device, then try again.'**
  String get connectorKeyMissing;

  /// No description provided for @syncCurrentAccountRole.
  ///
  /// In en, this message translates to:
  /// **'Current account role'**
  String get syncCurrentAccountRole;

  /// No description provided for @syncDeviceRoleAdmin.
  ///
  /// In en, this message translates to:
  /// **'Administrator'**
  String get syncDeviceRoleAdmin;

  /// No description provided for @syncDeviceRoleMember.
  ///
  /// In en, this message translates to:
  /// **'Family member'**
  String get syncDeviceRoleMember;

  /// No description provided for @syncDeviceRoleUnknown.
  ///
  /// In en, this message translates to:
  /// **'Not confirmed — sync to check'**
  String get syncDeviceRoleUnknown;

  /// No description provided for @syncDeviceRolesHint.
  ///
  /// In en, this message translates to:
  /// **'A Space can have several administrator devices. Administrators approve devices and Connector bindings; members can sync and play shared media.'**
  String get syncDeviceRolesHint;

  /// No description provided for @syncSpaceOverview.
  ///
  /// In en, this message translates to:
  /// **'Space details'**
  String get syncSpaceOverview;

  /// No description provided for @syncSpaceOverviewHint.
  ///
  /// In en, this message translates to:
  /// **'Everything associated with this Space: account, devices, Connectors, services and shared resources.'**
  String get syncSpaceOverviewHint;

  /// No description provided for @syncSpaceId.
  ///
  /// In en, this message translates to:
  /// **'Space ID'**
  String get syncSpaceId;

  /// No description provided for @syncSpaceLinkedEmail.
  ///
  /// In en, this message translates to:
  /// **'Linked email'**
  String get syncSpaceLinkedEmail;

  /// No description provided for @syncSpaceNoEmail.
  ///
  /// In en, this message translates to:
  /// **'Not linked'**
  String get syncSpaceNoEmail;

  /// No description provided for @syncSpaceE2eeKey.
  ///
  /// In en, this message translates to:
  /// **'End-to-end key'**
  String get syncSpaceE2eeKey;

  /// No description provided for @syncSpaceKeyReady.
  ///
  /// In en, this message translates to:
  /// **'Established'**
  String get syncSpaceKeyReady;

  /// No description provided for @syncSpaceKeyBackedUp.
  ///
  /// In en, this message translates to:
  /// **'Established · recoverable with the recovery key'**
  String get syncSpaceKeyBackedUp;

  /// No description provided for @syncSpaceKeyNone.
  ///
  /// In en, this message translates to:
  /// **'Not set up'**
  String get syncSpaceKeyNone;

  /// No description provided for @syncSpaceRecoveryVersion.
  ///
  /// In en, this message translates to:
  /// **'Recovery key version'**
  String get syncSpaceRecoveryVersion;

  /// No description provided for @syncSpaceRoles.
  ///
  /// In en, this message translates to:
  /// **'Roles'**
  String get syncSpaceRoles;

  /// No description provided for @syncSpaceRoleCounts.
  ///
  /// In en, this message translates to:
  /// **'Admins {admins} · Members {members}'**
  String syncSpaceRoleCounts(int admins, int members);

  /// No description provided for @syncSpaceResourceSummary.
  ///
  /// In en, this message translates to:
  /// **'Resources'**
  String get syncSpaceResourceSummary;

  /// No description provided for @syncSpaceResourceCounts.
  ///
  /// In en, this message translates to:
  /// **'Shared sources {sources} · Resources {resources}'**
  String syncSpaceResourceCounts(int sources, int resources);

  /// No description provided for @syncSpaceConnectors.
  ///
  /// In en, this message translates to:
  /// **'Bound Connectors'**
  String get syncSpaceConnectors;

  /// No description provided for @syncSpaceNoConnectors.
  ///
  /// In en, this message translates to:
  /// **'No Connector is bound to this Space.'**
  String get syncSpaceNoConnectors;

  /// No description provided for @syncSpaceServices.
  ///
  /// In en, this message translates to:
  /// **'Media services'**
  String get syncSpaceServices;

  /// No description provided for @syncSpaceNoServices.
  ///
  /// In en, this message translates to:
  /// **'No media services yet.'**
  String get syncSpaceNoServices;

  /// No description provided for @syncSpaceStatusEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get syncSpaceStatusEnabled;

  /// No description provided for @syncSpaceStatusDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get syncSpaceStatusDisabled;

  /// No description provided for @syncSpaceDeviceRevoked.
  ///
  /// In en, this message translates to:
  /// **'Revoked'**
  String get syncSpaceDeviceRevoked;

  /// No description provided for @syncSpaceServiceCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 service} other{{count} services}}'**
  String syncSpaceServiceCount(int count);

  /// No description provided for @syncProgressUploads.
  ///
  /// In en, this message translates to:
  /// **'Playback progress uploads'**
  String get syncProgressUploads;

  /// No description provided for @syncProgressQueued.
  ///
  /// In en, this message translates to:
  /// **'Waiting to upload'**
  String get syncProgressQueued;

  /// No description provided for @syncProgressQueuedHint.
  ///
  /// In en, this message translates to:
  /// **'Uploads automatically when connected.'**
  String get syncProgressQueuedHint;

  /// No description provided for @syncProgressUnmapped.
  ///
  /// In en, this message translates to:
  /// **'Waiting for media registration'**
  String get syncProgressUnmapped;

  /// No description provided for @syncProgressUnmappedHint.
  ///
  /// In en, this message translates to:
  /// **'Queued automatically once the resource is registered.'**
  String get syncProgressUnmappedHint;

  /// No description provided for @syncProgressUploadsFooter.
  ///
  /// In en, this message translates to:
  /// **'Playback progress only. Catalog upload progress appears at the top.'**
  String get syncProgressUploadsFooter;

  /// No description provided for @serverEnvironment.
  ///
  /// In en, this message translates to:
  /// **'Server environment'**
  String get serverEnvironment;

  /// No description provided for @serverProduction.
  ///
  /// In en, this message translates to:
  /// **'Production server'**
  String get serverProduction;

  /// No description provided for @serverTest.
  ///
  /// In en, this message translates to:
  /// **'Test server (api-local)'**
  String get serverTest;

  /// No description provided for @serverEnvironmentDescription.
  ///
  /// In en, this message translates to:
  /// **'Restart the app after switching servers.'**
  String get serverEnvironmentDescription;

  /// No description provided for @serverSwitchTitle.
  ///
  /// In en, this message translates to:
  /// **'Change server on next launch?'**
  String get serverSwitchTitle;

  /// No description provided for @serverSwitchDescription.
  ///
  /// In en, this message translates to:
  /// **'Each server has separate local data and credentials. The first visit to the test server starts empty. Switching back restores your production data. Media files are not deleted. Fully quit all app windows and reopen to apply the change.'**
  String get serverSwitchDescription;

  /// No description provided for @serverRestartRequired.
  ///
  /// In en, this message translates to:
  /// **'Restart required'**
  String get serverRestartRequired;

  /// No description provided for @serverRestartDescription.
  ///
  /// In en, this message translates to:
  /// **'The selection is saved. Fully quit all app windows and reopen. Until then, this app continues using its current server and data.'**
  String get serverRestartDescription;

  /// No description provided for @syncWatchGroup.
  ///
  /// In en, this message translates to:
  /// **'Watch group'**
  String get syncWatchGroup;

  /// No description provided for @syncWatchGroupDefault.
  ///
  /// In en, this message translates to:
  /// **'Default watch group'**
  String get syncWatchGroupDefault;

  /// No description provided for @syncWatchGroupIndependent.
  ///
  /// In en, this message translates to:
  /// **'Watch independently (new group)'**
  String get syncWatchGroupIndependent;

  /// No description provided for @syncWatchGroupName.
  ///
  /// In en, this message translates to:
  /// **'Group name'**
  String get syncWatchGroupName;

  /// No description provided for @syncWatchGroupHint.
  ///
  /// In en, this message translates to:
  /// **'Devices in a group share watch progress. All groups can watch shared media.'**
  String get syncWatchGroupHint;

  /// No description provided for @syncWatchGroupChangeHint.
  ///
  /// In en, this message translates to:
  /// **'This device will use the new group’s watch progress. Earlier progress and anything playing now stay with the old group.'**
  String get syncWatchGroupChangeHint;

  /// No description provided for @syncScanImage.
  ///
  /// In en, this message translates to:
  /// **'Scan QR code from photos'**
  String get syncScanImage;

  /// No description provided for @syncScanImageFailed.
  ///
  /// In en, this message translates to:
  /// **'No valid QR code found. Choose a current pairing screenshot.'**
  String get syncScanImageFailed;

  /// No description provided for @spaceManagementTitle.
  ///
  /// In en, this message translates to:
  /// **'Sharing & Sync'**
  String get spaceManagementTitle;

  /// No description provided for @spaceHomeHint.
  ///
  /// In en, this message translates to:
  /// **'Manage shared media, watch groups and connected devices.'**
  String get spaceHomeHint;

  /// No description provided for @spaceFamilyWatching.
  ///
  /// In en, this message translates to:
  /// **'Family watching'**
  String get spaceFamilyWatching;

  /// No description provided for @spaceViewingGroups.
  ///
  /// In en, this message translates to:
  /// **'Watch groups'**
  String get spaceViewingGroups;

  /// No description provided for @spaceDevicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Device management'**
  String get spaceDevicesTitle;

  /// No description provided for @spaceMediaConnections.
  ///
  /// In en, this message translates to:
  /// **'Media and connections'**
  String get spaceMediaConnections;

  /// No description provided for @spaceSharedMedia.
  ///
  /// In en, this message translates to:
  /// **'Shared content'**
  String get spaceSharedMedia;

  /// No description provided for @spaceConnections.
  ///
  /// In en, this message translates to:
  /// **'Remote access'**
  String get spaceConnections;

  /// No description provided for @spaceConnectionDetails.
  ///
  /// In en, this message translates to:
  /// **'Relay connection & diagnostics'**
  String get spaceConnectionDetails;

  /// No description provided for @spaceSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Space settings'**
  String get spaceSettingsTitle;

  /// No description provided for @spaceSyncPreferences.
  ///
  /// In en, this message translates to:
  /// **'Sync details'**
  String get spaceSyncPreferences;

  /// No description provided for @spaceAccountRecovery.
  ///
  /// In en, this message translates to:
  /// **'Account management'**
  String get spaceAccountRecovery;

  /// No description provided for @spaceThisViewingGroup.
  ///
  /// In en, this message translates to:
  /// **'This device’s group'**
  String get spaceThisViewingGroup;

  /// No description provided for @spaceSearchResources.
  ///
  /// In en, this message translates to:
  /// **'Search resources by name'**
  String get spaceSearchResources;

  /// No description provided for @spaceShowMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get spaceShowMore;

  /// No description provided for @subtitleSize.
  ///
  /// In en, this message translates to:
  /// **'Subtitle size'**
  String get subtitleSize;

  /// No description provided for @subtitleDefaultLanguage.
  ///
  /// In en, this message translates to:
  /// **'Default subtitle language'**
  String get subtitleDefaultLanguage;

  /// No description provided for @asrOpenAiCompatible.
  ///
  /// In en, this message translates to:
  /// **'OpenAI-compatible'**
  String get asrOpenAiCompatible;

  /// No description provided for @errSelectSmbShare.
  ///
  /// In en, this message translates to:
  /// **'Select an SMB share first.'**
  String get errSelectSmbShare;

  /// No description provided for @errConfigureSmbShare.
  ///
  /// In en, this message translates to:
  /// **'Configure a target SMB share.'**
  String get errConfigureSmbShare;

  /// No description provided for @errTargetFolderIsFile.
  ///
  /// In en, this message translates to:
  /// **'A file with the same name already exists at the target folder location.'**
  String get errTargetFolderIsFile;

  /// No description provided for @errPartialDestinationChanged.
  ///
  /// In en, this message translates to:
  /// **'The partly transferred target file has changed. Transfer it again.'**
  String get errPartialDestinationChanged;

  /// No description provided for @errInvalidDestinationName.
  ///
  /// In en, this message translates to:
  /// **'Invalid destination filename.'**
  String get errInvalidDestinationName;

  /// No description provided for @errWriteFolderRelative.
  ///
  /// In en, this message translates to:
  /// **'Folder must be relative to the source root.'**
  String get errWriteFolderRelative;

  /// No description provided for @errTransferTooLarge.
  ///
  /// In en, this message translates to:
  /// **'File is larger than expected.'**
  String get errTransferTooLarge;

  /// No description provided for @errTransferIncomplete.
  ///
  /// In en, this message translates to:
  /// **'File transfer was incomplete.'**
  String get errTransferIncomplete;

  /// No description provided for @errDestinationNotDirectory.
  ///
  /// In en, this message translates to:
  /// **'Destination is not a directory.'**
  String get errDestinationNotDirectory;

  /// No description provided for @errSourceNotWritable.
  ///
  /// In en, this message translates to:
  /// **'Target source is not writable.'**
  String get errSourceNotWritable;

  /// No description provided for @errTransferCancelled.
  ///
  /// In en, this message translates to:
  /// **'Transfer cancelled.'**
  String get errTransferCancelled;

  /// No description provided for @errTransferSameNameLimit.
  ///
  /// In en, this message translates to:
  /// **'Too many files with the same name.'**
  String get errTransferSameNameLimit;

  /// No description provided for @syncEventPause.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get syncEventPause;

  /// No description provided for @syncEventComplete.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get syncEventComplete;

  /// No description provided for @syncEventExit.
  ///
  /// In en, this message translates to:
  /// **'Player closed'**
  String get syncEventExit;

  /// No description provided for @syncEventSeekBefore.
  ///
  /// In en, this message translates to:
  /// **'Before seeking'**
  String get syncEventSeekBefore;

  /// No description provided for @syncEventProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress saved'**
  String get syncEventProgress;

  /// No description provided for @syncEventStart.
  ///
  /// In en, this message translates to:
  /// **'Playback started'**
  String get syncEventStart;

  /// No description provided for @syncEventBackground.
  ///
  /// In en, this message translates to:
  /// **'App backgrounded'**
  String get syncEventBackground;

  /// No description provided for @syncEventMarkWatched.
  ///
  /// In en, this message translates to:
  /// **'Marked as watched'**
  String get syncEventMarkWatched;

  /// No description provided for @syncEventMarkUnwatched.
  ///
  /// In en, this message translates to:
  /// **'Marked as unwatched'**
  String get syncEventMarkUnwatched;

  /// No description provided for @syncEventClear.
  ///
  /// In en, this message translates to:
  /// **'Progress cleared'**
  String get syncEventClear;

  /// No description provided for @syncEventRestoreBefore.
  ///
  /// In en, this message translates to:
  /// **'Before restoring progress'**
  String get syncEventRestoreBefore;

  /// No description provided for @syncEventRestore.
  ///
  /// In en, this message translates to:
  /// **'Progress restored'**
  String get syncEventRestore;

  /// No description provided for @billingPaymentIssue.
  ///
  /// In en, this message translates to:
  /// **'There’s a problem with your renewal payment. Update your payment method where you subscribed.'**
  String get billingPaymentIssue;

  /// No description provided for @billingConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Your subscription has been updated.'**
  String get billingConfirmed;

  /// No description provided for @billingMemberCount.
  ///
  /// In en, this message translates to:
  /// **'Space members'**
  String get billingMemberCount;

  /// No description provided for @billingRelayTraffic.
  ///
  /// In en, this message translates to:
  /// **'Relay traffic'**
  String get billingRelayTraffic;

  /// No description provided for @billingRelayUsage.
  ///
  /// In en, this message translates to:
  /// **'{used} / {total} GB'**
  String billingRelayUsage(String used, String total);

  /// No description provided for @billingRenewsOn.
  ///
  /// In en, this message translates to:
  /// **'Renews {date}'**
  String billingRenewsOn(String date);

  /// No description provided for @billingAccessEnds.
  ///
  /// In en, this message translates to:
  /// **'Auto-renewal is off. Access ends {date}.'**
  String billingAccessEnds(String date);

  /// No description provided for @billingContactAdmin.
  ///
  /// In en, this message translates to:
  /// **'Contact your Space administrator to change the plan.'**
  String get billingContactAdmin;

  /// No description provided for @billingRelayContactAdmin.
  ///
  /// In en, this message translates to:
  /// **'This Space ran out of Relay traffic. Contact a Space admin or wait for the next billing period.'**
  String get billingRelayContactAdmin;

  /// No description provided for @billingMemberLimit.
  ///
  /// In en, this message translates to:
  /// **'This Space has reached its member limit. Choose an existing member for this device or review your plans.'**
  String get billingMemberLimit;

  /// No description provided for @billingLocalPlayback.
  ///
  /// In en, this message translates to:
  /// **'Members share this plan. Local playback is always available.'**
  String get billingLocalPlayback;

  /// No description provided for @billingFamilyPlans.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get billingFamilyPlans;

  /// No description provided for @billingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get billingContinue;

  /// No description provided for @billingConfirmPlan.
  ///
  /// In en, this message translates to:
  /// **'Confirm plan'**
  String get billingConfirmPlan;

  /// No description provided for @billingChannel.
  ///
  /// In en, this message translates to:
  /// **'Payment channel: {channel}'**
  String billingChannel(String channel);

  /// No description provided for @billingRenewalTerms.
  ///
  /// In en, this message translates to:
  /// **'Billed monthly and renews automatically. Check the final total and renewal date where you pay.'**
  String get billingRenewalTerms;

  /// No description provided for @billingChangeTerms.
  ///
  /// In en, this message translates to:
  /// **'At checkout, check the final charge, any proration, and when the change takes effect.'**
  String get billingChangeTerms;

  /// No description provided for @billingCancelTerms.
  ///
  /// In en, this message translates to:
  /// **'Turn off auto-renewal where you subscribed. Your paid plan lasts through this billing period, then Free limits apply.'**
  String get billingCancelTerms;

  /// No description provided for @billingManageTerms.
  ///
  /// In en, this message translates to:
  /// **'Manage renewal, update your payment method, or view bills where you subscribed.'**
  String get billingManageTerms;

  /// No description provided for @billingManageOnOtherDevice.
  ///
  /// In en, this message translates to:
  /// **'Manage your plan in OpenPlayX on your phone or computer.'**
  String get billingManageOnOtherDevice;

  /// No description provided for @billingManageAppleTv.
  ///
  /// In en, this message translates to:
  /// **'On Apple TV, open Settings, go to your account, and select Subscriptions.'**
  String get billingManageAppleTv;

  /// No description provided for @billingTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get billingTitle;

  /// No description provided for @billingLoginRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in and link your account in Space settings before purchasing.'**
  String get billingLoginRequired;

  /// No description provided for @billingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Subscription information is unavailable. Please try again later.'**
  String get billingUnavailable;

  /// No description provided for @billingNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions are not available yet.'**
  String get billingNotConfigured;

  /// No description provided for @billingRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh usage'**
  String get billingRefresh;

  /// No description provided for @billingRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get billingRestore;

  /// No description provided for @billingRestoreDone.
  ///
  /// In en, this message translates to:
  /// **'Subscription restored.'**
  String get billingRestoreDone;

  /// No description provided for @billingRestoreNothing.
  ///
  /// In en, this message translates to:
  /// **'No purchases to restore.'**
  String get billingRestoreNothing;

  /// No description provided for @billingManage.
  ///
  /// In en, this message translates to:
  /// **'Manage subscription'**
  String get billingManage;

  /// No description provided for @billingBuy.
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get billingBuy;

  /// No description provided for @billingUsed.
  ///
  /// In en, this message translates to:
  /// **'Used'**
  String get billingUsed;

  /// No description provided for @billingAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get billingAvailable;

  /// No description provided for @billingReserved.
  ///
  /// In en, this message translates to:
  /// **'Reserved for active sessions'**
  String get billingReserved;

  /// No description provided for @billingHeld.
  ///
  /// In en, this message translates to:
  /// **'Awaiting usage reconciliation'**
  String get billingHeld;

  /// No description provided for @billingExpiry.
  ///
  /// In en, this message translates to:
  /// **'Current period ends'**
  String get billingExpiry;

  /// No description provided for @billingNextPlan.
  ///
  /// In en, this message translates to:
  /// **'Changes to {plan} on {date}'**
  String billingNextPlan(String plan, String date);

  /// No description provided for @billingScheduledPlan.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get billingScheduledPlan;

  /// No description provided for @billingMonthly.
  ///
  /// In en, this message translates to:
  /// **'per month'**
  String get billingMonthly;

  /// No description provided for @billingProcessing.
  ///
  /// In en, this message translates to:
  /// **'Waiting for purchase confirmation…'**
  String get billingProcessing;

  /// No description provided for @billingOriginalChannel.
  ///
  /// In en, this message translates to:
  /// **'Manage this subscription where you bought it.'**
  String get billingOriginalChannel;

  /// No description provided for @billingStoreUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The store or subscription products are unavailable on this device right now. Try again later.'**
  String get billingStoreUnavailable;

  /// No description provided for @billingPurchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t confirm the purchase. Refresh or restore purchases and try again.'**
  String get billingPurchaseFailed;

  /// No description provided for @billingPlanFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get billingPlanFree;

  /// No description provided for @billingPlanFamily6.
  ///
  /// In en, this message translates to:
  /// **'Family Basic'**
  String get billingPlanFamily6;

  /// No description provided for @billingPlanFamily12.
  ///
  /// In en, this message translates to:
  /// **'Family Plus'**
  String get billingPlanFamily12;

  /// No description provided for @billingPlanRelay30.
  ///
  /// In en, this message translates to:
  /// **'Relay Light'**
  String get billingPlanRelay30;

  /// No description provided for @billingPlanRelay100.
  ///
  /// In en, this message translates to:
  /// **'Relay Standard'**
  String get billingPlanRelay100;

  /// No description provided for @billingPlanRelay500.
  ///
  /// In en, this message translates to:
  /// **'Relay Large'**
  String get billingPlanRelay500;

  /// No description provided for @billingRestoreBeforeChange.
  ///
  /// In en, this message translates to:
  /// **'Restore your purchases before changing this subscription.'**
  String get billingRestoreBeforeChange;

  /// No description provided for @billingPurchaseInProgress.
  ///
  /// In en, this message translates to:
  /// **'A purchase is already in progress. Finish it or try again later.'**
  String get billingPurchaseInProgress;

  /// No description provided for @billingQuotaExhausted.
  ///
  /// In en, this message translates to:
  /// **'This Space ran out of Relay traffic. Upgrade or wait for the next billing period.'**
  String get billingQuotaExhausted;

  /// No description provided for @billingIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose a plan for family sharing and remote playback.'**
  String get billingIntro;

  /// No description provided for @billingCurrentPlan.
  ///
  /// In en, this message translates to:
  /// **'Current plan'**
  String get billingCurrentPlan;

  /// No description provided for @billingNoSubscription.
  ///
  /// In en, this message translates to:
  /// **'No subscription needed'**
  String get billingNoSubscription;

  /// No description provided for @billingFreeDescription.
  ///
  /// In en, this message translates to:
  /// **'Yours to use, even without a subscription.'**
  String get billingFreeDescription;

  /// No description provided for @billingChoosePlan.
  ///
  /// In en, this message translates to:
  /// **'Choose your plan'**
  String get billingChoosePlan;

  /// No description provided for @billingPricePending.
  ///
  /// In en, this message translates to:
  /// **'Price unavailable'**
  String get billingPricePending;

  /// No description provided for @billingMonthlyTraffic.
  ///
  /// In en, this message translates to:
  /// **'{amount} GB / month'**
  String billingMonthlyTraffic(String amount);

  /// No description provided for @billingMembers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 family member} other{{count} family members}}'**
  String billingMembers(int count);

  /// No description provided for @billingSpeed.
  ///
  /// In en, this message translates to:
  /// **'Up to {amount} MB/s'**
  String billingSpeed(String amount);

  /// No description provided for @usageTitle.
  ///
  /// In en, this message translates to:
  /// **'Usage'**
  String get usageTitle;

  /// No description provided for @usageAmount.
  ///
  /// In en, this message translates to:
  /// **'{amount} GB'**
  String usageAmount(String amount);

  /// No description provided for @usageTotal.
  ///
  /// In en, this message translates to:
  /// **'of {amount} GB this cycle'**
  String usageTotal(String amount);

  /// No description provided for @usageUsed.
  ///
  /// In en, this message translates to:
  /// **'{amount} GB used'**
  String usageUsed(String amount);

  /// No description provided for @usageExhausted.
  ///
  /// In en, this message translates to:
  /// **'Used up'**
  String get usageExhausted;

  /// No description provided for @usageProgress.
  ///
  /// In en, this message translates to:
  /// **'{used} GB used of {total} GB.'**
  String usageProgress(String used, String total);

  /// No description provided for @usageRenews.
  ///
  /// In en, this message translates to:
  /// **'Allowance refreshes {date}'**
  String usageRenews(String date);

  /// No description provided for @usageEnds.
  ///
  /// In en, this message translates to:
  /// **'Current cycle ends {date}'**
  String usageEnds(String date);

  /// No description provided for @usageViewPlans.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get usageViewPlans;

  /// No description provided for @usageScope.
  ///
  /// In en, this message translates to:
  /// **'Only transfers through the official Relay use this allowance. Local connections and your own Relay are separate.'**
  String get usageScope;

  /// No description provided for @usageNotEnabled.
  ///
  /// In en, this message translates to:
  /// **'Usage tracking is not available yet. Your remaining allowance will appear here once it is enabled.'**
  String get usageNotEnabled;

  /// No description provided for @plAudioCdRequired.
  ///
  /// In en, this message translates to:
  /// **'CDA files point to an audio CD. Open the track from a Windows optical drive with the original disc inserted.'**
  String get plAudioCdRequired;

  /// No description provided for @plProtectedAudioUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This audio is encrypted. Protected Audible/AAX playback is not supported; choose an authorized unencrypted audio file.'**
  String get plProtectedAudioUnsupported;

  /// No description provided for @tvSettingsDescription.
  ///
  /// In en, this message translates to:
  /// **'Adjust playback, subtitles, appearance and sharing.\nOpen a setting for more options.'**
  String get tvSettingsDescription;

  /// No description provided for @videoCacheTitle.
  ///
  /// In en, this message translates to:
  /// **'Video cache'**
  String get videoCacheTitle;

  /// No description provided for @videoCacheDescription.
  ///
  /// In en, this message translates to:
  /// **'Stores video indexes, recently watched video, and preloaded segments on this device. Kept when the app quits or restarts.'**
  String get videoCacheDescription;

  /// No description provided for @videoCacheSize.
  ///
  /// In en, this message translates to:
  /// **'Cache limit'**
  String get videoCacheSize;

  /// No description provided for @videoCacheLimitDescription.
  ///
  /// In en, this message translates to:
  /// **'Least recently used video data is removed automatically when full.'**
  String get videoCacheLimitDescription;

  /// No description provided for @videoCacheUsed.
  ///
  /// In en, this message translates to:
  /// **'Cached data'**
  String get videoCacheUsed;

  /// No description provided for @videoCacheClear.
  ///
  /// In en, this message translates to:
  /// **'Clear video cache'**
  String get videoCacheClear;

  /// No description provided for @videoCacheClearTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear video cache?'**
  String get videoCacheClearTitle;

  /// No description provided for @videoCacheClearDescription.
  ///
  /// In en, this message translates to:
  /// **'Removes cached indexes and video segments. Source videos and playback history are kept. Currently playing videos may briefly re-buffer.'**
  String get videoCacheClearDescription;

  /// No description provided for @videoCacheCleared.
  ///
  /// In en, this message translates to:
  /// **'Video cache cleared.'**
  String get videoCacheCleared;

  /// No description provided for @videoCacheClearFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not clear the video cache. Try again.'**
  String get videoCacheClearFailed;

  /// No description provided for @videoCacheDisabled.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get videoCacheDisabled;

  /// No description provided for @videoCacheUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get videoCacheUnavailable;

  /// No description provided for @videoCacheAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic (recommended)'**
  String get videoCacheAuto;

  /// No description provided for @videoCacheAutoDescription.
  ///
  /// In en, this message translates to:
  /// **'Adjusts to the free space on this device. Least recently used video data is removed automatically when full.'**
  String get videoCacheAutoDescription;

  /// No description provided for @videoCacheFree.
  ///
  /// In en, this message translates to:
  /// **'Free space on this device'**
  String get videoCacheFree;

  /// No description provided for @videoCacheActiveLimit.
  ///
  /// In en, this message translates to:
  /// **'Limit in effect'**
  String get videoCacheActiveLimit;

  /// No description provided for @videoCacheLowSpace.
  ///
  /// In en, this message translates to:
  /// **'This device is low on space, so the cache was reduced automatically.'**
  String get videoCacheLowSpace;

  /// No description provided for @videoCachePaused.
  ///
  /// In en, this message translates to:
  /// **'This device is low on space, so caching is paused. Playback is not affected.'**
  String get videoCachePaused;

  /// No description provided for @plInfoDynamicRange.
  ///
  /// In en, this message translates to:
  /// **'Source dynamic range'**
  String get plInfoDynamicRange;

  /// No description provided for @plInfoVideoOutput.
  ///
  /// In en, this message translates to:
  /// **'Display output'**
  String get plInfoVideoOutput;

  /// No description provided for @plInfoRenderer.
  ///
  /// In en, this message translates to:
  /// **'Video renderer'**
  String get plInfoRenderer;

  /// No description provided for @aiViewOn.
  ///
  /// In en, this message translates to:
  /// **'View on {platform}'**
  String aiViewOn(String platform);

  /// No description provided for @aiViewOnPhone.
  ///
  /// In en, this message translates to:
  /// **'View on {platform} with your phone'**
  String aiViewOnPhone(String platform);

  /// No description provided for @aiViews.
  ///
  /// In en, this message translates to:
  /// **'{count} views'**
  String aiViews(String count);

  /// No description provided for @aiInLibrary.
  ///
  /// In en, this message translates to:
  /// **'In your library'**
  String get aiInLibrary;

  /// No description provided for @aiJustOpened.
  ///
  /// In en, this message translates to:
  /// **'Just opened'**
  String get aiJustOpened;

  /// No description provided for @aiDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get aiDownload;

  /// No description provided for @aiDownloadFrom.
  ///
  /// In en, this message translates to:
  /// **'From {platform}'**
  String aiDownloadFrom(String platform);

  /// No description provided for @aiDownloadQuality.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get aiDownloadQuality;

  /// No description provided for @aiDownloadRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended, good for most screens'**
  String get aiDownloadRecommended;

  /// No description provided for @aiDownloadSharper.
  ///
  /// In en, this message translates to:
  /// **'Sharper picture, larger file'**
  String get aiDownloadSharper;

  /// No description provided for @aiDownloadSmall.
  ///
  /// In en, this message translates to:
  /// **'Small file'**
  String get aiDownloadSmall;

  /// No description provided for @aiDownloadSmallest.
  ///
  /// In en, this message translates to:
  /// **'Smallest file'**
  String get aiDownloadSmallest;

  /// No description provided for @aiDownloadNoRoom.
  ///
  /// In en, this message translates to:
  /// **'Too large for the download service'**
  String get aiDownloadNoRoom;

  /// No description provided for @aiDownloadSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Subtitles'**
  String get aiDownloadSubtitles;

  /// No description provided for @aiDownloadNoSubtitles.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get aiDownloadNoSubtitles;

  /// No description provided for @aiDownloadSaveTo.
  ///
  /// In en, this message translates to:
  /// **'Saved to'**
  String get aiDownloadSaveTo;

  /// No description provided for @aiDownloadInSource.
  ///
  /// In en, this message translates to:
  /// **'Source “{source}”'**
  String aiDownloadInSource(String source);

  /// No description provided for @aiDownloadServiceDecides.
  ///
  /// In en, this message translates to:
  /// **'Chosen by the download service'**
  String get aiDownloadServiceDecides;

  /// No description provided for @aiDownloadAfterwards.
  ///
  /// In en, this message translates to:
  /// **'When it is done'**
  String get aiDownloadAfterwards;

  /// No description provided for @aiDownloadPlaysAfterwards.
  ///
  /// In en, this message translates to:
  /// **'Plays right here'**
  String get aiDownloadPlaysAfterwards;

  /// No description provided for @aiDownloadPlaysIfReachable.
  ///
  /// In en, this message translates to:
  /// **'Plays once the App can reach the file'**
  String get aiDownloadPlaysIfReachable;

  /// No description provided for @aiDownloadNote.
  ///
  /// In en, this message translates to:
  /// **'The download service fetches and keeps the file on its side. It takes no space on this device.'**
  String get aiDownloadNote;

  /// No description provided for @aiDownloadStart.
  ///
  /// In en, this message translates to:
  /// **'Let the service download'**
  String get aiDownloadStart;

  /// No description provided for @aiDownloadStartSize.
  ///
  /// In en, this message translates to:
  /// **'Let the service download · about {size}'**
  String aiDownloadStartSize(String size);

  /// No description provided for @aiDownloadTv.
  ///
  /// In en, this message translates to:
  /// **'Let the service download it to watch on TV'**
  String get aiDownloadTv;

  /// No description provided for @aiDownloadRequest.
  ///
  /// In en, this message translates to:
  /// **'Download “{title}”'**
  String aiDownloadRequest(String title);

  /// No description provided for @aiDownloadRequestQuality.
  ///
  /// In en, this message translates to:
  /// **'Download “{title}” in {quality}'**
  String aiDownloadRequestQuality(String title, String quality);

  /// No description provided for @aiDownloadHandedOver.
  ///
  /// In en, this message translates to:
  /// **'The download service has it now.'**
  String get aiDownloadHandedOver;

  /// No description provided for @aiDownloadQueued.
  ///
  /// In en, this message translates to:
  /// **'Waiting at the download service'**
  String get aiDownloadQueued;

  /// No description provided for @aiDownloadRunning.
  ///
  /// In en, this message translates to:
  /// **'The download service is downloading'**
  String get aiDownloadRunning;

  /// No description provided for @aiDownloadRunningPercent.
  ///
  /// In en, this message translates to:
  /// **'The download service is downloading: {percent}'**
  String aiDownloadRunningPercent(String percent);

  /// No description provided for @aiDownloadFinishing.
  ///
  /// In en, this message translates to:
  /// **'Almost done, putting the file together'**
  String get aiDownloadFinishing;

  /// No description provided for @aiDownloadSince.
  ///
  /// In en, this message translates to:
  /// **'Started {time}'**
  String aiDownloadSince(String time);

  /// No description provided for @aiDownloadKeepsGoing.
  ///
  /// In en, this message translates to:
  /// **'The download service keeps going, even when you close the App.'**
  String get aiDownloadKeepsGoing;

  /// No description provided for @aiDownloadCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel download'**
  String get aiDownloadCancel;

  /// No description provided for @aiDownloadCannotCancel.
  ///
  /// In en, this message translates to:
  /// **'To stop it, go to the download service.'**
  String get aiDownloadCannotCancel;

  /// No description provided for @aiDownloadUnreachable.
  ///
  /// In en, this message translates to:
  /// **'The download service is not answering. The App will try again shortly.'**
  String get aiDownloadUnreachable;

  /// No description provided for @aiDownloadSearching.
  ///
  /// In en, this message translates to:
  /// **'Downloaded, looking for the file'**
  String get aiDownloadSearching;

  /// No description provided for @aiDownloadReady.
  ///
  /// In en, this message translates to:
  /// **'Ready to play'**
  String get aiDownloadReady;

  /// No description provided for @aiDownloadMissing.
  ///
  /// In en, this message translates to:
  /// **'Downloaded, but not playable here yet'**
  String get aiDownloadMissing;

  /// No description provided for @aiDownloadMissingHelp.
  ///
  /// In en, this message translates to:
  /// **'The file is with the download service, and none of your sources has it. Add the folder that holds it as a source to play it here.'**
  String get aiDownloadMissingHelp;

  /// No description provided for @aiDownloadMissingTvHelp.
  ///
  /// In en, this message translates to:
  /// **'The file is with the download service, and none of your sources has it. Add the folder that holds it as a source in OpenPlayX on a phone or computer.'**
  String get aiDownloadMissingTvHelp;

  /// No description provided for @aiDownloadAddSource.
  ///
  /// In en, this message translates to:
  /// **'Add source'**
  String get aiDownloadAddSource;

  /// No description provided for @aiDownloadSearchAgain.
  ///
  /// In en, this message translates to:
  /// **'Look again'**
  String get aiDownloadSearchAgain;

  /// No description provided for @aiDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Download failed'**
  String get aiDownloadFailed;

  /// No description provided for @aiDownloadFailedHelp.
  ///
  /// In en, this message translates to:
  /// **'The download service could not get the video from {platform}. You can try again later.'**
  String aiDownloadFailedHelp(String platform);

  /// No description provided for @aiDownloadNoSpace.
  ///
  /// In en, this message translates to:
  /// **'The download service is out of space'**
  String get aiDownloadNoSpace;

  /// No description provided for @aiDownloadNoSpaceHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose a smaller quality, or free up some space there.'**
  String get aiDownloadNoSpaceHelp;

  /// No description provided for @aiDownloadUseQuality.
  ///
  /// In en, this message translates to:
  /// **'Use {quality} · about {size}'**
  String aiDownloadUseQuality(String quality, String size);

  /// No description provided for @aiDownloadOtherQuality.
  ///
  /// In en, this message translates to:
  /// **'Other quality'**
  String get aiDownloadOtherQuality;

  /// No description provided for @aiDownloadCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get aiDownloadCancelled;

  /// No description provided for @aiDownloadCancelledHelp.
  ///
  /// In en, this message translates to:
  /// **'The download service stopped it.'**
  String get aiDownloadCancelledHelp;

  /// No description provided for @aiDownloadInterrupted.
  ///
  /// In en, this message translates to:
  /// **'Interrupted'**
  String get aiDownloadInterrupted;

  /// No description provided for @aiDownloadInterruptedHelp.
  ///
  /// In en, this message translates to:
  /// **'The download service restarted or removed this download. Start it again.'**
  String get aiDownloadInterruptedHelp;

  /// No description provided for @aiDownloadAgain.
  ///
  /// In en, this message translates to:
  /// **'Download again'**
  String get aiDownloadAgain;

  /// No description provided for @aiDownloadLive.
  ///
  /// In en, this message translates to:
  /// **'The download service cannot download live streams.'**
  String get aiDownloadLive;

  /// No description provided for @aiDownloadPlaylist.
  ///
  /// In en, this message translates to:
  /// **'This is a playlist. Choose one of its videos.'**
  String get aiDownloadPlaylist;

  /// No description provided for @aiDownloadTooLong.
  ///
  /// In en, this message translates to:
  /// **'The video is longer than the download service allows.'**
  String get aiDownloadTooLong;

  /// No description provided for @aiDownloadTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The file is larger than the download service allows.'**
  String get aiDownloadTooLarge;

  /// No description provided for @aiDownloadUnsupported.
  ///
  /// In en, this message translates to:
  /// **'The download service does not support this video.'**
  String get aiDownloadUnsupported;

  /// No description provided for @aiDownloadBusy.
  ///
  /// In en, this message translates to:
  /// **'The download service is full. Try again when a download has finished.'**
  String get aiDownloadBusy;

  /// No description provided for @aiDownloadServiceGone.
  ///
  /// In en, this message translates to:
  /// **'This download service is no longer connected.'**
  String get aiDownloadServiceGone;

  /// No description provided for @aiDownloadNoService.
  ///
  /// In en, this message translates to:
  /// **'No download service available'**
  String get aiDownloadNoService;

  /// No description provided for @aiDownloadNoServiceHelp.
  ///
  /// In en, this message translates to:
  /// **'Connect one to download videos remotely.'**
  String get aiDownloadNoServiceHelp;

  /// No description provided for @aiDownloadNoServiceTvHelp.
  ///
  /// In en, this message translates to:
  /// **'Connect one in OpenPlayX on a phone or computer to download videos and watch them on TV.'**
  String get aiDownloadNoServiceTvHelp;

  /// No description provided for @aiDownloadConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get aiDownloadConnect;

  /// No description provided for @aiDownloadNeedsAuth.
  ///
  /// In en, this message translates to:
  /// **'The download service needs authorization'**
  String get aiDownloadNeedsAuth;

  /// No description provided for @aiDownloadNeedsAuthHelp.
  ///
  /// In en, this message translates to:
  /// **'Authorize it, then download again.'**
  String get aiDownloadNeedsAuthHelp;

  /// No description provided for @aiDownloadAuthorize.
  ///
  /// In en, this message translates to:
  /// **'Authorize'**
  String get aiDownloadAuthorize;

  /// No description provided for @aiDownloadServiceOffline.
  ///
  /// In en, this message translates to:
  /// **'Cannot reach the download service'**
  String get aiDownloadServiceOffline;

  /// No description provided for @aiDownloadServiceOfflineHelp.
  ///
  /// In en, this message translates to:
  /// **'It may be switched off, or this device is not on its network.'**
  String get aiDownloadServiceOfflineHelp;

  /// No description provided for @aiDownloadTasks.
  ///
  /// In en, this message translates to:
  /// **'Remote downloads'**
  String get aiDownloadTasks;

  /// No description provided for @aiDownloadTasksEmpty.
  ///
  /// In en, this message translates to:
  /// **'No remote downloads yet'**
  String get aiDownloadTasksEmpty;

  /// No description provided for @aiDownloadTasksActive.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get aiDownloadTasksActive;

  /// No description provided for @aiDownloadTasksEnded.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get aiDownloadTasksEnded;

  /// No description provided for @aiResultPages.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get aiResultPages;

  /// No description provided for @aiResultFiles.
  ///
  /// In en, this message translates to:
  /// **'Files in your sources'**
  String get aiResultFiles;

  /// No description provided for @aiResultVideos.
  ///
  /// In en, this message translates to:
  /// **'Videos online'**
  String get aiResultVideos;

  /// No description provided for @aiSourceNoAnswer.
  ///
  /// In en, this message translates to:
  /// **'“{source}” did not respond, so some results may be missing.'**
  String aiSourceNoAnswer(String source);

  /// No description provided for @aiRetrySource.
  ///
  /// In en, this message translates to:
  /// **'Try this source again'**
  String get aiRetrySource;

  /// No description provided for @aiWebQuotaReached.
  ///
  /// In en, this message translates to:
  /// **'Today’s web searches are used up. You can search again tomorrow.'**
  String get aiWebQuotaReached;

  /// No description provided for @aiTryAnother.
  ///
  /// In en, this message translates to:
  /// **'Try asking another way:'**
  String get aiTryAnother;

  /// No description provided for @aiSuggestWeb.
  ///
  /// In en, this message translates to:
  /// **'Find some open-source short films online'**
  String get aiSuggestWeb;

  /// No description provided for @aiVersionProgress.
  ///
  /// In en, this message translates to:
  /// **'Watched {position} of {duration} min'**
  String aiVersionProgress(int position, int duration);

  /// No description provided for @aiToolCallsSummary.
  ///
  /// In en, this message translates to:
  /// **'Tool calls · {count}'**
  String aiToolCallsSummary(int count);

  /// No description provided for @aiReasoningDetails.
  ///
  /// In en, this message translates to:
  /// **'Reasoning'**
  String get aiReasoningDetails;

  /// No description provided for @deviceEnrollmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Set up this device'**
  String get deviceEnrollmentTitle;

  /// No description provided for @deviceEnrollmentCount.
  ///
  /// In en, this message translates to:
  /// **'Devices: {used}/{limit}'**
  String deviceEnrollmentCount(int used, int limit);

  /// No description provided for @deviceEnrollmentFull.
  ///
  /// In en, this message translates to:
  /// **'Your device limit has been reached. Select a device to sign out and replace with this one.'**
  String get deviceEnrollmentFull;

  /// No description provided for @deviceEnrollmentAvailable.
  ///
  /// In en, this message translates to:
  /// **'You can continue on this device, or select an old device to replace.'**
  String get deviceEnrollmentAvailable;

  /// No description provided for @deviceEnrollmentReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace selected device and continue'**
  String get deviceEnrollmentReplace;

  /// No description provided for @deviceEnrollmentContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue on this device'**
  String get deviceEnrollmentContinue;

  /// No description provided for @deviceEnrollmentConfirm.
  ///
  /// In en, this message translates to:
  /// **'The selected device will be signed out and lose access. Its watch history stays, and this device will use its watch group.'**
  String get deviceEnrollmentConfirm;

  /// No description provided for @deviceEnrollmentAuthRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in again with a space administrator account to manage devices.'**
  String get deviceEnrollmentAuthRequired;

  /// No description provided for @deviceEnrollmentRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh devices'**
  String get deviceEnrollmentRefresh;

  /// No description provided for @spaceAutomaticSync.
  ///
  /// In en, this message translates to:
  /// **'Automatic sync is on'**
  String get spaceAutomaticSync;

  /// No description provided for @spaceAutomaticSyncHint.
  ///
  /// In en, this message translates to:
  /// **'Changes sync automatically in the background.'**
  String get spaceAutomaticSyncHint;

  /// No description provided for @spaceSyncWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting to sync'**
  String get spaceSyncWaiting;

  /// No description provided for @spaceSyncWorking.
  ///
  /// In en, this message translates to:
  /// **'Syncing'**
  String get spaceSyncWorking;

  /// No description provided for @pairingDeviceHeading.
  ///
  /// In en, this message translates to:
  /// **'Add a viewing device'**
  String get pairingDeviceHeading;

  /// No description provided for @pairingDevicePrepare.
  ///
  /// In en, this message translates to:
  /// **'On the new device, choose Join an existing space and leave the QR code on screen.'**
  String get pairingDevicePrepare;

  /// No description provided for @pairingDeviceReview.
  ///
  /// In en, this message translates to:
  /// **'Check the device name and choose its watch group. It joins only after you confirm.'**
  String get pairingDeviceReview;

  /// No description provided for @pairingConnectorHeading.
  ///
  /// In en, this message translates to:
  /// **'Connect your media services'**
  String get pairingConnectorHeading;

  /// No description provided for @pairingConnectorPrepare.
  ///
  /// In en, this message translates to:
  /// **'In the Connector manager, open Settings → Space binding → Create pairing code. Keep the code on screen.'**
  String get pairingConnectorPrepare;

  /// No description provided for @pairingConnectorReview.
  ///
  /// In en, this message translates to:
  /// **'Check the Connector name before confirming. Its published media services will then be available to this Space.'**
  String get pairingConnectorReview;

  /// No description provided for @pairingPrepare.
  ///
  /// In en, this message translates to:
  /// **'Prepare on the other device'**
  String get pairingPrepare;

  /// No description provided for @pairingConfirm.
  ///
  /// In en, this message translates to:
  /// **'Review before confirming'**
  String get pairingConfirm;

  /// No description provided for @pairingManual.
  ///
  /// In en, this message translates to:
  /// **'Enter a pairing code instead'**
  String get pairingManual;

  /// No description provided for @pairingCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the 10-character code shown on the other device, or paste its pairing link. The other device shows how long the code is valid; if it expires, generate a new code there.'**
  String get pairingCodeHint;

  /// No description provided for @pairingReview.
  ///
  /// In en, this message translates to:
  /// **'Next: review details'**
  String get pairingReview;

  /// No description provided for @pairingScanHint.
  ///
  /// In en, this message translates to:
  /// **'Scan the QR code shown on the other device. You will review the details before anything is added.'**
  String get pairingScanHint;

  /// No description provided for @billingPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get billingPrivacyPolicy;

  /// No description provided for @billingTermsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get billingTermsOfUse;

  /// No description provided for @accountDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get accountDeleteTitle;

  /// No description provided for @accountDeleteDescription.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete your account and sign out across devices.'**
  String get accountDeleteDescription;

  /// No description provided for @accountDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Your OpenPlayX account will be permanently deleted and signed out on all devices. Cancel any active subscription separately in the App Store, Google Play, or on the website where you subscribed.'**
  String get accountDeleteConfirmBody;

  /// No description provided for @accountDeleteConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get accountDeleteConfirmAction;

  /// No description provided for @accountDeleteSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'To protect your account, sign in to it again. It will be deleted right after you sign in.'**
  String get accountDeleteSignInAgain;

  /// No description provided for @spacePasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Space password'**
  String get spacePasswordTitle;

  /// No description provided for @spacePasswordSetup.
  ///
  /// In en, this message translates to:
  /// **'Set space password'**
  String get spacePasswordSetup;

  /// No description provided for @spacePasswordUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock space'**
  String get spacePasswordUnlock;

  /// No description provided for @spacePasswordChange.
  ///
  /// In en, this message translates to:
  /// **'Change space password'**
  String get spacePasswordChange;

  /// No description provided for @spacePasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Optional. Use at least 12 characters to unlock supported saved service credentials on new devices. Your space password is not sent to the server.'**
  String get spacePasswordHint;

  /// No description provided for @spacePasswordUnlockHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your space password once to unlock saved service passwords on this device.'**
  String get spacePasswordUnlockHint;

  /// No description provided for @spacePasswordConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm space password'**
  String get spacePasswordConfirm;

  /// No description provided for @spacePasswordPrevious.
  ///
  /// In en, this message translates to:
  /// **'Current space password'**
  String get spacePasswordPrevious;

  /// No description provided for @spacePasswordInvalid.
  ///
  /// In en, this message translates to:
  /// **'The password is incorrect, or the encrypted backup has changed. Please try again.'**
  String get spacePasswordInvalid;

  /// No description provided for @spacePasswordLength.
  ///
  /// In en, this message translates to:
  /// **'Use at least 12 characters and no more than 1,024 bytes (UTF-8).'**
  String get spacePasswordLength;

  /// No description provided for @spacePasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'The passwords do not match.'**
  String get spacePasswordMismatch;

  /// No description provided for @spacePasswordForgot.
  ///
  /// In en, this message translates to:
  /// **'Forgot space password'**
  String get spacePasswordForgot;

  /// No description provided for @spacePasswordReset.
  ///
  /// In en, this message translates to:
  /// **'Reset space password'**
  String get spacePasswordReset;

  /// No description provided for @spacePasswordResetWarning.
  ///
  /// In en, this message translates to:
  /// **'Resetting replaces the encryption key. Saved encrypted service credentials will need to be entered again; library and watch history remain. You must sign in to the linked email account again.'**
  String get spacePasswordResetWarning;

  /// No description provided for @spacePasswordLegacyMissing.
  ///
  /// In en, this message translates to:
  /// **'This device does not hold the existing encryption key. Get access from an existing device, or reset with your linked email account and enter service credentials again.'**
  String get spacePasswordLegacyMissing;

  /// No description provided for @spacePasswordFailed.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again. If another device changed the password, reopen this page.'**
  String get spacePasswordFailed;

  /// No description provided for @spacePasswordRemember.
  ///
  /// In en, this message translates to:
  /// **'Keep this password. There is no separate recovery key. If no device can unlock the space, a linked email account can reset it, but saved service credentials must be entered again.'**
  String get spacePasswordRemember;

  /// No description provided for @spacePasswordSpaceId.
  ///
  /// In en, this message translates to:
  /// **'Space ID'**
  String get spacePasswordSpaceId;

  /// No description provided for @spacePasswordRecoverHint.
  ///
  /// In en, this message translates to:
  /// **'If you linked an email, sign in with it. Otherwise, enter the Space ID and space password. Find the Space ID in Space settings.'**
  String get spacePasswordRecoverHint;

  /// No description provided for @spacePasswordLegacyRecovery.
  ///
  /// In en, this message translates to:
  /// **'Legacy recovery key'**
  String get spacePasswordLegacyRecovery;

  /// No description provided for @spacePasswordSkip.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get spacePasswordSkip;

  /// No description provided for @spacePasswordSkipHint.
  ///
  /// In en, this message translates to:
  /// **'New devices need a password or token for each service. This device can remember them.'**
  String get spacePasswordSkipHint;

  /// No description provided for @extLocalToken.
  ///
  /// In en, this message translates to:
  /// **'Token on this device'**
  String get extLocalToken;

  /// No description provided for @extLocalTokenHint.
  ///
  /// In en, this message translates to:
  /// **'This token stays on this device. You can use the service without your space password.'**
  String get extLocalTokenHint;

  /// No description provided for @spacePasswordAnonymousSkipHint.
  ///
  /// In en, this message translates to:
  /// **'Without linked email or a space password, losing all joined devices means this space cannot be recovered. You can link email later in space settings.'**
  String get spacePasswordAnonymousSkipHint;

  /// No description provided for @sourceAuthentication.
  ///
  /// In en, this message translates to:
  /// **'Authentication'**
  String get sourceAuthentication;

  /// No description provided for @sourceAccountAndPassword.
  ///
  /// In en, this message translates to:
  /// **'Username and password'**
  String get sourceAccountAndPassword;

  /// No description provided for @sourceReuseSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Use the saved sign-in for {host}?'**
  String sourceReuseSignInTitle(String host);

  /// No description provided for @sourceReuseSignInHelp.
  ///
  /// In en, this message translates to:
  /// **'The address points to another host, or the connection method changed. If this is still your own server, keep the current sign-in. If you are not sure, enter the password again.'**
  String get sourceReuseSignInHelp;

  /// No description provided for @sourceReuseSignInUse.
  ///
  /// In en, this message translates to:
  /// **'Keep the sign-in'**
  String get sourceReuseSignInUse;

  /// No description provided for @sourceReuseSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'Enter password'**
  String get sourceReuseSignInAgain;

  /// No description provided for @errPasswordForNewAddress.
  ///
  /// In en, this message translates to:
  /// **'No saved sign-in works at this address. Enter the password, then connect.'**
  String get errPasswordForNewAddress;

  /// No description provided for @sourceGuestAccess.
  ///
  /// In en, this message translates to:
  /// **'Guest access'**
  String get sourceGuestAccess;

  /// No description provided for @sourceAddressDnsFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not resolve this hostname. Check the spelling or try the server IP address.'**
  String get sourceAddressDnsFailed;

  /// No description provided for @sourceAddressProtocolMismatch.
  ///
  /// In en, this message translates to:
  /// **'This address did not respond as the selected source type. Check the address and port.'**
  String get sourceAddressProtocolMismatch;

  /// No description provided for @sourceSftpFingerprint.
  ///
  /// In en, this message translates to:
  /// **'SSH host key fingerprint (optional)'**
  String get sourceSftpFingerprint;

  /// No description provided for @sourceSftpFingerprintInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an OpenSSH SHA256 host key fingerprint.'**
  String get sourceSftpFingerprintInvalid;

  /// No description provided for @sourceSftpFingerprintMismatch.
  ///
  /// In en, this message translates to:
  /// **'The SSH host key does not match the configured fingerprint. Verify the server identity.'**
  String get sourceSftpFingerprintMismatch;

  /// No description provided for @flowNext.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get flowNext;

  /// No description provided for @flowDetails.
  ///
  /// In en, this message translates to:
  /// **'Learn more'**
  String get flowDetails;

  /// No description provided for @flowEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'What’s your email?'**
  String get flowEmailTitle;

  /// No description provided for @flowEmailHint.
  ///
  /// In en, this message translates to:
  /// **'We’ll email you a verification code.'**
  String get flowEmailHint;

  /// No description provided for @flowCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Check your email'**
  String get flowCodeTitle;

  /// No description provided for @flowAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a login password'**
  String get flowAccountTitle;

  /// No description provided for @flowAccountHint.
  ///
  /// In en, this message translates to:
  /// **'At least 12 characters, to sign in to your account.'**
  String get flowAccountHint;

  /// No description provided for @flowSyncTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync your service passwords?'**
  String get flowSyncTitle;

  /// No description provided for @flowSyncHint.
  ///
  /// In en, this message translates to:
  /// **'Used to recover this space and unlock saved service credentials on new devices—separate from your email login password.'**
  String get flowSyncHint;

  /// No description provided for @flowEnableSync.
  ///
  /// In en, this message translates to:
  /// **'Enable password sync'**
  String get flowEnableSync;

  /// No description provided for @flowNewTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a space password'**
  String get flowNewTitle;

  /// No description provided for @flowNewHint.
  ///
  /// In en, this message translates to:
  /// **'At least 12 characters. Used for space recovery on new devices, separate from your email login password.'**
  String get flowNewHint;

  /// No description provided for @flowConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter it once more'**
  String get flowConfirmTitle;

  /// No description provided for @flowConfirmHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your new space password again.'**
  String get flowConfirmHint;

  /// No description provided for @flowUnlockTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock saved service passwords'**
  String get flowUnlockTitle;

  /// No description provided for @flowUnlockHint.
  ///
  /// In en, this message translates to:
  /// **'You only need to unlock once on this device.'**
  String get flowUnlockHint;

  /// No description provided for @flowCurrentTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your current space password'**
  String get flowCurrentTitle;

  /// No description provided for @flowCurrentHint.
  ///
  /// In en, this message translates to:
  /// **'Verify it, then choose a new password.'**
  String get flowCurrentHint;

  /// No description provided for @flowResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Start password sync again?'**
  String get flowResetTitle;

  /// No description provided for @flowResetHint.
  ///
  /// In en, this message translates to:
  /// **'You’ll need to enter service passwords again. Your library and watch history stay.'**
  String get flowResetHint;

  /// No description provided for @flowResetContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue to verify account'**
  String get flowResetContinue;

  /// No description provided for @flowResetVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify your email account'**
  String get flowResetVerify;

  /// No description provided for @flowResetVerifyHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your account login password.'**
  String get flowResetVerifyHint;

  /// No description provided for @flowSpaceIdTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your space ID'**
  String get flowSpaceIdTitle;

  /// No description provided for @flowSpaceIdHint.
  ///
  /// In en, this message translates to:
  /// **'Find it in Space settings on your original device.'**
  String get flowSpaceIdHint;

  /// No description provided for @flowPasswordSaved.
  ///
  /// In en, this message translates to:
  /// **'Password sync enabled'**
  String get flowPasswordSaved;

  /// No description provided for @flowPasswordChanged.
  ///
  /// In en, this message translates to:
  /// **'Space password changed'**
  String get flowPasswordChanged;

  /// No description provided for @flowPasswordReset.
  ///
  /// In en, this message translates to:
  /// **'Space password reset'**
  String get flowPasswordReset;

  /// No description provided for @flowPasswordUnlocked.
  ///
  /// In en, this message translates to:
  /// **'This device is unlocked'**
  String get flowPasswordUnlocked;

  /// No description provided for @flowAnonymousWarning.
  ///
  /// In en, this message translates to:
  /// **'If you skip the password, keep a joined device. Without email or a password, losing all devices means you cannot recover this space.'**
  String get flowAnonymousWarning;

  /// No description provided for @flowNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get flowNotNow;

  /// No description provided for @flowStep.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String flowStep(int current, int total);

  /// No description provided for @flowSyncOff.
  ///
  /// In en, this message translates to:
  /// **'Password sync off'**
  String get flowSyncOff;

  /// No description provided for @flowSyncOn.
  ///
  /// In en, this message translates to:
  /// **'Password sync on'**
  String get flowSyncOn;

  /// No description provided for @flowDeviceLocked.
  ///
  /// In en, this message translates to:
  /// **'Unlock on this device'**
  String get flowDeviceLocked;

  /// No description provided for @spaceHomeIdentity.
  ///
  /// In en, this message translates to:
  /// **'My space'**
  String get spaceHomeIdentity;

  /// No description provided for @spaceHomeDaily.
  ///
  /// In en, this message translates to:
  /// **'Use on your devices'**
  String get spaceHomeDaily;

  /// No description provided for @spaceHomeManage.
  ///
  /// In en, this message translates to:
  /// **'Manage your space'**
  String get spaceHomeManage;

  /// No description provided for @spaceHomeDevicesHint.
  ///
  /// In en, this message translates to:
  /// **'View devices in this space'**
  String get spaceHomeDevicesHint;

  /// No description provided for @spaceHomeMediaHint.
  ///
  /// In en, this message translates to:
  /// **'Choose media sources to share and browse shared media'**
  String get spaceHomeMediaHint;

  /// No description provided for @spaceHomeRemoteHint.
  ///
  /// In en, this message translates to:
  /// **'Manage home Connectors, shared services and Relay usage'**
  String get spaceHomeRemoteHint;

  /// No description provided for @spaceHomeAccountHint.
  ///
  /// In en, this message translates to:
  /// **'Manage email and sign-in'**
  String get spaceHomeAccountHint;

  /// No description provided for @spaceRemotePurpose.
  ///
  /// In en, this message translates to:
  /// **'Reach home services while away'**
  String get spaceRemotePurpose;

  /// No description provided for @spaceRemoteHint.
  ///
  /// In en, this message translates to:
  /// **'Bind your home Connector, then use the services it publishes.'**
  String get spaceRemoteHint;

  /// No description provided for @spaceConnectorMeaning.
  ///
  /// In en, this message translates to:
  /// **'Connector connects to your home services'**
  String get spaceConnectorMeaning;

  /// No description provided for @spaceConnectorMeaningHint.
  ///
  /// In en, this message translates to:
  /// **'Connects home services such as your NAS to this space.'**
  String get spaceConnectorMeaningHint;

  /// No description provided for @spaceRelayMeaning.
  ///
  /// In en, this message translates to:
  /// **'Relay provides the remote path'**
  String get spaceRelayMeaning;

  /// No description provided for @spaceRelayMeaningHint.
  ///
  /// In en, this message translates to:
  /// **'Forwards connections between the app and Connector; the node is selected automatically.'**
  String get spaceRelayMeaningHint;

  /// No description provided for @spaceRemoteEmpty.
  ///
  /// In en, this message translates to:
  /// **'No home device connected yet'**
  String get spaceRemoteEmpty;

  /// No description provided for @spaceRemoteEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Follow the steps below to install and bind Connector on your home computer or NAS.'**
  String get spaceRemoteEmptyHint;

  /// No description provided for @spaceDiagramPhone.
  ///
  /// In en, this message translates to:
  /// **'Your phone'**
  String get spaceDiagramPhone;

  /// No description provided for @spaceDiagramForward.
  ///
  /// In en, this message translates to:
  /// **'Remote forwarding'**
  String get spaceDiagramForward;

  /// No description provided for @spaceDiagramHome.
  ///
  /// In en, this message translates to:
  /// **'At home'**
  String get spaceDiagramHome;

  /// No description provided for @spaceDiagramConnect.
  ///
  /// In en, this message translates to:
  /// **'Connects services'**
  String get spaceDiagramConnect;

  /// No description provided for @spaceDiagramServices.
  ///
  /// In en, this message translates to:
  /// **'Home services'**
  String get spaceDiagramServices;

  /// No description provided for @spaceDiagramAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Relay node is selected automatically'**
  String get spaceDiagramAutomatic;

  /// No description provided for @spaceDiagramAccessible.
  ///
  /// In en, this message translates to:
  /// **'Remote access: your phone app connects through Relay to your home Connector to access files or use download services. The Relay node is selected automatically.'**
  String get spaceDiagramAccessible;

  /// No description provided for @spaceDiagramExamples.
  ///
  /// In en, this message translates to:
  /// **'Files / Media / Downloads'**
  String get spaceDiagramExamples;

  /// No description provided for @spaceConnectorDownload.
  ///
  /// In en, this message translates to:
  /// **'Download and install Connector'**
  String get spaceConnectorDownload;

  /// No description provided for @spaceConnectorDownloadStep.
  ///
  /// In en, this message translates to:
  /// **'1. Download and install Connector'**
  String get spaceConnectorDownloadStep;

  /// No description provided for @spaceConnectorBindStep.
  ///
  /// In en, this message translates to:
  /// **'2. Bind to this Space'**
  String get spaceConnectorBindStep;

  /// No description provided for @spaceConnectorDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the download page. Please try again.'**
  String get spaceConnectorDownloadFailed;

  /// No description provided for @spaceConnectorAdd.
  ///
  /// In en, this message translates to:
  /// **'Add Connector'**
  String get spaceConnectorAdd;

  /// No description provided for @spaceAddDeviceHint.
  ///
  /// In en, this message translates to:
  /// **'Scan the QR code shown on the new device.'**
  String get spaceAddDeviceHint;

  /// No description provided for @spaceReviewDevice.
  ///
  /// In en, this message translates to:
  /// **'Review device'**
  String get spaceReviewDevice;

  /// No description provided for @spaceDeviceGroupQuestion.
  ///
  /// In en, this message translates to:
  /// **'Which group should this device use?'**
  String get spaceDeviceGroupQuestion;

  /// No description provided for @spaceDeviceNewGroup.
  ///
  /// In en, this message translates to:
  /// **'Create a watch group'**
  String get spaceDeviceNewGroup;

  /// No description provided for @spaceDeviceConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm and add device'**
  String get spaceDeviceConfirm;

  /// No description provided for @spaceDeviceApproved.
  ///
  /// In en, this message translates to:
  /// **'Device approved. It will join automatically.'**
  String get spaceDeviceApproved;

  /// No description provided for @syncSpaceJoining.
  ///
  /// In en, this message translates to:
  /// **'Approval received. Setting up this device…'**
  String get syncSpaceJoining;

  /// No description provided for @spacePairingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This request is no longer available. Ask the new device for a fresh code.'**
  String get spacePairingUnavailable;

  /// No description provided for @spacePairingKeyMismatch.
  ///
  /// In en, this message translates to:
  /// **'The QR code and request do not match. Ask the new device for a fresh code.'**
  String get spacePairingKeyMismatch;

  /// No description provided for @spaceRemoteStatusUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load Connector status'**
  String get spaceRemoteStatusUnavailable;

  /// No description provided for @spaceRemoteNoPublishedServices.
  ///
  /// In en, this message translates to:
  /// **'No active services'**
  String get spaceRemoteNoPublishedServices;

  /// No description provided for @spaceRemoteServicesPublished.
  ///
  /// In en, this message translates to:
  /// **'Home services published'**
  String get spaceRemoteServicesPublished;

  /// No description provided for @spaceRemotePublishedHint.
  ///
  /// In en, this message translates to:
  /// **'Test a published service from another network to check remote access.'**
  String get spaceRemotePublishedHint;

  /// No description provided for @spaceRemoteSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Set up a Connector'**
  String get spaceRemoteSetupTitle;

  /// No description provided for @spaceRemoteInstallStepHint.
  ///
  /// In en, this message translates to:
  /// **'Install and start Connector on a device that stays on at home.'**
  String get spaceRemoteInstallStepHint;

  /// No description provided for @spaceRemoteBindStepHint.
  ///
  /// In en, this message translates to:
  /// **'Scan the QR code or enter the pairing code shown by Connector.'**
  String get spaceRemoteBindStepHint;

  /// No description provided for @spaceRemotePublishStep.
  ///
  /// In en, this message translates to:
  /// **'3. Publish a service'**
  String get spaceRemotePublishStep;

  /// No description provided for @spaceRemotePublishStepHint.
  ///
  /// In en, this message translates to:
  /// **'In the Connector manager, add and enable the services you want to share. Then refresh this page.'**
  String get spaceRemotePublishStepHint;

  /// No description provided for @spaceRemoteHowItWorks.
  ///
  /// In en, this message translates to:
  /// **'How remote access works'**
  String get spaceRemoteHowItWorks;

  /// No description provided for @spaceRemoteMediaAccess.
  ///
  /// In en, this message translates to:
  /// **'Media access'**
  String get spaceRemoteMediaAccess;

  /// No description provided for @spaceRemoteMediaAccessHint.
  ///
  /// In en, this message translates to:
  /// **'Play from your library as usual. OpenPlayX uses a direct connection when available and Relay for published sources when needed.'**
  String get spaceRemoteMediaAccessHint;

  /// No description provided for @spaceRemoteServiceAccess.
  ///
  /// In en, this message translates to:
  /// **'API / MCP access'**
  String get spaceRemoteServiceAccess;

  /// No description provided for @spaceRemoteServiceAccessHint.
  ///
  /// In en, this message translates to:
  /// **'Open a published MCP service in Settings → Plugins → MCP extensions to check its connection.'**
  String get spaceRemoteServiceAccessHint;

  /// No description provided for @spaceRemoteOtherServices.
  ///
  /// In en, this message translates to:
  /// **'Other published services'**
  String get spaceRemoteOtherServices;

  /// No description provided for @spaceRemoteConnectorStatus.
  ///
  /// In en, this message translates to:
  /// **'Connector status'**
  String get spaceRemoteConnectorStatus;

  /// No description provided for @spaceRemoteNoRelayReport.
  ///
  /// In en, this message translates to:
  /// **'No Relay connection reported yet.'**
  String get spaceRemoteNoRelayReport;

  /// No description provided for @spaceRemoteLastRelayReport.
  ///
  /// In en, this message translates to:
  /// **'Last Relay report {time}'**
  String spaceRemoteLastRelayReport(String time);

  /// No description provided for @diagTitle.
  ///
  /// In en, this message translates to:
  /// **'Diagnostics'**
  String get diagTitle;

  /// No description provided for @diagHealth.
  ///
  /// In en, this message translates to:
  /// **'System health'**
  String get diagHealth;

  /// No description provided for @diagChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get diagChecking;

  /// No description provided for @diagIssues.
  ///
  /// In en, this message translates to:
  /// **'Items needing attention: {count}'**
  String diagIssues(int count);

  /// No description provided for @diagNoIssues.
  ///
  /// In en, this message translates to:
  /// **'No issues in verified checks'**
  String get diagNoIssues;

  /// No description provided for @diagNoVerifiedIssues.
  ///
  /// In en, this message translates to:
  /// **'Waiting for verified results'**
  String get diagNoVerifiedIssues;

  /// No description provided for @diagLastChecked.
  ///
  /// In en, this message translates to:
  /// **'Checked {time}'**
  String diagLastChecked(String time);

  /// No description provided for @diagLastSync.
  ///
  /// In en, this message translates to:
  /// **'Last sync attempt: {time}'**
  String diagLastSync(String time);

  /// No description provided for @diagPlaybackIssue.
  ///
  /// In en, this message translates to:
  /// **'Playback and access'**
  String get diagPlaybackIssue;

  /// No description provided for @diagSources.
  ///
  /// In en, this message translates to:
  /// **'Media sources'**
  String get diagSources;

  /// No description provided for @diagSync.
  ///
  /// In en, this message translates to:
  /// **'Space sync'**
  String get diagSync;

  /// No description provided for @diagPlayerStorage.
  ///
  /// In en, this message translates to:
  /// **'Player and storage'**
  String get diagPlayerStorage;

  /// No description provided for @diagExternal.
  ///
  /// In en, this message translates to:
  /// **'AI and external services'**
  String get diagExternal;

  /// No description provided for @diagHealthy.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get diagHealthy;

  /// No description provided for @diagAttention.
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get diagAttention;

  /// No description provided for @diagUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get diagUnavailable;

  /// No description provided for @diagUnconfigured.
  ///
  /// In en, this message translates to:
  /// **'Not configured'**
  String get diagUnconfigured;

  /// No description provided for @diagUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get diagUnknown;

  /// No description provided for @diagRecorded.
  ///
  /// In en, this message translates to:
  /// **'Based on the latest status available to this device.'**
  String get diagRecorded;

  /// No description provided for @diagUnchecked.
  ///
  /// In en, this message translates to:
  /// **'The latest status has not been verified.'**
  String get diagUnchecked;

  /// No description provided for @diagTimeout.
  ///
  /// In en, this message translates to:
  /// **'The check timed out. Try again or review the connection settings.'**
  String get diagTimeout;

  /// No description provided for @diagCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'The check could not confirm a cause.'**
  String get diagCheckFailed;

  /// No description provided for @diagAccessDenied.
  ///
  /// In en, this message translates to:
  /// **'Access was denied. Review the source permissions or sign in again.'**
  String get diagAccessDenied;

  /// No description provided for @diagFileMissing.
  ///
  /// In en, this message translates to:
  /// **'The requested media could not be found.'**
  String get diagFileMissing;

  /// No description provided for @diagNoRoute.
  ///
  /// In en, this message translates to:
  /// **'The requested connection route is unavailable.'**
  String get diagNoRoute;

  /// No description provided for @diagSyncPending.
  ///
  /// In en, this message translates to:
  /// **'This device has changes waiting to sync.'**
  String get diagSyncPending;

  /// No description provided for @diagSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'The last sync reported a problem.'**
  String get diagSyncFailed;

  /// No description provided for @diagSpaceKey.
  ///
  /// In en, this message translates to:
  /// **'Unlock the Space on this device to sync protected data.'**
  String get diagSpaceKey;

  /// No description provided for @diagProfile.
  ///
  /// In en, this message translates to:
  /// **'The Relay profile could not be loaded or has expired.'**
  String get diagProfile;

  /// No description provided for @diagRelayConfigured.
  ///
  /// In en, this message translates to:
  /// **'A Relay route is configured. Live reachability has not been verified.'**
  String get diagRelayConfigured;

  /// No description provided for @diagPaymentIssue.
  ///
  /// In en, this message translates to:
  /// **'The subscription reported a payment issue.'**
  String get diagPaymentIssue;

  /// No description provided for @diagLowDisk.
  ///
  /// In en, this message translates to:
  /// **'Available device storage is low.'**
  String get diagLowDisk;

  /// No description provided for @diagUnknownDisk.
  ///
  /// In en, this message translates to:
  /// **'Playback is supported. Storage capacity is unavailable on this device.'**
  String get diagUnknownDisk;

  /// No description provided for @diagUnsupportedPlayer.
  ///
  /// In en, this message translates to:
  /// **'This device has no supported playback engine.'**
  String get diagUnsupportedPlayer;

  /// No description provided for @diagFolderReachable.
  ///
  /// In en, this message translates to:
  /// **'Could list the source folder using your current access.'**
  String get diagFolderReachable;

  /// No description provided for @diagConfiguredCount.
  ///
  /// In en, this message translates to:
  /// **'Configured: {count}'**
  String diagConfiguredCount(int count);

  /// No description provided for @diagPending.
  ///
  /// In en, this message translates to:
  /// **'Pending changes: {count}'**
  String diagPending(int count);

  /// No description provided for @diagDisk.
  ///
  /// In en, this message translates to:
  /// **'Available on this device: {amount} GB'**
  String diagDisk(String amount);

  /// No description provided for @diagQuota.
  ///
  /// In en, this message translates to:
  /// **'Relay allowance remaining: {amount} GB'**
  String diagQuota(String amount);

  /// No description provided for @diagSourceHint.
  ///
  /// In en, this message translates to:
  /// **'Folder checks are available for supported direct sources. Remote and cloud sources use their most recent recorded status.'**
  String get diagSourceHint;

  /// No description provided for @diagCheckFolder.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get diagCheckFolder;

  /// No description provided for @diagRetrySync.
  ///
  /// In en, this message translates to:
  /// **'Retry sync'**
  String get diagRetrySync;

  /// No description provided for @diagOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open related settings'**
  String get diagOpenSettings;

  /// No description provided for @diagTechnical.
  ///
  /// In en, this message translates to:
  /// **'Technical details'**
  String get diagTechnical;

  /// No description provided for @diagReport.
  ///
  /// In en, this message translates to:
  /// **'Report and feedback'**
  String get diagReport;

  /// No description provided for @diagReportHint.
  ///
  /// In en, this message translates to:
  /// **'Preview, copy, or attach a diagnostic report.'**
  String get diagReportHint;

  /// No description provided for @diagReportPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview report'**
  String get diagReportPreview;

  /// No description provided for @diagPrivacy.
  ///
  /// In en, this message translates to:
  /// **'The report includes check results and timestamps. It excludes source names, paths, addresses, credentials, and media content.'**
  String get diagPrivacy;

  /// No description provided for @diagEnvironment.
  ///
  /// In en, this message translates to:
  /// **'Include app and OS versions'**
  String get diagEnvironment;

  /// No description provided for @diagSaveReport.
  ///
  /// In en, this message translates to:
  /// **'Save JSON report'**
  String get diagSaveReport;

  /// No description provided for @diagExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not export the report. Try again.'**
  String get diagExportFailed;

  /// No description provided for @diagFeedbackPrivacy.
  ///
  /// In en, this message translates to:
  /// **'OpenPlayX sends your message and any selected report when you choose Send. Keep private details out of your message.'**
  String get diagFeedbackPrivacy;

  /// No description provided for @diagReproSteps.
  ///
  /// In en, this message translates to:
  /// **'Steps to reproduce (optional)'**
  String get diagReproSteps;

  /// No description provided for @diagAttach.
  ///
  /// In en, this message translates to:
  /// **'Attach diagnostic report'**
  String get diagAttach;

  /// No description provided for @diagLastObserved.
  ///
  /// In en, this message translates to:
  /// **'Last Relay report: {time}'**
  String diagLastObserved(String time);

  /// No description provided for @diagConnectorReported.
  ///
  /// In en, this message translates to:
  /// **'A Connector reported a Relay node. Live reachability has not been verified.'**
  String get diagConnectorReported;

  /// No description provided for @diagRecheckMedia.
  ///
  /// In en, this message translates to:
  /// **'Check this media again'**
  String get diagRecheckMedia;

  /// No description provided for @diagRetryPlayback.
  ///
  /// In en, this message translates to:
  /// **'Return and retry playback'**
  String get diagRetryPlayback;

  /// No description provided for @diagMediaAccess.
  ///
  /// In en, this message translates to:
  /// **'File access'**
  String get diagMediaAccess;

  /// No description provided for @diagDirectPath.
  ///
  /// In en, this message translates to:
  /// **'Direct path'**
  String get diagDirectPath;

  /// No description provided for @diagRelayPath.
  ///
  /// In en, this message translates to:
  /// **'Relay path'**
  String get diagRelayPath;

  /// No description provided for @diagDecoder.
  ///
  /// In en, this message translates to:
  /// **'Decoding'**
  String get diagDecoder;

  /// No description provided for @diagFileReachable.
  ///
  /// In en, this message translates to:
  /// **'The source listed this item or the device opened the local file.'**
  String get diagFileReachable;

  /// No description provided for @diagDirectReachable.
  ///
  /// In en, this message translates to:
  /// **'The direct endpoint answered with its paired identity.'**
  String get diagDirectReachable;

  /// No description provided for @diagDirectUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not verify the direct endpoint from this device.'**
  String get diagDirectUnavailable;

  /// No description provided for @diagRelayEntryReachable.
  ///
  /// In en, this message translates to:
  /// **'The Relay entry passed the TLS check. Media access still needs verification.'**
  String get diagRelayEntryReachable;

  /// No description provided for @diagRelayEntryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The Relay entry could not be reached or verified.'**
  String get diagRelayEntryUnavailable;

  /// No description provided for @diagConnectorRecent.
  ///
  /// In en, this message translates to:
  /// **'The Connector recently reported its Relay node.'**
  String get diagConnectorRecent;

  /// No description provided for @diagConnectorStale.
  ///
  /// In en, this message translates to:
  /// **'A Connector has not reported its Relay node recently. Check the server if playback is affected.'**
  String get diagConnectorStale;

  /// No description provided for @diagSyncConflict.
  ///
  /// In en, this message translates to:
  /// **'A configuration change conflicts with another change. Review it in Space sync.'**
  String get diagSyncConflict;

  /// No description provided for @diagCodecUnverified.
  ///
  /// In en, this message translates to:
  /// **'Codec compatibility can only be verified by opening the media in the player.'**
  String get diagCodecUnverified;

  /// No description provided for @diagCompatibilityTried.
  ///
  /// In en, this message translates to:
  /// **'The player already tried a second decoding engine.'**
  String get diagCompatibilityTried;

  /// No description provided for @diagProtectedMedia.
  ///
  /// In en, this message translates to:
  /// **'This media requires an audio disc or uses unsupported copy protection.'**
  String get diagProtectedMedia;

  /// No description provided for @diagExternalVerified.
  ///
  /// In en, this message translates to:
  /// **'The model directory or tool list confirmed the configured capability.'**
  String get diagExternalVerified;

  /// No description provided for @diagExternalIncompatible.
  ///
  /// In en, this message translates to:
  /// **'The service responded, but its model directory or tool list did not match the configuration.'**
  String get diagExternalIncompatible;

  /// No description provided for @diagNetworkUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The source could not be reached over the current connection.'**
  String get diagNetworkUnavailable;

  /// No description provided for @diagCodecs.
  ///
  /// In en, this message translates to:
  /// **'Detected codecs'**
  String get diagCodecs;

  /// No description provided for @diagCodecIdentified.
  ///
  /// In en, this message translates to:
  /// **'The file metadata identified these codecs. The playback engine still needs to verify decoding.'**
  String get diagCodecIdentified;

  /// No description provided for @remotePlatformForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get remotePlatformForgotPassword;

  /// No description provided for @remotePlatformForgotPasswordHelp.
  ///
  /// In en, this message translates to:
  /// **'In-app password reset is not available yet. If you linked Google or Apple, sign in with that provider. To recover a Space, you can also join from another device or use your Space password or recovery key.'**
  String get remotePlatformForgotPasswordHelp;

  /// No description provided for @remotePlatformEmailAlreadyRegistered.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered. You can switch directly to sign in.'**
  String get remotePlatformEmailAlreadyRegistered;

  /// No description provided for @remotePlatformSwitchToLogin.
  ///
  /// In en, this message translates to:
  /// **'Switch to sign in'**
  String get remotePlatformSwitchToLogin;

  /// No description provided for @syncFailureUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unable to reach the sync service right now. Check your network and try again. Cached data is kept on this device.'**
  String get syncFailureUnavailable;

  /// No description provided for @syncFailureNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network connection failed while syncing. Check your network and try again.'**
  String get syncFailureNetwork;

  /// No description provided for @syncFailureStorageFull.
  ///
  /// In en, this message translates to:
  /// **'This Space’s storage is full, so new changes can’t sync for now. They are kept on this device and sync automatically once there is room.'**
  String get syncFailureStorageFull;

  /// No description provided for @syncFailureAuth.
  ///
  /// In en, this message translates to:
  /// **'Your sync session expired or needs verification. Please sign in or re-verify this device.'**
  String get syncFailureAuth;

  /// No description provided for @syncContinueLocal.
  ///
  /// In en, this message translates to:
  /// **'Continue with local / cached media'**
  String get syncContinueLocal;

  /// No description provided for @spaceNotJoinedStatus.
  ///
  /// In en, this message translates to:
  /// **'Not in a Space'**
  String get spaceNotJoinedStatus;

  /// No description provided for @pairingApproveAdminRequired.
  ///
  /// In en, this message translates to:
  /// **'Only a Space administrator can add devices. Approve from an admin device or ask your Space admin for help.'**
  String get pairingApproveAdminRequired;

  /// No description provided for @pairingScanUnsupportedTv.
  ///
  /// In en, this message translates to:
  /// **'QR scanning is unavailable on TV devices. Enter the pairing code manually below.'**
  String get pairingScanUnsupportedTv;

  /// No description provided for @pairingScanUnsupportedPlatform.
  ///
  /// In en, this message translates to:
  /// **'QR scanning is not supported on this platform. Enter the pairing code manually below.'**
  String get pairingScanUnsupportedPlatform;

  /// No description provided for @pairingScanErrorPermission.
  ///
  /// In en, this message translates to:
  /// **'Camera permission was denied. Allow camera access in system settings, choose a QR image below, or go back to enter the pairing code manually.'**
  String get pairingScanErrorPermission;

  /// No description provided for @pairingScanErrorUnsupported.
  ///
  /// In en, this message translates to:
  /// **'No usable camera was detected on this device or simulator. Choose a QR image below, or go back to enter the pairing code manually.'**
  String get pairingScanErrorUnsupported;

  /// No description provided for @pairingScanBackToManual.
  ///
  /// In en, this message translates to:
  /// **'Go back to enter code manually'**
  String get pairingScanBackToManual;

  /// No description provided for @syncCoverageSummaryAutoTitle.
  ///
  /// In en, this message translates to:
  /// **'Syncs automatically'**
  String get syncCoverageSummaryAutoTitle;

  /// No description provided for @syncCoverageSummaryAutoBody.
  ///
  /// In en, this message translates to:
  /// **'Network shares and media servers (Jellyfin, Emby, Plex): connection settings, encrypted credentials, library catalog, and watch history within the same watch group.'**
  String get syncCoverageSummaryAutoBody;

  /// No description provided for @syncCoverageSummaryReloginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in again on each device'**
  String get syncCoverageSummaryReloginTitle;

  /// No description provided for @syncCoverageSummaryReloginBody.
  ///
  /// In en, this message translates to:
  /// **'Cloud drives sync their account and folder setup, but sign-in authorization stays per device.'**
  String get syncCoverageSummaryReloginBody;

  /// No description provided for @syncCoverageSummaryLocalTitle.
  ///
  /// In en, this message translates to:
  /// **'Stays on this device only'**
  String get syncCoverageSummaryLocalTitle;

  /// No description provided for @syncCoverageSummaryLocalBody.
  ///
  /// In en, this message translates to:
  /// **'Local folders and files on this device are never uploaded or synced.'**
  String get syncCoverageSummaryLocalBody;

  /// No description provided for @syncCoverageDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Full sync table & details'**
  String get syncCoverageDetailsTitle;

  /// No description provided for @syncSpaceRolesPending.
  ///
  /// In en, this message translates to:
  /// **'Pending sync confirmation'**
  String get syncSpaceRolesPending;

  /// No description provided for @spaceRemotePlainIntro.
  ///
  /// In en, this message translates to:
  /// **'Access and stream your home media library while you are away from home. Follow the setup steps below to connect your home server.'**
  String get spaceRemotePlainIntro;

  /// No description provided for @spaceRemoteStepDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get spaceRemoteStepDone;

  /// No description provided for @spaceRemoteStepPending.
  ///
  /// In en, this message translates to:
  /// **'Not done'**
  String get spaceRemoteStepPending;

  /// No description provided for @spaceRemoteBindDoneHint.
  ///
  /// In en, this message translates to:
  /// **'Bound to this Space. You can bind another Connector if needed.'**
  String get spaceRemoteBindDoneHint;

  /// No description provided for @removeSource.
  ///
  /// In en, this message translates to:
  /// **'Remove source'**
  String get removeSource;

  /// No description provided for @removeSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove source \"{name}\"?'**
  String removeSourceTitle(String name);

  /// No description provided for @removeSourceWillClearTitle.
  ///
  /// In en, this message translates to:
  /// **'Removed from OpenPlayX'**
  String get removeSourceWillClearTitle;

  /// No description provided for @removeSourceWillKeepTitle.
  ///
  /// In en, this message translates to:
  /// **'Your files stay safe'**
  String get removeSourceWillKeepTitle;

  /// No description provided for @removeSourceClearConnectionItems.
  ///
  /// In en, this message translates to:
  /// **'{fileSources, plural, =0{Saved connection and sign-in.} =1{Saved connection, sign-in, and 1 folder’s library records.} other{Saved connection, sign-in, and {fileSources} folders’ library records.}}'**
  String removeSourceClearConnectionItems(int fileSources);

  /// No description provided for @removeSourceActiveWorkNote.
  ///
  /// In en, this message translates to:
  /// **'Ongoing playback ({playing}) and tasks ({running}) will finish normally.'**
  String removeSourceActiveWorkNote(int playing, int running);

  /// No description provided for @removeSourceClearFileSourceItems.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Library records for this folder.} =1{1 item’s library record and watch progress.} other{{count} items’ library records and watch progress.}}'**
  String removeSourceClearFileSourceItems(int count);

  /// No description provided for @removeSourceKeepFilesDetail.
  ///
  /// In en, this message translates to:
  /// **'Your original media files will not be touched.'**
  String get removeSourceKeepFilesDetail;

  /// No description provided for @sourceCommonSection.
  ///
  /// In en, this message translates to:
  /// **'Common sources'**
  String get sourceCommonSection;

  /// No description provided for @scopeOverlapTitle.
  ///
  /// In en, this message translates to:
  /// **'Folder range overlaps'**
  String get scopeOverlapTitle;

  /// No description provided for @scopeOverlapExact.
  ///
  /// In en, this message translates to:
  /// **'Already added as \"{name}\" ({path}).'**
  String scopeOverlapExact(String name, String path);

  /// No description provided for @scopeOverlapCoveredBy.
  ///
  /// In en, this message translates to:
  /// **'Already covered by parent folder \"{name}\" ({path}).'**
  String scopeOverlapCoveredBy(String name, String path);

  /// No description provided for @scopeOverlapCovers.
  ///
  /// In en, this message translates to:
  /// **'Contains already added subfolder \"{name}\" ({path}).'**
  String scopeOverlapCovers(String name, String path);

  /// No description provided for @scopeOverlapMore.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more overlapping folder} other{{count} more overlapping folders}}'**
  String scopeOverlapMore(int count);

  /// No description provided for @scopeOverlapReuse.
  ///
  /// In en, this message translates to:
  /// **'Reuse existing'**
  String get scopeOverlapReuse;

  /// No description provided for @scopeOverlapAdjust.
  ///
  /// In en, this message translates to:
  /// **'Adjust selection'**
  String get scopeOverlapAdjust;

  /// No description provided for @scopeOverlapContinue.
  ///
  /// In en, this message translates to:
  /// **'Import anyway'**
  String get scopeOverlapContinue;

  /// No description provided for @scanProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Scanning folder'**
  String get scanProgressTitle;

  /// No description provided for @scanProgressDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan complete'**
  String get scanProgressDoneTitle;

  /// No description provided for @scanProgressFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan failed'**
  String get scanProgressFailedTitle;

  /// No description provided for @scanProgressScanningHint.
  ///
  /// In en, this message translates to:
  /// **'Videos appear as they are found. You can start browsing now or continue in the background.'**
  String get scanProgressScanningHint;

  /// No description provided for @scanProgressDoneEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'No supported video files were found in this folder yet.'**
  String get scanProgressDoneEmptyHint;

  /// No description provided for @scanProgressStartBrowsing.
  ///
  /// In en, this message translates to:
  /// **'Start browsing'**
  String get scanProgressStartBrowsing;

  /// No description provided for @scanProgressContinueInBackground.
  ///
  /// In en, this message translates to:
  /// **'Continue in background'**
  String get scanProgressContinueInBackground;

  /// No description provided for @localChangeFolder.
  ///
  /// In en, this message translates to:
  /// **'Change folder'**
  String get localChangeFolder;

  /// No description provided for @localSelectedFolderLabel.
  ///
  /// In en, this message translates to:
  /// **'Selected folder'**
  String get localSelectedFolderLabel;

  /// No description provided for @localFolderPickCancelled.
  ///
  /// In en, this message translates to:
  /// **'Folder selection was cancelled. Tap above to choose a folder.'**
  String get localFolderPickCancelled;

  /// No description provided for @localFolderPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Permission to access this folder was denied. Allow storage access in system settings and try again.'**
  String get localFolderPermissionDenied;

  /// No description provided for @localFolderNoVideos.
  ///
  /// In en, this message translates to:
  /// **'No supported video files were found in this folder. You can choose another folder or add videos later.'**
  String get localFolderNoVideos;

  /// No description provided for @cloudSignInHelpOneDrive.
  ///
  /// In en, this message translates to:
  /// **'Read-only access. Choose the root folder below. To fully disconnect OneDrive, also remove this app in your Microsoft account permissions.'**
  String get cloudSignInHelpOneDrive;

  /// No description provided for @cloudSignInHelpGoogleDrive.
  ///
  /// In en, this message translates to:
  /// **'Read-only access to Google Drive. Choose the root folder below after signing in. To fully revoke access, also remove this app in your Google Account permissions.'**
  String get cloudSignInHelpGoogleDrive;

  /// No description provided for @cloudSignInHelpDropbox.
  ///
  /// In en, this message translates to:
  /// **'Read-only access to Dropbox. Choose the root folder below after signing in. To fully revoke access, also remove this app in your Dropbox Connected Apps settings.'**
  String get cloudSignInHelpDropbox;

  /// No description provided for @cloudDisconnectHelpOneDrive.
  ///
  /// In en, this message translates to:
  /// **'Removes this source with its library records and the sign-in saved on this device. Playback from it stops; the files in your drive stay untouched. Also remove this app in your Microsoft account permissions to revoke the platform grant.'**
  String get cloudDisconnectHelpOneDrive;

  /// No description provided for @cloudDisconnectHelpGoogleDrive.
  ///
  /// In en, this message translates to:
  /// **'Removes this source with its library records and the sign-in saved on this device. Playback from it stops; the files in your drive stay untouched. Also remove this app in your Google Account permissions to revoke the platform grant.'**
  String get cloudDisconnectHelpGoogleDrive;

  /// No description provided for @cloudDisconnectHelpDropbox.
  ///
  /// In en, this message translates to:
  /// **'Removes this source with its library records and the sign-in saved on this device. Playback from it stops; the files in your drive stay untouched. Also remove this app in your Dropbox Connected Apps settings to revoke the platform grant.'**
  String get cloudDisconnectHelpDropbox;

  /// No description provided for @cloudAuthStatusUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Not authorized'**
  String get cloudAuthStatusUnauthorized;

  /// No description provided for @cloudAuthStatusAuthorizing.
  ///
  /// In en, this message translates to:
  /// **'Authorizing…'**
  String get cloudAuthStatusAuthorizing;

  /// No description provided for @cloudAuthStatusAuthorized.
  ///
  /// In en, this message translates to:
  /// **'Authorized'**
  String get cloudAuthStatusAuthorized;

  /// No description provided for @cloudAuthStatusExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired or revoked'**
  String get cloudAuthStatusExpired;

  /// No description provided for @cloudReauthorizeAction.
  ///
  /// In en, this message translates to:
  /// **'Reauthorize'**
  String get cloudReauthorizeAction;

  /// No description provided for @cloudAuthorizedAccount.
  ///
  /// In en, this message translates to:
  /// **'Account: {account}'**
  String cloudAuthorizedAccount(String account);

  /// No description provided for @cloudFolderSelectPrompt.
  ///
  /// In en, this message translates to:
  /// **'Authorization complete. Select a folder below to limit access, or save now to use all files.'**
  String get cloudFolderSelectPrompt;

  /// No description provided for @cloudUseAllFiles.
  ///
  /// In en, this message translates to:
  /// **'Use all files (root)'**
  String get cloudUseAllFiles;

  /// No description provided for @webdavPresetRequiredAccountHelp.
  ///
  /// In en, this message translates to:
  /// **'Required. Enter the account for this WebDAV service.'**
  String get webdavPresetRequiredAccountHelp;

  /// No description provided for @webdavPresetRequiredPasswordHelp.
  ///
  /// In en, this message translates to:
  /// **'Required. Enter the WebDAV app password.'**
  String get webdavPresetRequiredPasswordHelp;

  /// No description provided for @webdavPresetUrlExample.
  ///
  /// In en, this message translates to:
  /// **'Example URL: {url}'**
  String webdavPresetUrlExample(String url);

  /// No description provided for @webdavPresetCredentialsRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the WebDAV username and password.'**
  String get webdavPresetCredentialsRequired;

  /// No description provided for @s3AccessModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Access mode'**
  String get s3AccessModeLabel;

  /// No description provided for @s3ModeCredentials.
  ///
  /// In en, this message translates to:
  /// **'Credentials'**
  String get s3ModeCredentials;

  /// No description provided for @s3ModePublic.
  ///
  /// In en, this message translates to:
  /// **'Public access'**
  String get s3ModePublic;

  /// No description provided for @s3ModeCredentialsHelp.
  ///
  /// In en, this message translates to:
  /// **'Requires Access Key ID and Secret Access Key to sign requests.'**
  String get s3ModeCredentialsHelp;

  /// No description provided for @s3ModePublicHelp.
  ///
  /// In en, this message translates to:
  /// **'For public-read buckets. No access keys are required or sent.'**
  String get s3ModePublicHelp;

  /// No description provided for @s3AccessKeyHelp.
  ///
  /// In en, this message translates to:
  /// **'Required. Identifies your S3 account or IAM user.'**
  String get s3AccessKeyHelp;

  /// No description provided for @s3SecretKeyHelp.
  ///
  /// In en, this message translates to:
  /// **'Private access key used to sign requests (required).'**
  String get s3SecretKeyHelp;

  /// No description provided for @s3AccessKeyRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter Access Key ID.'**
  String get s3AccessKeyRequired;

  /// No description provided for @s3SecretKeyRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter Secret Access Key.'**
  String get s3SecretKeyRequired;

  /// No description provided for @plexSignedInAccount.
  ///
  /// In en, this message translates to:
  /// **'Signed-in Plex account'**
  String get plexSignedInAccount;

  /// No description provided for @plexConnectDisabledSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your Plex account first to enable connecting.'**
  String get plexConnectDisabledSignIn;

  /// No description provided for @plexConnectDisabledSelectServer.
  ///
  /// In en, this message translates to:
  /// **'Select a Plex server above to enable connecting.'**
  String get plexConnectDisabledSelectServer;

  /// No description provided for @plUnmute.
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get plUnmute;

  /// No description provided for @plErrorNetworkTitle.
  ///
  /// In en, this message translates to:
  /// **'Network connection failed'**
  String get plErrorNetworkTitle;

  /// No description provided for @plErrorNetworkHint.
  ///
  /// In en, this message translates to:
  /// **'Check your network or server connection and try again.'**
  String get plErrorNetworkHint;

  /// No description provided for @plErrorAuthTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign-in expired or access denied'**
  String get plErrorAuthTitle;

  /// No description provided for @plErrorAuthHint.
  ///
  /// In en, this message translates to:
  /// **'Sign in to this source again or check your file permissions.'**
  String get plErrorAuthHint;

  /// No description provided for @plErrorNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'File not found'**
  String get plErrorNotFoundTitle;

  /// No description provided for @plErrorNotFoundHint.
  ///
  /// In en, this message translates to:
  /// **'The file may have been moved, renamed, or deleted. Go back to choose another source.'**
  String get plErrorNotFoundHint;

  /// No description provided for @plErrorFormatTitle.
  ///
  /// In en, this message translates to:
  /// **'Unsupported format or codec'**
  String get plErrorFormatTitle;

  /// No description provided for @plErrorFormatHint.
  ///
  /// In en, this message translates to:
  /// **'This player could not decode the video format. Try another version or run diagnostics.'**
  String get plErrorFormatHint;

  /// No description provided for @plErrorFallbackHint.
  ///
  /// In en, this message translates to:
  /// **'You can retry playback, return to details to switch sources, or run diagnostics.'**
  String get plErrorFallbackHint;

  /// No description provided for @plErrorBackToDetail.
  ///
  /// In en, this message translates to:
  /// **'Back to details'**
  String get plErrorBackToDetail;

  /// No description provided for @extVideoSearchEntry.
  ///
  /// In en, this message translates to:
  /// **'External video search'**
  String get extVideoSearchEntry;

  /// No description provided for @extDownloadTasksTitle.
  ///
  /// In en, this message translates to:
  /// **'Video download tasks'**
  String get extDownloadTasksTitle;

  /// No description provided for @extDownloadTasksEmpty.
  ///
  /// In en, this message translates to:
  /// **'No video download tasks yet.'**
  String get extDownloadTasksEmpty;

  /// No description provided for @extCreateDownloadTask.
  ///
  /// In en, this message translates to:
  /// **'Create download task'**
  String get extCreateDownloadTask;

  /// No description provided for @extTransferAwaitingPath.
  ///
  /// In en, this message translates to:
  /// **'Transfer completed, waiting for an accessible path'**
  String get extTransferAwaitingPath;

  /// No description provided for @extTransferPlayNow.
  ///
  /// In en, this message translates to:
  /// **'Play now'**
  String get extTransferPlayNow;

  /// No description provided for @extTransferAddToLibrary.
  ///
  /// In en, this message translates to:
  /// **'Add to library'**
  String get extTransferAddToLibrary;

  /// No description provided for @extTransferViewDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get extTransferViewDetails;

  /// No description provided for @extTransferTargetSource.
  ///
  /// In en, this message translates to:
  /// **'Target source'**
  String get extTransferTargetSource;

  /// No description provided for @extTransferTargetFolder.
  ///
  /// In en, this message translates to:
  /// **'Target folder'**
  String get extTransferTargetFolder;

  /// No description provided for @extTransferLeftover.
  ///
  /// In en, this message translates to:
  /// **'An unfinished file was left on the server: {path}'**
  String extTransferLeftover(String path);

  /// No description provided for @aiStageConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting'**
  String get aiStageConnecting;

  /// No description provided for @aiStageDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get aiStageDownloading;

  /// No description provided for @aiStageWriting.
  ///
  /// In en, this message translates to:
  /// **'Writing'**
  String get aiStageWriting;

  /// No description provided for @aiStageComplete.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get aiStageComplete;

  /// No description provided for @assistantAdvancedSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'Chat model and voice transcription are configured independently.'**
  String get assistantAdvancedSettingsHint;

  /// No description provided for @advancedModeCloud.
  ///
  /// In en, this message translates to:
  /// **'Current: Cloud service'**
  String get advancedModeCloud;

  /// No description provided for @advancedModeCustom.
  ///
  /// In en, this message translates to:
  /// **'Current: Custom API · {model}'**
  String advancedModeCustom(String model);

  /// No description provided for @aiTabCustomApi.
  ///
  /// In en, this message translates to:
  /// **'Custom API'**
  String get aiTabCustomApi;

  /// No description provided for @aiEnableCustomApi.
  ///
  /// In en, this message translates to:
  /// **'Enable custom API'**
  String get aiEnableCustomApi;

  /// No description provided for @aiSettingsApplied.
  ///
  /// In en, this message translates to:
  /// **'Saved and active.'**
  String get aiSettingsApplied;

  /// No description provided for @statusBuiltInSupported.
  ///
  /// In en, this message translates to:
  /// **'Built-in'**
  String get statusBuiltInSupported;

  /// No description provided for @statusInstanceConfigured.
  ///
  /// In en, this message translates to:
  /// **'Connection configured'**
  String get statusInstanceConfigured;

  /// No description provided for @statusNoInstanceConfigured.
  ///
  /// In en, this message translates to:
  /// **'No connection'**
  String get statusNoInstanceConfigured;

  /// No description provided for @statusCurrentlyAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available now'**
  String get statusCurrentlyAvailable;

  /// No description provided for @plgLocalModelNotInstalled.
  ///
  /// In en, this message translates to:
  /// **'Local model not installed'**
  String get plgLocalModelNotInstalled;

  /// No description provided for @plgInstallOrConfigure.
  ///
  /// In en, this message translates to:
  /// **'Install / Configure'**
  String get plgInstallOrConfigure;

  /// No description provided for @asrProtocolOpenAiHint.
  ///
  /// In en, this message translates to:
  /// **'Required: Service URL and Model. Uses /audio/transcriptions (access token optional for self-hosted servers).'**
  String get asrProtocolOpenAiHint;

  /// No description provided for @asrProtocolOpenPlayXHint.
  ///
  /// In en, this message translates to:
  /// **'Required: Service URL and Model. Uses OpenPlayX /v1/capabilities and /v1/transcription-jobs API.'**
  String get asrProtocolOpenPlayXHint;

  /// No description provided for @asrServiceModelRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a model name.'**
  String get asrServiceModelRequired;

  /// No description provided for @asrServiceLanguageInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter \'auto\' or a 2-3 letter language code (e.g. zh, en).'**
  String get asrServiceLanguageInvalid;

  /// No description provided for @asrServiceTestOk.
  ///
  /// In en, this message translates to:
  /// **'Connection test passed. Tap Save to apply.'**
  String get asrServiceTestOk;

  /// No description provided for @asrServiceTestUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed. Check your access token.'**
  String get asrServiceTestUnauthorized;

  /// No description provided for @asrServiceTestModelMissing.
  ///
  /// In en, this message translates to:
  /// **'Connected, but the specified model is not available on this service.'**
  String get asrServiceTestModelMissing;

  /// No description provided for @asrServiceTestUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the service. Check the URL and network.'**
  String get asrServiceTestUnreachable;

  /// No description provided for @asrServiceTestTimeout.
  ///
  /// In en, this message translates to:
  /// **'Connection timed out. Try again later.'**
  String get asrServiceTestTimeout;

  /// No description provided for @asrServiceTestTlsFailed.
  ///
  /// In en, this message translates to:
  /// **'TLS certificate verification failed.'**
  String get asrServiceTestTlsFailed;

  /// No description provided for @asrServiceTestFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection test failed. Check the protocol, URL, and credentials.'**
  String get asrServiceTestFailed;

  /// No description provided for @asrModeReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get asrModeReady;

  /// No description provided for @asrModeNeedDownload.
  ///
  /// In en, this message translates to:
  /// **'Model download required'**
  String get asrModeNeedDownload;

  /// No description provided for @asrModeNeedConfig.
  ///
  /// In en, this message translates to:
  /// **'Service setup required'**
  String get asrModeNeedConfig;

  /// No description provided for @pluginSetupSteps.
  ///
  /// In en, this message translates to:
  /// **'Setup steps'**
  String get pluginSetupSteps;

  /// No description provided for @tmdbGoogleSignIn.
  ///
  /// In en, this message translates to:
  /// **'1. Sign in to TMDB with Google'**
  String get tmdbGoogleSignIn;

  /// No description provided for @tmdbGoogleSignInHint.
  ///
  /// In en, this message translates to:
  /// **'Sign in in your browser, then return here. Skip this step if you’re already signed in.'**
  String get tmdbGoogleSignInHint;

  /// No description provided for @tmdbRequestToken.
  ///
  /// In en, this message translates to:
  /// **'2. Request and copy the token'**
  String get tmdbRequestToken;

  /// No description provided for @tmdbRequestTokenHint.
  ///
  /// In en, this message translates to:
  /// **'Open TMDB API Settings and copy your API Read Access Token once it’s available.'**
  String get tmdbRequestTokenHint;

  /// No description provided for @tmdbPasteToken.
  ///
  /// In en, this message translates to:
  /// **'3. Paste and verify the token'**
  String get tmdbPasteToken;

  /// No description provided for @tmdbPasteTokenHint.
  ///
  /// In en, this message translates to:
  /// **'Paste it into the TMDB read access token field above, then select Verify and save.'**
  String get tmdbPasteTokenHint;

  /// No description provided for @tmdbTabCustomToken.
  ///
  /// In en, this message translates to:
  /// **'Custom token (Direct)'**
  String get tmdbTabCustomToken;

  /// No description provided for @tmdbEnableCustomToken.
  ///
  /// In en, this message translates to:
  /// **'Enable custom token'**
  String get tmdbEnableCustomToken;

  /// No description provided for @followSystemOrientationDescription.
  ///
  /// In en, this message translates to:
  /// **'When off, playback stays in the current screen orientation instead of auto-rotating; you can still rotate manually in the player. Takes effect immediately (manual rotation holds for the current playback).'**
  String get followSystemOrientationDescription;

  /// No description provided for @videoCacheEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'No cached video data to clear.'**
  String get videoCacheEmptyHint;

  /// No description provided for @videoCacheClearedDetail.
  ///
  /// In en, this message translates to:
  /// **'Freed {freed}, remaining {remaining}.'**
  String videoCacheClearedDetail(String freed, String remaining);

  /// No description provided for @subtitleDefaultLanguageDescription.
  ///
  /// In en, this message translates to:
  /// **'Only affects automatic subtitle selection (separate from App UI language). \"System\" follows the device language. If no match is found, falls back to forced or default tracks, otherwise turns subtitles off.'**
  String get subtitleDefaultLanguageDescription;

  /// No description provided for @subtitleSizePreviewLabel.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get subtitleSizePreviewLabel;

  /// No description provided for @subtitleSizePreviewSample.
  ///
  /// In en, this message translates to:
  /// **'Subtitle preview · 字幕效果预览'**
  String get subtitleSizePreviewSample;

  /// No description provided for @updateAppTitle.
  ///
  /// In en, this message translates to:
  /// **'App updates'**
  String get updateAppTitle;

  /// No description provided for @updateNotChecked.
  ///
  /// In en, this message translates to:
  /// **'Tap to check for new versions.'**
  String get updateNotChecked;

  /// No description provided for @userFeedbackContextTitle.
  ///
  /// In en, this message translates to:
  /// **'Diagnostic context'**
  String get userFeedbackContextTitle;

  /// No description provided for @userFeedbackDraftRestored.
  ///
  /// In en, this message translates to:
  /// **'Draft preserved. It will clear after submission.'**
  String get userFeedbackDraftRestored;

  /// No description provided for @diagHealthyWithOthers.
  ///
  /// In en, this message translates to:
  /// **'Checked items are healthy; some items are unchecked or not configured.'**
  String get diagHealthyWithOthers;

  /// No description provided for @diagNoCheckedItems.
  ///
  /// In en, this message translates to:
  /// **'No verified healthy items yet; some items are unchecked or not configured.'**
  String get diagNoCheckedItems;

  /// No description provided for @diagCountHealthy.
  ///
  /// In en, this message translates to:
  /// **'Healthy {count}'**
  String diagCountHealthy(int count);

  /// No description provided for @diagCountIssues.
  ///
  /// In en, this message translates to:
  /// **'Issues {count}'**
  String diagCountIssues(int count);

  /// No description provided for @diagCountUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unchecked {count}'**
  String diagCountUnknown(int count);

  /// No description provided for @diagCountUnconfigured.
  ///
  /// In en, this message translates to:
  /// **'Not configured {count}'**
  String diagCountUnconfigured(int count);

  /// No description provided for @diagVerifyAllSources.
  ///
  /// In en, this message translates to:
  /// **'Verify all sources'**
  String get diagVerifyAllSources;

  /// No description provided for @diagVerifyingSourcesProgress.
  ///
  /// In en, this message translates to:
  /// **'Verifying {completed}/{total}…'**
  String diagVerifyingSourcesProgress(int completed, int total);

  /// No description provided for @diagExternalServices.
  ///
  /// In en, this message translates to:
  /// **'Configured external services'**
  String get diagExternalServices;

  /// No description provided for @remotePlatformLoginOrRegister.
  ///
  /// In en, this message translates to:
  /// **'Sign in or register with email'**
  String get remotePlatformLoginOrRegister;

  /// No description provided for @remotePlatformNetworkRetry.
  ///
  /// In en, this message translates to:
  /// **'Network unavailable. Check your connection and try again.'**
  String get remotePlatformNetworkRetry;

  /// No description provided for @syncSpaceExpiresIn.
  ///
  /// In en, this message translates to:
  /// **'Code expires in {remaining}. No data is shared until an existing device approves.'**
  String syncSpaceExpiresIn(String remaining);

  /// No description provided for @syncSpaceExpiresFallback.
  ///
  /// In en, this message translates to:
  /// **'This pairing code is time-limited. No data is shared until an existing device approves.'**
  String get syncSpaceExpiresFallback;

  /// No description provided for @welcomeSyncRecoveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Resume space sync'**
  String get welcomeSyncRecoveryTitle;

  /// No description provided for @welcomeSyncRecoveryAction.
  ///
  /// In en, this message translates to:
  /// **'Retry sync recovery'**
  String get welcomeSyncRecoveryAction;

  /// No description provided for @spacePasswordSpaceIdRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter the Space ID.'**
  String get spacePasswordSpaceIdRequired;

  /// No description provided for @sourceVerifyAction.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get sourceVerifyAction;

  /// No description provided for @sourceRepairAction.
  ///
  /// In en, this message translates to:
  /// **'Fix'**
  String get sourceRepairAction;

  /// No description provided for @browseFullPathTitle.
  ///
  /// In en, this message translates to:
  /// **'Full path'**
  String get browseFullPathTitle;

  /// No description provided for @browseViewFullPath.
  ///
  /// In en, this message translates to:
  /// **'View full path'**
  String get browseViewFullPath;

  /// No description provided for @savedConnectionIndexOnlyHelp.
  ///
  /// In en, this message translates to:
  /// **'Select a saved connection to choose a folder. Scanning only builds an index and does not download or modify your files.'**
  String get savedConnectionIndexOnlyHelp;

  /// No description provided for @scanScopeCurrentTarget.
  ///
  /// In en, this message translates to:
  /// **'Target path: {path}'**
  String scanScopeCurrentTarget(String path);

  /// No description provided for @smbUnsupportedPortInline.
  ///
  /// In en, this message translates to:
  /// **'Only standard SMB port 445 is supported right now. Remove the custom port, e.g. 192.168.1.10 or smb://192.168.1.10/Movies.'**
  String get smbUnsupportedPortInline;

  /// No description provided for @remoteRelayLastCheck.
  ///
  /// In en, this message translates to:
  /// **'Relay status check'**
  String get remoteRelayLastCheck;

  /// No description provided for @remoteRelayLastCheckedAt.
  ///
  /// In en, this message translates to:
  /// **'Last checked: {time}'**
  String remoteRelayLastCheckedAt(String time);

  /// No description provided for @remoteRelayNotChecked.
  ///
  /// In en, this message translates to:
  /// **'Not checked yet. Refresh to check Relay status.'**
  String get remoteRelayNotChecked;

  /// No description provided for @remoteRelayUnconfigured.
  ///
  /// In en, this message translates to:
  /// **'Relay is not configured for this Space.'**
  String get remoteRelayUnconfigured;

  /// No description provided for @remoteRelayCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Check failed. Refresh to try again.'**
  String get remoteRelayCheckFailed;

  /// No description provided for @billingRelayRemaining.
  ///
  /// In en, this message translates to:
  /// **'{amount} GB remaining'**
  String billingRelayRemaining(String amount);

  /// No description provided for @homeSyncOfflineLocalEmpty.
  ///
  /// In en, this message translates to:
  /// **'Sync is unavailable right now. Your space settings are kept—you can open a local video file to play.'**
  String get homeSyncOfflineLocalEmpty;

  /// No description provided for @librarySearchNoResultsHint.
  ///
  /// In en, this message translates to:
  /// **'Try a different keyword or clear the search to browse your library.'**
  String get librarySearchNoResultsHint;

  /// No description provided for @libraryBrowseAllMovies.
  ///
  /// In en, this message translates to:
  /// **'All movies'**
  String get libraryBrowseAllMovies;

  /// No description provided for @libraryBrowseAllShows.
  ///
  /// In en, this message translates to:
  /// **'All TV shows'**
  String get libraryBrowseAllShows;

  /// No description provided for @libraryBrowseUnwatched.
  ///
  /// In en, this message translates to:
  /// **'Unwatched'**
  String get libraryBrowseUnwatched;

  /// No description provided for @libraryBrowseByGenre.
  ///
  /// In en, this message translates to:
  /// **'By genre'**
  String get libraryBrowseByGenre;

  /// No description provided for @libraryBrowseByYear.
  ///
  /// In en, this message translates to:
  /// **'By year'**
  String get libraryBrowseByYear;

  /// No description provided for @libraryBrowseSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get libraryBrowseSearch;

  /// No description provided for @libraryBrowseByScore.
  ///
  /// In en, this message translates to:
  /// **'By score'**
  String get libraryBrowseByScore;

  /// No description provided for @libraryBrowseByAge.
  ///
  /// In en, this message translates to:
  /// **'By age rating'**
  String get libraryBrowseByAge;

  /// No description provided for @libraryBrowseAllAges.
  ///
  /// In en, this message translates to:
  /// **'All ages'**
  String get libraryBrowseAllAges;

  /// No description provided for @librarySearchClear.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get librarySearchClear;

  /// No description provided for @detailPlayFromBeginning.
  ///
  /// In en, this message translates to:
  /// **'Play from beginning'**
  String get detailPlayFromBeginning;

  /// No description provided for @extDownloadConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm download task'**
  String get extDownloadConfirmTitle;

  /// No description provided for @extDownloadTargetVideo.
  ///
  /// In en, this message translates to:
  /// **'Target video'**
  String get extDownloadTargetVideo;

  /// No description provided for @extDownloadSummary.
  ///
  /// In en, this message translates to:
  /// **'Task summary'**
  String get extDownloadSummary;

  /// No description provided for @extDownloadSubmit.
  ///
  /// In en, this message translates to:
  /// **'Start download'**
  String get extDownloadSubmit;

  /// No description provided for @extDownloadCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create download task. Check the settings and try again.'**
  String get extDownloadCreateFailed;

  /// No description provided for @extStatusNeedsAuth.
  ///
  /// In en, this message translates to:
  /// **'Authorization required'**
  String get extStatusNeedsAuth;

  /// No description provided for @extStatusConnectFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection failed'**
  String get extStatusConnectFailed;

  /// No description provided for @extStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Status unknown'**
  String get extStatusUnknown;

  /// No description provided for @aiToolsExpandDetails.
  ///
  /// In en, this message translates to:
  /// **'Show advanced AI tool details'**
  String get aiToolsExpandDetails;

  /// No description provided for @aiToolsCollapseDetails.
  ///
  /// In en, this message translates to:
  /// **'Hide advanced AI tool details'**
  String get aiToolsCollapseDetails;

  /// No description provided for @detailViewAllSeasonEpisodes.
  ///
  /// In en, this message translates to:
  /// **'View all {count} in {season}'**
  String detailViewAllSeasonEpisodes(String season, int count);

  /// No description provided for @aiTestBeforeSaveHint.
  ///
  /// In en, this message translates to:
  /// **'You can test the connection first. Testing does not save automatically—tap Save to apply.'**
  String get aiTestBeforeSaveHint;

  /// No description provided for @statusConnectionUnverified.
  ///
  /// In en, this message translates to:
  /// **'Connection unverified'**
  String get statusConnectionUnverified;

  /// No description provided for @diagSourceNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Not verified yet · Tap Verify to check connection'**
  String get diagSourceNotVerified;

  /// No description provided for @diagSourceNotVerifiedRemote.
  ///
  /// In en, this message translates to:
  /// **'Not verified yet · Remote and cloud sources record their result on next access'**
  String get diagSourceNotVerifiedRemote;

  /// No description provided for @diagSourceLastOk.
  ///
  /// In en, this message translates to:
  /// **'Last access succeeded · Not re-verified in this session'**
  String get diagSourceLastOk;

  /// No description provided for @diagSourceLastFailed.
  ///
  /// In en, this message translates to:
  /// **'Last connection failed · Tap Verify to recheck'**
  String get diagSourceLastFailed;

  /// No description provided for @diagBatchVerifySummary.
  ///
  /// In en, this message translates to:
  /// **'Last batch check: {healthy} healthy, {issues} with issues'**
  String diagBatchVerifySummary(int healthy, int issues);

  /// No description provided for @plPrefBack.
  ///
  /// In en, this message translates to:
  /// **'Skip back'**
  String get plPrefBack;

  /// No description provided for @plPrefForward.
  ///
  /// In en, this message translates to:
  /// **'Skip forward'**
  String get plPrefForward;

  /// No description provided for @plPrefDoubleTap.
  ///
  /// In en, this message translates to:
  /// **'Double-tap the left or right side'**
  String get plPrefDoubleTap;

  /// No description provided for @plPrefSameAsButtons.
  ///
  /// In en, this message translates to:
  /// **'Same as the buttons'**
  String get plPrefSameAsButtons;

  /// No description provided for @plPrefSwipe.
  ///
  /// In en, this message translates to:
  /// **'Swipe on the video'**
  String get plPrefSwipe;

  /// No description provided for @plPrefNormalizeLoudness.
  ///
  /// In en, this message translates to:
  /// **'Automatic volume leveling'**
  String get plPrefNormalizeLoudness;

  /// No description provided for @plPrefNormalizeLoudnessHint.
  ///
  /// In en, this message translates to:
  /// **'Makes supported tracks sound closer in loudness after analysis.'**
  String get plPrefNormalizeLoudnessHint;

  /// No description provided for @plVolumeLeveling.
  ///
  /// In en, this message translates to:
  /// **'Volume leveling'**
  String get plVolumeLeveling;

  /// No description provided for @plVolumeLevelingStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get plVolumeLevelingStandard;

  /// No description provided for @plVolumeLevelingStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get plVolumeLevelingStrong;

  /// No description provided for @plVolumeLevelingHint.
  ///
  /// In en, this message translates to:
  /// **'Raises quiet dialogue and tames sudden loud effects for night viewing. Pauses automatically for music and audio passthrough.'**
  String get plVolumeLevelingHint;

  /// No description provided for @plVolumeLevelingBypassed.
  ///
  /// In en, this message translates to:
  /// **'Paused for music or audio passthrough.'**
  String get plVolumeLevelingBypassed;

  /// No description provided for @plPrefSwipeHint.
  ///
  /// In en, this message translates to:
  /// **'Sideways to seek, up or down for brightness and volume. When off, use the timeline and the device’s own controls.'**
  String get plPrefSwipeHint;

  /// No description provided for @plPrefBoost.
  ///
  /// In en, this message translates to:
  /// **'Hold the video to play faster'**
  String get plPrefBoost;

  /// No description provided for @plPrefBoostTv.
  ///
  /// In en, this message translates to:
  /// **'Hold OK to play faster'**
  String get plPrefBoostTv;

  /// No description provided for @plPrefBoostHint.
  ///
  /// In en, this message translates to:
  /// **'Ends when you let go. The speed button works either way.'**
  String get plPrefBoostHint;

  /// No description provided for @plPrefWindowControls.
  ///
  /// In en, this message translates to:
  /// **'Controls in a window'**
  String get plPrefWindowControls;

  /// No description provided for @plPrefFullscreenControls.
  ///
  /// In en, this message translates to:
  /// **'Controls in full screen'**
  String get plPrefFullscreenControls;

  /// No description provided for @plPrefControlsAnywhere.
  ///
  /// In en, this message translates to:
  /// **'Any mouse movement'**
  String get plPrefControlsAnywhere;

  /// No description provided for @plPrefControlsEdge.
  ///
  /// In en, this message translates to:
  /// **'Near the top or bottom'**
  String get plPrefControlsEdge;

  /// No description provided for @plPrefCenterButtons.
  ///
  /// In en, this message translates to:
  /// **'Playback buttons in the middle of the video'**
  String get plPrefCenterButtons;

  /// No description provided for @plPrefCenterButtonsHint.
  ///
  /// In en, this message translates to:
  /// **'When off, play, pause and skip are in the bottom bar.'**
  String get plPrefCenterButtonsHint;

  /// No description provided for @plPrefEdgeProgress.
  ///
  /// In en, this message translates to:
  /// **'Thin progress line'**
  String get plPrefEdgeProgress;

  /// No description provided for @plPrefEdgeProgressHint.
  ///
  /// In en, this message translates to:
  /// **'At the bottom of the video while the controls are hidden.'**
  String get plPrefEdgeProgressHint;

  /// No description provided for @plPrefClickPause.
  ///
  /// In en, this message translates to:
  /// **'Click the video to pause or play'**
  String get plPrefClickPause;

  /// No description provided for @plPrefClickPauseHint.
  ///
  /// In en, this message translates to:
  /// **'When off, a click shows or hides the controls.'**
  String get plPrefClickPauseHint;

  /// No description provided for @plPrefDigitSeek.
  ///
  /// In en, this message translates to:
  /// **'Jump with the number keys'**
  String get plPrefDigitSeek;

  /// No description provided for @plPrefDigitSeekHint.
  ///
  /// In en, this message translates to:
  /// **'0–9 jump to 0% – 90% of the video.'**
  String get plPrefDigitSeekHint;

  /// No description provided for @plPrefResumeRewind.
  ///
  /// In en, this message translates to:
  /// **'Rewind when resuming'**
  String get plPrefResumeRewind;

  /// No description provided for @plPrefResumeRewindHint.
  ///
  /// In en, this message translates to:
  /// **'Starts a little before where you left off when a video continues from your watch history. Not after a pause.'**
  String get plPrefResumeRewindHint;

  /// No description provided for @plPrefHideDelay.
  ///
  /// In en, this message translates to:
  /// **'Hide controls after'**
  String get plPrefHideDelay;

  /// No description provided for @plPrefTvDirect.
  ///
  /// In en, this message translates to:
  /// **'Control playback directly'**
  String get plPrefTvDirect;

  /// No description provided for @plPrefTvDirectHint.
  ///
  /// In en, this message translates to:
  /// **'While the controls are hidden, left and right skip and OK pauses or plays. When off, these keys first show the controls.'**
  String get plPrefTvDirectHint;

  /// No description provided for @plPrefTvFastJump.
  ///
  /// In en, this message translates to:
  /// **'Fast skip'**
  String get plPrefTvFastJump;

  /// No description provided for @plPrefTvFastJumpHint.
  ///
  /// In en, this message translates to:
  /// **'Each step while left or right is held, and the remote’s rewind and fast-forward keys.'**
  String get plPrefTvFastJumpHint;

  /// No description provided for @plPrefResetMessage.
  ///
  /// In en, this message translates to:
  /// **'Only the playback controls on this page are reset. Subtitles and other settings stay as they are.'**
  String get plPrefResetMessage;

  /// No description provided for @plChapters.
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get plChapters;

  /// No description provided for @plChapterNumber.
  ///
  /// In en, this message translates to:
  /// **'Chapter {number}'**
  String plChapterNumber(int number);

  /// No description provided for @plDiscTitles.
  ///
  /// In en, this message translates to:
  /// **'Titles'**
  String get plDiscTitles;

  /// No description provided for @plDiscTitleNumber.
  ///
  /// In en, this message translates to:
  /// **'Title {number}'**
  String plDiscTitleNumber(int number);

  /// No description provided for @plDiscMenu.
  ///
  /// In en, this message translates to:
  /// **'Disc menu'**
  String get plDiscMenu;

  /// No description provided for @plEnhancement.
  ///
  /// In en, this message translates to:
  /// **'Picture enhancement'**
  String get plEnhancement;

  /// No description provided for @plEnhancementStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get plEnhancementStandard;

  /// No description provided for @plEnhancementMovie.
  ///
  /// In en, this message translates to:
  /// **'Upscaling (film)'**
  String get plEnhancementMovie;

  /// No description provided for @plEnhancementAnime.
  ///
  /// In en, this message translates to:
  /// **'Upscaling (animation)'**
  String get plEnhancementAnime;

  /// No description provided for @plEnhancementHint.
  ///
  /// In en, this message translates to:
  /// **'For SDR video. Upscaling uses more battery. Switches to a lighter mode when playback is not smooth.'**
  String get plEnhancementHint;

  /// No description provided for @plEnhancementHintTv.
  ///
  /// In en, this message translates to:
  /// **'For SDR video. Switches to a lighter mode when playback is not smooth.'**
  String get plEnhancementHintTv;

  /// No description provided for @plEnhancementOffNote.
  ///
  /// In en, this message translates to:
  /// **'Original picture'**
  String get plEnhancementOffNote;

  /// No description provided for @plEnhancementStandardNote.
  ///
  /// In en, this message translates to:
  /// **'Sharper picture, less banding'**
  String get plEnhancementStandardNote;

  /// No description provided for @plEnhancementMovieNote.
  ///
  /// In en, this message translates to:
  /// **'Clearer low-resolution films and series'**
  String get plEnhancementMovieNote;

  /// No description provided for @plEnhancementAnimeNote.
  ///
  /// In en, this message translates to:
  /// **'Crisper lines, made for animation'**
  String get plEnhancementAnimeNote;

  /// No description provided for @plEnhancementInUse.
  ///
  /// In en, this message translates to:
  /// **'In use'**
  String get plEnhancementInUse;

  /// No description provided for @plEnhancementHdr.
  ///
  /// In en, this message translates to:
  /// **'This is HDR video, shown as it is.'**
  String get plEnhancementHdr;

  /// No description provided for @plEnhancementTooSlow.
  ///
  /// In en, this message translates to:
  /// **'Using “{mode}” because playback was not smooth. Choose again to retry.'**
  String plEnhancementTooSlow(String mode);

  /// No description provided for @plEnhancementTooSlowOff.
  ///
  /// In en, this message translates to:
  /// **'Turned off because playback was not smooth. Choose again to retry.'**
  String get plEnhancementTooSlowOff;

  /// No description provided for @plEnhancementLowered.
  ///
  /// In en, this message translates to:
  /// **'Playback was not smooth. Picture enhancement is now “{mode}”'**
  String plEnhancementLowered(String mode);

  /// No description provided for @plEnhancementLoweredOff.
  ///
  /// In en, this message translates to:
  /// **'Playback was not smooth. Picture enhancement is now off'**
  String get plEnhancementLoweredOff;

  /// No description provided for @plEnhancementReduced.
  ///
  /// In en, this message translates to:
  /// **'{chosen}, reduced to {active}'**
  String plEnhancementReduced(String chosen, String active);

  /// No description provided for @plEnhancementUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Not available for this video'**
  String get plEnhancementUnsupported;

  /// No description provided for @plEnhancementNoGpu.
  ///
  /// In en, this message translates to:
  /// **'Needs graphics acceleration'**
  String get plEnhancementNoGpu;

  /// No description provided for @plHighlights.
  ///
  /// In en, this message translates to:
  /// **'HDR highlights'**
  String get plHighlights;

  /// No description provided for @plHighlightsHint.
  ///
  /// In en, this message translates to:
  /// **'Shows lamps, the sun and reflections in SDR video brighter. Weaker at high screen brightness; uses more battery.'**
  String get plHighlightsHint;

  /// No description provided for @plSmoothMotion.
  ///
  /// In en, this message translates to:
  /// **'Smooth motion'**
  String get plSmoothMotion;

  /// No description provided for @plSmoothMotionHint.
  ///
  /// In en, this message translates to:
  /// **'Makes motion in 24 and 30 fps video smoother without adding detail. Fast action may show flaws; uses more battery.'**
  String get plSmoothMotionHint;

  /// No description provided for @plSmoothMotionDownload.
  ///
  /// In en, this message translates to:
  /// **'Download the smooth motion model?'**
  String get plSmoothMotionDownload;

  /// No description provided for @plSmoothMotionDownloadMessage.
  ///
  /// In en, this message translates to:
  /// **'{size}, downloaded once and then available offline.'**
  String plSmoothMotionDownloadMessage(String size);

  /// No description provided for @plSmoothMotionDownloadConfirm.
  ///
  /// In en, this message translates to:
  /// **'Download and turn on'**
  String get plSmoothMotionDownloadConfirm;

  /// No description provided for @plSmoothMotionDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading {percent}%'**
  String plSmoothMotionDownloading(String percent);

  /// No description provided for @plSmoothMotionCancelHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to cancel the download.'**
  String get plSmoothMotionCancelHint;

  /// No description provided for @plSmoothMotionStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting'**
  String get plSmoothMotionStarting;

  /// No description provided for @plSmoothMotionNotNeeded.
  ///
  /// In en, this message translates to:
  /// **'Not needed for this video'**
  String get plSmoothMotionNotNeeded;

  /// No description provided for @plSmoothMotionPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused during faster playback'**
  String get plSmoothMotionPaused;

  /// No description provided for @plSmoothMotionUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Not available for this video'**
  String get plSmoothMotionUnsupported;

  /// No description provided for @plSmoothMotionTooSlow.
  ///
  /// In en, this message translates to:
  /// **'Paused: device too slow'**
  String get plSmoothMotionTooSlow;

  /// No description provided for @plSmoothMotionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not start'**
  String get plSmoothMotionFailed;

  /// No description provided for @plSmoothMotionModel.
  ///
  /// In en, this message translates to:
  /// **'Smooth motion model'**
  String get plSmoothMotionModel;

  /// No description provided for @plSmoothMotionModelRemove.
  ///
  /// In en, this message translates to:
  /// **'This turns smooth motion off. Turning it on again downloads the model again.'**
  String get plSmoothMotionModelRemove;

  /// No description provided for @plDeinterlace.
  ///
  /// In en, this message translates to:
  /// **'Deinterlacing'**
  String get plDeinterlace;

  /// No description provided for @plDeinterlaceAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get plDeinterlaceAuto;

  /// No description provided for @plPreviousChapter.
  ///
  /// In en, this message translates to:
  /// **'Previous chapter'**
  String get plPreviousChapter;

  /// No description provided for @plNextChapter.
  ///
  /// In en, this message translates to:
  /// **'Next chapter'**
  String get plNextChapter;

  /// No description provided for @plEpisodes.
  ///
  /// In en, this message translates to:
  /// **'Episodes'**
  String get plEpisodes;

  /// No description provided for @plPreviousEpisode.
  ///
  /// In en, this message translates to:
  /// **'Previous episode'**
  String get plPreviousEpisode;

  /// No description provided for @plNextEpisode.
  ///
  /// In en, this message translates to:
  /// **'Next episode'**
  String get plNextEpisode;

  /// No description provided for @plListSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get plListSearch;

  /// No description provided for @plListNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get plListNoMatch;

  /// No description provided for @plShortcutPercent.
  ///
  /// In en, this message translates to:
  /// **'Jump to 0% – 90%'**
  String get plShortcutPercent;

  /// No description provided for @plKeyHint.
  ///
  /// In en, this message translates to:
  /// **'Select a command, then press its new key: a letter or a sign, alone or with Shift. Esc cancels. Keys of other commands cannot be taken.'**
  String get plKeyHint;

  /// No description provided for @plKeyPress.
  ///
  /// In en, this message translates to:
  /// **'Press a key…'**
  String get plKeyPress;

  /// No description provided for @plKeyTaken.
  ///
  /// In en, this message translates to:
  /// **'{key} belongs to “{command}”. The key was not changed.'**
  String plKeyTaken(String key, String command);

  /// No description provided for @plKeyUnusable.
  ///
  /// In en, this message translates to:
  /// **'{key} cannot be used here. The key was not changed.'**
  String plKeyUnusable(String key);

  /// No description provided for @plKeyResetMessage.
  ///
  /// In en, this message translates to:
  /// **'All commands of the player get their built-in keys back. Other settings stay as they are.'**
  String get plKeyResetMessage;

  /// No description provided for @onlineSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Online subtitles'**
  String get onlineSubtitles;

  /// No description provided for @openSubtitlesTitle.
  ///
  /// In en, this message translates to:
  /// **'Online subtitles (OpenSubtitles)'**
  String get openSubtitlesTitle;

  /// No description provided for @openSubtitlesSummary.
  ///
  /// In en, this message translates to:
  /// **'Search and download subtitles from OpenSubtitles.com'**
  String get openSubtitlesSummary;

  /// No description provided for @openSubtitlesCloudHint.
  ///
  /// In en, this message translates to:
  /// **'Ready to use without an API key. Shared free download quota may be limited.'**
  String get openSubtitlesCloudHint;

  /// No description provided for @openSubtitlesLocalHint.
  ///
  /// In en, this message translates to:
  /// **'Use your own OpenSubtitles.com API key to connect directly.'**
  String get openSubtitlesLocalHint;

  /// No description provided for @openSubtitlesApiKey.
  ///
  /// In en, this message translates to:
  /// **'API key'**
  String get openSubtitlesApiKey;

  /// No description provided for @openSubtitlesRequestKey.
  ///
  /// In en, this message translates to:
  /// **'Create an OpenSubtitles API key'**
  String get openSubtitlesRequestKey;

  /// No description provided for @openSubtitlesRequestKeyHint.
  ///
  /// In en, this message translates to:
  /// **'Sign in on opensubtitles.com, open API Consumers, and create a consumer key.'**
  String get openSubtitlesRequestKeyHint;

  /// No description provided for @openSubtitlesPasteKey.
  ///
  /// In en, this message translates to:
  /// **'Paste your API key'**
  String get openSubtitlesPasteKey;

  /// No description provided for @openSubtitlesPasteKeyHint.
  ///
  /// In en, this message translates to:
  /// **'Paste the consumer API key above and tap Verify and save.'**
  String get openSubtitlesPasteKeyHint;

  /// No description provided for @openSubtitlesForgetKey.
  ///
  /// In en, this message translates to:
  /// **'Forget saved API key'**
  String get openSubtitlesForgetKey;

  /// No description provided for @openSubtitlesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search subtitles by title'**
  String get openSubtitlesSearchHint;

  /// No description provided for @openSubtitlesAllLanguages.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get openSubtitlesAllLanguages;

  /// No description provided for @openSubtitlesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No matching subtitles found.'**
  String get openSubtitlesEmpty;

  /// No description provided for @errOpenSubtitlesKeyRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter an OpenSubtitles API key first.'**
  String get errOpenSubtitlesKeyRequired;

  /// No description provided for @errOpenSubtitlesAuth.
  ///
  /// In en, this message translates to:
  /// **'OpenSubtitles rejected this API key.'**
  String get errOpenSubtitlesAuth;

  /// No description provided for @errOpenSubtitlesNotFound.
  ///
  /// In en, this message translates to:
  /// **'Subtitle not found on OpenSubtitles.'**
  String get errOpenSubtitlesNotFound;

  /// No description provided for @errOpenSubtitlesQuotaExceeded.
  ///
  /// In en, this message translates to:
  /// **'Daily OpenSubtitles download limit reached. Try again later or configure your own API key in Settings.'**
  String get errOpenSubtitlesQuotaExceeded;

  /// No description provided for @errOpenSubtitlesRateLimited.
  ///
  /// In en, this message translates to:
  /// **'OpenSubtitles is rate-limiting requests. Try again shortly.'**
  String get errOpenSubtitlesRateLimited;

  /// No description provided for @errOpenSubtitlesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'OpenSubtitles is temporarily unavailable.'**
  String get errOpenSubtitlesUnavailable;

  /// No description provided for @sourceVoiceFill.
  ///
  /// In en, this message translates to:
  /// **'Fill in by voice'**
  String get sourceVoiceFill;

  /// No description provided for @sourceVoiceFillHint.
  ///
  /// In en, this message translates to:
  /// **'Say the address, username and password, then check them before connecting'**
  String get sourceVoiceFillHint;

  /// No description provided for @sourceVoiceExample.
  ///
  /// In en, this message translates to:
  /// **'Say the type, address, username and password, for example: “Jellyfin, address 192.168.1.10, port 8096, username admin, password a b c 1 2 3”.'**
  String get sourceVoiceExample;

  /// No description provided for @sourceVoiceCloudNotice.
  ///
  /// In en, this message translates to:
  /// **'Details like these mix digits, letters and symbols, so a cloud speech model recognizes them. Recording starts as soon as you tap OK. The recording goes through OpenPlayX to Microsoft Azure for recognition; OpenPlayX keeps neither the recording nor the result. You can leave out the password and say only the rest, or tap Cancel to fill in the form by hand.'**
  String get sourceVoiceCloudNotice;

  /// No description provided for @sourceVoiceConfirm.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get sourceVoiceConfirm;

  /// No description provided for @sourceVoiceFinish.
  ///
  /// In en, this message translates to:
  /// **'Done speaking'**
  String get sourceVoiceFinish;

  /// No description provided for @sourceVoiceSpellHint.
  ///
  /// In en, this message translates to:
  /// **'Say usernames and passwords one character at a time, for example “capital K, hash, 3”.'**
  String get sourceVoiceSpellHint;

  /// No description provided for @sourceVoiceRecognizing.
  ///
  /// In en, this message translates to:
  /// **'Recognizing…'**
  String get sourceVoiceRecognizing;

  /// No description provided for @sourceVoiceFilled.
  ///
  /// In en, this message translates to:
  /// **'Filled in from what was heard. Check it before connecting, especially the username and password.'**
  String get sourceVoiceFilled;

  /// No description provided for @sourceVoiceNothingHeard.
  ///
  /// In en, this message translates to:
  /// **'Nothing to fill in was heard. Say it again, or fill in the form by hand.'**
  String get sourceVoiceNothingHeard;

  /// No description provided for @sourceVoiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Voice recognition is unavailable right now. Try again later, or fill in the form by hand.'**
  String get sourceVoiceUnavailable;

  /// No description provided for @sourceVoiceQuotaExceeded.
  ///
  /// In en, this message translates to:
  /// **'Today\'s voice recognitions are used up. Try again tomorrow, or fill in the form by hand.'**
  String get sourceVoiceQuotaExceeded;

  /// No description provided for @sourceVoiceFailed.
  ///
  /// In en, this message translates to:
  /// **'Recognition did not succeed. Check your network and try again, or fill in the form by hand.'**
  String get sourceVoiceFailed;

  /// No description provided for @sourceVoiceChooseType.
  ///
  /// In en, this message translates to:
  /// **'Your details are noted. Choose a source type and they go into its form.'**
  String get sourceVoiceChooseType;

  /// No description provided for @pluginMetadataBangumiSummary.
  ///
  /// In en, this message translates to:
  /// **'Anime & shows'**
  String get pluginMetadataBangumiSummary;

  /// No description provided for @plgBangumiInstance.
  ///
  /// In en, this message translates to:
  /// **'Bangumi public API'**
  String get plgBangumiInstance;

  /// No description provided for @catBangumiSummary.
  ///
  /// In en, this message translates to:
  /// **'Look up anime and show metadata from Bangumi'**
  String get catBangumiSummary;

  /// No description provided for @catBangumiToggle.
  ///
  /// In en, this message translates to:
  /// **'Built-in public service; no access token required. Automatic lookup has no separate toggle yet.'**
  String get catBangumiToggle;

  /// No description provided for @catBangumiData.
  ///
  /// In en, this message translates to:
  /// **'Lookups send the parsed title and year to Bangumi, never file contents.'**
  String get catBangumiData;

  /// No description provided for @catBangumiCap.
  ///
  /// In en, this message translates to:
  /// **'Look up metadata'**
  String get catBangumiCap;

  /// No description provided for @catBangumiCapDesc.
  ///
  /// In en, this message translates to:
  /// **'Search and match anime and episode metadata; the App does the writing'**
  String get catBangumiCapDesc;

  /// No description provided for @serverMetadataPriority.
  ///
  /// In en, this message translates to:
  /// **'Media server metadata'**
  String get serverMetadataPriority;

  /// No description provided for @serverMetadataPriorityDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose whether Jellyfin, Emby, and Plex show artwork and details from your server first.'**
  String get serverMetadataPriorityDescription;

  /// No description provided for @serverMetadataPriorityServer.
  ///
  /// In en, this message translates to:
  /// **'Prefer server details'**
  String get serverMetadataPriorityServer;

  /// No description provided for @serverMetadataPriorityApp.
  ///
  /// In en, this message translates to:
  /// **'Prefer local matching'**
  String get serverMetadataPriorityApp;

  /// No description provided for @serverMetadataFallback.
  ///
  /// In en, this message translates to:
  /// **'Fill in missing details'**
  String get serverMetadataFallback;

  /// No description provided for @serverMetadataFallbackDescription.
  ///
  /// In en, this message translates to:
  /// **'Automatically fill in missing posters, overviews, ratings, or cast when your server doesn\'t have them.'**
  String get serverMetadataFallbackDescription;

  /// No description provided for @scrapePolicySection.
  ///
  /// In en, this message translates to:
  /// **'Matching policy'**
  String get scrapePolicySection;

  /// No description provided for @scrapeStorageSection.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get scrapeStorageSection;

  /// No description provided for @autoFetchMediaInfo.
  ///
  /// In en, this message translates to:
  /// **'Automatically fetch media info'**
  String get autoFetchMediaInfo;

  /// No description provided for @autoFetchMediaInfoDescription.
  ///
  /// In en, this message translates to:
  /// **'Automatically match posters, synopses, and details for movies and TV shows.'**
  String get autoFetchMediaInfoDescription;

  /// No description provided for @serverMetadataFallbackPausedByGlobal.
  ///
  /// In en, this message translates to:
  /// **'Automatic fallback is paused while global fetching is off.'**
  String get serverMetadataFallbackPausedByGlobal;

  /// No description provided for @autoFetchPausedTitle.
  ///
  /// In en, this message translates to:
  /// **'Automatic fetching is off'**
  String get autoFetchPausedTitle;

  /// No description provided for @autoFetchPausedDescription.
  ///
  /// In en, this message translates to:
  /// **'Automatic matching is paused for all servers and file sources. Existing metadata, server info, manual matching, and playback are unaffected.'**
  String get autoFetchPausedDescription;

  /// No description provided for @autoMatchMedia.
  ///
  /// In en, this message translates to:
  /// **'Auto-match media'**
  String get autoMatchMedia;

  /// No description provided for @autoMatchOffInSettings.
  ///
  /// In en, this message translates to:
  /// **'Off in Settings'**
  String get autoMatchOffInSettings;

  /// No description provided for @autoMatchOffForServer.
  ///
  /// In en, this message translates to:
  /// **'Off for this server'**
  String get autoMatchOffForServer;

  /// No description provided for @autoMatchOffStatus.
  ///
  /// In en, this message translates to:
  /// **'Auto-match off'**
  String get autoMatchOffStatus;

  /// No description provided for @cloudPhoneSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your phone'**
  String get cloudPhoneSignIn;

  /// No description provided for @cloudPhoneSignInHint.
  ///
  /// In en, this message translates to:
  /// **'Scan with your phone to sign in'**
  String get cloudPhoneSignInHint;

  /// No description provided for @cloudPhoneFooter.
  ///
  /// In en, this message translates to:
  /// **'Files are only read. The sign-in is encrypted for this TV alone and is not kept on the phone or in the Space.'**
  String get cloudPhoneFooter;

  /// No description provided for @cloudPhoneBadgeScan.
  ///
  /// In en, this message translates to:
  /// **'Waiting for scan'**
  String get cloudPhoneBadgeScan;

  /// No description provided for @cloudPhoneBadgeSignIn.
  ///
  /// In en, this message translates to:
  /// **'Waiting for sign-in'**
  String get cloudPhoneBadgeSignIn;

  /// No description provided for @cloudPhoneBadgePreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing'**
  String get cloudPhoneBadgePreparing;

  /// No description provided for @cloudPhoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Finish signing in on your phone'**
  String get cloudPhoneTitle;

  /// No description provided for @cloudPhoneStepOpen.
  ///
  /// In en, this message translates to:
  /// **'Open “Settings” in OpenPlayX on your phone'**
  String get cloudPhoneStepOpen;

  /// No description provided for @cloudPhoneStepScan.
  ///
  /// In en, this message translates to:
  /// **'Tap the scan icon at the top and scan this QR code'**
  String get cloudPhoneStepScan;

  /// No description provided for @cloudPhoneStepSignIn.
  ///
  /// In en, this message translates to:
  /// **'Follow the phone to sign in to {service}'**
  String cloudPhoneStepSignIn(String service);

  /// No description provided for @cloudPhoneCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Or tap “Enter pairing code” on the scan page'**
  String get cloudPhoneCodeHint;

  /// No description provided for @cloudPhoneExpiresIn.
  ///
  /// In en, this message translates to:
  /// **'QR code expires in {remaining}'**
  String cloudPhoneExpiresIn(String remaining);

  /// No description provided for @cloudPhoneConnected.
  ///
  /// In en, this message translates to:
  /// **'Phone connected. Continue on your phone'**
  String get cloudPhoneConnected;

  /// No description provided for @cloudPhoneConnectedHint.
  ///
  /// In en, this message translates to:
  /// **'Sign in to {service} only if your phone shows the same safety code. This screen then continues by itself.'**
  String cloudPhoneConnectedHint(String service);

  /// No description provided for @cloudPhonePreparing.
  ///
  /// In en, this message translates to:
  /// **'Creating QR code…'**
  String get cloudPhonePreparing;

  /// No description provided for @cloudPhonePreparingHint.
  ///
  /// In en, this message translates to:
  /// **'This takes only a few seconds.'**
  String get cloudPhonePreparingHint;

  /// No description provided for @cloudPhoneSpaceTitle.
  ///
  /// In en, this message translates to:
  /// **'First, put the TV and your phone in the same Space'**
  String get cloudPhoneSpaceTitle;

  /// No description provided for @cloudPhoneSpaceHint.
  ///
  /// In en, this message translates to:
  /// **'After joining, you return here to sign in to {service}.'**
  String cloudPhoneSpaceHint(String service);

  /// No description provided for @cloudPhoneSpaceJoin.
  ///
  /// In en, this message translates to:
  /// **'Join the phone’s Space'**
  String get cloudPhoneSpaceJoin;

  /// No description provided for @cloudPhoneSpaceFooter.
  ///
  /// In en, this message translates to:
  /// **'No Space yet? Create one on your phone in “Settings → Sharing & Sync”. No email needed.'**
  String get cloudPhoneSpaceFooter;

  /// No description provided for @cloudPhoneExpired.
  ///
  /// In en, this message translates to:
  /// **'QR code expired'**
  String get cloudPhoneExpired;

  /// No description provided for @cloudPhoneExpiredHint.
  ///
  /// In en, this message translates to:
  /// **'For your security, the QR code works for 10 minutes only.'**
  String get cloudPhoneExpiredHint;

  /// No description provided for @cloudPhoneRegenerate.
  ///
  /// In en, this message translates to:
  /// **'Create a new QR code'**
  String get cloudPhoneRegenerate;

  /// No description provided for @cloudPhoneRejected.
  ///
  /// In en, this message translates to:
  /// **'This sign-in was rejected on the phone'**
  String get cloudPhoneRejected;

  /// No description provided for @cloudPhoneRejectedHint.
  ///
  /// In en, this message translates to:
  /// **'If that was a mistake, create a new QR code and try again.'**
  String get cloudPhoneRejectedHint;

  /// No description provided for @cloudPhoneFailed.
  ///
  /// In en, this message translates to:
  /// **'Can’t create a QR code right now'**
  String get cloudPhoneFailed;

  /// No description provided for @cloudPhoneFailedHint.
  ///
  /// In en, this message translates to:
  /// **'Check the TV’s network connection, then try again.'**
  String get cloudPhoneFailedHint;

  /// No description provided for @cloudSourceSignInNeeded.
  ///
  /// In en, this message translates to:
  /// **'Sign-in needed'**
  String get cloudSourceSignInNeeded;

  /// No description provided for @cloudSourceSignInNeededHint.
  ///
  /// In en, this message translates to:
  /// **'From your Space. Sign in on this TV to watch'**
  String get cloudSourceSignInNeededHint;

  /// No description provided for @cloudSourceReauthorize.
  ///
  /// In en, this message translates to:
  /// **'Reauthorize'**
  String get cloudSourceReauthorize;

  /// No description provided for @cloudSourceReauthorizeHint.
  ///
  /// In en, this message translates to:
  /// **'The authorization expired or was revoked'**
  String get cloudSourceReauthorizeHint;

  /// No description provided for @tvSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to a cloud drive for your TV'**
  String get tvSignInTitle;

  /// No description provided for @tvSignInScanHint.
  ///
  /// In en, this message translates to:
  /// **'Point at the QR code on the TV. On the TV, choose Google Drive or Dropbox, then “Sign in with your phone”.'**
  String get tvSignInScanHint;

  /// No description provided for @tvSignInEnterCode.
  ///
  /// In en, this message translates to:
  /// **'Enter pairing code'**
  String get tvSignInEnterCode;

  /// No description provided for @tvSignInCodeHelp.
  ///
  /// In en, this message translates to:
  /// **'Enter the 10-character code shown on the TV. Upper or lower case both work.'**
  String get tvSignInCodeHelp;

  /// No description provided for @tvSignInCodeNext.
  ///
  /// In en, this message translates to:
  /// **'Next: check the details'**
  String get tvSignInCodeNext;

  /// No description provided for @tvSignInCodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'The code is wrong or has expired. Check it against the TV, or create a new one there.'**
  String get tvSignInCodeInvalid;

  /// No description provided for @tvSignInBrand.
  ///
  /// In en, this message translates to:
  /// **'{brand} TV'**
  String tvSignInBrand(String brand);

  /// No description provided for @tvSignInSameSpace.
  ///
  /// In en, this message translates to:
  /// **'In the same Space as this device'**
  String get tvSignInSameSpace;

  /// No description provided for @tvSignInDrive.
  ///
  /// In en, this message translates to:
  /// **'Cloud drive'**
  String get tvSignInDrive;

  /// No description provided for @tvSignInSafety.
  ///
  /// In en, this message translates to:
  /// **'Safety code'**
  String get tvSignInSafety;

  /// No description provided for @tvSignInSafetyHint.
  ///
  /// In en, this message translates to:
  /// **'Continue only if the TV also shows {code}. Otherwise, reject.'**
  String tvSignInSafetyHint(String code);

  /// No description provided for @tvSignInOnlyTv.
  ///
  /// In en, this message translates to:
  /// **'For this TV only'**
  String get tvSignInOnlyTv;

  /// No description provided for @tvSignInOnlyTvHint.
  ///
  /// In en, this message translates to:
  /// **'The sign-in is encrypted and handed to {name}. Neither this device nor the Space keeps it.'**
  String tvSignInOnlyTvHint(String name);

  /// No description provided for @tvSignInReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Read-only access'**
  String get tvSignInReadOnly;

  /// No description provided for @tvSignInReadOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'OpenPlayX never changes or deletes anything in the drive.'**
  String get tvSignInReadOnlyHint;

  /// No description provided for @tvSignInAction.
  ///
  /// In en, this message translates to:
  /// **'Sign in to {service}'**
  String tvSignInAction(String service);

  /// No description provided for @tvSignInDelivering.
  ///
  /// In en, this message translates to:
  /// **'Handing over to {name}…'**
  String tvSignInDelivering(String name);

  /// No description provided for @tvSignInDeliveringHint.
  ///
  /// In en, this message translates to:
  /// **'Keep OpenPlayX open.'**
  String get tvSignInDeliveringHint;

  /// No description provided for @tvSignInDone.
  ///
  /// In en, this message translates to:
  /// **'{name} is signed in to {service}'**
  String tvSignInDone(String name, String service);

  /// No description provided for @tvSignInDoneHint.
  ///
  /// In en, this message translates to:
  /// **'Now choose the folder to watch on the TV.'**
  String get tvSignInDoneHint;

  /// No description provided for @tvSignInFinish.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get tvSignInFinish;

  /// No description provided for @tvSignInOtherSpace.
  ///
  /// In en, this message translates to:
  /// **'This device and the TV are in different Spaces'**
  String get tvSignInOtherSpace;

  /// No description provided for @tvSignInOtherSpaceHint.
  ///
  /// In en, this message translates to:
  /// **'Scan with a phone in the TV’s Space, or join that Space with this device first.'**
  String get tvSignInOtherSpaceHint;

  /// No description provided for @tvSignInOpenSpace.
  ///
  /// In en, this message translates to:
  /// **'Open Sharing & Sync'**
  String get tvSignInOpenSpace;

  /// No description provided for @tvSignInUnfinished.
  ///
  /// In en, this message translates to:
  /// **'{service} sign-in not finished'**
  String tvSignInUnfinished(String service);

  /// No description provided for @tvSignInUnfinishedHint.
  ///
  /// In en, this message translates to:
  /// **'The TV is still waiting, so you can try again.'**
  String get tvSignInUnfinishedHint;

  /// No description provided for @tvSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'Sign in again'**
  String get tvSignInAgain;

  /// No description provided for @tvSignInExpired.
  ///
  /// In en, this message translates to:
  /// **'The QR code on the TV has expired'**
  String get tvSignInExpired;

  /// No description provided for @tvSignInExpiredHint.
  ///
  /// In en, this message translates to:
  /// **'Choose “Create a new QR code” on the TV, then scan again.'**
  String get tvSignInExpiredHint;

  /// No description provided for @tvSignInRescan.
  ///
  /// In en, this message translates to:
  /// **'Scan again'**
  String get tvSignInRescan;

  /// No description provided for @tvSignInOtherAccount.
  ///
  /// In en, this message translates to:
  /// **'You signed in with a different account'**
  String get tvSignInOtherAccount;

  /// No description provided for @tvSignInOtherAccountHint.
  ///
  /// In en, this message translates to:
  /// **'The TV used {previous}; this is {current}. With the new account, choose the folder on the TV again.'**
  String tvSignInOtherAccountHint(String current, String previous);

  /// No description provided for @tvSignInKeepAccount.
  ///
  /// In en, this message translates to:
  /// **'Use the previous account'**
  String get tvSignInKeepAccount;

  /// No description provided for @tvSignInUseAccount.
  ///
  /// In en, this message translates to:
  /// **'Use the new account'**
  String get tvSignInUseAccount;

  /// No description provided for @tvSignInUndelivered.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t hand over to {name}'**
  String tvSignInUndelivered(String name);

  /// No description provided for @tvSignInUndeliveredHint.
  ///
  /// In en, this message translates to:
  /// **'Check the network of this device and the TV. Retrying needs no new sign-in.'**
  String get tvSignInUndeliveredHint;

  /// No description provided for @tvSignInLookupFailed.
  ///
  /// In en, this message translates to:
  /// **'Can’t reach the TV right now'**
  String get tvSignInLookupFailed;

  /// No description provided for @tvSignInLookupFailedHint.
  ///
  /// In en, this message translates to:
  /// **'Check this device’s network connection, then try again.'**
  String get tvSignInLookupFailedHint;

  /// No description provided for @recordDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete watch history'**
  String get recordDelete;

  /// No description provided for @recordDeleteSeries.
  ///
  /// In en, this message translates to:
  /// **'Delete the whole show\'s watch history'**
  String get recordDeleteSeries;

  /// No description provided for @recordDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete the watch history of “{title}”?'**
  String recordDeleteTitle(String title);

  /// No description provided for @recordDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Its progress and watched mark will be deleted. Next time it plays from the beginning. This can\'t be undone.'**
  String get recordDeleteBody;

  /// No description provided for @recordDeleteSeriesBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{The progress and watched mark of 1 episode will be deleted. This can\'t be undone.} other{The progress and watched marks of {count} episodes will be deleted. This can\'t be undone.}}'**
  String recordDeleteSeriesBody(int count);

  /// No description provided for @recordReachAll.
  ///
  /// In en, this message translates to:
  /// **'Also deleted on other devices in the same watch group and on {servers}. Video files are kept.'**
  String recordReachAll(String servers);

  /// No description provided for @recordReachDevices.
  ///
  /// In en, this message translates to:
  /// **'Also deleted on other devices in the same watch group. Video files are kept.'**
  String get recordReachDevices;

  /// No description provided for @recordReachServers.
  ///
  /// In en, this message translates to:
  /// **'Also deleted on {servers}. Video files are kept.'**
  String recordReachServers(String servers);

  /// No description provided for @recordReachLocal.
  ///
  /// In en, this message translates to:
  /// **'Video files are kept.'**
  String get recordReachLocal;

  /// No description provided for @recordStartsOver.
  ///
  /// In en, this message translates to:
  /// **'Plays from the beginning next time.'**
  String get recordStartsOver;

  /// No description provided for @recordDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted the watch history of “{title}”'**
  String recordDeleted(String title);

  /// No description provided for @recordDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete. Your watch history hasn\'t changed.'**
  String get recordDeleteFailed;

  /// No description provided for @recordUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get recordUndo;

  /// No description provided for @recordUndoTooLate.
  ///
  /// In en, this message translates to:
  /// **'It\'s too late to undo'**
  String get recordUndoTooLate;

  /// No description provided for @recordPosition.
  ///
  /// In en, this message translates to:
  /// **'Watched to {time}'**
  String recordPosition(String time);

  /// No description provided for @recordLastWatched.
  ///
  /// In en, this message translates to:
  /// **'Last watched'**
  String get recordLastWatched;

  /// No description provided for @recordHistory.
  ///
  /// In en, this message translates to:
  /// **'Viewing history'**
  String get recordHistory;

  /// No description provided for @recordStarted.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get recordStarted;

  /// No description provided for @recordTitles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 title} other{{count} titles}}'**
  String recordTitles(int count);

  /// No description provided for @recordClearAlso.
  ///
  /// In en, this message translates to:
  /// **'Also cleared'**
  String get recordClearAlso;

  /// No description provided for @recordClearGroup.
  ///
  /// In en, this message translates to:
  /// **'Watch group “{name}”'**
  String recordClearGroup(String name);

  /// No description provided for @recordClearDevices.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 device uses this watch history} other{{count} devices share this watch history}}'**
  String recordClearDevices(int count);

  /// No description provided for @recordClearServers.
  ///
  /// In en, this message translates to:
  /// **'Matching titles are marked unwatched and lose their progress'**
  String get recordClearServers;

  /// No description provided for @recordClearWaiting.
  ///
  /// In en, this message translates to:
  /// **'{servers} can\'t be reached right now. Clearing continues once it\'s back.'**
  String recordClearWaiting(String servers);

  /// No description provided for @recordClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all watch history'**
  String get recordClearAll;

  /// No description provided for @recordClearAllAction.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get recordClearAllAction;

  /// No description provided for @recordClearBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{The progress, watched mark and viewing history of 1 title will be deleted. This can\'t be undone.} other{The progress, watched marks and viewing history of {count} titles will be deleted. This can\'t be undone.}}'**
  String recordClearBody(int count);

  /// No description provided for @recordClearing.
  ///
  /// In en, this message translates to:
  /// **'Clearing…'**
  String get recordClearing;

  /// No description provided for @recordCleared.
  ///
  /// In en, this message translates to:
  /// **'All watch history cleared'**
  String get recordCleared;

  /// No description provided for @recordClearFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t clear. Your watch history hasn\'t changed.'**
  String get recordClearFailed;

  /// No description provided for @recordClearNote.
  ///
  /// In en, this message translates to:
  /// **'Only clears progress, watched marks and viewing history. Video files, sources and media info are kept.'**
  String get recordClearNote;

  /// No description provided for @recordMoreHint.
  ///
  /// In en, this message translates to:
  /// **'Hold OK for more'**
  String get recordMoreHint;

  /// No description provided for @recordClearAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear all watch history?'**
  String get recordClearAllTitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'ja',
    'pt',
    'ru',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hans':
            return AppLocalizationsZhHans();
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'ja':
      return AppLocalizationsJa();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
