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
      'उपलब्धता इस डिवाइस पर निर्भर करती है।';

  @override
  String get pluginSupportedCapabilities => 'उपलब्ध सुविधाएँ';

  @override
  String get pluginMcpConnectionMethod => 'कनेक्ट करने का तरीका';

  @override
  String get pluginMcpManualTitle => 'कस्टम HTTP / MCP';

  @override
  String get pluginMcpManualSummary => 'सेवा का पता डालें';

  @override
  String get pluginMcpConnectorTitle => 'घर का Connector';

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
  String get pluginMcpDetect => 'सेवा की जाँच करें';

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
      'आवाज़ की रिकॉर्डिंग आपकी सेट की गई सेवा को भेजी जाती है। API कुंजी सिर्फ़ इसी डिवाइस पर रहती है।';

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
      'वेब पर खोजें या किसी खास पेज की सामग्री पढ़ें।';

  @override
  String get aiToolsOpen => 'टूल खोलें';

  @override
  String get aiToolsSettings => 'सेटिंग खोलें';

  @override
  String get aiToolsUse => '“पूछें” में इस्तेमाल करें';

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
  String get themeAppleTv => 'Apple TV';

  @override
  String get themeBlueRadiance => 'नीली आभा';

  @override
  String get themePurpleHaze => 'बैंगनी धुंध';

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
  String get preferenceSaveFailed => 'प्राथमिकताएँ सेव नहीं हो सकीं';

  @override
  String get preferenceSaveRetry =>
      'आपका बदलाव सेव नहीं हुआ। कनेक्शन जाँचें या खाता सिंक में टकराव सुलझाएँ, फिर दोबारा कोशिश करें।';

  @override
  String get manage => 'प्रबंधित करें';

  @override
  String get about => 'OpenPlayX के बारे में';

  @override
  String get aboutDescription =>
      'आपकी मीडिया लाइब्रेरी।\nहर डिवाइस पर देखना जारी रखें।';

  @override
  String get aboutWebsite => 'आधिकारिक वेबसाइट';

  @override
  String get aboutWebsiteOpenFailed => 'OpenPlayX की वेबसाइट नहीं खुल सकी।';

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
  String get welcomeAccount => 'साइन इन करें या खाता बनाएँ';

  @override
  String get welcomeEmail => 'ईमेल से जारी रखें';

  @override
  String get welcomeJoinHint =>
      'स्पेस के एडमिन से कहें कि वे आपका QR कोड स्कैन करके इस डिवाइस को मंज़ूरी दें। खाते की ज़रूरत नहीं है।';

  @override
  String get welcomeShowQr => 'QR कोड दिखाएँ';

  @override
  String get welcomeSkip => 'अभी छोड़ें';

  @override
  String get welcomeBack => 'स्वागत पेज पर वापस जाएँ';

  @override
  String get welcomeSyncRecoveryHint =>
      'यह डिवाइस अब भी स्पेस से जुड़ा है। आप सिंक की फिर कोशिश कर सकते हैं या डिस्कनेक्ट करके शुरू करने का दूसरा तरीका चुन सकते हैं।';

  @override
  String get welcomeWaitingApproval => 'एडमिन की मंज़ूरी का इंतज़ार है';

  @override
  String get welcomePairExpired =>
      'इस QR कोड की समय-सीमा खत्म हो गई है। फिर कोशिश करने के लिए नया कोड लें।';

  @override
  String get welcomePairDeclined =>
      'पेयरिंग का यह अनुरोध खत्म हो गया है। फिर कोशिश करने के लिए नया कोड लें।';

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
      'जो वीडियो आपने पूरे नहीं देखे हैं, वे यहाँ दिखेंगे।';

  @override
  String get recentEmpty =>
      'अभी कोई प्लेबैक इतिहास नहीं है। अपनी लाइब्रेरी या स्रोतों से कोई वीडियो चुनें।';

  @override
  String get rewatch => 'पूरा देखा · फिर चलाएँ';

  @override
  String get libraryOpenFailed => 'लाइब्रेरी नहीं खुल सकी। फिर कोशिश करें।';

  @override
  String get platformUnsupported => 'इस प्लैटफ़ॉर्म पर प्लेबैक उपलब्ध नहीं है।';

  @override
  String get historyUnavailable =>
      'इस प्लेबैक रिकॉर्ड की फ़ाइल उपलब्ध नहीं है।';

  @override
  String get fileUnavailable => 'फ़ाइल उपलब्ध नहीं है';

  @override
  String get historyOpenFailed =>
      'यह आइटम नहीं चल सका। फ़ाइल और उसका स्रोत जाँचें।';

  @override
  String get libraryLoadFailed =>
      'लाइब्रेरी नहीं खुल सकी। वापस जाकर फिर कोशिश करें।';

  @override
  String get createLibrary => 'लाइब्रेरी बनाएँ';

  @override
  String get contentType => 'सामग्री का प्रकार';

  @override
  String get mixed => 'मिली-जुली';

  @override
  String get movie => 'फ़िल्में';

  @override
  String get series => 'सीरीज़';

  @override
  String get homeVideos => 'घरेलू वीडियो';

  @override
  String get audio => 'ऑडियो';

  @override
  String get chooseScopeSource => 'स्कैन करने के लिए कोई स्रोत चुनें';

  @override
  String get addEnabledSource => 'पहले कोई स्रोत जोड़ें और चालू करें।';

  @override
  String get bindFailed =>
      'स्रोत नहीं जुड़ सका। कनेक्शन जाँचें और फिर कोशिश करें।';

  @override
  String get scanFailedRetained =>
      'स्कैन विफल रहा। पहले से जोड़ा गया मीडिया लाइब्रेरी में बना रहेगा। फिर कोशिश करें।';

  @override
  String get localUnavailable => 'स्थानीय फ़ाइल उपलब्ध नहीं है';

  @override
  String get watchedSuffix => ' · पूरा देखा';

  @override
  String get missingOnScan => 'पिछले स्कैन में यह फ़ाइल नहीं मिली';

  @override
  String get verifyOnPlay => 'फ़ाइल की उपलब्धता प्लेबैक के समय जाँची जाती है';

  @override
  String get chooseVersion =>
      'कोई वर्शन चुनें। हर वर्शन की प्लेबैक प्रगति अलग रहती है।';

  @override
  String get season => 'सीज़न';

  @override
  String get episode => 'एपिसोड';

  @override
  String get media => 'मीडिया';

  @override
  String get previousPage => 'पिछला';

  @override
  String get nextPage => 'अगला';

  @override
  String get versionOpenFailed =>
      'यह वर्शन नहीं खुल सका। इसका स्रोत जाँचें या दूसरा वर्शन चुनें।';

  @override
  String get addToLibrary => 'दूसरी लाइब्रेरी में जोड़ें';

  @override
  String get chooseLibrary => 'लाइब्रेरी चुनें';

  @override
  String get correctTitle => 'शीर्षक बदलें';

  @override
  String get continueIncludingHistory =>
      'देखना जारी रखें (लाइब्रेरी से बाहर के आइटम सहित)';

  @override
  String get allLibraries => 'सभी लाइब्रेरी';

  @override
  String get renameLibrary => 'लाइब्रेरी का नाम बदलें';

  @override
  String get addSourceScope => 'स्रोत का दायरा जोड़ें';

  @override
  String get deleteLibrary => 'लाइब्रेरी मिटाएँ';

  @override
  String get deleteLibraryConfirm => 'यह लाइब्रेरी मिटाएँ?';

  @override
  String get deleteLibraryDescription =>
      'इससे लाइब्रेरी मिट जाएगी। आपका मीडिया, मूल फ़ाइलें और पसंदीदा आइटम बने रहेंगे।';

  @override
  String get searchLibrary => 'लाइब्रेरी में खोजें';

  @override
  String get allSources => 'सभी स्रोत';

  @override
  String get allTypes => 'सभी प्रकार';

  @override
  String get video => 'वीडियो';

  @override
  String get allWatchStates => 'देखे और अनदेखे सभी';

  @override
  String get watched => 'पूरा देखा';

  @override
  String get unwatched => 'पूरा नहीं देखा';

  @override
  String get restoreIgnored => 'अगले स्कैन में अनदेखा किए गए आइटम वापस लाएँ';

  @override
  String get sourceNeedsSetup => 'स्रोत का सेटअप ज़रूरी है';

  @override
  String get rescan => 'फिर से स्कैन करें';

  @override
  String get removeBinding => 'फ़ाइल स्रोत हटाएँ';

  @override
  String get removeBindingConfirm => 'यह फ़ाइल स्रोत हटाएँ?';

  @override
  String get createFirstLibrary => 'अपनी पहली लाइब्रेरी बनाएँ';

  @override
  String get noMatchingMedia => 'मेल खाने वाला मीडिया नहीं मिला';

  @override
  String get libraryEmpty =>
      'अभी कोई मीडिया नहीं है। स्कैन करने की जगह चुनें या फिर से स्कैन करें।';

  @override
  String get browseFailed =>
      'ब्राउज़ नहीं हो सका। स्रोत जाँचें और फिर कोशिश करें।';

  @override
  String get scopeDescription =>
      'ऐसा फ़ोल्डर या सर्वर लाइब्रेरी चुनें जिसका ऐक्सेस आपके पास है। स्कैन करने पर मीडिया डाउनलोड हुए बिना आपकी लाइब्रेरी में जुड़ जाता है।';

  @override
  String get parent => 'ऊपर का फ़ोल्डर';

  @override
  String get loadMore => 'और लोड करें';

  @override
  String get rootFolder => 'रूट फ़ोल्डर';

  @override
  String get confirmScanScope => 'इस दायरे को स्कैन करें';

  @override
  String get chooseScanScope => 'स्कैन का दायरा चुनें';

  @override
  String get defaultDescription =>
      'डिफ़ॉल्ट स्रोत तभी लागू होता है जब कोई स्रोत न चुना गया हो। मौजूदा संसाधन अपना मूल स्रोत और खाता बनाए रखते हैं।';

  @override
  String get defaultBrowse => 'ब्राउज़िंग का डिफ़ॉल्ट स्रोत';

  @override
  String get defaultResolve => 'संसाधन खोजने का डिफ़ॉल्ट स्रोत';

  @override
  String get localFolder => 'स्थानीय फ़ोल्डर';

  @override
  String get pickFolderFailed => 'फ़ोल्डर नहीं चुना जा सका। फिर कोशिश करें।';

  @override
  String get pickFolderUnavailable =>
      'इस डिवाइस में सिस्टम का फ़ोल्डर पिकर नहीं है, इसलिए लोकल फ़ोल्डर नहीं जोड़े जा सकते। किसी दूसरे प्रकार का सोर्स इस्तेमाल करें।';

  @override
  String get openBrowserFailed =>
      'ब्राउज़र नहीं खुल सका। फिर कोशिश करने के लिए साइन इन लिंक इस्तेमाल करें।';

  @override
  String get noPlexServers =>
      'इस Plex खाते में ऐसा कोई सर्वर नहीं है जिसका ऐक्सेस आपके पास हो।';

  @override
  String get plexSignInFailed =>
      'Plex में साइन इन नहीं हो सका। फिर कोशिश करें।';

  @override
  String get enterToken => 'कनेक्ट करने के लिए ऐक्सेस टोकन डालें।';

  @override
  String get signInPlexFirst => 'पहले Plex में साइन इन करें और सर्वर चुनें।';

  @override
  String get connectionFormFailed =>
      'कनेक्ट नहीं हो सका। पता और साइन इन की जानकारी जाँचें।';

  @override
  String get hidePassword => 'पासवर्ड छिपाएँ';

  @override
  String get showPassword => 'पासवर्ड दिखाएँ';

  @override
  String get copyPassword => 'पासवर्ड कॉपी करें';

  @override
  String get passwordCopied => 'पासवर्ड कॉपी हो गया';

  @override
  String get address => 'पता';

  @override
  String get addressHint => '192.168.1.10 या https://media.example.com';

  @override
  String get username => 'उपयोगकर्ता नाम';

  @override
  String get guestHelp =>
      'गेस्ट ऐक्सेस के लिए उपयोगकर्ता नाम और पासवर्ड खाली छोड़ दें।';

  @override
  String get password => 'पासवर्ड';

  @override
  String get keepCredentials =>
      'मौजूदा साइन इन बनाए रखने के लिए खाली छोड़ दें।';

  @override
  String get advanced => 'उन्नत';

  @override
  String get port => 'पोर्ट';

  @override
  String get optionalPath => 'पथ (वैकल्पिक)';

  @override
  String get smbPathHint => 'शेयर/वीडियो-फ़ोल्डर';

  @override
  String get serverPathHint => 'उदाहरण के लिए jellyfin; न हो तो खाली छोड़ दें।';

  @override
  String get scanExtensions => 'स्कैन किए जाने वाले फ़ाइल एक्सटेंशन';

  @override
  String get scanExtensionsHelp =>
      'चुनें कि कौन-से फ़ाइल एक्सटेंशन स्कैन करने हैं। छिपी हुई फ़ाइलें छोड़ दी जाती हैं।';

  @override
  String get scanExtensionsAllFiles =>
      'कुछ न चुनने पर हर एक्सटेंशन की फ़ाइलें स्कैन होती हैं।';

  @override
  String get scanExtensionsVideo => 'वीडियो';

  @override
  String get scanExtensionsAudio => 'ऑडियो';

  @override
  String get scanExtensionsCustom => 'कस्टम';

  @override
  String scanExtensionsSelected(int count, int total) {
    return '$total में से $count चुने गए';
  }

  @override
  String get scanExtensionsSelectAll => 'सभी चुनें';

  @override
  String get scanExtensionsSelectNone => 'चयन हटाएँ';

  @override
  String get scanExtensionsAddHint => 'जैसे iso';

  @override
  String get scanExtensionsInvalid =>
      'सिर्फ़ अक्षर, अंक, - और + इस्तेमाल करें। शुरुआत अक्षर या अंक से करें; हर एक्सटेंशन में ज़्यादा से ज़्यादा 16 वर्ण।';

  @override
  String scanExtensionsRemove(String extension) {
    return '$extension हटाएँ';
  }

  @override
  String get scanExtensionsRestoreDefaults => 'डिफ़ॉल्ट पर लौटाएँ';

  @override
  String get optionalDomain => 'वर्कग्रुप (वैकल्पिक)';

  @override
  String get waitingPlex => 'Plex की अनुमति का इंतज़ार है…';

  @override
  String get signInPlex => 'Plex में साइन इन करें';

  @override
  String get signInPlexAgain => 'Plex में फिर साइन इन करें';

  @override
  String get plexBrowserHelp =>
      'अपने ब्राउज़र में Plex में साइन इन करें, फिर सर्वर चुनें।';

  @override
  String get reopenSignIn => 'साइन इन का पेज फिर खोलें';

  @override
  String get server => 'सर्वर';

  @override
  String get manualServer => 'मैन्युअल रूप से कनेक्ट करें';

  @override
  String get serverAddress => 'सर्वर का पता';

  @override
  String get portInAddress => 'कस्टम पोर्ट हो तो उसे पते में शामिल करें।';

  @override
  String get accessToken => 'ऐक्सेस टोकन';

  @override
  String get addSource => 'मीडिया स्रोत जोड़ें';

  @override
  String get editSource => 'मीडिया स्रोत संपादित करें';

  @override
  String get type => 'प्रकार';

  @override
  String get optionalName => 'नाम (वैकल्पिक)';

  @override
  String get chooseFolder => 'फ़ोल्डर चुनें';

  @override
  String get folderAccessHelp =>
      'ऐसा फ़ोल्डर चुनें जिसे ऐक्सेस करने की अनुमति इस ऐप को है।';

  @override
  String get loadSourcesFailed => 'स्रोत लोड नहीं हो सके। फिर कोशिश करें।';

  @override
  String get filePlayFailed => 'यह फ़ाइल नहीं चल सकी।';

  @override
  String get backToParent => 'ऊपर के फ़ोल्डर पर वापस जाएँ';

  @override
  String get disableSourceConfirm => 'मीडिया स्रोत बंद करें?';

  @override
  String get disable => 'बंद करें';

  @override
  String get toggleSourceFailed =>
      'स्रोत की स्थिति नहीं बदली जा सकी। फिर कोशिश करें।';

  @override
  String get connectionFailed => 'कनेक्ट नहीं हो सका।';

  @override
  String get deleteSourceFailed => 'स्रोत नहीं मिटाया जा सका। फिर कोशिश करें।';

  @override
  String get folderEmpty =>
      'इस फ़ोल्डर में ब्राउज़ करने लायक कोई मीडिया नहीं है।';

  @override
  String get addSourceShort => 'स्रोत जोड़ें';

  @override
  String get playerClosed => 'प्लेयर बंद है';

  @override
  String get historySaveFailed =>
      'देखने का इतिहास सेव नहीं हो सका। आप देखना जारी रख सकते हैं।';

  @override
  String get adjustFailed => 'बदलाव नहीं हो सका। फिर कोशिश करें।';

  @override
  String get audioTrack => 'ऑडियो ट्रैक';

  @override
  String get noAudioTracks => 'चुनने के लिए कोई ऑडियो ट्रैक नहीं है';

  @override
  String get plDefaultAudioTrackOnly =>
      'यह टीवी वीडियो का डिफ़ॉल्ट ऑडियो ट्रैक चलाता है';

  @override
  String get subtitleTrack => 'सबटाइटल';

  @override
  String get noSubtitleTracks => 'चुनने के लिए कोई सबटाइटल नहीं है';

  @override
  String get subtitleOff => 'सबटाइटल बंद करें';

  @override
  String numberedSubtitleTrack(int id) {
    return 'सबटाइटल $id';
  }

  @override
  String get playbackCommandFailed => 'यह नहीं चल सका। इसे फिर से खोलकर देखें।';

  @override
  String get openFileFailed => 'फ़ाइल नहीं खुल सकी। फिर से चुनें।';

  @override
  String get stopPlaybackFailed =>
      'प्लेबैक नहीं रुक सका। एक बार फिर वापस जाएँ।';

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
  String get lockControls => 'कंट्रोल लॉक करें';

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
  String get unlockControls => 'कंट्रोल अनलॉक करें';

  @override
  String get saving => 'सेव हो रहा है…';

  @override
  String get loading => 'लोड हो रहा है…';

  @override
  String watchProgress(int position, int duration) {
    return '$duration में से $position मिनट देखे';
  }

  @override
  String metadataProgressLabel(int done, int total) {
    return 'मीडिया की जानकारी खोजी जा रही है $done/$total';
  }

  @override
  String watchedMinutes(int minutes) {
    return ' · $minutes मिनट देखे';
  }

  @override
  String localResource(String progress) {
    return 'स्थानीय फ़ाइल (ऐक्सेस की जाँच चलाते समय होती है)$progress';
  }

  @override
  String setupResource(String progress) {
    return 'स्रोत को सेट अप या चालू करें$progress';
  }

  @override
  String removeBindingDescription(int count) {
    return 'इस स्रोत से $count आइटम जुड़े हैं। इसे हटाने पर केवल यहाँ मिले आइटम के फ़ाइल रिकॉर्ड, प्लेबैक की प्रगति और मीडिया की जानकारी मिट जाएगी। मूल फ़ाइलें बनी रहेंगी।';
  }

  @override
  String disableSourceDescription(int playing, int running) {
    return '$playing चल रहे हैं, $running अनुरोध जारी हैं। चल रहा प्लेबैक पूरा हो सकेगा। यह स्रोत नए अनुरोध लेना बंद कर देगा। सेटिंग, पसंदीदा और बनाई गई फ़ाइलें बनी रहेंगी।';
  }

  @override
  String deleteSourceDescription(int fileSources, int playing, int running) {
    return 'कनेक्शन की सेटिंग, साइन इन की जानकारी और $fileSources फ़ाइल स्रोतों के रिकॉर्ड, प्लेबैक की प्रगति और मीडिया की जानकारी मिट जाएगी। मूल फ़ाइलें बनी रहेंगी। पहले से चल रहे प्लेबैक ($playing) और अनुरोध ($running) पूरे हो सकेंगे।';
  }

  @override
  String deleteNamedSource(String name) {
    return '$name को मिटाएँ?';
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
    return '$speed MB/s';
  }

  @override
  String get plRemoteBadge => 'रिमोट';

  @override
  String get plRemoteBadgeTip =>
      'रिमोट ऐक्सेस से स्ट्रीम हो रहा है। इसमें सर्वर का ट्रैफ़िक खर्च होता है।';

  @override
  String get notVerified => 'अभी जाँच नहीं हुई';

  @override
  String get disabled => 'बंद है';

  @override
  String get pendingApply => 'लागू होना बाकी';

  @override
  String get applied => 'लागू हो गया';

  @override
  String get applyFailed => 'लागू नहीं हो सका';

  @override
  String get credentialsMissing => 'साइन इन ज़रूरी है';

  @override
  String get credentialsReady => 'साइन इन की जानकारी सेव है';

  @override
  String get localSource => 'स्थानीय फ़ोल्डर';

  @override
  String get credentialsUnknown => 'साइन इन की जानकारी की स्थिति अज्ञात';

  @override
  String get screenOrientation => 'स्क्रीन की दिशा';

  @override
  String get orientationSystem => 'सिस्टम के अनुसार';

  @override
  String get orientationPortrait => 'पोर्ट्रेट';

  @override
  String get orientationLandscape => 'लैंडस्केप';

  @override
  String get videoRotation => 'वीडियो घुमाएँ';

  @override
  String get rotationOriginal => 'मूल (0°)';

  @override
  String get sourceReady => 'तैयार';

  @override
  String get sourceConnectionFailed => 'कनेक्शन विफल रहा';

  @override
  String get sourceInitialized => 'कनेक्शन की जाँच के लिए तैयार';

  @override
  String get sourceSaved => 'सेव किया गया · जाँच बाकी है';

  @override
  String get credentialsNotRequired => 'साइन इन की ज़रूरत नहीं है';

  @override
  String get credentialsUnverified =>
      'साइन इन की जानकारी सेव है · जाँच बाकी है';

  @override
  String get credentialsExpiring =>
      'टोकन की समय-सीमा 7 दिनों के अंदर खत्म हो जाएगी';

  @override
  String get credentialsExpired => 'टोकन की समय-सीमा खत्म हो गई';

  @override
  String get credentialsRejected =>
      'पहचान की पुष्टि विफल रही · साइन इन की जानकारी अपडेट करें';

  @override
  String get credentialsVerified => 'कनेक्शन की पुष्टि हो गई';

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
  String get shadPaste => 'पेस्ट करें';

  @override
  String get shadSelectAll => 'सभी चुनें';

  @override
  String get shadDone => 'हो गया';

  @override
  String scanFoundMedia(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n मीडिया फ़ाइलें मिलीं',
      one: '1 मीडिया फ़ाइल मिली',
    );
    return '$_temp0';
  }

  @override
  String get detailOverview => 'सारांश';

  @override
  String get detailCast => 'कलाकार';

  @override
  String get detailDirectors => 'निर्देशक';

  @override
  String seasonLabel(int n) {
    return 'सीज़न $n';
  }

  @override
  String episodeLabel(int n) {
    return 'एपिसोड $n';
  }

  @override
  String get detailNoEpisodes => 'अभी चलाने लायक कोई एपिसोड नहीं है।';

  @override
  String get detailExtras => 'एक्स्ट्रा वीडियो';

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
      'मीडिया की पहचान अपने-आप होती है। TMDB को सिर्फ़ शीर्षक, साल, ID और भाषा भेजी जाती है।';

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
  String get metadataRestore => 'अपने-आप भरा गया मान इस्तेमाल करें';

  @override
  String get metadataArtwork => 'आर्टवर्क चुनें';

  @override
  String get metadataArtworkLocked => 'आर्टवर्क लॉक है';

  @override
  String get metadataReset => 'मिलान रीसेट करें';

  @override
  String get metadataResetDescription =>
      'इससे इंपोर्ट की गई जानकारी और मिलान हट जाएँगे। आपके बदलाव, लॉक किया गया आर्टवर्क और प्लेबैक डेटा बने रहेंगे।';

  @override
  String get metadataClearCache => 'आर्टवर्क कैश मिटाएँ';

  @override
  String get metadataBatch => 'लाइब्रेरी का मेटाडेटा इंपोर्ट करें';

  @override
  String get metadataBatchDone =>
      'लाइब्रेरी का मेटाडेटा इंपोर्ट पूरा हुआ। स्थिति जानने के लिए हर आइटम देखें।';

  @override
  String get metadataUnmatched => 'मेल खाने वाला मेटाडेटा नहीं मिला';

  @override
  String get metadataAwaiting => 'कोई मिलान चुनें';

  @override
  String get metadataCompleted => 'मेटाडेटा सेव हो गया';

  @override
  String get metadataCancelled =>
      'रद्द हुआ या बीच में रुक गया; सेव की गई जानकारी बनी रहेगी';

  @override
  String get metadataBusy => 'मेटाडेटा खोजा जा रहा है…';

  @override
  String get metadataNotStarted => 'पहचान नहीं हुई';

  @override
  String get metadataFailed =>
      'मेटाडेटा नहीं पढ़ा जा सका। मौजूदा मीडिया अब भी उपलब्ध है।';

  @override
  String get metadataConflict =>
      'मीडिया की जानकारी अलग-अलग शीर्षकों की ओर इशारा करती है। सही मिलान चुनें।';

  @override
  String get metadataStale => 'खोज के दौरान जानकारी बदल गई। फिर से खोजें।';

  @override
  String get metadataAuth => 'TMDB का मान्य रीड ऐक्सेस टोकन सेट करें।';

  @override
  String get metadataOffline =>
      'नेटवर्क अनुरोध विफल रहा। इंटरनेट से कनेक्ट होने पर फिर कोशिश करें।';

  @override
  String get metadataPermission =>
      'स्रोत इस अटैचमेंट को पढ़ने की अनुमति नहीं देता।';

  @override
  String get metadataRateLimited =>
      'TMDB के लिए बहुत ज़्यादा अनुरोध हो गए। बाद में फिर कोशिश करें।';

  @override
  String get metadataMissingSource => 'स्रोत फ़ाइल नहीं मिली';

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
      'आपके संदेश, चुना गया संदर्भ और टूल के नतीजे उस मॉडल सेवा को भेजे जाते हैं जिसे आपने सेट किया है।';

  @override
  String get aiWelcome =>
      'मुझसे मीडिया खोजने, देखना जारी रखने या प्लेबैक कंट्रोल करने को कहें। शुरू करने के लिए मॉडल सेट करें।';

  @override
  String get aiYou => 'आप';

  @override
  String get aiToolResult => 'टूल का नतीजा';

  @override
  String get aiConfirmAction => 'इस बदलाव की पुष्टि करें';

  @override
  String get aiApprove => 'मंज़ूरी दें';

  @override
  String get aiInputHint => 'आप क्या देखना चाहते हैं?';

  @override
  String get aiStop => 'जवाब बनाना रोकें';

  @override
  String get aiSend => 'भेजें';

  @override
  String get aiToolFailed => 'टूल का काम पूरा नहीं हुआ';

  @override
  String get aiConfigureFirst =>
      'मॉडल सेटिंग में API URL, मॉडल का नाम और API कुंजी डालें।';

  @override
  String get aiSendFailed =>
      'नहीं भेजा जा सका। इनपुट की लंबाई जाँचें और फिर कोशिश करें।';

  @override
  String get aiCancelled =>
      'जवाब बनाना रोक दिया गया। पूरी हो चुकी कार्रवाइयाँ बनी रहेंगी।';

  @override
  String get aiTimeout =>
      'अनुरोध का समय खत्म हो गया। पूरी हो चुकी कार्रवाइयाँ बनी रहेंगी।';

  @override
  String get aiBudgetReached =>
      'इस बारी की सीमा पूरी हो गई। पूरे हो चुके नतीजे बने रहेंगे।';

  @override
  String get aiProviderFailed =>
      'मॉडल का अनुरोध विफल रहा। अपनी API कुंजी, URL और मॉडल जाँचें।';

  @override
  String get aiInterrupted =>
      'यह पूरा होने से पहले ऐप बंद हो गया। कार्रवाइयाँ दोबारा नहीं चलेंगी।';

  @override
  String aiTokenUsage(int count) {
    return 'सेवा के अनुसार इस्तेमाल हुए टोकन: $count';
  }

  @override
  String get aiModelSettings => 'मॉडल सेटिंग';

  @override
  String get aiProviderDescription =>
      'OpenAI के अनुकूल API। कुंजियाँ सिर्फ़ इसी डिवाइस पर रहती हैं।';

  @override
  String get aiEndpoint => 'API URL';

  @override
  String get aiModel => 'मॉडल का नाम';

  @override
  String get aiApiKey => 'API कुंजी';

  @override
  String get aiKeyRequired => 'API कुंजी डालें';

  @override
  String get aiKeySaved => 'सेव की गई कुंजी बनाए रखने के लिए खाली छोड़ दें';

  @override
  String get aiSaveFailed =>
      'सेव नहीं हो सका। कॉन्फ़िगरेशन और सिस्टम के क्रेडेंशियल स्टोर का ऐक्सेस जाँचें।';

  @override
  String aiExecuting(String name) {
    return '$name चल रहा है…';
  }

  @override
  String get aiAuthenticationFailed =>
      'पहचान की पुष्टि नहीं हो सकी। जाँचें कि API कुंजी और URL एक ही सेवा के हैं।';

  @override
  String get aiRateLimited =>
      'सेवा की अनुरोध सीमा पूरी हो गई। बाद में फिर कोशिश करें।';

  @override
  String get aiRequestRateLimited =>
      'अनुरोध बहुत जल्दी-जल्दी भेजे जा रहे हैं। एक मिनट रुककर फिर कोशिश करें।';

  @override
  String get aiDailyQuotaExceeded =>
      'आज का मुफ़्त कोटा खत्म हो गया। कल फिर कोशिश करें या सेटिंग में अपनी मॉडल सेवा इस्तेमाल करें।';

  @override
  String get aiProviderBusy => 'मॉडल सेवा व्यस्त है। बाद में फिर कोशिश करें।';

  @override
  String get aiProtocolMismatch =>
      'यह API URL या मॉडल इस अनुरोध के साथ काम नहीं करता। कनेक्शन की जाँच के नतीजे देखें।';

  @override
  String get aiTextToolCall =>
      'दोबारा कोशिश के बाद भी मॉडल ने टूल कॉल को टेक्स्ट के रूप में लौटाया। जाँचें कि मॉडल और API में टूल कॉल की सुविधा है या नहीं।';

  @override
  String get metadataAutomaticQueued => 'पहचान के लिए कतार में';

  @override
  String get metadataAutomaticWaitingConfig =>
      'मीडिया की जानकारी अपने-आप खोजने के लिए मान्य TMDB टोकन जोड़ें। लोकल NFO इंपोर्ट और प्लेबैक अब भी उपलब्ध हैं।';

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
  String get nameFileSource => 'इस फ़ाइल स्रोत को नाम दें';

  @override
  String get fileSourceEnable => 'चालू करें';

  @override
  String get fileSourceDisable => 'बंद करें';

  @override
  String get fileSourceDisabled => 'बंद है';

  @override
  String get noFileSources =>
      'अभी कोई फ़ाइल स्रोत नहीं है। अपनी लाइब्रेरी बनाने के लिए कोई फ़ोल्डर जोड़ें।';

  @override
  String get removeFileSourceConfirm => 'यह फ़ाइल स्रोत हटाएँ?';

  @override
  String get libraryEmptyNoMedia =>
      'कोई मीडिया नहीं मिला। फिर से स्कैन करें या फ़ाइलों के नाम जाँचें।';

  @override
  String get chooseFolderDescription =>
      'फ़ाइल स्रोत के रूप में कोई फ़ोल्डर चुनें। स्कैन करने पर मीडिया डाउनलोड हुए बिना आपकी लाइब्रेरी में जुड़ जाता है।';

  @override
  String get confirmFolder => 'यह फ़ोल्डर इस्तेमाल करें';

  @override
  String get libraryNoFileSources =>
      'अभी कोई फ़ाइल स्रोत नहीं है। “स्रोत” में जाकर किसी कनेक्शन में फ़ोल्डर जोड़ें।';

  @override
  String get sourceTabConnections => 'कनेक्शन';

  @override
  String get sourceTabFileSources => 'फ़ाइल स्रोत';

  @override
  String get aiNewChat => 'नई बातचीत';

  @override
  String get aiChatHistory => 'बातचीत';

  @override
  String get aiShowMedia => 'होम की सामग्री दिखाएँ';

  @override
  String get aiExpandChat => 'होम पर बड़ा करें';

  @override
  String get aiLatest => 'सबसे नए पर वापस जाएँ';

  @override
  String get aiDraftNext => 'जवाब आ रहा है। आप अगला संदेश लिख सकते हैं।';

  @override
  String get aiSuggestMedia => 'कोई फ़िल्म खोजने में मेरी मदद करें';

  @override
  String get aiSuggestResume => 'मैंने कहाँ देखना छोड़ा था?';

  @override
  String get aiToolPreparing => 'तैयारी हो रही है';

  @override
  String get aiToolRunning => 'चल रहा है';

  @override
  String get aiToolWaiting => 'पुष्टि का इंतज़ार है';

  @override
  String get aiToolSucceeded => 'पूरा हुआ';

  @override
  String get aiToolCancelled => 'नहीं चलाया गया या रद्द किया गया';

  @override
  String get aiActionExpired => 'यह कार्रवाई अब उपलब्ध नहीं है। फिर से चुनें।';

  @override
  String get aiRemoteImageBlocked => 'रिमोट इमेज लोड नहीं की गई';

  @override
  String get aiOpenLink => 'बाहरी लिंक खोलें?';

  @override
  String get aiLinkBlocked => 'यह लिंक नहीं खोला जा सकता';

  @override
  String get aiTaskSubmitted => 'टास्क सबमिट हो गया';

  @override
  String get aiPartialFailure => 'कुछ स्रोत उपलब्ध नहीं हैं';

  @override
  String get aiMoreResults =>
      'और नतीजे उपलब्ध हैं। अगला पेज देखने के लिए पूछें।';

  @override
  String get aiNoResults => 'मेल खाने वाला कोई नतीजा नहीं मिला';

  @override
  String get aiUntitledChat => 'नई बातचीत';

  @override
  String get aiHistoryEmpty => 'अभी कोई बातचीत नहीं है';

  @override
  String get aiReplying => 'जवाब दिया जा रहा है…';

  @override
  String get aiToolSummary =>
      'कार्रवाइयाँ और नतीजे इस डिवाइस की सेवाओं से आते हैं';

  @override
  String get aiEarlier => 'पुराने संदेश लोड करें';

  @override
  String get anonymousHelp =>
      'बिना पहचान के ऐक्सेस के लिए उपयोगकर्ता नाम और पासवर्ड खाली छोड़ दें।';

  @override
  String get s3AccessKey => 'Access Key ID';

  @override
  String get s3SecretKey => 'Secret Access Key';

  @override
  String get s3AnonymousHelp =>
      'सार्वजनिक बकेट के लिए कुंजी की ज़रूरत नहीं है।';

  @override
  String get s3Region => 'क्षेत्र (वैकल्पिक, डिफ़ॉल्ट us-east-1)';

  @override
  String get s3PathHint => 'bucket/optional-prefix, जैसे media/movies';

  @override
  String get remotePathHint => 'जैसे media/movies; रूट के लिए खाली छोड़ दें';

  @override
  String get dlnaSearch => 'स्थानीय नेटवर्क में खोजें';

  @override
  String get dlnaSearching => 'खोजा जा रहा है…';

  @override
  String get dlnaNoDevices =>
      'कोई मीडिया सर्वर नहीं मिला। आप डिवाइस विवरण URL खुद डाल सकते हैं।';

  @override
  String get lanDiscoveryNoServices =>
      'आपके लोकल नेटवर्क पर कोई सेवा नहीं मिली। आप सर्वर पता मैन्युअल रूप से दर्ज कर सकते हैं।';

  @override
  String get dlnaDevice => 'डिवाइस';

  @override
  String get dlnaAddress => 'डिवाइस विवरण URL';

  @override
  String get dlnaAddressHelp =>
      'खोजा गया डिवाइस चुनने पर यह अपने-आप भर जाता है; आप इसे खुद भी डाल सकते हैं।';

  @override
  String get aiOpenExternal => 'लिंक खोलें';

  @override
  String get serverBrowseAll => 'सभी';

  @override
  String get serverUnavailable => 'इस सर्वर से कनेक्ट नहीं हो सका';

  @override
  String get serverEmpty => 'यहाँ अभी कुछ नहीं है';

  @override
  String get serverLoadMore => 'और लोड करें';

  @override
  String get localLibrary => 'स्थानीय लाइब्रेरी';

  @override
  String get remoteHomeAccess => 'घर का रिमोट ऐक्सेस';

  @override
  String get remoteProxy => 'सेवा (frpc proxy)';

  @override
  String get remoteNoProxies =>
      'कोई रिमोट सेवा उपलब्ध नहीं है। सेटिंग → शेयरिंग और सिंक में किसी स्पेस में शामिल हों, फिर रिमोट सेवाएँ रिफ़्रेश करें।';

  @override
  String remoteProxyMissing(String name) {
    return '$name (ऐप की सेटिंग में नहीं है)';
  }

  @override
  String get remoteLanAddress => 'पेयर किया गया LAN HTTPS पता';

  @override
  String get remoteLanFingerprint => 'LAN सेवा प्रमाणपत्र SHA-256';

  @override
  String get remoteLanIdentityHelp =>
      '64 अंकों के हेक्साडेसिमल फ़िंगरप्रिंट की पुष्टि किसी भरोसेमंद माध्यम से करें। प्रमाणपत्र को सिस्टम की भरोसे की जाँच में भी पास होना चाहिए।';

  @override
  String get remoteAutomatic =>
      'अपने-आप: LAN की पुष्टि हो तो LAN, नहीं तो रिमोट';

  @override
  String get remoteLocalOnly => 'सिर्फ़ LAN';

  @override
  String get remoteRemoteOnly => 'सिर्फ़ रिमोट';

  @override
  String get developerMode => 'डेवलपर मोड';

  @override
  String get developerModeDescription => 'डीबग टूल दिखाएँ।';

  @override
  String get debugToolsSwitch => 'डीबग टूल';

  @override
  String get developerEntryUnlocked =>
      'डेवलपर विकल्प अब सेटिंग में दिखाई देता है।';

  @override
  String get developerEntryAlreadyUnlocked =>
      'डेवलपर विकल्प पहले से दिखाई दे रहा है।';

  @override
  String developerUnlockRemaining(int count) {
    return 'डेवलपर विकल्प दिखाने के लिए $count बार और टैप करें';
  }

  @override
  String get metadataConfigureInSettings =>
      'खोजने के लिए सेटिंग → TMDB में रीड ऐक्सेस टोकन जोड़ें।';

  @override
  String get scrapeManagement => 'इंपोर्ट की गई मीडिया जानकारी';

  @override
  String get scrapedCount => 'इंपोर्ट की गई जानकारी वाले आइटम';

  @override
  String scrapedCountValue(int count) {
    return '$count आइटम';
  }

  @override
  String get scrapeStorage => 'इस्तेमाल हुआ स्टोरेज';

  @override
  String scrapeStorageDetail(String database, String artwork) {
    return 'डेटाबेस $database · इमेज कैश $artwork';
  }

  @override
  String get scrapeLoading => 'हिसाब लगाया जा रहा है…';

  @override
  String get scrapeClear => 'इंपोर्ट की गई मीडिया जानकारी मिटाएँ';

  @override
  String get scrapeClearHint =>
      'TMDB और NFO से मिली जानकारी और कैश किए गए पोस्टर मिटाता है।';

  @override
  String get scrapeClearTitle => 'इंपोर्ट की गई मीडिया जानकारी मिटाएँ?';

  @override
  String get scrapeClearDescription =>
      'TMDB और NFO की जानकारी, मिलान और डाउनलोड किए गए पोस्टर स्थायी रूप से मिट जाएँगे। वीडियो, प्लेबैक की प्रगति, सर्वर से मिली जानकारी और आपके बदलाव बने रहेंगे। TMDB सेट है, तो अपने-आप खोज फिर शुरू होगी।';

  @override
  String get scrapeCleared => 'इंपोर्ट की गई मीडिया जानकारी मिटा दी गई।';

  @override
  String get scrapeClearFailed => 'नहीं मिटाया जा सका। बाद में फिर कोशिश करें।';

  @override
  String get artworkCacheLimit => 'इमेज कैश की सीमा';

  @override
  String get artworkCacheLimitDescription =>
      'भर जाने पर सबसे पुराने डाउनलोड हटाता है। लॉक की गई इमेज बनी रहती हैं।';

  @override
  String get metadataProgressDone => 'मीडिया की जानकारी की खोज पूरी हुई';

  @override
  String get edit => 'संपादित करें';

  @override
  String get refresh => 'रिफ़्रेश करें';

  @override
  String get addFileSourceShort => 'फ़ोल्डर जोड़ें';

  @override
  String shelfViewAll(int count) {
    return 'सभी · $count';
  }

  @override
  String get recentlyAdded => 'हाल ही में जोड़े गए';

  @override
  String get homeFeatured => 'चुनिंदा';

  @override
  String get homeHeroDetails => 'जानकारी';

  @override
  String get detailResume => 'जारी रखें';

  @override
  String detailResumeEpisode(int season, int episode) {
    return 'सीज़न $season · एपिसोड $episode जारी रखें';
  }

  @override
  String get detailMovieParts => 'फ़िल्म के भाग';

  @override
  String moviePartNumber(int number) {
    return 'भाग $number';
  }

  @override
  String detailPlayEpisode(int season, int episode) {
    return 'सीज़न $season · एपिसोड $episode चलाएँ';
  }

  @override
  String detailMinutesLeft(int n) {
    return '$n मिनट बाकी';
  }

  @override
  String detailVersionTag(String tag) {
    return 'वर्शन · $tag';
  }

  @override
  String get detailStarring => 'मुख्य कलाकार';

  @override
  String get detailSource => 'स्रोत';

  @override
  String get detailMore => 'और';

  @override
  String get tvShows => 'टीवी शो';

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
  String get detailGenres => 'शैलियाँ';

  @override
  String get detailCollection => 'फ़िल्म सीरीज़';

  @override
  String get detailVersions => 'वर्शन';

  @override
  String get detailViewAll => 'सभी देखें';

  @override
  String get detailScrollStart => 'शुरुआत पर वापस जाएँ';

  @override
  String get detailScrollEnd => 'आखिर तक जाएँ';

  @override
  String detailEpisodeCount(int count) {
    return '$count एपिसोड';
  }

  @override
  String detailMovieCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n फ़िल्में',
      one: '1 फ़िल्म',
    );
    return '$_temp0';
  }

  @override
  String detailRuntime(int n) {
    return '$n मिनट';
  }

  @override
  String get markWatched => 'देखा हुआ मार्क करें';

  @override
  String get markUnwatched => 'अनदेखा मार्क करें';

  @override
  String get aiMore => 'और';

  @override
  String get aiGreeting => 'आज रात आप क्या देखना चाहते हैं?';

  @override
  String get aiSuggestTonight => 'आज रात के लिए कोई फ़िल्म सुझाएँ';

  @override
  String get aiSuggestContinue => 'जो मैं देख रहा था, उसे जारी रखें';

  @override
  String get aiSuggestSciFi =>
      'मेरी लाइब्रेरी में कौन-सी साइंस फ़िक्शन फ़िल्में हैं?';

  @override
  String get aiTestConnection => 'कनेक्शन जाँचें';

  @override
  String get aiCheckingConnection => 'कनेक्शन जाँचा जा रहा है…';

  @override
  String get aiConnectionOk =>
      'कनेक्शन की जाँच सफल रही (अभी सेव नहीं हुआ है)। लागू करने के लिए “सेव करें” पर टैप करें।';

  @override
  String get aiConnectionOkNoTools =>
      'कनेक्शन की जाँच सफल रही, लेकिन टूल की सुविधा नहीं है (अभी सेव नहीं हुआ है)। लागू करने के लिए “सेव करें” पर टैप करें।';

  @override
  String get aiInvalidSettings => 'मान्य HTTPS API URL और मॉडल का नाम डालें।';

  @override
  String get remoteConnectionMode => 'कनेक्शन का तरीका';

  @override
  String get ffmpegSnapshotDebug => 'FFmpeg स्नैपशॉट डीबग';

  @override
  String get ffmpegSnapshotAgain => 'एक और लें';

  @override
  String ffmpegSnapshotAt(String time, String duration) {
    return '$duration में से $time का फ़्रेम';
  }

  @override
  String ffmpegSnapshotFailed(String reason) {
    return 'स्नैपशॉट नहीं लिया जा सका ($reason)।';
  }

  @override
  String get ffmpegUnavailable =>
      'इस बिल्ड में FFmpeg प्रोसेसिंग उपलब्ध नहीं है।';

  @override
  String get asrDebugTitle => 'ऑडियो और सबटाइटल डीबग';

  @override
  String get asrChooseEpisode => 'एपिसोड चुनें';

  @override
  String get asrSectionResource => 'वर्तमान संसाधन';

  @override
  String get asrSectionInput => 'इनपुट';

  @override
  String get asrSectionBackend => 'आवाज़ की पहचान';

  @override
  String get asrSectionActions => 'कार्रवाइयाँ';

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
  String get asrVersion => 'वर्शन';

  @override
  String get asrDuration => 'अवधि';

  @override
  String get asrUnknown => 'अज्ञात';

  @override
  String get asrStart => 'शुरू (सेकंड या mm:ss)';

  @override
  String get asrEnd => 'अंत (सेकंड या mm:ss)';

  @override
  String get asrWhole => 'पूरा एपिसोड';

  @override
  String get asrRangeHint =>
      'पहले 60 सेकंड चुने गए हैं। सब कुछ प्रोसेस करने के लिए “पूरा एपिसोड” चुनें।';

  @override
  String get asrWholeUnavailable =>
      'अवधि अज्ञात है। प्रोसेस करने के लिए कोई हिस्सा चुनें।';

  @override
  String get asrRangeInvalid =>
      'खत्म होने का समय शुरू के समय के बाद और वीडियो की अवधि के अंदर चुनें।';

  @override
  String asrChannels(int n) {
    return '$n चैनल';
  }

  @override
  String get asrNotDecodable => 'डीकोड नहीं हो सकता';

  @override
  String get asrEmbedded => 'इस डिवाइस पर';

  @override
  String get asrHttp => 'HTTP सेवा';

  @override
  String get asrNoBackends => 'आवाज़ पहचानने की सेवा या मॉडल सेट करें।';

  @override
  String get asrChecking => 'जाँच हो रही है…';

  @override
  String asrBackendReady(String engine, String revision) {
    return 'तैयार · $engine · मॉडल $revision';
  }

  @override
  String asrBackendUnavailable(String reason) {
    return 'उपलब्ध नहीं: $reason';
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
  String get asrCancelling => 'रद्द किया जा रहा है…';

  @override
  String get asrCancelled => 'रद्द किया गया';

  @override
  String get asrSucceeded => 'पूरा हुआ';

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
      'समान सेटिंग से पहले निकाला गया ऑडियो इस्तेमाल हो रहा है';

  @override
  String get asrNoSpeech => 'इस हिस्से में कोई बोली नहीं पहचानी गई।';

  @override
  String get asrWholeResult => 'पूरा एपिसोड';

  @override
  String asrPartialResult(String start, String end) {
    return 'चुना गया हिस्सा: $start – $end';
  }

  @override
  String get asrSave => 'सबटाइटल सेव करें';

  @override
  String get asrExport => 'एक्सपोर्ट करें…';

  @override
  String get asrExported => 'एक्सपोर्ट हो गया।';

  @override
  String get asrSaved => 'सेव हो गया। सबटाइटल सूची में “पहचाना गया” देखें।';

  @override
  String get asrSavedPartial =>
      'यह हिस्सा सेव हो गया। सबटाइटल सूची में “पहचाना गया” देखें।';

  @override
  String get asrSaveHint =>
      'नया सबटाइटल रखने के लिए बाहर जाने से पहले सेव करें। मौजूदा सबटाइटल और प्लेबैक वैसे ही रहेंगे।';

  @override
  String get asrTaskId => 'टास्क ID';

  @override
  String get asrBackendLabel => 'बैकएंड';

  @override
  String get asrModel => 'मॉडल';

  @override
  String get asrEngine => 'इंजन';

  @override
  String get asrLanguage => 'भाषा (auto / zh / en …)';

  @override
  String get asrRemoteJob => 'रिमोट टास्क';

  @override
  String get asrError => 'त्रुटि';

  @override
  String get asrContinue => 'जारी रखें';

  @override
  String get asrWholeTitle => 'पूरा वीडियो प्रोसेस करें?';

  @override
  String asrWholeBody(String duration, String size) {
    return 'अवधि $duration, लगभग $size ऑडियो। इसमें कुछ समय लग सकता है।';
  }

  @override
  String get asrUploadTitle => 'ऑडियो पहचान सेवा पर अपलोड करें?';

  @override
  String asrUploadBody(String host, String range, String insecure) {
    return '$range का ऑडियो $host पर अपलोड होगा। $insecure';
  }

  @override
  String get asrUploadInsecure =>
      'यह सेवा HTTP इस्तेमाल करती है, इसलिए आपका ऑडियो बिना एन्क्रिप्शन के भेजा जाता है।';

  @override
  String get asrUploadAllow => 'अपलोड की अनुमति दें';

  @override
  String get asrUploadAuthorized => 'अपलोड की अनुमति है';

  @override
  String get asrErrorNoAudio => 'इस फ़ाइल में कोई ऑडियो ट्रैक नहीं है।';

  @override
  String get asrErrorDurationUnknown => 'अवधि अज्ञात है।';

  @override
  String get asrErrorModelMissing => 'मॉडल इंस्टॉल नहीं है।';

  @override
  String get asrErrorEngineUnavailable =>
      'इस वर्शन में डिवाइस पर आवाज़ पहचानने की सुविधा नहीं है।';

  @override
  String get asrErrorUnreachable => 'सेवा से कनेक्ट नहीं हो सका।';

  @override
  String get asrErrorUnauthorized =>
      'सेवा में साइन इन नहीं हो सका। अपना ऐक्सेस टोकन जाँचें।';

  @override
  String get asrErrorUploadConsent =>
      'इस सेवा पर अपलोड करने की अनुमति नहीं दी गई है।';

  @override
  String get asrErrorTls => 'सेवा के प्रमाणपत्र की पुष्टि नहीं हो सकी।';

  @override
  String get asrErrorRemoteStream =>
      'इस स्रोत को अभी इस डिवाइस पर नहीं पढ़ा जा सकता।';

  @override
  String get asrErrorTrackChanged =>
      'फ़ाइल बदल गई है। ऑडियो ट्रैक फिर से चुनें।';

  @override
  String get asrSettingsTitle => 'आवाज़ की पहचान';

  @override
  String get asrModelFooter =>
      'मॉडल इस्तेमाल करने के लिए उसे डाउनलोड करें। OpenPlayX पहले फ़ाइल की जाँच करता है।';

  @override
  String get asrModelDownload => 'डाउनलोड करें';

  @override
  String asrModelDownloading(String done, String total) {
    return 'डाउनलोड हो रहा है $done / $total';
  }

  @override
  String get asrModelDownloadFailed =>
      'डाउनलोड विफल रहा या फ़ाइल की पुष्टि नहीं हो सकी।';

  @override
  String get asrModelImport => 'मॉडल फ़ाइल इंपोर्ट करें…';

  @override
  String get asrModelImportRejected =>
      'मॉडल फ़ाइल का आकार या चेकसम मेल नहीं खाता।';

  @override
  String get asrModelInstalled => 'इंस्टॉल है';

  @override
  String get asrModelInUse => 'इंस्टॉल है · इस्तेमाल में';

  @override
  String get asrModelNotInstalled => 'इंस्टॉल नहीं है';

  @override
  String get asrModelUse => 'इस्तेमाल करें';

  @override
  String get asrModelRemove => 'हटाएँ';

  @override
  String get asrServicesTitle => 'आवाज़ पहचानने की सेवाएँ';

  @override
  String get asrAddService => 'HTTP सेवा जोड़ें';

  @override
  String get asrEditService => 'सेवा में बदलाव करें';

  @override
  String get asrRemoveService => 'हटाएँ';

  @override
  String get asrServicePrivacy =>
      'आपकी अनुमति से ऑडियो अपलोड करता है; वीडियो लिंक और NAS की साइन इन जानकारी नहीं भेजी जाती।';

  @override
  String get asrServiceName => 'नाम';

  @override
  String get asrServiceUrl => 'सेवा URL';

  @override
  String get asrServiceToken => 'ऐक्सेस टोकन';

  @override
  String get asrServiceUrlInvalid =>
      'साइन इन की जानकारी के बिना https:// URL डालें (http:// सिर्फ़ तब, जब नीचे उसकी अनुमति दी गई हो)।';

  @override
  String get asrServiceInvalid => 'मॉडल और भाषा जाँचें।';

  @override
  String get asrAllowHttp =>
      'बिना एन्क्रिप्शन वाले HTTP की अनुमति दें (सिर्फ़ LAN)';

  @override
  String get asrAllowHttpHint =>
      'ऑडियो बिना एन्क्रिप्शन के भेजा जाएगा। HTTPS प्रमाणपत्र की जाँच कभी बंद नहीं होती।';

  @override
  String get asrInstallModel => 'मॉडल इंस्टॉल करें या चुनें';

  @override
  String get asrRecheck => 'फिर से जाँचें';

  @override
  String asrTranscribeBlocked(String reason) {
    return 'आवाज़ की पहचान उपलब्ध नहीं: $reason';
  }

  @override
  String get embeddedSubtitles => 'एम्बेड किए गए सबटाइटल';

  @override
  String get externalSubtitles => 'बाहरी सबटाइटल';

  @override
  String get recognizedSubtitles => 'पहचाने गए सबटाइटल';

  @override
  String get recognizedSubtitleBadge => 'पहचाना गया';

  @override
  String recognizedSubtitleTitle(String time) {
    return '$time पर सेव किया गया';
  }

  @override
  String recognizedSubtitlePartial(String start, String end) {
    return 'आंशिक $start–$end';
  }

  @override
  String get recognizedSubtitleFull => 'पूरा एपिसोड';

  @override
  String get addSourceConnection => 'कनेक्शन जोड़ें';

  @override
  String get sourcesDescription =>
      'सर्वर, क्लाउड ड्राइव या फ़ोल्डर कनेक्ट करें।';

  @override
  String sourceActions(String name) {
    return '$name के लिए कार्रवाइयाँ';
  }

  @override
  String get browseSourceFiles => 'फ़ाइलें ब्राउज़ करें';

  @override
  String get sourceAwaitingVerification => 'जाँच बाकी है';

  @override
  String sourceFileCount(int count) {
    return '$count फ़ाइल स्रोत';
  }

  @override
  String get sourceRootFolder => 'रूट फ़ोल्डर';

  @override
  String get rescanFileSource => 'फिर से स्कैन करें';

  @override
  String plAbASet(String time) {
    return 'बिंदु A का समय $time सेट किया गया';
  }

  @override
  String get plAbClear => 'A-B लूप हटाएँ';

  @override
  String get plAbCleared => 'A-B लूप हटा दिया गया';

  @override
  String get plAbLoop => 'A-B लूप';

  @override
  String plAbLooping(String a, String b) {
    return '$a – $b लूप में';
  }

  @override
  String get plAbSetA => 'बिंदु A सेट करें';

  @override
  String get plAbSetB => 'बिंदु B सेट करें';

  @override
  String get plAdvancedTools => 'उन्नत टूल की पंक्ति';

  @override
  String get plAspectDefault => 'डिफ़ॉल्ट';

  @override
  String get plAspectRatio => 'आस्पेक्ट रेशियो';

  @override
  String get plAudioDelay => 'ऑडियो में देरी';

  @override
  String plBoosting(String speed) {
    return '$speed फ़ास्ट फ़ॉरवर्ड · सामान्य गति के लिए छोड़ें';
  }

  @override
  String get plDelayHint => 'धनात्मक मान पर ऑडियो या सबटाइटल देर से आते हैं।';

  @override
  String get plExitFullscreen => 'फ़ुल स्क्रीन से बाहर निकलें';

  @override
  String get plFaster => 'तेज़';

  @override
  String get plFitBest => 'सबसे अच्छा फिट';

  @override
  String get plFitFill => 'भरें';

  @override
  String get plFitMode => 'तस्वीर का आकार';

  @override
  String get plFitOriginal => 'मूल आकार';

  @override
  String get plFullscreen => 'फ़ुल स्क्रीन';

  @override
  String get plGo => 'जाएँ';

  @override
  String get plInfo => 'जानकारी';

  @override
  String get plInfoDuration => 'अवधि';

  @override
  String get plInfoResolution => 'रिज़ॉल्यूशन';

  @override
  String get plInfoTitle => 'शीर्षक';

  @override
  String get plJumpBackMedium => '1 मिनट पीछे';

  @override
  String get plJumpExtraShort => '3 सेकंड जंप';

  @override
  String get plJumpForwardMedium => '1 मिनट आगे';

  @override
  String get plJumpLong => '5 मिनट जंप';

  @override
  String plJumpSeconds(String seconds) {
    return '$seconds सेकंड';
  }

  @override
  String get plJumpToTime => 'किसी समय पर जाएँ';

  @override
  String get plJumpToTimeInvalid => 'समय इस तरह डालें: 1:23:45 या 12:30।';

  @override
  String get plLoadSubtitle => 'सबटाइटल फ़ाइल लोड करें…';

  @override
  String get plLockShort => 'लॉक करें';

  @override
  String get plMediaInfo => 'मीडिया की जानकारी';

  @override
  String get plMenuAudio => 'ऑडियो';

  @override
  String get plMenuPlayback => 'प्लेबैक';

  @override
  String get plMenuSubtitle => 'सबटाइटल';

  @override
  String get plMenuVideo => 'वीडियो';

  @override
  String get plMenuView => 'व्यू';

  @override
  String get plMute => 'म्यूट करें';

  @override
  String get plMuted => 'म्यूट है';

  @override
  String get plNextAudioTrack => 'अगला ऑडियो ट्रैक';

  @override
  String get plNextSubtitle => 'अगला सबटाइटल';

  @override
  String get plNormalSpeed => 'सामान्य गति';

  @override
  String get plOrientationShort => 'घुमाएँ';

  @override
  String get plPicture => 'तस्वीर';

  @override
  String get plPictureAndSound => 'तस्वीर और आवाज़';

  @override
  String get plInvertColors => 'रंग उलटें';

  @override
  String get plInvertColorsOn => 'चालू';

  @override
  String get plInvertColorsOff => 'बंद';

  @override
  String get plInvertColorsUnavailable => 'उपलब्ध नहीं';

  @override
  String get plInvertColorsFailed => 'वीडियो के रंग नहीं उलटे जा सके।';

  @override
  String get plRepeatMode => 'दोहराएँ';

  @override
  String get plRepeatOff => 'न दोहराएँ';

  @override
  String get plRepeatOne => 'यही आइटम दोहराएँ';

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
  String get plShortcutFocus => 'अगला कंट्रोल';

  @override
  String get plShortcutClose => 'बंद करें या एक स्तर पीछे जाएँ';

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
  String get plShowPosition => 'मौजूदा स्थिति दिखाएँ';

  @override
  String get plSleepEndOfItem => 'यह आइटम खत्म होने पर';

  @override
  String get plSleepFinished => 'स्लीप टाइमर ने प्लेबैक रोक दिया';

  @override
  String plSleepMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get plSleepOff => 'बंद';

  @override
  String get plSleepShort => 'स्लीप';

  @override
  String get plSleepTimer => 'स्लीप टाइमर';

  @override
  String get plSlideToUnlock => 'अनलॉक करने के लिए दाईं ओर स्लाइड करें';

  @override
  String get plSlower => 'धीमा';

  @override
  String get plSnapshot => 'स्नैपशॉट';

  @override
  String get plSnapshotFailed => 'स्नैपशॉट सेव नहीं हो सका';

  @override
  String plSnapshotSaved(String path) {
    return 'स्नैपशॉट सेव हो गया: $path';
  }

  @override
  String get plSnapshotSavedToPhotos => 'स्नैपशॉट आपकी फ़ोटो में सेव हो गया';

  @override
  String get plSnapshotPhotosDenied =>
      'OpenPlayX को फ़ोटो जोड़ने की अनुमति नहीं है। सिस्टम सेटिंग में इसकी अनुमति दें, फिर दोबारा कोशिश करें।';

  @override
  String get plSpeedShort => 'गति';

  @override
  String get plStatistics => 'आँकड़े';

  @override
  String get plStatsAudio => 'ऑडियो चलाए गए / छूटे';

  @override
  String get plStatsDemux => 'डीमक्स बिटरेट';

  @override
  String get plStatsDecoding => 'वीडियो डीकोडिंग';

  @override
  String get plDecodingHardware => 'हार्डवेयर';

  @override
  String get plDecodingSoftware => 'सॉफ़्टवेयर';

  @override
  String get plDecodingUnknown => 'अज्ञात';

  @override
  String get plStatsFrames => 'फ़्रेम दिखाए गए / छूटे';

  @override
  String get plStatsInput => 'इनपुट बिटरेट';

  @override
  String get plStatsOverlay => 'आँकड़ों का ओवरले';

  @override
  String get plStatsRead => 'पढ़ने की गति';

  @override
  String get plStop => 'रोकें';

  @override
  String get plSubtitleDelay => 'सबटाइटल में देरी';

  @override
  String get plSync => 'सिंक';

  @override
  String get plTimeTooltip =>
      'क्लिक: कुल/बाकी समय · डबल-क्लिक: किसी समय पर जाएँ';

  @override
  String get plToggleControls => 'कंट्रोल दिखाएँ/छिपाएँ';

  @override
  String get plToggleSubtitles => 'सबटाइटल चालू या बंद करें';

  @override
  String get plTrackAudio => 'ऑडियो';

  @override
  String get plTracks => 'ऑडियो और सबटाइटल';

  @override
  String get plTracksShort => 'ट्रैक';

  @override
  String get plTrackSubtitle => 'सबटाइटल';

  @override
  String get plTrackVideo => 'वीडियो';

  @override
  String get plUnsupported => 'इस प्लेयर में उपलब्ध नहीं है';

  @override
  String get plZoom => 'ज़ूम';

  @override
  String get plZoomOriginal => 'मूल';

  @override
  String get plMenuPlaybackControl => 'प्लेबैक कंट्रोल';

  @override
  String plBoostingShort(String speed) {
    return '$speed फ़ास्ट फ़ॉरवर्ड';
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
  String get plTooSlow =>
      'यह वीडियो इस डिवाइस पर ठीक से चलने के लिए बहुत भारी है। कम बिटरेट वाला वर्शन या ज़्यादा दमदार डिवाइस आज़माएँ।';

  @override
  String plTooSlowSwitch(String quality) {
    return '$quality पर जाएँ';
  }

  @override
  String get plTooSlowSwitchLighter => 'कम बिटरेट पर जाएँ';

  @override
  String get plLayerNotice =>
      'इस वीडियो में Dolby Vision एन्हांसमेंट लेयर (FEL) है। यह डिवाइस उसे नहीं जोड़ रहा है और मूल तस्वीर चला रहा है।';

  @override
  String get plLayerNoticeNever => 'फिर याद न दिलाएँ';

  @override
  String get plLayerNoticeOff =>
      'यह रिमाइंडर बंद कर दिया गया है। इसे सेटिंग > प्लेयर में फिर चालू कर सकते हैं।';

  @override
  String get plStatsLayer => 'Dolby Vision एन्हांसमेंट लेयर';

  @override
  String get plStatsLayerCombined => 'जोड़ी गई';

  @override
  String get plStatsLayerMissing => 'नहीं जोड़ी गई';

  @override
  String get plPrefLayerNotice => 'Dolby Vision एन्हांसमेंट लेयर रिमाइंडर';

  @override
  String get plPrefLayerNoticeHint =>
      'एन्हांसमेंट लेयर (FEL) न जुड़ने पर हर वीडियो के लिए एक बार बताता है।';

  @override
  String get plTooSlowDismiss => 'ठीक है';

  @override
  String get plTooSlowFailed => 'वर्शन नहीं बदला जा सका';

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
  String get plSwipeUpToLock => 'लॉक करने के लिए ऊपर स्वाइप करें';

  @override
  String plSpeedLocked(String speed) {
    return 'गति $speed पर लॉक';
  }

  @override
  String get plExternalSubtitleShort => '+ बाहरी';

  @override
  String get listSeparator => ', ';

  @override
  String get remoteAccess => 'रिमोट ऐक्सेस';

  @override
  String get remoteHomeAndRoutes => 'घर और कनेक्शन के रास्ते';

  @override
  String get remoteImportTitle => 'रिमोट कॉन्फ़िगरेशन इंपोर्ट करें';

  @override
  String get remoteImportFooter =>
      'Relay से एक्सपोर्ट किया गया ऐप कॉन्फ़िगरेशन पेस्ट करें। यह इंपोर्ट के तुरंत बाद लागू हो जाता है।';

  @override
  String get remoteImportPlaceholder => 'ऐप कॉन्फ़िगरेशन JSON';

  @override
  String get remoteImport => 'इंपोर्ट करें';

  @override
  String get remoteImporting => 'इंपोर्ट हो रहा है…';

  @override
  String get remoteImported => 'इंपोर्ट होकर लागू हो गया।';

  @override
  String get remoteClearConfirmTitle => 'रिमोट कॉन्फ़िगरेशन मिटाएँ?';

  @override
  String get remoteClearConfirmMessage =>
      'इस डिवाइस से रिमोट कॉन्फ़िगरेशन और साइन इन की जानकारी हट जाएगी। रिमोट ऐक्सेस वापस पाने के लिए फिर से इंपोर्ट करें।';

  @override
  String get remoteClear => 'मिटाएँ';

  @override
  String get remoteClearing => 'मिटाया जा रहा है…';

  @override
  String get remoteCleared => 'रिमोट कॉन्फ़िगरेशन मिटा दिया गया।';

  @override
  String get remoteNotImported => 'अभी इंपोर्ट नहीं हुआ';

  @override
  String get remoteNotImportedHint =>
      'रिमोट कॉन्फ़िगरेशन जोड़ने के लिए “इंपोर्ट करें” पर टैप करें।';

  @override
  String get remoteServerName => 'सर्वर का नाम';

  @override
  String get remoteCredentials => 'साइन इन की जानकारी';

  @override
  String get remoteCredentialsSecure => 'सिस्टम के सुरक्षित स्टोरेज में सेव है';

  @override
  String get remoteProxyUnused => 'कोई स्रोत इसे इस्तेमाल नहीं करता';

  @override
  String remoteProxyUsedBy(String sources) {
    return 'स्रोत: $sources';
  }

  @override
  String remoteProxyPort(int port) {
    return 'पोर्ट $port';
  }

  @override
  String get remoteConnectionDetails => 'कनेक्शन की जानकारी';

  @override
  String get remoteRelayServer => 'Relay सर्वर';

  @override
  String get remoteRelayFooter =>
      'पूरा ऐप यही कनेक्शन इस्तेमाल करता है। साइन इन की जानकारी सिस्टम के सुरक्षित स्टोरेज में रखी जाती है।';

  @override
  String get remoteAvailableServices => 'उपलब्ध सेवाएँ';

  @override
  String get remoteAvailableServicesFooter =>
      'सेवाएँ मौजूदा स्पेस से मिलती हैं। मीडिया स्रोत संपादित करें → घर का रिमोट ऐक्सेस में जाकर एक चुनें।';

  @override
  String get remoteNeedsAttention => 'ध्यान देने की ज़रूरत है';

  @override
  String get remoteSourceProxyMissing =>
      'यह सेवा इस स्पेस में रिमोट तौर पर उपलब्ध नहीं है।';

  @override
  String get statusConfigured => 'सेट है';

  @override
  String get statusNotConfigured => 'सेट नहीं है';

  @override
  String get statusAvailable => 'उपलब्ध';

  @override
  String get statusUnavailable => 'उपलब्ध नहीं';

  @override
  String get plgGroupModel => 'मॉडल';

  @override
  String get plgGroupExternal => 'बाहरी क्षमताएँ';

  @override
  String get plgGroupBuiltIn => 'पहले से मौजूद क्षमताएँ';

  @override
  String get plgGroupModelDescription =>
      'एजेंट जिस मॉडल का इस्तेमाल करता है, उसे सेट करें';

  @override
  String get plgGroupExternalDescription =>
      'आपकी जोड़ी हुई सेवाएँ, चाहे खुद होस्ट की गई हों या क्लाउड की';

  @override
  String get plgGroupBuiltInDescription =>
      'ऐप के साथ मिलती हैं, डिफ़ॉल्ट रूप से सभी चालू रहती हैं';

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
      'पता और टोकन डालें; सेवा अपने-आप पहचानकर सेट कर दी जाएगी';

  @override
  String get plgExternalEmpty => 'अभी कोई बाहरी सेवा नहीं है';

  @override
  String get extConfigureTitle => 'बाहरी क्षमता सेट करें';

  @override
  String plgBuiltInHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पहले से मौजूद $count क्षमताएँ',
      one: 'पहले से मौजूद 1 क्षमता',
    );
    return '$_temp0। इसका मतलब है कि ऐप में यह सुविधा है; रिमोट स्रोतों के कनेक्शन की जाँच फिर भी ज़रूरी है।';
  }

  @override
  String plgShowUnconfigured(int count) {
    return 'सेट न की गई $count दिखाएँ';
  }

  @override
  String get plgHideUnconfigured => 'सेट न की गई छिपाएँ';

  @override
  String get plgNoneConfigured => 'अभी कुछ भी सेट नहीं है';

  @override
  String plgGroupEmpty(String group) {
    return '$group: अभी कुछ नहीं है';
  }

  @override
  String get plgNoAssistant => 'इस बिल्ड में AI असिस्टेंट शामिल नहीं है';

  @override
  String get plgSelectForDetail => 'जानकारी देखने के लिए कोई आइटम चुनें';

  @override
  String get plgDeviceUnsupported => 'इस डिवाइस पर काम नहीं करता';

  @override
  String get plgTemporarilyUnavailable => 'फ़िलहाल उपलब्ध नहीं';

  @override
  String get plgDisabled => 'प्लगइन बंद है';

  @override
  String plgDisableConfirmTitle(String name) {
    return '“$name” को बंद करें?';
  }

  @override
  String get plgImpactIntro =>
      'नए कॉल तुरंत रोक दिए जाएँगे। कनेक्शन की सेटिंग, बनाए गए सबटाइटल और इतिहास बने रहेंगे।';

  @override
  String plgImpactPlaying(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'चल रहे $count प्लेबैक सत्र पूरे होने तक चलते रहेंगे, फिर उनके कनेक्शन बंद होंगे।',
      one: 'चल रहा 1 प्लेबैक सत्र पूरा होने तक चलता रहेगा, फिर उसका कनेक्शन बंद होगा।',
    );
    return '$_temp0';
  }

  @override
  String plgImpactRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'जारी $count अनुरोध पूरे होने पर बंद होंगे।',
      one: 'जारी 1 अनुरोध पूरा होने पर बंद होगा।',
    );
    return '$_temp0';
  }

  @override
  String plgImpactInstances(String instances) {
    return 'इन कनेक्शन पर असर होगा: $instances।';
  }

  @override
  String get actionFailedRetry => 'कुछ गड़बड़ हो गई। फिर कोशिश करें।';

  @override
  String get plgUnavailableReason => 'क्यों उपलब्ध नहीं है';

  @override
  String get plgSwitch => 'प्लगइन स्विच';

  @override
  String get plgSwitchOn => 'नए कॉल की अनुमति है';

  @override
  String get plgSwitchOff => 'नए कॉल रोके गए हैं; कनेक्शन की सेटिंग बनी रहेंगी';

  @override
  String get plgLocation => 'कहाँ चलता है';

  @override
  String get plgLocationDevice => 'इस डिवाइस पर चलता है';

  @override
  String get plgLocationNetwork =>
      'ऐप इस डिवाइस से आपके सेट किए गए स्टोरेज से कनेक्ट होता है';

  @override
  String get plgLocationSelfHosted =>
      'ऐप इस डिवाइस पर अडैप्टर चलाता है; असली काम आपके सेट किए गए सर्वर पर होता है';

  @override
  String get plgLocationCloudApi => 'ऐप इस डिवाइस से क्लाउड API को कॉल करता है';

  @override
  String get plgDependencies => 'निर्भरताएँ';

  @override
  String plgDependency(String name, String status) {
    return '$name ($status)';
  }

  @override
  String get plgCapabilities => 'क्षमताएँ';

  @override
  String get plgCapabilitiesFooter =>
      'सिर्फ़ वही तरीके दिखाए गए हैं जो यह प्लगइन असल में देता है।';

  @override
  String plgInstancesTitle(int count) {
    return 'कनेक्शन ($count)';
  }

  @override
  String plgInstanceBusy(int playing, int running) {
    return 'इस्तेमाल में: $playing प्लेबैक · $running अनुरोध';
  }

  @override
  String get plgNoInstances => 'कोई कनेक्शन नहीं';

  @override
  String get plgOpenSettings => 'सेटिंग खोलें';

  @override
  String get plgManageSources => 'कनेक्शन प्रबंधित करें';

  @override
  String get plgRuntime => 'स्थिति और डायग्नोस्टिक्स';

  @override
  String plgRevisions(String saved, String applied) {
    return 'सेव किया गया संशोधन $saved · लागू $applied';
  }

  @override
  String get plgNotApplied => 'अभी लागू नहीं';

  @override
  String get plgPendingApply =>
      'नई सेटिंग लागू होना बाकी है; जारी कॉल अब भी पुराने संशोधन से चल रहे हैं';

  @override
  String plgActivity(int playing, int running) {
    return 'चल रहे प्लेबैक $playing · जारी अनुरोध $running';
  }

  @override
  String plgLastError(String code) {
    return 'पिछली त्रुटि: $code';
  }

  @override
  String get plgRefreshStatus => 'स्थिति रिफ़्रेश करें';

  @override
  String get plgCopyDiagnostics =>
      'निजी जानकारी हटाकर डायग्नोस्टिक्स कॉपी करें';

  @override
  String get plgCopyDiagnosticsHint =>
      'पते, खाते, पथ या कुंजियाँ शामिल नहीं हैं';

  @override
  String get plgDiagnosticsCopied => 'डायग्नोस्टिक्स कॉपी हो गया';

  @override
  String get extConnectionOk => 'कनेक्शन ठीक है';

  @override
  String extRemoveConfirmTitle(String name) {
    return '“$name” को हटाएँ?';
  }

  @override
  String get extRemoveConfirmMessage =>
      'इससे ऐप से पता और टोकन हट जाएँगे। सर्वर का डेटा वैसा ही रहेगा।';

  @override
  String get extNeedsRecheck =>
      'इसे इस्तेमाल करने के लिए टूल की सूची अपडेट करें';

  @override
  String extToolAiUnavailable(String problem) {
    return 'AI के लिए उपलब्ध नहीं: $problem';
  }

  @override
  String get extToolNeedsConfirm => 'पहले आपकी पुष्टि माँगता है';

  @override
  String get extAiServiceUnavailable =>
      'सेवा उपलब्ध नहीं है, इसलिए AI अभी इसे कॉल नहीं कर सकता';

  @override
  String get extAiNeedsRecheck =>
      'टूल की जानकारी लोड करने के लिए “टूल अपडेट करें” चुनें।';

  @override
  String extAiSummary(int usable, int total) {
    return 'AI $total में से $usable टूल इस्तेमाल कर सकता है। कोई भी बदलाव करने से पहले आपकी पुष्टि ली जाएगी।';
  }

  @override
  String get extRemoved => 'यह बाहरी क्षमता हटा दी गई है';

  @override
  String extVersion(String version) {
    return 'वर्शन $version';
  }

  @override
  String get extAiCalls => 'AI कॉल';

  @override
  String extToolsTitle(int count) {
    return 'टूल ($count)';
  }

  @override
  String get extNoTools => 'कोई टूल नहीं';

  @override
  String get extRecheck => 'टूल अपडेट करें';

  @override
  String get extCheckAccess => 'सेवा का ऐक्सेस जाँचें';

  @override
  String get extConnecting => 'कनेक्ट करके पहचान की जा रही है…';

  @override
  String extAdded(String name) {
    return '“$name” जोड़ा गया';
  }

  @override
  String get extConfigureFooter =>
      'सेवा का पता और टोकन डालें। ऐप MCP से सेवा के टूल खोजता है।';

  @override
  String get extOfficialProviders => 'आधिकारिक प्रदाता';

  @override
  String get extOfficialTvmaze =>
      'टीवी शो और आने वाले एपिसोड खोजें। खोज सीधे TVmaze को भेजी जाती है।';

  @override
  String get extOfficialAnilist =>
      'ऐनिमे की सार्वजनिक जानकारी खोजें। खोज सीधे AniList को भेजी जाती है।';

  @override
  String get extOfficialTavily => 'अपनी Tavily कुंजी और कोटे से वेब पर खोजें।';

  @override
  String get extOfficialEnable => 'चालू करें';

  @override
  String get extOfficialConnectTavily => 'Tavily कनेक्ट करें';

  @override
  String get extOfficialGetKey => 'API कुंजी पाएँ';

  @override
  String get extOfficialKey => 'Tavily API कुंजी';

  @override
  String get extOfficialKeyNotice =>
      'OpenPlayX API कुंजी को सिर्फ़ ऐप के मौजूदा सत्र तक रखता है। ऐप पूरी तरह बंद करने के बाद इसे फिर से डालें। जाँच के लिए एक Tavily खोज की जाती है, जिसमें आपके खाते के क्रेडिट खर्च हो सकते हैं।';

  @override
  String get tavilyGetKeyStep => '1. Tavily API कुंजी पाएँ';

  @override
  String get tavilyGetKeyStepHint =>
      'Tavily डैशबोर्ड में साइन इन करें और अपनी API कुंजी कॉपी करें।';

  @override
  String get tavilyConnectStep => '2. कुंजी पेस्ट करें और कनेक्ट करें';

  @override
  String get tavilyConnectStepHint =>
      'कुंजी को ऊपर के फ़ील्ड में पेस्ट करें, फिर “जाँचें और कनेक्ट करें” चुनें।';

  @override
  String get extOfficialVerify => 'जाँचें और कनेक्ट करें';

  @override
  String get extOfficialQuota =>
      'सेवा की अनुरोध सीमा या कोटा पूरा हो गया है। बाद में फिर कोशिश करें।';

  @override
  String get extOfficialUpdateKey => 'API कुंजी अपडेट करें';

  @override
  String get extOfficialEnableTvmaze => 'TVmaze चालू करें';

  @override
  String get extOfficialEnableAnilist => 'AniList चालू करें';

  @override
  String get extOfficialSearchTvmaze => 'TVmaze में खोजें';

  @override
  String get extOfficialSearchAnilist => 'AniList में खोजें';

  @override
  String get extOfficialSearchTavily => 'Tavily में खोजें';

  @override
  String get extPresets => 'OpenPlayX के साथ शामिल';

  @override
  String get extPresetHint =>
      'जोड़ने के लिए टैप करें। पते या टोकन की ज़रूरत नहीं है।';

  @override
  String get extServiceAddress => 'सेवा का पता';

  @override
  String get extAccessToken => 'ऐक्सेस टोकन';

  @override
  String get extNameOptional => 'नाम (वैकल्पिक)';

  @override
  String get extDetected => 'पहचान का नतीजा';

  @override
  String get extTools => 'टूल';

  @override
  String get extConnect => 'कनेक्ट करें और पहचानें';

  @override
  String get scanStatusPending => 'स्कैन नहीं हुआ';

  @override
  String get scanStatusScanning => 'स्कैन हो रहा है';

  @override
  String get scanStatusDone => 'स्कैन पूरा हुआ';

  @override
  String get scanStatusFailed => 'स्कैन विफल रहा';

  @override
  String get scanStatusInterrupted => 'स्कैन बीच में रुक गया';

  @override
  String get scanRescanHint => 'कृपया फिर से स्कैन करें';

  @override
  String get libraryDbTooNew =>
      'यह लाइब्रेरी ऐप के नए वर्शन से बनी है। ऐप अपडेट करें।';

  @override
  String get errConfigUnknownFields =>
      'कॉन्फ़िगरेशन में अज्ञात फ़ील्ड हैं; मूल कॉन्फ़िगरेशन बनाए रखना ज़रूरी है।';

  @override
  String get errRemoteKinds =>
      'रिमोट ऐक्सेस Jellyfin, Emby, Plex, SMB, WebDAV और SFTP के साथ काम करता है।';

  @override
  String get errRemoteProtocolMismatch =>
      'रिमोट सेवा का प्रोटोकॉल मेल नहीं खाता; SMB अभी सिर्फ़ रिमोट मोड में काम करता है।';

  @override
  String get errConfigVersionNoOverwrite =>
      'कॉन्फ़िगरेशन का वर्शन संगत नहीं है; इसके ऊपर सेव नहीं किया जा सकता।';

  @override
  String get errAddressRequired => 'पता डालें।';

  @override
  String get errTimeoutConcurrency =>
      'अनुरोध की समय-सीमा 1–120 सेकंड और एक साथ चलने वाले अनुरोध 1–8 होने चाहिए।';

  @override
  String get errScopeCount =>
      'कम से कम एक ऐक्सेस दायरा सेट करें; ज़्यादा से ज़्यादा 100 दायरे और 100 अपवाद।';

  @override
  String get errScopeRelative =>
      'दायरे और अपवाद रूट के अंदर के सापेक्ष पथ होने चाहिए; .. और पूर्ण पथ की अनुमति नहीं है।';

  @override
  String get errBrowseModeUnsupported =>
      'यह प्लगइन ब्राउज़ करने के इस तरीके के साथ काम नहीं करता।';

  @override
  String get errNoSearchIndex =>
      'इस प्लगइन में अभी खोज या बैकग्राउंड इंडेक्सिंग की सुविधा नहीं है।';

  @override
  String get errLibraryNoDirPolicy =>
      'लाइब्रेरी स्रोतों में अभी फ़ोल्डर नीतियाँ उपलब्ध नहीं हैं।';

  @override
  String get errChooseLocalFolder => 'कोई स्थानीय फ़ोल्डर चुनें।';

  @override
  String get errAddressRelativeSegments =>
      'पते में सापेक्ष पथ के हिस्से नहीं हो सकते।';

  @override
  String get errInvalidServerAddress =>
      'सर्वर का मान्य पता डालें; साइन इन की जानकारी उनके अलग फ़ील्ड में डालें।';

  @override
  String get errSmbAddressFormat =>
      'SMB स्टैंडर्ड पोर्ट 445 इस्तेमाल करता है: smb://host/share/optional-folder।';

  @override
  String errUserIdRequired(String kind) {
    return '$kind की उपयोगकर्ता ID डालें।';
  }

  @override
  String get errSftpUsernameRequired => 'SFTP का उपयोगकर्ता नाम डालें।';

  @override
  String get errServerAddressRequired => 'सर्वर का पता डालें।';

  @override
  String get errInvalidHost => 'मान्य IP, होस्ट नाम या सर्वर का पता डालें।';

  @override
  String get errPortRange => 'पोर्ट 1 से 65535 तक होना चाहिए।';

  @override
  String get errSmbPort =>
      'सिर्फ़ स्टैंडर्ड SMB पोर्ट 445 काम करता है। बिना कस्टम पोर्ट वाला पता इस्तेमाल करें, जैसे 192.168.1.10 या smb://192.168.1.10/Movies।';

  @override
  String get errPathDots => 'पथ में “.” या “..” नहीं हो सकता।';

  @override
  String get errSignInFailed =>
      'साइन इन नहीं हो सका। खाता और पासवर्ड जाँचें या फिर से अनुमति दें।';

  @override
  String get errAddressRedirected =>
      'यह पता किसी दूसरे पते पर भेजता है। सर्वर का असली पता डालें।';

  @override
  String get errCannotConnectService =>
      'सेवा से कनेक्ट नहीं हो सका। पता और नेटवर्क जाँचें।';

  @override
  String get errConnectTimeout => 'कनेक्शन का समय खत्म हो गया। फिर कोशिश करें।';

  @override
  String errKindUsernameRequired(String kind) {
    return '$kind का उपयोगकर्ता नाम डालें।';
  }

  @override
  String get errNoValidSignIn => 'सर्वर से साइन इन का मान्य नतीजा नहीं मिला।';

  @override
  String get errPlexSessionExpired =>
      'साइन इन की समय-सीमा खत्म हो गई। Plex में फिर से साइन इन करें।';

  @override
  String get errPlexServerUnreachable =>
      'इस Plex सर्वर से कनेक्ट नहीं हो सका। देखें कि यह ऑनलाइन है।';

  @override
  String errDlnaHttp(int status) {
    return 'DLNA डिवाइस का अनुरोध विफल रहा (HTTP $status)।';
  }

  @override
  String get errDlnaForeignHost =>
      'DLNA डिवाइस ने किसी दूसरे होस्ट का पता भेजा।';

  @override
  String get errDlnaNotMediaServer =>
      'यह डिवाइस मीडिया सर्वर नहीं है (कंटेंट डायरेक्टरी सेवा नहीं है)।';

  @override
  String get errChooseFolder => 'कोई फ़ोल्डर चुनें।';

  @override
  String get untitled => 'बिना शीर्षक';

  @override
  String get errChooseVideoOrAudio => 'कोई वीडियो या ऑडियो आइटम चुनें।';

  @override
  String get errNoPlayableAddress => 'इस आइटम का चलाने लायक कोई पता नहीं है।';

  @override
  String get plexPartMedia => 'मीडिया';

  @override
  String get errPathOutsideRoot => 'यह पथ सेट किए गए रूट के बाहर है।';

  @override
  String get errOutsideScope =>
      'यह फ़ोल्डर इस कनेक्शन के ऐक्सेस दायरे से बाहर है।';

  @override
  String get errAttachmentTooLarge => 'अटैचमेंट बहुत बड़ा है';

  @override
  String errServiceAccessDenied(String service, int status) {
    return '$service ने ऐक्सेस नहीं दिया (HTTP $status)। उपयोगकर्ता नाम और पासवर्ड जाँचें।';
  }

  @override
  String get errFileNotFound => 'फ़ाइल या फ़ोल्डर मौजूद नहीं है।';

  @override
  String errServiceRequestFailed(String service, int status) {
    return '$service का अनुरोध विफल रहा (HTTP $status)।';
  }

  @override
  String get errFtpRefused => 'FTP सर्वर ने कनेक्शन अस्वीकार कर दिया।';

  @override
  String get errFtpLogin =>
      'FTP में साइन इन नहीं हो सका। उपयोगकर्ता नाम और पासवर्ड जाँचें।';

  @override
  String get errFtpNoBinary =>
      'FTP सर्वर में बाइनरी ट्रांसफ़र की सुविधा नहीं है।';

  @override
  String get errPathChars => 'पथ में ऐसे वर्ण हैं जो काम नहीं करते।';

  @override
  String get errFtpNoPassive => 'FTP सर्वर में पैसिव मोड की सुविधा नहीं है।';

  @override
  String get errFolderNotFoundOrDenied =>
      'फ़ोल्डर मौजूद नहीं है या आपके पास उसका ऐक्सेस नहीं है।';

  @override
  String get errFtpList => 'FTP फ़ोल्डर की सूची नहीं दिखा सका।';

  @override
  String get errFtpNoResume =>
      'FTP सर्वर में बीच से ट्रांसफ़र की सुविधा नहीं है, इसलिए वीडियो आगे-पीछे नहीं किया जा सकता।';

  @override
  String get errFtpRead => 'यह FTP फ़ाइल नहीं पढ़ी जा सकी।';

  @override
  String get errFtpNoSize =>
      'FTP सर्वर ने फ़ाइल का आकार नहीं बताया, इसलिए यह नहीं चल सकती।';

  @override
  String get errSftpLogin =>
      'SFTP में साइन इन नहीं हो सका। उपयोगकर्ता नाम और पासवर्ड जाँचें।';

  @override
  String get errSftpDisabled => 'सर्वर पर SFTP चालू नहीं है।';

  @override
  String get errPathDenied => 'इस पथ को ऐक्सेस करने की अनुमति नहीं है।';

  @override
  String get errSftpRequest => 'SFTP अनुरोध विफल रहा।';

  @override
  String get errSftpConnect => 'SFTP कनेक्शन विफल रहा।';

  @override
  String get errSftpPlay => 'यह SFTP फ़ाइल नहीं चल सकी।';

  @override
  String get errChooseFile => 'कोई फ़ाइल चुनें।';

  @override
  String get errConnectionClosed => 'कनेक्शन बंद है।';

  @override
  String get errUnsafeResourceUrl =>
      'मीडिया सेवा ने संसाधन का असुरक्षित पता भेजा।';

  @override
  String errMediaServerHttp(int status) {
    return 'मीडिया सेवा का अनुरोध विफल रहा (HTTP $status)। पता और साइन इन की जानकारी जाँचें।';
  }

  @override
  String get errServerArtworkUnavailable => 'सर्वर का आर्टवर्क उपलब्ध नहीं है';

  @override
  String get errImageTooLarge => 'इमेज बहुत बड़ी है';

  @override
  String get errNoPlayableVersion =>
      'इस मीडिया का चलाने लायक कोई वर्शन नहीं है।';

  @override
  String get errReselectVersion =>
      'लाइब्रेरी में वापस जाकर फिर से कोई वर्शन चुनें।';

  @override
  String get errServerIdentityMismatch => 'सर्वर आइटम की पहचान मेल नहीं खाती';

  @override
  String plexPartLabel(int index, String container) {
    return 'फ़ाइल $index · $container';
  }

  @override
  String get errNoPlayableFile => 'इस मीडिया में चलाने लायक कोई फ़ाइल नहीं है।';

  @override
  String get errMultiPartUnsupported =>
      'इस मीडिया के कई वर्शन या हिस्से हैं, जिन्हें अभी सीधे नहीं चलाया जा सकता।';

  @override
  String get errMetadataNotThisServer => 'यह मेटाडेटा खोज इस सर्वर की नहीं है';

  @override
  String get errArtworkNotThisServer => 'यह आर्टवर्क इस सर्वर का नहीं है';

  @override
  String get srcFieldFolder => 'फ़ोल्डर';

  @override
  String get srcFieldWorkgroup => 'वर्कग्रुप (वैकल्पिक)';

  @override
  String get srcFieldRegion => 'क्षेत्र (वैकल्पिक)';

  @override
  String srcFieldRequired(String field) {
    return '$field डालें।';
  }

  @override
  String get errResourceNotThisSource =>
      'यह संसाधन इस मीडिया स्रोत का नहीं है।';

  @override
  String get errOutsideAuthorizedFolder =>
      'यह फ़ाइल अनुमति वाले फ़ोल्डर के बाहर है।';

  @override
  String get errOutsideSmbShare => 'यह पथ सेट किए गए SMB शेयर के बाहर है।';

  @override
  String get errSmbListShares =>
      'शेयर की सूची नहीं पढ़ी जा सकी। “उन्नत” में शेयर किए गए फ़ोल्डर का पथ डालें और फिर कोशिश करें।';

  @override
  String get errSmbPlay => 'यह SMB फ़ाइल नहीं चल सकी।';

  @override
  String get errAttachmentNotFound => 'अटैचमेंट नहीं मिला';

  @override
  String get errInvalidFileName => 'फ़ाइल का नाम अमान्य है।';

  @override
  String get errUnknownWriteShare =>
      'यह तय नहीं हो सका कि किस शेयर में लिखना है।';

  @override
  String get errOpenPlayXFolderBlocked =>
      'शेयर में इसी नाम की एक फ़ाइल मौजूद है, इसलिए OpenPlayX फ़ोल्डर नहीं बनाया जा सकता।';

  @override
  String get errTooManySameName =>
      'एक ही नाम की बहुत ज़्यादा फ़ाइलें हैं। पहले OpenPlayX फ़ोल्डर को व्यवस्थित करें।';

  @override
  String get errTempNameConflict =>
      'अस्थायी फ़ाइल के नाम में टकराव है। फिर कोशिश करें।';

  @override
  String get errUploadIncomplete => 'अपलोड अधूरा रहा; अस्थायी फ़ाइल हटा दी गई।';

  @override
  String get errSmbWrite =>
      'SMB पर लिखा नहीं जा सका। देखें कि खाते को इस शेयर में लिखने की अनुमति है।';

  @override
  String get errAttachmentTypeOrLimit =>
      'अटैचमेंट का प्रकार या पढ़ने की सीमा समर्थित नहीं है';

  @override
  String get errSourceMissing =>
      'मीडिया स्रोत मौजूद नहीं है या उसका कॉन्फ़िगरेशन संगत नहीं है।';

  @override
  String get errSourceKindChange =>
      'संपादन के दौरान स्रोत का प्रकार नहीं बदला जा सकता।';

  @override
  String get errTokenRequired => 'कृपया ऐक्सेस टोकन डालें।';

  @override
  String get srcStatusDisabled => 'बंद है';

  @override
  String get srcStatusReady => 'तैयार';

  @override
  String get srcStatusFailed => 'कनेक्शन विफल रहा';

  @override
  String get srcStatusInitialized => 'कनेक्शन की जाँच के लिए तैयार';

  @override
  String get srcStatusSaved => 'सेव किया गया · जाँच बाकी है';

  @override
  String get errArtworkCacheLimit => 'इमेज कैश की यह सीमा समर्थित नहीं है।';

  @override
  String get errExtensions =>
      'फ़ाइल एक्सटेंशन में सिर्फ़ अक्षर, अंक, - और + हो सकते हैं; ज़्यादा से ज़्यादा 256 एक्सटेंशन।';

  @override
  String get errSourceDisabled =>
      'मीडिया स्रोत बंद है; उसका कॉन्फ़िगरेशन बना हुआ है।';

  @override
  String get errPluginDisabled =>
      'यह प्लगइन बंद है; कनेक्शन की सेटिंग बनी हुई हैं।';

  @override
  String get errTokenExpired =>
      'टोकन की समय-सीमा खत्म हो गई। साइन इन की जानकारी अपडेट करें।';

  @override
  String get errReselectLocalFolder =>
      'ऐक्सेस वापस पाने के लिए स्थानीय फ़ोल्डर फिर से चुनें।';

  @override
  String get errCredentialsUnavailable =>
      'साइन इन की जानकारी उपलब्ध नहीं है। फिर से साइन इन करें या जानकारी अपडेट करें।';

  @override
  String get errInstanceChanged =>
      'कनेक्शन की सेटिंग बदल गई है। फिर कोशिश करें।';

  @override
  String get errRequestTimedOut => 'अनुरोध का समय खत्म हो गया।';

  @override
  String get errSourceUnreachable =>
      'मीडिया स्रोत तक नहीं पहुँचा जा सका। पता, अनुमतियाँ और साइन इन की जानकारी जाँचें।';

  @override
  String get errSourceBusy =>
      'मीडिया स्रोत व्यस्त है या उस पर बहुत ज़्यादा अनुरोध हो गए हैं। थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get errCloudQuota =>
      'क्लाउड ड्राइव का डाउनलोड या ऐक्सेस कोटा खत्म हो गया है। कुछ घंटे बाद या कल फिर कोशिश करें।';

  @override
  String get errInvalidPaging => 'पेजिंग के पैरामीटर अमान्य हैं।';

  @override
  String get errInvalidSearchPaging => 'खोज या पेजिंग अमान्य है';

  @override
  String get errSearchUnsupported => 'इस स्रोत में खोज की सुविधा नहीं है';

  @override
  String get errMetadataUnsupported =>
      'इस स्रोत में मेटाडेटा खोजने की सुविधा नहीं है';

  @override
  String get errAttachmentsUnsupported =>
      'इस स्रोत में अटैचमेंट पढ़ने की सुविधा नहीं है';

  @override
  String get errWriteUnsupported => 'इस स्रोत में लिखने की सुविधा नहीं है।';

  @override
  String get errWriteTimeout =>
      'लिखने का समय खत्म हो गया। .openplayx- से शुरू होने वाली अस्थायी फ़ाइलें सर्वर पर रह सकती हैं।';

  @override
  String get errSourceProxyMissing =>
      'यह रिमोट सेवा मौजूदा स्पेस में उपलब्ध नहीं है। सेवा जाँचें और सेटिंग → रिमोट ऐक्सेस में रिफ़्रेश करें।';

  @override
  String get errReloadBeforeTest =>
      'जाँच से पहले कॉन्फ़िगरेशन फिर से लोड करें।';

  @override
  String get errTestTimeout => 'कनेक्शन की जाँच का समय खत्म हो गया।';

  @override
  String get errTestFailed =>
      'कनेक्शन की जाँच विफल रही। पता, अनुमतियाँ और साइन इन की जानकारी जाँचें।';

  @override
  String get errManualScanDisabled =>
      'इस स्रोत के लिए मैन्युअल फ़ाइल स्कैन चालू नहीं है।';

  @override
  String get errScanLimit => 'स्कैन की सीमा 1–5000 होनी चाहिए।';

  @override
  String get errScanPageLimit =>
      'स्कैन 1000 फ़ोल्डर पेज की सीमा तक पहुँच गया। ऐक्सेस का दायरा छोटा करें।';

  @override
  String get errScanConfigChanged =>
      'स्कैन के दौरान स्रोत की सेटिंग बदल गई। फिर से स्कैन करें।';

  @override
  String get errTooManyQueued =>
      'इस स्रोत के लिए बहुत ज़्यादा अनुरोध कतार में हैं। बाद में फिर कोशिश करें।';

  @override
  String get credNotRequired => 'साइन इन की ज़रूरत नहीं है';

  @override
  String get credMissing => 'साइन इन की जानकारी नहीं है';

  @override
  String get credConfigured => 'साइन इन की जानकारी सेव है · जाँच बाकी है';

  @override
  String get credExpiring => 'टोकन की समय-सीमा 7 दिनों के अंदर खत्म हो जाएगी';

  @override
  String get credExpired => 'टोकन की समय-सीमा खत्म हो गई';

  @override
  String get credRejected =>
      'पहचान की पुष्टि विफल रही · साइन इन की जानकारी अपडेट करें';

  @override
  String get credVerified => 'कनेक्शन की पुष्टि हो गई';

  @override
  String get errConfigDbTooNew =>
      'स्थानीय कॉन्फ़िगरेशन डेटाबेस ऐप के नए वर्शन का है। ऐप अपडेट करें।';

  @override
  String get errConfigVersionKept =>
      'कॉन्फ़िगरेशन का वर्शन संगत नहीं है; मूल डेटा सुरक्षित रखा गया है।';

  @override
  String get errInstanceMetaMismatch =>
      'कनेक्शन का कॉन्फ़िगरेशन उसके मेटाडेटा से मेल नहीं खाता।';

  @override
  String get errInstanceQuarantined =>
      'कनेक्शन का कॉन्फ़िगरेशन असंगत या खराब है; उसे अलग कर दिया गया है और मूल डेटा सुरक्षित है।';

  @override
  String get errInstanceNoOverwrite =>
      'असंगत वर्शन वाले कनेक्शन कॉन्फ़िगरेशन के ऊपर सेव नहीं किया जा सकता।';

  @override
  String get errConfigChangedElsewhereEdit =>
      'कॉन्फ़िगरेशन किसी दूसरी विंडो में बदला गया है। संपादित करने से पहले फिर से लोड करें।';

  @override
  String get errConfigChangedDelete =>
      'कॉन्फ़िगरेशन अपडेट हो गया है। मिटाने से पहले फिर से लोड करें।';

  @override
  String get errDefaultInstanceChanged =>
      'डिफ़ॉल्ट स्रोत की सेटिंग अपडेट हो गई है। फिर से लोड करें।';

  @override
  String get errSettingsChangedElsewhere =>
      'सेटिंग किसी दूसरी विंडो में बदली गई है। फिर से लोड करें।';

  @override
  String get pickerVideoAudio => 'वीडियो और ऑडियो';

  @override
  String get pickerAllFiles => 'सभी फ़ाइलें';

  @override
  String get errSeriesIdentityConflict =>
      'सीरीज़ या सीज़न की पहचान में टकराव है';

  @override
  String get errInfoChangedReload =>
      'जानकारी बदल गई है। फिर से लोड करके दोबारा कोशिश करें';

  @override
  String get errWorkIdConflict =>
      'शीर्षक की ID में टकराव है; आपको खुद पुष्टि करनी होगी';

  @override
  String get errInvalidFieldValue => 'फ़ील्ड का मान अमान्य है';

  @override
  String get errPosterNotThisWork => 'यह पोस्टर इस शीर्षक का नहीं है';

  @override
  String get errRemoteConfigVersion =>
      'रिमोट ऐक्सेस कॉन्फ़िगरेशन का वर्शन असंगत है या उसमें अज्ञात फ़ील्ड हैं।';

  @override
  String get errRemoteOutboundCredential =>
      '“outbound” सेटिंग और उसकी साइन इन जानकारी, दोनों शामिल करें।';

  @override
  String get errRemoteUuidPlacement =>
      'UUID सिर्फ़ credential में रखा जा सकता है।';

  @override
  String get errRemoteCredentialInvalid => 'रिमोट क्रेडेंशियल अमान्य है।';

  @override
  String get errRemoteProxiesInvalid =>
      'प्रॉक्सी के नाम खाली नहीं होने चाहिए और हर नाम अलग होना चाहिए; remotePort मान्य पोर्ट होना चाहिए।';

  @override
  String get errRemotePolicyUnsupported =>
      'यह रिमोट कनेक्शन नीति समर्थित नहीं है।';

  @override
  String get errRemoteLanNeedsHttps =>
      'LAN के अपने-आप ऐक्सेस के लिए HTTPS एंडपॉइंट और पेयर किए गए प्रमाणपत्र का SHA-256 ज़रूरी है।';

  @override
  String get errRemoteUnknownField => 'रिमोट ऐक्सेस का अज्ञात फ़ील्ड।';

  @override
  String get errRemoteChooseProxy => 'रिमोट ऐक्सेस के लिए प्रॉक्सी चुनें।';

  @override
  String get errRemoteEndpoint =>
      'रिमोट ऐक्सेस के लिए मान्य HTTP(S) या SMB सेवा एंडपॉइंट ज़रूरी है।';

  @override
  String get errRemoteProxyRef =>
      'प्रॉक्सी का नाम, remotePort और क्रेडेंशियल संदर्भ जाँचें।';

  @override
  String get errRemoteProxyHost =>
      'प्रॉक्सी होस्ट या कॉन्फ़िगरेशन की लंबाई अमान्य है।';

  @override
  String get errRemoteTlsName => 'प्रॉक्सी के TLS सर्वर का नाम अमान्य है।';

  @override
  String get errRemoteNeedsVless =>
      'पेयरिंग के लिए ऐसा VLESS TLS/REALITY आउटबाउंड चाहिए जिसमें प्रमाणपत्र की जाँच चालू हो।';

  @override
  String get errRemoteCaPrivateKey =>
      'CA कॉन्फ़िगरेशन में निजी कुंजी नहीं हो सकती।';

  @override
  String get errRemoteRealityPublic =>
      'REALITY क्लाइंट सिर्फ़ सार्वजनिक पैरामीटर रखता है।';

  @override
  String get errRemoteAuthHeader =>
      'ट्रांसपोर्ट के प्रमाणीकरण हेडर सार्वजनिक रूट कॉन्फ़िगरेशन में नहीं लिखे जा सकते।';

  @override
  String get errRemoteTlsField =>
      'TLS कॉन्फ़िगरेशन का यह फ़ील्ड समर्थित नहीं है।';

  @override
  String get errRemoteConfigTooLarge => 'कॉन्फ़िगरेशन बहुत बड़ा है।';

  @override
  String get errRemoteInvalidJson =>
      'JSON अमान्य है। Relay से एक्सपोर्ट की गई पूरी सेटिंग पेस्ट करें।';

  @override
  String get errRemoteAppConfigShape =>
      'ऐप कॉन्फ़िगरेशन ऐसा JSON ऑब्जेक्ट होना चाहिए जिसमें सिर्फ़ “outbound” (ऑब्जेक्ट) और “proxies” (ऐरे) हों।';

  @override
  String get errRemoteProxyShape =>
      'हर प्रॉक्सी में सिर्फ़ “name” (स्ट्रिंग) और “remotePort” (पोर्ट) होना चाहिए।';

  @override
  String get errRemoteProxiesEmpty =>
      'proxies खाली नहीं हो सकता और हर नाम अलग होना चाहिए।';

  @override
  String get errRemoteOutsideEndpoint =>
      'यह अनुरोध अनुमति वाले सेवा एंडपॉइंट के बाहर है।';

  @override
  String get errRemoteRedirectElsewhere =>
      'यह फ़ाइल दूर से नहीं चलाई जा सकती: सर्वर इसे किसी दूसरी वेबसाइट पर भेज देता है। इसे अपने घर के नेटवर्क पर चलाएँ।';

  @override
  String get errRemoteCertMismatch =>
      'सेवा का प्रमाणपत्र पेयर की गई पहचान से मेल नहीं खाता।';

  @override
  String get errRemoteOutsidePaired => 'यह कनेक्शन पेयर की गई सेवा के बाहर है।';

  @override
  String get errRemoteLanUnreachable =>
      'LAN सेवा तक नहीं पहुँचा जा सका या उसकी पहचान की जाँच विफल रही।';

  @override
  String get errRemoteCellularBlocked =>
      'मोबाइल डेटा पर रिमोट ऐक्सेस बंद है या मौजूदा नेटवर्क का पता नहीं चल सका।';

  @override
  String get errRemoteCellularUnknown =>
      'मोबाइल डेटा की स्थिति पता नहीं चली, इसलिए रिमोट कनेक्शन रोक दिया गया।';

  @override
  String get errRemoteNoCore =>
      'इस बिल्ड में रिमोट कनेक्शन कोर नहीं है। ऐसा बिल्ड इंस्टॉल करें जिसमें sing-box शामिल हो।';

  @override
  String get errRemoteNativeConfigTooLarge =>
      'रिमोट कनेक्शन कॉन्फ़िगरेशन बहुत बड़ा है।';

  @override
  String get errRemoteCoreStart =>
      'रिमोट कोर शुरू नहीं हो सका। रूट कॉन्फ़िगरेशन जाँचें।';

  @override
  String get rtDisabled => 'बंद है';

  @override
  String get rtUnchecked => 'जाँच नहीं हुई';

  @override
  String get rtStarting => 'शुरू हो रहा है';

  @override
  String get rtBlocked => 'ध्यान देने की ज़रूरत है';

  @override
  String get rtError => 'त्रुटि';

  @override
  String get rtDraining => 'समाप्त हो रहा है';

  @override
  String get healthLastOk => 'पिछला कनेक्शन सफल रहा';

  @override
  String get healthLocal => 'यह डिवाइस';

  @override
  String get plgDraining =>
      'नए कॉल रोके गए हैं; प्लेबैक या टास्क पूरे होने का इंतज़ार है';

  @override
  String plgDependencyBlocked(String name) {
    return 'निर्भरता “$name” बंद है या उपलब्ध नहीं है';
  }

  @override
  String get plgNoInstanceAdded => 'अभी कोई कनेक्शन नहीं जोड़ा गया';

  @override
  String get plgAllInstancesDisabled => 'सभी कनेक्शन बंद हैं';

  @override
  String get plgInstanceFailing => 'एक कनेक्शन विफल रहा';

  @override
  String get plgSomeInstancesBlocked =>
      'कुछ कनेक्शन पर ध्यान देने की ज़रूरत है';

  @override
  String get plgNfoInstance => 'पास की फ़ाइलों के नियम';

  @override
  String get plgNoTmdb => 'इस बिल्ड में TMDB सेटिंग शामिल नहीं है';

  @override
  String get plgTmdbInstance => 'TMDB सेटिंग';

  @override
  String get plgTmdbNoToken => 'ऐक्सेस टोकन सेट नहीं है';

  @override
  String get plgNoFfmpeg =>
      'इस प्लैटफ़ॉर्म या बिल्ड में FFmpeg मीडिया प्रोसेसिंग शामिल नहीं है';

  @override
  String get plgFfmpegInstance => 'डिवाइस पर प्रोसेसिंग';

  @override
  String get plgModelNotConfigured => 'मॉडल या कुंजी सेट नहीं है';

  @override
  String get plgNoSources => 'इस बिल्ड में मीडिया स्रोत शामिल नहीं हैं';

  @override
  String get plgNoAsr => 'इस बिल्ड में आवाज़ की पहचान शामिल नहीं है';

  @override
  String plgModelDetail(String model) {
    return 'मॉडल $model';
  }

  @override
  String get plgLocalAsrUnavailable =>
      'आवाज़ पहचानने का स्थानीय इंजन उपलब्ध नहीं है';

  @override
  String get errTmdbTokenRequired => 'TMDB का रीड ऐक्सेस टोकन सेट करें';

  @override
  String get errQueryCancelled => 'खोज रद्द कर दी गई';

  @override
  String get errTmdbResponseTooLarge => 'TMDB का जवाब बहुत बड़ा है';

  @override
  String get errTmdbAuth =>
      'TMDB में पहचान की पुष्टि विफल रही। टोकन अपडेट करें';

  @override
  String get errTmdbNotFound => 'TMDB पर यह आइटम मौजूद नहीं है';

  @override
  String get errTmdbRateLimited =>
      'TMDB के लिए बहुत ज़्यादा अनुरोध हो गए। बाद में फिर कोशिश करें।';

  @override
  String get errTmdbUnavailable => 'TMDB अस्थायी रूप से उपलब्ध नहीं है';

  @override
  String get errTmdbRequestFailed => 'TMDB का अनुरोध विफल रहा';

  @override
  String get errTmdbInvalidResponse => 'TMDB के जवाब का फ़ॉर्मैट अमान्य है';

  @override
  String get errTmdbUnreachable => 'TMDB से कनेक्ट नहीं हो सका। नेटवर्क जाँचें';

  @override
  String get errTmdbNoAttachments => 'TMDB स्रोत के अटैचमेंट नहीं पढ़ता';

  @override
  String get errTmdbInvalidIds => 'TMDB ID या सीज़न/एपिसोड नंबर अमान्य है';

  @override
  String get errIdentifySeriesFirst =>
      'पहले सीरीज़ पहचानें, फिर सीज़न और एपिसोड चुनें';

  @override
  String get errTmdbRefRequired => 'जानकारी के लिए TMDB संदर्भ ज़रूरी है';

  @override
  String get errTmdbInvalidIdentity => 'TMDB आइटम की पहचान या शीर्षक अमान्य है';

  @override
  String get errBangumiResponseTooLarge => 'Bangumi का जवाब बहुत बड़ा है';

  @override
  String get errBangumiAuth => 'Bangumi ने अनुरोध अस्वीकार कर दिया';

  @override
  String get errBangumiNotFound => 'Bangumi पर यह आइटम मौजूद नहीं है';

  @override
  String get errBangumiRateLimited =>
      'Bangumi के लिए बहुत ज़्यादा अनुरोध हो गए। बाद में फिर कोशिश करें।';

  @override
  String get errBangumiUnavailable => 'Bangumi अस्थायी रूप से उपलब्ध नहीं है';

  @override
  String get errBangumiRequestFailed => 'Bangumi अनुरोध विफल रहा';

  @override
  String get errBangumiInvalidResponse =>
      'Bangumi के जवाब का फ़ॉर्मैट अमान्य है';

  @override
  String get errBangumiUnreachable =>
      'Bangumi से कनेक्ट नहीं हो सका। नेटवर्क जाँचें';

  @override
  String get errBangumiNoAttachments => 'Bangumi स्रोत के अटैचमेंट नहीं पढ़ता';

  @override
  String get errBangumiInvalidIds => 'अमान्य Bangumi ID या सीज़न/एपिसोड नंबर';

  @override
  String get errBangumiRefRequired => 'जानकारी के लिए Bangumi संदर्भ ज़रूरी है';

  @override
  String get errBangumiInvalidIdentity =>
      'Bangumi आइटम की पहचान या शीर्षक अमान्य है';

  @override
  String get errNfoRefRequired =>
      'NFO की जानकारी के लिए अटैचमेंट संदर्भ ज़रूरी है';

  @override
  String get errNfoParse => 'NFO को पढ़ा नहीं जा सका';

  @override
  String get errNfoTooLarge => 'NFO 1 MiB से बड़ा है';

  @override
  String get errNfoDtd => 'NFO में DTD और एंटिटी डिक्लेरेशन की अनुमति नहीं है';

  @override
  String get errNfoTooManyNodes => 'NFO में बहुत ज़्यादा नोड हैं';

  @override
  String get errNfoTooDeep => 'NFO की नेस्टिंग बहुत गहरी है';

  @override
  String get errNfoType => 'NFO आइटम का यह प्रकार समर्थित नहीं है';

  @override
  String get errNfoFieldTooLong => 'NFO का एक फ़ील्ड बहुत लंबा है';

  @override
  String get errInvalidMetadataQuery => 'मेटाडेटा खोज के पैरामीटर अमान्य हैं';

  @override
  String get errMetadataQueryUnsupported =>
      'इस मेटाडेटा सेवा में ऐसी खोज की सुविधा नहीं है';

  @override
  String get errMediaKindUnsupported =>
      'इस तरह के मीडिया के लिए मेटाडेटा उपलब्ध नहीं है';

  @override
  String get errBackgroundIdentify => 'बैकग्राउंड में पहचान विफल रही';

  @override
  String get errQueryStale =>
      'खोज की समय-सीमा खत्म हो गई या उसे रद्द कर दिया गया';

  @override
  String get errTmdbConfigChanged => 'TMDB की सेटिंग बदल गई है';

  @override
  String get errRequeryCandidates => 'विकल्प फिर से खोजें';

  @override
  String get errChooseEpisodeFirst => 'पहले कोई सीज़न और एपिसोड चुनें';

  @override
  String get errCandidateNotThisQuery => 'यह विकल्प इस खोज का नहीं है';

  @override
  String get errDetailIdentityMismatch => 'जानकारी की पहचान मेल नहीं खाती';

  @override
  String get errReloadCandidates => 'विकल्प फिर से लोड करें';

  @override
  String get errInvalidLocalCandidate => 'स्थानीय विकल्प अमान्य है';

  @override
  String get errChooseSeriesFirst => 'पहले कोई सीरीज़ चुनें';

  @override
  String get errConfirmMatchFirst => 'पहले मिलान की पुष्टि करें';

  @override
  String get errCatalogTooLarge =>
      'कैटलॉग बहुत बड़ा है। मेटाडेटा का दायरा छोटा करें';

  @override
  String get errCursorStuck => 'पेजिंग कर्सर आगे नहीं बढ़ा';

  @override
  String get errEpisodeSeasonMissing => 'इस एपिसोड का सीज़न मौजूद नहीं है';

  @override
  String get errSourceConfigChanged => 'स्रोत कॉन्फ़िगरेशन बदल गया';

  @override
  String get errInvalidYear => 'साल अमान्य है';

  @override
  String get catSourceBrowse => 'फ़ोल्डर ब्राउज़ करें';

  @override
  String get catSourceBrowseDesc => 'इस स्रोत के फ़ोल्डर और फ़ाइलें दिखाएँ';

  @override
  String get catSourceResolve => 'चलाएँ';

  @override
  String get catSourceResolveDesc =>
      'चुना गया आइटम प्लेयर को दें; वह अपने मूल कनेक्शन से ही जुड़ा रहता है';

  @override
  String get catSourceAttachments => 'अटैचमेंट पढ़ें';

  @override
  String get catSourceAttachmentsDesc =>
      'NFO और बाहरी सबटाइटल जैसी छोटी फ़ाइलें पढ़ें (आकार की सीमा के साथ)';

  @override
  String get catSearchMedia => 'मीडिया खोजें';

  @override
  String get catSearchMediaDesc => 'सर्वर पर फ़िल्में और शो खोजें';

  @override
  String get catMetadataLookup => 'मेटाडेटा';

  @override
  String get catMetadataLookupDesc =>
      'मीडिया सर्वर का व्यवस्थित किया हुआ मेटाडेटा पढ़ें';

  @override
  String get catSourceWrite => 'नई फ़ाइलें लिखें';

  @override
  String get catSourceWriteDesc =>
      'ऐप में बनाई गई क्लिप और बाहरी डाउनलोड को स्रोत के फ़ोल्डर में नई फ़ाइलों के रूप में सेव करें; मौजूदा फ़ाइलों के ऊपर कभी नहीं लिखा जाता और हर बार पुष्टि ज़रूरी है';

  @override
  String get catSummaryLocal => 'इस डिवाइस के या माउंट किए गए फ़ोल्डर';

  @override
  String get catSummarySmb => 'Windows शेयर और NAS SMB शेयर';

  @override
  String get catSummaryWebdav => 'WebDAV क्लाउड ड्राइव या NAS फ़ोल्डर';

  @override
  String get catSummaryFtp => 'FTP सर्वर फ़ोल्डर';

  @override
  String get catSummarySftp => 'SSH से ऐक्सेस किए जाने वाले सर्वर फ़ोल्डर';

  @override
  String get catSummaryS3 => 'S3 के अनुकूल ऑब्जेक्ट स्टोरेज बकेट';

  @override
  String get catSummaryPlex => 'Plex मीडिया सर्वर';

  @override
  String get catSummaryJellyfin => 'Jellyfin मीडिया सर्वर';

  @override
  String get catSummaryEmby => 'Emby मीडिया सर्वर';

  @override
  String get catSummaryDlna => 'स्थानीय नेटवर्क के DLNA मीडिया सर्वर';

  @override
  String get catDataLocal =>
      'सिर्फ़ वही फ़ोल्डर पढ़ता है जिनकी आपने अनुमति दी है।';

  @override
  String get catDataRemote =>
      'ऐप इस डिवाइस से आपके सेट किए गए सर्वर से कनेक्ट होता है; फ़ाइल और फ़ोल्डर के नाम AI चैट में दिखते हैं (सिर्फ़ तब, जब AI के इस्तेमाल की अनुमति हो)।';

  @override
  String get catNfoName => 'NFO मेटाडेटा';

  @override
  String get catNfoSummary => 'आपके वीडियो के साथ रखी .nfo फ़ाइलें पढ़ता है';

  @override
  String get catNfoToggle =>
      'इंपोर्ट की गई जानकारी “इंपोर्ट की गई मीडिया जानकारी” में जाकर मिटाएँ। अपने-आप खोज के लिए अलग स्विच नहीं है।';

  @override
  String get catNfoCap => 'स्थानीय मेटाडेटा';

  @override
  String get catNfoCapDesc =>
      'उसी फ़ोल्डर की NFO फ़ाइलों से फ़िल्म की जानकारी का मिलान करता है';

  @override
  String get catTmdbSummary => 'The Movie Database पर फ़िल्में और शो खोजें';

  @override
  String get catTmdbToggle =>
      'TMDB का इस्तेमाल बंद करने के लिए ऐक्सेस टोकन हटाएँ। अपने-आप खोज के लिए अलग स्विच नहीं है।';

  @override
  String get catTmdbData =>
      'खोज में TMDB को सिर्फ़ फ़ाइल के नाम से निकाला गया शीर्षक और साल भेजा जाता है, फ़ाइल की सामग्री कभी नहीं।';

  @override
  String get catTmdbCap => 'मेटाडेटा खोजें';

  @override
  String get catTmdbCapDesc =>
      'फ़िल्में और शो खोजें और उनका मिलान करें; सेव करने का काम ऐप करता है';

  @override
  String get catFfmpegName => 'FFmpeg मीडिया प्रोसेसिंग';

  @override
  String get catFfmpegSummary =>
      'स्नैपशॉट, मीडिया की जाँच, ट्रांसकोडिंग और ऑडियो निकालना';

  @override
  String get catFfmpegData =>
      'मीडिया को इसी डिवाइस पर प्रोसेस करता है; नतीजे ऐप के फ़ोल्डर में रखे जाते हैं।';

  @override
  String get catProbe => 'मीडिया की जाँच';

  @override
  String get catProbeDesc => 'अवधि, कोडेक और ट्रैक पढ़ें';

  @override
  String get catTranscode => 'ट्रांसकोड करें';

  @override
  String get catTranscodeDesc =>
      'प्रीसेट के अनुसार नई फ़ाइल में ट्रांसकोड करें';

  @override
  String get dvHdr10LossWarning =>
      'यह एक्सपोर्ट सिर्फ़ HDR10 में है। Dolby Vision का मेटाडेटा और एन्हांसमेंट लेयर हटा दिए गए हैं; FEL की अतिरिक्त बारीकियाँ नहीं रहेंगी।';

  @override
  String get catDetectSkips => 'इंट्रो और आउट्रो पहचानें';

  @override
  String get catDetectSkipsDesc =>
      'सीज़न के ऑडियो की इसी डिवाइस पर तुलना करें और स्किप करने का हिस्सा ठीक करें';

  @override
  String get skipIntro => 'इंट्रो स्किप करें';

  @override
  String get skipOutro => 'आउट्रो स्किप करें';

  @override
  String get skipAdjust => 'स्किप करने का हिस्सा बदलें';

  @override
  String get skipStartHere => 'शुरुआत मौजूदा स्थिति पर सेट करें';

  @override
  String get skipEndHere => 'अंत मौजूदा स्थिति पर सेट करें';

  @override
  String get skipDismiss => 'इस प्लेबैक में छिपाएँ';

  @override
  String get catExtractSubtitle => 'सबटाइटल निकालें';

  @override
  String get catExtractSubtitleDesc =>
      'वीडियो में मौजूद टेक्स्ट या तस्वीर वाले सबटाइटल ट्रैक एक्सपोर्ट करें';

  @override
  String get catExtractAudio => 'ऑडियो निकालें';

  @override
  String get catExtractAudioDesc =>
      'पहचान या सेव करने के लिए ऑडियो ट्रैक एक्सपोर्ट करें';

  @override
  String get catSnapshot => 'स्नैपशॉट';

  @override
  String get catSnapshotDesc => 'दिए गए समय का फ़्रेम कैप्चर करें';

  @override
  String get catAsrName => 'आवाज़ की पहचान';

  @override
  String get catAsrSummary =>
      'वीडियो के लिए मूल भाषा में सबटाइटल और ट्रांसक्रिप्ट बनाएँ';

  @override
  String get catAsrCapDesc =>
      'मूल भाषा में सबटाइटल/ट्रांसक्रिप्ट बनाएँ; अनुवाद नहीं होता';

  @override
  String get catLlmName => 'चैट मॉडल';

  @override
  String get catLlmSummary => 'AI असिस्टेंट के लिए बड़ा भाषा मॉडल देता है';

  @override
  String get catLlmToggle =>
      '“AI चैट और वॉइस इनपुट” में मॉडल सेट करें या हटाएँ; यह कभी ऐसे टूल नहीं बनाता जो खुद को ही कॉल करें।';

  @override
  String get catLlmData =>
      'चैट की सामग्री, पेज के सारांश और टूल के नतीजे सेट की गई मॉडल सेवा को भेजे जाते हैं, जिसमें पैसे लग सकते हैं।';

  @override
  String get catLlmCap => 'चैट में तर्क';

  @override
  String get catLlmCapDesc => 'AI असिस्टेंट के लिए जवाब और टूल कॉल बनाएँ';

  @override
  String get catCategorySource => 'मीडिया स्रोत';

  @override
  String get catCategoryMetadata => 'मेटाडेटा';

  @override
  String get catCategoryMediaProcessing => 'मीडिया प्रोसेसिंग';

  @override
  String get catCategorySpeech => 'सबटाइटल बनाना';

  @override
  String get catLocationNetwork => 'नेटवर्क स्टोरेज';

  @override
  String get catLocationSelfHosted => 'खुद होस्ट की गई सेवा';

  @override
  String get catLocationCloudApi => 'क्लाउड API';

  @override
  String get webSearchPresetName => 'वेब खोज';

  @override
  String get webSearchCloudHint =>
      'API कुंजी के बिना OpenPlayX की वेब खोज इस्तेमाल करें। प्लैटफ़ॉर्म की इस्तेमाल सीमाएँ लागू होती हैं।';

  @override
  String get errAssistantConfig =>
      'मान्य HTTPS API बेस URL (http सिर्फ़ इसी डिवाइस के सर्वर के लिए, जैसे http://localhost:11434/v1), मॉडल और आउटपुट सीमा (128–16384) डालें';

  @override
  String get errExtRootAddress =>
      'सेवा का रूट पता डालें, जैसे https://bt.example.com';

  @override
  String get errExtHttpsRequired =>
      'सार्वजनिक पतों के लिए HTTPS ज़रूरी है; HTTP की अनुमति सिर्फ़ LAN या इसी डिवाइस के पतों के लिए है';

  @override
  String get errExtTokenRequired => 'ऐक्सेस टोकन डालें';

  @override
  String get errExtTimeout => 'कनेक्शन का समय खत्म हो गया';

  @override
  String get errExtUnreachable => 'इस पते से कनेक्ट नहीं हो सका';

  @override
  String get errExtConnectorKeyMissing =>
      'इस डिवाइस पर ऐक्सेस टोकन नहीं है। यहाँ टोकन डालें या इस Connector को पासवर्ड सिंक करने की अनुमति दें।';

  @override
  String get errExtTls => 'TLS प्रमाणपत्र की पुष्टि विफल रही';

  @override
  String get errExtTooLarge => 'सेवा ने बहुत ज़्यादा डेटा भेजा';

  @override
  String errExtRejected(String reason) {
    return 'सेवा ने अनुरोध अस्वीकार कर दिया: $reason';
  }

  @override
  String errExtError(String code) {
    return 'सेवा ने त्रुटि भेजी ($code)';
  }

  @override
  String get errExtTokenInvalid => 'ऐक्सेस टोकन अमान्य है';

  @override
  String get errExtNoMcp => 'इस पते पर MCP एंडपॉइंट नहीं है';

  @override
  String get errArtworkCancelled => 'इमेज लोड करना रद्द हो गया';

  @override
  String get errArtworkQuota => 'इमेज कैश में पर्याप्त जगह नहीं है';

  @override
  String get errArtworkUnauthorized => 'इमेज के पते को अनुमति नहीं है';

  @override
  String get errArtworkTypeSize => 'इमेज का प्रकार या आकार अमान्य है';

  @override
  String get errArtworkEmptyOrLarge => 'इमेज खाली है या बहुत बड़ी है';

  @override
  String get errArtworkContentType =>
      'इमेज की सामग्री का यह प्रकार समर्थित नहीं है';

  @override
  String get errArtworkDecodeSize => 'डीकोड की गई इमेज बहुत बड़ी है';

  @override
  String get errArtworkWait => 'इमेज लोड होने का इंतज़ार करें';

  @override
  String get errLibraryClosing => 'लाइब्रेरी बंद हो रही है';

  @override
  String get errNameRequired => 'नाम डालें';

  @override
  String get errSeasonCycle => 'स्रोत से मिला सीज़न/एपिसोड का संबंध चक्रीय है';

  @override
  String get errInvalidPagingShort => 'पेजिंग अमान्य है';

  @override
  String get errTitleRequired => 'शीर्षक डालें';

  @override
  String get errScanRunning => 'स्कैन पहले से चल रहा है।';

  @override
  String get errFileSourceMissing => 'फ़ाइल स्रोत मौजूद नहीं है';

  @override
  String get errFileSourceDisabled => 'फ़ाइल स्रोत बंद है';

  @override
  String get errSourceScanDisabled => 'इस स्रोत के लिए स्कैन चालू नहीं है';

  @override
  String get errScanTooLarge => 'स्कैन का दायरा बहुत बड़ा है। इसे छोटा करें';

  @override
  String get errScanBindingChanged =>
      'कनेक्शन या फ़ाइल स्रोत बदल गया है। फिर से स्कैन करें।';

  @override
  String get errSourceIdentityMismatch => 'स्रोत की पहचान मेल नहीं खाती';

  @override
  String get errSourceCursorStuck => 'स्रोत की सूची अगले पेज पर नहीं बढ़ी';

  @override
  String get errScanIncomplete =>
      'स्कैन पूरा नहीं हुआ। स्रोत जाँचें और फिर कोशिश करें';

  @override
  String get aiToolContextGet => 'मौजूदा पेज पढ़ें';

  @override
  String get aiToolSourceList => 'मीडिया स्रोतों की सूची देखें';

  @override
  String get aiToolSourceBrowse => 'फ़ोल्डर ब्राउज़ करें';

  @override
  String get aiToolLibraryQuery => 'लाइब्रेरी में खोजें';

  @override
  String get aiToolMediaGet => 'मीडिया की जानकारी देखें';

  @override
  String get aiToolNfoRead => 'NFO मेटाडेटा पढ़ें';

  @override
  String get aiToolSearchMedia => 'मीडिया खोजें';

  @override
  String get aiToolProgressQuery => 'देखने की प्रगति देखें';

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
  String get aiToolMediaProcessingCapabilities =>
      'मीडिया प्रोसेसिंग की क्षमताएँ देखें';

  @override
  String get aiToolMediaProbe => 'मीडिया का विश्लेषण करें';

  @override
  String get aiToolMediaTranscode => 'ट्रांसकोड / क्लिप';

  @override
  String get aiToolMediaExtractAudio => 'ऑडियो निकालें';

  @override
  String get aiToolMediaSnapshot => 'स्नैपशॉट';

  @override
  String get aiToolMediaSaveToSource => 'वापस स्रोत में सेव करें';

  @override
  String get aiToolTaskGet => 'प्रोसेसिंग टास्क की स्थिति देखें';

  @override
  String get aiToolTaskList => 'प्रोसेसिंग टास्क की सूची देखें';

  @override
  String get aiToolTaskCancel => 'प्रोसेसिंग टास्क रद्द करें';

  @override
  String get aiToolTaskRetry => 'प्रोसेसिंग टास्क फिर चलाएँ';

  @override
  String get aiToolSpeechRecognitionStatus => 'आवाज़ पहचान की स्थिति देखें';

  @override
  String get aiToolSubtitleGenerate => 'सबटाइटल बनाएँ';

  @override
  String get aiToolTranscriptGenerate => 'ट्रांसक्रिप्ट बनाएँ';

  @override
  String get aiToolSubtitleTaskGet => 'सबटाइटल टास्क की स्थिति देखें';

  @override
  String get aiToolSubtitleTaskCancel => 'सबटाइटल टास्क रद्द करें';

  @override
  String get aiToolSubtitleSave => 'सबटाइटल सेव करें';

  @override
  String get aiToolPluginStatus => 'प्लगइन की स्थिति देखें';

  @override
  String get aiToolMcpTavilyWebSearch => 'वेब खोज';

  @override
  String get aiToolWebFetch => 'वेब पेज पढ़ें';

  @override
  String get aiArgQuery => 'खोज शब्द';

  @override
  String get aiArgUrl => 'URL';

  @override
  String get aiArgRange => 'दायरा';

  @override
  String get aiArgEnd => 'अंत';

  @override
  String get aiArgWholeMedia => 'पूरा वीडियो';

  @override
  String get aiArgTime => 'समय';

  @override
  String get aiArgPosition => 'स्थिति';

  @override
  String get aiArgPreset => 'प्रीसेट';

  @override
  String get aiArgLanguage => 'भाषा';

  @override
  String get aiArgFormat => 'फ़ॉर्मैट';

  @override
  String get aiArgSpeed => 'गति';

  @override
  String get aiArgVolume => 'आवाज़';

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
  String get aiActivityThinking => 'सोच रहा है';

  @override
  String get aiActivityAnswering => 'जवाब दे रहा है';

  @override
  String get aiActivityRunningDefault => 'चल रहा है';

  @override
  String get aiReasoningStreaming => 'सोच रहा है…';

  @override
  String get aiReasoningDone => 'सोच लिया';

  @override
  String get aiReasoningUnderSecond => 'एक सेकंड से भी कम सोचा';

  @override
  String get aiStillRunning => 'टास्क अब भी बैकग्राउंड में चल रहा है।';

  @override
  String get aiStatusQueued => 'कतार में';

  @override
  String get aiStatusPreparing => 'तैयारी जारी';

  @override
  String get aiStatusRunning => 'चल रहा है';

  @override
  String get aiStatusCancelling => 'रद्द हो रहा है';

  @override
  String get aiStatusSucceeded => 'पूरा हुआ';

  @override
  String get aiStatusFailed => 'विफल';

  @override
  String get aiStatusCancelled => 'रद्द किया गया';

  @override
  String get aiStatusInterrupted => 'बीच में रुका';

  @override
  String get aiStageExtracting => 'ऑडियो निकाला जा रहा है';

  @override
  String get aiStageUploading => 'अपलोड हो रहा है';

  @override
  String get aiStageQueued => 'कतार में';

  @override
  String get aiStageTranscribing => 'आवाज़ पहचानी जा रही है';

  @override
  String get aiStageFormatting => 'सबटाइटल व्यवस्थित हो रहे हैं';

  @override
  String aiArgWaitValue(String seconds) {
    return 'इंतज़ार ≤$seconds सेकंड';
  }

  @override
  String aiStepPreparing(String name) {
    return '$name की तैयारी हो रही है…';
  }

  @override
  String aiStepRunning(String name) {
    return '$name चल रहा है…';
  }

  @override
  String aiStepWaiting(String name) {
    return '$name की अनुमति दें?';
  }

  @override
  String aiStepFailed(String name) {
    return '$name विफल रहा';
  }

  @override
  String aiStepCancelled(String name) {
    return '$name रद्द किया गया';
  }

  @override
  String aiShowAll(int count) {
    return 'सब दिखाएँ ($count वर्ण)';
  }

  @override
  String aiActivityPreparingTool(String name) {
    return 'तैयारी जारी: $name';
  }

  @override
  String aiActivityTool(String name) {
    return 'चल रहा है: $name';
  }

  @override
  String aiActivityConfirm(String name) {
    return 'आपकी पुष्टि का इंतज़ार: $name';
  }

  @override
  String aiStepNumber(int step) {
    return 'चरण $step';
  }

  @override
  String aiReasoningSeconds(int seconds) {
    return '$seconds सेकंड तक सोचा';
  }

  @override
  String aiReasoningMinutes(int minutes) {
    return '$minutes मिनट तक सोचा';
  }

  @override
  String get cloudJianguoyun => 'Jianguoyun';

  @override
  String get cloud123 => '123 Cloud Drive';

  @override
  String get cloudJianguoyunHelp =>
      'अपना खाता और थर्ड-पार्टी ऐप पासवर्ड इस्तेमाल करें। डिफ़ॉल्ट WebDAV फ़ोल्डर बदला जा सकता है।';

  @override
  String get cloud123Help =>
      'पहले देख लें कि आपके 123 खाते में WebDAV की सुविधा है। आधिकारिक कंसोल में दिया गया सटीक URL और साइन इन की जानकारी डालें; उपलब्धता आपके प्लान पर निर्भर करती है।';

  @override
  String get cloudPreset => 'WebDAV प्रीसेट';

  @override
  String get cloudCustom => 'कस्टम WebDAV';

  @override
  String get catSummaryCloudDrive =>
      'अपनी क्लाउड ड्राइव की फ़ाइलें ब्राउज़ करें और चलाएँ।';

  @override
  String get cloudSignIn => 'ब्राउज़र से साइन इन करें';

  @override
  String get cloudSignInHelp =>
      'सिर्फ़ पढ़ने का ऐक्सेस। नीचे रूट फ़ोल्डर चुनें। OneDrive को पूरी तरह डिस्कनेक्ट करने के लिए अपने Microsoft खाते की अनुमतियों से भी इस ऐप को हटाएँ।';

  @override
  String get cloudNotConfigured =>
      'इस बिल्ड में क्लाउड साइन इन उपलब्ध नहीं है। प्रकाशक को OAuth ऐप सेट करना होगा।';

  @override
  String get cloudSignInFailed =>
      'क्लाउड में साइन इन नहीं हो सका। फिर कोशिश करें।';

  @override
  String get cloudUnsupportedOnTv =>
      'इस टीवी पर इस क्लाउड ड्राइव में साइन इन नहीं किया जा सकता। इसे अपने फ़ोन या कंप्यूटर पर इस्तेमाल करें, या यहाँ WebDAV या SMB से अपनी फ़ाइलें जोड़ें।';

  @override
  String get cloudNoBrowser =>
      'इस डिवाइस पर क्लाउड में साइन इन करने के लिए कोई ब्राउज़र नहीं है। ब्राउज़र इंस्टॉल करके फिर कोशिश करें, या WebDAV या SMB से अपनी फ़ाइलें जोड़ें।';

  @override
  String cloudDeviceCodeHint(String url) {
    return 'अपने फ़ोन से QR कोड स्कैन करें या $url खोलें, फिर यह कोड डालकर साइन इन करें।';
  }

  @override
  String get cloudCallbackInvalid => 'अनुमति के कॉलबैक की पुष्टि नहीं हो सकी।';

  @override
  String get cloudBrowserDone =>
      'साइन इन की जानकारी मिल गई। आप यह पेज बंद करके OpenPlayX पर लौट सकते हैं।';

  @override
  String get cloudSignInTimedOut =>
      'साइन इन का समय खत्म हो गया। फिर कोशिश करें।';

  @override
  String get cloudPortInUse =>
      'साइन इन के लिए ज़रूरी पोर्ट किसी दूसरे प्रोग्राम में इस्तेमाल हो रहा है। उसे बंद करके फिर कोशिश करें।';

  @override
  String get cloudRoot => 'चुना गया रूट फ़ोल्डर';

  @override
  String get cloudRootHelp =>
      'किसी फ़ोल्डर को रूट चुनने के लिए उसे खोलें। सिर्फ़ इस फ़ोल्डर के अंदर की फ़ाइलें ब्राउज़ और स्कैन की जाएँगी।';

  @override
  String get cloudReauthorize =>
      'अनुमति की समय-सीमा खत्म हो गई या उसे रद्द कर दिया गया। फिर से साइन इन करें।';

  @override
  String get cloudPersonalOnly =>
      'सिर्फ़ निजी OneDrive खाते इस्तेमाल किए जा सकते हैं।';

  @override
  String get cloudDisconnect => 'खाता डिस्कनेक्ट करें';

  @override
  String get cloudDisconnectHelp =>
      'यह सोर्स, लाइब्रेरी में इसके रिकॉर्ड और इस डिवाइस पर सेव साइन इन हट जाते हैं। इससे चल रहा प्लेबैक रुक जाता है; ड्राइव की फ़ाइलें वैसी ही रहती हैं। प्लैटफ़ॉर्म की अनुमति रद्द करने के लिए अपने Microsoft या Dropbox खाते की अनुमतियों से भी इस ऐप को हटाएँ।';

  @override
  String get plSwitchToLandscape => 'लैंडस्केप में बदलें';

  @override
  String get plSwitchToPortrait => 'पोर्ट्रेट में बदलें';

  @override
  String get followSystemOrientation => 'सिस्टम की दिशा के अनुसार';

  @override
  String get aiUsePlatform => 'प्लैटफ़ॉर्म की डिफ़ॉल्ट सेवा इस्तेमाल करें';

  @override
  String get aiUsePlatformHint =>
      'API का URL, मॉडल या कुंजी देने की ज़रूरत नहीं है।';

  @override
  String get aiPlatformService => 'प्लैटफ़ॉर्म की सेवा';

  @override
  String get aiPlatformPrivacy =>
      'बातचीत और टूल का संदर्भ OpenPlayX क्लाउड को भेजा जाता है। API कुंजी ज़रूरी नहीं है। प्लैटफ़ॉर्म के इस्तेमाल और अनुरोधों की सीमाएँ लागू होती हैं।';

  @override
  String get aiCustomService => 'अपनी AI सेवा इस्तेमाल करें';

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
  String get detailFiles => 'वीडियो फ़ाइलें';

  @override
  String get voiceSettings => 'आवाज़ का ट्रांसक्रिप्शन';

  @override
  String get voiceSettingsHint =>
      'रिकॉर्डिंग के बाद ऑडियो अपलोड होता है। टेक्स्ट संपादित करने के लिए रोकें, या ट्रांसक्राइब करके सीधे भेजने के लिए “भेजें” दबाएँ।';

  @override
  String get voiceSettingsError =>
      'सेटिंग में ट्रांसक्रिप्शन का पता, मॉडल और API कुंजी जाँचें। कुंजी इस डिवाइस के सुरक्षित स्टोरेज में सेव होनी चाहिए।';

  @override
  String get voiceStart => 'वॉइस इनपुट शुरू करें';

  @override
  String get voiceStop => 'रोकें और ट्रांसक्राइब करें';

  @override
  String get voiceSend => 'ट्रांसक्राइब करें और भेजें';

  @override
  String get voiceRecording =>
      'रिकॉर्डिंग जारी है… ट्रांसक्राइब करने के लिए रोकें पर क्लिक करें, या रिकॉर्डिंग हटाने के लिए रद्द करें।';

  @override
  String get voiceTranscribing => 'ट्रांसक्राइब हो रहा है…';

  @override
  String get voicePreparing => 'माइक्रोफ़ोन तैयार हो रहा है…';

  @override
  String get voiceUnsupported =>
      'इस प्लैटफ़ॉर्म या डिवाइस पर आवाज़ रिकॉर्ड नहीं की जा सकती।';

  @override
  String get voiceRecorderMissing =>
      'वॉइस इनपुट के लिए parecord कमांड चाहिए। pulseaudio-utils पैकेज इंस्टॉल करके फिर कोशिश करें।';

  @override
  String get voicePermission =>
      'माइक्रोफ़ोन की अनुमति नहीं मिली। सिस्टम सेटिंग में माइक्रोफ़ोन का ऐक्सेस दें और फिर कोशिश करें।';

  @override
  String get voiceEmpty => 'कोई बोली नहीं पहचानी गई। फिर कोशिश करें।';

  @override
  String get voiceTooLarge =>
      'रिकॉर्डिंग बहुत बड़ी है। छोटा संदेश रिकॉर्ड करें।';

  @override
  String get voiceRecordingError =>
      'ऑडियो रिकॉर्ड नहीं हो सका। अपना माइक्रोफ़ोन जाँचें और फिर कोशिश करें।';

  @override
  String get voiceTranscriptionError =>
      'आवाज़ को टेक्स्ट में बदलना विफल रहा। नेटवर्क और ट्रांसक्रिप्शन की सेटिंग जाँचकर फिर कोशिश करें।';

  @override
  String get sourceCategoryMediaServer => 'मीडिया सर्वर';

  @override
  String get sourceCategoryCloud => 'क्लाउड स्टोरेज';

  @override
  String get sourceCategoryLocal => 'स्थानीय स्टोरेज';

  @override
  String get sourcePickerHelp =>
      'कोई स्रोत और मीडिया फ़ोल्डर चुनें। स्कैन सिर्फ़ इंडेक्स बनाता है, फ़ाइलें डाउनलोड नहीं करता; मिलते ही वीडियो होम पर दिखने लगते हैं।';

  @override
  String get sourceChooseMediaFolder => 'मीडिया फ़ोल्डर चुनें';

  @override
  String get sourceAddFolderToLibrary => 'फ़ोल्डर को लाइब्रेरी में जोड़ें';

  @override
  String get sourceConnect => 'कनेक्ट करें';

  @override
  String get homeAddSourceHelp =>
      'मीडिया स्रोत जोड़ें और आपके वीडियो यहाँ दिखेंगे।';

  @override
  String get addVideo => 'वीडियो जोड़ें';

  @override
  String get addAndShowHome => 'जोड़ें और होम पर दिखाएँ';

  @override
  String get homeScanScope => 'वीडियो फ़ोल्डर या लाइब्रेरी';

  @override
  String get homeScanScopeHelp =>
      'यहाँ और सबफ़ोल्डर के वीडियो होम पर दिखते हैं। पूछे जाने पर अगले चरण में शेयर, बकेट या लाइब्रेरी चुनें।';

  @override
  String get homeSavedConnections => 'सेव किए गए कनेक्शन';

  @override
  String get homeBindingFailed =>
      'कनेक्शन सेव हो गया, लेकिन वीडियो अभी होम पर नहीं जुड़े हैं। यहीं फिर कोशिश करें या “वीडियो जोड़ें” में सेव किया गया कनेक्शन चुनें।';

  @override
  String homeFindingVideos(int count) {
    return 'वीडियो खोजे जा रहे हैं · $count मिले';
  }

  @override
  String get homeScanInterrupted =>
      'स्कैन बीच में रुक गया। अब तक मिले वीडियो उपलब्ध हैं।';

  @override
  String get homeNoVideos => 'इस दायरे में कोई वीडियो नहीं मिला।';

  @override
  String get homeAdjustScope => 'दूसरा फ़ोल्डर चुनें';

  @override
  String get remotePlatformTitle => 'प्लैटफ़ॉर्म का डिफ़ॉल्ट';

  @override
  String get remotePlatformHint =>
      'प्लैटफ़ॉर्म के Relay नोड और इस डिवाइस को मिली सेवाएँ लोड करने के लिए साइन इन करें।';

  @override
  String get remotePlatformLogin => 'साइन इन करें';

  @override
  String get remotePlatformGoogle => 'Google के साथ जारी रखें';

  @override
  String get remotePlatformApple => 'Apple के साथ जारी रखें';

  @override
  String get remotePlatformSocialEmailRequired =>
      'ईमेल के ऐक्सेस की अनुमति दें और फिर कोशिश करें। Apple से साइन इन करने पर आप ईमेल साझा कर सकते हैं या छिपा सकते हैं।';

  @override
  String get remotePlatformSocialFailed =>
      'साइन इन पूरा नहीं हुआ। फिर कोशिश करें।';

  @override
  String get remotePlatformSocialUnavailable =>
      'साइन इन का यह तरीका अभी उपलब्ध नहीं है।';

  @override
  String get remotePlatformLogout => 'साइन आउट करें';

  @override
  String get remotePlatformRestore => 'प्लैटफ़ॉर्म का डिफ़ॉल्ट इस्तेमाल करें';

  @override
  String get remotePlatformActive =>
      'प्लैटफ़ॉर्म का कॉन्फ़िगरेशन इस्तेमाल हो रहा है';

  @override
  String get remoteCustomActive => 'कस्टम कॉन्फ़िगरेशन इस्तेमाल हो रहा है';

  @override
  String get remotePlatformEmail => 'खाते का ईमेल';

  @override
  String get remotePlatformAutomatic => 'आपका Connector इसे अपने-आप चुनता है';

  @override
  String get remotePlatformNode => 'Relay नोड';

  @override
  String get remotePlatformEmpty =>
      'कोई Relay नोड तैयार नहीं है। एडमिन के चालू करने के बाद रिफ़्रेश करें।';

  @override
  String get remotePlatformNoServices =>
      'इस डिवाइस को अभी किसी सेवा का ऐक्सेस नहीं है।';

  @override
  String get remotePlatformExpired =>
      'प्लैटफ़ॉर्म की नई सेटिंग पाने के लिए रिफ़्रेश करें। अभी पिछली सेटिंग इस्तेमाल हो रही है।';

  @override
  String remotePlatformRequestFailed(String code) {
    return 'प्लैटफ़ॉर्म का अनुरोध विफल रहा: $code';
  }

  @override
  String get remotePlatformNodeUnavailable =>
      'इंतज़ार है कि आपका Connector अपना Relay नोड बताए';

  @override
  String get remoteNodeTest => 'नोड जाँचें';

  @override
  String get remoteNodeTestHint =>
      'इस डिवाइस से Relay नोड तक का TCP/TLS कनेक्शन जाँचता है। घर की सेवाएँ अलग से जाँचें। ऐप वही नोड इस्तेमाल करता है जिसे आपका Connector चुनता है।';

  @override
  String get remoteNodeUnreachable => 'कनेक्ट नहीं हो सका';

  @override
  String remoteNodeLatency(int ms) {
    return '$ms ms';
  }

  @override
  String get remotePlatformNotLoaded =>
      'प्लैटफ़ॉर्म की सेटिंग लोड नहीं हो सकी। फिर कोशिश करने के लिए रिफ़्रेश करें।';

  @override
  String get remotePlatformRegister => 'प्लैटफ़ॉर्म खाता बनाएँ';

  @override
  String get remotePlatformRegisterHint =>
      'अपना ईमेल डालें। रजिस्ट्रेशन पूरा करने के लिए हम 6 अंकों का कोड भेजेंगे।';

  @override
  String get remotePlatformSendRegistration => 'पुष्टि कोड भेजें';

  @override
  String get remotePlatformRegistrationSent =>
      'अगर इस ईमेल से रजिस्ट्रेशन हो सकता है, तो पुष्टि कोड भेज दिया गया है। अपना इनबॉक्स और स्पैम फ़ोल्डर देखें।';

  @override
  String remotePlatformCodeSentTo(String email) {
    return '$email पर भेजा गया 6 अंकों का कोड डालें और पासवर्ड सेट करें। कोड 30 मिनट तक मान्य है।';
  }

  @override
  String get remotePlatformCode => 'पुष्टि कोड';

  @override
  String get remotePlatformNewPassword => 'पासवर्ड (कम से कम 12 वर्ण)';

  @override
  String get remotePlatformConfirmPassword => 'पासवर्ड की पुष्टि करें';

  @override
  String get remotePlatformCompleteRegistration => 'खाता बनाएँ';

  @override
  String get remotePlatformResendCode => 'कोड फिर से भेजें';

  @override
  String remotePlatformResendCodeIn(int seconds) {
    return '$seconds सेकंड में फिर से भेजें';
  }

  @override
  String get remotePlatformChangeEmail => 'ईमेल बदलें';

  @override
  String get remotePlatformInvalidCode => 'पुष्टि कोड गलत है।';

  @override
  String get remotePlatformCodeExpired =>
      'इस कोड की समय-सीमा खत्म हो गई है या बहुत बार गलत कोड डाला गया है। नया कोड भेजें।';

  @override
  String get remotePlatformPasswordTooShort =>
      'पासवर्ड में कम से कम 12 वर्ण होने चाहिए।';

  @override
  String get remotePlatformPasswordMismatch => 'पासवर्ड मेल नहीं खाते।';

  @override
  String get remotePlatformRegistered =>
      'खाता बन गया। अपने नए पासवर्ड से साइन इन करें।';

  @override
  String get remotePlatformInvalidEmail => 'मान्य ईमेल पता डालें।';

  @override
  String get remotePlatformRegistrationFailed =>
      'रजिस्ट्रेशन पूरा नहीं हो सका। फिर कोशिश करें।';

  @override
  String get remoteTabCloud => 'क्लाउड';

  @override
  String get remoteTabLocal => 'स्थानीय इंपोर्ट';

  @override
  String get remoteModeActive => 'इस्तेमाल में है';

  @override
  String get remoteModeInactive => 'इस्तेमाल में नहीं है';

  @override
  String get remoteCloudInactiveHint =>
      'रिमोट ऐक्सेस अभी स्थानीय इंपोर्ट इस्तेमाल कर रहा है। बदलने के लिए क्लाउड कॉन्फ़िगरेशन चालू करें।';

  @override
  String get remoteLocalInactiveHint =>
      'रिमोट ऐक्सेस अभी क्लाउड कॉन्फ़िगरेशन इस्तेमाल कर रहा है। बदलने के लिए स्थानीय इंपोर्ट चालू करें।';

  @override
  String get remoteLocalEmptyHint =>
      'Relay से सेटिंग इंपोर्ट करें; रिमोट ऐक्सेस तुरंत उन्हें इस्तेमाल करने लगेगा।';

  @override
  String get remoteEnableCloud => 'क्लाउड कॉन्फ़िगरेशन चालू करें';

  @override
  String get remoteEnableLocal => 'स्थानीय इंपोर्ट चालू करें';

  @override
  String get remoteEnableCloudConfirmTitle => 'क्लाउड कॉन्फ़िगरेशन पर जाएँ?';

  @override
  String get remoteEnableCloudConfirmMessage =>
      'स्थानीय सेटिंग इस डिवाइस पर बनी रहेगी। आप कभी भी वापस बदल सकते हैं।';

  @override
  String get remoteEnableLocalConfirmTitle => 'स्थानीय इंपोर्ट पर जाएँ?';

  @override
  String get remoteEnableLocalConfirmMessage =>
      'आपका क्लाउड खाता साइन इन रहेगा। आप कभी भी वापस बदल सकते हैं।';

  @override
  String get remoteImportReplaceCloudTitle => 'इंपोर्ट करके उसे इस्तेमाल करें?';

  @override
  String get remoteImportReplaceCloudMessage =>
      'रिमोट ऐक्सेस तुरंत इंपोर्ट की गई सेटिंग इस्तेमाल करने लगता है। वापस जाने के लिए क्लाउड टैब का इस्तेमाल करें।';

  @override
  String get remoteClearActiveMessage =>
      'इस डिवाइस से स्थानीय इंपोर्ट और उसकी साइन इन जानकारी हट जाएगी। रिमोट ऐक्सेस क्लाउड कॉन्फ़िगरेशन पर चला जाएगा।';

  @override
  String get remoteSwitched => 'बदल दिया गया।';

  @override
  String get remoteSwitch => 'बदलें';

  @override
  String get tmdbCloudHint =>
      'OpenPlayX बिना API कुंजी के आपके लिए TMDB में खोजता है। सिर्फ़ शीर्षक, साल, ID और भाषा भेजी जाती है।';

  @override
  String get tmdbLocalHint =>
      'अपनी API कुंजी से सीधे TMDB से कनेक्ट करें। कुंजी इसी डिवाइस पर रहती है।';

  @override
  String get voiceCloudHint =>
      'ट्रांसक्रिप्शन के लिए ऑडियो OpenPlayX के ज़रिए OpenAI को भेजा जाता है। API कुंजी की ज़रूरत नहीं है।';

  @override
  String get voiceConnectionOk =>
      'कनेक्ट हो गया। ट्रांसक्रिप्शन सेवा ने जाँच का ऑडियो स्वीकार कर लिया।';

  @override
  String get voiceConnectionTimeout =>
      'कनेक्शन की जाँच का समय खत्म हो गया। एंडपॉइंट और नेटवर्क जाँचें, फिर कोशिश करें।';

  @override
  String get voiceConnectionTestHint =>
      'एक सेकंड का मौन ऑडियो भेजता है। माइक्रोफ़ोन इस्तेमाल नहीं होता और बदलाव सेव नहीं होते।';

  @override
  String get llmModelSettings => 'चैट मॉडल (LLM)';

  @override
  String get whisperModelSettings => 'Whisper मॉडल';

  @override
  String get assistantAdvancedSettings => 'उन्नत सेटिंग';

  @override
  String get settingsPlayer => 'प्लेयर';

  @override
  String get settingsSubtitles => 'सबटाइटल';

  @override
  String get connectorSources => 'Connector से';

  @override
  String get connectorSourceDiscovered =>
      'अपने-आप खोजा गया। फ़ोल्डर चुनने के लिए साइन इन करें।';

  @override
  String get connectorSourceLogin => 'साइन इन करें और कनेक्ट करें';

  @override
  String get connectorSourceSetup => 'सेवा कनेक्ट करें';

  @override
  String get connectorSourceManaged =>
      'सेवा की सेटिंग Connector से प्रबंधित होती है। साइन इन और फ़ोल्डर इसी डिवाइस पर रहते हैं।';

  @override
  String get connectorSourceHide => 'इस डिवाइस पर छिपाएँ';

  @override
  String get connectorSourceHideHelp =>
      'इससे स्रोत इस सूची से छिप जाता है। साइन इन और फ़ोल्डर बने रहते हैं और होम की मौजूदा सामग्री उपलब्ध रहती है। इस्तेमाल रोकने के लिए कनेक्शन बंद करें।';

  @override
  String get connectorSourcesHidden => 'छिपे हुए स्रोत';

  @override
  String get connectorSourceRestore => 'फिर दिखाएँ';

  @override
  String get connectorSourceNoneHidden => 'कोई छिपा हुआ स्रोत नहीं है';

  @override
  String get connectorSourceDisabled => 'सेवा बंद है';

  @override
  String get connectorSourceRemoved => 'सेवा हटा दी गई';

  @override
  String get connectorSourceSync => 'स्रोत सिंक करें';

  @override
  String get connectorSourceSyncFailed =>
      'सिंक नहीं हो सका। पिछली बार सफलतापूर्वक मिली स्रोत सूची बनी हुई है।';

  @override
  String get connectorSourceConnectionSettings => 'कनेक्शन सेटिंग';

  @override
  String get connectorSourceLoginHelp =>
      'मीडिया सर्वर का खाता इस्तेमाल करें। गेस्ट ऐक्सेस की सुविधा हो, तो दोनों फ़ील्ड खाली छोड़ दें।';

  @override
  String get connectorSourceRemoteOnlyHelp =>
      'इस सेवा तक रिमोट कनेक्शन से पहुँचा जाता है और यह लोकल नेटवर्क पर नहीं बदलती।';

  @override
  String get connectorSourcePending => 'अभी कनेक्ट नहीं है';

  @override
  String get connectorSourceLan => 'LAN कनेक्शन';

  @override
  String get connectorSourceRemote => 'रिमोट कनेक्शन';

  @override
  String get connectorSourceLoginDiscover => 'स्रोत खोजने के लिए साइन इन करें';

  @override
  String get connectorSourceDetails => 'सेवा की जानकारी';

  @override
  String get connectorSourceAccount => 'खाते की पुष्टि ज़रूरी है';

  @override
  String get connectorSourceProtocolChanged =>
      'सेवा का प्रकार बदल गया है। कनेक्शन फिर से सेट करें।';

  @override
  String get connectorSourceNotReady =>
      'Connector ने अभी कोई रूट नहीं बताया है।';

  @override
  String get connectorSourceClearLocal => 'डिवाइस का कॉन्फ़िगरेशन मिटाएँ';

  @override
  String get connectorSourceClearLocalHelp =>
      'इस डिवाइस से साइन इन और फ़ोल्डर की सेटिंग मिट जाएगी और स्रोत छिप जाएगा। Connector सेवा को साझा करता रहेगा। दोबारा सेट करने के लिए स्रोत को फिर दिखाएँ।';

  @override
  String get asrPlatform => 'पहले से मौजूद क्लाउड पहचान';

  @override
  String get asrPlatformHint =>
      'सेटअप की ज़रूरत नहीं है। ऑडियो क्लाउड पर अपलोड होता है।';

  @override
  String get asrLocal => 'डिवाइस पर मौजूद मॉडल';

  @override
  String get asrLocalHint =>
      'पहले मॉडल डाउनलोड करें। ऑडियो इसी डिवाइस पर रहता है।';

  @override
  String get asrCustom => 'कस्टम API';

  @override
  String get asrCustomHint =>
      'OpenAI के अनुकूल API से आवाज़ पहचानने की अपनी सेवा कनेक्ट करें।';

  @override
  String get asrProtocol => 'API प्रोटोकॉल';

  @override
  String get asrGenerateWhole => 'पूरे सबटाइटल बनाएँ';

  @override
  String asrChunkProgress(String done, String total) {
    return '$total में से $done हिस्से पूरे हुए। जारी रखने के लिए फिर कोशिश करें।';
  }

  @override
  String get asrBusyRetry =>
      'सेवा व्यस्त है। जहाँ रुका था वहीं से जारी रखने के लिए फिर कोशिश करें।';

  @override
  String get asrPlatformUnavailable =>
      'ऑनलाइन पहचान की सीमा पूरी हो गई। बाद में फिर कोशिश करें या सेवा बदलें।';

  @override
  String get plPictureInPicture => 'पिक्चर में पिक्चर';

  @override
  String get plExitPictureInPicture => 'पिक्चर में पिक्चर से बाहर निकलें';

  @override
  String get plPictureInPictureFailed =>
      'पिक्चर में पिक्चर शुरू नहीं हो सका। फिर कोशिश करें।';

  @override
  String get alignTitle => 'सबटाइटल का समय मिलाना';

  @override
  String get alignAuto => 'संदर्भ सबटाइटल से समय मिलाना';

  @override
  String get alignManual => 'मैन्युअल ऑफ़सेट';

  @override
  String get alignHistory => 'समय मिलाने का इतिहास';

  @override
  String get alignIntro =>
      'ऐसा SRT चुनें जो इस वीडियो से पहले से मेल खाता हो और जिसकी भाषा संवादों की भाषा जैसी हो। समय मिलाने का काम इसी डिवाइस पर होता है।';

  @override
  String get alignSource => 'मौजूदा सबटाइटल';

  @override
  String get alignReference => 'संदर्भ SRT चुनें';

  @override
  String get alignStart => 'समय मिलाना शुरू करें';

  @override
  String get alignReading => 'सबटाइटल फ़ाइलें पढ़ी जा रही हैं…';

  @override
  String get alignMatching => 'संवाद मिलाए जा रहे हैं और समय जाँचा जा रहा है…';

  @override
  String get alignResult => 'समय मिल गया, झलक देख सकते हैं';

  @override
  String get alignReview => 'मिलाए गए समय की जाँच ज़रूरी है';

  @override
  String get alignReviewHelp =>
      'सबटाइटल नहीं बदले गए। संदर्भ का वर्शन और भाषा जाँचें या देरी मैन्युअल रूप से बदलें।';

  @override
  String get alignApply => 'मिलाई गई कॉपी इस्तेमाल करें';

  @override
  String get alignPreview => 'प्लेयर में झलक देखें';

  @override
  String get alignOriginal => 'मूल सबटाइटल पर लौटें';

  @override
  String get alignApplied => 'मिलाया गया सबटाइटल लागू हुआ';

  @override
  String get alignPreviewing => 'मिलाए गए सबटाइटल की झलक';

  @override
  String get alignRetained => 'आप मूल सबटाइटल पर वापस जा सकते हैं।';

  @override
  String get alignCoverage => 'मेल खाए संवाद';

  @override
  String get alignError => 'अलग रखे गए एंकर की त्रुटि P95';

  @override
  String get alignScale => 'टाइमलाइन स्केल';

  @override
  String get alignOffset => 'टाइमलाइन का ऑफ़सेट';

  @override
  String get alignInvalid => 'समय मिलाने के बाद अमान्य सबटाइटल पंक्तियाँ';

  @override
  String get alignEvidence =>
      'ये आँकड़े संदर्भ से मेल को मापते हैं, सही होने की संभावना को नहीं। सिर्फ़ स्थिर और रैखिक सुधार उपलब्ध हैं।';

  @override
  String get alignChooseFiles =>
      'पहले एक स्थानीय SRT सबटाइटल और एक अलग संदर्भ SRT चुनें।';

  @override
  String get alignInsufficient =>
      'बहुत कम अलग-अलग पंक्तियाँ मेल खाती हैं। उसी भाषा और वर्शन का संदर्भ आज़माएँ।';

  @override
  String get alignReadFailed =>
      'ये सबटाइटल पढ़े या प्रोसेस नहीं किए जा सके। मान्य UTF-8 SRT फ़ाइलें इस्तेमाल करें, हर फ़ाइल ज़्यादा से ज़्यादा 4 MB और 12,000 पंक्तियों की।';

  @override
  String get alignApplyFailed =>
      'सबटाइटल नहीं बदले जा सके। चुना हुआ ट्रैक जाँचें और फिर कोशिश करें।';

  @override
  String get alignSourceChanged =>
      'चुना गया सबटाइटल बदल गया है। उसे वापस चुनें या समय फिर से मिलाएँ।';

  @override
  String get alignDelayHelp =>
      'धनात्मक मान सबटाइटल को बाद में दिखाते हैं और ऋणात्मक मान पहले। फ़ाइल नहीं बदलती।';

  @override
  String get alignHistoryEmpty =>
      'इस प्लेबैक सत्र में समय मिलाया हुआ कोई सबटाइटल लागू नहीं हुआ है।';

  @override
  String get alignHistorySession =>
      'इतिहास सिर्फ़ इस प्लेबैक सत्र का है। बनाई गई कॉपी ऐप के स्टोरेज में रहती हैं।';

  @override
  String get alignCollapse => 'छोटा करें और देखना जारी रखें';

  @override
  String get alignPreviewAnchor => 'समय जाँचने की जगह पर जाएँ';

  @override
  String get alignReset => 'देरी रीसेट करें';

  @override
  String get alignReferenceSaved =>
      'आवाज़ पहचान से बना, सेव किया हुआ सबटाइटल इस्तेमाल करें';

  @override
  String get alignTvNoReference =>
      'अभी कोई संदर्भ सबटाइटल नहीं है। पहले ऑनलाइन सबटाइटल से मेल खाता SRT लें या मैन्युअल ऑफ़सेट इस्तेमाल करें।';

  @override
  String get alignNoSource =>
      'समय मिलाने के लिए बाहरी या सेव किया गया SRT सबटाइटल चुनें। यहाँ एम्बेड किए गए या इमेज वाले सबटाइटल इस्तेमाल नहीं हो सकते।';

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
  String get tvViewDetails => 'जानकारी देखें';

  @override
  String get tvSeekHint =>
      'झलक के लिए बाएँ / दाएँ · जाने के लिए पुष्टि करें · रद्द करने के लिए वापस';

  @override
  String get tvPreciseHint => 'सटीक चुनने के लिए ऊपर';

  @override
  String get syncTitle => 'साझा स्पेस';

  @override
  String get syncDescription =>
      'प्राथमिकताएँ, संसाधनों की पहचान और देखने का इतिहास साझा करें। साइन इन की जानकारी और अनुमतियाँ इसी डिवाइस पर रहती हैं।';

  @override
  String get syncEnable => 'स्पेस सिंक चालू करें';

  @override
  String get syncDisable => 'सिंक रोकें';

  @override
  String get syncNow => 'अभी सिंक करें';

  @override
  String get syncEnabled => 'स्पेस सिंक चालू है';

  @override
  String get syncDisabled => 'स्पेस सिंक चालू नहीं है';

  @override
  String get syncCoverageTitle => 'क्या-क्या सिंक होता है';

  @override
  String get syncCoverageEntry => 'क्या-क्या सिंक होता है';

  @override
  String get syncCoverageEntryHint =>
      'स्रोत के प्रकार के अनुसार देखें कि कनेक्शन, पासवर्ड, मीडिया कैटलॉग और देखने का इतिहास सिंक होता है या नहीं।';

  @override
  String get syncCoverageIntro =>
      'सिंक शुरू होने पर स्पेस इस डिवाइस के मीडिया स्रोतों को नीचे बताए अनुसार संभालता है। स्पेस में शामिल होने वाले डिवाइस को ये स्रोत अपने-आप मिल जाते हैं।';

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
  String get syncCoverageMediaServers => 'Jellyfin, Emby, Plex';

  @override
  String get syncCoverageCloudDrives => 'OneDrive, Dropbox, Google Drive';

  @override
  String get syncCoverageLocal => 'स्थानीय फ़ोल्डर, DLNA';

  @override
  String get syncCoverageAuto => 'अपने-आप';

  @override
  String get syncCoverageEncrypted => 'एन्क्रिप्टेड';

  @override
  String get syncCoverageSynced => 'सिंक होता है';

  @override
  String get syncCoverageAccountFolder => 'खाता और फ़ोल्डर';

  @override
  String get syncCoverageSignInEach => 'हर डिवाइस पर साइन इन';

  @override
  String get syncCoverageStaysLocal => 'सिर्फ़ यह डिवाइस';

  @override
  String get syncCoverageNotSynced => 'सिंक नहीं होता';

  @override
  String get syncCoverageNoteSecrets =>
      'पासवर्ड और मीडिया सर्वर के टोकन स्पेस की कुंजी से एन्क्रिप्ट होकर सिंक होते हैं; सर्वर उन्हें कभी नहीं देख सकता। क्लाउड ड्राइव के साइन इन टोकन बदलते रहते हैं, इसलिए हर डिवाइस को उसी खाते में खुद साइन इन करना होता है।';

  @override
  String get syncCoverageNoteWebdav =>
      'WebDAV में Jianguoyun और 123 Cloud Drive शामिल हैं।';

  @override
  String get syncCoverageNoteHistory =>
      'इस डिवाइस का मौजूदा देखने का इतिहास अपने-आप इंपोर्ट नहीं होता।';

  @override
  String get syncCoverageNoteJoin =>
      'किसी मौजूदा स्पेस में शामिल होने पर इस डिवाइस के मौजूदा स्रोत उसमें नहीं जोड़े जाते और स्पेस छोड़ने पर वापस आ जाते हैं।';

  @override
  String get syncCoverageNoteDelete =>
      'किसी एक डिवाइस पर सिंक किया गया कनेक्शन मिटाने से वह सिर्फ़ उसी डिवाइस से हटता है।';

  @override
  String get syncCoverageAccept => 'सहमत हों और जारी रखें';

  @override
  String syncCatalogProgress(int done, int total) {
    return 'मीडिया कैटलॉग अपलोड हो रहा है: $done / $total';
  }

  @override
  String syncFailure(String code) {
    return 'सिंक पूरा नहीं हो सका ($code)। कैश किया गया डेटा बना हुआ है।';
  }

  @override
  String get syncMemberPaused =>
      'स्पेस का प्लान खत्म हो गया है या बदल गया है, इसलिए आपका सिंक रुका हुआ है। स्पेस के एडमिन से संपर्क करें।';

  @override
  String get syncSources => 'साझा स्रोत';

  @override
  String get syncResources => 'संसाधन और देखने का इतिहास';

  @override
  String get syncHistory => 'देखने का इतिहास';

  @override
  String get syncHistoryNotSynced =>
      'यह मीडिया अभी सिंक नहीं हुआ है, इसलिए इसका साझा देखने का इतिहास उपलब्ध नहीं है। सेटिंग में इसका स्रोत और सिंक की स्थिति जाँचें।';

  @override
  String get syncHistoryEmpty => 'अभी देखने का कोई इतिहास नहीं है।';

  @override
  String get syncRestore => 'यहाँ से वापस शुरू करें';

  @override
  String get syncRestoreConfirm =>
      'मौजूदा जगह को इतिहास में सेव करके चुनी गई जगह से नया सत्र शुरू करें?';

  @override
  String get syncConflict => 'किसी दूसरे डिवाइस ने यह डेटा बदला है';

  @override
  String get syncConflictDescription =>
      'आपका बदलाव सुरक्षित रखा गया है। कौन-सा बदलाव रखना है, यह चुनने से पहले सबसे नई स्थिति देखें।';

  @override
  String get syncKeepMine => 'मेरा बदलाव रखें';

  @override
  String get syncKeepCloud => 'क्लाउड की स्थिति इस्तेमाल करें';

  @override
  String get syncCandidates => 'ऑफ़लाइन देखने की सेव की गई जगहें';

  @override
  String get syncEmpty => 'अभी कोई साझा रिकॉर्ड नहीं है।';

  @override
  String get syncOnlyEpisode => 'सबटाइटल का चुनाव: सिर्फ़ यह एपिसोड या आइटम';

  @override
  String get syncWholeSeries => 'सबटाइटल का चुनाव: पूरी सीरीज़';

  @override
  String get syncReplace => 'सामग्री बदले जाने की पुष्टि करें';

  @override
  String get syncReplaceConfirm =>
      'इस सामग्री के लिए नई संसाधन पहचान रजिस्टर करें? देखने का पुराना इतिहास मूल संसाधन के साथ रहेगा।';

  @override
  String get syncLegacyDatabase =>
      'इस पुरानी लाइब्रेरी को अलग से माइग्रेट करना ज़रूरी है। इसका डेटा सुरक्षित है; बदलने से पहले बैकअप ले लें।';

  @override
  String get syncPublicTemplate => 'साझा स्रोत का टेम्प्लेट और स्कैन के नियम';

  @override
  String get syncScanRoots => 'स्कैन के फ़ोल्डर, सापेक्ष पथ (हर पंक्ति में एक)';

  @override
  String get syncScanExclusions =>
      'अपवाद फ़ोल्डर, सापेक्ष पथ (हर पंक्ति में एक)';

  @override
  String get syncMediaOverrides => 'साझा आर्टवर्क और मेटाडेटा';

  @override
  String get syncHidden => 'इस खाते में छिपाएँ';

  @override
  String get syncTitleOverride => 'दिखाया जाने वाला शीर्षक';

  @override
  String get syncOverviewOverride => 'विवरण';

  @override
  String get syncArtworkKey => 'TMDB पोस्टर का पथ (वैकल्पिक)';

  @override
  String get syncDiscardCandidate => 'क्लाउड वाली जगह रखें और इतिहास बनाए रखें';

  @override
  String get syncStateWatched => 'देखा हुआ मार्क करें';

  @override
  String get syncStateUnwatched => 'अनदेखा मार्क करें';

  @override
  String get syncStateClear => 'मौजूदा प्रगति मिटाएँ';

  @override
  String get syncDevice => 'डिवाइस';

  @override
  String get syncEvent => 'इवेंट';

  @override
  String get syncCurrent => 'जारी रखने की मौजूदा जगह';

  @override
  String get syncRuleSaveFailed =>
      'साझा सबटाइटल नियम सेव नहीं हुआ; इस प्लेबैक का चुनाव सिर्फ़ इसी डिवाइस पर रहेगा।';

  @override
  String get syncRevoke => 'सिंक का ऐक्सेस हटाएँ';

  @override
  String get syncRevokeConfirm =>
      'इस डिवाइस का सिंक ऐक्सेस हटाएँ? इसका कैश किया गया डेटा डिवाइस पर ही रहेगा। खाते का साइन इन और Relay का ऐक्सेस अलग से प्रबंधित होते हैं।';

  @override
  String get syncReactivate =>
      'इस डिवाइस को वापस जोड़ने के लिए फिर से साइन इन करें';

  @override
  String get syncDevices => 'सिंक डिवाइस';

  @override
  String get syncThisDevice => 'यह डिवाइस';

  @override
  String get syncSpaceTitle => 'साझा स्पेस';

  @override
  String get syncSpaceDescription =>
      'अपना मीडिया और देखने का इतिहास सभी डिवाइस पर साझा करें।';

  @override
  String get syncSpaceCreating => 'आपका स्पेस बनाया जा रहा है…';

  @override
  String get syncSpacePreparingDevice =>
      'इस डिवाइस को सिंक और रिमोट ऐक्सेस के लिए तैयार किया जा रहा है…';

  @override
  String get syncSpaceCreate => 'साझा स्पेस बनाएँ';

  @override
  String get syncSpaceJoin => 'नए डिवाइस से शामिल हों';

  @override
  String get syncSpaceCreateHint =>
      'ईमेल की ज़रूरत नहीं है। आप स्पेस पासवर्ड सेट कर सकते हैं। यह डिवाइस एडमिन बन जाएगा और इसके स्रोत और देखने का इतिहास नए स्पेस में चले जाएँगे।';

  @override
  String get syncSpaceJoinHint =>
      'स्पेस में पहले से शामिल डिवाइस पर QR कोड स्कैन करें या पेयरिंग कोड डालकर मंज़ूरी दें। इस डिवाइस के स्रोत और इतिहास फ़िलहाल छिप जाएँगे और स्पेस छोड़ने पर वापस आ जाएँगे।';

  @override
  String get syncSpaceRecover => 'स्पेस वापस पाएँ';

  @override
  String get syncSpaceEmailRegisterAction => 'रजिस्टर करें';

  @override
  String get syncSpaceEmailLoginAction => 'साइन इन करें';

  @override
  String get syncSpaceRecoverAction => 'वापस पाएँ';

  @override
  String get syncSpaceJoinAction => 'शामिल हों';

  @override
  String get syncSpaceCreateAction => 'बनाएँ';

  @override
  String get syncSpaceEmailRegisterHint =>
      'अपने ईमेल पर भेजे गए कोड से रजिस्टर करें, फिर साइन इन करें।';

  @override
  String get syncSpaceEmailRegister => 'ईमेल खाता बनाएँ';

  @override
  String get syncSpaceEmailLoginHint =>
      'उनके लिए जिनके पास पहले से ईमेल खाता है।';

  @override
  String get syncSpaceEmailLogin => 'ईमेल से साइन इन करें';

  @override
  String get syncSpaceEmailFooter =>
      'ईमेल से साइन इन करें। नए डिवाइस पर सेव किए गए सेवा पासवर्ड अनलॉक करने के लिए आप स्पेस पासवर्ड सेट कर सकते हैं।';

  @override
  String get syncSpaceEmailSection => 'ईमेल खाता';

  @override
  String get syncSpaceRecoverHint =>
      'अगर आपने ईमेल लिंक किया था, तो उससे साइन इन करें। नहीं तो स्पेस ID और स्पेस पासवर्ड डालें। स्पेस ID, स्पेस सेटिंग में मिलेगी।';

  @override
  String get syncSpaceJoinByDevice => 'दूसरे डिवाइस से शामिल हों';

  @override
  String get syncSpaceJoinExisting => 'मौजूदा स्पेस में शामिल हों';

  @override
  String get syncSpaceRecommended => 'बिना ईमेल के';

  @override
  String get syncSpaceRecoveryKey => 'रिकवरी कुंजी';

  @override
  String get syncSpaceRecoveryKeyFormat =>
      'रिकवरी कुंजी जाँचें। OPX1. से शुरू होने वाली पूरी कुंजी डालें।';

  @override
  String get syncSpaceRecoveryKeyInvalid =>
      'यह रिकवरी कुंजी इस स्पेस के लिए मान्य नहीं है। जाँचें कि आप सबसे नई कुंजी इस्तेमाल कर रहे हैं।';

  @override
  String get syncSpaceRecoveryWarning =>
      'इस कुंजी को सुरक्षित जगह पर रखें। इससे आपके साझा स्पेस का ऐक्सेस मिल सकता है। अगर सभी डिवाइस और यह कुंजी खो जाएँ, तो स्पेस वापस नहीं पाया जा सकता।';

  @override
  String get syncSpaceNoKey =>
      'इस डिवाइस पर कोई रिकवरी कुंजी सेव नहीं है। आप नई कुंजी बना सकते हैं।';

  @override
  String get syncSpaceCopyKey => 'कुंजी कॉपी करें';

  @override
  String get syncSpaceSavedKey => 'मैंने कुंजी सेव कर ली है';

  @override
  String get syncSpaceRotateKey => 'रिकवरी कुंजी बदलें';

  @override
  String get syncSpaceRotateWarning =>
      'पिछली रिकवरी कुंजी काम करना बंद कर देगी। पेयर किए गए डिवाइस जुड़े रहेंगे। नई कुंजी सेव कर लें।';

  @override
  String get syncSpaceWaiting =>
      'एडमिन से कहें कि वे किसी मौजूदा डिवाइस पर शेयरिंग और सिंक → डिवाइस जोड़ें खोलकर यह कोड स्कैन करें या डालें।';

  @override
  String get syncSpaceExpires =>
      '5 मिनट तक मान्य। मौजूदा डिवाइस के मंज़ूरी देने तक कोई डेटा साझा नहीं होता।';

  @override
  String syncSpaceSafetyCode(String code) {
    return 'सुरक्षा कोड $code';
  }

  @override
  String get syncSpaceKeyWaiting =>
      'जिस डिवाइस पर पासवर्ड पहले से सिंक होते हैं, उस पर शेयरिंग और सिंक → डिवाइस प्रबंधन → डिवाइस जोड़ें खोलें। यह QR कोड स्कैन करें और मंज़ूरी दें।';

  @override
  String get syncSpaceKeyMissing =>
      'इस डिवाइस पर अभी पासवर्ड सिंक नहीं हुए हैं';

  @override
  String get syncSpaceKeyMissingDescription =>
      'अपने स्पेस पासवर्ड से इस डिवाइस को अनलॉक करें।';

  @override
  String get syncSpaceGetKey => 'दूसरे डिवाइस से पाएँ';

  @override
  String get syncSpaceApprove => 'डिवाइस जोड़ें';

  @override
  String get syncSpaceVerify =>
      'डिवाइस का नाम और पेयरिंग कोड जाँचें। मंज़ूरी देने पर इस डिवाइस को साझा लाइब्रेरी और रिमोट मीडिया सेवाओं का ऐक्सेस मिल जाएगा।';

  @override
  String get syncSpaceReject => 'अस्वीकार करें';

  @override
  String get syncSpaceCode => 'पेयरिंग कोड';

  @override
  String get syncSpaceScan => 'नए डिवाइस का QR कोड स्कैन करें';

  @override
  String get syncSpaceCameraFallback =>
      'कैमरा उपलब्ध नहीं है या उसकी अनुमति नहीं मिली। वापस जाकर पेयरिंग कोड डालें।';

  @override
  String get syncSpaceRequestFailed =>
      'अपना कनेक्शन और कुंजी या कोड जाँचें। अगर पेयरिंग की समय-सीमा खत्म हो गई है या उसे अस्वीकार कर दिया गया है, तो नया कोड लें।';

  @override
  String get syncSpaceRetry => 'नया कोड लें';

  @override
  String get syncSpaceLeave => 'इस स्पेस से डिस्कनेक्ट करें';

  @override
  String get syncSpaceLeaveWarning =>
      'फिर से शामिल होने के लिए लिंक किए गए ईमेल से साइन इन करें या स्पेस ID और स्पेस पासवर्ड इस्तेमाल करें। डिस्कनेक्ट करने पर इस डिवाइस पर सिंक और रिमोट ऐक्सेस बंद हो जाएँगे। यहाँ से स्पेस के स्रोत, देखने का इतिहास और सेटिंग हट जाएँगी और आपकी पिछली स्थानीय सामग्री वापस आ जाएगी।';

  @override
  String get syncSpaceLinkAccount => 'ईमेल खाता लिंक करें';

  @override
  String get syncSpaceAccountLinked => 'ईमेल खाता लिंक है';

  @override
  String get syncSpaceAccountDescription =>
      'ईमेल लिंक करें ताकि आप उससे इस स्पेस को ऐक्सेस कर सकें।';

  @override
  String get syncSpaceAccountConflict =>
      'यह खाता या स्पेस पहले से लिंक है। मौजूदा स्पेस इस्तेमाल करें; अलग-अलग स्पेस का डेटा अपने-आप नहीं मिलाया जाता।';

  @override
  String get remoteSpaceHint =>
      'रिमोट ऐक्सेस आपके स्पेस से मिलता है। डिवाइस और ऐक्सेस को स्पेस सेटिंग में प्रबंधित करें।';

  @override
  String get remoteSpaceJoinHint =>
      'सेटिंग में किसी स्पेस में शामिल हों; उसकी रिमोट मीडिया सेवाओं का ऐक्सेस अपने-आप मिल जाएगा।';

  @override
  String get userFeedback => 'उपयोगकर्ता फ़ीडबैक';

  @override
  String get userFeedbackPlaceholder =>
      'क्या हुआ? आपको क्या उम्मीद थी? पासवर्ड या दूसरी संवेदनशील जानकारी न लिखें।';

  @override
  String get userFeedbackName => 'नाम (वैकल्पिक)';

  @override
  String get userFeedbackEmail => 'ईमेल (वैकल्पिक)';

  @override
  String get userFeedbackSubmit => 'फ़ीडबैक भेजें';

  @override
  String get userFeedbackSuccess => 'आपके फ़ीडबैक के लिए धन्यवाद!';

  @override
  String get userFeedbackError => 'फ़ीडबैक नहीं भेजा जा सका। फिर कोशिश करें।';

  @override
  String get userFeedbackRequired => 'विवरण डालें।';

  @override
  String get userFeedbackRequiredLabel => ' (ज़रूरी)';

  @override
  String get userFeedbackUnavailable =>
      'फ़ीडबैक की सुविधा अभी उपलब्ध नहीं है। बाद में फिर कोशिश करें।';

  @override
  String get userFeedbackMessage => 'विवरण';

  @override
  String get updateCheck => 'अपडेट देखें';

  @override
  String get updateChecking => 'जाँच हो रही है…';

  @override
  String updateAvailable(String version) {
    return 'नया वर्शन $version उपलब्ध है';
  }

  @override
  String get updateViewRelease => 'अपडेट की जानकारी देखें';

  @override
  String get updateLater => 'बाद में';

  @override
  String get updateIgnore => 'यह वर्शन छोड़ें';

  @override
  String get updateCurrent => 'आप सबसे नया उपलब्ध वर्शन इस्तेमाल कर रहे हैं।';

  @override
  String get updateRequiredTitle => 'अपडेट ज़रूरी है';

  @override
  String get updateRequiredSync =>
      'स्पेस सिंक फिर से शुरू करने के लिए OpenPlayX अपडेट करें।';

  @override
  String get updateAppleTvInstructions =>
      'Apple TV पर App Store खोलें, OpenPlayX खोजें और अपडेट चुनें।';

  @override
  String get updateCheckFailed => 'अपडेट की जाँच नहीं हो सकी। फिर कोशिश करें।';

  @override
  String get updateOpenFailed => 'अपडेट पेज नहीं खुल सका।';

  @override
  String get connectorBindTitle => 'Connector लिंक करें';

  @override
  String get connectorBindHint =>
      'Connector के पेज पर पेयरिंग कोड बनाएँ, फिर उसे यहाँ स्कैन करें या डालें।';

  @override
  String connectorBindConfirm(String name, String space, String code) {
    return '“$name” को इस स्पेस से लिंक करें?\n\nस्पेस: $space\nपेयरिंग कोड: $code\n\nइस स्पेस के डिवाइस इस Connector की प्रकाशित मीडिया सेवाओं को ऐक्सेस कर सकेंगे।';
  }

  @override
  String get connectorBindApprove => 'जाँचें और लिंक करें';

  @override
  String get connectorBindScan => 'Connector का QR कोड स्कैन करें';

  @override
  String get connectorBindDone =>
      'लिंक करने की मंज़ूरी मिल गई। Connector अपने-आप कनेक्शन पूरा कर लेगा।';

  @override
  String get connectorBindInvalid =>
      'Connector का मान्य 10 वर्णों वाला पेयरिंग कोड डालें या उसका QR कोड स्कैन करें।';

  @override
  String get connectorBindExpired =>
      'इस पेयरिंग कोड की समय-सीमा खत्म हो गई है या इसे पहले ही इस्तेमाल किया जा चुका है। Connector पर नया कोड बनाएँ।';

  @override
  String get connectorBindFailed =>
      'यह Connector लिंक नहीं हो सका। अपना कनेक्शन जाँचें और देखें कि यह डिवाइस स्पेस का एडमिन है।';

  @override
  String get connectorBindAdminRequired =>
      'Connector का कोड स्पेस के एडमिन डिवाइस पर स्कैन करें।';

  @override
  String get connectorKeyTitle => 'पासवर्ड सिंक की अनुमति दें';

  @override
  String connectorKeyConfirm(String name) {
    return '“$name” को मीडिया पासवर्ड सिंक करने दें?\n\nऐप स्पेस की कुंजी को सिर्फ़ इस Connector के लिए एन्क्रिप्ट करता है। यह उस कुंजी से अपनी सेवाओं के पासवर्ड सुरक्षित रूप से साझा करता है ताकि आपके डिवाइस साइन इन कर सकें। यह स्पेस में सेव किए गए दूसरे पासवर्ड भी डिक्रिप्ट कर सकता है।';
  }

  @override
  String get connectorKeyApprove => 'अनुमति दें';

  @override
  String get connectorKeyNeedsScan =>
      'Connector पर दिख रहा QR कोड स्कैन करें, या उसी पेज से कॉपी किया गया पेयरिंग लिंक पेस्ट करें। केवल 10 वर्णों वाले पेयरिंग कोड से एन्क्रिप्शन कुंजी साझा नहीं हो सकती।';

  @override
  String get connectorKeyMissing =>
      'इस डिवाइस पर स्पेस को अनलॉक करें, फिर दोबारा कोशिश करें।';

  @override
  String get syncCurrentAccountRole => 'मौजूदा खाते की भूमिका';

  @override
  String get syncDeviceRoleAdmin => 'एडमिन';

  @override
  String get syncDeviceRoleMember => 'परिवार का सदस्य';

  @override
  String get syncDeviceRoleUnknown =>
      'पुष्टि नहीं हुई — जाँचने के लिए सिंक करें';

  @override
  String get syncDeviceRolesHint =>
      'एक स्पेस में कई एडमिन डिवाइस हो सकते हैं। एडमिन डिवाइस जोड़ने और Connector लिंक करने की मंज़ूरी देते हैं; सदस्य साझा मीडिया सिंक कर सकते हैं और चला सकते हैं।';

  @override
  String get syncSpaceOverview => 'स्पेस की जानकारी';

  @override
  String get syncSpaceOverviewHint =>
      'इस स्पेस से जुड़ी हर चीज़: खाता, डिवाइस, Connector, सेवाएँ और साझा संसाधन।';

  @override
  String get syncSpaceId => 'स्पेस ID';

  @override
  String get syncSpaceLinkedEmail => 'लिंक किया गया ईमेल';

  @override
  String get syncSpaceNoEmail => 'लिंक नहीं है';

  @override
  String get syncSpaceE2eeKey => 'एंड-टू-एंड कुंजी';

  @override
  String get syncSpaceKeyReady => 'सेट है';

  @override
  String get syncSpaceKeyBackedUp =>
      'सेट है · रिकवरी कुंजी से वापस पाई जा सकती है';

  @override
  String get syncSpaceKeyNone => 'सेट नहीं है';

  @override
  String get syncSpaceRecoveryVersion => 'रिकवरी कुंजी का वर्शन';

  @override
  String get syncSpaceRoles => 'भूमिकाएँ';

  @override
  String syncSpaceRoleCounts(int admins, int members) {
    return 'एडमिन $admins · सदस्य $members';
  }

  @override
  String get syncSpaceResourceSummary => 'संसाधन';

  @override
  String syncSpaceResourceCounts(int sources, int resources) {
    return 'साझा स्रोत $sources · संसाधन $resources';
  }

  @override
  String get syncSpaceConnectors => 'लिंक किए गए Connector';

  @override
  String get syncSpaceNoConnectors => 'इस स्पेस से कोई Connector लिंक नहीं है।';

  @override
  String get syncSpaceServices => 'मीडिया सेवाएँ';

  @override
  String get syncSpaceNoServices => 'अभी कोई मीडिया सेवा नहीं है।';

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
  String get syncProgressQueued => 'अपलोड होने का इंतज़ार';

  @override
  String get syncProgressQueuedHint =>
      'कनेक्ट होने पर अपने-आप अपलोड हो जाता है।';

  @override
  String get syncProgressUnmapped => 'मीडिया रजिस्टर होने का इंतज़ार';

  @override
  String get syncProgressUnmappedHint =>
      'संसाधन रजिस्टर होने पर अपने-आप कतार में जुड़ जाता है।';

  @override
  String get syncProgressUploadsFooter =>
      'यहाँ सिर्फ़ प्लेबैक की प्रगति दिखती है। कैटलॉग अपलोड की प्रगति ऊपर दिखती है।';

  @override
  String get serverEnvironment => 'सर्वर एनवायरमेंट';

  @override
  String get serverProduction => 'मुख्य सर्वर';

  @override
  String get serverTest => 'टेस्ट सर्वर (api-local)';

  @override
  String get serverEnvironmentDescription =>
      'सर्वर बदलने के बाद ऐप को रीस्टार्ट करें।';

  @override
  String get serverSwitchTitle => 'अगली बार खुलने पर सर्वर बदलें?';

  @override
  String get serverSwitchDescription =>
      'हर सर्वर का स्थानीय डेटा और साइन इन की जानकारी अलग होती है। टेस्ट सर्वर पहली बार खाली खुलेगा। मुख्य सर्वर पर लौटने पर आपका पुराना डेटा वापस मिल जाएगा। मीडिया फ़ाइलें नहीं मिटाई जातीं। बदलाव लागू करने के लिए ऐप की सभी विंडो पूरी तरह बंद करके फिर से खोलें।';

  @override
  String get serverRestartRequired => 'रीस्टार्ट ज़रूरी है';

  @override
  String get serverRestartDescription =>
      'आपका चुनाव सेव हो गया है। ऐप की सभी विंडो पूरी तरह बंद करके फिर से खोलें। तब तक ऐप मौजूदा सर्वर और डेटा इस्तेमाल करता रहेगा।';

  @override
  String get syncWatchGroup => 'देखने का ग्रुप';

  @override
  String get syncWatchGroupDefault => 'देखने का डिफ़ॉल्ट ग्रुप';

  @override
  String get syncWatchGroupIndependent => 'अलग से देखें (नया ग्रुप)';

  @override
  String get syncWatchGroupName => 'ग्रुप का नाम';

  @override
  String get syncWatchGroupHint =>
      'एक ग्रुप के डिवाइस देखने की प्रगति साझा करते हैं। सभी ग्रुप साझा मीडिया देख सकते हैं।';

  @override
  String get syncWatchGroupChangeHint =>
      'यह डिवाइस नए ग्रुप की देखने की प्रगति इस्तेमाल करेगा। पहले की प्रगति और अभी चल रहा वीडियो पुराने ग्रुप में ही रहेंगे।';

  @override
  String get syncScanImage => 'फ़ोटो से QR कोड स्कैन करें';

  @override
  String get syncScanImageFailed =>
      'कोई मान्य QR कोड नहीं मिला। पेयरिंग का ऐसा स्क्रीनशॉट चुनें जिसकी समय-सीमा खत्म न हुई हो।';

  @override
  String get spaceManagementTitle => 'शेयरिंग और सिंक';

  @override
  String get spaceHomeHint =>
      'साझा मीडिया, देखने के ग्रुप और जुड़े हुए डिवाइस प्रबंधित करें।';

  @override
  String get spaceFamilyWatching => 'परिवार के साथ देखना';

  @override
  String get spaceViewingGroups => 'देखने के ग्रुप';

  @override
  String get spaceDevicesTitle => 'डिवाइस प्रबंधन';

  @override
  String get spaceMediaConnections => 'मीडिया और कनेक्शन';

  @override
  String get spaceSharedMedia => 'साझा सामग्री';

  @override
  String get spaceConnections => 'रिमोट ऐक्सेस';

  @override
  String get spaceConnectionDetails => 'Relay कनेक्शन और डायग्नोस्टिक्स';

  @override
  String get spaceSettingsTitle => 'स्पेस सेटिंग';

  @override
  String get spaceSyncPreferences => 'सिंक की जानकारी';

  @override
  String get spaceAccountRecovery => 'खाता प्रबंधन';

  @override
  String get spaceThisViewingGroup => 'इस डिवाइस का ग्रुप';

  @override
  String get spaceSearchResources => 'नाम से संसाधन खोजें';

  @override
  String get spaceShowMore => 'और दिखाएँ';

  @override
  String get subtitleSize => 'सबटाइटल का आकार';

  @override
  String get subtitleDefaultLanguage => 'सबटाइटल की डिफ़ॉल्ट भाषा';

  @override
  String get asrOpenAiCompatible => 'OpenAI के अनुकूल';

  @override
  String get errSelectSmbShare => 'पहले कोई SMB शेयर चुनें।';

  @override
  String get errConfigureSmbShare => 'कोई टारगेट SMB शेयर सेट करें।';

  @override
  String get errTargetFolderIsFile =>
      'टारगेट फ़ोल्डर की जगह पर इसी नाम की एक फ़ाइल पहले से मौजूद है।';

  @override
  String get errPartialDestinationChanged =>
      'आधी ट्रांसफ़र हुई टारगेट फ़ाइल बदल गई है। उसे फिर से ट्रांसफ़र करें।';

  @override
  String get errInvalidDestinationName => 'टारगेट फ़ाइल का नाम अमान्य है।';

  @override
  String get errWriteFolderRelative =>
      'फ़ोल्डर का पथ मीडिया स्रोत के रूट के सापेक्ष होना चाहिए।';

  @override
  String get errTransferTooLarge => 'फ़ाइल उम्मीद से बड़ी है।';

  @override
  String get errTransferIncomplete => 'फ़ाइल ट्रांसफ़र पूरा नहीं हुआ।';

  @override
  String get errDestinationNotDirectory => 'टारगेट पथ फ़ोल्डर नहीं है।';

  @override
  String get errSourceNotWritable =>
      'टारगेट मीडिया स्रोत में लिखा नहीं जा सकता।';

  @override
  String get errTransferCancelled => 'ट्रांसफ़र रद्द किया गया।';

  @override
  String get errTransferSameNameLimit =>
      'एक ही नाम की बहुत ज़्यादा फ़ाइलें हैं।';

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
  String get syncEventMarkWatched => 'देखा हुआ मार्क किया गया';

  @override
  String get syncEventMarkUnwatched => 'अनदेखा मार्क किया गया';

  @override
  String get syncEventClear => 'प्रगति मिटाई गई';

  @override
  String get syncEventRestoreBefore => 'प्रगति वापस लाने से पहले';

  @override
  String get syncEventRestore => 'प्रगति वापस लाई गई';

  @override
  String get billingPaymentIssue =>
      'आपके नवीनीकरण के भुगतान में समस्या है। जहाँ से सदस्यता ली थी, वहाँ भुगतान का तरीका अपडेट करें।';

  @override
  String get billingConfirmed => 'आपकी सदस्यता अपडेट हो गई है।';

  @override
  String get billingMemberCount => 'स्पेस के सदस्य';

  @override
  String get billingRelayTraffic => 'Relay ट्रैफ़िक';

  @override
  String billingRelayUsage(String used, String total) {
    return '$used / $total GB';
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
      'प्लान बदलने के लिए अपने स्पेस के एडमिन से संपर्क करें।';

  @override
  String get billingRelayContactAdmin =>
      'इस स्पेस का Relay ट्रैफ़िक खत्म हो गया है। स्पेस के एडमिन से संपर्क करें या अगली बिलिंग अवधि का इंतज़ार करें।';

  @override
  String get billingMemberLimit =>
      'इस स्पेस में सदस्यों की सीमा पूरी हो गई है। इस डिवाइस के लिए कोई मौजूदा सदस्य चुनें या प्लान देखें।';

  @override
  String get billingLocalPlayback =>
      'इस प्लान को सदस्य साझा करते हैं। स्थानीय प्लेबैक हमेशा उपलब्ध है।';

  @override
  String get billingFamilyPlans => 'फ़ैमिली प्लान';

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
      'हर महीने भुगतान होता है और नवीनीकरण अपने-आप होता है। भुगतान की जगह पर अंतिम राशि और नवीनीकरण की तारीख जाँच लें।';

  @override
  String get billingChangeTerms =>
      'भुगतान से पहले अंतिम राशि, आनुपातिक समायोजन (अगर हो) और बदलाव लागू होने की तारीख जाँच लें।';

  @override
  String get billingCancelTerms =>
      'जहाँ से सदस्यता ली थी वहीं से अपने-आप नवीनीकरण बंद करें। भुगतान वाला प्लान मौजूदा बिलिंग अवधि के अंत तक चलता है। उसके बाद मुफ़्त प्लान की सीमाएँ लागू होंगी।';

  @override
  String get billingManageTerms =>
      'नवीनीकरण प्रबंधित करने, भुगतान का तरीका अपडेट करने या बिल देखने के लिए वहीं जाएँ जहाँ से सदस्यता ली थी।';

  @override
  String get billingManageOnOtherDevice =>
      'अपना प्लान फ़ोन या कंप्यूटर पर OpenPlayX में प्रबंधित करें।';

  @override
  String get billingManageAppleTv =>
      'Apple TV पर सेटिंग्स खोलें, अपने खाते में जाएँ और सदस्यताएँ चुनें।';

  @override
  String get billingTitle => 'सदस्यता';

  @override
  String get billingLoginRequired =>
      'खरीदने से पहले साइन इन करें और स्पेस सेटिंग में अपना खाता लिंक करें।';

  @override
  String get billingUnavailable =>
      'सदस्यता की जानकारी उपलब्ध नहीं है। बाद में फिर कोशिश करें।';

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
  String get billingUsed => 'इस्तेमाल हुआ';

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
  String get billingMonthly => 'हर महीने';

  @override
  String get billingProcessing => 'खरीदारी की पुष्टि का इंतज़ार है…';

  @override
  String get billingOriginalChannel =>
      'जहाँ से यह सदस्यता खरीदी थी, वहीं से इसे प्रबंधित करें।';

  @override
  String get billingStoreUnavailable =>
      'स्टोर या सदस्यता के विकल्प इस डिवाइस पर अभी उपलब्ध नहीं हैं। बाद में फिर कोशिश करें।';

  @override
  String get billingPurchaseFailed =>
      'खरीदारी की पुष्टि नहीं हो सकी। रिफ़्रेश करें या खरीदारी बहाल करें और फिर कोशिश करें।';

  @override
  String get billingPlanFree => 'मुफ़्त';

  @override
  String get billingPlanFamily6 => 'फ़ैमिली बेसिक';

  @override
  String get billingPlanFamily12 => 'फ़ैमिली प्लस';

  @override
  String get billingPlanRelay30 => 'Relay लाइट';

  @override
  String get billingPlanRelay100 => 'Relay स्टैंडर्ड';

  @override
  String get billingPlanRelay500 => 'Relay लार्ज';

  @override
  String get billingRestoreBeforeChange =>
      'यह सदस्यता बदलने से पहले अपनी खरीदारी बहाल करें।';

  @override
  String get billingPurchaseInProgress =>
      'एक खरीदारी पहले से चल रही है। उसे पूरा करें या बाद में फिर कोशिश करें।';

  @override
  String get billingQuotaExhausted =>
      'इस स्पेस का Relay ट्रैफ़िक खत्म हो गया है। अपग्रेड करें या अगली बिलिंग अवधि का इंतज़ार करें।';

  @override
  String get billingIntro =>
      'परिवार के साथ साझा करने और रिमोट प्लेबैक के लिए प्लान चुनें।';

  @override
  String get billingCurrentPlan => 'मौजूदा प्लान';

  @override
  String get billingNoSubscription => 'सदस्यता की ज़रूरत नहीं है';

  @override
  String get billingFreeDescription =>
      'सदस्यता के बिना भी ये सुविधाएँ आपकी हैं।';

  @override
  String get billingChoosePlan => 'अपना प्लान चुनें';

  @override
  String get billingPricePending => 'कीमत उपलब्ध नहीं है';

  @override
  String billingMonthlyTraffic(String amount) {
    return '$amount GB / महीना';
  }

  @override
  String billingMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'परिवार के $count सदस्य',
      one: 'परिवार का 1 सदस्य',
    );
    return '$_temp0';
  }

  @override
  String billingSpeed(String amount) {
    return '$amount MB/s तक';
  }

  @override
  String get usageTitle => 'इस्तेमाल';

  @override
  String usageAmount(String amount) {
    return '$amount GB';
  }

  @override
  String usageTotal(String amount) {
    return 'इस अवधि में कुल $amount GB';
  }

  @override
  String usageUsed(String amount) {
    return '$amount GB इस्तेमाल हुआ';
  }

  @override
  String get usageExhausted => 'सीमा पूरी हो गई';

  @override
  String usageProgress(String used, String total) {
    return '$total GB में से $used GB इस्तेमाल हुआ।';
  }

  @override
  String usageRenews(String date) {
    return 'इस्तेमाल की सीमा $date को फिर उपलब्ध होगी';
  }

  @override
  String usageEnds(String date) {
    return 'मौजूदा अवधि $date को खत्म होगी';
  }

  @override
  String get usageViewPlans => 'प्लान देखें';

  @override
  String get usageScope =>
      'इस सीमा में सिर्फ़ आधिकारिक Relay से होने वाला ट्रांसफ़र गिना जाता है। स्थानीय कनेक्शन और आपका अपना Relay इसमें शामिल नहीं हैं।';

  @override
  String get usageNotEnabled =>
      'इस्तेमाल का हिसाब रखने की सुविधा अभी उपलब्ध नहीं है। चालू होने पर आपकी बची हुई सीमा यहाँ दिखेगी।';

  @override
  String get plAudioCdRequired =>
      'CDA फ़ाइलें सिर्फ़ ऑडियो CD के ट्रैक की ओर इशारा करती हैं। मूल डिस्क डालें और Windows की ऑप्टिकल ड्राइव से ट्रैक खोलें।';

  @override
  String get plProtectedAudioUnsupported =>
      'यह ऑडियो एन्क्रिप्टेड है। सुरक्षित Audible/AAX ऑडियो नहीं चलाया जा सकता। ऐसी ऑडियो फ़ाइल चुनें जो एन्क्रिप्टेड न हो और जिसे चलाने की आपको अनुमति हो।';

  @override
  String get tvSettingsDescription =>
      'प्लेबैक, सबटाइटल, दिखावट और शेयरिंग सेट करें।\nऔर विकल्पों के लिए कोई सेटिंग खोलें।';

  @override
  String get videoCacheTitle => 'वीडियो कैश';

  @override
  String get videoCacheDescription =>
      'वीडियो इंडेक्स, हाल में देखे गए वीडियो और पहले से लोड किए गए हिस्से इस डिवाइस पर रखता है। ऐप बंद या रीस्टार्ट करने पर भी ये बने रहते हैं।';

  @override
  String get videoCacheSize => 'कैश की सीमा';

  @override
  String get videoCacheLimitDescription =>
      'कैश भर जाने पर सबसे लंबे समय से इस्तेमाल न हुआ वीडियो डेटा अपने-आप हट जाता है।';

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
  String get videoCacheAuto => 'अपने-आप (सुझाया गया)';

  @override
  String get videoCacheAutoDescription =>
      'डिवाइस की खाली जगह के हिसाब से बदलता है। कैश भर जाने पर सबसे लंबे समय से इस्तेमाल न हुआ वीडियो डेटा अपने-आप हट जाता है।';

  @override
  String get videoCacheFree => 'डिवाइस में खाली जगह';

  @override
  String get videoCacheActiveLimit => 'अभी लागू सीमा';

  @override
  String get videoCacheLowSpace =>
      'डिवाइस में जगह कम है, इसलिए कैश अपने-आप छोटा कर दिया गया है।';

  @override
  String get videoCachePaused =>
      'डिवाइस में जगह कम है, इसलिए कैश करना रोक दिया गया है। प्लेबैक पर कोई असर नहीं पड़ेगा।';

  @override
  String get plInfoDynamicRange => 'स्रोत की डायनैमिक रेंज';

  @override
  String get plInfoVideoOutput => 'डिस्प्ले आउटपुट';

  @override
  String get plInfoRenderer => 'वीडियो रेंडरर';

  @override
  String aiViewOn(String platform) {
    return '$platform पर देखें';
  }

  @override
  String aiViewOnPhone(String platform) {
    return 'फ़ोन से $platform पर देखें';
  }

  @override
  String aiViews(String count) {
    return '$count बार देखा गया';
  }

  @override
  String get aiInLibrary => 'आपकी लाइब्रेरी में';

  @override
  String get aiJustOpened => 'अभी खोला गया';

  @override
  String get aiDownload => 'डाउनलोड करें';

  @override
  String aiDownloadFrom(String platform) {
    return '$platform से';
  }

  @override
  String get aiDownloadQuality => 'क्वालिटी';

  @override
  String get aiDownloadRecommended => 'सुझाई गई, ज़्यादातर स्क्रीन के लिए सही';

  @override
  String get aiDownloadSharper => 'ज़्यादा साफ़ तस्वीर, बड़ी फ़ाइल';

  @override
  String get aiDownloadSmall => 'छोटी फ़ाइल';

  @override
  String get aiDownloadSmallest => 'सबसे छोटी फ़ाइल';

  @override
  String get aiDownloadNoRoom => 'डाउनलोड सेवा के लिए बहुत बड़ी';

  @override
  String get aiDownloadSubtitles => 'सबटाइटल';

  @override
  String get aiDownloadNoSubtitles => 'कोई नहीं';

  @override
  String get aiDownloadSaveTo => 'सेव होने की जगह';

  @override
  String aiDownloadInSource(String source) {
    return 'सोर्स “$source”';
  }

  @override
  String get aiDownloadServiceDecides => 'डाउनलोड सेवा तय करती है';

  @override
  String get aiDownloadAfterwards => 'पूरा होने के बाद';

  @override
  String get aiDownloadPlaysAfterwards => 'यहीं चलाया जा सकता है';

  @override
  String get aiDownloadPlaysIfReachable => 'ऐप फ़ाइल तक पहुँच पाए तो चलेगा';

  @override
  String get aiDownloadNote =>
      'डाउनलोड सेवा फ़ाइल को अपने पास डाउनलोड करके रखती है। इस डिवाइस पर जगह नहीं लगती।';

  @override
  String get aiDownloadStart => 'सेवा से डाउनलोड कराएँ';

  @override
  String aiDownloadStartSize(String size) {
    return 'सेवा से डाउनलोड कराएँ · लगभग $size';
  }

  @override
  String get aiDownloadTv => 'सेवा से डाउनलोड कराकर टीवी पर देखें';

  @override
  String aiDownloadRequest(String title) {
    return '“$title” डाउनलोड करें';
  }

  @override
  String aiDownloadRequestQuality(String title, String quality) {
    return '“$title” को $quality में डाउनलोड करें';
  }

  @override
  String get aiDownloadHandedOver => 'डाउनलोड सेवा को सौंप दिया गया है।';

  @override
  String get aiDownloadQueued => 'डाउनलोड सेवा की कतार में';

  @override
  String get aiDownloadRunning => 'सेवा डाउनलोड कर रही है';

  @override
  String aiDownloadRunningPercent(String percent) {
    return 'सेवा डाउनलोड कर रही है: $percent';
  }

  @override
  String get aiDownloadFinishing => 'बस होने वाला है, फ़ाइल तैयार की जा रही है';

  @override
  String aiDownloadSince(String time) {
    return '$time पर शुरू हुआ';
  }

  @override
  String get aiDownloadKeepsGoing =>
      'ऐप बंद करने पर भी डाउनलोड सेवा पर चलता रहेगा।';

  @override
  String get aiDownloadCancel => 'डाउनलोड रद्द करें';

  @override
  String get aiDownloadCannotCancel => 'रोकने के लिए डाउनलोड सेवा में जाएँ।';

  @override
  String get aiDownloadUnreachable =>
      'डाउनलोड सेवा जवाब नहीं दे रही। ऐप थोड़ी देर में फिर कोशिश करेगा।';

  @override
  String get aiDownloadSearching => 'डाउनलोड हो गया, फ़ाइल ढूँढी जा रही है';

  @override
  String get aiDownloadReady => 'चलाने के लिए तैयार';

  @override
  String get aiDownloadMissing => 'डाउनलोड हो गया, पर अभी यहाँ नहीं चल सकता';

  @override
  String get aiDownloadMissingHelp =>
      'फ़ाइल डाउनलोड सेवा के पास है और आपके किसी सोर्स में नहीं मिली। उसे यहाँ चलाने के लिए उसका फ़ोल्डर सोर्स के रूप में जोड़ें।';

  @override
  String get aiDownloadMissingTvHelp =>
      'फ़ाइल डाउनलोड सेवा के पास है और आपके किसी सोर्स में नहीं मिली। फ़ोन या कंप्यूटर पर OpenPlayX में उसका फ़ोल्डर सोर्स के रूप में जोड़ें।';

  @override
  String get aiDownloadAddSource => 'सोर्स जोड़ें';

  @override
  String get aiDownloadSearchAgain => 'फिर से ढूँढें';

  @override
  String get aiDownloadFailed => 'डाउनलोड नहीं हो सका';

  @override
  String aiDownloadFailedHelp(String platform) {
    return 'डाउनलोड सेवा $platform से वीडियो नहीं ला सकी। बाद में फिर कोशिश करें।';
  }

  @override
  String get aiDownloadNoSpace => 'डाउनलोड सेवा में जगह कम है';

  @override
  String get aiDownloadNoSpaceHelp =>
      'कम क्वालिटी चुनें या वहाँ जगह खाली करें।';

  @override
  String aiDownloadUseQuality(String quality, String size) {
    return '$quality चुनें · लगभग $size';
  }

  @override
  String get aiDownloadOtherQuality => 'दूसरी क्वालिटी';

  @override
  String get aiDownloadCancelled => 'रद्द किया गया';

  @override
  String get aiDownloadCancelledHelp => 'डाउनलोड सेवा ने इसे रोक दिया है।';

  @override
  String get aiDownloadInterrupted => 'बीच में रुक गया';

  @override
  String get aiDownloadInterruptedHelp =>
      'डाउनलोड सेवा फिर से शुरू हुई या उसने यह काम हटा दिया। डाउनलोड दोबारा शुरू करें।';

  @override
  String get aiDownloadAgain => 'फिर से डाउनलोड करें';

  @override
  String get aiDownloadLive =>
      'डाउनलोड सेवा लाइव स्ट्रीम डाउनलोड नहीं कर सकती।';

  @override
  String get aiDownloadPlaylist => 'यह प्लेलिस्ट है। इसका कोई एक वीडियो चुनें।';

  @override
  String get aiDownloadTooLong => 'वीडियो डाउनलोड सेवा की सीमा से लंबा है।';

  @override
  String get aiDownloadTooLarge => 'फ़ाइल डाउनलोड सेवा की सीमा से बड़ी है।';

  @override
  String get aiDownloadUnsupported =>
      'डाउनलोड सेवा में यह वीडियो काम नहीं करता।';

  @override
  String get aiDownloadBusy =>
      'डाउनलोड सेवा भरी हुई है। कोई डाउनलोड पूरा होने पर फिर कोशिश करें।';

  @override
  String get aiDownloadServiceGone => 'यह डाउनलोड सेवा अब कनेक्ट नहीं है।';

  @override
  String get aiDownloadNoService => 'कोई डाउनलोड सेवा उपलब्ध नहीं है';

  @override
  String get aiDownloadNoServiceHelp =>
      'वीडियो रिमोट से डाउनलोड करने के लिए कोई सेवा कनेक्ट करें।';

  @override
  String get aiDownloadNoServiceTvHelp =>
      'फ़ोन या कंप्यूटर पर OpenPlayX में कोई सेवा कनेक्ट करें, फिर वीडियो डाउनलोड कराकर टीवी पर देखें।';

  @override
  String get aiDownloadConnect => 'कनेक्ट करें';

  @override
  String get aiDownloadNeedsAuth => 'डाउनलोड सेवा को अनुमति चाहिए';

  @override
  String get aiDownloadNeedsAuthHelp => 'अनुमति दें, फिर दोबारा डाउनलोड करें।';

  @override
  String get aiDownloadAuthorize => 'अनुमति दें';

  @override
  String get aiDownloadServiceOffline => 'डाउनलोड सेवा से संपर्क नहीं हो रहा';

  @override
  String get aiDownloadServiceOfflineHelp =>
      'हो सकता है वह बंद हो, या यह डिवाइस उसके नेटवर्क में न हो।';

  @override
  String get aiDownloadTasks => 'रिमोट डाउनलोड';

  @override
  String get aiDownloadTasksEmpty => 'अभी कोई रिमोट डाउनलोड नहीं है';

  @override
  String get aiDownloadTasksActive => 'चल रहे हैं';

  @override
  String get aiDownloadTasksEnded => 'पूरे हुए';

  @override
  String get aiResultPages => 'जानकारी के स्रोत';

  @override
  String get aiResultFiles => 'आपके स्रोतों की फ़ाइलें';

  @override
  String get aiResultVideos => 'इंटरनेट पर वीडियो';

  @override
  String aiSourceNoAnswer(String source) {
    return '“$source” ने जवाब नहीं दिया, इसलिए कुछ नतीजे छूट सकते हैं।';
  }

  @override
  String get aiRetrySource => 'इस स्रोत को फिर आज़माएँ';

  @override
  String get aiWebQuotaReached =>
      'आज की वेब खोजें पूरी हो गई हैं। आप कल फिर खोज सकते हैं।';

  @override
  String get aiTryAnother => 'दूसरे शब्दों में पूछकर देखें:';

  @override
  String get aiSuggestWeb => 'इंटरनेट पर कुछ ओपन-सोर्स शॉर्ट फ़िल्में खोजो';

  @override
  String aiVersionProgress(int position, int duration) {
    return '$duration में से $position मिनट देखे';
  }

  @override
  String aiToolCallsSummary(int count) {
    return 'टूल कॉल · $count';
  }

  @override
  String get aiReasoningDetails => 'सोचने की प्रक्रिया';

  @override
  String get deviceEnrollmentTitle => 'यह डिवाइस सेट करें';

  @override
  String deviceEnrollmentCount(int used, int limit) {
    return 'डिवाइस: $used/$limit';
  }

  @override
  String get deviceEnrollmentFull =>
      'आपके डिवाइस की सीमा पूरी हो गई है। वह डिवाइस चुनें जिसे साइन आउट करके उसकी जगह यह डिवाइस जोड़ना है।';

  @override
  String get deviceEnrollmentAvailable =>
      'आप इस डिवाइस पर जारी रख सकते हैं या बदलने के लिए कोई पुराना डिवाइस चुन सकते हैं।';

  @override
  String get deviceEnrollmentReplace => 'चुने गए डिवाइस को बदलें और जारी रखें';

  @override
  String get deviceEnrollmentContinue => 'इस डिवाइस पर जारी रखें';

  @override
  String get deviceEnrollmentConfirm =>
      'चुना गया डिवाइस साइन आउट हो जाएगा और उसका ऐक्सेस खत्म हो जाएगा। उसका देखने का इतिहास बना रहेगा और यह डिवाइस उसके देखने के ग्रुप का इस्तेमाल करेगा।';

  @override
  String get deviceEnrollmentAuthRequired =>
      'डिवाइस प्रबंधित करने के लिए स्पेस के एडमिन खाते से फिर साइन इन करें।';

  @override
  String get deviceEnrollmentRefresh => 'डिवाइस की सूची रिफ़्रेश करें';

  @override
  String get spaceAutomaticSync => 'अपने-आप सिंक चालू है';

  @override
  String get spaceAutomaticSyncHint =>
      'बदलाव बैकग्राउंड में अपने-आप सिंक होते हैं।';

  @override
  String get spaceSyncWaiting => 'सिंक होने का इंतज़ार';

  @override
  String get spaceSyncWorking => 'सिंक हो रहा है';

  @override
  String get pairingDeviceHeading => 'देखने के लिए डिवाइस जोड़ें';

  @override
  String get pairingDevicePrepare =>
      'नए डिवाइस पर “मौजूदा स्पेस में शामिल हों” चुनें और QR कोड को स्क्रीन पर रहने दें।';

  @override
  String get pairingDeviceReview =>
      'डिवाइस का नाम जाँचें और उसके लिए देखने का ग्रुप चुनें। आपके पुष्टि करने के बाद ही वह शामिल होगा।';

  @override
  String get pairingConnectorHeading => 'अपनी मीडिया सेवाएँ कनेक्ट करें';

  @override
  String get pairingConnectorPrepare =>
      'Connector मैनेजर में सेटिंग → स्पेस से लिंक करें → पेयरिंग कोड बनाएँ खोलें। कोड को स्क्रीन पर रहने दें।';

  @override
  String get pairingConnectorReview =>
      'पुष्टि करने से पहले Connector का नाम जाँचें। इसके बाद उसकी प्रकाशित मीडिया सेवाएँ इस स्पेस में उपलब्ध हो जाएँगी।';

  @override
  String get pairingPrepare => 'पहले दूसरे डिवाइस पर तैयारी करें';

  @override
  String get pairingConfirm => 'पुष्टि से पहले जानकारी जाँचें';

  @override
  String get pairingManual => 'इसके बजाय पेयरिंग कोड डालें';

  @override
  String get pairingCodeHint =>
      'दूसरे डिवाइस पर दिख रहा 10 वर्णों का कोड डालें या उसका पेयरिंग लिंक पेस्ट करें। कोड कब तक मान्य है, यह दूसरे डिवाइस पर दिखता है; समय-सीमा खत्म हो जाए, तो वहाँ नया कोड बनाएँ।';

  @override
  String get pairingReview => 'आगे: जानकारी जाँचें';

  @override
  String get pairingScanHint =>
      'दूसरे डिवाइस पर दिख रहा QR कोड स्कैन करें। कुछ भी जोड़ने से पहले आप जानकारी जाँच सकेंगे।';

  @override
  String get billingPrivacyPolicy => 'गोपनीयता नीति';

  @override
  String get billingTermsOfUse => 'इस्तेमाल की शर्तें';

  @override
  String get accountDeleteTitle => 'खाता मिटाएँ';

  @override
  String get accountDeleteDescription =>
      'अपना खाता हमेशा के लिए मिटाएँ और सभी डिवाइस से साइन आउट करें।';

  @override
  String get accountDeleteConfirmBody =>
      'आपका OpenPlayX खाता हमेशा के लिए मिटा दिया जाएगा और सभी डिवाइस से साइन आउट हो जाएगा। चालू सदस्यता को App Store, Google Play या उस वेबसाइट पर अलग से रद्द करें जहाँ से आपने सदस्यता ली थी।';

  @override
  String get accountDeleteConfirmAction => 'हमेशा के लिए मिटाएँ';

  @override
  String get accountDeleteSignInAgain =>
      'अपने खाते की सुरक्षा के लिए इसमें फिर से साइन इन करें। साइन इन करते ही खाता मिटा दिया जाएगा।';

  @override
  String get spacePasswordTitle => 'स्पेस पासवर्ड';

  @override
  String get spacePasswordSetup => 'स्पेस पासवर्ड सेट करें';

  @override
  String get spacePasswordUnlock => 'स्पेस अनलॉक करें';

  @override
  String get spacePasswordChange => 'स्पेस पासवर्ड बदलें';

  @override
  String get spacePasswordHint =>
      'वैकल्पिक। कम से कम 12 वर्ण इस्तेमाल करें। नए डिवाइस पर इससे सिंक होने वाली सेवाओं की सेव की गई साइन इन जानकारी अनलॉक होती है। आपका स्पेस पासवर्ड सर्वर को नहीं भेजा जाता।';

  @override
  String get spacePasswordUnlockHint =>
      'इस डिवाइस पर सेव किए गए सेवा पासवर्ड अनलॉक करने के लिए अपना स्पेस पासवर्ड एक बार डालें।';

  @override
  String get spacePasswordConfirm => 'स्पेस पासवर्ड की पुष्टि करें';

  @override
  String get spacePasswordPrevious => 'मौजूदा स्पेस पासवर्ड';

  @override
  String get spacePasswordInvalid =>
      'पासवर्ड गलत है या एन्क्रिप्टेड बैकअप बदल गया है। फिर कोशिश करें।';

  @override
  String get spacePasswordLength =>
      'कम से कम 12 वर्ण और ज़्यादा से ज़्यादा 1,024 बाइट (UTF-8) इस्तेमाल करें।';

  @override
  String get spacePasswordMismatch => 'पासवर्ड मेल नहीं खाते।';

  @override
  String get spacePasswordForgot => 'स्पेस पासवर्ड भूल गए';

  @override
  String get spacePasswordReset => 'स्पेस पासवर्ड रीसेट करें';

  @override
  String get spacePasswordResetWarning =>
      'रीसेट करने पर एन्क्रिप्शन कुंजी बदल जाती है। सेवाओं की सेव की गई एन्क्रिप्टेड साइन इन जानकारी फिर से डालनी होगी; लाइब्रेरी और देखने का इतिहास बने रहेंगे। आपको लिंक किए गए ईमेल खाते में फिर से साइन इन करना होगा।';

  @override
  String get spacePasswordLegacyMissing =>
      'इस डिवाइस पर मौजूदा एन्क्रिप्शन कुंजी नहीं है। किसी मौजूदा डिवाइस से ऐक्सेस पाएँ, या लिंक किए गए ईमेल खाते से रीसेट करें और सेवाओं की साइन इन जानकारी फिर से डालें।';

  @override
  String get spacePasswordFailed =>
      'अपना कनेक्शन जाँचें और फिर कोशिश करें। अगर किसी दूसरे डिवाइस पर पासवर्ड बदला गया है, तो यह पेज फिर से खोलें।';

  @override
  String get spacePasswordRemember =>
      'यह पासवर्ड याद रखें। इसके लिए अलग से कोई रिकवरी कुंजी नहीं है। अगर कोई भी डिवाइस स्पेस को अनलॉक न कर सके, तो लिंक किए गए ईमेल खाते से इसे रीसेट किया जा सकता है, लेकिन सेवाओं की सेव की गई साइन इन जानकारी फिर से डालनी होगी।';

  @override
  String get spacePasswordSpaceId => 'स्पेस ID';

  @override
  String get spacePasswordRecoverHint =>
      'अगर आपने ईमेल लिंक किया था, तो उससे साइन इन करें। नहीं तो स्पेस ID और स्पेस पासवर्ड डालें। स्पेस ID, स्पेस सेटिंग में मिलेगी।';

  @override
  String get spacePasswordLegacyRecovery => 'पुरानी रिकवरी कुंजी';

  @override
  String get spacePasswordSkip => 'अभी नहीं';

  @override
  String get spacePasswordSkipHint =>
      'नए डिवाइस पर हर सेवा का पासवर्ड या टोकन डालना होगा। यह डिवाइस उन्हें याद रख सकता है।';

  @override
  String get extLocalToken => 'इस डिवाइस का टोकन';

  @override
  String get extLocalTokenHint =>
      'यह टोकन इसी डिवाइस पर रहता है। आप स्पेस पासवर्ड के बिना यह सेवा इस्तेमाल कर सकते हैं।';

  @override
  String get spacePasswordAnonymousSkipHint =>
      'लिंक किए गए ईमेल या स्पेस पासवर्ड के बिना, शामिल किए गए सभी डिवाइस खो जाने पर यह स्पेस वापस नहीं पाया जा सकता। आप बाद में स्पेस सेटिंग में ईमेल लिंक कर सकते हैं।';

  @override
  String get sourceAuthentication => 'प्रमाणीकरण';

  @override
  String get sourceAccountAndPassword => 'उपयोगकर्ता नाम और पासवर्ड';

  @override
  String sourceReuseSignInTitle(String host) {
    return '$host के लिए सेव किया गया साइन इन इस्तेमाल करें?';
  }

  @override
  String get sourceReuseSignInHelp =>
      'पता किसी दूसरे होस्ट का है या कनेक्ट करने का तरीका बदल गया है। अगर यह अब भी आपका अपना सर्वर है, तो मौजूदा साइन इन जारी रख सकते हैं। पक्का न हो, तो पासवर्ड फिर से डालें।';

  @override
  String get sourceReuseSignInUse => 'साइन इन जारी रखें';

  @override
  String get sourceReuseSignInAgain => 'पासवर्ड डालें';

  @override
  String get errPasswordForNewAddress =>
      'इस पते पर कोई सेव किया गया साइन इन काम नहीं करता। पासवर्ड डालें, फिर कनेक्ट करें।';

  @override
  String get sourceGuestAccess => 'अतिथि पहुँच';

  @override
  String get sourceAddressDnsFailed =>
      'इस होस्ट का पता नहीं मिला। नाम की वर्तनी जाँचें या सर्वर का IP पता डालें।';

  @override
  String get sourceAddressProtocolMismatch =>
      'इस पते से चुने गए स्रोत प्रकार के अनुसार जवाब नहीं मिला। पता और पोर्ट जाँचें।';

  @override
  String get sourceSftpFingerprint => 'SSH होस्ट कुंजी फ़िंगरप्रिंट (वैकल्पिक)';

  @override
  String get sourceSftpFingerprintInvalid =>
      'OpenSSH फ़ॉर्मैट में होस्ट कुंजी का SHA256 फ़िंगरप्रिंट डालें।';

  @override
  String get sourceSftpFingerprintMismatch =>
      'SSH होस्ट कुंजी सेट किए गए फ़िंगरप्रिंट से मेल नहीं खाती। सर्वर की पहचान सत्यापित करें।';

  @override
  String get flowNext => 'जारी रखें';

  @override
  String get flowDetails => 'और जानें';

  @override
  String get flowEmailTitle => 'आपका ईमेल क्या है?';

  @override
  String get flowEmailHint => 'हम आपको पुष्टि कोड ईमेल करेंगे।';

  @override
  String get flowCodeTitle => 'अपना ईमेल देखें';

  @override
  String get flowAccountTitle => 'साइन इन का पासवर्ड चुनें';

  @override
  String get flowAccountHint =>
      'कम से कम 12 वर्ण। इससे आप अपने खाते में साइन इन करेंगे।';

  @override
  String get flowSyncTitle => 'अपने सेवा पासवर्ड सिंक करें?';

  @override
  String get flowSyncHint =>
      'इससे नए डिवाइस पर यह स्पेस वापस पाया जाता है और सेवाओं की सेव की गई साइन इन जानकारी अनलॉक होती है। यह आपके ईमेल के साइन इन पासवर्ड से अलग है।';

  @override
  String get flowEnableSync => 'पासवर्ड सिंक चालू करें';

  @override
  String get flowNewTitle => 'स्पेस पासवर्ड चुनें';

  @override
  String get flowNewHint =>
      'कम से कम 12 वर्ण। नए डिवाइस पर स्पेस वापस पाने के लिए काम आता है और आपके ईमेल के साइन इन पासवर्ड से अलग है।';

  @override
  String get flowConfirmTitle => 'इसे एक बार फिर डालें';

  @override
  String get flowConfirmHint => 'अपना नया स्पेस पासवर्ड फिर से डालें।';

  @override
  String get flowUnlockTitle => 'सेव किए गए सेवा पासवर्ड अनलॉक करें';

  @override
  String get flowUnlockHint =>
      'आपको इस डिवाइस पर सिर्फ़ एक बार अनलॉक करना होगा।';

  @override
  String get flowCurrentTitle => 'मौजूदा स्पेस पासवर्ड डालें';

  @override
  String get flowCurrentHint => 'इसकी पुष्टि करें, फिर नया पासवर्ड चुनें।';

  @override
  String get flowResetTitle => 'पासवर्ड सिंक फिर से शुरू करें?';

  @override
  String get flowResetHint =>
      'आपको सेवा पासवर्ड फिर से डालने होंगे। आपकी लाइब्रेरी और देखने का इतिहास बने रहेंगे।';

  @override
  String get flowResetContinue => 'जारी रखें और खाते की पुष्टि करें';

  @override
  String get flowResetVerify => 'अपने ईमेल खाते की पुष्टि करें';

  @override
  String get flowResetVerifyHint => 'अपने खाते का साइन इन पासवर्ड डालें।';

  @override
  String get flowSpaceIdTitle => 'अपनी स्पेस ID डालें';

  @override
  String get flowSpaceIdHint =>
      'यह आपके मूल डिवाइस पर स्पेस सेटिंग में मिलेगी।';

  @override
  String get flowPasswordSaved => 'पासवर्ड सिंक चालू है';

  @override
  String get flowPasswordChanged => 'स्पेस पासवर्ड बदल गया';

  @override
  String get flowPasswordReset => 'स्पेस पासवर्ड रीसेट हो गया';

  @override
  String get flowPasswordUnlocked => 'यह डिवाइस अनलॉक है';

  @override
  String get flowAnonymousWarning =>
      'अगर आप पासवर्ड सेट नहीं करते, तो शामिल किया हुआ एक डिवाइस अपने पास रखें। ईमेल या पासवर्ड के बिना, सभी डिवाइस खो जाने पर आप यह स्पेस वापस नहीं पा सकेंगे।';

  @override
  String get flowNotNow => 'अभी नहीं';

  @override
  String flowStep(int current, int total) {
    return '$total में से चरण $current';
  }

  @override
  String get flowSyncOff => 'पासवर्ड सिंक बंद है';

  @override
  String get flowSyncOn => 'पासवर्ड सिंक चालू है';

  @override
  String get flowDeviceLocked => 'इस डिवाइस पर अनलॉक करें';

  @override
  String get spaceHomeIdentity => 'मेरा स्पेस';

  @override
  String get spaceHomeDaily => 'अपने डिवाइस पर इस्तेमाल करें';

  @override
  String get spaceHomeManage => 'अपना स्पेस प्रबंधित करें';

  @override
  String get spaceHomeDevicesHint => 'इस स्पेस के डिवाइस देखें';

  @override
  String get spaceHomeMediaHint =>
      'साझा करने के लिए मीडिया स्रोत चुनें और साझा मीडिया देखें';

  @override
  String get spaceHomeRemoteHint =>
      'घर के Connector, साझा सेवाएँ और Relay का इस्तेमाल प्रबंधित करें';

  @override
  String get spaceHomeAccountHint => 'ईमेल और साइन इन प्रबंधित करें';

  @override
  String get spaceRemotePurpose =>
      'बाहर रहते हुए भी घर की सेवाएँ इस्तेमाल करें';

  @override
  String get spaceRemoteHint =>
      'घर का Connector लिंक करें, फिर उसकी प्रकाशित सेवाएँ इस्तेमाल करें।';

  @override
  String get spaceConnectorMeaning =>
      'Connector आपके घर की सेवाओं से जोड़ता है';

  @override
  String get spaceConnectorMeaningHint =>
      'आपके NAS जैसी घर की सेवाओं को इस स्पेस से जोड़ता है।';

  @override
  String get spaceRelayMeaning => 'Relay रिमोट रास्ता देता है';

  @override
  String get spaceRelayMeaningHint =>
      'ऐप और Connector के बीच कनेक्शन आगे भेजता है; नोड अपने-आप चुना जाता है।';

  @override
  String get spaceRemoteEmpty => 'अभी घर का कोई डिवाइस कनेक्ट नहीं है';

  @override
  String get spaceRemoteEmptyHint =>
      'अपने घर के कंप्यूटर या NAS पर Connector इंस्टॉल और लिंक करने के लिए नीचे दिए गए चरण पूरे करें।';

  @override
  String get spaceDiagramPhone => 'आपका फ़ोन';

  @override
  String get spaceDiagramForward => 'रिमोट फ़ॉरवर्डिंग';

  @override
  String get spaceDiagramHome => 'घर पर';

  @override
  String get spaceDiagramConnect => 'सेवाओं से जोड़ता है';

  @override
  String get spaceDiagramServices => 'घर की सेवाएँ';

  @override
  String get spaceDiagramAutomatic => 'Relay नोड अपने-आप चुना जाता है';

  @override
  String get spaceDiagramAccessible =>
      'रिमोट ऐक्सेस: आपके फ़ोन का ऐप Relay के ज़रिए घर के Connector से जुड़ता है, ताकि आप फ़ाइलें ऐक्सेस कर सकें या डाउनलोड सेवाएँ इस्तेमाल कर सकें। Relay नोड अपने-आप चुना जाता है।';

  @override
  String get spaceDiagramExamples => 'फ़ाइलें / मीडिया / डाउनलोड';

  @override
  String get spaceConnectorDownload => 'Connector डाउनलोड और इंस्टॉल करें';

  @override
  String get spaceConnectorDownloadStep =>
      '1. Connector डाउनलोड और इंस्टॉल करें';

  @override
  String get spaceConnectorBindStep => '2. इस स्पेस से लिंक करें';

  @override
  String get spaceConnectorDownloadFailed =>
      'डाउनलोड पेज नहीं खुल सका। फिर कोशिश करें।';

  @override
  String get spaceConnectorAdd => 'Connector जोड़ें';

  @override
  String get spaceAddDeviceHint => 'नए डिवाइस पर दिख रहा QR कोड स्कैन करें।';

  @override
  String get spaceReviewDevice => 'डिवाइस की जानकारी जाँचें';

  @override
  String get spaceDeviceGroupQuestion => 'यह डिवाइस कौन-सा ग्रुप इस्तेमाल करे?';

  @override
  String get spaceDeviceNewGroup => 'देखने का ग्रुप बनाएँ';

  @override
  String get spaceDeviceConfirm => 'पुष्टि करें और डिवाइस जोड़ें';

  @override
  String get spaceDeviceApproved =>
      'डिवाइस को मंज़ूरी मिल गई। वह अपने-आप शामिल हो जाएगा।';

  @override
  String get syncSpaceJoining => 'मंज़ूरी मिल गई। यह डिवाइस सेट हो रहा है…';

  @override
  String get spacePairingUnavailable =>
      'यह अनुरोध अब उपलब्ध नहीं है। नए डिवाइस पर नया कोड लें।';

  @override
  String get spacePairingKeyMismatch =>
      'QR कोड और अनुरोध मेल नहीं खाते। नए डिवाइस पर नया कोड लें।';

  @override
  String get spaceRemoteStatusUnavailable =>
      'Connector की स्थिति लोड नहीं हो सकी';

  @override
  String get spaceRemoteNoPublishedServices => 'कोई चालू सेवा नहीं है';

  @override
  String get spaceRemoteServicesPublished => 'घर की सेवाएँ प्रकाशित हैं';

  @override
  String get spaceRemotePublishedHint =>
      'रिमोट ऐक्सेस जाँचने के लिए किसी दूसरे नेटवर्क से प्रकाशित सेवा आज़माएँ।';

  @override
  String get spaceRemoteSetupTitle => 'Connector सेट करें';

  @override
  String get spaceRemoteInstallStepHint =>
      'घर पर हमेशा चालू रहने वाले डिवाइस पर Connector इंस्टॉल करके शुरू करें।';

  @override
  String get spaceRemoteBindStepHint =>
      'Connector पर दिख रहा QR कोड स्कैन करें या पेयरिंग कोड डालें।';

  @override
  String get spaceRemotePublishStep => '3. सेवा प्रकाशित करें';

  @override
  String get spaceRemotePublishStepHint =>
      'Connector मैनेजर में वे सेवाएँ जोड़ें और चालू करें जिन्हें आप साझा करना चाहते हैं। फिर यह पेज रिफ़्रेश करें।';

  @override
  String get spaceRemoteHowItWorks => 'रिमोट ऐक्सेस कैसे काम करता है';

  @override
  String get spaceRemoteMediaAccess => 'मीडिया ऐक्सेस';

  @override
  String get spaceRemoteMediaAccessHint =>
      'हमेशा की तरह अपनी लाइब्रेरी से चलाएँ। OpenPlayX उपलब्ध होने पर सीधा कनेक्शन और ज़रूरत पड़ने पर प्रकाशित स्रोतों के लिए Relay इस्तेमाल करता है।';

  @override
  String get spaceRemoteServiceAccess => 'API / MCP ऐक्सेस';

  @override
  String get spaceRemoteServiceAccessHint =>
      'कनेक्शन जाँचने के लिए सेटिंग → प्लगइन → MCP एक्सटेंशन में प्रकाशित MCP सेवा खोलें।';

  @override
  String get spaceRemoteOtherServices => 'दूसरी प्रकाशित सेवाएँ';

  @override
  String get spaceRemoteConnectorStatus => 'Connector की स्थिति';

  @override
  String get spaceRemoteNoRelayReport =>
      'अभी कोई Relay कनेक्शन रिपोर्ट नहीं हुआ है।';

  @override
  String spaceRemoteLastRelayReport(String time) {
    return 'पिछली Relay रिपोर्ट $time';
  }

  @override
  String get diagTitle => 'डायग्नोस्टिक्स';

  @override
  String get diagHealth => 'सिस्टम की स्थिति';

  @override
  String get diagChecking => 'जाँच हो रही है…';

  @override
  String diagIssues(int count) {
    return 'ध्यान देने लायक आइटम: $count';
  }

  @override
  String get diagNoIssues => 'जाँची गई चीज़ों में कोई समस्या नहीं';

  @override
  String get diagNoVerifiedIssues => 'पुष्ट नतीजों का इंतज़ार है';

  @override
  String diagLastChecked(String time) {
    return '$time पर जाँचा गया';
  }

  @override
  String diagLastSync(String time) {
    return 'सिंक की पिछली कोशिश: $time';
  }

  @override
  String get diagPlaybackIssue => 'प्लेबैक और ऐक्सेस';

  @override
  String get diagSources => 'मीडिया स्रोत';

  @override
  String get diagSync => 'स्पेस सिंक';

  @override
  String get diagPlayerStorage => 'प्लेयर और स्टोरेज';

  @override
  String get diagExternal => 'AI और बाहरी सेवाएँ';

  @override
  String get diagHealthy => 'सामान्य';

  @override
  String get diagAttention => 'ध्यान देने की ज़रूरत है';

  @override
  String get diagUnavailable => 'उपलब्ध नहीं';

  @override
  String get diagUnconfigured => 'सेट नहीं है';

  @override
  String get diagUnknown => 'अज्ञात';

  @override
  String get diagRecorded => 'इस डिवाइस पर उपलब्ध सबसे नई स्थिति के आधार पर।';

  @override
  String get diagUnchecked => 'सबसे नई स्थिति की पुष्टि नहीं हुई है।';

  @override
  String get diagTimeout =>
      'जाँच का समय खत्म हो गया। फिर कोशिश करें या कनेक्शन सेटिंग देखें।';

  @override
  String get diagCheckFailed => 'जाँच से कारण की पुष्टि नहीं हो सकी।';

  @override
  String get diagAccessDenied =>
      'ऐक्सेस नहीं मिला। स्रोत की अनुमतियाँ देखें या फिर से साइन इन करें।';

  @override
  String get diagFileMissing => 'माँगा गया मीडिया नहीं मिला।';

  @override
  String get diagNoRoute => 'माँगा गया कनेक्शन रूट उपलब्ध नहीं है।';

  @override
  String get diagSyncPending => 'इस डिवाइस के कुछ बदलाव सिंक होने बाकी हैं।';

  @override
  String get diagSyncFailed => 'पिछले सिंक में समस्या आई थी।';

  @override
  String get diagSpaceKey =>
      'सुरक्षित डेटा सिंक करने के लिए इस डिवाइस पर स्पेस को अनलॉक करें।';

  @override
  String get diagProfile =>
      'Relay प्रोफ़ाइल लोड नहीं हो सकी या उसकी समय-सीमा खत्म हो गई है।';

  @override
  String get diagRelayConfigured =>
      'Relay रूट सेट है। वह अभी काम कर रहा है या नहीं, इसकी पुष्टि नहीं हुई है।';

  @override
  String get diagPaymentIssue => 'सदस्यता के भुगतान में समस्या है।';

  @override
  String get diagLowDisk => 'डिवाइस में खाली स्टोरेज कम है।';

  @override
  String get diagUnknownDisk =>
      'प्लेबैक उपलब्ध है। इस डिवाइस के खाली स्टोरेज का पता नहीं चल सका।';

  @override
  String get diagUnsupportedPlayer =>
      'इस डिवाइस पर काम करने वाला कोई प्लेबैक इंजन नहीं है।';

  @override
  String get diagFolderReachable =>
      'आपके मौजूदा ऐक्सेस से स्रोत का फ़ोल्डर पढ़ा जा सका।';

  @override
  String diagConfiguredCount(int count) {
    return 'सेट किए गए: $count';
  }

  @override
  String diagPending(int count) {
    return 'सिंक होने बाकी बदलाव: $count';
  }

  @override
  String diagDisk(String amount) {
    return 'इस डिवाइस पर उपलब्ध: $amount GB';
  }

  @override
  String diagQuota(String amount) {
    return 'Relay की बची हुई सीमा: $amount GB';
  }

  @override
  String get diagSourceHint =>
      'फ़ोल्डर की जाँच सीधे कनेक्ट होने वाले समर्थित स्रोतों के लिए उपलब्ध है। रिमोट और क्लाउड स्रोतों के लिए उनकी सबसे हाल की दर्ज स्थिति दिखती है।';

  @override
  String get diagCheckFolder => 'जाँचें';

  @override
  String get diagRetrySync => 'फिर से सिंक करें';

  @override
  String get diagOpenSettings => 'संबंधित सेटिंग खोलें';

  @override
  String get diagTechnical => 'तकनीकी जानकारी';

  @override
  String get diagReport => 'रिपोर्ट और फ़ीडबैक';

  @override
  String get diagReportHint =>
      'डायग्नोस्टिक रिपोर्ट देखें, कॉपी करें या साथ भेजें।';

  @override
  String get diagReportPreview => 'रिपोर्ट की झलक देखें';

  @override
  String get diagPrivacy =>
      'रिपोर्ट में जाँच के नतीजे और समय शामिल होते हैं। इसमें स्रोतों के नाम, पथ, पते, साइन इन की जानकारी और मीडिया की सामग्री शामिल नहीं होती।';

  @override
  String get diagEnvironment => 'ऐप और OS के वर्शन शामिल करें';

  @override
  String get diagSaveReport => 'JSON रिपोर्ट सेव करें';

  @override
  String get diagExportFailed =>
      'रिपोर्ट एक्सपोर्ट नहीं हो सकी। फिर कोशिश करें।';

  @override
  String get diagFeedbackPrivacy =>
      '“भेजें” चुनने पर OpenPlayX आपका संदेश और चुनी गई रिपोर्ट भेजता है। अपने संदेश में निजी जानकारी न लिखें।';

  @override
  String get diagReproSteps => 'समस्या फिर से पैदा करने के चरण (वैकल्पिक)';

  @override
  String get diagAttach => 'डायग्नोस्टिक रिपोर्ट साथ भेजें';

  @override
  String diagLastObserved(String time) {
    return 'पिछली Relay रिपोर्ट: $time';
  }

  @override
  String get diagConnectorReported =>
      'एक Connector ने Relay नोड की जानकारी दी है। वह अभी काम कर रहा है या नहीं, इसकी पुष्टि नहीं हुई है।';

  @override
  String get diagRecheckMedia => 'इस मीडिया को फिर से जाँचें';

  @override
  String get diagRetryPlayback => 'वापस जाएँ और फिर चलाएँ';

  @override
  String get diagMediaAccess => 'फ़ाइल का ऐक्सेस';

  @override
  String get diagDirectPath => 'सीधा रास्ता';

  @override
  String get diagRelayPath => 'Relay का रास्ता';

  @override
  String get diagDecoder => 'डीकोडिंग';

  @override
  String get diagFileReachable =>
      'यह आइटम स्रोत की सूची में मिला या डिवाइस ने स्थानीय फ़ाइल खोल ली।';

  @override
  String get diagDirectReachable =>
      'सीधे एंडपॉइंट ने जवाब दिया और उसकी पहचान पेयर की गई पहचान से मेल खाती है।';

  @override
  String get diagDirectUnavailable =>
      'इस डिवाइस से सीधे एंडपॉइंट की पुष्टि नहीं हो सकी।';

  @override
  String get diagRelayEntryReachable =>
      'Relay एंट्री TLS जाँच में पास हो गई। मीडिया ऐक्सेस की पुष्टि अभी बाकी है।';

  @override
  String get diagRelayEntryUnavailable =>
      'Relay एंट्री से कनेक्ट नहीं हो सका या उसकी पुष्टि नहीं हो सकी।';

  @override
  String get diagConnectorRecent =>
      'Connector ने हाल ही में अपने Relay नोड की जानकारी दी है।';

  @override
  String get diagConnectorStale =>
      'एक Connector ने कुछ समय से अपने Relay नोड की जानकारी नहीं दी है। प्लेबैक में दिक्कत हो, तो सर्वर जाँचें।';

  @override
  String get diagSyncConflict =>
      'कॉन्फ़िगरेशन का एक बदलाव दूसरे बदलाव से टकरा रहा है। इसे “स्पेस सिंक” में देखें।';

  @override
  String get diagCodecUnverified =>
      'कोडेक काम करेगा या नहीं, इसकी पुष्टि मीडिया को प्लेयर में खोलकर ही हो सकती है।';

  @override
  String get diagCompatibilityTried =>
      'प्लेयर दूसरा डीकोडिंग इंजन पहले ही आज़मा चुका है।';

  @override
  String get diagProtectedMedia =>
      'इस मीडिया के लिए ऑडियो डिस्क चाहिए या इसमें ऐसी कॉपी सुरक्षा है जो यहाँ काम नहीं करती।';

  @override
  String get diagExternalVerified =>
      'मॉडल डायरेक्टरी या टूल की सूची से सेट की गई क्षमता की पुष्टि हो गई।';

  @override
  String get diagExternalIncompatible =>
      'सेवा ने जवाब दिया, लेकिन उसकी मॉडल डायरेक्टरी या टूल की सूची कॉन्फ़िगरेशन से मेल नहीं खाती।';

  @override
  String get diagNetworkUnavailable =>
      'मौजूदा कनेक्शन से स्रोत तक नहीं पहुँचा जा सका।';

  @override
  String get diagCodecs => 'पहचाने गए कोडेक';

  @override
  String get diagCodecIdentified =>
      'फ़ाइल के मेटाडेटा से इन कोडेक की पहचान हुई। डीकोडिंग की पुष्टि प्लेबैक इंजन में होनी बाकी है।';

  @override
  String get remotePlatformForgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get remotePlatformForgotPasswordHelp =>
      'ऐप में पासवर्ड रीसेट करने की सुविधा अभी उपलब्ध नहीं है। अगर आपने Google या Apple लिंक किया है, तो उसी से साइन इन करें। स्पेस वापस पाने के लिए आप दूसरे डिवाइस से शामिल हो सकते हैं या स्पेस पासवर्ड या रिकवरी कुंजी इस्तेमाल कर सकते हैं।';

  @override
  String get remotePlatformEmailAlreadyRegistered =>
      'यह ईमेल पहले से रजिस्टर है। आप सीधे साइन इन पर जा सकते हैं।';

  @override
  String get remotePlatformSwitchToLogin => 'साइन इन करें';

  @override
  String get syncFailureUnavailable =>
      'अभी सिंक सेवा से कनेक्ट नहीं हो सका। अपना नेटवर्क जाँचें और फिर कोशिश करें। कैश किया गया डेटा इस डिवाइस पर बना हुआ है।';

  @override
  String get syncFailureNetwork =>
      'सिंक के दौरान नेटवर्क कनेक्शन टूट गया। अपना नेटवर्क जाँचें और फिर कोशिश करें।';

  @override
  String get syncFailureStorageFull =>
      'इस स्पेस का स्टोरेज भर गया है, इसलिए नए बदलाव अभी सिंक नहीं हो सकते। वे इस डिवाइस पर सुरक्षित हैं और जगह मिलते ही अपने-आप सिंक हो जाएँगे।';

  @override
  String get syncFailureAuth =>
      'आपके सिंक सत्र की समय-सीमा खत्म हो गई है या उसकी पुष्टि ज़रूरी है। साइन इन करें या इस डिवाइस की फिर से पुष्टि करें।';

  @override
  String get syncContinueLocal =>
      'स्थानीय / कैश किए गए मीडिया के साथ जारी रखें';

  @override
  String get spaceNotJoinedStatus => 'किसी स्पेस में शामिल नहीं';

  @override
  String get pairingApproveAdminRequired =>
      'सिर्फ़ स्पेस का एडमिन डिवाइस जोड़ सकता है। एडमिन डिवाइस से मंज़ूरी दें या अपने स्पेस के एडमिन से मदद लें।';

  @override
  String get pairingScanUnsupportedTv =>
      'टीवी डिवाइस पर QR स्कैन उपलब्ध नहीं है। नीचे पेयरिंग कोड खुद डालें।';

  @override
  String get pairingScanUnsupportedPlatform =>
      'इस प्लैटफ़ॉर्म पर QR स्कैन उपलब्ध नहीं है। नीचे पेयरिंग कोड खुद डालें।';

  @override
  String get pairingScanErrorPermission =>
      'कैमरे का ऐक्सेस नहीं मिला। सिस्टम सेटिंग में कैमरे का ऐक्सेस दें, नीचे “फ़ोटो से QR कोड स्कैन करें” इस्तेमाल करें या वापस जाकर पेयरिंग कोड खुद डालें।';

  @override
  String get pairingScanErrorUnsupported =>
      'इस डिवाइस या सिम्युलेटर पर इस्तेमाल करने लायक कोई कैमरा नहीं मिला। नीचे “फ़ोटो से QR कोड स्कैन करें” इस्तेमाल करें या वापस जाकर पेयरिंग कोड खुद डालें।';

  @override
  String get pairingScanBackToManual => 'वापस जाकर पेयरिंग कोड खुद डालें';

  @override
  String get syncCoverageSummaryAutoTitle => 'अपने-आप सिंक होता है';

  @override
  String get syncCoverageSummaryAutoBody =>
      'नेटवर्क शेयर और मीडिया सर्वर (Jellyfin, Emby, Plex): कनेक्शन सेटिंग, साइन इन की एन्क्रिप्टेड जानकारी, मीडिया लाइब्रेरी और एक ही देखने के ग्रुप का देखने का इतिहास।';

  @override
  String get syncCoverageSummaryReloginTitle =>
      'हर डिवाइस पर फिर से साइन इन करें';

  @override
  String get syncCoverageSummaryReloginBody =>
      'क्लाउड ड्राइव के खाते और फ़ोल्डर की सेटिंग सिंक होती है, लेकिन साइन इन की अनुमति सिंक नहीं होती। हर डिवाइस पर अलग से साइन इन करना होगा।';

  @override
  String get syncCoverageSummaryLocalTitle => 'सिर्फ़ इसी डिवाइस पर रहता है';

  @override
  String get syncCoverageSummaryLocalBody =>
      'इस डिवाइस के फ़ोल्डर और फ़ाइलें कभी अपलोड या सिंक नहीं होतीं।';

  @override
  String get syncCoverageDetailsTitle => 'सिंक की पूरी तालिका और जानकारी';

  @override
  String get syncSpaceRolesPending => 'सिंक की पुष्टि बाकी है';

  @override
  String get spaceRemotePlainIntro =>
      'घर से बाहर रहते हुए भी अपनी घर की मीडिया लाइब्रेरी देखें और चलाएँ। अपना होम सर्वर कनेक्ट करने के लिए नीचे दिए गए चरण पूरे करें।';

  @override
  String get spaceRemoteStepDone => 'हो गया';

  @override
  String get spaceRemoteStepPending => 'बाकी है';

  @override
  String get spaceRemoteBindDoneHint =>
      'इस स्पेस से लिंक है। ज़रूरत हो, तो आप एक और Connector लिंक कर सकते हैं।';

  @override
  String get removeSource => 'स्रोत हटाएँ';

  @override
  String removeSourceTitle(String name) {
    return 'स्रोत “$name” हटाएँ?';
  }

  @override
  String get removeSourceWillClearTitle => 'OpenPlayX से हटाया जाएगा';

  @override
  String get removeSourceWillKeepTitle => 'आपकी फ़ाइलें सुरक्षित रहेंगी';

  @override
  String removeSourceClearConnectionItems(int fileSources) {
    String _temp0 = intl.Intl.pluralLogic(
      fileSources,
      locale: localeName,
      other:
          'सेव किया गया कनेक्शन, साइन इन की जानकारी और $fileSources फ़ोल्डर के लाइब्रेरी रिकॉर्ड।',
      one: 'सेव किया गया कनेक्शन, साइन इन की जानकारी और 1 फ़ोल्डर के लाइब्रेरी रिकॉर्ड।',
      zero: 'सेव किया गया कनेक्शन और साइन इन की जानकारी।',
    );
    return '$_temp0';
  }

  @override
  String removeSourceActiveWorkNote(int playing, int running) {
    return 'चल रहे प्लेबैक ($playing) और टास्क ($running) सामान्य रूप से पूरे होंगे।';
  }

  @override
  String removeSourceClearFileSourceItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम के लाइब्रेरी रिकॉर्ड और देखने की प्रगति।',
      one: '1 आइटम का लाइब्रेरी रिकॉर्ड और देखने की प्रगति।',
      zero: 'इस फ़ोल्डर के लाइब्रेरी रिकॉर्ड।',
    );
    return '$_temp0';
  }

  @override
  String get removeSourceKeepFilesDetail =>
      'आपकी मूल मीडिया फ़ाइलें नहीं मिटाई जाएँगी।';

  @override
  String get sourceCommonSection => 'आम स्रोत';

  @override
  String get scopeOverlapTitle => 'फ़ोल्डर का दायरा ओवरलैप हो रहा है';

  @override
  String scopeOverlapExact(String name, String path) {
    return 'यह फ़ोल्डर पहले से “$name” ($path) के नाम से जोड़ा गया है।';
  }

  @override
  String scopeOverlapCoveredBy(String name, String path) {
    return 'यह फ़ोल्डर पहले से जोड़े गए ऊपर के फ़ोल्डर “$name” ($path) में शामिल है।';
  }

  @override
  String scopeOverlapCovers(String name, String path) {
    return 'इसमें पहले से जोड़ा गया सबफ़ोल्डर “$name” ($path) शामिल है।';
  }

  @override
  String scopeOverlapMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और ओवरलैप होने वाले फ़ोल्डर',
      one: '1 और ओवरलैप होने वाला फ़ोल्डर',
    );
    return '$_temp0';
  }

  @override
  String get scopeOverlapReuse => 'मौजूदा इस्तेमाल करें';

  @override
  String get scopeOverlapAdjust => 'चयन बदलें';

  @override
  String get scopeOverlapContinue => 'फिर भी इंपोर्ट करें';

  @override
  String get scanProgressTitle => 'फ़ोल्डर स्कैन हो रहा है';

  @override
  String get scanProgressDoneTitle => 'स्कैन पूरा हुआ';

  @override
  String get scanProgressFailedTitle => 'स्कैन नहीं हो सका';

  @override
  String get scanProgressScanningHint =>
      'वीडियो मिलते ही दिखने लगेंगे। आप अभी ब्राउज़ करना शुरू कर सकते हैं या स्कैन को बैकग्राउंड में जारी रख सकते हैं।';

  @override
  String get scanProgressDoneEmptyHint =>
      'इस फ़ोल्डर में अभी तक कोई समर्थित वीडियो फ़ाइल नहीं मिली है।';

  @override
  String get scanProgressStartBrowsing => 'ब्राउज़ करना शुरू करें';

  @override
  String get scanProgressContinueInBackground => 'बैकग्राउंड में जारी रखें';

  @override
  String get localChangeFolder => 'फ़ोल्डर बदलें';

  @override
  String get localSelectedFolderLabel => 'चुना गया फ़ोल्डर';

  @override
  String get localFolderPickCancelled =>
      'फ़ोल्डर का चयन रद्द कर दिया गया। फ़ोल्डर चुनने के लिए ऊपर टैप करें।';

  @override
  String get localFolderPermissionDenied =>
      'इस फ़ोल्डर का ऐक्सेस नहीं मिला। सिस्टम सेटिंग में स्टोरेज का ऐक्सेस दें और फिर कोशिश करें।';

  @override
  String get localFolderNoVideos =>
      'इस फ़ोल्डर में कोई समर्थित वीडियो फ़ाइल नहीं मिली। आप दूसरा फ़ोल्डर चुन सकते हैं या बाद में वीडियो जोड़ सकते हैं।';

  @override
  String get cloudSignInHelpOneDrive =>
      'सिर्फ़ पढ़ने का ऐक्सेस। नीचे रूट फ़ोल्डर चुनें। OneDrive को पूरी तरह डिसकनेक्ट करने के लिए अपने Microsoft खाते की अनुमतियों से भी यह ऐप हटाएँ।';

  @override
  String get cloudSignInHelpGoogleDrive =>
      'Google Drive का सिर्फ़ पढ़ने का ऐक्सेस। साइन इन करने के बाद नीचे रूट फ़ोल्डर चुनें। ऐक्सेस पूरी तरह हटाने के लिए अपने Google खाते की अनुमतियों से भी यह ऐप हटाएँ।';

  @override
  String get cloudSignInHelpDropbox =>
      'Dropbox का सिर्फ़ पढ़ने का ऐक्सेस। साइन इन करने के बाद नीचे रूट फ़ोल्डर चुनें। ऐक्सेस पूरी तरह हटाने के लिए Dropbox की जुड़े हुए ऐप वाली सेटिंग से भी यह ऐप हटाएँ।';

  @override
  String get cloudDisconnectHelpOneDrive =>
      'यह सोर्स, लाइब्रेरी में इसके रिकॉर्ड और इस डिवाइस पर सेव साइन इन हट जाते हैं। इससे चल रहा प्लेबैक रुक जाता है; ड्राइव की फ़ाइलें वैसी ही रहती हैं। अनुमति वापस लेने के लिए अपने Microsoft खाते की अनुमतियों से भी यह ऐप हटाएँ।';

  @override
  String get cloudDisconnectHelpGoogleDrive =>
      'यह सोर्स, लाइब्रेरी में इसके रिकॉर्ड और इस डिवाइस पर सेव साइन इन हट जाते हैं। इससे चल रहा प्लेबैक रुक जाता है; ड्राइव की फ़ाइलें वैसी ही रहती हैं। अनुमति वापस लेने के लिए अपने Google खाते की अनुमतियों से भी यह ऐप हटाएँ।';

  @override
  String get cloudDisconnectHelpDropbox =>
      'यह सोर्स, लाइब्रेरी में इसके रिकॉर्ड और इस डिवाइस पर सेव साइन इन हट जाते हैं। इससे चल रहा प्लेबैक रुक जाता है; ड्राइव की फ़ाइलें वैसी ही रहती हैं। अनुमति वापस लेने के लिए Dropbox की जुड़े हुए ऐप वाली सेटिंग से भी यह ऐप हटाएँ।';

  @override
  String get cloudAuthStatusUnauthorized => 'अनुमति नहीं दी गई';

  @override
  String get cloudAuthStatusAuthorizing => 'अनुमति ली जा रही है…';

  @override
  String get cloudAuthStatusAuthorized => 'अनुमति मिल गई';

  @override
  String get cloudAuthStatusExpired => 'अनुमति खत्म हो गई या वापस ली गई';

  @override
  String get cloudReauthorizeAction => 'फिर से अनुमति दें';

  @override
  String cloudAuthorizedAccount(String account) {
    return 'खाता: $account';
  }

  @override
  String get cloudFolderSelectPrompt =>
      'अनुमति मिल गई। ऐक्सेस सीमित करने के लिए नीचे कोई फ़ोल्डर चुनें या सभी फ़ाइलें इस्तेमाल करने के लिए अभी सेव करें।';

  @override
  String get cloudUseAllFiles => 'सभी फ़ाइलें इस्तेमाल करें (रूट)';

  @override
  String get webdavPresetRequiredAccountHelp =>
      'ज़रूरी। इस WebDAV सेवा का खाता डालें।';

  @override
  String get webdavPresetRequiredPasswordHelp =>
      'ज़रूरी। WebDAV ऐप पासवर्ड डालें।';

  @override
  String webdavPresetUrlExample(String url) {
    return 'URL का उदाहरण: $url';
  }

  @override
  String get webdavPresetCredentialsRequired =>
      'WebDAV का उपयोगकर्ता नाम और पासवर्ड डालें।';

  @override
  String get s3AccessModeLabel => 'ऐक्सेस का तरीका';

  @override
  String get s3ModeCredentials => 'ऐक्सेस कुंजी से';

  @override
  String get s3ModePublic => 'सार्वजनिक ऐक्सेस';

  @override
  String get s3ModeCredentialsHelp =>
      'अनुरोधों पर हस्ताक्षर के लिए Access Key ID और Secret Access Key ज़रूरी हैं।';

  @override
  String get s3ModePublicHelp =>
      'सार्वजनिक रूप से पढ़े जा सकने वाले बकेट के लिए। ऐक्सेस कुंजी न ज़रूरी है, न भेजी जाती है।';

  @override
  String get s3AccessKeyHelp =>
      'ज़रूरी। इससे आपके S3 खाते या IAM उपयोगकर्ता की पहचान होती है।';

  @override
  String get s3SecretKeyHelp =>
      'अनुरोधों पर हस्ताक्षर के लिए निजी ऐक्सेस कुंजी (ज़रूरी)।';

  @override
  String get s3AccessKeyRequired => 'Access Key ID डालें।';

  @override
  String get s3SecretKeyRequired => 'Secret Access Key डालें।';

  @override
  String get plexSignedInAccount => 'साइन इन किया हुआ Plex खाता';

  @override
  String get plexConnectDisabledSignIn =>
      'कनेक्ट करने के लिए पहले अपने Plex खाते में साइन इन करें।';

  @override
  String get plexConnectDisabledSelectServer =>
      'कनेक्ट करने के लिए ऊपर कोई Plex सर्वर चुनें।';

  @override
  String get plUnmute => 'आवाज़ चालू करें';

  @override
  String get plErrorNetworkTitle => 'नेटवर्क कनेक्शन टूट गया';

  @override
  String get plErrorNetworkHint =>
      'अपना नेटवर्क या सर्वर कनेक्शन जाँचें और फिर कोशिश करें।';

  @override
  String get plErrorAuthTitle =>
      'साइन इन की समय-सीमा खत्म हो गई या ऐक्सेस नहीं मिला';

  @override
  String get plErrorAuthHint =>
      'इस स्रोत में फिर से साइन इन करें या फ़ाइल की अनुमतियाँ जाँचें।';

  @override
  String get plErrorNotFoundTitle => 'फ़ाइल नहीं मिली';

  @override
  String get plErrorNotFoundHint =>
      'हो सकता है कि फ़ाइल कहीं और ले जाई गई हो, उसका नाम बदला गया हो या उसे मिटा दिया गया हो। वापस जाकर दूसरा स्रोत चुनें।';

  @override
  String get plErrorFormatTitle => 'यह फ़ॉर्मैट या कोडेक काम नहीं करता';

  @override
  String get plErrorFormatHint =>
      'यह प्लेयर इस वीडियो फ़ॉर्मैट को डीकोड नहीं कर सका। दूसरा वर्शन आज़माएँ या डायग्नोस्टिक्स चलाएँ।';

  @override
  String get plErrorFallbackHint =>
      'आप फिर से चला सकते हैं, स्रोत बदलने के लिए जानकारी पेज पर लौट सकते हैं या डायग्नोस्टिक्स चला सकते हैं।';

  @override
  String get plErrorBackToDetail => 'जानकारी पर वापस जाएँ';

  @override
  String get extVideoSearchEntry => 'बाहरी वीडियो खोजें';

  @override
  String get extDownloadTasksTitle => 'वीडियो डाउनलोड टास्क';

  @override
  String get extDownloadTasksEmpty => 'अभी कोई वीडियो डाउनलोड टास्क नहीं है।';

  @override
  String get extCreateDownloadTask => 'डाउनलोड टास्क बनाएँ';

  @override
  String get extTransferAwaitingPath =>
      'ट्रांसफ़र पूरा हुआ, ऐक्सेस करने लायक पथ का इंतज़ार है';

  @override
  String get extTransferPlayNow => 'अभी चलाएँ';

  @override
  String get extTransferAddToLibrary => 'लाइब्रेरी में जोड़ें';

  @override
  String get extTransferViewDetails => 'जानकारी देखें';

  @override
  String get extTransferTargetSource => 'इस स्रोत में सेव करें';

  @override
  String get extTransferTargetFolder => 'इस फ़ोल्डर में सेव करें';

  @override
  String extTransferLeftover(String path) {
    return 'सर्वर पर एक अधूरी फ़ाइल रह गई है: $path';
  }

  @override
  String get aiStageConnecting => 'कनेक्ट हो रहा है';

  @override
  String get aiStageDownloading => 'डाउनलोड हो रहा है';

  @override
  String get aiStageWriting => 'लिखा जा रहा है';

  @override
  String get aiStageComplete => 'पूरा हुआ';

  @override
  String get assistantAdvancedSettingsHint =>
      'चैट मॉडल और आवाज़ को टेक्स्ट में बदलने की सेटिंग अलग-अलग होती हैं।';

  @override
  String get advancedModeCloud => 'मौजूदा: क्लाउड सेवा';

  @override
  String advancedModeCustom(String model) {
    return 'मौजूदा: कस्टम API · $model';
  }

  @override
  String get aiTabCustomApi => 'कस्टम API';

  @override
  String get aiEnableCustomApi => 'कस्टम API चालू करें';

  @override
  String get aiSettingsApplied => 'सेव होकर लागू हो गया।';

  @override
  String get statusBuiltInSupported => 'बिल्ट-इन';

  @override
  String get statusInstanceConfigured => 'कनेक्शन सेट है';

  @override
  String get statusNoInstanceConfigured => 'कोई कनेक्शन नहीं';

  @override
  String get statusCurrentlyAvailable => 'अभी उपलब्ध है';

  @override
  String get plgLocalModelNotInstalled => 'स्थानीय मॉडल इंस्टॉल नहीं है';

  @override
  String get plgInstallOrConfigure => 'इंस्टॉल या सेट करें';

  @override
  String get asrProtocolOpenAiHint =>
      'सेवा का पता और मॉडल ज़रूरी हैं। यह /audio/transcriptions इस्तेमाल करता है (खुद होस्ट किए गए सर्वर के लिए ऐक्सेस टोकन वैकल्पिक है)।';

  @override
  String get asrProtocolOpenPlayXHint =>
      'सेवा का पता और मॉडल ज़रूरी हैं। यह OpenPlayX के /v1/capabilities और /v1/transcription-jobs API इस्तेमाल करता है।';

  @override
  String get asrServiceModelRequired => 'मॉडल का नाम डालें।';

  @override
  String get asrServiceLanguageInvalid =>
      '“auto” या 2-3 अक्षरों का भाषा कोड डालें (जैसे zh, en)।';

  @override
  String get asrServiceTestOk =>
      'कनेक्शन की जाँच सफल रही। लागू करने के लिए “सेव करें” पर टैप करें।';

  @override
  String get asrServiceTestUnauthorized =>
      'पहचान की पुष्टि नहीं हो सकी। अपना ऐक्सेस टोकन जाँचें।';

  @override
  String get asrServiceTestModelMissing =>
      'कनेक्ट हो गया, लेकिन डाला गया मॉडल इस सेवा पर उपलब्ध नहीं है।';

  @override
  String get asrServiceTestUnreachable =>
      'सेवा से कनेक्ट नहीं हो सका। पता और नेटवर्क जाँचें।';

  @override
  String get asrServiceTestTimeout =>
      'कनेक्शन का समय खत्म हो गया। बाद में फिर कोशिश करें।';

  @override
  String get asrServiceTestTlsFailed => 'TLS प्रमाणपत्र की पुष्टि नहीं हो सकी।';

  @override
  String get asrServiceTestFailed =>
      'कनेक्शन की जाँच सफल नहीं हुई। प्रोटोकॉल, पता और साइन इन की जानकारी जाँचें।';

  @override
  String get asrModeReady => 'तैयार';

  @override
  String get asrModeNeedDownload => 'मॉडल डाउनलोड करना ज़रूरी है';

  @override
  String get asrModeNeedConfig => 'सेवा सेट करना ज़रूरी है';

  @override
  String get pluginSetupSteps => 'सेटअप के चरण';

  @override
  String get tmdbGoogleSignIn => '1. Google से TMDB में साइन इन करें';

  @override
  String get tmdbGoogleSignInHint =>
      'अपने ब्राउज़र में साइन इन करें, फिर यहाँ लौटें। पहले से साइन इन हैं, तो यह चरण छोड़ दें।';

  @override
  String get tmdbRequestToken => '2. टोकन का अनुरोध करें और उसे कॉपी करें';

  @override
  String get tmdbRequestTokenHint =>
      'TMDB की API सेटिंग खोलें और टोकन (API Read Access Token) मिलने पर उसे कॉपी करें।';

  @override
  String get tmdbPasteToken => '3. टोकन पेस्ट करें और जाँचें';

  @override
  String get tmdbPasteTokenHint =>
      'इसे ऊपर “TMDB का रीड ऐक्सेस टोकन” फ़ील्ड में पेस्ट करें, फिर “जाँचें और सेव करें” चुनें।';

  @override
  String get tmdbTabCustomToken => 'कस्टम टोकन (सीधा कनेक्शन)';

  @override
  String get tmdbEnableCustomToken => 'कस्टम टोकन चालू करें';

  @override
  String get followSystemOrientationDescription =>
      'बंद होने पर वीडियो अपने-आप घूमने के बजाय स्क्रीन की मौजूदा दिशा में ही चलता है; आप प्लेयर में इसे खुद घुमा सकते हैं। बदलाव तुरंत लागू होता है (खुद घुमाई गई दिशा मौजूदा प्लेबैक तक बनी रहती है)।';

  @override
  String get videoCacheEmptyHint =>
      'मिटाने के लिए कोई कैश किया गया वीडियो डेटा नहीं है।';

  @override
  String videoCacheClearedDetail(String freed, String remaining) {
    return '$freed खाली किया गया, $remaining बाकी है।';
  }

  @override
  String get subtitleDefaultLanguageDescription =>
      'यह सिर्फ़ सबटाइटल के अपने-आप चुने जाने पर लागू होता है और ऐप की भाषा से अलग है। “सिस्टम” चुनने पर डिवाइस की भाषा इस्तेमाल होती है। मेल न मिलने पर फ़ोर्स्ड या डिफ़ॉल्ट ट्रैक चुना जाता है, नहीं तो सबटाइटल बंद रहते हैं।';

  @override
  String get subtitleSizePreviewLabel => 'झलक';

  @override
  String get subtitleSizePreviewSample => 'सबटाइटल की झलक · Subtitle preview';

  @override
  String get updateAppTitle => 'ऐप अपडेट';

  @override
  String get updateNotChecked => 'नए वर्शन देखने के लिए टैप करें।';

  @override
  String get userFeedbackContextTitle => 'डायग्नोस्टिक जानकारी';

  @override
  String get userFeedbackDraftRestored =>
      'ड्राफ़्ट रखा गया है। भेजने के बाद यह मिट जाएगा।';

  @override
  String get diagHealthyWithOthers =>
      'जाँचे गए आइटम ठीक हैं; कुछ आइटम जाँचे नहीं गए या सेट नहीं हैं।';

  @override
  String get diagNoCheckedItems =>
      'अभी किसी आइटम के ठीक होने की पुष्टि नहीं हुई है; कुछ आइटम जाँचे नहीं गए या सेट नहीं हैं।';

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
    return 'जाँचे नहीं गए · $count';
  }

  @override
  String diagCountUnconfigured(int count) {
    return 'सेट नहीं हैं · $count';
  }

  @override
  String get diagVerifyAllSources => 'सभी स्रोत जाँचें';

  @override
  String diagVerifyingSourcesProgress(int completed, int total) {
    return 'जाँच हो रही है: $completed/$total…';
  }

  @override
  String get diagExternalServices => 'सेट की गई बाहरी सेवाएँ';

  @override
  String get remotePlatformLoginOrRegister =>
      'ईमेल से साइन इन करें या खाता बनाएँ';

  @override
  String get remotePlatformNetworkRetry =>
      'नेटवर्क उपलब्ध नहीं है। अपना कनेक्शन जाँचें और फिर कोशिश करें।';

  @override
  String syncSpaceExpiresIn(String remaining) {
    return 'कोड की समय-सीमा $remaining में खत्म होगी। मौजूदा डिवाइस से मंज़ूरी मिलने तक कोई डेटा साझा नहीं होता।';
  }

  @override
  String get syncSpaceExpiresFallback =>
      'यह पेयरिंग कोड सीमित समय के लिए मान्य है। मौजूदा डिवाइस से मंज़ूरी मिलने तक कोई डेटा साझा नहीं होता।';

  @override
  String get welcomeSyncRecoveryTitle => 'स्पेस सिंक फिर से शुरू करें';

  @override
  String get welcomeSyncRecoveryAction => 'सिंक बहाल करने की फिर से कोशिश करें';

  @override
  String get spacePasswordSpaceIdRequired => 'स्पेस ID डालें।';

  @override
  String get sourceVerifyAction => 'जाँचें';

  @override
  String get sourceRepairAction => 'ठीक करें';

  @override
  String get browseFullPathTitle => 'पूरा पथ';

  @override
  String get browseViewFullPath => 'पूरा पथ देखें';

  @override
  String get savedConnectionIndexOnlyHelp =>
      'फ़ोल्डर चुनने के लिए कोई सेव किया गया कनेक्शन चुनें। स्कैन सिर्फ़ इंडेक्स बनाता है; आपकी फ़ाइलें न डाउनलोड होती हैं, न बदली जाती हैं।';

  @override
  String scanScopeCurrentTarget(String path) {
    return 'चुना गया पथ: $path';
  }

  @override
  String get smbUnsupportedPortInline =>
      'अभी सिर्फ़ SMB का मानक पोर्ट 445 काम करता है। कस्टम पोर्ट हटाएँ, जैसे 192.168.1.10 या smb://192.168.1.10/Movies।';

  @override
  String get remoteRelayLastCheck => 'Relay की स्थिति की जाँच';

  @override
  String remoteRelayLastCheckedAt(String time) {
    return 'पिछली जाँच: $time';
  }

  @override
  String get remoteRelayNotChecked =>
      'अभी जाँच नहीं हुई है। Relay की स्थिति जाँचने के लिए रिफ़्रेश करें।';

  @override
  String get remoteRelayUnconfigured => 'इस स्पेस के लिए Relay सेट नहीं है।';

  @override
  String get remoteRelayCheckFailed =>
      'जाँच नहीं हो सकी। फिर कोशिश करने के लिए रिफ़्रेश करें।';

  @override
  String billingRelayRemaining(String amount) {
    return '$amount GB बाकी';
  }

  @override
  String get homeSyncOfflineLocalEmpty =>
      'सिंक अभी उपलब्ध नहीं है। आपकी स्पेस सेटिंग बनी हुई हैं—आप चलाने के लिए कोई स्थानीय वीडियो फ़ाइल खोल सकते हैं।';

  @override
  String get librarySearchNoResultsHint =>
      'कोई दूसरा कीवर्ड आज़माएँ या अपनी लाइब्रेरी ब्राउज़ करने के लिए खोज मिटाएँ।';

  @override
  String get libraryBrowseAllMovies => 'सभी फ़िल्में';

  @override
  String get libraryBrowseAllShows => 'सभी टीवी शो';

  @override
  String get libraryBrowseUnwatched => 'अनदेखे';

  @override
  String get libraryBrowseByGenre => 'शैली के अनुसार';

  @override
  String get libraryBrowseByYear => 'साल के अनुसार';

  @override
  String get libraryBrowseSearch => 'खोजें';

  @override
  String get libraryBrowseByScore => 'रेटिंग के अनुसार';

  @override
  String get libraryBrowseByAge => 'उम्र रेटिंग के अनुसार';

  @override
  String get libraryBrowseAllAges => 'सभी उम्र के लिए';

  @override
  String get librarySearchClear => 'खोज मिटाएँ';

  @override
  String get detailPlayFromBeginning => 'शुरू से चलाएँ';

  @override
  String get extDownloadConfirmTitle => 'डाउनलोड टास्क की पुष्टि करें';

  @override
  String get extDownloadTargetVideo => 'चुना गया वीडियो';

  @override
  String get extDownloadSummary => 'टास्क का सारांश';

  @override
  String get extDownloadSubmit => 'डाउनलोड शुरू करें';

  @override
  String get extDownloadCreateFailed =>
      'डाउनलोड टास्क नहीं बन सका। सेटिंग जाँचें और फिर कोशिश करें।';

  @override
  String get extStatusNeedsAuth => 'अनुमति ज़रूरी है';

  @override
  String get extStatusConnectFailed => 'कनेक्ट नहीं हो सका';

  @override
  String get extStatusUnknown => 'स्थिति का पता नहीं';

  @override
  String get aiToolsExpandDetails => 'AI टूल की विस्तृत जानकारी दिखाएँ';

  @override
  String get aiToolsCollapseDetails => 'AI टूल की विस्तृत जानकारी छिपाएँ';

  @override
  String detailViewAllSeasonEpisodes(String season, int count) {
    return '$season के सभी $count एपिसोड देखें';
  }

  @override
  String get aiTestBeforeSaveHint =>
      'आप पहले कनेक्शन जाँच सकते हैं। जाँच से सेटिंग अपने-आप सेव नहीं होतीं—लागू करने के लिए “सेव करें” पर टैप करें।';

  @override
  String get statusConnectionUnverified => 'कनेक्शन की पुष्टि नहीं हुई';

  @override
  String get diagSourceNotVerified =>
      'अभी जाँच नहीं हुई · कनेक्शन जाँचने के लिए “जाँचें” पर टैप करें';

  @override
  String get diagSourceNotVerifiedRemote =>
      'अभी जाँच नहीं हुई · रिमोट और क्लाउड स्रोतों का नतीजा अगली बार ऐक्सेस करने पर दर्ज होगा';

  @override
  String get diagSourceLastOk =>
      'पिछला ऐक्सेस सफल रहा · इस बार फिर से जाँच नहीं हुई';

  @override
  String get diagSourceLastFailed =>
      'पिछली बार कनेक्ट नहीं हो सका · दोबारा जाँचने के लिए “जाँचें” पर टैप करें';

  @override
  String diagBatchVerifySummary(int healthy, int issues) {
    return 'सभी स्रोतों की पिछली जाँच: $healthy ठीक, $issues में समस्या';
  }

  @override
  String get plPrefBack => 'पीछे जाने की अवधि';

  @override
  String get plPrefForward => 'आगे जाने की अवधि';

  @override
  String get plPrefDoubleTap => 'बाईं या दाईं ओर डबल-टैप';

  @override
  String get plPrefSameAsButtons => 'बटन जितना ही';

  @override
  String get plPrefSwipe => 'वीडियो पर स्वाइप';

  @override
  String get plPrefNormalizeLoudness => 'आवाज़ अपने-आप बराबर करें';

  @override
  String get plPrefNormalizeLoudnessHint =>
      'विश्लेषण के बाद समर्थित ऑडियो ट्रैक लगभग एक जैसी आवाज़ में सुनाई देते हैं।';

  @override
  String get plVolumeLeveling => 'आवाज़ बराबर करना';

  @override
  String get plVolumeLevelingStandard => 'मानक';

  @override
  String get plVolumeLevelingStrong => 'ज़्यादा';

  @override
  String get plVolumeLevelingHint =>
      'रात में देखने के लिए धीमे संवाद तेज़ करता है और अचानक आने वाली तेज़ आवाज़ें कम करता है। संगीत और ऑडियो पासथ्रू में अपने-आप रुक जाता है।';

  @override
  String get plVolumeLevelingBypassed =>
      'संगीत या ऑडियो पासथ्रू के लिए रुका हुआ है।';

  @override
  String get plPrefSwipeHint =>
      'वीडियो आगे-पीछे करने के लिए दाएँ-बाएँ, चमक और आवाज़ के लिए ऊपर-नीचे स्वाइप करें। बंद होने पर टाइमलाइन और डिवाइस के अपने कंट्रोल इस्तेमाल करें।';

  @override
  String get plPrefBoost => 'तेज़ चलाने के लिए वीडियो दबाए रखें';

  @override
  String get plPrefBoostTv => 'तेज़ चलाने के लिए OK दबाए रखें';

  @override
  String get plPrefBoostHint =>
      'छोड़ने पर सामान्य गति लौट आती है। गति बटन दोनों हाल में काम करता है।';

  @override
  String get plPrefWindowControls => 'विंडो में कंट्रोल';

  @override
  String get plPrefFullscreenControls => 'फ़ुल स्क्रीन में कंट्रोल';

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
      'कंट्रोल छिपे होने पर वीडियो के नीचे दिखती है।';

  @override
  String get plPrefClickPause => 'रोकने या चलाने के लिए वीडियो पर क्लिक';

  @override
  String get plPrefClickPauseHint =>
      'बंद होने पर क्लिक करने से कंट्रोल दिखते या छिपते हैं।';

  @override
  String get plPrefDigitSeek => 'नंबर कुंजियों से आगे-पीछे जाएँ';

  @override
  String get plPrefDigitSeekHint => '0–9 वीडियो के 0% – 90% पर ले जाते हैं।';

  @override
  String get plPrefResumeRewind => 'फिर से शुरू करने पर पीछे जाएँ';

  @override
  String get plPrefResumeRewindHint =>
      'देखने के इतिहास से जारी रखने पर वीडियो पिछली जगह से थोड़ा पहले शुरू होता है। पॉज़ के बाद चलाने पर लागू नहीं।';

  @override
  String get plPrefHideDelay => 'कंट्रोल छिपाने का समय';

  @override
  String get plPrefTvDirect => 'प्लेबैक सीधे कंट्रोल करें';

  @override
  String get plPrefTvDirectHint =>
      'कंट्रोल छिपे होने पर बायाँ और दायाँ बटन पीछे-आगे ले जाते हैं और OK रोकता या चलाता है। बंद होने पर ये बटन पहले कंट्रोल दिखाते हैं।';

  @override
  String get plPrefTvFastJump => 'तेज़ी से आगे-पीछे जाने की अवधि';

  @override
  String get plPrefTvFastJumpHint =>
      'बायाँ या दायाँ बटन दबाए रखने पर हर बार इतना आगे-पीछे जाता है; रिमोट के रिवाइंड और फ़ास्ट-फ़ॉरवर्ड बटन पर भी यही लागू होता है।';

  @override
  String get plPrefResetMessage =>
      'सिर्फ़ इस पेज के प्लेबैक कंट्रोल रीसेट होंगे। सबटाइटल और दूसरी सेटिंग नहीं बदलेंगी।';

  @override
  String get plChapters => 'चैप्टर';

  @override
  String plChapterNumber(int number) {
    return 'चैप्टर $number';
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
  String get plEnhancement => 'पिक्चर क्वालिटी बेहतर करें';

  @override
  String get plEnhancementStandard => 'मानक';

  @override
  String get plEnhancementMovie => 'अपस्केलिंग (फ़िल्म)';

  @override
  String get plEnhancementAnime => 'अपस्केलिंग (ऐनिमेशन)';

  @override
  String get plEnhancementHint =>
      'SDR वीडियो के लिए। अपस्केलिंग ज़्यादा बैटरी लेती है। वीडियो रुक-रुक कर चलने पर हल्का मोड इस्तेमाल होता है।';

  @override
  String get plEnhancementHintTv =>
      'SDR वीडियो के लिए। वीडियो रुक-रुक कर चलने पर हल्का मोड इस्तेमाल होता है।';

  @override
  String get plEnhancementOffNote => 'मूल तस्वीर';

  @override
  String get plEnhancementStandardNote =>
      'ज़्यादा साफ़ तस्वीर, रंगों की धारियाँ कम';

  @override
  String get plEnhancementMovieNote =>
      'कम रिज़ॉल्यूशन वाली फ़िल्में और सीरीज़ ज़्यादा साफ़';

  @override
  String get plEnhancementAnimeNote => 'साफ़ रेखाएँ, ऐनिमेशन के लिए सही';

  @override
  String get plEnhancementInUse => 'इस्तेमाल में';

  @override
  String get plEnhancementHdr => 'यह HDR वीडियो है, इसकी मूल तस्वीर रखी गई है।';

  @override
  String plEnhancementTooSlow(String mode) {
    return 'वीडियो रुक-रुक कर चल रहा था, इसलिए “$mode” इस्तेमाल में है। फिर से आज़माने के लिए दोबारा चुनें।';
  }

  @override
  String get plEnhancementTooSlowOff =>
      'वीडियो रुक-रुक कर चल रहा था, इसलिए बंद किया गया। फिर से आज़माने के लिए दोबारा चुनें।';

  @override
  String plEnhancementLowered(String mode) {
    return 'वीडियो रुक-रुक कर चल रहा था। पिक्चर क्वालिटी अब “$mode” पर है';
  }

  @override
  String get plEnhancementLoweredOff =>
      'वीडियो रुक-रुक कर चल रहा था। पिक्चर क्वालिटी सुधार बंद किया गया';

  @override
  String plEnhancementReduced(String chosen, String active) {
    return '$chosen, घटाकर $active किया गया';
  }

  @override
  String get plEnhancementUnsupported => 'इस वीडियो के लिए उपलब्ध नहीं';

  @override
  String get plEnhancementNoGpu => 'ग्राफ़िक्स एक्सेलरेशन ज़रूरी है';

  @override
  String get plHighlights => 'HDR हाइलाइट';

  @override
  String get plHighlightsHint =>
      'SDR वीडियो में लैंप, सूरज और चमक को ज़्यादा चमकीला दिखाता है। स्क्रीन की चमक ज़्यादा होने पर असर कम होता है; ज़्यादा बैटरी लेता है।';

  @override
  String get plSmoothMotion => 'स्मूद मोशन';

  @override
  String get plSmoothMotionHint =>
      '24 और 30 fps वीडियो की गति को ज़्यादा स्मूद बनाता है, स्पष्टता नहीं बढ़ाता। तेज़ दृश्यों में कमियाँ दिख सकती हैं; बैटरी ज़्यादा खर्च होती है।';

  @override
  String get plSmoothMotionDownload => 'स्मूद मोशन मॉडल डाउनलोड करें?';

  @override
  String plSmoothMotionDownloadMessage(String size) {
    return '$size, एक बार डाउनलोड होता है और फिर ऑफ़लाइन उपलब्ध रहता है।';
  }

  @override
  String get plSmoothMotionDownloadConfirm => 'डाउनलोड करके चालू करें';

  @override
  String plSmoothMotionDownloading(String percent) {
    return 'डाउनलोड हो रहा है $percent%';
  }

  @override
  String get plSmoothMotionCancelHint => 'डाउनलोड रद्द करने के लिए टैप करें।';

  @override
  String get plSmoothMotionStarting => 'शुरू हो रहा है';

  @override
  String get plSmoothMotionNotNeeded => 'इस वीडियो के लिए ज़रूरी नहीं';

  @override
  String get plSmoothMotionPaused => 'तेज़ प्लेबैक के दौरान रुका हुआ';

  @override
  String get plSmoothMotionUnsupported => 'इस वीडियो के लिए उपलब्ध नहीं';

  @override
  String get plSmoothMotionTooSlow => 'रुका हुआ: डिवाइस बहुत धीमा है';

  @override
  String get plSmoothMotionFailed => 'शुरू नहीं हो सका';

  @override
  String get plSmoothMotionModel => 'स्मूद मोशन मॉडल';

  @override
  String get plSmoothMotionModelRemove =>
      'इससे स्मूद मोशन बंद हो जाएगा। दोबारा चालू करने पर मॉडल फिर से डाउनलोड होगा।';

  @override
  String get plDeinterlace => 'डीइंटरलेसिंग';

  @override
  String get plDeinterlaceAuto => 'अपने-आप';

  @override
  String get plPreviousChapter => 'पिछला चैप्टर';

  @override
  String get plNextChapter => 'अगला चैप्टर';

  @override
  String get plEpisodes => 'एपिसोड';

  @override
  String get plPreviousEpisode => 'पिछला एपिसोड';

  @override
  String get plNextEpisode => 'अगला एपिसोड';

  @override
  String get plListSearch => 'खोजें';

  @override
  String get plListNoMatch => 'कोई नतीजा नहीं';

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
    return '$key यहाँ इस्तेमाल नहीं हो सकती। कुंजी नहीं बदली गई।';
  }

  @override
  String get plKeyResetMessage =>
      'प्लेयर के सभी कमांड को उनकी मूल कुंजियाँ वापस मिलेंगी। दूसरी सेटिंग नहीं बदलेंगी।';

  @override
  String get onlineSubtitles => 'ऑनलाइन सबटाइटल';

  @override
  String get openSubtitlesTitle => 'ऑनलाइन सबटाइटल (OpenSubtitles)';

  @override
  String get openSubtitlesSummary =>
      'OpenSubtitles.com से सबटाइटल खोजें और डाउनलोड करें';

  @override
  String get openSubtitlesCloudHint =>
      'बिना API कुंजी के तुरंत इस्तेमाल करें। मुफ़्त डाउनलोड का कोटा साझा है और सीमित हो सकता है।';

  @override
  String get openSubtitlesLocalHint =>
      'सीधे कनेक्ट करने के लिए अपनी OpenSubtitles.com API कुंजी इस्तेमाल करें।';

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
      'ऊपर कंज्यूमर API कुंजी पेस्ट करें और “जाँचें और सेव करें” पर टैप करें।';

  @override
  String get openSubtitlesForgetKey => 'सेव की गई API कुंजी हटाएँ';

  @override
  String get openSubtitlesSearchHint => 'शीर्षक से सबटाइटल खोजें';

  @override
  String get openSubtitlesAllLanguages => 'सभी';

  @override
  String get openSubtitlesEmpty => 'कोई मेल खाने वाला सबटाइटल नहीं मिला।';

  @override
  String get errOpenSubtitlesKeyRequired =>
      'पहले OpenSubtitles API कुंजी डालें।';

  @override
  String get errOpenSubtitlesAuth =>
      'OpenSubtitles ने यह API कुंजी स्वीकार नहीं की।';

  @override
  String get errOpenSubtitlesNotFound =>
      'OpenSubtitles पर यह सबटाइटल नहीं मिला।';

  @override
  String get errOpenSubtitlesQuotaExceeded =>
      'OpenSubtitles की आज की डाउनलोड सीमा पूरी हो गई है। बाद में फिर कोशिश करें या सेटिंग में अपनी API कुंजी जोड़ें।';

  @override
  String get errOpenSubtitlesRateLimited =>
      'OpenSubtitles पर बहुत ज़्यादा अनुरोध हो गए हैं। थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get errOpenSubtitlesUnavailable => 'OpenSubtitles अभी उपलब्ध नहीं है।';

  @override
  String get sourceVoiceFill => 'बोलकर भरें';

  @override
  String get sourceVoiceFillHint =>
      'पता, उपयोगकर्ता नाम और पासवर्ड बोलें, फिर कनेक्ट करने से पहले जाँच लें';

  @override
  String get sourceVoiceExample =>
      'प्रकार, पता, उपयोगकर्ता नाम और पासवर्ड बोलें, जैसे: “Jellyfin, पता 192.168.1.10, पोर्ट 8096, उपयोगकर्ता नाम admin, पासवर्ड a b c 1 2 3”।';

  @override
  String get sourceVoiceCloudNotice =>
      'ऐसी जानकारी में अंक, अक्षर और चिह्न मिले होते हैं, इसलिए इसे क्लाउड का स्पीच मॉडल पहचानता है। “ठीक है” पर टैप करते ही रिकॉर्डिंग शुरू हो जाती है। रिकॉर्डिंग पहचान के लिए OpenPlayX से होकर Microsoft Azure को भेजी जाती है; OpenPlayX न रिकॉर्डिंग रखता है, न नतीजा। आप पासवर्ड छोड़कर बाकी जानकारी बोल सकते हैं या “रद्द करें” पर टैप करके फ़ॉर्म खुद भर सकते हैं।';

  @override
  String get sourceVoiceConfirm => 'ठीक है';

  @override
  String get sourceVoiceFinish => 'बोल लिया';

  @override
  String get sourceVoiceSpellHint =>
      'उपयोगकर्ता नाम और पासवर्ड एक-एक अक्षर करके बोलें, जैसे “बड़ा K, हैश, 3”।';

  @override
  String get sourceVoiceRecognizing => 'पहचाना जा रहा है…';

  @override
  String get sourceVoiceFilled =>
      'जो सुना गया, वह भर दिया गया है। कनेक्ट करने से पहले जाँच लें, खासकर उपयोगकर्ता नाम और पासवर्ड।';

  @override
  String get sourceVoiceNothingHeard =>
      'भरने लायक कुछ सुनाई नहीं दिया। फिर से बोलें या फ़ॉर्म खुद भरें।';

  @override
  String get sourceVoiceUnavailable =>
      'आवाज़ की पहचान अभी उपलब्ध नहीं है। बाद में फिर कोशिश करें या फ़ॉर्म खुद भरें।';

  @override
  String get sourceVoiceQuotaExceeded =>
      'आज के लिए आवाज़ की पहचान की सीमा पूरी हो गई है। कल फिर कोशिश करें या फ़ॉर्म खुद भरें।';

  @override
  String get sourceVoiceFailed =>
      'पहचान नहीं हो सकी। नेटवर्क जाँचकर फिर कोशिश करें, या फ़ॉर्म खुद भरें।';

  @override
  String get sourceVoiceChooseType =>
      'आपकी जानकारी दर्ज कर ली गई है। स्रोत का प्रकार चुनें, यह उसके फ़ॉर्म में भर दी जाएगी।';

  @override
  String get pluginMetadataBangumiSummary => 'एनीमे और शो';

  @override
  String get plgBangumiInstance => 'Bangumi पब्लिक API';

  @override
  String get catBangumiSummary => 'Bangumi से एनीमे और शो मेटाडेटा खोजें';

  @override
  String get catBangumiToggle =>
      'बिल्ट-इन सार्वजनिक सेवा; ऐक्सेस टोकन ज़रूरी नहीं है। अपने-आप खोजने के लिए अभी अलग से कोई स्विच नहीं है।';

  @override
  String get catBangumiData =>
      'खोज में सिर्फ़ पहचाना गया शीर्षक और साल Bangumi को भेजा जाता है, फ़ाइल की सामग्री कभी नहीं।';

  @override
  String get catBangumiCap => 'मेटाडेटा खोजें';

  @override
  String get catBangumiCapDesc =>
      'एनीमे और एपिसोड का मेटाडेटा खोजें और मिलान करें; मेटाडेटा लिखने का काम ऐप करता है';

  @override
  String get serverMetadataPriority => 'मीडिया सर्वर जानकारी स्रोत';

  @override
  String get serverMetadataPriorityDescription =>
      'चुनें कि Jellyfin, Emby और Plex पहले सर्वर के पोस्टर व विवरण दिखाएँ या डिवाइस पर पहचानें।';

  @override
  String get serverMetadataPriorityServer => 'सर्वर की जानकारी पहले';

  @override
  String get serverMetadataPriorityApp => 'डिवाइस पर पहचान पहले';

  @override
  String get serverMetadataFallback => 'अधूरी जानकारी अपने आप भरें';

  @override
  String get serverMetadataFallbackDescription =>
      'सर्वर पर पोस्टर, विवरण, रेटिंग या कलाकार न होने पर अपने आप ऑनलाइन भरें।';

  @override
  String get scrapePolicySection => 'प्राप्ति नीति';

  @override
  String get scrapeStorageSection => 'स्टोरेज प्रबंधन';

  @override
  String get autoFetchMediaInfo =>
      'मीडिया जानकारी स्वचालित रूप से प्राप्त करें';

  @override
  String get autoFetchMediaInfoDescription =>
      'फ़िल्मों और टीवी शो के पोस्टर, सारांश और विवरण स्वचालित रूप से मिलाएँ।';

  @override
  String get serverMetadataFallbackPausedByGlobal =>
      'वैश्विक प्राप्ति बंद रहने पर स्वचालित पूरक रुका रहता है।';

  @override
  String get autoFetchPausedTitle => 'स्वचालित प्राप्ति बंद है';

  @override
  String get autoFetchPausedDescription =>
      'सभी सर्वर और फ़ाइल स्रोतों के लिए स्वचालित मिलान रुका हुआ है। मौजूदा जानकारी, सर्वर मेटाडेटा, मैन्युअल मिलान और प्लेबैक प्रभावित नहीं होते।';

  @override
  String get autoMatchMedia => 'मीडिया स्वचालित रूप से मिलाएँ';

  @override
  String get autoMatchOffInSettings => 'सेटिंग्स में बंद';

  @override
  String get autoMatchOffForServer => 'इस सर्वर के लिए बंद';

  @override
  String get autoMatchOffStatus => 'ऑटो-मैच बंद';

  @override
  String get cloudPhoneSignIn => 'फ़ोन से साइन इन करें';

  @override
  String get cloudPhoneSignInHint => 'साइन इन करने के लिए फ़ोन से स्कैन करें';

  @override
  String get cloudPhoneFooter =>
      'फ़ाइलें सिर्फ़ पढ़ी जाती हैं। साइन-इन की जानकारी सिर्फ़ इस टीवी के लिए एन्क्रिप्ट होती है और फ़ोन या स्पेस में नहीं रखी जाती।';

  @override
  String get cloudPhoneBadgeScan => 'स्कैन का इंतज़ार';

  @override
  String get cloudPhoneBadgeSignIn => 'साइन-इन का इंतज़ार';

  @override
  String get cloudPhoneBadgePreparing => 'तैयारी हो रही है';

  @override
  String get cloudPhoneTitle => 'फ़ोन पर साइन-इन पूरा करें';

  @override
  String get cloudPhoneStepOpen => 'फ़ोन पर OpenPlayX में “सेटिंग” खोलें';

  @override
  String get cloudPhoneStepScan =>
      'ऊपर दिए स्कैन आइकॉन पर टैप करके यह QR कोड स्कैन करें';

  @override
  String cloudPhoneStepSignIn(String service) {
    return 'फ़ोन पर दिए निर्देशों से $service में साइन इन करें';
  }

  @override
  String get cloudPhoneCodeHint =>
      'या स्कैन पेज पर “पेयरिंग कोड डालें” पर टैप करें';

  @override
  String cloudPhoneExpiresIn(String remaining) {
    return 'QR कोड $remaining में खत्म होगा';
  }

  @override
  String get cloudPhoneConnected => 'फ़ोन जुड़ गया है। फ़ोन पर आगे बढ़ें';

  @override
  String cloudPhoneConnectedHint(String service) {
    return '$service में तभी साइन इन करें जब फ़ोन पर यही सुरक्षा कोड दिखे। इसके बाद यह स्क्रीन अपने-आप आगे बढ़ेगी।';
  }

  @override
  String get cloudPhonePreparing => 'QR कोड बनाया जा रहा है…';

  @override
  String get cloudPhonePreparingHint => 'इसमें बस कुछ सेकंड लगेंगे।';

  @override
  String get cloudPhoneSpaceTitle =>
      'पहले टीवी और फ़ोन को एक ही स्पेस में जोड़ें';

  @override
  String cloudPhoneSpaceHint(String service) {
    return 'जुड़ने के बाद आप $service में साइन इन करने के लिए यहीं लौटेंगे।';
  }

  @override
  String get cloudPhoneSpaceJoin => 'फ़ोन के स्पेस से जुड़ें';

  @override
  String get cloudPhoneSpaceFooter =>
      'अभी कोई स्पेस नहीं है? फ़ोन पर “सेटिंग → शेयरिंग और सिंक” में बनाएँ। ईमेल की ज़रूरत नहीं।';

  @override
  String get cloudPhoneExpired => 'QR कोड की समय-सीमा खत्म हो गई';

  @override
  String get cloudPhoneExpiredHint =>
      'सुरक्षा के लिए QR कोड सिर्फ़ 10 मिनट तक काम करता है।';

  @override
  String get cloudPhoneRegenerate => 'नया QR कोड बनाएँ';

  @override
  String get cloudPhoneRejected => 'फ़ोन पर यह साइन-इन अस्वीकार किया गया';

  @override
  String get cloudPhoneRejectedHint =>
      'अगर यह गलती से हुआ, तो नया QR कोड बनाकर फिर कोशिश करें।';

  @override
  String get cloudPhoneFailed => 'अभी QR कोड नहीं बन सका';

  @override
  String get cloudPhoneFailedHint =>
      'टीवी का नेटवर्क कनेक्शन जाँचें, फिर दोबारा कोशिश करें।';

  @override
  String get cloudSourceSignInNeeded => 'साइन-इन ज़रूरी';

  @override
  String get cloudSourceSignInNeededHint =>
      'आपके स्पेस से। देखने के लिए इस टीवी पर साइन इन करें';

  @override
  String get cloudSourceReauthorize => 'फिर से अनुमति ज़रूरी';

  @override
  String get cloudSourceReauthorizeHint =>
      'अनुमति खत्म हो गई है या वापस ले ली गई है';

  @override
  String get tvSignInTitle => 'टीवी के लिए क्लाउड ड्राइव में साइन इन करें';

  @override
  String get tvSignInScanHint =>
      'कैमरा टीवी के QR कोड पर रखें। टीवी पर Google Drive या Dropbox चुनें, फिर “फ़ोन से साइन इन करें” चुनें।';

  @override
  String get tvSignInEnterCode => 'पेयरिंग कोड डालें';

  @override
  String get tvSignInCodeHelp =>
      'टीवी पर दिख रहा 10 अक्षरों का कोड डालें। बड़े-छोटे अक्षर से फ़र्क नहीं पड़ता।';

  @override
  String get tvSignInCodeNext => 'आगे: जानकारी जाँचें';

  @override
  String get tvSignInCodeInvalid =>
      'कोड गलत है या उसकी समय-सीमा खत्म हो गई है। टीवी से मिलाएँ या वहाँ नया कोड बनाएँ।';

  @override
  String tvSignInBrand(String brand) {
    return '$brand टीवी';
  }

  @override
  String get tvSignInSameSpace => 'इस डिवाइस वाले स्पेस में';

  @override
  String get tvSignInDrive => 'क्लाउड ड्राइव';

  @override
  String get tvSignInSafety => 'सुरक्षा कोड';

  @override
  String tvSignInSafetyHint(String code) {
    return 'तभी आगे बढ़ें जब टीवी पर भी $code दिखे, वरना अस्वीकार करें।';
  }

  @override
  String get tvSignInOnlyTv => 'सिर्फ़ इस टीवी के लिए';

  @override
  String tvSignInOnlyTvHint(String name) {
    return 'साइन-इन की जानकारी एन्क्रिप्ट होकर $name को मिलती है। इसे न यह डिवाइस रखता है, न स्पेस।';
  }

  @override
  String get tvSignInReadOnly => 'सिर्फ़ फ़ाइलें पढ़ना';

  @override
  String get tvSignInReadOnlyHint =>
      'OpenPlayX ड्राइव में कुछ भी बदलता या मिटाता नहीं है।';

  @override
  String tvSignInAction(String service) {
    return '$service में साइन इन करें';
  }

  @override
  String tvSignInDelivering(String name) {
    return '$name को भेजा जा रहा है…';
  }

  @override
  String get tvSignInDeliveringHint => 'OpenPlayX खुला रखें।';

  @override
  String tvSignInDone(String name, String service) {
    return '$name पर $service में साइन-इन हो गया';
  }

  @override
  String get tvSignInDoneHint => 'अब टीवी पर वह फ़ोल्डर चुनें जिसे देखना है।';

  @override
  String get tvSignInFinish => 'हो गया';

  @override
  String get tvSignInOtherSpace => 'यह डिवाइस और टीवी एक ही स्पेस में नहीं हैं';

  @override
  String get tvSignInOtherSpaceHint =>
      'टीवी वाले स्पेस के फ़ोन से स्कैन करें, या पहले इस डिवाइस को उस स्पेस में जोड़ें।';

  @override
  String get tvSignInOpenSpace => 'शेयरिंग और सिंक खोलें';

  @override
  String tvSignInUnfinished(String service) {
    return '$service में साइन-इन पूरा नहीं हुआ';
  }

  @override
  String get tvSignInUnfinishedHint =>
      'टीवी अब भी इंतज़ार कर रहा है, आप फिर कोशिश कर सकते हैं।';

  @override
  String get tvSignInAgain => 'फिर से साइन इन करें';

  @override
  String get tvSignInExpired => 'टीवी के QR कोड की समय-सीमा खत्म हो गई';

  @override
  String get tvSignInExpiredHint =>
      'टीवी पर “नया QR कोड बनाएँ” चुनें, फिर दोबारा स्कैन करें।';

  @override
  String get tvSignInRescan => 'फिर से स्कैन करें';

  @override
  String get tvSignInOtherAccount => 'आपने दूसरे खाते से साइन इन किया है';

  @override
  String tvSignInOtherAccountHint(String current, String previous) {
    return 'टीवी पर $previous था, इस बार $current है। नए खाते के साथ टीवी पर फ़ोल्डर फिर से चुनना होगा।';
  }

  @override
  String get tvSignInKeepAccount => 'पुराना खाता इस्तेमाल करें';

  @override
  String get tvSignInUseAccount => 'नया खाता इस्तेमाल करें';

  @override
  String tvSignInUndelivered(String name) {
    return '$name को नहीं भेजा जा सका';
  }

  @override
  String get tvSignInUndeliveredHint =>
      'इस डिवाइस और टीवी का नेटवर्क जाँचें। दोबारा कोशिश करने पर फिर साइन इन नहीं करना होगा।';

  @override
  String get tvSignInLookupFailed => 'अभी टीवी से कनेक्ट नहीं हो सका';

  @override
  String get tvSignInLookupFailedHint =>
      'इस डिवाइस का नेटवर्क कनेक्शन जाँचें, फिर दोबारा कोशिश करें।';

  @override
  String get recordDelete => 'देखने का इतिहास हटाएं';

  @override
  String get recordDeleteSeries => 'पूरी सीरीज़ के देखने का इतिहास हटाएं';

  @override
  String recordDeleteTitle(String title) {
    return '“$title” के देखने का इतिहास हटाएं?';
  }

  @override
  String get recordDeleteBody =>
      'प्रगति और देखे जाने का निशान हट जाएगा और अगली बार शुरुआत से चलेगा। इसे वापस नहीं लाया जा सकता।';

  @override
  String recordDeleteSeriesBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count एपिसोड की प्रगति और देखे जाने के निशान हट जाएंगे। इन्हें वापस नहीं लाया जा सकता।',
      one:
          '$count एपिसोड की प्रगति और देखे जाने का निशान हट जाएगा। इसे वापस नहीं लाया जा सकता।',
    );
    return '$_temp0';
  }

  @override
  String recordReachAll(String servers) {
    return 'उसी वॉच ग्रुप के दूसरे डिवाइस और $servers से भी हटेगा। वीडियो फ़ाइलें बनी रहेंगी।';
  }

  @override
  String get recordReachDevices =>
      'उसी वॉच ग्रुप के दूसरे डिवाइस से भी हटेगा। वीडियो फ़ाइलें बनी रहेंगी।';

  @override
  String recordReachServers(String servers) {
    return '$servers से भी हटेगा। वीडियो फ़ाइलें बनी रहेंगी।';
  }

  @override
  String get recordReachLocal => 'वीडियो फ़ाइलें बनी रहेंगी।';

  @override
  String get recordStartsOver => 'अगली बार शुरुआत से चलेगा।';

  @override
  String recordDeleted(String title) {
    return '“$title” के देखने का इतिहास हटाया गया';
  }

  @override
  String get recordDeleteFailed =>
      'हटाया नहीं जा सका। देखने का इतिहास वैसा ही है।';

  @override
  String get recordUndo => 'वापस लाएं';

  @override
  String get recordUndoTooLate => 'अब वापस नहीं लाया जा सकता';

  @override
  String recordPosition(String time) {
    return '$time तक देखा';
  }

  @override
  String get recordLastWatched => 'पिछली बार देखा';

  @override
  String get recordHistory => 'पहले देखे गए हिस्से';

  @override
  String get recordStarted => 'अधूरे देखे';

  @override
  String recordTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count टाइटल',
      one: '$count टाइटल',
    );
    return '$_temp0';
  }

  @override
  String get recordClearAlso => 'इनसे भी हटेगा';

  @override
  String recordClearGroup(String name) {
    return 'वॉच ग्रुप “$name”';
  }

  @override
  String recordClearDevices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डिवाइस देखने का यह इतिहास साझा करते हैं',
      one: '$count डिवाइस देखने का यह इतिहास इस्तेमाल करता है',
    );
    return '$_temp0';
  }

  @override
  String get recordClearServers =>
      'मिलते-जुलते टाइटल बिना देखे हो जाएंगे और प्रगति हट जाएगी';

  @override
  String recordClearWaiting(String servers) {
    return '$servers से अभी कनेक्ट नहीं हो पा रहा। कनेक्शन लौटने पर हटाना जारी रहेगा।';
  }

  @override
  String get recordClearAll => 'देखने का पूरा इतिहास हटाएं';

  @override
  String get recordClearAllAction => 'सब हटाएं';

  @override
  String recordClearBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count टाइटल की प्रगति, देखे जाने के निशान और पहले देखे गए हिस्से हट जाएंगे। इन्हें वापस नहीं लाया जा सकता।',
      one:
          '$count टाइटल की प्रगति, देखे जाने का निशान और पहले देखे गए हिस्से हट जाएंगे। इसे वापस नहीं लाया जा सकता।',
    );
    return '$_temp0';
  }

  @override
  String get recordClearing => 'हटाया जा रहा है…';

  @override
  String get recordCleared => 'देखने का पूरा इतिहास हटा दिया गया';

  @override
  String get recordClearFailed =>
      'हटाया नहीं जा सका। देखने का इतिहास वैसा ही है।';

  @override
  String get recordClearNote =>
      'सिर्फ़ प्रगति, देखे जाने के निशान और पहले देखे गए हिस्से हटते हैं। वीडियो फ़ाइलें, सोर्स और टाइटल की जानकारी बनी रहती है।';

  @override
  String get recordMoreHint => 'ज़्यादा विकल्पों के लिए OK दबाए रखें';

  @override
  String get recordClearAllTitle => 'देखने का पूरा इतिहास हटाएं?';
}
