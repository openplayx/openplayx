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
      'يعتمد توفّر هذه الميزات على هذا الجهاز.';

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
      'تُرسل التسجيلات الصوتية إلى الخدمة التي أعددتها. يُحفظ مفتاح API على هذا الجهاز فقط.';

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
  String get aiToolsWebSummary => 'البحث في الويب أو قراءة محتوى صفحة معينة.';

  @override
  String get aiToolsOpen => 'فتح الأداة';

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
  String get themeAppleTv => 'Apple TV';

  @override
  String get themeBlueRadiance => 'وهج أزرق';

  @override
  String get themePurpleHaze => 'ضباب أرجواني';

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
  String get preferenceSaveFailed => 'تعذّر حفظ التفضيلات';

  @override
  String get preferenceSaveRetry =>
      'لم يُحفظ التغيير. تحقق من الاتصال أو حُلّ التعارض في مزامنة الحساب، ثم أعد المحاولة.';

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
  String get aboutWebsiteOpenFailed => 'تعذّر فتح موقع OpenPlayX.';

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
  String get welcomeAccount => 'تسجيل الدخول أو إنشاء حساب';

  @override
  String get welcomeEmail => 'المتابعة بالبريد الإلكتروني';

  @override
  String get welcomeJoinHint =>
      'اطلب من مسؤول المساحة مسح رمز QR والموافقة على هذا الجهاز. لا يلزم حساب.';

  @override
  String get welcomeShowQr => 'عرض رمز QR';

  @override
  String get welcomeSkip => 'تخطٍّ الآن';

  @override
  String get welcomeBack => 'العودة إلى شاشة الترحيب';

  @override
  String get welcomeSyncRecoveryHint =>
      'لا يزال هذا الجهاز متصلًا بالمساحة. يمكنك إعادة محاولة المزامنة، أو قطع الاتصال بالمساحة لاختيار طريقة أخرى للبدء.';

  @override
  String get welcomeWaitingApproval => 'بانتظار موافقة المسؤول';

  @override
  String get welcomePairExpired =>
      'انتهت صلاحية رمز QR هذا. أنشئ رمزًا جديدًا للمحاولة مرة أخرى.';

  @override
  String get welcomePairDeclined =>
      'انتهى طلب الإقران هذا. أنشئ رمزًا جديدًا للمحاولة مرة أخرى.';

  @override
  String get welcomeLibrarySyncing => 'جارٍ مزامنة مكتبتك المشتركة…';

  @override
  String get welcomeSharedEmptyAdmin =>
      'لا توجد وسائط في هذه المساحة بعد. أضف مصدر وسائط.';

  @override
  String get welcomeSharedEmptyMember =>
      'لا توجد وسائط في هذه المساحة بعد. اطلب من مسؤول المساحة إضافة وسائط.';

  @override
  String get continueWatching => 'متابعة المشاهدة';

  @override
  String get continueEmpty => 'ستظهر هنا مقاطع الفيديو التي لم تُكمل مشاهدتها.';

  @override
  String get recentEmpty =>
      'لا يوجد سجل مشاهدة بعد. اختر فيديو من مكتبتك أو مصادرك.';

  @override
  String get rewatch => 'اكتملت المشاهدة · تشغيل من جديد';

  @override
  String get libraryOpenFailed => 'تعذّر فتح المكتبة. حاول مرة أخرى.';

  @override
  String get platformUnsupported => 'التشغيل غير متاح على هذه المنصة.';

  @override
  String get historyUnavailable =>
      'الملف المرتبط بسجل المشاهدة هذا لم يعد متاحًا.';

  @override
  String get fileUnavailable => 'الملف غير متاح';

  @override
  String get historyOpenFailed =>
      'تعذّر تشغيل هذا العنصر. تحقق من الملف ومصدره.';

  @override
  String get libraryLoadFailed => 'تعذّر فتح المكتبة. ارجع وحاول مرة أخرى.';

  @override
  String get createLibrary => 'إنشاء مكتبة';

  @override
  String get contentType => 'نوع المحتوى';

  @override
  String get mixed => 'مختلط';

  @override
  String get movie => 'أفلام';

  @override
  String get series => 'مسلسلات';

  @override
  String get homeVideos => 'فيديوهات عائلية';

  @override
  String get audio => 'الصوت';

  @override
  String get chooseScopeSource => 'اختر مصدرًا لفحصه';

  @override
  String get addEnabledSource => 'أضف مصدرًا وفعّله أولًا.';

  @override
  String get bindFailed =>
      'تعذّرت إضافة المصدر. تحقق من الاتصال وأعد المحاولة.';

  @override
  String get scanFailedRetained =>
      'فشل الفحص. تبقى الوسائط المفهرسة سابقًا في المكتبة. حاول مرة أخرى.';

  @override
  String get localUnavailable => 'الملف المحلي غير متاح';

  @override
  String get watchedSuffix => ' · اكتملت المشاهدة';

  @override
  String get missingOnScan => 'لم يُعثر على هذا الملف في آخر فحص';

  @override
  String get verifyOnPlay => 'يُتحقّق من توفر الملف عند التشغيل';

  @override
  String get chooseVersion => 'اختر نسخة. يُحفظ موضع التشغيل لكل نسخة على حدة.';

  @override
  String get season => 'الموسم';

  @override
  String get episode => 'الحلقة';

  @override
  String get media => 'الوسائط';

  @override
  String get previousPage => 'السابق';

  @override
  String get nextPage => 'التالي';

  @override
  String get versionOpenFailed =>
      'تعذّر فتح هذه النسخة. تحقق من مصدرها أو اختر نسخة أخرى.';

  @override
  String get addToLibrary => 'إضافة إلى مكتبة أخرى';

  @override
  String get chooseLibrary => 'اختيار المكتبة';

  @override
  String get correctTitle => 'تعديل العنوان';

  @override
  String get continueIncludingHistory =>
      'متابعة المشاهدة (بما في ذلك العناصر غير الموجودة في مكتبتك)';

  @override
  String get allLibraries => 'جميع المكتبات';

  @override
  String get renameLibrary => 'إعادة تسمية المكتبة';

  @override
  String get addSourceScope => 'إضافة نطاق من مصدر';

  @override
  String get deleteLibrary => 'حذف المكتبة';

  @override
  String get deleteLibraryConfirm => 'هل تريد حذف هذه المكتبة؟';

  @override
  String get deleteLibraryDescription =>
      'يؤدي ذلك إلى حذف المكتبة فقط. تبقى الوسائط والملفات الأصلية والمفضلة.';

  @override
  String get searchLibrary => 'البحث في المكتبة';

  @override
  String get allSources => 'جميع المصادر';

  @override
  String get allTypes => 'جميع الأنواع';

  @override
  String get video => 'فيديو';

  @override
  String get allWatchStates => 'جميع حالات المشاهدة';

  @override
  String get watched => 'اكتملت المشاهدة';

  @override
  String get unwatched => 'لم تكتمل المشاهدة';

  @override
  String get restoreIgnored => 'استعادة العناصر المتجاهَلة في الفحص التالي';

  @override
  String get sourceNeedsSetup => 'يلزم إعداد المصدر';

  @override
  String get rescan => 'إعادة الفحص';

  @override
  String get removeBinding => 'إزالة مصدر الملفات';

  @override
  String get removeBindingConfirm => 'هل تريد إزالة مصدر الملفات هذا؟';

  @override
  String get createFirstLibrary => 'أنشئ مكتبتك الأولى';

  @override
  String get noMatchingMedia => 'لا توجد وسائط مطابقة';

  @override
  String get libraryEmpty =>
      'لا توجد وسائط بعد. اختر نطاقًا لفحصه أو أعد الفحص.';

  @override
  String get browseFailed => 'تعذّر التصفح. تحقق من المصدر وأعد المحاولة.';

  @override
  String get scopeDescription =>
      'اختر مجلدًا أو مكتبة على الخادم يمكنك الوصول إليها. يضيف الفحص الوسائط إلى مكتبتك دون تنزيلها.';

  @override
  String get parent => 'المجلد الأعلى';

  @override
  String get loadMore => 'تحميل المزيد';

  @override
  String get rootFolder => 'المجلد الجذر';

  @override
  String get confirmScanScope => 'فحص هذا النطاق';

  @override
  String get chooseScanScope => 'اختيار نطاق الفحص';

  @override
  String get defaultDescription =>
      'تُستخدم المصادر الافتراضية عند عدم تحديد مصدر. تحتفظ الموارد الحالية بمصدرها وحسابها الأصليين.';

  @override
  String get defaultBrowse => 'مصدر التصفّح الافتراضي';

  @override
  String get defaultResolve => 'المصدر الافتراضي للعثور على الملفات';

  @override
  String get localFolder => 'مجلد محلي';

  @override
  String get pickFolderFailed => 'تعذّر اختيار المجلد. حاول مرة أخرى.';

  @override
  String get pickFolderUnavailable =>
      'لا يوفّر نظام هذا الجهاز أداة لاختيار المجلدات، لذا لا يمكن إضافة مجلدات محلية. استخدم نوعًا آخر من المصادر.';

  @override
  String get openBrowserFailed =>
      'تعذّر فتح المتصفح. استخدم رابط تسجيل الدخول للمحاولة مرة أخرى.';

  @override
  String get noPlexServers =>
      'لا توجد خوادم يمكن الوصول إليها في حساب Plex هذا.';

  @override
  String get plexSignInFailed => 'فشل تسجيل الدخول إلى Plex. حاول مرة أخرى.';

  @override
  String get enterToken => 'أدخل رمز وصول للاتصال.';

  @override
  String get signInPlexFirst => 'سجّل الدخول إلى Plex واختر خادمًا أولًا.';

  @override
  String get connectionFormFailed =>
      'فشل الاتصال. تحقق من العنوان وبيانات تسجيل الدخول.';

  @override
  String get hidePassword => 'إخفاء كلمة المرور';

  @override
  String get showPassword => 'إظهار كلمة المرور';

  @override
  String get copyPassword => 'نسخ كلمة المرور';

  @override
  String get passwordCopied => 'تم نسخ كلمة المرور';

  @override
  String get address => 'العنوان';

  @override
  String get addressHint => '192.168.1.10 أو https://media.example.com';

  @override
  String get username => 'اسم المستخدم';

  @override
  String get guestHelp => 'اترك اسم المستخدم وكلمة المرور فارغين للدخول كضيف.';

  @override
  String get password => 'كلمة المرور';

  @override
  String get keepCredentials =>
      'اتركه فارغًا للاحتفاظ ببيانات تسجيل الدخول الحالية.';

  @override
  String get advanced => 'خيارات متقدمة';

  @override
  String get port => 'المنفذ';

  @override
  String get optionalPath => 'المسار (اختياري)';

  @override
  String get smbPathHint => 'المجلد المشترك/مجلد الفيديو';

  @override
  String get serverPathHint => 'مثل jellyfin، أو اتركه فارغًا إن لم يوجد.';

  @override
  String get scanExtensions => 'امتدادات الملفات المراد فحصها';

  @override
  String get scanExtensionsHelp =>
      'اختر امتدادات الملفات التي تريد فحصها. يتم تخطي الملفات المخفية.';

  @override
  String get scanExtensionsAllFiles =>
      'عند عدم تحديد أي امتداد، تُفحص الملفات بغض النظر عن امتدادها.';

  @override
  String get scanExtensionsVideo => 'الفيديو';

  @override
  String get scanExtensionsAudio => 'الصوت';

  @override
  String get scanExtensionsCustom => 'مخصّص';

  @override
  String scanExtensionsSelected(int count, int total) {
    return 'تم تحديد $count من $total';
  }

  @override
  String get scanExtensionsSelectAll => 'تحديد الكل';

  @override
  String get scanExtensionsSelectNone => 'مسح';

  @override
  String get scanExtensionsAddHint => 'مثل iso';

  @override
  String get scanExtensionsInvalid =>
      'استخدم الأحرف اللاتينية والأرقام و- و+ فقط، على أن يبدأ الامتداد بحرف أو رقم ولا يتجاوز 16 حرفًا.';

  @override
  String scanExtensionsRemove(String extension) {
    return 'إزالة $extension';
  }

  @override
  String get scanExtensionsRestoreDefaults => 'استعادة الإعدادات الافتراضية';

  @override
  String get optionalDomain => 'مجموعة العمل (اختياري)';

  @override
  String get waitingPlex => 'في انتظار تفويض Plex…';

  @override
  String get signInPlex => 'تسجيل الدخول إلى Plex';

  @override
  String get signInPlexAgain => 'إعادة تسجيل الدخول إلى Plex';

  @override
  String get plexBrowserHelp =>
      'سجّل الدخول إلى Plex في متصفحك، ثم اختر خادمًا.';

  @override
  String get reopenSignIn => 'إعادة فتح صفحة تسجيل الدخول';

  @override
  String get server => 'الخادم';

  @override
  String get manualServer => 'الاتصال يدويًا';

  @override
  String get serverAddress => 'عنوان الخادم';

  @override
  String get portInAddress =>
      'إذا كنت تستخدم منفذًا مخصّصًا، فأدرجه في العنوان.';

  @override
  String get accessToken => 'رمز الوصول';

  @override
  String get addSource => 'إضافة مصدر وسائط';

  @override
  String get editSource => 'تعديل مصدر الوسائط';

  @override
  String get type => 'النوع';

  @override
  String get optionalName => 'الاسم (اختياري)';

  @override
  String get chooseFolder => 'اختيار مجلد';

  @override
  String get folderAccessHelp => 'اختر مجلدًا يُسمح لهذا التطبيق بالوصول إليه.';

  @override
  String get loadSourcesFailed => 'تعذّر تحميل المصادر. حاول مرة أخرى.';

  @override
  String get filePlayFailed => 'تعذّر تشغيل هذا الملف.';

  @override
  String get backToParent => 'العودة إلى المجلد الأعلى';

  @override
  String get disableSourceConfirm => 'هل تريد تعطيل مصدر الوسائط؟';

  @override
  String get disable => 'تعطيل';

  @override
  String get toggleSourceFailed => 'تعذّر تغيير حالة المصدر. حاول مرة أخرى.';

  @override
  String get connectionFailed => 'تعذّر الاتصال.';

  @override
  String get deleteSourceFailed => 'تعذّر حذف المصدر. حاول مرة أخرى.';

  @override
  String get folderEmpty => 'لا توجد وسائط قابلة للتصفّح في هذا المجلد.';

  @override
  String get addSourceShort => 'إضافة مصدر';

  @override
  String get playerClosed => 'المشغّل مغلق';

  @override
  String get historySaveFailed =>
      'تعذّر حفظ سجل المشاهدة. يمكنك متابعة التشغيل.';

  @override
  String get adjustFailed => 'فشل الضبط. حاول مرة أخرى.';

  @override
  String get audioTrack => 'المسار الصوتي';

  @override
  String get noAudioTracks => 'لا توجد مسارات صوتية متاحة';

  @override
  String get plDefaultAudioTrackOnly =>
      'يشغّل هذا التلفزيون المسار الصوتي الافتراضي للفيديو';

  @override
  String get subtitleTrack => 'الترجمة النصية';

  @override
  String get noSubtitleTracks => 'لا توجد ترجمة نصية متاحة للاختيار';

  @override
  String get subtitleOff => 'إيقاف الترجمة النصية';

  @override
  String numberedSubtitleTrack(int id) {
    return 'الترجمة النصية $id';
  }

  @override
  String get playbackCommandFailed => 'تعذّر التشغيل. حاول فتح الملف من جديد.';

  @override
  String get openFileFailed => 'تعذّر فتح الملف. اختر ملفًا مرة أخرى.';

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
      two: 'ثانيتين',
      one: 'ثانية واحدة',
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
      two: 'ثانيتين',
      one: 'ثانية واحدة',
    );
    return 'تقديم $_temp0';
  }

  @override
  String get playbackSpeed => 'سرعة التشغيل';

  @override
  String get morePlaybackSettings => 'المزيد من إعدادات التشغيل';

  @override
  String get lockControls => 'قفل عناصر التحكم';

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
  String get unlockControls => 'إلغاء قفل عناصر التحكم';

  @override
  String get saving => 'جارٍ الحفظ…';

  @override
  String get loading => 'جارٍ التحميل…';

  @override
  String watchProgress(int position, int duration) {
    return 'تمت مشاهدة $position / $duration دقيقة';
  }

  @override
  String metadataProgressLabel(int done, int total) {
    return 'جارٍ البحث عن معلومات الوسائط $done/$total';
  }

  @override
  String watchedMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'تمت مشاهدة $minutes دقيقة',
      few: 'تمت مشاهدة $minutes دقائق',
      two: 'تمت مشاهدة دقيقتين',
      one: 'تمت مشاهدة دقيقة واحدة',
    );
    return ' · $_temp0';
  }

  @override
  String localResource(String progress) {
    return 'ملف محلي (يُتحقّق من إمكانية الوصول عند التشغيل)$progress';
  }

  @override
  String setupResource(String progress) {
    return 'أعِدّ المصدر أو فعّله$progress';
  }

  @override
  String removeBindingDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يرتبط بهذا المصدر $count عنصر.',
      many: 'يرتبط بهذا المصدر $count عنصرًا.',
      few: 'يرتبط بهذا المصدر $count عناصر.',
      two: 'يرتبط بهذا المصدر عنصران.',
      one: 'يرتبط بهذا المصدر عنصر واحد.',
      zero: 'لا يرتبط بهذا المصدر أي عنصر.',
    );
    return '$_temp0 تؤدي إزالته إلى حذف سجلات الملفات وتقدّم التشغيل ومعلومات الوسائط للعناصر الموجودة هنا فقط. تُحفظ الملفات الأصلية.';
  }

  @override
  String disableSourceDescription(int playing, int running) {
    return 'قيد التشغيل: $playing، والطلبات الجارية: $running. يمكن أن يكتمل التشغيل الجاري، لكن هذا المصدر لن يقبل طلبات جديدة. تُحفظ الإعدادات والمفضلة والملفات المُنشأة.';
  }

  @override
  String deleteSourceDescription(int fileSources, int playing, int running) {
    return 'سيؤدي ذلك إلى حذف إعدادات الاتصال وبيانات تسجيل الدخول ومصادر الملفات ($fileSources) مع سجلاتها وتقدّم تشغيلها ومعلومات وسائطها. تُحفظ الملفات الأصلية. يمكن لعمليات التشغيل النشطة ($playing) والطلبات الجارية ($running) أن تكتمل.';
  }

  @override
  String deleteNamedSource(String name) {
    return 'هل تريد حذف $name؟';
  }

  @override
  String numberedAudioTrack(int id) {
    return 'المسار الصوتي $id';
  }

  @override
  String remainingTime(String time) {
    return 'متبقٍ $time';
  }

  @override
  String readSpeed(String speed) {
    return '$speed MB/s';
  }

  @override
  String get plRemoteBadge => 'عن بُعد';

  @override
  String get plRemoteBadgeTip =>
      'يتم البث عبر الوصول عن بُعد، ويستهلك ذلك من حركة بيانات الخادم.';

  @override
  String get notVerified => 'لم يتم التحقق بعد';

  @override
  String get disabled => 'معطّل';

  @override
  String get pendingApply => 'بانتظار التطبيق';

  @override
  String get applied => 'مُطبَّق';

  @override
  String get applyFailed => 'تعذّر التطبيق';

  @override
  String get credentialsMissing => 'يلزم تسجيل الدخول';

  @override
  String get credentialsReady => 'تم حفظ بيانات الاعتماد';

  @override
  String get localSource => 'مجلد محلي';

  @override
  String get credentialsUnknown => 'حالة بيانات الاعتماد غير معروفة';

  @override
  String get screenOrientation => 'اتجاه الشاشة';

  @override
  String get orientationSystem => 'حسب إعدادات النظام';

  @override
  String get orientationPortrait => 'عمودي';

  @override
  String get orientationLandscape => 'أفقي';

  @override
  String get videoRotation => 'تدوير الفيديو';

  @override
  String get rotationOriginal => 'الاتجاه الأصلي (0°)';

  @override
  String get sourceReady => 'جاهز';

  @override
  String get sourceConnectionFailed => 'فشل الاتصال';

  @override
  String get sourceInitialized => 'جاهز للتحقق من الاتصال';

  @override
  String get sourceSaved => 'تم الحفظ · بانتظار التحقق';

  @override
  String get credentialsNotRequired => 'لا يلزم إدخال بيانات اعتماد';

  @override
  String get credentialsUnverified =>
      'تم حفظ بيانات الاعتماد · لم يتم التحقق منها';

  @override
  String get credentialsExpiring => 'تنتهي صلاحية الرمز خلال 7 أيام';

  @override
  String get credentialsExpired => 'انتهت صلاحية الرمز';

  @override
  String get credentialsRejected => 'فشلت المصادقة · حدّث بيانات الاعتماد';

  @override
  String get credentialsVerified => 'تم التحقق من الاتصال';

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
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'عُثر على $n ملف وسائط',
      few: 'عُثر على $n ملفات وسائط',
      two: 'عُثر على ملفي وسائط',
      one: 'عُثر على ملف وسائط واحد',
      zero: 'لم يُعثر على ملفات وسائط',
    );
    return '$_temp0';
  }

  @override
  String get detailOverview => 'نظرة عامة';

  @override
  String get detailCast => 'طاقم التمثيل';

  @override
  String get detailDirectors => 'الإخراج';

  @override
  String seasonLabel(int n) {
    return 'الموسم $n';
  }

  @override
  String episodeLabel(int n) {
    return 'الحلقة $n';
  }

  @override
  String get detailNoEpisodes => 'لا توجد حلقات قابلة للتشغيل بعد.';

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
      'يتم التعرّف على الوسائط تلقائيًا. لا يُرسل إلى TMDB سوى العناوين والسنوات والمعرّفات واللغة.';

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
      'تُحفظ التفاصيل المقفلة والصور وتقدّم التشغيل ونسخ الوسائط.';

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
      'يؤدي ذلك إلى إزالة التفاصيل المستوردة والمطابقة. تُحفظ تعديلاتك والصور المقفلة وبيانات التشغيل.';

  @override
  String get metadataClearCache => 'مسح ذاكرة الصور المؤقتة';

  @override
  String get metadataBatch => 'استيراد البيانات الوصفية للمكتبة';

  @override
  String get metadataBatchDone =>
      'اكتمل استيراد البيانات الوصفية للمكتبة. راجع كل عنصر لمعرفة حالته.';

  @override
  String get metadataUnmatched => 'لم يُعثر على بيانات وصفية مطابقة';

  @override
  String get metadataAwaiting => 'اختر نتيجة مطابقة';

  @override
  String get metadataCompleted => 'تم حفظ البيانات الوصفية';

  @override
  String get metadataCancelled =>
      'أُلغيت العملية أو انقطعت، مع الاحتفاظ بالمعلومات المحفوظة';

  @override
  String get metadataBusy => 'جارٍ البحث عن البيانات الوصفية…';

  @override
  String get metadataNotStarted => 'لم يُحدّد العمل بعد';

  @override
  String get metadataFailed =>
      'تعذّرت قراءة البيانات الوصفية. تظل الوسائط الحالية متاحة.';

  @override
  String get metadataConflict =>
      'تشير تفاصيل الوسائط إلى أعمال مختلفة. اختر المطابقة الصحيحة.';

  @override
  String get metadataStale => 'تغيّرت المعلومات أثناء البحث. أعد البحث.';

  @override
  String get metadataAuth => 'اضبط رمز وصول صالحًا للقراءة من TMDB.';

  @override
  String get metadataOffline =>
      'فشل طلب الشبكة. أعد المحاولة عند توفر الاتصال.';

  @override
  String get metadataPermission => 'لا يسمح المصدر بقراءة هذا المرفق.';

  @override
  String get metadataRateLimited =>
      'طلبات كثيرة جدًا إلى TMDB. حاول مرة أخرى لاحقًا.';

  @override
  String get metadataMissingSource => 'ملف المصدر مفقود';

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
      'تُرسل رسائلك والسياق المحدّد ونتائج الأدوات إلى مزوّد النموذج الذي أعددته.';

  @override
  String get aiWelcome =>
      'اطلب مني العثور على وسائط أو متابعة المشاهدة أو التحكم في التشغيل. أعِدّ نموذجًا للبدء.';

  @override
  String get aiYou => 'أنت';

  @override
  String get aiToolResult => 'نتيجة الأداة';

  @override
  String get aiConfirmAction => 'تأكيد هذا التغيير';

  @override
  String get aiApprove => 'موافقة';

  @override
  String get aiInputHint => 'ماذا تودّ أن تشاهد؟';

  @override
  String get aiStop => 'إيقاف الإنشاء';

  @override
  String get aiSend => 'إرسال';

  @override
  String get aiToolFailed => 'لم تكتمل الأداة';

  @override
  String get aiConfigureFirst =>
      'في إعدادات النموذج، أدخل عنوان API واسم النموذج ومفتاح API.';

  @override
  String get aiSendFailed => 'تعذّر الإرسال. تحقق من طول النص وحاول مرة أخرى.';

  @override
  String get aiCancelled => 'توقّف الإنشاء. يتم الاحتفاظ بالإجراءات المكتملة.';

  @override
  String get aiTimeout => 'انتهت مهلة الطلب. يتم الاحتفاظ بالإجراءات المكتملة.';

  @override
  String get aiBudgetReached =>
      'تم بلوغ الحد الأقصى لهذه الجولة. يتم الاحتفاظ بالنتائج المكتملة.';

  @override
  String get aiProviderFailed =>
      'فشل طلب النموذج. تحقّق من مفتاح API والعنوان والنموذج.';

  @override
  String get aiInterrupted =>
      'أُغلق التطبيق قبل اكتمال العملية. لن تُنفَّذ الإجراءات مرة أخرى.';

  @override
  String aiTokenUsage(int count) {
    return 'الاستهلاك الذي أبلغ عنه المزوّد: $count tokens';
  }

  @override
  String get aiModelSettings => 'إعدادات النموذج';

  @override
  String get aiProviderDescription =>
      'واجهة API متوافقة مع OpenAI. تُخزَّن المفاتيح على هذا الجهاز فقط.';

  @override
  String get aiEndpoint => 'عنوان API';

  @override
  String get aiModel => 'اسم النموذج';

  @override
  String get aiApiKey => 'مفتاح API';

  @override
  String get aiKeyRequired => 'أدخل مفتاح API';

  @override
  String get aiKeySaved => 'اتركه فارغًا للاحتفاظ بالمفتاح المحفوظ';

  @override
  String get aiSaveFailed =>
      'تعذّر الحفظ. تحقق من الإعدادات ومن إذن الوصول إلى مخزن بيانات الاعتماد.';

  @override
  String aiExecuting(String name) {
    return 'جارٍ تنفيذ $name…';
  }

  @override
  String get aiAuthenticationFailed =>
      'فشلت المصادقة. تأكد من أن مفتاح API والعنوان من المزوّد نفسه.';

  @override
  String get aiRateLimited =>
      'تم بلوغ حد الطلبات لدى المزوّد. حاول مرة أخرى لاحقًا.';

  @override
  String get aiRequestRateLimited =>
      'الطلبات متكررة جدًا. انتظر دقيقة ثم حاول مرة أخرى.';

  @override
  String get aiDailyQuotaExceeded =>
      'استنفدت الرصيد المجاني لهذا اليوم. حاول مرة أخرى غدًا، أو استخدم خدمة النموذج الخاصة بك من الإعدادات.';

  @override
  String get aiProviderBusy => 'خدمة النموذج مشغولة. حاول مرة أخرى لاحقًا.';

  @override
  String get aiProtocolMismatch =>
      'عنوان API أو النموذج لا يدعم هذا الطلب. راجع نتائج اختبار الاتصال.';

  @override
  String get aiTextToolCall =>
      'لا يزال النموذج يعيد استدعاءات الأدوات كنص بعد إعادة المحاولة. تحقق مما إذا كان النموذج وواجهة API يدعمان استدعاء الأدوات.';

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
  String get nameFileSource => 'تسمية مصدر الملفات هذا';

  @override
  String get fileSourceEnable => 'تفعيل';

  @override
  String get fileSourceDisable => 'تعطيل';

  @override
  String get fileSourceDisabled => 'معطّل';

  @override
  String get noFileSources =>
      'لا توجد مصادر ملفات بعد. أضف مجلدًا لإنشاء مكتبتك.';

  @override
  String get removeFileSourceConfirm => 'هل تريد إزالة مصدر الملفات هذا؟';

  @override
  String get libraryEmptyNoMedia =>
      'لم يُعثر على وسائط. أعد الفحص أو تحقق من أسماء الملفات.';

  @override
  String get chooseFolderDescription =>
      'اختر مجلدًا ليكون مصدر ملفات. يضيف الفحص الوسائط إلى مكتبتك دون تنزيلها.';

  @override
  String get confirmFolder => 'استخدام هذا المجلد';

  @override
  String get libraryNoFileSources =>
      'لا توجد مصادر ملفات بعد. أضف مجلدًا إلى أحد الاتصالات ضمن «المصادر».';

  @override
  String get sourceTabConnections => 'الاتصالات';

  @override
  String get sourceTabFileSources => 'مصادر الملفات';

  @override
  String get aiNewChat => 'محادثة جديدة';

  @override
  String get aiChatHistory => 'المحادثات';

  @override
  String get aiShowMedia => 'عرض محتوى الرئيسية';

  @override
  String get aiExpandChat => 'توسيع في الرئيسية';

  @override
  String get aiLatest => 'العودة إلى الأحدث';

  @override
  String get aiDraftNext => 'جارٍ الرد. يمكنك كتابة رسالتك التالية الآن.';

  @override
  String get aiSuggestMedia => 'ساعدني في العثور على فيلم';

  @override
  String get aiSuggestResume => 'أين توقّفت عن المشاهدة؟';

  @override
  String get aiToolPreparing => 'جارٍ التحضير';

  @override
  String get aiToolRunning => 'قيد التنفيذ';

  @override
  String get aiToolWaiting => 'في انتظار التأكيد';

  @override
  String get aiToolSucceeded => 'اكتمل';

  @override
  String get aiToolCancelled => 'لم يُنفَّذ أو أُلغي';

  @override
  String get aiActionExpired => 'لم يعد هذا الإجراء متاحًا. اختر مرة أخرى.';

  @override
  String get aiRemoteImageBlocked => 'لم يتم تحميل الصورة البعيدة';

  @override
  String get aiOpenLink => 'هل تريد فتح الرابط الخارجي؟';

  @override
  String get aiLinkBlocked => 'لا يمكن فتح هذا الرابط';

  @override
  String get aiTaskSubmitted => 'تم إرسال المهمة';

  @override
  String get aiPartialFailure => 'بعض المصادر غير متاحة';

  @override
  String get aiMoreResults => 'تتوفر نتائج أخرى. اطلب عرض صفحة أخرى.';

  @override
  String get aiNoResults => 'لا توجد نتائج مطابقة';

  @override
  String get aiUntitledChat => 'محادثة جديدة';

  @override
  String get aiHistoryEmpty => 'لا توجد محادثات بعد';

  @override
  String get aiReplying => 'جارٍ الرد…';

  @override
  String get aiToolSummary => 'الإجراءات والنتائج من خدمات محلية';

  @override
  String get aiEarlier => 'تحميل رسائل أقدم';

  @override
  String get anonymousHelp =>
      'اترك اسم المستخدم وكلمة المرور فارغين للوصول المجهول.';

  @override
  String get s3AccessKey => 'Access Key ID';

  @override
  String get s3SecretKey => 'Secret Access Key';

  @override
  String get s3AnonymousHelp => 'لا تحتاج الحاويات العامة إلى مفاتيح.';

  @override
  String get s3Region => 'المنطقة (اختياري، القيمة الافتراضية us-east-1)';

  @override
  String get s3PathHint => '‏bucket/optional-prefix، مثل media/movies‏';

  @override
  String get remotePathHint => 'مثل media/movies، أو اتركه فارغًا للمجلد الجذر';

  @override
  String get dlnaSearch => 'البحث في الشبكة المحلية';

  @override
  String get dlnaSearching => 'جارٍ البحث…';

  @override
  String get dlnaNoDevices =>
      'لم يُعثر على خوادم وسائط. يمكنك إدخال عنوان URL لوصف الجهاز يدويًا.';

  @override
  String get lanDiscoveryNoServices =>
      'لم يتم العثور على خدمات في شبكتك المحلية. يمكنك إدخال عنوان الخادم يدويًا.';

  @override
  String get dlnaDevice => 'الجهاز';

  @override
  String get dlnaAddress => 'عنوان URL لوصف الجهاز';

  @override
  String get dlnaAddressHelp =>
      'يُملأ تلقائيًا عند اختيار جهاز مُكتشَف، ويمكنك أيضًا إدخاله يدويًا.';

  @override
  String get aiOpenExternal => 'فتح الرابط';

  @override
  String get serverBrowseAll => 'الكل';

  @override
  String get serverUnavailable => 'تعذّر الوصول إلى هذا الخادم';

  @override
  String get serverEmpty => 'لا يوجد محتوى هنا بعد';

  @override
  String get serverLoadMore => 'تحميل المزيد';

  @override
  String get localLibrary => 'المكتبة المحلية';

  @override
  String get remoteHomeAccess => 'الوصول عن بُعد إلى المنزل';

  @override
  String get remoteProxy => 'الخدمة (frpc proxy)';

  @override
  String get remoteNoProxies =>
      'لا توجد خدمات متاحة عن بُعد. انضم إلى مساحة من الإعدادات ← المشاركة والمزامنة، ثم حدّث الخدمات البعيدة.';

  @override
  String remoteProxyMissing(String name) {
    return '$name (غير مُعدّة في التطبيق)';
  }

  @override
  String get remoteLanAddress => 'عنوان HTTPS المقترن على الشبكة المحلية';

  @override
  String get remoteLanFingerprint =>
      'بصمة SHA-256 لشهادة الخدمة على الشبكة المحلية';

  @override
  String get remoteLanIdentityHelp =>
      'تأكد من البصمة السداسية العشرية المكوّنة من 64 خانة عبر قناة موثوقة. يجب أن تجتاز الشهادة أيضًا فحوصات الثقة في النظام.';

  @override
  String get remoteAutomatic =>
      'تلقائي: الشبكة المحلية بعد التحقق منها، وإلا فعن بُعد';

  @override
  String get remoteLocalOnly => 'الشبكة المحلية فقط';

  @override
  String get remoteRemoteOnly => 'عن بُعد فقط';

  @override
  String get developerMode => 'وضع المطوّر';

  @override
  String get developerModeDescription => 'إظهار أدوات تصحيح الأخطاء.';

  @override
  String get debugToolsSwitch => 'أدوات تصحيح الأخطاء';

  @override
  String get developerEntryUnlocked => 'تظهر خيارات المطوّر الآن في الإعدادات.';

  @override
  String get developerEntryAlreadyUnlocked => 'خيارات المطوّر ظاهرة بالفعل.';

  @override
  String developerUnlockRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نقرة أخرى لإظهار خيارات المطوّر',
      few: '$count نقرات أخرى لإظهار خيارات المطوّر',
      two: 'نقرتان أخريان لإظهار خيارات المطوّر',
      one: 'نقرة واحدة أخرى لإظهار خيارات المطوّر',
    );
    return '$_temp0';
  }

  @override
  String get metadataConfigureInSettings =>
      'أضف رمز وصول للقراءة في الإعدادات ← TMDB لتتمكن من البحث.';

  @override
  String get scrapeManagement => 'معلومات الوسائط المستوردة';

  @override
  String get scrapedCount => 'العناصر ذات المعلومات المستوردة';

  @override
  String scrapedCountValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا توجد عناصر',
    );
    return '$_temp0';
  }

  @override
  String get scrapeStorage => 'المساحة المستخدمة';

  @override
  String scrapeStorageDetail(String database, String artwork) {
    return 'قاعدة البيانات $database · ذاكرة الصور المؤقتة $artwork';
  }

  @override
  String get scrapeLoading => 'جارٍ الحساب…';

  @override
  String get scrapeClear => 'مسح معلومات الوسائط المستوردة';

  @override
  String get scrapeClearHint =>
      'يحذف تفاصيل TMDB وNFO والملصقات المخزّنة مؤقتًا.';

  @override
  String get scrapeClearTitle => 'هل تريد مسح معلومات الوسائط المستوردة؟';

  @override
  String get scrapeClearDescription =>
      'تُحذف نهائيًا تفاصيل TMDB وNFO والمطابقات والملصقات المُنزّلة. تُحفظ ملفات الفيديو وتقدّم التشغيل والتفاصيل الواردة من الخادم وتعديلاتك. يُستأنف البحث التلقائي إذا كان TMDB مُعدًّا.';

  @override
  String get scrapeCleared => 'تم مسح معلومات الوسائط المستوردة.';

  @override
  String get scrapeClearFailed => 'تعذّر المسح. حاول مرة أخرى لاحقًا.';

  @override
  String get artworkCacheLimit => 'الحد الأقصى لذاكرة الصور المؤقتة';

  @override
  String get artworkCacheLimitDescription =>
      'تُزال أقدم الصور المنزّلة عند الامتلاء. تُحفظ الصور المقفلة.';

  @override
  String get metadataProgressDone => 'اكتمل البحث عن معلومات الوسائط';

  @override
  String get edit => 'تعديل';

  @override
  String get refresh => 'تحديث';

  @override
  String get addFileSourceShort => 'إضافة مجلد';

  @override
  String shelfViewAll(int count) {
    return 'الكل · $count';
  }

  @override
  String get recentlyAdded => 'أُضيف مؤخرًا';

  @override
  String get homeFeatured => 'مختارات';

  @override
  String get homeHeroDetails => 'التفاصيل';

  @override
  String get detailResume => 'متابعة المشاهدة';

  @override
  String detailResumeEpisode(int season, int episode) {
    return 'متابعة الموسم $season · الحلقة $episode';
  }

  @override
  String get detailMovieParts => 'أجزاء الفيلم';

  @override
  String moviePartNumber(int number) {
    return 'الجزء $number';
  }

  @override
  String detailPlayEpisode(int season, int episode) {
    return 'تشغيل الموسم $season · الحلقة $episode';
  }

  @override
  String detailMinutesLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'بقيت $n دقيقة',
      few: 'بقيت $n دقائق',
      two: 'بقيت دقيقتان',
      one: 'بقيت دقيقة واحدة',
    );
    return '$_temp0';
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
  String get tvShows => 'مسلسلات';

  @override
  String seasonCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n موسم',
      many: '$n موسمًا',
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
  String get detailGenres => 'الأنواع';

  @override
  String get detailCollection => 'سلسلة أفلام';

  @override
  String get detailVersions => 'النسخ';

  @override
  String get detailViewAll => 'عرض الكل';

  @override
  String get detailScrollStart => 'العودة إلى البداية';

  @override
  String get detailScrollEnd => 'الانتقال إلى النهاية';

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
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n فيلم',
      many: '$n فيلمًا',
      few: '$n أفلام',
      two: 'فيلمان',
      one: 'فيلم واحد',
    );
    return '$_temp0';
  }

  @override
  String detailRuntime(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n دقيقة',
      few: '$n دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get markWatched => 'تعيين كمُشاهَد';

  @override
  String get markUnwatched => 'تعيين كغير مُشاهَد';

  @override
  String get aiMore => 'المزيد';

  @override
  String get aiGreeting => 'ماذا تودّ أن تشاهد الليلة؟';

  @override
  String get aiSuggestTonight => 'رشّح لي فيلمًا لهذه الليلة';

  @override
  String get aiSuggestContinue => 'متابعة ما كنت أشاهده';

  @override
  String get aiSuggestSciFi => 'ما أفلام الخيال العلمي الموجودة في مكتبتي؟';

  @override
  String get aiTestConnection => 'اختبار الاتصال';

  @override
  String get aiCheckingConnection => 'جارٍ اختبار الاتصال…';

  @override
  String get aiConnectionOk =>
      'نجح اختبار الاتصال (لم يُحفظ بعد). اضغط على «حفظ» للتطبيق.';

  @override
  String get aiConnectionOkNoTools =>
      'نجح اختبار الاتصال دون دعم الأدوات (لم يُحفظ بعد). اضغط على «حفظ» للتطبيق.';

  @override
  String get aiInvalidSettings => 'أدخل عنوان API صالحًا عبر HTTPS واسم نموذج.';

  @override
  String get remoteConnectionMode => 'طريقة الاتصال';

  @override
  String get ffmpegSnapshotDebug => 'تصحيح أخطاء لقطات FFmpeg';

  @override
  String get ffmpegSnapshotAgain => 'التقاط لقطة أخرى';

  @override
  String ffmpegSnapshotAt(String time, String duration) {
    return 'الإطار عند $time من $duration';
  }

  @override
  String ffmpegSnapshotFailed(String reason) {
    return 'فشل التقاط اللقطة ($reason).';
  }

  @override
  String get ffmpegUnavailable => 'معالجة FFmpeg غير متاحة في هذا الإصدار.';

  @override
  String get asrDebugTitle => 'تشخيص الصوت والترجمة النصية';

  @override
  String get asrChooseEpisode => 'اختر حلقة';

  @override
  String get asrSectionResource => 'المورد الحالي';

  @override
  String get asrSectionInput => 'الإدخال';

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
  String get asrDuration => 'المدة';

  @override
  String get asrUnknown => 'غير معروف';

  @override
  String get asrStart => 'البداية (بالثواني أو mm:ss)';

  @override
  String get asrEnd => 'النهاية (بالثواني أو mm:ss)';

  @override
  String get asrWhole => 'الحلقة كاملة';

  @override
  String get asrRangeHint =>
      'تم تحديد أول 60 ثانية. اختر «الحلقة كاملة» لمعالجتها بالكامل.';

  @override
  String get asrWholeUnavailable => 'المدة غير معروفة. اختر نطاقًا لمعالجته.';

  @override
  String get asrRangeInvalid =>
      'اختر وقت نهاية يأتي بعد وقت البداية ولا يتجاوز مدة الفيديو.';

  @override
  String asrChannels(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n قناة',
      few: '$n قنوات',
      two: 'قناتان',
      one: 'قناة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get asrNotDecodable => 'يتعذّر فك الترميز';

  @override
  String get asrEmbedded => 'على الجهاز';

  @override
  String get asrHttp => 'خدمة HTTP';

  @override
  String get asrNoBackends => 'أعِدّ خدمة أو نموذجًا للتعرّف على الكلام.';

  @override
  String get asrChecking => 'جارٍ التحقق…';

  @override
  String asrBackendReady(String engine, String revision) {
    return 'جاهز · $engine · النموذج $revision';
  }

  @override
  String asrBackendUnavailable(String reason) {
    return 'غير متاح: $reason';
  }

  @override
  String get asrExtractOnly => 'استخراج الصوت فقط';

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
  String get asrCancelling => 'جارٍ الإلغاء…';

  @override
  String get asrCancelled => 'تم الإلغاء';

  @override
  String get asrSucceeded => 'اكتمل';

  @override
  String asrFailed(String reason) {
    return 'فشل: $reason';
  }

  @override
  String get asrAudioTrack => 'المسار';

  @override
  String get asrAudioFormat => 'التنسيق';

  @override
  String get asrAudioSize => 'الحجم';

  @override
  String get asrAudioReused => 'يُستخدم الصوت المستخرج سابقًا للنطاق نفسه';

  @override
  String get asrNoSpeech => 'لم يُتعرّف على كلام في هذا النطاق.';

  @override
  String get asrWholeResult => 'الحلقة كاملة';

  @override
  String asrPartialResult(String start, String end) {
    return 'النطاق المحدّد: $start – $end';
  }

  @override
  String get asrSave => 'حفظ الترجمة النصية';

  @override
  String get asrExport => 'تصدير…';

  @override
  String get asrExported => 'تم التصدير.';

  @override
  String get asrSaved =>
      'تم الحفظ. ابحث عن «من الصوت» في قائمة الترجمات النصية.';

  @override
  String get asrSavedPartial =>
      'تم حفظ هذا النطاق. ابحث عن «من الصوت» في قائمة الترجمات النصية.';

  @override
  String get asrSaveHint =>
      'احفظ قبل المغادرة للاحتفاظ بالترجمة النصية الجديدة. لا تتغير الترجمات الحالية ولا التشغيل.';

  @override
  String get asrTaskId => 'معرّف المهمة';

  @override
  String get asrBackendLabel => 'الواجهة الخلفية';

  @override
  String get asrModel => 'النموذج';

  @override
  String get asrEngine => 'المحرك';

  @override
  String get asrLanguage => 'اللغة (auto / zh / en …)';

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
    return 'المدة $duration، وحجم الصوت نحو $size. قد يستغرق ذلك بعض الوقت.';
  }

  @override
  String get asrUploadTitle => 'هل تريد رفع الصوت إلى خدمة التعرّف على الكلام؟';

  @override
  String asrUploadBody(String host, String range, String insecure) {
    return 'سيُرفع صوت النطاق $range إلى $host. $insecure';
  }

  @override
  String get asrUploadInsecure =>
      'تستخدم هذه الخدمة HTTP، لذلك يُنقل الصوت دون تشفير.';

  @override
  String get asrUploadAllow => 'السماح بالرفع';

  @override
  String get asrUploadAuthorized => 'الرفع مسموح به';

  @override
  String get asrErrorNoAudio => 'لا يحتوي هذا الملف على مسار صوتي.';

  @override
  String get asrErrorDurationUnknown => 'المدة غير معروفة.';

  @override
  String get asrErrorModelMissing => 'النموذج غير مثبّت.';

  @override
  String get asrErrorEngineUnavailable =>
      'لا يدعم هذا الإصدار التعرّف على الكلام على الجهاز.';

  @override
  String get asrErrorUnreachable => 'تعذّر الوصول إلى الخدمة.';

  @override
  String get asrErrorUnauthorized =>
      'فشلت المصادقة لدى الخدمة. تحقق من رمز الوصول.';

  @override
  String get asrErrorUploadConsent => 'لم يُسمح بعد بالرفع إلى هذه الخدمة.';

  @override
  String get asrErrorTls => 'تعذّر التحقق من شهادة الخدمة.';

  @override
  String get asrErrorRemoteStream => 'لا يمكن قراءة هذا المصدر محليًا بعد.';

  @override
  String get asrErrorTrackChanged =>
      'تغيّر الملف. اختر المسار الصوتي مرة أخرى.';

  @override
  String get asrSettingsTitle => 'التعرّف على الكلام';

  @override
  String get asrModelFooter =>
      'نزّل نموذجًا لاستخدامه. يتحقق OpenPlayX من الملف أولًا.';

  @override
  String get asrModelDownload => 'تنزيل';

  @override
  String asrModelDownloading(String done, String total) {
    return 'جارٍ التنزيل $done / $total';
  }

  @override
  String get asrModelDownloadFailed => 'فشل التنزيل أو تعذّر التحقق من الملف.';

  @override
  String get asrModelImport => 'استيراد ملف نموذج…';

  @override
  String get asrModelImportRejected =>
      'حجم ملف النموذج أو مجموعه الاختباري غير مطابق.';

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
      'يُرفع الصوت بعد إذنك، دون روابط الفيديو أو بيانات اعتماد NAS.';

  @override
  String get asrServiceName => 'الاسم';

  @override
  String get asrServiceUrl => 'عنوان URL للخدمة';

  @override
  String get asrServiceToken => 'رمز الوصول';

  @override
  String get asrServiceUrlInvalid =>
      'أدخل عنوان https:// لا يتضمن بيانات اعتماد (يُقبل http:// فقط عند السماح به أدناه).';

  @override
  String get asrServiceInvalid => 'تحقق من النموذج واللغة.';

  @override
  String get asrAllowHttp =>
      'السماح باتصال HTTP غير مشفّر (الشبكة المحلية فقط)';

  @override
  String get asrAllowHttpHint =>
      'سيُنقل الصوت بدون تشفير. تبقى عمليات التحقق من شهادات HTTPS مفعّلة دائمًا.';

  @override
  String get asrInstallModel => 'تثبيت نموذج أو اختياره';

  @override
  String get asrRecheck => 'إعادة التحقق';

  @override
  String asrTranscribeBlocked(String reason) {
    return 'التعرّف على الكلام غير متاح: $reason';
  }

  @override
  String get embeddedSubtitles => 'الترجمات النصية المضمّنة';

  @override
  String get externalSubtitles => 'الترجمات النصية الخارجية';

  @override
  String get recognizedSubtitles => 'الترجمات النصية المنشأة من الصوت';

  @override
  String get recognizedSubtitleBadge => 'من الصوت';

  @override
  String recognizedSubtitleTitle(String time) {
    return 'تم الحفظ $time';
  }

  @override
  String recognizedSubtitlePartial(String start, String end) {
    return 'جزء $start–$end';
  }

  @override
  String get recognizedSubtitleFull => 'الحلقة كاملة';

  @override
  String get addSourceConnection => 'إضافة اتصال';

  @override
  String get sourcesDescription => 'اتصل بخادم أو خدمة تخزين سحابي أو مجلد.';

  @override
  String sourceActions(String name) {
    return 'إجراءات $name';
  }

  @override
  String get browseSourceFiles => 'تصفّح الملفات';

  @override
  String get sourceAwaitingVerification => 'في انتظار التحقق';

  @override
  String sourceFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مصدر ملفات',
      few: '$count مصادر ملفات',
      two: 'مصدرا ملفات',
      one: 'مصدر ملفات واحد',
      zero: 'لا توجد مصادر ملفات',
    );
    return '$_temp0';
  }

  @override
  String get sourceRootFolder => 'المجلد الجذر';

  @override
  String get rescanFileSource => 'إعادة الفحص';

  @override
  String plAbASet(String time) {
    return 'تم تعيين النقطة A عند $time';
  }

  @override
  String get plAbClear => 'مسح تكرار A-B';

  @override
  String get plAbCleared => 'تم مسح تكرار A-B';

  @override
  String get plAbLoop => 'تكرار A-B';

  @override
  String plAbLooping(String a, String b) {
    return 'تكرار $a – $b';
  }

  @override
  String get plAbSetA => 'تعيين النقطة A';

  @override
  String get plAbSetB => 'تعيين النقطة B';

  @override
  String get plAdvancedTools => 'صف الأدوات المتقدمة';

  @override
  String get plAspectDefault => 'افتراضي';

  @override
  String get plAspectRatio => 'نسبة العرض إلى الارتفاع';

  @override
  String get plAudioDelay => 'تأخير الصوت';

  @override
  String plBoosting(String speed) {
    return 'تقديم سريع $speed · ارفع إصبعك للعودة';
  }

  @override
  String get plDelayHint =>
      'تؤدي القيم الموجبة إلى تأخير الصوت أو الترجمة النصية.';

  @override
  String get plExitFullscreen => 'إنهاء ملء الشاشة';

  @override
  String get plFaster => 'أسرع';

  @override
  String get plFitBest => 'أفضل ملاءمة';

  @override
  String get plFitFill => 'ملء';

  @override
  String get plFitMode => 'حجم الصورة';

  @override
  String get plFitOriginal => 'الحجم الأصلي';

  @override
  String get plFullscreen => 'ملء الشاشة';

  @override
  String get plGo => 'انتقال';

  @override
  String get plInfo => 'معلومات';

  @override
  String get plInfoDuration => 'المدة';

  @override
  String get plInfoResolution => 'الدقة';

  @override
  String get plInfoTitle => 'العنوان';

  @override
  String get plJumpBackMedium => 'رجوع دقيقة واحدة';

  @override
  String get plJumpExtraShort => 'انتقال 3 ثوانٍ';

  @override
  String get plJumpForwardMedium => 'تقديم دقيقة واحدة';

  @override
  String get plJumpLong => 'انتقال 5 دقائق';

  @override
  String plJumpSeconds(String seconds) {
    return '$seconds ث';
  }

  @override
  String get plJumpToTime => 'الانتقال إلى وقت محدد';

  @override
  String get plJumpToTimeInvalid => 'أدخل وقتًا مثل 1:23:45 أو 12:30.';

  @override
  String get plLoadSubtitle => 'تحميل ملف ترجمة نصية…';

  @override
  String get plLockShort => 'قفل';

  @override
  String get plMediaInfo => 'معلومات الوسائط';

  @override
  String get plMenuAudio => 'الصوت';

  @override
  String get plMenuPlayback => 'التشغيل';

  @override
  String get plMenuSubtitle => 'الترجمة النصية';

  @override
  String get plMenuVideo => 'الفيديو';

  @override
  String get plMenuView => 'العرض';

  @override
  String get plMute => 'كتم الصوت';

  @override
  String get plMuted => 'الصوت مكتوم';

  @override
  String get plNextAudioTrack => 'المسار الصوتي التالي';

  @override
  String get plNextSubtitle => 'الترجمة النصية التالية';

  @override
  String get plNormalSpeed => 'السرعة العادية';

  @override
  String get plOrientationShort => 'تدوير';

  @override
  String get plPicture => 'الصورة';

  @override
  String get plPictureAndSound => 'الصورة والصوت';

  @override
  String get plInvertColors => 'عكس الألوان';

  @override
  String get plInvertColorsOn => 'تشغيل';

  @override
  String get plInvertColorsOff => 'إيقاف';

  @override
  String get plInvertColorsUnavailable => 'غير متاح';

  @override
  String get plInvertColorsFailed => 'تعذّر تغيير عكس ألوان الفيديو.';

  @override
  String get plRepeatMode => 'التكرار';

  @override
  String get plRepeatOff => 'بلا تكرار';

  @override
  String get plRepeatOne => 'تكرار هذا العنصر';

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
  String get plPreviousSubtitle => 'الترجمة النصية السابقة';

  @override
  String get plShortcutFocus => 'عنصر التحكم التالي';

  @override
  String get plShortcutClose => 'إغلاق أو رجوع مستوى واحد';

  @override
  String get plShortcutTimeline => 'شريط التقدم (انتقل إليه أولًا بمفتاح Tab)';

  @override
  String get plShortcutPreview => 'معاينة موضع';

  @override
  String get plShortcutEnds => 'معاينة البداية / النهاية';

  @override
  String get plShortcutCommit => 'الانتقال إلى المعاينة';

  @override
  String get plShortcutDiscard => 'إلغاء المعاينة';

  @override
  String get plShowPosition => 'عرض الموضع الحالي';

  @override
  String get plSleepEndOfItem => 'عند نهاية العنصر';

  @override
  String get plSleepFinished => 'أوقف مؤقت النوم التشغيل مؤقتًا';

  @override
  String plSleepMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes دقيقة',
      few: '$minutes دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get plSleepOff => 'إيقاف';

  @override
  String get plSleepShort => 'النوم';

  @override
  String get plSleepTimer => 'مؤقت النوم';

  @override
  String get plSlideToUnlock => 'اسحب إلى اليمين لإلغاء القفل';

  @override
  String get plSlower => 'أبطأ';

  @override
  String get plSnapshot => 'لقطة';

  @override
  String get plSnapshotFailed => 'تعذّر حفظ اللقطة';

  @override
  String plSnapshotSaved(String path) {
    return 'تم حفظ اللقطة: $path';
  }

  @override
  String get plSnapshotSavedToPhotos => 'تم حفظ اللقطة في صورك';

  @override
  String get plSnapshotPhotosDenied =>
      'لا يملك OpenPlayX إذن إضافة الصور. اسمح بذلك في إعدادات النظام، ثم أعد المحاولة.';

  @override
  String get plSpeedShort => 'السرعة';

  @override
  String get plStatistics => 'الإحصائيات';

  @override
  String get plStatsAudio => 'الصوت: المُشغَّل / المفقود';

  @override
  String get plStatsDemux => 'معدل بت فك الدمج';

  @override
  String get plStatsDecoding => 'فك ترميز الفيديو';

  @override
  String get plDecodingHardware => 'العتاد';

  @override
  String get plDecodingSoftware => 'البرمجيات';

  @override
  String get plDecodingUnknown => 'غير معروف';

  @override
  String get plStatsFrames => 'الإطارات: المعروضة / المفقودة';

  @override
  String get plStatsInput => 'معدل بت الإدخال';

  @override
  String get plStatsOverlay => 'لوحة الإحصائيات';

  @override
  String get plStatsRead => 'سرعة القراءة';

  @override
  String get plStop => 'إيقاف';

  @override
  String get plSubtitleDelay => 'تأخير الترجمة النصية';

  @override
  String get plSync => 'مزامنة';

  @override
  String get plTimeTooltip =>
      'نقرة: الإجمالي/المتبقي · نقرتان: الانتقال إلى وقت محدد';

  @override
  String get plToggleControls => 'إظهار/إخفاء عناصر التحكم';

  @override
  String get plToggleSubtitles => 'تفعيل الترجمة النصية أو إيقافها';

  @override
  String get plTrackAudio => 'الصوت';

  @override
  String get plTracks => 'الصوت والترجمة النصية';

  @override
  String get plTracksShort => 'المسارات';

  @override
  String get plTrackSubtitle => 'ترجمة نصية';

  @override
  String get plTrackVideo => 'الفيديو';

  @override
  String get plUnsupported => 'غير متاح في هذا المشغّل';

  @override
  String get plZoom => 'تكبير/تصغير';

  @override
  String get plZoomOriginal => 'الحجم الأصلي';

  @override
  String get plMenuPlaybackControl => 'عناصر التحكم في التشغيل';

  @override
  String plBoostingShort(String speed) {
    return 'تقديم سريع $speed';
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
  String get plTooSlow =>
      'هذا الفيديو يتطلب إمكانات أعلى من أن يشغّله هذا الجهاز بسلاسة. جرّب نسخة بمعدل بت أقل أو جهازًا أقوى.';

  @override
  String plTooSlowSwitch(String quality) {
    return 'التبديل إلى $quality';
  }

  @override
  String get plTooSlowSwitchLighter => 'التبديل إلى معدل بت أقل';

  @override
  String get plLayerNotice =>
      'يحتوي هذا الفيديو على طبقة تحسين Dolby Vision ‏(FEL). لا يدمجها هذا الجهاز ويعرض الصورة الأساسية.';

  @override
  String get plLayerNoticeNever => 'عدم التذكير مجددًا';

  @override
  String get plLayerNoticeOff =>
      'تم إيقاف هذا التذكير. يمكنك إعادة تشغيله من الإعدادات > المشغّل.';

  @override
  String get plStatsLayer => 'طبقة تحسين Dolby Vision';

  @override
  String get plStatsLayerCombined => 'مدمجة';

  @override
  String get plStatsLayerMissing => 'غير مدمجة';

  @override
  String get plPrefLayerNotice => 'تذكير طبقة تحسين Dolby Vision';

  @override
  String get plPrefLayerNoticeHint =>
      'ينبّهك مرة واحدة لكل فيديو عندما لا تُدمج طبقة التحسين (FEL).';

  @override
  String get plTooSlowDismiss => 'حسنًا';

  @override
  String get plTooSlowFailed => 'تعذّر تبديل النسخة';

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
  String get plSwipeUpToLock => 'اسحب لأعلى للقفل';

  @override
  String plSpeedLocked(String speed) {
    return 'تم تثبيت السرعة عند $speed';
  }

  @override
  String get plExternalSubtitleShort => '+ ترجمة خارجية';

  @override
  String get listSeparator => '، ';

  @override
  String get remoteAccess => 'الوصول عن بُعد';

  @override
  String get remoteHomeAndRoutes => 'المنزل ومسارات الاتصال';

  @override
  String get remoteImportTitle => 'استيراد إعدادات الوصول عن بُعد';

  @override
  String get remoteImportFooter =>
      'الصق إعدادات التطبيق المصدَّرة من Relay. تُطبَّق فور استيرادها.';

  @override
  String get remoteImportPlaceholder => 'إعدادات التطبيق بتنسيق JSON';

  @override
  String get remoteImport => 'استيراد';

  @override
  String get remoteImporting => 'جارٍ الاستيراد…';

  @override
  String get remoteImported => 'تم الاستيراد والتطبيق.';

  @override
  String get remoteClearConfirmTitle => 'هل تريد مسح إعدادات الوصول عن بُعد؟';

  @override
  String get remoteClearConfirmMessage =>
      'يزيل إعدادات الوصول عن بُعد وبيانات اعتماده من هذا الجهاز. استوردها مرة أخرى لاستعادة الوصول عن بُعد.';

  @override
  String get remoteClear => 'مسح';

  @override
  String get remoteClearing => 'جارٍ المسح…';

  @override
  String get remoteCleared => 'تم مسح إعدادات الوصول عن بُعد.';

  @override
  String get remoteNotImported => 'لم يتم الاستيراد بعد';

  @override
  String get remoteNotImportedHint =>
      'اضغط على «استيراد» لإضافة إعدادات الوصول عن بُعد.';

  @override
  String get remoteServerName => 'اسم الخادم';

  @override
  String get remoteCredentials => 'بيانات الاعتماد';

  @override
  String get remoteCredentialsSecure => 'محفوظة في التخزين الآمن للنظام';

  @override
  String get remoteProxyUnused => 'غير مستخدمة من أي مصدر';

  @override
  String remoteProxyUsedBy(String sources) {
    return 'المصادر: $sources';
  }

  @override
  String remoteProxyPort(int port) {
    return 'المنفذ $port';
  }

  @override
  String get remoteConnectionDetails => 'تفاصيل الاتصال';

  @override
  String get remoteRelayServer => 'خادم Relay';

  @override
  String get remoteRelayFooter =>
      'يستخدم التطبيق بأكمله هذا الاتصال. تُحفظ بيانات الاعتماد في التخزين الآمن للنظام.';

  @override
  String get remoteAvailableServices => 'الخدمات المتاحة';

  @override
  String get remoteAvailableServicesFooter =>
      'توفّر المساحة الحالية هذه الخدمات. اختر إحداها من تعديل مصدر الوسائط ← الوصول عن بُعد إلى المنزل.';

  @override
  String get remoteNeedsAttention => 'يتطلب الانتباه';

  @override
  String get remoteSourceProxyMissing =>
      'لا يمكن الوصول إلى هذه الخدمة عن بُعد في هذه المساحة.';

  @override
  String get statusConfigured => 'تم الإعداد';

  @override
  String get statusNotConfigured => 'لم يتم الإعداد';

  @override
  String get statusAvailable => 'متاح';

  @override
  String get statusUnavailable => 'غير متاح';

  @override
  String get plgGroupModel => 'النماذج';

  @override
  String get plgGroupExternal => 'الإمكانات الخارجية';

  @override
  String get plgGroupBuiltIn => 'الإمكانات المدمجة';

  @override
  String get plgGroupModelDescription => 'إعداد النموذج الذي يستخدمه الوكيل';

  @override
  String get plgGroupExternalDescription =>
      'خدمات مستضافة ذاتيًا أو سحابية تضيفها بنفسك';

  @override
  String get plgGroupBuiltInDescription =>
      'تأتي مع التطبيق، وجميعها مفعّلة افتراضيًا';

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
      other: '$count اتصال',
      many: '$count اتصالًا',
      few: '$count اتصالات',
      two: 'اتصالان',
      one: 'اتصال واحد',
    );
    return '$_temp0';
  }

  @override
  String get plgExternalHint =>
      'أدخل عنوانًا ورمزًا لاكتشاف خدمة وإعدادها تلقائيًا';

  @override
  String get plgExternalEmpty => 'لا توجد خدمات خارجية بعد';

  @override
  String get extConfigureTitle => 'إعداد إمكانية خارجية';

  @override
  String plgBuiltInHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إمكانية مدمجة.',
      few: '$count إمكانات مدمجة.',
      two: 'إمكانيتان مدمجتان.',
      one: 'إمكانية مدمجة واحدة.',
      zero: 'لا توجد إمكانات مدمجة.',
    );
    return '$_temp0 يعني الدعم المدمج أن التطبيق يوفّر هذه الإمكانية، أما المصادر البعيدة فلا يزال يلزم التحقق من اتصالها.';
  }

  @override
  String plgShowUnconfigured(int count) {
    return 'عرض غير المُعدّ ($count)';
  }

  @override
  String get plgHideUnconfigured => 'إخفاء غير المُعدّ';

  @override
  String get plgNoneConfigured => 'لم يتم إعداد أي شيء بعد';

  @override
  String plgGroupEmpty(String group) {
    return 'لا يوجد محتوى في $group بعد';
  }

  @override
  String get plgNoAssistant => 'لا يتضمن هذا الإصدار مساعد الذكاء الاصطناعي';

  @override
  String get plgSelectForDetail => 'اختر عنصرًا لعرض التفاصيل';

  @override
  String get plgDeviceUnsupported => 'غير مدعوم على هذا الجهاز';

  @override
  String get plgTemporarilyUnavailable => 'غير متاح مؤقتًا';

  @override
  String get plgDisabled => 'الإضافة معطّلة';

  @override
  String plgDisableConfirmTitle(String name) {
    return 'هل تريد تعطيل «$name»؟';
  }

  @override
  String get plgImpactIntro =>
      'تُحظر الاستدعاءات الجديدة فورًا. تُحفظ إعدادات المثيلات والترجمات النصية المنشأة والسجل.';

  @override
  String plgImpactPlaying(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'تستمر $count جلسة تشغيل حتى انتهاء التشغيل، ثم تُحرَّر اتصالاتها.',
      few: 'تستمر $count جلسات تشغيل حتى انتهاء التشغيل، ثم تُحرَّر اتصالاتها.',
      two: 'تستمر جلستا تشغيل حتى انتهاء التشغيل، ثم تُحرَّر اتصالاتهما.',
      one: 'تستمر جلسة تشغيل واحدة حتى انتهاء التشغيل، ثم يُحرَّر اتصالها.',
    );
    return '$_temp0';
  }

  @override
  String plgImpactRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يُحرَّر $count طلب قيد التنفيذ عند اكتمالها.',
      many: 'يُحرَّر $count طلبًا قيد التنفيذ عند اكتمالها.',
      few: 'تُحرَّر $count طلبات قيد التنفيذ عند اكتمالها.',
      two: 'يُحرَّر طلبان قيد التنفيذ عند اكتمالهما.',
      one: 'يُحرَّر طلب واحد قيد التنفيذ عند اكتماله.',
    );
    return '$_temp0';
  }

  @override
  String plgImpactInstances(String instances) {
    return 'المثيلات المتأثرة: $instances.';
  }

  @override
  String get actionFailedRetry => 'حدث خطأ ما. حاول مرة أخرى.';

  @override
  String get plgUnavailableReason => 'سبب عدم التوفر';

  @override
  String get plgSwitch => 'مفتاح تشغيل الإضافة';

  @override
  String get plgSwitchOn => 'يقبل الاستدعاءات الجديدة';

  @override
  String get plgSwitchOff =>
      'الاستدعاءات الجديدة محظورة، وإعدادات المثيلات محفوظة';

  @override
  String get plgLocation => 'مكان التنفيذ';

  @override
  String get plgLocationDevice => 'يعمل على هذا الجهاز';

  @override
  String get plgLocationNetwork =>
      'يتصل التطبيق من هذا الجهاز بخدمة التخزين التي أعددتها';

  @override
  String get plgLocationSelfHosted =>
      'يشغّل التطبيق المحوّل على هذا الجهاز، ويُنفَّذ العمل على الخادم الذي أعددته';

  @override
  String get plgLocationCloudApi =>
      'يستدعي التطبيق واجهة API سحابية من هذا الجهاز';

  @override
  String get plgDependencies => 'التبعيات';

  @override
  String plgDependency(String name, String status) {
    return '$name ($status)';
  }

  @override
  String get plgCapabilities => 'الإمكانات';

  @override
  String get plgCapabilitiesFooter =>
      'لا تظهر هنا إلا الطرق التي تنفّذها هذه الإضافة فعليًا.';

  @override
  String plgInstancesTitle(int count) {
    return 'الاتصالات ($count)';
  }

  @override
  String plgInstanceBusy(int playing, int running) {
    return 'قيد الاستخدام: التشغيل $playing · الطلبات $running';
  }

  @override
  String get plgNoInstances => 'لا توجد اتصالات';

  @override
  String get plgOpenSettings => 'فتح الإعدادات';

  @override
  String get plgManageSources => 'إدارة الاتصالات';

  @override
  String get plgRuntime => 'الحالة والتشخيص';

  @override
  String plgRevisions(String saved, String applied) {
    return 'المراجعة المحفوظة $saved · السارية $applied';
  }

  @override
  String get plgNotApplied => 'لم تُطبَّق بعد';

  @override
  String get plgPendingApply =>
      'الإعدادات الجديدة بانتظار التطبيق، ولا تزال المراجعة القديمة تخدم الاستدعاءات الجارية';

  @override
  String plgActivity(int playing, int running) {
    return 'التشغيل النشط $playing · الطلبات الجارية $running';
  }

  @override
  String plgLastError(String code) {
    return 'آخر خطأ: $code';
  }

  @override
  String get plgRefreshStatus => 'تحديث الحالة';

  @override
  String get plgCopyDiagnostics => 'نسخ بيانات التشخيص دون معلومات حساسة';

  @override
  String get plgCopyDiagnosticsHint =>
      'دون عناوين أو حسابات أو مسارات أو مفاتيح';

  @override
  String get plgDiagnosticsCopied => 'تم نسخ بيانات التشخيص';

  @override
  String get extConnectionOk => 'الاتصال سليم';

  @override
  String extRemoveConfirmTitle(String name) {
    return 'هل تريد إزالة «$name»؟';
  }

  @override
  String get extRemoveConfirmMessage =>
      'يؤدي ذلك إلى إزالة العنوان والرمز من التطبيق. تبقى بيانات الخادم كما هي.';

  @override
  String get extNeedsRecheck => 'حدّث الأدوات لاستخدام هذا العنصر';

  @override
  String extToolAiUnavailable(String problem) {
    return 'غير متاح للذكاء الاصطناعي: $problem';
  }

  @override
  String get extToolNeedsConfirm => 'يطلب تأكيدك أولًا';

  @override
  String get extAiServiceUnavailable =>
      'الخدمة غير متاحة، لذلك لا يمكن للذكاء الاصطناعي استدعاؤها الآن';

  @override
  String get extAiNeedsRecheck => 'اختر «تحديث الأدوات» لتحميل تفاصيل الأداة.';

  @override
  String extAiSummary(int usable, int total) {
    return 'يمكن للذكاء الاصطناعي استخدام $usable من أصل $total من الأدوات. سيُطلب تأكيدك قبل أي تغيير.';
  }

  @override
  String get extRemoved => 'تمت إزالة هذه الإمكانية الخارجية';

  @override
  String extVersion(String version) {
    return 'الإصدار $version';
  }

  @override
  String get extAiCalls => 'استدعاءات الذكاء الاصطناعي';

  @override
  String extToolsTitle(int count) {
    return 'الأدوات ($count)';
  }

  @override
  String get extNoTools => 'لا توجد أدوات';

  @override
  String get extRecheck => 'تحديث الأدوات';

  @override
  String get extCheckAccess => 'التحقق من الوصول إلى الخدمة';

  @override
  String get extConnecting => 'جارٍ الاتصال والاكتشاف…';

  @override
  String extAdded(String name) {
    return 'تمت إضافة «$name»';
  }

  @override
  String get extConfigureFooter =>
      'أدخل عنوان الخدمة ورمز الوصول. يستخدم التطبيق MCP للعثور على أدوات الخدمة.';

  @override
  String get extOfficialProviders => 'المزوّدون الرسميون';

  @override
  String get extOfficialTvmaze =>
      'ابحث عن المسلسلات والحلقات القادمة. تُرسل الاستعلامات مباشرةً إلى TVmaze.';

  @override
  String get extOfficialAnilist =>
      'ابحث في معلومات الأنمي العامة. تُرسل الاستعلامات مباشرةً إلى AniList.';

  @override
  String get extOfficialTavily =>
      'ابحث في الويب باستخدام مفتاح Tavily والحصة الخاصين بك.';

  @override
  String get extOfficialEnable => 'تفعيل';

  @override
  String get extOfficialConnectTavily => 'ربط Tavily';

  @override
  String get extOfficialGetKey => 'احصل على مفتاح API';

  @override
  String get extOfficialKey => 'مفتاح API لخدمة Tavily';

  @override
  String get extOfficialKeyNotice =>
      'يحتفظ OpenPlayX بمفتاح API خلال جلسة التطبيق الحالية فقط. أدخله من جديد بعد إنهاء التطبيق. يُجري التحقق عملية بحث واحدة في Tavily وقد يستهلك من رصيد حسابك.';

  @override
  String get tavilyGetKeyStep => '1. احصل على مفتاح API لخدمة Tavily';

  @override
  String get tavilyGetKeyStepHint =>
      'سجّل الدخول إلى لوحة تحكم Tavily وانسخ مفتاح API الخاص بك.';

  @override
  String get tavilyConnectStep => '2. الصق المفتاح واتصل';

  @override
  String get tavilyConnectStepHint =>
      'الصق المفتاح في الحقل أعلاه، ثم اختر «التحقق والاتصال».';

  @override
  String get extOfficialVerify => 'التحقق والاتصال';

  @override
  String get extOfficialQuota =>
      'بلغت الخدمة حد الطلبات أو الحصة المخصّصة. حاول مرة أخرى لاحقًا.';

  @override
  String get extOfficialUpdateKey => 'تحديث مفتاح API';

  @override
  String get extOfficialEnableTvmaze => 'تفعيل TVmaze';

  @override
  String get extOfficialEnableAnilist => 'تفعيل AniList';

  @override
  String get extOfficialSearchTvmaze => 'البحث في TVmaze';

  @override
  String get extOfficialSearchAnilist => 'البحث في AniList';

  @override
  String get extOfficialSearchTavily => 'البحث في Tavily';

  @override
  String get extPresets => 'مضمّنة مع OpenPlayX';

  @override
  String get extPresetHint => 'اضغط للإضافة. لا يلزم عنوان ولا رمز.';

  @override
  String get extServiceAddress => 'عنوان الخدمة';

  @override
  String get extAccessToken => 'رمز الوصول';

  @override
  String get extNameOptional => 'الاسم (اختياري)';

  @override
  String get extDetected => 'نتيجة الاكتشاف';

  @override
  String get extTools => 'الأدوات';

  @override
  String get extConnect => 'الاتصال والاكتشاف';

  @override
  String get scanStatusPending => 'لم يتم الفحص';

  @override
  String get scanStatusScanning => 'جارٍ الفحص';

  @override
  String get scanStatusDone => 'اكتمل الفحص';

  @override
  String get scanStatusFailed => 'فشل الفحص';

  @override
  String get scanStatusInterrupted => 'انقطع الفحص';

  @override
  String get scanRescanHint => 'يرجى إعادة الفحص';

  @override
  String get libraryDbTooNew =>
      'أُنشئت المكتبة بإصدار أحدث. يرجى تحديث التطبيق.';

  @override
  String get errConfigUnknownFields =>
      'تحتوي الإعدادات على حقول غير معروفة، ويجب الاحتفاظ بالإعدادات الأصلية.';

  @override
  String get errRemoteKinds =>
      'يدعم الوصول عن بُعد Jellyfin وEmby وPlex وSMB وWebDAV وSFTP.';

  @override
  String get errRemoteProtocolMismatch =>
      'بروتوكول الخدمة البعيدة غير مطابق. لا يدعم SMB حاليًا سوى وضع «عن بُعد فقط».';

  @override
  String get errConfigVersionNoOverwrite =>
      'إصدار الإعدادات غير متوافق، ولا يمكن الكتابة فوقها.';

  @override
  String get errAddressRequired => 'يرجى إدخال عنوان.';

  @override
  String get errTimeoutConcurrency =>
      'يجب أن تكون مهلة الطلب بين 1 و120 ثانية، وعدد الطلبات المتزامنة بين 1 و8.';

  @override
  String get errScopeCount =>
      'حدّد نطاق وصول واحدًا على الأقل، وبحد أقصى 100 نطاق و100 استثناء.';

  @override
  String get errScopeRelative =>
      'يجب أن تكون النطاقات والاستثناءات مسارات نسبية داخل المجلد الجذر. لا يُسمح باستخدام .. أو المسارات المطلقة.';

  @override
  String get errBrowseModeUnsupported => 'لا تدعم هذه الإضافة وضع التصفّح هذا.';

  @override
  String get errNoSearchIndex =>
      'لا توفّر هذه الإضافة البحث أو الفهرسة في الخلفية بعد.';

  @override
  String get errLibraryNoDirPolicy =>
      'لا تدعم مصادر المكتبات سياسات المجلدات بعد.';

  @override
  String get errChooseLocalFolder => 'يرجى اختيار مجلد محلي.';

  @override
  String get errAddressRelativeSegments =>
      'لا يمكن أن يحتوي العنوان على أجزاء مسار نسبية.';

  @override
  String get errInvalidServerAddress =>
      'أدخل عنوان خادم صالحًا، وضع بيانات الاعتماد في الحقول المخصّصة لها.';

  @override
  String get errSmbAddressFormat =>
      'يستخدم SMB المنفذ القياسي 445: ‎smb://host/share/optional-folder';

  @override
  String errUserIdRequired(String kind) {
    return 'يرجى إدخال معرّف مستخدم $kind.';
  }

  @override
  String get errSftpUsernameRequired => 'يرجى إدخال اسم مستخدم SFTP.';

  @override
  String get errServerAddressRequired => 'يرجى إدخال عنوان الخادم.';

  @override
  String get errInvalidHost =>
      'أدخل عنوان IP أو اسم مضيف أو عنوان خادم صالحًا.';

  @override
  String get errPortRange => 'يجب أن يكون المنفذ بين 1 و65535.';

  @override
  String get errSmbPort =>
      'لا يُدعم سوى منفذ SMB القياسي 445. استخدم عنوانًا دون منفذ مخصّص، مثل 192.168.1.10 أو smb://192.168.1.10/Movies.';

  @override
  String get errPathDots => 'لا يمكن أن يحتوي المسار على \".\" أو \"..\".';

  @override
  String get errSignInFailed =>
      'فشل تسجيل الدخول. تحقق من الحساب وكلمة المرور، أو امنح الإذن من جديد.';

  @override
  String get errAddressRedirected =>
      'يعيد هذا العنوان التوجيه إلى عنوان آخر. أدخل العنوان الفعلي للخادم.';

  @override
  String get errCannotConnectService =>
      'تعذّر الاتصال بالخدمة. تحقق من العنوان والشبكة.';

  @override
  String get errConnectTimeout => 'انتهت مهلة الاتصال. حاول مرة أخرى.';

  @override
  String errKindUsernameRequired(String kind) {
    return 'يرجى إدخال اسم مستخدم $kind.';
  }

  @override
  String get errNoValidSignIn => 'لم يُرجع الخادم نتيجة تسجيل دخول صالحة.';

  @override
  String get errPlexSessionExpired =>
      'انتهت صلاحية تسجيل الدخول. سجّل الدخول إلى Plex مرة أخرى.';

  @override
  String get errPlexServerUnreachable =>
      'تعذّر الاتصال بخادم Plex هذا. تأكد من أنه متصل بالإنترنت.';

  @override
  String errDlnaHttp(int status) {
    return 'فشل طلب جهاز DLNA (HTTP $status).';
  }

  @override
  String get errDlnaForeignHost => 'أعاد جهاز DLNA عنوانًا على مضيف آخر.';

  @override
  String get errDlnaNotMediaServer =>
      'هذا الجهاز ليس خادم وسائط (لا تتوفر خدمة دليل المحتوى).';

  @override
  String get errChooseFolder => 'يرجى اختيار مجلد.';

  @override
  String get untitled => 'بلا عنوان';

  @override
  String get errChooseVideoOrAudio => 'يرجى اختيار عنصر فيديو أو صوتي.';

  @override
  String get errNoPlayableAddress => 'لا يوجد عنوان صالح لتشغيل هذا العنصر.';

  @override
  String get plexPartMedia => 'الوسائط';

  @override
  String get errPathOutsideRoot => 'المسار خارج المجلد الجذر المُعدّ.';

  @override
  String get errOutsideScope =>
      'هذا المجلد خارج النطاق الذي يمكن لهذا الاتصال الوصول إليه.';

  @override
  String get errAttachmentTooLarge => 'المرفق كبير جدًا';

  @override
  String errServiceAccessDenied(String service, int status) {
    return 'رفضت خدمة $service الوصول (HTTP $status). تحقّق من اسم المستخدم وكلمة المرور.';
  }

  @override
  String get errFileNotFound => 'الملف أو المجلد غير موجود.';

  @override
  String errServiceRequestFailed(String service, int status) {
    return 'فشل طلب $service (HTTP $status).';
  }

  @override
  String get errFtpRefused => 'رفض خادم FTP الاتصال.';

  @override
  String get errFtpLogin =>
      'فشل تسجيل الدخول إلى FTP. تحقق من اسم المستخدم وكلمة المرور.';

  @override
  String get errFtpNoBinary => 'لا يدعم خادم FTP النقل الثنائي.';

  @override
  String get errPathChars => 'يحتوي المسار على أحرف غير مدعومة.';

  @override
  String get errFtpNoPassive => 'لا يدعم خادم FTP الوضع السلبي.';

  @override
  String get errFolderNotFoundOrDenied =>
      'المجلد غير موجود أو ليس لديك إذن بالوصول إليه.';

  @override
  String get errFtpList => 'تعذّر على FTP عرض محتويات المجلد.';

  @override
  String get errFtpNoResume =>
      'لا يدعم خادم FTP استئناف النقل، لذلك لا يمكن الانتقال داخل الفيديو.';

  @override
  String get errFtpRead => 'تعذّرت قراءة ملف FTP هذا.';

  @override
  String get errFtpNoSize =>
      'لم يُبلغ خادم FTP عن حجم الملف، لذلك لا يمكن تشغيله.';

  @override
  String get errSftpLogin =>
      'فشل تسجيل الدخول إلى SFTP. تحقق من اسم المستخدم وكلمة المرور.';

  @override
  String get errSftpDisabled => 'بروتوكول SFTP غير مفعّل على الخادم.';

  @override
  String get errPathDenied => 'لا يوجد إذن بالوصول إلى هذا المسار.';

  @override
  String get errSftpRequest => 'فشل طلب SFTP.';

  @override
  String get errSftpConnect => 'فشل اتصال SFTP.';

  @override
  String get errSftpPlay => 'تعذّر تشغيل ملف SFTP هذا.';

  @override
  String get errChooseFile => 'يرجى اختيار ملف.';

  @override
  String get errConnectionClosed => 'الاتصال مغلق.';

  @override
  String get errUnsafeResourceUrl => 'أعادت خدمة الوسائط عنوان مورد غير آمن.';

  @override
  String errMediaServerHttp(int status) {
    return 'فشل طلب خدمة الوسائط (HTTP $status). تحقق من العنوان وبيانات الاعتماد.';
  }

  @override
  String get errServerArtworkUnavailable => 'صور الخادم غير متاحة';

  @override
  String get errImageTooLarge => 'الصورة كبيرة جدًا';

  @override
  String get errNoPlayableVersion =>
      'لا توجد نسخة قابلة للتشغيل من هذه الوسائط.';

  @override
  String get errReselectVersion => 'ارجع إلى المكتبة واختر نسخة مرة أخرى.';

  @override
  String get errServerIdentityMismatch => 'هوية العنصر على الخادم غير مطابقة';

  @override
  String plexPartLabel(int index, String container) {
    return 'ملف $index · $container';
  }

  @override
  String get errNoPlayableFile => 'لا يوجد ملف قابل للتشغيل لهذه الوسائط.';

  @override
  String get errMultiPartUnsupported =>
      'تحتوي هذه الوسائط على عدة نسخ أو أجزاء، ولا يمكن تشغيلها مباشرةً بعد.';

  @override
  String get errMetadataNotThisServer =>
      'لا ينتمي استعلام البيانات الوصفية إلى مثيل الخادم هذا';

  @override
  String get errArtworkNotThisServer => 'لا تنتمي الصورة إلى مثيل الخادم هذا';

  @override
  String get srcFieldFolder => 'مجلد';

  @override
  String get srcFieldWorkgroup => 'مجموعة العمل (اختياري)';

  @override
  String get srcFieldRegion => 'المنطقة (اختياري)';

  @override
  String srcFieldRequired(String field) {
    return 'يرجى إدخال $field.';
  }

  @override
  String get errResourceNotThisSource =>
      'لا ينتمي المورد إلى مصدر الوسائط هذا.';

  @override
  String get errOutsideAuthorizedFolder => 'الملف خارج المجلد المسموح به.';

  @override
  String get errOutsideSmbShare => 'المسار خارج مشاركة SMB المُعدّة.';

  @override
  String get errSmbListShares =>
      'تعذّرت قراءة قائمة المشاركات. أدخل مسار المجلد المشترك ضمن «خيارات متقدمة» وحاول مرة أخرى.';

  @override
  String get errSmbPlay => 'تعذّر تشغيل ملف SMB هذا.';

  @override
  String get errAttachmentNotFound => 'المرفق غير موجود';

  @override
  String get errInvalidFileName => 'اسم الملف غير صالح.';

  @override
  String get errUnknownWriteShare =>
      'تعذّر تحديد المشاركة المراد الكتابة إليها.';

  @override
  String get errOpenPlayXFolderBlocked =>
      'يوجد ملف بالاسم نفسه في المشاركة، لذلك لا يمكن إنشاء مجلد OpenPlayX.';

  @override
  String get errTooManySameName =>
      'يوجد عدد كبير جدًا من الملفات بالاسم نفسه. رتّب مجلد OpenPlayX أولًا.';

  @override
  String get errTempNameConflict => 'تعارض في اسم الملف المؤقت. حاول مرة أخرى.';

  @override
  String get errUploadIncomplete =>
      'لم يكتمل الرفع، وتم التخلص من الملف المؤقت.';

  @override
  String get errSmbWrite =>
      'فشلت الكتابة إلى SMB. تأكد من أن الحساب يملك إذن الكتابة في هذه المشاركة.';

  @override
  String get errAttachmentTypeOrLimit => 'نوع المرفق أو حد القراءة غير مدعوم';

  @override
  String get errSourceMissing =>
      'مصدر الوسائط غير موجود أو أن إعداداته غير متوافقة.';

  @override
  String get errSourceKindChange => 'لا يمكن تغيير نوع المصدر أثناء التعديل.';

  @override
  String get errTokenRequired => 'يرجى إدخال رمز الوصول.';

  @override
  String get srcStatusDisabled => 'معطّل';

  @override
  String get srcStatusReady => 'جاهز';

  @override
  String get srcStatusFailed => 'فشل الاتصال';

  @override
  String get srcStatusInitialized => 'جاهز للتحقق من الاتصال';

  @override
  String get srcStatusSaved => 'تم الحفظ · بانتظار التحقق';

  @override
  String get errArtworkCacheLimit =>
      'الحد الأقصى لذاكرة الصور المؤقتة غير مدعوم.';

  @override
  String get errExtensions =>
      'يمكن أن تحتوي امتدادات الملفات على أحرف لاتينية وأرقام و- و+ فقط، وبحد أقصى 256 امتدادًا.';

  @override
  String get errSourceDisabled =>
      'مصدر الوسائط معطّل، ويتم الاحتفاظ بإعداداته.';

  @override
  String get errPluginDisabled =>
      'هذه الإضافة معطّلة، ويتم الاحتفاظ بإعدادات المثيلات.';

  @override
  String get errTokenExpired => 'انتهت صلاحية الرمز. حدّث بيانات الاعتماد.';

  @override
  String get errReselectLocalFolder =>
      'اختر المجلد المحلي مرة أخرى لاستعادة إذن الوصول.';

  @override
  String get errCredentialsUnavailable =>
      'بيانات الاعتماد غير متاحة. سجّل الدخول مرة أخرى أو حدّثها.';

  @override
  String get errInstanceChanged => 'تغيّرت إعدادات المثيل. حاول مرة أخرى.';

  @override
  String get errRequestTimedOut => 'انتهت مهلة الطلب.';

  @override
  String get errSourceUnreachable =>
      'تعذّر الوصول إلى مصدر الوسائط. تحقق من العنوان والأذونات وبيانات الاعتماد.';

  @override
  String get errSourceBusy =>
      'مصدر الوسائط مشغول أو يتلقى طلبات كثيرة جدًا. حاول مرة أخرى بعد قليل.';

  @override
  String get errCloudQuota =>
      'نفدت حصة التنزيل أو الوصول في التخزين السحابي. حاول مرة أخرى بعد بضع ساعات أو غدًا.';

  @override
  String get errInvalidPaging => 'معلمات تقسيم الصفحات غير صالحة.';

  @override
  String get errInvalidSearchPaging => 'بحث أو تقسيم صفحات غير صالح';

  @override
  String get errSearchUnsupported => 'هذا المصدر لا يدعم البحث';

  @override
  String get errMetadataUnsupported =>
      'لا يدعم هذا المصدر البحث عن البيانات الوصفية';

  @override
  String get errAttachmentsUnsupported => 'لا يدعم هذا المصدر قراءة المرفقات';

  @override
  String get errWriteUnsupported => 'هذا المصدر لا يدعم الكتابة.';

  @override
  String get errWriteTimeout =>
      'انتهت مهلة الكتابة. قد تبقى على الخادم ملفات مؤقتة تبدأ بـ .openplayx-.';

  @override
  String get errSourceProxyMissing =>
      'هذه الخدمة البعيدة غير متاحة في المساحة الحالية. تحقق من الخدمة وحدّثها من الإعدادات ← الوصول عن بُعد.';

  @override
  String get errReloadBeforeTest => 'أعد تحميل الإعدادات قبل الاختبار.';

  @override
  String get errTestTimeout => 'انتهت مهلة اختبار الاتصال.';

  @override
  String get errTestFailed =>
      'فشل اختبار الاتصال. تحقق من العنوان والأذونات وبيانات الاعتماد.';

  @override
  String get errManualScanDisabled =>
      'الفحص اليدوي للملفات غير مفعّل لهذا المصدر.';

  @override
  String get errScanLimit => 'يجب أن يكون حد الفحص بين 1 و5000.';

  @override
  String get errScanPageLimit =>
      'بلغ الفحص الحد الأقصى وهو 1000 صفحة مجلدات. قلّص نطاق الوصول.';

  @override
  String get errScanConfigChanged =>
      'تغيّرت إعدادات المصدر أثناء الفحص. أعد الفحص.';

  @override
  String get errTooManyQueued =>
      'توجد طلبات كثيرة جدًا في قائمة انتظار هذا المصدر. حاول مرة أخرى لاحقًا.';

  @override
  String get credNotRequired => 'لا يلزم إدخال بيانات اعتماد';

  @override
  String get credMissing => 'بيانات الاعتماد مفقودة';

  @override
  String get credConfigured => 'تم حفظ بيانات الاعتماد · لم يتم التحقق منها';

  @override
  String get credExpiring => 'تنتهي صلاحية الرمز خلال 7 أيام';

  @override
  String get credExpired => 'انتهت صلاحية الرمز';

  @override
  String get credRejected => 'فشلت المصادقة · حدّث بيانات الاعتماد';

  @override
  String get credVerified => 'تم التحقق من الاتصال';

  @override
  String get errConfigDbTooNew =>
      'قاعدة بيانات الإعدادات المحلية من إصدار أحدث. يرجى تحديث التطبيق.';

  @override
  String get errConfigVersionKept =>
      'إصدار الإعدادات غير متوافق، وتم الاحتفاظ بالبيانات الأصلية.';

  @override
  String get errInstanceMetaMismatch =>
      'لا تتطابق إعدادات المثيل مع بياناته الوصفية.';

  @override
  String get errInstanceQuarantined =>
      'إعدادات المثيل غير متوافقة أو تالفة. تم عزلها مع الاحتفاظ بالبيانات الأصلية.';

  @override
  String get errInstanceNoOverwrite =>
      'لا يمكن الكتابة فوق إعدادات مثيل بإصدار غير متوافق.';

  @override
  String get errConfigChangedElsewhereEdit =>
      'تغيّرت الإعدادات في نافذة أخرى. أعد التحميل قبل التعديل.';

  @override
  String get errConfigChangedDelete =>
      'تم تحديث الإعدادات. أعد التحميل قبل الحذف.';

  @override
  String get errDefaultInstanceChanged =>
      'تم تحديث إعداد المصدر الافتراضي. يرجى إعادة التحميل.';

  @override
  String get errSettingsChangedElsewhere =>
      'تغيّرت الإعدادات في نافذة أخرى. يرجى إعادة التحميل.';

  @override
  String get pickerVideoAudio => 'الفيديو والصوت';

  @override
  String get pickerAllFiles => 'جميع الملفات';

  @override
  String get errSeriesIdentityConflict =>
      'يوجد تعارض في هوية المسلسل أو الموسم';

  @override
  String get errInfoChangedReload =>
      'تغيّرت المعلومات. أعد التحميل وحاول مرة أخرى';

  @override
  String get errWorkIdConflict => 'تعارض في معرّف العمل، ويلزم التأكيد يدويًا';

  @override
  String get errInvalidFieldValue => 'قيمة الحقل غير صالحة';

  @override
  String get errPosterNotThisWork => 'لا ينتمي الملصق إلى هذا العمل';

  @override
  String get errRemoteConfigVersion =>
      'إصدار إعدادات الوصول عن بُعد غير متوافق أو تحتوي الإعدادات على حقول غير معروفة.';

  @override
  String get errRemoteOutboundCredential =>
      'أدرج إعداد outbound وبيانات اعتماده معًا.';

  @override
  String get errRemoteUuidPlacement => 'لا يجوز حفظ UUID إلا في credential.';

  @override
  String get errRemoteCredentialInvalid =>
      'بيانات اعتماد الوصول عن بُعد غير صالحة.';

  @override
  String get errRemoteProxiesInvalid =>
      'يجب ألا تكون أسماء الوكلاء فارغة أو مكررة، وأن يكون remotePort منفذًا صالحًا.';

  @override
  String get errRemotePolicyUnsupported => 'سياسة الاتصال عن بُعد غير مدعومة.';

  @override
  String get errRemoteLanNeedsHttps =>
      'يتطلب الوصول التلقائي عبر الشبكة المحلية نقطة نهاية HTTPS وبصمة SHA-256 لشهادة مقترنة.';

  @override
  String get errRemoteUnknownField =>
      'حقل غير معروف في إعدادات الوصول عن بُعد.';

  @override
  String get errRemoteChooseProxy =>
      'اختر الوكيل (proxy) المستخدم للوصول عن بُعد.';

  @override
  String get errRemoteEndpoint =>
      'يتطلب الوصول عن بُعد نقطة نهاية صالحة لخدمة HTTP(S) أو SMB.';

  @override
  String get errRemoteProxyRef =>
      'تحقق من اسم الوكيل وremotePort ومرجع بيانات الاعتماد.';

  @override
  String get errRemoteProxyHost => 'مضيف الوكيل أو طول الإعدادات غير صالح.';

  @override
  String get errRemoteTlsName => 'اسم خادم TLS للوكيل غير صالح.';

  @override
  String get errRemoteNeedsVless =>
      'يتطلب الإقران اتصالًا صادرًا من نوع VLESS TLS/REALITY مع تفعيل التحقق من الشهادة.';

  @override
  String get errRemoteCaPrivateKey =>
      'لا يمكن أن تحتوي إعدادات CA على مفتاح خاص.';

  @override
  String get errRemoteRealityPublic => 'يحفظ عميل REALITY المعلمات العامة فقط.';

  @override
  String get errRemoteAuthHeader =>
      'لا يمكن كتابة ترويسات مصادقة النقل في إعدادات المسار العامة.';

  @override
  String get errRemoteTlsField => 'حقل إعدادات TLS غير مدعوم.';

  @override
  String get errRemoteConfigTooLarge => 'الإعدادات كبيرة جدًا.';

  @override
  String get errRemoteInvalidJson =>
      'تنسيق JSON غير صالح. الصق الإعدادات الكاملة المصدَّرة من Relay.';

  @override
  String get errRemoteAppConfigShape =>
      'يجب أن تكون إعدادات التطبيق كائن JSON يحتوي فقط على \"outbound\" (كائن) و\"proxies\" (مصفوفة).';

  @override
  String get errRemoteProxyShape =>
      'يجب أن يحتوي كل وكيل على \"name\" (سلسلة نصية) و\"remotePort\" (منفذ) فقط.';

  @override
  String get errRemoteProxiesEmpty =>
      'لا يمكن أن تكون قائمة proxies فارغة، ويجب ألا تتكرر الأسماء.';

  @override
  String get errRemoteOutsideEndpoint =>
      'الطلب خارج نقطة نهاية الخدمة المسموح بها.';

  @override
  String get errRemoteRedirectElsewhere =>
      'لا يمكن تشغيل هذا الملف عن بُعد: يحوّله الخادم إلى موقع ويب آخر. شغّله على شبكتك المنزلية.';

  @override
  String get errRemoteCertMismatch =>
      'لا تتطابق شهادة الخدمة مع الهوية المقترنة.';

  @override
  String get errRemoteOutsidePaired => 'الاتصال خارج الخدمة المقترنة.';

  @override
  String get errRemoteLanUnreachable =>
      'تعذّر الوصول إلى الخدمة على الشبكة المحلية أو فشل التحقق من هويتها.';

  @override
  String get errRemoteCellularBlocked =>
      'الوصول عن بُعد عبر شبكة الجوّال معطّل، أو تعذّر تحديد الشبكة الحالية.';

  @override
  String get errRemoteCellularUnknown =>
      'تعذّر تحديد حالة شبكة الجوّال، لذلك تم حظر الاتصال عن بُعد.';

  @override
  String get errRemoteNoCore =>
      'يفتقر هذا الإصدار إلى نواة الاتصال عن بُعد. ثبّت إصدارًا يتضمن sing-box.';

  @override
  String get errRemoteNativeConfigTooLarge =>
      'إعدادات الاتصال عن بُعد كبيرة جدًا.';

  @override
  String get errRemoteCoreStart =>
      'فشل بدء نواة الاتصال عن بُعد. تحقق من إعدادات المسار.';

  @override
  String get rtDisabled => 'معطّل';

  @override
  String get rtUnchecked => 'لم يتم التحقق';

  @override
  String get rtStarting => 'جارٍ البدء';

  @override
  String get rtBlocked => 'يتطلب الانتباه';

  @override
  String get rtError => 'خطأ';

  @override
  String get rtDraining => 'جارٍ الإنهاء';

  @override
  String get healthLastOk => 'نجح آخر اتصال';

  @override
  String get healthLocal => 'هذا الجهاز';

  @override
  String get plgDraining =>
      'الاستدعاءات الجديدة محظورة، وفي انتظار انتهاء التشغيل أو المهام';

  @override
  String plgDependencyBlocked(String name) {
    return 'التبعية «$name» معطّلة أو غير متاحة';
  }

  @override
  String get plgNoInstanceAdded => 'لم تتم إضافة أي اتصال بعد';

  @override
  String get plgAllInstancesDisabled => 'جميع الاتصالات معطّلة';

  @override
  String get plgInstanceFailing => 'فشل أحد الاتصالات';

  @override
  String get plgSomeInstancesBlocked => 'تتطلب بعض الاتصالات الانتباه';

  @override
  String get plgNfoInstance => 'قواعد الملفات المجاورة';

  @override
  String get plgNoTmdb => 'لا يتضمن هذا الإصدار إعدادات TMDB';

  @override
  String get plgTmdbInstance => 'إعدادات TMDB';

  @override
  String get plgTmdbNoToken => 'لم يُضبط رمز وصول';

  @override
  String get plgNoFfmpeg =>
      'لا تتضمن هذه المنصة أو هذا الإصدار معالجة الوسائط عبر FFmpeg';

  @override
  String get plgFfmpegInstance => 'المعالجة على الجهاز';

  @override
  String get plgModelNotConfigured => 'لم يُضبط نموذج أو مفتاح';

  @override
  String get plgNoSources => 'لا يتضمن هذا الإصدار مصادر الوسائط';

  @override
  String get plgNoAsr => 'لا يتضمن هذا الإصدار التعرّف على الكلام';

  @override
  String plgModelDetail(String model) {
    return 'النموذج $model';
  }

  @override
  String get plgLocalAsrUnavailable => 'محرك التعرّف المحلي غير متاح';

  @override
  String get errTmdbTokenRequired => 'أعِدّ رمز وصول للقراءة من TMDB';

  @override
  String get errQueryCancelled => 'تم إلغاء الاستعلام';

  @override
  String get errTmdbResponseTooLarge => 'استجابة TMDB كبيرة جدًا';

  @override
  String get errTmdbAuth => 'فشلت مصادقة TMDB. حدّث الرمز';

  @override
  String get errTmdbNotFound => 'العنصر غير موجود في TMDB';

  @override
  String get errTmdbRateLimited =>
      'طلبات كثيرة جدًا إلى TMDB. حاول مرة أخرى لاحقًا.';

  @override
  String get errTmdbUnavailable => 'TMDB غير متاح مؤقتًا';

  @override
  String get errTmdbRequestFailed => 'فشل طلب TMDB';

  @override
  String get errTmdbInvalidResponse => 'تنسيق استجابة TMDB غير صالح';

  @override
  String get errTmdbUnreachable => 'تعذّر الاتصال بـ TMDB. تحقق من الشبكة';

  @override
  String get errTmdbNoAttachments => 'لا يقرأ TMDB مرفقات المصدر';

  @override
  String get errTmdbInvalidIds => 'معرّف TMDB أو رقم الموسم/الحلقة غير صالح';

  @override
  String get errIdentifySeriesFirst =>
      'تعرّف على المسلسل أولًا، ثم اختر الموسم والحلقة';

  @override
  String get errTmdbRefRequired => 'تتطلب التفاصيل مرجع TMDB';

  @override
  String get errTmdbInvalidIdentity => 'هوية عنصر TMDB أو عنوانه غير صالح';

  @override
  String get errBangumiResponseTooLarge => 'استجابة Bangumi كبيرة جدًا';

  @override
  String get errBangumiAuth => 'رفض Bangumi الطلب';

  @override
  String get errBangumiNotFound => 'العنصر غير موجود في Bangumi';

  @override
  String get errBangumiRateLimited =>
      'طلبات كثيرة جدًا إلى Bangumi. حاول مرة أخرى لاحقًا.';

  @override
  String get errBangumiUnavailable => 'Bangumi غير متاح مؤقتًا';

  @override
  String get errBangumiRequestFailed => 'فشل طلب Bangumi';

  @override
  String get errBangumiInvalidResponse => 'تنسيق استجابة Bangumi غير صالح';

  @override
  String get errBangumiUnreachable => 'تعذر الاتصال بـ Bangumi. تحقق من الشبكة';

  @override
  String get errBangumiNoAttachments => 'لا يقرأ Bangumi مرفقات المصدر';

  @override
  String get errBangumiInvalidIds =>
      'معرّف Bangumi أو رقم الموسم/الحلقة غير صالح';

  @override
  String get errBangumiRefRequired => 'تتطلب التفاصيل مرجع Bangumi';

  @override
  String get errBangumiInvalidIdentity =>
      'هوية عنصر Bangumi أو عنوانه غير صالح';

  @override
  String get errNfoRefRequired => 'تتطلب تفاصيل NFO مرجع مرفق';

  @override
  String get errNfoParse => 'تعذّر تحليل ملف NFO';

  @override
  String get errNfoTooLarge => 'حجم ملف NFO أكبر من 1 MiB';

  @override
  String get errNfoDtd => 'لا يُسمح بتعريفات DTD أو الكيانات في ملف NFO';

  @override
  String get errNfoTooManyNodes => 'يحتوي ملف NFO على عدد كبير جدًا من العُقد';

  @override
  String get errNfoTooDeep => 'مستويات التداخل في ملف NFO عميقة جدًا';

  @override
  String get errNfoType => 'نوع عنصر NFO غير مدعوم';

  @override
  String get errNfoFieldTooLong => 'أحد حقول NFO طويل جدًا';

  @override
  String get errInvalidMetadataQuery =>
      'معلمات البحث عن البيانات الوصفية غير صالحة';

  @override
  String get errMetadataQueryUnsupported =>
      'لا يدعم مثيل البيانات الوصفية هذا الاستعلام';

  @override
  String get errMediaKindUnsupported =>
      'البيانات الوصفية لهذا النوع من الوسائط غير مدعومة';

  @override
  String get errBackgroundIdentify => 'فشل التعرّف في الخلفية';

  @override
  String get errQueryStale => 'انتهت مهلة البحث أو أُلغي';

  @override
  String get errTmdbConfigChanged => 'تغيّرت إعدادات TMDB';

  @override
  String get errRequeryCandidates => 'ابحث عن النتائج المرشّحة مرة أخرى';

  @override
  String get errChooseEpisodeFirst => 'اختر موسمًا وحلقة محددين أولًا';

  @override
  String get errCandidateNotThisQuery =>
      'لا تنتمي النتيجة المرشّحة إلى هذا الاستعلام';

  @override
  String get errDetailIdentityMismatch => 'هوية التفاصيل غير مطابقة';

  @override
  String get errReloadCandidates => 'أعد تحميل النتائج المرشّحة';

  @override
  String get errInvalidLocalCandidate => 'نتيجة محلية مرشّحة غير صالحة';

  @override
  String get errChooseSeriesFirst => 'اختر مسلسلًا أولًا';

  @override
  String get errConfirmMatchFirst => 'أكّد المطابقة أولًا';

  @override
  String get errCatalogTooLarge =>
      'الفهرس كبير جدًا. قلّص نطاق البيانات الوصفية';

  @override
  String get errCursorStuck => 'لم يتقدّم مؤشر الصفحات';

  @override
  String get errEpisodeSeasonMissing => 'موسم هذه الحلقة غير موجود';

  @override
  String get errSourceConfigChanged => 'تغيّرت إعدادات المصدر';

  @override
  String get errInvalidYear => 'السنة غير صالحة';

  @override
  String get catSourceBrowse => 'تصفّح المجلدات';

  @override
  String get catSourceBrowseDesc => 'عرض مجلدات هذا المصدر وملفاته';

  @override
  String get catSourceResolve => 'تشغيل';

  @override
  String get catSourceResolveDesc =>
      'تمرير العنصر المحدّد إلى المشغّل، مع ربطه حصرًا بالمثيل التابع له';

  @override
  String get catSourceAttachments => 'قراءة المرفقات';

  @override
  String get catSourceAttachmentsDesc =>
      'قراءة الملفات الصغيرة مثل NFO والترجمات النصية الخارجية (بحد أقصى للحجم)';

  @override
  String get catSearchMedia => 'البحث في الوسائط';

  @override
  String get catSearchMediaDesc => 'البحث عن الأفلام والمسلسلات على الخادم';

  @override
  String get catMetadataLookup => 'البيانات الوصفية';

  @override
  String get catMetadataLookupDesc =>
      'قراءة البيانات الوصفية التي نظّمها خادم الوسائط';

  @override
  String get catSourceWrite => 'كتابة ملفات جديدة';

  @override
  String get catSourceWriteDesc =>
      'حفظ المقاطع المقتطعة في التطبيق والتنزيلات الخارجية كملفات جديدة في مجلد بالمصدر. لا تُستبدل الملفات الموجودة أبدًا، ويلزم التأكيد في كل مرة';

  @override
  String get catSummaryLocal => 'مجلدات على هذا الجهاز أو مثبّتة عليه';

  @override
  String get catSummarySmb => 'مشاركات Windows ومشاركات SMB على NAS';

  @override
  String get catSummaryWebdav => 'خدمات تخزين سحابي عبر WebDAV أو مجلدات NAS';

  @override
  String get catSummaryFtp => 'مجلدات خادم FTP';

  @override
  String get catSummarySftp => 'مجلدات الخادم عبر SSH';

  @override
  String get catSummaryS3 => 'حاويات تخزين كائنات متوافقة مع S3';

  @override
  String get catSummaryPlex => 'خادم وسائط Plex';

  @override
  String get catSummaryJellyfin => 'خادم وسائط Jellyfin';

  @override
  String get catSummaryEmby => 'خادم وسائط Emby';

  @override
  String get catSummaryDlna => 'خوادم وسائط DLNA على الشبكة المحلية';

  @override
  String get catDataLocal => 'تُقرأ المجلدات التي تسمح بها فقط.';

  @override
  String get catDataRemote =>
      'يتصل التطبيق من هذا الجهاز بالخادم الذي أعددته. تظهر أسماء الملفات والمجلدات في محادثات الذكاء الاصطناعي (فقط عند السماح للذكاء الاصطناعي باستخدام المصدر).';

  @override
  String get catNfoName => 'بيانات NFO الوصفية';

  @override
  String get catNfoSummary => 'يقرأ ملفات .nfo المخزّنة بجانب مقاطع الفيديو';

  @override
  String get catNfoToggle =>
      'يمكنك مسح المعلومات المستوردة من «معلومات الوسائط المستوردة». لا يوجد مفتاح منفصل للبحث التلقائي.';

  @override
  String get catNfoCap => 'بيانات وصفية محلية';

  @override
  String get catNfoCapDesc =>
      'يطابق تفاصيل الأفلام باستخدام ملفات NFO في المجلد نفسه';

  @override
  String get catTmdbSummary =>
      'البحث عن الأفلام والمسلسلات في The Movie Database';

  @override
  String get catTmdbToggle =>
      'أزل رمز الوصول لإيقاف استخدام TMDB. لا يوجد مفتاح منفصل للبحث التلقائي.';

  @override
  String get catTmdbData =>
      'تُرسل عمليات البحث العنوان والسنة المستخرجين إلى TMDB، ولا تُرسل محتوى الملفات أبدًا.';

  @override
  String get catTmdbCap => 'البحث عن البيانات الوصفية';

  @override
  String get catTmdbCapDesc =>
      'البحث عن الأفلام والمسلسلات ومطابقتها، ويتولى التطبيق الكتابة';

  @override
  String get catFfmpegName => 'معالجة الوسائط عبر FFmpeg';

  @override
  String get catFfmpegSummary =>
      'اللقطات وفحص الوسائط وتحويل الترميز واستخراج الصوت';

  @override
  String get catFfmpegData =>
      'تُعالَج الوسائط على هذا الجهاز، وتُحفظ النتائج في مجلد التطبيق.';

  @override
  String get catProbe => 'فحص الوسائط';

  @override
  String get catProbeDesc => 'قراءة المدة وبرامج الترميز والمسارات';

  @override
  String get catTranscode => 'تحويل الترميز';

  @override
  String get catTranscodeDesc =>
      'تحويل الترميز إلى ملف جديد باستخدام إعداد مسبق';

  @override
  String get dvHdr10LossWarning =>
      'التصدير بتنسيق HDR10 فقط. أُزيلت بيانات Dolby Vision الوصفية وطبقة التحسين، وفُقدت تفاصيل FEL.';

  @override
  String get catDetectSkips => 'اكتشاف المقدمات والخواتيم';

  @override
  String get catDetectSkipsDesc =>
      'مقارنة صوت حلقات الموسم على الجهاز وتصحيح فترات التخطي';

  @override
  String get skipIntro => 'تخطي المقدمة';

  @override
  String get skipOutro => 'تخطي الخاتمة';

  @override
  String get skipAdjust => 'ضبط فترة التخطي';

  @override
  String get skipStartHere => 'تعيين البداية عند الموضع الحالي';

  @override
  String get skipEndHere => 'تعيين النهاية عند الموضع الحالي';

  @override
  String get skipDismiss => 'إخفاء في هذا التشغيل';

  @override
  String get catExtractSubtitle => 'استخراج الترجمة النصية';

  @override
  String get catExtractSubtitleDesc =>
      'تصدير مسارات الترجمة المضمّنة النصية أو الرسومية';

  @override
  String get catExtractAudio => 'استخراج الصوت';

  @override
  String get catExtractAudioDesc =>
      'تصدير مسار صوتي للتعرّف على الكلام أو للحفظ';

  @override
  String get catSnapshot => 'لقطة';

  @override
  String get catSnapshotDesc => 'التقاط الإطار عند وقت محدد';

  @override
  String get catAsrName => 'التعرّف على الكلام';

  @override
  String get catAsrSummary =>
      'إنشاء ترجمات نصية ونصوص مفرّغة لمقاطع الفيديو بلغتها الأصلية';

  @override
  String get catAsrCapDesc =>
      'إنشاء ترجمات نصية ونصوص مفرّغة باللغة الأصلية، دون ترجمة إلى لغة أخرى';

  @override
  String get catLlmName => 'نموذج المحادثة';

  @override
  String get catLlmSummary =>
      'يوفّر نموذج اللغة الكبير لمساعد الذكاء الاصطناعي';

  @override
  String get catLlmToggle =>
      'يمكنك إعداد النموذج أو مسحه ضمن «محادثة الذكاء الاصطناعي والإدخال الصوتي». لا ينشئ أبدًا أدوات استدلال تستدعي نفسها.';

  @override
  String get catLlmData =>
      'يُرسل محتوى المحادثة وملخصات الصفحات ونتائج الأدوات إلى خدمة النموذج التي أعددتها، وقد يترتب على ذلك رسوم.';

  @override
  String get catLlmCap => 'استدلال المحادثة';

  @override
  String get catLlmCapDesc =>
      'إنشاء الردود واستدعاءات الأدوات لمساعد الذكاء الاصطناعي';

  @override
  String get catCategorySource => 'مصادر الوسائط';

  @override
  String get catCategoryMetadata => 'البيانات الوصفية';

  @override
  String get catCategoryMediaProcessing => 'معالجة الوسائط';

  @override
  String get catCategorySpeech => 'إنشاء الترجمة النصية';

  @override
  String get catLocationNetwork => 'تخزين شبكي';

  @override
  String get catLocationSelfHosted => 'خدمة مستضافة ذاتيًا';

  @override
  String get catLocationCloudApi => 'واجهة API سحابية';

  @override
  String get webSearchPresetName => 'البحث في الويب';

  @override
  String get webSearchCloudHint =>
      'استخدم بحث OpenPlayX في الويب دون مفتاح API. تسري حدود الاستخدام الخاصة بالمنصة.';

  @override
  String get errAssistantConfig =>
      'أدخل عنوان URL أساسيًا صالحًا لواجهة API عبر HTTPS (يُسمح بـ http فقط لخادم على هذا الجهاز، مثل http://localhost:11434/v1)، والنموذج، وحد الإخراج (128–16384)';

  @override
  String get errExtRootAddress =>
      'أدخل العنوان الجذر للخدمة، مثل https://bt.example.com';

  @override
  String get errExtHttpsRequired =>
      'يجب أن تستخدم العناوين العامة HTTPS. لا يُسمح بـ HTTP إلا لعناوين الشبكة المحلية أو هذا الجهاز';

  @override
  String get errExtTokenRequired => 'يرجى إدخال رمز الوصول';

  @override
  String get errExtTimeout => 'انتهت مهلة الاتصال';

  @override
  String get errExtUnreachable => 'تعذّر الاتصال بهذا العنوان';

  @override
  String get errExtConnectorKeyMissing =>
      'لا يوجد رمز وصول على هذا الجهاز. أدخل رمزًا هنا أو اسمح لهذا الـ Connector بمزامنة كلمات المرور.';

  @override
  String get errExtTls => 'فشل التحقق من شهادة TLS';

  @override
  String get errExtTooLarge => 'أعادت الخدمة بيانات أكثر من اللازم';

  @override
  String errExtRejected(String reason) {
    return 'رفضت الخدمة الطلب: $reason';
  }

  @override
  String errExtError(String code) {
    return 'أعادت الخدمة خطأ ($code)';
  }

  @override
  String get errExtTokenInvalid => 'رمز الوصول غير صالح';

  @override
  String get errExtNoMcp => 'لا يوفّر هذا العنوان نقطة نهاية MCP';

  @override
  String get errArtworkCancelled => 'تم إلغاء تحميل الصورة';

  @override
  String get errArtworkQuota => 'لا توجد مساحة كافية في ذاكرة الصور المؤقتة';

  @override
  String get errArtworkUnauthorized => 'عنوان الصورة غير مصرّح به';

  @override
  String get errArtworkTypeSize => 'نوع الصورة أو حجمها غير صالح';

  @override
  String get errArtworkEmptyOrLarge => 'الصورة فارغة أو كبيرة جدًا';

  @override
  String get errArtworkContentType => 'نوع محتوى الصورة غير مدعوم';

  @override
  String get errArtworkDecodeSize => 'أبعاد الصورة بعد فك الترميز كبيرة جدًا';

  @override
  String get errArtworkWait => 'انتظر حتى يكتمل تحميل الصورة';

  @override
  String get errLibraryClosing => 'جارٍ إغلاق المكتبة';

  @override
  String get errNameRequired => 'يرجى إدخال اسم';

  @override
  String get errSeasonCycle => 'أعاد المصدر علاقة دائرية بين المواسم والحلقات';

  @override
  String get errInvalidPagingShort => 'تقسيم الصفحات غير صالح';

  @override
  String get errTitleRequired => 'يرجى إدخال عنوان';

  @override
  String get errScanRunning => 'الفحص جارٍ بالفعل.';

  @override
  String get errFileSourceMissing => 'مصدر الملفات غير موجود';

  @override
  String get errFileSourceDisabled => 'مصدر الملفات معطّل';

  @override
  String get errSourceScanDisabled => 'الفحص غير مفعّل لهذا المصدر';

  @override
  String get errScanTooLarge => 'نطاق الفحص كبير جدًا. قلّصه';

  @override
  String get errScanBindingChanged =>
      'تغيّر الاتصال أو مصدر الملفات. أعد الفحص.';

  @override
  String get errSourceIdentityMismatch => 'هوية المصدر غير مطابقة';

  @override
  String get errSourceCursorStuck => 'لم يتقدّم مؤشر صفحات المصدر';

  @override
  String get errScanIncomplete =>
      'لم يكتمل الفحص. تحقق من المصدر وحاول مرة أخرى';

  @override
  String get aiToolContextGet => 'قراءة الصفحة الحالية';

  @override
  String get aiToolSourceList => 'عرض مصادر الوسائط';

  @override
  String get aiToolSourceBrowse => 'تصفّح المجلد';

  @override
  String get aiToolLibraryQuery => 'الاستعلام في المكتبة';

  @override
  String get aiToolMediaGet => 'عرض تفاصيل الوسائط';

  @override
  String get aiToolNfoRead => 'قراءة بيانات NFO الوصفية';

  @override
  String get aiToolSearchMedia => 'البحث في الوسائط';

  @override
  String get aiToolProgressQuery => 'عرض تقدّم المشاهدة';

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
      'الاستعلام عن إمكانات معالجة الوسائط';

  @override
  String get aiToolMediaProbe => 'تحليل الوسائط';

  @override
  String get aiToolMediaTranscode => 'تحويل الترميز / قص مقطع';

  @override
  String get aiToolMediaExtractAudio => 'استخراج الصوت';

  @override
  String get aiToolMediaSnapshot => 'لقطة';

  @override
  String get aiToolMediaSaveToSource => 'الحفظ في المصدر';

  @override
  String get aiToolTaskGet => 'الاستعلام عن مهمة المعالجة';

  @override
  String get aiToolTaskList => 'عرض مهام المعالجة';

  @override
  String get aiToolTaskCancel => 'إلغاء مهمة المعالجة';

  @override
  String get aiToolTaskRetry => 'إعادة محاولة مهمة المعالجة';

  @override
  String get aiToolSpeechRecognitionStatus =>
      'الاستعلام عن حالة التعرّف على الكلام';

  @override
  String get aiToolSubtitleGenerate => 'إنشاء الترجمة النصية من الصوت';

  @override
  String get aiToolTranscriptGenerate => 'تفريغ الصوت إلى نص';

  @override
  String get aiToolSubtitleTaskGet => 'الاستعلام عن مهمة الترجمة النصية';

  @override
  String get aiToolSubtitleTaskCancel => 'إلغاء مهمة الترجمة النصية';

  @override
  String get aiToolSubtitleSave => 'حفظ الترجمة النصية';

  @override
  String get aiToolPluginStatus => 'عرض حالة الإضافة';

  @override
  String get aiToolMcpTavilyWebSearch => 'البحث في الويب';

  @override
  String get aiToolWebFetch => 'قراءة صفحة ويب';

  @override
  String get aiArgQuery => 'كلمات البحث';

  @override
  String get aiArgUrl => 'URL';

  @override
  String get aiArgRange => 'النطاق';

  @override
  String get aiArgEnd => 'النهاية';

  @override
  String get aiArgWholeMedia => 'الوسائط كاملة';

  @override
  String get aiArgTime => 'الوقت';

  @override
  String get aiArgPosition => 'الموضع';

  @override
  String get aiArgPreset => 'الإعداد المسبق';

  @override
  String get aiArgLanguage => 'اللغة';

  @override
  String get aiArgFormat => 'التنسيق';

  @override
  String get aiArgSpeed => 'السرعة';

  @override
  String get aiArgVolume => 'مستوى الصوت';

  @override
  String get aiArgSwitch => 'المفتاح';

  @override
  String get aiArgOff => 'متوقف';

  @override
  String get aiArgWait => 'الانتظار';

  @override
  String get aiToolInput => 'الإدخال';

  @override
  String get aiToolOutput => 'الإخراج';

  @override
  String get aiActivityThinking => 'جارٍ التفكير';

  @override
  String get aiActivityAnswering => 'جارٍ الرد';

  @override
  String get aiActivityRunningDefault => 'قيد التنفيذ';

  @override
  String get aiReasoningStreaming => 'جارٍ التفكير…';

  @override
  String get aiReasoningDone => 'اكتمل التفكير';

  @override
  String get aiReasoningUnderSecond => 'استغرق التفكير أقل من ثانية';

  @override
  String get aiStillRunning => 'لا تزال المهمة قيد التنفيذ في الخلفية.';

  @override
  String get aiStatusQueued => 'في قائمة الانتظار';

  @override
  String get aiStatusPreparing => 'قيد التحضير';

  @override
  String get aiStatusRunning => 'قيد المعالجة';

  @override
  String get aiStatusCancelling => 'جارٍ الإلغاء';

  @override
  String get aiStatusSucceeded => 'اكتملت';

  @override
  String get aiStatusFailed => 'فشلت';

  @override
  String get aiStatusCancelled => 'أُلغيت';

  @override
  String get aiStatusInterrupted => 'انقطعت';

  @override
  String get aiStageExtracting => 'استخراج الصوت';

  @override
  String get aiStageUploading => 'الرفع';

  @override
  String get aiStageQueued => 'في قائمة الانتظار';

  @override
  String get aiStageTranscribing => 'تفريغ الكلام';

  @override
  String get aiStageFormatting => 'تنسيق الترجمة النصية';

  @override
  String aiArgWaitValue(String seconds) {
    return 'انتظار ≤${seconds}s';
  }

  @override
  String aiStepPreparing(String name) {
    return 'جارٍ تحضير $name…';
  }

  @override
  String aiStepRunning(String name) {
    return 'جارٍ تنفيذ $name…';
  }

  @override
  String aiStepWaiting(String name) {
    return 'هل تسمح بتنفيذ $name؟';
  }

  @override
  String aiStepFailed(String name) {
    return 'فشل $name';
  }

  @override
  String aiStepCancelled(String name) {
    return 'تم إلغاء $name';
  }

  @override
  String aiShowAll(int count) {
    return 'عرض الكل (عدد الأحرف: $count)';
  }

  @override
  String aiActivityPreparingTool(String name) {
    return 'جارٍ التحضير: $name';
  }

  @override
  String aiActivityTool(String name) {
    return 'قيد التنفيذ: $name';
  }

  @override
  String aiActivityConfirm(String name) {
    return 'بانتظار تأكيدك: $name';
  }

  @override
  String aiStepNumber(int step) {
    return 'الخطوة $step';
  }

  @override
  String aiReasoningSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'استغرق التفكير $seconds ثانية',
      few: 'استغرق التفكير $seconds ثوانٍ',
      two: 'استغرق التفكير ثانيتين',
      one: 'استغرق التفكير ثانية واحدة',
    );
    return '$_temp0';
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
  String get cloudJianguoyun => 'Jianguoyun';

  @override
  String get cloud123 => '123 Cloud Drive';

  @override
  String get cloudJianguoyunHelp =>
      'استخدم حسابك وكلمة مرور لتطبيقات الجهات الخارجية. يمكن تغيير مجلد WebDAV الافتراضي.';

  @override
  String get cloud123Help =>
      'تأكد أولًا من أن حساب 123 يتضمن صلاحية WebDAV. أدخل عنوان URL وبيانات الاعتماد كما تظهر في لوحة التحكم الرسمية. يعتمد توفر الخدمة على خطتك.';

  @override
  String get cloudPreset => 'إعداد WebDAV مسبق';

  @override
  String get cloudCustom => 'WebDAV مخصّص';

  @override
  String get catSummaryCloudDrive =>
      'تصفّح الملفات وتشغيلها من خدمة التخزين السحابي.';

  @override
  String get cloudSignIn => 'تسجيل الدخول عبر المتصفح';

  @override
  String get cloudSignInHelp =>
      'وصول للقراءة فقط. اختر المجلد الجذر أدناه. لقطع اتصال OneDrive بالكامل، أزل هذا التطبيق أيضًا من أذونات حساب Microsoft.';

  @override
  String get cloudNotConfigured =>
      'تسجيل الدخول إلى خدمات التخزين السحابي غير متاح في هذا الإصدار. يجب على الناشر إعداد تطبيق OAuth.';

  @override
  String get cloudSignInFailed =>
      'تعذّر تسجيل الدخول إلى خدمة التخزين السحابي. حاول مرة أخرى.';

  @override
  String get cloudUnsupportedOnTv =>
      'لا يمكن تسجيل الدخول إلى خدمة التخزين السحابي هذه على هذا التلفزيون. استخدمها على هاتفك أو حاسوبك، أو أضف ملفاتك هنا عبر WebDAV أو SMB.';

  @override
  String get cloudNoBrowser =>
      'لا يوجد متصفح على هذا الجهاز لتسجيل الدخول إلى التخزين السحابي. ثبّت متصفحًا وحاول مرة أخرى، أو أضف ملفاتك عبر WebDAV أو SMB.';

  @override
  String cloudDeviceCodeHint(String url) {
    return 'امسح رمز QR بهاتفك أو افتح $url، ثم أدخل هذا الرمز وسجّل الدخول.';
  }

  @override
  String get cloudCallbackInvalid => 'تعذّر التحقق من استجابة التفويض.';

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
  String get cloudRoot => 'المجلد الجذر المحدد';

  @override
  String get cloudRootHelp =>
      'افتح مجلدًا لتحديده كمجلد جذر. لن يتم تصفّح أو فحص سوى الملفات الموجودة داخله.';

  @override
  String get cloudReauthorize =>
      'انتهت صلاحية التفويض أو أُلغي. سجّل الدخول مرة أخرى.';

  @override
  String get cloudPersonalOnly => 'لا تُدعم سوى حسابات OneDrive الشخصية.';

  @override
  String get cloudDisconnect => 'قطع اتصال الحساب';

  @override
  String get cloudDisconnectHelp =>
      'يزيل هذا المصدر وسجلاته في المكتبة وتسجيل الدخول المحفوظ على هذا الجهاز. يتوقف التشغيل الجاري منه، وتبقى ملفاتك في التخزين السحابي كما هي. لإلغاء الإذن الممنوح على المنصة، أزل هذا التطبيق أيضًا من أذونات حساب Microsoft أو Dropbox.';

  @override
  String get plSwitchToLandscape => 'التبديل إلى الوضع الأفقي';

  @override
  String get plSwitchToPortrait => 'التبديل إلى الوضع العمودي';

  @override
  String get followSystemOrientation => 'اتباع اتجاه النظام';

  @override
  String get aiUsePlatform => 'استخدام خدمة المنصة الافتراضية';

  @override
  String get aiUsePlatformHint => 'لا يلزم إدخال عنوان API أو نموذج أو مفتاح.';

  @override
  String get aiPlatformService => 'خدمة المنصة';

  @override
  String get aiPlatformPrivacy =>
      'تُرسل المحادثات وسياق الأدوات إلى سحابة OpenPlayX. لا يلزم مفتاح API. تسري حصص المنصة وحدود معدل الطلبات.';

  @override
  String get aiCustomService => 'استخدام خدمة الذكاء الاصطناعي الخاصة بك';

  @override
  String get aiCustomServiceHint =>
      'تُرسل المحادثات وسياق الأدوات مباشرةً إلى عنوان API الذي أعددته. يتولى مزوّدك احتساب رسوم الاستخدام أو تقييده (وعند استخدام localhost تُستخدم الموارد المحلية فقط). يبقى مفتاح API على هذا الجهاز.';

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
  String get voiceSettings => 'تحويل الصوت إلى نص';

  @override
  String get voiceSettingsHint =>
      'يُرفع الصوت بعد انتهاء التسجيل. اضغط على «إيقاف» لتعديل النص، أو «إرسال» لتحويل الصوت إلى نص وإرساله.';

  @override
  String get voiceSettingsError =>
      'تحقق من عنوان خدمة تحويل الصوت والنموذج ومفتاح API في الإعدادات. يجب حفظ المفتاح في التخزين المحلي الآمن.';

  @override
  String get voiceStart => 'بدء الإدخال الصوتي';

  @override
  String get voiceStop => 'إيقاف وتحويل إلى نص';

  @override
  String get voiceSend => 'تحويل إلى نص وإرسال';

  @override
  String get voiceRecording =>
      'جارٍ التسجيل… انقر على «إيقاف» للتحويل إلى نص، أو «إلغاء» لتجاهل التسجيل.';

  @override
  String get voiceTranscribing => 'جارٍ التحويل إلى نص…';

  @override
  String get voicePreparing => 'جارٍ تجهيز الميكروفون…';

  @override
  String get voiceUnsupported =>
      'تسجيل الصوت غير مدعوم على هذه المنصة أو هذا الجهاز.';

  @override
  String get voiceRecorderMissing =>
      'يتطلب الإدخال الصوتي الأمر parecord. ثبّت الحزمة pulseaudio-utils وحاول مرة أخرى.';

  @override
  String get voicePermission =>
      'رُفض إذن الميكروفون. اسمح بالوصول إليه في إعدادات النظام، ثم حاول مرة أخرى.';

  @override
  String get voiceEmpty => 'لم يتم التعرّف على أي كلام. حاول مرة أخرى.';

  @override
  String get voiceTooLarge => 'التسجيل كبير جدًا. سجّل رسالة أقصر.';

  @override
  String get voiceRecordingError =>
      'تعذّر تسجيل الصوت. تحقق من الميكروفون وحاول مرة أخرى.';

  @override
  String get voiceTranscriptionError =>
      'فشل تحويل الصوت إلى نص. تحقق من الشبكة وإعدادات تحويل الصوت إلى نص، ثم حاول مرة أخرى.';

  @override
  String get sourceCategoryMediaServer => 'خوادم الوسائط';

  @override
  String get sourceCategoryCloud => 'التخزين السحابي';

  @override
  String get sourceCategoryLocal => 'التخزين المحلي';

  @override
  String get sourcePickerHelp =>
      'اختر مصدرًا ومجلد وسائط. ينشئ الفحص فهرسًا فقط دون تنزيل الملفات، وتظهر الفيديوهات في الرئيسية فور العثور عليها.';

  @override
  String get sourceChooseMediaFolder => 'اختيار مجلد الوسائط';

  @override
  String get sourceAddFolderToLibrary => 'إضافة المجلد إلى المكتبة';

  @override
  String get sourceConnect => 'اتصال';

  @override
  String get homeAddSourceHelp => 'أضف مصدر وسائط وستظهر فيديوهاتك هنا.';

  @override
  String get addVideo => 'إضافة فيديوهات';

  @override
  String get addAndShowHome => 'إضافة وعرض في الرئيسية';

  @override
  String get homeScanScope => 'مجلد فيديو أو مكتبة';

  @override
  String get homeScanScopeHelp =>
      'تظهر في الرئيسية الفيديوهات الموجودة هنا وفي المجلدات الفرعية. إذا طُلب منك ذلك، فاختر مشاركة أو حاوية تخزين أو مكتبة في الخطوة التالية.';

  @override
  String get homeSavedConnections => 'الاتصالات المحفوظة';

  @override
  String get homeBindingFailed =>
      'تم حفظ الاتصال، لكن لم تتم إضافة الفيديوهات إلى الرئيسية. أعد المحاولة هنا أو اختر الاتصال المحفوظ من «إضافة فيديوهات».';

  @override
  String homeFindingVideos(int count) {
    return 'جارٍ البحث عن الفيديوهات · عُثر على $count';
  }

  @override
  String get homeScanInterrupted =>
      'انقطع الفحص. الفيديوهات التي عُثر عليها متاحة.';

  @override
  String get homeNoVideos => 'لم يُعثر على فيديوهات في هذا النطاق.';

  @override
  String get homeAdjustScope => 'اختيار مجلد آخر';

  @override
  String get remotePlatformTitle => 'إعداد المنصة الافتراضي';

  @override
  String get remotePlatformHint =>
      'سجّل الدخول لتحميل عُقد Relay الخاصة بالمنصة والخدمات الممنوحة لهذا الجهاز.';

  @override
  String get remotePlatformLogin => 'تسجيل الدخول';

  @override
  String get remotePlatformGoogle => 'المتابعة باستخدام Google';

  @override
  String get remotePlatformApple => 'المتابعة باستخدام Apple';

  @override
  String get remotePlatformSocialEmailRequired =>
      'اسمح بالوصول إلى البريد الإلكتروني وحاول مرة أخرى. عند استخدام Apple، يمكنك مشاركة بريدك أو إخفاؤه.';

  @override
  String get remotePlatformSocialFailed =>
      'لم يكتمل تسجيل الدخول. حاول مرة أخرى.';

  @override
  String get remotePlatformSocialUnavailable =>
      'طريقة تسجيل الدخول هذه غير متاحة بعد.';

  @override
  String get remotePlatformLogout => 'تسجيل الخروج';

  @override
  String get remotePlatformRestore => 'استخدام إعداد المنصة الافتراضي';

  @override
  String get remotePlatformActive => 'يتم استخدام إعدادات المنصة';

  @override
  String get remoteCustomActive => 'يتم استخدام إعدادات مخصّصة';

  @override
  String get remotePlatformEmail => 'البريد الإلكتروني للحساب';

  @override
  String get remotePlatformAutomatic => 'يختارها Connector تلقائيًا';

  @override
  String get remotePlatformNode => 'عقدة Relay';

  @override
  String get remotePlatformEmpty =>
      'لا توجد عُقد Relay جاهزة. حدّث بعد أن يفعّل المسؤول إحداها.';

  @override
  String get remotePlatformNoServices =>
      'لا يملك هذا الجهاز إذن الوصول إلى أي خدمة بعد.';

  @override
  String get remotePlatformExpired =>
      'حدّث للحصول على أحدث إعدادات المنصة. لا تزال الإعدادات السابقة قيد الاستخدام.';

  @override
  String remotePlatformRequestFailed(String code) {
    return 'فشل طلب المنصة: $code';
  }

  @override
  String get remotePlatformNodeUnavailable =>
      'بانتظار أن يُبلغ Connector عن عقدة Relay التي يستخدمها';

  @override
  String get remoteNodeTest => 'اختبار العُقد';

  @override
  String get remoteNodeTestHint =>
      'يختبر اتصال هذا الجهاز بعُقد Relay عبر TCP/TLS. تحقق من خدمات المنزل على حدة. يستخدم التطبيق العقدة التي يختارها Connector.';

  @override
  String get remoteNodeUnreachable => 'تعذّر الوصول';

  @override
  String remoteNodeLatency(int ms) {
    return '$ms مللي ثانية';
  }

  @override
  String get remotePlatformNotLoaded =>
      'تعذّر تحميل إعدادات المنصة. حدّث للمحاولة مرة أخرى.';

  @override
  String get remotePlatformRegister => 'إنشاء حساب على المنصة';

  @override
  String get remotePlatformRegisterHint =>
      'أدخل بريدك الإلكتروني. سنرسل إليك رمزًا من 6 أرقام لإكمال التسجيل.';

  @override
  String get remotePlatformSendRegistration => 'إرسال رمز التحقق';

  @override
  String get remotePlatformRegistrationSent =>
      'إذا كان هذا البريد الإلكتروني صالحًا للتسجيل، فقد أُرسل إليه رمز تحقق. راجع صندوق الوارد ومجلد البريد غير المرغوب فيه.';

  @override
  String remotePlatformCodeSentTo(String email) {
    return 'أدخل الرمز المكوّن من 6 أرقام المُرسل إلى $email وعيّن كلمة مرور. تنتهي صلاحية الرمز خلال 30 دقيقة.';
  }

  @override
  String get remotePlatformCode => 'رمز التحقق';

  @override
  String get remotePlatformNewPassword => 'كلمة المرور (12 حرفًا على الأقل)';

  @override
  String get remotePlatformConfirmPassword => 'تأكيد كلمة المرور';

  @override
  String get remotePlatformCompleteRegistration => 'إنشاء حساب';

  @override
  String get remotePlatformResendCode => 'إعادة إرسال الرمز';

  @override
  String remotePlatformResendCodeIn(int seconds) {
    return 'إعادة الإرسال بعد $seconds ث';
  }

  @override
  String get remotePlatformChangeEmail => 'تغيير البريد الإلكتروني';

  @override
  String get remotePlatformInvalidCode => 'رمز التحقق غير صحيح.';

  @override
  String get remotePlatformCodeExpired =>
      'انتهت صلاحية هذا الرمز أو تجاوزت عدد المحاولات الخاطئة. أرسل رمزًا جديدًا.';

  @override
  String get remotePlatformPasswordTooShort =>
      'يجب ألا تقل كلمة المرور عن 12 حرفًا.';

  @override
  String get remotePlatformPasswordMismatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get remotePlatformRegistered =>
      'تم إنشاء الحساب. سجّل الدخول بكلمة المرور الجديدة.';

  @override
  String get remotePlatformInvalidEmail => 'أدخل عنوان بريد إلكتروني صحيح.';

  @override
  String get remotePlatformRegistrationFailed =>
      'تعذّر إكمال التسجيل. حاول مرة أخرى.';

  @override
  String get remoteTabCloud => 'السحابة';

  @override
  String get remoteTabLocal => 'استيراد محلي';

  @override
  String get remoteModeActive => 'قيد الاستخدام';

  @override
  String get remoteModeInactive => 'غير مستخدم';

  @override
  String get remoteCloudInactiveHint =>
      'يستخدم الوصول عن بُعد الإعدادات المستوردة محليًا. فعّل الإعدادات السحابية للتبديل إليها.';

  @override
  String get remoteLocalInactiveHint =>
      'يستخدم الوصول عن بُعد الإعدادات السحابية. فعّل الإعدادات المستوردة محليًا للتبديل إليها.';

  @override
  String get remoteLocalEmptyHint =>
      'استورد الإعدادات من Relay لاستخدامها في الوصول عن بُعد فورًا.';

  @override
  String get remoteEnableCloud => 'تفعيل الإعدادات السحابية';

  @override
  String get remoteEnableLocal => 'تفعيل الإعدادات المستوردة محليًا';

  @override
  String get remoteEnableCloudConfirmTitle =>
      'هل تريد التبديل إلى الإعدادات السحابية؟';

  @override
  String get remoteEnableCloudConfirmMessage =>
      'تبقى الإعدادات المحلية على هذا الجهاز. يمكنك التبديل إليها مجددًا في أي وقت.';

  @override
  String get remoteEnableLocalConfirmTitle =>
      'هل تريد التبديل إلى الإعدادات المستوردة محليًا؟';

  @override
  String get remoteEnableLocalConfirmMessage =>
      'يبقى حسابك السحابي مسجّل الدخول. يمكنك التبديل مجددًا في أي وقت.';

  @override
  String get remoteImportReplaceCloudTitle => 'هل تريد الاستيراد والتبديل؟';

  @override
  String get remoteImportReplaceCloudMessage =>
      'ينتقل الوصول عن بُعد فورًا إلى الإعدادات المستوردة. يمكنك التبديل مجددًا من تبويب «السحابة».';

  @override
  String get remoteClearActiveMessage =>
      'يزيل الإعدادات المستوردة محليًا وبيانات اعتمادها من هذا الجهاز. سينتقل الوصول عن بُعد إلى الإعدادات السحابية.';

  @override
  String get remoteSwitched => 'تم التبديل.';

  @override
  String get remoteSwitch => 'تبديل';

  @override
  String get tmdbCloudHint =>
      'يبحث OpenPlayX في TMDB نيابةً عنك دون مفتاح API. لا تُرسل سوى العناوين والسنوات والمعرّفات واللغة.';

  @override
  String get tmdbLocalHint =>
      'اتصل مباشرةً بـ TMDB باستخدام مفتاح API الخاص بك. يبقى المفتاح على هذا الجهاز.';

  @override
  String get voiceCloudHint =>
      'يُرسل الصوت عبر OpenPlayX إلى OpenAI لتحويله إلى نص. لا حاجة إلى مفتاح API.';

  @override
  String get voiceConnectionOk =>
      'تم الاتصال. قبلت خدمة تحويل الصوت إلى نص الصوت التجريبي.';

  @override
  String get voiceConnectionTimeout =>
      'انتهت مهلة اختبار الاتصال. تحقق من عنوان الخدمة والشبكة، ثم حاول مرة أخرى.';

  @override
  String get voiceConnectionTestHint =>
      'يرسل ثانية واحدة من الصمت. لا يستخدم الميكروفون ولا يحفظ التغييرات.';

  @override
  String get llmModelSettings => 'نموذج المحادثة (LLM)';

  @override
  String get whisperModelSettings => 'نموذج Whisper';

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
      'تم اكتشافه تلقائيًا. سجّل الدخول لاختيار مجلد.';

  @override
  String get connectorSourceLogin => 'تسجيل الدخول والاتصال';

  @override
  String get connectorSourceSetup => 'الاتصال بالخدمة';

  @override
  String get connectorSourceManaged =>
      'يدير Connector إعدادات الخدمة. تبقى بيانات تسجيل الدخول والمجلدات على هذا الجهاز.';

  @override
  String get connectorSourceHide => 'إخفاء على هذا الجهاز';

  @override
  String get connectorSourceHideHelp =>
      'يخفي ذلك المصدر من هذه القائمة فقط. تُحفظ بيانات تسجيل الدخول والمجلدات، ويظل المحتوى الموجود في الرئيسية متاحًا. لإيقاف استخدامه، عطّل الاتصال.';

  @override
  String get connectorSourcesHidden => 'مصادر مخفية';

  @override
  String get connectorSourceRestore => 'استعادة';

  @override
  String get connectorSourceNoneHidden => 'لا توجد مصادر مخفية';

  @override
  String get connectorSourceDisabled => 'الخدمة معطّلة';

  @override
  String get connectorSourceRemoved => 'تمت إزالة الخدمة';

  @override
  String get connectorSourceSync => 'مزامنة المصادر';

  @override
  String get connectorSourceSyncFailed =>
      'تعذّرت المزامنة. تم الاحتفاظ بآخر قائمة مصادر ناجحة.';

  @override
  String get connectorSourceConnectionSettings => 'إعدادات الاتصال';

  @override
  String get connectorSourceLoginHelp =>
      'استخدم حساب خادم الوسائط. اترك الحقلين فارغين للدخول كضيف إذا كانت الخدمة تدعم ذلك.';

  @override
  String get connectorSourceRemoteOnlyHelp =>
      'يتم الوصول إلى هذه الخدمة عبر الاتصال عن بُعد، ولا تنتقل إلى الشبكة المحلية.';

  @override
  String get connectorSourcePending => 'لم يتم الاتصال بعد';

  @override
  String get connectorSourceLan => 'اتصال بالشبكة المحلية';

  @override
  String get connectorSourceRemote => 'اتصال عن بُعد';

  @override
  String get connectorSourceLoginDiscover => 'سجّل الدخول لاكتشاف المصادر';

  @override
  String get connectorSourceDetails => 'تفاصيل الخدمة';

  @override
  String get connectorSourceAccount => 'يلزم التحقق من الحساب';

  @override
  String get connectorSourceProtocolChanged =>
      'تغيّر نوع الخدمة. أعِدّ الاتصال من جديد.';

  @override
  String get connectorSourceNotReady => 'لم يُبلغ Connector عن مسار اتصال بعد.';

  @override
  String get connectorSourceClearLocal => 'مسح إعدادات الجهاز';

  @override
  String get connectorSourceClearLocalHelp =>
      'يمسح بيانات تسجيل الدخول والمجلدات على هذا الجهاز ويخفي المصدر. يستمر Connector في مشاركة الخدمة. استعد المصدر لإعداده من جديد.';

  @override
  String get asrPlatform => 'التعرّف السحابي المدمج';

  @override
  String get asrPlatformHint => 'لا يلزم أي إعداد. يُرفع الصوت إلى السحابة.';

  @override
  String get asrLocal => 'نموذج على الجهاز';

  @override
  String get asrLocalHint => 'نزّل نموذجًا أولًا. يبقى الصوت على هذا الجهاز.';

  @override
  String get asrCustom => 'واجهة API مخصّصة';

  @override
  String get asrCustomHint =>
      'اربط خدمة التعرّف على الكلام الخاصة بك عبر واجهة API متوافقة مع OpenAI.';

  @override
  String get asrProtocol => 'بروتوكول API';

  @override
  String get asrGenerateWhole => 'إنشاء ترجمة نصية كاملة';

  @override
  String asrChunkProgress(String done, String total) {
    return 'المقاطع المكتملة: $done من $total. أعد المحاولة للمتابعة.';
  }

  @override
  String get asrBusyRetry =>
      'الخدمة مشغولة. أعد المحاولة للمتابعة من حيث توقفت.';

  @override
  String get asrPlatformUnavailable =>
      'تم بلوغ حد التعرّف عبر الإنترنت. أعد المحاولة لاحقًا أو استخدم خدمة أخرى.';

  @override
  String get plPictureInPicture => 'صورة داخل صورة';

  @override
  String get plExitPictureInPicture => 'إنهاء صورة داخل صورة';

  @override
  String get plPictureInPictureFailed =>
      'تعذّر بدء وضع صورة داخل صورة. حاول مرة أخرى.';

  @override
  String get alignTitle => 'محاذاة الترجمة النصية';

  @override
  String get alignAuto => 'محاذاة بالمرجع';

  @override
  String get alignManual => 'إزاحة يدوية';

  @override
  String get alignHistory => 'سجل المحاذاة';

  @override
  String get alignIntro =>
      'اختر ملف SRT متوافقًا بالفعل مع هذا الفيديو وبلغة الحوار نفسها. تتم المحاذاة على هذا الجهاز.';

  @override
  String get alignSource => 'الترجمة النصية الحالية';

  @override
  String get alignReference => 'اختيار ملف SRT مرجعي';

  @override
  String get alignStart => 'بدء المحاذاة';

  @override
  String get alignReading => 'جارٍ قراءة ملفات الترجمة النصية…';

  @override
  String get alignMatching => 'جارٍ مطابقة الحوار والتحقق من التوقيت…';

  @override
  String get alignResult => 'المحاذاة جاهزة للمعاينة';

  @override
  String get alignReview => 'تحتاج المحاذاة إلى مراجعة';

  @override
  String get alignReviewHelp =>
      'لم تتغير الترجمة النصية. تحقق من نسخة الملف المرجعي ولغته، أو اضبط التأخير يدويًا.';

  @override
  String get alignApply => 'استخدام النسخة بعد المحاذاة';

  @override
  String get alignPreview => 'معاينة في المشغّل';

  @override
  String get alignOriginal => 'العودة إلى الترجمة الأصلية';

  @override
  String get alignApplied => 'تم تطبيق الترجمة النصية بعد المحاذاة';

  @override
  String get alignPreviewing => 'جارٍ معاينة الترجمة النصية بعد المحاذاة';

  @override
  String get alignRetained => 'يمكنك العودة إلى الترجمة النصية الأصلية.';

  @override
  String get alignCoverage => 'الحوار المتطابق';

  @override
  String get alignError => 'خطأ نقاط التحقق المستقلة P95';

  @override
  String get alignScale => 'مقياس الخط الزمني';

  @override
  String get alignOffset => 'إزاحة الخط الزمني';

  @override
  String get alignInvalid => 'أسطر ترجمة غير صالحة بعد المحاذاة';

  @override
  String get alignEvidence =>
      'تقيس المؤشرات مدى التوافق مع المرجع، لا احتمال الصحة. لا يُدعم سوى التصحيح الثابت والخطي.';

  @override
  String get alignChooseFiles =>
      'اختر أولًا ملف ترجمة SRT محليًا وملف SRT مرجعيًا مختلفًا.';

  @override
  String get alignInsufficient =>
      'عدد الأسطر المتطابقة قليل جدًا. جرّب ملفًا مرجعيًا باللغة والنسخة نفسيهما.';

  @override
  String get alignReadFailed =>
      'تعذّرت قراءة ملفات الترجمة هذه أو معالجتها. استخدم ملفات SRT صالحة بترميز UTF-8، بحد أقصى 4 MB و12,000 سطر ترجمة.';

  @override
  String get alignApplyFailed =>
      'تعذّر تبديل الترجمة النصية. تحقق من المسار المحدّد وأعد المحاولة.';

  @override
  String get alignSourceChanged =>
      'تغيّرت الترجمة النصية المحدّدة. استعدها أو أعد المحاذاة.';

  @override
  String get alignDelayHelp =>
      'تعرض القيم الموجبة الترجمة النصية لاحقًا، وتعرضها القيم السالبة مبكرًا. لا يتغير الملف.';

  @override
  String get alignHistoryEmpty => 'لم تُطبَّق أي محاذاة في جلسة التشغيل هذه.';

  @override
  String get alignHistorySession =>
      'يقتصر السجل على جلسة التشغيل هذه. تُحفظ النسخ المنشأة في مساحة تخزين التطبيق.';

  @override
  String get alignCollapse => 'طيّ ومتابعة المشاهدة';

  @override
  String get alignPreviewAnchor => 'الانتقال إلى موضع للتحقق من التوقيت';

  @override
  String get alignReset => 'إعادة ضبط التأخير';

  @override
  String get alignReferenceSaved => 'استخدام ترجمة محفوظة منشأة من الصوت';

  @override
  String get alignTvNoReference =>
      'لا توجد ترجمة مرجعية بعد. نزّل أولًا ملف SRT مطابقًا من «الترجمات عبر الإنترنت»، أو استخدم الإزاحة اليدوية.';

  @override
  String get alignNoSource =>
      'اختر ترجمة SRT خارجية أو محفوظة لمحاذاتها. لا تُدعم هنا الترجمات المضمّنة أو المعتمدة على الصور.';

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
  String get tvViewDetails => 'عرض التفاصيل';

  @override
  String get tvSeekHint =>
      'يسار / يمين للمعاينة · تأكيد للانتقال · رجوع للإلغاء';

  @override
  String get tvPreciseHint => 'أعلى للتحديد الدقيق';

  @override
  String get syncTitle => 'المساحة المشتركة';

  @override
  String get syncDescription =>
      'شارك التفضيلات وهويات الموارد وسجل المشاهدة. تبقى بيانات الاعتماد والأذونات على الجهاز.';

  @override
  String get syncEnable => 'تفعيل مزامنة المساحة';

  @override
  String get syncDisable => 'إيقاف المزامنة مؤقتًا';

  @override
  String get syncNow => 'المزامنة الآن';

  @override
  String get syncEnabled => 'مزامنة المساحة مفعّلة';

  @override
  String get syncDisabled => 'مزامنة المساحة غير مفعّلة';

  @override
  String get syncCoverageTitle => 'ما الذي تتم مزامنته';

  @override
  String get syncCoverageEntry => 'ما الذي تتم مزامنته';

  @override
  String get syncCoverageEntryHint =>
      'اطّلع حسب نوع المصدر على ما إذا كانت الاتصالات وكلمات المرور وفهارس الوسائط وسجل المشاهدة تتم مزامنتها.';

  @override
  String get syncCoverageIntro =>
      'بعد بدء المزامنة، تتعامل المساحة مع مصادر الوسائط على هذا الجهاز كما هو موضح أدناه. تحصل الأجهزة التي تنضم إلى المساحة على هذه المصادر تلقائيًا.';

  @override
  String get syncCoverageSource => 'المصدر';

  @override
  String get syncCoverageConnection => 'الاتصال';

  @override
  String get syncCoverageSecret => 'كلمة المرور';

  @override
  String get syncCoverageLibrary => 'الوسائط والسجل';

  @override
  String get syncCoverageNetwork => 'SMB، WebDAV، FTP، SFTP، S3';

  @override
  String get syncCoverageMediaServers => 'Jellyfin، Emby، Plex';

  @override
  String get syncCoverageCloudDrives => 'OneDrive، Dropbox، Google Drive';

  @override
  String get syncCoverageLocal => 'المجلدات المحلية، DLNA';

  @override
  String get syncCoverageAuto => 'تلقائي';

  @override
  String get syncCoverageEncrypted => 'مزامنة مشفّرة';

  @override
  String get syncCoverageSynced => 'تتم مزامنته';

  @override
  String get syncCoverageAccountFolder => 'الحساب والمجلد';

  @override
  String get syncCoverageSignInEach => 'تسجيل الدخول على كل جهاز';

  @override
  String get syncCoverageStaysLocal => 'هذا الجهاز';

  @override
  String get syncCoverageNotSynced => 'لا تتم مزامنته';

  @override
  String get syncCoverageNoteSecrets =>
      'تتم مزامنة كلمات المرور ورموز خوادم الوسائط مشفّرةً بمفتاح المساحة، ولا يراها الخادم أبدًا. تتغير رموز تسجيل الدخول إلى التخزين السحابي دوريًا، لذلك يسجّل كل جهاز الدخول إلى الحساب نفسه بنفسه.';

  @override
  String get syncCoverageNoteWebdav =>
      'يشمل WebDAV خدمتي Jianguoyun و123 Cloud Drive.';

  @override
  String get syncCoverageNoteHistory =>
      'لا يُستورد سجل المشاهدة المحلي الموجود تلقائيًا.';

  @override
  String get syncCoverageNoteJoin =>
      'عند الانضمام إلى مساحة موجودة، تبقى المصادر الحالية لهذا الجهاز خارجها، وتعود إذا غادرت المساحة.';

  @override
  String get syncCoverageNoteDelete =>
      'يؤدي حذف اتصال متزامن على أحد الأجهزة إلى إزالته من ذلك الجهاز فقط.';

  @override
  String get syncCoverageAccept => 'موافقة ومتابعة';

  @override
  String syncCatalogProgress(int done, int total) {
    return 'جارٍ رفع فهرس الوسائط: $done / $total';
  }

  @override
  String syncFailure(String code) {
    return 'تعذّر إكمال المزامنة ($code). تم الاحتفاظ بالبيانات المخزّنة مؤقتًا.';
  }

  @override
  String get syncMemberPaused =>
      'انتهت صلاحية خطة المساحة أو تغيّرت، لذلك أُوقفت المزامنة لديك مؤقتًا. تواصل مع مسؤول المساحة.';

  @override
  String get syncSources => 'مصادر مشتركة';

  @override
  String get syncResources => 'الموارد وسجل المشاهدة';

  @override
  String get syncHistory => 'سجل المشاهدة';

  @override
  String get syncHistoryNotSynced =>
      'لم تتم مزامنة هذه الوسائط بعد، لذلك لا يتوفر سجل المشاهدة المشترك لها. تحقق من مصدرها وحالة المزامنة في الإعدادات.';

  @override
  String get syncHistoryEmpty => 'لا يوجد سجل مشاهدة بعد.';

  @override
  String get syncRestore => 'الاستعادة إلى هذا الموضع';

  @override
  String get syncRestoreConfirm =>
      'هل تريد حفظ الموضع الحالي في السجل وبدء جلسة جديدة من الموضع المحدّد؟';

  @override
  String get syncConflict => 'غيّر جهاز آخر هذه البيانات';

  @override
  String get syncConflictDescription =>
      'تم الاحتفاظ بتعديلك. راجع أحدث حالة قبل اختيار التغيير الذي تريد الاحتفاظ به.';

  @override
  String get syncKeepMine => 'الاحتفاظ بتغييري';

  @override
  String get syncKeepCloud => 'استخدام الحالة المحفوظة في السحابة';

  @override
  String get syncCandidates => 'مواضع المتابعة المحفوظة دون اتصال';

  @override
  String get syncEmpty => 'لا توجد سجلات مشتركة بعد.';

  @override
  String get syncOnlyEpisode =>
      'اختيار الترجمة النصية: لهذه الحلقة أو هذا العنصر فقط';

  @override
  String get syncWholeSeries => 'اختيار الترجمة النصية: للمسلسل بأكمله';

  @override
  String get syncReplace => 'تأكيد استبدال المحتوى';

  @override
  String get syncReplaceConfirm =>
      'هل تريد تسجيل هوية مورد جديدة لهذا المحتوى؟ سيبقى سجل المشاهدة القديم مع المورد الأصلي.';

  @override
  String get syncLegacyDatabase =>
      'تتطلب هذه المكتبة القديمة ترحيلًا يدويًا. تم الاحتفاظ ببياناتها، فأنشئ نسخة احتياطية منها قبل التحويل.';

  @override
  String get syncPublicTemplate => 'قالب المصدر المشترك وقواعد الفحص';

  @override
  String get syncScanRoots => 'مجلدات الفحص النسبية (واحد في كل سطر)';

  @override
  String get syncScanExclusions => 'الاستثناءات النسبية (واحد في كل سطر)';

  @override
  String get syncMediaOverrides => 'الصور والبيانات الوصفية المشتركة';

  @override
  String get syncHidden => 'إخفاء في هذا الحساب';

  @override
  String get syncTitleOverride => 'العنوان المعروض';

  @override
  String get syncOverviewOverride => 'الوصف';

  @override
  String get syncArtworkKey => 'مسار ملصق TMDB (اختياري)';

  @override
  String get syncDiscardCandidate => 'الاحتفاظ بموضع السحابة وبالسجل';

  @override
  String get syncStateWatched => 'تعيين كمُشاهَد';

  @override
  String get syncStateUnwatched => 'تعيين كغير مُشاهَد';

  @override
  String get syncStateClear => 'مسح التقدّم الحالي';

  @override
  String get syncDevice => 'الجهاز';

  @override
  String get syncEvent => 'الحدث';

  @override
  String get syncCurrent => 'موضع المتابعة الحالي';

  @override
  String get syncRuleSaveFailed =>
      'لم تُحفظ قاعدة الترجمة النصية المشتركة. يبقى اختيار هذا التشغيل محليًا.';

  @override
  String get syncRevoke => 'إلغاء إذن المزامنة';

  @override
  String get syncRevokeConfirm =>
      'هل تريد إلغاء إذن المزامنة لهذا الجهاز؟ تبقى بياناته المخزّنة مؤقتًا على الجهاز. تتم إدارة تسجيل الدخول إلى الحساب والوصول إلى Relay بشكل مستقل.';

  @override
  String get syncReactivate => 'سجّل الدخول مرة أخرى لاستعادة هذا الجهاز';

  @override
  String get syncDevices => 'أجهزة المزامنة';

  @override
  String get syncThisDevice => 'هذا الجهاز';

  @override
  String get syncSpaceTitle => 'مساحة مشتركة';

  @override
  String get syncSpaceDescription => 'شارك الوسائط وسجل المشاهدة بين أجهزتك.';

  @override
  String get syncSpaceCreating => 'جارٍ إنشاء المساحة…';

  @override
  String get syncSpacePreparingDevice =>
      'جارٍ تجهيز هذا الجهاز للمزامنة والوصول عن بُعد…';

  @override
  String get syncSpaceCreate => 'إنشاء مساحة مشتركة';

  @override
  String get syncSpaceJoin => 'الانضمام من جهاز جديد';

  @override
  String get syncSpaceCreateHint =>
      'لا يلزم بريد إلكتروني. يمكنك تعيين كلمة مرور للمساحة. يصبح هذا الجهاز مسؤولًا، وتنتقل مصادره وسجل مشاهدته إلى المساحة الجديدة.';

  @override
  String get syncSpaceJoinHint =>
      'على جهاز موجود في المساحة، امسح رمز QR أو أدخل رمز الإقران للموافقة. تُخفى مصادر هذا الجهاز وسجله مؤقتًا، وتعود إذا غادرت المساحة.';

  @override
  String get syncSpaceRecover => 'استعادة المساحة';

  @override
  String get syncSpaceEmailRegisterAction => 'تسجيل';

  @override
  String get syncSpaceEmailLoginAction => 'تسجيل الدخول';

  @override
  String get syncSpaceRecoverAction => 'استعادة';

  @override
  String get syncSpaceJoinAction => 'انضمام';

  @override
  String get syncSpaceCreateAction => 'إنشاء';

  @override
  String get syncSpaceEmailRegisterHint =>
      'أنشئ حسابًا برمز يُرسل إلى بريدك الإلكتروني، ثم سجّل الدخول.';

  @override
  String get syncSpaceEmailRegister => 'إنشاء حساب بالبريد الإلكتروني';

  @override
  String get syncSpaceEmailLoginHint => 'لمن لديه حساب بريد إلكتروني بالفعل.';

  @override
  String get syncSpaceEmailLogin => 'تسجيل الدخول بالبريد الإلكتروني';

  @override
  String get syncSpaceEmailFooter =>
      'سجّل الدخول بالبريد الإلكتروني. يمكنك تعيين كلمة مرور للمساحة لفتح قفل كلمات مرور الخدمات المحفوظة على الأجهزة الجديدة.';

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
  String get syncSpaceRecoveryKeyFormat =>
      'تنسيق مفتاح الاسترداد غير صحيح. أدخل المفتاح كاملاً بدءًا من OPX1.';

  @override
  String get syncSpaceRecoveryKeyInvalid =>
      'مفتاح الاسترداد غير صالح. تأكد من استخدام أحدث مفتاح لهذه المساحة.';

  @override
  String get syncSpaceRecoveryWarning =>
      'احفظ هذا المفتاح في مكان آمن، فهو يتيح الوصول إلى مساحتك المشتركة. إذا فقدت جميع الأجهزة وهذا المفتاح، فلن يمكن استعادة المساحة.';

  @override
  String get syncSpaceNoKey =>
      'لا يوجد مفتاح استرداد محفوظ على هذا الجهاز. يمكنك إنشاء مفتاح بديل.';

  @override
  String get syncSpaceCopyKey => 'نسخ المفتاح';

  @override
  String get syncSpaceSavedKey => 'حفظتُ المفتاح';

  @override
  String get syncSpaceRotateKey => 'استبدال مفتاح الاسترداد';

  @override
  String get syncSpaceRotateWarning =>
      'سيتوقف مفتاح الاسترداد السابق عن العمل. تبقى الأجهزة المقترنة متصلة. احفظ المفتاح البديل.';

  @override
  String get syncSpaceWaiting =>
      'اطلب من أحد المسؤولين فتح المشاركة والمزامنة ← إضافة جهاز على جهاز موجود، ثم مسح هذا الرمز أو إدخاله.';

  @override
  String get syncSpaceExpires =>
      'صالح لمدة 5 دقائق. لا تُشارك أي بيانات حتى يوافق جهاز موجود.';

  @override
  String syncSpaceSafetyCode(String code) {
    return 'رمز الأمان $code';
  }

  @override
  String get syncSpaceKeyWaiting =>
      'على جهاز يزامن كلمات المرور بالفعل، افتح المشاركة والمزامنة ← إدارة الأجهزة ← إضافة جهاز. امسح رمز QR هذا ضوئيًا ووافق على طلب الإقران.';

  @override
  String get syncSpaceKeyMissing =>
      'لم تتم مزامنة كلمات المرور مع هذا الجهاز بعد';

  @override
  String get syncSpaceKeyMissingDescription =>
      'افتح قفل هذا الجهاز باستخدام كلمة مرور المساحة.';

  @override
  String get syncSpaceGetKey => 'الحصول عليه من جهاز آخر';

  @override
  String get syncSpaceApprove => 'إضافة جهاز';

  @override
  String get syncSpaceVerify =>
      'تحقق من اسم الجهاز ورمز الإقران. تمنح الموافقة هذا الجهاز إمكانية الوصول إلى المكتبة المشتركة وخدمات الوسائط البعيدة.';

  @override
  String get syncSpaceReject => 'رفض';

  @override
  String get syncSpaceCode => 'رمز الإقران';

  @override
  String get syncSpaceScan => 'مسح رمز QR للجهاز الجديد';

  @override
  String get syncSpaceCameraFallback =>
      'الكاميرا غير متاحة أو رُفض الوصول إليها. ارجع وأدخل رمز الإقران.';

  @override
  String get syncSpaceRequestFailed =>
      'تحقق من الاتصال ومن المفتاح أو الرمز. إذا انتهت صلاحية الإقران أو رُفض، فاحصل على رمز جديد.';

  @override
  String get syncSpaceRetry => 'الحصول على رمز جديد';

  @override
  String get syncSpaceLeave => 'قطع الاتصال بهذه المساحة';

  @override
  String get syncSpaceLeaveWarning =>
      'للانضمام مجددًا، سجّل الدخول ببريدك الإلكتروني المرتبط أو استخدم معرّف المساحة وكلمة مرورها. يؤدي قطع الاتصال إلى إيقاف المزامنة والوصول عن بُعد على هذا الجهاز، وإزالة مصادر المساحة وسجل المشاهدة والإعدادات منه، واستعادة محتواك المحلي السابق.';

  @override
  String get syncSpaceLinkAccount => 'ربط حساب بريد إلكتروني';

  @override
  String get syncSpaceAccountLinked => 'تم ربط حساب البريد الإلكتروني';

  @override
  String get syncSpaceAccountDescription =>
      'اربط بريدًا إلكترونيًا للوصول إلى هذه المساحة من خلاله.';

  @override
  String get syncSpaceAccountConflict =>
      'هذا الحساب أو هذه المساحة مرتبطة بالفعل. استخدم المساحة الحالية. لا تُدمج بيانات المساحات المختلفة تلقائيًا.';

  @override
  String get remoteSpaceHint =>
      'تمنح مساحتك إذن الوصول عن بُعد. أدر الأجهزة والأذونات من إعدادات المساحة.';

  @override
  String get remoteSpaceJoinHint =>
      'انضم إلى مساحة من الإعدادات للوصول تلقائيًا إلى خدمات الوسائط البعيدة فيها.';

  @override
  String get userFeedback => 'ملاحظات المستخدم';

  @override
  String get userFeedbackPlaceholder =>
      'ماذا حدث؟ وماذا كنت تتوقع؟ يرجى عدم ذكر كلمات المرور أو أي معلومات حساسة أخرى.';

  @override
  String get userFeedbackName => 'الاسم (اختياري)';

  @override
  String get userFeedbackEmail => 'البريد الإلكتروني (اختياري)';

  @override
  String get userFeedbackSubmit => 'إرسال الملاحظات';

  @override
  String get userFeedbackSuccess => 'شكرًا على ملاحظاتك!';

  @override
  String get userFeedbackError => 'تعذّر إرسال الملاحظات. حاول مرة أخرى.';

  @override
  String get userFeedbackRequired => 'يرجى إدخال وصف.';

  @override
  String get userFeedbackRequiredLabel => ' (مطلوب)';

  @override
  String get userFeedbackUnavailable =>
      'إرسال الملاحظات غير متاح حاليًا. حاول مرة أخرى لاحقًا.';

  @override
  String get userFeedbackMessage => 'الوصف';

  @override
  String get updateCheck => 'التحقق من وجود تحديثات';

  @override
  String get updateChecking => 'جارٍ التحقق…';

  @override
  String updateAvailable(String version) {
    return 'يتوفر إصدار جديد $version';
  }

  @override
  String get updateViewRelease => 'عرض التحديث';

  @override
  String get updateLater => 'لاحقًا';

  @override
  String get updateIgnore => 'تجاهل هذا الإصدار';

  @override
  String get updateCurrent => 'أنت تستخدم أحدث إصدار متاح.';

  @override
  String get updateRequiredTitle => 'التحديث مطلوب';

  @override
  String get updateRequiredSync => 'حدّث OpenPlayX لاستئناف مزامنة المساحة.';

  @override
  String get updateAppleTvInstructions =>
      'على Apple TV، افتح App Store وابحث عن OpenPlayX، ثم اختر «تحديث».';

  @override
  String get updateCheckFailed =>
      'تعذّر التحقق من وجود تحديثات. حاول مرة أخرى.';

  @override
  String get updateOpenFailed => 'تعذّر فتح صفحة التحديث.';

  @override
  String get connectorBindTitle => 'ربط Connector';

  @override
  String get connectorBindHint =>
      'أنشئ رمز إقران في صفحة Connector، ثم امسحه أو أدخله هنا.';

  @override
  String connectorBindConfirm(String name, String space, String code) {
    return 'هل تريد ربط «$name» بهذه المساحة؟\n\nالمساحة: $space\nرمز الإقران: $code\n\nستتمكن الأجهزة في هذه المساحة من الوصول إلى خدمات الوسائط التي ينشرها Connector هذا.';
  }

  @override
  String get connectorBindApprove => 'مراجعة وربط';

  @override
  String get connectorBindScan => 'مسح رمز QR الخاص بـ Connector';

  @override
  String get connectorBindDone =>
      'تمت الموافقة على الربط. سيكمل Connector الاتصال تلقائيًا.';

  @override
  String get connectorBindInvalid =>
      'أدخل رمز إقران Connector صالحًا مكوّنًا من 10 أحرف، أو امسح رمز QR الخاص به.';

  @override
  String get connectorBindExpired =>
      'انتهت صلاحية رمز الإقران هذا أو سبق استخدامه. أنشئ رمزًا جديدًا في Connector.';

  @override
  String get connectorBindFailed =>
      'تعذّر ربط Connector. تحقق من الاتصال وتأكد من أن هذا الجهاز مسؤول في المساحة.';

  @override
  String get connectorBindAdminRequired =>
      'امسح رمز Connector من جهاز مسؤول في المساحة.';

  @override
  String get connectorKeyTitle => 'السماح بمزامنة كلمات المرور';

  @override
  String connectorKeyConfirm(String name) {
    return 'هل تريد السماح لـ «$name» بمزامنة كلمات مرور الوسائط؟\n\nيشفّر التطبيق مفتاح المساحة بحيث لا يفكّه سوى Connector هذا. ويستخدمه لمشاركة كلمات مرور خدماته بأمان حتى تتمكن أجهزتك من تسجيل الدخول. ويمكنه أيضًا فك تشفير كلمات المرور الأخرى المحفوظة في المساحة.';
  }

  @override
  String get connectorKeyApprove => 'سماح';

  @override
  String get connectorKeyNeedsScan =>
      'امسح رمز QR المعروض في Connector، أو الصق رابط الإقران المنسوخ من الصفحة نفسها. لا يكفي رمز الإقران المكوّن من 10 أحرف وحده لمشاركة مفتاح التشفير.';

  @override
  String get connectorKeyMissing =>
      'افتح قفل المساحة على هذا الجهاز، ثم حاول مرة أخرى.';

  @override
  String get syncCurrentAccountRole => 'دور الحساب الحالي';

  @override
  String get syncDeviceRoleAdmin => 'مسؤول';

  @override
  String get syncDeviceRoleMember => 'فرد من العائلة';

  @override
  String get syncDeviceRoleUnknown => 'غير مؤكد — زامِن للتحقق';

  @override
  String get syncDeviceRolesHint =>
      'يمكن أن تضم المساحة عدة أجهزة مسؤولة. يوافق المسؤولون على الأجهزة وعلى ربط Connector، ويمكن للأعضاء مزامنة الوسائط المشتركة وتشغيلها.';

  @override
  String get syncSpaceOverview => 'تفاصيل المساحة';

  @override
  String get syncSpaceOverviewHint =>
      'كل ما يرتبط بهذه المساحة: الحساب والأجهزة وConnector والخدمات والموارد المشتركة.';

  @override
  String get syncSpaceId => 'معرّف المساحة';

  @override
  String get syncSpaceLinkedEmail => 'البريد الإلكتروني المرتبط';

  @override
  String get syncSpaceNoEmail => 'غير مرتبط';

  @override
  String get syncSpaceE2eeKey => 'مفتاح التشفير بين الطرفين';

  @override
  String get syncSpaceKeyReady => 'تم إنشاؤه';

  @override
  String get syncSpaceKeyBackedUp =>
      'تم إنشاؤه · يمكن استعادته بمفتاح الاسترداد';

  @override
  String get syncSpaceKeyNone => 'لم يتم إعداده';

  @override
  String get syncSpaceRecoveryVersion => 'إصدار مفتاح الاسترداد';

  @override
  String get syncSpaceRoles => 'الأدوار';

  @override
  String syncSpaceRoleCounts(int admins, int members) {
    return 'المسؤولون $admins · الأعضاء $members';
  }

  @override
  String get syncSpaceResourceSummary => 'الموارد';

  @override
  String syncSpaceResourceCounts(int sources, int resources) {
    return 'المصادر المشتركة $sources · الموارد $resources';
  }

  @override
  String get syncSpaceConnectors => 'أجهزة Connector المرتبطة';

  @override
  String get syncSpaceNoConnectors => 'لا يوجد Connector مرتبط بهذه المساحة.';

  @override
  String get syncSpaceServices => 'خدمات الوسائط';

  @override
  String get syncSpaceNoServices => 'لا توجد خدمات وسائط بعد.';

  @override
  String get syncSpaceStatusEnabled => 'مفعّل';

  @override
  String get syncSpaceStatusDisabled => 'معطّل';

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
  String get syncProgressQueued => 'في انتظار الرفع';

  @override
  String get syncProgressQueuedHint => 'يُرفع تلقائيًا عند الاتصال.';

  @override
  String get syncProgressUnmapped => 'في انتظار تسجيل الوسائط';

  @override
  String get syncProgressUnmappedHint =>
      'يُضاف إلى قائمة الانتظار تلقائيًا بعد تسجيل المورد.';

  @override
  String get syncProgressUploadsFooter =>
      'يعرض هذا القسم تقدّم التشغيل فقط. يظهر تقدم رفع الفهرس في الأعلى.';

  @override
  String get serverEnvironment => 'بيئة الخادم';

  @override
  String get serverProduction => 'خادم الإنتاج';

  @override
  String get serverTest => 'خادم الاختبار (api-local)';

  @override
  String get serverEnvironmentDescription =>
      'أعد تشغيل التطبيق بعد تبديل الخادم.';

  @override
  String get serverSwitchTitle => 'هل تريد تغيير الخادم عند التشغيل التالي؟';

  @override
  String get serverSwitchDescription =>
      'لكل خادم بيانات محلية وبيانات اعتماد منفصلة. يبدأ خادم الاختبار فارغًا عند أول زيارة. تؤدي العودة إلى خادم الإنتاج إلى استعادة بياناتك فيه. لا تُحذف ملفات الوسائط. أغلق جميع نوافذ التطبيق تمامًا ثم أعد فتحه لتطبيق التغيير.';

  @override
  String get serverRestartRequired => 'يلزم إعادة تشغيل التطبيق';

  @override
  String get serverRestartDescription =>
      'تم حفظ الاختيار. أغلق جميع نوافذ التطبيق تمامًا ثم أعد فتحه. حتى ذلك الحين، يستمر التطبيق في استخدام الخادم والبيانات الحاليين.';

  @override
  String get syncWatchGroup => 'مجموعة المشاهدة';

  @override
  String get syncWatchGroupDefault => 'مجموعة المشاهدة الافتراضية';

  @override
  String get syncWatchGroupIndependent => 'مشاهدة مستقلة (مجموعة جديدة)';

  @override
  String get syncWatchGroupName => 'اسم المجموعة';

  @override
  String get syncWatchGroupHint =>
      'تتشارك أجهزة المجموعة الواحدة تقدّم المشاهدة. يمكن لجميع المجموعات مشاهدة الوسائط المشتركة.';

  @override
  String get syncWatchGroupChangeHint =>
      'سيستخدم هذا الجهاز تقدّم المشاهدة الخاص بالمجموعة الجديدة. يبقى التقدّم السابق وما يجري تشغيله الآن ضمن المجموعة القديمة.';

  @override
  String get syncScanImage => 'مسح رمز QR من الصور';

  @override
  String get syncScanImageFailed =>
      'لم يُعثر على رمز QR صالح. اختر لقطة شاشة لرمز إقران لم تنتهِ صلاحيته.';

  @override
  String get spaceManagementTitle => 'المشاركة والمزامنة';

  @override
  String get spaceHomeHint =>
      'أدر الوسائط المشتركة ومجموعات المشاهدة والأجهزة المتصلة.';

  @override
  String get spaceFamilyWatching => 'مشاهدة العائلة';

  @override
  String get spaceViewingGroups => 'مجموعات المشاهدة';

  @override
  String get spaceDevicesTitle => 'إدارة الأجهزة';

  @override
  String get spaceMediaConnections => 'الوسائط والاتصالات';

  @override
  String get spaceSharedMedia => 'المحتوى المشترك';

  @override
  String get spaceConnections => 'الوصول عن بُعد';

  @override
  String get spaceConnectionDetails => 'اتصال Relay والتشخيص';

  @override
  String get spaceSettingsTitle => 'إعدادات المساحة';

  @override
  String get spaceSyncPreferences => 'تفاصيل المزامنة';

  @override
  String get spaceAccountRecovery => 'إدارة الحساب';

  @override
  String get spaceThisViewingGroup => 'مجموعة هذا الجهاز';

  @override
  String get spaceSearchResources => 'البحث عن الموارد بالاسم';

  @override
  String get spaceShowMore => 'عرض المزيد';

  @override
  String get subtitleSize => 'حجم الترجمة النصية';

  @override
  String get subtitleDefaultLanguage => 'لغة الترجمة النصية الافتراضية';

  @override
  String get asrOpenAiCompatible => 'متوافق مع OpenAI';

  @override
  String get errSelectSmbShare => 'اختر مشاركة SMB أولًا.';

  @override
  String get errConfigureSmbShare => 'أعِدّ مشاركة SMB الهدف.';

  @override
  String get errTargetFolderIsFile =>
      'يوجد ملف بالاسم نفسه في موقع المجلد الهدف.';

  @override
  String get errPartialDestinationChanged =>
      'تغيّر الجزء المنقول من ملف الوجهة. أعد النقل.';

  @override
  String get errInvalidDestinationName => 'اسم ملف الوجهة غير صالح.';

  @override
  String get errWriteFolderRelative =>
      'يجب أن يكون مسار المجلد نسبيًا إلى جذر المصدر.';

  @override
  String get errTransferTooLarge => 'الملف أكبر من المتوقع.';

  @override
  String get errTransferIncomplete => 'لم يكتمل نقل الملف.';

  @override
  String get errDestinationNotDirectory => 'الوجهة ليست مجلدًا.';

  @override
  String get errSourceNotWritable => 'لا يمكن الكتابة إلى المصدر الهدف.';

  @override
  String get errTransferCancelled => 'تم إلغاء النقل.';

  @override
  String get errTransferSameNameLimit =>
      'يوجد عدد كبير جدًا من الملفات بالاسم نفسه.';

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
      'توجد مشكلة في دفع تجديد اشتراكك. حدّث طريقة الدفع في المنصة التي اشتركت منها.';

  @override
  String get billingConfirmed => 'تم تحديث اشتراكك.';

  @override
  String get billingMemberCount => 'أعضاء المساحة';

  @override
  String get billingRelayTraffic => 'حركة بيانات Relay';

  @override
  String billingRelayUsage(String used, String total) {
    return '$used / $total GB';
  }

  @override
  String billingRenewsOn(String date) {
    return 'يتجدد في $date';
  }

  @override
  String billingAccessEnds(String date) {
    return 'التجديد التلقائي متوقف. تنتهي مزايا الاشتراك في $date.';
  }

  @override
  String get billingContactAdmin => 'تواصل مع مسؤول المساحة لتغيير الخطة.';

  @override
  String get billingRelayContactAdmin =>
      'نفدت حركة بيانات Relay في هذه المساحة. تواصل مع مسؤول المساحة أو انتظر فترة الفوترة التالية.';

  @override
  String get billingMemberLimit =>
      'بلغت هذه المساحة الحد الأقصى للأعضاء. اختر عضوًا موجودًا لهذا الجهاز أو راجع الخطط.';

  @override
  String get billingLocalPlayback =>
      'يتشارك الأعضاء هذه الخطة. التشغيل المحلي متاح دائمًا.';

  @override
  String get billingFamilyPlans => 'العائلة';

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
      'تُحتسب الرسوم شهريًا ويتجدد الاشتراك تلقائيًا. تحقق من المبلغ النهائي وتاريخ التجديد في صفحة الدفع.';

  @override
  String get billingChangeTerms =>
      'عند الدفع، تحقق من المبلغ النهائي وأي فرق في السعر وموعد سريان التغيير.';

  @override
  String get billingCancelTerms =>
      'أوقف التجديد التلقائي من المكان الذي اشتركت فيه. تبقى خطتك المدفوعة سارية حتى نهاية فترة الفوترة الحالية، ثم تُطبّق حدود الخطة المجانية.';

  @override
  String get billingManageTerms =>
      'أدر التجديد أو حدّث طريقة الدفع أو اعرض الفواتير في المنصة التي اشتركت منها.';

  @override
  String get billingManageOnOtherDevice =>
      'أدر خطتك في OpenPlayX على هاتفك أو حاسوبك.';

  @override
  String get billingManageAppleTv =>
      'على Apple TV، افتح «الإعدادات» وانتقل إلى حسابك، ثم اختر «الاشتراكات».';

  @override
  String get billingTitle => 'الاشتراك';

  @override
  String get billingLoginRequired =>
      'سجّل الدخول واربط حسابك من إعدادات المساحة قبل الشراء.';

  @override
  String get billingUnavailable =>
      'معلومات الاشتراك غير متاحة. حاول مرة أخرى لاحقًا.';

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
  String get billingUsed => 'المستخدَم';

  @override
  String get billingAvailable => 'المتاح';

  @override
  String get billingReserved => 'محجوز للجلسات النشطة';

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
  String get billingMonthly => 'شهريًا';

  @override
  String get billingProcessing => 'في انتظار تأكيد الشراء…';

  @override
  String get billingOriginalChannel =>
      'أدر هذا الاشتراك من المكان الذي اشتريته منه.';

  @override
  String get billingStoreUnavailable =>
      'المتجر أو منتجات الاشتراك غير متاحة على هذا الجهاز حاليًا. حاول مرة أخرى لاحقًا.';

  @override
  String get billingPurchaseFailed =>
      'تعذّر تأكيد عملية الشراء. حدّث الصفحة أو استعد المشتريات ثم حاول مرة أخرى.';

  @override
  String get billingPlanFree => 'مجاني';

  @override
  String get billingPlanFamily6 => 'العائلة الأساسية';

  @override
  String get billingPlanFamily12 => 'العائلة بلس';

  @override
  String get billingPlanRelay30 => 'Relay الخفيفة';

  @override
  String get billingPlanRelay100 => 'Relay القياسية';

  @override
  String get billingPlanRelay500 => 'Relay الموسّعة';

  @override
  String get billingRestoreBeforeChange =>
      'استعد مشترياتك قبل تغيير هذا الاشتراك.';

  @override
  String get billingPurchaseInProgress =>
      'توجد عملية شراء جارية بالفعل. أكملها أو حاول مرة أخرى لاحقًا.';

  @override
  String get billingQuotaExhausted =>
      'نفدت حركة بيانات Relay في هذه المساحة. قم بالترقية أو انتظر فترة الفوترة التالية.';

  @override
  String get billingIntro => 'اختر خطة للمشاركة العائلية والتشغيل عن بُعد.';

  @override
  String get billingCurrentPlan => 'الخطة الحالية';

  @override
  String get billingNoSubscription => 'لا يلزم اشتراك';

  @override
  String get billingFreeDescription => 'متاحة لك حتى دون اشتراك.';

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
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فرد من العائلة',
      many: '$count فردًا من العائلة',
      few: '$count أفراد من العائلة',
      two: 'فردان من العائلة',
      one: 'فرد واحد من العائلة',
    );
    return '$_temp0';
  }

  @override
  String billingSpeed(String amount) {
    return 'حتى $amount MB/s';
  }

  @override
  String get usageTitle => 'الاستخدام';

  @override
  String usageAmount(String amount) {
    return '$amount GB';
  }

  @override
  String usageTotal(String amount) {
    return 'من $amount GB في هذه الدورة';
  }

  @override
  String usageUsed(String amount) {
    return 'تم استخدام $amount GB';
  }

  @override
  String get usageExhausted => 'نفدت الحصة';

  @override
  String usageProgress(String used, String total) {
    return 'تم استخدام $used GB من $total GB.';
  }

  @override
  String usageRenews(String date) {
    return 'تتجدد الحصة في $date';
  }

  @override
  String usageEnds(String date) {
    return 'تنتهي الدورة الحالية في $date';
  }

  @override
  String get usageViewPlans => 'الخطط';

  @override
  String get usageScope =>
      'لا تُحتسب من هذه الحصة إلا عمليات النقل عبر Relay الرسمي. ولا تُحتسب الاتصالات المحلية أو Relay الخاص بك.';

  @override
  String get usageNotEnabled =>
      'تتبّع الاستخدام غير متاح بعد. ستظهر حصتك المتبقية هنا بعد تفعيله.';

  @override
  String get plAudioCdRequired =>
      'تشير ملفات CDA إلى قرص صوتي مضغوط (CD). أدخل القرص الأصلي وافتح المقطع من محرك أقراص ضوئية على Windows.';

  @override
  String get plProtectedAudioUnsupported =>
      'هذا الملف الصوتي مشفّر. لا يمكن تشغيل ملفات Audible/AAX المحمية؛ اختر ملفًا صوتيًا غير مشفّر يُسمح لك باستخدامه.';

  @override
  String get tvSettingsDescription =>
      'اضبط التشغيل والترجمة النصية والمظهر والمشاركة.\nافتح أي إعداد لمزيد من الخيارات.';

  @override
  String get videoCacheTitle => 'ذاكرة التخزين المؤقت للفيديو';

  @override
  String get videoCacheDescription =>
      'يخزّن على هذا الجهاز فهارس الفيديو والفيديوهات المشاهَدة مؤخرًا والمقاطع المحمّلة مسبقًا. تبقى البيانات بعد إنهاء التطبيق أو إعادة تشغيله.';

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
  String get videoCacheAuto => 'تلقائي (موصى به)';

  @override
  String get videoCacheAutoDescription =>
      'يتكيّف مع المساحة المتوفرة على الجهاز. عند امتلاء ذاكرة التخزين المؤقت، تُحذف تلقائيًا بيانات الفيديو التي مضى أطول وقت على استخدامها.';

  @override
  String get videoCacheFree => 'المساحة المتوفرة على الجهاز';

  @override
  String get videoCacheActiveLimit => 'الحد المطبّق حاليًا';

  @override
  String get videoCacheLowSpace =>
      'مساحة الجهاز منخفضة، لذا قُلّصت ذاكرة التخزين المؤقت تلقائيًا.';

  @override
  String get videoCachePaused =>
      'مساحة الجهاز منخفضة، لذا أُوقف التخزين المؤقت مؤقتًا. لا يتأثر التشغيل بذلك.';

  @override
  String get plInfoDynamicRange => 'النطاق الديناميكي للمصدر';

  @override
  String get plInfoVideoOutput => 'خرج العرض';

  @override
  String get plInfoRenderer => 'عارض الفيديو';

  @override
  String aiViewOn(String platform) {
    return 'شاهد على $platform';
  }

  @override
  String aiViewOnPhone(String platform) {
    return 'شاهد على $platform من هاتفك';
  }

  @override
  String aiViews(String count) {
    return '$count مشاهدة';
  }

  @override
  String get aiInLibrary => 'في مكتبتك';

  @override
  String get aiJustOpened => 'فُتح للتو';

  @override
  String get aiDownload => 'تنزيل';

  @override
  String aiDownloadFrom(String platform) {
    return 'من $platform';
  }

  @override
  String get aiDownloadQuality => 'الجودة';

  @override
  String get aiDownloadRecommended => 'موصى بها وتناسب معظم الشاشات';

  @override
  String get aiDownloadSharper => 'صورة أوضح وملف أكبر';

  @override
  String get aiDownloadSmall => 'ملف صغير';

  @override
  String get aiDownloadSmallest => 'أصغر ملف';

  @override
  String get aiDownloadNoRoom => 'أكبر من سعة خدمة التنزيل';

  @override
  String get aiDownloadSubtitles => 'الترجمة';

  @override
  String get aiDownloadNoSubtitles => 'لا توجد';

  @override
  String get aiDownloadSaveTo => 'مكان الحفظ';

  @override
  String aiDownloadInSource(String source) {
    return 'المصدر «$source»';
  }

  @override
  String get aiDownloadServiceDecides => 'تحدده خدمة التنزيل';

  @override
  String get aiDownloadAfterwards => 'بعد الانتهاء';

  @override
  String get aiDownloadPlaysAfterwards => 'يمكن تشغيله هنا مباشرة';

  @override
  String get aiDownloadPlaysIfReachable =>
      'يمكن تشغيله عندما يصل التطبيق إلى الملف';

  @override
  String get aiDownloadNote =>
      'تنزّل الخدمة الملف وتحفظه لديها، ولا يشغل مساحة على هذا الجهاز.';

  @override
  String get aiDownloadStart => 'دع الخدمة تنزّله';

  @override
  String aiDownloadStartSize(String size) {
    return 'دع الخدمة تنزّله · نحو $size';
  }

  @override
  String get aiDownloadTv => 'دع الخدمة تنزّله لمشاهدته على التلفاز';

  @override
  String aiDownloadRequest(String title) {
    return 'نزّل «$title»';
  }

  @override
  String aiDownloadRequestQuality(String title, String quality) {
    return 'نزّل «$title» بجودة $quality';
  }

  @override
  String get aiDownloadHandedOver => 'تم تسليمه إلى خدمة التنزيل.';

  @override
  String get aiDownloadQueued => 'في قائمة انتظار خدمة التنزيل';

  @override
  String get aiDownloadRunning => 'الخدمة تنزّل الآن';

  @override
  String aiDownloadRunningPercent(String percent) {
    return 'الخدمة تنزّل الآن: $percent';
  }

  @override
  String get aiDownloadFinishing => 'أوشك على الانتهاء، يجري تجهيز الملف';

  @override
  String aiDownloadSince(String time) {
    return 'بدأ في $time';
  }

  @override
  String get aiDownloadKeepsGoing =>
      'يستمر التنزيل لدى الخدمة حتى بعد إغلاق التطبيق.';

  @override
  String get aiDownloadCancel => 'إلغاء التنزيل';

  @override
  String get aiDownloadCannotCancel => 'لإيقافه، انتقل إلى خدمة التنزيل.';

  @override
  String get aiDownloadUnreachable =>
      'خدمة التنزيل لا تستجيب. سيحاول التطبيق مجددًا بعد قليل.';

  @override
  String get aiDownloadSearching => 'اكتمل التنزيل، جارٍ البحث عن الملف';

  @override
  String get aiDownloadReady => 'جاهز للتشغيل';

  @override
  String get aiDownloadMissing => 'اكتمل التنزيل، لكن لا يمكن تشغيله هنا بعد';

  @override
  String get aiDownloadMissingHelp =>
      'الملف محفوظ لدى خدمة التنزيل وغير موجود في مصادرك. أضف المجلد الذي يحتويه كمصدر لتشغيله هنا.';

  @override
  String get aiDownloadMissingTvHelp =>
      'الملف محفوظ لدى خدمة التنزيل وغير موجود في مصادرك. أضف المجلد الذي يحتويه كمصدر في OpenPlayX على هاتف أو حاسوب.';

  @override
  String get aiDownloadAddSource => 'إضافة مصدر';

  @override
  String get aiDownloadSearchAgain => 'البحث مجددًا';

  @override
  String get aiDownloadFailed => 'فشل التنزيل';

  @override
  String aiDownloadFailedHelp(String platform) {
    return 'لم تتمكن الخدمة من جلب الفيديو من $platform. يمكنك المحاولة لاحقًا.';
  }

  @override
  String get aiDownloadNoSpace => 'لا توجد مساحة كافية لدى خدمة التنزيل';

  @override
  String get aiDownloadNoSpaceHelp => 'اختر جودة أقل أو أفرغ بعض المساحة هناك.';

  @override
  String aiDownloadUseQuality(String quality, String size) {
    return 'استخدم $quality · نحو $size';
  }

  @override
  String get aiDownloadOtherQuality => 'جودة أخرى';

  @override
  String get aiDownloadCancelled => 'أُلغي';

  @override
  String get aiDownloadCancelledHelp => 'أوقفت خدمة التنزيل هذه المهمة.';

  @override
  String get aiDownloadInterrupted => 'توقّف قبل الاكتمال';

  @override
  String get aiDownloadInterruptedHelp =>
      'أُعيد تشغيل الخدمة أو أزالت هذه المهمة. ابدأ التنزيل من جديد.';

  @override
  String get aiDownloadAgain => 'التنزيل مجددًا';

  @override
  String get aiDownloadLive => 'لا يمكن لخدمة التنزيل تنزيل البث المباشر.';

  @override
  String get aiDownloadPlaylist => 'هذه قائمة تشغيل. اختر أحد مقاطعها.';

  @override
  String get aiDownloadTooLong => 'الفيديو أطول مما تسمح به خدمة التنزيل.';

  @override
  String get aiDownloadTooLarge => 'الملف أكبر مما تسمح به خدمة التنزيل.';

  @override
  String get aiDownloadUnsupported => 'خدمة التنزيل لا تدعم هذا الفيديو.';

  @override
  String get aiDownloadBusy =>
      'خدمة التنزيل ممتلئة. حاول مجددًا بعد انتهاء أحد التنزيلات.';

  @override
  String get aiDownloadServiceGone => 'لم تعد خدمة التنزيل هذه متصلة.';

  @override
  String get aiDownloadNoService => 'لا تتوفر خدمة تنزيل';

  @override
  String get aiDownloadNoServiceHelp => 'اربط خدمة لتنزيل الفيديوهات عن بُعد.';

  @override
  String get aiDownloadNoServiceTvHelp =>
      'اربط خدمة من OpenPlayX على هاتف أو حاسوب لتنزيل الفيديوهات ومشاهدتها على التلفاز.';

  @override
  String get aiDownloadConnect => 'ربط';

  @override
  String get aiDownloadNeedsAuth => 'تحتاج خدمة التنزيل إلى تفويض';

  @override
  String get aiDownloadNeedsAuthHelp => 'امنحها التفويض ثم أعد التنزيل.';

  @override
  String get aiDownloadAuthorize => 'منح التفويض';

  @override
  String get aiDownloadServiceOffline => 'يتعذّر الوصول إلى خدمة التنزيل';

  @override
  String get aiDownloadServiceOfflineHelp =>
      'قد تكون متوقفة، أو أن هذا الجهاز ليس على شبكتها.';

  @override
  String get aiDownloadTasks => 'التنزيلات عن بُعد';

  @override
  String get aiDownloadTasksEmpty => 'لا توجد تنزيلات عن بُعد بعد';

  @override
  String get aiDownloadTasksActive => 'قيد التنزيل';

  @override
  String get aiDownloadTasksEnded => 'المنتهية';

  @override
  String get aiResultPages => 'المراجع';

  @override
  String get aiResultFiles => 'ملفات في مصادرك';

  @override
  String get aiResultVideos => 'فيديوهات على الإنترنت';

  @override
  String aiSourceNoAnswer(String source) {
    return 'لم يستجب «$source»، وقد تكون بعض النتائج ناقصة.';
  }

  @override
  String get aiRetrySource => 'أعد محاولة هذا المصدر';

  @override
  String get aiWebQuotaReached =>
      'انتهت عمليات البحث على الويب لهذا اليوم. يمكنك البحث مجددًا غدًا.';

  @override
  String get aiTryAnother => 'جرّب صياغة أخرى:';

  @override
  String get aiSuggestWeb => 'ابحث على الإنترنت عن أفلام قصيرة مفتوحة المصدر';

  @override
  String aiVersionProgress(int position, int duration) {
    return 'شوهد $position من $duration دقيقة';
  }

  @override
  String aiToolCallsSummary(int count) {
    return 'استدعاءات الأدوات · $count';
  }

  @override
  String get aiReasoningDetails => 'خطوات التفكير';

  @override
  String get deviceEnrollmentTitle => 'إعداد هذا الجهاز';

  @override
  String deviceEnrollmentCount(int used, int limit) {
    return 'الأجهزة: $used/$limit';
  }

  @override
  String get deviceEnrollmentFull =>
      'بلغت الحد الأقصى لعدد الأجهزة. اختر جهازًا لتسجيل الخروج منه واستبداله بهذا الجهاز.';

  @override
  String get deviceEnrollmentAvailable =>
      'يمكنك المتابعة على هذا الجهاز، أو اختيار جهاز قديم لاستبداله.';

  @override
  String get deviceEnrollmentReplace => 'استبدال الجهاز المحدّد والمتابعة';

  @override
  String get deviceEnrollmentContinue => 'المتابعة على هذا الجهاز';

  @override
  String get deviceEnrollmentConfirm =>
      'سيتم تسجيل الخروج من الجهاز المحدّد وسيفقد إمكانية الوصول. يبقى سجل مشاهدته، وسيستخدم هذا الجهاز مجموعة المشاهدة الخاصة به.';

  @override
  String get deviceEnrollmentAuthRequired =>
      'سجّل الدخول مرة أخرى بحساب مسؤول المساحة لإدارة الأجهزة.';

  @override
  String get deviceEnrollmentRefresh => 'تحديث قائمة الأجهزة';

  @override
  String get spaceAutomaticSync => 'المزامنة التلقائية مفعّلة';

  @override
  String get spaceAutomaticSyncHint =>
      'تتم مزامنة التغييرات تلقائيًا في الخلفية.';

  @override
  String get spaceSyncWaiting => 'في انتظار المزامنة';

  @override
  String get spaceSyncWorking => 'جارٍ المزامنة';

  @override
  String get pairingDeviceHeading => 'إضافة جهاز للمشاهدة';

  @override
  String get pairingDevicePrepare =>
      'على الجهاز الجديد، اختر «الانضمام إلى مساحة موجودة» وأبقِ رمز QR ظاهرًا على الشاشة.';

  @override
  String get pairingDeviceReview =>
      'تحقق من اسم الجهاز واختر مجموعة المشاهدة الخاصة به. لن ينضم إلا بعد تأكيدك.';

  @override
  String get pairingConnectorHeading => 'ربط خدمات الوسائط الخاصة بك';

  @override
  String get pairingConnectorPrepare =>
      'في صفحة إدارة Connector، افتح «الإعدادات»، ثم «ربط المساحة»، ثم «إنشاء رمز إقران». أبقِ الرمز ظاهرًا على الشاشة.';

  @override
  String get pairingConnectorReview =>
      'تحقق من اسم Connector قبل التأكيد. ستصبح خدمات الوسائط التي ينشرها متاحة لهذه المساحة.';

  @override
  String get pairingPrepare => 'التحضير على الجهاز الآخر';

  @override
  String get pairingConfirm => 'المراجعة قبل التأكيد';

  @override
  String get pairingManual => 'إدخال رمز إقران بدلًا من ذلك';

  @override
  String get pairingCodeHint =>
      'أدخل الرمز المكوّن من 10 أحرف الظاهر على الجهاز الآخر، أو الصق رابط الإقران. يعرض الجهاز الآخر مدة صلاحية الرمز، وإذا انتهت فأنشئ رمزًا جديدًا هناك.';

  @override
  String get pairingReview => 'التالي: مراجعة التفاصيل';

  @override
  String get pairingScanHint =>
      'امسح رمز QR الظاهر على الجهاز الآخر. ستراجع التفاصيل قبل إضافة أي شيء.';

  @override
  String get billingPrivacyPolicy => 'سياسة الخصوصية';

  @override
  String get billingTermsOfUse => 'شروط الاستخدام';

  @override
  String get accountDeleteTitle => 'حذف الحساب';

  @override
  String get accountDeleteDescription =>
      'حذف حسابك نهائيًا وتسجيل الخروج من جميع الأجهزة.';

  @override
  String get accountDeleteConfirmBody =>
      'سيُحذف حسابك في OpenPlayX نهائيًا وسيُسجَّل خروجك من جميع الأجهزة. ألغِ أي اشتراك نشط على حدة في App Store أو Google Play أو في الموقع الذي اشتركت منه.';

  @override
  String get accountDeleteConfirmAction => 'حذف نهائي';

  @override
  String get accountDeleteSignInAgain =>
      'لحماية حسابك، سجّل الدخول إلى هذا الحساب مرة أخرى. سيُحذف فور تسجيل الدخول.';

  @override
  String get spacePasswordTitle => 'كلمة مرور المساحة';

  @override
  String get spacePasswordSetup => 'تعيين كلمة مرور المساحة';

  @override
  String get spacePasswordUnlock => 'فتح قفل المساحة';

  @override
  String get spacePasswordChange => 'تغيير كلمة مرور المساحة';

  @override
  String get spacePasswordHint =>
      'اختيارية. استخدم 12 حرفًا على الأقل لفتح قفل بيانات اعتماد الخدمات المحفوظة والمدعومة على الأجهزة الجديدة. لا تُرسل كلمة مرور المساحة إلى الخادم.';

  @override
  String get spacePasswordUnlockHint =>
      'أدخل كلمة مرور المساحة مرة واحدة لفتح قفل كلمات مرور الخدمات المحفوظة على هذا الجهاز.';

  @override
  String get spacePasswordConfirm => 'تأكيد كلمة مرور المساحة';

  @override
  String get spacePasswordPrevious => 'كلمة مرور المساحة الحالية';

  @override
  String get spacePasswordInvalid =>
      'كلمة المرور غير صحيحة، أو تغيّرت النسخة الاحتياطية المشفّرة. حاول مرة أخرى.';

  @override
  String get spacePasswordLength =>
      'استخدم 12 حرفًا على الأقل، وبما لا يتجاوز 1,024 بايت (UTF-8).';

  @override
  String get spacePasswordMismatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get spacePasswordForgot => 'نسيت كلمة مرور المساحة';

  @override
  String get spacePasswordReset => 'إعادة ضبط كلمة مرور المساحة';

  @override
  String get spacePasswordResetWarning =>
      'تؤدي إعادة الضبط إلى استبدال مفتاح التشفير. سيلزم إدخال بيانات اعتماد الخدمات المشفّرة المحفوظة من جديد، بينما تبقى المكتبة وسجل المشاهدة. يجب تسجيل الدخول مرة أخرى إلى حساب البريد الإلكتروني المرتبط.';

  @override
  String get spacePasswordLegacyMissing =>
      'لا يحتوي هذا الجهاز على مفتاح التشفير الحالي. احصل عليه من جهاز موجود، أو أعد الضبط باستخدام حساب البريد الإلكتروني المرتبط ثم أدخل بيانات اعتماد الخدمات من جديد.';

  @override
  String get spacePasswordFailed =>
      'تحقق من الاتصال وحاول مرة أخرى. إذا غيّر جهاز آخر كلمة المرور، فأعد فتح هذه الصفحة.';

  @override
  String get spacePasswordRemember =>
      'احتفظ بكلمة المرور هذه، فلا يوجد مفتاح استرداد منفصل. إذا تعذّر فتح قفل المساحة من أي جهاز، يمكن إعادة ضبطها عبر حساب البريد الإلكتروني المرتبط، لكن يجب إدخال بيانات اعتماد الخدمات المحفوظة من جديد.';

  @override
  String get spacePasswordSpaceId => 'معرّف المساحة';

  @override
  String get spacePasswordRecoverHint =>
      'إذا ربطت عنوان بريد إلكتروني، فاستخدمه لتسجيل الدخول. وإلا فأدخل معرّف المساحة وكلمة مرورها. تجد المعرّف في إعدادات المساحة.';

  @override
  String get spacePasswordLegacyRecovery => 'مفتاح الاسترداد القديم';

  @override
  String get spacePasswordSkip => 'ليس الآن';

  @override
  String get spacePasswordSkipHint =>
      'تحتاج الأجهزة الجديدة إلى كلمة مرور أو رمز لكل خدمة. يمكن لهذا الجهاز تذكّرها.';

  @override
  String get extLocalToken => 'رمز الوصول على هذا الجهاز';

  @override
  String get extLocalTokenHint =>
      'يبقى هذا الرمز على هذا الجهاز. يمكنك استخدام الخدمة دون كلمة مرور المساحة.';

  @override
  String get spacePasswordAnonymousSkipHint =>
      'دون بريد إلكتروني مرتبط أو كلمة مرور للمساحة، يعني فقدان جميع الأجهزة المنضمة تعذّر استعادة هذه المساحة. يمكنك ربط بريد إلكتروني لاحقًا من إعدادات المساحة.';

  @override
  String get sourceAuthentication => 'المصادقة';

  @override
  String get sourceAccountAndPassword => 'اسم المستخدم وكلمة المرور';

  @override
  String sourceReuseSignInTitle(String host) {
    return 'هل تريد استخدام تسجيل الدخول المحفوظ مع $host؟';
  }

  @override
  String get sourceReuseSignInHelp =>
      'يشير العنوان إلى مضيف آخر، أو تغيّرت طريقة الاتصال. إذا كان لا يزال خادمك، فيمكنك الاحتفاظ بتسجيل الدخول الحالي. وإن لم تكن متأكدًا، فأدخل كلمة المرور مجددًا.';

  @override
  String get sourceReuseSignInUse => 'الاحتفاظ بتسجيل الدخول';

  @override
  String get sourceReuseSignInAgain => 'إدخال كلمة المرور';

  @override
  String get errPasswordForNewAddress =>
      'لا يوجد تسجيل دخول محفوظ صالح لهذا العنوان. أدخل كلمة المرور ثم اتصل.';

  @override
  String get sourceGuestAccess => 'دخول كضيف';

  @override
  String get sourceAddressDnsFailed =>
      'تعذّر العثور على عنوان اسم المضيف هذا. تحقّق من كتابته أو جرّب عنوان IP للخادم.';

  @override
  String get sourceAddressProtocolMismatch =>
      'لم يستجب هذا العنوان وفق نوع المصدر المحدد. تحقّق من العنوان والمنفذ.';

  @override
  String get sourceSftpFingerprint => 'بصمة مفتاح مضيف SSH (اختيارية)';

  @override
  String get sourceSftpFingerprintInvalid =>
      'أدخل بصمة SHA256 لمفتاح المضيف بتنسيق OpenSSH.';

  @override
  String get sourceSftpFingerprintMismatch =>
      'مفتاح مضيف SSH لا يطابق البصمة المضبوطة. تحقّق من هوية الخادم.';

  @override
  String get flowNext => 'متابعة';

  @override
  String get flowDetails => 'معرفة المزيد';

  @override
  String get flowEmailTitle => 'ما بريدك الإلكتروني؟';

  @override
  String get flowEmailHint => 'سنرسل إليك رمز تحقق عبر البريد الإلكتروني.';

  @override
  String get flowCodeTitle => 'تحقق من بريدك الإلكتروني';

  @override
  String get flowAccountTitle => 'اختر كلمة مرور لتسجيل الدخول';

  @override
  String get flowAccountHint => '12 حرفًا على الأقل، لتسجيل الدخول إلى حسابك.';

  @override
  String get flowSyncTitle => 'هل تريد مزامنة كلمات مرور الخدمات؟';

  @override
  String get flowSyncHint =>
      'تُستخدم لاستعادة هذه المساحة وفتح قفل بيانات اعتماد الخدمات المحفوظة على الأجهزة الجديدة، وهي منفصلة عن كلمة مرور تسجيل الدخول بالبريد الإلكتروني.';

  @override
  String get flowEnableSync => 'تفعيل مزامنة كلمات المرور';

  @override
  String get flowNewTitle => 'اختر كلمة مرور للمساحة';

  @override
  String get flowNewHint =>
      '12 حرفًا على الأقل. تُستخدم لاستعادة المساحة على الأجهزة الجديدة، وهي منفصلة عن كلمة مرور تسجيل الدخول بالبريد الإلكتروني.';

  @override
  String get flowConfirmTitle => 'أدخلها مرة أخرى';

  @override
  String get flowConfirmHint => 'أدخل كلمة مرور المساحة الجديدة مرة أخرى.';

  @override
  String get flowUnlockTitle => 'فتح قفل كلمات مرور الخدمات المحفوظة';

  @override
  String get flowUnlockHint => 'يكفي فتح القفل مرة واحدة على هذا الجهاز.';

  @override
  String get flowCurrentTitle => 'أدخل كلمة مرور المساحة الحالية';

  @override
  String get flowCurrentHint => 'بعد التحقق منها، اختر كلمة مرور جديدة.';

  @override
  String get flowResetTitle => 'هل تريد إعادة بدء مزامنة كلمات المرور؟';

  @override
  String get flowResetHint =>
      'ستحتاج إلى إدخال كلمات مرور الخدمات من جديد. تبقى مكتبتك وسجل المشاهدة.';

  @override
  String get flowResetContinue => 'متابعة للتحقق من الحساب';

  @override
  String get flowResetVerify => 'تحقق من حساب بريدك الإلكتروني';

  @override
  String get flowResetVerifyHint => 'أدخل كلمة مرور تسجيل الدخول إلى حسابك.';

  @override
  String get flowSpaceIdTitle => 'أدخل معرّف مساحتك';

  @override
  String get flowSpaceIdHint => 'تجده في إعدادات المساحة على جهازك الأصلي.';

  @override
  String get flowPasswordSaved => 'مزامنة كلمات المرور مفعّلة';

  @override
  String get flowPasswordChanged => 'تم تغيير كلمة مرور المساحة';

  @override
  String get flowPasswordReset => 'تمت إعادة ضبط كلمة مرور المساحة';

  @override
  String get flowPasswordUnlocked => 'تم فتح قفل هذا الجهاز';

  @override
  String get flowAnonymousWarning =>
      'إذا تخطيت كلمة المرور، فاحتفظ بجهاز منضم. دون بريد إلكتروني أو كلمة مرور، يعني فقدان جميع الأجهزة تعذّر استعادة هذه المساحة.';

  @override
  String get flowNotNow => 'ليس الآن';

  @override
  String flowStep(int current, int total) {
    return 'الخطوة $current من $total';
  }

  @override
  String get flowSyncOff => 'مزامنة كلمات المرور متوقفة';

  @override
  String get flowSyncOn => 'مزامنة كلمات المرور مفعّلة';

  @override
  String get flowDeviceLocked => 'فتح القفل على هذا الجهاز';

  @override
  String get spaceHomeIdentity => 'مساحتي';

  @override
  String get spaceHomeDaily => 'الاستخدام على أجهزتك';

  @override
  String get spaceHomeManage => 'إدارة مساحتك';

  @override
  String get spaceHomeDevicesHint => 'عرض الأجهزة في هذه المساحة';

  @override
  String get spaceHomeMediaHint =>
      'اختيار مصادر الوسائط للمشاركة وتصفّح الوسائط المشتركة';

  @override
  String get spaceHomeRemoteHint =>
      'إدارة Connector في المنزل والخدمات المشتركة واستخدام Relay';

  @override
  String get spaceHomeAccountHint => 'إدارة البريد الإلكتروني وتسجيل الدخول';

  @override
  String get spaceRemotePurpose => 'الوصول إلى خدمات المنزل من الخارج';

  @override
  String get spaceRemoteHint =>
      'اربط Connector الموجود في منزلك، ثم استخدم الخدمات التي ينشرها.';

  @override
  String get spaceConnectorMeaning => 'يتصل Connector بخدمات منزلك';

  @override
  String get spaceConnectorMeaningHint =>
      'يربط خدمات المنزل، مثل NAS، بهذه المساحة.';

  @override
  String get spaceRelayMeaning => 'يوفّر Relay مسار الاتصال عن بُعد';

  @override
  String get spaceRelayMeaningHint =>
      'يعيد توجيه الاتصالات بين التطبيق وConnector، وتُختار العقدة تلقائيًا.';

  @override
  String get spaceRemoteEmpty => 'لم يتم توصيل أي جهاز منزلي بعد';

  @override
  String get spaceRemoteEmptyHint =>
      'اتبع الخطوات أدناه لتثبيت Connector وربطه على حاسوبك المنزلي أو جهاز NAS.';

  @override
  String get spaceDiagramPhone => 'هاتفك';

  @override
  String get spaceDiagramForward => 'إعادة توجيه عن بُعد';

  @override
  String get spaceDiagramHome => 'في المنزل';

  @override
  String get spaceDiagramConnect => 'يربط الخدمات';

  @override
  String get spaceDiagramServices => 'خدمات المنزل';

  @override
  String get spaceDiagramAutomatic => 'تُختار عقدة Relay تلقائيًا';

  @override
  String get spaceDiagramAccessible =>
      'الوصول عن بُعد: يتصل تطبيق الهاتف عبر Relay بـ Connector في منزلك للوصول إلى الملفات أو استخدام خدمات التنزيل. تُختار عقدة Relay تلقائيًا.';

  @override
  String get spaceDiagramExamples => 'الملفات / الوسائط / التنزيلات';

  @override
  String get spaceConnectorDownload => 'تنزيل Connector وتثبيته';

  @override
  String get spaceConnectorDownloadStep => '1. نزّل Connector وثبّته';

  @override
  String get spaceConnectorBindStep => '2. اربطه بهذه المساحة';

  @override
  String get spaceConnectorDownloadFailed =>
      'تعذّر فتح صفحة التنزيل. حاول مرة أخرى.';

  @override
  String get spaceConnectorAdd => 'إضافة Connector';

  @override
  String get spaceAddDeviceHint => 'امسح رمز QR الظاهر على الجهاز الجديد.';

  @override
  String get spaceReviewDevice => 'مراجعة الجهاز';

  @override
  String get spaceDeviceGroupQuestion =>
      'أي مجموعة مشاهدة ينبغي أن يستخدمها هذا الجهاز؟';

  @override
  String get spaceDeviceNewGroup => 'إنشاء مجموعة مشاهدة';

  @override
  String get spaceDeviceConfirm => 'تأكيد وإضافة الجهاز';

  @override
  String get spaceDeviceApproved => 'تمت الموافقة على الجهاز. سينضم تلقائيًا.';

  @override
  String get syncSpaceJoining => 'تمت الموافقة. جارٍ إعداد هذا الجهاز…';

  @override
  String get spacePairingUnavailable =>
      'لم يعد هذا الطلب متاحًا. احصل على رمز جديد من الجهاز الجديد.';

  @override
  String get spacePairingKeyMismatch =>
      'رمز QR والطلب غير متطابقين. احصل على رمز جديد من الجهاز الجديد.';

  @override
  String get spaceRemoteStatusUnavailable => 'تعذّر تحميل حالة Connector';

  @override
  String get spaceRemoteNoPublishedServices => 'لا توجد خدمات مفعّلة';

  @override
  String get spaceRemoteServicesPublished => 'تم نشر خدمات المنزل';

  @override
  String get spaceRemotePublishedHint =>
      'جرّب خدمة منشورة من شبكة أخرى للتحقق من الوصول عن بُعد.';

  @override
  String get spaceRemoteSetupTitle => 'إعداد Connector';

  @override
  String get spaceRemoteInstallStepHint =>
      'ثبّت Connector وشغّله على جهاز يبقى قيد التشغيل في المنزل.';

  @override
  String get spaceRemoteBindStepHint =>
      'امسح رمز QR الذي يعرضه Connector أو أدخل رمز الإقران.';

  @override
  String get spaceRemotePublishStep => '3. انشر خدمة';

  @override
  String get spaceRemotePublishStepHint =>
      'في صفحة إدارة Connector، أضف الخدمات التي تريد مشاركتها وفعّلها، ثم حدّث هذه الصفحة.';

  @override
  String get spaceRemoteHowItWorks => 'كيفية عمل الوصول عن بُعد';

  @override
  String get spaceRemoteMediaAccess => 'الوصول إلى الوسائط';

  @override
  String get spaceRemoteMediaAccessHint =>
      'شغّل من مكتبتك كالمعتاد. يستخدم OpenPlayX اتصالًا مباشرًا عند توفره، وRelay للمصادر المنشورة عند الحاجة.';

  @override
  String get spaceRemoteServiceAccess => 'الوصول إلى API / MCP';

  @override
  String get spaceRemoteServiceAccessHint =>
      'للتحقّق من الاتصال، افتح إحدى خدمات MCP المنشورة من «الإعدادات»، ثم «الإضافات»، ثم «ملحقات MCP».';

  @override
  String get spaceRemoteOtherServices => 'خدمات منشورة أخرى';

  @override
  String get spaceRemoteConnectorStatus => 'حالة Connector';

  @override
  String get spaceRemoteNoRelayReport => 'لم يُبلَّغ عن أي اتصال Relay بعد.';

  @override
  String spaceRemoteLastRelayReport(String time) {
    return 'آخر تقرير من Relay $time';
  }

  @override
  String get diagTitle => 'التشخيص';

  @override
  String get diagHealth => 'سلامة النظام';

  @override
  String get diagChecking => 'جارٍ التحقق…';

  @override
  String diagIssues(int count) {
    return 'العناصر التي تتطلب الانتباه: $count';
  }

  @override
  String get diagNoIssues => 'لا توجد مشكلات في العناصر التي تم التحقق منها';

  @override
  String get diagNoVerifiedIssues => 'في انتظار نتائج تم التحقق منها';

  @override
  String diagLastChecked(String time) {
    return 'آخر فحص: $time';
  }

  @override
  String diagLastSync(String time) {
    return 'آخر محاولة مزامنة: $time';
  }

  @override
  String get diagPlaybackIssue => 'التشغيل والوصول';

  @override
  String get diagSources => 'مصادر الوسائط';

  @override
  String get diagSync => 'مزامنة المساحة';

  @override
  String get diagPlayerStorage => 'المشغّل والتخزين';

  @override
  String get diagExternal => 'الذكاء الاصطناعي والخدمات الخارجية';

  @override
  String get diagHealthy => 'سليم';

  @override
  String get diagAttention => 'يتطلب الانتباه';

  @override
  String get diagUnavailable => 'غير متاح';

  @override
  String get diagUnconfigured => 'لم يتم الإعداد';

  @override
  String get diagUnknown => 'غير معروف';

  @override
  String get diagRecorded => 'استنادًا إلى أحدث حالة متاحة لهذا الجهاز.';

  @override
  String get diagUnchecked => 'لم يتم التحقق من أحدث حالة.';

  @override
  String get diagTimeout =>
      'انتهت مهلة الفحص. حاول مرة أخرى أو راجع إعدادات الاتصال.';

  @override
  String get diagCheckFailed => 'تعذّر تحديد السبب من خلال الفحص.';

  @override
  String get diagAccessDenied =>
      'رُفض الوصول. راجع أذونات المصدر أو سجّل الدخول مرة أخرى.';

  @override
  String get diagFileMissing => 'لم يُعثر على الوسائط المطلوبة.';

  @override
  String get diagNoRoute => 'مسار الاتصال المطلوب غير متاح.';

  @override
  String get diagSyncPending =>
      'توجد على هذا الجهاز تغييرات في انتظار المزامنة.';

  @override
  String get diagSyncFailed => 'أبلغت آخر مزامنة عن مشكلة.';

  @override
  String get diagSpaceKey =>
      'افتح قفل المساحة على هذا الجهاز لمزامنة البيانات المحمية.';

  @override
  String get diagProfile => 'تعذّر تحميل إعدادات Relay أو انتهت صلاحيتها.';

  @override
  String get diagRelayConfigured =>
      'تم إعداد مسار Relay. لم يتم التحقق من إمكانية الوصول الفعلية.';

  @override
  String get diagPaymentIssue => 'أبلغ الاشتراك عن مشكلة في الدفع.';

  @override
  String get diagLowDisk => 'مساحة التخزين المتاحة على الجهاز منخفضة.';

  @override
  String get diagUnknownDisk =>
      'التشغيل مدعوم. تعذّرت قراءة سعة التخزين على هذا الجهاز.';

  @override
  String get diagUnsupportedPlayer =>
      'لا يتوفر محرك تشغيل مدعوم على هذا الجهاز.';

  @override
  String get diagFolderReachable =>
      'تمت قراءة مجلد المصدر بنجاح باستخدام أذوناتك الحالية.';

  @override
  String diagConfiguredCount(int count) {
    return 'تم إعداد: $count';
  }

  @override
  String diagPending(int count) {
    return 'تغييرات في انتظار المزامنة: $count';
  }

  @override
  String diagDisk(String amount) {
    return 'متاح على هذا الجهاز: $amount GB';
  }

  @override
  String diagQuota(String amount) {
    return 'المتبقي من حصة Relay: $amount GB';
  }

  @override
  String get diagSourceHint =>
      'يتوفر فحص المجلدات للمصادر المباشرة المدعومة. تستخدم المصادر البعيدة والسحابية أحدث حالة مسجّلة لها.';

  @override
  String get diagCheckFolder => 'التحقق';

  @override
  String get diagRetrySync => 'إعادة محاولة المزامنة';

  @override
  String get diagOpenSettings => 'فتح الإعدادات ذات الصلة';

  @override
  String get diagTechnical => 'التفاصيل التقنية';

  @override
  String get diagReport => 'التقرير والملاحظات';

  @override
  String get diagReportHint => 'معاينة تقرير التشخيص أو نسخه أو إرفاقه.';

  @override
  String get diagReportPreview => 'معاينة التقرير';

  @override
  String get diagPrivacy =>
      'يتضمن التقرير نتائج الفحص وأوقاتها. ولا يتضمن أسماء المصادر أو المسارات أو العناوين أو بيانات الاعتماد أو محتوى الوسائط.';

  @override
  String get diagEnvironment => 'تضمين إصدار التطبيق وإصدار نظام التشغيل';

  @override
  String get diagSaveReport => 'حفظ تقرير JSON';

  @override
  String get diagExportFailed => 'تعذّر تصدير التقرير. حاول مرة أخرى.';

  @override
  String get diagFeedbackPrivacy =>
      'يرسل OpenPlayX رسالتك وأي تقرير محدّد عند اختيار «إرسال». لا تذكر معلومات خاصة في رسالتك.';

  @override
  String get diagReproSteps => 'خطوات إعادة إظهار المشكلة (اختياري)';

  @override
  String get diagAttach => 'إرفاق تقرير التشخيص';

  @override
  String diagLastObserved(String time) {
    return 'آخر تقرير من Relay: $time';
  }

  @override
  String get diagConnectorReported =>
      'أبلغ Connector عن عقدة Relay. لم يتم التحقق من إمكانية الوصول الفعلية.';

  @override
  String get diagRecheckMedia => 'إعادة فحص هذه الوسائط';

  @override
  String get diagRetryPlayback => 'الرجوع وإعادة محاولة التشغيل';

  @override
  String get diagMediaAccess => 'الوصول إلى الملفات';

  @override
  String get diagDirectPath => 'المسار المباشر';

  @override
  String get diagRelayPath => 'مسار Relay';

  @override
  String get diagDecoder => 'فك الترميز';

  @override
  String get diagFileReachable =>
      'أدرج المصدر هذا العنصر أو فتح الجهاز الملف المحلي.';

  @override
  String get diagDirectReachable =>
      'استجابت نقطة النهاية المباشرة وتطابقت هويتها مع الهوية المقترنة.';

  @override
  String get diagDirectUnavailable =>
      'تعذّر التحقق من نقطة النهاية المباشرة من هذا الجهاز.';

  @override
  String get diagRelayEntryReachable =>
      'اجتاز مدخل Relay فحص TLS. لا يزال يلزم التحقق من الوصول إلى الوسائط.';

  @override
  String get diagRelayEntryUnavailable =>
      'تعذّر الوصول إلى مدخل Relay أو التحقق منه.';

  @override
  String get diagConnectorRecent =>
      'أبلغ Connector مؤخرًا عن عقدة Relay الخاصة به.';

  @override
  String get diagConnectorStale =>
      'لم يُبلغ أحد أجهزة Connector عن عقدة Relay الخاصة به مؤخرًا. تحقق من الخادم إذا تأثر التشغيل.';

  @override
  String get diagSyncConflict =>
      'يتعارض تغيير في الإعدادات مع تغيير آخر. راجعه في مزامنة المساحة.';

  @override
  String get diagCodecUnverified =>
      'لا يمكن التحقق من توافق برنامج الترميز إلا بفتح الوسائط في المشغّل.';

  @override
  String get diagCompatibilityTried =>
      'جرّب المشغّل بالفعل محرك فك ترميز ثانيًا.';

  @override
  String get diagProtectedMedia =>
      'تتطلب هذه الوسائط قرصًا صوتيًا أو تستخدم حماية نسخ غير مدعومة.';

  @override
  String get diagExternalVerified =>
      'أكّد دليل النماذج أو قائمة الأدوات توفر الإمكانية المُعدّة.';

  @override
  String get diagExternalIncompatible =>
      'استجابت الخدمة، لكن دليل النماذج أو قائمة الأدوات لا يطابق الإعدادات.';

  @override
  String get diagNetworkUnavailable =>
      'تعذّر الوصول إلى المصدر عبر الاتصال الحالي.';

  @override
  String get diagCodecs => 'برامج الترميز المكتشفة';

  @override
  String get diagCodecIdentified =>
      'حُدّدت برامج الترميز هذه من بيانات الملف الوصفية. لا يزال على محرك التشغيل التحقق من إمكانية فك الترميز.';

  @override
  String get remotePlatformForgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get remotePlatformForgotPasswordHelp =>
      'إعادة ضبط كلمة المرور داخل التطبيق غير متاحة بعد. إذا ربطت حساب Google أو Apple، فسجّل الدخول من خلاله. لاستعادة مساحة، يمكنك أيضًا الانضمام من جهاز آخر أو استخدام كلمة مرور المساحة أو مفتاح الاسترداد.';

  @override
  String get remotePlatformEmailAlreadyRegistered =>
      'هذا البريد الإلكتروني مسجّل بالفعل. يمكنك الانتقال مباشرةً إلى تسجيل الدخول.';

  @override
  String get remotePlatformSwitchToLogin => 'الانتقال إلى تسجيل الدخول';

  @override
  String get syncFailureUnavailable =>
      'تعذّر الوصول إلى خدمة المزامنة حاليًا. تحقق من الشبكة وحاول مرة أخرى. تبقى البيانات المخزّنة مؤقتًا على هذا الجهاز.';

  @override
  String get syncFailureNetwork =>
      'فشل اتصال الشبكة أثناء المزامنة. تحقق من الشبكة وحاول مرة أخرى.';

  @override
  String get syncFailureStorageFull =>
      'مساحة التخزين ممتلئة، لذا لا يمكن مزامنة التغييرات الجديدة حاليًا. تُحفظ التغييرات على هذا الجهاز وتتم مزامنتها تلقائيًا عند توفر سعة.';

  @override
  String get syncFailureAuth =>
      'انتهت جلسة المزامنة أو تحتاج إلى تحقق. سجّل الدخول أو أعد التحقق من هذا الجهاز.';

  @override
  String get syncContinueLocal => 'المتابعة بالوسائط المحلية / المخزّنة مؤقتًا';

  @override
  String get spaceNotJoinedStatus => 'لم تنضم إلى مساحة';

  @override
  String get pairingApproveAdminRequired =>
      'يمكن لمسؤول المساحة فقط إضافة الأجهزة. وافق من جهاز مسؤول أو اطلب المساعدة من مسؤول المساحة.';

  @override
  String get pairingScanUnsupportedTv =>
      'مسح رمز QR غير متاح على أجهزة التلفزيون. أدخل رمز الإقران يدويًا أدناه.';

  @override
  String get pairingScanUnsupportedPlatform =>
      'مسح رمز QR غير مدعوم على هذه المنصة. أدخل رمز الإقران يدويًا أدناه.';

  @override
  String get pairingScanErrorPermission =>
      'رُفض إذن الكاميرا. اسمح بالوصول إليها في إعدادات النظام، أو استخدم «مسح رمز QR من الصور» أدناه، أو ارجع لإدخال رمز الإقران يدويًا.';

  @override
  String get pairingScanErrorUnsupported =>
      'لم يُعثر على كاميرا قابلة للاستخدام على هذا الجهاز أو المحاكي. استخدم «مسح رمز QR من الصور» أدناه، أو ارجع لإدخال رمز الإقران يدويًا.';

  @override
  String get pairingScanBackToManual => 'الرجوع لإدخال الرمز يدويًا';

  @override
  String get syncCoverageSummaryAutoTitle => 'تتم مزامنته تلقائيًا';

  @override
  String get syncCoverageSummaryAutoBody =>
      'المشاركات الشبكية وخوادم الوسائط (Jellyfin وEmby وPlex): إعدادات الاتصال وبيانات الاعتماد المشفّرة وفهرس المكتبة وسجل المشاهدة ضمن مجموعة المشاهدة نفسها.';

  @override
  String get syncCoverageSummaryReloginTitle =>
      'سجّل الدخول مجددًا على كل جهاز';

  @override
  String get syncCoverageSummaryReloginBody =>
      'تتم مزامنة إعدادات الحساب والمجلد لخدمات التخزين السحابي، أما إذن تسجيل الدخول فيبقى خاصًا بكل جهاز.';

  @override
  String get syncCoverageSummaryLocalTitle => 'يبقى على هذا الجهاز فقط';

  @override
  String get syncCoverageSummaryLocalBody =>
      'لا تُرفع المجلدات والملفات المحلية على هذا الجهاز ولا تتم مزامنتها أبدًا.';

  @override
  String get syncCoverageDetailsTitle => 'جدول المزامنة الكامل والتفاصيل';

  @override
  String get syncSpaceRolesPending => 'بانتظار تأكيد المزامنة';

  @override
  String get spaceRemotePlainIntro =>
      'ادخل إلى مكتبة الوسائط في منزلك وشاهد محتواها وأنت خارجه. اتبع خطوات الإعداد أدناه لربط خادمك المنزلي.';

  @override
  String get spaceRemoteStepDone => 'تم';

  @override
  String get spaceRemoteStepPending => 'لم يكتمل';

  @override
  String get spaceRemoteBindDoneHint =>
      'تم الربط بهذه المساحة. يمكنك ربط Connector آخر عند الحاجة.';

  @override
  String get removeSource => 'إزالة المصدر';

  @override
  String removeSourceTitle(String name) {
    return 'هل تريد إزالة المصدر «$name»؟';
  }

  @override
  String get removeSourceWillClearTitle => 'تُزال من OpenPlayX';

  @override
  String get removeSourceWillKeepTitle => 'ملفاتك تبقى بأمان';

  @override
  String removeSourceClearConnectionItems(int fileSources) {
    String _temp0 = intl.Intl.pluralLogic(
      fileSources,
      locale: localeName,
      other:
          'بيانات الاتصال وتسجيل الدخول المحفوظة وسجلات المكتبة لـ $fileSources مجلد.',
      many:
          'بيانات الاتصال وتسجيل الدخول المحفوظة وسجلات المكتبة لـ $fileSources مجلدًا.',
      few:
          'بيانات الاتصال وتسجيل الدخول المحفوظة وسجلات المكتبة لـ $fileSources مجلدات.',
      two: 'بيانات الاتصال وتسجيل الدخول المحفوظة وسجلات المكتبة لمجلدين.',
      one: 'بيانات الاتصال وتسجيل الدخول المحفوظة وسجلات المكتبة لمجلد واحد.',
      zero: 'بيانات الاتصال وتسجيل الدخول المحفوظة.',
    );
    return '$_temp0';
  }

  @override
  String removeSourceActiveWorkNote(int playing, int running) {
    return 'سيستمر التشغيل ($playing) والمهام ($running) الجارية حتى تكتمل.';
  }

  @override
  String removeSourceClearFileSourceItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سجلات المكتبة وتقدّم المشاهدة لـ $count عنصر.',
      many: 'سجلات المكتبة وتقدّم المشاهدة لـ $count عنصرًا.',
      few: 'سجلات المكتبة وتقدّم المشاهدة لـ $count عناصر.',
      two: 'سجلات المكتبة وتقدّم المشاهدة لعنصرين.',
      one: 'سجل المكتبة وتقدّم المشاهدة لعنصر واحد.',
      zero: 'سجلات المكتبة لهذا المجلد.',
    );
    return '$_temp0';
  }

  @override
  String get removeSourceKeepFilesDetail =>
      'لن يتم حذف أو تعديل ملفات الوسائط الأصلية.';

  @override
  String get sourceCommonSection => 'المصادر الشائعة';

  @override
  String get scopeOverlapTitle => 'تداخل في نطاق المجلدات';

  @override
  String scopeOverlapExact(String name, String path) {
    return 'تمت إضافته بالفعل باسم «$name» ($path).';
  }

  @override
  String scopeOverlapCoveredBy(String name, String path) {
    return 'مشمول بالفعل في المجلد الأعلى «$name» ($path).';
  }

  @override
  String scopeOverlapCovers(String name, String path) {
    return 'يحتوي على المجلد الفرعي «$name» المضاف بالفعل ($path).';
  }

  @override
  String scopeOverlapMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'و$count مجلد متداخل آخر',
      many: 'و$count مجلدًا متداخلًا آخر',
      few: 'و$count مجلدات متداخلة أخرى',
      two: 'ومجلدان متداخلان آخران',
      one: 'ومجلد متداخل آخر',
    );
    return '$_temp0';
  }

  @override
  String get scopeOverlapReuse => 'استخدام المجلد الموجود';

  @override
  String get scopeOverlapAdjust => 'تعديل الاختيار';

  @override
  String get scopeOverlapContinue => 'الاستيراد على أي حال';

  @override
  String get scanProgressTitle => 'جارٍ فحص المجلد';

  @override
  String get scanProgressDoneTitle => 'اكتمل الفحص';

  @override
  String get scanProgressFailedTitle => 'فشل الفحص';

  @override
  String get scanProgressScanningHint =>
      'تظهر الفيديوهات فور العثور عليها. يمكنك بدء التصفّح الآن أو المتابعة في الخلفية.';

  @override
  String get scanProgressDoneEmptyHint =>
      'لم يُعثر على ملفات فيديو مدعومة في هذا المجلد بعد.';

  @override
  String get scanProgressStartBrowsing => 'بدء التصفح';

  @override
  String get scanProgressContinueInBackground => 'المتابعة في الخلفية';

  @override
  String get localChangeFolder => 'تغيير المجلد';

  @override
  String get localSelectedFolderLabel => 'المجلد المحدّد';

  @override
  String get localFolderPickCancelled =>
      'تم إلغاء اختيار المجلد. اضغط أعلاه لاختيار مجلد.';

  @override
  String get localFolderPermissionDenied =>
      'رُفض الإذن بالوصول إلى هذا المجلد. اسمح بالوصول إلى وحدة التخزين في إعدادات النظام، ثم حاول مرة أخرى.';

  @override
  String get localFolderNoVideos =>
      'لم يُعثر على ملفات فيديو مدعومة في هذا المجلد. يمكنك اختيار مجلد آخر أو إضافة فيديوهات لاحقًا.';

  @override
  String get cloudSignInHelpOneDrive =>
      'وصول للقراءة فقط. اختر المجلد الجذر أدناه. لقطع اتصال OneDrive بالكامل، أزل هذا التطبيق أيضًا من أذونات حساب Microsoft.';

  @override
  String get cloudSignInHelpGoogleDrive =>
      'وصول للقراءة فقط إلى Google Drive. اختر المجلد الجذر أدناه بعد تسجيل الدخول. لإلغاء الوصول بالكامل، أزل هذا التطبيق أيضًا من أذونات حساب Google.';

  @override
  String get cloudSignInHelpDropbox =>
      'وصول للقراءة فقط إلى Dropbox. اختر المجلد الجذر أدناه بعد تسجيل الدخول. لإلغاء الوصول بالكامل، أزل هذا التطبيق أيضًا من إعدادات التطبيقات المتصلة في Dropbox.';

  @override
  String get cloudDisconnectHelpOneDrive =>
      'يزيل هذا المصدر وسجلاته في المكتبة وتسجيل الدخول المحفوظ على هذا الجهاز. يتوقف التشغيل الجاري منه، وتبقى ملفاتك في التخزين السحابي كما هي. لإلغاء الإذن، أزل هذا التطبيق أيضًا من أذونات حساب Microsoft.';

  @override
  String get cloudDisconnectHelpGoogleDrive =>
      'يزيل هذا المصدر وسجلاته في المكتبة وتسجيل الدخول المحفوظ على هذا الجهاز. يتوقف التشغيل الجاري منه، وتبقى ملفاتك في التخزين السحابي كما هي. لإلغاء الإذن، أزل هذا التطبيق أيضًا من أذونات حساب Google.';

  @override
  String get cloudDisconnectHelpDropbox =>
      'يزيل هذا المصدر وسجلاته في المكتبة وتسجيل الدخول المحفوظ على هذا الجهاز. يتوقف التشغيل الجاري منه، وتبقى ملفاتك في التخزين السحابي كما هي. لإلغاء الإذن، أزل هذا التطبيق أيضًا من إعدادات التطبيقات المتصلة في Dropbox.';

  @override
  String get cloudAuthStatusUnauthorized => 'غير مصرّح';

  @override
  String get cloudAuthStatusAuthorizing => 'جارٍ التفويض…';

  @override
  String get cloudAuthStatusAuthorized => 'تم التفويض';

  @override
  String get cloudAuthStatusExpired => 'انتهت صلاحية التفويض أو أُلغي';

  @override
  String get cloudReauthorizeAction => 'إعادة التفويض';

  @override
  String cloudAuthorizedAccount(String account) {
    return 'الحساب: $account';
  }

  @override
  String get cloudFolderSelectPrompt =>
      'اكتمل التفويض. اختر مجلدًا أدناه لتقييد الوصول، أو احفظ الآن لاستخدام جميع الملفات.';

  @override
  String get cloudUseAllFiles => 'استخدام جميع الملفات (المجلد الجذر)';

  @override
  String get webdavPresetRequiredAccountHelp =>
      'مطلوب. أدخل حساب خدمة WebDAV هذه.';

  @override
  String get webdavPresetRequiredPasswordHelp =>
      'مطلوب. أدخل كلمة مرور تطبيق WebDAV.';

  @override
  String webdavPresetUrlExample(String url) {
    return 'مثال على عنوان URL: $url';
  }

  @override
  String get webdavPresetCredentialsRequired =>
      'أدخل اسم مستخدم WebDAV وكلمة المرور.';

  @override
  String get s3AccessModeLabel => 'طريقة الوصول';

  @override
  String get s3ModeCredentials => 'بيانات الاعتماد';

  @override
  String get s3ModePublic => 'الوصول العام';

  @override
  String get s3ModeCredentialsHelp =>
      'يلزم Access Key ID وSecret Access Key لتوقيع الطلبات.';

  @override
  String get s3ModePublicHelp =>
      'للحاويات المتاحة للقراءة العامة. لا يلزم إدخال مفاتيح وصول ولا تُرسل.';

  @override
  String get s3AccessKeyHelp => 'مطلوب. يحدّد حساب S3 أو مستخدم IAM.';

  @override
  String get s3SecretKeyHelp =>
      'مفتاح الوصول الخاص المستخدم لتوقيع الطلبات (مطلوب).';

  @override
  String get s3AccessKeyRequired => 'أدخل Access Key ID.';

  @override
  String get s3SecretKeyRequired => 'أدخل Secret Access Key.';

  @override
  String get plexSignedInAccount => 'حساب Plex المسجّل الدخول';

  @override
  String get plexConnectDisabledSignIn =>
      'سجّل الدخول إلى حساب Plex أولًا لتتمكن من الاتصال.';

  @override
  String get plexConnectDisabledSelectServer =>
      'اختر خادم Plex أعلاه لتتمكن من الاتصال.';

  @override
  String get plUnmute => 'إلغاء كتم الصوت';

  @override
  String get plErrorNetworkTitle => 'فشل الاتصال بالشبكة';

  @override
  String get plErrorNetworkHint =>
      'تحقق من الشبكة أو الاتصال بالخادم وحاول مرة أخرى.';

  @override
  String get plErrorAuthTitle => 'انتهت صلاحية تسجيل الدخول أو رُفض الوصول';

  @override
  String get plErrorAuthHint =>
      'سجّل الدخول إلى هذا المصدر مرة أخرى أو تحقق من أذونات الملف.';

  @override
  String get plErrorNotFoundTitle => 'الملف غير موجود';

  @override
  String get plErrorNotFoundHint =>
      'ربما نُقل الملف أو أُعيدت تسميته أو حُذف. ارجع لاختيار مصدر آخر.';

  @override
  String get plErrorFormatTitle => 'التنسيق أو برنامج الترميز غير مدعوم';

  @override
  String get plErrorFormatHint =>
      'تعذّر على هذا المشغّل فك ترميز تنسيق الفيديو. جرّب نسخة أخرى أو شغّل التشخيص.';

  @override
  String get plErrorFallbackHint =>
      'يمكنك إعادة محاولة التشغيل، أو العودة إلى التفاصيل لتبديل المصدر، أو تشغيل التشخيص.';

  @override
  String get plErrorBackToDetail => 'العودة إلى التفاصيل';

  @override
  String get extVideoSearchEntry => 'البحث الخارجي عن الفيديو';

  @override
  String get extDownloadTasksTitle => 'مهام تنزيل الفيديو';

  @override
  String get extDownloadTasksEmpty => 'لا توجد مهام تنزيل فيديو بعد.';

  @override
  String get extCreateDownloadTask => 'إنشاء مهمة تنزيل';

  @override
  String get extTransferAwaitingPath =>
      'اكتمل النقل، وفي انتظار مسار يمكن الوصول إليه';

  @override
  String get extTransferPlayNow => 'تشغيل الآن';

  @override
  String get extTransferAddToLibrary => 'إضافة إلى المكتبة';

  @override
  String get extTransferViewDetails => 'التفاصيل';

  @override
  String get extTransferTargetSource => 'المصدر الهدف';

  @override
  String get extTransferTargetFolder => 'المجلد الهدف';

  @override
  String extTransferLeftover(String path) {
    return 'بقي ملف غير مكتمل على الخادم: $path';
  }

  @override
  String get aiStageConnecting => 'جارٍ الاتصال';

  @override
  String get aiStageDownloading => 'جارٍ التنزيل';

  @override
  String get aiStageWriting => 'جارٍ الكتابة';

  @override
  String get aiStageComplete => 'اكتمل';

  @override
  String get assistantAdvancedSettingsHint =>
      'يُعدّ نموذج المحادثة وتحويل الصوت إلى نص كلٌّ على حدة.';

  @override
  String get advancedModeCloud => 'الحالي: خدمة سحابية';

  @override
  String advancedModeCustom(String model) {
    return 'الحالي: واجهة API مخصّصة · $model';
  }

  @override
  String get aiTabCustomApi => 'واجهة API مخصّصة';

  @override
  String get aiEnableCustomApi => 'تفعيل واجهة API المخصّصة';

  @override
  String get aiSettingsApplied => 'تم الحفظ والتفعيل.';

  @override
  String get statusBuiltInSupported => 'مدمج';

  @override
  String get statusInstanceConfigured => 'تم إعداد الاتصال';

  @override
  String get statusNoInstanceConfigured => 'لا يوجد اتصال';

  @override
  String get statusCurrentlyAvailable => 'متاح الآن';

  @override
  String get plgLocalModelNotInstalled => 'النموذج المحلي غير مثبّت';

  @override
  String get plgInstallOrConfigure => 'تثبيت / إعداد';

  @override
  String get asrProtocolOpenAiHint =>
      'مطلوب: عنوان URL للخدمة والنموذج. يُستخدم المسار ‎/audio/transcriptions (رمز الوصول اختياري للخوادم المستضافة ذاتيًا).';

  @override
  String get asrProtocolOpenPlayXHint =>
      'مطلوب: عنوان URL للخدمة والنموذج. تُستخدم واجهتا OpenPlayX ‎/v1/capabilities و‎/v1/transcription-jobs.';

  @override
  String get asrServiceModelRequired => 'أدخل اسم النموذج.';

  @override
  String get asrServiceLanguageInvalid =>
      'أدخل auto أو رمز لغة من حرفين أو 3 أحرف (مثل zh أو en).';

  @override
  String get asrServiceTestOk =>
      'نجح اختبار الاتصال. اضغط على «حفظ» لتطبيق الإعدادات.';

  @override
  String get asrServiceTestUnauthorized =>
      'فشلت المصادقة. تحقّق من رمز الوصول.';

  @override
  String get asrServiceTestModelMissing =>
      'تم الاتصال، لكن النموذج المحدّد غير متاح في هذه الخدمة.';

  @override
  String get asrServiceTestUnreachable =>
      'تعذّر الوصول إلى الخدمة. تحقق من عنوان URL والشبكة.';

  @override
  String get asrServiceTestTimeout =>
      'انتهت مهلة الاتصال. حاول مرة أخرى لاحقًا.';

  @override
  String get asrServiceTestTlsFailed => 'فشل التحقق من شهادة TLS.';

  @override
  String get asrServiceTestFailed =>
      'فشل اختبار الاتصال. تحقق من البروتوكول وعنوان URL وبيانات الاعتماد.';

  @override
  String get asrModeReady => 'جاهز';

  @override
  String get asrModeNeedDownload => 'يلزم تنزيل النموذج';

  @override
  String get asrModeNeedConfig => 'يلزم إعداد الخدمة';

  @override
  String get pluginSetupSteps => 'خطوات الإعداد';

  @override
  String get tmdbGoogleSignIn => '1. سجّل الدخول إلى TMDB باستخدام Google';

  @override
  String get tmdbGoogleSignInHint =>
      'سجّل الدخول في متصفحك، ثم عُد إلى هنا. تخطَّ هذه الخطوة إذا سبق لك تسجيل الدخول.';

  @override
  String get tmdbRequestToken => '2. اطلب الرمز وانسخه';

  @override
  String get tmdbRequestTokenHint =>
      'افتح إعدادات API في TMDB وانسخ API Read Access Token عند توفره.';

  @override
  String get tmdbPasteToken => '3. الصق الرمز وتحقق منه';

  @override
  String get tmdbPasteTokenHint =>
      'الصقه في حقل «رمز وصول TMDB للقراءة» أعلاه، ثم اختر «التحقق والحفظ».';

  @override
  String get tmdbTabCustomToken => 'رمز مخصّص (اتصال مباشر)';

  @override
  String get tmdbEnableCustomToken => 'تفعيل الرمز المخصّص';

  @override
  String get followSystemOrientationDescription =>
      'عند الإيقاف، يبقى التشغيل على اتجاه الشاشة الحالي بدلًا من التدوير التلقائي، ويظل بإمكانك التدوير يدويًا في المشغّل. يسري التغيير فورًا (يستمر التدوير اليدوي طوال التشغيل الحالي).';

  @override
  String get videoCacheEmptyHint =>
      'لا توجد بيانات فيديو مخزّنة مؤقتًا لمسحها.';

  @override
  String videoCacheClearedDetail(String freed, String remaining) {
    return 'تحرّر $freed، وتبقّى $remaining.';
  }

  @override
  String get subtitleDefaultLanguageDescription =>
      'يؤثر هذا الخيار فقط في الاختيار التلقائي للترجمة النصية، وهو مستقل عن لغة واجهة التطبيق. يتبع خيار «النظام» لغة الجهاز. عند عدم العثور على لغة مطابقة، يُختار المسار الإلزامي أو الافتراضي إن وُجد، وإلا تتوقف الترجمة النصية.';

  @override
  String get subtitleSizePreviewLabel => 'معاينة';

  @override
  String get subtitleSizePreviewSample => 'معاينة الترجمة النصية';

  @override
  String get updateAppTitle => 'تحديثات التطبيق';

  @override
  String get updateNotChecked => 'اضغط للتحقق من وجود إصدارات جديدة.';

  @override
  String get userFeedbackContextTitle => 'سياق التشخيص';

  @override
  String get userFeedbackDraftRestored =>
      'تم الاحتفاظ بالمسودة. ستُمسح بعد الإرسال.';

  @override
  String get diagHealthyWithOthers =>
      'العناصر التي تم فحصها سليمة، وبعض العناصر لم تُفحص أو لم تُعدّ.';

  @override
  String get diagNoCheckedItems =>
      'لا توجد عناصر تم التحقق من سلامتها بعد، وبعض العناصر لم تُفحص أو لم تُعدّ.';

  @override
  String diagCountHealthy(int count) {
    return 'سليم · $count';
  }

  @override
  String diagCountIssues(int count) {
    return 'مشكلات · $count';
  }

  @override
  String diagCountUnknown(int count) {
    return 'لم يُفحص · $count';
  }

  @override
  String diagCountUnconfigured(int count) {
    return 'غير مُعدّ · $count';
  }

  @override
  String get diagVerifyAllSources => 'التحقق من جميع المصادر';

  @override
  String diagVerifyingSourcesProgress(int completed, int total) {
    return 'جارٍ التحقق $completed/$total…';
  }

  @override
  String get diagExternalServices => 'الخدمات الخارجية المُعدّة';

  @override
  String get remotePlatformLoginOrRegister =>
      'تسجيل الدخول أو إنشاء حساب بالبريد الإلكتروني';

  @override
  String get remotePlatformNetworkRetry =>
      'الشبكة غير متاحة. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String syncSpaceExpiresIn(String remaining) {
    return 'تنتهي صلاحية الرمز بعد $remaining. لا تُشارك أي بيانات حتى يوافق جهاز موجود.';
  }

  @override
  String get syncSpaceExpiresFallback =>
      'رمز الإقران صالح لمدة محدودة. لا تُشارك أي بيانات حتى يوافق جهاز موجود.';

  @override
  String get welcomeSyncRecoveryTitle => 'استئناف مزامنة المساحة';

  @override
  String get welcomeSyncRecoveryAction => 'إعادة محاولة استعادة المزامنة';

  @override
  String get spacePasswordSpaceIdRequired => 'يرجى إدخال معرّف المساحة.';

  @override
  String get sourceVerifyAction => 'التحقق';

  @override
  String get sourceRepairAction => 'إصلاح';

  @override
  String get browseFullPathTitle => 'المسار الكامل';

  @override
  String get browseViewFullPath => 'عرض المسار الكامل';

  @override
  String get savedConnectionIndexOnlyHelp =>
      'اختر اتصالًا محفوظًا لاختيار مجلد. ينشئ الفحص فهرسًا فقط، ولا ينزّل ملفاتك أو يعدّلها.';

  @override
  String scanScopeCurrentTarget(String path) {
    return 'المسار الهدف: $path';
  }

  @override
  String get smbUnsupportedPortInline =>
      'لا يُدعم حاليًا سوى منفذ SMB القياسي 445. أزل المنفذ المخصّص، مثل 192.168.1.10 أو smb://192.168.1.10/Movies.';

  @override
  String get remoteRelayLastCheck => 'فحص حالة Relay';

  @override
  String remoteRelayLastCheckedAt(String time) {
    return 'آخر فحص: $time';
  }

  @override
  String get remoteRelayNotChecked =>
      'لم يتم الفحص بعد. حدّث للتحقق من حالة Relay.';

  @override
  String get remoteRelayUnconfigured => 'لم يتم إعداد Relay لهذه المساحة.';

  @override
  String get remoteRelayCheckFailed => 'فشل الفحص. حدّث للمحاولة مرة أخرى.';

  @override
  String billingRelayRemaining(String amount) {
    return 'متبقٍ $amount GB';
  }

  @override
  String get homeSyncOfflineLocalEmpty =>
      'المزامنة غير متاحة حاليًا. تم الاحتفاظ بإعدادات مساحتك، ويمكنك فتح ملف فيديو محلي لتشغيله.';

  @override
  String get librarySearchNoResultsHint =>
      'جرّب كلمة بحث أخرى، أو امسح البحث لتصفّح مكتبتك.';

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
  String get detailPlayFromBeginning => 'تشغيل من البداية';

  @override
  String get extDownloadConfirmTitle => 'تأكيد مهمة التنزيل';

  @override
  String get extDownloadTargetVideo => 'الفيديو الهدف';

  @override
  String get extDownloadSummary => 'ملخص المهمة';

  @override
  String get extDownloadSubmit => 'بدء التنزيل';

  @override
  String get extDownloadCreateFailed =>
      'تعذّر إنشاء مهمة التنزيل. تحقق من الإعدادات وحاول مرة أخرى.';

  @override
  String get extStatusNeedsAuth => 'يلزم التفويض';

  @override
  String get extStatusConnectFailed => 'فشل الاتصال';

  @override
  String get extStatusUnknown => 'الحالة غير معروفة';

  @override
  String get aiToolsExpandDetails =>
      'إظهار التفاصيل المتقدمة لأدوات الذكاء الاصطناعي';

  @override
  String get aiToolsCollapseDetails =>
      'إخفاء التفاصيل المتقدمة لأدوات الذكاء الاصطناعي';

  @override
  String detailViewAllSeasonEpisodes(String season, int count) {
    return 'عرض كل حلقات $season ($count)';
  }

  @override
  String get aiTestBeforeSaveHint =>
      'يمكنك اختبار الاتصال أولًا. لا يحفظ الاختبار الإعدادات تلقائيًا، فاضغط على «حفظ» للتطبيق.';

  @override
  String get statusConnectionUnverified => 'لم يتم التحقق من الاتصال';

  @override
  String get diagSourceNotVerified =>
      'لم يتم التحقق بعد · اضغط على «التحقق» لفحص الاتصال';

  @override
  String get diagSourceNotVerifiedRemote =>
      'لم يتم التحقق بعد · تُسجَّل نتيجة المصادر البعيدة والسحابية عند الوصول التالي';

  @override
  String get diagSourceLastOk =>
      'نجح آخر وصول · لم تتم إعادة التحقق في هذه الجلسة';

  @override
  String get diagSourceLastFailed =>
      'فشل آخر اتصال · اضغط على «التحقق» لإعادة الفحص';

  @override
  String diagBatchVerifySummary(int healthy, int issues) {
    return 'آخر فحص جماعي: السليمة $healthy، وذات المشكلات $issues';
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
  String get plPrefNormalizeLoudness => 'موازنة مستوى الصوت تلقائيًا';

  @override
  String get plPrefNormalizeLoudnessHint =>
      'تقرّب جهارة المسارات الصوتية المدعومة من بعضها بعد تحليلها.';

  @override
  String get plVolumeLeveling => 'موازنة مستوى الصوت';

  @override
  String get plVolumeLevelingStandard => 'قياسي';

  @override
  String get plVolumeLevelingStrong => 'قوي';

  @override
  String get plVolumeLevelingHint =>
      'يرفع الحوارات الهادئة ويخفف المؤثرات الصاخبة المفاجئة للمشاهدة الليلية. يتوقف تلقائيًا للموسيقى وتمرير الصوت المباشر.';

  @override
  String get plVolumeLevelingBypassed =>
      'متوقف مؤقتًا للموسيقى أو تمرير الصوت المباشر.';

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
      'يُعاد ضبط إعدادات التحكم في التشغيل في هذه الصفحة فقط. لا تتغير الترجمة النصية ولا الإعدادات الأخرى.';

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
      'لفيديو SDR. يستهلك رفع الدقة بطارية أكبر. يُستخدم وضع أخف إذا لم يكن التشغيل سلسًا.';

  @override
  String get plEnhancementHintTv =>
      'لفيديو SDR. يُستخدم وضع أخف إذا لم يكن التشغيل سلسًا.';

  @override
  String get plEnhancementOffNote => 'الصورة الأصلية';

  @override
  String get plEnhancementStandardNote => 'صورة أوضح وتدرّج ألوان أنعم';

  @override
  String get plEnhancementMovieNote => 'أفلام ومسلسلات منخفضة الدقة بوضوح أكبر';

  @override
  String get plEnhancementAnimeNote => 'خطوط أوضح، مناسب للرسوم المتحركة';

  @override
  String get plEnhancementInUse => 'قيد الاستخدام';

  @override
  String get plEnhancementHdr => 'هذا فيديو HDR، وتُعرض صورته الأصلية.';

  @override
  String plEnhancementTooSlow(String mode) {
    return 'يُستخدم «$mode» لأن التشغيل لم يكن سلسًا. اختر مرة أخرى لإعادة المحاولة.';
  }

  @override
  String get plEnhancementTooSlowOff =>
      'تم الإيقاف لأن التشغيل لم يكن سلسًا. اختر مرة أخرى لإعادة المحاولة.';

  @override
  String plEnhancementLowered(String mode) {
    return 'التشغيل غير سلس. تحسين الصورة الآن: «$mode»';
  }

  @override
  String get plEnhancementLoweredOff =>
      'التشغيل غير سلس. تم إيقاف تحسين الصورة';

  @override
  String plEnhancementReduced(String chosen, String active) {
    return '$chosen، خُفّض إلى $active';
  }

  @override
  String get plEnhancementUnsupported => 'غير متاح لهذا الفيديو';

  @override
  String get plEnhancementNoGpu => 'يتطلب تسريع الرسومات';

  @override
  String get plHighlights => 'إبراز HDR';

  @override
  String get plHighlightsHint =>
      'يعرض المصابيح والشمس والانعكاسات في فيديو SDR بسطوع أعلى. يكون التأثير أضعف عند رفع سطوع الشاشة، ويستهلك بطارية أكبر.';

  @override
  String get plSmoothMotion => 'حركة سلسة';

  @override
  String get plSmoothMotionHint =>
      'يجعل الحركة أكثر سلاسة في مقاطع 24 و30 إطارًا في الثانية دون زيادة الوضوح. قد تظهر عيوب في المشاهد السريعة، ويستهلك طاقة أكثر.';

  @override
  String get plSmoothMotionDownload => 'هل تريد تنزيل نموذج الحركة السلسة؟';

  @override
  String plSmoothMotionDownloadMessage(String size) {
    return 'الحجم $size، يُنزَّل مرة واحدة ثم يعمل دون اتصال.';
  }

  @override
  String get plSmoothMotionDownloadConfirm => 'تنزيل وتشغيل';

  @override
  String plSmoothMotionDownloading(String percent) {
    return 'جارٍ التنزيل $percent%';
  }

  @override
  String get plSmoothMotionCancelHint => 'انقر لإلغاء التنزيل.';

  @override
  String get plSmoothMotionStarting => 'جارٍ البدء';

  @override
  String get plSmoothMotionNotNeeded => 'غير لازم لهذا الفيديو';

  @override
  String get plSmoothMotionPaused => 'متوقف مؤقتًا أثناء التشغيل السريع';

  @override
  String get plSmoothMotionUnsupported => 'غير متاح لهذا الفيديو';

  @override
  String get plSmoothMotionTooSlow => 'متوقف مؤقتًا: الجهاز بطيء جدًا';

  @override
  String get plSmoothMotionFailed => 'تعذّر البدء';

  @override
  String get plSmoothMotionModel => 'نموذج الحركة السلسة';

  @override
  String get plSmoothMotionModelRemove =>
      'سيؤدي هذا إلى إيقاف الحركة السلسة. وعند تشغيلها مجددًا سيُنزَّل النموذج من جديد.';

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
      'الصق مفتاح API أعلاه واضغط على «التحقق والحفظ».';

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

  @override
  String get sourceVoiceFill => 'التعبئة بالصوت';

  @override
  String get sourceVoiceFillHint =>
      'انطق العنوان واسم المستخدم وكلمة المرور، ثم راجعها قبل الاتصال';

  @override
  String get sourceVoiceExample =>
      'انطق النوع والعنوان واسم المستخدم وكلمة المرور، مثلًا: «Jellyfin، العنوان 192.168.1.10، المنفذ 8096، اسم المستخدم admin، كلمة المرور a b c 1 2 3».';

  @override
  String get sourceVoiceCloudNotice =>
      'تجمع هذه البيانات بين الأرقام والحروف والرموز، لذلك يتعرف عليها نموذج صوتي سحابي. يبدأ التسجيل فور الضغط على «موافق»، ويُرسل عبر OpenPlayX إلى Microsoft Azure للتعرف عليه، ولا يحتفظ OpenPlayX بالتسجيل ولا بالنتيجة. يمكنك ترك كلمة المرور ونطق الباقي فقط، أو الضغط على «إلغاء» لتعبئة النموذج يدويًا.';

  @override
  String get sourceVoiceConfirm => 'موافق';

  @override
  String get sourceVoiceFinish => 'انتهيت من الكلام';

  @override
  String get sourceVoiceSpellHint =>
      'انطق اسم المستخدم وكلمة المرور حرفًا حرفًا، مثلًا «K كبير، علامة المربع، 3».';

  @override
  String get sourceVoiceRecognizing => 'جارٍ التعرف…';

  @override
  String get sourceVoiceFilled =>
      'تمت التعبئة بما سُمع. راجعه قبل الاتصال، وخاصة اسم المستخدم وكلمة المرور.';

  @override
  String get sourceVoiceNothingHeard =>
      'لم يُسمع ما يمكن تعبئته. تكلم مرة أخرى أو املأ النموذج يدويًا.';

  @override
  String get sourceVoiceUnavailable =>
      'التعرف على الصوت غير متاح حاليًا. حاول لاحقًا أو املأ النموذج يدويًا.';

  @override
  String get sourceVoiceQuotaExceeded =>
      'استُنفدت مرات التعرف على الصوت لهذا اليوم. حاول غدًا أو املأ النموذج يدويًا.';

  @override
  String get sourceVoiceFailed =>
      'لم ينجح التعرف. تحقق من الشبكة وحاول مجددًا، أو املأ النموذج يدويًا.';

  @override
  String get sourceVoiceChooseType =>
      'تم حفظ ما قلته مؤقتًا. اختر نوع المصدر ليُعبأ في نموذجه.';

  @override
  String get pluginMetadataBangumiSummary => 'الأنمي والمسلسلات';

  @override
  String get plgBangumiInstance => 'واجهة Bangumi العامة';

  @override
  String get catBangumiSummary =>
      'البحث عن البيانات الوصفية للأنمي والمسلسلات من Bangumi';

  @override
  String get catBangumiToggle =>
      'خدمة عامة مدمجة؛ لا تتطلب رمز وصول. لا يوجد مفتاح مستقل للبحث التلقائي بعد.';

  @override
  String get catBangumiData =>
      'ترسل عمليات البحث العنوان والسنة المستخرجين إلى Bangumi، ولا ترسل محتوى الملفات أبدًا.';

  @override
  String get catBangumiCap => 'البحث عن البيانات الوصفية';

  @override
  String get catBangumiCapDesc =>
      'البحث عن البيانات الوصفية للأنمي والحلقات ومطابقتها، ويتولى التطبيق الكتابة';

  @override
  String get serverMetadataPriority => 'مصدر بيانات خادم الوسائط';

  @override
  String get serverMetadataPriorityDescription =>
      'اختر ما إذا كان Jellyfin وEmby وPlex يعرضون الأغلفة والأوصاف من الخادم أولاً.';

  @override
  String get serverMetadataPriorityServer => 'تفضيل بيانات الخادم';

  @override
  String get serverMetadataPriorityApp => 'تفضيل المطابقة على هذا الجهاز';

  @override
  String get serverMetadataFallback => 'إكمال البيانات الناقصة تلقائياً';

  @override
  String get serverMetadataFallbackDescription =>
      'إكمال الأغلفة أو الأوصاف أو التقييمات أو طاقم العمل الناقصة تلقائياً.';

  @override
  String get scrapePolicySection => 'سياسة الجلب';

  @override
  String get scrapeStorageSection => 'إدارة التخزين';

  @override
  String get autoFetchMediaInfo => 'جلب معلومات الوسائط تلقائياً';

  @override
  String get autoFetchMediaInfoDescription =>
      'مطابقة الملصقات والملخصات وتفاصيل الأفلام والمسلسلات تلقائياً.';

  @override
  String get serverMetadataFallbackPausedByGlobal =>
      'يتوقف الاستكمال التلقائي مؤقتاً عند إيقاف الجلب العام.';

  @override
  String get autoFetchPausedTitle => 'الجلب التلقائي متوقف';

  @override
  String get autoFetchPausedDescription =>
      'تم إيقاف المطابقة التلقائية لجميع الخوادم ومصادر الملفات. لا تتأثر البيانات الحالية أو معلومات الخادم أو المطابقة اليدوية أو التشغيل.';

  @override
  String get autoMatchMedia => 'مطابقة الوسائط تلقائياً';

  @override
  String get autoMatchOffInSettings => 'متوقف في الإعدادات';

  @override
  String get autoMatchOffForServer => 'متوقف لهذا الخادم';

  @override
  String get autoMatchOffStatus => 'المطابقة التلقائية متوقفة';

  @override
  String get cloudPhoneSignIn => 'تسجيل الدخول بالهاتف';

  @override
  String get cloudPhoneSignInHint => 'امسح الرمز بهاتفك لتسجيل الدخول';

  @override
  String get cloudPhoneFooter =>
      'تُقرأ الملفات فقط. تُشفَّر بيانات الدخول لهذا التلفاز وحده ولا تبقى على الهاتف أو في المساحة.';

  @override
  String get cloudPhoneBadgeScan => 'بانتظار المسح';

  @override
  String get cloudPhoneBadgeSignIn => 'بانتظار تسجيل الدخول';

  @override
  String get cloudPhoneBadgePreparing => 'جارٍ التحضير';

  @override
  String get cloudPhoneTitle => 'أكمل تسجيل الدخول على هاتفك';

  @override
  String get cloudPhoneStepOpen => 'افتح «الإعدادات» في OpenPlayX على هاتفك';

  @override
  String get cloudPhoneStepScan =>
      'اضغط أيقونة المسح في الأعلى وامسح رمز QR هذا';

  @override
  String cloudPhoneStepSignIn(String service) {
    return 'اتبع تعليمات الهاتف لتسجيل الدخول إلى $service';
  }

  @override
  String get cloudPhoneCodeHint => 'أو اضغط «إدخال رمز الإقران» في صفحة المسح';

  @override
  String cloudPhoneExpiresIn(String remaining) {
    return 'تنتهي صلاحية رمز QR خلال $remaining';
  }

  @override
  String get cloudPhoneConnected => 'تم توصيل الهاتف. تابع على هاتفك';

  @override
  String cloudPhoneConnectedHint(String service) {
    return 'سجّل الدخول إلى $service فقط إذا عرض هاتفك رمز الأمان نفسه. ستتابع هذه الشاشة تلقائيًا بعد ذلك.';
  }

  @override
  String get cloudPhonePreparing => 'جارٍ إنشاء رمز QR…';

  @override
  String get cloudPhonePreparingHint => 'لن يستغرق ذلك سوى بضع ثوانٍ.';

  @override
  String get cloudPhoneSpaceTitle =>
      'ضع التلفاز والهاتف في المساحة نفسها أولًا';

  @override
  String cloudPhoneSpaceHint(String service) {
    return 'بعد الانضمام ستعود إلى هنا لتسجيل الدخول إلى $service.';
  }

  @override
  String get cloudPhoneSpaceJoin => 'الانضمام إلى مساحة الهاتف';

  @override
  String get cloudPhoneSpaceFooter =>
      'ليست لديك مساحة؟ أنشئ واحدة على هاتفك من «الإعدادات ← المشاركة والمزامنة». لا حاجة إلى بريد إلكتروني.';

  @override
  String get cloudPhoneExpired => 'انتهت صلاحية رمز QR';

  @override
  String get cloudPhoneExpiredHint =>
      'حفاظًا على أمانك، يعمل رمز QR لمدة 10 دقائق فقط.';

  @override
  String get cloudPhoneRegenerate => 'إنشاء رمز QR جديد';

  @override
  String get cloudPhoneRejected => 'رُفض تسجيل الدخول على الهاتف';

  @override
  String get cloudPhoneRejectedHint =>
      'إذا كان ذلك خطأً، فأنشئ رمز QR جديدًا وحاول مرة أخرى.';

  @override
  String get cloudPhoneFailed => 'يتعذر إنشاء رمز QR حاليًا';

  @override
  String get cloudPhoneFailedHint =>
      'تحقق من اتصال التلفاز بالشبكة ثم حاول مرة أخرى.';

  @override
  String get cloudSourceSignInNeeded => 'يلزم تسجيل الدخول';

  @override
  String get cloudSourceSignInNeededHint =>
      'من مساحتك. سجّل الدخول على هذا التلفاز للمشاهدة';

  @override
  String get cloudSourceReauthorize => 'يلزم إعادة التفويض';

  @override
  String get cloudSourceReauthorizeHint => 'انتهت صلاحية التفويض أو أُلغي';

  @override
  String get tvSignInTitle => 'تسجيل الدخول إلى التخزين السحابي للتلفاز';

  @override
  String get tvSignInScanHint =>
      'وجّه الكاميرا إلى رمز QR على التلفاز. على التلفاز اختر Google Drive أو Dropbox ثم «تسجيل الدخول بالهاتف».';

  @override
  String get tvSignInEnterCode => 'إدخال رمز الإقران';

  @override
  String get tvSignInCodeHelp =>
      'أدخل الرمز المكوّن من 10 خانات الظاهر على التلفاز، بأحرف كبيرة أو صغيرة.';

  @override
  String get tvSignInCodeNext => 'التالي: مراجعة التفاصيل';

  @override
  String get tvSignInCodeInvalid =>
      'الرمز غير صحيح أو انتهت صلاحيته. طابقه مع التلفاز أو أنشئ رمزًا جديدًا عليه.';

  @override
  String tvSignInBrand(String brand) {
    return 'تلفاز $brand';
  }

  @override
  String get tvSignInSameSpace => 'في المساحة نفسها مع هذا الجهاز';

  @override
  String get tvSignInDrive => 'خدمة التخزين السحابي';

  @override
  String get tvSignInSafety => 'رمز الأمان';

  @override
  String tvSignInSafetyHint(String code) {
    return 'تابع فقط إذا عرض التلفاز أيضًا $code، وإلا فارفض.';
  }

  @override
  String get tvSignInOnlyTv => 'لهذا التلفاز فقط';

  @override
  String tvSignInOnlyTvHint(String name) {
    return 'تُشفَّر بيانات الدخول وتُسلَّم إلى $name، ولا يحتفظ بها هذا الجهاز ولا المساحة.';
  }

  @override
  String get tvSignInReadOnly => 'قراءة الملفات فقط';

  @override
  String get tvSignInReadOnlyHint =>
      'لا يغيّر OpenPlayX أي شيء في التخزين السحابي ولا يحذفه.';

  @override
  String tvSignInAction(String service) {
    return 'تسجيل الدخول إلى $service';
  }

  @override
  String tvSignInDelivering(String name) {
    return 'جارٍ التسليم إلى $name…';
  }

  @override
  String get tvSignInDeliveringHint => 'أبقِ OpenPlayX مفتوحًا.';

  @override
  String tvSignInDone(String name, String service) {
    return 'تم تسجيل دخول $name إلى $service';
  }

  @override
  String get tvSignInDoneHint =>
      'يمكنك الآن اختيار المجلد الذي تريد مشاهدته على التلفاز.';

  @override
  String get tvSignInFinish => 'تم';

  @override
  String get tvSignInOtherSpace => 'هذا الجهاز والتلفاز ليسا في المساحة نفسها';

  @override
  String get tvSignInOtherSpaceHint =>
      'امسح الرمز بهاتف موجود في مساحة التلفاز، أو أضف هذا الجهاز إلى تلك المساحة أولًا.';

  @override
  String get tvSignInOpenSpace => 'فتح المشاركة والمزامنة';

  @override
  String tvSignInUnfinished(String service) {
    return 'لم يكتمل تسجيل الدخول إلى $service';
  }

  @override
  String get tvSignInUnfinishedHint =>
      'ما زال التلفاز ينتظر، ويمكنك المحاولة مرة أخرى.';

  @override
  String get tvSignInAgain => 'تسجيل الدخول مجددًا';

  @override
  String get tvSignInExpired => 'انتهت صلاحية رمز QR على التلفاز';

  @override
  String get tvSignInExpiredHint =>
      'اختر «إنشاء رمز QR جديد» على التلفاز ثم امسحه مرة أخرى.';

  @override
  String get tvSignInRescan => 'المسح مرة أخرى';

  @override
  String get tvSignInOtherAccount => 'سجّلت الدخول بحساب مختلف';

  @override
  String tvSignInOtherAccountHint(String current, String previous) {
    return 'كان التلفاز يستخدم $previous، وهذه المرة $current. مع الحساب الجديد يجب اختيار المجلد على التلفاز من جديد.';
  }

  @override
  String get tvSignInKeepAccount => 'استخدام الحساب السابق';

  @override
  String get tvSignInUseAccount => 'استخدام الحساب الجديد';

  @override
  String tvSignInUndelivered(String name) {
    return 'تعذر التسليم إلى $name';
  }

  @override
  String get tvSignInUndeliveredHint =>
      'تحقق من شبكة هذا الجهاز والتلفاز. لن تحتاج إلى تسجيل الدخول مجددًا عند إعادة المحاولة.';

  @override
  String get tvSignInLookupFailed => 'يتعذر الاتصال بالتلفاز حاليًا';

  @override
  String get tvSignInLookupFailedHint =>
      'تحقق من اتصال هذا الجهاز بالشبكة ثم حاول مرة أخرى.';

  @override
  String get recordDelete => 'حذف سجل المشاهدة';

  @override
  String get recordDeleteSeries => 'حذف سجل مشاهدة المسلسل كاملًا';

  @override
  String recordDeleteTitle(String title) {
    return 'هل تريد حذف سجل مشاهدة «$title»؟';
  }

  @override
  String get recordDeleteBody =>
      'سيُحذف موضع التشغيل وعلامة المشاهدة، وسيبدأ التشغيل من البداية في المرة القادمة. لا يمكن التراجع عن ذلك.';

  @override
  String recordDeleteSeriesBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'سيُحذف موضع التشغيل وعلامات المشاهدة لـ $count حلقة. لا يمكن التراجع عن ذلك.',
      many:
          'سيُحذف موضع التشغيل وعلامات المشاهدة لـ $count حلقة. لا يمكن التراجع عن ذلك.',
      few:
          'سيُحذف موضع التشغيل وعلامات المشاهدة لـ $count حلقات. لا يمكن التراجع عن ذلك.',
      two: 'سيُحذف موضع التشغيل وعلامة المشاهدة لحلقتين. لا يمكن التراجع عن ذلك.',
      one: 'سيُحذف موضع التشغيل وعلامة المشاهدة لحلقة واحدة. لا يمكن التراجع عن ذلك.',
      zero: 'لن تُحذف أي حلقة.',
    );
    return '$_temp0';
  }

  @override
  String recordReachAll(String servers) {
    return 'سيُحذف أيضًا من الأجهزة الأخرى في مجموعة المشاهدة نفسها ومن $servers. ستبقى ملفات الفيديو.';
  }

  @override
  String get recordReachDevices =>
      'سيُحذف أيضًا من الأجهزة الأخرى في مجموعة المشاهدة نفسها. ستبقى ملفات الفيديو.';

  @override
  String recordReachServers(String servers) {
    return 'سيُحذف أيضًا من $servers. ستبقى ملفات الفيديو.';
  }

  @override
  String get recordReachLocal => 'ستبقى ملفات الفيديو.';

  @override
  String get recordStartsOver => 'سيبدأ من البداية في المرة القادمة.';

  @override
  String recordDeleted(String title) {
    return 'حُذف سجل مشاهدة «$title»';
  }

  @override
  String get recordDeleteFailed => 'تعذّر الحذف. لم يتغير سجل المشاهدة.';

  @override
  String get recordUndo => 'تراجع';

  @override
  String get recordUndoTooLate => 'فات وقت التراجع';

  @override
  String recordPosition(String time) {
    return 'شوهد حتى $time';
  }

  @override
  String get recordLastWatched => 'آخر مشاهدة';

  @override
  String get recordHistory => 'المشاهدات السابقة';

  @override
  String get recordStarted => 'قيد المشاهدة';

  @override
  String recordTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنوان',
      many: '$count عنوانًا',
      few: '$count عناوين',
      two: 'عنوانان',
      one: 'عنوان واحد',
      zero: 'لا عناوين',
    );
    return '$_temp0';
  }

  @override
  String get recordClearAlso => 'سيُمسح أيضًا';

  @override
  String recordClearGroup(String name) {
    return 'مجموعة المشاهدة «$name»';
  }

  @override
  String recordClearDevices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جهاز يتشارك سجل المشاهدة هذا',
      many: '$count جهازًا يتشارك سجل المشاهدة هذا',
      few: '$count أجهزة تتشارك سجل المشاهدة هذا',
      two: 'جهازان يتشاركان سجل المشاهدة هذا',
      one: 'جهاز واحد يستخدم سجل المشاهدة هذا',
      zero: 'لا أجهزة تستخدم سجل المشاهدة هذا',
    );
    return '$_temp0';
  }

  @override
  String get recordClearServers =>
      'تصبح العناوين المقابلة غير مشاهَدة ويُصفَّر موضع تشغيلها';

  @override
  String recordClearWaiting(String servers) {
    return 'يتعذر الاتصال بـ $servers الآن. سيُستأنف المسح عند عودة الاتصال.';
  }

  @override
  String get recordClearAll => 'مسح كل سجل المشاهدة';

  @override
  String get recordClearAllAction => 'مسح الكل';

  @override
  String recordClearBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'سيُحذف موضع التشغيل وعلامات المشاهدة والمشاهدات السابقة لـ $count عنوان. لا يمكن التراجع عن ذلك.',
      many:
          'سيُحذف موضع التشغيل وعلامات المشاهدة والمشاهدات السابقة لـ $count عنوانًا. لا يمكن التراجع عن ذلك.',
      few:
          'سيُحذف موضع التشغيل وعلامات المشاهدة والمشاهدات السابقة لـ $count عناوين. لا يمكن التراجع عن ذلك.',
      two: 'سيُحذف موضع التشغيل وعلامات المشاهدة والمشاهدات السابقة لعنوانين. لا يمكن التراجع عن ذلك.',
      one: 'سيُحذف موضع التشغيل وعلامة المشاهدة والمشاهدات السابقة لعنوان واحد. لا يمكن التراجع عن ذلك.',
      zero: 'لا يوجد ما يُحذف.',
    );
    return '$_temp0';
  }

  @override
  String get recordClearing => 'جارٍ المسح…';

  @override
  String get recordCleared => 'مُسح كل سجل المشاهدة';

  @override
  String get recordClearFailed => 'تعذّر المسح. لم يتغير سجل المشاهدة.';

  @override
  String get recordClearNote =>
      'يمسح موضع التشغيل وعلامات المشاهدة والمشاهدات السابقة فقط. ستبقى ملفات الفيديو والمصادر ومعلومات العناوين.';

  @override
  String get recordMoreHint => 'اضغط مطولًا على موافق للمزيد';

  @override
  String get recordClearAllTitle => 'هل تريد مسح كل سجل المشاهدة؟';
}
