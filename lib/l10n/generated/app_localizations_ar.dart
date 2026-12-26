// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get home => 'الرئيسية';

  @override
  String get library => 'المكتبة';

  @override
  String get sources => 'المصادر';

  @override
  String get plugins => 'اسأل';

  @override
  String get settingsPlugins => 'الإضافات';

  @override
  String get pluginPresetBadge => 'إعداد مسبق';

  @override
  String get pluginLocalBadge => 'محلي';

  @override
  String get pluginCustomBadge => 'مخصّص';

  @override
  String get pluginSubtitleRecognition => 'إنشاء الترجمة النصية';

  @override
  String get pluginMetadataLookup => 'البحث عن معلومات الوسائط';

  @override
  String get pluginMetadataExtraction => 'استخراج معلومات الأفلام والمسلسلات';

  @override
  String get pluginWebExploration => 'البحث في الويب';

  @override
  String get pluginMediaProcessing => 'معالجة الوسائط';

  @override
  String get pluginAskModel => 'نموذج المحادثة';

  @override
  String get pluginAskVoiceInput => 'الإدخال الصوتي';

  @override
  String get pluginCustomPlugins => 'ملحقات MCP';

  @override
  String get pluginCustomPluginsHint =>
      'اربط خدمات مخصّصة عبر بروتوكول MCP لعرض أدوات الذكاء الاصطناعي التي توفرها.';

  @override
  String get pluginConnectMcp => 'إضافة خدمة MCP';

  @override
  String get pluginAiAndVoiceSection => 'الذكاء الاصطناعي والصوت';

  @override
  String get pluginAiAndVoiceTitle => 'محادثة الذكاء الاصطناعي والإدخال الصوتي';

  @override
  String get pluginAiAndVoiceSummary => 'نموذج اللغة والإدخال الصوتي';

  @override
  String get pluginRecognitionSummary =>
      'تحويل الكلام في الفيديو إلى ترجمة نصية';

  @override
  String get pluginMetadataSection => 'معلومات الوسائط';

  @override
  String get pluginMetadataOnline => 'بيانات وصفية عبر الإنترنت';

  @override
  String get pluginMetadataLocal => 'بيانات وصفية محلية';

  @override
  String get pluginMetadataFooter => 'يغطي كل مزوّد أنواعًا مختلفة من الوسائط.';

  @override
  String get pluginMetadataTmdbSummary => 'الأفلام والمسلسلات';

  @override
  String get pluginMetadataNfoSummary =>
      'قراءة ملفات NFO الموجودة بجانب ملفات الوسائط';

  @override
  String get pluginNetworkSection => 'الشبكة والملحقات';

  @override
  String get pluginWebSummary => 'البحث في الويب للذكاء الاصطناعي';

  @override
  String get pluginWebServiceSection => 'خدمة البحث';

  @override
  String get pluginWebCustomTitle => 'إعداد Tavily مخصّص';

  @override
  String get pluginWebCustomSummary => 'أدخل مفتاح API لخدمة Tavily';

  @override
  String get pluginMcpEmptyTitle => 'لا توجد اتصالات بعد';

  @override
  String get pluginMcpEmptySummary =>
      'اربط الأدوات والخدمات الخارجية بمساعد الذكاء الاصطناعي.';

  @override
  String get pluginMcpTrustFooter =>
      'اتصل بالخدمات التي تثق بها فقط. يمكنك إدارة الأدوات والأذونات بعد الاتصال.';

  @override
  String get pluginMcpServicesTitle => 'الخدمات المتصلة';

  @override
  String pluginMcpServiceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خدمة متصلة',
      few: '$count خدمات متصلة',
      two: 'خدمتان متصلتان',
      one: 'خدمة واحدة متصلة',
    );
    return '$_temp0';
  }

  @override
  String get pluginMediaSources => 'مصادر الوسائط';

  @override
  String get pluginSourcesSummary => 'إدارة مصادر الوسائط الحالية';

  @override
  String get pluginMediaProcessingSummary => 'FFmpeg · على الجهاز';

  @override
  String get pluginLanguageModelSection => 'نموذج اللغة';

  @override
  String get pluginVoiceInputSection => 'الإدخال الصوتي';

  @override
  String get pluginCurrentSelection => 'الاختيار الحالي';

  @override
  String get pluginModelPlatformSummary =>
      'يوفر OpenPlayX هذه الخدمة دون الحاجة إلى إعداد.';

  @override
  String get pluginVoicePlatformSummary =>
      'لا يلزم أي إعداد. تُرفع التسجيلات الصوتية لتحويلها إلى نص.';

  @override
  String get pluginCustomServiceTitle => 'خدمة مخصّصة';

  @override
  String get pluginCustomVoiceTitle => 'خدمة صوت مخصّصة';

  @override
  String get pluginModelCustomSummary => 'استخدم مفتاح API ونموذجك الخاص';

  @override
  String get pluginVoiceCustomSummary => 'اضبط العنوان والنموذج ومفتاح API';

  @override
  String get pluginAsrDefaultSection => 'خدمة التعرّف على الكلام الافتراضية';

  @override
  String get pluginAsrLocalSummary =>
      'تُعالَج التسجيلات الصوتية على هذا الجهاز دون رفعها.';

  @override
  String get pluginAdvancedInfo => 'المعلومات المتقدمة';

  @override
  String get pluginAsrLocalTitle => 'التعرّف على الكلام على الجهاز';

  @override
  String get pluginAsrModelsTitle => 'نماذج Whisper';

  @override
  String get pluginAsrCustomTitle => 'التعرّف المخصّص على الكلام';

  @override
  String get pluginSourcesPermissions =>
      'أدر الاتصالات وأذونات الكتابة لكل مصدر.';

  @override
  String get pluginSourcesOpen => 'فتح إدارة المصادر';

  @override
  String get pluginMediaProcessingAvailability =>
      'تعتمد المتاحة على هذا الجهاز.';

  @override
  String get pluginSupportedCapabilities => 'الميزات المدعومة';

  @override
  String get pluginMcpConnectionMethod => 'طريقة الاتصال';

  @override
  String get pluginMcpManualTitle => 'خدمة HTTP / MCP مخصّصة';

  @override
  String get pluginMcpManualSummary => 'أدخل عنوان الخدمة';

  @override
  String get pluginMcpConnectorTitle => 'موصّل المنزل';

  @override
  String get pluginMcpConnectorSummary => 'اختر خدمة MCP منشورة';

  @override
  String get pluginMcpConnectionFooter =>
      'يجب أن تكون الخدمة قابلة للوصول من هذا الجهاز.';

  @override
  String get pluginMcpPublishedServices => 'خدمات MCP المنشورة';

  @override
  String get pluginMcpConnectorEmpty =>
      'انشر خدمة MCP في «الوصول عن بُعد» لاستخدامها هنا.';

  @override
  String get pluginMcpManualPage => 'الاتصال بخدمة MCP';

  @override
  String get pluginMcpDetect => 'اكتشاف الخدمة';

  @override
  String get pluginMcpConfirm => 'تأكيد الاتصال';

  @override
  String get pluginMcpEditDetails => 'تعديل تفاصيل الاتصال';

  @override
  String get pluginMcpAllowAi => 'السماح للذكاء الاصطناعي بالوصول';

  @override
  String get pluginMcpAllowAiLater =>
      'بعد الاتصال، يمكنك إدارة وصول الذكاء الاصطناعي من تفاصيل الخدمة.';

  @override
  String get pluginMcpUpdateToken => 'تحديث رمز الوصول';

  @override
  String get pluginMcpTokenOptional => 'رمز الوصول (اختياري)';

  @override
  String get pluginVerifyAndSave => 'التحقق والحفظ';

  @override
  String get pluginUsePlatform => 'استخدام خدمة المنصة';

  @override
  String get pluginPlatformService => 'خدمة المنصة';

  @override
  String get pluginServiceMode => 'وضع الخدمة';

  @override
  String get pluginPlatformPreset => 'إعداد مسبق من المنصة';

  @override
  String get pluginPublicService => 'خدمة عامة';

  @override
  String get pluginVoiceUploadNotice =>
      'تُرسل التسجيلات الصوتية إلى الخدمة التي أعددتها. يُحفظ مفتاح API على هذا الجهاز.';

  @override
  String get pluginNfoContents =>
      'اقرأ العناوين والملخصات والتفاصيل الأخرى من ملفات NFO الموجودة بجانب الوسائط.';

  @override
  String get pluginTmdbCustomKey => 'مفتاح API مخصّص';

  @override
  String get pluginSetAsDefault => 'تعيين كافتراضي';

  @override
  String get pluginWhisperAvailable => 'متاح للتنزيل';

  @override
  String get pluginWhisperTiny => 'الأسرع والأقل استهلاكًا للموارد';

  @override
  String get pluginWhisperBase => 'يوازن بين السرعة وجودة التعرّف';

  @override
  String get pluginWhisperSmall => 'جودة تعرّف أعلى مع استهلاك موارد أكثر';

  @override
  String get pluginWhisperRecommended => 'الخيار الموصى به للبدء';

  @override
  String get aiTools => 'أدوات الذكاء الاصطناعي';

  @override
  String get aiToolsTvLookup => 'البحث عن المسلسلات ومواعيد بثها';

  @override
  String get aiToolsAnimeLookup => 'البحث عن الأنمي';

  @override
  String get extCategorySearch => 'بحث';

  @override
  String get extCategoryDownload => 'تنزيل';

  @override
  String get extCategoryWatch => 'مشاهدة';

  @override
  String get aiToolsLibrary => 'المكتبة والتشغيل';

  @override
  String get aiToolsWebSummary => 'البحث في الشبكة أو قراءة محتوى صفحة معينة.';

  @override
  String get aiToolsOpen => 'أداة مفتوحة';

  @override
  String get aiToolsSettings => 'فتح الإعدادات';

  @override
  String get aiToolsUse => 'الاستخدام في «اسأل»';

  @override
  String aiToolsDraft(String tool) {
    return 'استخدم $tool لمساعدتي: ';
  }

  @override
  String get pluginAiMethods => 'طرق يمكن للذكاء الاصطناعي استدعاؤها';

  @override
  String get settings => 'الإعدادات';

  @override
  String get settingsGeneral => 'عام';

  @override
  String get settingsAccount => 'الحساب';

  @override
  String get settingsMediaLibrary => 'مكتبة الوسائط';

  @override
  String get settingsApplication => 'التطبيق';

  @override
  String get system => 'النظام';

  @override
  String get light => 'فاتح';

  @override
  String get dark => 'داكن';

  @override
  String get themeAppleTv => 'أبل TV';

  @override
  String get themeBlueRadiance => 'الضوء الأزرق';

  @override
  String get themePurpleHaze => 'Purple Haze';

  @override
  String get themeWmc => 'WMC';

  @override
  String get appearance => 'المظهر';

  @override
  String get themeMode => 'السمة';

  @override
  String get themeDescription =>
      'يُطبّق المظهر الآن ويُستعاد عند تشغيل التطبيق.';

  @override
  String get language => 'اللغة';

  @override
  String get preferenceSaveFailed => 'لا يمكن تخزين المفضلة';

  @override
  String get preferenceSaveRetry =>
      'لا تم تخزين التغييرات الخاصة بك.مراقبة الاتصال أو حل النزاع في حساب تنسيق ثم إعادة تشغيل.';

  @override
  String get manage => 'إدارة';

  @override
  String get about => 'حول OpenPlayX';

  @override
  String get aboutDescription =>
      'مكتبة الوسائط الخاصة بك.\nتابع المشاهدة على أجهزتك.';

  @override
  String get aboutWebsite => 'الموقع الرسمي';

  @override
  String get aboutWebsiteOpenFailed => 'لم يتمكن من فتح موقع OpenPlayX.';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get aiSettingsSaved => 'تم الحفظ.';

  @override
  String get save => 'حفظ';

  @override
  String get add => 'إضافة';

  @override
  String get delete => 'حذف';

  @override
  String get remove => 'إزالة';

  @override
  String get close => 'إغلاق';

  @override
  String get openFile => 'فتح ملف';

  @override
  String get welcome => 'مرحبًا بك في OpenPlayX';

  @override
  String get welcomeDescription => 'تابع من حيث توقفت أو تصفّح مكتبتك.';

  @override
  String get welcomeStartDescription => 'اختر طريقة البدء.';

  @override
  String get welcomeAccount => 'تسجيل أو إنشاء حساب';

  @override
  String get welcomeEmail => 'المتابعة بالبريد الإلكتروني';

  @override
  String get welcomeJoinHint =>
      'اطلب من مشرف المساحة مسح رمز QR والموافقة على هذا الجهاز. لا يلزم حساب.';

  @override
  String get welcomeShowQr => 'عرض رمز QR';

  @override
  String get welcomeSkip => 'تخطٍّ الآن';

  @override
  String get welcomeBack => 'العودة إلى سلام';

  @override
  String get welcomeSyncRecoveryHint =>
      'لا تزال هذه الجهاز متصلة إلى الفضاء. يمكنك إعادة تثبيت أو إلغاء الاتصال لتحديد طريقة أخرى لتبدأ.';

  @override
  String get welcomeWaitingApproval => 'منتظرة لتوصية admin';

  @override
  String get welcomePairExpired =>
      'هذا الكود QR قد انتهى. احصل على واحد جديد للحاجة مرة أخرى.';

  @override
  String get welcomePairDeclined =>
      'هذا الطلب يختتم، احصل على كود جديد للحاج مرة أخرى.';

  @override
  String get welcomeLibrarySyncing => 'جارٍ مزامنة مكتبتك المشتركة…';

  @override
  String get welcomeSharedEmptyAdmin =>
      'لا توجد وسائط في هذه المساحة بعد. أضف مصدر وسائط.';

  @override
  String get welcomeSharedEmptyMember =>
      'لا توجد وسائط في هذه المساحة بعد. اطلب من مشرف المساحة إضافة وسائط.';

  @override
  String get continueWatching => 'متابعة المشاهدة';

  @override
  String get continueEmpty => 'مقاطع الفيديو التي لم تكن متوفية سوف تظهر هنا.';

  @override
  String get recentEmpty =>
      'لا يوجد تاريخ إعادة تشغيل حتى الآن. اختر فيديو من مكتبة أو مصادرك.';

  @override
  String get rewatch => 'الانتهاء · لعب مرة أخرى';

  @override
  String get libraryOpenFailed => 'لا يمكنك فتح المكتبة.حاول مرة أخرى.';

  @override
  String get platformUnsupported => 'التشغيل غير متاح على هذه المنصة.';

  @override
  String get historyUnavailable => 'ملف من هذه الملفات غير متوفر.';

  @override
  String get fileUnavailable => 'الملف غير متاح';

  @override
  String get historyOpenFailed =>
      'لا يمكن لعب هذا البند. تحقق من الملف و مصدرها.';

  @override
  String get libraryLoadFailed => 'لا يمكنك فتح المكتبة.اذهب وحاول مرة أخرى.';

  @override
  String get createLibrary => 'إنشاء مكتبة';

  @override
  String get contentType => 'نوع المحتوى';

  @override
  String get mixed => 'مزيج';

  @override
  String get movie => 'أفلام';

  @override
  String get series => 'سلسلة';

  @override
  String get homeVideos => 'Home فيديو';

  @override
  String get audio => 'الصوت';

  @override
  String get chooseScopeSource => 'اختيار مصدر للتحميل';

  @override
  String get addEnabledSource => 'أولاً إضافتك وإتاحة مصدر.';

  @override
  String get bindFailed => 'لا يمكنك إضافة مصدر. تحقق من الاتصال و retry.';

  @override
  String get scanFailedRetained =>
      'لا يزال الملفات التي تم تسجيلها سابقا في المكتبة.حاول مرة أخرى.';

  @override
  String get localUnavailable => 'ملف محلي غير متاح';

  @override
  String get watchedSuffix => ' · الانتهاء';

  @override
  String get missingOnScan => 'لم يتم العثور على هذه الملفات من قبل Last Scan';

  @override
  String get verifyOnPlay => 'يُتحقّق من توفر الملف عند التشغيل';

  @override
  String get chooseVersion => 'اختر نسخة.مواقع التعبير منفصلة.';

  @override
  String get season => 'الموسم';

  @override
  String get episode => 'الأحداث';

  @override
  String get media => 'وسائل الإعلام';

  @override
  String get previousPage => 'السابق';

  @override
  String get nextPage => 'التالي';

  @override
  String get versionOpenFailed =>
      'لا يمكنك فتح هذا النسخة. تحقق من مصدرها أو اختر نسخة أخرى.';

  @override
  String get addToLibrary => 'إضافت إلى مكتبة أخرى';

  @override
  String get chooseLibrary => 'اختيار المكتبة';

  @override
  String get correctTitle => 'Edit الاسم';

  @override
  String get continueIncludingHistory =>
      'استمرار مشاهدة (بما في ذلك العناصر خارج المكتبة الخاصة بك)';

  @override
  String get allLibraries => 'جميع المكتبات';

  @override
  String get renameLibrary => 'كتابة المكتبة الجديدة';

  @override
  String get addSourceScope => 'إضافة مصدر scope';

  @override
  String get deleteLibrary => 'إزالة المكتبة';

  @override
  String get deleteLibraryConfirm => 'إزالة هذه المكتبة؟';

  @override
  String get deleteLibraryDescription =>
      'هذا يتم إزالة المكتبة.بقيت وسائل التواصل الاجتماعي الخاصة بك، الملفات الأصلية، والفضائيات.';

  @override
  String get searchLibrary => 'البحث في المكتبة';

  @override
  String get allSources => 'جميع المصادر';

  @override
  String get allTypes => 'جميع أنواع';

  @override
  String get video => 'فيديوهات';

  @override
  String get allWatchStates => 'جميع الدول المحلية';

  @override
  String get watched => 'انتهاء';

  @override
  String get unwatched => 'غير متكافئة';

  @override
  String get restoreIgnored => 'إعادة تثبيت العناصر المفقودة في سحب التالي';

  @override
  String get sourceNeedsSetup => 'يلزم إعداد المصدر';

  @override
  String get rescan => 'إنقاذ';

  @override
  String get removeBinding => 'إزالة الملفات من المصدر';

  @override
  String get removeBindingConfirm => 'إزالة هذه الملفات من المصدر؟';

  @override
  String get createFirstLibrary => 'إنشاء المكتبة الأولى الخاصة بك';

  @override
  String get noMatchingMedia => 'لا تتوافق مع وسائل الإعلام';

  @override
  String get libraryEmpty =>
      'لا توجد أجهزة إلكترونية حتى الآن.ختار أين ستحصل على إعادة تشغيل أو إعادة تشغيل.';

  @override
  String get browseFailed => 'لا يمكن أن تذهب. تحقق من المصدر و retry.';

  @override
  String get scopeDescription =>
      'اختر ملف أو مكتبة المورد التي يمكنك الوصول إليها.السباق يضيف الملفات إلى مكتبةك دون تحميلها.';

  @override
  String get parent => 'الوالدة المفاتيح';

  @override
  String get loadMore => 'تحميل المزيد';

  @override
  String get rootFolder => 'رصيد الفوركس';

  @override
  String get confirmScanScope => 'سحب هذا المجال';

  @override
  String get chooseScanScope => 'اختيار مساحة scan';

  @override
  String get defaultDescription =>
      'يتم تطبيق المفتاح المفتوح عندما لا يتم اختيار مصدر. يظل الموارد الموجودة مصدرها الأصلي ومعلوماتها.';

  @override
  String get defaultBrowse => 'مصدر التصفّح الافتراضي';

  @override
  String get defaultResolve => 'المصدر الافتراضي للعثور على الملفات';

  @override
  String get localFolder => 'ملف محلية';

  @override
  String get pickFolderFailed => 'لا يمكنني اختيار ملف.حاول مرة أخرى.';

  @override
  String get openBrowserFailed =>
      'لا يمكن فتح المتصفح.استخدام الرابط التلقائي للتعرف على.';

  @override
  String get noPlexServers => 'لا توجد مستخدمين متصلين في هذه حساب Plex.';

  @override
  String get plexSignInFailed => 'لم يتمكن Plex من تسجيل الدخول.حاول مرة أخرى.';

  @override
  String get enterToken => 'إدخال توقيع إلكتروني للتواصل.';

  @override
  String get signInPlexFirst => 'انقر على Plex و اختيار خادم أولا.';

  @override
  String get connectionFormFailed =>
      'لم تتمكن من الاتصال.مراقبة الموقع والمواصفات.';

  @override
  String get hidePassword => 'إخفاء كلمة المرور';

  @override
  String get showPassword => 'عرض كلمة المرور';

  @override
  String get copyPassword => 'نسخ كلمة المرور';

  @override
  String get passwordCopied => 'كلمة المرور نسخة';

  @override
  String get address => 'عنوان';

  @override
  String get addressHint => '192.168.1.10 أو https://media.example.com';

  @override
  String get username => 'اسم المستخدم';

  @override
  String get guestHelp =>
      'إلغاء اسم المستخدم و رمز المرور للتوصل إلى المستخدم.';

  @override
  String get password => 'كلمة المرور';

  @override
  String get keepCredentials => 'إبقاء الضوء مسبقًا للحفاظ على التسجيل الحالي.';

  @override
  String get advanced => 'التقدم';

  @override
  String get port => 'البوابة';

  @override
  String get optionalPath => 'المسار (اختياري)';

  @override
  String get smbPathHint => 'مشاركة / فيديو';

  @override
  String get serverPathHint => 'على سبيل المثال ، جليفين ، إذا لم تترك خفيفة.';

  @override
  String get scanExtensions => 'توزيع الملفات إلى Scan';

  @override
  String get scanExtensionsHelp =>
      'اختيار الملفات التي ستحصل على الملفات المفقودة.';

  @override
  String get scanExtensionsAllFiles =>
      'مع عدم اختيار أي من الملفات، يتم تشخيص الملفات بغض النظر عن التوسع.';

  @override
  String get scanExtensionsVideo => 'فيديوهات';

  @override
  String get scanExtensionsAudio => 'الصوت';

  @override
  String get scanExtensionsCustom => 'كويتي';

  @override
  String scanExtensionsSelected(int count, int total) {
    return '$count من $total اختار';
  }

  @override
  String get scanExtensionsSelectAll => 'اختيار جميع';

  @override
  String get scanExtensionsSelectNone => 'بالطبع';

  @override
  String get scanExtensionsAddHint => 'أ.ج. ISO';

  @override
  String get scanExtensionsInvalid =>
      'استخدم الكلمات، الأرقام، - و + فقط، بدءاً من كلمة أو الأرقام، حتى 16 شخصاً كل واحد.';

  @override
  String scanExtensionsRemove(String extension) {
    return 'إزالة $extension';
  }

  @override
  String get scanExtensionsRestoreDefaults => 'استعادة الإعدادات الافتراضية';

  @override
  String get optionalDomain => 'مجموعة العمل (اختياري)';

  @override
  String get waitingPlex => 'منتظرة لتوصيات Plex ...';

  @override
  String get signInPlex => 'إشارة إلى Plex';

  @override
  String get signInPlexAgain => 'إرسال إلى Plex مرة أخرى';

  @override
  String get plexBrowserHelp =>
      'انقر على Plex في المتصفح الخاص بك، ثم اختر خادم.';

  @override
  String get reopenSignIn => 'إعادة فتح صفحة تسجيل الدخول';

  @override
  String get server => 'الخادم';

  @override
  String get manualServer => 'الاتصال باليدين';

  @override
  String get serverAddress => 'عنوان الخادم';

  @override
  String get portInAddress => 'إدخال محطة مخصصة في عنوان.';

  @override
  String get accessToken => 'تويتر الوصول';

  @override
  String get addSource => 'إضافة مصدر وسائط';

  @override
  String get editSource => 'Edit Media مصدر';

  @override
  String get type => 'النوع';

  @override
  String get optionalName => 'الاسم (اختياري)';

  @override
  String get chooseFolder => 'اختيار مجلد';

  @override
  String get folderAccessHelp => 'اختر ملف هذا التطبيق يسمح بالوصول إليه.';

  @override
  String get loadSourcesFailed => 'لا يمكن تحميل مصادر.حاول مرة أخرى.';

  @override
  String get filePlayFailed => 'لا يمكن لعب هذه الملفات.';

  @override
  String get backToParent => 'العودة إلى ملف الأبناء';

  @override
  String get disableSourceConfirm => 'إلغاء مصادر وسائل الإعلام؟';

  @override
  String get disable => 'غير قادرين';

  @override
  String get toggleSourceFailed => 'لا يمكن تغيير حالة المصدر.حاول مرة أخرى.';

  @override
  String get connectionFailed => 'تعذّر الاتصال.';

  @override
  String get deleteSourceFailed => 'لا يمكن حذف المصدر.حاول مرة أخرى.';

  @override
  String get folderEmpty => 'لا توجد وسائل إعلام متطورة في هذه الملفات.';

  @override
  String get addSourceShort => 'إضافة مصدر';

  @override
  String get playerClosed => 'لاعبين مغلقة';

  @override
  String get historySaveFailed =>
      'تعذّر حفظ سجل المشاهدة. يمكنك متابعة التشغيل.';

  @override
  String get adjustFailed => 'التعديل لم يحدث.حاول مرة أخرى.';

  @override
  String get audioTrack => 'المسار الصوتي';

  @override
  String get noAudioTracks => 'لا توجد مسارات صوتية متاحة';

  @override
  String get subtitleTrack => 'الترجمة النصية';

  @override
  String get noSubtitleTracks => 'لا مميزات مخصصة';

  @override
  String get subtitleOff => 'الترجمة النصية متوقفة';

  @override
  String numberedSubtitleTrack(int id) {
    return 'الترجمة النصية $id';
  }

  @override
  String get playbackCommandFailed =>
      'لا يمكنك أن تلعب هذا.حاول فتحه مرة أخرى.';

  @override
  String get openFileFailed => 'لا يمكن فتح الملف. اختار مرة أخرى.';

  @override
  String get stopPlaybackFailed => 'تعذّر إيقاف التشغيل. حاول الرجوع مرة أخرى.';

  @override
  String get volume => 'مستوى الصوت';

  @override
  String get brightness => 'السطوع';

  @override
  String rewind(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds ثانية',
      few: '$seconds ثوانٍ',
    );
    return 'رجوع $_temp0';
  }

  @override
  String get pause => 'إيقاف مؤقت';

  @override
  String get play => 'تشغيل';

  @override
  String forward(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds ثانية',
      few: '$seconds ثوانٍ',
    );
    return 'تقديم $_temp0';
  }

  @override
  String get playbackSpeed => 'سرعة التشغيل';

  @override
  String get morePlaybackSettings => 'المزيد من إعدادات التشغيل';

  @override
  String get lockControls => 'قفل التحكم';

  @override
  String get playerVolume => 'مستوى صوت المشغّل';

  @override
  String get playerEmpty => 'افتح فيديو لبدء المشاهدة';

  @override
  String get back => 'رجوع';

  @override
  String get playbackFailed =>
      'تعذّر تشغيل الملف. تحقّق منه أو جرّب ملفًا آخر.';

  @override
  String get boost => 'سرعة 2× مؤقتًا · ارفع إصبعك لاستعادة السرعة';

  @override
  String get unlockControls => 'إلغاء التحكم';

  @override
  String get saving => 'جارٍ الحفظ…';

  @override
  String get loading => 'جارٍ التحميل…';

  @override
  String watchProgress(int position, int duration) {
    return 'مشاهدة $position / $duration دقيقة';
  }

  @override
  String metadataProgressLabel(int done, int total) {
    return 'البحث عن معلومات وسائل الإعلام $done/$total';
  }

  @override
  String watchedMinutes(int minutes) {
    return ' · شوهدت $minutes دقيقة';
  }

  @override
  String localResource(String progress) {
    return 'ملف محلي (الوصول إلى الوصول على إعادة التشغيل)$progress';
  }

  @override
  String setupResource(String progress) {
    return 'إعداد أو إحداث مصدر$progress';
  }

  @override
  String removeBindingDescription(int count) {
    return 'يرتبط بهذا المصدر $count عنصرًا. تؤدي إزالته إلى حذف سجلات الملفات وتقدّم التشغيل ومعلومات الوسائط للعناصر الموجودة هنا فقط. تُحفظ الملفات الأصلية.';
  }

  @override
  String disableSourceDescription(int playing, int running) {
    return '$playing يلعب، $running طلبات في المستقبل. يمكن الانتهاء من التشغيل. هذا المصدر يتوقف عن قبول طلبات جديدة. يتم الحفاظ على الإعدادات، المفضلة، والملفات التي تم إنشاؤها.';
  }

  @override
  String deleteSourceDescription(int fileSources, int playing, int running) {
    return 'سيؤدي ذلك إلى حذف إعدادات الاتصال وبيانات تسجيل الدخول ومصادر الملفات ($fileSources) مع سجلاتها وتقدّم تشغيلها ومعلومات وسائطها. تُحفظ الملفات الأصلية. يمكن لعمليات التشغيل النشطة ($playing) والطلبات الجارية ($running) أن تكتمل.';
  }

  @override
  String deleteNamedSource(String name) {
    return 'هل تريد أن تكتب $name؟';
  }

  @override
  String numberedAudioTrack(int id) {
    return 'أندرويد $id';
  }

  @override
  String remainingTime(String time) {
    return '$time بقية';
  }

  @override
  String readSpeed(String speed) {
    return '$speed م.ب/ث';
  }

  @override
  String get plRemoteBadge => 'بعيد';

  @override
  String get plRemoteBadgeTip =>
      'تحميل الملفات من خلال الوصول عن بعد: يستخدم حركة المرور.';

  @override
  String get notVerified => 'لم يتم التحقق حتى الآن';

  @override
  String get disabled => 'المعاقين';

  @override
  String get pendingApply => 'التوقيت';

  @override
  String get applied => 'التطبيق';

  @override
  String get applyFailed => 'لا يمكن تطبيق';

  @override
  String get credentialsMissing => 'التسجيل المطلوب';

  @override
  String get credentialsReady => 'الإيمانية المختارة';

  @override
  String get localSource => 'ملف محلية';

  @override
  String get credentialsUnknown => 'الوضع الإيجابي غير معروف';

  @override
  String get screenOrientation => 'التركيز على الشاشة';

  @override
  String get orientationSystem => 'اتبع نظام';

  @override
  String get orientationPortrait => 'النسخة';

  @override
  String get orientationLandscape => 'الأماكن';

  @override
  String get videoRotation => 'فيديو روتانا';

  @override
  String get rotationOriginal => 'الأصلية (0°)';

  @override
  String get sourceReady => 'جاهز';

  @override
  String get sourceConnectionFailed => 'فشل الاتصال';

  @override
  String get sourceInitialized => 'جاهز للتحقق من الاتصال';

  @override
  String get sourceSaved => 'تم الحفظ · بانتظار التحقق';

  @override
  String get credentialsNotRequired => 'لا حاجة إلى الإيمان';

  @override
  String get credentialsUnverified => 'ملاحظة: لا يتم التحقق من';

  @override
  String get credentialsExpiring => 'تشتت Token في غضون 7 أيام';

  @override
  String get credentialsExpired => 'انتهت صلاحية الرمز';

  @override
  String get credentialsRejected => 'فشلت المصادقة · حدّث بيانات الاعتماد';

  @override
  String get credentialsVerified => 'الاتصال المختبر';

  @override
  String get playbackPosition => 'موضع التشغيل';

  @override
  String get shadHours => 'الساعات';

  @override
  String get shadMinutes => 'الدقائق';

  @override
  String get shadSeconds => 'الثواني';

  @override
  String get shadPeriod => 'الفترة';

  @override
  String get shadMorning => 'ص';

  @override
  String get shadSelectDate => 'اختيار التاريخ';

  @override
  String get shadCut => 'قص';

  @override
  String get shadCopy => 'نسخ';

  @override
  String get shadPaste => 'لصق';

  @override
  String get shadSelectAll => 'تحديد الكل';

  @override
  String get shadDone => 'تم';

  @override
  String scanFoundMedia(int n) {
    return '$n ملفات الفيديو المتوفرة';
  }

  @override
  String get detailOverview => 'نظرة عامة';

  @override
  String get detailCast => 'طاقم التمثيل';

  @override
  String get detailDirectors => 'المدير';

  @override
  String seasonLabel(int n) {
    return 'ألعاب الفيديو $n';
  }

  @override
  String episodeLabel(int n) {
    return 'المقالة السابقة $n';
  }

  @override
  String get detailNoEpisodes => 'لا أحداث حتى الآن.';

  @override
  String get detailExtras => 'إضافات';

  @override
  String get metadata => 'البيانات الوصفية';

  @override
  String get metadataIdentify => 'التعرّف على العمل أو إعادة مطابقته';

  @override
  String get metadataImport => 'استيراد ملفات NFO والصور من هذا المجلد';

  @override
  String get metadataRefresh => 'تحديث بيانات العمل المطابق';

  @override
  String get metadataSource => 'مصادر الحقول';

  @override
  String get metadataFilename => 'اسم الملف';

  @override
  String get metadataQuery => 'العنوان أو الاسم';

  @override
  String get metadataYear => 'السنة (اختياري)';

  @override
  String get metadataProviderId => 'معرّف TMDB (اختياري)';

  @override
  String get metadataLanguage => 'لغة البيانات الوصفية';

  @override
  String get metadataToken => 'رمز وصول TMDB للقراءة';

  @override
  String get metadataConfigure => 'إعداد TMDB';

  @override
  String get metadataPrivacy =>
      'يتم إرسال عنوانات، سنوات، ID ولغة فقط إلى TMDB.';

  @override
  String get metadataSaved => 'تم حفظ إعدادات TMDB.';

  @override
  String get metadataCandidates => 'اختر فيلمًا أو مسلسلًا';

  @override
  String get metadataChooseChildren => 'اختر موسمًا وحلقة';

  @override
  String get metadataConfirm => 'تأكيد هذه المطابقة';

  @override
  String get metadataKeepLocks =>
      'تُحفظ التفاصيل المقفلة والصور وتقدّم التشغيل وإصدارات الوسائط.';

  @override
  String get metadataOverview => 'نبذة';

  @override
  String get metadataOriginalTitle => 'العنوان الأصلي';

  @override
  String get metadataGenres => 'الأنواع';

  @override
  String get metadataEdit => 'تعديل التفاصيل وقفلها';

  @override
  String get metadataRestore => 'استخدام القيمة التلقائية';

  @override
  String get metadataArtwork => 'اختيار الصور';

  @override
  String get metadataArtworkLocked => 'الصور مقفلة';

  @override
  String get metadataReset => 'إعادة ضبط المطابقة';

  @override
  String get metadataResetDescription =>
      'يتم حذف هذه التفاصيل التي يتم إدخالها ومكافحةها. يتم حفظ بيانات التعديلات، وأعمال الفن المغلقة، ومعلومات التعبير.';

  @override
  String get metadataClearCache => 'مسح ذاكرة الصور المؤقتة';

  @override
  String get metadataBatch => 'استيراد البيانات الوصفية للمكتبة';

  @override
  String get metadataBatchDone =>
      'تم إنشاء ملفات المكتبة المكتوبة.مشاهدة كل فئة للحالة.';

  @override
  String get metadataUnmatched => 'لم يُعثر على بيانات وصفية مطابقة';

  @override
  String get metadataAwaiting => 'اختر نتيجة مطابقة';

  @override
  String get metadataCompleted => 'تم حفظ البيانات الوصفية';

  @override
  String get metadataCancelled =>
      'إلغاء أو إلغاء؛ يتم الاحتفاظ بالبيانات المتوفرة';

  @override
  String get metadataBusy => 'جارٍ البحث عن البيانات الوصفية…';

  @override
  String get metadataNotStarted => 'لم يُحدّد العمل بعد';

  @override
  String get metadataFailed =>
      'لا يمكن القراءة عن البيانات الممتازة، لا يزال وسائل الإعلام الحالية متاحة.';

  @override
  String get metadataConflict =>
      'تقييمات وسائل الإعلام تقييمات على أسمائهم المختلفة. اختار الكمبيوتر المناسب.';

  @override
  String get metadataStale => 'تغيّرت المعلومات أثناء البحث. أعد البحث.';

  @override
  String get metadataAuth => 'اضبط رمز وصول صالحًا للقراءة من TMDB.';

  @override
  String get metadataOffline =>
      'لا تزال طلب الشبكة قد فشلت.إذا كنت متصلًا، يرجى إعادة تشغيل.';

  @override
  String get metadataPermission => 'المصدر لا يسمح للقراءة هذا المرفق.';

  @override
  String get metadataRateLimited =>
      'طلبات كثيرة جدًا إلى TMDB. حاول مرة أخرى لاحقًا.';

  @override
  String get metadataMissingSource => 'الملف المصدر مفقود';

  @override
  String get metadataForgetToken => 'إزالة رمز TMDB';

  @override
  String get metadataTokenSaved => 'تم حفظ رمز TMDB على هذا الجهاز.';

  @override
  String get metadataTokenMissing => 'لم يُضبط رمز TMDB بعد.';

  @override
  String get metadataTokenStatusSaved => 'محفوظ';

  @override
  String get metadataTokenStatusMissing => 'غير مضبوط';

  @override
  String get metadataSearch => 'البحث في TMDB';

  @override
  String get aiAssistant => 'اسأل';

  @override
  String get aiPrivacyNotice =>
      'تذهب رسائلك، والمناقشات المختارة، والنتائج من الأدوات إلى خدمة النموذج التي تعتمدها.';

  @override
  String get aiWelcome =>
      'اطلب مني العثور على وسائل الإعلام، واستمر في مشاهدة، أو التحكم في التشغيل.';

  @override
  String get aiYou => 'أنت';

  @override
  String get aiToolResult => 'النتائج Tool';

  @override
  String get aiConfirmAction => 'تأكد من هذا التغيير';

  @override
  String get aiApprove => 'التوافق';

  @override
  String get aiInputHint => 'ماذا ترغب في مشاهدة؟';

  @override
  String get aiStop => 'إلغاء الإنتاج';

  @override
  String get aiSend => 'إرسال';

  @override
  String get aiToolFailed => 'أداة لم يتم إكمالها';

  @override
  String get aiConfigureFirst =>
      'في إعدادات النماذج ، أدخل API URL ، اسم النماذج ، و API المفاتيح.';

  @override
  String get aiSendFailed =>
      'لا يمكن إرسالها. تحقق من طول الدخول ثم حاول مرة أخرى.';

  @override
  String get aiCancelled =>
      'التداول المحدود.العملات المحدودة يتم الاحتفاظ بها.';

  @override
  String get aiTimeout => 'المطالبة بالخسارة، يتم الاحتفاظ بالعملات المحددة.';

  @override
  String get aiBudgetReached =>
      'الحد الأقصى المحدد هو الوصول إلى النتائج المحددة.';

  @override
  String get aiProviderFailed =>
      'فشل طلب النموذج. تحقّق من مفتاح API والعنوان والنموذج.';

  @override
  String get aiInterrupted =>
      'تم إغلاق التطبيق قبل الانتهاء من ذلك. لن يتم إعادة العمل.';

  @override
  String aiTokenUsage(int count) {
    return 'تقييمات تقييمية: $count';
  }

  @override
  String get aiModelSettings => 'نموذج الإعدادات';

  @override
  String get aiProviderDescription =>
      'OpenAI متوافقة مع API، يتم تخزين المفاتيح على هذا الجهاز.';

  @override
  String get aiEndpoint => 'API URL';

  @override
  String get aiModel => 'اسم نموذج';

  @override
  String get aiApiKey => 'API المفاتيح';

  @override
  String get aiKeyRequired => 'إدخال المفتاح API';

  @override
  String get aiKeySaved => 'إبقاء مفتوحة للحفاظ على مفتاح الحفظ';

  @override
  String get aiSaveFailed =>
      'لا يمكنك تخزين. تحقق من الوصول إلى التخزين والتحقق من الوصول إلى الوصول.';

  @override
  String aiExecuting(String name) {
    return 'تداول $name ...';
  }

  @override
  String get aiAuthenticationFailed =>
      'لا يمكن تصديرها. تحقق من أن المفتاح API و URL من نفس المورد.';

  @override
  String get aiRateLimited =>
      'حصلت على الحد الأدنى من سعر المورد.حاول مرة أخرى في وقت لاحق.';

  @override
  String get aiRequestRateLimited =>
      'التحديثات كثيرة جدا، انتظر دقيقتين وحاول مرة أخرى.';

  @override
  String get aiDailyQuotaExceeded =>
      'حاول مرة أخرى غدا، أو استخدم خدمة النماذج الخاصة بك في الإعدادات.';

  @override
  String get aiProviderBusy => 'خدمة النماذج مشغولة.حاول مرة أخرى في وقت لاحق.';

  @override
  String get aiProtocolMismatch => 'هذا API URL أو النماذج لا يدعم الطلب.';

  @override
  String get aiTextToolCall =>
      'لا تزال النماذج تعود إلى الدعوات المساعدة كوصف بعد إعادة التقييم. تحقق من أن النماذج و API تدعم أداة الدعوات.';

  @override
  String get metadataAutomaticQueued => 'في قائمة انتظار التعرّف';

  @override
  String get metadataAutomaticWaitingConfig =>
      'أضف رمز TMDB صالحًا للعثور على معلومات الوسائط تلقائيًا. يظل استيراد ملفات NFO المحلية والتشغيل متاحين.';

  @override
  String get metadataAutomaticRetry => 'إعادة محاولة عمليات البحث غير المكتملة';

  @override
  String metadataAutomaticStatus(
    int queued,
    int running,
    int waiting,
    int failed,
  ) {
    return 'بحث في الخلفية · $queued في قائمة الانتظار · $running قيد التحقق · $waiting بانتظار الاختيار · $failed فشل';
  }

  @override
  String get fileSources => 'مصادر الملفات';

  @override
  String get nameFileSource => 'اسم هذه الملفات مصدر';

  @override
  String get fileSourceEnable => 'إمكانية';

  @override
  String get fileSourceDisable => 'غير قادرين';

  @override
  String get fileSourceDisabled => 'المعاقين';

  @override
  String get noFileSources =>
      'لا يوجد مصادر الملفات حتى الآن.إضافة ملف لإنشاء مكتبةك.';

  @override
  String get removeFileSourceConfirm => 'إزالة هذه الملفات من المصدر؟';

  @override
  String get libraryEmptyNoMedia =>
      'لم يتم العثور على وسائل التواصل الاجتماعي.إعادة تشغيل أو التحقق من أسماء الملفات.';

  @override
  String get chooseFolderDescription =>
      'اختر ملف كمنشأ ملف.السباق يضيف الملفات إلى مكتبةك دون تحميلها.';

  @override
  String get confirmFolder => 'استخدم هذه الملفات';

  @override
  String get libraryNoFileSources =>
      'لا مصادر الملفات حتى الآن. إضافة ملف إلى اتصال تحت مصادر.';

  @override
  String get sourceTabConnections => 'الاتصال';

  @override
  String get sourceTabFileSources => 'مصادر الملفات';

  @override
  String get aiNewChat => 'محادثة جديدة';

  @override
  String get aiChatHistory => 'المحادثات';

  @override
  String get aiShowMedia => 'عرض محتوى المنزل';

  @override
  String get aiExpandChat => 'التوسع في المنزل';

  @override
  String get aiLatest => 'العودة إلى آخر';

  @override
  String get aiDraftNext => 'إجابة: يمكنك كتابة رسالتك التالية.';

  @override
  String get aiSuggestMedia => 'مساعدتي في العثور على فيلم';

  @override
  String get aiSuggestResume => 'أين توقّفت عن المشاهدة؟';

  @override
  String get aiToolPreparing => 'إعداد';

  @override
  String get aiToolRunning => 'الهبوط';

  @override
  String get aiToolWaiting => 'في انتظار تأكيد';

  @override
  String get aiToolSucceeded => 'التكامل';

  @override
  String get aiToolCancelled => 'لم يتم إلغاء أو إلغاء';

  @override
  String get aiActionExpired => 'هذا العمل غير متوفر الآن.إعادة اختيار.';

  @override
  String get aiRemoteImageBlocked => 'صورة عن بعد لا يتم تحميلها';

  @override
  String get aiOpenLink => 'روابط خارجية مفتوحة؟';

  @override
  String get aiLinkBlocked => 'لا يمكن فتح هذا الرابط';

  @override
  String get aiTaskSubmitted => 'وظيفة عرضت';

  @override
  String get aiPartialFailure => 'بعض المصادر غير متاحة';

  @override
  String get aiMoreResults => 'المزيد من النتائج متاحة. طلب عرض صفحة أخرى.';

  @override
  String get aiNoResults => 'لا نتائج متوافقة';

  @override
  String get aiUntitledChat => 'محادثة جديدة';

  @override
  String get aiHistoryEmpty => 'لا محادثات حتى الآن';

  @override
  String get aiReplying => 'ردود الفعل...';

  @override
  String get aiToolSummary => 'الإجراءات والنتائج تنتج من الخدمات المحلية';

  @override
  String get aiEarlier => 'تحميل الرسائل السابقة';

  @override
  String get anonymousHelp =>
      'ترك اسم المستخدم وكلمة المرور باللون الأبيض للمساعدة في الوصول إلى المستخدم.';

  @override
  String get s3AccessKey => 'مفتاح الوصول ID';

  @override
  String get s3SecretKey => 'مفتاح الوصول السرية';

  @override
  String get s3AnonymousHelp => 'لا تحتاج إلى المفتاح العام.';

  @override
  String get s3Region => 'المنطقة (اختياري، القيمة الافتراضية us-east-1)';

  @override
  String get s3PathHint => '‏bucket/optional-prefix، مثل media/movies‏';

  @override
  String get remotePathHint =>
      'ملاحظة: أ.ج. وسائل الإعلام / أفلام؛ إبقاء خزينة على الأصل';

  @override
  String get dlnaSearch => 'البحث عن الشبكة المحلية';

  @override
  String get dlnaSearching => 'البحث...';

  @override
  String get dlnaNoDevices =>
      'لا تم العثور على خادمات الوسائط. يمكنك إدخال وصف جهاز URL بشكل دستوري.';

  @override
  String get dlnaDevice => 'الجهاز';

  @override
  String get dlnaAddress => 'وصف جهاز URL';

  @override
  String get dlnaAddressHelp =>
      'يتم ملء عندما تختار جهاز اكتشاف؛ يمكنك أيضا إدخالها يدويًا.';

  @override
  String get aiOpenExternal => 'روابط مفتوحة';

  @override
  String get serverBrowseAll => 'كل شيء';

  @override
  String get serverUnavailable => 'لا يمكن الوصول إلى هذا المورد';

  @override
  String get serverEmpty => 'لا شيء هنا حتى الآن';

  @override
  String get serverLoadMore => 'تحميل المزيد';

  @override
  String get localLibrary => 'المكتبة المحلية';

  @override
  String get remoteHomeAccess => 'Home / الوصول عن بعد';

  @override
  String get remoteProxy => 'خدمة (FPC Proxy)';

  @override
  String get remoteNoProxies =>
      'لا توجد خدمات عن بعد.انضم إلى مساحة في الإعدادات → مساحة مشتركة، ثم تحديث الخدمات عن بعد.';

  @override
  String remoteProxyMissing(String name) {
    return '$name (لا يزال في إعدادات التطبيقات)';
  }

  @override
  String get remoteLanAddress => 'الصفحة الرئيسية LAN HTTPS';

  @override
  String get remoteLanFingerprint => 'شهادة الخدمة LAN SHA-256';

  @override
  String get remoteLanIdentityHelp =>
      'تأكد من إصبع الأصابع 64 الرقم من خلال قناة موثوقة.';

  @override
  String get remoteAutomatic => 'تلقائيا: تحقق LAN، وإلا عن طريق التردد عن بعد';

  @override
  String get remoteLocalOnly => 'LAN فقط';

  @override
  String get remoteRemoteOnly => 'فقط عن بعد';

  @override
  String get developerMode => 'تطوير الأزياء';

  @override
  String get developerModeDescription => 'إظهار أدوات التفكير.';

  @override
  String get debugToolsSwitch => 'أدوات Debug';

  @override
  String get developerEntryUnlocked =>
      'يتم عرض عنوان المطور الآن في الإعدادات.';

  @override
  String get developerEntryAlreadyUnlocked => 'يتم عرض إدخال التطبيقات بالفعل.';

  @override
  String developerUnlockRemaining(int count) {
    return 'اضغط $count مرات أخرى لإظهار خيارات المطوّر';
  }

  @override
  String get metadataConfigureInSettings =>
      'أضف رمز وصول للقراءة في إعدادات TMDB لتتمكن من البحث.';

  @override
  String get scrapeManagement => 'معلومات وسائل الاعلام المستوردة';

  @override
  String get scrapedCount => 'العناصر مع المعلومات المستوردة';

  @override
  String scrapedCountValue(int count) {
    return '$count أجزاء';
  }

  @override
  String get scrapeStorage => 'المخزون المستخدم';

  @override
  String scrapeStorageDetail(String database, String artwork) {
    return 'قاعدة بيانات $database · تخزين الصورة $artwork';
  }

  @override
  String get scrapeLoading => 'الحسابات...';

  @override
  String get scrapeClear => 'معلومات وسائل الإعلام المستوردة بشكل واضح';

  @override
  String get scrapeClearHint => 'إزالة بيانات TMDB و NFO و البوابة المضيفة.';

  @override
  String get scrapeClearTitle => 'معلومات إعلامية مألوفة؟';

  @override
  String get scrapeClearDescription =>
      'تُحذف نهائيًا تفاصيل TMDB وNFO والمطابقات والملصقات المُنزّلة. تُحفظ ملفات الفيديو وتقدّم التشغيل والتفاصيل الواردة من الخادم وتعديلاتك. يُستأنف البحث التلقائي إذا كان TMDB مُعدًّا.';

  @override
  String get scrapeCleared => 'إعلانات الإعلام المضادة للبث.';

  @override
  String get scrapeClearFailed =>
      'لا يمكن أن يكون واضحًا.حاول مرة أخرى في وقت لاحق';

  @override
  String get artworkCacheLimit => 'الحد الأدنى من الصورة';

  @override
  String get artworkCacheLimitDescription =>
      'إزالة أحدث التصفح عندما تكون كاملة، يتم الحفاظ على الصور المغلقة.';

  @override
  String get metadataProgressDone => 'اكتمل البحث عن معلومات الوسائط';

  @override
  String get edit => 'تعديل';

  @override
  String get refresh => 'التخلص من';

  @override
  String get addFileSourceShort => 'ارفع الكلمات';

  @override
  String shelfViewAll(int count) {
    return 'جميع · $count';
  }

  @override
  String get recentlyAdded => 'تم إضافة مؤخراً';

  @override
  String get homeFeatured => 'مختارات';

  @override
  String get homeHeroDetails => 'التفاصيل';

  @override
  String get detailResume => 'الملاحظة';

  @override
  String detailResumeEpisode(int season, int episode) {
    return 'استئناف الموسم $season · الحلقة $episode';
  }

  @override
  String detailPlayEpisode(int season, int episode) {
    return 'تشغيل الموسم $season · الحلقة $episode';
  }

  @override
  String detailMinutesLeft(int n) {
    return '$n دقيقة left';
  }

  @override
  String detailVersionTag(String tag) {
    return 'النسخة $tag';
  }

  @override
  String get detailStarring => 'بطولة';

  @override
  String get detailSource => 'المصدر';

  @override
  String get detailMore => 'المزيد';

  @override
  String get tvShows => 'TV مشاهدة';

  @override
  String seasonCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n موسمًا',
      few: '$n مواسم',
      two: 'موسمان',
      one: 'موسم واحد',
    );
    return '$_temp0';
  }

  @override
  String seasonEpisodeShort(int season, int episode) {
    return 'الموسم $season · الحلقة $episode';
  }

  @override
  String get detailCastAndCrew => 'طاقم العمل والتمثيل';

  @override
  String get detailGenres => 'الجنسين';

  @override
  String get detailCollection => 'جمعية';

  @override
  String get detailVersions => 'الترجمة';

  @override
  String get detailViewAll => 'مشاهدة جميع';

  @override
  String get detailScrollStart => 'العودة إلى البدء';

  @override
  String get detailScrollEnd => 'انخفاض إلى نهاية';

  @override
  String detailEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حلقة',
      few: '$count حلقات',
      two: 'حلقتان',
      one: 'حلقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String detailMovieCount(int n) {
    return '$n أفلام';
  }

  @override
  String detailRuntime(int n) {
    return '$n دقيقة';
  }

  @override
  String get markWatched => 'مارك يراقب';

  @override
  String get markUnwatched => 'مارك لاحظت';

  @override
  String get aiMore => 'المزيد';

  @override
  String get aiGreeting => 'ماذا ترغب في مشاهدة هذه الليلة؟';

  @override
  String get aiSuggestTonight => 'دعونا نقدم فيلم ليلة اليوم';

  @override
  String get aiSuggestContinue => 'استمر في ما كنت أراها';

  @override
  String get aiSuggestSciFi => 'ما هو الفلسفة السينمائية في مكتبةنا؟';

  @override
  String get aiTestConnection => 'اختبار الاتصال';

  @override
  String get aiCheckingConnection => 'اختبار الاتصال...';

  @override
  String get aiConnectionOk =>
      'اختبار الاتصال قد انتهى (لا يتم تخزينها حتى الآن).';

  @override
  String get aiConnectionOkNoTools =>
      'اختبار الاتصال قد انتهى دون دعم الأدوات (لا يتم تخزينها حتى الآن).';

  @override
  String get aiInvalidSettings => 'أدخل HTTPS API URL صحيح وأسم النماذج.';

  @override
  String get remoteConnectionMode => 'اتصال الطرق';

  @override
  String get ffmpegSnapshotDebug => 'FFmpeg إعادة تشغيل الفيديو';

  @override
  String get ffmpegSnapshotAgain => 'اتخاذ آخر';

  @override
  String ffmpegSnapshotAt(String time, String duration) {
    return 'إشارة إلى $time من $duration';
  }

  @override
  String ffmpegSnapshotFailed(String reason) {
    return 'لم تتمكن من إرسال Snapshot ($reason).';
  }

  @override
  String get ffmpegUnavailable => 'FFmpeg لا توجد في هذا الإصدار.';

  @override
  String get asrDebugTitle => 'تشخيص الصوت والترجمة النصية';

  @override
  String get asrChooseEpisode => 'اختر حلقة';

  @override
  String get asrSectionResource => 'الموارد الحالية';

  @override
  String get asrSectionInput => 'الدخول';

  @override
  String get asrSectionBackend => 'التعرّف على الكلام';

  @override
  String get asrSectionActions => 'الإجراءات';

  @override
  String get asrSectionStatus => 'الحالة';

  @override
  String get asrSectionAudio => 'الصوت المستخرج';

  @override
  String get asrSectionSubtitles => 'الترجمة النصية';

  @override
  String get asrSectionDebug => 'معلومات التشخيص';

  @override
  String get asrTitle => 'العنوان';

  @override
  String get asrEpisode => 'الحلقة';

  @override
  String get asrVersion => 'النسخة';

  @override
  String get asrDuration => 'مدة';

  @override
  String get asrUnknown => 'غير معروف';

  @override
  String get asrStart => 'بداية (s أو mm:ss)';

  @override
  String get asrEnd => 'نهاية (s أو mm:ss)';

  @override
  String get asrWhole => 'الحلقة كاملة';

  @override
  String get asrRangeHint =>
      'يتم اختيار 60 ثانية أولى. - اختار المجموعة الكاملة لتنفيذ كل ذلك.';

  @override
  String get asrWholeUnavailable =>
      'لا يعرف مدى مدى مدة الإجراء. اختر مجموعة من الإجراءات.';

  @override
  String get asrRangeInvalid =>
      'اختر وقت الانتهاء بعد بدء الفيديو و في مدة الدورة.';

  @override
  String asrChannels(int n) {
    return '$n قناة';
  }

  @override
  String get asrNotDecodable => 'يتعذّر فك الترميز';

  @override
  String get asrEmbedded => 'على الجهاز';

  @override
  String get asrHttp => 'HTTP خدمة';

  @override
  String get asrNoBackends => 'إعداد خدمة أو نموذج للتعرف.';

  @override
  String get asrChecking => 'التحقق...';

  @override
  String asrBackendReady(String engine, String revision) {
    return 'متاحة · $engine · نموذج $revision';
  }

  @override
  String asrBackendUnavailable(String reason) {
    return 'غير متوفر: $reason';
  }

  @override
  String get asrExtractOnly => 'إخراج الصوت فقط';

  @override
  String get asrExtractAndTranscribe => 'استخراج الصوت وإنشاء الترجمة النصية';

  @override
  String get asrStagePreparing => 'جارٍ تجهيز الوسائط';

  @override
  String get asrStageExtracting => 'جارٍ استخراج الصوت';

  @override
  String get asrStageUploading => 'جارٍ الرفع';

  @override
  String get asrStageQueued => 'في قائمة الانتظار';

  @override
  String get asrStageTranscribing => 'جارٍ تفريغ الكلام';

  @override
  String get asrStageFormatting => 'جارٍ إنشاء الترجمة النصية';

  @override
  String get asrCancelling => 'إلغاء...';

  @override
  String get asrCancelled => 'إلغاء';

  @override
  String get asrSucceeded => 'انتهاء';

  @override
  String asrFailed(String reason) {
    return 'فشل: $reason';
  }

  @override
  String get asrAudioTrack => 'مسار';

  @override
  String get asrAudioFormat => 'التنسيق';

  @override
  String get asrAudioSize => 'حجم';

  @override
  String get asrAudioReused => 'يُستخدم الصوت المستخرج سابقًا للنطاق نفسه';

  @override
  String get asrNoSpeech => 'لم يُتعرّف على كلام في هذا النطاق.';

  @override
  String get asrWholeResult => 'الحلقة كاملة';

  @override
  String asrPartialResult(String start, String end) {
    return 'النطاق المختار: $start - $end';
  }

  @override
  String get asrSave => 'حفظ الترجمة النصية';

  @override
  String get asrExport => 'التصدير...';

  @override
  String get asrExported => 'التصدير .';

  @override
  String get asrSaved => 'البحث عن \"تعرف\" في قائمة الترجمة.';

  @override
  String get asrSavedPartial => 'البحث عن \"تعرف\" في قائمة الترجمة.';

  @override
  String get asrSaveHint => 'قم بتخزين قبل الخروج للحفاظ على عنوان جديد.';

  @override
  String get asrTaskId => 'معرّف المهمة';

  @override
  String get asrBackendLabel => 'الواجهة الخلفية';

  @override
  String get asrModel => 'نموذج';

  @override
  String get asrEngine => 'محرك';

  @override
  String get asrLanguage => 'اللغة (auto / zh / en ...)';

  @override
  String get asrRemoteJob => 'مهمة عن بُعد';

  @override
  String get asrError => 'خطأ';

  @override
  String get asrContinue => 'متابعة';

  @override
  String get asrWholeTitle => 'هل تريد معالجة الفيديو كاملًا؟';

  @override
  String asrWholeBody(String duration, String size) {
    return 'مدة $duration، حوالي $size من الصوت. قد يستغرق هذا وقتاً.';
  }

  @override
  String get asrUploadTitle => 'هل تريد رفع الصوت إلى خدمة التعرّف على الكلام؟';

  @override
  String asrUploadBody(String host, String range, String insecure) {
    return 'سيُرفع الصوت من $range إلى $host. $insecure';
  }

  @override
  String get asrUploadInsecure =>
      'يستخدم هذا الخدمة HTTP ، لذلك يتم نقل الصوت دون التشفير.';

  @override
  String get asrUploadAllow => 'السماح بالرفع';

  @override
  String get asrUploadAuthorized => 'الرفع مسموح به';

  @override
  String get asrErrorNoAudio => 'هذه الملفات لا تحتوي على مسار صوتي.';

  @override
  String get asrErrorDurationUnknown => 'مدة غير معروفة.';

  @override
  String get asrErrorModelMissing => 'نموذج لا يتم تثبيت';

  @override
  String get asrErrorEngineUnavailable => 'التعرف على الجهاز غير متاح هنا.';

  @override
  String get asrErrorUnreachable => 'لا يمكن الوصول إلى الخدمة.';

  @override
  String get asrErrorUnauthorized =>
      'لا يمكن أن تتمكن من تسجيل الدخول.مراقبة تقييم الوصول.';

  @override
  String get asrErrorUploadConsent => 'لا يتم إرسالها إلى هذه الخدمة.';

  @override
  String get asrErrorTls => 'لم يتم التحقق من شهادة الخدمة.';

  @override
  String get asrErrorRemoteStream =>
      'هذا المصدر لا يمكن قراءته على المستوى المحلي حتى الآن.';

  @override
  String get asrErrorTrackChanged => 'تغير الملف. اختار المسار الصوت مرة أخرى.';

  @override
  String get asrSettingsTitle => 'التعرف على الكلام';

  @override
  String get asrModelFooter =>
      'تحميل نموذج لتستخدمه. OpenPlayX يبحث عن الملف أولا.';

  @override
  String get asrModelDownload => 'تنزيل';

  @override
  String asrModelDownloading(String done, String total) {
    return 'تنزيل $done / $total';
  }

  @override
  String get asrModelDownloadFailed => 'فشل التنزيل أو تعذّر التحقق من الملف.';

  @override
  String get asrModelImport => 'استيراد ملف نموذج…';

  @override
  String get asrModelImportRejected =>
      'ملف نموذج غير معروف. تحقّق من حجم الملف أو مجموعه الاختباري.';

  @override
  String get asrModelInstalled => 'مثبّت';

  @override
  String get asrModelInUse => 'مثبّت · قيد الاستخدام';

  @override
  String get asrModelNotInstalled => 'غير مثبّت';

  @override
  String get asrModelUse => 'استخدام';

  @override
  String get asrModelRemove => 'إزالة';

  @override
  String get asrServicesTitle => 'خدمات التعرّف على الكلام';

  @override
  String get asrAddService => 'إضافة خدمة HTTP';

  @override
  String get asrEditService => 'تعديل الخدمة';

  @override
  String get asrRemoveService => 'إزالة';

  @override
  String get asrServicePrivacy =>
      'تحميل الصوت مع إمكانيةك ، مع عدم وجود روابط الفيديو و NAS ملاحظات.';

  @override
  String get asrServiceName => 'اسم';

  @override
  String get asrServiceUrl => 'العلامة التجارية URL';

  @override
  String get asrServiceToken => 'تويتر الوصول';

  @override
  String get asrServiceUrlInvalid =>
      'اكتب https:// URL بدون شهادات (http:// فقط عندما يسمح أدناه).';

  @override
  String get asrServiceInvalid => 'تحقق من النموذج واللغة.';

  @override
  String get asrAllowHttp => 'تسمح بـ HTTP (LAN فقط)';

  @override
  String get asrAllowHttpHint =>
      'سيُنقل الصوت بدون تشفير. تبقى عمليات التحقق من شهادات HTTPS مفعّلة دائمًا.';

  @override
  String get asrInstallModel => 'إعداد أو اختيار نموذج';

  @override
  String get asrRecheck => 'تحقق مرة أخرى';

  @override
  String asrTranscribeBlocked(String reason) {
    return 'لا يتوفر التقييم: $reason';
  }

  @override
  String get embeddedSubtitles => 'الترجمة التالية';

  @override
  String get externalSubtitles => 'الترجمة الخارجية';

  @override
  String get recognizedSubtitles => 'التسميات المعتمدة';

  @override
  String get recognizedSubtitleBadge => 'المعترف بها';

  @override
  String recognizedSubtitleTitle(String time) {
    return 'النسخة $time';
  }

  @override
  String recognizedSubtitlePartial(String start, String end) {
    return 'أجزاء $start–$end';
  }

  @override
  String get recognizedSubtitleFull => 'المحاضرة الكاملة';

  @override
  String get addSourceConnection => 'ارفع الرابط';

  @override
  String get sourcesDescription => 'اتصل بملف أو محرك بحرية أو ملف.';

  @override
  String sourceActions(String name) {
    return 'أداء $name';
  }

  @override
  String get browseSourceFiles => 'بروتوكول الملفات';

  @override
  String get sourceAwaitingVerification => 'في انتظار التحقق';

  @override
  String sourceFileCount(int count) {
    return '$count مصادر الملفات';
  }

  @override
  String get sourceRootFolder => 'رصيد الفوركس';

  @override
  String get rescanFileSource => 'إنقاذ';

  @override
  String plAbASet(String time) {
    return 'أسطورة $time';
  }

  @override
  String get plAbClear => 'A-B لوت الحديد';

  @override
  String get plAbCleared => 'A-B لوت واضحة';

  @override
  String get plAbLoop => 'A-B لوت';

  @override
  String plAbLooping(String a, String b) {
    return 'تداول الفوركس $a - $b';
  }

  @override
  String get plAbSetA => '- إعداد نقطة A';

  @override
  String get plAbSetB => '- وضع نقطة B';

  @override
  String get plAdvancedTools => 'أدوات متقدمة ROW';

  @override
  String get plAspectDefault => 'الفساد';

  @override
  String get plAspectRatio => 'نسبة العرض إلى الارتفاع';

  @override
  String get plAudioDelay => 'تأخير الصوت';

  @override
  String plBoosting(String speed) {
    return '$speed Fast forward · إطلاق للعودة';
  }

  @override
  String get plDelayHint =>
      'القيمة الإيجابية تلعب الصوت أو عرض الترجمة في وقت لاحق.';

  @override
  String get plExitFullscreen => 'إخراج الشاشة الكاملة';

  @override
  String get plFaster => 'أسرع';

  @override
  String get plFitBest => 'أفضل طرق';

  @override
  String get plFitFill => 'ملء';

  @override
  String get plFitMode => 'حجم الصورة';

  @override
  String get plFitOriginal => 'الحجم الأصلي';

  @override
  String get plFullscreen => 'الشاشة الكاملة';

  @override
  String get plGo => 'اذهب';

  @override
  String get plInfo => 'معلومات';

  @override
  String get plInfoDuration => 'مدة';

  @override
  String get plInfoResolution => 'القرار';

  @override
  String get plInfoTitle => 'العنوان';

  @override
  String get plJumpBackMedium => 'العودة 1 دقيقة';

  @override
  String get plJumpExtraShort => '3 ثانية من 3 ثانية';

  @override
  String get plJumpForwardMedium => '1 دقيقة قبل';

  @override
  String get plJumpLong => '5 دقائق من الهبوط';

  @override
  String plJumpSeconds(String seconds) {
    return '$seconds ث';
  }

  @override
  String get plJumpToTime => 'انخفاض في الوقت';

  @override
  String get plJumpToTimeInvalid => 'أدخل الوقت مثل 1:23:45 أو 12:30.';

  @override
  String get plLoadSubtitle => 'تحميل ملف تحت عنوان ...';

  @override
  String get plLockShort => 'قفل';

  @override
  String get plMediaInfo => 'وسائل الاعلام info';

  @override
  String get plMenuAudio => 'الصوت';

  @override
  String get plMenuPlayback => 'التشغيل';

  @override
  String get plMenuSubtitle => 'الترجمة';

  @override
  String get plMenuVideo => 'فيديوهات';

  @override
  String get plMenuView => 'النظرة';

  @override
  String get plMute => 'ميتا';

  @override
  String get plMuted => 'مأساة';

  @override
  String get plNextAudioTrack => 'التالي دورة الأندرويد';

  @override
  String get plNextSubtitle => 'التالي Subtitle';

  @override
  String get plNormalSpeed => 'سرعة طبيعية';

  @override
  String get plOrientationShort => 'روتانا';

  @override
  String get plPicture => 'صورة';

  @override
  String get plPictureAndSound => 'صورة و صوت';

  @override
  String get plInvertColors => 'تحويل الألوان';

  @override
  String get plInvertColorsOn => 'هو';

  @override
  String get plInvertColorsOff => 'إيقاف';

  @override
  String get plInvertColorsUnavailable => 'غير متاحة';

  @override
  String get plInvertColorsFailed => 'لا يمكن تغيير إعادة تقييم اللون فيديو.';

  @override
  String get plRepeatMode => 'التكرار';

  @override
  String get plRepeatOff => 'لا تكرار';

  @override
  String get plRepeatOne => 'ابدأ هذه المادة';

  @override
  String get plReset => 'إعادة الضبط';

  @override
  String get plSettingsAndEffects => 'الإعدادات والمؤثرات';

  @override
  String get plShortcuts => 'اختصارات لوحة المفاتيح';

  @override
  String plShortcutJump(String time) {
    return 'انتقال $time';
  }

  @override
  String get plSpeedFine => 'ضبط السرعة بدقة';

  @override
  String get plPreviousSubtitle => 'الترجمة السابقة';

  @override
  String get plShortcutFocus => 'عنصر التحكم التالي';

  @override
  String get plShortcutClose => 'إغلاق أو رجوع مستوى واحد';

  @override
  String get plShortcutTimeline => 'شريط التقدم (انتقل إليه بـ Tab)';

  @override
  String get plShortcutPreview => 'معاينة موضع';

  @override
  String get plShortcutEnds => 'معاينة البداية / النهاية';

  @override
  String get plShortcutCommit => 'الانتقال إلى المعاينة';

  @override
  String get plShortcutDiscard => 'إلغاء المعاينة';

  @override
  String get plShowPosition => 'عرض الوضع';

  @override
  String get plSleepEndOfItem => 'نهاية الموضوع';

  @override
  String get plSleepFinished => 'أوقف مؤقت النوم التشغيل مؤقتًا';

  @override
  String plSleepMinutes(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String get plSleepOff => 'إيقاف';

  @override
  String get plSleepShort => 'النوم';

  @override
  String get plSleepTimer => 'ساعة النوم';

  @override
  String get plSlideToUnlock => 'Slide right to إزالة';

  @override
  String get plSlower => 'أبطأ';

  @override
  String get plSnapshot => 'لقطة';

  @override
  String get plSnapshotFailed => 'لا يمكن أن تخزين Snapshot';

  @override
  String plSnapshotSaved(String path) {
    return 'التقييم: $path';
  }

  @override
  String get plSpeedShort => 'سرعة';

  @override
  String get plStatistics => 'الإحصائيات';

  @override
  String get plStatsAudio => 'أندرويد يلعب / خسر';

  @override
  String get plStatsDemux => 'دافوس بوت';

  @override
  String get plStatsDecoding => 'فيديو Decoding';

  @override
  String get plDecodingHardware => 'العتاد';

  @override
  String get plDecodingSoftware => 'برنامج';

  @override
  String get plDecodingUnknown => 'غير معروف';

  @override
  String get plStatsFrames => 'الماركات المزودة / المفقودة';

  @override
  String get plStatsInput => 'إدخال بطاقة';

  @override
  String get plStatsOverlay => 'الإحصائيات العالية';

  @override
  String get plStatsRead => 'اقرأ السريع';

  @override
  String get plStop => 'توقف';

  @override
  String get plSubtitleDelay => 'التالي التوقيت';

  @override
  String get plSync => 'مزامنة';

  @override
  String get plTimeTooltip =>
      'Click: total/remining · Double-click: jump to time';

  @override
  String get plToggleControls => 'إظهار / إخفاء التحكم';

  @override
  String get plToggleSubtitles => 'تفعيل الترجمة النصية أو إيقافها';

  @override
  String get plTrackAudio => 'الصوت';

  @override
  String get plTracks => 'أودي & Subtitles';

  @override
  String get plTracksShort => 'السيارات';

  @override
  String get plTrackSubtitle => 'ترجمة نصية';

  @override
  String get plTrackVideo => 'فيديوهات';

  @override
  String get plUnsupported => 'غير متاح في هذا المشغّل';

  @override
  String get plZoom => 'زوما';

  @override
  String get plZoomOriginal => 'الأصلية';

  @override
  String get plMenuPlaybackControl => 'عناصر التحكم في التشغيل';

  @override
  String plBoostingShort(String speed) {
    return '$speed أسرع';
  }

  @override
  String get plSeekWaiting => 'جارٍ الانتقال…';

  @override
  String get plSeekBuffering => 'جارٍ التخزين المؤقت…';

  @override
  String get plSeekFailed => 'فشل الانتقال';

  @override
  String get plSeekTimedOut => 'انتهت مهلة الانتقال';

  @override
  String plSeekDone(String time) {
    return 'تم الانتقال إلى $time';
  }

  @override
  String get plPreciseSeek => 'تحديد دقيق للموضع';

  @override
  String get plSeekReleaseToCancel => 'ارفع إصبعك للإلغاء';

  @override
  String get plSeekOrigin => 'الموضع الأصلي';

  @override
  String get plAtStart => 'أنت في البداية بالفعل';

  @override
  String get plAtEnd => 'أنت في النهاية بالفعل';

  @override
  String get plSwipeUpToLock => 'انقر فوق القفل';

  @override
  String plSpeedLocked(String speed) {
    return 'سرعان ما تم إغلاق $speed';
  }

  @override
  String get plExternalSubtitleShort => '+ الخارج';

  @override
  String get listSeparator => '، ';

  @override
  String get remoteAccess => 'الوصول عن بعد';

  @override
  String get remoteHomeAndRoutes => 'Home & خطوط الاتصال';

  @override
  String get remoteImportTitle => 'تصنيع عن بعد التوصيل';

  @override
  String get remoteImportFooter =>
      'قم بتسجيل تصنيف التطبيق المصنوع من قبل Relay.';

  @override
  String get remoteImportPlaceholder => 'تحديث التطبيق JSON';

  @override
  String get remoteImport => 'التصدير';

  @override
  String get remoteImporting => 'التصدير...';

  @override
  String get remoteImported => 'يتم إدخال وتطبيقها.';

  @override
  String get remoteClearConfirmTitle => 'كيفية تصفح عن بعد؟';

  @override
  String get remoteClearConfirmMessage =>
      'إزالة الإعدادات والمواصفات عن بعد من هذا الجهاز. إرسال مرة أخرى لإعادة الوصول عن بعد.';

  @override
  String get remoteClear => 'بالطبع';

  @override
  String get remoteClearing => 'إزالة...';

  @override
  String get remoteCleared => 'التخطيط عن بعد يتم إزالتها.';

  @override
  String get remoteNotImported => 'لم يتم إدخالها حتى الآن';

  @override
  String get remoteNotImportedHint => 'اضغط على \"تصدير\" لإضافة تشكيل عن بعد.';

  @override
  String get remoteServerName => 'اسم المورد';

  @override
  String get remoteCredentials => 'بيانات الاعتماد';

  @override
  String get remoteCredentialsSecure => 'تخزين في نظام تخزين آمن';

  @override
  String get remoteProxyUnused => 'لا تستخدم من أي مصدر';

  @override
  String remoteProxyUsedBy(String sources) {
    return 'المصدر : $sources';
  }

  @override
  String remoteProxyPort(int port) {
    return 'البوابة $port';
  }

  @override
  String get remoteConnectionDetails => 'تفاصيل الاتصال';

  @override
  String get remoteRelayServer => 'إرسال الموردين';

  @override
  String get remoteRelayFooter =>
      'يتم مشاركة التطبيق ككل هذا الاتصال. يتم الحفاظ على الوثائق في تخزين آمن للمستخدم.';

  @override
  String get remoteAvailableServices => 'الخدمات المتاحة';

  @override
  String get remoteAvailableServicesFooter =>
      'يتم توفير الخدمات من خلال الفضاء الحالي. اختر واحد في إعداد مصدر → الوصول عن بعد المنزل.';

  @override
  String get remoteNeedsAttention => 'تحتاج إلى الاهتمام';

  @override
  String get remoteSourceProxyMissing =>
      'هذه الخدمة ليست متاحة عن بعد في هذا المجال.';

  @override
  String get statusConfigured => 'التكوين';

  @override
  String get statusNotConfigured => 'لا يتم تصنيف';

  @override
  String get statusAvailable => 'متاحة';

  @override
  String get statusUnavailable => 'غير متاحة';

  @override
  String get plgGroupModel => 'النماذج';

  @override
  String get plgGroupExternal => 'القدرات الخارجية';

  @override
  String get plgGroupBuiltIn => 'القدرة على بناء';

  @override
  String get plgGroupModelDescription => 'تحديد النماذج التي يستخدمها المفوض';

  @override
  String get plgGroupExternalDescription =>
      'خدمات الترفيه الذاتية أو الخدمات الضوئية التي أضفها';

  @override
  String get plgGroupBuiltInDescription =>
      'السفن مع التطبيق ، جميع مفتوحة بصورة مفرطة';

  @override
  String plgCount(int count) {
    return '$count';
  }

  @override
  String extToolCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أداة',
      few: '$count أدوات',
      two: 'أداتان',
      one: 'أداة واحدة',
    );
    return '$_temp0';
  }

  @override
  String plgInstanceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اتصالًا',
      few: '$count اتصالات',
      two: 'اتصالان',
      one: 'اتصال واحد',
    );
    return '$_temp0';
  }

  @override
  String get plgExternalHint =>
      'أدخل عنوان و تيم كوم لتحديد وإعداد خدمة تلقائياً';

  @override
  String get plgExternalEmpty => 'لا خدمات خارجية حتى الآن';

  @override
  String get extConfigureTitle => 'إعداد القدرة الخارجية';

  @override
  String plgBuiltInHint(int count) {
    return '$count القدرات المدمجة.العمليات المدمجة تعني أن هذه التطبيقية توفر القدرة، إلا أن مصادر عن بعد لا تزال بحاجة إلى تأكيد الاتصال.';
  }

  @override
  String plgShowUnconfigured(int count) {
    return 'عرض $count لم يتم تصنيعها';
  }

  @override
  String get plgHideUnconfigured => 'إخفاء غير متكامل';

  @override
  String get plgNoneConfigured => 'لا شيء مخصصة حتى الآن';

  @override
  String plgGroupEmpty(String group) {
    return 'رقم $group الآن';
  }

  @override
  String get plgNoAssistant => 'لا تتضمن هذه الإعدادية المساعد AI';

  @override
  String get plgSelectForDetail => 'اختر عنصر لتعرف التفاصيل';

  @override
  String get plgDeviceUnsupported => 'لا يدعم على هذا الجهاز';

  @override
  String get plgTemporarilyUnavailable => 'غير متاحة مؤقتاً';

  @override
  String get plgDisabled => 'Plugin غير قابلة للتطبيق';

  @override
  String plgDisableConfirmTitle(String name) {
    return 'هل تريد أن تثبت \"$name\"؟';
  }

  @override
  String get plgImpactIntro =>
      'يتم الحظر على الاتصالات الجديدة على الفور. يتم الحفاظ على إعدادات الوثائق، والموضوعات التي تم إنشاؤها والتاريخ.';

  @override
  String plgImpactPlaying(int count) {
    return '$count جلسات اللعب تستمر حتى انتهاء اللعب، ثم إطلاق اتصالاتهم.';
  }

  @override
  String plgImpactRunning(int count) {
    return '$count طلبات الممارسة يتم إطلاقها عند الانتهاء منها.';
  }

  @override
  String plgImpactInstances(String instances) {
    return 'عدد الحالات المرضية: $instances';
  }

  @override
  String get actionFailedRetry => 'شيء خطير، يرجى محاولة مرة أخرى.';

  @override
  String get plgUnavailableReason => 'لماذا ليس متاحة';

  @override
  String get plgSwitch => 'Plugin Switch';

  @override
  String get plgSwitchOn => 'قبول الدعوات الجديدة';

  @override
  String get plgSwitchOff =>
      'يتم حظر الدعوات الجديدة ، يتم الحفاظ على إعدادات الحالة';

  @override
  String get plgLocation => 'يهرب من حيث';

  @override
  String get plgLocationDevice => 'يعمل على هذا الجهاز';

  @override
  String get plgLocationNetwork =>
      'يتصل التطبيق من هذا الجهاز إلى المخزون الذي تم تثبيته.';

  @override
  String get plgLocationSelfHosted =>
      'التطبيق يقوم بتشغيل المتكامل على هذا الجهاز، والعمل يحدث على المورد الذي تم تخصيصه';

  @override
  String get plgLocationCloudApi => 'التطبيق يدعو إلى الشبكة API من هذا الجهاز';

  @override
  String get plgDependencies => 'التهديدات';

  @override
  String plgDependency(String name, String status) {
    return '$name ($status)';
  }

  @override
  String get plgCapabilities => 'القدرة';

  @override
  String get plgCapabilitiesFooter =>
      'يتم تقييم الطرق فقط التي يتم تطبيقها في الواقع من خلال هذا التطبيق.';

  @override
  String plgInstancesTitle(int count) {
    return 'الألعاب ($count)';
  }

  @override
  String plgInstanceBusy(int playing, int running) {
    return 'في الاستخدام: $playing لعب · $running طلبات';
  }

  @override
  String get plgNoInstances => 'لا اتصال';

  @override
  String get plgOpenSettings => 'الإعدادات المفتوحة';

  @override
  String get plgManageSources => 'إدارة الاتصالات';

  @override
  String get plgRuntime => 'الوضع والرقابة';

  @override
  String plgRevisions(String saved, String applied) {
    return 'تم تخزين التعديل $saved · في النهاية $applied';
  }

  @override
  String get plgNotApplied => 'لا حتى الآن';

  @override
  String get plgPendingApply =>
      'إعدادات جديدة مستمرة؛ لا تزال الإصلاحات القديمة تستخدم الردود المستمرة';

  @override
  String plgActivity(int playing, int running) {
    return 'أداء فعال $playing · طلبات التنفيذ $running';
  }

  @override
  String plgLastError(String code) {
    return 'خطأ آخر: $code';
  }

  @override
  String get plgRefreshStatus => 'حالة التجديد';

  @override
  String get plgCopyDiagnostics => 'نسخة من التشخيص المقرر';

  @override
  String get plgCopyDiagnosticsHint => 'لا عناوين، حسابات، مسارات، أو مفتاح';

  @override
  String get plgDiagnosticsCopied => 'تشخيص الكمبيوتر';

  @override
  String get extConnectionOk => 'اتصال OK';

  @override
  String extRemoveConfirmTitle(String name) {
    return 'كيفية إزالة “$name”?';
  }

  @override
  String get extRemoveConfirmMessage =>
      'هذا يجري حذف عنوان و تيم كوم من التطبيق.الخدمة البيانات تبقى كما هي.';

  @override
  String get extNeedsRecheck => 'حدّث الأدوات لاستخدام هذا العنصر';

  @override
  String extToolAiUnavailable(String problem) {
    return 'لا توجد في AI: $problem';
  }

  @override
  String get extToolNeedsConfirm => 'طلب تأكيدك أولاً';

  @override
  String get extAiServiceUnavailable =>
      'الخدمة غير متوفرة، لذلك AI لا يمكن الاتصال بها الآن';

  @override
  String get extAiNeedsRecheck => 'اختر «تحديث الأدوات» لتحميل تفاصيل الأداة.';

  @override
  String extAiSummary(int usable, int total) {
    return 'AI يمكن استخدام $usable من أدوات $total. سوف تؤكد أي تغييرات أولا.';
  }

  @override
  String get extRemoved => 'وقد تم إزالة هذه القدرة الخارجية';

  @override
  String extVersion(String version) {
    return 'النسخة $version';
  }

  @override
  String get extAiCalls => 'AI الردود';

  @override
  String extToolsTitle(int count) {
    return 'الأدوات ($count)';
  }

  @override
  String get extNoTools => 'لا أدوات';

  @override
  String get extRecheck => 'تحديث الأدوات';

  @override
  String get extCheckAccess => 'تحقق من الوصول إلى الخدمة';

  @override
  String get extConnecting => 'اتصال وتحديد...';

  @override
  String extAdded(String name) {
    return 'أضيف “$name”';
  }

  @override
  String get extConfigureFooter =>
      'اكتب عنوان الخدمة والطابع.استخدام التطبيق MCP لعثور أدوات الخدمة.';

  @override
  String get extOfficialProviders => 'الموردين الرسميين';

  @override
  String get extOfficialTvmaze => 'ابحث عن TV مشاهدات ومسلسلات متتالية.';

  @override
  String get extOfficialAnilist =>
      'البحث عن المعلومات العامة عن الأغاني. طلبات تذهب مباشرة إلى AniList.';

  @override
  String get extOfficialTavily =>
      'البحث عن الشبكة باستخدام مفتاح Tavily الخاص بك وخصائص.';

  @override
  String get extOfficialEnable => 'إمكانية';

  @override
  String get extOfficialConnectTavily => 'اتصال تابلت';

  @override
  String get extOfficialGetKey => 'احصل على مفتاح API';

  @override
  String get extOfficialKey => 'تليفزيون API';

  @override
  String get extOfficialKeyNotice =>
      'OpenPlayX يحافظ على مفتاح API فقط على جلسة التطبيق الحالي. اكتبها مرة أخرى بعد الانتهاء من التطبيق.';

  @override
  String get tavilyGetKeyStep => 'احصل على تليفزيون Tavily API';

  @override
  String get tavilyGetKeyStepHint =>
      'تسجيل الدخول إلى لوحة Tavily و نسخ مفتاح API الخاص بك.';

  @override
  String get tavilyConnectStep => '2 - إزالة المفتاح وربط';

  @override
  String get tavilyConnectStepHint =>
      'انقر على المفاتيح في المجال أعلاه ثم اختر تحقق والتواصل.';

  @override
  String get extOfficialVerify => 'التحقق من وحدة الاتصال';

  @override
  String get extOfficialQuota =>
      'قد وصلت الخدمة إلى حد طلبها أو حد التكلفة.حاول مرة أخرى في وقت لاحق.';

  @override
  String get extOfficialUpdateKey => 'تحديث API مفتاح';

  @override
  String get extOfficialEnableTvmaze => 'إمكانية التلفزيون';

  @override
  String get extOfficialEnableAnilist => 'إمكانية إرسال Anilist';

  @override
  String get extOfficialSearchTvmaze => 'البحث عن التلفزيون';

  @override
  String get extOfficialSearchAnilist => 'البحث عن Anilist';

  @override
  String get extOfficialSearchTavily => 'البحث عن تليفزيون';

  @override
  String get extPresets => 'فيديوهات OpenPlayX';

  @override
  String get extPresetHint => 'لا تحتاج إلى عنوان أو نص.';

  @override
  String get extServiceAddress => 'عنوان الخدمة';

  @override
  String get extAccessToken => 'تويتر الوصول';

  @override
  String get extNameOptional => 'الاسم (اختياري)';

  @override
  String get extDetected => 'اكتشاف';

  @override
  String get extTools => 'الأدوات';

  @override
  String get extConnect => 'الاتصال والتحقق من';

  @override
  String get scanStatusPending => 'لا يتم تشخيص';

  @override
  String get scanStatusScanning => 'السيناريو';

  @override
  String get scanStatusDone => 'سباق كامل';

  @override
  String get scanStatusFailed => 'فشل الفحص';

  @override
  String get scanStatusInterrupted => 'سكوتك متكرر';

  @override
  String get scanRescanHint => 'يرجى إعادة تشغيل السيناريو';

  @override
  String get libraryDbTooNew =>
      'تم إنشاؤ المكتبة من قبل نسخة أحدث. يرجى تحديث التطبيق.';

  @override
  String get errConfigUnknownFields =>
      'تحتوي الإعدادات على مجالات غير معروفة؛ يجب الحفاظ على الأصل.';

  @override
  String get errRemoteKinds =>
      'تتم حاليا دعم الوصول عن بعد Jellyfin، Emby، Plex و SMB.';

  @override
  String get errRemoteProtocolMismatch =>
      'لا تتوافق مع بروتوكول الخدمة عن بعد؛ SMB يدعم حاليا وضع فقط عن بعد.';

  @override
  String get errConfigVersionNoOverwrite =>
      'نسخة غير متوافقة من التكوين؛ لا يمكن أن يتم كتابتها.';

  @override
  String get errAddressRequired => 'يرجى إدخال عنوان.';

  @override
  String get errTimeoutConcurrency =>
      'يجب أن يكون التوقيت 1-120 ثانية و 1-8 في وقت متأخر من الطلب.';

  @override
  String get errScopeCount =>
      'حدد على الأقل مجموعة واحدة من المراحل الوصولية، في ما يصل إلى 100 مقياس و 100 إزالة.';

  @override
  String get errScopeRelative =>
      'يجب أن تكون الوسائل والحدود الطرق المرتبطة داخل الجذور، ولا يمكن أن تكون الطرق الحقيقية.';

  @override
  String get errBrowseModeUnsupported =>
      'لا يدعم هذا المتصفح هذا النظام المتصفح.';

  @override
  String get errNoSearchIndex =>
      'لا توفر هذا التطبيق البحث أو إندونيسيا الخلفية حتى الآن.';

  @override
  String get errLibraryNoDirPolicy =>
      'مصادر المكتبة لا تدعم سياسات الملفات حتى الآن.';

  @override
  String get errChooseLocalFolder => 'يرجى اختيار ملف محلي.';

  @override
  String get errAddressRelativeSegments =>
      'لا يمكن لأي عنوان أن يحتوي على قطعات الطريق النسبية.';

  @override
  String get errInvalidServerAddress =>
      'أدخل عنوان خادم صحيح، وضعه مميزات في مجالاتها الخاصة.';

  @override
  String get errSmbAddressFormat =>
      'SMB يستخدم البوابة المعتمدة 445: smb://host/share/optional-folder.';

  @override
  String errUserIdRequired(String kind) {
    return 'يرجى إدخال المستخدم $kind ID.';
  }

  @override
  String get errSftpUsernameRequired => 'يرجى إدخال اسم المستخدم SFTP.';

  @override
  String get errServerAddressRequired => 'يرجى إدخال عنوان المورد.';

  @override
  String get errInvalidHost => 'أدخل عنوان IP، أو عنوان المورد.';

  @override
  String get errPortRange => 'يجب أن يكون البوابة 1–65535.';

  @override
  String get errSmbPort =>
      'يتم دعم البوابة القياسية SMB فقط 445، باستخدام عنوان دون البوابة المخصصة، على سبيل المثال، 192.168.1.10 أو smb://192.168.1.10/Movies.';

  @override
  String get errPathDots => 'لا يمكن أن يحتوي الطريق على “. ” أو “. ”';

  @override
  String get errSignInFailed =>
      'لم يتمكن المستخدم من التسجيل.مراقبة الحساب ومرجع السرية، أو إدخال مرة أخرى.';

  @override
  String get errAddressRedirected => 'إرسال نقطة الدخول الحقيقية للخدمة.';

  @override
  String get errCannotConnectService =>
      'لا يمكن الاتصال بالخدمة. تحقق من عنوان الشبكة.';

  @override
  String get errConnectTimeout => 'تم إلغاء الاتصال، يرجى محاولة مرة أخرى.';

  @override
  String errKindUsernameRequired(String kind) {
    return 'يرجى إدخال اسم المستخدم $kind.';
  }

  @override
  String get errNoValidSignIn => 'لم يعود المورد نتيجة تسجيل معتاد.';

  @override
  String get errPlexSessionExpired =>
      'انتهت صلاحية تسجيل الدخول. سجّل الدخول إلى Plex مرة أخرى.';

  @override
  String get errPlexServerUnreachable =>
      'لا يمكنك الاتصال إلى هذا خادم Plex. تأكد من وجوده على الانترنت.';

  @override
  String errDlnaHttp(int status) {
    return 'DLNA طلب الجهاز قد فشل (HTTP $status).';
  }

  @override
  String get errDlnaForeignHost => 'تم إرسال عنوان على جهاز DLNA على محرك آخر.';

  @override
  String get errDlnaNotMediaServer =>
      'هذه الجهاز ليست مكتب وسائل الإعلام (لا خدمة مكتبة المحتوى).';

  @override
  String get errChooseFolder => 'يرجى اختيار ملف.';

  @override
  String get untitled => 'غير المسمى';

  @override
  String get errChooseVideoOrAudio => 'يرجى اختيار عنصر فيديو أو صوتي.';

  @override
  String get errNoPlayableAddress => 'لا يوجد عنوان صالح لتشغيل هذا العنصر.';

  @override
  String get plexPartMedia => 'وسائل الإعلام';

  @override
  String get errPathOutsideRoot => 'الطريق خارج الجذور المختلطة.';

  @override
  String get errOutsideScope =>
      'هذا الملف هو خارج المنطقة التي يمكن الوصول إليها من هذه الاتصال.';

  @override
  String get errAttachmentTooLarge => 'التكلفة كبيرة جداً';

  @override
  String errServiceAccessDenied(String service, int status) {
    return 'رفضت خدمة $service الوصول (HTTP $status). تحقّق من اسم المستخدم وكلمة المرور.';
  }

  @override
  String get errFileNotFound => 'لا توجد ملف أو ملف.';

  @override
  String errServiceRequestFailed(String service, int status) {
    return '$service طلب فاشل (HTTP $status).';
  }

  @override
  String get errFtpRefused => 'تم رفض الحماية من FTP';

  @override
  String get errFtpLogin => 'FTP تسجيل الدخول لم يسبق.';

  @override
  String get errFtpNoBinary => 'لا يدعم المورد FTP التحويلات الثنائية.';

  @override
  String get errPathChars => 'يحتوي الطريق على شخصيات غير مسؤولة.';

  @override
  String get errFtpNoPassive => 'لا يدعم المورد FTP وضعًا إيجابيًا.';

  @override
  String get errFolderNotFoundOrDenied =>
      'لا توجد ملف أو لا توجد إمكانية الوصول إليه.';

  @override
  String get errFtpList => 'FTP لم يتمكن من تقييم الملف.';

  @override
  String get errFtpNoResume =>
      'لا يدعم المورد FTP إعادة تشغيل، لذلك لا يتمكن من البحث.';

  @override
  String get errFtpRead => 'لا يمكنك قراءة هذه الملف FTP';

  @override
  String get errFtpNoSize =>
      'لم يتم إبلاغ المورد FTP عن حجم الملف، لذلك لا يمكن أن يلعب.';

  @override
  String get errSftpLogin => 'SFTP تسجيل الدخول لم يسبق.';

  @override
  String get errSftpDisabled => 'SFTP ليست فعالة على المورد.';

  @override
  String get errPathDenied => 'لا توجد إمكانية الوصول إلى هذا الطريق.';

  @override
  String get errSftpRequest => 'SFTP الطلب لا يهتم.';

  @override
  String get errSftpConnect => 'SFTP الاتصال لا يحدث.';

  @override
  String get errSftpPlay => 'لا يمكن لعب هذه الملف SFTP.';

  @override
  String get errChooseFile => 'يرجى اختيار ملف.';

  @override
  String get errConnectionClosed => 'يتم إغلاق الاتصال.';

  @override
  String get errUnsafeResourceUrl => 'تم إرسال عنوان الموارد غير آمن.';

  @override
  String errMediaServerHttp(int status) {
    return 'طلب خدمة وسائل الاعلام لا يحدث (HTTP $status).';
  }

  @override
  String get errServerArtworkUnavailable => 'المكتب الفني غير متوفر';

  @override
  String get errImageTooLarge => 'صورة كبيرة جداً';

  @override
  String get errNoPlayableVersion => 'لا يوجد في هذا الملف نسخة قابلة للعب.';

  @override
  String get errReselectVersion => 'قم بزيارة المكتبة وتحديد إصدار جديد.';

  @override
  String get errServerIdentityMismatch => 'لا يتوافق هوية البند المذكور';

  @override
  String plexPartLabel(int index, String container) {
    return 'ملف $index · $container';
  }

  @override
  String get errNoPlayableFile => 'هذا الملف ليس لديه ملف قابل للعب.';

  @override
  String get errMultiPartUnsupported =>
      'هذه وسائل الإعلام لديها العديد من الإصدارات أو الأجزاء التي لا يمكن أن تلعب مباشرة حتى الآن.';

  @override
  String get errMetadataNotThisServer =>
      'سؤال الملفات لا يتألف من هذا الحدث المورد';

  @override
  String get errArtworkNotThisServer =>
      'العمل الفني لا يتألف من هذه الحالة الموردية';

  @override
  String get srcFieldFolder => 'مجلد';

  @override
  String get srcFieldWorkgroup => 'مجموعة العمل (اختياري)';

  @override
  String get srcFieldRegion => 'المنطقة (اختياري)';

  @override
  String srcFieldRequired(String field) {
    return 'يرجى إدخال $field';
  }

  @override
  String get errResourceNotThisSource =>
      'الموارد لا تنتمي إلى هذا مصدر وسائل الإعلام.';

  @override
  String get errOutsideAuthorizedFolder => 'الملف هو خارج ملف المسموح به.';

  @override
  String get errOutsideSmbShare => 'يقع الطريق خارج حصة SMB المحددة.';

  @override
  String get errSmbListShares =>
      'لا يمكنك قراءة القائمة المشتركة. اكتب الطريق إلى ملف مشترك تحت \"المستوى المتقدم\" وحاول مرة أخرى.';

  @override
  String get errSmbPlay => 'لا يمكن لعب هذه الملف SMB.';

  @override
  String get errAttachmentNotFound => 'المرفق لا يجد';

  @override
  String get errInvalidFileName => 'اسم ملف غير صحيح';

  @override
  String get errUnknownWriteShare => 'لا يمكنني أن أستخدم أي جزء من الكتابة.';

  @override
  String get errOpenPlayXFolderBlocked =>
      'هناك ملف مع نفس الاسم في المجموعة ، لذلك لا يمكن إنشاء ملف OpenPlayX.';

  @override
  String get errTooManySameName =>
      'كلاهما ملفات مع نفس الاسم. اكتب في الملف OpenPlayX أولا.';

  @override
  String get errTempNameConflict => 'تحرك اسم ملف مؤقت، يرجى محاولة مرة أخرى.';

  @override
  String get errUploadIncomplete =>
      'تم تحميل الملف غير الكامل ، تم حذف الملفات المؤقتة.';

  @override
  String get errSmbWrite => 'أصدرت رسالة إلى SMB لم يسبق له ذلك.';

  @override
  String get errAttachmentTypeOrLimit =>
      'غير متوفر نوع المرفق أو الحد الأدنى من القراءة';

  @override
  String get errSourceMissing =>
      'مصدر وسائل الإعلام غير موجود أو إنتاجها غير متوافق.';

  @override
  String get errSourceKindChange => 'لا يمكن تغيير نوع المصدر أثناء التعديل.';

  @override
  String get errTokenRequired => 'يرجى إدخال تقييم الوصول.';

  @override
  String get srcStatusDisabled => 'المعاقين';

  @override
  String get srcStatusReady => 'مستعدة';

  @override
  String get srcStatusFailed => 'فشل الاتصال';

  @override
  String get srcStatusInitialized => 'جاهز للتحقق من الاتصال';

  @override
  String get srcStatusSaved => 'تم إنقاذ · لم يتم التحقق حتى الآن';

  @override
  String get errArtworkCacheLimit => 'الحد الأقصى لمواجهة الصور غير المستخدمة.';

  @override
  String get errExtensions =>
      'قد تحتوي إضافات الملف فقط على الأرقام - و +، حتى 256 كلمة.';

  @override
  String get errSourceDisabled =>
      'يتم إلغاء مصدر وسائل الإعلام، يتم الحفاظ على تشكيلها.';

  @override
  String get errPluginDisabled =>
      'يتم إلغاء هذا المتصفح ، يتم الحفاظ على إعدادات الحالة.';

  @override
  String get errTokenExpired => 'انتهت صلاحية الرمز. حدّث بيانات الاعتماد.';

  @override
  String get errReselectLocalFolder =>
      'اختر ملف المحلي مرة أخرى لإعادة الوصول.';

  @override
  String get errCredentialsUnavailable =>
      'لا توجد إمكانيات إدخالها مرة أخرى أو تحديثها.';

  @override
  String get errInstanceChanged =>
      'تغيرت إعدادات الحالة، يرجى محاولة مرة أخرى.';

  @override
  String get errRequestTimedOut => 'الطلب المحدد.';

  @override
  String get errSourceUnreachable =>
      'لا يمكن الوصول إلى مصدر وسائل الإعلام. تحقق من عنوان وإمكانيات وإمكانيات.';

  @override
  String get errInvalidPaging => 'ملاحظة ممارسات غير صحيحة';

  @override
  String get errInvalidSearchPaging => 'البحث غير صحيح أو صفحة';

  @override
  String get errSearchUnsupported => 'هذا المصدر لا يدعم البحث';

  @override
  String get errMetadataUnsupported => 'هذا المصدر لا يدعم البحث عن الملفات';

  @override
  String get errAttachmentsUnsupported => 'هذا المصدر لا يدعم القراءة المرفقة';

  @override
  String get errWriteUnsupported => 'هذا المصدر لا يدعم الكتابة.';

  @override
  String get errWriteTimeout =>
      'الملفات المؤقتة التي تبدأ مع .openplayx- قد تبقى على المورد.';

  @override
  String get errSourceProxyMissing =>
      'لا توجد هذه الخدمة عن بعد في الفضاء الحالي. تحقق من الخدمة وتجديدها في الإعدادات → الوصول عن بعد.';

  @override
  String get errReloadBeforeTest => 'إعادة تشغيل التكوين قبل الاختبار.';

  @override
  String get errTestTimeout => 'اختبارات الاتصال في الوقت المحدد.';

  @override
  String get errTestFailed =>
      'اختبار الاتصال قد فشلت. تحقق من عنوان وإمكانيات وإمكانيات.';

  @override
  String get errManualScanDisabled =>
      'لا يتم تشخيص الملفات من خلال هذا المصدر.';

  @override
  String get errScanLimit => 'يجب أن يكون الحد الأدنى من التحقق من 1-5000.';

  @override
  String get errScanPageLimit =>
      'تم تحديد عدد الملفات التي تم تحديدها من 1000 صفحة، وتقليل حجم الوصول.';

  @override
  String get errScanConfigChanged =>
      'تغيرت إعدادات المصدر أثناء تشغيل تشغيل تشغيل.';

  @override
  String get errTooManyQueued =>
      'العديد من الطلبات المرتبطة بها لهذا المصدر.حاول مرة أخرى بعد.';

  @override
  String get credNotRequired => 'لا حاجة إلى إدخال حسابات';

  @override
  String get credMissing => 'الكلمات المفقودة';

  @override
  String get credConfigured => 'الوثائق المقدمة محفوظة · لم يتم تحديدها بعد';

  @override
  String get credExpiring => 'تشتت Token في غضون 7 أيام';

  @override
  String get credExpired => 'انتهت صلاحية الرمز';

  @override
  String get credRejected => 'فشلت المصادقة · حدّث بيانات الاعتماد';

  @override
  String get credVerified => 'الاتصال المختبر';

  @override
  String get errConfigDbTooNew =>
      'يعتبر قاعدة بيانات التكوين المحلي من نسخة أحدث. يرجى تحديث التطبيق.';

  @override
  String get errConfigVersionKept =>
      'نسخة التشغيل غير متوافقة؛ يتم الحفاظ على البيانات الأصلية.';

  @override
  String get errInstanceMetaMismatch =>
      'لا تتوافق تصفح الحالة مع البيانات المتعددة.';

  @override
  String get errInstanceQuarantined =>
      'يتم تعيين تصنيف الحالة غير متوافق أو مضر، وقد تم تركيبها وتخزين البيانات الأصلية.';

  @override
  String get errInstanceNoOverwrite =>
      'لا يمكن إعادة كتابة تصنيف الحالة مع نسخة غير متوافقة.';

  @override
  String get errConfigChangedElsewhereEdit => 'تم تغيير التشغيل في نافذة أخرى.';

  @override
  String get errConfigChangedDelete => 'تم تحديث الإعدادات قبل إزالة.';

  @override
  String get errDefaultInstanceChanged =>
      'تم تحديث إعدادات المصدر المفتوح. يرجى إعادة تشغيل.';

  @override
  String get errSettingsChangedElsewhere => 'تم تغيير الإعدادات في نافذة أخرى.';

  @override
  String get pickerVideoAudio => 'فيديو و صوتي';

  @override
  String get pickerAllFiles => 'جميع الملفات';

  @override
  String get errSeriesIdentityConflict => 'حرب الهوية في السلسلة أو الموسم';

  @override
  String get errInfoChangedReload =>
      'التغيير في المعلومات. إعادة تشغيل وحاول مرة أخرى';

  @override
  String get errWorkIdConflict => 'عمل ID الصراع، تحتاج إلى تأكيد دستوري';

  @override
  String get errInvalidFieldValue => 'قيمة المجال غير صحيح';

  @override
  String get errPosterNotThisWork => 'البوابة لا تقع في هذا العمل';

  @override
  String get errRemoteConfigVersion =>
      'يمتلك تصميم الوصول عن بعد نسخة غير متوافقة أو مجالات غير معروفة.';

  @override
  String get errRemoteOutboundCredential =>
      'تشمل كل من إعداد \"الخروج\" وملفاتها.';

  @override
  String get errRemoteUuidPlacement => 'لا يمكن تخزين UUID إلا في المعلومة.';

  @override
  String get errRemoteCredentialInvalid =>
      'إدخال إدخال إدخال إدخال إدخال إدخال إدخال إدخال إدخال إدخال إدخال إدخال.';

  @override
  String get errRemoteProxiesInvalid =>
      'يجب أن تكون أسماء المفوضات غير مسبوقة وميزة، و remotePort يجب أن تكون محطة حقيقية.';

  @override
  String get errRemotePolicyUnsupported => 'لا يتم دعم سياسة الاتصال عن بعد.';

  @override
  String get errRemoteLanNeedsHttps =>
      'يحتاج الوصول التلقائي LAN إلى نقطة نهاية HTTPS وشهادة متوافقة SHA-256.';

  @override
  String get errRemoteUnknownField => 'منطقة الوصول عن بعد غير معروفة.';

  @override
  String get errRemoteChooseProxy =>
      'اختر المفوض الذي تستخدمه للمساعدة على الوصول إلى الوصول عن بعد.';

  @override
  String get errRemoteEndpoint =>
      'تحتاج إلى الوصول عن بعد إلى نقطة إنهاء الخدمة HTTP(S) أو SMB.';

  @override
  String get errRemoteProxyRef =>
      'تحقق من اسم المفوض، remotePort، ومراجعة المفاتيح.';

  @override
  String get errRemoteProxyHost => 'مستخدم Proxy غير صحيح أو طول التكوين.';

  @override
  String get errRemoteTlsName => 'إسم محرر بروكس TLS غير صحيح';

  @override
  String get errRemoteNeedsVless =>
      'تحتاج إلى VLESS TLS / REALITY خليط مع تحديد شهادة على.';

  @override
  String get errRemoteCaPrivateKey =>
      'لا يمكن أن تحتوي تصفية CA على مفتاح خاص.';

  @override
  String get errRemoteRealityPublic =>
      'يستخدم المستخدم REALITY فقط المعايير العامة.';

  @override
  String get errRemoteAuthHeader =>
      'لا يمكن كتابة العلامات التجارية في تصميم الطريق العامة.';

  @override
  String get errRemoteTlsField => 'لا يدعم مجلد تشكيل TLS.';

  @override
  String get errRemoteConfigTooLarge => 'التكوين هو واسع جدا.';

  @override
  String get errRemoteInvalidJson =>
      'غير صحيح JSON: تثبيت الإعدادات الكاملة التي تم نقلها من قبل Relay.';

  @override
  String get errRemoteAppConfigShape =>
      'يجب أن يكون تصميم التطبيق موضوع JSON مع فقط \"الخروج\" (المشروع) و \"المنتجات\" (السلاسل).';

  @override
  String get errRemoteProxyShape =>
      'يجب أن يكون لكل منتج فقط \"السمع\" (الصندوق) و \"remotePort\" (المركز).';

  @override
  String get errRemoteProxiesEmpty =>
      'لا يمكن أن تكون البوكس خالية، ويجب أن تكون الأسماء فريدة من نوعها.';

  @override
  String get errRemoteOutsideEndpoint =>
      'يقع الطلب خارج نقطة إنجاز الخدمة المسموح بها.';

  @override
  String get errRemoteCertMismatch =>
      'شهادة الخدمة لا تتوافق مع الهوية المرتبطة.';

  @override
  String get errRemoteOutsidePaired => 'الاتصال خارج الخدمة المرتبطة.';

  @override
  String get errRemoteLanUnreachable =>
      'الخدمة LAN لا يمكن الوصول إليها أو عدم إمكانية تحديد هوية.';

  @override
  String get errRemoteCellularBlocked =>
      'يتم إلغاء الوصول عن بعد عبر الهواتف المحمولة، أو لا يمكن تحديد الشبكة الحالية.';

  @override
  String get errRemoteCellularUnknown =>
      'لم يتمكن من تحديد حالة الخلايا، لذلك تم حظر الاتصال عن بعد.';

  @override
  String get errRemoteNoCore =>
      'هذا البناء لا يحتاج إلى قاعدة الاتصال عن بعد.اختيار البناء الذي يشمل كاميرا sing-box.';

  @override
  String get errRemoteNativeConfigTooLarge =>
      'يتم تشكيل الاتصال عن بعد كبيرة جداً.';

  @override
  String get errRemoteCoreStart =>
      'لم يتمكن القاعدة عن بدء.مراقبة تشغيل الطريق.';

  @override
  String get rtDisabled => 'المعاقين';

  @override
  String get rtUnchecked => 'لا تحقق';

  @override
  String get rtStarting => 'بدء';

  @override
  String get rtBlocked => 'تحتاج إلى الاهتمام';

  @override
  String get rtError => 'خطأ';

  @override
  String get rtDraining => 'الانتهاء إلى';

  @override
  String get healthLastOk => 'آخر مشاركة ناجحة';

  @override
  String get healthLocal => 'هذا الجهاز';

  @override
  String get plgDraining =>
      'مكالمات جديدة محددة، في انتظار إعادة تشغيل أو مهام لإكمالها';

  @override
  String plgDependencyBlocked(String name) {
    return 'التكلفة \"$name\" غير متوفرة أو غير متوفرة';
  }

  @override
  String get plgNoInstanceAdded => 'لا يوجد أي رابط إضافي';

  @override
  String get plgAllInstancesDisabled => 'جميع الاتصالات غير قابلة للتطبيق';

  @override
  String get plgInstanceFailing => 'فشل أحد الاتصالات';

  @override
  String get plgSomeInstancesBlocked => 'بعض الاتصالات تحتاج إلى الاهتمام';

  @override
  String get plgNfoInstance => 'قواعد الملف المرتبطة';

  @override
  String get plgNoTmdb => 'لا تتضمن هذه الإعدادات إعدادات TMDB';

  @override
  String get plgTmdbInstance => 'TMDB إعدادات';

  @override
  String get plgTmdbNoToken => 'لا توجد تكنولوجيا الوصول المختلطة';

  @override
  String get plgNoFfmpeg =>
      'لا تتضمن هذه المنصة أو بناء FFmpeg معالجة وسائل الإعلام';

  @override
  String get plgFfmpegInstance => 'معالجة الأجهزة';

  @override
  String get plgModelNotConfigured => 'لا نموذج أو المفتاح المختلط';

  @override
  String get plgNoSources => 'لا تتضمن هذه البرامج مصادر وسائل الإعلام';

  @override
  String get plgNoAsr => 'لا تتضمن هذه البرامج التعرف على الكلام';

  @override
  String plgModelDetail(String model) {
    return 'النموذج $model';
  }

  @override
  String get plgLocalAsrUnavailable => 'محرك التعرف المحلي غير متاح';

  @override
  String get errTmdbTokenRequired => 'إعداد تقييم إمكانية الوصول إلى TMDB read';

  @override
  String get errQueryCancelled => 'تم إلغاء الطلب';

  @override
  String get errTmdbResponseTooLarge => 'ردود الفعل TMDB كبيرة جدا';

  @override
  String get errTmdbAuth => 'TMDB تصفح لا يهتم.';

  @override
  String get errTmdbNotFound => 'المادة TMDB لا توجد';

  @override
  String get errTmdbRateLimited =>
      'طلبات كثيرة جدًا إلى TMDB. حاول مرة أخرى لاحقًا.';

  @override
  String get errTmdbUnavailable => 'TMDB غير متوفر مؤقتا';

  @override
  String get errTmdbRequestFailed => 'طلب TMDB لا يهتم';

  @override
  String get errTmdbInvalidResponse => 'TMDB إصدار رد غير صحيح';

  @override
  String get errTmdbUnreachable => 'لا يمكن الاتصال إلى TMDB.';

  @override
  String get errTmdbNoAttachments => 'TMDB لا يقرأ الملفات المرفقة المصدر';

  @override
  String get errTmdbInvalidIds => 'غير صحيح TMDB ID أو رقم الموسم/الجزء';

  @override
  String get errIdentifySeriesFirst =>
      'تحديد السلسلة أولا، ثم اختيار الموسم والجزء';

  @override
  String get errTmdbRefRequired => 'التفاصيل بحاجة إلى توجيه TMDB';

  @override
  String get errTmdbInvalidIdentity => 'TMDB هوية البند أو عنوان غير صحيح';

  @override
  String get errNfoRefRequired => 'NFO التفاصيل بحاجة إلى إشارة ملف';

  @override
  String get errNfoParse => 'لا يمكن أن يحدد NFO';

  @override
  String get errNfoTooLarge => 'NFO أكبر من 1 ميغابايت';

  @override
  String get errNfoDtd => 'DTD وبيانات المؤسسة لا تسمح في NFO';

  @override
  String get errNfoTooManyNodes => 'NFO لديه الكثير من الأقراص';

  @override
  String get errNfoTooDeep => 'NFO يقع على عاتقها عميقًا';

  @override
  String get errNfoType => 'لا يدعم NFO نوع البند';

  @override
  String get errNfoFieldTooLong => 'المجال NFO طويل جداً';

  @override
  String get errInvalidMetadataQuery => 'ملاحظات متصفح Metadata Query';

  @override
  String get errMetadataQueryUnsupported =>
      'لا يدعم هذا الوضع من البيانات المترتبة';

  @override
  String get errMediaKindUnsupported =>
      'لا يدعم الملفات الممتازة لهذا النوع من وسائل الإعلام';

  @override
  String get errBackgroundIdentify => 'تحديد الخلفية قد فشلت';

  @override
  String get errQueryStale => 'انتهت مهلة البحث أو أُلغي';

  @override
  String get errTmdbConfigChanged => 'التغيير في إعدادات TMDB';

  @override
  String get errRequeryCandidates => 'البحث عن المرشحين مرة أخرى';

  @override
  String get errChooseEpisodeFirst => 'اختيار موسم معين أو حلقات أولاً';

  @override
  String get errCandidateNotThisQuery => 'المرشح لا يقع في هذا الطلب';

  @override
  String get errDetailIdentityMismatch => 'الهوية التفصيلية لا تتوافق';

  @override
  String get errReloadCandidates => 'إعادة تحميل المرشحين';

  @override
  String get errInvalidLocalCandidate => 'المرشح المحلي غير المقبول';

  @override
  String get errChooseSeriesFirst => 'اختيار سلسلة أولاً';

  @override
  String get errConfirmMatchFirst => 'تأكيد المباراة أولاً';

  @override
  String get errCatalogTooLarge =>
      'الكاتدرائية كبيرة جداً.تقليل نطاق البيانات الممتازة';

  @override
  String get errCursorStuck => 'لا يزال الكرملين لا يتقدم';

  @override
  String get errEpisodeSeasonMissing => 'موسم الفيلم لا يوجد';

  @override
  String get errSourceConfigChanged => 'التغيير في تصفية المصدر';

  @override
  String get errInvalidYear => 'سنة غير قابلة للتطبيق';

  @override
  String get catSourceBrowse => 'بروتوكولات';

  @override
  String get catSourceBrowseDesc => 'قائمة الملفات والملفات من هذا المصدر';

  @override
  String get catSourceResolve => 'اللعب';

  @override
  String get catSourceResolveDesc =>
      'إرسال العناصر المختارة إلى اللاعب ، متصلة بشدة إلى الحالة';

  @override
  String get catSourceAttachments => 'اقرأ المرفقات';

  @override
  String get catSourceAttachmentsDesc =>
      'قراءة الملفات الصغيرة مثل NFO ووصفات خارجية (تحديد حجم)';

  @override
  String get catSearchMedia => 'البحث عن وسائل الإعلام';

  @override
  String get catSearchMediaDesc => 'البحث عن أفلام ومسلسلات على المورد';

  @override
  String get catMetadataLookup => 'ميتاتيديا';

  @override
  String get catMetadataLookupDesc =>
      'قراءة الملفات المختلطة من قبل مكتب وسائل الإعلام';

  @override
  String get catSourceWrite => 'كتابة الملفات الجديدة';

  @override
  String get catSourceWriteDesc =>
      'خذ مقاطع التطبيقات ومقاطع تحميل خارجية كملفات جديدة في ملف مصدر؛ لا يكتب ملفات موجودة ولا يتطلب تأكيد';

  @override
  String get catSummaryLocal => 'الملفات على هذا الجهاز أو المرفق';

  @override
  String get catSummarySmb => 'أسهم Windows و NAS SMB أسهم';

  @override
  String get catSummaryWebdav => 'أجهزة WebDAV Cloud Drive أو ملفات NAS';

  @override
  String get catSummaryFtp => 'FTP ملفات خادم';

  @override
  String get catSummarySftp => 'الملفات الموردية فوق SSH';

  @override
  String get catSummaryS3 => 'S3-توافق مع حزمة تخزين المكونات';

  @override
  String get catSummaryPlex => 'Plex Media Server إلكترونيات';

  @override
  String get catSummaryJellyfin => 'Jellyfin مكتب وسائل الإعلام';

  @override
  String get catSummaryEmby => 'Emby Media Server إلكترونيا';

  @override
  String get catSummaryDlna => 'DLNA خادمات الوسائط في الشبكة المحلية';

  @override
  String get catDataLocal => 'يقرأ فقط الملفات التي تسمح بها.';

  @override
  String get catDataRemote =>
      'يتصل التطبيق من هذا الجهاز إلى المورد الذي تم تثبيته؛ تظهر أسماء الملفات والملفات في AI التلفزيونات (حوالي عندما يسمح باستخدام AI).';

  @override
  String get catNfoName => 'NFO ميتاتيديا';

  @override
  String get catNfoSummary => 'يقرأ ملفات .nfo المتوفرة بجانب الفيديو الخاص بك';

  @override
  String get catNfoToggle =>
      'إزالة المعلومات المرسلة في \"معلومات وسائل الإعلام المرسلة\".البحث التلقائي ليس لديه محرك منفصل.';

  @override
  String get catNfoCap => 'متاجر المحليين';

  @override
  String get catNfoCapDesc =>
      'يوافق بيانات فيلم باستخدام الملفات القريبة من NFO';

  @override
  String get catTmdbSummary => 'مشاهدة أفلام و أفلام من قاعدة بيانات الأفلام';

  @override
  String get catTmdbToggle =>
      'إزالة توقيع الوصول لتوقف استخدام TMDB.لا يوجد محرك منفصل لبحث تلقائي.';

  @override
  String get catTmdbData => 'يتم إرسال الملفات إلى TMDB، لا توجد أي محتوى.';

  @override
  String get catTmdbCap => 'اقرأ المزيد عن Metadata';

  @override
  String get catTmdbCapDesc =>
      'البحث والتصنيف على الأفلام والمسلسلات؛ يقوم الممثل بتصوير';

  @override
  String get catFfmpegName => 'FFmpeg محركات البحث';

  @override
  String get catFfmpegSummary => 'Snapshots، البحوث، الترقيم والتخزين الصوتية';

  @override
  String get catFfmpegData =>
      'يتم معالجة وسائل الإعلام على هذا الجهاز؛ يتم الحفاظ على النتائج في ملف التطبيقات.';

  @override
  String get catProbe => 'اختبار';

  @override
  String get catProbeDesc => 'اقرأ مدة، كودك ومسارات';

  @override
  String get catTranscode => 'تحويل الترميز';

  @override
  String get catTranscodeDesc => 'تحويل الكود إلى ملف جديد مع إعداد سابق';

  @override
  String get dvHdr10LossWarning =>
      'التصدير بتنسيق HDR10 فقط. أُزيلت بيانات Dolby Vision الوصفية وطبقة التحسين، وفُقدت تفاصيل FEL.';

  @override
  String get catDetectSkips => 'اكتشاف intros و أخرى';

  @override
  String get catDetectSkipsDesc =>
      'مقارنة صوت الموسم على المستوى المحلي والعديد من الترتيبات';

  @override
  String get skipIntro => 'السباق intro';

  @override
  String get skipOutro => 'سفينة أخرى';

  @override
  String get skipAdjust => 'تعديل قوائم السباق';

  @override
  String get skipStartHere => 'بدء في الوضع الحالي';

  @override
  String get skipEndHere => 'إلغاء الوضع الحالي';

  @override
  String get skipDismiss => 'إخفاء هذه اللعبة';

  @override
  String get catExtractSubtitle => 'إخراج القصص';

  @override
  String get catExtractSubtitleDesc =>
      'تصدير مسارات النص المملوكي أو مسارات الترجمة المكتوبة';

  @override
  String get catExtractAudio => 'إخراج Audio';

  @override
  String get catExtractAudioDesc => 'تصدير مسار صوتي لتعرف أو حفظ';

  @override
  String get catSnapshot => 'لقطة';

  @override
  String get catSnapshotDesc => 'إرسال المجموعة في وقت معين';

  @override
  String get catAsrName => 'التعرف على الكلام';

  @override
  String get catAsrSummary => 'إنشاء أسماء اللغة الأصلية والتسريبات لفيديوك';

  @override
  String get catAsrCapDesc => 'إنتاج أسماء اللغة الأصلية / الترجمة؛ لا ترجمة';

  @override
  String get catLlmName => 'نموذج Chat';

  @override
  String get catLlmSummary => 'يوفر نموذج لغة كبيرة لمساعد AI';

  @override
  String get catLlmToggle =>
      'قم بتحديد أو إزالة النماذج تحت \"AI و النماذج\"، ولا تخلق أدوات التفكير التي تسمى نفسها.';

  @override
  String get catLlmData =>
      'يتم إرسال المحتوى من الدردشة، وملاحظات الصفحات، والنتائج من الأدوات إلى خدمة النماذج المختلطة، والتي قد تتكلف المال.';

  @override
  String get catLlmCap => 'كايز التفكير';

  @override
  String get catLlmCapDesc => 'إنتاج الإجابات والاتصالات الأدوات لمساعد AI';

  @override
  String get catCategorySource => 'مصادر وسائل الإعلام';

  @override
  String get catCategoryMetadata => 'ميتاتيديا';

  @override
  String get catCategoryMediaProcessing => 'المبيعات الإعلامية';

  @override
  String get catCategorySpeech => 'العنوان التالي التعرف على';

  @override
  String get catLocationNetwork => 'شبكة تخزين';

  @override
  String get catLocationSelfHosted => 'خدمة الاستضافة الذاتية';

  @override
  String get catLocationCloudApi => 'الكواكب API';

  @override
  String get webSearchPresetName => 'البحث WEB';

  @override
  String get webSearchCloudHint =>
      'استخدم البحث على شبكة الإنترنت OpenPlayX بدون مفتاح API.';

  @override
  String get errAssistantConfig =>
      'أدخل قاعدة HTTPS API صحيحًا URL (http فقط على خادم على هذا الجهاز، مثل http://localhost:11434/v1)، النموذج والخسارة (128–16384)';

  @override
  String get errExtRootAddress =>
      'أدخل عنوان الجذور للخدمة، على سبيل المثال https://bt.example.com';

  @override
  String get errExtHttpsRequired =>
      'يجب أن تستخدم الوسائل العامة HTTPS؛ HTTP يسمح فقط لـ LAN أو الوسائل المحلية.';

  @override
  String get errExtTokenRequired => 'يرجى إدخال توقيع الوصول';

  @override
  String get errExtTimeout => 'الاتصال في الوقت المحدد';

  @override
  String get errExtUnreachable => 'لا يمكنك الاتصال بهذه الصفحة';

  @override
  String get errExtConnectorKeyMissing =>
      'لا توقيع على هذا الجهاز. اكتب هنا أو تسمح هذه الاتصال لنسخ كلمات المرور.';

  @override
  String get errExtTls => 'TLS تحديد شهادة الفائدة لا يهتم';

  @override
  String get errExtTooLarge => 'خدمة العودة إلى الكثير من البيانات';

  @override
  String errExtRejected(String reason) {
    return 'الخدمة ردت الطلب: $reason';
  }

  @override
  String errExtError(String code) {
    return 'تم إرسال خطأ ($code)';
  }

  @override
  String get errExtTokenInvalid => 'تقييمات الوصول غير المشروط';

  @override
  String get errExtNoMcp => 'هذا الموقع لا يقدم نقطة إنهاء MCP';

  @override
  String get errArtworkCancelled => 'تم إلغاء تحميل الصورة';

  @override
  String get errArtworkQuota => 'لا توجد مساحة كافية في ذاكرة الصور المؤقتة';

  @override
  String get errArtworkUnauthorized => 'عنوان الصورة غير موثوق به';

  @override
  String get errArtworkTypeSize => 'نوع أو حجم الصورة غير صحيح';

  @override
  String get errArtworkEmptyOrLarge => 'الصورة غامضة أو كبيرة جداً';

  @override
  String get errArtworkContentType => 'نوع محتوى الصور غير المستخدم';

  @override
  String get errArtworkDecodeSize => 'الصورة المزيفة كبيرة جداً';

  @override
  String get errArtworkWait => 'الانتظار حتى يتم الانتهاء من تحميل الصورة';

  @override
  String get errLibraryClosing => 'المكتبة تفتح';

  @override
  String get errNameRequired => 'يرجى إدخال اسم';

  @override
  String get errSeasonCycle => 'المصدر يعود إلى علاقة فصل / مباريات محددة';

  @override
  String get errInvalidPagingShort => 'بطاقة غير قابلة للتطبيق';

  @override
  String get errTitleRequired => 'يرجى إدخال عنوان';

  @override
  String get errScanRunning => 'هناك بالفعل إحداث إحصائيات.';

  @override
  String get errFileSourceMissing => 'مصدر الملف لا يوجد';

  @override
  String get errFileSourceDisabled => 'مصدر الملف غير فعال';

  @override
  String get errSourceScanDisabled => 'لا يتم تشغيله في هذا المصدر';

  @override
  String get errScanTooLarge => 'حجم السيناريو شديد جداً.';

  @override
  String get errScanBindingChanged =>
      'التغيير في اتصال أو مصدر الملف. إعادة تشغيل.';

  @override
  String get errSourceIdentityMismatch => 'اسم المصدر لا يتفق مع';

  @override
  String get errSourceCursorStuck => 'لم يتم تطوير القائمة المهمة';

  @override
  String get errScanIncomplete =>
      'لم يتم الانتهاء من التحقق من المصدر وحاول مرة أخرى';

  @override
  String get aiToolContextGet => 'اقرأ الصفحة الحالية';

  @override
  String get aiToolSourceList => 'قائمة مصادر وسائل الإعلام';

  @override
  String get aiToolSourceBrowse => 'بروتوكول';

  @override
  String get aiToolLibraryQuery => 'طلب المكتبة';

  @override
  String get aiToolMediaGet => 'مشاهدة التفاصيل في وسائل الاعلام';

  @override
  String get aiToolNfoRead => 'اقرأ NFO الملفات';

  @override
  String get aiToolSearchMedia => 'البحث عن وسائل الإعلام';

  @override
  String get aiToolProgressQuery => 'مشاهدة مشاهدة التقدم';

  @override
  String get aiToolPlaybackGet => 'قراءة حالة التشغيل';

  @override
  String get aiToolPlaybackOpen => 'فتح التشغيل';

  @override
  String get aiToolPlaybackPause => 'إيقاف مؤقت';

  @override
  String get aiToolPlaybackResume => 'استئناف التشغيل';

  @override
  String get aiToolPlaybackStop => 'إيقاف التشغيل';

  @override
  String get aiToolPlaybackSeek => 'الانتقال إلى موضع في التشغيل';

  @override
  String get aiToolPlaybackSetSpeed => 'ضبط سرعة التشغيل';

  @override
  String get aiToolPlaybackSetVolume => 'ضبط مستوى الصوت';

  @override
  String get aiToolPlaybackSetSubtitle => 'ضبط الترجمة النصية';

  @override
  String get aiToolMediaProcessingCapabilities =>
      'إمكانية عمل Query Media Processing';

  @override
  String get aiToolMediaProbe => 'تحليل وسائل الإعلام';

  @override
  String get aiToolMediaTranscode => 'كود / Clip';

  @override
  String get aiToolMediaExtractAudio => 'إخراج Audio';

  @override
  String get aiToolMediaSnapshot => 'لقطة';

  @override
  String get aiToolMediaSaveToSource => 'إرسال إلى المصدر';

  @override
  String get aiToolTaskGet => 'Query وظيفة التحويل';

  @override
  String get aiToolTaskList => 'قائمة وظائف التحويل';

  @override
  String get aiToolTaskCancel => 'إلغاء وظيفة التحويل';

  @override
  String get aiToolTaskRetry => 'إعداد وظيفة إعادة التقييم';

  @override
  String get aiToolSpeechRecognitionStatus =>
      'تعريف الوصول إلى الوصول إلى الوصول';

  @override
  String get aiToolSubtitleGenerate => 'تعرف على الترجمة';

  @override
  String get aiToolTranscriptGenerate => 'إنتاج الترجمة';

  @override
  String get aiToolSubtitleTaskGet => 'طلب وظيفة Subtitle';

  @override
  String get aiToolSubtitleTaskCancel => 'إلغاء وظيفة الترجمة';

  @override
  String get aiToolSubtitleSave => 'حفظ الترجمة';

  @override
  String get aiToolPluginStatus => 'مشاهدة الوضع في plugin';

  @override
  String get aiToolMcpTavilyWebSearch => 'البحث WEB';

  @override
  String get aiToolWebFetch => 'اقرأ الصفحة WEB';

  @override
  String get aiArgQuery => 'تريد';

  @override
  String get aiArgUrl => 'URL';

  @override
  String get aiArgRange => 'النطاق';

  @override
  String get aiArgEnd => 'نهاية';

  @override
  String get aiArgWholeMedia => 'كل وسائل الإعلام';

  @override
  String get aiArgTime => 'الوقت';

  @override
  String get aiArgPosition => 'موقف';

  @override
  String get aiArgPreset => 'التوقيت';

  @override
  String get aiArgLanguage => 'اللغة';

  @override
  String get aiArgFormat => 'النموذج';

  @override
  String get aiArgSpeed => 'سرعة';

  @override
  String get aiArgVolume => 'حجم';

  @override
  String get aiArgSwitch => 'التبديل';

  @override
  String get aiArgOff => 'متوقف';

  @override
  String get aiArgWait => 'انتظر';

  @override
  String get aiToolInput => 'الإدخال';

  @override
  String get aiToolOutput => 'الإخراج';

  @override
  String get aiActivityThinking => 'تفكر';

  @override
  String get aiActivityAnswering => 'ردود الفعل';

  @override
  String get aiActivityRunningDefault => 'الهبوط';

  @override
  String get aiReasoningStreaming => 'التفكير...';

  @override
  String get aiReasoningDone => 'تفكير';

  @override
  String get aiReasoningUnderSecond => 'التفكير لفترة أقل من ثانية';

  @override
  String get aiStillRunning => 'وظيفتك لا تزال في الخلفية.';

  @override
  String get aiStatusQueued => 'كوبي';

  @override
  String get aiStatusPreparing => 'إعداد';

  @override
  String get aiStatusRunning => 'المشي';

  @override
  String get aiStatusCancelling => 'إلغاء';

  @override
  String get aiStatusSucceeded => 'نجاح';

  @override
  String get aiStatusFailed => 'فشل';

  @override
  String get aiStatusCancelled => 'إلغاء';

  @override
  String get aiStatusInterrupted => 'التوقف';

  @override
  String get aiStageExtracting => 'استخراج';

  @override
  String get aiStageUploading => 'تحميل';

  @override
  String get aiStageQueued => 'كوبي';

  @override
  String get aiStageTranscribing => 'الترجمة';

  @override
  String get aiStageFormatting => 'التكوين';

  @override
  String aiArgWaitValue(String seconds) {
    return 'التوقيت ≤${seconds}s';
  }

  @override
  String aiStepPreparing(String name) {
    return 'تحديث $name';
  }

  @override
  String aiStepRunning(String name) {
    return 'تداول $name ...';
  }

  @override
  String aiStepWaiting(String name) {
    return 'ماذا عن $name؟';
  }

  @override
  String aiStepFailed(String name) {
    return '$name فاشلة';
  }

  @override
  String aiStepCancelled(String name) {
    return 'إلغاء $name';
  }

  @override
  String aiShowAll(int count) {
    return 'عرض كل ($count شخصيات)';
  }

  @override
  String aiActivityPreparingTool(String name) {
    return 'إعداد: $name';
  }

  @override
  String aiActivityTool(String name) {
    return 'النسخة : $name';
  }

  @override
  String aiActivityConfirm(String name) {
    return 'في انتظارك: $name';
  }

  @override
  String aiStepNumber(int step) {
    return 'مرحلة $step';
  }

  @override
  String aiReasoningSeconds(int seconds) {
    return 'التفكير في $seconds ثانية';
  }

  @override
  String aiReasoningMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'استغرق التفكير $minutes دقيقة',
      few: 'استغرق التفكير $minutes دقائق',
      two: 'استغرق التفكير دقيقتين',
      one: 'استغرق التفكير دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get cloudJianguoyun => 'جيانغويان';

  @override
  String get cloud123 => '123 ركوب الشارع';

  @override
  String get cloudJianguoyunHelp =>
      'استخدم حسابك ومرجع التطبيق من طرف ثالث. يمكن تغيير ملف WebDAV المفتوح.';

  @override
  String get cloud123Help =>
      'أضيف WebDAV في حساب 123 الخاص بك أولاً. اكتب URL دقيقة وملفات الاعتماد التي توفرها الكازينو الرسمي؛ فإن الوصول إلى الوصول يعتمد على خطتك.';

  @override
  String get cloudPreset => 'WebDAV إعداد';

  @override
  String get cloudCustom => 'تحميل WebDAV';

  @override
  String get catSummaryCloudDrive =>
      'البحث عن الملفات وتلعبها في محرك الضوء الخاص بك.';

  @override
  String get cloudSignIn => 'تسجيل الدخول مع Browser';

  @override
  String get cloudSignInHelp =>
      'يمكنك إزالة هذا التطبيق أيضاً في إمكانيات حساب Microsoft الخاص بك.إزالة هذا التطبيق أيضاً في الملفات الأساسية.';

  @override
  String get cloudNotConfigured =>
      'لا توجد إدخال في الـ Cloud في هذا البناء، ويجب على المدونين إعداد تطبيق OAuth.';

  @override
  String get cloudSignInFailed =>
      'تعذّر تسجيل الدخول إلى السحابة. حاول مرة أخرى.';

  @override
  String get cloudCallbackInvalid => 'لم يتمكن من التحقق من إرسال الإرشادات.';

  @override
  String get cloudBrowserDone =>
      'تم استلام تسجيل الدخول. يمكنك إغلاق هذه الصفحة والعودة إلى OpenPlayX.';

  @override
  String get cloudSignInTimedOut =>
      'انتهت مهلة تسجيل الدخول. يرجى المحاولة مرة أخرى.';

  @override
  String get cloudPortInUse =>
      'المنفذ المطلوب لتسجيل الدخول يستخدمه برنامج آخر. أغلقه وحاول مرة أخرى.';

  @override
  String get cloudRoot => 'اختيار ملف root';

  @override
  String get cloudRootHelp =>
      'فتح ملف لتحديده كروية. ستقوم بزيارة وتسجيل فقط الملفات تحت هذا ملف.';

  @override
  String get cloudReauthorize =>
      'انتهت صلاحية التفويض أو أُلغي. سجّل الدخول مرة أخرى.';

  @override
  String get cloudPersonalOnly => 'يتم دعم حسابات OneDrive الشخصية فقط.';

  @override
  String get cloudDisconnect => 'إزالة حسابك';

  @override
  String get cloudDisconnectHelp =>
      'يمنع الوثائق المحلية وتوقف الطلبات على الهواتف الذكية.إزالة هذا التطبيق أيضاً في إمكانات حسابك Microsoft أو Dropbox لرفع التمويل على منصة.';

  @override
  String get plSwitchToLandscape => 'التبديل إلى الأماكن';

  @override
  String get plSwitchToPortrait => 'تحويل إلى الرسائل';

  @override
  String get followSystemOrientation => 'اتباع توجيهات النظام';

  @override
  String get aiUsePlatform => 'استخدام منصة الخدمة المفتوحة';

  @override
  String get aiUsePlatformHint => 'لا يلزم إدخال عنوان API أو نموذج أو مفتاح.';

  @override
  String get aiPlatformService => 'منصة الخدمة';

  @override
  String get aiPlatformPrivacy =>
      'تُرسل المحادثات وسياق الأدوات إلى سحابة OpenPlayX. لا يلزم مفتاح API. تسري حصص المنصة وحدود معدل الطلبات.';

  @override
  String get aiCustomService => 'استخدم خدمة AI الخاصة بك';

  @override
  String get aiCustomServiceHint =>
      'تُرسل المحادثات وسياقات الأدوات مباشرةً إلى نقطة اتصال API التي أعددتها. يفوتر مزوّد الخدمة الاستخدام أو يقيّده. عند استخدام localhost تحدّد الموارد المحلية السعة. يبقى مفتاح API على هذا الجهاز.';

  @override
  String get detailVideoFile => 'ملف الفيديو';

  @override
  String get detailNoCatalogInfo =>
      'لا تتوفر تفاصيل الفيلم أو المسلسل بعد. يمكنك تشغيل هذا الفيديو مباشرةً.';

  @override
  String get detailPlaybackProgress => 'تقدّم التشغيل';

  @override
  String get detailFiles => 'ملفات الفيديو';

  @override
  String get voiceSettings => 'ترجمة صوتية';

  @override
  String get voiceSettingsHint =>
      'يتم تحميل الصوت بعد تسجيل.التوقف عن إعداد النص، أو إرسال إلى الترجمة وإرسال.';

  @override
  String get voiceSettingsError =>
      'تحقق من عنوان الترجمة، النماذج، واللغة، واللغة API في الإعدادات.';

  @override
  String get voiceStart => 'بدء الإدخال الصوتي';

  @override
  String get voiceStop => 'التوقف و الترجمة';

  @override
  String get voiceSend => 'ترجمة وإرسال';

  @override
  String get voiceRecording =>
      'إرسال... انقر فوق Stop لتسجيل، أو إلغاء لتسجيل.';

  @override
  String get voiceTranscribing => 'الترجمة...';

  @override
  String get voicePreparing => 'إعداد ميكروفونات ...';

  @override
  String get voiceUnsupported => 'لا يتم دعم تسجيل الصوت على هذه منصة أو جهاز.';

  @override
  String get voiceRecorderMissing =>
      'يتطلب الإدخال الصوتي الأمر parecord. ثبّت الحزمة pulseaudio-utils وحاول مرة أخرى.';

  @override
  String get voicePermission =>
      'رُفض إذن الميكروفون. اسمح بالوصول إليه في إعدادات النظام، ثم حاول مرة أخرى.';

  @override
  String get voiceEmpty => 'لم يتم التعرف على أي كلمة.أرجو محاولة أخرى.';

  @override
  String get voiceTooLarge => 'الرسوم الكاملة للغاية، يرجى تسجيل رسالة أقل.';

  @override
  String get voiceRecordingError =>
      'لا يمكنك تسجيل الصوت. تحقق من ميكروفونك وحاول مرة أخرى.';

  @override
  String get voiceTranscriptionError =>
      'فشل تفريغ التسجيل. تحقّق من الشبكة وإعدادات التفريغ الصوتي، ثم حاول مرة أخرى.';

  @override
  String get sourceCategoryMediaServer => 'خوادم الوسائط';

  @override
  String get sourceCategoryCloud => 'تخزين Cloud';

  @override
  String get sourceCategoryLocal => 'الحفظ المحلي';

  @override
  String get sourcePickerHelp =>
      'اختر مصدر ومجلد وسائل الإعلام.السباق يُمكّن فقط من إنشاء مؤشر دون تحميل الملفات، ويظهر الفيديو على الصفحة الرئيسية كما هو الحال مع العثور عليها.';

  @override
  String get sourceChooseMediaFolder => 'اختيار ملف وسائل الإعلام';

  @override
  String get sourceAddFolderToLibrary => 'إضافت ملفات إلى المكتبة';

  @override
  String get sourceConnect => 'الاتصال';

  @override
  String get homeAddSourceHelp =>
      'إضافة ملف وسائل الإعلام وسوف تظهر فيديوك هنا كما تم العثور عليها.';

  @override
  String get addVideo => 'ارفع الفيديو';

  @override
  String get addAndShowHome => 'إضافت و عرض على المنزل';

  @override
  String get homeScanScope => 'مقاطع الفيديو أو المكتبة';

  @override
  String get homeScanScopeHelp =>
      'يظهر الفيديو هنا و في ملفات الترجمة على الصفحة الرئيسية. اختر مشاركة أو حزمة أو المكتبة التالية إذا تم إرسالها.';

  @override
  String get homeSavedConnections => 'إنقاذ الاتصال';

  @override
  String get homeBindingFailed =>
      'تم تخزين الاتصال، ولكن لم يتم إضافة أفلام إلى الصفحة الرئيسية. استعادة هنا أو اختر الاتصال المختبر من إضافة أفلام.';

  @override
  String homeFindingVideos(int count) {
    return 'البحث عن أشرطة الفيديو · $count العثور على';
  }

  @override
  String get homeScanInterrupted =>
      'يتم إغلاق الصوت.فيديوهات تم العثور عليها بالفعل متاحة.';

  @override
  String get homeNoVideos => 'لم يتم العثور على أي مقاطع في هذا المجال.';

  @override
  String get homeAdjustScope => 'اختيار ملف آخر';

  @override
  String get remotePlatformTitle => 'منصة التخزين';

  @override
  String get remotePlatformHint =>
      'تسجيل الدخول لتسريع منصة Relay اللوحات والخدمات التي تم توزيعها على هذا الجهاز.';

  @override
  String get remotePlatformLogin => 'إشارة في';

  @override
  String get remotePlatformGoogle => 'ابدأ مع Google';

  @override
  String get remotePlatformApple => 'استمر مع Apple';

  @override
  String get remotePlatformSocialEmailRequired =>
      'يمنحك إمكانية الوصول إلى البريد الإلكتروني وتحاول مرة أخرى.بإمكانك أن تعمل مع Apple، أو مشاركة أو إخفاء البريد الإلكتروني الخاص بك.';

  @override
  String get remotePlatformSocialFailed =>
      'لم يتم إكمال التسجيل.محاولة مرة أخرى.';

  @override
  String get remotePlatformSocialUnavailable =>
      'هذه الطريقة للتسجيل ليست متاحة حتى الآن.';

  @override
  String get remotePlatformLogout => 'تسجيل الخروج';

  @override
  String get remotePlatformRestore => 'استخدام منصة التخزين';

  @override
  String get remotePlatformActive => 'استخدام منصة التكوين';

  @override
  String get remoteCustomActive => 'استخدام التكوين المختص';

  @override
  String get remotePlatformEmail => 'حساب البريد الإلكتروني';

  @override
  String get remotePlatformAutomatic =>
      'يتم اختيارها تلقائيًا من قبل Connector';

  @override
  String get remotePlatformNode => 'إرسال Node';

  @override
  String get remotePlatformEmpty =>
      'لا نستطيع أن نكون مستعدين للانتقال من جديد بعد أن يُسمح أحد المستخدمين بالانتقال من جديد.';

  @override
  String get remotePlatformNoServices =>
      'هذا الجهاز لا يحصل على أي خدمات حتى الآن.';

  @override
  String get remotePlatformExpired =>
      'تحديث للحصول على أحدث إعدادات منصة.الإعدادات الأخيرة لا تزال تستخدم.';

  @override
  String remotePlatformRequestFailed(String code) {
    return 'الطلب على منصة لم يسبق له ذلك: $code';
  }

  @override
  String get remotePlatformNodeUnavailable =>
      'الانتظار لنتوقع أن يتصلك بتقارير قناة الـ Relay';

  @override
  String get remoteNodeTest => 'اختبار النجوم';

  @override
  String get remoteNodeTestHint =>
      'تحقق من اتصال هذه الجهاز TCP/TLS إلى محطات Relay. تحقق من الخدمات المنزلية بشكل منفصل. تستخدم التطبيق محطات التي تختارها Connector.';

  @override
  String get remoteNodeUnreachable => 'لا يمكن الوصول إليه';

  @override
  String remoteNodeLatency(int ms) {
    return '$ms ميغابايت';
  }

  @override
  String get remotePlatformNotLoaded =>
      'لا يمكنك تحميل إعدادات منصة.إعادة تشغيل للحاج مرة أخرى.';

  @override
  String get remotePlatformRegister => 'تسجيل حساب على منصة';

  @override
  String get remotePlatformRegisterHint =>
      'اكتب البريد الإلكتروني الخاص بك، وسوف نسمح لك بطاقة 6 أرقام لإكمال التسجيل.';

  @override
  String get remotePlatformSendRegistration => 'إرسال رمز التحقق';

  @override
  String get remotePlatformRegistrationSent =>
      'إذا تم تسجيل هذا البريد الإلكتروني، تم إرسال رمز التحقق.';

  @override
  String remotePlatformCodeSentTo(String email) {
    return 'اكتب الكود الذي تم إرساله إلى $email وستحدد كلمة المرور.';
  }

  @override
  String get remotePlatformCode => 'رمز التحقق';

  @override
  String get remotePlatformNewPassword => 'كلمة المرور (أقل من 12 شخصية)';

  @override
  String get remotePlatformConfirmPassword => 'تأكيد كلمة المرور';

  @override
  String get remotePlatformCompleteRegistration => 'إنشاء حساب';

  @override
  String get remotePlatformResendCode => 'إرسال الكود';

  @override
  String remotePlatformResendCodeIn(int seconds) {
    return 'إعادة تدوير في ${seconds}s';
  }

  @override
  String get remotePlatformChangeEmail => 'تغيير البريد الإلكتروني';

  @override
  String get remotePlatformInvalidCode => 'رمز التحقق غير صحيح.';

  @override
  String get remotePlatformCodeExpired =>
      'هذا الكود قد انتهى أو كان هناك الكثير من محاولات الخطأ.';

  @override
  String get remotePlatformPasswordTooShort =>
      'يجب أن يكون رمزك على الأقل 12 شخصاً.';

  @override
  String get remotePlatformPasswordMismatch => 'كلمة المرور لا تتوافق.';

  @override
  String get remotePlatformRegistered => 'تحميل حسابك مع كلمة المرور الجديد';

  @override
  String get remotePlatformInvalidEmail => 'أدخل عنوان بريد إلكتروني صحيح.';

  @override
  String get remotePlatformRegistrationFailed =>
      'تعذّر إكمال التسجيل. حاول مرة أخرى.';

  @override
  String get remoteTabCloud => 'الشمس';

  @override
  String get remoteTabLocal => 'الإيرادات المحلية';

  @override
  String get remoteModeActive => 'في الاستخدام';

  @override
  String get remoteModeInactive => 'لا تستخدم';

  @override
  String get remoteCloudInactiveHint =>
      'يتم استخدام الوصول عن بعد باستخدام إرسال محلي. تمكن إعدادات الشبكة من التبديل.';

  @override
  String get remoteLocalInactiveHint =>
      'يتم استخدام الوصول عن بعد باستخدام إعدادات الشبكة.سمح للمدخل المحلي بالبدء.';

  @override
  String get remoteLocalEmptyHint =>
      'إدخال إعدادات من Relay لاستخدامها للمساعدة على الوصول عن بعد على الفور.';

  @override
  String get remoteEnableCloud => 'إمكانية تشغيل منصة Cloud Configuration';

  @override
  String get remoteEnableLocal => 'إمكانية استيراد المحلية';

  @override
  String get remoteEnableCloudConfirmTitle => 'التبديل إلى تصميم الضوء؟';

  @override
  String get remoteEnableCloudConfirmMessage =>
      'تظل الإعدادات المحلية على هذا الجهاز. يمكنك التبديل مرة أخرى في أي وقت.';

  @override
  String get remoteEnableLocalConfirmTitle => 'التبديل إلى الإيرادات المحلية؟';

  @override
  String get remoteEnableLocalConfirmMessage =>
      'حسابك في الهواتف المحمولة يظل متصلًا. يمكنك التبديل مرة أخرى في أي وقت.';

  @override
  String get remoteImportReplaceCloudTitle => 'إرسال وتبادلها؟';

  @override
  String get remoteImportReplaceCloudMessage =>
      'ينتقل الوصول عن بُعد فورًا إلى الإعدادات المستوردة. للعودة، انتقل إلى تبويب «السحابة».';

  @override
  String get remoteClearActiveMessage =>
      'إزالة إرسال محلي ومواصفاتها من هذا الجهاز.إزالة الوصول عن بعد إلى تشكيل الضوء.';

  @override
  String get remoteSwitched => 'التبديل';

  @override
  String get remoteSwitch => 'التبديل';

  @override
  String get tmdbCloudHint => 'OpenPlayX يبحث عن TMDB لك بدون مفتاح API.';

  @override
  String get tmdbLocalHint =>
      'اتصل مباشرة إلى TMDB باستخدام مفتاح API الخاص بك.';

  @override
  String get voiceCloudHint =>
      'يُرسل الصوت عبر OpenPlayX إلى OpenAI لتحويله إلى نص. لا حاجة إلى مفتاح API.';

  @override
  String get voiceConnectionOk =>
      'يتم الاتصال.خدمة الترجمة اتفقت على صوتي الاختبار.';

  @override
  String get voiceConnectionTimeout =>
      'التحقق من نقطة الاتصال و الشبكة ، ثم محاولة أخرى.';

  @override
  String get voiceConnectionTestHint =>
      'يترك ثانية من الصمت، لا يستخدم ميكروفون أو تخزين التغييرات.';

  @override
  String get llmModelSettings => 'نموذج الترجمة (LLM)';

  @override
  String get whisperModelSettings => 'نموذج التسلية';

  @override
  String get assistantAdvancedSettings => 'الإعدادات المتقدمة';

  @override
  String get settingsPlayer => 'المشغّل';

  @override
  String get settingsSubtitles => 'الترجمة النصية';

  @override
  String get connectorSources => 'من Connector';

  @override
  String get connectorSourceDiscovered =>
      'تم اكتشافها تلقائيا. تسجيل الدخول لتحديد ملف.';

  @override
  String get connectorSourceLogin => 'انقر على و اتصل بنا';

  @override
  String get connectorSourceSetup => 'خدمة الاتصال';

  @override
  String get connectorSourceManaged =>
      'يتم إدارة إعدادات الخدمة من خلال Connector. Login و Folder على هذا الجهاز.';

  @override
  String get connectorSourceHide => 'إخفاء على هذه الجهاز';

  @override
  String get connectorSourceHideHelp =>
      'هذا يخفي المصدر من هذه القائمة. يتم الحفاظ على التسجيل والمجلدات، ويظل المحتوى المنزل الموجود متاحاً.';

  @override
  String get connectorSourcesHidden => 'مصادر مخفية';

  @override
  String get connectorSourceRestore => 'استعادة';

  @override
  String get connectorSourceNoneHidden => 'لا مصادر مخفية';

  @override
  String get connectorSourceDisabled => 'الخدمات الممنوحة';

  @override
  String get connectorSourceRemoved => 'خدمة إزالة';

  @override
  String get connectorSourceSync => 'مصادر Sync';

  @override
  String get connectorSourceSyncFailed =>
      'لا يمكن أن تنسق. يتم حفظ قائمة مصدرك السابقة الناجحة.';

  @override
  String get connectorSourceConnectionSettings => 'إعدادات الاتصال';

  @override
  String get connectorSourceLoginHelp =>
      'استخدم حساب المورد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد المواد.';

  @override
  String get connectorSourceRemoteOnlyHelp =>
      'تستخدم هذه الخدمة حالياً الوصول عن بعد. SMB LAN تحويل تحتاج إلى نقل محلي آمن مع دعم.';

  @override
  String get connectorSourcePending => 'لم تتصل بعد';

  @override
  String get connectorSourceLan => 'LAN الاتصال';

  @override
  String get connectorSourceRemote => 'الاتصال عن بعد';

  @override
  String get connectorSourceLoginDiscover => 'انقر هنا لتحديد مصادر';

  @override
  String get connectorSourceDetails => 'تفاصيل الخدمة';

  @override
  String get connectorSourceAccount => 'التحقق من الحساب المطلوب';

  @override
  String get connectorSourceProtocolChanged =>
      'تغير نوع الخدمة.إعادة تشغيل الاتصال.';

  @override
  String get connectorSourceNotReady =>
      'لم يتمكن المشترك من الوصول إلى مسار حتى الآن.';

  @override
  String get connectorSourceClearLocal => 'تصميم جهاز واضح';

  @override
  String get connectorSourceClearLocalHelp =>
      'إزالة الوثائق والمجلات من هذه الجهاز، وإخفاء المصدر.لا تزال الشبكة تشارك الخدمة.إعادة مصدر لتحديدها مرة أخرى.';

  @override
  String get asrPlatform => 'إعادة التعرف على الهواتف الذكية في الهواتف الذكية';

  @override
  String get asrPlatformHint =>
      'لا حاجة إلى إعداد. يتم تحميل الصوت إلى الزاوية.';

  @override
  String get asrLocal => 'نموذج الأجهزة';

  @override
  String get asrLocalHint => 'تحميل نموذج أولاً.الأصوات تتبنى على هذا الجهاز.';

  @override
  String get asrCustom => 'كوستاريكا API';

  @override
  String get asrCustomHint =>
      'اتصل بخدمة التعرف على الكلمة الخاصة بك باستخدام OpenAI متوافق API.';

  @override
  String get asrProtocol => 'بروتوكول API';

  @override
  String get asrGenerateWhole => 'إنشاء أسماء كاملة';

  @override
  String asrChunkProgress(String done, String total) {
    return 'اكتمل $done من أصل $total مقطعًا. أعد المحاولة للمتابعة.';
  }

  @override
  String get asrBusyRetry =>
      'العثور على المتاجر التي تشتريها، ثم انتقل إلى حيث توقفت.';

  @override
  String get asrPlatformUnavailable =>
      'الحد الأقصى لتمثيل العثور عبر الإنترنت.العودة إلى أخر أو تغيير الخدمات.';

  @override
  String get plPictureInPicture => 'صورة في صورة';

  @override
  String get plExitPictureInPicture => 'إخراج صورة في الصورة';

  @override
  String get plPictureInPictureFailed =>
      'لا يمكنك البدء في التصوير في الصورة.حاول مرة أخرى.';

  @override
  String get alignTitle => 'Subtitle التوازن';

  @override
  String get alignAuto => 'التوازن المحدد';

  @override
  String get alignManual => 'الدفع الدائم';

  @override
  String get alignHistory => 'تاريخ التوازن';

  @override
  String get alignIntro =>
      'اختار SRT الذي يتوافق بالفعل مع هذا الفيديو ويستخدم نفس لغة الحوار.';

  @override
  String get alignSource => 'الترجمة الحالية';

  @override
  String get alignReference => 'اختياره لترجمة SRT';

  @override
  String get alignStart => 'بدء التوازن';

  @override
  String get alignReading => 'قراءة الملفات التالية...';

  @override
  String get alignMatching => 'تحديد موعد الدخول والبحث عن موعد...';

  @override
  String get alignResult => 'إعدادات مستعدة للتنقيب';

  @override
  String get alignReview => 'التوازن يحتاج إلى التحقق';

  @override
  String get alignReviewHelp =>
      'لا تتغير الأصوات. تحقق من النسخة المذكورة واللغات، أو تحقق من التوقف عن العمل من قبل.';

  @override
  String get alignApply => 'استخدم الكمبيوتر المرتبطة';

  @override
  String get alignPreview => 'مشاهدة في لعبة';

  @override
  String get alignOriginal => 'العودة إلى الأصل';

  @override
  String get alignApplied => 'الترجمة المطبوعة المستخدمة';

  @override
  String get alignPreviewing => 'مشاهدة الترجمة المرتبطة بـ subtitle';

  @override
  String get alignRetained => 'يمكنك العودة إلى العناوين الأصلية.';

  @override
  String get alignCoverage => 'التفاعلات المباشرة';

  @override
  String get alignError => 'أندرويد P95';

  @override
  String get alignScale => 'نموذج الوقت';

  @override
  String get alignOffset => 'إزاحة الخط الزمني';

  @override
  String get alignInvalid => 'إشارات غير صحيحة بعد التوازن';

  @override
  String get alignEvidence =>
      'تقييم الأرقام مع التركيز، وليس احتمالية الصواب. فقط تحسينات ثابتة ومتنوعة متاحة.';

  @override
  String get alignChooseFiles =>
      'اختر عنواناً محليًا SRT ووصفًا مختلفًا SRT أولاً.';

  @override
  String get alignInsufficient =>
      'أقل من خطوط مختلفة تتوافق معها.حاول إرسال إشارة في نفس اللغات واللغات.';

  @override
  String get alignReadFailed =>
      'لا يمكنك قراءة أو معالجة هذه الترجمة.استخدام ملفات UTF-8 SRT معتمدة حتى 4 MB و 12,000 علامات.';

  @override
  String get alignApplyFailed =>
      'لا يمكنك تغيير الملفات. تحقق من المسار المختار وتجديد.';

  @override
  String get alignSourceChanged =>
      'الترجمة المختارة تغيرت.إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة إعادة.';

  @override
  String get alignDelayHelp =>
      'تظهر القيم الإيجابية القوائم في وقت لاحق، وتظهر القيمة الإيجابية في وقت سابق.';

  @override
  String get alignHistoryEmpty =>
      'لم يتم تطبيق أي توازن في هذه الجلسة المباشرة.';

  @override
  String get alignHistorySession =>
      'التاريخ هو بالنسبة إلى هذه الجلسة. يتم الحفاظ على نسخ تم إنشاؤها في تخزين التطبيقات.';

  @override
  String get alignCollapse => 'انقضى وواصل التفكير';

  @override
  String get alignPreviewAnchor => 'انخفض إلى التحقق من الوقت';

  @override
  String get alignReset => 'إعادة تأخير';

  @override
  String get alignReferenceSaved => 'استخدامه بوصفه نصاً إعلامياً';

  @override
  String get alignTvNoReference =>
      'لا توجد ترجمة مرجعية بعد. نزّل أولاً ملف SRT مطابقًا من الترجمات عبر الإنترنت، أو استخدم الإزاحة اليدوية.';

  @override
  String get alignNoSource =>
      'اختر ترجمة خارجية أو محفوظة بتنسيق SRT للمزامنة. لا تُدعم هنا الترجمة المضمّنة أو المعتمدة على الصور.';

  @override
  String get webPlaybackTitle => 'التشغيل عبر الويب';

  @override
  String get webPlaybackDescription =>
      'شاهد الوسائط المشتركة في متصفح متصل بالشبكة المحلية نفسها.';

  @override
  String get webPlaybackEnabled => 'تفعيل التشغيل عبر الويب';

  @override
  String get webPlaybackInterface => 'واجهة الشبكة';

  @override
  String get webPlaybackNoNetwork =>
      'لم يُعثر على عنوان IPv4 محلي. اتصل بشبكتك المحلية وحاول مرة أخرى.';

  @override
  String get webPlaybackAddress => 'عنوان المتصفح';

  @override
  String get webPlaybackPreview => 'فتح المتصفح';

  @override
  String get webPlaybackPairing => 'ربط جهاز';

  @override
  String get webPlaybackCode => 'رمز الإقران';

  @override
  String get webPlaybackCodeHelp =>
      'افتح العنوان أعلاه على جهاز آخر وأدخل هذا الرمز. يبقى الرمز صالحًا لمدة 5 دقائق.';

  @override
  String get webPlaybackRefreshCode => 'إنشاء رمز إقران جديد';

  @override
  String get webPlaybackExpired => 'انتهت صلاحية الرمز. أنشئ رمز إقران جديدًا.';

  @override
  String get webPlaybackShare => 'المجلدات المشتركة';

  @override
  String get webPlaybackShareHelp =>
      'تُشارك المجلدات المحدّدة والمفعّلة فقط. يؤدي إيقاف المشاركة إلى إيقاف التشغيل.';

  @override
  String get webPlaybackNoScopes => 'أضف مجلدًا إلى مكتبتك وافحصه قبل مشاركته.';

  @override
  String get webPlaybackSessions => 'المشاهدة الآن';

  @override
  String get webPlaybackNoSessions => 'لا توجد أجهزة تشاهد حاليًا.';

  @override
  String get webPlaybackEndSession => 'إنهاء التشغيل عن بُعد';

  @override
  String get webPlaybackDirect => 'تشغيل مباشر · الجودة الأصلية';

  @override
  String get webPlaybackKeepOpen =>
      'أبقِ التطبيق مفتوحًا. تختلف التنسيقات المدعومة حسب المتصفح.';

  @override
  String get webPlaybackHttpNotice =>
      'استخدم هذه الميزة على شبكة محلية موثوقة. حركة مرور HTTP غير مشفّرة. يؤدي إيقاف الخدمة إلى قطع الاتصال بجميع الأجهزة.';

  @override
  String get webPlaybackFailed =>
      'تعذّر تحديث التشغيل عبر الويب. تحقّق من الشبكة وتأكّد من أن المنفذ 8090 متاح.';

  @override
  String get webPlaybackCopied => 'تم نسخ العنوان';

  @override
  String get webPlaybackStopped => 'الخدمة متوقفة';

  @override
  String get tvViewDetails => 'مشاهدة التفاصيل';

  @override
  String get tvSeekHint =>
      'left / right to preview · Confirm to seek · Back to cancel';

  @override
  String get tvPreciseHint => 'أعلى للتحديد الدقيق';

  @override
  String get syncTitle => 'المساحة المشتركة';

  @override
  String get syncDescription =>
      'مشاركة الإختيارات، وحدات الموارد، ومشاهدة التاريخ.';

  @override
  String get syncEnable => 'إمكانية تشغيل Space Sync';

  @override
  String get syncDisable => 'إلغاء Sync';

  @override
  String get syncNow => 'المزامنة الآن';

  @override
  String get syncEnabled => 'Space Sync قابلة للتطبيق';

  @override
  String get syncDisabled => 'Space Sync متوقف';

  @override
  String get syncCoverageTitle => 'ما هي syncs';

  @override
  String get syncCoverageEntry => 'ما هي syncs';

  @override
  String get syncCoverageEntryHint =>
      'انظر، حسب نوع المصدر، ما إذا كانت الاتصالات، كلمات المرور، ورقم وسائل التواصل الاجتماعي، ومشاهدة تاريخ تشغيل.';

  @override
  String get syncCoverageIntro =>
      'بعد بدء تشغيل المساعدة، يقوم الفضاء بتحويل مصادر وسائل الإعلام لهذا الجهاز كما هو موضح أدناه.';

  @override
  String get syncCoverageSource => 'المصدر';

  @override
  String get syncCoverageConnection => 'الاتصال';

  @override
  String get syncCoverageSecret => 'كلمة المرور';

  @override
  String get syncCoverageLibrary => 'وسائل الإعلام & التاريخ';

  @override
  String get syncCoverageNetwork => 'SMB, WebDAV, FTP, SFTP, S3';

  @override
  String get syncCoverageMediaServers => 'Jellyfin، Emby، Plex';

  @override
  String get syncCoverageCloudDrives => 'OneDrive، Dropbox، Google Drive';

  @override
  String get syncCoverageLocal => 'أسطوانة محلية، DLNA';

  @override
  String get syncCoverageAuto => 'المشاركة';

  @override
  String get syncCoverageEncrypted => 'التشفير';

  @override
  String get syncCoverageSynced => 'الأبناء';

  @override
  String get syncCoverageAccountFolder => 'حساب & ملف';

  @override
  String get syncCoverageSignInEach => 'إشارة إلى كل';

  @override
  String get syncCoverageStaysLocal => 'هذا الجهاز';

  @override
  String get syncCoverageNotSynced => 'لا';

  @override
  String get syncCoverageNoteSecrets =>
      'يتم تشغيل كلمة المرور والطباعة المتنقلة مع مفتاح الفضاء، ولا يظهرها المورد أبدا.';

  @override
  String get syncCoverageNoteWebdav =>
      'WebDAV يتضمن Jianguoyun و 123 Cloud Drive.';

  @override
  String get syncCoverageNoteHistory =>
      'لا يتم إدخال تاريخ الساعة المحلية الموجودة تلقائياً.';

  @override
  String get syncCoverageNoteJoin =>
      'عند الانضمام إلى مساحة موجودة، تترك مصادر هذه الجهاز موجودة من ذلك وتعود مرة أخرى إذا خرجت.';

  @override
  String get syncCoverageNoteDelete =>
      'إزالة اتصال متصل على جهاز واحد يزيلها فقط من هذا الجهاز.';

  @override
  String get syncCoverageAccept => 'موافق وواصل';

  @override
  String syncCatalogProgress(int done, int total) {
    return 'الكاتدرائية وسائل الإعلام المرفقة: $done / $total';
  }

  @override
  String syncFailure(String code) {
    return 'لا يمكن إكمال تنسيق ($code).';
  }

  @override
  String get syncMemberPaused =>
      'قد انتهت خطة Space أو تغيرت، لذلك يتم إلغاء تلقائياً لمساعدتك.';

  @override
  String get syncSources => 'مصادر مشتركة';

  @override
  String get syncResources => 'الموارد و مشاهدة التاريخ';

  @override
  String get syncHistory => 'مشاهدة التاريخ';

  @override
  String get syncHistoryNotSynced =>
      'لا يتم تشغيل هذا الملف حتى الآن. تحقق من مصدرها ومستوى تشغيلها في الإعدادات.';

  @override
  String get syncHistoryEmpty => 'لا تنظر إلى التاريخ حتى الآن.';

  @override
  String get syncRestore => 'استعادة هذه النقطة';

  @override
  String get syncRestoreConfirm =>
      'سجل النقطة الحالية في التاريخ وبدء جلسة جديدة في النقطة المختارة؟';

  @override
  String get syncConflict => 'جهاز آخر يغير هذه البيانات';

  @override
  String get syncConflictDescription =>
      'يتم تحديد الوضع الأخير قبل اختيار أي تغييرات يجب الحفاظ عليها.';

  @override
  String get syncKeepMine => 'احرصي على التغيير';

  @override
  String get syncKeepCloud => 'استخدام نظام Cloud State';

  @override
  String get syncCandidates => 'تحميل المستشارين عبر الإنترنت';

  @override
  String get syncEmpty => 'لا توجد أرقام مشتركة حتى الآن.';

  @override
  String get syncOnlyEpisode => 'خيار الملف: هذا الملف فقط';

  @override
  String get syncWholeSeries => 'اختياري: مجموعة كاملة';

  @override
  String get syncReplace => 'تأكيد استبدال المحتوى';

  @override
  String get syncReplaceConfirm =>
      'هل ستحصل على شخصية الموارد الجديدة لهذا المحتوى؟ سيبقى تاريخ المراجعة القديمة مع الموارد الأصلية.';

  @override
  String get syncLegacyDatabase =>
      'هذه المكتبة القديمة تتطلب نقلًا واضحًا. تم حفظ البيانات الخاصة بها، وطبقها قبل التحويل.';

  @override
  String get syncPublicTemplate => 'مكتب مصدر مشترك ومبادئ التحقق';

  @override
  String get syncScanRoots => 'أدوات التحكم النسبية ( واحد لكل خط)';

  @override
  String get syncScanExclusions => 'إزالة متصلة ( واحد لكل خط)';

  @override
  String get syncMediaOverrides => 'العمل الفني المشترك والبيانات المترتبة';

  @override
  String get syncHidden => 'إخفاء في هذه الحساب';

  @override
  String get syncTitleOverride => 'عرض عنوان';

  @override
  String get syncOverviewOverride => 'وصف';

  @override
  String get syncArtworkKey => 'مسار ملصق TMDB (اختياري)';

  @override
  String get syncDiscardCandidate =>
      'الحفاظ على نقطة الضوء و الحفاظ على التاريخ';

  @override
  String get syncStateWatched => 'مارك يراقب';

  @override
  String get syncStateUnwatched => 'مارك لا يزال';

  @override
  String get syncStateClear => 'التقدم الحالي واضح';

  @override
  String get syncDevice => 'الجهاز';

  @override
  String get syncEvent => 'حدث';

  @override
  String get syncCurrent => 'النقطة الحالية من النقطة';

  @override
  String get syncRuleSaveFailed =>
      'لم يتم تخزين قواعد الترجمة المشتركة؛ فإن هذا الاختيار على الانضمام لا يزال محليًا.';

  @override
  String get syncRevoke => 'إلغاء الوصول إلى Sync';

  @override
  String get syncRevokeConfirm =>
      'إلغاء الوصول إلى تثبيت هذه الجهاز؟ البيانات المطبقة في المطبقة المطبقة تظل محددة.';

  @override
  String get syncReactivate => 'تسجيل الدخول مرة أخرى لتعويض هذه الجهاز';

  @override
  String get syncDevices => 'أجهزة Sync';

  @override
  String get syncThisDevice => 'هذا الجهاز';

  @override
  String get syncSpaceTitle => 'مساحة مشتركة';

  @override
  String get syncSpaceDescription =>
      'مشاركة وسائل التواصل الاجتماعي الخاصة بك ومشاهدة التاريخ على مختلف الأجهزة.';

  @override
  String get syncSpaceCreating => 'إنشاء مساحاتك...';

  @override
  String get syncSpacePreparingDevice =>
      'إعداد هذا الجهاز لتمكين الوصول المباشر والسلبي ...';

  @override
  String get syncSpaceCreate => 'إنشاء مساحة مشتركة';

  @override
  String get syncSpaceJoin => 'الانضمام من جهاز جديد';

  @override
  String get syncSpaceCreateHint =>
      'لا تحتاج إلى البريد الإلكتروني. يمكنك تعيين كلمة المرور في الفضاء. يصبح هذا الجهاز مدير، ويقوم مصادره وموقع مشاهدة بهذه الفضاء الجديدة.';

  @override
  String get syncSpaceJoinHint =>
      'على جهاز ما بالفعل في الفضاء، قم بتحريك الكود QR أو إدخال الكود لتشجيع.';

  @override
  String get syncSpaceRecover => 'استعادة الفضاء';

  @override
  String get syncSpaceEmailRegisterAction => 'التسجيل';

  @override
  String get syncSpaceEmailLoginAction => 'إشارة في';

  @override
  String get syncSpaceRecoverAction => 'استعادة';

  @override
  String get syncSpaceJoinAction => 'انضمام';

  @override
  String get syncSpaceCreateAction => 'إنشاء';

  @override
  String get syncSpaceEmailRegisterHint =>
      'تسجيل مع رمز يتم إرساله إلى بريدك الإلكتروني، ثم تسجيل الدخول.';

  @override
  String get syncSpaceEmailRegister => 'إنشاء حساب بريد إلكتروني';

  @override
  String get syncSpaceEmailLoginHint =>
      'بالنسبة لأولئك الذين لديهم حساب بريد إلكتروني.';

  @override
  String get syncSpaceEmailLogin => 'تسجيل الدخول مع البريد الإلكتروني';

  @override
  String get syncSpaceEmailFooter =>
      'يمكنك تعيين كلمة المرور على الفور لتنزيل كلمة المرور الخدمية المزودة على الأجهزة الجديدة.';

  @override
  String get syncSpaceEmailSection => 'حساب البريد الإلكتروني';

  @override
  String get syncSpaceRecoverHint =>
      'إذا ربطت عنوان بريد إلكتروني، فاستخدمه لتسجيل الدخول. وإلا فأدخل معرّف المساحة وكلمة مرورها. تجد المعرّف في إعدادات المساحة.';

  @override
  String get syncSpaceJoinByDevice => 'الانضمام من جهاز آخر';

  @override
  String get syncSpaceJoinExisting => 'الانضمام إلى مساحة موجودة';

  @override
  String get syncSpaceRecommended => 'بدون البريد الإلكتروني';

  @override
  String get syncSpaceRecoveryKey => 'مفتاح استرداد';

  @override
  String get syncSpaceRecoveryWarning =>
      'احفظ هذا المفتاح في مكان آمن. قد يمنحك الوصول إلى مساحة مشتركة الخاصة بك. إذا فقدت كل جهاز و هذا المفتاح، لا يمكن استرداد المساحة.';

  @override
  String get syncSpaceNoKey =>
      'لا يوجد أي مفتاح استرداد موجود في هذه الجهاز. يمكنك إنشاء مفتاح استرداد.';

  @override
  String get syncSpaceCopyKey => 'كاميرا مفتوحة';

  @override
  String get syncSpaceSavedKey => 'لقد حصلت على مفتاح';

  @override
  String get syncSpaceRotateKey => 'استبدال مفتاح الاسترداد';

  @override
  String get syncSpaceRotateWarning =>
      'سوف يتوقف مفتاح الاسترداد السابق عن العمل. لا تزال الأجهزة المرتبطة متصلة. حفظ مفتاح بديل.';

  @override
  String get syncSpaceWaiting =>
      'اطلب من مستشاري فتح Share & Sync → Add a device on an existing device و تحقق أو إدخال هذا الكود.';

  @override
  String get syncSpaceExpires =>
      'لا يتم مشاركة البيانات حتى يتم تصحيح جهاز موجود.';

  @override
  String syncSpaceSafetyCode(String code) {
    return 'كود الأمان $code';
  }

  @override
  String get syncSpaceKeyWaiting =>
      'على جهاز يزامن كلمات المرور بالفعل، افتح المشاركة والمزامنة ← إدارة الأجهزة ← إضافة جهاز. امسح رمز QR هذا ضوئيًا ووافق على طلب الإقران.';

  @override
  String get syncSpaceKeyMissing =>
      'الكلمات السرية لم تتم تشخيصها إلى هذا الجهاز حتى الآن';

  @override
  String get syncSpaceKeyMissingDescription =>
      'إلغاء هذا الجهاز باستخدام كلمة المرور الفردية الخاصة بك.';

  @override
  String get syncSpaceGetKey => 'إرسال من جهاز آخر';

  @override
  String get syncSpaceApprove => 'اشترى جهاز';

  @override
  String get syncSpaceVerify =>
      'تحقق من اسم الجهاز و رمز التوافق.تأمين يمنح هذا الجهاز إمكانية الوصول إلى المكتبة المشتركة وخدمات وسائل الإعلام عن بعد.';

  @override
  String get syncSpaceReject => 'ردع';

  @override
  String get syncSpaceCode => 'الكود الكود';

  @override
  String get syncSpaceScan => 'تحليل رقم الجهاز الجديد QR';

  @override
  String get syncSpaceCameraFallback =>
      'الكاميرا غير متوفرة أو إلغاء الوصول. اذهب إلى الوراء وإدخال الكود.';

  @override
  String get syncSpaceRequestFailed =>
      'تحقق من الاتصال الخاص بك و المفتاح أو الكود.إذا تم إلغاء التوافق أو تم إلغاء ذلك، قم بإرسال كود جديد.';

  @override
  String get syncSpaceRetry => 'احصل على كود جديد';

  @override
  String get syncSpaceLeave => 'إزالة هذا المجال';

  @override
  String get syncSpaceLeaveWarning =>
      'للانضمام مرة أخرى، قم بتسجيل الدخول مع البريد الإلكتروني المرتبطة أو باستخدام Space ID و Space password. Disconnecting ends sync and remote access on this device. It removes the space\'s sources, view history, and settings here and restores your previous local content.';

  @override
  String get syncSpaceLinkAccount => 'رابط حساب بريد إلكتروني';

  @override
  String get syncSpaceAccountLinked => 'حسابات البريد الإلكتروني المرتبطة';

  @override
  String get syncSpaceAccountDescription =>
      'اتصل بالبريد الإلكتروني لتصل إلى هذا المجال معها.';

  @override
  String get syncSpaceAccountConflict =>
      'هذا الحساب أو الفضاء موجود بالفعل.استخدام الفضاء الحالي؛ لا يتم تجميع البيانات من الفضاءات المختلفة تلقائياً.';

  @override
  String get remoteSpaceHint =>
      'يتم توفير الوصول عن بعد من موقعك.إدارة الأجهزة والتوصل إلى الوصول في إعدادات الموقع.';

  @override
  String get remoteSpaceJoinHint =>
      'الانضمام إلى مساحة في الإعدادات لتسجيل الدخول تلقائيا إلى خدمات وسائل الإعلام عن بعد.';

  @override
  String get userFeedback => 'الاستفادة من feedback المستخدم';

  @override
  String get userFeedbackPlaceholder =>
      'ماذا حدث؟ ماذا كنت تتوقع؟ يرجى تجنب كلمات المرور أو معلومات معقدة أخرى.';

  @override
  String get userFeedbackName => 'الاسم (اختياري)';

  @override
  String get userFeedbackEmail => 'البريد الإلكتروني (اختياري)';

  @override
  String get userFeedbackSubmit => 'إرسال feedback';

  @override
  String get userFeedbackSuccess => 'شكراً على تعليقك!';

  @override
  String get userFeedbackError =>
      'لا يمكن إرسال الترجمة.الرجاء محاولة مرة أخرى.';

  @override
  String get userFeedbackRequired => 'يرجى إدخال وصف.';

  @override
  String get userFeedbackRequiredLabel => ' (مطلوب )';

  @override
  String get userFeedbackUnavailable =>
      'لا توجد أي تعليقات في الوقت الحالي، يرجى محاولة مرة أخرى في وقت لاحق.';

  @override
  String get userFeedbackMessage => 'وصف';

  @override
  String get updateCheck => 'تحقق من التحديثات';

  @override
  String get updateChecking => 'التحقق...';

  @override
  String updateAvailable(String version) {
    return 'إصدار جديد $version متاح';
  }

  @override
  String get updateViewRelease => 'مشاهدة تحديث';

  @override
  String get updateLater => 'بعد ذلك';

  @override
  String get updateIgnore => 'لا تنسى هذه النسخة';

  @override
  String get updateCurrent => 'أنت تستخدم أحدث نسخة متاحة.';

  @override
  String get updateRequiredTitle => 'التحديث مطلوب';

  @override
  String get updateRequiredSync => 'حدّث OpenPlayX لاستئناف مزامنة المساحة.';

  @override
  String get updateAppleTvInstructions =>
      'على Apple TV، افتح App Store وابحث عن OpenPlayX ثم اختر تحديث.';

  @override
  String get updateCheckFailed =>
      'لا يمكنك التحقق من التحديثات.محاولة مرة أخرى.';

  @override
  String get updateOpenFailed => 'لم يتمكن من فتح صفحة التحديث';

  @override
  String get connectorBindTitle => 'اتصل بنا بـ Connector';

  @override
  String get connectorBindHint =>
      'إنتاج قواعد التوافق على صفحة Connector، ثم تسجيلها أو إدخالها هنا.';

  @override
  String connectorBindConfirm(String name, String space, String code) {
    return 'هل تعطي \"$name\" إلى هذا الفضاء؟\n\nالمادة: $space\nكود الحمضيات: $code\n\nوسوف تكون الأجهزة في هذا المجال قادرة على الوصول إلى خدمات الوسائط التي تم نشرها من قبل هذا الاتصال.';
  }

  @override
  String get connectorBindApprove => 'مراجعة وتجميع';

  @override
  String get connectorBindScan => 'كود QR كود';

  @override
  String get connectorBindDone =>
      'يتم التزام الاتصال.الاتصال سوف ينتهي بتنفيذ الاتصال تلقائياً.';

  @override
  String get connectorBindInvalid =>
      'أدخل كوداً متوافقاً على Connector من 10 علماً صحيحًا أو سحب الكود QR.';

  @override
  String get connectorBindExpired =>
      'هذا الكود قد انتهى أو كان مستخدمًا بالفعل.';

  @override
  String get connectorBindFailed =>
      'لا يمكنك اتصال هذا الاتصال. تحقق من اتصالك وتأكد من أن هذا الجهاز هو مدير مساحة.';

  @override
  String get connectorBindAdminRequired =>
      'قم بتسجيل رمز Connector على جهاز إدارة الفضاء.';

  @override
  String get connectorKeyTitle => 'السماح بمزامنة كلمات المرور';

  @override
  String connectorKeyConfirm(String name) {
    return 'هل يمكن لـ \"$name\" تشغيل كلمة المرور الإعلامية؟\n\nتطبق التطبيق مفتاح الفضاء فقط للاتصال هذا. يستخدم مفتاحًا لتبادل كلمة المرور الخدمة بأمان حتى يتمكن أجهزةك من تسجيل الدخول.';
  }

  @override
  String get connectorKeyApprove => 'التوصية';

  @override
  String get connectorKeyNeedsScan =>
      'قم بتسجيل رقم QR على الشبكة. لا يمكن أن يشارك رمز التكامل الكمبيوتر.';

  @override
  String get connectorKeyMissing =>
      'إلغاء التخزين في هذه الجهاز، ثم محاولة مرة أخرى.';

  @override
  String get syncCurrentAccountRole => 'وظيفة الحساب الحالي';

  @override
  String get syncDeviceRoleAdmin => 'مديرية';

  @override
  String get syncDeviceRoleMember => 'أعضاء الأسرة';

  @override
  String get syncDeviceRoleUnknown => 'لم يتم تأكيدها - sync to check';

  @override
  String get syncDeviceRolesHint =>
      'يمكن أن يكون لديك العديد من المديرين.المديرين يصدقون الأجهزة والاتصالات، ويمكن لأفراد أن يشاركوا ويعرفوا وسائل التواصل المشتركة.';

  @override
  String get syncSpaceOverview => 'تفاصيل الفضاء';

  @override
  String get syncSpaceOverviewHint =>
      'كل ما يتصل به هذا الفضاء: الحسابات والمعدات، والاتصالات، والخدمات والموارد المشتركة.';

  @override
  String get syncSpaceId => 'الفضاء ID';

  @override
  String get syncSpaceLinkedEmail => 'البريد الإلكتروني المرتبط';

  @override
  String get syncSpaceNoEmail => 'لا تتصل';

  @override
  String get syncSpaceE2eeKey => 'مفتاح آخر';

  @override
  String get syncSpaceKeyReady => 'تأسست';

  @override
  String get syncSpaceKeyBackedUp => 'إعادة بناء مع مفتاح الاسترداد';

  @override
  String get syncSpaceKeyNone => 'لا تعتمد على';

  @override
  String get syncSpaceRecoveryVersion => 'إعادة بناء المفتاح الإصدار';

  @override
  String get syncSpaceRoles => 'الدور';

  @override
  String syncSpaceRoleCounts(int admins, int members) {
    return 'admin $admins · أعضاء $members';
  }

  @override
  String get syncSpaceResourceSummary => 'وسائل';

  @override
  String syncSpaceResourceCounts(int sources, int resources) {
    return 'مصادر مشتركة $sources · مصادر $resources';
  }

  @override
  String get syncSpaceConnectors => 'متصفح الاندرويد';

  @override
  String get syncSpaceNoConnectors => 'لا توجد أي اتصال متصل بهذه الفضاء.';

  @override
  String get syncSpaceServices => 'خدمات وسائل الإعلام';

  @override
  String get syncSpaceNoServices => 'لا توجد خدمات الإعلام حتى الآن.';

  @override
  String get syncSpaceStatusEnabled => 'مفعّل';

  @override
  String get syncSpaceStatusDisabled => 'متوقف';

  @override
  String get syncSpaceDeviceRevoked => 'أُلغي الوصول';

  @override
  String syncSpaceServiceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خدمة',
      few: '$count خدمات',
      two: 'خدمتان',
      one: 'خدمة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get syncProgressUploads => 'رفع تقدّم التشغيل';

  @override
  String get syncProgressQueued => 'في انتظار تحميل';

  @override
  String get syncProgressQueuedHint => 'يتم تحميلها تلقائيًا عند الاتصال.';

  @override
  String get syncProgressUnmapped => 'في انتظار تسجيل وسائل الإعلام';

  @override
  String get syncProgressUnmappedHint =>
      'يتم التوقف تلقائياً مرة واحدة بعد تسجيل الموارد.';

  @override
  String get syncProgressUploadsFooter =>
      'يعرض هذا القسم تقدّم التشغيل فقط. يظهر تقدم رفع الفهرس في الأعلى.';

  @override
  String get serverEnvironment => 'بيئة الموردين';

  @override
  String get serverProduction => 'خدمة الإنتاج';

  @override
  String get serverTest => 'تحليل المورد (api-local)';

  @override
  String get serverEnvironmentDescription =>
      'إعادة تشغيل التطبيق بعد تغيير الموردين.';

  @override
  String get serverSwitchTitle => 'كيفية تغيير منصة التداول في النسخة القادمة؟';

  @override
  String get serverSwitchDescription =>
      'كل خادم لديه بيانات محددة على الموقع والمواثيق. تبدأ زيارة أولية إلى خادم الاختبار ببطء. إعادة التبديل يعود إلى بيانات الإنتاج الخاص بك. لا يتم حذف ملفات وسائل الإعلام. إلغاء جميع نافذة التطبيقات بالكامل وتفتح مرة أخرى لتطبيق التغييرات.';

  @override
  String get serverRestartRequired => 'إعادة تشغيل المطلوب';

  @override
  String get serverRestartDescription =>
      'يتم تخزين الاختيار. إلغاء جميع نافذة التطبيقات وفتحها مرة أخرى. حتى ذلك الحين، يستمر التطبيق باستخدام خادمها والبيانات الحالية.';

  @override
  String get syncWatchGroup => 'مشاهدة مجموعة';

  @override
  String get syncWatchGroupDefault => 'مجموعة المشاهدة الافتراضية';

  @override
  String get syncWatchGroupIndependent => 'مشاهدة بشكل مستقل (مجموعة جديدة)';

  @override
  String get syncWatchGroupName => 'اسم الجماعة';

  @override
  String get syncWatchGroupHint =>
      'أجهزة في مجموعة مشتركة تتبع التقدم. يمكن لجميع المجموعات مشاهدة وسائل الإعلام المشتركة.';

  @override
  String get syncWatchGroupChangeHint =>
      'سوف تستخدم هذه الجهاز تطور المجموعة الجديدة، وتستمر التقدم السريع والكل يلعب الآن مع المجموعة القديمة.';

  @override
  String get syncScanImage => 'سحابة QR الكود من الصور';

  @override
  String get syncScanImageFailed =>
      'لم يتم العثور على رمز QR صحيح. اختر صورة شاشة متصلة الحالي.';

  @override
  String get spaceManagementTitle => 'المشاركة والمزامنة';

  @override
  String get spaceHomeHint =>
      'إدارة وسائل الإعلام المشتركة، ومجموعات مشاهدة ومعدات متصلة.';

  @override
  String get spaceFamilyWatching => 'عائلتي ترى';

  @override
  String get spaceViewingGroups => 'مشاهدة الجماعات';

  @override
  String get spaceDevicesTitle => 'إدارة الأجهزة';

  @override
  String get spaceMediaConnections => 'وسائل الإعلام والاتصالات';

  @override
  String get spaceSharedMedia => 'محتوى مشترك';

  @override
  String get spaceConnections => 'الوصول عن بعد';

  @override
  String get spaceConnectionDetails => 'اتصال ريد & تشخيص';

  @override
  String get spaceSettingsTitle => 'إعدادات الفضاء';

  @override
  String get spaceSyncPreferences => 'Sync التفاصيل';

  @override
  String get spaceAccountRecovery => 'إدارة الحسابات';

  @override
  String get spaceThisViewingGroup => 'مجموعة هذا الجهاز';

  @override
  String get spaceSearchResources => 'البحث عن الموارد بواسطة الاسم';

  @override
  String get spaceShowMore => 'عرض المزيد';

  @override
  String get subtitleSize => 'حجم Subtitle';

  @override
  String get subtitleDefaultLanguage => 'لغة الترجمة النصية الافتراضية';

  @override
  String get asrOpenAiCompatible => 'OpenAI متوافق';

  @override
  String get errSelectSmbShare => 'اشترى SMB أولاً.';

  @override
  String get errConfigureSmbShare => 'قم بتحديد هدف SMB.';

  @override
  String get errTargetFolderIsFile => 'ملف الهدف هو ملف.';

  @override
  String get errPartialDestinationChanged => 'التغيير الجزئي من الهدف.';

  @override
  String get errInvalidDestinationName => 'ملف المستقبل غير صحيح.';

  @override
  String get errWriteFolderRelative => 'يجب أن يكون الملف متصلًا بالرأس.';

  @override
  String get errTransferTooLarge => 'الملف أكبر من المتوقع';

  @override
  String get errTransferIncomplete => 'تم نقل الملفات غير الكاملة.';

  @override
  String get errDestinationNotDirectory => 'المكان ليس عنوان.';

  @override
  String get errSourceNotWritable => 'مصدر الهدف لا يمكن كتابته.';

  @override
  String get errTransferCancelled => 'إلغاء نقل';

  @override
  String get errTransferSameNameLimit => 'العديد من الملفات ذات نفس الاسم.';

  @override
  String get syncEventPause => 'أُوقف مؤقتًا';

  @override
  String get syncEventComplete => 'اكتمل';

  @override
  String get syncEventExit => 'أُغلق المشغّل';

  @override
  String get syncEventSeekBefore => 'قبل الانتقال إلى موضع آخر';

  @override
  String get syncEventProgress => 'تم حفظ التقدّم';

  @override
  String get syncEventStart => 'بدء التشغيل';

  @override
  String get syncEventBackground => 'انتقل التطبيق إلى الخلفية';

  @override
  String get syncEventMarkWatched => 'وُضع عليه علامة «تمت المشاهدة»';

  @override
  String get syncEventMarkUnwatched => 'وُضع عليه علامة «لم تتم المشاهدة»';

  @override
  String get syncEventClear => 'تم مسح التقدّم';

  @override
  String get syncEventRestoreBefore => 'قبل استعادة التقدم';

  @override
  String get syncEventRestore => 'تمت استعادة التقدّم';

  @override
  String get billingPaymentIssue =>
      'هناك مشكلة مع دفع التجديد الخاص بك. تحديث طريقة الدفع التي كنت قد سجلت.';

  @override
  String get billingConfirmed => 'تم تحديث اشتراكك.';

  @override
  String get billingMemberCount => 'أعضاء المساحة';

  @override
  String get billingRelayTraffic => 'حركة مرور الترحيل';

  @override
  String billingRelayUsage(String used, String total) {
    return '$used / $total غيغابايت';
  }

  @override
  String billingRenewsOn(String date) {
    return 'يتجدد في $date';
  }

  @override
  String billingAccessEnds(String date) {
    return 'التجديد التلقائي متوقف. ينتهي الوصول في $date.';
  }

  @override
  String get billingContactAdmin => 'اتصل بمدير الفضاء الخاص بك لتغيير الخطة.';

  @override
  String get billingRelayContactAdmin =>
      'هذا الفضاء قد خسر من حركة المرور.اتصال مع مدير الفضاء أو الانتظار لفترة الترخيص التالية.';

  @override
  String get billingMemberLimit =>
      'هذا الموقع قد وصل إلى حد مشاركته. اختر عضو متاح لهذا الجهاز أو مراجعة خططك.';

  @override
  String get billingLocalPlayback =>
      'يتشارك الأعضاء هذه الخطة. التشغيل المحلي متاح دائمًا.';

  @override
  String get billingFamilyPlans => 'الأسرة';

  @override
  String get billingContinue => 'متابعة';

  @override
  String get billingConfirmPlan => 'تأكيد الخطة';

  @override
  String billingChannel(String channel) {
    return 'قناة الدفع: $channel';
  }

  @override
  String get billingRenewalTerms =>
      'يتم حسابها شهريا وتجديدها تلقائيًا. تحقق من النسبة النهائية وحتى تاريخ التجديد الذي تدفعه.';

  @override
  String get billingChangeTerms =>
      'عند الشحن ، قم بتحقق الشحن النهائي ، أي إعادة التكاليف ، وعندما يبدأ التغييرات في تأثيرها.';

  @override
  String get billingCancelTerms =>
      'أوقف التجديد التلقائي من المكان الذي اشتركت فيه. تبقى خطتك المدفوعة سارية حتى نهاية فترة الفوترة الحالية، ثم تُطبّق حدود الخطة المجانية.';

  @override
  String get billingManageTerms =>
      'إدارة التجديد، تحديث طريقة الدفع، أو عرض رسوم حيث كنت قد شاركت.';

  @override
  String get billingTitle => 'الاشتراك';

  @override
  String get billingLoginRequired =>
      'تسجيل الدخول وصالحة حسابك في إعدادات الفضاء قبل الشراء.';

  @override
  String get billingUnavailable =>
      'لا توجد معلومات التلقين، يرجى محاولة مرة أخرى في وقت لاحق.';

  @override
  String get billingNotConfigured => 'الاشتراكات غير متاحة بعد.';

  @override
  String get billingRefresh => 'تحديث بيانات الاستخدام';

  @override
  String get billingRestore => 'استعادة المشتريات';

  @override
  String get billingRestoreDone => 'تمت استعادة الاشتراك.';

  @override
  String get billingRestoreNothing => 'لا توجد مشتريات لاستعادتها.';

  @override
  String get billingManage => 'إدارة الاشتراك';

  @override
  String get billingBuy => 'اشترك';

  @override
  String get billingUsed => 'استخدم';

  @override
  String get billingAvailable => 'متاحة';

  @override
  String get billingReserved => 'إحتفاظاً بمرحلة نشاطية فعالة';

  @override
  String get billingHeld => 'بانتظار تسوية الاستخدام';

  @override
  String get billingExpiry => 'نهاية الفترة الحالية';

  @override
  String billingNextPlan(String plan, String date) {
    return 'يتغيّر إلى $plan في $date';
  }

  @override
  String get billingScheduledPlan => 'مجدول';

  @override
  String get billingMonthly => 'لكل شهر';

  @override
  String get billingProcessing => 'في انتظار تأكيد الشراء...';

  @override
  String get billingOriginalChannel =>
      'أدر هذا الاشتراك من المكان الذي اشتريته منه.';

  @override
  String get billingStoreUnavailable =>
      'لا توجد منتجات المتاجر أو المنتجات المخصصة على هذا الجهاز.';

  @override
  String get billingPurchaseFailed =>
      'لا يمكنك تأكيد الشراء.إعادة تشغيل الشراء أو إعادة تشغيل الشراء وحاول مرة أخرى.';

  @override
  String get billingPlanFree => 'مجاني';

  @override
  String get billingPlanFamily6 => 'العائلة الأساسية';

  @override
  String get billingPlanFamily12 => 'العائلة بلس';

  @override
  String get billingPlanRelay30 => 'ترحيل خفيف';

  @override
  String get billingPlanRelay100 => 'ترحيل قياسي';

  @override
  String get billingPlanRelay500 => 'ترحيل موسّع';

  @override
  String get billingRestoreBeforeChange =>
      'استعادة شرائحك قبل تغيير هذا التسجيل.';

  @override
  String get billingPurchaseInProgress =>
      'يتم إجراء شراء بالفعل، إكمال ذلك أو محاولة مرة أخرى في وقت لاحق.';

  @override
  String get billingQuotaExhausted =>
      'هذا الفندق قد خسر من حركة المرور. تحديث أو انتظار فترة الحساب التالي.';

  @override
  String get billingIntro => 'بعض الأماكن للكبار في المنزل.';

  @override
  String get billingCurrentPlan => 'الخطة الحالية';

  @override
  String get billingNoSubscription => 'لا يلزم اشتراك';

  @override
  String get billingFreeDescription => 'يمكنك استخدامها، حتى دون توقيع.';

  @override
  String get billingChoosePlan => 'اختر خطتك';

  @override
  String get billingPricePending => 'السعر غير متاح';

  @override
  String billingMonthlyTraffic(String amount) {
    return '$amount GB / شهر';
  }

  @override
  String billingMembers(int count) {
    return '$count أعضاء الأسرة';
  }

  @override
  String billingSpeed(String amount) {
    return 'حتى $amount MB/s';
  }

  @override
  String get usageTitle => 'الاستخدام';

  @override
  String usageAmount(String amount) {
    return '$amount غيغابايت';
  }

  @override
  String usageTotal(String amount) {
    return 'من $amount GB هذا دورة';
  }

  @override
  String usageUsed(String amount) {
    return '$amount GB المستخدم';
  }

  @override
  String get usageExhausted => 'نفدت الحصة';

  @override
  String usageProgress(String used, String total) {
    return '$used GB المستخدم من $total GB.';
  }

  @override
  String usageRenews(String date) {
    return 'تتجدد الحصة في $date';
  }

  @override
  String usageEnds(String date) {
    return 'نهاية الدورة الحالية $date';
  }

  @override
  String get usageViewPlans => 'خطط';

  @override
  String get usageScope =>
      'لا تستخدم هذه المساعدة سوى التحويلات من خلال التلفزيون الرسمي.الاتصال المحلي و التلفزيون الخاص بك منفصلة.';

  @override
  String get usageNotEnabled =>
      'لا توجد الآن مراقبة الاستخدام. سيظهر خطتك هنا عندما يتم تشغيلها.';

  @override
  String get plAudioCdRequired =>
      'CDA الملفات تدل على الصوت CD.فتح المسار من محرك Windows البصري مع الكاميرا الأصلية المضادة.';

  @override
  String get plProtectedAudioUnsupported =>
      'لا يدعم إصدار Protected Audible/AAX؛ اختر ملف صوتي غير مصرح به.';

  @override
  String get tvSettingsDescription =>
      'تعديل التعبير، والتصنيف، والتصوير، والتشارك.\nفتح إعداد لعدد من الخيارات.';

  @override
  String get videoCacheTitle => 'ذاكرة التخزين المؤقت للفيديو';

  @override
  String get videoCacheDescription =>
      'يحتفظ هذا الجهاز بفهارس الفيديو والأجزاء التي شوهدت مؤخرًا والبيانات المحمّلة مسبقًا. تبقى البيانات المخزّنة مؤقتًا بعد إعادة تشغيل التطبيق.';

  @override
  String get videoCacheSize => 'حد التخزين المؤقت';

  @override
  String get videoCacheLimitDescription =>
      'عند امتلاء ذاكرة التخزين المؤقت، تُحذف تلقائيًا بيانات الفيديو التي مضى أطول وقت على استخدامها.';

  @override
  String get videoCacheUsed => 'البيانات المخزّنة مؤقتًا';

  @override
  String get videoCacheClear => 'مسح ذاكرة التخزين المؤقت للفيديو';

  @override
  String get videoCacheClearTitle =>
      'هل تريد مسح ذاكرة التخزين المؤقت للفيديو؟';

  @override
  String get videoCacheClearDescription =>
      'تُمسح الفهارس ومقاطع الفيديو المخزّنة مؤقتًا. تبقى ملفات الفيديو الأصلية وسجل المشاهدة محفوظَين. قد يتوقف الفيديو الحالي مؤقتًا لإعادة التحميل.';

  @override
  String get videoCacheCleared => 'تم مسح ذاكرة التخزين المؤقت للفيديو.';

  @override
  String get videoCacheClearFailed =>
      'تعذّر مسح ذاكرة التخزين المؤقت للفيديو. حاول مرة أخرى.';

  @override
  String get videoCacheDisabled => 'متوقفة';

  @override
  String get videoCacheUnavailable => 'غير متاحة';

  @override
  String get plInfoDynamicRange => 'مصدر الترفيهي';

  @override
  String get plInfoVideoOutput => 'عرض النتائج';

  @override
  String get plInfoRenderer => 'الفيديو Renderer';

  @override
  String aiToolCallsSummary(int count) {
    return 'أدوات الاتصال · $count';
  }

  @override
  String get aiReasoningDetails => 'التفكير';

  @override
  String get deviceEnrollmentTitle => 'إعداد هذه الأجهزة';

  @override
  String deviceEnrollmentCount(int used, int limit) {
    return 'الأجهزة: $used / $limit';
  }

  @override
  String get deviceEnrollmentFull =>
      'قد وصلت حدود جهازك. اختر جهاز للخروج وتبديلها بهذه الجهاز.';

  @override
  String get deviceEnrollmentAvailable =>
      'يمكنك الاستمرار على هذا الجهاز، أو اختيار جهاز قديم لتبديلها.';

  @override
  String get deviceEnrollmentReplace => 'استبدال الجهاز المختار وتواصل';

  @override
  String get deviceEnrollmentContinue => 'استمر على هذا الجهاز';

  @override
  String get deviceEnrollmentConfirm =>
      'سيتم تسجيل الجهاز المختار وتفقد الوصول، ويظل تاريخ الساعة، ويستخدم هذا الجهاز مجموعة الساعة.';

  @override
  String get deviceEnrollmentAuthRequired =>
      'تسجيل الدخول مرة أخرى باستخدام حساب إدارة الفضاء لإدارة الأجهزة.';

  @override
  String get deviceEnrollmentRefresh => 'إعادة تثبيت الأجهزة';

  @override
  String get spaceAutomaticSync => 'تلقائياً، يتم تلقائياً';

  @override
  String get spaceAutomaticSyncHint => 'التغييرات تنسق تلقائيًا في الخلفية.';

  @override
  String get spaceSyncWaiting => 'منتظرة لـ Sync';

  @override
  String get spaceSyncWorking => 'جارٍ المزامنة';

  @override
  String get pairingDeviceHeading => 'اشترى جهاز مشاهدة';

  @override
  String get pairingDevicePrepare =>
      'على جهازك الجديد، قم بتحديد مشاركة في مساحة موجودة وتترك الكود QR على الشاشة.';

  @override
  String get pairingDeviceReview =>
      'تحقق من اسم الجهاز واختر مجموعة مشاهدة منها.انضمت فقط بعد تأكيدك.';

  @override
  String get pairingConnectorHeading => 'اتصل بخدمات وسائل الإعلام الخاصة بك';

  @override
  String get pairingConnectorPrepare =>
      'في مدير الموصّل، افتح «الإعدادات»، ثم «ربط المساحة»، ثم «إنشاء رمز إقران». أبقِ الرمز ظاهرًا على الشاشة.';

  @override
  String get pairingConnectorReview =>
      'تحقق من اسم Connector قبل التأكد من ذلك.الخدمات الإعلامية التي تم نشرها ستكون متاحة في هذا المجال.';

  @override
  String get pairingPrepare => 'إعداد على الجهاز الآخر';

  @override
  String get pairingConfirm => 'مراجعة قبل الإثبات';

  @override
  String get pairingManual => 'إدخال كود متصل بدلاً من ذلك';

  @override
  String get pairingCodeHint =>
      'استخدم الكود الذي تم عرضه على الجهاز الآخر، أو قم بتحميل الرابط الذي يرتبط به.';

  @override
  String get pairingReview => 'التالي: تقييم التفاصيل';

  @override
  String get pairingScanHint =>
      'قم بتسجيل الكود QR الذي يظهر على الجهاز الآخر. سوف تحقق التفاصيل قبل إضافة أي شيء.';

  @override
  String get billingPrivacyPolicy => 'سياسة الخصوصية';

  @override
  String get billingTermsOfUse => 'شروط الاستخدام';

  @override
  String get accountDeleteTitle => 'إلغاء حساب';

  @override
  String get accountDeleteDescription =>
      'إزالة حسابك دائمًا وتسجيل على مختلف الأجهزة.';

  @override
  String get accountDeleteConfirmBody =>
      'سيتم حذف حسابك OpenPlayX على الأقل وتسجيل الدخول على جميع الأجهزة. إلغاء أي سجل فعال بشكل منفصل في App Store، Google Play، أو على الموقع الذي تم تسجيله.';

  @override
  String get accountDeleteConfirmAction => 'إزالة دائمة';

  @override
  String get spacePasswordTitle => 'كلمة المرور الفضائية';

  @override
  String get spacePasswordSetup => 'إعداد كلمة المرور الفردية';

  @override
  String get spacePasswordUnlock => 'إلغاء الفضاء';

  @override
  String get spacePasswordChange => 'تغيير كلمة المرور في الفضاء';

  @override
  String get spacePasswordHint =>
      'تستخدم أقل من 12 شخصاً لإلغاء بيانات الخدمة المستخدمة المتوفرة على الأجهزة الجديدة. لا يتم إرسال كلمة المرور إلى المورد.';

  @override
  String get spacePasswordUnlockHint =>
      'أدخل كلمة المرور في الفضاء مرة واحدة لتنزيل كلمة المرور الخدمية المزودة على هذا الجهاز.';

  @override
  String get spacePasswordConfirm => 'تأكيد كلمة المرور الفضائية';

  @override
  String get spacePasswordPrevious => 'كلمة المرور الحالي';

  @override
  String get spacePasswordInvalid =>
      'الكلمة السرية غير صحيحة، أو تغيرت النسخة المضغوطة.';

  @override
  String get spacePasswordLength =>
      'استخدم أقل من 12 شخصاً و لا أكثر من 1024 بيتي (UTF-8).';

  @override
  String get spacePasswordMismatch => 'الكلمات السرية لا تتوافق.';

  @override
  String get spacePasswordForgot => 'ذاكرة الفوركس الفوركس الفوركس';

  @override
  String get spacePasswordReset => 'إعادة تثبيت كلمة المرور الفردية';

  @override
  String get spacePasswordResetWarning =>
      'يجب إدخال إدخال إدخالات الخدمة التي تم تخزينها مجدداً، وتبقى تاريخ المكتبة والمشاهدة. يجب عليك التسجيل مرة أخرى في حساب البريد الإلكتروني المرتبط.';

  @override
  String get spacePasswordLegacyMissing =>
      'لا يحتفظ هذا الجهاز بالاتفاقية التشفيرية الموجودة.إيصال الوصول من جهاز موجود، أو إعادة تشغيل حسابات البريد الإلكتروني المرتبطة وإدخال إدخالات الخدمة مرة أخرى.';

  @override
  String get spacePasswordFailed =>
      'تحقق من اتصالك وحاول مرة أخرى.إذا تغير جهاز آخر كلمة المرور، قم بإعادة فتح هذه الصفحة.';

  @override
  String get spacePasswordRemember =>
      'احفظ هذا كلمة المرور. لا يوجد مفتاح استرداد منفصل. إذا لم يتمكن أي جهاز من فتح المجال، يمكن إعادة إعداد حساب البريد الإلكتروني المرتبط، ولكن يجب إدخال إشارات الخدمة المتوفرة مرة أخرى.';

  @override
  String get spacePasswordSpaceId => 'الفضاء ID';

  @override
  String get spacePasswordRecoverHint =>
      'إذا ربطت عنوان بريد إلكتروني، فاستخدمه لتسجيل الدخول. وإلا فأدخل معرّف المساحة وكلمة مرورها. تجد المعرّف في إعدادات المساحة.';

  @override
  String get spacePasswordLegacyRecovery => 'ملف استرداد التراث';

  @override
  String get spacePasswordSkip => 'لا الآن';

  @override
  String get spacePasswordSkipHint =>
      'تحتاج الأجهزة الجديدة إلى كلمة المرور أو رمز تشغيل لكل خدمة.';

  @override
  String get extLocalToken => 'تقييم على هذا الجهاز';

  @override
  String get extLocalTokenHint =>
      'يظل هذا الارتباط على هذا الجهاز. يمكنك استخدام الخدمة دون كلمة المرور الخاصة بك.';

  @override
  String get spacePasswordAnonymousSkipHint =>
      'بدون رسالة البريد الإلكتروني المرتبطة أو كلمة المرور المرتبطة ، فقدت جميع الأجهزة المرتبطة به ، وهذا يعني أنه لا يمكن استرداد هذا المجال.';

  @override
  String get flowNext => 'التالي';

  @override
  String get flowDetails => 'تعلم المزيد';

  @override
  String get flowEmailTitle => 'ما هو البريد الإلكتروني الخاص بك؟';

  @override
  String get flowEmailHint => 'سنقوم بإرسالك إشارة التحقق.';

  @override
  String get flowCodeTitle => 'تحقق من بريدك';

  @override
  String get flowAccountTitle => 'اختر كلمة مرور لتسجيل الدخول';

  @override
  String get flowAccountHint => '12 شخصية على الأقل، للتوصل إلى حسابك.';

  @override
  String get flowSyncTitle => 'هل تريد مزامنة كلمات مرور الخدمات؟';

  @override
  String get flowSyncHint =>
      'تستخدم لإعادة استرداد هذا المجال وتقسيم ملاحظات الخدمة المتوفرة على الأجهزة الجديدة - منفصلة عن كلمة المرور للمستندات الإلكترونية.';

  @override
  String get flowEnableSync => 'تفعيل مزامنة كلمات المرور';

  @override
  String get flowNewTitle => 'اختر كلمة مرور للمساحة';

  @override
  String get flowNewHint =>
      'أقل من 12 علامة. يستخدم لتعزيز الفضاء على الأجهزة الجديدة، منفصلًا عن كلمة المرور الخاصة بك.';

  @override
  String get flowConfirmTitle => 'أدخلها مرة أخرى';

  @override
  String get flowConfirmHint => 'أدخل كلمة المرور الفردية الجديدة مرة أخرى.';

  @override
  String get flowUnlockTitle => 'فتح الوصول إلى كلمات مرور الخدمات المحفوظة';

  @override
  String get flowUnlockHint =>
      'يجب عليك إزالة المفتاح مرة واحدة فقط على هذا الجهاز.';

  @override
  String get flowCurrentTitle => 'أدخل كلمة مرور المساحة الحالية';

  @override
  String get flowCurrentHint => 'تحقق من ذلك، ثم اختر كلمة المرور الجديد.';

  @override
  String get flowResetTitle => 'هل تريد إعادة بدء مزامنة كلمات المرور؟';

  @override
  String get flowResetHint =>
      'سوف تحتاج إلى إدخال كلمة المرور للخدمة مرة أخرى.';

  @override
  String get flowResetContinue => 'استمر في التحقق من حسابك';

  @override
  String get flowResetVerify => 'تحقق من حسابك الإلكتروني';

  @override
  String get flowResetVerifyHint => 'أدخل كلمة المرور على حسابك.';

  @override
  String get flowSpaceIdTitle => 'أدخل معرّف مساحتك';

  @override
  String get flowSpaceIdHint =>
      'ابحث عن ذلك في إعدادات الفضاء على جهازك الأصلي.';

  @override
  String get flowPasswordSaved => 'مزامنة كلمات المرور مفعّلة';

  @override
  String get flowPasswordChanged => 'تم تغيير كلمة مرور المساحة';

  @override
  String get flowPasswordReset => 'تمت إعادة ضبط كلمة مرور المساحة';

  @override
  String get flowPasswordUnlocked => 'تم فتح الوصول على هذا الجهاز';

  @override
  String get flowAnonymousWarning =>
      'إذا قمت بتخفيض كلمة المرور، قم بإبقاء جهاز متصل بدون البريد الإلكتروني أو كلمة المرور، فقدان جميع الأجهزة يعني أنه لا يمكنك استرداد هذا المجال.';

  @override
  String get flowNotNow => 'لا الآن';

  @override
  String flowStep(int current, int total) {
    return 'خطوة $current من $total';
  }

  @override
  String get flowSyncOff => 'مزامنة كلمات المرور متوقفة';

  @override
  String get flowSyncOn => 'مزامنة كلمات المرور مفعّلة';

  @override
  String get flowDeviceLocked => 'فتح الوصول على هذا الجهاز';

  @override
  String get spaceHomeIdentity => 'مساحةنا';

  @override
  String get spaceHomeDaily => 'استخدامها على الأجهزة الخاصة بك';

  @override
  String get spaceHomeManage => 'إدارة مساحةك';

  @override
  String get spaceHomeDevicesHint => 'مشاهدة الأجهزة في هذا المجال';

  @override
  String get spaceHomeMediaHint =>
      'اختيار مصادر وسائل الإعلام لتبادلها ومشاهدة وسائل الإعلام المشتركة';

  @override
  String get spaceHomeRemoteHint =>
      'إدارة اتصالات المنزل، الخدمات المشتركة، واستخدام Relay';

  @override
  String get spaceHomeAccountHint => 'إدارة البريد الإلكتروني والتسجيل';

  @override
  String get spaceRemotePurpose => 'الحصول على الخدمات المنزلية أثناء العطلات';

  @override
  String get spaceRemoteHint =>
      'اتصل بـ Connector المنزل الخاص بك ، ثم استخدم الخدمات التي نشرها.';

  @override
  String get spaceConnectorMeaning => 'الاتصال بالخدمات المنزلية الخاصة بك';

  @override
  String get spaceConnectorMeaningHint =>
      'يتصل خدمات المنزل مثل NAS الخاص بك إلى هذا المجال.';

  @override
  String get spaceRelayMeaning => 'الـ RELAY يقدم الطريق المباشر';

  @override
  String get spaceRelayMeaningHint =>
      'يواصل الاتصال بين التطبيق و Connector ، يتم اختيار الـ Node تلقائياً.';

  @override
  String get spaceRemoteEmpty => 'لا يوجد جهاز منزلي متصل حتى الآن';

  @override
  String get spaceRemoteEmptyHint =>
      'اتبع الخطوات التالية لتثبيت وملء Connector على جهاز الكمبيوتر المنزل أو NAS.';

  @override
  String get spaceDiagramPhone => 'الهاتف الخاص بك';

  @override
  String get spaceDiagramForward => 'إرسال عن بعد';

  @override
  String get spaceDiagramHome => 'في المنزل';

  @override
  String get spaceDiagramConnect => 'خدمة الاتصال';

  @override
  String get spaceDiagramServices => 'خدمات المنزل';

  @override
  String get spaceDiagramAutomatic => 'يختار الـ Relay Node تلقائياً';

  @override
  String get spaceDiagramAccessible =>
      'الوصول عن بعد: يصل تطبيق الهاتف الخاص بك من خلال Relay إلى اتصال المنزل الخاص بك لتسجيل الملفات أو استخدام خدمات تحميل.';

  @override
  String get spaceDiagramExamples => 'الملفات / وسائل الإعلام / تحميل';

  @override
  String get spaceConnectorDownload => 'تحميل وتثبيت Connector';

  @override
  String get spaceConnectorDownloadStep => 'تحميل وتثبيت Connector';

  @override
  String get spaceConnectorBindStep => '2 - اتصل بالهواء';

  @override
  String get spaceConnectorDownloadFailed =>
      'لا يمكن فتح صفحة التصفح.الرجاء محاولة مرة أخرى.';

  @override
  String get spaceConnectorAdd => 'اشترى Connector';

  @override
  String get spaceAddDeviceHint => 'قم بتسجيل رقم QR الموجود على جهازك الجديد.';

  @override
  String get spaceReviewDevice => 'مراجعة الأجهزة';

  @override
  String get spaceDeviceGroupQuestion =>
      'ما هي المجموعة التي يجب استخدام هذه الجهاز؟';

  @override
  String get spaceDeviceNewGroup => 'إنشاء مجموعة منتظرة';

  @override
  String get spaceDeviceConfirm => 'إدخال وتحديد الجهاز';

  @override
  String get spaceDeviceApproved => 'يتم تشغيله، وسيتم تشغيلها تلقائياً.';

  @override
  String get syncSpaceJoining => 'تمت الموافقة. جارٍ إعداد هذا الجهاز…';

  @override
  String get spacePairingUnavailable =>
      'هذا الطلب لم يعد متاحا. طلب من الجهاز الجديد رمز جديد.';

  @override
  String get spacePairingKeyMismatch => 'لا تتفق الكود QR مع الطلب.';

  @override
  String get spaceRemoteStatusUnavailable => 'لا يمكن تحميل حالة الاتصال';

  @override
  String get spaceRemoteNoPublishedServices => 'لا خدمات فعالة';

  @override
  String get spaceRemoteServicesPublished => 'خدمة المنزل المكتوبة';

  @override
  String get spaceRemotePublishedHint =>
      'اختبار خدمة تم نشرها من شبكة أخرى لتحديد الوصول عن بعد.';

  @override
  String get spaceRemoteSetupTitle => 'قم بتشغيل رابط';

  @override
  String get spaceRemoteInstallStepHint =>
      'تثبيت وبدء Connector على جهاز يظل على المنزل.';

  @override
  String get spaceRemoteBindStepHint =>
      'قم بتسجيل رقم QR أو إدخال رقم التوافق الذي يظهره Connector.';

  @override
  String get spaceRemotePublishStep => '3 - إرسال خدمة';

  @override
  String get spaceRemotePublishStepHint =>
      'في مدير Connector، اشترى وتشغيل الخدمات التي تريد مشاركةها ثم تحديث هذه الصفحة.';

  @override
  String get spaceRemoteHowItWorks => 'كيف يعمل الوصول عن بعد';

  @override
  String get spaceRemoteMediaAccess => 'الوصول إلى وسائل الإعلام';

  @override
  String get spaceRemoteMediaAccessHint =>
      'تلعب من مكتبةك كما عادة. OpenPlayX يستخدم الاتصال المباشر عندما يكون متاحاً، وتقوم بتسجيل الملفات المكتوبة عند الحاجة.';

  @override
  String get spaceRemoteServiceAccess => 'API / MCP الوصول';

  @override
  String get spaceRemoteServiceAccessHint =>
      'للتحقّق من الاتصال، افتح إحدى خدمات MCP المنشورة من «الإعدادات»، ثم «الإضافات»، ثم «ملحقات MCP».';

  @override
  String get spaceRemoteOtherServices => 'الخدمات الإعلانية الأخرى';

  @override
  String get spaceRemoteConnectorStatus => 'موقع الاتصال';

  @override
  String get spaceRemoteNoRelayReport => 'لا توجد أي اتصال متصل حتى الآن.';

  @override
  String spaceRemoteLastRelayReport(String time) {
    return 'آخر بيانات التلفزيون $time';
  }

  @override
  String get diagTitle => 'التشخيصات';

  @override
  String get diagHealth => 'نظام الصحة';

  @override
  String get diagChecking => 'التحقق...';

  @override
  String diagIssues(int count) {
    return 'المواد التي تحتاج إلى الاهتمام: $count';
  }

  @override
  String get diagNoIssues => 'لا مشكلات في التحقق من التحقق';

  @override
  String get diagNoVerifiedIssues => 'منتظرة إلى نتائج مجهولة';

  @override
  String diagLastChecked(String time) {
    return 'تقييم $time';
  }

  @override
  String diagLastSync(String time) {
    return 'آخر محاولة لإنتاج: $time';
  }

  @override
  String get diagPlaybackIssue => 'التشغيل والوصول';

  @override
  String get diagSources => 'مصادر وسائل الإعلام';

  @override
  String get diagSync => 'Space Sync';

  @override
  String get diagPlayerStorage => 'لاعب ومخزون';

  @override
  String get diagExternal => 'AI وخدمات خارجية';

  @override
  String get diagHealthy => 'عادة';

  @override
  String get diagAttention => 'تحتاج إلى الاهتمام';

  @override
  String get diagUnavailable => 'غير متاحة';

  @override
  String get diagUnconfigured => 'لا يتم تصنيف';

  @override
  String get diagUnknown => 'غير معروف';

  @override
  String get diagRecorded => 'استناداً إلى آخر المستوى المتاحة لهذه الجهاز.';

  @override
  String get diagUnchecked => 'لم يتم التحقق من الوضع الأخير.';

  @override
  String get diagTimeout => 'يمكنك محاولة مرة أخرى أو مراجعة إعدادات الاتصال.';

  @override
  String get diagCheckFailed => 'لا يمكن للتحقق من سبب';

  @override
  String get diagAccessDenied =>
      'تم إلغاء الوصول. تحقق من الإمكانيات المصدرية أو تسجيل مرة أخرى.';

  @override
  String get diagFileMissing => 'لم يتم العثور على وسائل الإعلام المطلوبة.';

  @override
  String get diagNoRoute => 'الطريق المطلوب للاتصال غير متوفر.';

  @override
  String get diagSyncPending => 'هذا الجهاز لديه التغييرات المتوقعة للانتهاء.';

  @override
  String get diagSyncFailed => 'أحدث إشارة إلى مشكلة';

  @override
  String get diagSpaceKey =>
      'إلغاء Space على هذا الجهاز لتسجيل البيانات الممنوحة.';

  @override
  String get diagProfile => 'لم يتم تحميل ملف Relay أو قد انتهى.';

  @override
  String get diagRelayConfigured =>
      'يتم تكوين مسار إرسال. لا يتم التحقق من الوصول الحي.';

  @override
  String get diagPaymentIssue => 'وذكرت مصادر أن هناك مشكلة في الدفع.';

  @override
  String get diagLowDisk => 'يتم تخزين الأجهزة المتاحة منخفضة.';

  @override
  String get diagUnknownDisk =>
      'يتم دعم إعادة التشغيل. لا توجد قدرة تخزين على هذا الجهاز.';

  @override
  String get diagUnsupportedPlayer =>
      'لا يتوفر محرك تشغيل مدعوم على هذا الجهاز.';

  @override
  String get diagFolderReachable =>
      'يمكن القائمة على ملف المصدر باستخدام الوصول الحالي.';

  @override
  String diagConfiguredCount(int count) {
    return 'التقييم: $count';
  }

  @override
  String diagPending(int count) {
    return 'التعديلات المتوقعة: $count';
  }

  @override
  String diagDisk(String amount) {
    return 'متاح على هذا الجهاز: $amount GB';
  }

  @override
  String diagQuota(String amount) {
    return 'التمويل المباشر: $amount GB';
  }

  @override
  String get diagSourceHint =>
      'تتوفر التحقق من الملفات لأفراد الملفات المباشرة المستخدمة.أفراد الملفات المباشرة والبرج يستخدم أحدث حالة تسجيلها.';

  @override
  String get diagCheckFolder => 'التحقق';

  @override
  String get diagRetrySync => 'إعادة تشغيل Sync';

  @override
  String get diagOpenSettings => 'إعدادات متعلقة بـ Open';

  @override
  String get diagTechnical => 'التفاصيل التقنية';

  @override
  String get diagReport => 'تقرير ومراجعة';

  @override
  String get diagReportHint => 'إرسال أو نسخ أو ملء تقرير التشخيص.';

  @override
  String get diagReportPreview => 'تقرير Preview';

  @override
  String get diagPrivacy =>
      'يشمل التقرير نتائج التحقق والتعليقات المحددة. يخلق اسماء المصدر، والطرق، والمواصفات، ومحتوى وسائل الاعلام.';

  @override
  String get diagEnvironment => 'تشمل التطبيقات والعديد من الإصدارات OS';

  @override
  String get diagSaveReport => 'إرسال رسالة JSON';

  @override
  String get diagExportFailed => 'لم يتمكن من إرسال التقرير.حاول مرة أخرى.';

  @override
  String get diagFeedbackPrivacy =>
      'OpenPlayX يرسّل رسالةك وبياناتك المختارة عند اختيار إرسال.';

  @override
  String get diagReproSteps => 'خطوات إعادة إظهار المشكلة (اختياري)';

  @override
  String get diagAttach => 'إرسال تقرير التشخيص';

  @override
  String diagLastObserved(String time) {
    return 'آخر تقرير عن الملف : $time';
  }

  @override
  String get diagConnectorReported =>
      'تم إرسال تقارير عن قاعدة إرسال.إمكانية الوصول إلى الحي لم يتم التحقق منه.';

  @override
  String get diagRecheckMedia => 'اقرأ هذه وسائل الاعلام مرة أخرى';

  @override
  String get diagRetryPlayback => 'الرجوع وإعادة محاولة التشغيل';

  @override
  String get diagMediaAccess => 'الوصول إلى الملفات';

  @override
  String get diagDirectPath => 'الطريق المباشر';

  @override
  String get diagRelayPath => 'الطريق المباشر';

  @override
  String get diagDecoder => 'الكشف عن';

  @override
  String get diagFileReachable =>
      'قام المصدر بتحديد هذا البند أو فتح الجهاز الملف المحلي.';

  @override
  String get diagDirectReachable =>
      'وتردد النقطة النهائية المباشرة مع هويتها المرتبطة.';

  @override
  String get diagDirectUnavailable =>
      'لم يتمكن من تحديد نقطة النهار المباشر من هذا الجهاز.';

  @override
  String get diagRelayEntryReachable =>
      'تم إرسال رسالة المراسل من خلال التحقق من TLS.الوصول إلى وسائل الإعلام لا يزال يحتاج إلى تحقق.';

  @override
  String get diagRelayEntryUnavailable =>
      'لم يتمكن من الوصول إلى الوصول أو التحقق من الوصول.';

  @override
  String get diagConnectorRecent => 'أعلنت شركة Connector مؤخرا عن نطاق ربطها.';

  @override
  String get diagConnectorStale =>
      'لم يتم إبلاغ Connector عن نطاق Relay الخاص بك في الآونة الأخيرة. تحقق من الخادم إذا كانت إعادة تشغيل تؤثر.';

  @override
  String get diagSyncConflict => 'تغييرات التكوين تتنافى مع تغييرات أخرى.';

  @override
  String get diagCodecUnverified =>
      'يمكن التحقق من متوافقية الكودك فقط عن طريق فتح وسائل الإعلام في المتصفح.';

  @override
  String get diagCompatibilityTried => 'يحاول اللاعب بالفعل محرك تحرير ثان.';

  @override
  String get diagProtectedMedia =>
      'هذا الملف يحتاج إلى محرك صوتي أو يستخدم حماية الترجمة غير المستخدمة.';

  @override
  String get diagExternalVerified =>
      'تم تأكيد قائمة النماذج أو قائمة الأدوات على القدرة المحددة.';

  @override
  String get diagExternalIncompatible =>
      'ردت الخدمة، ولكن قائمة النماذج أو قائمة الأدوات لم تتوافق مع تشكيل.';

  @override
  String get diagNetworkUnavailable =>
      'لا يمكن الوصول إلى المصدر من خلال الاتصال الحالي.';

  @override
  String get diagCodecs => 'الكودات المكتوبة';

  @override
  String get diagCodecIdentified =>
      'وقد تم تحديد هذه الكودات من قبل البيانات المتطورة في الملفات، ولكن لا تزال محرك التشغيل بحاجة إلى تحديد التشفير.';

  @override
  String get remotePlatformForgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get remotePlatformForgotPasswordHelp =>
      'لا توجد الآن إعادة تثبيت كلمة المرور في التطبيق.إذا قمت بتنظيم Google أو Apple، قم بتسجيل الدخول مع هذا المورد، وإذا قمت بتنظيم كلمة المرور في التطبيق، يمكنك أيضًا أن تقوم بتنظيمها من جهاز آخر أو إعادة تثبيتها باستخدام كلمة المرور أو مفتاح إعادة تدوير.';

  @override
  String get remotePlatformEmailAlreadyRegistered =>
      'هذا البريد الإلكتروني قد تم تسجيلها بالفعل. يمكنك تغيير مباشرة إلى التسجيل.';

  @override
  String get remotePlatformSwitchToLogin => 'الانتقال إلى تسجيل الدخول';

  @override
  String get syncFailureUnavailable =>
      'لا يمكن الوصول إلى خدمة التمثيل في الوقت الحالي. تحقق من الشبكة وحاول مرة أخرى. يتم الحفاظ على البيانات المضغوطة على هذا الجهاز.';

  @override
  String get syncFailureNetwork =>
      'لم تتمكن من اتصال شبكة الإنترنت أثناء تنسيقها. تحقق من شبكتك وحاول مرة أخرى.';

  @override
  String get syncFailureAuth =>
      'قد انتهت جلسة التخزين أو تحتاج إلى تأكيد. يرجى تسجيل الدخول أو تأكيد هذه الجهاز مرة أخرى.';

  @override
  String get syncContinueLocal =>
      'الاستمرار مع وسائل الإعلام المحلية / المتحركة';

  @override
  String get spaceNotJoinedStatus => 'لا في الفضاء';

  @override
  String get pairingApproveAdminRequired =>
      'لا يمكن إضافة أجهزة إلا من قبل مدير الفضاء.تأكد من جهاز إدارة أو طلب مدير الفضاء الخاص بك للمساعدة.';

  @override
  String get pairingScanUnsupportedTv => 'لا توجد تحديث QR على أجهزة TV.';

  @override
  String get pairingScanUnsupportedPlatform =>
      'لا يتم دعم تسريع QR على هذه المنصة. اكتب الكود الميداني أدناه.';

  @override
  String get pairingScanErrorPermission =>
      'تم إلغاء إمكانية الوصول إلى الكاميرا في إعدادات النظام، أو اختيار صورة QR أدناه، أو العودة إلى إدخال الكود المباشر.';

  @override
  String get pairingScanErrorUnsupported =>
      'لم يتم اكتشاف الكاميرا المستخدمة على هذا الجهاز أو المحاكاة. اختر صورة QR أدناه، أو العودة إلى إدخال الكود الدائري.';

  @override
  String get pairingScanBackToManual => 'العودة إلى إدخال الكود بشكل تدريجي';

  @override
  String get syncCoverageSummaryAutoTitle => 'يتزامن تلقائيًا';

  @override
  String get syncCoverageSummaryAutoBody =>
      'مشاركة الشبكة وخدمات وسائل الإعلام (Jellyfin، Emby، Plex): إعدادات الاتصال، والمواصفات المحددة، وكتاب المكتبة، وموقع مشاهدة مجموعة مشاهدة.';

  @override
  String get syncCoverageSummaryReloginTitle =>
      'سجّل الدخول مجددًا على كل جهاز';

  @override
  String get syncCoverageSummaryReloginBody =>
      'تنسق أجهزة الهواتف الذكية مع إعدادات حسابها ومجلدها، ولكن تظل الوصية المسموح بها في كل جهاز.';

  @override
  String get syncCoverageSummaryLocalTitle => 'يبقى على هذا الجهاز فقط';

  @override
  String get syncCoverageSummaryLocalBody =>
      'لا يتم تحميل أو تسجيل الملفات المحلية على هذه الجهاز.';

  @override
  String get syncCoverageDetailsTitle => 'جدول المزامنة الكامل والتفاصيل';

  @override
  String get syncSpaceRolesPending => 'بانتظار تأكيد المزامنة';

  @override
  String get spaceRemotePlainIntro =>
      'الوصول إلى المكتبة الوسائط المنزلية وتسويقها أثناء وجودك خارج المنزل. اتبع خطوات الإعداد أدناه لتصل إلى خادم المنزل.';

  @override
  String get spaceRemoteStepDone => 'تم';

  @override
  String get spaceRemoteStepPending => 'لم يفعل';

  @override
  String get spaceRemoteBindDoneHint =>
      'يمكن أن تصل إلى هذا الفضاء، يمكنك الاتصال بـ Connector آخر إذا لزم الأمر.';

  @override
  String get removeSource => 'إزالة مصدر';

  @override
  String removeSourceTitle(String name) {
    return 'إزالة المصدر \"$name\"';
  }

  @override
  String get removeSourceWillClearTitle => 'بيانات محددة يجب إزالةها';

  @override
  String get removeSourceWillKeepTitle => 'البقاء غير متوفرة';

  @override
  String removeSourceClearConnectionItems(int fileSources) {
    return 'إعدادات الاتصال، وتفاصيل تسجيل الدخول، وأرقام الملفات $fileSources (مقارنة المكتبات، وتطوير التعبير، والمعلومات المتعلقة بالوسائط).';
  }

  @override
  String removeSourceActiveWorkNote(int playing, int running) {
    return 'يمكن أن تنتهي $playing إعادة التشغيل النشطة و $running طلبات.';
  }

  @override
  String removeSourceClearFileSourceItems(int count) {
    return 'مؤشر المكتبة، ورسائل الملفات، والتقدم في التعبير، والمعلومات المتعلقة بالوسائل الإعلامية لأشياء متصلة $count.';
  }

  @override
  String get removeSourceKeepFilesDetail =>
      'لا يتم حذف الملفات الأصلية على جهازك، NAS، أو خادم الوسائط، أو تخزين الشبكة العنكبوتية.';

  @override
  String get sourceCommonSection => 'المصادر المشتركة';

  @override
  String get scopeOverlapTitle => 'كاميرا الكمبيوتر Range Overlaps';

  @override
  String scopeOverlapExact(String name, String path) {
    return 'كما تم إضافة \"$name\" ($path).';
  }

  @override
  String scopeOverlapCoveredBy(String name, String path) {
    return 'تم تغطية بالفعل من قبل ملف الأم \"$name\" ($path).';
  }

  @override
  String scopeOverlapCovers(String name, String path) {
    return 'يحتوي على مجلدات \"$name\" ($path).';
  }

  @override
  String scopeOverlapMore(int count) {
    return '$count المزيد من الملفات المرتبطة';
  }

  @override
  String get scopeOverlapReuse => 'إعادة الاستخدام الحالي';

  @override
  String get scopeOverlapAdjust => 'تعديل اختيار';

  @override
  String get scopeOverlapContinue => 'التصدير في أي حال';

  @override
  String get scanProgressTitle => 'سحب ملف';

  @override
  String get scanProgressDoneTitle => 'سباق كامل';

  @override
  String get scanProgressFailedTitle => 'فشل الفحص';

  @override
  String get scanProgressScanningHint =>
      'يمكنك البدء في البحث الآن أو التوقف في الخلفية.';

  @override
  String get scanProgressDoneEmptyHint =>
      'لم يتم العثور على أي ملفات فيديو متوفرة في هذا الملف حتى الآن.';

  @override
  String get scanProgressStartBrowsing => 'بدء التصفح';

  @override
  String get scanProgressContinueInBackground => 'استمر في الخلفية';

  @override
  String get localChangeFolder => 'تغيير ملف';

  @override
  String get localSelectedFolderLabel => 'ملف اختياري';

  @override
  String get localFolderPickCancelled =>
      'تم إلغاء اختيار الملفات. انقر فوق لتحديد الملفات.';

  @override
  String get localFolderPermissionDenied =>
      'رُفض الإذن بالوصول إلى هذا المجلد. اسمح بالوصول إلى وحدة التخزين في إعدادات النظام، ثم حاول مرة أخرى.';

  @override
  String get localFolderNoVideos =>
      'لم يتم العثور على أي ملفات فيديو مدعومة في هذا الملف. يمكنك اختيار ملف آخر أو إضافة أفلام في وقت لاحق.';

  @override
  String get cloudSignInHelpOneDrive =>
      'يمكنك إزالة هذا التطبيق أيضاً في إمكانيات حساب Microsoft الخاص بك.إزالة هذا التطبيق أيضاً في الملفات الأساسية.';

  @override
  String get cloudSignInHelpGoogleDrive =>
      'الوصول فقط إلى Google Drive. اختر ملف الجانب أدناه بعد تسجيل الدخول. لرفع الوصول بالكامل، يمكنك أيضًا إزالة هذه التطبيق في إمكانيات حسابك في Google.';

  @override
  String get cloudSignInHelpDropbox =>
      'الوصول فقط إلى Dropbox. اختر ملف الأصل أدناه بعد تسجيل الدخول.إزالة هذا التطبيق أيضاً في إعدادات تطبيقات Dropbox Connected.';

  @override
  String get cloudDisconnectHelpOneDrive =>
      'يلقي إزعاجًا محليًا وتوقف طلبات OneDrive.إزالة هذا التطبيق أيضًا في إمكانيات حساب Microsoft الخاص بك لإلغاء تأمين منصة.';

  @override
  String get cloudDisconnectHelpGoogleDrive =>
      'يمنع الوثائق المحلية وتوقف طلبات Google Drive.إزالة هذا التطبيق أيضاً في إمكانات حسابك في Google لإلغاء تأمين منصة.';

  @override
  String get cloudDisconnectHelpDropbox =>
      'يمنع الوثائق المحلية وتوقف طلبات Dropbox.إزالة هذا التطبيق أيضا في إعدادات Dropbox Connected Apps الخاص بك لإلغاء تأمين منصة.';

  @override
  String get cloudAuthStatusUnauthorized => 'لا يسمح';

  @override
  String get cloudAuthStatusAuthorizing => 'التوصية...';

  @override
  String get cloudAuthStatusAuthorized => 'المسموح';

  @override
  String get cloudAuthStatusExpired => 'قد تم إلغاء أو إلغاء';

  @override
  String get cloudReauthorizeAction => 'إعادة التأشيرة';

  @override
  String cloudAuthorizedAccount(String account) {
    return 'الصفحة: $account';
  }

  @override
  String get cloudFolderSelectPrompt =>
      'تحقق من الوصاية: اختر ملف أدناه لتحديد الوصول، أو قم بتخزين الآن لاستخدام جميع الملفات.';

  @override
  String get cloudUseAllFiles => 'استخدام جميع الملفات (الروح)';

  @override
  String get webdavPresetRequiredAccountHelp =>
      'المطلوب. اكتب حساب هذا خدمة WebDAV.';

  @override
  String get webdavPresetRequiredPasswordHelp =>
      'تحتاج إلى إدخال كلمة المرور لبرنامج WebDAV.';

  @override
  String webdavPresetUrlExample(String url) {
    return 'مثال URL: $url';
  }

  @override
  String get webdavPresetCredentialsRequired =>
      'أدخل اسم المستخدم ومرجع WebDAV.';

  @override
  String get s3AccessModeLabel => 'الطريقة الوصولية';

  @override
  String get s3ModeCredentials => 'بيانات الاعتماد';

  @override
  String get s3ModePublic => 'الوصول العام';

  @override
  String get s3ModeCredentialsHelp =>
      'تحتاج إلى مفتاح Access Key ID و مفتاح الوصول السرية لتسجيل طلبات.';

  @override
  String get s3ModePublicHelp => 'لا يطلب أي مفتاح الوصول أو يتم إرسالها.';

  @override
  String get s3AccessKeyHelp => 'تحديد حسابك S3 أو IAM مستخدم.';

  @override
  String get s3SecretKeyHelp =>
      'مفتاح الوصول الخاص الذي يستخدم لتسجيل طلبات (مطلوب).';

  @override
  String get s3AccessKeyRequired => 'إدخال مفتاح الوصول ID';

  @override
  String get s3SecretKeyRequired => 'إدخال مفتاح الوصول السرية.';

  @override
  String get plexSignedInAccount => 'حساب Plex';

  @override
  String get plexConnectDisabledSignIn =>
      'انضم إلى حسابك Plex أولاً لتتمكن من الاتصال.';

  @override
  String get plexConnectDisabledSelectServer =>
      'اختر خادم Plex أعلى لتمكين الاتصال.';

  @override
  String get plUnmute => 'لا يهتم';

  @override
  String get plErrorNetworkTitle => 'توصيل شبكة الإنترنت لا يحدث';

  @override
  String get plErrorNetworkHint =>
      'تحقق من اتصال الشبكة أو المورد وتحاول مرة أخرى.';

  @override
  String get plErrorAuthTitle => 'التسجيل قد انتهى أو عدم الوصول';

  @override
  String get plErrorAuthHint =>
      'تسجيل الدخول إلى هذا المصدر مرة أخرى أو تحقق من إمكانيات الملف الخاص بك.';

  @override
  String get plErrorNotFoundTitle => 'الملف لا يجد';

  @override
  String get plErrorNotFoundHint =>
      'قد تم نقل الملف أو إعادة اسمه أو حذفها.إعادة اختيار مصدر آخر.';

  @override
  String get plErrorFormatTitle => 'غير متوفر في الملفات أو كودك';

  @override
  String get plErrorFormatHint =>
      'لم يتمكن هذا المتصفح من تحرير شكل الفيديو.حاول إصدار آخر أو إجراء تشخيص.';

  @override
  String get plErrorFallbackHint =>
      'يمكنك إعادة تشغيل التشغيل، والعودة إلى التفاصيل لتغيير مصادر، أو تشغيل التشخيص.';

  @override
  String get plErrorBackToDetail => 'العودة إلى التفاصيل';

  @override
  String get extVideoSearchEntry => 'البحث عن الفيديو الخارجي';

  @override
  String get extDownloadTasksTitle => 'تحميل الفيديو للعمل';

  @override
  String get extDownloadTasksEmpty => 'لا توجد وظائف تحميل الفيديو حتى الآن.';

  @override
  String get extCreateDownloadTask => 'إنشاء وظيفة download';

  @override
  String get extTransferAwaitingPath =>
      'التحويل متأخر، في انتظار مسار قابل للتطبيق';

  @override
  String get extTransferPlayNow => 'اللعب الآن';

  @override
  String get extTransferAddToLibrary => 'إضافت إلى المكتبة';

  @override
  String get extTransferViewDetails => 'التفاصيل';

  @override
  String get extTransferTargetSource => 'مصدر الهدف';

  @override
  String get extTransferTargetFolder => 'ملف الهدف';

  @override
  String get aiStageConnecting => 'الاتصال';

  @override
  String get aiStageDownloading => 'التخزين';

  @override
  String get aiStageWriting => 'الكتابة';

  @override
  String get aiStageComplete => 'التكامل';

  @override
  String get assistantAdvancedSettingsHint =>
      'يتم تشكيل نموذج الحوار والرسالة الصوتية بشكل مستقل.';

  @override
  String get advancedModeCloud => 'العنوان: Cloud Service';

  @override
  String advancedModeCustom(String model) {
    return 'حاليا: مخصصة API · $model';
  }

  @override
  String get aiTabCustomApi => 'كوستاريكا API';

  @override
  String get aiEnableCustomApi => 'إعادة تثبيت API';

  @override
  String get aiSettingsApplied => 'حراسة و فعالة.';

  @override
  String get statusBuiltInSupported => 'بناء في';

  @override
  String get statusInstanceConfigured => 'اتصال متكامل';

  @override
  String get statusNoInstanceConfigured => 'لا علاقة';

  @override
  String get statusCurrentlyAvailable => 'متاحة الآن';

  @override
  String get plgLocalModelNotInstalled => 'النماذج المحلية لم يتم تثبيتها';

  @override
  String get plgInstallOrConfigure => 'تثبيت / Configure';

  @override
  String get asrProtocolOpenAiHint =>
      'يلزم عنوان URL للخدمة وتحديد النموذج. يُستخدم المسار /audio/transcriptions‏. مفتاح API اختياري للخوادم المستضافة ذاتيًا.';

  @override
  String get asrProtocolOpenPlayXHint =>
      'يلزم عنوان URL للخدمة وتحديد النموذج. تُستخدم واجهتا OpenPlayX بالمسارين /v1/capabilities و‎/v1/transcription-jobs‏.';

  @override
  String get asrServiceModelRequired => 'أدخل اسم النموذج';

  @override
  String get asrServiceLanguageInvalid =>
      'أدخل \"السيارة\" أو رمز لغة 2-3 حروف (على سبيل المثال، zh، en).';

  @override
  String get asrServiceTestOk =>
      'نجح اختبار الاتصال. اضغط على «حفظ» لتطبيق الإعدادات.';

  @override
  String get asrServiceTestUnauthorized =>
      'فشلت المصادقة. تحقّق من رمز الوصول.';

  @override
  String get asrServiceTestModelMissing =>
      'متصل ، ولكن النماذج المحددة ليست متاحة في هذه الخدمة.';

  @override
  String get asrServiceTestUnreachable =>
      'لا يمكن الوصول إلى الخدمة. تحقق من URL و الشبكة.';

  @override
  String get asrServiceTestTimeout => 'انتهت مهلة الاتصال.';

  @override
  String get asrServiceTestTlsFailed => 'فشل التحقق من شهادة TLS.';

  @override
  String get asrServiceTestFailed =>
      'تحليل الاتصال قد فشل. تحقق من بروتوكول، URL، ومعلومات المساعدة.';

  @override
  String get asrModeReady => 'مستعدة';

  @override
  String get asrModeNeedDownload => 'يلزم تنزيل النموذج';

  @override
  String get asrModeNeedConfig => 'يلزم إعداد الخدمة';

  @override
  String get pluginSetupSteps => 'إعداد الخطوات';

  @override
  String get tmdbGoogleSignIn => 'تسجيل الدخول إلى TMDB مع Google';

  @override
  String get tmdbGoogleSignInHint =>
      'انقر على متصفحك، ثم عاد إلى هنا. انقر على هذه الخطوة إذا كنت قد وصلت بالفعل.';

  @override
  String get tmdbRequestToken => '2 - طلب و نسخ التوت';

  @override
  String get tmdbRequestTokenHint =>
      'افتح TMDB API إعدادات و نسخ API قراءة تكسير الوصول مرة واحدة عندما يكون متاحا.';

  @override
  String get tmdbPasteToken => '3 - تحقق وتأكد من الورق';

  @override
  String get tmdbPasteTokenHint =>
      'انقر فوق TMDB قراءة سلة الوصول، ثم اختر تحقق وحفظ.';

  @override
  String get tmdbTabCustomToken => 'تقييمات تقييمات (الطريق المباشر)';

  @override
  String get tmdbEnableCustomToken => 'إمكانيات تداول العملات الأجنبية';

  @override
  String get followSystemOrientationDescription =>
      'عندما يتم إلغاء التشغيل، يظل التشغيل في التركيز الحالي على الشاشة بدلاً من التحول الذاتي، ويمكنك أيضاً التحول من خلال الشاشة بشكل تدريجي. يؤثر على الفور (تتوقف التحول الذكي على التشغيل الحالي).';

  @override
  String get videoCacheEmptyHint =>
      'لا توجد بيانات فيديو مخزّنة مؤقتًا لمسحها.';

  @override
  String videoCacheClearedDetail(String freed, String remaining) {
    return 'تحرّر $freed، وتبقّى $remaining.';
  }

  @override
  String get subtitleDefaultLanguageDescription =>
      'يؤثر هذا الخيار فقط في الاختيار التلقائي للترجمة النصية. يتبع خيار «النظام» لغة الجهاز. عند عدم العثور على لغة مطابقة، يُختار المسار الإلزامي أو الافتراضي إن وُجد، وإلا تتوقف الترجمة النصية.';

  @override
  String get subtitleSizePreviewLabel => 'معاينة';

  @override
  String get subtitleSizePreviewSample => 'معاينة الترجمة النصية';

  @override
  String get updateAppTitle => 'App تحديث';

  @override
  String get updateNotChecked => 'انقر على التحقق من إصدارات جديدة.';

  @override
  String get userFeedbackContextTitle => 'المفاهيم التشخيصية';

  @override
  String get userFeedbackDraftRestored => 'التوقيت: سيتم تحديده بعد التوقيت.';

  @override
  String get diagHealthyWithOthers =>
      'العناصر التي تم التحقق منها هي صحية؛ بعض العناصر لا يتم التحقق منها أو لا يتم تحديدها.';

  @override
  String get diagNoCheckedItems =>
      'لا توجد أجزاء صحية مجهولة حتى الآن؛ بعض الأجزاء غير مجهولة أو غير مخصصة.';

  @override
  String diagCountHealthy(int count) {
    return 'سليم · $count';
  }

  @override
  String diagCountIssues(int count) {
    return 'المادة $count';
  }

  @override
  String diagCountUnknown(int count) {
    return 'ألغاز $count';
  }

  @override
  String diagCountUnconfigured(int count) {
    return 'لا يتم تصنيف $count';
  }

  @override
  String get diagVerifyAllSources => 'تحقق من جميع المصادر';

  @override
  String diagVerifyingSourcesProgress(int completed, int total) {
    return 'تقييم $completed / $total ...';
  }

  @override
  String get diagExternalServices => 'خدمات خارجية مخصصة';

  @override
  String get remotePlatformLoginOrRegister =>
      'تسجيل الدخول أو إنشاء حساب بالبريد الإلكتروني';

  @override
  String get remotePlatformNetworkRetry =>
      'شبكة غير متاحة. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String syncSpaceExpiresIn(String remaining) {
    return 'تنتهي صلاحية الرمز بعد $remaining. لا تُشارك البيانات حتى يوافق جهاز مقترن بالفعل.';
  }

  @override
  String get syncSpaceExpiresFallback =>
      'رمز الإقران صالح لمدة محدودة. لا تُشارك أي بيانات حتى يوافق جهاز مرتبط بالفعل.';

  @override
  String get welcomeSyncRecoveryTitle => 'إعادة تشغيل Space Sync';

  @override
  String get welcomeSyncRecoveryAction => 'إعادة بناء Retry Sync';

  @override
  String get spacePasswordSpaceIdRequired => 'يرجى إدخال الفضاء ID.';

  @override
  String get sourceVerifyAction => 'التحقق';

  @override
  String get sourceRepairAction => 'إصلاح';

  @override
  String get browseFullPathTitle => 'الطريق الكامل';

  @override
  String get browseViewFullPath => 'مشاهدة الطريق الكامل';

  @override
  String get savedConnectionIndexOnlyHelp =>
      'اختر اتصال مجهول لتحديد ملف.السباق يخلق فقط مؤشر ولا تنزيل أو تعديل ملفاتك.';

  @override
  String scanScopeCurrentTarget(String path) {
    return 'الطريق الأساسية: $path';
  }

  @override
  String get smbUnsupportedPortInline =>
      'يتم دعم البوابة المعتمدة SMB 445 فقط في الوقت الحالي. إزالة البوابة المخصصة، مثل 192.168.1.10 أو smb://192.168.1.10/Movies.';

  @override
  String get remoteRelayLastCheck => 'التحقق من حالة الملف';

  @override
  String remoteRelayLastCheckedAt(String time) {
    return 'آخر مشاهدة: $time';
  }

  @override
  String get remoteRelayNotChecked =>
      'لم يتم التحقق حتى الآن.إعادة تشغيل لتحقق من حالة التراسل.';

  @override
  String get remoteRelayUnconfigured => 'لا يتم تشكيل إرسال إلى هذا الفضاء.';

  @override
  String get remoteRelayCheckFailed =>
      'فشل التحقق. حدّث البيانات للمحاولة مرة أخرى.';

  @override
  String billingRelayRemaining(String amount) {
    return '$amount GB بقية';
  }

  @override
  String get homeSyncOfflineLocalEmpty =>
      'لا توجد في الوقت الحالي، وتبقى مساحةك متصلة - يمكنك فتح ملف فيديو محلي لعبها.';

  @override
  String get librarySearchNoResultsHint =>
      'حاول كلمة مفتاح مختلفة أو إزالة البحث لتسجيل المكتبة الخاصة بك.';

  @override
  String get libraryBrowseAllMovies => 'كل الأفلام';

  @override
  String get libraryBrowseAllShows => 'كل المسلسلات';

  @override
  String get libraryBrowseUnwatched => 'غير المشاهَدة';

  @override
  String get libraryBrowseByGenre => 'حسب النوع';

  @override
  String get libraryBrowseByYear => 'حسب السنة';

  @override
  String get libraryBrowseSearch => 'بحث';

  @override
  String get libraryBrowseByScore => 'حسب التقييم';

  @override
  String get libraryBrowseByAge => 'حسب التصنيف العمري';

  @override
  String get libraryBrowseAllAges => 'كل الأعمار';

  @override
  String get librarySearchClear => 'مسح البحث';

  @override
  String get detailPlayFromBeginning => 'اللعب من البداية';

  @override
  String get extDownloadConfirmTitle => 'تحديد وظيفتك Download';

  @override
  String get extDownloadTargetVideo => 'الفيديو الهدف';

  @override
  String get extDownloadSummary => 'ملاحظة مهمة';

  @override
  String get extDownloadSubmit => 'بدء download';

  @override
  String get extDownloadCreateFailed =>
      'لا يمكن إنشاء مهمة تحميل. تحقق من الإعدادات ثم محاولة مرة أخرى.';

  @override
  String get extStatusNeedsAuth => 'المرسوم المطلوب';

  @override
  String get extStatusConnectFailed => 'فشل الاتصال';

  @override
  String get extStatusUnknown => 'الوضع غير معروف';

  @override
  String get aiToolsExpandDetails => 'عرض متقدم AI تفاصيل الأداة';

  @override
  String get aiToolsCollapseDetails => 'إخفاء تفاصيل الأداة المتقدمة AI';

  @override
  String detailViewAllSeasonEpisodes(String season, int count) {
    return 'عرض جميع $count في $season';
  }

  @override
  String get aiTestBeforeSaveHint =>
      'يمكنك اختبار الاتصال أولاً.لا يتم تخزين الاختبار تلقائياً-تسجيل للتطبيق.';

  @override
  String get statusConnectionUnverified => 'الاتصال غير مؤهل';

  @override
  String get diagSourceNotVerified =>
      'لم تثبت حتى الآن · اضغط على تحقق للتحقق من الاتصال';

  @override
  String get diagSourceNotVerifiedRemote =>
      'لم يتم التحقق حتى الآن · تحقق تلقائيًا عند الوصول التالي';

  @override
  String get diagSourceLastOk =>
      'الوصول الأخير ناجح · لم يتم تحديدها مرة أخرى في هذه الجلسة';

  @override
  String get diagSourceLastFailed => 'آخر اتصال لم يحدث · انقر على تحقق للتحقق';

  @override
  String diagBatchVerifySummary(int healthy, int issues) {
    return 'آخر تحقق من المجموعة: $healthy صحي، $issues مع مشاكل';
  }

  @override
  String get plPrefBack => 'مدة الترجيع';

  @override
  String get plPrefForward => 'مدة التقديم';

  @override
  String get plPrefDoubleTap => 'النقر المزدوج على يمين الفيديو أو يساره';

  @override
  String get plPrefSameAsButtons => 'مثل الأزرار';

  @override
  String get plPrefSwipe => 'السحب على الفيديو';

  @override
  String get plPrefSwipeHint =>
      'اسحب جانبيًا لتغيير موضع التشغيل، ولأعلى أو لأسفل لضبط السطوع والصوت. عند الإيقاف، استخدم شريط الوقت وأزرار الجهاز.';

  @override
  String get plPrefBoost => 'الضغط المطوّل على الفيديو لتسريع التشغيل';

  @override
  String get plPrefBoostTv => 'الضغط المطوّل على موافق لتسريع التشغيل';

  @override
  String get plPrefBoostHint =>
      'ينتهي عند رفع الإصبع. يبقى زر السرعة متاحًا في كل الأحوال.';

  @override
  String get plPrefWindowControls => 'عناصر التحكم في النافذة';

  @override
  String get plPrefFullscreenControls => 'عناصر التحكم في ملء الشاشة';

  @override
  String get plPrefControlsAnywhere => 'عند أي حركة للماوس';

  @override
  String get plPrefControlsEdge => 'قرب الحافة العلوية أو السفلية';

  @override
  String get plPrefCenterButtons => 'أزرار التشغيل في وسط الفيديو';

  @override
  String get plPrefCenterButtonsHint =>
      'عند الإيقاف، تظهر أزرار التشغيل والإيقاف المؤقت والتخطي في الشريط السفلي.';

  @override
  String get plPrefEdgeProgress => 'خط تقدّم رفيع';

  @override
  String get plPrefEdgeProgressHint =>
      'يظهر أسفل الفيديو عندما تكون عناصر التحكم مخفية.';

  @override
  String get plPrefClickPause => 'النقر على الفيديو للإيقاف المؤقت أو التشغيل';

  @override
  String get plPrefClickPauseHint =>
      'عند الإيقاف، يُظهر النقر عناصر التحكم أو يخفيها.';

  @override
  String get plPrefDigitSeek => 'الانتقال بمفاتيح الأرقام';

  @override
  String get plPrefDigitSeekHint =>
      'تنقلك المفاتيح 0–9 إلى 0% – 90% من الفيديو.';

  @override
  String get plPrefResumeRewind => 'الرجوع قليلًا عند المتابعة';

  @override
  String get plPrefResumeRewindHint =>
      'عند المتابعة من سجل المشاهدة، يبدأ الفيديو قبل الموضع الأخير بقليل. لا ينطبق ذلك بعد الإيقاف المؤقت.';

  @override
  String get plPrefHideDelay => 'إخفاء عناصر التحكم بعد';

  @override
  String get plPrefTvDirect => 'التحكم المباشر في التشغيل';

  @override
  String get plPrefTvDirectHint =>
      'عندما تكون عناصر التحكم مخفية، ينتقل زرا اليمين واليسار في الفيديو ويوقف زر موافق التشغيل مؤقتًا أو يستأنفه. عند الإيقاف، تُظهر هذه الأزرار عناصر التحكم أولًا.';

  @override
  String get plPrefTvFastJump => 'الانتقال السريع';

  @override
  String get plPrefTvFastJumpHint =>
      'كل خطوة عند الاستمرار في الضغط على اليمين أو اليسار، وأزرار الترجيع والتقديم السريع في جهاز التحكم.';

  @override
  String get plPrefResetMessage =>
      'تُعاد ضبط عناصر التحكم في التشغيل في هذه الصفحة فقط. لا تتغير الترجمة ولا الإعدادات الأخرى.';

  @override
  String get plChapters => 'الفصول';

  @override
  String plChapterNumber(int number) {
    return 'الفصل $number';
  }

  @override
  String get plDiscTitles => 'العناوين';

  @override
  String plDiscTitleNumber(int number) {
    return 'العنوان $number';
  }

  @override
  String get plDiscMenu => 'قائمة القرص';

  @override
  String get plEnhancement => 'تحسين الصورة';

  @override
  String get plEnhancementStandard => 'قياسي';

  @override
  String get plEnhancementMovie => 'رفع الدقة (أفلام)';

  @override
  String get plEnhancementAnime => 'رفع الدقة (رسوم متحركة)';

  @override
  String get plEnhancementHint =>
      'لفيديو SDR. يفيد رفع الدقة الفيديو منخفض الدقة أكثر ويستهلك بطارية أكبر. عند فقدان الإطارات يُستخدم وضع أخف.';

  @override
  String get plHighlights => 'إبراز HDR';

  @override
  String get plHighlightsHint =>
      'يعرض المصابيح والشمس والانعكاسات في فيديو SDR بسطوع أعلى. يكون التأثير أضعف عند رفع سطوع الشاشة، ويستهلك بطارية أكبر.';

  @override
  String plEnhancementActive(String mode) {
    return 'المستخدم الآن: $mode';
  }

  @override
  String get plDeinterlace => 'إزالة التشابك';

  @override
  String get plDeinterlaceAuto => 'تلقائي';

  @override
  String get plPreviousChapter => 'الفصل السابق';

  @override
  String get plNextChapter => 'الفصل التالي';

  @override
  String get plEpisodes => 'الحلقات';

  @override
  String get plPreviousEpisode => 'الحلقة السابقة';

  @override
  String get plNextEpisode => 'الحلقة التالية';

  @override
  String get plListSearch => 'بحث';

  @override
  String get plListNoMatch => 'لا توجد نتائج مطابقة';

  @override
  String get plShortcutPercent => 'الانتقال إلى 0% – 90%';

  @override
  String get plKeyHint =>
      'اختر أمرًا ثم اضغط مفتاحه الجديد: حرف أو علامة، وحده أو مع Shift. يلغي Esc العملية. لا يمكن استخدام مفاتيح الأوامر الأخرى.';

  @override
  String get plKeyPress => 'اضغط مفتاحًا…';

  @override
  String plKeyTaken(String key, String command) {
    return 'المفتاح $key مخصص للأمر «$command». لم يتغير المفتاح.';
  }

  @override
  String plKeyUnusable(String key) {
    return 'لا يمكن استخدام $key هنا. لم يتغير المفتاح.';
  }

  @override
  String get plKeyResetMessage =>
      'تستعيد جميع أوامر المشغل مفاتيحها الأصلية. لا تتغير الإعدادات الأخرى.';

  @override
  String get onlineSubtitles => 'الترجمات عبر الإنترنت';

  @override
  String get openSubtitlesTitle => 'الترجمات عبر الإنترنت (OpenSubtitles)';

  @override
  String get openSubtitlesSummary =>
      'البحث عن الترجمات وتنزيلها من OpenSubtitles.com';

  @override
  String get openSubtitlesCloudHint =>
      'جاهز للاستخدام دون مفتاح API. قد تكون حصة التنزيل المجانية المشتركة محدودة.';

  @override
  String get openSubtitlesLocalHint =>
      'استخدم مفتاح API الخاص بك من OpenSubtitles.com للاتصال المباشر.';

  @override
  String get openSubtitlesApiKey => 'مفتاح API';

  @override
  String get openSubtitlesRequestKey => 'إنشاء مفتاح API لـ OpenSubtitles';

  @override
  String get openSubtitlesRequestKeyHint =>
      'سجّل الدخول إلى opensubtitles.com، وافتح API Consumers، وأنشئ مفتاح تطبيق.';

  @override
  String get openSubtitlesPasteKey => 'لصق مفتاح API';

  @override
  String get openSubtitlesPasteKeyHint =>
      'الصق مفتاح API أعلاه واضغط على التحقق والحفظ.';

  @override
  String get openSubtitlesForgetKey => 'حذف مفتاح API المحفوظ';

  @override
  String get openSubtitlesSearchHint => 'البحث عن الترجمات حسب العنوان';

  @override
  String get openSubtitlesAllLanguages => 'الكل';

  @override
  String get openSubtitlesEmpty => 'لم يتم العثور على ترجمات مطابقة.';

  @override
  String get errOpenSubtitlesKeyRequired =>
      'أدخل مفتاح API لـ OpenSubtitles أولاً.';

  @override
  String get errOpenSubtitlesAuth => 'رفض OpenSubtitles مفتاح API هذا.';

  @override
  String get errOpenSubtitlesNotFound =>
      'لم يتم العثور على الترجمة في OpenSubtitles.';

  @override
  String get errOpenSubtitlesQuotaExceeded =>
      'تم بلوغ الحد اليومي لتنزيل الترجمات من OpenSubtitles. حاول لاحقاً أو أضف مفتاح API الخاص بك في الإعدادات.';

  @override
  String get errOpenSubtitlesRateLimited =>
      'يتم تقييد الطلبات من OpenSubtitles حالياً. حاول مرة أخرى بعد قليل.';

  @override
  String get errOpenSubtitlesUnavailable =>
      'خدمة OpenSubtitles غير متاحة مؤقتاً.';
}
