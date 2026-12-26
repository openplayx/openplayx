// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get home => 'Início';

  @override
  String get library => 'Biblioteca';

  @override
  String get sources => 'Fontes';

  @override
  String get plugins => 'Assistente';

  @override
  String get settingsPlugins => 'Plugins';

  @override
  String get pluginPresetBadge => 'Predefinido';

  @override
  String get pluginLocalBadge => 'Local';

  @override
  String get pluginCustomBadge => 'Personalizado';

  @override
  String get pluginSubtitleRecognition =>
      'Reconhecimento de fala para legendas';

  @override
  String get pluginMetadataLookup => 'Busca de metadados';

  @override
  String get pluginMetadataExtraction =>
      'Extrair informações de filmes e séries';

  @override
  String get pluginWebExploration => 'Pesquisa na web';

  @override
  String get pluginMediaProcessing => 'Processamento de mídia';

  @override
  String get pluginAskModel => 'Modelo de conversa';

  @override
  String get pluginAskVoiceInput => 'Entrada de voz';

  @override
  String get pluginCustomPlugins => 'Extensões MCP';

  @override
  String get pluginCustomPluginsHint =>
      'Conecte serviços personalizados pelo protocolo MCP para ver quais ferramentas de IA eles oferecem.';

  @override
  String get pluginConnectMcp => 'Adicionar serviço MCP';

  @override
  String get pluginAiAndVoiceSection => 'IA e voz';

  @override
  String get pluginAiAndVoiceTitle => 'Conversa com IA e entrada de voz';

  @override
  String get pluginAiAndVoiceSummary => 'Modelo de linguagem e entrada de voz';

  @override
  String get pluginRecognitionSummary =>
      'Transforme a fala dos vídeos em legendas';

  @override
  String get pluginMetadataSection => 'Informações de mídia';

  @override
  String get pluginMetadataOnline => 'Metadados online';

  @override
  String get pluginMetadataLocal => 'Metadados locais';

  @override
  String get pluginMetadataFooter =>
      'Os provedores cobrem diferentes tipos de mídia.';

  @override
  String get pluginMetadataTmdbSummary => 'Filmes e séries';

  @override
  String get pluginMetadataNfoSummary =>
      'Leia arquivos NFO ao lado da sua mídia';

  @override
  String get pluginNetworkSection => 'Rede e extensões';

  @override
  String get pluginWebSummary => 'Pesquisa na web para a IA';

  @override
  String get pluginWebServiceSection => 'Serviço de busca';

  @override
  String get pluginWebCustomTitle => 'Tavily personalizado';

  @override
  String get pluginWebCustomSummary => 'Insira uma chave de API do Tavily';

  @override
  String get pluginMcpEmptyTitle => 'Nenhuma conexão';

  @override
  String get pluginMcpEmptySummary =>
      'Conecte ferramentas e serviços externos ao assistente de IA.';

  @override
  String get pluginMcpTrustFooter =>
      'Conecte-se apenas a serviços em que confia. Gerencie ferramentas e acesso após a conexão.';

  @override
  String get pluginMcpServicesTitle => 'Serviços conectados';

  @override
  String pluginMcpServiceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serviços conectados',
      one: '1 serviço conectado',
    );
    return '$_temp0';
  }

  @override
  String get pluginMediaSources => 'Fontes de mídia';

  @override
  String get pluginSourcesSummary => 'Gerencie as fontes de mídia existentes';

  @override
  String get pluginMediaProcessingSummary => 'FFmpeg · No dispositivo';

  @override
  String get pluginLanguageModelSection => 'Modelo de linguagem';

  @override
  String get pluginVoiceInputSection => 'Entrada de voz';

  @override
  String get pluginCurrentSelection => 'Seleção atual';

  @override
  String get pluginModelPlatformSummary =>
      'Serviço fornecido pelo OpenPlayX. Nenhuma configuração é necessária.';

  @override
  String get pluginVoicePlatformSummary =>
      'Nenhuma configuração é necessária. As gravações de voz são enviadas para transcrição.';

  @override
  String get pluginCustomServiceTitle => 'Serviço personalizado';

  @override
  String get pluginCustomVoiceTitle => 'Serviço de voz personalizado';

  @override
  String get pluginModelCustomSummary =>
      'Use sua própria chave de API e seu modelo';

  @override
  String get pluginVoiceCustomSummary =>
      'Defina o endereço, o modelo e a chave de API';

  @override
  String get pluginAsrDefaultSection => 'Serviço padrão de reconhecimento';

  @override
  String get pluginAsrLocalSummary =>
      'O áudio é processado neste dispositivo, sem envio a um servidor.';

  @override
  String get pluginAdvancedInfo => 'Informações avançadas';

  @override
  String get pluginAsrLocalTitle => 'Reconhecimento no dispositivo';

  @override
  String get pluginAsrModelsTitle => 'Modelos Whisper';

  @override
  String get pluginAsrCustomTitle => 'Reconhecimento personalizado';

  @override
  String get pluginSourcesPermissions =>
      'Gerencie as conexões e as permissões de gravação de cada fonte.';

  @override
  String get pluginSourcesOpen => 'Abrir gerenciamento de fontes';

  @override
  String get pluginMediaProcessingAvailability =>
      'A disponibilidade varia conforme o dispositivo.';

  @override
  String get pluginSupportedCapabilities => 'Recursos compatíveis';

  @override
  String get pluginMcpConnectionMethod => 'Método de conexão';

  @override
  String get pluginMcpManualTitle => 'HTTP / MCP personalizado';

  @override
  String get pluginMcpManualSummary => 'Insira o endereço do serviço';

  @override
  String get pluginMcpConnectorTitle => 'Conector residencial';

  @override
  String get pluginMcpConnectorSummary => 'Escolha um serviço MCP publicado';

  @override
  String get pluginMcpConnectionFooter =>
      'O serviço precisa estar acessível neste dispositivo.';

  @override
  String get pluginMcpPublishedServices => 'Serviços MCP publicados';

  @override
  String get pluginMcpConnectorEmpty =>
      'Publique um serviço MCP em Acesso remoto para usá-lo aqui.';

  @override
  String get pluginMcpManualPage => 'Conectar serviço MCP';

  @override
  String get pluginMcpDetect => 'Detectar serviço';

  @override
  String get pluginMcpConfirm => 'Confirmar conexão';

  @override
  String get pluginMcpEditDetails => 'Editar dados da conexão';

  @override
  String get pluginMcpAllowAi => 'Permitir acesso da IA';

  @override
  String get pluginMcpAllowAiLater =>
      'Depois de conectar, gerencie o acesso da IA nos detalhes do serviço.';

  @override
  String get pluginMcpUpdateToken => 'Atualizar token de acesso';

  @override
  String get pluginMcpTokenOptional => 'Token de acesso (opcional)';

  @override
  String get pluginVerifyAndSave => 'Verificar e salvar';

  @override
  String get pluginUsePlatform => 'Usar serviço da plataforma';

  @override
  String get pluginPlatformService => 'Serviço da plataforma';

  @override
  String get pluginServiceMode => 'Modo do serviço';

  @override
  String get pluginPlatformPreset => 'Predefinição da plataforma';

  @override
  String get pluginPublicService => 'Serviço público';

  @override
  String get pluginVoiceUploadNotice =>
      'O áudio gravado é enviado ao serviço configurado. A chave de API fica neste dispositivo.';

  @override
  String get pluginNfoContents =>
      'Leia títulos, sinopses e outros dados dos arquivos NFO que acompanham sua mídia.';

  @override
  String get pluginTmdbCustomKey => 'Chave de API personalizada';

  @override
  String get pluginSetAsDefault => 'Definir como padrão';

  @override
  String get pluginWhisperAvailable => 'Disponível para download';

  @override
  String get pluginWhisperTiny => 'Mais rápido, com menor uso de recursos';

  @override
  String get pluginWhisperBase =>
      'Equilíbrio entre velocidade e qualidade de reconhecimento';

  @override
  String get pluginWhisperSmall =>
      'Maior precisão no reconhecimento, com maior uso de recursos';

  @override
  String get pluginWhisperRecommended => 'Ponto de partida recomendado';

  @override
  String get aiTools => 'Ferramentas de IA';

  @override
  String get aiToolsTvLookup => 'Buscar séries e datas de exibição';

  @override
  String get aiToolsAnimeLookup => 'Buscar animes';

  @override
  String get extCategorySearch => 'Pesquisa';

  @override
  String get extCategoryDownload => 'Download';

  @override
  String get extCategoryWatch => 'Assistir';

  @override
  String get aiToolsLibrary => 'Biblioteca e reprodução';

  @override
  String get aiToolsWebSummary =>
      'Procure na web ou leia o conteúdo de uma página específica.';

  @override
  String get aiToolsOpen => 'Abrir ferramenta';

  @override
  String get aiToolsSettings => 'Abrir configurações';

  @override
  String get aiToolsUse => 'Usar no Assistente';

  @override
  String aiToolsDraft(String tool) {
    return 'Por favor, use o $tool para me ajudar: ';
  }

  @override
  String get pluginAiMethods => 'Métodos disponíveis para a IA';

  @override
  String get settings => 'Configurações';

  @override
  String get settingsGeneral => 'Geral';

  @override
  String get settingsAccount => 'Conta';

  @override
  String get settingsMediaLibrary => 'Biblioteca de mídia';

  @override
  String get settingsApplication => 'Aplicativo';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Escuro';

  @override
  String get themeAppleTv => 'Apple TV';

  @override
  String get themeBlueRadiance => 'Radiância azul';

  @override
  String get themePurpleHaze => 'Névoa roxa';

  @override
  String get themeWmc => 'WMC';

  @override
  String get appearance => 'Aparência';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeDescription =>
      'O tema é aplicado agora e mantido ao reiniciar o app.';

  @override
  String get language => 'Idioma';

  @override
  String get preferenceSaveFailed => 'Não foi possível salvar as preferências';

  @override
  String get preferenceSaveRetry =>
      'Sua alteração não foi salva. Verifique a conexão ou resolva o conflito na sincronização da conta e tente novamente.';

  @override
  String get manage => 'Gerenciar';

  @override
  String get about => 'Sobre o OpenPlayX';

  @override
  String get aboutDescription =>
      'Sua biblioteca de mídia.\nContinue assistindo em outros dispositivos.';

  @override
  String get aboutWebsite => 'Site oficial';

  @override
  String get aboutWebsiteOpenFailed =>
      'Não foi possível abrir o site do OpenPlayX.';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get cancel => 'Cancelar';

  @override
  String get aiSettingsSaved => 'Configurações salvas.';

  @override
  String get save => 'Salvar';

  @override
  String get add => 'Adicionar';

  @override
  String get delete => 'Excluir';

  @override
  String get remove => 'Remover';

  @override
  String get close => 'Fechar';

  @override
  String get openFile => 'Abrir arquivo';

  @override
  String get welcome => 'Boas-vindas ao OpenPlayX';

  @override
  String get welcomeDescription =>
      'Continue de onde parou ou explore sua biblioteca.';

  @override
  String get welcomeStartDescription => 'Escolha como começar.';

  @override
  String get welcomeAccount => 'Entrar ou criar uma conta';

  @override
  String get welcomeEmail => 'Continuar com e-mail';

  @override
  String get welcomeJoinHint =>
      'Peça a um administrador do espaço para escanear seu código QR e aprovar este dispositivo. Não é preciso ter uma conta.';

  @override
  String get welcomeShowQr => 'Mostrar código QR';

  @override
  String get welcomeSkip => 'Pular por enquanto';

  @override
  String get welcomeBack => 'Voltar à tela de boas-vindas';

  @override
  String get welcomeSyncRecoveryHint =>
      'Este dispositivo ainda está conectado ao espaço. Tente sincronizar novamente ou desconecte-se para começar de outra forma.';

  @override
  String get welcomeWaitingApproval => 'Aguardando aprovação do administrador';

  @override
  String get welcomePairExpired =>
      'Este código QR expirou. Gere um novo código e tente novamente.';

  @override
  String get welcomePairDeclined =>
      'Esta solicitação de pareamento foi encerrada. Gere um novo código e tente novamente.';

  @override
  String get welcomeLibrarySyncing =>
      'Sincronizando a biblioteca compartilhada…';

  @override
  String get welcomeSharedEmptyAdmin =>
      'Este espaço ainda não tem mídia. Adicione uma fonte de mídia.';

  @override
  String get welcomeSharedEmptyMember =>
      'Este espaço ainda não tem mídia. Peça a um administrador para adicioná-la.';

  @override
  String get continueWatching => 'Continuar assistindo';

  @override
  String get continueEmpty =>
      'Vídeos que você ainda não terminou aparecerão aqui.';

  @override
  String get recentEmpty =>
      'Ainda não há histórico de reprodução. Escolha um vídeo na biblioteca ou nas fontes.';

  @override
  String get rewatch => 'Terminado · Jogue novamente';

  @override
  String get libraryOpenFailed =>
      'Não consegui abrir a biblioteca.Tente novamente.';

  @override
  String get platformUnsupported =>
      'A reprodução não está disponível nesta plataforma.';

  @override
  String get historyUnavailable =>
      'O arquivo deste registro de reprodução não está disponível.';

  @override
  String get fileUnavailable => 'Arquivo indisponível';

  @override
  String get historyOpenFailed =>
      'Não consegui reproduzir este item. Verifique o arquivo e sua fonte.';

  @override
  String get libraryLoadFailed =>
      'Não consegui abrir a biblioteca. Volte e tente novamente.';

  @override
  String get createLibrary => 'Criar biblioteca';

  @override
  String get contentType => 'Tipo de Conteúdo';

  @override
  String get mixed => 'Misturado';

  @override
  String get movie => 'Filmes';

  @override
  String get series => 'Séries';

  @override
  String get homeVideos => 'Vídeos na tela inicial';

  @override
  String get audio => 'Áudio';

  @override
  String get chooseScopeSource => 'Escolha uma fonte para escanear';

  @override
  String get addEnabledSource => 'Adicione e habilite uma fonte primeiro.';

  @override
  String get bindFailed =>
      'Não foi possível adicionar a fonte. Verifique a conexão e retry.';

  @override
  String get scanFailedRetained =>
      'A busca falhou. A mídia já indexada continua na biblioteca. Tente novamente.';

  @override
  String get localUnavailable => 'Arquivo local não disponível';

  @override
  String get watchedSuffix => ' · Finalizado';

  @override
  String get missingOnScan =>
      'O último scan não conseguiu encontrar esse arquivo';

  @override
  String get verifyOnPlay =>
      'A disponibilidade dos arquivos é verificada ao reproduzi-los';

  @override
  String get chooseVersion =>
      'Selecione uma versão. As posições de reprodução são separadas.';

  @override
  String get season => 'Temporada';

  @override
  String get episode => 'Episódio';

  @override
  String get media => 'Mídia';

  @override
  String get previousPage => 'Anteriores';

  @override
  String get nextPage => 'Seguinte →';

  @override
  String get versionOpenFailed =>
      'Não consegui abrir esta versão. Verifique a fonte ou escolha outra.';

  @override
  String get addToLibrary => 'Adicionar a outra biblioteca';

  @override
  String get chooseLibrary => 'Escolha da Biblioteca';

  @override
  String get correctTitle => 'Título Edit';

  @override
  String get continueIncludingHistory =>
      'Continuar assistindo, inclusive fora da sua biblioteca';

  @override
  String get allLibraries => 'Todas as bibliotecas';

  @override
  String get renameLibrary => 'Renomeação da Biblioteca';

  @override
  String get addSourceScope => 'Adicionar o escopo da fonte';

  @override
  String get deleteLibrary => 'Descarregar Biblioteca';

  @override
  String get deleteLibraryConfirm => 'Apagar essa biblioteca?';

  @override
  String get deleteLibraryDescription =>
      'Isso remove a biblioteca. seus meios de comunicação, arquivos originais e favoritos permanecem.';

  @override
  String get searchLibrary => 'Buscar na biblioteca';

  @override
  String get allSources => 'Todas as fontes';

  @override
  String get allTypes => 'Todos os tipos';

  @override
  String get video => 'Vídeo';

  @override
  String get allWatchStates => 'Todos os Estados observam';

  @override
  String get watched => 'Acabou';

  @override
  String get unwatched => 'INFINITAÇÃO';

  @override
  String get restoreIgnored => 'Restaurar itens ignorados na próxima varredura';

  @override
  String get sourceNeedsSetup => 'É preciso configurar a fonte';

  @override
  String get rescan => 'Resgate';

  @override
  String get removeBinding => 'Remover arquivos de origem';

  @override
  String get removeBindingConfirm => 'Remover esse arquivo de origem?';

  @override
  String get createFirstLibrary => 'Crie sua primeira biblioteca';

  @override
  String get noMatchingMedia => 'Não se encaixa na mídia';

  @override
  String get libraryEmpty =>
      'Não há mídia ainda. Escolha onde escanear ou escanear novamente.';

  @override
  String get browseFailed =>
      'Não conseguiu navegar. Verifique a fonte e retry.';

  @override
  String get scopeDescription =>
      'Selecione uma pasta ou biblioteca de servidor para o qual você pode acessar.A varredura adiciona mídia à sua biblioteca sem baixá-la.';

  @override
  String get parent => 'Papel de pais';

  @override
  String get loadMore => 'Carregar mais';

  @override
  String get rootFolder => 'Rotação Folha';

  @override
  String get confirmScanScope => 'Escaneie esse escopo';

  @override
  String get chooseScanScope => 'Escolha o escopo do scan';

  @override
  String get defaultDescription =>
      'Os padrões aplicam-se quando nenhuma fonte é selecionada. Os recursos existentes mantêm a fonte e a conta originais.';

  @override
  String get defaultBrowse => 'Fonte padrão de navegação';

  @override
  String get defaultResolve => 'Fonte padrão de reprodução';

  @override
  String get localFolder => 'Folha Local';

  @override
  String get pickFolderFailed =>
      'Não consegui escolher uma pasta.Tente novamente.';

  @override
  String get openBrowserFailed =>
      'Não consigo abrir o navegador. Use o link de login para reiniciar.';

  @override
  String get noPlexServers => 'Não há servidores acessíveis nesta conta Plex.';

  @override
  String get plexSignInFailed =>
      'Não foi possível entrar no Plex. Tente novamente.';

  @override
  String get enterToken => 'Digite um token de acesso para se conectar.';

  @override
  String get signInPlexFirst =>
      'Faça login no Plex e escolha um servidor primeiro.';

  @override
  String get connectionFormFailed =>
      'A conexão falhou. Verifique o endereço e as credenciais.';

  @override
  String get hidePassword => 'Esconder a senha';

  @override
  String get showPassword => 'Mostrar a senha';

  @override
  String get copyPassword => 'Copiar senha';

  @override
  String get passwordCopied => 'Senha copiada';

  @override
  String get address => 'Endereço';

  @override
  String get addressHint => '192.168.1.10 ou https://media.example.com';

  @override
  String get username => 'Nome de usuário';

  @override
  String get guestHelp =>
      'Deixe o nome de usuário e senha em branco para acesso de convidado.';

  @override
  String get password => 'Senha';

  @override
  String get keepCredentials => 'Deixe em branco para manter o registro atual.';

  @override
  String get advanced => 'Avançado';

  @override
  String get port => 'Portão';

  @override
  String get optionalPath => 'Caminho (Opcional em Caminho)';

  @override
  String get smbPathHint => 'Compartilhar / Vídeo';

  @override
  String get serverPathHint =>
      'Por exemplo, jellyfin; caso contrário, deixe em branco.';

  @override
  String get scanExtensions => 'Extensões de arquivo para buscar';

  @override
  String get scanExtensionsHelp =>
      'Escolha quais extensões de arquivo incluir na busca. Arquivos ocultos serão ignorados.';

  @override
  String get scanExtensionsAllFiles =>
      'Se nenhuma extensão for selecionada, o app buscará arquivos de qualquer extensão.';

  @override
  String get scanExtensionsVideo => 'Vídeo';

  @override
  String get scanExtensionsAudio => 'Áudio';

  @override
  String get scanExtensionsCustom => 'Personalizadas';

  @override
  String scanExtensionsSelected(int count, int total) {
    return '$count de $total selecionados';
  }

  @override
  String get scanExtensionsSelectAll => 'Selecionar todas';

  @override
  String get scanExtensionsSelectNone => 'Limpar seleção';

  @override
  String get scanExtensionsAddHint => 'Ex.: iso';

  @override
  String get scanExtensionsInvalid =>
      'Use letras, números, - e +. Cada extensão deve começar com uma letra ou um número e ter até 16 caracteres.';

  @override
  String scanExtensionsRemove(String extension) {
    return 'Remover $extension';
  }

  @override
  String get scanExtensionsRestoreDefaults => 'Restaurar padrões';

  @override
  String get optionalDomain => 'Grupo de Trabalho (Opcional)';

  @override
  String get waitingPlex => 'Aguardando a aprovação do Plex...';

  @override
  String get signInPlex => 'Inscreva-se no Plex';

  @override
  String get signInPlexAgain => 'Inscreva-se novamente no Plex';

  @override
  String get plexBrowserHelp =>
      'Faça login no Plex no seu navegador e, em seguida, escolha um servidor.';

  @override
  String get reopenSignIn => 'Reabrir a página de login';

  @override
  String get server => 'Servidor';

  @override
  String get manualServer => 'Conexão manual';

  @override
  String get serverAddress => 'Endereço do servidor';

  @override
  String get portInAddress => 'Inclua um port personalizado no endereço.';

  @override
  String get accessToken => 'Token de acesso';

  @override
  String get addSource => 'Adicionar fonte de mídia';

  @override
  String get editSource => 'Edit Media Fonte';

  @override
  String get type => 'Tipo';

  @override
  String get optionalName => 'Nome (opcional )';

  @override
  String get chooseFolder => 'Escolher pasta';

  @override
  String get folderAccessHelp =>
      'Selecione uma pasta que este aplicativo está autorizado a acessar.';

  @override
  String get loadSourcesFailed =>
      'Não foi possível carregar fontes.Tente novamente.';

  @override
  String get filePlayFailed => 'Não consigo reproduzir esse arquivo.';

  @override
  String get backToParent => 'Voltar para Parent Folder';

  @override
  String get disableSourceConfirm => 'Desativar a fonte de mídia?';

  @override
  String get disable => 'deficiência';

  @override
  String get toggleSourceFailed =>
      'Não foi possível alterar o status da fonte.Tente novamente.';

  @override
  String get connectionFailed => 'Falha na conexão.';

  @override
  String get deleteSourceFailed =>
      'Não foi possível excluir a fonte.Tente novamente.';

  @override
  String get folderEmpty => 'Não há mídia navegável nesta pasta.';

  @override
  String get addSourceShort => 'Adicionar fonte';

  @override
  String get playerClosed => 'O reprodutor está fechado';

  @override
  String get historySaveFailed =>
      'Não foi possível salvar o histórico. A reprodução pode continuar.';

  @override
  String get adjustFailed => 'A adaptação falhou. tente novamente.';

  @override
  String get audioTrack => 'Faixa de áudio';

  @override
  String get noAudioTracks => 'Nenhuma faixa de áudio disponível';

  @override
  String get subtitleTrack => 'Legendas';

  @override
  String get noSubtitleTracks => 'Sem subtitulos selecionáveis';

  @override
  String get subtitleOff => 'Legendas desativadas';

  @override
  String numberedSubtitleTrack(int id) {
    return 'Legenda $id';
  }

  @override
  String get playbackCommandFailed =>
      'Não foi possível reproduzir. Tente abrir o item novamente.';

  @override
  String get openFileFailed =>
      'Não foi possível abrir o arquivo. Selecione novamente.';

  @override
  String get stopPlaybackFailed =>
      'Não foi possível parar a reprodução. Tente voltar novamente.';

  @override
  String get volume => 'Volume';

  @override
  String get brightness => 'Brilho';

  @override
  String rewind(int seconds) {
    return 'Voltar $seconds segundos';
  }

  @override
  String get pause => 'Pausar';

  @override
  String get play => 'Reproduzir';

  @override
  String forward(int seconds) {
    return 'Avançar $seconds segundos';
  }

  @override
  String get playbackSpeed => 'Velocidade de reprodução';

  @override
  String get morePlaybackSettings => 'Mais configurações de reprodução';

  @override
  String get lockControls => 'Controle de bloqueio';

  @override
  String get playerVolume => 'Volume do player';

  @override
  String get playerEmpty => 'Abra um vídeo para começar a assistir';

  @override
  String get back => 'Voltar';

  @override
  String get playbackFailed =>
      'Não foi possível reproduzir o arquivo. Verifique-o ou tente outro.';

  @override
  String get boost => '2× temporário · Solte para voltar';

  @override
  String get unlockControls => 'Desbloqueio de controle';

  @override
  String get saving => 'Salvando…';

  @override
  String get loading => 'Carregando…';

  @override
  String watchProgress(int position, int duration) {
    return '$position de $duration min assistidos';
  }

  @override
  String metadataProgressLabel(int done, int total) {
    return 'Buscando informações de mídia · $done/$total';
  }

  @override
  String watchedMinutes(int minutes) {
    return ' · $minutes min assistidos';
  }

  @override
  String localResource(String progress) {
    return 'Arquivo local (acesso verificado na reprodução)$progress';
  }

  @override
  String setupResource(String progress) {
    return 'Configurar ou ativar a fonte$progress';
  }

  @override
  String removeBindingDescription(int count) {
    return 'Esta fonte vincula $count itens. Ao removê-la, os registros dos arquivos, o progresso de reprodução e as informações dos itens encontrados apenas aqui serão excluídos. Os arquivos originais serão preservados.';
  }

  @override
  String disableSourceDescription(int playing, int running) {
    return '$playing jogando, $running solicitações em andamento. reprodução pode ser concluída. Esta fonte pára de aceitar novas solicitações. As configurações, favoritos e arquivos gerados são mantidos.';
  }

  @override
  String deleteSourceDescription(int fileSources, int playing, int running) {
    return 'Isso exclui as configurações de conexão, os dados de acesso e $fileSources fontes de arquivos com seus registros, progresso e informações de mídia. Os arquivos originais serão preservados. As $playing reproduções ativas e as $running solicitações em andamento podem terminar.';
  }

  @override
  String deleteNamedSource(String name) {
    return 'Desconhecido $name?';
  }

  @override
  String numberedAudioTrack(int id) {
    return 'Trilha de áudio $id';
  }

  @override
  String remainingTime(String time) {
    return '$time Resíduos';
  }

  @override
  String readSpeed(String speed) {
    return '$speed MB/s';
  }

  @override
  String get plRemoteBadge => 'Remoto';

  @override
  String get plRemoteBadgeTip =>
      'Reprodução via acesso remoto. Consome a franquia de tráfego do servidor.';

  @override
  String get notVerified => 'Ainda não verificado';

  @override
  String get disabled => 'deficiência';

  @override
  String get pendingApply => 'Aguardando';

  @override
  String get applied => 'Aplicado';

  @override
  String get applyFailed => 'Não pode ser aplicado';

  @override
  String get credentialsMissing => 'É necessário entrar';

  @override
  String get credentialsReady => 'Credenciais salvas';

  @override
  String get localSource => 'Folha Local';

  @override
  String get credentialsUnknown => 'Estatuto de credencial desconhecido';

  @override
  String get screenOrientation => 'Orientação de ecrã';

  @override
  String get orientationSystem => 'Siga o sistema';

  @override
  String get orientationPortrait => 'Retrato';

  @override
  String get orientationLandscape => 'Paisagem';

  @override
  String get videoRotation => 'Rotação de Vídeo';

  @override
  String get rotationOriginal => 'Apresentação original (0°)';

  @override
  String get sourceReady => 'Pronto';

  @override
  String get sourceConnectionFailed => 'Falha na conexão';

  @override
  String get sourceInitialized => 'Pronto para testar a conexão';

  @override
  String get sourceSaved => 'Salvo · Ainda não verificado';

  @override
  String get credentialsNotRequired => 'Nenhuma credencial necessária';

  @override
  String get credentialsUnverified => 'Credenciais salvas · Não verificadas';

  @override
  String get credentialsExpiring => 'Token expira dentro de 7 dias';

  @override
  String get credentialsExpired => 'Token expirado';

  @override
  String get credentialsRejected =>
      'Autenticação falhou · Atualização de credenciais';

  @override
  String get credentialsVerified => 'Conexão Verificada';

  @override
  String get playbackPosition => 'Posição da reprodução';

  @override
  String get shadHours => 'Horas';

  @override
  String get shadMinutes => 'Minutos';

  @override
  String get shadSeconds => 'Segundos';

  @override
  String get shadPeriod => 'Período';

  @override
  String get shadMorning => 'AM';

  @override
  String get shadSelectDate => 'Selecionar data';

  @override
  String get shadCut => 'Recortar';

  @override
  String get shadCopy => 'Copiar';

  @override
  String get shadPaste => 'Colar';

  @override
  String get shadSelectAll => 'Selecionar tudo';

  @override
  String get shadDone => 'Concluir';

  @override
  String scanFoundMedia(int n) {
    return '$n arquivos de mídia encontrados';
  }

  @override
  String get detailOverview => 'Visão geral';

  @override
  String get detailCast => 'Elenco';

  @override
  String get detailDirectors => 'Diretor';

  @override
  String seasonLabel(int n) {
    return 'Sessão $n';
  }

  @override
  String episodeLabel(int n) {
    return 'Episódio $n';
  }

  @override
  String get detailNoEpisodes => 'Ainda não há episódios.';

  @override
  String get detailExtras => 'Extras';

  @override
  String get metadata => 'Metadados';

  @override
  String get metadataIdentify => 'Identificar ou refazer a correspondência';

  @override
  String get metadataImport => 'Importar arquivos NFO e imagens desta pasta';

  @override
  String get metadataRefresh => 'Atualizar dados do título associado';

  @override
  String get metadataSource => 'Origem dos dados';

  @override
  String get metadataFilename => 'Nome do arquivo';

  @override
  String get metadataQuery => 'Título ou nome';

  @override
  String get metadataYear => 'Ano (opcional)';

  @override
  String get metadataProviderId => 'ID do TMDB (opcional)';

  @override
  String get metadataLanguage => 'Idioma dos metadados';

  @override
  String get metadataToken => 'Token de leitura do TMDB';

  @override
  String get metadataConfigure => 'Configurar TMDB';

  @override
  String get metadataPrivacy =>
      'Identifica suas mídias automaticamente. Somente títulos, anos, identificadores e o idioma são enviados ao TMDB.';

  @override
  String get metadataSaved => 'Configurações do TMDB salvas.';

  @override
  String get metadataCandidates => 'Escolha uma obra';

  @override
  String get metadataChooseChildren => 'Escolha uma temporada e um episódio';

  @override
  String get metadataConfirm => 'Confirmar correspondência';

  @override
  String get metadataKeepLocks =>
      'Dados protegidos, imagens, progresso de reprodução e versões de mídia são preservados.';

  @override
  String get metadataOverview => 'Visão geral';

  @override
  String get metadataOriginalTitle => 'Título original';

  @override
  String get metadataGenres => 'Gêneros';

  @override
  String get metadataEdit => 'Editar e proteger dados';

  @override
  String get metadataRestore => 'Usar valor automático';

  @override
  String get metadataArtwork => 'Escolher imagem';

  @override
  String get metadataArtworkLocked => 'Imagem protegida';

  @override
  String get metadataReset => 'Remover correspondência';

  @override
  String get metadataResetDescription =>
      'Remove a correspondência e os dados importados. Suas edições, imagens protegidas e dados de reprodução são preservados.';

  @override
  String get metadataClearCache => 'Limpar cache de imagens';

  @override
  String get metadataBatch => 'Importar metadados da biblioteca';

  @override
  String get metadataBatchDone =>
      'A importação dos metadados terminou. Veja o status de cada item.';

  @override
  String get metadataUnmatched => 'Nenhum metadado correspondente encontrado';

  @override
  String get metadataAwaiting => 'Aguardando escolha de uma correspondência';

  @override
  String get metadataCompleted => 'Metadados salvos';

  @override
  String get metadataCancelled =>
      'Cancelado ou interrompido; as informações salvas são retidas';

  @override
  String get metadataBusy => 'Buscando metadados…';

  @override
  String get metadataNotStarted => 'Não identificado';

  @override
  String get metadataFailed =>
      'Não foi possível ler os metadados. A mídia existente continua disponível.';

  @override
  String get metadataConflict =>
      'Os dados apontam para títulos diferentes. Escolha a correspondência correta.';

  @override
  String get metadataStale =>
      'Os dados mudaram durante a busca. Pesquise novamente.';

  @override
  String get metadataAuth => 'Configure um token de leitura válido do TMDB.';

  @override
  String get metadataOffline =>
      'A conexão falhou. Tente novamente quando estiver online.';

  @override
  String get metadataPermission => 'A fonte não permite ler este anexo.';

  @override
  String get metadataRateLimited =>
      'Muitas solicitações ao TMDB. Tente novamente mais tarde.';

  @override
  String get metadataMissingSource => 'Fonte indisponível';

  @override
  String get metadataForgetToken => 'Remover token do TMDB';

  @override
  String get metadataTokenSaved => 'TMDB token salvo neste dispositivo.';

  @override
  String get metadataTokenMissing => 'No TMDB token configurado.';

  @override
  String get metadataTokenStatusSaved => 'Salvo';

  @override
  String get metadataTokenStatusMissing => 'Não configurado';

  @override
  String get metadataSearch => 'Pesquisar no TMDB';

  @override
  String get aiAssistant => 'Assistente';

  @override
  String get aiPrivacyNotice =>
      'As mensagens, o contexto selecionado e os resultados da ferramenta vão para o provedor de modelo que você configurou.';

  @override
  String get aiWelcome =>
      'Peça-me para encontrar mídia, continuar a assistir ou controlar a reprodução.';

  @override
  String get aiYou => 'Você';

  @override
  String get aiToolResult => 'Resultado ferramenta';

  @override
  String get aiConfirmAction => 'Confirme essa mudança';

  @override
  String get aiApprove => 'Aprovação';

  @override
  String get aiInputHint => 'O que você gostaria de assistir?';

  @override
  String get aiStop => 'Pare de gerar';

  @override
  String get aiSend => 'Enviar';

  @override
  String get aiToolFailed => 'A ferramenta não foi concluída';

  @override
  String get aiConfigureFirst =>
      'Em Configurações do Modelo, digite o nome do modelo API URL e a tecla API.';

  @override
  String get aiSendFailed =>
      'Não é possível enviar. Verifique o comprimento de entrada e tente novamente.';

  @override
  String get aiCancelled => 'A geração parou. as ações concluídas são retidas.';

  @override
  String get aiTimeout =>
      'A solicitação foi agendada. as ações concluídas são mantidas.';

  @override
  String get aiBudgetReached =>
      'O limite de rotação alcançado.Os resultados completos são retidos.';

  @override
  String get aiProviderFailed => 'Verifique sua chave API, URL e modelo.';

  @override
  String get aiInterrupted =>
      'O aplicativo foi encerrado antes que isso terminasse. As ações não serão executadas novamente.';

  @override
  String aiTokenUsage(int count) {
    return 'Tokens relatados: $count';
  }

  @override
  String get aiModelSettings => 'Modelo de configuração';

  @override
  String get aiProviderDescription =>
      'OpenAI-compatível API. chaves são armazenadas neste dispositivo.';

  @override
  String get aiEndpoint => 'API URL';

  @override
  String get aiModel => 'Nome do modelo';

  @override
  String get aiApiKey => 'API chave';

  @override
  String get aiKeyRequired => 'Insira uma chave API';

  @override
  String get aiKeySaved => 'Deixe em branco para manter a chave guardada';

  @override
  String get aiSaveFailed =>
      'Não é possível salvar. Verifique a configuração e o acesso à loja de credenciais.';

  @override
  String aiExecuting(String name) {
    return 'Avaliação $name';
  }

  @override
  String get aiAuthenticationFailed =>
      'Verifique se sua chave API e URL são do mesmo provedor.';

  @override
  String get aiRateLimited =>
      'O limite de tarifa do provedor foi alcançado. Tente novamente mais tarde.';

  @override
  String get aiRequestRateLimited =>
      'Os pedidos são muito frequentes.Espere um minuto e tente novamente.';

  @override
  String get aiDailyQuotaExceeded =>
      'Tente novamente amanhã, ou use seu próprio serviço de modelo em Configurações.';

  @override
  String get aiProviderBusy =>
      'O serviço do modelo está ocupado. tente novamente mais tarde.';

  @override
  String get aiProtocolMismatch =>
      'Este API URL ou modelo não suporta a solicitação.';

  @override
  String get aiTextToolCall =>
      'O modelo ainda devolveu chamadas de ferramentas como texto após o retrying. Verifique se o modelo e a ferramenta de suporte API chamam.';

  @override
  String get metadataAutomaticQueued => 'Na fila para identificação';

  @override
  String get metadataAutomaticWaitingConfig =>
      'Adicione um token válido do TMDB para buscar informações de mídia automaticamente. Você ainda pode importar arquivos NFO locais e reproduzir seus vídeos.';

  @override
  String get metadataAutomaticRetry => 'Tentar novamente as buscas pendentes';

  @override
  String metadataAutomaticStatus(
    int queued,
    int running,
    int waiting,
    int failed,
  ) {
    return 'Busca em segundo plano · $queued na fila · $running em andamento · $waiting aguardando seleção · $failed com erro';
  }

  @override
  String get fileSources => 'Fonte de Arquivo';

  @override
  String get nameFileSource => 'Nome do arquivo Fonte';

  @override
  String get fileSourceEnable => 'Permite';

  @override
  String get fileSourceDisable => 'deficiência';

  @override
  String get fileSourceDisabled => 'deficiência';

  @override
  String get noFileSources =>
      'Não há fontes de arquivos ainda. Adicione uma pasta para criar sua biblioteca.';

  @override
  String get removeFileSourceConfirm => 'Remover esse arquivo de origem?';

  @override
  String get libraryEmptyNoMedia =>
      'Não foi encontrada nenhuma mídia. Verifique novamente ou verifique os nomes dos seus arquivos.';

  @override
  String get chooseFolderDescription =>
      'Selecione uma pasta como fonte de arquivo. A digitalização adiciona mídia à sua biblioteca sem a descarregar.';

  @override
  String get confirmFolder => 'Use este folheto';

  @override
  String get libraryNoFileSources =>
      'Não há fontes de arquivos ainda. Adicionar uma pasta a uma conexão em Fontes.';

  @override
  String get sourceTabConnections => 'Conexões';

  @override
  String get sourceTabFileSources => 'Fontes de arquivos';

  @override
  String get aiNewChat => 'Nova conversação';

  @override
  String get aiChatHistory => 'Conversações';

  @override
  String get aiShowMedia => 'Mostrar Home Conteúdo';

  @override
  String get aiExpandChat => 'Expandir em casa';

  @override
  String get aiLatest => 'Voltar para Últimas';

  @override
  String get aiDraftNext => 'Você pode escrever sua próxima mensagem.';

  @override
  String get aiSuggestMedia => 'Ajude-me a encontrar um filme';

  @override
  String get aiSuggestResume => 'Onde eu deixei de lado?';

  @override
  String get aiToolPreparing => 'Preparação';

  @override
  String get aiToolRunning => 'Corrida';

  @override
  String get aiToolWaiting => 'Aguardando confirmação';

  @override
  String get aiToolSucceeded => 'Completado';

  @override
  String get aiToolCancelled => 'Não executado ou cancelado';

  @override
  String get aiActionExpired =>
      'Esta ação não está mais disponível. Selecione novamente.';

  @override
  String get aiRemoteImageBlocked => 'Imagem remota não carregada';

  @override
  String get aiOpenLink => 'O link externo?';

  @override
  String get aiLinkBlocked => 'Este link não pode ser aberto';

  @override
  String get aiTaskSubmitted => 'Tarefa apresentada';

  @override
  String get aiPartialFailure => 'Algumas fontes não estão disponíveis';

  @override
  String get aiMoreResults =>
      'Mais resultados estão disponíveis. Peça para ver outra página.';

  @override
  String get aiNoResults => 'Sem resultados correspondentes';

  @override
  String get aiUntitledChat => 'Nova conversação';

  @override
  String get aiHistoryEmpty => 'Ainda não há conversas';

  @override
  String get aiReplying => 'Responder...';

  @override
  String get aiToolSummary => 'Ações e resultados vêm de serviços locais';

  @override
  String get aiEarlier => 'Carregar mensagens anteriores';

  @override
  String get anonymousHelp =>
      'Deixe o nome de usuário e a senha em branco para acesso anônimo.';

  @override
  String get s3AccessKey => 'Chave de acesso ID';

  @override
  String get s3SecretKey => 'Chave de acesso secreta';

  @override
  String get s3AnonymousHelp => 'Os bancos públicos não precisam de chaves.';

  @override
  String get s3Region => 'Região (opcional, padrão us-east-1)';

  @override
  String get s3PathHint => 'bucket/prefixo opcional, por exemplo, mídia/filme';

  @override
  String get remotePathHint =>
      'Por exemplo, mídia / filmes; deixe em branco para a raiz';

  @override
  String get dlnaSearch => 'Pesquisar Rede Local';

  @override
  String get dlnaSearching => 'Procurando...';

  @override
  String get dlnaNoDevices =>
      'Não foi encontrado nenhum servidor de mídia. Você pode inserir manualmente a descrição do dispositivo URL.';

  @override
  String get dlnaDevice => 'Dispositivo';

  @override
  String get dlnaAddress => 'Descrição do dispositivo URL';

  @override
  String get dlnaAddressHelp =>
      'Preenchido quando você escolher um dispositivo descoberto; você também pode inserir manualmente.';

  @override
  String get aiOpenExternal => 'Link aberto';

  @override
  String get serverBrowseAll => 'Todos os';

  @override
  String get serverUnavailable => 'Não consigo acessar este servidor';

  @override
  String get serverEmpty => 'Nada aqui ainda';

  @override
  String get serverLoadMore => 'Carregar mais';

  @override
  String get localLibrary => 'Biblioteca Local';

  @override
  String get remoteHomeAccess => 'Home Acesso remoto';

  @override
  String get remoteProxy => 'Serviço de Proxy (frpc proxy)';

  @override
  String get remoteNoProxies =>
      'Não há serviços remotos disponíveis. Junte-se a um espaço em Configurações → Espaço compartilhado e, em seguida, atualize os serviços remotos.';

  @override
  String remoteProxyMissing(String name) {
    return '$name (falta nas configurações do aplicativo)';
  }

  @override
  String get remoteLanAddress => 'Endereço: Paired LAN HTTPS';

  @override
  String get remoteLanFingerprint => 'LAN Certificação de Serviço SHA-256';

  @override
  String get remoteLanIdentityHelp =>
      'Verifique a impressão digital hexadecimal de 64 dígitos através de um canal confiável.';

  @override
  String get remoteAutomatic =>
      'Automático: verificado LAN, caso contrário, remoto';

  @override
  String get remoteLocalOnly => 'LAN apenas';

  @override
  String get remoteRemoteOnly => 'Apenas a distância';

  @override
  String get developerMode => 'Desenvolvedor de Moda';

  @override
  String get developerModeDescription => 'Mostrar ferramentas de debugging.';

  @override
  String get debugToolsSwitch => 'Ferramentas de Debug';

  @override
  String get developerEntryUnlocked =>
      'As opções do desenvolvedor agora aparecem nas configurações.';

  @override
  String get developerEntryAlreadyUnlocked =>
      'A entrada do desenvolvedor já está disponível.';

  @override
  String developerUnlockRemaining(int count) {
    return 'Toque mais $count vezes para exibir as opções de desenvolvedor';
  }

  @override
  String get metadataConfigureInSettings =>
      'Adicione um token de leitura em Configurações → TMDB para pesquisar.';

  @override
  String get scrapeManagement => 'Importação de informações de mídia';

  @override
  String get scrapedCount => 'Artigos com informações importadas';

  @override
  String scrapedCountValue(int count) {
    return '$count Artigos';
  }

  @override
  String get scrapeStorage => 'Armazenamento usado';

  @override
  String scrapeStorageDetail(String database, String artwork) {
    return 'Base de dados $database · Cache de imagem $artwork';
  }

  @override
  String get scrapeLoading => 'Calculando...';

  @override
  String get scrapeClear => 'Informações Mídia Importada';

  @override
  String get scrapeClearHint =>
      'Elimina TMDB e NFO detalhes e cartazes em cache.';

  @override
  String get scrapeClearTitle => 'Informações de mídia importadas claras?';

  @override
  String get scrapeClearDescription =>
      'Isso exclui permanentemente os dados do TMDB e NFO, as correspondências e os pôsteres baixados. Os vídeos, o progresso de reprodução, os dados fornecidos pelo servidor e suas edições serão preservados. A busca automática será retomada se o TMDB estiver configurado.';

  @override
  String get scrapeCleared => 'Importação de informações de mídia limpa.';

  @override
  String get scrapeClearFailed =>
      'Não foi possível.Tente novamente mais tarde.';

  @override
  String get artworkCacheLimit => 'Limite do cache de imagens';

  @override
  String get artworkCacheLimitDescription =>
      'Quando o cache fica cheio, as imagens baixadas há mais tempo são removidas. As imagens protegidas são preservadas.';

  @override
  String get metadataProgressDone => 'Busca de informações concluída';

  @override
  String get edit => 'Editar';

  @override
  String get refresh => 'Atualizar';

  @override
  String get addFileSourceShort => 'Adicionar folheto';

  @override
  String shelfViewAll(int count) {
    return 'Todos $count';
  }

  @override
  String get recentlyAdded => 'Adicionados recentemente';

  @override
  String get homeFeatured => 'Destaques';

  @override
  String get homeHeroDetails => 'Detalhes';

  @override
  String get detailResume => 'Continuar';

  @override
  String detailResumeEpisode(int season, int episode) {
    return 'Continuar T$season · E$episode';
  }

  @override
  String detailPlayEpisode(int season, int episode) {
    return 'Reproduzir T$season · E$episode';
  }

  @override
  String detailMinutesLeft(int n) {
    return 'Restam $n min';
  }

  @override
  String detailVersionTag(String tag) {
    return 'Versão · $tag';
  }

  @override
  String get detailStarring => 'Com';

  @override
  String get detailSource => 'Fonte';

  @override
  String get detailMore => 'Mais';

  @override
  String get tvShows => 'TV Exibições';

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
  String get detailCastAndCrew => 'Elenco e equipe';

  @override
  String get detailGenres => 'Gêneros';

  @override
  String get detailCollection => 'Coleção';

  @override
  String get detailVersions => 'Versões';

  @override
  String get detailViewAll => 'Ver tudo';

  @override
  String get detailScrollStart => 'Voltar ao início';

  @override
  String get detailScrollEnd => 'Ir para o fim';

  @override
  String detailEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episódios',
      one: '1 episódio',
    );
    return '$_temp0';
  }

  @override
  String detailMovieCount(int n) {
    return '$n filmes';
  }

  @override
  String detailRuntime(int n) {
    return '$n min';
  }

  @override
  String get markWatched => 'Mark como observado';

  @override
  String get markUnwatched => 'Marcado como invisível';

  @override
  String get aiMore => 'Mais';

  @override
  String get aiGreeting => 'O que você gostaria de assistir hoje à noite?';

  @override
  String get aiSuggestTonight => 'Recomendo um filme para hoje à noite';

  @override
  String get aiSuggestContinue => 'Continuar o que eu estava assistindo';

  @override
  String get aiSuggestSciFi => 'O que é ciência-ficção na minha biblioteca?';

  @override
  String get aiTestConnection => 'Teste de conexão';

  @override
  String get aiCheckingConnection => 'Teste de conexão...';

  @override
  String get aiConnectionOk =>
      'O teste de conexão passou (ainda não salvo).Tappe em Salvar para aplicar.';

  @override
  String get aiConnectionOkNoTools =>
      'O teste de conexão passou sem suporte de ferramentas (ainda não salvo).';

  @override
  String get aiInvalidSettings =>
      'Digite um HTTPS API URL válido e um nome de modelo.';

  @override
  String get remoteConnectionMode => 'Modo de conexão';

  @override
  String get ffmpegSnapshotDebug => 'FFmpeg Debug snapshot';

  @override
  String get ffmpegSnapshotAgain => 'Tome outro';

  @override
  String ffmpegSnapshotAt(String time, String duration) {
    return 'Frame no $time de $duration';
  }

  @override
  String ffmpegSnapshotFailed(String reason) {
    return 'Snapshot falhou ($reason)';
  }

  @override
  String get ffmpegUnavailable =>
      'FFmpeg processamento não está disponível nesta versão.';

  @override
  String get asrDebugTitle => 'Depuração de áudio e legendas';

  @override
  String get asrChooseEpisode => 'Escolha um episódio';

  @override
  String get asrSectionResource => 'Recurso atual';

  @override
  String get asrSectionInput => 'Entrada';

  @override
  String get asrSectionBackend => 'Reconhecimento';

  @override
  String get asrSectionActions => 'Ações';

  @override
  String get asrSectionStatus => 'Status';

  @override
  String get asrSectionAudio => 'Resultado do áudio';

  @override
  String get asrSectionSubtitles => 'Legendas';

  @override
  String get asrSectionDebug => 'Informações de depuração';

  @override
  String get asrTitle => 'Título';

  @override
  String get asrEpisode => 'Episódio';

  @override
  String get asrVersion => 'Versão';

  @override
  String get asrDuration => 'Duração';

  @override
  String get asrUnknown => 'Desconhecido';

  @override
  String get asrStart => 'Início (s ou mm:ss)';

  @override
  String get asrEnd => 'Fim (s ou mm:ss)';

  @override
  String get asrWhole => 'Episódio inteiro';

  @override
  String get asrRangeHint =>
      'Os primeiros 60 segundos estão selecionados. Escolha Episódio inteiro para processar todo o vídeo.';

  @override
  String get asrWholeUnavailable =>
      'A duração é desconhecida. Escolha um intervalo para processar.';

  @override
  String get asrRangeInvalid =>
      'Escolha um horário de término depois do início e dentro da duração do vídeo.';

  @override
  String asrChannels(int n) {
    return '$n canais';
  }

  @override
  String get asrNotDecodable => 'Sem suporte à decodificação';

  @override
  String get asrEmbedded => 'No dispositivo';

  @override
  String get asrHttp => 'Serviço HTTP';

  @override
  String get asrNoBackends =>
      'Configure um serviço ou modelo de reconhecimento.';

  @override
  String get asrChecking => 'Verificando…';

  @override
  String asrBackendReady(String engine, String revision) {
    return 'Pronto · $engine · modelo $revision';
  }

  @override
  String asrBackendUnavailable(String reason) {
    return 'Indisponível: $reason';
  }

  @override
  String get asrExtractOnly => 'Extrair somente o áudio';

  @override
  String get asrExtractAndTranscribe => 'Extrair áudio e gerar legendas';

  @override
  String get asrStagePreparing => 'Preparando a mídia';

  @override
  String get asrStageExtracting => 'Extraindo áudio';

  @override
  String get asrStageUploading => 'Enviando áudio';

  @override
  String get asrStageQueued => 'Na fila';

  @override
  String get asrStageTranscribing => 'Transcrevendo a fala';

  @override
  String get asrStageFormatting => 'Gerando legendas';

  @override
  String get asrCancelling => 'Cancelando…';

  @override
  String get asrCancelled => 'Cancelado';

  @override
  String get asrSucceeded => 'Concluído';

  @override
  String asrFailed(String reason) {
    return 'Falha: $reason';
  }

  @override
  String get asrAudioTrack => 'Faixa';

  @override
  String get asrAudioFormat => 'Formato';

  @override
  String get asrAudioSize => 'Tamanho';

  @override
  String get asrAudioReused => 'Usando áudio de uma extração correspondente';

  @override
  String get asrNoSpeech => 'Nenhuma fala reconhecida neste intervalo.';

  @override
  String get asrWholeResult => 'Episódio inteiro';

  @override
  String asrPartialResult(String start, String end) {
    return 'Intervalo selecionado: $start – $end';
  }

  @override
  String get asrSave => 'Salvar legenda';

  @override
  String get asrExport => 'Exportar…';

  @override
  String get asrExported => 'Exportado.';

  @override
  String get asrSaved =>
      'Legenda salva. Procure por “Reconhecida” na lista de legendas.';

  @override
  String get asrSavedPartial =>
      'Intervalo salvo. Procure por “Reconhecida” na lista de legendas.';

  @override
  String get asrSaveHint =>
      'Salve antes de sair para guardar a nova legenda. As legendas existentes e a reprodução são preservadas.';

  @override
  String get asrTaskId => 'ID da tarefa';

  @override
  String get asrBackendLabel => 'Mecanismo';

  @override
  String get asrModel => 'Modelo';

  @override
  String get asrEngine => 'Motor';

  @override
  String get asrLanguage => 'Idioma (auto / zh / en …)';

  @override
  String get asrRemoteJob => 'Tarefa remota';

  @override
  String get asrError => 'Erro';

  @override
  String get asrContinue => 'Continuar';

  @override
  String get asrWholeTitle => 'Processar o vídeo inteiro?';

  @override
  String asrWholeBody(String duration, String size) {
    return 'Duração $duration, cerca de $size de áudio. Isso pode levar algum tempo.';
  }

  @override
  String get asrUploadTitle => 'Enviar áudio a um serviço de reconhecimento?';

  @override
  String asrUploadBody(String host, String range, String insecure) {
    return 'O áudio de $range será enviado para $host. $insecure';
  }

  @override
  String get asrUploadInsecure =>
      'Este serviço usa HTTP. O áudio será enviado sem criptografia.';

  @override
  String get asrUploadAllow => 'Permitir envio';

  @override
  String get asrUploadAuthorized => 'Envio permitido';

  @override
  String get asrErrorNoAudio => 'Este arquivo não tem uma faixa de áudio.';

  @override
  String get asrErrorDurationUnknown => 'Duração desconhecida.';

  @override
  String get asrErrorModelMissing => 'Modelo não instalado.';

  @override
  String get asrErrorEngineUnavailable =>
      'O reconhecimento no dispositivo não está disponível aqui.';

  @override
  String get asrErrorUnreachable => 'Não foi possível acessar o serviço.';

  @override
  String get asrErrorUnauthorized =>
      'O serviço não conseguiu autenticar você. Verifique o token de acesso.';

  @override
  String get asrErrorUploadConsent =>
      'O envio de áudio para este serviço ainda não foi autorizado.';

  @override
  String get asrErrorTls =>
      'Não foi possível verificar o certificado do serviço.';

  @override
  String get asrErrorRemoteStream =>
      'Esta fonte ainda não pode ser lida localmente.';

  @override
  String get asrErrorTrackChanged =>
      'O arquivo mudou. Selecione novamente a faixa de áudio.';

  @override
  String get asrSettingsTitle => 'Reconhecimento de fala';

  @override
  String get asrModelFooter =>
      'Faça o download de um modelo para usá-lo. OpenPlayX verifica o arquivo primeiro.';

  @override
  String get asrModelDownload => 'Baixar';

  @override
  String asrModelDownloading(String done, String total) {
    return 'Baixando $done / $total';
  }

  @override
  String get asrModelDownloadFailed =>
      'O download falhou ou não foi possível validar o arquivo.';

  @override
  String get asrModelImport => 'Importar arquivo de modelo…';

  @override
  String get asrModelImportRejected =>
      'Arquivo de modelo desconhecido. Verifique o tamanho ou a soma de verificação.';

  @override
  String get asrModelInstalled => 'Instalado';

  @override
  String get asrModelInUse => 'Instalado · em uso';

  @override
  String get asrModelNotInstalled => 'Não instalado';

  @override
  String get asrModelUse => 'Usar';

  @override
  String get asrModelRemove => 'Remover';

  @override
  String get asrServicesTitle => 'Serviços de reconhecimento';

  @override
  String get asrAddService => 'Adicionar serviço HTTP';

  @override
  String get asrEditService => 'Editar serviço';

  @override
  String get asrRemoveService => 'Remover';

  @override
  String get asrServicePrivacy =>
      'Envia áudio com sua autorização. Links de vídeo e credenciais de NAS ficam de fora.';

  @override
  String get asrServiceName => 'Nome';

  @override
  String get asrServiceUrl => 'URL do serviço';

  @override
  String get asrServiceToken => 'Token de acesso';

  @override
  String get asrServiceUrlInvalid =>
      'Insira uma URL https:// sem credenciais. Use http:// somente quando permitido abaixo.';

  @override
  String get asrServiceInvalid => 'Verifique o modelo e o idioma.';

  @override
  String get asrAllowHttp =>
      'Permitir HTTP sem criptografia (somente na rede local)';

  @override
  String get asrAllowHttpHint =>
      'O áudio seria enviado sem criptografia. A verificação de certificados HTTPS permanece ativa.';

  @override
  String get asrInstallModel => 'Instale ou selecione um modelo';

  @override
  String get asrRecheck => 'Verificar novamente';

  @override
  String asrTranscribeBlocked(String reason) {
    return 'Reconhecimento indisponível: $reason';
  }

  @override
  String get embeddedSubtitles => 'Subtítulos embutidos';

  @override
  String get externalSubtitles => 'Legendas externas';

  @override
  String get recognizedSubtitles => 'Subtítulos reconhecidos';

  @override
  String get recognizedSubtitleBadge => 'Reconhecido';

  @override
  String recognizedSubtitleTitle(String time) {
    return 'Avaliação $time';
  }

  @override
  String recognizedSubtitlePartial(String start, String end) {
    return 'Parcial $start–$end';
  }

  @override
  String get recognizedSubtitleFull => 'Todo o episódio';

  @override
  String get addSourceConnection => 'Adicionar conexão';

  @override
  String get sourcesDescription =>
      'Conecte um servidor, um serviço de armazenamento em nuvem ou uma pasta.';

  @override
  String sourceActions(String name) {
    return 'Ações para $name';
  }

  @override
  String get browseSourceFiles => 'Browse arquivos';

  @override
  String get sourceAwaitingVerification => 'Aguardando verificação';

  @override
  String sourceFileCount(int count) {
    return '$count fontes de arquivos';
  }

  @override
  String get sourceRootFolder => 'Pasta raiz';

  @override
  String get rescanFileSource => 'Resgate';

  @override
  String plAbASet(String time) {
    return 'Ponto A definido em $time';
  }

  @override
  String get plAbClear => 'Limpar repetição A–B';

  @override
  String get plAbCleared => 'Repetição A–B removida';

  @override
  String get plAbLoop => 'Repetição A–B';

  @override
  String plAbLooping(String a, String b) {
    return 'Repetindo de $a a $b';
  }

  @override
  String get plAbSetA => 'Definir ponto A';

  @override
  String get plAbSetB => 'Definir ponto B';

  @override
  String get plAdvancedTools => 'Linha de ferramentas avançadas';

  @override
  String get plAspectDefault => 'Padrão';

  @override
  String get plAspectRatio => 'Proporção da imagem';

  @override
  String get plAudioDelay => 'Atraso do áudio';

  @override
  String plBoosting(String speed) {
    return 'Avanço rápido em $speed · solte para voltar';
  }

  @override
  String get plDelayHint =>
      'Valores positivos atrasam a reprodução do áudio ou a exibição das legendas.';

  @override
  String get plExitFullscreen => 'Sair da tela cheia';

  @override
  String get plFaster => 'Mais rápido';

  @override
  String get plFitBest => 'Melhor ajuste';

  @override
  String get plFitFill => 'Preencher';

  @override
  String get plFitMode => 'Tamanho da imagem';

  @override
  String get plFitOriginal => 'Tamanho original';

  @override
  String get plFullscreen => 'Tela cheia';

  @override
  String get plGo => 'Ir';

  @override
  String get plInfo => 'Informações';

  @override
  String get plInfoDuration => 'Duração';

  @override
  String get plInfoResolution => 'Resolução';

  @override
  String get plInfoTitle => 'Título';

  @override
  String get plJumpBackMedium => 'Voltar 1 minuto';

  @override
  String get plJumpExtraShort => 'Pular 3 segundos';

  @override
  String get plJumpForwardMedium => 'Avançar 1 minuto';

  @override
  String get plJumpLong => 'Pular 5 minutos';

  @override
  String plJumpSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get plJumpToTime => 'Ir para um tempo';

  @override
  String get plJumpToTimeInvalid =>
      'Digite um tempo no formato 1:23:45 ou 12:30.';

  @override
  String get plLoadSubtitle => 'Carregar arquivo de legenda…';

  @override
  String get plLockShort => 'Bloquear';

  @override
  String get plMediaInfo => 'Informações de mídia';

  @override
  String get plMenuAudio => 'Áudio';

  @override
  String get plMenuPlayback => 'Reprodução';

  @override
  String get plMenuSubtitle => 'Legendas';

  @override
  String get plMenuVideo => 'Vídeo';

  @override
  String get plMenuView => 'Visualização';

  @override
  String get plMute => 'Silenciar';

  @override
  String get plMuted => 'Sem som';

  @override
  String get plNextAudioTrack => 'Próxima faixa de áudio';

  @override
  String get plNextSubtitle => 'Próxima legenda';

  @override
  String get plNormalSpeed => 'Velocidade normal';

  @override
  String get plOrientationShort => 'Girar';

  @override
  String get plPicture => 'Imagem';

  @override
  String get plPictureAndSound => 'Imagem e som';

  @override
  String get plInvertColors => 'Inverter as cores';

  @override
  String get plInvertColorsOn => 'Ativado';

  @override
  String get plInvertColorsOff => 'Desativado';

  @override
  String get plInvertColorsUnavailable => 'Indisponível';

  @override
  String get plInvertColorsFailed =>
      'Não foi possível alterar a inversão de cores do vídeo.';

  @override
  String get plRepeatMode => 'Repetição';

  @override
  String get plRepeatOff => 'Sem repetição';

  @override
  String get plRepeatOne => 'Repetir este item';

  @override
  String get plReset => 'Redefinir';

  @override
  String get plSettingsAndEffects => 'Configurações e efeitos';

  @override
  String get plShortcuts => 'Atalhos de teclado';

  @override
  String plShortcutJump(String time) {
    return 'Pular $time';
  }

  @override
  String get plSpeedFine => 'Ajuste fino da velocidade';

  @override
  String get plPreviousSubtitle => 'Legenda anterior';

  @override
  String get plShortcutFocus => 'Próximo controle';

  @override
  String get plShortcutClose => 'Fechar ou voltar um nível';

  @override
  String get plShortcutTimeline => 'Linha do tempo (primeiro Tab)';

  @override
  String get plShortcutPreview => 'Pré-visualizar posição';

  @override
  String get plShortcutEnds => 'Pré-visualizar início / fim';

  @override
  String get plShortcutCommit => 'Ir para a posição';

  @override
  String get plShortcutDiscard => 'Descartar';

  @override
  String get plShowPosition => 'Mostrar posição';

  @override
  String get plSleepEndOfItem => 'Fim do item';

  @override
  String get plSleepFinished => 'A reprodução foi pausada pelo timer';

  @override
  String plSleepMinutes(int minutes) {
    return '$minutes minutos';
  }

  @override
  String get plSleepOff => 'Desativado';

  @override
  String get plSleepShort => 'Timer';

  @override
  String get plSleepTimer => 'Timer de repouso';

  @override
  String get plSlideToUnlock => 'Deslize para a direita para desbloquear';

  @override
  String get plSlower => 'Mais lento';

  @override
  String get plSnapshot => 'Captura';

  @override
  String get plSnapshotFailed => 'Não foi possível salvar a captura';

  @override
  String plSnapshotSaved(String path) {
    return 'Captura salva em $path';
  }

  @override
  String get plSpeedShort => 'Velocidade';

  @override
  String get plStatistics => 'Estatísticas';

  @override
  String get plStatsAudio => 'Áudio reproduzido / perdido';

  @override
  String get plStatsDemux => 'Taxa de bits da demultiplexação';

  @override
  String get plStatsDecoding => 'Decodificação de vídeo';

  @override
  String get plDecodingHardware => 'Hardware';

  @override
  String get plDecodingSoftware => 'Software';

  @override
  String get plDecodingUnknown => 'Desconhecido';

  @override
  String get plStatsFrames => 'Quadros exibidos / perdidos';

  @override
  String get plStatsInput => 'Taxa de bits de entrada';

  @override
  String get plStatsOverlay => 'Sobreposição de estatísticas';

  @override
  String get plStatsRead => 'Velocidade de leitura';

  @override
  String get plStop => 'Parar';

  @override
  String get plSubtitleDelay => 'Atraso da legenda';

  @override
  String get plSync => 'Sincronizar';

  @override
  String get plTimeTooltip =>
      'Clique: tempo total ou restante · Clique duplo: ir para um tempo';

  @override
  String get plToggleControls => 'Mostrar ou ocultar controles';

  @override
  String get plToggleSubtitles => 'Ativar ou desativar legendas';

  @override
  String get plTrackAudio => 'Áudio';

  @override
  String get plTracks => 'Áudio e legendas';

  @override
  String get plTracksShort => 'Faixas';

  @override
  String get plTrackSubtitle => 'Legenda';

  @override
  String get plTrackVideo => 'Vídeo';

  @override
  String get plUnsupported => 'Indisponível neste reprodutor';

  @override
  String get plZoom => 'Zoom';

  @override
  String get plZoomOriginal => 'Original';

  @override
  String get plMenuPlaybackControl => 'Controles de reprodução';

  @override
  String plBoostingShort(String speed) {
    return 'Avanço rápido em $speed';
  }

  @override
  String get plSeekWaiting => 'Buscando…';

  @override
  String get plSeekBuffering => 'Carregando…';

  @override
  String get plSeekFailed => 'Falha ao pular';

  @override
  String get plSeekTimedOut => 'Tempo esgotado ao pular';

  @override
  String plSeekDone(String time) {
    return 'Posição: $time';
  }

  @override
  String get plPreciseSeek => 'Posição precisa';

  @override
  String get plSeekReleaseToCancel => 'Solte para cancelar';

  @override
  String get plSeekOrigin => 'Posição original';

  @override
  String get plAtStart => 'Já está no início';

  @override
  String get plAtEnd => 'Já está no fim';

  @override
  String get plSwipeUpToLock => 'Deslize para cima para bloquear';

  @override
  String plSpeedLocked(String speed) {
    return 'Velocidade bloqueada em $speed';
  }

  @override
  String get plExternalSubtitleShort => '+ Externo';

  @override
  String get listSeparator => ', ';

  @override
  String get remoteAccess => 'Acesso remoto';

  @override
  String get remoteHomeAndRoutes => 'Home e rotas de conexão';

  @override
  String get remoteImportTitle => 'Configuração remota de importação';

  @override
  String get remoteImportFooter =>
      'Coloque a configuração do aplicativo exportada pelo Relay. É aplicável imediatamente após a importação.';

  @override
  String get remoteImportPlaceholder => 'Configuração do aplicativo JSON';

  @override
  String get remoteImport => 'Importação';

  @override
  String get remoteImporting => 'Importação...';

  @override
  String get remoteImported => 'importado e aplicado.';

  @override
  String get remoteClearConfirmTitle => 'Configuração remota?';

  @override
  String get remoteClearConfirmMessage =>
      'Remove a configuração remota e as credenciais deste dispositivo. Importa novamente para restaurar o acesso remoto.';

  @override
  String get remoteClear => 'Claro';

  @override
  String get remoteClearing => 'Limpeza...';

  @override
  String get remoteCleared => 'Configuração remota limpa.';

  @override
  String get remoteNotImported => 'Ainda não importado';

  @override
  String get remoteNotImportedHint =>
      'Toque em “Importar” para adicionar uma configuração remota.';

  @override
  String get remoteServerName => 'Nome do servidor';

  @override
  String get remoteCredentials => 'Credenciais';

  @override
  String get remoteCredentialsSecure => 'Armazenamento em sistema seguro';

  @override
  String get remoteProxyUnused => 'Não utilizado por nenhuma fonte';

  @override
  String remoteProxyUsedBy(String sources) {
    return 'Fonte: $sources';
  }

  @override
  String remoteProxyPort(int port) {
    return 'Portão $port';
  }

  @override
  String get remoteConnectionDetails => 'Detalhes da conexão';

  @override
  String get remoteRelayServer => 'Serviço de Relay';

  @override
  String get remoteRelayFooter =>
      'Todo o aplicativo compartilha esta conexão.As credenciais são mantidas em armazenamento seguro do sistema.';

  @override
  String get remoteAvailableServices => 'Serviços disponíveis';

  @override
  String get remoteAvailableServicesFooter =>
      'Os serviços são fornecidos pelo Espaço atual. Selecione um em Edit Source → Home remote access.';

  @override
  String get remoteNeedsAttention => 'Precisa de atenção';

  @override
  String get remoteSourceProxyMissing =>
      'Este serviço não está disponível remotamente neste Espaço.';

  @override
  String get statusConfigured => 'Configuração';

  @override
  String get statusNotConfigured => 'Não Configurado';

  @override
  String get statusAvailable => 'Disponível';

  @override
  String get statusUnavailable => 'Não Disponível';

  @override
  String get plgGroupModel => 'Modelos';

  @override
  String get plgGroupExternal => 'Capacidade Externa';

  @override
  String get plgGroupBuiltIn => 'Capacidades construídas';

  @override
  String get plgGroupModelDescription => 'Configure o modelo que o agente usa';

  @override
  String get plgGroupExternalDescription =>
      'Serviços auto-hostados ou em nuvem que você adiciona';

  @override
  String get plgGroupBuiltInDescription =>
      'Navios com o App, todos abertos por padrão';

  @override
  String plgCount(int count) {
    return '$count';
  }

  @override
  String extToolCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ferramentas',
      one: '1 ferramenta',
    );
    return '$_temp0';
  }

  @override
  String plgInstanceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conexões',
      one: '1 conexão',
    );
    return '$_temp0';
  }

  @override
  String get plgExternalHint =>
      'Digite um endereço e token para detectar e configurar um serviço automaticamente';

  @override
  String get plgExternalEmpty => 'Ainda não há serviços externos';

  @override
  String get extConfigureTitle => 'Configurar integração externa';

  @override
  String plgBuiltInHint(int count) {
    return '$count Capacidades incorporadas. Suporte integrado significa que este aplicativo fornece a capacidade; fontes remotas ainda precisam de verificação de conexão.';
  }

  @override
  String plgShowUnconfigured(int count) {
    return 'Mostrar $count não configurado';
  }

  @override
  String get plgHideUnconfigured => 'Esconder Não Configurado';

  @override
  String get plgNoneConfigured => 'Nada ainda configurado';

  @override
  String plgGroupEmpty(String group) {
    return 'N.o $group ainda';
  }

  @override
  String get plgNoAssistant => 'Este build não inclui o assistente AI';

  @override
  String get plgSelectForDetail => 'Selecione um item para ver detalhes';

  @override
  String get plgDeviceUnsupported => 'Não suportado neste dispositivo';

  @override
  String get plgTemporarilyUnavailable => 'Temporariamente indisponível';

  @override
  String get plgDisabled => 'Plugin para deficientes';

  @override
  String plgDisableConfirmTitle(String name) {
    return 'Você está falando de “$name”?';
  }

  @override
  String get plgImpactIntro =>
      'Novas chamadas são bloqueadas imediatamente. As configurações de instância, os subtítulos gerados e o histórico são mantidos.';

  @override
  String plgImpactPlaying(int count) {
    return '$count Sessões de jogo continuam até que a reprodução termine, em seguida, liberte suas conexões.';
  }

  @override
  String plgImpactRunning(int count) {
    return '$count solicitações em execução são liberadas quando terminam.';
  }

  @override
  String plgImpactInstances(String instances) {
    return 'Instâncias afetadas: $instances';
  }

  @override
  String get actionFailedRetry => 'Algo deu errado, por favor tente novamente.';

  @override
  String get plgUnavailableReason => 'Por que não está disponível';

  @override
  String get plgSwitch => 'Plugin do Switch';

  @override
  String get plgSwitchOn => 'Aceitar novas chamadas';

  @override
  String get plgSwitchOff =>
      'Novas chamadas são bloqueadas; as configurações de instância são mantidas';

  @override
  String get plgLocation => 'Correr onde';

  @override
  String get plgLocationDevice => 'Corra neste dispositivo';

  @override
  String get plgLocationNetwork =>
      'O aplicativo se conecta a partir deste dispositivo ao armazenamento que você configurou';

  @override
  String get plgLocationSelfHosted =>
      'O aplicativo executa o adaptador neste dispositivo; o trabalho ocorre no servidor que você configurou';

  @override
  String get plgLocationCloudApi =>
      'A aplicação chama uma nuvem API a partir deste dispositivo';

  @override
  String get plgDependencies => 'Dependências';

  @override
  String plgDependency(String name, String status) {
    return '$name ($status)';
  }

  @override
  String get plgCapabilities => 'Capacidades';

  @override
  String get plgCapabilitiesFooter =>
      'Apenas os métodos que este plugin realmente implementa são listados.';

  @override
  String plgInstancesTitle(int count) {
    return 'Conexões ($count)';
  }

  @override
  String plgInstanceBusy(int playing, int running) {
    return 'Em uso: $playing jogando · $running solicitações';
  }

  @override
  String get plgNoInstances => 'Nenhuma ligação';

  @override
  String get plgOpenSettings => 'Configurações abertas';

  @override
  String get plgManageSources => 'Gerenciamento de conexões';

  @override
  String get plgRuntime => 'Estado e diagnóstico';

  @override
  String plgRevisions(String saved, String applied) {
    return 'Revisão salva: $saved · Revisão aplicada: $applied';
  }

  @override
  String get plgNotApplied => 'Ainda não';

  @override
  String get plgPendingApply =>
      'Novas configurações pendentes; a velha revisão ainda serve chamadas em andamento';

  @override
  String plgActivity(int playing, int running) {
    return 'Reprodução ativa $playing · Solicitações em execução $running';
  }

  @override
  String plgLastError(String code) {
    return 'Último erro: $code';
  }

  @override
  String get plgRefreshStatus => 'Atualizar status';

  @override
  String get plgCopyDiagnostics => 'Diagnóstico de cópia editada';

  @override
  String get plgCopyDiagnosticsHint =>
      'Sem endereços, contas, caminhos ou chaves';

  @override
  String get plgDiagnosticsCopied => 'Diagnóstico copiado';

  @override
  String get extConnectionOk => 'Conexão OK';

  @override
  String extRemoveConfirmTitle(String name) {
    return 'Remover “$name”?';
  }

  @override
  String get extRemoveConfirmMessage =>
      'Remove o endereço e o token do aplicativo. Os dados do servidor são preservados.';

  @override
  String get extNeedsRecheck =>
      'Atualize as ferramentas para usar este recurso';

  @override
  String extToolAiUnavailable(String problem) {
    return 'Indisponível para a IA: $problem';
  }

  @override
  String get extToolNeedsConfirm => 'Solicita sua confirmação antes de agir';

  @override
  String get extAiServiceUnavailable =>
      'O serviço está indisponível no momento. A IA não pode acessá-lo.';

  @override
  String get extAiNeedsRecheck =>
      'Selecione “Atualizar ferramentas” para carregar os detalhes.';

  @override
  String extAiSummary(int usable, int total) {
    return 'A IA pode usar $usable de $total ferramentas. Qualquer alteração exige sua confirmação.';
  }

  @override
  String get extRemoved => 'Esta integração externa foi removida';

  @override
  String extVersion(String version) {
    return 'Versão $version';
  }

  @override
  String get extAiCalls => 'Chamadas da IA';

  @override
  String extToolsTitle(int count) {
    return 'Atividade ($count)';
  }

  @override
  String get extNoTools => 'Sem ferramentas';

  @override
  String get extRecheck => 'Atualizar ferramentas';

  @override
  String get extCheckAccess => 'Verifique o acesso ao serviço';

  @override
  String get extConnecting => 'Conectando e detectando...';

  @override
  String extAdded(String name) {
    return 'Adicionar “$name”';
  }

  @override
  String get extConfigureFooter =>
      'Digite o endereço do serviço e o token.O aplicativo usa MCP para encontrar as ferramentas do serviço.';

  @override
  String get extOfficialProviders => 'Fornecedores oficiais';

  @override
  String get extOfficialTvmaze =>
      'Pesquisar TV shows e próximos episódios. Perguntas ir diretamente para TVmaze.';

  @override
  String get extOfficialAnilist =>
      'Pesquisar informações públicas sobre anime. Perguntas ir diretamente para AniList.';

  @override
  String get extOfficialTavily =>
      'Pesquise na web com sua própria chave e quota de Tavily.';

  @override
  String get extOfficialEnable => 'Permite';

  @override
  String get extOfficialConnectTavily => 'Conectar a Tavily';

  @override
  String get extOfficialGetKey => 'Obter uma chave API';

  @override
  String get extOfficialKey => 'Avaliações API';

  @override
  String get extOfficialKeyNotice =>
      'OpenPlayX retém a chave API apenas para a sessão atual do aplicativo. Insira-a novamente após sair do aplicativo.';

  @override
  String get tavilyGetKeyStep => 'Obtenha uma chave Tavily API';

  @override
  String get tavilyGetKeyStepHint =>
      'Faça login no painel da Tavily e copie sua chave API.';

  @override
  String get tavilyConnectStep => '2 – Colocar a chave e ligar';

  @override
  String get tavilyConnectStepHint =>
      'Coloque a chave no campo acima e, em seguida, selecione Verificar e Conectar.';

  @override
  String get extOfficialVerify => 'Verificar e conectar';

  @override
  String get extOfficialQuota =>
      'O serviço atingiu seu limite de solicitação ou quota. tente novamente mais tarde.';

  @override
  String get extOfficialUpdateKey => 'Atualização API chave';

  @override
  String get extOfficialEnableTvmaze => 'Permitir TVMaz';

  @override
  String get extOfficialEnableAnilist => 'Permitir o aniquilamento';

  @override
  String get extOfficialSearchTvmaze => 'Pesquisa de TVM';

  @override
  String get extOfficialSearchAnilist => 'Procurar Anilino';

  @override
  String get extOfficialSearchTavily => 'Procurar em Tavily';

  @override
  String get extPresets => 'Incluído com OpenPlayX';

  @override
  String get extPresetHint =>
      'Toque para adicionar.Não é necessário endereço ou token.';

  @override
  String get extServiceAddress => 'Endereço de serviço';

  @override
  String get extAccessToken => 'Token de acesso';

  @override
  String get extNameOptional => 'Nome (opcional )';

  @override
  String get extDetected => 'Detetado';

  @override
  String get extTools => 'Ferramentas';

  @override
  String get extConnect => 'Conectar e detectar';

  @override
  String get scanStatusPending => 'Não escaneado';

  @override
  String get scanStatusScanning => 'Escaneamento';

  @override
  String get scanStatusDone => 'Scan completo';

  @override
  String get scanStatusFailed => 'Scan falhou';

  @override
  String get scanStatusInterrupted => 'Scan interrompido';

  @override
  String get scanRescanHint => 'Por favor, faça o scan novamente';

  @override
  String get libraryDbTooNew =>
      'A biblioteca foi criada por uma versão mais recente. Por favor, atualize o aplicativo.';

  @override
  String get errConfigUnknownFields =>
      'A configuração contém campos desconhecidos; o original deve ser mantido.';

  @override
  String get errRemoteKinds =>
      'O acesso remoto atualmente suporta Jellyfin, Emby, Plex e SMB.';

  @override
  String get errRemoteProtocolMismatch =>
      'O protocolo de serviço remoto não corresponde; SMB atualmente suporta o modo remote-only.';

  @override
  String get errConfigVersionNoOverwrite =>
      'Versão de configuração incompatível; não pode ser sobre-escrita.';

  @override
  String get errAddressRequired => 'Por favor, insira um endereço.';

  @override
  String get errTimeoutConcurrency =>
      'O tempo de solicitação deve ser de 1 a 120 segundos e concorrência de 1 a 8.';

  @override
  String get errScopeCount =>
      'Defina pelo menos um escopo de acesso; no máximo 100 escopo e 100 exclusões.';

  @override
  String get errScopeRelative =>
      'Os âmbitos e as exclusões devem ser caminhos relativos dentro da raiz; e os caminhos absolutos não são permitidos.';

  @override
  String get errBrowseModeUnsupported =>
      'Este plugin não suporta esse modo de navegação.';

  @override
  String get errNoSearchIndex =>
      'Este plugin não fornece pesquisa ou indexação de fundo ainda.';

  @override
  String get errLibraryNoDirPolicy =>
      'Fontes de biblioteca ainda não suportam políticas de pastas.';

  @override
  String get errChooseLocalFolder => 'Por favor, escolha uma pasta local.';

  @override
  String get errAddressRelativeSegments =>
      'O endereço não pode conter segmentos de caminho relativos.';

  @override
  String get errInvalidServerAddress =>
      'Digite um endereço de servidor válido; coloque credenciais em seus próprios campos.';

  @override
  String get errSmbAddressFormat =>
      'SMB usa a porta padrão 445: smb://host/share/optional-folder.';

  @override
  String errUserIdRequired(String kind) {
    return 'Por favor, insira o usuário $kind ID.';
  }

  @override
  String get errSftpUsernameRequired =>
      'Por favor, insira o nome de usuário SFTP.';

  @override
  String get errServerAddressRequired =>
      'Por favor, insira o endereço do servidor.';

  @override
  String get errInvalidHost =>
      'Digite um nome de host válido IP ou endereço de servidor.';

  @override
  String get errPortRange => 'A porta deve ser de 1 a 65535.';

  @override
  String get errSmbPort =>
      'Apenas a porta padrão SMB 445 é suportada. Use um endereço sem uma porta personalizada, por exemplo, 192.168.1.10 ou smb://192.168.1.10/Movies.';

  @override
  String get errPathDots => 'O caminho não pode conter “” ou “...”';

  @override
  String get errSignInFailed =>
      'Verifique a conta e a senha, ou autorize novamente.';

  @override
  String get errAddressRedirected =>
      'O endereço redireciona. Introduza o ponto de entrada real do servidor.';

  @override
  String get errCannotConnectService =>
      'Não consigo ligar ao serviço. Verifique o endereço e a rede.';

  @override
  String get errConnectTimeout =>
      'A ligação foi encerrada.Por favor, tente novamente.';

  @override
  String errKindUsernameRequired(String kind) {
    return 'Por favor, insira o nome de usuário $kind.';
  }

  @override
  String get errNoValidSignIn =>
      'O servidor não devolveu um resultado de login válido.';

  @override
  String get errPlexSessionExpired =>
      'Seu cadastro expirou. Por favor, faça login novamente no Plex.';

  @override
  String get errPlexServerUnreachable =>
      'Não é possível se conectar a este servidor Plex.';

  @override
  String errDlnaHttp(int status) {
    return 'A solicitação do dispositivo DLNA falhou (HTTP $status).';
  }

  @override
  String get errDlnaForeignHost =>
      'O dispositivo DLNA devolveu um endereço em outro host.';

  @override
  String get errDlnaNotMediaServer =>
      'Este dispositivo não é um servidor de mídia (não é um serviço de diretório de conteúdo).';

  @override
  String get errChooseFolder => 'Por favor, escolha uma pasta.';

  @override
  String get untitled => 'Sem Título';

  @override
  String get errChooseVideoOrAudio =>
      'Por favor, selecione um item de vídeo ou áudio.';

  @override
  String get errNoPlayableAddress => 'Este item não tem um endereço jogável.';

  @override
  String get plexPartMedia => 'Mídia';

  @override
  String get errPathOutsideRoot => 'O caminho está fora da raiz configurada.';

  @override
  String get errOutsideScope =>
      'Esta pasta está fora da área que esta conexão pode acessar.';

  @override
  String get errAttachmentTooLarge => 'Atração muito grande';

  @override
  String errServiceAccessDenied(String service, int status) {
    return '$service acesso negado (HTTP $status). Verifique o nome de usuário e senha.';
  }

  @override
  String get errFileNotFound => 'O arquivo ou a pasta não existe.';

  @override
  String errServiceRequestFailed(String service, int status) {
    return '$service solicitação falhou (HTTP $status).';
  }

  @override
  String get errFtpRefused => 'O servidor FTP recusou a conexão.';

  @override
  String get errFtpLogin =>
      'FTP login falhou. Verifique o nome de usuário e senha.';

  @override
  String get errFtpNoBinary =>
      'O servidor FTP não suporta transferências binárias.';

  @override
  String get errPathChars => 'O caminho contém personagens não suportados.';

  @override
  String get errFtpNoPassive => 'O servidor FTP não suporta o modo passivo.';

  @override
  String get errFolderNotFoundOrDenied =>
      'A pasta não existe ou você não tem acesso.';

  @override
  String get errFtpList => 'FTP não conseguiu listar a pasta.';

  @override
  String get errFtpNoResume =>
      'O servidor FTP não suporta reinicialização, portanto, a pesquisa não está disponível.';

  @override
  String get errFtpRead => 'Não consigo ler este arquivo FTP.';

  @override
  String get errFtpNoSize =>
      'O servidor FTP não reportou o tamanho do arquivo, por isso não pode reproduzir.';

  @override
  String get errSftpLogin =>
      'SFTP login falhou. Verifique o nome de usuário e senha.';

  @override
  String get errSftpDisabled => 'SFTP não está habilitado no servidor.';

  @override
  String get errPathDenied => 'Não há permissão para acessar este caminho.';

  @override
  String get errSftpRequest => 'SFTP solicitação falhou.';

  @override
  String get errSftpConnect => 'SFTP conexão falhou.';

  @override
  String get errSftpPlay => 'Não consigo reproduzir este arquivo SFTP.';

  @override
  String get errChooseFile => 'Por favor, escolha um arquivo.';

  @override
  String get errConnectionClosed => 'A ligação está fechada.';

  @override
  String get errUnsafeResourceUrl =>
      'O serviço de mídia devolveu um endereço de recurso inseguro.';

  @override
  String errMediaServerHttp(int status) {
    return 'A solicitação de serviço de mídia falhou (HTTP $status). Verifique o endereço e as credenciais.';
  }

  @override
  String get errServerArtworkUnavailable =>
      'Servidor artwork não está disponível';

  @override
  String get errImageTooLarge => 'Imagem muito grande';

  @override
  String get errNoPlayableVersion => 'Esta mídia não tem versão jogável.';

  @override
  String get errReselectVersion =>
      'Volte à biblioteca e escolha uma versão novamente.';

  @override
  String get errServerIdentityMismatch =>
      'A identidade do item do servidor não corresponde';

  @override
  String plexPartLabel(int index, String container) {
    return 'Arquivo $index · $container';
  }

  @override
  String get errNoPlayableFile => 'Esta mídia não tem arquivo reproduzível.';

  @override
  String get errMultiPartUnsupported =>
      'Esta mídia tem várias versões ou partes, que ainda não podem ser jogadas diretamente.';

  @override
  String get errMetadataNotThisServer =>
      'A consulta de metadados não pertence a esta instância do servidor';

  @override
  String get errArtworkNotThisServer =>
      'A obra de arte não pertence a esta instância do servidor';

  @override
  String get srcFieldFolder => 'Pasta';

  @override
  String get srcFieldWorkgroup => 'Grupo de Trabalho (Opcional)';

  @override
  String get srcFieldRegion => 'Região (Opcional';

  @override
  String srcFieldRequired(String field) {
    return 'Por favor, entre em $field.';
  }

  @override
  String get errResourceNotThisSource =>
      'O recurso não pertence a esta fonte de mídia.';

  @override
  String get errOutsideAuthorizedFolder =>
      'O arquivo está fora da pasta autorizada.';

  @override
  String get errOutsideSmbShare =>
      'O caminho está fora do compartilhamento SMB configurado.';

  @override
  String get errSmbListShares =>
      'Não consigo ler a lista de compartilhamento. Insira o caminho da pasta compartilhada em \"Advanced\" e tente novamente.';

  @override
  String get errSmbPlay => 'Não consigo reproduzir este arquivo SMB.';

  @override
  String get errAttachmentNotFound => 'Anexo não encontrado';

  @override
  String get errInvalidFileName => 'Nome de arquivo inválido.';

  @override
  String get errUnknownWriteShare =>
      'Não consigo determinar a que parte escrever.';

  @override
  String get errOpenPlayXFolderBlocked =>
      'Um arquivo com o mesmo nome existe na compartilha, então a pasta OpenPlayX não pode ser criada.';

  @override
  String get errTooManySameName =>
      'Existem muitos arquivos com o mesmo nome. Primeiro ajuste a pasta OpenPlayX.';

  @override
  String get errTempNameConflict =>
      'Conflicto de nome de arquivo temporário.Por favor, tente novamente.';

  @override
  String get errUploadIncomplete =>
      'O upload foi incompleto; o arquivo temporário foi descartado.';

  @override
  String get errSmbWrite =>
      'Escrever para SMB falhou. Certifique-se de que a conta pode escrever para esta parcela.';

  @override
  String get errAttachmentTypeOrLimit =>
      'Tipo de anexo não suportado ou limite de leitura';

  @override
  String get errSourceMissing =>
      'A fonte de mídia não existe ou sua configuração é incompatível.';

  @override
  String get errSourceKindChange =>
      'O tipo de fonte não pode ser alterado durante a edição.';

  @override
  String get errTokenRequired => 'Por favor, insira o token de acesso.';

  @override
  String get srcStatusDisabled => 'deficiência';

  @override
  String get srcStatusReady => 'Prontos';

  @override
  String get srcStatusFailed => 'Conexão falhou';

  @override
  String get srcStatusInitialized => 'Pronto para testar a conexão';

  @override
  String get srcStatusSaved => 'Salvo · Ainda não verificado';

  @override
  String get errArtworkCacheLimit => 'Limite de cache de imagem não suportado.';

  @override
  String get errExtensions =>
      'As extensões de arquivo podem conter apenas letras, dígitos, - e +, até 256.';

  @override
  String get errSourceDisabled =>
      'A fonte de mídia está desativada; sua configuração é mantida.';

  @override
  String get errPluginDisabled =>
      'Este plugin está desativado; as configurações de instância são mantidas.';

  @override
  String get errTokenExpired =>
      'O token expirou. Por favor, atualize as credenciais.';

  @override
  String get errReselectLocalFolder =>
      'Selecione novamente a pasta local para restaurar o acesso.';

  @override
  String get errCredentialsUnavailable =>
      'As credenciais não estão disponíveis. Inscreva-se novamente ou atualize-as.';

  @override
  String get errInstanceChanged =>
      'As configurações da instância mudaram. Por favor, tente novamente.';

  @override
  String get errRequestTimedOut => 'O pedido foi apagado.';

  @override
  String get errSourceUnreachable =>
      'Não é possível acessar a fonte de mídia. Verifique o endereço, permissões e credenciais.';

  @override
  String get errInvalidPaging => 'Parâmetros de Pagamento Invalido.';

  @override
  String get errInvalidSearchPaging => 'Pesquisa ou paging inválido';

  @override
  String get errSearchUnsupported => 'Esta fonte não suporta a pesquisa';

  @override
  String get errMetadataUnsupported =>
      'Esta fonte não suporta a busca de metadados';

  @override
  String get errAttachmentsUnsupported =>
      'Esta fonte não suporta anexos de leitura';

  @override
  String get errWriteUnsupported => 'Esta fonte não suporta a escrita.';

  @override
  String get errWriteTimeout =>
      'Arquivos temporários começando com .openplayx- podem permanecer no servidor.';

  @override
  String get errSourceProxyMissing =>
      'Este serviço remoto não está disponível no Espaço atual. Verifique o serviço e atualize em Configurações → Acesso remoto.';

  @override
  String get errReloadBeforeTest => 'Reinicie a configuração antes do teste.';

  @override
  String get errTestTimeout => 'Teste de conexão está fora do tempo.';

  @override
  String get errTestFailed =>
      'O teste de conexão falhou. Verifique o endereço, permissões e credenciais.';

  @override
  String get errManualScanDisabled =>
      'A digitalização manual de arquivos não está habilitada para esta fonte.';

  @override
  String get errScanLimit => 'O limite de digitalização deve ser de 1 a 5000.';

  @override
  String get errScanPageLimit =>
      'O escaneamento atingiu o limite de 1000 páginas de pastas.';

  @override
  String get errScanConfigChanged =>
      'As configurações de fonte mudaram durante a varredura.';

  @override
  String get errTooManyQueued =>
      'Existem muitas solicitações de fila para essa fonte. tente novamente mais tarde.';

  @override
  String get credNotRequired => 'Não são necessárias credenciais de conta';

  @override
  String get credMissing => 'Falta de credenciais';

  @override
  String get credConfigured => 'Credenciais salvas · Ainda não verificado';

  @override
  String get credExpiring => 'Token expira dentro de 7 dias';

  @override
  String get credExpired => 'Token expirado';

  @override
  String get credRejected => 'Autenticação falhou · Atualização de credenciais';

  @override
  String get credVerified => 'Conexão Verificada';

  @override
  String get errConfigDbTooNew =>
      'O banco de dados de configuração local é de uma versão mais recente. Por favor, atualize o aplicativo.';

  @override
  String get errConfigVersionKept =>
      'Versão de configuração incompatível; os dados originais são mantidos.';

  @override
  String get errInstanceMetaMismatch =>
      'A configuração da instância não corresponde aos seus metadados.';

  @override
  String get errInstanceQuarantined =>
      'A configuração da instância é incompatível ou danificada; foi isolada e os dados originais foram mantidos.';

  @override
  String get errInstanceNoOverwrite =>
      'Uma configuração de instância com uma versão incompatível não pode ser sobrescrita.';

  @override
  String get errConfigChangedElsewhereEdit =>
      'A configuração foi alterada em outra janela. Reload antes da edição.';

  @override
  String get errConfigChangedDelete =>
      'A configuração foi atualizada. Reload antes de excluir.';

  @override
  String get errDefaultInstanceChanged =>
      'A configuração de fonte padrão foi atualizada. Por favor, carregue novamente.';

  @override
  String get errSettingsChangedElsewhere =>
      'As configurações foram alteradas em outra janela.Por favor, carregue novamente.';

  @override
  String get pickerVideoAudio => 'Vídeo e Áudio';

  @override
  String get pickerAllFiles => 'Todos os arquivos';

  @override
  String get errSeriesIdentityConflict =>
      'Os conflitos de identidade da série ou da temporada';

  @override
  String get errInfoChangedReload =>
      'As informações mudaram. Reload e tente novamente';

  @override
  String get errWorkIdConflict =>
      'Trabalho ID conflito; confirmação manual necessária';

  @override
  String get errInvalidFieldValue => 'Valor de campo inválido';

  @override
  String get errPosterNotThisWork => 'O cartaz não pertence a este trabalho';

  @override
  String get errRemoteConfigVersion =>
      'A configuração de acesso remoto tem uma versão incompatível ou campos desconhecidos.';

  @override
  String get errRemoteOutboundCredential =>
      'Inclua tanto a configuração “outbound” quanto suas credenciais.';

  @override
  String get errRemoteUuidPlacement =>
      'O UUID só pode ser armazenado na credencial.';

  @override
  String get errRemoteCredentialInvalid =>
      'Invalididade de credenciais remotas.';

  @override
  String get errRemoteProxiesInvalid =>
      'Nomes de proxy devem ser não-vazios e únicos, e remotePort deve ser uma porta válida.';

  @override
  String get errRemotePolicyUnsupported =>
      'A política de conexão remota não é suportada.';

  @override
  String get errRemoteLanNeedsHttps =>
      'O acesso automático LAN requer um endpoint HTTPS e um certificado emparelhado SHA-256.';

  @override
  String get errRemoteUnknownField => 'Espaço de acesso remoto desconhecido.';

  @override
  String get errRemoteChooseProxy =>
      'Selecione o proxy para usar para acesso remoto.';

  @override
  String get errRemoteEndpoint =>
      'O acesso remoto requer um endpoint de serviço válido HTTP(S) ou SMB.';

  @override
  String get errRemoteProxyRef =>
      'Verifique o nome do proxy, remotePort e referência de credenciais.';

  @override
  String get errRemoteProxyHost =>
      'Proxy host ou comprimento de configuração inválido.';

  @override
  String get errRemoteTlsName => 'Nome do servidor de proxy TLS inválido.';

  @override
  String get errRemoteNeedsVless =>
      'O acoplamento precisa de uma saída VLESS TLS/REALITY com verificação de certificado.';

  @override
  String get errRemoteCaPrivateKey =>
      'A configuração CA não pode conter uma chave privada.';

  @override
  String get errRemoteRealityPublic =>
      'O cliente REALITY armazena apenas parâmetros públicos.';

  @override
  String get errRemoteAuthHeader =>
      'Os cabeçalhos auth de transporte não podem ser escritos na configuração de rota pública.';

  @override
  String get errRemoteTlsField => 'Campo de configuração TLS não suportado.';

  @override
  String get errRemoteConfigTooLarge => 'A configuração é muito ampla.';

  @override
  String get errRemoteInvalidJson =>
      'Invalido JSON.Poste as configurações completas exportadas pelo Relay.';

  @override
  String get errRemoteAppConfigShape =>
      'A configuração do aplicativo deve ser um objeto JSON com apenas “outbound” (objeto) e “proxies” (array).';

  @override
  String get errRemoteProxyShape =>
      'Cada proxy deve ter apenas “nome” (corrente) e “remotePort” (porta).';

  @override
  String get errRemoteProxiesEmpty =>
      'Os proxy não podem ser vazios e os nomes devem ser únicos.';

  @override
  String get errRemoteOutsideEndpoint =>
      'A solicitação está fora do endpoint de serviço autorizado.';

  @override
  String get errRemoteCertMismatch =>
      'O certificado de serviço não corresponde à identidade emparelhada.';

  @override
  String get errRemoteOutsidePaired =>
      'A conexão está fora do serviço emparelhado.';

  @override
  String get errRemoteLanUnreachable =>
      'O serviço LAN é inacessível ou falha na verificação de identidade.';

  @override
  String get errRemoteCellularBlocked =>
      'O acesso remoto via celular está desativado, ou a rede atual não pode ser determinada.';

  @override
  String get errRemoteCellularUnknown =>
      'Não foi possível determinar o estado celular, por isso a conexão remota foi bloqueada.';

  @override
  String get errRemoteNoCore =>
      'Este build não tem o núcleo de conexão remota. Instale um build que inclua o sing-box.';

  @override
  String get errRemoteNativeConfigTooLarge =>
      'A configuração de conexão remota é muito grande.';

  @override
  String get errRemoteCoreStart =>
      'O núcleo remoto não conseguiu iniciar. Verifique a configuração da rota.';

  @override
  String get rtDisabled => 'deficiência';

  @override
  String get rtUnchecked => 'Não Verificado';

  @override
  String get rtStarting => 'Início';

  @override
  String get rtBlocked => 'Precisa de atenção';

  @override
  String get rtError => 'erro';

  @override
  String get rtDraining => 'Acabando com';

  @override
  String get healthLastOk => 'Última ligação foi realizada';

  @override
  String get healthLocal => 'Este dispositivo';

  @override
  String get plgDraining =>
      'Novas chamadas bloqueadas; esperando pela reprodução ou tarefas para terminar';

  @override
  String plgDependencyBlocked(String name) {
    return 'A dependência “$name” está desativada ou indisponível';
  }

  @override
  String get plgNoInstanceAdded => 'Nenhum link adicionado ainda';

  @override
  String get plgAllInstancesDisabled => 'Todas as conexões estão desativadas';

  @override
  String get plgInstanceFailing => 'Uma conexão falhou';

  @override
  String get plgSomeInstancesBlocked => 'Algumas conexões precisam de atenção';

  @override
  String get plgNfoInstance => 'Regras do arquivo adjacente';

  @override
  String get plgNoTmdb => 'Esta edição não inclui as configurações TMDB';

  @override
  String get plgTmdbInstance => 'TMDB configurações';

  @override
  String get plgTmdbNoToken => 'Sem token de acesso configurado';

  @override
  String get plgNoFfmpeg =>
      'Esta plataforma ou construção não inclui o processamento de mídia FFmpeg';

  @override
  String get plgFfmpegInstance => 'Processamento no dispositivo';

  @override
  String get plgModelNotConfigured => 'Nenhum modelo ou chave configurado';

  @override
  String get plgNoSources => 'Esta construção não inclui fontes de mídia';

  @override
  String get plgNoAsr => 'Esta construção não inclui reconhecimento de fala';

  @override
  String plgModelDetail(String model) {
    return 'Modelo $model';
  }

  @override
  String get plgLocalAsrUnavailable =>
      'O motor de reconhecimento local não está disponível';

  @override
  String get errTmdbTokenRequired =>
      'Configurar um token de acesso de leitura TMDB';

  @override
  String get errQueryCancelled => 'A consulta foi cancelada';

  @override
  String get errTmdbResponseTooLarge => 'A resposta TMDB é muito grande';

  @override
  String get errTmdbAuth => 'TMDB autenticação falhou. Atualizar o token';

  @override
  String get errTmdbNotFound => 'O item TMDB não existe';

  @override
  String get errTmdbRateLimited =>
      'Existem muitas solicitações TMDB . tente novamente mais tarde.';

  @override
  String get errTmdbUnavailable => 'TMDB não está disponível temporariamente';

  @override
  String get errTmdbRequestFailed => 'A solicitação TMDB falhou';

  @override
  String get errTmdbInvalidResponse => 'Formato de resposta inválido TMDB';

  @override
  String get errTmdbUnreachable =>
      'Não consegue se conectar ao TMDB. Verifique a rede';

  @override
  String get errTmdbNoAttachments => 'TMDB não lê anexos de origem';

  @override
  String get errTmdbInvalidIds =>
      'Invalid TMDB ID ou número de temporada/episódio';

  @override
  String get errIdentifySeriesFirst =>
      'Identifique a série primeiro, depois escolha a temporada e o episódio';

  @override
  String get errTmdbRefRequired => 'Detalhes precisam de uma referência TMDB';

  @override
  String get errTmdbInvalidIdentity =>
      'TMDB Identidade ou título do item inválido';

  @override
  String get errNfoRefRequired =>
      'NFO detalhes precisam de uma referência de anexo';

  @override
  String get errNfoParse => 'Não consegui resolver o NFO';

  @override
  String get errNfoTooLarge => 'O NFO é maior que 1 MiB';

  @override
  String get errNfoDtd =>
      'DTD e declarações de entidade não são permitidas em NFO';

  @override
  String get errNfoTooManyNodes => 'O NFO tem muitos nós';

  @override
  String get errNfoTooDeep => 'O NFO é aninhado muito profundamente';

  @override
  String get errNfoType => 'Não suportado NFO tipo de item';

  @override
  String get errNfoFieldTooLong => 'Um campo NFO é muito longo';

  @override
  String get errInvalidMetadataQuery =>
      'Parâmetros de consulta de metadados inválidos';

  @override
  String get errMetadataQueryUnsupported =>
      'Esta instância de metadados não suporta essa consulta';

  @override
  String get errMediaKindUnsupported =>
      'Metadados para este tipo de mídia não são suportados';

  @override
  String get errBackgroundIdentify => 'Identificação de fundo falhou';

  @override
  String get errQueryStale => 'A consulta expirou ou foi cancelada';

  @override
  String get errTmdbConfigChanged => 'As configurações de TMDB mudaram';

  @override
  String get errRequeryCandidates => 'Mais uma vez, os candidatos';

  @override
  String get errChooseEpisodeFirst =>
      'Escolha uma temporada específica e primeiro um episódio';

  @override
  String get errCandidateNotThisQuery =>
      'O candidato não pertence a esta consulta';

  @override
  String get errDetailIdentityMismatch =>
      'Detalhes da identidade não coincidem';

  @override
  String get errReloadCandidates => 'Recarregar os candidatos';

  @override
  String get errInvalidLocalCandidate => 'Candidato Invalido';

  @override
  String get errChooseSeriesFirst => 'Escolha uma série primeiro';

  @override
  String get errConfirmMatchFirst => 'Confirme primeiro o jogo';

  @override
  String get errCatalogTooLarge =>
      'O catálogo é muito grande. Enrole o escopo de metadados';

  @override
  String get errCursorStuck => 'O cursor de paging não avançou';

  @override
  String get errEpisodeSeasonMissing => 'A temporada do episódio não existe';

  @override
  String get errSourceConfigChanged => 'A configuração da fonte mudou';

  @override
  String get errInvalidYear => 'Ano Invalido';

  @override
  String get catSourceBrowse => 'Browse dos Folders';

  @override
  String get catSourceBrowseDesc => 'Lista as pastas e arquivos desta fonte';

  @override
  String get catSourceResolve => 'Jogos';

  @override
  String get catSourceResolveDesc =>
      'Enviar o item selecionado ao reprodutor usando somente a instância da fonte vinculada';

  @override
  String get catSourceAttachments => 'Leia os anexos';

  @override
  String get catSourceAttachmentsDesc =>
      'Leia pequenos arquivos como NFO e títulos externos (limitado em tamanho)';

  @override
  String get catSearchMedia => 'Pesquisa Mídia';

  @override
  String get catSearchMediaDesc => 'Procure filmes e shows no servidor';

  @override
  String get catMetadataLookup => 'Metadados';

  @override
  String get catMetadataLookupDesc =>
      'Leia metadados organizados pelo servidor de mídia';

  @override
  String get catSourceWrite => 'Escreva novos arquivos';

  @override
  String get catSourceWriteDesc =>
      'Salve clipes de aplicativos e downloads externos como novos arquivos em uma pasta de origem; nunca sobrepõe arquivos existentes e requer confirmação';

  @override
  String get catSummaryLocal => 'As pastas neste dispositivo ou montadas';

  @override
  String get catSummarySmb => 'Ações do Windows e NAS SMB Ações';

  @override
  String get catSummaryWebdav => 'Dispositivos WebDAV em nuvem ou pastas NAS';

  @override
  String get catSummaryFtp => 'FTP Folhetos de servidor';

  @override
  String get catSummarySftp => 'Folhetos de servidor acima de SSH';

  @override
  String get catSummaryS3 =>
      'S3 - Caixas de armazenamento de objetos compatíveis';

  @override
  String get catSummaryPlex => 'Plex Media Servidores';

  @override
  String get catSummaryJellyfin => 'Serviço de mídia Jellyfin';

  @override
  String get catSummaryEmby => 'Serviço de mídia Emby';

  @override
  String get catSummaryDlna => 'DLNA Servidores de mídia na rede local';

  @override
  String get catDataLocal => 'Leia apenas as pastas que você autoriza.';

  @override
  String get catDataRemote =>
      'O aplicativo se conecta a partir deste dispositivo ao servidor que você configurou; nomes de arquivos e pastas aparecem em chats AI (só quando o uso de AI é permitido).';

  @override
  String get catNfoName => 'NFO Metadados';

  @override
  String get catNfoSummary =>
      'Leia os arquivos .nfo armazenados ao lado dos seus vídeos';

  @override
  String get catNfoToggle =>
      'Informações claras importadas em “Informações de mídia importadas”.A busca automática não tem um interruptor separado.';

  @override
  String get catNfoCap => 'Metadados locais';

  @override
  String get catNfoCapDesc =>
      'Detalhes do filme correspondem usando arquivos próximos NFO';

  @override
  String get catTmdbSummary => 'Veja filmes e shows do The Movie Database';

  @override
  String get catTmdbToggle =>
      'Remova o token de acesso para parar de usar TMDB.A busca automática não tem um switch separado.';

  @override
  String get catTmdbData =>
      'As buscas enviam o título e o ano analisados para TMDB, nunca arquivando conteúdos.';

  @override
  String get catTmdbCap => 'Veja os metadados';

  @override
  String get catTmdbCapDesc =>
      'Pesquisar e combinar filmes e shows; o anfitrião faz a escrita';

  @override
  String get catFfmpegName => 'FFmpeg Processamento de mídia';

  @override
  String get catFfmpegSummary =>
      'Snapshots, sondagem, transcodificação e extração de áudio';

  @override
  String get catFfmpegData =>
      'Processar mídia neste dispositivo; a saída é mantida na pasta do aplicativo.';

  @override
  String get catProbe => 'Teste';

  @override
  String get catProbeDesc => 'Leia duração, codecs e faixas';

  @override
  String get catTranscode => 'Transcodificar';

  @override
  String get catTranscodeDesc =>
      'Transcode para um novo arquivo com uma predefinição';

  @override
  String get dvHdr10LossWarning =>
      'Exportação apenas em HDR10. Os metadados Dolby Vision e a camada de aprimoramento foram removidos. Os detalhes FEL foram perdidos.';

  @override
  String get catDetectSkips => 'Detectar intros e outros';

  @override
  String get catDetectSkipsDesc =>
      'Compare o áudio da temporada localmente e corrija os intervalos de salto';

  @override
  String get skipIntro => 'Skip Intro';

  @override
  String get skipOutro => 'Pular os créditos';

  @override
  String get skipAdjust => 'Ajuste de intervalos de skip';

  @override
  String get skipStartHere => 'Iniciar na posição atual';

  @override
  String get skipEndHere => 'Fim da posição atual';

  @override
  String get skipDismiss => 'Ocultar nesta reprodução';

  @override
  String get catExtractSubtitle => 'Extração de subtitulos';

  @override
  String get catExtractSubtitleDesc =>
      'Exportar faixas de texto incorporado ou bitmap subtitle';

  @override
  String get catExtractAudio => 'Extração de áudio';

  @override
  String get catExtractAudioDesc =>
      'Exportar uma faixa de áudio para reconhecimento ou armazenamento';

  @override
  String get catSnapshot => 'Captura';

  @override
  String get catSnapshotDesc => 'Capture o frame em um determinado momento';

  @override
  String get catAsrName => 'Reconhecimento do discurso';

  @override
  String get catAsrSummary =>
      'Gerar subtítulos e transcrições em idioma original para vídeos';

  @override
  String get catAsrCapDesc =>
      'Gerar subtítulos/transcrições na língua original; sem tradução';

  @override
  String get catLlmName => 'Modelo Chat';

  @override
  String get catLlmSummary =>
      'Fornece o modelo de idioma grande para o assistente AI';

  @override
  String get catLlmToggle =>
      'Configure ou limpe o modelo sob “AI e modelos”; ele nunca cria ferramentas de raciocínio que se chamam a si mesmas.';

  @override
  String get catLlmData =>
      'O conteúdo do bate-papo, os resumos da página e os resultados da ferramenta são enviados para o serviço de modelo configurado, o que pode custar dinheiro.';

  @override
  String get catLlmCap => 'Chat raciocínio';

  @override
  String get catLlmCapDesc =>
      'Gerar respostas e chamadas de ferramentas para o assistente AI';

  @override
  String get catCategorySource => 'Fontes Mídia';

  @override
  String get catCategoryMetadata => 'Metadados';

  @override
  String get catCategoryMediaProcessing => 'Processamento de mídia';

  @override
  String get catCategorySpeech => 'Subtítulo Reconhecimento';

  @override
  String get catLocationNetwork => 'Rede de armazenamento';

  @override
  String get catLocationSelfHosted => 'Serviço auto-hospedado';

  @override
  String get catLocationCloudApi => 'Nuvem API';

  @override
  String get webSearchPresetName => 'Pesquisa Web';

  @override
  String get webSearchCloudHint =>
      'Use a pesquisa na web OpenPlayX sem uma chave API.';

  @override
  String get errAssistantConfig =>
      'Digite um base HTTPS API válido URL (http apenas para um servidor neste dispositivo, como http://localhost:11434/v1), modelo e limite de saída (128–16384)';

  @override
  String get errExtRootAddress =>
      'Introduza o endereço raiz do serviço, por exemplo, https://bt.example.com';

  @override
  String get errExtHttpsRequired =>
      'Endereços públicos devem usar HTTPS; HTTP é permitido apenas para LAN ou endereços locais';

  @override
  String get errExtTokenRequired => 'Por favor, insira o token de acesso';

  @override
  String get errExtTimeout => 'Conexão Timed Out';

  @override
  String get errExtUnreachable => 'Não é possível ligar para este endereço';

  @override
  String get errExtConnectorKeyMissing =>
      'Nenhum token de acesso neste dispositivo. Insira um aqui ou permita que este conector sincronize senhas.';

  @override
  String get errExtTls => 'TLS Verificação de certificado falhou';

  @override
  String get errExtTooLarge => 'O serviço devolveu dados demais';

  @override
  String errExtRejected(String reason) {
    return 'O serviço rejeitou a solicitação: $reason';
  }

  @override
  String errExtError(String code) {
    return 'O serviço devolveu um erro ($code)';
  }

  @override
  String get errExtTokenInvalid => 'Token de acesso inválido';

  @override
  String get errExtNoMcp => 'Este endereço não oferece um endpoint MCP';

  @override
  String get errArtworkCancelled => 'Carregamento de imagens foi cancelado';

  @override
  String get errArtworkQuota => 'Não há espaço de cache de imagem suficiente';

  @override
  String get errArtworkUnauthorized =>
      'O endereço da imagem não está autorizado';

  @override
  String get errArtworkTypeSize => 'Tipo ou tamanho de imagem inválido';

  @override
  String get errArtworkEmptyOrLarge => 'A imagem está vazia ou muito grande';

  @override
  String get errArtworkContentType =>
      'Tipo de conteúdo de imagem não suportado';

  @override
  String get errArtworkDecodeSize => 'A imagem decodificada é muito grande';

  @override
  String get errArtworkWait => 'Aguarde a imagem para terminar o carregamento';

  @override
  String get errLibraryClosing => 'A Biblioteca está fechada';

  @override
  String get errNameRequired => 'Por favor, insira um nome';

  @override
  String get errSeasonCycle =>
      'A fonte devolveu uma relação temporada / episódio circular';

  @override
  String get errInvalidPagingShort => 'Pagamento Invalido';

  @override
  String get errTitleRequired => 'Por favor, insira um título';

  @override
  String get errScanRunning => 'Já está em andamento um escaneamento.';

  @override
  String get errFileSourceMissing => 'A fonte do arquivo não existe';

  @override
  String get errFileSourceDisabled => 'A fonte do arquivo está desativada';

  @override
  String get errSourceScanDisabled =>
      'A digitalização não está habilitada para esta fonte';

  @override
  String get errScanTooLarge => 'O escopo da varredura é muito grande.';

  @override
  String get errScanBindingChanged => 'A conexão ou a fonte do arquivo mudou.';

  @override
  String get errSourceIdentityMismatch =>
      'A identidade de origem não corresponde';

  @override
  String get errSourceCursorStuck => 'O cursor da página de origem não avançou';

  @override
  String get errScanIncomplete =>
      'A verificação não foi concluída. Verifique a fonte e tente novamente';

  @override
  String get aiToolContextGet => 'Leia a página atual';

  @override
  String get aiToolSourceList => 'Lista de fontes de mídia';

  @override
  String get aiToolSourceBrowse => 'Browse Folha';

  @override
  String get aiToolLibraryQuery => 'Queria Biblioteca';

  @override
  String get aiToolMediaGet => 'Veja os detalhes da mídia';

  @override
  String get aiToolNfoRead => 'Leia NFO metadados';

  @override
  String get aiToolSearchMedia => 'Pesquisa Mídia';

  @override
  String get aiToolProgressQuery => 'Veja o progresso';

  @override
  String get aiToolPlaybackGet => 'Ler o estado da reprodução';

  @override
  String get aiToolPlaybackOpen => 'Iniciar reprodução';

  @override
  String get aiToolPlaybackPause => 'Pausar reprodução';

  @override
  String get aiToolPlaybackResume => 'Retomar reprodução';

  @override
  String get aiToolPlaybackStop => 'Parar reprodução';

  @override
  String get aiToolPlaybackSeek => 'Ir para uma posição';

  @override
  String get aiToolPlaybackSetSpeed => 'Ajustar a velocidade de reprodução';

  @override
  String get aiToolPlaybackSetVolume => 'Ajustar o volume';

  @override
  String get aiToolPlaybackSetSubtitle => 'Selecionar legenda';

  @override
  String get aiToolMediaProcessingCapabilities =>
      'Query Media Processing Capacidade de processamento';

  @override
  String get aiToolMediaProbe => 'Análise de mídia';

  @override
  String get aiToolMediaTranscode => 'Transcódigo / Clip';

  @override
  String get aiToolMediaExtractAudio => 'Extração de áudio';

  @override
  String get aiToolMediaSnapshot => 'Captura';

  @override
  String get aiToolMediaSaveToSource => 'Salvar de volta à fonte';

  @override
  String get aiToolTaskGet => 'Query Tarefas de Processamento';

  @override
  String get aiToolTaskList => 'Lista de tarefas de processamento';

  @override
  String get aiToolTaskCancel => 'Cancelar tarefa de processamento';

  @override
  String get aiToolTaskRetry => 'Tarefa de processamento de retrabalho';

  @override
  String get aiToolSpeechRecognitionStatus =>
      'Query status de reconhecimento de fala';

  @override
  String get aiToolSubtitleGenerate => 'Conheça os subtítulos';

  @override
  String get aiToolTranscriptGenerate => 'Gerar transcrição';

  @override
  String get aiToolSubtitleTaskGet => 'Querer subtítulo tarefa';

  @override
  String get aiToolSubtitleTaskCancel => 'Cancelar Subtítulo Tarefa';

  @override
  String get aiToolSubtitleSave => 'Salve os subtítulos';

  @override
  String get aiToolPluginStatus => 'Veja o status do plugin';

  @override
  String get aiToolMcpTavilyWebSearch => 'Pesquisa Web';

  @override
  String get aiToolWebFetch => 'Leia a página WEB';

  @override
  String get aiArgQuery => 'Queria';

  @override
  String get aiArgUrl => 'URL';

  @override
  String get aiArgRange => 'Intervalo';

  @override
  String get aiArgEnd => 'Fim';

  @override
  String get aiArgWholeMedia => 'Todos os Media';

  @override
  String get aiArgTime => 'tempo';

  @override
  String get aiArgPosition => 'Posição';

  @override
  String get aiArgPreset => 'Previsão';

  @override
  String get aiArgLanguage => 'Linguagem';

  @override
  String get aiArgFormat => 'Formato';

  @override
  String get aiArgSpeed => 'Velocidade';

  @override
  String get aiArgVolume => 'Volume';

  @override
  String get aiArgSwitch => 'Mudança';

  @override
  String get aiArgOff => 'desativado';

  @override
  String get aiArgWait => 'Espere';

  @override
  String get aiToolInput => 'ENTRADA';

  @override
  String get aiToolOutput => 'SAÍDA';

  @override
  String get aiActivityThinking => 'Pensando';

  @override
  String get aiActivityAnswering => 'Responder';

  @override
  String get aiActivityRunningDefault => 'Corrida';

  @override
  String get aiReasoningStreaming => 'Pensando...';

  @override
  String get aiReasoningDone => 'pensamento';

  @override
  String get aiReasoningUnderSecond => 'Pensar por menos de um segundo';

  @override
  String get aiStillRunning =>
      'A tarefa ainda está sendo realizada em segundo plano.';

  @override
  String get aiStatusQueued => 'Coelho';

  @override
  String get aiStatusPreparing => 'Preparação';

  @override
  String get aiStatusRunning => 'Corrida';

  @override
  String get aiStatusCancelling => 'Cancelamento';

  @override
  String get aiStatusSucceeded => 'Sucesso';

  @override
  String get aiStatusFailed => 'falhou';

  @override
  String get aiStatusCancelled => 'Cancelado';

  @override
  String get aiStatusInterrupted => 'interrompido';

  @override
  String get aiStageExtracting => 'extração';

  @override
  String get aiStageUploading => 'carregamento';

  @override
  String get aiStageQueued => 'Coelho';

  @override
  String get aiStageTranscribing => 'Transcrição';

  @override
  String get aiStageFormatting => 'Formatação';

  @override
  String aiArgWaitValue(String seconds) {
    return 'Espera ≤${seconds}s';
  }

  @override
  String aiStepPreparing(String name) {
    return 'Preparação $name ...';
  }

  @override
  String aiStepRunning(String name) {
    return 'Executando $name ...';
  }

  @override
  String aiStepWaiting(String name) {
    return 'O que é $name?';
  }

  @override
  String aiStepFailed(String name) {
    return '$name Desconhecido';
  }

  @override
  String aiStepCancelled(String name) {
    return 'Cancelação $name';
  }

  @override
  String aiShowAll(int count) {
    return 'Mostrar todos ($count caracteres)';
  }

  @override
  String aiActivityPreparingTool(String name) {
    return 'Preparação: $name';
  }

  @override
  String aiActivityTool(String name) {
    return 'Atividade: $name';
  }

  @override
  String aiActivityConfirm(String name) {
    return 'Esperando por você: $name';
  }

  @override
  String aiStepNumber(int step) {
    return 'Caminho $step';
  }

  @override
  String aiReasoningSeconds(int seconds) {
    return 'Pensado por $seconds segundos';
  }

  @override
  String aiReasoningMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Raciocinou por $minutes minutos',
      one: 'Raciocinou por um minuto',
    );
    return '$_temp0';
  }

  @override
  String get cloudJianguoyun => 'Jiangsuão';

  @override
  String get cloud123 => '123 Curiosidades de Cloud Drive';

  @override
  String get cloudJianguoyunHelp =>
      'Use sua conta e uma senha de aplicativo de terceiros. A pasta WebDAV padrão pode ser alterada.';

  @override
  String get cloud123Help =>
      'Ative o WebDAV na sua conta 123 primeiro. Introduza o URL exato e as credenciais fornecidas pelo console oficial; a disponibilidade depende do seu plano.';

  @override
  String get cloudPreset => 'WebDAV Predefinição';

  @override
  String get cloudCustom => 'Conheça o WebDAV';

  @override
  String get catSummaryCloudDrive =>
      'Navegue e reproduza arquivos em sua unidade de nuvem.';

  @override
  String get cloudSignIn => 'Entrar pelo navegador';

  @override
  String get cloudSignInHelp =>
      'Para desconectar completamente o OneDrive, remova também este aplicativo nas permissões da sua conta da Microsoft.';

  @override
  String get cloudNotConfigured =>
      'O login na nuvem não está disponível nesta construção. O editor deve configurar um aplicativo OAuth.';

  @override
  String get cloudSignInFailed =>
      'Não foi possível entrar no serviço de nuvem. Tente novamente.';

  @override
  String get cloudCallbackInvalid =>
      'O callback de autorização não foi verificado.';

  @override
  String get cloudBrowserDone =>
      'Início de sessão recebido. Pode fechar esta página e voltar ao OpenPlayX.';

  @override
  String get cloudSignInTimedOut =>
      'O início de sessão expirou. Tente novamente.';

  @override
  String get cloudPortInUse =>
      'A porta necessária para iniciar sessão está a ser usada por outro programa. Feche-o e tente novamente.';

  @override
  String get cloudRoot => 'Seleção de Root Folder';

  @override
  String get cloudRootHelp =>
      'Abra uma pasta para selecioná-la como a raiz. Somente os arquivos abaixo desta pasta serão visualizados e digitalizados.';

  @override
  String get cloudReauthorize =>
      'A autorização expirou ou foi revogada.Por favor, inscreva-se novamente.';

  @override
  String get cloudPersonalOnly =>
      'Somente contas pessoais do OneDrive são suportadas.';

  @override
  String get cloudDisconnect => 'Desconectar conta';

  @override
  String get cloudDisconnectHelp =>
      'Limpa as credenciais locais e impede as solicitações na nuvem.Também remova este aplicativo nas permissões da sua conta Microsoft ou Dropbox para revogar a concessão da plataforma.';

  @override
  String get plSwitchToLandscape => 'Alternar para a orientação horizontal';

  @override
  String get plSwitchToPortrait => 'Alternar para a orientação vertical';

  @override
  String get followSystemOrientation => 'Siga a orientação do sistema';

  @override
  String get aiUsePlatform => 'Utilize o serviço de plataforma padrão';

  @override
  String get aiUsePlatformHint => 'No API URL, modelo ou chave necessária.';

  @override
  String get aiPlatformService => 'Plataforma Serviço';

  @override
  String get aiPlatformPrivacy =>
      'Conversas e contexto de ferramentas são enviadas para OpenPlayX Cloud. No API chave necessária; sujeito a quotas de plataforma e limites de tarifa.';

  @override
  String get aiCustomService => 'Use o seu próprio serviço AI';

  @override
  String get aiCustomServiceHint =>
      'As conversas e o contexto das ferramentas são enviados diretamente ao endpoint de API configurado. O uso é cobrado ou limitado pelo provedor. Em localhost, o limite são os recursos locais. Sua chave de API permanece neste dispositivo.';

  @override
  String get detailVideoFile => 'Arquivo de vídeo';

  @override
  String get detailNoCatalogInfo =>
      'Ainda não há informações sobre o filme ou a série. Você já pode reproduzir este vídeo.';

  @override
  String get detailPlaybackProgress => 'Progresso da reprodução';

  @override
  String get detailFiles => 'Arquivos de vídeo';

  @override
  String get voiceSettings => 'Transcrição de voz';

  @override
  String get voiceSettingsHint =>
      'O áudio é carregado após a gravação.Parar de editar o texto, ou Enviar para transcrever e enviar.';

  @override
  String get voiceSettingsError =>
      'Verifique o endereço de transcrição, o modelo e a chave API nas configurações.';

  @override
  String get voiceStart => 'Início de entrada de voz';

  @override
  String get voiceStop => 'Parar e transcrever';

  @override
  String get voiceSend => 'Transcrever e enviar';

  @override
  String get voiceRecording =>
      'Gravação... Clique em parar para transcrever, ou cancelar para descartar.';

  @override
  String get voiceTranscribing => 'Transcrição...';

  @override
  String get voicePreparing => 'Preparação do microfone.';

  @override
  String get voiceUnsupported =>
      'A gravação de voz não é suportada nesta plataforma ou dispositivo.';

  @override
  String get voiceRecorderMissing =>
      'A entrada de voz precisa do comando parecord. Instale o pacote pulseaudio-utils e tente novamente.';

  @override
  String get voicePermission =>
      'Autorização do microfone negada. Permitir o acesso do microfone nas configurações do sistema e tentar novamente.';

  @override
  String get voiceEmpty =>
      'Nenhum comentário foi reconhecido.Por favor, tente novamente.';

  @override
  String get voiceTooLarge =>
      'A gravação é muito grande.Por favor, escreva uma mensagem mais curta.';

  @override
  String get voiceRecordingError =>
      'Não conseguiu gravar áudio. Verifique o microfone e tente novamente.';

  @override
  String get voiceTranscriptionError =>
      'Verifique as configurações de rede e transcrição e tente novamente.';

  @override
  String get sourceCategoryMediaServer => 'Servidores de mídia';

  @override
  String get sourceCategoryCloud => 'Armazenamento em nuvem';

  @override
  String get sourceCategoryLocal => 'Armazenamento local';

  @override
  String get sourcePickerHelp =>
      'Selecione uma fonte e uma pasta de mídia. A digitalização apenas cria um índice sem baixar arquivos, e os vídeos aparecem na Home como eles são encontrados.';

  @override
  String get sourceChooseMediaFolder => 'Selecione o Folheto de Mídia';

  @override
  String get sourceAddFolderToLibrary => 'Adicionar folhetos à biblioteca';

  @override
  String get sourceConnect => 'CONEXÃO';

  @override
  String get homeAddSourceHelp =>
      'Adicione uma pasta de mídia. Os vídeos aparecem aqui conforme forem encontrados.';

  @override
  String get addVideo => 'Adicionar Vídeos';

  @override
  String get addAndShowHome => 'Adicionar e mostrar em Home';

  @override
  String get homeScanScope => 'Pasta ou biblioteca de vídeos';

  @override
  String get homeScanScopeHelp =>
      'Os vídeos desta pasta e das subpastas aparecem na tela inicial. Se solicitado, escolha um compartilhamento, bucket ou biblioteca.';

  @override
  String get homeSavedConnections => 'Conexões salvas';

  @override
  String get homeBindingFailed =>
      'A conexão foi salva, mas os vídeos não foram adicionados à tela inicial. Tente novamente aqui ou escolha a conexão salva em Adicionar vídeos.';

  @override
  String homeFindingVideos(int count) {
    return 'Buscando vídeos · $count encontrados';
  }

  @override
  String get homeScanInterrupted =>
      'Busca interrompida. Os vídeos já encontrados continuam disponíveis.';

  @override
  String get homeNoVideos => 'Nenhum vídeo encontrado nesta seleção.';

  @override
  String get homeAdjustScope => 'Escolha outra pasta';

  @override
  String get remotePlatformTitle => 'Configuração padrão da plataforma';

  @override
  String get remotePlatformHint =>
      'Entre na sua conta para carregar os nós Relay e os serviços disponíveis para este dispositivo.';

  @override
  String get remotePlatformLogin => 'Entrar';

  @override
  String get remotePlatformGoogle => 'Continue com o Google';

  @override
  String get remotePlatformApple => 'Continue com a Apple';

  @override
  String get remotePlatformSocialEmailRequired =>
      'Permita o acesso ao e-mail e tente novamente. Com a Apple, você pode compartilhar ou ocultar o endereço.';

  @override
  String get remotePlatformSocialFailed =>
      'Não foi possível entrar. Tente novamente.';

  @override
  String get remotePlatformSocialUnavailable =>
      'Esse método de login ainda não está disponível.';

  @override
  String get remotePlatformLogout => 'Sair';

  @override
  String get remotePlatformRestore => 'Usar configuração padrão da plataforma';

  @override
  String get remotePlatformActive => 'Usando a configuração da plataforma';

  @override
  String get remoteCustomActive => 'Usando a configuração personalizada';

  @override
  String get remotePlatformEmail => 'E-mail da conta';

  @override
  String get remotePlatformAutomatic =>
      'Escolhido automaticamente pelo seu conector';

  @override
  String get remotePlatformNode => 'Nó Relay';

  @override
  String get remotePlatformEmpty =>
      'Nenhum nó Relay está disponível. Atualize depois que um administrador ativar um nó.';

  @override
  String get remotePlatformNoServices =>
      'Este dispositivo ainda não tem acesso a nenhum serviço.';

  @override
  String get remotePlatformExpired =>
      'Atualize para obter as configurações mais recentes da plataforma. As configurações anteriores continuam em uso.';

  @override
  String remotePlatformRequestFailed(String code) {
    return 'Falha na solicitação à plataforma: $code';
  }

  @override
  String get remotePlatformNodeUnavailable =>
      'Aguardando o conector informar o nó Relay.';

  @override
  String get remoteNodeTest => 'Testes de Nódulos';

  @override
  String get remoteNodeTestHint =>
      'Verifica a conexão do dispositivo TCP/TLS com os nós do Relay. Verifique os serviços domésticos separadamente.';

  @override
  String get remoteNodeUnreachable => 'Inaceitável';

  @override
  String remoteNodeLatency(int ms) {
    return '$ms ms';
  }

  @override
  String get remotePlatformNotLoaded =>
      'Não foi possível carregar a configuração da plataforma. Atualize para tentar novamente.';

  @override
  String get remotePlatformRegister => 'Criar conta na plataforma';

  @override
  String get remotePlatformRegisterHint =>
      'Digite seu e-mail. Vamos enviar um código de 6 dígitos para concluir o cadastro.';

  @override
  String get remotePlatformSendRegistration => 'Enviar código de verificação';

  @override
  String get remotePlatformRegistrationSent =>
      'Se o endereço puder ser cadastrado, você receberá um código de verificação. Confira a caixa de entrada e a pasta de spam.';

  @override
  String remotePlatformCodeSentTo(String email) {
    return 'Digite o código de 6 dígitos enviado para $email e crie uma senha. O código expira em 30 minutos.';
  }

  @override
  String get remotePlatformCode => 'Código de verificação';

  @override
  String get remotePlatformNewPassword => 'Senha (pelo menos 12 caracteres)';

  @override
  String get remotePlatformConfirmPassword => 'Confirmar senha';

  @override
  String get remotePlatformCompleteRegistration => 'Criar conta';

  @override
  String get remotePlatformResendCode => 'Reenviar código';

  @override
  String remotePlatformResendCodeIn(int seconds) {
    return 'Reenviar em $seconds s';
  }

  @override
  String get remotePlatformChangeEmail => 'Alterar e-mail';

  @override
  String get remotePlatformInvalidCode =>
      'O código de verificação está incorreto.';

  @override
  String get remotePlatformCodeExpired =>
      'O código expirou ou houve muitas tentativas incorretas. Solicite um novo código.';

  @override
  String get remotePlatformPasswordTooShort =>
      'A senha deve ter pelo menos 12 caracteres.';

  @override
  String get remotePlatformPasswordMismatch => 'As senhas não coincidem.';

  @override
  String get remotePlatformRegistered =>
      'Conta criada. Entre com a nova senha.';

  @override
  String get remotePlatformInvalidEmail =>
      'Digite um endereço de e-mail válido.';

  @override
  String get remotePlatformRegistrationFailed =>
      'Não foi possível concluir o cadastro. Tente novamente.';

  @override
  String get remoteTabCloud => 'Nuvem';

  @override
  String get remoteTabLocal => 'Importações locais';

  @override
  String get remoteModeActive => 'Em uso';

  @override
  String get remoteModeInactive => 'Não em uso';

  @override
  String get remoteCloudInactiveHint =>
      'O acesso remoto está usando a importação local. Permitir que as configurações da nuvem alternem.';

  @override
  String get remoteLocalInactiveHint =>
      'O acesso remoto está a utilizar as configurações da nuvem. Permitir que a importação local se mude.';

  @override
  String get remoteLocalEmptyHint =>
      'Importar configurações do Relay para usá-las para acesso remoto imediatamente.';

  @override
  String get remoteEnableCloud => 'Configuração da nuvem';

  @override
  String get remoteEnableLocal => 'Permite a importação local';

  @override
  String get remoteEnableCloudConfirmTitle =>
      'Mudar para a configuração da nuvem?';

  @override
  String get remoteEnableCloudConfirmMessage =>
      'As configurações locais permanecem neste dispositivo. Você pode voltar a mudar a qualquer momento.';

  @override
  String get remoteEnableLocalConfirmTitle => 'Mudar para a importação local?';

  @override
  String get remoteEnableLocalConfirmMessage =>
      'A sua conta na nuvem permanece conectada.Você pode mudar de volta a qualquer momento.';

  @override
  String get remoteImportReplaceCloudTitle => 'Importar e trocar para ele?';

  @override
  String get remoteImportReplaceCloudMessage =>
      'Mude o acesso remoto para as configurações importadas imediatamente. Volte para a guia Cloud.';

  @override
  String get remoteClearActiveMessage =>
      'Remove a importação local e suas credenciais deste dispositivo.';

  @override
  String get remoteSwitched => 'Mudança de .';

  @override
  String get remoteSwitch => 'Mudança';

  @override
  String get tmdbCloudHint =>
      'OpenPlayX procura TMDB para você sem uma chave API. Somente títulos, anos, IDs e idioma são enviados.';

  @override
  String get tmdbLocalHint =>
      'Conecte-se diretamente ao TMDB usando sua própria chave API.';

  @override
  String get voiceCloudHint =>
      'O áudio é enviado pelo OpenPlayX à OpenAI para transcrição. Não é necessária uma chave de API.';

  @override
  String get voiceConnectionOk =>
      'O serviço de transcrição aceitou o áudio de teste.';

  @override
  String get voiceConnectionTimeout =>
      'Verifique o endpoint e a rede e tente novamente.';

  @override
  String get voiceConnectionTestHint =>
      'Envia um segundo de silêncio.Não usa o microfone ou salva alterações.';

  @override
  String get llmModelSettings => 'Modelo de Chat (LLM)';

  @override
  String get whisperModelSettings => 'Modelo de sussurro';

  @override
  String get assistantAdvancedSettings => 'Configurações avançadas';

  @override
  String get settingsPlayer => 'Reprodutor';

  @override
  String get settingsSubtitles => 'Legendas';

  @override
  String get connectorSources => 'do conector';

  @override
  String get connectorSourceDiscovered =>
      'Descoberto automaticamente. Inscreva-se para selecionar uma pasta.';

  @override
  String get connectorSourceLogin => 'Inscreva-se e conecte-se';

  @override
  String get connectorSourceSetup => 'Serviço Connect';

  @override
  String get connectorSourceManaged =>
      'As configurações do serviço são gerenciadas pelo Connector. O login e as pastas permanecem neste dispositivo.';

  @override
  String get connectorSourceHide => 'Escondendo-se neste dispositivo';

  @override
  String get connectorSourceHideHelp =>
      'Isso oculta a fonte desta lista. O login e as pastas são mantidos, e o conteúdo doméstico existente permanece disponível. Desativar a conexão para parar de usá-lo.';

  @override
  String get connectorSourcesHidden => 'Fontes ocultas';

  @override
  String get connectorSourceRestore => 'Restauração';

  @override
  String get connectorSourceNoneHidden => 'Sem fontes ocultas';

  @override
  String get connectorSourceDisabled => 'Serviço de deficiência';

  @override
  String get connectorSourceRemoved => 'Serviço removido';

  @override
  String get connectorSourceSync => 'Fonte de Sincronização';

  @override
  String get connectorSourceSyncFailed =>
      'Não conseguiu sincronizar.A sua última lista de fontes bem-sucedida é mantida.';

  @override
  String get connectorSourceConnectionSettings => 'Configurações de conexão';

  @override
  String get connectorSourceLoginHelp =>
      'Use a conta do servidor de mídia. Deixe ambos os campos vazios para acesso de convidado quando suportado.';

  @override
  String get connectorSourceRemoteOnlyHelp =>
      'Este serviço utiliza atualmente acesso remoto. SMB LAN comutação requer um transporte local seguro suportado.';

  @override
  String get connectorSourcePending => 'Ainda não conectado';

  @override
  String get connectorSourceLan => 'LAN ligação';

  @override
  String get connectorSourceRemote => 'Conexão remota';

  @override
  String get connectorSourceLoginDiscover =>
      'Inscreva-se para descobrir fontes';

  @override
  String get connectorSourceDetails => 'Serviço Detalhes';

  @override
  String get connectorSourceAccount => 'Verificação da conta necessária';

  @override
  String get connectorSourceProtocolChanged =>
      'Modificou o tipo de serviço. Reiniciar a conexão.';

  @override
  String get connectorSourceNotReady =>
      'O Connector ainda não anunciou uma rota.';

  @override
  String get connectorSourceClearLocal => 'Configuração do dispositivo claro';

  @override
  String get connectorSourceClearLocalHelp =>
      'Limpe o login e as pastas deste dispositivo e oculte a fonte. O conector ainda compartilha o serviço.';

  @override
  String get asrPlatform => 'Reconhecimento integrado na nuvem';

  @override
  String get asrPlatformHint =>
      'Nenhuma configuração é necessária. O áudio é enviado para a nuvem.';

  @override
  String get asrLocal => 'Modelo no dispositivo';

  @override
  String get asrLocalHint =>
      'Primeiro, baixe um modelo. O áudio permanece neste dispositivo.';

  @override
  String get asrCustom => 'API personalizada';

  @override
  String get asrCustomHint =>
      'Conecte seu próprio serviço de reconhecimento de fala por uma API compatível com a OpenAI.';

  @override
  String get asrProtocol => 'Protocolo da API';

  @override
  String get asrGenerateWhole => 'Gerar legendas completas';

  @override
  String asrChunkProgress(String done, String total) {
    return '$done de $total segmentos concluídos. Tente novamente para continuar.';
  }

  @override
  String get asrBusyRetry =>
      'O serviço está ocupado. Tente novamente para continuar de onde parou.';

  @override
  String get asrPlatformUnavailable =>
      'O limite de reconhecimento online foi atingido. Tente mais tarde ou escolha outro serviço.';

  @override
  String get plPictureInPicture => 'Imagem em imagem';

  @override
  String get plExitPictureInPicture => 'Sair do modo imagem em imagem';

  @override
  String get plPictureInPictureFailed =>
      'Não foi possível iniciar o modo imagem em imagem. Tente novamente.';

  @override
  String get alignTitle => 'Subtítulo Alinhamento';

  @override
  String get alignAuto => 'Alinhamento de referência';

  @override
  String get alignManual => 'Manual de offset';

  @override
  String get alignHistory => 'História do Alinhamento';

  @override
  String get alignIntro =>
      'Escolha um SRT que já corresponda a este vídeo e use a mesma linguagem de diálogo.';

  @override
  String get alignSource => 'Subtítulo atual';

  @override
  String get alignReference => 'Escolha uma referência SRT';

  @override
  String get alignStart => 'Início do alinhamento';

  @override
  String get alignReading => 'Leitura de arquivos de subtítulos...';

  @override
  String get alignMatching => 'Conheça os diálogos e verifique o horário...';

  @override
  String get alignResult => 'Alignment pronto para pré-visualização';

  @override
  String get alignReview => 'O alinhamento precisa de um cheque';

  @override
  String get alignReviewHelp =>
      'Verifique a versão de referência e o idioma, ou ajuste o atraso manualmente.';

  @override
  String get alignApply => 'Use cópia alinhada';

  @override
  String get alignPreview => 'Prévia no reprodutor';

  @override
  String get alignOriginal => 'Voltar ao original';

  @override
  String get alignApplied => 'Subtítulo Alinhado Aplicado';

  @override
  String get alignPreviewing => 'Subtítulo Alinhado Subtítulo';

  @override
  String get alignRetained => 'Você pode voltar aos subtítulos originais.';

  @override
  String get alignCoverage => 'Diálogo emparelhado';

  @override
  String get alignError => 'Anchor de Armazenamento P95';

  @override
  String get alignScale => 'Timeline Escala';

  @override
  String get alignOffset => 'Deslocamento na linha do tempo';

  @override
  String get alignInvalid => 'Invalididade após o alinhamento';

  @override
  String get alignEvidence =>
      'As métricas medem a concordância com a referência, não uma probabilidade de correcção.';

  @override
  String get alignChooseFiles =>
      'Selecione primeiro um subtítulo local SRT e uma referência diferente SRT.';

  @override
  String get alignInsufficient =>
      'Poucas linhas diferentes correspondem. tente uma referência no mesmo idioma e versão.';

  @override
  String get alignReadFailed =>
      'Não consegue ler ou processar esses subtítulos. Use arquivos válidos UTF-8 SRT até 4 MB e 12.000 sinais.';

  @override
  String get alignApplyFailed =>
      'Não consigo alterar os subtítulos. Verifique a faixa selecionada e retry.';

  @override
  String get alignSourceChanged =>
      'O subtítulo selecionado mudou. Restaurá-lo ou execute o alinhamento novamente.';

  @override
  String get alignDelayHelp =>
      'Valores positivos mostram subtítulos mais tarde. Valores negativos mostram-no mais cedo. O arquivo permanece inalterado.';

  @override
  String get alignHistoryEmpty =>
      'Não foi aplicado nenhum alinhamento nesta sessão de reprodução.';

  @override
  String get alignHistorySession =>
      'O histórico é para esta sessão de reprodução. As cópias geradas são retidas no armazenamento do aplicativo.';

  @override
  String get alignCollapse => 'Desmorone e continue a ver';

  @override
  String get alignPreviewAnchor => 'Salte para um check-in de tempo';

  @override
  String get alignReset => 'Retorno do atraso';

  @override
  String get alignReferenceSaved =>
      'Use o subtítulo de reconhecimento de fala salvo';

  @override
  String get alignTvNoReference =>
      'Ainda não há legenda de referência. Obtenha primeiro um SRT correspondente nas legendas online ou use o deslocamento manual.';

  @override
  String get alignNoSource =>
      'Selecione um subtítulo externo ou salvo SRT para alinhar.';

  @override
  String get webPlaybackTitle => 'Reprodução web';

  @override
  String get webPlaybackDescription =>
      'Assista à mídia compartilhada em um navegador conectado à mesma rede local.';

  @override
  String get webPlaybackEnabled => 'Ativar reprodução web';

  @override
  String get webPlaybackInterface => 'Interface de rede';

  @override
  String get webPlaybackNoNetwork =>
      'Nenhum endereço IPv4 local foi encontrado. Conecte-se à rede local e tente novamente.';

  @override
  String get webPlaybackAddress => 'Endereço para abrir no navegador';

  @override
  String get webPlaybackPreview => 'Abrir no navegador';

  @override
  String get webPlaybackPairing => 'Conectar dispositivo';

  @override
  String get webPlaybackCode => 'Código de pareamento';

  @override
  String get webPlaybackCodeHelp =>
      'Abra o endereço acima em outro dispositivo e digite este código. Ele é válido por 5 minutos.';

  @override
  String get webPlaybackRefreshCode => 'Novo código de pareamento';

  @override
  String get webPlaybackExpired =>
      'O código expirou. Gere um novo código de pareamento.';

  @override
  String get webPlaybackShare => 'Pastas compartilhadas';

  @override
  String get webPlaybackShareHelp =>
      'Somente as pastas selecionadas e ativadas são compartilhadas. Parar de compartilhar também interrompe a reprodução.';

  @override
  String get webPlaybackNoScopes =>
      'Adicione uma pasta à sua biblioteca e escaneie-a antes de compartilhá-la.';

  @override
  String get webPlaybackSessions => 'Em reprodução';

  @override
  String get webPlaybackNoSessions =>
      'Nenhum dispositivo está reproduzindo mídia agora.';

  @override
  String get webPlaybackEndSession => 'Encerrar reprodução remota';

  @override
  String get webPlaybackDirect => 'Reprodução direta · Qualidade original';

  @override
  String get webPlaybackKeepOpen =>
      'Mantenha o app aberto. Os formatos compatíveis variam conforme o navegador.';

  @override
  String get webPlaybackHttpNotice =>
      'Use uma rede local confiável. O tráfego HTTP não é criptografado. Ao parar o serviço, todos os dispositivos são desconectados.';

  @override
  String get webPlaybackFailed =>
      'Não foi possível atualizar a reprodução web. Verifique a rede e confirme se a porta 8090 está livre.';

  @override
  String get webPlaybackCopied => 'Endereço copiado';

  @override
  String get webPlaybackStopped => 'Serviço desativado';

  @override
  String get tvViewDetails => 'Ver detalhes';

  @override
  String get tvSeekHint =>
      'Esquerda / Direita para ver · Confirmar para procurar · Voltar para cancelar';

  @override
  String get tvPreciseHint => 'Para cima para ajustar';

  @override
  String get syncTitle => 'Espaço compartilhado';

  @override
  String get syncDescription =>
      'Compartilhe preferências, identificadores de mídia e histórico de reprodução. As credenciais e permissões deste dispositivo ficam nele.';

  @override
  String get syncEnable => 'Ativar sincronização do espaço';

  @override
  String get syncDisable => 'Pausar sincronização';

  @override
  String get syncNow => 'Sincronizar agora';

  @override
  String get syncEnabled => 'Sincronização do espaço ativada';

  @override
  String get syncDisabled => 'Sincronização do espaço pausada';

  @override
  String get syncCoverageTitle => 'O que é sincronizado';

  @override
  String get syncCoverageEntry => 'O que é sincronizado';

  @override
  String get syncCoverageEntryHint =>
      'Veja, por tipo de fonte, se conexões, senhas, catálogos de mídia e histórico de reprodução são sincronizados.';

  @override
  String get syncCoverageIntro =>
      'Ao iniciar a sincronização, o espaço gerencia as fontes de mídia conforme indicado abaixo. Os dispositivos que entrarem no espaço receberão essas fontes automaticamente.';

  @override
  String get syncCoverageSource => 'Fonte';

  @override
  String get syncCoverageConnection => 'Conexão';

  @override
  String get syncCoverageSecret => 'Senha';

  @override
  String get syncCoverageLibrary => 'Mídia e histórico';

  @override
  String get syncCoverageNetwork => 'SMB, WebDAV, FTP, SFTP, S3';

  @override
  String get syncCoverageMediaServers => 'Jellyfin, Emby e Plex';

  @override
  String get syncCoverageCloudDrives =>
      'O OneDrive, o Dropbox e o Google Drive';

  @override
  String get syncCoverageLocal => 'Pastas locais, DLNA';

  @override
  String get syncCoverageAuto => 'Ao entrar';

  @override
  String get syncCoverageEncrypted => 'Criptografado';

  @override
  String get syncCoverageSynced => 'Sincronizado';

  @override
  String get syncCoverageAccountFolder => 'Conta e pasta';

  @override
  String get syncCoverageSignInEach => 'Entrar em cada dispositivo';

  @override
  String get syncCoverageStaysLocal => 'Este dispositivo';

  @override
  String get syncCoverageNotSynced => 'Não';

  @override
  String get syncCoverageNoteSecrets =>
      'As senhas e os tokens dos servidores de mídia são sincronizados com a criptografia da chave do espaço. O servidor não tem acesso a eles. Cada dispositivo precisa entrar na mesma conta de armazenamento em nuvem separadamente.';

  @override
  String get syncCoverageNoteWebdav =>
      'O WebDAV inclui Jianguoyun e 123 Cloud Drive.';

  @override
  String get syncCoverageNoteHistory =>
      'O histórico de reprodução já salvo neste dispositivo não é importado automaticamente.';

  @override
  String get syncCoverageNoteJoin =>
      'Ao entrar em um espaço existente, as fontes deste dispositivo ficam fora do espaço e voltam a aparecer se você sair.';

  @override
  String get syncCoverageNoteDelete =>
      'Excluir uma conexão sincronizada em um dispositivo só a remove desse dispositivo.';

  @override
  String get syncCoverageAccept => 'Concordar e continuar';

  @override
  String syncCatalogProgress(int done, int total) {
    return 'Enviando catálogo de mídia: $done / $total';
  }

  @override
  String syncFailure(String code) {
    return 'Não foi possível concluir a sincronização ($code). Os dados em cache foram preservados.';
  }

  @override
  String get syncMemberPaused =>
      'O plano do espaço expirou ou mudou e a sincronização foi pausada para você. Entre em contato com um administrador do espaço.';

  @override
  String get syncSources => 'Fontes compartilhadas';

  @override
  String get syncResources => 'Recursos e histórico de reprodução';

  @override
  String get syncHistory => 'Histórico de reprodução';

  @override
  String get syncHistoryNotSynced =>
      'Esta mídia ainda não foi sincronizada. Veja a fonte e o status da sincronização nas configurações.';

  @override
  String get syncHistoryEmpty => 'Ainda não há histórico de reprodução.';

  @override
  String get syncRestore => 'Restaurar esse ponto';

  @override
  String get syncRestoreConfirm =>
      'Salvar a posição atual no histórico e iniciar uma nova sessão na posição escolhida?';

  @override
  String get syncConflict => 'Outro dispositivo alterou esses dados';

  @override
  String get syncConflictDescription =>
      'Sua alteração foi preservada. Confira os dados mais recentes antes de escolher qual versão manter.';

  @override
  String get syncKeepMine => 'Manter minha alteração';

  @override
  String get syncKeepCloud => 'Usar a versão da nuvem';

  @override
  String get syncCandidates => 'Posições de reprodução salvas offline';

  @override
  String get syncEmpty => 'Ainda não há registros compartilhados.';

  @override
  String get syncOnlyEpisode => 'Legendas: apenas este item';

  @override
  String get syncWholeSeries => 'Legendas: série inteira';

  @override
  String get syncReplace => 'Confirmar substituição do conteúdo';

  @override
  String get syncReplaceConfirm =>
      'Registrar um novo identificador para este conteúdo? O histórico de reprodução anterior continuará associado ao recurso original.';

  @override
  String get syncLegacyDatabase =>
      'Esta biblioteca antiga precisa passar por uma migração. Os dados foram preservados. Faça um backup antes da conversão.';

  @override
  String get syncPublicTemplate =>
      'Configuração da fonte compartilhada e regras de busca';

  @override
  String get syncScanRoots => 'Pastas de origem relativas (uma por linha)';

  @override
  String get syncScanExclusions =>
      'Caminhos relativos a excluir (um por linha)';

  @override
  String get syncMediaOverrides => 'Imagens e metadados compartilhados';

  @override
  String get syncHidden => 'Ocultar nesta conta';

  @override
  String get syncTitleOverride => 'Título exibido';

  @override
  String get syncOverviewOverride => 'Descrição';

  @override
  String get syncArtworkKey => 'Caminho do pôster no TMDB (opcional)';

  @override
  String get syncDiscardCandidate =>
      'Manter a posição da nuvem e preservar o histórico';

  @override
  String get syncStateWatched => 'Marcar como assistido';

  @override
  String get syncStateUnwatched => 'Marcar como não assistido';

  @override
  String get syncStateClear => 'Limpar progresso atual';

  @override
  String get syncDevice => 'Dispositivo';

  @override
  String get syncEvent => 'Evento';

  @override
  String get syncCurrent => 'Posição atual para continuar';

  @override
  String get syncRuleSaveFailed =>
      'Não foi possível salvar a regra compartilhada de legendas. Esta seleção continua salva neste dispositivo.';

  @override
  String get syncRevoke => 'Revogar acesso à sincronização';

  @override
  String get syncRevokeConfirm =>
      'Revogar o acesso à sincronização deste dispositivo? Os dados em cache ficam no dispositivo. O login da conta e o acesso ao Relay são independentes.';

  @override
  String get syncReactivate =>
      'Entrar novamente para restaurar este dispositivo';

  @override
  String get syncDevices => 'Dispositivos sincronizados';

  @override
  String get syncThisDevice => 'Este dispositivo';

  @override
  String get syncSpaceTitle => 'Espaço compartilhado';

  @override
  String get syncSpaceDescription =>
      'Compartilhe mídia e histórico de reprodução entre dispositivos.';

  @override
  String get syncSpaceCreating => 'Criando seu espaço…';

  @override
  String get syncSpacePreparingDevice =>
      'Preparando este dispositivo para sincronização e acesso remoto…';

  @override
  String get syncSpaceCreate => 'Criar espaço compartilhado';

  @override
  String get syncSpaceJoin => 'Entrar em um novo dispositivo';

  @override
  String get syncSpaceCreateHint =>
      'Não é preciso informar e-mail. Você pode definir uma senha para o espaço. Este dispositivo se torna administrador e suas fontes e histórico de reprodução passam para o novo espaço.';

  @override
  String get syncSpaceJoinHint =>
      'Em um dispositivo que já está no espaço, escaneie o código QR ou digite o código de pareamento para aprovar. As fontes e o histórico deste dispositivo ficam privados e voltam a aparecer se você sair.';

  @override
  String get syncSpaceRecover => 'Recuperar espaço';

  @override
  String get syncSpaceEmailRegisterAction => 'Criar conta';

  @override
  String get syncSpaceEmailLoginAction => 'Entrar';

  @override
  String get syncSpaceRecoverAction => 'Recuperar';

  @override
  String get syncSpaceJoinAction => 'Entrar no espaço';

  @override
  String get syncSpaceCreateAction => 'Criar';

  @override
  String get syncSpaceEmailRegisterHint =>
      'Crie uma conta com o código enviado por e-mail e depois entre.';

  @override
  String get syncSpaceEmailRegister => 'Criar conta com e-mail';

  @override
  String get syncSpaceEmailLoginHint =>
      'Para quem já tem uma conta cadastrada com e-mail.';

  @override
  String get syncSpaceEmailLogin => 'Entrar com e-mail';

  @override
  String get syncSpaceEmailFooter =>
      'Entre com e-mail. Você pode definir uma senha para o espaço e desbloquear as senhas de serviços salvas em novos dispositivos.';

  @override
  String get syncSpaceEmailSection => 'Conta de e-mail';

  @override
  String get syncSpaceRecoverHint =>
      'Se você vinculou um e-mail, entre com ele. Caso contrário, insira o ID e a senha do espaço. Encontre o ID nas configurações do espaço.';

  @override
  String get syncSpaceJoinByDevice => 'Entrar usando outro dispositivo';

  @override
  String get syncSpaceJoinExisting => 'Entrar em um espaço existente';

  @override
  String get syncSpaceRecommended => 'Sem e-mail';

  @override
  String get syncSpaceRecoveryKey => 'Chave de recuperação';

  @override
  String get syncSpaceRecoveryWarning =>
      'Guarde esta chave em um local seguro. Ela permite acessar o espaço compartilhado. Se todos os dispositivos e a chave forem perdidos, não será possível recuperar o espaço.';

  @override
  String get syncSpaceNoKey =>
      'Este dispositivo não tem uma chave de recuperação salva. Você pode gerar outra.';

  @override
  String get syncSpaceCopyKey => 'Copiar chave';

  @override
  String get syncSpaceSavedKey => 'Já salvei a chave';

  @override
  String get syncSpaceRotateKey => 'Substituir a chave de recuperação';

  @override
  String get syncSpaceRotateWarning =>
      'A chave de recuperação anterior deixará de funcionar. Os dispositivos pareados continuam conectados. Salve a nova chave.';

  @override
  String get syncSpaceWaiting =>
      'Peça a um administrador que abra Compartilhamento e sincronização → Adicionar dispositivo em um dispositivo do espaço e escaneie ou digite o código.';

  @override
  String get syncSpaceExpires =>
      'Válido por 5 minutos. Os dados só são compartilhados depois que um dispositivo do espaço aprova a solicitação.';

  @override
  String syncSpaceSafetyCode(String code) {
    return 'Código de segurança $code';
  }

  @override
  String get syncSpaceKeyWaiting =>
      'Em um dispositivo que já sincroniza senhas, abra Compartilhamento e sincronização → Gerenciar dispositivos → Adicionar dispositivo. Escaneie este código QR e aprove o acesso.';

  @override
  String get syncSpaceKeyMissing =>
      'As senhas ainda não foram sincronizadas com este dispositivo';

  @override
  String get syncSpaceKeyMissingDescription =>
      'Desbloqueie este dispositivo usando a senha do espaço.';

  @override
  String get syncSpaceGetKey => 'Obter de outro dispositivo';

  @override
  String get syncSpaceApprove => 'Adicionar dispositivo';

  @override
  String get syncSpaceVerify =>
      'Confira o nome do dispositivo e o código de pareamento. A aprovação dá ao dispositivo acesso à biblioteca compartilhada e aos serviços remotos de mídia.';

  @override
  String get syncSpaceReject => 'Recusar';

  @override
  String get syncSpaceCode => 'Código de pareamento';

  @override
  String get syncSpaceScan => 'Escanear o código QR do novo dispositivo';

  @override
  String get syncSpaceCameraFallback =>
      'Câmera indisponível ou acesso negado. Volte e digite o código de pareamento.';

  @override
  String get syncSpaceRequestFailed =>
      'Verifique a conexão e a chave ou o código. Se a solicitação de pareamento expirou ou foi recusada, gere outro código.';

  @override
  String get syncSpaceRetry => 'Gerar outro código';

  @override
  String get syncSpaceLeave => 'Desconecte este espaço';

  @override
  String get syncSpaceLeaveWarning =>
      'Para se juntar novamente, faça login com o seu e-mail vinculado ou use o espaço ID e a senha do espaço. Desconectar termina a sincronização e o acesso remoto neste dispositivo. Remove as fontes do espaço, o histórico de visualização e as configurações aqui e restaura o seu conteúdo local anterior.';

  @override
  String get syncSpaceLinkAccount => 'Link para uma conta de email';

  @override
  String get syncSpaceAccountLinked => 'Conta de e-mail vinculada';

  @override
  String get syncSpaceAccountDescription =>
      'Link um e-mail para acessar este espaço com ele.';

  @override
  String get syncSpaceAccountConflict =>
      'Esta conta ou espaço já está vinculado.Use o espaço existente; os dados de espaços diferentes não são combinados automaticamente.';

  @override
  String get remoteSpaceHint =>
      'O acesso remoto é concedido pelo seu espaço. Gerenciar dispositivos e acesso nas configurações do espaço.';

  @override
  String get remoteSpaceJoinHint =>
      'Junte-se a um espaço em Configurações para aceder automaticamente aos seus serviços de mídia remotos.';

  @override
  String get userFeedback => 'Feedback do usuário';

  @override
  String get userFeedbackPlaceholder =>
      'O que aconteceu?O que você esperava?Por favor, evite senhas ou outras informações sensíveis.';

  @override
  String get userFeedbackName => 'Nome (opcional )';

  @override
  String get userFeedbackEmail => 'E-mail (opcional e opcional)';

  @override
  String get userFeedbackSubmit => 'Envie um feedback';

  @override
  String get userFeedbackSuccess => 'Obrigado pelo seu feedback!';

  @override
  String get userFeedbackError =>
      'Não é possível enviar feedback, por favor tente novamente.';

  @override
  String get userFeedbackRequired => 'Por favor, insira uma descrição.';

  @override
  String get userFeedbackRequiredLabel => ' (Requerido pelo';

  @override
  String get userFeedbackUnavailable =>
      'O feedback não está disponível no momento. por favor tente novamente mais tarde.';

  @override
  String get userFeedbackMessage => 'Descrição';

  @override
  String get updateCheck => 'Verifique as atualizações';

  @override
  String get updateChecking => 'Verificação...';

  @override
  String updateAvailable(String version) {
    return 'Uma nova versão $version está disponível';
  }

  @override
  String get updateViewRelease => 'Veja atualizações';

  @override
  String get updateLater => 'Mais tarde';

  @override
  String get updateIgnore => 'Ignore esta versão';

  @override
  String get updateCurrent =>
      'Você está usando a versão mais recente disponível.';

  @override
  String get updateRequiredTitle => 'Atualização obrigatória';

  @override
  String get updateRequiredSync =>
      'Atualize o OpenPlayX para retomar a sincronização do espaço.';

  @override
  String get updateAppleTvInstructions =>
      'Na Apple TV, abra a App Store, procure OpenPlayX e selecione Atualizar.';

  @override
  String get updateCheckFailed =>
      'Não foi possível verificar as atualizações.Por favor, tente novamente.';

  @override
  String get updateOpenFailed => 'Não consegui abrir a página de atualização.';

  @override
  String get connectorBindTitle => 'Conecte um conector';

  @override
  String get connectorBindHint =>
      'Gerar um código de acoplamento na página Connector, em seguida, scan ou digite-o aqui.';

  @override
  String connectorBindConfirm(String name, String space, String code) {
    return 'Ligue “$name” a este Espaço?\n\nEspaço: $space\nCódigo do Painel: $code\n\nDispositivos neste Espaço poderão aceder aos serviços de mídia publicados por este Conector.';
  }

  @override
  String get connectorBindApprove => 'Revisão e vinculação';

  @override
  String get connectorBindScan => 'Conexão de Scan QR';

  @override
  String get connectorBindDone =>
      'O conector terminará de se conectar automaticamente.';

  @override
  String get connectorBindInvalid =>
      'Digite um código de acoplamento válido de 10 caracteres para Connector ou scan seu código QR.';

  @override
  String get connectorBindExpired =>
      'Este código de acoplamento expirou ou já foi usado. Crie um novo código no Conector.';

  @override
  String get connectorBindFailed =>
      'Não consegue vincular este conector. Verifique sua conexão e certifique-se de que este dispositivo é um administrador de espaço.';

  @override
  String get connectorBindAdminRequired =>
      'Escanear o código do Conector em um dispositivo de administrador de espaço.';

  @override
  String get connectorKeyTitle => 'Autorizar a sincronização de senha';

  @override
  String connectorKeyConfirm(String name) {
    return 'Deixe “$name” sincronizar senhas de mídia?\n\nO aplicativo criptografa a chave Espaço apenas para este Conector. Ele usa a chave para compartilhar suas senhas de serviço de forma segura para que seus dispositivos possam entrar.';
  }

  @override
  String get connectorKeyApprove => 'Autorização';

  @override
  String get connectorKeyNeedsScan =>
      'Escaneie o código QR no conector. Um código de acoplamento digitado não pode compartilhar a chave de criptografia.';

  @override
  String get connectorKeyMissing =>
      'Desbloqueie o Espaço neste dispositivo e tente novamente.';

  @override
  String get syncCurrentAccountRole => 'Rolo da conta atual';

  @override
  String get syncDeviceRoleAdmin => 'Administrador';

  @override
  String get syncDeviceRoleMember => 'Membro da Família';

  @override
  String get syncDeviceRoleUnknown =>
      'Não confirmado — sincronizar para verificar';

  @override
  String get syncDeviceRolesHint =>
      'Um espaço pode ter vários administradores.Os administradores aprovam dispositivos e ligações de conector; os membros podem sincronizar e reproduzir mídia compartilhada.';

  @override
  String get syncSpaceOverview => 'Detalhes do Espaço';

  @override
  String get syncSpaceOverviewHint =>
      'Tudo associado a este espaço: conta, dispositivos, conectores, serviços e recursos compartilhados.';

  @override
  String get syncSpaceId => 'Espaço ID';

  @override
  String get syncSpaceLinkedEmail => 'e-mail ligado';

  @override
  String get syncSpaceNoEmail => 'Não ligado';

  @override
  String get syncSpaceE2eeKey => 'Chave do fim';

  @override
  String get syncSpaceKeyReady => 'Estabelecido';

  @override
  String get syncSpaceKeyBackedUp =>
      'Estabelecido · recuperável com a chave de recuperação';

  @override
  String get syncSpaceKeyNone => 'Não foi criado';

  @override
  String get syncSpaceRecoveryVersion => 'Recuperação da versão chave';

  @override
  String get syncSpaceRoles => 'Papéis';

  @override
  String syncSpaceRoleCounts(int admins, int members) {
    return 'Admins $admins · Membros $members';
  }

  @override
  String get syncSpaceResourceSummary => 'Recursos';

  @override
  String syncSpaceResourceCounts(int sources, int resources) {
    return 'Fontes compartilhadas $sources · Recursos $resources';
  }

  @override
  String get syncSpaceConnectors => 'Conexões Bound';

  @override
  String get syncSpaceNoConnectors =>
      'Nenhum conector está ligado a este espaço.';

  @override
  String get syncSpaceServices => 'Serviços de mídia';

  @override
  String get syncSpaceNoServices => 'Ainda não há serviços de mídia.';

  @override
  String get syncSpaceStatusEnabled => 'Permitido';

  @override
  String get syncSpaceStatusDisabled => 'deficiência';

  @override
  String get syncSpaceDeviceRevoked => 'Revogados';

  @override
  String syncSpaceServiceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serviços',
      one: '1 serviço',
    );
    return '$_temp0';
  }

  @override
  String get syncProgressUploads => 'Envios do progresso de reprodução';

  @override
  String get syncProgressQueued => 'Aguardando o upload';

  @override
  String get syncProgressQueuedHint =>
      'Carregar automaticamente quando conectado.';

  @override
  String get syncProgressUnmapped => 'Aguardando o registro da mídia';

  @override
  String get syncProgressUnmappedHint =>
      'O recurso é automaticamente selecionado quando o recurso é registrado.';

  @override
  String get syncProgressUploadsFooter =>
      'Apenas o progresso da reprodução.O progresso da upload do catálogo aparece na parte superior.';

  @override
  String get serverEnvironment => 'Ambiente de servidor';

  @override
  String get serverProduction => 'Servidor de Produção';

  @override
  String get serverTest => 'Servidor de teste (api-local)';

  @override
  String get serverEnvironmentDescription =>
      'Reiniciar o aplicativo após a troca de servidores.';

  @override
  String get serverSwitchTitle => 'Mudança de servidor no próximo lançamento?';

  @override
  String get serverSwitchDescription =>
      'Cada servidor tem dados locais e credenciais separados. A primeira visita ao servidor de teste começa vazia. A reposição restaura seus dados de produção. Os arquivos de mídia não são excluídos. Desligue completamente todas as janelas do aplicativo e reabre para aplicar a mudança.';

  @override
  String get serverRestartRequired => 'Reinicialização necessária';

  @override
  String get serverRestartDescription =>
      'A seleção é salva. Desligue completamente todas as janelas do aplicativo e reabre. Até então, este aplicativo continua a usar seu servidor e dados atuais.';

  @override
  String get syncWatchGroup => 'Veja o grupo';

  @override
  String get syncWatchGroupDefault => 'Grupo de vigilância padrão';

  @override
  String get syncWatchGroupIndependent =>
      'Assistir de forma independente (novo grupo)';

  @override
  String get syncWatchGroupName => 'Nome do grupo';

  @override
  String get syncWatchGroupHint =>
      'Dispositivos em um grupo compartilhar monitorar o progresso. Todos os grupos podem assistir mídia compartilhada.';

  @override
  String get syncWatchGroupChangeHint =>
      'Este dispositivo usará o progresso do novo grupo.O progresso anterior e qualquer coisa que jogue agora permanece com o grupo antigo.';

  @override
  String get syncScanImage => 'Escaneie o código QR a partir de fotos';

  @override
  String get syncScanImageFailed =>
      'Nenhum código válido QR foi encontrado. Selecione uma captura de tela de acoplamento atual.';

  @override
  String get spaceManagementTitle => 'Compartilhamento e sincronização';

  @override
  String get spaceHomeHint =>
      'Gerencie mídia compartilhada, grupos de visualização e dispositivos conectados.';

  @override
  String get spaceFamilyWatching => 'Família observando';

  @override
  String get spaceViewingGroups => 'Veja os grupos';

  @override
  String get spaceDevicesTitle => 'Gerenciamento de Dispositivos';

  @override
  String get spaceMediaConnections => 'Mídia e conexões';

  @override
  String get spaceSharedMedia => 'Conteúdo compartilhado';

  @override
  String get spaceConnections => 'Acesso remoto';

  @override
  String get spaceConnectionDetails => 'Conexão de Relay e Diagnóstico';

  @override
  String get spaceSettingsTitle => 'Espaços de configuração';

  @override
  String get spaceSyncPreferences => 'Sincronização Detalhes';

  @override
  String get spaceAccountRecovery => 'Gestão de Contabilidade';

  @override
  String get spaceThisViewingGroup => 'O grupo deste dispositivo';

  @override
  String get spaceSearchResources => 'Pesquisar recursos por nome';

  @override
  String get spaceShowMore => 'Mostrar mais';

  @override
  String get subtitleSize => 'Tamanho da legenda';

  @override
  String get subtitleDefaultLanguage => 'Idioma padrão das legendas';

  @override
  String get asrOpenAiCompatible => 'Compatível com OpenAI';

  @override
  String get errSelectSmbShare => 'Selecione um SMB compartilhar primeiro.';

  @override
  String get errConfigureSmbShare =>
      'Configurar um target SMB compartilhamento.';

  @override
  String get errTargetFolderIsFile => 'A pasta de destino é um arquivo.';

  @override
  String get errPartialDestinationChanged => 'O destino parcial mudou.';

  @override
  String get errInvalidDestinationName =>
      'Nome do arquivo de destino inválido.';

  @override
  String get errWriteFolderRelative =>
      'A pasta deve ser relativa à raiz da fonte.';

  @override
  String get errTransferTooLarge => 'O arquivo é maior do que o esperado.';

  @override
  String get errTransferIncomplete =>
      'A transferência de arquivos foi incompleta.';

  @override
  String get errDestinationNotDirectory => 'O destino não é um diretório.';

  @override
  String get errSourceNotWritable => 'A fonte alvo não é escrita.';

  @override
  String get errTransferCancelled => 'Transferência cancelada .';

  @override
  String get errTransferSameNameLimit => 'Muitos arquivos com o mesmo nome.';

  @override
  String get syncEventPause => 'pausa';

  @override
  String get syncEventComplete => 'Completado';

  @override
  String get syncEventExit => 'Reprodutor fechado';

  @override
  String get syncEventSeekBefore => 'Antes de procurar';

  @override
  String get syncEventProgress => 'Progresso salvo';

  @override
  String get syncEventStart => 'Reprodução iniciada';

  @override
  String get syncEventBackground => 'Aplicativo Background';

  @override
  String get syncEventMarkWatched => 'marcado como observado';

  @override
  String get syncEventMarkUnwatched => 'Marcado como invisível';

  @override
  String get syncEventClear => 'Progresso esclarecido';

  @override
  String get syncEventRestoreBefore => 'Antes de restabelecer o progresso';

  @override
  String get syncEventRestore => 'Progresso restaurado';

  @override
  String get billingPaymentIssue =>
      'Existe um problema com o seu pagamento de renovação. Atualize o seu método de pagamento onde você se inscreveu.';

  @override
  String get billingConfirmed => 'Sua assinatura foi atualizada.';

  @override
  String get billingMemberCount => 'Espaço Membros';

  @override
  String get billingRelayTraffic => 'Transporte de relé';

  @override
  String billingRelayUsage(String used, String total) {
    return '$used / $total GB';
  }

  @override
  String billingRenewsOn(String date) {
    return 'Renascimento $date';
  }

  @override
  String billingAccessEnds(String date) {
    return 'A renovação automática está desativada. O acesso termina com $date.';
  }

  @override
  String get billingContactAdmin =>
      'Entre em contato com seu administrador do espaço para alterar o plano.';

  @override
  String get billingRelayContactAdmin =>
      'Este Espaço saiu do tráfego de relés. Contacte um administrador do Espaço ou espere pelo próximo período de faturação.';

  @override
  String get billingMemberLimit =>
      'Este espaço atingiu o seu limite de membros. Selecione um membro existente para este dispositivo ou revise seus planos.';

  @override
  String get billingLocalPlayback =>
      'Os membros compartilham este plano. A reprodução local está sempre disponível.';

  @override
  String get billingFamilyPlans => 'Família';

  @override
  String get billingContinue => 'Continuação';

  @override
  String get billingConfirmPlan => 'Confirmando o Plano';

  @override
  String billingChannel(String channel) {
    return 'Canais de pagamento: $channel';
  }

  @override
  String get billingRenewalTerms =>
      'Fatura mensalmente e renova automaticamente. Verifique o total final e a data de renovação onde você paga.';

  @override
  String get billingChangeTerms =>
      'No check-out, verifique a taxa final, qualquer prorrogação e quando a mudança entra em vigor.';

  @override
  String get billingCancelTerms =>
      'Desative a renovação automática onde contratou a assinatura. Seu plano pago vale até o fim do ciclo atual. Depois, passam a valer os limites do plano gratuito.';

  @override
  String get billingManageTerms =>
      'Gerencie a renovação, atualize o seu método de pagamento ou veja as faturas onde você assinou.';

  @override
  String get billingTitle => 'Assinatura';

  @override
  String get billingLoginRequired =>
      'Inicie sessão e vincule a sua conta nas configurações do Espaço antes de fazer a compra.';

  @override
  String get billingUnavailable =>
      'As informações de assinatura não estão disponíveis. Por favor, tente novamente mais tarde.';

  @override
  String get billingNotConfigured =>
      'As assinaturas ainda não estão disponíveis.';

  @override
  String get billingRefresh => 'Atualizar uso';

  @override
  String get billingRestore => 'Restaurar compras';

  @override
  String get billingRestoreDone => 'Assinatura restaurada.';

  @override
  String get billingRestoreNothing => 'Nenhuma compra para restaurar.';

  @override
  String get billingManage => 'Gerenciar assinatura';

  @override
  String get billingBuy => 'Assinar';

  @override
  String get billingUsed => 'Usado';

  @override
  String get billingAvailable => 'Disponível';

  @override
  String get billingReserved => 'Reservado para sessões ativas';

  @override
  String get billingHeld => 'Aguardando confirmação do uso';

  @override
  String get billingExpiry => 'Fim do ciclo atual';

  @override
  String billingNextPlan(String plan, String date) {
    return 'Muda para $plan em $date';
  }

  @override
  String get billingScheduledPlan => 'Plano agendado';

  @override
  String get billingMonthly => 'por mês';

  @override
  String get billingProcessing => 'Aguardando a confirmação da compra…';

  @override
  String get billingOriginalChannel =>
      'Gerencie esta assinatura onde você a comprou.';

  @override
  String get billingStoreUnavailable =>
      'A loja ou os produtos de assinatura não estão disponíveis neste dispositivo.';

  @override
  String get billingPurchaseFailed =>
      'Não foi possível confirmar a compra. Tente novamente ou restaure as compras.';

  @override
  String get billingPlanFree => 'Gratuito';

  @override
  String get billingPlanFamily6 => 'Família Básico';

  @override
  String get billingPlanFamily12 => 'Família Plus';

  @override
  String get billingPlanRelay30 => 'Relay Leve';

  @override
  String get billingPlanRelay100 => 'Relay Padrão';

  @override
  String get billingPlanRelay500 => 'Relay Ampliado';

  @override
  String get billingRestoreBeforeChange =>
      'Restaure suas compras antes de alterar esta assinatura.';

  @override
  String get billingPurchaseInProgress =>
      'Uma compra já está em andamento, conclua-a ou tente novamente mais tarde.';

  @override
  String get billingQuotaExhausted =>
      'Este espaço atingiu o limite de tráfego do Relay. Faça um upgrade ou aguarde o próximo ciclo de cobrança.';

  @override
  String get billingIntro => 'Um pouco mais de espaço para todos em casa.';

  @override
  String get billingCurrentPlan => 'Plano atual';

  @override
  String get billingNoSubscription => 'Não requer assinatura';

  @override
  String get billingFreeDescription => 'Use o app mesmo sem assinatura.';

  @override
  String get billingChoosePlan => 'Escolha o seu plano';

  @override
  String get billingPricePending => 'Preço indisponível';

  @override
  String billingMonthlyTraffic(String amount) {
    return '$amount GB por mês';
  }

  @override
  String billingMembers(int count) {
    return '$count membros da família';
  }

  @override
  String billingSpeed(String amount) {
    return 'Até $amount MB/s';
  }

  @override
  String get usageTitle => 'Uso';

  @override
  String usageAmount(String amount) {
    return '$amount GB';
  }

  @override
  String usageTotal(String amount) {
    return 'de $amount GB neste ciclo';
  }

  @override
  String usageUsed(String amount) {
    return '$amount GB usados';
  }

  @override
  String get usageExhausted => 'Limite atingido';

  @override
  String usageProgress(String used, String total) {
    return '$used GB usados de $total GB.';
  }

  @override
  String usageRenews(String date) {
    return 'A franquia será renovada em $date';
  }

  @override
  String usageEnds(String date) {
    return 'O ciclo atual termina em $date';
  }

  @override
  String get usageViewPlans => 'Planos';

  @override
  String get usageScope =>
      'Só as transferências pelo Relay oficial consomem essa franquia. Conexões locais e o seu próprio Relay têm uso separado.';

  @override
  String get usageNotEnabled =>
      'O acompanhamento de uso ainda não está disponível. Seu plano aparecerá aqui quando o recurso for ativado.';

  @override
  String get plAudioCdRequired =>
      'Arquivos CDA apontam para faixas de um CD de áudio. Abra a faixa em uma unidade óptica do Windows com o disco original inserido.';

  @override
  String get plProtectedAudioUnsupported =>
      'Este áudio está criptografado. O reprodutor não aceita arquivos Audible/AAX protegidos. Selecione um arquivo autorizado sem criptografia.';

  @override
  String get tvSettingsDescription =>
      'Ajuste a reprodução, subtitulos, aparência e compartilhamento.\nAbra uma configuração para mais opções.';

  @override
  String get videoCacheTitle => 'Cache de vídeo';

  @override
  String get videoCacheDescription =>
      'Armazena neste dispositivo índices, trechos assistidos recentemente e trechos pré-carregados. O cache é mantido ao reiniciar o app.';

  @override
  String get videoCacheSize => 'Limite do cache';

  @override
  String get videoCacheLimitDescription =>
      'Quando o cache fica cheio, os dados usados há mais tempo são removidos automaticamente.';

  @override
  String get videoCacheUsed => 'Dados em cache';

  @override
  String get videoCacheClear => 'Limpar cache de vídeo';

  @override
  String get videoCacheClearTitle => 'Limpar o cache de vídeo?';

  @override
  String get videoCacheClearDescription =>
      'Remove índices e trechos de vídeo em cache. Os vídeos originais e o histórico de reprodução são preservados. A reprodução atual pode pausar brevemente para carregar mais dados.';

  @override
  String get videoCacheCleared => 'Cache de vídeo limpo.';

  @override
  String get videoCacheClearFailed =>
      'Não foi possível limpar o cache de vídeo. Tente novamente.';

  @override
  String get videoCacheDisabled => 'Desativado';

  @override
  String get videoCacheUnavailable => 'Indisponível';

  @override
  String get plInfoDynamicRange => 'Faixa dinâmica da fonte';

  @override
  String get plInfoVideoOutput => 'Saída de vídeo';

  @override
  String get plInfoRenderer => 'Renderizador de vídeo';

  @override
  String aiToolCallsSummary(int count) {
    return 'Título do livro: $count';
  }

  @override
  String get aiReasoningDetails => 'raciocínio';

  @override
  String get deviceEnrollmentTitle => 'Instale este dispositivo';

  @override
  String deviceEnrollmentCount(int used, int limit) {
    return 'Dispositivos: $used/$limit';
  }

  @override
  String get deviceEnrollmentFull =>
      'Seu limite de dispositivo foi atingido. Selecione um dispositivo para sair e substituir por esse.';

  @override
  String get deviceEnrollmentAvailable =>
      'Você pode continuar neste dispositivo, ou selecionar um dispositivo antigo para substituir.';

  @override
  String get deviceEnrollmentReplace =>
      'Substitua o dispositivo selecionado e continue';

  @override
  String get deviceEnrollmentContinue => 'Continuar neste dispositivo';

  @override
  String get deviceEnrollmentConfirm =>
      'O dispositivo selecionado será desligado e perderá o acesso.O histórico do relógio permanece, e este dispositivo usará o seu grupo de relógio.';

  @override
  String get deviceEnrollmentAuthRequired =>
      'Entre novamente com uma conta de administrador de espaço para gerenciar dispositivos.';

  @override
  String get deviceEnrollmentRefresh => 'Dispositivos de refresco';

  @override
  String get spaceAutomaticSync => 'A sincronização automática está em';

  @override
  String get spaceAutomaticSyncHint =>
      'Mudanças sincronizadas automaticamente no fundo.';

  @override
  String get spaceSyncWaiting => 'Aguardando a sincronização';

  @override
  String get spaceSyncWorking => 'Sincronizando';

  @override
  String get pairingDeviceHeading => 'Adicione um dispositivo de visualização';

  @override
  String get pairingDevicePrepare =>
      'No novo dispositivo, selecione Junte-se a um espaço existente e deixe o código QR na tela.';

  @override
  String get pairingDeviceReview =>
      'Verifique o nome do dispositivo e selecione o grupo de visualização. Ele só se junta depois de você confirmar.';

  @override
  String get pairingConnectorHeading => 'Conecte seus serviços de mídia';

  @override
  String get pairingConnectorPrepare =>
      'No gerenciador Connector, abra Configurações → Espaço de ligação → Criar código de acoplamento.';

  @override
  String get pairingConnectorReview =>
      'Verifique o nome do Connector antes de confirmar.Os seus serviços de mídia publicados estarão disponíveis para este Espaço.';

  @override
  String get pairingPrepare => 'Prepare-se para o outro dispositivo';

  @override
  String get pairingConfirm => 'Revisão antes da confirmação';

  @override
  String get pairingManual => 'Introduza um código de parceria em vez';

  @override
  String get pairingCodeHint =>
      'Use o código mostrado no outro dispositivo, ou colar seu link de acoplamento.A validade segue o dispositivo gerador; se expirar, gerar um novo código lá.';

  @override
  String get pairingReview => 'Próximo: Detalhes da revisão';

  @override
  String get pairingScanHint =>
      'Escaneie o código QR mostrado no outro dispositivo.Você irá rever os detalhes antes de adicionar qualquer coisa.';

  @override
  String get billingPrivacyPolicy => 'Política de Privacidade';

  @override
  String get billingTermsOfUse => 'Termos de Utilização';

  @override
  String get accountDeleteTitle => 'Descarregar conta';

  @override
  String get accountDeleteDescription =>
      'Exclua permanentemente a sua conta e saia de todos os dispositivos.';

  @override
  String get accountDeleteConfirmBody =>
      'A sua conta OpenPlayX será excluída permanentemente e desativada em todos os dispositivos. Cancelar qualquer assinatura ativa separadamente na App Store, Google Play ou no site onde você se inscreveu.';

  @override
  String get accountDeleteConfirmAction => 'Eliminar permanentemente';

  @override
  String get spacePasswordTitle => 'Espaço Password';

  @override
  String get spacePasswordSetup => 'Configurar uma senha espacial';

  @override
  String get spacePasswordUnlock => 'Desbloqueio do espaço';

  @override
  String get spacePasswordChange => 'Alterar a senha do espaço';

  @override
  String get spacePasswordHint =>
      'Opcional. Use pelo menos 12 caracteres para desbloquear credenciais de serviço salvas em novos dispositivos. Sua senha de espaço não é enviada para o servidor.';

  @override
  String get spacePasswordUnlockHint =>
      'Digite sua senha espacial uma vez para desbloquear senhas de serviço salvas neste dispositivo.';

  @override
  String get spacePasswordConfirm => 'Confirmando a senha espacial';

  @override
  String get spacePasswordPrevious => 'Password Espaço atual';

  @override
  String get spacePasswordInvalid =>
      'A senha está incorrecta ou a cópia de segurança criptografada mudou.';

  @override
  String get spacePasswordLength =>
      'Use pelo menos 12 caracteres e não mais do que 1.024 bytes (UTF-8).';

  @override
  String get spacePasswordMismatch => 'As senhas não correspondem.';

  @override
  String get spacePasswordForgot => 'Esqueceu a senha do espaço';

  @override
  String get spacePasswordReset => 'Resetando a senha do espaço';

  @override
  String get spacePasswordResetWarning =>
      'A reinicialização substitui a chave de criptografia.As credenciais de serviço criptografadas salvas precisarão ser inseridas novamente; o histórico de biblioteca e visualização permanecerá.';

  @override
  String get spacePasswordLegacyMissing =>
      'Este dispositivo não possui a chave de criptografia existente. Obtenha acesso a partir de um dispositivo existente, ou redefinir com a sua conta de e-mail vinculada e insira as credenciais do serviço novamente.';

  @override
  String get spacePasswordFailed =>
      'Verifique sua conexão e tente novamente.Se outro dispositivo alterar a senha, reabre esta página.';

  @override
  String get spacePasswordRemember =>
      'Mantenha esta senha.Não há nenhuma chave de recuperação separada.Se nenhum dispositivo pode desbloquear o espaço, uma conta de e-mail vinculada pode redefiní-lo, mas as credenciais de serviço salvas devem ser inseridas novamente.';

  @override
  String get spacePasswordSpaceId => 'Espaço ID';

  @override
  String get spacePasswordRecoverHint =>
      'Se você vinculou um e-mail, entre com ele. Caso contrário, insira o ID e a senha do espaço. Encontre o ID nas configurações do espaço.';

  @override
  String get spacePasswordLegacyRecovery => 'Recuperação de chave Legacy';

  @override
  String get spacePasswordSkip => 'Não agora';

  @override
  String get spacePasswordSkipHint =>
      'Novos dispositivos precisam de uma senha ou token para cada serviço.';

  @override
  String get extLocalToken => 'Avaliações sobre este dispositivo';

  @override
  String get extLocalTokenHint =>
      'Este token permanece neste dispositivo. Você pode usar o serviço sem a sua senha espacial.';

  @override
  String get spacePasswordAnonymousSkipHint =>
      'Sem um e-mail vinculado ou senha de espaço, perder todos os dispositivos conectados significa que esse espaço não pode ser recuperado.';

  @override
  String get flowNext => 'Continuação';

  @override
  String get flowDetails => 'Aprenda mais';

  @override
  String get flowEmailTitle => 'Qual é o seu e-mail?';

  @override
  String get flowEmailHint => 'Nós enviaremos um código de verificação.';

  @override
  String get flowCodeTitle => 'Verifique seu email';

  @override
  String get flowAccountTitle => 'Escolha uma senha de login';

  @override
  String get flowAccountHint =>
      'Mínimo de 12 caracteres, para entrar na sua conta.';

  @override
  String get flowSyncTitle => 'Sincronizar suas senhas de serviço?';

  @override
  String get flowSyncHint =>
      'Usado para recuperar esse espaço e desbloquear credenciais de serviço salvas em novos dispositivos - separado de sua senha de login de email.';

  @override
  String get flowEnableSync => 'Ativar a sincronização de senha';

  @override
  String get flowNewTitle => 'Escolha uma senha espacial';

  @override
  String get flowNewHint =>
      'Pelo menos 12 caracteres. Usado para recuperação de espaço em novos dispositivos, separado de sua senha de login de e-mail.';

  @override
  String get flowConfirmTitle => 'Entra mais uma vez';

  @override
  String get flowConfirmHint => 'Digite sua nova senha de espaço novamente.';

  @override
  String get flowUnlockTitle => 'Desbloquear senhas de serviço salvas';

  @override
  String get flowUnlockHint =>
      'Você só precisa desbloquear uma vez neste dispositivo.';

  @override
  String get flowCurrentTitle => 'Introduza sua senha de espaço atual';

  @override
  String get flowCurrentHint => 'Verifique e escolha uma nova senha.';

  @override
  String get flowResetTitle => 'Iniciar novamente a sincronização de senha?';

  @override
  String get flowResetHint =>
      'Você precisará inserir as senhas do serviço novamente. sua biblioteca e ver o histórico permanecer.';

  @override
  String get flowResetContinue => 'Continue a verificar a conta';

  @override
  String get flowResetVerify => 'Verifique sua conta de e-mail';

  @override
  String get flowResetVerifyHint => 'Insira sua senha de login.';

  @override
  String get flowSpaceIdTitle => 'Entre em seu espaço ID';

  @override
  String get flowSpaceIdHint =>
      'Encontre-o em Configurações de Espaço no seu dispositivo original.';

  @override
  String get flowPasswordSaved => 'Sincronização de senha ativada';

  @override
  String get flowPasswordChanged => 'A senha do espaço mudou';

  @override
  String get flowPasswordReset => 'Espaço Password Reset';

  @override
  String get flowPasswordUnlocked => 'Este dispositivo está desbloqueado';

  @override
  String get flowAnonymousWarning =>
      'Se você pular a senha, mantenha um dispositivo conectado. Sem e-mail ou senha, perder todos os dispositivos significa que você não pode recuperar esse espaço.';

  @override
  String get flowNotNow => 'Não agora';

  @override
  String flowStep(int current, int total) {
    return 'Passo $current de $total';
  }

  @override
  String get flowSyncOff => 'Desligar a senha sincronizada';

  @override
  String get flowSyncOn => 'Senha de sincronização';

  @override
  String get flowDeviceLocked => 'Desbloqueio neste dispositivo';

  @override
  String get spaceHomeIdentity => 'Meu Espaço';

  @override
  String get spaceHomeDaily => 'Use em seus dispositivos';

  @override
  String get spaceHomeManage => 'Gerencie seu espaço';

  @override
  String get spaceHomeDevicesHint => 'Ver dispositivos neste espaço';

  @override
  String get spaceHomeMediaHint =>
      'Escolha fontes de mídia para compartilhar e navegar por mídia compartilhada';

  @override
  String get spaceHomeRemoteHint =>
      'Gerencie os conectores domésticos, serviços compartilhados e uso de relés';

  @override
  String get spaceHomeAccountHint => 'Gerenciar e-mail e login';

  @override
  String get spaceRemotePurpose =>
      'Atingir serviços de casa enquanto está longe';

  @override
  String get spaceRemoteHint =>
      'Conecte o Connector de casa e use os serviços que ele publica.';

  @override
  String get spaceConnectorMeaning =>
      'Connector conecta-se aos seus serviços domésticos';

  @override
  String get spaceConnectorMeaningHint =>
      'Conecta serviços domésticos como o seu NAS a este espaço.';

  @override
  String get spaceRelayMeaning => 'Relay fornece o caminho remoto';

  @override
  String get spaceRelayMeaningHint =>
      'Avança as conexões entre o aplicativo e o Conector; o nó é selecionado automaticamente.';

  @override
  String get spaceRemoteEmpty => 'Nenhum dispositivo doméstico conectado ainda';

  @override
  String get spaceRemoteEmptyHint =>
      'Siga os passos abaixo para instalar e vincular o Connector no seu computador doméstico ou NAS.';

  @override
  String get spaceDiagramPhone => 'Seu telefone';

  @override
  String get spaceDiagramForward => 'Transmissão remota';

  @override
  String get spaceDiagramHome => 'em casa';

  @override
  String get spaceDiagramConnect => 'Serviços Conectados';

  @override
  String get spaceDiagramServices => 'Home Serviços';

  @override
  String get spaceDiagramAutomatic =>
      'O nodo de relé é selecionado automaticamente';

  @override
  String get spaceDiagramAccessible =>
      'Acesso remoto: o aplicativo do seu telefone se conecta através do Relay ao seu conector home para acessar arquivos ou utilizar serviços de download.';

  @override
  String get spaceDiagramExamples => 'Arquivos / Mídia / Downloads';

  @override
  String get spaceConnectorDownload => 'Baixar e instalar o Connector';

  @override
  String get spaceConnectorDownloadStep => 'Baixar e instalar o Connector';

  @override
  String get spaceConnectorBindStep => '2 – Fique ligado a esse espaço';

  @override
  String get spaceConnectorDownloadFailed =>
      'Não consegui abrir a página de download.Por favor, tente novamente.';

  @override
  String get spaceConnectorAdd => 'Adicione o conector';

  @override
  String get spaceAddDeviceHint =>
      'Escaneie o código QR mostrado no novo dispositivo.';

  @override
  String get spaceReviewDevice => 'Revisão do dispositivo';

  @override
  String get spaceDeviceGroupQuestion =>
      'Que grupo deve usar este dispositivo?';

  @override
  String get spaceDeviceNewGroup => 'Criar um grupo de vigilância';

  @override
  String get spaceDeviceConfirm => 'Confirmando e adicionando dispositivo';

  @override
  String get spaceDeviceApproved =>
      'O dispositivo foi aprovado. Ele se junta automaticamente.';

  @override
  String get syncSpaceJoining =>
      'Aprovação recebida. Configurando este dispositivo...';

  @override
  String get spacePairingUnavailable =>
      'Este pedido não está mais disponível. Peça ao novo dispositivo um código novo.';

  @override
  String get spacePairingKeyMismatch =>
      'O código QR e a solicitação não correspondem.';

  @override
  String get spaceRemoteStatusUnavailable =>
      'Não é possível carregar o status do conector';

  @override
  String get spaceRemoteNoPublishedServices => 'Sem serviços ativos';

  @override
  String get spaceRemoteServicesPublished => 'Home Serviços Publicado';

  @override
  String get spaceRemotePublishedHint =>
      'Teste um serviço publicado de outra rede para verificar o acesso remoto.';

  @override
  String get spaceRemoteSetupTitle => 'Instale um conector';

  @override
  String get spaceRemoteInstallStepHint =>
      'Instale e inicie o Connector em um dispositivo que permanece ligado em casa.';

  @override
  String get spaceRemoteBindStepHint =>
      'Escaneie o código QR ou digite o código de acoplamento mostrado pelo Connector.';

  @override
  String get spaceRemotePublishStep => '3 – Publicar um serviço';

  @override
  String get spaceRemotePublishStepHint =>
      'No gerenciador de conectores, adicione e habilite os serviços que você deseja compartilhar.';

  @override
  String get spaceRemoteHowItWorks => 'Como funciona o acesso remoto';

  @override
  String get spaceRemoteMediaAccess => 'Acesso Mídia';

  @override
  String get spaceRemoteMediaAccessHint =>
      'Reproduza da sua biblioteca como de costume. OpenPlayX usa uma conexão direta quando disponível e relé para fontes publicadas quando necessário.';

  @override
  String get spaceRemoteServiceAccess => 'API / MCP acesso';

  @override
  String get spaceRemoteServiceAccessHint =>
      'Abra um serviço publicado MCP em Configurações → Plugins → extensões MCP para verificar sua conexão.';

  @override
  String get spaceRemoteOtherServices => 'Outros serviços publicados';

  @override
  String get spaceRemoteConnectorStatus => 'Conectador Status';

  @override
  String get spaceRemoteNoRelayReport => 'Ainda não há relato de conexão.';

  @override
  String spaceRemoteLastRelayReport(String time) {
    return 'Último relato de relé $time';
  }

  @override
  String get diagTitle => 'Diagnóstico';

  @override
  String get diagHealth => 'Sistema de Saúde';

  @override
  String get diagChecking => 'Verificação...';

  @override
  String diagIssues(int count) {
    return 'Artigos que precisam de atenção: $count';
  }

  @override
  String get diagNoIssues => 'Não há problemas nos controles verificados';

  @override
  String get diagNoVerifiedIssues => 'Aguardando os resultados verificados';

  @override
  String diagLastChecked(String time) {
    return 'Avaliação $time';
  }

  @override
  String diagLastSync(String time) {
    return 'Última tentativa de sincronização: $time';
  }

  @override
  String get diagPlaybackIssue => 'Reprodução e acesso';

  @override
  String get diagSources => 'Fontes Mídia';

  @override
  String get diagSync => 'Espaço Sincronizado';

  @override
  String get diagPlayerStorage => 'Reprodutor e armazenamento';

  @override
  String get diagExternal => 'AI e serviços externos';

  @override
  String get diagHealthy => 'normalidade';

  @override
  String get diagAttention => 'Precisa de atenção';

  @override
  String get diagUnavailable => 'Não Disponível';

  @override
  String get diagUnconfigured => 'Não Configurado';

  @override
  String get diagUnknown => 'Desconhecido';

  @override
  String get diagRecorded =>
      'Baseado no último status disponível para este dispositivo.';

  @override
  String get diagUnchecked => 'O último status não foi verificado.';

  @override
  String get diagTimeout =>
      'Tente novamente ou revise as configurações da conexão.';

  @override
  String get diagCheckFailed => 'O exame não conseguiu confirmar a causa.';

  @override
  String get diagAccessDenied =>
      'O acesso foi negado. Revise as permissões de origem ou inscreva-se novamente.';

  @override
  String get diagFileMissing => 'A mídia solicitada não foi encontrada.';

  @override
  String get diagNoRoute => 'A rota de conexão solicitada não está disponível.';

  @override
  String get diagSyncPending =>
      'Este dispositivo tem alterações esperando para sincronizar.';

  @override
  String get diagSyncFailed => 'A última sincronização relatou um problema.';

  @override
  String get diagSpaceKey =>
      'Desbloqueie o espaço neste dispositivo para sincronizar dados protegidos.';

  @override
  String get diagProfile => 'O perfil Relay não pôde ser carregado ou expirou.';

  @override
  String get diagRelayConfigured =>
      'Um caminho de relé é configurado. A acessibilidade ao vivo não foi verificada.';

  @override
  String get diagPaymentIssue =>
      'A assinatura relatou uma questão de pagamento.';

  @override
  String get diagLowDisk => 'O espaço de armazenamento disponível é baixo.';

  @override
  String get diagUnknownDisk =>
      'A reprodução é suportada.A capacidade de armazenamento não está disponível neste dispositivo.';

  @override
  String get diagUnsupportedPlayer =>
      'Este dispositivo não tem motor de reprodução suportado.';

  @override
  String get diagFolderReachable =>
      'Pode listar a pasta de origem usando o seu acesso atual.';

  @override
  String diagConfiguredCount(int count) {
    return 'Conjunto de Conjunto: $count';
  }

  @override
  String diagPending(int count) {
    return 'Mudanças pendentes: $count';
  }

  @override
  String diagDisk(String amount) {
    return 'Disponível neste dispositivo: $amount GB';
  }

  @override
  String diagQuota(String amount) {
    return 'Permissão de relé restante: $amount GB';
  }

  @override
  String get diagSourceHint =>
      'As verificações de pastas estão disponíveis para fontes diretas suportadas. Fontes remotas e na nuvem usam o seu status registrado mais recente.';

  @override
  String get diagCheckFolder => 'Verificação';

  @override
  String get diagRetrySync => 'Tentar sincronizar novamente';

  @override
  String get diagOpenSettings => 'Configurações Relacionadas Abertas';

  @override
  String get diagTechnical => 'Detalhes Técnicos';

  @override
  String get diagReport => 'Relatório e feedback';

  @override
  String get diagReportHint =>
      'Preview, copiar ou anexar um relatório de diagnóstico.';

  @override
  String get diagReportPreview => 'Relatório Preview';

  @override
  String get diagPrivacy =>
      'O relatório inclui resultados de verificação e timestamps, excluindo nomes de origem, caminhos, endereços, credenciais e conteúdo de mídia.';

  @override
  String get diagEnvironment => 'Inclui aplicativos e versões OS';

  @override
  String get diagSaveReport => 'Salvar JSON relatório';

  @override
  String get diagExportFailed =>
      'Não foi possível exportar o relatório.Tente novamente.';

  @override
  String get diagFeedbackPrivacy =>
      'OpenPlayX envia sua mensagem e qualquer relatório selecionado quando você seleciona Enviar.';

  @override
  String get diagReproSteps => 'Passos para reproduzir (opcional)';

  @override
  String get diagAttach => 'Apresentação do Relatório de Diagnóstico';

  @override
  String diagLastObserved(String time) {
    return 'Último relato de relé: $time';
  }

  @override
  String get diagConnectorReported =>
      'Um conector relatou um nó de relé. A acessibilidade ao vivo não foi verificada.';

  @override
  String get diagRecheckMedia => 'Verifique a mídia novamente';

  @override
  String get diagRetryPlayback => 'Voltar e tentar reproduzir novamente';

  @override
  String get diagMediaAccess => 'Arquivo de acesso';

  @override
  String get diagDirectPath => 'Caminho Direto';

  @override
  String get diagRelayPath => 'Caminho do Relay';

  @override
  String get diagDecoder => 'Decodificação';

  @override
  String get diagFileReachable =>
      'A fonte listou este item ou o dispositivo abriu o arquivo local.';

  @override
  String get diagDirectReachable =>
      'O ponto final direto respondeu com sua identidade acoplada.';

  @override
  String get diagDirectUnavailable =>
      'Não foi possível verificar o endpoint direto a partir deste dispositivo.';

  @override
  String get diagRelayEntryReachable =>
      'A entrada do relé passou o cheque TLS. o acesso à mídia ainda precisa de verificação.';

  @override
  String get diagRelayEntryUnavailable =>
      'A entrada do Relay não pôde ser acessada ou verificada.';

  @override
  String get diagConnectorRecent =>
      'O Connector recentemente relatou seu nó de relé.';

  @override
  String get diagConnectorStale =>
      'Um conector não relatou recentemente o seu nó de relé. Verifique o servidor se a reprodução for afetada.';

  @override
  String get diagSyncConflict =>
      'Uma alteração de configuração conflita com outra alteração.';

  @override
  String get diagCodecUnverified =>
      'A compatibilidade do codec só pode ser verificada abrindo os meios no player.';

  @override
  String get diagCompatibilityTried =>
      'O reprodutor já tentou usar um segundo motor de decodificação.';

  @override
  String get diagProtectedMedia =>
      'Este suporte requer um disco de áudio ou usa proteção contra cópias não suportada.';

  @override
  String get diagExternalVerified =>
      'O diretório de modelo ou a lista de ferramentas confirmou a capacidade configurada.';

  @override
  String get diagExternalIncompatible =>
      'O serviço respondeu, mas seu diretório de modelo ou lista de ferramentas não correspondeu à configuração.';

  @override
  String get diagNetworkUnavailable =>
      'A fonte não pode ser acessada através da conexão atual.';

  @override
  String get diagCodecs => 'Detecção de codecs';

  @override
  String get diagCodecIdentified =>
      'Os metadados do arquivo identificaram esses codecs. O motor de reprodução ainda precisa verificar a decodificação.';

  @override
  String get remotePlatformForgotPassword => 'Esqueceu a senha?';

  @override
  String get remotePlatformForgotPasswordHelp =>
      'Ainda não é possível redefinir a senha no app. Se você vinculou o Google ou a Apple, entre com esse serviço. Para entrar em um espaço existente, você também pode usar outro dispositivo, a senha do espaço ou a chave de recuperação.';

  @override
  String get remotePlatformEmailAlreadyRegistered =>
      'Este e-mail já está cadastrado. Você pode entrar diretamente.';

  @override
  String get remotePlatformSwitchToLogin => 'Ir para o login';

  @override
  String get syncFailureUnavailable =>
      'Não é possível acessar o serviço de sincronização no momento. Verifique sua rede e tente novamente.';

  @override
  String get syncFailureNetwork =>
      'A conexão de rede falhou durante a sincronização. Verifique sua rede e tente novamente.';

  @override
  String get syncFailureAuth =>
      'Sua sessão de sincronização expirou ou precisa de verificação. Por favor, entre ou reverifique este dispositivo.';

  @override
  String get syncContinueLocal => 'Continuar com mídia local / cache';

  @override
  String get spaceNotJoinedStatus => 'Não em um espaço';

  @override
  String get pairingApproveAdminRequired =>
      'Apenas um administrador do Espaço pode adicionar dispositivos. Aprova a partir de um dispositivo de administrador ou peça ajuda ao seu administrador do Espaço.';

  @override
  String get pairingScanUnsupportedTv =>
      'A digitalização QR não está disponível em dispositivos TV.';

  @override
  String get pairingScanUnsupportedPlatform =>
      'QR escaneamento não é suportado nesta plataforma. Insira o código de acoplamento manualmente abaixo.';

  @override
  String get pairingScanErrorPermission =>
      'Permitir o acesso da câmera nas configurações do sistema, selecionar uma imagem QR abaixo ou voltar para inserir o código de acoplamento manualmente.';

  @override
  String get pairingScanErrorUnsupported =>
      'Nenhuma câmera usável foi detectada neste dispositivo ou simulador. Selecione uma imagem QR abaixo, ou volte para inserir o código de acoplamento manualmente.';

  @override
  String get pairingScanBackToManual =>
      'Volte para inserir o código manualmente';

  @override
  String get syncCoverageSummaryAutoTitle => 'Sincronização automática';

  @override
  String get syncCoverageSummaryAutoBody =>
      'Compartilhamentos de rede e servidores de mídia (Jellyfin, Emby, Plex): configurações de conexão, credenciais criptografadas, catálogo de biblioteca e histórico de visualização do grupo de visualização.';

  @override
  String get syncCoverageSummaryReloginTitle =>
      'Inscreva-se novamente em cada dispositivo';

  @override
  String get syncCoverageSummaryReloginBody =>
      'As unidades de nuvem sincronizam a configuração da conta e da pasta, mas a autorização de login permanece por dispositivo.';

  @override
  String get syncCoverageSummaryLocalTitle => 'Fique neste dispositivo somente';

  @override
  String get syncCoverageSummaryLocalBody =>
      'As pastas e arquivos locais neste dispositivo nunca são carregados ou sincronizados.';

  @override
  String get syncCoverageDetailsTitle =>
      'Tabela de sincronização completa e detalhes';

  @override
  String get syncSpaceRolesPending => 'Confirmando a sincronização';

  @override
  String get spaceRemotePlainIntro =>
      'Acesse e transmitir a sua biblioteca de mídia em casa enquanto estiver longe de casa. Siga os passos de instalação abaixo para conectar o seu servidor em casa.';

  @override
  String get spaceRemoteStepDone => 'Concluído';

  @override
  String get spaceRemoteStepPending => 'Não feito';

  @override
  String get spaceRemoteBindDoneHint =>
      'Você pode ligar outro conector, se necessário.';

  @override
  String get removeSource => 'Remoção da fonte';

  @override
  String removeSourceTitle(String name) {
    return 'Remover a fonte \"$name\"?';
  }

  @override
  String get removeSourceWillClearTitle => 'Dados locais devem ser apagados';

  @override
  String get removeSourceWillKeepTitle => 'Fica intacta';

  @override
  String removeSourceClearConnectionItems(int fileSources) {
    return 'Configurações de conexão, detalhes de login e fontes de arquivos $fileSources (índice de biblioteca, progresso de reprodução e informações de mídia).';
  }

  @override
  String removeSourceActiveWorkNote(int playing, int running) {
    return '$playing reproduções ativas e $running solicitações podem ser concluídas.';
  }

  @override
  String removeSourceClearFileSourceItems(int count) {
    return 'Índice de biblioteca, registros de arquivos, progresso de reprodução e informações de mídia para $count itens vinculados.';
  }

  @override
  String get removeSourceKeepFilesDetail =>
      'Os arquivos originais no seu dispositivo, NAS, servidor de mídia ou armazenamento em nuvem não serão excluídos.';

  @override
  String get sourceCommonSection => 'Fontes comuns';

  @override
  String get scopeOverlapTitle => 'Folder range sobreposição';

  @override
  String scopeOverlapExact(String name, String path) {
    return 'Já adicionado como \"$name\" ($path).';
  }

  @override
  String scopeOverlapCoveredBy(String name, String path) {
    return 'Já coberto pela pasta principal \"$name\" ($path).';
  }

  @override
  String scopeOverlapCovers(String name, String path) {
    return 'Contém subpasta já adicionada \"$name\" ($path).';
  }

  @override
  String scopeOverlapMore(int count) {
    return '$count mais pastas sobrepostas';
  }

  @override
  String get scopeOverlapReuse => 'Reutilização existente';

  @override
  String get scopeOverlapAdjust => 'Ajuste de seleção';

  @override
  String get scopeOverlapContinue => 'Importação de qualquer maneira';

  @override
  String get scanProgressTitle => 'Escaneamento de Folha';

  @override
  String get scanProgressDoneTitle => 'Scan completo';

  @override
  String get scanProgressFailedTitle => 'Scan falhou';

  @override
  String get scanProgressScanningHint =>
      'Os vídeos aparecem como encontrados.Você pode começar a navegar agora ou continuar no fundo.';

  @override
  String get scanProgressDoneEmptyHint =>
      'Nenhum arquivo de vídeo suportado foi encontrado nesta pasta ainda.';

  @override
  String get scanProgressStartBrowsing => 'Início Browsing';

  @override
  String get scanProgressContinueInBackground => 'Continue em segundo plano';

  @override
  String get localChangeFolder => 'Mudança de Folha';

  @override
  String get localSelectedFolderLabel => 'Folha selecionada';

  @override
  String get localFolderPickCancelled =>
      'Seleção de pasta foi cancelada. Toque em cima para selecionar uma pasta.';

  @override
  String get localFolderPermissionDenied =>
      'A permissão para acessar esta pasta foi negada. Permitir o acesso ao armazenamento nas configurações do sistema e tente novamente.';

  @override
  String get localFolderNoVideos =>
      'Nenhum arquivo de vídeo suportado foi encontrado nesta pasta. Você pode selecionar outra pasta ou adicionar vídeos mais tarde.';

  @override
  String get cloudSignInHelpOneDrive =>
      'Para desconectar completamente o OneDrive, remova também este aplicativo nas permissões da sua conta da Microsoft.';

  @override
  String get cloudSignInHelpGoogleDrive =>
      'Acesso apenas para leitura ao Google Drive. Selecione a pasta raiz abaixo após o login. Para revogar totalmente o acesso, remova também este aplicativo nas permissões da sua Conta do Google.';

  @override
  String get cloudSignInHelpDropbox =>
      'Acesso apenas para leitura ao Dropbox. Selecione a pasta raiz abaixo após o login.Para revogar completamente o acesso, remova também este aplicativo nas configurações do Dropbox Connected Apps.';

  @override
  String get cloudDisconnectHelpOneDrive =>
      'Limpa as credenciais locais e pára as solicitações do OneDrive.Também remova este aplicativo nas permissões da sua conta da Microsoft para revogar a concessão da plataforma.';

  @override
  String get cloudDisconnectHelpGoogleDrive =>
      'Limpa as credenciais locais e impede as solicitações do Google Drive. Também remova este aplicativo nas permissões da sua Conta do Google para revogar a concessão da plataforma.';

  @override
  String get cloudDisconnectHelpDropbox =>
      'Limpa as credenciais locais e impede as solicitações do Dropbox.Também remova este aplicativo nas configurações do Dropbox Connected Apps para revogar a concessão da plataforma.';

  @override
  String get cloudAuthStatusUnauthorized => 'Não autorizado';

  @override
  String get cloudAuthStatusAuthorizing => 'Autorização...';

  @override
  String get cloudAuthStatusAuthorized => 'Autorização';

  @override
  String get cloudAuthStatusExpired => 'Expirado ou revogado';

  @override
  String get cloudReauthorizeAction => 'Reautorização';

  @override
  String cloudAuthorizedAccount(String account) {
    return 'Número de contas: $account';
  }

  @override
  String get cloudFolderSelectPrompt =>
      'Selecione uma pasta abaixo para limitar o acesso ou salve agora para usar todos os arquivos.';

  @override
  String get cloudUseAllFiles => 'Use todos os arquivos (root)';

  @override
  String get webdavPresetRequiredAccountHelp =>
      'Requerido. Insira a conta para este serviço WebDAV.';

  @override
  String get webdavPresetRequiredPasswordHelp =>
      'Requerido. Insira a senha do aplicativo WebDAV.';

  @override
  String webdavPresetUrlExample(String url) {
    return 'Exemplo URL: $url';
  }

  @override
  String get webdavPresetCredentialsRequired =>
      'Digite o nome de usuário e senha do WebDAV.';

  @override
  String get s3AccessModeLabel => 'Modo de acesso';

  @override
  String get s3ModeCredentials => 'Credenciais';

  @override
  String get s3ModePublic => 'Acesso Público';

  @override
  String get s3ModeCredentialsHelp =>
      'Requer a chave de acesso ID e a chave de acesso secreto para assinar solicitações.';

  @override
  String get s3ModePublicHelp =>
      'Para buckets de leitura pública. Não são necessárias ou enviadas chaves de acesso.';

  @override
  String get s3AccessKeyHelp => 'Identificar sua conta S3 ou usuário IAM.';

  @override
  String get s3SecretKeyHelp =>
      'Chave de acesso privado usada para assinar solicitações (requerido).';

  @override
  String get s3AccessKeyRequired => 'Introduza a chave de acesso ID.';

  @override
  String get s3SecretKeyRequired => 'Introduza a chave de acesso secreta.';

  @override
  String get plexSignedInAccount => 'Avaliação da conta Plex';

  @override
  String get plexConnectDisabledSignIn =>
      'Entre na sua conta Plex primeiro para habilitar a conexão.';

  @override
  String get plexConnectDisabledSelectServer =>
      'Selecione um servidor Plex acima para permitir a conexão.';

  @override
  String get plUnmute => 'Reativar som';

  @override
  String get plErrorNetworkTitle => 'Falha na conexão de rede';

  @override
  String get plErrorNetworkHint =>
      'Verifique sua conexão de rede ou servidor e tente novamente.';

  @override
  String get plErrorAuthTitle => 'Sessão expirada ou acesso negado';

  @override
  String get plErrorAuthHint =>
      'Faça login novamente nesta fonte ou verifique as permissões do seu arquivo.';

  @override
  String get plErrorNotFoundTitle => 'Arquivo não encontrado';

  @override
  String get plErrorNotFoundHint =>
      'O arquivo pode ter sido movido, renomeado ou excluído. Volte para escolher outra fonte.';

  @override
  String get plErrorFormatTitle => 'Formatos ou codecs não suportados';

  @override
  String get plErrorFormatHint =>
      'Este reprodutor não conseguiu decodificar o formato do vídeo. Tente outra versão ou execute o diagnóstico.';

  @override
  String get plErrorFallbackHint =>
      'Tente reproduzir novamente, volte aos detalhes para trocar de fonte ou execute o diagnóstico.';

  @override
  String get plErrorBackToDetail => 'Voltar aos detalhes';

  @override
  String get extVideoSearchEntry => 'Pesquisa de Vídeo Externa';

  @override
  String get extDownloadTasksTitle => 'Vídeo Download Tarefas';

  @override
  String get extDownloadTasksEmpty =>
      'Não há tarefas de download de vídeo ainda.';

  @override
  String get extCreateDownloadTask => 'Crie uma tarefa de download';

  @override
  String get extTransferAwaitingPath =>
      'Transporte concluído, à espera de um caminho acessível';

  @override
  String get extTransferPlayNow => 'Jogue agora';

  @override
  String get extTransferAddToLibrary => 'Adicionar à Biblioteca';

  @override
  String get extTransferViewDetails => 'Detalhes';

  @override
  String get extTransferTargetSource => 'Fonte alvo';

  @override
  String get extTransferTargetFolder => 'Folheto alvo';

  @override
  String get aiStageConnecting => 'Conectando';

  @override
  String get aiStageDownloading => 'Descarregar';

  @override
  String get aiStageWriting => 'Escrevendo';

  @override
  String get aiStageComplete => 'Completado';

  @override
  String get assistantAdvancedSettingsHint =>
      'O modelo de bate-papo e a transcrição de voz são configurados de forma independente.';

  @override
  String get advancedModeCloud => 'Atualidade: Serviço Cloud';

  @override
  String advancedModeCustom(String model) {
    return 'Atualmente: Custom API · $model';
  }

  @override
  String get aiTabCustomApi => 'Avaliação API';

  @override
  String get aiEnableCustomApi => 'Ativar customização API';

  @override
  String get aiSettingsApplied => 'Salvo e ativo.';

  @override
  String get statusBuiltInSupported => 'Construído em';

  @override
  String get statusInstanceConfigured => 'Conexão Configurada';

  @override
  String get statusNoInstanceConfigured => 'Sem conexão';

  @override
  String get statusCurrentlyAvailable => 'Disponível agora';

  @override
  String get plgLocalModelNotInstalled => 'Modelo local não instalado';

  @override
  String get plgInstallOrConfigure => 'Instalação / Configuração';

  @override
  String get asrProtocolOpenAiHint =>
      'Preencha a URL do serviço e o modelo. Usa /audio/transcriptions. A chave de API é opcional para servidores próprios.';

  @override
  String get asrProtocolOpenPlayXHint =>
      'Preencha a URL do serviço e o modelo. Usa as APIs /v1/capabilities e /v1/transcription-jobs do OpenPlayX.';

  @override
  String get asrServiceModelRequired => 'Insira um nome de modelo.';

  @override
  String get asrServiceLanguageInvalid =>
      'Digite \"auto\" ou um código de idioma de 2 a 3 letras (por exemplo, zh, en).';

  @override
  String get asrServiceTestOk =>
      'Teste de conexão concluído. Toque em Salvar para aplicar.';

  @override
  String get asrServiceTestUnauthorized =>
      'A autenticação falhou. Verifique seu token de acesso.';

  @override
  String get asrServiceTestModelMissing =>
      'Conectado, mas o modelo especificado não está disponível neste serviço.';

  @override
  String get asrServiceTestUnreachable =>
      'Não foi possível acessar o serviço. Verifique a URL e a rede.';

  @override
  String get asrServiceTestTimeout => 'A conexão excedeu o tempo limite.';

  @override
  String get asrServiceTestTlsFailed =>
      'Não foi possível verificar o certificado TLS.';

  @override
  String get asrServiceTestFailed =>
      'O teste de conexão falhou. Verifique o protocolo, a URL e as credenciais.';

  @override
  String get asrModeReady => 'Pronto';

  @override
  String get asrModeNeedDownload => 'É preciso baixar um modelo';

  @override
  String get asrModeNeedConfig => 'É preciso configurar o serviço';

  @override
  String get pluginSetupSteps => 'Etapas da configuração';

  @override
  String get tmdbGoogleSignIn => 'Faça login no TMDB com o Google';

  @override
  String get tmdbGoogleSignInHint =>
      'Faça login no seu navegador e, em seguida, volte para aqui.Supere este passo se você já estiver conectado.';

  @override
  String get tmdbRequestToken => 'Solicitar e copiar o token';

  @override
  String get tmdbRequestTokenHint =>
      'Abra as configurações TMDB API e copie o token de acesso de leitura API uma vez que esteja disponível.';

  @override
  String get tmdbPasteToken => '3 – Faça e verifique o token';

  @override
  String get tmdbPasteTokenHint =>
      'Coloque-o no campo TMDB Read Access Token acima, em seguida, selecione Verificar e salvar.';

  @override
  String get tmdbTabCustomToken => 'Custom token (direito)';

  @override
  String get tmdbEnableCustomToken => 'Usando custom token';

  @override
  String get followSystemOrientationDescription =>
      'Quando desativada, a reprodução mantém a orientação atual da tela. Ainda é possível girar a tela manualmente no reprodutor.';

  @override
  String get videoCacheEmptyHint => 'O cache de vídeo está vazio.';

  @override
  String videoCacheClearedDetail(String freed, String remaining) {
    return 'Espaço liberado: $freed. Espaço ainda em uso: $remaining.';
  }

  @override
  String get subtitleDefaultLanguageDescription =>
      'Afeta apenas a seleção automática de legendas. A opção “Sistema” segue o idioma do dispositivo. Se não houver correspondência, o app usa a faixa forçada ou padrão. Se nenhuma das duas estiver disponível, as legendas ficam desativadas.';

  @override
  String get subtitleSizePreviewLabel => 'Prévia';

  @override
  String get subtitleSizePreviewSample => 'Prévia de legendas';

  @override
  String get updateAppTitle => 'Atualizações do App';

  @override
  String get updateNotChecked => 'Clique para verificar as novas versões.';

  @override
  String get userFeedbackContextTitle => 'Contexto Diagnóstico';

  @override
  String get userFeedbackDraftRestored =>
      'O projeto é preservado. será esclarecido após a apresentação.';

  @override
  String get diagHealthyWithOthers =>
      'Os itens verificados são saudáveis; alguns itens são não verificados ou não configurados.';

  @override
  String get diagNoCheckedItems =>
      'Nenhum item saudável verificado ainda; alguns itens são não verificados ou não configurados.';

  @override
  String diagCountHealthy(int count) {
    return 'Funcionando · $count';
  }

  @override
  String diagCountIssues(int count) {
    return 'Curiosidades $count';
  }

  @override
  String diagCountUnknown(int count) {
    return 'Desconhecido $count';
  }

  @override
  String diagCountUnconfigured(int count) {
    return 'Não Configurado $count';
  }

  @override
  String get diagVerifyAllSources => 'Verifique todas as fontes';

  @override
  String diagVerifyingSourcesProgress(int completed, int total) {
    return 'Verificação $completed/$total ...';
  }

  @override
  String get diagExternalServices => 'Serviços externos configurados';

  @override
  String get remotePlatformLoginOrRegister =>
      'Entrar ou criar conta com e-mail';

  @override
  String get remotePlatformNetworkRetry =>
      'Rede indisponível. Verifique sua conexão e tente novamente.';

  @override
  String syncSpaceExpiresIn(String remaining) {
    return 'O código expira em $remaining.Nenhum dado é compartilhado até que um dispositivo existente aprove.';
  }

  @override
  String get syncSpaceExpiresFallback =>
      'Este código de acoplamento é limitado por um período de tempo.Nenhum dado é compartilhado até que um dispositivo existente o aprove.';

  @override
  String get welcomeSyncRecoveryTitle => 'Retomar a sincronização do espaço';

  @override
  String get welcomeSyncRecoveryAction => 'Tentar sincronizar novamente';

  @override
  String get spacePasswordSpaceIdRequired => 'Por favor, entre no espaço ID.';

  @override
  String get sourceVerifyAction => 'Verificação';

  @override
  String get sourceRepairAction => 'Corrigir';

  @override
  String get browseFullPathTitle => 'Caminho completo';

  @override
  String get browseViewFullPath => 'Veja o caminho completo';

  @override
  String get savedConnectionIndexOnlyHelp =>
      'Selecione uma conexão salvo para selecionar uma pasta. A digitalização apenas cria um índice e não descarrega ou modifica seus arquivos.';

  @override
  String scanScopeCurrentTarget(String path) {
    return 'Caminho do alvo: $path';
  }

  @override
  String get smbUnsupportedPortInline =>
      'Apenas a porta padrão SMB 445 é suportada no momento. Remova a porta personalizada, por exemplo, 192.168.1.10 ou smb://192.168.1.10/Movies.';

  @override
  String get remoteRelayLastCheck => 'Verificação do status do relay';

  @override
  String remoteRelayLastCheckedAt(String time) {
    return 'Última visita: $time';
  }

  @override
  String get remoteRelayNotChecked =>
      'Não verificado ainda. Refresh para verificar o status do relé.';

  @override
  String get remoteRelayUnconfigured =>
      'O relé não está configurado para este Espaço.';

  @override
  String get remoteRelayCheckFailed =>
      'Verificação falhou. Refresh para tentar novamente.';

  @override
  String billingRelayRemaining(String amount) {
    return '$amount GB restante';
  }

  @override
  String get homeSyncOfflineLocalEmpty =>
      'A sincronização está indisponível no momento. O espaço continua conectado. Você pode abrir um vídeo local para reproduzi-lo.';

  @override
  String get librarySearchNoResultsHint =>
      'Tente uma palavra-chave diferente ou limpe a pesquisa para navegar em sua biblioteca.';

  @override
  String get libraryBrowseAllMovies => 'Todos os filmes';

  @override
  String get libraryBrowseAllShows => 'Todas as séries';

  @override
  String get libraryBrowseUnwatched => 'Não assistidos';

  @override
  String get libraryBrowseByGenre => 'Por gênero';

  @override
  String get libraryBrowseByYear => 'Por ano';

  @override
  String get libraryBrowseSearch => 'Buscar';

  @override
  String get libraryBrowseByScore => 'Por nota';

  @override
  String get libraryBrowseByAge => 'Por classificação etária';

  @override
  String get libraryBrowseAllAges => 'Livre';

  @override
  String get librarySearchClear => 'Busca clara';

  @override
  String get detailPlayFromBeginning => 'Reproduzir do início';

  @override
  String get extDownloadConfirmTitle => 'Confirmando a tarefa de download';

  @override
  String get extDownloadTargetVideo => 'Vídeo alvo';

  @override
  String get extDownloadSummary => 'Resumo das tarefas';

  @override
  String get extDownloadSubmit => 'Início do download';

  @override
  String get extDownloadCreateFailed =>
      'Não foi possível criar a tarefa de download. Verifique as configurações e tente novamente.';

  @override
  String get extStatusNeedsAuth => 'Autorização necessária';

  @override
  String get extStatusConnectFailed => 'Conexão falhou';

  @override
  String get extStatusUnknown => 'Status desconhecido';

  @override
  String get aiToolsExpandDetails =>
      'Mostrar detalhes avançados das ferramentas de IA';

  @override
  String get aiToolsCollapseDetails =>
      'Ocultar detalhes avançados das ferramentas de IA';

  @override
  String detailViewAllSeasonEpisodes(String season, int count) {
    return 'Ver os $count episódios de $season';
  }

  @override
  String get aiTestBeforeSaveHint =>
      'Você pode testar a conexão primeiro. O teste não salva automaticamente — toque em Salvar para aplicar.';

  @override
  String get statusConnectionUnverified => 'Conexão não verificada';

  @override
  String get diagSourceNotVerified =>
      'Ainda não verificado · Toque em Verificar para verificar a conexão';

  @override
  String get diagSourceNotVerifiedRemote =>
      'Ainda não verificado · Verificado automaticamente no próximo acesso';

  @override
  String get diagSourceLastOk =>
      'Último acesso bem-sucedido · Não reverificado nesta sessão';

  @override
  String get diagSourceLastFailed =>
      'Última conexão falhou · Toque em Verificar para reverter';

  @override
  String diagBatchVerifySummary(int healthy, int issues) {
    return 'Última verificação de lote: $healthy saudável, $issues com problemas';
  }

  @override
  String get plPrefBack => 'Retroceder';

  @override
  String get plPrefForward => 'Avançar';

  @override
  String get plPrefDoubleTap => 'Toque duplo à esquerda ou à direita';

  @override
  String get plPrefSameAsButtons => 'Igual aos botões';

  @override
  String get plPrefSwipe => 'Deslizar no vídeo';

  @override
  String get plPrefSwipeHint =>
      'Para os lados para buscar, para cima ou para baixo para brilho e volume. Se desativado, use a linha do tempo e os controles do aparelho.';

  @override
  String get plPrefBoost => 'Segurar o vídeo para acelerar';

  @override
  String get plPrefBoostTv => 'Segurar OK para acelerar';

  @override
  String get plPrefBoostHint =>
      'Termina ao soltar. O botão de velocidade continua disponível.';

  @override
  String get plPrefWindowControls => 'Controles em janela';

  @override
  String get plPrefFullscreenControls => 'Controles em tela cheia';

  @override
  String get plPrefControlsAnywhere => 'Qualquer movimento do mouse';

  @override
  String get plPrefControlsEdge => 'Perto da borda superior ou inferior';

  @override
  String get plPrefCenterButtons => 'Botões de reprodução no centro do vídeo';

  @override
  String get plPrefCenterButtonsHint =>
      'Se desativado, reproduzir, pausar e pular ficam na barra inferior.';

  @override
  String get plPrefEdgeProgress => 'Linha de progresso fina';

  @override
  String get plPrefEdgeProgressHint =>
      'Na parte inferior do vídeo enquanto os controles estão ocultos.';

  @override
  String get plPrefClickPause => 'Clicar no vídeo para pausar ou reproduzir';

  @override
  String get plPrefClickPauseHint =>
      'Se desativado, um clique mostra ou oculta os controles.';

  @override
  String get plPrefDigitSeek => 'Saltar com as teclas numéricas';

  @override
  String get plPrefDigitSeekHint => '0–9 vão para 0% – 90% do vídeo.';

  @override
  String get plPrefResumeRewind => 'Retroceder ao retomar';

  @override
  String get plPrefResumeRewindHint =>
      'Começa um pouco antes de onde você parou ao continuar pelo histórico. Não se aplica após uma pausa.';

  @override
  String get plPrefHideDelay => 'Ocultar controles após';

  @override
  String get plPrefTvDirect => 'Controlar a reprodução diretamente';

  @override
  String get plPrefTvDirectHint =>
      'Com os controles ocultos, esquerda e direita pulam e OK pausa ou reproduz. Se desativado, essas teclas mostram primeiro os controles.';

  @override
  String get plPrefTvFastJump => 'Salto rápido';

  @override
  String get plPrefTvFastJumpHint =>
      'Cada passo ao segurar esquerda ou direita, e as teclas de retrocesso e avanço rápido do controle remoto.';

  @override
  String get plPrefResetMessage =>
      'Só os controles de reprodução desta página são redefinidos. As legendas e outras configurações não mudam.';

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
  String get plDiscMenu => 'Menu do disco';

  @override
  String get plEnhancement => 'Melhoria de imagem';

  @override
  String get plEnhancementStandard => 'Padrão';

  @override
  String get plEnhancementMovie => 'Upscaling (filme)';

  @override
  String get plEnhancementAnime => 'Upscaling (animação)';

  @override
  String get plEnhancementHint =>
      'Para vídeo SDR. O upscaling ajuda mais em resoluções baixas e consome mais bateria. Se houver perda de quadros, um modo mais leve é usado.';

  @override
  String get plHighlights => 'Realces HDR';

  @override
  String get plHighlightsHint =>
      'Mostra lâmpadas, sol e reflexos mais brilhantes em vídeo SDR. O efeito é menor com o brilho da tela alto e consome mais bateria.';

  @override
  String plEnhancementActive(String mode) {
    return 'Em uso agora: $mode';
  }

  @override
  String get plDeinterlace => 'Desentrelaçamento';

  @override
  String get plDeinterlaceAuto => 'Automático';

  @override
  String get plPreviousChapter => 'Capítulo anterior';

  @override
  String get plNextChapter => 'Próximo capítulo';

  @override
  String get plEpisodes => 'Episódios';

  @override
  String get plPreviousEpisode => 'Episódio anterior';

  @override
  String get plNextEpisode => 'Próximo episódio';

  @override
  String get plListSearch => 'Pesquisar';

  @override
  String get plListNoMatch => 'Nenhuma correspondência';

  @override
  String get plShortcutPercent => 'Ir para 0% – 90%';

  @override
  String get plKeyHint =>
      'Selecione um comando e pressione a nova tecla: uma letra ou um sinal, sozinho ou com Shift. Esc cancela. Não é possível usar as teclas de outros comandos.';

  @override
  String get plKeyPress => 'Pressione uma tecla…';

  @override
  String plKeyTaken(String key, String command) {
    return '$key pertence a “$command”. A tecla não foi alterada.';
  }

  @override
  String plKeyUnusable(String key) {
    return '$key não pode ser usado aqui. A tecla não foi alterada.';
  }

  @override
  String get plKeyResetMessage =>
      'Todos os comandos do player voltam às teclas originais. As outras configurações não mudam.';

  @override
  String get onlineSubtitles => 'Legendas online';

  @override
  String get openSubtitlesTitle => 'Legendas online (OpenSubtitles)';

  @override
  String get openSubtitlesSummary =>
      'Pesquise e baixe legendas do OpenSubtitles.com';

  @override
  String get openSubtitlesCloudHint =>
      'Pronto para usar sem chave API. A cota gratuita compartilhada de downloads pode ser limitada.';

  @override
  String get openSubtitlesLocalHint =>
      'Use sua própria chave API do OpenSubtitles.com para conectar-se diretamente.';

  @override
  String get openSubtitlesApiKey => 'Chave API';

  @override
  String get openSubtitlesRequestKey => 'Criar uma chave API do OpenSubtitles';

  @override
  String get openSubtitlesRequestKeyHint =>
      'Entre em opensubtitles.com, abra API Consumers e crie uma chave.';

  @override
  String get openSubtitlesPasteKey => 'Cole sua chave API';

  @override
  String get openSubtitlesPasteKeyHint =>
      'Cole a chave API acima e toque em Verificar e salvar.';

  @override
  String get openSubtitlesForgetKey => 'Esquecer chave API salva';

  @override
  String get openSubtitlesSearchHint => 'Pesquisar legendas por título';

  @override
  String get openSubtitlesAllLanguages => 'Todos';

  @override
  String get openSubtitlesEmpty => 'Nenhuma legenda correspondente encontrada.';

  @override
  String get errOpenSubtitlesKeyRequired =>
      'Digite primeiro uma chave API do OpenSubtitles.';

  @override
  String get errOpenSubtitlesAuth => 'O OpenSubtitles rejeitou esta chave API.';

  @override
  String get errOpenSubtitlesNotFound =>
      'Legenda não encontrada no OpenSubtitles.';

  @override
  String get errOpenSubtitlesQuotaExceeded =>
      'Limite diário de downloads do OpenSubtitles atingido. Tente novamente mais tarde ou configure sua própria chave API em Configurações.';

  @override
  String get errOpenSubtitlesRateLimited =>
      'O OpenSubtitles está limitando as solicitações. Tente novamente em breve.';

  @override
  String get errOpenSubtitlesUnavailable =>
      'O OpenSubtitles está temporariamente indisponível.';
}
