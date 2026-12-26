// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get home => 'होम';

  @override
  String get library => 'लाइब्रेरी';

  @override
  String get sources => 'स्रोत';

  @override
  String get plugins => 'पूछें';

  @override
  String get settingsPlugins => 'प्लगइन';

  @override
  String get pluginPresetBadge => 'पहले से सेट';

  @override
  String get pluginLocalBadge => 'स्थानीय';

  @override
  String get pluginCustomBadge => 'कस्टम';

  @override
  String get pluginSubtitleRecognition => 'सबटाइटल बनाना';

  @override
  String get pluginMetadataLookup => 'मीडिया की जानकारी खोजना';

  @override
  String get pluginMetadataExtraction => 'फ़िल्मों और शोज़ की जानकारी निकालें';

  @override
  String get pluginWebExploration => 'वेब खोज';

  @override
  String get pluginMediaProcessing => 'मीडिया प्रोसेसिंग';

  @override
  String get pluginAskModel => 'चैट मॉडल';

  @override
  String get pluginAskVoiceInput => 'आवाज़ से पूछना';

  @override
  String get pluginCustomPlugins => 'MCP एक्सटेंशन';

  @override
  String get pluginCustomPluginsHint =>
      'AI टूल देखने के लिए MCP प्रोटोकॉल से कस्टम सेवाएँ जोड़ें।';

  @override
  String get pluginConnectMcp => 'MCP सेवा जोड़ें';

  @override
  String get pluginAiAndVoiceSection => 'AI और आवाज़';

  @override
  String get pluginAiAndVoiceTitle => 'AI चैट और वॉइस इनपुट';

  @override
  String get pluginAiAndVoiceSummary => 'भाषा मॉडल और वॉइस इनपुट';

  @override
  String get pluginRecognitionSummary =>
      'वीडियो में कही गई बातों से सबटाइटल बनाएँ';

  @override
  String get pluginMetadataSection => 'मीडिया की जानकारी';

  @override
  String get pluginMetadataOnline => 'ऑनलाइन मेटाडेटा';

  @override
  String get pluginMetadataLocal => 'स्थानीय मेटाडेटा';

  @override
  String get pluginMetadataFooter =>
      'अलग-अलग सेवाएँ अलग-अलग तरह के मीडिया की जानकारी देती हैं।';

  @override
  String get pluginMetadataTmdbSummary => 'फ़िल्में और सीरीज़';

  @override
  String get pluginMetadataNfoSummary => 'मीडिया के साथ रखी NFO फ़ाइलें पढ़ें';

  @override
  String get pluginNetworkSection => 'नेटवर्क और एक्सटेंशन';

  @override
  String get pluginWebSummary => 'AI के लिए वेब खोज';

  @override
  String get pluginWebServiceSection => 'खोज सेवा';

  @override
  String get pluginWebCustomTitle => 'कस्टम Tavily';

  @override
  String get pluginWebCustomSummary => 'Tavily की API कुंजी डालें';

  @override
  String get pluginMcpEmptyTitle => 'अभी कोई कनेक्शन नहीं है';

  @override
  String get pluginMcpEmptySummary =>
      'बाहरी टूल और सेवाएँ AI असिस्टेंट से जोड़ें।';

  @override
  String get pluginMcpTrustFooter =>
      'सिर्फ़ भरोसेमंद सेवाएँ जोड़ें। कनेक्ट करने के बाद टूल और ऐक्सेस प्रबंधित करें।';

  @override
  String get pluginMcpServicesTitle => 'जुड़ी हुई सेवाएँ';

  @override
  String pluginMcpServiceCount(int count) {
    return '$count सेवाएँ कनेक्ट हैं';
  }

  @override
  String get pluginMediaSources => 'मीडिया स्रोत';

  @override
  String get pluginSourcesSummary => 'मौजूदा मीडिया स्रोत प्रबंधित करें';

  @override
  String get pluginMediaProcessingSummary => 'FFmpeg · इस डिवाइस पर';

  @override
  String get pluginLanguageModelSection => 'भाषा मॉडल';

  @override
  String get pluginVoiceInputSection => 'वॉइस इनपुट';

  @override
  String get pluginCurrentSelection => 'वर्तमान चयन';

  @override
  String get pluginModelPlatformSummary =>
      'सेटअप की ज़रूरत नहीं है। यह सेवा OpenPlayX देता है।';

  @override
  String get pluginVoicePlatformSummary =>
      'सेटअप की ज़रूरत नहीं है। आवाज़ को टेक्स्ट में बदलने के लिए रिकॉर्डिंग अपलोड की जाती हैं।';

  @override
  String get pluginCustomServiceTitle => 'कस्टम सेवा';

  @override
  String get pluginCustomVoiceTitle => 'कस्टम वॉइस सेवा';

  @override
  String get pluginModelCustomSummary => 'अपनी API कुंजी और मॉडल इस्तेमाल करें';

  @override
  String get pluginVoiceCustomSummary => 'पता, मॉडल और API कुंजी सेट करें';

  @override
  String get pluginAsrDefaultSection => 'आवाज़ पहचानने की डिफ़ॉल्ट सेवा';

  @override
  String get pluginAsrLocalSummary =>
      'ऑडियो इसी डिवाइस पर प्रोसेस होता है और अपलोड नहीं होता।';

  @override
  String get pluginAdvancedInfo => 'उन्नत जानकारी';

  @override
  String get pluginAsrLocalTitle => 'डिवाइस पर आवाज़ की पहचान';

  @override
  String get pluginAsrModelsTitle => 'Whisper मॉडल';

  @override
  String get pluginAsrCustomTitle => 'कस्टम आवाज़ पहचान';

  @override
  String get pluginSourcesPermissions =>
      'हर स्रोत के कनेक्शन और लिखने की अनुमति प्रबंधित करें।';

  @override
  String get pluginSourcesOpen => 'स्रोत प्रबंधन खोलें';

  @override
  String get pluginMediaProcessingAvailability =>
      'उपलब्धता इस उपकरण पर निर्भर करती है।';

  @override
  String get pluginSupportedCapabilities => 'उपलब्ध सुविधाएँ';

  @override
  String get pluginMcpConnectionMethod => 'कनेक्ट करने का तरीका';

  @override
  String get pluginMcpManualTitle => 'कस्टम HTTP / MCP';

  @override
  String get pluginMcpManualSummary => 'सेवा का पता डालें';

  @override
  String get pluginMcpConnectorTitle => 'होम कनेक्टर';

  @override
  String get pluginMcpConnectorSummary => 'प्रकाशित MCP सेवा चुनें';

  @override
  String get pluginMcpConnectionFooter =>
      'यह सेवा इस डिवाइस से उपलब्ध होनी चाहिए।';

  @override
  String get pluginMcpPublishedServices => 'प्रकाशित MCP सेवाएँ';

  @override
  String get pluginMcpConnectorEmpty =>
      'यहाँ MCP सेवा इस्तेमाल करने के लिए उसे रिमोट ऐक्सेस में प्रकाशित करें।';

  @override
  String get pluginMcpManualPage => 'MCP सेवा से कनेक्ट करें';

  @override
  String get pluginMcpDetect => 'सेवा खोजें';

  @override
  String get pluginMcpConfirm => 'कनेक्शन की पुष्टि करें';

  @override
  String get pluginMcpEditDetails => 'कनेक्शन की जानकारी बदलें';

  @override
  String get pluginMcpAllowAi => 'AI को ऐक्सेस दें';

  @override
  String get pluginMcpAllowAiLater =>
      'कनेक्ट करने के बाद सेवा की जानकारी में AI का ऐक्सेस प्रबंधित करें।';

  @override
  String get pluginMcpUpdateToken => 'ऐक्सेस टोकन अपडेट करें';

  @override
  String get pluginMcpTokenOptional => 'ऐक्सेस टोकन (वैकल्पिक)';

  @override
  String get pluginVerifyAndSave => 'जाँचें और सेव करें';

  @override
  String get pluginUsePlatform => 'प्लैटफ़ॉर्म की सेवा इस्तेमाल करें';

  @override
  String get pluginPlatformService => 'प्लैटफ़ॉर्म की सेवा';

  @override
  String get pluginServiceMode => 'सेवा का मोड';

  @override
  String get pluginPlatformPreset => 'प्लैटफ़ॉर्म का प्रीसेट';

  @override
  String get pluginPublicService => 'सार्वजनिक सेवा';

  @override
  String get pluginVoiceUploadNotice =>
      'आवाज़ की रिकॉर्डिंग आपकी चुनी सेवा को भेजी जाती है। API कुंजी इसी डिवाइस पर रहती है।';

  @override
  String get pluginNfoContents =>
      'मीडिया के साथ रखी NFO फ़ाइलों से शीर्षक, सारांश और दूसरी जानकारी पढ़ें।';

  @override
  String get pluginTmdbCustomKey => 'अपनी API कुंजी';

  @override
  String get pluginSetAsDefault => 'डिफ़ॉल्ट बनाएँ';

  @override
  String get pluginWhisperAvailable => 'डाउनलोड के लिए उपलब्ध';

  @override
  String get pluginWhisperTiny => 'सबसे तेज़, सबसे कम संसाधन लेता है';

  @override
  String get pluginWhisperBase => 'गति और पहचान की गुणवत्ता का संतुलन';

  @override
  String get pluginWhisperSmall => 'बेहतर पहचान, ज़्यादा संसाधन लेता है';

  @override
  String get pluginWhisperRecommended => 'शुरू करने के लिए सुझाया गया मॉडल';

  @override
  String get aiTools => 'AI टूल';

  @override
  String get aiToolsTvLookup => 'टीवी शो और उनके प्रसारण की तारीखें खोजें';

  @override
  String get aiToolsAnimeLookup => 'ऐनिमे खोजें';

  @override
  String get extCategorySearch => 'खोज';

  @override
  String get extCategoryDownload => 'डाउनलोड';

  @override
  String get extCategoryWatch => 'देखें';

  @override
  String get aiToolsLibrary => 'लाइब्रेरी और प्लेबैक';

  @override
  String get aiToolsWebSummary =>
      'वेब पर खोजें या एक विशिष्ट पृष्ठ के सामग्री को पढ़ें।';

  @override
  String get aiToolsOpen => 'खुले टूल';

  @override
  String get aiToolsSettings => 'सेटिंग खोलें';

  @override
  String get aiToolsUse => 'असिस्टेंट में इस्तेमाल करें';

  @override
  String aiToolsDraft(String tool) {
    return 'मेरी मदद के लिए $tool इस्तेमाल करें: ';
  }

  @override
  String get pluginAiMethods => 'AI के लिए उपलब्ध तरीके';

  @override
  String get settings => 'सेटिंग';

  @override
  String get settingsGeneral => 'सामान्य';

  @override
  String get settingsAccount => 'खाता';

  @override
  String get settingsMediaLibrary => 'मीडिया लाइब्रेरी';

  @override
  String get settingsApplication => 'ऐप';

  @override
  String get system => 'सिस्टम';

  @override
  String get light => 'हल्का';

  @override
  String get dark => 'गहरा';

  @override
  String get themeAppleTv => 'एप्पल TV';

  @override
  String get themeBlueRadiance => 'ब्लू रेडिएशन';

  @override
  String get themePurpleHaze => 'Purple Haze के बारे में';

  @override
  String get themeWmc => 'WMC';

  @override
  String get appearance => 'दिखावट';

  @override
  String get themeMode => 'थीम';

  @override
  String get themeDescription =>
      'थीम अभी लागू होगी और ऐप फिर खोलने पर बनी रहेगी।';

  @override
  String get language => 'भाषा';

  @override
  String get preferenceSaveFailed => 'प्राथमिकताओं को नहीं बचा सकता';

  @override
  String get preferenceSaveRetry =>
      'अपने बदलाव को सहेजा नहीं गया था. कनेक्शन की जाँच करें या खाता सिंक्रनाइज़ में संघर्ष को हल करें, फिर पुनः चलाएं.';

  @override
  String get manage => 'प्रबंधित करें';

  @override
  String get about => 'OpenPlayX के बारे में';

  @override
  String get aboutDescription =>
      'आपकी मीडिया लाइब्रेरी।\nदूसरे डिवाइस पर देखना जारी रखें।';

  @override
  String get aboutWebsite => 'आधिकारिक वेबसाइट';

  @override
  String get aboutWebsiteOpenFailed => 'OpenPlayX वेबसाइट को नहीं खोला जा सका।';

  @override
  String get retry => 'फिर कोशिश करें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get aiSettingsSaved => 'सेव हो गया।';

  @override
  String get save => 'सेव करें';

  @override
  String get add => 'जोड़ें';

  @override
  String get delete => 'मिटाएँ';

  @override
  String get remove => 'हटाएँ';

  @override
  String get close => 'बंद करें';

  @override
  String get openFile => 'फ़ाइल खोलें';

  @override
  String get welcome => 'OpenPlayX में आपका स्वागत है';

  @override
  String get welcomeDescription =>
      'जहाँ रुके थे वहीं से देखें या अपनी लाइब्रेरी ब्राउज़ करें।';

  @override
  String get welcomeStartDescription => 'शुरू करने का तरीका चुनें।';

  @override
  String get welcomeAccount => 'साइन इन करें या एक खाता बनाएं';

  @override
  String get welcomeEmail => 'ईमेल से जारी रखें';

  @override
  String get welcomeJoinHint =>
      'स्पेस के एडमिन से इस डिवाइस को अनुमति देने के लिए अपना QR कोड स्कैन करने को कहें। खाते की ज़रूरत नहीं है।';

  @override
  String get welcomeShowQr => 'QR कोड दिखाएँ';

  @override
  String get welcomeSkip => 'अभी छोड़ें';

  @override
  String get welcomeBack => 'वापस स्वागत करने के लिए';

  @override
  String get welcomeSyncRecoveryHint =>
      'यह डिवाइस अभी भी अंतरिक्ष से जुड़ा हुआ है. आप सिंक्रनाइज़ करने के लिए एक और तरीका चुनने के लिए फिर से सिंक्रनाइज़ या डिस्कनेक्ट कर सकते हैं।';

  @override
  String get welcomeWaitingApproval => 'admin अनुमोदन के लिए इंतजार';

  @override
  String get welcomePairExpired =>
      'यह QR कोड समाप्त हो गया है. एक नया प्राप्त करें और फिर से कोशिश करें.';

  @override
  String get welcomePairDeclined =>
      'यह जोड़ने का अनुरोध समाप्त हो गया है. एक नया कोड प्राप्त करें और फिर से कोशिश करें.';

  @override
  String get welcomeLibrarySyncing => 'आपकी साझा लाइब्रेरी सिंक हो रही है…';

  @override
  String get welcomeSharedEmptyAdmin =>
      'इस स्पेस में अभी कोई मीडिया नहीं है। कोई मीडिया स्रोत जोड़ें।';

  @override
  String get welcomeSharedEmptyMember =>
      'इस स्पेस में अभी कोई मीडिया नहीं है। स्पेस के एडमिन से मीडिया जोड़ने को कहें।';

  @override
  String get continueWatching => 'देखना जारी रखें';

  @override
  String get continueEmpty =>
      'जो वीडियो आप अभी तक पूरा नहीं कर चुके हैं, वे यहां दिखाई देंगे।';

  @override
  String get recentEmpty =>
      'अभी तक कोई प्लेबैक इतिहास नहीं है. अपने पुस्तकालय या स्रोतों से एक वीडियो चुनें.';

  @override
  String get rewatch => 'फिर से खेलने के लिए समाप्त';

  @override
  String get libraryOpenFailed =>
      'पुस्तकालय नहीं खोला जा सकता. फिर से कोशिश करें.';

  @override
  String get platformUnsupported => 'इस प्लैटफ़ॉर्म पर प्लेबैक उपलब्ध नहीं है।';

  @override
  String get historyUnavailable =>
      'इस प्लेबैक रिकॉर्ड से फ़ाइल उपलब्ध नहीं है।';

  @override
  String get fileUnavailable => 'फ़ाइल उपलब्ध नहीं है';

  @override
  String get historyOpenFailed =>
      'इस आइटम को नहीं खेल सकता. फ़ाइल और इसकी स्रोत की जांच करें.';

  @override
  String get libraryLoadFailed =>
      'पुस्तकालय नहीं खोला जा सकता. वापस जाओ और फिर से कोशिश करें.';

  @override
  String get createLibrary => 'लाइब्रेरी बनाएँ';

  @override
  String get contentType => 'सामग्री प्रकार';

  @override
  String get mixed => 'मिश्रण';

  @override
  String get movie => 'फिल्में';

  @override
  String get series => 'श्रृंखला';

  @override
  String get homeVideos => 'Home वीडियो';

  @override
  String get audio => 'ऑडियो';

  @override
  String get chooseScopeSource => 'स्कैन करने के लिए एक स्रोत चुनें';

  @override
  String get addEnabledSource => 'पहले एक स्रोत जोड़ें और सक्षम करें।';

  @override
  String get bindFailed =>
      'संसाधन को जोड़ने में सक्षम नहीं है. कनेक्शन की जाँच करें और रिट्री करें.';

  @override
  String get scanFailedRetained =>
      'स्कैन विफल रहा है. पहले इंडेक्स किए गए मीडिया पुस्तकालय में रहते हैं. फिर से कोशिश करें.';

  @override
  String get localUnavailable => 'स्थानीय फ़ाइल उपलब्ध नहीं';

  @override
  String get watchedSuffix => ' · समाप्त';

  @override
  String get missingOnScan => 'अंतिम स्कैन इस फ़ाइल को नहीं पाया';

  @override
  String get verifyOnPlay => 'फ़ाइल की उपलब्धता प्लेबैक के समय जाँची जाती है';

  @override
  String get chooseVersion => 'एक संस्करण चुनें. प्लेबैक स्थान अलग हैं।';

  @override
  String get season => 'मौसम';

  @override
  String get episode => 'घटनाएं';

  @override
  String get media => 'मीडिया';

  @override
  String get previousPage => 'पिछला';

  @override
  String get nextPage => 'अगले';

  @override
  String get versionOpenFailed =>
      'इस संस्करण को खोला नहीं जा सकता. इसकी स्रोत की जांच करें या एक और विकल्प चुनें.';

  @override
  String get addToLibrary => 'एक और पुस्तकालय में जोड़ें';

  @override
  String get chooseLibrary => 'पुस्तकालय चुनें';

  @override
  String get correctTitle => 'Edit शीर्षक';

  @override
  String get continueIncludingHistory =>
      'देखना जारी रखें (अपने पुस्तकालय के बाहर आइटम सहित)';

  @override
  String get allLibraries => 'सभी पुस्तकालय';

  @override
  String get renameLibrary => 'लाइब्रेरी का पुनरावृत्ति';

  @override
  String get addSourceScope => 'Source scope को जोड़ें';

  @override
  String get deleteLibrary => 'पुस्तकालय को हटाएं';

  @override
  String get deleteLibraryConfirm => 'इस पुस्तकालय को हटा दें?';

  @override
  String get deleteLibraryDescription =>
      'यह पुस्तकालय को हटाता है. आपके मीडिया, मूल फ़ाइलों और पसंदीदा रहते हैं.';

  @override
  String get searchLibrary => 'लाइब्रेरी में खोजें';

  @override
  String get allSources => 'सभी स्रोत';

  @override
  String get allTypes => 'सभी प्रकार';

  @override
  String get video => 'वीडियो';

  @override
  String get allWatchStates => 'सभी देशों की नजर';

  @override
  String get watched => 'खत्म';

  @override
  String get unwatched => 'अविभाज्य';

  @override
  String get restoreIgnored =>
      'अगले स्कैन में अनदेखी किए गए आइटम को पुनर्स्थापित करें';

  @override
  String get sourceNeedsSetup => 'स्रोत का सेटअप ज़रूरी है';

  @override
  String get rescan => 'बचाव';

  @override
  String get removeBinding => 'फ़ाइल स्रोत को हटाएं';

  @override
  String get removeBindingConfirm => 'इस फ़ाइल के स्रोत को हटा दें?';

  @override
  String get createFirstLibrary => 'अपना पहला पुस्तकालय बनाएं';

  @override
  String get noMatchingMedia => 'मीडिया को नहीं मिला';

  @override
  String get libraryEmpty =>
      'अभी तक कोई मीडिया नहीं है. स्कैन करने या फिर से स्कैन करने के लिए कहां चुनें.';

  @override
  String get browseFailed => 'नहीं जा सकता. स्रोत की जाँच करें और रिट्री करें.';

  @override
  String get scopeDescription =>
      'एक फ़ोल्डर या सर्वर लाइब्रेरी का चयन करें जिसे आप एक्सेस कर सकते हैं. स्कैन आपके लाइब्रेरी में मीडिया को डाउनलोड किए बिना जोड़ता है.';

  @override
  String get parent => 'माता-पिता का फ़ोल्डर';

  @override
  String get loadMore => 'अधिक लोड करें';

  @override
  String get rootFolder => 'रूट फ़ोल्डर';

  @override
  String get confirmScanScope => 'इस सीमा को स्कैन करें';

  @override
  String get chooseScanScope => 'स्कैनिंग स्कोप का चयन करें';

  @override
  String get defaultDescription =>
      'डिफ़ॉल्ट लागू होते हैं जब कोई स्रोत चुना जाता है. मौजूदा संसाधनों को अपने मूल स्रोत और खाते को बनाए रखते हैं.';

  @override
  String get defaultBrowse => 'ब्राउज़िंग का डिफ़ॉल्ट स्रोत';

  @override
  String get defaultResolve => 'संसाधन खोजने का डिफ़ॉल्ट स्रोत';

  @override
  String get localFolder => 'स्थानीय फ़ोल्डर';

  @override
  String get pickFolderFailed =>
      'एक फ़ोल्डर का चयन नहीं किया जा सकता. फिर से कोशिश करें.';

  @override
  String get openBrowserFailed =>
      'ब्राउज़र नहीं खोला जा सकता है. रिट्री करने के लिए साइन-इन लिंक का उपयोग करें.';

  @override
  String get noPlexServers => 'इस Plex खाते में कोई एक्सेस सर्वर नहीं है।';

  @override
  String get plexSignInFailed => 'Plex Sign-in असफल रहा. फिर से कोशिश करें.';

  @override
  String get enterToken => 'कनेक्ट करने के लिए एक एक्सेस टोकन दर्ज करें।';

  @override
  String get signInPlexFirst => 'Plex में साइन इन करें और पहले एक सर्वर चुनें।';

  @override
  String get connectionFormFailed =>
      'कनेक्शन विफल हो गया है. पता और मान्यताओं की जांच करें.';

  @override
  String get hidePassword => 'पासवर्ड छिपाएं';

  @override
  String get showPassword => 'पासवर्ड दिखाएं';

  @override
  String get copyPassword => 'पासवर्ड कॉपी करें';

  @override
  String get passwordCopied => 'पासवर्ड कॉपी';

  @override
  String get address => 'पते';

  @override
  String get addressHint => '192.168.1.10 या https://media.example.com';

  @override
  String get username => 'उपयोगकर्ता नाम';

  @override
  String get guestHelp =>
      'मेहमान के लिए उपयोगकर्ता नाम और पासवर्ड खाली छोड़ दें।';

  @override
  String get password => 'पासवर्ड';

  @override
  String get keepCredentials => 'वर्तमान पंजीकरण को रखने के लिए खाली छोड़ दें।';

  @override
  String get advanced => 'उन्नत';

  @override
  String get port => 'पोर्ट';

  @override
  String get optionalPath => 'पथ (वैकल्पिक)';

  @override
  String get smbPathHint => 'Share / वीडियो फ़ोल्डर';

  @override
  String get serverPathHint => 'उदाहरण के लिए jellyfin; अन्यथा खाली छोड़ दें।';

  @override
  String get scanExtensions => 'फ़ाइल एक्सटेंशन स्कैन करने के लिए';

  @override
  String get scanExtensionsHelp =>
      'चुनें कि कौन से फ़ाइल एक्सटेंशन स्कैन करने के लिए हैं. छिपे हुए फ़ाइलों को अनदेखा किया जाता है.';

  @override
  String get scanExtensionsAllFiles =>
      'कोई भी चयनित नहीं किया गया है, फाइलों को विस्तार के बावजूद स्कैन किया जाता है।';

  @override
  String get scanExtensionsVideo => 'वीडियो';

  @override
  String get scanExtensionsAudio => 'ऑडियो';

  @override
  String get scanExtensionsCustom => 'क्यूबा';

  @override
  String scanExtensionsSelected(int count, int total) {
    return '$count से $total चुने गए';
  }

  @override
  String get scanExtensionsSelectAll => 'सभी चुनें';

  @override
  String get scanExtensionsSelectNone => 'स्पष्ट';

  @override
  String get scanExtensionsAddHint => 'जीएसटी आईएसओ';

  @override
  String get scanExtensionsInvalid =>
      'एक अक्षर या संख्या के साथ शुरू होने वाले अक्षरों, संख्याओं, - और केवल + का उपयोग करें, प्रत्येक 16 वर्णों तक।';

  @override
  String scanExtensionsRemove(String extension) {
    return '$extension को हटाने के लिए';
  }

  @override
  String get scanExtensionsRestoreDefaults => 'डिफ़ॉल्ट पुनर्स्थापित करें';

  @override
  String get optionalDomain => 'वर्कग्रुप (वैकल्पिक)';

  @override
  String get waitingPlex => 'Plex की अनुमति के लिए इंतजार कर रहे हैं ...';

  @override
  String get signInPlex => 'Plex में शामिल करें';

  @override
  String get signInPlexAgain => 'फिर से Plex पर साइन अप करें';

  @override
  String get plexBrowserHelp =>
      'अपने ब्राउज़र में Plex में लॉग इन करें, फिर एक सर्वर चुनें।';

  @override
  String get reopenSignIn => 'साइन इन का पेज फिर खोलें';

  @override
  String get server => 'सर्वर';

  @override
  String get manualServer => 'मैन्युअल कनेक्शन';

  @override
  String get serverAddress => 'सर्वर का पता';

  @override
  String get portInAddress => 'पता में एक कस्टम पोर्ट शामिल करें।';

  @override
  String get accessToken => 'एक्सेस टोकन';

  @override
  String get addSource => 'मीडिया स्रोत जोड़ें';

  @override
  String get editSource => 'Edit मीडिया स्रोत';

  @override
  String get type => 'प्रकार';

  @override
  String get optionalName => 'नाम (वैकल्पिक)';

  @override
  String get chooseFolder => 'फ़ोल्डर चुनें';

  @override
  String get folderAccessHelp =>
      'एक फ़ोल्डर चुनें इस ऐप को एक्सेस करने की अनुमति है।';

  @override
  String get loadSourcesFailed =>
      'संसाधनों को लोड नहीं किया जा सकता. फिर से कोशिश करें.';

  @override
  String get filePlayFailed => 'मैं इस फ़ाइल को नहीं खेल सकता।';

  @override
  String get backToParent => 'वापस माता-पिता फ़ोल्डर पर जाएं';

  @override
  String get disableSourceConfirm => 'मीडिया के स्रोतों को रोकना?';

  @override
  String get disable => 'विकलांग';

  @override
  String get toggleSourceFailed =>
      'स्रोत स्थिति को नहीं बदला जा सकता. फिर से कोशिश करें.';

  @override
  String get connectionFailed => 'कनेक्ट नहीं हो सका।';

  @override
  String get deleteSourceFailed =>
      'संसाधन को हटाने में सक्षम नहीं है. फिर से कोशिश करें.';

  @override
  String get folderEmpty => 'इस फ़ोल्डर में कोई ब्राउज़ योग्य मीडिया नहीं है।';

  @override
  String get addSourceShort => 'स्रोत जोड़ें';

  @override
  String get playerClosed => 'खिलाड़ी बंद है';

  @override
  String get historySaveFailed =>
      'देखने का इतिहास सेव नहीं हो सका। आप देखना जारी रख सकते हैं।';

  @override
  String get adjustFailed => 'अनुकूलन विफल रहा. फिर से कोशिश करें.';

  @override
  String get audioTrack => 'ऑडियो ट्रैक';

  @override
  String get noAudioTracks => 'चुनने के लिए कोई ऑडियो ट्रैक नहीं है';

  @override
  String get subtitleTrack => 'सबटाइटल';

  @override
  String get noSubtitleTracks => 'कोई चुनौतीपूर्ण उपनाम नहीं';

  @override
  String get subtitleOff => 'सबटाइटल बंद';

  @override
  String numberedSubtitleTrack(int id) {
    return 'सबटाइटल $id';
  }

  @override
  String get playbackCommandFailed => 'इसे फिर से खोलने की कोशिश करें।';

  @override
  String get openFileFailed => 'फ़ाइल नहीं खोला जा सकता. फिर से चुनें.';

  @override
  String get stopPlaybackFailed =>
      'प्लेबैक नहीं रुक सका। फिर से वापस जाने की कोशिश करें।';

  @override
  String get volume => 'आवाज़';

  @override
  String get brightness => 'चमक';

  @override
  String rewind(int seconds) {
    return '$seconds सेकंड पीछे';
  }

  @override
  String get pause => 'रोकें';

  @override
  String get play => 'चलाएँ';

  @override
  String forward(int seconds) {
    return '$seconds सेकंड आगे';
  }

  @override
  String get playbackSpeed => 'प्लेबैक की गति';

  @override
  String get morePlaybackSettings => 'प्लेबैक की और सेटिंग';

  @override
  String get lockControls => 'लॉक नियंत्रण';

  @override
  String get playerVolume => 'प्लेयर की आवाज़';

  @override
  String get playerEmpty => 'देखना शुरू करने के लिए वीडियो खोलें';

  @override
  String get back => 'वापस';

  @override
  String get playbackFailed =>
      'यह फ़ाइल नहीं चल सकी। फ़ाइल जाँचें या कोई दूसरी फ़ाइल आज़माएँ।';

  @override
  String get boost => 'कुछ देर के लिए 2× · सामान्य गति पर लौटने के लिए छोड़ें';

  @override
  String get unlockControls => 'नियंत्रण को अनलॉक करें';

  @override
  String get saving => 'सेव हो रहा है…';

  @override
  String get loading => 'लोड हो रहा है…';

  @override
  String watchProgress(int position, int duration) {
    return 'देखे गए $position / $duration मिनट';
  }

  @override
  String metadataProgressLabel(int done, int total) {
    return 'मीडिया जानकारी खोजने $done/$total';
  }

  @override
  String watchedMinutes(int minutes) {
    return ' · $minutes मिनट देखे';
  }

  @override
  String localResource(String progress) {
    return 'स्थानीय फ़ाइल (अंतरिक्ष पर पहुंच की जाँच)$progress';
  }

  @override
  String setupResource(String progress) {
    return 'Source$progress को कॉन्फ़िगर करें या सक्षम करें';
  }

  @override
  String removeBindingDescription(int count) {
    return 'इस स्रोत से $count आइटम जुड़े हैं। इसे हटाने पर केवल यहाँ मिले आइटम के फ़ाइल रिकॉर्ड, प्लेबैक की प्रगति और मीडिया की जानकारी मिट जाएगी। मूल फ़ाइलें बनी रहेंगी।';
  }

  @override
  String disableSourceDescription(int playing, int running) {
    return '$playing खेलता है, $running अनुरोध प्रगति कर रहे हैं. प्लेबैक समाप्त हो सकता है. यह स्रोत नए अनुरोधों को स्वीकार करना बंद कर देता है. सेटिंग्स, पसंदीदा, और उत्पन्न फ़ाइलों को बनाए रखा जाता है.';
  }

  @override
  String deleteSourceDescription(int fileSources, int playing, int running) {
    return 'कनेक्शन की सेटिंग, साइन इन की जानकारी और $fileSources फ़ाइल स्रोतों के रिकॉर्ड, प्लेबैक की प्रगति और मीडिया की जानकारी मिट जाएगी। मूल फ़ाइलें बनी रहेंगी। पहले से चल रहे प्लेबैक ($playing) और अनुरोध ($running) पूरे हो सकेंगे।';
  }

  @override
  String deleteNamedSource(String name) {
    return '$name को हटाने के लिए?';
  }

  @override
  String numberedAudioTrack(int id) {
    return 'ऑडियो ट्रैक $id';
  }

  @override
  String remainingTime(String time) {
    return '$time बाकी';
  }

  @override
  String readSpeed(String speed) {
    return '$speed एमबी/सेकंड';
  }

  @override
  String get plRemoteBadge => 'रिमोट';

  @override
  String get plRemoteBadgeTip =>
      'रिमोट एक्सेस के माध्यम से स्ट्रीमिंग. सर्वर ट्रैफ़िक का उपयोग करता है.';

  @override
  String get notVerified => 'अभी तक जांच नहीं हुई';

  @override
  String get disabled => 'विकलांग';

  @override
  String get pendingApply => 'इंतज़ार';

  @override
  String get applied => 'लागू';

  @override
  String get applyFailed => 'लागू नहीं किया जा सकता';

  @override
  String get credentialsMissing => 'आवश्यक हस्ताक्षर';

  @override
  String get credentialsReady => 'बचाया गया क्रेडिट';

  @override
  String get localSource => 'स्थानीय फ़ोल्डर';

  @override
  String get credentialsUnknown => 'अज्ञात मान्यता की स्थिति';

  @override
  String get screenOrientation => 'स्क्रीन मार्गदर्शन';

  @override
  String get orientationSystem => 'सिस्टम का पालन';

  @override
  String get orientationPortrait => 'चित्रकला';

  @override
  String get orientationLandscape => 'परिदृश्य';

  @override
  String get videoRotation => 'वीडियो रोटेशन';

  @override
  String get rotationOriginal => 'मूल (0°)';

  @override
  String get sourceReady => 'तैयार';

  @override
  String get sourceConnectionFailed => 'कनेक्शन विफल रहा';

  @override
  String get sourceInitialized => 'कनेक्शन परीक्षण के लिए तैयार';

  @override
  String get sourceSaved => 'सेव किया गया · जाँच बाकी है';

  @override
  String get credentialsNotRequired => 'कोई क्रेडिट की आवश्यकता नहीं';

  @override
  String get credentialsUnverified => 'क्रेडिटिकल सहेजे गए · सत्यापित नहीं';

  @override
  String get credentialsExpiring => 'टोकन 7 दिनों के भीतर समाप्त हो जाता है';

  @override
  String get credentialsExpired => 'टोकन की समय-सीमा खत्म हो गई';

  @override
  String get credentialsRejected =>
      'पहचान की पुष्टि विफल रही · लॉगिन की जानकारी अपडेट करें';

  @override
  String get credentialsVerified => 'कनेक्शन की जाँच';

  @override
  String get playbackPosition => 'प्लेबैक की स्थिति';

  @override
  String get shadHours => 'घंटे';

  @override
  String get shadMinutes => 'मिनट';

  @override
  String get shadSeconds => 'सेकंड';

  @override
  String get shadPeriod => 'दिन का समय';

  @override
  String get shadMorning => 'पूर्वाह्न';

  @override
  String get shadSelectDate => 'तारीख चुनें';

  @override
  String get shadCut => 'काटें';

  @override
  String get shadCopy => 'कॉपी करें';

  @override
  String get shadPaste => 'चिपकाएँ';

  @override
  String get shadSelectAll => 'सभी चुनें';

  @override
  String get shadDone => 'हो गया';

  @override
  String scanFoundMedia(int n) {
    return '$n मीडिया फ़ाइलों को पाया गया';
  }

  @override
  String get detailOverview => 'समीक्षा';

  @override
  String get detailCast => 'कलाकार';

  @override
  String get detailDirectors => 'निदेशक';

  @override
  String seasonLabel(int n) {
    return 'सीज़न $n';
  }

  @override
  String episodeLabel(int n) {
    return 'एपिसोड $n';
  }

  @override
  String get detailNoEpisodes => 'अभी तक कोई घटना नहीं है।';

  @override
  String get detailExtras => 'अतिरिक्त';

  @override
  String get metadata => 'मेटाडेटा';

  @override
  String get metadataIdentify => 'पहचानें या फिर से मिलान करें';

  @override
  String get metadataImport => 'इस फ़ोल्डर से NFO और आर्टवर्क इंपोर्ट करें';

  @override
  String get metadataRefresh => 'मिलान किए गए शीर्षक की जानकारी अपडेट करें';

  @override
  String get metadataSource => 'जानकारी के स्रोत';

  @override
  String get metadataFilename => 'फ़ाइल का नाम';

  @override
  String get metadataQuery => 'शीर्षक या नाम';

  @override
  String get metadataYear => 'साल (वैकल्पिक)';

  @override
  String get metadataProviderId => 'TMDB ID (वैकल्पिक)';

  @override
  String get metadataLanguage => 'मेटाडेटा की भाषा';

  @override
  String get metadataToken => 'TMDB का रीड ऐक्सेस टोकन';

  @override
  String get metadataConfigure => 'TMDB सेट करें';

  @override
  String get metadataPrivacy =>
      'केवल शीर्षक, वर्ष, आईडी और भाषा को TMDB पर भेजा जाता है।';

  @override
  String get metadataSaved => 'TMDB की सेटिंग सेव हो गई।';

  @override
  String get metadataCandidates => 'कोई फ़िल्म या सीरीज़ चुनें';

  @override
  String get metadataChooseChildren => 'सीज़न और एपिसोड चुनें';

  @override
  String get metadataConfirm => 'इस मिलान की पुष्टि करें';

  @override
  String get metadataKeepLocks =>
      'लॉक की गई जानकारी, आर्टवर्क, प्लेबैक की प्रगति और मीडिया वर्शन बने रहते हैं।';

  @override
  String get metadataOverview => 'सारांश';

  @override
  String get metadataOriginalTitle => 'मूल शीर्षक';

  @override
  String get metadataGenres => 'शैलियाँ';

  @override
  String get metadataEdit => 'जानकारी बदलें और लॉक करें';

  @override
  String get metadataRestore => 'स्वचालित मूल्य का उपयोग करें';

  @override
  String get metadataArtwork => 'आर्टवर्क चुनें';

  @override
  String get metadataArtworkLocked => 'आर्टवर्क लॉक है';

  @override
  String get metadataReset => 'मिलान रीसेट करें';

  @override
  String get metadataResetDescription =>
      'यह आयातित विवरण और मैच को हटाता है. आपके संपादन, लॉक कला कार्य, और प्लेबैक डेटा को बनाए रखा जाता है.';

  @override
  String get metadataClearCache => 'आर्टवर्क कैश मिटाएँ';

  @override
  String get metadataBatch => 'लाइब्रेरी का मेटाडेटा इंपोर्ट करें';

  @override
  String get metadataBatchDone =>
      'पुस्तकालय मेटाडेटा आयात समाप्त हो गया है. स्टेट के लिए प्रत्येक आइटम देखें.';

  @override
  String get metadataUnmatched => 'मेल खाने वाला मेटाडेटा नहीं मिला';

  @override
  String get metadataAwaiting => 'कोई मिलान चुनें';

  @override
  String get metadataCompleted => 'मेटाडेटा सेव हो गया';

  @override
  String get metadataCancelled =>
      'रद्द या बाधित किया गया है; सहेजे गए जानकारी को बनाए रखा जाता है';

  @override
  String get metadataBusy => 'मेटाडेटा खोजा जा रहा है…';

  @override
  String get metadataNotStarted => 'पहचान नहीं हुई';

  @override
  String get metadataFailed =>
      'मेटाडेटा नहीं पढ़ा जा सकता है. मौजूदा मीडिया उपलब्ध है।';

  @override
  String get metadataConflict =>
      'मीडिया विवरण विभिन्न शीर्षकों को इंगित करते हैं. सही मैच चुनें.';

  @override
  String get metadataStale => 'खोज के दौरान जानकारी बदल गई। फिर से खोजें।';

  @override
  String get metadataAuth => 'TMDB का मान्य रीड ऐक्सेस टोकन सेट करें।';

  @override
  String get metadataOffline =>
      'नेटवर्क अनुरोध विफल रहा. कृपया कनेक्ट होने पर रिट्री करें.';

  @override
  String get metadataPermission => 'इस संदर्भ को पढ़ने की अनुमति नहीं है।';

  @override
  String get metadataRateLimited =>
      'TMDB अनुरोध बहुत अधिक हैं. बाद में फिर से कोशिश करें.';

  @override
  String get metadataMissingSource => 'मूल फ़ाइल नहीं मिली';

  @override
  String get metadataForgetToken => 'TMDB टोकन हटाएँ';

  @override
  String get metadataTokenSaved => 'TMDB टोकन इस डिवाइस पर सेव है।';

  @override
  String get metadataTokenMissing => 'TMDB टोकन सेट नहीं है।';

  @override
  String get metadataTokenStatusSaved => 'सेव है';

  @override
  String get metadataTokenStatusMissing => 'सेट नहीं है';

  @override
  String get metadataSearch => 'TMDB में खोजें';

  @override
  String get aiAssistant => 'पूछें';

  @override
  String get aiPrivacyNotice =>
      'आपके संदेश, चयनित संदर्भ और उपकरण परिणाम आपके द्वारा सेट किए गए मॉडल प्रदाता को जाते हैं।';

  @override
  String get aiWelcome =>
      'मुझे मीडिया खोजने के लिए पूछें, आगे देखना जारी रखें, या प्लेबैक को नियंत्रित करें. शुरू करने के लिए एक मॉडल सेट करें.';

  @override
  String get aiYou => 'आप';

  @override
  String get aiToolResult => 'उपकरण परिणाम';

  @override
  String get aiConfirmAction => 'इस बदलाव की पुष्टि करें';

  @override
  String get aiApprove => 'अनुमोदन';

  @override
  String get aiInputHint => 'आप क्या देखना चाहते हैं?';

  @override
  String get aiStop => 'जनसंख्या को रोकें';

  @override
  String get aiSend => 'भेजें';

  @override
  String get aiToolFailed => 'उपकरण पूरा नहीं हुआ';

  @override
  String get aiConfigureFirst =>
      'मॉडल सेटिंग्स में, API URL मॉडल नाम और API कुंजी दर्ज करें।';

  @override
  String get aiSendFailed =>
      'भेजने में सक्षम नहीं है. इनपुट लंबाई की जांच करें और फिर से कोशिश करें.';

  @override
  String get aiCancelled =>
      'संस्करण बंद हो गया है. समाप्त किए गए कार्यों को बनाए रखा जाता है.';

  @override
  String get aiTimeout =>
      'अनुरोध समय से बाहर किया गया है. पूरा कार्यों को रखा जाता है।';

  @override
  String get aiBudgetReached =>
      'टर्न सीमा तक पहुंच गई है. पूरा परिणाम बनाए रखे जाते हैं।';

  @override
  String get aiProviderFailed =>
      'मॉडल का अनुरोध विफल रहा। अपनी API कुंजी, URL और मॉडल जाँचें।';

  @override
  String get aiInterrupted =>
      'ऐप बंद हो गया था इससे पहले कि यह समाप्त हो जाए. कार्रवाई फिर से नहीं चलेगी.';

  @override
  String aiTokenUsage(int count) {
    return 'रिपोर्ट किए गए टोकन: $count';
  }

  @override
  String get aiModelSettings => 'मॉडल सेटिंग्स';

  @override
  String get aiProviderDescription =>
      'OpenAI-संयुक्त API. कुंजी इस डिवाइस पर संग्रहीत हैं।';

  @override
  String get aiEndpoint => 'API URL';

  @override
  String get aiModel => 'मॉडल का नाम';

  @override
  String get aiApiKey => 'API कुंजी';

  @override
  String get aiKeyRequired => 'एक API कुंजी दर्ज करें';

  @override
  String get aiKeySaved => 'सहेजे गए कुंजी को रखने के लिए खाली छोड़ दें';

  @override
  String get aiSaveFailed =>
      'नहीं बचा जा सकता. कॉन्फ़िगरेशन और क्रेडिट स्टोर पहुंच की जाँच करें.';

  @override
  String aiExecuting(String name) {
    return '$name के बारे में';
  }

  @override
  String get aiAuthenticationFailed =>
      'सुनिश्चित करें कि आपका API कुंजी और URL एक ही प्रदाता से हैं।';

  @override
  String get aiRateLimited =>
      'आपूर्तिकर्ता की दर सीमा तक पहुंच गई है. बाद में फिर से कोशिश करें.';

  @override
  String get aiRequestRateLimited =>
      'अनुरोध बहुत बार होते हैं. एक मिनट इंतजार करें और फिर से कोशिश करें.';

  @override
  String get aiDailyQuotaExceeded =>
      'आज का मुफ्त अनुदान का उपयोग किया गया है. कल फिर से कोशिश करें, या सेटिंग्स में अपनी मॉडल सेवा का उपयोग करें.';

  @override
  String get aiProviderBusy =>
      'मॉडल सेवा व्यस्त है. बाद में फिर से कोशिश करें.';

  @override
  String get aiProtocolMismatch =>
      'यह API URL या मॉडल अनुरोध का समर्थन नहीं करता है. कनेक्शन परीक्षण के परिणामों की जांच करें.';

  @override
  String get aiTextToolCall =>
      'मॉडल ने फिर से रीट्री करने के बाद अभी भी टूल कॉल को पाठ के रूप में वापस किया है. जांचें कि क्या मॉडल और API समर्थन टूल कॉल करते हैं.';

  @override
  String get metadataAutomaticQueued => 'पहचान के लिए कतार में';

  @override
  String get metadataAutomaticWaitingConfig =>
      'मीडिया जानकारी को स्वचालित रूप से ढूंढने के लिए एक वैध TMDB टोकन जोड़ें. Local NFO import and playback are still available.';

  @override
  String get metadataAutomaticRetry => 'अधूरी खोजें फिर चलाएँ';

  @override
  String metadataAutomaticStatus(
    int queued,
    int running,
    int waiting,
    int failed,
  ) {
    return 'बैकग्राउंड में खोज · $queued कतार में · $running की जाँच जारी · $waiting के लिए चुनाव ज़रूरी · $failed विफल';
  }

  @override
  String get fileSources => 'फ़ाइल स्रोत';

  @override
  String get nameFileSource => 'इस फ़ाइल का नाम स्रोत';

  @override
  String get fileSourceEnable => 'संभव';

  @override
  String get fileSourceDisable => 'विकलांग';

  @override
  String get fileSourceDisabled => 'विकलांग';

  @override
  String get noFileSources =>
      'अभी तक कोई फ़ाइल स्रोत नहीं है. अपने पुस्तकालय का निर्माण करने के लिए एक फ़ोल्डर जोड़ें.';

  @override
  String get removeFileSourceConfirm => 'इस फ़ाइल के स्रोत को हटा दें?';

  @override
  String get libraryEmptyNoMedia =>
      'कोई मीडिया नहीं मिला. फिर से स्कैन करें या अपने फ़ाइल नामों की जाँच करें.';

  @override
  String get chooseFolderDescription =>
      'एक फ़ोल्डर को फ़ाइल स्रोत के रूप में चुनें. स्कैन आपके लाइब्रेरी में मीडिया को डाउनलोड किए बिना जोड़ता है.';

  @override
  String get confirmFolder => 'इस फ़ोल्डर का उपयोग करें';

  @override
  String get libraryNoFileSources =>
      'अभी तक कोई फ़ाइल स्रोत नहीं है. स्रोत के तहत एक कनेक्शन में एक फ़ोल्डर जोड़ें.';

  @override
  String get sourceTabConnections => 'कनेक्शन';

  @override
  String get sourceTabFileSources => 'फ़ाइल स्रोत';

  @override
  String get aiNewChat => 'नई बातचीत';

  @override
  String get aiChatHistory => 'बातचीत';

  @override
  String get aiShowMedia => 'घर की सामग्री दिखाएं';

  @override
  String get aiExpandChat => 'घर पर विस्तार';

  @override
  String get aiLatest => 'वापस नवीनतम';

  @override
  String get aiDraftNext => 'आप अपने अगले संदेश को तैयार कर सकते हैं।';

  @override
  String get aiSuggestMedia => 'मुझे एक फिल्म खोजने में मदद करें';

  @override
  String get aiSuggestResume => 'मैंने कहाँ देखना छोड़ा था?';

  @override
  String get aiToolPreparing => 'तैयारी';

  @override
  String get aiToolRunning => 'दौड़ना';

  @override
  String get aiToolWaiting => 'पुष्टि का इंतजार';

  @override
  String get aiToolSucceeded => 'पूरा किया';

  @override
  String get aiToolCancelled => 'रद्द नहीं किया गया या रद्द नहीं किया गया';

  @override
  String get aiActionExpired => 'यह कार्य अब उपलब्ध नहीं है. फिर से चुनें.';

  @override
  String get aiRemoteImageBlocked => 'दूरस्थ चित्र नहीं लोड किया गया';

  @override
  String get aiOpenLink => 'एक बाहरी लिंक?';

  @override
  String get aiLinkBlocked => 'इस लिंक को नहीं खोला जा सकता';

  @override
  String get aiTaskSubmitted => 'पेश किए गए कार्य';

  @override
  String get aiPartialFailure => 'कुछ स्रोत उपलब्ध नहीं हैं';

  @override
  String get aiMoreResults =>
      'अधिक परिणाम उपलब्ध हैं. एक और पृष्ठ देखने के लिए पूछें.';

  @override
  String get aiNoResults => 'परिणामों के अनुरूप नहीं';

  @override
  String get aiUntitledChat => 'नई बातचीत';

  @override
  String get aiHistoryEmpty => 'अभी तक कोई बातचीत नहीं';

  @override
  String get aiReplying => 'जवाब देना...';

  @override
  String get aiToolSummary => 'कार्य और परिणाम स्थानीय सेवाओं से आते हैं';

  @override
  String get aiEarlier => 'पिछली पोस्टों को लोड करें';

  @override
  String get anonymousHelp =>
      'उपयोगकर्ता नाम और पासवर्ड गुमनाम पहुंच के लिए खाली छोड़ दें।';

  @override
  String get s3AccessKey => 'एक्सेस कुंजी ID';

  @override
  String get s3SecretKey => 'गुप्त एक्सेस कुंजी';

  @override
  String get s3AnonymousHelp => 'सार्वजनिक बक्से को कुंजी की जरूरत नहीं है।';

  @override
  String get s3Region => 'क्षेत्र (वैकल्पिक, डिफ़ॉल्ट us-east-1)';

  @override
  String get s3PathHint => 'bucket/optional-prefix, जैसे media/movies';

  @override
  String get remotePathHint =>
      'उदाहरण के लिए मीडिया / फिल्में; जड़ के लिए खाली छोड़ें';

  @override
  String get dlnaSearch => 'स्थानीय नेटवर्क की खोज';

  @override
  String get dlnaSearching => 'खोज...';

  @override
  String get dlnaNoDevices =>
      'कोई मीडिया सर्वर नहीं मिला. आप डिवाइस वर्णन URL को मैन्युअल रूप से दर्ज कर सकते हैं.';

  @override
  String get dlnaDevice => 'उपकरण';

  @override
  String get dlnaAddress => 'डिवाइस विवरण URL';

  @override
  String get dlnaAddressHelp =>
      'जब आप एक खोजे गए डिवाइस को चुनते हैं तो भर दिया जाता है; आप इसे मैन्युअल रूप से भी दर्ज कर सकते हैं।';

  @override
  String get aiOpenExternal => 'खुले लिंक';

  @override
  String get serverBrowseAll => 'सभी';

  @override
  String get serverUnavailable => 'इस सर्वर तक पहुंच नहीं सकते';

  @override
  String get serverEmpty => 'यहां अभी तक कुछ नहीं';

  @override
  String get serverLoadMore => 'अधिक लोड करें';

  @override
  String get localLibrary => 'स्थानीय पुस्तकालय';

  @override
  String get remoteHomeAccess => 'Home दूरस्थ पहुंच';

  @override
  String get remoteProxy => 'प्रॉक्सी (frpc proxy)';

  @override
  String get remoteNoProxies =>
      'कोई रिमोट सर्विस उपलब्ध नहीं है. सेटिंग्स में एक स्पेस में शामिल हों → साझा स्पेस, फिर रिमोट सर्विस को अपडेट करें.';

  @override
  String remoteProxyMissing(String name) {
    return '$name (एप्लिकेशन सेटिंग्स में गायब)';
  }

  @override
  String get remoteLanAddress => 'पेरेंट LAN HTTPS पते';

  @override
  String get remoteLanFingerprint => 'LAN सेवा प्रमाणपत्र SHA-256';

  @override
  String get remoteLanIdentityHelp =>
      'एक विश्वसनीय चैनल के माध्यम से 64-श्रेष्ठ हेक्साडेसिमल उंगली की पुष्टि करें. प्रमाण पत्र को सिस्टम विश्वसनीयता जांच भी पास करना चाहिए.';

  @override
  String get remoteAutomatic => 'स्वचालित: सत्यापित LAN, अन्यथा रिमोट';

  @override
  String get remoteLocalOnly => 'LAN केवल';

  @override
  String get remoteRemoteOnly => 'दूर से केवल';

  @override
  String get developerMode => 'फैशन डेवलपर्स';

  @override
  String get developerModeDescription => 'डिबगिंग उपकरण दिखाएं।';

  @override
  String get debugToolsSwitch => 'Debug Tools के बारे में';

  @override
  String get developerEntryUnlocked =>
      'डेवलपर्स आइटम अब सेटिंग्स में दिखाई देता है।';

  @override
  String get developerEntryAlreadyUnlocked =>
      'डेवलपर्स का प्रवेश पहले से ही दिखाया गया है।';

  @override
  String developerUnlockRemaining(int count) {
    return 'डेवलपर विकल्प दिखाने के लिए $count बार और टैप करें';
  }

  @override
  String get metadataConfigureInSettings =>
      'खोज करने के लिए सेटिंग में TMDB का रीड ऐक्सेस टोकन जोड़ें।';

  @override
  String get scrapeManagement => 'आयातित मीडिया जानकारी';

  @override
  String get scrapedCount => 'आयातित जानकारी के साथ आइटम';

  @override
  String scrapedCountValue(int count) {
    return '$count पदों पर';
  }

  @override
  String get scrapeStorage => 'भंडारण का उपयोग';

  @override
  String scrapeStorageDetail(String database, String artwork) {
    return 'डेटाबेस $database · छवि कैश $artwork';
  }

  @override
  String get scrapeLoading => 'गिनती...';

  @override
  String get scrapeClear => 'स्पष्ट आयातित मीडिया जानकारी';

  @override
  String get scrapeClearHint => 'TMDB और NFO विवरण और कैश पोस्टर को हटाता है।';

  @override
  String get scrapeClearTitle => 'स्पष्ट आयातित मीडिया जानकारी?';

  @override
  String get scrapeClearDescription =>
      'TMDB और NFO की जानकारी, मिलान और डाउनलोड किए गए पोस्टर स्थायी रूप से मिट जाएँगे। वीडियो, प्लेबैक की प्रगति, सर्वर से मिली जानकारी और आपके बदलाव बने रहेंगे। TMDB सेट है, तो अपने-आप खोज फिर शुरू होगी।';

  @override
  String get scrapeCleared => 'मीडिया की जानकारी साफ कर दी गई।';

  @override
  String get scrapeClearFailed =>
      'स्पष्ट नहीं किया जा सकता. बाद में फिर से कोशिश करें.';

  @override
  String get artworkCacheLimit => 'छवि की सीमा';

  @override
  String get artworkCacheLimitDescription =>
      'पूर्ण होने पर सबसे पुराने डाउनलोड को हटाता है. लॉक किए गए छवियों को बनाए रखा जाता है.';

  @override
  String get metadataProgressDone => 'मीडिया की जानकारी की खोज पूरी हुई';

  @override
  String get edit => 'संपादित करें';

  @override
  String get refresh => 'रिफ्रेश';

  @override
  String get addFileSourceShort => 'फ़ोल्डर जोड़ें';

  @override
  String shelfViewAll(int count) {
    return 'सभी $count';
  }

  @override
  String get recentlyAdded => 'हाल ही में जोड़ा';

  @override
  String get homeFeatured => 'चुनिंदा';

  @override
  String get homeHeroDetails => 'जानकारी';

  @override
  String get detailResume => 'संक्षिप्त';

  @override
  String detailResumeEpisode(int season, int episode) {
    return 'सीज़न $season · एपिसोड $episode जारी रखें';
  }

  @override
  String detailPlayEpisode(int season, int episode) {
    return 'सीज़न $season · एपिसोड $episode चलाएँ';
  }

  @override
  String detailMinutesLeft(int n) {
    return '$n मिनट left';
  }

  @override
  String detailVersionTag(String tag) {
    return 'संस्करण $tag';
  }

  @override
  String get detailStarring => 'मुख्य कलाकार';

  @override
  String get detailSource => 'स्रोत';

  @override
  String get detailMore => 'अधिक';

  @override
  String get tvShows => 'TV प्रदर्शनी';

  @override
  String seasonCount(int n) {
    return '$n सीज़न';
  }

  @override
  String seasonEpisodeShort(int season, int episode) {
    return 'सीज़न $season एपिसोड $episode';
  }

  @override
  String get detailCastAndCrew => 'कलाकार और क्रू';

  @override
  String get detailGenres => 'जीन';

  @override
  String get detailCollection => 'संग्रह';

  @override
  String get detailVersions => 'संस्करण';

  @override
  String get detailViewAll => 'सभी देखें';

  @override
  String get detailScrollStart => 'वापस शुरू करने के लिए';

  @override
  String get detailScrollEnd => 'कूदने का अंत';

  @override
  String detailEpisodeCount(int count) {
    return '$count एपिसोड';
  }

  @override
  String detailMovieCount(int n) {
    return '$n फिल्में';
  }

  @override
  String detailRuntime(int n) {
    return '$n मिनट';
  }

  @override
  String get markWatched => 'मार्क ने देखा';

  @override
  String get markUnwatched => 'अनदेखी के रूप में मार्क';

  @override
  String get aiMore => 'अधिक';

  @override
  String get aiGreeting => 'आज रात आप क्या देखना चाहते हैं?';

  @override
  String get aiSuggestTonight => 'आज रात के लिए एक फिल्म की सिफारिश';

  @override
  String get aiSuggestContinue => 'जारी रखें जो मैंने देखा था';

  @override
  String get aiSuggestSciFi => 'मेरी पुस्तकालय में क्या साइंसेफाई है?';

  @override
  String get aiTestConnection => 'कनेक्शन परीक्षण';

  @override
  String get aiCheckingConnection => 'कनेक्शन का परीक्षण...';

  @override
  String get aiConnectionOk =>
      'कनेक्शन परीक्षण पास किया गया है (अभी सहेजा नहीं गया है)।';

  @override
  String get aiConnectionOkNoTools =>
      'उपकरण समर्थन के बिना कनेक्शन परीक्षण पास किया गया (अभी सहेजा नहीं गया)।';

  @override
  String get aiInvalidSettings =>
      'एक वैध HTTPS API URL और एक मॉडल नाम दर्ज करें।';

  @override
  String get remoteConnectionMode => 'कनेक्शन मोड';

  @override
  String get ffmpegSnapshotDebug => 'FFmpeg स्नैपशॉट डिबग';

  @override
  String get ffmpegSnapshotAgain => 'एक और ले लो';

  @override
  String ffmpegSnapshotAt(String time, String duration) {
    return 'फ्रेम नंबर $time of $duration';
  }

  @override
  String ffmpegSnapshotFailed(String reason) {
    return 'स्नैपशॉट असफल ($reason)';
  }

  @override
  String get ffmpegUnavailable =>
      'FFmpeg प्रोसेसिंग इस संस्करण में उपलब्ध नहीं है।';

  @override
  String get asrDebugTitle => 'ऑडियो और सबटाइटल की समस्या की जाँच';

  @override
  String get asrChooseEpisode => 'एपिसोड चुनें';

  @override
  String get asrSectionResource => 'वर्तमान संसाधन';

  @override
  String get asrSectionInput => 'प्रवेश';

  @override
  String get asrSectionBackend => 'आवाज़ की पहचान';

  @override
  String get asrSectionActions => 'कार्रवाई';

  @override
  String get asrSectionStatus => 'स्थिति';

  @override
  String get asrSectionAudio => 'निकाला गया ऑडियो';

  @override
  String get asrSectionSubtitles => 'सबटाइटल';

  @override
  String get asrSectionDebug => 'डीबग की जानकारी';

  @override
  String get asrTitle => 'शीर्षक';

  @override
  String get asrEpisode => 'एपिसोड';

  @override
  String get asrVersion => 'संस्करण';

  @override
  String get asrDuration => 'अवधि';

  @override
  String get asrUnknown => 'अज्ञात';

  @override
  String get asrStart => 'प्रारंभ (s या mm:ss)';

  @override
  String get asrEnd => 'अंत (s या mm:ss)';

  @override
  String get asrWhole => 'पूरा एपिसोड';

  @override
  String get asrRangeHint =>
      'पहले 60 सेकंड चुने जाते हैं. सभी को संसाधित करने के लिए पूरे एपिसोड का चयन करें.';

  @override
  String get asrWholeUnavailable =>
      'अवधि अज्ञात है. प्रक्रिया के लिए एक सीमा चुनें.';

  @override
  String get asrRangeInvalid =>
      'प्रारंभ के बाद और वीडियो की अवधि के भीतर एक समाप्ति समय चुनें।';

  @override
  String asrChannels(int n) {
    return '$n चैनल';
  }

  @override
  String get asrNotDecodable => 'डीकोड नहीं हो सकता';

  @override
  String get asrEmbedded => 'इस डिवाइस पर';

  @override
  String get asrHttp => 'HTTP सेवाएं';

  @override
  String get asrNoBackends => 'एक पहचान सेवा या मॉडल सेट करें।';

  @override
  String get asrChecking => 'जांच...';

  @override
  String asrBackendReady(String engine, String revision) {
    return 'तैयार · $engine · मॉडल $revision';
  }

  @override
  String asrBackendUnavailable(String reason) {
    return 'नहीं मिलता: $reason';
  }

  @override
  String get asrExtractOnly => 'केवल ऑडियो निकालें';

  @override
  String get asrExtractAndTranscribe => 'ऑडियो निकालें और सबटाइटल बनाएँ';

  @override
  String get asrStagePreparing => 'मीडिया तैयार हो रहा है';

  @override
  String get asrStageExtracting => 'ऑडियो निकाला जा रहा है';

  @override
  String get asrStageUploading => 'अपलोड हो रहा है';

  @override
  String get asrStageQueued => 'कतार में है';

  @override
  String get asrStageTranscribing => 'बोली को टेक्स्ट में बदला जा रहा है';

  @override
  String get asrStageFormatting => 'सबटाइटल बनाए जा रहे हैं';

  @override
  String get asrCancelling => 'रद्द करना...';

  @override
  String get asrCancelled => 'रद्द';

  @override
  String get asrSucceeded => 'खत्म';

  @override
  String asrFailed(String reason) {
    return 'विफल: $reason';
  }

  @override
  String get asrAudioTrack => 'ट्रैक';

  @override
  String get asrAudioFormat => 'फ़ॉर्मैट';

  @override
  String get asrAudioSize => 'आकार';

  @override
  String get asrAudioReused =>
      'पहले इसी हिस्से से निकाला गया ऑडियो इस्तेमाल हो रहा है';

  @override
  String get asrNoSpeech => 'इस हिस्से में कोई बोली नहीं पहचानी गई।';

  @override
  String get asrWholeResult => 'पूरा एपिसोड';

  @override
  String asrPartialResult(String start, String end) {
    return 'चुने गए श्रेणी: $start – $end';
  }

  @override
  String get asrSave => 'सबटाइटल सेव करें';

  @override
  String get asrExport => 'निर्यात...';

  @override
  String get asrExported => 'निर्यात किया है।';

  @override
  String get asrSaved => 'Save. Subtitle list में \"Recognized\" को ढूंढें.';

  @override
  String get asrSavedPartial =>
      'इस श्रेणी को सहेजा गया. उपनाम सूची में \"अनुमानित\" की तलाश करें.';

  @override
  String get asrSaveHint =>
      'एक नया उपनाम रखने के लिए छोड़ने से पहले सहेजें. मौजूदा उपनाम और प्लेबैक समान रहें.';

  @override
  String get asrTaskId => 'टास्क ID';

  @override
  String get asrBackendLabel => 'बैकएंड';

  @override
  String get asrModel => 'मॉडल';

  @override
  String get asrEngine => 'इंजन';

  @override
  String get asrLanguage => 'भाषा (auto / zh / en ...)';

  @override
  String get asrRemoteJob => 'रिमोट टास्क';

  @override
  String get asrError => 'गलती';

  @override
  String get asrContinue => 'जारी रखें';

  @override
  String get asrWholeTitle => 'पूरा वीडियो प्रोसेस करें?';

  @override
  String asrWholeBody(String duration, String size) {
    return 'अवधि $duration, लगभग $size ऑडियो. यह कुछ समय ले सकता है.';
  }

  @override
  String get asrUploadTitle => 'ऑडियो पहचान सेवा पर अपलोड करें?';

  @override
  String asrUploadBody(String host, String range, String insecure) {
    return '$range का ऑडियो $host पर अपलोड होगा। $insecure';
  }

  @override
  String get asrUploadInsecure =>
      'यह सेवा HTTP का उपयोग करती है, इसलिए आपका ऑडियो अकाउंट किए बिना यात्रा करता है।';

  @override
  String get asrUploadAllow => 'अपलोड की अनुमति दें';

  @override
  String get asrUploadAuthorized => 'अपलोड की अनुमति है';

  @override
  String get asrErrorNoAudio => 'इस फ़ाइल में कोई ऑडियो ट्रैक नहीं है।';

  @override
  String get asrErrorDurationUnknown => 'अवधि अज्ञात';

  @override
  String get asrErrorModelMissing => 'मॉडल स्थापित नहीं किया गया है';

  @override
  String get asrErrorEngineUnavailable =>
      'इन-डिवाइस पहचान यहां उपलब्ध नहीं है।';

  @override
  String get asrErrorUnreachable => 'सेवा तक पहुंच नहीं पाई।';

  @override
  String get asrErrorUnauthorized =>
      'सेवा आपको लॉगिन नहीं कर सकती है. अपने एक्सेस टोकन की जाँच करें.';

  @override
  String get asrErrorUploadConsent =>
      'इस सेवा पर अपलोड करने की अनुमति नहीं दी गई है।';

  @override
  String get asrErrorTls => 'सेवा प्रमाणपत्र की पुष्टि नहीं की जा सकती है।';

  @override
  String get asrErrorRemoteStream =>
      'इस स्रोत को अभी तक स्थानीय रूप से नहीं पढ़ा जा सकता है।';

  @override
  String get asrErrorTrackChanged => 'फ़ाइल बदल गया. फिर से ऑडियो ट्रैक चुनें.';

  @override
  String get asrSettingsTitle => 'भाषण की पहचान';

  @override
  String get asrModelFooter =>
      'इसका उपयोग करने के लिए एक मॉडल डाउनलोड करें. OpenPlayX पहले फ़ाइल की जाँच करता है.';

  @override
  String get asrModelDownload => 'डाउनलोड करें';

  @override
  String asrModelDownloading(String done, String total) {
    return 'डाउनलोड $done / $total';
  }

  @override
  String get asrModelDownloadFailed =>
      'डाउनलोड विफल रहा या फ़ाइल की पुष्टि नहीं हो सकी।';

  @override
  String get asrModelImport => 'मॉडल फ़ाइल इंपोर्ट करें…';

  @override
  String get asrModelImportRejected =>
      'मॉडल फ़ाइल पहचानी नहीं गई। आकार या चेकसम जाँचें।';

  @override
  String get asrModelInstalled => 'इंस्टॉल है';

  @override
  String get asrModelInUse => 'इंस्टॉल है · इस्तेमाल में';

  @override
  String get asrModelNotInstalled => 'इंस्टॉल नहीं है';

  @override
  String get asrModelUse => 'उपयोग करें';

  @override
  String get asrModelRemove => 'हटाएं';

  @override
  String get asrServicesTitle => 'आवाज़ पहचानने की सेवाएँ';

  @override
  String get asrAddService => 'HTTP सेवा जोड़ें';

  @override
  String get asrEditService => 'सेवा में बदलाव करें';

  @override
  String get asrRemoveService => 'हटाएं';

  @override
  String get asrServicePrivacy =>
      'आपकी अनुमति के साथ ऑडियो अपलोड करता है; वीडियो लिंक और NAS प्रमाणपत्रों को छोड़ देता है।';

  @override
  String get asrServiceName => 'नाम';

  @override
  String get asrServiceUrl => 'सेवा URL';

  @override
  String get asrServiceToken => 'एक्सेस टोकन';

  @override
  String get asrServiceUrlInvalid =>
      'कोई योग्यता के बिना https:// URL दर्ज करें (http:// केवल नीचे अनुमति के रूप में)।';

  @override
  String get asrServiceInvalid => 'मॉडल और भाषा की जांच करें।';

  @override
  String get asrAllowHttp => 'साधारण HTTP की अनुमति दें (केवल LAN)';

  @override
  String get asrAllowHttpHint =>
      'ऑडियो अकाउंट किए बिना यात्रा करेगा. HTTPS प्रमाणपत्र चेक कभी भी अक्षम नहीं होते हैं।';

  @override
  String get asrInstallModel => 'स्थापित करें या एक मॉडल चुनें';

  @override
  String get asrRecheck => 'फिर से जांच';

  @override
  String asrTranscribeBlocked(String reason) {
    return 'अज्ञात संख्या: $reason';
  }

  @override
  String get embeddedSubtitles => 'Subtitles में शामिल';

  @override
  String get externalSubtitles => 'बाहरी उपनाम';

  @override
  String get recognizedSubtitles => 'पहचानें Subtitles';

  @override
  String get recognizedSubtitleBadge => 'मान्यता';

  @override
  String recognizedSubtitleTitle(String time) {
    return '$time के बारे में';
  }

  @override
  String recognizedSubtitlePartial(String start, String end) {
    return 'आंशिक $start–$end';
  }

  @override
  String get recognizedSubtitleFull => 'पूरी घटना';

  @override
  String get addSourceConnection => 'कनेक्शन जोड़ें';

  @override
  String get sourcesDescription =>
      'एक सर्वर, क्लाउड ड्राइव, या फ़ोल्डर से कनेक्ट करें।';

  @override
  String sourceActions(String name) {
    return '$name के बारे में टिप्पणियाँ';
  }

  @override
  String get browseSourceFiles => 'ब्राउज़ फ़ाइल';

  @override
  String get sourceAwaitingVerification => 'जांच के इंतजार में';

  @override
  String sourceFileCount(int count) {
    return '$count फ़ाइल स्रोत';
  }

  @override
  String get sourceRootFolder => 'रूट फ़ोल्डर';

  @override
  String get rescanFileSource => 'बचाव';

  @override
  String plAbASet(String time) {
    return 'बिंदु A का समय $time सेट किया गया';
  }

  @override
  String get plAbClear => 'स्पष्ट A-B लूप';

  @override
  String get plAbCleared => 'A-B रॉक साफ';

  @override
  String get plAbLoop => 'A-B लुक';

  @override
  String plAbLooping(String a, String b) {
    return 'लूपिंग $a - $b';
  }

  @override
  String get plAbSetA => 'बिंदु A';

  @override
  String get plAbSetB => 'बिंदु B';

  @override
  String get plAdvancedTools => 'Advanced Tools ROW के बारे में जानकारी';

  @override
  String get plAspectDefault => 'विफलता';

  @override
  String get plAspectRatio => 'आस्पेक्ट रेशियो';

  @override
  String get plAudioDelay => 'ऑडियो देरी';

  @override
  String plBoosting(String speed) {
    return '$speed तेजी से आगे · रिलीज करने के लिए पुनर्स्थापित करें';
  }

  @override
  String get plDelayHint =>
      'सकारात्मक मूल्यों बाद में ऑडियो चलाते हैं या उपनाम दिखाते हैं।';

  @override
  String get plExitFullscreen => 'पूर्ण स्क्रीन से बाहर निकलें';

  @override
  String get plFaster => 'तेजी से';

  @override
  String get plFitBest => 'सबसे अच्छा फिट';

  @override
  String get plFitFill => 'भरें';

  @override
  String get plFitMode => 'फोटो का आकार';

  @override
  String get plFitOriginal => 'मूल आकार';

  @override
  String get plFullscreen => 'पूर्ण स्क्रीन';

  @override
  String get plGo => 'जाओ';

  @override
  String get plInfo => 'जानकारी';

  @override
  String get plInfoDuration => 'अवधि';

  @override
  String get plInfoResolution => 'संकल्प';

  @override
  String get plInfoTitle => 'शीर्षक';

  @override
  String get plJumpBackMedium => '1 मिनट वापस';

  @override
  String get plJumpExtraShort => '3 सेकंड का कूदना';

  @override
  String get plJumpForwardMedium => '1 मिनट आगे';

  @override
  String get plJumpLong => '5 मिनट की कूद';

  @override
  String plJumpSeconds(String seconds) {
    return '$seconds सेकंड';
  }

  @override
  String get plJumpToTime => 'समय पर कूदना';

  @override
  String get plJumpToTimeInvalid => 'एक समय दर्ज करें जैसे 1:23:45 या 12:30।';

  @override
  String get plLoadSubtitle => 'Subtitle File को लोड करें...';

  @override
  String get plLockShort => 'लॉक करें';

  @override
  String get plMediaInfo => 'मीडिया की जानकारी';

  @override
  String get plMenuAudio => 'ऑडियो';

  @override
  String get plMenuPlayback => 'प्लेबैक';

  @override
  String get plMenuSubtitle => 'Subtitles के लिए';

  @override
  String get plMenuVideo => 'वीडियो';

  @override
  String get plMenuView => 'दृष्टि';

  @override
  String get plMute => 'मुट्ठी';

  @override
  String get plMuted => 'हिलना';

  @override
  String get plNextAudioTrack => 'अगला ऑडियो ट्रैक';

  @override
  String get plNextSubtitle => 'Next उपन्यास';

  @override
  String get plNormalSpeed => 'सामान्य गति';

  @override
  String get plOrientationShort => 'रोटेशन';

  @override
  String get plPicture => 'तस्वीरें';

  @override
  String get plPictureAndSound => 'चित्र और ध्वनि';

  @override
  String get plInvertColors => 'रंगों को बदलना';

  @override
  String get plInvertColorsOn => 'है';

  @override
  String get plInvertColorsOff => 'बंद';

  @override
  String get plInvertColorsUnavailable => 'उपलब्ध नहीं';

  @override
  String get plInvertColorsFailed => 'वीडियो रंग परिवर्तन नहीं कर सकते।';

  @override
  String get plRepeatMode => 'दोहराएं';

  @override
  String get plRepeatOff => 'दोहराना नहीं';

  @override
  String get plRepeatOne => 'इस बिंदु को दोहराएं';

  @override
  String get plReset => 'रीसेट करें';

  @override
  String get plSettingsAndEffects => 'सेटिंग और इफ़ेक्ट';

  @override
  String get plShortcuts => 'कीबोर्ड शॉर्टकट';

  @override
  String plShortcutJump(String time) {
    return '$time जंप';
  }

  @override
  String get plSpeedFine => 'गति का बारीक समायोजन';

  @override
  String get plPreviousSubtitle => 'पिछला सबटाइटल';

  @override
  String get plShortcutFocus => 'अगला नियंत्रण';

  @override
  String get plShortcutClose => 'एक स्तर बंद करें या वापस जाएँ';

  @override
  String get plShortcutTimeline => 'टाइमलाइन (पहले Tab से चुनें)';

  @override
  String get plShortcutPreview => 'स्थिति का पूर्वावलोकन';

  @override
  String get plShortcutEnds => 'शुरुआत / अंत का पूर्वावलोकन';

  @override
  String get plShortcutCommit => 'पूर्वावलोकन पर जाएँ';

  @override
  String get plShortcutDiscard => 'पूर्वावलोकन रद्द करें';

  @override
  String get plShowPosition => 'दिखाएं स्थिति';

  @override
  String get plSleepEndOfItem => 'टुकड़े का अंत';

  @override
  String get plSleepFinished => 'स्लीप टाइमर ने प्लेबैक रोक दिया';

  @override
  String plSleepMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get plSleepOff => 'बंद';

  @override
  String get plSleepShort => 'नींद';

  @override
  String get plSleepTimer => 'नींद के घंटे';

  @override
  String get plSlideToUnlock => 'Slide Right to Unlock के लिए क्लिक करें';

  @override
  String get plSlower => 'धीमी';

  @override
  String get plSnapshot => 'स्नैपशॉट';

  @override
  String get plSnapshotFailed => 'स्नैपशॉट नहीं बचा सकता';

  @override
  String plSnapshotSaved(String path) {
    return 'सहेजा गया स्नैपशॉट: $path';
  }

  @override
  String get plSpeedShort => 'गति';

  @override
  String get plStatistics => 'सांख्यिकी';

  @override
  String get plStatsAudio => 'ऑडियो खोया / खोया';

  @override
  String get plStatsDemux => 'बूढ़ा बूढ़ा';

  @override
  String get plStatsDecoding => 'वीडियो डिकोडिंग';

  @override
  String get plDecodingHardware => 'हार्डवेयर';

  @override
  String get plDecodingSoftware => 'सॉफ्टवेयर';

  @override
  String get plDecodingUnknown => 'अज्ञात';

  @override
  String get plStatsFrames => 'दिखाया गया / खोया';

  @override
  String get plStatsInput => 'बिटकॉइन में प्रवेश';

  @override
  String get plStatsOverlay => 'आंकड़े ओवरलैक';

  @override
  String get plStatsRead => 'पढ़ने की गति';

  @override
  String get plStop => 'रोकें';

  @override
  String get plSubtitleDelay => 'Subtitle देरी';

  @override
  String get plSync => 'सिंक';

  @override
  String get plTimeTooltip => 'Click: total/remining · डबल-क्लिक: jump to time';

  @override
  String get plToggleControls => 'दिखाएं / छिपाएं नियंत्रण';

  @override
  String get plToggleSubtitles => 'सबटाइटल चालू या बंद करें';

  @override
  String get plTrackAudio => 'ऑडियो';

  @override
  String get plTracks => 'ऑडियो और उपनाम';

  @override
  String get plTracksShort => 'ट्रैक';

  @override
  String get plTrackSubtitle => 'सबटाइटल';

  @override
  String get plTrackVideo => 'वीडियो';

  @override
  String get plUnsupported => 'इस प्लेयर में उपलब्ध नहीं है';

  @override
  String get plZoom => 'ज़ूमन';

  @override
  String get plZoomOriginal => 'मूल';

  @override
  String get plMenuPlaybackControl => 'प्लेबैक नियंत्रण';

  @override
  String plBoostingShort(String speed) {
    return '$speed तेजी से आगे';
  }

  @override
  String get plSeekWaiting => 'स्थान पर जा रहे हैं…';

  @override
  String get plSeekBuffering => 'बफ़र हो रहा है…';

  @override
  String get plSeekFailed => 'स्थान पर नहीं जा सके';

  @override
  String get plSeekTimedOut => 'स्थान पर जाने का समय समाप्त';

  @override
  String plSeekDone(String time) {
    return '$time पर पहुँचे';
  }

  @override
  String get plPreciseSeek => 'सटीक स्थान चुनें';

  @override
  String get plSeekReleaseToCancel => 'रद्द करने के लिए छोड़ें';

  @override
  String get plSeekOrigin => 'मूल स्थान';

  @override
  String get plAtStart => 'पहले से शुरुआत पर';

  @override
  String get plAtEnd => 'पहले से अंत पर';

  @override
  String get plSwipeUpToLock => 'लकड़ी के लिए स्विप अप';

  @override
  String plSpeedLocked(String speed) {
    return 'गति $speed पर लॉक';
  }

  @override
  String get plExternalSubtitleShort => '+ बाहरी';

  @override
  String get listSeparator => ', ';

  @override
  String get remoteAccess => 'दूरस्थ पहुंच';

  @override
  String get remoteHomeAndRoutes => 'घर और कनेक्शन मार्ग';

  @override
  String get remoteImportTitle => 'Remote Configuration के बारे में टिप्पणियाँ';

  @override
  String get remoteImportFooter =>
      'Relay द्वारा निर्यात किए गए ऐप कॉन्फ़िगरेशन डालें. यह आयात के तुरंत बाद प्रभावी हो जाता है.';

  @override
  String get remoteImportPlaceholder => 'ऐप कॉन्फ़िगरेशन JSON';

  @override
  String get remoteImport => 'आयात';

  @override
  String get remoteImporting => 'आयात ...';

  @override
  String get remoteImported => 'आयात और लागू किया गया है।';

  @override
  String get remoteClearConfirmTitle => 'साफ रिमोट कॉन्फ़िगरेशन?';

  @override
  String get remoteClearConfirmMessage =>
      'इस डिवाइस से रिमोट कॉन्फ़िगरेशन और मान्यताओं को हटाता है. रिमोट एक्सेस को पुनर्स्थापित करने के लिए फिर से आयात करें.';

  @override
  String get remoteClear => 'स्पष्ट';

  @override
  String get remoteClearing => 'सफाई...';

  @override
  String get remoteCleared => 'रिमोट कॉन्फ़िगरेशन साफ किया गया है।';

  @override
  String get remoteNotImported => 'अभी तक नहीं आयात';

  @override
  String get remoteNotImportedHint =>
      'एक रिमोट कॉन्फ़िगरेशन जोड़ने के लिए \"Import\" पर टैप करें।';

  @override
  String get remoteServerName => 'सर्वर का नाम';

  @override
  String get remoteCredentials => 'लॉगिन की जानकारी';

  @override
  String get remoteCredentialsSecure =>
      'सिस्टम में सुरक्षित भंडारण में बचाया गया';

  @override
  String get remoteProxyUnused => 'किसी भी स्रोत से इस्तेमाल नहीं किया गया';

  @override
  String remoteProxyUsedBy(String sources) {
    return 'पदों की संख्या: $sources';
  }

  @override
  String remoteProxyPort(int port) {
    return '$port के बारे में';
  }

  @override
  String get remoteConnectionDetails => 'कनेक्शन विवरण';

  @override
  String get remoteRelayServer => 'रिलीज सर्वर';

  @override
  String get remoteRelayFooter =>
      'पूरे ऐप इस कनेक्शन को साझा करता है. प्रमाण पत्र सिस्टम सुरक्षित भंडारण में संग्रहीत किए जाते हैं.';

  @override
  String get remoteAvailableServices => 'उपलब्ध सेवाएं';

  @override
  String get remoteAvailableServicesFooter =>
      'वर्तमान स्पेस द्वारा प्रदान की जाने वाली सेवाएं. Edit source → Home remote access के तहत एक विकल्प चुनें.';

  @override
  String get remoteNeedsAttention => 'ध्यान की जरूरत';

  @override
  String get remoteSourceProxyMissing =>
      'यह सेवा इस स्थान में दूर से उपलब्ध नहीं है।';

  @override
  String get statusConfigured => 'Configure करने के';

  @override
  String get statusNotConfigured => 'नहीं बनाया गया';

  @override
  String get statusAvailable => 'उपलब्ध';

  @override
  String get statusUnavailable => 'उपलब्ध नहीं';

  @override
  String get plgGroupModel => 'मॉडल';

  @override
  String get plgGroupExternal => 'बाहरी क्षमताएं';

  @override
  String get plgGroupBuiltIn => 'निर्माण क्षमता';

  @override
  String get plgGroupModelDescription =>
      'एजेंट का उपयोग करने वाले मॉडल को कॉन्फ़िगर करें';

  @override
  String get plgGroupExternalDescription =>
      'स्वयं होस्ट किए गए या आप जोड़ते हैं क्लाउड सेवाएं';

  @override
  String get plgGroupBuiltInDescription =>
      'ऐप के साथ जहाजों, सभी डिफ़ॉल्ट रूप से खुले';

  @override
  String plgCount(int count) {
    return '$count';
  }

  @override
  String extToolCount(int count) {
    return '$count टूल';
  }

  @override
  String plgInstanceCount(int count) {
    return '$count कनेक्शन';
  }

  @override
  String get plgExternalHint =>
      'एक पता और टोकन दर्ज करें ताकि एक सेवा को स्वचालित रूप से पता लगाया और सेट किया जा सके';

  @override
  String get plgExternalEmpty => 'अभी तक कोई बाहरी सेवा नहीं';

  @override
  String get extConfigureTitle => 'बाहरी क्षमता का निर्माण';

  @override
  String plgBuiltInHint(int count) {
    return '$count अंतर्निहित क्षमताएं. अंतर्निहित समर्थन का मतलब है कि यह ऐप उस क्षमता को प्रदान करता है; रिमोट स्रोतों को अभी भी कनेक्शन सत्यापन की आवश्यकता होती है।';
  }

  @override
  String plgShowUnconfigured(int count) {
    return 'दिखाओ $count नहीं सेट किया गया';
  }

  @override
  String get plgHideUnconfigured => 'छिपाएं नहीं बनाया गया';

  @override
  String get plgNoneConfigured => 'अभी तक कुछ भी कॉन्फ़िगर नहीं हुआ';

  @override
  String plgGroupEmpty(String group) {
    return 'अब तक $group नंबर';
  }

  @override
  String get plgNoAssistant => 'इस बिल्ड में AI सहायक शामिल नहीं है';

  @override
  String get plgSelectForDetail => 'विवरण देखने के लिए एक आइटम चुनें';

  @override
  String get plgDeviceUnsupported => 'इस डिवाइस पर समर्थन नहीं है';

  @override
  String get plgTemporarilyUnavailable => 'अस्थायी रूप से उपलब्ध नहीं';

  @override
  String get plgDisabled => 'प्लगइन असुरक्षित';

  @override
  String plgDisableConfirmTitle(String name) {
    return '“$name” को अक्षम करें?';
  }

  @override
  String get plgImpactIntro =>
      'नए कॉल तुरंत अवरुद्ध किए जाते हैं. इंटेंस सेटिंग्स, उत्पन्न उपनाम और इतिहास बनाए जाते हैं।';

  @override
  String plgImpactPlaying(int count) {
    return '$count खेल सत्र प्लेबैक समाप्त होने तक जारी रहते हैं, फिर उनके कनेक्शन को रिलीज करें।';
  }

  @override
  String plgImpactRunning(int count) {
    return '$count चलने वाले अनुरोधों को समाप्त होने पर रिलीज किया जाता है।';
  }

  @override
  String plgImpactInstances(String instances) {
    return 'प्रभावित मामले: $instances';
  }

  @override
  String get actionFailedRetry => 'कुछ गलत हो गया. कृपया फिर से कोशिश करें.';

  @override
  String get plgUnavailableReason => 'क्यों उपलब्ध नहीं है';

  @override
  String get plgSwitch => 'प्लगइन स्विच';

  @override
  String get plgSwitchOn => 'नए कॉल स्वीकार करें';

  @override
  String get plgSwitchOff =>
      'नए कॉल ब्लॉक किए जाते हैं; उदाहरण सेटिंग्स को बनाए रखा जाता है';

  @override
  String get plgLocation => 'कहां चलता है';

  @override
  String get plgLocationDevice => 'इस डिवाइस पर चलता है';

  @override
  String get plgLocationNetwork =>
      'ऐप इस डिवाइस से आपके द्वारा कॉन्फ़िगर किए गए भंडारण से कनेक्ट करता है';

  @override
  String get plgLocationSelfHosted =>
      'ऐप इस डिवाइस पर एडाप्टर चलाता है; काम आपके द्वारा कॉन्फ़िगर किए गए सर्वर पर होता है';

  @override
  String get plgLocationCloudApi =>
      'ऐप इस डिवाइस से एक क्लाउड API को कॉल करता है';

  @override
  String get plgDependencies => 'निर्भरताओं';

  @override
  String plgDependency(String name, String status) {
    return '$name ($status)';
  }

  @override
  String get plgCapabilities => 'क्षमताएं';

  @override
  String get plgCapabilitiesFooter =>
      'केवल तरीके जो इस प्लगइन को वास्तव में लागू करता है सूचीबद्ध हैं।';

  @override
  String plgInstancesTitle(int count) {
    return 'कनेक्शन ($count)';
  }

  @override
  String plgInstanceBusy(int playing, int running) {
    return 'उपयोग में: $playing खेलते हैं · $running अनुरोध';
  }

  @override
  String get plgNoInstances => 'कोई कनेक्शन';

  @override
  String get plgOpenSettings => 'खुले सेटिंग्स';

  @override
  String get plgManageSources => 'कनेक्शन का प्रबंधन';

  @override
  String get plgRuntime => 'स्थिति और निदान';

  @override
  String plgRevisions(String saved, String applied) {
    return 'सहेजा गया संशोधन $saved · प्रभावी $applied';
  }

  @override
  String get plgNotApplied => 'अभी नहीं';

  @override
  String get plgPendingApply =>
      'नए सेटिंग्स प्रतीक्षा कर रहे हैं; पुराने संशोधन अभी भी प्रगति में कॉल की सेवा करता है';

  @override
  String plgActivity(int playing, int running) {
    return 'सक्रिय प्लेबैक $playing · चलने वाले अनुरोध $running';
  }

  @override
  String plgLastError(String code) {
    return 'अंतिम त्रुटि: $code';
  }

  @override
  String get plgRefreshStatus => 'रिलीज की स्थिति';

  @override
  String get plgCopyDiagnostics => 'संपादित डायग्नोस्टिक कॉपी';

  @override
  String get plgCopyDiagnosticsHint => 'कोई पते, खाते, पथ या कुंजी नहीं';

  @override
  String get plgDiagnosticsCopied => 'निदान की प्रतिलिपि';

  @override
  String get extConnectionOk => 'कनेक्शन OK';

  @override
  String extRemoveConfirmTitle(String name) {
    return '“$name” को हटाने के लिए?';
  }

  @override
  String get extRemoveConfirmMessage =>
      'यह ऐप से पते और टोकन को हटाता है. सर्वर डेटा वैसे ही रहता है जैसा है.';

  @override
  String get extNeedsRecheck =>
      'इसे इस्तेमाल करने के लिए टूल की सूची अपडेट करें';

  @override
  String extToolAiUnavailable(String problem) {
    return 'AI: $problem पर उपलब्ध नहीं है';
  }

  @override
  String get extToolNeedsConfirm => 'पहले अपनी पुष्टि के लिए पूछें';

  @override
  String get extAiServiceUnavailable =>
      'सेवा उपलब्ध नहीं है, इसलिए AI अभी इसे कॉल नहीं कर सकता है';

  @override
  String get extAiNeedsRecheck =>
      'टूल की जानकारी लोड करने के लिए «टूल अपडेट करें» चुनें।';

  @override
  String extAiSummary(int usable, int total) {
    return 'AI $usable $total टूल का उपयोग कर सकता है. आप पहले किसी भी परिवर्तन की पुष्टि करेंगे.';
  }

  @override
  String get extRemoved => 'इस बाहरी क्षमता को हटा दिया गया है';

  @override
  String extVersion(String version) {
    return 'संस्करण $version';
  }

  @override
  String get extAiCalls => 'AI कॉल';

  @override
  String extToolsTitle(int count) {
    return 'मशीनों ($count)';
  }

  @override
  String get extNoTools => 'कोई उपकरण';

  @override
  String get extRecheck => 'टूल अपडेट करें';

  @override
  String get extCheckAccess => 'सेवा पहुंच की जाँच';

  @override
  String get extConnecting => 'कनेक्शन और पता लगाने के लिए ...';

  @override
  String extAdded(String name) {
    return '‘$name’ के बारे में';
  }

  @override
  String get extConfigureFooter =>
      'सेवा का पता और टोकन दर्ज करें. एप्लिकेशन MCP का उपयोग सेवा के उपकरणों को खोजने के लिए करता है.';

  @override
  String get extOfficialProviders => 'आधिकारिक प्रदाता';

  @override
  String get extOfficialTvmaze =>
      'Search TV shows and upcoming episodes. Queries go directly to TVmaze. प्रश्न सीधे TVmaze पर जाएं.';

  @override
  String get extOfficialAnilist =>
      'सार्वजनिक एनीम जानकारी खोजें. Queries go directly to AniList.';

  @override
  String get extOfficialTavily =>
      'अपनी खुद की Tavily कुंजी और quota के साथ वेब को खोजें।';

  @override
  String get extOfficialEnable => 'संभव';

  @override
  String get extOfficialConnectTavily => 'कनेक्ट टैबलेट';

  @override
  String get extOfficialGetKey => 'एक API कुंजी प्राप्त करें';

  @override
  String get extOfficialKey => 'API केस';

  @override
  String get extOfficialKeyNotice =>
      'OpenPlayX केवल वर्तमान ऐप सत्र के लिए API कुंजी को रखता है. ऐप छोड़ने के बाद इसे फिर से दर्ज करें. सत्यापन एक Tavily खोज चलाता है और आपके खाते के क्रेडिट का उपयोग कर सकता है.';

  @override
  String get tavilyGetKeyStep => '1. एक Tavily API कुंजी प्राप्त करें';

  @override
  String get tavilyGetKeyStepHint =>
      'Tavily डैशबोर्ड में लॉग इन करें और अपने API कुंजी को कॉपी करें।';

  @override
  String get tavilyConnectStep => '2. कुंजी लगाएं और कनेक्ट करें';

  @override
  String get tavilyConnectStepHint =>
      'कुंजी को ऊपर के क्षेत्र में डालें, फिर जाँच करें और कनेक्ट करें का चयन करें।';

  @override
  String get extOfficialVerify => 'चेक करें और कनेक्ट करें';

  @override
  String get extOfficialQuota =>
      'सेवा अपने अनुरोध सीमा या सीमा तक पहुंच गई है. बाद में फिर से कोशिश करें.';

  @override
  String get extOfficialUpdateKey => 'API की खोज';

  @override
  String get extOfficialEnableTvmaze => 'TVMAZE की अनुमति';

  @override
  String get extOfficialEnableAnilist => 'एनिमेटर को सक्षम करें';

  @override
  String get extOfficialSearchTvmaze => 'TVMAZE की खोज';

  @override
  String get extOfficialSearchAnilist => 'खोज एनीमिया';

  @override
  String get extOfficialSearchTavily => 'टैवी की खोज';

  @override
  String get extPresets => 'OpenPlayX के साथ शामिल';

  @override
  String get extPresetHint => 'किसी भी नाम या पते की आवश्यकता नहीं है।';

  @override
  String get extServiceAddress => 'सेवा का पता';

  @override
  String get extAccessToken => 'एक्सेस टोकन';

  @override
  String get extNameOptional => 'नाम (वैकल्पिक)';

  @override
  String get extDetected => 'निगरानी';

  @override
  String get extTools => 'उपकरणों';

  @override
  String get extConnect => 'कनेक्ट करें और पता लगाएं';

  @override
  String get scanStatusPending => 'स्कैन नहीं किया';

  @override
  String get scanStatusScanning => 'स्कैन करें';

  @override
  String get scanStatusDone => 'पूर्ण स्कैन';

  @override
  String get scanStatusFailed => 'स्कैन विफल रहा';

  @override
  String get scanStatusInterrupted => 'स्कैनिंग बंद';

  @override
  String get scanRescanHint => 'कृपया फिर से स्कैन करें';

  @override
  String get libraryDbTooNew =>
      'पुस्तकालय को एक नवीनतम संस्करण द्वारा बनाया गया था. कृपया ऐप को अपडेट करें.';

  @override
  String get errConfigUnknownFields =>
      'कॉन्फ़िगरेशन में अज्ञात क्षेत्र होते हैं; मूल को रखा जाना चाहिए।';

  @override
  String get errRemoteKinds =>
      'रिमोट एक्सेस वर्तमान में Jellyfin, Emby, Plex और SMB का समर्थन करता है।';

  @override
  String get errRemoteProtocolMismatch =>
      'रिमोट सर्विस प्रोटोकॉल फिट नहीं है; SMB वर्तमान में रिमोट-केवल मोड का समर्थन करता है।';

  @override
  String get errConfigVersionNoOverwrite =>
      'असंगत कॉन्फ़िगरेशन संस्करण; इसे अधिभारित नहीं किया जा सकता है।';

  @override
  String get errAddressRequired => 'कृपया एक पते दर्ज करें।';

  @override
  String get errTimeoutConcurrency =>
      'अनुरोध समय सीमा 1–120 सेकंड और समकक्ष 1–8 होना चाहिए।';

  @override
  String get errScopeCount =>
      'कम से कम एक पहुंच सीमा निर्धारित करें; अधिकतम 100 सीमाओं और 100 अवरोधों पर।';

  @override
  String get errScopeRelative =>
      'सीमाओं और अपवादों को जड़ के भीतर अपेक्षात्मक मार्गों होना चाहिए; और पूर्ण मार्गों की अनुमति नहीं है।';

  @override
  String get errBrowseModeUnsupported =>
      'यह प्लगइन इस ब्राउज़िंग मोड का समर्थन नहीं करता है।';

  @override
  String get errNoSearchIndex =>
      'यह प्लगइन अभी तक खोज या पृष्ठभूमि इंडेक्सिंग प्रदान नहीं करता है।';

  @override
  String get errLibraryNoDirPolicy =>
      'पुस्तकालय स्रोत अभी भी फ़ोल्डर नीतियों का समर्थन नहीं करते हैं।';

  @override
  String get errChooseLocalFolder => 'कृपया एक स्थानीय फ़ोल्डर चुनें।';

  @override
  String get errAddressRelativeSegments =>
      'पते में अपेक्षाकृत पथ सेगमेंट नहीं हो सकते हैं।';

  @override
  String get errInvalidServerAddress =>
      'एक वैध सर्वर पता दर्ज करें; अपने स्वयं के क्षेत्रों में मान्यताएं रखें।';

  @override
  String get errSmbAddressFormat =>
      'SMB मानक पोर्ट 445 का उपयोग करता है: smb://host/share/optional-folder।';

  @override
  String errUserIdRequired(String kind) {
    return 'कृपया $kind उपयोगकर्ता ID दर्ज करें।';
  }

  @override
  String get errSftpUsernameRequired =>
      'कृपया SFTP का उपयोगकर्ता नाम दर्ज करें।';

  @override
  String get errServerAddressRequired => 'कृपया सर्वर का पता दर्ज करें।';

  @override
  String get errInvalidHost => 'एक वैध IP, होस्ट नाम या सर्वर पता दर्ज करें।';

  @override
  String get errPortRange => 'पोर्ट 1 से 65535 तक होना चाहिए।';

  @override
  String get errSmbPort =>
      'केवल मानक SMB पोर्ट 445 का समर्थन किया जाता है. कोई कस्टम पोर्ट के बिना एक पते का उपयोग करें, उदाहरण के लिए 192.168.1.10 या smb://192.168.1.10/movies।';

  @override
  String get errPathDots => 'मार्ग में “. .” या “. .” शामिल नहीं हो सकता है।';

  @override
  String get errSignInFailed =>
      'खाता और पासवर्ड की जाँच करें, या फिर से अधिकृत करें।';

  @override
  String get errAddressRedirected =>
      'सर्वर का वास्तविक प्रवेश बिंदु दर्ज करें. Enter the server\'s actual entry point.';

  @override
  String get errCannotConnectService =>
      'सेवा से कनेक्ट नहीं किया जा सकता. पता और नेटवर्क की जाँच करें.';

  @override
  String get errConnectTimeout =>
      'कनेक्शन टाइम बंद हो गया है. कृपया फिर से कोशिश करें.';

  @override
  String errKindUsernameRequired(String kind) {
    return 'कृपया $kind का उपयोगकर्ता नाम दर्ज करें।';
  }

  @override
  String get errNoValidSignIn => 'सर्वर ने एक वैध लॉगिन परिणाम नहीं दिया।';

  @override
  String get errPlexSessionExpired =>
      'साइन इन की समय-सीमा खत्म हो गई। Plex में फिर से साइन इन करें।';

  @override
  String get errPlexServerUnreachable =>
      'इस Plex सर्वर से कनेक्ट नहीं किया जा सकता. यह सुनिश्चित करें कि यह ऑनलाइन है.';

  @override
  String errDlnaHttp(int status) {
    return 'DLNA डिवाइस अनुरोध विफल हुआ (HTTP $status).';
  }

  @override
  String get errDlnaForeignHost =>
      'DLNA डिवाइस ने दूसरे होस्ट पर एक पते को वापस किया।';

  @override
  String get errDlnaNotMediaServer =>
      'यह डिवाइस एक मीडिया सर्वर (कोई सामग्री निर्देशिका सेवा नहीं) नहीं है।';

  @override
  String get errChooseFolder => 'कृपया एक फ़ोल्डर चुनें।';

  @override
  String get untitled => 'अहिंसा';

  @override
  String get errChooseVideoOrAudio => 'कृपया एक वीडियो या ऑडियो आइटम चुनें।';

  @override
  String get errNoPlayableAddress => 'इस आइटम का कोई चलाने योग्य पता नहीं है।';

  @override
  String get plexPartMedia => 'मीडिया';

  @override
  String get errPathOutsideRoot => 'रास्ता कॉन्फ़िगर किए गए जड़ के बाहर है।';

  @override
  String get errOutsideScope =>
      'यह फ़ोल्डर उस क्षेत्र के बाहर है जिसे यह कनेक्शन एक्सेस कर सकता है।';

  @override
  String get errAttachmentTooLarge => 'बहुत बड़ा जोड़ा';

  @override
  String errServiceAccessDenied(String service, int status) {
    return '$service ने ऐक्सेस नहीं दिया (HTTP $status)। उपयोगकर्ता नाम और पासवर्ड जाँचें।';
  }

  @override
  String get errFileNotFound => 'फ़ाइल या फ़ोल्डर मौजूद नहीं है।';

  @override
  String errServiceRequestFailed(String service, int status) {
    return '$service अनुरोध विफल (HTTP $status)';
  }

  @override
  String get errFtpRefused => 'FTP सर्वर कनेक्शन से इनकार कर दिया।';

  @override
  String get errFtpLogin =>
      'FTP लॉगिन विफल हो गया है. उपयोगकर्ता नाम और पासवर्ड की जाँच करें.';

  @override
  String get errFtpNoBinary =>
      'FTP सर्वर बाइनरी ट्रांसफर का समर्थन नहीं करता है।';

  @override
  String get errPathChars => 'रास्ते में असुरक्षित चरित्र शामिल हैं।';

  @override
  String get errFtpNoPassive =>
      'FTP सर्वर निष्क्रिय मोड का समर्थन नहीं करता है।';

  @override
  String get errFolderNotFoundOrDenied =>
      'फ़ोल्डर मौजूद नहीं है या आपको एक्सेस की कमी है।';

  @override
  String get errFtpList => 'FTP फ़ोल्डर को सूचीबद्ध नहीं कर सका।';

  @override
  String get errFtpNoResume =>
      'FTP सर्वर फिर से शुरू करने का समर्थन नहीं करता है, इसलिए खोज उपलब्ध नहीं है।';

  @override
  String get errFtpRead => 'इस FTP फ़ाइल को नहीं पढ़ सकता।';

  @override
  String get errFtpNoSize =>
      'FTP सर्वर ने फ़ाइल आकार की रिपोर्ट नहीं की, इसलिए यह प्ले नहीं कर सकता है।';

  @override
  String get errSftpLogin =>
      'SFTP लॉगिन विफल हो गया है. उपयोगकर्ता नाम और पासवर्ड की जाँच करें.';

  @override
  String get errSftpDisabled => 'SFTP सर्वर पर सक्षम नहीं है।';

  @override
  String get errPathDenied => 'इस रास्ते पर पहुंचने की अनुमति नहीं है।';

  @override
  String get errSftpRequest => 'SFTP अनुरोध विफल रहा।';

  @override
  String get errSftpConnect => 'SFTP कनेक्शन विफल हो गया है।';

  @override
  String get errSftpPlay => 'इस SFTP फ़ाइल को नहीं खेल सकता है।';

  @override
  String get errChooseFile => 'कृपया एक फ़ाइल चुनें।';

  @override
  String get errConnectionClosed => 'कनेक्शन बंद है।';

  @override
  String get errUnsafeResourceUrl =>
      'मीडिया सेवा ने एक असुरक्षित संसाधन पते को वापस किया।';

  @override
  String errMediaServerHttp(int status) {
    return 'मीडिया सेवा अनुरोध विफल हुआ (HTTP $status). पता और मान्यताओं की जाँच करें।';
  }

  @override
  String get errServerArtworkUnavailable => 'Server artwork उपलब्ध नहीं है';

  @override
  String get errImageTooLarge => 'बहुत बड़ा चित्र';

  @override
  String get errNoPlayableVersion =>
      'इस मीडिया में कोई प्लेबैक संस्करण नहीं है।';

  @override
  String get errReselectVersion =>
      'पुस्तकालय में वापस जाएं और फिर से एक संस्करण चुनें।';

  @override
  String get errServerIdentityMismatch => 'सर्वर आइटम पहचान मेल नहीं करता है';

  @override
  String plexPartLabel(int index, String container) {
    return 'फ़ाइल $index · $container';
  }

  @override
  String get errNoPlayableFile => 'इस मीडिया में कोई प्लेइंग फ़ाइल नहीं है।';

  @override
  String get errMultiPartUnsupported =>
      'इस मीडिया में कई संस्करण या भाग हैं, जो अभी तक सीधे नहीं खेले जा सकते हैं।';

  @override
  String get errMetadataNotThisServer =>
      'मेटाडेटा पूछताछ इस सर्वर संस्करण से संबंधित नहीं है';

  @override
  String get errArtworkNotThisServer =>
      'कला कार्य इस सर्वर संस्करण से संबंधित नहीं है';

  @override
  String get srcFieldFolder => 'फ़ोल्डर';

  @override
  String get srcFieldWorkgroup => 'वर्कग्रुप (वैकल्पिक)';

  @override
  String get srcFieldRegion => 'क्षेत्र (वैकल्पिक)';

  @override
  String srcFieldRequired(String field) {
    return 'कृपया $field में प्रवेश करें।';
  }

  @override
  String get errResourceNotThisSource =>
      'यह संसाधन इस मीडिया स्रोत से संबंधित नहीं है।';

  @override
  String get errOutsideAuthorizedFolder => 'फ़ाइल अधिकृत फ़ोल्डर के बाहर है।';

  @override
  String get errOutsideSmbShare => 'पथ कॉन्फ़िगर किए गए SMB शेयर के बाहर है।';

  @override
  String get errSmbListShares =>
      'Share list को नहीं पढ़ सकता. \"Advanced\" के तहत Share folder path दर्ज करें और फिर से कोशिश करें.';

  @override
  String get errSmbPlay => 'इस SMB फ़ाइल को नहीं खेल सकता है।';

  @override
  String get errAttachmentNotFound => 'अनुरूप नहीं मिला';

  @override
  String get errInvalidFileName => 'असफल फ़ाइल का नाम';

  @override
  String get errUnknownWriteShare =>
      'यह तय नहीं किया जा सकता है कि किस हिस्से को लिखने के लिए लिखें।';

  @override
  String get errOpenPlayXFolderBlocked =>
      'Share में एक ही नाम के साथ एक फ़ाइल मौजूद है, इसलिए OpenPlayX फ़ोल्डर नहीं बनाया जा सकता है।';

  @override
  String get errTooManySameName =>
      'एक ही नाम के बहुत सारे फ़ाइलों. पहले OpenPlayX फ़ोल्डर का चयन करें.';

  @override
  String get errTempNameConflict =>
      'अस्थायी फ़ाइल नाम संघर्ष. कृपया फिर से कोशिश करें.';

  @override
  String get errUploadIncomplete =>
      'अपलोड अपूर्ण था; अस्थायी फ़ाइल को हटा दिया गया था।';

  @override
  String get errSmbWrite =>
      'SMB को लिखने में असफल रहा. सुनिश्चित करें कि खाता इस शेयर को लिख सकता है.';

  @override
  String get errAttachmentTypeOrLimit =>
      'अनुमोदित संलग्नक प्रकार या पढ़ने की सीमा';

  @override
  String get errSourceMissing =>
      'मीडिया स्रोत मौजूद नहीं है या इसकी कॉन्फ़िगरेशन असंगत है।';

  @override
  String get errSourceKindChange =>
      'संस्करण के दौरान स्रोत प्रकार को नहीं बदला जा सकता।';

  @override
  String get errTokenRequired => 'कृपया Access Token को दर्ज करें।';

  @override
  String get srcStatusDisabled => 'विकलांग';

  @override
  String get srcStatusReady => 'तैयार';

  @override
  String get srcStatusFailed => 'कनेक्शन विफल रहा';

  @override
  String get srcStatusInitialized => 'कनेक्शन परीक्षण के लिए तैयार';

  @override
  String get srcStatusSaved => 'बचाया · अभी तक जाँच नहीं किया गया';

  @override
  String get errArtworkCacheLimit => 'अस्वीकृत छवि कैश सीमा।';

  @override
  String get errExtensions =>
      'फ़ाइल एक्सटेंशन में केवल अक्षर, संख्याओं, - और +, 256 तक हो सकते हैं।';

  @override
  String get errSourceDisabled =>
      'मीडिया स्रोत अक्षम है; इसकी कॉन्फ़िगरेशन बनाए रखा जाता है।';

  @override
  String get errPluginDisabled =>
      'यह प्लगइन अक्षम है; उदाहरण सेटिंग्स बनाए रखे गए हैं।';

  @override
  String get errTokenExpired =>
      'टोकन की समय-सीमा खत्म हो गई। लॉगिन की जानकारी अपडेट करें।';

  @override
  String get errReselectLocalFolder =>
      'फिर से स्थानीय फ़ोल्डर को चुनें ताकि एक्सेस को पुनर्स्थापित किया जा सके।';

  @override
  String get errCredentialsUnavailable =>
      'क्रेडिटेशन उपलब्ध नहीं हैं. फिर से साइन इन करें या उन्हें अपडेट करें.';

  @override
  String get errInstanceChanged => 'यह बदली है. कृपया दोबारा कोशिश करें.';

  @override
  String get errRequestTimedOut => 'अनुरोध का समय निकाला गया है।';

  @override
  String get errSourceUnreachable =>
      'मीडिया स्रोत तक पहुंच नहीं जा सकता. पता, अनुमति और मान्यताओं की जांच करें.';

  @override
  String get errInvalidPaging => 'अयोग्य पैरामीटरों के लिए अयोग्य पैरामीटर';

  @override
  String get errInvalidSearchPaging => 'अयोग्य खोज या पृष्ठिंग';

  @override
  String get errSearchUnsupported => 'यह स्रोत खोज का समर्थन नहीं करता है';

  @override
  String get errMetadataUnsupported =>
      'यह स्रोत मेटाडेटा खोज का समर्थन नहीं करता है';

  @override
  String get errAttachmentsUnsupported =>
      'यह स्रोत पढ़ने के अनुलग्नकों का समर्थन नहीं करता है';

  @override
  String get errWriteUnsupported => 'यह स्रोत लेखन का समर्थन नहीं करता है।';

  @override
  String get errWriteTimeout =>
      '.openplayx- के साथ शुरू होने वाले अस्थायी फ़ाइल सर्वर पर रह सकते हैं।';

  @override
  String get errSourceProxyMissing =>
      'यह रिमोट सेवा वर्तमान स्पेस में उपलब्ध नहीं है. सेवा की जाँच करें और सेटिंग्स → रिमोट एक्सेस में नवीनीकरण करें.';

  @override
  String get errReloadBeforeTest =>
      'परीक्षण करने से पहले कॉन्फ़िगरेशन को फिर से लोड करें।';

  @override
  String get errTestTimeout => 'कनेक्शन परीक्षण समय निकाला गया है।';

  @override
  String get errTestFailed =>
      'कनेक्शन परीक्षण विफल रहा. पता, अनुमति और मान्यताओं की जाँच करें.';

  @override
  String get errManualScanDisabled =>
      'मैनुअल फ़ाइल स्कैन इस स्रोत के लिए सक्षम नहीं है।';

  @override
  String get errScanLimit => 'स्कैन सीमा 1-5000 होना चाहिए।';

  @override
  String get errScanPageLimit =>
      'स्कैन 1000 फ़ोल्डर पृष्ठों की सीमा तक पहुंच गया. एक्सेस सीमा को संकीर्ण करें.';

  @override
  String get errScanConfigChanged =>
      'स्कैन के दौरान स्रोत सेटिंग्स बदल गए. स्कैन फिर से करें.';

  @override
  String get errTooManyQueued =>
      'इस संसाधन के लिए बहुत अधिक लाइन अनुरोध हैं. बाद में फिर से कोशिश करें.';

  @override
  String get credNotRequired => 'कोई Account Credentials की जरूरत नहीं';

  @override
  String get credMissing => 'लापता क्रेडिट';

  @override
  String get credConfigured => 'क्रेडिटेशन सहेजे गए · अभी तक सत्यापित नहीं';

  @override
  String get credExpiring => 'टोकन 7 दिनों के भीतर समाप्त हो जाता है';

  @override
  String get credExpired => 'टोकन की समय-सीमा खत्म हो गई';

  @override
  String get credRejected =>
      'पहचान की पुष्टि विफल रही · लॉगिन की जानकारी अपडेट करें';

  @override
  String get credVerified => 'कनेक्शन की जाँच';

  @override
  String get errConfigDbTooNew =>
      'स्थानीय कॉन्फ़िगरेशन डेटाबेस एक नवीनतम संस्करण से है. कृपया ऐप को अपडेट करें.';

  @override
  String get errConfigVersionKept =>
      'असंगत कॉन्फ़िगरेशन संस्करण; मूल डेटा बनाए रखा जाता है।';

  @override
  String get errInstanceMetaMismatch =>
      'उदाहरण कॉन्फ़िगरेशन अपने मेटाडेटा के साथ मेल नहीं आता है।';

  @override
  String get errInstanceQuarantined =>
      'उदाहरण कॉन्फ़िगरेशन असंगत या क्षतिग्रस्त है; यह अलग किया गया था और मूल डेटा बनाए रखा गया था।';

  @override
  String get errInstanceNoOverwrite =>
      'एक असंगत संस्करण के साथ एक संस्करण कॉन्फ़िगरेशन को ओवरप्रिंट नहीं किया जा सकता है।';

  @override
  String get errConfigChangedElsewhereEdit =>
      'एक और विंडो में कॉन्फ़िगरेशन बदल दिया गया है. संपादित करने से पहले पुनः लोड करें.';

  @override
  String get errConfigChangedDelete =>
      'संस्करण को अपडेट किया गया है. हटाने से पहले पुनः लोड करें.';

  @override
  String get errDefaultInstanceChanged =>
      'डिफ़ॉल्ट स्रोत सेटिंग को अपडेट किया गया है. कृपया फिर से लोड करें.';

  @override
  String get errSettingsChangedElsewhere =>
      'सेटिंग्स को एक और विंडो में बदल दिया गया है. कृपया पुनः लोड करें.';

  @override
  String get pickerVideoAudio => 'वीडियो और ऑडियो';

  @override
  String get pickerAllFiles => 'सभी फ़ाइल';

  @override
  String get errSeriesIdentityConflict => 'श्रृंखला या मौसम की पहचान संघर्ष';

  @override
  String get errInfoChangedReload =>
      'जानकारी बदल गई. फिर से लोड करें और फिर से कोशिश करें';

  @override
  String get errWorkIdConflict => 'काम ID संघर्ष; मैन्युअल पुष्टि आवश्यक है';

  @override
  String get errInvalidFieldValue => 'अयोग्य क्षेत्र मूल्य';

  @override
  String get errPosterNotThisWork => 'पोस्टर इस काम का हिस्सा नहीं है';

  @override
  String get errRemoteConfigVersion =>
      'रिमोट एक्सेस कॉन्फ़िगरेशन में एक असंगत संस्करण या अज्ञात क्षेत्र हैं।';

  @override
  String get errRemoteOutboundCredential =>
      'दोनों \"आउटबॉन्ड\" सेटिंग और इसकी मान्यताओं को शामिल करें।';

  @override
  String get errRemoteUuidPlacement =>
      'UUID केवल योग्यता में संग्रहीत किया जा सकता है।';

  @override
  String get errRemoteCredentialInvalid => 'अनियमित रिमोट क्रेडिट';

  @override
  String get errRemoteProxiesInvalid =>
      'प्रॉक्सी नाम खाली और अद्वितीय नहीं होना चाहिए, और remotePort एक वैध पोर्ट होना चाहिए।';

  @override
  String get errRemotePolicyUnsupported =>
      'रिमोट कनेक्शन नीति का समर्थन नहीं किया जाता है।';

  @override
  String get errRemoteLanNeedsHttps =>
      'स्वचालित LAN एक्सेस के लिए एक HTTPS एंडपॉइंट और एक जोड़े गए प्रमाणपत्र SHA-256 की आवश्यकता होती है।';

  @override
  String get errRemoteUnknownField => 'अज्ञात रिमोट एक्सेस फ़ील्ड';

  @override
  String get errRemoteChooseProxy =>
      'दूरस्थ पहुंच के लिए उपयोग करने के लिए प्रॉक्सी का चयन करें।';

  @override
  String get errRemoteEndpoint =>
      'रिमोट एक्सेस के लिए एक वैध HTTP(S) या SMB सेवा अंतर्दृष्टि की आवश्यकता होती है।';

  @override
  String get errRemoteProxyRef =>
      'प्रॉक्सी नाम, remotePort और क्रिप्टिकल संदर्भ की जाँच करें।';

  @override
  String get errRemoteProxyHost => 'गलत प्रॉक्सी होस्ट या कॉन्फ़िगरेशन लंबाई।';

  @override
  String get errRemoteTlsName => 'अयोग्य प्रॉक्सी TLS सर्वर का नाम।';

  @override
  String get errRemoteNeedsVless =>
      'जोड़ने के लिए VLESS TLS/REALITY आउटबॉन्ड की आवश्यकता होती है जिसमें प्रमाणपत्र सत्यापन शामिल है।';

  @override
  String get errRemoteCaPrivateKey =>
      'CA कॉन्फ़िगरेशन में एक निजी कुंजी शामिल नहीं हो सकती है।';

  @override
  String get errRemoteRealityPublic =>
      'REALITY क्लाइंट केवल सार्वजनिक मापदंडों को स्टोर करता है।';

  @override
  String get errRemoteAuthHeader =>
      'परिवहन auth शीर्षक सार्वजनिक मार्ग कॉन्फ़िगरेशन में नहीं लिखा जा सकता है।';

  @override
  String get errRemoteTlsField =>
      'TLS कॉन्फ़िगरेशन फ़ील्ड का समर्थन नहीं किया गया है।';

  @override
  String get errRemoteConfigTooLarge => 'कॉन्फ़िगरेशन बहुत बड़ा है।';

  @override
  String get errRemoteInvalidJson =>
      'अयोग्य JSON. रिले द्वारा निर्यात किए गए पूर्ण सेटिंग्स को फिस्ट करें.';

  @override
  String get errRemoteAppConfigShape =>
      'ऐप कॉन्फ़िगरेशन एक JSON ऑब्जेक्ट होना चाहिए जिसमें केवल \"आउटबोउंड\" (ऑब्जेक्ट) और \"प्रॉक्सी\" (अरेज) होते हैं।';

  @override
  String get errRemoteProxyShape =>
      'प्रत्येक प्रॉक्सी में केवल \"नाम\" (सेंटर) और \"रिमोट पोर्ट\" (पॉर्ट) होना चाहिए।';

  @override
  String get errRemoteProxiesEmpty =>
      'प्रॉक्सी खाली नहीं हो सकते हैं और नाम अद्वितीय होना चाहिए।';

  @override
  String get errRemoteOutsideEndpoint =>
      'अनुरोध अधिकृत सेवा अंत बिंदु के बाहर है।';

  @override
  String get errRemoteCertMismatch =>
      'सेवा प्रमाणपत्र जोड़े गए पहचान से मेल नहीं आता है।';

  @override
  String get errRemoteOutsidePaired => 'कनेक्शन जोड़े गए सेवा के बाहर है।';

  @override
  String get errRemoteLanUnreachable =>
      'LAN सेवा तक पहुंचने योग्य नहीं है या पहचान सत्यापन में विफल है।';

  @override
  String get errRemoteCellularBlocked =>
      'सेल्युलर पर रिमोट एक्सेस अक्षम है, या वर्तमान नेटवर्क निर्धारित नहीं किया जा सकता है।';

  @override
  String get errRemoteCellularUnknown =>
      'सेल्युलर स्थिति का पता लगाने में सक्षम नहीं था, इसलिए रिमोट कनेक्शन अवरुद्ध था।';

  @override
  String get errRemoteNoCore =>
      'इस बिल्डिंग में रिमोट कनेक्शन कोर की कमी है. एक बिल्डिंग स्थापित करें जिसमें sing-box शामिल है.';

  @override
  String get errRemoteNativeConfigTooLarge =>
      'रिमोट कनेक्शन कॉन्फ़िगरेशन बहुत बड़ा है।';

  @override
  String get errRemoteCoreStart =>
      'रिमोट कोर शुरू नहीं हो पाया है. रास्ता कॉन्फ़िगरेशन की जाँच करें.';

  @override
  String get rtDisabled => 'विकलांग';

  @override
  String get rtUnchecked => 'जांच नहीं हुई';

  @override
  String get rtStarting => 'शुरुआत';

  @override
  String get rtBlocked => 'ध्यान की जरूरत';

  @override
  String get rtError => 'गलती';

  @override
  String get rtDraining => 'खत्म करने के लिए';

  @override
  String get healthLastOk => 'अंतिम संचार सफल हुआ';

  @override
  String get healthLocal => 'इस उपकरण';

  @override
  String get plgDraining =>
      'नए कॉल अवरुद्ध; प्लेबैक या कार्यों को पूरा करने के लिए इंतजार';

  @override
  String plgDependencyBlocked(String name) {
    return 'निर्भरता \"$name\" अक्षम है या उपलब्ध नहीं है';
  }

  @override
  String get plgNoInstanceAdded => 'कोई लिंक नहीं जोड़ा';

  @override
  String get plgAllInstancesDisabled => 'सभी कनेक्शन अक्षम हैं';

  @override
  String get plgInstanceFailing => 'एक कनेक्शन विफल रहा';

  @override
  String get plgSomeInstancesBlocked =>
      'कुछ कनेक्शनों को ध्यान की आवश्यकता होती है';

  @override
  String get plgNfoInstance => 'अनुकूल फ़ाइल नियम';

  @override
  String get plgNoTmdb => 'इस बिल्डिंग में TMDB सेटिंग्स शामिल नहीं हैं';

  @override
  String get plgTmdbInstance => 'TMDB सेटिंग्स';

  @override
  String get plgTmdbNoToken => 'कोई एक्सेस टोकन कॉन्फ़िगर नहीं किया गया';

  @override
  String get plgNoFfmpeg =>
      'इस प्लेटफॉर्म या बिल्डिंग में FFmpeg मीडिया प्रोसेसिंग शामिल नहीं है';

  @override
  String get plgFfmpegInstance => 'On-Device प्रसंस्करण';

  @override
  String get plgModelNotConfigured =>
      'कोई मॉडल या कुंजी कॉन्फ़िगर किया गया नहीं है';

  @override
  String get plgNoSources => 'इस निर्माण में मीडिया स्रोत शामिल नहीं हैं';

  @override
  String get plgNoAsr => 'इस बिल्डिंग में भाषण की पहचान शामिल नहीं है';

  @override
  String plgModelDetail(String model) {
    return 'संख्या $model';
  }

  @override
  String get plgLocalAsrUnavailable => 'स्थानीय पहचान इंजन उपलब्ध नहीं है';

  @override
  String get errTmdbTokenRequired =>
      'एक TMDB read access token को कॉन्फ़िगर करें';

  @override
  String get errQueryCancelled => 'पूछताछ रद्द कर दी गई';

  @override
  String get errTmdbResponseTooLarge => 'TMDB का जवाब बहुत बड़ा है';

  @override
  String get errTmdbAuth => 'TMDB सत्यापन विफल रहा. टोकन को अपडेट करें';

  @override
  String get errTmdbNotFound => 'TMDB का आइटम मौजूद नहीं है';

  @override
  String get errTmdbRateLimited =>
      'TMDB अनुरोध बहुत अधिक हैं. बाद में फिर से कोशिश करें.';

  @override
  String get errTmdbUnavailable => 'TMDB अस्थायी रूप से उपलब्ध नहीं है';

  @override
  String get errTmdbRequestFailed => 'TMDB अनुरोध असफल';

  @override
  String get errTmdbInvalidResponse => 'असफल TMDB प्रतिक्रिया प्रारूप';

  @override
  String get errTmdbUnreachable => 'TMDB से कनेक्ट नहीं किया जा सकता।';

  @override
  String get errTmdbNoAttachments => 'TMDB स्रोत संलग्नकों को नहीं पढ़ता है';

  @override
  String get errTmdbInvalidIds => 'अयोग्य TMDB ID या सीज़न / एपिसोड नंबर';

  @override
  String get errIdentifySeriesFirst =>
      'पहले श्रृंखला पहचानें, फिर सीज़न और एपिसोड का चयन करें';

  @override
  String get errTmdbRefRequired => 'TMDB संदर्भ की आवश्यकता है';

  @override
  String get errTmdbInvalidIdentity => 'TMDB अयोग्य आइटम पहचान या शीर्षक';

  @override
  String get errNfoRefRequired => 'NFO विवरण एक संदर्भ संलग्नक की जरूरत है';

  @override
  String get errNfoParse => 'NFO को नहीं पहचाना जा सकता';

  @override
  String get errNfoTooLarge => 'NFO 1 एमबी से बड़ा है';

  @override
  String get errNfoDtd => 'DTD और NFO में इकाई बयानों की अनुमति नहीं है';

  @override
  String get errNfoTooManyNodes => 'NFO के पास बहुत सारे नोड्स हैं';

  @override
  String get errNfoTooDeep => 'NFO बहुत गहराई से निहित है';

  @override
  String get errNfoType => 'समर्थन नहीं किया गया NFO आइटम प्रकार';

  @override
  String get errNfoFieldTooLong => 'NFO फ़ील्ड बहुत लंबा है';

  @override
  String get errInvalidMetadataQuery => 'अयोग्य MetaData Query Parameters';

  @override
  String get errMetadataQueryUnsupported =>
      'यह मेटाडेटा संस्करण उस प्रश्न का समर्थन नहीं करता है';

  @override
  String get errMediaKindUnsupported =>
      'इस प्रकार के मीडिया के लिए मेटाडेटा का समर्थन नहीं किया जाता है';

  @override
  String get errBackgroundIdentify => 'पृष्ठभूमि पहचान विफल';

  @override
  String get errQueryStale =>
      'खोज की समय-सीमा खत्म हो गई या उसे रद्द कर दिया गया';

  @override
  String get errTmdbConfigChanged => 'TMDB सेटिंग्स में बदलाव';

  @override
  String get errRequeryCandidates => 'फिर से उम्मीदवारों की तलाश';

  @override
  String get errChooseEpisodeFirst => 'पहले एक विशिष्ट सीज़न और एपिसोड चुनें';

  @override
  String get errCandidateNotThisQuery =>
      'उम्मीदवार इस पूछताछ में शामिल नहीं है';

  @override
  String get errDetailIdentityMismatch => 'विवरण पहचान नहीं मिलता है';

  @override
  String get errReloadCandidates => 'उम्मीदवारों को फिर से लोड करें';

  @override
  String get errInvalidLocalCandidate => 'अयोग्य स्थानीय उम्मीदवार';

  @override
  String get errChooseSeriesFirst => 'पहले एक श्रृंखला चुनें';

  @override
  String get errConfirmMatchFirst => 'पहले मैच की पुष्टि करें';

  @override
  String get errCatalogTooLarge =>
      'कैटलॉग बहुत बड़ा है. मेटाडेटा की सीमा को संकीर्ण करें';

  @override
  String get errCursorStuck => 'पगिंग कोर्स ने आगे नहीं बढ़ी';

  @override
  String get errEpisodeSeasonMissing => 'इस सीज़न का मौसम नहीं है';

  @override
  String get errSourceConfigChanged => 'स्रोत कॉन्फ़िगरेशन बदल गया';

  @override
  String get errInvalidYear => 'अस्थिर वर्ष';

  @override
  String get catSourceBrowse => 'ब्राउज़ फ़ोल्डर';

  @override
  String get catSourceBrowseDesc => 'इस स्रोत के फ़ोल्डर और फ़ाइलों की सूची';

  @override
  String get catSourceResolve => 'खेलते हैं';

  @override
  String get catSourceResolveDesc =>
      'चुने हुए आइटम को खिलाड़ी को दे दें, सख्त रूप से इसके उदाहरण से जुड़ा हुआ';

  @override
  String get catSourceAttachments => 'पढ़ने के अनुरूप';

  @override
  String get catSourceAttachmentsDesc =>
      'छोटे फ़ाइलों को पढ़ना, जैसे NFO और बाहरी उपनाम (आकार सीमित)';

  @override
  String get catSearchMedia => 'मीडिया की खोज';

  @override
  String get catSearchMediaDesc => 'सर्वर पर फिल्में और शो खोजें';

  @override
  String get catMetadataLookup => 'मेटाडाउन';

  @override
  String get catMetadataLookupDesc =>
      'मीडिया सर्वर द्वारा संगठित मेटाडेटा पढ़ना';

  @override
  String get catSourceWrite => 'नए फ़ाइलों को लिखें';

  @override
  String get catSourceWriteDesc =>
      'ऐप क्लिप्स और बाहरी डाउनलोड को एक स्रोत फ़ोल्डर में नए फ़ाइलों के रूप में सहेजें; कभी मौजूदा फ़ाइलों को ओवरस्क्रिप्ट नहीं करता है और पुष्टि की आवश्यकता होती है';

  @override
  String get catSummaryLocal => 'इस डिवाइस पर फ़ोल्डर या मंच';

  @override
  String get catSummarySmb => 'Windows शेयर और NAS SMB शेयर';

  @override
  String get catSummaryWebdav => 'WebDAV क्लाउड ड्राइव या NAS फ़ोल्डर';

  @override
  String get catSummaryFtp => 'FTP सर्वर फ़ोल्डर';

  @override
  String get catSummarySftp => 'सर्वर फ़ोल्डर SSH से अधिक';

  @override
  String get catSummaryS3 => 'S3-संयुक्त वस्तु भंडारण बक्से';

  @override
  String get catSummaryPlex => 'Plex मीडिया सर्वर';

  @override
  String get catSummaryJellyfin => 'Jellyfin मीडिया सर्वर';

  @override
  String get catSummaryEmby => 'एम्बी मीडिया सर्वर';

  @override
  String get catSummaryDlna => 'DLNA स्थानीय नेटवर्क पर मीडिया सर्वर';

  @override
  String get catDataLocal =>
      'केवल उन फ़ोल्डरों को पढ़ता है जिन्हें आप अधिकृत करते हैं।';

  @override
  String get catDataRemote =>
      'ऐप इस डिवाइस से आपके द्वारा कॉन्फ़िगर किए गए सर्वर से कनेक्ट करता है; फ़ाइल और फ़ोल्डर नाम AI चैट में दिखाई देते हैं (केवल जब AI उपयोग की अनुमति दी जाती है)।';

  @override
  String get catNfoName => 'NFO मेटाडेटा';

  @override
  String get catNfoSummary =>
      'आपके वीडियो के बगल में संग्रहीत .nfo फ़ाइलों को पढ़ता है';

  @override
  String get catNfoToggle =>
      '\"आउट किए गए मीडिया जानकारी\" में आयातित जानकारी को स्पष्ट करें. स्वचालित खोज में कोई अलग स्विच नहीं है.';

  @override
  String get catNfoCap => 'स्थानीय मेटाडेटा';

  @override
  String get catNfoCapDesc =>
      'निकटतम NFO फ़ाइलों का उपयोग करके फिल्म विवरणों का मेल खाता है';

  @override
  String get catTmdbSummary => 'Movie Database से फिल्में और शो देखें';

  @override
  String get catTmdbToggle =>
      'TMDB का उपयोग करना बंद करने के लिए एक्सेस टोकन को हटा दें।';

  @override
  String get catTmdbData =>
      'खोजों ने TMDB को पेरिस किए गए शीर्षक और वर्ष भेजा है, कभी भी फ़ाइल सामग्री नहीं।';

  @override
  String get catTmdbCap => 'Metadata को देखें';

  @override
  String get catTmdbCapDesc =>
      'खोज और फिल् मों और शो को मेल खाते हैं; मेजबान लिखता है';

  @override
  String get catFfmpegName => 'FFmpeg मीडिया प्रसंस्करण';

  @override
  String get catFfmpegSummary =>
      'स्नैपशॉट, निरीक्षण, ट्रांसकोडिंग और ऑडियो निष्कर्षण';

  @override
  String get catFfmpegData =>
      'इस डिवाइस पर मीडिया को संसाधित करता है; आउटपुट ऐप फ़ोल्डर में रखा जाता है।';

  @override
  String get catProbe => 'परीक्षण';

  @override
  String get catProbeDesc => 'पढ़ने की अवधि, कोडेक और ट्रैक';

  @override
  String get catTranscode => 'ट्रांसकोड करें';

  @override
  String get catTranscodeDesc => 'एक प्रीसेट के साथ एक नए फ़ाइल में ट्रांसकोड';

  @override
  String get dvHdr10LossWarning =>
      'सिर्फ़ HDR10 में एक्सपोर्ट किया गया है। Dolby Vision का मेटाडेटा और एन्हांसमेंट लेयर हटा दी गई है। FEL का विवरण उपलब्ध नहीं है।';

  @override
  String get catDetectSkips => 'इंटीरियर और अन्य';

  @override
  String get catDetectSkipsDesc =>
      'मौसम ऑडियो को स्थानीय रूप से तुलना करें और सही स्पीड इंटर्नॉर्म करें';

  @override
  String get skipIntro => 'स्केप इनपुट';

  @override
  String get skipOutro => 'अन्य जहाज';

  @override
  String get skipAdjust => 'Skip Interval को समायोजित करें';

  @override
  String get skipStartHere => 'वर्तमान स्थिति में शुरू करें';

  @override
  String get skipEndHere => 'वर्तमान स्थिति को समाप्त करें';

  @override
  String get skipDismiss => 'इस प्लेबैक के लिए छिपाएं';

  @override
  String get catExtractSubtitle => 'Subtitles को हटाएं';

  @override
  String get catExtractSubtitleDesc =>
      'Embedded text या bitmap subtitle tracks को निर्यात करें';

  @override
  String get catExtractAudio => 'ऑडियो निकालना';

  @override
  String get catExtractAudioDesc =>
      'पहचान या सहेजने के लिए एक ऑडियो ट्रैक निर्यात करें';

  @override
  String get catSnapshot => 'स्नैपशॉट';

  @override
  String get catSnapshotDesc => 'एक निश्चित समय पर फ्रेम को कैप्चर करें';

  @override
  String get catAsrName => 'भाषण की पहचान';

  @override
  String get catAsrSummary =>
      'वीडियो के लिए मूल भाषा के उपनाम और ट्रांसक्रिप्ट का निर्माण करें';

  @override
  String get catAsrCapDesc =>
      'मूल भाषा में उपनाम / ट्रांसक्रिप्ट उत्पन्न करें; कोई अनुवाद नहीं';

  @override
  String get catLlmName => 'चैट मॉडल';

  @override
  String get catLlmSummary => 'AI सहायक के लिए बड़े भाषा मॉडल प्रदान करता है';

  @override
  String get catLlmToggle =>
      '\"AI और मॉडल\" के तहत मॉडल को कॉन्फ़िगर करें या साफ करें; यह कभी भी तर्क उपकरण नहीं बनाता है जो खुद को कॉल करता है।';

  @override
  String get catLlmData =>
      'चैट सामग्री, पृष्ठ संक्षेप और उपकरण परिणामों को कॉन्फ़िगरेड मॉडल सेवा को भेजा जाता है, जो पैसे खर्च कर सकता है।';

  @override
  String get catLlmCap => 'चैट तर्क';

  @override
  String get catLlmCapDesc => 'AI सहायक के लिए जवाब और उपकरण कॉल उत्पन्न करें';

  @override
  String get catCategorySource => 'मीडिया स्रोत';

  @override
  String get catCategoryMetadata => 'मेटाडाउन';

  @override
  String get catCategoryMediaProcessing => 'मीडिया प्रसंस्करण';

  @override
  String get catCategorySpeech => 'Subtitle पहचान';

  @override
  String get catLocationNetwork => 'नेटवर्क भंडारण';

  @override
  String get catLocationSelfHosted => 'स्व-हॉस्टिंग सेवा';

  @override
  String get catLocationCloudApi => 'क्लाउड API';

  @override
  String get webSearchPresetName => 'WEB खोज';

  @override
  String get webSearchCloudHint =>
      'API कुंजी के बिना OpenPlayX वेब खोज का उपयोग करें।';

  @override
  String get errAssistantConfig =>
      'एक वैध HTTPS API आधार URL दर्ज करें (http केवल इस डिवाइस पर एक सर्वर के लिए, जैसे http://localhost:11434/v1), मॉडल और आउटपुट सीमा (128–16384)';

  @override
  String get errExtRootAddress =>
      'सेवा रूट पते दर्ज करें, उदाहरण के लिए https://bt.example.com';

  @override
  String get errExtHttpsRequired =>
      'सार्वजनिक पते HTTPS का उपयोग करना चाहिए; HTTP केवल LAN या स्थानीय पते के लिए अनुमति है';

  @override
  String get errExtTokenRequired => 'कृपया प्रवेश टोकन दर्ज करें';

  @override
  String get errExtTimeout => 'कनेक्शन का समय निकाला';

  @override
  String get errExtUnreachable => 'इस पते पर कनेक्ट नहीं किया जा सकता';

  @override
  String get errExtConnectorKeyMissing =>
      'इस डिवाइस पर कोई एक्सेस टोकन नहीं है. यहां एक दर्ज करें या इस कनेक्टर को पासवर्ड सिंक्रनाइज़ करने की अनुमति दें.';

  @override
  String get errExtTls => 'TLS प्रमाणपत्र सत्यापन विफल';

  @override
  String get errExtTooLarge => 'सेवा ने बहुत अधिक डेटा वापस किया';

  @override
  String errExtRejected(String reason) {
    return 'सेवा ने अनुरोध अस्वीकार किया: $reason';
  }

  @override
  String errExtError(String code) {
    return 'सेवा ने एक त्रुटि वापस दी ($code)';
  }

  @override
  String get errExtTokenInvalid => 'अवांछित एक्सेस टोकन';

  @override
  String get errExtNoMcp => 'यह पता MCP एंडपॉइंट नहीं प्रदान करता है';

  @override
  String get errArtworkCancelled => 'Image Loading रद्द कर दिया गया';

  @override
  String get errArtworkQuota => 'इमेज कैश में पर्याप्त जगह नहीं है';

  @override
  String get errArtworkUnauthorized => 'Image address Authorized नहीं है';

  @override
  String get errArtworkTypeSize => 'अयोग्य छवि प्रकार या आकार';

  @override
  String get errArtworkEmptyOrLarge => 'चित्र खाली है या बहुत बड़ा है';

  @override
  String get errArtworkContentType => 'अस्वीकृत छवि सामग्री प्रकार';

  @override
  String get errArtworkDecodeSize => 'डिकोड की गई छवि बहुत बड़ी है';

  @override
  String get errArtworkWait =>
      'चार्जिंग को पूरा करने के लिए छवि का इंतजार करें';

  @override
  String get errLibraryClosing => 'पुस्तकालय बंद हो रहा है';

  @override
  String get errNameRequired => 'कृपया एक नाम दर्ज करें';

  @override
  String get errSeasonCycle =>
      'स्रोत ने एक सर्कल सीज़न / एपिसोड संबंध वापस किया';

  @override
  String get errInvalidPagingShort => 'बेकार पेंटिंग';

  @override
  String get errTitleRequired => 'कृपया एक शीर्षक दर्ज करें';

  @override
  String get errScanRunning => 'एक स्कैन पहले से ही चल रहा है।';

  @override
  String get errFileSourceMissing => 'फ़ाइल स्रोत मौजूद नहीं है';

  @override
  String get errFileSourceDisabled => 'फ़ाइल स्रोत अक्षम है';

  @override
  String get errSourceScanDisabled => 'इस स्रोत के लिए स्कैन सक्षम नहीं है';

  @override
  String get errScanTooLarge => 'स्कैन की सीमा बहुत बड़ी है. इसे कम करें';

  @override
  String get errScanBindingChanged =>
      'कनेक्शन या फ़ाइल स्रोत बदल गया है. फिर से स्कैन करें.';

  @override
  String get errSourceIdentityMismatch => 'स्रोत पहचान मेल नहीं आता';

  @override
  String get errSourceCursorStuck =>
      'Source Paging Cursor को आगे नहीं बढ़ाया गया';

  @override
  String get errScanIncomplete =>
      'स्कैन खत्म नहीं हुआ. स्रोत की जाँच करें और फिर से कोशिश करें';

  @override
  String get aiToolContextGet => 'वर्तमान पृष्ठ पढ़ें';

  @override
  String get aiToolSourceList => 'मीडिया स्रोतों की सूची';

  @override
  String get aiToolSourceBrowse => 'ब्राउज़ फ़ोल्डर';

  @override
  String get aiToolLibraryQuery => 'चाहें किताबें';

  @override
  String get aiToolMediaGet => 'मीडिया विवरण देखें';

  @override
  String get aiToolNfoRead => 'NFO मेटाडेटा';

  @override
  String get aiToolSearchMedia => 'मीडिया की खोज';

  @override
  String get aiToolProgressQuery => 'आगे देखते हुए देखें';

  @override
  String get aiToolPlaybackGet => 'प्लेबैक की स्थिति देखें';

  @override
  String get aiToolPlaybackOpen => 'प्लेबैक खोलें';

  @override
  String get aiToolPlaybackPause => 'रोकें';

  @override
  String get aiToolPlaybackResume => 'प्लेबैक जारी रखें';

  @override
  String get aiToolPlaybackStop => 'प्लेबैक बंद करें';

  @override
  String get aiToolPlaybackSeek => 'प्लेबैक की स्थिति बदलें';

  @override
  String get aiToolPlaybackSetSpeed => 'गति सेट करें';

  @override
  String get aiToolPlaybackSetVolume => 'आवाज़ सेट करें';

  @override
  String get aiToolPlaybackSetSubtitle => 'सबटाइटल सेट करें';

  @override
  String get aiToolMediaProcessingCapabilities => 'Query मीडिया संसाधन संसाधन';

  @override
  String get aiToolMediaProbe => 'मीडिया विश्लेषण';

  @override
  String get aiToolMediaTranscode => 'कॉपीराइट / क्लिप';

  @override
  String get aiToolMediaExtractAudio => 'ऑडियो निकालना';

  @override
  String get aiToolMediaSnapshot => 'स्नैपशॉट';

  @override
  String get aiToolMediaSaveToSource => 'Back to Source को सहेजें';

  @override
  String get aiToolTaskGet => 'Query Processing के बारे में टिप्पणियाँ';

  @override
  String get aiToolTaskList => 'सूची संसाधन कार्य';

  @override
  String get aiToolTaskCancel => 'रद्द करने के लिए कार्य';

  @override
  String get aiToolTaskRetry => 'रिट्री प्रोसेसिंग कार्य';

  @override
  String get aiToolSpeechRecognitionStatus =>
      'Query Speech Recognition Status के बारे में टिप्पणियाँ';

  @override
  String get aiToolSubtitleGenerate => 'Subtitles को पहचानें';

  @override
  String get aiToolTranscriptGenerate => 'ट्रांसक्रिप्ट बनाएं';

  @override
  String get aiToolSubtitleTaskGet => 'Query Subtitle कार्य';

  @override
  String get aiToolSubtitleTaskCancel => 'Subtitle Tasks को रद्द करें';

  @override
  String get aiToolSubtitleSave => 'Subtitles को बचाएं';

  @override
  String get aiToolPluginStatus => 'प्लगइन की स्थिति देखें';

  @override
  String get aiToolMcpTavilyWebSearch => 'WEB खोज';

  @override
  String get aiToolWebFetch => 'WEB पृष्ठ पढ़ें';

  @override
  String get aiArgQuery => 'चाहे';

  @override
  String get aiArgUrl => 'URL';

  @override
  String get aiArgRange => 'अवधि';

  @override
  String get aiArgEnd => 'अंत';

  @override
  String get aiArgWholeMedia => 'पूरे मीडिया';

  @override
  String get aiArgTime => 'समय';

  @override
  String get aiArgPosition => 'स्थिति';

  @override
  String get aiArgPreset => 'पूर्वानुमान';

  @override
  String get aiArgLanguage => 'भाषाएं';

  @override
  String get aiArgFormat => 'प्रारूप';

  @override
  String get aiArgSpeed => 'गति';

  @override
  String get aiArgVolume => 'मात्रा';

  @override
  String get aiArgSwitch => 'स्विच';

  @override
  String get aiArgOff => 'बंद';

  @override
  String get aiArgWait => 'इंतज़ार';

  @override
  String get aiToolInput => 'इनपुट';

  @override
  String get aiToolOutput => 'आउटपुट';

  @override
  String get aiActivityThinking => 'सोचने';

  @override
  String get aiActivityAnswering => 'जवाब';

  @override
  String get aiActivityRunningDefault => 'दौड़ना';

  @override
  String get aiReasoningStreaming => 'सोचने...';

  @override
  String get aiReasoningDone => 'सोचते हैं';

  @override
  String get aiReasoningUnderSecond => 'एक सेकंड से भी कम समय के लिए सोचा';

  @override
  String get aiStillRunning => 'यह कार्य अभी भी पृष्ठभूमि में चल रहा है।';

  @override
  String get aiStatusQueued => 'कुर्सी';

  @override
  String get aiStatusPreparing => 'तैयारी';

  @override
  String get aiStatusRunning => 'दौड़ना';

  @override
  String get aiStatusCancelling => 'रद्द करना';

  @override
  String get aiStatusSucceeded => 'सफल';

  @override
  String get aiStatusFailed => 'असफलता';

  @override
  String get aiStatusCancelled => 'रद्द';

  @override
  String get aiStatusInterrupted => 'बाधित';

  @override
  String get aiStageExtracting => 'निकालें';

  @override
  String get aiStageUploading => 'अपलोड करें';

  @override
  String get aiStageQueued => 'कुर्सी';

  @override
  String get aiStageTranscribing => 'अनुवाद';

  @override
  String get aiStageFormatting => 'प्रारूपण';

  @override
  String aiArgWaitValue(String seconds) {
    return 'प्रतीक्षा ≤${seconds}s';
  }

  @override
  String aiStepPreparing(String name) {
    return '$name के बारे में जानकारी';
  }

  @override
  String aiStepRunning(String name) {
    return '$name के बारे में जानकारी';
  }

  @override
  String aiStepWaiting(String name) {
    return '$name के बारे में जानते हैं।';
  }

  @override
  String aiStepFailed(String name) {
    return '$name असफल';
  }

  @override
  String aiStepCancelled(String name) {
    return '$name को हटाया गया';
  }

  @override
  String aiShowAll(int count) {
    return 'सभी दिखाएं ($count वर्ण)';
  }

  @override
  String aiActivityPreparingTool(String name) {
    return 'पदों की संख्या: $name';
  }

  @override
  String aiActivityTool(String name) {
    return 'पदों की संख्या: $name';
  }

  @override
  String aiActivityConfirm(String name) {
    return 'आप के लिए इंतजार कर रहे हैं: $name';
  }

  @override
  String aiStepNumber(int step) {
    return 'चरण $step';
  }

  @override
  String aiReasoningSeconds(int seconds) {
    return '$seconds सेकंड के लिए सोचा';
  }

  @override
  String aiReasoningMinutes(int minutes) {
    return '$minutes मिनट तक विचार किया';
  }

  @override
  String get cloudJianguoyun => 'जियांगोइंग';

  @override
  String get cloud123 => '123 कोलकाता ड्राइव';

  @override
  String get cloudJianguoyunHelp =>
      'अपने खाते और एक तीसरे पक्ष के ऐप पासवर्ड का उपयोग करें. डिफ़ॉल्ट WebDAV फ़ोल्डर बदल सकते हैं.';

  @override
  String get cloud123Help =>
      'अपने 123 खाते में पहले WebDAV को सक्षम करें. सटीक URL और आधिकारिक कंसोल द्वारा प्रदान की गई मान्यताओं को दर्ज करें; उपलब्धता आपके योजना पर निर्भर करती है.';

  @override
  String get cloudPreset => 'WebDAV प्रीसेट';

  @override
  String get cloudCustom => 'WebDAV का उपयोग करें';

  @override
  String get catSummaryCloudDrive =>
      'अपने क्लाउड ड्राइव में फ़ाइलों को ब्राउज़ और प्ले करें।';

  @override
  String get cloudSignIn => 'ब्राउज़र के साथ साइन इन करें';

  @override
  String get cloudSignInHelp =>
      'केवल पढ़ने के लिए एक्सेस. नीचे दिए गए रूट फ़ोल्डर का चयन करें. OneDrive को पूरी तरह से बंद करने के लिए, अपने Microsoft खाते की अनुमतिओं में भी इस ऐप को हटाएं.';

  @override
  String get cloudNotConfigured =>
      'इस बिल्डिंग में क्लाउड लॉगिन उपलब्ध नहीं है. संपादक को OAuth अनुप्रयोग को कॉन्फ़िगर करना होगा.';

  @override
  String get cloudSignInFailed =>
      'क्लाउड में साइन इन नहीं हो सका। फिर कोशिश करें।';

  @override
  String get cloudCallbackInvalid =>
      'अनुमति कॉलबैक की पुष्टि नहीं की जा सकती है।';

  @override
  String get cloudBrowserDone =>
      'साइन-इन प्राप्त हो गया। आप यह पेज बंद करके OpenPlayX पर लौट सकते हैं।';

  @override
  String get cloudSignInTimedOut =>
      'साइन-इन का समय समाप्त हो गया। कृपया फिर से कोशिश करें।';

  @override
  String get cloudPortInUse =>
      'साइन-इन के लिए ज़रूरी पोर्ट किसी दूसरे प्रोग्राम में इस्तेमाल हो रहा है। उसे बंद करके फिर से कोशिश करें।';

  @override
  String get cloudRoot => 'चुने गए रॉड फ़ोल्डर';

  @override
  String get cloudRootHelp =>
      'एक फ़ोल्डर खोलें और इसे रूट के रूप में चुनें. केवल इस फ़ोल्डर के नीचे के फ़ाइलों को ब्राउज़ किया जाएगा और स्कैन किया जाएगा.';

  @override
  String get cloudReauthorize =>
      'अनुमति की समय-सीमा खत्म हो गई या उसे रद्द कर दिया गया। फिर से साइन इन करें।';

  @override
  String get cloudPersonalOnly =>
      'केवल व्यक्तिगत OneDrive खातों का समर्थन किया जाता है।';

  @override
  String get cloudDisconnect => 'डिस्कनेक्ट खाता';

  @override
  String get cloudDisconnectHelp =>
      'स्थानीय मान्यताओं को साफ करता है और क्लाउड अनुरोधों को रोकता है. इस एप्लिकेशन को अपने Microsoft या Dropbox खाते की अनुमतिओं में भी हटाएं ताकि प्लेटफार्म अनुदान रद्द हो सके.';

  @override
  String get plSwitchToLandscape => 'पेंटिंग में बदलें';

  @override
  String get plSwitchToPortrait => 'पोर्ट्रेट में बदलाव';

  @override
  String get followSystemOrientation => 'सिस्टम मार्गदर्शन का पालन करें';

  @override
  String get aiUsePlatform => 'डिफ़ॉल्ट प्लेटफॉर्म सेवा का उपयोग करें';

  @override
  String get aiUsePlatformHint =>
      'API का URL, मॉडल या कुंजी देने की ज़रूरत नहीं है।';

  @override
  String get aiPlatformService => 'प्लेटफॉर्म सेवा';

  @override
  String get aiPlatformPrivacy =>
      'बातचीत और टूल का संदर्भ OpenPlayX क्लाउड को भेजा जाता है। API कुंजी ज़रूरी नहीं है। प्लैटफ़ॉर्म के इस्तेमाल और अनुरोधों की सीमाएँ लागू होती हैं।';

  @override
  String get aiCustomService => 'अपने AI सेवा का उपयोग करें';

  @override
  String get aiCustomServiceHint =>
      'बातचीत और टूल का संदर्भ सीधे आपके सेट किए गए API एंडपॉइंट को भेजा जाता है। उपयोग का शुल्क या सीमा आपका प्रदाता तय करता है। localhost पर सीमा स्थानीय संसाधनों पर निर्भर है। आपकी API कुंजी इसी डिवाइस पर रहती है।';

  @override
  String get detailVideoFile => 'वीडियो फ़ाइल';

  @override
  String get detailNoCatalogInfo =>
      'इस फ़िल्म या शो की जानकारी अभी उपलब्ध नहीं है। वीडियो सीधे चलाया जा सकता है।';

  @override
  String get detailPlaybackProgress => 'प्लेबैक की प्रगति';

  @override
  String get detailFiles => 'वीडियो फ़ाइल';

  @override
  String get voiceSettings => 'आवाज का ट्रांसक्रिप्शन';

  @override
  String get voiceSettingsHint =>
      'रिकॉर्डिंग के बाद ऑडियो अपलोड किया जाता है. पाठ को संपादित करने से रोकें, या ट्रांसक्रिप्शन और भेजने के लिए भेजें.';

  @override
  String get voiceSettingsError =>
      'सेटिंग्स में ट्रांसक्रिप्शन पता, मॉडल और API कुंजी की जांच करें. कुंजी को सुरक्षित स्थानीय भंडारण में सहेजा जाना चाहिए.';

  @override
  String get voiceStart => 'वॉइस इनपुट शुरू करें';

  @override
  String get voiceStop => 'रोकें और ट्रांसक्रिप्ट करें';

  @override
  String get voiceSend => 'अनुवाद करें और भेजें';

  @override
  String get voiceRecording =>
      'रिकॉर्डिंग... ट्रांसक्रिप्ट करने के लिए रोकने पर क्लिक करें, या रद्द करने के लिए रद्द करें।';

  @override
  String get voiceTranscribing => 'अनुवाद ...';

  @override
  String get voicePreparing => 'माइक्रोफोन तैयार करने के लिए...';

  @override
  String get voiceUnsupported =>
      'इस प्लेटफॉर्म या डिवाइस पर आवाज रिकॉर्डिंग का समर्थन नहीं किया जाता है।';

  @override
  String get voiceRecorderMissing =>
      'वॉइस इनपुट के लिए parecord कमांड चाहिए। pulseaudio-utils पैकेज इंस्टॉल करके फिर से कोशिश करें।';

  @override
  String get voicePermission =>
      'माइक्रोफ़ोन की अनुमति नहीं मिली। सिस्टम सेटिंग में माइक्रोफ़ोन का ऐक्सेस दें और फिर कोशिश करें।';

  @override
  String get voiceEmpty => 'कोई टिप्पणी नहीं मिली. कृपया फिर से कोशिश करें.';

  @override
  String get voiceTooLarge =>
      'संदेश बहुत बड़ा है. कृपया एक छोटा संदेश दर्ज करें.';

  @override
  String get voiceRecordingError =>
      'ऑडियो रिकॉर्ड नहीं किया जा सकता. अपने माइक्रोफोन की जाँच करें और फिर से कोशिश करें.';

  @override
  String get voiceTranscriptionError =>
      'आवाज़ को टेक्स्ट में बदलना विफल रहा। नेटवर्क और ट्रांसक्रिप्शन की सेटिंग जाँचकर फिर कोशिश करें।';

  @override
  String get sourceCategoryMediaServer => 'मीडिया सर्वर';

  @override
  String get sourceCategoryCloud => 'क्लाउड स्टोरेज';

  @override
  String get sourceCategoryLocal => 'स्थानीय भंडारण';

  @override
  String get sourcePickerHelp =>
      'एक स्रोत और एक मीडिया फ़ोल्डर का चयन करें. स्कैन केवल फ़ाइलों को डाउनलोड किए बिना एक इंडेक्स बनाता है, और वीडियो होम पर दिखाई देते हैं जैसे वे पाए जाते हैं।';

  @override
  String get sourceChooseMediaFolder => 'मीडिया फ़ोल्डर चुनें';

  @override
  String get sourceAddFolderToLibrary => 'पुस्तकालय में फ़ोल्डर जोड़ें';

  @override
  String get sourceConnect => 'कनेक्ट';

  @override
  String get homeAddSourceHelp =>
      'एक मीडिया फ़ोल्डर जोड़ें और आपके वीडियो यहां दिखाई देंगे जैसे वे पाए जाते हैं।';

  @override
  String get addVideo => 'वीडियो जोड़ें';

  @override
  String get addAndShowHome => 'घर पर जोड़ें और दिखाएं';

  @override
  String get homeScanScope => 'वीडियो फ़ोल्डर या पुस्तकालय';

  @override
  String get homeScanScopeHelp =>
      'यहां और उप-बोर्ड में वीडियो होम पर दिखाई देते हैं. यदि निर्देशित किया गया है तो अगले शेयर, बक्से, या लाइब्रेरी चुनें.';

  @override
  String get homeSavedConnections => 'बचाया कनेक्शन';

  @override
  String get homeBindingFailed =>
      'कनेक्शन को सहेजा गया है, लेकिन वीडियो को होम में जोड़ा नहीं गया है. यहाँ फिर से क्लिक करें या वीडियो जोड़ने से सहेजा गया कनेक्शन का चयन करें.';

  @override
  String homeFindingVideos(int count) {
    return 'वीडियो खोजे जा रहे हैं · $count मिले';
  }

  @override
  String get homeScanInterrupted =>
      'स्कैन बंद कर दिया गया है. पहले से ही पाए गए वीडियो उपलब्ध हैं।';

  @override
  String get homeNoVideos => 'इस क्षेत्र में कोई वीडियो नहीं मिला।';

  @override
  String get homeAdjustScope => 'एक और फ़ोल्डर चुनें';

  @override
  String get remotePlatformTitle => 'प्लेटफॉर्म डिफ़ॉल्ट';

  @override
  String get remotePlatformHint =>
      'इस डिवाइस को प्रदान किए गए नेटवर्क रिले नोड्स और सेवाओं को लोड करने के लिए साइन इन करें।';

  @override
  String get remotePlatformLogin => 'संकेत में';

  @override
  String get remotePlatformGoogle => 'Google के साथ जारी रखें';

  @override
  String get remotePlatformApple => 'Apple के साथ जारी रखें';

  @override
  String get remotePlatformSocialEmailRequired =>
      'ईमेल पहुंच की अनुमति दें और फिर से कोशिश करें. Apple के साथ, या तो आपके ईमेल को साझा करना या छिपाना काम करता है.';

  @override
  String get remotePlatformSocialFailed =>
      'पंजीकरण पूरा नहीं हुआ. कृपया फिर से कोशिश करें.';

  @override
  String get remotePlatformSocialUnavailable =>
      'यह साइन-इन विधि अभी तक उपलब्ध नहीं है।';

  @override
  String get remotePlatformLogout => 'साइन आउट करें';

  @override
  String get remotePlatformRestore => 'डिफ़ॉल्ट प्लेटफॉर्म का उपयोग करें';

  @override
  String get remotePlatformActive => 'प्लेटफॉर्म का उपयोग करें';

  @override
  String get remoteCustomActive => 'Custom Configuration का उपयोग करें';

  @override
  String get remotePlatformEmail => 'ईमेल खाता';

  @override
  String get remotePlatformAutomatic =>
      'अपने कनेक्टर द्वारा स्वचालित रूप से चुना जाता है';

  @override
  String get remotePlatformNode => 'रिलीज नोड';

  @override
  String get remotePlatformEmpty =>
      'कोई रिले नोड तैयार नहीं हैं. एक व्यवस्थापक एक सक्षम करने के बाद नवीनीकरण।';

  @override
  String get remotePlatformNoServices =>
      'इस डिवाइस को अभी तक किसी भी सेवा तक पहुंच नहीं है।';

  @override
  String get remotePlatformExpired =>
      'नवीनतम प्लेटफॉर्म सेटिंग्स प्राप्त करने के लिए अद्यतन करें. अंतिम सेटिंग अभी भी उपयोग में हैं.';

  @override
  String remotePlatformRequestFailed(String code) {
    return 'प्लेटफार्म अनुरोध असफल: $code';
  }

  @override
  String get remotePlatformNodeUnavailable =>
      'अपने कनेक्टर को अपने रिले नोड की रिपोर्ट करने के लिए इंतजार करना';

  @override
  String get remoteNodeTest => 'नोड्स का परीक्षण';

  @override
  String get remoteNodeTestHint =>
      'इस डिवाइस के TCP/TLS रिले नोड्स के लिए कनेक्शन की जाँच करता है. घर सेवाओं को अलग से जाँच करें. ऐप का उपयोग नोड का उपयोग करता है जो आप कनेक्टर चुनते हैं.';

  @override
  String get remoteNodeUnreachable => 'असमर्थता';

  @override
  String remoteNodeLatency(int ms) {
    return '$ms एमएस';
  }

  @override
  String get remotePlatformNotLoaded =>
      'प्लेटफॉर्म सेटिंग्स को लोड नहीं किया जा सकता है. फिर से कोशिश करने के लिए नवीनीकरण करें.';

  @override
  String get remotePlatformRegister => 'प्लेटफॉर्म खाता रजिस्टर';

  @override
  String get remotePlatformRegisterHint =>
      'अपने ईमेल को दर्ज करें. हम पंजीकरण को पूरा करने के लिए एक 6 अंकों का कोड भेज देंगे.';

  @override
  String get remotePlatformSendRegistration => 'जांच कोड भेजें';

  @override
  String get remotePlatformRegistrationSent =>
      'यदि इस ईमेल को पंजीकृत किया जा सकता है, तो एक सत्यापन कोड भेजा गया है. अपने इनबॉक्स और स्पैम फ़ोल्डर की जाँच करें.';

  @override
  String remotePlatformCodeSentTo(String email) {
    return '$email को भेजे गए 6 अंक कोड दर्ज करें और एक पासवर्ड सेट करें. कोड 30 मिनट में समाप्त हो जाता है.';
  }

  @override
  String get remotePlatformCode => 'जांच कोड';

  @override
  String get remotePlatformNewPassword => 'पासवर्ड (कम से कम 12 वर्णों)';

  @override
  String get remotePlatformConfirmPassword => 'पासवर्ड की पुष्टि करें';

  @override
  String get remotePlatformCompleteRegistration => 'खाता बनाएं';

  @override
  String get remotePlatformResendCode => 'कोड भेजें';

  @override
  String remotePlatformResendCodeIn(int seconds) {
    return '${seconds}s में रिलीज करें';
  }

  @override
  String get remotePlatformChangeEmail => 'ईमेल बदलें';

  @override
  String get remotePlatformInvalidCode => 'जांच कोड गलत है।';

  @override
  String get remotePlatformCodeExpired =>
      'यह कोड समाप्त हो गया है या बहुत सारे गलत प्रयास किए गए हैं. एक नया कोड भेजें.';

  @override
  String get remotePlatformPasswordTooShort =>
      'पासवर्ड कम से कम 12 अक्षर होना चाहिए।';

  @override
  String get remotePlatformPasswordMismatch => 'पासवर्ड मेल नहीं करते हैं।';

  @override
  String get remotePlatformRegistered => 'अपने नए पासवर्ड के साथ साइन इन करें।';

  @override
  String get remotePlatformInvalidEmail => 'एक वैध ईमेल पते दर्ज करें।';

  @override
  String get remotePlatformRegistrationFailed =>
      'रजिस्ट्रेशन पूरा नहीं हो सका। फिर कोशिश करें।';

  @override
  String get remoteTabCloud => 'बादल';

  @override
  String get remoteTabLocal => 'घरेलू आयात';

  @override
  String get remoteModeActive => 'उपयोग में';

  @override
  String get remoteModeInactive => 'उपयोग में नहीं';

  @override
  String get remoteCloudInactiveHint =>
      'दूरस्थ पहुंच स्थानीय आयात का उपयोग कर रहा है. क्लाउड सेटिंग्स को स्विच करने के लिए सक्षम करें.';

  @override
  String get remoteLocalInactiveHint =>
      'रिमोट एक्सेस क्लाउड सेटिंग्स का उपयोग कर रहा है. स्थानीय आयात को स्विच करने के लिए सक्षम करें.';

  @override
  String get remoteLocalEmptyHint =>
      'रिले से आयात सेटिंग्स उन्हें तुरंत दूरस्थ पहुंच के लिए उपयोग करने के लिए।';

  @override
  String get remoteEnableCloud => 'Cloud Configuration को सक्षम करें';

  @override
  String get remoteEnableLocal => 'स्थानीय आयात की अनुमति दें';

  @override
  String get remoteEnableCloudConfirmTitle =>
      'क्लाउड कॉन्फ़िगरेशन में स्विच करें?';

  @override
  String get remoteEnableCloudConfirmMessage =>
      'स्थानीय सेटिंग्स इस डिवाइस पर रहते हैं. आप किसी भी समय वापस स्विच कर सकते हैं.';

  @override
  String get remoteEnableLocalConfirmTitle => 'घरेलू आयात के लिए स्विच?';

  @override
  String get remoteEnableLocalConfirmMessage =>
      'आपका क्लाउड खाता लॉग इन रहता है. आप किसी भी समय वापस स्विच कर सकते हैं.';

  @override
  String get remoteImportReplaceCloudTitle => 'आयात और इसके लिए स्विच?';

  @override
  String get remoteImportReplaceCloudMessage =>
      'रिमोट ऐक्सेस तुरंत इंपोर्ट की गई सेटिंग इस्तेमाल करने लगता है। वापस जाने के लिए क्लाउड टैब का इस्तेमाल करें।';

  @override
  String get remoteClearActiveMessage =>
      'इस डिवाइस से स्थानीय आयात और इसकी मान्यताओं को हटाता है. रिमोट एक्सेस क्लाउड कॉन्फ़िगरेशन पर स्विच करता है.';

  @override
  String get remoteSwitched => 'बदलेंगे';

  @override
  String get remoteSwitch => 'स्विच';

  @override
  String get tmdbCloudHint =>
      'OpenPlayX आपके लिए TMDB को एक API कुंजी के बिना देखता है. केवल शीर्षक, वर्ष, आईडी और भाषा भेजे जाते हैं।';

  @override
  String get tmdbLocalHint =>
      'अपने API कुंजी का उपयोग करके सीधे TMDB से कनेक्ट करें. कुंजी इस डिवाइस पर रहती है.';

  @override
  String get voiceCloudHint =>
      'ऑडियो को ट्रांसक्रिप्शन के लिए OpenPlayX के माध्यम से OpenAI को भेजा जाता है. No API कुंजी की आवश्यकता होती है.';

  @override
  String get voiceConnectionOk =>
      'अनुवाद सेवा परीक्षण ऑडियो को स्वीकार करती है।';

  @override
  String get voiceConnectionTimeout =>
      'कनेक्शन परीक्षण समय समाप्त हो गया है. अंत बिंदु और नेटवर्क की जाँच करें, फिर दोबारा प्रयास करें.';

  @override
  String get voiceConnectionTestHint =>
      'एक सेकंड की चुप्पी भेजता है. माइक्रोफोन का उपयोग नहीं करता है या परिवर्तनों को सहेजता है.';

  @override
  String get llmModelSettings => 'चैट मॉडल (LLM)';

  @override
  String get whisperModelSettings => 'चिल्लाते हैं मॉडल';

  @override
  String get assistantAdvancedSettings => 'उन्नत सेटिंग्स';

  @override
  String get settingsPlayer => 'प्लेयर';

  @override
  String get settingsSubtitles => 'सबटाइटल';

  @override
  String get connectorSources => 'कनेक्टर से';

  @override
  String get connectorSourceDiscovered =>
      'स्वचालित रूप से खोजा गया है. एक फ़ोल्डर का चयन करने के लिए साइन इन करें.';

  @override
  String get connectorSourceLogin => 'साइन इन करें और कनेक्ट करें';

  @override
  String get connectorSourceSetup => 'कनेक्ट सेवा';

  @override
  String get connectorSourceManaged =>
      'सेवा सेटिंग्स को Connector द्वारा प्रबंधित किया जाता है. लॉगिन और फ़ोल्डर इस डिवाइस पर रहते हैं.';

  @override
  String get connectorSourceHide => 'इस डिवाइस पर छिपाएं';

  @override
  String get connectorSourceHideHelp =>
      'यह इस सूची से स्रोत को छिपाता है. लॉगिन और फ़ोल्डर बनाए रखे जाते हैं, और मौजूदा होम सामग्री उपलब्ध रहती है. इसे उपयोग करना बंद करने के लिए कनेक्शन को अक्षम करें.';

  @override
  String get connectorSourcesHidden => 'छिपे हुए स्रोत';

  @override
  String get connectorSourceRestore => 'पुनर्वास';

  @override
  String get connectorSourceNoneHidden => 'कोई छिपे हुए स्रोत नहीं';

  @override
  String get connectorSourceDisabled => 'सेवा विकलांग';

  @override
  String get connectorSourceRemoved => 'सेवा निकाली';

  @override
  String get connectorSourceSync => 'Sync स्रोत';

  @override
  String get connectorSourceSyncFailed =>
      'आपकी अंतिम सफल स्रोत सूची बनाए रखा गया है।';

  @override
  String get connectorSourceConnectionSettings => 'कनेक्शन सेटिंग्स';

  @override
  String get connectorSourceLoginHelp =>
      'मीडिया सर्वर खाते का उपयोग करें. दोनों क्षेत्रों को समर्थनित होने पर मेहमान पहुंच के लिए खाली छोड़ दें.';

  @override
  String get connectorSourceRemoteOnlyHelp =>
      'SMB LAN स्विच करने के लिए एक समर्थित सुरक्षित स्थानीय परिवहन की आवश्यकता होती है।';

  @override
  String get connectorSourcePending => 'अभी तक नहीं जुड़ा';

  @override
  String get connectorSourceLan => 'LAN कनेक्शन';

  @override
  String get connectorSourceRemote => 'दूरस्थ कनेक्शन';

  @override
  String get connectorSourceLoginDiscover =>
      'स्रोतों को खोजने के लिए साइन इन करें';

  @override
  String get connectorSourceDetails => 'सेवा विवरण';

  @override
  String get connectorSourceAccount => 'आवश्यक खाते की जांच';

  @override
  String get connectorSourceProtocolChanged =>
      'सेवा प्रकार बदल गया. कनेक्शन को फिर से सेट करें.';

  @override
  String get connectorSourceNotReady =>
      'कनेक्टर ने अभी तक एक रास्ता नहीं बताया है।';

  @override
  String get connectorSourceClearLocal => 'स्पष्ट डिवाइस कॉन्फ़िगरेशन';

  @override
  String get connectorSourceClearLocalHelp =>
      'इस डिवाइस के साइन-इन और फ़ोल्डर को साफ़ करें, और स्रोत को छिपाएं. कनेक्टर अभी भी सेवा को साझा करता है. इसे फिर से सेट करने के लिए स्रोत को पुनर्स्थापित करें.';

  @override
  String get asrPlatform => 'Cloud Recognition के साथ';

  @override
  String get asrPlatformHint =>
      'कोई सेटिंग की आवश्यकता नहीं है. ऑडियो को क्लाउड में अपलोड किया जाता है।';

  @override
  String get asrLocal => 'डिवाइस मॉडल';

  @override
  String get asrLocalHint =>
      'पहले एक मॉडल डाउनलोड करें. ऑडियो इस डिवाइस पर रहता है.';

  @override
  String get asrCustom => 'कच्चे माल API';

  @override
  String get asrCustomHint =>
      'अपने स्वयं के भाषण पहचान सेवा को एक OpenAI-सक्षम API का उपयोग करके कनेक्ट करें।';

  @override
  String get asrProtocol => 'API प्रोटोकॉल';

  @override
  String get asrGenerateWhole => 'पूर्ण उपनाम बनाएं';

  @override
  String asrChunkProgress(String done, String total) {
    return '$done से $total सेगमेंट किए गए हैं. फिर से जारी रखने के लिए।';
  }

  @override
  String get asrBusyRetry =>
      'सेवा व्यस्त है. वापस लेने के लिए जहां यह रुक गया है।';

  @override
  String get asrPlatformUnavailable =>
      'ऑनलाइन मान्यता सीमा तक पहुंच गई है. बाद में फिर से शुरू करें या सेवाओं को स्विच करें.';

  @override
  String get plPictureInPicture => 'चित्र में चित्र';

  @override
  String get plExitPictureInPicture => 'फोटो में बाहर निकलने की तस्वीर';

  @override
  String get plPictureInPictureFailed =>
      'तस्वीर में नहीं शुरू कर सकते हैं. फिर से कोशिश करें.';

  @override
  String get alignTitle => 'Subtitle Alignment के बारे में';

  @override
  String get alignAuto => 'संदर्भ संरेखण';

  @override
  String get alignManual => 'मैन्युअल ऑफसेट';

  @override
  String get alignHistory => 'Alignment का इतिहास';

  @override
  String get alignIntro =>
      'एक SRT का चयन करें जो पहले से ही इस वीडियो के साथ मेल खाता है और एक ही संवाद भाषा का उपयोग करता है।';

  @override
  String get alignSource => 'वर्तमान उपनाम';

  @override
  String get alignReference => 'संदर्भ चुनें SRT';

  @override
  String get alignStart => 'शुरुआत करें Alignment';

  @override
  String get alignReading => 'Subtitle Files को पढ़ने के लिए...';

  @override
  String get alignMatching => 'बातचीत के साथ जुड़ना और समय की जाँच करना ...';

  @override
  String get alignResult => 'Preview के लिए तैयार है';

  @override
  String get alignReview => 'एक चेक की जरूरत';

  @override
  String get alignReviewHelp =>
      'संदर्भ संस्करण और भाषा की जांच करें, या देरी को मैन्युअल रूप से समायोजित करें।';

  @override
  String get alignApply => 'Aligned Copy का उपयोग करें';

  @override
  String get alignPreview => 'प्रीमियर में खिलाड़ी';

  @override
  String get alignOriginal => 'मूल में लौटें';

  @override
  String get alignApplied => 'एप्लिकेशन Subtitle Applied';

  @override
  String get alignPreviewing => 'Aligned Subtitle के बारे में टिप्पणियाँ';

  @override
  String get alignRetained => 'आप मूल उपनामों पर वापस जा सकते हैं।';

  @override
  String get alignCoverage => 'पारिवारिक संवाद';

  @override
  String get alignError => 'एंटर P95';

  @override
  String get alignScale => 'टाइमलाइन स्केल';

  @override
  String get alignOffset => 'टाइमलाइन का ऑफ़सेट';

  @override
  String get alignInvalid => 'असमानता के बाद असमानता के बाद असमानता';

  @override
  String get alignEvidence =>
      'मीट्रिक संदर्भ के साथ सहमत है, सही होने की संभावना नहीं है. केवल स्थिर और रैखिक सुधारों का समर्थन किया जाता है।';

  @override
  String get alignChooseFiles =>
      'सबसे पहले एक स्थानीय SRT उपनाम और एक अलग संदर्भ SRT का चयन करें।';

  @override
  String get alignInsufficient =>
      'बहुत कम अलग लाइनों के साथ मेल खाते हैं. एक ही भाषा और संस्करण में एक संदर्भ की कोशिश करें.';

  @override
  String get alignReadFailed =>
      'इन उपनामों को पढ़ने या संसाधित करने में सक्षम नहीं हो सकता है. वैध UTF-8 SRT फ़ाइलें 4 MB और 12,000 संकेतों तक का उपयोग करें.';

  @override
  String get alignApplyFailed =>
      'Subtitles नहीं बदल सकते. Check the selected track and retry. चयनित ट्रैक की जाँच करें और रिट्री करें.';

  @override
  String get alignSourceChanged =>
      'चुने गए उपनाम बदल गए. इसे पुनर्स्थापित करें या फिर से समायोजन चलाएं.';

  @override
  String get alignDelayHelp =>
      'सकारात्मक मूल्यों बाद में शीर्षक दिखाते हैं. नकारात्मक मूल्यों उन्हें पहले दिखाते हैं. फ़ाइल बदल नहीं रही है.';

  @override
  String get alignHistoryEmpty =>
      'इस प्लेबैक सत्र में कोई समायोजन लागू नहीं किया गया है।';

  @override
  String get alignHistorySession =>
      'इतिहास इस प्लेबैक सत्र के लिए है. उत्पन्न प्रतियां एप्लिकेशन स्टोरेज में संग्रहीत हैं।';

  @override
  String get alignCollapse => 'गिरो और देखना जारी रखें';

  @override
  String get alignPreviewAnchor => 'एक टाइम चेक करने के लिए कूदें';

  @override
  String get alignReset => 'देरी से रिलीज';

  @override
  String get alignReferenceSaved => 'Speech-recognition Subtitle का उपयोग करें';

  @override
  String get alignTvNoReference =>
      'अभी कोई संदर्भ सबटाइटल नहीं है। पहले ऑनलाइन सबटाइटल से मेल खाता SRT लें, या मैन्युअल ऑफ़सेट का उपयोग करें।';

  @override
  String get alignNoSource =>
      'तालमेल के लिए बाहरी या सेव किया गया SRT सबटाइटल चुनें। यहाँ वीडियो में शामिल या इमेज वाले सबटाइटल उपलब्ध नहीं हैं।';

  @override
  String get webPlaybackTitle => 'वेब प्लेबैक';

  @override
  String get webPlaybackDescription =>
      'उसी स्थानीय नेटवर्क पर ब्राउज़र में साझा मीडिया देखें।';

  @override
  String get webPlaybackEnabled => 'वेब प्लेबैक चालू करें';

  @override
  String get webPlaybackInterface => 'नेटवर्क इंटरफ़ेस';

  @override
  String get webPlaybackNoNetwork =>
      'स्थानीय IPv4 पता नहीं मिला। स्थानीय नेटवर्क से जुड़ें और फिर कोशिश करें।';

  @override
  String get webPlaybackAddress => 'ब्राउज़र का पता';

  @override
  String get webPlaybackPreview => 'ब्राउज़र खोलें';

  @override
  String get webPlaybackPairing => 'डिवाइस जोड़ें';

  @override
  String get webPlaybackCode => 'पेयरिंग कोड';

  @override
  String get webPlaybackCodeHelp =>
      'ऊपर दिया गया पता दूसरे डिवाइस पर खोलें और यह कोड डालें। कोड 5 मिनट तक मान्य है।';

  @override
  String get webPlaybackRefreshCode => 'नया पेयरिंग कोड';

  @override
  String get webPlaybackExpired =>
      'कोड की समय-सीमा खत्म हो गई। नया पेयरिंग कोड लें।';

  @override
  String get webPlaybackShare => 'साझा फ़ोल्डर';

  @override
  String get webPlaybackShareHelp =>
      'सिर्फ़ चुने गए और चालू फ़ोल्डर साझा होते हैं। शेयरिंग बंद करने पर प्लेबैक रुक जाता है।';

  @override
  String get webPlaybackNoScopes =>
      'शेयर करने से पहले लाइब्रेरी में फ़ोल्डर जोड़ें और उसे स्कैन करें।';

  @override
  String get webPlaybackSessions => 'अभी देख रहे हैं';

  @override
  String get webPlaybackNoSessions => 'अभी कोई डिवाइस वीडियो नहीं देख रहा है।';

  @override
  String get webPlaybackEndSession => 'रिमोट प्लेबैक बंद करें';

  @override
  String get webPlaybackDirect => 'सीधा प्लेबैक · मूल गुणवत्ता';

  @override
  String get webPlaybackKeepOpen =>
      'ऐप खुला रखें। उपलब्ध फ़ॉर्मैट ब्राउज़र के हिसाब से बदलते हैं।';

  @override
  String get webPlaybackHttpNotice =>
      'इसे भरोसेमंद स्थानीय नेटवर्क पर इस्तेमाल करें। HTTP ट्रैफ़िक एन्क्रिप्ट नहीं होता। सेवा बंद करने पर सभी डिवाइस डिस्कनेक्ट हो जाते हैं।';

  @override
  String get webPlaybackFailed =>
      'वेब प्लेबैक अपडेट नहीं हो सका। नेटवर्क जाँचें और ध्यान दें कि पोर्ट 8090 खाली हो।';

  @override
  String get webPlaybackCopied => 'पता कॉपी किया गया';

  @override
  String get webPlaybackStopped => 'सेवा बंद है';

  @override
  String get tvViewDetails => 'विवरण देखें';

  @override
  String get tvSeekHint =>
      'बाएं / दाएं पूर्वावलोकन · खोजने के लिए पुष्टि करें · रद्द करने के लिए वापस';

  @override
  String get tvPreciseHint => 'सटीक चुनने के लिए ऊपर';

  @override
  String get syncTitle => 'साझा स्पेस';

  @override
  String get syncDescription =>
      'प्राथमिकताओं को साझा करें, संसाधन पहचानें और इतिहास देखें. डिवाइस मान्यताओं और अनुमतिएं स्थानीय रहें।';

  @override
  String get syncEnable => 'स्पेस सिंक्रनाइज़र को सक्षम करें';

  @override
  String get syncDisable => 'सिंक्रनाइज़ करें';

  @override
  String get syncNow => 'अभी सिंक करें';

  @override
  String get syncEnabled => 'स्पेस सिंक्रनाइज़र सक्षम';

  @override
  String get syncDisabled => 'स्पेस सिंक्रनाइज़ बंद';

  @override
  String get syncCoverageTitle => 'क्या सिंक्रनाइज़';

  @override
  String get syncCoverageEntry => 'क्या सिंक्रनाइज़';

  @override
  String get syncCoverageEntryHint =>
      'स्रोत प्रकार के अनुसार देखें कि क्या कनेक्शन, पासवर्ड, मीडिया कैटलॉग और दृश्य इतिहास सिंक्रनाइज़ किया जाता है।';

  @override
  String get syncCoverageIntro =>
      'एक बार सिंक्रनाइज़ करना शुरू होता है, स्पेस इस डिवाइस के मीडिया स्रोतों का प्रबंधन करता है, जैसा कि नीचे दिखाया गया है।';

  @override
  String get syncCoverageSource => 'स्रोत';

  @override
  String get syncCoverageConnection => 'कनेक्शन';

  @override
  String get syncCoverageSecret => 'पासवर्ड';

  @override
  String get syncCoverageLibrary => 'मीडिया और इतिहास';

  @override
  String get syncCoverageNetwork => 'SMB, WebDAV, FTP, SFTP, S3';

  @override
  String get syncCoverageMediaServers => 'Jellyfin, Emby, Plex के साथ';

  @override
  String get syncCoverageCloudDrives => 'OneDrive, Dropbox, Google ड्राइव';

  @override
  String get syncCoverageLocal => 'स्थानीय फ़ोल्डर, DLNA';

  @override
  String get syncCoverageAuto => 'शामिल करें';

  @override
  String get syncCoverageEncrypted => 'एन्क्रिप्शन';

  @override
  String get syncCoverageSynced => 'संतान';

  @override
  String get syncCoverageAccountFolder => 'खाता & फ़ोल्डर';

  @override
  String get syncCoverageSignInEach => 'हर एक पर हस्ताक्षर';

  @override
  String get syncCoverageStaysLocal => 'इस उपकरण';

  @override
  String get syncCoverageNotSynced => 'नहीं';

  @override
  String get syncCoverageNoteSecrets =>
      'पासवर्ड और मीडिया सर्वर टोकन अंतरिक्ष कुंजी के साथ एन्क्रिप्ट किए गए हैं; सर्वर उन्हें कभी नहीं देखता है. क्लाउड ड्राइव साइन-इन रोटेशन करते हैं, इसलिए प्रत्येक डिवाइस एक ही खाते में साइन-इन करता है।';

  @override
  String get syncCoverageNoteWebdav =>
      'WebDAV में Jianguoyun और 123 Cloud Drive शामिल हैं।';

  @override
  String get syncCoverageNoteHistory =>
      'मौजूदा स्थानीय घड़ी इतिहास स्वचालित रूप से आयात नहीं किया जाता है।';

  @override
  String get syncCoverageNoteJoin =>
      'एक मौजूदा स्थान में शामिल होने पर, इस डिवाइस के मौजूदा स्रोत इसके बाहर रहते हैं और यदि आप छोड़ते हैं तो वापस आते हैं।';

  @override
  String get syncCoverageNoteDelete =>
      'एक डिवाइस पर सिंक्रनाइज़ किए गए कनेक्शन को हटाना केवल उस डिवाइस से हटाता है।';

  @override
  String get syncCoverageAccept => 'सहमत और जारी रखें';

  @override
  String syncCatalogProgress(int done, int total) {
    return 'अपलोड मीडिया कैटलॉग: $done / $total';
  }

  @override
  String syncFailure(String code) {
    return 'सिंक्रनाइज़ करना समाप्त नहीं किया जा सका ($code). कैश किए गए डेटा को बनाए रखा जाता है।';
  }

  @override
  String get syncMemberPaused =>
      'स्पेस की योजना समाप्त हो गई है या बदली है, इसलिए आपके लिए सिंक्रनाइज़ बंद हो गया है. स्पेस व्यवस्थापक से संपर्क करें.';

  @override
  String get syncSources => 'साझा स्रोत';

  @override
  String get syncResources => 'संसाधन और इतिहास देखें';

  @override
  String get syncHistory => 'इतिहास देखें';

  @override
  String get syncHistoryNotSynced =>
      'यह मीडिया अभी तक सिंक्रनाइज़ नहीं किया गया है. सेटिंग्स में इसकी स्रोत और सिंक्रनाइज़ स्थिति की जाँच करें.';

  @override
  String get syncHistoryEmpty => 'अब तक इतिहास नहीं देखे।';

  @override
  String get syncRestore => 'इस बिंदु को पुनर्स्थापित करें';

  @override
  String get syncRestoreConfirm =>
      'वर्तमान बिंदु को इतिहास में सहेजें और चयनित बिंदु पर एक नया सत्र शुरू करें?';

  @override
  String get syncConflict => 'एक और डिवाइस ने इस डेटा को बदल दिया';

  @override
  String get syncConflictDescription =>
      'आपके प्रस्ताव को बनाए रखा जाता है. किस बदलाव को बनाए रखने के लिए चुनने से पहले नवीनतम स्थिति की समीक्षा करें.';

  @override
  String get syncKeepMine => 'मेरा बदलाव रखें';

  @override
  String get syncKeepCloud => 'Cloud State का उपयोग करें';

  @override
  String get syncCandidates => 'Offline उम्मीदवारों का पुनरावृत्ति';

  @override
  String get syncEmpty => 'अभी तक कोई साझा रिकॉर्ड नहीं है।';

  @override
  String get syncOnlyEpisode => 'Subtitle choice: केवल इस संसाधन';

  @override
  String get syncWholeSeries => 'Subtitle Choice: पूरी श्रृंखला';

  @override
  String get syncReplace => 'सामग्री की पुष्टि बदलें';

  @override
  String get syncReplaceConfirm =>
      'इस सामग्री के लिए एक नया संसाधन पहचान पंजीकृत करें? इसकी पुरानी घड़ी इतिहास मूल संसाधन के साथ रहेगा।';

  @override
  String get syncLegacyDatabase =>
      'इस पुराने पुस्तकालय को स्पष्ट प्रवास की आवश्यकता होती है. इसके डेटा को संरक्षित किया गया है; इसे परिवर्तित करने से पहले बैकअप किया गया है.';

  @override
  String get syncPublicTemplate => 'साझा स्रोत टेम्पलेट और स्कैन नियम';

  @override
  String get syncScanRoots => 'Relative Scan Roots (एक प्रति लाइन)';

  @override
  String get syncScanExclusions => 'रिश्तेदार अपवाद (एक प्रति पंक्ति)';

  @override
  String get syncMediaOverrides => 'साझा कला कार्य और मेटाडेटा';

  @override
  String get syncHidden => 'इस खाते में छिपाएं';

  @override
  String get syncTitleOverride => 'शीर्षक दिखाएं';

  @override
  String get syncOverviewOverride => 'विवरण';

  @override
  String get syncArtworkKey => 'TMDB पोस्टर का पथ (वैकल्पिक)';

  @override
  String get syncDiscardCandidate => 'Cloud Point रखें और इतिहास बनाए रखें';

  @override
  String get syncStateWatched => 'मार्क ने देखा';

  @override
  String get syncStateUnwatched => 'मार्क अनदेखा';

  @override
  String get syncStateClear => 'स्पष्ट वर्तमान प्रगति';

  @override
  String get syncDevice => 'उपकरण';

  @override
  String get syncEvent => 'घटनाएं';

  @override
  String get syncCurrent => 'वर्तमान संदर्भ बिंदु';

  @override
  String get syncRuleSaveFailed =>
      'साझा उपनाम नियम को सहेजा नहीं गया था; यह प्लेबैक चयन स्थानीय रहता है।';

  @override
  String get syncRevoke => 'Sync Access को रद्द करें';

  @override
  String get syncRevokeConfirm =>
      'इस डिवाइस के लिए सिंक्रनाइज़ एक्सेस रद्द करें? इसके कैश किए गए डेटा स्थानीय रहते हैं. खाता साइन-इन और रिले एक्सेस स्वतंत्र हैं.';

  @override
  String get syncReactivate =>
      'इस डिवाइस को पुनर्स्थापित करने के लिए फिर से साइन इन करें';

  @override
  String get syncDevices => 'Sync उपकरण';

  @override
  String get syncThisDevice => 'इस उपकरण';

  @override
  String get syncSpaceTitle => 'साझा अंतरिक्ष';

  @override
  String get syncSpaceDescription =>
      'अपने मीडिया को साझा करें और विभिन्न डिवाइसों पर इतिहास देखें।';

  @override
  String get syncSpaceCreating => 'अपने अंतरिक्ष का निर्माण...';

  @override
  String get syncSpacePreparingDevice =>
      'इस डिवाइस को सिंक्रनाइज़ और रिमोट एक्सेस के लिए तैयार करना ...';

  @override
  String get syncSpaceCreate => 'एक साझा अंतरिक्ष बनाएं';

  @override
  String get syncSpaceJoin => 'एक नए डिवाइस से जुड़ें';

  @override
  String get syncSpaceCreateHint =>
      'कोई ईमेल की आवश्यकता नहीं है. आप एक अंतरिक्ष पासवर्ड सेट कर सकते हैं. यह डिवाइस एक व्यवस्थापक बन जाता है, और इसके स्रोत और देखने के इतिहास नए स्थान में चले जाते हैं.';

  @override
  String get syncSpaceJoinHint =>
      'एक उपकरण पर पहले से ही अंतरिक्ष में, कोड QR स्कैन करें या जोड़ने के लिए कोड दर्ज करें. इस उपकरण के स्रोत और इतिहास निजी रहते हैं और वापस लौटते हैं यदि आप छोड़ते हैं.';

  @override
  String get syncSpaceRecover => 'अंतरिक्ष को पुनर्जीवित करें';

  @override
  String get syncSpaceEmailRegisterAction => 'पंजीकरण';

  @override
  String get syncSpaceEmailLoginAction => 'संकेत में';

  @override
  String get syncSpaceRecoverAction => 'पुनर्जीवित करें';

  @override
  String get syncSpaceJoinAction => 'शामिल करें';

  @override
  String get syncSpaceCreateAction => 'बनाएं';

  @override
  String get syncSpaceEmailRegisterHint =>
      'एक कोड के साथ पंजीकरण अपने ईमेल पर भेजा गया है, फिर साइन इन करें।';

  @override
  String get syncSpaceEmailRegister => 'एक ईमेल खाता बनाएं';

  @override
  String get syncSpaceEmailLoginHint =>
      'उन लोगों के लिए जो पहले से ही एक ईमेल खाता है।';

  @override
  String get syncSpaceEmailLogin => 'ईमेल के साथ साइन इन करें';

  @override
  String get syncSpaceEmailFooter =>
      'आप एक अंतरिक्ष पासवर्ड सेट कर सकते हैं ताकि आप नए डिवाइस पर सहेजे गए सेवा पासवर्ड को लॉक कर सकें।';

  @override
  String get syncSpaceEmailSection => 'ईमेल खाता';

  @override
  String get syncSpaceRecoverHint =>
      'अगर आपने ईमेल जोड़ा था, तो उससे साइन इन करें। वरना स्पेस का ID और पासवर्ड डालें। स्पेस ID उसकी सेटिंग में मिलेगा।';

  @override
  String get syncSpaceJoinByDevice => 'किसी अन्य डिवाइस से जुड़ें';

  @override
  String get syncSpaceJoinExisting => 'एक मौजूदा अंतरिक्ष में शामिल हों';

  @override
  String get syncSpaceRecommended => 'बिना ईमेल के';

  @override
  String get syncSpaceRecoveryKey => 'पुनर्प्राप्ति कुंजी';

  @override
  String get syncSpaceRecoveryWarning =>
      'इस कुंजी को सुरक्षित जगह पर रखें. यह आपके साझा स्थान तक पहुंच प्रदान कर सकता है. यदि हर डिवाइस और यह कुंजी खो जाती है, तो अंतरिक्ष को पुनर्प्राप्त नहीं किया जा सकता है.';

  @override
  String get syncSpaceNoKey =>
      'इस डिवाइस में कोई सहेजा गया पुनर्प्राप्ति कुंजी नहीं है. आप एक प्रतिस्थापन कुंजी बना सकते हैं.';

  @override
  String get syncSpaceCopyKey => 'कुंजी को कॉपी';

  @override
  String get syncSpaceSavedKey => 'मैंने कुंजी बचाई';

  @override
  String get syncSpaceRotateKey => 'पुनर्प्राप्ति कुंजी को बदलना';

  @override
  String get syncSpaceRotateWarning =>
      'पिछला पुनर्प्राप्ति कुंजी काम करना बंद कर देगा. जुड़े डिवाइस कनेक्ट रहेंगे. प्रतिस्थापन कुंजी को सहेजें.';

  @override
  String get syncSpaceWaiting =>
      'एक व्यवस्थापक से Share & Sync → एक मौजूदा डिवाइस पर एक डिवाइस जोड़ने के लिए पूछें और इस कोड को स्कैन या दर्ज करें।';

  @override
  String get syncSpaceExpires =>
      '5 मिनट के लिए वैध. मौजूदा डिवाइस द्वारा अनुमोदित होने तक कोई डेटा साझा नहीं किया जाता है.';

  @override
  String syncSpaceSafetyCode(String code) {
    return 'सुरक्षा कोड $code';
  }

  @override
  String get syncSpaceKeyWaiting =>
      'जिस डिवाइस पर पासवर्ड पहले से सिंक होते हैं, उस पर शेयरिंग और सिंक → डिवाइस प्रबंधन → डिवाइस जोड़ें खोलें। यह QR कोड स्कैन करें और अनुमति दें।';

  @override
  String get syncSpaceKeyMissing =>
      'पासवर्ड अभी तक इस डिवाइस पर सिंक्रनाइज़ नहीं किए गए हैं';

  @override
  String get syncSpaceKeyMissingDescription =>
      'इस डिवाइस को अपने अंतरिक्ष पासवर्ड के साथ लॉक करें।';

  @override
  String get syncSpaceGetKey => 'एक और डिवाइस से बाहर निकलें';

  @override
  String get syncSpaceApprove => 'एक उपकरण जोड़ें';

  @override
  String get syncSpaceVerify =>
      'डिवाइस का नाम और जोड़ने के कोड की जाँच करें. अनुमोदन इस डिवाइस को साझा लाइब्रेरी और रिमोट मीडिया सेवाओं तक पहुंच देता है.';

  @override
  String get syncSpaceReject => 'अस्वीकार';

  @override
  String get syncSpaceCode => 'कोड पैकिंग';

  @override
  String get syncSpaceScan => 'नई डिवाइस कोड QR स्कैन करें';

  @override
  String get syncSpaceCameraFallback =>
      'कैमरा उपलब्ध नहीं है या पहुंच अस्वीकृत है. वापस जाएं और जोड़ने कोड दर्ज करें.';

  @override
  String get syncSpaceRequestFailed =>
      'अपने कनेक्शन और कुंजी या कोड की जाँच करें. यदि जोड़ना समाप्त हो गया है या अस्वीकार किया गया था, तो एक नया कोड प्राप्त करें.';

  @override
  String get syncSpaceRetry => 'एक नया कोड प्राप्त करें';

  @override
  String get syncSpaceLeave => 'इस अंतरिक्ष को अलग करें';

  @override
  String get syncSpaceLeaveWarning =>
      'फिर से जुड़ने के लिए, अपने लिंक किए गए ईमेल के साथ लॉग इन करें या स्पेस ID और स्पेस पासवर्ड का उपयोग करें. डिस्कनेक्ट करने से इस डिवाइस पर सिंक्रनाइज़ और रिमोट एक्सेस समाप्त हो जाता है. यह स्पेस के स्रोतों को हटाता है, इतिहास देखता है, और यहां सेटिंग्स और आपके पिछले स्थानीय सामग्री को पुनर्स्थापित करता है.';

  @override
  String get syncSpaceLinkAccount => 'एक ईमेल खाता लिंक';

  @override
  String get syncSpaceAccountLinked => 'ईमेल खाता लिंक';

  @override
  String get syncSpaceAccountDescription =>
      'इसके साथ इस स्थान तक पहुंचने के लिए एक ईमेल को लिंक करें।';

  @override
  String get syncSpaceAccountConflict =>
      'यह खाता या स्थान पहले से ही जुड़ा हुआ है. मौजूदा स्थान का उपयोग करें; विभिन्न स्थानों से डेटा स्वचालित रूप से एकीकृत नहीं किया जाता है.';

  @override
  String get remoteSpaceHint =>
      'रिमोट एक्सेस आपके स्थान द्वारा प्रदान किया जाता है. डिवाइस और एक्सेस को अंतरिक्ष सेटिंग्स में प्रबंधित करें.';

  @override
  String get remoteSpaceJoinHint =>
      'सेटिंग्स में एक स्पेस में शामिल हों ताकि आप अपने रिमोट मीडिया सेवाओं तक स्वचालित रूप से पहुंच सकें।';

  @override
  String get userFeedback => 'उपयोगकर्ता Feedback';

  @override
  String get userFeedbackPlaceholder =>
      'क्या हुआ? आप क्या उम्मीद कर रहे थे? कृपया पासवर्ड या अन्य संवेदनशील जानकारी से बचें।';

  @override
  String get userFeedbackName => 'नाम (वैकल्पिक)';

  @override
  String get userFeedbackEmail => 'ईमेल (वैकल्पिक)';

  @override
  String get userFeedbackSubmit => 'Feedback भेजें';

  @override
  String get userFeedbackSuccess => 'आपके Feedback के लिए धन्यवाद!';

  @override
  String get userFeedbackError =>
      'Feedback नहीं भेजा जा सकता. कृपया फिर से कोशिश करें.';

  @override
  String get userFeedbackRequired => 'कृपया एक विवरण दर्ज करें।';

  @override
  String get userFeedbackRequiredLabel => ' (अनुच्छेदों की आवश्यकता)';

  @override
  String get userFeedbackUnavailable =>
      'वर्तमान में कोई प्रतिक्रिया उपलब्ध नहीं है. कृपया बाद में फिर से कोशिश करें.';

  @override
  String get userFeedbackMessage => 'विवरण';

  @override
  String get updateCheck => 'अपडेट के लिए जाँच करें';

  @override
  String get updateChecking => 'जांच...';

  @override
  String updateAvailable(String version) {
    return 'एक नया संस्करण $version उपलब्ध है';
  }

  @override
  String get updateViewRelease => 'Update देखें';

  @override
  String get updateLater => 'बाद में';

  @override
  String get updateIgnore => 'इस संस्करण को अनदेखा करें';

  @override
  String get updateCurrent =>
      'आप सबसे नवीनतम उपलब्ध संस्करण का उपयोग कर रहे हैं।';

  @override
  String get updateRequiredTitle => 'अपडेट ज़रूरी है';

  @override
  String get updateRequiredSync =>
      'स्पेस सिंक फिर से शुरू करने के लिए OpenPlayX अपडेट करें।';

  @override
  String get updateAppleTvInstructions =>
      'Apple TV पर App Store खोलें, OpenPlayX खोजें और अपडेट चुनें।';

  @override
  String get updateCheckFailed =>
      'अद्यतनों की जांच नहीं कर पाई. कृपया फिर से कोशिश करें.';

  @override
  String get updateOpenFailed => 'अपडेट पृष्ठ नहीं खोला जा सकता।';

  @override
  String get connectorBindTitle => 'एक कनेक्टर को कनेक्ट करें';

  @override
  String get connectorBindHint =>
      'कनेक्टर पृष्ठ पर एक जोड़ने कोड उत्पन्न करें, फिर इसे स्कैन करें या इसे यहां दर्ज करें।';

  @override
  String connectorBindConfirm(String name, String space, String code) {
    return 'इस अंतरिक्ष में \"$name\" को बांटना?\n\nपदों की संख्या: $space\nकॉल कोड: $code\n\nइस स्पेस में डिवाइस इस कनेक्टर द्वारा प्रकाशित मीडिया सेवाओं तक पहुंचने में सक्षम होंगे।';
  }

  @override
  String get connectorBindApprove => 'समीक्षा और बंधन';

  @override
  String get connectorBindScan => 'स्कैन कनेक्टर QR कोड';

  @override
  String get connectorBindDone =>
      'कनेक्टर स्वचालित रूप से कनेक्शन समाप्त करेगा।';

  @override
  String get connectorBindInvalid =>
      'एक वैध 10 अक्षरों के Connector जोड़ने कोड दर्ज करें या इसके कोड QR स्कैन करें।';

  @override
  String get connectorBindExpired =>
      'यह युग्म कोड समाप्त हो गया है या पहले से ही उपयोग किया गया था. कनेक्टर पर एक नया कोड बनाएं.';

  @override
  String get connectorBindFailed =>
      'इस कनेक्टर को जोड़ने में सक्षम नहीं है. अपनी कनेक्शन की जाँच करें और सुनिश्चित करें कि यह डिवाइस एक स्पेस व्यवस्थापक है.';

  @override
  String get connectorBindAdminRequired =>
      'स्पेस मैनेजर डिवाइस पर कनेक्टर कोड स्कैन करें।';

  @override
  String get connectorKeyTitle => 'पासवर्ड सिंक की अनुमति दें';

  @override
  String connectorKeyConfirm(String name) {
    return 'क्या \"$name\" मीडिया पासवर्ड सिंक्रनाइज़ करें?\n\nऐप केवल इस कनेक्टर के लिए स्पेस कुंजी को एन्क्रिप्ट करता है. यह कुंजी का उपयोग अपने सेवा पासवर्ड को सुरक्षित रूप से साझा करने के लिए करता है ताकि आपके डिवाइस लॉग इन कर सकें. यह स्पेस में सहेजे गए अन्य पासवर्ड को भी एन्क्रिप्ट कर सकता है.';
  }

  @override
  String get connectorKeyApprove => 'अनुमति';

  @override
  String get connectorKeyNeedsScan =>
      'कनेक्टर पर QR कोड स्कैन करें. एक टाइप किए गए जोड़ने वाले कोड को एन्क्रिप्शन कुंजी साझा नहीं किया जा सकता है.';

  @override
  String get connectorKeyMissing =>
      'इस डिवाइस पर स्पेस को लॉक करें, फिर फिर कोशिश करें।';

  @override
  String get syncCurrentAccountRole => 'वर्तमान खाते की भूमिका';

  @override
  String get syncDeviceRoleAdmin => 'प्रबंधक';

  @override
  String get syncDeviceRoleMember => 'परिवार के सदस्य';

  @override
  String get syncDeviceRoleUnknown => 'पुष्टि नहीं की गई - Sync to Check';

  @override
  String get syncDeviceRolesHint =>
      'एक स्पेस में कई व्यवस्थापक हो सकते हैं. व्यवस्थापक डिवाइस और कनेक्टर बंधन को मंजूरी देते हैं; सदस्य साझा मीडिया को सिंक्रनाइज़ और प्ले कर सकते हैं.';

  @override
  String get syncSpaceOverview => 'अंतरिक्ष विवरण';

  @override
  String get syncSpaceOverviewHint =>
      'इस स्थान से जुड़े सभी चीजें: खाता, डिवाइस, कनेक्टर, सेवाएं और साझा संसाधन।';

  @override
  String get syncSpaceId => 'अंतरिक्ष ID';

  @override
  String get syncSpaceLinkedEmail => 'लिंक ईमेल';

  @override
  String get syncSpaceNoEmail => 'लिंक नहीं';

  @override
  String get syncSpaceE2eeKey => 'अंत में कुंजी';

  @override
  String get syncSpaceKeyReady => 'स्थापित';

  @override
  String get syncSpaceKeyBackedUp =>
      'पुनर्प्राप्ति कुंजी के साथ स्थापित · पुनर्प्राप्ति योग्य';

  @override
  String get syncSpaceKeyNone => 'नहीं बनाया';

  @override
  String get syncSpaceRecoveryVersion => 'रिकवरी कुंजी संस्करण';

  @override
  String get syncSpaceRoles => 'भूमिकाएं';

  @override
  String syncSpaceRoleCounts(int admins, int members) {
    return 'एडमिन्स $admins · सदस्य $members';
  }

  @override
  String get syncSpaceResourceSummary => 'संसाधनों';

  @override
  String syncSpaceResourceCounts(int sources, int resources) {
    return 'साझा स्रोत $sources · संसाधन $resources';
  }

  @override
  String get syncSpaceConnectors => 'कनेक्टर्स के लिए बंडल';

  @override
  String get syncSpaceNoConnectors => 'कोई कनेक्टर इस स्थान से बाध्य नहीं है।';

  @override
  String get syncSpaceServices => 'मीडिया सेवाएं';

  @override
  String get syncSpaceNoServices => 'अभी तक मीडिया सेवा नहीं है।';

  @override
  String get syncSpaceStatusEnabled => 'चालू';

  @override
  String get syncSpaceStatusDisabled => 'बंद';

  @override
  String get syncSpaceDeviceRevoked => 'ऐक्सेस रद्द किया गया';

  @override
  String syncSpaceServiceCount(int count) {
    return '$count सेवाएँ';
  }

  @override
  String get syncProgressUploads => 'प्लेबैक की प्रगति के अपलोड';

  @override
  String get syncProgressQueued => 'अपलोड करने का इंतजार';

  @override
  String get syncProgressQueuedHint =>
      'कनेक्ट होने पर स्वचालित रूप से अपलोड किया जाता है।';

  @override
  String get syncProgressUnmapped => 'मीडिया रिकॉर्डिंग का इंतजार';

  @override
  String get syncProgressUnmappedHint =>
      'संसाधन पंजीकृत होने के बाद स्वचालित रूप से काटने के लिए।';

  @override
  String get syncProgressUploadsFooter =>
      'यहाँ सिर्फ़ प्लेबैक की प्रगति दिखती है। कैटलॉग अपलोड की प्रगति ऊपर दिखती है।';

  @override
  String get serverEnvironment => 'सर्वर पर्यावरण';

  @override
  String get serverProduction => 'उत्पादन सर्वर';

  @override
  String get serverTest => 'परीक्षण सर्वर (api-local)';

  @override
  String get serverEnvironmentDescription =>
      'सर्वर को बदलने के बाद ऐप को फिर से शुरू करें।';

  @override
  String get serverSwitchTitle => 'अगले लॉन्च पर सर्वर बदलना?';

  @override
  String get serverSwitchDescription =>
      'प्रत्येक सर्वर में अलग-अलग स्थानीय डेटा और मान्यताएं हैं. परीक्षण सर्वर पर पहली बार यात्रा खाली शुरू होती है. वापस स्विच करना आपके उत्पादन डेटा को पुनर्स्थापित करता है. मीडिया फ़ाइलों को हटाया नहीं जाता है. सभी ऐप विंडो को पूरी तरह से बंद करें और बदलाव लागू करने के लिए फिर से खोलें.';

  @override
  String get serverRestartRequired => 'पुनरारंभ की आवश्यकता';

  @override
  String get serverRestartDescription =>
      'चयन को सहेजा जाता है. सभी ऐप विंडो को पूरी तरह से बंद करें और फिर से खोलें. तब तक, यह ऐप अपने वर्तमान सर्वर और डेटा का उपयोग जारी रखेगा.';

  @override
  String get syncWatchGroup => 'समूह देखें';

  @override
  String get syncWatchGroupDefault => 'देखने का डिफ़ॉल्ट ग्रुप';

  @override
  String get syncWatchGroupIndependent => 'स्वतंत्र रूप से देखें (नई समूह)';

  @override
  String get syncWatchGroupName => 'समूह का नाम';

  @override
  String get syncWatchGroupHint =>
      'एक समूह में साझा करने वाले डिवाइस प्रगति की निगरानी करते हैं. सभी समूह साझा मीडिया देख सकते हैं.';

  @override
  String get syncWatchGroupChangeHint =>
      'यह डिवाइस नए समूह के घड़ी प्रगति का उपयोग करेगा. पिछली प्रगति और अब खेलने के लिए कुछ भी पुराने समूह के साथ रहता है।';

  @override
  String get syncScanImage => 'फोटो से QR कोड स्कैन करें';

  @override
  String get syncScanImageFailed =>
      'कोई वैध QR कोड नहीं मिला. एक वर्तमान जोड़ने स्क्रीनशॉट चुनें.';

  @override
  String get spaceManagementTitle => 'शेयरिंग और सिंक';

  @override
  String get spaceHomeHint =>
      'साझा मीडिया, देखो समूहों और कनेक्ट डिवाइस का प्रबंधन करें।';

  @override
  String get spaceFamilyWatching => 'परिवार देख रहा है';

  @override
  String get spaceViewingGroups => 'समूहों को देखें';

  @override
  String get spaceDevicesTitle => 'डिवाइस प्रबंधन';

  @override
  String get spaceMediaConnections => 'मीडिया और कनेक्शन';

  @override
  String get spaceSharedMedia => 'साझा सामग्री';

  @override
  String get spaceConnections => 'दूरस्थ पहुंच';

  @override
  String get spaceConnectionDetails => 'रिले कनेक्शन और निदान';

  @override
  String get spaceSettingsTitle => 'अंतरिक्ष सेटिंग्स';

  @override
  String get spaceSyncPreferences => 'Sync विवरण';

  @override
  String get spaceAccountRecovery => 'खाता प्रबंधन';

  @override
  String get spaceThisViewingGroup => 'इस उपकरण का समूह';

  @override
  String get spaceSearchResources => 'नाम के अनुसार खोज संसाधन';

  @override
  String get spaceShowMore => 'अधिक दिखाएं';

  @override
  String get subtitleSize => 'Subtitle आकार';

  @override
  String get subtitleDefaultLanguage => 'सबटाइटल की डिफ़ॉल्ट भाषा';

  @override
  String get asrOpenAiCompatible => 'OpenAI-संयुक्त';

  @override
  String get errSelectSmbShare => 'सबसे पहले एक SMB share चुनें।';

  @override
  String get errConfigureSmbShare =>
      'एक लक्ष्य SMB साझा करने के लिए कॉन्फ़िगर करें।';

  @override
  String get errTargetFolderIsFile => 'Target folder एक फ़ाइल है।';

  @override
  String get errPartialDestinationChanged => 'आंशिक गंतव्य बदल गया है।';

  @override
  String get errInvalidDestinationName => 'अयोग्य फ़ाइल का उपयोग करें।';

  @override
  String get errWriteFolderRelative =>
      'फ़ोल्डर को स्रोत रूट के संबंध में होना चाहिए।';

  @override
  String get errTransferTooLarge => 'फ़ाइल उम्मीद से बड़ा है।';

  @override
  String get errTransferIncomplete => 'फ़ाइल ट्रांसफर अपूर्ण था।';

  @override
  String get errDestinationNotDirectory => 'लक्ष्य एक निर्देशिका नहीं है।';

  @override
  String get errSourceNotWritable => 'लक्ष्य स्रोत लिखने योग्य नहीं है।';

  @override
  String get errTransferCancelled => 'ट्रांसफर रद्द कर दिया।';

  @override
  String get errTransferSameNameLimit => 'एक ही नाम के साथ बहुत सारे फ़ाइल।';

  @override
  String get syncEventPause => 'रुका हुआ';

  @override
  String get syncEventComplete => 'पूरा हुआ';

  @override
  String get syncEventExit => 'प्लेयर बंद हुआ';

  @override
  String get syncEventSeekBefore => 'प्लेबैक की स्थिति बदलने से पहले';

  @override
  String get syncEventProgress => 'प्रगति सेव हुई';

  @override
  String get syncEventStart => 'प्लेबैक शुरू हुआ';

  @override
  String get syncEventBackground => 'ऐप बैकग्राउंड में गया';

  @override
  String get syncEventMarkWatched => 'देखा हुआ चिह्नित किया गया';

  @override
  String get syncEventMarkUnwatched => 'बिना देखा हुआ चिह्नित किया गया';

  @override
  String get syncEventClear => 'प्रगति मिटाई गई';

  @override
  String get syncEventRestoreBefore => 'प्रगति को पुनर्स्थापित करने से पहले';

  @override
  String get syncEventRestore => 'प्रगति वापस मिली';

  @override
  String get billingPaymentIssue =>
      'आपके नवीनीकरण भुगतान के साथ एक समस्या है. अपने भुगतान विधि को अपडेट करें जहां आपने साइन अप किया था.';

  @override
  String get billingConfirmed => 'आपकी सदस्यता अपडेट हो गई है।';

  @override
  String get billingMemberCount => 'स्पेस के सदस्य';

  @override
  String get billingRelayTraffic => 'रिले ट्रैफ़िक';

  @override
  String billingRelayUsage(String used, String total) {
    return '$used / $total जीबी';
  }

  @override
  String billingRenewsOn(String date) {
    return '$date को नवीनीकरण होगा';
  }

  @override
  String billingAccessEnds(String date) {
    return 'अपने-आप नवीनीकरण बंद है। ऐक्सेस $date को खत्म होगा।';
  }

  @override
  String get billingContactAdmin =>
      'योजना को बदलने के लिए अपने स्पेस व्यवस्थापक से संपर्क करें।';

  @override
  String get billingRelayContactAdmin =>
      'इस स्पेस को रिले ट्रैफ़िक से बाहर किया गया था. एक स्पेस एडमिनिस्ट से संपर्क करें या अगले बिलिंग अवधि के लिए इंतजार करें.';

  @override
  String get billingMemberLimit =>
      'इस स्पेस ने अपने सदस्य सीमा तक पहुंच लिया है. इस डिवाइस के लिए एक मौजूदा सदस्य चुनें या अपने योजनाओं की समीक्षा करें.';

  @override
  String get billingLocalPlayback =>
      'इस प्लान को सदस्य साझा करते हैं। स्थानीय प्लेबैक हमेशा उपलब्ध है।';

  @override
  String get billingFamilyPlans => 'परिवार';

  @override
  String get billingContinue => 'जारी रखें';

  @override
  String get billingConfirmPlan => 'प्लान की पुष्टि करें';

  @override
  String billingChannel(String channel) {
    return 'भुगतान का माध्यम: $channel';
  }

  @override
  String get billingRenewalTerms =>
      'मासिक रूप से भुगतान किया जाता है और स्वचालित रूप से नवीनीकृत होता है. अंतिम कुल और नवीनीकरण की तारीख देखें जहां आप भुगतान करते हैं.';

  @override
  String get billingChangeTerms =>
      'चेकआउट पर, अंतिम शुल्क, किसी भी प्रॉरेक्शन, और जब बदलाव प्रभाव में आता है की जांच करें।';

  @override
  String get billingCancelTerms =>
      'जहाँ से सदस्यता ली थी वहीं से अपने-आप नवीनीकरण बंद करें। भुगतान वाला प्लान मौजूदा बिलिंग अवधि के अंत तक चलता है। उसके बाद मुफ़्त प्लान की सीमाएँ लागू होंगी।';

  @override
  String get billingManageTerms =>
      'नवीनीकरण का प्रबंधन करें, अपने भुगतान विधि को अपडेट करें, या उन बिलों को देखें जहां आपने सदस्यता ली है।';

  @override
  String get billingTitle => 'सदस्यता';

  @override
  String get billingLoginRequired =>
      'खरीदने से पहले स्पेस सेटिंग्स में अपने खाते को लॉग इन करें और लिंक करें।';

  @override
  String get billingUnavailable =>
      'सदस्यता जानकारी उपलब्ध नहीं है. कृपया बाद में फिर से कोशिश करें.';

  @override
  String get billingNotConfigured => 'सदस्यताएँ अभी उपलब्ध नहीं हैं।';

  @override
  String get billingRefresh => 'इस्तेमाल की जानकारी अपडेट करें';

  @override
  String get billingRestore => 'खरीदारी बहाल करें';

  @override
  String get billingRestoreDone => 'सदस्यता बहाल हो गई।';

  @override
  String get billingRestoreNothing => 'बहाल करने के लिए कोई खरीदारी नहीं है।';

  @override
  String get billingManage => 'सदस्यता प्रबंधित करें';

  @override
  String get billingBuy => 'सदस्यता लें';

  @override
  String get billingUsed => 'इस्तेमाल';

  @override
  String get billingAvailable => 'उपलब्ध';

  @override
  String get billingReserved => 'सक्रिय सत्रों के लिए आरक्षित';

  @override
  String get billingHeld => 'इस्तेमाल का हिसाब पूरा होने का इंतज़ार है';

  @override
  String get billingExpiry => 'मौजूदा अवधि खत्म होगी';

  @override
  String billingNextPlan(String plan, String date) {
    return '$date को $plan पर स्विच होगा';
  }

  @override
  String get billingScheduledPlan => 'शेड्यूल किया गया';

  @override
  String get billingMonthly => 'महीने में';

  @override
  String get billingProcessing => 'खरीद की पुष्टि के लिए इंतजार कर रहे हैं ...';

  @override
  String get billingOriginalChannel =>
      'जहाँ से यह सदस्यता खरीदी थी, वहीं से इसे प्रबंधित करें।';

  @override
  String get billingStoreUnavailable =>
      'स्टोर या सदस्यता उत्पाद इस डिवाइस पर उपलब्ध नहीं हैं।';

  @override
  String get billingPurchaseFailed =>
      'खरीद की पुष्टि नहीं कर सका. खरीद को नवीनीकृत या पुनर्स्थापित करें और फिर से कोशिश करें.';

  @override
  String get billingPlanFree => 'मुफ़्त';

  @override
  String get billingPlanFamily6 => 'फ़ैमिली बेसिक';

  @override
  String get billingPlanFamily12 => 'फ़ैमिली प्लस';

  @override
  String get billingPlanRelay30 => 'रिले लाइट';

  @override
  String get billingPlanRelay100 => 'रिले स्टैंडर्ड';

  @override
  String get billingPlanRelay500 => 'रिले लार्ज';

  @override
  String get billingRestoreBeforeChange =>
      'इस सदस्यता को बदलने से पहले अपने खरीदों को पुनर्स्थापित करें।';

  @override
  String get billingPurchaseInProgress =>
      'एक खरीद पहले से ही चल रहा है. इसे पूरा करें या बाद में फिर से कोशिश करें.';

  @override
  String get billingQuotaExhausted =>
      'इस स्पेस को रिले ट्रैफ़िक से बाहर किया गया है. अगले बिल अवधि के लिए अपग्रेड या इंतजार करें.';

  @override
  String get billingIntro => 'घर में हर किसी के लिए थोड़ा और जगह।';

  @override
  String get billingCurrentPlan => 'वर्तमान योजना';

  @override
  String get billingNoSubscription => 'सदस्यता की ज़रूरत नहीं है';

  @override
  String get billingFreeDescription =>
      'आपके लिए उपयोग करने के लिए, यहां तक कि बिना सदस्यता के भी।';

  @override
  String get billingChoosePlan => 'अपना योजना चुनें';

  @override
  String get billingPricePending => 'कीमत उपलब्ध नहीं';

  @override
  String billingMonthlyTraffic(String amount) {
    return '$amount GB / महीने';
  }

  @override
  String billingMembers(int count) {
    return '$count परिवार के सदस्य';
  }

  @override
  String billingSpeed(String amount) {
    return '$amount MB / सेकंड तक';
  }

  @override
  String get usageTitle => 'इस्तेमाल';

  @override
  String usageAmount(String amount) {
    return '$amount जीबी';
  }

  @override
  String usageTotal(String amount) {
    return '$amount GB इस चक्र के लिए';
  }

  @override
  String usageUsed(String amount) {
    return '$amount GB का उपयोग किया गया';
  }

  @override
  String get usageExhausted => 'सीमा पूरी हो गई';

  @override
  String usageProgress(String used, String total) {
    return '$used GB $total GB का उपयोग किया गया।';
  }

  @override
  String usageRenews(String date) {
    return 'इस्तेमाल की सीमा $date को फिर उपलब्ध होगी';
  }

  @override
  String usageEnds(String date) {
    return 'वर्तमान चक्र समाप्त होता है $date';
  }

  @override
  String get usageViewPlans => 'योजनाएं';

  @override
  String get usageScope =>
      'केवल आधिकारिक रिले के माध्यम से स्थानांतरण इस अनुमति का उपयोग करते हैं. स्थानीय कनेक्शन और आपके स्वयं के रिले अलग हैं.';

  @override
  String get usageNotEnabled =>
      'उपयोग ट्रैकिंग अभी तक उपलब्ध नहीं है. आपका प्लान यहां दिखाई देगा एक बार यह सक्षम हो गया है।';

  @override
  String get plAudioCdRequired => 'CDA फ़ाइलें एक ऑडियो CD को इंगित करती हैं।';

  @override
  String get plProtectedAudioUnsupported =>
      'इस ऑडियो को एन्क्रिप्ट किया गया है. Protected Audible/AAX प्लेसमेंट समर्थित नहीं है; एक अधिकृत अविश्वसनीय ऑडियो फ़ाइल चुनें.';

  @override
  String get tvSettingsDescription =>
      'प्लेबैक, उपनाम, उपस्थिति और साझा करने को समायोजित करें।\nअधिक विकल्पों के लिए एक सेटिंग खोलें।';

  @override
  String get videoCacheTitle => 'वीडियो कैश';

  @override
  String get videoCacheDescription =>
      'यह डिवाइस वीडियो की इंडेक्स जानकारी, हाल में देखे गए हिस्से और पहले से लोड किया गया डेटा सहेजता है। ऐप फिर खोलने पर कैश बना रहता है।';

  @override
  String get videoCacheSize => 'कैश की सीमा';

  @override
  String get videoCacheLimitDescription =>
      'कैश भरने पर सबसे पुराने इस्तेमाल का वीडियो डेटा अपने-आप हट जाता है।';

  @override
  String get videoCacheUsed => 'कैश किया गया डेटा';

  @override
  String get videoCacheClear => 'वीडियो कैश मिटाएँ';

  @override
  String get videoCacheClearTitle => 'वीडियो कैश मिटाएँ?';

  @override
  String get videoCacheClearDescription =>
      'कैश किए गए इंडेक्स और वीडियो के हिस्से हट जाएँगे। मूल वीडियो और देखने का इतिहास बने रहेंगे। अभी चल रहा वीडियो थोड़ी देर रुक सकता है।';

  @override
  String get videoCacheCleared => 'वीडियो कैश मिट गया।';

  @override
  String get videoCacheClearFailed =>
      'वीडियो कैश नहीं मिट सका। फिर कोशिश करें।';

  @override
  String get videoCacheDisabled => 'बंद';

  @override
  String get videoCacheUnavailable => 'उपलब्ध नहीं';

  @override
  String get plInfoDynamicRange => 'स्रोत गतिशील रेंज';

  @override
  String get plInfoVideoOutput => 'प्रदर्शन उत्पादन';

  @override
  String get plInfoRenderer => 'वीडियो रेंजर';

  @override
  String aiToolCallsSummary(int count) {
    return 'उपकरण कॉल · $count';
  }

  @override
  String get aiReasoningDetails => 'तर्क';

  @override
  String get deviceEnrollmentTitle => 'इस उपकरण को स्थापित करें';

  @override
  String deviceEnrollmentCount(int used, int limit) {
    return 'उपकरण: $used / $limit';
  }

  @override
  String get deviceEnrollmentFull =>
      'आपके डिवाइस की सीमा तक पहुंच गई है. एक डिवाइस का चयन करें जिसे आप बाहर निकालना चाहते हैं और इस डिवाइस के साथ प्रतिस्थापन करें.';

  @override
  String get deviceEnrollmentAvailable =>
      'आप इस डिवाइस पर जारी रख सकते हैं, या प्रतिस्थापन के लिए एक पुराना डिवाइस का चयन कर सकते हैं।';

  @override
  String get deviceEnrollmentReplace =>
      'चुने गए डिवाइस को प्रतिस्थापित करें और जारी रखें';

  @override
  String get deviceEnrollmentContinue => 'इस उपकरण पर जारी रखें';

  @override
  String get deviceEnrollmentConfirm =>
      'चुने गए डिवाइस को बाहर रखा जाएगा और एक्सेस खो दिया जाएगा. इसकी घड़ी इतिहास रहता है, और यह डिवाइस अपनी घड़ी समूह का उपयोग करेगा.';

  @override
  String get deviceEnrollmentAuthRequired =>
      'डिवाइसों को प्रबंधित करने के लिए एक अंतरिक्ष व्यवस्थापक खाते के साथ फिर से लॉग इन करें।';

  @override
  String get deviceEnrollmentRefresh => 'ताजा उपकरण';

  @override
  String get spaceAutomaticSync => 'स्वचालित सिंक्रनाइज़र है';

  @override
  String get spaceAutomaticSyncHint =>
      'परिवर्तन पृष्ठभूमि में स्वचालित रूप से सिंक्रनाइज़ करते हैं।';

  @override
  String get spaceSyncWaiting => 'Sync के लिए इंतजार';

  @override
  String get spaceSyncWorking => 'सिंक हो रहा है';

  @override
  String get pairingDeviceHeading => 'एक दृश्य उपकरण जोड़ें';

  @override
  String get pairingDevicePrepare =>
      'नए डिवाइस पर, मौजूदा अंतरिक्ष में शामिल करें का चयन करें और स्क्रीन पर QR कोड छोड़ दें।';

  @override
  String get pairingDeviceReview =>
      'डिवाइस का नाम जांचें और इसे देखने वाले समूह का चयन करें. यह केवल आपके पुष्टि के बाद शामिल हो जाता है.';

  @override
  String get pairingConnectorHeading => 'अपने मीडिया सेवाओं को कनेक्ट करें';

  @override
  String get pairingConnectorPrepare =>
      'कनेक्टर मैनेजर में «सेटिंग», फिर «स्पेस से जोड़ें» और «पेयरिंग कोड बनाएँ» खोलें। कोड स्क्रीन पर रहने दें।';

  @override
  String get pairingConnectorReview =>
      'पुष्टि करने से पहले कनेक्टर का नाम जांचें. इसके प्रकाशित मीडिया सेवाएं इस स्पेस के लिए उपलब्ध होंगी.';

  @override
  String get pairingPrepare => 'दूसरी डिवाइस पर तैयार करें';

  @override
  String get pairingConfirm => 'पुष्टि करने से पहले समीक्षा';

  @override
  String get pairingManual => 'इसके बजाय एक पैकिंग कोड दर्ज करें';

  @override
  String get pairingCodeHint =>
      'दूसरे डिवाइस पर दिखाया गया कोड का उपयोग करें, या इसके जोड़ने वाले लिंक को फिट करें. वैधता उत्पन्न डिवाइस का पालन करती है; यदि यह समाप्त हो जाता है, तो वहां एक नया कोड उत्पन्न करें.';

  @override
  String get pairingReview => 'Next: समीक्षा विवरण';

  @override
  String get pairingScanHint =>
      'दूसरे डिवाइस पर दिखाए गए QR कोड को स्कैन करें. आप किसी भी चीज़ को जोड़ने से पहले विवरण की समीक्षा करेंगे.';

  @override
  String get billingPrivacyPolicy => 'गोपनीयता नीति';

  @override
  String get billingTermsOfUse => 'उपयोग की शर्तें';

  @override
  String get accountDeleteTitle => 'खाते को हटाएं';

  @override
  String get accountDeleteDescription =>
      'अपने खाते को स्थायी रूप से हटाएं और विभिन्न डिवाइसों पर बाहर निकलें।';

  @override
  String get accountDeleteConfirmBody =>
      'आपके OpenPlayX खाते को स्थायी रूप से हटा दिया जाएगा और सभी उपकरणों पर लॉग इन किया जाएगा. किसी भी सक्रिय सदस्यता को App Store, Google Play या उस वेबसाइट पर अलग-अलग रद्द करें जहां आपने सदस्यता ली थी.';

  @override
  String get accountDeleteConfirmAction => 'स्थायी रूप से हटाएं';

  @override
  String get spacePasswordTitle => 'अंतरिक्ष पासवर्ड';

  @override
  String get spacePasswordSetup => 'अंतरिक्ष पासवर्ड सेट';

  @override
  String get spacePasswordUnlock => 'अंतरिक्ष लॉक';

  @override
  String get spacePasswordChange => 'अंतरिक्ष पासवर्ड बदलना';

  @override
  String get spacePasswordHint =>
      'वैकल्पिक. नए डिवाइस पर समर्थित सहेजे गए सेवा मान्यताओं को लॉक करने के लिए कम से कम 12 वर्णों का उपयोग करें. आपका स्पेस पासवर्ड सर्वर को नहीं भेजा जाता है.';

  @override
  String get spacePasswordUnlockHint =>
      'इस डिवाइस पर संग्रहीत सेवा पासवर्ड को लॉक करने के लिए अपने अंतरिक्ष पासवर्ड को एक बार दर्ज करें।';

  @override
  String get spacePasswordConfirm => 'अंतरिक्ष पासवर्ड की पुष्टि करें';

  @override
  String get spacePasswordPrevious => 'वर्तमान अंतरिक्ष पासवर्ड';

  @override
  String get spacePasswordInvalid =>
      'पासवर्ड गलत है, या एन्क्रिप्टेड बैकअप बदल गया है. कृपया फिर से कोशिश करें.';

  @override
  String get spacePasswordLength =>
      'कम से कम 12 वर्णों और 1.024 बैट्स (UTF-8) से अधिक नहीं का उपयोग करें।';

  @override
  String get spacePasswordMismatch => 'पासवर्ड एक साथ नहीं होते हैं।';

  @override
  String get spacePasswordForgot => 'अंतरिक्ष पासवर्ड भूल गया';

  @override
  String get spacePasswordReset => 'अंतरिक्ष पासवर्ड को पुनर्स्थापित करें';

  @override
  String get spacePasswordResetWarning =>
      'रीसेट एन्क्रिप्शन कुंजी को प्रतिस्थापित करता है. सहेजे गए एन्क्रिप्टेड सेवा प्रमाणपत्रों को फिर से दर्ज किया जाना होगा; पुस्तकालय और दृश्य इतिहास बना रहे हैं. आपको लिंकित ईमेल खाते में फिर से लॉग इन करना होगा.';

  @override
  String get spacePasswordLegacyMissing =>
      'इस डिवाइस में मौजूदा एन्क्रिप्शन कुंजी नहीं है. एक मौजूदा डिवाइस से एक्सेस प्राप्त करें, या अपने लिंक किए गए ईमेल खाते के साथ रीसेट करें और सेवा मान्यताओं को फिर से दर्ज करें.';

  @override
  String get spacePasswordFailed =>
      'अपने कनेक्शन की जांच करें और फिर से कोशिश करें. यदि किसी अन्य डिवाइस ने पासवर्ड बदल दिया है, तो इस पृष्ठ को फिर से खोलें.';

  @override
  String get spacePasswordRemember =>
      'इस पासवर्ड को रखें. कोई अलग पुनर्प्राप्ति कुंजी नहीं है. यदि कोई डिवाइस अंतरिक्ष को लॉक नहीं कर सकता है, तो एक लिंकित ईमेल खाता इसे रीसेट कर सकता है, लेकिन सहेजे गए सेवा मान्यताओं को फिर से दर्ज किया जाना चाहिए.';

  @override
  String get spacePasswordSpaceId => 'अंतरिक्ष ID';

  @override
  String get spacePasswordRecoverHint =>
      'अगर आपने ईमेल जोड़ा था, तो उससे साइन इन करें। वरना स्पेस का ID और पासवर्ड डालें। स्पेस ID उसकी सेटिंग में मिलेगा।';

  @override
  String get spacePasswordLegacyRecovery => 'विरासत पुनर्प्राप्ति कुंजी';

  @override
  String get spacePasswordSkip => 'अब नहीं';

  @override
  String get spacePasswordSkipHint =>
      'नए डिवाइसों को प्रत्येक सेवा के लिए पासवर्ड या टोकन की आवश्यकता होती है. यह डिवाइस उन्हें याद कर सकता है.';

  @override
  String get extLocalToken => 'इस उपकरण पर टोकन';

  @override
  String get extLocalTokenHint =>
      'यह टोकन इस डिवाइस पर रहता है. आप अपने अंतरिक्ष पासवर्ड के बिना सेवा का उपयोग कर सकते हैं.';

  @override
  String get spacePasswordAnonymousSkipHint =>
      'कोई लिंक किए गए ईमेल या अंतरिक्ष पासवर्ड के बिना, सभी जोड़े गए डिवाइसों को खोना इसका मतलब है कि इस अंतरिक्ष को पुनर्प्राप्त नहीं किया जा सकता है. आप अंतरिक्ष सेटिंग्स में बाद में ईमेल को लिंक कर सकते हैं.';

  @override
  String get flowNext => 'जारी है';

  @override
  String get flowDetails => 'अधिक सीखें';

  @override
  String get flowEmailTitle => 'आपका ईमेल क्या है?';

  @override
  String get flowEmailHint => 'हम आपको एक सत्यापन कोड भेज देंगे।';

  @override
  String get flowCodeTitle => 'अपने ईमेल की जाँच करें';

  @override
  String get flowAccountTitle => 'साइन इन का पासवर्ड चुनें';

  @override
  String get flowAccountHint =>
      'कम से कम 12 वर्ण, अपने खाते में लॉग इन करने के लिए।';

  @override
  String get flowSyncTitle => 'सेव किए गए सेवा पासवर्ड सिंक करें?';

  @override
  String get flowSyncHint =>
      'इस स्थान को पुनर्प्राप्त करने और नए उपकरणों पर सहेजे गए सेवा प्रमाणपत्रों को लॉक करने के लिए उपयोग किया जाता है - अपने ईमेल लॉगिन पासवर्ड से अलग।';

  @override
  String get flowEnableSync => 'पासवर्ड सिंक चालू करें';

  @override
  String get flowNewTitle => 'स्पेस का पासवर्ड चुनें';

  @override
  String get flowNewHint =>
      'कम से कम 12 वर्णों का उपयोग नए डिवाइसों पर स्पेस रिकवरी के लिए किया जाता है, आपके ईमेल लॉगिन पासवर्ड से अलग।';

  @override
  String get flowConfirmTitle => 'इसे एक बार फिर डालें';

  @override
  String get flowConfirmHint => 'अपने नए अंतरिक्ष पासवर्ड को फिर से दर्ज करें।';

  @override
  String get flowUnlockTitle => 'सेव किए गए सेवा पासवर्ड अनलॉक करें';

  @override
  String get flowUnlockHint =>
      'आपको इस डिवाइस पर केवल एक बार लॉक करने की आवश्यकता है।';

  @override
  String get flowCurrentTitle => 'स्पेस का मौजूदा पासवर्ड डालें';

  @override
  String get flowCurrentHint => 'इसे चेक करें, फिर एक नया पासवर्ड चुनें।';

  @override
  String get flowResetTitle => 'पासवर्ड सिंक फिर से शुरू करें?';

  @override
  String get flowResetHint =>
      'आपको फिर से सेवा पासवर्ड दर्ज करने की आवश्यकता होगी. आपकी पुस्तकालय और इतिहास देखना रहता है.';

  @override
  String get flowResetContinue => 'खाते की जांच जारी रखें';

  @override
  String get flowResetVerify => 'अपने ईमेल खाते की जाँच करें';

  @override
  String get flowResetVerifyHint => 'अपने खाते में login password दर्ज करें।';

  @override
  String get flowSpaceIdTitle => 'अपने स्पेस की ID डालें';

  @override
  String get flowSpaceIdHint =>
      'इसे अपने मूल डिवाइस पर स्पेस सेटिंग्स में ढूंढें।';

  @override
  String get flowPasswordSaved => 'पासवर्ड सिंक चालू है';

  @override
  String get flowPasswordChanged => 'स्पेस का पासवर्ड बदल गया';

  @override
  String get flowPasswordReset => 'स्पेस का पासवर्ड रीसेट हो गया';

  @override
  String get flowPasswordUnlocked => 'यह डिवाइस अनलॉक है';

  @override
  String get flowAnonymousWarning =>
      'यदि आप पासवर्ड को छोड़ते हैं, तो एक जोड़ा हुआ डिवाइस रखें. ईमेल या पासवर्ड के बिना, सभी डिवाइस खोना इसका मतलब है कि आप इस स्थान को पुनर्प्राप्त नहीं कर सकते हैं।';

  @override
  String get flowNotNow => 'अब नहीं';

  @override
  String flowStep(int current, int total) {
    return 'चरण $current से $total';
  }

  @override
  String get flowSyncOff => 'पासवर्ड सिंक बंद है';

  @override
  String get flowSyncOn => 'पासवर्ड सिंक चालू है';

  @override
  String get flowDeviceLocked => 'इस डिवाइस पर अनलॉक करें';

  @override
  String get spaceHomeIdentity => 'मेरे अंतरिक्ष';

  @override
  String get spaceHomeDaily => 'अपने उपकरणों पर उपयोग करें';

  @override
  String get spaceHomeManage => 'अपने अंतरिक्ष का प्रबंधन करें';

  @override
  String get spaceHomeDevicesHint => 'इस स्थान में उपकरणों को देखें';

  @override
  String get spaceHomeMediaHint =>
      'साझा करने और साझा मीडिया ब्राउज़ करने के लिए मीडिया स्रोतों का चयन करें';

  @override
  String get spaceHomeRemoteHint =>
      'होम कनेक्टर, साझा सेवाओं और रिले उपयोग का प्रबंधन करें';

  @override
  String get spaceHomeAccountHint => 'ईमेल प्रबंधन और साइन-इन';

  @override
  String get spaceRemotePurpose => 'दूर होने पर घर की सेवाएं प्राप्त करें';

  @override
  String get spaceRemoteHint =>
      'अपने होम कनेक्टर को बंधें, फिर उस सेवा का उपयोग करें जो यह प्रकाशित करता है।';

  @override
  String get spaceConnectorMeaning =>
      'कनेक्टर आपके घरेलू सेवाओं से कनेक्ट करता है';

  @override
  String get spaceConnectorMeaningHint =>
      'अपने NAS जैसे घरेलू सेवाओं को इस स्थान से जोड़ता है।';

  @override
  String get spaceRelayMeaning => 'रिलीज दूरस्थ मार्ग प्रदान करता है';

  @override
  String get spaceRelayMeaningHint =>
      'ऐप और कनेक्टर के बीच कनेक्शन को आगे बढ़ाता है; नोड स्वचालित रूप से चुना जाता है।';

  @override
  String get spaceRemoteEmpty => 'अभी तक कनेक्ट किए गए कोई घरेलू उपकरण नहीं';

  @override
  String get spaceRemoteEmptyHint =>
      'अपने घर के कंप्यूटर या NAS पर कनेक्टर को स्थापित करने और जोड़ने के लिए नीचे दिए गए चरणों का पालन करें।';

  @override
  String get spaceDiagramPhone => 'आपका फोन';

  @override
  String get spaceDiagramForward => 'दूरस्थ संचार';

  @override
  String get spaceDiagramHome => 'घर में';

  @override
  String get spaceDiagramConnect => 'सेवाओं को कनेक्ट';

  @override
  String get spaceDiagramServices => 'Home सेवाएं';

  @override
  String get spaceDiagramAutomatic =>
      'Relay Node को स्वचालित रूप से चुना जाता है';

  @override
  String get spaceDiagramAccessible =>
      'रिमोट एक्सेस: आपका फोन ऐप रिले के माध्यम से फ़ाइलों तक पहुंचने या डाउनलोड सेवाओं का उपयोग करने के लिए अपने होम कनेक्टर को कनेक्ट करता है. रिले नोड को स्वचालित रूप से चुना जाता है.';

  @override
  String get spaceDiagramExamples => 'फ़ाइल / मीडिया / डाउनलोड';

  @override
  String get spaceConnectorDownload =>
      'Download and Install Connector को डाउनलोड करें';

  @override
  String get spaceConnectorDownloadStep =>
      '1. Connector डाउनलोड और स्थापित करें';

  @override
  String get spaceConnectorBindStep => '2. इस अंतरिक्ष से जुड़ें';

  @override
  String get spaceConnectorDownloadFailed =>
      'डाउनलोड पृष्ठ नहीं खोला जा सकता. कृपया फिर से कोशिश करें.';

  @override
  String get spaceConnectorAdd => 'कनेक्टर जोड़ें';

  @override
  String get spaceAddDeviceHint =>
      'नए डिवाइस पर दिखाई देने वाले QR कोड को स्कैन करें।';

  @override
  String get spaceReviewDevice => 'डिवाइस की समीक्षा';

  @override
  String get spaceDeviceGroupQuestion =>
      'किस समूह को इस उपकरण का उपयोग करना चाहिए?';

  @override
  String get spaceDeviceNewGroup => 'एक Watch Group बनाएं';

  @override
  String get spaceDeviceConfirm => 'डिवाइस की पुष्टि करें और जोड़ें';

  @override
  String get spaceDeviceApproved =>
      'डिवाइस अनुमोदित किया गया है. यह स्वचालित रूप से शामिल होगा.';

  @override
  String get syncSpaceJoining => 'अनुमति मिल गई। यह डिवाइस सेट हो रहा है…';

  @override
  String get spacePairingUnavailable =>
      'यह अनुरोध अब उपलब्ध नहीं है. नए डिवाइस को एक ताजा कोड के लिए पूछें.';

  @override
  String get spacePairingKeyMismatch =>
      'QR कोड और अनुरोध एक साथ नहीं हैं. नए डिवाइस से एक ताजा कोड के लिए पूछें.';

  @override
  String get spaceRemoteStatusUnavailable =>
      'कनेक्टर की स्थिति लोड नहीं कर सकते';

  @override
  String get spaceRemoteNoPublishedServices => 'कोई सक्रिय सेवा नहीं';

  @override
  String get spaceRemoteServicesPublished => 'Home सेवाएं प्रकाशित';

  @override
  String get spaceRemotePublishedHint =>
      'रिमोट एक्सेस की जाँच करने के लिए किसी अन्य नेटवर्क से प्रकाशित सेवा का परीक्षण करें।';

  @override
  String get spaceRemoteSetupTitle => 'एक कनेक्टर स्थापित करें';

  @override
  String get spaceRemoteInstallStepHint =>
      'एक डिवाइस पर कनेक्टर स्थापित करें और शुरू करें जो घर पर चालू रहता है।';

  @override
  String get spaceRemoteBindStepHint =>
      'कोड QR स्कैन करें या कनेक्टर द्वारा दिखाया गया जोड़ने का कोड दर्ज करें।';

  @override
  String get spaceRemotePublishStep => '3. एक सेवा का प्रकाशन करें';

  @override
  String get spaceRemotePublishStepHint =>
      'Connector मैनेजर में, जो सेवाएं जो आप साझा करना चाहते हैं, जोड़ें और सक्षम करें. फिर इस पृष्ठ को अपडेट करें.';

  @override
  String get spaceRemoteHowItWorks => 'Remote Access कैसे काम करता है';

  @override
  String get spaceRemoteMediaAccess => 'मीडिया पहुंच';

  @override
  String get spaceRemoteMediaAccessHint =>
      'OpenPlayX उपलब्ध होने पर सीधे कनेक्शन का उपयोग करता है और जब आवश्यक हो तो प्रकाशित स्रोतों के लिए रिले।';

  @override
  String get spaceRemoteServiceAccess => 'API / MCP पहुंच';

  @override
  String get spaceRemoteServiceAccessHint =>
      'कनेक्शन जाँचने के लिए सेटिंग में «प्लगइन» और फिर «MCP एक्सटेंशन» से प्रकाशित MCP सेवा खोलें।';

  @override
  String get spaceRemoteOtherServices => 'अन्य प्रकाशित सेवाएं';

  @override
  String get spaceRemoteConnectorStatus => 'कनेक्टर की स्थिति';

  @override
  String get spaceRemoteNoRelayReport => 'अभी तक कोई रिलीज कनेक्शन नहीं है।';

  @override
  String spaceRemoteLastRelayReport(String time) {
    return 'अंतिम रिलीज रिपोर्ट $time';
  }

  @override
  String get diagTitle => 'निदान';

  @override
  String get diagHealth => 'स्वास्थ्य प्रणाली';

  @override
  String get diagChecking => 'जांच...';

  @override
  String diagIssues(int count) {
    return 'ध्यान की जरूरत है: $count';
  }

  @override
  String get diagNoIssues => 'जांच में कोई समस्या नहीं';

  @override
  String get diagNoVerifiedIssues => 'जांच परिणामों की प्रतीक्षा';

  @override
  String diagLastChecked(String time) {
    return '$time के बारे में';
  }

  @override
  String diagLastSync(String time) {
    return 'अंतिम सिंक्रनाइज़ करने का प्रयास: $time';
  }

  @override
  String get diagPlaybackIssue => 'प्लेबैक और ऐक्सेस';

  @override
  String get diagSources => 'मीडिया स्रोत';

  @override
  String get diagSync => 'स्पेस सिंक्रनाइज़';

  @override
  String get diagPlayerStorage => 'Player और Storage';

  @override
  String get diagExternal => 'AI और बाहरी सेवाएं';

  @override
  String get diagHealthy => 'सामान्य';

  @override
  String get diagAttention => 'ध्यान की जरूरत';

  @override
  String get diagUnavailable => 'उपलब्ध नहीं';

  @override
  String get diagUnconfigured => 'नहीं बनाया गया';

  @override
  String get diagUnknown => 'अज्ञात';

  @override
  String get diagRecorded =>
      'इस डिवाइस के लिए उपलब्ध नवीनतम स्थिति के आधार पर।';

  @override
  String get diagUnchecked => 'नवीनतम स्थिति की पुष्टि नहीं की गई है।';

  @override
  String get diagTimeout =>
      'चेक समय समाप्त हो गया है. फिर से कोशिश करें या कनेक्शन सेटिंग्स की समीक्षा करें.';

  @override
  String get diagCheckFailed => 'जांच किसी कारण की पुष्टि नहीं कर पाई।';

  @override
  String get diagAccessDenied =>
      'उपयोग अस्वीकृत किया गया था. स्रोत अनुमतिओं की समीक्षा करें या फिर से साइन इन करें.';

  @override
  String get diagFileMissing => 'मांगने वाले मीडिया को नहीं मिला।';

  @override
  String get diagNoRoute => 'अनुरोधित कनेक्शन मार्ग उपलब्ध नहीं है।';

  @override
  String get diagSyncPending =>
      'इस डिवाइस में परिवर्तन सिंक्रनाइज़ करने के लिए प्रतीक्षा कर रहे हैं।';

  @override
  String get diagSyncFailed => 'अंतिम सिंक्रनाइज़ एक समस्या की सूचना दी।';

  @override
  String get diagSpaceKey =>
      'इस डिवाइस पर रक्षाकृत डेटा सिंक्रनाइज़ करने के लिए स्पेस को अनलॉक करें।';

  @override
  String get diagProfile =>
      'रिले प्रोफ़ाइल लोड नहीं किया जा सका है या समाप्त हो गया है।';

  @override
  String get diagRelayConfigured =>
      'एक रिले रास्ता कॉन्फ़िगर किया गया है. लाइव पहुंच को सत्यापित नहीं किया गया है.';

  @override
  String get diagPaymentIssue =>
      'अनुबंध में एक भुगतान मुद्दे की सूचना दी गई है।';

  @override
  String get diagLowDisk => 'उपलब्ध डिवाइस भंडारण कम है।';

  @override
  String get diagUnknownDisk =>
      'प्लेबैक समर्थित है. इस डिवाइस पर स्टोरेज क्षमता उपलब्ध नहीं है.';

  @override
  String get diagUnsupportedPlayer =>
      'इस डिवाइस पर कोई समर्थित प्लेबैक इंजन नहीं है।';

  @override
  String get diagFolderReachable =>
      'अपने वर्तमान एक्सेस का उपयोग करके स्रोत फ़ोल्डर को सूचीबद्ध कर सकते हैं।';

  @override
  String diagConfiguredCount(int count) {
    return 'पदों की संख्या: $count';
  }

  @override
  String diagPending(int count) {
    return 'बदलाव की प्रतीक्षा: $count';
  }

  @override
  String diagDisk(String amount) {
    return 'इस डिवाइस पर उपलब्ध: $amount GB';
  }

  @override
  String diagQuota(String amount) {
    return 'रीले रिलीज अनुमति बाकी: $amount GB';
  }

  @override
  String get diagSourceHint =>
      'फ़ोल्डर चेक समर्थित प्रत्यक्ष स्रोतों के लिए उपलब्ध हैं. रिमोट और क्लाउड स्रोत अपने नवीनतम रिकॉर्ड किए गए स्थिति का उपयोग करते हैं.';

  @override
  String get diagCheckFolder => 'जांचें';

  @override
  String get diagRetrySync => 'वापसी Sync';

  @override
  String get diagOpenSettings => 'Open Related सेटिंग्स';

  @override
  String get diagTechnical => 'तकनीकी विवरण';

  @override
  String get diagReport => 'रिपोर्ट और Feedback';

  @override
  String get diagReportHint =>
      'प्रीव्यू, कॉपी करें, या एक नैदानिक रिपोर्ट जोड़ें।';

  @override
  String get diagReportPreview => 'प्रीमियम रिपोर्ट';

  @override
  String get diagPrivacy =>
      'रिपोर्ट में चेक परिणाम और टाइमस्टैम्प शामिल हैं. यह स्रोत नाम, पथ, पते, प्रमाण पत्र और मीडिया सामग्री को बाहर करता है.';

  @override
  String get diagEnvironment => 'ऐप और OS संस्करण शामिल हैं';

  @override
  String get diagSaveReport => 'JSON रिपोर्ट सहेजें';

  @override
  String get diagExportFailed =>
      'रिपोर्ट को निर्यात नहीं किया जा सका. फिर से कोशिश करें.';

  @override
  String get diagFeedbackPrivacy =>
      'OpenPlayX आपके संदेश और किसी भी चयनित रिपोर्ट को भेजता है जब आप भेजने का विकल्प चुनते हैं. अपने संदेश में निजी विवरण रखें.';

  @override
  String get diagReproSteps => 'समस्या फिर से पैदा करने के चरण (वैकल्पिक)';

  @override
  String get diagAttach => 'डायग्नोस्टिक रिपोर्ट';

  @override
  String diagLastObserved(String time) {
    return 'अंतिम रिलीज रिपोर्ट: $time';
  }

  @override
  String get diagConnectorReported =>
      'एक कनेक्टर ने एक रिले नोड की रिपोर्ट की है. लाइव पहुंच को सत्यापित नहीं किया गया है.';

  @override
  String get diagRecheckMedia => 'इस मीडिया को फिर से देखें';

  @override
  String get diagRetryPlayback => 'वापस जाएँ और फिर चलाएँ';

  @override
  String get diagMediaAccess => 'फ़ाइल पहुंच';

  @override
  String get diagDirectPath => 'सीधे रास्ते';

  @override
  String get diagRelayPath => 'रास्ता रिलीज';

  @override
  String get diagDecoder => 'डिकोडिंग';

  @override
  String get diagFileReachable =>
      'स्रोत ने इस आइटम को सूचीबद्ध किया या डिवाइस ने स्थानीय फ़ाइल खोली।';

  @override
  String get diagDirectReachable =>
      'प्रत्यक्ष अंतर्मुखी ने अपनी जुड़ी पहचान के साथ जवाब दिया।';

  @override
  String get diagDirectUnavailable =>
      'इस डिवाइस से सीधे अंत बिंदु की पुष्टि नहीं कर सकी।';

  @override
  String get diagRelayEntryReachable =>
      'रीले आइटम ने TLS चेक पार किया. मीडिया एक्सेस को अभी भी सत्यापन की आवश्यकता है.';

  @override
  String get diagRelayEntryUnavailable =>
      'रिले इनपुट तक पहुंच या सत्यापित नहीं किया जा सका।';

  @override
  String get diagConnectorRecent =>
      'Connector ने हाल ही में अपने रिले नोड की सूचना दी है।';

  @override
  String get diagConnectorStale =>
      'एक कनेक्टर ने हाल ही में अपने रिले नोड की रिपोर्ट नहीं की है. यदि प्लेबैक प्रभावित है तो सर्वर की जाँच करें.';

  @override
  String get diagSyncConflict =>
      'एक कॉन्फ़िगरेशन परिवर्तन एक अन्य परिवर्तन के साथ संघर्ष करता है. इसे स्पेस सिंक्रनाइज़ में समीक्षा करें.';

  @override
  String get diagCodecUnverified =>
      'कोडेक संगतता केवल प्लेयर में मीडिया को खोलकर जाँच की जा सकती है।';

  @override
  String get diagCompatibilityTried =>
      'खिलाड़ी पहले से ही एक दूसरा डिकोडिंग इंजन की कोशिश कर रहा है।';

  @override
  String get diagProtectedMedia =>
      'इस मीडिया को एक ऑडियो डिस्क की आवश्यकता होती है या कॉपी संरक्षण का उपयोग नहीं करता है।';

  @override
  String get diagExternalVerified =>
      'मॉडल निर्देशिका या उपकरण सूची ने कॉन्फ़िगर किए गए क्षमता की पुष्टि की।';

  @override
  String get diagExternalIncompatible =>
      'सेवा ने जवाब दिया, लेकिन इसकी मॉडल निर्देशिका या उपकरण सूची कॉन्फ़िगरेशन से मेल नहीं आई।';

  @override
  String get diagNetworkUnavailable =>
      'वर्तमान कनेक्शन के माध्यम से स्रोत तक पहुंच नहीं जा सका।';

  @override
  String get diagCodecs => 'कोडेक का पता लगाया';

  @override
  String get diagCodecIdentified =>
      'फ़ाइल मेटाडेटा ने इन कोडेक को पहचाना. प्लेबैक इंजन को अभी भी डिकोडिंग की पुष्टि करने की आवश्यकता है.';

  @override
  String get remotePlatformForgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get remotePlatformForgotPasswordHelp =>
      'यदि आपने Google या Apple को लिंक किया है, तो उस प्रदाता के साथ लॉग इन करें; यदि आप एक मौजूदा स्पेस में शामिल हो रहे हैं, तो आप किसी अन्य डिवाइस से भी जुड़ सकते हैं या अपने स्पेस पासवर्ड या पुनर्प्राप्ति कुंजी के साथ पुनर्प्राप्ति कर सकते हैं।';

  @override
  String get remotePlatformEmailAlreadyRegistered =>
      'यह ईमेल पहले से ही पंजीकृत है. आप सीधे साइन इन करने के लिए स्विच कर सकते हैं.';

  @override
  String get remotePlatformSwitchToLogin => 'साइन इन करें';

  @override
  String get syncFailureUnavailable =>
      'वर्तमान में सिंक्रनाइज़ सेवा तक पहुंच नहीं सका. अपने नेटवर्क की जाँच करें और फिर से कोशिश करें. कैश किए गए डेटा इस डिवाइस पर रखा जाता है.';

  @override
  String get syncFailureNetwork =>
      'नेटवर्क कनेक्शन सिंक्रनाइज़ करने के दौरान विफल रहा है. अपने नेटवर्क की जाँच करें और फिर से कोशिश करें.';

  @override
  String get syncFailureAuth =>
      'आपकी सिंक्रनाइज़ सत्र समाप्त हो गई है या सत्यापन की आवश्यकता है. कृपया इस डिवाइस को लॉग इन करें या फिर से सत्यापित करें.';

  @override
  String get syncContinueLocal => 'स्थानीय / कैश मीडिया के साथ जारी रखें';

  @override
  String get spaceNotJoinedStatus => 'अंतरिक्ष में नहीं';

  @override
  String get pairingApproveAdminRequired =>
      'केवल एक स्पेस व्यवस्थापक उपकरणों को जोड़ सकता है. एक व्यवस्थापक डिवाइस से अनुमोदन करें या अपने स्पेस व्यवस्थापक से मदद के लिए पूछें.';

  @override
  String get pairingScanUnsupportedTv =>
      'QR स्कैन TV उपकरणों पर उपलब्ध नहीं है. नीचे मैनुअल रूप से जोड़ने कोड दर्ज करें.';

  @override
  String get pairingScanUnsupportedPlatform =>
      'QR स्कैन इस प्लेटफ़ॉर्म पर समर्थित नहीं है. नीचे पैकिंग कोड को मैन्युअल रूप से दर्ज करें.';

  @override
  String get pairingScanErrorPermission =>
      'सिस्टम सेटिंग्स में कैमरा पहुंच की अनुमति दें, नीचे एक QR छवि चुनें, या मैनुअल रूप से जोड़ने कोड दर्ज करने के लिए वापस जाएं।';

  @override
  String get pairingScanErrorUnsupported =>
      'इस डिवाइस या सिम्युलेटर पर कोई उपयोगी कैमरा पता नहीं लगाया गया है. नीचे एक QR छवि चुनें, या पैकिंग कोड को मैन्युअल रूप से दर्ज करने के लिए वापस जाएं.';

  @override
  String get pairingScanBackToManual =>
      'वापस जाएं ताकि आप कोड को मैन्युअल रूप से दर्ज करें';

  @override
  String get syncCoverageSummaryAutoTitle => 'अपने-आप सिंक होता है';

  @override
  String get syncCoverageSummaryAutoBody =>
      'नेटवर्क साझाकरण और मीडिया सर्वर (जेलीफिन, एम्बी, पीलेक्स): कनेक्शन सेटिंग्स, एन्क्रिप्टेड प्रमाणपत्र, लाइब्रेरी कैटलॉग, और दृश्य समूह दृश्य इतिहास।';

  @override
  String get syncCoverageSummaryReloginTitle =>
      'हर डिवाइस पर फिर से साइन इन करें';

  @override
  String get syncCoverageSummaryReloginBody =>
      'क्लाउड ड्राइव अपने खाते और फ़ोल्डर सेटिंग्स को सिंक्रनाइज़ करते हैं, लेकिन साइन-इन अधिकृतता डिवाइस प्रति रहती है।';

  @override
  String get syncCoverageSummaryLocalTitle => 'सिर्फ़ इसी डिवाइस पर रहता है';

  @override
  String get syncCoverageSummaryLocalBody =>
      'इस डिवाइस पर स्थानीय फ़ोल्डर और फ़ाइल कभी अपलोड या सिंक्रनाइज़ नहीं किए जाते हैं।';

  @override
  String get syncCoverageDetailsTitle => 'सिंक की पूरी तालिका और जानकारी';

  @override
  String get syncSpaceRolesPending => 'सिंक की पुष्टि बाकी है';

  @override
  String get spaceRemotePlainIntro =>
      'जब आप घर से दूर हैं तो अपने होम मीडिया पुस्तकालय तक पहुंचें और स्ट्रीमिंग करें. अपने होम सर्वर को कनेक्ट करने के लिए नीचे दिए गए सेटिंग चरणों का पालन करें.';

  @override
  String get spaceRemoteStepDone => 'हो गया';

  @override
  String get spaceRemoteStepPending => 'नहीं किया';

  @override
  String get spaceRemoteBindDoneHint =>
      'यदि आवश्यक हो तो आप एक और कनेक्टर को जोड़ सकते हैं।';

  @override
  String get removeSource => 'स्रोत को हटाएं';

  @override
  String removeSourceTitle(String name) {
    return '\"$name\" के स्रोत को हटाने के लिए?';
  }

  @override
  String get removeSourceWillClearTitle => 'स्थानीय डेटा साफ करने के लिए';

  @override
  String get removeSourceWillKeepTitle => 'अप्रत्याशित रहें';

  @override
  String removeSourceClearConnectionItems(int fileSources) {
    return 'कनेक्शन सेटिंग्स, साइन-इन विवरण, और $fileSources फ़ाइल स्रोत (लिब्रिरी इंडेक्स, प्लेबैक प्रगति, और मीडिया जानकारी)।';
  }

  @override
  String removeSourceActiveWorkNote(int playing, int running) {
    return '$playing सक्रिय प्लेबैक और $running अनुरोध समाप्त हो सकते हैं।';
  }

  @override
  String removeSourceClearFileSourceItems(int count) {
    return 'लाइब्रेरी सूचकांक, फ़ाइल रिकॉर्ड, प्लेबैक प्रगति, और $count लिंक किए गए आइटम के लिए मीडिया जानकारी।';
  }

  @override
  String get removeSourceKeepFilesDetail =>
      'आपके डिवाइस, NAS, मीडिया सर्वर या क्लाउड स्टोरेज पर मूल फ़ाइलों को हटाया नहीं जाएगा।';

  @override
  String get sourceCommonSection => 'सामान्य स्रोत';

  @override
  String get scopeOverlapTitle => 'फ़ोल्डर रेंज Overlaps';

  @override
  String scopeOverlapExact(String name, String path) {
    return 'पहले से ही \"$name\" ($path) के रूप में जोड़ा गया है।';
  }

  @override
  String scopeOverlapCoveredBy(String name, String path) {
    return 'पहले से ही मास्टर फ़ोल्डर \"$name\" ($path) द्वारा कवर किया गया है।';
  }

  @override
  String scopeOverlapCovers(String name, String path) {
    return 'इसमें पहले से ही जोड़ा गया उपमैप \"$name\" ($path) शामिल है।';
  }

  @override
  String scopeOverlapMore(int count) {
    return '$count और अधिक अधिग्रहण फ़ोल्डर';
  }

  @override
  String get scopeOverlapReuse => 'मौजूदा का पुनः उपयोग';

  @override
  String get scopeOverlapAdjust => 'चयन को समायोजित करें';

  @override
  String get scopeOverlapContinue => 'किसी भी तरह से आयात';

  @override
  String get scanProgressTitle => 'स्कैन फ़ोल्डर';

  @override
  String get scanProgressDoneTitle => 'पूर्ण स्कैन';

  @override
  String get scanProgressFailedTitle => 'स्कैन विफल रहा';

  @override
  String get scanProgressScanningHint =>
      'वीडियो दिखाई देते हैं जैसे वे पाए जाते हैं. आप अब ब्राउज़ करना शुरू कर सकते हैं या पृष्ठभूमि में जारी रख सकते हैं.';

  @override
  String get scanProgressDoneEmptyHint =>
      'इस फ़ोल्डर में अभी तक कोई समर्थित वीडियो फ़ाइल नहीं मिली है।';

  @override
  String get scanProgressStartBrowsing => 'ब्राउज़िंग शुरू करें';

  @override
  String get scanProgressContinueInBackground => 'पृष्ठभूमि में जारी रखें';

  @override
  String get localChangeFolder => 'बदलें फ़ोल्डर';

  @override
  String get localSelectedFolderLabel => 'चुने हुए फ़ोल्डर';

  @override
  String get localFolderPickCancelled =>
      'फ़ोल्डर चयन रद्द कर दिया गया है. एक फ़ोल्डर का चयन करने के लिए ऊपर टैप करें.';

  @override
  String get localFolderPermissionDenied =>
      'इस फ़ोल्डर का ऐक्सेस नहीं मिला। सिस्टम सेटिंग में स्टोरेज का ऐक्सेस दें और फिर कोशिश करें।';

  @override
  String get localFolderNoVideos =>
      'इस फ़ोल्डर में कोई समर्थित वीडियो फ़ाइलें नहीं मिलीं. आप बाद में एक और फ़ोल्डर चुन सकते हैं या वीडियो जोड़ सकते हैं.';

  @override
  String get cloudSignInHelpOneDrive =>
      'केवल पढ़ने के लिए एक्सेस. नीचे दिए गए रूट फ़ोल्डर का चयन करें. OneDrive को पूरी तरह से बंद करने के लिए, अपने Microsoft खाते की अनुमतिओं में भी इस ऐप को हटाएं.';

  @override
  String get cloudSignInHelpGoogleDrive =>
      'केवल पढ़ने के लिए Google ड्राइव तक पहुंच. साइन इन करने के बाद नीचे के रूट फ़ोल्डर का चयन करें. पहुंच को पूरी तरह से रद्द करने के लिए, अपने Google खाते की अनुमतिओं में इस ऐप को भी हटा दें.';

  @override
  String get cloudSignInHelpDropbox =>
      'बस पढ़ने के लिए Dropbox तक पहुंच. साइन इन करने के बाद नीचे दिए गए रूट फ़ोल्डर का चयन करें. पहुंच को पूरी तरह से रद्द करने के लिए, अपने Dropbox Connected Apps सेटिंग्स में भी इस ऐप को हटा दें.';

  @override
  String get cloudDisconnectHelpOneDrive =>
      'स्थानीय मान्यताओं को साफ करता है और OneDrive अनुरोधों को रोकता है. इस एप्लिकेशन को अपने Microsoft खाते की अनुमतिओं में भी हटाएं ताकि प्लेटफॉर्म अनुदान रद्द हो सके.';

  @override
  String get cloudDisconnectHelpGoogleDrive =>
      'स्थानीय मान्यताओं को साफ करता है और Google ड्राइव अनुरोधों को रोकता है. इसके अलावा, प्लेटफार्म अनुदान को रद्द करने के लिए अपने Google खाते की अनुमतिओं में इस ऐप को भी हटाएं.';

  @override
  String get cloudDisconnectHelpDropbox =>
      'स्थानीय मान्यताओं को साफ करता है और Dropbox अनुरोधों को रोकता है. इस ऐप को अपने Dropbox Connected Apps सेटिंग्स में भी हटाएं ताकि प्लेटफॉर्म अनुदान रद्द हो सके.';

  @override
  String get cloudAuthStatusUnauthorized => 'अनुमति नहीं';

  @override
  String get cloudAuthStatusAuthorizing => 'अनुमति...';

  @override
  String get cloudAuthStatusAuthorized => 'अनुमति';

  @override
  String get cloudAuthStatusExpired => 'समाप्त या रद्द';

  @override
  String get cloudReauthorizeAction => 'पुनः अनुमति';

  @override
  String cloudAuthorizedAccount(String account) {
    return 'पदों की संख्या: $account';
  }

  @override
  String get cloudFolderSelectPrompt =>
      'अनुमति पूरी हो गई है. एक्सेस को सीमित करने के लिए नीचे एक फ़ोल्डर का चयन करें, या सभी फ़ाइलों का उपयोग करने के लिए अब सहेजें.';

  @override
  String get cloudUseAllFiles => 'सभी फ़ाइलों का उपयोग करें (root)';

  @override
  String get webdavPresetRequiredAccountHelp =>
      'इस WebDAV सेवा के लिए खाता दर्ज करें. Enter the account for this WebDAV service.';

  @override
  String get webdavPresetRequiredPasswordHelp => 'WebDAV ऐप पासवर्ड दर्ज करें।';

  @override
  String webdavPresetUrlExample(String url) {
    return 'उदाहरण URL: $url';
  }

  @override
  String get webdavPresetCredentialsRequired =>
      'WebDAV उपयोगकर्ता नाम और पासवर्ड दर्ज करें।';

  @override
  String get s3AccessModeLabel => 'पहुंच के तरीके';

  @override
  String get s3ModeCredentials => 'लॉगिन की जानकारी';

  @override
  String get s3ModePublic => 'सार्वजनिक पहुंच';

  @override
  String get s3ModeCredentialsHelp =>
      'अनुरोधों पर हस्ताक्षर करने के लिए एक्सेस कुंजी ID और गुप्त एक्सेस कुंजी की आवश्यकता होती है।';

  @override
  String get s3ModePublicHelp =>
      'सार्वजनिक रूप से पढ़ने वाले बैकेट के लिए. कोई एक्सेस कुंजी की आवश्यकता नहीं है या भेजा जाता है.';

  @override
  String get s3AccessKeyHelp => 'अपने S3 खाते या IAM उपयोगकर्ता की पहचान करें।';

  @override
  String get s3SecretKeyHelp =>
      'अनुरोधों पर हस्ताक्षर करने के लिए उपयोग की जाने वाली निजी पहुंच कुंजी (अनु आवश्यक)';

  @override
  String get s3AccessKeyRequired => 'प्रवेश कुंजी ID दर्ज करें।';

  @override
  String get s3SecretKeyRequired => 'गुप्त एक्सेस कुंजी दर्ज करें।';

  @override
  String get plexSignedInAccount => 'Plex Account के बारे में टिप्पणियाँ';

  @override
  String get plexConnectDisabledSignIn =>
      'पहले अपने Plex खाते में लॉग इन करें और कनेक्शन को सक्षम करने के लिए।';

  @override
  String get plexConnectDisabledSelectServer =>
      'कनेक्शन को सक्षम करने के लिए ऊपर एक Plex सर्वर का चयन करें।';

  @override
  String get plUnmute => 'अविवाहित';

  @override
  String get plErrorNetworkTitle => 'नेटवर्क कनेक्शन विफल';

  @override
  String get plErrorNetworkHint =>
      'अपने नेटवर्क या सर्वर कनेक्शन की जाँच करें और फिर से कोशिश करें।';

  @override
  String get plErrorAuthTitle => 'पंजीकरण समाप्त हो गया है या पहुंच अस्वीकृत';

  @override
  String get plErrorAuthHint =>
      'इस स्रोत में फिर से लॉग इन करें या अपनी फ़ाइल अनुमतिओं की जाँच करें।';

  @override
  String get plErrorNotFoundTitle => 'फ़ाइल नहीं मिला';

  @override
  String get plErrorNotFoundHint =>
      'फ़ाइल को स्थानांतरित किया जा सकता है, नाम बदल दिया गया है, या हटा दिया गया है. एक अन्य स्रोत का चयन करने के लिए वापस जाएं.';

  @override
  String get plErrorFormatTitle => 'समर्थित प्रारूप या कोडेक';

  @override
  String get plErrorFormatHint =>
      'यह प्लेयर वीडियो प्रारूप को डिकोड नहीं कर सकता है. एक अन्य संस्करण का प्रयास करें या निदान चलाएं.';

  @override
  String get plErrorFallbackHint =>
      'आप प्लेबैक को फिर से चला सकते हैं, स्रोतों को बदलने के लिए विवरण पर लौट सकते हैं, या निदान चला सकते हैं।';

  @override
  String get plErrorBackToDetail => 'वापस विवरण में';

  @override
  String get extVideoSearchEntry => 'बाहरी वीडियो खोज';

  @override
  String get extDownloadTasksTitle => 'वीडियो डाउनलोड कार्यों';

  @override
  String get extDownloadTasksEmpty =>
      'अब तक कोई वीडियो डाउनलोड नहीं किया गया है।';

  @override
  String get extCreateDownloadTask => 'Download task बनाएं';

  @override
  String get extTransferAwaitingPath =>
      'परिवहन पूरा किया गया है, एक सुलभ मार्ग की प्रतीक्षा करते हैं';

  @override
  String get extTransferPlayNow => 'अब खेलें';

  @override
  String get extTransferAddToLibrary => 'पुस्तकालय में जोड़ें';

  @override
  String get extTransferViewDetails => 'विवरण';

  @override
  String get extTransferTargetSource => 'लक्ष्य स्रोत';

  @override
  String get extTransferTargetFolder => 'लक्ष्य फ़ोल्डर';

  @override
  String get aiStageConnecting => 'कनेक्शन';

  @override
  String get aiStageDownloading => 'डाउनलोड करें';

  @override
  String get aiStageWriting => 'लिखना';

  @override
  String get aiStageComplete => 'पूरा किया';

  @override
  String get assistantAdvancedSettingsHint =>
      'चैट मॉडल और वॉयस ट्रांसक्रिप्शन स्वतंत्र रूप से कॉन्फ़िगर किए जाते हैं।';

  @override
  String get advancedModeCloud => 'वर्तमान: Cloud सेवा';

  @override
  String advancedModeCustom(String model) {
    return 'वर्तमान: कस्टम API · $model';
  }

  @override
  String get aiTabCustomApi => 'कच्चे माल API';

  @override
  String get aiEnableCustomApi => 'अनुकूलन सक्षम करें API';

  @override
  String get aiSettingsApplied => 'बचाया और सक्रिय।';

  @override
  String get statusBuiltInSupported => 'निर्माण में';

  @override
  String get statusInstanceConfigured => 'कनेक्शन सेटिंग';

  @override
  String get statusNoInstanceConfigured => 'कोई कनेक्शन';

  @override
  String get statusCurrentlyAvailable => 'अब उपलब्ध';

  @override
  String get plgLocalModelNotInstalled => 'स्थानीय मॉडल स्थापित नहीं किया गया';

  @override
  String get plgInstallOrConfigure => 'स्थापित करें / Configure';

  @override
  String get asrProtocolOpenAiHint =>
      'सेवा का URL और मॉडल ज़रूरी हैं। यह /audio/transcriptions इस्तेमाल करता है। स्वयं होस्ट किए गए सर्वर के लिए API कुंजी वैकल्पिक है।';

  @override
  String get asrProtocolOpenPlayXHint =>
      'सेवा का URL और मॉडल ज़रूरी हैं। यह OpenPlayX के /v1/capabilities और /v1/transcription-jobs API इस्तेमाल करता है।';

  @override
  String get asrServiceModelRequired => 'एक मॉडल नाम दर्ज करें।';

  @override
  String get asrServiceLanguageInvalid =>
      '\'auto\' या एक 2-3 अक्षर भाषा कोड (उदाहरण के लिए zh, en) दर्ज करें।';

  @override
  String get asrServiceTestOk =>
      'कनेक्शन जाँच सफल रही। लागू करने के लिए «सेव करें» दबाएँ।';

  @override
  String get asrServiceTestUnauthorized =>
      'पहचान की पुष्टि विफल रही। ऐक्सेस टोकन जाँचें।';

  @override
  String get asrServiceTestModelMissing =>
      'कनेक्ट, लेकिन निर्दिष्ट मॉडल इस सेवा पर उपलब्ध नहीं है।';

  @override
  String get asrServiceTestUnreachable =>
      'आप URL और नेटवर्क की जांच नहीं कर सकते।';

  @override
  String get asrServiceTestTimeout => 'कनेक्शन का समय खत्म हो गया।';

  @override
  String get asrServiceTestTlsFailed => 'TLS सर्टिफ़िकेट की पुष्टि विफल रही।';

  @override
  String get asrServiceTestFailed =>
      'कनेक्शन परीक्षण विफल रहा है. प्रोटोकॉल, URL, और मान्यताओं की जांच करें.';

  @override
  String get asrModeReady => 'तैयार';

  @override
  String get asrModeNeedDownload => 'मॉडल डाउनलोड करना ज़रूरी है';

  @override
  String get asrModeNeedConfig => 'सेवा का सेटअप ज़रूरी है';

  @override
  String get pluginSetupSteps => 'कदम उठाएं';

  @override
  String get tmdbGoogleSignIn => '1. Google के साथ TMDB पर लॉग इन करें';

  @override
  String get tmdbGoogleSignInHint =>
      'अपने ब्राउज़र में लॉग इन करें, फिर यहां वापस जाएं. यदि आप पहले से ही लॉग इन कर रहे हैं तो इस चरण को छोड़ दें.';

  @override
  String get tmdbRequestToken => '2. टोकन का अनुरोध करें और कॉपी करें';

  @override
  String get tmdbRequestTokenHint =>
      'TMDB API सेटिंग्स खोलें और अपने API Read Access Token को कॉपी करें जब यह उपलब्ध हो।';

  @override
  String get tmdbPasteToken => '3. टोकन का उपयोग करें और चेक करें';

  @override
  String get tmdbPasteTokenHint =>
      'इसे ऊपर के TMDB Read Access Token फ़ील्ड में डालें, फिर Verify and Save चुनें।';

  @override
  String get tmdbTabCustomToken => 'कस्टम टोकन (Direct)';

  @override
  String get tmdbEnableCustomToken => 'Custom Token को सक्षम करें';

  @override
  String get followSystemOrientationDescription =>
      'जब बंद हो जाता है, तो ऑटो-रोटिंग के बजाय प्लेसमेंट वर्तमान स्क्रीन ओरिएंटेशन में रहता है; आप अभी भी प्लेसमेंट में मैन्युअल रूप से रोटेशन कर सकते हैं।';

  @override
  String get videoCacheEmptyHint => 'वीडियो कैश खाली है।';

  @override
  String videoCacheClearedDetail(String freed, String remaining) {
    return '$freed खाली किया गया, $remaining बाकी है।';
  }

  @override
  String get subtitleDefaultLanguageDescription =>
      'यह सिर्फ़ सबटाइटल के अपने-आप चुने जाने पर लागू होता है। «सिस्टम» डिवाइस की भाषा इस्तेमाल करता है। मेल न मिलने पर ज़रूरी या डिफ़ॉल्ट ट्रैक चुना जाता है। कोई ऐसा ट्रैक न होने पर सबटाइटल बंद रहते हैं।';

  @override
  String get subtitleSizePreviewLabel => 'झलक';

  @override
  String get subtitleSizePreviewSample => 'सबटाइटल का प्रीव्यू';

  @override
  String get updateAppTitle => 'App अपडेट';

  @override
  String get updateNotChecked => 'नए संस्करणों की जांच करने के लिए टैप करें।';

  @override
  String get userFeedbackContextTitle => 'निदान संदर्भ';

  @override
  String get userFeedbackDraftRestored =>
      'प्रोजेक्ट संरक्षित किया गया है. यह प्रस्तुत करने के बाद स्पष्ट हो जाएगा।';

  @override
  String get diagHealthyWithOthers =>
      'चेक किए गए आइटम स्वस्थ हैं; कुछ आइटम चेक नहीं किए गए हैं या कॉन्फ़िगर नहीं किए गए हैं।';

  @override
  String get diagNoCheckedItems =>
      'अभी तक कोई सत्यापित स्वस्थ आइटम नहीं हैं; कुछ आइटम अनचेक या कॉन्फ़िगर नहीं किए गए हैं।';

  @override
  String diagCountHealthy(int count) {
    return 'ठीक · $count';
  }

  @override
  String diagCountIssues(int count) {
    return 'समस्याएँ · $count';
  }

  @override
  String diagCountUnknown(int count) {
    return 'नकली $count';
  }

  @override
  String diagCountUnconfigured(int count) {
    return 'नहीं बनाया गया $count';
  }

  @override
  String get diagVerifyAllSources => 'सभी स्रोतों की जांच करें';

  @override
  String diagVerifyingSourcesProgress(int completed, int total) {
    return '$completed / $total की जांच करें।';
  }

  @override
  String get diagExternalServices => 'स्थापित बाहरी सेवाएं';

  @override
  String get remotePlatformLoginOrRegister =>
      'ईमेल से साइन इन करें या खाता बनाएँ';

  @override
  String get remotePlatformNetworkRetry =>
      'नेटवर्क उपलब्ध नहीं है. अपने कनेक्शन की जाँच करें और फिर से कोशिश करें.';

  @override
  String syncSpaceExpiresIn(String remaining) {
    return 'कोड $remaining में समाप्त हो जाता है. कोई भी डेटा तब तक साझा नहीं किया जाता है जब तक कि मौजूदा डिवाइस इसे अनुमोदित न करे.';
  }

  @override
  String get syncSpaceExpiresFallback =>
      'पेयरिंग कोड सीमित समय के लिए मान्य है। मौजूदा डिवाइस से अनुमति मिलने तक कोई डेटा साझा नहीं होगा।';

  @override
  String get welcomeSyncRecoveryTitle =>
      'स्पेस सिंक्रनाइज़र को फिर से शुरू करें';

  @override
  String get welcomeSyncRecoveryAction => 'Retry Sync पुनर्प्राप्ति';

  @override
  String get spacePasswordSpaceIdRequired =>
      'कृपया अंतरिक्ष ID में प्रवेश करें।';

  @override
  String get sourceVerifyAction => 'जांचें';

  @override
  String get sourceRepairAction => 'ठीक करें';

  @override
  String get browseFullPathTitle => 'पूरा रास्ता';

  @override
  String get browseViewFullPath => 'पूरा रास्ता देखें';

  @override
  String get savedConnectionIndexOnlyHelp =>
      'एक फ़ोल्डर का चयन करने के लिए एक सहेजे गए कनेक्शन का चयन करें. स्कैन केवल एक इंडेक्स बनाता है और आपके फ़ाइलों को डाउनलोड या संशोधित नहीं करता है.';

  @override
  String scanScopeCurrentTarget(String path) {
    return 'लक्ष्य मार्ग: $path';
  }

  @override
  String get smbUnsupportedPortInline =>
      'वर्तमान में केवल मानक SMB पोर्ट 445 का समर्थन किया जाता है. अनुकूलित पोर्ट को हटा दें, उदाहरण के लिए 192.168.1.10 या smb://192.168.1.10/movies।';

  @override
  String get remoteRelayLastCheck => 'रिलीज स्टेट चेक';

  @override
  String remoteRelayLastCheckedAt(String time) {
    return 'अंतिम चेक: $time';
  }

  @override
  String get remoteRelayNotChecked =>
      'अभी तक चेक नहीं किया गया है. रिले की स्थिति की जांच करने के लिए अद्यतन करें.';

  @override
  String get remoteRelayUnconfigured =>
      'रिले इस स्पेस के लिए कॉन्फ़िगर नहीं किया गया है।';

  @override
  String get remoteRelayCheckFailed =>
      'जाँच विफल रही। फिर कोशिश करने के लिए रीफ़्रेश करें।';

  @override
  String billingRelayRemaining(String amount) {
    return '$amount GB बाकी';
  }

  @override
  String get homeSyncOfflineLocalEmpty =>
      'आपकी जगह कनेक्ट रहती है—आप खेलने के लिए एक स्थानीय वीडियो फ़ाइल खोल सकते हैं।';

  @override
  String get librarySearchNoResultsHint =>
      'एक अलग कुंजी शब्द की कोशिश करें या अपनी पुस्तकालय को ब्राउज़ करने के लिए खोज को साफ़ करें।';

  @override
  String get libraryBrowseAllMovies => 'सभी फ़िल्में';

  @override
  String get libraryBrowseAllShows => 'सभी टीवी शो';

  @override
  String get libraryBrowseUnwatched => 'नहीं देखे गए';

  @override
  String get libraryBrowseByGenre => 'शैली के अनुसार';

  @override
  String get libraryBrowseByYear => 'वर्ष के अनुसार';

  @override
  String get libraryBrowseSearch => 'खोजें';

  @override
  String get libraryBrowseByScore => 'रेटिंग के अनुसार';

  @override
  String get libraryBrowseByAge => 'आयु रेटिंग के अनुसार';

  @override
  String get libraryBrowseAllAges => 'सभी आयु';

  @override
  String get librarySearchClear => 'खोज मिटाएँ';

  @override
  String get detailPlayFromBeginning => 'शुरुआत से खेलने के लिए';

  @override
  String get extDownloadConfirmTitle => 'Download Task की पुष्टि करें';

  @override
  String get extDownloadTargetVideo => 'लक्ष्य वीडियो';

  @override
  String get extDownloadSummary => 'कार्य संक्षिप्त';

  @override
  String get extDownloadSubmit => 'डाउनलोड शुरू करें';

  @override
  String get extDownloadCreateFailed =>
      'डाउनलोड कार्य नहीं बना सकता है. सेटिंग्स की जाँच करें और फिर से कोशिश करें.';

  @override
  String get extStatusNeedsAuth => 'आवश्यक अनुमति';

  @override
  String get extStatusConnectFailed => 'कनेक्शन विफल रहा';

  @override
  String get extStatusUnknown => 'अज्ञात स्थिति';

  @override
  String get aiToolsExpandDetails => 'उन्नत AI उपकरण विवरण दिखाएं';

  @override
  String get aiToolsCollapseDetails => 'उन्नत AI उपकरण विवरण छुपाएं';

  @override
  String detailViewAllSeasonEpisodes(String season, int count) {
    return '$season में सभी $count देखें';
  }

  @override
  String get aiTestBeforeSaveHint =>
      'आप पहले कनेक्शन का परीक्षण कर सकते हैं. परीक्षण स्वचालित रूप से सहेजता नहीं है—सहेजें लागू करने के लिए टैप करें.';

  @override
  String get statusConnectionUnverified => 'अनियंत्रित कनेक्शन';

  @override
  String get diagSourceNotVerified =>
      'अभी तक पुष्टि नहीं हुई · कनेक्शन की जाँच करने के लिए पुष्टि पर टैप करें';

  @override
  String get diagSourceNotVerifiedRemote =>
      'अभी तक सत्यापित नहीं किया गया · अगले एक्सेस पर स्वचालित रूप से सत्यापित';

  @override
  String get diagSourceLastOk =>
      'अंतिम पहुंच सफल हुई · इस सत्र में फिर से सत्यापित नहीं किया गया';

  @override
  String get diagSourceLastFailed =>
      'अंतिम कनेक्शन विफल हुआ · फिर से चेक करने के लिए जाँच करें टैप करें';

  @override
  String diagBatchVerifySummary(int healthy, int issues) {
    return 'अंतिम बैच चेक: $healthy स्वस्थ, $issues समस्याओं के साथ';
  }

  @override
  String get plPrefBack => 'पीछे जाने की अवधि';

  @override
  String get plPrefForward => 'आगे जाने की अवधि';

  @override
  String get plPrefDoubleTap => 'बाईं या दाईं ओर डबल-टैप';

  @override
  String get plPrefSameAsButtons => 'बटनों के समान';

  @override
  String get plPrefSwipe => 'वीडियो पर स्वाइप';

  @override
  String get plPrefSwipeHint =>
      'समय बदलने के लिए दाएँ-बाएँ, चमक और आवाज़ के लिए ऊपर-नीचे। बंद होने पर टाइमलाइन और डिवाइस के अपने नियंत्रण इस्तेमाल करें।';

  @override
  String get plPrefBoost => 'तेज़ चलाने के लिए वीडियो दबाए रखें';

  @override
  String get plPrefBoostTv => 'तेज़ चलाने के लिए OK दबाए रखें';

  @override
  String get plPrefBoostHint =>
      'छोड़ने पर सामान्य गति लौट आती है। गति बटन हमेशा काम करता है।';

  @override
  String get plPrefWindowControls => 'विंडो में नियंत्रण';

  @override
  String get plPrefFullscreenControls => 'पूर्ण स्क्रीन में नियंत्रण';

  @override
  String get plPrefControlsAnywhere => 'माउस हिलाने पर';

  @override
  String get plPrefControlsEdge => 'ऊपरी या निचले किनारे के पास';

  @override
  String get plPrefCenterButtons => 'वीडियो के बीच में प्लेबैक बटन';

  @override
  String get plPrefCenterButtonsHint =>
      'बंद होने पर चलाने, रोकने और आगे-पीछे जाने के बटन नीचे की पट्टी में रहते हैं।';

  @override
  String get plPrefEdgeProgress => 'पतली प्रगति रेखा';

  @override
  String get plPrefEdgeProgressHint =>
      'नियंत्रण छिपे होने पर वीडियो के नीचे दिखती है।';

  @override
  String get plPrefClickPause => 'रोकने या चलाने के लिए वीडियो पर क्लिक';

  @override
  String get plPrefClickPauseHint =>
      'बंद होने पर क्लिक नियंत्रण दिखाता या छिपाता है।';

  @override
  String get plPrefDigitSeek => 'अंक कुंजियों से आगे-पीछे जाएँ';

  @override
  String get plPrefDigitSeekHint => '0–9 वीडियो के 0% – 90% पर ले जाते हैं।';

  @override
  String get plPrefResumeRewind => 'फिर से शुरू करने पर पीछे जाएँ';

  @override
  String get plPrefResumeRewindHint =>
      'देखने के इतिहास से जारी रखने पर वीडियो पिछली जगह से थोड़ा पहले शुरू होता है। पॉज़ के बाद चलाने पर लागू नहीं।';

  @override
  String get plPrefHideDelay => 'नियंत्रण छिपाने का समय';

  @override
  String get plPrefTvDirect => 'प्लेबैक को सीधे नियंत्रित करें';

  @override
  String get plPrefTvDirectHint =>
      'नियंत्रण छिपे होने पर बायाँ और दायाँ बटन पीछे-आगे ले जाते हैं और OK रोकता या चलाता है। बंद होने पर ये बटन पहले नियंत्रण दिखाते हैं।';

  @override
  String get plPrefTvFastJump => 'तेज़ स्किप';

  @override
  String get plPrefTvFastJumpHint =>
      'बायाँ या दायाँ बटन दबाए रखने पर हर कदम, और रिमोट के रिवाइंड व फ़ास्ट-फ़ॉरवर्ड बटन।';

  @override
  String get plPrefResetMessage =>
      'केवल इस पेज के प्लेबैक नियंत्रण रीसेट होंगे। सबटाइटल और अन्य सेटिंग नहीं बदलेंगी।';

  @override
  String get plChapters => 'अध्याय';

  @override
  String plChapterNumber(int number) {
    return 'अध्याय $number';
  }

  @override
  String get plDiscTitles => 'टाइटल';

  @override
  String plDiscTitleNumber(int number) {
    return 'टाइटल $number';
  }

  @override
  String get plDiscMenu => 'डिस्क मेन्यू';

  @override
  String get plEnhancement => 'चित्र सुधार';

  @override
  String get plEnhancementStandard => 'मानक';

  @override
  String get plEnhancementMovie => 'अपस्केलिंग (फ़िल्म)';

  @override
  String get plEnhancementAnime => 'अपस्केलिंग (ऐनिमेशन)';

  @override
  String get plEnhancementHint =>
      'SDR वीडियो के लिए। अपस्केलिंग कम रिज़ॉल्यूशन पर सबसे उपयोगी है और अधिक बैटरी लेती है। फ़्रेम छूटने पर हल्का मोड इस्तेमाल होता है।';

  @override
  String get plHighlights => 'HDR हाइलाइट';

  @override
  String get plHighlightsHint =>
      'SDR वीडियो में लैंप, सूरज और चमक को अधिक चमकीला दिखाता है। स्क्रीन की चमक ज़्यादा होने पर असर कम होता है; अधिक बैटरी लेता है।';

  @override
  String plEnhancementActive(String mode) {
    return 'अभी उपयोग में: $mode';
  }

  @override
  String get plDeinterlace => 'डीइंटरलेसिंग';

  @override
  String get plDeinterlaceAuto => 'स्वचालित';

  @override
  String get plPreviousChapter => 'पिछला अध्याय';

  @override
  String get plNextChapter => 'अगला अध्याय';

  @override
  String get plEpisodes => 'एपिसोड';

  @override
  String get plPreviousEpisode => 'पिछला एपिसोड';

  @override
  String get plNextEpisode => 'अगला एपिसोड';

  @override
  String get plListSearch => 'खोजें';

  @override
  String get plListNoMatch => 'कोई मिलान नहीं';

  @override
  String get plShortcutPercent => '0% – 90% पर जाएँ';

  @override
  String get plKeyHint =>
      'कोई कमांड चुनें, फिर उसकी नई कुंजी दबाएँ: कोई अक्षर या चिह्न, अकेले या Shift के साथ। Esc से रद्द करें। दूसरे कमांड की कुंजियाँ नहीं ली जा सकतीं।';

  @override
  String get plKeyPress => 'कुंजी दबाएँ…';

  @override
  String plKeyTaken(String key, String command) {
    return '$key “$command” के लिए है। कुंजी नहीं बदली गई।';
  }

  @override
  String plKeyUnusable(String key) {
    return '$key का उपयोग यहाँ नहीं हो सकता। कुंजी नहीं बदली गई।';
  }

  @override
  String get plKeyResetMessage =>
      'प्लेयर के सभी कमांड को उनकी मूल कुंजियाँ वापस मिलेंगी। अन्य सेटिंग नहीं बदलेंगी।';

  @override
  String get onlineSubtitles => 'ऑनलाइन सबटाइटल';

  @override
  String get openSubtitlesTitle => 'ऑनलाइन सबटाइटल (OpenSubtitles)';

  @override
  String get openSubtitlesSummary =>
      'OpenSubtitles.com से सबटाइटल खोजें और डाउनलोड करें';

  @override
  String get openSubtitlesCloudHint =>
      'बिना API कुंजी के तुरंत उपयोग के लिए तैयार। साझा मुफ़्त डाउनलोड सीमा सीमित हो सकती है।';

  @override
  String get openSubtitlesLocalHint =>
      'सीधे कनेक्ट करने के लिए अपनी OpenSubtitles.com API कुंजी का उपयोग करें।';

  @override
  String get openSubtitlesApiKey => 'API कुंजी';

  @override
  String get openSubtitlesRequestKey => 'OpenSubtitles API कुंजी बनाएँ';

  @override
  String get openSubtitlesRequestKeyHint =>
      'opensubtitles.com पर साइन इन करें, API Consumers खोलें और एक कंज्यूमर कुंजी बनाएँ।';

  @override
  String get openSubtitlesPasteKey => 'अपनी API कुंजी पेस्ट करें';

  @override
  String get openSubtitlesPasteKeyHint =>
      'ऊपर API कुंजी पेस्ट करें और सत्यापित करें व सहेजें पर टैप करें।';

  @override
  String get openSubtitlesForgetKey => 'सहेजी गई API कुंजी हटाएँ';

  @override
  String get openSubtitlesSearchHint => 'शीर्षक से सबटाइटल खोजें';

  @override
  String get openSubtitlesAllLanguages => 'सभी';

  @override
  String get openSubtitlesEmpty => 'कोई मेल खाने वाला सबटाइटल नहीं मिला।';

  @override
  String get errOpenSubtitlesKeyRequired =>
      'कृपया पहले OpenSubtitles API कुंजी दर्ज करें।';

  @override
  String get errOpenSubtitlesAuth =>
      'OpenSubtitles ने इस API कुंजी को अस्वीकार कर दिया।';

  @override
  String get errOpenSubtitlesNotFound =>
      'OpenSubtitles पर यह सबटाइटल नहीं मिला।';

  @override
  String get errOpenSubtitlesQuotaExceeded =>
      'OpenSubtitles की दैनिक डाउनलोड सीमा पूरी हो गई है। बाद में प्रयास करें या सेटिंग्स में अपनी API कुंजी जोड़ें।';

  @override
  String get errOpenSubtitlesRateLimited =>
      'OpenSubtitles अनुरोधों को सीमित कर रहा है। कृपया थोड़ी देर बाद प्रयास करें।';

  @override
  String get errOpenSubtitlesUnavailable =>
      'OpenSubtitles अस्थायी रूप से अनुपलब्ध है।';
}
