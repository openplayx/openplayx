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
  String get pluginMetadataLookup =>
      'Busca de metadados e informações de mídia';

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
  String get pluginMcpConnectorTitle => 'Connector residencial';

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
      'As gravações são enviadas ao serviço configurado. A chave de API fica salva somente neste dispositivo.';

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
    return 'Use a ferramenta “$tool” para me ajudar: ';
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
  String get aiSettingsSaved => 'Salvo.';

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
  String get rewatch => 'Assistido · Reproduzir novamente';

  @override
  String get libraryOpenFailed =>
      'Não foi possível abrir a biblioteca. Tente novamente.';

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
      'Não foi possível reproduzir este item. Verifique o arquivo e a fonte.';

  @override
  String get libraryLoadFailed =>
      'Não foi possível abrir a biblioteca. Volte e tente novamente.';

  @override
  String get createLibrary => 'Criar biblioteca';

  @override
  String get contentType => 'Tipo de conteúdo';

  @override
  String get mixed => 'Misto';

  @override
  String get movie => 'Filmes';

  @override
  String get series => 'Séries';

  @override
  String get homeVideos => 'Vídeos caseiros';

  @override
  String get audio => 'Áudio';

  @override
  String get chooseScopeSource => 'Escolha uma fonte para escanear';

  @override
  String get addEnabledSource => 'Primeiro, adicione e ative uma fonte.';

  @override
  String get bindFailed =>
      'Não foi possível adicionar a fonte. Verifique a conexão e tente novamente.';

  @override
  String get scanFailedRetained =>
      'A varredura falhou. A mídia já indexada continua na biblioteca. Tente novamente.';

  @override
  String get localUnavailable => 'Arquivo local indisponível';

  @override
  String get watchedSuffix => ' · Assistido';

  @override
  String get missingOnScan => 'A última varredura não encontrou este arquivo';

  @override
  String get verifyOnPlay =>
      'A disponibilidade do arquivo é verificada na reprodução';

  @override
  String get chooseVersion =>
      'Escolha uma versão. O progresso de cada versão é registrado separadamente.';

  @override
  String get season => 'Temporada';

  @override
  String get episode => 'Episódio';

  @override
  String get media => 'Mídia';

  @override
  String get previousPage => 'Anterior';

  @override
  String get nextPage => 'Próxima';

  @override
  String get versionOpenFailed =>
      'Não foi possível abrir esta versão. Verifique a fonte ou escolha outra.';

  @override
  String get addToLibrary => 'Adicionar a outra biblioteca';

  @override
  String get chooseLibrary => 'Escolher biblioteca';

  @override
  String get correctTitle => 'Editar título';

  @override
  String get continueIncludingHistory =>
      'Continuar assistindo, inclusive fora da sua biblioteca';

  @override
  String get allLibraries => 'Todas as bibliotecas';

  @override
  String get renameLibrary => 'Renomear biblioteca';

  @override
  String get addSourceScope => 'Adicionar escopo da fonte';

  @override
  String get deleteLibrary => 'Excluir biblioteca';

  @override
  String get deleteLibraryConfirm => 'Excluir esta biblioteca?';

  @override
  String get deleteLibraryDescription =>
      'A biblioteca será removida. Suas mídias, os arquivos originais e os favoritos serão mantidos.';

  @override
  String get searchLibrary => 'Pesquisar na biblioteca';

  @override
  String get allSources => 'Todas as fontes';

  @override
  String get allTypes => 'Todos os tipos';

  @override
  String get video => 'Vídeo';

  @override
  String get allWatchStates => 'Todos os estados de visualização';

  @override
  String get watched => 'Assistidos';

  @override
  String get unwatched => 'Não concluídos';

  @override
  String get restoreIgnored => 'Restaurar itens ignorados na próxima varredura';

  @override
  String get sourceNeedsSetup => 'É necessário configurar a fonte';

  @override
  String get rescan => 'Escanear novamente';

  @override
  String get removeBinding => 'Remover fonte de arquivos';

  @override
  String get removeBindingConfirm => 'Remover esta fonte de arquivos?';

  @override
  String get createFirstLibrary => 'Crie sua primeira biblioteca';

  @override
  String get noMatchingMedia => 'Nenhuma mídia correspondente';

  @override
  String get libraryEmpty =>
      'Ainda não há mídia. Escolha onde escanear ou escaneie novamente.';

  @override
  String get browseFailed =>
      'Não foi possível navegar. Verifique a fonte e tente novamente.';

  @override
  String get scopeDescription =>
      'Escolha uma pasta ou biblioteca do servidor à qual você tenha acesso. A varredura adiciona a mídia à sua biblioteca sem baixá-la.';

  @override
  String get parent => 'Pasta superior';

  @override
  String get loadMore => 'Carregar mais';

  @override
  String get rootFolder => 'Pasta raiz';

  @override
  String get confirmScanScope => 'Escanear este escopo';

  @override
  String get chooseScanScope => 'Escolher escopo da varredura';

  @override
  String get defaultDescription =>
      'Os padrões aplicam-se quando nenhuma fonte é selecionada. Os recursos existentes mantêm a fonte e a conta originais.';

  @override
  String get defaultBrowse => 'Fonte padrão de navegação';

  @override
  String get defaultResolve => 'Fonte padrão de reprodução';

  @override
  String get localFolder => 'Pasta local';

  @override
  String get pickFolderFailed =>
      'Não foi possível escolher a pasta. Tente novamente.';

  @override
  String get pickFolderUnavailable =>
      'Este dispositivo não tem um seletor de pastas do sistema, por isso não é possível adicionar pastas locais. Use outro tipo de fonte.';

  @override
  String get openBrowserFailed =>
      'Não foi possível abrir o navegador. Use o link de login para tentar novamente.';

  @override
  String get noPlexServers => 'Não há servidores acessíveis nesta conta Plex.';

  @override
  String get plexSignInFailed =>
      'Não foi possível entrar no Plex. Tente novamente.';

  @override
  String get enterToken => 'Digite um token de acesso para se conectar.';

  @override
  String get signInPlexFirst =>
      'Primeiro, entre no Plex e escolha um servidor.';

  @override
  String get connectionFormFailed =>
      'A conexão falhou. Verifique o endereço e as credenciais.';

  @override
  String get hidePassword => 'Ocultar senha';

  @override
  String get showPassword => 'Mostrar senha';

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
      'Deixe o nome de usuário e a senha em branco para acessar como convidado.';

  @override
  String get password => 'Senha';

  @override
  String get keepCredentials => 'Deixe em branco para manter o login atual.';

  @override
  String get advanced => 'Avançado';

  @override
  String get port => 'Porta';

  @override
  String get optionalPath => 'Caminho (opcional)';

  @override
  String get smbPathHint => 'Compartilhamento/pasta-de-vídeos';

  @override
  String get serverPathHint =>
      'Por exemplo, jellyfin; caso contrário, deixe em branco.';

  @override
  String get scanExtensions => 'Extensões de arquivo a escanear';

  @override
  String get scanExtensionsHelp =>
      'Escolha quais extensões de arquivo escanear. Arquivos ocultos são ignorados.';

  @override
  String get scanExtensionsAllFiles =>
      'Se nenhuma for selecionada, os arquivos serão escaneados independentemente da extensão.';

  @override
  String get scanExtensionsVideo => 'Vídeo';

  @override
  String get scanExtensionsAudio => 'Áudio';

  @override
  String get scanExtensionsCustom => 'Personalizadas';

  @override
  String scanExtensionsSelected(int count, int total) {
    return '$count de $total selecionadas';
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
  String get optionalDomain => 'Grupo de trabalho (opcional)';

  @override
  String get waitingPlex => 'Aguardando autorização do Plex…';

  @override
  String get signInPlex => 'Entrar no Plex';

  @override
  String get signInPlexAgain => 'Entrar no Plex novamente';

  @override
  String get plexBrowserHelp =>
      'Entre no Plex pelo navegador e depois escolha um servidor.';

  @override
  String get reopenSignIn => 'Reabrir página de login';

  @override
  String get server => 'Servidor';

  @override
  String get manualServer => 'Conectar manualmente';

  @override
  String get serverAddress => 'Endereço do servidor';

  @override
  String get portInAddress =>
      'Se usar uma porta personalizada, inclua-a no endereço.';

  @override
  String get accessToken => 'Token de acesso';

  @override
  String get addSource => 'Adicionar fonte de mídia';

  @override
  String get editSource => 'Editar fonte de mídia';

  @override
  String get type => 'Tipo';

  @override
  String get optionalName => 'Nome (opcional)';

  @override
  String get chooseFolder => 'Escolher pasta';

  @override
  String get folderAccessHelp =>
      'Escolha uma pasta que este app tenha permissão para acessar.';

  @override
  String get loadSourcesFailed =>
      'Não foi possível carregar as fontes. Tente novamente.';

  @override
  String get filePlayFailed => 'Não foi possível reproduzir este arquivo.';

  @override
  String get backToParent => 'Voltar à pasta superior';

  @override
  String get disableSourceConfirm => 'Desativar fonte de mídia?';

  @override
  String get disable => 'Desativar';

  @override
  String get toggleSourceFailed =>
      'Não foi possível alterar o status da fonte. Tente novamente.';

  @override
  String get connectionFailed => 'Falha na conexão.';

  @override
  String get deleteSourceFailed =>
      'Não foi possível excluir a fonte. Tente novamente.';

  @override
  String get folderEmpty => 'Não há mídia para navegar nesta pasta.';

  @override
  String get addSourceShort => 'Adicionar fonte';

  @override
  String get playerClosed => 'O player está fechado';

  @override
  String get historySaveFailed =>
      'Não foi possível salvar o histórico. A reprodução pode continuar.';

  @override
  String get adjustFailed => 'Falha no ajuste. Tente novamente.';

  @override
  String get audioTrack => 'Faixa de áudio';

  @override
  String get noAudioTracks => 'Nenhuma faixa de áudio disponível';

  @override
  String get plDefaultAudioTrackOnly =>
      'Esta TV reproduz a faixa de áudio padrão do vídeo';

  @override
  String get subtitleTrack => 'Legendas';

  @override
  String get noSubtitleTracks => 'Nenhuma legenda disponível';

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
  String get lockControls => 'Bloquear controles';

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
  String get unlockControls => 'Desbloquear controles';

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
    return 'Configure ou ative a fonte$progress';
  }

  @override
  String removeBindingDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '1 item',
    );
    return 'Esta fonte está vinculada a $_temp0. Ao removê-la, os registros dos arquivos, o progresso de reprodução e as informações dos itens encontrados apenas aqui serão excluídos. Os arquivos originais serão mantidos.';
  }

  @override
  String disableSourceDescription(int playing, int running) {
    return '$playing em reprodução e $running solicitações em andamento. As reproduções já iniciadas podem continuar. Depois de desativada, esta fonte não aceitará novas solicitações. Configurações, favoritos e arquivos gerados serão mantidos.';
  }

  @override
  String deleteSourceDescription(int fileSources, int playing, int running) {
    return 'Isso exclui as configurações de conexão, os dados de acesso e $fileSources fontes de arquivos com seus registros, progresso e informações de mídia. Os arquivos originais serão preservados. As $playing reproduções ativas e as $running solicitações em andamento podem terminar.';
  }

  @override
  String deleteNamedSource(String name) {
    return 'Excluir $name?';
  }

  @override
  String numberedAudioTrack(int id) {
    return 'Faixa de áudio $id';
  }

  @override
  String remainingTime(String time) {
    return '$time restantes';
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
  String get disabled => 'Desativado';

  @override
  String get pendingApply => 'Pendente';

  @override
  String get applied => 'Aplicado';

  @override
  String get applyFailed => 'Não foi possível aplicar';

  @override
  String get credentialsMissing => 'É necessário entrar';

  @override
  String get credentialsReady => 'Credenciais salvas';

  @override
  String get localSource => 'Pasta local';

  @override
  String get credentialsUnknown => 'Status das credenciais desconhecido';

  @override
  String get screenOrientation => 'Orientação da tela';

  @override
  String get orientationSystem => 'Seguir o sistema';

  @override
  String get orientationPortrait => 'Retrato';

  @override
  String get orientationLandscape => 'Paisagem';

  @override
  String get videoRotation => 'Rotação do vídeo';

  @override
  String get rotationOriginal => 'Original (0°)';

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
  String get credentialsExpiring => 'O token expira em até 7 dias';

  @override
  String get credentialsExpired => 'Token expirado';

  @override
  String get credentialsRejected =>
      'Falha na autenticação · Atualize as credenciais';

  @override
  String get credentialsVerified => 'Conexão verificada';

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
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n arquivos de mídia encontrados',
      one: '1 arquivo de mídia encontrado',
    );
    return '$_temp0';
  }

  @override
  String get detailOverview => 'Sinopse';

  @override
  String get detailCast => 'Elenco';

  @override
  String get detailDirectors => 'Diretor';

  @override
  String seasonLabel(int n) {
    return 'Temporada $n';
  }

  @override
  String episodeLabel(int n) {
    return 'Episódio $n';
  }

  @override
  String get detailNoEpisodes => 'Ainda não há episódios para reproduzir.';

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
  String get metadataSaved => 'Configuração do TMDB salva';

  @override
  String get metadataCandidates => 'Escolha uma obra';

  @override
  String get metadataChooseChildren => 'Escolha uma temporada e um episódio';

  @override
  String get metadataConfirm => 'Confirmar correspondência';

  @override
  String get metadataKeepLocks =>
      'Dados bloqueados, imagens, progresso de reprodução e versões de mídia são mantidos.';

  @override
  String get metadataOverview => 'Sinopse';

  @override
  String get metadataOriginalTitle => 'Título original';

  @override
  String get metadataGenres => 'Gêneros';

  @override
  String get metadataEdit => 'Editar e bloquear dados';

  @override
  String get metadataRestore => 'Usar valor automático';

  @override
  String get metadataArtwork => 'Escolher imagem';

  @override
  String get metadataArtworkLocked => 'Imagem bloqueada';

  @override
  String get metadataReset => 'Remover correspondência';

  @override
  String get metadataResetDescription =>
      'Isso remove a correspondência e os dados importados. Suas edições, imagens bloqueadas e dados de reprodução são mantidos.';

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
      'Cancelado ou interrompido; as informações salvas foram mantidas';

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
      'Falha na solicitação de rede. Tente novamente quando estiver conectado.';

  @override
  String get metadataPermission => 'A fonte não permite ler este anexo.';

  @override
  String get metadataRateLimited =>
      'Muitas solicitações ao TMDB. Tente novamente mais tarde.';

  @override
  String get metadataMissingSource => 'Arquivo de origem ausente';

  @override
  String get metadataForgetToken => 'Remover token do TMDB';

  @override
  String get metadataTokenSaved => 'Token do TMDB salvo neste dispositivo.';

  @override
  String get metadataTokenMissing => 'Nenhum token do TMDB configurado.';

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
      'Suas mensagens, o contexto selecionado e os resultados das ferramentas são enviados ao provedor de modelo que você configurou.';

  @override
  String get aiWelcome =>
      'Peça para encontrar mídia, continuar assistindo ou controlar a reprodução. Configure um modelo para começar.';

  @override
  String get aiYou => 'Você';

  @override
  String get aiToolResult => 'Resultado da ferramenta';

  @override
  String get aiConfirmAction => 'Confirme esta alteração';

  @override
  String get aiApprove => 'Aprovar';

  @override
  String get aiInputHint => 'O que você gostaria de assistir?';

  @override
  String get aiStop => 'Parar geração';

  @override
  String get aiSend => 'Enviar';

  @override
  String get aiToolFailed => 'A ferramenta não concluiu a execução';

  @override
  String get aiConfigureFirst =>
      'Em Configurações do modelo, informe a URL da API, o nome do modelo e a chave de API.';

  @override
  String get aiSendFailed =>
      'Não foi possível enviar. Verifique o tamanho do texto e tente novamente.';

  @override
  String get aiCancelled =>
      'Geração interrompida. As ações concluídas foram mantidas.';

  @override
  String get aiTimeout =>
      'A solicitação expirou. As ações concluídas foram mantidas.';

  @override
  String get aiBudgetReached =>
      'Limite desta rodada atingido. Os resultados concluídos foram mantidos.';

  @override
  String get aiProviderFailed =>
      'A solicitação ao modelo falhou. Verifique a chave de API, a URL e o modelo.';

  @override
  String get aiInterrupted =>
      'O app foi fechado antes da conclusão. As ações não serão executadas novamente.';

  @override
  String aiTokenUsage(int count) {
    return 'Tokens informados pelo provedor: $count';
  }

  @override
  String get aiModelSettings => 'Configurações do modelo';

  @override
  String get aiProviderDescription =>
      'API compatível com OpenAI. As chaves são armazenadas somente neste dispositivo.';

  @override
  String get aiEndpoint => 'URL da API';

  @override
  String get aiModel => 'Nome do modelo';

  @override
  String get aiApiKey => 'Chave de API';

  @override
  String get aiKeyRequired => 'Insira uma chave de API';

  @override
  String get aiKeySaved => 'Deixe em branco para manter a chave salva';

  @override
  String get aiSaveFailed =>
      'Não foi possível salvar. Verifique a configuração e o acesso ao armazenamento de credenciais.';

  @override
  String aiExecuting(String name) {
    return 'Executando $name…';
  }

  @override
  String get aiAuthenticationFailed =>
      'Falha na autenticação. Verifique se a chave de API e a URL são do mesmo provedor.';

  @override
  String get aiRateLimited =>
      'Limite de solicitações do provedor atingido. Tente novamente mais tarde.';

  @override
  String get aiRequestRateLimited =>
      'Muitas solicitações em pouco tempo. Aguarde um minuto e tente novamente.';

  @override
  String get aiDailyQuotaExceeded =>
      'A cota gratuita de hoje acabou. Tente novamente amanhã ou use seu próprio serviço de modelo em Configurações.';

  @override
  String get aiProviderBusy =>
      'O serviço do modelo está ocupado. Tente novamente mais tarde.';

  @override
  String get aiProtocolMismatch =>
      'Esta URL da API ou este modelo não aceita a solicitação. Confira os resultados do teste de conexão.';

  @override
  String get aiTextToolCall =>
      'Mesmo após uma nova tentativa, o modelo retornou as chamadas de ferramentas como texto. Verifique se o modelo e a API são compatíveis com chamadas de ferramentas.';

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
  String get fileSources => 'Fontes de arquivos';

  @override
  String get nameFileSource => 'Dê um nome a esta fonte de arquivos';

  @override
  String get fileSourceEnable => 'Ativar';

  @override
  String get fileSourceDisable => 'Desativar';

  @override
  String get fileSourceDisabled => 'Desativada';

  @override
  String get noFileSources =>
      'Ainda não há fontes de arquivos. Adicione uma pasta para criar sua biblioteca.';

  @override
  String get removeFileSourceConfirm => 'Remover esta fonte de arquivos?';

  @override
  String get libraryEmptyNoMedia =>
      'Nenhuma mídia encontrada. Escaneie novamente ou verifique os nomes dos arquivos.';

  @override
  String get chooseFolderDescription =>
      'Escolha uma pasta como fonte de arquivos. A varredura adiciona a mídia à sua biblioteca sem baixá-la.';

  @override
  String get confirmFolder => 'Usar esta pasta';

  @override
  String get libraryNoFileSources =>
      'Ainda não há fontes de arquivos. Adicione uma pasta a uma conexão em Fontes.';

  @override
  String get sourceTabConnections => 'Conexões';

  @override
  String get sourceTabFileSources => 'Fontes de arquivos';

  @override
  String get aiNewChat => 'Nova conversa';

  @override
  String get aiChatHistory => 'Conversas';

  @override
  String get aiShowMedia => 'Mostrar conteúdo do Início';

  @override
  String get aiExpandChat => 'Expandir no Início';

  @override
  String get aiLatest => 'Voltar às mais recentes';

  @override
  String get aiDraftNext =>
      'Respondendo. Você já pode escrever a próxima mensagem.';

  @override
  String get aiSuggestMedia => 'Ajude-me a encontrar um filme';

  @override
  String get aiSuggestResume => 'Onde eu parei?';

  @override
  String get aiToolPreparing => 'Preparando';

  @override
  String get aiToolRunning => 'Em execução';

  @override
  String get aiToolWaiting => 'Aguardando confirmação';

  @override
  String get aiToolSucceeded => 'Concluído';

  @override
  String get aiToolCancelled => 'Não executado ou cancelado';

  @override
  String get aiActionExpired =>
      'Esta ação não está mais disponível. Selecione novamente.';

  @override
  String get aiRemoteImageBlocked => 'Imagem remota não carregada';

  @override
  String get aiOpenLink => 'Abrir link externo?';

  @override
  String get aiLinkBlocked => 'Não é possível abrir este link';

  @override
  String get aiTaskSubmitted => 'Tarefa enviada';

  @override
  String get aiPartialFailure => 'Algumas fontes estão indisponíveis';

  @override
  String get aiMoreResults => 'Há mais resultados. Peça para ver outra página.';

  @override
  String get aiNoResults => 'Nenhum resultado correspondente';

  @override
  String get aiUntitledChat => 'Nova conversa';

  @override
  String get aiHistoryEmpty => 'Ainda não há conversas';

  @override
  String get aiReplying => 'Respondendo…';

  @override
  String get aiToolSummary => 'As ações e os resultados vêm de serviços locais';

  @override
  String get aiEarlier => 'Carregar mensagens anteriores';

  @override
  String get anonymousHelp =>
      'Deixe o nome de usuário e a senha em branco para acesso anônimo.';

  @override
  String get s3AccessKey => 'ID da chave de acesso';

  @override
  String get s3SecretKey => 'Chave de acesso secreta';

  @override
  String get s3AnonymousHelp => 'Buckets públicos não precisam de chaves.';

  @override
  String get s3Region => 'Região (opcional, padrão us-east-1)';

  @override
  String get s3PathHint => 'bucket/prefixo-opcional, por exemplo, media/movies';

  @override
  String get remotePathHint =>
      'Por exemplo, media/movies; deixe em branco para a raiz';

  @override
  String get dlnaSearch => 'Pesquisar na rede local';

  @override
  String get dlnaSearching => 'Pesquisando…';

  @override
  String get dlnaNoDevices =>
      'Nenhum servidor de mídia encontrado. Você pode inserir manualmente a URL de descrição do dispositivo.';

  @override
  String get lanDiscoveryNoServices =>
      'Nenhum serviço encontrado na sua rede local. Você pode inserir o endereço do servidor manualmente.';

  @override
  String get dlnaDevice => 'Dispositivo';

  @override
  String get dlnaAddress => 'URL de descrição do dispositivo';

  @override
  String get dlnaAddressHelp =>
      'Preenchida ao escolher um dispositivo encontrado; você também pode inseri-la manualmente.';

  @override
  String get aiOpenExternal => 'Abrir link';

  @override
  String get serverBrowseAll => 'Tudo';

  @override
  String get serverUnavailable => 'Não foi possível acessar este servidor';

  @override
  String get serverEmpty => 'Ainda não há nada aqui';

  @override
  String get serverLoadMore => 'Carregar mais';

  @override
  String get localLibrary => 'Biblioteca local';

  @override
  String get remoteHomeAccess => 'Acesso remoto residencial';

  @override
  String get remoteProxy => 'Serviço (proxy frpc)';

  @override
  String get remoteNoProxies =>
      'Nenhum serviço remoto disponível. Entre em um espaço em Configurações → Compartilhamento e sincronização e atualize os serviços remotos.';

  @override
  String remoteProxyMissing(String name) {
    return '$name (ausente nas configurações do app)';
  }

  @override
  String get remoteLanAddress => 'Endereço HTTPS pareado na rede local';

  @override
  String get remoteLanFingerprint =>
      'SHA-256 do certificado do serviço na rede local';

  @override
  String get remoteLanIdentityHelp =>
      'Confirme a impressão digital hexadecimal de 64 dígitos por um canal confiável. O certificado também precisa passar pela verificação de confiança do sistema.';

  @override
  String get remoteAutomatic =>
      'Automático: rede local verificada; caso contrário, remoto';

  @override
  String get remoteLocalOnly => 'Somente rede local';

  @override
  String get remoteRemoteOnly => 'Somente remoto';

  @override
  String get developerMode => 'Modo de desenvolvedor';

  @override
  String get developerModeDescription => 'Mostrar ferramentas de depuração.';

  @override
  String get debugToolsSwitch => 'Ferramentas de depuração';

  @override
  String get developerEntryUnlocked =>
      'As opções do desenvolvedor agora aparecem em Configurações.';

  @override
  String get developerEntryAlreadyUnlocked =>
      'As opções do desenvolvedor já estão visíveis.';

  @override
  String developerUnlockRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toque mais $count vezes para exibir as opções do desenvolvedor',
      one: 'Toque mais 1 vez para exibir as opções do desenvolvedor',
    );
    return '$_temp0';
  }

  @override
  String get metadataConfigureInSettings =>
      'Adicione um token de leitura em Configurações → TMDB para pesquisar.';

  @override
  String get scrapeManagement => 'Informações de mídia importadas';

  @override
  String get scrapedCount => 'Itens com informações importadas';

  @override
  String scrapedCountValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get scrapeStorage => 'Armazenamento usado';

  @override
  String scrapeStorageDetail(String database, String artwork) {
    return 'Banco de dados $database · Cache de imagens $artwork';
  }

  @override
  String get scrapeLoading => 'Calculando…';

  @override
  String get scrapeClear => 'Limpar informações de mídia importadas';

  @override
  String get scrapeClearHint =>
      'Exclui os dados do TMDB e de arquivos NFO e os pôsteres em cache.';

  @override
  String get scrapeClearTitle => 'Limpar informações de mídia importadas?';

  @override
  String get scrapeClearDescription =>
      'Isso exclui permanentemente os dados do TMDB e de arquivos NFO, as correspondências e os pôsteres baixados. Os vídeos, o progresso de reprodução, os dados fornecidos pelo servidor e suas edições serão mantidos. A busca automática recomeçará se o TMDB estiver configurado.';

  @override
  String get scrapeCleared => 'Informações de mídia importadas limpas.';

  @override
  String get scrapeClearFailed =>
      'Não foi possível limpar. Tente novamente mais tarde.';

  @override
  String get artworkCacheLimit => 'Limite do cache de imagens';

  @override
  String get artworkCacheLimitDescription =>
      'Quando o cache fica cheio, as imagens baixadas há mais tempo são removidas. As imagens bloqueadas são mantidas.';

  @override
  String get metadataProgressDone => 'Busca de informações concluída';

  @override
  String get edit => 'Editar';

  @override
  String get refresh => 'Atualizar';

  @override
  String get addFileSourceShort => 'Adicionar pasta';

  @override
  String shelfViewAll(int count) {
    return 'Tudo · $count';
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
  String get detailMovieParts => 'Partes do filme';

  @override
  String moviePartNumber(int number) {
    return 'Parte $number';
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
  String get tvShows => 'Séries de TV';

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
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n filmes',
      one: '1 filme',
    );
    return '$_temp0';
  }

  @override
  String detailRuntime(int n) {
    return '$n min';
  }

  @override
  String get markWatched => 'Marcar como assistido';

  @override
  String get markUnwatched => 'Marcar como não assistido';

  @override
  String get aiMore => 'Mais';

  @override
  String get aiGreeting => 'O que você gostaria de assistir hoje à noite?';

  @override
  String get aiSuggestTonight => 'Recomende um filme para hoje à noite';

  @override
  String get aiSuggestContinue => 'Continuar o que eu estava assistindo';

  @override
  String get aiSuggestSciFi =>
      'Quais filmes de ficção científica há na minha biblioteca?';

  @override
  String get aiTestConnection => 'Testar conexão';

  @override
  String get aiCheckingConnection => 'Testando conexão…';

  @override
  String get aiConnectionOk =>
      'O teste de conexão foi concluído com sucesso (ainda não salvo). Toque em Salvar para aplicar.';

  @override
  String get aiConnectionOkNoTools =>
      'O teste de conexão foi concluído, mas sem suporte a ferramentas (ainda não salvo). Toque em Salvar para aplicar.';

  @override
  String get aiInvalidSettings =>
      'Insira uma URL de API HTTPS válida e um nome de modelo.';

  @override
  String get remoteConnectionMode => 'Modo de conexão';

  @override
  String get ffmpegSnapshotDebug => 'Depuração de captura do FFmpeg';

  @override
  String get ffmpegSnapshotAgain => 'Capturar outra';

  @override
  String ffmpegSnapshotAt(String time, String duration) {
    return 'Quadro em $time de $duration';
  }

  @override
  String ffmpegSnapshotFailed(String reason) {
    return 'A captura falhou ($reason).';
  }

  @override
  String get ffmpegUnavailable =>
      'O processamento com FFmpeg não está disponível nesta versão.';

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
      'Escolha um tempo final posterior ao inicial e dentro da duração do vídeo.';

  @override
  String asrChannels(int n) {
    return '$n canais';
  }

  @override
  String get asrNotDecodable => 'sem suporte à decodificação';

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
  String get asrBackendLabel => 'Back-end';

  @override
  String get asrModel => 'Modelo';

  @override
  String get asrEngine => 'Mecanismo';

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
  String get asrUploadAuthorized => 'envio permitido';

  @override
  String get asrErrorNoAudio => 'Este arquivo não tem uma faixa de áudio.';

  @override
  String get asrErrorDurationUnknown => 'Duração desconhecida.';

  @override
  String get asrErrorModelMissing => 'Modelo não instalado.';

  @override
  String get asrErrorEngineUnavailable =>
      'O reconhecimento no dispositivo não está disponível nesta versão.';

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
      'Baixe um modelo para usá-lo. O OpenPlayX verifica o arquivo primeiro.';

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
      'O tamanho ou a soma de verificação do arquivo de modelo não corresponde.';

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
  String get embeddedSubtitles => 'Legendas embutidas';

  @override
  String get externalSubtitles => 'Legendas externas';

  @override
  String get recognizedSubtitles => 'Legendas reconhecidas';

  @override
  String get recognizedSubtitleBadge => 'Reconhecida';

  @override
  String recognizedSubtitleTitle(String time) {
    return 'Salva em $time';
  }

  @override
  String recognizedSubtitlePartial(String start, String end) {
    return 'Parcial $start–$end';
  }

  @override
  String get recognizedSubtitleFull => 'Episódio inteiro';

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
  String get browseSourceFiles => 'Procurar arquivos';

  @override
  String get sourceAwaitingVerification => 'Aguardando verificação';

  @override
  String sourceFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fontes de arquivos',
      one: '1 fonte de arquivos',
    );
    return '$_temp0';
  }

  @override
  String get sourceRootFolder => 'Pasta raiz';

  @override
  String get rescanFileSource => 'Escanear novamente';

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
  String get plMenuView => 'Exibir';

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
  String get plShortcutTimeline =>
      'Linha do tempo (primeiro selecione com Tab)';

  @override
  String get plShortcutPreview => 'Pré-visualizar posição';

  @override
  String get plShortcutEnds => 'Pré-visualizar início / fim';

  @override
  String get plShortcutCommit => 'Ir para a posição pré-visualizada';

  @override
  String get plShortcutDiscard => 'Descartar pré-visualização';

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
  String get plSnapshotSavedToPhotos => 'Captura salva nas suas fotos';

  @override
  String get plSnapshotPhotosDenied =>
      'O OpenPlayX não tem permissão para adicionar fotos. Permita isso nas configurações do sistema e tente novamente.';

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
  String get plUnsupported => 'Indisponível neste player';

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
  String get plSeekWaiting => 'Localizando posição…';

  @override
  String get plSeekBuffering => 'Armazenando em buffer…';

  @override
  String get plSeekFailed => 'Falha ao pular';

  @override
  String get plSeekTimedOut => 'Tempo esgotado ao pular';

  @override
  String get plTooSlow =>
      'Este vídeo exige demais para ser reproduzido com fluidez neste dispositivo. Tente uma versão com taxa de bits menor ou um dispositivo mais potente.';

  @override
  String plTooSlowSwitch(String quality) {
    return 'Mudar para $quality';
  }

  @override
  String get plTooSlowSwitchLighter => 'Mudar para uma taxa de bits menor';

  @override
  String get plLayerNotice =>
      'Este vídeo tem uma camada de aprimoramento Dolby Vision (FEL). Este dispositivo não a combina e está reproduzindo a imagem base.';

  @override
  String get plLayerNoticeNever => 'Não avisar novamente';

  @override
  String get plLayerNoticeOff =>
      'Aviso desativado. Você pode reativá-lo em Configurações > Player.';

  @override
  String get plStatsLayer => 'Camada de aprimoramento Dolby Vision';

  @override
  String get plStatsLayerCombined => 'Combinada';

  @override
  String get plStatsLayerMissing => 'Não combinada';

  @override
  String get plPrefLayerNotice =>
      'Aviso da camada de aprimoramento Dolby Vision';

  @override
  String get plPrefLayerNoticeHint =>
      'Avisa uma vez por vídeo quando a camada de aprimoramento (FEL) não é combinada.';

  @override
  String get plTooSlowDismiss => 'Entendi';

  @override
  String get plTooSlowFailed => 'Não foi possível trocar de versão';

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
  String get plExternalSubtitleShort => '+ Externa';

  @override
  String get listSeparator => ', ';

  @override
  String get remoteAccess => 'Acesso remoto';

  @override
  String get remoteHomeAndRoutes => 'Residência e rotas de conexão';

  @override
  String get remoteImportTitle => 'Importar configuração remota';

  @override
  String get remoteImportFooter =>
      'Cole a configuração do app exportada pelo Relay. Ela entra em vigor logo após a importação.';

  @override
  String get remoteImportPlaceholder => 'JSON de configuração do app';

  @override
  String get remoteImport => 'Importar';

  @override
  String get remoteImporting => 'Importando…';

  @override
  String get remoteImported => 'Importado e aplicado.';

  @override
  String get remoteClearConfirmTitle => 'Limpar configuração remota?';

  @override
  String get remoteClearConfirmMessage =>
      'Remove a configuração remota e as credenciais deste dispositivo. Importe novamente para restaurar o acesso remoto.';

  @override
  String get remoteClear => 'Limpar';

  @override
  String get remoteClearing => 'Limpando…';

  @override
  String get remoteCleared => 'Configuração remota removida.';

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
  String get remoteCredentialsSecure =>
      'Salvas no armazenamento seguro do sistema';

  @override
  String get remoteProxyUnused => 'Não usado por nenhuma fonte';

  @override
  String remoteProxyUsedBy(String sources) {
    return 'Fontes: $sources';
  }

  @override
  String remoteProxyPort(int port) {
    return 'Porta $port';
  }

  @override
  String get remoteConnectionDetails => 'Detalhes da conexão';

  @override
  String get remoteRelayServer => 'Servidor Relay';

  @override
  String get remoteRelayFooter =>
      'Todo o app compartilha esta conexão. As credenciais ficam no armazenamento seguro do sistema.';

  @override
  String get remoteAvailableServices => 'Serviços disponíveis';

  @override
  String get remoteAvailableServicesFooter =>
      'Os serviços são fornecidos pelo espaço atual. Escolha um em Editar fonte de mídia → Acesso remoto residencial.';

  @override
  String get remoteNeedsAttention => 'Requer atenção';

  @override
  String get remoteSourceProxyMissing =>
      'Este serviço não está disponível remotamente neste espaço.';

  @override
  String get statusConfigured => 'Configurado';

  @override
  String get statusNotConfigured => 'Não configurado';

  @override
  String get statusAvailable => 'Disponível';

  @override
  String get statusUnavailable => 'Indisponível';

  @override
  String get plgGroupModel => 'Modelos';

  @override
  String get plgGroupExternal => 'Recursos externos';

  @override
  String get plgGroupBuiltIn => 'Recursos integrados';

  @override
  String get plgGroupModelDescription => 'Configure o modelo que o agente usa';

  @override
  String get plgGroupExternalDescription =>
      'Serviços auto-hospedados ou em nuvem adicionados por você';

  @override
  String get plgGroupBuiltInDescription =>
      'Incluídos no app e todos liberados por padrão';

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
      'Insira um endereço e um token para detectar e configurar um serviço automaticamente';

  @override
  String get plgExternalEmpty => 'Ainda não há serviços externos';

  @override
  String get extConfigureTitle => 'Configurar recurso externo';

  @override
  String plgBuiltInHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recursos integrados',
      one: '1 recurso integrado',
    );
    return '$_temp0. Suporte integrado significa que o app oferece o recurso; as fontes remotas ainda precisam ter a conexão verificada.';
  }

  @override
  String plgShowUnconfigured(int count) {
    return 'Mostrar $count não configurados';
  }

  @override
  String get plgHideUnconfigured => 'Ocultar não configurados';

  @override
  String get plgNoneConfigured => 'Nada configurado ainda';

  @override
  String plgGroupEmpty(String group) {
    return 'Nenhum item em $group';
  }

  @override
  String get plgNoAssistant => 'Esta versão não inclui o assistente de IA';

  @override
  String get plgSelectForDetail => 'Selecione um item para ver detalhes';

  @override
  String get plgDeviceUnsupported => 'Não compatível com este dispositivo';

  @override
  String get plgTemporarilyUnavailable => 'Temporariamente indisponível';

  @override
  String get plgDisabled => 'Plugin desativado';

  @override
  String plgDisableConfirmTitle(String name) {
    return 'Desativar “$name”?';
  }

  @override
  String get plgImpactIntro =>
      'Novas chamadas são bloqueadas imediatamente. As configurações das instâncias, as legendas geradas e o histórico são mantidos.';

  @override
  String plgImpactPlaying(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count sessões em reprodução continuam até o fim e só então liberam as conexões.',
      one: '1 sessão em reprodução continua até o fim e só então libera a conexão.',
    );
    return '$_temp0';
  }

  @override
  String plgImpactRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count solicitações em andamento serão liberadas quando terminarem.',
      one: '1 solicitação em andamento será liberada quando terminar.',
    );
    return '$_temp0';
  }

  @override
  String plgImpactInstances(String instances) {
    return 'Instâncias afetadas: $instances.';
  }

  @override
  String get actionFailedRetry => 'Algo deu errado. Tente novamente.';

  @override
  String get plgUnavailableReason => 'Motivo da indisponibilidade';

  @override
  String get plgSwitch => 'Ativação do plugin';

  @override
  String get plgSwitchOn => 'Aceitando novas chamadas';

  @override
  String get plgSwitchOff =>
      'Novas chamadas bloqueadas; as configurações das instâncias são mantidas';

  @override
  String get plgLocation => 'Local de execução';

  @override
  String get plgLocationDevice => 'É executado neste dispositivo';

  @override
  String get plgLocationNetwork =>
      'O app se conecta deste dispositivo ao armazenamento que você configurou';

  @override
  String get plgLocationSelfHosted =>
      'O app executa o adaptador neste dispositivo; o trabalho é feito no servidor que você configurou';

  @override
  String get plgLocationCloudApi =>
      'O app chama uma API na nuvem a partir deste dispositivo';

  @override
  String get plgDependencies => 'Dependências';

  @override
  String plgDependency(String name, String status) {
    return '$name ($status)';
  }

  @override
  String get plgCapabilities => 'Recursos';

  @override
  String get plgCapabilitiesFooter =>
      'Somente os métodos que este plugin realmente implementa são listados.';

  @override
  String plgInstancesTitle(int count) {
    return 'Conexões ($count)';
  }

  @override
  String plgInstanceBusy(int playing, int running) {
    return 'Em uso: $playing em reprodução · $running solicitações';
  }

  @override
  String get plgNoInstances => 'Nenhuma conexão';

  @override
  String get plgOpenSettings => 'Abrir configurações';

  @override
  String get plgManageSources => 'Gerenciar conexões';

  @override
  String get plgRuntime => 'Status e diagnóstico';

  @override
  String plgRevisions(String saved, String applied) {
    return 'Revisão salva: $saved · Revisão aplicada: $applied';
  }

  @override
  String get plgNotApplied => 'ainda não';

  @override
  String get plgPendingApply =>
      'Novas configurações pendentes; a revisão anterior ainda atende às chamadas em andamento';

  @override
  String plgActivity(int playing, int running) {
    return 'Reproduções ativas $playing · Solicitações em andamento $running';
  }

  @override
  String plgLastError(String code) {
    return 'Último erro: $code';
  }

  @override
  String get plgRefreshStatus => 'Atualizar status';

  @override
  String get plgCopyDiagnostics => 'Copiar diagnóstico sem dados sensíveis';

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
      'Isso remove o endereço e o token do app. Os dados do servidor são mantidos.';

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
  String get extRemoved => 'Este recurso externo foi removido';

  @override
  String extVersion(String version) {
    return 'Versão $version';
  }

  @override
  String get extAiCalls => 'Chamadas da IA';

  @override
  String extToolsTitle(int count) {
    return 'Ferramentas ($count)';
  }

  @override
  String get extNoTools => 'Nenhuma ferramenta';

  @override
  String get extRecheck => 'Atualizar ferramentas';

  @override
  String get extCheckAccess => 'Verificar acesso ao serviço';

  @override
  String get extConnecting => 'Conectando e detectando…';

  @override
  String extAdded(String name) {
    return '“$name” adicionado';
  }

  @override
  String get extConfigureFooter =>
      'Insira o endereço e o token do serviço. O app usa o MCP para encontrar as ferramentas do serviço.';

  @override
  String get extOfficialProviders => 'Provedores oficiais';

  @override
  String get extOfficialTvmaze =>
      'Pesquise séries de TV e próximos episódios. As consultas são enviadas diretamente ao TVmaze.';

  @override
  String get extOfficialAnilist =>
      'Pesquise informações públicas sobre animes. As consultas são enviadas diretamente ao AniList.';

  @override
  String get extOfficialTavily =>
      'Pesquise na web com sua própria chave e cota do Tavily.';

  @override
  String get extOfficialEnable => 'Ativar';

  @override
  String get extOfficialConnectTavily => 'Conectar Tavily';

  @override
  String get extOfficialGetKey => 'Obter uma chave de API';

  @override
  String get extOfficialKey => 'Chave de API do Tavily';

  @override
  String get extOfficialKeyNotice =>
      'O OpenPlayX mantém a chave de API somente durante a sessão atual do app. Insira-a novamente depois de encerrar o app. A verificação faz uma pesquisa no Tavily e pode consumir créditos da sua conta.';

  @override
  String get tavilyGetKeyStep => '1. Obtenha uma chave de API do Tavily';

  @override
  String get tavilyGetKeyStepHint =>
      'Entre no painel do Tavily e copie sua chave de API.';

  @override
  String get tavilyConnectStep => '2. Cole a chave e conecte';

  @override
  String get tavilyConnectStepHint =>
      'Cole a chave no campo acima e selecione Verificar e conectar.';

  @override
  String get extOfficialVerify => 'Verificar e conectar';

  @override
  String get extOfficialQuota =>
      'O serviço atingiu o limite de solicitações ou a cota. Tente novamente mais tarde.';

  @override
  String get extOfficialUpdateKey => 'Atualizar chave de API';

  @override
  String get extOfficialEnableTvmaze => 'Ativar TVmaze';

  @override
  String get extOfficialEnableAnilist => 'Ativar AniList';

  @override
  String get extOfficialSearchTvmaze => 'Pesquisar no TVmaze';

  @override
  String get extOfficialSearchAnilist => 'Pesquisar no AniList';

  @override
  String get extOfficialSearchTavily => 'Pesquisar no Tavily';

  @override
  String get extPresets => 'Incluídos no OpenPlayX';

  @override
  String get extPresetHint =>
      'Toque para adicionar. Não é necessário informar endereço nem token.';

  @override
  String get extServiceAddress => 'Endereço do serviço';

  @override
  String get extAccessToken => 'Token de acesso';

  @override
  String get extNameOptional => 'Nome (opcional)';

  @override
  String get extDetected => 'Detectado';

  @override
  String get extTools => 'Ferramentas';

  @override
  String get extConnect => 'Conectar e detectar';

  @override
  String get scanStatusPending => 'Não escaneado';

  @override
  String get scanStatusScanning => 'Escaneando';

  @override
  String get scanStatusDone => 'Varredura concluída';

  @override
  String get scanStatusFailed => 'Falha na varredura';

  @override
  String get scanStatusInterrupted => 'Varredura interrompida';

  @override
  String get scanRescanHint => 'Escaneie novamente';

  @override
  String get libraryDbTooNew =>
      'A biblioteca foi criada por uma versão mais recente. Atualize o app.';

  @override
  String get errConfigUnknownFields =>
      'A configuração contém campos desconhecidos; a original precisa ser mantida.';

  @override
  String get errRemoteKinds =>
      'O acesso remoto é compatível com Jellyfin, Emby, Plex, SMB, WebDAV e SFTP.';

  @override
  String get errRemoteProtocolMismatch =>
      'O protocolo do serviço remoto não corresponde. No momento, o SMB só funciona no modo somente remoto.';

  @override
  String get errConfigVersionNoOverwrite =>
      'Versão de configuração incompatível; não é possível sobrescrevê-la.';

  @override
  String get errAddressRequired => 'Insira um endereço.';

  @override
  String get errTimeoutConcurrency =>
      'O tempo limite da solicitação deve ser de 1 a 120 segundos e a simultaneidade, de 1 a 8.';

  @override
  String get errScopeCount =>
      'Defina pelo menos um escopo de acesso; o máximo é de 100 escopos e 100 exclusões.';

  @override
  String get errScopeRelative =>
      'Escopos e exclusões devem ser caminhos relativos dentro da raiz; .. e caminhos absolutos não são permitidos.';

  @override
  String get errBrowseModeUnsupported =>
      'Este plugin não é compatível com esse modo de navegação.';

  @override
  String get errNoSearchIndex =>
      'Este plugin ainda não oferece pesquisa nem indexação em segundo plano.';

  @override
  String get errLibraryNoDirPolicy =>
      'As fontes de biblioteca ainda não são compatíveis com políticas de pastas.';

  @override
  String get errChooseLocalFolder => 'Escolha uma pasta local.';

  @override
  String get errAddressRelativeSegments =>
      'O endereço não pode conter segmentos de caminho relativos.';

  @override
  String get errInvalidServerAddress =>
      'Insira um endereço de servidor válido; informe as credenciais nos campos próprios.';

  @override
  String get errSmbAddressFormat =>
      'O SMB usa a porta padrão 445: smb://host/compartilhamento/pasta-opcional.';

  @override
  String errUserIdRequired(String kind) {
    return 'Insira o ID de usuário do $kind.';
  }

  @override
  String get errSftpUsernameRequired => 'Insira o nome de usuário do SFTP.';

  @override
  String get errServerAddressRequired => 'Insira o endereço do servidor.';

  @override
  String get errInvalidHost =>
      'Insira um IP, nome de host ou endereço de servidor válido.';

  @override
  String get errPortRange => 'A porta deve ser de 1 a 65535.';

  @override
  String get errSmbPort =>
      'Somente a porta padrão 445 do SMB é aceita. Use um endereço sem porta personalizada, por exemplo, 192.168.1.10 ou smb://192.168.1.10/Movies.';

  @override
  String get errPathDots => 'O caminho não pode conter “.” nem “..”.';

  @override
  String get errSignInFailed =>
      'Falha no login. Verifique a conta e a senha ou autorize novamente.';

  @override
  String get errAddressRedirected =>
      'O endereço é redirecionado. Insira o ponto de entrada real do servidor.';

  @override
  String get errCannotConnectService =>
      'Não foi possível conectar ao serviço. Verifique o endereço e a rede.';

  @override
  String get errConnectTimeout => 'A conexão expirou. Tente novamente.';

  @override
  String errKindUsernameRequired(String kind) {
    return 'Insira o nome de usuário do $kind.';
  }

  @override
  String get errNoValidSignIn =>
      'O servidor não retornou um resultado de login válido.';

  @override
  String get errPlexSessionExpired =>
      'Seu login expirou. Entre no Plex novamente.';

  @override
  String get errPlexServerUnreachable =>
      'Não foi possível conectar a este servidor Plex. Verifique se ele está online.';

  @override
  String errDlnaHttp(int status) {
    return 'A solicitação ao dispositivo DLNA falhou (HTTP $status).';
  }

  @override
  String get errDlnaForeignHost =>
      'O dispositivo DLNA retornou um endereço em outro host.';

  @override
  String get errDlnaNotMediaServer =>
      'Este dispositivo não é um servidor de mídia (não tem serviço de diretório de conteúdo).';

  @override
  String get errChooseFolder => 'Escolha uma pasta.';

  @override
  String get untitled => 'Sem título';

  @override
  String get errChooseVideoOrAudio => 'Escolha um vídeo ou áudio.';

  @override
  String get errNoPlayableAddress =>
      'Este item não tem um endereço reproduzível.';

  @override
  String get plexPartMedia => 'Mídia';

  @override
  String get errPathOutsideRoot => 'O caminho está fora da raiz configurada.';

  @override
  String get errOutsideScope =>
      'Esta pasta está fora da área que esta conexão pode acessar.';

  @override
  String get errAttachmentTooLarge => 'Anexo muito grande';

  @override
  String errServiceAccessDenied(String service, int status) {
    return '$service negou o acesso (HTTP $status). Verifique o nome de usuário e a senha.';
  }

  @override
  String get errFileNotFound => 'O arquivo ou a pasta não existe.';

  @override
  String errServiceRequestFailed(String service, int status) {
    return 'A solicitação a $service falhou (HTTP $status).';
  }

  @override
  String get errFtpRefused => 'O servidor FTP recusou a conexão.';

  @override
  String get errFtpLogin =>
      'Falha no login do FTP. Verifique o nome de usuário e a senha.';

  @override
  String get errFtpNoBinary =>
      'O servidor FTP não aceita transferências binárias.';

  @override
  String get errPathChars => 'O caminho contém caracteres não aceitos.';

  @override
  String get errFtpNoPassive => 'O servidor FTP não aceita o modo passivo.';

  @override
  String get errFolderNotFoundOrDenied =>
      'A pasta não existe ou você não tem acesso a ela.';

  @override
  String get errFtpList => 'Não foi possível listar a pasta por FTP.';

  @override
  String get errFtpNoResume =>
      'O servidor FTP não permite retomar transferências, por isso não é possível avançar ou voltar no vídeo.';

  @override
  String get errFtpRead => 'Não foi possível ler este arquivo FTP.';

  @override
  String get errFtpNoSize =>
      'O servidor FTP não informou o tamanho do arquivo, por isso não é possível reproduzi-lo.';

  @override
  String get errSftpLogin =>
      'Falha no login do SFTP. Verifique o nome de usuário e a senha.';

  @override
  String get errSftpDisabled => 'O SFTP não está ativado no servidor.';

  @override
  String get errPathDenied => 'Sem permissão para acessar este caminho.';

  @override
  String get errSftpRequest => 'A solicitação SFTP falhou.';

  @override
  String get errSftpConnect => 'A conexão SFTP falhou.';

  @override
  String get errSftpPlay => 'Não foi possível reproduzir este arquivo SFTP.';

  @override
  String get errChooseFile => 'Escolha um arquivo.';

  @override
  String get errConnectionClosed => 'A conexão está fechada.';

  @override
  String get errUnsafeResourceUrl =>
      'O serviço de mídia retornou um endereço de recurso não seguro.';

  @override
  String errMediaServerHttp(int status) {
    return 'A solicitação ao serviço de mídia falhou (HTTP $status). Verifique o endereço e as credenciais.';
  }

  @override
  String get errServerArtworkUnavailable =>
      'A imagem do servidor não está disponível';

  @override
  String get errImageTooLarge => 'Imagem muito grande';

  @override
  String get errNoPlayableVersion =>
      'Esta mídia não tem uma versão reproduzível.';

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
  String get errNoPlayableFile => 'Esta mídia não tem um arquivo reproduzível.';

  @override
  String get errMultiPartUnsupported =>
      'Esta mídia tem várias versões ou partes e ainda não pode ser reproduzida diretamente.';

  @override
  String get errMetadataNotThisServer =>
      'A consulta de metadados não pertence a esta instância do servidor';

  @override
  String get errArtworkNotThisServer =>
      'A imagem não pertence a esta instância do servidor';

  @override
  String get srcFieldFolder => 'Pasta';

  @override
  String get srcFieldWorkgroup => 'Grupo de trabalho (opcional)';

  @override
  String get srcFieldRegion => 'Região (opcional)';

  @override
  String srcFieldRequired(String field) {
    return 'Preencha o campo $field.';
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
      'Não foi possível ler a lista de compartilhamentos. Insira o caminho da pasta compartilhada em “Avançado” e tente novamente.';

  @override
  String get errSmbPlay => 'Não foi possível reproduzir este arquivo SMB.';

  @override
  String get errAttachmentNotFound => 'Anexo não encontrado';

  @override
  String get errInvalidFileName => 'Nome de arquivo inválido.';

  @override
  String get errUnknownWriteShare =>
      'Não foi possível determinar em qual compartilhamento gravar.';

  @override
  String get errOpenPlayXFolderBlocked =>
      'Já existe um arquivo com o mesmo nome no compartilhamento, por isso não é possível criar a pasta OpenPlayX.';

  @override
  String get errTooManySameName =>
      'Há muitos arquivos com o mesmo nome. Primeiro, organize a pasta OpenPlayX.';

  @override
  String get errTempNameConflict =>
      'Conflito de nome de arquivo temporário. Tente novamente.';

  @override
  String get errUploadIncomplete =>
      'O envio ficou incompleto; o arquivo temporário foi descartado.';

  @override
  String get errSmbWrite =>
      'Falha ao gravar no SMB. Verifique se a conta tem permissão de gravação neste compartilhamento.';

  @override
  String get errAttachmentTypeOrLimit =>
      'Tipo de anexo ou limite de leitura não aceito';

  @override
  String get errSourceMissing =>
      'A fonte de mídia não existe ou sua configuração é incompatível.';

  @override
  String get errSourceKindChange =>
      'O tipo da fonte não pode ser alterado durante a edição.';

  @override
  String get errTokenRequired => 'Insira o token de acesso.';

  @override
  String get srcStatusDisabled => 'Desativado';

  @override
  String get srcStatusReady => 'Pronto';

  @override
  String get srcStatusFailed => 'Falha na conexão';

  @override
  String get srcStatusInitialized => 'Pronto para testar a conexão';

  @override
  String get srcStatusSaved => 'Salvo · Ainda não verificado';

  @override
  String get errArtworkCacheLimit => 'Limite de cache de imagens não aceito.';

  @override
  String get errExtensions =>
      'As extensões de arquivo podem conter apenas letras, números, - e +, com no máximo 256 extensões.';

  @override
  String get errSourceDisabled =>
      'A fonte de mídia está desativada; sua configuração é mantida.';

  @override
  String get errPluginDisabled =>
      'Este plugin está desativado; as configurações das instâncias são mantidas.';

  @override
  String get errTokenExpired => 'O token expirou. Atualize as credenciais.';

  @override
  String get errReselectLocalFolder =>
      'Selecione novamente a pasta local para restaurar o acesso.';

  @override
  String get errCredentialsUnavailable =>
      'As credenciais não estão disponíveis. Entre novamente ou atualize-as.';

  @override
  String get errInstanceChanged =>
      'As configurações da instância mudaram. Tente novamente.';

  @override
  String get errRequestTimedOut => 'A solicitação expirou.';

  @override
  String get errSourceUnreachable =>
      'Não foi possível acessar a fonte de mídia. Verifique o endereço, as permissões e as credenciais.';

  @override
  String get errSourceBusy =>
      'A fonte de mídia está ocupada ou recebeu solicitações demais. Tente novamente em breve.';

  @override
  String get errCloudQuota =>
      'A cota de download ou acesso do armazenamento em nuvem acabou. Tente novamente em algumas horas ou amanhã.';

  @override
  String get errInvalidPaging => 'Parâmetros de paginação inválidos.';

  @override
  String get errInvalidSearchPaging => 'Pesquisa ou paginação inválida';

  @override
  String get errSearchUnsupported => 'Esta fonte não permite pesquisa';

  @override
  String get errMetadataUnsupported =>
      'Esta fonte não permite a busca de metadados';

  @override
  String get errAttachmentsUnsupported =>
      'Esta fonte não permite a leitura de anexos';

  @override
  String get errWriteUnsupported => 'Esta fonte não permite gravação.';

  @override
  String get errWriteTimeout =>
      'A gravação expirou. Arquivos temporários que começam com .openplayx- podem ter ficado no servidor.';

  @override
  String get errSourceProxyMissing =>
      'Este serviço remoto não está disponível no espaço atual. Verifique o serviço e atualize em Configurações → Acesso remoto.';

  @override
  String get errReloadBeforeTest =>
      'Recarregue a configuração antes de testar.';

  @override
  String get errTestTimeout => 'O teste de conexão expirou.';

  @override
  String get errTestFailed =>
      'O teste de conexão falhou. Verifique o endereço, as permissões e as credenciais.';

  @override
  String get errManualScanDisabled =>
      'A varredura manual de arquivos não está ativada para esta fonte.';

  @override
  String get errScanLimit => 'O limite da varredura deve ser de 1 a 5000.';

  @override
  String get errScanPageLimit =>
      'A varredura atingiu o limite de 1000 páginas de pastas. Reduza o escopo de acesso.';

  @override
  String get errScanConfigChanged =>
      'As configurações da fonte mudaram durante a varredura. Escaneie novamente.';

  @override
  String get errTooManyQueued =>
      'Há muitas solicitações na fila para esta fonte. Tente novamente mais tarde.';

  @override
  String get credNotRequired => 'Nenhuma credencial de conta necessária';

  @override
  String get credMissing => 'Credenciais ausentes';

  @override
  String get credConfigured => 'Credenciais salvas · Ainda não verificadas';

  @override
  String get credExpiring => 'O token expira em até 7 dias';

  @override
  String get credExpired => 'Token expirado';

  @override
  String get credRejected => 'Falha na autenticação · Atualize as credenciais';

  @override
  String get credVerified => 'Conexão verificada';

  @override
  String get errConfigDbTooNew =>
      'O banco de dados de configuração local é de uma versão mais recente. Atualize o app.';

  @override
  String get errConfigVersionKept =>
      'Versão de configuração incompatível; os dados originais são mantidos.';

  @override
  String get errInstanceMetaMismatch =>
      'A configuração da instância não corresponde aos seus metadados.';

  @override
  String get errInstanceQuarantined =>
      'A configuração da instância é incompatível ou está danificada; ela foi isolada e os dados originais foram mantidos.';

  @override
  String get errInstanceNoOverwrite =>
      'Não é possível sobrescrever uma configuração de instância de versão incompatível.';

  @override
  String get errConfigChangedElsewhereEdit =>
      'A configuração foi alterada em outra janela. Recarregue antes de editar.';

  @override
  String get errConfigChangedDelete =>
      'A configuração foi atualizada. Recarregue antes de excluir.';

  @override
  String get errDefaultInstanceChanged =>
      'A configuração da fonte padrão foi atualizada. Recarregue.';

  @override
  String get errSettingsChangedElsewhere =>
      'As configurações foram alteradas em outra janela. Recarregue.';

  @override
  String get pickerVideoAudio => 'Vídeo e áudio';

  @override
  String get pickerAllFiles => 'Todos os arquivos';

  @override
  String get errSeriesIdentityConflict =>
      'Conflito de identidade da série ou da temporada';

  @override
  String get errInfoChangedReload =>
      'As informações mudaram. Recarregue e tente novamente';

  @override
  String get errWorkIdConflict =>
      'Conflito de ID da obra; é necessária confirmação manual';

  @override
  String get errInvalidFieldValue => 'Valor de campo inválido';

  @override
  String get errPosterNotThisWork => 'O pôster não pertence a esta obra';

  @override
  String get errRemoteConfigVersion =>
      'A configuração de acesso remoto tem uma versão incompatível ou campos desconhecidos.';

  @override
  String get errRemoteOutboundCredential =>
      'Inclua a configuração “outbound” e as credenciais correspondentes.';

  @override
  String get errRemoteUuidPlacement =>
      'O UUID só pode ser armazenado na credencial.';

  @override
  String get errRemoteCredentialInvalid => 'Credencial remota inválida.';

  @override
  String get errRemoteProxiesInvalid =>
      'Os nomes dos proxies não podem estar vazios nem se repetir, e remotePort deve ser uma porta válida.';

  @override
  String get errRemotePolicyUnsupported =>
      'A política de conexão remota não é aceita.';

  @override
  String get errRemoteLanNeedsHttps =>
      'O acesso automático pela rede local requer um endpoint HTTPS e o SHA-256 do certificado pareado.';

  @override
  String get errRemoteUnknownField => 'Campo de acesso remoto desconhecido.';

  @override
  String get errRemoteChooseProxy =>
      'Escolha o proxy a ser usado no acesso remoto.';

  @override
  String get errRemoteEndpoint =>
      'O acesso remoto requer um endpoint de serviço HTTP(S) ou SMB válido.';

  @override
  String get errRemoteProxyRef =>
      'Verifique o nome do proxy, remotePort e a referência das credenciais.';

  @override
  String get errRemoteProxyHost =>
      'Host do proxy ou tamanho da configuração inválido.';

  @override
  String get errRemoteTlsName => 'Nome do servidor TLS do proxy inválido.';

  @override
  String get errRemoteNeedsVless =>
      'O pareamento requer uma saída VLESS TLS/REALITY com a verificação de certificado ativada.';

  @override
  String get errRemoteCaPrivateKey =>
      'A configuração da CA não pode conter uma chave privada.';

  @override
  String get errRemoteRealityPublic =>
      'O cliente REALITY armazena apenas parâmetros públicos.';

  @override
  String get errRemoteAuthHeader =>
      'Cabeçalhos de autenticação do transporte não podem ser gravados na configuração pública de rotas.';

  @override
  String get errRemoteTlsField => 'Campo de configuração TLS não aceito.';

  @override
  String get errRemoteConfigTooLarge => 'A configuração é grande demais.';

  @override
  String get errRemoteInvalidJson =>
      'JSON inválido. Cole a configuração completa exportada pelo Relay.';

  @override
  String get errRemoteAppConfigShape =>
      'A configuração do app deve ser um objeto JSON contendo apenas “outbound” (objeto) e “proxies” (array).';

  @override
  String get errRemoteProxyShape =>
      'Cada proxy deve conter apenas “name” (string) e “remotePort” (porta).';

  @override
  String get errRemoteProxiesEmpty =>
      'A lista de proxies não pode estar vazia e os nomes não podem se repetir.';

  @override
  String get errRemoteOutsideEndpoint =>
      'A solicitação está fora do endpoint de serviço autorizado.';

  @override
  String get errRemoteRedirectElsewhere =>
      'Não é possível reproduzir este arquivo remotamente: o servidor o redireciona para outro site. Reproduza-o na sua rede doméstica.';

  @override
  String get errRemoteCertMismatch =>
      'O certificado do serviço não corresponde à identidade pareada.';

  @override
  String get errRemoteOutsidePaired =>
      'A conexão está fora do serviço pareado.';

  @override
  String get errRemoteLanUnreachable =>
      'O serviço na rede local está inacessível ou falhou na verificação de identidade.';

  @override
  String get errRemoteCellularBlocked =>
      'O acesso remoto por rede móvel está desativado ou não foi possível determinar a rede atual.';

  @override
  String get errRemoteCellularUnknown =>
      'Não foi possível determinar o estado da rede móvel, por isso a conexão remota foi bloqueada.';

  @override
  String get errRemoteNoCore =>
      'Esta versão não tem o núcleo de conexão remota. Instale uma versão que inclua o sing-box.';

  @override
  String get errRemoteNativeConfigTooLarge =>
      'A configuração de conexão remota é muito grande.';

  @override
  String get errRemoteCoreStart =>
      'Falha ao iniciar o núcleo remoto. Verifique a configuração da rota.';

  @override
  String get rtDisabled => 'Desativado';

  @override
  String get rtUnchecked => 'Não verificado';

  @override
  String get rtStarting => 'Iniciando';

  @override
  String get rtBlocked => 'Requer atenção';

  @override
  String get rtError => 'Erro';

  @override
  String get rtDraining => 'Finalizando';

  @override
  String get healthLastOk => 'Última conexão bem-sucedida';

  @override
  String get healthLocal => 'Este dispositivo';

  @override
  String get plgDraining =>
      'Novas chamadas bloqueadas; aguardando o término da reprodução ou das tarefas';

  @override
  String plgDependencyBlocked(String name) {
    return 'A dependência “$name” está desativada ou indisponível';
  }

  @override
  String get plgNoInstanceAdded => 'Nenhuma conexão adicionada ainda';

  @override
  String get plgAllInstancesDisabled => 'Todas as conexões estão desativadas';

  @override
  String get plgInstanceFailing => 'Uma conexão falhou';

  @override
  String get plgSomeInstancesBlocked => 'Algumas conexões requerem atenção';

  @override
  String get plgNfoInstance => 'Regras de arquivos adjacentes';

  @override
  String get plgNoTmdb => 'Esta versão não inclui as configurações do TMDB';

  @override
  String get plgTmdbInstance => 'Configurações do TMDB';

  @override
  String get plgTmdbNoToken => 'Nenhum token de acesso configurado';

  @override
  String get plgNoFfmpeg =>
      'Esta plataforma ou versão não inclui o processamento de mídia com FFmpeg';

  @override
  String get plgFfmpegInstance => 'Processamento no dispositivo';

  @override
  String get plgModelNotConfigured => 'Nenhum modelo ou chave configurados';

  @override
  String get plgNoSources => 'Esta versão não inclui fontes de mídia';

  @override
  String get plgNoAsr => 'Esta versão não inclui reconhecimento de fala';

  @override
  String plgModelDetail(String model) {
    return 'Modelo $model';
  }

  @override
  String get plgLocalAsrUnavailable =>
      'O mecanismo de reconhecimento local não está disponível';

  @override
  String get errTmdbTokenRequired => 'Configure um token de leitura do TMDB';

  @override
  String get errQueryCancelled => 'A consulta foi cancelada';

  @override
  String get errTmdbResponseTooLarge => 'A resposta do TMDB é muito grande';

  @override
  String get errTmdbAuth => 'Falha na autenticação do TMDB. Atualize o token';

  @override
  String get errTmdbNotFound => 'O item não existe no TMDB';

  @override
  String get errTmdbRateLimited =>
      'Muitas solicitações ao TMDB. Tente novamente mais tarde.';

  @override
  String get errTmdbUnavailable => 'O TMDB está temporariamente indisponível';

  @override
  String get errTmdbRequestFailed => 'A solicitação ao TMDB falhou';

  @override
  String get errTmdbInvalidResponse => 'Formato de resposta do TMDB inválido';

  @override
  String get errTmdbUnreachable =>
      'Não foi possível conectar ao TMDB. Verifique a rede';

  @override
  String get errTmdbNoAttachments => 'O TMDB não lê anexos da fonte';

  @override
  String get errTmdbInvalidIds =>
      'ID do TMDB ou número de temporada/episódio inválido';

  @override
  String get errIdentifySeriesFirst =>
      'Primeiro, identifique a série; depois, escolha a temporada e o episódio';

  @override
  String get errTmdbRefRequired =>
      'Os detalhes precisam de uma referência do TMDB';

  @override
  String get errTmdbInvalidIdentity =>
      'Identidade ou título do item do TMDB inválido';

  @override
  String get errBangumiResponseTooLarge =>
      'A resposta do Bangumi é muito grande';

  @override
  String get errBangumiAuth => 'O Bangumi recusou a solicitação';

  @override
  String get errBangumiNotFound => 'O item não existe no Bangumi';

  @override
  String get errBangumiRateLimited =>
      'Muitas solicitações ao Bangumi. Tente novamente mais tarde.';

  @override
  String get errBangumiUnavailable =>
      'O Bangumi está temporariamente indisponível';

  @override
  String get errBangumiRequestFailed => 'A solicitação ao Bangumi falhou';

  @override
  String get errBangumiInvalidResponse =>
      'Formato de resposta do Bangumi inválido';

  @override
  String get errBangumiUnreachable =>
      'Não foi possível conectar ao Bangumi. Verifique a rede';

  @override
  String get errBangumiNoAttachments => 'O Bangumi não lê anexos da fonte';

  @override
  String get errBangumiInvalidIds =>
      'ID do Bangumi ou número de temporada/episódio inválido';

  @override
  String get errBangumiRefRequired =>
      'Os detalhes precisam de uma referência do Bangumi';

  @override
  String get errBangumiInvalidIdentity =>
      'Identidade ou título do item do Bangumi inválido';

  @override
  String get errNfoRefRequired =>
      'Os detalhes do NFO precisam de uma referência de anexo';

  @override
  String get errNfoParse => 'Não foi possível interpretar o NFO';

  @override
  String get errNfoTooLarge => 'O NFO é maior que 1 MiB';

  @override
  String get errNfoDtd =>
      'DTD e declarações de entidade não são permitidas em arquivos NFO';

  @override
  String get errNfoTooManyNodes => 'O NFO tem muitos nós';

  @override
  String get errNfoTooDeep => 'O NFO tem níveis de aninhamento demais';

  @override
  String get errNfoType => 'Tipo de item NFO não aceito';

  @override
  String get errNfoFieldTooLong => 'Um campo NFO é muito longo';

  @override
  String get errInvalidMetadataQuery =>
      'Parâmetros de consulta de metadados inválidos';

  @override
  String get errMetadataQueryUnsupported =>
      'Esta instância de metadados não aceita essa consulta';

  @override
  String get errMediaKindUnsupported =>
      'Não há suporte a metadados para este tipo de mídia';

  @override
  String get errBackgroundIdentify => 'A identificação em segundo plano falhou';

  @override
  String get errQueryStale => 'A consulta expirou ou foi cancelada';

  @override
  String get errTmdbConfigChanged => 'As configurações do TMDB mudaram';

  @override
  String get errRequeryCandidates => 'Pesquise os candidatos novamente';

  @override
  String get errChooseEpisodeFirst =>
      'Primeiro, escolha uma temporada e um episódio específicos';

  @override
  String get errCandidateNotThisQuery =>
      'O candidato não pertence a esta consulta';

  @override
  String get errDetailIdentityMismatch =>
      'A identidade dos detalhes não corresponde';

  @override
  String get errReloadCandidates => 'Recarregue os candidatos';

  @override
  String get errInvalidLocalCandidate => 'Candidato local inválido';

  @override
  String get errChooseSeriesFirst => 'Primeiro, escolha uma série';

  @override
  String get errConfirmMatchFirst => 'Primeiro, confirme a correspondência';

  @override
  String get errCatalogTooLarge =>
      'O catálogo é muito grande. Reduza o escopo dos metadados';

  @override
  String get errCursorStuck => 'O cursor de paginação não avançou';

  @override
  String get errEpisodeSeasonMissing => 'A temporada do episódio não existe';

  @override
  String get errSourceConfigChanged => 'A configuração da fonte mudou';

  @override
  String get errInvalidYear => 'Ano inválido';

  @override
  String get catSourceBrowse => 'Navegar pelas pastas';

  @override
  String get catSourceBrowseDesc => 'Lista as pastas e arquivos desta fonte';

  @override
  String get catSourceResolve => 'Reproduzir';

  @override
  String get catSourceResolveDesc =>
      'Envia o item selecionado ao player, usando estritamente a instância à qual ele pertence';

  @override
  String get catSourceAttachments => 'Ler anexos';

  @override
  String get catSourceAttachmentsDesc =>
      'Lê arquivos pequenos, como NFO e legendas externas (com limite de tamanho)';

  @override
  String get catSearchMedia => 'Pesquisar mídia';

  @override
  String get catSearchMediaDesc => 'Pesquisa filmes e séries no servidor';

  @override
  String get catMetadataLookup => 'Metadados';

  @override
  String get catMetadataLookupDesc =>
      'Lê os metadados organizados pelo servidor de mídia';

  @override
  String get catSourceWrite => 'Gravar novos arquivos';

  @override
  String get catSourceWriteDesc =>
      'Salva clipes criados no app e downloads externos como novos arquivos em uma pasta da fonte; nunca sobrescreve arquivos existentes e sempre pede confirmação';

  @override
  String get catSummaryLocal => 'Pastas deste dispositivo ou montadas';

  @override
  String get catSummarySmb =>
      'Compartilhamentos do Windows e compartilhamentos SMB de NAS';

  @override
  String get catSummaryWebdav => 'Serviços de nuvem WebDAV ou pastas de NAS';

  @override
  String get catSummaryFtp => 'Pastas de servidor FTP';

  @override
  String get catSummarySftp => 'Pastas de servidor via SSH';

  @override
  String get catSummaryS3 =>
      'Buckets de armazenamento de objetos compatíveis com S3';

  @override
  String get catSummaryPlex => 'Servidor de mídia Plex';

  @override
  String get catSummaryJellyfin => 'Servidor de mídia Jellyfin';

  @override
  String get catSummaryEmby => 'Servidor de mídia Emby';

  @override
  String get catSummaryDlna => 'Servidores de mídia DLNA na rede local';

  @override
  String get catDataLocal => 'Lê apenas as pastas que você autorizar.';

  @override
  String get catDataRemote =>
      'O app se conecta deste dispositivo ao servidor que você configurou; nomes de arquivos e pastas aparecem nas conversas com a IA (somente quando o uso pela IA é permitido).';

  @override
  String get catNfoName => 'Metadados NFO';

  @override
  String get catNfoSummary =>
      'Lê os arquivos .nfo armazenados ao lado dos seus vídeos';

  @override
  String get catNfoToggle =>
      'Limpe as informações importadas em “Informações de mídia importadas”. A busca automática não tem um controle separado.';

  @override
  String get catNfoCap => 'Metadados locais';

  @override
  String get catNfoCapDesc =>
      'Associa os dados dos filmes usando arquivos NFO da mesma pasta';

  @override
  String get catTmdbSummary => 'Busca filmes e séries no The Movie Database';

  @override
  String get catTmdbToggle =>
      'Remova o token de acesso para deixar de usar o TMDB. A busca automática não tem um controle separado.';

  @override
  String get catTmdbData =>
      'As buscas enviam ao TMDB o título e o ano identificados, nunca o conteúdo dos arquivos.';

  @override
  String get catTmdbCap => 'Buscar metadados';

  @override
  String get catTmdbCapDesc =>
      'Pesquisa e associa filmes e séries; a gravação é feita pelo app';

  @override
  String get catFfmpegName => 'Processamento de mídia com FFmpeg';

  @override
  String get catFfmpegSummary =>
      'Capturas, análise, transcodificação e extração de áudio';

  @override
  String get catFfmpegData =>
      'Processa a mídia neste dispositivo; os arquivos gerados ficam na pasta do app.';

  @override
  String get catProbe => 'Analisar';

  @override
  String get catProbeDesc => 'Lê duração, codecs e faixas';

  @override
  String get catTranscode => 'Transcodificar';

  @override
  String get catTranscodeDesc =>
      'Transcodifica para um novo arquivo com uma predefinição';

  @override
  String get dvHdr10LossWarning =>
      'Exportação somente em HDR10. Os metadados Dolby Vision e a camada de aprimoramento foram removidos; os detalhes da FEL são perdidos.';

  @override
  String get catDetectSkips => 'Detectar abertura e créditos';

  @override
  String get catDetectSkipsDesc =>
      'Compara o áudio da temporada localmente e corrige os intervalos a pular';

  @override
  String get skipIntro => 'Pular abertura';

  @override
  String get skipOutro => 'Pular os créditos';

  @override
  String get skipAdjust => 'Ajustar intervalo a pular';

  @override
  String get skipStartHere => 'Definir início na posição atual';

  @override
  String get skipEndHere => 'Definir fim na posição atual';

  @override
  String get skipDismiss => 'Ocultar nesta reprodução';

  @override
  String get catExtractSubtitle => 'Extrair legendas';

  @override
  String get catExtractSubtitleDesc =>
      'Exporta faixas de legendas embutidas em texto ou bitmap';

  @override
  String get catExtractAudio => 'Extrair áudio';

  @override
  String get catExtractAudioDesc =>
      'Exporta uma faixa de áudio para reconhecimento ou salvamento';

  @override
  String get catSnapshot => 'Captura';

  @override
  String get catSnapshotDesc => 'Captura o quadro em um momento determinado';

  @override
  String get catAsrName => 'Reconhecimento de fala';

  @override
  String get catAsrSummary =>
      'Gera legendas e transcrições no idioma original dos vídeos';

  @override
  String get catAsrCapDesc =>
      'Gera legendas e transcrições no idioma original; sem tradução';

  @override
  String get catLlmName => 'Modelo de conversa';

  @override
  String get catLlmSummary =>
      'Fornece o modelo de linguagem para o assistente de IA';

  @override
  String get catLlmToggle =>
      'Configure ou limpe o modelo em “Conversa com IA e entrada de voz”; ele nunca cria ferramentas de raciocínio que chamam a si mesmas.';

  @override
  String get catLlmData =>
      'O conteúdo das conversas, os resumos das páginas e os resultados das ferramentas são enviados ao serviço de modelo configurado, o que pode gerar custos.';

  @override
  String get catLlmCap => 'Raciocínio em conversas';

  @override
  String get catLlmCapDesc =>
      'Gera respostas e chamadas de ferramentas para o assistente de IA';

  @override
  String get catCategorySource => 'Fontes de mídia';

  @override
  String get catCategoryMetadata => 'Metadados';

  @override
  String get catCategoryMediaProcessing => 'Processamento de mídia';

  @override
  String get catCategorySpeech => 'Reconhecimento de fala para legendas';

  @override
  String get catLocationNetwork => 'Armazenamento em rede';

  @override
  String get catLocationSelfHosted => 'Serviço auto-hospedado';

  @override
  String get catLocationCloudApi => 'API na nuvem';

  @override
  String get webSearchPresetName => 'Pesquisa na web';

  @override
  String get webSearchCloudHint =>
      'Use a pesquisa na web do OpenPlayX sem chave de API. Sujeito aos limites de uso da plataforma.';

  @override
  String get errAssistantConfig =>
      'Insira uma URL base de API HTTPS válida (http somente para um servidor neste dispositivo, como http://localhost:11434/v1), um modelo e um limite de saída (128–16384)';

  @override
  String get errExtRootAddress =>
      'Insira o endereço raiz do serviço, por exemplo, https://bt.example.com';

  @override
  String get errExtHttpsRequired =>
      'Endereços públicos devem usar HTTPS; HTTP só é permitido para endereços locais ou da rede local';

  @override
  String get errExtTokenRequired => 'Insira o token de acesso';

  @override
  String get errExtTimeout => 'A conexão expirou';

  @override
  String get errExtUnreachable => 'Não foi possível conectar a este endereço';

  @override
  String get errExtConnectorKeyMissing =>
      'Nenhum token de acesso neste dispositivo. Insira um aqui ou permita que este Connector sincronize senhas.';

  @override
  String get errExtTls => 'Falha na verificação do certificado TLS';

  @override
  String get errExtTooLarge => 'O serviço retornou dados demais';

  @override
  String errExtRejected(String reason) {
    return 'O serviço rejeitou a solicitação: $reason';
  }

  @override
  String errExtError(String code) {
    return 'O serviço retornou um erro ($code)';
  }

  @override
  String get errExtTokenInvalid => 'Token de acesso inválido';

  @override
  String get errExtNoMcp => 'Este endereço não oferece um endpoint MCP';

  @override
  String get errArtworkCancelled => 'O carregamento da imagem foi cancelado';

  @override
  String get errArtworkQuota => 'Espaço insuficiente no cache de imagens';

  @override
  String get errArtworkUnauthorized =>
      'O endereço da imagem não foi autorizado';

  @override
  String get errArtworkTypeSize => 'Tipo ou tamanho de imagem inválido';

  @override
  String get errArtworkEmptyOrLarge => 'A imagem está vazia ou é grande demais';

  @override
  String get errArtworkContentType => 'Tipo de conteúdo de imagem não aceito';

  @override
  String get errArtworkDecodeSize => 'A imagem decodificada é muito grande';

  @override
  String get errArtworkWait => 'Aguarde o carregamento da imagem terminar';

  @override
  String get errLibraryClosing => 'A biblioteca está sendo fechada';

  @override
  String get errNameRequired => 'Insira um nome';

  @override
  String get errSeasonCycle =>
      'A fonte retornou uma relação circular entre temporadas e episódios';

  @override
  String get errInvalidPagingShort => 'Paginação inválida';

  @override
  String get errTitleRequired => 'Insira um título';

  @override
  String get errScanRunning => 'Já há uma varredura em andamento.';

  @override
  String get errFileSourceMissing => 'A fonte de arquivos não existe';

  @override
  String get errFileSourceDisabled => 'A fonte de arquivos está desativada';

  @override
  String get errSourceScanDisabled =>
      'A varredura não está ativada para esta fonte';

  @override
  String get errScanTooLarge =>
      'O escopo da varredura é grande demais. Reduza-o';

  @override
  String get errScanBindingChanged =>
      'A conexão ou a fonte de arquivos mudou. Escaneie novamente.';

  @override
  String get errSourceIdentityMismatch =>
      'A identidade da fonte não corresponde';

  @override
  String get errSourceCursorStuck =>
      'O cursor de paginação da fonte não avançou';

  @override
  String get errScanIncomplete =>
      'A varredura não foi concluída. Verifique a fonte e tente novamente';

  @override
  String get aiToolContextGet => 'Ler página atual';

  @override
  String get aiToolSourceList => 'Listar fontes de mídia';

  @override
  String get aiToolSourceBrowse => 'Navegar na pasta';

  @override
  String get aiToolLibraryQuery => 'Consultar biblioteca';

  @override
  String get aiToolMediaGet => 'Ver detalhes da mídia';

  @override
  String get aiToolNfoRead => 'Ler metadados NFO';

  @override
  String get aiToolSearchMedia => 'Pesquisar mídia';

  @override
  String get aiToolProgressQuery => 'Ver progresso de reprodução';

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
      'Consultar recursos de processamento de mídia';

  @override
  String get aiToolMediaProbe => 'Analisar mídia';

  @override
  String get aiToolMediaTranscode => 'Transcodificar / recortar';

  @override
  String get aiToolMediaExtractAudio => 'Extrair áudio';

  @override
  String get aiToolMediaSnapshot => 'Captura';

  @override
  String get aiToolMediaSaveToSource => 'Salvar de volta na fonte';

  @override
  String get aiToolTaskGet => 'Consultar tarefa de processamento';

  @override
  String get aiToolTaskList => 'Listar tarefas de processamento';

  @override
  String get aiToolTaskCancel => 'Cancelar tarefa de processamento';

  @override
  String get aiToolTaskRetry => 'Repetir tarefa de processamento';

  @override
  String get aiToolSpeechRecognitionStatus =>
      'Consultar status do reconhecimento de fala';

  @override
  String get aiToolSubtitleGenerate => 'Reconhecer legendas';

  @override
  String get aiToolTranscriptGenerate => 'Gerar transcrição';

  @override
  String get aiToolSubtitleTaskGet => 'Consultar tarefa de legendas';

  @override
  String get aiToolSubtitleTaskCancel => 'Cancelar tarefa de legendas';

  @override
  String get aiToolSubtitleSave => 'Salvar legendas';

  @override
  String get aiToolPluginStatus => 'Ver status do plugin';

  @override
  String get aiToolMcpTavilyWebSearch => 'Pesquisa na web';

  @override
  String get aiToolWebFetch => 'Ler página da web';

  @override
  String get aiArgQuery => 'Consulta';

  @override
  String get aiArgUrl => 'URL';

  @override
  String get aiArgRange => 'Intervalo';

  @override
  String get aiArgEnd => 'fim';

  @override
  String get aiArgWholeMedia => 'mídia inteira';

  @override
  String get aiArgTime => 'Tempo';

  @override
  String get aiArgPosition => 'Posição';

  @override
  String get aiArgPreset => 'Predefinição';

  @override
  String get aiArgLanguage => 'Idioma';

  @override
  String get aiArgFormat => 'Formato';

  @override
  String get aiArgSpeed => 'Velocidade';

  @override
  String get aiArgVolume => 'Volume';

  @override
  String get aiArgSwitch => 'Ativação';

  @override
  String get aiArgOff => 'desativado';

  @override
  String get aiArgWait => 'Aguardar';

  @override
  String get aiToolInput => 'ENTRADA';

  @override
  String get aiToolOutput => 'SAÍDA';

  @override
  String get aiActivityThinking => 'Pensando';

  @override
  String get aiActivityAnswering => 'Respondendo';

  @override
  String get aiActivityRunningDefault => 'Em execução';

  @override
  String get aiReasoningStreaming => 'Pensando…';

  @override
  String get aiReasoningDone => 'Raciocínio concluído';

  @override
  String get aiReasoningUnderSecond => 'Raciocinou por menos de um segundo';

  @override
  String get aiStillRunning =>
      'A tarefa ainda está em execução em segundo plano.';

  @override
  String get aiStatusQueued => 'na fila';

  @override
  String get aiStatusPreparing => 'preparando';

  @override
  String get aiStatusRunning => 'em execução';

  @override
  String get aiStatusCancelling => 'cancelando';

  @override
  String get aiStatusSucceeded => 'concluída';

  @override
  String get aiStatusFailed => 'falhou';

  @override
  String get aiStatusCancelled => 'cancelada';

  @override
  String get aiStatusInterrupted => 'interrompida';

  @override
  String get aiStageExtracting => 'extraindo áudio';

  @override
  String get aiStageUploading => 'enviando';

  @override
  String get aiStageQueued => 'na fila';

  @override
  String get aiStageTranscribing => 'transcrevendo';

  @override
  String get aiStageFormatting => 'formatando';

  @override
  String aiArgWaitValue(String seconds) {
    return 'aguardar ≤${seconds}s';
  }

  @override
  String aiStepPreparing(String name) {
    return 'Preparando $name…';
  }

  @override
  String aiStepRunning(String name) {
    return 'Executando $name…';
  }

  @override
  String aiStepWaiting(String name) {
    return 'Permitir $name?';
  }

  @override
  String aiStepFailed(String name) {
    return '$name: falha';
  }

  @override
  String aiStepCancelled(String name) {
    return '$name: cancelado';
  }

  @override
  String aiShowAll(int count) {
    return 'Mostrar tudo ($count caracteres)';
  }

  @override
  String aiActivityPreparingTool(String name) {
    return 'Preparando: $name';
  }

  @override
  String aiActivityTool(String name) {
    return 'Executando: $name';
  }

  @override
  String aiActivityConfirm(String name) {
    return 'Aguardando sua confirmação: $name';
  }

  @override
  String aiStepNumber(int step) {
    return 'etapa $step';
  }

  @override
  String aiReasoningSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds segundos',
      one: '1 segundo',
    );
    return 'Raciocinou por $_temp0';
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
  String get cloudJianguoyun => 'Jianguoyun';

  @override
  String get cloud123 => '123 Cloud Drive';

  @override
  String get cloudJianguoyunHelp =>
      'Use sua conta e uma senha de app para aplicativos de terceiros. A pasta WebDAV padrão pode ser alterada.';

  @override
  String get cloud123Help =>
      'Primeiro, verifique se sua conta 123 inclui acesso WebDAV. Insira a URL exata e as credenciais fornecidas pelo console oficial; a disponibilidade depende do seu plano.';

  @override
  String get cloudPreset => 'Predefinição de WebDAV';

  @override
  String get cloudCustom => 'WebDAV personalizado';

  @override
  String get catSummaryCloudDrive =>
      'Navegue pelos arquivos do seu armazenamento em nuvem e reproduza-os.';

  @override
  String get cloudSignIn => 'Entrar pelo navegador';

  @override
  String get cloudSignInHelp =>
      'Acesso somente leitura. Escolha a pasta raiz abaixo. Para desconectar totalmente o OneDrive, remova também este app nas permissões da sua conta Microsoft.';

  @override
  String get cloudNotConfigured =>
      'O login na nuvem não está disponível nesta versão. O distribuidor precisa configurar um aplicativo OAuth.';

  @override
  String get cloudSignInFailed =>
      'Não foi possível entrar no serviço de nuvem. Tente novamente.';

  @override
  String get cloudUnsupportedOnTv =>
      'Esta TV não permite entrar neste serviço de nuvem. Use-o no celular ou computador, ou adicione seus arquivos aqui por WebDAV ou SMB.';

  @override
  String get cloudNoBrowser =>
      'Este dispositivo não tem um navegador para fazer login na nuvem. Instale um e tente novamente, ou adicione seus arquivos por WebDAV ou SMB.';

  @override
  String cloudDeviceCodeHint(String url) {
    return 'Leia o código QR com o celular ou abra $url, depois digite este código e faça login.';
  }

  @override
  String get cloudCallbackInvalid =>
      'Não foi possível verificar o retorno da autorização.';

  @override
  String get cloudBrowserDone =>
      'Login recebido. Você pode fechar esta página e voltar ao OpenPlayX.';

  @override
  String get cloudSignInTimedOut => 'O login expirou. Tente novamente.';

  @override
  String get cloudPortInUse =>
      'A porta necessária para o login está sendo usada por outro programa. Feche-o e tente novamente.';

  @override
  String get cloudRoot => 'Pasta raiz selecionada';

  @override
  String get cloudRootHelp =>
      'Abra uma pasta para selecioná-la como raiz. Somente os arquivos dentro dela serão exibidos e escaneados.';

  @override
  String get cloudReauthorize =>
      'A autorização expirou ou foi revogada. Entre novamente.';

  @override
  String get cloudPersonalOnly =>
      'No momento, somente contas pessoais do OneDrive são aceitas.';

  @override
  String get cloudDisconnect => 'Desconectar conta';

  @override
  String get cloudDisconnectHelp =>
      'Remove esta fonte, os registros dela na biblioteca e o login salvo neste dispositivo. A reprodução em andamento é interrompida; os arquivos na nuvem não são alterados. Para revogar a autorização, remova também este app nas permissões da sua conta Microsoft ou Dropbox.';

  @override
  String get plSwitchToLandscape => 'Alternar para a orientação horizontal';

  @override
  String get plSwitchToPortrait => 'Alternar para a orientação vertical';

  @override
  String get followSystemOrientation => 'Seguir a orientação do sistema';

  @override
  String get aiUsePlatform => 'Usar serviço padrão da plataforma';

  @override
  String get aiUsePlatformHint =>
      'Não é preciso informar URL da API, modelo nem chave.';

  @override
  String get aiPlatformService => 'Serviço da plataforma';

  @override
  String get aiPlatformPrivacy =>
      'As conversas e o contexto das ferramentas são enviados ao OpenPlayX Cloud. Não é necessária uma chave de API; sujeito às cotas e aos limites de uso da plataforma.';

  @override
  String get aiCustomService => 'Usar seu próprio serviço de IA';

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
      'O áudio é enviado após a gravação. Toque em parar para editar o texto ou em enviar para transcrever e enviar diretamente.';

  @override
  String get voiceSettingsError =>
      'Verifique o endereço de transcrição, o modelo e a chave de API nas configurações. A chave precisa estar salva no armazenamento local seguro.';

  @override
  String get voiceStart => 'Iniciar entrada de voz';

  @override
  String get voiceStop => 'Parar e transcrever';

  @override
  String get voiceSend => 'Transcrever e enviar';

  @override
  String get voiceRecording =>
      'Gravando… Clique em parar para transcrever ou em cancelar para descartar.';

  @override
  String get voiceTranscribing => 'Transcrevendo…';

  @override
  String get voicePreparing => 'Preparando o microfone…';

  @override
  String get voiceUnsupported =>
      'Esta plataforma ou este dispositivo não permite gravação de voz.';

  @override
  String get voiceRecorderMissing =>
      'A entrada de voz precisa do comando parecord. Instale o pacote pulseaudio-utils e tente novamente.';

  @override
  String get voicePermission =>
      'Permissão do microfone negada. Permita o acesso ao microfone nas configurações do sistema e tente novamente.';

  @override
  String get voiceEmpty => 'Nenhuma fala foi reconhecida. Tente novamente.';

  @override
  String get voiceTooLarge =>
      'A gravação é muito grande. Grave uma mensagem mais curta.';

  @override
  String get voiceRecordingError =>
      'Não foi possível gravar o áudio. Verifique o microfone e tente novamente.';

  @override
  String get voiceTranscriptionError =>
      'Falha na transcrição. Verifique a rede e as configurações de transcrição e tente novamente.';

  @override
  String get sourceCategoryMediaServer => 'Servidores de mídia';

  @override
  String get sourceCategoryCloud => 'Armazenamento em nuvem';

  @override
  String get sourceCategoryLocal => 'Armazenamento local';

  @override
  String get sourcePickerHelp =>
      'Escolha uma fonte e uma pasta de mídia. A varredura apenas cria um índice, sem baixar arquivos, e os vídeos aparecem no Início à medida que são encontrados.';

  @override
  String get sourceChooseMediaFolder => 'Escolher pasta de mídia';

  @override
  String get sourceAddFolderToLibrary => 'Adicionar pasta à biblioteca';

  @override
  String get sourceConnect => 'Conectar';

  @override
  String get homeAddSourceHelp =>
      'Adicione uma fonte de mídia e seus vídeos aparecerão aqui.';

  @override
  String get addVideo => 'Adicionar vídeos';

  @override
  String get addAndShowHome => 'Adicionar e mostrar no Início';

  @override
  String get homeScanScope => 'Pasta ou biblioteca de vídeos';

  @override
  String get homeScanScopeHelp =>
      'Os vídeos desta pasta e das subpastas aparecem no Início. Se solicitado, escolha em seguida um compartilhamento, bucket ou biblioteca.';

  @override
  String get homeSavedConnections => 'Conexões salvas';

  @override
  String get homeBindingFailed =>
      'A conexão foi salva, mas os vídeos não foram adicionados ao Início. Tente novamente aqui ou escolha a conexão salva em Adicionar vídeos.';

  @override
  String homeFindingVideos(int count) {
    return 'Buscando vídeos · $count encontrados';
  }

  @override
  String get homeScanInterrupted =>
      'Varredura interrompida. Os vídeos já encontrados continuam disponíveis.';

  @override
  String get homeNoVideos => 'Nenhum vídeo encontrado nesta seleção.';

  @override
  String get homeAdjustScope => 'Escolher outra pasta';

  @override
  String get remotePlatformTitle => 'Configuração padrão da plataforma';

  @override
  String get remotePlatformHint =>
      'Entre na sua conta para carregar os nós Relay e os serviços disponíveis para este dispositivo.';

  @override
  String get remotePlatformLogin => 'Entrar';

  @override
  String get remotePlatformGoogle => 'Continuar com o Google';

  @override
  String get remotePlatformApple => 'Continuar com a Apple';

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
      'Escolhido automaticamente pelo seu Connector';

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
      'Aguardando o Connector informar o nó Relay';

  @override
  String get remoteNodeTest => 'Testar nós';

  @override
  String get remoteNodeTestHint =>
      'Verifica a conexão TCP/TLS deste dispositivo com os nós Relay. Verifique os serviços da sua casa separadamente. O app usa o nó escolhido pelo seu Connector.';

  @override
  String get remoteNodeUnreachable => 'Inacessível';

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
  String get remoteTabLocal => 'Importação local';

  @override
  String get remoteModeActive => 'Em uso';

  @override
  String get remoteModeInactive => 'Não está em uso';

  @override
  String get remoteCloudInactiveHint =>
      'O acesso remoto está usando a importação local. Ative a configuração da nuvem para alternar.';

  @override
  String get remoteLocalInactiveHint =>
      'O acesso remoto está usando a configuração da nuvem. Ative a importação local para alternar.';

  @override
  String get remoteLocalEmptyHint =>
      'Importe as configurações do Relay para usá-las imediatamente no acesso remoto.';

  @override
  String get remoteEnableCloud => 'Ativar configuração da nuvem';

  @override
  String get remoteEnableLocal => 'Ativar importação local';

  @override
  String get remoteEnableCloudConfirmTitle =>
      'Mudar para a configuração da nuvem?';

  @override
  String get remoteEnableCloudConfirmMessage =>
      'As configurações locais permanecem neste dispositivo. Você pode voltar a usá-las quando quiser.';

  @override
  String get remoteEnableLocalConfirmTitle => 'Mudar para a importação local?';

  @override
  String get remoteEnableLocalConfirmMessage =>
      'Sua conta na nuvem continua conectada. Você pode voltar a usá-la quando quiser.';

  @override
  String get remoteImportReplaceCloudTitle => 'Importar e passar a usar?';

  @override
  String get remoteImportReplaceCloudMessage =>
      'O acesso remoto passará a usar imediatamente as configurações importadas. Você pode voltar na guia Nuvem.';

  @override
  String get remoteClearActiveMessage =>
      'Remove a importação local e suas credenciais deste dispositivo. O acesso remoto passará a usar a configuração da nuvem.';

  @override
  String get remoteSwitched => 'Alteração concluída.';

  @override
  String get remoteSwitch => 'Alternar';

  @override
  String get tmdbCloudHint =>
      'O OpenPlayX consulta o TMDB para você, sem chave de API. Somente títulos, anos, IDs e idioma são enviados.';

  @override
  String get tmdbLocalHint =>
      'Conecte-se diretamente ao TMDB com sua própria chave de API. A chave fica neste dispositivo.';

  @override
  String get voiceCloudHint =>
      'O áudio é enviado pelo OpenPlayX à OpenAI para transcrição. Não é necessária uma chave de API.';

  @override
  String get voiceConnectionOk =>
      'Conectado. O serviço de transcrição aceitou o áudio de teste.';

  @override
  String get voiceConnectionTimeout =>
      'O teste de conexão expirou. Verifique o endpoint e a rede e tente novamente.';

  @override
  String get voiceConnectionTestHint =>
      'Envia um segundo de silêncio. Não usa o microfone nem salva alterações.';

  @override
  String get llmModelSettings => 'Modelo de conversa (LLM)';

  @override
  String get whisperModelSettings => 'Modelo Whisper';

  @override
  String get assistantAdvancedSettings => 'Configurações avançadas';

  @override
  String get settingsPlayer => 'Player';

  @override
  String get settingsSubtitles => 'Legendas';

  @override
  String get connectorSources => 'Do Connector';

  @override
  String get connectorSourceDiscovered =>
      'Descoberto automaticamente. Entre para escolher uma pasta.';

  @override
  String get connectorSourceLogin => 'Entrar e conectar';

  @override
  String get connectorSourceSetup => 'Conectar serviço';

  @override
  String get connectorSourceManaged =>
      'As configurações do serviço são gerenciadas pelo Connector. O login e as pastas permanecem neste dispositivo.';

  @override
  String get connectorSourceHide => 'Ocultar neste dispositivo';

  @override
  String get connectorSourceHideHelp =>
      'Isso apenas oculta a fonte desta lista. O login e as pastas são mantidos, e o conteúdo existente no Início continua disponível. Para deixar de usá-la, desative a conexão.';

  @override
  String get connectorSourcesHidden => 'Fontes ocultas';

  @override
  String get connectorSourceRestore => 'Restaurar';

  @override
  String get connectorSourceNoneHidden => 'Nenhuma fonte oculta';

  @override
  String get connectorSourceDisabled => 'Serviço desativado';

  @override
  String get connectorSourceRemoved => 'Serviço removido';

  @override
  String get connectorSourceSync => 'Sincronizar fontes';

  @override
  String get connectorSourceSyncFailed =>
      'Não foi possível sincronizar. A última lista de fontes obtida com sucesso foi mantida.';

  @override
  String get connectorSourceConnectionSettings => 'Configurações de conexão';

  @override
  String get connectorSourceLoginHelp =>
      'Use a conta do servidor de mídia. Se o acesso de convidado for permitido, deixe os dois campos vazios para usá-lo.';

  @override
  String get connectorSourceRemoteOnlyHelp =>
      'Este serviço é acessado por conexão remota e não alterna para a rede local.';

  @override
  String get connectorSourcePending => 'Ainda não conectado';

  @override
  String get connectorSourceLan => 'Conexão de rede local';

  @override
  String get connectorSourceRemote => 'Conexão remota';

  @override
  String get connectorSourceLoginDiscover => 'Entre para descobrir fontes';

  @override
  String get connectorSourceDetails => 'Detalhes do serviço';

  @override
  String get connectorSourceAccount => 'É necessário verificar a conta';

  @override
  String get connectorSourceProtocolChanged =>
      'O tipo de serviço mudou. Configure a conexão novamente.';

  @override
  String get connectorSourceNotReady =>
      'O Connector ainda não informou uma rota.';

  @override
  String get connectorSourceClearLocal =>
      'Limpar configuração deste dispositivo';

  @override
  String get connectorSourceClearLocalHelp =>
      'Limpa o login e as pastas deste dispositivo e oculta a fonte. O Connector continua compartilhando o serviço. Restaure a fonte para configurá-la novamente.';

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
  String get alignTitle => 'Alinhamento de legendas';

  @override
  String get alignAuto => 'Alinhar por referência';

  @override
  String get alignManual => 'Deslocamento manual';

  @override
  String get alignHistory => 'Histórico de alinhamento';

  @override
  String get alignIntro =>
      'Escolha um SRT que já esteja sincronizado com este vídeo e no mesmo idioma dos diálogos. O alinhamento é feito neste dispositivo.';

  @override
  String get alignSource => 'Legenda atual';

  @override
  String get alignReference => 'Escolher SRT de referência';

  @override
  String get alignStart => 'Iniciar alinhamento';

  @override
  String get alignReading => 'Lendo arquivos de legenda…';

  @override
  String get alignMatching => 'Comparando diálogos e verificando os tempos…';

  @override
  String get alignResult => 'Alinhamento pronto para pré-visualização';

  @override
  String get alignReview => 'O alinhamento precisa ser verificado';

  @override
  String get alignReviewHelp =>
      'As legendas não foram alteradas. Verifique a versão e o idioma da referência ou ajuste o atraso manualmente.';

  @override
  String get alignApply => 'Usar cópia alinhada';

  @override
  String get alignPreview => 'Pré-visualizar no player';

  @override
  String get alignOriginal => 'Voltar ao original';

  @override
  String get alignApplied => 'Legenda alinhada aplicada';

  @override
  String get alignPreviewing => 'Pré-visualizando legenda alinhada';

  @override
  String get alignRetained => 'Você pode voltar às legendas originais.';

  @override
  String get alignCoverage => 'Diálogos correspondentes';

  @override
  String get alignError => 'Erro P95 em âncoras independentes';

  @override
  String get alignScale => 'Escala da linha do tempo';

  @override
  String get alignOffset => 'Deslocamento na linha do tempo';

  @override
  String get alignInvalid => 'Legendas inválidas após o alinhamento';

  @override
  String get alignEvidence =>
      'As métricas medem a concordância com a referência, não a probabilidade de acerto. Apenas correções fixas e lineares são possíveis.';

  @override
  String get alignChooseFiles =>
      'Primeiro, selecione uma legenda SRT local e outro SRT de referência.';

  @override
  String get alignInsufficient =>
      'Poucas falas distintas correspondem. Tente uma referência no mesmo idioma e da mesma versão.';

  @override
  String get alignReadFailed =>
      'Não foi possível ler ou processar estas legendas. Use arquivos SRT em UTF-8 válidos, com até 4 MB e 12.000 legendas.';

  @override
  String get alignApplyFailed =>
      'Não foi possível trocar a legenda. Verifique a faixa selecionada e tente novamente.';

  @override
  String get alignSourceChanged =>
      'A legenda selecionada mudou. Restaure-a ou execute o alinhamento novamente.';

  @override
  String get alignDelayHelp =>
      'Valores positivos exibem as legendas mais tarde. Valores negativos as exibem mais cedo. O arquivo não é alterado.';

  @override
  String get alignHistoryEmpty =>
      'Nenhum alinhamento foi aplicado nesta sessão de reprodução.';

  @override
  String get alignHistorySession =>
      'O histórico vale para esta sessão de reprodução. As cópias geradas são mantidas no armazenamento do app.';

  @override
  String get alignCollapse => 'Recolher e continuar assistindo';

  @override
  String get alignPreviewAnchor => 'Ir para um ponto de verificação';

  @override
  String get alignReset => 'Redefinir atraso';

  @override
  String get alignReferenceSaved =>
      'Usar legenda salva do reconhecimento de fala';

  @override
  String get alignTvNoReference =>
      'Ainda não há legenda de referência. Obtenha primeiro um SRT correspondente nas legendas online ou use o deslocamento manual.';

  @override
  String get alignNoSource =>
      'Escolha uma legenda SRT externa ou salva para alinhar. Legendas embutidas e em imagem não são compatíveis aqui.';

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
  String get webPlaybackSessions => 'Assistindo agora';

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
      'Esquerda/direita para pré-visualizar · Confirmar para ir · Voltar para cancelar';

  @override
  String get tvPreciseHint => 'Para cima para ajuste preciso';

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
  String get syncDisabled => 'Sincronização do espaço não ativada';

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
  String get syncCoverageMediaServers => 'Jellyfin, Emby, Plex';

  @override
  String get syncCoverageCloudDrives => 'OneDrive, Dropbox, Google Drive';

  @override
  String get syncCoverageLocal => 'Pastas locais, DLNA';

  @override
  String get syncCoverageAuto => 'Entra automaticamente';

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
  String get syncCoverageNotSynced => 'Não sincronizado';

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
      'Esta mídia ainda não foi sincronizada, por isso o histórico de reprodução compartilhado não está disponível. Verifique a fonte e o status da sincronização em Configurações.';

  @override
  String get syncHistoryEmpty => 'Ainda não há histórico de reprodução.';

  @override
  String get syncRestore => 'Restaurar este ponto';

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
  String get syncOnlyEpisode =>
      'Escolha da legenda: somente este episódio ou item';

  @override
  String get syncWholeSeries => 'Escolha da legenda: série inteira';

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
      'Modelo da fonte compartilhada e regras de varredura';

  @override
  String get syncScanRoots => 'Pastas relativas a escanear (uma por linha)';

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
      'A regra compartilhada de legendas não foi salva. Esta reprodução continua usando a seleção local.';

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
  String get syncSpaceJoin => 'Entrar com um novo dispositivo';

  @override
  String get syncSpaceCreateHint =>
      'Não é preciso informar e-mail. Você pode definir uma senha para o espaço. Este dispositivo se torna administrador e suas fontes e histórico de reprodução passam para o novo espaço.';

  @override
  String get syncSpaceJoinHint =>
      'Em um dispositivo que já está no espaço, escaneie o código QR ou digite o código de pareamento para aprovar. As fontes e o histórico deste dispositivo ficam ocultos por enquanto e voltam a aparecer se você sair.';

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
  String get syncSpaceRecoveryKeyFormat =>
      'O formato da chave de recuperação está incorreto. Digite a chave completa, que começa com OPX1.';

  @override
  String get syncSpaceRecoveryKeyInvalid =>
      'Esta chave de recuperação não é válida. Verifique se você está usando a chave mais recente do espaço.';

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
      'Peça a um administrador que abra Compartilhamento e sincronização → Adicionar dispositivo em um dispositivo já no espaço e escaneie ou digite este código.';

  @override
  String get syncSpaceExpires =>
      'Válido por 5 minutos. Os dados só são compartilhados depois que um dispositivo do espaço aprova a solicitação.';

  @override
  String syncSpaceSafetyCode(String code) {
    return 'Código de segurança $code';
  }

  @override
  String get syncSpaceKeyWaiting =>
      'Em um dispositivo que já sincroniza senhas, abra Compartilhamento e sincronização → Gerenciamento de dispositivos → Adicionar dispositivo. Escaneie este código QR e aprove.';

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
  String get syncSpaceLeave => 'Desconectar deste espaço';

  @override
  String get syncSpaceLeaveWarning =>
      'Para entrar novamente, use o e-mail vinculado ou o ID e a senha do espaço. Ao desconectar, a sincronização e o acesso remoto são encerrados neste dispositivo. As fontes, o histórico de reprodução e as configurações do espaço são removidos daqui, e seu conteúdo local anterior é restaurado.';

  @override
  String get syncSpaceLinkAccount => 'Vincular conta de e-mail';

  @override
  String get syncSpaceAccountLinked => 'Conta de e-mail vinculada';

  @override
  String get syncSpaceAccountDescription =>
      'Vincule um e-mail para acessar este espaço com ele.';

  @override
  String get syncSpaceAccountConflict =>
      'Esta conta ou este espaço já está vinculado. Use o espaço existente; os dados de espaços diferentes não são combinados automaticamente.';

  @override
  String get remoteSpaceHint =>
      'O acesso remoto é concedido pelo seu espaço. Gerencie dispositivos e acessos nas configurações do espaço.';

  @override
  String get remoteSpaceJoinHint =>
      'Entre em um espaço em Configurações para acessar automaticamente os serviços remotos de mídia dele.';

  @override
  String get userFeedback => 'Comentários do usuário';

  @override
  String get userFeedbackPlaceholder =>
      'O que aconteceu? O que você esperava? Não inclua senhas nem outras informações confidenciais.';

  @override
  String get userFeedbackName => 'Nome (opcional)';

  @override
  String get userFeedbackEmail => 'E-mail (opcional)';

  @override
  String get userFeedbackSubmit => 'Enviar comentários';

  @override
  String get userFeedbackSuccess => 'Agradecemos seus comentários!';

  @override
  String get userFeedbackError =>
      'Não foi possível enviar os comentários. Tente novamente.';

  @override
  String get userFeedbackRequired => 'Insira uma descrição.';

  @override
  String get userFeedbackRequiredLabel => ' (Obrigatório)';

  @override
  String get userFeedbackUnavailable =>
      'O envio de comentários está indisponível no momento. Tente novamente mais tarde.';

  @override
  String get userFeedbackMessage => 'Descrição';

  @override
  String get updateCheck => 'Verificar atualizações';

  @override
  String get updateChecking => 'Verificando…';

  @override
  String updateAvailable(String version) {
    return 'Nova versão $version disponível';
  }

  @override
  String get updateViewRelease => 'Ver atualização';

  @override
  String get updateLater => 'Mais tarde';

  @override
  String get updateIgnore => 'Ignorar esta versão';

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
      'Na Apple TV, abra a App Store, busque OpenPlayX e selecione Atualizar.';

  @override
  String get updateCheckFailed =>
      'Não foi possível verificar se há atualizações. Tente novamente.';

  @override
  String get updateOpenFailed =>
      'Não foi possível abrir a página de atualização.';

  @override
  String get connectorBindTitle => 'Vincular um Connector';

  @override
  String get connectorBindHint =>
      'Gere um código de pareamento na página do Connector e depois escaneie-o ou digite-o aqui.';

  @override
  String connectorBindConfirm(String name, String space, String code) {
    return 'Vincular “$name” a este espaço?\n\nEspaço: $space\nCódigo de pareamento: $code\n\nOs dispositivos deste espaço poderão acessar os serviços de mídia publicados por este Connector.';
  }

  @override
  String get connectorBindApprove => 'Revisar e vincular';

  @override
  String get connectorBindScan => 'Escanear código QR do Connector';

  @override
  String get connectorBindDone =>
      'Vinculação aprovada. O Connector concluirá a conexão automaticamente.';

  @override
  String get connectorBindInvalid =>
      'Digite um código de pareamento do Connector válido, com 10 caracteres, ou escaneie o código QR.';

  @override
  String get connectorBindExpired =>
      'Este código de pareamento expirou ou já foi usado. Gere um novo código no Connector.';

  @override
  String get connectorBindFailed =>
      'Não foi possível vincular este Connector. Verifique a conexão e confirme se este dispositivo é administrador do espaço.';

  @override
  String get connectorBindAdminRequired =>
      'Escaneie o código do Connector em um dispositivo administrador do espaço.';

  @override
  String get connectorKeyTitle => 'Autorizar sincronização de senhas';

  @override
  String connectorKeyConfirm(String name) {
    return 'Permitir que “$name” sincronize senhas de mídia?\n\nO app criptografa a chave do espaço somente para este Connector. Ele usa a chave para compartilhar com segurança as senhas dos serviços dele, para que seus dispositivos possam entrar. Ele também pode descriptografar outras senhas salvas no espaço.';
  }

  @override
  String get connectorKeyApprove => 'Autorizar';

  @override
  String get connectorKeyNeedsScan =>
      'Escaneie o código QR no Connector ou cole o link de pareamento copiado dessa página. Só o código de pareamento de 10 caracteres não pode compartilhar a chave de criptografia.';

  @override
  String get connectorKeyMissing =>
      'Desbloqueie o espaço neste dispositivo e tente novamente.';

  @override
  String get syncCurrentAccountRole => 'Função da conta atual';

  @override
  String get syncDeviceRoleAdmin => 'Administrador';

  @override
  String get syncDeviceRoleMember => 'Membro da família';

  @override
  String get syncDeviceRoleUnknown =>
      'Não confirmada — sincronize para verificar';

  @override
  String get syncDeviceRolesHint =>
      'Um espaço pode ter vários dispositivos administradores. Os administradores aprovam dispositivos e vinculações de Connectors; os membros podem sincronizar e reproduzir a mídia compartilhada.';

  @override
  String get syncSpaceOverview => 'Detalhes do espaço';

  @override
  String get syncSpaceOverviewHint =>
      'Tudo o que está associado a este espaço: conta, dispositivos, Connectors, serviços e recursos compartilhados.';

  @override
  String get syncSpaceId => 'ID do espaço';

  @override
  String get syncSpaceLinkedEmail => 'E-mail vinculado';

  @override
  String get syncSpaceNoEmail => 'Não vinculado';

  @override
  String get syncSpaceE2eeKey => 'Chave de ponta a ponta';

  @override
  String get syncSpaceKeyReady => 'Estabelecida';

  @override
  String get syncSpaceKeyBackedUp =>
      'Estabelecida · recuperável com a chave de recuperação';

  @override
  String get syncSpaceKeyNone => 'Não configurada';

  @override
  String get syncSpaceRecoveryVersion => 'Versão da chave de recuperação';

  @override
  String get syncSpaceRoles => 'Funções';

  @override
  String syncSpaceRoleCounts(int admins, int members) {
    return 'Administradores: $admins · Membros: $members';
  }

  @override
  String get syncSpaceResourceSummary => 'Recursos';

  @override
  String syncSpaceResourceCounts(int sources, int resources) {
    return 'Fontes compartilhadas: $sources · Recursos: $resources';
  }

  @override
  String get syncSpaceConnectors => 'Connectors vinculados';

  @override
  String get syncSpaceNoConnectors =>
      'Nenhum Connector está vinculado a este espaço.';

  @override
  String get syncSpaceServices => 'Serviços de mídia';

  @override
  String get syncSpaceNoServices => 'Ainda não há serviços de mídia.';

  @override
  String get syncSpaceStatusEnabled => 'Ativado';

  @override
  String get syncSpaceStatusDisabled => 'Desativado';

  @override
  String get syncSpaceDeviceRevoked => 'Revogado';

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
  String get syncProgressQueued => 'Aguardando envio';

  @override
  String get syncProgressQueuedHint =>
      'O envio é automático quando há conexão.';

  @override
  String get syncProgressUnmapped => 'Aguardando registro da mídia';

  @override
  String get syncProgressUnmappedHint =>
      'Entra na fila automaticamente quando o recurso é registrado.';

  @override
  String get syncProgressUploadsFooter =>
      'Somente o progresso de reprodução. O progresso de envio do catálogo aparece no topo.';

  @override
  String get serverEnvironment => 'Ambiente do servidor';

  @override
  String get serverProduction => 'Servidor de produção';

  @override
  String get serverTest => 'Servidor de teste (api-local)';

  @override
  String get serverEnvironmentDescription =>
      'Reinicie o app depois de trocar de servidor.';

  @override
  String get serverSwitchTitle =>
      'Trocar de servidor na próxima inicialização?';

  @override
  String get serverSwitchDescription =>
      'Cada servidor tem dados locais e credenciais separados. O primeiro acesso ao servidor de teste começa vazio. Ao voltar, seus dados de produção são restaurados. Os arquivos de mídia não são excluídos. Encerre completamente todas as janelas do app e abra-o de novo para aplicar a alteração.';

  @override
  String get serverRestartRequired => 'É necessário reiniciar';

  @override
  String get serverRestartDescription =>
      'A seleção foi salva. Encerre completamente todas as janelas do app e abra-o de novo. Até lá, o app continua usando o servidor e os dados atuais.';

  @override
  String get syncWatchGroup => 'Grupo de visualização';

  @override
  String get syncWatchGroupDefault => 'Grupo de visualização padrão';

  @override
  String get syncWatchGroupIndependent =>
      'Assistir de forma independente (novo grupo)';

  @override
  String get syncWatchGroupName => 'Nome do grupo';

  @override
  String get syncWatchGroupHint =>
      'Os dispositivos de um grupo compartilham o progresso de reprodução. Todos os grupos podem assistir à mídia compartilhada.';

  @override
  String get syncWatchGroupChangeHint =>
      'Este dispositivo usará o progresso de reprodução do novo grupo. O progresso anterior e o que estiver em reprodução agora permanecem no grupo antigo.';

  @override
  String get syncScanImage => 'Escanear código QR das fotos';

  @override
  String get syncScanImageFailed =>
      'Nenhum código QR válido encontrado. Escolha uma captura de tela de pareamento que não tenha expirado.';

  @override
  String get spaceManagementTitle => 'Compartilhamento e sincronização';

  @override
  String get spaceHomeHint =>
      'Gerencie mídia compartilhada, grupos de visualização e dispositivos conectados.';

  @override
  String get spaceFamilyWatching => 'Visualização em família';

  @override
  String get spaceViewingGroups => 'Grupos de visualização';

  @override
  String get spaceDevicesTitle => 'Gerenciamento de dispositivos';

  @override
  String get spaceMediaConnections => 'Mídia e conexões';

  @override
  String get spaceSharedMedia => 'Conteúdo compartilhado';

  @override
  String get spaceConnections => 'Acesso remoto';

  @override
  String get spaceConnectionDetails => 'Conexão Relay e diagnóstico';

  @override
  String get spaceSettingsTitle => 'Configurações do espaço';

  @override
  String get spaceSyncPreferences => 'Detalhes da sincronização';

  @override
  String get spaceAccountRecovery => 'Gerenciamento da conta';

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
  String get errSelectSmbShare =>
      'Primeiro, selecione um compartilhamento SMB.';

  @override
  String get errConfigureSmbShare =>
      'Configure um compartilhamento SMB de destino.';

  @override
  String get errTargetFolderIsFile =>
      'Já existe um arquivo com o mesmo nome no local da pasta de destino.';

  @override
  String get errPartialDestinationChanged =>
      'A parte já transferida do arquivo de destino foi alterada. Transfira novamente.';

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
      'A transferência do arquivo ficou incompleta.';

  @override
  String get errDestinationNotDirectory => 'O destino não é uma pasta.';

  @override
  String get errSourceNotWritable =>
      'Não é possível gravar na fonte de destino.';

  @override
  String get errTransferCancelled => 'Transferência cancelada.';

  @override
  String get errTransferSameNameLimit => 'Há muitos arquivos com o mesmo nome.';

  @override
  String get syncEventPause => 'Pausado';

  @override
  String get syncEventComplete => 'Assistido';

  @override
  String get syncEventExit => 'Player fechado';

  @override
  String get syncEventSeekBefore => 'Antes de pular';

  @override
  String get syncEventProgress => 'Progresso salvo';

  @override
  String get syncEventStart => 'Reprodução iniciada';

  @override
  String get syncEventBackground => 'App em segundo plano';

  @override
  String get syncEventMarkWatched => 'Marcado como assistido';

  @override
  String get syncEventMarkUnwatched => 'Marcado como não assistido';

  @override
  String get syncEventClear => 'Progresso limpo';

  @override
  String get syncEventRestoreBefore => 'Antes de restaurar o progresso';

  @override
  String get syncEventRestore => 'Progresso restaurado';

  @override
  String get billingPaymentIssue =>
      'Há um problema com o pagamento da renovação. Atualize sua forma de pagamento onde você fez a assinatura.';

  @override
  String get billingConfirmed => 'Sua assinatura foi atualizada.';

  @override
  String get billingMemberCount => 'Membros do espaço';

  @override
  String get billingRelayTraffic => 'Tráfego do Relay';

  @override
  String billingRelayUsage(String used, String total) {
    return '$used / $total GB';
  }

  @override
  String billingRenewsOn(String date) {
    return 'Renovação em $date';
  }

  @override
  String billingAccessEnds(String date) {
    return 'A renovação automática está desativada. O acesso termina em $date.';
  }

  @override
  String get billingContactAdmin =>
      'Fale com o administrador do espaço para alterar o plano.';

  @override
  String get billingRelayContactAdmin =>
      'O tráfego do Relay deste espaço acabou. Fale com um administrador do espaço ou aguarde o próximo ciclo de cobrança.';

  @override
  String get billingMemberLimit =>
      'Este espaço atingiu o limite de membros. Escolha um membro existente para este dispositivo ou confira os planos.';

  @override
  String get billingLocalPlayback =>
      'Os membros compartilham este plano. A reprodução local está sempre disponível.';

  @override
  String get billingFamilyPlans => 'Planos familiares';

  @override
  String get billingContinue => 'Continuar';

  @override
  String get billingConfirmPlan => 'Confirmar plano';

  @override
  String billingChannel(String channel) {
    return 'Canal de pagamento: $channel';
  }

  @override
  String get billingRenewalTerms =>
      'Cobrança mensal com renovação automática. Confira o valor final e a data de renovação na página de pagamento.';

  @override
  String get billingChangeTerms =>
      'Ao finalizar a compra, confira o valor final, eventuais ajustes proporcionais e quando a mudança entra em vigor.';

  @override
  String get billingCancelTerms =>
      'Desative a renovação automática onde contratou a assinatura. Seu plano pago vale até o fim do ciclo atual. Depois, passam a valer os limites do plano gratuito.';

  @override
  String get billingManageTerms =>
      'Gerencie a renovação, atualize a forma de pagamento ou veja as faturas onde você fez a assinatura.';

  @override
  String get billingManageOnOtherDevice =>
      'Gerencie seu plano no OpenPlayX pelo celular ou computador.';

  @override
  String get billingManageAppleTv =>
      'Na Apple TV, abra Ajustes, acesse sua conta e selecione Assinaturas.';

  @override
  String get billingTitle => 'Assinatura';

  @override
  String get billingLoginRequired =>
      'Entre e vincule sua conta nas configurações do espaço antes de comprar.';

  @override
  String get billingUnavailable =>
      'As informações da assinatura estão indisponíveis. Tente novamente mais tarde.';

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
      'A loja ou os produtos de assinatura não estão disponíveis neste dispositivo no momento. Tente novamente mais tarde.';

  @override
  String get billingPurchaseFailed =>
      'Não foi possível confirmar a compra. Atualize ou restaure as compras e tente novamente.';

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
      'Já há uma compra em andamento. Conclua-a ou tente novamente mais tarde.';

  @override
  String get billingQuotaExhausted =>
      'Este espaço atingiu o limite de tráfego do Relay. Faça um upgrade ou aguarde o próximo ciclo de cobrança.';

  @override
  String get billingIntro =>
      'Escolha um plano para compartilhar com a família e reproduzir remotamente.';

  @override
  String get billingCurrentPlan => 'Plano atual';

  @override
  String get billingNoSubscription => 'Nenhuma assinatura necessária';

  @override
  String get billingFreeDescription => 'Use o app mesmo sem assinatura.';

  @override
  String get billingChoosePlan => 'Escolha seu plano';

  @override
  String get billingPricePending => 'Preço indisponível';

  @override
  String billingMonthlyTraffic(String amount) {
    return '$amount GB por mês';
  }

  @override
  String billingMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membros da família',
      one: '1 membro da família',
    );
    return '$_temp0';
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
      'O acompanhamento de uso ainda não está disponível. Sua franquia restante aparecerá aqui quando o recurso for ativado.';

  @override
  String get plAudioCdRequired =>
      'Arquivos CDA apontam para faixas de um CD de áudio. Abra a faixa em uma unidade óptica do Windows com o disco original inserido.';

  @override
  String get plProtectedAudioUnsupported =>
      'Este áudio está criptografado. O player não aceita arquivos Audible/AAX protegidos. Selecione um arquivo autorizado sem criptografia.';

  @override
  String get tvSettingsDescription =>
      'Ajuste a reprodução, as legendas, a aparência e o compartilhamento.\nAbra uma configuração para ver mais opções.';

  @override
  String get videoCacheTitle => 'Cache de vídeo';

  @override
  String get videoCacheDescription =>
      'Armazena neste dispositivo índices, trechos assistidos recentemente e trechos pré-carregados. O cache é mantido ao encerrar ou reiniciar o app.';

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
  String get videoCacheAuto => 'Automático (recomendado)';

  @override
  String get videoCacheAutoDescription =>
      'Ajusta-se ao espaço livre do dispositivo. Quando o cache fica cheio, os dados usados há mais tempo são removidos automaticamente.';

  @override
  String get videoCacheFree => 'Espaço livre no dispositivo';

  @override
  String get videoCacheActiveLimit => 'Limite em vigor';

  @override
  String get videoCacheLowSpace =>
      'O dispositivo está com pouco espaço, por isso o cache foi reduzido automaticamente.';

  @override
  String get videoCachePaused =>
      'O dispositivo está com pouco espaço, por isso o cache está em pausa. A reprodução não é afetada.';

  @override
  String get plInfoDynamicRange => 'Faixa dinâmica da fonte';

  @override
  String get plInfoVideoOutput => 'Saída de vídeo';

  @override
  String get plInfoRenderer => 'Renderizador de vídeo';

  @override
  String aiViewOn(String platform) {
    return 'Ver no $platform';
  }

  @override
  String aiViewOnPhone(String platform) {
    return 'Ver no $platform pelo celular';
  }

  @override
  String aiViews(String count) {
    return '$count visualizações';
  }

  @override
  String get aiInLibrary => 'Na sua biblioteca';

  @override
  String get aiJustOpened => 'Aberto agora há pouco';

  @override
  String get aiDownload => 'Baixar';

  @override
  String aiDownloadFrom(String platform) {
    return 'Do $platform';
  }

  @override
  String get aiDownloadQuality => 'Qualidade';

  @override
  String get aiDownloadRecommended =>
      'Recomendada, boa para a maioria das telas';

  @override
  String get aiDownloadSharper => 'Imagem mais nítida, arquivo maior';

  @override
  String get aiDownloadSmall => 'Arquivo pequeno';

  @override
  String get aiDownloadSmallest => 'Menor arquivo';

  @override
  String get aiDownloadNoRoom => 'Grande demais para o serviço de download';

  @override
  String get aiDownloadSubtitles => 'Legendas';

  @override
  String get aiDownloadNoSubtitles => 'Nenhuma';

  @override
  String get aiDownloadSaveTo => 'Salvo em';

  @override
  String aiDownloadInSource(String source) {
    return 'Fonte “$source”';
  }

  @override
  String get aiDownloadServiceDecides => 'Definido pelo serviço de download';

  @override
  String get aiDownloadAfterwards => 'Ao terminar';

  @override
  String get aiDownloadPlaysAfterwards => 'Pode ser reproduzido aqui';

  @override
  String get aiDownloadPlaysIfReachable =>
      'Reproduz quando o app conseguir acessar o arquivo';

  @override
  String get aiDownloadNote =>
      'O serviço de download baixa e guarda o arquivo do lado dele, sem ocupar espaço neste dispositivo.';

  @override
  String get aiDownloadStart => 'Baixar pelo serviço';

  @override
  String aiDownloadStartSize(String size) {
    return 'Baixar pelo serviço · cerca de $size';
  }

  @override
  String get aiDownloadTv => 'Baixar pelo serviço e assistir na TV';

  @override
  String aiDownloadRequest(String title) {
    return 'Baixar “$title”';
  }

  @override
  String aiDownloadRequestQuality(String title, String quality) {
    return 'Baixar “$title” em $quality';
  }

  @override
  String get aiDownloadHandedOver =>
      'O serviço de download já está cuidando disso.';

  @override
  String get aiDownloadQueued => 'Na fila do serviço de download';

  @override
  String get aiDownloadRunning => 'O serviço está baixando';

  @override
  String aiDownloadRunningPercent(String percent) {
    return 'O serviço está baixando: $percent';
  }

  @override
  String get aiDownloadFinishing => 'Quase pronto, montando o arquivo';

  @override
  String aiDownloadSince(String time) {
    return 'Início: $time';
  }

  @override
  String get aiDownloadKeepsGoing =>
      'O download continua no serviço mesmo que você feche o app.';

  @override
  String get aiDownloadCancel => 'Cancelar download';

  @override
  String get aiDownloadCannotCancel =>
      'Para parar, acesse o serviço de download.';

  @override
  String get aiDownloadUnreachable =>
      'O serviço de download não responde. O app tentará de novo em breve.';

  @override
  String get aiDownloadSearching => 'Baixado, procurando o arquivo';

  @override
  String get aiDownloadReady => 'Pronto para reproduzir';

  @override
  String get aiDownloadMissing =>
      'Baixado, mas ainda não dá para reproduzir aqui';

  @override
  String get aiDownloadMissingHelp =>
      'O arquivo está no serviço de download e em nenhuma das suas fontes. Adicione a pasta dele como fonte para reproduzi-lo aqui.';

  @override
  String get aiDownloadMissingTvHelp =>
      'O arquivo está no serviço de download e em nenhuma das suas fontes. Adicione a pasta dele como fonte no OpenPlayX em um celular ou computador.';

  @override
  String get aiDownloadAddSource => 'Adicionar fonte';

  @override
  String get aiDownloadSearchAgain => 'Procurar de novo';

  @override
  String get aiDownloadFailed => 'Falha no download';

  @override
  String aiDownloadFailedHelp(String platform) {
    return 'O serviço não conseguiu obter o vídeo do $platform. Tente novamente mais tarde.';
  }

  @override
  String get aiDownloadNoSpace => 'O serviço de download está sem espaço';

  @override
  String get aiDownloadNoSpaceHelp =>
      'Escolha uma qualidade menor ou libere espaço no serviço.';

  @override
  String aiDownloadUseQuality(String quality, String size) {
    return 'Usar $quality · cerca de $size';
  }

  @override
  String get aiDownloadOtherQuality => 'Outra qualidade';

  @override
  String get aiDownloadCancelled => 'Cancelado';

  @override
  String get aiDownloadCancelledHelp =>
      'O serviço de download interrompeu a tarefa.';

  @override
  String get aiDownloadInterrupted => 'Interrompido';

  @override
  String get aiDownloadInterruptedHelp =>
      'O serviço foi reiniciado ou removeu este download. Comece de novo.';

  @override
  String get aiDownloadAgain => 'Baixar novamente';

  @override
  String get aiDownloadLive =>
      'O serviço não consegue baixar transmissões ao vivo.';

  @override
  String get aiDownloadPlaylist =>
      'Isto é uma playlist. Escolha um dos vídeos.';

  @override
  String get aiDownloadTooLong =>
      'O vídeo é mais longo do que o serviço permite.';

  @override
  String get aiDownloadTooLarge =>
      'O arquivo é maior do que o serviço permite.';

  @override
  String get aiDownloadUnsupported =>
      'O serviço não é compatível com este vídeo.';

  @override
  String get aiDownloadBusy =>
      'O serviço está cheio. Tente de novo quando um download terminar.';

  @override
  String get aiDownloadServiceGone =>
      'Este serviço de download não está mais conectado.';

  @override
  String get aiDownloadNoService => 'Nenhum serviço de download disponível';

  @override
  String get aiDownloadNoServiceHelp =>
      'Conecte um para baixar vídeos remotamente.';

  @override
  String get aiDownloadNoServiceTvHelp =>
      'Conecte um no OpenPlayX em um celular ou computador para baixar vídeos e assistir na TV.';

  @override
  String get aiDownloadConnect => 'Conectar';

  @override
  String get aiDownloadNeedsAuth =>
      'O serviço de download precisa de autorização';

  @override
  String get aiDownloadNeedsAuthHelp => 'Autorize-o e baixe novamente.';

  @override
  String get aiDownloadAuthorize => 'Autorizar';

  @override
  String get aiDownloadServiceOffline =>
      'Não foi possível acessar o serviço de download';

  @override
  String get aiDownloadServiceOfflineHelp =>
      'Ele pode estar desligado, ou este dispositivo não está na rede dele.';

  @override
  String get aiDownloadTasks => 'Downloads remotos';

  @override
  String get aiDownloadTasksEmpty => 'Ainda não há downloads remotos';

  @override
  String get aiDownloadTasksActive => 'Em andamento';

  @override
  String get aiDownloadTasksEnded => 'Concluídos';

  @override
  String get aiResultPages => 'Fontes';

  @override
  String get aiResultFiles => 'Arquivos nas suas fontes';

  @override
  String get aiResultVideos => 'Vídeos na internet';

  @override
  String aiSourceNoAnswer(String source) {
    return '“$source” não respondeu. Alguns resultados podem estar faltando.';
  }

  @override
  String get aiRetrySource => 'Tentar esta fonte novamente';

  @override
  String get aiWebQuotaReached =>
      'As pesquisas na web de hoje acabaram. Você poderá pesquisar de novo amanhã.';

  @override
  String get aiTryAnother => 'Tente de outro jeito:';

  @override
  String get aiSuggestWeb =>
      'Encontre alguns curtas de código aberto na internet';

  @override
  String aiVersionProgress(int position, int duration) {
    return '$position de $duration min assistidos';
  }

  @override
  String aiToolCallsSummary(int count) {
    return 'Chamadas de ferramentas · $count';
  }

  @override
  String get aiReasoningDetails => 'Raciocínio';

  @override
  String get deviceEnrollmentTitle => 'Configurar este dispositivo';

  @override
  String deviceEnrollmentCount(int used, int limit) {
    return 'Dispositivos: $used/$limit';
  }

  @override
  String get deviceEnrollmentFull =>
      'Seu limite de dispositivos foi atingido. Selecione um dispositivo para desconectar e substituir por este.';

  @override
  String get deviceEnrollmentAvailable =>
      'Você pode continuar neste dispositivo ou selecionar um dispositivo antigo para substituir.';

  @override
  String get deviceEnrollmentReplace =>
      'Substituir dispositivo selecionado e continuar';

  @override
  String get deviceEnrollmentContinue => 'Continuar neste dispositivo';

  @override
  String get deviceEnrollmentConfirm =>
      'O dispositivo selecionado será desconectado e perderá o acesso. O histórico de reprodução dele será mantido, e este dispositivo usará o grupo de visualização dele.';

  @override
  String get deviceEnrollmentAuthRequired =>
      'Entre novamente com uma conta de administrador do espaço para gerenciar dispositivos.';

  @override
  String get deviceEnrollmentRefresh => 'Atualizar dispositivos';

  @override
  String get spaceAutomaticSync => 'A sincronização automática está ativada';

  @override
  String get spaceAutomaticSyncHint =>
      'As alterações são sincronizadas automaticamente em segundo plano.';

  @override
  String get spaceSyncWaiting => 'Aguardando sincronização';

  @override
  String get spaceSyncWorking => 'Sincronizando';

  @override
  String get pairingDeviceHeading => 'Adicionar um dispositivo para assistir';

  @override
  String get pairingDevicePrepare =>
      'No novo dispositivo, escolha Entrar em um espaço existente e mantenha o código QR na tela.';

  @override
  String get pairingDeviceReview =>
      'Confira o nome do dispositivo e escolha o grupo de visualização. Ele só entra depois que você confirmar.';

  @override
  String get pairingConnectorHeading => 'Conecte seus serviços de mídia';

  @override
  String get pairingConnectorPrepare =>
      'No gerenciador do Connector, abra Configurações → Vinculação ao espaço → Criar código de pareamento. Mantenha o código na tela.';

  @override
  String get pairingConnectorReview =>
      'Confira o nome do Connector antes de confirmar. Depois disso, os serviços de mídia publicados por ele ficarão disponíveis neste espaço.';

  @override
  String get pairingPrepare => 'Prepare o outro dispositivo';

  @override
  String get pairingConfirm => 'Revise antes de confirmar';

  @override
  String get pairingManual => 'Digitar código de pareamento';

  @override
  String get pairingCodeHint =>
      'Digite o código de 10 caracteres exibido no outro dispositivo ou cole o link de pareamento dele. O outro dispositivo mostra por quanto tempo o código é válido; se expirar, gere um novo código lá.';

  @override
  String get pairingReview => 'Próximo: revisar os detalhes';

  @override
  String get pairingScanHint =>
      'Escaneie o código QR exibido no outro dispositivo. Você revisará os detalhes antes de qualquer coisa ser adicionada.';

  @override
  String get billingPrivacyPolicy => 'Política de Privacidade';

  @override
  String get billingTermsOfUse => 'Termos de Uso';

  @override
  String get accountDeleteTitle => 'Excluir conta';

  @override
  String get accountDeleteDescription =>
      'Exclua permanentemente sua conta e saia de todos os dispositivos.';

  @override
  String get accountDeleteConfirmBody =>
      'Sua conta do OpenPlayX será excluída permanentemente e desconectada de todos os dispositivos. Se houver uma assinatura ativa, cancele-a separadamente na App Store, no Google Play ou no site onde você a contratou.';

  @override
  String get accountDeleteConfirmAction => 'Excluir permanentemente';

  @override
  String get accountDeleteSignInAgain =>
      'Para proteger sua conta, entre nela novamente. Ela será excluída logo após o login.';

  @override
  String get spacePasswordTitle => 'Senha do espaço';

  @override
  String get spacePasswordSetup => 'Definir senha do espaço';

  @override
  String get spacePasswordUnlock => 'Desbloquear espaço';

  @override
  String get spacePasswordChange => 'Alterar senha do espaço';

  @override
  String get spacePasswordHint =>
      'Opcional. Use pelo menos 12 caracteres para desbloquear, em novos dispositivos, as credenciais de serviço salvas compatíveis. A senha do espaço não é enviada ao servidor.';

  @override
  String get spacePasswordUnlockHint =>
      'Digite a senha do espaço uma vez para desbloquear as senhas de serviço salvas neste dispositivo.';

  @override
  String get spacePasswordConfirm => 'Confirmar senha do espaço';

  @override
  String get spacePasswordPrevious => 'Senha atual do espaço';

  @override
  String get spacePasswordInvalid =>
      'A senha está incorreta ou o backup criptografado mudou. Tente novamente.';

  @override
  String get spacePasswordLength =>
      'Use pelo menos 12 caracteres e no máximo 1.024 bytes (UTF-8).';

  @override
  String get spacePasswordMismatch => 'As senhas não coincidem.';

  @override
  String get spacePasswordForgot => 'Esqueci a senha do espaço';

  @override
  String get spacePasswordReset => 'Redefinir senha do espaço';

  @override
  String get spacePasswordResetWarning =>
      'A redefinição substitui a chave de criptografia. Será necessário inserir novamente as credenciais de serviço criptografadas salvas; a biblioteca e o histórico de reprodução são mantidos. Você precisa entrar novamente na conta de e-mail vinculada.';

  @override
  String get spacePasswordLegacyMissing =>
      'Este dispositivo não tem a chave de criptografia atual. Obtenha o acesso em um dispositivo que já a tenha ou redefina com sua conta de e-mail vinculada e insira as credenciais de serviço novamente.';

  @override
  String get spacePasswordFailed =>
      'Verifique a conexão e tente novamente. Se outro dispositivo alterou a senha, reabra esta página.';

  @override
  String get spacePasswordRemember =>
      'Guarde esta senha. Não há uma chave de recuperação separada. Se nenhum dispositivo conseguir desbloquear o espaço, uma conta de e-mail vinculada poderá redefini-la, mas será preciso inserir novamente as credenciais de serviço salvas.';

  @override
  String get spacePasswordSpaceId => 'ID do espaço';

  @override
  String get spacePasswordRecoverHint =>
      'Se você vinculou um e-mail, entre com ele. Caso contrário, insira o ID e a senha do espaço. Encontre o ID nas configurações do espaço.';

  @override
  String get spacePasswordLegacyRecovery => 'Chave de recuperação antiga';

  @override
  String get spacePasswordSkip => 'Agora não';

  @override
  String get spacePasswordSkipHint =>
      'Novos dispositivos precisam da senha ou do token de cada serviço. Este dispositivo pode memorizá-los.';

  @override
  String get extLocalToken => 'Token neste dispositivo';

  @override
  String get extLocalTokenHint =>
      'Este token fica neste dispositivo. Você pode usar o serviço sem a senha do espaço.';

  @override
  String get spacePasswordAnonymousSkipHint =>
      'Sem um e-mail vinculado ou uma senha do espaço, se você perder todos os dispositivos conectados, não será possível recuperar este espaço. Você pode vincular um e-mail depois, nas configurações do espaço.';

  @override
  String get sourceAuthentication => 'Autenticação';

  @override
  String get sourceAccountAndPassword => 'Usuário e senha';

  @override
  String sourceReuseSignInTitle(String host) {
    return 'Usar o login salvo em $host?';
  }

  @override
  String get sourceReuseSignInHelp =>
      'O endereço aponta para outro host ou o modo de conexão mudou. Se ainda for o seu próprio servidor, mantenha o login atual. Se não tiver certeza, digite a senha novamente.';

  @override
  String get sourceReuseSignInUse => 'Manter o login';

  @override
  String get sourceReuseSignInAgain => 'Digitar a senha';

  @override
  String get errPasswordForNewAddress =>
      'Nenhum login salvo funciona neste endereço. Digite a senha e conecte-se.';

  @override
  String get sourceGuestAccess => 'Acesso de convidado';

  @override
  String get sourceAddressDnsFailed =>
      'Não foi possível resolver esse nome de host. Confira a grafia ou use o endereço IP do servidor.';

  @override
  String get sourceAddressProtocolMismatch =>
      'Este endereço não respondeu como a fonte selecionada. Confira o endereço e a porta.';

  @override
  String get sourceSftpFingerprint =>
      'Impressão digital da chave de host SSH (opcional)';

  @override
  String get sourceSftpFingerprintInvalid =>
      'Informe uma impressão digital SHA256 da chave de host no formato OpenSSH.';

  @override
  String get sourceSftpFingerprintMismatch =>
      'A chave de host SSH não corresponde à impressão digital configurada. Verifique a identidade do servidor.';

  @override
  String get flowNext => 'Continuar';

  @override
  String get flowDetails => 'Saiba mais';

  @override
  String get flowEmailTitle => 'Qual é o seu e-mail?';

  @override
  String get flowEmailHint => 'Enviaremos um código de verificação por e-mail.';

  @override
  String get flowCodeTitle => 'Verifique seu e-mail';

  @override
  String get flowAccountTitle => 'Crie uma senha de login';

  @override
  String get flowAccountHint =>
      'Mínimo de 12 caracteres, para entrar na sua conta.';

  @override
  String get flowSyncTitle => 'Sincronizar as senhas dos seus serviços?';

  @override
  String get flowSyncHint =>
      'Usada para recuperar este espaço e desbloquear as credenciais de serviço salvas em novos dispositivos. É diferente da senha de login do e-mail.';

  @override
  String get flowEnableSync => 'Ativar sincronização de senhas';

  @override
  String get flowNewTitle => 'Crie uma senha do espaço';

  @override
  String get flowNewHint =>
      'Pelo menos 12 caracteres. Usada para recuperar o espaço em novos dispositivos; é diferente da senha de login do e-mail.';

  @override
  String get flowConfirmTitle => 'Digite mais uma vez';

  @override
  String get flowConfirmHint => 'Digite novamente a nova senha do espaço.';

  @override
  String get flowUnlockTitle => 'Desbloquear senhas de serviço salvas';

  @override
  String get flowUnlockHint =>
      'Só é preciso desbloquear uma vez neste dispositivo.';

  @override
  String get flowCurrentTitle => 'Digite a senha atual do espaço';

  @override
  String get flowCurrentHint => 'Confirme-a e depois crie uma nova senha.';

  @override
  String get flowResetTitle => 'Recomeçar a sincronização de senhas?';

  @override
  String get flowResetHint =>
      'Você precisará inserir as senhas dos serviços novamente. Sua biblioteca e seu histórico de reprodução serão mantidos.';

  @override
  String get flowResetContinue => 'Continuar para verificar a conta';

  @override
  String get flowResetVerify => 'Verifique sua conta de e-mail';

  @override
  String get flowResetVerifyHint => 'Digite a senha de login da sua conta.';

  @override
  String get flowSpaceIdTitle => 'Insira o ID do espaço';

  @override
  String get flowSpaceIdHint =>
      'Você o encontra nas configurações do espaço no dispositivo original.';

  @override
  String get flowPasswordSaved => 'Sincronização de senhas ativada';

  @override
  String get flowPasswordChanged => 'Senha do espaço alterada';

  @override
  String get flowPasswordReset => 'Senha do espaço redefinida';

  @override
  String get flowPasswordUnlocked => 'Este dispositivo está desbloqueado';

  @override
  String get flowAnonymousWarning =>
      'Se você pular a senha, mantenha um dispositivo conectado ao espaço. Sem e-mail nem senha, se perder todos os dispositivos, não será possível recuperar este espaço.';

  @override
  String get flowNotNow => 'Agora não';

  @override
  String flowStep(int current, int total) {
    return 'Etapa $current de $total';
  }

  @override
  String get flowSyncOff => 'Sincronização de senhas desativada';

  @override
  String get flowSyncOn => 'Sincronização de senhas ativada';

  @override
  String get flowDeviceLocked => 'Desbloquear neste dispositivo';

  @override
  String get spaceHomeIdentity => 'Meu espaço';

  @override
  String get spaceHomeDaily => 'Usar nos seus dispositivos';

  @override
  String get spaceHomeManage => 'Gerenciar seu espaço';

  @override
  String get spaceHomeDevicesHint => 'Ver dispositivos neste espaço';

  @override
  String get spaceHomeMediaHint =>
      'Escolha fontes de mídia para compartilhar e navegue pela mídia compartilhada';

  @override
  String get spaceHomeRemoteHint =>
      'Gerencie Connectors residenciais, serviços compartilhados e uso do Relay';

  @override
  String get spaceHomeAccountHint => 'Gerenciar e-mail e login';

  @override
  String get spaceRemotePurpose =>
      'Acesse os serviços de casa quando estiver fora';

  @override
  String get spaceRemoteHint =>
      'Vincule o Connector de casa e use os serviços que ele publica.';

  @override
  String get spaceConnectorMeaning =>
      'O Connector se conecta aos serviços da sua casa';

  @override
  String get spaceConnectorMeaningHint =>
      'Conecta serviços domésticos como o seu NAS a este espaço.';

  @override
  String get spaceRelayMeaning => 'O Relay fornece o caminho remoto';

  @override
  String get spaceRelayMeaningHint =>
      'Encaminha as conexões entre o app e o Connector; o nó é selecionado automaticamente.';

  @override
  String get spaceRemoteEmpty => 'Nenhum dispositivo doméstico conectado ainda';

  @override
  String get spaceRemoteEmptyHint =>
      'Siga os passos abaixo para instalar e vincular o Connector em um computador ou NAS da sua casa.';

  @override
  String get spaceDiagramPhone => 'Seu celular';

  @override
  String get spaceDiagramForward => 'Encaminhamento remoto';

  @override
  String get spaceDiagramHome => 'Em casa';

  @override
  String get spaceDiagramConnect => 'Conecta serviços';

  @override
  String get spaceDiagramServices => 'Serviços da casa';

  @override
  String get spaceDiagramAutomatic =>
      'O nó Relay é selecionado automaticamente';

  @override
  String get spaceDiagramAccessible =>
      'Acesso remoto: o app do celular se conecta pelo Relay ao Connector da sua casa para acessar arquivos ou usar serviços de download. O nó Relay é selecionado automaticamente.';

  @override
  String get spaceDiagramExamples => 'Arquivos / Mídia / Downloads';

  @override
  String get spaceConnectorDownload => 'Baixar e instalar o Connector';

  @override
  String get spaceConnectorDownloadStep => '1. Baixe e instale o Connector';

  @override
  String get spaceConnectorBindStep => '2. Vincule a este espaço';

  @override
  String get spaceConnectorDownloadFailed =>
      'Não foi possível abrir a página de download. Tente novamente.';

  @override
  String get spaceConnectorAdd => 'Adicionar Connector';

  @override
  String get spaceAddDeviceHint =>
      'Escaneie o código QR exibido no novo dispositivo.';

  @override
  String get spaceReviewDevice => 'Revisar dispositivo';

  @override
  String get spaceDeviceGroupQuestion =>
      'Qual grupo este dispositivo deve usar?';

  @override
  String get spaceDeviceNewGroup => 'Criar um grupo de visualização';

  @override
  String get spaceDeviceConfirm => 'Confirmar e adicionar dispositivo';

  @override
  String get spaceDeviceApproved =>
      'Dispositivo aprovado. Ele entrará automaticamente.';

  @override
  String get syncSpaceJoining =>
      'Aprovação recebida. Configurando este dispositivo…';

  @override
  String get spacePairingUnavailable =>
      'Esta solicitação não está mais disponível. Gere um novo código no novo dispositivo.';

  @override
  String get spacePairingKeyMismatch =>
      'O código QR não corresponde à solicitação. Gere um novo código no novo dispositivo.';

  @override
  String get spaceRemoteStatusUnavailable =>
      'Não foi possível carregar o status do Connector';

  @override
  String get spaceRemoteNoPublishedServices => 'Nenhum serviço ativo';

  @override
  String get spaceRemoteServicesPublished => 'Serviços da casa publicados';

  @override
  String get spaceRemotePublishedHint =>
      'Teste um serviço publicado a partir de outra rede para verificar o acesso remoto.';

  @override
  String get spaceRemoteSetupTitle => 'Configurar um Connector';

  @override
  String get spaceRemoteInstallStepHint =>
      'Instale e inicie o Connector em um dispositivo que fique sempre ligado em casa.';

  @override
  String get spaceRemoteBindStepHint =>
      'Escaneie o código QR ou digite o código de pareamento exibido pelo Connector.';

  @override
  String get spaceRemotePublishStep => '3. Publique um serviço';

  @override
  String get spaceRemotePublishStepHint =>
      'No gerenciador do Connector, adicione e ative os serviços que deseja compartilhar. Depois, atualize esta página.';

  @override
  String get spaceRemoteHowItWorks => 'Como funciona o acesso remoto';

  @override
  String get spaceRemoteMediaAccess => 'Acesso à mídia';

  @override
  String get spaceRemoteMediaAccessHint =>
      'Reproduza a partir da biblioteca normalmente. O OpenPlayX usa uma conexão direta quando disponível e, quando necessário, o Relay para as fontes publicadas.';

  @override
  String get spaceRemoteServiceAccess => 'Acesso a API / MCP';

  @override
  String get spaceRemoteServiceAccessHint =>
      'Abra um serviço MCP publicado em Configurações → Plugins → Extensões MCP para verificar a conexão.';

  @override
  String get spaceRemoteOtherServices => 'Outros serviços publicados';

  @override
  String get spaceRemoteConnectorStatus => 'Status do Connector';

  @override
  String get spaceRemoteNoRelayReport =>
      'Nenhuma conexão com o Relay informada ainda.';

  @override
  String spaceRemoteLastRelayReport(String time) {
    return 'Último relatório do Relay: $time';
  }

  @override
  String get diagTitle => 'Diagnóstico';

  @override
  String get diagHealth => 'Integridade do sistema';

  @override
  String get diagChecking => 'Verificando…';

  @override
  String diagIssues(int count) {
    return 'Itens que requerem atenção: $count';
  }

  @override
  String get diagNoIssues => 'Nenhum problema nos itens verificados';

  @override
  String get diagNoVerifiedIssues => 'Aguardando resultados verificados';

  @override
  String diagLastChecked(String time) {
    return 'Verificado: $time';
  }

  @override
  String diagLastSync(String time) {
    return 'Última tentativa de sincronização: $time';
  }

  @override
  String get diagPlaybackIssue => 'Reprodução e acesso';

  @override
  String get diagSources => 'Fontes de mídia';

  @override
  String get diagSync => 'Sincronização do espaço';

  @override
  String get diagPlayerStorage => 'Player e armazenamento';

  @override
  String get diagExternal => 'IA e serviços externos';

  @override
  String get diagHealthy => 'Normal';

  @override
  String get diagAttention => 'Requer atenção';

  @override
  String get diagUnavailable => 'Indisponível';

  @override
  String get diagUnconfigured => 'Não configurado';

  @override
  String get diagUnknown => 'Desconhecido';

  @override
  String get diagRecorded =>
      'Com base no status mais recente disponível para este dispositivo.';

  @override
  String get diagUnchecked => 'O status mais recente não foi verificado.';

  @override
  String get diagTimeout =>
      'A verificação expirou. Tente novamente ou revise as configurações da conexão.';

  @override
  String get diagCheckFailed =>
      'A verificação não conseguiu confirmar a causa.';

  @override
  String get diagAccessDenied =>
      'O acesso foi negado. Revise as permissões da fonte ou entre novamente.';

  @override
  String get diagFileMissing => 'A mídia solicitada não foi encontrada.';

  @override
  String get diagNoRoute => 'A rota de conexão solicitada não está disponível.';

  @override
  String get diagSyncPending =>
      'Este dispositivo tem alterações aguardando sincronização.';

  @override
  String get diagSyncFailed => 'A última sincronização relatou um problema.';

  @override
  String get diagSpaceKey =>
      'Desbloqueie o espaço neste dispositivo para sincronizar dados protegidos.';

  @override
  String get diagProfile =>
      'Não foi possível carregar o perfil do Relay ou ele expirou.';

  @override
  String get diagRelayConfigured =>
      'Há uma rota do Relay configurada. A conectividade atual não foi verificada.';

  @override
  String get diagPaymentIssue =>
      'A assinatura informou um problema de pagamento.';

  @override
  String get diagLowDisk =>
      'O dispositivo está com pouco espaço de armazenamento disponível.';

  @override
  String get diagUnknownDisk =>
      'A reprodução é compatível. Não foi possível obter a capacidade de armazenamento deste dispositivo.';

  @override
  String get diagUnsupportedPlayer =>
      'Este dispositivo não tem um mecanismo de reprodução compatível.';

  @override
  String get diagFolderReachable =>
      'A pasta da fonte foi listada com sucesso usando seu acesso atual.';

  @override
  String diagConfiguredCount(int count) {
    return 'Configurados: $count';
  }

  @override
  String diagPending(int count) {
    return 'Alterações pendentes: $count';
  }

  @override
  String diagDisk(String amount) {
    return 'Disponível neste dispositivo: $amount GB';
  }

  @override
  String diagQuota(String amount) {
    return 'Franquia restante do Relay: $amount GB';
  }

  @override
  String get diagSourceHint =>
      'A verificação de pastas está disponível para fontes diretas compatíveis. Fontes remotas e na nuvem usam o último status registrado.';

  @override
  String get diagCheckFolder => 'Verificar';

  @override
  String get diagRetrySync => 'Tentar sincronizar novamente';

  @override
  String get diagOpenSettings => 'Abrir configurações relacionadas';

  @override
  String get diagTechnical => 'Detalhes técnicos';

  @override
  String get diagReport => 'Relatório e comentários';

  @override
  String get diagReportHint =>
      'Visualize, copie ou anexe um relatório de diagnóstico.';

  @override
  String get diagReportPreview => 'Visualizar relatório';

  @override
  String get diagPrivacy =>
      'O relatório inclui os resultados e os horários das verificações. Ele não inclui nomes de fontes, caminhos, endereços, credenciais nem conteúdo de mídia.';

  @override
  String get diagEnvironment =>
      'Incluir versões do app e do sistema operacional';

  @override
  String get diagSaveReport => 'Salvar relatório JSON';

  @override
  String get diagExportFailed =>
      'Não foi possível exportar o relatório. Tente novamente.';

  @override
  String get diagFeedbackPrivacy =>
      'O OpenPlayX envia sua mensagem e o relatório selecionado quando você toca em Enviar. Não inclua dados pessoais na mensagem.';

  @override
  String get diagReproSteps => 'Etapas para reproduzir o problema (opcional)';

  @override
  String get diagAttach => 'Anexar relatório de diagnóstico';

  @override
  String diagLastObserved(String time) {
    return 'Último relatório do Relay: $time';
  }

  @override
  String get diagConnectorReported =>
      'Um Connector informou um nó Relay. A conectividade atual não foi verificada.';

  @override
  String get diagRecheckMedia => 'Verificar esta mídia novamente';

  @override
  String get diagRetryPlayback => 'Voltar e tentar reproduzir novamente';

  @override
  String get diagMediaAccess => 'Acesso ao arquivo';

  @override
  String get diagDirectPath => 'Caminho direto';

  @override
  String get diagRelayPath => 'Caminho do Relay';

  @override
  String get diagDecoder => 'Decodificação';

  @override
  String get diagFileReachable =>
      'A fonte listou este item ou o dispositivo abriu o arquivo local.';

  @override
  String get diagDirectReachable =>
      'O endpoint direto respondeu com a identidade pareada.';

  @override
  String get diagDirectUnavailable =>
      'Não foi possível verificar o endpoint direto a partir deste dispositivo.';

  @override
  String get diagRelayEntryReachable =>
      'A entrada do Relay passou na verificação TLS. O acesso à mídia ainda precisa ser verificado.';

  @override
  String get diagRelayEntryUnavailable =>
      'Não foi possível acessar ou verificar a entrada do Relay.';

  @override
  String get diagConnectorRecent =>
      'O Connector informou recentemente o nó Relay que usa.';

  @override
  String get diagConnectorStale =>
      'Um Connector não informa o nó Relay há algum tempo. Verifique o servidor se a reprodução for afetada.';

  @override
  String get diagSyncConflict =>
      'Uma alteração de configuração está em conflito com outra. Revise-a em Sincronização do espaço.';

  @override
  String get diagCodecUnverified =>
      'A compatibilidade do codec só pode ser verificada abrindo a mídia no player.';

  @override
  String get diagCompatibilityTried =>
      'O player já tentou usar um segundo mecanismo de decodificação.';

  @override
  String get diagProtectedMedia =>
      'Esta mídia requer um disco de áudio ou usa uma proteção contra cópia não compatível.';

  @override
  String get diagExternalVerified =>
      'A lista de modelos ou de ferramentas confirmou o recurso configurado.';

  @override
  String get diagExternalIncompatible =>
      'O serviço respondeu, mas a lista de modelos ou de ferramentas não corresponde à configuração.';

  @override
  String get diagNetworkUnavailable =>
      'Não foi possível acessar a fonte pela conexão atual.';

  @override
  String get diagCodecs => 'Codecs detectados';

  @override
  String get diagCodecIdentified =>
      'Os metadados do arquivo identificaram estes codecs. O mecanismo de reprodução ainda precisa confirmar a decodificação.';

  @override
  String get remotePlatformForgotPassword => 'Esqueceu a senha?';

  @override
  String get remotePlatformForgotPasswordHelp =>
      'Ainda não é possível redefinir a senha no app. Se você vinculou o Google ou a Apple, entre com esse serviço. Para recuperar um espaço, você também pode entrar usando outro dispositivo ou usar a senha do espaço ou a chave de recuperação.';

  @override
  String get remotePlatformEmailAlreadyRegistered =>
      'Este e-mail já está cadastrado. Você pode entrar diretamente.';

  @override
  String get remotePlatformSwitchToLogin => 'Ir para o login';

  @override
  String get syncFailureUnavailable =>
      'Não foi possível acessar o serviço de sincronização no momento. Verifique a rede e tente novamente. Os dados em cache foram mantidos neste dispositivo.';

  @override
  String get syncFailureNetwork =>
      'A conexão de rede falhou durante a sincronização. Verifique a rede e tente novamente.';

  @override
  String get syncFailureStorageFull =>
      'O armazenamento deste espaço está cheio, então novas alterações não podem ser sincronizadas por enquanto. Elas ficam salvas neste dispositivo e serão sincronizadas automaticamente quando houver capacidade.';

  @override
  String get syncFailureAuth =>
      'Sua sessão de sincronização expirou ou precisa de verificação. Entre novamente ou verifique este dispositivo outra vez.';

  @override
  String get syncContinueLocal => 'Continuar com mídia local / em cache';

  @override
  String get spaceNotJoinedStatus => 'Fora de um espaço';

  @override
  String get pairingApproveAdminRequired =>
      'Somente um administrador do espaço pode adicionar dispositivos. Aprove em um dispositivo administrador ou peça ajuda ao administrador do espaço.';

  @override
  String get pairingScanUnsupportedTv =>
      'A leitura de código QR não está disponível em TVs. Digite o código de pareamento manualmente abaixo.';

  @override
  String get pairingScanUnsupportedPlatform =>
      'A leitura de código QR não é compatível com esta plataforma. Digite o código de pareamento manualmente abaixo.';

  @override
  String get pairingScanErrorPermission =>
      'A permissão da câmera foi negada. Permita o acesso à câmera nas configurações do sistema, use “Escanear código QR das fotos” abaixo ou volte para digitar o código de pareamento manualmente.';

  @override
  String get pairingScanErrorUnsupported =>
      'Nenhuma câmera utilizável foi detectada neste dispositivo ou simulador. Use “Escanear código QR das fotos” abaixo ou volte para digitar o código de pareamento manualmente.';

  @override
  String get pairingScanBackToManual =>
      'Voltar para digitar o código manualmente';

  @override
  String get syncCoverageSummaryAutoTitle => 'Sincroniza automaticamente';

  @override
  String get syncCoverageSummaryAutoBody =>
      'Compartilhamentos de rede e servidores de mídia (Jellyfin, Emby, Plex): configurações de conexão, credenciais criptografadas, catálogo da biblioteca e histórico de reprodução dentro do mesmo grupo de visualização.';

  @override
  String get syncCoverageSummaryReloginTitle =>
      'Exige novo login em cada dispositivo';

  @override
  String get syncCoverageSummaryReloginBody =>
      'Os serviços de nuvem sincronizam a configuração da conta e das pastas, mas a autorização de login é feita em cada dispositivo.';

  @override
  String get syncCoverageSummaryLocalTitle => 'Fica somente neste dispositivo';

  @override
  String get syncCoverageSummaryLocalBody =>
      'As pastas e os arquivos locais deste dispositivo nunca são enviados nem sincronizados.';

  @override
  String get syncCoverageDetailsTitle =>
      'Tabela de sincronização completa e detalhes';

  @override
  String get syncSpaceRolesPending => 'Aguardando confirmação da sincronização';

  @override
  String get spaceRemotePlainIntro =>
      'Acesse e assista à biblioteca de mídia da sua casa quando estiver fora. Siga as etapas de configuração abaixo para conectar o servidor da sua casa.';

  @override
  String get spaceRemoteStepDone => 'Concluído';

  @override
  String get spaceRemoteStepPending => 'Pendente';

  @override
  String get spaceRemoteBindDoneHint =>
      'Vinculado a este espaço. Você pode vincular outro Connector, se necessário.';

  @override
  String get removeSource => 'Remover fonte';

  @override
  String removeSourceTitle(String name) {
    return 'Remover a fonte \"$name\"?';
  }

  @override
  String get removeSourceWillClearTitle => 'Removido do OpenPlayX';

  @override
  String get removeSourceWillKeepTitle => 'Seus arquivos continuam seguros';

  @override
  String removeSourceClearConnectionItems(int fileSources) {
    String _temp0 = intl.Intl.pluralLogic(
      fileSources,
      locale: localeName,
      other: 'Conexão, login e registros da biblioteca de $fileSources pastas.',
      one: 'Conexão, login e registros da biblioteca de 1 pasta.',
      zero: 'Conexão e login salvos.',
    );
    return '$_temp0';
  }

  @override
  String removeSourceActiveWorkNote(int playing, int running) {
    return 'Reproduções ($playing) e tarefas ($running) em andamento serão concluídas normalmente.';
  }

  @override
  String removeSourceClearFileSourceItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Registros e progresso de $count itens.',
      one: 'Registro e progresso de 1 item.',
      zero: 'Registros da biblioteca desta pasta.',
    );
    return '$_temp0';
  }

  @override
  String get removeSourceKeepFilesDetail =>
      'Seus arquivos de mídia originais não serão alterados.';

  @override
  String get sourceCommonSection => 'Fontes comuns';

  @override
  String get scopeOverlapTitle => 'Sobreposição de pastas';

  @override
  String scopeOverlapExact(String name, String path) {
    return 'Já adicionada como \"$name\" ($path).';
  }

  @override
  String scopeOverlapCoveredBy(String name, String path) {
    return 'Já incluída na pasta superior \"$name\" ($path).';
  }

  @override
  String scopeOverlapCovers(String name, String path) {
    return 'Contém a subpasta já adicionada \"$name\" ($path).';
  }

  @override
  String scopeOverlapMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mais $count pastas sobrepostas',
      one: 'Mais 1 pasta sobreposta',
    );
    return '$_temp0';
  }

  @override
  String get scopeOverlapReuse => 'Usar a existente';

  @override
  String get scopeOverlapAdjust => 'Ajustar seleção';

  @override
  String get scopeOverlapContinue => 'Importar mesmo assim';

  @override
  String get scanProgressTitle => 'Escaneando pasta';

  @override
  String get scanProgressDoneTitle => 'Varredura concluída';

  @override
  String get scanProgressFailedTitle => 'Falha na varredura';

  @override
  String get scanProgressScanningHint =>
      'Os vídeos aparecem à medida que são encontrados. Você pode começar a navegar agora ou continuar em segundo plano.';

  @override
  String get scanProgressDoneEmptyHint =>
      'Nenhum arquivo de vídeo compatível foi encontrado nesta pasta ainda.';

  @override
  String get scanProgressStartBrowsing => 'Começar a navegar';

  @override
  String get scanProgressContinueInBackground => 'Continuar em segundo plano';

  @override
  String get localChangeFolder => 'Trocar pasta';

  @override
  String get localSelectedFolderLabel => 'Pasta selecionada';

  @override
  String get localFolderPickCancelled =>
      'A seleção de pasta foi cancelada. Toque acima para escolher uma pasta.';

  @override
  String get localFolderPermissionDenied =>
      'A permissão para acessar esta pasta foi negada. Permita o acesso ao armazenamento nas configurações do sistema e tente novamente.';

  @override
  String get localFolderNoVideos =>
      'Nenhum arquivo de vídeo compatível foi encontrado nesta pasta. Você pode escolher outra pasta ou adicionar vídeos mais tarde.';

  @override
  String get cloudSignInHelpOneDrive =>
      'Acesso somente leitura. Escolha a pasta raiz abaixo. Para desconectar totalmente o OneDrive, remova também este app nas permissões da sua conta Microsoft.';

  @override
  String get cloudSignInHelpGoogleDrive =>
      'Acesso somente leitura ao Google Drive. Depois de entrar, escolha a pasta raiz abaixo. Para revogar totalmente o acesso, remova também este app nas permissões da sua Conta do Google.';

  @override
  String get cloudSignInHelpDropbox =>
      'Acesso somente leitura ao Dropbox. Depois de entrar, escolha a pasta raiz abaixo. Para revogar totalmente o acesso, remova também este app nas configurações de apps conectados do Dropbox.';

  @override
  String get cloudDisconnectHelpOneDrive =>
      'Remove esta fonte, os registros dela na biblioteca e o login salvo neste dispositivo. A reprodução em andamento é interrompida; os arquivos na nuvem não são alterados. Para revogar a autorização, remova também este app nas permissões da sua conta Microsoft.';

  @override
  String get cloudDisconnectHelpGoogleDrive =>
      'Remove esta fonte, os registros dela na biblioteca e o login salvo neste dispositivo. A reprodução em andamento é interrompida; os arquivos na nuvem não são alterados. Para revogar a autorização, remova também este app nas permissões da sua Conta do Google.';

  @override
  String get cloudDisconnectHelpDropbox =>
      'Remove esta fonte, os registros dela na biblioteca e o login salvo neste dispositivo. A reprodução em andamento é interrompida; os arquivos na nuvem não são alterados. Para revogar a autorização, remova também este app nas configurações de apps conectados do Dropbox.';

  @override
  String get cloudAuthStatusUnauthorized => 'Não autorizado';

  @override
  String get cloudAuthStatusAuthorizing => 'Autorizando…';

  @override
  String get cloudAuthStatusAuthorized => 'Autorizado';

  @override
  String get cloudAuthStatusExpired => 'Expirada ou revogada';

  @override
  String get cloudReauthorizeAction => 'Autorizar novamente';

  @override
  String cloudAuthorizedAccount(String account) {
    return 'Conta: $account';
  }

  @override
  String get cloudFolderSelectPrompt =>
      'Autorização concluída. Selecione uma pasta abaixo para limitar o acesso ou salve agora para usar todos os arquivos.';

  @override
  String get cloudUseAllFiles => 'Usar todos os arquivos (raiz)';

  @override
  String get webdavPresetRequiredAccountHelp =>
      'Obrigatório. Insira a conta deste serviço WebDAV.';

  @override
  String get webdavPresetRequiredPasswordHelp =>
      'Obrigatório. Insira a senha de app do WebDAV.';

  @override
  String webdavPresetUrlExample(String url) {
    return 'Exemplo de URL: $url';
  }

  @override
  String get webdavPresetCredentialsRequired =>
      'Insira o nome de usuário e a senha do WebDAV.';

  @override
  String get s3AccessModeLabel => 'Modo de acesso';

  @override
  String get s3ModeCredentials => 'Credenciais';

  @override
  String get s3ModePublic => 'Acesso público';

  @override
  String get s3ModeCredentialsHelp =>
      'Requer o ID da chave de acesso e a chave de acesso secreta para assinar as solicitações.';

  @override
  String get s3ModePublicHelp =>
      'Para buckets de leitura pública. Nenhuma chave de acesso é necessária nem enviada.';

  @override
  String get s3AccessKeyHelp =>
      'Obrigatório. Identifica sua conta S3 ou seu usuário IAM.';

  @override
  String get s3SecretKeyHelp =>
      'Chave de acesso privada usada para assinar solicitações (obrigatória).';

  @override
  String get s3AccessKeyRequired => 'Insira o ID da chave de acesso.';

  @override
  String get s3SecretKeyRequired => 'Insira a chave de acesso secreta.';

  @override
  String get plexSignedInAccount => 'Conta Plex conectada';

  @override
  String get plexConnectDisabledSignIn =>
      'Entre primeiro na sua conta Plex para poder conectar.';

  @override
  String get plexConnectDisabledSelectServer =>
      'Selecione um servidor Plex acima para poder conectar.';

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
      'Entre novamente nesta fonte ou verifique suas permissões de acesso ao arquivo.';

  @override
  String get plErrorNotFoundTitle => 'Arquivo não encontrado';

  @override
  String get plErrorNotFoundHint =>
      'O arquivo pode ter sido movido, renomeado ou excluído. Volte para escolher outra fonte.';

  @override
  String get plErrorFormatTitle => 'Formato ou codec não compatível';

  @override
  String get plErrorFormatHint =>
      'Este player não conseguiu decodificar o formato do vídeo. Tente outra versão ou execute o diagnóstico.';

  @override
  String get plErrorFallbackHint =>
      'Tente reproduzir novamente, volte aos detalhes para trocar de fonte ou execute o diagnóstico.';

  @override
  String get plErrorBackToDetail => 'Voltar aos detalhes';

  @override
  String get extVideoSearchEntry => 'Pesquisa de vídeos externos';

  @override
  String get extDownloadTasksTitle => 'Tarefas de download de vídeo';

  @override
  String get extDownloadTasksEmpty =>
      'Ainda não há tarefas de download de vídeo.';

  @override
  String get extCreateDownloadTask => 'Criar tarefa de download';

  @override
  String get extTransferAwaitingPath =>
      'Transferência concluída, aguardando um caminho acessível';

  @override
  String get extTransferPlayNow => 'Reproduzir agora';

  @override
  String get extTransferAddToLibrary => 'Adicionar à biblioteca';

  @override
  String get extTransferViewDetails => 'Detalhes';

  @override
  String get extTransferTargetSource => 'Fonte de destino';

  @override
  String get extTransferTargetFolder => 'Pasta de destino';

  @override
  String extTransferLeftover(String path) {
    return 'Um arquivo incompleto ficou no servidor: $path';
  }

  @override
  String get aiStageConnecting => 'Conectando';

  @override
  String get aiStageDownloading => 'Baixando';

  @override
  String get aiStageWriting => 'Gravando';

  @override
  String get aiStageComplete => 'Concluído';

  @override
  String get assistantAdvancedSettingsHint =>
      'O modelo de conversa e a transcrição de voz são configurados de forma independente.';

  @override
  String get advancedModeCloud => 'Atual: serviço na nuvem';

  @override
  String advancedModeCustom(String model) {
    return 'Atual: API personalizada · $model';
  }

  @override
  String get aiTabCustomApi => 'API personalizada';

  @override
  String get aiEnableCustomApi => 'Ativar API personalizada';

  @override
  String get aiSettingsApplied => 'Salvo e ativo.';

  @override
  String get statusBuiltInSupported => 'Integrado';

  @override
  String get statusInstanceConfigured => 'Conexão configurada';

  @override
  String get statusNoInstanceConfigured => 'Nenhuma conexão';

  @override
  String get statusCurrentlyAvailable => 'Disponível agora';

  @override
  String get plgLocalModelNotInstalled => 'Modelo local não instalado';

  @override
  String get plgInstallOrConfigure => 'Instalar / configurar';

  @override
  String get asrProtocolOpenAiHint =>
      'Preencha a URL do serviço e o modelo. Usa /audio/transcriptions. O token de acesso é opcional para servidores próprios.';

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
  String get asrServiceTestTimeout =>
      'A conexão excedeu o tempo limite. Tente novamente mais tarde.';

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
  String get tmdbGoogleSignIn => '1. Entre no TMDB com o Google';

  @override
  String get tmdbGoogleSignInHint =>
      'Faça login no navegador e volte para cá. Pule esta etapa se já estiver conectado.';

  @override
  String get tmdbRequestToken => '2. Solicite e copie o token';

  @override
  String get tmdbRequestTokenHint =>
      'Abra as configurações de API do TMDB e copie o API Read Access Token assim que estiver disponível.';

  @override
  String get tmdbPasteToken => '3. Cole e verifique o token';

  @override
  String get tmdbPasteTokenHint =>
      'Cole-o no campo Token de leitura do TMDB acima e selecione Verificar e salvar.';

  @override
  String get tmdbTabCustomToken => 'Token personalizado (direto)';

  @override
  String get tmdbEnableCustomToken => 'Ativar token personalizado';

  @override
  String get followSystemOrientationDescription =>
      'Quando desativada, a reprodução mantém a orientação atual da tela, sem girar automaticamente. Ainda é possível girar manualmente no player. A alteração vale imediatamente (o giro manual é mantido durante a reprodução atual).';

  @override
  String get videoCacheEmptyHint => 'O cache de vídeo está vazio.';

  @override
  String videoCacheClearedDetail(String freed, String remaining) {
    return 'Espaço liberado: $freed. Espaço ainda em uso: $remaining.';
  }

  @override
  String get subtitleDefaultLanguageDescription =>
      'Afeta apenas a seleção automática de legendas, independentemente do idioma do app. A opção “Sistema” segue o idioma do dispositivo. Se não houver correspondência, o app usa a faixa forçada ou padrão. Se nenhuma das duas estiver disponível, as legendas ficam desativadas.';

  @override
  String get subtitleSizePreviewLabel => 'Prévia';

  @override
  String get subtitleSizePreviewSample => 'Prévia de legendas';

  @override
  String get updateAppTitle => 'Atualizações do app';

  @override
  String get updateNotChecked => 'Toque para verificar se há novas versões.';

  @override
  String get userFeedbackContextTitle => 'Contexto de diagnóstico';

  @override
  String get userFeedbackDraftRestored =>
      'Rascunho mantido. Ele será apagado após o envio.';

  @override
  String get diagHealthyWithOthers =>
      'Os itens verificados estão normais; alguns itens não foram verificados ou configurados.';

  @override
  String get diagNoCheckedItems =>
      'Ainda não há itens confirmados como normais; alguns itens não foram verificados ou configurados.';

  @override
  String diagCountHealthy(int count) {
    return 'Normais: $count';
  }

  @override
  String diagCountIssues(int count) {
    return 'Com problemas: $count';
  }

  @override
  String diagCountUnknown(int count) {
    return 'Não verificados: $count';
  }

  @override
  String diagCountUnconfigured(int count) {
    return 'Não configurados: $count';
  }

  @override
  String get diagVerifyAllSources => 'Verificar todas as fontes';

  @override
  String diagVerifyingSourcesProgress(int completed, int total) {
    return 'Verificando $completed/$total…';
  }

  @override
  String get diagExternalServices => 'Serviços externos configurados';

  @override
  String get remotePlatformLoginOrRegister =>
      'Entrar ou criar conta com e-mail';

  @override
  String get remotePlatformNetworkRetry =>
      'Rede indisponível. Verifique a conexão e tente novamente.';

  @override
  String syncSpaceExpiresIn(String remaining) {
    return 'O código expira em $remaining. Nenhum dado é compartilhado até que um dispositivo do espaço aprove.';
  }

  @override
  String get syncSpaceExpiresFallback =>
      'Este código de pareamento tem validade limitada. Nenhum dado é compartilhado até que um dispositivo do espaço aprove.';

  @override
  String get welcomeSyncRecoveryTitle => 'Retomar a sincronização do espaço';

  @override
  String get welcomeSyncRecoveryAction =>
      'Tentar recuperar a sincronização novamente';

  @override
  String get spacePasswordSpaceIdRequired => 'Insira o ID do espaço.';

  @override
  String get sourceVerifyAction => 'Verificar';

  @override
  String get sourceRepairAction => 'Corrigir';

  @override
  String get browseFullPathTitle => 'Caminho completo';

  @override
  String get browseViewFullPath => 'Ver caminho completo';

  @override
  String get savedConnectionIndexOnlyHelp =>
      'Selecione uma conexão salva para escolher uma pasta. A varredura apenas cria um índice e não baixa nem modifica seus arquivos.';

  @override
  String scanScopeCurrentTarget(String path) {
    return 'Caminho de destino: $path';
  }

  @override
  String get smbUnsupportedPortInline =>
      'No momento, somente a porta padrão 445 do SMB é aceita. Remova a porta personalizada, por exemplo, 192.168.1.10 ou smb://192.168.1.10/Movies.';

  @override
  String get remoteRelayLastCheck => 'Verificação do status do Relay';

  @override
  String remoteRelayLastCheckedAt(String time) {
    return 'Última verificação: $time';
  }

  @override
  String get remoteRelayNotChecked =>
      'Ainda não verificado. Atualize para verificar o status do Relay.';

  @override
  String get remoteRelayUnconfigured =>
      'O Relay não está configurado para este espaço.';

  @override
  String get remoteRelayCheckFailed =>
      'A verificação falhou. Atualize para tentar novamente.';

  @override
  String billingRelayRemaining(String amount) {
    return '$amount GB restantes';
  }

  @override
  String get homeSyncOfflineLocalEmpty =>
      'A sincronização está indisponível no momento. As configurações do espaço foram mantidas. Você pode abrir um vídeo local para reproduzi-lo.';

  @override
  String get librarySearchNoResultsHint =>
      'Tente outra palavra-chave ou limpe a pesquisa para navegar pela biblioteca.';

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
  String get libraryBrowseSearch => 'Pesquisar';

  @override
  String get libraryBrowseByScore => 'Por nota';

  @override
  String get libraryBrowseByAge => 'Por classificação etária';

  @override
  String get libraryBrowseAllAges => 'Todas as idades';

  @override
  String get librarySearchClear => 'Limpar pesquisa';

  @override
  String get detailPlayFromBeginning => 'Reproduzir do início';

  @override
  String get extDownloadConfirmTitle => 'Confirmar tarefa de download';

  @override
  String get extDownloadTargetVideo => 'Vídeo de destino';

  @override
  String get extDownloadSummary => 'Resumo da tarefa';

  @override
  String get extDownloadSubmit => 'Iniciar download';

  @override
  String get extDownloadCreateFailed =>
      'Não foi possível criar a tarefa de download. Verifique as configurações e tente novamente.';

  @override
  String get extStatusNeedsAuth => 'Autorização necessária';

  @override
  String get extStatusConnectFailed => 'Falha na conexão';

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
      'Ainda não verificado · Toque em Verificar para testar a conexão';

  @override
  String get diagSourceNotVerifiedRemote =>
      'Ainda não verificado · Fontes remotas e na nuvem registram o resultado no próximo acesso';

  @override
  String get diagSourceLastOk =>
      'Último acesso bem-sucedido · Não verificado novamente nesta sessão';

  @override
  String get diagSourceLastFailed =>
      'A última conexão falhou · Toque em Verificar para testar novamente';

  @override
  String diagBatchVerifySummary(int healthy, int issues) {
    return 'Última verificação em lote: $healthy normais, $issues com problemas';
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
  String get plPrefNormalizeLoudness => 'Nivelamento automático do volume';

  @override
  String get plPrefNormalizeLoudnessHint =>
      'Aproxima a intensidade sonora das faixas compatíveis após a análise.';

  @override
  String get plVolumeLeveling => 'Nivelamento de volume';

  @override
  String get plVolumeLevelingStandard => 'Padrão';

  @override
  String get plVolumeLevelingStrong => 'Forte';

  @override
  String get plVolumeLevelingHint =>
      'Aumenta diálogos baixos e suaviza efeitos altos repentinos para assistir à noite. Desativa automaticamente para música e passthrough de áudio.';

  @override
  String get plVolumeLevelingBypassed =>
      'Pausado para música ou passthrough de áudio.';

  @override
  String get plPrefSwipeHint =>
      'Deslize para os lados para avançar ou voltar e para cima ou para baixo para ajustar brilho e volume. Se desativado, use a linha do tempo e os controles do aparelho.';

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
      'Para vídeo SDR. O upscaling consome mais bateria. Se a reprodução não estiver fluida, um modo mais leve é usado.';

  @override
  String get plEnhancementHintTv =>
      'Para vídeo SDR. Se a reprodução não estiver fluida, um modo mais leve é usado.';

  @override
  String get plEnhancementOffNote => 'Imagem original';

  @override
  String get plEnhancementStandardNote =>
      'Imagem mais nítida, menos faixas de cor';

  @override
  String get plEnhancementMovieNote =>
      'Filmes e séries em baixa resolução mais nítidos';

  @override
  String get plEnhancementAnimeNote =>
      'Linhas mais definidas, ideal para animação';

  @override
  String get plEnhancementInUse => 'Em uso';

  @override
  String get plEnhancementHdr => 'Este vídeo é HDR e mantém a imagem original.';

  @override
  String plEnhancementTooSlow(String mode) {
    return 'Usando “$mode” porque a reprodução não estava fluida. Escolha de novo para tentar outra vez.';
  }

  @override
  String get plEnhancementTooSlowOff =>
      'Desativada porque a reprodução não estava fluida. Escolha de novo para tentar outra vez.';

  @override
  String plEnhancementLowered(String mode) {
    return 'Reprodução pouco fluida. Melhoria de imagem agora em “$mode”';
  }

  @override
  String get plEnhancementLoweredOff =>
      'Reprodução pouco fluida. Melhoria de imagem desativada';

  @override
  String plEnhancementReduced(String chosen, String active) {
    return '$chosen, reduzido para $active';
  }

  @override
  String get plEnhancementUnsupported => 'Indisponível para este vídeo';

  @override
  String get plEnhancementNoGpu => 'Requer aceleração gráfica';

  @override
  String get plHighlights => 'Realces HDR';

  @override
  String get plHighlightsHint =>
      'Mostra lâmpadas, sol e reflexos mais brilhantes em vídeo SDR. O efeito é menor com o brilho da tela alto e consome mais bateria.';

  @override
  String get plSmoothMotion => 'Movimento fluido';

  @override
  String get plSmoothMotionHint =>
      'Deixa o movimento mais fluido em vídeos de 24 e 30 fps, sem aumentar a nitidez. Pode haver falhas em ação rápida; consome mais bateria.';

  @override
  String get plSmoothMotionDownload => 'Baixar o modelo de movimento fluido?';

  @override
  String plSmoothMotionDownloadMessage(String size) {
    return '$size; baixado uma única vez e depois disponível offline.';
  }

  @override
  String get plSmoothMotionDownloadConfirm => 'Baixar e ativar';

  @override
  String plSmoothMotionDownloading(String percent) {
    return 'Baixando $percent%';
  }

  @override
  String get plSmoothMotionCancelHint => 'Toque para cancelar o download.';

  @override
  String get plSmoothMotionStarting => 'Iniciando';

  @override
  String get plSmoothMotionNotNeeded => 'Este vídeo não precisa';

  @override
  String get plSmoothMotionPaused => 'Pausado na reprodução acelerada';

  @override
  String get plSmoothMotionUnsupported => 'Indisponível para este vídeo';

  @override
  String get plSmoothMotionTooSlow => 'Pausado: dispositivo lento demais';

  @override
  String get plSmoothMotionFailed => 'Não foi possível iniciar';

  @override
  String get plSmoothMotionModel => 'Modelo de movimento fluido';

  @override
  String get plSmoothMotionModelRemove =>
      'O movimento fluido será desativado. Ao ativá-lo de novo, o modelo será baixado novamente.';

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
      'Pronto para usar sem chave de API. A cota gratuita compartilhada de downloads pode ser limitada.';

  @override
  String get openSubtitlesLocalHint =>
      'Use sua própria chave de API do OpenSubtitles.com para conectar-se diretamente.';

  @override
  String get openSubtitlesApiKey => 'Chave de API';

  @override
  String get openSubtitlesRequestKey =>
      'Criar uma chave de API do OpenSubtitles';

  @override
  String get openSubtitlesRequestKeyHint =>
      'Entre em opensubtitles.com, abra API Consumers e crie uma chave.';

  @override
  String get openSubtitlesPasteKey => 'Cole sua chave de API';

  @override
  String get openSubtitlesPasteKeyHint =>
      'Cole a chave de API acima e toque em Verificar e salvar.';

  @override
  String get openSubtitlesForgetKey => 'Esquecer chave de API salva';

  @override
  String get openSubtitlesSearchHint => 'Pesquisar legendas por título';

  @override
  String get openSubtitlesAllLanguages => 'Todos os idiomas';

  @override
  String get openSubtitlesEmpty => 'Nenhuma legenda correspondente encontrada.';

  @override
  String get errOpenSubtitlesKeyRequired =>
      'Digite primeiro uma chave de API do OpenSubtitles.';

  @override
  String get errOpenSubtitlesAuth =>
      'O OpenSubtitles rejeitou esta chave de API.';

  @override
  String get errOpenSubtitlesNotFound =>
      'Legenda não encontrada no OpenSubtitles.';

  @override
  String get errOpenSubtitlesQuotaExceeded =>
      'Limite diário de downloads do OpenSubtitles atingido. Tente novamente mais tarde ou configure sua própria chave de API em Configurações.';

  @override
  String get errOpenSubtitlesRateLimited =>
      'O OpenSubtitles está limitando as solicitações. Tente novamente em breve.';

  @override
  String get errOpenSubtitlesUnavailable =>
      'O OpenSubtitles está temporariamente indisponível.';

  @override
  String get sourceVoiceFill => 'Preencher por voz';

  @override
  String get sourceVoiceFillHint =>
      'Diga o endereço, o usuário e a senha e confira antes de conectar';

  @override
  String get sourceVoiceExample =>
      'Diga o tipo, o endereço, o usuário e a senha, por exemplo: “Jellyfin, endereço 192.168.1.10, porta 8096, usuário admin, senha a b c 1 2 3”.';

  @override
  String get sourceVoiceCloudNotice =>
      'Esses dados misturam números, letras e símbolos, por isso são reconhecidos por um modelo de voz na nuvem. A gravação começa assim que você tocar em OK e passa pelo OpenPlayX até o Microsoft Azure para ser reconhecida; o OpenPlayX não guarda a gravação nem o resultado. Você pode omitir a senha e dizer só o restante, ou tocar em Cancelar para preencher o formulário manualmente.';

  @override
  String get sourceVoiceConfirm => 'OK';

  @override
  String get sourceVoiceFinish => 'Terminei de falar';

  @override
  String get sourceVoiceSpellHint =>
      'Diga o usuário e a senha um caractere por vez, por exemplo “K maiúsculo, cerquilha, 3”.';

  @override
  String get sourceVoiceRecognizing => 'Reconhecendo…';

  @override
  String get sourceVoiceFilled =>
      'Preenchido com o que foi ouvido. Confira antes de conectar, principalmente o usuário e a senha.';

  @override
  String get sourceVoiceNothingHeard =>
      'Nada para preencher foi ouvido. Fale de novo ou preencha o formulário manualmente.';

  @override
  String get sourceVoiceUnavailable =>
      'O reconhecimento de voz não está disponível agora. Tente mais tarde ou preencha o formulário manualmente.';

  @override
  String get sourceVoiceQuotaExceeded =>
      'Os reconhecimentos de voz de hoje acabaram. Tente novamente amanhã ou preencha o formulário manualmente.';

  @override
  String get sourceVoiceFailed =>
      'O reconhecimento não funcionou. Verifique a rede e tente de novo, ou preencha o formulário manualmente.';

  @override
  String get sourceVoiceChooseType =>
      'Seus dados foram anotados. Escolha um tipo de fonte e eles irão para o formulário.';

  @override
  String get pluginMetadataBangumiSummary => 'Animes e séries';

  @override
  String get plgBangumiInstance => 'API pública do Bangumi';

  @override
  String get catBangumiSummary =>
      'Busca metadados de animes e séries no Bangumi';

  @override
  String get catBangumiToggle =>
      'Serviço público integrado; não requer token de acesso. A busca automática ainda não tem um controle separado.';

  @override
  String get catBangumiData =>
      'As buscas enviam ao Bangumi o título e o ano identificados, nunca o conteúdo dos arquivos.';

  @override
  String get catBangumiCap => 'Buscar metadados';

  @override
  String get catBangumiCapDesc =>
      'Pesquisa e associa metadados de animes e episódios; a gravação é feita pelo app';

  @override
  String get serverMetadataPriority => 'Origem dos dados do servidor';

  @override
  String get serverMetadataPriorityDescription =>
      'Escolha se Jellyfin, Emby e Plex exibem primeiro as capas e sinopses do servidor.';

  @override
  String get serverMetadataPriorityServer => 'Usar dados do servidor';

  @override
  String get serverMetadataPriorityApp => 'Reconhecer no dispositivo';

  @override
  String get serverMetadataFallback => 'Completar dados ausentes';

  @override
  String get serverMetadataFallbackDescription =>
      'Completa automaticamente capas, sinopses, notas ou elenco quando faltarem no servidor.';

  @override
  String get scrapePolicySection => 'Política de obtenção';

  @override
  String get scrapeStorageSection => 'Armazenamento';

  @override
  String get autoFetchMediaInfo => 'Obter informações de mídia automaticamente';

  @override
  String get autoFetchMediaInfoDescription =>
      'Associar automaticamente pôsteres, sinopses e detalhes de filmes e séries.';

  @override
  String get serverMetadataFallbackPausedByGlobal =>
      'O preenchimento automático fica pausado quando a obtenção global está desativada.';

  @override
  String get autoFetchPausedTitle => 'Obtenção automática desativada';

  @override
  String get autoFetchPausedDescription =>
      'A associação automática está pausada para todos os servidores e fontes. Dados existentes, info do servidor, associação manual e reprodução não são afetados.';

  @override
  String get autoMatchMedia => 'Associar mídia automaticamente';

  @override
  String get autoMatchOffInSettings => 'Desativado nas Configurações';

  @override
  String get autoMatchOffForServer => 'Desativado neste servidor';

  @override
  String get autoMatchOffStatus => 'Associação auto desativada';

  @override
  String get cloudPhoneSignIn => 'Entrar com o celular';

  @override
  String get cloudPhoneSignInHint => 'Escaneie com o celular para entrar';

  @override
  String get cloudPhoneFooter =>
      'Os arquivos são apenas lidos. O login é criptografado somente para esta TV e não fica no celular nem no espaço.';

  @override
  String get cloudPhoneBadgeScan => 'Aguardando leitura';

  @override
  String get cloudPhoneBadgeSignIn => 'Aguardando login';

  @override
  String get cloudPhoneBadgePreparing => 'Preparando';

  @override
  String get cloudPhoneTitle => 'Conclua o login no celular';

  @override
  String get cloudPhoneStepOpen =>
      'Abra “Configurações” no OpenPlayX do celular';

  @override
  String get cloudPhoneStepScan =>
      'Toque no ícone de leitura no topo e escaneie este QR Code';

  @override
  String cloudPhoneStepSignIn(String service) {
    return 'Siga as instruções do celular para entrar no $service';
  }

  @override
  String get cloudPhoneCodeHint =>
      'Ou toque em “Inserir código de pareamento” na tela de leitura';

  @override
  String cloudPhoneExpiresIn(String remaining) {
    return 'O QR Code expira em $remaining';
  }

  @override
  String get cloudPhoneConnected => 'Celular conectado. Continue no celular';

  @override
  String cloudPhoneConnectedHint(String service) {
    return 'Entre no $service somente se o celular mostrar o mesmo código de segurança. Depois, esta tela continua sozinha.';
  }

  @override
  String get cloudPhonePreparing => 'Gerando QR Code…';

  @override
  String get cloudPhonePreparingHint => 'Leva só alguns segundos.';

  @override
  String get cloudPhoneSpaceTitle =>
      'Primeiro, coloque a TV e o celular no mesmo espaço';

  @override
  String cloudPhoneSpaceHint(String service) {
    return 'Depois de entrar, você volta aqui para fazer login no $service.';
  }

  @override
  String get cloudPhoneSpaceJoin => 'Entrar no espaço do celular';

  @override
  String get cloudPhoneSpaceFooter =>
      'Ainda não tem um espaço? Crie no celular em “Configurações → Compartilhamento e sincronização”. Não precisa de e-mail.';

  @override
  String get cloudPhoneExpired => 'O QR Code expirou';

  @override
  String get cloudPhoneExpiredHint =>
      'Por segurança, o QR Code vale por apenas 10 minutos.';

  @override
  String get cloudPhoneRegenerate => 'Gerar novo QR Code';

  @override
  String get cloudPhoneRejected => 'O login foi recusado no celular';

  @override
  String get cloudPhoneRejectedHint =>
      'Se foi um engano, gere um novo QR Code e tente de novo.';

  @override
  String get cloudPhoneFailed => 'Não foi possível gerar o QR Code agora';

  @override
  String get cloudPhoneFailedHint =>
      'Verifique a conexão de rede da TV e tente de novo.';

  @override
  String get cloudSourceSignInNeeded => 'Login necessário';

  @override
  String get cloudSourceSignInNeededHint =>
      'Do seu espaço. Entre nesta TV para assistir';

  @override
  String get cloudSourceReauthorize => 'Reautorização necessária';

  @override
  String get cloudSourceReauthorizeHint =>
      'A autorização expirou ou foi revogada';

  @override
  String get tvSignInTitle => 'Entrar na nuvem para a TV';

  @override
  String get tvSignInScanHint =>
      'Aponte para o QR Code da TV. Nela, escolha Google Drive ou Dropbox e depois “Entrar com o celular”.';

  @override
  String get tvSignInEnterCode => 'Inserir código de pareamento';

  @override
  String get tvSignInCodeHelp =>
      'Digite o código de 10 caracteres mostrado na TV, em maiúsculas ou minúsculas.';

  @override
  String get tvSignInCodeNext => 'Próximo: conferir os dados';

  @override
  String get tvSignInCodeInvalid =>
      'O código está errado ou expirou. Confira na TV ou gere um novo nela.';

  @override
  String tvSignInBrand(String brand) {
    return 'TV $brand';
  }

  @override
  String get tvSignInSameSpace => 'No mesmo espaço que este dispositivo';

  @override
  String get tvSignInDrive => 'Serviço de nuvem';

  @override
  String get tvSignInSafety => 'Código de segurança';

  @override
  String tvSignInSafetyHint(String code) {
    return 'Continue somente se a TV também mostrar $code. Caso contrário, recuse.';
  }

  @override
  String get tvSignInOnlyTv => 'Somente para esta TV';

  @override
  String tvSignInOnlyTvHint(String name) {
    return 'O login é criptografado e entregue a $name. Nem este dispositivo nem o espaço o guardam.';
  }

  @override
  String get tvSignInReadOnly => 'Somente leitura';

  @override
  String get tvSignInReadOnlyHint =>
      'O OpenPlayX nunca altera nem apaga nada na nuvem.';

  @override
  String tvSignInAction(String service) {
    return 'Entrar no $service';
  }

  @override
  String tvSignInDelivering(String name) {
    return 'Entregando a $name…';
  }

  @override
  String get tvSignInDeliveringHint => 'Mantenha o OpenPlayX aberto.';

  @override
  String tvSignInDone(String name, String service) {
    return '$name entrou no $service';
  }

  @override
  String get tvSignInDoneHint =>
      'Agora escolha na TV a pasta que quer assistir.';

  @override
  String get tvSignInFinish => 'Concluir';

  @override
  String get tvSignInOtherSpace =>
      'Este dispositivo e a TV não estão no mesmo espaço';

  @override
  String get tvSignInOtherSpaceHint =>
      'Escaneie com um celular do espaço da TV ou coloque este dispositivo nesse espaço primeiro.';

  @override
  String get tvSignInOpenSpace => 'Abrir Compartilhamento e sincronização';

  @override
  String tvSignInUnfinished(String service) {
    return 'Login no $service não concluído';
  }

  @override
  String get tvSignInUnfinishedHint =>
      'A TV ainda está esperando. Você pode tentar de novo.';

  @override
  String get tvSignInAgain => 'Entrar novamente';

  @override
  String get tvSignInExpired => 'O QR Code da TV expirou';

  @override
  String get tvSignInExpiredHint =>
      'Escolha “Gerar novo QR Code” na TV e escaneie de novo.';

  @override
  String get tvSignInRescan => 'Escanear de novo';

  @override
  String get tvSignInOtherAccount => 'Você entrou com outra conta';

  @override
  String tvSignInOtherAccountHint(String current, String previous) {
    return 'A TV usava $previous; agora é $current. Com a nova conta, escolha a pasta na TV novamente.';
  }

  @override
  String get tvSignInKeepAccount => 'Usar a conta anterior';

  @override
  String get tvSignInUseAccount => 'Usar a nova conta';

  @override
  String tvSignInUndelivered(String name) {
    return 'Não foi possível entregar a $name';
  }

  @override
  String get tvSignInUndeliveredHint =>
      'Verifique a rede deste dispositivo e da TV. Para tentar de novo, não é preciso refazer o login.';

  @override
  String get tvSignInLookupFailed => 'Não foi possível conectar à TV agora';

  @override
  String get tvSignInLookupFailedHint =>
      'Verifique a conexão de rede deste dispositivo e tente de novo.';

  @override
  String get recordDelete => 'Excluir histórico de reprodução';

  @override
  String get recordDeleteSeries => 'Excluir o histórico da série inteira';

  @override
  String recordDeleteTitle(String title) {
    return 'Excluir o histórico de reprodução de “$title”?';
  }

  @override
  String get recordDeleteBody =>
      'O progresso e a marca de assistido serão excluídos. Na próxima vez, começa do início. Não é possível desfazer.';

  @override
  String recordDeleteSeriesBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'O progresso e as marcas de assistido de $count episódios serão excluídos. Não é possível desfazer.',
      one: 'O progresso e a marca de assistido de 1 episódio serão excluídos. Não é possível desfazer.',
    );
    return '$_temp0';
  }

  @override
  String recordReachAll(String servers) {
    return 'Também é excluído nos outros dispositivos do mesmo grupo de visualização e em $servers. Os arquivos de vídeo são mantidos.';
  }

  @override
  String get recordReachDevices =>
      'Também é excluído nos outros dispositivos do mesmo grupo de visualização. Os arquivos de vídeo são mantidos.';

  @override
  String recordReachServers(String servers) {
    return 'Também é excluído em $servers. Os arquivos de vídeo são mantidos.';
  }

  @override
  String get recordReachLocal => 'Os arquivos de vídeo são mantidos.';

  @override
  String get recordStartsOver => 'Na próxima vez, começa do início.';

  @override
  String recordDeleted(String title) {
    return 'Histórico de reprodução de “$title” excluído';
  }

  @override
  String get recordDeleteFailed =>
      'Não foi possível excluir. O histórico não mudou.';

  @override
  String get recordUndo => 'Desfazer';

  @override
  String get recordUndoTooLate => 'Não dá mais para desfazer';

  @override
  String recordPosition(String time) {
    return 'Assistido até $time';
  }

  @override
  String get recordLastWatched => 'Última exibição';

  @override
  String get recordHistory => 'Reproduções anteriores';

  @override
  String get recordStarted => 'Em andamento';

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
  String get recordClearAlso => 'Também será limpo';

  @override
  String recordClearGroup(String name) {
    return 'Grupo de visualização “$name”';
  }

  @override
  String recordClearDevices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dispositivos compartilham este histórico',
      one: '1 dispositivo usa este histórico',
    );
    return '$_temp0';
  }

  @override
  String get recordClearServers =>
      'Os títulos correspondentes voltam a não assistidos e perdem o progresso';

  @override
  String recordClearWaiting(String servers) {
    return 'Não é possível acessar $servers agora. A limpeza continua quando a conexão voltar.';
  }

  @override
  String get recordClearAll => 'Limpar todo o histórico de reprodução';

  @override
  String get recordClearAllAction => 'Limpar tudo';

  @override
  String recordClearBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'O progresso, as marcas de assistido e as reproduções anteriores de $count títulos serão excluídos. Não é possível desfazer.',
      one: 'O progresso, a marca de assistido e as reproduções anteriores de 1 título serão excluídos. Não é possível desfazer.',
    );
    return '$_temp0';
  }

  @override
  String get recordClearing => 'Limpando…';

  @override
  String get recordCleared => 'Todo o histórico de reprodução foi limpo';

  @override
  String get recordClearFailed =>
      'Não foi possível limpar. O histórico não mudou.';

  @override
  String get recordClearNote =>
      'Limpa apenas o progresso, as marcas de assistido e as reproduções anteriores. Arquivos de vídeo, fontes e informações dos títulos são mantidos.';

  @override
  String get recordMoreHint => 'Segure OK para mais opções';

  @override
  String get recordClearAllTitle => 'Limpar todo o histórico de reprodução?';
}
