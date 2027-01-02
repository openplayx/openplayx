// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get home => 'Inicio';

  @override
  String get library => 'Biblioteca';

  @override
  String get sources => 'Fuentes';

  @override
  String get plugins => 'Asistente';

  @override
  String get settingsPlugins => 'Complementos';

  @override
  String get pluginPresetBadge => 'Predefinido';

  @override
  String get pluginLocalBadge => 'Local';

  @override
  String get pluginCustomBadge => 'Personalizado';

  @override
  String get pluginSubtitleRecognition => 'Reconocimiento de subtítulos';

  @override
  String get pluginMetadataLookup => 'Metadatos e información multimedia';

  @override
  String get pluginMetadataExtraction => 'Extraer datos de películas y series';

  @override
  String get pluginWebExploration => 'Búsqueda web';

  @override
  String get pluginMediaProcessing => 'Procesamiento multimedia';

  @override
  String get pluginAskModel => 'Modelo del asistente';

  @override
  String get pluginAskVoiceInput => 'Entrada de voz del asistente';

  @override
  String get pluginCustomPlugins => 'Extensiones MCP';

  @override
  String get pluginCustomPluginsHint =>
      'Conecte servicios personalizados mediante el protocolo MCP para ver las herramientas de IA que ofrecen.';

  @override
  String get pluginConnectMcp => 'Añadir servicio MCP';

  @override
  String get pluginAiAndVoiceSection => 'IA y voz';

  @override
  String get pluginAiAndVoiceTitle => 'Chat con IA y entrada de voz';

  @override
  String get pluginAiAndVoiceSummary => 'Modelo de lenguaje y entrada de voz';

  @override
  String get pluginRecognitionSummary =>
      'Convierte el diálogo de un vídeo en subtítulos';

  @override
  String get pluginMetadataSection => 'Información multimedia';

  @override
  String get pluginMetadataOnline => 'Metadatos en línea';

  @override
  String get pluginMetadataLocal => 'Metadatos locales';

  @override
  String get pluginMetadataFooter =>
      'Los proveedores cubren distintos tipos de contenido.';

  @override
  String get pluginMetadataTmdbSummary => 'Películas y series';

  @override
  String get pluginMetadataNfoSummary =>
      'Lee los archivos NFO que están junto a los archivos multimedia';

  @override
  String get pluginNetworkSection => 'Red y extensiones';

  @override
  String get pluginWebSummary => 'Búsqueda web para el asistente';

  @override
  String get pluginWebServiceSection => 'Servicio de búsqueda';

  @override
  String get pluginWebCustomTitle => 'Tavily personalizado';

  @override
  String get pluginWebCustomSummary => 'Introduzca una clave de API de Tavily';

  @override
  String get pluginMcpEmptyTitle => 'No hay conexiones todavía';

  @override
  String get pluginMcpEmptySummary =>
      'Conecte herramientas y servicios externos al asistente de IA.';

  @override
  String get pluginMcpTrustFooter =>
      'Conéctese solo a servicios de confianza. Puede gestionar las herramientas y el acceso después de conectar.';

  @override
  String get pluginMcpServicesTitle => 'Servicios conectados';

  @override
  String pluginMcpServiceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servicios conectados',
      one: '1 servicio conectado',
    );
    return '$_temp0';
  }

  @override
  String get pluginMediaSources => 'Fuentes multimedia';

  @override
  String get pluginSourcesSummary =>
      'Gestionar las fuentes multimedia existentes';

  @override
  String get pluginMediaProcessingSummary => 'FFmpeg · En el dispositivo';

  @override
  String get pluginLanguageModelSection => 'Modelo de lenguaje';

  @override
  String get pluginVoiceInputSection => 'Entrada de voz';

  @override
  String get pluginCurrentSelection => 'Selección actual';

  @override
  String get pluginModelPlatformSummary =>
      'OpenPlayX lo proporciona. No requiere configuración.';

  @override
  String get pluginVoicePlatformSummary =>
      'No requiere configuración. Las grabaciones de voz se envían para transcribirlas.';

  @override
  String get pluginCustomServiceTitle => 'Servicio personalizado';

  @override
  String get pluginCustomVoiceTitle => 'Servicio de voz personalizado';

  @override
  String get pluginModelCustomSummary =>
      'Use su propia clave de API y su propio modelo';

  @override
  String get pluginVoiceCustomSummary =>
      'Configure la dirección, el modelo y la clave de API';

  @override
  String get pluginAsrDefaultSection =>
      'Servicio de reconocimiento predeterminado';

  @override
  String get pluginAsrLocalSummary =>
      'El audio se procesa en este dispositivo sin enviarlo a un servidor.';

  @override
  String get pluginAdvancedInfo => 'Información avanzada';

  @override
  String get pluginAsrLocalTitle => 'Reconocimiento en el dispositivo';

  @override
  String get pluginAsrModelsTitle => 'Modelos de Whisper';

  @override
  String get pluginAsrCustomTitle => 'Reconocimiento personalizado';

  @override
  String get pluginSourcesPermissions =>
      'Gestione las conexiones y los permisos de escritura de cada fuente.';

  @override
  String get pluginSourcesOpen => 'Gestionar fuentes';

  @override
  String get pluginMediaProcessingAvailability =>
      'La disponibilidad depende de este dispositivo.';

  @override
  String get pluginSupportedCapabilities => 'Funciones compatibles';

  @override
  String get pluginMcpConnectionMethod => 'Método de conexión';

  @override
  String get pluginMcpManualTitle => 'Servicio HTTP / MCP personalizado';

  @override
  String get pluginMcpManualSummary => 'Introduzca la dirección del servicio';

  @override
  String get pluginMcpConnectorTitle => 'Connector del hogar';

  @override
  String get pluginMcpConnectorSummary => 'Elija un servicio MCP publicado';

  @override
  String get pluginMcpConnectionFooter =>
      'El servicio debe ser accesible desde este dispositivo.';

  @override
  String get pluginMcpPublishedServices => 'Servicios MCP publicados';

  @override
  String get pluginMcpConnectorEmpty =>
      'Publique un servicio MCP en Acceso remoto para usarlo aquí.';

  @override
  String get pluginMcpManualPage => 'Conectar servicio MCP';

  @override
  String get pluginMcpDetect => 'Detectar servicio';

  @override
  String get pluginMcpConfirm => 'Confirmar la conexión';

  @override
  String get pluginMcpEditDetails => 'Editar detalles de la conexión';

  @override
  String get pluginMcpAllowAi => 'Permitir acceso a la IA';

  @override
  String get pluginMcpAllowAiLater =>
      'Después de conectar, puede gestionar el acceso de la IA en los detalles del servicio.';

  @override
  String get pluginMcpUpdateToken => 'Actualizar token de acceso';

  @override
  String get pluginMcpTokenOptional => 'Token de acceso (opcional)';

  @override
  String get pluginVerifyAndSave => 'Verificar y guardar';

  @override
  String get pluginUsePlatform => 'Usar el servicio de la plataforma';

  @override
  String get pluginPlatformService => 'Servicio de la plataforma';

  @override
  String get pluginServiceMode => 'Modo del servicio';

  @override
  String get pluginPlatformPreset => 'Preajuste de la plataforma';

  @override
  String get pluginPublicService => 'Servicio público';

  @override
  String get pluginVoiceUploadNotice =>
      'Las grabaciones de voz se envían al servicio que haya configurado. La clave de API se guarda solo en este dispositivo.';

  @override
  String get pluginNfoContents =>
      'Lee títulos, sinopsis y otros datos de los archivos NFO que se encuentran junto a sus archivos multimedia.';

  @override
  String get pluginTmdbCustomKey => 'Clave de API personalizada';

  @override
  String get pluginSetAsDefault => 'Establecer como predeterminado';

  @override
  String get pluginWhisperAvailable => 'Disponible para descargar';

  @override
  String get pluginWhisperTiny => 'Más rápido, menos recursos';

  @override
  String get pluginWhisperBase =>
      'Equilibrio entre velocidad y calidad de reconocimiento';

  @override
  String get pluginWhisperSmall =>
      'Mejor calidad de reconocimiento, utiliza más recursos';

  @override
  String get pluginWhisperRecommended => 'Punto de partida recomendado';

  @override
  String get aiTools => 'Herramientas de IA';

  @override
  String get aiToolsTvLookup => 'Buscar series y fechas de emisión';

  @override
  String get aiToolsAnimeLookup => 'Buscar información de anime';

  @override
  String get extCategorySearch => 'Búsqueda';

  @override
  String get extCategoryDownload => 'Descarga';

  @override
  String get extCategoryWatch => 'Ver';

  @override
  String get aiToolsLibrary => 'Biblioteca y reproducción';

  @override
  String get aiToolsWebSummary =>
      'Buscar en la web o leer el contenido de una página específica.';

  @override
  String get aiToolsOpen => 'Abrir herramienta';

  @override
  String get aiToolsSettings => 'Ir a Ajustes';

  @override
  String get aiToolsUse => 'Usar en el Asistente';

  @override
  String aiToolsDraft(String tool) {
    return 'Usa «$tool» para ayudarme a: ';
  }

  @override
  String get pluginAiMethods => 'Métodos disponibles para la IA';

  @override
  String get settings => 'Ajustes';

  @override
  String get settingsGeneral => 'General';

  @override
  String get settingsAccount => 'Cuenta';

  @override
  String get settingsMediaLibrary => 'Biblioteca multimedia';

  @override
  String get settingsApplication => 'Aplicación';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Oscuro';

  @override
  String get themeAppleTv => 'Apple TV';

  @override
  String get themeBlueRadiance => 'Resplandor azul';

  @override
  String get themePurpleHaze => 'Bruma púrpura';

  @override
  String get themeWmc => 'WMC';

  @override
  String get appearance => 'Apariencia';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeDescription =>
      'Se aplica ahora y se restaura en el próximo inicio';

  @override
  String get language => 'Idioma';

  @override
  String get preferenceSaveFailed => 'No se pudieron guardar las preferencias';

  @override
  String get preferenceSaveRetry =>
      'El cambio no se ha guardado. Compruebe la conexión o resuelva el conflicto en la sincronización de la cuenta y vuelva a intentarlo.';

  @override
  String get manage => 'Gestionar';

  @override
  String get about => 'Acerca de OpenPlayX';

  @override
  String get aboutDescription =>
      'Su biblioteca multimedia.\nSiga viendo en otros dispositivos.';

  @override
  String get aboutWebsite => 'Sitio web oficial';

  @override
  String get aboutWebsiteOpenFailed =>
      'No se pudo abrir el sitio web de OpenPlayX.';

  @override
  String get retry => 'Reintentar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get aiSettingsSaved => 'Guardado.';

  @override
  String get save => 'Guardar';

  @override
  String get add => 'Añadir';

  @override
  String get delete => 'Eliminar';

  @override
  String get remove => 'Quitar';

  @override
  String get close => 'Cerrar';

  @override
  String get openFile => 'Abrir archivo';

  @override
  String get welcome => 'Le damos la bienvenida a OpenPlayX';

  @override
  String get welcomeDescription =>
      'Continúe donde lo dejó o explore su biblioteca.';

  @override
  String get welcomeStartDescription => 'Elija cómo empezar.';

  @override
  String get welcomeAccount => 'Iniciar sesión o crear una cuenta';

  @override
  String get welcomeEmail => 'Continuar con correo electrónico';

  @override
  String get welcomeJoinHint =>
      'Pida a un administrador del espacio que escanee su código QR y apruebe este dispositivo. No se necesita cuenta.';

  @override
  String get welcomeShowQr => 'Mostrar código QR';

  @override
  String get welcomeSkip => 'Omitir por ahora';

  @override
  String get welcomeBack => 'Volver a la bienvenida';

  @override
  String get welcomeSyncRecoveryHint =>
      'Este dispositivo sigue conectado al espacio. Puede reintentar la sincronización o desconectarse para elegir otra forma de empezar.';

  @override
  String get welcomeWaitingApproval =>
      'Esperando la aprobación del administrador';

  @override
  String get welcomePairExpired =>
      'Este código QR ha caducado. Obtenga uno nuevo para volver a intentarlo.';

  @override
  String get welcomePairDeclined =>
      'Esta solicitud de vinculación ha finalizado. Obtenga un código nuevo para volver a intentarlo.';

  @override
  String get welcomeLibrarySyncing => 'Sincronizando la biblioteca compartida…';

  @override
  String get welcomeSharedEmptyAdmin =>
      'Todavía no hay contenido en este espacio. Añada una fuente multimedia.';

  @override
  String get welcomeSharedEmptyMember =>
      'Todavía no hay contenido en este espacio. Pida a un administrador del espacio que lo añada.';

  @override
  String get continueWatching => 'Seguir viendo';

  @override
  String get continueEmpty =>
      'Los vídeos que no haya terminado aparecerán aquí.';

  @override
  String get recentEmpty =>
      'Todavía no hay historial de reproducción. Elija un vídeo de la biblioteca o de las fuentes.';

  @override
  String get rewatch => 'Visto · Volver a reproducir';

  @override
  String get libraryOpenFailed =>
      'No se pudo abrir la biblioteca. Inténtelo de nuevo.';

  @override
  String get platformUnsupported =>
      'La reproducción no está disponible en esta plataforma.';

  @override
  String get historyUnavailable =>
      'El archivo de este registro de reproducción ya no está disponible.';

  @override
  String get fileUnavailable => 'Archivo no disponible';

  @override
  String get historyOpenFailed =>
      'No se pudo reproducir este elemento. Compruebe el archivo y su fuente.';

  @override
  String get libraryLoadFailed =>
      'No se pudo abrir la biblioteca. Vuelva atrás e inténtelo de nuevo.';

  @override
  String get createLibrary => 'Crear biblioteca';

  @override
  String get contentType => 'Tipo de contenido';

  @override
  String get mixed => 'Mixto';

  @override
  String get movie => 'Películas';

  @override
  String get series => 'Series';

  @override
  String get homeVideos => 'Vídeos domésticos';

  @override
  String get audio => 'Audio';

  @override
  String get chooseScopeSource => 'Elija la fuente que desea escanear';

  @override
  String get addEnabledSource => 'Añada y active una fuente primero.';

  @override
  String get bindFailed =>
      'No se pudo añadir la fuente. Compruebe la conexión y vuelva a intentarlo.';

  @override
  String get scanFailedRetained =>
      'El escaneo falló. El contenido ya indexado permanece en la biblioteca. Inténtelo de nuevo.';

  @override
  String get localUnavailable => 'Archivo local no disponible';

  @override
  String get watchedSuffix => ' · Visto';

  @override
  String get missingOnScan => 'El último escaneo no encontró este archivo';

  @override
  String get verifyOnPlay =>
      'Se comprueba si el archivo está disponible al reproducirlo';

  @override
  String get chooseVersion =>
      'Elija una versión. El progreso de cada versión se guarda por separado.';

  @override
  String get season => 'Temporada';

  @override
  String get episode => 'Episodio';

  @override
  String get media => 'Contenido multimedia';

  @override
  String get previousPage => 'Anterior';

  @override
  String get nextPage => 'Siguiente';

  @override
  String get versionOpenFailed =>
      'No se pudo abrir esta versión. Compruebe la fuente o elija otra versión.';

  @override
  String get addToLibrary => 'Añadir a otra biblioteca';

  @override
  String get chooseLibrary => 'Elegir biblioteca';

  @override
  String get correctTitle => 'Editar título';

  @override
  String get continueIncludingHistory =>
      'Seguir viendo (incluido el contenido que no está en la biblioteca)';

  @override
  String get allLibraries => 'Todas las bibliotecas';

  @override
  String get renameLibrary => 'Cambiar nombre de la biblioteca';

  @override
  String get addSourceScope => 'Añadir ámbito de la fuente';

  @override
  String get deleteLibrary => 'Eliminar biblioteca';

  @override
  String get deleteLibraryConfirm => '¿Eliminar esta biblioteca?';

  @override
  String get deleteLibraryDescription =>
      'Se eliminará la biblioteca. El contenido, los archivos originales y los favoritos se conservan.';

  @override
  String get searchLibrary => 'Buscar en la biblioteca';

  @override
  String get allSources => 'Todas las fuentes';

  @override
  String get allTypes => 'Todos los tipos';

  @override
  String get video => 'Vídeo';

  @override
  String get allWatchStates => 'Todos los estados de visualización';

  @override
  String get watched => 'Visto';

  @override
  String get unwatched => 'No visto';

  @override
  String get restoreIgnored =>
      'Restaurar los elementos ignorados en el próximo escaneo';

  @override
  String get sourceNeedsSetup => 'Hay que configurar la fuente';

  @override
  String get rescan => 'Volver a escanear';

  @override
  String get removeBinding => 'Quitar fuente de archivos';

  @override
  String get removeBindingConfirm => '¿Quitar esta fuente de archivos?';

  @override
  String get createFirstLibrary => 'Cree su primera biblioteca';

  @override
  String get noMatchingMedia => 'No hay contenido que coincida';

  @override
  String get libraryEmpty =>
      'Todavía no hay contenido. Elija dónde escanear o vuelva a escanear.';

  @override
  String get browseFailed =>
      'No se pudo explorar. Compruebe la fuente y vuelva a intentarlo.';

  @override
  String get scopeDescription =>
      'Elija una carpeta o una biblioteca del servidor a la que tenga acceso. El escaneo añade el contenido a la biblioteca sin descargarlo.';

  @override
  String get parent => 'Carpeta superior';

  @override
  String get loadMore => 'Cargar más';

  @override
  String get rootFolder => 'Carpeta raíz';

  @override
  String get confirmScanScope => 'Escanear este ámbito';

  @override
  String get chooseScanScope => 'Elegir ámbito de escaneo';

  @override
  String get defaultDescription =>
      'Los valores predeterminados se aplican cuando no se selecciona ninguna fuente. Los recursos existentes conservan su fuente y su cuenta originales.';

  @override
  String get defaultBrowse => 'Fuente de exploración predeterminada';

  @override
  String get defaultResolve => 'Fuente de resolución predeterminada';

  @override
  String get localFolder => 'Carpeta local';

  @override
  String get pickFolderFailed =>
      'No se pudo elegir una carpeta. Inténtelo de nuevo.';

  @override
  String get pickFolderUnavailable =>
      'Este dispositivo no tiene un selector de carpetas del sistema, por lo que no se pueden añadir carpetas locales. Use otro tipo de fuente.';

  @override
  String get openBrowserFailed =>
      'No se pudo abrir el navegador. Use el enlace de inicio de sesión para volver a intentarlo.';

  @override
  String get noPlexServers =>
      'No hay servidores accesibles en esta cuenta de Plex.';

  @override
  String get plexSignInFailed =>
      'No se pudo iniciar sesión en Plex. Inténtelo de nuevo.';

  @override
  String get enterToken => 'Introduzca un token de acceso para conectarse.';

  @override
  String get signInPlexFirst =>
      'Primero inicie sesión en Plex y elija un servidor.';

  @override
  String get connectionFormFailed =>
      'La conexión falló. Compruebe la dirección y las credenciales.';

  @override
  String get hidePassword => 'Ocultar contraseña';

  @override
  String get showPassword => 'Mostrar contraseña';

  @override
  String get copyPassword => 'Copiar contraseña';

  @override
  String get passwordCopied => 'Contraseña copiada';

  @override
  String get address => 'Dirección';

  @override
  String get addressHint => '192.168.1.10 o https://media.example.com';

  @override
  String get username => 'Nombre de usuario';

  @override
  String get guestHelp =>
      'Deje el nombre de usuario y la contraseña en blanco para el acceso de invitados.';

  @override
  String get password => 'Contraseña';

  @override
  String get keepCredentials =>
      'Deje en blanco para mantener el inicio de sesión actual.';

  @override
  String get advanced => 'Avanzado';

  @override
  String get port => 'Puerto';

  @override
  String get optionalPath => 'Ruta (opcional)';

  @override
  String get smbPathHint => 'Recurso compartido/carpeta-de-vídeos';

  @override
  String get serverPathHint =>
      'Por ejemplo, jellyfin; si no hay, déjelo en blanco.';

  @override
  String get scanExtensions => 'Extensiones de archivo que escanear';

  @override
  String get scanExtensionsHelp =>
      'Elija qué extensiones de archivo escanear. Los archivos ocultos se omiten.';

  @override
  String get scanExtensionsAllFiles =>
      'Si no selecciona ninguna, los archivos se escanean sin importar la extensión.';

  @override
  String get scanExtensionsVideo => 'Vídeo';

  @override
  String get scanExtensionsAudio => 'Audio';

  @override
  String get scanExtensionsCustom => 'Personalizado';

  @override
  String scanExtensionsSelected(int count, int total) {
    return '$count de $total seleccionadas';
  }

  @override
  String get scanExtensionsSelectAll => 'Seleccionar todo';

  @override
  String get scanExtensionsSelectNone => 'Borrar';

  @override
  String get scanExtensionsAddHint => 'p. ej., iso';

  @override
  String get scanExtensionsInvalid =>
      'Use solo letras, dígitos, - y +, empezando por una letra o un dígito, con un máximo de 16 caracteres por extensión.';

  @override
  String scanExtensionsRemove(String extension) {
    return 'Quitar $extension';
  }

  @override
  String get scanExtensionsRestoreDefaults =>
      'Restaurar valores predeterminados';

  @override
  String get optionalDomain => 'Grupo de trabajo (opcional)';

  @override
  String get waitingPlex => 'Esperando la autorización de Plex…';

  @override
  String get signInPlex => 'Iniciar sesión en Plex';

  @override
  String get signInPlexAgain => 'Volver a iniciar sesión en Plex';

  @override
  String get plexBrowserHelp =>
      'Inicie sesión en Plex en el navegador y luego elija un servidor.';

  @override
  String get reopenSignIn => 'Volver a abrir la página de inicio de sesión';

  @override
  String get server => 'Servidor';

  @override
  String get manualServer => 'Conectar manualmente';

  @override
  String get serverAddress => 'Dirección del servidor';

  @override
  String get portInAddress =>
      'Incluya el puerto personalizado en la dirección.';

  @override
  String get accessToken => 'Token de acceso';

  @override
  String get addSource => 'Añadir fuente multimedia';

  @override
  String get editSource => 'Editar fuente multimedia';

  @override
  String get type => 'Tipo';

  @override
  String get optionalName => 'Nombre (opcional)';

  @override
  String get chooseFolder => 'Elegir carpeta';

  @override
  String get folderAccessHelp =>
      'Elija una carpeta a la que esta aplicación tenga permiso de acceso.';

  @override
  String get loadSourcesFailed =>
      'No se pudieron cargar las fuentes. Inténtelo de nuevo.';

  @override
  String get filePlayFailed => 'No se pudo reproducir este archivo.';

  @override
  String get backToParent => 'Volver a la carpeta superior';

  @override
  String get disableSourceConfirm => '¿Desactivar la fuente multimedia?';

  @override
  String get disable => 'Desactivar';

  @override
  String get toggleSourceFailed =>
      'No se pudo cambiar el estado de la fuente. Inténtelo de nuevo.';

  @override
  String get connectionFailed => 'No se pudo conectar.';

  @override
  String get deleteSourceFailed =>
      'No se pudo eliminar la fuente. Inténtelo de nuevo.';

  @override
  String get folderEmpty => 'No hay contenido que explorar en esta carpeta.';

  @override
  String get addSourceShort => 'Añadir fuente';

  @override
  String get playerClosed => 'El reproductor está cerrado';

  @override
  String get historySaveFailed =>
      'No se pudo guardar el historial. La reproducción puede continuar.';

  @override
  String get adjustFailed =>
      'No se pudo realizar el ajuste. Inténtelo de nuevo.';

  @override
  String get audioTrack => 'Pista de audio';

  @override
  String get noAudioTracks => 'No hay pistas de audio disponibles';

  @override
  String get plDefaultAudioTrackOnly =>
      'Este televisor reproduce la pista de audio predeterminada del vídeo';

  @override
  String get subtitleTrack => 'Subtítulos';

  @override
  String get noSubtitleTracks => 'No hay subtítulos disponibles';

  @override
  String get subtitleOff => 'Sin subtítulos';

  @override
  String numberedSubtitleTrack(int id) {
    return 'Subtítulo $id';
  }

  @override
  String get playbackCommandFailed =>
      'No se pudo reproducir. Pruebe a abrirlo de nuevo.';

  @override
  String get openFileFailed => 'No se pudo abrir el archivo. Elíjalo de nuevo.';

  @override
  String get stopPlaybackFailed =>
      'No se pudo detener la reproducción. Pruebe a volver atrás de nuevo.';

  @override
  String get volume => 'Volumen';

  @override
  String get brightness => 'Brillo';

  @override
  String rewind(int seconds) {
    return 'Retroceder $seconds segundos';
  }

  @override
  String get pause => 'Pausar';

  @override
  String get play => 'Reproducir';

  @override
  String forward(int seconds) {
    return 'Avanzar $seconds segundos';
  }

  @override
  String get playbackSpeed => 'Velocidad de reproducción';

  @override
  String get morePlaybackSettings => 'Más ajustes de reproducción';

  @override
  String get lockControls => 'Bloquear controles';

  @override
  String get playerVolume => 'Volumen del reproductor';

  @override
  String get playerEmpty => 'Abra un vídeo para empezar a verlo';

  @override
  String get back => 'Atrás';

  @override
  String get playbackFailed =>
      'No se pudo reproducir este archivo. Compruébelo o pruebe con otro.';

  @override
  String get boost => '2× temporal · Suelte para restablecer';

  @override
  String get unlockControls => 'Desbloquear controles';

  @override
  String get saving => 'Guardando…';

  @override
  String get loading => 'Cargando…';

  @override
  String watchProgress(int position, int duration) {
    return 'Visto: $position / $duration min';
  }

  @override
  String metadataProgressLabel(int done, int total) {
    return 'Buscando información multimedia $done/$total';
  }

  @override
  String watchedMinutes(int minutes) {
    return ' · $minutes min vistos';
  }

  @override
  String localResource(String progress) {
    return 'Archivo local (el acceso se comprueba al reproducir)$progress';
  }

  @override
  String setupResource(String progress) {
    return 'Configure o active la fuente$progress';
  }

  @override
  String removeBindingDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return 'Esta fuente está vinculada a $_temp0. Si la quita, se borrarán los registros de archivos, el progreso de reproducción y la información multimedia de los elementos que solo se encuentran aquí. Los archivos originales se conservan.';
  }

  @override
  String disableSourceDescription(int playing, int running) {
    return '$playing en reproducción, $running solicitudes en curso. Las reproducciones iniciadas pueden terminar. Esta fuente dejará de aceptar nuevas solicitudes. Los ajustes, los favoritos y los archivos generados se conservan.';
  }

  @override
  String deleteSourceDescription(int fileSources, int playing, int running) {
    return 'Se borrarán los ajustes de conexión, los datos de inicio de sesión y $fileSources fuentes de archivos con sus registros, progreso e información multimedia. Los archivos originales se conservan. Las $playing reproducciones activas y las $running solicitudes en curso podrán terminar.';
  }

  @override
  String deleteNamedSource(String name) {
    return '¿Eliminar $name?';
  }

  @override
  String numberedAudioTrack(int id) {
    return 'Pista de audio $id';
  }

  @override
  String remainingTime(String time) {
    return 'Quedan $time';
  }

  @override
  String readSpeed(String speed) {
    return '$speed MB/s';
  }

  @override
  String get plRemoteBadge => 'Remoto';

  @override
  String get plRemoteBadgeTip =>
      'Transmisión por acceso remoto. Consume tráfico del servidor.';

  @override
  String get notVerified => 'Sin verificar';

  @override
  String get disabled => 'Desactivado';

  @override
  String get pendingApply => 'Pendiente';

  @override
  String get applied => 'Aplicado';

  @override
  String get applyFailed => 'No se pudo aplicar';

  @override
  String get credentialsMissing => 'Se requiere iniciar sesión';

  @override
  String get credentialsReady => 'Credenciales guardadas';

  @override
  String get localSource => 'Carpeta local';

  @override
  String get credentialsUnknown => 'Estado de las credenciales desconocido';

  @override
  String get screenOrientation => 'Orientación de la pantalla';

  @override
  String get orientationSystem => 'Seguir el sistema';

  @override
  String get orientationPortrait => 'Vertical';

  @override
  String get orientationLandscape => 'Horizontal';

  @override
  String get videoRotation => 'Rotación del vídeo';

  @override
  String get rotationOriginal => 'Original (0°)';

  @override
  String get sourceReady => 'Listo';

  @override
  String get sourceConnectionFailed => 'La conexión falló';

  @override
  String get sourceInitialized => 'Listo para probar la conexión';

  @override
  String get sourceSaved => 'Guardado · Sin verificar';

  @override
  String get credentialsNotRequired => 'No se requieren credenciales';

  @override
  String get credentialsUnverified => 'Credenciales guardadas · Sin verificar';

  @override
  String get credentialsExpiring => 'El token caduca en menos de 7 días';

  @override
  String get credentialsExpired => 'Token caducado';

  @override
  String get credentialsRejected =>
      'Error de autenticación · Actualice las credenciales';

  @override
  String get credentialsVerified => 'Conexión verificada';

  @override
  String get playbackPosition => 'Posición de reproducción';

  @override
  String get shadHours => 'Horas';

  @override
  String get shadMinutes => 'Minutos';

  @override
  String get shadSeconds => 'Segundos';

  @override
  String get shadPeriod => 'Período';

  @override
  String get shadMorning => 'a. m.';

  @override
  String get shadSelectDate => 'Seleccionar fecha';

  @override
  String get shadCut => 'Cortar';

  @override
  String get shadCopy => 'Copiar';

  @override
  String get shadPaste => 'Pegar';

  @override
  String get shadSelectAll => 'Seleccionar todo';

  @override
  String get shadDone => 'Listo';

  @override
  String scanFoundMedia(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n archivos multimedia encontrados',
      one: '1 archivo multimedia encontrado',
    );
    return '$_temp0';
  }

  @override
  String get detailOverview => 'Sinopsis';

  @override
  String get detailCast => 'Reparto';

  @override
  String get detailDirectors => 'Dirección';

  @override
  String seasonLabel(int n) {
    return 'Temporada $n';
  }

  @override
  String episodeLabel(int n) {
    return 'Episodio $n';
  }

  @override
  String get detailNoEpisodes => 'Todavía no hay episodios que reproducir.';

  @override
  String get detailExtras => 'Extras';

  @override
  String get metadata => 'Metadatos';

  @override
  String get metadataIdentify => 'Identificar o volver a asociar';

  @override
  String get metadataImport => 'Importar NFO e imágenes de esta carpeta';

  @override
  String get metadataRefresh => 'Actualizar los datos asociados';

  @override
  String get metadataSource => 'Origen de los campos';

  @override
  String get metadataFilename => 'Nombre de archivo';

  @override
  String get metadataQuery => 'Título o nombre';

  @override
  String get metadataYear => 'Año (opcional)';

  @override
  String get metadataProviderId => 'ID de TMDB (opcional)';

  @override
  String get metadataLanguage => 'Idioma de los metadatos';

  @override
  String get metadataToken => 'Token de acceso de lectura de TMDB';

  @override
  String get metadataConfigure => 'Configurar TMDB';

  @override
  String get metadataPrivacy =>
      'Identifica los vídeos automáticamente. Solo se envían a TMDB los títulos, años, identificadores e idioma.';

  @override
  String get metadataSaved => 'Configuración de TMDB guardada';

  @override
  String get metadataCandidates => 'Elija una obra';

  @override
  String get metadataChooseChildren => 'Elija una temporada y un episodio';

  @override
  String get metadataConfirm => 'Confirmar esta coincidencia';

  @override
  String get metadataKeepLocks =>
      'Se conservan los datos y pósteres bloqueados, el progreso de reproducción y las versiones de los archivos.';

  @override
  String get metadataOverview => 'Sinopsis';

  @override
  String get metadataOriginalTitle => 'Título original';

  @override
  String get metadataGenres => 'Géneros';

  @override
  String get metadataEdit => 'Editar y bloquear datos';

  @override
  String get metadataRestore => 'Usar el valor automático';

  @override
  String get metadataArtwork => 'Elegir póster';

  @override
  String get metadataArtworkLocked => 'Póster bloqueado';

  @override
  String get metadataReset => 'Restablecer coincidencia';

  @override
  String get metadataResetDescription =>
      'Se eliminarán los datos importados y la coincidencia. Se conservan sus ediciones, los pósteres bloqueados y los datos de reproducción.';

  @override
  String get metadataClearCache => 'Borrar la caché de imágenes';

  @override
  String get metadataBatch => 'Importar metadatos de la biblioteca';

  @override
  String get metadataBatchDone =>
      'Importación de metadatos de la biblioteca finalizada. Consulte el estado de cada elemento.';

  @override
  String get metadataUnmatched => 'No se encontraron metadatos coincidentes';

  @override
  String get metadataAwaiting => 'Elija una coincidencia';

  @override
  String get metadataCompleted => 'Metadatos guardados';

  @override
  String get metadataCancelled =>
      'Cancelado o interrumpido; la información guardada se conserva';

  @override
  String get metadataBusy => 'Buscando metadatos…';

  @override
  String get metadataNotStarted => 'Sin identificar';

  @override
  String get metadataFailed =>
      'No se pudieron leer los metadatos. El contenido existente sigue disponible.';

  @override
  String get metadataConflict =>
      'Los datos corresponden a títulos distintos. Elija la coincidencia correcta.';

  @override
  String get metadataStale =>
      'La información cambió durante la búsqueda. Busque de nuevo.';

  @override
  String get metadataAuth =>
      'Configure un token de acceso de lectura de TMDB válido.';

  @override
  String get metadataOffline =>
      'La solicitud de red falló. Vuelva a intentarlo cuando tenga conexión.';

  @override
  String get metadataPermission =>
      'La fuente no permite leer este archivo adjunto.';

  @override
  String get metadataRateLimited =>
      'Demasiadas solicitudes a TMDB. Inténtelo de nuevo más tarde.';

  @override
  String get metadataMissingSource => 'Falta el archivo de origen';

  @override
  String get metadataForgetToken => 'Quitar token de TMDB';

  @override
  String get metadataTokenSaved =>
      'Token de TMDB guardado en este dispositivo.';

  @override
  String get metadataTokenMissing =>
      'No se ha configurado ningún token de TMDB.';

  @override
  String get metadataTokenStatusSaved => 'Guardado';

  @override
  String get metadataTokenStatusMissing => 'Sin configurar';

  @override
  String get metadataSearch => 'Buscar en TMDB';

  @override
  String get aiAssistant => 'Asistente';

  @override
  String get aiPrivacyNotice =>
      'Sus mensajes, el contexto seleccionado y los resultados de las herramientas se envían al proveedor de modelos que haya configurado.';

  @override
  String get aiWelcome =>
      'Pídame que busque contenido, que continúe una reproducción o que la controle. Para empezar, configure un modelo.';

  @override
  String get aiYou => 'Usted';

  @override
  String get aiToolResult => 'Resultado de la herramienta';

  @override
  String get aiConfirmAction => 'Confirmar este cambio';

  @override
  String get aiApprove => 'Aprobar';

  @override
  String get aiInputHint => '¿Qué le gustaría ver?';

  @override
  String get aiStop => 'Detener generación';

  @override
  String get aiSend => 'Enviar';

  @override
  String get aiToolFailed => 'La herramienta no se completó';

  @override
  String get aiConfigureFirst =>
      'En Ajustes del modelo, introduzca la URL de la API, el nombre del modelo y la clave de API.';

  @override
  String get aiSendFailed =>
      'No se pudo enviar. Compruebe la longitud del texto e inténtelo de nuevo.';

  @override
  String get aiCancelled =>
      'Generación detenida. Las acciones completadas se conservan.';

  @override
  String get aiTimeout =>
      'Se agotó el tiempo de espera de la solicitud. Las acciones completadas se conservan.';

  @override
  String get aiBudgetReached =>
      'Se alcanzó el límite de este turno. Los resultados completados se conservan.';

  @override
  String get aiProviderFailed =>
      'La solicitud al modelo falló. Compruebe la clave de API, la URL y el modelo.';

  @override
  String get aiInterrupted =>
      'La aplicación se cerró antes de terminar. Las acciones no se volverán a ejecutar.';

  @override
  String aiTokenUsage(int count) {
    return 'Tokens notificados: $count';
  }

  @override
  String get aiModelSettings => 'Ajustes del modelo';

  @override
  String get aiProviderDescription =>
      'API compatible con OpenAI. Las claves se guardan solo en este dispositivo.';

  @override
  String get aiEndpoint => 'URL de la API';

  @override
  String get aiModel => 'Nombre del modelo';

  @override
  String get aiApiKey => 'Clave de API';

  @override
  String get aiKeyRequired => 'Introduzca una clave de API';

  @override
  String get aiKeySaved => 'Deje en blanco para conservar la clave guardada';

  @override
  String get aiSaveFailed =>
      'No se pudo guardar. Compruebe la configuración y el acceso al almacén de credenciales.';

  @override
  String aiExecuting(String name) {
    return 'Ejecutando $name…';
  }

  @override
  String get aiAuthenticationFailed =>
      'No se pudo autenticar. Compruebe que la clave de API y la URL sean del mismo proveedor.';

  @override
  String get aiRateLimited =>
      'Se alcanzó el límite de solicitudes del proveedor. Inténtelo de nuevo más tarde.';

  @override
  String get aiRequestRateLimited =>
      'Las solicitudes son demasiado frecuentes. Espere un minuto e inténtelo de nuevo.';

  @override
  String get aiDailyQuotaExceeded =>
      'Se ha agotado la cuota gratuita de hoy. Inténtelo de nuevo mañana o use su propio servicio de modelos en Ajustes.';

  @override
  String get aiProviderBusy =>
      'El servicio del modelo está ocupado. Inténtelo de nuevo más tarde.';

  @override
  String get aiProtocolMismatch =>
      'Esta URL de API o este modelo no admite la solicitud. Revise los resultados de la prueba de conexión.';

  @override
  String get aiTextToolCall =>
      'Tras reintentarlo, el modelo sigue devolviendo las llamadas a herramientas como texto. Compruebe si el modelo y la API admiten llamadas a herramientas.';

  @override
  String get metadataAutomaticQueued => 'En cola para identificar';

  @override
  String get metadataAutomaticWaitingConfig =>
      'Añada un token de TMDB válido para buscar información multimedia automáticamente. La importación de NFO locales y la reproducción siguen disponibles.';

  @override
  String get metadataAutomaticRetry => 'Reintentar búsquedas sin terminar';

  @override
  String metadataAutomaticStatus(
    int queued,
    int running,
    int waiting,
    int failed,
  ) {
    return 'Búsqueda en segundo plano · $queued en cola · $running en curso · $waiting pendientes de selección · $failed con error';
  }

  @override
  String get fileSources => 'Fuentes de archivos';

  @override
  String get nameFileSource => 'Nombre de esta fuente de archivos';

  @override
  String get fileSourceEnable => 'Activar';

  @override
  String get fileSourceDisable => 'Desactivar';

  @override
  String get fileSourceDisabled => 'Desactivado';

  @override
  String get noFileSources =>
      'Todavía no hay fuentes de archivos. Añada una carpeta para crear su biblioteca.';

  @override
  String get removeFileSourceConfirm => '¿Quitar esta fuente de archivos?';

  @override
  String get libraryEmptyNoMedia =>
      'No se encontró contenido. Vuelva a escanear o compruebe los nombres de los archivos.';

  @override
  String get chooseFolderDescription =>
      'Elija una carpeta como fuente de archivos. El escaneo añade el contenido a la biblioteca sin descargarlo.';

  @override
  String get confirmFolder => 'Usar esta carpeta';

  @override
  String get libraryNoFileSources =>
      'Todavía no hay fuentes de archivos. Añada una carpeta a una conexión en Fuentes.';

  @override
  String get sourceTabConnections => 'Conexiones';

  @override
  String get sourceTabFileSources => 'Fuentes de archivos';

  @override
  String get aiNewChat => 'Nueva conversación';

  @override
  String get aiChatHistory => 'Conversaciones';

  @override
  String get aiShowMedia => 'Mostrar el contenido de Inicio';

  @override
  String get aiExpandChat => 'Expandir en Inicio';

  @override
  String get aiLatest => 'Volver a lo más reciente';

  @override
  String get aiDraftNext =>
      'Respondiendo. Puede ir redactando el siguiente mensaje.';

  @override
  String get aiSuggestMedia => 'Ayúdame a encontrar una película';

  @override
  String get aiSuggestResume => '¿Dónde lo dejé?';

  @override
  String get aiToolPreparing => 'Preparando';

  @override
  String get aiToolRunning => 'En ejecución';

  @override
  String get aiToolWaiting => 'Esperando confirmación';

  @override
  String get aiToolSucceeded => 'Completado';

  @override
  String get aiToolCancelled => 'No ejecutado o cancelado';

  @override
  String get aiActionExpired =>
      'Esta acción ya no está disponible. Vuelva a seleccionarla.';

  @override
  String get aiRemoteImageBlocked => 'Imagen remota no cargada';

  @override
  String get aiOpenLink => '¿Abrir enlace externo?';

  @override
  String get aiLinkBlocked => 'No se puede abrir este enlace';

  @override
  String get aiTaskSubmitted => 'Tarea enviada';

  @override
  String get aiPartialFailure => 'Algunas fuentes no están disponibles';

  @override
  String get aiMoreResults => 'Hay más resultados. Pida ver otra página.';

  @override
  String get aiNoResults => 'No hay resultados que coincidan';

  @override
  String get aiUntitledChat => 'Nueva conversación';

  @override
  String get aiHistoryEmpty => 'Todavía no hay conversaciones';

  @override
  String get aiReplying => 'Respondiendo…';

  @override
  String get aiToolSummary =>
      'Las acciones y los resultados provienen de servicios locales';

  @override
  String get aiEarlier => 'Cargar mensajes anteriores';

  @override
  String get anonymousHelp =>
      'Deje el nombre de usuario y la contraseña en blanco para el acceso anónimo.';

  @override
  String get s3AccessKey => 'ID de clave de acceso';

  @override
  String get s3SecretKey => 'Clave de acceso secreta';

  @override
  String get s3AnonymousHelp => 'Los buckets públicos no necesitan claves.';

  @override
  String get s3Region => 'Región (opcional, us-east-1 de forma predeterminada)';

  @override
  String get s3PathHint => 'bucket/prefijo-opcional, p. ej., media/movies';

  @override
  String get remotePathHint =>
      'p. ej., media/movies; deje en blanco para la raíz';

  @override
  String get dlnaSearch => 'Buscar en la red local';

  @override
  String get dlnaSearching => 'Buscando…';

  @override
  String get dlnaNoDevices =>
      'No se encontraron servidores multimedia. Puede introducir manualmente la URL de descripción del dispositivo.';

  @override
  String get lanDiscoveryNoServices =>
      'No se encontraron servicios en tu red local. Puedes introducir la dirección del servidor manualmente.';

  @override
  String get dlnaDevice => 'Dispositivo';

  @override
  String get dlnaAddress => 'URL de descripción del dispositivo';

  @override
  String get dlnaAddressHelp =>
      'Se rellena al elegir un dispositivo detectado; también se puede introducir manualmente.';

  @override
  String get aiOpenExternal => 'Abrir enlace';

  @override
  String get serverBrowseAll => 'Todo';

  @override
  String get serverUnavailable => 'No se puede conectar con este servidor';

  @override
  String get serverEmpty => 'Todavía no hay nada aquí';

  @override
  String get serverLoadMore => 'Cargar más';

  @override
  String get localLibrary => 'Biblioteca local';

  @override
  String get remoteHomeAccess => 'Acceso remoto al hogar';

  @override
  String get remoteProxy => 'Servicio (proxy de frpc)';

  @override
  String get remoteNoProxies =>
      'No hay servicios remotos disponibles. Únase a un espacio en Ajustes → Compartir y sincronizar y luego actualice los servicios remotos.';

  @override
  String remoteProxyMissing(String name) {
    return '$name (falta en los ajustes de la aplicación)';
  }

  @override
  String get remoteLanAddress => 'Dirección HTTPS de LAN vinculada';

  @override
  String get remoteLanFingerprint => 'SHA-256 del certificado del servicio LAN';

  @override
  String get remoteLanIdentityHelp =>
      'Confirme la huella hexadecimal de 64 dígitos por un canal de confianza. El certificado también debe superar las comprobaciones de confianza del sistema.';

  @override
  String get remoteAutomatic => 'Automático: LAN verificada; si no, remoto';

  @override
  String get remoteLocalOnly => 'Solo LAN';

  @override
  String get remoteRemoteOnly => 'Solo remoto';

  @override
  String get developerMode => 'Modo de desarrollador';

  @override
  String get developerModeDescription =>
      'Muestra las herramientas de depuración.';

  @override
  String get debugToolsSwitch => 'Herramientas de depuración';

  @override
  String get developerEntryUnlocked =>
      'Las opciones de desarrollo ya aparecen en Ajustes.';

  @override
  String get developerEntryAlreadyUnlocked =>
      'Las opciones de desarrollo ya están visibles.';

  @override
  String developerUnlockRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toque $count veces más para mostrar las opciones de desarrollo',
      one: 'Toque 1 vez más para mostrar las opciones de desarrollo',
    );
    return '$_temp0';
  }

  @override
  String get metadataConfigureInSettings =>
      'Para buscar, añada un token de acceso de lectura en Ajustes → TMDB.';

  @override
  String get scrapeManagement => 'Información multimedia importada';

  @override
  String get scrapedCount => 'Elementos con información importada';

  @override
  String scrapedCountValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String get scrapeStorage => 'Almacenamiento utilizado';

  @override
  String scrapeStorageDetail(String database, String artwork) {
    return 'Base de datos $database · Caché de imágenes $artwork';
  }

  @override
  String get scrapeLoading => 'Calculando…';

  @override
  String get scrapeClear => 'Borrar la información importada';

  @override
  String get scrapeClearHint =>
      'Elimina los datos de TMDB y NFO y los pósteres en caché.';

  @override
  String get scrapeClearTitle => '¿Borrar la información importada?';

  @override
  String get scrapeClearDescription =>
      'Se borrarán de forma permanente los datos de TMDB y NFO, las coincidencias y los pósteres descargados. Se conservan los vídeos, el progreso de reproducción, los datos proporcionados por el servidor y sus ediciones. La búsqueda automática se reiniciará si TMDB está configurado.';

  @override
  String get scrapeCleared => 'Se ha borrado la información importada.';

  @override
  String get scrapeClearFailed =>
      'No se pudo borrar. Vuelva a intentarlo más tarde.';

  @override
  String get artworkCacheLimit => 'Límite de la caché de imágenes';

  @override
  String get artworkCacheLimitDescription =>
      'Cuando se llena la caché, se borran las descargas más antiguas. Se conservan las imágenes bloqueadas.';

  @override
  String get metadataProgressDone =>
      'Búsqueda de información multimedia completada';

  @override
  String get edit => 'Editar';

  @override
  String get refresh => 'Actualizar';

  @override
  String get addFileSourceShort => 'Añadir carpeta';

  @override
  String shelfViewAll(int count) {
    return 'Todo · $count';
  }

  @override
  String get recentlyAdded => 'Añadido recientemente';

  @override
  String get homeFeatured => 'Destacado';

  @override
  String get homeHeroDetails => 'Detalles';

  @override
  String get detailResume => 'Continuar';

  @override
  String detailResumeEpisode(int season, int episode) {
    return 'Continuar T$season · E$episode';
  }

  @override
  String get detailMovieParts => 'Partes de la película';

  @override
  String moviePartNumber(int number) {
    return 'Parte $number';
  }

  @override
  String detailPlayEpisode(int season, int episode) {
    return 'Reproducir T$season · E$episode';
  }

  @override
  String detailMinutesLeft(int n) {
    return 'Quedan $n min';
  }

  @override
  String detailVersionTag(String tag) {
    return 'Versión · $tag';
  }

  @override
  String get detailStarring => 'Protagonistas';

  @override
  String get detailSource => 'Fuente';

  @override
  String get detailMore => 'Más';

  @override
  String get tvShows => 'Series de TV';

  @override
  String seasonCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n temporadas',
      one: '1 temporada',
    );
    return '$_temp0';
  }

  @override
  String seasonEpisodeShort(int season, int episode) {
    return 'T$season E$episode';
  }

  @override
  String get detailCastAndCrew => 'Reparto y equipo';

  @override
  String get detailGenres => 'Géneros';

  @override
  String get detailCollection => 'Colección';

  @override
  String get detailVersions => 'Versiones';

  @override
  String get detailViewAll => 'Ver todo';

  @override
  String get detailScrollStart => 'Volver al inicio';

  @override
  String get detailScrollEnd => 'Ir al final';

  @override
  String detailEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodios',
      one: '1 episodio',
    );
    return '$_temp0';
  }

  @override
  String detailMovieCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n películas',
      one: '1 película',
    );
    return '$_temp0';
  }

  @override
  String detailRuntime(int n) {
    return '$n min';
  }

  @override
  String get markWatched => 'Marcar como visto';

  @override
  String get markUnwatched => 'Marcar como no visto';

  @override
  String get aiMore => 'Más';

  @override
  String get aiGreeting => '¿Qué le gustaría ver esta noche?';

  @override
  String get aiSuggestTonight => 'Recomiéndame una película para esta noche';

  @override
  String get aiSuggestContinue => 'Seguir con lo que estaba viendo';

  @override
  String get aiSuggestSciFi => '¿Qué ciencia ficción hay en mi biblioteca?';

  @override
  String get aiTestConnection => 'Probar conexión';

  @override
  String get aiCheckingConnection => 'Probando la conexión…';

  @override
  String get aiConnectionOk =>
      'Prueba de conexión superada (aún sin guardar). Toque Guardar para aplicar.';

  @override
  String get aiConnectionOkNoTools =>
      'Prueba de conexión superada, sin compatibilidad con herramientas (aún sin guardar). Toque Guardar para aplicar.';

  @override
  String get aiInvalidSettings =>
      'Introduzca una URL de API HTTPS válida y un nombre de modelo.';

  @override
  String get remoteConnectionMode => 'Modo de conexión';

  @override
  String get ffmpegSnapshotDebug => 'Depuración de capturas de FFmpeg';

  @override
  String get ffmpegSnapshotAgain => 'Tomar otra';

  @override
  String ffmpegSnapshotAt(String time, String duration) {
    return 'Fotograma en $time de $duration';
  }

  @override
  String ffmpegSnapshotFailed(String reason) {
    return 'La captura falló ($reason).';
  }

  @override
  String get ffmpegUnavailable =>
      'El procesamiento con FFmpeg no está disponible en esta compilación.';

  @override
  String get asrDebugTitle => 'Depuración de audio y subtítulos';

  @override
  String get asrChooseEpisode => 'Elija un episodio';

  @override
  String get asrSectionResource => 'Recurso actual';

  @override
  String get asrSectionInput => 'Entrada';

  @override
  String get asrSectionBackend => 'Reconocimiento';

  @override
  String get asrSectionActions => 'Acciones';

  @override
  String get asrSectionStatus => 'Estado';

  @override
  String get asrSectionAudio => 'Resultado de audio';

  @override
  String get asrSectionSubtitles => 'Subtítulos';

  @override
  String get asrSectionDebug => 'Información de depuración';

  @override
  String get asrTitle => 'Título';

  @override
  String get asrEpisode => 'Episodio';

  @override
  String get asrVersion => 'Versión';

  @override
  String get asrDuration => 'Duración';

  @override
  String get asrUnknown => 'Desconocido';

  @override
  String get asrStart => 'Inicio (s o mm:ss)';

  @override
  String get asrEnd => 'Fin (s o mm:ss)';

  @override
  String get asrWhole => 'Episodio completo';

  @override
  String get asrRangeHint =>
      'Están seleccionados los primeros 60 segundos. Elija Episodio completo para procesarlo todo.';

  @override
  String get asrWholeUnavailable =>
      'La duración es desconocida. Elija el intervalo que desea procesar.';

  @override
  String get asrRangeInvalid =>
      'Elija un final posterior al inicio y dentro de la duración del vídeo.';

  @override
  String asrChannels(int n) {
    return '$n canales';
  }

  @override
  String get asrNotDecodable => 'no se puede decodificar';

  @override
  String get asrEmbedded => 'En el dispositivo';

  @override
  String get asrHttp => 'Servicio HTTP';

  @override
  String get asrNoBackends =>
      'Configure un servicio o modelo de reconocimiento.';

  @override
  String get asrChecking => 'Comprobando…';

  @override
  String asrBackendReady(String engine, String revision) {
    return 'Listo · $engine · modelo $revision';
  }

  @override
  String asrBackendUnavailable(String reason) {
    return 'No disponible: $reason';
  }

  @override
  String get asrExtractOnly => 'Solo extraer audio';

  @override
  String get asrExtractAndTranscribe => 'Extraer audio y generar subtítulos';

  @override
  String get asrStagePreparing => 'Preparando contenido';

  @override
  String get asrStageExtracting => 'Extrayendo audio';

  @override
  String get asrStageUploading => 'Subiendo';

  @override
  String get asrStageQueued => 'En cola';

  @override
  String get asrStageTranscribing => 'Transcribiendo voz';

  @override
  String get asrStageFormatting => 'Generando subtítulos';

  @override
  String get asrCancelling => 'Cancelando…';

  @override
  String get asrCancelled => 'Cancelado';

  @override
  String get asrSucceeded => 'Finalizado';

  @override
  String asrFailed(String reason) {
    return 'Error: $reason';
  }

  @override
  String get asrAudioTrack => 'Pista';

  @override
  String get asrAudioFormat => 'Formato';

  @override
  String get asrAudioSize => 'Tamaño';

  @override
  String get asrAudioReused =>
      'Se usa el audio de una extracción con los mismos ajustes';

  @override
  String get asrNoSpeech => 'No se reconoció voz en este intervalo.';

  @override
  String get asrWholeResult => 'Episodio completo';

  @override
  String asrPartialResult(String start, String end) {
    return 'Intervalo seleccionado: $start – $end';
  }

  @override
  String get asrSave => 'Guardar subtítulos';

  @override
  String get asrExport => 'Exportar…';

  @override
  String get asrExported => 'Exportado.';

  @override
  String get asrSaved =>
      'Guardado. Busque «Reconocido» en la lista de subtítulos.';

  @override
  String get asrSavedPartial =>
      'Intervalo guardado. Busque «Reconocido» en la lista de subtítulos.';

  @override
  String get asrSaveHint =>
      'Guarde antes de salir para conservar los subtítulos nuevos. Los subtítulos existentes y la reproducción no cambian.';

  @override
  String get asrTaskId => 'ID de tarea';

  @override
  String get asrBackendLabel => 'Backend';

  @override
  String get asrModel => 'Modelo';

  @override
  String get asrEngine => 'Motor';

  @override
  String get asrLanguage => 'Idioma (auto / zh / en …)';

  @override
  String get asrRemoteJob => 'Tarea remota';

  @override
  String get asrError => 'Error';

  @override
  String get asrContinue => 'Continuar';

  @override
  String get asrWholeTitle => '¿Procesar el vídeo completo?';

  @override
  String asrWholeBody(String duration, String size) {
    return 'Duración: $duration; unos $size de audio. Esto puede tardar un rato.';
  }

  @override
  String get asrUploadTitle =>
      '¿Subir el audio a un servicio de reconocimiento?';

  @override
  String asrUploadBody(String host, String range, String insecure) {
    return 'Se subirá el audio de $range a $host. $insecure';
  }

  @override
  String get asrUploadInsecure =>
      'Este servicio usa HTTP, por lo que el audio se transmite sin cifrar.';

  @override
  String get asrUploadAllow => 'Permitir subida';

  @override
  String get asrUploadAuthorized => 'subida permitida';

  @override
  String get asrErrorNoAudio => 'Este archivo no tiene pista de audio.';

  @override
  String get asrErrorDurationUnknown => 'Duración desconocida.';

  @override
  String get asrErrorModelMissing => 'Modelo no instalado.';

  @override
  String get asrErrorEngineUnavailable =>
      'Esta versión no admite el reconocimiento en el dispositivo.';

  @override
  String get asrErrorUnreachable => 'No se pudo conectar con el servicio.';

  @override
  String get asrErrorUnauthorized =>
      'El servicio no pudo autenticarle. Compruebe el token de acceso.';

  @override
  String get asrErrorUploadConsent =>
      'No se ha autorizado la subida a este servicio.';

  @override
  String get asrErrorTls => 'No se pudo verificar el certificado del servicio.';

  @override
  String get asrErrorRemoteStream =>
      'Esta fuente aún no se puede leer localmente.';

  @override
  String get asrErrorTrackChanged =>
      'El archivo ha cambiado. Vuelva a elegir la pista de audio.';

  @override
  String get asrSettingsTitle => 'Reconocimiento de voz';

  @override
  String get asrModelFooter =>
      'Descargue un modelo para usarlo. OpenPlayX comprueba primero el archivo.';

  @override
  String get asrModelDownload => 'Descargar';

  @override
  String asrModelDownloading(String done, String total) {
    return 'Descargando $done / $total';
  }

  @override
  String get asrModelDownloadFailed =>
      'La descarga falló o el archivo no superó la verificación.';

  @override
  String get asrModelImport => 'Importar archivo de modelo…';

  @override
  String get asrModelImportRejected =>
      'El tamaño o la suma de verificación del archivo de modelo no coincide.';

  @override
  String get asrModelInstalled => 'Instalado';

  @override
  String get asrModelInUse => 'Instalado · en uso';

  @override
  String get asrModelNotInstalled => 'No instalado';

  @override
  String get asrModelUse => 'Usar';

  @override
  String get asrModelRemove => 'Eliminar';

  @override
  String get asrServicesTitle => 'Servicios de reconocimiento';

  @override
  String get asrAddService => 'Añadir servicio HTTP';

  @override
  String get asrEditService => 'Editar servicio';

  @override
  String get asrRemoveService => 'Eliminar';

  @override
  String get asrServicePrivacy =>
      'Sube el audio con su permiso; no incluye enlaces de vídeo ni credenciales del NAS.';

  @override
  String get asrServiceName => 'Nombre';

  @override
  String get asrServiceUrl => 'URL del servicio';

  @override
  String get asrServiceToken => 'Token de acceso';

  @override
  String get asrServiceUrlInvalid =>
      'Introduzca una URL https:// sin credenciales (http:// solo si se permite abajo).';

  @override
  String get asrServiceInvalid => 'Compruebe el modelo y el idioma.';

  @override
  String get asrAllowHttp => 'Permitir HTTP sin cifrar (solo LAN)';

  @override
  String get asrAllowHttpHint =>
      'El audio se transmitiría sin cifrar. La comprobación de certificados HTTPS nunca se desactiva.';

  @override
  String get asrInstallModel => 'Instale o elija un modelo';

  @override
  String get asrRecheck => 'Volver a comprobar';

  @override
  String asrTranscribeBlocked(String reason) {
    return 'Reconocimiento no disponible: $reason';
  }

  @override
  String get embeddedSubtitles => 'Subtítulos incrustados';

  @override
  String get externalSubtitles => 'Subtítulos externos';

  @override
  String get recognizedSubtitles => 'Subtítulos reconocidos';

  @override
  String get recognizedSubtitleBadge => 'Reconocido';

  @override
  String recognizedSubtitleTitle(String time) {
    return 'Guardado $time';
  }

  @override
  String recognizedSubtitlePartial(String start, String end) {
    return 'Parcial $start–$end';
  }

  @override
  String get recognizedSubtitleFull => 'Episodio completo';

  @override
  String get addSourceConnection => 'Añadir conexión';

  @override
  String get sourcesDescription =>
      'Conecte un servidor, una unidad en la nube o una carpeta.';

  @override
  String sourceActions(String name) {
    return 'Acciones para $name';
  }

  @override
  String get browseSourceFiles => 'Explorar archivos';

  @override
  String get sourceAwaitingVerification => 'Pendiente de verificación';

  @override
  String sourceFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fuentes de archivos',
      one: '1 fuente de archivos',
    );
    return '$_temp0';
  }

  @override
  String get sourceRootFolder => 'Carpeta raíz';

  @override
  String get rescanFileSource => 'Volver a escanear';

  @override
  String plAbASet(String time) {
    return 'Punto A fijado en $time';
  }

  @override
  String get plAbClear => 'Quitar bucle A-B';

  @override
  String get plAbCleared => 'Bucle A-B quitado';

  @override
  String get plAbLoop => 'Bucle A-B';

  @override
  String plAbLooping(String a, String b) {
    return 'En bucle $a – $b';
  }

  @override
  String get plAbSetA => 'Fijar punto A';

  @override
  String get plAbSetB => 'Fijar punto B';

  @override
  String get plAdvancedTools => 'Fila de herramientas avanzadas';

  @override
  String get plAspectDefault => 'Predeterminado';

  @override
  String get plAspectRatio => 'Relación de aspecto';

  @override
  String get plAudioDelay => 'Retardo del audio';

  @override
  String plBoosting(String speed) {
    return 'Avance rápido $speed · suelte para restablecer';
  }

  @override
  String get plDelayHint =>
      'Los valores positivos retrasan el audio o los subtítulos.';

  @override
  String get plExitFullscreen => 'Salir de pantalla completa';

  @override
  String get plFaster => 'Más rápido';

  @override
  String get plFitBest => 'Ajustar a la pantalla';

  @override
  String get plFitFill => 'Rellenar la pantalla';

  @override
  String get plFitMode => 'Tamaño de imagen';

  @override
  String get plFitOriginal => 'Tamaño original';

  @override
  String get plFullscreen => 'Pantalla completa';

  @override
  String get plGo => 'Ir';

  @override
  String get plInfo => 'Información';

  @override
  String get plInfoDuration => 'Duración';

  @override
  String get plInfoResolution => 'Resolución';

  @override
  String get plInfoTitle => 'Título';

  @override
  String get plJumpBackMedium => 'Retroceder 1 minuto';

  @override
  String get plJumpExtraShort => 'Saltar 3 segundos';

  @override
  String get plJumpForwardMedium => 'Avanzar 1 minuto';

  @override
  String get plJumpLong => 'Saltar 5 minutos';

  @override
  String plJumpSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get plJumpToTime => 'Ir a un momento';

  @override
  String get plJumpToTimeInvalid =>
      'Introduzca un tiempo como 1:23:45 o 12:30.';

  @override
  String get plLoadSubtitle => 'Cargar archivo de subtítulos…';

  @override
  String get plLockShort => 'Bloquear';

  @override
  String get plMediaInfo => 'Información multimedia';

  @override
  String get plMenuAudio => 'Audio';

  @override
  String get plMenuPlayback => 'Reproducción';

  @override
  String get plMenuSubtitle => 'Subtítulos';

  @override
  String get plMenuVideo => 'Vídeo';

  @override
  String get plMenuView => 'Vista';

  @override
  String get plMute => 'Silenciar';

  @override
  String get plMuted => 'Silenciado';

  @override
  String get plNextAudioTrack => 'Siguiente pista de audio';

  @override
  String get plNextSubtitle => 'Siguiente subtítulo';

  @override
  String get plNormalSpeed => 'Velocidad normal';

  @override
  String get plOrientationShort => 'Girar';

  @override
  String get plPicture => 'Imagen';

  @override
  String get plPictureAndSound => 'Imagen y sonido';

  @override
  String get plInvertColors => 'Invertir colores';

  @override
  String get plInvertColorsOn => 'Activado';

  @override
  String get plInvertColorsOff => 'Desactivado';

  @override
  String get plInvertColorsUnavailable => 'No disponible';

  @override
  String get plInvertColorsFailed =>
      'No se pudo cambiar la inversión de colores del vídeo.';

  @override
  String get plRepeatMode => 'Repetición';

  @override
  String get plRepeatOff => 'No repetir';

  @override
  String get plRepeatOne => 'Repetir este elemento';

  @override
  String get plReset => 'Restablecer';

  @override
  String get plSettingsAndEffects => 'Ajustes y efectos';

  @override
  String get plShortcuts => 'Atajos de teclado';

  @override
  String plShortcutJump(String time) {
    return 'Saltar $time';
  }

  @override
  String get plSpeedFine => 'Ajuste fino de velocidad';

  @override
  String get plPreviousSubtitle => 'Subtítulo anterior';

  @override
  String get plShortcutFocus => 'Control siguiente';

  @override
  String get plShortcutClose => 'Cerrar o volver un nivel';

  @override
  String get plShortcutTimeline => 'Barra de progreso (primero Tab)';

  @override
  String get plShortcutPreview => 'Previsualizar una posición';

  @override
  String get plShortcutEnds => 'Previsualizar inicio / fin';

  @override
  String get plShortcutCommit => 'Ir a la posición previsualizada';

  @override
  String get plShortcutDiscard => 'Descartar la previsualización';

  @override
  String get plShowPosition => 'Mostrar posición';

  @override
  String get plSleepEndOfItem => 'Al terminar el contenido';

  @override
  String get plSleepFinished => 'El temporizador ha pausado la reproducción';

  @override
  String plSleepMinutes(int minutes) {
    return '$minutes minutos';
  }

  @override
  String get plSleepOff => 'Desactivado';

  @override
  String get plSleepShort => 'Temporizador';

  @override
  String get plSleepTimer => 'Temporizador de apagado';

  @override
  String get plSlideToUnlock => 'Deslice a la derecha para desbloquear';

  @override
  String get plSlower => 'Más lento';

  @override
  String get plSnapshot => 'Captura';

  @override
  String get plSnapshotFailed => 'No se pudo guardar la captura';

  @override
  String plSnapshotSaved(String path) {
    return 'Captura guardada: $path';
  }

  @override
  String get plSnapshotSavedToPhotos => 'Captura guardada en tus fotos';

  @override
  String get plSnapshotPhotosDenied =>
      'OpenPlayX no tiene permiso para añadir fotos. Permítelo en los ajustes del sistema e inténtalo de nuevo.';

  @override
  String get plSpeedShort => 'Velocidad';

  @override
  String get plStatistics => 'Estadísticas';

  @override
  String get plStatsAudio => 'Audio reproducido / perdido';

  @override
  String get plStatsDemux => 'Tasa de bits del demultiplexor';

  @override
  String get plStatsDecoding => 'Decodificación de vídeo';

  @override
  String get plDecodingHardware => 'Hardware';

  @override
  String get plDecodingSoftware => 'Software';

  @override
  String get plDecodingUnknown => 'Desconocido';

  @override
  String get plStatsFrames => 'Fotogramas mostrados / perdidos';

  @override
  String get plStatsInput => 'Tasa de bits de entrada';

  @override
  String get plStatsOverlay => 'Panel de estadísticas';

  @override
  String get plStatsRead => 'Velocidad de lectura';

  @override
  String get plStop => 'Detener';

  @override
  String get plSubtitleDelay => 'Retardo de los subtítulos';

  @override
  String get plSync => 'Sincronizar';

  @override
  String get plTimeTooltip =>
      'Clic: total/restante · Doble clic: ir a un momento';

  @override
  String get plToggleControls => 'Mostrar/ocultar controles';

  @override
  String get plToggleSubtitles => 'Activar/desactivar subtítulos';

  @override
  String get plTrackAudio => 'Audio';

  @override
  String get plTracks => 'Audio y subtítulos';

  @override
  String get plTracksShort => 'Pistas';

  @override
  String get plTrackSubtitle => 'Subtítulo';

  @override
  String get plTrackVideo => 'Vídeo';

  @override
  String get plUnsupported => 'No disponible en este reproductor';

  @override
  String get plZoom => 'Zoom';

  @override
  String get plZoomOriginal => 'Original';

  @override
  String get plMenuPlaybackControl => 'Controles de reproducción';

  @override
  String plBoostingShort(String speed) {
    return 'Avance rápido $speed';
  }

  @override
  String get plSeekWaiting => 'Buscando…';

  @override
  String get plSeekBuffering => 'Cargando…';

  @override
  String get plSeekFailed => 'No se pudo saltar';

  @override
  String get plSeekTimedOut => 'Se agotó el tiempo del salto';

  @override
  String get plTooSlow =>
      'Este vídeo exige demasiado para reproducirse con fluidez en este dispositivo. Pruebe una versión con menor tasa de bits o un dispositivo más potente.';

  @override
  String plTooSlowSwitch(String quality) {
    return 'Cambiar a $quality';
  }

  @override
  String get plTooSlowSwitchLighter => 'Cambiar a una tasa de bits menor';

  @override
  String get plLayerNotice =>
      'Este vídeo incluye una capa de mejora Dolby Vision (FEL). Este dispositivo no la combina y reproduce la imagen base.';

  @override
  String get plLayerNoticeNever => 'No volver a avisar';

  @override
  String get plLayerNoticeOff =>
      'Aviso desactivado. Puede volver a activarlo en Ajustes > Reproductor.';

  @override
  String get plStatsLayer => 'Capa de mejora Dolby Vision';

  @override
  String get plStatsLayerCombined => 'Combinada';

  @override
  String get plStatsLayerMissing => 'Sin combinar';

  @override
  String get plPrefLayerNotice => 'Aviso de la capa de mejora Dolby Vision';

  @override
  String get plPrefLayerNoticeHint =>
      'Avisa una vez por vídeo cuando la capa de mejora (FEL) no se combina.';

  @override
  String get plTooSlowDismiss => 'Entendido';

  @override
  String get plTooSlowFailed => 'No se pudo cambiar de versión';

  @override
  String plSeekDone(String time) {
    return 'Posición: $time';
  }

  @override
  String get plPreciseSeek => 'Búsqueda precisa';

  @override
  String get plSeekReleaseToCancel => 'Suelte para cancelar';

  @override
  String get plSeekOrigin => 'Posición original';

  @override
  String get plAtStart => 'Ya está al principio';

  @override
  String get plAtEnd => 'Ya está al final';

  @override
  String get plSwipeUpToLock => 'Deslice hacia arriba para bloquear';

  @override
  String plSpeedLocked(String speed) {
    return 'Velocidad bloqueada en $speed';
  }

  @override
  String get plExternalSubtitleShort => '+ Externos';

  @override
  String get listSeparator => ', ';

  @override
  String get remoteAccess => 'Acceso remoto';

  @override
  String get remoteHomeAndRoutes => 'Hogar y rutas de conexión';

  @override
  String get remoteImportTitle => 'Importar configuración remota';

  @override
  String get remoteImportFooter =>
      'Pegue la configuración de la aplicación exportada por Relay. Se aplica inmediatamente después de importarla.';

  @override
  String get remoteImportPlaceholder =>
      'JSON de configuración de la aplicación';

  @override
  String get remoteImport => 'Importar';

  @override
  String get remoteImporting => 'Importando…';

  @override
  String get remoteImported => 'Importado y aplicado.';

  @override
  String get remoteClearConfirmTitle => '¿Borrar la configuración remota?';

  @override
  String get remoteClearConfirmMessage =>
      'Se eliminarán de este dispositivo la configuración y las credenciales remotas. Vuelva a importarlas para restaurar el acceso remoto.';

  @override
  String get remoteClear => 'Borrar';

  @override
  String get remoteClearing => 'Borrando…';

  @override
  String get remoteCleared => 'Configuración remota borrada.';

  @override
  String get remoteNotImported => 'Sin importar';

  @override
  String get remoteNotImportedHint =>
      'Toque «Importar» para añadir una configuración remota.';

  @override
  String get remoteServerName => 'Nombre del servidor';

  @override
  String get remoteCredentials => 'Credenciales';

  @override
  String get remoteCredentialsSecure =>
      'Guardadas en el almacenamiento seguro del sistema';

  @override
  String get remoteProxyUnused => 'Ninguna fuente lo usa';

  @override
  String remoteProxyUsedBy(String sources) {
    return 'Fuentes: $sources';
  }

  @override
  String remoteProxyPort(int port) {
    return 'Puerto $port';
  }

  @override
  String get remoteConnectionDetails => 'Detalles de la conexión';

  @override
  String get remoteRelayServer => 'Servidor Relay';

  @override
  String get remoteRelayFooter =>
      'Toda la aplicación comparte esta conexión. Las credenciales se guardan en el almacenamiento seguro del sistema.';

  @override
  String get remoteAvailableServices => 'Servicios disponibles';

  @override
  String get remoteAvailableServicesFooter =>
      'El espacio actual proporciona los servicios. Elija uno en Editar fuente multimedia → Acceso remoto al hogar.';

  @override
  String get remoteNeedsAttention => 'Necesita atención';

  @override
  String get remoteSourceProxyMissing =>
      'Este servicio no está disponible de forma remota en este espacio.';

  @override
  String get statusConfigured => 'Configurado';

  @override
  String get statusNotConfigured => 'Sin configurar';

  @override
  String get statusAvailable => 'Disponible';

  @override
  String get statusUnavailable => 'No disponible';

  @override
  String get plgGroupModel => 'Modelos';

  @override
  String get plgGroupExternal => 'Funciones externas';

  @override
  String get plgGroupBuiltIn => 'Funciones integradas';

  @override
  String get plgGroupModelDescription =>
      'Configure el modelo que usa el agente';

  @override
  String get plgGroupExternalDescription =>
      'Servicios propios o en la nube que usted añade';

  @override
  String get plgGroupBuiltInDescription =>
      'Incluidas en la aplicación, todas activas de forma predeterminada';

  @override
  String plgCount(int count) {
    return '$count';
  }

  @override
  String extToolCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count herramientas',
      one: '1 herramienta',
    );
    return '$_temp0';
  }

  @override
  String plgInstanceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conexiones',
      one: '1 conexión',
    );
    return '$_temp0';
  }

  @override
  String get plgExternalHint =>
      'Introduzca una dirección y un token para detectar y configurar automáticamente un servicio';

  @override
  String get plgExternalEmpty => 'Todavía no hay servicios externos';

  @override
  String get extConfigureTitle => 'Configurar función externa';

  @override
  String plgBuiltInHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count funciones integradas',
      one: '1 función integrada',
    );
    return '$_temp0. «Integrada» significa que esta aplicación ofrece la función; en las fuentes remotas todavía hay que verificar la conexión.';
  }

  @override
  String plgShowUnconfigured(int count) {
    return 'Mostrar $count sin configurar';
  }

  @override
  String get plgHideUnconfigured => 'Ocultar sin configurar';

  @override
  String get plgNoneConfigured => 'Todavía no hay nada configurado';

  @override
  String plgGroupEmpty(String group) {
    return 'Todavía no hay $group';
  }

  @override
  String get plgNoAssistant => 'Esta compilación no incluye el asistente de IA';

  @override
  String get plgSelectForDetail =>
      'Seleccione un elemento para ver los detalles';

  @override
  String get plgDeviceUnsupported => 'No compatible con este dispositivo';

  @override
  String get plgTemporarilyUnavailable => 'No disponible temporalmente';

  @override
  String get plgDisabled => 'Complemento desactivado';

  @override
  String plgDisableConfirmTitle(String name) {
    return '¿Desactivar «$name»?';
  }

  @override
  String get plgImpactIntro =>
      'Las nuevas llamadas se bloquean de inmediato. Se conservan los ajustes de la instancia, los subtítulos generados y el historial.';

  @override
  String plgImpactPlaying(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count sesiones en reproducción continúan hasta terminar y luego liberan sus conexiones.',
      one: '1 sesión en reproducción continúa hasta terminar y luego libera su conexión.',
    );
    return '$_temp0';
  }

  @override
  String plgImpactRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count solicitudes en curso se liberan cuando terminan.',
      one: '1 solicitud en curso se libera cuando termina.',
    );
    return '$_temp0';
  }

  @override
  String plgImpactInstances(String instances) {
    return 'Instancias afectadas: $instances.';
  }

  @override
  String get actionFailedRetry => 'Algo ha ido mal. Inténtelo de nuevo.';

  @override
  String get plgUnavailableReason => 'Por qué no está disponible';

  @override
  String get plgSwitch => 'Interruptor del complemento';

  @override
  String get plgSwitchOn => 'Acepta nuevas llamadas';

  @override
  String get plgSwitchOff =>
      'Las nuevas llamadas están bloqueadas; se conservan los ajustes de la instancia';

  @override
  String get plgLocation => 'Dónde se ejecuta';

  @override
  String get plgLocationDevice => 'Se ejecuta en este dispositivo';

  @override
  String get plgLocationNetwork =>
      'La aplicación se conecta desde este dispositivo al almacenamiento que haya configurado';

  @override
  String get plgLocationSelfHosted =>
      'La aplicación ejecuta el adaptador en este dispositivo; el trabajo se realiza en el servidor que haya configurado';

  @override
  String get plgLocationCloudApi =>
      'La aplicación llama a una API en la nube desde este dispositivo';

  @override
  String get plgDependencies => 'Dependencias';

  @override
  String plgDependency(String name, String status) {
    return '$name ($status)';
  }

  @override
  String get plgCapabilities => 'Funciones';

  @override
  String get plgCapabilitiesFooter =>
      'Solo se muestran los métodos que este complemento implementa realmente.';

  @override
  String plgInstancesTitle(int count) {
    return 'Conexiones ($count)';
  }

  @override
  String plgInstanceBusy(int playing, int running) {
    return 'En uso: $playing en reproducción · $running solicitudes';
  }

  @override
  String get plgNoInstances => 'Sin conexiones';

  @override
  String get plgOpenSettings => 'Abrir ajustes';

  @override
  String get plgManageSources => 'Gestionar conexiones';

  @override
  String get plgRuntime => 'Estado y diagnóstico';

  @override
  String plgRevisions(String saved, String applied) {
    return 'Revisión guardada $saved · En vigor $applied';
  }

  @override
  String get plgNotApplied => 'todavía no';

  @override
  String get plgPendingApply =>
      'Nuevos ajustes pendientes; la revisión anterior sigue atendiendo las llamadas en curso';

  @override
  String plgActivity(int playing, int running) {
    return 'Reproducciones activas $playing · Solicitudes en curso $running';
  }

  @override
  String plgLastError(String code) {
    return 'Último error: $code';
  }

  @override
  String get plgRefreshStatus => 'Actualizar estado';

  @override
  String get plgCopyDiagnostics => 'Copiar diagnóstico anonimizado';

  @override
  String get plgCopyDiagnosticsHint =>
      'Sin direcciones, cuentas, rutas ni claves';

  @override
  String get plgDiagnosticsCopied => 'Diagnóstico copiado';

  @override
  String get extConnectionOk => 'Conexión correcta';

  @override
  String extRemoveConfirmTitle(String name) {
    return '¿Quitar «$name»?';
  }

  @override
  String get extRemoveConfirmMessage =>
      'Se eliminarán la dirección y el token de la aplicación. Los datos del servidor no cambian.';

  @override
  String get extNeedsRecheck => 'Actualice las herramientas para usar esta';

  @override
  String extToolAiUnavailable(String problem) {
    return 'No disponible para la IA: $problem';
  }

  @override
  String get extToolNeedsConfirm => 'Pide su confirmación antes';

  @override
  String get extAiServiceUnavailable =>
      'El servicio no está disponible, por lo que la IA no puede llamarlo ahora';

  @override
  String get extAiNeedsRecheck =>
      'Seleccione «Actualizar herramientas» para cargar sus detalles.';

  @override
  String extAiSummary(int usable, int total) {
    return 'La IA puede usar $usable de $total herramientas. Usted confirmará antes cualquier cambio.';
  }

  @override
  String get extRemoved => 'Esta función externa se ha eliminado';

  @override
  String extVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get extAiCalls => 'Llamadas de la IA';

  @override
  String extToolsTitle(int count) {
    return 'Herramientas ($count)';
  }

  @override
  String get extNoTools => 'Sin herramientas';

  @override
  String get extRecheck => 'Actualizar herramientas';

  @override
  String get extCheckAccess => 'Comprobar acceso al servicio';

  @override
  String get extConnecting => 'Conectando y detectando…';

  @override
  String extAdded(String name) {
    return '«$name» añadido';
  }

  @override
  String get extConfigureFooter =>
      'Introduzca la dirección y el token del servicio. La aplicación usa MCP para encontrar las herramientas del servicio.';

  @override
  String get extOfficialProviders => 'Proveedores oficiales';

  @override
  String get extOfficialTvmaze =>
      'Busque series de TV y próximos episodios. Las consultas se envían directamente a TVmaze.';

  @override
  String get extOfficialAnilist =>
      'Busque información pública de anime. Las consultas se envían directamente a AniList.';

  @override
  String get extOfficialTavily =>
      'Busque en la web con su propia clave y cuota de Tavily.';

  @override
  String get extOfficialEnable => 'Activar';

  @override
  String get extOfficialConnectTavily => 'Conectar Tavily';

  @override
  String get extOfficialGetKey => 'Obtener una clave de API';

  @override
  String get extOfficialKey => 'Clave de API de Tavily';

  @override
  String get extOfficialKeyNotice =>
      'OpenPlayX conserva la clave de API solo durante la sesión actual de la aplicación. Vuelva a introducirla después de salir de la aplicación. La verificación ejecuta una búsqueda en Tavily y puede consumir créditos de su cuenta.';

  @override
  String get tavilyGetKeyStep => '1. Obtener una clave de API de Tavily';

  @override
  String get tavilyGetKeyStepHint =>
      'Inicie sesión en el panel de control de Tavily y copie su clave de API.';

  @override
  String get tavilyConnectStep => '2. Pegar la clave y conectar';

  @override
  String get tavilyConnectStepHint =>
      'Pegue la clave en el campo de arriba y luego seleccione Verificar y conectar.';

  @override
  String get extOfficialVerify => 'Verificar y conectar';

  @override
  String get extOfficialQuota =>
      'El servicio ha alcanzado su límite de solicitudes o su cuota. Inténtelo de nuevo más tarde.';

  @override
  String get extOfficialUpdateKey => 'Actualizar clave de API';

  @override
  String get extOfficialEnableTvmaze => 'Activar TVmaze';

  @override
  String get extOfficialEnableAnilist => 'Activar AniList';

  @override
  String get extOfficialSearchTvmaze => 'Buscar en TVmaze';

  @override
  String get extOfficialSearchAnilist => 'Buscar en AniList';

  @override
  String get extOfficialSearchTavily => 'Buscar en Tavily';

  @override
  String get extPresets => 'Incluido con OpenPlayX';

  @override
  String get extPresetHint =>
      'Toque para añadir. No se necesita dirección ni token.';

  @override
  String get extServiceAddress => 'Dirección del servicio';

  @override
  String get extAccessToken => 'Token de acceso';

  @override
  String get extNameOptional => 'Nombre (opcional)';

  @override
  String get extDetected => 'Detectado';

  @override
  String get extTools => 'Herramientas';

  @override
  String get extConnect => 'Conectar y detectar';

  @override
  String get scanStatusPending => 'Sin escanear';

  @override
  String get scanStatusScanning => 'Escaneando';

  @override
  String get scanStatusDone => 'Escaneo completado';

  @override
  String get scanStatusFailed => 'El escaneo falló';

  @override
  String get scanStatusInterrupted => 'Escaneo interrumpido';

  @override
  String get scanRescanHint => 'Vuelva a escanear';

  @override
  String get libraryDbTooNew =>
      'La biblioteca se creó con una versión más reciente. Actualice la aplicación.';

  @override
  String get errConfigUnknownFields =>
      'La configuración contiene campos desconocidos; se debe conservar el original.';

  @override
  String get errRemoteKinds =>
      'El acceso remoto es compatible con Jellyfin, Emby, Plex, SMB, WebDAV y SFTP.';

  @override
  String get errRemoteProtocolMismatch =>
      'El protocolo del servicio remoto no coincide; SMB solo admite actualmente el modo solo remoto.';

  @override
  String get errConfigVersionNoOverwrite =>
      'Versión de configuración incompatible; no se puede sobrescribir.';

  @override
  String get errAddressRequired => 'Introduzca una dirección.';

  @override
  String get errTimeoutConcurrency =>
      'El tiempo de espera debe ser de 1 a 120 segundos y la concurrencia, de 1 a 8.';

  @override
  String get errScopeCount =>
      'Defina al menos un ámbito de acceso; el máximo es de 100 ámbitos y 100 exclusiones.';

  @override
  String get errScopeRelative =>
      'Los ámbitos y las exclusiones deben ser rutas relativas dentro de la raíz; no se permiten .. ni rutas absolutas.';

  @override
  String get errBrowseModeUnsupported =>
      'Este complemento no admite ese modo de exploración.';

  @override
  String get errNoSearchIndex =>
      'Este complemento todavía no ofrece búsqueda ni indexación en segundo plano.';

  @override
  String get errLibraryNoDirPolicy =>
      'Las fuentes de la biblioteca aún no admiten políticas de carpetas.';

  @override
  String get errChooseLocalFolder => 'Elija una carpeta local.';

  @override
  String get errAddressRelativeSegments =>
      'La dirección no puede contener segmentos de ruta relativos.';

  @override
  String get errInvalidServerAddress =>
      'Introduzca una dirección de servidor válida; coloque las credenciales en sus propios campos.';

  @override
  String get errSmbAddressFormat =>
      'SMB usa el puerto estándar 445: smb://host/recurso/carpeta-opcional.';

  @override
  String errUserIdRequired(String kind) {
    return 'Introduzca el ID de usuario de $kind.';
  }

  @override
  String get errSftpUsernameRequired =>
      'Introduzca el nombre de usuario de SFTP.';

  @override
  String get errServerAddressRequired =>
      'Introduzca la dirección del servidor.';

  @override
  String get errInvalidHost =>
      'Introduzca una IP, un nombre de host o una dirección de servidor válidos.';

  @override
  String get errPortRange => 'El puerto debe estar entre 1 y 65535.';

  @override
  String get errSmbPort =>
      'Solo se admite el puerto SMB estándar 445. Use una dirección sin puerto personalizado, p. ej., 192.168.1.10 o smb://192.168.1.10/Movies.';

  @override
  String get errPathDots => 'La ruta no puede contener «.» ni «..».';

  @override
  String get errSignInFailed =>
      'No se pudo iniciar sesión. Compruebe la cuenta y la contraseña, o vuelva a autorizar.';

  @override
  String get errAddressRedirected =>
      'La dirección redirige a otra. Introduzca el punto de entrada real del servidor.';

  @override
  String get errCannotConnectService =>
      'No se puede conectar al servicio. Compruebe la dirección y la red.';

  @override
  String get errConnectTimeout =>
      'Se agotó el tiempo de conexión. Inténtelo de nuevo.';

  @override
  String errKindUsernameRequired(String kind) {
    return 'Introduzca el nombre de usuario de $kind.';
  }

  @override
  String get errNoValidSignIn =>
      'El servidor no devolvió un resultado válido de inicio de sesión.';

  @override
  String get errPlexSessionExpired =>
      'La sesión ha caducado. Vuelva a iniciar sesión en Plex.';

  @override
  String get errPlexServerUnreachable =>
      'No se puede conectar a este servidor Plex. Asegúrese de que esté en línea.';

  @override
  String errDlnaHttp(int status) {
    return 'La solicitud al dispositivo DLNA falló (HTTP $status).';
  }

  @override
  String get errDlnaForeignHost =>
      'El dispositivo DLNA devolvió una dirección de otro host.';

  @override
  String get errDlnaNotMediaServer =>
      'Este dispositivo no es un servidor multimedia (no tiene servicio de directorio de contenido).';

  @override
  String get errChooseFolder => 'Elija una carpeta.';

  @override
  String get untitled => 'Sin título';

  @override
  String get errChooseVideoOrAudio => 'Elija un elemento de vídeo o audio.';

  @override
  String get errNoPlayableAddress =>
      'Este elemento no tiene ninguna dirección reproducible.';

  @override
  String get plexPartMedia => 'Contenido multimedia';

  @override
  String get errPathOutsideRoot => 'La ruta está fuera de la raíz configurada.';

  @override
  String get errOutsideScope =>
      'Esta carpeta se encuentra fuera del área a la que esta conexión puede acceder.';

  @override
  String get errAttachmentTooLarge => 'El archivo adjunto es demasiado grande';

  @override
  String errServiceAccessDenied(String service, int status) {
    return '$service denegó el acceso (HTTP $status). Compruebe el nombre de usuario y la contraseña.';
  }

  @override
  String get errFileNotFound => 'El archivo o la carpeta no existe.';

  @override
  String errServiceRequestFailed(String service, int status) {
    return 'La solicitud a $service falló (HTTP $status).';
  }

  @override
  String get errFtpRefused => 'El servidor FTP rechazó la conexión.';

  @override
  String get errFtpLogin =>
      'No se pudo iniciar sesión en FTP. Compruebe el nombre de usuario y la contraseña.';

  @override
  String get errFtpNoBinary =>
      'El servidor FTP no admite transferencias binarias.';

  @override
  String get errPathChars => 'La ruta contiene caracteres no admitidos.';

  @override
  String get errFtpNoPassive => 'El servidor FTP no admite el modo pasivo.';

  @override
  String get errFolderNotFoundOrDenied =>
      'La carpeta no existe o no tiene acceso a ella.';

  @override
  String get errFtpList => 'FTP no pudo listar la carpeta.';

  @override
  String get errFtpNoResume =>
      'El servidor FTP no admite reanudar transferencias, por lo que no se puede saltar a otra posición.';

  @override
  String get errFtpRead => 'No se puede leer este archivo FTP.';

  @override
  String get errFtpNoSize =>
      'El servidor FTP no indicó el tamaño del archivo, por lo que no se puede reproducir.';

  @override
  String get errSftpLogin =>
      'No se pudo iniciar sesión en SFTP. Compruebe el nombre de usuario y la contraseña.';

  @override
  String get errSftpDisabled => 'SFTP no está habilitado en el servidor.';

  @override
  String get errPathDenied => 'No tiene permiso para acceder a esta ruta.';

  @override
  String get errSftpRequest => 'La solicitud SFTP falló.';

  @override
  String get errSftpConnect => 'La conexión SFTP falló.';

  @override
  String get errSftpPlay => 'No se puede reproducir este archivo SFTP.';

  @override
  String get errChooseFile => 'Elija un archivo.';

  @override
  String get errConnectionClosed => 'La conexión está cerrada.';

  @override
  String get errUnsafeResourceUrl =>
      'El servicio multimedia devolvió una dirección de recurso no segura.';

  @override
  String errMediaServerHttp(int status) {
    return 'La solicitud al servicio multimedia falló (HTTP $status). Compruebe la dirección y las credenciales.';
  }

  @override
  String get errServerArtworkUnavailable =>
      'Las imágenes del servidor no están disponibles';

  @override
  String get errImageTooLarge => 'Imagen demasiado grande';

  @override
  String get errNoPlayableVersion =>
      'Este contenido no tiene ninguna versión reproducible.';

  @override
  String get errReselectVersion =>
      'Vuelva a la biblioteca y elija de nuevo una versión.';

  @override
  String get errServerIdentityMismatch =>
      'La identidad del elemento del servidor no coincide';

  @override
  String plexPartLabel(int index, String container) {
    return 'Archivo $index · $container';
  }

  @override
  String get errNoPlayableFile =>
      'Este contenido no tiene ningún archivo reproducible.';

  @override
  String get errMultiPartUnsupported =>
      'Este contenido tiene varias versiones o partes, que todavía no se pueden reproducir directamente.';

  @override
  String get errMetadataNotThisServer =>
      'La consulta de metadatos no pertenece a esta instancia del servidor';

  @override
  String get errArtworkNotThisServer =>
      'La imagen no pertenece a esta instancia del servidor';

  @override
  String get srcFieldFolder => 'Carpeta';

  @override
  String get srcFieldWorkgroup => 'Grupo de trabajo (opcional)';

  @override
  String get srcFieldRegion => 'Región (opcional)';

  @override
  String srcFieldRequired(String field) {
    return 'Rellene el campo $field.';
  }

  @override
  String get errResourceNotThisSource =>
      'El recurso no pertenece a esta fuente multimedia.';

  @override
  String get errOutsideAuthorizedFolder =>
      'El archivo se encuentra fuera de la carpeta autorizada.';

  @override
  String get errOutsideSmbShare =>
      'La ruta está fuera del recurso compartido SMB configurado.';

  @override
  String get errSmbListShares =>
      'No se puede leer la lista de recursos compartidos. Introduzca la ruta de la carpeta compartida en «Avanzado» e inténtelo de nuevo.';

  @override
  String get errSmbPlay => 'No se puede reproducir este archivo SMB.';

  @override
  String get errAttachmentNotFound => 'Archivo adjunto no encontrado';

  @override
  String get errInvalidFileName => 'Nombre de archivo no válido.';

  @override
  String get errUnknownWriteShare =>
      'No se puede determinar en qué recurso compartido escribir.';

  @override
  String get errOpenPlayXFolderBlocked =>
      'Ya existe un archivo con el mismo nombre en el recurso compartido, por lo que no se puede crear la carpeta OpenPlayX.';

  @override
  String get errTooManySameName =>
      'Hay demasiados archivos con el mismo nombre. Organice primero la carpeta OpenPlayX.';

  @override
  String get errTempNameConflict =>
      'Conflicto de nombre del archivo temporal. Inténtelo de nuevo.';

  @override
  String get errUploadIncomplete =>
      'La subida quedó incompleta; se descartó el archivo temporal.';

  @override
  String get errSmbWrite =>
      'No se pudo escribir en SMB. Asegúrese de que la cuenta tenga permiso de escritura en este recurso compartido.';

  @override
  String get errAttachmentTypeOrLimit =>
      'Tipo de archivo adjunto o límite de lectura no admitido';

  @override
  String get errSourceMissing =>
      'La fuente multimedia no existe o su configuración es incompatible.';

  @override
  String get errSourceKindChange =>
      'El tipo de fuente no se puede cambiar al editar.';

  @override
  String get errTokenRequired => 'Introduzca el token de acceso.';

  @override
  String get srcStatusDisabled => 'Desactivado';

  @override
  String get srcStatusReady => 'Listo';

  @override
  String get srcStatusFailed => 'La conexión falló';

  @override
  String get srcStatusInitialized => 'Listo para probar la conexión';

  @override
  String get srcStatusSaved => 'Guardado · Sin verificar';

  @override
  String get errArtworkCacheLimit => 'Límite de caché de imágenes no admitido.';

  @override
  String get errExtensions =>
      'Las extensiones de archivo solo pueden contener letras, dígitos, - y +; el máximo es de 256.';

  @override
  String get errSourceDisabled =>
      'La fuente multimedia está desactivada; su configuración se conserva.';

  @override
  String get errPluginDisabled =>
      'Este complemento está desactivado; los ajustes de la instancia se conservan.';

  @override
  String get errTokenExpired =>
      'El token ha caducado. Actualice las credenciales.';

  @override
  String get errReselectLocalFolder =>
      'Vuelva a elegir la carpeta local para restaurar el acceso.';

  @override
  String get errCredentialsUnavailable =>
      'Las credenciales no están disponibles. Vuelva a iniciar sesión o actualícelas.';

  @override
  String get errInstanceChanged =>
      'Los ajustes de la instancia han cambiado. Inténtelo de nuevo.';

  @override
  String get errRequestTimedOut =>
      'Se agotó el tiempo de espera de la solicitud.';

  @override
  String get errSourceUnreachable =>
      'No se puede acceder a la fuente multimedia. Compruebe la dirección, los permisos y las credenciales.';

  @override
  String get errSourceBusy =>
      'La fuente multimedia está ocupada o recibe demasiadas solicitudes. Inténtelo de nuevo en unos instantes.';

  @override
  String get errCloudQuota =>
      'Se ha agotado la cuota de descarga o acceso del almacenamiento en la nube. Inténtelo de nuevo en unas horas o mañana.';

  @override
  String get errInvalidPaging => 'Parámetros de paginación no válidos.';

  @override
  String get errInvalidSearchPaging => 'Búsqueda o paginación no válida';

  @override
  String get errSearchUnsupported => 'Esta fuente no admite búsquedas';

  @override
  String get errMetadataUnsupported =>
      'Esta fuente no admite la búsqueda de metadatos';

  @override
  String get errAttachmentsUnsupported =>
      'Esta fuente no admite la lectura de archivos adjuntos';

  @override
  String get errWriteUnsupported => 'Esta fuente no admite la escritura.';

  @override
  String get errWriteTimeout =>
      'Se agotó el tiempo de escritura. Pueden quedar en el servidor archivos temporales que empiezan por .openplayx-.';

  @override
  String get errSourceProxyMissing =>
      'Este servicio remoto no está disponible en el espacio actual. Compruebe el servicio y actualice en Ajustes → Acceso remoto.';

  @override
  String get errReloadBeforeTest =>
      'Vuelva a cargar la configuración antes de la prueba.';

  @override
  String get errTestTimeout => 'Se agotó el tiempo de la prueba de conexión.';

  @override
  String get errTestFailed =>
      'La prueba de conexión falló. Compruebe la dirección, los permisos y las credenciales.';

  @override
  String get errManualScanDisabled =>
      'El escaneo manual de archivos no está habilitado para esta fuente.';

  @override
  String get errScanLimit => 'El límite de escaneo debe ser de 1 a 5000.';

  @override
  String get errScanPageLimit =>
      'El escaneo alcanzó el límite de 1000 páginas de carpetas. Reduzca el ámbito de acceso.';

  @override
  String get errScanConfigChanged =>
      'Los ajustes de la fuente cambiaron durante el escaneo. Vuelva a escanear.';

  @override
  String get errTooManyQueued =>
      'Hay demasiadas solicitudes en cola para esta fuente. Inténtelo de nuevo más tarde.';

  @override
  String get credNotRequired => 'No se necesitan credenciales de cuenta';

  @override
  String get credMissing => 'Faltan las credenciales';

  @override
  String get credConfigured => 'Credenciales guardadas · Sin verificar';

  @override
  String get credExpiring => 'El token caduca en menos de 7 días';

  @override
  String get credExpired => 'Token caducado';

  @override
  String get credRejected =>
      'Error de autenticación · Actualice las credenciales';

  @override
  String get credVerified => 'Conexión verificada';

  @override
  String get errConfigDbTooNew =>
      'La base de datos de configuración local es de una versión más reciente. Actualice la aplicación.';

  @override
  String get errConfigVersionKept =>
      'Versión de configuración incompatible; se conservan los datos originales.';

  @override
  String get errInstanceMetaMismatch =>
      'La configuración de la instancia no coincide con sus metadatos.';

  @override
  String get errInstanceQuarantined =>
      'La configuración de la instancia es incompatible o está dañada; se ha aislado y se conservan los datos originales.';

  @override
  String get errInstanceNoOverwrite =>
      'No se puede sobrescribir una configuración de instancia con una versión incompatible.';

  @override
  String get errConfigChangedElsewhereEdit =>
      'La configuración se cambió en otra ventana. Vuelva a cargarla antes de editar.';

  @override
  String get errConfigChangedDelete =>
      'La configuración se ha actualizado. Vuelva a cargarla antes de eliminar.';

  @override
  String get errDefaultInstanceChanged =>
      'El ajuste de fuente predeterminada se ha actualizado. Vuelva a cargarlo.';

  @override
  String get errSettingsChangedElsewhere =>
      'Los ajustes se cambiaron en otra ventana. Vuelva a cargarlos.';

  @override
  String get pickerVideoAudio => 'Vídeo y audio';

  @override
  String get pickerAllFiles => 'Todos los archivos';

  @override
  String get errSeriesIdentityConflict =>
      'La identidad de la serie o la temporada entra en conflicto';

  @override
  String get errInfoChangedReload =>
      'La información cambió. Vuelva a cargarla e inténtelo de nuevo';

  @override
  String get errWorkIdConflict =>
      'Conflicto de ID de la obra; se necesita confirmación manual';

  @override
  String get errInvalidFieldValue => 'Valor de campo no válido';

  @override
  String get errPosterNotThisWork => 'El póster no pertenece a esta obra';

  @override
  String get errRemoteConfigVersion =>
      'La configuración de acceso remoto tiene una versión incompatible o campos desconocidos.';

  @override
  String get errRemoteOutboundCredential =>
      'Incluya tanto el ajuste «outbound» como sus credenciales.';

  @override
  String get errRemoteUuidPlacement =>
      'El UUID solo puede guardarse en la credencial.';

  @override
  String get errRemoteCredentialInvalid => 'Credencial remota no válida.';

  @override
  String get errRemoteProxiesInvalid =>
      'Los nombres de proxy deben ser únicos y no estar vacíos, y remotePort debe ser un puerto válido.';

  @override
  String get errRemotePolicyUnsupported =>
      'La política de conexión remota no es compatible.';

  @override
  String get errRemoteLanNeedsHttps =>
      'El acceso automático por LAN necesita un endpoint HTTPS y el SHA-256 del certificado vinculado.';

  @override
  String get errRemoteUnknownField => 'Campo de acceso remoto desconocido.';

  @override
  String get errRemoteChooseProxy =>
      'Elija el proxy que se usará para el acceso remoto.';

  @override
  String get errRemoteEndpoint =>
      'El acceso remoto necesita un endpoint de servicio HTTP(S) o SMB válido.';

  @override
  String get errRemoteProxyRef =>
      'Compruebe el nombre del proxy, remotePort y la referencia de credenciales.';

  @override
  String get errRemoteProxyHost =>
      'Host del proxy o longitud de la configuración no válidos.';

  @override
  String get errRemoteTlsName => 'Nombre del servidor TLS del proxy no válido.';

  @override
  String get errRemoteNeedsVless =>
      'La vinculación necesita una salida VLESS TLS/REALITY con la verificación de certificados activada.';

  @override
  String get errRemoteCaPrivateKey =>
      'La configuración de CA no puede contener una clave privada.';

  @override
  String get errRemoteRealityPublic =>
      'El cliente REALITY solo guarda parámetros públicos.';

  @override
  String get errRemoteAuthHeader =>
      'Los encabezados de autenticación del transporte no pueden escribirse en la configuración pública de la ruta.';

  @override
  String get errRemoteTlsField => 'Campo de configuración TLS no admitido.';

  @override
  String get errRemoteConfigTooLarge => 'La configuración es demasiado grande.';

  @override
  String get errRemoteInvalidJson =>
      'JSON no válido. Pegue la configuración completa exportada por Relay.';

  @override
  String get errRemoteAppConfigShape =>
      'La configuración de la aplicación debe ser un objeto JSON que contenga solo «outbound» (objeto) y «proxies» (matriz).';

  @override
  String get errRemoteProxyShape =>
      'Cada proxy debe tener solo «name» (cadena) y «remotePort» (puerto).';

  @override
  String get errRemoteProxiesEmpty =>
      '«proxies» no puede estar vacío y los nombres deben ser únicos.';

  @override
  String get errRemoteOutsideEndpoint =>
      'La solicitud está fuera del endpoint de servicio autorizado.';

  @override
  String get errRemoteRedirectElsewhere =>
      'Este archivo no se puede reproducir de forma remota: el servidor lo redirige a otro sitio web. Reprodúcelo en tu red doméstica.';

  @override
  String get errRemoteCertMismatch =>
      'El certificado del servicio no coincide con la identidad vinculada.';

  @override
  String get errRemoteOutsidePaired =>
      'La conexión está fuera del servicio vinculado.';

  @override
  String get errRemoteLanUnreachable =>
      'No se puede acceder al servicio LAN o falló la verificación de su identidad.';

  @override
  String get errRemoteCellularBlocked =>
      'El acceso remoto con datos móviles está desactivado o no se puede determinar la red actual.';

  @override
  String get errRemoteCellularUnknown =>
      'No se pudo determinar el estado de los datos móviles, por lo que se bloqueó la conexión remota.';

  @override
  String get errRemoteNoCore =>
      'Esta compilación no incluye el núcleo de conexión remota. Instale una compilación que incluya sing-box.';

  @override
  String get errRemoteNativeConfigTooLarge =>
      'La configuración de la conexión remota es demasiado grande.';

  @override
  String get errRemoteCoreStart =>
      'No se pudo iniciar el núcleo remoto. Compruebe la configuración de la ruta.';

  @override
  String get rtDisabled => 'Desactivado';

  @override
  String get rtUnchecked => 'Sin comprobar';

  @override
  String get rtStarting => 'Iniciando';

  @override
  String get rtBlocked => 'Necesita atención';

  @override
  String get rtError => 'Error';

  @override
  String get rtDraining => 'Finalizando';

  @override
  String get healthLastOk => 'Última conexión correcta';

  @override
  String get healthLocal => 'Este dispositivo';

  @override
  String get plgDraining =>
      'Nuevas llamadas bloqueadas; esperando a que terminen la reproducción o las tareas';

  @override
  String plgDependencyBlocked(String name) {
    return 'La dependencia «$name» está desactivada o no está disponible';
  }

  @override
  String get plgNoInstanceAdded => 'Todavía no se ha añadido ninguna conexión';

  @override
  String get plgAllInstancesDisabled =>
      'Todas las conexiones están desactivadas';

  @override
  String get plgInstanceFailing => 'Una conexión ha fallado';

  @override
  String get plgSomeInstancesBlocked => 'Algunas conexiones requieren atención';

  @override
  String get plgNfoInstance => 'Reglas de archivos contiguos';

  @override
  String get plgNoTmdb => 'Esta compilación no incluye los ajustes de TMDB';

  @override
  String get plgTmdbInstance => 'Ajustes de TMDB';

  @override
  String get plgTmdbNoToken => 'No hay token de acceso configurado';

  @override
  String get plgNoFfmpeg =>
      'Esta plataforma o compilación no incluye el procesamiento multimedia de FFmpeg';

  @override
  String get plgFfmpegInstance => 'Procesamiento en el dispositivo';

  @override
  String get plgModelNotConfigured =>
      'No hay ningún modelo ni clave configurados';

  @override
  String get plgNoSources => 'Esta compilación no incluye fuentes multimedia';

  @override
  String get plgNoAsr => 'Esta compilación no incluye reconocimiento de voz';

  @override
  String plgModelDetail(String model) {
    return 'Modelo $model';
  }

  @override
  String get plgLocalAsrUnavailable =>
      'El motor de reconocimiento local no está disponible';

  @override
  String get errTmdbTokenRequired =>
      'Configure un token de acceso de lectura de TMDB';

  @override
  String get errQueryCancelled => 'La consulta fue cancelada';

  @override
  String get errTmdbResponseTooLarge =>
      'La respuesta de TMDB es demasiado grande';

  @override
  String get errTmdbAuth =>
      'La autenticación de TMDB falló. Actualice el token';

  @override
  String get errTmdbNotFound => 'El elemento no existe en TMDB';

  @override
  String get errTmdbRateLimited =>
      'Demasiadas solicitudes a TMDB. Inténtelo de nuevo más tarde.';

  @override
  String get errTmdbUnavailable => 'TMDB no está disponible temporalmente';

  @override
  String get errTmdbRequestFailed => 'La solicitud a TMDB falló';

  @override
  String get errTmdbInvalidResponse => 'Formato de respuesta de TMDB no válido';

  @override
  String get errTmdbUnreachable =>
      'No se puede conectar con TMDB. Compruebe la red';

  @override
  String get errTmdbNoAttachments =>
      'TMDB no lee los archivos adjuntos de la fuente';

  @override
  String get errTmdbInvalidIds =>
      'ID de TMDB o número de temporada/episodio no válido';

  @override
  String get errIdentifySeriesFirst =>
      'Identifique primero la serie y luego elija la temporada y el episodio';

  @override
  String get errTmdbRefRequired =>
      'Los detalles necesitan una referencia de TMDB';

  @override
  String get errTmdbInvalidIdentity =>
      'Identidad o título del elemento de TMDB no válido';

  @override
  String get errBangumiResponseTooLarge =>
      'La respuesta de Bangumi es demasiado grande';

  @override
  String get errBangumiAuth => 'Bangumi denegó el acceso';

  @override
  String get errBangumiNotFound => 'El elemento no existe en Bangumi';

  @override
  String get errBangumiRateLimited =>
      'Demasiadas solicitudes a Bangumi. Inténtelo de nuevo más tarde.';

  @override
  String get errBangumiUnavailable =>
      'Bangumi no está disponible temporalmente';

  @override
  String get errBangumiRequestFailed => 'La solicitud a Bangumi falló';

  @override
  String get errBangumiInvalidResponse =>
      'Formato de respuesta de Bangumi no válido';

  @override
  String get errBangumiUnreachable =>
      'No se puede conectar con Bangumi. Compruebe la red.';

  @override
  String get errBangumiNoAttachments =>
      'Bangumi no lee los archivos adjuntos de la fuente';

  @override
  String get errBangumiInvalidIds =>
      'ID de Bangumi o número de temporada/episodio no válido';

  @override
  String get errBangumiRefRequired =>
      'Los detalles necesitan una referencia de Bangumi';

  @override
  String get errBangumiInvalidIdentity =>
      'Identidad o título del elemento de Bangumi no válido';

  @override
  String get errNfoRefRequired =>
      'Los detalles de NFO necesitan una referencia a un archivo adjunto';

  @override
  String get errNfoParse => 'No se pudo interpretar el NFO';

  @override
  String get errNfoTooLarge => 'El NFO supera 1 MiB';

  @override
  String get errNfoDtd =>
      'No se permiten declaraciones DTD ni de entidades en el NFO';

  @override
  String get errNfoTooManyNodes => 'El NFO tiene demasiados nodos';

  @override
  String get errNfoTooDeep => 'El NFO tiene demasiados niveles de anidamiento';

  @override
  String get errNfoType => 'Tipo de elemento NFO no admitido';

  @override
  String get errNfoFieldTooLong => 'Un campo del NFO es demasiado largo';

  @override
  String get errInvalidMetadataQuery =>
      'Parámetros de consulta de metadatos no válidos';

  @override
  String get errMetadataQueryUnsupported =>
      'Esta instancia de metadatos no admite esa consulta';

  @override
  String get errMediaKindUnsupported =>
      'No se admiten metadatos para este tipo de contenido';

  @override
  String get errBackgroundIdentify =>
      'La identificación en segundo plano falló';

  @override
  String get errQueryStale => 'La consulta caducó o fue cancelada';

  @override
  String get errTmdbConfigChanged => 'Los ajustes de TMDB han cambiado';

  @override
  String get errRequeryCandidates => 'Vuelva a buscar candidatos';

  @override
  String get errChooseEpisodeFirst =>
      'Elija primero una temporada y un episodio concretos';

  @override
  String get errCandidateNotThisQuery =>
      'El candidato no pertenece a esta consulta';

  @override
  String get errDetailIdentityMismatch =>
      'La identidad de los detalles no coincide';

  @override
  String get errReloadCandidates => 'Vuelva a cargar los candidatos';

  @override
  String get errInvalidLocalCandidate => 'Candidato local no válido';

  @override
  String get errChooseSeriesFirst => 'Elija primero una serie';

  @override
  String get errConfirmMatchFirst => 'Confirme primero la coincidencia';

  @override
  String get errCatalogTooLarge =>
      'El catálogo es demasiado grande. Reduzca el ámbito de los metadatos';

  @override
  String get errCursorStuck => 'El cursor de paginación no avanzó';

  @override
  String get errEpisodeSeasonMissing => 'La temporada del episodio no existe';

  @override
  String get errSourceConfigChanged => 'La configuración de la fuente cambió';

  @override
  String get errInvalidYear => 'Año no válido';

  @override
  String get catSourceBrowse => 'Explorar carpetas';

  @override
  String get catSourceBrowseDesc =>
      'Muestra las carpetas y los archivos de esta fuente';

  @override
  String get catSourceResolve => 'Reproducir';

  @override
  String get catSourceResolveDesc =>
      'Pasa el elemento seleccionado al reproductor, vinculado estrictamente a su instancia';

  @override
  String get catSourceAttachments => 'Leer archivos adjuntos';

  @override
  String get catSourceAttachmentsDesc =>
      'Lee archivos pequeños como NFO y subtítulos externos (tamaño limitado)';

  @override
  String get catSearchMedia => 'Buscar contenido';

  @override
  String get catSearchMediaDesc => 'Busca películas y series en el servidor';

  @override
  String get catMetadataLookup => 'Metadatos';

  @override
  String get catMetadataLookupDesc =>
      'Lee los metadatos organizados por el servidor multimedia';

  @override
  String get catSourceWrite => 'Escribir archivos nuevos';

  @override
  String get catSourceWriteDesc =>
      'Guarda los clips creados en la aplicación y las descargas externas como archivos nuevos en una carpeta de la fuente; nunca sobrescribe archivos existentes y pide confirmación cada vez';

  @override
  String get catSummaryLocal => 'Carpetas de este dispositivo o montadas';

  @override
  String get catSummarySmb => 'Recursos compartidos de Windows y SMB del NAS';

  @override
  String get catSummaryWebdav =>
      'Unidades en la nube WebDAV o carpetas del NAS';

  @override
  String get catSummaryFtp => 'Carpetas de servidor FTP';

  @override
  String get catSummarySftp => 'Carpetas de servidor a través de SSH';

  @override
  String get catSummaryS3 =>
      'Buckets de almacenamiento de objetos compatibles con S3';

  @override
  String get catSummaryPlex => 'Servidor multimedia Plex';

  @override
  String get catSummaryJellyfin => 'Servidor multimedia Jellyfin';

  @override
  String get catSummaryEmby => 'Servidor multimedia Emby';

  @override
  String get catSummaryDlna => 'Servidores multimedia DLNA de la red local';

  @override
  String get catDataLocal => 'Solo lee las carpetas que usted autoriza.';

  @override
  String get catDataRemote =>
      'La aplicación se conecta desde este dispositivo al servidor que haya configurado; los nombres de archivos y carpetas aparecen en los chats con la IA (solo si se permite el uso de la IA).';

  @override
  String get catNfoName => 'Metadatos NFO';

  @override
  String get catNfoSummary =>
      'Lee los archivos .nfo guardados junto a los vídeos';

  @override
  String get catNfoToggle =>
      'Borre la información importada en «Información multimedia importada». La búsqueda automática no tiene un interruptor propio.';

  @override
  String get catNfoCap => 'Metadatos locales';

  @override
  String get catNfoCapDesc =>
      'Completa los datos de las películas con los archivos NFO de la misma carpeta';

  @override
  String get catTmdbSummary => 'Busca películas y series en The Movie Database';

  @override
  String get catTmdbToggle =>
      'Quite el token de acceso para dejar de usar TMDB. La búsqueda automática no tiene un interruptor propio.';

  @override
  String get catTmdbData =>
      'Las búsquedas envían a TMDB el título y el año detectados, nunca el contenido de los archivos.';

  @override
  String get catTmdbCap => 'Buscar metadatos';

  @override
  String get catTmdbCapDesc =>
      'Busca e identifica películas y series; la escritura la realiza la aplicación';

  @override
  String get catFfmpegName => 'Procesamiento multimedia con FFmpeg';

  @override
  String get catFfmpegSummary =>
      'Capturas, análisis, transcodificación y extracción de audio';

  @override
  String get catFfmpegData =>
      'Procesa el contenido en este dispositivo; los resultados se guardan en la carpeta de la aplicación.';

  @override
  String get catProbe => 'Analizar';

  @override
  String get catProbeDesc => 'Lee la duración, los códecs y las pistas';

  @override
  String get catTranscode => 'Transcodificar';

  @override
  String get catTranscodeDesc =>
      'Transcodifica a un archivo nuevo con un preajuste';

  @override
  String get dvHdr10LossWarning =>
      'Exportación solo en HDR10. Se eliminaron los metadatos de Dolby Vision y la capa de mejora; se pierde el detalle FEL.';

  @override
  String get catDetectSkips => 'Detectar intros y créditos finales';

  @override
  String get catDetectSkipsDesc =>
      'Compara localmente el audio de la temporada y corrige los intervalos que se omiten';

  @override
  String get skipIntro => 'Omitir intro';

  @override
  String get skipOutro => 'Omitir créditos finales';

  @override
  String get skipAdjust => 'Ajustar intervalo que se omite';

  @override
  String get skipStartHere => 'Fijar el inicio en la posición actual';

  @override
  String get skipEndHere => 'Fijar el final en la posición actual';

  @override
  String get skipDismiss => 'Ocultar durante esta reproducción';

  @override
  String get catExtractSubtitle => 'Extraer subtítulos';

  @override
  String get catExtractSubtitleDesc =>
      'Exporta pistas de subtítulos incrustadas, de texto o de mapa de bits';

  @override
  String get catExtractAudio => 'Extraer audio';

  @override
  String get catExtractAudioDesc =>
      'Exporta una pista de audio para reconocerla o guardarla';

  @override
  String get catSnapshot => 'Captura';

  @override
  String get catSnapshotDesc => 'Captura el fotograma de un momento dado';

  @override
  String get catAsrName => 'Reconocimiento de voz';

  @override
  String get catAsrSummary =>
      'Genera subtítulos y transcripciones de los vídeos en el idioma original';

  @override
  String get catAsrCapDesc =>
      'Genera subtítulos/transcripciones en el idioma original; sin traducción';

  @override
  String get catLlmName => 'Modelo de chat';

  @override
  String get catLlmSummary =>
      'Proporciona el modelo de lenguaje al asistente de IA';

  @override
  String get catLlmToggle =>
      'Configure o borre el modelo en «Chat con IA y entrada de voz»; nunca crea herramientas de razonamiento que se llamen a sí mismas.';

  @override
  String get catLlmData =>
      'El contenido del chat, los resúmenes de páginas y los resultados de las herramientas se envían al servicio de modelos configurado, lo que puede tener un coste.';

  @override
  String get catLlmCap => 'Razonamiento del chat';

  @override
  String get catLlmCapDesc =>
      'Genera respuestas y llamadas a herramientas para el asistente de IA';

  @override
  String get catCategorySource => 'Fuentes multimedia';

  @override
  String get catCategoryMetadata => 'Metadatos';

  @override
  String get catCategoryMediaProcessing => 'Procesamiento multimedia';

  @override
  String get catCategorySpeech => 'Reconocimiento de subtítulos';

  @override
  String get catLocationNetwork => 'Almacenamiento en red';

  @override
  String get catLocationSelfHosted => 'Servicio autoalojado';

  @override
  String get catLocationCloudApi => 'API en la nube';

  @override
  String get webSearchPresetName => 'Búsqueda web';

  @override
  String get webSearchCloudHint =>
      'Use la búsqueda web de OpenPlayX sin clave de API. Se aplican los límites de uso de la plataforma.';

  @override
  String get errAssistantConfig =>
      'Introduzca una URL base de API HTTPS válida (http solo para un servidor en este dispositivo, como http://localhost:11434/v1), un modelo y un límite de salida (128–16384)';

  @override
  String get errExtRootAddress =>
      'Introduzca la dirección raíz del servicio, p. ej., https://bt.example.com';

  @override
  String get errExtHttpsRequired =>
      'Las direcciones públicas deben usar HTTPS; HTTP solo se permite para direcciones LAN o locales';

  @override
  String get errExtTokenRequired => 'Introduzca el token de acceso';

  @override
  String get errExtTimeout => 'Se agotó el tiempo de conexión';

  @override
  String get errExtUnreachable => 'No se puede conectar a esta dirección';

  @override
  String get errExtConnectorKeyMissing =>
      'No hay token de acceso en este dispositivo. Introduzca uno aquí o permita que este Connector sincronice las contraseñas.';

  @override
  String get errExtTls => 'Falló la verificación del certificado TLS';

  @override
  String get errExtTooLarge => 'El servicio devolvió demasiados datos';

  @override
  String errExtRejected(String reason) {
    return 'El servicio rechazó la solicitud: $reason';
  }

  @override
  String errExtError(String code) {
    return 'El servicio devolvió un error ($code)';
  }

  @override
  String get errExtTokenInvalid => 'Token de acceso no válido';

  @override
  String get errExtNoMcp => 'Esta dirección no ofrece un endpoint MCP';

  @override
  String get errArtworkCancelled => 'Carga de imágenes cancelada';

  @override
  String get errArtworkQuota =>
      'No hay suficiente espacio en la caché de imágenes';

  @override
  String get errArtworkUnauthorized =>
      'La dirección de la imagen no está autorizada';

  @override
  String get errArtworkTypeSize => 'Tipo o tamaño de imagen no válido';

  @override
  String get errArtworkEmptyOrLarge =>
      'La imagen está vacía o es demasiado grande';

  @override
  String get errArtworkContentType => 'Tipo de contenido de imagen no admitido';

  @override
  String get errArtworkDecodeSize =>
      'La imagen decodificada es demasiado grande';

  @override
  String get errArtworkWait => 'Espere a que la imagen termine de cargarse';

  @override
  String get errLibraryClosing => 'La biblioteca se está cerrando';

  @override
  String get errNameRequired => 'Introduzca un nombre';

  @override
  String get errSeasonCycle =>
      'La fuente devolvió una relación circular entre temporadas y episodios';

  @override
  String get errInvalidPagingShort => 'Paginación no válida';

  @override
  String get errTitleRequired => 'Introduzca un título';

  @override
  String get errScanRunning => 'Ya hay un escaneo en curso.';

  @override
  String get errFileSourceMissing => 'La fuente de archivos no existe';

  @override
  String get errFileSourceDisabled => 'La fuente de archivos está desactivada';

  @override
  String get errSourceScanDisabled =>
      'El escaneo no está activado para esta fuente';

  @override
  String get errScanTooLarge =>
      'El ámbito de escaneo es demasiado grande. Redúzcalo';

  @override
  String get errScanBindingChanged =>
      'La conexión o la fuente de archivos cambió. Vuelva a escanear.';

  @override
  String get errSourceIdentityMismatch =>
      'La identidad de la fuente no coincide';

  @override
  String get errSourceCursorStuck =>
      'El cursor de paginación de la fuente no avanzó';

  @override
  String get errScanIncomplete =>
      'El escaneo no terminó. Compruebe la fuente e inténtelo de nuevo';

  @override
  String get aiToolContextGet => 'Leer la página actual';

  @override
  String get aiToolSourceList => 'Ver fuentes multimedia';

  @override
  String get aiToolSourceBrowse => 'Explorar carpeta';

  @override
  String get aiToolLibraryQuery => 'Consultar biblioteca';

  @override
  String get aiToolMediaGet => 'Ver detalles del contenido';

  @override
  String get aiToolNfoRead => 'Leer metadatos NFO';

  @override
  String get aiToolSearchMedia => 'Buscar contenido';

  @override
  String get aiToolProgressQuery => 'Ver progreso de visualización';

  @override
  String get aiToolPlaybackGet => 'Consultar el estado de reproducción';

  @override
  String get aiToolPlaybackOpen => 'Abrir el reproductor';

  @override
  String get aiToolPlaybackPause => 'Pausar';

  @override
  String get aiToolPlaybackResume => 'Reanudar la reproducción';

  @override
  String get aiToolPlaybackStop => 'Detener la reproducción';

  @override
  String get aiToolPlaybackSeek => 'Cambiar la posición de reproducción';

  @override
  String get aiToolPlaybackSetSpeed => 'Ajustar la velocidad';

  @override
  String get aiToolPlaybackSetVolume => 'Ajustar el volumen';

  @override
  String get aiToolPlaybackSetSubtitle => 'Elegir subtítulos';

  @override
  String get aiToolMediaProcessingCapabilities =>
      'Consultar funciones de procesamiento multimedia';

  @override
  String get aiToolMediaProbe => 'Analizar contenido';

  @override
  String get aiToolMediaTranscode => 'Transcodificar / recortar';

  @override
  String get aiToolMediaExtractAudio => 'Extraer audio';

  @override
  String get aiToolMediaSnapshot => 'Captura';

  @override
  String get aiToolMediaSaveToSource => 'Guardar en la fuente';

  @override
  String get aiToolTaskGet => 'Consultar tarea de procesamiento';

  @override
  String get aiToolTaskList => 'Ver tareas de procesamiento';

  @override
  String get aiToolTaskCancel => 'Cancelar la tarea de procesamiento';

  @override
  String get aiToolTaskRetry => 'Reintentar el procesamiento';

  @override
  String get aiToolSpeechRecognitionStatus =>
      'Consultar estado del reconocimiento de voz';

  @override
  String get aiToolSubtitleGenerate => 'Reconocer subtítulos';

  @override
  String get aiToolTranscriptGenerate => 'Generar transcripción';

  @override
  String get aiToolSubtitleTaskGet => 'Consultar tarea de subtítulos';

  @override
  String get aiToolSubtitleTaskCancel => 'Cancelar tarea de subtítulos';

  @override
  String get aiToolSubtitleSave => 'Guardar subtítulos';

  @override
  String get aiToolPluginStatus => 'Ver estado del complemento';

  @override
  String get aiToolMcpTavilyWebSearch => 'Búsqueda web';

  @override
  String get aiToolWebFetch => 'Leer página web';

  @override
  String get aiArgQuery => 'Consulta';

  @override
  String get aiArgUrl => 'URL';

  @override
  String get aiArgRange => 'Intervalo';

  @override
  String get aiArgEnd => 'final';

  @override
  String get aiArgWholeMedia => 'contenido completo';

  @override
  String get aiArgTime => 'Tiempo';

  @override
  String get aiArgPosition => 'Posición';

  @override
  String get aiArgPreset => 'Preajuste';

  @override
  String get aiArgLanguage => 'Idioma';

  @override
  String get aiArgFormat => 'Formato';

  @override
  String get aiArgSpeed => 'Velocidad';

  @override
  String get aiArgVolume => 'Volumen';

  @override
  String get aiArgSwitch => 'Interruptor';

  @override
  String get aiArgOff => 'desactivado';

  @override
  String get aiArgWait => 'Espera';

  @override
  String get aiToolInput => 'ENTRADA';

  @override
  String get aiToolOutput => 'SALIDA';

  @override
  String get aiActivityThinking => 'Pensando';

  @override
  String get aiActivityAnswering => 'Respondiendo';

  @override
  String get aiActivityRunningDefault => 'En ejecución';

  @override
  String get aiReasoningStreaming => 'Pensando…';

  @override
  String get aiReasoningDone => 'Razonamiento';

  @override
  String get aiReasoningUnderSecond => 'Razonó durante menos de un segundo';

  @override
  String get aiStillRunning => 'La tarea sigue en segundo plano.';

  @override
  String get aiStatusQueued => 'en cola';

  @override
  String get aiStatusPreparing => 'preparando';

  @override
  String get aiStatusRunning => 'en curso';

  @override
  String get aiStatusCancelling => 'cancelando';

  @override
  String get aiStatusSucceeded => 'completado';

  @override
  String get aiStatusFailed => 'fallido';

  @override
  String get aiStatusCancelled => 'cancelado';

  @override
  String get aiStatusInterrupted => 'interrumpido';

  @override
  String get aiStageExtracting => 'extrayendo audio';

  @override
  String get aiStageUploading => 'subiendo';

  @override
  String get aiStageQueued => 'en cola';

  @override
  String get aiStageTranscribing => 'transcribiendo';

  @override
  String get aiStageFormatting => 'dando formato';

  @override
  String aiArgWaitValue(String seconds) {
    return 'espera ≤$seconds s';
  }

  @override
  String aiStepPreparing(String name) {
    return 'Preparando $name…';
  }

  @override
  String aiStepRunning(String name) {
    return 'Ejecutando $name…';
  }

  @override
  String aiStepWaiting(String name) {
    return '¿Permitir $name?';
  }

  @override
  String aiStepFailed(String name) {
    return '$name falló';
  }

  @override
  String aiStepCancelled(String name) {
    return '$name cancelado';
  }

  @override
  String aiShowAll(int count) {
    return 'Mostrar todo ($count caracteres)';
  }

  @override
  String aiActivityPreparingTool(String name) {
    return 'Preparando: $name';
  }

  @override
  String aiActivityTool(String name) {
    return 'Ejecutando: $name';
  }

  @override
  String aiActivityConfirm(String name) {
    return 'Esperando su confirmación: $name';
  }

  @override
  String aiStepNumber(int step) {
    return 'paso $step';
  }

  @override
  String aiReasoningSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds segundos',
      one: '1 segundo',
    );
    return 'Razonó durante $_temp0';
  }

  @override
  String aiReasoningMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Razonó durante $minutes minutos',
      one: 'Razonó durante un minuto',
    );
    return '$_temp0';
  }

  @override
  String get cloudJianguoyun => 'Jianguoyun';

  @override
  String get cloud123 => '123 Cloud Drive';

  @override
  String get cloudJianguoyunHelp =>
      'Use su cuenta y una contraseña de aplicación de terceros. Puede cambiar la carpeta WebDAV predeterminada.';

  @override
  String get cloud123Help =>
      'Asegúrese primero de que su cuenta de 123 incluya acceso WebDAV. Introduzca la URL y las credenciales exactas que proporciona la consola oficial; la disponibilidad depende de su plan.';

  @override
  String get cloudPreset => 'Preajuste de WebDAV';

  @override
  String get cloudCustom => 'WebDAV personalizado';

  @override
  String get catSummaryCloudDrive =>
      'Explore y reproduzca archivos de su unidad en la nube.';

  @override
  String get cloudSignIn => 'Iniciar sesión con el navegador';

  @override
  String get cloudSignInHelp =>
      'Acceso de solo lectura. Elija la carpeta raíz abajo. Para desconectar OneDrive por completo, quite también esta aplicación en los permisos de su cuenta de Microsoft.';

  @override
  String get cloudNotConfigured =>
      'El inicio de sesión en la nube no está disponible en esta compilación. El editor debe configurar una aplicación OAuth.';

  @override
  String get cloudSignInFailed =>
      'No se pudo iniciar sesión en la nube. Inténtelo de nuevo.';

  @override
  String get cloudUnsupportedOnTv =>
      'Este televisor no permite iniciar sesión en este servicio en la nube. Úselo en su teléfono u ordenador, o añada sus archivos aquí mediante WebDAV o SMB.';

  @override
  String get cloudNoBrowser =>
      'Este dispositivo no tiene un navegador para iniciar sesión en la nube. Instale uno e inténtelo de nuevo, o añada sus archivos mediante WebDAV o SMB.';

  @override
  String cloudDeviceCodeHint(String url) {
    return 'Escanee el código QR con el teléfono o abra $url; después, introduzca este código e inicie sesión.';
  }

  @override
  String get cloudCallbackInvalid =>
      'No se pudo verificar la respuesta de autorización.';

  @override
  String get cloudBrowserDone =>
      'Inicio de sesión recibido. Puede cerrar esta página y volver a OpenPlayX.';

  @override
  String get cloudSignInTimedOut =>
      'Se agotó el tiempo de inicio de sesión. Inténtelo de nuevo.';

  @override
  String get cloudPortInUse =>
      'Otro programa está usando el puerto necesario para iniciar sesión. Ciérrelo e inténtelo de nuevo.';

  @override
  String get cloudRoot => 'Carpeta raíz seleccionada';

  @override
  String get cloudRootHelp =>
      'Abra una carpeta para seleccionarla como raíz. Solo se explorarán y escanearán los archivos que contenga.';

  @override
  String get cloudReauthorize =>
      'La autorización ha caducado o se ha revocado. Vuelva a iniciar sesión.';

  @override
  String get cloudPersonalOnly =>
      'Solo se admiten cuentas personales de OneDrive.';

  @override
  String get cloudDisconnect => 'Desconectar cuenta';

  @override
  String get cloudDisconnectHelp =>
      'Elimina esta fuente, sus registros de la biblioteca y el inicio de sesión guardado en este dispositivo. La reproducción en curso se detiene; los archivos de la nube no se modifican. Para revocar la autorización de la plataforma, quite también esta aplicación en los permisos de su cuenta de Microsoft o Dropbox.';

  @override
  String get plSwitchToLandscape => 'Cambiar a horizontal';

  @override
  String get plSwitchToPortrait => 'Cambiar a vertical';

  @override
  String get followSystemOrientation => 'Seguir la orientación del sistema';

  @override
  String get aiUsePlatform =>
      'Usar el servicio predeterminado de la plataforma';

  @override
  String get aiUsePlatformHint => 'No se necesita URL de API, modelo ni clave.';

  @override
  String get aiPlatformService => 'Servicio de la plataforma';

  @override
  String get aiPlatformPrivacy =>
      'Las conversaciones y el contexto de las herramientas se envían a OpenPlayX Cloud. No se necesita clave de API; se aplican las cuotas y los límites de frecuencia de la plataforma.';

  @override
  String get aiCustomService => 'Usar su propio servicio de IA';

  @override
  String get aiCustomServiceHint =>
      'Las conversaciones y el contexto de las herramientas se envían directamente al endpoint de API que haya configurado. Su proveedor factura o limita el uso (o los recursos locales, si usa localhost). La clave de API permanece en este dispositivo.';

  @override
  String get detailVideoFile => 'Archivo de vídeo';

  @override
  String get detailNoCatalogInfo =>
      'Todavía no hay información de película o serie. Este vídeo se puede reproducir directamente.';

  @override
  String get detailPlaybackProgress => 'Progreso de reproducción';

  @override
  String get detailFiles => 'Archivos de vídeo';

  @override
  String get voiceSettings => 'Transcripción de voz';

  @override
  String get voiceSettingsHint =>
      'El audio se sube al terminar de grabar. Toque Detener para editar el texto, o Enviar para transcribir y enviar.';

  @override
  String get voiceSettingsError =>
      'Compruebe en Ajustes la dirección de transcripción, el modelo y la clave de API. La clave debe guardarse en el almacenamiento local seguro.';

  @override
  String get voiceStart => 'Iniciar entrada de voz';

  @override
  String get voiceStop => 'Detener y transcribir';

  @override
  String get voiceSend => 'Transcribir y enviar';

  @override
  String get voiceRecording =>
      'Grabando… Haga clic en Detener para transcribir o en Cancelar para descartar.';

  @override
  String get voiceTranscribing => 'Transcribiendo…';

  @override
  String get voicePreparing => 'Preparando el micrófono…';

  @override
  String get voiceUnsupported =>
      'Esta plataforma o este dispositivo no admiten la grabación de voz.';

  @override
  String get voiceRecorderMissing =>
      'La entrada de voz necesita el comando parecord. Instale el paquete pulseaudio-utils e inténtelo de nuevo.';

  @override
  String get voicePermission =>
      'Permiso de micrófono denegado. Permita el acceso al micrófono en los ajustes del sistema e inténtelo de nuevo.';

  @override
  String get voiceEmpty => 'No se reconoció ninguna voz. Inténtelo de nuevo.';

  @override
  String get voiceTooLarge =>
      'La grabación es demasiado grande. Grabe un mensaje más corto.';

  @override
  String get voiceRecordingError =>
      'No se pudo grabar el audio. Compruebe el micrófono e inténtelo de nuevo.';

  @override
  String get voiceTranscriptionError =>
      'La transcripción falló. Compruebe la red y los ajustes de transcripción, e inténtelo de nuevo.';

  @override
  String get sourceCategoryMediaServer => 'Servidores multimedia';

  @override
  String get sourceCategoryCloud => 'Almacenamiento en la nube';

  @override
  String get sourceCategoryLocal => 'Almacenamiento local';

  @override
  String get sourcePickerHelp =>
      'Elija una fuente y una carpeta multimedia. El escaneo solo crea un índice, sin descargar los archivos. Los vídeos aparecen en Inicio a medida que se encuentran.';

  @override
  String get sourceChooseMediaFolder => 'Elegir carpeta multimedia';

  @override
  String get sourceAddFolderToLibrary => 'Añadir carpeta a la biblioteca';

  @override
  String get sourceConnect => 'Conectar';

  @override
  String get homeAddSourceHelp =>
      'Añada una fuente multimedia y sus vídeos aparecerán aquí.';

  @override
  String get addVideo => 'Añadir vídeos';

  @override
  String get addAndShowHome => 'Añadir y mostrar en Inicio';

  @override
  String get homeScanScope => 'Carpeta de vídeos o biblioteca';

  @override
  String get homeScanScopeHelp =>
      'Los vídeos de aquí y de las subcarpetas aparecen en Inicio. Si se le pide, elija a continuación un recurso compartido, un bucket o una biblioteca.';

  @override
  String get homeSavedConnections => 'Conexiones guardadas';

  @override
  String get homeBindingFailed =>
      'La conexión se ha guardado, pero los vídeos no se han añadido a Inicio. Reintente aquí o elija la conexión guardada desde Añadir vídeos.';

  @override
  String homeFindingVideos(int count) {
    return 'Buscando vídeos · $count encontrados';
  }

  @override
  String get homeScanInterrupted =>
      'Escaneo interrumpido. Los vídeos ya encontrados están disponibles.';

  @override
  String get homeNoVideos => 'No se encontraron vídeos en este ámbito.';

  @override
  String get homeAdjustScope => 'Elegir otra carpeta';

  @override
  String get remotePlatformTitle => 'Predeterminado de la plataforma';

  @override
  String get remotePlatformHint =>
      'Inicie sesión para cargar los nodos Relay de la plataforma y los servicios autorizados para este dispositivo.';

  @override
  String get remotePlatformLogin => 'Iniciar sesión';

  @override
  String get remotePlatformGoogle => 'Continuar con Google';

  @override
  String get remotePlatformApple => 'Continuar con Apple';

  @override
  String get remotePlatformSocialEmailRequired =>
      'Permita el acceso al correo electrónico e inténtelo de nuevo. Con Apple, puede compartir u ocultar su correo.';

  @override
  String get remotePlatformSocialFailed =>
      'No se completó el inicio de sesión. Inténtelo de nuevo.';

  @override
  String get remotePlatformSocialUnavailable =>
      'Este método de inicio de sesión aún no está disponible.';

  @override
  String get remotePlatformLogout => 'Cerrar sesión';

  @override
  String get remotePlatformRestore =>
      'Usar la configuración predeterminada de la plataforma';

  @override
  String get remotePlatformActive => 'Usando la configuración de la plataforma';

  @override
  String get remoteCustomActive => 'Usando la configuración personalizada';

  @override
  String get remotePlatformEmail => 'Correo electrónico de la cuenta';

  @override
  String get remotePlatformAutomatic =>
      'Elegido automáticamente por su Connector';

  @override
  String get remotePlatformNode => 'Nodo Relay';

  @override
  String get remotePlatformEmpty =>
      'No hay nodos Relay disponibles. Actualice cuando un administrador active uno.';

  @override
  String get remotePlatformNoServices =>
      'Este dispositivo aún no tiene acceso a ningún servicio.';

  @override
  String get remotePlatformExpired =>
      'Actualice para obtener la configuración más reciente de la plataforma. Se sigue usando la última configuración.';

  @override
  String remotePlatformRequestFailed(String code) {
    return 'Solicitud de plataforma fallida: $code';
  }

  @override
  String get remotePlatformNodeUnavailable =>
      'Esperando a que su Connector informe de su nodo Relay';

  @override
  String get remoteNodeTest => 'Probar nodos';

  @override
  String get remoteNodeTestHint =>
      'Comprueba la conexión TCP/TLS de este dispositivo con los nodos Relay. Los servicios del hogar deben comprobarse por separado. La aplicación usa el nodo que elige su Connector.';

  @override
  String get remoteNodeUnreachable => 'Inaccesible';

  @override
  String remoteNodeLatency(int ms) {
    return '$ms ms';
  }

  @override
  String get remotePlatformNotLoaded =>
      'No se pudo cargar la configuración de la plataforma. Actualice para volver a intentarlo.';

  @override
  String get remotePlatformRegister => 'Crear cuenta de la plataforma';

  @override
  String get remotePlatformRegisterHint =>
      'Introduzca su correo electrónico. Le enviaremos un código de 6 dígitos para completar el registro.';

  @override
  String get remotePlatformSendRegistration => 'Enviar código de verificación';

  @override
  String get remotePlatformRegistrationSent =>
      'Si este correo electrónico se puede registrar, se ha enviado un código de verificación. Revise la bandeja de entrada y la carpeta de spam.';

  @override
  String remotePlatformCodeSentTo(String email) {
    return 'Introduzca el código de 6 dígitos enviado a $email y elija una contraseña. El código caduca a los 30 minutos.';
  }

  @override
  String get remotePlatformCode => 'Código de verificación';

  @override
  String get remotePlatformNewPassword => 'Contraseña (al menos 12 caracteres)';

  @override
  String get remotePlatformConfirmPassword => 'Confirmar contraseña';

  @override
  String get remotePlatformCompleteRegistration => 'Crear cuenta';

  @override
  String get remotePlatformResendCode => 'Reenviar código';

  @override
  String remotePlatformResendCodeIn(int seconds) {
    return 'Reenviar en $seconds s';
  }

  @override
  String get remotePlatformChangeEmail => 'Cambiar correo electrónico';

  @override
  String get remotePlatformInvalidCode =>
      'El código de verificación es incorrecto.';

  @override
  String get remotePlatformCodeExpired =>
      'El código ha caducado o se ha introducido mal demasiadas veces. Solicite un código nuevo.';

  @override
  String get remotePlatformPasswordTooShort =>
      'La contraseña debe tener al menos 12 caracteres.';

  @override
  String get remotePlatformPasswordMismatch => 'Las contraseñas no coinciden.';

  @override
  String get remotePlatformRegistered =>
      'Cuenta creada. Inicie sesión con la contraseña nueva.';

  @override
  String get remotePlatformInvalidEmail =>
      'Introduzca una dirección de correo electrónico válida.';

  @override
  String get remotePlatformRegistrationFailed =>
      'No se pudo completar el registro. Inténtelo de nuevo.';

  @override
  String get remoteTabCloud => 'Nube';

  @override
  String get remoteTabLocal => 'Importación local';

  @override
  String get remoteModeActive => 'En uso';

  @override
  String get remoteModeInactive => 'Sin usar';

  @override
  String get remoteCloudInactiveHint =>
      'El acceso remoto usa la importación local. Active la configuración de la nube para cambiar.';

  @override
  String get remoteLocalInactiveHint =>
      'El acceso remoto usa la configuración de la nube. Active la importación local para cambiar.';

  @override
  String get remoteLocalEmptyHint =>
      'Importe la configuración de Relay para usarla de inmediato en el acceso remoto.';

  @override
  String get remoteEnableCloud => 'Activar configuración de la nube';

  @override
  String get remoteEnableLocal => 'Activar importación local';

  @override
  String get remoteEnableCloudConfirmTitle =>
      '¿Cambiar a la configuración de la nube?';

  @override
  String get remoteEnableCloudConfirmMessage =>
      'La configuración local permanece en este dispositivo. Puede volver a ella en cualquier momento.';

  @override
  String get remoteEnableLocalConfirmTitle =>
      '¿Cambiar a la importación local?';

  @override
  String get remoteEnableLocalConfirmMessage =>
      'La sesión de su cuenta en la nube se mantiene iniciada. Puede volver a ella en cualquier momento.';

  @override
  String get remoteImportReplaceCloudTitle =>
      '¿Importar y cambiar a esta configuración?';

  @override
  String get remoteImportReplaceCloudMessage =>
      'El acceso remoto pasa de inmediato a la configuración importada. Puede volver a la anterior en la pestaña Nube.';

  @override
  String get remoteClearActiveMessage =>
      'Elimina de este dispositivo la configuración importada y sus credenciales. El acceso remoto pasa a usar la configuración de la nube.';

  @override
  String get remoteSwitched => 'Cambiado.';

  @override
  String get remoteSwitch => 'Cambiar';

  @override
  String get tmdbCloudHint =>
      'OpenPlayX consulta TMDB por usted sin clave de API. Solo se envían títulos, años, ID e idioma.';

  @override
  String get tmdbLocalHint =>
      'Conéctese directamente a TMDB con su propia clave de API. La clave permanece en este dispositivo.';

  @override
  String get voiceCloudHint =>
      'El audio se envía a través de OpenPlayX a OpenAI para su transcripción. No se necesita clave de API.';

  @override
  String get voiceConnectionOk =>
      'Conectado. El servicio de transcripción aceptó el audio de prueba.';

  @override
  String get voiceConnectionTimeout =>
      'Se agotó el tiempo de la prueba de conexión. Compruebe el endpoint y la red, e inténtelo de nuevo.';

  @override
  String get voiceConnectionTestHint =>
      'Envía un segundo de silencio. No usa el micrófono ni guarda los cambios.';

  @override
  String get llmModelSettings => 'Modelo de chat (LLM)';

  @override
  String get whisperModelSettings => 'Modelo Whisper';

  @override
  String get assistantAdvancedSettings => 'Ajustes avanzados';

  @override
  String get settingsPlayer => 'Reproductor';

  @override
  String get settingsSubtitles => 'Subtítulos';

  @override
  String get connectorSources => 'De Connector';

  @override
  String get connectorSourceDiscovered =>
      'Detectada automáticamente. Inicie sesión para elegir una carpeta.';

  @override
  String get connectorSourceLogin => 'Iniciar sesión y conectar';

  @override
  String get connectorSourceSetup => 'Conectar servicio';

  @override
  String get connectorSourceManaged =>
      'Connector gestiona los ajustes del servicio. El inicio de sesión y las carpetas permanecen en este dispositivo.';

  @override
  String get connectorSourceHide => 'Ocultar en este dispositivo';

  @override
  String get connectorSourceHideHelp =>
      'Oculta la fuente en esta lista. El inicio de sesión y las carpetas se conservan, y el contenido ya presente en Inicio sigue disponible. Desactive la conexión para dejar de usarla.';

  @override
  String get connectorSourcesHidden => 'Fuentes ocultas';

  @override
  String get connectorSourceRestore => 'Volver a mostrar';

  @override
  String get connectorSourceNoneHidden => 'No hay fuentes ocultas';

  @override
  String get connectorSourceDisabled => 'Servicio desactivado';

  @override
  String get connectorSourceRemoved => 'Servicio eliminado';

  @override
  String get connectorSourceSync => 'Sincronizar fuentes';

  @override
  String get connectorSourceSyncFailed =>
      'No se pudo sincronizar. Se conserva la última lista de fuentes obtenida correctamente.';

  @override
  String get connectorSourceConnectionSettings => 'Ajustes de conexión';

  @override
  String get connectorSourceLoginHelp =>
      'Use la cuenta del servidor multimedia. Si se admite el acceso de invitado, deje ambos campos vacíos para usarlo.';

  @override
  String get connectorSourceRemoteOnlyHelp =>
      'A este servicio se accede por conexión remota y no cambia a la red local.';

  @override
  String get connectorSourcePending => 'Sin conectar';

  @override
  String get connectorSourceLan => 'Conexión LAN';

  @override
  String get connectorSourceRemote => 'Conexión remota';

  @override
  String get connectorSourceLoginDiscover =>
      'Iniciar sesión para detectar fuentes';

  @override
  String get connectorSourceDetails => 'Detalles del servicio';

  @override
  String get connectorSourceAccount => 'Se requiere verificar la cuenta';

  @override
  String get connectorSourceProtocolChanged =>
      'El tipo de servicio ha cambiado. Configure de nuevo la conexión.';

  @override
  String get connectorSourceNotReady =>
      'Connector aún no ha informado de ninguna ruta.';

  @override
  String get connectorSourceClearLocal =>
      'Borrar la configuración del dispositivo';

  @override
  String get connectorSourceClearLocalHelp =>
      'Borra el inicio de sesión y las carpetas de este dispositivo, y oculta la fuente. Connector sigue compartiendo el servicio. Vuelva a mostrar la fuente para configurarla de nuevo.';

  @override
  String get asrPlatform => 'Reconocimiento en la nube integrado';

  @override
  String get asrPlatformHint =>
      'No requiere configuración. El audio se sube a la nube.';

  @override
  String get asrLocal => 'Modelo en el dispositivo';

  @override
  String get asrLocalHint =>
      'Descargue primero un modelo. El audio permanece en este dispositivo.';

  @override
  String get asrCustom => 'API personalizada';

  @override
  String get asrCustomHint =>
      'Conecte su propio servicio de reconocimiento de voz mediante una API compatible con OpenAI.';

  @override
  String get asrProtocol => 'Protocolo de la API';

  @override
  String get asrGenerateWhole => 'Generar subtítulos completos';

  @override
  String asrChunkProgress(String done, String total) {
    return '$done de $total segmentos completados. Reintente para continuar.';
  }

  @override
  String get asrBusyRetry =>
      'El servicio está ocupado. Reintente para continuar desde donde se detuvo.';

  @override
  String get asrPlatformUnavailable =>
      'Se alcanzó el límite del reconocimiento en línea. Reintente más tarde o cambie de servicio.';

  @override
  String get plPictureInPicture => 'Imagen en imagen';

  @override
  String get plExitPictureInPicture => 'Salir de imagen en imagen';

  @override
  String get plPictureInPictureFailed =>
      'No se pudo iniciar la imagen en imagen. Inténtelo de nuevo.';

  @override
  String get alignTitle => 'Alineación de subtítulos';

  @override
  String get alignAuto => 'Alinear con referencia';

  @override
  String get alignManual => 'Desfase manual';

  @override
  String get alignHistory => 'Historial de alineación';

  @override
  String get alignIntro =>
      'Elija un SRT que ya coincida con este vídeo y use el mismo idioma de los diálogos. La alineación se realiza en este dispositivo.';

  @override
  String get alignSource => 'Subtítulo actual';

  @override
  String get alignReference => 'Elegir SRT de referencia';

  @override
  String get alignStart => 'Iniciar alineación';

  @override
  String get alignReading => 'Leyendo archivos de subtítulos…';

  @override
  String get alignMatching => 'Comparando diálogos y comprobando tiempos…';

  @override
  String get alignResult => 'Alineación lista para previsualizar';

  @override
  String get alignReview => 'Hay que revisar la alineación';

  @override
  String get alignReviewHelp =>
      'Los subtítulos no se han modificado. Compruebe la versión y el idioma de la referencia, o ajuste el retardo manualmente.';

  @override
  String get alignApply => 'Usar copia alineada';

  @override
  String get alignPreview => 'Previsualizar en el reproductor';

  @override
  String get alignOriginal => 'Volver al original';

  @override
  String get alignApplied => 'Subtítulos alineados aplicados';

  @override
  String get alignPreviewing => 'Previsualizando subtítulos alineados';

  @override
  String get alignRetained => 'Puede volver a los subtítulos originales.';

  @override
  String get alignCoverage => 'Diálogos coincidentes';

  @override
  String get alignError => 'Error P95 de anclas independientes';

  @override
  String get alignScale => 'Escala de la línea de tiempo';

  @override
  String get alignOffset => 'Desfase de la línea de tiempo';

  @override
  String get alignInvalid => 'Subtítulos no válidos tras la alineación';

  @override
  String get alignEvidence =>
      'Las métricas miden la concordancia con la referencia, no la probabilidad de que sea correcta. Solo se admiten correcciones fijas y lineales.';

  @override
  String get alignChooseFiles =>
      'Seleccione primero un subtítulo SRT local y otro SRT distinto como referencia.';

  @override
  String get alignInsufficient =>
      'Coinciden muy pocas líneas distintas. Pruebe una referencia del mismo idioma y versión.';

  @override
  String get alignReadFailed =>
      'No se pudieron leer o procesar estos subtítulos. Use archivos SRT UTF-8 válidos de hasta 4 MB y 12 000 entradas.';

  @override
  String get alignApplyFailed =>
      'No se pudieron cambiar los subtítulos. Compruebe la pista seleccionada y vuelva a intentarlo.';

  @override
  String get alignSourceChanged =>
      'El subtítulo seleccionado ha cambiado. Restáurelo o vuelva a ejecutar la alineación.';

  @override
  String get alignDelayHelp =>
      'Los valores positivos muestran los subtítulos más tarde. Los negativos los muestran antes. El archivo no cambia.';

  @override
  String get alignHistoryEmpty =>
      'No se ha aplicado ninguna alineación en esta sesión de reproducción.';

  @override
  String get alignHistorySession =>
      'El historial corresponde solo a esta sesión de reproducción. Las copias generadas se conservan en el almacenamiento de la aplicación.';

  @override
  String get alignCollapse => 'Contraer y seguir viendo';

  @override
  String get alignPreviewAnchor => 'Ir a un punto de comprobación';

  @override
  String get alignReset => 'Restablecer retardo';

  @override
  String get alignReferenceSaved =>
      'Usar subtítulos guardados del reconocimiento de voz';

  @override
  String get alignTvNoReference =>
      'Aún no hay subtítulos de referencia. Obtenga primero un SRT que coincida en Subtítulos en línea o use Desfase manual.';

  @override
  String get alignNoSource =>
      'Elija un subtítulo SRT externo o guardado para alinearlo. Aquí no se admiten subtítulos incrustados ni de imagen.';

  @override
  String get webPlaybackTitle => 'Reproducción web';

  @override
  String get webPlaybackDescription =>
      'Vea el contenido compartido en un navegador de la misma red local.';

  @override
  String get webPlaybackEnabled => 'Activar la reproducción web';

  @override
  String get webPlaybackInterface => 'Interfaz de red';

  @override
  String get webPlaybackNoNetwork =>
      'No se encontró ninguna dirección IPv4 local. Conéctese a la red local y vuelva a intentarlo.';

  @override
  String get webPlaybackAddress => 'Dirección para el navegador';

  @override
  String get webPlaybackPreview => 'Abrir en el navegador';

  @override
  String get webPlaybackPairing => 'Conectar un dispositivo';

  @override
  String get webPlaybackCode => 'Código de vinculación';

  @override
  String get webPlaybackCodeHelp =>
      'Abra la dirección anterior en otro dispositivo e introduzca este código. Es válido durante 5 minutos.';

  @override
  String get webPlaybackRefreshCode => 'Nuevo código de vinculación';

  @override
  String get webPlaybackExpired =>
      'El código ha caducado. Genere otro código de vinculación.';

  @override
  String get webPlaybackShare => 'Carpetas compartidas';

  @override
  String get webPlaybackShareHelp =>
      'Solo se comparten las carpetas seleccionadas y activas. Si deja de compartirlas, se detiene la reproducción.';

  @override
  String get webPlaybackNoScopes =>
      'Añada una carpeta a la biblioteca y escanéela antes de compartirla.';

  @override
  String get webPlaybackSessions => 'En reproducción';

  @override
  String get webPlaybackNoSessions =>
      'Ningún dispositivo está viendo contenido en este momento.';

  @override
  String get webPlaybackEndSession => 'Finalizar la reproducción remota';

  @override
  String get webPlaybackDirect => 'Reproducción directa · Calidad original';

  @override
  String get webPlaybackKeepOpen =>
      'Mantenga abierta la aplicación. Los formatos compatibles varían según el navegador.';

  @override
  String get webPlaybackHttpNotice =>
      'Úselo en una red local de confianza. El tráfico HTTP no se cifra. Si detiene el servicio, se desconectarán todos los dispositivos.';

  @override
  String get webPlaybackFailed =>
      'No se pudo actualizar la reproducción web. Compruebe la red y que el puerto 8090 esté libre.';

  @override
  String get webPlaybackCopied => 'Dirección copiada';

  @override
  String get webPlaybackStopped => 'Servicio desactivado';

  @override
  String get tvViewDetails => 'Ver detalles';

  @override
  String get tvSeekHint =>
      'Izquierda / derecha para previsualizar · Confirmar para saltar · Atrás para cancelar';

  @override
  String get tvPreciseHint => 'Arriba para ajuste preciso';

  @override
  String get syncTitle => 'Espacio compartido';

  @override
  String get syncDescription =>
      'Comparta preferencias, identidades de recursos e historial de visualización. Las credenciales y los permisos del dispositivo permanecen en local.';

  @override
  String get syncEnable => 'Activar sincronización del espacio';

  @override
  String get syncDisable => 'Pausar sincronización';

  @override
  String get syncNow => 'Sincronizar ahora';

  @override
  String get syncEnabled => 'Sincronización del espacio activada';

  @override
  String get syncDisabled => 'Sincronización del espacio desactivada';

  @override
  String get syncCoverageTitle => 'Qué se sincroniza';

  @override
  String get syncCoverageEntry => 'Qué se sincroniza';

  @override
  String get syncCoverageEntryHint =>
      'Consulte, por tipo de fuente, si se sincronizan las conexiones, las contraseñas, los catálogos multimedia y el historial de visualización.';

  @override
  String get syncCoverageIntro =>
      'Una vez iniciada la sincronización, el espacio trata las fuentes multimedia de este dispositivo como se muestra a continuación. Los dispositivos que se unan al espacio obtienen estas fuentes automáticamente.';

  @override
  String get syncCoverageSource => 'Fuente';

  @override
  String get syncCoverageConnection => 'Conexión';

  @override
  String get syncCoverageSecret => 'Contraseña';

  @override
  String get syncCoverageLibrary => 'Contenido e historial';

  @override
  String get syncCoverageNetwork => 'SMB, WebDAV, FTP, SFTP, S3';

  @override
  String get syncCoverageMediaServers => 'Jellyfin, Emby y Plex';

  @override
  String get syncCoverageCloudDrives => 'OneDrive, Dropbox y Google Drive';

  @override
  String get syncCoverageLocal => 'Carpetas locales, DLNA';

  @override
  String get syncCoverageAuto => 'Automático';

  @override
  String get syncCoverageEncrypted => 'Cifrado';

  @override
  String get syncCoverageSynced => 'Sincronizado';

  @override
  String get syncCoverageAccountFolder => 'Cuenta y carpeta';

  @override
  String get syncCoverageSignInEach => 'Iniciar sesión en cada uno';

  @override
  String get syncCoverageStaysLocal => 'Este dispositivo';

  @override
  String get syncCoverageNotSynced => 'No se sincroniza';

  @override
  String get syncCoverageNoteSecrets =>
      'Las contraseñas y los tokens de los servidores multimedia se sincronizan cifrados con la clave del espacio; el servidor nunca los ve. Los inicios de sesión de las unidades en la nube rotan, por lo que cada dispositivo debe iniciar sesión por su cuenta en la misma cuenta.';

  @override
  String get syncCoverageNoteWebdav =>
      'WebDAV incluye Jianguoyun y 123 Cloud Drive.';

  @override
  String get syncCoverageNoteHistory =>
      'El historial de visualización local existente no se importa automáticamente.';

  @override
  String get syncCoverageNoteJoin =>
      'Al unirse a un espacio existente, las fuentes que ya tenía este dispositivo quedan fuera de él y vuelven si sale del espacio.';

  @override
  String get syncCoverageNoteDelete =>
      'Si elimina una conexión sincronizada en un dispositivo, solo se quita de ese dispositivo.';

  @override
  String get syncCoverageAccept => 'Aceptar y continuar';

  @override
  String syncCatalogProgress(int done, int total) {
    return 'Subiendo catálogo multimedia: $done / $total';
  }

  @override
  String syncFailure(String code) {
    return 'No se pudo completar la sincronización ($code). Los datos en caché se conservan.';
  }

  @override
  String get syncMemberPaused =>
      'El plan del espacio ha caducado o ha cambiado, por lo que su sincronización está en pausa. Contacte con el administrador del espacio.';

  @override
  String get syncSources => 'Fuentes compartidas';

  @override
  String get syncResources => 'Recursos e historial de visualización';

  @override
  String get syncHistory => 'Historial de visualización';

  @override
  String get syncHistoryNotSynced =>
      'Este contenido aún no está sincronizado, por lo que su historial de visualización compartido no está disponible. Compruebe su fuente y el estado de sincronización en Ajustes.';

  @override
  String get syncHistoryEmpty => 'Todavía no hay historial de visualización.';

  @override
  String get syncRestore => 'Restaurar este punto';

  @override
  String get syncRestoreConfirm =>
      '¿Guardar el punto actual en el historial e iniciar una nueva sesión en el punto seleccionado?';

  @override
  String get syncConflict => 'Otro dispositivo ha cambiado estos datos';

  @override
  String get syncConflictDescription =>
      'Su propuesta se conserva. Revise el estado más reciente antes de elegir qué cambio mantener.';

  @override
  String get syncKeepMine => 'Mantener mi cambio';

  @override
  String get syncKeepCloud => 'Usar el estado de la nube';

  @override
  String get syncCandidates => 'Puntos de reanudación sin conexión';

  @override
  String get syncEmpty => 'Todavía no hay registros compartidos.';

  @override
  String get syncOnlyEpisode =>
      'Elección de subtítulos: solo este episodio o elemento';

  @override
  String get syncWholeSeries => 'Elección de subtítulos: toda la serie';

  @override
  String get syncReplace => 'Confirmar sustitución del contenido';

  @override
  String get syncReplaceConfirm =>
      '¿Registrar una nueva identidad de recurso para este contenido? Su historial de visualización anterior permanecerá con el recurso original.';

  @override
  String get syncLegacyDatabase =>
      'Esta biblioteca antigua requiere una migración explícita. Sus datos se han conservado; haga una copia de seguridad antes de la conversión.';

  @override
  String get syncPublicTemplate =>
      'Plantilla de fuente compartida y reglas de escaneo';

  @override
  String get syncScanRoots => 'Raíces de escaneo relativas (una por línea)';

  @override
  String get syncScanExclusions => 'Exclusiones relativas (una por línea)';

  @override
  String get syncMediaOverrides => 'Imágenes y metadatos compartidos';

  @override
  String get syncHidden => 'Ocultar en esta cuenta';

  @override
  String get syncTitleOverride => 'Título mostrado';

  @override
  String get syncOverviewOverride => 'Descripción';

  @override
  String get syncArtworkKey => 'Ruta del póster de TMDB (opcional)';

  @override
  String get syncDiscardCandidate =>
      'Mantener el punto de la nube y conservar el historial';

  @override
  String get syncStateWatched => 'Marcar como visto';

  @override
  String get syncStateUnwatched => 'Marcar como no visto';

  @override
  String get syncStateClear => 'Borrar progreso actual';

  @override
  String get syncDevice => 'Dispositivo';

  @override
  String get syncEvent => 'Evento';

  @override
  String get syncCurrent => 'Punto de reanudación actual';

  @override
  String get syncRuleSaveFailed =>
      'No se guardó la regla de subtítulos compartida; esta selección de reproducción solo se aplica en este dispositivo.';

  @override
  String get syncRevoke => 'Revocar acceso de sincronización';

  @override
  String get syncRevokeConfirm =>
      '¿Revocar el acceso de sincronización de este dispositivo? Sus datos en caché permanecen en local. El inicio de sesión de la cuenta y el acceso a Relay son independientes.';

  @override
  String get syncReactivate =>
      'Inicie sesión de nuevo para restaurar este dispositivo';

  @override
  String get syncDevices => 'Dispositivos sincronizados';

  @override
  String get syncThisDevice => 'Este dispositivo';

  @override
  String get syncSpaceTitle => 'Espacio compartido';

  @override
  String get syncSpaceDescription =>
      'Comparta su contenido y su historial de visualización entre dispositivos.';

  @override
  String get syncSpaceCreating => 'Creando su espacio…';

  @override
  String get syncSpacePreparingDevice =>
      'Preparando este dispositivo para la sincronización y el acceso remoto…';

  @override
  String get syncSpaceCreate => 'Crear un espacio compartido';

  @override
  String get syncSpaceJoin => 'Unirse desde un dispositivo nuevo';

  @override
  String get syncSpaceCreateHint =>
      'No se necesita correo electrónico. Puede establecer una contraseña del espacio. Este dispositivo pasa a ser administrador, y sus fuentes y su historial de visualización se trasladan al nuevo espacio.';

  @override
  String get syncSpaceJoinHint =>
      'En un dispositivo que ya forme parte del espacio, escanee el código QR o introduzca el código de vinculación para aprobarlo. Las fuentes y el historial de este dispositivo se ocultan por ahora y vuelven si sale del espacio.';

  @override
  String get syncSpaceRecover => 'Recuperar espacio';

  @override
  String get syncSpaceEmailRegisterAction => 'Registrarse';

  @override
  String get syncSpaceEmailLoginAction => 'Iniciar sesión';

  @override
  String get syncSpaceRecoverAction => 'Recuperar';

  @override
  String get syncSpaceJoinAction => 'Unirse';

  @override
  String get syncSpaceCreateAction => 'Crear';

  @override
  String get syncSpaceEmailRegisterHint =>
      'Regístrese con un código enviado a su correo electrónico y luego inicie sesión.';

  @override
  String get syncSpaceEmailRegister =>
      'Crear una cuenta con correo electrónico';

  @override
  String get syncSpaceEmailLoginHint =>
      'Para quienes ya tienen una cuenta de correo electrónico.';

  @override
  String get syncSpaceEmailLogin => 'Iniciar sesión con correo electrónico';

  @override
  String get syncSpaceEmailFooter =>
      'Inicie sesión con su correo electrónico. Puede establecer una contraseña del espacio para desbloquear en dispositivos nuevos las contraseñas de servicio guardadas.';

  @override
  String get syncSpaceEmailSection => 'Cuenta de correo electrónico';

  @override
  String get syncSpaceRecoverHint =>
      'Si vinculó un correo electrónico, inicie sesión con él. Si no, introduzca el ID del espacio y la contraseña del espacio. El ID del espacio está en Ajustes del espacio.';

  @override
  String get syncSpaceJoinByDevice => 'Unirse desde otro dispositivo';

  @override
  String get syncSpaceJoinExisting => 'Unirse a un espacio existente';

  @override
  String get syncSpaceRecommended => 'Sin correo electrónico';

  @override
  String get syncSpaceRecoveryKey => 'Clave de recuperación';

  @override
  String get syncSpaceRecoveryKeyFormat =>
      'Compruebe la clave de recuperación. Introduzca la clave completa, que empieza por OPX1.';

  @override
  String get syncSpaceRecoveryKeyInvalid =>
      'Esta clave de recuperación no es válida para el espacio. Compruebe que usa la clave más reciente.';

  @override
  String get syncSpaceRecoveryWarning =>
      'Guarde esta clave en un lugar seguro. Puede dar acceso a su espacio compartido. Si se pierden todos los dispositivos y esta clave, el espacio no se podrá recuperar.';

  @override
  String get syncSpaceNoKey =>
      'Este dispositivo no tiene ninguna clave de recuperación guardada. Puede crear una clave de reemplazo.';

  @override
  String get syncSpaceCopyKey => 'Copiar clave';

  @override
  String get syncSpaceSavedKey => 'He guardado la clave';

  @override
  String get syncSpaceRotateKey => 'Reemplazar la clave de recuperación';

  @override
  String get syncSpaceRotateWarning =>
      'La clave de recuperación anterior dejará de funcionar. Los dispositivos vinculados siguen conectados. Guarde la clave de reemplazo.';

  @override
  String get syncSpaceWaiting =>
      'Pida a un administrador que abra Compartir y sincronizar → Añadir dispositivo en un dispositivo existente y escanee o introduzca este código.';

  @override
  String get syncSpaceExpires =>
      'Válido durante 5 minutos. No se comparte ningún dato hasta que un dispositivo existente lo apruebe.';

  @override
  String syncSpaceSafetyCode(String code) {
    return 'Código de seguridad $code';
  }

  @override
  String get syncSpaceKeyWaiting =>
      'En un dispositivo que ya sincronice contraseñas, abra Compartir y sincronizar → Gestión de dispositivos → Añadir dispositivo. Escanee este código QR y apruebe.';

  @override
  String get syncSpaceKeyMissing =>
      'Las contraseñas aún no se han sincronizado con este dispositivo';

  @override
  String get syncSpaceKeyMissingDescription =>
      'Desbloquee este dispositivo con la contraseña del espacio.';

  @override
  String get syncSpaceGetKey => 'Obtener desde otro dispositivo';

  @override
  String get syncSpaceApprove => 'Añadir dispositivo';

  @override
  String get syncSpaceVerify =>
      'Compruebe el nombre del dispositivo y el código de vinculación. Al aprobarlo, este dispositivo podrá acceder a la biblioteca compartida y a los servicios multimedia remotos.';

  @override
  String get syncSpaceReject => 'Rechazar';

  @override
  String get syncSpaceCode => 'Código de vinculación';

  @override
  String get syncSpaceScan => 'Escanear el código QR del dispositivo nuevo';

  @override
  String get syncSpaceCameraFallback =>
      'La cámara no está disponible o se denegó el acceso. Vuelva atrás e introduzca el código de vinculación.';

  @override
  String get syncSpaceRequestFailed =>
      'Compruebe la conexión y la clave o el código. Si la vinculación ha caducado o se ha rechazado, obtenga un código nuevo.';

  @override
  String get syncSpaceRetry => 'Obtener un código nuevo';

  @override
  String get syncSpaceLeave => 'Desconectarse de este espacio';

  @override
  String get syncSpaceLeaveWarning =>
      'Para volver a unirse, inicie sesión con su correo electrónico vinculado o use el ID del espacio y la contraseña del espacio. Al desconectarse, finalizan la sincronización y el acceso remoto en este dispositivo. Se eliminan de aquí las fuentes, el historial de visualización y los ajustes del espacio, y se restaura su contenido local anterior.';

  @override
  String get syncSpaceLinkAccount =>
      'Vincular una cuenta de correo electrónico';

  @override
  String get syncSpaceAccountLinked => 'Cuenta de correo electrónico vinculada';

  @override
  String get syncSpaceAccountDescription =>
      'Vincule un correo electrónico para acceder con él a este espacio.';

  @override
  String get syncSpaceAccountConflict =>
      'Esta cuenta o este espacio ya están vinculados. Use el espacio existente; los datos de espacios distintos no se combinan automáticamente.';

  @override
  String get remoteSpaceHint =>
      'Su espacio concede el acceso remoto. Gestione los dispositivos y el acceso en Ajustes del espacio.';

  @override
  String get remoteSpaceJoinHint =>
      'Únase a un espacio en Ajustes para acceder automáticamente a sus servicios multimedia remotos.';

  @override
  String get userFeedback => 'Comentarios de los usuarios';

  @override
  String get userFeedbackPlaceholder =>
      '¿Qué ocurrió? ¿Qué esperaba? No incluya contraseñas ni otra información sensible.';

  @override
  String get userFeedbackName => 'Nombre (opcional)';

  @override
  String get userFeedbackEmail => 'Correo electrónico (opcional)';

  @override
  String get userFeedbackSubmit => 'Enviar comentarios';

  @override
  String get userFeedbackSuccess => '¡Gracias por sus comentarios!';

  @override
  String get userFeedbackError =>
      'No se pudieron enviar los comentarios. Inténtelo de nuevo.';

  @override
  String get userFeedbackRequired => 'Introduzca una descripción.';

  @override
  String get userFeedbackRequiredLabel => ' (obligatorio)';

  @override
  String get userFeedbackUnavailable =>
      'El envío de comentarios no está disponible en este momento. Inténtelo de nuevo más tarde.';

  @override
  String get userFeedbackMessage => 'Descripción';

  @override
  String get updateCheck => 'Buscar actualizaciones';

  @override
  String get updateChecking => 'Comprobando…';

  @override
  String updateAvailable(String version) {
    return 'Hay una nueva versión $version disponible';
  }

  @override
  String get updateViewRelease => 'Ver actualización';

  @override
  String get updateLater => 'Más tarde';

  @override
  String get updateIgnore => 'Ignorar esta versión';

  @override
  String get updateCurrent => 'Está usando la última versión disponible.';

  @override
  String get updateRequiredTitle => 'Actualización obligatoria';

  @override
  String get updateRequiredSync =>
      'Actualice OpenPlayX para reanudar la sincronización del espacio.';

  @override
  String get updateAppleTvInstructions =>
      'En el Apple TV, abra App Store, busque OpenPlayX y seleccione Actualizar.';

  @override
  String get updateCheckFailed =>
      'No se pudieron buscar actualizaciones. Inténtelo de nuevo.';

  @override
  String get updateOpenFailed => 'No se pudo abrir la página de actualización.';

  @override
  String get connectorBindTitle => 'Vincular un Connector';

  @override
  String get connectorBindHint =>
      'Genere un código de vinculación en la página de Connector y luego escanéelo o introdúzcalo aquí.';

  @override
  String connectorBindConfirm(String name, String space, String code) {
    return '¿Vincular «$name» a este espacio?\n\nEspacio: $space\nCódigo de vinculación: $code\n\nLos dispositivos de este espacio podrán acceder a los servicios multimedia publicados por este Connector.';
  }

  @override
  String get connectorBindApprove => 'Revisar y vincular';

  @override
  String get connectorBindScan => 'Escanear código QR de Connector';

  @override
  String get connectorBindDone =>
      'Vinculación aprobada. El Connector terminará de conectarse automáticamente.';

  @override
  String get connectorBindInvalid =>
      'Introduzca un código de vinculación de Connector válido de 10 caracteres o escanee su código QR.';

  @override
  String get connectorBindExpired =>
      'Este código de vinculación ha caducado o ya se ha usado. Cree un código nuevo en el Connector.';

  @override
  String get connectorBindFailed =>
      'No se pudo vincular este Connector. Compruebe la conexión y asegúrese de que este dispositivo sea administrador del espacio.';

  @override
  String get connectorBindAdminRequired =>
      'Escanee el código de Connector en un dispositivo administrador del espacio.';

  @override
  String get connectorKeyTitle => 'Autorizar la sincronización de contraseñas';

  @override
  String connectorKeyConfirm(String name) {
    return '¿Permitir que «$name» sincronice las contraseñas multimedia?\n\nLa aplicación cifra la clave del espacio solo para este Connector. Este la usa para compartir de forma segura las contraseñas de sus servicios, de modo que los dispositivos del espacio puedan iniciar sesión. También puede descifrar otras contraseñas guardadas en el espacio.';
  }

  @override
  String get connectorKeyApprove => 'Autorizar';

  @override
  String get connectorKeyNeedsScan =>
      'Escanee el código QR del Connector o pegue el enlace de vinculación copiado de esa página. El código de vinculación de 10 caracteres por sí solo no permite compartir la clave de cifrado.';

  @override
  String get connectorKeyMissing =>
      'Desbloquee el espacio en este dispositivo y vuelva a intentarlo.';

  @override
  String get syncCurrentAccountRole => 'Rol de la cuenta actual';

  @override
  String get syncDeviceRoleAdmin => 'Administrador';

  @override
  String get syncDeviceRoleMember => 'Miembro de la familia';

  @override
  String get syncDeviceRoleUnknown =>
      'Sin confirmar: sincronice para comprobarlo';

  @override
  String get syncDeviceRolesHint =>
      'Un espacio puede tener varios dispositivos administradores. Los administradores aprueban dispositivos y vinculaciones de Connector; los miembros pueden sincronizar y reproducir el contenido compartido.';

  @override
  String get syncSpaceOverview => 'Detalles del espacio';

  @override
  String get syncSpaceOverviewHint =>
      'Todo lo asociado a este espacio: cuenta, dispositivos, Connectors, servicios y recursos compartidos.';

  @override
  String get syncSpaceId => 'ID del espacio';

  @override
  String get syncSpaceLinkedEmail => 'Correo electrónico vinculado';

  @override
  String get syncSpaceNoEmail => 'Sin vincular';

  @override
  String get syncSpaceE2eeKey => 'Clave de extremo a extremo';

  @override
  String get syncSpaceKeyReady => 'Establecida';

  @override
  String get syncSpaceKeyBackedUp =>
      'Establecida · recuperable con la clave de recuperación';

  @override
  String get syncSpaceKeyNone => 'Sin configurar';

  @override
  String get syncSpaceRecoveryVersion => 'Versión de la clave de recuperación';

  @override
  String get syncSpaceRoles => 'Roles';

  @override
  String syncSpaceRoleCounts(int admins, int members) {
    return 'Administradores $admins · Miembros $members';
  }

  @override
  String get syncSpaceResourceSummary => 'Recursos';

  @override
  String syncSpaceResourceCounts(int sources, int resources) {
    return 'Fuentes compartidas $sources · Recursos $resources';
  }

  @override
  String get syncSpaceConnectors => 'Connectors vinculados';

  @override
  String get syncSpaceNoConnectors =>
      'Ningún Connector está vinculado a este espacio.';

  @override
  String get syncSpaceServices => 'Servicios multimedia';

  @override
  String get syncSpaceNoServices => 'Todavía no hay servicios multimedia.';

  @override
  String get syncSpaceStatusEnabled => 'Activado';

  @override
  String get syncSpaceStatusDisabled => 'Desactivado';

  @override
  String get syncSpaceDeviceRevoked => 'Revocado';

  @override
  String syncSpaceServiceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servicios',
      one: '1 servicio',
    );
    return '$_temp0';
  }

  @override
  String get syncProgressUploads => 'Subidas del progreso de reproducción';

  @override
  String get syncProgressQueued => 'Esperando para subir';

  @override
  String get syncProgressQueuedHint => 'Se sube automáticamente al conectarse.';

  @override
  String get syncProgressUnmapped => 'Esperando el registro del contenido';

  @override
  String get syncProgressUnmappedHint =>
      'Se pone en cola automáticamente una vez registrado el recurso.';

  @override
  String get syncProgressUploadsFooter =>
      'Solo progreso de reproducción. El progreso de subida del catálogo aparece arriba.';

  @override
  String get serverEnvironment => 'Entorno del servidor';

  @override
  String get serverProduction => 'Servidor de producción';

  @override
  String get serverTest => 'Servidor de prueba (api-local)';

  @override
  String get serverEnvironmentDescription =>
      'Reinicie la aplicación después de cambiar de servidor.';

  @override
  String get serverSwitchTitle => '¿Cambiar de servidor en el próximo inicio?';

  @override
  String get serverSwitchDescription =>
      'Cada servidor tiene datos locales y credenciales separados. La primera vez que use el servidor de prueba, empezará vacío. Al volver, se restauran sus datos de producción. Los archivos multimedia no se eliminan. Cierre por completo todas las ventanas de la aplicación y vuelva a abrirla para aplicar el cambio.';

  @override
  String get serverRestartRequired => 'Es necesario reiniciar';

  @override
  String get serverRestartDescription =>
      'La selección se ha guardado. Cierre por completo todas las ventanas de la aplicación y vuelva a abrirla. Hasta entonces, la aplicación sigue usando el servidor y los datos actuales.';

  @override
  String get syncWatchGroup => 'Grupo de visualización';

  @override
  String get syncWatchGroupDefault => 'Grupo de visualización predeterminado';

  @override
  String get syncWatchGroupIndependent =>
      'Ver de forma independiente (grupo nuevo)';

  @override
  String get syncWatchGroupName => 'Nombre del grupo';

  @override
  String get syncWatchGroupHint =>
      'Los dispositivos de un grupo comparten el progreso de visualización. Todos los grupos pueden ver el contenido compartido.';

  @override
  String get syncWatchGroupChangeHint =>
      'Este dispositivo usará el progreso de visualización del nuevo grupo. El progreso anterior y lo que se esté reproduciendo ahora permanecen en el grupo anterior.';

  @override
  String get syncScanImage => 'Escanear código QR desde las fotos';

  @override
  String get syncScanImageFailed =>
      'No se encontró ningún código QR válido. Elija una captura de vinculación vigente.';

  @override
  String get spaceManagementTitle => 'Compartir y sincronizar';

  @override
  String get spaceHomeHint =>
      'Gestione el contenido compartido, los grupos de visualización y los dispositivos conectados.';

  @override
  String get spaceFamilyWatching => 'Visualización en familia';

  @override
  String get spaceViewingGroups => 'Grupos de visualización';

  @override
  String get spaceDevicesTitle => 'Gestión de dispositivos';

  @override
  String get spaceMediaConnections => 'Contenido y conexiones';

  @override
  String get spaceSharedMedia => 'Contenido compartido';

  @override
  String get spaceConnections => 'Acceso remoto';

  @override
  String get spaceConnectionDetails => 'Conexión Relay y diagnóstico';

  @override
  String get spaceSettingsTitle => 'Ajustes del espacio';

  @override
  String get spaceSyncPreferences => 'Detalles de sincronización';

  @override
  String get spaceAccountRecovery => 'Gestión de la cuenta';

  @override
  String get spaceThisViewingGroup => 'Grupo de este dispositivo';

  @override
  String get spaceSearchResources => 'Buscar recursos por nombre';

  @override
  String get spaceShowMore => 'Mostrar más';

  @override
  String get subtitleSize => 'Tamaño de los subtítulos';

  @override
  String get subtitleDefaultLanguage => 'Idioma predeterminado de subtítulos';

  @override
  String get asrOpenAiCompatible => 'Compatible con OpenAI';

  @override
  String get errSelectSmbShare =>
      'Seleccione primero un recurso compartido SMB.';

  @override
  String get errConfigureSmbShare =>
      'Configure un recurso compartido SMB de destino.';

  @override
  String get errTargetFolderIsFile =>
      'Ya existe un archivo con el mismo nombre en la ubicación de la carpeta de destino.';

  @override
  String get errPartialDestinationChanged =>
      'El archivo de destino transferido parcialmente ha cambiado. Vuelva a transferirlo.';

  @override
  String get errInvalidDestinationName =>
      'Nombre de archivo de destino no válido.';

  @override
  String get errWriteFolderRelative =>
      'La carpeta debe ser relativa a la raíz de la fuente.';

  @override
  String get errTransferTooLarge => 'El archivo es más grande de lo esperado.';

  @override
  String get errTransferIncomplete =>
      'La transferencia del archivo quedó incompleta.';

  @override
  String get errDestinationNotDirectory => 'El destino no es una carpeta.';

  @override
  String get errSourceNotWritable =>
      'No se puede escribir en la fuente de destino.';

  @override
  String get errTransferCancelled => 'Transferencia cancelada.';

  @override
  String get errTransferSameNameLimit =>
      'Hay demasiados archivos con el mismo nombre.';

  @override
  String get syncEventPause => 'En pausa';

  @override
  String get syncEventComplete => 'Visto por completo';

  @override
  String get syncEventExit => 'Reproductor cerrado';

  @override
  String get syncEventSeekBefore => 'Antes de saltar';

  @override
  String get syncEventProgress => 'Progreso guardado';

  @override
  String get syncEventStart => 'Reproducción iniciada';

  @override
  String get syncEventBackground => 'Aplicación en segundo plano';

  @override
  String get syncEventMarkWatched => 'Marcado como visto';

  @override
  String get syncEventMarkUnwatched => 'Marcado como no visto';

  @override
  String get syncEventClear => 'Progreso borrado';

  @override
  String get syncEventRestoreBefore => 'Antes de restaurar el progreso';

  @override
  String get syncEventRestore => 'Progreso restaurado';

  @override
  String get billingPaymentIssue =>
      'Hay un problema con el pago de la renovación. Actualice el método de pago donde contrató la suscripción.';

  @override
  String get billingConfirmed => 'Su suscripción se ha actualizado.';

  @override
  String get billingMemberCount => 'Miembros del espacio';

  @override
  String get billingRelayTraffic => 'Tráfico de Relay';

  @override
  String billingRelayUsage(String used, String total) {
    return '$used / $total GB';
  }

  @override
  String billingRenewsOn(String date) {
    return 'Se renueva el $date';
  }

  @override
  String billingAccessEnds(String date) {
    return 'La renovación automática está desactivada. El acceso termina el $date.';
  }

  @override
  String get billingContactAdmin =>
      'Contacte con el administrador del espacio para cambiar de plan.';

  @override
  String get billingRelayContactAdmin =>
      'Este espacio ha agotado el tráfico de Relay. Contacte con un administrador del espacio o espere al siguiente periodo de facturación.';

  @override
  String get billingMemberLimit =>
      'Este espacio ha alcanzado su límite de miembros. Elija un miembro existente para este dispositivo o consulte los planes.';

  @override
  String get billingLocalPlayback =>
      'Los miembros comparten este plan. La reproducción local siempre está disponible.';

  @override
  String get billingFamilyPlans => 'Familia';

  @override
  String get billingContinue => 'Continuar';

  @override
  String get billingConfirmPlan => 'Confirmar plan';

  @override
  String billingChannel(String channel) {
    return 'Canal de pago: $channel';
  }

  @override
  String get billingRenewalTerms =>
      'Se factura mensualmente y se renueva automáticamente. Compruebe el importe final y la fecha de renovación en la plataforma de pago.';

  @override
  String get billingChangeTerms =>
      'Al pagar, compruebe el importe final, los posibles ajustes proporcionales y la fecha en que se aplica el cambio.';

  @override
  String get billingCancelTerms =>
      'Desactive la renovación automática donde contrató la suscripción. El plan de pago sigue activo hasta el final de este periodo de facturación; después se aplican los límites del plan gratuito.';

  @override
  String get billingManageTerms =>
      'Gestione la renovación, actualice el método de pago o consulte las facturas donde contrató la suscripción.';

  @override
  String get billingManageOnOtherDevice =>
      'Gestione su plan en OpenPlayX desde el teléfono o el ordenador.';

  @override
  String get billingManageAppleTv =>
      'En el Apple TV, abra Ajustes, vaya a su cuenta y seleccione Suscripciones.';

  @override
  String get billingTitle => 'Suscripción';

  @override
  String get billingLoginRequired =>
      'Inicie sesión y vincule su cuenta en Ajustes del espacio antes de comprar.';

  @override
  String get billingUnavailable =>
      'La información de la suscripción no está disponible. Inténtelo de nuevo más tarde.';

  @override
  String get billingNotConfigured =>
      'Las suscripciones aún no están disponibles.';

  @override
  String get billingRefresh => 'Actualizar consumo';

  @override
  String get billingRestore => 'Restaurar compras';

  @override
  String get billingRestoreDone => 'Suscripción restaurada.';

  @override
  String get billingRestoreNothing => 'No hay compras que restaurar.';

  @override
  String get billingManage => 'Gestionar suscripción';

  @override
  String get billingBuy => 'Suscribirse';

  @override
  String get billingUsed => 'Usado';

  @override
  String get billingAvailable => 'Disponible';

  @override
  String get billingReserved => 'Reservado para sesiones activas';

  @override
  String get billingHeld => 'Pendiente de contabilizar';

  @override
  String get billingExpiry => 'Fin del periodo actual';

  @override
  String billingNextPlan(String plan, String date) {
    return 'Cambia a $plan el $date';
  }

  @override
  String get billingScheduledPlan => 'Programado';

  @override
  String get billingMonthly => 'al mes';

  @override
  String get billingProcessing => 'Esperando la confirmación de la compra…';

  @override
  String get billingOriginalChannel =>
      'Gestione esta suscripción donde la contrató.';

  @override
  String get billingStoreUnavailable =>
      'La tienda o los productos de suscripción no están disponibles en este momento en este dispositivo. Inténtelo de nuevo más tarde.';

  @override
  String get billingPurchaseFailed =>
      'No se pudo confirmar la compra. Actualice o restaure las compras y vuelva a intentarlo.';

  @override
  String get billingPlanFree => 'Gratis';

  @override
  String get billingPlanFamily6 => 'Familiar básico';

  @override
  String get billingPlanFamily12 => 'Familiar Plus';

  @override
  String get billingPlanRelay30 => 'Relay básico';

  @override
  String get billingPlanRelay100 => 'Relay estándar';

  @override
  String get billingPlanRelay500 => 'Relay ampliado';

  @override
  String get billingRestoreBeforeChange =>
      'Restaure sus compras antes de cambiar esta suscripción.';

  @override
  String get billingPurchaseInProgress =>
      'Ya hay una compra en curso. Termínela o inténtelo de nuevo más tarde.';

  @override
  String get billingQuotaExhausted =>
      'Este espacio ha agotado el tráfico de Relay. Mejore el plan o espere al siguiente periodo de facturación.';

  @override
  String get billingIntro =>
      'Elija un plan para compartir en familia y reproducir de forma remota.';

  @override
  String get billingCurrentPlan => 'Plan actual';

  @override
  String get billingNoSubscription => 'No requiere suscripción';

  @override
  String get billingFreeDescription =>
      'Para usar sin necesidad de suscripción.';

  @override
  String get billingChoosePlan => 'Elija su plan';

  @override
  String get billingPricePending => 'Precio no disponible';

  @override
  String billingMonthlyTraffic(String amount) {
    return '$amount GB al mes';
  }

  @override
  String billingMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miembros de la familia',
      one: '1 miembro de la familia',
    );
    return '$_temp0';
  }

  @override
  String billingSpeed(String amount) {
    return 'Hasta $amount MB/s';
  }

  @override
  String get usageTitle => 'Consumo';

  @override
  String usageAmount(String amount) {
    return '$amount GB';
  }

  @override
  String usageTotal(String amount) {
    return 'de $amount GB en este ciclo';
  }

  @override
  String usageUsed(String amount) {
    return '$amount GB usados';
  }

  @override
  String get usageExhausted => 'Límite alcanzado';

  @override
  String usageProgress(String used, String total) {
    return 'Se han usado $used GB de $total GB.';
  }

  @override
  String usageRenews(String date) {
    return 'El cupo se restablece el $date';
  }

  @override
  String usageEnds(String date) {
    return 'El ciclo actual termina el $date';
  }

  @override
  String get usageViewPlans => 'Planes';

  @override
  String get usageScope =>
      'Solo las transferencias a través del Relay oficial descuentan de este cupo. Las conexiones locales y su propio Relay no lo consumen.';

  @override
  String get usageNotEnabled =>
      'El seguimiento del consumo aún no está disponible. Su cupo restante aparecerá aquí cuando se active.';

  @override
  String get plAudioCdRequired =>
      'Los archivos CDA apuntan a un CD de audio. Abra la pista desde una unidad óptica de Windows con el disco original insertado.';

  @override
  String get plProtectedAudioUnsupported =>
      'Este audio está cifrado. No se admite la reproducción de Audible/AAX protegido; elija un archivo de audio autorizado sin cifrar.';

  @override
  String get tvSettingsDescription =>
      'Ajuste la reproducción, los subtítulos, la apariencia y el uso compartido.\nAbra un ajuste para ver más opciones.';

  @override
  String get videoCacheTitle => 'Caché de vídeo';

  @override
  String get videoCacheDescription =>
      'Guarda en este dispositivo los índices de vídeo, el vídeo visto recientemente y los fragmentos precargados. Se conserva al cerrar o reiniciar la aplicación.';

  @override
  String get videoCacheSize => 'Límite de la caché';

  @override
  String get videoCacheLimitDescription =>
      'Cuando se llena la caché, se borran automáticamente los datos de vídeo que llevan más tiempo sin usarse.';

  @override
  String get videoCacheUsed => 'Datos en caché';

  @override
  String get videoCacheClear => 'Borrar caché de vídeo';

  @override
  String get videoCacheClearTitle => '¿Borrar la caché de vídeo?';

  @override
  String get videoCacheClearDescription =>
      'Borra los índices y fragmentos de vídeo en caché. Se conservan los vídeos originales y el historial de reproducción. Los vídeos en reproducción pueden volver a cargar el búfer brevemente.';

  @override
  String get videoCacheCleared => 'Caché de vídeo borrada.';

  @override
  String get videoCacheClearFailed =>
      'No se pudo borrar la caché de vídeo. Inténtelo de nuevo.';

  @override
  String get videoCacheDisabled => 'Desactivado';

  @override
  String get videoCacheUnavailable => 'No disponible';

  @override
  String get videoCacheAuto => 'Automático (recomendado)';

  @override
  String get videoCacheAutoDescription =>
      'Se adapta al espacio libre del dispositivo. Cuando se llena la caché, se borran automáticamente los datos de vídeo que llevan más tiempo sin usarse.';

  @override
  String get videoCacheFree => 'Espacio libre en el dispositivo';

  @override
  String get videoCacheActiveLimit => 'Límite vigente';

  @override
  String get videoCacheLowSpace =>
      'Queda poco espacio en el dispositivo, así que la caché se ha reducido automáticamente.';

  @override
  String get videoCachePaused =>
      'Queda poco espacio en el dispositivo, así que la caché está en pausa. La reproducción no se ve afectada.';

  @override
  String get plInfoDynamicRange => 'Rango dinámico de la fuente';

  @override
  String get plInfoVideoOutput => 'Salida de pantalla';

  @override
  String get plInfoRenderer => 'Renderizador de vídeo';

  @override
  String aiViewOn(String platform) {
    return 'Ver en $platform';
  }

  @override
  String aiViewOnPhone(String platform) {
    return 'Ver en $platform con el teléfono';
  }

  @override
  String aiViews(String count) {
    return '$count visualizaciones';
  }

  @override
  String get aiInLibrary => 'En tu biblioteca';

  @override
  String get aiJustOpened => 'Abierto hace un momento';

  @override
  String get aiDownload => 'Descargar';

  @override
  String aiDownloadFrom(String platform) {
    return 'De $platform';
  }

  @override
  String get aiDownloadQuality => 'Calidad';

  @override
  String get aiDownloadRecommended =>
      'Recomendada, adecuada para la mayoría de las pantallas';

  @override
  String get aiDownloadSharper => 'Imagen más nítida, archivo más grande';

  @override
  String get aiDownloadSmall => 'Archivo pequeño';

  @override
  String get aiDownloadSmallest => 'Archivo más pequeño';

  @override
  String get aiDownloadNoRoom =>
      'Demasiado grande para el servicio de descarga';

  @override
  String get aiDownloadSubtitles => 'Subtítulos';

  @override
  String get aiDownloadNoSubtitles => 'Ninguno';

  @override
  String get aiDownloadSaveTo => 'Se guarda en';

  @override
  String aiDownloadInSource(String source) {
    return 'Origen «$source»';
  }

  @override
  String get aiDownloadServiceDecides => 'Lo decide el servicio de descarga';

  @override
  String get aiDownloadAfterwards => 'Al terminar';

  @override
  String get aiDownloadPlaysAfterwards => 'Se puede reproducir aquí';

  @override
  String get aiDownloadPlaysIfReachable =>
      'Se reproduce si la app puede acceder al archivo';

  @override
  String get aiDownloadNote =>
      'El servicio de descarga obtiene y guarda el archivo por su cuenta, sin ocupar espacio en este dispositivo.';

  @override
  String get aiDownloadStart => 'Que lo descargue el servicio';

  @override
  String aiDownloadStartSize(String size) {
    return 'Que lo descargue el servicio · unos $size';
  }

  @override
  String get aiDownloadTv => 'Que lo descargue el servicio y verlo en la tele';

  @override
  String aiDownloadRequest(String title) {
    return 'Descargar «$title»';
  }

  @override
  String aiDownloadRequestQuality(String title, String quality) {
    return 'Descargar «$title» en $quality';
  }

  @override
  String get aiDownloadHandedOver => 'Ya lo tiene el servicio de descarga.';

  @override
  String get aiDownloadQueued => 'En cola en el servicio de descarga';

  @override
  String get aiDownloadRunning => 'El servicio está descargando';

  @override
  String aiDownloadRunningPercent(String percent) {
    return 'El servicio está descargando: $percent';
  }

  @override
  String get aiDownloadFinishing => 'Casi listo, preparando el archivo';

  @override
  String aiDownloadSince(String time) {
    return 'Inicio: $time';
  }

  @override
  String get aiDownloadKeepsGoing =>
      'La descarga sigue en el servicio aunque cierres la app.';

  @override
  String get aiDownloadCancel => 'Cancelar descarga';

  @override
  String get aiDownloadCannotCancel =>
      'Para detenerla, ve al servicio de descarga.';

  @override
  String get aiDownloadUnreachable =>
      'El servicio de descarga no responde. La app lo intentará de nuevo en breve.';

  @override
  String get aiDownloadSearching => 'Descargado, buscando el archivo';

  @override
  String get aiDownloadReady => 'Listo para reproducir';

  @override
  String get aiDownloadMissing =>
      'Descargado, pero aún no se puede reproducir aquí';

  @override
  String get aiDownloadMissingHelp =>
      'El archivo está en el servicio de descarga y no aparece en tus orígenes. Añade su carpeta como origen para reproducirlo aquí.';

  @override
  String get aiDownloadMissingTvHelp =>
      'El archivo está en el servicio de descarga y no aparece en tus orígenes. Añade su carpeta como origen en OpenPlayX desde un teléfono u ordenador.';

  @override
  String get aiDownloadAddSource => 'Añadir origen';

  @override
  String get aiDownloadSearchAgain => 'Buscar de nuevo';

  @override
  String get aiDownloadFailed => 'La descarga ha fallado';

  @override
  String aiDownloadFailedHelp(String platform) {
    return 'El servicio no pudo obtener el vídeo de $platform. Puedes intentarlo más tarde.';
  }

  @override
  String get aiDownloadNoSpace => 'Al servicio de descarga le falta espacio';

  @override
  String get aiDownloadNoSpaceHelp =>
      'Elige una calidad menor o libera espacio en el servicio.';

  @override
  String aiDownloadUseQuality(String quality, String size) {
    return 'Usar $quality · unos $size';
  }

  @override
  String get aiDownloadOtherQuality => 'Otra calidad';

  @override
  String get aiDownloadCancelled => 'Cancelada';

  @override
  String get aiDownloadCancelledHelp =>
      'El servicio de descarga la ha detenido.';

  @override
  String get aiDownloadInterrupted => 'Interrumpida';

  @override
  String get aiDownloadInterruptedHelp =>
      'El servicio se reinició o eliminó esta descarga. Vuelve a empezarla.';

  @override
  String get aiDownloadAgain => 'Descargar de nuevo';

  @override
  String get aiDownloadLive =>
      'El servicio no puede descargar emisiones en directo.';

  @override
  String get aiDownloadPlaylist =>
      'Es una lista de reproducción. Elige uno de sus vídeos.';

  @override
  String get aiDownloadTooLong =>
      'El vídeo es más largo de lo que permite el servicio.';

  @override
  String get aiDownloadTooLarge =>
      'El archivo es más grande de lo que permite el servicio.';

  @override
  String get aiDownloadUnsupported => 'El servicio no admite este vídeo.';

  @override
  String get aiDownloadBusy =>
      'El servicio está lleno. Inténtalo cuando termine una descarga.';

  @override
  String get aiDownloadServiceGone =>
      'Este servicio de descarga ya no está conectado.';

  @override
  String get aiDownloadNoService =>
      'No hay ningún servicio de descarga disponible';

  @override
  String get aiDownloadNoServiceHelp =>
      'Conecta uno para descargar vídeos de forma remota.';

  @override
  String get aiDownloadNoServiceTvHelp =>
      'Conecta uno en OpenPlayX desde un teléfono u ordenador para descargar vídeos y verlos en la tele.';

  @override
  String get aiDownloadConnect => 'Conectar';

  @override
  String get aiDownloadNeedsAuth =>
      'El servicio de descarga necesita autorización';

  @override
  String get aiDownloadNeedsAuthHelp => 'Autorízalo y vuelve a descargar.';

  @override
  String get aiDownloadAuthorize => 'Autorizar';

  @override
  String get aiDownloadServiceOffline =>
      'No se puede acceder al servicio de descarga';

  @override
  String get aiDownloadServiceOfflineHelp =>
      'Puede que esté apagado o que este dispositivo no esté en su red.';

  @override
  String get aiDownloadTasks => 'Descargas remotas';

  @override
  String get aiDownloadTasksEmpty => 'Aún no hay descargas remotas';

  @override
  String get aiDownloadTasksActive => 'En curso';

  @override
  String get aiDownloadTasksEnded => 'Finalizadas';

  @override
  String get aiResultPages => 'Fuentes';

  @override
  String get aiResultFiles => 'Archivos en tus fuentes';

  @override
  String get aiResultVideos => 'Vídeos en internet';

  @override
  String aiSourceNoAnswer(String source) {
    return '«$source» no respondió. Puede que falten resultados.';
  }

  @override
  String get aiRetrySource => 'Reintentar esta fuente';

  @override
  String get aiWebQuotaReached =>
      'Se han agotado las búsquedas web de hoy. Podrás volver a buscar mañana.';

  @override
  String get aiTryAnother => 'Prueba de otra forma:';

  @override
  String get aiSuggestWeb =>
      'Busca algunos cortometrajes de código abierto en internet';

  @override
  String aiVersionProgress(int position, int duration) {
    return 'Vistos $position de $duration min';
  }

  @override
  String aiToolCallsSummary(int count) {
    return 'Llamadas a herramientas · $count';
  }

  @override
  String get aiReasoningDetails => 'Razonamiento';

  @override
  String get deviceEnrollmentTitle => 'Configurar este dispositivo';

  @override
  String deviceEnrollmentCount(int used, int limit) {
    return 'Dispositivos: $used/$limit';
  }

  @override
  String get deviceEnrollmentFull =>
      'Se ha alcanzado el límite de dispositivos. Seleccione uno para cerrar su sesión y reemplazarlo por este.';

  @override
  String get deviceEnrollmentAvailable =>
      'Puede continuar en este dispositivo o seleccionar uno antiguo para reemplazarlo.';

  @override
  String get deviceEnrollmentReplace =>
      'Reemplazar el dispositivo seleccionado y continuar';

  @override
  String get deviceEnrollmentContinue => 'Continuar en este dispositivo';

  @override
  String get deviceEnrollmentConfirm =>
      'Se cerrará la sesión del dispositivo seleccionado y perderá el acceso. Su historial de visualización se conserva, y este dispositivo usará su grupo de visualización.';

  @override
  String get deviceEnrollmentAuthRequired =>
      'Vuelva a iniciar sesión con una cuenta de administrador del espacio para gestionar los dispositivos.';

  @override
  String get deviceEnrollmentRefresh => 'Actualizar dispositivos';

  @override
  String get spaceAutomaticSync => 'La sincronización automática está activada';

  @override
  String get spaceAutomaticSyncHint =>
      'Los cambios se sincronizan automáticamente en segundo plano.';

  @override
  String get spaceSyncWaiting => 'Esperando para sincronizar';

  @override
  String get spaceSyncWorking => 'Sincronizando';

  @override
  String get pairingDeviceHeading => 'Añadir un dispositivo de reproducción';

  @override
  String get pairingDevicePrepare =>
      'En el dispositivo nuevo, elija Unirse a un espacio existente y deje el código QR en pantalla.';

  @override
  String get pairingDeviceReview =>
      'Compruebe el nombre del dispositivo y elija su grupo de visualización. Solo se unirá cuando usted lo confirme.';

  @override
  String get pairingConnectorHeading => 'Conecte sus servicios multimedia';

  @override
  String get pairingConnectorPrepare =>
      'En el gestor de Connector, abra Ajustes → Vinculación con el espacio → Crear código de vinculación. Deje el código en pantalla.';

  @override
  String get pairingConnectorReview =>
      'Compruebe el nombre del Connector antes de confirmar. Los servicios multimedia que publica estarán entonces disponibles para este espacio.';

  @override
  String get pairingPrepare => 'Prepare el otro dispositivo';

  @override
  String get pairingConfirm => 'Revise antes de confirmar';

  @override
  String get pairingManual => 'Introducir un código de vinculación';

  @override
  String get pairingCodeHint =>
      'Introduzca el código de 10 caracteres que muestra el otro dispositivo o pegue su enlace de vinculación. El otro dispositivo indica cuánto tiempo es válido; si caduca, genere allí un código nuevo.';

  @override
  String get pairingReview => 'Siguiente: revisar los datos';

  @override
  String get pairingScanHint =>
      'Escanee el código QR del otro dispositivo. Podrá revisar los datos antes de añadir nada.';

  @override
  String get billingPrivacyPolicy => 'Política de privacidad';

  @override
  String get billingTermsOfUse => 'Términos de uso';

  @override
  String get accountDeleteTitle => 'Eliminar cuenta';

  @override
  String get accountDeleteDescription =>
      'Elimina permanentemente su cuenta y cierra la sesión en todos los dispositivos.';

  @override
  String get accountDeleteConfirmBody =>
      'Su cuenta de OpenPlayX se eliminará permanentemente y se cerrará la sesión en todos los dispositivos. Si tiene una suscripción activa, cancélela por separado en App Store, Google Play o el sitio web donde la contrató.';

  @override
  String get accountDeleteConfirmAction => 'Eliminar de forma permanente';

  @override
  String get accountDeleteSignInAgain =>
      'Para proteger su cuenta, vuelva a iniciar sesión en ella. Se eliminará justo después de iniciar sesión.';

  @override
  String get spacePasswordTitle => 'Contraseña del espacio';

  @override
  String get spacePasswordSetup => 'Configurar la contraseña del espacio';

  @override
  String get spacePasswordUnlock => 'Desbloquear el espacio';

  @override
  String get spacePasswordChange => 'Cambiar la contraseña del espacio';

  @override
  String get spacePasswordHint =>
      'Opcional. Use al menos 12 caracteres para desbloquear en dispositivos nuevos las credenciales de servicio guardadas compatibles. La contraseña del espacio no se envía al servidor.';

  @override
  String get spacePasswordUnlockHint =>
      'Introduzca una vez la contraseña del espacio para desbloquear las contraseñas de servicio guardadas en este dispositivo.';

  @override
  String get spacePasswordConfirm => 'Confirmar la contraseña del espacio';

  @override
  String get spacePasswordPrevious => 'Contraseña actual del espacio';

  @override
  String get spacePasswordInvalid =>
      'La contraseña es incorrecta o la copia de seguridad cifrada ha cambiado. Inténtelo de nuevo.';

  @override
  String get spacePasswordLength =>
      'Use al menos 12 caracteres y no más de 1024 bytes (UTF-8).';

  @override
  String get spacePasswordMismatch => 'Las contraseñas no coinciden.';

  @override
  String get spacePasswordForgot => 'He olvidado la contraseña del espacio';

  @override
  String get spacePasswordReset => 'Restablecer la contraseña del espacio';

  @override
  String get spacePasswordResetWarning =>
      'Al restablecerla se reemplaza la clave de cifrado. Tendrá que volver a introducir las credenciales de servicio cifradas guardadas; la biblioteca y el historial de visualización se conservan. Debe volver a iniciar sesión en la cuenta de correo electrónico vinculada.';

  @override
  String get spacePasswordLegacyMissing =>
      'Este dispositivo no tiene la clave de cifrado existente. Obtenga acceso desde un dispositivo existente, o restablézcala con su cuenta de correo electrónico vinculada y vuelva a introducir las credenciales de servicio.';

  @override
  String get spacePasswordFailed =>
      'Compruebe la conexión e inténtelo de nuevo. Si otro dispositivo ha cambiado la contraseña, vuelva a abrir esta página.';

  @override
  String get spacePasswordRemember =>
      'Recuerde esta contraseña. No hay una clave de recuperación aparte. Si ningún dispositivo puede desbloquear el espacio, puede restablecerla con una cuenta de correo electrónico vinculada, pero habrá que volver a introducir las credenciales de servicio guardadas.';

  @override
  String get spacePasswordSpaceId => 'ID del espacio';

  @override
  String get spacePasswordRecoverHint =>
      'Si vinculó un correo electrónico, inicie sesión con él. Si no, introduzca el ID del espacio y la contraseña del espacio. El ID del espacio está en Ajustes del espacio.';

  @override
  String get spacePasswordLegacyRecovery => 'Clave de recuperación antigua';

  @override
  String get spacePasswordSkip => 'Ahora no';

  @override
  String get spacePasswordSkipHint =>
      'Los dispositivos nuevos necesitan una contraseña o un token para cada servicio. Este dispositivo puede recordarlos.';

  @override
  String get extLocalToken => 'Token en este dispositivo';

  @override
  String get extLocalTokenHint =>
      'Este token permanece en este dispositivo. Puede usar el servicio sin la contraseña del espacio.';

  @override
  String get spacePasswordAnonymousSkipHint =>
      'Sin un correo electrónico vinculado ni una contraseña del espacio, si pierde todos los dispositivos unidos no podrá recuperar este espacio. Puede vincular un correo más adelante en Ajustes del espacio.';

  @override
  String get sourceAuthentication => 'Autenticación';

  @override
  String get sourceAccountAndPassword => 'Usuario y contraseña';

  @override
  String sourceReuseSignInTitle(String host) {
    return '¿Usar el inicio de sesión guardado en $host?';
  }

  @override
  String get sourceReuseSignInHelp =>
      'La dirección lleva a otro host o ha cambiado el modo de conexión. Si sigue siendo su propio servidor, puede mantener el inicio de sesión actual. Si no está seguro, vuelva a introducir la contraseña.';

  @override
  String get sourceReuseSignInUse => 'Mantener la sesión';

  @override
  String get sourceReuseSignInAgain => 'Introducir contraseña';

  @override
  String get errPasswordForNewAddress =>
      'Ningún inicio de sesión guardado sirve en esta dirección. Introduzca la contraseña y vuelva a conectar.';

  @override
  String get sourceGuestAccess => 'Acceso de invitado';

  @override
  String get sourceAddressDnsFailed =>
      'No se pudo resolver el nombre de host. Revisa cómo está escrito o usa la dirección IP del servidor.';

  @override
  String get sourceAddressProtocolMismatch =>
      'Esta dirección no respondió como el tipo de fuente seleccionado. Revisa la dirección y el puerto.';

  @override
  String get sourceSftpFingerprint =>
      'Huella de la clave de host SSH (opcional)';

  @override
  String get sourceSftpFingerprintInvalid =>
      'Introduce una huella SHA256 de la clave de host en formato OpenSSH.';

  @override
  String get sourceSftpFingerprintMismatch =>
      'La clave de host SSH no coincide con la huella configurada. Verifica la identidad del servidor.';

  @override
  String get flowNext => 'Continuar';

  @override
  String get flowDetails => 'Más información';

  @override
  String get flowEmailTitle => '¿Cuál es su correo electrónico?';

  @override
  String get flowEmailHint =>
      'Le enviaremos un código de verificación por correo electrónico.';

  @override
  String get flowCodeTitle => 'Revise su correo electrónico';

  @override
  String get flowAccountTitle => 'Elija una contraseña de inicio de sesión';

  @override
  String get flowAccountHint =>
      'Al menos 12 caracteres, para iniciar sesión en su cuenta.';

  @override
  String get flowSyncTitle => '¿Sincronizar sus contraseñas de servicio?';

  @override
  String get flowSyncHint =>
      'Sirve para recuperar este espacio y desbloquear las credenciales de servicio guardadas en dispositivos nuevos; es distinta de la contraseña de inicio de sesión de su correo electrónico.';

  @override
  String get flowEnableSync => 'Activar la sincronización de contraseñas';

  @override
  String get flowNewTitle => 'Elija una contraseña del espacio';

  @override
  String get flowNewHint =>
      'Al menos 12 caracteres. Sirve para recuperar el espacio en dispositivos nuevos; es distinta de la contraseña de inicio de sesión de su correo electrónico.';

  @override
  String get flowConfirmTitle => 'Introdúzcala otra vez';

  @override
  String get flowConfirmHint =>
      'Vuelva a introducir la nueva contraseña del espacio.';

  @override
  String get flowUnlockTitle => 'Desbloquear contraseñas de servicio guardadas';

  @override
  String get flowUnlockHint =>
      'Solo tiene que desbloquear una vez en este dispositivo.';

  @override
  String get flowCurrentTitle => 'Introduzca la contraseña actual del espacio';

  @override
  String get flowCurrentHint =>
      'Verifíquela y luego elija una contraseña nueva.';

  @override
  String get flowResetTitle =>
      '¿Empezar de nuevo la sincronización de contraseñas?';

  @override
  String get flowResetHint =>
      'Tendrá que volver a introducir las contraseñas de los servicios. Su biblioteca y su historial de visualización se conservan.';

  @override
  String get flowResetContinue => 'Continuar y verificar la cuenta';

  @override
  String get flowResetVerify => 'Verifique su cuenta de correo electrónico';

  @override
  String get flowResetVerifyHint =>
      'Introduzca la contraseña de inicio de sesión de su cuenta.';

  @override
  String get flowSpaceIdTitle => 'Introduzca el ID del espacio';

  @override
  String get flowSpaceIdHint =>
      'Lo encontrará en Ajustes del espacio en su dispositivo original.';

  @override
  String get flowPasswordSaved => 'Sincronización de contraseñas activada';

  @override
  String get flowPasswordChanged => 'Contraseña del espacio cambiada';

  @override
  String get flowPasswordReset => 'Contraseña del espacio restablecida';

  @override
  String get flowPasswordUnlocked => 'Este dispositivo está desbloqueado';

  @override
  String get flowAnonymousWarning =>
      'Si omite la contraseña, conserve un dispositivo unido. Sin correo electrónico ni contraseña, si pierde todos los dispositivos no podrá recuperar este espacio.';

  @override
  String get flowNotNow => 'Ahora no';

  @override
  String flowStep(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String get flowSyncOff => 'Sincronización de contraseñas desactivada';

  @override
  String get flowSyncOn => 'Sincronización de contraseñas activada';

  @override
  String get flowDeviceLocked => 'Pendiente de desbloquear en este dispositivo';

  @override
  String get spaceHomeIdentity => 'Mi espacio';

  @override
  String get spaceHomeDaily => 'Usar en sus dispositivos';

  @override
  String get spaceHomeManage => 'Gestionar el espacio';

  @override
  String get spaceHomeDevicesHint => 'Ver los dispositivos de este espacio';

  @override
  String get spaceHomeMediaHint =>
      'Elija las fuentes multimedia que desea compartir y explore el contenido compartido';

  @override
  String get spaceHomeRemoteHint =>
      'Gestione los Connectors del hogar, los servicios compartidos y el consumo de Relay';

  @override
  String get spaceHomeAccountHint =>
      'Gestione el correo electrónico y el inicio de sesión';

  @override
  String get spaceRemotePurpose =>
      'Acceda a los servicios de su hogar desde fuera';

  @override
  String get spaceRemoteHint =>
      'Vincule el Connector de su hogar y luego use los servicios que publica.';

  @override
  String get spaceConnectorMeaning =>
      'Connector se conecta a los servicios de su hogar';

  @override
  String get spaceConnectorMeaningHint =>
      'Conecta a este espacio servicios del hogar como su NAS.';

  @override
  String get spaceRelayMeaning => 'Relay proporciona la ruta remota';

  @override
  String get spaceRelayMeaningHint =>
      'Reenvía las conexiones entre la aplicación y Connector; el nodo se selecciona automáticamente.';

  @override
  String get spaceRemoteEmpty =>
      'Todavía no hay ningún dispositivo del hogar conectado';

  @override
  String get spaceRemoteEmptyHint =>
      'Siga los pasos de abajo para instalar y vincular Connector en el ordenador o NAS de su hogar.';

  @override
  String get spaceDiagramPhone => 'Su teléfono';

  @override
  String get spaceDiagramForward => 'Reenvío remoto';

  @override
  String get spaceDiagramHome => 'En casa';

  @override
  String get spaceDiagramConnect => 'Conecta servicios';

  @override
  String get spaceDiagramServices => 'Servicios del hogar';

  @override
  String get spaceDiagramAutomatic =>
      'El nodo Relay se selecciona automáticamente';

  @override
  String get spaceDiagramAccessible =>
      'Acceso remoto: la aplicación del teléfono se conecta a través de Relay al Connector de su hogar para acceder a archivos o usar servicios de descarga. El nodo Relay se selecciona automáticamente.';

  @override
  String get spaceDiagramExamples => 'Archivos / Multimedia / Descargas';

  @override
  String get spaceConnectorDownload => 'Descargar e instalar Connector';

  @override
  String get spaceConnectorDownloadStep => '1. Descargar e instalar Connector';

  @override
  String get spaceConnectorBindStep => '2. Vincular a este espacio';

  @override
  String get spaceConnectorDownloadFailed =>
      'No se pudo abrir la página de descarga. Inténtelo de nuevo.';

  @override
  String get spaceConnectorAdd => 'Añadir Connector';

  @override
  String get spaceAddDeviceHint =>
      'Escanee el código QR que muestra el dispositivo nuevo.';

  @override
  String get spaceReviewDevice => 'Revisar dispositivo';

  @override
  String get spaceDeviceGroupQuestion =>
      '¿Qué grupo debe usar este dispositivo?';

  @override
  String get spaceDeviceNewGroup => 'Crear un grupo de visualización';

  @override
  String get spaceDeviceConfirm => 'Confirmar y añadir dispositivo';

  @override
  String get spaceDeviceApproved =>
      'Dispositivo aprobado. Se unirá automáticamente.';

  @override
  String get syncSpaceJoining =>
      'Aprobación recibida. Configurando este dispositivo…';

  @override
  String get spacePairingUnavailable =>
      'Esta solicitud ya no está disponible. Obtenga un código nuevo en el dispositivo nuevo.';

  @override
  String get spacePairingKeyMismatch =>
      'El código QR y la solicitud no coinciden. Obtenga un código nuevo en el dispositivo nuevo.';

  @override
  String get spaceRemoteStatusUnavailable =>
      'No se pudo cargar el estado de Connector';

  @override
  String get spaceRemoteNoPublishedServices => 'No hay servicios activos';

  @override
  String get spaceRemoteServicesPublished => 'Servicios del hogar publicados';

  @override
  String get spaceRemotePublishedHint =>
      'Pruebe un servicio publicado desde otra red para comprobar el acceso remoto.';

  @override
  String get spaceRemoteSetupTitle => 'Configurar un Connector';

  @override
  String get spaceRemoteInstallStepHint =>
      'Instale e inicie Connector en un dispositivo de su hogar que esté siempre encendido.';

  @override
  String get spaceRemoteBindStepHint =>
      'Escanee el código QR o introduzca el código de vinculación que muestra Connector.';

  @override
  String get spaceRemotePublishStep => '3. Publicar un servicio';

  @override
  String get spaceRemotePublishStepHint =>
      'En el gestor de Connector, añada y active los servicios que desea compartir. Después, actualice esta página.';

  @override
  String get spaceRemoteHowItWorks => 'Cómo funciona el acceso remoto';

  @override
  String get spaceRemoteMediaAccess => 'Acceso al contenido';

  @override
  String get spaceRemoteMediaAccessHint =>
      'Reproduzca desde su biblioteca como siempre. OpenPlayX usa una conexión directa cuando está disponible y Relay para las fuentes publicadas cuando es necesario.';

  @override
  String get spaceRemoteServiceAccess => 'Acceso a API / MCP';

  @override
  String get spaceRemoteServiceAccessHint =>
      'Abra un servicio MCP publicado en Ajustes → Complementos → Extensiones MCP para comprobar su conexión.';

  @override
  String get spaceRemoteOtherServices => 'Otros servicios publicados';

  @override
  String get spaceRemoteConnectorStatus => 'Estado de Connector';

  @override
  String get spaceRemoteNoRelayReport =>
      'Aún no se ha notificado ninguna conexión de Relay.';

  @override
  String spaceRemoteLastRelayReport(String time) {
    return 'Último informe de Relay: $time';
  }

  @override
  String get diagTitle => 'Diagnóstico';

  @override
  String get diagHealth => 'Estado del sistema';

  @override
  String get diagChecking => 'Comprobando…';

  @override
  String diagIssues(int count) {
    return 'Elementos que requieren atención: $count';
  }

  @override
  String get diagNoIssues =>
      'No hay problemas en las comprobaciones verificadas';

  @override
  String get diagNoVerifiedIssues => 'Esperando resultados verificados';

  @override
  String diagLastChecked(String time) {
    return 'Comprobado: $time';
  }

  @override
  String diagLastSync(String time) {
    return 'Último intento de sincronización: $time';
  }

  @override
  String get diagPlaybackIssue => 'Reproducción y acceso';

  @override
  String get diagSources => 'Fuentes multimedia';

  @override
  String get diagSync => 'Sincronización del espacio';

  @override
  String get diagPlayerStorage => 'Reproductor y almacenamiento';

  @override
  String get diagExternal => 'IA y servicios externos';

  @override
  String get diagHealthy => 'Normal';

  @override
  String get diagAttention => 'Necesita atención';

  @override
  String get diagUnavailable => 'No disponible';

  @override
  String get diagUnconfigured => 'Sin configurar';

  @override
  String get diagUnknown => 'Desconocido';

  @override
  String get diagRecorded =>
      'Según el último estado disponible para este dispositivo.';

  @override
  String get diagUnchecked => 'El último estado no se ha verificado.';

  @override
  String get diagTimeout =>
      'Se agotó el tiempo de la comprobación. Inténtelo de nuevo o revise los ajustes de conexión.';

  @override
  String get diagCheckFailed => 'La comprobación no pudo confirmar la causa.';

  @override
  String get diagAccessDenied =>
      'Acceso denegado. Revise los permisos de la fuente o vuelva a iniciar sesión.';

  @override
  String get diagFileMissing => 'No se encontró el contenido solicitado.';

  @override
  String get diagNoRoute =>
      'La ruta de conexión solicitada no está disponible.';

  @override
  String get diagSyncPending =>
      'Este dispositivo tiene cambios pendientes de sincronizar.';

  @override
  String get diagSyncFailed => 'La última sincronización notificó un problema.';

  @override
  String get diagSpaceKey =>
      'Desbloquee el espacio en este dispositivo para sincronizar los datos protegidos.';

  @override
  String get diagProfile =>
      'No se pudo cargar el perfil de Relay o ha caducado.';

  @override
  String get diagRelayConfigured =>
      'Hay una ruta de Relay configurada. No se ha verificado si es accesible ahora.';

  @override
  String get diagPaymentIssue => 'La suscripción notificó un problema de pago.';

  @override
  String get diagLowDisk =>
      'Queda poco almacenamiento disponible en el dispositivo.';

  @override
  String get diagUnknownDisk =>
      'La reproducción es compatible. No se puede consultar la capacidad de almacenamiento de este dispositivo.';

  @override
  String get diagUnsupportedPlayer =>
      'Este dispositivo no tiene un motor de reproducción compatible.';

  @override
  String get diagFolderReachable =>
      'Se pudo listar la carpeta de la fuente con su acceso actual.';

  @override
  String diagConfiguredCount(int count) {
    return 'Configurados: $count';
  }

  @override
  String diagPending(int count) {
    return 'Cambios pendientes: $count';
  }

  @override
  String diagDisk(String amount) {
    return 'Disponible en este dispositivo: $amount GB';
  }

  @override
  String diagQuota(String amount) {
    return 'Cupo de Relay restante: $amount GB';
  }

  @override
  String get diagSourceHint =>
      'Se pueden comprobar las carpetas de las fuentes directas compatibles. Las fuentes remotas y en la nube usan su último estado registrado.';

  @override
  String get diagCheckFolder => 'Verificar';

  @override
  String get diagRetrySync => 'Reintentar sincronización';

  @override
  String get diagOpenSettings => 'Abrir ajustes relacionados';

  @override
  String get diagTechnical => 'Detalles técnicos';

  @override
  String get diagReport => 'Informe y comentarios';

  @override
  String get diagReportHint =>
      'Previsualice, copie o adjunte un informe de diagnóstico.';

  @override
  String get diagReportPreview => 'Previsualizar informe';

  @override
  String get diagPrivacy =>
      'El informe incluye los resultados de las comprobaciones y sus horas. No incluye nombres de fuentes, rutas, direcciones, credenciales ni contenido multimedia.';

  @override
  String get diagEnvironment =>
      'Incluir versiones de la aplicación y del sistema';

  @override
  String get diagSaveReport => 'Guardar informe JSON';

  @override
  String get diagExportFailed =>
      'No se pudo exportar el informe. Inténtelo de nuevo.';

  @override
  String get diagFeedbackPrivacy =>
      'Al elegir Enviar, OpenPlayX envía su mensaje y el informe seleccionado. No incluya datos privados en el mensaje.';

  @override
  String get diagReproSteps => 'Pasos para reproducir el problema (opcional)';

  @override
  String get diagAttach => 'Adjuntar informe de diagnóstico';

  @override
  String diagLastObserved(String time) {
    return 'Último informe de Relay: $time';
  }

  @override
  String get diagConnectorReported =>
      'Un Connector notificó un nodo Relay. No se ha verificado si es accesible ahora.';

  @override
  String get diagRecheckMedia => 'Volver a comprobar este contenido';

  @override
  String get diagRetryPlayback => 'Volver y reintentar la reproducción';

  @override
  String get diagMediaAccess => 'Acceso a archivos';

  @override
  String get diagDirectPath => 'Ruta directa';

  @override
  String get diagRelayPath => 'Ruta de Relay';

  @override
  String get diagDecoder => 'Decodificación';

  @override
  String get diagFileReachable =>
      'La fuente mostró este elemento o el dispositivo abrió el archivo local.';

  @override
  String get diagDirectReachable =>
      'El endpoint directo respondió con su identidad vinculada.';

  @override
  String get diagDirectUnavailable =>
      'No se pudo verificar el endpoint directo desde este dispositivo.';

  @override
  String get diagRelayEntryReachable =>
      'La entrada de Relay superó la comprobación TLS. Falta verificar el acceso al contenido.';

  @override
  String get diagRelayEntryUnavailable =>
      'No se pudo acceder a la entrada de Relay o verificarla.';

  @override
  String get diagConnectorRecent =>
      'El Connector notificó recientemente su nodo Relay.';

  @override
  String get diagConnectorStale =>
      'Un Connector lleva un tiempo sin notificar su nodo Relay. Compruebe el servidor si la reproducción se ve afectada.';

  @override
  String get diagSyncConflict =>
      'Un cambio de configuración entra en conflicto con otro. Revíselo en Sincronización del espacio.';

  @override
  String get diagCodecUnverified =>
      'La compatibilidad del códec solo se puede verificar abriendo el contenido en el reproductor.';

  @override
  String get diagCompatibilityTried =>
      'El reproductor ya ha probado un segundo motor de decodificación.';

  @override
  String get diagProtectedMedia =>
      'Este contenido requiere un disco de audio o usa una protección anticopia no admitida.';

  @override
  String get diagExternalVerified =>
      'El directorio de modelos o la lista de herramientas confirmó la función configurada.';

  @override
  String get diagExternalIncompatible =>
      'El servicio respondió, pero su directorio de modelos o su lista de herramientas no coincide con la configuración.';

  @override
  String get diagNetworkUnavailable =>
      'No se pudo acceder a la fuente con la conexión actual.';

  @override
  String get diagCodecs => 'Códecs detectados';

  @override
  String get diagCodecIdentified =>
      'Los metadatos del archivo identificaron estos códecs. El motor de reproducción todavía debe verificar la decodificación.';

  @override
  String get remotePlatformForgotPassword => '¿Ha olvidado la contraseña?';

  @override
  String get remotePlatformForgotPasswordHelp =>
      'Aún no se puede restablecer la contraseña desde la aplicación. Si vinculó Google o Apple, inicie sesión con ese proveedor. Para recuperar un espacio, también puede unirse desde otro dispositivo o usar la contraseña del espacio o la clave de recuperación.';

  @override
  String get remotePlatformEmailAlreadyRegistered =>
      'Este correo electrónico ya está registrado. Puede ir directamente a iniciar sesión.';

  @override
  String get remotePlatformSwitchToLogin => 'Ir a iniciar sesión';

  @override
  String get syncFailureUnavailable =>
      'No se puede acceder al servicio de sincronización en este momento. Compruebe la red e inténtelo de nuevo. Los datos en caché se conservan en este dispositivo.';

  @override
  String get syncFailureNetwork =>
      'La conexión de red falló durante la sincronización. Compruebe la red e inténtelo de nuevo.';

  @override
  String get syncFailureStorageFull =>
      'El almacenamiento de este espacio está lleno, por lo que los cambios nuevos no se pueden sincronizar por ahora. Se conservan en este dispositivo y se sincronizarán automáticamente cuando haya capacidad.';

  @override
  String get syncFailureAuth =>
      'La sesión de sincronización ha caducado o debe verificarse. Inicie sesión o vuelva a verificar este dispositivo.';

  @override
  String get syncContinueLocal => 'Continuar con contenido local o en caché';

  @override
  String get spaceNotJoinedStatus => 'Sin unirse a un espacio';

  @override
  String get pairingApproveAdminRequired =>
      'Solo un administrador del espacio puede añadir dispositivos. Apruébelo desde un dispositivo administrador o pida ayuda al administrador del espacio.';

  @override
  String get pairingScanUnsupportedTv =>
      'No se pueden escanear códigos QR en televisores. Introduzca el código de vinculación manualmente abajo.';

  @override
  String get pairingScanUnsupportedPlatform =>
      'Esta plataforma no admite el escaneo de códigos QR. Introduzca el código de vinculación manualmente abajo.';

  @override
  String get pairingScanErrorPermission =>
      'Se ha denegado el permiso de la cámara. Permita el acceso a la cámara en los ajustes del sistema, elija una imagen con un código QR abajo o vuelva atrás para introducir el código de vinculación manualmente.';

  @override
  String get pairingScanErrorUnsupported =>
      'No se detectó ninguna cámara utilizable en este dispositivo o simulador. Elija una imagen con un código QR abajo o vuelva atrás para introducir el código de vinculación manualmente.';

  @override
  String get pairingScanBackToManual =>
      'Volver e introducir el código manualmente';

  @override
  String get syncCoverageSummaryAutoTitle => 'Se sincroniza automáticamente';

  @override
  String get syncCoverageSummaryAutoBody =>
      'Recursos compartidos de red y servidores multimedia (Jellyfin, Emby, Plex): ajustes de conexión, credenciales cifradas, catálogo de la biblioteca e historial de visualización dentro del mismo grupo de visualización.';

  @override
  String get syncCoverageSummaryReloginTitle =>
      'Iniciar sesión de nuevo en cada dispositivo';

  @override
  String get syncCoverageSummaryReloginBody =>
      'Las unidades en la nube sincronizan su cuenta y sus carpetas, pero la autorización de inicio de sesión es propia de cada dispositivo.';

  @override
  String get syncCoverageSummaryLocalTitle =>
      'Solo permanece en este dispositivo';

  @override
  String get syncCoverageSummaryLocalBody =>
      'Las carpetas y los archivos locales de este dispositivo nunca se suben ni se sincronizan.';

  @override
  String get syncCoverageDetailsTitle =>
      'Tabla completa de sincronización y detalles';

  @override
  String get syncSpaceRolesPending => 'Pendiente de confirmar al sincronizar';

  @override
  String get spaceRemotePlainIntro =>
      'Acceda a la biblioteca multimedia de su hogar y reprodúzcala cuando esté fuera. Siga los pasos de abajo para conectar su servidor doméstico.';

  @override
  String get spaceRemoteStepDone => 'Hecho';

  @override
  String get spaceRemoteStepPending => 'Pendiente';

  @override
  String get spaceRemoteBindDoneHint =>
      'Vinculado a este espacio. Puede vincular otro Connector si lo necesita.';

  @override
  String get removeSource => 'Quitar fuente';

  @override
  String removeSourceTitle(String name) {
    return '¿Quitar la fuente «$name»?';
  }

  @override
  String get removeSourceWillClearTitle => 'Se quita de OpenPlayX';

  @override
  String get removeSourceWillKeepTitle => 'Sus archivos no se tocan';

  @override
  String removeSourceClearConnectionItems(int fileSources) {
    String _temp0 = intl.Intl.pluralLogic(
      fileSources,
      locale: localeName,
      other:
          'Conexión e inicio de sesión guardados, y los registros de biblioteca de $fileSources carpetas.',
      one: 'Conexión e inicio de sesión guardados, y los registros de biblioteca de 1 carpeta.',
      zero: 'Conexión e inicio de sesión guardados.',
    );
    return '$_temp0';
  }

  @override
  String removeSourceActiveWorkNote(int playing, int running) {
    return 'Las reproducciones ($playing) y tareas ($running) en curso terminarán con normalidad.';
  }

  @override
  String removeSourceClearFileSourceItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Registros de biblioteca y progreso de visualización de $count elementos.',
      one: 'Registro de biblioteca y progreso de visualización de 1 elemento.',
      zero: 'Registros de biblioteca de esta carpeta.',
    );
    return '$_temp0';
  }

  @override
  String get removeSourceKeepFilesDetail =>
      'Sus archivos multimedia originales no se modificarán.';

  @override
  String get sourceCommonSection => 'Fuentes habituales';

  @override
  String get scopeOverlapTitle => 'Las carpetas se superponen';

  @override
  String scopeOverlapExact(String name, String path) {
    return 'Ya se ha añadido como «$name» ($path).';
  }

  @override
  String scopeOverlapCoveredBy(String name, String path) {
    return 'Ya está incluida en la carpeta superior «$name» ($path).';
  }

  @override
  String scopeOverlapCovers(String name, String path) {
    return 'Contiene la subcarpeta ya añadida «$name» ($path).';
  }

  @override
  String scopeOverlapMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count carpetas superpuestas más',
      one: '1 carpeta superpuesta más',
    );
    return '$_temp0';
  }

  @override
  String get scopeOverlapReuse => 'Usar la existente';

  @override
  String get scopeOverlapAdjust => 'Ajustar selección';

  @override
  String get scopeOverlapContinue => 'Importar de todos modos';

  @override
  String get scanProgressTitle => 'Escaneando carpeta';

  @override
  String get scanProgressDoneTitle => 'Escaneo completado';

  @override
  String get scanProgressFailedTitle => 'El escaneo falló';

  @override
  String get scanProgressScanningHint =>
      'Los vídeos aparecen a medida que se encuentran. Puede empezar a explorar ahora o continuar en segundo plano.';

  @override
  String get scanProgressDoneEmptyHint =>
      'Todavía no se han encontrado archivos de vídeo compatibles en esta carpeta.';

  @override
  String get scanProgressStartBrowsing => 'Empezar a explorar';

  @override
  String get scanProgressContinueInBackground => 'Continuar en segundo plano';

  @override
  String get localChangeFolder => 'Cambiar carpeta';

  @override
  String get localSelectedFolderLabel => 'Carpeta seleccionada';

  @override
  String get localFolderPickCancelled =>
      'Se canceló la selección de carpeta. Toque arriba para elegir una carpeta.';

  @override
  String get localFolderPermissionDenied =>
      'Se denegó el permiso para acceder a esta carpeta. Permita el acceso al almacenamiento en los ajustes del sistema e inténtelo de nuevo.';

  @override
  String get localFolderNoVideos =>
      'No se encontraron archivos de vídeo compatibles en esta carpeta. Puede elegir otra carpeta o añadir vídeos más tarde.';

  @override
  String get cloudSignInHelpOneDrive =>
      'Acceso de solo lectura. Elija la carpeta raíz abajo. Para desconectar OneDrive por completo, quite también esta aplicación en los permisos de su cuenta de Microsoft.';

  @override
  String get cloudSignInHelpGoogleDrive =>
      'Acceso de solo lectura a Google Drive. Elija la carpeta raíz abajo después de iniciar sesión. Para revocar el acceso por completo, quite también esta aplicación en los permisos de su cuenta de Google.';

  @override
  String get cloudSignInHelpDropbox =>
      'Acceso de solo lectura a Dropbox. Elija la carpeta raíz abajo después de iniciar sesión. Para revocar el acceso por completo, quite también esta aplicación en los ajustes de aplicaciones conectadas de Dropbox.';

  @override
  String get cloudDisconnectHelpOneDrive =>
      'Elimina esta fuente, sus registros de la biblioteca y el inicio de sesión guardado en este dispositivo. La reproducción en curso se detiene; los archivos de la nube no se modifican. Para revocar la autorización de la plataforma, quite también esta aplicación en los permisos de su cuenta de Microsoft.';

  @override
  String get cloudDisconnectHelpGoogleDrive =>
      'Elimina esta fuente, sus registros de la biblioteca y el inicio de sesión guardado en este dispositivo. La reproducción en curso se detiene; los archivos de la nube no se modifican. Para revocar la autorización de la plataforma, quite también esta aplicación en los permisos de su cuenta de Google.';

  @override
  String get cloudDisconnectHelpDropbox =>
      'Elimina esta fuente, sus registros de la biblioteca y el inicio de sesión guardado en este dispositivo. La reproducción en curso se detiene; los archivos de la nube no se modifican. Para revocar la autorización de la plataforma, quite también esta aplicación en los ajustes de aplicaciones conectadas de Dropbox.';

  @override
  String get cloudAuthStatusUnauthorized => 'Sin autorizar';

  @override
  String get cloudAuthStatusAuthorizing => 'Autorizando…';

  @override
  String get cloudAuthStatusAuthorized => 'Autorizado';

  @override
  String get cloudAuthStatusExpired => 'Caducado o revocado';

  @override
  String get cloudReauthorizeAction => 'Volver a autorizar';

  @override
  String cloudAuthorizedAccount(String account) {
    return 'Cuenta: $account';
  }

  @override
  String get cloudFolderSelectPrompt =>
      'Autorización completada. Seleccione una carpeta abajo para limitar el acceso o guarde ahora para usar todos los archivos.';

  @override
  String get cloudUseAllFiles => 'Usar todos los archivos (raíz)';

  @override
  String get webdavPresetRequiredAccountHelp =>
      'Obligatorio. Introduzca la cuenta de este servicio WebDAV.';

  @override
  String get webdavPresetRequiredPasswordHelp =>
      'Obligatorio. Introduzca la contraseña de aplicación de WebDAV.';

  @override
  String webdavPresetUrlExample(String url) {
    return 'URL de ejemplo: $url';
  }

  @override
  String get webdavPresetCredentialsRequired =>
      'Introduzca el nombre de usuario y la contraseña de WebDAV.';

  @override
  String get s3AccessModeLabel => 'Modo de acceso';

  @override
  String get s3ModeCredentials => 'Credenciales';

  @override
  String get s3ModePublic => 'Acceso público';

  @override
  String get s3ModeCredentialsHelp =>
      'Requiere el ID de clave de acceso y la clave de acceso secreta para firmar las solicitudes.';

  @override
  String get s3ModePublicHelp =>
      'Para buckets de lectura pública. No se requieren ni se envían claves de acceso.';

  @override
  String get s3AccessKeyHelp =>
      'Obligatorio. Identifica su cuenta de S3 o usuario de IAM.';

  @override
  String get s3SecretKeyHelp =>
      'Clave de acceso privada que se usa para firmar las solicitudes (obligatoria).';

  @override
  String get s3AccessKeyRequired => 'Introduzca el ID de clave de acceso.';

  @override
  String get s3SecretKeyRequired => 'Introduzca la clave de acceso secreta.';

  @override
  String get plexSignedInAccount => 'Cuenta de Plex con sesión iniciada';

  @override
  String get plexConnectDisabledSignIn =>
      'Inicie sesión primero en su cuenta de Plex para poder conectar.';

  @override
  String get plexConnectDisabledSelectServer =>
      'Seleccione arriba un servidor Plex para poder conectar.';

  @override
  String get plUnmute => 'Activar sonido';

  @override
  String get plErrorNetworkTitle => 'La conexión de red falló';

  @override
  String get plErrorNetworkHint =>
      'Compruebe la red o la conexión con el servidor e inténtelo de nuevo.';

  @override
  String get plErrorAuthTitle => 'Sesión caducada o acceso denegado';

  @override
  String get plErrorAuthHint =>
      'Vuelva a iniciar sesión en esta fuente o compruebe los permisos del archivo.';

  @override
  String get plErrorNotFoundTitle => 'Archivo no encontrado';

  @override
  String get plErrorNotFoundHint =>
      'Es posible que el archivo se haya movido, renombrado o eliminado. Vuelva atrás para elegir otra fuente.';

  @override
  String get plErrorFormatTitle => 'Formato o códec no compatible';

  @override
  String get plErrorFormatHint =>
      'Este reproductor no pudo decodificar el formato de vídeo. Pruebe otra versión o ejecute el diagnóstico.';

  @override
  String get plErrorFallbackHint =>
      'Puede reintentar la reproducción, volver a los detalles para cambiar de fuente o ejecutar el diagnóstico.';

  @override
  String get plErrorBackToDetail => 'Volver a los detalles';

  @override
  String get extVideoSearchEntry => 'Búsqueda externa de vídeos';

  @override
  String get extDownloadTasksTitle => 'Tareas de descarga de vídeo';

  @override
  String get extDownloadTasksEmpty =>
      'Todavía no hay tareas de descarga de vídeo.';

  @override
  String get extCreateDownloadTask => 'Crear tarea de descarga';

  @override
  String get extTransferAwaitingPath =>
      'Transferencia completada, esperando una ruta accesible';

  @override
  String get extTransferPlayNow => 'Reproducir ahora';

  @override
  String get extTransferAddToLibrary => 'Añadir a la biblioteca';

  @override
  String get extTransferViewDetails => 'Detalles';

  @override
  String get extTransferTargetSource => 'Fuente de destino';

  @override
  String get extTransferTargetFolder => 'Carpeta de destino';

  @override
  String extTransferLeftover(String path) {
    return 'Quedó un archivo incompleto en el servidor: $path';
  }

  @override
  String get aiStageConnecting => 'Conectando';

  @override
  String get aiStageDownloading => 'Descargando';

  @override
  String get aiStageWriting => 'Escribiendo';

  @override
  String get aiStageComplete => 'Completado';

  @override
  String get assistantAdvancedSettingsHint =>
      'El modelo de chat y la transcripción de voz se configuran de forma independiente.';

  @override
  String get advancedModeCloud => 'Actual: servicio en la nube';

  @override
  String advancedModeCustom(String model) {
    return 'Actual: API personalizada · $model';
  }

  @override
  String get aiTabCustomApi => 'API personalizada';

  @override
  String get aiEnableCustomApi => 'Activar API personalizada';

  @override
  String get aiSettingsApplied => 'Guardado y activo.';

  @override
  String get statusBuiltInSupported => 'Integrado';

  @override
  String get statusInstanceConfigured => 'Conexión configurada';

  @override
  String get statusNoInstanceConfigured => 'Sin conexión';

  @override
  String get statusCurrentlyAvailable => 'Disponible ahora';

  @override
  String get plgLocalModelNotInstalled => 'Modelo local sin instalar';

  @override
  String get plgInstallOrConfigure => 'Instalar / configurar';

  @override
  String get asrProtocolOpenAiHint =>
      'Obligatorio: URL del servicio y modelo. Usa /audio/transcriptions (el token de acceso es opcional en servidores propios).';

  @override
  String get asrProtocolOpenPlayXHint =>
      'Obligatorio: URL del servicio y modelo. Usa las API /v1/capabilities y /v1/transcription-jobs de OpenPlayX.';

  @override
  String get asrServiceModelRequired => 'Introduzca un nombre de modelo.';

  @override
  String get asrServiceLanguageInvalid =>
      'Introduzca «auto» o un código de idioma de 2 o 3 letras (p. ej., zh, en).';

  @override
  String get asrServiceTestOk =>
      'Prueba de conexión superada. Toque Guardar para aplicar.';

  @override
  String get asrServiceTestUnauthorized =>
      'La autenticación falló. Compruebe el token de acceso.';

  @override
  String get asrServiceTestModelMissing =>
      'Conectado, pero el modelo especificado no está disponible en este servicio.';

  @override
  String get asrServiceTestUnreachable =>
      'No se pudo conectar con el servicio. Compruebe la URL y la red.';

  @override
  String get asrServiceTestTimeout =>
      'Se agotó el tiempo de conexión. Inténtelo de nuevo más tarde.';

  @override
  String get asrServiceTestTlsFailed =>
      'Falló la verificación del certificado TLS.';

  @override
  String get asrServiceTestFailed =>
      'La prueba de conexión falló. Compruebe el protocolo, la URL y las credenciales.';

  @override
  String get asrModeReady => 'Listo';

  @override
  String get asrModeNeedDownload => 'Es necesario descargar el modelo';

  @override
  String get asrModeNeedConfig => 'Es necesario configurar el servicio';

  @override
  String get pluginSetupSteps => 'Pasos de configuración';

  @override
  String get tmdbGoogleSignIn => '1. Iniciar sesión en TMDB con Google';

  @override
  String get tmdbGoogleSignInHint =>
      'Inicie sesión en el navegador y luego vuelva aquí. Omita este paso si ya ha iniciado sesión.';

  @override
  String get tmdbRequestToken => '2. Solicitar y copiar el token';

  @override
  String get tmdbRequestTokenHint =>
      'Abra los ajustes de API de TMDB y copie su API Read Access Token cuando esté disponible.';

  @override
  String get tmdbPasteToken => '3. Pegar y verificar el token';

  @override
  String get tmdbPasteTokenHint =>
      'Péguelo arriba, en el campo Token de acceso de lectura de TMDB, y luego seleccione Verificar y guardar.';

  @override
  String get tmdbTabCustomToken => 'Token personalizado (directo)';

  @override
  String get tmdbEnableCustomToken => 'Activar token personalizado';

  @override
  String get followSystemOrientationDescription =>
      'Si se desactiva, la reproducción mantiene la orientación actual de la pantalla en lugar de girar automáticamente; aún puede girarla manualmente en el reproductor. Se aplica de inmediato (el giro manual se mantiene durante la reproducción actual).';

  @override
  String get videoCacheEmptyHint =>
      'No hay datos de vídeo en caché que borrar.';

  @override
  String videoCacheClearedDetail(String freed, String remaining) {
    return 'Liberado: $freed. Restante: $remaining.';
  }

  @override
  String get subtitleDefaultLanguageDescription =>
      'Solo afecta a la selección automática de subtítulos (independiente del idioma de la interfaz). «Sistema» sigue el idioma del dispositivo. Si no hay coincidencias, se usa una pista forzada o predeterminada; si tampoco la hay, se desactivan los subtítulos.';

  @override
  String get subtitleSizePreviewLabel => 'Vista previa';

  @override
  String get subtitleSizePreviewSample => 'Vista previa de subtítulos';

  @override
  String get updateAppTitle => 'Actualizaciones de la aplicación';

  @override
  String get updateNotChecked => 'Toque para buscar nuevas versiones.';

  @override
  String get userFeedbackContextTitle => 'Contexto de diagnóstico';

  @override
  String get userFeedbackDraftRestored =>
      'Borrador conservado. Se borrará después de enviarlo.';

  @override
  String get diagHealthyWithOthers =>
      'Los elementos comprobados están bien; algunos no se han comprobado o no están configurados.';

  @override
  String get diagNoCheckedItems =>
      'Todavía no hay elementos verificados en buen estado; algunos no se han comprobado o no están configurados.';

  @override
  String diagCountHealthy(int count) {
    return 'En buen estado: $count';
  }

  @override
  String diagCountIssues(int count) {
    return 'Con problemas: $count';
  }

  @override
  String diagCountUnknown(int count) {
    return 'Sin comprobar: $count';
  }

  @override
  String diagCountUnconfigured(int count) {
    return 'Sin configurar: $count';
  }

  @override
  String get diagVerifyAllSources => 'Verificar todas las fuentes';

  @override
  String diagVerifyingSourcesProgress(int completed, int total) {
    return 'Verificando $completed/$total…';
  }

  @override
  String get diagExternalServices => 'Servicios externos configurados';

  @override
  String get remotePlatformLoginOrRegister =>
      'Iniciar sesión o registrarse con correo electrónico';

  @override
  String get remotePlatformNetworkRetry =>
      'Red no disponible. Compruebe la conexión e inténtelo de nuevo.';

  @override
  String syncSpaceExpiresIn(String remaining) {
    return 'El código caduca en $remaining. No se comparte ningún dato hasta que un dispositivo existente lo apruebe.';
  }

  @override
  String get syncSpaceExpiresFallback =>
      'Este código de vinculación tiene una validez limitada. No se comparte ningún dato hasta que un dispositivo existente lo apruebe.';

  @override
  String get welcomeSyncRecoveryTitle =>
      'Reanudar la sincronización del espacio';

  @override
  String get welcomeSyncRecoveryAction =>
      'Reintentar la recuperación de la sincronización';

  @override
  String get spacePasswordSpaceIdRequired => 'Introduzca el ID del espacio.';

  @override
  String get sourceVerifyAction => 'Verificar';

  @override
  String get sourceRepairAction => 'Corregir';

  @override
  String get browseFullPathTitle => 'Ruta completa';

  @override
  String get browseViewFullPath => 'Ver ruta completa';

  @override
  String get savedConnectionIndexOnlyHelp =>
      'Seleccione una conexión guardada para elegir una carpeta. El escaneo solo crea un índice; no descarga ni modifica sus archivos.';

  @override
  String scanScopeCurrentTarget(String path) {
    return 'Ruta de destino: $path';
  }

  @override
  String get smbUnsupportedPortInline =>
      'Por ahora solo se admite el puerto SMB estándar 445. Quite el puerto personalizado, p. ej., 192.168.1.10 o smb://192.168.1.10/Movies.';

  @override
  String get remoteRelayLastCheck => 'Comprobación del estado de Relay';

  @override
  String remoteRelayLastCheckedAt(String time) {
    return 'Última comprobación: $time';
  }

  @override
  String get remoteRelayNotChecked =>
      'Sin comprobar. Actualice para comprobar el estado de Relay.';

  @override
  String get remoteRelayUnconfigured =>
      'Relay no está configurado para este espacio.';

  @override
  String get remoteRelayCheckFailed =>
      'La comprobación falló. Actualice para volver a intentarlo.';

  @override
  String billingRelayRemaining(String amount) {
    return 'Quedan $amount GB';
  }

  @override
  String get homeSyncOfflineLocalEmpty =>
      'La sincronización no está disponible en este momento. Los ajustes de su espacio se conservan; puede abrir un archivo de vídeo local para reproducirlo.';

  @override
  String get librarySearchNoResultsHint =>
      'Pruebe otra palabra clave o borre la búsqueda para explorar su biblioteca.';

  @override
  String get libraryBrowseAllMovies => 'Todas las películas';

  @override
  String get libraryBrowseAllShows => 'Todas las series';

  @override
  String get libraryBrowseUnwatched => 'No visto';

  @override
  String get libraryBrowseByGenre => 'Por género';

  @override
  String get libraryBrowseByYear => 'Por año';

  @override
  String get libraryBrowseSearch => 'Buscar';

  @override
  String get libraryBrowseByScore => 'Por puntuación';

  @override
  String get libraryBrowseByAge => 'Por clasificación de edad';

  @override
  String get libraryBrowseAllAges => 'Todas las edades';

  @override
  String get librarySearchClear => 'Borrar búsqueda';

  @override
  String get detailPlayFromBeginning => 'Reproducir desde el principio';

  @override
  String get extDownloadConfirmTitle => 'Confirmar tarea de descarga';

  @override
  String get extDownloadTargetVideo => 'Vídeo de destino';

  @override
  String get extDownloadSummary => 'Resumen de la tarea';

  @override
  String get extDownloadSubmit => 'Iniciar descarga';

  @override
  String get extDownloadCreateFailed =>
      'No se pudo crear la tarea de descarga. Compruebe los ajustes e inténtelo de nuevo.';

  @override
  String get extStatusNeedsAuth => 'Se requiere autorización';

  @override
  String get extStatusConnectFailed => 'La conexión falló';

  @override
  String get extStatusUnknown => 'Estado desconocido';

  @override
  String get aiToolsExpandDetails =>
      'Mostrar detalles avanzados de las herramientas de IA';

  @override
  String get aiToolsCollapseDetails =>
      'Ocultar detalles avanzados de las herramientas de IA';

  @override
  String detailViewAllSeasonEpisodes(String season, int count) {
    return 'Ver los $count episodios · $season';
  }

  @override
  String get aiTestBeforeSaveHint =>
      'Puede probar la conexión primero. La prueba no guarda automáticamente: toque Guardar para aplicar.';

  @override
  String get statusConnectionUnverified => 'Conexión sin verificar';

  @override
  String get diagSourceNotVerified =>
      'Sin verificar · Toque Verificar para comprobar la conexión';

  @override
  String get diagSourceNotVerifiedRemote =>
      'Sin verificar · Las fuentes remotas y en la nube registran su resultado en el próximo acceso';

  @override
  String get diagSourceLastOk =>
      'Último acceso correcto · Sin volver a verificar en esta sesión';

  @override
  String get diagSourceLastFailed =>
      'La última conexión falló · Toque Verificar para volver a comprobar';

  @override
  String diagBatchVerifySummary(int healthy, int issues) {
    return 'Última comprobación por lotes: $healthy en buen estado, $issues con problemas';
  }

  @override
  String get plPrefBack => 'Salto hacia atrás';

  @override
  String get plPrefForward => 'Salto hacia delante';

  @override
  String get plPrefDoubleTap => 'Doble toque en el lado izquierdo o derecho';

  @override
  String get plPrefSameAsButtons => 'Igual que los botones';

  @override
  String get plPrefSwipe => 'Deslizar sobre el vídeo';

  @override
  String get plPrefNormalizeLoudness => 'Nivelación automática del volumen';

  @override
  String get plPrefNormalizeLoudnessHint =>
      'Iguala la sonoridad de las pistas compatibles tras analizarlas.';

  @override
  String get plVolumeLeveling => 'Nivelación de volumen';

  @override
  String get plVolumeLevelingStandard => 'Estándar';

  @override
  String get plVolumeLevelingStrong => 'Fuerte';

  @override
  String get plVolumeLevelingHint =>
      'Realza los diálogos bajos y atenúa los efectos fuertes repentinos para ver de noche. Se desactiva automáticamente con música y passthrough de audio.';

  @override
  String get plVolumeLevelingBypassed =>
      'En pausa para música o passthrough de audio.';

  @override
  String get plPrefSwipeHint =>
      'Deslice a los lados para cambiar la posición; arriba o abajo para el brillo y el volumen. Si se desactiva, use la barra de tiempo y los controles del dispositivo.';

  @override
  String get plPrefBoost => 'Mantener pulsado el vídeo para acelerar';

  @override
  String get plPrefBoostTv => 'Mantener pulsado OK para acelerar';

  @override
  String get plPrefBoostHint =>
      'Termina al soltar. El botón de velocidad sigue disponible.';

  @override
  String get plPrefWindowControls => 'Controles en ventana';

  @override
  String get plPrefFullscreenControls => 'Controles en pantalla completa';

  @override
  String get plPrefControlsAnywhere => 'Al mover el ratón';

  @override
  String get plPrefControlsEdge => 'Cerca del borde superior o inferior';

  @override
  String get plPrefCenterButtons =>
      'Botones de reproducción en el centro del vídeo';

  @override
  String get plPrefCenterButtonsHint =>
      'Si se desactiva, reproducir, pausar y saltar están en la barra inferior.';

  @override
  String get plPrefEdgeProgress => 'Línea de progreso fina';

  @override
  String get plPrefEdgeProgressHint =>
      'En la parte inferior del vídeo mientras los controles están ocultos.';

  @override
  String get plPrefClickPause => 'Clic en el vídeo para pausar o reproducir';

  @override
  String get plPrefClickPauseHint =>
      'Si se desactiva, un clic muestra u oculta los controles.';

  @override
  String get plPrefDigitSeek => 'Saltar con las teclas numéricas';

  @override
  String get plPrefDigitSeekHint => '0–9 van al 0 % – 90 % del vídeo.';

  @override
  String get plPrefResumeRewind => 'Retroceder al reanudar';

  @override
  String get plPrefResumeRewindHint =>
      'Al continuar un vídeo desde el historial, empieza un poco antes de donde lo dejó. No se aplica tras una pausa.';

  @override
  String get plPrefHideDelay => 'Ocultar controles tras';

  @override
  String get plPrefTvDirect => 'Controlar la reproducción directamente';

  @override
  String get plPrefTvDirectHint =>
      'Con los controles ocultos, izquierda y derecha saltan y OK pausa o reproduce. Si se desactiva, estas teclas muestran primero los controles.';

  @override
  String get plPrefTvFastJump => 'Salto rápido';

  @override
  String get plPrefTvFastJumpHint =>
      'Cada paso al mantener pulsada izquierda o derecha, y las teclas de retroceso y avance rápido del mando.';

  @override
  String get plPrefResetMessage =>
      'Solo se restablecen los controles de reproducción de esta página. Los subtítulos y otros ajustes no cambian.';

  @override
  String get plChapters => 'Capítulos';

  @override
  String plChapterNumber(int number) {
    return 'Capítulo $number';
  }

  @override
  String get plDiscTitles => 'Títulos';

  @override
  String plDiscTitleNumber(int number) {
    return 'Título $number';
  }

  @override
  String get plDiscMenu => 'Menú del disco';

  @override
  String get plEnhancement => 'Mejora de imagen';

  @override
  String get plEnhancementStandard => 'Estándar';

  @override
  String get plEnhancementMovie => 'Reescalado (cine)';

  @override
  String get plEnhancementAnime => 'Reescalado (animación)';

  @override
  String get plEnhancementHint =>
      'Para vídeo SDR. El reescalado consume más batería. Si la reproducción no es fluida, se usa un modo más ligero.';

  @override
  String get plEnhancementHintTv =>
      'Para vídeo SDR. Si la reproducción no es fluida, se usa un modo más ligero.';

  @override
  String get plEnhancementOffNote => 'Imagen original';

  @override
  String get plEnhancementStandardNote =>
      'Imagen más nítida, menos bandas de color';

  @override
  String get plEnhancementMovieNote =>
      'Películas y series de baja resolución más claras';

  @override
  String get plEnhancementAnimeNote =>
      'Líneas más definidas, ideal para animación';

  @override
  String get plEnhancementInUse => 'En uso';

  @override
  String get plEnhancementHdr =>
      'Este vídeo es HDR y conserva su imagen original.';

  @override
  String plEnhancementTooSlow(String mode) {
    return 'Se usa «$mode» porque la reproducción no era fluida. Elige de nuevo para reintentar.';
  }

  @override
  String get plEnhancementTooSlowOff =>
      'Desactivada porque la reproducción no era fluida. Elige de nuevo para reintentar.';

  @override
  String plEnhancementLowered(String mode) {
    return 'Reproducción poco fluida. Mejora de imagen: ahora «$mode»';
  }

  @override
  String get plEnhancementLoweredOff =>
      'Reproducción poco fluida. Mejora de imagen desactivada';

  @override
  String plEnhancementReduced(String chosen, String active) {
    return '$chosen, reducido a $active';
  }

  @override
  String get plEnhancementUnsupported => 'No disponible para este vídeo';

  @override
  String get plEnhancementNoGpu => 'Requiere aceleración gráfica';

  @override
  String get plHighlights => 'Altas luces HDR';

  @override
  String get plHighlightsHint =>
      'Muestra más brillantes las lámparas, el sol y los reflejos en vídeo SDR. El efecto es menor con el brillo de pantalla alto y consume más batería.';

  @override
  String get plSmoothMotion => 'Movimiento fluido';

  @override
  String get plSmoothMotionHint =>
      'Hace más fluido el movimiento en vídeos de 24 y 30 fps, sin aumentar la nitidez. Puede haber defectos en acciones rápidas; consume más batería.';

  @override
  String get plSmoothMotionDownload =>
      '¿Descargar el modelo de movimiento fluido?';

  @override
  String plSmoothMotionDownloadMessage(String size) {
    return '$size; se descarga una sola vez y después funciona sin conexión.';
  }

  @override
  String get plSmoothMotionDownloadConfirm => 'Descargar y activar';

  @override
  String plSmoothMotionDownloading(String percent) {
    return 'Descargando $percent %';
  }

  @override
  String get plSmoothMotionCancelHint => 'Toque para cancelar la descarga.';

  @override
  String get plSmoothMotionStarting => 'Iniciando';

  @override
  String get plSmoothMotionNotNeeded => 'Este vídeo no lo necesita';

  @override
  String get plSmoothMotionPaused => 'En pausa durante la reproducción rápida';

  @override
  String get plSmoothMotionUnsupported => 'No disponible para este vídeo';

  @override
  String get plSmoothMotionTooSlow => 'En pausa: dispositivo demasiado lento';

  @override
  String get plSmoothMotionFailed => 'No se pudo iniciar';

  @override
  String get plSmoothMotionModel => 'Modelo de movimiento fluido';

  @override
  String get plSmoothMotionModelRemove =>
      'Se desactivará el movimiento fluido. Al volver a activarlo, el modelo se descargará de nuevo.';

  @override
  String get plDeinterlace => 'Desentrelazado';

  @override
  String get plDeinterlaceAuto => 'Automático';

  @override
  String get plPreviousChapter => 'Capítulo anterior';

  @override
  String get plNextChapter => 'Capítulo siguiente';

  @override
  String get plEpisodes => 'Episodios';

  @override
  String get plPreviousEpisode => 'Episodio anterior';

  @override
  String get plNextEpisode => 'Episodio siguiente';

  @override
  String get plListSearch => 'Buscar';

  @override
  String get plListNoMatch => 'Sin coincidencias';

  @override
  String get plShortcutPercent => 'Ir al 0 % – 90 %';

  @override
  String get plKeyHint =>
      'Seleccione un comando y pulse su nueva tecla: una letra o un signo, solo o con Mayús. Esc cancela. No se pueden usar las teclas de otros comandos.';

  @override
  String get plKeyPress => 'Pulse una tecla…';

  @override
  String plKeyTaken(String key, String command) {
    return '$key pertenece a «$command». La tecla no se ha cambiado.';
  }

  @override
  String plKeyUnusable(String key) {
    return '$key no se puede usar aquí. La tecla no se ha cambiado.';
  }

  @override
  String get plKeyResetMessage =>
      'Todos los comandos del reproductor recuperan sus teclas originales. Los demás ajustes no cambian.';

  @override
  String get onlineSubtitles => 'Subtítulos en línea';

  @override
  String get openSubtitlesTitle => 'Subtítulos en línea (OpenSubtitles)';

  @override
  String get openSubtitlesSummary =>
      'Buscar y descargar subtítulos desde OpenSubtitles.com';

  @override
  String get openSubtitlesCloudHint =>
      'Listo para usar sin clave de API. La cuota gratuita compartida de descargas puede ser limitada.';

  @override
  String get openSubtitlesLocalHint =>
      'Use su propia clave de API de OpenSubtitles.com para conectarse directamente.';

  @override
  String get openSubtitlesApiKey => 'Clave de API';

  @override
  String get openSubtitlesRequestKey =>
      'Crear una clave de API de OpenSubtitles';

  @override
  String get openSubtitlesRequestKeyHint =>
      'Inicie sesión en opensubtitles.com, abra API Consumers y cree una clave.';

  @override
  String get openSubtitlesPasteKey => 'Pegue su clave de API';

  @override
  String get openSubtitlesPasteKeyHint =>
      'Pegue la clave de API arriba y toque Verificar y guardar.';

  @override
  String get openSubtitlesForgetKey => 'Olvidar la clave de API guardada';

  @override
  String get openSubtitlesSearchHint => 'Buscar subtítulos por título';

  @override
  String get openSubtitlesAllLanguages => 'Todos';

  @override
  String get openSubtitlesEmpty => 'No se encontraron subtítulos coincidentes.';

  @override
  String get errOpenSubtitlesKeyRequired =>
      'Introduzca primero una clave de API de OpenSubtitles.';

  @override
  String get errOpenSubtitlesAuth => 'OpenSubtitles rechazó esta clave de API.';

  @override
  String get errOpenSubtitlesNotFound =>
      'No se encontró el subtítulo en OpenSubtitles.';

  @override
  String get errOpenSubtitlesQuotaExceeded =>
      'Se alcanzó el límite diario de descargas de OpenSubtitles. Inténtelo más tarde o configure su propia clave de API en Ajustes.';

  @override
  String get errOpenSubtitlesRateLimited =>
      'OpenSubtitles está limitando las solicitudes. Inténtelo de nuevo en unos instantes.';

  @override
  String get errOpenSubtitlesUnavailable =>
      'OpenSubtitles no está disponible temporalmente.';

  @override
  String get sourceVoiceFill => 'Rellenar con la voz';

  @override
  String get sourceVoiceFillHint =>
      'Diga la dirección, el nombre de usuario y la contraseña, y revíselos antes de conectar';

  @override
  String get sourceVoiceExample =>
      'Diga el tipo, la dirección, el nombre de usuario y la contraseña, por ejemplo: «Jellyfin, dirección 192.168.1.10, puerto 8096, usuario admin, contraseña a b c 1 2 3».';

  @override
  String get sourceVoiceCloudNotice =>
      'Estos datos mezclan números, letras y símbolos, por eso los reconoce un modelo de voz en la nube. La grabación empieza en cuanto toque Aceptar y se envía a través de OpenPlayX a Microsoft Azure para reconocerla; OpenPlayX no guarda ni la grabación ni el resultado. Puede omitir la contraseña y decir solo lo demás, o tocar Cancelar para rellenar el formulario a mano.';

  @override
  String get sourceVoiceConfirm => 'Aceptar';

  @override
  String get sourceVoiceFinish => 'He terminado';

  @override
  String get sourceVoiceSpellHint =>
      'Diga el nombre de usuario y la contraseña carácter por carácter, por ejemplo «K mayúscula, almohadilla, 3».';

  @override
  String get sourceVoiceRecognizing => 'Reconociendo…';

  @override
  String get sourceVoiceFilled =>
      'Rellenado con lo que se ha oído. Revíselo antes de conectar, sobre todo el nombre de usuario y la contraseña.';

  @override
  String get sourceVoiceNothingHeard =>
      'No se ha oído nada que rellenar. Dígalo otra vez o rellene el formulario a mano.';

  @override
  String get sourceVoiceUnavailable =>
      'El reconocimiento de voz no está disponible ahora. Inténtelo más tarde o rellene el formulario a mano.';

  @override
  String get sourceVoiceQuotaExceeded =>
      'Se han agotado los reconocimientos de voz de hoy. Inténtelo mañana o rellene el formulario a mano.';

  @override
  String get sourceVoiceFailed =>
      'No se ha podido reconocer. Compruebe la red e inténtelo de nuevo, o rellene el formulario a mano.';

  @override
  String get sourceVoiceChooseType =>
      'Sus datos están anotados. Elija un tipo de fuente y se pondrán en su formulario.';

  @override
  String get pluginMetadataBangumiSummary => 'Anime y series';

  @override
  String get plgBangumiInstance => 'API pública de Bangumi';

  @override
  String get catBangumiSummary =>
      'Busca metadatos de anime y series en Bangumi';

  @override
  String get catBangumiToggle =>
      'Servicio público integrado; no requiere token de acceso. La búsqueda automática aún no tiene un interruptor propio.';

  @override
  String get catBangumiData =>
      'Las búsquedas envían a Bangumi el título y el año detectados, nunca el contenido de los archivos.';

  @override
  String get catBangumiCap => 'Buscar metadatos';

  @override
  String get catBangumiCapDesc =>
      'Busca e identifica metadatos de anime y episodios; la escritura la realiza la aplicación';

  @override
  String get serverMetadataPriority => 'Fuente de datos del servidor';

  @override
  String get serverMetadataPriorityDescription =>
      'Elige si Jellyfin, Emby y Plex muestran primero las portadas y sinopsis de tu servidor.';

  @override
  String get serverMetadataPriorityServer => 'Usar datos del servidor';

  @override
  String get serverMetadataPriorityApp => 'Reconocer en el dispositivo';

  @override
  String get serverMetadataFallback => 'Completar datos faltantes';

  @override
  String get serverMetadataFallbackDescription =>
      'Completa automáticamente pósteres, sinopsis, calificaciones o reparto cuando falten en el servidor.';

  @override
  String get scrapePolicySection => 'Política de obtención';

  @override
  String get scrapeStorageSection => 'Almacenamiento';

  @override
  String get autoFetchMediaInfo =>
      'Obtener información multimedia automáticamente';

  @override
  String get autoFetchMediaInfoDescription =>
      'Coincidir automáticamente pósteres, sinopsis y detalles de películas y series.';

  @override
  String get serverMetadataFallbackPausedByGlobal =>
      'El complemento automático se pausa cuando la obtención global está desactivada.';

  @override
  String get autoFetchPausedTitle => 'Obtención automática desactivada';

  @override
  String get autoFetchPausedDescription =>
      'La coincidencia automática está pausada para todos los servidores y fuentes. Los datos existentes, la info del servidor, la coincidencia manual y la reproducción no se ven afectados.';

  @override
  String get autoMatchMedia => 'Coincidir medios automáticamente';

  @override
  String get autoMatchOffInSettings => 'Desactivado en Ajustes';

  @override
  String get autoMatchOffForServer => 'Desactivado en este servidor';

  @override
  String get autoMatchOffStatus => 'Coincidencia auto desactivada';

  @override
  String get cloudPhoneSignIn => 'Iniciar sesión con el teléfono';

  @override
  String get cloudPhoneSignInHint =>
      'Escanee con el teléfono para iniciar sesión';

  @override
  String get cloudPhoneFooter =>
      'Los archivos solo se leen. El inicio de sesión se cifra solo para este televisor y no se guarda en el teléfono ni en el espacio.';

  @override
  String get cloudPhoneBadgeScan => 'Esperando el escaneo';

  @override
  String get cloudPhoneBadgeSignIn => 'Esperando el inicio de sesión';

  @override
  String get cloudPhoneBadgePreparing => 'Preparando';

  @override
  String get cloudPhoneTitle => 'Termine el inicio de sesión en el teléfono';

  @override
  String get cloudPhoneStepOpen => 'Abra «Ajustes» en OpenPlayX en el teléfono';

  @override
  String get cloudPhoneStepScan =>
      'Toque el icono de escaneo de arriba y escanee este código QR';

  @override
  String cloudPhoneStepSignIn(String service) {
    return 'Siga las indicaciones del teléfono para iniciar sesión en $service';
  }

  @override
  String get cloudPhoneCodeHint =>
      'O toque «Introducir código de vinculación» en la página de escaneo';

  @override
  String cloudPhoneExpiresIn(String remaining) {
    return 'El código QR caduca en $remaining';
  }

  @override
  String get cloudPhoneConnected =>
      'Teléfono conectado. Continúe en el teléfono';

  @override
  String cloudPhoneConnectedHint(String service) {
    return 'Inicie sesión en $service solo si el teléfono muestra el mismo código de seguridad. Después, esta pantalla continuará sola.';
  }

  @override
  String get cloudPhonePreparing => 'Creando el código QR…';

  @override
  String get cloudPhonePreparingHint => 'Solo tardará unos segundos.';

  @override
  String get cloudPhoneSpaceTitle =>
      'Primero, ponga el televisor y el teléfono en el mismo espacio';

  @override
  String cloudPhoneSpaceHint(String service) {
    return 'Después volverá aquí para iniciar sesión en $service.';
  }

  @override
  String get cloudPhoneSpaceJoin => 'Unirse al espacio del teléfono';

  @override
  String get cloudPhoneSpaceFooter =>
      '¿Aún no tiene un espacio? Créelo en el teléfono en «Ajustes → Compartir y sincronizar». No necesita correo.';

  @override
  String get cloudPhoneExpired => 'El código QR ha caducado';

  @override
  String get cloudPhoneExpiredHint =>
      'Por seguridad, el código QR solo es válido durante 10 minutos.';

  @override
  String get cloudPhoneRegenerate => 'Crear un código QR nuevo';

  @override
  String get cloudPhoneRejected =>
      'El inicio de sesión se rechazó en el teléfono';

  @override
  String get cloudPhoneRejectedHint =>
      'Si fue un error, cree un código QR nuevo e inténtelo de nuevo.';

  @override
  String get cloudPhoneFailed =>
      'No se puede crear un código QR en este momento';

  @override
  String get cloudPhoneFailedHint =>
      'Compruebe la conexión de red del televisor e inténtelo de nuevo.';

  @override
  String get cloudSourceSignInNeeded => 'Requiere iniciar sesión';

  @override
  String get cloudSourceSignInNeededHint =>
      'De su espacio. Inicie sesión en este televisor para ver el contenido';

  @override
  String get cloudSourceReauthorize => 'Requiere nueva autorización';

  @override
  String get cloudSourceReauthorizeHint => 'La autorización caducó o se revocó';

  @override
  String get tvSignInTitle => 'Iniciar sesión en la nube para el televisor';

  @override
  String get tvSignInScanHint =>
      'Apunte al código QR del televisor. En él, elija Google Drive o Dropbox y luego «Iniciar sesión con el teléfono».';

  @override
  String get tvSignInEnterCode => 'Introducir código de vinculación';

  @override
  String get tvSignInCodeHelp =>
      'Introduzca el código de 10 caracteres que muestra el televisor, en mayúsculas o minúsculas.';

  @override
  String get tvSignInCodeNext => 'Siguiente: comprobar los datos';

  @override
  String get tvSignInCodeInvalid =>
      'El código es incorrecto o ha caducado. Compruébelo en el televisor o cree uno nuevo allí.';

  @override
  String tvSignInBrand(String brand) {
    return 'Televisor $brand';
  }

  @override
  String get tvSignInSameSpace => 'En el mismo espacio que este dispositivo';

  @override
  String get tvSignInDrive => 'Servicio en la nube';

  @override
  String get tvSignInSafety => 'Código de seguridad';

  @override
  String tvSignInSafetyHint(String code) {
    return 'Continúe solo si el televisor también muestra $code. Si no, rechace.';
  }

  @override
  String get tvSignInOnlyTv => 'Solo para este televisor';

  @override
  String tvSignInOnlyTvHint(String name) {
    return 'El inicio de sesión se cifra y se entrega a $name. Ni este dispositivo ni el espacio lo guardan.';
  }

  @override
  String get tvSignInReadOnly => 'Solo lectura';

  @override
  String get tvSignInReadOnlyHint =>
      'OpenPlayX no modifica ni elimina nada en la nube.';

  @override
  String tvSignInAction(String service) {
    return 'Iniciar sesión en $service';
  }

  @override
  String tvSignInDelivering(String name) {
    return 'Entregando a $name…';
  }

  @override
  String get tvSignInDeliveringHint => 'Mantenga OpenPlayX abierto.';

  @override
  String tvSignInDone(String name, String service) {
    return '$name ha iniciado sesión en $service';
  }

  @override
  String get tvSignInDoneHint =>
      'Ahora elija en el televisor la carpeta que quiere ver.';

  @override
  String get tvSignInFinish => 'Listo';

  @override
  String get tvSignInOtherSpace =>
      'Este dispositivo y el televisor no están en el mismo espacio';

  @override
  String get tvSignInOtherSpaceHint =>
      'Escanee con un teléfono del espacio del televisor o una primero este dispositivo a ese espacio.';

  @override
  String get tvSignInOpenSpace => 'Abrir Compartir y sincronizar';

  @override
  String tvSignInUnfinished(String service) {
    return 'Inicio de sesión en $service sin terminar';
  }

  @override
  String get tvSignInUnfinishedHint =>
      'El televisor sigue esperando. Puede intentarlo de nuevo.';

  @override
  String get tvSignInAgain => 'Iniciar sesión de nuevo';

  @override
  String get tvSignInExpired => 'El código QR del televisor ha caducado';

  @override
  String get tvSignInExpiredHint =>
      'Elija «Crear un código QR nuevo» en el televisor y escanee otra vez.';

  @override
  String get tvSignInRescan => 'Escanear de nuevo';

  @override
  String get tvSignInOtherAccount => 'Ha iniciado sesión con otra cuenta';

  @override
  String tvSignInOtherAccountHint(String current, String previous) {
    return 'El televisor usaba $previous; esta vez es $current. Con la cuenta nueva, elija de nuevo la carpeta en el televisor.';
  }

  @override
  String get tvSignInKeepAccount => 'Usar la cuenta anterior';

  @override
  String get tvSignInUseAccount => 'Usar la cuenta nueva';

  @override
  String tvSignInUndelivered(String name) {
    return 'No se pudo entregar a $name';
  }

  @override
  String get tvSignInUndeliveredHint =>
      'Compruebe la red de este dispositivo y del televisor. Al reintentar no hace falta iniciar sesión de nuevo.';

  @override
  String get tvSignInLookupFailed =>
      'No se puede conectar con el televisor en este momento';

  @override
  String get tvSignInLookupFailedHint =>
      'Compruebe la conexión de red de este dispositivo e inténtelo de nuevo.';

  @override
  String get recordDelete => 'Eliminar el historial de visualización';

  @override
  String get recordDeleteSeries => 'Eliminar el historial de toda la serie';

  @override
  String recordDeleteTitle(String title) {
    return '¿Eliminar el historial de visualización de «$title»?';
  }

  @override
  String get recordDeleteBody =>
      'Se eliminarán el progreso y la marca de visto. La próxima vez empezará desde el principio. No se puede deshacer.';

  @override
  String recordDeleteSeriesBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Se eliminarán el progreso y las marcas de visto de $count episodios. No se puede deshacer.',
      one: 'Se eliminarán el progreso y la marca de visto de 1 episodio. No se puede deshacer.',
    );
    return '$_temp0';
  }

  @override
  String recordReachAll(String servers) {
    return 'También se elimina en los demás dispositivos del mismo grupo de visualización y en $servers. Los archivos de vídeo se conservan.';
  }

  @override
  String get recordReachDevices =>
      'También se elimina en los demás dispositivos del mismo grupo de visualización. Los archivos de vídeo se conservan.';

  @override
  String recordReachServers(String servers) {
    return 'También se elimina en $servers. Los archivos de vídeo se conservan.';
  }

  @override
  String get recordReachLocal => 'Los archivos de vídeo se conservan.';

  @override
  String get recordStartsOver => 'La próxima vez empezará desde el principio.';

  @override
  String recordDeleted(String title) {
    return 'Historial de visualización de «$title» eliminado';
  }

  @override
  String get recordDeleteFailed =>
      'No se pudo eliminar. El historial no ha cambiado.';

  @override
  String get recordUndo => 'Deshacer';

  @override
  String get recordUndoTooLate => 'Ya no se puede deshacer';

  @override
  String recordPosition(String time) {
    return 'Visto hasta $time';
  }

  @override
  String get recordLastWatched => 'Última vez';

  @override
  String get recordHistory => 'Reproducciones anteriores';

  @override
  String get recordStarted => 'A medias';

  @override
  String recordTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count títulos',
      one: '1 título',
    );
    return '$_temp0';
  }

  @override
  String get recordClearAlso => 'También se borra';

  @override
  String recordClearGroup(String name) {
    return 'Grupo de visualización «$name»';
  }

  @override
  String recordClearDevices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dispositivos comparten este historial',
      one: '1 dispositivo usa este historial',
    );
    return '$_temp0';
  }

  @override
  String get recordClearServers =>
      'Los títulos correspondientes pasan a no vistos y pierden el progreso';

  @override
  String recordClearWaiting(String servers) {
    return 'No se puede conectar con $servers ahora. El borrado continuará al recuperar la conexión.';
  }

  @override
  String get recordClearAll => 'Borrar todo el historial de visualización';

  @override
  String get recordClearAllAction => 'Borrar todo';

  @override
  String recordClearBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Se eliminarán el progreso, las marcas de visto y las reproducciones anteriores de $count títulos. No se puede deshacer.',
      one: 'Se eliminarán el progreso, la marca de visto y las reproducciones anteriores de 1 título. No se puede deshacer.',
    );
    return '$_temp0';
  }

  @override
  String get recordClearing => 'Borrando…';

  @override
  String get recordCleared =>
      'Se ha borrado todo el historial de visualización';

  @override
  String get recordClearFailed =>
      'No se pudo borrar. El historial no ha cambiado.';

  @override
  String get recordClearNote =>
      'Solo borra el progreso, las marcas de visto y las reproducciones anteriores. Los archivos de vídeo, las fuentes y la información de los títulos se conservan.';

  @override
  String get recordMoreHint => 'Mantén pulsado OK para más opciones';

  @override
  String get recordClearAllTitle =>
      '¿Borrar todo el historial de visualización?';
}
