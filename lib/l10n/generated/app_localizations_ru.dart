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
  String get plugins => 'Ask';

  @override
  String get settingsPlugins => 'Плагины';

  @override
  String get pluginPresetBadge => 'Предустановка';

  @override
  String get pluginLocalBadge => 'Местный';

  @override
  String get pluginCustomBadge => 'Пользовательский';

  @override
  String get pluginSubtitleRecognition => 'Распознавание субтитров';

  @override
  String get pluginMetadataLookup => 'Парсинг и медиа-информация';

  @override
  String get pluginMetadataExtraction =>
      'Извлечение информации о фильмах и телепередачах';

  @override
  String get pluginWebExploration => 'Веб-поиск';

  @override
  String get pluginMediaProcessing => 'Обработка медиа';

  @override
  String get pluginAskModel => 'Модель чата Ask';

  @override
  String get pluginAskVoiceInput => 'Ask голосовой ввод';

  @override
  String get pluginCustomPlugins => 'Расширения MCP';

  @override
  String get pluginCustomPluginsHint =>
      'Подключите пользовательские сервисы через протокол MCP, чтобы увидеть предоставляемые ими инструменты искусственного интеллекта.';

  @override
  String get pluginConnectMcp => 'Добавить сервис MCP';

  @override
  String get pluginAiAndVoiceSection => 'ИИ и голос';

  @override
  String get pluginAiAndVoiceTitle => 'AI-чат и голосовой ввод';

  @override
  String get pluginAiAndVoiceSummary => 'Языковая модель и голосовой ввод';

  @override
  String get pluginRecognitionSummary => 'Преобразование видео речи в субтитры';

  @override
  String get pluginMetadataSection => 'Метаданные';

  @override
  String get pluginMetadataOnline => 'Онлайн-метаданные';

  @override
  String get pluginMetadataLocal => 'Локальные метаданные';

  @override
  String get pluginMetadataFooter =>
      'Провайдеры охватывают различные типы носителей.';

  @override
  String get pluginMetadataTmdbSummary => 'Фильмы и сериалы';

  @override
  String get pluginMetadataNfoSummary =>
      'Чтение файлов NFO рядом с вашими медиафайлами';

  @override
  String get pluginNetworkSection => 'Сеть и расширения';

  @override
  String get pluginWebSummary => 'Веб-поиск ИИ';

  @override
  String get pluginWebServiceSection => 'Служба поиска';

  @override
  String get pluginWebCustomTitle => 'Пользовательские Тавили';

  @override
  String get pluginWebCustomSummary => 'Введите ключ API Тавили';

  @override
  String get pluginMcpEmptyTitle => 'Пока нет подключений';

  @override
  String get pluginMcpEmptySummary =>
      'Подключите внешние инструменты и сервисы к ИИ-помощнику.';

  @override
  String get pluginMcpTrustFooter =>
      'Подключайтесь только к тем сервисам, которым вы доверяете. Управляйте инструментами и доступом после подключения.';

  @override
  String get pluginMcpServicesTitle => 'Подключенные услуги';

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
  String get pluginMediaSources => 'Медиа-источники';

  @override
  String get pluginSourcesSummary =>
      'Управление существующими медиа-источниками';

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
      'Никакой настройки не требуется. Предоставлено OpenPlayX.';

  @override
  String get pluginVoicePlatformSummary =>
      'Никакой настройки не требуется. Записи голоса загружаются для транскрипции.';

  @override
  String get pluginCustomServiceTitle => 'Индивидуальное обслуживание';

  @override
  String get pluginCustomVoiceTitle => 'Пользовательский голосовой сервис';

  @override
  String get pluginModelCustomSummary =>
      'Принесите свой собственный ключ API и модель';

  @override
  String get pluginVoiceCustomSummary => 'Установите адрес, модель и ключ API';

  @override
  String get pluginAsrDefaultSection => 'Служба распознавания по умолчанию';

  @override
  String get pluginAsrLocalSummary =>
      'Аудио обрабатывается на этом устройстве без его загрузки.';

  @override
  String get pluginAdvancedInfo => 'Дополнительная информация';

  @override
  String get pluginAsrLocalTitle => 'Распознавание на устройстве';

  @override
  String get pluginAsrModelsTitle => 'Модели шепота';

  @override
  String get pluginAsrCustomTitle => 'Пользовательское распознавание';

  @override
  String get pluginSourcesPermissions =>
      'Управляйте подключениями и разрешениями на запись для каждого источника.';

  @override
  String get pluginSourcesOpen => 'Управление открытым исходным кодом';

  @override
  String get pluginMediaProcessingAvailability =>
      'Доступность зависит от этого устройства.';

  @override
  String get pluginSupportedCapabilities => 'Поддерживаемые возможности';

  @override
  String get pluginMcpConnectionMethod => 'Способ подключения';

  @override
  String get pluginMcpManualTitle => 'Пользовательский HTTP/MCP';

  @override
  String get pluginMcpManualSummary => 'Введите адрес сервиса';

  @override
  String get pluginMcpConnectorTitle => 'Главная Connector';

  @override
  String get pluginMcpConnectorSummary => 'Выберите опубликованный сервис MCP.';

  @override
  String get pluginMcpConnectionFooter =>
      'Служба должна быть доступна с этого устройства.';

  @override
  String get pluginMcpPublishedServices => 'Опубликованные сервисы MCP';

  @override
  String get pluginMcpConnectorEmpty =>
      'Опубликуйте службу MCP в удаленном доступе, чтобы использовать ее здесь.';

  @override
  String get pluginMcpManualPage => 'Подключить услугу MCP';

  @override
  String get pluginMcpDetect => 'Обнаружить сервис';

  @override
  String get pluginMcpConfirm => 'Подтвердите соединение';

  @override
  String get pluginMcpEditDetails => 'Изменить сведения о подключении';

  @override
  String get pluginMcpAllowAi => 'Разрешить доступ ИИ';

  @override
  String get pluginMcpAllowAiLater =>
      'Управляйте доступом к ИИ в сведениях об услуге после подключения.';

  @override
  String get pluginMcpUpdateToken => 'Обновить токен доступа';

  @override
  String get pluginMcpTokenOptional => 'Токен доступа (необязательно)';

  @override
  String get pluginVerifyAndSave => 'Подтвердите и сохраните';

  @override
  String get pluginUsePlatform => 'Используйте сервис платформы';

  @override
  String get pluginPlatformService => 'Сервис платформы';

  @override
  String get pluginServiceMode => 'Сервисный режим';

  @override
  String get pluginPlatformPreset => 'Предустановка платформы';

  @override
  String get pluginPublicService => 'Государственная служба';

  @override
  String get pluginVoiceUploadNotice =>
      'Запись звука отправляется в настроенную вами службу. Ключ API хранится на этом устройстве.';

  @override
  String get pluginNfoContents =>
      'Читайте заголовки, аннотации и другие сведения из файлов NFO рядом с вашими медиафайлами.';

  @override
  String get pluginTmdbCustomKey => 'Пользовательский ключ API';

  @override
  String get pluginSetAsDefault => 'Установить по умолчанию';

  @override
  String get pluginWhisperAvailable => 'Доступно для скачивания';

  @override
  String get pluginWhisperTiny => 'Самый быстрый, использует минимум ресурсов';

  @override
  String get pluginWhisperBase =>
      'Балансирует скорость и качество распознавания';

  @override
  String get pluginWhisperSmall =>
      'Более высокое качество распознавания, используется больше ресурсов';

  @override
  String get pluginWhisperRecommended => 'Рекомендуемая отправная точка';

  @override
  String get aiTools => 'Инструменты искусственного интеллекта';

  @override
  String get aiToolsTvLookup => 'Ищите телешоу и даты выхода в эфир';

  @override
  String get aiToolsAnimeLookup => 'Посмотрите аниме';

  @override
  String get extCategorySearch => 'Поиск';

  @override
  String get extCategoryDownload => 'Загрузка';

  @override
  String get extCategoryWatch => 'Просмотр';

  @override
  String get aiToolsLibrary => 'Библиотека и воспроизведение';

  @override
  String get aiToolsWebSummary =>
      'Выполните поиск в Интернете или прочитайте содержимое определенной страницы.';

  @override
  String get aiToolsOpen => 'Открыть инструмент';

  @override
  String get aiToolsSettings => 'Перейти в настройки';

  @override
  String get aiToolsUse => 'Использование в Ask';

  @override
  String aiToolsDraft(String tool) {
    return 'Пожалуйста, используйте $tool, чтобы помочь мне: ';
  }

  @override
  String get pluginAiMethods => 'Вызываемые методы ИИ';

  @override
  String get settings => 'Настройки';

  @override
  String get settingsGeneral => 'Общий';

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
      'Ваше изменение не было сохранено. Проверьте соединение или устраните конфликт в разделе «Синхронизация учетной записи», затем повторите попытку.';

  @override
  String get manage => 'Управление';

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
      'Продолжайте с того места, на котором остановились, или исследуйте свою библиотеку.';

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
  String get welcomeBack => 'Вернуться к приветствию';

  @override
  String get welcomeSyncRecoveryHint =>
      'Устройство всё ещё связано с пространством. Повторите синхронизацию или отключитесь, чтобы выбрать другой способ начать.';

  @override
  String get welcomeWaitingApproval => 'Ждем одобрения администратора';

  @override
  String get welcomePairExpired =>
      'Срок действия этого QR-кода истек. Получите новый, чтобы попробовать еще раз.';

  @override
  String get welcomePairDeclined =>
      'Этот запрос на сопряжение завершен. Получите новый код и повторите попытку.';

  @override
  String get welcomeLibrarySyncing => 'Синхронизация вашей общей библиотеки…';

  @override
  String get welcomeSharedEmptyAdmin =>
      'В этом пространстве пока нет медиафайлов. Добавьте источник.';

  @override
  String get welcomeSharedEmptyMember =>
      'В этом пространстве пока нет медиафайлов. Попросите администратора добавить их.';

  @override
  String get continueWatching => 'Продолжить просмотр';

  @override
  String get continueEmpty =>
      'Здесь появятся видео, которые вы еще не закончили.';

  @override
  String get recentEmpty =>
      'Истории воспроизведения пока нет. Выберите видео из своей библиотеки или источников.';

  @override
  String get rewatch => 'Просмотрено · Смотреть снова';

  @override
  String get libraryOpenFailed =>
      'Не удалось открыть библиотеку. Попробуйте еще раз.';

  @override
  String get platformUnsupported =>
      'Воспроизведение недоступно на этой платформе.';

  @override
  String get historyUnavailable =>
      'Файл из этой записи воспроизведения недоступен.';

  @override
  String get fileUnavailable => 'Файл недоступен';

  @override
  String get historyOpenFailed =>
      'Не удалось воспроизвести этот объект. Проверьте файл и его источник.';

  @override
  String get libraryLoadFailed =>
      'Не удалось открыть библиотеку. Вернитесь и попробуйте еще раз.';

  @override
  String get createLibrary => 'Создать библиотеку';

  @override
  String get contentType => 'Тип контента';

  @override
  String get mixed => 'Смешанный';

  @override
  String get movie => 'Фильмы';

  @override
  String get series => 'Сериалы';

  @override
  String get homeVideos => 'Домашнее видео';

  @override
  String get audio => 'Аудио';

  @override
  String get chooseScopeSource => 'Выберите источник для сканирования';

  @override
  String get addEnabledSource => 'Сначала добавьте и включите источник.';

  @override
  String get bindFailed =>
      'Не удалось добавить источник. Проверьте соединение и повторите попытку.';

  @override
  String get scanFailedRetained =>
      'Сканирование не удалось. Ранее проиндексированные медиафайлы остаются в библиотеке. Попробуйте еще раз.';

  @override
  String get localUnavailable => 'Локальный файл недоступен';

  @override
  String get watchedSuffix => ' · Закончено';

  @override
  String get missingOnScan =>
      'Последнее сканирование не смогло найти этот файл';

  @override
  String get verifyOnPlay =>
      'Доступность файла проверяется при воспроизведении';

  @override
  String get chooseVersion =>
      'Выберите версию. Позиции воспроизведения отдельные.';

  @override
  String get season => 'Сезон';

  @override
  String get episode => 'Эпизод';

  @override
  String get media => 'Медиафайлы';

  @override
  String get previousPage => 'Предыдущий';

  @override
  String get nextPage => 'Далее';

  @override
  String get versionOpenFailed =>
      'Не удалось открыть эту версию. Проверьте его источник или выберите другой.';

  @override
  String get addToLibrary => 'Добавить в другую библиотеку';

  @override
  String get chooseLibrary => 'Выбрать библиотеку';

  @override
  String get correctTitle => 'Изменить заголовок';

  @override
  String get continueIncludingHistory =>
      'Продолжить просмотр (включая объекты за пределами вашей библиотеки)';

  @override
  String get allLibraries => 'Все библиотеки';

  @override
  String get renameLibrary => 'Переименовать библиотеку';

  @override
  String get addSourceScope => 'Добавить область источника';

  @override
  String get deleteLibrary => 'Удалить библиотеку';

  @override
  String get deleteLibraryConfirm => 'Удалить эту библиотеку?';

  @override
  String get deleteLibraryDescription =>
      'Это удалит библиотеку. Ваши медиафайлы, оригинальные файлы и избранное останутся.';

  @override
  String get searchLibrary => 'Поиск в библиотеке';

  @override
  String get allSources => 'Все источники';

  @override
  String get allTypes => 'Все типы';

  @override
  String get video => 'Видео';

  @override
  String get allWatchStates => 'Все состояния просмотра';

  @override
  String get watched => 'Закончено';

  @override
  String get unwatched => 'Незаконченный';

  @override
  String get restoreIgnored =>
      'Восстановить игнорируемые элементы при следующем сканировании';

  @override
  String get sourceNeedsSetup => 'Требуется настройка источника';

  @override
  String get rescan => 'Повторное сканирование';

  @override
  String get removeBinding => 'Удалить источник файла';

  @override
  String get removeBindingConfirm => 'Удалить этот источник файла?';

  @override
  String get createFirstLibrary => 'Создайте свою первую библиотеку';

  @override
  String get noMatchingMedia => 'Нет подходящего носителя';

  @override
  String get libraryEmpty =>
      'Медиафайлов пока нет. Выберите папки для сканирования или повторите сканирование.';

  @override
  String get browseFailed =>
      'Не удалось просмотреть. Проверьте источник и повторите попытку.';

  @override
  String get scopeDescription =>
      'Выберите папку или библиотеку сервера, к которой у вас есть доступ. Сканирование добавляет медиафайлы в вашу библиотеку, не загружая их.';

  @override
  String get parent => 'Родительская папка';

  @override
  String get loadMore => 'Загрузить больше';

  @override
  String get rootFolder => 'Корневая папка';

  @override
  String get confirmScanScope => 'Сканировать эту область';

  @override
  String get chooseScanScope => 'Выберите область сканирования';

  @override
  String get defaultDescription =>
      'Значения по умолчанию применяются, когда источник не выбран. Существующие ресурсы сохраняют свой первоначальный источник и учетную запись.';

  @override
  String get defaultBrowse => 'Источник просмотра по умолчанию';

  @override
  String get defaultResolve => 'Источник разрешения по умолчанию';

  @override
  String get localFolder => 'Локальная папка';

  @override
  String get pickFolderFailed =>
      'Не удалось выбрать папку. Попробуйте еще раз.';

  @override
  String get openBrowserFailed =>
      'Не удалось открыть браузер. Используйте ссылку для входа, чтобы повторить попытку.';

  @override
  String get noPlexServers =>
      'В этой учетной записи Plex нет доступных серверов.';

  @override
  String get plexSignInFailed =>
      'Не удалось войти в систему Plex. Попробуйте еще раз.';

  @override
  String get enterToken => 'Введите токен доступа для подключения.';

  @override
  String get signInPlexFirst => 'Войдите в Plex и сначала выберите сервер.';

  @override
  String get connectionFormFailed =>
      'Соединение не удалось. Проверьте адрес и учетные данные.';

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
      'Оставьте имя пользователя и пароль пустыми для гостевого доступа.';

  @override
  String get password => 'Пароль';

  @override
  String get keepCredentials =>
      'Оставьте поле пустым, чтобы сохранить текущий вход.';

  @override
  String get advanced => 'Расширенный';

  @override
  String get port => 'Порт';

  @override
  String get optionalPath => 'Путь (необязательно)';

  @override
  String get smbPathHint => 'Поделиться/папка видео';

  @override
  String get serverPathHint =>
      'Например, желефин; в противном случае оставьте пустым.';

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
  String get scanExtensionsCustom => 'Пользовательский';

  @override
  String scanExtensionsSelected(int count, int total) {
    return '$count из $total выбран';
  }

  @override
  String get scanExtensionsSelectAll => 'Выбрать все';

  @override
  String get scanExtensionsSelectNone => 'Очистить';

  @override
  String get scanExtensionsAddHint => 'например изо';

  @override
  String get scanExtensionsInvalid =>
      'Используйте только буквы, цифры, - и +, начиная с буквы или цифры, до 16 символов каждая.';

  @override
  String scanExtensionsRemove(String extension) {
    return 'Удалить $extension';
  }

  @override
  String get scanExtensionsRestoreDefaults =>
      'Восстановить настройки по умолчанию';

  @override
  String get optionalDomain => 'Рабочая группа (необязательно)';

  @override
  String get waitingPlex => 'Ожидание авторизации Plex…';

  @override
  String get signInPlex => 'Войдите в Plex';

  @override
  String get signInPlexAgain => 'Войдите в Plex еще раз.';

  @override
  String get plexBrowserHelp =>
      'Войдите в Plex в браузере, затем выберите сервер.';

  @override
  String get reopenSignIn => 'Повторно открыть страницу входа';

  @override
  String get server => 'Сервер';

  @override
  String get manualServer => 'Подключиться вручную';

  @override
  String get serverAddress => 'Адрес сервера';

  @override
  String get portInAddress => 'Включите в адрес пользовательский порт.';

  @override
  String get accessToken => 'Токен доступа';

  @override
  String get addSource => 'Добавить источник мультимедиа';

  @override
  String get editSource => 'Изменить источник мультимедиа';

  @override
  String get type => 'Тип';

  @override
  String get optionalName => 'Имя (необязательно)';

  @override
  String get chooseFolder => 'Выбрать папку';

  @override
  String get folderAccessHelp =>
      'Выберите папку, к которой этому приложению разрешен доступ.';

  @override
  String get loadSourcesFailed =>
      'Не удалось загрузить исходники. Попробуйте еще раз.';

  @override
  String get filePlayFailed => 'Не удалось воспроизвести этот файл.';

  @override
  String get backToParent => 'Вернуться в родительскую папку';

  @override
  String get disableSourceConfirm => 'Отключить источник мультимедиа?';

  @override
  String get disable => 'Отключить';

  @override
  String get toggleSourceFailed =>
      'Не удалось изменить статус источника. Попробуйте еще раз.';

  @override
  String get connectionFailed => 'Соединение не удалось.';

  @override
  String get deleteSourceFailed =>
      'Не удалось удалить источник. Попробуйте еще раз.';

  @override
  String get folderEmpty =>
      'В этой папке нет доступных для просмотра медиафайлов.';

  @override
  String get addSourceShort => 'Добавить источник';

  @override
  String get playerClosed => 'Плеер закрыт';

  @override
  String get historySaveFailed =>
      'Не удалось сохранить историю. Воспроизведение может продолжаться.';

  @override
  String get adjustFailed => 'Регулировка не удалась. Попробуйте еще раз.';

  @override
  String get audioTrack => 'Звуковая дорожка';

  @override
  String get noAudioTracks => 'Нет доступных для выбора звуковых дорожек';

  @override
  String get subtitleTrack => 'Субтитры';

  @override
  String get noSubtitleTracks => 'Нет выбираемых субтитров';

  @override
  String get subtitleOff => 'Субтитры отключены';

  @override
  String numberedSubtitleTrack(int id) {
    return 'Субтитры $id';
  }

  @override
  String get playbackCommandFailed =>
      'Не удалось воспроизвести это. Попробуйте открыть его заново.';

  @override
  String get openFileFailed => 'Не удалось открыть файл. Выбирайте еще раз.';

  @override
  String get stopPlaybackFailed =>
      'Не удалось остановить воспроизведение. Попробуйте вернуться еще раз.';

  @override
  String get volume => 'Объем';

  @override
  String get brightness => 'Яркость';

  @override
  String rewind(int seconds) {
    return 'Назад на $seconds секунд';
  }

  @override
  String get pause => 'Пауза';

  @override
  String get play => 'Воспроизвести';

  @override
  String forward(int seconds) {
    return 'Вперед на $seconds секунд';
  }

  @override
  String get playbackSpeed => 'Скорость воспроизведения';

  @override
  String get morePlaybackSettings => 'Дополнительные настройки воспроизведения';

  @override
  String get lockControls => 'Блокировка элементов управления';

  @override
  String get playerVolume => 'Громкость проигрывателя';

  @override
  String get playerEmpty => 'Откройте видео, чтобы начать просмотр';

  @override
  String get back => 'Назад';

  @override
  String get playbackFailed =>
      'Не удалось воспроизвести этот файл. Проверьте это или попробуйте другое.';

  @override
  String get boost => 'Временно 2× · Отпустите для восстановления';

  @override
  String get unlockControls => 'Разблокировать элементы управления';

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
    return 'Поиск медиа-информации $done/$total';
  }

  @override
  String watchedMinutes(int minutes) {
    return ' · Просмотрено $minutes мин.';
  }

  @override
  String localResource(String progress) {
    return 'Локальный файл (доступ проверяется при воспроизведении) $progress';
  }

  @override
  String setupResource(String progress) {
    return 'Настройте или включите источник $progress';
  }

  @override
  String removeBindingDescription(int count) {
    return 'Этот источник ссылается на элементы $count. При его удалении удаляются записи файлов, ход воспроизведения и мультимедийная информация для элементов, найденных только здесь. Оригинальные файлы сохраняются.';
  }

  @override
  String disableSourceDescription(int playing, int running) {
    return '$playing играет, запросы $running выполняются. Воспроизведение может завершиться. Этот источник перестает принимать новые запросы. Настройки, избранное и созданные файлы сохраняются.';
  }

  @override
  String deleteSourceDescription(int fileSources, int playing, int running) {
    return 'При этом будут удалены настройки подключения, данные для входа и источники файлов $fileSources с их записями файлов, прогрессом и информацией о мультимедиа. Оригинальные файлы сохраняются. Активное воспроизведение $playing и запросы $running могут завершиться.';
  }

  @override
  String deleteNamedSource(String name) {
    return 'Удалить $name?';
  }

  @override
  String numberedAudioTrack(int id) {
    return 'Аудиодорожка $id';
  }

  @override
  String remainingTime(String time) {
    return '$time осталось';
  }

  @override
  String readSpeed(String speed) {
    return '$speed МБ/с';
  }

  @override
  String get plRemoteBadge => 'Удаленный';

  @override
  String get plRemoteBadgeTip =>
      'Трансляция через удаленный доступ. Использует трафик сервера.';

  @override
  String get notVerified => 'Еще не проверено';

  @override
  String get disabled => 'Отключено';

  @override
  String get pendingApply => 'Ожидается';

  @override
  String get applied => 'Прикладной';

  @override
  String get applyFailed => 'Не удалось подать заявку';

  @override
  String get credentialsMissing => 'Требуется вход';

  @override
  String get credentialsReady => 'Учетные данные сохранены.';

  @override
  String get localSource => 'Локальная папка';

  @override
  String get credentialsUnknown => 'Статус учетных данных неизвестен';

  @override
  String get screenOrientation => 'Ориентация экрана';

  @override
  String get orientationSystem => 'Как в системе';

  @override
  String get orientationPortrait => 'Портрет';

  @override
  String get orientationLandscape => 'Пейзаж';

  @override
  String get videoRotation => 'Ротация видео';

  @override
  String get rotationOriginal => 'Исходное (0°)';

  @override
  String get sourceReady => 'Готово';

  @override
  String get sourceConnectionFailed => 'Соединение не удалось';

  @override
  String get sourceInitialized => 'Готов проверить соединение';

  @override
  String get sourceSaved => 'Сохранено · Еще не проверено';

  @override
  String get credentialsNotRequired => 'Никаких учетных данных не требуется';

  @override
  String get credentialsUnverified => 'Учетные данные сохранены · Не проверены';

  @override
  String get credentialsExpiring =>
      'Срок действия токена истекает в течение 7 дней.';

  @override
  String get credentialsExpired => 'Срок действия токена истек';

  @override
  String get credentialsRejected =>
      'Ошибка аутентификации · Обновить учетные данные';

  @override
  String get credentialsVerified => 'Соединение проверено';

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
    return 'Найдены медиа-файлы $n';
  }

  @override
  String get detailOverview => 'Обзор';

  @override
  String get detailCast => 'В ролях';

  @override
  String get detailDirectors => 'Директор';

  @override
  String seasonLabel(int n) {
    return 'Сезон $n';
  }

  @override
  String episodeLabel(int n) {
    return 'Эпизод $n';
  }

  @override
  String get detailNoEpisodes => 'Серий пока нет.';

  @override
  String get detailExtras => 'Дополнительно';

  @override
  String get metadata => 'Метаданные';

  @override
  String get metadataIdentify => 'Идентификация/реванш';

  @override
  String get metadataImport => 'Импортируйте NFO и иллюстрации из этой папки.';

  @override
  String get metadataRefresh => 'Обновить совпавшие данные';

  @override
  String get metadataSource => 'Источники поля';

  @override
  String get metadataFilename => 'Имя файла';

  @override
  String get metadataQuery => 'Титул или имя';

  @override
  String get metadataYear => 'Год (необязательно)';

  @override
  String get metadataProviderId => 'Идентификатор TMDB (необязательно)';

  @override
  String get metadataLanguage => 'Язык метаданных';

  @override
  String get metadataToken => 'TMDB токен доступа для чтения';

  @override
  String get metadataConfigure => 'Настроить TMDB';

  @override
  String get metadataPrivacy =>
      'Автоматически идентифицирует носитель. На TMDB отправляются только титулы, годы, идентификаторы и язык.';

  @override
  String get metadataSaved => 'Конфигурация TMDB сохранена.';

  @override
  String get metadataCandidates => 'Выбрать работу';

  @override
  String get metadataChooseChildren => 'Выберите сезон и серию';

  @override
  String get metadataConfirm => 'Подтвердить это совпадение';

  @override
  String get metadataKeepLocks =>
      'Заблокированные детали, иллюстрации, ход воспроизведения и медиа-версии сохраняются.';

  @override
  String get metadataOverview => 'Обзор';

  @override
  String get metadataOriginalTitle => 'Оригинальное название';

  @override
  String get metadataGenres => 'Жанры';

  @override
  String get metadataEdit => 'Редактировать и заблокировать детали';

  @override
  String get metadataRestore => 'Использовать автоматическое значение';

  @override
  String get metadataArtwork => 'Выберите произведение искусства';

  @override
  String get metadataArtworkLocked => 'Работа заблокирована';

  @override
  String get metadataReset => 'Сбросить матч';

  @override
  String get metadataResetDescription =>
      'Это удалит импортированные данные и совпадение. Ваши изменения, заблокированные изображения и данные воспроизведения сохраняются.';

  @override
  String get metadataClearCache => 'Очистить кэш иллюстраций';

  @override
  String get metadataBatch => 'Импортировать метаданные библиотеки';

  @override
  String get metadataBatchDone =>
      'Импорт метаданных библиотеки завершен. См. статус каждого элемента.';

  @override
  String get metadataUnmatched => 'Соответствующие метаданные не найдены';

  @override
  String get metadataAwaiting => 'Выберите матч';

  @override
  String get metadataCompleted => 'Метаданные сохранены.';

  @override
  String get metadataCancelled =>
      'Отменено или прервано; сохраненная информация сохраняется';

  @override
  String get metadataBusy => 'Поиск метаданных…';

  @override
  String get metadataNotStarted => 'Не идентифицирован';

  @override
  String get metadataFailed =>
      'Метаданные не удалось прочитать. Существующие носители остаются доступными.';

  @override
  String get metadataConflict =>
      'Данные указывают на разные названия. Выберите подходящий вариант.';

  @override
  String get metadataStale =>
      'Информация изменилась во время поиска. Ищите еще раз.';

  @override
  String get metadataAuth =>
      'Настройте действительный токен доступа для чтения TMDB.';

  @override
  String get metadataOffline =>
      'Сетевой запрос не выполнен. Пожалуйста, повторите попытку при подключении.';

  @override
  String get metadataPermission =>
      'Источник не позволяет прочитать это вложение.';

  @override
  String get metadataRateLimited =>
      'Слишком много запросов TMDB. Повторите попытку позже.';

  @override
  String get metadataMissingSource => 'Исходный файл отсутствует';

  @override
  String get metadataForgetToken => 'Удалить токен TMDB';

  @override
  String get metadataTokenSaved => 'Токен TMDB сохранен на этом устройстве.';

  @override
  String get metadataTokenMissing => 'Токен TMDB не настроен.';

  @override
  String get metadataTokenStatusSaved => 'Сохранено';

  @override
  String get metadataTokenStatusMissing => 'Не установлено';

  @override
  String get metadataSearch => 'Поиск TMDB';

  @override
  String get aiAssistant => 'Ask';

  @override
  String get aiPrivacyNotice =>
      'Ваши сообщения, выбранный контекст и результаты инструментов передаются поставщику модели, который вы настроили.';

  @override
  String get aiWelcome =>
      'Попросите меня найти медиафайл, продолжить просмотр или управлять воспроизведением. Для начала настройте модель.';

  @override
  String get aiYou => 'ты';

  @override
  String get aiToolResult => 'Результат инструмента';

  @override
  String get aiConfirmAction => 'Подтвердите это изменение';

  @override
  String get aiApprove => 'Утвердить';

  @override
  String get aiInputHint => 'Что бы вы хотели посмотреть?';

  @override
  String get aiStop => 'Прекратить генерировать';

  @override
  String get aiSend => 'Отправить';

  @override
  String get aiToolFailed => 'Инструмент не завершен';

  @override
  String get aiConfigureFirst =>
      'В настройках модели введите URL-адрес API, имя модели и ключ API.';

  @override
  String get aiSendFailed =>
      'Не удалось отправить. Проверьте введенную длину и повторите попытку.';

  @override
  String get aiCancelled =>
      'Генерация остановлена. Выполненные действия сохраняются.';

  @override
  String get aiTimeout =>
      'Время запроса истекло. Выполненные действия сохраняются.';

  @override
  String get aiBudgetReached =>
      'Достигнут предел поворота. Завершенные результаты сохраняются.';

  @override
  String get aiProviderFailed =>
      'Запрос модели не выполнен. Проверьте свой ключ API, URL-адрес и модель.';

  @override
  String get aiInterrupted =>
      'Приложение закрылось до того, как это закончилось. Действия больше не будут выполняться.';

  @override
  String aiTokenUsage(int count) {
    return 'Зарегистрированные токены: $count';
  }

  @override
  String get aiModelSettings => 'Настройки модели';

  @override
  String get aiProviderDescription =>
      'OpenAI-совместимый API. Ключи хранятся на этом устройстве.';

  @override
  String get aiEndpoint => 'URL-адрес API';

  @override
  String get aiModel => 'Название модели';

  @override
  String get aiApiKey => 'API-ключ';

  @override
  String get aiKeyRequired => 'Введите ключ API';

  @override
  String get aiKeySaved =>
      'Оставьте поле пустым, чтобы сохранить сохраненный ключ.';

  @override
  String get aiSaveFailed =>
      'Не удалось сохранить. Проверьте конфигурацию и доступ к хранилищу учетных данных.';

  @override
  String aiExecuting(String name) {
    return 'Запуск $name…';
  }

  @override
  String get aiAuthenticationFailed =>
      'Не удалось пройти аутентификацию. Убедитесь, что ваш ключ API и URL-адрес принадлежат одному и тому же поставщику.';

  @override
  String get aiRateLimited =>
      'Достигнут предел скорости провайдера. Повторите попытку позже.';

  @override
  String get aiRequestRateLimited =>
      'Запросы слишком частые. Подождите минуту и ​​повторите попытку.';

  @override
  String get aiDailyQuotaExceeded =>
      'Сегодняшняя бесплатная норма израсходована. Повторите попытку завтра или воспользуйтесь собственной службой моделей в настройках.';

  @override
  String get aiProviderBusy =>
      'Модельная служба занята. Повторите попытку позже.';

  @override
  String get aiProtocolMismatch =>
      'Этот URL-адрес или модель API не поддерживает запрос. Проверьте результаты проверки соединения.';

  @override
  String get aiTextToolCall =>
      'После повторной попытки модель по-прежнему возвращала вызовы инструментов в виде текста. Проверьте, вызывает ли инструмент поддержки модели и API.';

  @override
  String get metadataAutomaticQueued => 'В очереди на идентификацию';

  @override
  String get metadataAutomaticWaitingConfig =>
      'Добавьте действительный токен TMDB, чтобы автоматически находить информацию о мультимедиа. Локальный импорт и воспроизведение NFO по-прежнему доступны.';

  @override
  String get metadataAutomaticRetry => 'Повторить незавершенный поиск';

  @override
  String metadataAutomaticStatus(
    int queued,
    int running,
    int waiting,
    int failed,
  ) {
    return 'Фоновый поиск · $queued в очереди · Проверка $running · $waiting нужен выбор · $failed не удалось';
  }

  @override
  String get fileSources => 'Источники файлов';

  @override
  String get nameFileSource => 'Назовите этот источник файла';

  @override
  String get fileSourceEnable => 'Включить';

  @override
  String get fileSourceDisable => 'Отключить';

  @override
  String get fileSourceDisabled => 'Отключено';

  @override
  String get noFileSources =>
      'Источников файлов пока нет. Добавьте папку для создания своей библиотеки.';

  @override
  String get removeFileSourceConfirm => 'Удалить этот источник файла?';

  @override
  String get libraryEmptyNoMedia =>
      'Носители не найдены. Отсканируйте еще раз или проверьте имена файлов.';

  @override
  String get chooseFolderDescription =>
      'Выберите папку в качестве источника файла. Сканирование добавляет медиафайлы в вашу библиотеку, не загружая их.';

  @override
  String get confirmFolder => 'Используйте эту папку';

  @override
  String get libraryNoFileSources =>
      'Источников файлов пока нет. Добавьте папку к соединению в разделе «Источники».';

  @override
  String get sourceTabConnections => 'Соединения';

  @override
  String get sourceTabFileSources => 'Источники файлов';

  @override
  String get aiNewChat => 'Новый разговор';

  @override
  String get aiChatHistory => 'Разговоры';

  @override
  String get aiShowMedia => 'Показать домашний контент';

  @override
  String get aiExpandChat => 'Развернуть на главной странице';

  @override
  String get aiLatest => 'Вернуться к последнему';

  @override
  String get aiDraftNext =>
      'Отвечаю. Вы можете составить черновик следующего сообщения.';

  @override
  String get aiSuggestMedia => 'Помогите мне найти фильм';

  @override
  String get aiSuggestResume => 'Где я остановился?';

  @override
  String get aiToolPreparing => 'Подготовка';

  @override
  String get aiToolRunning => 'Бег';

  @override
  String get aiToolWaiting => 'Ожидание подтверждения';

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
      'Доступно больше результатов. Ask, чтобы увидеть другую страницу.';

  @override
  String get aiNoResults => 'Нет соответствующих результатов';

  @override
  String get aiUntitledChat => 'Новый разговор';

  @override
  String get aiHistoryEmpty => 'Пока нет разговоров';

  @override
  String get aiReplying => 'Ответ…';

  @override
  String get aiToolSummary => 'Действия и результаты исходят от местных служб';

  @override
  String get aiEarlier => 'Загрузить более ранние сообщения';

  @override
  String get anonymousHelp =>
      'Оставьте имя пользователя и пароль пустыми для анонимного доступа.';

  @override
  String get s3AccessKey => 'Идентификатор ключа доступа';

  @override
  String get s3SecretKey => 'Секретный ключ доступа';

  @override
  String get s3AnonymousHelp => 'Общественные ведра не нуждаются в ключах.';

  @override
  String get s3Region => 'Регион (необязательно, по умолчанию us-east-1)';

  @override
  String get s3PathHint =>
      'Бакет и необязательный префикс, например media/movies';

  @override
  String get remotePathHint =>
      'Например, media/movies; для корневой папки оставьте поле пустым';

  @override
  String get dlnaSearch => 'Поиск в локальной сети';

  @override
  String get dlnaSearching => 'Поиск…';

  @override
  String get dlnaNoDevices =>
      'Медиа-серверы не найдены. URL-адрес описания устройства можно ввести вручную.';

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
  String get serverUnavailable => 'Не могу связаться с этим сервером';

  @override
  String get serverEmpty => 'Здесь пока ничего';

  @override
  String get serverLoadMore => 'Загрузить больше';

  @override
  String get localLibrary => 'Местная библиотека';

  @override
  String get remoteHomeAccess => 'Удаленный доступ к дому';

  @override
  String get remoteProxy => 'Сервис (прокси frpc)';

  @override
  String get remoteNoProxies =>
      'Удаленных услуг нет. Присоединяйтесь к пространству в «Настройки» → «Общее пространство», затем обновите удаленные сервисы.';

  @override
  String remoteProxyMissing(String name) {
    return '$name (отсутствует в настройках приложения)';
  }

  @override
  String get remoteLanAddress => 'HTTPS-адрес парной локальной сети';

  @override
  String get remoteLanFingerprint =>
      'Сертификат обслуживания локальной сети SHA-256';

  @override
  String get remoteLanIdentityHelp =>
      'Подтвердите 64-значный шестнадцатеричный отпечаток пальца через доверенный канал. Сертификат также должен пройти проверку доверия системы.';

  @override
  String get remoteAutomatic =>
      'Автоматически: проверенная локальная сеть, в противном случае удаленно.';

  @override
  String get remoteLocalOnly => 'только локальная сеть';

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
      'Запись разработчика теперь отображается в настройках.';

  @override
  String get developerEntryAlreadyUnlocked =>
      'Запись разработчика уже показана.';

  @override
  String developerUnlockRemaining(int count) {
    return '$count больше нажатий, чтобы отобразить запись разработчика';
  }

  @override
  String get metadataConfigureInSettings =>
      'Добавьте токен доступа на чтение в Настройки → TMDB для поиска.';

  @override
  String get scrapeManagement => 'Импортированная медиа-информация';

  @override
  String get scrapedCount => 'Товары с импортированной информацией';

  @override
  String scrapedCountValue(int count) {
    return '$count предметы';
  }

  @override
  String get scrapeStorage => 'Использовано памяти';

  @override
  String scrapeStorageDetail(String database, String artwork) {
    return 'База данных $database · Кэш изображений $artwork';
  }

  @override
  String get scrapeLoading => 'Расчет…';

  @override
  String get scrapeClear => 'Очистить импортированную информацию о мультимедиа';

  @override
  String get scrapeClearHint =>
      'Удаляет детали TMDB и NFO, а также кэшированные плакаты.';

  @override
  String get scrapeClearTitle =>
      'Очистить импортированную информацию о мультимедиа?';

  @override
  String get scrapeClearDescription =>
      'При этом данные TMDB и NFO, совпадения и загруженные плакаты будут удалены без возможности восстановления. Он сохраняет видеофайлы, ход воспроизведения, данные, предоставленные сервером, и ваши изменения. Автоматический поиск перезапускается, если настроен TMDB.';

  @override
  String get scrapeCleared => 'Импортированная медиаинформация удалена.';

  @override
  String get scrapeClearFailed =>
      'Не удалось очистить. Повторите попытку позже.';

  @override
  String get artworkCacheLimit => 'Ограничение кэша изображений';

  @override
  String get artworkCacheLimitDescription =>
      'Удаляет самые старые загрузки при заполнении. Заблокированные изображения сохраняются.';

  @override
  String get metadataProgressDone => 'Поиск медиа завершен';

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
  String get homeFeatured => 'Рекомендуемые';

  @override
  String get homeHeroDetails => 'Подробности';

  @override
  String get detailResume => 'Продолжить';

  @override
  String detailResumeEpisode(int season, int episode) {
    return 'Резюме S$season · E$episode';
  }

  @override
  String detailPlayEpisode(int season, int episode) {
    return 'Смотреть: сезон $season · серия $episode';
  }

  @override
  String detailMinutesLeft(int n) {
    return '$n осталось минута';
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
    return 'S$season E$episode';
  }

  @override
  String get detailCastAndCrew => 'Актеры и съемочная группа';

  @override
  String get detailGenres => 'Жанры';

  @override
  String get detailCollection => 'Коллекция';

  @override
  String get detailVersions => 'Версии';

  @override
  String get detailViewAll => 'Посмотреть все';

  @override
  String get detailScrollStart => 'Вернуться к началу';

  @override
  String get detailScrollEnd => 'Перейти в конец';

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
    return '$n фильмы';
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
  String get aiGreeting => 'Что бы вы хотели посмотреть сегодня вечером?';

  @override
  String get aiSuggestTonight => 'Посоветуйте фильм на вечер';

  @override
  String get aiSuggestContinue => 'Продолжить то, что я смотрел';

  @override
  String get aiSuggestSciFi =>
      'Какая научная фантастика есть в моей библиотеке?';

  @override
  String get aiTestConnection => 'Тестовое соединение';

  @override
  String get aiCheckingConnection => 'Проверка соединения…';

  @override
  String get aiConnectionOk =>
      'Проверка соединения пройдена (пока не сохранена). Нажмите «Сохранить», чтобы применить.';

  @override
  String get aiConnectionOkNoTools =>
      'Проверка соединения пройдена без поддержки инструмента (пока не сохранена). Нажмите «Сохранить», чтобы применить.';

  @override
  String get aiInvalidSettings =>
      'Введите действительный URL-адрес HTTPS API и название модели.';

  @override
  String get remoteConnectionMode => 'Режим подключения';

  @override
  String get ffmpegSnapshotDebug => 'Отладка моментального снимка FFmpeg';

  @override
  String get ffmpegSnapshotAgain => 'Возьми еще один';

  @override
  String ffmpegSnapshotAt(String time, String duration) {
    return 'Кадр на $time из $duration';
  }

  @override
  String ffmpegSnapshotFailed(String reason) {
    return 'Не удалось сделать снимок ($reason).';
  }

  @override
  String get ffmpegUnavailable => 'Обработка FFmpeg в этой сборке недоступна.';

  @override
  String get asrDebugTitle => 'Отладка звука и субтитров';

  @override
  String get asrChooseEpisode => 'Выберите эпизод';

  @override
  String get asrSectionResource => 'Текущий ресурс';

  @override
  String get asrSectionInput => 'Ввод';

  @override
  String get asrSectionBackend => 'Признание';

  @override
  String get asrSectionActions => 'Действия';

  @override
  String get asrSectionStatus => 'Статус';

  @override
  String get asrSectionAudio => 'Аудио результат';

  @override
  String get asrSectionSubtitles => 'Субтитры';

  @override
  String get asrSectionDebug => 'Информация об отладке';

  @override
  String get asrTitle => 'Название';

  @override
  String get asrEpisode => 'Эпизод';

  @override
  String get asrVersion => 'Версия';

  @override
  String get asrDuration => 'Продолжительность';

  @override
  String get asrUnknown => 'Неизвестно';

  @override
  String get asrStart => 'Начало (с или мм:сс)';

  @override
  String get asrEnd => 'Конец (с или мм:сс)';

  @override
  String get asrWhole => 'Весь эпизод';

  @override
  String get asrRangeHint =>
      'Выбраны первые 60 секунд. Выберите «Весь эпизод», чтобы обработать все.';

  @override
  String get asrWholeUnavailable =>
      'Продолжительность неизвестна. Выберите диапазон для обработки.';

  @override
  String get asrRangeInvalid =>
      'Выберите время окончания после начала и в пределах продолжительности видео.';

  @override
  String asrChannels(int n) {
    return '$n ч';
  }

  @override
  String get asrNotDecodable => 'не декодируемый';

  @override
  String get asrEmbedded => 'На устройстве';

  @override
  String get asrHttp => 'HTTP-сервис';

  @override
  String get asrNoBackends => 'Настройте службу или модель распознавания.';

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
  String get asrExtractOnly => 'Извлекать только аудио';

  @override
  String get asrExtractAndTranscribe => 'Извлеките аудио и создайте субтитры';

  @override
  String get asrStagePreparing => 'Подготовка медиафайла';

  @override
  String get asrStageExtracting => 'Извлечение аудио';

  @override
  String get asrStageUploading => 'Загрузка';

  @override
  String get asrStageQueued => 'В очереди';

  @override
  String get asrStageTranscribing => 'Транскрипция речи';

  @override
  String get asrStageFormatting => 'Создание субтитров';

  @override
  String get asrCancelling => 'Отмена…';

  @override
  String get asrCancelled => 'Отменено';

  @override
  String get asrSucceeded => 'Закончено';

  @override
  String asrFailed(String reason) {
    return 'Не удалось: $reason';
  }

  @override
  String get asrAudioTrack => 'Трек';

  @override
  String get asrAudioFormat => 'Формат';

  @override
  String get asrAudioSize => 'Размер';

  @override
  String get asrAudioReused =>
      'Использование аудио из соответствующего извлечения';

  @override
  String get asrNoSpeech => 'В этом диапазоне речь не распознается.';

  @override
  String get asrWholeResult => 'Весь эпизод';

  @override
  String asrPartialResult(String start, String end) {
    return 'Выбранный диапазон: $start – $end.';
  }

  @override
  String get asrSave => 'Сохранить субтитры';

  @override
  String get asrExport => 'Экспортировать…';

  @override
  String get asrExported => 'Экспортировано.';

  @override
  String get asrSaved =>
      'Сохранено. Найдите «Распознанный» в списке субтитров.';

  @override
  String get asrSavedPartial =>
      'Сохранил этот диапазон. Найдите «Распознанный» в списке субтитров.';

  @override
  String get asrSaveHint =>
      'Сохраните перед выходом, чтобы сохранить новый субтитр. Существующие субтитры и воспроизведение остаются прежними.';

  @override
  String get asrTaskId => 'Идентификатор задачи';

  @override
  String get asrBackendLabel => 'Бэкэнд';

  @override
  String get asrModel => 'Модель';

  @override
  String get asrEngine => 'Двигатель';

  @override
  String get asrLanguage => 'Язык (auto / zh / en / ru…)';

  @override
  String get asrRemoteJob => 'Удаленная работа';

  @override
  String get asrError => 'Ошибка';

  @override
  String get asrContinue => 'Продолжить';

  @override
  String get asrWholeTitle => 'Обработать полное видео?';

  @override
  String asrWholeBody(String duration, String size) {
    return 'Длительность $duration, около $size звука. Это может занять некоторое время.';
  }

  @override
  String get asrUploadTitle => 'Загрузить аудио в службу распознавания?';

  @override
  String asrUploadBody(String host, String range, String insecure) {
    return 'Аудио $range будет загружено в $host. $insecure';
  }

  @override
  String get asrUploadInsecure =>
      'Эта служба использует HTTP, поэтому ваш звук передается в незашифрованном виде.';

  @override
  String get asrUploadAllow => 'Разрешить загрузку';

  @override
  String get asrUploadAuthorized => 'загрузка разрешена';

  @override
  String get asrErrorNoAudio => 'В этом файле нет звуковой дорожки.';

  @override
  String get asrErrorDurationUnknown => 'Продолжительность неизвестна.';

  @override
  String get asrErrorModelMissing => 'Модель не установлена.';

  @override
  String get asrErrorEngineUnavailable =>
      'Распознавание на устройстве здесь недоступно.';

  @override
  String get asrErrorUnreachable => 'Не удалось дозвониться до сервиса.';

  @override
  String get asrErrorUnauthorized =>
      'Службе не удалось войти в систему. Проверьте свой токен доступа.';

  @override
  String get asrErrorUploadConsent => 'Загрузка в этот сервис не разрешена.';

  @override
  String get asrErrorTls => 'Сертификат обслуживания не удалось проверить.';

  @override
  String get asrErrorRemoteStream =>
      'Этот источник пока нельзя прочитать локально.';

  @override
  String get asrErrorTrackChanged =>
      'Файл изменился. Снова выберите звуковую дорожку.';

  @override
  String get asrSettingsTitle => 'Распознавание речи';

  @override
  String get asrModelFooter =>
      'Загрузите модель, чтобы использовать ее. OpenPlayX сначала проверяет файл.';

  @override
  String get asrModelDownload => 'Скачать';

  @override
  String asrModelDownloading(String done, String total) {
    return 'Скачивание $done / $total';
  }

  @override
  String get asrModelDownloadFailed =>
      'Загрузка не удалась или файл не прошел проверку.';

  @override
  String get asrModelImport => 'Импортировать файл модели…';

  @override
  String get asrModelImportRejected =>
      'Неизвестный файл модели. Проверьте размер или контрольную сумму.';

  @override
  String get asrModelInstalled => 'Установлено';

  @override
  String get asrModelInUse => 'Установлен · используется';

  @override
  String get asrModelNotInstalled => 'Не установлено';

  @override
  String get asrModelUse => 'Использование';

  @override
  String get asrModelRemove => 'Удалить';

  @override
  String get asrServicesTitle => 'Услуги распознавания';

  @override
  String get asrAddService => 'Добавить HTTP-сервис';

  @override
  String get asrEditService => 'Редактировать услугу';

  @override
  String get asrRemoveService => 'Удалить';

  @override
  String get asrServicePrivacy =>
      'Загружает аудио с вашего разрешения; исключает видеоссылки и учетные данные NAS.';

  @override
  String get asrServiceName => 'Имя';

  @override
  String get asrServiceUrl => 'URL-адрес службы';

  @override
  String get asrServiceToken => 'Токен доступа';

  @override
  String get asrServiceUrlInvalid =>
      'Введите URL-адрес https:// без учетных данных (http:// только если это разрешено ниже).';

  @override
  String get asrServiceInvalid => 'Проверьте модель и язык.';

  @override
  String get asrAllowHttp => 'Разрешить простой HTTP (только локальная сеть)';

  @override
  String get asrAllowHttpHint =>
      'Звук будет передаваться в незашифрованном виде. Проверка сертификатов HTTPS никогда не отключается.';

  @override
  String get asrInstallModel => 'Установить или выбрать модель';

  @override
  String get asrRecheck => 'Проверьте еще раз';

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
  String get recognizedSubtitleBadge => 'Признанный';

  @override
  String recognizedSubtitleTitle(String time) {
    return 'Сохранено: $time';
  }

  @override
  String recognizedSubtitlePartial(String start, String end) {
    return 'Частичный $start – $end';
  }

  @override
  String get recognizedSubtitleFull => 'Весь эпизод';

  @override
  String get addSourceConnection => 'Добавить соединение';

  @override
  String get sourcesDescription =>
      'Подключите сервер, облачный диск или папку.';

  @override
  String sourceActions(String name) {
    return 'Действия для $name';
  }

  @override
  String get browseSourceFiles => 'Просмотр файлов';

  @override
  String get sourceAwaitingVerification => 'Ожидает подтверждения';

  @override
  String sourceFileCount(int count) {
    return 'Исходники файлов $count';
  }

  @override
  String get sourceRootFolder => 'Корневая папка';

  @override
  String get rescanFileSource => 'Повторное сканирование';

  @override
  String plAbASet(String time) {
    return 'Набор на $time';
  }

  @override
  String get plAbClear => 'Очистить петлю A-B';

  @override
  String get plAbCleared => 'Петля A-B очищена';

  @override
  String get plAbLoop => 'Петля А-Б';

  @override
  String plAbLooping(String a, String b) {
    return 'Цикл $a – $b';
  }

  @override
  String get plAbSetA => 'Установите точку А';

  @override
  String get plAbSetB => 'Заданная точка Б';

  @override
  String get plAdvancedTools => 'Ряд расширенных инструментов';

  @override
  String get plAspectDefault => 'По умолчанию';

  @override
  String get plAspectRatio => 'Соотношение сторон';

  @override
  String get plAudioDelay => 'Задержка звука';

  @override
  String plBoosting(String speed) {
    return '$speed перемотка вперед · отпустить для восстановления';
  }

  @override
  String get plDelayHint =>
      'Положительные значения воспроизводят звук или субтитры позже.';

  @override
  String get plExitFullscreen => 'Выйти из полноэкранного режима';

  @override
  String get plFaster => 'Быстрее';

  @override
  String get plFitBest => 'Лучше всего подходит';

  @override
  String get plFitFill => 'Заполнить';

  @override
  String get plFitMode => 'Размер изображения';

  @override
  String get plFitOriginal => 'Исходный размер';

  @override
  String get plFullscreen => 'Полный экран';

  @override
  String get plGo => 'Иди';

  @override
  String get plInfo => 'Информация';

  @override
  String get plInfoDuration => 'Продолжительность';

  @override
  String get plInfoResolution => 'Разрешение';

  @override
  String get plInfoTitle => 'Название';

  @override
  String get plJumpBackMedium => 'Назад на 1 минуту';

  @override
  String get plJumpExtraShort => 'Прыжок на 3 секунды';

  @override
  String get plJumpForwardMedium => 'Вперед на 1 минуту';

  @override
  String get plJumpLong => 'Прыжок 5 минут';

  @override
  String plJumpSeconds(String seconds) {
    return '$seconds с';
  }

  @override
  String get plJumpToTime => 'Перейти ко времени';

  @override
  String get plJumpToTimeInvalid =>
      'Введите время, например 1:23:45 или 12:30.';

  @override
  String get plLoadSubtitle => 'Загрузить файл субтитров…';

  @override
  String get plLockShort => 'Блокировка';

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
  String get plMenuView => 'Посмотреть';

  @override
  String get plMute => 'Отключить звук';

  @override
  String get plMuted => 'Без звука';

  @override
  String get plNextAudioTrack => 'Следующая аудиодорожка';

  @override
  String get plNextSubtitle => 'Следующий субтитр';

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
      'Не удалось изменить инверсию цвета видео.';

  @override
  String get plRepeatMode => 'Повторить';

  @override
  String get plRepeatOff => 'Нет повтора';

  @override
  String get plRepeatOne => 'Повторить этот пункт';

  @override
  String get plReset => 'Сброс';

  @override
  String get plSettingsAndEffects => 'Настройки и эффекты';

  @override
  String get plShortcuts => 'Сочетания клавиш';

  @override
  String plShortcutJump(String time) {
    return 'Переход $time';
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
  String get plSleepEndOfItem => 'Конец элемента';

  @override
  String get plSleepFinished => 'Таймер сна приостановил воспроизведение';

  @override
  String plSleepMinutes(int minutes) {
    return '$minutes минут';
  }

  @override
  String get plSleepOff => 'Выкл.';

  @override
  String get plSleepShort => 'Спать';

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
    return 'Снимок сохранен: $path.';
  }

  @override
  String get plSpeedShort => 'Скорость';

  @override
  String get plStatistics => 'Статистика';

  @override
  String get plStatsAudio => 'Звук воспроизводится/пропадает';

  @override
  String get plStatsDemux => 'Битрейт демультиплексора';

  @override
  String get plStatsDecoding => 'Декодирование видео';

  @override
  String get plDecodingHardware => 'Аппаратное обеспечение';

  @override
  String get plDecodingSoftware => 'Программное обеспечение';

  @override
  String get plDecodingUnknown => 'Неизвестно';

  @override
  String get plStatsFrames => 'Показанные/потерянные кадры';

  @override
  String get plStatsInput => 'Входной битрейт';

  @override
  String get plStatsOverlay => 'Наложение статистики';

  @override
  String get plStatsRead => 'Скорость чтения';

  @override
  String get plStop => 'Стоп';

  @override
  String get plSubtitleDelay => 'Задержка субтитров';

  @override
  String get plSync => 'Синхронизировать';

  @override
  String get plTimeTooltip =>
      'Щелчок: всего/оставшееся · Двойной щелчок: переход ко времени';

  @override
  String get plToggleControls => 'Показать/скрыть элементы управления';

  @override
  String get plToggleSubtitles => 'Субтитры вкл/выкл';

  @override
  String get plTrackAudio => 'Аудио';

  @override
  String get plTracks => 'Аудио и субтитры';

  @override
  String get plTracksShort => 'Треки';

  @override
  String get plTrackSubtitle => 'Субтитры';

  @override
  String get plTrackVideo => 'Видео';

  @override
  String get plUnsupported => 'Недоступно для этого игрока';

  @override
  String get plZoom => 'Увеличить';

  @override
  String get plZoomOriginal => 'Оригинал';

  @override
  String get plMenuPlaybackControl => 'Элементы управления воспроизведением';

  @override
  String plBoostingShort(String speed) {
    return '$speed перемотка вперед';
  }

  @override
  String get plSeekWaiting => 'Переход…';

  @override
  String get plSeekBuffering => 'Буферизация…';

  @override
  String get plSeekFailed => 'Не удалось перейти';

  @override
  String get plSeekTimedOut => 'Время перехода истекло';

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
    return 'Скорость заблокирована на уровне $speed.';
  }

  @override
  String get plExternalSubtitleShort => '+ Внешний';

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
      'Вставьте конфигурацию приложения, экспортированную Relay. Оно вступает в силу сразу после импорта.';

  @override
  String get remoteImportPlaceholder => 'Конфигурация приложения JSON';

  @override
  String get remoteImport => 'Импорт';

  @override
  String get remoteImporting => 'Импорт…';

  @override
  String get remoteImported => 'Импортировано и применено.';

  @override
  String get remoteClearConfirmTitle => 'Очистить удаленную конфигурацию?';

  @override
  String get remoteClearConfirmMessage =>
      'Удаляет удаленную конфигурацию и учетные данные с этого устройства. Импортируйте еще раз, чтобы восстановить удаленный доступ.';

  @override
  String get remoteClear => 'Очистить';

  @override
  String get remoteClearing => 'Очистка…';

  @override
  String get remoteCleared => 'Удаленная конфигурация удалена.';

  @override
  String get remoteNotImported => 'Еще не импортировано';

  @override
  String get remoteNotImportedHint =>
      'Нажмите «Импортировать», чтобы добавить удаленную конфигурацию.';

  @override
  String get remoteServerName => 'Имя сервера';

  @override
  String get remoteCredentials => 'Полномочия';

  @override
  String get remoteCredentialsSecure =>
      'Сохранено в безопасном хранилище системы.';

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
  String get remoteConnectionDetails => 'Детали подключения';

  @override
  String get remoteRelayServer => 'Relay сервер';

  @override
  String get remoteRelayFooter =>
      'Все приложение разделяет эту связь. Учетные данные хранятся в безопасном хранилище системы.';

  @override
  String get remoteAvailableServices => 'Доступные услуги';

  @override
  String get remoteAvailableServicesFooter =>
      'Услуги предоставляются действующим Space. Выберите один в разделе «Редактировать источник» → «Домашний удаленный доступ».';

  @override
  String get remoteNeedsAttention => 'Требует внимания';

  @override
  String get remoteSourceProxyMissing =>
      'Эта услуга недоступна удаленно в этом пространстве.';

  @override
  String get statusConfigured => 'Настроен';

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
      'Добавляемые вами автономные или облачные сервисы';

  @override
  String get plgGroupBuiltInDescription =>
      'Поставляется вместе с приложением, все открыто по умолчанию.';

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
      'Введите адрес и токен для автоматического обнаружения и настройки службы.';

  @override
  String get plgExternalEmpty => 'Внешних сервисов пока нет';

  @override
  String get extConfigureTitle => 'Настройка внешних возможностей';

  @override
  String plgBuiltInHint(int count) {
    return '$count встроенные возможности. Встроенная поддержка означает, что это приложение предоставляет такие возможности; удаленные источники по-прежнему нуждаются в проверке соединения.';
  }

  @override
  String plgShowUnconfigured(int count) {
    return 'Показать $count не настроено';
  }

  @override
  String get plgHideUnconfigured => 'Скрыть не настроено';

  @override
  String get plgNoneConfigured => 'Еще ничего не настроено';

  @override
  String plgGroupEmpty(String group) {
    return '$group пока нет';
  }

  @override
  String get plgNoAssistant => 'Эта сборка не включает помощника AI.';

  @override
  String get plgSelectForDetail => 'Выберите товар, чтобы увидеть подробности';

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
      'Новые вызовы сразу блокируются. Настройки экземпляра, сгенерированные субтитры и история сохраняются.';

  @override
  String plgImpactPlaying(int count) {
    return 'Сеансы воспроизведения $count продолжаются до тех пор, пока воспроизведение не закончится, затем разрываются их соединения.';
  }

  @override
  String plgImpactRunning(int count) {
    return 'Выполняемые запросы $count освобождаются после завершения.';
  }

  @override
  String plgImpactInstances(String instances) {
    return 'Затронутые экземпляры: $instances.';
  }

  @override
  String get actionFailedRetry =>
      'Что-то пошло не так. Пожалуйста, попробуйте еще раз.';

  @override
  String get plgUnavailableReason => 'Почему он недоступен';

  @override
  String get plgSwitch => 'Плагин-переключатель';

  @override
  String get plgSwitchOn => 'Прием новых звонков';

  @override
  String get plgSwitchOff =>
      'Новые вызовы блокируются; настройки экземпляра сохраняются';

  @override
  String get plgLocation => 'Бежит где';

  @override
  String get plgLocationDevice => 'Работает на этом устройстве';

  @override
  String get plgLocationNetwork =>
      'Приложение подключается с этого устройства к настроенному вами хранилищу.';

  @override
  String get plgLocationSelfHosted =>
      'Приложение запускает адаптер на этом устройстве; работа происходит на настроенном вами сервере';

  @override
  String get plgLocationCloudApi =>
      'Приложение вызывает облачный API с этого устройства.';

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
    return 'Соединения ($count)';
  }

  @override
  String plgInstanceBusy(int playing, int running) {
    return 'Используется: $playing играет · $running запросы';
  }

  @override
  String get plgNoInstances => 'Нет соединений';

  @override
  String get plgOpenSettings => 'Открыть настройки';

  @override
  String get plgManageSources => 'Управление подключениями';

  @override
  String get plgRuntime => 'Статус и диагностика';

  @override
  String plgRevisions(String saved, String applied) {
    return 'Сохраненная версия $saved · Действует $applied';
  }

  @override
  String get plgNotApplied => 'еще нет';

  @override
  String get plgPendingApply =>
      'Ожидаются новые настройки; старая версия по-прежнему обслуживает текущие вызовы';

  @override
  String plgActivity(int playing, int running) {
    return 'Активное воспроизведение $playing · Выполнение запросов $running';
  }

  @override
  String plgLastError(String code) {
    return 'Последняя ошибка: $code';
  }

  @override
  String get plgRefreshStatus => 'Обновить статус';

  @override
  String get plgCopyDiagnostics => 'Копировать отредактированную диагностику';

  @override
  String get plgCopyDiagnosticsHint =>
      'Никаких адресов, учетных записей, путей или ключей';

  @override
  String get plgDiagnosticsCopied => 'Диагностика скопирована';

  @override
  String get extConnectionOk => 'Соединение в порядке';

  @override
  String extRemoveConfirmTitle(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get extRemoveConfirmMessage =>
      'Это удалит адрес и токен из приложения. Данные сервера остаются такими, какие они есть.';

  @override
  String get extNeedsRecheck => 'Обновите инструменты, чтобы использовать это';

  @override
  String extToolAiUnavailable(String problem) {
    return 'Недоступно для ИИ: $problem';
  }

  @override
  String get extToolNeedsConfirm => 'Сначала просит подтверждение';

  @override
  String get extAiServiceUnavailable =>
      'Сервис недоступен, поэтому ИИ сейчас не может к нему позвонить.';

  @override
  String get extAiNeedsRecheck =>
      'Выберите «Обновить инструменты», чтобы загрузить сведения об инструменте.';

  @override
  String extAiSummary(int usable, int total) {
    return 'ИИ может использовать инструменты $usable из $total. Сначала вы подтвердите любые изменения.';
  }

  @override
  String get extRemoved => 'Эта внешняя возможность была удалена';

  @override
  String extVersion(String version) {
    return 'Версия $version';
  }

  @override
  String get extAiCalls => 'AI звонит';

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
  String get extConnecting => 'Подключение и обнаружение…';

  @override
  String extAdded(String name) {
    return 'Добавлен «$name»';
  }

  @override
  String get extConfigureFooter =>
      'Введите адрес службы и токен. Приложение использует MCP для поиска инструментов службы.';

  @override
  String get extOfficialProviders => 'Официальные поставщики';

  @override
  String get extOfficialTvmaze =>
      'Ищите телешоу и предстоящие эпизоды. Запросы направляются непосредственно в TVmaze.';

  @override
  String get extOfficialAnilist =>
      'Найдите общедоступную информацию об аниме. Запросы идут напрямую в AniList.';

  @override
  String get extOfficialTavily =>
      'Выполняйте поиск в Интернете, используя собственный ключ и квоту Tavily.';

  @override
  String get extOfficialEnable => 'Включить';

  @override
  String get extOfficialConnectTavily => 'Подключить Тавили';

  @override
  String get extOfficialGetKey => 'Получить ключ API';

  @override
  String get extOfficialKey => 'Ключ API Тавили';

  @override
  String get extOfficialKeyNotice =>
      'OpenPlayX сохраняет ключ API только для текущего сеанса приложения. Введите его еще раз после выхода из приложения. Проверка запускает один поиск Tavily и может использовать кредиты вашего аккаунта.';

  @override
  String get tavilyGetKeyStep => '1. Получите API-ключ Tavily.';

  @override
  String get tavilyGetKeyStepHint =>
      'Войдите в панель управления Tavily и скопируйте свой ключ API.';

  @override
  String get tavilyConnectStep => '2. Вставляем ключ и подключаемся';

  @override
  String get tavilyConnectStepHint =>
      'Вставьте ключ в поле выше, затем выберите «Проверить и подключиться».';

  @override
  String get extOfficialVerify => 'Проверьте и подключитесь';

  @override
  String get extOfficialQuota =>
      'Служба достигла предела запросов или квоты. Повторите попытку позже.';

  @override
  String get extOfficialUpdateKey => 'Обновить ключ API';

  @override
  String get extOfficialEnableTvmaze => 'Включить TVmaze';

  @override
  String get extOfficialEnableAnilist => 'Включить Анилист';

  @override
  String get extOfficialSearchTvmaze => 'Поиск в TVmaze';

  @override
  String get extOfficialSearchAnilist => 'Поиск в Анилисте';

  @override
  String get extOfficialSearchTavily => 'Поиск в Тавили';

  @override
  String get extPresets => 'Входит в комплект OpenPlayX';

  @override
  String get extPresetHint =>
      'Нажмите, чтобы добавить. Никакой адрес или токен не нужны.';

  @override
  String get extServiceAddress => 'Адрес обслуживания';

  @override
  String get extAccessToken => 'Токен доступа';

  @override
  String get extNameOptional => 'Имя (необязательно)';

  @override
  String get extDetected => 'Обнаружено';

  @override
  String get extTools => 'Инструменты';

  @override
  String get extConnect => 'Подключайтесь и обнаруживайте';

  @override
  String get scanStatusPending => 'Не сканируется';

  @override
  String get scanStatusScanning => 'Сканирование';

  @override
  String get scanStatusDone => 'Сканирование завершено';

  @override
  String get scanStatusFailed => 'Сканирование не удалось';

  @override
  String get scanStatusInterrupted => 'Сканирование прервано';

  @override
  String get scanRescanHint => 'Пожалуйста, отсканируйте еще раз';

  @override
  String get libraryDbTooNew =>
      'Библиотека создана более новой версии. Пожалуйста, обновите приложение.';

  @override
  String get errConfigUnknownFields =>
      'Конфигурация содержит неизвестные поля; оригинал необходимо сохранить.';

  @override
  String get errRemoteKinds =>
      'Удаленный доступ в настоящее время поддерживает Jellyfin, Emby, Plex и SMB.';

  @override
  String get errRemoteProtocolMismatch =>
      'Протокол удаленного обслуживания не соответствует; SMB в настоящее время поддерживает только удаленный режим.';

  @override
  String get errConfigVersionNoOverwrite =>
      'Несовместимая версия конфигурации; его нельзя перезаписать.';

  @override
  String get errAddressRequired => 'Пожалуйста, введите адрес.';

  @override
  String get errTimeoutConcurrency =>
      'Тайм-аут запроса должен составлять 1–120 секунд, а параллелизм — 1–8.';

  @override
  String get errScopeCount =>
      'Установите хотя бы одну область доступа; не более 100 областей действия и 100 исключений.';

  @override
  String get errScopeRelative =>
      'Области действия и исключения должны быть относительными путями внутри корня; .. и абсолютные пути не допускаются.';

  @override
  String get errBrowseModeUnsupported =>
      'Этот плагин не поддерживает этот режим просмотра.';

  @override
  String get errNoSearchIndex =>
      'Этот плагин пока не обеспечивает поиск или фоновую индексацию.';

  @override
  String get errLibraryNoDirPolicy =>
      'Источники библиотеки пока не поддерживают политики папок.';

  @override
  String get errChooseLocalFolder => 'Пожалуйста, выберите локальную папку.';

  @override
  String get errAddressRelativeSegments =>
      'Адрес не может содержать сегменты относительного пути.';

  @override
  String get errInvalidServerAddress =>
      'Введите действительный адрес сервера; поместите учетные данные в свои поля.';

  @override
  String get errSmbAddressFormat =>
      'SMB использует стандартный порт 445: smb://host/share/optional-folder.';

  @override
  String errUserIdRequired(String kind) {
    return 'Пожалуйста, введите идентификатор пользователя $kind.';
  }

  @override
  String get errSftpUsernameRequired =>
      'Пожалуйста, введите имя пользователя SFTP.';

  @override
  String get errServerAddressRequired => 'Пожалуйста, введите адрес сервера.';

  @override
  String get errInvalidHost =>
      'Введите действительный IP-адрес, имя хоста или адрес сервера.';

  @override
  String get errPortRange => 'Порт должен быть 1–65535.';

  @override
  String get errSmbPort =>
      'Поддерживается только стандартный порт SMB 445. Используйте адрес без специального порта, например. 192.168.1.10 или smb://192.168.1.10/Фильмы.';

  @override
  String get errPathDots => 'Путь не может содержать «.» или \"..\".';

  @override
  String get errSignInFailed =>
      'Не удалось войти в систему. Проверьте учетную запись и пароль или авторизуйтесь еще раз.';

  @override
  String get errAddressRedirected =>
      'Адрес перенаправляется. Введите фактическую точку входа на сервер.';

  @override
  String get errCannotConnectService =>
      'Невозможно подключиться к сервису. Проверьте адрес и сеть.';

  @override
  String get errConnectTimeout =>
      'Время подключения истекло. Пожалуйста, попробуйте еще раз.';

  @override
  String errKindUsernameRequired(String kind) {
    return 'Пожалуйста, введите имя пользователя $kind.';
  }

  @override
  String get errNoValidSignIn =>
      'Сервер не вернул действительный результат входа.';

  @override
  String get errPlexSessionExpired =>
      'Срок действия вашего входа истек. Пожалуйста, войдите в Plex еще раз.';

  @override
  String get errPlexServerUnreachable =>
      'Невозможно подключиться к этому серверу Plex. Убедитесь, что он онлайн.';

  @override
  String errDlnaHttp(int status) {
    return 'Запрос устройства DLNA не выполнен (HTTP $status).';
  }

  @override
  String get errDlnaForeignHost =>
      'Устройство DLNA вернуло адрес на другом хосте.';

  @override
  String get errDlnaNotMediaServer =>
      'Это устройство не является медиасервером (без службы каталогов контента).';

  @override
  String get errChooseFolder => 'Пожалуйста, выберите папку.';

  @override
  String get untitled => 'Без названия';

  @override
  String get errChooseVideoOrAudio =>
      'Пожалуйста, выберите видео или аудио элемент.';

  @override
  String get errNoPlayableAddress =>
      'У этого предмета нет воспроизводимого адреса.';

  @override
  String get plexPartMedia => 'Медиафайлы';

  @override
  String get errPathOutsideRoot =>
      'Путь находится за пределами настроенного корня.';

  @override
  String get errOutsideScope =>
      'Эта папка находится за пределами области, к которой может получить доступ это соединение.';

  @override
  String get errAttachmentTooLarge => 'Приложение слишком большое';

  @override
  String errServiceAccessDenied(String service, int status) {
    return '$service запрещен доступ (HTTP $status). Проверьте имя пользователя и пароль.';
  }

  @override
  String get errFileNotFound => 'Файл или папка не существует.';

  @override
  String errServiceRequestFailed(String service, int status) {
    return 'Запрос $service не выполнен (HTTP $status).';
  }

  @override
  String get errFtpRefused => 'Сервер FTP отказал в соединении.';

  @override
  String get errFtpLogin =>
      'Не удалось войти в систему FTP. Проверьте имя пользователя и пароль.';

  @override
  String get errFtpNoBinary => 'Сервер FTP не поддерживает двоичную передачу.';

  @override
  String get errPathChars => 'Путь содержит неподдерживаемые символы.';

  @override
  String get errFtpNoPassive => 'Сервер FTP не поддерживает пассивный режим.';

  @override
  String get errFolderNotFoundOrDenied =>
      'Папка не существует или у вас нет доступа.';

  @override
  String get errFtpList => 'FTP не смог просмотреть папку.';

  @override
  String get errFtpNoResume =>
      'Сервер FTP не поддерживает возобновление, поэтому поиск недоступен.';

  @override
  String get errFtpRead => 'Невозможно прочитать этот файл FTP.';

  @override
  String get errFtpNoSize =>
      'Сервер FTP не сообщил размер файла, поэтому воспроизвести его невозможно.';

  @override
  String get errSftpLogin =>
      'Не удалось войти в систему SFTP. Проверьте имя пользователя и пароль.';

  @override
  String get errSftpDisabled => 'SFTP не включен на сервере.';

  @override
  String get errPathDenied => 'Нет разрешения на доступ к этому пути.';

  @override
  String get errSftpRequest => 'Запрос SFTP не выполнен.';

  @override
  String get errSftpConnect => 'Соединение SFTP не удалось.';

  @override
  String get errSftpPlay => 'Невозможно воспроизвести этот файл SFTP.';

  @override
  String get errChooseFile => 'Пожалуйста, выберите файл.';

  @override
  String get errConnectionClosed => 'Соединение закрыто.';

  @override
  String get errUnsafeResourceUrl =>
      'Медиа-служба вернула небезопасный адрес ресурса.';

  @override
  String errMediaServerHttp(int status) {
    return 'Запрос службы мультимедиа не выполнен (HTTP $status). Проверьте адрес и учетные данные.';
  }

  @override
  String get errServerArtworkUnavailable => 'Обложка сервера недоступна';

  @override
  String get errImageTooLarge => 'Изображение слишком большое';

  @override
  String get errNoPlayableVersion =>
      'На этом носителе нет воспроизводимой версии.';

  @override
  String get errReselectVersion =>
      'Вернитесь в библиотеку и снова выберите версию.';

  @override
  String get errServerIdentityMismatch =>
      'Идентификатор элемента сервера не совпадает';

  @override
  String plexPartLabel(int index, String container) {
    return 'Файл $index · $container';
  }

  @override
  String get errNoPlayableFile =>
      'На этом носителе нет воспроизводимого файла.';

  @override
  String get errMultiPartUnsupported =>
      'Этот носитель имеет несколько версий или частей, которые пока невозможно воспроизвести напрямую.';

  @override
  String get errMetadataNotThisServer =>
      'Запрос метаданных не принадлежит этому экземпляру сервера.';

  @override
  String get errArtworkNotThisServer =>
      'Изображение не принадлежит этому экземпляру сервера.';

  @override
  String get srcFieldFolder => 'Папка';

  @override
  String get srcFieldWorkgroup => 'Рабочая группа (необязательно)';

  @override
  String get srcFieldRegion => 'Регион (необязательно)';

  @override
  String srcFieldRequired(String field) {
    return 'Пожалуйста, введите $field.';
  }

  @override
  String get errResourceNotThisSource =>
      'Ресурс не принадлежит данному медиаисточнику.';

  @override
  String get errOutsideAuthorizedFolder =>
      'Файл находится за пределами авторизованной папки.';

  @override
  String get errOutsideSmbShare =>
      'Путь находится за пределами настроенного общего ресурса SMB.';

  @override
  String get errSmbListShares =>
      'Невозможно прочитать список общего доступа. Введите путь к общей папке в разделе «Дополнительно» и повторите попытку.';

  @override
  String get errSmbPlay => 'Невозможно воспроизвести этот файл SMB.';

  @override
  String get errAttachmentNotFound => 'Вложение не найдено';

  @override
  String get errInvalidFileName => 'Неверное имя файла.';

  @override
  String get errUnknownWriteShare =>
      'Невозможно определить, в какую общую папку выполнять запись.';

  @override
  String get errOpenPlayXFolderBlocked =>
      'В общей папке существует файл с таким же именем, поэтому папку OpenPlayX создать невозможно.';

  @override
  String get errTooManySameName =>
      'Слишком много файлов с одинаковым именем. Сначала наведите порядок в папке OpenPlayX.';

  @override
  String get errTempNameConflict =>
      'Конфликт имен временных файлов. Пожалуйста, попробуйте еще раз.';

  @override
  String get errUploadIncomplete =>
      'Загрузка была неполной; временный файл был удален.';

  @override
  String get errSmbWrite =>
      'Запись в SMB не удалась. Убедитесь, что учетная запись может писать в этот общий ресурс.';

  @override
  String get errAttachmentTypeOrLimit =>
      'Неподдерживаемый тип вложения или ограничение на чтение.';

  @override
  String get errSourceMissing =>
      'Источник мультимедиа не существует или его конфигурация несовместима.';

  @override
  String get errSourceKindChange =>
      'Тип источника нельзя изменить во время редактирования.';

  @override
  String get errTokenRequired => 'Пожалуйста, введите токен доступа.';

  @override
  String get srcStatusDisabled => 'Отключено';

  @override
  String get srcStatusReady => 'Готово';

  @override
  String get srcStatusFailed => 'Соединение не удалось';

  @override
  String get srcStatusInitialized => 'Готов проверить соединение';

  @override
  String get srcStatusSaved => 'Сохранено · Еще не проверено';

  @override
  String get errArtworkCacheLimit => 'Неподдерживаемый лимит кэша изображений.';

  @override
  String get errExtensions =>
      'Расширения файлов могут содержать только буквы, цифры, - и +, до 256.';

  @override
  String get errSourceDisabled =>
      'Медиа-источник отключен; его конфигурация сохраняется.';

  @override
  String get errPluginDisabled =>
      'Этот плагин отключен; Настройки экземпляра сохраняются.';

  @override
  String get errTokenExpired =>
      'Срок действия токена истек. Пожалуйста, обновите учетные данные.';

  @override
  String get errReselectLocalFolder =>
      'Снова выберите локальную папку, чтобы восстановить доступ.';

  @override
  String get errCredentialsUnavailable =>
      'Учетные данные недоступны. Войдите снова или обновите их.';

  @override
  String get errInstanceChanged =>
      'Настройки экземпляра изменились. Пожалуйста, попробуйте еще раз.';

  @override
  String get errRequestTimedOut => 'Время запроса истекло.';

  @override
  String get errSourceUnreachable =>
      'Источник недоступен. Проверьте адрес, разрешения и данные для входа.';

  @override
  String get errInvalidPaging => 'Неверные параметры пейджинга.';

  @override
  String get errInvalidSearchPaging => 'Неверный поиск или пейджинг';

  @override
  String get errSearchUnsupported => 'Этот источник не поддерживает поиск';

  @override
  String get errMetadataUnsupported =>
      'Этот источник не поддерживает поиск метаданных.';

  @override
  String get errAttachmentsUnsupported =>
      'Этот источник не поддерживает чтение вложений.';

  @override
  String get errWriteUnsupported => 'Этот источник не поддерживает запись.';

  @override
  String get errWriteTimeout =>
      'Время написания истекло. Временные файлы, начинающиеся с .openplayx-, могут оставаться на сервере.';

  @override
  String get errSourceProxyMissing =>
      'Эта удаленная служба недоступна в текущем пространстве. Проверьте сервис и обновите его в «Настройки» → «Удаленный доступ».';

  @override
  String get errReloadBeforeTest =>
      'Перезагрузите конфигурацию перед тестированием.';

  @override
  String get errTestTimeout => 'Время проверки соединения истекло.';

  @override
  String get errTestFailed =>
      'Проверка соединения не удалась. Проверьте адрес, разрешения и учетные данные.';

  @override
  String get errManualScanDisabled =>
      'Ручное сканирование файлов для этого источника не включено.';

  @override
  String get errScanLimit => 'Предел сканирования должен составлять 1–5000.';

  @override
  String get errScanPageLimit =>
      'Сканирование достигло предела в 1000 страниц папки. Ограничьте область доступа.';

  @override
  String get errScanConfigChanged =>
      'Настройки источника изменились во время сканирования. Сканируйте еще раз.';

  @override
  String get errTooManyQueued =>
      'Слишком много запросов в очереди для этого источника. Повторите попытку позже.';

  @override
  String get credNotRequired => 'Учетные данные учетной записи не требуются';

  @override
  String get credMissing => 'Учетные данные отсутствуют';

  @override
  String get credConfigured => 'Учетные данные сохранены · Еще не проверены';

  @override
  String get credExpiring => 'Срок действия токена истекает в течение 7 дней.';

  @override
  String get credExpired => 'Срок действия токена истек';

  @override
  String get credRejected => 'Ошибка аутентификации · Обновить учетные данные';

  @override
  String get credVerified => 'Соединение проверено';

  @override
  String get errConfigDbTooNew =>
      'Локальная база данных конфигурации относится к более новой версии. Пожалуйста, обновите приложение.';

  @override
  String get errConfigVersionKept =>
      'Несовместимая версия конфигурации; исходные данные сохраняются.';

  @override
  String get errInstanceMetaMismatch =>
      'Конфигурация экземпляра не соответствует его метаданным.';

  @override
  String get errInstanceQuarantined =>
      'Конфигурация экземпляра несовместима или повреждена; он был изолирован, а исходные данные сохранены.';

  @override
  String get errInstanceNoOverwrite =>
      'Конфигурацию экземпляра с несовместимой версией невозможно перезаписать.';

  @override
  String get errConfigChangedElsewhereEdit =>
      'Конфигурация была изменена в другом окне. Перезагрузите перед редактированием.';

  @override
  String get errConfigChangedDelete =>
      'Конфигурация обновлена. Перезагрузите перед удалением.';

  @override
  String get errDefaultInstanceChanged =>
      'Настройка источника по умолчанию была обновлена. Пожалуйста, перезагрузите.';

  @override
  String get errSettingsChangedElsewhere =>
      'Настройки были изменены в другом окне. Пожалуйста, перезагрузите.';

  @override
  String get pickerVideoAudio => 'Видео и аудио';

  @override
  String get pickerAllFiles => 'Все файлы';

  @override
  String get errSeriesIdentityConflict =>
      'Конфликты идентичности сериала или сезона';

  @override
  String get errInfoChangedReload =>
      'Информация изменилась. Перезагрузите и попробуйте еще раз';

  @override
  String get errWorkIdConflict =>
      'Конфликт рабочих идентификаторов; требуется ручное подтверждение';

  @override
  String get errInvalidFieldValue => 'Неверное значение поля';

  @override
  String get errPosterNotThisWork => 'Плакат не относится к этой работе';

  @override
  String get errRemoteConfigVersion =>
      'Конфигурация удаленного доступа имеет несовместимую версию или неизвестные поля.';

  @override
  String get errRemoteOutboundCredential =>
      'Включите параметр «исходящий» и его учетные данные.';

  @override
  String get errRemoteUuidPlacement =>
      'UUID может храниться только в учетных данных.';

  @override
  String get errRemoteCredentialInvalid => 'Неверные удаленные учетные данные.';

  @override
  String get errRemoteProxiesInvalid =>
      'Имена прокси-серверов должны быть непустыми и уникальными, а RemotePort должен быть допустимым портом.';

  @override
  String get errRemotePolicyUnsupported =>
      'Политика удаленного подключения не поддерживается.';

  @override
  String get errRemoteLanNeedsHttps =>
      'Для автоматического доступа к локальной сети требуется конечная точка HTTPS и парный сертификат SHA-256.';

  @override
  String get errRemoteUnknownField => 'Неизвестное поле удаленного доступа.';

  @override
  String get errRemoteChooseProxy =>
      'Выберите прокси-сервер, который будет использоваться для удаленного доступа.';

  @override
  String get errRemoteEndpoint =>
      'Для удаленного доступа требуется действующая конечная точка службы HTTP(S) или SMB.';

  @override
  String get errRemoteProxyRef =>
      'Проверьте имя прокси-сервера, удаленный порт и ссылку на учетные данные.';

  @override
  String get errRemoteProxyHost =>
      'Неверный хост прокси или длина конфигурации.';

  @override
  String get errRemoteTlsName => 'Недопустимое имя прокси-сервера TLS.';

  @override
  String get errRemoteNeedsVless =>
      'Для сопряжения требуется исходящий трафик VLESS TLS/REALITY с включенной проверкой сертификата.';

  @override
  String get errRemoteCaPrivateKey =>
      'Конфигурация CA не может содержать закрытый ключ.';

  @override
  String get errRemoteRealityPublic =>
      'Клиент REALITY хранит только общедоступные параметры.';

  @override
  String get errRemoteAuthHeader =>
      'Заголовки аутентификации транспорта нельзя записать в конфигурацию общедоступного маршрута.';

  @override
  String get errRemoteTlsField => 'Неподдерживаемое поле конфигурации TLS.';

  @override
  String get errRemoteConfigTooLarge => 'Конфигурация слишком велика.';

  @override
  String get errRemoteInvalidJson =>
      'Неверный JSON. Вставьте полные настройки, экспортированные Relay.';

  @override
  String get errRemoteAppConfigShape =>
      'Конфигурация приложения должна представлять собой объект JSON, содержащий только «исходящий трафик» (объект) и «прокси» (массив).';

  @override
  String get errRemoteProxyShape =>
      'Каждый прокси должен иметь только «имя» (строку) и «remotePort» (порт).';

  @override
  String get errRemoteProxiesEmpty =>
      'Прокси не могут быть пустыми, а имена должны быть уникальными.';

  @override
  String get errRemoteOutsideEndpoint =>
      'Запрос находится за пределами авторизованной конечной точки службы.';

  @override
  String get errRemoteCertMismatch =>
      'Сертификат службы не соответствует парному удостоверению.';

  @override
  String get errRemoteOutsidePaired =>
      'Соединение находится за пределами сопряженного сервиса.';

  @override
  String get errRemoteLanUnreachable =>
      'Служба локальной сети недоступна или не удалось пройти проверку личности.';

  @override
  String get errRemoteCellularBlocked =>
      'Удаленный доступ по сотовой сети отключен, или текущую сеть невозможно определить.';

  @override
  String get errRemoteCellularUnknown =>
      'Невозможно определить состояние сотовой связи, поэтому удаленное соединение было заблокировано.';

  @override
  String get errRemoteNoCore =>
      'В этой сборке отсутствует ядро ​​удаленного подключения. Установите сборку, включающую Sing-Box.';

  @override
  String get errRemoteNativeConfigTooLarge =>
      'Конфигурация удаленного подключения слишком велика.';

  @override
  String get errRemoteCoreStart =>
      'Удаленное ядро ​​не удалось запустить. Проверьте конфигурацию маршрута.';

  @override
  String get rtDisabled => 'Отключено';

  @override
  String get rtUnchecked => 'Не проверено';

  @override
  String get rtStarting => 'Начало';

  @override
  String get rtBlocked => 'Требует внимания';

  @override
  String get rtError => 'Ошибка';

  @override
  String get rtDraining => 'Завершение';

  @override
  String get healthLastOk => 'Последнее соединение выполнено успешно';

  @override
  String get healthLocal => 'Это устройство';

  @override
  String get plgDraining =>
      'Новые вызовы заблокированы; ожидание завершения воспроизведения или задач';

  @override
  String plgDependencyBlocked(String name) {
    return 'Зависимость «$name» отключена или недоступна.';
  }

  @override
  String get plgNoInstanceAdded => 'Соединение еще не добавлено';

  @override
  String get plgAllInstancesDisabled => 'Все соединения отключены';

  @override
  String get plgInstanceFailing => 'Не удалось установить соединение';

  @override
  String get plgSomeInstancesBlocked => 'Некоторые соединения требуют внимания';

  @override
  String get plgNfoInstance => 'Правила соседних файлов';

  @override
  String get plgNoTmdb => 'Эта сборка не включает настройки TMDB.';

  @override
  String get plgTmdbInstance => 'Настройки TMDB';

  @override
  String get plgTmdbNoToken => 'Токен доступа не настроен';

  @override
  String get plgNoFfmpeg =>
      'Эта платформа или сборка не включает обработку мультимедиа FFmpeg.';

  @override
  String get plgFfmpegInstance => 'Обработка на устройстве';

  @override
  String get plgModelNotConfigured => 'Модель или ключ не настроены';

  @override
  String get plgNoSources => 'Эта сборка не включает медиа-источники.';

  @override
  String get plgNoAsr => 'Эта сборка не включает распознавание речи.';

  @override
  String plgModelDetail(String model) {
    return 'Модель $model';
  }

  @override
  String get plgLocalAsrUnavailable =>
      'Механизм локального распознавания недоступен.';

  @override
  String get errTmdbTokenRequired => 'Настройте токен доступа для чтения TMDB.';

  @override
  String get errQueryCancelled => 'Запрос был отменен';

  @override
  String get errTmdbResponseTooLarge => 'Ответ TMDB слишком велик.';

  @override
  String get errTmdbAuth => 'Аутентификация TMDB не удалась. Обновить токен';

  @override
  String get errTmdbNotFound => 'Элемент TMDB не существует.';

  @override
  String get errTmdbRateLimited =>
      'Слишком много запросов TMDB. Повторите попытку позже.';

  @override
  String get errTmdbUnavailable => 'TMDB временно недоступен.';

  @override
  String get errTmdbRequestFailed => 'Запрос TMDB не выполнен.';

  @override
  String get errTmdbInvalidResponse => 'Неверный формат ответа TMDB.';

  @override
  String get errTmdbUnreachable =>
      'Невозможно подключиться к TMDB. Проверьте сеть';

  @override
  String get errTmdbNoAttachments => 'TMDB не читает исходные вложения';

  @override
  String get errTmdbInvalidIds =>
      'Неверный идентификатор TMDB или номер сезона/серии.';

  @override
  String get errIdentifySeriesFirst =>
      'Сначала определите сериал, затем выберите сезон и серию.';

  @override
  String get errTmdbRefRequired =>
      'Для получения подробной информации требуется ссылка TMDB.';

  @override
  String get errTmdbInvalidIdentity =>
      'Неверный идентификатор или название элемента TMDB.';

  @override
  String get errNfoRefRequired => 'Детали NFO требуют ссылки на вложение.';

  @override
  String get errNfoParse => 'Не удалось проанализировать NFO';

  @override
  String get errNfoTooLarge => 'Размер NFO превышает 1 МБ.';

  @override
  String get errNfoDtd => 'DTD и объявления сущностей не допускаются в NFO.';

  @override
  String get errNfoTooManyNodes => 'У NFO слишком много узлов';

  @override
  String get errNfoTooDeep => 'NFO вложен слишком глубоко';

  @override
  String get errNfoType => 'Неподдерживаемый тип элемента NFO';

  @override
  String get errNfoFieldTooLong => 'Поле NFO слишком длинное';

  @override
  String get errInvalidMetadataQuery => 'Неверные параметры запроса метаданных';

  @override
  String get errMetadataQueryUnsupported =>
      'Этот экземпляр метаданных не поддерживает этот запрос.';

  @override
  String get errMediaKindUnsupported =>
      'Метаданные для этого типа носителя не поддерживаются.';

  @override
  String get errBackgroundIdentify => 'Фоновая идентификация не удалась';

  @override
  String get errQueryStale => 'Срок действия запроса истек или был отменен';

  @override
  String get errTmdbConfigChanged => 'Настройки TMDB изменены.';

  @override
  String get errRequeryCandidates => 'Ищите кандидатов снова';

  @override
  String get errChooseEpisodeFirst =>
      'Сначала выберите конкретный сезон и серию.';

  @override
  String get errCandidateNotThisQuery =>
      'Кандидат не относится к этому запросу';

  @override
  String get errDetailIdentityMismatch => 'Идентичность детали не совпадает';

  @override
  String get errReloadCandidates => 'Перезагрузить кандидатов';

  @override
  String get errInvalidLocalCandidate => 'Недействительный местный кандидат';

  @override
  String get errChooseSeriesFirst => 'Сначала выберите серию';

  @override
  String get errConfirmMatchFirst => 'Сначала подтвердите совпадение';

  @override
  String get errCatalogTooLarge =>
      'Каталог слишком большой. Сузить область метаданных';

  @override
  String get errCursorStuck => 'Курсор листания не продвигался вперед';

  @override
  String get errEpisodeSeasonMissing => 'Сезон эпизода не существует.';

  @override
  String get errSourceConfigChanged => 'Исходная конфигурация изменилась';

  @override
  String get errInvalidYear => 'Неверный год';

  @override
  String get catSourceBrowse => 'Просмотр папок';

  @override
  String get catSourceBrowseDesc => 'Перечислите папки и файлы этого источника';

  @override
  String get catSourceResolve => 'Воспроизвести';

  @override
  String get catSourceResolveDesc =>
      'Передать игроку выбранный предмет, строго привязанный к его экземпляру';

  @override
  String get catSourceAttachments => 'Читать вложения';

  @override
  String get catSourceAttachmentsDesc =>
      'Чтение небольших файлов, таких как NFO и внешние субтитры (размер ограничен).';

  @override
  String get catSearchMedia => 'Поиск медиа';

  @override
  String get catSearchMediaDesc => 'Поиск фильмов и сериалов на сервере';

  @override
  String get catMetadataLookup => 'Метаданные';

  @override
  String get catMetadataLookupDesc =>
      'Чтение метаданных, организованных медиасервером';

  @override
  String get catSourceWrite => 'Запись новых файлов';

  @override
  String get catSourceWriteDesc =>
      'Сохраняйте клипы приложений и внешние загрузки как новые файлы в исходной папке; никогда не перезаписывает существующие файлы и требует подтверждения';

  @override
  String get catSummaryLocal => 'Папки на этом устройстве или смонтированы';

  @override
  String get catSummarySmb => 'Общие ресурсы Windows и общие ресурсы NAS SMB';

  @override
  String get catSummaryWebdav => 'Облачные диски WebDAV или папки NAS';

  @override
  String get catSummaryFtp => 'Папки сервера FTP';

  @override
  String get catSummarySftp => 'Папки сервера через SSH';

  @override
  String get catSummaryS3 => 'S3-совместимые сегменты объектного хранилища';

  @override
  String get catSummaryPlex => 'Медиа-сервер Plex';

  @override
  String get catSummaryJellyfin => 'Медиа-сервер Jellyfin';

  @override
  String get catSummaryEmby => 'Медиа-сервер Emby';

  @override
  String get catSummaryDlna => 'Медиа-серверы DLNA в локальной сети';

  @override
  String get catDataLocal => 'Читает только те папки, которые вы авторизуете.';

  @override
  String get catDataRemote =>
      'Приложение подключается с этого устройства к настроенному вами серверу; имена файлов и папок появляются в чатах ИИ (только если использование ИИ разрешено).';

  @override
  String get catNfoName => 'Метаданные НФО';

  @override
  String get catNfoSummary =>
      'Читает файлы .nfo, хранящиеся рядом с вашими видео.';

  @override
  String get catNfoToggle =>
      'Очистите импортированную информацию в разделе «Информация об импортированных носителях». Автоматический поиск не имеет отдельного переключателя.';

  @override
  String get catNfoCap => 'Локальные метаданные';

  @override
  String get catNfoCapDesc =>
      'Сопоставляет детали фильма с использованием близлежащих файлов NFO.';

  @override
  String get catTmdbSummary => 'Ищите фильмы и шоу в базе данных фильмов.';

  @override
  String get catTmdbToggle =>
      'Удалите токен доступа, чтобы прекратить использование TMDB. Автоматический поиск не имеет отдельного переключателя.';

  @override
  String get catTmdbData =>
      'Поиски отправляют проанализированный заголовок и год в TMDB, а не содержимое файла.';

  @override
  String get catTmdbCap => 'Поиск метаданных';

  @override
  String get catTmdbCapDesc =>
      'Ищите и сопоставляйте фильмы и шоу; ведущий пишет';

  @override
  String get catFfmpegName => 'FFmpeg обработка мультимедиа';

  @override
  String get catFfmpegSummary =>
      'Снимки, зондирование, транскодирование и извлечение аудио';

  @override
  String get catFfmpegData =>
      'Обрабатывает мультимедиа на этом устройстве; вывод сохраняется в папке приложения.';

  @override
  String get catProbe => 'Зонд';

  @override
  String get catProbeDesc => 'Длительность чтения, кодеки и треки';

  @override
  String get catTranscode => 'Перекодировать';

  @override
  String get catTranscodeDesc => 'Перекодировать в новый файл с предустановкой';

  @override
  String get dvHdr10LossWarning =>
      'Только экспорт HDR10. Метаданные Dolby Vision и уровень улучшения были удалены; Детали ЛСЭ потеряны.';

  @override
  String get catDetectSkips => 'Обнаружение вступлений и окончаний';

  @override
  String get catDetectSkipsDesc =>
      'Сравнивайте аудио сезона локально и корректируйте интервалы пропуска.';

  @override
  String get skipIntro => 'Пропустить вступление';

  @override
  String get skipOutro => 'Пропустить заставку';

  @override
  String get skipAdjust => 'Настройка интервала пропуска';

  @override
  String get skipStartHere => 'Установить начало в текущую позицию';

  @override
  String get skipEndHere => 'Установить конец в текущую позицию';

  @override
  String get skipDismiss => 'Скрыть для этого воспроизведения';

  @override
  String get catExtractSubtitle => 'Извлечь субтитры';

  @override
  String get catExtractSubtitleDesc =>
      'Экспорт дорожек встроенных текстовых или растровых субтитров';

  @override
  String get catExtractAudio => 'Извлечь аудио';

  @override
  String get catExtractAudioDesc =>
      'Экспортируйте звуковую дорожку для распознавания или сохранения.';

  @override
  String get catSnapshot => 'Снимок';

  @override
  String get catSnapshotDesc => 'Захват кадра в заданное время';

  @override
  String get catAsrName => 'Распознавание речи';

  @override
  String get catAsrSummary =>
      'Создавайте субтитры и расшифровки на языке оригинала для видео';

  @override
  String get catAsrCapDesc =>
      'Создание субтитров/расшифровок на языке оригинала; нет перевода';

  @override
  String get catLlmName => 'Модель чата';

  @override
  String get catLlmSummary =>
      'Предоставляет большую языковую модель для помощника искусственного интеллекта.';

  @override
  String get catLlmToggle =>
      'Настройте или очистите модель в разделе «ИИ и модели»; он никогда не создает инструменты рассуждения, которые вызывают себя.';

  @override
  String get catLlmData =>
      'Содержимое чата, сводки страниц и результаты инструментов отправляются в настроенную службу модели, что может стоить денег.';

  @override
  String get catLlmCap => 'Рассуждения в чате';

  @override
  String get catLlmCapDesc =>
      'Генерируйте ответы и вызовы инструментов для помощника искусственного интеллекта.';

  @override
  String get catCategorySource => 'Медиа-источники';

  @override
  String get catCategoryMetadata => 'Метаданные';

  @override
  String get catCategoryMediaProcessing => 'Обработка медиа';

  @override
  String get catCategorySpeech => 'Распознавание субтитров';

  @override
  String get catLocationNetwork => 'Сетевое хранилище';

  @override
  String get catLocationSelfHosted => 'Самостоятельный сервис';

  @override
  String get catLocationCloudApi => 'Облачный API';

  @override
  String get webSearchPresetName => 'Веб-поиск';

  @override
  String get webSearchCloudHint =>
      'Используйте веб-поиск OpenPlayX без ключа API. Применяются ограничения на использование платформы.';

  @override
  String get errAssistantConfig =>
      'Введите действительный базовый URL-адрес HTTPS API (http только для сервера на этом устройстве, например модель http://localhost:11434/v1), и ограничение вывода (128–16384).';

  @override
  String get errExtRootAddress =>
      'Введите корневой адрес службы, например. https://bt.example.com';

  @override
  String get errExtHttpsRequired =>
      'Публичные адреса должны использовать HTTPS; HTTP разрешен только для локальных или локальных адресов.';

  @override
  String get errExtTokenRequired => 'Пожалуйста, введите токен доступа';

  @override
  String get errExtTimeout => 'Время подключения истекло';

  @override
  String get errExtUnreachable => 'Невозможно подключиться к этому адресу';

  @override
  String get errExtConnectorKeyMissing =>
      'На этом устройстве нет токена доступа. Введите его здесь или разрешите этому Connector синхронизировать пароли.';

  @override
  String get errExtTls => 'Проверка сертификата TLS не удалась';

  @override
  String get errExtTooLarge => 'Служба вернула слишком много данных';

  @override
  String errExtRejected(String reason) {
    return 'Сервис отклонил запрос: $reason';
  }

  @override
  String errExtError(String code) {
    return 'Служба вернула ошибку ($code)';
  }

  @override
  String get errExtTokenInvalid => 'Неверный токен доступа';

  @override
  String get errExtNoMcp => 'Этот адрес не предлагает конечную точку MCP.';

  @override
  String get errArtworkCancelled => 'Загрузка изображения отменена';

  @override
  String get errArtworkQuota => 'Недостаточно места в кэше изображений';

  @override
  String get errArtworkUnauthorized => 'Адрес изображения не авторизован';

  @override
  String get errArtworkTypeSize => 'Неверный тип или размер изображения.';

  @override
  String get errArtworkEmptyOrLarge => 'Изображение пустое или слишком большое';

  @override
  String get errArtworkContentType => 'Неподдерживаемый тип изображения.';

  @override
  String get errArtworkDecodeSize =>
      'Декодированное изображение слишком велико';

  @override
  String get errArtworkWait => 'Подождите, пока изображение загрузится';

  @override
  String get errLibraryClosing => 'Библиотека закрывается';

  @override
  String get errNameRequired => 'Пожалуйста, введите имя';

  @override
  String get errSeasonCycle => 'Источник вернул циклическую связь сезон/серия.';

  @override
  String get errInvalidPagingShort => 'Неверный пейджинг';

  @override
  String get errTitleRequired => 'Пожалуйста, введите название';

  @override
  String get errScanRunning => 'Сканирование уже идет.';

  @override
  String get errFileSourceMissing => 'Источник файла не существует';

  @override
  String get errFileSourceDisabled => 'Источник файла отключен';

  @override
  String get errSourceScanDisabled =>
      'Сканирование не включено для этого источника';

  @override
  String get errScanTooLarge =>
      'Область сканирования слишком велика. Сузить это';

  @override
  String get errScanBindingChanged =>
      'Изменилось соединение или источник файла. Сканируйте еще раз.';

  @override
  String get errSourceIdentityMismatch =>
      'Идентификатор источника не совпадает';

  @override
  String get errSourceCursorStuck =>
      'Курсор исходной страницы не продвинулся вперед';

  @override
  String get errScanIncomplete =>
      'Сканирование не завершилось. Проверьте источник и повторите попытку.';

  @override
  String get aiToolContextGet => 'Читать текущую страницу';

  @override
  String get aiToolSourceList => 'Список медиа-источников';

  @override
  String get aiToolSourceBrowse => 'Просмотреть папку';

  @override
  String get aiToolLibraryQuery => 'Библиотека запросов';

  @override
  String get aiToolMediaGet => 'Сведения о медиафайле';

  @override
  String get aiToolNfoRead => 'Чтение метаданных NFO';

  @override
  String get aiToolSearchMedia => 'Поиск медиа';

  @override
  String get aiToolProgressQuery => 'Посмотреть прогресс просмотра';

  @override
  String get aiToolPlaybackGet => 'Чтение состояния воспроизведения';

  @override
  String get aiToolPlaybackOpen => 'Открыть воспроизведение';

  @override
  String get aiToolPlaybackPause => 'Пауза';

  @override
  String get aiToolPlaybackResume => 'Возобновить воспроизведение';

  @override
  String get aiToolPlaybackStop => 'Остановить воспроизведение';

  @override
  String get aiToolPlaybackSeek => 'Искать';

  @override
  String get aiToolPlaybackSetSpeed => 'Установить скорость';

  @override
  String get aiToolPlaybackSetVolume => 'Установить громкость';

  @override
  String get aiToolPlaybackSetSubtitle => 'Установить субтитры';

  @override
  String get aiToolMediaProcessingCapabilities =>
      'Возможности обработки медиа-запросов';

  @override
  String get aiToolMediaProbe => 'Анализ медиафайла';

  @override
  String get aiToolMediaTranscode => 'Перекодировать/клип';

  @override
  String get aiToolMediaExtractAudio => 'Извлечь аудио';

  @override
  String get aiToolMediaSnapshot => 'Снимок';

  @override
  String get aiToolMediaSaveToSource => 'Сохранить обратно в исходный код';

  @override
  String get aiToolTaskGet => 'Задача обработки запроса';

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
  String get aiToolSubtitleGenerate => 'Распознавать субтитры';

  @override
  String get aiToolTranscriptGenerate => 'Создать расшифровку';

  @override
  String get aiToolSubtitleTaskGet => 'Запросить задачу субтитров';

  @override
  String get aiToolSubtitleTaskCancel => 'Отменить задачу субтитров';

  @override
  String get aiToolSubtitleSave => 'Сохранить субтитры';

  @override
  String get aiToolPluginStatus => 'Посмотреть статус плагина';

  @override
  String get aiToolMcpTavilyWebSearch => 'Веб-поиск';

  @override
  String get aiToolWebFetch => 'Читать веб-страницу';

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
  String get aiArgPreset => 'Предустановка';

  @override
  String get aiArgLanguage => 'Язык';

  @override
  String get aiArgFormat => 'Формат';

  @override
  String get aiArgSpeed => 'Скорость';

  @override
  String get aiArgVolume => 'Объем';

  @override
  String get aiArgSwitch => 'Переключатель';

  @override
  String get aiArgOff => 'выкл.';

  @override
  String get aiArgWait => 'Подожди';

  @override
  String get aiToolInput => 'ВВОД';

  @override
  String get aiToolOutput => 'ВЫХОД';

  @override
  String get aiActivityThinking => 'мышление';

  @override
  String get aiActivityAnswering => 'Ответ';

  @override
  String get aiActivityRunningDefault => 'Бег';

  @override
  String get aiReasoningStreaming => 'Думая...';

  @override
  String get aiReasoningDone => 'Мысль';

  @override
  String get aiReasoningUnderSecond => 'Думал меньше секунды';

  @override
  String get aiStillRunning => 'Задача все еще выполняется в фоновом режиме.';

  @override
  String get aiStatusQueued => 'в очереди';

  @override
  String get aiStatusPreparing => 'подготовка';

  @override
  String get aiStatusRunning => 'бег';

  @override
  String get aiStatusCancelling => 'отмена';

  @override
  String get aiStatusSucceeded => 'удалось';

  @override
  String get aiStatusFailed => 'не удалось';

  @override
  String get aiStatusCancelled => 'отменен';

  @override
  String get aiStatusInterrupted => 'прерванный';

  @override
  String get aiStageExtracting => 'извлечение';

  @override
  String get aiStageUploading => 'загрузка';

  @override
  String get aiStageQueued => 'в очереди';

  @override
  String get aiStageTranscribing => 'расшифровка';

  @override
  String get aiStageFormatting => 'форматирование';

  @override
  String aiArgWaitValue(String seconds) {
    return 'подождите ≤${seconds}s';
  }

  @override
  String aiStepPreparing(String name) {
    return 'Подготовка $name...';
  }

  @override
  String aiStepRunning(String name) {
    return 'Выполнение $name...';
  }

  @override
  String aiStepWaiting(String name) {
    return 'Разрешить $name?';
  }

  @override
  String aiStepFailed(String name) {
    return '$name не удалось';
  }

  @override
  String aiStepCancelled(String name) {
    return 'Отменено: $name';
  }

  @override
  String aiShowAll(int count) {
    return 'Показать все (символы $count)';
  }

  @override
  String aiActivityPreparingTool(String name) {
    return 'Готовится: $name';
  }

  @override
  String aiActivityTool(String name) {
    return 'Работает: $name';
  }

  @override
  String aiActivityConfirm(String name) {
    return 'Жду вас: $name';
  }

  @override
  String aiStepNumber(int step) {
    return 'шаг $step';
  }

  @override
  String aiReasoningSeconds(int seconds) {
    return 'Подумал $seconds секунд.';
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
  String get cloudJianguoyun => 'Цзяньгоюнь';

  @override
  String get cloud123 => '123 Облачный Драйв';

  @override
  String get cloudJianguoyunHelp =>
      'Используйте свою учетную запись и пароль стороннего приложения. Папку WebDAV по умолчанию можно изменить.';

  @override
  String get cloud123Help =>
      'Сначала включите WebDAV в своей учетной записи 123. Введите точный URL-адрес и учетные данные, предоставленные официальной консолью; доступность зависит от вашего плана.';

  @override
  String get cloudPreset => 'Предустановка WebDAV';

  @override
  String get cloudCustom => 'Пользовательский WebDAV';

  @override
  String get catSummaryCloudDrive =>
      'Просматривайте и воспроизводите файлы на своем облачном диске.';

  @override
  String get cloudSignIn => 'Войти через браузер';

  @override
  String get cloudSignInHelp =>
      'Доступ только для чтения. Выберите корневую папку ниже. Чтобы полностью отключить OneDrive, также удалите это приложение в разрешениях своей учетной записи Microsoft.';

  @override
  String get cloudNotConfigured =>
      'В этой сборке вход в облако недоступен. Издатель должен настроить приложение OAuth.';

  @override
  String get cloudSignInFailed =>
      'Не удалось войти в облако. Пожалуйста, попробуйте еще раз.';

  @override
  String get cloudCallbackInvalid =>
      'Обратный вызов авторизации не удалось проверить.';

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
      'Откройте папку, чтобы выбрать ее как корневую. Будут просматриваться и сканироваться только файлы, расположенные ниже этой папки.';

  @override
  String get cloudReauthorize =>
      'Срок действия разрешения истек или оно было отозвано. Пожалуйста, войдите еще раз.';

  @override
  String get cloudPersonalOnly =>
      'Поддерживаются только личные учетные записи OneDrive.';

  @override
  String get cloudDisconnect => 'Отключить аккаунт';

  @override
  String get cloudDisconnectHelp =>
      'Очищает локальные учетные данные и останавливает запросы к облаку. Также удалите это приложение в разрешениях своей учетной записи Microsoft или Dropbox, чтобы отозвать разрешение на использование платформы.';

  @override
  String get plSwitchToLandscape => 'Переключиться на альбомную ориентацию';

  @override
  String get plSwitchToPortrait => 'Переключиться на портрет';

  @override
  String get followSystemOrientation => 'Следуйте ориентации системы';

  @override
  String get aiUsePlatform => 'Использовать службу платформы по умолчанию';

  @override
  String get aiUsePlatformHint =>
      'Не требуется URL-адрес API, модель или ключ.';

  @override
  String get aiPlatformService => 'Сервис платформы';

  @override
  String get aiPlatformPrivacy =>
      'Разговоры и контекст инструмента отправляются в облако OpenPlayX. Ключ API не требуется; с учетом квот платформы и ограничений скорости.';

  @override
  String get aiCustomService =>
      'Используйте свой собственный сервис искусственного интеллекта';

  @override
  String get aiCustomServiceHint =>
      'Разговоры и контекст инструмента отправляются непосредственно в настроенную вами конечную точку API. Использование оплачивается или ограничивается вашим провайдером (или локальными ресурсами для локального хоста). Ваш ключ API останется на этом устройстве.';

  @override
  String get detailVideoFile => 'Видео файл';

  @override
  String get detailNoCatalogInfo =>
      'Подробностей о фильме или сериале пока нет. Это видео можно воспроизводить напрямую.';

  @override
  String get detailPlaybackProgress => 'Ход воспроизведения';

  @override
  String get detailFiles => 'Видео файлы';

  @override
  String get voiceSettings => 'Транскрипция голоса';

  @override
  String get voiceSettingsHint =>
      'Аудио загружается после записи. Остановитесь, чтобы отредактировать текст, или нажмите «Отправить», чтобы расшифровать и отправить.';

  @override
  String get voiceSettingsError =>
      'Проверьте адрес транскрипции, модель и ключ API в настройках. Ключ должен быть сохранен в безопасном локальном хранилище.';

  @override
  String get voiceStart => 'Начать голосовой ввод';

  @override
  String get voiceStop => 'Остановись и перепиши';

  @override
  String get voiceSend => 'Расшифровать и отправить';

  @override
  String get voiceRecording =>
      'Запись… Нажмите «Стоп», чтобы расшифровать, или «Отмена», чтобы отменить запись.';

  @override
  String get voiceTranscribing => 'Расшифровка…';

  @override
  String get voicePreparing => 'Готовим микрофон…';

  @override
  String get voiceUnsupported =>
      'Запись голоса не поддерживается на этой платформе или устройстве.';

  @override
  String get voiceRecorderMissing =>
      'Для голосового ввода нужна команда parecord. Установите пакет pulseaudio-utils и повторите попытку.';

  @override
  String get voicePermission =>
      'Разрешение на использование микрофона отклонено. Разрешите доступ к микрофону в настройках системы и повторите попытку.';

  @override
  String get voiceEmpty =>
      'Ни одна речь не была распознана. Пожалуйста, попробуйте еще раз.';

  @override
  String get voiceTooLarge =>
      'Запись слишком большая. Пожалуйста, запишите более короткое сообщение.';

  @override
  String get voiceRecordingError =>
      'Не удалось записать звук. Проверьте микрофон и повторите попытку.';

  @override
  String get voiceTranscriptionError =>
      'Транскрипция не удалась. Проверьте сеть и настройки транскрипции, затем повторите попытку.';

  @override
  String get sourceCategoryMediaServer => 'Медиа-серверы';

  @override
  String get sourceCategoryCloud => 'Облачное хранилище';

  @override
  String get sourceCategoryLocal => 'Локальное хранилище';

  @override
  String get sourcePickerHelp =>
      'Выберите источник и папку мультимедиа. При сканировании создается только индекс без загрузки файлов, а видео появляются на главной странице по мере их обнаружения.';

  @override
  String get sourceChooseMediaFolder => 'Выберите папку мультимедиа';

  @override
  String get sourceAddFolderToLibrary => 'Добавить папку в библиотеку';

  @override
  String get sourceConnect => 'Подключиться';

  @override
  String get homeAddSourceHelp =>
      'Добавьте папку мультимедиа, и ваши видео будут появляться здесь по мере их нахождения.';

  @override
  String get addVideo => 'Добавить видео';

  @override
  String get addAndShowHome => 'Добавить и показать на главной странице';

  @override
  String get homeScanScope => 'Папка с видео или библиотека';

  @override
  String get homeScanScopeHelp =>
      'Видео здесь и в подпапках появляются на главной странице. Далее выберите общий ресурс, сегмент или библиотеку, если будет предложено.';

  @override
  String get homeSavedConnections => 'Сохраненные соединения';

  @override
  String get homeBindingFailed =>
      'Соединение сохранено, но видео не добавлено на главную. Повторите попытку или выберите сохраненное соединение в разделе «Добавить видео».';

  @override
  String homeFindingVideos(int count) {
    return 'Поиск видео · $count найден';
  }

  @override
  String get homeScanInterrupted =>
      'Сканирование прервано. Уже найденные видео доступны.';

  @override
  String get homeNoVideos => 'Видео в этой области не найдено.';

  @override
  String get homeAdjustScope => 'Выбрать другую папку';

  @override
  String get remotePlatformTitle => 'Платформа по умолчанию';

  @override
  String get remotePlatformHint =>
      'Войдите в систему, чтобы загрузить узлы и службы платформы Relay, предоставленные этому устройству.';

  @override
  String get remotePlatformLogin => 'Войти';

  @override
  String get remotePlatformGoogle => 'Продолжить с Google';

  @override
  String get remotePlatformApple => 'Продолжить с Apple';

  @override
  String get remotePlatformSocialEmailRequired =>
      'Разрешите доступ к электронной почте и повторите попытку. С Apple можно либо поделиться, либо скрыть свою электронную почту.';

  @override
  String get remotePlatformSocialFailed =>
      'Вход не завершен. Пожалуйста, попробуйте еще раз.';

  @override
  String get remotePlatformSocialUnavailable =>
      'Этот метод входа пока недоступен.';

  @override
  String get remotePlatformLogout => 'Выйти';

  @override
  String get remotePlatformRestore => 'Использовать платформу по умолчанию';

  @override
  String get remotePlatformActive => 'Использование конфигурации платформы';

  @override
  String get remoteCustomActive =>
      'Использование пользовательской конфигурации';

  @override
  String get remotePlatformEmail => 'Адрес электронной почты аккаунта';

  @override
  String get remotePlatformAutomatic =>
      'Выбирается автоматически вашим Connector';

  @override
  String get remotePlatformNode => 'узел Relay';

  @override
  String get remotePlatformEmpty =>
      'Ни один узел Relay не готов. Обновите после того, как администратор включит его.';

  @override
  String get remotePlatformNoServices =>
      'У этого устройства пока нет доступа ни к каким сервисам.';

  @override
  String get remotePlatformExpired =>
      'Обновите, чтобы получить последние настройки платформы. Последние настройки все еще используются.';

  @override
  String remotePlatformRequestFailed(String code) {
    return 'Не удалось выполнить запрос платформы: $code.';
  }

  @override
  String get remotePlatformNodeUnavailable =>
      'Ожидание, пока ваш Connector сообщит о своем узле Relay.';

  @override
  String get remoteNodeTest => 'Тестовые узлы';

  @override
  String get remoteNodeTestHint =>
      'Проверяет TCP/TLS-соединение этого устройства с узлами Relay. Услуги на дому проверьте отдельно. Приложение использует узел, выбранный вашим Connector.';

  @override
  String get remoteNodeUnreachable => 'недостижимый';

  @override
  String remoteNodeLatency(int ms) {
    return '$ms мс';
  }

  @override
  String get remotePlatformNotLoaded =>
      'Невозможно загрузить настройки платформы. Обновите, чтобы повторить попытку.';

  @override
  String get remotePlatformRegister =>
      'Зарегистрировать учетную запись платформы';

  @override
  String get remotePlatformRegisterHint =>
      'Введите свой адрес электронной почты. Мы отправим 6-значный код для завершения регистрации.';

  @override
  String get remotePlatformSendRegistration => 'Отправить код подтверждения';

  @override
  String get remotePlatformRegistrationSent =>
      'Если этот адрес электронной почты можно зарегистрировать, значит, ему был отправлен код подтверждения. Проверьте свой почтовый ящик и папку «Спам».';

  @override
  String remotePlatformCodeSentTo(String email) {
    return 'Введите 6-значный код, отправленный на $email, и установите пароль. Срок действия кода истекает через 30 минут.';
  }

  @override
  String get remotePlatformCode => 'Код подтверждения';

  @override
  String get remotePlatformNewPassword => 'Пароль (минимум 12 символов)';

  @override
  String get remotePlatformConfirmPassword => 'Подтвердите пароль';

  @override
  String get remotePlatformCompleteRegistration => 'Создать учетную запись';

  @override
  String get remotePlatformResendCode => 'Отправить код повторно';

  @override
  String remotePlatformResendCodeIn(int seconds) {
    return 'Отправить повторно через ${seconds}s';
  }

  @override
  String get remotePlatformChangeEmail => 'Изменить адрес электронной почты';

  @override
  String get remotePlatformInvalidCode => 'Код подтверждения неверен.';

  @override
  String get remotePlatformCodeExpired =>
      'Срок действия этого кода истек или было выполнено слишком много неправильных попыток. Отправьте новый код.';

  @override
  String get remotePlatformPasswordTooShort =>
      'Пароль должен быть не менее 12 символов.';

  @override
  String get remotePlatformPasswordMismatch => 'Пароли не совпадают.';

  @override
  String get remotePlatformRegistered =>
      'Аккаунт создан. Войдите в систему, используя новый пароль.';

  @override
  String get remotePlatformInvalidEmail =>
      'Введите действительный адрес электронной почты.';

  @override
  String get remotePlatformRegistrationFailed =>
      'Не удалось завершить регистрацию. Пожалуйста, попробуйте еще раз.';

  @override
  String get remoteTabCloud => 'Облако';

  @override
  String get remoteTabLocal => 'Местный импорт';

  @override
  String get remoteModeActive => 'В использовании';

  @override
  String get remoteModeInactive => 'Не используется';

  @override
  String get remoteCloudInactiveHint =>
      'Удаленный доступ использует локальный импорт. Включите настройки облака для переключения.';

  @override
  String get remoteLocalInactiveHint =>
      'Удаленный доступ осуществляется с использованием облачных настроек. Включите локальный импорт для переключения.';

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
      'Локальные настройки остаются на этом устройстве. Вы можете переключиться обратно в любое время.';

  @override
  String get remoteEnableLocalConfirmTitle =>
      'Переключиться на локальный импорт?';

  @override
  String get remoteEnableLocalConfirmMessage =>
      'Ваша облачная учетная запись останется в системе. Вы можете вернуться в любой момент.';

  @override
  String get remoteImportReplaceCloudTitle =>
      'Импортировать и переключиться на него?';

  @override
  String get remoteImportReplaceCloudMessage =>
      'Удаленный доступ сразу же переключает импортированные настройки. Вернитесь на вкладку «Облако».';

  @override
  String get remoteClearActiveMessage =>
      'Удаляет локальный импорт и его учетные данные с этого устройства. Удаленный доступ переключается на облачную конфигурацию.';

  @override
  String get remoteSwitched => 'Переключился.';

  @override
  String get remoteSwitch => 'Переключатель';

  @override
  String get tmdbCloudHint =>
      'OpenPlayX ищет TMDB без ключа API. Отправляются только титулы, годы, идентификаторы и язык.';

  @override
  String get tmdbLocalHint =>
      'Подключитесь напрямую к TMDB, используя собственный ключ API. Ключ остается на этом устройстве.';

  @override
  String get voiceCloudHint =>
      'Аудио отправляется через OpenPlayX в OpenAI для транскрипции. Ключ API не требуется.';

  @override
  String get voiceConnectionOk =>
      'Подключено. Служба транскрипции приняла тестовый аудиофайл.';

  @override
  String get voiceConnectionTimeout =>
      'Время проверки соединения истекло. Проверьте конечную точку и сеть, затем повторите попытку.';

  @override
  String get voiceConnectionTestHint =>
      'Отправляет одну секунду тишины. Не использует микрофон и не сохраняет изменения.';

  @override
  String get llmModelSettings => 'Модель чата (LLM)';

  @override
  String get whisperModelSettings => 'Модель шепота';

  @override
  String get assistantAdvancedSettings => 'Расширенные настройки';

  @override
  String get settingsPlayer => 'Игрок';

  @override
  String get settingsSubtitles => 'Субтитры';

  @override
  String get connectorSources => 'От Connector';

  @override
  String get connectorSourceDiscovered =>
      'Обнаружено автоматически. Войдите, чтобы выбрать папку.';

  @override
  String get connectorSourceLogin => 'Войдите и подключитесь';

  @override
  String get connectorSourceSetup => 'Подключить услугу';

  @override
  String get connectorSourceManaged =>
      'Сервисными настройками управляет Connector. Логин и папки остаются на этом устройстве.';

  @override
  String get connectorSourceHide => 'Скрыть на этом устройстве';

  @override
  String get connectorSourceHideHelp =>
      'Это скроет источник из этого списка. Логин и папки сохраняются, а существующий домашний контент остается доступным. Отключите соединение, чтобы прекратить его использование.';

  @override
  String get connectorSourcesHidden => 'Скрытые источники';

  @override
  String get connectorSourceRestore => 'Восстановить';

  @override
  String get connectorSourceNoneHidden => 'Никаких скрытых источников';

  @override
  String get connectorSourceDisabled => 'Служба отключена';

  @override
  String get connectorSourceRemoved => 'Услуга удалена';

  @override
  String get connectorSourceSync => 'Синхронизировать источники';

  @override
  String get connectorSourceSyncFailed =>
      'Не удалось синхронизировать. Ваш последний успешный список источников сохраняется.';

  @override
  String get connectorSourceConnectionSettings => 'Настройки подключения';

  @override
  String get connectorSourceLoginHelp =>
      'Используйте учетную запись медиасервера. Оставьте оба поля пустыми для гостевого доступа, если он поддерживается.';

  @override
  String get connectorSourceRemoteOnlyHelp =>
      'В настоящее время этот сервис использует удаленный доступ. SMB Для коммутации локальной сети требуется поддерживаемый безопасный локальный транспорт.';

  @override
  String get connectorSourcePending => 'Еще не подключен';

  @override
  String get connectorSourceLan => 'подключение к локальной сети';

  @override
  String get connectorSourceRemote => 'Удаленное подключение';

  @override
  String get connectorSourceLoginDiscover => 'Войдите, чтобы найти источники';

  @override
  String get connectorSourceDetails => 'Подробности услуги';

  @override
  String get connectorSourceAccount => 'Требуется подтверждение аккаунта';

  @override
  String get connectorSourceProtocolChanged =>
      'Тип услуги изменен. Настройте соединение заново.';

  @override
  String get connectorSourceNotReady => 'Connector еще не сообщил о маршруте.';

  @override
  String get connectorSourceClearLocal => 'Очистить конфигурацию устройства';

  @override
  String get connectorSourceClearLocalHelp =>
      'Очистите вход и папки этого устройства и скройте источник. Connector по-прежнему использует эту услугу. Восстановите источник, чтобы настроить его снова.';

  @override
  String get asrPlatform => 'Встроенное распознавание облаков';

  @override
  String get asrPlatformHint =>
      'Никакой настройки не требуется. Аудио загружается в облако.';

  @override
  String get asrLocal => 'Модель на устройстве';

  @override
  String get asrLocalHint =>
      'Сначала скачайте модель. Звук остается на этом устройстве.';

  @override
  String get asrCustom => 'Пользовательский API';

  @override
  String get asrCustomHint =>
      'Подключите собственную службу распознавания речи с помощью API, совместимого с OpenAI.';

  @override
  String get asrProtocol => 'API-протокол';

  @override
  String get asrGenerateWhole => 'Создать полные субтитры';

  @override
  String asrChunkProgress(String done, String total) {
    return '$done сегментов $total выполнено. Повторите попытку, чтобы продолжить.';
  }

  @override
  String get asrBusyRetry =>
      'Служба занята. Повторите попытку продолжить с того места, где он остановился.';

  @override
  String get asrPlatformUnavailable =>
      'Достигнут лимит онлайн-распознавания. Повторите попытку позже или переключите службы.';

  @override
  String get plPictureInPicture => 'Картинка в картинке';

  @override
  String get plExitPictureInPicture => 'Выйти картинка в картинке';

  @override
  String get plPictureInPictureFailed =>
      'Не удалось запустить картинку в картинке. Попробуйте еще раз.';

  @override
  String get alignTitle => 'Выравнивание субтитров';

  @override
  String get alignAuto => 'Справочное выравнивание';

  @override
  String get alignManual => 'Ручное смещение';

  @override
  String get alignHistory => 'История выравнивания';

  @override
  String get alignIntro =>
      'Выберите SRT, который уже соответствует этому видео и использует тот же язык диалога. Выравнивание выполняется на этом устройстве.';

  @override
  String get alignSource => 'Текущий субтитр';

  @override
  String get alignReference => 'Выберите эталонную SRT';

  @override
  String get alignStart => 'Начать выравнивание';

  @override
  String get alignReading => 'Чтение файлов субтитров…';

  @override
  String get alignMatching => 'Сопоставление диалогов и проверка времени…';

  @override
  String get alignResult => 'Выравнивание готово к предварительному просмотру';

  @override
  String get alignReview => 'Выравнивание требует проверки';

  @override
  String get alignReviewHelp =>
      'Субтитры без изменений. Проверьте эталонную версию и язык или отрегулируйте задержку вручную.';

  @override
  String get alignApply => 'Использовать выровненную копию';

  @override
  String get alignPreview => 'Предварительный просмотр в плеере';

  @override
  String get alignOriginal => 'Вернуться к оригиналу';

  @override
  String get alignApplied => 'Выровненный субтитр применен';

  @override
  String get alignPreviewing =>
      'Предварительный просмотр выровненных субтитров';

  @override
  String get alignRetained => 'Вы можете вернуться к исходным субтитрам.';

  @override
  String get alignCoverage => 'Соответствующий диалог';

  @override
  String get alignError => 'Выдвижной анкер P95';

  @override
  String get alignScale => 'Масштаб временной шкалы';

  @override
  String get alignOffset => 'Смещение временной шкалы';

  @override
  String get alignInvalid => 'Неверные сигналы после выравнивания';

  @override
  String get alignEvidence =>
      'Метрики измеряют соответствие эталону, а не вероятность правильности. Поддерживаются только фиксированные и линейные поправки.';

  @override
  String get alignChooseFiles =>
      'Сначала выберите локальный субтитр SRT и другой эталонный SRT.';

  @override
  String get alignInsufficient =>
      'Слишком мало отдельных линий совпадают. Попробуйте ссылку на том же языке и версии.';

  @override
  String get alignReadFailed =>
      'Не удалось прочитать или обработать эти субтитры. Используйте действительные файлы SRT UTF-8 размером до 4 МБ и 12 000 сигналов.';

  @override
  String get alignApplyFailed =>
      'Не удалось переключить субтитры. Проверьте выбранную дорожку и повторите попытку.';

  @override
  String get alignSourceChanged =>
      'Выбранный субтитр изменен. Восстановите его или выполните выравнивание еще раз.';

  @override
  String get alignDelayHelp =>
      'Положительные значения показывают субтитры позже. Отрицательные значения показывают их раньше. Файл остается без изменений.';

  @override
  String get alignHistoryEmpty =>
      'В этом сеансе воспроизведения выравнивание не применялось.';

  @override
  String get alignHistorySession =>
      'История ведется для этого сеанса воспроизведения. Сгенерированные копии сохраняются в хранилище приложения.';

  @override
  String get alignCollapse => 'Свернуть и продолжить просмотр';

  @override
  String get alignPreviewAnchor => 'Перейти к проверке времени';

  @override
  String get alignReset => 'Сбросить задержку';

  @override
  String get alignReferenceSaved =>
      'Использовать сохраненные субтитры для распознавания речи';

  @override
  String get alignTvNoReference =>
      'Пока нет эталонных субтитров. Сначала загрузите подходящий SRT из онлайн-субтитров или используйте ручное смещение.';

  @override
  String get alignNoSource =>
      'Выберите внешний или сохраненный субтитр SRT для выравнивания. Встроенные и графические субтитры здесь не поддерживаются.';

  @override
  String get webPlaybackTitle => 'Веб-воспроизведение';

  @override
  String get webPlaybackDescription =>
      'Просматривайте общие медиафайлы в браузере в той же локальной сети.';

  @override
  String get webPlaybackEnabled => 'Включить воспроизведение через Интернет';

  @override
  String get webPlaybackInterface => 'Сетевой интерфейс';

  @override
  String get webPlaybackNoNetwork =>
      'Локальный IPv4-адрес не найден. Подключитесь к локальной сети и повторите попытку.';

  @override
  String get webPlaybackAddress => 'Адрес браузера';

  @override
  String get webPlaybackPreview => 'Открыть браузер';

  @override
  String get webPlaybackPairing => 'Подключите устройство';

  @override
  String get webPlaybackCode => 'Код сопряжения';

  @override
  String get webPlaybackCodeHelp =>
      'Откройте указанный выше адрес на другом устройстве и введите этот код. Это длится 5 минут.';

  @override
  String get webPlaybackRefreshCode => 'Новый код сопряжения';

  @override
  String get webPlaybackExpired =>
      'Срок действия кода истек. Получите новый код сопряжения.';

  @override
  String get webPlaybackShare => 'Общие папки';

  @override
  String get webPlaybackShareHelp =>
      'Доступ к общему доступу имеют только выбранные включенные папки. Отмена совместного доступа останавливает воспроизведение.';

  @override
  String get webPlaybackNoScopes =>
      'Добавьте папку в свою библиотеку и отсканируйте ее, прежде чем поделиться.';

  @override
  String get webPlaybackSessions => 'Сейчас смотрю';

  @override
  String get webPlaybackNoSessions =>
      'Ни одно устройство в данный момент не наблюдает.';

  @override
  String get webPlaybackEndSession => 'Завершить удаленное воспроизведение';

  @override
  String get webPlaybackDirect =>
      'Прямое воспроизведение · Оригинальное качество';

  @override
  String get webPlaybackKeepOpen =>
      'Держите приложение открытым. Поддерживаемые форматы зависят от браузера.';

  @override
  String get webPlaybackHttpNotice =>
      'Используйте в доверенной локальной сети. HTTP-трафик не шифруется. Остановка службы отключает все устройства.';

  @override
  String get webPlaybackFailed =>
      'Не удалось обновить веб-воспроизведение. Проверьте сеть и убедитесь, что порт 8090 свободен.';

  @override
  String get webPlaybackCopied => 'Адрес скопирован';

  @override
  String get webPlaybackStopped => 'Служба отключена';

  @override
  String get tvViewDetails => 'Посмотреть детали';

  @override
  String get tvSeekHint =>
      'Влево/вправо для предварительного просмотра · Подтвердить поиск · Назад для отмены';

  @override
  String get tvPreciseHint => 'Вверх — точный выбор';

  @override
  String get syncTitle => 'Общее пространство';

  @override
  String get syncDescription =>
      'Делитесь предпочтениями, идентификаторами ресурсов и историей просмотра. Учетные данные и разрешения устройства остаются локальными.';

  @override
  String get syncEnable => 'Включить синхронизацию пространства';

  @override
  String get syncDisable => 'Приостановить синхронизацию';

  @override
  String get syncNow => 'Синхронизировать сейчас';

  @override
  String get syncEnabled => 'Синхронизация с пространством включена';

  @override
  String get syncDisabled => 'Синхронизация пространства приостановлена';

  @override
  String get syncCoverageTitle => 'Что синхронизируется';

  @override
  String get syncCoverageEntry => 'Что синхронизируется';

  @override
  String get syncCoverageEntryHint =>
      'По типу источника вы можете узнать, синхронизируются ли соединения, пароли, медиа-каталоги и история просмотров.';

  @override
  String get syncCoverageIntro =>
      'После начала синхронизации пространство обрабатывает источники мультимедиа этого устройства, как показано ниже. Устройства, подключающиеся к пространству, получают эти источники автоматически.';

  @override
  String get syncCoverageSource => 'Источник';

  @override
  String get syncCoverageConnection => 'Подключение';

  @override
  String get syncCoverageSecret => 'Пароль';

  @override
  String get syncCoverageLibrary => 'Медиатека и история';

  @override
  String get syncCoverageNetwork => 'SMB, WebDAV, FTP, SFTP, S3';

  @override
  String get syncCoverageMediaServers => 'Jellyfin, Emby, Plex';

  @override
  String get syncCoverageCloudDrives => 'OneDrive, Dropbox, Google Диск.';

  @override
  String get syncCoverageLocal => 'Локальные папки, DLNA';

  @override
  String get syncCoverageAuto => 'Присоединяется';

  @override
  String get syncCoverageEncrypted => 'Зашифрованный';

  @override
  String get syncCoverageSynced => 'Синхронизировано';

  @override
  String get syncCoverageAccountFolder => 'Аккаунт и папка';

  @override
  String get syncCoverageSignInEach => 'Войдите в каждый';

  @override
  String get syncCoverageStaysLocal => 'Это устройство';

  @override
  String get syncCoverageNotSynced => 'Нет';

  @override
  String get syncCoverageNoteSecrets =>
      'Пароли и токены медиасервера синхронизируются в зашифрованном виде с помощью пробельного ключа; сервер их никогда не видит. Входы в облачный диск чередуются, поэтому каждое устройство само входит в одну и ту же учетную запись.';

  @override
  String get syncCoverageNoteWebdav =>
      'WebDAV включает Jianguoyun и 123 Cloud Drive.';

  @override
  String get syncCoverageNoteHistory =>
      'Существующая локальная история просмотров не импортируется автоматически.';

  @override
  String get syncCoverageNoteJoin =>
      'При присоединении к существующему пространству существующие источники этого устройства остаются вне него и возвращаются, если вы покинете его.';

  @override
  String get syncCoverageNoteDelete =>
      'Удаление синхронизированного соединения на одном устройстве удаляет его только с этого устройства.';

  @override
  String get syncCoverageAccept => 'Согласитесь и продолжайте';

  @override
  String syncCatalogProgress(int done, int total) {
    return 'Загрузка медиа-каталога: $done / $total';
  }

  @override
  String syncFailure(String code) {
    return 'Не удалось завершить синхронизацию ($code). Кэшированные данные сохраняются.';
  }

  @override
  String get syncMemberPaused =>
      'Срок действия плана Space истек или изменился, поэтому синхронизация для вас приостановлена. Свяжитесь с администратором Space.';

  @override
  String get syncSources => 'Общие источники';

  @override
  String get syncResources => 'Ресурсы и история просмотра';

  @override
  String get syncHistory => 'История просмотра';

  @override
  String get syncHistoryNotSynced =>
      'Этот носитель еще не синхронизирован. Проверьте его источник и статус синхронизации в настройках.';

  @override
  String get syncHistoryEmpty => 'Истории просмотров пока нет.';

  @override
  String get syncRestore => 'Восстановить эту точку';

  @override
  String get syncRestoreConfirm =>
      'Сохранить текущую точку в истории и начать новую сессию в выбранной точке?';

  @override
  String get syncConflict => 'Другое устройство изменило эти данные';

  @override
  String get syncConflictDescription =>
      'Ваше предложение сохранено. Просмотрите последнее состояние, прежде чем выбирать, какое изменение сохранить.';

  @override
  String get syncKeepMine => 'Оставь мою сдачу';

  @override
  String get syncKeepCloud => 'Использовать облачное состояние';

  @override
  String get syncCandidates => 'Кандидаты на офлайн-резюме';

  @override
  String get syncEmpty => 'Общие записи пока отсутствуют.';

  @override
  String get syncOnlyEpisode => 'Выбор субтитров: только на этом ресурсе';

  @override
  String get syncWholeSeries => 'Выбор субтитров: вся серия';

  @override
  String get syncReplace => 'Подтвердить замену контента';

  @override
  String get syncReplaceConfirm =>
      'Зарегистрировать новый идентификатор ресурса для этого контента? Его старая история просмотра останется с исходным ресурсом.';

  @override
  String get syncLegacyDatabase =>
      'Эта старая библиотека требует явной миграции. Его данные сохранились; сделайте резервную копию перед преобразованием.';

  @override
  String get syncPublicTemplate =>
      'Общий исходный шаблон и правила сканирования';

  @override
  String get syncScanRoots =>
      'Относительные корни сканирования (по одному на строку)';

  @override
  String get syncScanExclusions =>
      'Относительные исключения (по одному в строке)';

  @override
  String get syncMediaOverrides => 'Общие изображения и метаданные';

  @override
  String get syncHidden => 'Скрыть в этом аккаунте';

  @override
  String get syncTitleOverride => 'Отображать заголовок';

  @override
  String get syncOverviewOverride => 'Описание';

  @override
  String get syncArtworkKey => 'TMDB путь для плаката (необязательно)';

  @override
  String get syncDiscardCandidate =>
      'Сохраняйте точку помутнения и сохраняйте историю';

  @override
  String get syncStateWatched => 'Марк смотрел';

  @override
  String get syncStateUnwatched => 'Отметить как непросмотренное';

  @override
  String get syncStateClear => 'Очистить текущий прогресс';

  @override
  String get syncDevice => 'Устройство';

  @override
  String get syncEvent => 'Событие';

  @override
  String get syncCurrent => 'Текущая точка возобновления';

  @override
  String get syncRuleSaveFailed =>
      'Правило общих субтитров не сохранено; этот выбор воспроизведения остается локальным.';

  @override
  String get syncRevoke => 'Отменить доступ к синхронизации';

  @override
  String get syncRevokeConfirm =>
      'Отменить доступ к синхронизации для этого устройства? Его кэшированные данные остаются локальными. Вход в учетную запись и доступ к Relay независимы.';

  @override
  String get syncReactivate =>
      'Войдите еще раз, чтобы восстановить это устройство.';

  @override
  String get syncDevices => 'Синхронизировать устройства';

  @override
  String get syncThisDevice => 'Это устройство';

  @override
  String get syncSpaceTitle => 'Общее пространство';

  @override
  String get syncSpaceDescription =>
      'Делитесь своими медиафайлами и просматривайте историю на разных устройствах.';

  @override
  String get syncSpaceCreating => 'Создавая свое пространство…';

  @override
  String get syncSpacePreparingDevice =>
      'Подготовка устройства к синхронизации и удаленному доступу…';

  @override
  String get syncSpaceCreate => 'Создайте общее пространство';

  @override
  String get syncSpaceJoin => 'Присоединяйтесь с нового устройства';

  @override
  String get syncSpaceCreateHint =>
      'Электронная почта не нужна. Вы можете установить пароль для пространства. Это устройство становится администратором, а его источники и история просмотра перемещаются в новое пространство.';

  @override
  String get syncSpaceJoinHint =>
      'На устройстве, которое уже находится в этом месте, отсканируйте QR-код или введите код сопряжения для подтверждения. Источники и история этого устройства остаются конфиденциальными и возвращаются, если вы покинете его.';

  @override
  String get syncSpaceRecover => 'Освободить место';

  @override
  String get syncSpaceEmailRegisterAction => 'Зарегистрироваться';

  @override
  String get syncSpaceEmailLoginAction => 'Войти';

  @override
  String get syncSpaceRecoverAction => 'Восстановить';

  @override
  String get syncSpaceJoinAction => 'Присоединяйтесь';

  @override
  String get syncSpaceCreateAction => 'Создать';

  @override
  String get syncSpaceEmailRegisterHint =>
      'Зарегистрируйтесь с помощью кода, отправленного на вашу электронную почту, затем войдите в систему.';

  @override
  String get syncSpaceEmailRegister =>
      'Создать учетную запись электронной почты';

  @override
  String get syncSpaceEmailLoginHint =>
      'Для людей, у которых уже есть учетная запись электронной почты.';

  @override
  String get syncSpaceEmailLogin => 'Войти с помощью электронной почты';

  @override
  String get syncSpaceEmailFooter =>
      'Войдите с помощью электронной почты. Вы можете установить пароль для разблокировки сохраненных паролей служб на новых устройствах.';

  @override
  String get syncSpaceEmailSection => 'Учетная запись электронной почты';

  @override
  String get syncSpaceRecoverHint =>
      'Если вы связали адрес электронной почты, войдите с его помощью. В противном случае введите идентификатор пространства и пароль пространства. Найдите идентификатор пространства в настройках пространства.';

  @override
  String get syncSpaceJoinByDevice => 'Присоединяйтесь с другого устройства';

  @override
  String get syncSpaceJoinExisting =>
      'Присоединяйтесь к существующему пространству';

  @override
  String get syncSpaceRecommended => 'Без электронной почты';

  @override
  String get syncSpaceRecoveryKey => 'Ключ восстановления';

  @override
  String get syncSpaceRecoveryWarning =>
      'Храните этот ключ в надежном месте. Он может предоставить доступ к вашему общему пространству. Если все устройства и этот ключ потеряны, пространство невозможно восстановить.';

  @override
  String get syncSpaceNoKey =>
      'На этом устройстве нет сохраненного ключа восстановления. Вы можете создать запасной ключ.';

  @override
  String get syncSpaceCopyKey => 'Копировать ключ';

  @override
  String get syncSpaceSavedKey => 'Я сохранил ключ';

  @override
  String get syncSpaceRotateKey => 'Заменить ключ восстановления';

  @override
  String get syncSpaceRotateWarning =>
      'Предыдущий ключ восстановления перестанет работать. Сопряженные устройства остаются подключенными. Сохраните запасной ключ.';

  @override
  String get syncSpaceWaiting =>
      'Попросите администратора открыть на подключённом устройстве раздел «Общий доступ и синхронизация» → «Добавить устройство», затем отсканировать или ввести этот код.';

  @override
  String get syncSpaceExpires =>
      'Действует 5 минут. Никакие данные не передаются до тех пор, пока существующее устройство не одобрит их.';

  @override
  String syncSpaceSafetyCode(String code) {
    return 'Код безопасности $code';
  }

  @override
  String get syncSpaceKeyWaiting =>
      'На устройстве, которое уже синхронизирует пароли, откройте «Общий доступ и синхронизация» → «Управление устройствами» → «Добавить устройство». Отсканируйте этот QR-код и подтвердите.';

  @override
  String get syncSpaceKeyMissing =>
      'Пароли еще не синхронизированы с этим устройством';

  @override
  String get syncSpaceKeyMissingDescription =>
      'Разблокируйте это устройство с помощью пароля Space.';

  @override
  String get syncSpaceGetKey => 'Получить с другого устройства';

  @override
  String get syncSpaceApprove => 'Добавить устройство';

  @override
  String get syncSpaceVerify =>
      'Проверьте имя устройства и код сопряжения. Одобрение дает этому устройству доступ к общей библиотеке и удаленным медиа-сервисам.';

  @override
  String get syncSpaceReject => 'Отклонить';

  @override
  String get syncSpaceCode => 'Код сопряжения';

  @override
  String get syncSpaceScan => 'Отсканируйте QR-код нового устройства.';

  @override
  String get syncSpaceCameraFallback =>
      'Камера недоступна или доступ запрещен. Вернитесь назад и введите код сопряжения.';

  @override
  String get syncSpaceRequestFailed =>
      'Проверьте соединение и ключ или код. Если срок сопряжения истек или оно было отклонено, получите новый код.';

  @override
  String get syncSpaceRetry => 'Получить новый код';

  @override
  String get syncSpaceLeave => 'Отключите это пространство';

  @override
  String get syncSpaceLeaveWarning =>
      'Чтобы снова присоединиться, войдите в систему, используя связанный адрес электронной почты или используйте идентификатор пространства и пароль пространства. При отключении прекращается синхронизация и удаленный доступ на этом устройстве. Он удаляет источники пространства, историю просмотра и настройки здесь и восстанавливает предыдущий локальный контент.';

  @override
  String get syncSpaceLinkAccount =>
      'Привяжите учетную запись электронной почты';

  @override
  String get syncSpaceAccountLinked => 'Аккаунт электронной почты связан';

  @override
  String get syncSpaceAccountDescription =>
      'Свяжите адрес электронной почты, чтобы получить доступ к этому пространству.';

  @override
  String get syncSpaceAccountConflict =>
      'Эта учетная запись или пространство уже связано. Используйте существующее пространство; данные из разных пространств не объединяются автоматически.';

  @override
  String get remoteSpaceHint =>
      'Удаленный доступ предоставляется вашим пространством. Управляйте устройствами и доступом в настройках Space.';

  @override
  String get remoteSpaceJoinHint =>
      'Присоединяйтесь к пространству в настройках, чтобы автоматически получать доступ к его удаленным медиа-сервисам.';

  @override
  String get userFeedback => 'Отзывы пользователей';

  @override
  String get userFeedbackPlaceholder =>
      'Что случилось? Чего ты ожидал? Пожалуйста, избегайте паролей или другой конфиденциальной информации.';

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
      'Не удалось отправить отзыв. Пожалуйста, попробуйте еще раз.';

  @override
  String get userFeedbackRequired => 'Пожалуйста, введите описание.';

  @override
  String get userFeedbackRequiredLabel => ' (Обязательно)';

  @override
  String get userFeedbackUnavailable =>
      'Обратная связь на данный момент недоступна. Пожалуйста, повторите попытку позже.';

  @override
  String get userFeedbackMessage => 'Описание';

  @override
  String get updateCheck => 'Проверьте наличие обновлений';

  @override
  String get updateChecking => 'Проверка…';

  @override
  String updateAvailable(String version) {
    return 'Доступна новая версия $version.';
  }

  @override
  String get updateViewRelease => 'Посмотреть обновление';

  @override
  String get updateLater => 'Позже';

  @override
  String get updateIgnore => 'Игнорировать эту версию';

  @override
  String get updateCurrent => 'Вы используете последнюю доступную версию.';

  @override
  String get updateRequiredTitle => 'Требуется обновление';

  @override
  String get updateRequiredSync =>
      'Обновите OpenPlayX, чтобы возобновить синхронизацию с пространством.';

  @override
  String get updateAppleTvInstructions =>
      'На Apple TV откройте App Store, найдите OpenPlayX и выберите «Обновить».';

  @override
  String get updateCheckFailed =>
      'Не удалось проверить наличие обновлений. Пожалуйста, попробуйте еще раз.';

  @override
  String get updateOpenFailed => 'Не удалось открыть страницу обновления.';

  @override
  String get connectorBindTitle => 'Привязать Connector';

  @override
  String get connectorBindHint =>
      'Создайте код сопряжения на странице Connector, затем отсканируйте или введите его здесь.';

  @override
  String connectorBindConfirm(String name, String space, String code) {
    return 'Привязать «$name» к этому пространству?\n\nПробел: $space\nКод сопряжения: $code\n\nУстройства в этом пространстве смогут получить доступ к медиа-сервисам, опубликованным этим Connector.';
  }

  @override
  String get connectorBindApprove => 'Просмотрите и привяжите';

  @override
  String get connectorBindScan => 'Сканируйте QR-код Connector';

  @override
  String get connectorBindDone =>
      'Привязка одобрена. Connector автоматически завершит подключение.';

  @override
  String get connectorBindInvalid =>
      'Введите действительный 10-значный код сопряжения Connector или отсканируйте его QR-код.';

  @override
  String get connectorBindExpired =>
      'Срок действия этого кода сопряжения истек или уже использовался. Создайте новый код на Connector.';

  @override
  String get connectorBindFailed =>
      'Не удалось связать этот Connector. Проверьте подключение и убедитесь, что это устройство является администратором пространства.';

  @override
  String get connectorBindAdminRequired =>
      'Отсканируйте код Connector на устройстве администратора пространства.';

  @override
  String get connectorKeyTitle => 'Разрешить синхронизацию паролей';

  @override
  String connectorKeyConfirm(String name) {
    return 'Разрешить «$name» синхронизировать пароли мультимедиа?\n\nПриложение шифрует ключ пробела только для этого Connector. Он использует ключ для безопасного обмена паролями своих служб, чтобы ваши устройства могли войти в систему. Он также может расшифровывать другие пароли, сохраненные в Space.';
  }

  @override
  String get connectorKeyApprove => 'Авторизовать';

  @override
  String get connectorKeyNeedsScan =>
      'Отсканируйте QR-код на Connector. Введенный код сопряжения не может использовать общий ключ шифрования.';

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
      'У пространства может быть несколько администраторов. Администраторы утверждают устройства и привязки Connector; участники могут синхронизировать и воспроизводить общие медиафайлы.';

  @override
  String get syncSpaceOverview => 'Детали пространства';

  @override
  String get syncSpaceOverviewHint =>
      'Все, что связано с этим пространством: учетная запись, устройства, коннекторы, сервисы и общие ресурсы.';

  @override
  String get syncSpaceId => 'Идентификатор пространства';

  @override
  String get syncSpaceLinkedEmail => 'Связанный адрес электронной почты';

  @override
  String get syncSpaceNoEmail => 'Не связано';

  @override
  String get syncSpaceE2eeKey => 'Сквозной ключ';

  @override
  String get syncSpaceKeyReady => 'Установлен';

  @override
  String get syncSpaceKeyBackedUp =>
      'Установлен · можно восстановить с помощью ключа восстановления';

  @override
  String get syncSpaceKeyNone => 'Не настроено';

  @override
  String get syncSpaceRecoveryVersion => 'Версия ключа восстановления';

  @override
  String get syncSpaceRoles => 'Роли';

  @override
  String syncSpaceRoleCounts(int admins, int members) {
    return 'Администраторы $admins · Участники $members';
  }

  @override
  String get syncSpaceResourceSummary => 'Ресурсы';

  @override
  String syncSpaceResourceCounts(int sources, int resources) {
    return 'Общие источники $sources · Ресурсы $resources';
  }

  @override
  String get syncSpaceConnectors => 'Связанные соединители';

  @override
  String get syncSpaceNoConnectors =>
      'Никакой Connector не привязан к этому Пространству.';

  @override
  String get syncSpaceServices => 'Медиа-услуги';

  @override
  String get syncSpaceNoServices => 'Медиа-сервисов пока нет.';

  @override
  String get syncSpaceStatusEnabled => 'Включено';

  @override
  String get syncSpaceStatusDisabled => 'Отключено';

  @override
  String get syncSpaceDeviceRevoked => 'Отозван';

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
  String get syncProgressUploads => 'Загрузка прогресса воспроизведения';

  @override
  String get syncProgressQueued => 'Ожидание загрузки';

  @override
  String get syncProgressQueuedHint =>
      'Загружается автоматически при подключении.';

  @override
  String get syncProgressUnmapped => 'Ожидание добавления медиафайла';

  @override
  String get syncProgressUnmappedHint =>
      'Автоматически ставится в очередь после регистрации ресурса.';

  @override
  String get syncProgressUploadsFooter =>
      'Только прогресс воспроизведения. Ход загрузки каталога отображается вверху.';

  @override
  String get serverEnvironment => 'Серверная среда';

  @override
  String get serverProduction => 'Производственный сервер';

  @override
  String get serverTest => 'Тестовый сервер (api-local)';

  @override
  String get serverEnvironmentDescription =>
      'Перезапустите приложение после переключения серверов.';

  @override
  String get serverSwitchTitle => 'Сменить сервер при следующем запуске?';

  @override
  String get serverSwitchDescription =>
      'Каждый сервер имеет отдельные локальные данные и учетные данные. Первое посещение тестового сервера начинается пустым. Обратное переключение восстанавливает ваши производственные данные. Медиа-файлы не удаляются. Полностью закройте все окна приложений и откройте их снова, чтобы применить изменения.';

  @override
  String get serverRestartRequired => 'Требуется перезагрузка';

  @override
  String get serverRestartDescription =>
      'Выбор сохранен. Полностью закройте все окна приложений и откройте их снова. До тех пор это приложение продолжает использовать свой текущий сервер и данные.';

  @override
  String get syncWatchGroup => 'Группа просмотра';

  @override
  String get syncWatchGroupDefault => 'Группа наблюдения по умолчанию';

  @override
  String get syncWatchGroupIndependent =>
      'Смотреть самостоятельно (новая группа)';

  @override
  String get syncWatchGroupName => 'Название группы';

  @override
  String get syncWatchGroupHint =>
      'Устройства в группе совместно используют просмотр прогресса. Все группы могут просматривать общие медиафайлы.';

  @override
  String get syncWatchGroupChangeHint =>
      'Это устройство будет использовать прогресс просмотра новой группы. Прежний прогресс и все, что играло, теперь остается в старой группе.';

  @override
  String get syncScanImage => 'Сканируйте QR-код с фотографии';

  @override
  String get syncScanImageFailed =>
      'Действительный QR-код не найден. Выберите текущий скриншот сопряжения.';

  @override
  String get spaceManagementTitle => 'Обмен и синхронизация';

  @override
  String get spaceHomeHint =>
      'Управляйте общими мультимедиа, группами просмотра и подключенными устройствами.';

  @override
  String get spaceFamilyWatching => 'Семейный просмотр';

  @override
  String get spaceViewingGroups => 'Группы просмотра';

  @override
  String get spaceDevicesTitle => 'Управление устройствами';

  @override
  String get spaceMediaConnections => 'Медиатека и подключения';

  @override
  String get spaceSharedMedia => 'Общий контент';

  @override
  String get spaceConnections => 'Удаленный доступ';

  @override
  String get spaceConnectionDetails => 'Relay подключение и диагностика';

  @override
  String get spaceSettingsTitle => 'Настройки пространства';

  @override
  String get spaceSyncPreferences => 'Подробности синхронизации';

  @override
  String get spaceAccountRecovery => 'Управление аккаунтом';

  @override
  String get spaceThisViewingGroup => 'Группа этого устройства';

  @override
  String get spaceSearchResources => 'Поиск ресурсов по названию';

  @override
  String get spaceShowMore => 'Показать больше';

  @override
  String get subtitleSize => 'Размер субтитров';

  @override
  String get subtitleDefaultLanguage => 'Язык субтитров по умолчанию';

  @override
  String get asrOpenAiCompatible => 'OpenAI-совместимый';

  @override
  String get errSelectSmbShare => 'Сначала выберите общий ресурс SMB.';

  @override
  String get errConfigureSmbShare => 'Настройте целевой общий ресурс SMB.';

  @override
  String get errTargetFolderIsFile => 'Целевая папка представляет собой файл.';

  @override
  String get errPartialDestinationChanged =>
      'Частично пункт назначения изменен.';

  @override
  String get errInvalidDestinationName => 'Недопустимое имя файла назначения.';

  @override
  String get errWriteFolderRelative =>
      'Папка должна находиться относительно корня источника.';

  @override
  String get errTransferTooLarge => 'Файл больше ожидаемого.';

  @override
  String get errTransferIncomplete => 'Передача файлов не завершена.';

  @override
  String get errDestinationNotDirectory => 'Назначение не является каталогом.';

  @override
  String get errSourceNotWritable => 'Целевой источник недоступен для записи.';

  @override
  String get errTransferCancelled => 'Перенос отменен.';

  @override
  String get errTransferSameNameLimit =>
      'Слишком много файлов с одинаковым именем.';

  @override
  String get syncEventPause => 'Приостановлено';

  @override
  String get syncEventComplete => 'Завершено';

  @override
  String get syncEventExit => 'Плеер закрыт';

  @override
  String get syncEventSeekBefore => 'Прежде чем искать';

  @override
  String get syncEventProgress => 'Прогресс сохранен.';

  @override
  String get syncEventStart => 'Воспроизведение началось';

  @override
  String get syncEventBackground => 'Приложение в фоновом режиме';

  @override
  String get syncEventMarkWatched => 'Отмечено как просмотренное';

  @override
  String get syncEventMarkUnwatched => 'Помечено как непросмотренное';

  @override
  String get syncEventClear => 'Прогресс очищен';

  @override
  String get syncEventRestoreBefore => 'Прежде чем восстановить прогресс';

  @override
  String get syncEventRestore => 'Прогресс восстановлен';

  @override
  String get billingPaymentIssue =>
      'Возникла проблема с оплатой продления. Обновите способ оплаты, на который вы подписались.';

  @override
  String get billingConfirmed => 'Ваша подписка обновлена.';

  @override
  String get billingMemberCount => 'Участники пространства';

  @override
  String get billingRelayTraffic => 'Relay трафик';

  @override
  String billingRelayUsage(String used, String total) {
    return '$used / $total ГБ';
  }

  @override
  String billingRenewsOn(String date) {
    return 'Обновляет $date';
  }

  @override
  String billingAccessEnds(String date) {
    return 'Автопродление отключено. Доступ заканчивается $date.';
  }

  @override
  String get billingContactAdmin =>
      'Свяжитесь с администратором Space, чтобы изменить план.';

  @override
  String get billingRelayContactAdmin =>
      'В этом пространстве закончился трафик Relay. Свяжитесь с администратором Space или дождитесь следующего расчетного периода.';

  @override
  String get billingMemberLimit =>
      'В этом пространстве достигнут лимит участников. Выберите существующего участника для этого устройства или просмотрите свои планы.';

  @override
  String get billingLocalPlayback =>
      'Участники разделяют этот план. Локальное воспроизведение всегда доступно.';

  @override
  String get billingFamilyPlans => 'Семья';

  @override
  String get billingContinue => 'Продолжить';

  @override
  String get billingConfirmPlan => 'Подтвердить план';

  @override
  String billingChannel(String channel) {
    return 'Канал оплаты: $channel';
  }

  @override
  String get billingRenewalTerms =>
      'Оплата производится ежемесячно и автоматически продлевается. Проверьте окончательную сумму и дату продления, в которую вы платите.';

  @override
  String get billingChangeTerms =>
      'При оформлении заказа проверьте окончательную сумму, пропорциональное соотношение и дату вступления изменения в силу.';

  @override
  String get billingCancelTerms =>
      'Отключите автопродление там, где вы подписались. Ваш платный план действует в течение этого расчетного периода, затем применяются бесплатные лимиты.';

  @override
  String get billingManageTerms =>
      'Управляйте продлением, обновляйте способ оплаты или просматривайте счета, на которые вы подписались.';

  @override
  String get billingTitle => 'Подписка';

  @override
  String get billingLoginRequired =>
      'Перед покупкой войдите в систему и привяжите свою учетную запись в настройках Space.';

  @override
  String get billingUnavailable =>
      'Информация о подписке недоступна. Пожалуйста, повторите попытку позже.';

  @override
  String get billingNotConfigured => 'Подписки пока недоступны.';

  @override
  String get billingRefresh => 'Обновить использование';

  @override
  String get billingRestore => 'Восстановление покупок';

  @override
  String get billingRestoreDone => 'Подписка восстановлена.';

  @override
  String get billingRestoreNothing => 'Нет покупок для восстановления.';

  @override
  String get billingManage => 'Управление подпиской';

  @override
  String get billingBuy => 'Подписаться';

  @override
  String get billingUsed => 'Б/у';

  @override
  String get billingAvailable => 'Доступно';

  @override
  String get billingReserved => 'Зарезервировано для активных сессий';

  @override
  String get billingHeld => 'Ожидание сверки использования';

  @override
  String get billingExpiry => 'Текущий период заканчивается';

  @override
  String billingNextPlan(String plan, String date) {
    return 'Изменения $plan на $date';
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
      'Продукты магазина или подписки недоступны на этом устройстве.';

  @override
  String get billingPurchaseFailed =>
      'Не удалось подтвердить покупку. Обновите или восстановите покупки и повторите попытку.';

  @override
  String get billingPlanFree => 'Бесплатно';

  @override
  String get billingPlanFamily6 => 'Семейный базовый номер';

  @override
  String get billingPlanFamily12 => 'Семейный Плюс';

  @override
  String get billingPlanRelay30 => 'Relay Свет';

  @override
  String get billingPlanRelay100 => 'Relay Стандарт';

  @override
  String get billingPlanRelay500 => 'Relay Большой';

  @override
  String get billingRestoreBeforeChange =>
      'Восстановите свои покупки, прежде чем менять эту подписку.';

  @override
  String get billingPurchaseInProgress =>
      'Покупка уже происходит. Завершите его или повторите попытку позже.';

  @override
  String get billingQuotaExhausted =>
      'В этом пространстве закончился трафик Relay. Обновите подписку или дождитесь следующего расчетного периода.';

  @override
  String get billingIntro => 'Дома немного больше места для всех.';

  @override
  String get billingCurrentPlan => 'Текущий план';

  @override
  String get billingNoSubscription => 'Подписка не требуется';

  @override
  String get billingFreeDescription =>
      'Вы можете использовать его даже без подписки.';

  @override
  String get billingChoosePlan => 'Выберите свой план';

  @override
  String get billingPricePending => 'Цена недоступна';

  @override
  String billingMonthlyTraffic(String amount) {
    return '$amount ГБ/мес.';
  }

  @override
  String billingMembers(int count) {
    return 'Члены семьи $count';
  }

  @override
  String billingSpeed(String amount) {
    return 'До $amount МБ/с';
  }

  @override
  String get usageTitle => 'Использование';

  @override
  String usageAmount(String amount) {
    return '$amount ГБ';
  }

  @override
  String usageTotal(String amount) {
    return 'из $amount ГБ в этом цикле';
  }

  @override
  String usageUsed(String amount) {
    return '$amount ГБ использовано';
  }

  @override
  String get usageExhausted => 'Использовано';

  @override
  String usageProgress(String used, String total) {
    return '$used GB используется из $total GB.';
  }

  @override
  String usageRenews(String date) {
    return 'Пособие обновляется $date';
  }

  @override
  String usageEnds(String date) {
    return 'Текущий цикл заканчивается $date';
  }

  @override
  String get usageViewPlans => 'Планы';

  @override
  String get usageScope =>
      'Это разрешение используется только при переводах через официальный Relay. Локальные соединения и ваш собственный Relay разделены.';

  @override
  String get usageNotEnabled =>
      'Отслеживание использования пока недоступно. Ваш план появится здесь, как только он будет включен.';

  @override
  String get plAudioCdRequired =>
      'Файлы CDA указывают на аудио компакт-диск. Откройте трек с оптического привода Windows, вставив оригинальный диск.';

  @override
  String get plProtectedAudioUnsupported =>
      'Этот звук зашифрован. Защищенное воспроизведение Audible/AAX не поддерживается; выберите авторизованный незашифрованный аудиофайл.';

  @override
  String get tvSettingsDescription =>
      'Настройте воспроизведение, субтитры, внешний вид и обмен информацией.\nОткройте настройку, чтобы получить дополнительные параметры.';

  @override
  String get videoCacheTitle => 'Видеокэш';

  @override
  String get videoCacheDescription =>
      'Сохраняет на этом устройстве индексы видео, недавно просмотренные данные и загруженные данные для опережающего чтения. Сохраняется при перезапуске приложения.';

  @override
  String get videoCacheSize => 'Ограничение кэша';

  @override
  String get videoCacheLimitDescription =>
      'Последние использованные видеоданные автоматически удаляются при заполнении.';

  @override
  String get videoCacheUsed => 'Кэшированные данные';

  @override
  String get videoCacheClear => 'Очистить кэш видео';

  @override
  String get videoCacheClearTitle => 'Очистить кэш видео?';

  @override
  String get videoCacheClearDescription =>
      'Удаляет кэшированные индексы и сегменты видео. Исходные видео и история воспроизведения сохраняются. Воспроизводимые в данный момент видео могут ненадолго перебуферизоваться.';

  @override
  String get videoCacheCleared => 'Кэш видео очищен.';

  @override
  String get videoCacheClearFailed =>
      'Не удалось очистить видеокэш. Попробуйте еще раз.';

  @override
  String get videoCacheDisabled => 'Выкл.';

  @override
  String get videoCacheUnavailable => 'Недоступно';

  @override
  String get plInfoDynamicRange => 'Исходный динамический диапазон';

  @override
  String get plInfoVideoOutput => 'Выход дисплея';

  @override
  String get plInfoRenderer => 'Видео рендерер';

  @override
  String aiToolCallsSummary(int count) {
    return 'Вызовы инструментов · $count';
  }

  @override
  String get aiReasoningDetails => 'Рассуждение';

  @override
  String get deviceEnrollmentTitle => 'Настроить это устройство';

  @override
  String deviceEnrollmentCount(int used, int limit) {
    return 'Устройства: $used/$limit';
  }

  @override
  String get deviceEnrollmentFull =>
      'Лимит вашего устройства исчерпан. Выберите устройство, на котором хотите выйти, и замените его этим.';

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
      'Выбранное устройство будет отключено и потеряет доступ. История просмотра останется, и это устройство будет использовать свою группу просмотра.';

  @override
  String get deviceEnrollmentAuthRequired =>
      'Войдите еще раз с учетной записью администратора пространства, чтобы управлять устройствами.';

  @override
  String get deviceEnrollmentRefresh => 'Обновить устройства';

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
  String get pairingDeviceHeading => 'Добавить устройство просмотра';

  @override
  String get pairingDevicePrepare =>
      'На новом устройстве выберите «Присоединиться к существующему пространству» и оставьте QR-код на экране.';

  @override
  String get pairingDeviceReview =>
      'Проверьте имя устройства и выберите его группу просмотра. Он присоединяется только после вашего подтверждения.';

  @override
  String get pairingConnectorHeading => 'Подключите свои медиа-сервисы';

  @override
  String get pairingConnectorPrepare =>
      'В менеджере Connector откройте Настройки → Привязка пространства → Создать код сопряжения. Держите код на экране.';

  @override
  String get pairingConnectorReview =>
      'Перед подтверждением проверьте имя Connector. Опубликованные медиа-услуги будут доступны этому пространству.';

  @override
  String get pairingPrepare => 'Подготовьтесь на другом устройстве';

  @override
  String get pairingConfirm => 'Проверьте перед подтверждением';

  @override
  String get pairingManual => 'Вместо этого введите код сопряжения';

  @override
  String get pairingCodeHint =>
      'Используйте код, показанный на другом устройстве, или вставьте ссылку на сопряжение. Срок действия соответствует генерирующему устройству; если срок его действия истек, сгенерируйте там новый код.';

  @override
  String get pairingReview => 'Далее: просмотреть подробности';

  @override
  String get pairingScanHint =>
      'Отсканируйте QR-код, показанный на другом устройстве. Прежде чем что-либо добавлять, вы просмотрите детали.';

  @override
  String get billingPrivacyPolicy => 'Политика конфиденциальности';

  @override
  String get billingTermsOfUse => 'Условия использования';

  @override
  String get accountDeleteTitle => 'Удалить аккаунт';

  @override
  String get accountDeleteDescription =>
      'Удалите свою учетную запись навсегда и выйдите из нее на всех устройствах.';

  @override
  String get accountDeleteConfirmBody =>
      'Ваша учетная запись OpenPlayX будет окончательно удалена, и вы выйдете из нее на всех устройствах. Отмените любую активную подписку отдельно в App Store, Google Play или на веб-сайте, на котором вы подписались.';

  @override
  String get accountDeleteConfirmAction => 'Удалить навсегда';

  @override
  String get spacePasswordTitle => 'Космический пароль';

  @override
  String get spacePasswordSetup => 'Установить пароль пространства';

  @override
  String get spacePasswordUnlock => 'Разблокировать пространство';

  @override
  String get spacePasswordChange => 'Изменить пароль пространства';

  @override
  String get spacePasswordHint =>
      'Необязательно. Используйте не менее 12 символов, чтобы разблокировать поддерживаемые сохраненные учетные данные службы на новых устройствах. Ваш пароль от пространства не отправляется на сервер.';

  @override
  String get spacePasswordUnlockHint =>
      'Введите пароль своего пространства один раз, чтобы разблокировать сохраненные пароли служб на этом устройстве.';

  @override
  String get spacePasswordConfirm => 'Подтвердите пароль пространства';

  @override
  String get spacePasswordPrevious => 'Текущий пароль пространства';

  @override
  String get spacePasswordInvalid =>
      'Пароль неверен, или зашифрованная резервная копия изменилась. Пожалуйста, попробуйте еще раз.';

  @override
  String get spacePasswordLength =>
      'Используйте не менее 12 символов и не более 1024 байтов (UTF-8).';

  @override
  String get spacePasswordMismatch => 'Пароли не совпадают.';

  @override
  String get spacePasswordForgot => 'Забыл пароль от пространства';

  @override
  String get spacePasswordReset => 'Сбросить пароль пространства';

  @override
  String get spacePasswordResetWarning =>
      'Сброс заменяет ключ шифрования. Сохраненные учетные данные зашифрованной службы необходимо будет ввести снова; история библиотеки и часов остается. Вам необходимо снова войти в связанную учетную запись электронной почты.';

  @override
  String get spacePasswordLegacyMissing =>
      'Это устройство не содержит существующего ключа шифрования. Получите доступ с существующего устройства или выполните сброс с помощью связанной учетной записи электронной почты и снова введите учетные данные службы.';

  @override
  String get spacePasswordFailed =>
      'Проверьте подключение и повторите попытку. Если другое устройство изменило пароль, откройте эту страницу повторно.';

  @override
  String get spacePasswordRemember =>
      'Сохраните этот пароль. Отдельного ключа восстановления нет. Если ни одно устройство не может разблокировать пространство, связанная учетная запись электронной почты может сбросить его, но сохраненные учетные данные службы необходимо ввести снова.';

  @override
  String get spacePasswordSpaceId => 'Идентификатор пространства';

  @override
  String get spacePasswordRecoverHint =>
      'Если вы связали адрес электронной почты, войдите с его помощью. В противном случае введите идентификатор пространства и пароль пространства. Найдите идентификатор пространства в настройках пространства.';

  @override
  String get spacePasswordLegacyRecovery => 'Устаревший ключ восстановления';

  @override
  String get spacePasswordSkip => 'Не сейчас';

  @override
  String get spacePasswordSkipHint =>
      'Новым устройствам требуется пароль или токен для каждой службы. Это устройство может их запомнить.';

  @override
  String get extLocalToken => 'Токен на этом устройстве';

  @override
  String get extLocalTokenHint =>
      'Этот токен остается на этом устройстве. Вы можете использовать услугу без пароля вашего пространства.';

  @override
  String get spacePasswordAnonymousSkipHint =>
      'Без связанного адреса электронной почты или пароля пространства потеря всех подключенных устройств означает, что это пространство невозможно восстановить. Вы сможете привязать адрес электронной почты позже в настройках чат-группы.';

  @override
  String get flowNext => 'Продолжить';

  @override
  String get flowDetails => 'Узнать больше';

  @override
  String get flowEmailTitle => 'Какой у вас адрес электронной почты?';

  @override
  String get flowEmailHint =>
      'Мы отправим вам код подтверждения по электронной почте.';

  @override
  String get flowCodeTitle => 'Проверьте свою электронную почту';

  @override
  String get flowAccountTitle => 'Выберите пароль для входа';

  @override
  String get flowAccountHint =>
      'Минимум 12 символов для входа в свою учетную запись.';

  @override
  String get flowSyncTitle => 'Синхронизировать пароли сервисов?';

  @override
  String get flowSyncHint =>
      'Используется для восстановления этого места и разблокировки сохраненных учетных данных службы на новых устройствах — отдельно от пароля для входа в электронную почту.';

  @override
  String get flowEnableSync => 'Включить синхронизацию паролей';

  @override
  String get flowNewTitle => 'Выберите пароль пространства';

  @override
  String get flowNewHint =>
      'Минимум 12 символов. Используется для восстановления места на новых устройствах отдельно от пароля для входа в электронную почту.';

  @override
  String get flowConfirmTitle => 'Введите его еще раз';

  @override
  String get flowConfirmHint => 'Введите новый пароль пространства еще раз.';

  @override
  String get flowUnlockTitle => 'Разблокировать сохраненные сервисные пароли';

  @override
  String get flowUnlockHint =>
      'Вам нужно разблокировать это устройство только один раз.';

  @override
  String get flowCurrentTitle => 'Введите текущий пароль пространства';

  @override
  String get flowCurrentHint => 'Подтвердите его, затем выберите новый пароль.';

  @override
  String get flowResetTitle => 'Запустить синхронизацию паролей снова?';

  @override
  String get flowResetHint =>
      'Вам нужно будет снова ввести сервисные пароли. Ваша библиотека и история просмотра останутся.';

  @override
  String get flowResetContinue => 'Продолжить подтверждение аккаунта';

  @override
  String get flowResetVerify =>
      'Подтвердите свою учетную запись электронной почты';

  @override
  String get flowResetVerifyHint =>
      'Введите пароль для входа в учетную запись.';

  @override
  String get flowSpaceIdTitle => 'Введите идентификатор своего места';

  @override
  String get flowSpaceIdHint =>
      'Найдите его в настройках Space на исходном устройстве.';

  @override
  String get flowPasswordSaved => 'Синхронизация паролей включена';

  @override
  String get flowPasswordChanged => 'Пароль пространства изменен';

  @override
  String get flowPasswordReset => 'Сброс пароля пространства';

  @override
  String get flowPasswordUnlocked => 'Это устройство разблокировано';

  @override
  String get flowAnonymousWarning =>
      'Если вы пропустите пароль, сохраните подключенное устройство. Без электронной почты или пароля потеря всех устройств означает, что вы не сможете восстановить это пространство.';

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
  String get flowDeviceLocked => 'Разблокировать на этом устройстве';

  @override
  String get spaceHomeIdentity => 'Мое пространство';

  @override
  String get spaceHomeDaily => 'Используйте на своих устройствах';

  @override
  String get spaceHomeManage => 'Управляйте своим пространством';

  @override
  String get spaceHomeDevicesHint =>
      'Посмотреть устройства в этом пространстве';

  @override
  String get spaceHomeMediaHint =>
      'Выбирайте источники мультимедиа для обмена и просмотра общих медиафайлов.';

  @override
  String get spaceHomeRemoteHint =>
      'Управление домашними соединителями, общими службами и использованием Relay.';

  @override
  String get spaceHomeAccountHint =>
      'Управление электронной почтой и вход в систему';

  @override
  String get spaceRemotePurpose =>
      'Доступ к услугам на дому во время отсутствия';

  @override
  String get spaceRemoteHint =>
      'Привяжите свой домашний Connector и пользуйтесь сервисами, которые он публикует.';

  @override
  String get spaceConnectorMeaning =>
      'Connector подключается к вашим домашним услугам';

  @override
  String get spaceConnectorMeaningHint =>
      'Подключает домашние службы, такие как NAS, к этому пространству.';

  @override
  String get spaceRelayMeaning => 'Relay обеспечивает удаленный путь';

  @override
  String get spaceRelayMeaningHint =>
      'Пересылает соединения между приложением и Connector; узел выбирается автоматически.';

  @override
  String get spaceRemoteEmpty => 'Домашнее устройство еще не подключено';

  @override
  String get spaceRemoteEmptyHint =>
      'Выполните следующие действия, чтобы установить и связать Connector на домашнем компьютере или NAS.';

  @override
  String get spaceDiagramPhone => 'Ваш телефон';

  @override
  String get spaceDiagramForward => 'Удаленная переадресация';

  @override
  String get spaceDiagramHome => 'Дома';

  @override
  String get spaceDiagramConnect => 'Подключает услуги';

  @override
  String get spaceDiagramServices => 'Услуги на дому';

  @override
  String get spaceDiagramAutomatic => 'Узел Relay выбирается автоматически';

  @override
  String get spaceDiagramAccessible =>
      'Удаленный доступ: ваше телефонное приложение подключается через Relay к вашему домашнему Connector для доступа к файлам или использования служб загрузки. Узел Relay выбирается автоматически.';

  @override
  String get spaceDiagramExamples => 'Файлы/Медиа/Загрузки';

  @override
  String get spaceConnectorDownload => 'Загрузите и установите Connector.';

  @override
  String get spaceConnectorDownloadStep =>
      '1. Загрузите и установите Connector.';

  @override
  String get spaceConnectorBindStep => '2. Привязка к этому пространству';

  @override
  String get spaceConnectorDownloadFailed =>
      'Не удалось открыть страницу загрузки. Пожалуйста, попробуйте еще раз.';

  @override
  String get spaceConnectorAdd => 'Добавить Connector';

  @override
  String get spaceAddDeviceHint =>
      'Отсканируйте QR-код, отображаемый на новом устройстве.';

  @override
  String get spaceReviewDevice => 'Обзор устройства';

  @override
  String get spaceDeviceGroupQuestion =>
      'Какую группу должно использовать это устройство?';

  @override
  String get spaceDeviceNewGroup => 'Создать группу просмотра';

  @override
  String get spaceDeviceConfirm => 'Подтвердите и добавьте устройство';

  @override
  String get spaceDeviceApproved =>
      'Устройство одобрено. Он присоединится автоматически.';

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
      'Не удалось загрузить статус Connector.';

  @override
  String get spaceRemoteNoPublishedServices => 'Нет активных услуг';

  @override
  String get spaceRemoteServicesPublished => 'Домашние услуги опубликованы';

  @override
  String get spaceRemotePublishedHint =>
      'Протестируйте опубликованную службу из другой сети, чтобы проверить удаленный доступ.';

  @override
  String get spaceRemoteSetupTitle => 'Настройте Connector';

  @override
  String get spaceRemoteInstallStepHint =>
      'Установите и запустите Connector на устройстве, которое остается включенным дома.';

  @override
  String get spaceRemoteBindStepHint =>
      'Отсканируйте QR-код или введите код сопряжения, показанный Connector.';

  @override
  String get spaceRemotePublishStep => '3. Опубликовать сервис';

  @override
  String get spaceRemotePublishStepHint =>
      'В диспетчере Connector добавьте и включите службы, которыми хотите поделиться. Затем обновите эту страницу.';

  @override
  String get spaceRemoteHowItWorks => 'Как работает удаленный доступ';

  @override
  String get spaceRemoteMediaAccess => 'Доступ к медиафайлам';

  @override
  String get spaceRemoteMediaAccessHint =>
      'Играйте из своей библиотеки как обычно. OpenPlayX использует прямое соединение, если оно доступно, и Relay для опубликованных источников, когда это необходимо.';

  @override
  String get spaceRemoteServiceAccess => 'Доступ к API/MCP';

  @override
  String get spaceRemoteServiceAccessHint =>
      'Откройте опубликованный сервис MCP в «Настройки» → «Плагины» → «Расширения MCP», чтобы проверить его подключение.';

  @override
  String get spaceRemoteOtherServices => 'Другие опубликованные услуги';

  @override
  String get spaceRemoteConnectorStatus => 'Статус Connector';

  @override
  String get spaceRemoteNoRelayReport =>
      'О соединении Relay пока не сообщается.';

  @override
  String spaceRemoteLastRelayReport(String time) {
    return 'Последний отчет Relay $time';
  }

  @override
  String get diagTitle => 'Диагностика';

  @override
  String get diagHealth => 'Состояние системы';

  @override
  String get diagChecking => 'Проверка…';

  @override
  String diagIssues(int count) {
    return 'Предметы, требующие внимания: $count';
  }

  @override
  String get diagNoIssues => 'Нет проблем с проверенными чеками';

  @override
  String get diagNoVerifiedIssues => 'Ждем подтвержденных результатов';

  @override
  String diagLastChecked(String time) {
    return 'Проверил $time';
  }

  @override
  String diagLastSync(String time) {
    return 'Последняя попытка синхронизации: $time';
  }

  @override
  String get diagPlaybackIssue => 'Воспроизведение и доступ';

  @override
  String get diagSources => 'Медиа-источники';

  @override
  String get diagSync => 'Космическая синхронизация';

  @override
  String get diagPlayerStorage => 'Плеер и хранилище';

  @override
  String get diagExternal => 'ИИ и внешние сервисы';

  @override
  String get diagHealthy => 'Нормальный';

  @override
  String get diagAttention => 'Требует внимания';

  @override
  String get diagUnavailable => 'Недоступно';

  @override
  String get diagUnconfigured => 'Не настроено';

  @override
  String get diagUnknown => 'Неизвестно';

  @override
  String get diagRecorded =>
      'На основе последнего статуса, доступного для этого устройства.';

  @override
  String get diagUnchecked => 'Последний статус не подтвержден.';

  @override
  String get diagTimeout =>
      'Время проверки истекло. Попробуйте еще раз или проверьте настройки подключения.';

  @override
  String get diagCheckFailed => 'Проверка не смогла подтвердить причину.';

  @override
  String get diagAccessDenied =>
      'Доступ был запрещен. Проверьте разрешения источника или войдите снова.';

  @override
  String get diagFileMissing => 'Запрошенный носитель не найден.';

  @override
  String get diagNoRoute => 'Запрошенный маршрут подключения недоступен.';

  @override
  String get diagSyncPending =>
      'На этом устройстве есть изменения, ожидающие синхронизации.';

  @override
  String get diagSyncFailed => 'Последняя синхронизация сообщила о проблеме.';

  @override
  String get diagSpaceKey =>
      'Разблокируйте пространство на этом устройстве, чтобы синхронизировать защищенные данные.';

  @override
  String get diagProfile =>
      'Профиль Relay не удалось загрузить, или срок его действия истек.';

  @override
  String get diagRelayConfigured =>
      'Маршрут Relay настроен. Доступность в реальном времени не проверена.';

  @override
  String get diagPaymentIssue => 'Подписка сообщила о проблеме с оплатой.';

  @override
  String get diagLowDisk => 'Недостаточно свободного места на устройстве.';

  @override
  String get diagUnknownDisk =>
      'Воспроизведение поддерживается. На этом устройстве недостаточно места для хранения данных.';

  @override
  String get diagUnsupportedPlayer =>
      'Это устройство не поддерживает механизм воспроизведения.';

  @override
  String get diagFolderReachable =>
      'Можете указать исходную папку, используя ваш текущий доступ.';

  @override
  String diagConfiguredCount(int count) {
    return 'Настроен: $count';
  }

  @override
  String diagPending(int count) {
    return 'Ожидаемые изменения: $count';
  }

  @override
  String diagDisk(String amount) {
    return 'Доступно на этом устройстве: $amount ГБ.';
  }

  @override
  String diagQuota(String amount) {
    return 'Оставшийся резерв Relay: $amount ГБ';
  }

  @override
  String get diagSourceHint =>
      'Для поддерживаемых прямых источников доступны проверки папок. Удаленные и облачные источники используют свой последний записанный статус.';

  @override
  String get diagCheckFolder => 'Проверить';

  @override
  String get diagRetrySync => 'Повторить синхронизацию';

  @override
  String get diagOpenSettings => 'Открыть соответствующие настройки';

  @override
  String get diagTechnical => 'Технические детали';

  @override
  String get diagReport => 'Отчет и обратная связь';

  @override
  String get diagReportHint =>
      'Предварительный просмотр, копирование или прикрепление диагностического отчета.';

  @override
  String get diagReportPreview => 'Предварительный отчет';

  @override
  String get diagPrivacy =>
      'Отчет включает результаты проверок и временные метки. Он исключает имена источников, пути, адреса, учетные данные и медиа-контент.';

  @override
  String get diagEnvironment => 'Укажите версии приложения и ОС';

  @override
  String get diagSaveReport => 'Сохранить отчет JSON';

  @override
  String get diagExportFailed =>
      'Не удалось экспортировать отчет. Попробуйте еще раз.';

  @override
  String get diagFeedbackPrivacy =>
      'OpenPlayX отправляет ваше сообщение и любой выбранный отчет, когда вы выбираете «Отправить». Не упоминайте личные данные в своем сообщении.';

  @override
  String get diagReproSteps => 'Действия по воспроизведению (необязательно)';

  @override
  String get diagAttach => 'Прикрепите отчет о диагностике';

  @override
  String diagLastObserved(String time) {
    return 'Последний отчет Relay: $time';
  }

  @override
  String get diagConnectorReported =>
      'Connector сообщил об узле Relay. Доступность в реальном времени не проверена.';

  @override
  String get diagRecheckMedia => 'Проверьте этот носитель еще раз';

  @override
  String get diagRetryPlayback =>
      'Вернитесь и повторите попытку воспроизведения';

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
      'Источник указал этот элемент или устройство открыло локальный файл.';

  @override
  String get diagDirectReachable =>
      'Прямая конечная точка ответила своим парным идентификатором.';

  @override
  String get diagDirectUnavailable =>
      'Не удалось проверить прямую конечную точку с этого устройства.';

  @override
  String get diagRelayEntryReachable =>
      'Узел Relay прошёл проверку TLS. Доступ к медиафайлам ещё нужно проверить.';

  @override
  String get diagRelayEntryUnavailable =>
      'Запись Relay не удалось получить или проверить.';

  @override
  String get diagConnectorRecent =>
      'Connector недавно сообщил о своем узле Relay.';

  @override
  String get diagConnectorStale =>
      'Connector в последнее время не сообщал о своем узле Relay. Проверьте сервер, если это влияет на воспроизведение.';

  @override
  String get diagSyncConflict =>
      'Изменение конфигурации конфликтует с другим изменением. Просмотрите его в Space sync.';

  @override
  String get diagCodecUnverified =>
      'Совместимость кодеков можно проверить только открыв носитель в плеере.';

  @override
  String get diagCompatibilityTried =>
      'Плеер уже попробовал второй движок декодирования.';

  @override
  String get diagProtectedMedia =>
      'Для этого носителя требуется аудиодиск или используется неподдерживаемая защита от копирования.';

  @override
  String get diagExternalVerified =>
      'Каталог модели или список инструментов подтвердили настроенную возможность.';

  @override
  String get diagExternalIncompatible =>
      'Служба ответила, но ее каталог моделей или список инструментов не соответствуют конфигурации.';

  @override
  String get diagNetworkUnavailable =>
      'Не удалось связаться с источником по текущему соединению.';

  @override
  String get diagCodecs => 'Обнаруженные кодеки';

  @override
  String get diagCodecIdentified =>
      'Метаданные файла идентифицировали эти кодеки. Механизму воспроизведения все еще необходимо проверить декодирование.';

  @override
  String get remotePlatformForgotPassword => 'Забыли пароль?';

  @override
  String get remotePlatformForgotPasswordHelp =>
      'Сброс пароля в приложении пока недоступен. Если вы связали Google или Apple, войдите в систему с помощью этого провайдера; Если вы присоединяетесь к существующему пространству, вы также можете присоединиться с другого устройства или восстановиться с помощью пароля Space или ключа восстановления.';

  @override
  String get remotePlatformEmailAlreadyRegistered =>
      'Этот адрес уже зарегистрирован. Вы можете переключиться непосредственно на вход.';

  @override
  String get remotePlatformSwitchToLogin => 'Переключиться, чтобы войти';

  @override
  String get syncFailureUnavailable =>
      'Сейчас невозможно связаться со службой синхронизации. Проверьте свою сеть и повторите попытку. Кэшированные данные хранятся на этом устройстве.';

  @override
  String get syncFailureNetwork =>
      'Во время синхронизации не удалось подключиться к сети. Проверьте свою сеть и повторите попытку.';

  @override
  String get syncFailureAuth =>
      'Срок действия вашего сеанса синхронизации истек или требуется проверка. Пожалуйста, войдите в систему или повторно подтвердите это устройство.';

  @override
  String get syncContinueLocal =>
      'Продолжить с локальным/кешированным носителем';

  @override
  String get spaceNotJoinedStatus => 'Нет подключения к пространству';

  @override
  String get pairingApproveAdminRequired =>
      'Только администратор пространства может добавлять устройства. Одобрите с устройства администратора или обратитесь за помощью к администратору Space.';

  @override
  String get pairingScanUnsupportedTv =>
      'QR-сканирование недоступно на ТВ-устройствах. Введите код сопряжения вручную ниже.';

  @override
  String get pairingScanUnsupportedPlatform =>
      'QR-сканирование не поддерживается на этой платформе. Введите код сопряжения вручную ниже.';

  @override
  String get pairingScanErrorPermission =>
      'В разрешении на использование камеры было отказано. Разрешите доступ к камере в настройках системы, выберите QR-изображение ниже или вернитесь назад, чтобы ввести код сопряжения вручную.';

  @override
  String get pairingScanErrorUnsupported =>
      'На этом устройстве или симуляторе не обнаружено пригодных для использования камер. Выберите QR-изображение ниже или вернитесь назад, чтобы ввести код сопряжения вручную.';

  @override
  String get pairingScanBackToManual => 'Вернитесь, чтобы ввести код вручную';

  @override
  String get syncCoverageSummaryAutoTitle => 'Синхронизируется автоматически';

  @override
  String get syncCoverageSummaryAutoBody =>
      'Сетевые ресурсы и медиа-серверы (Jellyfin, Emby, Plex): настройки подключения, зашифрованные учетные данные, каталог библиотеки и история просмотра группы просмотра.';

  @override
  String get syncCoverageSummaryReloginTitle =>
      'Войдите еще раз на каждом устройстве.';

  @override
  String get syncCoverageSummaryReloginBody =>
      'Облачные диски синхронизируют настройки своей учетной записи и папки, но авторизация для входа сохраняется для каждого устройства.';

  @override
  String get syncCoverageSummaryLocalTitle =>
      'Остается только на этом устройстве';

  @override
  String get syncCoverageSummaryLocalBody =>
      'Локальные папки и файлы на этом устройстве никогда не загружаются и не синхронизируются.';

  @override
  String get syncCoverageDetailsTitle =>
      'Полная таблица синхронизации и подробности';

  @override
  String get syncSpaceRolesPending => 'Ожидается подтверждение синхронизации';

  @override
  String get spaceRemotePlainIntro =>
      'Получите доступ к своей домашней медиатеке и транслируйте ее, пока вы находитесь вдали от дома. Выполните следующие шаги по настройке, чтобы подключить домашний сервер.';

  @override
  String get spaceRemoteStepDone => 'Готово';

  @override
  String get spaceRemoteStepPending => 'Не сделано';

  @override
  String get spaceRemoteBindDoneHint =>
      'Привязан к этому Пространству. При необходимости вы можете привязать еще один Connector.';

  @override
  String get removeSource => 'Удалить источник';

  @override
  String removeSourceTitle(String name) {
    return 'Удалить источник \"$name\"?';
  }

  @override
  String get removeSourceWillClearTitle =>
      'Локальные данные, подлежащие удалению';

  @override
  String get removeSourceWillKeepTitle => 'Сохранено нетронутым';

  @override
  String removeSourceClearConnectionItems(int fileSources) {
    return 'Настройки подключения, данные для входа и источники файлов $fileSources (индекс библиотеки, ход воспроизведения и информация о мультимедиа).';
  }

  @override
  String removeSourceActiveWorkNote(int playing, int running) {
    return 'Активное воспроизведение $playing и запросы $running могут быть завершены.';
  }

  @override
  String removeSourceClearFileSourceItems(int count) {
    return 'Индекс библиотеки, записи файлов, ход воспроизведения и информация о мультимедиа для связанных элементов $count.';
  }

  @override
  String get removeSourceKeepFilesDetail =>
      'Исходные файлы на вашем устройстве, NAS, медиасервере или в облачном хранилище не будут удалены.';

  @override
  String get sourceCommonSection => 'Общие источники';

  @override
  String get scopeOverlapTitle => 'Диапазон папок перекрывается';

  @override
  String scopeOverlapExact(String name, String path) {
    return 'Уже добавлен как «$name» ($path).';
  }

  @override
  String scopeOverlapCoveredBy(String name, String path) {
    return 'Уже закрыта родительская папка \"$name\" ($path).';
  }

  @override
  String scopeOverlapCovers(String name, String path) {
    return 'Содержит уже добавленную подпапку «$name» ($path).';
  }

  @override
  String scopeOverlapMore(int count) {
    return '$count больше перекрывающихся папок';
  }

  @override
  String get scopeOverlapReuse => 'Повторное использование существующих';

  @override
  String get scopeOverlapAdjust => 'Изменить выбор';

  @override
  String get scopeOverlapContinue => 'Импортировать в любом случае';

  @override
  String get scanProgressTitle => 'Папка сканирования';

  @override
  String get scanProgressDoneTitle => 'Сканирование завершено';

  @override
  String get scanProgressFailedTitle => 'Сканирование не удалось';

  @override
  String get scanProgressScanningHint =>
      'Видео появляются по мере их нахождения. Вы можете начать просмотр сейчас или продолжить в фоновом режиме.';

  @override
  String get scanProgressDoneEmptyHint =>
      'В этой папке пока не найдено ни одного поддерживаемого видеофайла.';

  @override
  String get scanProgressStartBrowsing => 'Начать просмотр';

  @override
  String get scanProgressContinueInBackground => 'Продолжить в фоновом режиме';

  @override
  String get localChangeFolder => 'Изменить папку';

  @override
  String get localSelectedFolderLabel => 'Выбранная папка';

  @override
  String get localFolderPickCancelled =>
      'Выбор папки отменен. Нажмите выше, чтобы выбрать папку.';

  @override
  String get localFolderPermissionDenied =>
      'Разрешение на доступ к этой папке было отклонено. Разрешите доступ к хранилищу в настройках системы и повторите попытку.';

  @override
  String get localFolderNoVideos =>
      'В этой папке не найдено поддерживаемых видеофайлов. Вы можете выбрать другую папку или добавить видео позже.';

  @override
  String get cloudSignInHelpOneDrive =>
      'Доступ только для чтения. Выберите корневую папку ниже. Чтобы полностью отключить OneDrive, также удалите это приложение в разрешениях своей учетной записи Microsoft.';

  @override
  String get cloudSignInHelpGoogleDrive =>
      'Доступ только для чтения к Google Диску. После входа в систему выберите корневую папку ниже. Чтобы полностью отозвать доступ, также удалите это приложение в разрешениях своего аккаунта Google.';

  @override
  String get cloudSignInHelpDropbox =>
      'Доступ только для чтения к Dropbox. После входа в систему выберите корневую папку ниже. Чтобы полностью отозвать доступ, также удалите это приложение в настройках Dropbox Connected Apps.';

  @override
  String get cloudDisconnectHelpOneDrive =>
      'Очищает локальные учетные данные и останавливает запросы OneDrive. Также удалите это приложение в разрешениях своей учетной записи Microsoft, чтобы отозвать предоставление платформы.';

  @override
  String get cloudDisconnectHelpGoogleDrive =>
      'Очищает локальные учетные данные и останавливает запросы на Google Диск. Также удалите это приложение в разрешениях своей учетной записи Google, чтобы отозвать разрешение на использование платформы.';

  @override
  String get cloudDisconnectHelpDropbox =>
      'Очищает локальные учетные данные и останавливает запросы Dropbox. Также удалите это приложение в настройках Dropbox Connected Apps, чтобы отозвать разрешение на использование платформы.';

  @override
  String get cloudAuthStatusUnauthorized => 'Не авторизовано';

  @override
  String get cloudAuthStatusAuthorizing => 'Авторизация…';

  @override
  String get cloudAuthStatusAuthorized => 'Авторизованный';

  @override
  String get cloudAuthStatusExpired => 'Срок действия истек или аннулирован';

  @override
  String get cloudReauthorizeAction => 'Повторно авторизовать';

  @override
  String cloudAuthorizedAccount(String account) {
    return 'Аккаунт: $account';
  }

  @override
  String get cloudFolderSelectPrompt =>
      'Авторизация завершена. Выберите папку ниже, чтобы ограничить доступ, или сохраните сейчас, чтобы использовать все файлы.';

  @override
  String get cloudUseAllFiles => 'Использовать все файлы (корневой)';

  @override
  String get webdavPresetRequiredAccountHelp =>
      'Необходимый. Введите учетную запись для этого сервиса WebDAV.';

  @override
  String get webdavPresetRequiredPasswordHelp =>
      'Необходимый. Введите пароль приложения WebDAV.';

  @override
  String webdavPresetUrlExample(String url) {
    return 'Пример URL-адреса: $url.';
  }

  @override
  String get webdavPresetCredentialsRequired =>
      'Введите имя пользователя и пароль WebDAV.';

  @override
  String get s3AccessModeLabel => 'Режим доступа';

  @override
  String get s3ModeCredentials => 'Полномочия';

  @override
  String get s3ModePublic => 'Публичный доступ';

  @override
  String get s3ModeCredentialsHelp =>
      'Для подписи запросов требуется идентификатор ключа доступа и секретный ключ доступа.';

  @override
  String get s3ModePublicHelp =>
      'Для сегментов публичного чтения. Никакие ключи доступа не требуются и не отправляются.';

  @override
  String get s3AccessKeyHelp =>
      'Необходимый. Идентифицирует вашу учетную запись S3 или пользователя IAM.';

  @override
  String get s3SecretKeyHelp =>
      'Закрытый ключ доступа, используемый для подписи запросов (обязательно).';

  @override
  String get s3AccessKeyRequired => 'Введите идентификатор ключа доступа.';

  @override
  String get s3SecretKeyRequired => 'Введите секретный ключ доступа.';

  @override
  String get plexSignedInAccount => 'Вошёл в аккаунт Plex';

  @override
  String get plexConnectDisabledSignIn =>
      'Сначала войдите в свою учетную запись Plex, чтобы разрешить подключение.';

  @override
  String get plexConnectDisabledSelectServer =>
      'Выберите сервер Plex выше, чтобы разрешить подключение.';

  @override
  String get plUnmute => 'Включить звук';

  @override
  String get plErrorNetworkTitle => 'Не удалось подключиться к сети';

  @override
  String get plErrorNetworkHint =>
      'Проверьте подключение к сети или серверу и повторите попытку.';

  @override
  String get plErrorAuthTitle =>
      'Срок действия входа истек или доступ запрещен';

  @override
  String get plErrorAuthHint =>
      'Войдите в этот источник еще раз или проверьте права доступа к файлу.';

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
      'Вы можете повторить попытку воспроизведения, вернуться к деталям, чтобы переключить источники, или запустить диагностику.';

  @override
  String get plErrorBackToDetail => 'Вернуться к деталям';

  @override
  String get extVideoSearchEntry => 'Внешний поиск видео';

  @override
  String get extDownloadTasksTitle => 'Задачи по загрузке видео';

  @override
  String get extDownloadTasksEmpty => 'Заданий по загрузке видео пока нет.';

  @override
  String get extCreateDownloadTask => 'Создать задачу загрузки';

  @override
  String get extTransferAwaitingPath =>
      'Передача завершена, ожидание доступного пути';

  @override
  String get extTransferPlayNow => 'Воспроизвести сейчас';

  @override
  String get extTransferAddToLibrary => 'Добавить в библиотеку';

  @override
  String get extTransferViewDetails => 'Подробности';

  @override
  String get extTransferTargetSource => 'Целевой источник';

  @override
  String get extTransferTargetFolder => 'Целевая папка';

  @override
  String get aiStageConnecting => 'Подключение';

  @override
  String get aiStageDownloading => 'Загрузка';

  @override
  String get aiStageWriting => 'Написание';

  @override
  String get aiStageComplete => 'Завершено';

  @override
  String get assistantAdvancedSettingsHint =>
      'Модель чата и транскрипция голоса настраиваются независимо.';

  @override
  String get advancedModeCloud => 'Текущее: Облачный сервис';

  @override
  String advancedModeCustom(String model) {
    return 'Текущее: Пользовательский API · $model';
  }

  @override
  String get aiTabCustomApi => 'Пользовательский API';

  @override
  String get aiEnableCustomApi => 'Включить собственный API';

  @override
  String get aiSettingsApplied => 'Сохранен и активен.';

  @override
  String get statusBuiltInSupported => 'Встроенный';

  @override
  String get statusInstanceConfigured => 'Соединение настроено';

  @override
  String get statusNoInstanceConfigured => 'Нет связи';

  @override
  String get statusCurrentlyAvailable => 'Доступно сейчас';

  @override
  String get plgLocalModelNotInstalled => 'Локальная модель не установлена';

  @override
  String get plgInstallOrConfigure => 'Установить/Настроить';

  @override
  String get asrProtocolOpenAiHint =>
      'Укажите URL сервиса и модель. Используется путь /audio/transcriptions. Для самостоятельно размещённых серверов ключ API необязателен.';

  @override
  String get asrProtocolOpenPlayXHint =>
      'Обязательно: URL-адрес службы и модель. Использует OpenPlayX /v1/capabilities и /v1/transcription-jobs API.';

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
      'Аутентификация не удалась. Проверьте свой токен доступа.';

  @override
  String get asrServiceTestModelMissing =>
      'Подключился, но указанной модели нет в наличии на этом сервисе.';

  @override
  String get asrServiceTestUnreachable =>
      'Не удалось дозвониться до сервиса. Проверьте URL-адрес и сеть.';

  @override
  String get asrServiceTestTimeout => 'Время подключения истекло.';

  @override
  String get asrServiceTestTlsFailed => 'Проверка сертификата TLS не удалась.';

  @override
  String get asrServiceTestFailed =>
      'Проверка соединения не удалась. Проверьте протокол, URL-адрес и учетные данные.';

  @override
  String get asrModeReady => 'Готово';

  @override
  String get asrModeNeedDownload => 'Требуется загрузка модели';

  @override
  String get asrModeNeedConfig => 'Требуется настройка сервиса';

  @override
  String get pluginSetupSteps => 'Шаги настройки';

  @override
  String get tmdbGoogleSignIn => '1. Войдите в TMDB с помощью Google.';

  @override
  String get tmdbGoogleSignInHint =>
      'Войдите в свой браузер, а затем вернитесь сюда. Пропустите этот шаг, если вы уже вошли в систему.';

  @override
  String get tmdbRequestToken => '2. Запросите и скопируйте токен.';

  @override
  String get tmdbRequestTokenHint =>
      'Откройте настройки API TMDB и скопируйте токен доступа для чтения API, как только он станет доступен.';

  @override
  String get tmdbPasteToken => '3. Вставьте и подтвердите токен.';

  @override
  String get tmdbPasteTokenHint =>
      'Вставьте его в поле TMDB Read Access Token выше, затем выберите «Проверить и сохранить».';

  @override
  String get tmdbTabCustomToken => 'Пользовательский токен (Прямой)';

  @override
  String get tmdbEnableCustomToken => 'Включить собственный токен';

  @override
  String get followSystemOrientationDescription =>
      'Если этот параметр отключен, воспроизведение остается в текущей ориентации экрана, а не в автоматическом повороте; вы все равно можете вращать вручную в плеере. Вступает в силу немедленно (ручное вращение сохраняется для текущего воспроизведения).';

  @override
  String get videoCacheEmptyHint =>
      'Нет кэшированных видеоданных, которые нужно очистить.';

  @override
  String videoCacheClearedDetail(String freed, String remaining) {
    return 'Освобожден $freed, остался $remaining.';
  }

  @override
  String get subtitleDefaultLanguageDescription =>
      'Влияет только на автоматический выбор субтитров (отдельно от языка пользовательского интерфейса приложения). «Система» соответствует языку устройства. Если совпадений не найдено, происходит возврат к обязательным дорожкам или дорожкам по умолчанию, в противном случае субтитры отключаются.';

  @override
  String get subtitleSizePreviewLabel => 'Предварительный просмотр';

  @override
  String get subtitleSizePreviewSample =>
      'Предварительный просмотр субтитров · 字幕效果预览';

  @override
  String get updateAppTitle => 'Обновления приложений';

  @override
  String get updateNotChecked =>
      'Нажмите, чтобы проверить наличие новых версий.';

  @override
  String get userFeedbackContextTitle => 'Диагностический контекст';

  @override
  String get userFeedbackDraftRestored =>
      'Черновик сохранен. Это станет ясно после отправки.';

  @override
  String get diagHealthyWithOthers =>
      'Проверенные элементы исправны; некоторые элементы не отмечены флажками или не настроены.';

  @override
  String get diagNoCheckedItems =>
      'Пока нет проверенных полезных продуктов; некоторые элементы не отмечены флажками или не настроены.';

  @override
  String diagCountHealthy(int count) {
    return 'Здоровый $count';
  }

  @override
  String diagCountIssues(int count) {
    return 'Проблемы: $count';
  }

  @override
  String diagCountUnknown(int count) {
    return 'Не отмечено $count';
  }

  @override
  String diagCountUnconfigured(int count) {
    return 'Не настроен $count';
  }

  @override
  String get diagVerifyAllSources => 'Проверьте все источники';

  @override
  String diagVerifyingSourcesProgress(int completed, int total) {
    return 'Проверка $completed/$total…';
  }

  @override
  String get diagExternalServices => 'Настроенные внешние сервисы';

  @override
  String get remotePlatformLoginOrRegister =>
      'Войдите или зарегистрируйтесь по электронной почте';

  @override
  String get remotePlatformNetworkRetry =>
      'Сеть недоступна. Проверьте подключение и повторите попытку.';

  @override
  String syncSpaceExpiresIn(String remaining) {
    return 'Срок действия кода истекает через $remaining. Никакие данные не передаются до тех пор, пока существующее устройство не одобрит их.';
  }

  @override
  String get syncSpaceExpiresFallback =>
      'Этот код сопряжения ограничен по времени. Никакие данные не передаются до тех пор, пока существующее устройство не одобрит их.';

  @override
  String get welcomeSyncRecoveryTitle =>
      'Возобновить синхронизацию пространства';

  @override
  String get welcomeSyncRecoveryAction =>
      'Повторить попытку восстановления синхронизации';

  @override
  String get spacePasswordSpaceIdRequired =>
      'Пожалуйста, введите идентификатор пространства.';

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
      'Выберите сохраненное соединение, чтобы выбрать папку. Сканирование только создает индекс и не загружает и не изменяет ваши файлы.';

  @override
  String scanScopeCurrentTarget(String path) {
    return 'Целевой путь: $path';
  }

  @override
  String get smbUnsupportedPortInline =>
      'На данный момент поддерживается только стандартный порт SMB 445. Удалите пользовательский порт, например. 192.168.1.10 или smb://192.168.1.10/Фильмы.';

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
    return '$amount Осталось ГБ';
  }

  @override
  String get homeSyncOfflineLocalEmpty =>
      'Синхронизация сейчас недоступна. Ваше пространство остается подключенным — вы можете открыть локальный видеофайл для воспроизведения.';

  @override
  String get librarySearchNoResultsHint =>
      'Попробуйте другое ключевое слово или очистите поиск, чтобы просмотреть свою библиотеку.';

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
  String get libraryBrowseByScore => 'По оценке';

  @override
  String get libraryBrowseByAge => 'По возрастному рейтингу';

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
  String get extStatusConnectFailed => 'Соединение не удалось';

  @override
  String get extStatusUnknown => 'Статус неизвестен';

  @override
  String get aiToolsExpandDetails =>
      'Показать сведения о расширенном инструменте искусственного интеллекта';

  @override
  String get aiToolsCollapseDetails =>
      'Скрыть сведения о расширенном инструменте искусственного интеллекта';

  @override
  String detailViewAllSeasonEpisodes(String season, int count) {
    return 'Посмотреть все $count в $season';
  }

  @override
  String get aiTestBeforeSaveHint =>
      'Вы можете сначала проверить соединение. Тестирование не сохраняется автоматически — нажмите «Сохранить», чтобы применить его.';

  @override
  String get statusConnectionUnverified => 'Соединение не проверено';

  @override
  String get diagSourceNotVerified =>
      'Еще не проверено · Нажмите «Подтвердить», чтобы проверить соединение.';

  @override
  String get diagSourceNotVerifiedRemote =>
      'Еще не проверено · Проверяется автоматически при следующем доступе';

  @override
  String get diagSourceLastOk =>
      'Последний доступ удался · Повторная проверка в этом сеансе не подтверждена.';

  @override
  String get diagSourceLastFailed =>
      'Не удалось выполнить последнее подключение · Нажмите «Подтвердить», чтобы повторить проверку.';

  @override
  String diagBatchVerifySummary(int healthy, int issues) {
    return 'Последняя проверка пакета: $healthy исправен, $issues с проблемами.';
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
      'Видео из истории просмотра продолжается чуть раньше места остановки. После паузы не действует.';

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
      'Для SDR-видео. Апскейлинг заметнее всего при низком разрешении и расходует больше заряда. При пропуске кадров включается более лёгкий режим.';

  @override
  String get plHighlights => 'HDR-блики';

  @override
  String get plHighlightsHint =>
      'Делает лампы, солнце и отражения в SDR-видео ярче. При высокой яркости экрана эффект слабее; расходует больше заряда.';

  @override
  String plEnhancementActive(String mode) {
    return 'Сейчас используется: $mode';
  }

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
      'Вставьте ключ выше и нажмите «Проверить и сохранить».';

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
}
