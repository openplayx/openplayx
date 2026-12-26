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
  String get pluginSubtitleRecognition => 'Reconocimiento para subtítulos';

  @override
  String get pluginMetadataLookup => 'Búsqueda de información multimedia';

  @override
  String get pluginMetadataExtraction => 'Extraer datos de películas y series';

  @override
  String get pluginWebExploration => 'Búsqueda web';

  @override
  String get pluginMediaProcessing => 'Procesamiento de medios';

  @override
  String get pluginAskModel => 'Modelo del asistente';

  @override
  String get pluginAskVoiceInput => 'Entrada de voz del asistente';

  @override
  String get pluginCustomPlugins => 'Extensiones MCP';

  @override
  String get pluginCustomPluginsHint =>
      'Conecta servicios personalizados mediante el protocolo MCP para ver las herramientas de IA que ofrecen.';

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
      'Los proveedores cubren diferentes tipos de medios.';

  @override
  String get pluginMetadataTmdbSummary => 'Películas y series';

  @override
  String get pluginMetadataNfoSummary =>
      'Lee los archivos NFO que están junto a los vídeos';

  @override
  String get pluginNetworkSection => 'Red y extensiones';

  @override
  String get pluginWebSummary => 'Búsqueda web para el asistente';

  @override
  String get pluginWebServiceSection => 'Servicio de búsqueda';

  @override
  String get pluginWebCustomTitle => 'Tavily personalizado';

  @override
  String get pluginWebCustomSummary => 'Introduce una clave de API de Tavily';

  @override
  String get pluginMcpEmptyTitle => 'No hay conexiones todavía';

  @override
  String get pluginMcpEmptySummary =>
      'Conecte herramientas y servicios externos al asistente AI.';

  @override
  String get pluginMcpTrustFooter =>
      'Conéctate solo a servicios de confianza. Puedes gestionar las herramientas y el acceso después de conectar.';

  @override
  String get pluginMcpServicesTitle => 'Servicios Conectados';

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
  String get pluginSourcesSummary => 'Gestiona tus fuentes multimedia';

  @override
  String get pluginMediaProcessingSummary => 'FFmpeg · En el dispositivo';

  @override
  String get pluginLanguageModelSection => 'Modelo de Lenguaje';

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
      'Usa tu propia clave de API y tu propio modelo';

  @override
  String get pluginVoiceCustomSummary =>
      'Configura la dirección, el modelo y la clave de API';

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
      'Gestiona las conexiones y los permisos de escritura de cada fuente.';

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
  String get pluginMcpManualSummary => 'Introduce la dirección del servicio';

  @override
  String get pluginMcpConnectorTitle => 'Conector doméstico';

  @override
  String get pluginMcpConnectorSummary => 'Elige un servicio MCP publicado';

  @override
  String get pluginMcpConnectionFooter =>
      'El servicio debe ser accesible desde este dispositivo.';

  @override
  String get pluginMcpPublishedServices => 'Servicios MCP publicados';

  @override
  String get pluginMcpConnectorEmpty =>
      'Publica un servicio MCP en Acceso remoto para usarlo aquí.';

  @override
  String get pluginMcpManualPage => 'Conectar servicio MCP';

  @override
  String get pluginMcpDetect => 'Detectar servicio';

  @override
  String get pluginMcpConfirm => 'Confirmar la conexión';

  @override
  String get pluginMcpEditDetails => 'Editar detalles de la conexión';

  @override
  String get pluginMcpAllowAi => 'Permitir acceso al asistente de IA';

  @override
  String get pluginMcpAllowAiLater =>
      'Gestiona el acceso del asistente en los detalles del servicio después de conectarte.';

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
  String get pluginPlatformPreset => 'Configuración de la plataforma';

  @override
  String get pluginPublicService => 'Servicio público';

  @override
  String get pluginVoiceUploadNotice =>
      'La grabación de audio se envía al servicio que has configurado. La clave de API se guarda en este dispositivo.';

  @override
  String get pluginNfoContents =>
      'Lee títulos, sinopsis y otros datos de los archivos NFO que se encuentran junto a tus vídeos.';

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
  String get aiTools => 'AI herramientas';

  @override
  String get aiToolsTvLookup => 'Buscar TV muestras y fechas aéreas';

  @override
  String get aiToolsAnimeLookup => 'Mira el anime';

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
  String get aiToolsOpen => 'Herramientas abiertas';

  @override
  String get aiToolsSettings => 'Ir a Ajustes';

  @override
  String get aiToolsUse => 'Utilización de Ask';

  @override
  String aiToolsDraft(String tool) {
    return 'Por favor, utilice el $tool para ayudarme: ';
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
  String get themeBlueRadiance => 'La radiación azul';

  @override
  String get themePurpleHaze => 'Púrpura Haze';

  @override
  String get themeWmc => 'WMC';

  @override
  String get appearance => 'Apariencia';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeDescription => 'Aplique ahora y restaure en el lanzamiento';

  @override
  String get language => 'Idioma';

  @override
  String get preferenceSaveFailed => 'No se pueden guardar las preferencias';

  @override
  String get preferenceSaveRetry =>
      'Verifique la conexión o resuelva el conflicto en la sincronización de la cuenta y, a continuación, vuelva.';

  @override
  String get manage => 'Gestionar';

  @override
  String get about => 'Acerca de OpenPlayX';

  @override
  String get aboutDescription =>
      'Tu biblioteca multimedia.\nSigue viendo en otros dispositivos.';

  @override
  String get aboutWebsite => 'Sitio web oficial';

  @override
  String get aboutWebsiteOpenFailed => 'No pudo abrir el sitio web OpenPlayX.';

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
  String get welcome => 'Te damos la bienvenida a OpenPlayX';

  @override
  String get welcomeDescription =>
      'Recoge donde te dejaste, o explora tu biblioteca.';

  @override
  String get welcomeStartDescription => 'Elige cómo empezar.';

  @override
  String get welcomeAccount => 'Inscríbete o crea una cuenta';

  @override
  String get welcomeEmail => 'Continuar con correo electrónico';

  @override
  String get welcomeJoinHint =>
      'Pídale a un administrador de espacio que escanee su código QR y apruebe este dispositivo.';

  @override
  String get welcomeShowQr => 'Mostrar el código QR';

  @override
  String get welcomeSkip => 'Omitir por ahora';

  @override
  String get welcomeBack => 'Volver a Bienvenido';

  @override
  String get welcomeSyncRecoveryHint =>
      'Este dispositivo todavía está conectado al espacio. Puede sincronizar de nuevo o desconectar para elegir otra forma de comenzar.';

  @override
  String get welcomeWaitingApproval => 'A la espera de la aprobación de admin';

  @override
  String get welcomePairExpired =>
      'Este código QR ha expirado. Obtén un nuevo para intentarlo de nuevo.';

  @override
  String get welcomePairDeclined =>
      'Esta solicitud de apareamiento ha terminado. Obtenga un nuevo código para intentarlo de nuevo.';

  @override
  String get welcomeLibrarySyncing => 'Sincronizar su biblioteca compartida...';

  @override
  String get welcomeSharedEmptyAdmin =>
      'No hay medios en este espacio todavía.Añadir una fuente de medios.';

  @override
  String get welcomeSharedEmptyMember =>
      'No hay medios en este espacio todavía. Pídele a un administrador de espacio que añada medios.';

  @override
  String get continueWatching => 'Seguir viendo';

  @override
  String get continueEmpty =>
      'Los videos que no hayas terminado aparecerán aquí.';

  @override
  String get recentEmpty =>
      'No hay historial de reproducción todavía. Seleccione un vídeo de su biblioteca o fuentes.';

  @override
  String get rewatch => 'Acabado · Jugar de nuevo';

  @override
  String get libraryOpenFailed =>
      'No se pudo abrir la biblioteca. intente de nuevo.';

  @override
  String get platformUnsupported =>
      'La reproducción no está disponible en esta plataforma.';

  @override
  String get historyUnavailable =>
      'El archivo de este registro de reproducción no está disponible.';

  @override
  String get fileUnavailable => 'Archivo no disponible';

  @override
  String get historyOpenFailed =>
      'No se pudo reproducir este elemento. Compruebe el archivo y su fuente.';

  @override
  String get libraryLoadFailed =>
      'No pudo abrir la biblioteca. Volver a intentarlo de nuevo.';

  @override
  String get createLibrary => 'Crear biblioteca';

  @override
  String get contentType => 'Tipo de contenido';

  @override
  String get mixed => 'Mixtura';

  @override
  String get movie => 'Películas';

  @override
  String get series => 'Serie de';

  @override
  String get homeVideos => 'Home Vídeos';

  @override
  String get audio => 'Audio';

  @override
  String get chooseScopeSource => 'Seleccione una fuente para escanear';

  @override
  String get addEnabledSource => 'Añadir y habilitar una fuente primero.';

  @override
  String get bindFailed =>
      'No se pudo añadir la fuente. Comprueba la conexión y vuelve a intentarlo.';

  @override
  String get scanFailedRetained =>
      'La búsqueda falló.Los medios previamente indexados permanecen en la biblioteca. Intente de nuevo.';

  @override
  String get localUnavailable => 'Archivo local no disponible';

  @override
  String get watchedSuffix => ' · Finalizado';

  @override
  String get missingOnScan =>
      'El último escáner no pudo encontrar este archivo';

  @override
  String get verifyOnPlay =>
      'Se comprueba si el archivo está disponible al reproducirlo';

  @override
  String get chooseVersion =>
      'Seleccione una versión. Las posiciones de reproducción son separadas.';

  @override
  String get season => 'La temporada';

  @override
  String get episode => 'El episodio';

  @override
  String get media => 'Medios de comunicación';

  @override
  String get previousPage => 'Anteriores';

  @override
  String get nextPage => 'Siguiente';

  @override
  String get versionOpenFailed =>
      'No se pudo abrir esta versión. Compruebe su fuente o elija otra.';

  @override
  String get addToLibrary => 'Añadir a otra biblioteca';

  @override
  String get chooseLibrary => 'Elige una biblioteca';

  @override
  String get correctTitle => 'Título Edit';

  @override
  String get continueIncludingHistory =>
      'Continuar viendo (incluyendo artículos fuera de su biblioteca)';

  @override
  String get allLibraries => 'Todas las bibliotecas';

  @override
  String get renameLibrary => 'Renombre de la Biblioteca';

  @override
  String get addSourceScope => 'Añadir el alcance de fuente';

  @override
  String get deleteLibrary => 'Eliminar la biblioteca';

  @override
  String get deleteLibraryConfirm => '¿Destruir esta biblioteca?';

  @override
  String get deleteLibraryDescription =>
      'Esto elimina la biblioteca. Sus medios, archivos originales y favoritos permanecen.';

  @override
  String get searchLibrary => 'Buscar en la biblioteca';

  @override
  String get allSources => 'Todas las fuentes';

  @override
  String get allTypes => 'Todos los tipos';

  @override
  String get video => 'Vídeo';

  @override
  String get allWatchStates => 'Todos los estados vigilan';

  @override
  String get watched => 'terminado';

  @override
  String get unwatched => 'No terminado';

  @override
  String get restoreIgnored =>
      'Restaurar los elementos ignorados en la siguiente escaneacin';

  @override
  String get sourceNeedsSetup => 'Instalación de fuente requerida';

  @override
  String get rescan => 'Salvación';

  @override
  String get removeBinding => 'Eliminar el archivo de fuente';

  @override
  String get removeBindingConfirm => '¿Remover el archivo de la fuente?';

  @override
  String get createFirstLibrary => 'Crea tu primera biblioteca';

  @override
  String get noMatchingMedia => 'No comparar con los medios';

  @override
  String get libraryEmpty =>
      'No hay medios todavía. Seleccione donde escanear o escanear de nuevo.';

  @override
  String get browseFailed =>
      'No se pudo explorar la fuente. Comprueba que esté disponible y vuelve a intentarlo.';

  @override
  String get scopeDescription =>
      'Seleccione una carpeta o biblioteca de servidor a la que pueda acceder.El escaneo agrega medios a su biblioteca sin descargarla.';

  @override
  String get parent => 'Folleto de padres';

  @override
  String get loadMore => 'Cargar más';

  @override
  String get rootFolder => 'Folleto de raíces';

  @override
  String get confirmScanScope => 'Escanear este alcance';

  @override
  String get chooseScanScope => 'Seleccione el escopo de escaneo';

  @override
  String get defaultDescription =>
      'Los estándares se aplican cuando no se selecciona ninguna fuente. Los recursos existentes conservan su fuente original y su cuenta.';

  @override
  String get defaultBrowse => 'Fuente de exploración predeterminada';

  @override
  String get defaultResolve => 'Resolución de fuente defectuosa';

  @override
  String get localFolder => 'Folletón Local';

  @override
  String get pickFolderFailed =>
      'No se pudo elegir una carpeta. Inténtalo de nuevo.';

  @override
  String get openBrowserFailed =>
      'No se pudo abrir el navegador. Usa el enlace de inicio de sesión para volver a intentarlo.';

  @override
  String get noPlexServers =>
      'No hay servidores accesibles en esta cuenta Plex.';

  @override
  String get plexSignInFailed => 'Plex inscripción falló. intente de nuevo.';

  @override
  String get enterToken => 'Introduzca un token de acceso para conectarse.';

  @override
  String get signInPlexFirst =>
      'Inicia sesión en Plex y selecciona primero un servidor.';

  @override
  String get connectionFormFailed =>
      'La conexión falló. Compruebe la dirección y las credenciales.';

  @override
  String get hidePassword => 'Ocultar la contraseña';

  @override
  String get showPassword => 'Mostrar la contraseña';

  @override
  String get copyPassword => 'Copia de la contraseña';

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
      'Dejar en blanco para mantener el registro actual.';

  @override
  String get advanced => 'Avanzado';

  @override
  String get port => 'El puerto';

  @override
  String get optionalPath => 'El camino (opcional)';

  @override
  String get smbPathHint => 'Compartir / Vídeo';

  @override
  String get serverPathHint =>
      'Por ejemplo, jellyfin; de lo contrario, deje en blanco.';

  @override
  String get scanExtensions => 'Extensiones de archivo para escanear';

  @override
  String get scanExtensionsHelp =>
      'Seleccione las extensiones de archivo a escanear.Los archivos ocultos se saltan.';

  @override
  String get scanExtensionsAllFiles =>
      'Sin seleccionar ninguno, los archivos se escanean independientemente de la extensión.';

  @override
  String get scanExtensionsVideo => 'Vídeo';

  @override
  String get scanExtensionsAudio => 'Audio';

  @override
  String get scanExtensionsCustom => 'Condiciones';

  @override
  String scanExtensionsSelected(int count, int total) {
    return '$count de $total seleccionado';
  }

  @override
  String get scanExtensionsSelectAll => 'Seleccione todas';

  @override
  String get scanExtensionsSelectNone => 'claridad';

  @override
  String get scanExtensionsAddHint => 'E.G. de la ISO';

  @override
  String get scanExtensionsInvalid =>
      'Utilice letras, dígitos y + sólo, comenzando con una letra o un dígito, hasta 16 caracteres cada uno.';

  @override
  String scanExtensionsRemove(String extension) {
    return 'Descargar $extension';
  }

  @override
  String get scanExtensionsRestoreDefaults =>
      'Restaurar valores predeterminados';

  @override
  String get optionalDomain => 'Grupo de trabajo (opcional)';

  @override
  String get waitingPlex => 'A la espera de la autorización de Plex...';

  @override
  String get signInPlex => 'Encuentra el Plex';

  @override
  String get signInPlexAgain => 'Entra nuevamente en Plex';

  @override
  String get plexBrowserHelp =>
      'Inicie sesión en Plex en su navegador, luego seleccione un servidor.';

  @override
  String get reopenSignIn => 'Reabre la página de inscripción';

  @override
  String get server => 'Servidor';

  @override
  String get manualServer => 'Conexión manual';

  @override
  String get serverAddress => 'Dirección del servidor';

  @override
  String get portInAddress =>
      'Incluye un puerto personalizado en la dirección.';

  @override
  String get accessToken => 'Token de acceso';

  @override
  String get addSource => 'Añadir fuente multimedia';

  @override
  String get editSource => 'Edit Media Fuente';

  @override
  String get type => 'Tipo';

  @override
  String get optionalName => 'Nombre (Opcional)';

  @override
  String get chooseFolder => 'Elegir carpeta';

  @override
  String get folderAccessHelp =>
      'Seleccione una carpeta a la que esta aplicación está autorizada el acceso.';

  @override
  String get loadSourcesFailed =>
      'No se pudo cargar fuentes. intente de nuevo.';

  @override
  String get filePlayFailed => 'No podía jugar este archivo.';

  @override
  String get backToParent => 'Volver a la carpeta parent';

  @override
  String get disableSourceConfirm => '¿Desactivar fuentes de medios?';

  @override
  String get disable => 'discapacitados';

  @override
  String get toggleSourceFailed =>
      'No se pudo cambiar el estado de la fuente. Inténtalo de nuevo.';

  @override
  String get connectionFailed => 'No se pudo conectar.';

  @override
  String get deleteSourceFailed =>
      'No se pudo borrar la fuente.Pruebe de nuevo.';

  @override
  String get folderEmpty => 'No hay medios navegables en esta carpeta.';

  @override
  String get addSourceShort => 'Añadir fuente';

  @override
  String get playerClosed => 'El jugador está cerrado';

  @override
  String get historySaveFailed =>
      'No se pudo guardar el historial. La reproducción puede continuar.';

  @override
  String get adjustFailed => 'El ajuste falló. intente de nuevo.';

  @override
  String get audioTrack => 'Pista de audio';

  @override
  String get noAudioTracks => 'No hay pistas de audio disponibles';

  @override
  String get subtitleTrack => 'Subtítulos';

  @override
  String get noSubtitleTracks => 'No hay subtitulos seleccionables';

  @override
  String get subtitleOff => 'Sin subtítulos';

  @override
  String numberedSubtitleTrack(int id) {
    return 'Subtítulo $id';
  }

  @override
  String get playbackCommandFailed =>
      'No se puede jugar esto. trate de reabrirlo.';

  @override
  String get openFileFailed =>
      'No se pudo abrir el archivo. Seleccione de nuevo.';

  @override
  String get stopPlaybackFailed =>
      'No puedo parar la reproducción. Trate de volver.';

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
  String get lockControls => 'Bloqueo de control';

  @override
  String get playerVolume => 'Volumen del reproductor';

  @override
  String get playerEmpty => 'Abre un vídeo para empezar a verlo';

  @override
  String get back => 'Atrás';

  @override
  String get playbackFailed =>
      'No se pudo reproducir el archivo. Revísalo o prueba con otro.';

  @override
  String get boost => '2× temporal · Suelta para volver';

  @override
  String get unlockControls => 'Desbloqueo de controles';

  @override
  String get saving => 'Guardando…';

  @override
  String get loading => 'Cargando…';

  @override
  String watchProgress(int position, int duration) {
    return 'Vistas $position / $duration min';
  }

  @override
  String metadataProgressLabel(int done, int total) {
    return 'Buscar información de medios $done/$total';
  }

  @override
  String watchedMinutes(int minutes) {
    return ' · $minutes min vistos';
  }

  @override
  String localResource(String progress) {
    return 'Archivo local (acceso verificado en reproducción)$progress';
  }

  @override
  String setupResource(String progress) {
    return 'Configurar o habilitar la fuente$progress';
  }

  @override
  String removeBindingDescription(int count) {
    return 'Esta fuente enlaza $count elementos. Si la quitas, se borrarán los registros, el progreso de reproducción y la información de los elementos que solo están aquí. Los archivos originales se conservan.';
  }

  @override
  String disableSourceDescription(int playing, int running) {
    return '$playing juega, $running solicitudes en curso. reproducción puede terminar. Esta fuente deja de aceptar nuevas solicitudes. Se mantienen las configuraciones, los favoritos y los archivos generados.';
  }

  @override
  String deleteSourceDescription(int fileSources, int playing, int running) {
    return 'Se borrarán los ajustes de conexión, los datos de inicio de sesión y $fileSources fuentes de archivos con sus registros, progreso e información multimedia. Los archivos originales se conservan. Las $playing reproducciones activas y las $running solicitudes en curso podrán terminar.';
  }

  @override
  String deleteNamedSource(String name) {
    return '¿Conseguir el $name?';
  }

  @override
  String numberedAudioTrack(int id) {
    return 'Pista de audio $id';
  }

  @override
  String remainingTime(String time) {
    return '$time Siguiente';
  }

  @override
  String readSpeed(String speed) {
    return '$speed MB/s';
  }

  @override
  String get plRemoteBadge => 'Remoto';

  @override
  String get plRemoteBadgeTip =>
      'Streaming a través de acceso remoto. Utiliza el tráfico del servidor.';

  @override
  String get notVerified => 'Aún no se ha verificado';

  @override
  String get disabled => 'discapacitados';

  @override
  String get pendingApply => 'Esperando';

  @override
  String get applied => 'Aplicaciones';

  @override
  String get applyFailed => 'No puede aplicarse';

  @override
  String get credentialsMissing => 'Inscripción requerida';

  @override
  String get credentialsReady => 'Credenciales salvadas';

  @override
  String get localSource => 'Folletón Local';

  @override
  String get credentialsUnknown => 'Estatus credencial desconocido';

  @override
  String get screenOrientation => 'Orientación de la pantalla';

  @override
  String get orientationSystem => 'Sigue el sistema';

  @override
  String get orientationPortrait => 'El retrato';

  @override
  String get orientationLandscape => 'El paisaje';

  @override
  String get videoRotation => 'Rotación de video';

  @override
  String get rotationOriginal => 'La originalidad (0°)';

  @override
  String get sourceReady => 'Listo';

  @override
  String get sourceConnectionFailed => 'La conexión falló';

  @override
  String get sourceInitialized => 'Listo para probar la conexión';

  @override
  String get sourceSaved => 'Salvado · No verificado todavía';

  @override
  String get credentialsNotRequired => 'No se requieren credenciales';

  @override
  String get credentialsUnverified => 'Credenciales guardadas · No verificadas';

  @override
  String get credentialsExpiring => 'Token expira dentro de 7 días';

  @override
  String get credentialsExpired => 'Token expirado';

  @override
  String get credentialsRejected =>
      'Autenticación fallida · Actualización de credenciales';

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
    return '$n archivos de medios encontrados';
  }

  @override
  String get detailOverview => 'Sobrevisión';

  @override
  String get detailCast => 'Reparto';

  @override
  String get detailDirectors => 'Directoría';

  @override
  String seasonLabel(int n) {
    return 'Siguiente $n';
  }

  @override
  String episodeLabel(int n) {
    return 'Episodio $n';
  }

  @override
  String get detailNoEpisodes => 'Sin episodios todavía.';

  @override
  String get detailExtras => 'Extras';

  @override
  String get metadata => 'Metadatos';

  @override
  String get metadataIdentify => 'Identificar o volver a asociar';

  @override
  String get metadataImport =>
      'Importación NFO y obras de arte de esta carpeta';

  @override
  String get metadataRefresh => 'Actualizar los datos asociados';

  @override
  String get metadataSource => 'Fuentes de campo';

  @override
  String get metadataFilename => 'Nombre de archivo';

  @override
  String get metadataQuery => 'Título o Nombre';

  @override
  String get metadataYear => 'Año (opcional)';

  @override
  String get metadataProviderId => 'TMDB ID (opcional)';

  @override
  String get metadataLanguage => 'El lenguaje de metadatos';

  @override
  String get metadataToken => 'TMDB Token de acceso a la lectura';

  @override
  String get metadataConfigure => 'Configuración TMDB';

  @override
  String get metadataPrivacy =>
      'Identifica los vídeos automáticamente. Solo se envían a TMDB los títulos, años, identificadores e idioma.';

  @override
  String get metadataSaved => 'TMDB Configuración guardada';

  @override
  String get metadataCandidates => 'Elige un trabajo';

  @override
  String get metadataChooseChildren => 'Seleccione una temporada y un episodio';

  @override
  String get metadataConfirm => 'Confirmar este partido';

  @override
  String get metadataKeepLocks =>
      'Se conservan detalles bloqueados, obras de arte, progreso de reproducción y versiones de medios.';

  @override
  String get metadataOverview => 'Sobrevisión';

  @override
  String get metadataOriginalTitle => 'Título original';

  @override
  String get metadataGenres => 'Género';

  @override
  String get metadataEdit => 'Edit y Lock Detalles';

  @override
  String get metadataRestore => 'Utiliza el valor automático';

  @override
  String get metadataArtwork => 'Elige el arte';

  @override
  String get metadataArtworkLocked => 'Arte encerrado';

  @override
  String get metadataReset => 'Reset del partido';

  @override
  String get metadataResetDescription =>
      'Esto elimina los detalles importados y la combinación. Se conservan sus ediciones, obras de arte bloqueadas y datos de reproducción.';

  @override
  String get metadataClearCache => 'Borrar la caché de imágenes';

  @override
  String get metadataBatch => 'Importación de metadatos de biblioteca';

  @override
  String get metadataBatchDone =>
      'Importación de metadatos de la biblioteca terminada. Ver cada elemento para el estado.';

  @override
  String get metadataUnmatched => 'No se encontraron metadatos compatibles';

  @override
  String get metadataAwaiting => 'Elige un partido';

  @override
  String get metadataCompleted => 'Metadatos salvados';

  @override
  String get metadataCancelled =>
      'Cancelado o interrumpido; la información guardada se conserva';

  @override
  String get metadataBusy => 'Mirando los metadatos...';

  @override
  String get metadataNotStarted => 'No identificado';

  @override
  String get metadataFailed =>
      'Los metadatos no se pueden leer.Los medios existentes siguen disponibles.';

  @override
  String get metadataConflict =>
      'Los detalles de los medios apuntan a diferentes títulos. Elige la combinación correcta.';

  @override
  String get metadataStale =>
      'La información cambió durante la búsqueda. Buscar de nuevo.';

  @override
  String get metadataAuth => 'Configurar un token de acceso válido TMDB read.';

  @override
  String get metadataOffline =>
      'La solicitud de red falló. Por favor, retire cuando esté conectado.';

  @override
  String get metadataPermission => 'La fuente no permite leer este apéndice.';

  @override
  String get metadataRateLimited =>
      'Muchas solicitudes de TMDB. Trata de nuevo más tarde.';

  @override
  String get metadataMissingSource => 'Archivo de fuente desaparecido';

  @override
  String get metadataForgetToken => 'Eliminar el token TMDB';

  @override
  String get metadataTokenSaved => 'TMDB token guardado en este dispositivo.';

  @override
  String get metadataTokenMissing => 'No TMDB token configurado.';

  @override
  String get metadataTokenStatusSaved => 'Guardado';

  @override
  String get metadataTokenStatusMissing => 'No se establece';

  @override
  String get metadataSearch => 'Busca TMDB';

  @override
  String get aiAssistant => 'Asistente';

  @override
  String get aiPrivacyNotice =>
      'Los mensajes, el contexto seleccionado y los resultados de las herramientas se dirigen al proveedor de modelos que haya configurado.';

  @override
  String get aiWelcome =>
      'Pídeme que encuentre los medios, continúe viendo o controle la reproducción. Configure un modelo para comenzar.';

  @override
  String get aiYou => 'tú';

  @override
  String get aiToolResult => 'Resultado de Tool';

  @override
  String get aiConfirmAction => 'Confirmar este cambio';

  @override
  String get aiApprove => 'aprobar';

  @override
  String get aiInputHint => '¿Qué te gustaría ver?';

  @override
  String get aiStop => 'Deja de generar';

  @override
  String get aiSend => 'Envío';

  @override
  String get aiToolFailed => 'La herramienta no se completó';

  @override
  String get aiConfigureFirst =>
      'En la configuración del modelo, escriba el nombre del modelo API URL y la tecla API.';

  @override
  String get aiSendFailed =>
      'No se puede enviar. Compruebe la longitud de entrada y intente de nuevo.';

  @override
  String get aiCancelled =>
      'La generación se detuvo. Las acciones completadas se conservan.';

  @override
  String get aiTimeout =>
      'La solicitud está agotada. Las acciones completadas se conservan.';

  @override
  String get aiBudgetReached =>
      'El límite de giro alcanzado. Los resultados completos se conservan.';

  @override
  String get aiProviderFailed =>
      'No se pudo enviar la solicitud al modelo. Comprueba la clave de API, la URL y el modelo.';

  @override
  String get aiInterrupted =>
      'La aplicación se cerró antes de que esto terminara. Las acciones no se volverán a ejecutar.';

  @override
  String aiTokenUsage(int count) {
    return 'Tokens reportados: $count';
  }

  @override
  String get aiModelSettings => 'Modelo de configuración';

  @override
  String get aiProviderDescription =>
      'OpenAI-compatible API.Las llaves se almacenan en este dispositivo.';

  @override
  String get aiEndpoint => 'API URL';

  @override
  String get aiModel => 'Nombre modelo';

  @override
  String get aiApiKey => 'API Claves';

  @override
  String get aiKeyRequired => 'Introduzca una clave API';

  @override
  String get aiKeySaved => 'Dejar en blanco para guardar la clave guardada';

  @override
  String get aiSaveFailed =>
      'No se puede guardar. Compruebe la configuración y el acceso a la tienda de credenciales.';

  @override
  String aiExecuting(String name) {
    return 'En el $name...';
  }

  @override
  String get aiAuthenticationFailed =>
      'Verifique que su clave API y URL son del mismo proveedor.';

  @override
  String get aiRateLimited =>
      'Se ha alcanzado el límite de tarifa del proveedor. Intente de nuevo más tarde.';

  @override
  String get aiRequestRateLimited =>
      'Las solicitudes son demasiado frecuentes. Espere un minuto y intente de nuevo.';

  @override
  String get aiDailyQuotaExceeded =>
      'Pruebe de nuevo mañana, o utilice su propio servicio de modelo en Configuración.';

  @override
  String get aiProviderBusy =>
      'El servicio del modelo está ocupado. intente de nuevo más tarde.';

  @override
  String get aiProtocolMismatch =>
      'Esta URL de API o este modelo no admite la solicitud. Revisa los resultados de la prueba de conexión.';

  @override
  String get aiTextToolCall =>
      'El modelo todavía devuelve llamadas de herramientas como texto después de retrying. Compruebe si el modelo y la herramienta de soporte API llaman.';

  @override
  String get metadataAutomaticQueued => 'Cajas para la identificación';

  @override
  String get metadataAutomaticWaitingConfig =>
      'Agregar un token TMDB válido para encontrar información de los medios automáticamente. Importar y reproducir NFO local todavía está disponible.';

  @override
  String get metadataAutomaticRetry => 'Retirar los lookups no terminados';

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
  String get fileSources => 'Fuentes de archivo';

  @override
  String get nameFileSource => 'Nombre del archivo Fuente';

  @override
  String get fileSourceEnable => 'Permite';

  @override
  String get fileSourceDisable => 'discapacitados';

  @override
  String get fileSourceDisabled => 'discapacitados';

  @override
  String get noFileSources =>
      'No hay fuentes de archivos todavía.Añade una carpeta para crear su biblioteca.';

  @override
  String get removeFileSourceConfirm => '¿Remover el archivo de la fuente?';

  @override
  String get libraryEmptyNoMedia =>
      'No se encontró ningún medio. Revisa o comprueba los nombres de sus archivos.';

  @override
  String get chooseFolderDescription =>
      'Seleccione una carpeta como fuente de archivo. El escaneo agrega medios a su biblioteca sin descargarla.';

  @override
  String get confirmFolder => 'Utilice esta carpeta';

  @override
  String get libraryNoFileSources =>
      'No hay fuentes de archivo todavía.Añadir una carpeta a una conexión en Fuentes.';

  @override
  String get sourceTabConnections => 'conexiones';

  @override
  String get sourceTabFileSources => 'Fuentes de archivo';

  @override
  String get aiNewChat => 'Nueva conversación';

  @override
  String get aiChatHistory => 'conversaciones';

  @override
  String get aiShowMedia => 'Mostrar Home Contenido';

  @override
  String get aiExpandChat => 'Expansión en casa';

  @override
  String get aiLatest => 'Volver a Últimas';

  @override
  String get aiDraftNext => 'Responder. puede redactar su siguiente mensaje.';

  @override
  String get aiSuggestMedia => 'Ayúdanos a encontrar una película';

  @override
  String get aiSuggestResume => '¿Dónde me he dejado?';

  @override
  String get aiToolPreparing => 'Preparación';

  @override
  String get aiToolRunning => 'Corriente';

  @override
  String get aiToolWaiting => 'A la espera de la confirmación';

  @override
  String get aiToolSucceeded => 'Completado';

  @override
  String get aiToolCancelled => 'No se ejecutó ni se canceló';

  @override
  String get aiActionExpired =>
      'Esta acción ya no está disponible. Seleccione de nuevo.';

  @override
  String get aiRemoteImageBlocked => 'Imagen remota no cargada';

  @override
  String get aiOpenLink => '¿Enlaces externos abiertos?';

  @override
  String get aiLinkBlocked => 'Este enlace no se puede abrir';

  @override
  String get aiTaskSubmitted => 'Tareas presentadas';

  @override
  String get aiPartialFailure => 'Algunas fuentes no están disponibles';

  @override
  String get aiMoreResults =>
      'Más resultados están disponibles. Solicite ver otra página.';

  @override
  String get aiNoResults => 'No coinciden los resultados';

  @override
  String get aiUntitledChat => 'Nueva conversación';

  @override
  String get aiHistoryEmpty => 'Sin conversaciones todavía';

  @override
  String get aiReplying => 'Responder...';

  @override
  String get aiToolSummary =>
      'Acciones y resultados provienen de los servicios locales';

  @override
  String get aiEarlier => 'Cargar mensajes anteriores';

  @override
  String get anonymousHelp =>
      'Deja el nombre de usuario y la contraseña en blanco para el acceso anónimo.';

  @override
  String get s3AccessKey => 'Acceso a la clave ID';

  @override
  String get s3SecretKey => 'La clave de acceso secreto';

  @override
  String get s3AnonymousHelp => 'Las cajas públicas no necesitan llaves.';

  @override
  String get s3Region => 'Región (opcional, por defecto us-east-1)';

  @override
  String get s3PathHint => 'bucket/optional-prefix, e.g. medios / películas';

  @override
  String get remotePathHint =>
      'e.g. medios / películas; dejar blanco para la raíz';

  @override
  String get dlnaSearch => 'Buscar en la red local';

  @override
  String get dlnaSearching => 'Buscando...';

  @override
  String get dlnaNoDevices =>
      'No se han encontrado servidores de medios. Puede introducir la descripción del dispositivo URL manualmente.';

  @override
  String get dlnaDevice => 'Dispositivo';

  @override
  String get dlnaAddress => 'Descripción del dispositivo URL';

  @override
  String get dlnaAddressHelp =>
      'Se llena cuando elige un dispositivo descubierto; también se puede introducir manualmente.';

  @override
  String get aiOpenExternal => 'Enlace abierto';

  @override
  String get serverBrowseAll => 'todo';

  @override
  String get serverUnavailable => 'No se puede acceder a este servidor';

  @override
  String get serverEmpty => 'Nada aquí todavía';

  @override
  String get serverLoadMore => 'Cargar más';

  @override
  String get localLibrary => 'Biblioteca Local';

  @override
  String get remoteHomeAccess => 'Home Acceso remoto';

  @override
  String get remoteProxy => 'Servicio (Proxy de Frpc)';

  @override
  String get remoteNoProxies =>
      'No hay servicios remotos disponibles. Únete a un Espacio en Configuración → Espacio compartido y, a continuación, actualice los servicios remotos.';

  @override
  String remoteProxyMissing(String name) {
    return '$name (falta en la configuración de la aplicación)';
  }

  @override
  String get remoteLanAddress => 'Página LAN HTTPS';

  @override
  String get remoteLanFingerprint => 'LAN Certificado de Servicio SHA-256';

  @override
  String get remoteLanIdentityHelp =>
      'Confirmar la huella digital hexadecimal de 64 dígitos a través de un canal de confianza.';

  @override
  String get remoteAutomatic =>
      'Autónomo: verificado LAN, de lo contrario, remoto';

  @override
  String get remoteLocalOnly => 'LAN sólo';

  @override
  String get remoteRemoteOnly => 'Remote sólo';

  @override
  String get developerMode => 'Desarrollador de moda';

  @override
  String get developerModeDescription => 'Mostrar herramientas de debugging.';

  @override
  String get debugToolsSwitch => 'Herramientas de Debug';

  @override
  String get developerEntryUnlocked =>
      'Las opciones de desarrollo ya aparecen en Ajustes.';

  @override
  String get developerEntryAlreadyUnlocked =>
      'La entrada de desarrollador ya está mostrada.';

  @override
  String developerUnlockRemaining(int count) {
    return 'Toca $count veces más para mostrar las opciones de desarrollo';
  }

  @override
  String get metadataConfigureInSettings =>
      'Añade un token de lectura en Ajustes → TMDB para hacer búsquedas.';

  @override
  String get scrapeManagement => 'Información multimedia importada';

  @override
  String get scrapedCount => 'Elementos con información importada';

  @override
  String scrapedCountValue(int count) {
    return '$count elementos';
  }

  @override
  String get scrapeStorage => 'Almacenamiento utilizado';

  @override
  String scrapeStorageDetail(String database, String artwork) {
    return 'Base de datos $database · Caché de imagen $artwork';
  }

  @override
  String get scrapeLoading => 'Calculando…';

  @override
  String get scrapeClear => 'Borrar la información importada';

  @override
  String get scrapeClearHint =>
      'Elimina los detalles TMDB y NFO y los carteles en caché.';

  @override
  String get scrapeClearTitle => '¿Borrar la información importada?';

  @override
  String get scrapeClearDescription =>
      'Se borrarán de forma permanente los datos de TMDB y NFO, las coincidencias y los carteles descargados. Se conservan los vídeos, el progreso de reproducción, los datos del servidor y tus ediciones. La búsqueda automática se reanudará si TMDB está configurado.';

  @override
  String get scrapeCleared => 'Se ha borrado la información importada.';

  @override
  String get scrapeClearFailed =>
      'No se pudieron borrar los datos. Vuelve a intentarlo más tarde.';

  @override
  String get artworkCacheLimit => 'Límite de la caché de imágenes';

  @override
  String get artworkCacheLimitDescription =>
      'Cuando se llena la caché, se borran las descargas más antiguas. Se conservan las imágenes bloqueadas.';

  @override
  String get metadataProgressDone => 'Medios de Comunicación Completo';

  @override
  String get edit => 'Editar';

  @override
  String get refresh => 'Refresco';

  @override
  String get addFileSourceShort => 'Agregar el folleto';

  @override
  String shelfViewAll(int count) {
    return 'Todos los $count';
  }

  @override
  String get recentlyAdded => 'Recientemente añadido';

  @override
  String get homeFeatured => 'Destacados';

  @override
  String get homeHeroDetails => 'Detalles';

  @override
  String get detailResume => 'Resumen';

  @override
  String detailResumeEpisode(int season, int episode) {
    return 'Continuar T$season · E$episode';
  }

  @override
  String detailPlayEpisode(int season, int episode) {
    return 'Reproducir T$season · E$episode';
  }

  @override
  String detailMinutesLeft(int n) {
    return '$n minutos de espera';
  }

  @override
  String detailVersionTag(String tag) {
    return 'Versión $tag';
  }

  @override
  String get detailStarring => 'Protagonistas';

  @override
  String get detailSource => 'fuente';

  @override
  String get detailMore => 'más';

  @override
  String get tvShows => 'TV Exposiciones';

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
  String get detailGenres => 'Género';

  @override
  String get detailCollection => 'Colección';

  @override
  String get detailVersions => 'Versiones';

  @override
  String get detailViewAll => 'Ver todas';

  @override
  String get detailScrollStart => 'Volver al inicio';

  @override
  String get detailScrollEnd => 'Salto al final';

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
    return '$n Películas';
  }

  @override
  String detailRuntime(int n) {
    return '$n minutos';
  }

  @override
  String get markWatched => 'Mark como observador';

  @override
  String get markUnwatched => 'Marca como invisible';

  @override
  String get aiMore => 'más';

  @override
  String get aiGreeting => '¿Qué te gustaría ver esta noche?';

  @override
  String get aiSuggestTonight => 'Recomendamos una película para esta noche';

  @override
  String get aiSuggestContinue => 'Sigue lo que estaba viendo';

  @override
  String get aiSuggestSciFi => '¿Qué ciencia ficción hay en mi biblioteca?';

  @override
  String get aiTestConnection => 'Test de conexión';

  @override
  String get aiCheckingConnection => 'Prueba de conexión...';

  @override
  String get aiConnectionOk =>
      'La prueba de conexión ha sido aprobada (no se ha guardado todavía).';

  @override
  String get aiConnectionOkNoTools =>
      'Prueba de conexión aprobada sin soporte de herramientas (no guardada todavía).';

  @override
  String get aiInvalidSettings =>
      'Introduzca un HTTPS API URL válido y un nombre de modelo.';

  @override
  String get remoteConnectionMode => 'Modo de conexión';

  @override
  String get ffmpegSnapshotDebug => 'FFmpeg Debug snapshot';

  @override
  String get ffmpegSnapshotAgain => 'Tome otro';

  @override
  String ffmpegSnapshotAt(String time, String duration) {
    return 'Frame en el $time de $duration';
  }

  @override
  String ffmpegSnapshotFailed(String reason) {
    return 'Snapshot falló ($reason)';
  }

  @override
  String get ffmpegUnavailable =>
      'El procesamiento FFmpeg no está disponible en esta edición.';

  @override
  String get asrDebugTitle => 'Audio y debug de subtítulos';

  @override
  String get asrChooseEpisode => 'Elige un episodio';

  @override
  String get asrSectionResource => 'Recursos actuales';

  @override
  String get asrSectionInput => 'INTRODUCCIÓN';

  @override
  String get asrSectionBackend => 'Reconocimiento';

  @override
  String get asrSectionActions => 'Acciones';

  @override
  String get asrSectionStatus => 'Estatus';

  @override
  String get asrSectionAudio => 'Resultados de audio';

  @override
  String get asrSectionSubtitles => 'Subtitulos';

  @override
  String get asrSectionDebug => 'Debug Información';

  @override
  String get asrTitle => 'Título';

  @override
  String get asrEpisode => 'El episodio';

  @override
  String get asrVersion => 'Versión';

  @override
  String get asrDuration => 'Duración';

  @override
  String get asrUnknown => 'desconocido';

  @override
  String get asrStart => 'Inicio (s o mm:ss)';

  @override
  String get asrEnd => 'Finalidad (s o mm:ss)';

  @override
  String get asrWhole => 'Todo el episodio';

  @override
  String get asrRangeHint =>
      'Se seleccionan los primeros 60 segundos. Seleccione Episodio completo para procesar todo.';

  @override
  String get asrWholeUnavailable =>
      'La duración es desconocida. Seleccione un rango para el proceso.';

  @override
  String get asrRangeInvalid =>
      'Seleccione un tiempo de finalización después del inicio y dentro de la duración del vídeo.';

  @override
  String asrChannels(int n) {
    return '$n canales';
  }

  @override
  String get asrNotDecodable => 'No es decodificable';

  @override
  String get asrEmbedded => 'En el dispositivo';

  @override
  String get asrHttp => 'HTTP Servicios';

  @override
  String get asrNoBackends =>
      'Establecer un servicio o modelo de reconocimiento.';

  @override
  String get asrChecking => 'Verificación...';

  @override
  String asrBackendReady(String engine, String revision) {
    return 'Listo · $engine · modelo $revision';
  }

  @override
  String asrBackendUnavailable(String reason) {
    return 'No disponible: $reason';
  }

  @override
  String get asrExtractOnly => 'Sólo extrae audio';

  @override
  String get asrExtractAndTranscribe => 'Extraer audio y hacer subtítulos';

  @override
  String get asrStagePreparing => 'Preparar los medios';

  @override
  String get asrStageExtracting => 'Extracción de audio';

  @override
  String get asrStageUploading => 'Cargando';

  @override
  String get asrStageQueued => 'Cuesta';

  @override
  String get asrStageTranscribing => 'Transcribir el discurso';

  @override
  String get asrStageFormatting => 'Construcción de subtítulos';

  @override
  String get asrCancelling => 'Cancelación...';

  @override
  String get asrCancelled => 'Cancelación';

  @override
  String get asrSucceeded => 'terminado';

  @override
  String asrFailed(String reason) {
    return 'Descuento: $reason';
  }

  @override
  String get asrAudioTrack => 'Pista';

  @override
  String get asrAudioFormat => 'Formato';

  @override
  String get asrAudioSize => 'tamaño';

  @override
  String get asrAudioReused =>
      'Uso de audio de una extracción de correspondencia';

  @override
  String get asrNoSpeech => 'Ningún discurso reconocido en este rango.';

  @override
  String get asrWholeResult => 'Todo el episodio';

  @override
  String asrPartialResult(String start, String end) {
    return 'Rango seleccionado: $start – $end';
  }

  @override
  String get asrSave => 'Salva los subtítulos';

  @override
  String get asrExport => 'Exportaciones...';

  @override
  String get asrExported => 'de exportación .';

  @override
  String get asrSaved => 'Buscar “Reconocido” en la lista de subtítulos.';

  @override
  String get asrSavedPartial =>
      'Guardado este rango. Buscar “Reconocido” en la lista de subtítulos.';

  @override
  String get asrSaveHint =>
      'Guardar antes de salir para conservar un nuevo subtítulo. Los subtítulos existentes y la reproducción permanecen los mismos.';

  @override
  String get asrTaskId => 'Tareas ID';

  @override
  String get asrBackendLabel => 'Motor';

  @override
  String get asrModel => 'El modelo';

  @override
  String get asrEngine => 'El motor';

  @override
  String get asrLanguage => 'Idioma (auto / zh / en ...)';

  @override
  String get asrRemoteJob => 'Trabajo remoto';

  @override
  String get asrError => 'Errores';

  @override
  String get asrContinue => 'Continúa';

  @override
  String get asrWholeTitle => '¿Procesar el vídeo completo?';

  @override
  String asrWholeBody(String duration, String size) {
    return 'Duración $duration, aproximadamente $size de audio. Esto puede tardar un tiempo.';
  }

  @override
  String get asrUploadTitle =>
      '¿Upload de audio a un servicio de reconocimiento?';

  @override
  String asrUploadBody(String host, String range, String insecure) {
    return 'El audio de $range se subirá a $host. $insecure';
  }

  @override
  String get asrUploadInsecure =>
      'Este servicio utiliza HTTP, por lo que su audio viaja sin cifrar.';

  @override
  String get asrUploadAllow => 'Permite el upload';

  @override
  String get asrUploadAuthorized => 'Subida permitida';

  @override
  String get asrErrorNoAudio => 'Este archivo no tiene audio track.';

  @override
  String get asrErrorDurationUnknown => 'Duración desconocida .';

  @override
  String get asrErrorModelMissing => 'Modelo no instalado.';

  @override
  String get asrErrorEngineUnavailable =>
      'El reconocimiento en el dispositivo no está disponible aquí.';

  @override
  String get asrErrorUnreachable => 'No pudo llegar al servicio.';

  @override
  String get asrErrorUnauthorized =>
      'El servicio no pudo registrarte. - Compruebe su token de acceso.';

  @override
  String get asrErrorUploadConsent =>
      'Upload a este servicio no está autorizado.';

  @override
  String get asrErrorTls => 'No se pudo verificar el certificado de servicio.';

  @override
  String get asrErrorRemoteStream =>
      'Esta fuente aún no se puede leer localmente.';

  @override
  String get asrErrorTrackChanged =>
      'El archivo ha cambiado. Seleccione de nuevo la pista de audio.';

  @override
  String get asrSettingsTitle => 'Reconocimiento del habla';

  @override
  String get asrModelFooter =>
      'Descarga un modelo para usarlo. OpenPlayX verifica primero el archivo.';

  @override
  String get asrModelDownload => 'Descarga';

  @override
  String asrModelDownloading(String done, String total) {
    return 'Descargando $done / $total';
  }

  @override
  String get asrModelDownloadFailed =>
      'La descarga falló o el archivo no se verificó.';

  @override
  String get asrModelImport => 'Importar archivo de modelo…';

  @override
  String get asrModelImportRejected =>
      'Archivo de modelo desconocido. Comprueba el tamaño o la suma de verificación.';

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
  String get asrServicesTitle => 'Servicios de Reconocimiento';

  @override
  String get asrAddService => 'HTTP Servicio adicional';

  @override
  String get asrEditService => 'Editar servicio';

  @override
  String get asrRemoveService => 'Eliminar';

  @override
  String get asrServicePrivacy =>
      'Carga audio con su permiso; excluye enlaces de vídeo y credenciales NAS.';

  @override
  String get asrServiceName => 'Nombre';

  @override
  String get asrServiceUrl => 'Servicio URL';

  @override
  String get asrServiceToken => 'Token de acceso';

  @override
  String get asrServiceUrlInvalid =>
      'Introduzca un https:// URL sin credenciales (http:// sólo cuando se permite a continuación).';

  @override
  String get asrServiceInvalid => 'Compruebe el modelo y el idioma.';

  @override
  String get asrAllowHttp => 'Permite la línea HTTP (sólo LAN)';

  @override
  String get asrAllowHttpHint =>
      'El audio viajaría sin cifrar. HTTPS verificaciones de certificado nunca se deshabilitan.';

  @override
  String get asrInstallModel => 'Instalar o elegir un modelo';

  @override
  String get asrRecheck => 'Revisa de nuevo';

  @override
  String asrTranscribeBlocked(String reason) {
    return 'Recogida no disponible: $reason';
  }

  @override
  String get embeddedSubtitles => 'Subtitulados incorporados';

  @override
  String get externalSubtitles => 'Subtitulos externos';

  @override
  String get recognizedSubtitles => 'Subtitulos reconocidos';

  @override
  String get recognizedSubtitleBadge => 'Reconocido';

  @override
  String recognizedSubtitleTitle(String time) {
    return 'Recuperación $time';
  }

  @override
  String recognizedSubtitlePartial(String start, String end) {
    return 'Parcial $start–$end';
  }

  @override
  String get recognizedSubtitleFull => 'Todo el episodio';

  @override
  String get addSourceConnection => 'Añadir conexión';

  @override
  String get sourcesDescription =>
      'Conectar a un servidor, unidad de nube o carpeta.';

  @override
  String sourceActions(String name) {
    return 'Acciones para $name';
  }

  @override
  String get browseSourceFiles => 'Browse archivos';

  @override
  String get sourceAwaitingVerification => 'A la espera de la verificación';

  @override
  String sourceFileCount(int count) {
    return '$count fuentes de archivos';
  }

  @override
  String get sourceRootFolder => 'Folleto de raíces';

  @override
  String get rescanFileSource => 'Salvación';

  @override
  String plAbASet(String time) {
    return 'En el $time';
  }

  @override
  String get plAbClear => 'Lugares de A-B Loop';

  @override
  String get plAbCleared => 'A-B Lugares limpiados';

  @override
  String get plAbLoop => 'A-B Lugares';

  @override
  String plAbLooping(String a, String b) {
    return 'Lugares de recorrido $a - $b';
  }

  @override
  String get plAbSetA => 'Poner el punto A';

  @override
  String get plAbSetB => 'Poner el punto B';

  @override
  String get plAdvancedTools => 'Herramientas avanzadas ROW';

  @override
  String get plAspectDefault => 'Predeterminado';

  @override
  String get plAspectRatio => 'Relación de aspecto';

  @override
  String get plAudioDelay => 'Audio retraso';

  @override
  String plBoosting(String speed) {
    return '$speed rápido adelante · liberar para restaurar';
  }

  @override
  String get plDelayHint =>
      'Los valores positivos reproducen audio o muestran subtítulos más tarde.';

  @override
  String get plExitFullscreen => 'Salida de pantalla completa';

  @override
  String get plFaster => 'más rápido';

  @override
  String get plFitBest => 'Ajustar a la pantalla';

  @override
  String get plFitFill => 'Rellenar la pantalla';

  @override
  String get plFitMode => 'Tamaño de imagen';

  @override
  String get plFitOriginal => 'Tamaño original';

  @override
  String get plFullscreen => 'pantalla completa';

  @override
  String get plGo => 'Vaya';

  @override
  String get plInfo => 'INFO';

  @override
  String get plInfoDuration => 'Duración';

  @override
  String get plInfoResolution => 'Resolución';

  @override
  String get plInfoTitle => 'Título';

  @override
  String get plJumpBackMedium => 'Volver 1 minuto';

  @override
  String get plJumpExtraShort => 'Salto de 3 segundos';

  @override
  String get plJumpForwardMedium => 'Avanzar 1 minuto';

  @override
  String get plJumpLong => 'Salto de 5 minutos';

  @override
  String plJumpSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get plJumpToTime => 'Salto al Tiempo';

  @override
  String get plJumpToTimeInvalid =>
      'Introduzca un tiempo como 1:23:45 o 12:30.';

  @override
  String get plLoadSubtitle => 'Cargar archivo de subtítulos...';

  @override
  String get plLockShort => 'Bloquear';

  @override
  String get plMediaInfo => 'Medios de Información';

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
  String get plMute => 'Mutaciones';

  @override
  String get plMuted => 'Mutado';

  @override
  String get plNextAudioTrack => 'Siguiente Pista de audio';

  @override
  String get plNextSubtitle => 'Siguiente SUBTITULO';

  @override
  String get plNormalSpeed => 'Velocidad normal';

  @override
  String get plOrientationShort => 'Rotación';

  @override
  String get plPicture => 'Imagen';

  @override
  String get plPictureAndSound => 'Imagen y sonido';

  @override
  String get plInvertColors => 'Invertir los colores';

  @override
  String get plInvertColorsOn => 'es';

  @override
  String get plInvertColorsOff => 'fuera de';

  @override
  String get plInvertColorsUnavailable => 'no disponible';

  @override
  String get plInvertColorsFailed =>
      'No se puede cambiar la inversión de color del vídeo.';

  @override
  String get plRepeatMode => 'Repetición';

  @override
  String get plRepeatOff => 'No repetir';

  @override
  String get plRepeatOne => 'Repetir este artículo';

  @override
  String get plReset => 'Restablecer';

  @override
  String get plSettingsAndEffects => 'Configuración & Efectos';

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
  String get plShortcutPreview => 'Previsualizar posición';

  @override
  String get plShortcutEnds => 'Previsualizar inicio / fin';

  @override
  String get plShortcutCommit => 'Ir a la posición';

  @override
  String get plShortcutDiscard => 'Descartar';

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
  String get plSlideToUnlock => 'Desbloqueo de la derecha para desbloquear';

  @override
  String get plSlower => 'más lenta';

  @override
  String get plSnapshot => 'Captura';

  @override
  String get plSnapshotFailed => 'No se pudo guardar el snapshot';

  @override
  String plSnapshotSaved(String path) {
    return 'Imagen guardada: $path';
  }

  @override
  String get plSpeedShort => 'velocidad';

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
  String get plDecodingSoftware => 'El software';

  @override
  String get plDecodingUnknown => 'desconocido';

  @override
  String get plStatsFrames => 'Fotogramas mostrados / perdidos';

  @override
  String get plStatsInput => 'Tasa de bits de entrada';

  @override
  String get plStatsOverlay => 'Mostrar estadísticas';

  @override
  String get plStatsRead => 'Velocidad de lectura';

  @override
  String get plStop => 'Parar el';

  @override
  String get plSubtitleDelay => 'Retardo de los subtítulos';

  @override
  String get plSync => 'Sincronizar';

  @override
  String get plTimeTooltip =>
      'Click: total/remake · Double-click: saltar a tiempo';

  @override
  String get plToggleControls => 'Controles de mostrar/ocultar';

  @override
  String get plToggleSubtitles => 'Subtitulos en / fuera';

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
  String get plUnsupported => 'No disponible para este jugador';

  @override
  String get plZoom => 'Zoom';

  @override
  String get plZoomOriginal => 'originalidad';

  @override
  String get plMenuPlaybackControl => 'Controles de reproducción';

  @override
  String plBoostingShort(String speed) {
    return '$speed adelante rápido';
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
  String plSeekDone(String time) {
    return 'Posición: $time';
  }

  @override
  String get plPreciseSeek => 'Posición precisa';

  @override
  String get plSeekReleaseToCancel => 'Soltar para cancelar';

  @override
  String get plSeekOrigin => 'Posición original';

  @override
  String get plAtStart => 'Ya está al principio';

  @override
  String get plAtEnd => 'Ya está al final';

  @override
  String get plSwipeUpToLock => 'Swipe Up a Lock';

  @override
  String plSpeedLocked(String speed) {
    return 'Velocidad bloqueada en $speed';
  }

  @override
  String get plExternalSubtitleShort => '+ Exterior';

  @override
  String get listSeparator => ', ';

  @override
  String get remoteAccess => 'Acceso remoto';

  @override
  String get remoteHomeAndRoutes => 'Home y rutas de conexión';

  @override
  String get remoteImportTitle => 'Importación de configuración remota';

  @override
  String get remoteImportFooter =>
      'Pase la configuración de la aplicación exportada por Relay. Se aplica inmediatamente después de la importación.';

  @override
  String get remoteImportPlaceholder => 'Configuración de la aplicación JSON';

  @override
  String get remoteImport => 'Importaciones';

  @override
  String get remoteImporting => 'Importaciones...';

  @override
  String get remoteImported => 'Importado y aplicado.';

  @override
  String get remoteClearConfirmTitle => '¿Configuración remota?';

  @override
  String get remoteClearConfirmMessage =>
      'Elimina la configuración y las credenciales remotas de este dispositivo. Importación de nuevo para restaurar el acceso remoto.';

  @override
  String get remoteClear => 'claridad';

  @override
  String get remoteClearing => 'Limpieza...';

  @override
  String get remoteCleared => 'Configuración remota desactivada.';

  @override
  String get remoteNotImported => 'No se ha importado aún';

  @override
  String get remoteNotImportedHint =>
      'Pulse “Importar” para agregar una configuración remota.';

  @override
  String get remoteServerName => 'Nombre del servidor';

  @override
  String get remoteCredentials => 'Credenciales';

  @override
  String get remoteCredentialsSecure => 'Almacenamiento seguro en el sistema';

  @override
  String get remoteProxyUnused => 'No se utiliza por ninguna fuente';

  @override
  String remoteProxyUsedBy(String sources) {
    return 'Fuentes: $sources';
  }

  @override
  String remoteProxyPort(int port) {
    return 'Portón $port';
  }

  @override
  String get remoteConnectionDetails => 'Detalles de la conexión';

  @override
  String get remoteRelayServer => 'Servicio de Relaciones';

  @override
  String get remoteRelayFooter =>
      'Toda la Aplicación comparte esta conexión. Las credenciales se guardan en un almacenamiento seguro del sistema.';

  @override
  String get remoteAvailableServices => 'Servicios disponibles';

  @override
  String get remoteAvailableServicesFooter =>
      'Los servicios son proporcionados por el espacio actual. Seleccione uno en Editar fuente → Acceso remoto en casa.';

  @override
  String get remoteNeedsAttention => 'Necesita atención';

  @override
  String get remoteSourceProxyMissing =>
      'Este servicio no está disponible remotamente en este Espacio.';

  @override
  String get statusConfigured => 'Configuración';

  @override
  String get statusNotConfigured => 'No configuran';

  @override
  String get statusAvailable => 'Disponible';

  @override
  String get statusUnavailable => 'no disponible';

  @override
  String get plgGroupModel => 'Los modelos';

  @override
  String get plgGroupExternal => 'Capacidades Externas';

  @override
  String get plgGroupBuiltIn => 'Capacidades construidas';

  @override
  String get plgGroupModelDescription =>
      'Configurar el modelo que utiliza el agente';

  @override
  String get plgGroupExternalDescription =>
      'Servicios de auto-host o en la nube que agregue';

  @override
  String get plgGroupBuiltInDescription =>
      'Naves con la aplicación, todas abiertas por defecto';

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
  String get plgExternalEmpty => 'No hay servicios externos';

  @override
  String get extConfigureTitle => 'Creación de capacidades externas';

  @override
  String plgBuiltInHint(int count) {
    return '$count capacidades integradas. soporte integrado significa que esta aplicación ofrece la capacidad; las fuentes remotas todavía necesitan verificación de conexión.';
  }

  @override
  String plgShowUnconfigured(int count) {
    return 'Mostrar $count no configurado';
  }

  @override
  String get plgHideUnconfigured => 'Esconder no configurado';

  @override
  String get plgNoneConfigured => 'Nada configurado todavía';

  @override
  String plgGroupEmpty(String group) {
    return 'No $group aún';
  }

  @override
  String get plgNoAssistant => 'Esta edición no incluye el asistente AI';

  @override
  String get plgSelectForDetail =>
      'Seleccione un elemento para ver los detalles';

  @override
  String get plgDeviceUnsupported => 'No se admite en este dispositivo';

  @override
  String get plgTemporarilyUnavailable => 'Temporalmente indisponible';

  @override
  String get plgDisabled => 'Plugin para discapacitados';

  @override
  String plgDisableConfirmTitle(String name) {
    return '¿Desea desactivar “$name”?';
  }

  @override
  String get plgImpactIntro =>
      'Las nuevas llamadas se bloquean de inmediato. Las configuraciones de la instancia, los subtítulos generados y el historial se mantienen.';

  @override
  String plgImpactPlaying(int count) {
    return '$count Las sesiones de juego continúan hasta que se finalice la reproducción, luego liberen sus conexiones.';
  }

  @override
  String plgImpactRunning(int count) {
    return '$count solicitudes en curso se liberan cuando terminan.';
  }

  @override
  String plgImpactInstances(String instances) {
    return 'Instantes afectadas: $instances';
  }

  @override
  String get actionFailedRetry =>
      'Algo ha ido mal, por favor, intente de nuevo.';

  @override
  String get plgUnavailableReason => 'Por qué no está disponible';

  @override
  String get plgSwitch => 'Activar o desactivar el complemento';

  @override
  String get plgSwitchOn => 'Aceptar nuevas llamadas';

  @override
  String get plgSwitchOff =>
      'Se bloquean nuevas llamadas; se mantienen las configuraciones de instancia';

  @override
  String get plgLocation => 'Correr donde';

  @override
  String get plgLocationDevice => 'Corre en este dispositivo';

  @override
  String get plgLocationNetwork =>
      'La aplicación se conecta desde este dispositivo al almacenamiento que ha configurado';

  @override
  String get plgLocationSelfHosted =>
      'La App ejecuta el adaptador en este dispositivo; el trabajo se realiza en el servidor que configuró';

  @override
  String get plgLocationCloudApi =>
      'La aplicación llama a una nube API desde este dispositivo';

  @override
  String get plgDependencies => 'dependencias';

  @override
  String plgDependency(String name, String status) {
    return '$name ($status)';
  }

  @override
  String get plgCapabilities => 'Capacidades';

  @override
  String get plgCapabilitiesFooter =>
      'Sólo se listan los métodos que este plugin realmente implementa.';

  @override
  String plgInstancesTitle(int count) {
    return 'Conexión ($count)';
  }

  @override
  String plgInstanceBusy(int playing, int running) {
    return 'En uso: $playing jugando · $running solicitudes';
  }

  @override
  String get plgNoInstances => 'Sin conexiones';

  @override
  String get plgOpenSettings => 'Configuraciones abiertas';

  @override
  String get plgManageSources => 'Gestión de las conexiones';

  @override
  String get plgRuntime => 'Estado y diagnóstico';

  @override
  String plgRevisions(String saved, String applied) {
    return 'Salvación de la revisión $saved · En efecto $applied';
  }

  @override
  String get plgNotApplied => 'Aún no';

  @override
  String get plgPendingApply =>
      'Nuevas configuraciones pendiente; la antigua revisión sigue sirviendo llamadas en curso';

  @override
  String plgActivity(int playing, int running) {
    return 'Reproducción activa $playing · Solicitudes de ejecución $running';
  }

  @override
  String plgLastError(String code) {
    return 'Último error: $code';
  }

  @override
  String get plgRefreshStatus => 'Actualizar estado';

  @override
  String get plgCopyDiagnostics => 'Copia de los diagnósticos redactados';

  @override
  String get plgCopyDiagnosticsHint =>
      'No hay direcciones, cuentas, caminos o claves';

  @override
  String get plgDiagnosticsCopied => 'Diagnóstico copiado';

  @override
  String get extConnectionOk => 'Conexión OK';

  @override
  String extRemoveConfirmTitle(String name) {
    return '¿Quieres eliminar “$name”?';
  }

  @override
  String get extRemoveConfirmMessage =>
      'Esto elimina la dirección y el token de la aplicación. los datos del servidor permanecen como están.';

  @override
  String get extNeedsRecheck => 'Refrigerar herramientas para usar esto';

  @override
  String extToolAiUnavailable(String problem) {
    return 'No está disponible para AI: $problem';
  }

  @override
  String get extToolNeedsConfirm => 'Solicita primero su confirmación';

  @override
  String get extAiServiceUnavailable =>
      'El servicio no está disponible, por lo que AI no puede llamarlo ahora';

  @override
  String get extAiNeedsRecheck =>
      'Selecciona «Actualizar herramientas» para cargar sus detalles.';

  @override
  String extAiSummary(int usable, int total) {
    return 'AI puede usar $usable de $total herramientas.';
  }

  @override
  String get extRemoved => 'Esta capacidad externa fue eliminada';

  @override
  String extVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get extAiCalls => 'AI llamadas';

  @override
  String extToolsTitle(int count) {
    return 'El equipo ($count)';
  }

  @override
  String get extNoTools => 'Sin herramientas';

  @override
  String get extRecheck => 'Herramientas de refresco';

  @override
  String get extCheckAccess => 'Verificar el acceso al servicio';

  @override
  String get extConnecting => 'Conectar y detectar...';

  @override
  String extAdded(String name) {
    return 'Más información sobre “$name”';
  }

  @override
  String get extConfigureFooter =>
      'Introduzca la dirección del servicio y el token.La aplicación utiliza MCP para encontrar las herramientas del servicio.';

  @override
  String get extOfficialProviders => 'Proveedores oficiales';

  @override
  String get extOfficialTvmaze =>
      'Buscar TV shows y próximos episodios. consultas ir directamente a TVmaze.';

  @override
  String get extOfficialAnilist =>
      'Buscar información pública de anime. Las consultas van directamente a AniList.';

  @override
  String get extOfficialTavily =>
      'Busca la web con tu propia clave y cuota de Tavily.';

  @override
  String get extOfficialEnable => 'Permite';

  @override
  String get extOfficialConnectTavily => 'Conexión con Tavily';

  @override
  String get extOfficialGetKey => 'Obtener una clave API';

  @override
  String get extOfficialKey => 'Tavily API clave';

  @override
  String get extOfficialKeyNotice =>
      'OpenPlayX conserva la clave API sólo para la sesión actual de la aplicación. Introduzca de nuevo después de salir de la aplicación. La verificación ejecuta una búsqueda de Tavily y puede usar los créditos de su cuenta.';

  @override
  String get tavilyGetKeyStep => 'Obtener una tecla Tavily API';

  @override
  String get tavilyGetKeyStepHint =>
      'Inicie sesión en el panel de control de Tavily y copie su tecla API.';

  @override
  String get tavilyConnectStep => '2 Poner la llave y conectar';

  @override
  String get tavilyConnectStepHint =>
      'Ponga la clave en el campo de arriba, y luego seleccione Verificar y conectar.';

  @override
  String get extOfficialVerify => 'Verificar y conectar';

  @override
  String get extOfficialQuota =>
      'El servicio ha alcanzado su límite de solicitud o cuota. intente de nuevo más tarde.';

  @override
  String get extOfficialUpdateKey => 'Actualización API clave';

  @override
  String get extOfficialEnableTvmaze => 'Permite la transmisión';

  @override
  String get extOfficialEnableAnilist => 'Permite el aniquilamiento';

  @override
  String get extOfficialSearchTvmaze => 'Busca de TVMAZE';

  @override
  String get extOfficialSearchAnilist => 'Busca de AniLista';

  @override
  String get extOfficialSearchTavily => 'Buscar en Tavily';

  @override
  String get extPresets => 'Incluido con OpenPlayX';

  @override
  String get extPresetHint =>
      'Toca para agregar.No se necesita dirección ni token.';

  @override
  String get extServiceAddress => 'Dirección de Servicio';

  @override
  String get extAccessToken => 'Token de acceso';

  @override
  String get extNameOptional => 'Nombre (Opcional)';

  @override
  String get extDetected => 'Detectado';

  @override
  String get extTools => 'herramientas';

  @override
  String get extConnect => 'Conectar y detectar';

  @override
  String get scanStatusPending => 'No escaneado';

  @override
  String get scanStatusScanning => 'Escáner';

  @override
  String get scanStatusDone => 'Escáner completo';

  @override
  String get scanStatusFailed => 'El escáner falló';

  @override
  String get scanStatusInterrupted => 'Escáner interrumpido';

  @override
  String get scanRescanHint => 'Por favor, vuelva a escanear';

  @override
  String get libraryDbTooNew =>
      'La biblioteca fue creada por una versión más reciente. Por favor, actualice la aplicación.';

  @override
  String get errConfigUnknownFields =>
      'La configuración contiene campos desconocidos; el original debe mantenerse.';

  @override
  String get errRemoteKinds =>
      'El acceso remoto actualmente admite Jellyfin, Emby, Plex y SMB.';

  @override
  String get errRemoteProtocolMismatch =>
      'El protocolo de servicio remoto no coincide; SMB actualmente admite el modo solo remoto.';

  @override
  String get errConfigVersionNoOverwrite =>
      'Versión de configuración incompatible; no se puede sobreescribir.';

  @override
  String get errAddressRequired => 'Por favor, introduzca una dirección.';

  @override
  String get errTimeoutConcurrency =>
      'El tiempo de solicitud debe ser de 1 a 120 segundos y la concurrencia de 1 a 8.';

  @override
  String get errScopeCount =>
      'Define al menos un alcance de acceso; a un máximo de 100 ámbitos y 100 exclusiones.';

  @override
  String get errScopeRelative =>
      'Los ámbitos y las exclusiones deben ser caminos relativos dentro de la raíz; y no se permiten caminos absolutos.';

  @override
  String get errBrowseModeUnsupported =>
      'Este plugin no admite este modo de navegación.';

  @override
  String get errNoSearchIndex =>
      'Este plugin no proporciona búsqueda ni indexación de fondo todavía.';

  @override
  String get errLibraryNoDirPolicy =>
      'Las fuentes de la biblioteca aún no admiten políticas de carpetas.';

  @override
  String get errChooseLocalFolder => 'Por favor, seleccione una carpeta local.';

  @override
  String get errAddressRelativeSegments =>
      'La dirección no puede contener segmentos de camino relativos.';

  @override
  String get errInvalidServerAddress =>
      'Introduzca una dirección de servidor válida; coloque las credenciales en sus propios campos.';

  @override
  String get errSmbAddressFormat =>
      'SMB utiliza el puerto estándar 445: smb://host/share/optional-folder.';

  @override
  String errUserIdRequired(String kind) {
    return 'Por favor, introduzca el usuario $kind ID.';
  }

  @override
  String get errSftpUsernameRequired =>
      'Por favor, introduzca el nombre de usuario SFTP.';

  @override
  String get errServerAddressRequired =>
      'Por favor, introduzca la dirección del servidor.';

  @override
  String get errInvalidHost =>
      'Introduzca un IP, nombre de host o dirección de servidor válido.';

  @override
  String get errPortRange => 'El puerto debe ser de 1 a 65535.';

  @override
  String get errSmbPort =>
      'Sólo se admite el puerto estándar SMB 445 Usar una dirección sin un puerto personalizado, por ejemplo, 192.168.1.10 o smb://192.168.1.10/Movies.';

  @override
  String get errPathDots => 'El camino no puede contener “” o “...”';

  @override
  String get errSignInFailed =>
      'Verifique la cuenta y la contraseña, o autorice de nuevo.';

  @override
  String get errAddressRedirected =>
      'La dirección redirecciona. Introduzca el punto de entrada real del servidor.';

  @override
  String get errCannotConnectService =>
      'No se puede conectar al servicio. Compruebe la dirección y la red.';

  @override
  String get errConnectTimeout =>
      'La conexión se ha extinguido. por favor, intente de nuevo.';

  @override
  String errKindUsernameRequired(String kind) {
    return 'Por favor, introduzca el nombre de usuario $kind.';
  }

  @override
  String get errNoValidSignIn =>
      'El servidor no devolvió un resultado válido de inicio de sesión.';

  @override
  String get errPlexSessionExpired =>
      'Su inscripción ha expirado. Por favor, vuelva a conectarse a Plex.';

  @override
  String get errPlexServerUnreachable =>
      'No se puede conectar a este servidor Plex. Asegúrese de que esté en línea.';

  @override
  String errDlnaHttp(int status) {
    return 'La solicitud de dispositivo DLNA falló (HTTP $status).';
  }

  @override
  String get errDlnaForeignHost =>
      'El dispositivo DLNA devolvió una dirección en otro host.';

  @override
  String get errDlnaNotMediaServer =>
      'Este dispositivo no es un servidor de medios (no es un servicio de directorio de contenido).';

  @override
  String get errChooseFolder => 'Por favor, seleccione una carpeta.';

  @override
  String get untitled => 'Untítulo';

  @override
  String get errChooseVideoOrAudio =>
      'Por favor, seleccione un elemento de vídeo o audio.';

  @override
  String get errNoPlayableAddress =>
      'Este artículo no tiene una dirección jugable.';

  @override
  String get plexPartMedia => 'Medios de comunicación';

  @override
  String get errPathOutsideRoot =>
      'El camino está fuera de la raíz configurada.';

  @override
  String get errOutsideScope =>
      'Esta carpeta se encuentra fuera del área a la que esta conexión puede acceder.';

  @override
  String get errAttachmentTooLarge => 'Atracción demasiado grande';

  @override
  String errServiceAccessDenied(String service, int status) {
    return '$service denegado acceso (HTTP $status). Compruebe el nombre de usuario y contraseña.';
  }

  @override
  String get errFileNotFound => 'El archivo o la carpeta no existe.';

  @override
  String errServiceRequestFailed(String service, int status) {
    return '$service solicitud falló (HTTP $status).';
  }

  @override
  String get errFtpRefused => 'El servidor FTP rechazó la conexión.';

  @override
  String get errFtpLogin =>
      'FTP no logró el inicio de sesión. Compruebe el nombre de usuario y contraseña.';

  @override
  String get errFtpNoBinary =>
      'El servidor FTP no admite transferencias binarias.';

  @override
  String get errPathChars => 'La ruta contiene personajes no soportados.';

  @override
  String get errFtpNoPassive => 'El servidor FTP no admite el modo pasivo.';

  @override
  String get errFolderNotFoundOrDenied =>
      'La carpeta no existe o no tienes acceso.';

  @override
  String get errFtpList => 'FTP no pudo listar la carpeta.';

  @override
  String get errFtpNoResume =>
      'El servidor FTP no soporta la reanudación, por lo que la búsqueda no está disponible.';

  @override
  String get errFtpRead => 'No se puede leer este archivo FTP.';

  @override
  String get errFtpNoSize =>
      'El servidor FTP no reportó el tamaño del archivo, por lo que no puede reproducir.';

  @override
  String get errSftpLogin =>
      'SFTP no logró el inicio de sesión. Compruebe el nombre de usuario y contraseña.';

  @override
  String get errSftpDisabled => 'SFTP no está habilitado en el servidor.';

  @override
  String get errPathDenied => 'No hay permiso para acceder a esta vía.';

  @override
  String get errSftpRequest => 'SFTP solicitud fracasó.';

  @override
  String get errSftpConnect => 'SFTP La conexión falló.';

  @override
  String get errSftpPlay => 'No se puede reproducir este archivo SFTP.';

  @override
  String get errChooseFile => 'Por favor, seleccione un archivo.';

  @override
  String get errConnectionClosed => 'La conexión está cerrada.';

  @override
  String get errUnsafeResourceUrl =>
      'El servicio de medios de comunicación devolvió una dirección de recurso insegura.';

  @override
  String errMediaServerHttp(int status) {
    return 'La solicitud de servicio de medios falló (HTTP $status). Compruebe la dirección y credenciales.';
  }

  @override
  String get errServerArtworkUnavailable =>
      'Artwork del servidor no está disponible';

  @override
  String get errImageTooLarge => 'Imagen demasiado grande';

  @override
  String get errNoPlayableVersion => 'Este medio no tiene una versión jugable.';

  @override
  String get errReselectVersion =>
      'Vuelva a la biblioteca y seleccione otra versión.';

  @override
  String get errServerIdentityMismatch =>
      'La identidad del elemento del servidor no coincide';

  @override
  String plexPartLabel(int index, String container) {
    return 'Archivo $index · $container';
  }

  @override
  String get errNoPlayableFile => 'Este medio no tiene archivos reproducibles.';

  @override
  String get errMultiPartUnsupported =>
      'Este medio tiene varias versiones o partes, que aún no se pueden reproducir directamente.';

  @override
  String get errMetadataNotThisServer =>
      'La consulta de metadatos no pertenece a esta instancia de servidor';

  @override
  String get errArtworkNotThisServer =>
      'La obra de arte no pertenece a esta instancia del servidor';

  @override
  String get srcFieldFolder => 'Carpeta';

  @override
  String get srcFieldWorkgroup => 'Grupo de trabajo (opcional)';

  @override
  String get srcFieldRegion => 'Región (opcional)';

  @override
  String srcFieldRequired(String field) {
    return 'Por favor, introduzca el $field.';
  }

  @override
  String get errResourceNotThisSource =>
      'El recurso no pertenece a esta fuente de medios.';

  @override
  String get errOutsideAuthorizedFolder =>
      'El archivo se encuentra fuera de la carpeta autorizada.';

  @override
  String get errOutsideSmbShare =>
      'El camino está fuera de la distribución SMB configurada.';

  @override
  String get errSmbListShares =>
      'No se puede leer la lista de compartir. Introduzca el camino de la carpeta compartida en \"Advanced\" y intente de nuevo.';

  @override
  String get errSmbPlay => 'No se puede reproducir este archivo SMB.';

  @override
  String get errAttachmentNotFound => 'Anexo no encontrado';

  @override
  String get errInvalidFileName => 'Nombre de archivo Invalido.';

  @override
  String get errUnknownWriteShare => 'No puedo decidir a qué parte escribir.';

  @override
  String get errOpenPlayXFolderBlocked =>
      'Existe un archivo con el mismo nombre en la compartición, por lo que no se puede crear la carpeta OpenPlayX.';

  @override
  String get errTooManySameName =>
      'Hay demasiados archivos con el mismo nombre. Organiza primero la carpeta OpenPlayX.';

  @override
  String get errTempNameConflict =>
      'Conflicto de nombre de archivo temporal. Por favor, intente de nuevo.';

  @override
  String get errUploadIncomplete =>
      'La descarga fue incompleta; el archivo temporal fue descartado.';

  @override
  String get errSmbWrite =>
      'Escribir a SMB falló. Asegúrese de que la cuenta pueda escribir a esta parte.';

  @override
  String get errAttachmentTypeOrLimit =>
      'Tipo de apéndice no compatible o límite de lectura';

  @override
  String get errSourceMissing =>
      'La fuente de medios no existe o su configuración es incompatible.';

  @override
  String get errSourceKindChange =>
      'El tipo de fuente no se puede cambiar durante la edición.';

  @override
  String get errTokenRequired => 'Por favor, introduzca el token de acceso.';

  @override
  String get srcStatusDisabled => 'discapacitados';

  @override
  String get srcStatusReady => 'Listo';

  @override
  String get srcStatusFailed => 'La conexión falló';

  @override
  String get srcStatusInitialized => 'Listo para probar la conexión';

  @override
  String get srcStatusSaved => 'Salvado · No verificado todavía';

  @override
  String get errArtworkCacheLimit => 'Límite de caché de imagen no soportado.';

  @override
  String get errExtensions =>
      'Las extensiones de archivo pueden contener sólo letras, dígitos, - y +, hasta 256.';

  @override
  String get errSourceDisabled =>
      'La fuente de medios está desactivada; su configuración se mantiene.';

  @override
  String get errPluginDisabled =>
      'Este plugin está deshabilitado; se mantienen las configuraciones de instancia.';

  @override
  String get errTokenExpired =>
      'El token ha expirado. Por favor, actualice las credenciales.';

  @override
  String get errReselectLocalFolder =>
      'Seleccione de nuevo la carpeta local para restaurar el acceso.';

  @override
  String get errCredentialsUnavailable =>
      'Credenciales no están disponibles. Regístrate de nuevo o actualiza.';

  @override
  String get errInstanceChanged =>
      'Los ajustes de la instancia han cambiado. Por favor, intente de nuevo.';

  @override
  String get errRequestTimedOut => 'La solicitud se ha extinguido.';

  @override
  String get errSourceUnreachable =>
      'No se puede acceder a la fuente de medios. Compruebe la dirección, los permisos y las credenciales.';

  @override
  String get errInvalidPaging => 'Parámetros de pagos inválidos.';

  @override
  String get errInvalidSearchPaging => 'Buscar o pagar incorrectamente';

  @override
  String get errSearchUnsupported => 'Esta fuente no soporta la búsqueda';

  @override
  String get errMetadataUnsupported =>
      'Esta fuente no soporta la búsqueda de metadatos';

  @override
  String get errAttachmentsUnsupported =>
      'Esta fuente no soporta los anexos de lectura';

  @override
  String get errWriteUnsupported => 'Esta fuente no apoya la escritura.';

  @override
  String get errWriteTimeout =>
      'Los archivos temporales que comienzan con .openplayx- pueden permanecer en el servidor.';

  @override
  String get errSourceProxyMissing =>
      'Este servicio remoto no está disponible en el espacio actual. Compruebe el servicio y actualice en Configuración → Acceso remoto.';

  @override
  String get errReloadBeforeTest =>
      'Recarga la configuración antes de la prueba.';

  @override
  String get errTestTimeout => 'La prueba de conexión está terminada.';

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
      'El escaneo alcanzó el límite de 1000 páginas de carpetas.';

  @override
  String get errScanConfigChanged =>
      'Los ajustes de fuente cambiaron durante la exploración. Escanear de nuevo.';

  @override
  String get errTooManyQueued =>
      'Hay demasiadas solicitudes de cola para esta fuente. Trate de volver más tarde.';

  @override
  String get credNotRequired => 'No se necesitan credenciales de cuenta';

  @override
  String get credMissing => 'Credenciales desaparecidas';

  @override
  String get credConfigured => 'Credenciales guardadas · No verificado todavía';

  @override
  String get credExpiring => 'Token expira dentro de 7 días';

  @override
  String get credExpired => 'Token expirado';

  @override
  String get credRejected =>
      'Autenticación fallida · Actualización de credenciales';

  @override
  String get credVerified => 'Conexión verificada';

  @override
  String get errConfigDbTooNew =>
      'La base de datos de configuración local es de una versión más reciente. Por favor, actualice la aplicación.';

  @override
  String get errConfigVersionKept =>
      'Versión de configuración incompatible; se conservan los datos originales.';

  @override
  String get errInstanceMetaMismatch =>
      'La configuración de la instancia no coincide con sus metadatos.';

  @override
  String get errInstanceQuarantined =>
      'La configuración de la instancia es incompatible o dañada; fue aislada y los datos originales se conservaron.';

  @override
  String get errInstanceNoOverwrite =>
      'Una configuración de instancia con una versión incompatible no se puede sobreescribir.';

  @override
  String get errConfigChangedElsewhereEdit =>
      'La configuración se cambió en otra ventana. Reload antes de editar.';

  @override
  String get errConfigChangedDelete =>
      'La configuración se ha actualizado. Reload antes de borrar.';

  @override
  String get errDefaultInstanceChanged =>
      'La configuración de fuente predeterminada se ha actualizado. Por favor, cargue de nuevo.';

  @override
  String get errSettingsChangedElsewhere =>
      'Los ajustes se han cambiado en otra ventana.Por favor, cargue de nuevo.';

  @override
  String get pickerVideoAudio => 'Video y audio';

  @override
  String get pickerAllFiles => 'Todos los archivos';

  @override
  String get errSeriesIdentityConflict =>
      'Los conflictos de identidad de la serie o temporada';

  @override
  String get errInfoChangedReload =>
      'La información cambió. Reload y intente de nuevo';

  @override
  String get errWorkIdConflict =>
      'Trabajo ID conflicto; confirmación manual necesaria';

  @override
  String get errInvalidFieldValue => 'Valor de campo inválido';

  @override
  String get errPosterNotThisWork => 'El cartel no pertenece a esta obra';

  @override
  String get errRemoteConfigVersion =>
      'La configuración de acceso remoto tiene una versión incompatible o campos desconocidos.';

  @override
  String get errRemoteOutboundCredential =>
      'Incluye tanto el ajuste de “outbound” como sus credenciales.';

  @override
  String get errRemoteUuidPlacement =>
      'El UUID sólo puede almacenarse en la credencial.';

  @override
  String get errRemoteCredentialInvalid => 'Credencial remota inútil.';

  @override
  String get errRemoteProxiesInvalid =>
      'Los nombres de proxy deben ser no vacíos y únicos, y remotePort debe ser un puerto válido.';

  @override
  String get errRemotePolicyUnsupported =>
      'La política de conexión remota no es compatible.';

  @override
  String get errRemoteLanNeedsHttps =>
      'El acceso automático LAN necesita un punto final HTTPS y un certificado SHA-256.';

  @override
  String get errRemoteUnknownField => 'Campo de acceso remoto desconocido.';

  @override
  String get errRemoteChooseProxy =>
      'Seleccione el proxy para usar para el acceso remoto.';

  @override
  String get errRemoteEndpoint =>
      'El acceso remoto requiere un punto final de servicio válido HTTP(S) o SMB.';

  @override
  String get errRemoteProxyRef =>
      'Compruebe el nombre del proxy, remotePort y la referencia de credenciales.';

  @override
  String get errRemoteProxyHost =>
      'Host proxy inválido o longitud de configuración.';

  @override
  String get errRemoteTlsName => 'Nombre del servidor proxy TLS no válido.';

  @override
  String get errRemoteNeedsVless =>
      'Para vincular el dispositivo, configura una salida VLESS con TLS o REALITY y activa la verificación del certificado.';

  @override
  String get errRemoteCaPrivateKey =>
      'La configuración CA no puede contener una llave privada.';

  @override
  String get errRemoteRealityPublic =>
      'El cliente REALITY almacena solo parámetros públicos.';

  @override
  String get errRemoteAuthHeader =>
      'Los encabezados de transporte no pueden escribirse en la configuración de la ruta pública.';

  @override
  String get errRemoteTlsField => 'Campo de configuración TLS no soportado.';

  @override
  String get errRemoteConfigTooLarge => 'La configuración es muy amplia.';

  @override
  String get errRemoteInvalidJson =>
      'Invalid JSON.Paste las configuraciones completas exportadas por Relay.';

  @override
  String get errRemoteAppConfigShape =>
      'La configuración de la aplicación debe ser un objeto JSON con sólo “outbound” (objeto) y “proxies” (array).';

  @override
  String get errRemoteProxyShape =>
      'Cada proxy debe tener solo “nombre” (corte) y “remotePort” (porta).';

  @override
  String get errRemoteProxiesEmpty =>
      'Los proxy no pueden estar vacíos y los nombres deben ser únicos.';

  @override
  String get errRemoteOutsideEndpoint =>
      'La solicitud está fuera del punto final de servicio autorizado.';

  @override
  String get errRemoteCertMismatch =>
      'El certificado de servicio no coincide con la identidad emparejada.';

  @override
  String get errRemoteOutsidePaired =>
      'La conexión está fuera del servicio asociado.';

  @override
  String get errRemoteLanUnreachable =>
      'El servicio LAN es inaccesible o falla de verificación de la identidad.';

  @override
  String get errRemoteCellularBlocked =>
      'El acceso remoto a través de la celda está deshabilitado, o la red actual no se puede determinar.';

  @override
  String get errRemoteCellularUnknown =>
      'No se pudo determinar el estado celular, por lo que la conexión remota fue bloqueada.';

  @override
  String get errRemoteNoCore =>
      'Esta edificación carece del núcleo de conexión remota. Instale una edificación que incluya la caja de canciones.';

  @override
  String get errRemoteNativeConfigTooLarge =>
      'La configuración de la conexión remota es demasiado grande.';

  @override
  String get errRemoteCoreStart =>
      'El núcleo remoto no pudo comenzar. Compruebe la configuración de la ruta.';

  @override
  String get rtDisabled => 'discapacitados';

  @override
  String get rtUnchecked => 'No se comprobó';

  @override
  String get rtStarting => 'Inicio';

  @override
  String get rtBlocked => 'Necesita atención';

  @override
  String get rtError => 'Errores';

  @override
  String get rtDraining => 'Finalizar en';

  @override
  String get healthLastOk => 'Última conexión lograda';

  @override
  String get healthLocal => 'Este dispositivo';

  @override
  String get plgDraining =>
      'Nuevas llamadas bloqueadas; esperando la reproducción o las tareas para terminar';

  @override
  String plgDependencyBlocked(String name) {
    return 'La dependencia “$name” está desactivada o no está disponible';
  }

  @override
  String get plgNoInstanceAdded => 'No se ha añadido ninguna conexión';

  @override
  String get plgAllInstancesDisabled =>
      'Todas las conexiones están desactivadas';

  @override
  String get plgInstanceFailing => 'Una conexión fracasó';

  @override
  String get plgSomeInstancesBlocked => 'Algunas conexiones requieren atención';

  @override
  String get plgNfoInstance => 'Reglas de archivo adyacentes';

  @override
  String get plgNoTmdb => 'Esta edición no incluye las configuraciones TMDB';

  @override
  String get plgTmdbInstance => 'TMDB Instalaciones';

  @override
  String get plgTmdbNoToken => 'No hay token de acceso configurado';

  @override
  String get plgNoFfmpeg =>
      'Esta plataforma o construcción no incluye el procesamiento de medios FFmpeg';

  @override
  String get plgFfmpegInstance => 'Procesamiento de dispositivos';

  @override
  String get plgModelNotConfigured => 'No hay modelo ni clave configurada';

  @override
  String get plgNoSources => 'Esta edición no incluye fuentes de medios';

  @override
  String get plgNoAsr => 'Este sistema no incluye el reconocimiento de habla';

  @override
  String plgModelDetail(String model) {
    return 'Modelo $model';
  }

  @override
  String get plgLocalAsrUnavailable =>
      'El motor de reconocimiento local no está disponible';

  @override
  String get errTmdbTokenRequired => 'Configurar un token de acceso TMDB read';

  @override
  String get errQueryCancelled => 'La consulta fue cancelada';

  @override
  String get errTmdbResponseTooLarge => 'La respuesta TMDB es demasiado grande';

  @override
  String get errTmdbAuth => 'TMDB la autenticación falló. Actualiza el token';

  @override
  String get errTmdbNotFound => 'El artículo TMDB no existe';

  @override
  String get errTmdbRateLimited =>
      'Muchas solicitudes de TMDB. Trata de nuevo más tarde.';

  @override
  String get errTmdbUnavailable => 'TMDB no está disponible';

  @override
  String get errTmdbRequestFailed => 'La solicitud TMDB falló';

  @override
  String get errTmdbInvalidResponse => 'Formato de respuesta Invalido TMDB';

  @override
  String get errTmdbUnreachable => 'No se puede conectar al TMDB.';

  @override
  String get errTmdbNoAttachments => 'TMDB no lee los anexos de fuente';

  @override
  String get errTmdbInvalidIds =>
      'Invalid TMDB ID o número de temporada/episodio';

  @override
  String get errIdentifySeriesFirst =>
      'Identificar la serie primero, luego elegir la temporada y el episodio';

  @override
  String get errTmdbRefRequired => 'Los detalles necesitan una referencia TMDB';

  @override
  String get errTmdbInvalidIdentity =>
      'TMDB Identidad o título de artículo inválido';

  @override
  String get errNfoRefRequired =>
      'NFO detalles necesitan una referencia de anexo';

  @override
  String get errNfoParse => 'No se puede hacer el NFO';

  @override
  String get errNfoTooLarge => 'El NFO es más grande que 1 MiB';

  @override
  String get errNfoDtd =>
      'DTD y las declaraciones de entidad no están permitidas en NFO';

  @override
  String get errNfoTooManyNodes => 'El NFO tiene demasiados nodos';

  @override
  String get errNfoTooDeep => 'El NFO está niñado demasiado profundamente';

  @override
  String get errNfoType => 'Tipo de artículo NFO no soportado';

  @override
  String get errNfoFieldTooLong => 'Un campo NFO es demasiado largo';

  @override
  String get errInvalidMetadataQuery =>
      'Parámetros de consulta de metadatos inválidos';

  @override
  String get errMetadataQueryUnsupported =>
      'Esta instancia de metadatos no admite esa consulta';

  @override
  String get errMediaKindUnsupported =>
      'Metadatos para este tipo de medios no se admiten';

  @override
  String get errBackgroundIdentify => 'La identificación de fondo falló';

  @override
  String get errQueryStale => 'La solicitud expiró o fue cancelada';

  @override
  String get errTmdbConfigChanged => 'Las configuraciones de TMDB han cambiado';

  @override
  String get errRequeryCandidates => 'Buscan nuevamente candidatos';

  @override
  String get errChooseEpisodeFirst =>
      'Seleccione primero una temporada y un episodio específico';

  @override
  String get errCandidateNotThisQuery =>
      'El candidato no pertenece a esta consulta';

  @override
  String get errDetailIdentityMismatch =>
      'El detalle de la identidad no coincide';

  @override
  String get errReloadCandidates => 'Recargar a los candidatos';

  @override
  String get errInvalidLocalCandidate => 'Candidato Invalido Local';

  @override
  String get errChooseSeriesFirst => 'Seleccione una serie primero';

  @override
  String get errConfirmMatchFirst => 'Confirmar el partido primero';

  @override
  String get errCatalogTooLarge =>
      'El catálogo es demasiado grande. Añadir el alcance de los metadatos';

  @override
  String get errCursorStuck => 'El cursor de pagos no avanzó';

  @override
  String get errEpisodeSeasonMissing => 'La temporada del episodio no existe';

  @override
  String get errSourceConfigChanged => 'La configuración de la fuente cambió';

  @override
  String get errInvalidYear => 'Año Invalido';

  @override
  String get catSourceBrowse => 'Browse Folders';

  @override
  String get catSourceBrowseDesc =>
      'Listar las carpetas y archivos de esta fuente';

  @override
  String get catSourceResolve => 'juega';

  @override
  String get catSourceResolveDesc =>
      'Enviar el elemento seleccionado al jugador, estrictamente vinculado a su instancia';

  @override
  String get catSourceAttachments => 'Leer los apéndices';

  @override
  String get catSourceAttachmentsDesc =>
      'Leer archivos pequeños como NFO y subtítulos externos (tamaño limitado)';

  @override
  String get catSearchMedia => 'Buscar Medios';

  @override
  String get catSearchMediaDesc =>
      'Buscar películas y programas en el servidor';

  @override
  String get catMetadataLookup => 'Metadatos';

  @override
  String get catMetadataLookupDesc =>
      'Lectura de metadatos organizados por el servidor de medios';

  @override
  String get catSourceWrite => 'Escribe nuevos archivos';

  @override
  String get catSourceWriteDesc =>
      'Guardar clips de aplicaciones y descargas externas como archivos nuevos en una carpeta de origen; nunca sobreescribe archivos existentes y requiere confirmación';

  @override
  String get catSummaryLocal => 'Las carpetas en este dispositivo o montadas';

  @override
  String get catSummarySmb => 'Acciones de Windows y acciones NAS SMB';

  @override
  String get catSummaryWebdav =>
      'Dispositivos WebDAV en la nube o carpetas NAS';

  @override
  String get catSummaryFtp => 'FTP carpetas de servidor';

  @override
  String get catSummarySftp => 'Carpetas de servidor más de SSH';

  @override
  String get catSummaryS3 =>
      'S3-compatible buckets de almacenamiento de objetos';

  @override
  String get catSummaryPlex => 'Plex Media Servidores';

  @override
  String get catSummaryJellyfin => 'Jellyfin Media Server Servicio';

  @override
  String get catSummaryEmby => 'Servicio de Emby Media Server';

  @override
  String get catSummaryDlna => 'DLNA Servidores de medios en la red local';

  @override
  String get catDataLocal => 'Sólo lee las carpetas que autoriza.';

  @override
  String get catDataRemote =>
      'La Aplicación se conecta desde este dispositivo al servidor que configuró; los nombres de archivos y carpetas aparecen en los chats AI (sólo cuando se permite el uso de AI).';

  @override
  String get catNfoName => 'NFO Metadatos';

  @override
  String get catNfoSummary =>
      'Llega los archivos .nfo almacenados junto a sus videos';

  @override
  String get catNfoToggle =>
      'Borra estos datos en «Información multimedia importada». La búsqueda automática comparte esa configuración.';

  @override
  String get catNfoCap => 'Metadatos locales';

  @override
  String get catNfoCapDesc =>
      'Detalles de la película coinciden con los archivos cercanos NFO';

  @override
  String get catTmdbSummary =>
      'Ver películas y programas de la Base de Datos de la Película';

  @override
  String get catTmdbToggle =>
      'Eliminar el token de acceso para dejar de usar TMDB.La búsqueda automática no tiene un interruptor separado.';

  @override
  String get catTmdbData =>
      'Las búsquedas envían el título y el año analizados a TMDB, nunca archivos de contenido.';

  @override
  String get catTmdbCap => 'Ver metadatos';

  @override
  String get catTmdbCapDesc =>
      'Buscar y coincidir películas y programas; el anfitrión hace la escritura';

  @override
  String get catFfmpegName => 'FFmpeg Procesamiento de medios';

  @override
  String get catFfmpegSummary =>
      'Snapshots, probado, transcodificación y extracción de audio';

  @override
  String get catFfmpegData =>
      'Procesan los medios en este dispositivo; la salida se conserva en la carpeta de la aplicación.';

  @override
  String get catProbe => 'Prueba';

  @override
  String get catProbeDesc => 'Leer duración, codecs y pistas';

  @override
  String get catTranscode => 'Transcodificar';

  @override
  String get catTranscodeDesc =>
      'Transcodificar a un nuevo archivo con un preset';

  @override
  String get dvHdr10LossWarning =>
      'Solo se exporta HDR10. Se quitaron los metadatos Dolby Vision y la capa de mejora. Se pierde el detalle FEL.';

  @override
  String get catDetectSkips => 'Detectar intros y otros';

  @override
  String get catDetectSkipsDesc =>
      'Compare el audio de la temporada localmente y corrige los intervalos de salto';

  @override
  String get skipIntro => 'Skip Intro';

  @override
  String get skipOutro => 'Navegación Otros';

  @override
  String get skipAdjust => 'Ajuste de intervalos de skip';

  @override
  String get skipStartHere => 'Comienza en la posición actual';

  @override
  String get skipEndHere => 'Finalizar en la posición actual';

  @override
  String get skipDismiss => 'Ocultar durante esta reproducción';

  @override
  String get catExtractSubtitle => 'Extracción de subtítulos';

  @override
  String get catExtractSubtitleDesc =>
      'Exportación de pistas de subtítulos de texto incorporado o bitmap';

  @override
  String get catExtractAudio => 'Extracto de audio';

  @override
  String get catExtractAudioDesc =>
      'Exportar una pista de audio para reconocimiento o almacenamiento';

  @override
  String get catSnapshot => 'Captura';

  @override
  String get catSnapshotDesc => 'Capturar el marco en un momento dado';

  @override
  String get catAsrName => 'Reconocimiento del habla';

  @override
  String get catAsrSummary =>
      'Generar subtítulos y transcripciones en idioma original para videos';

  @override
  String get catAsrCapDesc =>
      'Generar subtítulos/transcripciones en el idioma original; sin traducción';

  @override
  String get catLlmName => 'Modelo de chat';

  @override
  String get catLlmSummary =>
      'Proporciona el modelo de lenguaje grande para el asistente AI';

  @override
  String get catLlmToggle =>
      'Configure o elimine el modelo en \"AI y modelos\"; nunca crea herramientas de razonamiento que se llamen a sí mismas.';

  @override
  String get catLlmData =>
      'El contenido del chat, los resúmenes de páginas y los resultados de las herramientas se envían al servicio de modelo configurado, lo que puede costar dinero.';

  @override
  String get catLlmCap => 'Chat Razonamiento';

  @override
  String get catLlmCapDesc =>
      'Generar respuestas y llamadas de herramientas para el asistente AI';

  @override
  String get catCategorySource => 'fuentes de medios';

  @override
  String get catCategoryMetadata => 'Metadatos';

  @override
  String get catCategoryMediaProcessing => 'Procesamiento de medios';

  @override
  String get catCategorySpeech => 'Subtítulo Reconocimiento';

  @override
  String get catLocationNetwork => 'Red de almacenamiento';

  @override
  String get catLocationSelfHosted => 'Servicio Autogestionado';

  @override
  String get catLocationCloudApi => 'Nubes API';

  @override
  String get webSearchPresetName => 'Web de búsqueda';

  @override
  String get webSearchCloudHint =>
      'Utilice la búsqueda web OpenPlayX sin una clave API.';

  @override
  String get errAssistantConfig =>
      'Introduzca una base HTTPS API válida URL (http sólo para un servidor en este dispositivo, como http://localhost:11434/v1), modelo y límite de salida (128–16384)';

  @override
  String get errExtRootAddress =>
      'Introduzca la dirección raíz del servicio, por ejemplo, https://bt.example.com';

  @override
  String get errExtHttpsRequired =>
      'Las direcciones públicas deben usar HTTPS; HTTP sólo está permitido para LAN o direcciones locales';

  @override
  String get errExtTokenRequired => 'Por favor, introduzca el token de acceso';

  @override
  String get errExtTimeout => 'Conexión TIME OUT';

  @override
  String get errExtUnreachable => 'No se puede conectar a esta dirección';

  @override
  String get errExtConnectorKeyMissing =>
      'No hay token de acceso en este dispositivo. Introduzca uno aquí o permita que este Conector sincronice contraseñas.';

  @override
  String get errExtTls => 'TLS Verificación de certificado fallida';

  @override
  String get errExtTooLarge => 'El servicio devuelve demasiados datos';

  @override
  String errExtRejected(String reason) {
    return 'El servicio rechazó la solicitud: $reason';
  }

  @override
  String errExtError(String code) {
    return 'El servicio devuelve un error ($code)';
  }

  @override
  String get errExtTokenInvalid => 'Token de acceso inválido';

  @override
  String get errExtNoMcp => 'Esta dirección no ofrece un punto final MCP';

  @override
  String get errArtworkCancelled => 'Carga de imágenes cancelada';

  @override
  String get errArtworkQuota => 'No hay suficiente espacio de cache de imagen';

  @override
  String get errArtworkUnauthorized =>
      'La dirección de imagen no está autorizada';

  @override
  String get errArtworkTypeSize => 'Tipo o tamaño de imagen inválido';

  @override
  String get errArtworkEmptyOrLarge =>
      'La imagen está vacía o demasiado grande';

  @override
  String get errArtworkContentType =>
      'Tipo de contenido de imagen no soportado';

  @override
  String get errArtworkDecodeSize =>
      'La imagen decodificada es demasiado grande';

  @override
  String get errArtworkWait => 'Espere a que la imagen finalice la carga';

  @override
  String get errLibraryClosing => 'La biblioteca se cierra';

  @override
  String get errNameRequired => 'Por favor, introduzca un nombre';

  @override
  String get errSeasonCycle =>
      'La fuente devolvió una relación de temporada / episodio circular';

  @override
  String get errInvalidPagingShort => 'Invalididad de pagos';

  @override
  String get errTitleRequired => 'Por favor, introduzca un título';

  @override
  String get errScanRunning => 'Ya está en marcha una escaneacin.';

  @override
  String get errFileSourceMissing => 'La fuente de archivo no existe';

  @override
  String get errFileSourceDisabled => 'La fuente de archivo está deshabilitada';

  @override
  String get errSourceScanDisabled =>
      'No está habilitado el escaneo para esta fuente';

  @override
  String get errScanTooLarge => 'El alcance del escáner es demasiado grande.';

  @override
  String get errScanBindingChanged =>
      'La conexión o la fuente de archivo cambió.';

  @override
  String get errSourceIdentityMismatch => 'La identidad de fuente no coincide';

  @override
  String get errSourceCursorStuck => 'El cursor de paging de fuente no avanzó';

  @override
  String get errScanIncomplete =>
      'El escáner no terminó. Compruebe la fuente y intente de nuevo';

  @override
  String get aiToolContextGet => 'Leer la página actual';

  @override
  String get aiToolSourceList => 'Lista de fuentes de medios';

  @override
  String get aiToolSourceBrowse => 'Browse Folletón';

  @override
  String get aiToolLibraryQuery => 'Biblioteca Querido';

  @override
  String get aiToolMediaGet => 'Ver los detalles de los medios';

  @override
  String get aiToolNfoRead => 'Leer NFO metadatos';

  @override
  String get aiToolSearchMedia => 'Buscar Medios';

  @override
  String get aiToolProgressQuery => 'Vea el progreso';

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
      'Capacidades de procesamiento de medios Query';

  @override
  String get aiToolMediaProbe => 'Análisis de los medios';

  @override
  String get aiToolMediaTranscode => 'Transcodificación / Clip';

  @override
  String get aiToolMediaExtractAudio => 'Extracto de audio';

  @override
  String get aiToolMediaSnapshot => 'Captura';

  @override
  String get aiToolMediaSaveToSource => 'Guardar de vuelta a la fuente';

  @override
  String get aiToolTaskGet => 'Tareas de procesamiento Query';

  @override
  String get aiToolTaskList => 'Listado de tareas de procesamiento';

  @override
  String get aiToolTaskCancel => 'Cancelar la tarea de procesamiento';

  @override
  String get aiToolTaskRetry => 'Reintentar el procesamiento';

  @override
  String get aiToolSpeechRecognitionStatus =>
      'Estatus de reconocimiento de habla de Query';

  @override
  String get aiToolSubtitleGenerate => 'Reconocer los subtítulos';

  @override
  String get aiToolTranscriptGenerate => 'Generar transcripciones';

  @override
  String get aiToolSubtitleTaskGet => 'Querer Subtítulo Tareas';

  @override
  String get aiToolSubtitleTaskCancel => 'Cancelar la tarea de subtitulación';

  @override
  String get aiToolSubtitleSave => 'Guardar subtítulos';

  @override
  String get aiToolPluginStatus => 'Ver el estado del plugin';

  @override
  String get aiToolMcpTavilyWebSearch => 'Web de búsqueda';

  @override
  String get aiToolWebFetch => 'Leer página web';

  @override
  String get aiArgQuery => 'Quería';

  @override
  String get aiArgUrl => 'URL';

  @override
  String get aiArgRange => 'Intervalo';

  @override
  String get aiArgEnd => 'Fin de';

  @override
  String get aiArgWholeMedia => 'Todos los medios';

  @override
  String get aiArgTime => 'tiempo';

  @override
  String get aiArgPosition => 'Posición';

  @override
  String get aiArgPreset => 'Presión';

  @override
  String get aiArgLanguage => 'lenguaje';

  @override
  String get aiArgFormat => 'Formato';

  @override
  String get aiArgSpeed => 'velocidad';

  @override
  String get aiArgVolume => 'Volumen';

  @override
  String get aiArgSwitch => 'Cambio';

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
  String get aiActivityAnswering => 'Responder';

  @override
  String get aiActivityRunningDefault => 'Corriente';

  @override
  String get aiReasoningStreaming => 'Pensando...';

  @override
  String get aiReasoningDone => 'pensamiento';

  @override
  String get aiReasoningUnderSecond => 'Pensar por menos de un segundo';

  @override
  String get aiStillRunning => 'La tarea sigue en segundo plano.';

  @override
  String get aiStatusQueued => 'Cueva';

  @override
  String get aiStatusPreparing => 'Preparando';

  @override
  String get aiStatusRunning => 'Corriente';

  @override
  String get aiStatusCancelling => 'Cancelación';

  @override
  String get aiStatusSucceeded => 'Sucedió';

  @override
  String get aiStatusFailed => 'Fracaso';

  @override
  String get aiStatusCancelled => 'Cancelación';

  @override
  String get aiStatusInterrupted => 'interrumpido';

  @override
  String get aiStageExtracting => 'extracción';

  @override
  String get aiStageUploading => 'Cargando';

  @override
  String get aiStageQueued => 'Cueva';

  @override
  String get aiStageTranscribing => 'Transcribiendo';

  @override
  String get aiStageFormatting => 'Formatos';

  @override
  String aiArgWaitValue(String seconds) {
    return 'Espera ≤${seconds}s';
  }

  @override
  String aiStepPreparing(String name) {
    return 'Preparación $name...';
  }

  @override
  String aiStepRunning(String name) {
    return 'Ejecutar $name...';
  }

  @override
  String aiStepWaiting(String name) {
    return '¿Puede ser $name?';
  }

  @override
  String aiStepFailed(String name) {
    return '$name No se puede';
  }

  @override
  String aiStepCancelled(String name) {
    return 'Cancelaciones $name';
  }

  @override
  String aiShowAll(int count) {
    return 'Mostrar todos ($count caracteres)';
  }

  @override
  String aiActivityPreparingTool(String name) {
    return 'Preparación: $name';
  }

  @override
  String aiActivityTool(String name) {
    return 'Encuentro: $name';
  }

  @override
  String aiActivityConfirm(String name) {
    return 'Esperando por ti: $name';
  }

  @override
  String aiStepNumber(int step) {
    return 'Paso $step';
  }

  @override
  String aiReasoningSeconds(int seconds) {
    return 'Pensado durante $seconds segundos';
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
  String get cloudJianguoyun => 'Jiangguoyun';

  @override
  String get cloud123 => '123 Nube de conducción';

  @override
  String get cloudJianguoyunHelp =>
      'Utilice su cuenta y una contraseña de la aplicación de terceros.La carpeta WebDAV predeterminada se puede cambiar.';

  @override
  String get cloud123Help =>
      'Introduzca el URL exacto y las credenciales proporcionadas por la consola oficial; la disponibilidad depende de su plan.';

  @override
  String get cloudPreset => 'WebDAV Preset';

  @override
  String get cloudCustom => 'Condiciones WebDAV';

  @override
  String get catSummaryCloudDrive =>
      'Navega y reproduce archivos en su disco en la nube.';

  @override
  String get cloudSignIn => 'Inscríbete con el browser';

  @override
  String get cloudSignInHelp =>
      'Seleccione la carpeta raíz de abajo.Para desconectar completamente OneDrive, también elimine esta aplicación en los permisos de su cuenta de Microsoft.';

  @override
  String get cloudNotConfigured =>
      'El registro en la nube no está disponible en esta construcción.El editor debe configurar una aplicación OAuth.';

  @override
  String get cloudSignInFailed =>
      'No se ha logrado la inscripción en la nube. Por favor, intente de nuevo.';

  @override
  String get cloudCallbackInvalid =>
      'No se pudo verificar el llamado de autorización.';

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
  String get cloudRoot => 'Selección de la carpeta root';

  @override
  String get cloudRootHelp =>
      'Abre una carpeta para seleccionarla como la raíz.Sólo se navegarán y escanearán los archivos debajo de esta carpeta.';

  @override
  String get cloudReauthorize =>
      'La autorización ha expirado o ha sido revocada.Por favor, vuelva a registrarse.';

  @override
  String get cloudPersonalOnly =>
      'Sólo se admiten cuentas personales de OneDrive.';

  @override
  String get cloudDisconnect => 'Desconectar la cuenta';

  @override
  String get cloudDisconnectHelp =>
      'Limpiará las credenciales locales y detendrá las solicitudes en la nube.También elimine esta aplicación en las autorizaciones de su cuenta de Microsoft o Dropbox para revocar la concesión de la plataforma.';

  @override
  String get plSwitchToLandscape => 'Cambiar de paisaje a paisaje';

  @override
  String get plSwitchToPortrait => 'Cambiar el retrato';

  @override
  String get followSystemOrientation => 'Seguir la orientación del sistema';

  @override
  String get aiUsePlatform =>
      'Utilización del servicio de la plataforma por defecto';

  @override
  String get aiUsePlatformHint => 'Número API URL, modelo, o clave necesaria.';

  @override
  String get aiPlatformService => 'Plataforma de Servicios';

  @override
  String get aiPlatformPrivacy =>
      'Las conversaciones y el contexto de las herramientas se envían a OpenPlayX Cloud. No API clave necesaria; sujeto a los límites de cuota y tarifas de la plataforma.';

  @override
  String get aiCustomService => 'Utilice su propio servicio AI';

  @override
  String get aiCustomServiceHint =>
      'Las conversaciones y el contexto de las herramientas se envían directamente a la dirección de API que has configurado. El proveedor factura o limita el uso. Con localhost, el límite depende de los recursos locales. Tu clave de API se queda en este dispositivo.';

  @override
  String get detailVideoFile => 'Vídeo archivo';

  @override
  String get detailNoCatalogInfo =>
      'No hay películas ni detalles de TV todavía.';

  @override
  String get detailPlaybackProgress => 'Progreso de reproducción';

  @override
  String get detailFiles => 'Video archivos';

  @override
  String get voiceSettings => 'Transcripción de voz';

  @override
  String get voiceSettingsHint =>
      'Después de la grabación, el audio se sube. Deja de editar el texto, o envíe para transcribir y enviar.';

  @override
  String get voiceSettingsError =>
      'Compruebe la dirección de transcripción, el modelo y la clave API en la configuración.';

  @override
  String get voiceStart => 'Inicio Entrada de voz';

  @override
  String get voiceStop => 'Parar y transcribir';

  @override
  String get voiceSend => 'Transcribir y enviar';

  @override
  String get voiceRecording =>
      'Grabación... Haga clic en parar para transcribir, o cancelar para descartar.';

  @override
  String get voiceTranscribing => 'Transcribiendo...';

  @override
  String get voicePreparing => 'Preparando el micrófono.';

  @override
  String get voiceUnsupported =>
      'La grabación de voz no es compatible en esta plataforma o dispositivo.';

  @override
  String get voiceRecorderMissing =>
      'La entrada de voz necesita el comando parecord. Instale el paquete pulseaudio-utils e inténtelo de nuevo.';

  @override
  String get voicePermission =>
      'Permite el acceso al micrófono en la configuración del sistema y intenta de nuevo.';

  @override
  String get voiceEmpty =>
      'No se ha reconocido ningún comentario.Pregúntese de nuevo.';

  @override
  String get voiceTooLarge =>
      'La grabación es demasiado grande.Por favor, grabe un mensaje más corto.';

  @override
  String get voiceRecordingError =>
      'No pudo grabar audio. Compruebe su micrófono y intente de nuevo.';

  @override
  String get voiceTranscriptionError =>
      'Verifique sus configuraciones de red y transcripción, luego intente de nuevo.';

  @override
  String get sourceCategoryMediaServer => 'Servidores de medios';

  @override
  String get sourceCategoryCloud => 'Almacenamiento en la nube';

  @override
  String get sourceCategoryLocal => 'Almacenamiento local';

  @override
  String get sourcePickerHelp =>
      'Elige una fuente y una carpeta multimedia. El escaneo solo crea un índice, sin descargar los archivos. Los vídeos aparecen en Inicio a medida que se encuentran.';

  @override
  String get sourceChooseMediaFolder => 'Seleccione la carpeta de medios';

  @override
  String get sourceAddFolderToLibrary => 'Agregar folletos a la biblioteca';

  @override
  String get sourceConnect => 'Conectado';

  @override
  String get homeAddSourceHelp =>
      'Agregue una carpeta de medios y sus vídeos aparecerán aquí como se encuentran.';

  @override
  String get addVideo => 'Añadir videos';

  @override
  String get addAndShowHome => 'Añadir y mostrar en Home';

  @override
  String get homeScanScope => 'Folleto de vídeo o biblioteca';

  @override
  String get homeScanScopeHelp =>
      'Los vídeos aquí y en subcarpetas aparecen en la Página principal. Seleccione una distribución, bucket o biblioteca a continuación si se le pide.';

  @override
  String get homeSavedConnections => 'Conexiones guardadas';

  @override
  String get homeBindingFailed =>
      'La conexión se ha guardado, pero no se han añadido videos a la página de inicio. Retirar aquí o seleccionar la conexión guardada de Añadir videos.';

  @override
  String homeFindingVideos(int count) {
    return 'Encuentros · $count encontrados';
  }

  @override
  String get homeScanInterrupted =>
      'Scan interrumpido. Los vídeos ya encontrados están disponibles.';

  @override
  String get homeNoVideos => 'No se han encontrado videos en este ámbito.';

  @override
  String get homeAdjustScope => 'Seleccione otra carpeta';

  @override
  String get remotePlatformTitle => 'Configuración de la plataforma';

  @override
  String get remotePlatformHint =>
      'Acceda para cargar los nodos y servicios de la plataforma Relay concedidos a este dispositivo.';

  @override
  String get remotePlatformLogin => 'Iniciar sesión';

  @override
  String get remotePlatformGoogle => 'Seguir con Google';

  @override
  String get remotePlatformApple => 'Seguir con Apple';

  @override
  String get remotePlatformSocialEmailRequired =>
      'Permita el acceso al correo electrónico y intenta de nuevo.Con Apple, compartir o ocultar tu correo electrónico funciona.';

  @override
  String get remotePlatformSocialFailed =>
      'No se pudo iniciar sesión. Vuelve a intentarlo.';

  @override
  String get remotePlatformSocialUnavailable =>
      'Este método de inicio de sesión aún no está disponible.';

  @override
  String get remotePlatformLogout => 'Cerrar sesión';

  @override
  String get remotePlatformRestore => 'Usar la configuración de la plataforma';

  @override
  String get remotePlatformActive => 'Configuración de la plataforma';

  @override
  String get remoteCustomActive => 'Usando la configuración personalizada';

  @override
  String get remotePlatformEmail => 'Cuenta de correo electrónico';

  @override
  String get remotePlatformAutomatic =>
      'Seleccionado automáticamente por su conector';

  @override
  String get remotePlatformNode => 'Nodo Relay';

  @override
  String get remotePlatformEmpty =>
      'No hay nodos Relay disponibles. Actualiza cuando un administrador active uno.';

  @override
  String get remotePlatformNoServices =>
      'Este dispositivo aún no tiene acceso a ningún servicio.';

  @override
  String get remotePlatformExpired =>
      'Actualiza para obtener las últimas configuraciones de la plataforma. Las últimas configuraciones todavía están en uso.';

  @override
  String remotePlatformRequestFailed(String code) {
    return 'Solicitud de plataforma fallida: $code';
  }

  @override
  String get remotePlatformNodeUnavailable =>
      'Esperando que su conector informe su nodo de relay';

  @override
  String get remoteNodeTest => 'Prueba de nodos';

  @override
  String get remoteNodeTestHint =>
      'Verifica la conexión de este dispositivo TCP/TLS a los nodos de relay. Compruebe los servicios domésticos por separado.';

  @override
  String get remoteNodeUnreachable => 'inaccesible';

  @override
  String remoteNodeLatency(int ms) {
    return '$ms ms';
  }

  @override
  String get remotePlatformNotLoaded =>
      'No se pudo cargar la configuración de la plataforma. Actualiza para volver a intentarlo.';

  @override
  String get remotePlatformRegister => 'Crear cuenta de la plataforma';

  @override
  String get remotePlatformRegisterHint =>
      'Introduzca su correo electrónico.Le enviaremos un código de 6 dígitos para finalizar la inscripción.';

  @override
  String get remotePlatformSendRegistration => 'Enviar código de verificación';

  @override
  String get remotePlatformRegistrationSent =>
      'Si este correo electrónico puede ser registrado, se ha enviado un código de verificación. Compruebe su carpeta de entrada y carpeta de spam.';

  @override
  String remotePlatformCodeSentTo(String email) {
    return 'Introduce el código de 6 dígitos enviado a $email y elige una contraseña. El código caduca a los 30 minutos.';
  }

  @override
  String get remotePlatformCode => 'Código de verificación';

  @override
  String get remotePlatformNewPassword => 'contraseña (al menos 12 caracteres)';

  @override
  String get remotePlatformConfirmPassword => 'Confirmar la contraseña';

  @override
  String get remotePlatformCompleteRegistration => 'Crear una cuenta';

  @override
  String get remotePlatformResendCode => 'Volver a enviar el código';

  @override
  String remotePlatformResendCodeIn(int seconds) {
    return 'Reenvío en $seconds s';
  }

  @override
  String get remotePlatformChangeEmail => 'Cambiar el email';

  @override
  String get remotePlatformInvalidCode =>
      'El código de verificación es incorrecto.';

  @override
  String get remotePlatformCodeExpired =>
      'El código ha caducado o se ha introducido mal demasiadas veces. Solicita un nuevo código.';

  @override
  String get remotePlatformPasswordTooShort =>
      'La contraseña debe tener al menos 12 caracteres.';

  @override
  String get remotePlatformPasswordMismatch => 'Las contraseñas no coinciden.';

  @override
  String get remotePlatformRegistered =>
      'Cuenta creada. Inicia sesión con la nueva contraseña.';

  @override
  String get remotePlatformInvalidEmail =>
      'Introduce una dirección de correo electrónico válida.';

  @override
  String get remotePlatformRegistrationFailed =>
      'No se pudo completar el registro. Inténtalo de nuevo.';

  @override
  String get remoteTabCloud => 'nube';

  @override
  String get remoteTabLocal => 'Importaciones locales';

  @override
  String get remoteModeActive => 'En uso';

  @override
  String get remoteModeInactive => 'No en uso';

  @override
  String get remoteCloudInactiveHint =>
      'El acceso remoto está utilizando la importación local. Permite que las configuraciones de la nube se alternen.';

  @override
  String get remoteLocalInactiveHint =>
      'El acceso remoto está utilizando la configuración en la nube. Permite que la importación local cambie.';

  @override
  String get remoteLocalEmptyHint =>
      'Importar configuraciones de Relay para usarlas para el acceso remoto inmediatamente.';

  @override
  String get remoteEnableCloud => 'Configuración de la nube';

  @override
  String get remoteEnableLocal => 'Permite la importación local';

  @override
  String get remoteEnableCloudConfirmTitle =>
      '¿Pase a la configuración de la nube?';

  @override
  String get remoteEnableCloudConfirmMessage =>
      'Los ajustes locales permanecen en este dispositivo. Puedes cambiar de nuevo en cualquier momento.';

  @override
  String get remoteEnableLocalConfirmTitle => '¿Pase a la importación local?';

  @override
  String get remoteEnableLocalConfirmMessage =>
      'Su cuenta en la nube permanece conectada.Puede cambiar de nuevo en cualquier momento.';

  @override
  String get remoteImportReplaceCloudTitle => 'Importar y cambiar a ella.';

  @override
  String get remoteImportReplaceCloudMessage =>
      'Comienza el acceso remoto a las configuraciones importadas de inmediato.';

  @override
  String get remoteClearActiveMessage =>
      'Elimina de este dispositivo la configuración importada y sus credenciales. El acceso remoto pasa a usar la configuración de la nube.';

  @override
  String get remoteSwitched => 'El cambio.';

  @override
  String get remoteSwitch => 'Cambio';

  @override
  String get tmdbCloudHint =>
      'OpenPlayX busca TMDB para usted sin una clave API. sólo se envían títulos, años, IDs y idioma.';

  @override
  String get tmdbLocalHint =>
      'Conecte directamente a TMDB con su propia tecla API.';

  @override
  String get voiceCloudHint =>
      'El audio se envía a través de OpenPlayX a OpenAI para la transcripción. No API clave necesaria.';

  @override
  String get voiceConnectionOk =>
      'El servicio de transcripción aceptó el audio de prueba.';

  @override
  String get voiceConnectionTimeout =>
      'Comprobar el punto final y la red, y luego intentar de nuevo.';

  @override
  String get voiceConnectionTestHint =>
      'Envía un segundo de silencio. no utiliza el micrófono ni almacena cambios.';

  @override
  String get llmModelSettings => 'Modelo de chat (LLM)';

  @override
  String get whisperModelSettings => 'Modelo de suspensión';

  @override
  String get assistantAdvancedSettings => 'Configuraciones avanzadas';

  @override
  String get settingsPlayer => 'Reproductor';

  @override
  String get settingsSubtitles => 'Subtítulos';

  @override
  String get connectorSources => 'por el conector';

  @override
  String get connectorSourceDiscovered =>
      'Descubierto automáticamente. Envío para seleccionar una carpeta.';

  @override
  String get connectorSourceLogin => 'Inscríbete y conecte';

  @override
  String get connectorSourceSetup => 'Servicio Connect';

  @override
  String get connectorSourceManaged =>
      'Las configuraciones del servicio son gestionadas por Connector. El inicio de sesión y las carpetas permanecen en este dispositivo.';

  @override
  String get connectorSourceHide => 'Esconderse en este dispositivo';

  @override
  String get connectorSourceHideHelp =>
      'Esto oculta la fuente de esta lista. Se mantienen los registros y las carpetas, y el contenido de la casa existente permanece disponible.';

  @override
  String get connectorSourcesHidden => 'Fuentes ocultas';

  @override
  String get connectorSourceRestore => 'Restauración';

  @override
  String get connectorSourceNoneHidden => 'No hay fuentes ocultas';

  @override
  String get connectorSourceDisabled => 'Servicio discapacitados';

  @override
  String get connectorSourceRemoved => 'Servicio eliminado';

  @override
  String get connectorSourceSync => 'Fuentes de sincronización';

  @override
  String get connectorSourceSyncFailed =>
      'No se puede sincronizar: se conserva la última lista de fuentes exitosas.';

  @override
  String get connectorSourceConnectionSettings => 'Configuración de conexiones';

  @override
  String get connectorSourceLoginHelp =>
      'Utilice la cuenta de servidor de medios Deje ambos campos vacíos para el acceso de invitados cuando se admita.';

  @override
  String get connectorSourceRemoteOnlyHelp =>
      'Este servicio utiliza actualmente el acceso remoto. SMB LAN La intercambio requiere un transporte local seguro soportado.';

  @override
  String get connectorSourcePending => 'Aún no conectado';

  @override
  String get connectorSourceLan => 'LAN conexión';

  @override
  String get connectorSourceRemote => 'Conexión remota';

  @override
  String get connectorSourceLoginDiscover =>
      'Inscríbete para descubrir las fuentes';

  @override
  String get connectorSourceDetails => 'Servicio Detalles';

  @override
  String get connectorSourceAccount => 'Verificación de la cuenta requerida';

  @override
  String get connectorSourceProtocolChanged =>
      'El tipo de servicio cambió. Reiniciar la conexión.';

  @override
  String get connectorSourceNotReady =>
      'El conector aún no ha informado de una ruta.';

  @override
  String get connectorSourceClearLocal =>
      'Borrar la configuración del dispositivo';

  @override
  String get connectorSourceClearLocalHelp =>
      'Limpiar el inicio de sesión y las carpetas de este dispositivo y ocultar la fuente. El conector todavía comparte el servicio.';

  @override
  String get asrPlatform => 'Reconocimiento en la nube';

  @override
  String get asrPlatformHint =>
      'No es necesario instalar. El audio se carga a la nube.';

  @override
  String get asrLocal => 'Modelo de dispositivo';

  @override
  String get asrLocalHint =>
      'Descarga primero un modelo. El audio permanece en este dispositivo.';

  @override
  String get asrCustom => 'Cajas API';

  @override
  String get asrCustomHint =>
      'Conecte su propio servicio de reconocimiento de voz usando un API compatible con OpenAI.';

  @override
  String get asrProtocol => 'API Protocolo';

  @override
  String get asrGenerateWhole => 'Generar subtítulos completos';

  @override
  String asrChunkProgress(String done, String total) {
    return '$done de $total segmentos hechos. Volver a continuar.';
  }

  @override
  String get asrBusyRetry =>
      'El servicio está ocupado. Vuelve a intentarlo para continuar desde donde se detuvo.';

  @override
  String get asrPlatformUnavailable =>
      'Se ha alcanzado el límite de reconocimiento en línea. Retirar más tarde o cambiar de servicios.';

  @override
  String get plPictureInPicture => 'Imagen en Imagen';

  @override
  String get plExitPictureInPicture => 'Salida en imagen';

  @override
  String get plPictureInPictureFailed =>
      'No se pudo iniciar la imagen en la imagen. Intente de nuevo.';

  @override
  String get alignTitle => 'Subtítulo Alineamiento';

  @override
  String get alignAuto => 'Alineación de referencia';

  @override
  String get alignManual => 'Manual de la ofensiva';

  @override
  String get alignHistory => 'Historia de Alineamiento';

  @override
  String get alignIntro =>
      'Seleccione un SRT que ya coincida con este vídeo y use el mismo idioma de diálogo.';

  @override
  String get alignSource => 'Subtítulo actual';

  @override
  String get alignReference => 'Seleccione la referencia SRT';

  @override
  String get alignStart => 'Inicio Alineación';

  @override
  String get alignReading => 'Leer los archivos de subtítulos...';

  @override
  String get alignMatching => 'Comprobar el horario y verificar el horario...';

  @override
  String get alignResult => 'Alignment listo para la previsión';

  @override
  String get alignReview => 'El alineamiento necesita un control';

  @override
  String get alignReviewHelp =>
      'Controla la versión de referencia y el idioma, o ajuste el retraso manualmente.';

  @override
  String get alignApply => 'Uso de copia alineada';

  @override
  String get alignPreview => 'Preview en el jugador';

  @override
  String get alignOriginal => 'Volver al original';

  @override
  String get alignApplied => 'Subtítulos alineados aplicados';

  @override
  String get alignPreviewing => 'Preview alineado subtitulado';

  @override
  String get alignRetained => 'Puedes volver a los subtítulos originales.';

  @override
  String get alignCoverage => 'Diálogo compartido';

  @override
  String get alignError => 'Anchor de salida P95';

  @override
  String get alignScale => 'Escala de Timeline';

  @override
  String get alignOffset => 'Desfase temporal';

  @override
  String get alignInvalid => 'Claves inválidas después del alineamiento';

  @override
  String get alignEvidence =>
      'Las métricas miden la concordancia con la referencia, no una probabilidad de corrección. Sólo se admiten correcciones fijas y lineales.';

  @override
  String get alignChooseFiles =>
      'Seleccione primero un subtitulo local SRT y una referencia diferente SRT.';

  @override
  String get alignInsufficient =>
      'Hay muy pocas líneas distintas que coinciden. Intente una referencia en el mismo idioma y versión.';

  @override
  String get alignReadFailed =>
      'No puede leer o procesar estos subtítulos. Utilice archivos UTF-8 SRT válidos hasta 4 MB y 12.000 pistas.';

  @override
  String get alignApplyFailed =>
      'No se pudieron cambiar los subtítulos. Comprueba la pista seleccionada y vuelve a intentarlo.';

  @override
  String get alignSourceChanged =>
      'El subtítulo seleccionado cambió. Restablecerlo o ejecutar el alineamiento de nuevo.';

  @override
  String get alignDelayHelp =>
      'Los valores positivos muestran subtítulos más tarde. los valores negativos los muestran antes.';

  @override
  String get alignHistoryEmpty =>
      'No se ha aplicado ningún alineamiento en esta sesión de reproducción.';

  @override
  String get alignHistorySession =>
      'El historial es para esta sesión de reproducción. Las copias generadas se conservan en el almacenamiento de la aplicación.';

  @override
  String get alignCollapse => 'Desaparece y continúa viendo';

  @override
  String get alignPreviewAnchor => 'Salta a una verificación de tiempo';

  @override
  String get alignReset => 'Retraso de retraso';

  @override
  String get alignReferenceSaved =>
      'Usar subtítulos de reconocimiento de habla guardados';

  @override
  String get alignTvNoReference =>
      'Aún no hay subtítulos de referencia. Obtén primero un SRT que coincida en los subtítulos en línea o usa el desfase manual.';

  @override
  String get alignNoSource =>
      'Elige un subtítulo SRT externo o guardado para sincronizarlo. Esta función admite pistas SRT independientes.';

  @override
  String get webPlaybackTitle => 'Reproducción web';

  @override
  String get webPlaybackDescription =>
      'Ver medios compartidos en un navegador en la misma red local.';

  @override
  String get webPlaybackEnabled => 'Activar la reproducción web';

  @override
  String get webPlaybackInterface => 'Interfaz de red';

  @override
  String get webPlaybackNoNetwork =>
      'No se encontró una dirección IPv4 local. Conéctate a tu red local y vuelve a intentarlo.';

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
      'Abre la dirección anterior en el otro dispositivo e introduce este código. Es válido durante 5 minutos.';

  @override
  String get webPlaybackRefreshCode => 'Nuevo código de vinculación';

  @override
  String get webPlaybackExpired =>
      'El código ha caducado. Genera otro código de vinculación.';

  @override
  String get webPlaybackShare => 'Carpetas compartidas';

  @override
  String get webPlaybackShareHelp =>
      'Solo se comparten las carpetas seleccionadas y activas. Si dejas de compartirlas, se detiene la reproducción.';

  @override
  String get webPlaybackNoScopes =>
      'Añade una carpeta a la biblioteca y escanéala antes de compartirla.';

  @override
  String get webPlaybackSessions => 'En reproducción';

  @override
  String get webPlaybackNoSessions =>
      'Actualmente no hay dispositivos que estén viendo.';

  @override
  String get webPlaybackEndSession => 'Detener la reproducción remota';

  @override
  String get webPlaybackDirect => 'Reproducción directa · Calidad original';

  @override
  String get webPlaybackKeepOpen =>
      'Mantén abierta la aplicación. Los formatos compatibles varían según el navegador.';

  @override
  String get webPlaybackHttpNotice =>
      'Usa una red local de confianza. El tráfico HTTP no se cifra. Si detienes el servicio, se desconectarán todos los dispositivos.';

  @override
  String get webPlaybackFailed =>
      'No se pudo actualizar la reproducción web. Comprueba la red y que el puerto 8090 esté libre.';

  @override
  String get webPlaybackCopied => 'Dirección copiada';

  @override
  String get webPlaybackStopped => 'Servicio desactivado';

  @override
  String get tvViewDetails => 'Ver detalles';

  @override
  String get tvSeekHint =>
      'Esquerda / derecha a la vista previa · Confirmar a buscar · Volver a cancelar';

  @override
  String get tvPreciseHint => 'Arriba para afinar';

  @override
  String get syncTitle => 'Espacio compartido';

  @override
  String get syncDescription =>
      'Compartir preferencias, identidades de recursos y ver el historial. credenciales del dispositivo y permisos permanecen locales.';

  @override
  String get syncEnable => 'Descarga de Space Sync';

  @override
  String get syncDisable => 'Pausa de sincronización';

  @override
  String get syncNow => 'Sincronizar ahora';

  @override
  String get syncEnabled => 'Espacio sincronizado permitido';

  @override
  String get syncDisabled => 'Space Sync se detiene';

  @override
  String get syncCoverageTitle => 'Qué síntesis';

  @override
  String get syncCoverageEntry => 'Qué síntesis';

  @override
  String get syncCoverageEntryHint =>
      'Ver, por tipo de fuente, si las conexiones, contraseñas, catálogos de medios y el historial de visualización se sincronizan.';

  @override
  String get syncCoverageIntro =>
      'Una vez que se inicia la sincronización, el espacio maneja las fuentes de medios de este dispositivo como se muestra a continuación.';

  @override
  String get syncCoverageSource => 'fuente';

  @override
  String get syncCoverageConnection => 'Conexión';

  @override
  String get syncCoverageSecret => 'Contraseña';

  @override
  String get syncCoverageLibrary => 'Medios y Historia';

  @override
  String get syncCoverageNetwork => 'SMB, WebDAV, FTP, SFTP, S3';

  @override
  String get syncCoverageMediaServers => 'Jellyfin, Emby y Plex';

  @override
  String get syncCoverageCloudDrives => 'OneDrive, Dropbox y Google Drive';

  @override
  String get syncCoverageLocal => 'Folletos locales, DLNA';

  @override
  String get syncCoverageAuto => 'Se unen';

  @override
  String get syncCoverageEncrypted => 'Encriptado';

  @override
  String get syncCoverageSynced => 'Síntomas';

  @override
  String get syncCoverageAccountFolder => 'Cuentas y Follet';

  @override
  String get syncCoverageSignInEach => 'Inscríbete en cada';

  @override
  String get syncCoverageStaysLocal => 'Este dispositivo';

  @override
  String get syncCoverageNotSynced => 'no';

  @override
  String get syncCoverageNoteSecrets =>
      'Las contraseñas y los tokens del servidor de medios se sincronizan cifrados con la clave espacial; el servidor nunca las ve. Las entradas de la unidad de nube se rotan, por lo que cada dispositivo se conecta a la misma cuenta.';

  @override
  String get syncCoverageNoteWebdav =>
      'WebDAV incluye Jianguoyun y 123 Cloud Drive.';

  @override
  String get syncCoverageNoteHistory =>
      'El historial de relojes local existente no se importa automáticamente.';

  @override
  String get syncCoverageNoteJoin =>
      'Cuando se une a un espacio existente, las fuentes existentes de este dispositivo se quedan fuera de él y vuelven si se deja.';

  @override
  String get syncCoverageNoteDelete =>
      'Eliminar una conexión sincronizada en un dispositivo solo la elimina de ese dispositivo.';

  @override
  String get syncCoverageAccept => 'Acuerda y continúa';

  @override
  String syncCatalogProgress(int done, int total) {
    return 'Catálogo de medios de descarga: $done / $total';
  }

  @override
  String syncFailure(String code) {
    return 'No se pudo completar la sincronización ($code). los datos en caché se conservan.';
  }

  @override
  String get syncMemberPaused =>
      'El plan de The Space ha expirado o ha cambiado, por lo que la sincronización se detiene para usted.';

  @override
  String get syncSources => 'Fuentes compartidas';

  @override
  String get syncResources => 'Recursos y ver historia';

  @override
  String get syncHistory => 'Ver historia';

  @override
  String get syncHistoryNotSynced =>
      'Este medio aún no está sincronizado. Compruebe su fuente y estado de sincronización en Configuración.';

  @override
  String get syncHistoryEmpty => 'No vea la historia todavía.';

  @override
  String get syncRestore => 'Restablecer este punto';

  @override
  String get syncRestoreConfirm =>
      '¿Quieres guardar la posición actual en el historial e iniciar una nueva sesión desde la posición elegida?';

  @override
  String get syncConflict => 'Un nuevo dispositivo cambió estos datos';

  @override
  String get syncConflictDescription =>
      'Revisa el estado más reciente antes de elegir qué cambios mantener.';

  @override
  String get syncKeepMine => 'Mantenga mi cambio';

  @override
  String get syncKeepCloud => 'Utiliza el estado de la nube';

  @override
  String get syncCandidates => 'Descarga offline de los candidatos';

  @override
  String get syncEmpty => 'Aún no compartió registros.';

  @override
  String get syncOnlyEpisode => 'Subtítulo elección: este recurso sólo';

  @override
  String get syncWholeSeries => 'Subtítulo de la selección: Serie completa';

  @override
  String get syncReplace => 'Confirmar la sustitución de contenido';

  @override
  String get syncReplaceConfirm =>
      '¿Registrar una nueva identidad de recurso para este contenido?El historial de reloj antiguo se mantendrá con el recurso original.';

  @override
  String get syncLegacyDatabase =>
      'Esta biblioteca más antigua requiere una migración explícita. sus datos se han conservado; se han hecho copias de seguridad antes de la conversión.';

  @override
  String get syncPublicTemplate =>
      'Modelo de fuente compartida y reglas de escaneo';

  @override
  String get syncScanRoots => 'Raíces relativas de escaneo (uno por línea)';

  @override
  String get syncScanExclusions => 'Exclusión relativa (uno por línea)';

  @override
  String get syncMediaOverrides => 'Obras de arte compartidas y metadatos';

  @override
  String get syncHidden => 'Ocultar en esta cuenta';

  @override
  String get syncTitleOverride => 'Título de la muestra';

  @override
  String get syncOverviewOverride => 'Descripción';

  @override
  String get syncArtworkKey => 'TMDB Pase de cartel (opcional)';

  @override
  String get syncDiscardCandidate =>
      'Mantenga el punto de nube y retenga el historial';

  @override
  String get syncStateWatched => 'Mark miró';

  @override
  String get syncStateUnwatched => 'Mark no se veía';

  @override
  String get syncStateClear => 'Borrar el progreso actual';

  @override
  String get syncDevice => 'Dispositivo';

  @override
  String get syncEvent => 'El evento';

  @override
  String get syncCurrent => 'Punto de resumen actual';

  @override
  String get syncRuleSaveFailed =>
      'La regla de subtítulos compartidos no se guardó; esta selección de reproducción permanece local.';

  @override
  String get syncRevoke => 'Revocación del acceso de sincronización';

  @override
  String get syncRevokeConfirm =>
      'Revoca el acceso de sincronización para este dispositivo? Sus datos en caché permanecen locales.';

  @override
  String get syncReactivate =>
      'Regístrate de nuevo para restaurar este dispositivo';

  @override
  String get syncDevices => 'Dispositivos de sincronización';

  @override
  String get syncThisDevice => 'Este dispositivo';

  @override
  String get syncSpaceTitle => 'Espacio compartido';

  @override
  String get syncSpaceDescription =>
      'Comparte tus medios y vea el historial en todos los dispositivos.';

  @override
  String get syncSpaceCreating => 'Crea tu espacio...';

  @override
  String get syncSpacePreparingDevice =>
      'Preparar este dispositivo para el acceso sincronizado y remoto...';

  @override
  String get syncSpaceCreate => 'Crear un espacio compartido';

  @override
  String get syncSpaceJoin => 'Unirse desde un nuevo dispositivo';

  @override
  String get syncSpaceCreateHint =>
      'No se necesita correo electrónico. Puede establecer una contraseña de espacio. Este dispositivo se convierte en administrador, y sus fuentes y historial de observación se mueven al nuevo espacio.';

  @override
  String get syncSpaceJoinHint =>
      'En un dispositivo que ya forme parte del espacio, escanea el código QR o introduce el código de vinculación para autorizar el acceso. Las fuentes y el historial de este dispositivo siguen siendo privados y vuelven a estar disponibles si sales del espacio.';

  @override
  String get syncSpaceRecover => 'Recuperar el espacio';

  @override
  String get syncSpaceEmailRegisterAction => 'Registro';

  @override
  String get syncSpaceEmailLoginAction => 'Signo en';

  @override
  String get syncSpaceRecoverAction => 'Recuperación';

  @override
  String get syncSpaceJoinAction => 'Encuentro';

  @override
  String get syncSpaceCreateAction => 'Creación';

  @override
  String get syncSpaceEmailRegisterHint =>
      'Regístrate con un código enviado a tu correo electrónico, y luego inicie sesión.';

  @override
  String get syncSpaceEmailRegister => 'Crear una cuenta de correo electrónico';

  @override
  String get syncSpaceEmailLoginHint =>
      'Para personas que ya tienen una cuenta de correo electrónico.';

  @override
  String get syncSpaceEmailLogin => 'Inscríbete con email';

  @override
  String get syncSpaceEmailFooter =>
      'Puede establecer una contraseña de espacio para desbloquear las contraseñas de servicio guardadas en los nuevos dispositivos.';

  @override
  String get syncSpaceEmailSection => 'Cuenta de correo electrónico';

  @override
  String get syncSpaceRecoverHint =>
      'Si vinculaste una dirección de correo, inicia sesión con ella. Si no, introduce el ID y la contraseña del espacio. El ID está en los ajustes del espacio.';

  @override
  String get syncSpaceJoinByDevice => 'Unirse desde otro dispositivo';

  @override
  String get syncSpaceJoinExisting => 'Unirse a un espacio existente';

  @override
  String get syncSpaceRecommended => 'Sin correo electrónico';

  @override
  String get syncSpaceRecoveryKey => 'Recuperación clave';

  @override
  String get syncSpaceRecoveryWarning =>
      'Mantenga esta clave en un lugar seguro. Puede conceder acceso a su espacio compartido. Si se pierde cada dispositivo y esta clave, el espacio no se puede recuperar.';

  @override
  String get syncSpaceNoKey =>
      'Este dispositivo no tiene una clave de recuperación guardada. Puede crear una clave de reemplazo.';

  @override
  String get syncSpaceCopyKey => 'Copia de clave';

  @override
  String get syncSpaceSavedKey => 'He guardado la llave';

  @override
  String get syncSpaceRotateKey => 'Reemplazar la clave de recuperación';

  @override
  String get syncSpaceRotateWarning =>
      'La clave de recuperación anterior dejará de funcionar. los dispositivos asociados permanecen conectados.';

  @override
  String get syncSpaceWaiting =>
      'Pídale a un administrador que abra Compartir y Sincronizar → Añadir un dispositivo en un dispositivo existente y escanee o introduzca este código.';

  @override
  String get syncSpaceExpires =>
      'No se comparte ningún dato hasta que un dispositivo existente lo apruebe.';

  @override
  String syncSpaceSafetyCode(String code) {
    return 'Código de seguridad $code';
  }

  @override
  String get syncSpaceKeyWaiting =>
      'En un dispositivo que ya sincronice contraseñas, abre Compartir y sincronizar → Gestionar dispositivos → Añadir dispositivo. Escanea este código QR y autoriza el acceso.';

  @override
  String get syncSpaceKeyMissing =>
      'Las contraseñas aún no se sincronizan con este dispositivo';

  @override
  String get syncSpaceKeyMissingDescription =>
      'Desbloquear este dispositivo con su contraseña espacial.';

  @override
  String get syncSpaceGetKey => 'Salir de otro dispositivo';

  @override
  String get syncSpaceApprove => 'Agregar un dispositivo';

  @override
  String get syncSpaceVerify =>
      'Comprueba el nombre del dispositivo y el código de vinculación. Si lo autorizas, podrá acceder a la biblioteca compartida y a los servicios multimedia remotos.';

  @override
  String get syncSpaceReject => 'rechazado';

  @override
  String get syncSpaceCode => 'Codificación de parejas';

  @override
  String get syncSpaceScan => 'Escanear el nuevo código del dispositivo QR';

  @override
  String get syncSpaceCameraFallback =>
      'La cámara no está disponible o se deniega el acceso. Regresar y introducir el código de apareamiento.';

  @override
  String get syncSpaceRequestFailed =>
      'Comprueba la conexión y la clave o el código. Si la solicitud de vinculación ha caducado o se ha rechazado, pide un nuevo código.';

  @override
  String get syncSpaceRetry => 'Obtenga un nuevo código';

  @override
  String get syncSpaceLeave => 'Desconectar este espacio';

  @override
  String get syncSpaceLeaveWarning =>
      'Para volver a unirse, inicie sesión con su correo electrónico vinculado o utilice el espacio ID y la contraseña de espacio. Desconectar termina la sincronización y el acceso remoto en este dispositivo. Elimina las fuentes del espacio, el historial de visualización y las configuraciones aquí y restaura su contenido local anterior.';

  @override
  String get syncSpaceLinkAccount =>
      'Enlace a una cuenta de correo electrónico';

  @override
  String get syncSpaceAccountLinked => 'Cuenta de correo electrónico enlazada';

  @override
  String get syncSpaceAccountDescription =>
      'Enlace a un correo electrónico para acceder a este espacio con él.';

  @override
  String get syncSpaceAccountConflict =>
      'Esta cuenta o espacio ya está vinculado.Use el espacio existente; los datos de diferentes espacios no se fusionan automáticamente.';

  @override
  String get remoteSpaceHint =>
      'El acceso remoto se otorga por su espacio. Gestionar dispositivos y acceso en la configuración de espacio.';

  @override
  String get remoteSpaceJoinHint =>
      'Únete a un espacio en Configuración para acceder automáticamente a sus servicios de medios remotos.';

  @override
  String get userFeedback => 'El feedback de los usuarios';

  @override
  String get userFeedbackPlaceholder =>
      '¿Qué ocurrió? ¿Qué esperaba? Por favor, evite contraseñas u otra información sensible.';

  @override
  String get userFeedbackName => 'Nombre (Opcional)';

  @override
  String get userFeedbackEmail => 'El correo electrónico (opcional)';

  @override
  String get userFeedbackSubmit => 'Envío de feedback';

  @override
  String get userFeedbackSuccess => '¡Gracias por tu feedback!';

  @override
  String get userFeedbackError =>
      'No se puede enviar feedback.Pregúntese de nuevo.';

  @override
  String get userFeedbackRequired => 'Por favor, introduzca una descripción.';

  @override
  String get userFeedbackRequiredLabel => ' (Se requiere el';

  @override
  String get userFeedbackUnavailable =>
      'El feedback no está disponible en este momento, por favor, intente de nuevo más tarde.';

  @override
  String get userFeedbackMessage => 'Descripción';

  @override
  String get updateCheck => 'Comprobar las actualizaciones';

  @override
  String get updateChecking => 'Verificación...';

  @override
  String updateAvailable(String version) {
    return 'Una nueva versión $version está disponible';
  }

  @override
  String get updateViewRelease => 'Ver actualizaciones';

  @override
  String get updateLater => 'Más tarde';

  @override
  String get updateIgnore => 'Ignorar esta versión';

  @override
  String get updateCurrent =>
      'Usted está utilizando la última versión disponible.';

  @override
  String get updateRequiredTitle => 'Actualización obligatoria';

  @override
  String get updateRequiredSync =>
      'Actualiza OpenPlayX para reanudar la sincronización del espacio.';

  @override
  String get updateAppleTvInstructions =>
      'En el Apple TV, abre App Store, busca OpenPlayX y selecciona Actualizar.';

  @override
  String get updateCheckFailed =>
      'No se pudo consultar las actualizaciones.Pregúntese de nuevo.';

  @override
  String get updateOpenFailed => 'No se pudo abrir la página de actualización.';

  @override
  String get connectorBindTitle => 'Conexión con conector';

  @override
  String get connectorBindHint =>
      'Genera un código de vinculación en la página de Connector. Luego escanéalo o introdúcelo aquí.';

  @override
  String connectorBindConfirm(String name, String space, String code) {
    return '¿Asociar “$name” a este Espacio?\n\nEspacio: $space\nCódigo del paquete: $code\n\nLos dispositivos en este Espacio podrán acceder a los servicios de medios publicados por este Conector.';
  }

  @override
  String get connectorBindApprove => 'Revisión y vinculación';

  @override
  String get connectorBindScan => 'Conexión de escaneo QR código';

  @override
  String get connectorBindDone =>
      'Conectividad: El conector terminará de conectarse automáticamente.';

  @override
  String get connectorBindInvalid =>
      'Introduzca un código de apareamiento válido de 10 caracteres o escanee su código QR.';

  @override
  String get connectorBindExpired =>
      'Este código de emparejamiento ha expirado o ya estaba en uso. Cree un nuevo código en el Conector.';

  @override
  String get connectorBindFailed =>
      'No se puede conectar este Conector. Compruebe su conexión y asegúrese de que este dispositivo sea un administrador de espacio.';

  @override
  String get connectorBindAdminRequired =>
      'Escanear el código de Connector en un dispositivo de administrador de espacio.';

  @override
  String get connectorKeyTitle => 'Autorizar la sincronización de contraseñas';

  @override
  String connectorKeyConfirm(String name) {
    return '¿Deja que “$name” sincronice las contraseñas de los medios?\n\nLa aplicación encripta la clave Espacio sólo para este Conector. utiliza la clave para compartir sus contraseñas de servicio de forma segura para que sus dispositivos puedan iniciar sesión. También puede descifrar otras contraseñas guardadas en el Espacio.';
  }

  @override
  String get connectorKeyApprove => 'Autorizaciones';

  @override
  String get connectorKeyNeedsScan =>
      'Escanea el código QR de Connector. Para compartir la clave de cifrado, es necesario escanear el código QR.';

  @override
  String get connectorKeyMissing =>
      'Desbloquear el espacio en este dispositivo, y luego intentarlo de nuevo.';

  @override
  String get syncCurrentAccountRole => 'El papel de la cuenta actual';

  @override
  String get syncDeviceRoleAdmin => 'Administrador';

  @override
  String get syncDeviceRoleMember => 'Miembro de la familia';

  @override
  String get syncDeviceRoleUnknown =>
      'Sin confirmar · sincroniza para comprobarlo';

  @override
  String get syncDeviceRolesHint =>
      'Un espacio puede tener varios administradores.Los administradores aprobarán los dispositivos y las conexiones de Connector; los miembros pueden sincronizar y reproducir los medios compartidos.';

  @override
  String get syncSpaceOverview => 'Detalles Espaciales';

  @override
  String get syncSpaceOverviewHint =>
      'Todo relacionado con este espacio: cuenta, dispositivos, conectores, servicios y recursos compartidos.';

  @override
  String get syncSpaceId => 'Espacio ID';

  @override
  String get syncSpaceLinkedEmail => 'Correo electrónico enlazado';

  @override
  String get syncSpaceNoEmail => 'No se vincula';

  @override
  String get syncSpaceE2eeKey => 'La clave final';

  @override
  String get syncSpaceKeyReady => 'Establecido';

  @override
  String get syncSpaceKeyBackedUp =>
      'Establecido · recuperable con la clave de recuperación';

  @override
  String get syncSpaceKeyNone => 'No se establece';

  @override
  String get syncSpaceRecoveryVersion => 'Versión de Recuperación de la clave';

  @override
  String get syncSpaceRoles => 'roles';

  @override
  String syncSpaceRoleCounts(int admins, int members) {
    return 'Admins $admins · Miembros $members';
  }

  @override
  String get syncSpaceResourceSummary => 'Recursos';

  @override
  String syncSpaceResourceCounts(int sources, int resources) {
    return 'Fuentes compartidas $sources · Recursos $resources';
  }

  @override
  String get syncSpaceConnectors => 'Conectores en Bound';

  @override
  String get syncSpaceNoConnectors =>
      'Ningún conector está vinculado a este espacio.';

  @override
  String get syncSpaceServices => 'Servicios de medios';

  @override
  String get syncSpaceNoServices => 'No hay medios de comunicación todavía.';

  @override
  String get syncSpaceStatusEnabled => 'Permitido';

  @override
  String get syncSpaceStatusDisabled => 'discapacitados';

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
  String get syncProgressUploads => 'Envíos del progreso de reproducción';

  @override
  String get syncProgressQueued => 'A la espera de subir';

  @override
  String get syncProgressQueuedHint => 'Carga automática cuando se conecta.';

  @override
  String get syncProgressUnmapped =>
      'A la espera de la inscripción de los medios';

  @override
  String get syncProgressUnmappedHint =>
      'Se espera automáticamente una vez que se registra el recurso.';

  @override
  String get syncProgressUploadsFooter =>
      'El progreso de la reproducción sólo. El progreso de la descarga de catálogo aparece en la parte superior.';

  @override
  String get serverEnvironment => 'Ambiente de servidor';

  @override
  String get serverProduction => 'Producción de servidores';

  @override
  String get serverTest => 'Servicio de prueba (api-local)';

  @override
  String get serverEnvironmentDescription =>
      'Reiniciar la aplicación después de cambiar de servidor.';

  @override
  String get serverSwitchTitle =>
      '¿Cambiar de servidor en el próximo lanzamiento?';

  @override
  String get serverSwitchDescription =>
      'Cada servidor tiene datos locales y credenciales separados. La primera visita al servidor de prueba comienza vacía. El cambio de vuelta restaura sus datos de producción. Los archivos de medios no se borran. Deje completamente todas las ventanas de la aplicación y reabre para aplicar el cambio.';

  @override
  String get serverRestartRequired => 'Reinicio requerido';

  @override
  String get serverRestartDescription =>
      'La selección se guarda. Desactivar completamente todas las ventanas de la aplicación y reabrir. Hasta entonces, esta aplicación continúa utilizando su servidor y datos actuales.';

  @override
  String get syncWatchGroup => 'Ver Grupo';

  @override
  String get syncWatchGroupDefault => 'Grupo de vigilancia de defecto';

  @override
  String get syncWatchGroupIndependent =>
      'Vea de forma independiente (nuevo grupo)';

  @override
  String get syncWatchGroupName => 'Nombre del grupo';

  @override
  String get syncWatchGroupHint =>
      'Dispositivos en un grupo compartido vigilan el progreso. Todos los grupos pueden ver los medios compartidos.';

  @override
  String get syncWatchGroupChangeHint =>
      'Este dispositivo utilizará el progreso del reloj del nuevo grupo.El progreso anterior y cualquier cosa que juegue ahora permanece con el grupo antiguo.';

  @override
  String get syncScanImage => 'Escanear el código QR de las fotos';

  @override
  String get syncScanImageFailed =>
      'No se ha encontrado el código QR válido. Seleccione una captura de pantalla de apareamiento actual.';

  @override
  String get spaceManagementTitle => 'Compartir y sincronizar';

  @override
  String get spaceHomeHint =>
      'Gestionar medios compartidos, grupos de observación y dispositivos conectados.';

  @override
  String get spaceFamilyWatching => 'Familiares mirando';

  @override
  String get spaceViewingGroups => 'Ver grupos';

  @override
  String get spaceDevicesTitle => 'Gestión de dispositivos';

  @override
  String get spaceMediaConnections => 'Medios de comunicación y conexiones';

  @override
  String get spaceSharedMedia => 'Contenido compartido';

  @override
  String get spaceConnections => 'Acceso remoto';

  @override
  String get spaceConnectionDetails => 'Conexión de relay y diagnóstico';

  @override
  String get spaceSettingsTitle => 'Configuración espacial';

  @override
  String get spaceSyncPreferences => 'Detalles de sincronización';

  @override
  String get spaceAccountRecovery => 'Gestión de Cuentas';

  @override
  String get spaceThisViewingGroup => 'El grupo de este dispositivo';

  @override
  String get spaceSearchResources => 'Buscar recursos por nombre';

  @override
  String get spaceShowMore => 'Mostrar más';

  @override
  String get subtitleSize => 'Tamaño Subtítulo';

  @override
  String get subtitleDefaultLanguage => 'Idioma predeterminado de subtítulos';

  @override
  String get asrOpenAiCompatible => 'Compatible con OpenAI';

  @override
  String get errSelectSmbShare => 'Seleccione primero un SMB compartir.';

  @override
  String get errConfigureSmbShare => 'Configurar una meta SMB compartida.';

  @override
  String get errTargetFolderIsFile => 'Target folder es un archivo.';

  @override
  String get errPartialDestinationChanged => 'El destino parcial cambió.';

  @override
  String get errInvalidDestinationName => 'Invalido destino archivo.';

  @override
  String get errWriteFolderRelative =>
      'La carpeta debe ser relativa a la raíz de origen.';

  @override
  String get errTransferTooLarge => 'El archivo es más grande de lo esperado.';

  @override
  String get errTransferIncomplete =>
      'La transferencia de archivos fue incompleta.';

  @override
  String get errDestinationNotDirectory => 'El destino no es un directorio.';

  @override
  String get errSourceNotWritable => 'La fuente de destino no es escritible.';

  @override
  String get errTransferCancelled => 'Traslado cancelado .';

  @override
  String get errTransferSameNameLimit => 'Muchos archivos con el mismo nombre.';

  @override
  String get syncEventPause => 'pausa';

  @override
  String get syncEventComplete => 'Completado';

  @override
  String get syncEventExit => 'Jugador cerrado';

  @override
  String get syncEventSeekBefore => 'Antes de buscar';

  @override
  String get syncEventProgress => 'El progreso salvado';

  @override
  String get syncEventStart => 'Se inició la reproducción';

  @override
  String get syncEventBackground => 'Aplicaciones Background';

  @override
  String get syncEventMarkWatched => 'marcado como observado';

  @override
  String get syncEventMarkUnwatched => 'marcado como no observado';

  @override
  String get syncEventClear => 'El progreso se aclaró';

  @override
  String get syncEventRestoreBefore => 'Antes de recuperar el progreso';

  @override
  String get syncEventRestore => 'Progreso restaurado';

  @override
  String get billingPaymentIssue =>
      'Hay un problema con su pago de renovación. Actualizar su método de pago donde se suscribió.';

  @override
  String get billingConfirmed => 'Su suscripción ha sido actualizada.';

  @override
  String get billingMemberCount => 'Los miembros del espacio';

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
      'Póngase en contacto con su administrador de espacio para cambiar el plan.';

  @override
  String get billingRelayContactAdmin =>
      'Este espacio ha agotado el tráfico de Relay. Contacta con un administrador del espacio o espera al siguiente periodo de facturación.';

  @override
  String get billingMemberLimit =>
      'Este espacio ha alcanzado su límite de miembros. Seleccione un miembro existente para este dispositivo o revise sus planes.';

  @override
  String get billingLocalPlayback =>
      'Los miembros comparten este plan. La reproducción local siempre está disponible.';

  @override
  String get billingFamilyPlans => 'Familia';

  @override
  String get billingContinue => 'Continúa';

  @override
  String get billingConfirmPlan => 'Confirmar el plan';

  @override
  String billingChannel(String channel) {
    return 'Canal de pago: $channel';
  }

  @override
  String get billingRenewalTerms =>
      'La facturación es mensual y la renovación, automática. Consulta el importe final y la fecha de renovación en el canal de pago.';

  @override
  String get billingChangeTerms =>
      'Al pagar, comprueba el importe final, los posibles ajustes proporcionales y la fecha en que se aplica el cambio.';

  @override
  String get billingCancelTerms =>
      'Desactiva la renovación automática donde contrataste la suscripción. El plan de pago sigue activo hasta el final del periodo de facturación y después se aplican los límites del plan gratuito.';

  @override
  String get billingManageTerms =>
      'Gestionar la renovación, actualizar su método de pago o ver las facturas en las que se suscribió.';

  @override
  String get billingTitle => 'Suscripción';

  @override
  String get billingLoginRequired =>
      'Inicie sesión y vincule su cuenta en la configuración de Espacio antes de comprar.';

  @override
  String get billingUnavailable =>
      'La información de suscripción no está disponible. Por favor, intente de nuevo más adelante.';

  @override
  String get billingNotConfigured =>
      'Las suscripciones aún no están disponibles.';

  @override
  String get billingRefresh => 'Actualizar el consumo';

  @override
  String get billingRestore => 'Restaurar compras';

  @override
  String get billingRestoreDone => 'Suscripción restaurada.';

  @override
  String get billingRestoreNothing => 'No hay compras para restaurar.';

  @override
  String get billingManage => 'Gestionar la suscripción';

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
  String get billingExpiry => 'El período actual termina';

  @override
  String billingNextPlan(String plan, String date) {
    return 'Cambios a $plan en $date';
  }

  @override
  String get billingScheduledPlan => 'Programado';

  @override
  String get billingMonthly => 'por mes';

  @override
  String get billingProcessing => 'A la espera de la confirmación de compra...';

  @override
  String get billingOriginalChannel =>
      'Gestiona la suscripción donde la contrataste.';

  @override
  String get billingStoreUnavailable =>
      'La tienda o los productos de suscripción no están disponibles en este dispositivo.';

  @override
  String get billingPurchaseFailed =>
      'No se pudo confirmar la compra. Actualiza o restaura las compras y vuelve a intentarlo.';

  @override
  String get billingPlanFree => 'Gratis';

  @override
  String get billingPlanFamily6 => 'Familiar Básico';

  @override
  String get billingPlanFamily12 => 'Familiar Plus';

  @override
  String get billingPlanRelay30 => 'Relay Básico';

  @override
  String get billingPlanRelay100 => 'Relay Estándar';

  @override
  String get billingPlanRelay500 => 'Relay Ampliado';

  @override
  String get billingRestoreBeforeChange =>
      'Restablezca tus compras antes de cambiar esta suscripción.';

  @override
  String get billingPurchaseInProgress =>
      'Una compra ya está en proceso de compra. Termina la compra o intenta de nuevo más tarde.';

  @override
  String get billingQuotaExhausted =>
      'Este espacio ha agotado el tráfico de Relay. Cambia de plan o espera al siguiente periodo de facturación.';

  @override
  String get billingIntro => 'Un poco más de espacio para todos en casa.';

  @override
  String get billingCurrentPlan => 'Plan actual';

  @override
  String get billingNoSubscription => 'No requiere suscripción';

  @override
  String get billingFreeDescription => 'Su uso, incluso sin suscripción.';

  @override
  String get billingChoosePlan => 'Elige tu plan';

  @override
  String get billingPricePending => 'Precio no disponible';

  @override
  String billingMonthlyTraffic(String amount) {
    return '$amount GB al mes';
  }

  @override
  String billingMembers(int count) {
    return '$count miembros de la familia';
  }

  @override
  String billingSpeed(String amount) {
    return 'Hasta $amount MB/s';
  }

  @override
  String get usageTitle => 'Uso';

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
  String get usageViewPlans => 'Ver planes';

  @override
  String get usageScope =>
      'Solo las transferencias a través de Relay oficial descuentan de este cupo. Las conexiones locales y los Relay propios se contabilizan por separado.';

  @override
  String get usageNotEnabled =>
      'El seguimiento del uso aún no está disponible. tu plan aparecerá aquí una vez que esté habilitado.';

  @override
  String get plAudioCdRequired =>
      'Los archivos CDA apuntan a un audio CD.Abre la pista desde una unidad óptica de Windows con el disco original insertado.';

  @override
  String get plProtectedAudioUnsupported =>
      'La reproducción de Protected Audible/AAX no es compatible; seleccione un archivo de audio no cifrado autorizado.';

  @override
  String get tvSettingsDescription =>
      'Ajuste la reproducción, los subtítulos, la apariencia y el compartir.\nAbre una configuración para más opciones.';

  @override
  String get videoCacheTitle => 'Caché de vídeo';

  @override
  String get videoCacheDescription =>
      'Guarda en este dispositivo los índices de vídeo, los datos vistos recientemente y los datos cargados por adelantado. La caché se conserva al reiniciar la aplicación.';

  @override
  String get videoCacheSize => 'Límite de la caché';

  @override
  String get videoCacheLimitDescription =>
      'Cuando se llena la caché, se borran automáticamente los datos de vídeo que llevan más tiempo sin usarse.';

  @override
  String get videoCacheUsed => 'Datos en caché';

  @override
  String get videoCacheClear => 'Borrar la caché de vídeo';

  @override
  String get videoCacheClearTitle => '¿Borrar la caché de vídeo?';

  @override
  String get videoCacheClearDescription =>
      'Borra los índices y fragmentos de vídeo en caché. Se conservan los archivos originales y el historial. Los vídeos en reproducción pueden pausarse brevemente mientras se vuelven a cargar.';

  @override
  String get videoCacheCleared => 'Caché de vídeo borrada.';

  @override
  String get videoCacheClearFailed =>
      'No se pudo borrar la caché de vídeo. Vuelve a intentarlo.';

  @override
  String get videoCacheDisabled => 'Desactivado';

  @override
  String get videoCacheUnavailable => 'No disponible';

  @override
  String get plInfoDynamicRange => 'Rango dinámico de fuente';

  @override
  String get plInfoVideoOutput => 'Exhibición de la salida';

  @override
  String get plInfoRenderer => 'Vídeo Render';

  @override
  String aiToolCallsSummary(int count) {
    return 'Llamadas de herramientas · $count';
  }

  @override
  String get aiReasoningDetails => 'Razonamiento';

  @override
  String get deviceEnrollmentTitle => 'Instalar este dispositivo';

  @override
  String deviceEnrollmentCount(int used, int limit) {
    return 'Dispositivos: $used/$limit';
  }

  @override
  String get deviceEnrollmentFull =>
      'Se ha alcanzado el límite de dispositivo. Seleccione un dispositivo para salir y reemplazarlo con este.';

  @override
  String get deviceEnrollmentAvailable =>
      'Puede continuar en este dispositivo, o seleccionar un dispositivo antiguo para reemplazarlo.';

  @override
  String get deviceEnrollmentReplace =>
      'Reemplazar el dispositivo seleccionado y continuar';

  @override
  String get deviceEnrollmentContinue => 'Continuar en este dispositivo';

  @override
  String get deviceEnrollmentConfirm =>
      'El dispositivo seleccionado se desconectará y perderá el acceso.El historial del reloj permanece, y este dispositivo utilizará su grupo de relojes.';

  @override
  String get deviceEnrollmentAuthRequired =>
      'Regístrate de nuevo con una cuenta de administrador de espacio para administrar dispositivos.';

  @override
  String get deviceEnrollmentRefresh => 'Dispositivos de refresco';

  @override
  String get spaceAutomaticSync => 'La sincronización automática está en';

  @override
  String get spaceAutomaticSyncHint =>
      'Los cambios se sincronizan automáticamente en el fondo.';

  @override
  String get spaceSyncWaiting => 'Esperando a que se sincronice';

  @override
  String get spaceSyncWorking => 'Sincronizando';

  @override
  String get pairingDeviceHeading => 'Añadir un dispositivo de reproducción';

  @override
  String get pairingDevicePrepare =>
      'En el nuevo dispositivo, seleccione Unirse a un espacio existente y deje el código QR en la pantalla.';

  @override
  String get pairingDeviceReview =>
      'Comprueba el nombre del dispositivo y elige su grupo de visualización. El dispositivo se unirá tras tu confirmación.';

  @override
  String get pairingConnectorHeading => 'Conectar tus servicios multimedia';

  @override
  String get pairingConnectorPrepare =>
      'En el gestor de Connector, abre Ajustes → Vinculación con el espacio → Crear código de vinculación. Deja el código en pantalla.';

  @override
  String get pairingConnectorReview =>
      'Compruebe el nombre de Connector antes de confirmar. Sus servicios de medios publicados estarán disponibles para este espacio.';

  @override
  String get pairingPrepare => 'Preparar el otro dispositivo';

  @override
  String get pairingConfirm => 'Revisar antes de confirmar';

  @override
  String get pairingManual => 'Introducir un código de vinculación';

  @override
  String get pairingCodeHint =>
      'Utilice el código mostrado en el otro dispositivo, o pega su enlace de apareamiento.La validez sigue al dispositivo generador; si expira, genera un nuevo código allí.';

  @override
  String get pairingReview => 'Siguiente: revisar los datos';

  @override
  String get pairingScanHint =>
      'Escanea el código QR del otro dispositivo. Podrás revisar los datos antes de añadir nada.';

  @override
  String get billingPrivacyPolicy => 'Política de Privacidad';

  @override
  String get billingTermsOfUse => 'Términos de uso';

  @override
  String get accountDeleteTitle => 'Eliminar la cuenta';

  @override
  String get accountDeleteDescription =>
      'Elimine permanentemente su cuenta y salga de todos los dispositivos.';

  @override
  String get accountDeleteConfirmBody =>
      'Su cuenta OpenPlayX se borrará permanentemente y se desconectará en todos los dispositivos. Cancelar cualquier suscripción activa por separado en la App Store, Google Play o en el sitio web en el que se suscribió.';

  @override
  String get accountDeleteConfirmAction => 'Eliminar de forma permanente';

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
      'Opcional. Utilice al menos 12 caracteres para desbloquear credenciales de servicio guardadas en nuevos dispositivos. Su contraseña de espacio no se envía al servidor.';

  @override
  String get spacePasswordUnlockHint =>
      'Introduce una vez la contraseña del espacio para desbloquear las contraseñas de servicio guardadas en este dispositivo.';

  @override
  String get spacePasswordConfirm => 'Confirmar la contraseña del espacio';

  @override
  String get spacePasswordPrevious => 'Contraseña actual del espacio';

  @override
  String get spacePasswordInvalid =>
      'La contraseña es incorrecta o la copia de seguridad cifrada ha cambiado. Vuelve a intentarlo.';

  @override
  String get spacePasswordLength =>
      'Utilice al menos 12 caracteres y no más de 1.024 bytes (UTF-8).';

  @override
  String get spacePasswordMismatch => 'Las contraseñas no coinciden.';

  @override
  String get spacePasswordForgot => 'He olvidado la contraseña del espacio';

  @override
  String get spacePasswordReset => 'Restablecer la contraseña del espacio';

  @override
  String get spacePasswordResetWarning =>
      'Reset reemplaza la clave de cifrado. Las credenciales de servicio cifradas guardadas tendrán que ser introducidas de nuevo; la biblioteca y el historial de visualización permanecen.';

  @override
  String get spacePasswordLegacyMissing =>
      'Obtenga acceso desde un dispositivo existente, o reseta con su cuenta de correo electrónico vinculada y introduzca de nuevo las credenciales del servicio.';

  @override
  String get spacePasswordFailed =>
      'Comprueba la conexión y vuelve a intentarlo. Si otro dispositivo ha cambiado la contraseña, vuelve a abrir esta página.';

  @override
  String get spacePasswordRemember =>
      'Si ningún dispositivo puede desbloquear el espacio, una cuenta de correo electrónico vinculada puede resetarlo, pero se deben volver a introducir las credenciales de servicio guardadas.';

  @override
  String get spacePasswordSpaceId => 'ID del espacio';

  @override
  String get spacePasswordRecoverHint =>
      'Si vinculaste una dirección de correo, inicia sesión con ella. Si no, introduce el ID y la contraseña del espacio. El ID está en los ajustes del espacio.';

  @override
  String get spacePasswordLegacyRecovery => 'Clave de recuperación antigua';

  @override
  String get spacePasswordSkip => 'Ahora no';

  @override
  String get spacePasswordSkipHint =>
      'Los dispositivos nuevos necesitan una contraseña o un token para cada servicio. Este dispositivo puede recordarlos.';

  @override
  String get extLocalToken => 'En este dispositivo se';

  @override
  String get extLocalTokenHint =>
      'Este token permanece en este dispositivo. Puedes usar el servicio sin tu contraseña espacial.';

  @override
  String get spacePasswordAnonymousSkipHint =>
      'Sin un correo electrónico vinculado o una contraseña de espacio, perder todos los dispositivos conectados significa que este espacio no puede ser recuperado.';

  @override
  String get flowNext => 'Continúa';

  @override
  String get flowDetails => 'Aprende más';

  @override
  String get flowEmailTitle => '¿Cuál es tu email?';

  @override
  String get flowEmailHint => 'Te enviaremos un código de verificación.';

  @override
  String get flowCodeTitle => 'Compruebe su correo electrónico';

  @override
  String get flowAccountTitle => 'Elige una contraseña para iniciar sesión';

  @override
  String get flowAccountHint =>
      'Al menos 12 caracteres, para iniciar sesión en su cuenta.';

  @override
  String get flowSyncTitle => '¿Sincroniza tus contraseñas de servicio?';

  @override
  String get flowSyncHint =>
      'Usado para recuperar este espacio y desbloquear las credenciales de servicio guardadas en nuevos dispositivos, separados de su contraseña de inicio de sesión de correo electrónico.';

  @override
  String get flowEnableSync => 'Activar la sincronización de contraseñas';

  @override
  String get flowNewTitle => 'Elige una contraseña para el espacio';

  @override
  String get flowNewHint =>
      'Al menos 12 caracteres. Usado para la recuperación de espacio en nuevos dispositivos, separado de su contraseña de inicio de sesión de correo electrónico.';

  @override
  String get flowConfirmTitle => 'Entra una vez más';

  @override
  String get flowConfirmHint =>
      'Vuelve a introducir la nueva contraseña del espacio.';

  @override
  String get flowUnlockTitle => 'Desbloquear contraseñas de servicio guardadas';

  @override
  String get flowUnlockHint =>
      'Sólo tienes que desbloquear una vez en este dispositivo.';

  @override
  String get flowCurrentTitle => 'Introduce la contraseña actual del espacio';

  @override
  String get flowCurrentHint =>
      'Verifique la contraseña y seleccione una nueva.';

  @override
  String get flowResetTitle =>
      '¿Volver a configurar la sincronización de contraseñas?';

  @override
  String get flowResetHint =>
      'Tendrás que volver a introducir las contraseñas de los servicios. Se conservan tu biblioteca y el historial de reproducción.';

  @override
  String get flowResetContinue => 'Seguir verificando la cuenta';

  @override
  String get flowResetVerify => 'Verifique su cuenta de correo electrónico';

  @override
  String get flowResetVerifyHint =>
      'Introduce la contraseña con la que inicias sesión en tu cuenta.';

  @override
  String get flowSpaceIdTitle => 'Introduce el ID del espacio';

  @override
  String get flowSpaceIdHint =>
      'Puedes consultarlo en los ajustes del espacio en tu dispositivo original.';

  @override
  String get flowPasswordSaved => 'Sincronización de contraseñas activada';

  @override
  String get flowPasswordChanged => 'Se ha cambiado la contraseña del espacio';

  @override
  String get flowPasswordReset =>
      'Restablecimiento de la contraseña del espacio';

  @override
  String get flowPasswordUnlocked => 'Este dispositivo está desbloqueado';

  @override
  String get flowAnonymousWarning =>
      'Si salta la contraseña, mantenga un dispositivo conectado. Sin correo electrónico o contraseña, perder todos los dispositivos significa que no puede recuperar este espacio.';

  @override
  String get flowNotNow => 'No ahora';

  @override
  String flowStep(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String get flowSyncOff => 'Sincronización de contraseñas desactivada';

  @override
  String get flowSyncOn => 'Sincronización de contraseñas activada';

  @override
  String get flowDeviceLocked => 'Desbloquear en este dispositivo';

  @override
  String get spaceHomeIdentity => 'Mi espacio';

  @override
  String get spaceHomeDaily => 'Utiliza en tus dispositivos';

  @override
  String get spaceHomeManage => 'Gestiona tu espacio';

  @override
  String get spaceHomeDevicesHint => 'Ver dispositivos en este espacio';

  @override
  String get spaceHomeMediaHint =>
      'Seleccione fuentes de medios para compartir y navegar por los medios compartidos';

  @override
  String get spaceHomeRemoteHint =>
      'Gestionar los conectores de casa, los servicios compartidos y el uso del relay';

  @override
  String get spaceHomeAccountHint => 'Gestión de correo electrónico y registro';

  @override
  String get spaceRemotePurpose =>
      'Recibe servicios de casa mientras está lejos';

  @override
  String get spaceRemoteHint =>
      'Conecte su Home Connector, luego utilice los servicios que publica.';

  @override
  String get spaceConnectorMeaning =>
      'Connector conecta a sus servicios domésticos';

  @override
  String get spaceConnectorMeaningHint =>
      'Conecta servicios domésticos como su NAS a este espacio.';

  @override
  String get spaceRelayMeaning => 'El relay proporciona el camino remoto';

  @override
  String get spaceRelayMeaningHint =>
      'Avanza las conexiones entre la aplicación y Connector; el nodo se selecciona automáticamente.';

  @override
  String get spaceRemoteEmpty =>
      'No hay dispositivos caseros conectados todavía';

  @override
  String get spaceRemoteEmptyHint =>
      'Sigue los pasos a continuación para instalar y conectar el Conector en su ordenador doméstico o NAS.';

  @override
  String get spaceDiagramPhone => 'tu teléfono';

  @override
  String get spaceDiagramForward => 'Envío remoto';

  @override
  String get spaceDiagramHome => 'En casa';

  @override
  String get spaceDiagramConnect => 'Servicios Conectados';

  @override
  String get spaceDiagramServices => 'Home Servicios';

  @override
  String get spaceDiagramAutomatic =>
      'El nodo de relay se selecciona automáticamente';

  @override
  String get spaceDiagramAccessible =>
      'Acceso remoto: la aplicación del teléfono se conecta a través de Relay a su conector de casa para acceder a los archivos o utilizar los servicios de descarga.';

  @override
  String get spaceDiagramExamples => 'Archivos / Medios / Descargas';

  @override
  String get spaceConnectorDownload => 'Descargar e instalar el conector';

  @override
  String get spaceConnectorDownloadStep => 'Descargar e instalar el conector';

  @override
  String get spaceConnectorBindStep => '2.- Conectarse con este espacio';

  @override
  String get spaceConnectorDownloadFailed =>
      'No se pudo abrir la página de descarga. por favor, intente de nuevo.';

  @override
  String get spaceConnectorAdd => 'Añadir conector';

  @override
  String get spaceAddDeviceHint =>
      'Escanear el código QR mostrado en el nuevo dispositivo.';

  @override
  String get spaceReviewDevice => 'Revisión del dispositivo';

  @override
  String get spaceDeviceGroupQuestion =>
      '¿Qué grupo debe utilizar este dispositivo?';

  @override
  String get spaceDeviceNewGroup => 'Crear un grupo de observación';

  @override
  String get spaceDeviceConfirm => 'Confirmar y agregar el dispositivo';

  @override
  String get spaceDeviceApproved =>
      'El dispositivo ha sido aprobado. Se unirá automáticamente.';

  @override
  String get syncSpaceJoining =>
      'Aprobación recibida. Configurar este dispositivo...';

  @override
  String get spacePairingUnavailable =>
      'Esta solicitud ya no está disponible. Solicite al nuevo dispositivo un código nuevo.';

  @override
  String get spacePairingKeyMismatch =>
      'El código QR y la solicitud no coinciden. Genera un nuevo código en el dispositivo que quieres vincular.';

  @override
  String get spaceRemoteStatusUnavailable =>
      'No se puede cargar el estado del conector';

  @override
  String get spaceRemoteNoPublishedServices => 'No hay servicios activos';

  @override
  String get spaceRemoteServicesPublished => 'Home Servicios Publicado';

  @override
  String get spaceRemotePublishedHint =>
      'Pruebe un servicio publicado desde otra red para comprobar el acceso remoto.';

  @override
  String get spaceRemoteSetupTitle => 'Instalar un conector';

  @override
  String get spaceRemoteInstallStepHint =>
      'Instale y arranque Connector en un dispositivo que permanece en casa.';

  @override
  String get spaceRemoteBindStepHint =>
      'Escanea el código QR o introduce el código de vinculación que muestra Connector.';

  @override
  String get spaceRemotePublishStep => '3 Publicar un servicio';

  @override
  String get spaceRemotePublishStepHint =>
      'En el gestor de conectores, añade y habilite los servicios que desea compartir.';

  @override
  String get spaceRemoteHowItWorks => 'Cómo funciona el acceso remoto';

  @override
  String get spaceRemoteMediaAccess => 'Acceso de los medios';

  @override
  String get spaceRemoteMediaAccessHint =>
      'Reproducir desde su biblioteca como de costumbre. OpenPlayX utiliza una conexión directa cuando está disponible y relay para fuentes publicadas cuando sea necesario.';

  @override
  String get spaceRemoteServiceAccess => 'API / MCP Acceso';

  @override
  String get spaceRemoteServiceAccessHint =>
      'Abre un servicio publicado en Ajustes → Complementos → Extensiones MCP para comprobar su conexión.';

  @override
  String get spaceRemoteOtherServices => 'Otros servicios publicados';

  @override
  String get spaceRemoteConnectorStatus => 'Conector de estado';

  @override
  String get spaceRemoteNoRelayReport => 'No hay conexión de relay aún.';

  @override
  String spaceRemoteLastRelayReport(String time) {
    return 'Último relay informe $time';
  }

  @override
  String get diagTitle => 'Diagnóstico';

  @override
  String get diagHealth => 'Sistema de salud';

  @override
  String get diagChecking => 'Verificación...';

  @override
  String diagIssues(int count) {
    return 'Artículos que necesitan atención: $count';
  }

  @override
  String get diagNoIssues => 'No hay problemas en los cheques verificados';

  @override
  String get diagNoVerifiedIssues =>
      'A la espera de los resultados verificados';

  @override
  String diagLastChecked(String time) {
    return 'Comentarios desactivados $time';
  }

  @override
  String diagLastSync(String time) {
    return 'Último intento de sincronización: $time';
  }

  @override
  String get diagPlaybackIssue => 'Reproducción y acceso';

  @override
  String get diagSources => 'fuentes de medios';

  @override
  String get diagSync => 'Espacio Sincronizado';

  @override
  String get diagPlayerStorage => 'Jugador y almacenamiento';

  @override
  String get diagExternal => 'AI y servicios externos';

  @override
  String get diagHealthy => 'Normales';

  @override
  String get diagAttention => 'Necesita atención';

  @override
  String get diagUnavailable => 'no disponible';

  @override
  String get diagUnconfigured => 'No configuran';

  @override
  String get diagUnknown => 'desconocido';

  @override
  String get diagRecorded =>
      'Basado en el último estado disponible para este dispositivo.';

  @override
  String get diagUnchecked => 'El último estado no se ha verificado.';

  @override
  String get diagTimeout =>
      'La verificación se ha terminado. Intente de nuevo o revise las configuraciones de conexión.';

  @override
  String get diagCheckFailed => 'La investigación no pudo confirmar una causa.';

  @override
  String get diagAccessDenied =>
      'Se denegó el acceso. Revise los permisos de fuente o vuelva a iniciar sesión.';

  @override
  String get diagFileMissing =>
      'Los medios solicitados no se pueden encontrar.';

  @override
  String get diagNoRoute =>
      'La ruta de conexión solicitada no está disponible.';

  @override
  String get diagSyncPending =>
      'Este dispositivo tiene cambios esperando para sincronizar.';

  @override
  String get diagSyncFailed => 'La última sincronización reportó un problema.';

  @override
  String get diagSpaceKey =>
      'Desbloquear el espacio en este dispositivo para sincronizar los datos protegidos.';

  @override
  String get diagProfile =>
      'El perfil de Relay no se pudo cargar o ha expirado.';

  @override
  String get diagRelayConfigured =>
      'Se ha configurado una ruta de relay. No se ha verificado el alcance en vivo.';

  @override
  String get diagPaymentIssue =>
      'La suscripción informó de un problema de pago.';

  @override
  String get diagLowDisk => 'El almacenamiento disponible es bajo.';

  @override
  String get diagUnknownDisk =>
      'Se admite la reproducción. La capacidad de almacenamiento no está disponible en este dispositivo.';

  @override
  String get diagUnsupportedPlayer =>
      'Este dispositivo no tiene un motor de reproducción compatible.';

  @override
  String get diagFolderReachable =>
      'Puede listar la carpeta de fuente utilizando su acceso actual.';

  @override
  String diagConfiguredCount(int count) {
    return 'Configuración: $count';
  }

  @override
  String diagPending(int count) {
    return 'Cambios en espera: $count';
  }

  @override
  String diagDisk(String amount) {
    return 'Disponible en este dispositivo: $amount GB';
  }

  @override
  String diagQuota(String amount) {
    return 'Permiso de relay restante: $amount GB';
  }

  @override
  String get diagSourceHint =>
      'Las verificaciones de carpetas están disponibles para las fuentes directas compatibles. Las fuentes remotas y en la nube utilizan su estado registrado más reciente.';

  @override
  String get diagCheckFolder => 'Verificar';

  @override
  String get diagRetrySync => 'Síntesis de retorno';

  @override
  String get diagOpenSettings => 'Configuraciones relacionadas abiertas';

  @override
  String get diagTechnical => 'Detalles Técnicos';

  @override
  String get diagReport => 'Informes y feedback';

  @override
  String get diagReportHint =>
      'Preview, copiar o adjuntar un informe de diagnóstico.';

  @override
  String get diagReportPreview => 'Informe previo';

  @override
  String get diagPrivacy =>
      'El informe incluye resultados de verificación y timestamps. El informe excluye nombres de fuente, caminos, direcciones, credenciales y contenido multimedia.';

  @override
  String get diagEnvironment => 'Incluye la aplicación y las versiones OS';

  @override
  String get diagSaveReport => 'Guardar informe JSON';

  @override
  String get diagExportFailed =>
      'No se pudo exportar el informe. Inténtalo de nuevo.';

  @override
  String get diagFeedbackPrivacy =>
      'OpenPlayX envía tu mensaje y cualquier informe seleccionado cuando selecciones Enviar.';

  @override
  String get diagReproSteps => 'Pasos para reproducir (opcional)';

  @override
  String get diagAttach => 'Informe Diagnóstico Adjunto';

  @override
  String diagLastObserved(String time) {
    return 'Último relay: $time';
  }

  @override
  String get diagConnectorReported =>
      'Un conector reportó un nodo de relay. No se ha verificado el alcance en vivo.';

  @override
  String get diagRecheckMedia => 'Revisa de nuevo los medios';

  @override
  String get diagRetryPlayback => 'Volver e intentar reproducir de nuevo';

  @override
  String get diagMediaAccess => 'Acceso a archivos';

  @override
  String get diagDirectPath => 'Camino directo';

  @override
  String get diagRelayPath => 'Ruta del reloj';

  @override
  String get diagDecoder => 'Decodificación';

  @override
  String get diagFileReachable =>
      'La fuente enumeró este elemento o el dispositivo abrió el archivo local.';

  @override
  String get diagDirectReachable =>
      'El punto final directo respondió con su identidad emparejada.';

  @override
  String get diagDirectUnavailable =>
      'No se pudo verificar el punto final directo desde este dispositivo.';

  @override
  String get diagRelayEntryReachable =>
      'La entrada del relay pasó la verificación TLS.El acceso a los medios todavía necesita verificación.';

  @override
  String get diagRelayEntryUnavailable =>
      'La entrada del relay no se pudo acceder ni verificar.';

  @override
  String get diagConnectorRecent =>
      'El Connector recientemente informó de su nodo de relay.';

  @override
  String get diagConnectorStale =>
      'Un conector no ha notificado su nodo de relay recientemente. Compruebe el servidor si la reproducción está afectada.';

  @override
  String get diagSyncConflict =>
      'Un cambio de configuración se enfrenta a otro cambio. Revisarlo en Space sync.';

  @override
  String get diagCodecUnverified =>
      'La compatibilidad del codec sólo se puede verificar abriendo los medios en el reproductor.';

  @override
  String get diagCompatibilityTried =>
      'El jugador ya ha probado un segundo motor de decodificación.';

  @override
  String get diagProtectedMedia =>
      'Este medio requiere un disco de audio o utiliza protección de copia no soportada.';

  @override
  String get diagExternalVerified =>
      'El directorio de modelos o la lista de herramientas confirmó la capacidad configurada.';

  @override
  String get diagExternalIncompatible =>
      'El servicio respondió, pero su directorio de modelos o lista de herramientas no coincidieron con la configuración.';

  @override
  String get diagNetworkUnavailable =>
      'La fuente no se pudo acceder a través de la conexión actual.';

  @override
  String get diagCodecs => 'Detectan códigos';

  @override
  String get diagCodecIdentified =>
      'Los metadatos del archivo identificaron estos codecs. El motor de reproducción todavía necesita verificar la decodificación.';

  @override
  String get remotePlatformForgotPassword => '¿Se olvidó la contraseña?';

  @override
  String get remotePlatformForgotPasswordHelp =>
      'Aún no se puede restablecer la contraseña desde la aplicación. Si has vinculado Google o Apple, inicia sesión con ese proveedor. Para unirte a un espacio existente, también puedes usar otro dispositivo o recuperar el acceso con la contraseña del espacio o la clave de recuperación.';

  @override
  String get remotePlatformEmailAlreadyRegistered =>
      'Este correo electrónico ya está registrado. Puedes cambiar directamente para iniciar sesión.';

  @override
  String get remotePlatformSwitchToLogin => 'Ir a iniciar sesión';

  @override
  String get syncFailureUnavailable =>
      'No se puede acceder al servicio de sincronización en este momento. Compruebe su red y intente de nuevo.Los datos caché se mantienen en este dispositivo.';

  @override
  String get syncFailureNetwork =>
      'La conexión de red falló durante la sincronización. Compruebe su red y intente de nuevo.';

  @override
  String get syncFailureAuth =>
      'Su sesión de sincronización ha expirado o necesita verificación. Por favor, inicie sesión o vuelva a verificar este dispositivo.';

  @override
  String get syncContinueLocal => 'Continuar con medios locales / cachés';

  @override
  String get spaceNotJoinedStatus => 'No en el espacio';

  @override
  String get pairingApproveAdminRequired =>
      'Sólo un administrador de Espacio puede agregar dispositivos. Aprobar desde un dispositivo de administrador o pedir ayuda a su administrador de Espacio.';

  @override
  String get pairingScanUnsupportedTv =>
      'El televisor no puede escanear códigos QR. Introduce el código de vinculación manualmente más abajo.';

  @override
  String get pairingScanUnsupportedPlatform =>
      'Esta plataforma no puede escanear códigos QR. Introduce el código de vinculación manualmente más abajo.';

  @override
  String get pairingScanErrorPermission =>
      'Se ha denegado el acceso a la cámara. Concédelo en los ajustes del sistema, elige una imagen con un código QR más abajo o vuelve atrás para introducir el código de vinculación.';

  @override
  String get pairingScanErrorUnsupported =>
      'No se detectó una cámara usable en este dispositivo o simulador. Seleccione una imagen QR a continuación, o vuelva a introducir el código de apareamiento manualmente.';

  @override
  String get pairingScanBackToManual =>
      'Volver e introducir el código manualmente';

  @override
  String get syncCoverageSummaryAutoTitle => 'Sincroniza automáticamente';

  @override
  String get syncCoverageSummaryAutoBody =>
      'Compartimentos de red y servidores de medios (Jellyfin, Emby, Plex): configuraciones de conexión, credenciales cifradas, catálogo de bibliotecas y historial de visualización de grupos.';

  @override
  String get syncCoverageSummaryReloginTitle =>
      'Regístrate de nuevo en cada dispositivo';

  @override
  String get syncCoverageSummaryReloginBody =>
      'Las unidades de nube sincronizan su configuración de cuenta y carpeta, pero la autorización de inicio de sesión permanece por dispositivo.';

  @override
  String get syncCoverageSummaryLocalTitle =>
      'Sólo permanece en este dispositivo';

  @override
  String get syncCoverageSummaryLocalBody =>
      'Las carpetas y archivos locales en este dispositivo nunca se cargan ni se sincronizan.';

  @override
  String get syncCoverageDetailsTitle =>
      'Tabla de sincronización completa y detalles';

  @override
  String get syncSpaceRolesPending => 'Confirmación de sincronización';

  @override
  String get spaceRemotePlainIntro =>
      'Accede y transmite su biblioteca de medios de la casa mientras está lejos de casa. Siga los pasos de configuración a continuación para conectar su servidor de la casa.';

  @override
  String get spaceRemoteStepDone => 'Listo';

  @override
  String get spaceRemoteStepPending => 'No he hecho';

  @override
  String get spaceRemoteBindDoneHint =>
      'Puedes conectar otro conector si es necesario.';

  @override
  String get removeSource => 'Eliminar la fuente';

  @override
  String removeSourceTitle(String name) {
    return 'Eliminar la fuente \"$name\"?';
  }

  @override
  String get removeSourceWillClearTitle =>
      'Los datos locales deben ser eliminados';

  @override
  String get removeSourceWillKeepTitle => 'Quedan sin tocar';

  @override
  String removeSourceClearConnectionItems(int fileSources) {
    return 'Configuración de la conexión, detalles de inicio de sesión y fuentes de archivos $fileSources (índice de biblioteca, progreso de reproducción e información de medios).';
  }

  @override
  String removeSourceActiveWorkNote(int playing, int running) {
    return '$playing reproducciones activas y $running solicitudes pueden terminar.';
  }

  @override
  String removeSourceClearFileSourceItems(int count) {
    return 'Índice de la biblioteca, registros de archivos, progreso de reproducción e información de medios para $count artículos vinculados.';
  }

  @override
  String get removeSourceKeepFilesDetail =>
      'Los archivos originales en su dispositivo, NAS, servidor de medios o almacenamiento en la nube no se borrarán.';

  @override
  String get sourceCommonSection => 'Fuentes comunes';

  @override
  String get scopeOverlapTitle => 'Follet range sobrepasa';

  @override
  String scopeOverlapExact(String name, String path) {
    return 'Ya se ha añadido como \"$name\" ($path).';
  }

  @override
  String scopeOverlapCoveredBy(String name, String path) {
    return 'Ya cubierto por la carpeta \"$name\" ($path).';
  }

  @override
  String scopeOverlapCovers(String name, String path) {
    return 'Contiene la subcarpeta ya agregada \"$name\" ($path).';
  }

  @override
  String scopeOverlapMore(int count) {
    return '$count más carpetas superpuestas';
  }

  @override
  String get scopeOverlapReuse => 'Reutilización existente';

  @override
  String get scopeOverlapAdjust => 'Adaptación de la selección';

  @override
  String get scopeOverlapContinue => 'Importar de todas formas';

  @override
  String get scanProgressTitle => 'Escaneo de carpetas';

  @override
  String get scanProgressDoneTitle => 'Escáner completo';

  @override
  String get scanProgressFailedTitle => 'El escáner falló';

  @override
  String get scanProgressScanningHint =>
      'Los vídeos aparecen como se encuentran. Puedes comenzar a navegar ahora o continuar en el fondo.';

  @override
  String get scanProgressDoneEmptyHint =>
      'No se han encontrado archivos de vídeo compatibles en esta carpeta.';

  @override
  String get scanProgressStartBrowsing => 'Inicio Browsing';

  @override
  String get scanProgressContinueInBackground => 'Seguir en el fondo';

  @override
  String get localChangeFolder => 'Cambiar el folleto';

  @override
  String get localSelectedFolderLabel => 'Folleto seleccionado';

  @override
  String get localFolderPickCancelled =>
      'Selección de la carpeta se canceló. Pulse arriba para seleccionar una carpeta.';

  @override
  String get localFolderPermissionDenied =>
      'Se denegó el permiso para acceder a esta carpeta. Permitir el acceso al almacenamiento en la configuración del sistema y intentarlo de nuevo.';

  @override
  String get localFolderNoVideos =>
      'No se encontraron archivos de vídeo compatibles en esta carpeta. Puedes seleccionar otra carpeta o agregar videos más tarde.';

  @override
  String get cloudSignInHelpOneDrive =>
      'Seleccione la carpeta raíz de abajo.Para desconectar completamente OneDrive, también elimine esta aplicación en los permisos de su cuenta de Microsoft.';

  @override
  String get cloudSignInHelpGoogleDrive =>
      'Acceso sólo para lectura a Google Drive. Seleccione la carpeta raíz de abajo después de iniciar sesión.Para revocar completamente el acceso, también elimine esta aplicación en los permisos de su Cuenta de Google.';

  @override
  String get cloudSignInHelpDropbox =>
      'Acceso a Dropbox solo para leer. Seleccione la carpeta raíz de abajo después de iniciar sesión.Para revocar completamente el acceso, también elimine esta aplicación en sus configuraciones de Dropbox Connected Apps.';

  @override
  String get cloudDisconnectHelpOneDrive =>
      'Limpiará las credenciales locales y detendrá las solicitudes de OneDrive.También elimine esta aplicación en los permisos de su cuenta de Microsoft para revocar la concesión de la plataforma.';

  @override
  String get cloudDisconnectHelpGoogleDrive =>
      'Limpiará las credenciales locales y detendrá las solicitudes de Google Drive.También elimine esta aplicación en los permisos de su Cuenta de Google para revocar la concesión de la plataforma.';

  @override
  String get cloudDisconnectHelpDropbox =>
      'Limpiará las credenciales locales y detendrá las solicitudes de Dropbox.También elimine esta aplicación en sus configuraciones de Dropbox Connected Apps para revocar la concesión de la plataforma.';

  @override
  String get cloudAuthStatusUnauthorized => 'No autorizado';

  @override
  String get cloudAuthStatusAuthorizing => 'Autorización ...';

  @override
  String get cloudAuthStatusAuthorized => 'Autorizado';

  @override
  String get cloudAuthStatusExpired => 'Expirado o revocado';

  @override
  String get cloudReauthorizeAction => 'Reautorizaciones';

  @override
  String cloudAuthorizedAccount(String account) {
    return 'Número de cuenta: $account';
  }

  @override
  String get cloudFolderSelectPrompt =>
      'Seleccione una carpeta a continuación para limitar el acceso, o guardar ahora para usar todos los archivos.';

  @override
  String get cloudUseAllFiles => 'Usar todos los archivos (root)';

  @override
  String get webdavPresetRequiredAccountHelp =>
      'Requiere. Introduce la cuenta de este servicio WebDAV.';

  @override
  String get webdavPresetRequiredPasswordHelp =>
      'Es necesario introducir la contraseña de la aplicación WebDAV.';

  @override
  String webdavPresetUrlExample(String url) {
    return 'Ejemplo URL: $url';
  }

  @override
  String get webdavPresetCredentialsRequired =>
      'Introduzca el nombre de usuario y contraseña de WebDAV.';

  @override
  String get s3AccessModeLabel => 'Modo de Acceso';

  @override
  String get s3ModeCredentials => 'Credenciales';

  @override
  String get s3ModePublic => 'Acceso público';

  @override
  String get s3ModeCredentialsHelp =>
      'Requiere la clave de acceso ID y la clave de acceso secreto para firmar solicitudes.';

  @override
  String get s3ModePublicHelp =>
      'Para buckets de lectura pública. No se requieren ni se envían claves de acceso.';

  @override
  String get s3AccessKeyHelp => 'Identifica tu cuenta S3 o usuario IAM.';

  @override
  String get s3SecretKeyHelp =>
      'La clave de acceso privado utilizada para firmar solicitudes (necesaria).';

  @override
  String get s3AccessKeyRequired => 'Introduce la clave de acceso ID.';

  @override
  String get s3SecretKeyRequired => 'Introduce la clave de acceso secreto.';

  @override
  String get plexSignedInAccount => 'La cuenta Plex';

  @override
  String get plexConnectDisabledSignIn =>
      'Inicia sesión en tu cuenta Plex para permitir la conexión.';

  @override
  String get plexConnectDisabledSelectServer =>
      'Seleccione un servidor Plex para permitir la conexión.';

  @override
  String get plUnmute => 'Inmutaciones';

  @override
  String get plErrorNetworkTitle => 'La conexión de red falló';

  @override
  String get plErrorNetworkHint =>
      'Compruebe su conexión de red o servidor y intente de nuevo.';

  @override
  String get plErrorAuthTitle => 'Inscripción expirada o acceso denegado';

  @override
  String get plErrorAuthHint =>
      'Regístrate de nuevo en esta fuente o compruebe sus permisos de archivo.';

  @override
  String get plErrorNotFoundTitle => 'Archivo no encontrado';

  @override
  String get plErrorNotFoundHint =>
      'El archivo puede haber sido trasladado, renombrado o eliminado. Volver a seleccionar otra fuente.';

  @override
  String get plErrorFormatTitle => 'Formato o codec no soportado';

  @override
  String get plErrorFormatHint =>
      'Este reproductor no pudo decodificar el formato de vídeo. Intente otra versión o ejecute el diagnóstico.';

  @override
  String get plErrorFallbackHint =>
      'Puede retrasar la reproducción, volver a los detalles para cambiar fuentes o ejecutar diagnósticos.';

  @override
  String get plErrorBackToDetail => 'Volver a los detalles';

  @override
  String get extVideoSearchEntry => 'Video de búsqueda externa';

  @override
  String get extDownloadTasksTitle => 'Tareas de descarga de video';

  @override
  String get extDownloadTasksEmpty =>
      'No hay tareas de descarga de video todavía.';

  @override
  String get extCreateDownloadTask => 'Descargar Tareas de Descarga';

  @override
  String get extTransferAwaitingPath =>
      'Traslado completado, esperando un camino accesible';

  @override
  String get extTransferPlayNow => 'Juega ahora';

  @override
  String get extTransferAddToLibrary => 'Añadir a la biblioteca';

  @override
  String get extTransferViewDetails => 'Detalles';

  @override
  String get extTransferTargetSource => 'Fuente objetivo';

  @override
  String get extTransferTargetFolder => 'Folleto de meta';

  @override
  String get aiStageConnecting => 'Conectando';

  @override
  String get aiStageDownloading => 'Descargar';

  @override
  String get aiStageWriting => 'Escribe';

  @override
  String get aiStageComplete => 'Completado';

  @override
  String get assistantAdvancedSettingsHint =>
      'El modelo de chat y la transcripción de voz se configuran de forma independiente.';

  @override
  String get advancedModeCloud => 'Categoría: Servicio Cloud';

  @override
  String advancedModeCustom(String model) {
    return 'Actualmente: Custom API · $model';
  }

  @override
  String get aiTabCustomApi => 'Cajas API';

  @override
  String get aiEnableCustomApi => 'Descargar canciones API';

  @override
  String get aiSettingsApplied => 'Guardado y activo.';

  @override
  String get statusBuiltInSupported => 'Construido en';

  @override
  String get statusInstanceConfigured => 'Conexión configurada';

  @override
  String get statusNoInstanceConfigured => 'Sin conexión';

  @override
  String get statusCurrentlyAvailable => 'Disponible ahora';

  @override
  String get plgLocalModelNotInstalled => 'Modelo local no instalado';

  @override
  String get plgInstallOrConfigure => 'Instalación / Configuración';

  @override
  String get asrProtocolOpenAiHint =>
      'Se requiere la URL del servicio y el modelo. Usa /audio/transcriptions. La clave de API es opcional en los servidores propios.';

  @override
  String get asrProtocolOpenPlayXHint =>
      'Se requiere la URL del servicio y el modelo. Usa las API /v1/capabilities y /v1/transcription-jobs de OpenPlayX.';

  @override
  String get asrServiceModelRequired => 'Introduzca un nombre de modelo.';

  @override
  String get asrServiceLanguageInvalid =>
      'Introduzca \'auto\' o un código de idioma de 2-3 letras (por ejemplo, zh, en).';

  @override
  String get asrServiceTestOk =>
      'La prueba de conexión ha pasado. Tapa Guardar para aplicar.';

  @override
  String get asrServiceTestUnauthorized =>
      'La autenticación falló. Compruebe su token de acceso.';

  @override
  String get asrServiceTestModelMissing =>
      'Conectado, pero el modelo especificado no está disponible en este servicio.';

  @override
  String get asrServiceTestUnreachable =>
      'No pudo acceder al servicio. Compruebe el URL y la red.';

  @override
  String get asrServiceTestTimeout => 'La conexión se ha extinguido.';

  @override
  String get asrServiceTestTlsFailed =>
      'TLS Verificación de certificado falló.';

  @override
  String get asrServiceTestFailed =>
      'La prueba de conexión falló. Compruebe el protocolo, URL, y las credenciales.';

  @override
  String get asrModeReady => 'Listo';

  @override
  String get asrModeNeedDownload => 'Modelo de descarga requerido';

  @override
  String get asrModeNeedConfig => 'Instalación del servicio requerido';

  @override
  String get pluginSetupSteps => 'Pasos de configuración';

  @override
  String get tmdbGoogleSignIn => 'Entra en el TMDB con Google';

  @override
  String get tmdbGoogleSignInHint =>
      'Regístrate en tu navegador y vuelve a este sitio.Suplícate este paso si ya estás conectado.';

  @override
  String get tmdbRequestToken => 'Solicitar y copiar el token';

  @override
  String get tmdbRequestTokenHint =>
      'Abre TMDB API Configuración y copie su API Token de Acceso a la Lectura una vez que esté disponible.';

  @override
  String get tmdbPasteToken => '3.Paste y verifica el token';

  @override
  String get tmdbPasteTokenHint =>
      'Ponerlo en el campo TMDB Token de acceso de lectura de arriba, y seleccione Verificar y guardar.';

  @override
  String get tmdbTabCustomToken => 'Términos de Términos de Términos (Direct)';

  @override
  String get tmdbEnableCustomToken => 'Descargar custom token';

  @override
  String get followSystemOrientationDescription =>
      'Cuando se apaga, la reproducción permanece en la orientación de la pantalla actual en lugar de rotar automáticamente; todavía se puede rotar manualmente en el reproductor.Toma efecto inmediatamente (la rotación manual se detiene para la reproducción actual).';

  @override
  String get videoCacheEmptyHint => 'No hay datos de vídeo en caché.';

  @override
  String videoCacheClearedDetail(String freed, String remaining) {
    return 'Espacio liberado: $freed. Espacio aún en uso: $remaining.';
  }

  @override
  String get subtitleDefaultLanguageDescription =>
      'Solo afecta a la selección automática de subtítulos. El idioma de la interfaz se configura por separado. «Sistema» usa el idioma del dispositivo. Si no hay coincidencias, se usa una pista forzada o predeterminada. Si tampoco hay ninguna, se desactivan los subtítulos.';

  @override
  String get subtitleSizePreviewLabel => 'Previsiones';

  @override
  String get subtitleSizePreviewSample => 'Vista previa de subtítulos';

  @override
  String get updateAppTitle => 'Actualizaciones de App';

  @override
  String get updateNotChecked => 'Toca para comprobar nuevas versiones.';

  @override
  String get userFeedbackContextTitle => 'Contexto diagnóstico';

  @override
  String get userFeedbackDraftRestored =>
      'El proyecto se conserva. se aclarará después de la presentación.';

  @override
  String get diagHealthyWithOthers =>
      'Los artículos verificados son sanos; algunos artículos no están verificados o no están configurados.';

  @override
  String get diagNoCheckedItems =>
      'No hay artículos sanos verificados todavía; algunos artículos no están verificados o no están configurados.';

  @override
  String diagCountHealthy(int count) {
    return 'En buen estado · $count';
  }

  @override
  String diagCountIssues(int count) {
    return 'Cuestiones $count';
  }

  @override
  String diagCountUnknown(int count) {
    return 'Descargar $count';
  }

  @override
  String diagCountUnconfigured(int count) {
    return 'No configure $count';
  }

  @override
  String get diagVerifyAllSources => 'Verificar todas las fuentes';

  @override
  String diagVerifyingSourcesProgress(int completed, int total) {
    return 'Verificando $completed/$total ...';
  }

  @override
  String get diagExternalServices => 'Servicios externos configurados';

  @override
  String get remotePlatformLoginOrRegister =>
      'Iniciar sesión o crear una cuenta con correo electrónico';

  @override
  String get remotePlatformNetworkRetry =>
      'La red no está disponible. Compruebe su conexión y intente de nuevo.';

  @override
  String syncSpaceExpiresIn(String remaining) {
    return 'El código expira en $remaining.No se comparte ningún dato hasta que un dispositivo existente lo apruebe.';
  }

  @override
  String get syncSpaceExpiresFallback =>
      'Este código de vinculación caduca. Los datos se comparten cuando se aprueba la solicitud desde un dispositivo que ya está en el espacio.';

  @override
  String get welcomeSyncRecoveryTitle =>
      'Síntomas de la sincronización espacial';

  @override
  String get welcomeSyncRecoveryAction => 'Recuperación de sincronización';

  @override
  String get spacePasswordSpaceIdRequired => 'Introduce el ID del espacio.';

  @override
  String get sourceVerifyAction => 'Verificar';

  @override
  String get sourceRepairAction => 'Corregir';

  @override
  String get browseFullPathTitle => 'Camino completo';

  @override
  String get browseViewFullPath => 'Ver el camino completo';

  @override
  String get savedConnectionIndexOnlyHelp =>
      'Seleccione una conexión guardada para seleccionar una carpeta. El escáner solo crea un índice y no descarga ni modifica sus archivos.';

  @override
  String scanScopeCurrentTarget(String path) {
    return 'Pista de destino: $path';
  }

  @override
  String get smbUnsupportedPortInline =>
      'Sólo se admite el puerto estándar SMB 445 en este momento. Eliminar el puerto personalizado, por ejemplo, 192.168.1.10 o smb://192.168.1.10/Movies.';

  @override
  String get remoteRelayLastCheck => 'Comprobar el estado del relay';

  @override
  String remoteRelayLastCheckedAt(String time) {
    return 'Última visita: $time';
  }

  @override
  String get remoteRelayNotChecked =>
      'Aún no se ha comprobado. Actualiza para comprobar el estado de Relay.';

  @override
  String get remoteRelayUnconfigured =>
      'El relay no está configurado para este espacio.';

  @override
  String get remoteRelayCheckFailed =>
      'No se pudo comprobar. Actualiza para volver a intentarlo.';

  @override
  String billingRelayRemaining(String amount) {
    return 'Quedan $amount GB';
  }

  @override
  String get homeSyncOfflineLocalEmpty =>
      'El espacio permanece conectado: puede abrir un archivo de vídeo local para reproducirlo.';

  @override
  String get librarySearchNoResultsHint =>
      'Pruebe una palabra clave diferente o borre la búsqueda para navegar por su biblioteca.';

  @override
  String get libraryBrowseAllMovies => 'Todas las películas';

  @override
  String get libraryBrowseAllShows => 'Todas las series';

  @override
  String get libraryBrowseUnwatched => 'Sin ver';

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
  String get detailPlayFromBeginning => 'Jugar desde el principio';

  @override
  String get extDownloadConfirmTitle => 'Descargar Tareas de Descarga';

  @override
  String get extDownloadTargetVideo => 'Vídeo objetivo';

  @override
  String get extDownloadSummary => 'Resumen de tareas';

  @override
  String get extDownloadSubmit => 'Inicio Descarga';

  @override
  String get extDownloadCreateFailed =>
      'No se pudo crear la tarea de descarga. Compruebe las configuraciones y intente de nuevo.';

  @override
  String get extStatusNeedsAuth => 'Autorización requerida';

  @override
  String get extStatusConnectFailed => 'La conexión falló';

  @override
  String get extStatusUnknown => 'Estado desconocido';

  @override
  String get aiToolsExpandDetails =>
      'Mostrar detalles de la herramienta avanzada AI';

  @override
  String get aiToolsCollapseDetails =>
      'Ocultar detalles de la herramienta avanzada AI';

  @override
  String detailViewAllSeasonEpisodes(String season, int count) {
    return 'Ver todos los $count en $season';
  }

  @override
  String get aiTestBeforeSaveHint =>
      'Puede probar la conexión primero.La prueba no se salva automáticamente —tappe en Guardar para aplicar.';

  @override
  String get statusConnectionUnverified => 'Conexión no verificada';

  @override
  String get diagSourceNotVerified =>
      'No verificado todavía · Toque en Verificar para verificar la conexión';

  @override
  String get diagSourceNotVerifiedRemote =>
      'No verificado todavía · Verificado automáticamente en el próximo acceso';

  @override
  String get diagSourceLastOk =>
      'Último acceso logrado · No re-verificado en esta sesión';

  @override
  String get diagSourceLastFailed =>
      'La última conexión falló · Tap Verificar para revisar';

  @override
  String diagBatchVerifySummary(int healthy, int issues) {
    return 'Última verificación del lote: $healthy saludable, $issues con problemas';
  }

  @override
  String get plPrefBack => 'Retroceso';

  @override
  String get plPrefForward => 'Avance';

  @override
  String get plPrefDoubleTap => 'Doble toque a la izquierda o derecha';

  @override
  String get plPrefSameAsButtons => 'Igual que los botones';

  @override
  String get plPrefSwipe => 'Deslizar sobre el vídeo';

  @override
  String get plPrefSwipeHint =>
      'A los lados para buscar; arriba o abajo para el brillo y el volumen. Si se desactiva, usa la barra de tiempo y los controles del dispositivo.';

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
      'Empieza un poco antes de donde lo dejaste al continuar desde el historial. No se aplica tras una pausa.';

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
      'Para vídeo SDR. El reescalado ayuda sobre todo en resoluciones bajas y consume más batería. Si se pierden fotogramas, se usa un modo más ligero.';

  @override
  String get plHighlights => 'Luces HDR';

  @override
  String get plHighlightsHint =>
      'Muestra más brillantes las lámparas, el sol y los reflejos en vídeo SDR. El efecto es menor con el brillo de pantalla alto y consume más batería.';

  @override
  String plEnhancementActive(String mode) {
    return 'En uso ahora: $mode';
  }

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
      'Selecciona un comando y pulsa su nueva tecla: una letra o un signo, solo o con Mayús. Esc cancela. No se pueden usar las teclas de otros comandos.';

  @override
  String get plKeyPress => 'Pulsa una tecla…';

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
      'Listo para usar sin clave API. La cuota gratuita compartida de descargas puede ser limitada.';

  @override
  String get openSubtitlesLocalHint =>
      'Usa tu propia clave API de OpenSubtitles.com para conectarte directamente.';

  @override
  String get openSubtitlesApiKey => 'Clave API';

  @override
  String get openSubtitlesRequestKey => 'Crear una clave API de OpenSubtitles';

  @override
  String get openSubtitlesRequestKeyHint =>
      'Inicia sesión en opensubtitles.com, abre API Consumers y crea una clave.';

  @override
  String get openSubtitlesPasteKey => 'Pega tu clave API';

  @override
  String get openSubtitlesPasteKeyHint =>
      'Pega la clave API arriba y pulsa Verificar y guardar.';

  @override
  String get openSubtitlesForgetKey => 'Olvidar clave API guardada';

  @override
  String get openSubtitlesSearchHint => 'Buscar subtítulos por título';

  @override
  String get openSubtitlesAllLanguages => 'Todos';

  @override
  String get openSubtitlesEmpty => 'No se encontraron subtítulos coincidentes.';

  @override
  String get errOpenSubtitlesKeyRequired =>
      'Introduce primero una clave API de OpenSubtitles.';

  @override
  String get errOpenSubtitlesAuth => 'OpenSubtitles rechazó esta clave API.';

  @override
  String get errOpenSubtitlesNotFound =>
      'No se encontró el subtítulo en OpenSubtitles.';

  @override
  String get errOpenSubtitlesQuotaExceeded =>
      'Se alcanzó el límite diario de descargas de OpenSubtitles. Inténtalo más tarde o configura tu propia clave API en Ajustes.';

  @override
  String get errOpenSubtitlesRateLimited =>
      'OpenSubtitles está limitando las solicitudes. Inténtalo de nuevo en unos instantes.';

  @override
  String get errOpenSubtitlesUnavailable =>
      'OpenSubtitles no está disponible temporalmente.';
}
