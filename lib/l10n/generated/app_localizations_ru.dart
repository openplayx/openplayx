// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get home => 'Главная';

  @override
  String get library => 'Медиатека';

  @override
  String get sources => 'Источники';

  @override
  String get plugins => 'Ассистент';

  @override
  String get settingsPlugins => 'Плагины';

  @override
  String get pluginPresetBadge => 'Предустановлен';

  @override
  String get pluginLocalBadge => 'Локальный';

  @override
  String get pluginCustomBadge => 'Пользовательский';

  @override
  String get pluginSubtitleRecognition => 'Распознавание субтитров';

  @override
  String get pluginMetadataLookup => 'Поиск метаданных и сведения о медиа';

  @override
  String get pluginMetadataExtraction =>
      'Извлечение сведений о фильмах и сериалах';

  @override
  String get pluginWebExploration => 'Веб-поиск';

  @override
  String get pluginMediaProcessing => 'Обработка медиа';

  @override
  String get pluginAskModel => 'Модель чата ассистента';

  @override
  String get pluginAskVoiceInput => 'Голосовой ввод ассистента';

  @override
  String get pluginCustomPlugins => 'Расширения MCP';

  @override
  String get pluginCustomPluginsHint =>
      'Подключайте собственные сервисы по протоколу MCP. После подключения можно просмотреть их инструменты ИИ.';

  @override
  String get pluginConnectMcp => 'Добавить сервис MCP';

  @override
  String get pluginAiAndVoiceSection => 'ИИ и голос';

  @override
  String get pluginAiAndVoiceTitle => 'ИИ-чат и голосовой ввод';

  @override
  String get pluginAiAndVoiceSummary => 'Языковая модель и голосовой ввод';

  @override
  String get pluginRecognitionSummary =>
      'Преобразование речи из видео в субтитры';

  @override
  String get pluginMetadataSection => 'Метаданные';

  @override
  String get pluginMetadataOnline => 'Онлайн-метаданные';

  @override
  String get pluginMetadataLocal => 'Локальные метаданные';

  @override
  String get pluginMetadataFooter =>
      'Разные сервисы подходят для разных типов медиа.';

  @override
  String get pluginMetadataTmdbSummary => 'Фильмы и сериалы';

  @override
  String get pluginMetadataNfoSummary =>
      'Чтение файлов NFO рядом с вашими медиафайлами';

  @override
  String get pluginNetworkSection => 'Сеть и расширения';

  @override
  String get pluginWebSummary => 'Веб-поиск для ИИ';

  @override
  String get pluginWebServiceSection => 'Поисковый сервис';

  @override
  String get pluginWebCustomTitle => 'Собственный Tavily';

  @override
  String get pluginWebCustomSummary => 'Введите API-ключ Tavily';

  @override
  String get pluginMcpEmptyTitle => 'Пока нет подключений';

  @override
  String get pluginMcpEmptySummary =>
      'Подключите внешние инструменты и сервисы к ИИ-помощнику.';

  @override
  String get pluginMcpTrustFooter =>
      'Подключайтесь только к тем сервисам, которым вы доверяете. Управляйте инструментами и доступом после подключения.';

  @override
  String get pluginMcpServicesTitle => 'Подключенные сервисы';

  @override
  String pluginMcpServiceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count подключённого сервиса',
      many: '$count подключённых сервисов',
      few: '$count подключённых сервиса',
      one: '$count подключённый сервис',
    );
    return '$_temp0';
  }

  @override
  String get pluginMediaSources => 'Медиаисточники';

  @override
  String get pluginSourcesSummary => 'Управление имеющимися медиаисточниками';

  @override
  String get pluginMediaProcessingSummary => 'FFmpeg · На устройстве';

  @override
  String get pluginLanguageModelSection => 'Языковая модель';

  @override
  String get pluginVoiceInputSection => 'Голосовой ввод';

  @override
  String get pluginCurrentSelection => 'Текущий выбор';

  @override
  String get pluginModelPlatformSummary =>
      'Настройка не требуется. Предоставляется OpenPlayX.';

  @override
  String get pluginVoicePlatformSummary =>
      'Настройка не требуется. Записи отправляются в облако для расшифровки.';

  @override
  String get pluginCustomServiceTitle => 'Собственный сервис';

  @override
  String get pluginCustomVoiceTitle => 'Собственный голосовой сервис';

  @override
  String get pluginModelCustomSummary =>
      'Используйте собственный API-ключ и модель';

  @override
  String get pluginVoiceCustomSummary => 'Укажите адрес, модель и API-ключ';

  @override
  String get pluginAsrDefaultSection => 'Сервис распознавания по умолчанию';

  @override
  String get pluginAsrLocalSummary =>
      'Аудио обрабатывается на этом устройстве и никуда не отправляется.';

  @override
  String get pluginAdvancedInfo => 'Дополнительная информация';

  @override
  String get pluginAsrLocalTitle => 'Распознавание на устройстве';

  @override
  String get pluginAsrModelsTitle => 'Модели Whisper';

  @override
  String get pluginAsrCustomTitle => 'Собственный сервис распознавания';

  @override
  String get pluginSourcesPermissions =>
      'Настраивайте подключение и права на запись отдельно для каждого источника.';

  @override
  String get pluginSourcesOpen => 'Открыть управление источниками';

  @override
  String get pluginMediaProcessingAvailability =>
      'Доступные возможности зависят от устройства.';

  @override
  String get pluginSupportedCapabilities => 'Поддерживаемые возможности';

  @override
  String get pluginMcpConnectionMethod => 'Способ подключения';

  @override
  String get pluginMcpManualTitle => 'Пользовательский HTTP/MCP';

  @override
  String get pluginMcpManualSummary => 'Введите адрес сервиса';

  @override
  String get pluginMcpConnectorTitle => 'Домашний Connector';

  @override
  String get pluginMcpConnectorSummary => 'Выберите опубликованный сервис MCP';

  @override
  String get pluginMcpConnectionFooter =>
      'Сервис должен быть доступен с этого устройства.';

  @override
  String get pluginMcpPublishedServices => 'Опубликованные сервисы MCP';

  @override
  String get pluginMcpConnectorEmpty =>
      'Опубликуйте сервис MCP в разделе «Удаленный доступ», чтобы использовать его здесь.';

  @override
  String get pluginMcpManualPage => 'Подключение сервиса MCP';

  @override
  String get pluginMcpDetect => 'Обнаружить сервис';

  @override
  String get pluginMcpConfirm => 'Подтвердить подключение';

  @override
  String get pluginMcpEditDetails => 'Изменить сведения о подключении';

  @override
  String get pluginMcpAllowAi => 'Разрешить доступ ИИ';

  @override
  String get pluginMcpAllowAiLater =>
      'Доступом ИИ можно управлять в сведениях о сервисе после подключения.';

  @override
  String get pluginMcpUpdateToken => 'Обновить токен доступа';

  @override
  String get pluginMcpTokenOptional => 'Токен доступа (необязательно)';

  @override
  String get pluginVerifyAndSave => 'Проверить и сохранить';

  @override
  String get pluginUsePlatform => 'Использовать сервис платформы';

  @override
  String get pluginPlatformService => 'Сервис платформы';

  @override
  String get pluginServiceMode => 'Режим сервиса';

  @override
  String get pluginPlatformPreset => 'Пресет платформы';

  @override
  String get pluginPublicService => 'Общедоступный сервис';

  @override
  String get pluginVoiceUploadNotice =>
      'Записи отправляются в настроенный вами сервис. API-ключ хранится только на этом устройстве.';

  @override
  String get pluginNfoContents =>
      'Чтение названий, описаний и других сведений из файлов NFO рядом с медиафайлами.';

  @override
  String get pluginTmdbCustomKey => 'Пользовательский API-ключ';

  @override
  String get pluginSetAsDefault => 'Использовать по умолчанию';

  @override
  String get pluginWhisperAvailable => 'Доступно для скачивания';

  @override
  String get pluginWhisperTiny => 'Самая быстрая, требует минимум ресурсов';

  @override
  String get pluginWhisperBase => 'Баланс скорости и качества распознавания';

  @override
  String get pluginWhisperSmall =>
      'Более высокое качество распознавания, требует больше ресурсов';

  @override
  String get pluginWhisperRecommended => 'Рекомендуется для начала';

  @override
  String get aiTools => 'Инструменты ИИ';

  @override
  String get aiToolsTvLookup => 'Поиск сериалов и дат выхода серий';

  @override
  String get aiToolsAnimeLookup => 'Поиск сведений об аниме';

  @override
  String get extCategorySearch => 'Поиск';

  @override
  String get extCategoryDownload => 'Загрузка';

  @override
  String get extCategoryWatch => 'Просмотр';

  @override
  String get aiToolsLibrary => 'Медиатека и воспроизведение';

  @override
  String get aiToolsWebSummary =>
      'Поиск в интернете и чтение страниц по ссылке.';

  @override
  String get aiToolsOpen => 'Открыть инструмент';

  @override
  String get aiToolsSettings => 'Перейти в настройки';

  @override
  String get aiToolsUse => 'Использовать в ассистенте';

  @override
  String aiToolsDraft(String tool) {
    return 'С помощью «$tool» помоги мне: ';
  }

  @override
  String get pluginAiMethods => 'Методы, доступные ИИ';

  @override
  String get settings => 'Настройки';

  @override
  String get settingsGeneral => 'Основные';

  @override
  String get settingsAccount => 'Аккаунт';

  @override
  String get settingsMediaLibrary => 'Медиатека';

  @override
  String get settingsApplication => 'Приложение';

  @override
  String get system => 'Как в системе';

  @override
  String get light => 'Светлая';

  @override
  String get dark => 'Тёмная';

  @override
  String get themeAppleTv => 'Apple TV';

  @override
  String get themeBlueRadiance => 'Голубое сияние';

  @override
  String get themePurpleHaze => 'Фиолетовая дымка';

  @override
  String get themeWmc => 'WMC';

  @override
  String get appearance => 'Внешний вид';

  @override
  String get themeMode => 'Тема';

  @override
  String get themeDescription =>
      'Применяется сразу и сохраняется после перезапуска';

  @override
  String get language => 'Язык';

  @override
  String get preferenceSaveFailed => 'Не удалось сохранить настройки';

  @override
  String get preferenceSaveRetry =>
      'Изменение не сохранено. Проверьте подключение или устраните конфликт в разделе синхронизации аккаунта, затем повторите попытку.';

  @override
  String get manage => 'Управлять';

  @override
  String get about => 'Об OpenPlayX';

  @override
  String get aboutDescription =>
      'Ваша медиатека.\nПродолжайте смотреть на разных устройствах.';

  @override
  String get aboutWebsite => 'Официальный сайт';

  @override
  String get aboutWebsiteOpenFailed => 'Не удалось открыть сайт OpenPlayX.';

  @override
  String get retry => 'Повторить';

  @override
  String get cancel => 'Отмена';

  @override
  String get aiSettingsSaved => 'Сохранено.';

  @override
  String get save => 'Сохранить';

  @override
  String get add => 'Добавить';

  @override
  String get delete => 'Удалить';

  @override
  String get remove => 'Удалить';

  @override
  String get close => 'Закрыть';

  @override
  String get openFile => 'Открыть файл';

  @override
  String get welcome => 'Добро пожаловать в OpenPlayX';

  @override
  String get welcomeDescription =>
      'Продолжите с того места, где остановились, или посмотрите, что есть в медиатеке.';

  @override
  String get welcomeStartDescription => 'Выберите, с чего начать.';

  @override
  String get welcomeAccount => 'Войти или создать аккаунт';

  @override
  String get welcomeEmail => 'Продолжить по электронной почте';

  @override
  String get welcomeJoinHint =>
      'Попросите администратора пространства отсканировать ваш QR-код и одобрить это устройство. Аккаунт не нужен.';

  @override
  String get welcomeShowQr => 'Показать QR-код';

  @override
  String get welcomeSkip => 'Пока пропустить';

  @override
  String get welcomeBack => 'Вернуться на экран приветствия';

  @override
  String get welcomeSyncRecoveryHint =>
      'Устройство всё ещё связано с пространством. Повторите синхронизацию или отключитесь, чтобы выбрать другой способ начать.';

  @override
  String get welcomeWaitingApproval => 'Ожидание одобрения администратора';

  @override
  String get welcomePairExpired =>
      'Срок действия этого QR-кода истек. Получите новый, чтобы попробовать еще раз.';

  @override
  String get welcomePairDeclined =>
      'Этот запрос на сопряжение завершен. Получите новый код, чтобы попробовать еще раз.';

  @override
  String get welcomeLibrarySyncing => 'Синхронизация общей медиатеки…';

  @override
  String get welcomeSharedEmptyAdmin =>
      'В этом пространстве пока нет медиафайлов. Добавьте источник.';

  @override
  String get welcomeSharedEmptyMember =>
      'В этом пространстве пока нет медиафайлов. Попросите администратора добавить их.';

  @override
  String get continueWatching => 'Продолжить просмотр';

  @override
  String get continueEmpty => 'Здесь появятся видео, которые вы не досмотрели.';

  @override
  String get recentEmpty =>
      'Истории просмотров пока нет. Выберите видео в медиатеке или источниках.';

  @override
  String get rewatch => 'Просмотрено · Смотреть снова';

  @override
  String get libraryOpenFailed =>
      'Не удалось открыть медиатеку. Попробуйте еще раз.';

  @override
  String get platformUnsupported =>
      'Воспроизведение недоступно на этой платформе.';

  @override
  String get historyUnavailable => 'Файл из этой записи истории недоступен.';

  @override
  String get fileUnavailable => 'Файл недоступен';

  @override
  String get historyOpenFailed =>
      'Не удалось воспроизвести. Проверьте файл и его источник.';

  @override
  String get libraryLoadFailed =>
      'Не удалось открыть медиатеку. Вернитесь назад и попробуйте еще раз.';

  @override
  String get createLibrary => 'Создать медиатеку';

  @override
  String get contentType => 'Тип контента';

  @override
  String get mixed => 'Смешанный';

  @override
  String get movie => 'Фильмы';

  @override
  String get series => 'Сериалы';

  @override
  String get homeVideos => 'Домашние видео';

  @override
  String get audio => 'Аудио';

  @override
  String get chooseScopeSource => 'Выберите источник для сканирования';

  @override
  String get addEnabledSource => 'Сначала добавьте и включите источник.';

  @override
  String get bindFailed =>
      'Не удалось добавить источник. Проверьте подключение и повторите попытку.';

  @override
  String get scanFailedRetained =>
      'Сканирование не удалось. Ранее добавленные медиафайлы остаются в медиатеке. Попробуйте еще раз.';

  @override
  String get localUnavailable => 'Локальный файл недоступен';

  @override
  String get watchedSuffix => ' · Просмотрено';

  @override
  String get missingOnScan => 'Файл не найден при последнем сканировании';

  @override
  String get verifyOnPlay =>
      'Доступность файла проверяется при воспроизведении';

  @override
  String get chooseVersion =>
      'Выберите версию. Позиция воспроизведения сохраняется для каждой версии отдельно.';

  @override
  String get season => 'Сезон';

  @override
  String get episode => 'Серия';

  @override
  String get media => 'Медиафайлы';

  @override
  String get previousPage => 'Назад';

  @override
  String get nextPage => 'Далее';

  @override
  String get versionOpenFailed =>
      'Не удалось открыть эту версию. Проверьте ее источник или выберите другую.';

  @override
  String get addToLibrary => 'Добавить в другую медиатеку';

  @override
  String get chooseLibrary => 'Выбрать медиатеку';

  @override
  String get correctTitle => 'Исправить название';

  @override
  String get continueIncludingHistory =>
      'Продолжить просмотр (включая видео не из медиатеки)';

  @override
  String get allLibraries => 'Все медиатеки';

  @override
  String get renameLibrary => 'Переименовать медиатеку';

  @override
  String get addSourceScope => 'Добавить папку источника';

  @override
  String get deleteLibrary => 'Удалить медиатеку';

  @override
  String get deleteLibraryConfirm => 'Удалить эту медиатеку?';

  @override
  String get deleteLibraryDescription =>
      'Медиатека будет удалена. Медиафайлы, исходные файлы и избранное сохранятся.';

  @override
  String get searchLibrary => 'Поиск в медиатеке';

  @override
  String get allSources => 'Все источники';

  @override
  String get allTypes => 'Все типы';

  @override
  String get video => 'Видео';

  @override
  String get allWatchStates => 'Все состояния просмотра';

  @override
  String get watched => 'Просмотрено';

  @override
  String get unwatched => 'Не просмотрено';

  @override
  String get restoreIgnored =>
      'Восстановить пропущенные элементы при следующем сканировании';

  @override
  String get sourceNeedsSetup => 'Требуется настройка источника';

  @override
  String get rescan => 'Сканировать снова';

  @override
  String get removeBinding => 'Удалить источник файлов';

  @override
  String get removeBindingConfirm => 'Удалить этот источник файлов?';

  @override
  String get createFirstLibrary => 'Создайте первую медиатеку';

  @override
  String get noMatchingMedia => 'Подходящих медиафайлов нет';

  @override
  String get libraryEmpty =>
      'Медиафайлов пока нет. Выберите папки для сканирования или повторите сканирование.';

  @override
  String get browseFailed =>
      'Не удалось открыть. Проверьте источник и повторите попытку.';

  @override
  String get scopeDescription =>
      'Выберите папку или медиатеку сервера, к которой у вас есть доступ. При сканировании медиафайлы добавляются в медиатеку, но не скачиваются.';

  @override
  String get parent => 'Родительская папка';

  @override
  String get loadMore => 'Загрузить еще';

  @override
  String get rootFolder => 'Корневая папка';

  @override
  String get confirmScanScope => 'Сканировать эту область';

  @override
  String get chooseScanScope => 'Выберите область сканирования';

  @override
  String get defaultDescription =>
      'Источник по умолчанию используется, только если источник не выбран. Имеющиеся ресурсы всегда открываются через исходный источник и аккаунт.';

  @override
  String get defaultBrowse => 'Источник для просмотра по умолчанию';

  @override
  String get defaultResolve => 'Источник для открытия ресурсов по умолчанию';

  @override
  String get localFolder => 'Локальная папка';

  @override
  String get pickFolderFailed =>
      'Не удалось выбрать папку. Попробуйте еще раз.';

  @override
  String get pickFolderUnavailable =>
      'На этом устройстве нет системного выбора папок, поэтому добавить локальную папку нельзя. Используйте источник другого типа.';

  @override
  String get openBrowserFailed =>
      'Не удалось открыть браузер. Используйте ссылку для входа, чтобы повторить попытку.';

  @override
  String get noPlexServers => 'В этом аккаунте Plex нет доступных серверов.';

  @override
  String get plexSignInFailed => 'Не удалось войти в Plex. Попробуйте еще раз.';

  @override
  String get enterToken => 'Введите токен доступа для подключения.';

  @override
  String get signInPlexFirst => 'Сначала войдите в Plex и выберите сервер.';

  @override
  String get connectionFormFailed =>
      'Не удалось подключиться. Проверьте адрес и данные для входа.';

  @override
  String get hidePassword => 'Скрыть пароль';

  @override
  String get showPassword => 'Показать пароль';

  @override
  String get copyPassword => 'Скопировать пароль';

  @override
  String get passwordCopied => 'Пароль скопирован';

  @override
  String get address => 'Адрес';

  @override
  String get addressHint => '192.168.1.10 или https://media.example.com';

  @override
  String get username => 'Имя пользователя';

  @override
  String get guestHelp =>
      'Для гостевого доступа оставьте имя пользователя и пароль пустыми.';

  @override
  String get password => 'Пароль';

  @override
  String get keepCredentials =>
      'Оставьте поле пустым, чтобы сохранить текущие данные для входа.';

  @override
  String get advanced => 'Дополнительно';

  @override
  String get port => 'Порт';

  @override
  String get optionalPath => 'Путь (необязательно)';

  @override
  String get smbPathHint => 'Общая папка/папка с видео';

  @override
  String get serverPathHint =>
      'Например, jellyfin; если пути нет, оставьте поле пустым.';

  @override
  String get scanExtensions => 'Расширения файлов для сканирования';

  @override
  String get scanExtensionsHelp =>
      'Выберите расширения файлов для сканирования. Скрытые файлы пропускаются.';

  @override
  String get scanExtensionsAllFiles =>
      'Если ничего не выбрано, файлы сканируются независимо от расширения.';

  @override
  String get scanExtensionsVideo => 'Видео';

  @override
  String get scanExtensionsAudio => 'Аудио';

  @override
  String get scanExtensionsCustom => 'Другие';

  @override
  String scanExtensionsSelected(int count, int total) {
    return 'Выбрано $count из $total';
  }

  @override
  String get scanExtensionsSelectAll => 'Выбрать все';

  @override
  String get scanExtensionsSelectNone => 'Очистить';

  @override
  String get scanExtensionsAddHint => 'например, iso';

  @override
  String get scanExtensionsInvalid =>
      'Допустимы только буквы, цифры, - и +. Расширение должно начинаться с буквы или цифры и содержать не более 16 символов.';

  @override
  String scanExtensionsRemove(String extension) {
    return 'Удалить $extension';
  }

  @override
  String get scanExtensionsRestoreDefaults => 'Восстановить по умолчанию';

  @override
  String get optionalDomain => 'Рабочая группа (необязательно)';

  @override
  String get waitingPlex => 'Ожидание авторизации Plex…';

  @override
  String get signInPlex => 'Войти в Plex';

  @override
  String get signInPlexAgain => 'Войти в Plex снова';

  @override
  String get plexBrowserHelp =>
      'Войдите в Plex в браузере, затем выберите сервер.';

  @override
  String get reopenSignIn => 'Открыть страницу входа снова';

  @override
  String get server => 'Сервер';

  @override
  String get manualServer => 'Подключиться вручную';

  @override
  String get serverAddress => 'Адрес сервера';

  @override
  String get portInAddress => 'Если порт нестандартный, укажите его в адресе.';

  @override
  String get accessToken => 'Токен доступа';

  @override
  String get addSource => 'Добавить медиаисточник';

  @override
  String get editSource => 'Изменить медиаисточник';

  @override
  String get type => 'Тип';

  @override
  String get optionalName => 'Имя (необязательно)';

  @override
  String get chooseFolder => 'Выбрать папку';

  @override
  String get folderAccessHelp =>
      'Выберите папку, к которой приложению разрешен доступ.';

  @override
  String get loadSourcesFailed =>
      'Не удалось загрузить источники. Попробуйте еще раз.';

  @override
  String get filePlayFailed => 'Не удалось воспроизвести этот файл.';

  @override
  String get backToParent => 'Вернуться на уровень выше';

  @override
  String get disableSourceConfirm => 'Отключить медиаисточник?';

  @override
  String get disable => 'Отключить';

  @override
  String get toggleSourceFailed =>
      'Не удалось изменить статус источника. Попробуйте еще раз.';

  @override
  String get connectionFailed => 'Не удалось подключиться.';

  @override
  String get deleteSourceFailed =>
      'Не удалось удалить источник. Попробуйте еще раз.';

  @override
  String get folderEmpty => 'В этой папке нет медиафайлов.';

  @override
  String get addSourceShort => 'Добавить источник';

  @override
  String get playerClosed => 'Плеер закрыт';

  @override
  String get historySaveFailed =>
      'Не удалось сохранить историю. Просмотр можно продолжить.';

  @override
  String get adjustFailed =>
      'Не удалось изменить настройку. Попробуйте еще раз.';

  @override
  String get audioTrack => 'Звуковая дорожка';

  @override
  String get noAudioTracks => 'Нет доступных звуковых дорожек';

  @override
  String get plDefaultAudioTrackOnly =>
      'Этот телевизор воспроизводит звуковую дорожку по умолчанию';

  @override
  String get subtitleTrack => 'Субтитры';

  @override
  String get noSubtitleTracks => 'Нет доступных субтитров';

  @override
  String get subtitleOff => 'Отключить субтитры';

  @override
  String numberedSubtitleTrack(int id) {
    return 'Субтитры $id';
  }

  @override
  String get playbackCommandFailed =>
      'Не удалось воспроизвести. Откройте видео заново.';

  @override
  String get openFileFailed => 'Не удалось открыть файл. Выберите его еще раз.';

  @override
  String get stopPlaybackFailed =>
      'Не удалось остановить воспроизведение. Попробуйте вернуться еще раз.';

  @override
  String get volume => 'Громкость';

  @override
  String get brightness => 'Яркость';

  @override
  String rewind(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунды',
      many: '$seconds секунд',
      few: '$seconds секунды',
      one: '$seconds секунду',
    );
    return 'Назад на $_temp0';
  }

  @override
  String get pause => 'Пауза';

  @override
  String get play => 'Воспроизвести';

  @override
  String forward(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунды',
      many: '$seconds секунд',
      few: '$seconds секунды',
      one: '$seconds секунду',
    );
    return 'Вперед на $_temp0';
  }

  @override
  String get playbackSpeed => 'Скорость воспроизведения';

  @override
  String get morePlaybackSettings => 'Другие настройки воспроизведения';

  @override
  String get lockControls => 'Заблокировать управление';

  @override
  String get playerVolume => 'Громкость плеера';

  @override
  String get playerEmpty => 'Откройте видео, чтобы начать просмотр';

  @override
  String get back => 'Назад';

  @override
  String get playbackFailed =>
      'Не удалось воспроизвести файл. Проверьте его или попробуйте другой.';

  @override
  String get boost => 'Временно 2× · Отпустите, чтобы вернуть скорость';

  @override
  String get unlockControls => 'Разблокировать управление';

  @override
  String get saving => 'Сохранение…';

  @override
  String get loading => 'Загрузка…';

  @override
  String watchProgress(int position, int duration) {
    return 'Просмотрено $position / $duration мин.';
  }

  @override
  String metadataProgressLabel(int done, int total) {
    return 'Поиск метаданных $done/$total';
  }

  @override
  String watchedMinutes(int minutes) {
    return ' · Просмотрено $minutes мин.';
  }

  @override
  String localResource(String progress) {
    return 'Локальный файл (доступ проверяется при воспроизведении)$progress';
  }

  @override
  String setupResource(String progress) {
    return 'Настройте или включите источник$progress';
  }

  @override
  String removeBindingDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента',
      many: '$count элементов',
      few: '$count элемента',
      one: '$count элемент',
    );
    return 'С этим источником связано: $_temp0. При удалении источника для элементов, найденных только в нем, будут удалены записи о файлах, прогресс просмотра и метаданные. Исходные файлы сохранятся.';
  }

  @override
  String disableSourceDescription(int playing, int running) {
    return 'Воспроизводится: $playing, выполняется запросов: $running. Начатое воспроизведение можно закончить. Новые запросы источник принимать не будет. Настройки, избранное и созданные файлы сохранятся.';
  }

  @override
  String deleteSourceDescription(int fileSources, int playing, int running) {
    return 'Будут удалены настройки подключения, данные для входа и источники файлов ($fileSources) вместе с записями о файлах, прогрессом просмотра и метаданными. Исходные файлы сохранятся. Начатое воспроизведение ($playing) и запросы ($running) смогут завершиться.';
  }

  @override
  String deleteNamedSource(String name) {
    return 'Удалить $name?';
  }

  @override
  String numberedAudioTrack(int id) {
    return 'Звуковая дорожка $id';
  }

  @override
  String remainingTime(String time) {
    return 'Осталось $time';
  }

  @override
  String readSpeed(String speed) {
    return '$speed МБ/с';
  }

  @override
  String get plRemoteBadge => 'Удаленно';

  @override
  String get plRemoteBadgeTip =>
      'Воспроизведение через удаленный доступ. Расходует трафик сервера.';

  @override
  String get notVerified => 'Еще не проверено';

  @override
  String get disabled => 'Отключено';

  @override
  String get pendingApply => 'Ожидает применения';

  @override
  String get applied => 'Применено';

  @override
  String get applyFailed => 'Не удалось применить';

  @override
  String get credentialsMissing => 'Требуется вход';

  @override
  String get credentialsReady => 'Учетные данные сохранены';

  @override
  String get localSource => 'Локальная папка';

  @override
  String get credentialsUnknown => 'Статус учетных данных неизвестен';

  @override
  String get screenOrientation => 'Ориентация экрана';

  @override
  String get orientationSystem => 'Как в системе';

  @override
  String get orientationPortrait => 'Книжная';

  @override
  String get orientationLandscape => 'Альбомная';

  @override
  String get videoRotation => 'Поворот видео';

  @override
  String get rotationOriginal => 'Исходное (0°)';

  @override
  String get sourceReady => 'Готово';

  @override
  String get sourceConnectionFailed => 'Не удалось подключиться';

  @override
  String get sourceInitialized => 'Можно проверить подключение';

  @override
  String get sourceSaved => 'Сохранено · Еще не проверено';

  @override
  String get credentialsNotRequired => 'Учетные данные не требуются';

  @override
  String get credentialsUnverified => 'Учетные данные сохранены · Не проверены';

  @override
  String get credentialsExpiring =>
      'Срок действия токена истекает менее чем через 7 дней';

  @override
  String get credentialsExpired => 'Срок действия токена истек';

  @override
  String get credentialsRejected =>
      'Ошибка аутентификации · Обновите учетные данные';

  @override
  String get credentialsVerified => 'Подключение проверено';

  @override
  String get playbackPosition => 'Позиция воспроизведения';

  @override
  String get shadHours => 'Часы';

  @override
  String get shadMinutes => 'Минуты';

  @override
  String get shadSeconds => 'Секунды';

  @override
  String get shadPeriod => 'Период';

  @override
  String get shadMorning => 'AM';

  @override
  String get shadSelectDate => 'Выберите дату';

  @override
  String get shadCut => 'Вырезать';

  @override
  String get shadCopy => 'Копировать';

  @override
  String get shadPaste => 'Вставить';

  @override
  String get shadSelectAll => 'Выбрать все';

  @override
  String get shadDone => 'Готово';

  @override
  String scanFoundMedia(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n медиафайла',
      many: '$n медиафайлов',
      few: '$n медиафайла',
      one: '$n медиафайл',
    );
    return 'Найдено: $_temp0';
  }

  @override
  String get detailOverview => 'Описание';

  @override
  String get detailCast => 'В ролях';

  @override
  String get detailDirectors => 'Режиссер';

  @override
  String seasonLabel(int n) {
    return 'Сезон $n';
  }

  @override
  String episodeLabel(int n) {
    return 'Серия $n';
  }

  @override
  String get detailNoEpisodes => 'Доступных для просмотра серий пока нет.';

  @override
  String get detailExtras => 'Дополнительные материалы';

  @override
  String get metadata => 'Метаданные';

  @override
  String get metadataIdentify => 'Распознать / подобрать заново';

  @override
  String get metadataImport => 'Импортировать NFO и изображения из этой папки';

  @override
  String get metadataRefresh => 'Обновить найденные метаданные';

  @override
  String get metadataSource => 'Источники полей';

  @override
  String get metadataFilename => 'Имя файла';

  @override
  String get metadataQuery => 'Название';

  @override
  String get metadataYear => 'Год (необязательно)';

  @override
  String get metadataProviderId => 'TMDB ID (необязательно)';

  @override
  String get metadataLanguage => 'Язык метаданных';

  @override
  String get metadataToken => 'Токен доступа для чтения TMDB';

  @override
  String get metadataConfigure => 'Настроить TMDB';

  @override
  String get metadataPrivacy =>
      'Фильмы и сериалы распознаются автоматически. В TMDB отправляются только названия, годы, ID и язык.';

  @override
  String get metadataSaved => 'Конфигурация TMDB сохранена';

  @override
  String get metadataCandidates => 'Выберите фильм или сериал';

  @override
  String get metadataChooseChildren => 'Выберите сезон и серию';

  @override
  String get metadataConfirm => 'Подтвердить это совпадение';

  @override
  String get metadataKeepLocks =>
      'Заблокированные сведения и постеры, прогресс просмотра и версии файлов сохранятся.';

  @override
  String get metadataOverview => 'Описание';

  @override
  String get metadataOriginalTitle => 'Оригинальное название';

  @override
  String get metadataGenres => 'Жанры';

  @override
  String get metadataEdit => 'Изменить и заблокировать сведения';

  @override
  String get metadataRestore => 'Использовать автоматическое значение';

  @override
  String get metadataArtwork => 'Выбрать постер';

  @override
  String get metadataArtworkLocked => 'Постер заблокирован';

  @override
  String get metadataReset => 'Сбросить совпадение';

  @override
  String get metadataResetDescription =>
      'Импортированные данные и совпадение будут удалены. Ваши изменения, заблокированные постеры и данные о просмотре сохранятся.';

  @override
  String get metadataClearCache => 'Очистить кэш изображений';

  @override
  String get metadataBatch => 'Импортировать метаданные для всей медиатеки';

  @override
  String get metadataBatchDone =>
      'Импорт метаданных завершен. Статус указан у каждого элемента.';

  @override
  String get metadataUnmatched => 'Соответствующие метаданные не найдены';

  @override
  String get metadataAwaiting => 'Выберите совпадение';

  @override
  String get metadataCompleted => 'Метаданные сохранены';

  @override
  String get metadataCancelled =>
      'Отменено или прервано; сохраненные данные не потеряны';

  @override
  String get metadataBusy => 'Поиск метаданных…';

  @override
  String get metadataNotStarted => 'Не распознано';

  @override
  String get metadataFailed =>
      'Не удалось прочитать метаданные. Имеющиеся медиафайлы по-прежнему доступны.';

  @override
  String get metadataConflict =>
      'Метаданные указывают на разные фильмы или сериалы. Выберите правильный вариант.';

  @override
  String get metadataStale =>
      'Данные изменились во время поиска. Повторите поиск.';

  @override
  String get metadataAuth =>
      'Укажите действительный токен доступа для чтения TMDB.';

  @override
  String get metadataOffline =>
      'Сетевой запрос не выполнен. Подключитесь к сети и повторите попытку.';

  @override
  String get metadataPermission =>
      'Источник не разрешает чтение этого вложения.';

  @override
  String get metadataRateLimited =>
      'Слишком много запросов к TMDB. Повторите попытку позже.';

  @override
  String get metadataMissingSource => 'Исходный файл отсутствует';

  @override
  String get metadataForgetToken => 'Удалить токен TMDB';

  @override
  String get metadataTokenSaved => 'Токен TMDB сохранен на этом устройстве.';

  @override
  String get metadataTokenMissing => 'Токен TMDB не настроен.';

  @override
  String get metadataTokenStatusSaved => 'Сохранен';

  @override
  String get metadataTokenStatusMissing => 'Не задан';

  @override
  String get metadataSearch => 'Искать в TMDB';

  @override
  String get aiAssistant => 'Ассистент';

  @override
  String get aiPrivacyNotice =>
      'Ваши сообщения, выбранный контекст и результаты инструментов передаются поставщику модели, который вы настроили.';

  @override
  String get aiWelcome =>
      'Попросите меня найти медиафайл, продолжить просмотр или управлять воспроизведением. Для начала настройте модель.';

  @override
  String get aiYou => 'Вы';

  @override
  String get aiToolResult => 'Результат инструмента';

  @override
  String get aiConfirmAction => 'Подтвердите это изменение';

  @override
  String get aiApprove => 'Разрешить';

  @override
  String get aiInputHint => 'Что хотите посмотреть?';

  @override
  String get aiStop => 'Остановить генерацию';

  @override
  String get aiSend => 'Отправить';

  @override
  String get aiToolFailed => 'Инструмент не завершил работу';

  @override
  String get aiConfigureFirst =>
      'В настройках модели введите URL API, имя модели и API-ключ.';

  @override
  String get aiSendFailed =>
      'Не удалось отправить. Проверьте длину сообщения и повторите попытку.';

  @override
  String get aiCancelled =>
      'Генерация остановлена. Выполненные действия сохранены.';

  @override
  String get aiTimeout =>
      'Время ожидания запроса истекло. Выполненные действия сохранены.';

  @override
  String get aiBudgetReached =>
      'Достигнут лимит действий для этого ответа. Готовые результаты сохранены.';

  @override
  String get aiProviderFailed =>
      'Запрос к модели не выполнен. Проверьте API-ключ, URL и модель.';

  @override
  String get aiInterrupted =>
      'Приложение было закрыто до завершения. Действия не будут выполнены повторно.';

  @override
  String aiTokenUsage(int count) {
    return 'Использовано токенов (по данным провайдера): $count';
  }

  @override
  String get aiModelSettings => 'Настройки модели';

  @override
  String get aiProviderDescription =>
      'API, совместимый с OpenAI. Ключи хранятся только на этом устройстве.';

  @override
  String get aiEndpoint => 'URL API';

  @override
  String get aiModel => 'Название модели';

  @override
  String get aiApiKey => 'API-ключ';

  @override
  String get aiKeyRequired => 'Введите API-ключ';

  @override
  String get aiKeySaved =>
      'Оставьте поле пустым, чтобы не менять сохраненный ключ';

  @override
  String get aiSaveFailed =>
      'Не удалось сохранить. Проверьте конфигурацию и доступ к хранилищу учетных данных.';

  @override
  String aiExecuting(String name) {
    return 'Выполняется $name…';
  }

  @override
  String get aiAuthenticationFailed =>
      'Не удалось пройти аутентификацию. Убедитесь, что API-ключ и URL относятся к одному провайдеру.';

  @override
  String get aiRateLimited =>
      'Превышен лимит запросов провайдера. Повторите попытку позже.';

  @override
  String get aiRequestRateLimited =>
      'Слишком частые запросы. Подождите минуту и повторите попытку.';

  @override
  String get aiDailyQuotaExceeded =>
      'Бесплатный лимит на сегодня исчерпан. Попробуйте завтра или укажите собственный сервис моделей в настройках.';

  @override
  String get aiProviderBusy => 'Сервис модели занят. Повторите попытку позже.';

  @override
  String get aiProtocolMismatch =>
      'Этот URL API или модель не поддерживает запрос. Посмотрите результаты проверки подключения.';

  @override
  String get aiTextToolCall =>
      'После повторной попытки модель по-прежнему возвращает вызовы инструментов в виде текста. Проверьте, поддерживают ли модель и API вызов инструментов.';

  @override
  String get metadataAutomaticQueued => 'Ожидает распознавания';

  @override
  String get metadataAutomaticWaitingConfig =>
      'Добавьте действительный токен TMDB, чтобы метаданные находились автоматически. Импорт локальных NFO и воспроизведение доступны и без него.';

  @override
  String get metadataAutomaticRetry => 'Повторить незавершенные запросы';

  @override
  String metadataAutomaticStatus(
    int queued,
    int running,
    int waiting,
    int failed,
  ) {
    return 'Фоновый поиск · в очереди: $queued · проверяется: $running · нужен выбор: $waiting · ошибок: $failed';
  }

  @override
  String get fileSources => 'Источники файлов';

  @override
  String get nameFileSource => 'Назовите этот источник файлов';

  @override
  String get fileSourceEnable => 'Включить';

  @override
  String get fileSourceDisable => 'Отключить';

  @override
  String get fileSourceDisabled => 'Отключено';

  @override
  String get noFileSources =>
      'Источников файлов пока нет. Добавьте папку, чтобы создать медиатеку.';

  @override
  String get removeFileSourceConfirm => 'Удалить этот источник файлов?';

  @override
  String get libraryEmptyNoMedia =>
      'Медиафайлы не найдены. Запустите сканирование еще раз или проверьте имена файлов.';

  @override
  String get chooseFolderDescription =>
      'Выберите папку как источник файлов. При сканировании медиафайлы добавляются в медиатеку, но не скачиваются.';

  @override
  String get confirmFolder => 'Использовать эту папку';

  @override
  String get libraryNoFileSources =>
      'Источников файлов пока нет. Добавьте папку к подключению в разделе «Источники».';

  @override
  String get sourceTabConnections => 'Подключения';

  @override
  String get sourceTabFileSources => 'Источники файлов';

  @override
  String get aiNewChat => 'Новый чат';

  @override
  String get aiChatHistory => 'История чатов';

  @override
  String get aiShowMedia => 'Показать содержимое главной';

  @override
  String get aiExpandChat => 'Развернуть на главной';

  @override
  String get aiLatest => 'К последним сообщениям';

  @override
  String get aiDraftNext =>
      'Идет ответ. Можно подготовить следующее сообщение.';

  @override
  String get aiSuggestMedia => 'Помоги найти фильм';

  @override
  String get aiSuggestResume => 'На чем я остановился?';

  @override
  String get aiToolPreparing => 'Подготовка';

  @override
  String get aiToolRunning => 'Выполняется';

  @override
  String get aiToolWaiting => 'Ожидает подтверждения';

  @override
  String get aiToolSucceeded => 'Завершено';

  @override
  String get aiToolCancelled => 'Не выполнено или отменено';

  @override
  String get aiActionExpired =>
      'Это действие больше недоступно. Выберите еще раз.';

  @override
  String get aiRemoteImageBlocked => 'Удаленное изображение не загружено';

  @override
  String get aiOpenLink => 'Открыть внешнюю ссылку?';

  @override
  String get aiLinkBlocked => 'Эту ссылку невозможно открыть';

  @override
  String get aiTaskSubmitted => 'Задача отправлена';

  @override
  String get aiPartialFailure => 'Некоторые источники недоступны';

  @override
  String get aiMoreResults =>
      'Есть и другие результаты. Попросите показать следующую страницу.';

  @override
  String get aiNoResults => 'Нет соответствующих результатов';

  @override
  String get aiUntitledChat => 'Новый чат';

  @override
  String get aiHistoryEmpty => 'Чатов пока нет';

  @override
  String get aiReplying => 'Отвечаю…';

  @override
  String get aiToolSummary =>
      'Действия и результаты предоставлены локальными сервисами';

  @override
  String get aiEarlier => 'Загрузить более ранние сообщения';

  @override
  String get anonymousHelp =>
      'Для анонимного доступа оставьте имя пользователя и пароль пустыми.';

  @override
  String get s3AccessKey => 'Access Key ID';

  @override
  String get s3SecretKey => 'Secret Access Key';

  @override
  String get s3AnonymousHelp => 'Для общедоступных бакетов ключи не нужны.';

  @override
  String get s3Region => 'Регион (необязательно, по умолчанию us-east-1)';

  @override
  String get s3PathHint =>
      'Бакет и необязательный префикс, например media/movies';

  @override
  String get remotePathHint =>
      'Например, media/movies; для корневой папки оставьте поле пустым';

  @override
  String get dlnaSearch => 'Искать в локальной сети';

  @override
  String get dlnaSearching => 'Поиск…';

  @override
  String get dlnaNoDevices =>
      'Медиасерверы не найдены. URL-адрес описания устройства можно ввести вручную.';

  @override
  String get lanDiscoveryNoServices =>
      'Службы в локальной сети не найдены. Вы можете ввести адрес сервера вручную.';

  @override
  String get dlnaDevice => 'Устройство';

  @override
  String get dlnaAddress => 'URL описания устройства';

  @override
  String get dlnaAddressHelp =>
      'Заполняется при выборе обнаруженного устройства; вы также можете ввести его вручную.';

  @override
  String get aiOpenExternal => 'Открыть ссылку';

  @override
  String get serverBrowseAll => 'Все';

  @override
  String get serverUnavailable => 'Не удается подключиться к этому серверу';

  @override
  String get serverEmpty => 'Здесь пока ничего нет';

  @override
  String get serverLoadMore => 'Загрузить еще';

  @override
  String get localLibrary => 'Локальная медиатека';

  @override
  String get remoteHomeAccess => 'Удаленный доступ к домашней сети';

  @override
  String get remoteProxy => 'Сервис (прокси frpc)';

  @override
  String get remoteNoProxies =>
      'Удаленных сервисов нет. Присоединитесь к пространству в разделе «Настройки» → «Общий доступ и синхронизация», затем обновите список удаленных сервисов.';

  @override
  String remoteProxyMissing(String name) {
    return '$name (отсутствует в настройках приложения)';
  }

  @override
  String get remoteLanAddress =>
      'HTTPS-адрес сопряженного сервиса в локальной сети';

  @override
  String get remoteLanFingerprint =>
      'SHA-256 сертификата сервиса в локальной сети';

  @override
  String get remoteLanIdentityHelp =>
      'Сверьте отпечаток из 64 шестнадцатеричных цифр через надежный канал. Сертификат также должен пройти системную проверку доверия.';

  @override
  String get remoteAutomatic =>
      'Автоматически: проверенная локальная сеть, иначе удаленно';

  @override
  String get remoteLocalOnly => 'Только локальная сеть';

  @override
  String get remoteRemoteOnly => 'Только удаленно';

  @override
  String get developerMode => 'Режим разработчика';

  @override
  String get developerModeDescription => 'Показать инструменты отладки.';

  @override
  String get debugToolsSwitch => 'Инструменты отладки';

  @override
  String get developerEntryUnlocked =>
      'Раздел разработчика теперь отображается в настройках.';

  @override
  String get developerEntryAlreadyUnlocked =>
      'Раздел разработчика уже отображается.';

  @override
  String developerUnlockRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раза',
      many: '$count раз',
      few: '$count раза',
      one: '$count раз',
    );
    return 'Нажмите еще $_temp0, чтобы открыть раздел разработчика';
  }

  @override
  String get metadataConfigureInSettings =>
      'Чтобы искать, добавьте токен доступа для чтения в разделе «Настройки» → «TMDB».';

  @override
  String get scrapeManagement => 'Импортированные метаданные';

  @override
  String get scrapedCount => 'Элементы с метаданными';

  @override
  String scrapedCountValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента',
      many: '$count элементов',
      few: '$count элемента',
      one: '$count элемент',
    );
    return '$_temp0';
  }

  @override
  String get scrapeStorage => 'Занято места';

  @override
  String scrapeStorageDetail(String database, String artwork) {
    return 'База данных $database · Кэш изображений $artwork';
  }

  @override
  String get scrapeLoading => 'Подсчет…';

  @override
  String get scrapeClear => 'Очистить импортированные метаданные';

  @override
  String get scrapeClearHint =>
      'Удаляет данные из TMDB и NFO, а также кэшированные постеры.';

  @override
  String get scrapeClearTitle => 'Очистить импортированные метаданные?';

  @override
  String get scrapeClearDescription =>
      'Данные из TMDB и NFO, совпадения и загруженные постеры будут удалены безвозвратно. Видеофайлы, прогресс просмотра, данные с медиасерверов и ваши изменения сохранятся. Если TMDB настроен, автоматический поиск начнется заново.';

  @override
  String get scrapeCleared => 'Импортированные метаданные удалены.';

  @override
  String get scrapeClearFailed =>
      'Не удалось очистить. Повторите попытку позже.';

  @override
  String get artworkCacheLimit => 'Лимит кэша изображений';

  @override
  String get artworkCacheLimitDescription =>
      'При заполнении удаляются самые старые загрузки. Заблокированные изображения сохраняются.';

  @override
  String get metadataProgressDone => 'Поиск метаданных завершен';

  @override
  String get edit => 'Изменить';

  @override
  String get refresh => 'Обновить';

  @override
  String get addFileSourceShort => 'Добавить папку';

  @override
  String shelfViewAll(int count) {
    return 'Все · $count';
  }

  @override
  String get recentlyAdded => 'Недавно добавлено';

  @override
  String get homeFeatured => 'Рекомендуем';

  @override
  String get homeHeroDetails => 'Подробности';

  @override
  String get detailResume => 'Продолжить';

  @override
  String detailResumeEpisode(int season, int episode) {
    return 'Продолжить: сезон $season · серия $episode';
  }

  @override
  String get detailMovieParts => 'Части фильма';

  @override
  String moviePartNumber(int number) {
    return 'Часть $number';
  }

  @override
  String detailPlayEpisode(int season, int episode) {
    return 'Смотреть: сезон $season · серия $episode';
  }

  @override
  String detailMinutesLeft(int n) {
    return 'Осталось $n мин.';
  }

  @override
  String detailVersionTag(String tag) {
    return 'Версия · $tag';
  }

  @override
  String get detailStarring => 'В главных ролях';

  @override
  String get detailSource => 'Источник';

  @override
  String get detailMore => 'Ещё';

  @override
  String get tvShows => 'Сериалы';

  @override
  String seasonCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n сезона',
      many: '$n сезонов',
      few: '$n сезона',
      one: '$n сезон',
    );
    return '$_temp0';
  }

  @override
  String seasonEpisodeShort(int season, int episode) {
    return 'Сезон $season, серия $episode';
  }

  @override
  String get detailCastAndCrew => 'Актеры и съемочная группа';

  @override
  String get detailGenres => 'Жанры';

  @override
  String get detailCollection => 'Серия фильмов';

  @override
  String get detailVersions => 'Версии';

  @override
  String get detailViewAll => 'Посмотреть все';

  @override
  String get detailScrollStart => 'В начало';

  @override
  String get detailScrollEnd => 'В конец';

  @override
  String detailEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count серии',
      many: '$count серий',
      few: '$count серии',
      one: '$count серия',
    );
    return '$_temp0';
  }

  @override
  String detailMovieCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n фильма',
      many: '$n фильмов',
      few: '$n фильма',
      one: '$n фильм',
    );
    return '$_temp0';
  }

  @override
  String detailRuntime(int n) {
    return '$n мин.';
  }

  @override
  String get markWatched => 'Отметить как просмотренное';

  @override
  String get markUnwatched => 'Отметить как непросмотренное';

  @override
  String get aiMore => 'Ещё';

  @override
  String get aiGreeting => 'Что хотите посмотреть сегодня вечером?';

  @override
  String get aiSuggestTonight => 'Посоветуй фильм на вечер';

  @override
  String get aiSuggestContinue => 'Продолжить то, что я не досмотрел(а)';

  @override
  String get aiSuggestSciFi => 'Какая фантастика есть в моей медиатеке?';

  @override
  String get aiTestConnection => 'Проверить подключение';

  @override
  String get aiCheckingConnection => 'Проверка подключения…';

  @override
  String get aiConnectionOk =>
      'Проверка подключения пройдена, но настройки еще не сохранены. Нажмите «Сохранить», чтобы применить их.';

  @override
  String get aiConnectionOkNoTools =>
      'Проверка подключения пройдена (инструменты не поддерживаются), но настройки еще не сохранены. Нажмите «Сохранить», чтобы применить их.';

  @override
  String get aiInvalidSettings =>
      'Введите действительный HTTPS-адрес API и название модели.';

  @override
  String get remoteConnectionMode => 'Режим подключения';

  @override
  String get ffmpegSnapshotDebug => 'Отладка снимков FFmpeg';

  @override
  String get ffmpegSnapshotAgain => 'Сделать еще один';

  @override
  String ffmpegSnapshotAt(String time, String duration) {
    return 'Кадр $time из $duration';
  }

  @override
  String ffmpegSnapshotFailed(String reason) {
    return 'Не удалось сделать снимок ($reason).';
  }

  @override
  String get ffmpegUnavailable =>
      'Эта сборка не поддерживает обработку медиа через FFmpeg.';

  @override
  String get asrDebugTitle => 'Отладка звука и субтитров';

  @override
  String get asrChooseEpisode => 'Выберите серию';

  @override
  String get asrSectionResource => 'Текущий ресурс';

  @override
  String get asrSectionInput => 'Входные данные';

  @override
  String get asrSectionBackend => 'Распознавание';

  @override
  String get asrSectionActions => 'Действия';

  @override
  String get asrSectionStatus => 'Статус';

  @override
  String get asrSectionAudio => 'Результат: аудио';

  @override
  String get asrSectionSubtitles => 'Субтитры';

  @override
  String get asrSectionDebug => 'Отладочная информация';

  @override
  String get asrTitle => 'Название';

  @override
  String get asrEpisode => 'Серия';

  @override
  String get asrVersion => 'Версия';

  @override
  String get asrDuration => 'Длительность';

  @override
  String get asrUnknown => 'Неизвестно';

  @override
  String get asrStart => 'Начало (с или мм:сс)';

  @override
  String get asrEnd => 'Конец (с или мм:сс)';

  @override
  String get asrWhole => 'Вся серия';

  @override
  String get asrRangeHint =>
      'Выбраны первые 60 секунд. Чтобы обработать все, выберите «Вся серия».';

  @override
  String get asrWholeUnavailable =>
      'Длительность неизвестна. Выберите диапазон для обработки.';

  @override
  String get asrRangeInvalid =>
      'Время окончания должно быть позже начала и не превышать длительность видео.';

  @override
  String asrChannels(int n) {
    return '$n кан.';
  }

  @override
  String get asrNotDecodable => 'не декодируется';

  @override
  String get asrEmbedded => 'На устройстве';

  @override
  String get asrHttp => 'HTTP-сервис';

  @override
  String get asrNoBackends => 'Настройте сервис или модель распознавания.';

  @override
  String get asrChecking => 'Проверка…';

  @override
  String asrBackendReady(String engine, String revision) {
    return 'Готово · $engine · модель $revision';
  }

  @override
  String asrBackendUnavailable(String reason) {
    return 'Недоступно: $reason';
  }

  @override
  String get asrExtractOnly => 'Только извлечь аудио';

  @override
  String get asrExtractAndTranscribe => 'Извлечь аудио и создать субтитры';

  @override
  String get asrStagePreparing => 'Подготовка медиафайла';

  @override
  String get asrStageExtracting => 'Извлечение аудио';

  @override
  String get asrStageUploading => 'Отправка';

  @override
  String get asrStageQueued => 'В очереди';

  @override
  String get asrStageTranscribing => 'Распознавание речи';

  @override
  String get asrStageFormatting => 'Создание субтитров';

  @override
  String get asrCancelling => 'Отмена…';

  @override
  String get asrCancelled => 'Отменено';

  @override
  String get asrSucceeded => 'Готово';

  @override
  String asrFailed(String reason) {
    return 'Ошибка: $reason';
  }

  @override
  String get asrAudioTrack => 'Дорожка';

  @override
  String get asrAudioFormat => 'Формат';

  @override
  String get asrAudioSize => 'Размер';

  @override
  String get asrAudioReused =>
      'Используется аудио, ранее извлеченное с теми же настройками';

  @override
  String get asrNoSpeech => 'В этом диапазоне речь не распознана.';

  @override
  String get asrWholeResult => 'Вся серия';

  @override
  String asrPartialResult(String start, String end) {
    return 'Выбранный диапазон: $start – $end';
  }

  @override
  String get asrSave => 'Сохранить субтитры';

  @override
  String get asrExport => 'Экспорт…';

  @override
  String get asrExported => 'Экспортировано.';

  @override
  String get asrSaved =>
      'Сохранено. Найдите в списке субтитров пункт с пометкой «Распознанные».';

  @override
  String get asrSavedPartial =>
      'Этот фрагмент сохранен. Найдите в списке субтитров пункт с пометкой «Распознанные».';

  @override
  String get asrSaveHint =>
      'Сохраните новые субтитры перед выходом. Имеющиеся субтитры и воспроизведение не изменятся.';

  @override
  String get asrTaskId => 'ID задачи';

  @override
  String get asrBackendLabel => 'Бэкэнд';

  @override
  String get asrModel => 'Модель';

  @override
  String get asrEngine => 'Движок';

  @override
  String get asrLanguage => 'Язык (auto / zh / en / ru…)';

  @override
  String get asrRemoteJob => 'Удаленная задача';

  @override
  String get asrError => 'Ошибка';

  @override
  String get asrContinue => 'Продолжить';

  @override
  String get asrWholeTitle => 'Обработать видео целиком?';

  @override
  String asrWholeBody(String duration, String size) {
    return 'Длительность $duration, около $size аудио. Это может занять некоторое время.';
  }

  @override
  String get asrUploadTitle => 'Отправить аудио в сервис распознавания?';

  @override
  String asrUploadBody(String host, String range, String insecure) {
    return 'Аудио ($range) будет отправлено на $host. $insecure';
  }

  @override
  String get asrUploadInsecure =>
      'Этот сервис использует HTTP, поэтому аудио передается без шифрования.';

  @override
  String get asrUploadAllow => 'Разрешить отправку';

  @override
  String get asrUploadAuthorized => 'отправка разрешена';

  @override
  String get asrErrorNoAudio => 'В этом файле нет звуковой дорожки.';

  @override
  String get asrErrorDurationUnknown => 'Длительность неизвестна.';

  @override
  String get asrErrorModelMissing => 'Модель не установлена.';

  @override
  String get asrErrorEngineUnavailable =>
      'Распознавание на устройстве не поддерживается в этой версии.';

  @override
  String get asrErrorUnreachable => 'Не удалось подключиться к сервису.';

  @override
  String get asrErrorUnauthorized =>
      'Сервису не удалось подтвердить вход. Проверьте токен доступа.';

  @override
  String get asrErrorUploadConsent =>
      'Отправка в этот сервис еще не разрешена.';

  @override
  String get asrErrorTls => 'Не удалось проверить сертификат сервиса.';

  @override
  String get asrErrorRemoteStream =>
      'Этот источник пока нельзя прочитать локально.';

  @override
  String get asrErrorTrackChanged =>
      'Файл изменился. Выберите звуковую дорожку снова.';

  @override
  String get asrSettingsTitle => 'Распознавание речи';

  @override
  String get asrModelFooter =>
      'Скачайте модель, чтобы использовать ее. Сначала OpenPlayX проверит файл.';

  @override
  String get asrModelDownload => 'Скачать';

  @override
  String asrModelDownloading(String done, String total) {
    return 'Скачивание $done / $total';
  }

  @override
  String get asrModelDownloadFailed =>
      'Не удалось скачать файл, или он не прошел проверку.';

  @override
  String get asrModelImport => 'Импортировать файл модели…';

  @override
  String get asrModelImportRejected =>
      'Размер или контрольная сумма файла модели не совпадает.';

  @override
  String get asrModelInstalled => 'Установлена';

  @override
  String get asrModelInUse => 'Установлена · используется';

  @override
  String get asrModelNotInstalled => 'Не установлена';

  @override
  String get asrModelUse => 'Использовать';

  @override
  String get asrModelRemove => 'Удалить';

  @override
  String get asrServicesTitle => 'Сервисы распознавания';

  @override
  String get asrAddService => 'Добавить HTTP-сервис';

  @override
  String get asrEditService => 'Изменить сервис';

  @override
  String get asrRemoveService => 'Удалить';

  @override
  String get asrServicePrivacy =>
      'Аудио отправляется с вашего разрешения, без ссылок на видео и учетных данных NAS.';

  @override
  String get asrServiceName => 'Название';

  @override
  String get asrServiceUrl => 'URL сервиса';

  @override
  String get asrServiceToken => 'Токен доступа';

  @override
  String get asrServiceUrlInvalid =>
      'Введите адрес https:// без учетных данных (http:// — только если это разрешено ниже).';

  @override
  String get asrServiceInvalid => 'Проверьте модель и язык.';

  @override
  String get asrAllowHttp =>
      'Разрешить HTTP без шифрования (только локальная сеть)';

  @override
  String get asrAllowHttpHint =>
      'Аудио будет передаваться без шифрования. Проверка сертификатов HTTPS никогда не отключается.';

  @override
  String get asrInstallModel => 'Установите или выберите модель';

  @override
  String get asrRecheck => 'Проверить снова';

  @override
  String asrTranscribeBlocked(String reason) {
    return 'Распознавание недоступно: $reason';
  }

  @override
  String get embeddedSubtitles => 'Встроенные субтитры';

  @override
  String get externalSubtitles => 'Внешние субтитры';

  @override
  String get recognizedSubtitles => 'Распознанные субтитры';

  @override
  String get recognizedSubtitleBadge => 'Распознанные';

  @override
  String recognizedSubtitleTitle(String time) {
    return 'Сохранено: $time';
  }

  @override
  String recognizedSubtitlePartial(String start, String end) {
    return 'Фрагмент $start–$end';
  }

  @override
  String get recognizedSubtitleFull => 'Вся серия';

  @override
  String get addSourceConnection => 'Добавить подключение';

  @override
  String get sourcesDescription =>
      'Подключите сервер, облачный диск или папку.';

  @override
  String sourceActions(String name) {
    return 'Действия для $name';
  }

  @override
  String get browseSourceFiles => 'Просмотреть файлы';

  @override
  String get sourceAwaitingVerification => 'Ожидает проверки';

  @override
  String sourceFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count источника файлов',
      many: '$count источников файлов',
      few: '$count источника файлов',
      one: '$count источник файлов',
    );
    return '$_temp0';
  }

  @override
  String get sourceRootFolder => 'Корневая папка';

  @override
  String get rescanFileSource => 'Сканировать снова';

  @override
  String plAbASet(String time) {
    return 'Точка A: $time';
  }

  @override
  String get plAbClear => 'Сбросить повтор A–B';

  @override
  String get plAbCleared => 'Повтор A–B сброшен';

  @override
  String get plAbLoop => 'Повтор A–B';

  @override
  String plAbLooping(String a, String b) {
    return 'Повтор $a – $b';
  }

  @override
  String get plAbSetA => 'Задать точку A';

  @override
  String get plAbSetB => 'Задать точку B';

  @override
  String get plAdvancedTools => 'Панель дополнительных инструментов';

  @override
  String get plAspectDefault => 'По умолчанию';

  @override
  String get plAspectRatio => 'Соотношение сторон';

  @override
  String get plAudioDelay => 'Задержка звука';

  @override
  String plBoosting(String speed) {
    return 'Ускорение $speed · Отпустите, чтобы вернуть скорость';
  }

  @override
  String get plDelayHint =>
      'При положительных значениях звук или субтитры появляются позже.';

  @override
  String get plExitFullscreen => 'Выйти из полноэкранного режима';

  @override
  String get plFaster => 'Быстрее';

  @override
  String get plFitBest => 'Оптимально';

  @override
  String get plFitFill => 'Заполнить';

  @override
  String get plFitMode => 'Размер изображения';

  @override
  String get plFitOriginal => 'Исходный размер';

  @override
  String get plFullscreen => 'Полный экран';

  @override
  String get plGo => 'Перейти';

  @override
  String get plInfo => 'Информация';

  @override
  String get plInfoDuration => 'Длительность';

  @override
  String get plInfoResolution => 'Разрешение';

  @override
  String get plInfoTitle => 'Название';

  @override
  String get plJumpBackMedium => 'Назад на 1 минуту';

  @override
  String get plJumpExtraShort => 'Перемотка на 3 секунды';

  @override
  String get plJumpForwardMedium => 'Вперед на 1 минуту';

  @override
  String get plJumpLong => 'Перемотка на 5 минут';

  @override
  String plJumpSeconds(String seconds) {
    return '$seconds с';
  }

  @override
  String get plJumpToTime => 'Перейти к моменту';

  @override
  String get plJumpToTimeInvalid =>
      'Введите время, например 1:23:45 или 12:30.';

  @override
  String get plLoadSubtitle => 'Загрузить файл субтитров…';

  @override
  String get plLockShort => 'Заблокировать';

  @override
  String get plMediaInfo => 'Сведения о медиафайле';

  @override
  String get plMenuAudio => 'Аудио';

  @override
  String get plMenuPlayback => 'Воспроизведение';

  @override
  String get plMenuSubtitle => 'Субтитры';

  @override
  String get plMenuVideo => 'Видео';

  @override
  String get plMenuView => 'Вид';

  @override
  String get plMute => 'Отключить звук';

  @override
  String get plMuted => 'Без звука';

  @override
  String get plNextAudioTrack => 'Следующая звуковая дорожка';

  @override
  String get plNextSubtitle => 'Следующие субтитры';

  @override
  String get plNormalSpeed => 'Нормальная скорость';

  @override
  String get plOrientationShort => 'Поворот';

  @override
  String get plPicture => 'Изображение';

  @override
  String get plPictureAndSound => 'Изображение и звук';

  @override
  String get plInvertColors => 'Инвертировать цвета';

  @override
  String get plInvertColorsOn => 'Вкл.';

  @override
  String get plInvertColorsOff => 'Выкл.';

  @override
  String get plInvertColorsUnavailable => 'Недоступно';

  @override
  String get plInvertColorsFailed =>
      'Не удалось переключить инверсию цветов видео.';

  @override
  String get plRepeatMode => 'Повтор';

  @override
  String get plRepeatOff => 'Без повтора';

  @override
  String get plRepeatOne => 'Повторять текущее';

  @override
  String get plReset => 'Сбросить';

  @override
  String get plSettingsAndEffects => 'Настройки и эффекты';

  @override
  String get plShortcuts => 'Сочетания клавиш';

  @override
  String plShortcutJump(String time) {
    return 'Перемотка на $time';
  }

  @override
  String get plSpeedFine => 'Точная настройка скорости';

  @override
  String get plPreviousSubtitle => 'Предыдущие субтитры';

  @override
  String get plShortcutFocus => 'Следующий элемент';

  @override
  String get plShortcutClose => 'Закрыть или назад на уровень';

  @override
  String get plShortcutTimeline => 'Шкала времени (сначала Tab)';

  @override
  String get plShortcutPreview => 'Предпросмотр позиции';

  @override
  String get plShortcutEnds => 'Предпросмотр начала / конца';

  @override
  String get plShortcutCommit => 'Перейти к позиции';

  @override
  String get plShortcutDiscard => 'Отменить предпросмотр';

  @override
  String get plShowPosition => 'Показать позицию';

  @override
  String get plSleepEndOfItem => 'В конце видео';

  @override
  String get plSleepFinished => 'Таймер сна приостановил воспроизведение';

  @override
  String plSleepMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      many: '$minutes минут',
      few: '$minutes минуты',
      one: '$minutes минута',
    );
    return '$_temp0';
  }

  @override
  String get plSleepOff => 'Выкл.';

  @override
  String get plSleepShort => 'Сон';

  @override
  String get plSleepTimer => 'Таймер сна';

  @override
  String get plSlideToUnlock => 'Сдвиньте вправо, чтобы разблокировать';

  @override
  String get plSlower => 'Медленнее';

  @override
  String get plSnapshot => 'Снимок';

  @override
  String get plSnapshotFailed => 'Не удалось сохранить снимок';

  @override
  String plSnapshotSaved(String path) {
    return 'Снимок сохранен: $path';
  }

  @override
  String get plSnapshotSavedToPhotos => 'Снимок сохранен в ваши фото';

  @override
  String get plSnapshotPhotosDenied =>
      'У OpenPlayX нет разрешения добавлять фото. Разрешите это в настройках системы и повторите попытку.';

  @override
  String get plSpeedShort => 'Скорость';

  @override
  String get plStatistics => 'Статистика';

  @override
  String get plStatsAudio => 'Аудиоблоки: воспроизведено/потеряно';

  @override
  String get plStatsDemux => 'Битрейт демультиплексора';

  @override
  String get plStatsDecoding => 'Декодирование видео';

  @override
  String get plDecodingHardware => 'Аппаратное';

  @override
  String get plDecodingSoftware => 'Программное';

  @override
  String get plDecodingUnknown => 'Неизвестно';

  @override
  String get plStatsFrames => 'Кадры: показано/потеряно';

  @override
  String get plStatsInput => 'Входной битрейт';

  @override
  String get plStatsOverlay => 'Статистика поверх видео';

  @override
  String get plStatsRead => 'Скорость чтения';

  @override
  String get plStop => 'Остановить';

  @override
  String get plSubtitleDelay => 'Задержка субтитров';

  @override
  String get plSync => 'Синхронизация';

  @override
  String get plTimeTooltip =>
      'Щелчок: общее/оставшееся время · Двойной щелчок: переход к моменту';

  @override
  String get plToggleControls => 'Показать/скрыть элементы управления';

  @override
  String get plToggleSubtitles => 'Субтитры вкл./выкл.';

  @override
  String get plTrackAudio => 'Аудио';

  @override
  String get plTracks => 'Аудио и субтитры';

  @override
  String get plTracksShort => 'Дорожки';

  @override
  String get plTrackSubtitle => 'Субтитры';

  @override
  String get plTrackVideo => 'Видео';

  @override
  String get plUnsupported => 'Недоступно в этом плеере';

  @override
  String get plZoom => 'Масштаб';

  @override
  String get plZoomOriginal => 'Исходный';

  @override
  String get plMenuPlaybackControl => 'Управление воспроизведением';

  @override
  String plBoostingShort(String speed) {
    return 'Ускорение $speed';
  }

  @override
  String get plSeekWaiting => 'Переход…';

  @override
  String get plSeekBuffering => 'Буферизация…';

  @override
  String get plSeekFailed => 'Не удалось перейти';

  @override
  String get plSeekTimedOut => 'Время ожидания перехода истекло';

  @override
  String get plTooSlow =>
      'Видео слишком требовательно, чтобы плавно воспроизводиться на этом устройстве. Попробуйте версию с меньшим битрейтом или более мощное устройство.';

  @override
  String plTooSlowSwitch(String quality) {
    return 'Переключить на $quality';
  }

  @override
  String get plTooSlowSwitchLighter => 'Переключить на меньший битрейт';

  @override
  String get plLayerNotice =>
      'В этом видео есть слой улучшения Dolby Vision (FEL). Это устройство не объединяет его и воспроизводит основное изображение.';

  @override
  String get plLayerNoticeNever => 'Больше не напоминать';

  @override
  String get plLayerNoticeOff =>
      'Напоминание отключено. Его можно снова включить в разделе «Настройки > Плеер».';

  @override
  String get plStatsLayer => 'Слой улучшения Dolby Vision';

  @override
  String get plStatsLayerCombined => 'Объединён';

  @override
  String get plStatsLayerMissing => 'Не объединён';

  @override
  String get plPrefLayerNotice => 'Напоминание о слое улучшения Dolby Vision';

  @override
  String get plPrefLayerNoticeHint =>
      'Сообщает один раз для каждого видео, если слой улучшения (FEL) не объединён.';

  @override
  String get plTooSlowDismiss => 'Понятно';

  @override
  String get plTooSlowFailed => 'Не удалось сменить версию';

  @override
  String plSeekDone(String time) {
    return 'Позиция: $time';
  }

  @override
  String get plPreciseSeek => 'Точная перемотка';

  @override
  String get plSeekReleaseToCancel => 'Отпустите, чтобы отменить';

  @override
  String get plSeekOrigin => 'Исходная позиция';

  @override
  String get plAtStart => 'Уже в начале';

  @override
  String get plAtEnd => 'Уже в конце';

  @override
  String get plSwipeUpToLock => 'Проведите пальцем вверх, чтобы заблокировать';

  @override
  String plSpeedLocked(String speed) {
    return 'Скорость зафиксирована: $speed';
  }

  @override
  String get plExternalSubtitleShort => '+ Внешние';

  @override
  String get listSeparator => ', ';

  @override
  String get remoteAccess => 'Удаленный доступ';

  @override
  String get remoteHomeAndRoutes => 'Дом и маршруты подключения';

  @override
  String get remoteImportTitle => 'Импортировать удаленную конфигурацию';

  @override
  String get remoteImportFooter =>
      'Вставьте конфигурацию приложения, экспортированную из Relay. Она вступит в силу сразу после импорта.';

  @override
  String get remoteImportPlaceholder => 'JSON конфигурации приложения';

  @override
  String get remoteImport => 'Импортировать';

  @override
  String get remoteImporting => 'Импорт…';

  @override
  String get remoteImported => 'Импортировано и применено.';

  @override
  String get remoteClearConfirmTitle => 'Очистить удаленную конфигурацию?';

  @override
  String get remoteClearConfirmMessage =>
      'Удаленная конфигурация и учетные данные будут удалены с этого устройства. Чтобы восстановить удаленный доступ, импортируйте их снова.';

  @override
  String get remoteClear => 'Очистить';

  @override
  String get remoteClearing => 'Очистка…';

  @override
  String get remoteCleared => 'Удаленная конфигурация очищена.';

  @override
  String get remoteNotImported => 'Еще не импортировано';

  @override
  String get remoteNotImportedHint =>
      'Нажмите «Импортировать», чтобы добавить удаленную конфигурацию.';

  @override
  String get remoteServerName => 'Имя сервера';

  @override
  String get remoteCredentials => 'Учетные данные';

  @override
  String get remoteCredentialsSecure =>
      'Сохранены в защищенном хранилище системы';

  @override
  String get remoteProxyUnused => 'Не используется ни одним источником';

  @override
  String remoteProxyUsedBy(String sources) {
    return 'Источники: $sources';
  }

  @override
  String remoteProxyPort(int port) {
    return 'Порт $port';
  }

  @override
  String get remoteConnectionDetails => 'Сведения о подключении';

  @override
  String get remoteRelayServer => 'Сервер Relay';

  @override
  String get remoteRelayFooter =>
      'Все приложение использует это подключение. Учетные данные хранятся в защищенном хранилище системы.';

  @override
  String get remoteAvailableServices => 'Доступные сервисы';

  @override
  String get remoteAvailableServicesFooter =>
      'Сервисы предоставляет текущее пространство. Выберите сервис в разделе «Изменить медиаисточник» → «Удаленный доступ к домашней сети».';

  @override
  String get remoteNeedsAttention => 'Требует внимания';

  @override
  String get remoteSourceProxyMissing =>
      'В этом пространстве сервис недоступен удаленно.';

  @override
  String get statusConfigured => 'Настроено';

  @override
  String get statusNotConfigured => 'Не настроено';

  @override
  String get statusAvailable => 'Доступно';

  @override
  String get statusUnavailable => 'Недоступно';

  @override
  String get plgGroupModel => 'Модели';

  @override
  String get plgGroupExternal => 'Внешние возможности';

  @override
  String get plgGroupBuiltIn => 'Встроенные возможности';

  @override
  String get plgGroupModelDescription =>
      'Настройте модель, которую использует агент';

  @override
  String get plgGroupExternalDescription =>
      'Ваши собственные или облачные сервисы, которые вы добавляете';

  @override
  String get plgGroupBuiltInDescription =>
      'Поставляются с приложением и по умолчанию включены';

  @override
  String plgCount(int count) {
    return '$count';
  }

  @override
  String extToolCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count инструмента',
      many: '$count инструментов',
      few: '$count инструмента',
      one: '$count инструмент',
    );
    return '$_temp0';
  }

  @override
  String plgInstanceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count подключения',
      many: '$count подключений',
      few: '$count подключения',
      one: '$count подключение',
    );
    return '$_temp0';
  }

  @override
  String get plgExternalHint =>
      'Введите адрес и токен, чтобы сервис определился и настроился автоматически';

  @override
  String get plgExternalEmpty => 'Внешних сервисов пока нет';

  @override
  String get extConfigureTitle => 'Настройка внешней возможности';

  @override
  String plgBuiltInHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count встроенной возможности',
      many: '$count встроенных возможностей',
      few: '$count встроенные возможности',
      one: '$count встроенная возможность',
    );
    return '$_temp0. Встроенная поддержка означает, что возможность есть в приложении; подключение к удаленным источникам все равно нужно проверить.';
  }

  @override
  String plgShowUnconfigured(int count) {
    return 'Показать ненастроенные ($count)';
  }

  @override
  String get plgHideUnconfigured => 'Скрыть ненастроенные';

  @override
  String get plgNoneConfigured => 'Пока ничего не настроено';

  @override
  String plgGroupEmpty(String group) {
    return '$group: пока ничего нет';
  }

  @override
  String get plgNoAssistant => 'В этой сборке нет ИИ-помощника';

  @override
  String get plgSelectForDetail =>
      'Выберите элемент, чтобы увидеть подробности';

  @override
  String get plgDeviceUnsupported => 'Не поддерживается на этом устройстве';

  @override
  String get plgTemporarilyUnavailable => 'Временно недоступно';

  @override
  String get plgDisabled => 'Плагин отключен';

  @override
  String plgDisableConfirmTitle(String name) {
    return 'Отключить «$name»?';
  }

  @override
  String get plgImpactIntro =>
      'Новые вызовы сразу блокируются. Настройки экземпляра, созданные субтитры и история сохраняются.';

  @override
  String plgImpactPlaying(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count активного сеанса воспроизведения продолжатся до конца, после чего их подключения будут закрыты.',
      many:
          '$count активных сеансов воспроизведения продолжатся до конца, после чего их подключения будут закрыты.',
      few:
          '$count активных сеанса воспроизведения продолжатся до конца, после чего их подключения будут закрыты.',
      one:
          '$count активный сеанс воспроизведения продолжится до конца, после чего его подключение будет закрыто.',
    );
    return '$_temp0';
  }

  @override
  String plgImpactRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count выполняющегося запроса будут освобождены после завершения.',
      many: '$count выполняющихся запросов будут освобождены после завершения.',
      few: '$count выполняющихся запроса будут освобождены после завершения.',
      one: '$count выполняющийся запрос будет освобожден после завершения.',
    );
    return '$_temp0';
  }

  @override
  String plgImpactInstances(String instances) {
    return 'Затронутые экземпляры: $instances.';
  }

  @override
  String get actionFailedRetry => 'Что-то пошло не так. Попробуйте еще раз.';

  @override
  String get plgUnavailableReason => 'Причина недоступности';

  @override
  String get plgSwitch => 'Переключатель плагина';

  @override
  String get plgSwitchOn => 'Принимает новые вызовы';

  @override
  String get plgSwitchOff =>
      'Новые вызовы заблокированы; настройки экземпляра сохранены';

  @override
  String get plgLocation => 'Где выполняется';

  @override
  String get plgLocationDevice => 'Выполняется на этом устройстве';

  @override
  String get plgLocationNetwork =>
      'Приложение подключается с этого устройства к настроенному вами хранилищу';

  @override
  String get plgLocationSelfHosted =>
      'Приложение запускает адаптер на этом устройстве, а сама работа выполняется на настроенном вами сервере';

  @override
  String get plgLocationCloudApi =>
      'Приложение обращается к облачному API с этого устройства';

  @override
  String get plgDependencies => 'Зависимости';

  @override
  String plgDependency(String name, String status) {
    return '$name ($status)';
  }

  @override
  String get plgCapabilities => 'Возможности';

  @override
  String get plgCapabilitiesFooter =>
      'Перечислены только методы, которые фактически реализует этот плагин.';

  @override
  String plgInstancesTitle(int count) {
    return 'Подключения ($count)';
  }

  @override
  String plgInstanceBusy(int playing, int running) {
    return 'Используется: воспроизведений — $playing, запросов — $running';
  }

  @override
  String get plgNoInstances => 'Нет подключений';

  @override
  String get plgOpenSettings => 'Открыть настройки';

  @override
  String get plgManageSources => 'Управление подключениями';

  @override
  String get plgRuntime => 'Статус и диагностика';

  @override
  String plgRevisions(String saved, String applied) {
    return 'Сохраненная ревизия: $saved · Действующая: $applied';
  }

  @override
  String get plgNotApplied => 'еще нет';

  @override
  String get plgPendingApply =>
      'Новые настройки ожидают применения; текущие вызовы обслуживает старая ревизия';

  @override
  String plgActivity(int playing, int running) {
    return 'Активных воспроизведений: $playing · Выполняется запросов: $running';
  }

  @override
  String plgLastError(String code) {
    return 'Последняя ошибка: $code';
  }

  @override
  String get plgRefreshStatus => 'Обновить статус';

  @override
  String get plgCopyDiagnostics => 'Скопировать обезличенную диагностику';

  @override
  String get plgCopyDiagnosticsHint => 'Без адресов, аккаунтов, путей и ключей';

  @override
  String get plgDiagnosticsCopied => 'Диагностика скопирована';

  @override
  String get extConnectionOk => 'Подключение работает';

  @override
  String extRemoveConfirmTitle(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get extRemoveConfirmMessage =>
      'Адрес и токен будут удалены из приложения. Данные на сервере останутся без изменений.';

  @override
  String get extNeedsRecheck => 'Обновите инструменты, чтобы использовать этот';

  @override
  String extToolAiUnavailable(String problem) {
    return 'Недоступно для ИИ: $problem';
  }

  @override
  String get extToolNeedsConfirm => 'Сначала запрашивает ваше подтверждение';

  @override
  String get extAiServiceUnavailable =>
      'Сервис недоступен, поэтому ИИ сейчас не может к нему обращаться';

  @override
  String get extAiNeedsRecheck =>
      'Выберите «Обновить инструменты», чтобы загрузить сведения об инструменте.';

  @override
  String extAiSummary(int usable, int total) {
    return 'ИИ может использовать $usable из $total инструментов. Любые изменения вы сначала подтверждаете.';
  }

  @override
  String get extRemoved => 'Эта внешняя возможность удалена';

  @override
  String extVersion(String version) {
    return 'Версия $version';
  }

  @override
  String get extAiCalls => 'Вызовы ИИ';

  @override
  String extToolsTitle(int count) {
    return 'Инструменты ($count)';
  }

  @override
  String get extNoTools => 'Нет инструментов';

  @override
  String get extRecheck => 'Обновить инструменты';

  @override
  String get extCheckAccess => 'Проверить доступ к сервису';

  @override
  String get extConnecting => 'Подключение и определение…';

  @override
  String extAdded(String name) {
    return 'Добавлено: «$name»';
  }

  @override
  String get extConfigureFooter =>
      'Введите адрес сервиса и токен. Приложение получит список инструментов сервиса по MCP.';

  @override
  String get extOfficialProviders => 'Официальные сервисы';

  @override
  String get extOfficialTvmaze =>
      'Поиск сериалов и дат выхода следующих серий. Запросы отправляются напрямую в TVmaze.';

  @override
  String get extOfficialAnilist =>
      'Поиск общедоступных сведений об аниме. Запросы отправляются напрямую в AniList.';

  @override
  String get extOfficialTavily =>
      'Поиск в интернете с вашим ключом и квотой Tavily.';

  @override
  String get extOfficialEnable => 'Включить';

  @override
  String get extOfficialConnectTavily => 'Подключить Tavily';

  @override
  String get extOfficialGetKey => 'Получить API-ключ';

  @override
  String get extOfficialKey => 'API-ключ Tavily';

  @override
  String get extOfficialKeyNotice =>
      'OpenPlayX хранит API-ключ только до закрытия приложения. После выхода его нужно ввести снова. При проверке выполняется один поиск Tavily, который может израсходовать кредиты вашего аккаунта.';

  @override
  String get tavilyGetKeyStep => '1. Получите API-ключ Tavily';

  @override
  String get tavilyGetKeyStepHint =>
      'Войдите в панель управления Tavily и скопируйте свой API-ключ.';

  @override
  String get tavilyConnectStep => '2. Вставьте ключ и подключитесь';

  @override
  String get tavilyConnectStepHint =>
      'Вставьте ключ в поле выше, затем нажмите «Проверить и подключить».';

  @override
  String get extOfficialVerify => 'Проверить и подключить';

  @override
  String get extOfficialQuota =>
      'Достигнут лимит запросов или квота сервиса. Повторите попытку позже.';

  @override
  String get extOfficialUpdateKey => 'Обновить API-ключ';

  @override
  String get extOfficialEnableTvmaze => 'Включить TVmaze';

  @override
  String get extOfficialEnableAnilist => 'Включить AniList';

  @override
  String get extOfficialSearchTvmaze => 'Поиск в TVmaze';

  @override
  String get extOfficialSearchAnilist => 'Поиск в AniList';

  @override
  String get extOfficialSearchTavily => 'Поиск в Tavily';

  @override
  String get extPresets => 'Входит в состав OpenPlayX';

  @override
  String get extPresetHint =>
      'Нажмите, чтобы добавить. Адрес и токен не нужны.';

  @override
  String get extServiceAddress => 'Адрес сервиса';

  @override
  String get extAccessToken => 'Токен доступа';

  @override
  String get extNameOptional => 'Название (необязательно)';

  @override
  String get extDetected => 'Обнаружено';

  @override
  String get extTools => 'Инструменты';

  @override
  String get extConnect => 'Подключить и определить';

  @override
  String get scanStatusPending => 'Не сканировалось';

  @override
  String get scanStatusScanning => 'Сканирование';

  @override
  String get scanStatusDone => 'Сканирование завершено';

  @override
  String get scanStatusFailed => 'Не удалось просканировать';

  @override
  String get scanStatusInterrupted => 'Сканирование прервано';

  @override
  String get scanRescanHint => 'Запустите сканирование еще раз';

  @override
  String get libraryDbTooNew =>
      'Медиатека создана в более новой версии. Обновите приложение.';

  @override
  String get errConfigUnknownFields =>
      'Конфигурация содержит неизвестные поля; исходную конфигурацию необходимо сохранить.';

  @override
  String get errRemoteKinds =>
      'Удалённый доступ поддерживает Jellyfin, Emby, Plex, SMB, WebDAV и SFTP.';

  @override
  String get errRemoteProtocolMismatch =>
      'Протокол удаленного сервиса не совпадает; SMB сейчас поддерживает только удаленный режим.';

  @override
  String get errConfigVersionNoOverwrite =>
      'Несовместимая версия конфигурации; ее нельзя перезаписать.';

  @override
  String get errAddressRequired => 'Введите адрес.';

  @override
  String get errTimeoutConcurrency =>
      'Время ожидания запроса должно быть от 1 до 120 секунд, число одновременных запросов — от 1 до 8.';

  @override
  String get errScopeCount =>
      'Укажите хотя бы одну область доступа; не более 100 областей и 100 исключений.';

  @override
  String get errScopeRelative =>
      'Области доступа и исключения должны быть относительными путями внутри корневой папки; .. и абсолютные пути не допускаются.';

  @override
  String get errBrowseModeUnsupported =>
      'Плагин не поддерживает такой режим просмотра.';

  @override
  String get errNoSearchIndex =>
      'Этот плагин пока не поддерживает поиск и фоновую индексацию.';

  @override
  String get errLibraryNoDirPolicy =>
      'Источники-медиатеки пока не поддерживают правила для папок.';

  @override
  String get errChooseLocalFolder => 'Выберите локальную папку.';

  @override
  String get errAddressRelativeSegments =>
      'Адрес не может содержать сегменты относительного пути.';

  @override
  String get errInvalidServerAddress =>
      'Введите действительный адрес сервера; учетные данные укажите в отдельных полях.';

  @override
  String get errSmbAddressFormat =>
      'SMB использует стандартный порт 445: smb://хост/общая-папка/вложенная-папка.';

  @override
  String errUserIdRequired(String kind) {
    return 'Введите ID пользователя $kind.';
  }

  @override
  String get errSftpUsernameRequired => 'Введите имя пользователя SFTP.';

  @override
  String get errServerAddressRequired => 'Введите адрес сервера.';

  @override
  String get errInvalidHost =>
      'Введите действительный IP-адрес, имя хоста или адрес сервера.';

  @override
  String get errPortRange => 'Порт должен быть от 1 до 65535.';

  @override
  String get errSmbPort =>
      'Поддерживается только стандартный порт SMB 445. Укажите адрес без другого порта, например 192.168.1.10 или smb://192.168.1.10/Movies.';

  @override
  String get errPathDots => 'Путь не может содержать «.» или «..».';

  @override
  String get errSignInFailed =>
      'Не удалось войти. Проверьте имя пользователя и пароль или авторизуйтесь еще раз.';

  @override
  String get errAddressRedirected =>
      'Адрес перенаправляет на другой. Введите фактический адрес сервера.';

  @override
  String get errCannotConnectService =>
      'Невозможно подключиться к сервису. Проверьте адрес и сеть.';

  @override
  String get errConnectTimeout =>
      'Время ожидания подключения истекло. Повторите попытку.';

  @override
  String errKindUsernameRequired(String kind) {
    return 'Введите имя пользователя $kind.';
  }

  @override
  String get errNoValidSignIn =>
      'Сервер не вернул действительный результат входа.';

  @override
  String get errPlexSessionExpired =>
      'Срок действия входа истек. Войдите в Plex снова.';

  @override
  String get errPlexServerUnreachable =>
      'Не удается подключиться к этому серверу Plex. Убедитесь, что он в сети.';

  @override
  String errDlnaHttp(int status) {
    return 'Запрос к устройству DLNA не выполнен (HTTP $status).';
  }

  @override
  String get errDlnaForeignHost =>
      'Устройство DLNA вернуло адрес другого хоста.';

  @override
  String get errDlnaNotMediaServer =>
      'Это устройство не является медиасервером (нет службы каталога содержимого).';

  @override
  String get errChooseFolder => 'Выберите папку.';

  @override
  String get untitled => 'Без названия';

  @override
  String get errChooseVideoOrAudio => 'Выберите видео или аудио.';

  @override
  String get errNoPlayableAddress =>
      'У этого элемента нет адреса для воспроизведения.';

  @override
  String get plexPartMedia => 'Медиафайлы';

  @override
  String get errPathOutsideRoot =>
      'Путь находится за пределами заданной корневой папки.';

  @override
  String get errOutsideScope =>
      'У этого подключения нет доступа к данной папке.';

  @override
  String get errAttachmentTooLarge => 'Вложение слишком большое';

  @override
  String errServiceAccessDenied(String service, int status) {
    return '$service: доступ запрещен (HTTP $status). Проверьте имя пользователя и пароль.';
  }

  @override
  String get errFileNotFound => 'Файл или папка не существует.';

  @override
  String errServiceRequestFailed(String service, int status) {
    return '$service: запрос не выполнен (HTTP $status).';
  }

  @override
  String get errFtpRefused => 'FTP-сервер отклонил подключение.';

  @override
  String get errFtpLogin =>
      'Не удалось войти на FTP-сервер. Проверьте имя пользователя и пароль.';

  @override
  String get errFtpNoBinary => 'Сервер FTP не поддерживает двоичную передачу.';

  @override
  String get errPathChars => 'Путь содержит неподдерживаемые символы.';

  @override
  String get errFtpNoPassive => 'Сервер FTP не поддерживает пассивный режим.';

  @override
  String get errFolderNotFoundOrDenied =>
      'Папка не существует, или у вас нет к ней доступа.';

  @override
  String get errFtpList => 'Не удалось получить список файлов папки по FTP.';

  @override
  String get errFtpNoResume =>
      'FTP-сервер не поддерживает докачку, поэтому перемотка недоступна.';

  @override
  String get errFtpRead => 'Невозможно прочитать этот файл FTP.';

  @override
  String get errFtpNoSize =>
      'FTP-сервер не сообщил размер файла, поэтому воспроизвести его нельзя.';

  @override
  String get errSftpLogin =>
      'Не удалось войти по SFTP. Проверьте имя пользователя и пароль.';

  @override
  String get errSftpDisabled => 'На сервере не включен SFTP.';

  @override
  String get errPathDenied => 'Нет разрешения на доступ к этому пути.';

  @override
  String get errSftpRequest => 'Запрос SFTP не выполнен.';

  @override
  String get errSftpConnect => 'Не удалось подключиться по SFTP.';

  @override
  String get errSftpPlay => 'Невозможно воспроизвести этот файл SFTP.';

  @override
  String get errChooseFile => 'Выберите файл.';

  @override
  String get errConnectionClosed => 'Подключение закрыто.';

  @override
  String get errUnsafeResourceUrl =>
      'Медиасервис вернул небезопасный адрес ресурса.';

  @override
  String errMediaServerHttp(int status) {
    return 'Запрос к медиасервису не выполнен (HTTP $status). Проверьте адрес и учетные данные.';
  }

  @override
  String get errServerArtworkUnavailable => 'Изображение с сервера недоступно';

  @override
  String get errImageTooLarge => 'Изображение слишком большое';

  @override
  String get errNoPlayableVersion =>
      'У этого медиафайла нет версии для воспроизведения.';

  @override
  String get errReselectVersion =>
      'Вернитесь в медиатеку и выберите версию заново.';

  @override
  String get errServerIdentityMismatch =>
      'Идентификатор элемента на сервере не совпадает';

  @override
  String plexPartLabel(int index, String container) {
    return 'Файл $index · $container';
  }

  @override
  String get errNoPlayableFile => 'Здесь нет файла для воспроизведения.';

  @override
  String get errMultiPartUnsupported =>
      'У этого медиафайла несколько версий или частей; прямое воспроизведение пока не поддерживается.';

  @override
  String get errMetadataNotThisServer =>
      'Запрос метаданных относится к другому экземпляру сервера';

  @override
  String get errArtworkNotThisServer =>
      'Изображение относится к другому экземпляру сервера';

  @override
  String get srcFieldFolder => 'Папка';

  @override
  String get srcFieldWorkgroup => 'Рабочая группа (необязательно)';

  @override
  String get srcFieldRegion => 'Регион (необязательно)';

  @override
  String srcFieldRequired(String field) {
    return 'Заполните поле «$field».';
  }

  @override
  String get errResourceNotThisSource =>
      'Ресурс не относится к этому медиаисточнику.';

  @override
  String get errOutsideAuthorizedFolder =>
      'Файл находится за пределами разрешенной папки.';

  @override
  String get errOutsideSmbShare =>
      'Путь находится за пределами настроенной общей папки SMB.';

  @override
  String get errSmbListShares =>
      'Не удается получить список общих папок. Укажите путь к общей папке в разделе «Дополнительно» и повторите попытку.';

  @override
  String get errSmbPlay => 'Невозможно воспроизвести этот файл SMB.';

  @override
  String get errAttachmentNotFound => 'Вложение не найдено';

  @override
  String get errInvalidFileName => 'Недопустимое имя файла.';

  @override
  String get errUnknownWriteShare =>
      'Невозможно определить, в какую общую папку выполнять запись.';

  @override
  String get errOpenPlayXFolderBlocked =>
      'В общей папке уже есть файл с таким именем, поэтому создать папку OpenPlayX нельзя.';

  @override
  String get errTooManySameName =>
      'Слишком много файлов с одинаковым именем. Сначала наведите порядок в папке OpenPlayX.';

  @override
  String get errTempNameConflict =>
      'Конфликт имен временных файлов. Повторите попытку.';

  @override
  String get errUploadIncomplete =>
      'Файл отправлен не полностью; временный файл удален.';

  @override
  String get errSmbWrite =>
      'Не удалось записать данные по SMB. Убедитесь, что у аккаунта есть право записи в эту общую папку.';

  @override
  String get errAttachmentTypeOrLimit =>
      'Неподдерживаемый тип вложения или превышен лимит чтения';

  @override
  String get errSourceMissing =>
      'Медиаисточник не существует, или его конфигурация несовместима.';

  @override
  String get errSourceKindChange =>
      'Тип источника нельзя изменить во время редактирования.';

  @override
  String get errTokenRequired => 'Введите токен доступа.';

  @override
  String get srcStatusDisabled => 'Отключено';

  @override
  String get srcStatusReady => 'Готово';

  @override
  String get srcStatusFailed => 'Не удалось подключиться';

  @override
  String get srcStatusInitialized => 'Можно проверить подключение';

  @override
  String get srcStatusSaved => 'Сохранено · Еще не проверено';

  @override
  String get errArtworkCacheLimit => 'Неподдерживаемый лимит кэша изображений.';

  @override
  String get errExtensions =>
      'Расширения файлов могут содержать только буквы, цифры, - и +; не более 256 расширений.';

  @override
  String get errSourceDisabled =>
      'Медиаисточник отключен; его конфигурация сохраняется.';

  @override
  String get errPluginDisabled =>
      'Этот плагин отключен; настройки экземпляра сохраняются.';

  @override
  String get errTokenExpired =>
      'Срок действия токена истек. Обновите учетные данные.';

  @override
  String get errReselectLocalFolder =>
      'Снова выберите локальную папку, чтобы восстановить доступ.';

  @override
  String get errCredentialsUnavailable =>
      'Учетные данные недоступны. Войдите снова или обновите их.';

  @override
  String get errInstanceChanged =>
      'Настройки экземпляра изменились. Повторите попытку.';

  @override
  String get errRequestTimedOut => 'Время ожидания запроса истекло.';

  @override
  String get errSourceUnreachable =>
      'Медиаисточник недоступен. Проверьте адрес, разрешения и учетные данные.';

  @override
  String get errSourceBusy =>
      'Медиаисточник занят или получает слишком много запросов. Повторите попытку чуть позже.';

  @override
  String get errCloudQuota =>
      'Исчерпан лимит загрузок или обращений к облачному диску. Повторите попытку через несколько часов или завтра.';

  @override
  String get errInvalidPaging => 'Неверные параметры постраничной загрузки.';

  @override
  String get errInvalidSearchPaging =>
      'Неверные параметры поиска или постраничной загрузки';

  @override
  String get errSearchUnsupported => 'Этот источник не поддерживает поиск';

  @override
  String get errMetadataUnsupported =>
      'Этот источник не поддерживает поиск метаданных';

  @override
  String get errAttachmentsUnsupported =>
      'Этот источник не поддерживает чтение вложений';

  @override
  String get errWriteUnsupported => 'Этот источник не поддерживает запись.';

  @override
  String get errWriteTimeout =>
      'Время ожидания записи истекло. На сервере могли остаться временные файлы, имена которых начинаются с .openplayx-.';

  @override
  String get errSourceProxyMissing =>
      'В текущем пространстве нет этого удаленного сервиса. Проверьте сервис и обновите список в разделе «Настройки» → «Удаленный доступ».';

  @override
  String get errReloadBeforeTest =>
      'Перед проверкой загрузите конфигурацию заново.';

  @override
  String get errTestTimeout => 'Время проверки подключения истекло.';

  @override
  String get errTestFailed =>
      'Проверка подключения не удалась. Проверьте адрес, разрешения и учетные данные.';

  @override
  String get errManualScanDisabled =>
      'Для этого источника не включено ручное сканирование файлов.';

  @override
  String get errScanLimit => 'Лимит сканирования должен быть от 1 до 5000.';

  @override
  String get errScanPageLimit =>
      'Сканирование достигло лимита в 1000 страниц папок. Сузьте область доступа.';

  @override
  String get errScanConfigChanged =>
      'Настройки источника изменились во время сканирования. Запустите сканирование еще раз.';

  @override
  String get errTooManyQueued =>
      'Слишком много запросов к этому источнику в очереди. Повторите попытку позже.';

  @override
  String get credNotRequired => 'Учетные данные не требуются';

  @override
  String get credMissing => 'Учетные данные отсутствуют';

  @override
  String get credConfigured => 'Учетные данные сохранены · Еще не проверены';

  @override
  String get credExpiring =>
      'Срок действия токена истекает менее чем через 7 дней';

  @override
  String get credExpired => 'Срок действия токена истек';

  @override
  String get credRejected => 'Ошибка аутентификации · Обновите учетные данные';

  @override
  String get credVerified => 'Подключение проверено';

  @override
  String get errConfigDbTooNew =>
      'Локальная база конфигурации создана в более новой версии. Обновите приложение.';

  @override
  String get errConfigVersionKept =>
      'Несовместимая версия конфигурации; исходные данные сохранены.';

  @override
  String get errInstanceMetaMismatch =>
      'Конфигурация экземпляра не соответствует его метаданным.';

  @override
  String get errInstanceQuarantined =>
      'Конфигурация экземпляра несовместима или повреждена; она изолирована, исходные данные сохранены.';

  @override
  String get errInstanceNoOverwrite =>
      'Нельзя перезаписать конфигурацию экземпляра несовместимой версии.';

  @override
  String get errConfigChangedElsewhereEdit =>
      'Конфигурация изменена в другом окне. Загрузите ее заново перед редактированием.';

  @override
  String get errConfigChangedDelete =>
      'Конфигурация обновлена. Загрузите ее заново перед удалением.';

  @override
  String get errDefaultInstanceChanged =>
      'Настройка источника по умолчанию обновлена. Загрузите ее заново.';

  @override
  String get errSettingsChangedElsewhere =>
      'Настройки изменены в другом окне. Загрузите их заново.';

  @override
  String get pickerVideoAudio => 'Видео и аудио';

  @override
  String get pickerAllFiles => 'Все файлы';

  @override
  String get errSeriesIdentityConflict =>
      'Конфликт идентификаторов сериала или сезона';

  @override
  String get errInfoChangedReload =>
      'Данные изменились. Загрузите их заново и повторите попытку';

  @override
  String get errWorkIdConflict =>
      'Конфликт ID фильма или сериала; требуется ручное подтверждение';

  @override
  String get errInvalidFieldValue => 'Недопустимое значение поля';

  @override
  String get errPosterNotThisWork =>
      'Постер относится к другому фильму или сериалу';

  @override
  String get errRemoteConfigVersion =>
      'Конфигурация удаленного доступа имеет несовместимую версию или неизвестные поля.';

  @override
  String get errRemoteOutboundCredential =>
      'Укажите и параметр «outbound», и его учетные данные.';

  @override
  String get errRemoteUuidPlacement =>
      'UUID можно хранить только в поле credential.';

  @override
  String get errRemoteCredentialInvalid =>
      'Недействительные учетные данные удаленного доступа.';

  @override
  String get errRemoteProxiesInvalid =>
      'Имена прокси не должны быть пустыми или повторяться, а remotePort должен быть допустимым портом.';

  @override
  String get errRemotePolicyUnsupported =>
      'Политика удаленного подключения не поддерживается.';

  @override
  String get errRemoteLanNeedsHttps =>
      'Для автоматического доступа по локальной сети нужны конечная точка HTTPS и SHA-256 сертификата, подтвержденный при сопряжении.';

  @override
  String get errRemoteUnknownField => 'Неизвестное поле удаленного доступа.';

  @override
  String get errRemoteChooseProxy => 'Выберите прокси для удаленного доступа.';

  @override
  String get errRemoteEndpoint =>
      'Для удаленного доступа нужна действительная конечная точка сервиса HTTP(S) или SMB.';

  @override
  String get errRemoteProxyRef =>
      'Проверьте имя прокси, remotePort и ссылку на учетные данные.';

  @override
  String get errRemoteProxyHost =>
      'Недопустимый хост прокси или длина конфигурации.';

  @override
  String get errRemoteTlsName => 'Недопустимое имя TLS-сервера прокси.';

  @override
  String get errRemoteNeedsVless =>
      'Для сопряжения требуется исходящее подключение (outbound) VLESS TLS/REALITY с включенной проверкой сертификата.';

  @override
  String get errRemoteCaPrivateKey =>
      'Конфигурация CA не должна содержать закрытый ключ.';

  @override
  String get errRemoteRealityPublic =>
      'Клиент REALITY хранит только открытые параметры.';

  @override
  String get errRemoteAuthHeader =>
      'Заголовки аутентификации транспорта нельзя записывать в открытую конфигурацию маршрута.';

  @override
  String get errRemoteTlsField => 'Неподдерживаемое поле конфигурации TLS.';

  @override
  String get errRemoteConfigTooLarge => 'Конфигурация слишком большая.';

  @override
  String get errRemoteInvalidJson =>
      'Неверный JSON. Вставьте полные настройки, экспортированные из Relay.';

  @override
  String get errRemoteAppConfigShape =>
      'Конфигурация приложения должна быть объектом JSON, содержащим только «outbound» (объект) и «proxies» (массив).';

  @override
  String get errRemoteProxyShape =>
      'Каждый прокси должен содержать только «name» (строка) и «remotePort» (порт).';

  @override
  String get errRemoteProxiesEmpty =>
      'Список proxies не может быть пустым, а имена не должны повторяться.';

  @override
  String get errRemoteOutsideEndpoint =>
      'Запрос выходит за пределы разрешенной конечной точки сервиса.';

  @override
  String get errRemoteRedirectElsewhere =>
      'Этот файл нельзя воспроизвести удалённо: сервер перенаправляет его на другой сайт. Воспроизведите его в домашней сети.';

  @override
  String get errRemoteCertMismatch =>
      'Сертификат сервиса не соответствует данным сопряжения.';

  @override
  String get errRemoteOutsidePaired =>
      'Подключение выходит за пределы сопряженного сервиса.';

  @override
  String get errRemoteLanUnreachable =>
      'Сервис в локальной сети недоступен или не прошел проверку подлинности.';

  @override
  String get errRemoteCellularBlocked =>
      'Удаленный доступ по мобильной сети отключен, или не удается определить текущую сеть.';

  @override
  String get errRemoteCellularUnknown =>
      'Не удается определить состояние мобильной сети, поэтому удаленное подключение заблокировано.';

  @override
  String get errRemoteNoCore =>
      'В этой сборке нет ядра удаленного подключения. Установите сборку с sing-box.';

  @override
  String get errRemoteNativeConfigTooLarge =>
      'Конфигурация удаленного подключения слишком большая.';

  @override
  String get errRemoteCoreStart =>
      'Не удалось запустить ядро удаленного подключения. Проверьте конфигурацию маршрута.';

  @override
  String get rtDisabled => 'Отключено';

  @override
  String get rtUnchecked => 'Не проверено';

  @override
  String get rtStarting => 'Запуск';

  @override
  String get rtBlocked => 'Требует внимания';

  @override
  String get rtError => 'Ошибка';

  @override
  String get rtDraining => 'Завершение';

  @override
  String get healthLastOk => 'Последнее подключение успешно';

  @override
  String get healthLocal => 'Это устройство';

  @override
  String get plgDraining =>
      'Новые вызовы заблокированы; ожидается завершение воспроизведения или задач';

  @override
  String plgDependencyBlocked(String name) {
    return 'Зависимость «$name» отключена или недоступна';
  }

  @override
  String get plgNoInstanceAdded => 'Подключения еще не добавлены';

  @override
  String get plgAllInstancesDisabled => 'Все подключения отключены';

  @override
  String get plgInstanceFailing => 'Есть неудачное подключение';

  @override
  String get plgSomeInstancesBlocked =>
      'Некоторые подключения требуют внимания';

  @override
  String get plgNfoInstance => 'Правила для соседних файлов';

  @override
  String get plgNoTmdb => 'В этой сборке нет настроек TMDB';

  @override
  String get plgTmdbInstance => 'Настройки TMDB';

  @override
  String get plgTmdbNoToken => 'Токен доступа не настроен';

  @override
  String get plgNoFfmpeg =>
      'Эта платформа или сборка не поддерживает обработку медиа через FFmpeg';

  @override
  String get plgFfmpegInstance => 'Обработка на устройстве';

  @override
  String get plgModelNotConfigured => 'Модель или ключ не настроены';

  @override
  String get plgNoSources => 'В этой сборке нет медиаисточников';

  @override
  String get plgNoAsr => 'В этой сборке нет распознавания речи';

  @override
  String plgModelDetail(String model) {
    return 'Модель $model';
  }

  @override
  String get plgLocalAsrUnavailable =>
      'Локальный движок распознавания недоступен';

  @override
  String get errTmdbTokenRequired => 'Укажите токен доступа для чтения TMDB';

  @override
  String get errQueryCancelled => 'Запрос отменен';

  @override
  String get errTmdbResponseTooLarge => 'Ответ TMDB слишком велик';

  @override
  String get errTmdbAuth => 'Ошибка аутентификации TMDB. Обновите токен';

  @override
  String get errTmdbNotFound => 'Объект TMDB не существует';

  @override
  String get errTmdbRateLimited =>
      'Слишком много запросов к TMDB. Повторите попытку позже.';

  @override
  String get errTmdbUnavailable => 'Сервис TMDB временно недоступен';

  @override
  String get errTmdbRequestFailed => 'Запрос к TMDB не выполнен';

  @override
  String get errTmdbInvalidResponse => 'Неверный формат ответа TMDB';

  @override
  String get errTmdbUnreachable =>
      'Не удается подключиться к TMDB. Проверьте сеть';

  @override
  String get errTmdbNoAttachments => 'TMDB не читает вложения источника';

  @override
  String get errTmdbInvalidIds => 'Неверный TMDB ID или номер сезона/серии';

  @override
  String get errIdentifySeriesFirst =>
      'Сначала определите сериал, затем выберите сезон и серию';

  @override
  String get errTmdbRefRequired =>
      'Для получения сведений нужна ссылка на объект TMDB';

  @override
  String get errTmdbInvalidIdentity =>
      'Неверный идентификатор или название объекта TMDB';

  @override
  String get errBangumiResponseTooLarge => 'Ответ Bangumi слишком велик';

  @override
  String get errBangumiAuth => 'Доступ к Bangumi запрещен';

  @override
  String get errBangumiNotFound => 'Объект Bangumi не найден';

  @override
  String get errBangumiRateLimited =>
      'Слишком много запросов к Bangumi. Повторите попытку позже.';

  @override
  String get errBangumiUnavailable => 'Сервис Bangumi временно недоступен';

  @override
  String get errBangumiRequestFailed => 'Запрос к Bangumi не выполнен';

  @override
  String get errBangumiInvalidResponse => 'Неверный формат ответа Bangumi';

  @override
  String get errBangumiUnreachable =>
      'Не удается подключиться к Bangumi. Проверьте сеть.';

  @override
  String get errBangumiNoAttachments => 'Bangumi не читает вложения источника';

  @override
  String get errBangumiInvalidIds =>
      'Неверный Bangumi ID или номер сезона/серии';

  @override
  String get errBangumiRefRequired =>
      'Для получения сведений нужна ссылка на объект Bangumi';

  @override
  String get errBangumiInvalidIdentity =>
      'Неверный идентификатор или название объекта Bangumi';

  @override
  String get errNfoRefRequired =>
      'Для сведений из NFO нужна ссылка на вложение';

  @override
  String get errNfoParse => 'Не удалось разобрать файл NFO';

  @override
  String get errNfoTooLarge => 'Размер NFO превышает 1 МиБ';

  @override
  String get errNfoDtd => 'DTD и объявления сущностей в NFO не допускаются';

  @override
  String get errNfoTooManyNodes => 'В NFO слишком много узлов';

  @override
  String get errNfoTooDeep => 'Слишком глубокая вложенность в NFO';

  @override
  String get errNfoType => 'Неподдерживаемый тип элемента NFO';

  @override
  String get errNfoFieldTooLong => 'Поле NFO слишком длинное';

  @override
  String get errInvalidMetadataQuery => 'Неверные параметры запроса метаданных';

  @override
  String get errMetadataQueryUnsupported =>
      'Этот источник метаданных не поддерживает такой запрос';

  @override
  String get errMediaKindUnsupported =>
      'Метаданные для этого типа медиа не поддерживаются';

  @override
  String get errBackgroundIdentify => 'Не удалось распознать в фоновом режиме';

  @override
  String get errQueryStale => 'Запрос устарел или был отменен';

  @override
  String get errTmdbConfigChanged => 'Настройки TMDB изменились';

  @override
  String get errRequeryCandidates => 'Повторите поиск вариантов';

  @override
  String get errChooseEpisodeFirst =>
      'Сначала выберите конкретный сезон и серию';

  @override
  String get errCandidateNotThisQuery => 'Вариант не относится к этому запросу';

  @override
  String get errDetailIdentityMismatch => 'Идентификатор сведений не совпадает';

  @override
  String get errReloadCandidates => 'Загрузите варианты заново';

  @override
  String get errInvalidLocalCandidate => 'Недопустимый локальный вариант';

  @override
  String get errChooseSeriesFirst => 'Сначала выберите сериал';

  @override
  String get errConfirmMatchFirst => 'Сначала подтвердите совпадение';

  @override
  String get errCatalogTooLarge =>
      'Каталог слишком большой. Сузьте область метаданных';

  @override
  String get errCursorStuck =>
      'Не удалось перейти к следующей странице результатов';

  @override
  String get errEpisodeSeasonMissing => 'Сезон этой серии не существует';

  @override
  String get errSourceConfigChanged => 'Конфигурация источника изменилась';

  @override
  String get errInvalidYear => 'Неверный год';

  @override
  String get catSourceBrowse => 'Просмотр папок';

  @override
  String get catSourceBrowseDesc => 'Список папок и файлов этого источника';

  @override
  String get catSourceResolve => 'Воспроизвести';

  @override
  String get catSourceResolveDesc =>
      'Передача выбранного элемента плееру со строгой привязкой к его экземпляру';

  @override
  String get catSourceAttachments => 'Чтение вложений';

  @override
  String get catSourceAttachmentsDesc =>
      'Чтение небольших файлов, таких как NFO и внешние субтитры (размер ограничен)';

  @override
  String get catSearchMedia => 'Поиск медиа';

  @override
  String get catSearchMediaDesc => 'Поиск фильмов и сериалов на сервере';

  @override
  String get catMetadataLookup => 'Метаданные';

  @override
  String get catMetadataLookupDesc =>
      'Чтение метаданных, собранных медиасервером';

  @override
  String get catSourceWrite => 'Запись новых файлов';

  @override
  String get catSourceWriteDesc =>
      'Сохранение созданных в приложении фрагментов и внешних загрузок как новых файлов в папке источника; существующие файлы не перезаписываются, каждый раз требуется подтверждение';

  @override
  String get catSummaryLocal =>
      'Папки на этом устройстве или подключенных дисках';

  @override
  String get catSummarySmb => 'Общие папки Windows и SMB-папки на NAS';

  @override
  String get catSummaryWebdav => 'Облачные диски WebDAV или папки NAS';

  @override
  String get catSummaryFtp => 'Папки на FTP-сервере';

  @override
  String get catSummarySftp => 'Папки на сервере по SSH';

  @override
  String get catSummaryS3 => 'Бакеты S3-совместимых объектных хранилищ';

  @override
  String get catSummaryPlex => 'Медиасервер Plex';

  @override
  String get catSummaryJellyfin => 'Медиасервер Jellyfin';

  @override
  String get catSummaryEmby => 'Медиасервер Emby';

  @override
  String get catSummaryDlna => 'Медиасерверы DLNA в локальной сети';

  @override
  String get catDataLocal =>
      'Читаются только папки, к которым вы разрешили доступ.';

  @override
  String get catDataRemote =>
      'Приложение подключается с этого устройства к настроенному вами серверу; имена файлов и папок попадают в чаты с ИИ (только если вы разрешили доступ ИИ).';

  @override
  String get catNfoName => 'Метаданные NFO';

  @override
  String get catNfoSummary => 'Чтение файлов .nfo, хранящихся рядом с видео';

  @override
  String get catNfoToggle =>
      'Импортированные данные можно удалить в разделе «Импортированные метаданные». Отдельного переключателя автоматического поиска нет.';

  @override
  String get catNfoCap => 'Локальные метаданные';

  @override
  String get catNfoCapDesc =>
      'Подбор сведений о фильме по файлам NFO из той же папки';

  @override
  String get catTmdbSummary => 'Поиск фильмов и сериалов в The Movie Database';

  @override
  String get catTmdbToggle =>
      'Чтобы отключить TMDB, удалите токен доступа. Отдельного переключателя автоматического поиска нет.';

  @override
  String get catTmdbData =>
      'При поиске в TMDB отправляются только распознанное название и год, но никогда не содержимое файлов.';

  @override
  String get catTmdbCap => 'Поиск метаданных';

  @override
  String get catTmdbCapDesc =>
      'Поиск и подбор сведений о фильмах и сериалах; запись выполняет приложение';

  @override
  String get catFfmpegName => 'Обработка медиа через FFmpeg';

  @override
  String get catFfmpegSummary =>
      'Снимки, анализ, перекодирование и извлечение аудио';

  @override
  String get catFfmpegData =>
      'Медиафайлы обрабатываются на этом устройстве; результаты сохраняются в папке приложения.';

  @override
  String get catProbe => 'Анализ';

  @override
  String get catProbeDesc => 'Чтение длительности, кодеков и дорожек';

  @override
  String get catTranscode => 'Перекодирование';

  @override
  String get catTranscodeDesc => 'Перекодирование в новый файл по пресету';

  @override
  String get dvHdr10LossWarning =>
      'Экспорт только в HDR10. Метаданные Dolby Vision и слой улучшения удалены; детали FEL потеряны.';

  @override
  String get catDetectSkips => 'Определение заставок и титров';

  @override
  String get catDetectSkipsDesc =>
      'Сравнение аудио серий сезона на устройстве и корректировка интервалов пропуска';

  @override
  String get skipIntro => 'Пропустить заставку';

  @override
  String get skipOutro => 'Пропустить титры';

  @override
  String get skipAdjust => 'Настроить интервал пропуска';

  @override
  String get skipStartHere => 'Начало — текущая позиция';

  @override
  String get skipEndHere => 'Конец — текущая позиция';

  @override
  String get skipDismiss => 'Скрыть до конца просмотра';

  @override
  String get catExtractSubtitle => 'Извлечь субтитры';

  @override
  String get catExtractSubtitleDesc =>
      'Экспорт дорожек встроенных текстовых или растровых субтитров';

  @override
  String get catExtractAudio => 'Извлечь аудио';

  @override
  String get catExtractAudioDesc =>
      'Экспорт звуковой дорожки для распознавания или сохранения';

  @override
  String get catSnapshot => 'Снимок';

  @override
  String get catSnapshotDesc => 'Снимок кадра в указанный момент';

  @override
  String get catAsrName => 'Распознавание речи';

  @override
  String get catAsrSummary =>
      'Создание субтитров и расшифровок видео на языке оригинала';

  @override
  String get catAsrCapDesc =>
      'Создание субтитров и расшифровок на языке оригинала; без перевода';

  @override
  String get catLlmName => 'Модель чата';

  @override
  String get catLlmSummary => 'Большая языковая модель для ИИ-помощника';

  @override
  String get catLlmToggle =>
      'Настроить или удалить модель можно в разделе «ИИ-чат и голосовой ввод»; инструменты, рекурсивно вызывающие саму модель, не создаются.';

  @override
  String get catLlmData =>
      'Содержимое чата, сводки страниц и результаты инструментов отправляются в настроенный сервис модели; это может быть платно.';

  @override
  String get catLlmCap => 'Рассуждения в чате';

  @override
  String get catLlmCapDesc =>
      'Создание ответов и вызовов инструментов для ИИ-помощника';

  @override
  String get catCategorySource => 'Медиаисточники';

  @override
  String get catCategoryMetadata => 'Метаданные';

  @override
  String get catCategoryMediaProcessing => 'Обработка медиа';

  @override
  String get catCategorySpeech => 'Распознавание субтитров';

  @override
  String get catLocationNetwork => 'Сетевое хранилище';

  @override
  String get catLocationSelfHosted => 'Собственный сервер';

  @override
  String get catLocationCloudApi => 'Облачный API';

  @override
  String get webSearchPresetName => 'Веб-поиск';

  @override
  String get webSearchCloudHint =>
      'Веб-поиск OpenPlayX без API-ключа. Действуют лимиты платформы.';

  @override
  String get errAssistantConfig =>
      'Введите действительный базовый HTTPS-адрес API (http — только для сервера на этом устройстве, например http://localhost:11434/v1), модель и лимит вывода (128–16384)';

  @override
  String get errExtRootAddress =>
      'Введите корневой адрес сервиса, например https://bt.example.com';

  @override
  String get errExtHttpsRequired =>
      'Публичные адреса должны использовать HTTPS; HTTP разрешен только для адресов локальной сети и этого устройства';

  @override
  String get errExtTokenRequired => 'Введите токен доступа';

  @override
  String get errExtTimeout => 'Время ожидания подключения истекло';

  @override
  String get errExtUnreachable => 'Не удается подключиться к этому адресу';

  @override
  String get errExtConnectorKeyMissing =>
      'На этом устройстве нет токена доступа. Введите его здесь или разрешите этому Connector синхронизировать пароли.';

  @override
  String get errExtTls => 'Проверка сертификата TLS не удалась';

  @override
  String get errExtTooLarge => 'Сервис вернул слишком много данных';

  @override
  String errExtRejected(String reason) {
    return 'Сервис отклонил запрос: $reason';
  }

  @override
  String errExtError(String code) {
    return 'Сервис вернул ошибку ($code)';
  }

  @override
  String get errExtTokenInvalid => 'Неверный токен доступа';

  @override
  String get errExtNoMcp => 'По этому адресу нет конечной точки MCP';

  @override
  String get errArtworkCancelled => 'Загрузка изображения отменена';

  @override
  String get errArtworkQuota => 'Недостаточно места в кэше изображений';

  @override
  String get errArtworkUnauthorized =>
      'Доступ к адресу изображения не разрешен';

  @override
  String get errArtworkTypeSize => 'Недопустимый тип или размер изображения';

  @override
  String get errArtworkEmptyOrLarge => 'Изображение пустое или слишком большое';

  @override
  String get errArtworkContentType =>
      'Неподдерживаемый тип содержимого изображения';

  @override
  String get errArtworkDecodeSize =>
      'Декодированное изображение слишком большое';

  @override
  String get errArtworkWait => 'Подождите, пока изображение загрузится';

  @override
  String get errLibraryClosing => 'Медиатека закрывается';

  @override
  String get errNameRequired => 'Введите название';

  @override
  String get errSeasonCycle =>
      'Источник вернул циклическую связь сезонов и серий';

  @override
  String get errInvalidPagingShort =>
      'Неверные параметры постраничной загрузки';

  @override
  String get errTitleRequired => 'Введите название';

  @override
  String get errScanRunning => 'Сканирование уже идет.';

  @override
  String get errFileSourceMissing => 'Источник файлов не существует';

  @override
  String get errFileSourceDisabled => 'Источник файлов отключен';

  @override
  String get errSourceScanDisabled =>
      'Для этого источника не включено сканирование';

  @override
  String get errScanTooLarge =>
      'Область сканирования слишком большая. Сузьте ее';

  @override
  String get errScanBindingChanged =>
      'Подключение или источник файлов изменились. Запустите сканирование еще раз.';

  @override
  String get errSourceIdentityMismatch =>
      'Идентификатор источника не совпадает';

  @override
  String get errSourceCursorStuck =>
      'Не удалось перейти к следующей странице источника';

  @override
  String get errScanIncomplete =>
      'Сканирование не завершено. Проверьте источник и повторите попытку';

  @override
  String get aiToolContextGet => 'Чтение текущей страницы';

  @override
  String get aiToolSourceList => 'Список медиаисточников';

  @override
  String get aiToolSourceBrowse => 'Просмотр папки';

  @override
  String get aiToolLibraryQuery => 'Поиск по медиатеке';

  @override
  String get aiToolMediaGet => 'Сведения о медиафайле';

  @override
  String get aiToolNfoRead => 'Чтение метаданных NFO';

  @override
  String get aiToolSearchMedia => 'Поиск медиа';

  @override
  String get aiToolProgressQuery => 'Просмотр прогресса';

  @override
  String get aiToolPlaybackGet => 'Чтение состояния воспроизведения';

  @override
  String get aiToolPlaybackOpen => 'Начать воспроизведение';

  @override
  String get aiToolPlaybackPause => 'Пауза';

  @override
  String get aiToolPlaybackResume => 'Продолжить воспроизведение';

  @override
  String get aiToolPlaybackStop => 'Остановить воспроизведение';

  @override
  String get aiToolPlaybackSeek => 'Перемотка';

  @override
  String get aiToolPlaybackSetSpeed => 'Изменить скорость';

  @override
  String get aiToolPlaybackSetVolume => 'Изменить громкость';

  @override
  String get aiToolPlaybackSetSubtitle => 'Выбрать субтитры';

  @override
  String get aiToolMediaProcessingCapabilities =>
      'Запрос возможностей обработки медиа';

  @override
  String get aiToolMediaProbe => 'Анализ медиафайла';

  @override
  String get aiToolMediaTranscode => 'Перекодировать / вырезать фрагмент';

  @override
  String get aiToolMediaExtractAudio => 'Извлечь аудио';

  @override
  String get aiToolMediaSnapshot => 'Снимок';

  @override
  String get aiToolMediaSaveToSource => 'Сохранить обратно в источник';

  @override
  String get aiToolTaskGet => 'Запрос задачи обработки';

  @override
  String get aiToolTaskList => 'Список задач обработки';

  @override
  String get aiToolTaskCancel => 'Отменить задачу обработки';

  @override
  String get aiToolTaskRetry => 'Повторить задачу обработки';

  @override
  String get aiToolSpeechRecognitionStatus =>
      'Запрос статуса распознавания речи';

  @override
  String get aiToolSubtitleGenerate => 'Распознать субтитры';

  @override
  String get aiToolTranscriptGenerate => 'Создать расшифровку';

  @override
  String get aiToolSubtitleTaskGet => 'Запрос задачи субтитров';

  @override
  String get aiToolSubtitleTaskCancel => 'Отменить задачу субтитров';

  @override
  String get aiToolSubtitleSave => 'Сохранить субтитры';

  @override
  String get aiToolPluginStatus => 'Посмотреть статус плагина';

  @override
  String get aiToolMcpTavilyWebSearch => 'Веб-поиск';

  @override
  String get aiToolWebFetch => 'Чтение веб-страницы';

  @override
  String get aiArgQuery => 'Запрос';

  @override
  String get aiArgUrl => 'URL-адрес';

  @override
  String get aiArgRange => 'Диапазон';

  @override
  String get aiArgEnd => 'конец';

  @override
  String get aiArgWholeMedia => 'весь медиафайл';

  @override
  String get aiArgTime => 'Время';

  @override
  String get aiArgPosition => 'Позиция';

  @override
  String get aiArgPreset => 'Пресет';

  @override
  String get aiArgLanguage => 'Язык';

  @override
  String get aiArgFormat => 'Формат';

  @override
  String get aiArgSpeed => 'Скорость';

  @override
  String get aiArgVolume => 'Громкость';

  @override
  String get aiArgSwitch => 'Переключатель';

  @override
  String get aiArgOff => 'выкл.';

  @override
  String get aiArgWait => 'Ожидание';

  @override
  String get aiToolInput => 'ВВОД';

  @override
  String get aiToolOutput => 'ВЫВОД';

  @override
  String get aiActivityThinking => 'Думаю';

  @override
  String get aiActivityAnswering => 'Отвечаю';

  @override
  String get aiActivityRunningDefault => 'Выполняется';

  @override
  String get aiReasoningStreaming => 'Думаю…';

  @override
  String get aiReasoningDone => 'Размышление завершено';

  @override
  String get aiReasoningUnderSecond => 'Размышление заняло меньше секунды';

  @override
  String get aiStillRunning => 'Задача все еще выполняется в фоновом режиме.';

  @override
  String get aiStatusQueued => 'в очереди';

  @override
  String get aiStatusPreparing => 'подготовка';

  @override
  String get aiStatusRunning => 'выполняется';

  @override
  String get aiStatusCancelling => 'отмена';

  @override
  String get aiStatusSucceeded => 'выполнено';

  @override
  String get aiStatusFailed => 'ошибка';

  @override
  String get aiStatusCancelled => 'отменено';

  @override
  String get aiStatusInterrupted => 'прервано';

  @override
  String get aiStageExtracting => 'извлечение';

  @override
  String get aiStageUploading => 'отправка';

  @override
  String get aiStageQueued => 'в очереди';

  @override
  String get aiStageTranscribing => 'распознавание';

  @override
  String get aiStageFormatting => 'форматирование';

  @override
  String aiArgWaitValue(String seconds) {
    return 'ожидание ≤$seconds с';
  }

  @override
  String aiStepPreparing(String name) {
    return 'Подготовка $name…';
  }

  @override
  String aiStepRunning(String name) {
    return 'Выполняется $name…';
  }

  @override
  String aiStepWaiting(String name) {
    return 'Разрешить $name?';
  }

  @override
  String aiStepFailed(String name) {
    return 'Ошибка: $name';
  }

  @override
  String aiStepCancelled(String name) {
    return 'Отменено: $name';
  }

  @override
  String aiShowAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count символа',
      many: '$count символов',
      few: '$count символа',
      one: '$count символ',
    );
    return 'Показать все ($_temp0)';
  }

  @override
  String aiActivityPreparingTool(String name) {
    return 'Подготовка: $name';
  }

  @override
  String aiActivityTool(String name) {
    return 'Выполняется: $name';
  }

  @override
  String aiActivityConfirm(String name) {
    return 'Ожидает вашего подтверждения: $name';
  }

  @override
  String aiStepNumber(int step) {
    return 'шаг $step';
  }

  @override
  String aiReasoningSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунды',
      many: '$seconds секунд',
      few: '$seconds секунды',
      one: '$seconds секунда',
    );
    return 'Время размышления: $_temp0';
  }

  @override
  String aiReasoningMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      many: '$minutes минут',
      few: '$minutes минуты',
      one: '$minutes минута',
    );
    return 'Время размышления: $_temp0';
  }

  @override
  String get cloudJianguoyun => 'Jianguoyun';

  @override
  String get cloud123 => '123 Cloud Drive';

  @override
  String get cloudJianguoyunHelp =>
      'Используйте свой аккаунт и пароль для сторонних приложений. Папку WebDAV по умолчанию можно изменить.';

  @override
  String get cloud123Help =>
      'Сначала убедитесь, что ваш аккаунт 123 дает доступ к WebDAV. Введите точный адрес и учетные данные из официальной консоли; доступность зависит от вашего тарифа.';

  @override
  String get cloudPreset => 'Пресет WebDAV';

  @override
  String get cloudCustom => 'Пользовательский WebDAV';

  @override
  String get catSummaryCloudDrive =>
      'Просмотр и воспроизведение файлов с облачного диска.';

  @override
  String get cloudSignIn => 'Войти через браузер';

  @override
  String get cloudSignInHelp =>
      'Доступ только для чтения. Выберите корневую папку ниже. Чтобы полностью отключить OneDrive, также удалите это приложение в разрешениях аккаунта Microsoft.';

  @override
  String get cloudNotConfigured =>
      'В этой сборке вход в облако недоступен. Издатель должен настроить приложение OAuth.';

  @override
  String get cloudSignInFailed =>
      'Не удалось войти в облако. Попробуйте еще раз.';

  @override
  String get cloudUnsupportedOnTv =>
      'На этом телевизоре нельзя войти в это облако. Используйте его на телефоне или компьютере либо добавьте файлы здесь через WebDAV или SMB.';

  @override
  String get cloudNoBrowser =>
      'На этом устройстве нет браузера для входа в облако. Установите браузер и повторите попытку либо добавьте файлы через WebDAV или SMB.';

  @override
  String cloudDeviceCodeHint(String url) {
    return 'Отсканируйте QR-код телефоном или откройте $url, затем введите этот код и войдите.';
  }

  @override
  String get cloudCallbackInvalid => 'Не удалось проверить ответ авторизации.';

  @override
  String get cloudBrowserDone =>
      'Данные входа получены. Закройте эту страницу и вернитесь в OpenPlayX.';

  @override
  String get cloudSignInTimedOut => 'Время входа истекло. Повторите попытку.';

  @override
  String get cloudPortInUse =>
      'Порт, необходимый для входа, занят другой программой. Закройте её и повторите попытку.';

  @override
  String get cloudRoot => 'Выбранная корневая папка';

  @override
  String get cloudRootHelp =>
      'Откройте папку, чтобы сделать ее корневой. Просматриваться и сканироваться будут только файлы внутри нее.';

  @override
  String get cloudReauthorize =>
      'Срок действия авторизации истек, или она была отозвана. Войдите снова.';

  @override
  String get cloudPersonalOnly =>
      'Поддерживаются только личные аккаунты OneDrive.';

  @override
  String get cloudDisconnect => 'Отключить аккаунт';

  @override
  String get cloudDisconnectHelp =>
      'Удаляет этот источник, его записи в медиатеке и сохранённый на устройстве вход. Воспроизведение из него остановится, файлы в облаке останутся без изменений. Чтобы отозвать доступ на стороне платформы, также удалите это приложение в разрешениях аккаунта Microsoft или Dropbox.';

  @override
  String get plSwitchToLandscape => 'Переключиться на альбомную ориентацию';

  @override
  String get plSwitchToPortrait => 'Переключиться на книжную ориентацию';

  @override
  String get followSystemOrientation => 'Следовать ориентации системы';

  @override
  String get aiUsePlatform => 'Использовать сервис платформы по умолчанию';

  @override
  String get aiUsePlatformHint => 'URL API, модель и ключ не нужны.';

  @override
  String get aiPlatformService => 'Сервис платформы';

  @override
  String get aiPlatformPrivacy =>
      'Диалоги и контекст инструментов отправляются в облако OpenPlayX. API-ключ не нужен; действуют квоты платформы и ограничения частоты запросов.';

  @override
  String get aiCustomService => 'Использовать собственный сервис ИИ';

  @override
  String get aiCustomServiceHint =>
      'Диалоги и контекст инструментов отправляются напрямую на указанный вами адрес API. Оплата и лимиты зависят от провайдера (для localhost используются только ресурсы устройства). API-ключ остается на этом устройстве.';

  @override
  String get detailVideoFile => 'Видеофайл';

  @override
  String get detailNoCatalogInfo =>
      'Сведений о фильме или сериале пока нет. Видео можно воспроизвести напрямую.';

  @override
  String get detailPlaybackProgress => 'Прогресс просмотра';

  @override
  String get detailFiles => 'Видеофайлы';

  @override
  String get voiceSettings => 'Расшифровка речи';

  @override
  String get voiceSettingsHint =>
      'Аудио отправляется после окончания записи. Нажмите «Стоп», чтобы отредактировать текст, или «Отправить», чтобы расшифровать и сразу отправить.';

  @override
  String get voiceSettingsError =>
      'Проверьте в настройках адрес сервиса расшифровки, модель и API-ключ. Ключ должен быть сохранен в защищенном хранилище устройства.';

  @override
  String get voiceStart => 'Начать голосовой ввод';

  @override
  String get voiceStop => 'Остановить и расшифровать';

  @override
  String get voiceSend => 'Расшифровать и отправить';

  @override
  String get voiceRecording =>
      'Идет запись… Нажмите «Стоп», чтобы расшифровать, или «Отмена», чтобы удалить запись.';

  @override
  String get voiceTranscribing => 'Расшифровка…';

  @override
  String get voicePreparing => 'Подготовка микрофона…';

  @override
  String get voiceUnsupported =>
      'Запись голоса не поддерживается на этой платформе или устройстве.';

  @override
  String get voiceRecorderMissing =>
      'Для голосового ввода нужна команда parecord. Установите пакет pulseaudio-utils и повторите попытку.';

  @override
  String get voicePermission =>
      'Доступ к микрофону запрещен. Разрешите его в настройках системы и повторите попытку.';

  @override
  String get voiceEmpty => 'Речь не распознана. Попробуйте еще раз.';

  @override
  String get voiceTooLarge =>
      'Запись слишком большая. Запишите более короткое сообщение.';

  @override
  String get voiceRecordingError =>
      'Не удалось записать звук. Проверьте микрофон и повторите попытку.';

  @override
  String get voiceTranscriptionError =>
      'Не удалось расшифровать запись. Проверьте сеть и настройки расшифровки речи, затем повторите попытку.';

  @override
  String get sourceCategoryMediaServer => 'Медиасерверы';

  @override
  String get sourceCategoryCloud => 'Облачное хранилище';

  @override
  String get sourceCategoryLocal => 'Локальное хранилище';

  @override
  String get sourcePickerHelp =>
      'Выберите источник и папку с медиафайлами. При сканировании создается только индекс, файлы не скачиваются, а найденные видео постепенно появляются на главной.';

  @override
  String get sourceChooseMediaFolder => 'Выберите папку с медиафайлами';

  @override
  String get sourceAddFolderToLibrary => 'Добавить папку в медиатеку';

  @override
  String get sourceConnect => 'Подключиться';

  @override
  String get homeAddSourceHelp =>
      'Добавьте медиаисточник, и ваши видео появятся здесь.';

  @override
  String get addVideo => 'Добавить видео';

  @override
  String get addAndShowHome => 'Добавить и показать на главной';

  @override
  String get homeScanScope => 'Папка с видео или медиатека';

  @override
  String get homeScanScopeHelp =>
      'Видео отсюда и из вложенных папок появятся на главной. При необходимости на следующем шаге выберите общую папку, бакет или медиатеку.';

  @override
  String get homeSavedConnections => 'Сохраненные подключения';

  @override
  String get homeBindingFailed =>
      'Подключение сохранено, но видео еще не добавлены на главную. Повторите попытку здесь или выберите сохраненное подключение в разделе «Добавить видео».';

  @override
  String homeFindingVideos(int count) {
    return 'Поиск видео · найдено: $count';
  }

  @override
  String get homeScanInterrupted =>
      'Сканирование прервано. Уже найденные видео доступны.';

  @override
  String get homeNoVideos => 'Здесь видео не найдены.';

  @override
  String get homeAdjustScope => 'Выбрать другую папку';

  @override
  String get remotePlatformTitle => 'Платформа (по умолчанию)';

  @override
  String get remotePlatformHint =>
      'Войдите, чтобы загрузить узлы Relay платформы и сервисы, доступные этому устройству.';

  @override
  String get remotePlatformLogin => 'Войти';

  @override
  String get remotePlatformGoogle => 'Продолжить с Google';

  @override
  String get remotePlatformApple => 'Продолжить с Apple';

  @override
  String get remotePlatformSocialEmailRequired =>
      'Разрешите доступ к электронной почте и повторите попытку. При входе через Apple адрес можно как открыть, так и скрыть.';

  @override
  String get remotePlatformSocialFailed =>
      'Вход не завершен. Повторите попытку.';

  @override
  String get remotePlatformSocialUnavailable =>
      'Этот метод входа пока недоступен.';

  @override
  String get remotePlatformLogout => 'Выйти';

  @override
  String get remotePlatformRestore => 'Использовать настройки платформы';

  @override
  String get remotePlatformActive => 'Используется конфигурация платформы';

  @override
  String get remoteCustomActive => 'Используется собственная конфигурация';

  @override
  String get remotePlatformEmail => 'Электронная почта аккаунта';

  @override
  String get remotePlatformAutomatic =>
      'Автоматически выбирается вашим Connector';

  @override
  String get remotePlatformNode => 'Узел Relay';

  @override
  String get remotePlatformEmpty =>
      'Нет готовых узлов Relay. Обновите список, когда администратор включит узел.';

  @override
  String get remotePlatformNoServices =>
      'У этого устройства пока нет доступа ни к одному сервису.';

  @override
  String get remotePlatformExpired =>
      'Обновите, чтобы получить актуальные настройки платформы. Пока используются прежние.';

  @override
  String remotePlatformRequestFailed(String code) {
    return 'Запрос к платформе не выполнен: $code';
  }

  @override
  String get remotePlatformNodeUnavailable =>
      'Ожидание данных об узле Relay от вашего Connector';

  @override
  String get remoteNodeTest => 'Проверить узлы';

  @override
  String get remoteNodeTestHint =>
      'Проверяет TCP/TLS-соединение этого устройства с узлами Relay. Домашние сервисы нужно проверить отдельно. Приложение использует узел, выбранный вашим Connector.';

  @override
  String get remoteNodeUnreachable => 'Недоступен';

  @override
  String remoteNodeLatency(int ms) {
    return '$ms мс';
  }

  @override
  String get remotePlatformNotLoaded =>
      'Не удается загрузить настройки платформы. Обновите, чтобы повторить попытку.';

  @override
  String get remotePlatformRegister => 'Зарегистрировать аккаунт платформы';

  @override
  String get remotePlatformRegisterHint =>
      'Введите свой адрес электронной почты. Мы отправим 6-значный код для завершения регистрации.';

  @override
  String get remotePlatformSendRegistration => 'Отправить код подтверждения';

  @override
  String get remotePlatformRegistrationSent =>
      'Если этот адрес можно зарегистрировать, на него отправлен код подтверждения. Проверьте входящие и папку «Спам».';

  @override
  String remotePlatformCodeSentTo(String email) {
    return 'Введите 6-значный код, отправленный на $email, и задайте пароль. Код действует 30 минут.';
  }

  @override
  String get remotePlatformCode => 'Код подтверждения';

  @override
  String get remotePlatformNewPassword => 'Пароль (минимум 12 символов)';

  @override
  String get remotePlatformConfirmPassword => 'Подтвердите пароль';

  @override
  String get remotePlatformCompleteRegistration => 'Создать аккаунт';

  @override
  String get remotePlatformResendCode => 'Отправить код повторно';

  @override
  String remotePlatformResendCodeIn(int seconds) {
    return 'Отправить повторно через $seconds с';
  }

  @override
  String get remotePlatformChangeEmail => 'Изменить адрес электронной почты';

  @override
  String get remotePlatformInvalidCode => 'Неверный код подтверждения.';

  @override
  String get remotePlatformCodeExpired =>
      'Срок действия кода истек, или было слишком много неверных попыток. Запросите новый код.';

  @override
  String get remotePlatformPasswordTooShort =>
      'Пароль должен содержать не менее 12 символов.';

  @override
  String get remotePlatformPasswordMismatch => 'Пароли не совпадают.';

  @override
  String get remotePlatformRegistered =>
      'Аккаунт создан. Войдите с новым паролем.';

  @override
  String get remotePlatformInvalidEmail =>
      'Введите действительный адрес электронной почты.';

  @override
  String get remotePlatformRegistrationFailed =>
      'Не удалось завершить регистрацию. Попробуйте еще раз.';

  @override
  String get remoteTabCloud => 'Облако';

  @override
  String get remoteTabLocal => 'Локальный импорт';

  @override
  String get remoteModeActive => 'Используется';

  @override
  String get remoteModeInactive => 'Не используется';

  @override
  String get remoteCloudInactiveHint =>
      'Удаленный доступ использует локально импортированные настройки. Чтобы переключиться, включите облачные.';

  @override
  String get remoteLocalInactiveHint =>
      'Удаленный доступ использует облачные настройки. Чтобы переключиться, включите локальный импорт.';

  @override
  String get remoteLocalEmptyHint =>
      'Импортируйте настройки из Relay, чтобы сразу использовать их для удаленного доступа.';

  @override
  String get remoteEnableCloud => 'Включить облачную конфигурацию';

  @override
  String get remoteEnableLocal => 'Включить локальный импорт';

  @override
  String get remoteEnableCloudConfirmTitle =>
      'Переключиться на облачную конфигурацию?';

  @override
  String get remoteEnableCloudConfirmMessage =>
      'Локальные настройки останутся на этом устройстве. Вернуться к ним можно в любой момент.';

  @override
  String get remoteEnableLocalConfirmTitle =>
      'Переключиться на локальный импорт?';

  @override
  String get remoteEnableLocalConfirmMessage =>
      'Вы останетесь в облачном аккаунте. Переключиться обратно можно в любой момент.';

  @override
  String get remoteImportReplaceCloudTitle => 'Импортировать и переключиться?';

  @override
  String get remoteImportReplaceCloudMessage =>
      'Удаленный доступ сразу начнет использовать импортированные настройки. Вернуться к прежним можно на вкладке «Облако».';

  @override
  String get remoteClearActiveMessage =>
      'Локально импортированные настройки и их учетные данные будут удалены с этого устройства. Удаленный доступ переключится на облачную конфигурацию.';

  @override
  String get remoteSwitched => 'Переключено.';

  @override
  String get remoteSwitch => 'Переключить';

  @override
  String get tmdbCloudHint =>
      'OpenPlayX обращается к TMDB за вас, API-ключ не нужен. Отправляются только названия, годы, ID и язык.';

  @override
  String get tmdbLocalHint =>
      'Подключитесь напрямую к TMDB, используя собственный API-ключ. Ключ остается на этом устройстве.';

  @override
  String get voiceCloudHint =>
      'Аудио отправляется через OpenPlayX в OpenAI для расшифровки. API-ключ не нужен.';

  @override
  String get voiceConnectionOk =>
      'Подключено. Сервис расшифровки принял тестовое аудио.';

  @override
  String get voiceConnectionTimeout =>
      'Время проверки подключения истекло. Проверьте адрес сервиса и сеть, затем повторите попытку.';

  @override
  String get voiceConnectionTestHint =>
      'Отправляется одна секунда тишины. Микрофон не используется, изменения не сохраняются.';

  @override
  String get llmModelSettings => 'Модель чата (LLM)';

  @override
  String get whisperModelSettings => 'Модель Whisper';

  @override
  String get assistantAdvancedSettings => 'Расширенные настройки';

  @override
  String get settingsPlayer => 'Плеер';

  @override
  String get settingsSubtitles => 'Субтитры';

  @override
  String get connectorSources => 'От Connector';

  @override
  String get connectorSourceDiscovered =>
      'Обнаружено автоматически. Войдите, чтобы выбрать папку.';

  @override
  String get connectorSourceLogin => 'Войти и подключить';

  @override
  String get connectorSourceSetup => 'Подключить сервис';

  @override
  String get connectorSourceManaged =>
      'Настройками сервиса управляет Connector. Данные для входа и папки хранятся на этом устройстве.';

  @override
  String get connectorSourceHide => 'Скрыть на этом устройстве';

  @override
  String get connectorSourceHideHelp =>
      'Источник будет только скрыт из этого списка. Данные для входа и папки сохранятся, а уже добавленное на главную останется доступным. Чтобы перестать использовать источник, отключите подключение.';

  @override
  String get connectorSourcesHidden => 'Скрытые источники';

  @override
  String get connectorSourceRestore => 'Вернуть в список';

  @override
  String get connectorSourceNoneHidden => 'Скрытых источников нет';

  @override
  String get connectorSourceDisabled => 'Сервис отключен';

  @override
  String get connectorSourceRemoved => 'Сервис удален';

  @override
  String get connectorSourceSync => 'Синхронизировать источники';

  @override
  String get connectorSourceSyncFailed =>
      'Не удалось синхронизировать. Сохранен последний успешно полученный список источников.';

  @override
  String get connectorSourceConnectionSettings => 'Настройки подключения';

  @override
  String get connectorSourceLoginHelp =>
      'Используйте аккаунт медиасервера. Если поддерживается гостевой доступ, оба поля можно оставить пустыми.';

  @override
  String get connectorSourceRemoteOnlyHelp =>
      'Доступ к этому сервису идёт через удалённое подключение, переключения на локальную сеть нет.';

  @override
  String get connectorSourcePending => 'Еще не подключено';

  @override
  String get connectorSourceLan => 'Подключение по локальной сети';

  @override
  String get connectorSourceRemote => 'Удаленное подключение';

  @override
  String get connectorSourceLoginDiscover => 'Войдите, чтобы найти источники';

  @override
  String get connectorSourceDetails => 'Сведения о сервисе';

  @override
  String get connectorSourceAccount => 'Требуется подтверждение аккаунта';

  @override
  String get connectorSourceProtocolChanged =>
      'Тип сервиса изменился. Настройте подключение заново.';

  @override
  String get connectorSourceNotReady =>
      'Connector еще не сообщил маршрут подключения.';

  @override
  String get connectorSourceClearLocal => 'Очистить настройки на устройстве';

  @override
  String get connectorSourceClearLocalHelp =>
      'Данные для входа и папки на этом устройстве будут удалены, а источник скрыт. Connector по-прежнему будет предоставлять сервис. Чтобы настроить источник снова, верните его в список.';

  @override
  String get asrPlatform => 'Встроенное облачное распознавание';

  @override
  String get asrPlatformHint =>
      'Настройка не требуется. Аудио отправляется в облако.';

  @override
  String get asrLocal => 'Модель на устройстве';

  @override
  String get asrLocalHint =>
      'Сначала скачайте модель. Аудио остается на этом устройстве.';

  @override
  String get asrCustom => 'Пользовательский API';

  @override
  String get asrCustomHint =>
      'Подключите собственный сервис распознавания речи через API, совместимый с OpenAI.';

  @override
  String get asrProtocol => 'Протокол API';

  @override
  String get asrGenerateWhole => 'Создать субтитры для всего видео';

  @override
  String asrChunkProgress(String done, String total) {
    return 'Готово фрагментов: $done из $total. Повторите попытку, чтобы продолжить.';
  }

  @override
  String get asrBusyRetry =>
      'Сервис занят. Повторите попытку, чтобы продолжить с места остановки.';

  @override
  String get asrPlatformUnavailable =>
      'Достигнут лимит онлайн-распознавания. Повторите попытку позже или выберите другой сервис.';

  @override
  String get plPictureInPicture => 'Картинка в картинке';

  @override
  String get plExitPictureInPicture => 'Выйти из режима «Картинка в картинке»';

  @override
  String get plPictureInPictureFailed =>
      'Не удалось включить режим «Картинка в картинке». Попробуйте еще раз.';

  @override
  String get alignTitle => 'Выравнивание субтитров';

  @override
  String get alignAuto => 'Выравнивание по образцу';

  @override
  String get alignManual => 'Ручной сдвиг';

  @override
  String get alignHistory => 'История выравнивания';

  @override
  String get alignIntro =>
      'Выберите SRT, который уже совпадает с этим видео и сделан на языке диалогов. Выравнивание выполняется на этом устройстве.';

  @override
  String get alignSource => 'Текущие субтитры';

  @override
  String get alignReference => 'Выбрать эталонный SRT';

  @override
  String get alignStart => 'Начать выравнивание';

  @override
  String get alignReading => 'Чтение файлов субтитров…';

  @override
  String get alignMatching => 'Сопоставление диалогов и проверка времени…';

  @override
  String get alignResult => 'Выравнивание готово, можно посмотреть результат';

  @override
  String get alignReview => 'Выравнивание требует проверки';

  @override
  String get alignReviewHelp =>
      'Субтитры не изменены. Проверьте версию и язык эталонных субтитров или настройте задержку вручную.';

  @override
  String get alignApply => 'Использовать выровненную копию';

  @override
  String get alignPreview => 'Проверить в плеере';

  @override
  String get alignOriginal => 'Вернуть исходные субтитры';

  @override
  String get alignApplied => 'Выровненные субтитры применены';

  @override
  String get alignPreviewing =>
      'Предварительный просмотр выровненных субтитров';

  @override
  String get alignRetained => 'Вы можете вернуться к исходным субтитрам.';

  @override
  String get alignCoverage => 'Доля совпавших реплик';

  @override
  String get alignError => 'Ошибка по контрольным точкам, P95';

  @override
  String get alignScale => 'Масштаб временной шкалы';

  @override
  String get alignOffset => 'Сдвиг временной шкалы';

  @override
  String get alignInvalid => 'Некорректные реплики после выравнивания';

  @override
  String get alignEvidence =>
      'Показатели отражают совпадение с эталоном, а не вероятность правильности. Поддерживаются только фиксированный сдвиг и линейная коррекция.';

  @override
  String get alignChooseFiles =>
      'Сначала выберите локальные субтитры SRT и другой, эталонный файл SRT.';

  @override
  String get alignInsufficient =>
      'Совпало слишком мало разных реплик. Попробуйте эталонные субтитры на том же языке и для той же версии.';

  @override
  String get alignReadFailed =>
      'Не удалось прочитать или обработать эти субтитры. Используйте корректные файлы SRT в UTF-8 размером до 4 МБ и не более 12 000 реплик.';

  @override
  String get alignApplyFailed =>
      'Не удалось переключить субтитры. Проверьте выбранную дорожку и повторите попытку.';

  @override
  String get alignSourceChanged =>
      'Выбраны другие субтитры. Верните прежние или запустите выравнивание снова.';

  @override
  String get alignDelayHelp =>
      'При положительных значениях субтитры появляются позже, при отрицательных — раньше. Файл не меняется.';

  @override
  String get alignHistoryEmpty =>
      'В этом сеансе воспроизведения выравнивание еще не применялось.';

  @override
  String get alignHistorySession =>
      'История относится только к этому сеансу воспроизведения. Созданные копии хранятся в хранилище приложения.';

  @override
  String get alignCollapse => 'Свернуть и продолжить просмотр';

  @override
  String get alignPreviewAnchor => 'Перейти к моменту проверки';

  @override
  String get alignReset => 'Сбросить задержку';

  @override
  String get alignReferenceSaved =>
      'Использовать сохраненные распознанные субтитры';

  @override
  String get alignTvNoReference =>
      'Эталонных субтитров пока нет. Сначала загрузите подходящий SRT в разделе «Онлайн-субтитры» или используйте «Ручной сдвиг».';

  @override
  String get alignNoSource =>
      'Выберите внешние или сохраненные субтитры SRT. Встроенные и графические субтитры здесь не поддерживаются.';

  @override
  String get webPlaybackTitle => 'Веб-воспроизведение';

  @override
  String get webPlaybackDescription =>
      'Смотрите общие медиафайлы в браузере в той же локальной сети.';

  @override
  String get webPlaybackEnabled => 'Включить веб-воспроизведение';

  @override
  String get webPlaybackInterface => 'Сетевой интерфейс';

  @override
  String get webPlaybackNoNetwork =>
      'Локальный IPv4-адрес не найден. Подключитесь к локальной сети и повторите попытку.';

  @override
  String get webPlaybackAddress => 'Адрес для браузера';

  @override
  String get webPlaybackPreview => 'Открыть браузер';

  @override
  String get webPlaybackPairing => 'Подключить устройство';

  @override
  String get webPlaybackCode => 'Код сопряжения';

  @override
  String get webPlaybackCodeHelp =>
      'Откройте указанный выше адрес на другом устройстве и введите этот код. Он действует 5 минут.';

  @override
  String get webPlaybackRefreshCode => 'Новый код сопряжения';

  @override
  String get webPlaybackExpired =>
      'Срок действия кода истек. Получите новый код сопряжения.';

  @override
  String get webPlaybackShare => 'Общие папки';

  @override
  String get webPlaybackShareHelp =>
      'Общий доступ открыт только к выбранным и включенным папкам. При отмене доступа воспроизведение останавливается.';

  @override
  String get webPlaybackNoScopes =>
      'Чтобы поделиться папкой, добавьте ее в медиатеку и просканируйте.';

  @override
  String get webPlaybackSessions => 'Сейчас смотрят';

  @override
  String get webPlaybackNoSessions => 'Сейчас никто не смотрит.';

  @override
  String get webPlaybackEndSession => 'Завершить удаленное воспроизведение';

  @override
  String get webPlaybackDirect => 'Прямое воспроизведение · Исходное качество';

  @override
  String get webPlaybackKeepOpen =>
      'Не закрывайте приложение. Поддерживаемые форматы зависят от браузера.';

  @override
  String get webPlaybackHttpNotice =>
      'Используйте только в доверенной локальной сети. HTTP-трафик не шифруется. При остановке сервиса все устройства отключаются.';

  @override
  String get webPlaybackFailed =>
      'Не удалось обновить веб-воспроизведение. Проверьте сеть и убедитесь, что порт 8090 свободен.';

  @override
  String get webPlaybackCopied => 'Адрес скопирован';

  @override
  String get webPlaybackStopped => 'Сервис выключен';

  @override
  String get tvViewDetails => 'Подробнее';

  @override
  String get tvSeekHint =>
      'Влево/вправо — предпросмотр · OK — перейти · Назад — отмена';

  @override
  String get tvPreciseHint => 'Вверх — точный выбор';

  @override
  String get syncTitle => 'Общее пространство';

  @override
  String get syncDescription =>
      'Синхронизируются настройки, идентификаторы ресурсов и история просмотров. Учетные данные и разрешения устройства остаются на нем.';

  @override
  String get syncEnable => 'Включить синхронизацию пространства';

  @override
  String get syncDisable => 'Приостановить синхронизацию';

  @override
  String get syncNow => 'Синхронизировать сейчас';

  @override
  String get syncEnabled => 'Синхронизация пространства включена';

  @override
  String get syncDisabled => 'Синхронизация пространства не включена';

  @override
  String get syncCoverageTitle => 'Что синхронизируется';

  @override
  String get syncCoverageEntry => 'Что синхронизируется';

  @override
  String get syncCoverageEntryHint =>
      'Посмотрите по типам источников, синхронизируются ли подключения, пароли, каталоги медиа и история просмотров.';

  @override
  String get syncCoverageIntro =>
      'После начала синхронизации пространство обрабатывает медиаисточники этого устройства, как показано ниже. Устройства, которые присоединятся к пространству, получат эти источники автоматически.';

  @override
  String get syncCoverageSource => 'Источник';

  @override
  String get syncCoverageConnection => 'Подключение';

  @override
  String get syncCoverageSecret => 'Пароль';

  @override
  String get syncCoverageLibrary => 'Медиа и история';

  @override
  String get syncCoverageNetwork => 'SMB, WebDAV, FTP, SFTP, S3';

  @override
  String get syncCoverageMediaServers => 'Jellyfin, Emby, Plex';

  @override
  String get syncCoverageCloudDrives => 'OneDrive, Dropbox, Google Drive';

  @override
  String get syncCoverageLocal => 'Локальные папки, DLNA';

  @override
  String get syncCoverageAuto => 'Автоматически';

  @override
  String get syncCoverageEncrypted => 'Зашифровано';

  @override
  String get syncCoverageSynced => 'Синхронизируется';

  @override
  String get syncCoverageAccountFolder => 'Аккаунт и папка';

  @override
  String get syncCoverageSignInEach => 'Вход на каждом';

  @override
  String get syncCoverageStaysLocal => 'Это устройство';

  @override
  String get syncCoverageNotSynced => 'Не синхронизируется';

  @override
  String get syncCoverageNoteSecrets =>
      'Пароли и токены медиасерверов синхронизируются в виде, зашифрованном ключом пространства; сервер их никогда не видит. Токены входа в облачные диски регулярно меняются, поэтому на каждом устройстве нужно отдельно войти в тот же аккаунт.';

  @override
  String get syncCoverageNoteWebdav =>
      'WebDAV включает Jianguoyun и 123 Cloud Drive.';

  @override
  String get syncCoverageNoteHistory =>
      'Существующая локальная история просмотров не импортируется автоматически.';

  @override
  String get syncCoverageNoteJoin =>
      'При приподключении к существующему пространству прежние источники этого устройства в него не попадают и возвращаются, если вы выйдете из пространства.';

  @override
  String get syncCoverageNoteDelete =>
      'Если удалить синхронизированное подключение на одном устройстве, оно исчезнет только с этого устройства.';

  @override
  String get syncCoverageAccept => 'Согласиться и продолжить';

  @override
  String syncCatalogProgress(int done, int total) {
    return 'Отправка каталога медиа: $done / $total';
  }

  @override
  String syncFailure(String code) {
    return 'Не удалось завершить синхронизацию ($code). Кэшированные данные сохранены.';
  }

  @override
  String get syncMemberPaused =>
      'Срок действия тарифа пространства истек, или тариф изменился, поэтому ваша синхронизация приостановлена. Обратитесь к администратору пространства.';

  @override
  String get syncSources => 'Общие источники';

  @override
  String get syncResources => 'Ресурсы и история просмотров';

  @override
  String get syncHistory => 'История просмотров';

  @override
  String get syncHistoryNotSynced =>
      'Это видео еще не синхронизировано, поэтому общая история его просмотров недоступна. Проверьте источник и статус синхронизации в настройках.';

  @override
  String get syncHistoryEmpty => 'Истории просмотров пока нет.';

  @override
  String get syncRestore => 'Восстановить этот момент';

  @override
  String get syncRestoreConfirm =>
      'Сохранить текущую позицию в истории и начать новый сеанс с выбранной?';

  @override
  String get syncConflict => 'Другое устройство изменило эти данные';

  @override
  String get syncConflictDescription =>
      'Ваше изменение сохранено. Посмотрите актуальное состояние, прежде чем выбрать, какое изменение оставить.';

  @override
  String get syncKeepMine => 'Оставить мое изменение';

  @override
  String get syncKeepCloud => 'Использовать версию из облака';

  @override
  String get syncCandidates => 'Варианты продолжения из офлайн-просмотра';

  @override
  String get syncEmpty => 'Общих записей пока нет.';

  @override
  String get syncOnlyEpisode =>
      'Выбор субтитров: только для этой серии или файла';

  @override
  String get syncWholeSeries => 'Выбор субтитров: для всего сериала';

  @override
  String get syncReplace => 'Подтвердить замену содержимого';

  @override
  String get syncReplaceConfirm =>
      'Зарегистрировать новый идентификатор ресурса для этого содержимого? Прежняя история просмотров останется у исходного ресурса.';

  @override
  String get syncLegacyDatabase =>
      'Для этой старой медиатеки нужно отдельно запустить перенос. Данные сохранены; перед преобразованием сделайте резервную копию.';

  @override
  String get syncPublicTemplate =>
      'Шаблон общего источника и правила сканирования';

  @override
  String get syncScanRoots =>
      'Относительные папки для сканирования (по одной в строке)';

  @override
  String get syncScanExclusions =>
      'Относительные исключения (по одному в строке)';

  @override
  String get syncMediaOverrides => 'Общие изображения и ручные метаданные';

  @override
  String get syncHidden => 'Скрыть в этом аккаунте';

  @override
  String get syncTitleOverride => 'Отображаемое название';

  @override
  String get syncOverviewOverride => 'Описание';

  @override
  String get syncArtworkKey => 'Путь к постеру TMDB (необязательно)';

  @override
  String get syncDiscardCandidate =>
      'Оставить позицию из облака и сохранить историю';

  @override
  String get syncStateWatched => 'Отметить как просмотренное';

  @override
  String get syncStateUnwatched => 'Отметить как непросмотренное';

  @override
  String get syncStateClear => 'Сбросить текущий прогресс';

  @override
  String get syncDevice => 'Устройство';

  @override
  String get syncEvent => 'Событие';

  @override
  String get syncCurrent => 'Текущая точка продолжения';

  @override
  String get syncRuleSaveFailed =>
      'Общее правило субтитров не сохранено; для этого просмотра действует выбор на устройстве.';

  @override
  String get syncRevoke => 'Отозвать доступ к синхронизации';

  @override
  String get syncRevokeConfirm =>
      'Отозвать доступ этого устройства к синхронизации? Кэшированные данные останутся на нем. Вход в аккаунт и доступ к Relay управляются отдельно.';

  @override
  String get syncReactivate =>
      'Войдите снова, чтобы восстановить это устройство';

  @override
  String get syncDevices => 'Устройства синхронизации';

  @override
  String get syncThisDevice => 'Это устройство';

  @override
  String get syncSpaceTitle => 'Общее пространство';

  @override
  String get syncSpaceDescription =>
      'Общие медиафайлы и история просмотров на всех устройствах.';

  @override
  String get syncSpaceCreating => 'Создание пространства…';

  @override
  String get syncSpacePreparingDevice =>
      'Подготовка устройства к синхронизации и удаленному доступу…';

  @override
  String get syncSpaceCreate => 'Создать общее пространство';

  @override
  String get syncSpaceJoin => 'Присоединить новое устройство';

  @override
  String get syncSpaceCreateHint =>
      'Электронная почта не нужна. Можно задать пароль пространства. Это устройство станет администратором, а его источники и история просмотров перейдут в новое пространство.';

  @override
  String get syncSpaceJoinHint =>
      'На устройстве, которое уже есть в пространстве, отсканируйте QR-код или введите код сопряжения для одобрения. Источники и история этого устройства будут временно скрыты и вернутся, если вы выйдете из пространства.';

  @override
  String get syncSpaceRecover => 'Восстановить пространство';

  @override
  String get syncSpaceEmailRegisterAction => 'Зарегистрироваться';

  @override
  String get syncSpaceEmailLoginAction => 'Войти';

  @override
  String get syncSpaceRecoverAction => 'Восстановить';

  @override
  String get syncSpaceJoinAction => 'Присоединиться';

  @override
  String get syncSpaceCreateAction => 'Создать';

  @override
  String get syncSpaceEmailRegisterHint =>
      'Зарегистрируйтесь с помощью кода из письма, затем войдите.';

  @override
  String get syncSpaceEmailRegister => 'Создать аккаунт по электронной почте';

  @override
  String get syncSpaceEmailLoginHint =>
      'Если у вас уже есть аккаунт с электронной почтой.';

  @override
  String get syncSpaceEmailLogin => 'Войти по электронной почте';

  @override
  String get syncSpaceEmailFooter =>
      'Войдите по электронной почте. Можно задать пароль пространства, чтобы разблокировать сохраненные пароли сервисов на новых устройствах.';

  @override
  String get syncSpaceEmailSection => 'Аккаунт электронной почты';

  @override
  String get syncSpaceRecoverHint =>
      'Если вы привязали электронную почту, войдите с ее помощью. Иначе введите ID пространства и пароль пространства. ID указан в настройках пространства.';

  @override
  String get syncSpaceJoinByDevice =>
      'Присоединиться с помощью другого устройства';

  @override
  String get syncSpaceJoinExisting =>
      'Присоединиться к существующему пространству';

  @override
  String get syncSpaceRecommended => 'Без электронной почты';

  @override
  String get syncSpaceRecoveryKey => 'Ключ восстановления';

  @override
  String get syncSpaceRecoveryKeyFormat =>
      'Неверный формат ключа восстановления. Введите ключ полностью, начиная с OPX1.';

  @override
  String get syncSpaceRecoveryKeyInvalid =>
      'Ключ восстановления недействителен. Убедитесь, что используете последний ключ этого пространства.';

  @override
  String get syncSpaceRecoveryWarning =>
      'Храните этот ключ в надежном месте. С его помощью можно получить доступ к вашему общему пространству. Если потерять все устройства и этот ключ, восстановить пространство будет невозможно.';

  @override
  String get syncSpaceNoKey =>
      'На этом устройстве нет сохраненного ключа восстановления. Можно создать новый взамен.';

  @override
  String get syncSpaceCopyKey => 'Скопировать ключ';

  @override
  String get syncSpaceSavedKey => 'Ключ сохранен';

  @override
  String get syncSpaceRotateKey => 'Заменить ключ восстановления';

  @override
  String get syncSpaceRotateWarning =>
      'Предыдущий ключ восстановления перестанет работать. Сопряженные устройства останутся подключенными. Сохраните новый ключ.';

  @override
  String get syncSpaceWaiting =>
      'Попросите администратора открыть на подключённом устройстве раздел «Общий доступ и синхронизация» → «Добавить устройство», затем отсканировать или ввести этот код.';

  @override
  String get syncSpaceExpires =>
      'Действует 5 минут. Данные не передаются, пока запрос не одобрят на уже подключенном устройстве.';

  @override
  String syncSpaceSafetyCode(String code) {
    return 'Код безопасности $code';
  }

  @override
  String get syncSpaceKeyWaiting =>
      'На устройстве, которое уже синхронизирует пароли, откройте «Общий доступ и синхронизация» → «Управление устройствами» → «Добавить устройство». Отсканируйте этот QR-код и подтвердите.';

  @override
  String get syncSpaceKeyMissing =>
      'Пароли еще не синхронизированы на это устройство';

  @override
  String get syncSpaceKeyMissingDescription =>
      'Разблокируйте это устройство паролем пространства.';

  @override
  String get syncSpaceGetKey => 'Получить с другого устройства';

  @override
  String get syncSpaceApprove => 'Добавить устройство';

  @override
  String get syncSpaceVerify =>
      'Проверьте имя устройства и код сопряжения. После одобрения устройство получит доступ к общей медиатеке и удаленным медиасервисам.';

  @override
  String get syncSpaceReject => 'Отклонить';

  @override
  String get syncSpaceCode => 'Код сопряжения';

  @override
  String get syncSpaceScan => 'Отсканируйте QR-код нового устройства';

  @override
  String get syncSpaceCameraFallback =>
      'Камера недоступна или доступ запрещен. Вернитесь назад и введите код сопряжения.';

  @override
  String get syncSpaceRequestFailed =>
      'Проверьте подключение и ключ или код. Если срок сопряжения истек или запрос отклонен, получите новый код.';

  @override
  String get syncSpaceRetry => 'Получить новый код';

  @override
  String get syncSpaceLeave => 'Отключиться от пространства';

  @override
  String get syncSpaceLeaveWarning =>
      'Чтобы вернуться, войдите с привязанной электронной почтой или введите ID пространства и пароль пространства. После отключения синхронизация и удаленный доступ на этом устройстве прекратятся. Источники, история просмотров и настройки пространства будут удалены с устройства, а прежнее локальное содержимое восстановится.';

  @override
  String get syncSpaceLinkAccount => 'Привязать аккаунт электронной почты';

  @override
  String get syncSpaceAccountLinked => 'Аккаунт электронной почты привязан';

  @override
  String get syncSpaceAccountDescription =>
      'Привяжите электронную почту, чтобы входить с ней в это пространство.';

  @override
  String get syncSpaceAccountConflict =>
      'Этот аккаунт или пространство уже привязаны. Используйте существующее пространство; данные разных пространств автоматически не объединяются.';

  @override
  String get remoteSpaceHint =>
      'Удаленный доступ предоставляет ваше пространство. Управляйте устройствами и доступом в настройках пространства.';

  @override
  String get remoteSpaceJoinHint =>
      'Присоединитесь к пространству в настройках, чтобы автоматически получить удаленный доступ к его медиасервисам.';

  @override
  String get userFeedback => 'Обратная связь';

  @override
  String get userFeedbackPlaceholder =>
      'Что произошло? Чего вы ожидали? Не указывайте пароли и другую конфиденциальную информацию.';

  @override
  String get userFeedbackName => 'Имя (необязательно)';

  @override
  String get userFeedbackEmail => 'Электронная почта (необязательно)';

  @override
  String get userFeedbackSubmit => 'Отправить отзыв';

  @override
  String get userFeedbackSuccess => 'Спасибо за ваш отзыв!';

  @override
  String get userFeedbackError =>
      'Не удалось отправить отзыв. Попробуйте еще раз.';

  @override
  String get userFeedbackRequired => 'Введите описание.';

  @override
  String get userFeedbackRequiredLabel => ' (обязательно)';

  @override
  String get userFeedbackUnavailable =>
      'Обратная связь сейчас недоступна. Повторите попытку позже.';

  @override
  String get userFeedbackMessage => 'Описание';

  @override
  String get updateCheck => 'Проверить обновления';

  @override
  String get updateChecking => 'Проверка…';

  @override
  String updateAvailable(String version) {
    return 'Доступна новая версия $version';
  }

  @override
  String get updateViewRelease => 'Посмотреть обновление';

  @override
  String get updateLater => 'Позже';

  @override
  String get updateIgnore => 'Пропустить эту версию';

  @override
  String get updateCurrent => 'У вас последняя доступная версия.';

  @override
  String get updateRequiredTitle => 'Требуется обновление';

  @override
  String get updateRequiredSync =>
      'Обновите OpenPlayX, чтобы возобновить синхронизацию пространства.';

  @override
  String get updateAppleTvInstructions =>
      'На Apple TV откройте App Store, найдите OpenPlayX и выберите «Обновить».';

  @override
  String get updateCheckFailed =>
      'Не удалось проверить наличие обновлений. Попробуйте еще раз.';

  @override
  String get updateOpenFailed => 'Не удалось открыть страницу обновления.';

  @override
  String get connectorBindTitle => 'Привязать Connector';

  @override
  String get connectorBindHint =>
      'Создайте код сопряжения на странице Connector, затем отсканируйте или введите его здесь.';

  @override
  String connectorBindConfirm(String name, String space, String code) {
    return 'Привязать «$name» к этому пространству?\n\nПространство: $space\nКод сопряжения: $code\n\nУстройства этого пространства получат доступ к медиасервисам, опубликованным этим Connector.';
  }

  @override
  String get connectorBindApprove => 'Проверить и привязать';

  @override
  String get connectorBindScan => 'Сканировать QR-код Connector';

  @override
  String get connectorBindDone =>
      'Привязка одобрена. Connector автоматически завершит подключение.';

  @override
  String get connectorBindInvalid =>
      'Введите действительный код сопряжения Connector из 10 символов или отсканируйте его QR-код.';

  @override
  String get connectorBindExpired =>
      'Срок действия кода сопряжения истек, или код уже использован. Создайте новый код на странице Connector.';

  @override
  String get connectorBindFailed =>
      'Не удалось привязать этот Connector. Проверьте подключение и убедитесь, что это устройство — администратор пространства.';

  @override
  String get connectorBindAdminRequired =>
      'Отсканируйте код Connector на устройстве администратора пространства.';

  @override
  String get connectorKeyTitle => 'Разрешить синхронизацию паролей';

  @override
  String connectorKeyConfirm(String name) {
    return 'Разрешить «$name» синхронизировать пароли медиасервисов?\n\nПриложение зашифрует ключ пространства только для этого Connector. С его помощью Connector безопасно передает пароли своих сервисов, чтобы ваши устройства могли войти. Он также сможет расшифровать другие пароли, сохраненные в пространстве.';
  }

  @override
  String get connectorKeyApprove => 'Разрешить';

  @override
  String get connectorKeyNeedsScan =>
      'Отсканируйте QR-код на странице Connector или вставьте скопированную там ссылку для сопряжения. Одного 10-значного кода сопряжения недостаточно, чтобы передать ключ шифрования.';

  @override
  String get connectorKeyMissing =>
      'Разблокируйте пространство на этом устройстве и повторите попытку.';

  @override
  String get syncCurrentAccountRole => 'Роль текущего аккаунта';

  @override
  String get syncDeviceRoleAdmin => 'Администратор';

  @override
  String get syncDeviceRoleMember => 'Член семьи';

  @override
  String get syncDeviceRoleUnknown =>
      'Не подтверждено — синхронизируйте, чтобы проверить';

  @override
  String get syncDeviceRolesHint =>
      'В пространстве может быть несколько устройств-администраторов. Администраторы одобряют устройства и привязку Connector; участники могут синхронизировать и воспроизводить общие медиафайлы.';

  @override
  String get syncSpaceOverview => 'Сведения о пространстве';

  @override
  String get syncSpaceOverviewHint =>
      'Все, что связано с этим пространством: аккаунт, устройства, Connector, сервисы и общие ресурсы.';

  @override
  String get syncSpaceId => 'ID пространства';

  @override
  String get syncSpaceLinkedEmail => 'Привязанная электронная почта';

  @override
  String get syncSpaceNoEmail => 'Не привязана';

  @override
  String get syncSpaceE2eeKey => 'Ключ сквозного шифрования';

  @override
  String get syncSpaceKeyReady => 'Создан';

  @override
  String get syncSpaceKeyBackedUp =>
      'Создан · можно восстановить с помощью ключа восстановления';

  @override
  String get syncSpaceKeyNone => 'Не создан';

  @override
  String get syncSpaceRecoveryVersion => 'Версия ключа восстановления';

  @override
  String get syncSpaceRoles => 'Роли';

  @override
  String syncSpaceRoleCounts(int admins, int members) {
    return 'Администраторы: $admins · Участники: $members';
  }

  @override
  String get syncSpaceResourceSummary => 'Ресурсы';

  @override
  String syncSpaceResourceCounts(int sources, int resources) {
    return 'Общие источники: $sources · Ресурсы: $resources';
  }

  @override
  String get syncSpaceConnectors => 'Привязанные Connector';

  @override
  String get syncSpaceNoConnectors =>
      'К этому пространству не привязан ни один Connector.';

  @override
  String get syncSpaceServices => 'Медиасервисы';

  @override
  String get syncSpaceNoServices => 'Медиасервисов пока нет.';

  @override
  String get syncSpaceStatusEnabled => 'Включено';

  @override
  String get syncSpaceStatusDisabled => 'Отключено';

  @override
  String get syncSpaceDeviceRevoked => 'Доступ отозван';

  @override
  String syncSpaceServiceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сервиса',
      many: '$count сервисов',
      few: '$count сервиса',
      one: '$count сервис',
    );
    return '$_temp0';
  }

  @override
  String get syncProgressUploads => 'Отправка прогресса просмотра';

  @override
  String get syncProgressQueued => 'Ожидает отправки';

  @override
  String get syncProgressQueuedHint =>
      'Отправится автоматически при подключении к сети.';

  @override
  String get syncProgressUnmapped => 'Ожидает регистрации медиафайла';

  @override
  String get syncProgressUnmappedHint =>
      'Добавится в очередь автоматически после регистрации ресурса.';

  @override
  String get syncProgressUploadsFooter =>
      'Только прогресс просмотра. Ход отправки каталога показан вверху.';

  @override
  String get serverEnvironment => 'Среда сервера';

  @override
  String get serverProduction => 'Рабочий сервер';

  @override
  String get serverTest => 'Тестовый сервер (api-local)';

  @override
  String get serverEnvironmentDescription =>
      'После смены сервера перезапустите приложение.';

  @override
  String get serverSwitchTitle => 'Сменить сервер при следующем запуске?';

  @override
  String get serverSwitchDescription =>
      'У каждого сервера свои локальные данные и учетные данные. При первом входе на тестовый сервер данных не будет. При возврате на рабочий сервер ваши данные восстановятся. Медиафайлы не удаляются. Чтобы применить изменение, полностью закройте все окна приложения и откройте его снова.';

  @override
  String get serverRestartRequired => 'Требуется перезапуск';

  @override
  String get serverRestartDescription =>
      'Выбор сохранен. Полностью закройте все окна приложения и откройте его снова. До этого приложение будет использовать текущий сервер и данные.';

  @override
  String get syncWatchGroup => 'Группа просмотра';

  @override
  String get syncWatchGroupDefault => 'Группа просмотра по умолчанию';

  @override
  String get syncWatchGroupIndependent => 'Смотреть отдельно (новая группа)';

  @override
  String get syncWatchGroupName => 'Название группы';

  @override
  String get syncWatchGroupHint =>
      'Устройства одной группы используют общий прогресс просмотра. Общие медиафайлы доступны всем группам.';

  @override
  String get syncWatchGroupChangeHint =>
      'Устройство будет использовать прогресс просмотра новой группы. Прежний прогресс и то, что воспроизводится сейчас, останутся в старой группе.';

  @override
  String get syncScanImage => 'Сканировать QR-код из фото';

  @override
  String get syncScanImageFailed =>
      'Действительный QR-код не найден. Выберите актуальный снимок экрана с кодом сопряжения.';

  @override
  String get spaceManagementTitle => 'Общий доступ и синхронизация';

  @override
  String get spaceHomeHint =>
      'Управление общими медиафайлами, группами просмотра и подключенными устройствами.';

  @override
  String get spaceFamilyWatching => 'Семейный просмотр';

  @override
  String get spaceViewingGroups => 'Группы просмотра';

  @override
  String get spaceDevicesTitle => 'Управление устройствами';

  @override
  String get spaceMediaConnections => 'Медиа и подключения';

  @override
  String get spaceSharedMedia => 'Общее содержимое';

  @override
  String get spaceConnections => 'Удаленный доступ';

  @override
  String get spaceConnectionDetails => 'Подключение Relay и диагностика';

  @override
  String get spaceSettingsTitle => 'Настройки пространства';

  @override
  String get spaceSyncPreferences => 'Сведения о синхронизации';

  @override
  String get spaceAccountRecovery => 'Управление аккаунтом';

  @override
  String get spaceThisViewingGroup => 'Группа этого устройства';

  @override
  String get spaceSearchResources => 'Поиск ресурсов по названию';

  @override
  String get spaceShowMore => 'Показать еще';

  @override
  String get subtitleSize => 'Размер субтитров';

  @override
  String get subtitleDefaultLanguage => 'Язык субтитров по умолчанию';

  @override
  String get asrOpenAiCompatible => 'Совместимый с OpenAI';

  @override
  String get errSelectSmbShare => 'Сначала выберите общую папку SMB.';

  @override
  String get errConfigureSmbShare => 'Укажите целевую общую папку SMB.';

  @override
  String get errTargetFolderIsFile =>
      'На месте целевой папки уже есть файл с таким именем.';

  @override
  String get errPartialDestinationChanged =>
      'Частично переданный файл изменился. Повторите передачу.';

  @override
  String get errInvalidDestinationName => 'Недопустимое имя целевого файла.';

  @override
  String get errWriteFolderRelative =>
      'Путь к папке должен быть относительным — от корневой папки источника.';

  @override
  String get errTransferTooLarge => 'Файл больше ожидаемого.';

  @override
  String get errTransferIncomplete => 'Файл передан не полностью.';

  @override
  String get errDestinationNotDirectory => 'Целевой путь не является папкой.';

  @override
  String get errSourceNotWritable => 'Запись в целевой источник невозможна.';

  @override
  String get errTransferCancelled => 'Передача отменена.';

  @override
  String get errTransferSameNameLimit =>
      'Слишком много файлов с одинаковым именем.';

  @override
  String get syncEventPause => 'Приостановлено';

  @override
  String get syncEventComplete => 'Просмотрено';

  @override
  String get syncEventExit => 'Плеер закрыт';

  @override
  String get syncEventSeekBefore => 'Перед перемоткой';

  @override
  String get syncEventProgress => 'Прогресс сохранен';

  @override
  String get syncEventStart => 'Воспроизведение началось';

  @override
  String get syncEventBackground => 'Приложение свернуто';

  @override
  String get syncEventMarkWatched => 'Отмечено как просмотренное';

  @override
  String get syncEventMarkUnwatched => 'Отмечено как непросмотренное';

  @override
  String get syncEventClear => 'Прогресс сброшен';

  @override
  String get syncEventRestoreBefore => 'Перед восстановлением прогресса';

  @override
  String get syncEventRestore => 'Прогресс восстановлен';

  @override
  String get billingPaymentIssue =>
      'Не удалось оплатить продление. Обновите способ оплаты там, где вы оформили подписку.';

  @override
  String get billingConfirmed => 'Ваша подписка обновлена.';

  @override
  String get billingMemberCount => 'Участники пространства';

  @override
  String get billingRelayTraffic => 'Трафик Relay';

  @override
  String billingRelayUsage(String used, String total) {
    return '$used / $total ГБ';
  }

  @override
  String billingRenewsOn(String date) {
    return 'Продлится $date';
  }

  @override
  String billingAccessEnds(String date) {
    return 'Автопродление отключено. Доступ сохранится до $date.';
  }

  @override
  String get billingContactAdmin =>
      'Чтобы изменить тариф, обратитесь к администратору пространства.';

  @override
  String get billingRelayContactAdmin =>
      'В этом пространстве закончился трафик Relay. Обратитесь к администратору пространства или дождитесь следующего расчетного периода.';

  @override
  String get billingMemberLimit =>
      'В этом пространстве достигнут лимит участников. Выберите для этого устройства существующего участника или посмотрите тарифы.';

  @override
  String get billingLocalPlayback =>
      'Тариф общий для всех участников. Локальное воспроизведение доступно всегда.';

  @override
  String get billingFamilyPlans => 'Семейные тарифы';

  @override
  String get billingContinue => 'Продолжить';

  @override
  String get billingConfirmPlan => 'Подтвердить тариф';

  @override
  String billingChannel(String channel) {
    return 'Способ оплаты: $channel';
  }

  @override
  String get billingRenewalTerms =>
      'Оплата ежемесячная, с автоматическим продлением. Проверьте итоговую сумму и дату продления на странице оплаты.';

  @override
  String get billingChangeTerms =>
      'При оплате проверьте итоговую сумму, возможный перерасчет и дату вступления изменения в силу.';

  @override
  String get billingCancelTerms =>
      'Отключите автопродление там, где вы оформили подписку. Платный тариф действует до конца текущего расчетного периода, затем применяются лимиты бесплатного тарифа.';

  @override
  String get billingManageTerms =>
      'Управлять продлением, обновить способ оплаты и посмотреть счета можно там, где вы оформили подписку.';

  @override
  String get billingManageOnOtherDevice =>
      'Управляйте тарифом в OpenPlayX на телефоне или компьютере.';

  @override
  String get billingManageAppleTv =>
      'На Apple TV откройте «Настройки», перейдите в свою учетную запись и выберите «Подписки».';

  @override
  String get billingTitle => 'Подписка';

  @override
  String get billingLoginRequired =>
      'Перед покупкой войдите в аккаунт и привяжите его в настройках пространства.';

  @override
  String get billingUnavailable =>
      'Сведения о подписке недоступны. Повторите попытку позже.';

  @override
  String get billingNotConfigured => 'Подписки пока недоступны.';

  @override
  String get billingRefresh => 'Обновить данные о расходе';

  @override
  String get billingRestore => 'Восстановить покупки';

  @override
  String get billingRestoreDone => 'Подписка восстановлена.';

  @override
  String get billingRestoreNothing => 'Нет покупок для восстановления.';

  @override
  String get billingManage => 'Управление подпиской';

  @override
  String get billingBuy => 'Подписаться';

  @override
  String get billingUsed => 'Использовано';

  @override
  String get billingAvailable => 'Доступно';

  @override
  String get billingReserved => 'Зарезервировано для активных сессий';

  @override
  String get billingHeld => 'Ожидает сверки';

  @override
  String get billingExpiry => 'Конец текущего периода';

  @override
  String billingNextPlan(String plan, String date) {
    return 'С $date — тариф «$plan»';
  }

  @override
  String get billingScheduledPlan => 'Запланировано';

  @override
  String get billingMonthly => 'в месяц';

  @override
  String get billingProcessing => 'Ожидание подтверждения покупки…';

  @override
  String get billingOriginalChannel =>
      'Управляйте этой подпиской там, где вы ее купили.';

  @override
  String get billingStoreUnavailable =>
      'Магазин или подписки сейчас недоступны на этом устройстве. Повторите попытку позже.';

  @override
  String get billingPurchaseFailed =>
      'Не удалось подтвердить покупку. Обновите данные или восстановите покупки и повторите попытку.';

  @override
  String get billingPlanFree => 'Бесплатный';

  @override
  String get billingPlanFamily6 => 'Семейный базовый';

  @override
  String get billingPlanFamily12 => 'Семейный плюс';

  @override
  String get billingPlanRelay30 => 'Relay Легкий';

  @override
  String get billingPlanRelay100 => 'Relay Стандартный';

  @override
  String get billingPlanRelay500 => 'Relay Большой';

  @override
  String get billingRestoreBeforeChange =>
      'Прежде чем менять подписку, восстановите покупки.';

  @override
  String get billingPurchaseInProgress =>
      'Покупка уже выполняется. Завершите ее или повторите попытку позже.';

  @override
  String get billingQuotaExhausted =>
      'В этом пространстве закончился трафик Relay. Перейдите на более высокий тариф или дождитесь следующего расчетного периода.';

  @override
  String get billingIntro =>
      'Выберите тариф для семейного доступа и удаленного просмотра.';

  @override
  String get billingCurrentPlan => 'Текущий тариф';

  @override
  String get billingNoSubscription => 'Подписка не требуется';

  @override
  String get billingFreeDescription => 'Доступно и без подписки.';

  @override
  String get billingChoosePlan => 'Выберите тариф';

  @override
  String get billingPricePending => 'Цена недоступна';

  @override
  String billingMonthlyTraffic(String amount) {
    return '$amount ГБ/мес.';
  }

  @override
  String billingMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count члена семьи',
      many: '$count членов семьи',
      few: '$count члена семьи',
      one: '$count член семьи',
    );
    return '$_temp0';
  }

  @override
  String billingSpeed(String amount) {
    return 'До $amount МБ/с';
  }

  @override
  String get usageTitle => 'Расход';

  @override
  String usageAmount(String amount) {
    return '$amount ГБ';
  }

  @override
  String usageTotal(String amount) {
    return 'из $amount ГБ в этом периоде';
  }

  @override
  String usageUsed(String amount) {
    return 'Использовано $amount ГБ';
  }

  @override
  String get usageExhausted => 'Исчерпано';

  @override
  String usageProgress(String used, String total) {
    return 'Использовано $used ГБ из $total ГБ.';
  }

  @override
  String usageRenews(String date) {
    return 'Лимит обновится $date';
  }

  @override
  String usageEnds(String date) {
    return 'Текущий период до $date';
  }

  @override
  String get usageViewPlans => 'Тарифы';

  @override
  String get usageScope =>
      'Лимит расходуется только при передаче через официальный Relay. Локальные подключения и ваш собственный Relay его не расходуют.';

  @override
  String get usageNotEnabled =>
      'Учет трафика пока недоступен. Когда он будет включен, здесь появится остаток вашего лимита.';

  @override
  String get plAudioCdRequired =>
      'Файлы CDA — это лишь ссылки на дорожки аудио-CD. Вставьте оригинальный диск и откройте дорожку с оптического привода в Windows.';

  @override
  String get plProtectedAudioUnsupported =>
      'Это аудио зашифровано. Воспроизведение защищенных файлов Audible/AAX не поддерживается; выберите незашифрованный аудиофайл, на который у вас есть права.';

  @override
  String get tvSettingsDescription =>
      'Настройка воспроизведения, субтитров, внешнего вида и общего доступа.\nДругие параметры — внутри каждого раздела.';

  @override
  String get videoCacheTitle => 'Кэш видео';

  @override
  String get videoCacheDescription =>
      'Хранит на этом устройстве индексы видео, недавно просмотренные и заранее загруженные фрагменты. Сохраняется после выхода из приложения и его перезапуска.';

  @override
  String get videoCacheSize => 'Лимит кэша';

  @override
  String get videoCacheLimitDescription =>
      'При заполнении автоматически удаляются данные, которые не использовались дольше всего.';

  @override
  String get videoCacheUsed => 'Данные в кэше';

  @override
  String get videoCacheClear => 'Очистить кэш видео';

  @override
  String get videoCacheClearTitle => 'Очистить кэш видео?';

  @override
  String get videoCacheClearDescription =>
      'Кэшированные индексы и фрагменты видео будут удалены. Исходные видео и история просмотров сохранятся. Воспроизводимое сейчас видео может ненадолго прерваться для буферизации.';

  @override
  String get videoCacheCleared => 'Кэш видео очищен.';

  @override
  String get videoCacheClearFailed =>
      'Не удалось очистить кэш видео. Попробуйте еще раз.';

  @override
  String get videoCacheDisabled => 'Выкл.';

  @override
  String get videoCacheUnavailable => 'Недоступно';

  @override
  String get videoCacheAuto => 'Автоматически (рекомендуется)';

  @override
  String get videoCacheAutoDescription =>
      'Подстраивается под свободное место на устройстве. При заполнении автоматически удаляются данные, которые не использовались дольше всего.';

  @override
  String get videoCacheFree => 'Свободно на устройстве';

  @override
  String get videoCacheActiveLimit => 'Действующий лимит';

  @override
  String get videoCacheLowSpace =>
      'На устройстве мало места, поэтому кэш автоматически уменьшен.';

  @override
  String get videoCachePaused =>
      'На устройстве мало места, поэтому кэширование приостановлено. На воспроизведение это не влияет.';

  @override
  String get plInfoDynamicRange => 'Динамический диапазон источника';

  @override
  String get plInfoVideoOutput => 'Вывод на экран';

  @override
  String get plInfoRenderer => 'Рендерер видео';

  @override
  String aiViewOn(String platform) {
    return 'Смотреть на $platform';
  }

  @override
  String aiViewOnPhone(String platform) {
    return 'Смотреть на $platform с телефона';
  }

  @override
  String aiViews(String count) {
    return 'Просмотры: $count';
  }

  @override
  String get aiInLibrary => 'В вашей медиатеке';

  @override
  String get aiJustOpened => 'Только что открыто';

  @override
  String get aiDownload => 'Скачать';

  @override
  String aiDownloadFrom(String platform) {
    return 'С $platform';
  }

  @override
  String get aiDownloadQuality => 'Качество';

  @override
  String get aiDownloadRecommended =>
      'Рекомендуется, подходит для большинства экранов';

  @override
  String get aiDownloadSharper => 'Чётче картинка, больше файл';

  @override
  String get aiDownloadSmall => 'Небольшой файл';

  @override
  String get aiDownloadSmallest => 'Самый маленький файл';

  @override
  String get aiDownloadNoRoom => 'Не помещается в сервис загрузки';

  @override
  String get aiDownloadSubtitles => 'Субтитры';

  @override
  String get aiDownloadNoSubtitles => 'Нет';

  @override
  String get aiDownloadSaveTo => 'Куда сохранится';

  @override
  String aiDownloadInSource(String source) {
    return 'Источник «$source»';
  }

  @override
  String get aiDownloadServiceDecides => 'Решает сервис загрузки';

  @override
  String get aiDownloadAfterwards => 'После загрузки';

  @override
  String get aiDownloadPlaysAfterwards => 'Можно смотреть прямо здесь';

  @override
  String get aiDownloadPlaysIfReachable =>
      'Можно смотреть, если файл доступен приложению';

  @override
  String get aiDownloadNote =>
      'Сервис загрузки скачивает и хранит файл у себя и не занимает место на этом устройстве.';

  @override
  String get aiDownloadStart => 'Поручить сервису';

  @override
  String aiDownloadStartSize(String size) {
    return 'Поручить сервису · около $size';
  }

  @override
  String get aiDownloadTv => 'Поручить сервису и смотреть на телевизоре';

  @override
  String aiDownloadRequest(String title) {
    return 'Скачать «$title»';
  }

  @override
  String aiDownloadRequestQuality(String title, String quality) {
    return 'Скачать «$title» в $quality';
  }

  @override
  String get aiDownloadHandedOver => 'Передано сервису загрузки.';

  @override
  String get aiDownloadQueued => 'В очереди сервиса загрузки';

  @override
  String get aiDownloadRunning => 'Сервис скачивает';

  @override
  String aiDownloadRunningPercent(String percent) {
    return 'Сервис скачивает: $percent';
  }

  @override
  String get aiDownloadFinishing => 'Почти готово, файл собирается';

  @override
  String aiDownloadSince(String time) {
    return 'Начато: $time';
  }

  @override
  String get aiDownloadKeepsGoing =>
      'Загрузка идёт на стороне сервиса и продолжится, даже если закрыть приложение.';

  @override
  String get aiDownloadCancel => 'Отменить загрузку';

  @override
  String get aiDownloadCannotCancel =>
      'Остановить загрузку можно в самом сервисе.';

  @override
  String get aiDownloadUnreachable =>
      'Сервис загрузки не отвечает. Приложение скоро попробует снова.';

  @override
  String get aiDownloadSearching => 'Скачано, ищем файл';

  @override
  String get aiDownloadReady => 'Можно смотреть';

  @override
  String get aiDownloadMissing => 'Скачано, но пока нельзя посмотреть здесь';

  @override
  String get aiDownloadMissingHelp =>
      'Файл хранится у сервиса загрузки, а в подключённых источниках его нет. Добавьте его папку как источник, чтобы смотреть здесь.';

  @override
  String get aiDownloadMissingTvHelp =>
      'Файл хранится у сервиса загрузки, а в подключённых источниках его нет. Добавьте его папку как источник в OpenPlayX на телефоне или компьютере.';

  @override
  String get aiDownloadAddSource => 'Добавить источник';

  @override
  String get aiDownloadSearchAgain => 'Искать снова';

  @override
  String get aiDownloadFailed => 'Не удалось скачать';

  @override
  String aiDownloadFailedHelp(String platform) {
    return 'Сервис не смог получить видео с $platform. Попробуйте позже.';
  }

  @override
  String get aiDownloadNoSpace => 'В сервисе загрузки не хватает места';

  @override
  String get aiDownloadNoSpaceHelp =>
      'Выберите качество пониже или освободите там место.';

  @override
  String aiDownloadUseQuality(String quality, String size) {
    return 'Взять $quality · около $size';
  }

  @override
  String get aiDownloadOtherQuality => 'Другое качество';

  @override
  String get aiDownloadCancelled => 'Отменено';

  @override
  String get aiDownloadCancelledHelp => 'Сервис загрузки остановил эту задачу.';

  @override
  String get aiDownloadInterrupted => 'Прервано';

  @override
  String get aiDownloadInterruptedHelp =>
      'Сервис загрузки перезапустился или удалил эту задачу. Начните загрузку заново.';

  @override
  String get aiDownloadAgain => 'Скачать заново';

  @override
  String get aiDownloadLive =>
      'Сервис загрузки не скачивает прямые трансляции.';

  @override
  String get aiDownloadPlaylist => 'Это плейлист. Выберите одно видео из него.';

  @override
  String get aiDownloadTooLong =>
      'Видео длиннее, чем разрешает сервис загрузки.';

  @override
  String get aiDownloadTooLarge =>
      'Файл больше, чем разрешает сервис загрузки.';

  @override
  String get aiDownloadUnsupported =>
      'Сервис загрузки не поддерживает это видео.';

  @override
  String get aiDownloadBusy =>
      'Сервис загрузки занят. Попробуйте, когда завершится одна из загрузок.';

  @override
  String get aiDownloadServiceGone =>
      'Этот сервис загрузки больше не подключён.';

  @override
  String get aiDownloadNoService => 'Нет доступного сервиса загрузки';

  @override
  String get aiDownloadNoServiceHelp =>
      'Подключите его, чтобы скачивать видео удалённо.';

  @override
  String get aiDownloadNoServiceTvHelp =>
      'Подключите его в OpenPlayX на телефоне или компьютере, чтобы скачивать видео и смотреть на телевизоре.';

  @override
  String get aiDownloadConnect => 'Подключить';

  @override
  String get aiDownloadNeedsAuth => 'Сервису загрузки нужна авторизация';

  @override
  String get aiDownloadNeedsAuthHelp => 'Авторизуйте его и скачайте ещё раз.';

  @override
  String get aiDownloadAuthorize => 'Авторизовать';

  @override
  String get aiDownloadServiceOffline => 'Сервис загрузки недоступен';

  @override
  String get aiDownloadServiceOfflineHelp =>
      'Возможно, он выключен или это устройство не в его сети.';

  @override
  String get aiDownloadTasks => 'Удалённые загрузки';

  @override
  String get aiDownloadTasksEmpty => 'Удалённых загрузок пока нет';

  @override
  String get aiDownloadTasksActive => 'Выполняются';

  @override
  String get aiDownloadTasksEnded => 'Завершённые';

  @override
  String get aiResultPages => 'Источники информации';

  @override
  String get aiResultFiles => 'Файлы в ваших источниках';

  @override
  String get aiResultVideos => 'Видео в интернете';

  @override
  String aiSourceNoAnswer(String source) {
    return '«$source» не отвечает. Некоторых результатов может не хватать.';
  }

  @override
  String get aiRetrySource => 'Повторить для этого источника';

  @override
  String get aiWebQuotaReached =>
      'Лимит веб-поиска на сегодня исчерпан. Завтра можно будет искать снова.';

  @override
  String get aiTryAnother => 'Попробуйте спросить иначе:';

  @override
  String get aiSuggestWeb =>
      'Найди в интернете несколько короткометражек с открытым кодом';

  @override
  String aiVersionProgress(int position, int duration) {
    return 'Просмотрено $position из $duration мин';
  }

  @override
  String aiToolCallsSummary(int count) {
    return 'Вызовы инструментов · $count';
  }

  @override
  String get aiReasoningDetails => 'Ход рассуждений';

  @override
  String get deviceEnrollmentTitle => 'Настроить это устройство';

  @override
  String deviceEnrollmentCount(int used, int limit) {
    return 'Устройства: $used/$limit';
  }

  @override
  String get deviceEnrollmentFull =>
      'Достигнут лимит устройств. Выберите устройство, на котором нужно выйти, чтобы заменить его этим.';

  @override
  String get deviceEnrollmentAvailable =>
      'Вы можете продолжить на этом устройстве или выбрать старое устройство для замены.';

  @override
  String get deviceEnrollmentReplace =>
      'Заменить выбранное устройство и продолжить';

  @override
  String get deviceEnrollmentContinue => 'Продолжить на этом устройстве';

  @override
  String get deviceEnrollmentConfirm =>
      'На выбранном устройстве будет выполнен выход, и оно потеряет доступ. Его история просмотров сохранится, а это устройство займет его место в группе просмотра.';

  @override
  String get deviceEnrollmentAuthRequired =>
      'Чтобы управлять устройствами, войдите снова в аккаунт администратора пространства.';

  @override
  String get deviceEnrollmentRefresh => 'Обновить список устройств';

  @override
  String get spaceAutomaticSync => 'Автоматическая синхронизация включена';

  @override
  String get spaceAutomaticSyncHint =>
      'Изменения синхронизируются автоматически в фоновом режиме.';

  @override
  String get spaceSyncWaiting => 'Ожидание синхронизации';

  @override
  String get spaceSyncWorking => 'Синхронизация';

  @override
  String get pairingDeviceHeading => 'Добавить устройство для просмотра';

  @override
  String get pairingDevicePrepare =>
      'На новом устройстве выберите «Присоединиться к существующему пространству» и оставьте QR-код на экране.';

  @override
  String get pairingDeviceReview =>
      'Проверьте имя устройства и выберите для него группу просмотра. Оно присоединится только после вашего подтверждения.';

  @override
  String get pairingConnectorHeading => 'Подключите свои медиасервисы';

  @override
  String get pairingConnectorPrepare =>
      'На странице управления Connector откройте «Настройки» → «Привязка пространства» → «Создать код сопряжения». Не закрывайте код.';

  @override
  String get pairingConnectorReview =>
      'Перед подтверждением проверьте имя Connector. После этого опубликованные им медиасервисы станут доступны в этом пространстве.';

  @override
  String get pairingPrepare => 'Подготовьте другое устройство';

  @override
  String get pairingConfirm => 'Проверьте перед подтверждением';

  @override
  String get pairingManual => 'Ввести код сопряжения';

  @override
  String get pairingCodeHint =>
      'Введите 10-значный код, показанный на другом устройстве, или вставьте его ссылку сопряжения. Срок действия кода указан на том устройстве; если он истек, создайте там новый код.';

  @override
  String get pairingReview => 'Далее: проверка данных';

  @override
  String get pairingScanHint =>
      'Отсканируйте QR-код, показанный на другом устройстве. Перед добавлением вы сможете проверить данные.';

  @override
  String get billingPrivacyPolicy => 'Политика конфиденциальности';

  @override
  String get billingTermsOfUse => 'Условия использования';

  @override
  String get accountDeleteTitle => 'Удалить аккаунт';

  @override
  String get accountDeleteDescription =>
      'Аккаунт будет удален навсегда, а на всех устройствах выполнен выход.';

  @override
  String get accountDeleteConfirmBody =>
      'Ваш аккаунт OpenPlayX будет удален навсегда, и на всех устройствах будет выполнен выход. Активную подписку нужно отменить отдельно в App Store, Google Play или на сайте, где вы ее оформили.';

  @override
  String get accountDeleteConfirmAction => 'Удалить навсегда';

  @override
  String get accountDeleteSignInAgain =>
      'Чтобы защитить аккаунт, войдите в него ещё раз. Он будет удалён сразу после входа.';

  @override
  String get spacePasswordTitle => 'Пароль пространства';

  @override
  String get spacePasswordSetup => 'Задать пароль пространства';

  @override
  String get spacePasswordUnlock => 'Разблокировать пространство';

  @override
  String get spacePasswordChange => 'Изменить пароль пространства';

  @override
  String get spacePasswordHint =>
      'Необязательно. Не менее 12 символов. С этим паролем на новых устройствах можно разблокировать сохраненные учетные данные поддерживаемых сервисов. Пароль пространства не отправляется на сервер.';

  @override
  String get spacePasswordUnlockHint =>
      'Введите пароль пространства один раз, чтобы разблокировать сохраненные пароли сервисов на этом устройстве.';

  @override
  String get spacePasswordConfirm => 'Подтвердите пароль пространства';

  @override
  String get spacePasswordPrevious => 'Текущий пароль пространства';

  @override
  String get spacePasswordInvalid =>
      'Неверный пароль, или зашифрованная резервная копия изменилась. Повторите попытку.';

  @override
  String get spacePasswordLength =>
      'Не менее 12 символов и не более 1024 байт (UTF-8).';

  @override
  String get spacePasswordMismatch => 'Пароли не совпадают.';

  @override
  String get spacePasswordForgot => 'Забыли пароль пространства?';

  @override
  String get spacePasswordReset => 'Сбросить пароль пространства';

  @override
  String get spacePasswordResetWarning =>
      'При сбросе ключ шифрования заменяется. Сохраненные зашифрованные учетные данные сервисов придется ввести заново; медиатека и история просмотров сохранятся. Сначала нужно снова войти в привязанный аккаунт электронной почты.';

  @override
  String get spacePasswordLegacyMissing =>
      'На этом устройстве нет текущего ключа шифрования. Получите доступ с уже подключенного устройства или сбросьте пароль через привязанный аккаунт электронной почты и заново введите учетные данные сервисов.';

  @override
  String get spacePasswordFailed =>
      'Проверьте подключение и повторите попытку. Если пароль изменили на другом устройстве, откройте эту страницу заново.';

  @override
  String get spacePasswordRemember =>
      'Запомните этот пароль: отдельного ключа восстановления нет. Если ни одно устройство не может разблокировать пространство, пароль можно сбросить через привязанный аккаунт электронной почты, но сохраненные учетные данные сервисов придется ввести заново.';

  @override
  String get spacePasswordSpaceId => 'ID пространства';

  @override
  String get spacePasswordRecoverHint =>
      'Если вы привязали электронную почту, войдите с ее помощью. Иначе введите ID пространства и пароль пространства. ID указан в настройках пространства.';

  @override
  String get spacePasswordLegacyRecovery =>
      'Ключ восстановления старого образца';

  @override
  String get spacePasswordSkip => 'Не сейчас';

  @override
  String get spacePasswordSkipHint =>
      'На новых устройствах придется вводить пароль или токен для каждого сервиса. Это устройство может их запомнить.';

  @override
  String get extLocalToken => 'Токен на этом устройстве';

  @override
  String get extLocalTokenHint =>
      'Токен хранится только на этом устройстве. Сервисом можно пользоваться без пароля пространства.';

  @override
  String get spacePasswordAnonymousSkipHint =>
      'Если не привязать электронную почту и не задать пароль пространства, после потери всех подключенных устройств восстановить пространство будет невозможно. Привязать почту можно позже в настройках пространства.';

  @override
  String get sourceAuthentication => 'Аутентификация';

  @override
  String get sourceAccountAndPassword => 'Имя пользователя и пароль';

  @override
  String sourceReuseSignInTitle(String host) {
    return 'Использовать сохранённый вход для $host?';
  }

  @override
  String get sourceReuseSignInHelp =>
      'Адрес ведёт на другой узел, или изменился способ подключения. Если это по-прежнему ваш сервер, можно оставить текущий вход. Если не уверены, введите пароль ещё раз.';

  @override
  String get sourceReuseSignInUse => 'Оставить вход';

  @override
  String get sourceReuseSignInAgain => 'Ввести пароль';

  @override
  String get errPasswordForNewAddress =>
      'Для этого адреса нет подходящего сохранённого входа. Введите пароль и подключитесь.';

  @override
  String get sourceGuestAccess => 'Гостевой доступ';

  @override
  String get sourceAddressDnsFailed =>
      'Не удалось разрешить имя хоста. Проверьте написание или укажите IP-адрес сервера.';

  @override
  String get sourceAddressProtocolMismatch =>
      'Адрес не ответил так, как ожидается для выбранного типа источника. Проверьте адрес и порт.';

  @override
  String get sourceSftpFingerprint =>
      'Отпечаток ключа хоста SSH (необязательно)';

  @override
  String get sourceSftpFingerprintInvalid =>
      'Введите отпечаток SHA256 ключа хоста в формате OpenSSH.';

  @override
  String get sourceSftpFingerprintMismatch =>
      'Ключ хоста SSH не совпадает с заданным отпечатком. Проверьте подлинность сервера.';

  @override
  String get flowNext => 'Продолжить';

  @override
  String get flowDetails => 'Подробнее';

  @override
  String get flowEmailTitle => 'Ваша электронная почта';

  @override
  String get flowEmailHint => 'Мы отправим на нее код подтверждения.';

  @override
  String get flowCodeTitle => 'Проверьте почту';

  @override
  String get flowAccountTitle => 'Придумайте пароль для входа';

  @override
  String get flowAccountHint => 'Не менее 12 символов, для входа в аккаунт.';

  @override
  String get flowSyncTitle => 'Синхронизировать пароли сервисов?';

  @override
  String get flowSyncHint =>
      'Нужен, чтобы восстановить пространство и разблокировать сохраненные учетные данные сервисов на новых устройствах. Это не пароль для входа по электронной почте.';

  @override
  String get flowEnableSync => 'Включить синхронизацию паролей';

  @override
  String get flowNewTitle => 'Придумайте пароль пространства';

  @override
  String get flowNewHint =>
      'Не менее 12 символов. Нужен для восстановления пространства на новых устройствах и отличается от пароля для входа по электронной почте.';

  @override
  String get flowConfirmTitle => 'Введите его еще раз';

  @override
  String get flowConfirmHint => 'Введите новый пароль пространства еще раз.';

  @override
  String get flowUnlockTitle => 'Разблокировать сохраненные пароли сервисов';

  @override
  String get flowUnlockHint =>
      'На этом устройстве разблокировка нужна только один раз.';

  @override
  String get flowCurrentTitle => 'Введите текущий пароль пространства';

  @override
  String get flowCurrentHint =>
      'После проверки вы сможете задать новый пароль.';

  @override
  String get flowResetTitle => 'Начать синхронизацию паролей заново?';

  @override
  String get flowResetHint =>
      'Пароли сервисов придется ввести заново. Медиатека и история просмотров сохранятся.';

  @override
  String get flowResetContinue => 'Продолжить и подтвердить аккаунт';

  @override
  String get flowResetVerify => 'Подтвердите аккаунт электронной почты';

  @override
  String get flowResetVerifyHint => 'Введите пароль для входа в аккаунт.';

  @override
  String get flowSpaceIdTitle => 'Введите ID пространства';

  @override
  String get flowSpaceIdHint =>
      'Он указан в настройках пространства на исходном устройстве.';

  @override
  String get flowPasswordSaved => 'Синхронизация паролей включена';

  @override
  String get flowPasswordChanged => 'Пароль пространства изменен';

  @override
  String get flowPasswordReset => 'Пароль пространства сброшен';

  @override
  String get flowPasswordUnlocked => 'Это устройство разблокировано';

  @override
  String get flowAnonymousWarning =>
      'Если не задавать пароль, сохраните хотя бы одно подключенное устройство. Без электронной почты и пароля после потери всех устройств восстановить пространство не получится.';

  @override
  String get flowNotNow => 'Не сейчас';

  @override
  String flowStep(int current, int total) {
    return 'Шаг $current из $total';
  }

  @override
  String get flowSyncOff => 'Синхронизация паролей отключена';

  @override
  String get flowSyncOn => 'Синхронизация паролей включена';

  @override
  String get flowDeviceLocked => 'Не разблокировано на этом устройстве';

  @override
  String get spaceHomeIdentity => 'Мое пространство';

  @override
  String get spaceHomeDaily => 'На ваших устройствах';

  @override
  String get spaceHomeManage => 'Управление пространством';

  @override
  String get spaceHomeDevicesHint => 'Просмотр устройств в этом пространстве';

  @override
  String get spaceHomeMediaHint =>
      'Выбор медиаисточников для общего доступа и просмотр общих медиафайлов';

  @override
  String get spaceHomeRemoteHint =>
      'Управление домашними Connector, общими сервисами и расходом Relay';

  @override
  String get spaceHomeAccountHint => 'Управление электронной почтой и входом';

  @override
  String get spaceRemotePurpose => 'Доступ к домашним сервисам вне дома';

  @override
  String get spaceRemoteHint =>
      'Привяжите домашний Connector, а затем пользуйтесь сервисами, которые он публикует.';

  @override
  String get spaceConnectorMeaning =>
      'Connector подключается к домашним сервисам';

  @override
  String get spaceConnectorMeaningHint =>
      'Подключает к этому пространству домашние сервисы, например NAS.';

  @override
  String get spaceRelayMeaning => 'Relay обеспечивает канал удаленного доступа';

  @override
  String get spaceRelayMeaningHint =>
      'Пересылает подключения между приложением и Connector; узел выбирается автоматически.';

  @override
  String get spaceRemoteEmpty => 'Домашнее устройство еще не подключено';

  @override
  String get spaceRemoteEmptyHint =>
      'Выполните шаги ниже, чтобы установить и привязать Connector на домашнем компьютере или NAS.';

  @override
  String get spaceDiagramPhone => 'Ваш телефон';

  @override
  String get spaceDiagramForward => 'Удаленная передача';

  @override
  String get spaceDiagramHome => 'Дома';

  @override
  String get spaceDiagramConnect => 'Подключает сервисы';

  @override
  String get spaceDiagramServices => 'Домашние сервисы';

  @override
  String get spaceDiagramAutomatic => 'Узел Relay выбирается автоматически';

  @override
  String get spaceDiagramAccessible =>
      'Удаленный доступ: приложение на телефоне подключается через Relay к вашему домашнему Connector и получает доступ к файлам или сервисам загрузки. Узел Relay выбирается автоматически.';

  @override
  String get spaceDiagramExamples => 'Файлы / Медиа / Загрузки';

  @override
  String get spaceConnectorDownload => 'Скачать и установить Connector';

  @override
  String get spaceConnectorDownloadStep => '1. Скачайте и установите Connector';

  @override
  String get spaceConnectorBindStep => '2. Привяжите его к этому пространству';

  @override
  String get spaceConnectorDownloadFailed =>
      'Не удалось открыть страницу загрузки. Попробуйте еще раз.';

  @override
  String get spaceConnectorAdd => 'Добавить Connector';

  @override
  String get spaceAddDeviceHint =>
      'Отсканируйте QR-код, отображаемый на новом устройстве.';

  @override
  String get spaceReviewDevice => 'Проверка устройства';

  @override
  String get spaceDeviceGroupQuestion =>
      'Какую группу просмотра использовать на этом устройстве?';

  @override
  String get spaceDeviceNewGroup => 'Создать группу просмотра';

  @override
  String get spaceDeviceConfirm => 'Подтвердить и добавить устройство';

  @override
  String get spaceDeviceApproved =>
      'Устройство одобрено. Оно присоединится автоматически.';

  @override
  String get syncSpaceJoining =>
      'Одобрение получено. Настройка этого устройства…';

  @override
  String get spacePairingUnavailable =>
      'Запрос больше недоступен. Получите новый код на подключаемом устройстве.';

  @override
  String get spacePairingKeyMismatch =>
      'QR-код и запрос не совпадают. Получите новый код на подключаемом устройстве.';

  @override
  String get spaceRemoteStatusUnavailable =>
      'Не удалось загрузить статус Connector';

  @override
  String get spaceRemoteNoPublishedServices => 'Нет активных сервисов';

  @override
  String get spaceRemoteServicesPublished => 'Домашние сервисы опубликованы';

  @override
  String get spaceRemotePublishedHint =>
      'Чтобы проверить удаленный доступ, откройте опубликованный сервис из другой сети.';

  @override
  String get spaceRemoteSetupTitle => 'Настройка Connector';

  @override
  String get spaceRemoteInstallStepHint =>
      'Установите и запустите Connector на домашнем устройстве, которое всегда включено.';

  @override
  String get spaceRemoteBindStepHint =>
      'Отсканируйте QR-код или введите код сопряжения, показанный в Connector.';

  @override
  String get spaceRemotePublishStep => '3. Опубликуйте сервис';

  @override
  String get spaceRemotePublishStepHint =>
      'На странице управления Connector добавьте и включите сервисы, к которым хотите открыть доступ. Затем обновите эту страницу.';

  @override
  String get spaceRemoteHowItWorks => 'Как работает удаленный доступ';

  @override
  String get spaceRemoteMediaAccess => 'Доступ к медиафайлам';

  @override
  String get spaceRemoteMediaAccessHint =>
      'Воспроизводите видео из медиатеки как обычно. OpenPlayX использует прямое подключение, если оно доступно, а при необходимости обращается к опубликованным источникам через Relay.';

  @override
  String get spaceRemoteServiceAccess => 'Доступ к API / MCP';

  @override
  String get spaceRemoteServiceAccessHint =>
      'Откройте опубликованный сервис MCP в «Настройки» → «Плагины» → «Расширения MCP», чтобы проверить его подключение.';

  @override
  String get spaceRemoteOtherServices => 'Другие опубликованные сервисы';

  @override
  String get spaceRemoteConnectorStatus => 'Статус Connector';

  @override
  String get spaceRemoteNoRelayReport => 'Данных о подключении Relay пока нет.';

  @override
  String spaceRemoteLastRelayReport(String time) {
    return 'Последние данные от Relay: $time';
  }

  @override
  String get diagTitle => 'Диагностика';

  @override
  String get diagHealth => 'Состояние системы';

  @override
  String get diagChecking => 'Проверка…';

  @override
  String diagIssues(int count) {
    return 'Требуют внимания: $count';
  }

  @override
  String get diagNoIssues => 'В проверенных пунктах проблем нет';

  @override
  String get diagNoVerifiedIssues => 'Проверенных результатов пока нет';

  @override
  String diagLastChecked(String time) {
    return 'Проверено: $time';
  }

  @override
  String diagLastSync(String time) {
    return 'Последняя попытка синхронизации: $time';
  }

  @override
  String get diagPlaybackIssue => 'Воспроизведение и доступ';

  @override
  String get diagSources => 'Медиаисточники';

  @override
  String get diagSync => 'Синхронизация пространства';

  @override
  String get diagPlayerStorage => 'Плеер и хранилище';

  @override
  String get diagExternal => 'ИИ и внешние сервисы';

  @override
  String get diagHealthy => 'Норма';

  @override
  String get diagAttention => 'Требует внимания';

  @override
  String get diagUnavailable => 'Недоступно';

  @override
  String get diagUnconfigured => 'Не настроено';

  @override
  String get diagUnknown => 'Неизвестно';

  @override
  String get diagRecorded => 'По последним данным, доступным этому устройству.';

  @override
  String get diagUnchecked => 'Текущий статус не проверен.';

  @override
  String get diagTimeout =>
      'Время проверки истекло. Попробуйте еще раз или проверьте настройки подключения.';

  @override
  String get diagCheckFailed => 'Не удалось определить причину.';

  @override
  String get diagAccessDenied =>
      'Доступ запрещен. Проверьте разрешения источника или войдите снова.';

  @override
  String get diagFileMissing => 'Запрошенный медиафайл не найден.';

  @override
  String get diagNoRoute => 'Запрошенный маршрут подключения недоступен.';

  @override
  String get diagSyncPending =>
      'На этом устройстве есть изменения, ожидающие синхронизации.';

  @override
  String get diagSyncFailed => 'При последней синхронизации возникла проблема.';

  @override
  String get diagSpaceKey =>
      'Разблокируйте пространство на этом устройстве, чтобы синхронизировать защищенные данные.';

  @override
  String get diagProfile =>
      'Не удалось загрузить профиль Relay, или срок его действия истек.';

  @override
  String get diagRelayConfigured =>
      'Маршрут Relay настроен. Текущая доступность не проверена.';

  @override
  String get diagPaymentIssue => 'Возникла проблема с оплатой подписки.';

  @override
  String get diagLowDisk => 'Недостаточно свободного места на устройстве.';

  @override
  String get diagUnknownDisk =>
      'Воспроизведение поддерживается. Не удается определить объем свободного места на этом устройстве.';

  @override
  String get diagUnsupportedPlayer =>
      'На этом устройстве нет поддерживаемого движка воспроизведения.';

  @override
  String get diagFolderReachable =>
      'Папка источника успешно прочитана с текущими правами доступа.';

  @override
  String diagConfiguredCount(int count) {
    return 'Настроено: $count';
  }

  @override
  String diagPending(int count) {
    return 'Ожидают синхронизации: $count';
  }

  @override
  String diagDisk(String amount) {
    return 'Доступно на этом устройстве: $amount ГБ';
  }

  @override
  String diagQuota(String amount) {
    return 'Остаток лимита Relay: $amount ГБ';
  }

  @override
  String get diagSourceHint =>
      'Проверка папок доступна для поддерживаемых прямых источников. Для удаленных и облачных источников показан последний записанный статус.';

  @override
  String get diagCheckFolder => 'Проверить';

  @override
  String get diagRetrySync => 'Повторить синхронизацию';

  @override
  String get diagOpenSettings => 'Открыть связанные настройки';

  @override
  String get diagTechnical => 'Технические сведения';

  @override
  String get diagReport => 'Отчет и обратная связь';

  @override
  String get diagReportHint =>
      'Просмотр, копирование или прикрепление отчета диагностики.';

  @override
  String get diagReportPreview => 'Просмотреть отчет';

  @override
  String get diagPrivacy =>
      'Отчет содержит результаты проверок и время. В нем нет названий источников, путей, адресов, учетных данных и содержимого медиафайлов.';

  @override
  String get diagEnvironment => 'Включить версии приложения и ОС';

  @override
  String get diagSaveReport => 'Сохранить отчет JSON';

  @override
  String get diagExportFailed =>
      'Не удалось экспортировать отчет. Попробуйте еще раз.';

  @override
  String get diagFeedbackPrivacy =>
      'OpenPlayX отправит ваше сообщение и выбранный отчет, когда вы нажмете «Отправить». Не указывайте в сообщении личные данные.';

  @override
  String get diagReproSteps =>
      'Шаги для воспроизведения проблемы (необязательно)';

  @override
  String get diagAttach => 'Прикрепить отчет диагностики';

  @override
  String diagLastObserved(String time) {
    return 'Последние данные от Relay: $time';
  }

  @override
  String get diagConnectorReported =>
      'Connector сообщил об узле Relay. Текущая доступность не проверена.';

  @override
  String get diagRecheckMedia => 'Проверить этот медиафайл снова';

  @override
  String get diagRetryPlayback => 'Вернуться и повторить воспроизведение';

  @override
  String get diagMediaAccess => 'Доступ к файлам';

  @override
  String get diagDirectPath => 'Прямой путь';

  @override
  String get diagRelayPath => 'Путь Relay';

  @override
  String get diagDecoder => 'Декодирование';

  @override
  String get diagFileReachable =>
      'Файл есть в списке источника, или устройство открыло локальный файл.';

  @override
  String get diagDirectReachable =>
      'Прямая конечная точка ответила, ее данные совпадают с данными сопряжения.';

  @override
  String get diagDirectUnavailable =>
      'Не удалось проверить прямую конечную точку с этого устройства.';

  @override
  String get diagRelayEntryReachable =>
      'Точка входа Relay прошла проверку TLS. Доступ к медиафайлам еще нужно проверить.';

  @override
  String get diagRelayEntryUnavailable =>
      'Не удалось подключиться к точке входа Relay или проверить ее.';

  @override
  String get diagConnectorRecent =>
      'Connector недавно сообщал о своем узле Relay.';

  @override
  String get diagConnectorStale =>
      'Connector давно не сообщал о своем узле Relay. Если есть проблемы с воспроизведением, проверьте сервер.';

  @override
  String get diagSyncConflict =>
      'Изменение конфигурации конфликтует с другим изменением. Проверьте его в разделе синхронизации пространства.';

  @override
  String get diagCodecUnverified =>
      'Совместимость кодеков можно проверить, только открыв медиафайл в плеере.';

  @override
  String get diagCompatibilityTried =>
      'Плеер уже попробовал второй движок декодирования.';

  @override
  String get diagProtectedMedia =>
      'Для этого медиафайла нужен аудиодиск, или в нем используется неподдерживаемая защита от копирования.';

  @override
  String get diagExternalVerified =>
      'Каталог моделей или список инструментов подтвердил настроенную возможность.';

  @override
  String get diagExternalIncompatible =>
      'Сервис ответил, но его каталог моделей или список инструментов не соответствует конфигурации.';

  @override
  String get diagNetworkUnavailable =>
      'Источник недоступен через текущее подключение.';

  @override
  String get diagCodecs => 'Обнаруженные кодеки';

  @override
  String get diagCodecIdentified =>
      'Кодеки определены по метаданным файла. Возможность декодирования еще должен проверить плеер.';

  @override
  String get remotePlatformForgotPassword => 'Забыли пароль?';

  @override
  String get remotePlatformForgotPasswordHelp =>
      'Сброс пароля в приложении пока недоступен. Если вы привязали Google или Apple, войдите через этот сервис. Чтобы восстановить пространство, можно также присоединиться с помощью другого устройства либо использовать пароль пространства или ключ восстановления.';

  @override
  String get remotePlatformEmailAlreadyRegistered =>
      'Этот адрес уже зарегистрирован. Можно сразу перейти ко входу.';

  @override
  String get remotePlatformSwitchToLogin => 'Перейти ко входу';

  @override
  String get syncFailureUnavailable =>
      'Сервис синхронизации сейчас недоступен. Проверьте сеть и повторите попытку. Кэшированные данные сохранены на этом устройстве.';

  @override
  String get syncFailureNetwork =>
      'Во время синхронизации пропало подключение к сети. Проверьте сеть и повторите попытку.';

  @override
  String get syncFailureStorageFull =>
      'Хранилище этого пространства заполнено, поэтому новые изменения пока не синхронизируются. Они сохранены на этом устройстве и синхронизируются автоматически, когда появится место.';

  @override
  String get syncFailureAuth =>
      'Сеанс синхронизации истек или требует проверки. Войдите снова или повторно подтвердите это устройство.';

  @override
  String get syncContinueLocal =>
      'Продолжить с локальными и кэшированными медиафайлами';

  @override
  String get spaceNotJoinedStatus => 'Не в пространстве';

  @override
  String get pairingApproveAdminRequired =>
      'Добавлять устройства может только администратор пространства. Одобрите запрос на устройстве администратора или обратитесь к администратору пространства.';

  @override
  String get pairingScanUnsupportedTv =>
      'Сканирование QR-кодов на телевизорах недоступно. Введите код сопряжения вручную ниже.';

  @override
  String get pairingScanUnsupportedPlatform =>
      'Сканирование QR-кодов на этой платформе не поддерживается. Введите код сопряжения вручную ниже.';

  @override
  String get pairingScanErrorPermission =>
      'Доступ к камере запрещен. Разрешите его в настройках системы, воспользуйтесь кнопкой «Сканировать QR-код из фото» ниже или вернитесь и введите код сопряжения вручную.';

  @override
  String get pairingScanErrorUnsupported =>
      'На этом устройстве или симуляторе нет доступной камеры. Воспользуйтесь кнопкой «Сканировать QR-код из фото» ниже или вернитесь и введите код сопряжения вручную.';

  @override
  String get pairingScanBackToManual => 'Вернуться к вводу кода вручную';

  @override
  String get syncCoverageSummaryAutoTitle => 'Синхронизируется автоматически';

  @override
  String get syncCoverageSummaryAutoBody =>
      'Сетевые папки и медиасерверы (Jellyfin, Emby, Plex): настройки подключения, зашифрованные учетные данные, каталог медиатеки и история просмотров в пределах одной группы просмотра.';

  @override
  String get syncCoverageSummaryReloginTitle =>
      'Нужен вход на каждом устройстве';

  @override
  String get syncCoverageSummaryReloginBody =>
      'Для облачных дисков синхронизируются настройки аккаунта и папок, но авторизация остается отдельной на каждом устройстве.';

  @override
  String get syncCoverageSummaryLocalTitle =>
      'Остается только на этом устройстве';

  @override
  String get syncCoverageSummaryLocalBody =>
      'Локальные папки и файлы этого устройства никогда не отправляются и не синхронизируются.';

  @override
  String get syncCoverageDetailsTitle =>
      'Полная таблица синхронизации и подробности';

  @override
  String get syncSpaceRolesPending => 'Ожидается подтверждение синхронизации';

  @override
  String get spaceRemotePlainIntro =>
      'Смотрите домашнюю медиатеку вне дома. Выполните шаги ниже, чтобы подключить домашний сервер.';

  @override
  String get spaceRemoteStepDone => 'Готово';

  @override
  String get spaceRemoteStepPending => 'Не выполнено';

  @override
  String get spaceRemoteBindDoneHint =>
      'Привязан к этому пространству. При необходимости можно привязать еще один Connector.';

  @override
  String get removeSource => 'Удалить источник';

  @override
  String removeSourceTitle(String name) {
    return 'Удалить источник «$name»?';
  }

  @override
  String get removeSourceWillClearTitle => 'Будет удалено из OpenPlayX';

  @override
  String get removeSourceWillKeepTitle => 'Ваши файлы в безопасности';

  @override
  String removeSourceClearConnectionItems(int fileSources) {
    String _temp0 = intl.Intl.pluralLogic(
      fileSources,
      locale: localeName,
      other:
          'Сохраненное подключение, данные для входа и записи медиатеки для $fileSources папки.',
      many:
          'Сохраненное подключение, данные для входа и записи медиатеки для $fileSources папок.',
      few:
          'Сохраненное подключение, данные для входа и записи медиатеки для $fileSources папок.',
      one:
          'Сохраненное подключение, данные для входа и записи медиатеки для $fileSources папки.',
      zero: 'Сохраненное подключение и данные для входа.',
    );
    return '$_temp0';
  }

  @override
  String removeSourceActiveWorkNote(int playing, int running) {
    return 'Текущее воспроизведение ($playing) и задачи ($running) завершатся как обычно.';
  }

  @override
  String removeSourceClearFileSourceItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Записи медиатеки и прогресс просмотра для $count элемента.',
      many: 'Записи медиатеки и прогресс просмотра для $count элементов.',
      few: 'Записи медиатеки и прогресс просмотра для $count элементов.',
      one: 'Записи медиатеки и прогресс просмотра для $count элемента.',
      zero: 'Записи медиатеки для этой папки.',
    );
    return '$_temp0';
  }

  @override
  String get removeSourceKeepFilesDetail =>
      'Исходные медиафайлы не будут затронуты.';

  @override
  String get sourceCommonSection => 'Популярные источники';

  @override
  String get scopeOverlapTitle => 'Папки пересекаются';

  @override
  String scopeOverlapExact(String name, String path) {
    return 'Уже добавлено как «$name» ($path).';
  }

  @override
  String scopeOverlapCoveredBy(String name, String path) {
    return 'Уже входит в родительскую папку «$name» ($path).';
  }

  @override
  String scopeOverlapCovers(String name, String path) {
    return 'Содержит уже добавленную подпапку «$name» ($path).';
  }

  @override
  String scopeOverlapMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пересекающейся папки',
      many: '$count пересекающихся папок',
      few: '$count пересекающиеся папки',
      one: '$count пересекающаяся папка',
    );
    return 'И еще $_temp0';
  }

  @override
  String get scopeOverlapReuse => 'Использовать имеющуюся';

  @override
  String get scopeOverlapAdjust => 'Изменить выбор';

  @override
  String get scopeOverlapContinue => 'Все равно импортировать';

  @override
  String get scanProgressTitle => 'Сканирование папки';

  @override
  String get scanProgressDoneTitle => 'Сканирование завершено';

  @override
  String get scanProgressFailedTitle => 'Сканирование не удалось';

  @override
  String get scanProgressScanningHint =>
      'Видео появляются по мере обнаружения. Можно начать просмотр сейчас или продолжить сканирование в фоновом режиме.';

  @override
  String get scanProgressDoneEmptyHint =>
      'В этой папке пока не найдено поддерживаемых видеофайлов.';

  @override
  String get scanProgressStartBrowsing => 'Перейти к просмотру';

  @override
  String get scanProgressContinueInBackground => 'Продолжить в фоновом режиме';

  @override
  String get localChangeFolder => 'Выбрать другую папку';

  @override
  String get localSelectedFolderLabel => 'Выбранная папка';

  @override
  String get localFolderPickCancelled =>
      'Выбор папки отменен. Нажмите кнопку выше, чтобы выбрать папку.';

  @override
  String get localFolderPermissionDenied =>
      'Доступ к этой папке запрещен. Разрешите доступ к хранилищу в настройках системы и повторите попытку.';

  @override
  String get localFolderNoVideos =>
      'В этой папке не найдено поддерживаемых видеофайлов. Вы можете выбрать другую папку или добавить видео позже.';

  @override
  String get cloudSignInHelpOneDrive =>
      'Доступ только для чтения. Выберите корневую папку ниже. Чтобы полностью отключить OneDrive, также удалите это приложение в разрешениях аккаунта Microsoft.';

  @override
  String get cloudSignInHelpGoogleDrive =>
      'Доступ к Google Drive только для чтения. После входа выберите ниже корневую папку. Чтобы полностью отозвать доступ, также удалите это приложение в разрешениях аккаунта Google.';

  @override
  String get cloudSignInHelpDropbox =>
      'Доступ к Dropbox только для чтения. После входа выберите ниже корневую папку. Чтобы полностью отозвать доступ, удалите это приложение и в настройках подключённых приложений Dropbox.';

  @override
  String get cloudDisconnectHelpOneDrive =>
      'Удаляет этот источник, его записи в медиатеке и сохранённый на устройстве вход. Воспроизведение из него остановится, файлы в облаке останутся без изменений. Чтобы отозвать доступ на стороне платформы, также удалите это приложение в разрешениях аккаунта Microsoft.';

  @override
  String get cloudDisconnectHelpGoogleDrive =>
      'Удаляет этот источник, его записи в медиатеке и сохранённый на устройстве вход. Воспроизведение из него остановится, файлы в облаке останутся без изменений. Чтобы отозвать доступ на стороне платформы, также удалите это приложение в разрешениях аккаунта Google.';

  @override
  String get cloudDisconnectHelpDropbox =>
      'Удаляет этот источник, его записи в медиатеке и сохранённый на устройстве вход. Воспроизведение из него остановится, файлы в облаке останутся без изменений. Чтобы отозвать разрешение, удалите это приложение и в настройках подключённых приложений Dropbox.';

  @override
  String get cloudAuthStatusUnauthorized => 'Нет авторизации';

  @override
  String get cloudAuthStatusAuthorizing => 'Авторизация…';

  @override
  String get cloudAuthStatusAuthorized => 'Авторизовано';

  @override
  String get cloudAuthStatusExpired => 'Авторизация истекла или отозвана';

  @override
  String get cloudReauthorizeAction => 'Авторизовать снова';

  @override
  String cloudAuthorizedAccount(String account) {
    return 'Аккаунт: $account';
  }

  @override
  String get cloudFolderSelectPrompt =>
      'Авторизация завершена. Выберите папку ниже, чтобы ограничить доступ, или сохраните сразу, чтобы использовать все файлы.';

  @override
  String get cloudUseAllFiles => 'Использовать все файлы (корневая папка)';

  @override
  String get webdavPresetRequiredAccountHelp =>
      'Обязательно. Введите аккаунт для этого сервиса WebDAV.';

  @override
  String get webdavPresetRequiredPasswordHelp =>
      'Обязательно. Введите пароль приложения WebDAV.';

  @override
  String webdavPresetUrlExample(String url) {
    return 'Пример URL: $url';
  }

  @override
  String get webdavPresetCredentialsRequired =>
      'Введите имя пользователя и пароль WebDAV.';

  @override
  String get s3AccessModeLabel => 'Режим доступа';

  @override
  String get s3ModeCredentials => 'По учетным данным';

  @override
  String get s3ModePublic => 'Общедоступный';

  @override
  String get s3ModeCredentialsHelp =>
      'Для подписи запросов нужны Access Key ID и Secret Access Key.';

  @override
  String get s3ModePublicHelp =>
      'Для бакетов с открытым чтением. Ключи доступа не требуются и не отправляются.';

  @override
  String get s3AccessKeyHelp =>
      'Обязательно. Определяет ваш аккаунт S3 или пользователя IAM.';

  @override
  String get s3SecretKeyHelp =>
      'Закрытый ключ доступа, используемый для подписи запросов (обязательно).';

  @override
  String get s3AccessKeyRequired => 'Введите Access Key ID.';

  @override
  String get s3SecretKeyRequired => 'Введите Secret Access Key.';

  @override
  String get plexSignedInAccount => 'Аккаунт Plex, в который выполнен вход';

  @override
  String get plexConnectDisabledSignIn =>
      'Чтобы подключиться, сначала войдите в аккаунт Plex.';

  @override
  String get plexConnectDisabledSelectServer =>
      'Чтобы подключиться, выберите сервер Plex выше.';

  @override
  String get plUnmute => 'Включить звук';

  @override
  String get plErrorNetworkTitle => 'Не удалось подключиться к сети';

  @override
  String get plErrorNetworkHint =>
      'Проверьте подключение к сети или серверу и повторите попытку.';

  @override
  String get plErrorAuthTitle => 'Вход истек или доступ запрещен';

  @override
  String get plErrorAuthHint =>
      'Войдите в этот источник снова или проверьте права доступа к файлу.';

  @override
  String get plErrorNotFoundTitle => 'Файл не найден';

  @override
  String get plErrorNotFoundHint =>
      'Возможно, файл был перемещен, переименован или удален. Вернитесь, чтобы выбрать другой источник.';

  @override
  String get plErrorFormatTitle => 'Неподдерживаемый формат или кодек';

  @override
  String get plErrorFormatHint =>
      'Этот плеер не смог декодировать формат видео. Попробуйте другую версию или запустите диагностику.';

  @override
  String get plErrorFallbackHint =>
      'Можно повторить воспроизведение, вернуться к сведениям и сменить источник или запустить диагностику.';

  @override
  String get plErrorBackToDetail => 'Вернуться к сведениям';

  @override
  String get extVideoSearchEntry => 'Поиск видео во внешних источниках';

  @override
  String get extDownloadTasksTitle => 'Задачи загрузки видео';

  @override
  String get extDownloadTasksEmpty => 'Задач загрузки видео пока нет.';

  @override
  String get extCreateDownloadTask => 'Создать задачу загрузки';

  @override
  String get extTransferAwaitingPath =>
      'Передача завершена, ожидается доступный путь';

  @override
  String get extTransferPlayNow => 'Воспроизвести сейчас';

  @override
  String get extTransferAddToLibrary => 'Добавить в медиатеку';

  @override
  String get extTransferViewDetails => 'Подробности';

  @override
  String get extTransferTargetSource => 'Целевой источник';

  @override
  String get extTransferTargetFolder => 'Целевая папка';

  @override
  String extTransferLeftover(String path) {
    return 'На сервере остался незавершённый файл: $path';
  }

  @override
  String get aiStageConnecting => 'Подключение';

  @override
  String get aiStageDownloading => 'Скачивание';

  @override
  String get aiStageWriting => 'Запись';

  @override
  String get aiStageComplete => 'Завершено';

  @override
  String get assistantAdvancedSettingsHint =>
      'Модель чата и расшифровка речи настраиваются независимо.';

  @override
  String get advancedModeCloud => 'Сейчас: облачный сервис';

  @override
  String advancedModeCustom(String model) {
    return 'Сейчас: пользовательский API · $model';
  }

  @override
  String get aiTabCustomApi => 'Пользовательский API';

  @override
  String get aiEnableCustomApi => 'Включить пользовательский API';

  @override
  String get aiSettingsApplied => 'Сохранено и применено.';

  @override
  String get statusBuiltInSupported => 'Встроено';

  @override
  String get statusInstanceConfigured => 'Подключение настроено';

  @override
  String get statusNoInstanceConfigured => 'Нет подключения';

  @override
  String get statusCurrentlyAvailable => 'Доступно сейчас';

  @override
  String get plgLocalModelNotInstalled => 'Локальная модель не установлена';

  @override
  String get plgInstallOrConfigure => 'Установить / настроить';

  @override
  String get asrProtocolOpenAiHint =>
      'Обязательно: URL сервиса и модель. Используется путь /audio/transcriptions (для собственных серверов токен доступа необязателен).';

  @override
  String get asrProtocolOpenPlayXHint =>
      'Обязательно: URL сервиса и модель. Используется API OpenPlayX: /v1/capabilities и /v1/transcription-jobs.';

  @override
  String get asrServiceModelRequired => 'Введите название модели.';

  @override
  String get asrServiceLanguageInvalid =>
      'Введите auto или код языка из 2–3 букв (например, ru, zh или en).';

  @override
  String get asrServiceTestOk =>
      'Проверка подключения пройдена. Нажмите «Сохранить», чтобы применить.';

  @override
  String get asrServiceTestUnauthorized =>
      'Ошибка аутентификации. Проверьте токен доступа.';

  @override
  String get asrServiceTestModelMissing =>
      'Подключено, но указанной модели в этом сервисе нет.';

  @override
  String get asrServiceTestUnreachable =>
      'Не удалось подключиться к сервису. Проверьте URL и сеть.';

  @override
  String get asrServiceTestTimeout =>
      'Время ожидания подключения истекло. Повторите попытку позже.';

  @override
  String get asrServiceTestTlsFailed => 'Проверка сертификата TLS не удалась.';

  @override
  String get asrServiceTestFailed =>
      'Проверка подключения не удалась. Проверьте протокол, URL и учетные данные.';

  @override
  String get asrModeReady => 'Готово';

  @override
  String get asrModeNeedDownload => 'Требуется загрузка модели';

  @override
  String get asrModeNeedConfig => 'Требуется настройка сервиса';

  @override
  String get pluginSetupSteps => 'Шаги настройки';

  @override
  String get tmdbGoogleSignIn => '1. Войдите в TMDB через Google';

  @override
  String get tmdbGoogleSignInHint =>
      'Войдите в браузере, затем вернитесь сюда. Если вы уже вошли, пропустите этот шаг.';

  @override
  String get tmdbRequestToken => '2. Запросите и скопируйте токен';

  @override
  String get tmdbRequestTokenHint =>
      'Откройте настройки API в TMDB и скопируйте API Read Access Token, когда он станет доступен.';

  @override
  String get tmdbPasteToken => '3. Вставьте и проверьте токен';

  @override
  String get tmdbPasteTokenHint =>
      'Вставьте его в поле «Токен доступа для чтения TMDB» выше, затем нажмите «Проверить и сохранить».';

  @override
  String get tmdbTabCustomToken => 'Собственный токен (напрямую)';

  @override
  String get tmdbEnableCustomToken => 'Включить собственный токен';

  @override
  String get followSystemOrientationDescription =>
      'Если выключено, при воспроизведении сохраняется текущая ориентация экрана без автоповорота; повернуть изображение вручную можно в плеере. Действует сразу (ручной поворот сохраняется до конца текущего просмотра).';

  @override
  String get videoCacheEmptyHint => 'В кэше нет видеоданных.';

  @override
  String videoCacheClearedDetail(String freed, String remaining) {
    return 'Освобождено $freed, осталось $remaining.';
  }

  @override
  String get subtitleDefaultLanguageDescription =>
      'Влияет только на автоматический выбор субтитров (не зависит от языка интерфейса). «Как в системе» — по языку устройства. Если совпадений нет, выбираются форсированные субтитры или дорожка по умолчанию, иначе субтитры отключаются.';

  @override
  String get subtitleSizePreviewLabel => 'Предварительный просмотр';

  @override
  String get subtitleSizePreviewSample => 'Предпросмотр субтитров · 字幕效果预览';

  @override
  String get updateAppTitle => 'Обновления приложения';

  @override
  String get updateNotChecked => 'Нажмите, чтобы проверить обновления.';

  @override
  String get userFeedbackContextTitle => 'Диагностический контекст';

  @override
  String get userFeedbackDraftRestored =>
      'Черновик сохранен. Он удалится после отправки.';

  @override
  String get diagHealthyWithOthers =>
      'Проверенные пункты в норме; некоторые не проверены или не настроены.';

  @override
  String get diagNoCheckedItems =>
      'Пока нет подтвержденных исправных пунктов; некоторые не проверены или не настроены.';

  @override
  String diagCountHealthy(int count) {
    return 'Норма: $count';
  }

  @override
  String diagCountIssues(int count) {
    return 'Проблемы: $count';
  }

  @override
  String diagCountUnknown(int count) {
    return 'Не проверено: $count';
  }

  @override
  String diagCountUnconfigured(int count) {
    return 'Не настроено: $count';
  }

  @override
  String get diagVerifyAllSources => 'Проверить все источники';

  @override
  String diagVerifyingSourcesProgress(int completed, int total) {
    return 'Проверка $completed/$total…';
  }

  @override
  String get diagExternalServices => 'Настроенные внешние сервисы';

  @override
  String get remotePlatformLoginOrRegister =>
      'Войти или зарегистрироваться по электронной почте';

  @override
  String get remotePlatformNetworkRetry =>
      'Сеть недоступна. Проверьте подключение и повторите попытку.';

  @override
  String syncSpaceExpiresIn(String remaining) {
    return 'Код действует еще $remaining. Данные не передаются, пока запрос не одобрят на уже подключенном устройстве.';
  }

  @override
  String get syncSpaceExpiresFallback =>
      'Срок действия кода сопряжения ограничен. Данные не передаются, пока запрос не одобрят на уже подключенном устройстве.';

  @override
  String get welcomeSyncRecoveryTitle =>
      'Возобновить синхронизацию пространства';

  @override
  String get welcomeSyncRecoveryAction =>
      'Повторить восстановление синхронизации';

  @override
  String get spacePasswordSpaceIdRequired => 'Введите ID пространства.';

  @override
  String get sourceVerifyAction => 'Проверить';

  @override
  String get sourceRepairAction => 'Исправить';

  @override
  String get browseFullPathTitle => 'Полный путь';

  @override
  String get browseViewFullPath => 'Посмотреть полный путь';

  @override
  String get savedConnectionIndexOnlyHelp =>
      'Выберите сохраненное подключение, чтобы указать папку. При сканировании создается только индекс; файлы не скачиваются и не изменяются.';

  @override
  String scanScopeCurrentTarget(String path) {
    return 'Целевой путь: $path';
  }

  @override
  String get smbUnsupportedPortInline =>
      'Сейчас поддерживается только стандартный порт SMB 445. Уберите другой порт, например 192.168.1.10 или smb://192.168.1.10/Movies.';

  @override
  String get remoteRelayLastCheck => 'Проверка статуса Relay';

  @override
  String remoteRelayLastCheckedAt(String time) {
    return 'Последняя проверка: $time';
  }

  @override
  String get remoteRelayNotChecked =>
      'Еще не проверено. Обновите, чтобы проверить статус Relay.';

  @override
  String get remoteRelayUnconfigured =>
      'Relay не настроен для этого пространства.';

  @override
  String get remoteRelayCheckFailed =>
      'Проверка не удалась. Обновите, чтобы повторить попытку.';

  @override
  String billingRelayRemaining(String amount) {
    return 'Осталось $amount ГБ';
  }

  @override
  String get homeSyncOfflineLocalEmpty =>
      'Синхронизация сейчас недоступна. Настройки пространства сохранены — можно открыть и воспроизвести локальный видеофайл.';

  @override
  String get librarySearchNoResultsHint =>
      'Измените запрос или очистите поиск, чтобы посмотреть всю медиатеку.';

  @override
  String get libraryBrowseAllMovies => 'Все фильмы';

  @override
  String get libraryBrowseAllShows => 'Все сериалы';

  @override
  String get libraryBrowseUnwatched => 'Непросмотренные';

  @override
  String get libraryBrowseByGenre => 'По жанру';

  @override
  String get libraryBrowseByYear => 'По году';

  @override
  String get libraryBrowseSearch => 'Поиск';

  @override
  String get libraryBrowseByScore => 'По рейтингу';

  @override
  String get libraryBrowseByAge => 'По возрастному ограничению';

  @override
  String get libraryBrowseAllAges => 'Для всех возрастов';

  @override
  String get librarySearchClear => 'Очистить поиск';

  @override
  String get detailPlayFromBeginning => 'Смотреть с начала';

  @override
  String get extDownloadConfirmTitle => 'Подтвердить задачу загрузки';

  @override
  String get extDownloadTargetVideo => 'Целевое видео';

  @override
  String get extDownloadSummary => 'Краткое описание задачи';

  @override
  String get extDownloadSubmit => 'Начать загрузку';

  @override
  String get extDownloadCreateFailed =>
      'Не удалось создать задачу загрузки. Проверьте настройки и повторите попытку.';

  @override
  String get extStatusNeedsAuth => 'Требуется авторизация';

  @override
  String get extStatusConnectFailed => 'Не удалось подключиться';

  @override
  String get extStatusUnknown => 'Статус неизвестен';

  @override
  String get aiToolsExpandDetails =>
      'Показать подробные сведения об инструментах ИИ';

  @override
  String get aiToolsCollapseDetails =>
      'Скрыть подробные сведения об инструментах ИИ';

  @override
  String detailViewAllSeasonEpisodes(String season, int count) {
    return '$season: все серии ($count)';
  }

  @override
  String get aiTestBeforeSaveHint =>
      'Сначала можно проверить подключение. Проверка не сохраняет настройки автоматически — нажмите «Сохранить», чтобы применить их.';

  @override
  String get statusConnectionUnverified => 'Подключение не проверено';

  @override
  String get diagSourceNotVerified =>
      'Еще не проверено · Нажмите «Проверить», чтобы проверить подключение';

  @override
  String get diagSourceNotVerifiedRemote =>
      'Еще не проверено · Результат для удаленных и облачных источников запишется при следующем обращении';

  @override
  String get diagSourceLastOk =>
      'Последнее обращение успешно · В этом сеансе еще не проверялось';

  @override
  String get diagSourceLastFailed =>
      'Последнее подключение не удалось · Нажмите «Проверить», чтобы повторить';

  @override
  String diagBatchVerifySummary(int healthy, int issues) {
    return 'Последняя массовая проверка: в норме — $healthy, с проблемами — $issues';
  }

  @override
  String get plPrefBack => 'Перемотка назад';

  @override
  String get plPrefForward => 'Перемотка вперёд';

  @override
  String get plPrefDoubleTap => 'Двойное касание слева или справа';

  @override
  String get plPrefSameAsButtons => 'Как у кнопок';

  @override
  String get plPrefSwipe => 'Жесты смахивания на видео';

  @override
  String get plPrefNormalizeLoudness => 'Автовыравнивание громкости';

  @override
  String get plPrefNormalizeLoudnessHint =>
      'После анализа выравнивает громкость поддерживаемых звуковых дорожек.';

  @override
  String get plVolumeLeveling => 'Выравнивание громкости';

  @override
  String get plVolumeLevelingStandard => 'Стандартное';

  @override
  String get plVolumeLevelingStrong => 'Сильное';

  @override
  String get plVolumeLevelingHint =>
      'Усиливает тихие диалоги и приглушает резкие громкие эффекты для ночного просмотра. Автоматически отключается для музыки и сквозной передачи звука.';

  @override
  String get plVolumeLevelingBypassed =>
      'Приостановлено для музыки или сквозной передачи звука.';

  @override
  String get plPrefSwipeHint =>
      'В стороны — перемотка, вверх и вниз — яркость и громкость. Если выключено, используйте шкалу времени и регуляторы устройства.';

  @override
  String get plPrefBoost => 'Удерживать видео для ускорения';

  @override
  String get plPrefBoostTv => 'Удерживать OK для ускорения';

  @override
  String get plPrefBoostHint =>
      'Действует, пока вы не отпустите. Кнопка скорости работает в любом случае.';

  @override
  String get plPrefWindowControls => 'Управление в окне';

  @override
  String get plPrefFullscreenControls => 'Управление в полном экране';

  @override
  String get plPrefControlsAnywhere => 'При любом движении мыши';

  @override
  String get plPrefControlsEdge => 'У верхнего или нижнего края';

  @override
  String get plPrefCenterButtons => 'Кнопки воспроизведения в центре видео';

  @override
  String get plPrefCenterButtonsHint =>
      'Если выключено, воспроизведение, пауза и перемотка находятся на нижней панели.';

  @override
  String get plPrefEdgeProgress => 'Тонкая линия прогресса';

  @override
  String get plPrefEdgeProgressHint =>
      'Внизу видео, пока элементы управления скрыты.';

  @override
  String get plPrefClickPause => 'Щелчок по видео — пауза или воспроизведение';

  @override
  String get plPrefClickPauseHint =>
      'Если выключено, щелчок показывает или скрывает элементы управления.';

  @override
  String get plPrefDigitSeek => 'Переход цифровыми клавишами';

  @override
  String get plPrefDigitSeekHint => 'Клавиши 0–9 переходят к 0–90 % видео.';

  @override
  String get plPrefResumeRewind => 'Отступ назад при продолжении';

  @override
  String get plPrefResumeRewindHint =>
      'Видео из истории просмотров продолжается чуть раньше места остановки. После паузы не действует.';

  @override
  String get plPrefHideDelay => 'Скрывать элементы управления через';

  @override
  String get plPrefTvDirect => 'Прямое управление воспроизведением';

  @override
  String get plPrefTvDirectHint =>
      'Пока элементы управления скрыты, кнопки влево и вправо перематывают, а OK ставит на паузу или продолжает. Если выключено, эти кнопки сначала показывают элементы управления.';

  @override
  String get plPrefTvFastJump => 'Быстрая перемотка';

  @override
  String get plPrefTvFastJumpHint =>
      'Каждый шаг при удержании кнопок влево или вправо, а также кнопки перемотки на пульте.';

  @override
  String get plPrefResetMessage =>
      'Сбрасываются только настройки управления воспроизведением на этой странице. Субтитры и другие настройки не изменятся.';

  @override
  String get plChapters => 'Главы';

  @override
  String plChapterNumber(int number) {
    return 'Глава $number';
  }

  @override
  String get plDiscTitles => 'Части диска';

  @override
  String plDiscTitleNumber(int number) {
    return 'Часть $number';
  }

  @override
  String get plDiscMenu => 'Меню диска';

  @override
  String get plEnhancement => 'Улучшение изображения';

  @override
  String get plEnhancementStandard => 'Стандартное';

  @override
  String get plEnhancementMovie => 'Апскейлинг (кино)';

  @override
  String get plEnhancementAnime => 'Апскейлинг (анимация)';

  @override
  String get plEnhancementHint =>
      'Для SDR-видео. Апскейлинг расходует больше заряда. Если видео идёт неплавно, включается более лёгкий режим.';

  @override
  String get plEnhancementHintTv =>
      'Для SDR-видео. Если видео идёт неплавно, включается более лёгкий режим.';

  @override
  String get plEnhancementOffNote => 'Исходное изображение';

  @override
  String get plEnhancementStandardNote =>
      'Чётче картинка, меньше цветных полос';

  @override
  String get plEnhancementMovieNote =>
      'Фильмы и сериалы низкого разрешения чётче';

  @override
  String get plEnhancementAnimeNote => 'Чёткие линии, подходит для анимации';

  @override
  String get plEnhancementInUse => 'Используется';

  @override
  String get plEnhancementHdr =>
      'Это HDR-видео, изображение оставлено исходным.';

  @override
  String plEnhancementTooSlow(String mode) {
    return 'Используется «$mode», так как видео шло неплавно. Выберите ещё раз, чтобы повторить.';
  }

  @override
  String get plEnhancementTooSlowOff =>
      'Выключено, так как видео шло неплавно. Выберите ещё раз, чтобы повторить.';

  @override
  String plEnhancementLowered(String mode) {
    return 'Видео шло неплавно. Улучшение изображения: теперь «$mode»';
  }

  @override
  String get plEnhancementLoweredOff =>
      'Видео шло неплавно. Улучшение изображения выключено';

  @override
  String plEnhancementReduced(String chosen, String active) {
    return '$chosen, снижено до «$active»';
  }

  @override
  String get plEnhancementUnsupported => 'Недоступно для этого видео';

  @override
  String get plEnhancementNoGpu => 'Требуется графическое ускорение';

  @override
  String get plHighlights => 'HDR-блики';

  @override
  String get plHighlightsHint =>
      'Делает лампы, солнце и отражения в SDR-видео ярче. При высокой яркости экрана эффект слабее; расходует больше заряда.';

  @override
  String get plSmoothMotion => 'Плавное движение';

  @override
  String get plSmoothMotionHint =>
      'Делает движение в видео 24 и 30 кадров/с плавнее, не повышая чёткость. В быстрых сценах возможны искажения; расходует больше энергии.';

  @override
  String get plSmoothMotionDownload => 'Скачать модель плавного движения?';

  @override
  String plSmoothMotionDownloadMessage(String size) {
    return '$size, загружается один раз, затем работает без сети.';
  }

  @override
  String get plSmoothMotionDownloadConfirm => 'Скачать и включить';

  @override
  String plSmoothMotionDownloading(String percent) {
    return 'Загрузка $percent%';
  }

  @override
  String get plSmoothMotionCancelHint => 'Нажмите, чтобы отменить загрузку.';

  @override
  String get plSmoothMotionStarting => 'Запуск';

  @override
  String get plSmoothMotionNotNeeded => 'Для этого видео не требуется';

  @override
  String get plSmoothMotionPaused =>
      'Приостановлено при ускоренном воспроизведении';

  @override
  String get plSmoothMotionUnsupported => 'Недоступно для этого видео';

  @override
  String get plSmoothMotionTooSlow =>
      'Приостановлено: устройство слишком медленное';

  @override
  String get plSmoothMotionFailed => 'Не удалось запустить';

  @override
  String get plSmoothMotionModel => 'Модель плавного движения';

  @override
  String get plSmoothMotionModelRemove =>
      'Плавное движение будет выключено. При повторном включении модель загрузится снова.';

  @override
  String get plDeinterlace => 'Деинтерлейсинг';

  @override
  String get plDeinterlaceAuto => 'Авто';

  @override
  String get plPreviousChapter => 'Предыдущая глава';

  @override
  String get plNextChapter => 'Следующая глава';

  @override
  String get plEpisodes => 'Серии';

  @override
  String get plPreviousEpisode => 'Предыдущая серия';

  @override
  String get plNextEpisode => 'Следующая серия';

  @override
  String get plListSearch => 'Поиск';

  @override
  String get plListNoMatch => 'Ничего не найдено';

  @override
  String get plShortcutPercent => 'Переход к 0–90 %';

  @override
  String get plKeyHint =>
      'Выберите команду и нажмите новую клавишу: букву или знак, отдельно или с Shift. Esc отменяет. Клавиши других команд занять нельзя.';

  @override
  String get plKeyPress => 'Нажмите клавишу…';

  @override
  String plKeyTaken(String key, String command) {
    return '$key уже используется для «$command». Клавиша не изменена.';
  }

  @override
  String plKeyUnusable(String key) {
    return '$key здесь использовать нельзя. Клавиша не изменена.';
  }

  @override
  String get plKeyResetMessage =>
      'Всем командам плеера возвращаются исходные клавиши. Остальные настройки не изменятся.';

  @override
  String get onlineSubtitles => 'Онлайн-субтитры';

  @override
  String get openSubtitlesTitle => 'Онлайн-субтитры (OpenSubtitles)';

  @override
  String get openSubtitlesSummary =>
      'Поиск и загрузка субтитров с OpenSubtitles.com';

  @override
  String get openSubtitlesCloudHint =>
      'Готово к работе без API-ключа. Общий бесплатный лимит загрузок может быть ограничен.';

  @override
  String get openSubtitlesLocalHint =>
      'Используйте собственный API-ключ OpenSubtitles.com для прямого подключения.';

  @override
  String get openSubtitlesApiKey => 'API-ключ';

  @override
  String get openSubtitlesRequestKey => 'Создать API-ключ OpenSubtitles';

  @override
  String get openSubtitlesRequestKeyHint =>
      'Войдите на opensubtitles.com, откройте API Consumers и создайте ключ приложения.';

  @override
  String get openSubtitlesPasteKey => 'Вставьте API-ключ';

  @override
  String get openSubtitlesPasteKeyHint =>
      'Вставьте API-ключ в поле выше и нажмите «Проверить и сохранить».';

  @override
  String get openSubtitlesForgetKey => 'Удалить сохранённый API-ключ';

  @override
  String get openSubtitlesSearchHint => 'Поиск субтитров по названию';

  @override
  String get openSubtitlesAllLanguages => 'Все';

  @override
  String get openSubtitlesEmpty => 'Подходящие субтитры не найдены.';

  @override
  String get errOpenSubtitlesKeyRequired =>
      'Сначала введите API-ключ OpenSubtitles.';

  @override
  String get errOpenSubtitlesAuth => 'OpenSubtitles отклонил этот API-ключ.';

  @override
  String get errOpenSubtitlesNotFound =>
      'Субтитры не найдены на OpenSubtitles.';

  @override
  String get errOpenSubtitlesQuotaExceeded =>
      'Достигнут дневной лимит загрузок OpenSubtitles. Повторите позже или укажите свой API-ключ в настройках.';

  @override
  String get errOpenSubtitlesRateLimited =>
      'OpenSubtitles временно ограничивает запросы. Попробуйте позже.';

  @override
  String get errOpenSubtitlesUnavailable =>
      'Сервис OpenSubtitles временно недоступен.';

  @override
  String get sourceVoiceFill => 'Заполнить голосом';

  @override
  String get sourceVoiceFillHint =>
      'Назовите адрес, имя пользователя и пароль, затем проверьте их перед подключением';

  @override
  String get sourceVoiceExample =>
      'Назовите тип, адрес, имя пользователя и пароль, например: «Jellyfin, адрес 192.168.1.10, порт 8096, имя пользователя admin, пароль a b c 1 2 3».';

  @override
  String get sourceVoiceCloudNotice =>
      'В таких данных смешаны цифры, буквы и символы, поэтому их распознаёт облачная речевая модель. Запись начнётся сразу после нажатия «ОК» и будет отправлена через OpenPlayX в Microsoft Azure для распознавания; OpenPlayX не хранит ни запись, ни результат. Можно не называть пароль и сказать только остальное или нажать «Отмена» и заполнить форму вручную.';

  @override
  String get sourceVoiceConfirm => 'ОК';

  @override
  String get sourceVoiceFinish => 'Готово';

  @override
  String get sourceVoiceSpellHint =>
      'Называйте имя пользователя и пароль по одному символу, например «заглавная K, решётка, 3».';

  @override
  String get sourceVoiceRecognizing => 'Распознавание…';

  @override
  String get sourceVoiceFilled =>
      'Заполнено по услышанному. Проверьте перед подключением, особенно имя пользователя и пароль.';

  @override
  String get sourceVoiceNothingHeard =>
      'Не удалось услышать данные для заполнения. Повторите или заполните форму вручную.';

  @override
  String get sourceVoiceUnavailable =>
      'Распознавание речи сейчас недоступно. Повторите позже или заполните форму вручную.';

  @override
  String get sourceVoiceQuotaExceeded =>
      'Лимит распознаваний речи на сегодня исчерпан. Повторите завтра или заполните форму вручную.';

  @override
  String get sourceVoiceFailed =>
      'Распознать не удалось. Проверьте сеть и повторите или заполните форму вручную.';

  @override
  String get sourceVoiceChooseType =>
      'Данные записаны. Выберите тип источника, и они попадут в его форму.';

  @override
  String get pluginMetadataBangumiSummary => 'Аниме и сериалы';

  @override
  String get plgBangumiInstance => 'Публичный API Bangumi';

  @override
  String get catBangumiSummary =>
      'Поиск метаданных аниме и сериалов через Bangumi';

  @override
  String get catBangumiToggle =>
      'Встроенный публичный сервис; токен доступа не требуется. Отдельного переключателя автопоиска пока нет.';

  @override
  String get catBangumiData =>
      'При поиске в Bangumi отправляются только распознанное название и год, но никогда не содержимое файлов.';

  @override
  String get catBangumiCap => 'Поиск метаданных';

  @override
  String get catBangumiCapDesc =>
      'Поиск и подбор метаданных аниме и серий; запись выполняет приложение';

  @override
  String get serverMetadataPriority => 'Источник данных медиасервера';

  @override
  String get serverMetadataPriorityDescription =>
      'Выберите, показывать ли сначала обложки и описания с Jellyfin, Emby и Plex или определять локально.';

  @override
  String get serverMetadataPriorityServer => 'Данные сервера';

  @override
  String get serverMetadataPriorityApp => 'Локальное определение';

  @override
  String get serverMetadataFallback => 'Дополнять недостающие данные';

  @override
  String get serverMetadataFallbackDescription =>
      'Автоматически дополнять отсутствующие постеры, описания, оценки и актёров.';

  @override
  String get scrapePolicySection => 'Политика загрузки';

  @override
  String get scrapeStorageSection => 'Хранилище';

  @override
  String get autoFetchMediaInfo => 'Автоматически загружать метаданные';

  @override
  String get autoFetchMediaInfoDescription =>
      'Автоматически подбирать постеры, описания и детали для фильмов и сериалов.';

  @override
  String get serverMetadataFallbackPausedByGlobal =>
      'Автодополнение приостановлено, пока глобальная загрузка выключена.';

  @override
  String get autoFetchPausedTitle => 'Автозагрузка выключена';

  @override
  String get autoFetchPausedDescription =>
      'Автоматическое сопоставление приостановлено для всех серверов и источников. Существующие данные, метаданные сервера, ручной подбор и воспроизведение не затронуты.';

  @override
  String get autoMatchMedia => 'Автоподбор медиа';

  @override
  String get autoMatchOffInSettings => 'Выключено в настройках';

  @override
  String get autoMatchOffForServer => 'Выключено для этого сервера';

  @override
  String get autoMatchOffStatus => 'Автоподбор выкл.';

  @override
  String get cloudPhoneSignIn => 'Войти с телефона';

  @override
  String get cloudPhoneSignInHint => 'Отсканируйте телефоном, чтобы войти';

  @override
  String get cloudPhoneFooter =>
      'Файлы только читаются. Данные входа шифруются только для этого телевизора и не остаются на телефоне или в пространстве.';

  @override
  String get cloudPhoneBadgeScan => 'Ожидание сканирования';

  @override
  String get cloudPhoneBadgeSignIn => 'Ожидание входа';

  @override
  String get cloudPhoneBadgePreparing => 'Подготовка';

  @override
  String get cloudPhoneTitle => 'Завершите вход на телефоне';

  @override
  String get cloudPhoneStepOpen =>
      'Откройте «Настройки» в OpenPlayX на телефоне';

  @override
  String get cloudPhoneStepScan =>
      'Нажмите значок сканирования вверху и отсканируйте этот QR-код';

  @override
  String cloudPhoneStepSignIn(String service) {
    return 'Следуйте указаниям на телефоне, чтобы войти в $service';
  }

  @override
  String get cloudPhoneCodeHint =>
      'Или нажмите «Ввести код сопряжения» на странице сканирования';

  @override
  String cloudPhoneExpiresIn(String remaining) {
    return 'QR-код истекает через $remaining';
  }

  @override
  String get cloudPhoneConnected => 'Телефон подключен. Продолжите на телефоне';

  @override
  String cloudPhoneConnectedHint(String service) {
    return 'Входите в $service, только если на телефоне тот же код безопасности. Затем этот экран продолжит сам.';
  }

  @override
  String get cloudPhonePreparing => 'Создание QR-кода…';

  @override
  String get cloudPhonePreparingHint => 'Это займет несколько секунд.';

  @override
  String get cloudPhoneSpaceTitle =>
      'Сначала добавьте телевизор и телефон в одно пространство';

  @override
  String cloudPhoneSpaceHint(String service) {
    return 'После присоединения вы вернетесь сюда, чтобы войти в $service.';
  }

  @override
  String get cloudPhoneSpaceJoin => 'Присоединиться к пространству телефона';

  @override
  String get cloudPhoneSpaceFooter =>
      'Еще нет пространства? Создайте его на телефоне: «Настройки → Общий доступ и синхронизация». Почта не нужна.';

  @override
  String get cloudPhoneExpired => 'Срок действия QR-кода истек';

  @override
  String get cloudPhoneExpiredHint =>
      'В целях безопасности QR-код действует только 10 минут.';

  @override
  String get cloudPhoneRegenerate => 'Создать новый QR-код';

  @override
  String get cloudPhoneRejected => 'Вход отклонен на телефоне';

  @override
  String get cloudPhoneRejectedHint =>
      'Если это ошибка, создайте новый QR-код и повторите попытку.';

  @override
  String get cloudPhoneFailed => 'Сейчас не удается создать QR-код';

  @override
  String get cloudPhoneFailedHint =>
      'Проверьте подключение телевизора к сети и повторите попытку.';

  @override
  String get cloudSourceSignInNeeded => 'Требуется вход';

  @override
  String get cloudSourceSignInNeededHint =>
      'Из вашего пространства. Войдите на этом телевизоре, чтобы смотреть';

  @override
  String get cloudSourceReauthorize => 'Требуется повторная авторизация';

  @override
  String get cloudSourceReauthorizeHint =>
      'Срок авторизации истек, или она отозвана';

  @override
  String get tvSignInTitle => 'Вход в облако для телевизора';

  @override
  String get tvSignInScanHint =>
      'Наведите камеру на QR-код на телевизоре. Там выберите Google Drive или Dropbox, затем «Войти с телефона».';

  @override
  String get tvSignInEnterCode => 'Ввести код сопряжения';

  @override
  String get tvSignInCodeHelp =>
      'Введите код из 10 символов с экрана телевизора. Регистр не важен.';

  @override
  String get tvSignInCodeNext => 'Далее: проверка данных';

  @override
  String get tvSignInCodeInvalid =>
      'Код неверен или истек. Сверьте его с телевизором или создайте там новый.';

  @override
  String tvSignInBrand(String brand) {
    return 'Телевизор $brand';
  }

  @override
  String get tvSignInSameSpace => 'В одном пространстве с этим устройством';

  @override
  String get tvSignInDrive => 'Облачный диск';

  @override
  String get tvSignInSafety => 'Код безопасности';

  @override
  String tvSignInSafetyHint(String code) {
    return 'Продолжайте, только если на телевизоре тоже $code. Иначе отклоните.';
  }

  @override
  String get tvSignInOnlyTv => 'Только для этого телевизора';

  @override
  String tvSignInOnlyTvHint(String name) {
    return 'Данные входа шифруются и передаются на $name. Ни это устройство, ни пространство их не хранят.';
  }

  @override
  String get tvSignInReadOnly => 'Только чтение файлов';

  @override
  String get tvSignInReadOnlyHint =>
      'OpenPlayX ничего не меняет и не удаляет в облаке.';

  @override
  String tvSignInAction(String service) {
    return 'Войти в $service';
  }

  @override
  String tvSignInDelivering(String name) {
    return 'Передача на $name…';
  }

  @override
  String get tvSignInDeliveringHint => 'Не закрывайте OpenPlayX.';

  @override
  String tvSignInDone(String name, String service) {
    return 'На $name выполнен вход в $service';
  }

  @override
  String get tvSignInDoneHint =>
      'Теперь выберите на телевизоре папку для просмотра.';

  @override
  String get tvSignInFinish => 'Готово';

  @override
  String get tvSignInOtherSpace =>
      'Это устройство и телевизор в разных пространствах';

  @override
  String get tvSignInOtherSpaceHint =>
      'Отсканируйте телефоном из пространства телевизора или сначала добавьте туда это устройство.';

  @override
  String get tvSignInOpenSpace => 'Открыть общий доступ и синхронизацию';

  @override
  String tvSignInUnfinished(String service) {
    return 'Вход в $service не завершен';
  }

  @override
  String get tvSignInUnfinishedHint =>
      'Телевизор все еще ждет. Можно попробовать еще раз.';

  @override
  String get tvSignInAgain => 'Войти снова';

  @override
  String get tvSignInExpired => 'Срок действия QR-кода на телевизоре истек';

  @override
  String get tvSignInExpiredHint =>
      'Выберите на телевизоре «Создать новый QR-код» и отсканируйте снова.';

  @override
  String get tvSignInRescan => 'Сканировать снова';

  @override
  String get tvSignInOtherAccount => 'Вы вошли с другим аккаунтом';

  @override
  String tvSignInOtherAccountHint(String current, String previous) {
    return 'На телевизоре был $previous, сейчас — $current. С новым аккаунтом папку на телевизоре нужно выбрать заново.';
  }

  @override
  String get tvSignInKeepAccount => 'Вернуть прежний аккаунт';

  @override
  String get tvSignInUseAccount => 'Использовать новый аккаунт';

  @override
  String tvSignInUndelivered(String name) {
    return 'Не удалось передать на $name';
  }

  @override
  String get tvSignInUndeliveredHint =>
      'Проверьте сеть этого устройства и телевизора. Повторно входить не нужно.';

  @override
  String get tvSignInLookupFailed =>
      'Сейчас не удается связаться с телевизором';

  @override
  String get tvSignInLookupFailedHint =>
      'Проверьте подключение этого устройства к сети и повторите попытку.';

  @override
  String get recordDelete => 'Удалить историю просмотров';

  @override
  String get recordDeleteSeries => 'Удалить историю просмотров всего сериала';

  @override
  String recordDeleteTitle(String title) {
    return 'Удалить историю просмотров «$title»?';
  }

  @override
  String get recordDeleteBody =>
      'Позиция и отметка о просмотре будут удалены, в следующий раз воспроизведение начнётся сначала. Отменить это нельзя.';

  @override
  String recordDeleteSeriesBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Позиции и отметки о просмотре $count серии будут удалены. Отменить это нельзя.',
      many:
          'Позиции и отметки о просмотре $count серий будут удалены. Отменить это нельзя.',
      few:
          'Позиции и отметки о просмотре $count серий будут удалены. Отменить это нельзя.',
      one:
          'Позиция и отметка о просмотре $count серии будут удалены. Отменить это нельзя.',
    );
    return '$_temp0';
  }

  @override
  String recordReachAll(String servers) {
    return 'Также удалится на других устройствах той же группы просмотра и на $servers. Видеофайлы сохранятся.';
  }

  @override
  String get recordReachDevices =>
      'Также удалится на других устройствах той же группы просмотра. Видеофайлы сохранятся.';

  @override
  String recordReachServers(String servers) {
    return 'Также удалится на $servers. Видеофайлы сохранятся.';
  }

  @override
  String get recordReachLocal => 'Видеофайлы сохранятся.';

  @override
  String get recordStartsOver => 'В следующий раз начнётся сначала.';

  @override
  String recordDeleted(String title) {
    return 'История просмотров «$title» удалена';
  }

  @override
  String get recordDeleteFailed =>
      'Не удалось удалить. История просмотров не изменилась.';

  @override
  String get recordUndo => 'Вернуть';

  @override
  String get recordUndoTooLate => 'Вернуть уже нельзя';

  @override
  String recordPosition(String time) {
    return 'Просмотрено до $time';
  }

  @override
  String get recordLastWatched => 'Последний просмотр';

  @override
  String get recordHistory => 'Прошлые просмотры';

  @override
  String get recordStarted => 'Не досмотрено';

  @override
  String recordTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count названия',
      many: '$count названий',
      few: '$count названия',
      one: '$count название',
    );
    return '$_temp0';
  }

  @override
  String get recordClearAlso => 'Также будет очищено';

  @override
  String recordClearGroup(String name) {
    return 'Группа просмотра «$name»';
  }

  @override
  String recordClearDevices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count устройства с общей историей просмотров',
      many: '$count устройств с общей историей просмотров',
      few: '$count устройства с общей историей просмотров',
      one: '$count устройство с этой историей просмотров',
    );
    return '$_temp0';
  }

  @override
  String get recordClearServers =>
      'Соответствующие названия станут непросмотренными, позиция сбросится';

  @override
  String recordClearWaiting(String servers) {
    return 'Сейчас нет связи с $servers. Очистка продолжится, когда связь восстановится.';
  }

  @override
  String get recordClearAll => 'Очистить всю историю просмотров';

  @override
  String get recordClearAllAction => 'Очистить всё';

  @override
  String recordClearBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Позиции, отметки и прошлые просмотры $count названия будут удалены. Отменить это нельзя.',
      many:
          'Позиции, отметки и прошлые просмотры $count названий будут удалены. Отменить это нельзя.',
      few:
          'Позиции, отметки и прошлые просмотры $count названий будут удалены. Отменить это нельзя.',
      one:
          'Позиция, отметка и прошлые просмотры $count названия будут удалены. Отменить это нельзя.',
    );
    return '$_temp0';
  }

  @override
  String get recordClearing => 'Очистка…';

  @override
  String get recordCleared => 'Вся история просмотра очищена';

  @override
  String get recordClearFailed =>
      'Не удалось очистить. История просмотров не изменилась.';

  @override
  String get recordClearNote =>
      'Удаляются только позиции, отметки о просмотре и прошлые просмотры. Видеофайлы, источники и сведения о фильмах сохранятся.';

  @override
  String get recordMoreHint => 'Удерживайте OK, чтобы открыть меню';

  @override
  String get recordClearAllTitle => 'Очистить всю историю просмотров?';
}
