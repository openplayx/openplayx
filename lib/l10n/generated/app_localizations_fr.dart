// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get home => 'Accueil';

  @override
  String get library => 'Bibliothèque';

  @override
  String get sources => 'Sources';

  @override
  String get plugins => 'Assistant';

  @override
  String get settingsPlugins => 'Extensions';

  @override
  String get pluginPresetBadge => 'Prédéfini';

  @override
  String get pluginLocalBadge => 'Local';

  @override
  String get pluginCustomBadge => 'Personnalisé';

  @override
  String get pluginSubtitleRecognition => 'Transcription pour les sous-titres';

  @override
  String get pluginMetadataLookup => 'Recherche de métadonnées';

  @override
  String get pluginMetadataExtraction =>
      'Extraire les informations sur les films et séries';

  @override
  String get pluginWebExploration => 'Recherche sur le Web';

  @override
  String get pluginMediaProcessing => 'Traitement des médias';

  @override
  String get pluginAskModel => 'Modèle de l’assistant';

  @override
  String get pluginAskVoiceInput => 'Saisie vocale de l’assistant';

  @override
  String get pluginCustomPlugins => 'Extensions MCP';

  @override
  String get pluginCustomPluginsHint =>
      'Connectez des services personnalisés via le protocole MCP pour découvrir leurs outils d’IA.';

  @override
  String get pluginConnectMcp => 'Ajouter un service MCP';

  @override
  String get pluginAiAndVoiceSection => 'IA et voix';

  @override
  String get pluginAiAndVoiceTitle => 'Chat avec l’IA et saisie vocale';

  @override
  String get pluginAiAndVoiceSummary => 'Modèle de langage et saisie vocale';

  @override
  String get pluginRecognitionSummary =>
      'Transformer les paroles d’une vidéo en sous-titres';

  @override
  String get pluginMetadataSection => 'Informations sur les médias';

  @override
  String get pluginMetadataOnline => 'Métadonnées en ligne';

  @override
  String get pluginMetadataLocal => 'Métadonnées locales';

  @override
  String get pluginMetadataFooter =>
      'Les fournisseurs couvrent différents types de médias.';

  @override
  String get pluginMetadataTmdbSummary => 'Films et séries';

  @override
  String get pluginMetadataNfoSummary =>
      'Lit les fichiers NFO placés à côté des médias';

  @override
  String get pluginNetworkSection => 'Réseau et extensions';

  @override
  String get pluginWebSummary => 'Recherche sur le Web pour l’assistant IA';

  @override
  String get pluginWebServiceSection => 'Service de recherche';

  @override
  String get pluginWebCustomTitle => 'Tavily personnalisé';

  @override
  String get pluginWebCustomSummary => 'Saisissez une clé API Tavily';

  @override
  String get pluginMcpEmptyTitle => 'Pas encore de connexion';

  @override
  String get pluginMcpEmptySummary =>
      'Connectez des outils et services externes à l\'assistant AI.';

  @override
  String get pluginMcpTrustFooter =>
      'Connectez-vous uniquement aux services de confiance. Vous pourrez gérer les outils et les accès après la connexion.';

  @override
  String get pluginMcpServicesTitle => 'Services connectés';

  @override
  String pluginMcpServiceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count services connectés',
      one: '1 service connecté',
    );
    return '$_temp0';
  }

  @override
  String get pluginMediaSources => 'Sources multimédias';

  @override
  String get pluginSourcesSummary => 'Gérer les sources multimédias existantes';

  @override
  String get pluginMediaProcessingSummary => 'FFmpeg · Sur l’appareil';

  @override
  String get pluginLanguageModelSection => 'Modèle de langue';

  @override
  String get pluginVoiceInputSection => 'Saisie vocale';

  @override
  String get pluginCurrentSelection => 'Sélection actuelle';

  @override
  String get pluginModelPlatformSummary =>
      'Fourni par OpenPlayX, sans configuration.';

  @override
  String get pluginVoicePlatformSummary =>
      'Aucune configuration requise. Les enregistrements vocaux sont envoyés pour être transcrits.';

  @override
  String get pluginCustomServiceTitle => 'Service personnalisé';

  @override
  String get pluginCustomVoiceTitle => 'Service vocal personnalisé';

  @override
  String get pluginModelCustomSummary =>
      'Utilisez votre propre clé API et votre propre modèle';

  @override
  String get pluginVoiceCustomSummary =>
      'Configurez l’adresse, le modèle et la clé API';

  @override
  String get pluginAsrDefaultSection => 'Service de reconnaissance par défaut';

  @override
  String get pluginAsrLocalSummary =>
      'L’audio est traité sur cet appareil, sans envoi vers un serveur.';

  @override
  String get pluginAdvancedInfo => 'Informations avancées';

  @override
  String get pluginAsrLocalTitle => 'Reconnaissance sur l’appareil';

  @override
  String get pluginAsrModelsTitle => 'Modèles Whisper';

  @override
  String get pluginAsrCustomTitle => 'Reconnaissance personnalisée';

  @override
  String get pluginSourcesPermissions =>
      'Gérez les connexions et les droits d’écriture de chaque source.';

  @override
  String get pluginSourcesOpen => 'Ouvrir la gestion des sources';

  @override
  String get pluginMediaProcessingAvailability =>
      'La disponibilité dépend de cet appareil.';

  @override
  String get pluginSupportedCapabilities => 'Fonctionnalités prises en charge';

  @override
  String get pluginMcpConnectionMethod => 'Méthode de connexion';

  @override
  String get pluginMcpManualTitle => 'Service HTTP / MCP personnalisé';

  @override
  String get pluginMcpManualSummary => 'Entrez l\'adresse du service';

  @override
  String get pluginMcpConnectorTitle => 'Connecteur domestique';

  @override
  String get pluginMcpConnectorSummary => 'Choisissez un service MCP publié';

  @override
  String get pluginMcpConnectionFooter =>
      'Le service doit être accessible à partir de cet appareil.';

  @override
  String get pluginMcpPublishedServices => 'Services MCP publiés';

  @override
  String get pluginMcpConnectorEmpty =>
      'Publiez un service MCP dans Accès à distance pour l’utiliser ici.';

  @override
  String get pluginMcpManualPage => 'Connecter un service MCP';

  @override
  String get pluginMcpDetect => 'Détecter le service';

  @override
  String get pluginMcpConfirm => 'Confirmation de la connexion';

  @override
  String get pluginMcpEditDetails => 'Modifier les détails de la connexion';

  @override
  String get pluginMcpAllowAi => 'Autoriser l’accès à l’assistant IA';

  @override
  String get pluginMcpAllowAiLater =>
      'Gérez l’accès de l’assistant dans les détails du service après la connexion.';

  @override
  String get pluginMcpUpdateToken => 'Actualiser le jeton d’accès';

  @override
  String get pluginMcpTokenOptional => 'Access Token (facultatif)';

  @override
  String get pluginVerifyAndSave => 'Vérifier et enregistrer';

  @override
  String get pluginUsePlatform => 'Utiliser le service de la plateforme';

  @override
  String get pluginPlatformService => 'Service de la plateforme';

  @override
  String get pluginServiceMode => 'Mode de service';

  @override
  String get pluginPlatformPreset => 'Configuration de la plateforme';

  @override
  String get pluginPublicService => 'Service public';

  @override
  String get pluginVoiceUploadNotice =>
      'L’enregistrement audio est envoyé au service configuré. La clé API est enregistrée sur cet appareil.';

  @override
  String get pluginNfoContents =>
      'Lit les titres, les résumés et d’autres informations dans les fichiers NFO placés à côté des médias.';

  @override
  String get pluginTmdbCustomKey => 'Clé API personnalisée';

  @override
  String get pluginSetAsDefault => 'Définir par défaut';

  @override
  String get pluginWhisperAvailable => 'Disponible à télécharger';

  @override
  String get pluginWhisperTiny =>
      'Le plus rapide, utilisez le moins de ressources';

  @override
  String get pluginWhisperBase =>
      'Équilibre entre vitesse et qualité de reconnaissance';

  @override
  String get pluginWhisperSmall =>
      'Une meilleure qualité de reconnaissance, plus de ressources utilisées';

  @override
  String get pluginWhisperRecommended => 'Point de départ recommandé';

  @override
  String get aiTools => 'AI outils';

  @override
  String get aiToolsTvLookup => 'Rechercher TV vues et dates aériennes';

  @override
  String get aiToolsAnimeLookup => 'Regardez l’anime';

  @override
  String get extCategorySearch => 'Recherche';

  @override
  String get extCategoryDownload => 'Téléchargement';

  @override
  String get extCategoryWatch => 'Regarder';

  @override
  String get aiToolsLibrary => 'Bibliothèque et lecture';

  @override
  String get aiToolsWebSummary =>
      'Recherchez sur le web ou lisez le contenu d\'une page spécifique.';

  @override
  String get aiToolsOpen => 'Outil ouvert';

  @override
  String get aiToolsSettings => 'Ouvrir les réglages';

  @override
  String get aiToolsUse => 'Utiliser en demandant';

  @override
  String aiToolsDraft(String tool) {
    return 'Veuillez utiliser le $tool pour m\'aider: ';
  }

  @override
  String get pluginAiMethods => 'Méthodes accessibles à l’IA';

  @override
  String get settings => 'Réglages';

  @override
  String get settingsGeneral => 'Général';

  @override
  String get settingsAccount => 'Compte';

  @override
  String get settingsMediaLibrary => 'Bibliothèque multimédia';

  @override
  String get settingsApplication => 'Application';

  @override
  String get system => 'Système';

  @override
  String get light => 'Clair';

  @override
  String get dark => 'Sombre';

  @override
  String get themeAppleTv => 'Apple TV :';

  @override
  String get themeBlueRadiance => 'Radiation bleue';

  @override
  String get themePurpleHaze => 'Le purple haze';

  @override
  String get themeWmc => 'WMC';

  @override
  String get appearance => 'Apparence';

  @override
  String get themeMode => 'Thème';

  @override
  String get themeDescription =>
      'Appliquer maintenant et restaurer au lancement';

  @override
  String get language => 'Langue';

  @override
  String get preferenceSaveFailed => 'Ne peut pas sauver les préférences';

  @override
  String get preferenceSaveRetry =>
      'Votre modification n\'a pas été enregistrée. Vérifiez la connexion ou résolvez le conflit dans Synchronisation de compte, puis réinitialisez.';

  @override
  String get manage => 'Gérer';

  @override
  String get about => 'À propos d’OpenPlayX';

  @override
  String get aboutDescription =>
      'Votre médiathèque.\nReprenez sur un autre appareil.';

  @override
  String get aboutWebsite => 'Le site officiel';

  @override
  String get aboutWebsiteOpenFailed =>
      'Je n\'ai pas pu ouvrir le site OpenPlayX.';

  @override
  String get retry => 'Réessayer';

  @override
  String get cancel => 'Annuler';

  @override
  String get aiSettingsSaved => 'Enregistré.';

  @override
  String get save => 'Enregistrer';

  @override
  String get add => 'Ajouter';

  @override
  String get delete => 'Supprimer';

  @override
  String get remove => 'Retirer';

  @override
  String get close => 'Fermer';

  @override
  String get openFile => 'Ouvrir un fichier';

  @override
  String get welcome => 'Bienvenue dans OpenPlayX';

  @override
  String get welcomeDescription =>
      'Prenez où vous avez quitté, ou explorez votre bibliothèque.';

  @override
  String get welcomeStartDescription => 'Choisissez comment commencer.';

  @override
  String get welcomeAccount => 'Inscrivez-vous ou créez un compte';

  @override
  String get welcomeEmail => 'Continuer avec une adresse e-mail';

  @override
  String get welcomeJoinHint =>
      'Demandez à un administrateur de l\'espace de numériser votre code QR et d\'approuver cet appareil.';

  @override
  String get welcomeShowQr => 'Afficher le code QR';

  @override
  String get welcomeSkip => 'Ignorer pour l’instant';

  @override
  String get welcomeBack => 'Retour à Accueil';

  @override
  String get welcomeSyncRecoveryHint =>
      'Cet appareil est toujours connecté à l\'espace. Vous pouvez synchroniser à nouveau ou vous déconnecter pour choisir une autre façon de démarrer.';

  @override
  String get welcomeWaitingApproval =>
      'En attente de l\'approbation de l\'admin';

  @override
  String get welcomePairExpired =>
      'Ce code QR a expiré. Obtenez un nouveau pour essayer à nouveau.';

  @override
  String get welcomePairDeclined =>
      'Cette requête de paire est terminée. Obtenez un nouveau code pour essayer à nouveau.';

  @override
  String get welcomeLibrarySyncing =>
      'Synchroniser votre bibliothèque partagée...';

  @override
  String get welcomeSharedEmptyAdmin =>
      'Aucun média dans cet espace encore.Ajouter une source de médias.';

  @override
  String get welcomeSharedEmptyMember =>
      'Il n\'y a pas encore de médias dans cet espace. Demandez à un administrateur de l\'espace d\'ajouter des médias.';

  @override
  String get continueWatching => 'Reprendre la lecture';

  @override
  String get continueEmpty =>
      'Les vidéos que vous n\'avez pas terminées apparaîtront ici.';

  @override
  String get recentEmpty =>
      'Aucun historique de lecture encore. Choisissez une vidéo de votre bibliothèque ou de vos sources.';

  @override
  String get rewatch => 'Terminé · Jouer à nouveau';

  @override
  String get libraryOpenFailed =>
      'Je n\'arrive pas à ouvrir la bibliothèque. essayez à nouveau.';

  @override
  String get platformUnsupported =>
      'La lecture n’est pas disponible sur cette plateforme.';

  @override
  String get historyUnavailable =>
      'Le fichier de ce disque de lecture n\'est pas disponible.';

  @override
  String get fileUnavailable => 'Fichier indisponible';

  @override
  String get historyOpenFailed =>
      'Vous ne pouvez pas lire cet article. Vérifiez le fichier et sa source.';

  @override
  String get libraryLoadFailed =>
      'Vous ne pouvez pas ouvrir la bibliothèque. Allez-y et réessayez.';

  @override
  String get createLibrary => 'Créer une bibliothèque';

  @override
  String get contentType => 'Type de contenu';

  @override
  String get mixed => 'mixé';

  @override
  String get movie => 'Les films';

  @override
  String get series => 'série';

  @override
  String get homeVideos => 'Home Vidéos';

  @override
  String get audio => 'Audio';

  @override
  String get chooseScopeSource => 'Choisir une source à scanner';

  @override
  String get addEnabledSource => 'Ajoutez et activez d\'abord une source.';

  @override
  String get bindFailed =>
      'Impossible d’ajouter la source. Vérifiez la connexion et réessayez.';

  @override
  String get scanFailedRetained =>
      'La numérisation a échoué. Les médias précédemment indexés restent dans la bibliothèque.';

  @override
  String get localUnavailable => 'Fichier local non disponible';

  @override
  String get watchedSuffix => ' • Finalisé';

  @override
  String get missingOnScan =>
      'Le dernier scanner n\'a pas pu trouver ce fichier';

  @override
  String get verifyOnPlay =>
      'La disponibilité du fichier est vérifiée au moment de la lecture';

  @override
  String get chooseVersion =>
      'Sélectionnez une version. Les positions de lecture sont séparées.';

  @override
  String get season => 'saison';

  @override
  String get episode => 'épisode';

  @override
  String get media => 'médias';

  @override
  String get previousPage => 'Précédent';

  @override
  String get nextPage => 'Suivant →';

  @override
  String get versionOpenFailed =>
      'Impossible d\'ouvrir cette version. Vérifiez sa source ou choisissez une autre.';

  @override
  String get addToLibrary => 'Ajouter à une autre bibliothèque';

  @override
  String get chooseLibrary => 'Choisir une bibliothèque';

  @override
  String get correctTitle => 'Titre Edit';

  @override
  String get continueIncludingHistory =>
      'Continuer à regarder (y compris les éléments en dehors de votre bibliothèque)';

  @override
  String get allLibraries => 'Toutes les bibliothèques';

  @override
  String get renameLibrary => 'Bibliothèque renommée';

  @override
  String get addSourceScope => 'Ajoutez une source de scope';

  @override
  String get deleteLibrary => 'Désactiver la bibliothèque';

  @override
  String get deleteLibraryConfirm => 'Supprimer cette bibliothèque ?';

  @override
  String get deleteLibraryDescription =>
      'Cela supprime la bibliothèque. Vos médias, vos fichiers originaux et vos favoris restent.';

  @override
  String get searchLibrary => 'Rechercher dans la bibliothèque';

  @override
  String get allSources => 'Toutes les sources';

  @override
  String get allTypes => 'Tous les types';

  @override
  String get video => 'Vidéo';

  @override
  String get allWatchStates => 'Tous les États de l\'Observatoire';

  @override
  String get watched => 'terminé';

  @override
  String get unwatched => 'non terminé';

  @override
  String get restoreIgnored =>
      'Restaurer les éléments ignorés lors de la prochaine numérisation';

  @override
  String get sourceNeedsSetup => 'La source requise';

  @override
  String get rescan => 'Sauveur';

  @override
  String get removeBinding => 'Supprimer le fichier source';

  @override
  String get removeBindingConfirm => 'Supprimer cette source de fichier ?';

  @override
  String get createFirstLibrary => 'Créez votre première bibliothèque';

  @override
  String get noMatchingMedia => 'Pas de match médiatique';

  @override
  String get libraryEmpty =>
      'Aucun média encore. Choisissez où scanner ou scanner à nouveau.';

  @override
  String get browseFailed =>
      'Impossible de parcourir la source. Vérifiez qu’elle est disponible et réessayez.';

  @override
  String get scopeDescription =>
      'Sélectionnez un dossier ou une bibliothèque de serveur à laquelle vous pouvez accéder. La numérisation ajoute des médias à votre bibliothèque sans le télécharger.';

  @override
  String get parent => 'Parent Follet';

  @override
  String get loadMore => 'Charger plus';

  @override
  String get rootFolder => 'Follet de racine';

  @override
  String get confirmScanScope => 'Scanner ce champ';

  @override
  String get chooseScanScope => 'Sélectionnez le scope du scanner';

  @override
  String get defaultDescription =>
      'Les paramètres par défaut s\'appliquent lorsque aucune source n\'est sélectionnée. Les ressources existantes conservent leur source et leur compte d\'origine.';

  @override
  String get defaultBrowse => 'Source de navigation par défaut';

  @override
  String get defaultResolve => 'Source de résolution défectueuse';

  @override
  String get localFolder => 'Fichier local';

  @override
  String get pickFolderFailed =>
      'Impossible de choisir un fichier. essayez à nouveau.';

  @override
  String get openBrowserFailed =>
      'Impossible d’ouvrir le navigateur. Utilisez le lien de connexion pour réessayer.';

  @override
  String get noPlexServers => 'Aucun serveur accessible dans ce compte Plex.';

  @override
  String get plexSignInFailed => 'Plex inscription échouée. essayez à nouveau.';

  @override
  String get enterToken => 'Entrez un jeton d\'accès pour se connecter.';

  @override
  String get signInPlexFirst =>
      'Connectez-vous à Plex et choisissez d\'abord un serveur.';

  @override
  String get connectionFormFailed =>
      'La connexion a échoué. Vérifiez l\'adresse et les identifiants.';

  @override
  String get hidePassword => 'Ouvrir le mot de passe';

  @override
  String get showPassword => 'Afficher le mot de passe';

  @override
  String get copyPassword => 'Copier le mot de passe';

  @override
  String get passwordCopied => 'Mot de passe copié';

  @override
  String get address => 'adresse';

  @override
  String get addressHint => '192.168.1.10 ou https://media.example.com';

  @override
  String get username => 'Nom d’utilisateur';

  @override
  String get guestHelp =>
      'Laisser le nom d\'utilisateur et le mot de passe vides pour l\'accès invité.';

  @override
  String get password => 'Mot de passe';

  @override
  String get keepCredentials =>
      'Laisser vide pour conserver l’enregistrement actuel.';

  @override
  String get advanced => 'avancée';

  @override
  String get port => 'Le port';

  @override
  String get optionalPath => 'Le parcours (facultatif)';

  @override
  String get smbPathHint => 'Partager / Vidéo';

  @override
  String get serverPathHint => 'Par exemple, jellyfin; sinon laissez vide.';

  @override
  String get scanExtensions => 'Extensions de fichiers à scanner';

  @override
  String get scanExtensionsHelp =>
      'Choisissez les extensions de fichiers à scanner.';

  @override
  String get scanExtensionsAllFiles =>
      'Aucun fichier n’est sélectionné, les fichiers sont numérisés indépendamment de l’extension.';

  @override
  String get scanExtensionsVideo => 'Vidéo';

  @override
  String get scanExtensionsAudio => 'Audio';

  @override
  String get scanExtensionsCustom => 'Customé';

  @override
  String scanExtensionsSelected(int count, int total) {
    return '$count sur $total sélectionné';
  }

  @override
  String get scanExtensionsSelectAll => 'Sélectionnez tous';

  @override
  String get scanExtensionsSelectNone => 'clair';

  @override
  String get scanExtensionsAddHint => 'C. C. C’est bien';

  @override
  String get scanExtensionsInvalid =>
      'Utilisez des lettres, des chiffres - et seulement +, en commençant par une lettre ou un chiffre, jusqu\'à 16 caractères chacun.';

  @override
  String scanExtensionsRemove(String extension) {
    return 'Télécharger $extension';
  }

  @override
  String get scanExtensionsRestoreDefaults => 'Rétablir les valeurs par défaut';

  @override
  String get optionalDomain => 'Groupe de travail (facultatif)';

  @override
  String get waitingPlex => 'En attendant l’autorisation de Plex...';

  @override
  String get signInPlex => 'Inscrivez-vous à Plex';

  @override
  String get signInPlexAgain => 'Réserver à nouveau Plex';

  @override
  String get plexBrowserHelp =>
      'Connectez-vous à Plex dans votre navigateur, puis choisissez un serveur.';

  @override
  String get reopenSignIn => 'Récupérer la page sign-in';

  @override
  String get server => 'Serveur';

  @override
  String get manualServer => 'Connexion manuelle';

  @override
  String get serverAddress => 'Adresse du serveur';

  @override
  String get portInAddress => 'Inclure un port personnalisé dans l\'adresse.';

  @override
  String get accessToken => 'Télécharger Token';

  @override
  String get addSource => 'Ajouter une source multimédia';

  @override
  String get editSource => 'Source médiatique Edit';

  @override
  String get type => 'type';

  @override
  String get optionalName => 'Nom de famille (facultatif)';

  @override
  String get chooseFolder => 'Choisir un dossier';

  @override
  String get folderAccessHelp =>
      'Sélectionnez un dossier à laquelle cette application est autorisée.';

  @override
  String get loadSourcesFailed =>
      'Impossible de charger les sources. essayez à nouveau.';

  @override
  String get filePlayFailed => 'Je ne pouvais pas jouer ce fichier.';

  @override
  String get backToParent => 'Revenir à parent folder';

  @override
  String get disableSourceConfirm => 'Une source médiatique désactivée ?';

  @override
  String get disable => 'handicapés';

  @override
  String get toggleSourceFailed =>
      'Impossible de modifier l\'état de la source. essayez à nouveau.';

  @override
  String get connectionFailed => 'Échec de la connexion.';

  @override
  String get deleteSourceFailed =>
      'Impossible de supprimer la source. essayez à nouveau.';

  @override
  String get folderEmpty => 'Aucun média navigable dans ce dossier.';

  @override
  String get addSourceShort => 'Ajouter une source';

  @override
  String get playerClosed => 'Le joueur est fermé';

  @override
  String get historySaveFailed =>
      'Impossible d’enregistrer l’historique. La lecture peut continuer.';

  @override
  String get adjustFailed => 'L\'ajustement a échoué. essayez à nouveau.';

  @override
  String get audioTrack => 'Piste audio';

  @override
  String get noAudioTracks => 'Aucune piste audio disponible';

  @override
  String get subtitleTrack => 'Sous-titres';

  @override
  String get noSubtitleTracks => 'Pas de sous-titres sélectionnables';

  @override
  String get subtitleOff => 'Sous-titres désactivés';

  @override
  String numberedSubtitleTrack(int id) {
    return 'Sous-titre $id';
  }

  @override
  String get playbackCommandFailed =>
      'Je n\'ai pas pu jouer à ce jeu, essayez de le réouvrir.';

  @override
  String get openFileFailed =>
      'Vous ne pouvez pas ouvrir le fichier.Choisissez à nouveau.';

  @override
  String get stopPlaybackFailed =>
      'Je n\'arrive pas à arrêter de jouer. essayez de revenir.';

  @override
  String get volume => 'Volume';

  @override
  String get brightness => 'Luminosité';

  @override
  String rewind(int seconds) {
    return 'Reculer de $seconds secondes';
  }

  @override
  String get pause => 'Mettre en pause';

  @override
  String get play => 'Lire';

  @override
  String forward(int seconds) {
    return 'Avancer de $seconds secondes';
  }

  @override
  String get playbackSpeed => 'Vitesse de lecture';

  @override
  String get morePlaybackSettings => 'Plus de réglages de lecture';

  @override
  String get lockControls => 'Contrôle de verrouillage';

  @override
  String get playerVolume => 'Volume du lecteur';

  @override
  String get playerEmpty => 'Ouvrez une vidéo pour la regarder';

  @override
  String get back => 'Retour';

  @override
  String get playbackFailed =>
      'Impossible de lire ce fichier. Vérifiez-le ou essayez-en un autre.';

  @override
  String get boost => '2× temporaire · Relâchez pour revenir';

  @override
  String get unlockControls => 'Déverrouiller les contrôles';

  @override
  String get saving => 'Enregistrement…';

  @override
  String get loading => 'Chargement…';

  @override
  String watchProgress(int position, int duration) {
    return 'Vue : $position / $duration min';
  }

  @override
  String metadataProgressLabel(int done, int total) {
    return 'Trouver des informations médias $done/$total';
  }

  @override
  String watchedMinutes(int minutes) {
    return ' · $minutes min visionnées';
  }

  @override
  String localResource(String progress) {
    return 'Fichier local (accès vérifié lors de la lecture)$progress';
  }

  @override
  String setupResource(String progress) {
    return 'Configurer ou activer la source$progress';
  }

  @override
  String removeBindingDescription(int count) {
    return 'Cette source contient $count éléments liés. Sa suppression efface les entrées, la progression et les informations des éléments présents uniquement ici. Les fichiers d’origine sont conservés.';
  }

  @override
  String disableSourceDescription(int playing, int running) {
    return '$playing jouant, $running demandes en cours. La lecture peut être terminée. Cette source arrête d\'accepter de nouvelles demandes. Les paramètres, favoris et fichiers générés sont conservés.';
  }

  @override
  String deleteSourceDescription(int fileSources, int playing, int running) {
    return 'Les réglages de connexion, les identifiants et les $fileSources sources de fichiers seront supprimés avec leurs entrées, leur progression et leurs informations multimédias. Les fichiers d’origine sont conservés. Les lectures en cours ($playing) et les requêtes en cours ($running) peuvent se terminer.';
  }

  @override
  String deleteNamedSource(String name) {
    return 'Résumé $name ?';
  }

  @override
  String numberedAudioTrack(int id) {
    return 'Track audio $id';
  }

  @override
  String remainingTime(String time) {
    return '$time Résultats';
  }

  @override
  String readSpeed(String speed) {
    return '$speed Mo/s';
  }

  @override
  String get plRemoteBadge => 'Distant';

  @override
  String get plRemoteBadgeTip =>
      'Streaming via l\'accès à distance. Utilisation du trafic de serveur.';

  @override
  String get notVerified => 'Pas encore vérifié';

  @override
  String get disabled => 'handicapés';

  @override
  String get pendingApply => 'attendant';

  @override
  String get applied => 'appliquée';

  @override
  String get applyFailed => 'ne peut pas s\'appliquer';

  @override
  String get credentialsMissing => 'Signature requise';

  @override
  String get credentialsReady => 'Crédits sauvés';

  @override
  String get localSource => 'Fichier local';

  @override
  String get credentialsUnknown => 'Statut de créance inconnu';

  @override
  String get screenOrientation => 'Orientation de l\'écran';

  @override
  String get orientationSystem => 'Suivre le système';

  @override
  String get orientationPortrait => 'Portrait';

  @override
  String get orientationLandscape => 'paysage';

  @override
  String get videoRotation => 'Vidéo de rotation';

  @override
  String get rotationOriginal => 'Les origines (0°)';

  @override
  String get sourceReady => 'prêt';

  @override
  String get sourceConnectionFailed => 'Connexion échouée';

  @override
  String get sourceInitialized => 'Prêt à tester la connexion';

  @override
  String get sourceSaved => 'Enregistré · Non encore vérifié';

  @override
  String get credentialsNotRequired => 'Aucune créance requise';

  @override
  String get credentialsUnverified => 'Crédits sauvegardés · Non vérifié';

  @override
  String get credentialsExpiring => 'Token expire dans les 7 jours';

  @override
  String get credentialsExpired => 'Le token est écoulé';

  @override
  String get credentialsRejected =>
      'Authentification échouée · Mise à jour des créances';

  @override
  String get credentialsVerified => 'Connexion vérifiée';

  @override
  String get playbackPosition => 'Position de lecture';

  @override
  String get shadHours => 'Heures';

  @override
  String get shadMinutes => 'Minutes';

  @override
  String get shadSeconds => 'Secondes';

  @override
  String get shadPeriod => 'Période';

  @override
  String get shadMorning => 'AM';

  @override
  String get shadSelectDate => 'Sélectionner une date';

  @override
  String get shadCut => 'Couper';

  @override
  String get shadCopy => 'Copier';

  @override
  String get shadPaste => 'Coller';

  @override
  String get shadSelectAll => 'Tout sélectionner';

  @override
  String get shadDone => 'Terminé';

  @override
  String scanFoundMedia(int n) {
    return '$n fichiers médias trouvés';
  }

  @override
  String get detailOverview => 'Surveillance';

  @override
  String get detailCast => 'Distribution';

  @override
  String get detailDirectors => 'Directeur';

  @override
  String seasonLabel(int n) {
    return 'Série $n';
  }

  @override
  String episodeLabel(int n) {
    return 'Épisode $n';
  }

  @override
  String get detailNoEpisodes => 'Pas encore d’épisode.';

  @override
  String get detailExtras => 'Extrême';

  @override
  String get metadata => 'Métaphysique';

  @override
  String get metadataIdentify =>
      'Identifier ou rechercher une autre correspondance';

  @override
  String get metadataImport => 'Importation NFO et œuvres d\'art de ce dossier';

  @override
  String get metadataRefresh => 'Actualiser les informations associées';

  @override
  String get metadataSource => 'Sources du champ';

  @override
  String get metadataFilename => 'Nom du fichier';

  @override
  String get metadataQuery => 'Titre ou nom';

  @override
  String get metadataYear => 'Année (facultatif)';

  @override
  String get metadataProviderId => 'TMDB ID (facultatif)';

  @override
  String get metadataLanguage => 'Langage des métadonnées';

  @override
  String get metadataToken => 'TMDB token d\'accès à la lecture';

  @override
  String get metadataConfigure => 'Configuration TMDB';

  @override
  String get metadataPrivacy =>
      'Identifie les médias automatiquement. Seuls les titres, les années, les identifiants et la langue sont envoyés à TMDB.';

  @override
  String get metadataSaved => 'TMDB configuration sauvegardée';

  @override
  String get metadataCandidates => 'Choisir un travail';

  @override
  String get metadataChooseChildren => 'Choisir une saison et un épisode';

  @override
  String get metadataConfirm => 'Confirmez ce match';

  @override
  String get metadataKeepLocks =>
      'Des détails verrouillés, des œuvres d\'art, des progrès de lecture et des versions multimédia sont conservés.';

  @override
  String get metadataOverview => 'Surveillance';

  @override
  String get metadataOriginalTitle => 'Titre original';

  @override
  String get metadataGenres => 'Genres';

  @override
  String get metadataEdit => 'Éditer et verrouiller les détails';

  @override
  String get metadataRestore => 'Utiliser la valeur automatique';

  @override
  String get metadataArtwork => 'Choisir l’art';

  @override
  String get metadataArtworkLocked => 'L’artiste fermé';

  @override
  String get metadataReset => 'Résistance du match';

  @override
  String get metadataResetDescription =>
      'Cela supprime les détails importés et la correspondance. Vos modifications, vos œuvres d\'art verrouillées et vos données de lecture sont conservées.';

  @override
  String get metadataClearCache => 'Vider le cache d’images';

  @override
  String get metadataBatch => 'Importer des métadonnées de bibliothèque';

  @override
  String get metadataBatchDone =>
      'Importation des métadonnées de la bibliothèque terminée. Voir chaque élément pour le statut.';

  @override
  String get metadataUnmatched => 'Aucune méta-donnée trouvée';

  @override
  String get metadataAwaiting => 'Choisir un match';

  @override
  String get metadataCompleted => 'Métaphore sauvée';

  @override
  String get metadataCancelled =>
      'Annulé ou interrompu; les informations enregistrées sont conservées';

  @override
  String get metadataBusy => 'En regardant les métadonnées...';

  @override
  String get metadataNotStarted => 'pas identifié';

  @override
  String get metadataFailed =>
      'Les métadonnées ne peuvent pas être lues. Les médias existants restent disponibles.';

  @override
  String get metadataConflict =>
      'Les détails des médias indiquent différents titres. Choisissez le bon match.';

  @override
  String get metadataStale =>
      'Les informations ont changé pendant le lookup. Rechercher à nouveau.';

  @override
  String get metadataAuth => 'Configurez un jeton d\'accès valide TMDB read.';

  @override
  String get metadataOffline =>
      'La requête réseau a échoué.Veuillez réinitialiser lorsque vous êtes connecté.';

  @override
  String get metadataPermission =>
      'La source ne permet pas de lire cette annexe.';

  @override
  String get metadataRateLimited =>
      'Il y a trop de TMDB demandes. réessayez plus tard.';

  @override
  String get metadataMissingSource => 'Fichier source manquant';

  @override
  String get metadataForgetToken => 'Supprimer le token TMDB';

  @override
  String get metadataTokenSaved => 'TMDB token enregistré sur cet appareil.';

  @override
  String get metadataTokenMissing => 'No TMDB token configuré.';

  @override
  String get metadataTokenStatusSaved => 'Enregistré';

  @override
  String get metadataTokenStatusMissing => 'pas fixé';

  @override
  String get metadataSearch => 'Recherche TMDB';

  @override
  String get aiAssistant => 'Assistant';

  @override
  String get aiPrivacyNotice =>
      'Vos messages, le contexte sélectionné et les résultats des outils vont au fournisseur de modèle que vous avez configuré.';

  @override
  String get aiWelcome =>
      'Demandez-moi de trouver des médias, de continuer à regarder ou de contrôler la lecture. Configurez un modèle pour commencer.';

  @override
  String get aiYou => 'vous';

  @override
  String get aiToolResult => 'Résultat de l\'outil';

  @override
  String get aiConfirmAction => 'Confirmez ce changement';

  @override
  String get aiApprove => 'Approuvez';

  @override
  String get aiInputHint => 'Que aimeriez-vous regarder ?';

  @override
  String get aiStop => 'Arrêter de générer';

  @override
  String get aiSend => 'Envoyer';

  @override
  String get aiToolFailed => 'L\'outil n\'est pas terminé';

  @override
  String get aiConfigureFirst =>
      'Dans les paramètres de modèle, entrez le nom du modèle API URL et la touche API.';

  @override
  String get aiSendFailed =>
      'Impossible d\'envoyer. Vérifiez la longueur d\'entrée et réessayez.';

  @override
  String get aiCancelled =>
      'Génération arrêtée. Les actions terminées sont conservées.';

  @override
  String get aiTimeout =>
      'La demande est terminée.Les actions terminées sont conservées.';

  @override
  String get aiBudgetReached =>
      'Limitation de tour atteinte. Les résultats complets sont conservés.';

  @override
  String get aiProviderFailed =>
      'La demande au modèle a échoué. Vérifiez la clé API, l’URL et le modèle.';

  @override
  String get aiInterrupted =>
      'L\'application a fermé avant que cela ne soit terminé. Les actions ne seront plus exécutées.';

  @override
  String aiTokenUsage(int count) {
    return 'Les jetons rapportés : $count';
  }

  @override
  String get aiModelSettings => 'Modèles de réglages';

  @override
  String get aiProviderDescription =>
      'OpenAI-compatible API.Les clés sont stockées sur cet appareil.';

  @override
  String get aiEndpoint => 'API URL';

  @override
  String get aiModel => 'Nom de modèle';

  @override
  String get aiApiKey => 'API clés';

  @override
  String get aiKeyRequired => 'Entrez une clé API';

  @override
  String get aiKeySaved => 'Laisser vide pour conserver la clé enregistrée';

  @override
  String get aiSaveFailed =>
      'Impossible d\'enregistrer. Vérifiez la configuration et l\'accès au magasin des créances.';

  @override
  String aiExecuting(String name) {
    return 'Résultats $name';
  }

  @override
  String get aiAuthenticationFailed =>
      'Vérifiez que votre clé API et URL proviennent du même fournisseur.';

  @override
  String get aiRateLimited =>
      'La limite de taux du fournisseur a été atteinte. Réessayez plus tard.';

  @override
  String get aiRequestRateLimited =>
      'Les demandes sont trop fréquentes.Attendez une minute et réessayez.';

  @override
  String get aiDailyQuotaExceeded =>
      'Essayez de nouveau demain, ou utilisez votre propre service de modèle dans les paramètres.';

  @override
  String get aiProviderBusy =>
      'Le service de modèle est occupé. Essayez à nouveau plus tard.';

  @override
  String get aiProtocolMismatch =>
      'Cette URL d’API ou ce modèle ne prend pas en charge la demande. Consultez les résultats du test de connexion.';

  @override
  String get aiTextToolCall =>
      'Le modèle a toujours renvoyé les appels d\'outils sous forme de texte après le retrying. Vérifiez si le modèle et l\'outil d\'assistance API appellent.';

  @override
  String get metadataAutomaticQueued => 'Cahier pour l’identification';

  @override
  String get metadataAutomaticWaitingConfig =>
      'Ajoutez un jeton valide TMDB pour trouver automatiquement les informations sur les médias.Local NFO importation et lecture sont toujours disponibles.';

  @override
  String get metadataAutomaticRetry => 'Retour sur les lookups inachevés';

  @override
  String metadataAutomaticStatus(
    int queued,
    int running,
    int waiting,
    int failed,
  ) {
    return 'Recherche en arrière-plan · $queued en attente · $running en cours · $waiting à confirmer · $failed en échec';
  }

  @override
  String get fileSources => 'Fichiers sources';

  @override
  String get nameFileSource => 'Nom de cette source de fichier';

  @override
  String get fileSourceEnable => 'permet';

  @override
  String get fileSourceDisable => 'handicapés';

  @override
  String get fileSourceDisabled => 'handicapés';

  @override
  String get noFileSources =>
      'Aucune source de fichier.Ajouter un dossier pour créer votre bibliothèque.';

  @override
  String get removeFileSourceConfirm => 'Supprimer cette source de fichier ?';

  @override
  String get libraryEmptyNoMedia =>
      'Aucun média n\'a été trouvé. Réessayez ou vérifiez vos noms de fichiers.';

  @override
  String get chooseFolderDescription =>
      'Sélectionnez un dossier comme source de fichier. Le scan ajoute des médias à votre bibliothèque sans le télécharger.';

  @override
  String get confirmFolder => 'Utilisez ce dossier';

  @override
  String get libraryNoFileSources =>
      'Aucune source de fichier.Ajouter un dossier à une connexion sous Sources.';

  @override
  String get sourceTabConnections => 'Les connexions';

  @override
  String get sourceTabFileSources => 'Fichiers sources';

  @override
  String get aiNewChat => 'Nouvelle conversation';

  @override
  String get aiChatHistory => 'Conversations';

  @override
  String get aiShowMedia => 'Afficher le contenu Home';

  @override
  String get aiExpandChat => 'Expansion à domicile';

  @override
  String get aiLatest => 'Revenir au dernier';

  @override
  String get aiDraftNext =>
      'Réponse : Vous pouvez rédiger votre prochain message.';

  @override
  String get aiSuggestMedia => 'Aidez-moi à trouver un film';

  @override
  String get aiSuggestResume => 'Où ai-je quitté le';

  @override
  String get aiToolPreparing => 'Préparation';

  @override
  String get aiToolRunning => 'courir';

  @override
  String get aiToolWaiting => 'En attente de confirmation';

  @override
  String get aiToolSucceeded => 'complétée';

  @override
  String get aiToolCancelled => 'Non exécuté ou annulé';

  @override
  String get aiActionExpired =>
      'Cette action n\'est plus disponible. Sélectionnez à nouveau.';

  @override
  String get aiRemoteImageBlocked => 'Images à distance non chargées';

  @override
  String get aiOpenLink => 'Un lien extérieur ?';

  @override
  String get aiLinkBlocked => 'Ce lien ne peut pas être ouvert';

  @override
  String get aiTaskSubmitted => 'Tâche soumise';

  @override
  String get aiPartialFailure => 'Certaines sources sont indisponibles';

  @override
  String get aiMoreResults =>
      'Plus de résultats sont disponibles. Demander de voir une autre page.';

  @override
  String get aiNoResults => 'Aucun résultat correspondant';

  @override
  String get aiUntitledChat => 'Nouvelle conversation';

  @override
  String get aiHistoryEmpty => 'Pas encore de conversations';

  @override
  String get aiReplying => 'Répondre...';

  @override
  String get aiToolSummary =>
      'Les actions et les résultats proviennent des services locaux';

  @override
  String get aiEarlier => 'Télécharger les messages précédents';

  @override
  String get anonymousHelp =>
      'Laisser le nom d\'utilisateur et le mot de passe vides pour un accès anonyme.';

  @override
  String get s3AccessKey => 'Clé d\'accès ID';

  @override
  String get s3SecretKey => 'La clé d’accès secrète';

  @override
  String get s3AnonymousHelp => 'Les buckets publics n’ont pas besoin de clés.';

  @override
  String get s3Region => 'Région (facultatif, US-East-1 par défaut)';

  @override
  String get s3PathHint => 'bucket/optional-prefix, par exemple médias/films';

  @override
  String get remotePathHint => 'e.g. médias/films; laisser vide pour la racine';

  @override
  String get dlnaSearch => 'Recherche réseau local';

  @override
  String get dlnaSearching => 'Recherche...';

  @override
  String get dlnaNoDevices =>
      'Vous pouvez entrer manuellement la description de l\'appareil URL.';

  @override
  String get dlnaDevice => 'appareil';

  @override
  String get dlnaAddress => 'Description de l\'appareil URL';

  @override
  String get dlnaAddressHelp =>
      'Remplis lorsque vous choisissez un appareil découvert; vous pouvez également l\'entrer manuellement.';

  @override
  String get aiOpenExternal => 'Lien ouvert';

  @override
  String get serverBrowseAll => 'tout';

  @override
  String get serverUnavailable => 'Je n\'arrive pas à ce serveur';

  @override
  String get serverEmpty => 'Rien ici encore';

  @override
  String get serverLoadMore => 'Charger plus';

  @override
  String get localLibrary => 'Bibliothèque locale';

  @override
  String get remoteHomeAccess => 'Accès à distance à domicile';

  @override
  String get remoteProxy => 'Le service (frpc proxy)';

  @override
  String get remoteNoProxies =>
      'Aucun service distant n\'est disponible. Rejoignez un espace dans Paramètres → Espace partagé, puis rafraîchissez les services distants.';

  @override
  String remoteProxyMissing(String name) {
    return '$name (manque dans les paramètres de l\'application)';
  }

  @override
  String get remoteLanAddress => 'Adresse : LAN HTTPS';

  @override
  String get remoteLanFingerprint => 'Certificat de service LAN SHA-256';

  @override
  String get remoteLanIdentityHelp =>
      'Confirmez l\'empreinte digitale hexadécimale de 64 chiffres via un canal de confiance.';

  @override
  String get remoteAutomatic =>
      'Automatique : vérifié LAN, autrement à distance';

  @override
  String get remoteLocalOnly => 'LAN seulement';

  @override
  String get remoteRemoteOnly => 'Remote uniquement';

  @override
  String get developerMode => 'Développeur de mode';

  @override
  String get developerModeDescription => 'Découvrez les outils de débogage.';

  @override
  String get debugToolsSwitch => 'Les outils de débogage';

  @override
  String get developerEntryUnlocked =>
      'Les options développeur sont désormais visibles dans les réglages.';

  @override
  String get developerEntryAlreadyUnlocked =>
      'L\'entrée de développeur est déjà affichée.';

  @override
  String developerUnlockRemaining(int count) {
    return 'Touchez encore $count fois pour afficher les options de développement';
  }

  @override
  String get metadataConfigureInSettings =>
      'Ajoutez un jeton d’accès en lecture dans Réglages → TMDB pour lancer une recherche.';

  @override
  String get scrapeManagement => 'Métadonnées importées';

  @override
  String get scrapedCount => 'Éléments avec des métadonnées importées';

  @override
  String scrapedCountValue(int count) {
    return '$count éléments';
  }

  @override
  String get scrapeStorage => 'Stockage utilisé';

  @override
  String scrapeStorageDetail(String database, String artwork) {
    return 'Base de données $database · Cache d\'image $artwork';
  }

  @override
  String get scrapeLoading => 'Calcul en cours…';

  @override
  String get scrapeClear => 'Effacer les métadonnées importées';

  @override
  String get scrapeClearHint =>
      'Supprime les détails TMDB et NFO et les affiches cachées.';

  @override
  String get scrapeClearTitle => 'Effacer les métadonnées importées ?';

  @override
  String get scrapeClearDescription =>
      'Les informations TMDB et NFO, les correspondances et les affiches téléchargées seront supprimées définitivement. Les vidéos, la progression de lecture, les informations du serveur et vos modifications sont conservées. La recherche automatique reprend si TMDB est configuré.';

  @override
  String get scrapeCleared => 'Les métadonnées importées ont été effacées.';

  @override
  String get scrapeClearFailed =>
      'Impossible d’effacer les données. Réessayez plus tard.';

  @override
  String get artworkCacheLimit => 'Limite du cache d’images';

  @override
  String get artworkCacheLimitDescription =>
      'Quand le cache est plein, les téléchargements les plus anciens sont supprimés. Les images verrouillées sont conservées.';

  @override
  String get metadataProgressDone => 'Media Lookup complet';

  @override
  String get edit => 'Modifier';

  @override
  String get refresh => 'Refresque';

  @override
  String get addFileSourceShort => 'Ajoutez des fichiers';

  @override
  String shelfViewAll(int count) {
    return 'Tout le monde $count';
  }

  @override
  String get recentlyAdded => 'Récemment ajouté';

  @override
  String get homeFeatured => 'À la une';

  @override
  String get homeHeroDetails => 'Détails';

  @override
  String get detailResume => 'Résumé';

  @override
  String detailResumeEpisode(int season, int episode) {
    return 'Reprendre S$season · É$episode';
  }

  @override
  String detailPlayEpisode(int season, int episode) {
    return 'Lire S$season · É$episode';
  }

  @override
  String detailMinutesLeft(int n) {
    return '$n min à partir de';
  }

  @override
  String detailVersionTag(String tag) {
    return 'Version : $tag';
  }

  @override
  String get detailStarring => 'Avec';

  @override
  String get detailSource => 'source';

  @override
  String get detailMore => 'plus';

  @override
  String get tvShows => 'TV Événements';

  @override
  String seasonCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n saisons',
      one: '1 saison',
    );
    return '$_temp0';
  }

  @override
  String seasonEpisodeShort(int season, int episode) {
    return 'S$season É$episode';
  }

  @override
  String get detailCastAndCrew => 'Distribution et équipe';

  @override
  String get detailGenres => 'Genres';

  @override
  String get detailCollection => 'Collectif';

  @override
  String get detailVersions => 'Les versions';

  @override
  String get detailViewAll => 'Voir tous';

  @override
  String get detailScrollStart => 'Revenir au début';

  @override
  String get detailScrollEnd => 'Jump à la fin';

  @override
  String detailEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count épisodes',
      one: '1 épisode',
    );
    return '$_temp0';
  }

  @override
  String detailMovieCount(int n) {
    return '$n films';
  }

  @override
  String detailRuntime(int n) {
    return '$n minutes de marche';
  }

  @override
  String get markWatched => 'Mark comme observé';

  @override
  String get markUnwatched => 'Mark comme invisible';

  @override
  String get aiMore => 'plus';

  @override
  String get aiGreeting => 'Que aimeriez-vous regarder ce soir ?';

  @override
  String get aiSuggestTonight => 'Un film pour ce soir';

  @override
  String get aiSuggestContinue => 'Continuez ce que je regardais';

  @override
  String get aiSuggestSciFi =>
      'Quelle est la science-fiction dans ma bibliothèque ?';

  @override
  String get aiTestConnection => 'Test de connexion';

  @override
  String get aiCheckingConnection => 'Test de connexion...';

  @override
  String get aiConnectionOk =>
      'Test de connexion passé (pas encore enregistré). Tapez sur Sauvegarder pour appliquer.';

  @override
  String get aiConnectionOkNoTools =>
      'Test de connexion passé sans support d\'outil (pas encore enregistré).';

  @override
  String get aiInvalidSettings =>
      'Entrez un nom de modèle valide HTTPS API URL et un nom de modèle.';

  @override
  String get remoteConnectionMode => 'Mode de connexion';

  @override
  String get ffmpegSnapshotDebug => 'FFmpeg débogage de snapshot';

  @override
  String get ffmpegSnapshotAgain => 'Prenez un autre';

  @override
  String ffmpegSnapshotAt(String time, String duration) {
    return 'Frame au numéro $time de $duration';
  }

  @override
  String ffmpegSnapshotFailed(String reason) {
    return 'Snapshot échoué ($reason)';
  }

  @override
  String get ffmpegUnavailable =>
      'Le processeur FFmpeg n\'est pas disponible dans cette version.';

  @override
  String get asrDebugTitle => 'Audio & sous-titres Debug';

  @override
  String get asrChooseEpisode => 'Choisir un épisode';

  @override
  String get asrSectionResource => 'Ressources actuelles';

  @override
  String get asrSectionInput => 'Entrée';

  @override
  String get asrSectionBackend => 'reconnaissance';

  @override
  String get asrSectionActions => 'actions';

  @override
  String get asrSectionStatus => 'Statut';

  @override
  String get asrSectionAudio => 'Résultats audio';

  @override
  String get asrSectionSubtitles => 'sous-titres';

  @override
  String get asrSectionDebug => 'Débug Info';

  @override
  String get asrTitle => 'Titre';

  @override
  String get asrEpisode => 'épisode';

  @override
  String get asrVersion => 'Version de';

  @override
  String get asrDuration => 'Durée';

  @override
  String get asrUnknown => 'inconnues';

  @override
  String get asrStart => 'Démarrage (s ou mm :ss)';

  @override
  String get asrEnd => 'Fin (s ou mm :ss)';

  @override
  String get asrWhole => 'L’épisode entier';

  @override
  String get asrRangeHint =>
      'Les 60 premières secondes sont sélectionnées. Choisissez Épisode entier pour le traiter.';

  @override
  String get asrWholeUnavailable =>
      'La durée n\'est pas connue. Choisissez une gamme à traiter.';

  @override
  String get asrRangeInvalid =>
      'Choisissez un temps de fin après le début et dans la durée de la vidéo.';

  @override
  String asrChannels(int n) {
    return '$n canaux';
  }

  @override
  String get asrNotDecodable => 'Pas décodé';

  @override
  String get asrEmbedded => 'Le dispositif';

  @override
  String get asrHttp => 'HTTP Services de service';

  @override
  String get asrNoBackends =>
      'Créer un service ou un modèle de reconnaissance.';

  @override
  String get asrChecking => 'Vérifier...';

  @override
  String asrBackendReady(String engine, String revision) {
    return 'Prêt · $engine · modèle $revision';
  }

  @override
  String asrBackendUnavailable(String reason) {
    return 'Non disponible : $reason';
  }

  @override
  String get asrExtractOnly => 'Extrait audio uniquement';

  @override
  String get asrExtractAndTranscribe =>
      'Extrait audio et création de sous-titres';

  @override
  String get asrStagePreparing => 'Préparer les médias';

  @override
  String get asrStageExtracting => 'Extraction audio';

  @override
  String get asrStageUploading => 'Le téléchargement';

  @override
  String get asrStageQueued => 'Cheveté';

  @override
  String get asrStageTranscribing => 'Transcription du discours';

  @override
  String get asrStageFormatting => 'Construction des sous-titres';

  @override
  String get asrCancelling => 'Annulation...';

  @override
  String get asrCancelled => 'annulé';

  @override
  String get asrSucceeded => 'terminé';

  @override
  String asrFailed(String reason) {
    return 'Résultats de recherche : $reason';
  }

  @override
  String get asrAudioTrack => 'Piste';

  @override
  String get asrAudioFormat => 'Formats';

  @override
  String get asrAudioSize => 'taille';

  @override
  String get asrAudioReused =>
      'Utilisation de l\'audio à partir d\'une extraction correspondante';

  @override
  String get asrNoSpeech => 'Aucun discours reconnu dans cette gamme.';

  @override
  String get asrWholeResult => 'L’épisode entier';

  @override
  String asrPartialResult(String start, String end) {
    return 'Catégorie sélectionnée : $start – $end';
  }

  @override
  String get asrSave => 'Sauvegarder le sous-titre';

  @override
  String get asrExport => 'Exportations...';

  @override
  String get asrExported => 'Exporté par .';

  @override
  String get asrSaved =>
      'Recherchez « Reconnaissance » dans la liste des sous-titres.';

  @override
  String get asrSavedPartial =>
      'Enregistré cette gamme. Rechercher « Reconnaissance » dans la liste des sous-titres.';

  @override
  String get asrSaveHint =>
      'Enregistrer avant de quitter pour conserver un nouveau sous-titre. Les sous-titres et la lecture existants restent les mêmes.';

  @override
  String get asrTaskId => 'Tâche ID';

  @override
  String get asrBackendLabel => 'Moteur';

  @override
  String get asrModel => 'Modèle';

  @override
  String get asrEngine => 'moteur';

  @override
  String get asrLanguage => 'Langue (auto / zh / en ...)';

  @override
  String get asrRemoteJob => 'Travail à distance';

  @override
  String get asrError => 'erreur';

  @override
  String get asrContinue => 'Continuez';

  @override
  String get asrWholeTitle => 'Travailler la vidéo complète ?';

  @override
  String asrWholeBody(String duration, String size) {
    return 'Durée $duration, environ $size de l\'audio. Cela peut prendre du temps.';
  }

  @override
  String get asrUploadTitle =>
      'Envoyer de l\'audio à un service de reconnaissance?';

  @override
  String asrUploadBody(String host, String range, String insecure) {
    return 'L’audio de $range sera envoyé à $host. $insecure';
  }

  @override
  String get asrUploadInsecure =>
      'Ce service utilise HTTP, de sorte que votre audio voyage sans cryptage.';

  @override
  String get asrUploadAllow => 'Permet de télécharger';

  @override
  String get asrUploadAuthorized => 'Téléchargements autorisés';

  @override
  String get asrErrorNoAudio => 'Ce fichier n\'a pas de piste audio.';

  @override
  String get asrErrorDurationUnknown => 'Durée inconnue .';

  @override
  String get asrErrorModelMissing => 'Modèle non installé.';

  @override
  String get asrErrorEngineUnavailable =>
      'La reconnaissance sur appareil n\'est pas disponible ici.';

  @override
  String get asrErrorUnreachable => 'Je n\'arrive pas au service.';

  @override
  String get asrErrorUnauthorized =>
      'Le service ne pouvait pas vous connecter. Vérifiez votre jeton d\'accès.';

  @override
  String get asrErrorUploadConsent =>
      'L\'envoi vers ce service n\'a pas été autorisé.';

  @override
  String get asrErrorTls =>
      'Le certificat de service n\'a pas pu être vérifié.';

  @override
  String get asrErrorRemoteStream =>
      'Cette source ne peut pas encore être lu localement.';

  @override
  String get asrErrorTrackChanged =>
      'Le fichier a changé. Sélectionnez à nouveau la piste audio.';

  @override
  String get asrSettingsTitle => 'Reconnaissance du discours';

  @override
  String get asrModelFooter =>
      'Téléchargez un modèle pour l\'utiliser. OpenPlayX vérifie le fichier en premier.';

  @override
  String get asrModelDownload => 'Télécharger';

  @override
  String asrModelDownloading(String done, String total) {
    return 'Téléchargement : $done / $total';
  }

  @override
  String get asrModelDownloadFailed =>
      'Le téléchargement a échoué ou le fichier n\'a pas été vérifié.';

  @override
  String get asrModelImport => 'Importer un fichier de modèle…';

  @override
  String get asrModelImportRejected =>
      'Fichier de modèle inconnu. Vérifiez sa taille ou sa somme de contrôle.';

  @override
  String get asrModelInstalled => 'installé';

  @override
  String get asrModelInUse => 'Installé · en cours d’utilisation';

  @override
  String get asrModelNotInstalled => 'Pas installé';

  @override
  String get asrModelUse => 'Utiliser';

  @override
  String get asrModelRemove => 'Supprimer';

  @override
  String get asrServicesTitle => 'Services de reconnaissance';

  @override
  String get asrAddService => 'Accueil HTTP Services';

  @override
  String get asrEditService => 'Modifier le service';

  @override
  String get asrRemoveService => 'Supprimer';

  @override
  String get asrServicePrivacy =>
      'Télécharge l\'audio avec votre permission ; exclut les liens vidéo et les informations d\'identification NAS.';

  @override
  String get asrServiceName => 'Nom du';

  @override
  String get asrServiceUrl => 'Résultats URL';

  @override
  String get asrServiceToken => 'Télécharger Token';

  @override
  String get asrServiceUrlInvalid =>
      'Entrez un numéro https:// URL sans informations d\'identification (http:// uniquement lorsque cela est autorisé ci-dessous).';

  @override
  String get asrServiceInvalid => 'Vérifiez le modèle et la langue.';

  @override
  String get asrAllowHttp => 'Permettez le simple HTTP (LAN uniquement)';

  @override
  String get asrAllowHttpHint =>
      'L\'audio se déplacerait sans chiffrement. les contrôles de certificat HTTPS ne sont jamais désactivés.';

  @override
  String get asrInstallModel => 'Choisir ou installer un modèle';

  @override
  String get asrRecheck => 'Vérifiez à nouveau';

  @override
  String asrTranscribeBlocked(String reason) {
    return 'Résultats de recherche : $reason';
  }

  @override
  String get embeddedSubtitles => 'Les sous-titres intégrés';

  @override
  String get externalSubtitles => 'Les sous-titres externes';

  @override
  String get recognizedSubtitles => 'Les sous-titres reconnus';

  @override
  String get recognizedSubtitleBadge => 'reconnues';

  @override
  String recognizedSubtitleTitle(String time) {
    return 'Réservé $time';
  }

  @override
  String recognizedSubtitlePartial(String start, String end) {
    return 'Partie $start–$end';
  }

  @override
  String get recognizedSubtitleFull => 'L’épisode entier';

  @override
  String get addSourceConnection => 'Ajouter le lien';

  @override
  String get sourcesDescription =>
      'Connectez un serveur, un lecteur cloud ou un dossier.';

  @override
  String sourceActions(String name) {
    return 'Actions pour $name';
  }

  @override
  String get browseSourceFiles => 'Browse des fichiers';

  @override
  String get sourceAwaitingVerification => 'En attente de vérification';

  @override
  String sourceFileCount(int count) {
    return '$count sources de fichiers';
  }

  @override
  String get sourceRootFolder => 'Follet de racine';

  @override
  String get rescanFileSource => 'Sauveur';

  @override
  String plAbASet(String time) {
    return 'Avis sur le $time';
  }

  @override
  String get plAbClear => 'Le boucleur A-B';

  @override
  String get plAbCleared => 'A-B boucle nettoyée';

  @override
  String get plAbLoop => 'A-B à la boucle';

  @override
  String plAbLooping(String a, String b) {
    return 'Réglages : $a - $b';
  }

  @override
  String get plAbSetA => 'Définir le point A';

  @override
  String get plAbSetB => 'Définir le point B';

  @override
  String get plAdvancedTools => 'Outils avancés row';

  @override
  String get plAspectDefault => 'Par défaut';

  @override
  String get plAspectRatio => 'Format de l’image';

  @override
  String get plAudioDelay => 'Retard audio';

  @override
  String plBoosting(String speed) {
    return '$speed rapide en avant · libérer pour restaurer';
  }

  @override
  String get plDelayHint =>
      'Les valeurs positives reproduisent l\'audio ou affichent des sous-titres plus tard.';

  @override
  String get plExitFullscreen => 'Sortie plein écran';

  @override
  String get plFaster => 'plus rapide';

  @override
  String get plFitBest => 'Ajuster à l’écran';

  @override
  String get plFitFill => 'Remplir l’écran';

  @override
  String get plFitMode => 'Taille de l\'image';

  @override
  String get plFitOriginal => 'Taille originale';

  @override
  String get plFullscreen => 'L’écran complet';

  @override
  String get plGo => 'Allez';

  @override
  String get plInfo => 'infos';

  @override
  String get plInfoDuration => 'Durée';

  @override
  String get plInfoResolution => 'Résolution';

  @override
  String get plInfoTitle => 'Titre';

  @override
  String get plJumpBackMedium => 'Retour 1 minute';

  @override
  String get plJumpExtraShort => '3 secondes de saut';

  @override
  String get plJumpForwardMedium => '1 minute à l\'avant';

  @override
  String get plJumpLong => '5 minutes de saut';

  @override
  String plJumpSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get plJumpToTime => 'Jouer au temps';

  @override
  String get plJumpToTimeInvalid => 'Entrez une heure comme 1:23:45 ou 12:30.';

  @override
  String get plLoadSubtitle => 'Fichier de sous-titres...';

  @override
  String get plLockShort => 'Verrouiller';

  @override
  String get plMediaInfo => 'Infos médias';

  @override
  String get plMenuAudio => 'Audio';

  @override
  String get plMenuPlayback => 'Lecture';

  @override
  String get plMenuSubtitle => 'Sous-titres';

  @override
  String get plMenuVideo => 'Vidéo';

  @override
  String get plMenuView => 'Affichage';

  @override
  String get plMute => 'Mutuelle';

  @override
  String get plMuted => 'muté';

  @override
  String get plNextAudioTrack => 'La prochaine piste audio';

  @override
  String get plNextSubtitle => 'Suivant sous-titre';

  @override
  String get plNormalSpeed => 'Vitesse normale';

  @override
  String get plOrientationShort => 'Rotation';

  @override
  String get plPicture => 'Images';

  @override
  String get plPictureAndSound => 'Image & son';

  @override
  String get plInvertColors => 'Inverser les couleurs';

  @override
  String get plInvertColorsOn => 'Il est';

  @override
  String get plInvertColorsOff => 'hors';

  @override
  String get plInvertColorsUnavailable => 'indisponible';

  @override
  String get plInvertColorsFailed =>
      'Ne peut pas modifier l\'inversion des couleurs de la vidéo.';

  @override
  String get plRepeatMode => 'répétition';

  @override
  String get plRepeatOff => 'Pas de répétition';

  @override
  String get plRepeatOne => 'Répétez cet article';

  @override
  String get plReset => 'Réinitialiser';

  @override
  String get plSettingsAndEffects => 'Paramètres & Effets';

  @override
  String get plShortcuts => 'Raccourcis clavier';

  @override
  String plShortcutJump(String time) {
    return 'Saut $time';
  }

  @override
  String get plSpeedFine => 'Vitesse, réglage fin';

  @override
  String get plPreviousSubtitle => 'Sous-titre précédent';

  @override
  String get plShortcutFocus => 'Commande suivante';

  @override
  String get plShortcutClose => 'Fermer ou revenir d’un niveau';

  @override
  String get plShortcutTimeline => 'Barre de lecture (Tab d’abord)';

  @override
  String get plShortcutPreview => 'Prévisualiser une position';

  @override
  String get plShortcutEnds => 'Prévisualiser début / fin';

  @override
  String get plShortcutCommit => 'Aller à la position';

  @override
  String get plShortcutDiscard => 'Abandonner';

  @override
  String get plShowPosition => 'Afficher la position';

  @override
  String get plSleepEndOfItem => 'À la fin du média';

  @override
  String get plSleepFinished =>
      'La minuterie de veille a mis la lecture en pause';

  @override
  String plSleepMinutes(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get plSleepOff => 'Désactivée';

  @override
  String get plSleepShort => 'Minuterie';

  @override
  String get plSleepTimer => 'Minuterie de veille';

  @override
  String get plSlideToUnlock => 'Slide droit pour déverrouiller';

  @override
  String get plSlower => 'plus lentement';

  @override
  String get plSnapshot => 'Capture d’image';

  @override
  String get plSnapshotFailed => 'Je n\'arrive pas à sauvegarder le snapshot';

  @override
  String plSnapshotSaved(String path) {
    return 'Téléchargement de l\'image : $path';
  }

  @override
  String get plSpeedShort => 'vitesse';

  @override
  String get plStatistics => 'Statistiques';

  @override
  String get plStatsAudio => 'Tampons audio lus / perdus';

  @override
  String get plStatsDemux => 'Débit du démultiplexeur';

  @override
  String get plStatsDecoding => 'Décodage vidéo';

  @override
  String get plDecodingHardware => 'Matériel';

  @override
  String get plDecodingSoftware => 'logiciel';

  @override
  String get plDecodingUnknown => 'inconnues';

  @override
  String get plStatsFrames => 'Images affichées / perdues';

  @override
  String get plStatsInput => 'Débit d’entrée';

  @override
  String get plStatsOverlay => 'Afficher les statistiques';

  @override
  String get plStatsRead => 'Vitesse de lecture des données';

  @override
  String get plStop => 'Stop à';

  @override
  String get plSubtitleDelay => 'Décalage des sous-titres';

  @override
  String get plSync => 'Synchroniser';

  @override
  String get plTimeTooltip =>
      'Cliquez sur: total/rester · Double-cliquez sur: sauter à l\'heure';

  @override
  String get plToggleControls => 'Contrôles d\'affichage / caché';

  @override
  String get plToggleSubtitles => 'Les sous-titres on/off';

  @override
  String get plTrackAudio => 'Audio';

  @override
  String get plTracks => 'Audio et sous-titres';

  @override
  String get plTracksShort => 'Pistes';

  @override
  String get plTrackSubtitle => 'Sous-titre';

  @override
  String get plTrackVideo => 'Vidéo';

  @override
  String get plUnsupported => 'Pas disponible pour ce joueur';

  @override
  String get plZoom => 'Zoom à';

  @override
  String get plZoomOriginal => 'originalement';

  @override
  String get plMenuPlaybackControl => 'Commandes de lecture';

  @override
  String plBoostingShort(String speed) {
    return '$speed avancée rapide';
  }

  @override
  String get plSeekWaiting => 'Déplacement…';

  @override
  String get plSeekBuffering => 'Mise en mémoire tampon…';

  @override
  String get plSeekFailed => 'Échec du déplacement';

  @override
  String get plSeekTimedOut => 'Délai de déplacement dépassé';

  @override
  String plSeekDone(String time) {
    return 'Position : $time';
  }

  @override
  String get plPreciseSeek => 'Position précise';

  @override
  String get plSeekReleaseToCancel => 'Relâcher pour annuler';

  @override
  String get plSeekOrigin => 'Position d’origine';

  @override
  String get plAtStart => 'Déjà au début';

  @override
  String get plAtEnd => 'Déjà à la fin';

  @override
  String get plSwipeUpToLock => 'Swipe Up à Lock';

  @override
  String plSpeedLocked(String speed) {
    return 'Vitesse verrouillée à $speed';
  }

  @override
  String get plExternalSubtitleShort => '+ extérieur';

  @override
  String get listSeparator => ', ';

  @override
  String get remoteAccess => 'Accès à distance';

  @override
  String get remoteHomeAndRoutes => 'Home et routes de connexion';

  @override
  String get remoteImportTitle => 'Configuration à distance';

  @override
  String get remoteImportFooter =>
      'Collez la configuration de l\'application exportée par Relay. Elle prend effet immédiatement après l\'importation.';

  @override
  String get remoteImportPlaceholder => 'Configuration de l\'application JSON';

  @override
  String get remoteImport => 'importations';

  @override
  String get remoteImporting => 'Importation...';

  @override
  String get remoteImported => 'importées et appliquées.';

  @override
  String get remoteClearConfirmTitle => 'Configuration à distance ?';

  @override
  String get remoteClearConfirmMessage =>
      'Supprime la configuration et les informations d\'identification à distance de cet appareil. Importer à nouveau pour restaurer l\'accès à distance.';

  @override
  String get remoteClear => 'clair';

  @override
  String get remoteClearing => 'Nettoyage...';

  @override
  String get remoteCleared => 'Configuration à distance nettoyée.';

  @override
  String get remoteNotImported => 'Pas encore importé';

  @override
  String get remoteNotImportedHint =>
      'Appuyez sur « Importer » pour ajouter une configuration à distance.';

  @override
  String get remoteServerName => 'Nom du serveur';

  @override
  String get remoteCredentials => 'Identifiants';

  @override
  String get remoteCredentialsSecure =>
      'Enregistré dans le système de stockage sécurisé';

  @override
  String get remoteProxyUnused => 'Non utilisé par aucune source';

  @override
  String remoteProxyUsedBy(String sources) {
    return 'Sources : $sources';
  }

  @override
  String remoteProxyPort(int port) {
    return 'Porte $port';
  }

  @override
  String get remoteConnectionDetails => 'Les détails de la connexion';

  @override
  String get remoteRelayServer => 'serveur de relay';

  @override
  String get remoteRelayFooter =>
      'L\'ensemble de l\'application partage cette connexion. Les informations d\'identification sont conservées dans un stockage sécurisé du système.';

  @override
  String get remoteAvailableServices => 'Services disponibles';

  @override
  String get remoteAvailableServicesFooter =>
      'Les services sont fournis par l\'espace actuel. Choisissez un sous Éditer source → Accès à distance à domicile.';

  @override
  String get remoteNeedsAttention => 'Besoin d\'attention';

  @override
  String get remoteSourceProxyMissing =>
      'Ce service n\'est pas disponible à distance dans cet espace.';

  @override
  String get statusConfigured => 'Configuré';

  @override
  String get statusNotConfigured => 'Pas configuré';

  @override
  String get statusAvailable => 'Disponible à';

  @override
  String get statusUnavailable => 'indisponible';

  @override
  String get plgGroupModel => 'Modèles';

  @override
  String get plgGroupExternal => 'Capacités externes';

  @override
  String get plgGroupBuiltIn => 'Capacités construites';

  @override
  String get plgGroupModelDescription =>
      'Configurez le modèle que l\'agent utilise';

  @override
  String get plgGroupExternalDescription =>
      'Services auto-hébergés ou cloud que vous ajoutez';

  @override
  String get plgGroupBuiltInDescription =>
      'Navires avec l\'application, tous ouverts par défaut';

  @override
  String plgCount(int count) {
    return '$count';
  }

  @override
  String extToolCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count outils',
      one: '1 outil',
    );
    return '$_temp0';
  }

  @override
  String plgInstanceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count connexions',
      one: '1 connexion',
    );
    return '$_temp0';
  }

  @override
  String get plgExternalHint =>
      'Entrez une adresse et un jeton pour détecter et configurer automatiquement un service';

  @override
  String get plgExternalEmpty => 'Aucun service extérieur';

  @override
  String get extConfigureTitle => 'Développer des capacités externes';

  @override
  String plgBuiltInHint(int count) {
    return '$count Capacités intégrées. Support intégré signifie que cette application fournit la capacité; les sources distantes ont encore besoin de vérification de la connexion.';
  }

  @override
  String plgShowUnconfigured(int count) {
    return 'Afficher $count non configuré';
  }

  @override
  String get plgHideUnconfigured => 'Ouvrir non configuré';

  @override
  String get plgNoneConfigured => 'Rien n\'est encore configuré';

  @override
  String plgGroupEmpty(String group) {
    return 'N° $group encore';
  }

  @override
  String get plgNoAssistant =>
      'Cette construction ne comprend pas l\'assistant AI';

  @override
  String get plgSelectForDetail =>
      'Sélectionnez un élément pour voir les détails';

  @override
  String get plgDeviceUnsupported => 'Non pris en charge sur cet appareil';

  @override
  String get plgTemporarilyUnavailable => 'Temporairement indisponible';

  @override
  String get plgDisabled => 'Plugin pour handicapés';

  @override
  String plgDisableConfirmTitle(String name) {
    return 'Vous avez désactivé « $name » ?';
  }

  @override
  String get plgImpactIntro =>
      'Les nouvelles appels sont bloqués immédiatement.Les paramètres d\'instance, les sous-titres générés et l\'historique sont conservés.';

  @override
  String plgImpactPlaying(int count) {
    return '$count Les sessions de jeu se poursuivent jusqu\'à la fin de la lecture, puis libèrent leurs connexions.';
  }

  @override
  String plgImpactRunning(int count) {
    return '$count requêtes en cours sont libérées lorsqu\'elles sont terminées.';
  }

  @override
  String plgImpactInstances(String instances) {
    return 'Nombre d’instances concernées : $instances.';
  }

  @override
  String get actionFailedRetry =>
      'Quelque chose ne va pas, s\'il vous plaît réessayez.';

  @override
  String get plgUnavailableReason => 'Pourquoi il est indisponible';

  @override
  String get plgSwitch => 'Activer ou désactiver l’extension';

  @override
  String get plgSwitchOn => 'Accepter de nouveaux appels';

  @override
  String get plgSwitchOff =>
      'Nouveaux appels sont bloqués; les paramètres d\'instance sont conservés';

  @override
  String get plgLocation => 'Courir où';

  @override
  String get plgLocationDevice => 'fonctionne sur cet appareil';

  @override
  String get plgLocationNetwork =>
      'L\'application se connecte depuis cet appareil au stockage que vous avez configuré';

  @override
  String get plgLocationSelfHosted =>
      'L\'application exécute l\'adaptateur sur cet appareil; le travail se fait sur le serveur que vous avez configuré';

  @override
  String get plgLocationCloudApi =>
      'L\'application appelle un nuage API à partir de cet appareil';

  @override
  String get plgDependencies => 'dépendances';

  @override
  String plgDependency(String name, String status) {
    return '$name ($status)';
  }

  @override
  String get plgCapabilities => 'Capacités';

  @override
  String get plgCapabilitiesFooter =>
      'Seules les méthodes que ce plugin met en œuvre sont répertoriées.';

  @override
  String plgInstancesTitle(int count) {
    return 'Réservation de l’eau ($count)';
  }

  @override
  String plgInstanceBusy(int playing, int running) {
    return 'En usage: $playing jouant · $running demandes';
  }

  @override
  String get plgNoInstances => 'Pas de connexion';

  @override
  String get plgOpenSettings => 'Définitions ouvertes';

  @override
  String get plgManageSources => 'Gérer les connexions';

  @override
  String get plgRuntime => 'Statut et diagnostic';

  @override
  String plgRevisions(String saved, String applied) {
    return 'Révision enregistrée $saved · En effet $applied';
  }

  @override
  String get plgNotApplied => 'pas encore';

  @override
  String get plgPendingApply =>
      'Nouveaux paramètres en attente; l\'ancienne révision sert toujours les appels en cours';

  @override
  String plgActivity(int playing, int running) {
    return 'Lecture active $playing · Demandes en cours $running';
  }

  @override
  String plgLastError(String code) {
    return 'Dernière erreur : $code';
  }

  @override
  String get plgRefreshStatus => 'Actualiser l’état';

  @override
  String get plgCopyDiagnostics => 'Copie du diagnostic rédigé';

  @override
  String get plgCopyDiagnosticsHint =>
      'Pas d’adresses, de comptes, de chemins ou de clés';

  @override
  String get plgDiagnosticsCopied => 'Diagnostique copiée';

  @override
  String get extConnectionOk => 'Connexion OK';

  @override
  String extRemoveConfirmTitle(String name) {
    return 'Vous voulez supprimer « $name » ?';
  }

  @override
  String get extRemoveConfirmMessage =>
      'Cela supprime l\'adresse et le jeton de l\'application. les données du serveur restent telles qu\'elles sont.';

  @override
  String get extNeedsRecheck => 'Utilisez des outils de rafraîchissement pour';

  @override
  String extToolAiUnavailable(String problem) {
    return 'Non disponible pour AI: $problem';
  }

  @override
  String get extToolNeedsConfirm => 'Demander votre confirmation d\'abord';

  @override
  String get extAiServiceUnavailable =>
      'Le service n\'est pas disponible, donc AI ne peut pas l\'appeler en ce moment';

  @override
  String get extAiNeedsRecheck =>
      'Sélectionnez « Actualiser les outils » pour charger leurs détails.';

  @override
  String extAiSummary(int usable, int total) {
    return 'AI peut utiliser $usable des outils $total. Vous confirmerez d\'abord les modifications.';
  }

  @override
  String get extRemoved => 'Cette capacité extérieure a été supprimée';

  @override
  String extVersion(String version) {
    return 'La version $version';
  }

  @override
  String get extAiCalls => 'AI Téléphones';

  @override
  String extToolsTitle(int count) {
    return 'Les outils ($count)';
  }

  @override
  String get extNoTools => 'Pas d’outils';

  @override
  String get extRecheck => 'Outils de rafraîchissement';

  @override
  String get extCheckAccess => 'Vérifier l\'accès au service';

  @override
  String get extConnecting => 'Connecter et détecter...';

  @override
  String extAdded(String name) {
    return 'Ajout de « $name »';
  }

  @override
  String get extConfigureFooter =>
      'Entrez l\'adresse du service et le jeton. L\'application utilise MCP pour trouver les outils du service.';

  @override
  String get extOfficialProviders => 'fournisseurs officiels';

  @override
  String get extOfficialTvmaze =>
      'Rechercher TV émissions et épisodes à venir. Recherches aller directement à TVmaze.';

  @override
  String get extOfficialAnilist =>
      'Recherchez des informations publiques sur l\'anime. Les requêtes vont directement à AniList.';

  @override
  String get extOfficialTavily =>
      'Recherchez sur le web avec votre propre clé Tavily et la quote.';

  @override
  String get extOfficialEnable => 'permet';

  @override
  String get extOfficialConnectTavily => 'Connexion avec Tavily';

  @override
  String get extOfficialGetKey => 'Trouver une clé API';

  @override
  String get extOfficialKey => 'Télécharger API clé';

  @override
  String get extOfficialKeyNotice =>
      'OpenPlayX conserve la clé API uniquement pour la session de l\'application en cours. Entrez-la à nouveau après avoir quitté l\'application.';

  @override
  String get tavilyGetKeyStep => 'Télécharger le fichier Tavily API';

  @override
  String get tavilyGetKeyStepHint =>
      'Connectez-vous au tableau de bord Tavily et copiez votre clé API.';

  @override
  String get tavilyConnectStep => '2 - Appuyez sur la clé et connectez-vous';

  @override
  String get tavilyConnectStepHint =>
      'Insérez la clé dans le champ ci-dessus, puis sélectionnez Vérifier et connecter.';

  @override
  String get extOfficialVerify => 'Vérifier et connecter';

  @override
  String get extOfficialQuota =>
      'Le service a atteint sa limite de demande ou son quota. Réessayez plus tard.';

  @override
  String get extOfficialUpdateKey => 'Mise à jour API clé';

  @override
  String get extOfficialEnableTvmaze => 'Permettre la télévision';

  @override
  String get extOfficialEnableAnilist => 'Permettre l’anonymat';

  @override
  String get extOfficialSearchTvmaze => 'Recherche TVMAZE';

  @override
  String get extOfficialSearchAnilist => 'Recherche de l\'anonymat';

  @override
  String get extOfficialSearchTavily => 'Recherche de Tavily';

  @override
  String get extPresets => 'Composé de OpenPlayX';

  @override
  String get extPresetHint => 'Appuyez sur Add.No address or token needed.';

  @override
  String get extServiceAddress => 'Adresse de service';

  @override
  String get extAccessToken => 'Télécharger Token';

  @override
  String get extNameOptional => 'Nom de famille (facultatif)';

  @override
  String get extDetected => 'détecté';

  @override
  String get extTools => 'outils';

  @override
  String get extConnect => 'Connecter et détecter';

  @override
  String get scanStatusPending => 'Pas scané';

  @override
  String get scanStatusScanning => 'Scanner';

  @override
  String get scanStatusDone => 'Scan complet';

  @override
  String get scanStatusFailed => 'Le scan échoue';

  @override
  String get scanStatusInterrupted => 'Le scanner interrompu';

  @override
  String get scanRescanHint => 'Veuillez scanner à nouveau';

  @override
  String get libraryDbTooNew =>
      'La bibliothèque a été créée par une version plus récente. Veuillez mettre à jour l\'application.';

  @override
  String get errConfigUnknownFields =>
      'La configuration contient des champs inconnus; l\'original doit être conservé.';

  @override
  String get errRemoteKinds =>
      'L\'accès à distance prend actuellement en charge Jellyfin, Emby, Plex et SMB.';

  @override
  String get errRemoteProtocolMismatch =>
      'Le protocole de service à distance ne correspond pas; SMB prend actuellement en charge le mode à distance uniquement.';

  @override
  String get errConfigVersionNoOverwrite =>
      'Version de configuration incompatible; elle ne peut pas être surécrit.';

  @override
  String get errAddressRequired => 'Veuillez saisir une adresse.';

  @override
  String get errTimeoutConcurrency =>
      'Le délai de demande doit être de 1 à 120 secondes et concurrent de 1 à 8.';

  @override
  String get errScopeCount =>
      'Définissez au moins une portée d\'accès ; au maximum 100 portées et 100 exclusions.';

  @override
  String get errScopeRelative =>
      'Les champs et exclusions doivent être des chemins relatifs à l\'intérieur de la racine ; et les chemins absolus ne sont pas autorisés.';

  @override
  String get errBrowseModeUnsupported =>
      'Ce plugin ne prend pas en charge ce mode de navigation.';

  @override
  String get errNoSearchIndex =>
      'Ce plugin ne fournit pas encore de recherche ou d\'indexation de fond.';

  @override
  String get errLibraryNoDirPolicy =>
      'Les sources de bibliothèque ne prennent pas encore en charge les politiques de dossier.';

  @override
  String get errChooseLocalFolder => 'Veuillez choisir un dossier local.';

  @override
  String get errAddressRelativeSegments =>
      'L\'adresse ne peut pas contenir de segments de chemin relatifs.';

  @override
  String get errInvalidServerAddress =>
      'Entrez une adresse de serveur valide ; placez les informations d\'identification dans leurs propres champs.';

  @override
  String get errSmbAddressFormat =>
      'SMB utilise le port standard 445: smb://host/share/optional-folder.';

  @override
  String errUserIdRequired(String kind) {
    return 'Veuillez entrer l\'utilisateur $kind ID.';
  }

  @override
  String get errSftpUsernameRequired =>
      'Veuillez saisir le nom d\'utilisateur SFTP.';

  @override
  String get errServerAddressRequired =>
      'Veuillez saisir l\'adresse du serveur.';

  @override
  String get errInvalidHost =>
      'Entrez un nom d\'hôte ou une adresse de serveur valide IP.';

  @override
  String get errPortRange => 'Le port doit être de 1 à 65535.';

  @override
  String get errSmbPort =>
      'Seul le port standard SMB 445 est pris en charge. Utilisez une adresse sans port personnalisé, par exemple 192.168.1.10 ou smb://192.168.1.10/Movies.';

  @override
  String get errPathDots => 'Le chemin ne peut pas contenir « . » ou « . »';

  @override
  String get errSignInFailed =>
      'Veuillez vérifier le compte et le mot de passe, ou autoriser à nouveau.';

  @override
  String get errAddressRedirected =>
      'L\'adresse redirige. Entrez le point d\'entrée réel du serveur.';

  @override
  String get errCannotConnectService =>
      'Impossible de se connecter au service. Vérifiez l\'adresse et le réseau.';

  @override
  String get errConnectTimeout =>
      'La connexion est terminée.Veuillez réessayer.';

  @override
  String errKindUsernameRequired(String kind) {
    return 'Veuillez entrer le nom d\'utilisateur $kind.';
  }

  @override
  String get errNoValidSignIn =>
      'Le serveur n\'a pas renvoyé un résultat de connexion valide.';

  @override
  String get errPlexSessionExpired =>
      'Votre inscription a expiré.Veuillez vous connecter à nouveau à Plex.';

  @override
  String get errPlexServerUnreachable =>
      'Vous ne pouvez pas vous connecter à ce serveur Plex. Assurez-vous qu\'il est en ligne.';

  @override
  String errDlnaHttp(int status) {
    return 'La requête de l\'appareil DLNA a échoué (HTTP $status).';
  }

  @override
  String get errDlnaForeignHost =>
      'L\'appareil DLNA a renvoyé une adresse sur un autre hôte.';

  @override
  String get errDlnaNotMediaServer =>
      'Cet appareil n\'est pas un serveur de médias (pas de service de répertoire de contenu).';

  @override
  String get errChooseFolder => 'Veuillez sélectionner un dossier.';

  @override
  String get untitled => 'Non classé';

  @override
  String get errChooseVideoOrAudio =>
      'Veuillez sélectionner un élément vidéo ou audio.';

  @override
  String get errNoPlayableAddress => 'Cet article n\'a pas d\'adresse jouable.';

  @override
  String get plexPartMedia => 'médias';

  @override
  String get errPathOutsideRoot =>
      'Le chemin est en dehors de la racine configurée.';

  @override
  String get errOutsideScope =>
      'Ce dossier est situé en dehors de la zone à laquelle cette connexion peut accéder.';

  @override
  String get errAttachmentTooLarge => 'L’attachement trop grand';

  @override
  String errServiceAccessDenied(String service, int status) {
    return '$service accès refusé (HTTP $status). Vérifiez le nom d\'utilisateur et le mot de passe.';
  }

  @override
  String get errFileNotFound => 'Le fichier ou le dossier n\'existe pas.';

  @override
  String errServiceRequestFailed(String service, int status) {
    return '$service demande échouée (HTTP $status).';
  }

  @override
  String get errFtpRefused => 'Le serveur FTP refuse la connexion.';

  @override
  String get errFtpLogin =>
      'FTP - L\'enregistrement a échoué. Vérifiez le nom d\'utilisateur et le mot de passe.';

  @override
  String get errFtpNoBinary =>
      'Le serveur FTP ne prend pas en charge les transferts binaires.';

  @override
  String get errPathChars =>
      'Le parcours contient des personnages non pris en charge.';

  @override
  String get errFtpNoPassive =>
      'Le serveur FTP ne prend pas en charge le mode passif.';

  @override
  String get errFolderNotFoundOrDenied =>
      'Le dossier n\'existe pas ou vous manquez d\'accès.';

  @override
  String get errFtpList => 'FTP ne pouvait pas lister le dossier.';

  @override
  String get errFtpNoResume =>
      'Le serveur FTP ne prend pas en charge la reprise, de sorte que la recherche n\'est pas disponible.';

  @override
  String get errFtpRead => 'Je n\'arrive pas à lire ce fichier FTP.';

  @override
  String get errFtpNoSize =>
      'Le serveur FTP n\'a pas signalé la taille du fichier, il ne peut donc pas jouer.';

  @override
  String get errSftpLogin =>
      'SFTP - L\'enregistrement a échoué. Vérifiez le nom d\'utilisateur et le mot de passe.';

  @override
  String get errSftpDisabled => 'SFTP n\'est pas activé sur le serveur.';

  @override
  String get errPathDenied => 'Aucune autorisation d\'accès à cette voie.';

  @override
  String get errSftpRequest => 'SFTP demande échouée.';

  @override
  String get errSftpConnect => 'SFTP connexion échouée.';

  @override
  String get errSftpPlay => 'Je n\'arrive pas à lire ce fichier SFTP.';

  @override
  String get errChooseFile => 'Veuillez sélectionner un fichier.';

  @override
  String get errConnectionClosed => 'Le lien est fermé.';

  @override
  String get errUnsafeResourceUrl =>
      'Le service de médias a renvoyé une adresse de ressource non sécurisée.';

  @override
  String errMediaServerHttp(int status) {
    return 'La demande de service médias a échoué (HTTP $status). Vérifiez l\'adresse et les informations de confiance.';
  }

  @override
  String get errServerArtworkUnavailable =>
      'L\'art du serveur n\'est pas disponible';

  @override
  String get errImageTooLarge => 'Image trop large';

  @override
  String get errNoPlayableVersion => 'Ce média n\'a pas de version jouable.';

  @override
  String get errReselectVersion =>
      'Retournez à la bibliothèque et sélectionnez une nouvelle version.';

  @override
  String get errServerIdentityMismatch =>
      'L\'identité de l\'élément de serveur ne correspond pas';

  @override
  String plexPartLabel(int index, String container) {
    return 'Fichier $index · $container';
  }

  @override
  String get errNoPlayableFile => 'Ce média n\'a pas de fichier jouable.';

  @override
  String get errMultiPartUnsupported =>
      'Ce média a plusieurs versions ou parties, qui ne peuvent pas être jouées directement encore.';

  @override
  String get errMetadataNotThisServer =>
      'La requête de métadonnées n\'appartient pas à cette instance de serveur';

  @override
  String get errArtworkNotThisServer =>
      'L\'œuvre d\'art n\'appartient pas à cette instance de serveur';

  @override
  String get srcFieldFolder => 'Dossier';

  @override
  String get srcFieldWorkgroup => 'Groupe de travail (facultatif)';

  @override
  String get srcFieldRegion => 'Région (facultatif)';

  @override
  String srcFieldRequired(String field) {
    return 'Veuillez entrer le $field.';
  }

  @override
  String get errResourceNotThisSource =>
      'Cette ressource n\'appartient pas à cette source médiatique.';

  @override
  String get errOutsideAuthorizedFolder =>
      'Le fichier se trouve en dehors du dossier autorisé.';

  @override
  String get errOutsideSmbShare =>
      'Le chemin est en dehors de la partition SMB configurée.';

  @override
  String get errSmbListShares =>
      'Ne peut pas lire la liste de partage. Entrez le chemin du dossier partagé sous « Avancé » et essayez à nouveau.';

  @override
  String get errSmbPlay => 'Je n\'arrive pas à lire ce fichier SMB.';

  @override
  String get errAttachmentNotFound => 'L\'attachement n\'a pas été trouvé';

  @override
  String get errInvalidFileName => 'Nom de fichier non valide.';

  @override
  String get errUnknownWriteShare =>
      'Impossible de dire à quel partage écrire.';

  @override
  String get errOpenPlayXFolderBlocked =>
      'Un fichier du même nom existe dans le partage, de sorte que le dossier OpenPlayX ne peut pas être créé.';

  @override
  String get errTooManySameName =>
      'Trop de fichiers portent le même nom. Rangez d’abord le dossier OpenPlayX.';

  @override
  String get errTempNameConflict =>
      'Conflit de nom de fichier temporaire.Veuillez réessayer.';

  @override
  String get errUploadIncomplete =>
      'Le téléchargement a été incomplet; le fichier temporaire a été rejeté.';

  @override
  String get errSmbWrite =>
      'L\'écriture à SMB a échoué. Assurez-vous que le compte peut écrire à cette partition.';

  @override
  String get errAttachmentTypeOrLimit =>
      'Type d\'annexe ou limite de lecture non pris en charge';

  @override
  String get errSourceMissing =>
      'La source multimédia n\'existe pas ou sa configuration est incompatible.';

  @override
  String get errSourceKindChange =>
      'Le type de source ne peut pas être modifié pendant l\'édition.';

  @override
  String get errTokenRequired => 'Veuillez saisir le jeton d\'accès.';

  @override
  String get srcStatusDisabled => 'handicapés';

  @override
  String get srcStatusReady => 'prêt';

  @override
  String get srcStatusFailed => 'Connexion échouée';

  @override
  String get srcStatusInitialized => 'Prêt à tester la connexion';

  @override
  String get srcStatusSaved => 'Enregistré · Non encore vérifié';

  @override
  String get errArtworkCacheLimit =>
      'Limite de cache d\'image non prise en charge.';

  @override
  String get errExtensions =>
      'Les extensions de fichiers ne peuvent contenir que des lettres, des chiffres, - et +, jusqu\'à 256.';

  @override
  String get errSourceDisabled =>
      'La source multimédia est désactivée ; sa configuration est conservée.';

  @override
  String get errPluginDisabled =>
      'Ce plugin est désactivé ; les paramètres d\'instance sont conservés.';

  @override
  String get errTokenExpired =>
      'Le jeton est expiré.Veuillez mettre à jour les crédentials.';

  @override
  String get errReselectLocalFolder =>
      'Sélectionnez à nouveau le dossier local pour restaurer l\'accès.';

  @override
  String get errCredentialsUnavailable =>
      'Les informations d\'identification ne sont pas disponibles. Inscrivez-vous à nouveau ou mettez-les à jour.';

  @override
  String get errInstanceChanged =>
      'Les paramètres de l\'instance ont changé.Veuillez réessayer.';

  @override
  String get errRequestTimedOut => 'La demande a été dépassée.';

  @override
  String get errSourceUnreachable =>
      'Impossible d\'accéder à la source de médias. Vérifiez l\'adresse, les autorisations et les informations d\'identification.';

  @override
  String get errInvalidPaging => 'Paramètres d’invalidité des pages.';

  @override
  String get errInvalidSearchPaging => 'Recherche ou paging invalide';

  @override
  String get errSearchUnsupported =>
      'Cette source ne prend pas en charge la recherche';

  @override
  String get errMetadataUnsupported =>
      'Cette source ne prend pas en charge la recherche de métadonnées';

  @override
  String get errAttachmentsUnsupported =>
      'Cette source ne prend pas en charge la lecture des pièces jointes';

  @override
  String get errWriteUnsupported =>
      'Cette source ne prend pas en charge l\'écriture.';

  @override
  String get errWriteTimeout =>
      'Les fichiers temporaires commençant par .openplayx- peuvent rester sur le serveur.';

  @override
  String get errSourceProxyMissing =>
      'Ce service à distance n\'est pas disponible dans l\'espace actuel. Vérifiez le service et rafraîchissez dans Paramètres → Accès à distance.';

  @override
  String get errReloadBeforeTest => 'Reload la configuration avant de tester.';

  @override
  String get errTestTimeout => 'Le test de connexion est terminé.';

  @override
  String get errTestFailed =>
      'Le test de connexion a échoué. Vérifiez l\'adresse, les autorisations et les identifiants.';

  @override
  String get errManualScanDisabled =>
      'La numérisation manuelle des fichiers n\'est pas activée pour cette source.';

  @override
  String get errScanLimit => 'La limite de numérisation doit être de 1 à 5000.';

  @override
  String get errScanPageLimit =>
      'La numérisation a atteint la limite de 1000 pages de dossiers.';

  @override
  String get errScanConfigChanged =>
      'Les paramètres de source ont changé pendant le scan.';

  @override
  String get errTooManyQueued =>
      'Il y a trop de requêtes en file d\'attente pour cette source. essayez de nouveau plus tard.';

  @override
  String get credNotRequired => 'Aucune créance de compte nécessaire';

  @override
  String get credMissing => 'Les créations manquantes';

  @override
  String get credConfigured => 'Crédits sauvegardés · Non encore vérifié';

  @override
  String get credExpiring => 'Token expire dans les 7 jours';

  @override
  String get credExpired => 'Le token est écoulé';

  @override
  String get credRejected =>
      'Authentification échouée · Mise à jour des créances';

  @override
  String get credVerified => 'Connexion vérifiée';

  @override
  String get errConfigDbTooNew =>
      'La base de données de configuration locale est une version plus récente. S\'il vous plaît mettre à jour l\'application.';

  @override
  String get errConfigVersionKept =>
      'Version de configuration incompatible; les données d\'origine sont conservées.';

  @override
  String get errInstanceMetaMismatch =>
      'La configuration de l\'instance ne correspond pas à ses métadonnées.';

  @override
  String get errInstanceQuarantined =>
      'La configuration de l\'instance est incompatible ou endommagée ; elle a été isolée et les données d\'origine ont été conservées.';

  @override
  String get errInstanceNoOverwrite =>
      'Une configuration d\'instance avec une version incompatible ne peut pas être surécrite.';

  @override
  String get errConfigChangedElsewhereEdit =>
      'La configuration a été modifiée dans une autre fenêtre.';

  @override
  String get errConfigChangedDelete =>
      'La configuration a été mise à jour. Reload avant suppression.';

  @override
  String get errDefaultInstanceChanged =>
      'Le paramètre source par défaut a été mis à jour. S\'il vous plaît recharger.';

  @override
  String get errSettingsChangedElsewhere =>
      'Les paramètres ont été modifiés dans une autre fenêtre. s\'il vous plaît recharger.';

  @override
  String get pickerVideoAudio => 'Vidéo et audio';

  @override
  String get pickerAllFiles => 'Tous les fichiers';

  @override
  String get errSeriesIdentityConflict =>
      'Les conflits d’identité de la série ou de la saison';

  @override
  String get errInfoChangedReload =>
      'Les informations ont changé. Reload et essayer à nouveau';

  @override
  String get errWorkIdConflict =>
      'Travail ID conflit; confirmation manuelle nécessaire';

  @override
  String get errInvalidFieldValue => 'Valeur de champ invalide';

  @override
  String get errPosterNotThisWork => 'La carte n\'appartient pas à cette œuvre';

  @override
  String get errRemoteConfigVersion =>
      'La configuration d\'accès à distance a une version incompatible ou des champs inconnus.';

  @override
  String get errRemoteOutboundCredential =>
      'Inclure à la fois le paramètre « outbound » et ses créances.';

  @override
  String get errRemoteUuidPlacement =>
      'Le UUID ne peut être stocké que dans la créance.';

  @override
  String get errRemoteCredentialInvalid => 'Invalidité de la distance.';

  @override
  String get errRemoteProxiesInvalid =>
      'Les noms de proxy doivent être non vides et uniques, et remotePort doit être un port valide.';

  @override
  String get errRemotePolicyUnsupported =>
      'La politique de connexion à distance n\'est pas prise en charge.';

  @override
  String get errRemoteLanNeedsHttps =>
      'L\'accès automatique LAN nécessite un point final HTTPS et un certificat SHA-256.';

  @override
  String get errRemoteUnknownField => 'Champ d\'accès à distance inconnu.';

  @override
  String get errRemoteChooseProxy =>
      'Choisissez le proxy à utiliser pour l\'accès à distance.';

  @override
  String get errRemoteEndpoint =>
      'L\'accès à distance nécessite un point final de service valide HTTP(S) ou SMB.';

  @override
  String get errRemoteProxyRef =>
      'Vérifiez le nom de proxy, remotePort et la référence de créance.';

  @override
  String get errRemoteProxyHost =>
      'Hôte proxy ou longueur de configuration non valide.';

  @override
  String get errRemoteTlsName => 'Nom du serveur proxy TLS non valide.';

  @override
  String get errRemoteNeedsVless =>
      'Pour associer l’appareil, configurez une sortie VLESS avec TLS ou REALITY et activez la vérification du certificat.';

  @override
  String get errRemoteCaPrivateKey =>
      'La configuration CA ne peut pas contenir une clé privée.';

  @override
  String get errRemoteRealityPublic =>
      'Le client REALITY stocke uniquement les paramètres publics.';

  @override
  String get errRemoteAuthHeader =>
      'Les en-têtes de transport auth ne peuvent pas être écrites dans la configuration de l\'itinéraire public.';

  @override
  String get errRemoteTlsField =>
      'Champ de configuration TLS non pris en charge.';

  @override
  String get errRemoteConfigTooLarge => 'La configuration est trop large.';

  @override
  String get errRemoteInvalidJson =>
      'Invalid JSON.Pastez les paramètres complets exportés par Relay.';

  @override
  String get errRemoteAppConfigShape =>
      'La configuration de l’App doit être un objet JSON avec seulement « outbound » (objet) et « proxy » (array).';

  @override
  String get errRemoteProxyShape =>
      'Chaque proxy doit avoir uniquement « nom » (string) et « remotePort » (port).';

  @override
  String get errRemoteProxiesEmpty =>
      'Les proxy ne peuvent pas être vides et les noms doivent être uniques.';

  @override
  String get errRemoteOutsideEndpoint =>
      'La demande est en dehors du point final de service autorisé.';

  @override
  String get errRemoteCertMismatch =>
      'Le certificat de service ne correspond pas à l\'identité associée.';

  @override
  String get errRemoteOutsidePaired =>
      'La connexion est en dehors du service associé.';

  @override
  String get errRemoteLanUnreachable =>
      'Le service LAN est inaccessible ou la vérification d\'identité a échoué.';

  @override
  String get errRemoteCellularBlocked =>
      'L\'accès à distance sur mobile est désactivé ou le réseau actuel ne peut pas être déterminé.';

  @override
  String get errRemoteCellularUnknown =>
      'Impossible de déterminer l\'état cellulaire, donc la connexion à distance a été bloquée.';

  @override
  String get errRemoteNoCore =>
      'Cette construction manque du noyau de connexion à distance. Installez une construction qui inclut la sing-box.';

  @override
  String get errRemoteNativeConfigTooLarge =>
      'La configuration de la connexion à distance est trop grande.';

  @override
  String get errRemoteCoreStart =>
      'Le noyau distant n\'a pas pu démarrer. Vérifiez la configuration de l\'itinéraire.';

  @override
  String get rtDisabled => 'handicapés';

  @override
  String get rtUnchecked => 'pas vérifié';

  @override
  String get rtStarting => 'Débutant';

  @override
  String get rtBlocked => 'Besoin d\'attention';

  @override
  String get rtError => 'erreur';

  @override
  String get rtDraining => 'Finir en haut';

  @override
  String get healthLastOk => 'Dernière connexion réussie';

  @override
  String get healthLocal => 'Cet appareil';

  @override
  String get plgDraining =>
      'Nouveaux appels bloqués ; attendre la lecture ou les tâches à terminer';

  @override
  String plgDependencyBlocked(String name) {
    return 'La dépendance « $name » est désactivée ou indisponible';
  }

  @override
  String get plgNoInstanceAdded => 'Aucun lien ajouté';

  @override
  String get plgAllInstancesDisabled =>
      'Toutes les connexions sont désactivées';

  @override
  String get plgInstanceFailing => 'Une connexion échouée';

  @override
  String get plgSomeInstancesBlocked =>
      'Certaines connexions nécessitent une attention';

  @override
  String get plgNfoInstance => 'Règles de fichier adjacentes';

  @override
  String get plgNoTmdb =>
      'Cette construction ne comprend pas les paramètres TMDB';

  @override
  String get plgTmdbInstance => 'TMDB Réglages';

  @override
  String get plgTmdbNoToken => 'Pas de token d\'accès configuré';

  @override
  String get plgNoFfmpeg =>
      'Cette plate-forme ou cette construction n\'inclut pas le traitement des médias FFmpeg';

  @override
  String get plgFfmpegInstance => 'Traitement de l’appareil';

  @override
  String get plgModelNotConfigured => 'Pas de modèle ou de clé configuré';

  @override
  String get plgNoSources =>
      'Cette construction ne comprend pas les sources de médias';

  @override
  String get plgNoAsr =>
      'Cette construction ne comprend pas la reconnaissance de la parole';

  @override
  String plgModelDetail(String model) {
    return 'Modèle $model';
  }

  @override
  String get plgLocalAsrUnavailable =>
      'Le moteur de reconnaissance locale n\'est pas disponible';

  @override
  String get errTmdbTokenRequired => 'Configurer un jeton d\'accès TMDB read';

  @override
  String get errQueryCancelled => 'La requête a été annulée';

  @override
  String get errTmdbResponseTooLarge => 'La réponse TMDB est trop grande';

  @override
  String get errTmdbAuth =>
      'TMDB Authentication échouée. Mettre à jour le jeton';

  @override
  String get errTmdbNotFound => 'L\'article TMDB n\'existe pas';

  @override
  String get errTmdbRateLimited =>
      'Il y a trop de TMDB demandes. réessayez plus tard.';

  @override
  String get errTmdbUnavailable => 'TMDB est temporairement indisponible';

  @override
  String get errTmdbRequestFailed => 'La requête TMDB a échoué';

  @override
  String get errTmdbInvalidResponse => 'Formats de réponse invalides TMDB';

  @override
  String get errTmdbUnreachable =>
      'Impossible de se connecter à TMDB. Vérifier le réseau';

  @override
  String get errTmdbNoAttachments =>
      'TMDB ne lit pas les pièces jointes source';

  @override
  String get errTmdbInvalidIds =>
      'Invalide TMDB ID ou numéro de saison/épisode';

  @override
  String get errIdentifySeriesFirst =>
      'Identifiez d\'abord la série, puis choisissez la saison et l\'épisode';

  @override
  String get errTmdbRefRequired => 'Les détails nécessitent une référence TMDB';

  @override
  String get errTmdbInvalidIdentity =>
      'TMDB Identité ou titre de l\'article invalide';

  @override
  String get errNfoRefRequired =>
      'NFO détails ont besoin d\'une référence d\'annexe';

  @override
  String get errNfoParse => 'Je n\'ai pas pu lire le NFO';

  @override
  String get errNfoTooLarge => 'Le NFO est plus grand que 1 MiB';

  @override
  String get errNfoDtd =>
      'DTD et les déclarations d\'entité ne sont pas autorisées dans NFO';

  @override
  String get errNfoTooManyNodes => 'Le NFO a trop de nœuds';

  @override
  String get errNfoTooDeep => 'Le NFO est niché trop profondément';

  @override
  String get errNfoType => 'Type d\'article non pris en charge NFO';

  @override
  String get errNfoFieldTooLong => 'Un champ NFO est trop long';

  @override
  String get errInvalidMetadataQuery =>
      'Paramètres de requête de métadonnées non valides';

  @override
  String get errMetadataQueryUnsupported =>
      'Cette instance de métadonnées ne prend pas en charge cette requête';

  @override
  String get errMediaKindUnsupported =>
      'Les métadonnées pour ce type de média ne sont pas prises en charge';

  @override
  String get errBackgroundIdentify => 'L’identification de fond échoue';

  @override
  String get errQueryStale => 'La requête a expiré ou a été annulée';

  @override
  String get errTmdbConfigChanged => 'Les réglages TMDB ont changé';

  @override
  String get errRequeryCandidates => 'Recherche des candidats';

  @override
  String get errChooseEpisodeFirst =>
      'Sélectionnez une saison spécifique et un épisode en premier';

  @override
  String get errCandidateNotThisQuery =>
      'Le candidat ne fait pas partie de cette requête';

  @override
  String get errDetailIdentityMismatch =>
      'L\'identité détaillée ne correspond pas';

  @override
  String get errReloadCandidates => 'Récupérer les candidats';

  @override
  String get errInvalidLocalCandidate => 'Candidat local invalide';

  @override
  String get errChooseSeriesFirst => 'Choisir une série d\'abord';

  @override
  String get errConfirmMatchFirst => 'Confirmez le match en premier';

  @override
  String get errCatalogTooLarge =>
      'Le catalogue est trop grand. Rétrécir la portée des métadonnées';

  @override
  String get errCursorStuck => 'Le curseur de paging n\'a pas avancé';

  @override
  String get errEpisodeSeasonMissing => 'La saison de l\'épisode n\'existe pas';

  @override
  String get errSourceConfigChanged => 'La configuration de la source a changé';

  @override
  String get errInvalidYear => 'Année Invalide';

  @override
  String get catSourceBrowse => 'Browse Folders';

  @override
  String get catSourceBrowseDesc =>
      'Liste des dossiers et fichiers de cette source';

  @override
  String get catSourceResolve => 'Jouer';

  @override
  String get catSourceResolveDesc =>
      'Commander l\'élément sélectionné au joueur, strictement lié à son instance';

  @override
  String get catSourceAttachments => 'Lire les attachements';

  @override
  String get catSourceAttachmentsDesc =>
      'Lisez les petits fichiers tels que NFO et les sous-titres externes (dimension limitée)';

  @override
  String get catSearchMedia => 'Recherche médiatique';

  @override
  String get catSearchMediaDesc =>
      'Rechercher des films et des émissions sur le serveur';

  @override
  String get catMetadataLookup => 'Métaphysique';

  @override
  String get catMetadataLookupDesc =>
      'Lire les métadonnées organisées par le serveur de médias';

  @override
  String get catSourceWrite => 'Écrire de nouveaux fichiers';

  @override
  String get catSourceWriteDesc =>
      'Sauvegarder les clips d\'application et les téléchargements externes en tant que nouveaux fichiers dans un dossier source ; ne jamais surécrire les fichiers existants et nécessite une confirmation';

  @override
  String get catSummaryLocal => 'Dossiers sur cet appareil ou montés';

  @override
  String get catSummarySmb => 'Actions Windows et NAS SMB Actions';

  @override
  String get catSummaryWebdav =>
      'Les lecteurs WebDAV dans le cloud ou les dossiers NAS';

  @override
  String get catSummaryFtp => 'FTP Dossiers de serveur';

  @override
  String get catSummarySftp => 'Dossiers serveurs supérieurs à SSH';

  @override
  String get catSummaryS3 => 'S3 - Boîtes de stockage d\'objets compatibles';

  @override
  String get catSummaryPlex => 'Le serveur Plex Media';

  @override
  String get catSummaryJellyfin => 'serveur de médias Jellyfin';

  @override
  String get catSummaryEmby => 'serveur de médias emby';

  @override
  String get catSummaryDlna => 'DLNA serveurs de médias sur le réseau local';

  @override
  String get catDataLocal =>
      'Lisez uniquement les dossiers que vous autorisez.';

  @override
  String get catDataRemote =>
      'L\'application se connecte depuis cet appareil au serveur que vous avez configuré ; les noms de fichiers et de dossiers apparaissent dans les chats AI (uniquement lorsque l\'utilisation de AI est autorisée).';

  @override
  String get catNfoName => 'NFO Méta-données';

  @override
  String get catNfoSummary =>
      'Lire les fichiers .nfo stockés à côté de vos vidéos';

  @override
  String get catNfoToggle =>
      'Effacez ces données dans « Métadonnées importées ». La recherche automatique utilise ce même réglage.';

  @override
  String get catNfoCap => 'Métaphysique locale';

  @override
  String get catNfoCapDesc =>
      'Matches des détails du film en utilisant les fichiers voisins NFO';

  @override
  String get catTmdbSummary =>
      'Voir les films et les émissions de The Movie Database';

  @override
  String get catTmdbToggle =>
      'Supprimer le jeton d\'accès pour arrêter d\'utiliser TMDB. La recherche automatique n\'a pas de commutateur séparé.';

  @override
  String get catTmdbData =>
      'Les recherches envoient le titre et l\'année parsés à TMDB, jamais le contenu du fichier.';

  @override
  String get catTmdbCap => 'Voir les métadonnées';

  @override
  String get catTmdbCapDesc =>
      'Rechercher et correspondre films et émissions; l\'hôte fait l\'écriture';

  @override
  String get catFfmpegName => 'FFmpeg Traitement des médias';

  @override
  String get catFfmpegSummary =>
      'Snapshots, sondage, transcodage et extraction audio';

  @override
  String get catFfmpegData =>
      'Traite les médias sur cet appareil; la sortie est conservée dans le dossier des applications.';

  @override
  String get catProbe => 'Testez';

  @override
  String get catProbeDesc => 'Lire la durée, les codecs et les pistes';

  @override
  String get catTranscode => 'Transcoder';

  @override
  String get catTranscodeDesc => 'Transcoder un nouveau fichier avec un preset';

  @override
  String get dvHdr10LossWarning =>
      'Exportation HDR10 uniquement. Les métadonnées Dolby Vision et la couche d’amélioration ont été retirées. Les détails FEL sont perdus.';

  @override
  String get catDetectSkips => 'Détecter les introns et autres';

  @override
  String get catDetectSkipsDesc =>
      'Comparer l\'audio de la saison localement et corriger les intervalles de saut';

  @override
  String get skipIntro => 'Skip Intro';

  @override
  String get skipOutro => 'Un autre skip';

  @override
  String get skipAdjust => 'Ajustement de l\'intervalle de skip';

  @override
  String get skipStartHere => 'Démarrer à la position actuelle';

  @override
  String get skipEndHere => 'Fin de la position actuelle';

  @override
  String get skipDismiss => 'Masquer pour cette lecture';

  @override
  String get catExtractSubtitle => 'Extrait des sous-titres';

  @override
  String get catExtractSubtitleDesc =>
      'Exporter des pistes de sous-titres de texte intégré ou bitmap';

  @override
  String get catExtractAudio => 'Extrait audio';

  @override
  String get catExtractAudioDesc =>
      'Exporter une piste audio pour la reconnaissance ou le sauvetage';

  @override
  String get catSnapshot => 'Capture d’image';

  @override
  String get catSnapshotDesc => 'Capture du cadre à un moment donné';

  @override
  String get catAsrName => 'Reconnaissance du discours';

  @override
  String get catAsrSummary =>
      'Générer des sous-titres et des transcriptions en langue originale pour les vidéos';

  @override
  String get catAsrCapDesc =>
      'Générer des sous-titres/transcriptions dans la langue originale; pas de traduction';

  @override
  String get catLlmName => 'Modèle chat';

  @override
  String get catLlmSummary =>
      'Fournit le grand modèle de langue pour l\'assistant AI';

  @override
  String get catLlmToggle =>
      'Configurez ou effacez le modèle sous « AI et modèles » ; il ne crée jamais des outils de raisonnement qui s’appellent eux-mêmes.';

  @override
  String get catLlmData =>
      'Le contenu du chat, les résumés de pages et les résultats de l’outil sont envoyés au service de modèle configuré, ce qui peut coûter de l’argent.';

  @override
  String get catLlmCap => 'Chat raisonnable';

  @override
  String get catLlmCapDesc =>
      'Générer des réponses et des appels d\'outils pour l\'assistant AI';

  @override
  String get catCategorySource => 'Sources médiatiques';

  @override
  String get catCategoryMetadata => 'Métaphysique';

  @override
  String get catCategoryMediaProcessing => 'Traitement des médias';

  @override
  String get catCategorySpeech => 'Reconnaissance sous-titrée';

  @override
  String get catLocationNetwork => 'Réseau de stockage';

  @override
  String get catLocationSelfHosted => 'Service auto-hébergement';

  @override
  String get catLocationCloudApi => 'Nombre d\'hébergements API';

  @override
  String get webSearchPresetName => 'Recherche web';

  @override
  String get webSearchCloudHint =>
      'Utilisez la recherche sur le web OpenPlayX sans une clé API.';

  @override
  String get errAssistantConfig =>
      'Entrez une base HTTPS API valide URL (http uniquement pour un serveur sur cet appareil, tel que http://localhost:11434/v1), modèle et limite de sortie (128–16384)';

  @override
  String get errExtRootAddress =>
      'Entrez l\'adresse racine du service, par exemple https://bt.example.com';

  @override
  String get errExtHttpsRequired =>
      'Les adresses publiques doivent utiliser HTTPS ; HTTP est autorisé uniquement pour LAN ou les adresses locales';

  @override
  String get errExtTokenRequired => 'Veuillez entrer le jeton d\'accès';

  @override
  String get errExtTimeout => 'Connexion temporisée';

  @override
  String get errExtUnreachable => 'Impossible de se connecter à cette adresse';

  @override
  String get errExtConnectorKeyMissing =>
      'Aucun jeton d\'accès sur cet appareil. Entrez un ici ou autorisez ce connecteur à synchroniser les mots de passe.';

  @override
  String get errExtTls => 'TLS vérification de certificat échoué';

  @override
  String get errExtTooLarge => 'Le service a renvoyé trop de données';

  @override
  String errExtRejected(String reason) {
    return 'Le service a rejeté la demande: $reason';
  }

  @override
  String errExtError(String code) {
    return 'Le service a renvoyé une erreur ($code)';
  }

  @override
  String get errExtTokenInvalid => 'Invalidité de l\'accès';

  @override
  String get errExtNoMcp => 'Cette adresse n\'offre pas un endpoint MCP';

  @override
  String get errArtworkCancelled =>
      'Le téléchargement de l\'image a été annulé';

  @override
  String get errArtworkQuota => 'Pas assez d\'espace de cache d\'image';

  @override
  String get errArtworkUnauthorized =>
      'L\'adresse de l\'image n\'est pas autorisée';

  @override
  String get errArtworkTypeSize => 'Type ou taille d\'image incorrecte';

  @override
  String get errArtworkEmptyOrLarge => 'L\'image est vide ou trop grande';

  @override
  String get errArtworkContentType =>
      'Type de contenu d\'image non pris en charge';

  @override
  String get errArtworkDecodeSize => 'L\'image décodée est trop grande';

  @override
  String get errArtworkWait => 'Attendre que l\'image termine le chargement';

  @override
  String get errLibraryClosing => 'La bibliothèque est fermée';

  @override
  String get errNameRequired => 'Veuillez entrer un nom';

  @override
  String get errSeasonCycle =>
      'La source a renvoyé une relation saison / épisode circulaire';

  @override
  String get errInvalidPagingShort => 'Invalidité de payer';

  @override
  String get errTitleRequired => 'Veuillez entrer un titre';

  @override
  String get errScanRunning => 'Un scan est déjà en cours.';

  @override
  String get errFileSourceMissing => 'La source de fichier n\'existe pas';

  @override
  String get errFileSourceDisabled => 'La source du fichier est désactivée';

  @override
  String get errSourceScanDisabled =>
      'Le scan n\'est pas activé pour cette source';

  @override
  String get errScanTooLarge =>
      'Le champ de scan est trop grand. Rétrécissez-le';

  @override
  String get errScanBindingChanged =>
      'La connexion ou la source de fichier a changé.';

  @override
  String get errSourceIdentityMismatch =>
      'L\'identité de la source ne correspond pas';

  @override
  String get errSourceCursorStuck =>
      'Le curseur de paginage source n\'a pas avancé';

  @override
  String get errScanIncomplete =>
      'Le scan n\'est pas terminé. Vérifiez la source et réessayez';

  @override
  String get aiToolContextGet => 'Lire la page actuelle';

  @override
  String get aiToolSourceList => 'Liste des sources médiatiques';

  @override
  String get aiToolSourceBrowse => 'Browse Follet';

  @override
  String get aiToolLibraryQuery => 'Recherche bibliothèque';

  @override
  String get aiToolMediaGet => 'Voir les détails des médias';

  @override
  String get aiToolNfoRead => 'Lecture NFO métadonnées';

  @override
  String get aiToolSearchMedia => 'Recherche médiatique';

  @override
  String get aiToolProgressQuery => 'Voir le progrès';

  @override
  String get aiToolPlaybackGet => 'Consulter l’état de la lecture';

  @override
  String get aiToolPlaybackOpen => 'Ouvrir le lecteur';

  @override
  String get aiToolPlaybackPause => 'Mettre en pause';

  @override
  String get aiToolPlaybackResume => 'Reprendre la lecture';

  @override
  String get aiToolPlaybackStop => 'Arrêter la lecture';

  @override
  String get aiToolPlaybackSeek => 'Se déplacer dans la lecture';

  @override
  String get aiToolPlaybackSetSpeed => 'Régler la vitesse';

  @override
  String get aiToolPlaybackSetVolume => 'Régler le volume';

  @override
  String get aiToolPlaybackSetSubtitle => 'Choisir les sous-titres';

  @override
  String get aiToolMediaProcessingCapabilities =>
      'Capacité de traitement des médias Query';

  @override
  String get aiToolMediaProbe => 'Analyse des médias';

  @override
  String get aiToolMediaTranscode => 'Transcodage / Clips';

  @override
  String get aiToolMediaExtractAudio => 'Extrait audio';

  @override
  String get aiToolMediaSnapshot => 'Capture d’image';

  @override
  String get aiToolMediaSaveToSource => 'Sauvegarder Retour à la Source';

  @override
  String get aiToolTaskGet => 'Tâche de traitement de Query';

  @override
  String get aiToolTaskList => 'Liste des tâches de traitement';

  @override
  String get aiToolTaskCancel => 'Annuler la tâche de traitement';

  @override
  String get aiToolTaskRetry => 'Relancer la tâche de traitement';

  @override
  String get aiToolSpeechRecognitionStatus =>
      'Recherche de reconnaissance de la parole';

  @override
  String get aiToolSubtitleGenerate => 'Reconnaître les sous-titres';

  @override
  String get aiToolTranscriptGenerate => 'Générer la transcription';

  @override
  String get aiToolSubtitleTaskGet => 'Recherche de sous-titre tâche';

  @override
  String get aiToolSubtitleTaskCancel => 'Annuler le sous-titre de la tâche';

  @override
  String get aiToolSubtitleSave => 'Enregistrer les sous-titres';

  @override
  String get aiToolPluginStatus => 'Voir le statut du plugin';

  @override
  String get aiToolMcpTavilyWebSearch => 'Recherche web';

  @override
  String get aiToolWebFetch => 'Lire la page WEB';

  @override
  String get aiArgQuery => 'désiré';

  @override
  String get aiArgUrl => 'URL';

  @override
  String get aiArgRange => 'Plage';

  @override
  String get aiArgEnd => 'Fin de';

  @override
  String get aiArgWholeMedia => 'Tous les médias';

  @override
  String get aiArgTime => 'temps';

  @override
  String get aiArgPosition => 'Positionnement';

  @override
  String get aiArgPreset => 'Presser';

  @override
  String get aiArgLanguage => 'langage';

  @override
  String get aiArgFormat => 'Formats';

  @override
  String get aiArgSpeed => 'vitesse';

  @override
  String get aiArgVolume => 'Volume de';

  @override
  String get aiArgSwitch => 'Switché';

  @override
  String get aiArgOff => 'désactivé';

  @override
  String get aiArgWait => 'attendre';

  @override
  String get aiToolInput => 'ENTRÉE';

  @override
  String get aiToolOutput => 'SORTIE';

  @override
  String get aiActivityThinking => 'pensée';

  @override
  String get aiActivityAnswering => 'Répondre';

  @override
  String get aiActivityRunningDefault => 'courir';

  @override
  String get aiReasoningStreaming => 'Pensée...';

  @override
  String get aiReasoningDone => 'pensée';

  @override
  String get aiReasoningUnderSecond => 'Pensée de moins d\'une seconde';

  @override
  String get aiStillRunning => 'La tâche se poursuit en arrière-plan.';

  @override
  String get aiStatusQueued => 'La queue';

  @override
  String get aiStatusPreparing => 'préparation';

  @override
  String get aiStatusRunning => 'courir';

  @override
  String get aiStatusCancelling => 'Annulé';

  @override
  String get aiStatusSucceeded => 'Réussite';

  @override
  String get aiStatusFailed => 'échoué';

  @override
  String get aiStatusCancelled => 'annulé';

  @override
  String get aiStatusInterrupted => 'interrompues';

  @override
  String get aiStageExtracting => 'extrait';

  @override
  String get aiStageUploading => 'en charge';

  @override
  String get aiStageQueued => 'La queue';

  @override
  String get aiStageTranscribing => 'transcription';

  @override
  String get aiStageFormatting => 'Formataire';

  @override
  String aiArgWaitValue(String seconds) {
    return 'Téléchargement ≤${seconds}s';
  }

  @override
  String aiStepPreparing(String name) {
    return 'Préparation $name...';
  }

  @override
  String aiStepRunning(String name) {
    return 'Exécution de $name...';
  }

  @override
  String aiStepWaiting(String name) {
    return 'Vous voulez le $name ?';
  }

  @override
  String aiStepFailed(String name) {
    return '$name défaillance';
  }

  @override
  String aiStepCancelled(String name) {
    return 'Annulation de l\'article $name';
  }

  @override
  String aiShowAll(int count) {
    return 'Afficher tous les caractères ($count)';
  }

  @override
  String aiActivityPreparingTool(String name) {
    return 'Préparation : $name';
  }

  @override
  String aiActivityTool(String name) {
    return 'Étiquette : $name';
  }

  @override
  String aiActivityConfirm(String name) {
    return 'Je vous attends : $name';
  }

  @override
  String aiStepNumber(int step) {
    return 'Étape $step';
  }

  @override
  String aiReasoningSeconds(int seconds) {
    return 'Pensée pendant $seconds secondes';
  }

  @override
  String aiReasoningMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'A réfléchi pendant $minutes minutes',
      one: 'A réfléchi pendant une minute',
    );
    return '$_temp0';
  }

  @override
  String get cloudJianguoyun => 'Jérémie';

  @override
  String get cloud123 => '123 Cloud Drive à l\'extérieur';

  @override
  String get cloudJianguoyunHelp =>
      'Utilisez votre compte et un mot de passe d\'application tiers. Le dossier WebDAV par défaut peut être modifié.';

  @override
  String get cloud123Help =>
      'Activer WebDAV dans votre compte 123 d\'abord. Entrez le URL exact et les informations fournies par la console officielle; la disponibilité dépend de votre plan.';

  @override
  String get cloudPreset => 'WebDAV précommande';

  @override
  String get cloudCustom => 'Contenu WebDAV';

  @override
  String get catSummaryCloudDrive =>
      'Parcourez et jouez des fichiers dans votre lecteur cloud.';

  @override
  String get cloudSignIn => 'Inscrivez-vous avec le navigateur';

  @override
  String get cloudSignInHelp =>
      'Accès uniquement à la lecture. Sélectionnez le dossier racine ci-dessous. Pour vous déconnecter complètement de OneDrive, supprimez également cette application dans les autorisations de votre compte Microsoft.';

  @override
  String get cloudNotConfigured =>
      'L\'enregistrement dans le cloud n\'est pas disponible dans cette construction. L\'éditeur doit configurer une application OAuth.';

  @override
  String get cloudSignInFailed =>
      'L\'enregistrement dans le cloud a échoué.Veuillez réessayer.';

  @override
  String get cloudCallbackInvalid =>
      'L’autorisation de retour n’a pas pu être vérifiée.';

  @override
  String get cloudBrowserDone =>
      'Connexion reçue. Vous pouvez fermer cette page et revenir à OpenPlayX.';

  @override
  String get cloudSignInTimedOut =>
      'La connexion a expiré. Veuillez réessayer.';

  @override
  String get cloudPortInUse =>
      'Le port nécessaire à la connexion est utilisé par un autre programme. Fermez-le et réessayez.';

  @override
  String get cloudRoot => 'Fichier rouge sélectionné';

  @override
  String get cloudRootHelp =>
      'Ouvrez un dossier pour le sélectionner comme racine. Seuls les fichiers sous ce dossier seront consultés et scannés.';

  @override
  String get cloudReauthorize =>
      'L\'autorisation a expiré ou a été révoquée.Veuillez vous inscrire à nouveau.';

  @override
  String get cloudPersonalOnly =>
      'Seuls les comptes personnels OneDrive sont pris en charge.';

  @override
  String get cloudDisconnect => 'Désactiver le compte';

  @override
  String get cloudDisconnectHelp =>
      'Supprime également cette application dans vos autorisations de compte Microsoft ou Dropbox pour révoquer la subvention de la plateforme.';

  @override
  String get plSwitchToLandscape => 'Changez de paysage';

  @override
  String get plSwitchToPortrait => 'Changer le portrait';

  @override
  String get followSystemOrientation => 'Suivre l’orientation du système';

  @override
  String get aiUsePlatform => 'Utiliser le service de plateforme par défaut';

  @override
  String get aiUsePlatformHint => 'N° API URL, modèle ou clé nécessaire.';

  @override
  String get aiPlatformService => 'Plateforme de service';

  @override
  String get aiPlatformPrivacy =>
      'Les conversations et le contexte des outils sont envoyés à OpenPlayX Cloud. No API clé nécessaire; sous réserve des quotas de plate-forme et des limites de taux.';

  @override
  String get aiCustomService => 'Utilisez votre propre service AI';

  @override
  String get aiCustomServiceHint =>
      'Les conversations et le contexte des outils sont envoyés directement au point d’accès API configuré. L’utilisation est facturée ou limitée par votre fournisseur, ou limitée par les ressources locales avec localhost. Votre clé API reste sur cet appareil.';

  @override
  String get detailVideoFile => 'Vidéo Fichier';

  @override
  String get detailNoCatalogInfo =>
      'Aucun film ou TV détails encore. Cette vidéo peut être jouée en direct.';

  @override
  String get detailPlaybackProgress => 'Progression de la lecture';

  @override
  String get detailFiles => 'Fichiers vidéo';

  @override
  String get voiceSettings => 'Transcription vocale';

  @override
  String get voiceSettingsHint =>
      'L\'audio est téléchargé après l\'enregistrement. Arrêtez d\'éditer le texte ou envoyez pour transcrire et envoyer.';

  @override
  String get voiceSettingsError =>
      'Vérifiez l\'adresse de transcription, le modèle et la clé API dans les paramètres.';

  @override
  String get voiceStart => 'Démarrer l’entrée vocale';

  @override
  String get voiceStop => 'Arrêter et transcrire';

  @override
  String get voiceSend => 'Transcrire et envoyer';

  @override
  String get voiceRecording =>
      'Enregistrement... Cliquez sur stop pour transcrire, ou annulez pour jeter.';

  @override
  String get voiceTranscribing => 'Transcription...';

  @override
  String get voicePreparing => 'Préparer le micro...';

  @override
  String get voiceUnsupported =>
      'L\'enregistrement vocal n\'est pas pris en charge sur cette plate-forme ou cet appareil.';

  @override
  String get voiceRecorderMissing =>
      'La saisie vocale nécessite la commande parecord. Installez le paquet pulseaudio-utils et réessayez.';

  @override
  String get voicePermission =>
      'Autorisation du microphone refusée. Permettez l\'accès au microphone dans les paramètres système et réessayez.';

  @override
  String get voiceEmpty => 'Aucun message n\'a été reconnu.Veuillez réessayer.';

  @override
  String get voiceTooLarge =>
      'L\'enregistrement est trop long. Veuillez enregistrer un message plus court.';

  @override
  String get voiceRecordingError =>
      'Ne peut pas enregistrer de l\'audio. Vérifiez votre microphone et réessayez.';

  @override
  String get voiceTranscriptionError =>
      'Vérifiez vos paramètres de réseau et de transcription, puis réessayez.';

  @override
  String get sourceCategoryMediaServer => 'Serveurs de médias';

  @override
  String get sourceCategoryCloud => 'Cloud de stockage';

  @override
  String get sourceCategoryLocal => 'Stockage local';

  @override
  String get sourcePickerHelp =>
      'Choisissez une source et un dossier multimédia. L’analyse crée un index sans télécharger les fichiers. Les vidéos apparaissent dans l’accueil à mesure qu’elles sont détectées.';

  @override
  String get sourceChooseMediaFolder => 'Choisir un dossier médiatique';

  @override
  String get sourceAddFolderToLibrary =>
      'Ajouter des fichiers à la bibliothèque';

  @override
  String get sourceConnect => 'Connecté';

  @override
  String get homeAddSourceHelp =>
      'Ajoutez un dossier multimédia et vos vidéos apparaîtront ici comme elles sont trouvées.';

  @override
  String get addVideo => 'Ajouter des vidéos';

  @override
  String get addAndShowHome => 'Ajouter et montrer à la maison';

  @override
  String get homeScanScope => 'Fichier vidéo ou bibliothèque';

  @override
  String get homeScanScopeHelp =>
      'Les vidéos ici et dans les sous-dossiers apparaissent sur la page d\'accueil. Sélectionnez une partition, un pot ou une bibliothèque suivante si vous êtes invité.';

  @override
  String get homeSavedConnections => 'Connexions enregistrées';

  @override
  String get homeBindingFailed =>
      'La connexion a été sauvegardée, mais les vidéos n\'ont pas été ajoutées à la page d\'accueil.Retournez ici ou sélectionnez la connexion enregistrée dans Ajouter des vidéos.';

  @override
  String homeFindingVideos(int count) {
    return 'Trouver des vidéos · $count trouvés';
  }

  @override
  String get homeScanInterrupted =>
      'Scan interrompu. Les vidéos déjà trouvées sont disponibles.';

  @override
  String get homeNoVideos => 'Aucune vidéo n\'a été trouvée dans ce domaine.';

  @override
  String get homeAdjustScope => 'Choisissez un autre dossier';

  @override
  String get remotePlatformTitle => 'Configuration de la plateforme';

  @override
  String get remotePlatformHint =>
      'Connectez-vous pour charger les nœuds et services de la plate-forme Relay accordés à cet appareil.';

  @override
  String get remotePlatformLogin => 'Se connecter';

  @override
  String get remotePlatformGoogle => 'Continuer avec Google';

  @override
  String get remotePlatformApple => 'Continuez avec Apple';

  @override
  String get remotePlatformSocialEmailRequired =>
      'Autorisez l\'accès aux e-mails et essayez à nouveau.Avec Apple, le partage ou le masquage de vos e-mails fonctionne.';

  @override
  String get remotePlatformSocialFailed => 'La connexion a échoué. Réessayez.';

  @override
  String get remotePlatformSocialUnavailable =>
      'Ce mode de connexion n’est pas encore disponible.';

  @override
  String get remotePlatformLogout => 'Se déconnecter';

  @override
  String get remotePlatformRestore =>
      'Utiliser la configuration de la plateforme';

  @override
  String get remotePlatformActive =>
      'Utiliser la configuration de la plateforme';

  @override
  String get remoteCustomActive =>
      'Utilisation de la configuration personnalisée';

  @override
  String get remotePlatformEmail => 'compte email';

  @override
  String get remotePlatformAutomatic =>
      'Sélectionné automatiquement par votre connecteur';

  @override
  String get remotePlatformNode => 'Nœud Relay';

  @override
  String get remotePlatformEmpty =>
      'Aucun nœud Relay n’est disponible. Actualisez après l’activation d’un nœud par un administrateur.';

  @override
  String get remotePlatformNoServices =>
      'Cet appareil n’a encore accès à aucun service.';

  @override
  String get remotePlatformExpired =>
      'Récupérez pour obtenir les derniers paramètres de la plateforme. Les derniers paramètres sont toujours utilisés.';

  @override
  String remotePlatformRequestFailed(String code) {
    return 'Demande de plate-forme échouée: $code';
  }

  @override
  String get remotePlatformNodeUnavailable =>
      'Attendre que votre connecteur informe de son nœud relay';

  @override
  String get remoteNodeTest => 'Test des nodes';

  @override
  String get remoteNodeTestHint =>
      'Vérifie la connexion de cet appareil TCP/TLS aux nœuds Relay. Vérifiez les services domestiques séparément. L\'application utilise le nœud que votre connecteur choisit.';

  @override
  String get remoteNodeUnreachable => 'Inaccessible';

  @override
  String remoteNodeLatency(int ms) {
    return '$ms ms';
  }

  @override
  String get remotePlatformNotLoaded =>
      'Impossible de charger la configuration de la plateforme. Actualisez pour réessayer.';

  @override
  String get remotePlatformRegister => 'Créer un compte de la plateforme';

  @override
  String get remotePlatformRegisterHint =>
      'Entrez votre email. Nous vous enverrons un code à 6 chiffres pour terminer l\'inscription.';

  @override
  String get remotePlatformSendRegistration =>
      'Envoyer le code de vérification';

  @override
  String get remotePlatformRegistrationSent =>
      'Si cet e-mail peut être enregistré, un code de vérification a été envoyé. Vérifiez votre boîte de réception et votre dossier spam.';

  @override
  String remotePlatformCodeSentTo(String email) {
    return 'Saisissez le code à 6 chiffres envoyé à $email et définissez un mot de passe. Le code expire au bout de 30 minutes.';
  }

  @override
  String get remotePlatformCode => 'Code de vérification';

  @override
  String get remotePlatformNewPassword =>
      'Mot de passe (au moins 12 caractères)';

  @override
  String get remotePlatformConfirmPassword => 'Confirmez votre mot de passe';

  @override
  String get remotePlatformCompleteRegistration => 'Créer un compte';

  @override
  String get remotePlatformResendCode => 'Renvoyer le code';

  @override
  String remotePlatformResendCodeIn(int seconds) {
    return 'Renvoi dans $seconds s';
  }

  @override
  String get remotePlatformChangeEmail => 'Changer de courriel';

  @override
  String get remotePlatformInvalidCode =>
      'Le code de vérification est incorrect.';

  @override
  String get remotePlatformCodeExpired =>
      'Le code a expiré ou a été saisi trop de fois de manière incorrecte. Demandez un nouveau code.';

  @override
  String get remotePlatformPasswordTooShort =>
      'Le mot de passe doit être d’au moins 12 caractères.';

  @override
  String get remotePlatformPasswordMismatch =>
      'Les mots de passe ne correspondent pas.';

  @override
  String get remotePlatformRegistered =>
      'Compte créé. Connectez-vous avec votre nouveau mot de passe.';

  @override
  String get remotePlatformInvalidEmail => 'Entrez une adresse email valide.';

  @override
  String get remotePlatformRegistrationFailed =>
      'Impossible de terminer l’inscription. Réessayez.';

  @override
  String get remoteTabCloud => 'nuage';

  @override
  String get remoteTabLocal => 'Les importations locales';

  @override
  String get remoteModeActive => 'en usage';

  @override
  String get remoteModeInactive => 'pas en usage';

  @override
  String get remoteCloudInactiveHint =>
      'L\'accès à distance utilise l\'importation locale. Activer les paramètres de cloud pour passer.';

  @override
  String get remoteLocalInactiveHint =>
      'L\'accès à distance est effectué à l\'aide de paramètres cloud. Permettre à l\'importation locale de passer.';

  @override
  String get remoteLocalEmptyHint =>
      'Importer les paramètres à partir de Relay pour les utiliser pour l\'accès à distance immédiatement.';

  @override
  String get remoteEnableCloud => 'Activer la configuration Cloud';

  @override
  String get remoteEnableLocal => 'Permettre les importations locales';

  @override
  String get remoteEnableCloudConfirmTitle =>
      'Passer à la configuration cloud ?';

  @override
  String get remoteEnableCloudConfirmMessage =>
      'Les paramètres locaux demeurent sur cet appareil. Vous pouvez retourner à tout moment.';

  @override
  String get remoteEnableLocalConfirmTitle => 'Passer à l’importation locale ?';

  @override
  String get remoteEnableLocalConfirmMessage =>
      'Votre compte cloud reste connecté.Vous pouvez changer à tout moment.';

  @override
  String get remoteImportReplaceCloudTitle => 'Importer et transférer ?';

  @override
  String get remoteImportReplaceCloudMessage =>
      'Commutez immédiatement l\'accès à distance vers les paramètres importés. Récupérez l\'onglet Cloud.';

  @override
  String get remoteClearActiveMessage =>
      'Supprime de cet appareil la configuration importée et ses identifiants. L’accès à distance bascule sur la configuration cloud.';

  @override
  String get remoteSwitched => 'changement de .';

  @override
  String get remoteSwitch => 'Switché';

  @override
  String get tmdbCloudHint =>
      'OpenPlayX cherche TMDB pour vous sans une clé API. seuls les titres, les années, les ID et la langue sont envoyés.';

  @override
  String get tmdbLocalHint =>
      'Connectez-vous directement à TMDB en utilisant votre propre clé API.';

  @override
  String get voiceCloudHint =>
      'L\'audio est envoyé via OpenPlayX à OpenAI pour transcription. No API clé nécessaire.';

  @override
  String get voiceConnectionOk =>
      'Le service de transcription a accepté l\'audio de test.';

  @override
  String get voiceConnectionTimeout =>
      'Vérifiez le point final et le réseau, puis réessayez.';

  @override
  String get voiceConnectionTestHint =>
      'Envoie une seconde de silence. ne utilise pas le microphone ou ne sauvegarde pas les modifications.';

  @override
  String get llmModelSettings => 'Modèle de chat (LLM)';

  @override
  String get whisperModelSettings => 'Modèle de whisper';

  @override
  String get assistantAdvancedSettings => 'Définitions avancées';

  @override
  String get settingsPlayer => 'Lecteur';

  @override
  String get settingsSubtitles => 'Sous-titres';

  @override
  String get connectorSources => 'de connecteur';

  @override
  String get connectorSourceDiscovered =>
      'Découvert automatiquement. Inscrivez-vous pour sélectionner un dossier.';

  @override
  String get connectorSourceLogin => 'Inscrivez-vous et connectez';

  @override
  String get connectorSourceSetup => 'Service Connect';

  @override
  String get connectorSourceManaged =>
      'Les paramètres de service sont gérés par Connector. Les fichiers de connexion et les dossiers restent sur cet appareil.';

  @override
  String get connectorSourceHide => 'Se cacher sur cet appareil';

  @override
  String get connectorSourceHideHelp =>
      'Cela cache la source de cette liste.Login et dossiers sont conservés, et le contenu de la maison existant reste disponible.Désactiver la connexion pour arrêter d\'utiliser.';

  @override
  String get connectorSourcesHidden => 'Les sources cachées';

  @override
  String get connectorSourceRestore => 'restauré';

  @override
  String get connectorSourceNoneHidden => 'Aucune source cachée';

  @override
  String get connectorSourceDisabled => 'Service handicapé';

  @override
  String get connectorSourceRemoved => 'Service supprimé';

  @override
  String get connectorSourceSync => 'Synchronisation des sources';

  @override
  String get connectorSourceSyncFailed =>
      'Impossible de synchroniser.Votre dernière liste de sources réussies est conservée.';

  @override
  String get connectorSourceConnectionSettings => 'Réglages de connexion';

  @override
  String get connectorSourceLoginHelp =>
      'Utilisez le compte du serveur de médias. Laissez les deux champs vides pour l\'accès invité lorsque supporté.';

  @override
  String get connectorSourceRemoteOnlyHelp =>
      'Ce service utilise actuellement un accès à distance. SMB LAN commutation nécessite un transport local sécurisé pris en charge.';

  @override
  String get connectorSourcePending => 'Pas encore connecté';

  @override
  String get connectorSourceLan => 'LAN connexion';

  @override
  String get connectorSourceRemote => 'Connexion à distance';

  @override
  String get connectorSourceLoginDiscover =>
      'Inscrivez-vous pour découvrir les sources';

  @override
  String get connectorSourceDetails => 'Détails Service';

  @override
  String get connectorSourceAccount => 'Vérification de compte nécessaire';

  @override
  String get connectorSourceProtocolChanged =>
      'Type de service changé. Rétablir la connexion.';

  @override
  String get connectorSourceNotReady =>
      'Le Connector n\'a pas encore trouvé de route.';

  @override
  String get connectorSourceClearLocal =>
      'Effacer la configuration de l’appareil';

  @override
  String get connectorSourceClearLocalHelp =>
      'Effacer les dossiers et les dossiers de connexion de cet appareil et masquer la source. Le connecteur partage toujours le service.';

  @override
  String get asrPlatform => 'Reconnaissance Cloud intégrée';

  @override
  String get asrPlatformHint =>
      'Aucune configuration n\'est nécessaire. L\'audio est téléchargé dans le cloud.';

  @override
  String get asrLocal => 'Modèle d’appareil';

  @override
  String get asrLocalHint =>
      'Téléchargez d\'abord un modèle. L\'audio reste sur cet appareil.';

  @override
  String get asrCustom => 'Résultats API';

  @override
  String get asrCustomHint =>
      'Connectez votre propre service de reconnaissance vocale à l\'aide d\'un API compatible avec OpenAI.';

  @override
  String get asrProtocol => 'API Protocole';

  @override
  String get asrGenerateWhole => 'Créer des sous-titres complets';

  @override
  String asrChunkProgress(String done, String total) {
    return '$done de $total segments fait. Retourner à continuer.';
  }

  @override
  String get asrBusyRetry =>
      'Le service est occupé. Réessayez pour reprendre là où le traitement s’est arrêté.';

  @override
  String get asrPlatformUnavailable =>
      'Limite de reconnaissance en ligne atteint. Retour plus tard ou changement de services.';

  @override
  String get plPictureInPicture => 'Image en image';

  @override
  String get plExitPictureInPicture => 'Sortie photo en image';

  @override
  String get plPictureInPictureFailed =>
      'Impossible de démarrer l\'image. essayez à nouveau.';

  @override
  String get alignTitle => 'Sous-titre Alignement';

  @override
  String get alignAuto => 'Alignement de référence';

  @override
  String get alignManual => 'Manuel d’offsets';

  @override
  String get alignHistory => 'Histoire de l’alignement';

  @override
  String get alignIntro =>
      'Choisissez un SRT qui correspond déjà à cette vidéo et utilise le même langage de dialogue.';

  @override
  String get alignSource => 'sous-titre actuel';

  @override
  String get alignReference => 'Choisir une référence SRT';

  @override
  String get alignStart => 'Démarrer l’alignement';

  @override
  String get alignReading => 'Lire les sous-titres des fichiers...';

  @override
  String get alignMatching => 'Le dialogue et la vérification du calendrier...';

  @override
  String get alignResult => 'Alignment prêt à prévoir';

  @override
  String get alignReview => 'L\'alignement a besoin d\'un contrôle';

  @override
  String get alignReviewHelp =>
      'Contrôlez la version de référence et la langue, ou ajustez manuellement le retard.';

  @override
  String get alignApply => 'Utiliser une copie alignée';

  @override
  String get alignPreview => 'Prévisions sur le joueur';

  @override
  String get alignOriginal => 'Retour à l\'original';

  @override
  String get alignApplied => 'Sous-titres appliqués';

  @override
  String get alignPreviewing => 'Télécharger le sous-titre aligné';

  @override
  String get alignRetained =>
      'Vous pouvez retourner aux sous-titres d’origine.';

  @override
  String get alignCoverage => 'Le dialogue équilibré';

  @override
  String get alignError => 'Held-out ancrage P95';

  @override
  String get alignScale => 'L’échelle du timeline';

  @override
  String get alignOffset => 'Décalage temporel';

  @override
  String get alignInvalid => 'Invalides après l\'alignement';

  @override
  String get alignEvidence =>
      'Les métriques mesurent l\'accord avec la référence, pas une probabilité de correction. Seules les corrections fixes et linéaires sont prises en charge.';

  @override
  String get alignChooseFiles =>
      'Sélectionnez d\'abord un sous-titre local SRT et une référence différente SRT.';

  @override
  String get alignInsufficient =>
      'Trop peu de lignes distinctes correspondent. Essayez une référence dans la même langue et version.';

  @override
  String get alignReadFailed =>
      'Impossible de lire ou de traiter ces sous-titres. Utilisez des fichiers valides UTF-8 SRT jusqu\'à 4 MB et 12 000 indices.';

  @override
  String get alignApplyFailed =>
      'Impossible de changer de sous-titres. Vérifiez la piste sélectionnée et réessayez.';

  @override
  String get alignSourceChanged =>
      'Le sous-titre sélectionné a changé. Rétablissez-le ou exécutez à nouveau l\'alignement.';

  @override
  String get alignDelayHelp =>
      'Les valeurs positives affichent les sous-titres plus tard, les valeurs négatives les affichent plus tôt, le fichier reste inchangé.';

  @override
  String get alignHistoryEmpty =>
      'Aucun alignement n\'a été appliqué dans cette session de lecture.';

  @override
  String get alignHistorySession =>
      'L\'historique est pour cette session de lecture. Les copies générées sont conservées dans le stockage de l\'application.';

  @override
  String get alignCollapse => 'S\'effondrer et continuer à regarder';

  @override
  String get alignPreviewAnchor => 'Jouer à un contrôle de timing';

  @override
  String get alignReset => 'Retard du retard';

  @override
  String get alignReferenceSaved =>
      'Utiliser le sous-titre sauvegardé pour la reconnaissance vocale';

  @override
  String get alignTvNoReference =>
      'Aucun sous-titre de référence pour l’instant. Récupérez d’abord un SRT correspondant dans les sous-titres en ligne, ou utilisez le décalage manuel.';

  @override
  String get alignNoSource =>
      'Choisissez un fichier SRT externe ou enregistré à synchroniser. Cette fonction accepte les pistes SRT indépendantes.';

  @override
  String get webPlaybackTitle => 'Lecture web';

  @override
  String get webPlaybackDescription =>
      'Regardez les médias partagés dans un navigateur sur le même réseau local.';

  @override
  String get webPlaybackEnabled => 'Activer la lecture web';

  @override
  String get webPlaybackInterface => 'Interface réseau';

  @override
  String get webPlaybackNoNetwork =>
      'Aucune adresse IPv4 locale n’a été trouvée. Connectez-vous à votre réseau local et réessayez.';

  @override
  String get webPlaybackAddress => 'Adresse à ouvrir dans le navigateur';

  @override
  String get webPlaybackPreview => 'Ouvrir dans le navigateur';

  @override
  String get webPlaybackPairing => 'Connecter un appareil';

  @override
  String get webPlaybackCode => 'Code d’association';

  @override
  String get webPlaybackCodeHelp =>
      'Ouvrez l’adresse ci-dessus sur l’autre appareil et saisissez ce code. Il est valable 5 minutes.';

  @override
  String get webPlaybackRefreshCode => 'Nouveau code d’association';

  @override
  String get webPlaybackExpired =>
      'Le code a expiré. Générez un nouveau code d’association.';

  @override
  String get webPlaybackShare => 'Dossiers partagés';

  @override
  String get webPlaybackShareHelp =>
      'Seuls les dossiers sélectionnés et activés sont partagés. Arrêter le partage interrompt la lecture.';

  @override
  String get webPlaybackNoScopes =>
      'Ajoutez un dossier à la bibliothèque et analysez-le avant de le partager.';

  @override
  String get webPlaybackSessions => 'Lecture en cours';

  @override
  String get webPlaybackNoSessions => 'Aucun appareil ne regarde actuellement.';

  @override
  String get webPlaybackEndSession => 'Arrêter la lecture à distance';

  @override
  String get webPlaybackDirect => 'Lecture directe · Qualité d’origine';

  @override
  String get webPlaybackKeepOpen =>
      'Gardez l’application ouverte. Les formats compatibles varient selon le navigateur.';

  @override
  String get webPlaybackHttpNotice =>
      'Utilisez un réseau local de confiance. Le trafic HTTP n’est pas chiffré. Arrêter le service déconnecte tous les appareils.';

  @override
  String get webPlaybackFailed =>
      'Impossible de mettre à jour la lecture web. Vérifiez le réseau et la disponibilité du port 8090.';

  @override
  String get webPlaybackCopied => 'Adresse copiée';

  @override
  String get webPlaybackStopped => 'Service désactivé';

  @override
  String get tvViewDetails => 'Voir les détails';

  @override
  String get tvSeekHint =>
      'A gauche / à droite pour prévisualiser · Confirm to seek · Back to cancel';

  @override
  String get tvPreciseHint => 'Haut pour affiner';

  @override
  String get syncTitle => 'Espace partagé';

  @override
  String get syncDescription =>
      'Partager les préférences, les identités de ressources et l\'historique de visualisation. Les informations d\'identification et les autorisations de l\'appareil restent locales.';

  @override
  String get syncEnable => 'Activer la synchronisation de l’espace';

  @override
  String get syncDisable => 'Pause synchronisation';

  @override
  String get syncNow => 'Synchroniser maintenant';

  @override
  String get syncEnabled => 'Synchronisation de l’espace';

  @override
  String get syncDisabled => 'Space Sync est suspendu';

  @override
  String get syncCoverageTitle => 'Quels synonymes';

  @override
  String get syncCoverageEntry => 'Quels synonymes';

  @override
  String get syncCoverageEntryHint =>
      'Voir, par type de source, si les connexions, les mots de passe, les catalogues médias et l\'historique de l\'écran sont synchronisés.';

  @override
  String get syncCoverageIntro =>
      'Une fois la synchronisation commencée, l\'espace traite les sources de médias de cet appareil comme indiqué ci-dessous.';

  @override
  String get syncCoverageSource => 'source';

  @override
  String get syncCoverageConnection => 'connexion';

  @override
  String get syncCoverageSecret => 'Mot de passe';

  @override
  String get syncCoverageLibrary => 'Médias & Histoire';

  @override
  String get syncCoverageNetwork => 'SMB, WebDAV, FTP, SFTP, S3';

  @override
  String get syncCoverageMediaServers => 'Jellyfin, Emby et Plex';

  @override
  String get syncCoverageCloudDrives => 'OneDrive, Dropbox et Google Drive';

  @override
  String get syncCoverageLocal => 'Fichier local, DLNA';

  @override
  String get syncCoverageAuto => 'joint';

  @override
  String get syncCoverageEncrypted => 'Encrypté';

  @override
  String get syncCoverageSynced => 'Synthèse';

  @override
  String get syncCoverageAccountFolder => 'Compte & Follet';

  @override
  String get syncCoverageSignInEach => 'Signaler sur chaque';

  @override
  String get syncCoverageStaysLocal => 'Cet appareil';

  @override
  String get syncCoverageNotSynced => 'Non pas';

  @override
  String get syncCoverageNoteSecrets =>
      'Les mots de passe et les jetons du serveur de médias sont synchronisés avec la clé d\'espace; le serveur ne les voit jamais.';

  @override
  String get syncCoverageNoteWebdav =>
      'WebDAV comprend Jianguoyun et 123 Cloud Drive.';

  @override
  String get syncCoverageNoteHistory =>
      'L\'historique de la montre locale existant n\'est pas importé automatiquement.';

  @override
  String get syncCoverageNoteJoin =>
      'Lorsque vous rejoignez un espace existant, les sources existantes de cet appareil restent hors de celui-ci et reviendront si vous quittez.';

  @override
  String get syncCoverageNoteDelete =>
      'Supprimer une connexion synchronisée sur un appareil ne supprime qu’elle de cet appareil.';

  @override
  String get syncCoverageAccept => 'D\'accord et continuer';

  @override
  String syncCatalogProgress(int done, int total) {
    return 'Catalogue des médias de téléchargement: $done / $total';
  }

  @override
  String syncFailure(String code) {
    return 'La synchronisation n\'a pas pu être terminée ($code). les données cachées sont conservées.';
  }

  @override
  String get syncMemberPaused =>
      'Le plan de l\'espace a expiré ou a changé, donc la synchronisation est arrêtée pour vous.';

  @override
  String get syncSources => 'Sources partagées';

  @override
  String get syncResources => 'Ressources et regarder l\'histoire';

  @override
  String get syncHistory => 'Regardez l\'histoire';

  @override
  String get syncHistoryNotSynced =>
      'Ce média n\'est pas encore synchronisé. Vérifiez son état de source et de synchronisation dans les paramètres.';

  @override
  String get syncHistoryEmpty => 'Ne regardez pas encore l’histoire.';

  @override
  String get syncRestore => 'Rétablir ce point';

  @override
  String get syncRestoreConfirm =>
      'Enregistrer la position actuelle dans l’historique et démarrer une nouvelle session à la position choisie ?';

  @override
  String get syncConflict => 'Un autre appareil a modifié ces données';

  @override
  String get syncConflictDescription =>
      'Votre proposition est conservée.Réviser l\'état le plus récent avant de choisir le changement à garder.';

  @override
  String get syncKeepMine => 'Garde mon changement';

  @override
  String get syncKeepCloud => 'Utiliser le Cloud State';

  @override
  String get syncCandidates => 'Offline pour les candidats';

  @override
  String get syncEmpty => 'Pas encore de disques partagés.';

  @override
  String get syncOnlyEpisode =>
      'Sélection de sous-titre : cette ressource seulement';

  @override
  String get syncWholeSeries => 'Sélection de sous-titres : Série entière';

  @override
  String get syncReplace => 'Confirmation du remplacement du contenu';

  @override
  String get syncReplaceConfirm =>
      'Enregistrez-vous une nouvelle identité de ressource pour ce contenu? Son ancien historique de l\'horloge restera avec la ressource originale.';

  @override
  String get syncLegacyDatabase =>
      'Cette bibliothèque plus ancienne nécessite une migration explicite. Ses données ont été conservées; sauvegarde avant la conversion.';

  @override
  String get syncPublicTemplate =>
      'Modèle de source partagée et règles de numérisation';

  @override
  String get syncScanRoots =>
      'Les racines de numérisation relatives (une par ligne)';

  @override
  String get syncScanExclusions => 'Exclusions relatives (une par ligne)';

  @override
  String get syncMediaOverrides => 'Travaux d’art et métadonnées partagés';

  @override
  String get syncHidden => 'Se cacher dans ce compte';

  @override
  String get syncTitleOverride => 'Affichage du titre';

  @override
  String get syncOverviewOverride => 'Description de';

  @override
  String get syncArtworkKey => 'TMDB Path poster (facultatif)';

  @override
  String get syncDiscardCandidate =>
      'Conservez le cloud point et conservez l\'historique';

  @override
  String get syncStateWatched => 'Mark regarde';

  @override
  String get syncStateUnwatched => 'Marque non observée';

  @override
  String get syncStateClear => 'Effacer la progression actuelle';

  @override
  String get syncDevice => 'appareil';

  @override
  String get syncEvent => 'événement';

  @override
  String get syncCurrent => 'Résumé du point actuel';

  @override
  String get syncRuleSaveFailed =>
      'La règle du sous-titre partagé n\'a pas été enregistrée ; cette sélection de lecture reste locale.';

  @override
  String get syncRevoke => 'Révocation de l\'accès synchronisé';

  @override
  String get syncRevokeConfirm =>
      'Révoquer l\'accès de synchronisation pour cet appareil? Ses données en cache restent locales.L\'accès à l\'enregistrement du compte et à l\'accès au relais sont indépendants.';

  @override
  String get syncReactivate =>
      'Connectez-vous à nouveau pour restaurer cet appareil';

  @override
  String get syncDevices => 'Synchronisation des dispositifs';

  @override
  String get syncThisDevice => 'Cet appareil';

  @override
  String get syncSpaceTitle => 'Espace partagé';

  @override
  String get syncSpaceDescription =>
      'Partagez vos médias et regardez l\'historique sur tous les appareils.';

  @override
  String get syncSpaceCreating => 'Créer votre espace...';

  @override
  String get syncSpacePreparingDevice =>
      'Préparer cet appareil pour la synchronisation et l’accès à distance...';

  @override
  String get syncSpaceCreate => 'Créer un espace partagé';

  @override
  String get syncSpaceJoin => 'Rejoignez-vous à partir d’un nouvel appareil';

  @override
  String get syncSpaceCreateHint =>
      'Vous pouvez définir un mot de passe spatial. Cet appareil devient un administrateur, et ses sources et l\'historique de suivi se déplacent dans le nouvel espace.';

  @override
  String get syncSpaceJoinHint =>
      'Sur un appareil qui fait déjà partie de l’espace, scannez le code QR ou saisissez le code d’association pour autoriser l’accès. Les sources et l’historique de cet appareil restent privés et redeviennent disponibles si vous quittez l’espace.';

  @override
  String get syncSpaceRecover => 'Récupérer l’espace';

  @override
  String get syncSpaceEmailRegisterAction => 'Le registre';

  @override
  String get syncSpaceEmailLoginAction => 'Signe en';

  @override
  String get syncSpaceRecoverAction => 'Récupérer';

  @override
  String get syncSpaceJoinAction => 'Joignez';

  @override
  String get syncSpaceCreateAction => 'Créer';

  @override
  String get syncSpaceEmailRegisterHint =>
      'Inscrivez-vous avec un code envoyé à votre email, puis connectez-vous.';

  @override
  String get syncSpaceEmailRegister => 'Créer un compte email';

  @override
  String get syncSpaceEmailLoginHint =>
      'Pour ceux qui ont déjà un compte de messagerie.';

  @override
  String get syncSpaceEmailLogin => 'Inscrivez-vous avec email';

  @override
  String get syncSpaceEmailFooter =>
      'Vous pouvez définir un mot de passe espace pour débloquer les mots de passe de service enregistrés sur de nouveaux appareils.';

  @override
  String get syncSpaceEmailSection => 'compte email';

  @override
  String get syncSpaceRecoverHint =>
      'Si vous avez associé une adresse e-mail, utilisez-la pour vous connecter. Sinon, saisissez l’identifiant et le mot de passe de l’espace. L’identifiant figure dans les réglages de l’espace.';

  @override
  String get syncSpaceJoinByDevice => 'Rejoindre depuis un autre appareil';

  @override
  String get syncSpaceJoinExisting => 'Rejoignez un espace existant';

  @override
  String get syncSpaceRecommended => 'Pas d’email';

  @override
  String get syncSpaceRecoveryKey => 'Clé de récupération';

  @override
  String get syncSpaceRecoveryWarning =>
      'Gardez cette clé quelque part en sécurité. Il peut accorder l\'accès à votre espace partagé. Si chaque appareil et cette clé sont perdus, l\'espace ne peut pas être récupéré.';

  @override
  String get syncSpaceNoKey =>
      'Cet appareil n\'a pas de clé de récupération enregistrée. Vous pouvez créer une clé de remplacement.';

  @override
  String get syncSpaceCopyKey => 'Copie clé';

  @override
  String get syncSpaceSavedKey => 'J\'ai sauvé la clé';

  @override
  String get syncSpaceRotateKey => 'Remplacer la clé de récupération';

  @override
  String get syncSpaceRotateWarning =>
      'La clé de récupération précédente cessera de fonctionner. Les appareils associés restent connectés. Enregistrez la clé de remplacement.';

  @override
  String get syncSpaceWaiting =>
      'Demandez à un administrateur d\'ouvrir Partage & Synchronisation → Ajouter un appareil sur un appareil existant et scanner ou entrer ce code.';

  @override
  String get syncSpaceExpires =>
      'Aucune donnée n\'est partagée tant qu\'un appareil existant n\'est pas approuvé.';

  @override
  String syncSpaceSafetyCode(String code) {
    return 'Code de sécurité $code';
  }

  @override
  String get syncSpaceKeyWaiting =>
      'Sur un appareil qui synchronise déjà les mots de passe, ouvrez Partage et synchronisation → Gestion des appareils → Ajouter un appareil. Scannez ce code QR et autorisez l’accès.';

  @override
  String get syncSpaceKeyMissing =>
      'Les mots de passe ne sont pas encore synchronisés avec cet appareil';

  @override
  String get syncSpaceKeyMissingDescription =>
      'Débloquer cet appareil avec votre mot de passe spatial.';

  @override
  String get syncSpaceGetKey => 'Sortir d’un autre appareil';

  @override
  String get syncSpaceApprove => 'Ajoutez un dispositif';

  @override
  String get syncSpaceVerify =>
      'Vérifiez le nom de l’appareil et le code d’association. Si vous l’autorisez, il pourra accéder à la bibliothèque partagée et aux services multimédias à distance.';

  @override
  String get syncSpaceReject => 'refusé';

  @override
  String get syncSpaceCode => 'Couplage de code';

  @override
  String get syncSpaceScan => 'Scan du nouveau code de l\'appareil QR';

  @override
  String get syncSpaceCameraFallback =>
      'L\'appareil photo est indisponible ou l\'accès est refusé. Retournez et entrez le code de paire.';

  @override
  String get syncSpaceRequestFailed =>
      'Vérifiez la connexion, puis la clé ou le code. Si la demande d’association a expiré ou a été refusée, demandez un nouveau code.';

  @override
  String get syncSpaceRetry => 'Obtenir un nouveau code';

  @override
  String get syncSpaceLeave => 'Déconnectez cet espace';

  @override
  String get syncSpaceLeaveWarning =>
      'Pour vous rejoindre, connectez-vous avec votre email lié ou utilisez le mot de passe Space ID et space.Déconnexion met fin à la synchronisation et à l\'accès à distance sur cet appareil.Il supprime les sources de l\'espace, l\'historique de visualisation et les paramètres ici et rétablit votre contenu local précédent.';

  @override
  String get syncSpaceLinkAccount => 'Lien vers un compte email';

  @override
  String get syncSpaceAccountLinked => 'Compte email lié';

  @override
  String get syncSpaceAccountDescription =>
      'Lien un email pour accéder à cet espace avec elle.';

  @override
  String get syncSpaceAccountConflict =>
      'Ce compte ou cet espace est déjà lié. Utilisez l\'espace existant; les données provenant de différents espaces ne sont pas fusionnées automatiquement.';

  @override
  String get remoteSpaceHint =>
      'L\'accès à distance est accordé par votre espace. Gérer les appareils et l\'accès dans les paramètres de l\'espace.';

  @override
  String get remoteSpaceJoinHint =>
      'Rejoignez un espace dans les paramètres pour accéder automatiquement à ses services multimédias distants.';

  @override
  String get userFeedback => 'Feedback de l’utilisateur';

  @override
  String get userFeedbackPlaceholder =>
      'Qu’est-ce qui s’est passé ?Qu’attendez-vous ?Veuillez éviter les mots de passe ou d’autres informations sensibles.';

  @override
  String get userFeedbackName => 'Nom de famille (facultatif)';

  @override
  String get userFeedbackEmail => 'Le courrier électronique (optionnel)';

  @override
  String get userFeedbackSubmit => 'Envoyer du feedback';

  @override
  String get userFeedbackSuccess => 'Merci pour votre feedback !';

  @override
  String get userFeedbackError =>
      'Impossible d\'envoyer un commentaire.Veuillez réessayer.';

  @override
  String get userFeedbackRequired => 'Veuillez saisir une description.';

  @override
  String get userFeedbackRequiredLabel => ' (requis à faire)';

  @override
  String get userFeedbackUnavailable =>
      'Les commentaires ne sont pas disponibles pour le moment.Veuillez réessayer plus tard.';

  @override
  String get userFeedbackMessage => 'Description de';

  @override
  String get updateCheck => 'Vérifier les mises à jour';

  @override
  String get updateChecking => 'Vérifier...';

  @override
  String updateAvailable(String version) {
    return 'Une nouvelle version $version est disponible';
  }

  @override
  String get updateViewRelease => 'Voir les mises à jour';

  @override
  String get updateLater => 'plus tard';

  @override
  String get updateIgnore => 'Ignorer cette version';

  @override
  String get updateCurrent => 'Vous utilisez la dernière version disponible.';

  @override
  String get updateRequiredTitle => 'Mise à jour requise';

  @override
  String get updateRequiredSync =>
      'Mettez à jour OpenPlayX pour reprendre la synchronisation de l’espace.';

  @override
  String get updateAppleTvInstructions =>
      'Sur l’Apple TV, ouvrez l’App Store, recherchez OpenPlayX et sélectionnez Mettre à jour.';

  @override
  String get updateCheckFailed =>
      'Je n\'ai pas pu vérifier les mises à jour.Veuillez réessayer.';

  @override
  String get updateOpenFailed => 'Impossible d\'ouvrir la page de mise à jour.';

  @override
  String get connectorBindTitle => 'Connectez un connecteur';

  @override
  String get connectorBindHint =>
      'Générez un code d’association sur la page de Connector, puis scannez-le ou saisissez-le ici.';

  @override
  String connectorBindConfirm(String name, String space, String code) {
    return 'Lier « $name » à cet espace ?\n\nEspace : $space\nCode de l\'appareil : $code\n\nLes appareils de cet espace pourront accéder aux services multimédias publiés par ce Connector.';
  }

  @override
  String get connectorBindApprove => 'Révision et lien';

  @override
  String get connectorBindScan => 'Connecteur de numérisation QR';

  @override
  String get connectorBindDone =>
      'Le connecteur terminera automatiquement la connexion.';

  @override
  String get connectorBindInvalid =>
      'Entrez un code de pairing Connector valide de 10 caractères ou numérisez son code QR.';

  @override
  String get connectorBindExpired =>
      'Ce code de paire a expiré ou était déjà utilisé. Créez un nouveau code sur le connecteur.';

  @override
  String get connectorBindFailed =>
      'Ne peut pas lier ce connecteur. Vérifiez votre connexion et assurez-vous que cet appareil est un administrateur d\'espace.';

  @override
  String get connectorBindAdminRequired =>
      'Scannez le code Connector sur un appareil d\'administrateur d\'espace.';

  @override
  String get connectorKeyTitle =>
      'Autoriser la synchronisation de mot de passe';

  @override
  String connectorKeyConfirm(String name) {
    return 'Laissez «$name» synchroniser les mots de passe médias?\n\nL\'application chiffre la clé espace pour ce connecteur uniquement. Il utilise la clé pour partager ses mots de passe de service en toute sécurité afin que vos appareils puissent se connecter.';
  }

  @override
  String get connectorKeyApprove => 'autorisée';

  @override
  String get connectorKeyNeedsScan =>
      'Scannez le code QR de Connector. Pour partager la clé de chiffrement, vous devez scanner le code QR.';

  @override
  String get connectorKeyMissing =>
      'Débloquer l\'espace sur cet appareil, puis réessayer.';

  @override
  String get syncCurrentAccountRole => 'Rôle du compte actuel';

  @override
  String get syncDeviceRoleAdmin => 'Administrateur';

  @override
  String get syncDeviceRoleMember => 'Membre de la famille';

  @override
  String get syncDeviceRoleUnknown =>
      'Non confirmé · synchronisez pour vérifier';

  @override
  String get syncDeviceRolesHint =>
      'Les administrateurs approuvent les dispositifs et les liens Connector ; les membres peuvent synchroniser et jouer aux médias partagés.';

  @override
  String get syncSpaceOverview => 'Détails de l\'espace';

  @override
  String get syncSpaceOverviewHint =>
      'Tout ce qui est associé à cet espace : compte, appareils, connecteurs, services et ressources partagées.';

  @override
  String get syncSpaceId => 'L\'espace ID';

  @override
  String get syncSpaceLinkedEmail => 'Email lié';

  @override
  String get syncSpaceNoEmail => 'Pas lié';

  @override
  String get syncSpaceE2eeKey => 'La clé de fin';

  @override
  String get syncSpaceKeyReady => 'établies';

  @override
  String get syncSpaceKeyBackedUp => 'Récupérer avec la clé de récupération';

  @override
  String get syncSpaceKeyNone => 'Pas mis en place';

  @override
  String get syncSpaceRecoveryVersion => 'Version de récupération clé';

  @override
  String get syncSpaceRoles => 'Rôle';

  @override
  String syncSpaceRoleCounts(int admins, int members) {
    return 'Admins $admins · Membres $members';
  }

  @override
  String get syncSpaceResourceSummary => 'ressources';

  @override
  String syncSpaceResourceCounts(int sources, int resources) {
    return 'Sources partagées $sources · Ressources $resources';
  }

  @override
  String get syncSpaceConnectors => 'Connecteurs Bound';

  @override
  String get syncSpaceNoConnectors =>
      'Aucun connecteur n\'est lié à cet espace.';

  @override
  String get syncSpaceServices => 'Services médiatiques';

  @override
  String get syncSpaceNoServices => 'Aucun service de médias pour le moment.';

  @override
  String get syncSpaceStatusEnabled => 'Possibilité';

  @override
  String get syncSpaceStatusDisabled => 'handicapés';

  @override
  String get syncSpaceDeviceRevoked => 'révoqué';

  @override
  String syncSpaceServiceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count services',
      one: '1 service',
    );
    return '$_temp0';
  }

  @override
  String get syncProgressUploads => 'Envoi de la progression de lecture';

  @override
  String get syncProgressQueued => 'En attendant le upload';

  @override
  String get syncProgressQueuedHint =>
      'Il s’affiche automatiquement lorsqu’il est connecté.';

  @override
  String get syncProgressUnmapped =>
      'En attente de l\'enregistrement médiatique';

  @override
  String get syncProgressUnmappedHint =>
      'Il est automatiquement encaissé une fois la ressource enregistrée.';

  @override
  String get syncProgressUploadsFooter =>
      'Seul progrès de lecture.Le progrès de téléchargement du catalogue apparaît en haut.';

  @override
  String get serverEnvironment => 'Environnement de serveur';

  @override
  String get serverProduction => 'Serveur de production';

  @override
  String get serverTest => 'Test de serveur (api-local)';

  @override
  String get serverEnvironmentDescription =>
      'Redémarrez l\'application après le changement de serveur.';

  @override
  String get serverSwitchTitle =>
      'Changer de serveur lors du prochain lancement ?';

  @override
  String get serverSwitchDescription =>
      'Chaque serveur dispose de données locales et d’informations distinctes. La première visite du serveur de test commence vide.Le retour de la commande rétablit vos données de production.Les fichiers multimédias ne sont pas supprimés.Déconnecter complètement toutes les fenêtres de l’application et réouvrir pour appliquer le changement.';

  @override
  String get serverRestartRequired => 'Réinitialisation nécessaire';

  @override
  String get serverRestartDescription =>
      'La sélection est sauvegardée. Arrêtez complètement toutes les fenêtres de l\'application et ouvrez-les à nouveau. Jusqu\'à ce moment, cette application continue à utiliser son serveur et ses données actuelles.';

  @override
  String get syncWatchGroup => 'Voir le groupe';

  @override
  String get syncWatchGroupDefault => 'Groupe de surveillance par défaut';

  @override
  String get syncWatchGroupIndependent =>
      'Regarder indépendamment (nouveau groupe)';

  @override
  String get syncWatchGroupName => 'Nom du groupe';

  @override
  String get syncWatchGroupHint =>
      'Les appareils d\'un groupe partagé surveillent le progrès. Tous les groupes peuvent regarder les médias partagés.';

  @override
  String get syncWatchGroupChangeHint =>
      'Cet appareil utilisera le progrès de la nouvelle équipe. progrès antérieurs et tout ce qui joue maintenant reste avec l\'ancien groupe.';

  @override
  String get syncScanImage => 'Scan du code QR à partir de photos';

  @override
  String get syncScanImageFailed =>
      'Aucun code valide QR n\'a été trouvé. Choisissez une capture d\'écran de paire actuelle.';

  @override
  String get spaceManagementTitle => 'Partage et synchronisation';

  @override
  String get spaceHomeHint =>
      'Gérer les médias partagés, les groupes de regarder et les appareils connectés.';

  @override
  String get spaceFamilyWatching => 'La famille regarde';

  @override
  String get spaceViewingGroups => 'Voir les groupes';

  @override
  String get spaceDevicesTitle => 'Gestion des appareils';

  @override
  String get spaceMediaConnections => 'Médias et connexions';

  @override
  String get spaceSharedMedia => 'Contenu partagé';

  @override
  String get spaceConnections => 'Accès à distance';

  @override
  String get spaceConnectionDetails => 'Connexion de relais et diagnostic';

  @override
  String get spaceSettingsTitle => 'Les paramètres spatiaux';

  @override
  String get spaceSyncPreferences => 'Synchronisation des détails';

  @override
  String get spaceAccountRecovery => 'Gestion des comptes';

  @override
  String get spaceThisViewingGroup => 'Le groupe de cet appareil';

  @override
  String get spaceSearchResources => 'Rechercher les ressources par nom';

  @override
  String get spaceShowMore => 'Afficher plus';

  @override
  String get subtitleSize => 'Taille du sous-titre';

  @override
  String get subtitleDefaultLanguage => 'Langue des sous-titres par défaut';

  @override
  String get asrOpenAiCompatible => 'Compatible avec OpenAI';

  @override
  String get errSelectSmbShare => 'Choisissez d\'abord un SMB partage.';

  @override
  String get errConfigureSmbShare => 'Configurez une cible de partage SMB.';

  @override
  String get errTargetFolderIsFile => 'Le dossier cible est un fichier.';

  @override
  String get errPartialDestinationChanged =>
      'La destination partielle a changé.';

  @override
  String get errInvalidDestinationName => 'Fichier de destination non valide.';

  @override
  String get errWriteFolderRelative =>
      'Le fichier doit être relatif à la racine de la source.';

  @override
  String get errTransferTooLarge => 'Le fichier est plus grand que prévu.';

  @override
  String get errTransferIncomplete =>
      'Le transfert de fichiers était incomplet.';

  @override
  String get errDestinationNotDirectory =>
      'La destination n’est pas un répertoire.';

  @override
  String get errSourceNotWritable => 'La source cible n’est pas écrite.';

  @override
  String get errTransferCancelled => 'Le transfert annulé.';

  @override
  String get errTransferSameNameLimit => 'Trop de fichiers avec le même nom.';

  @override
  String get syncEventPause => 'Pauvres';

  @override
  String get syncEventComplete => 'complétée';

  @override
  String get syncEventExit => 'Joueur fermé';

  @override
  String get syncEventSeekBefore => 'Avant de chercher';

  @override
  String get syncEventProgress => 'Progrès sauvés';

  @override
  String get syncEventStart => 'Lecture démarrée';

  @override
  String get syncEventBackground => 'App en arrière';

  @override
  String get syncEventMarkWatched => 'Marqué comme observé';

  @override
  String get syncEventMarkUnwatched => 'Marqué comme non observé';

  @override
  String get syncEventClear => 'Progrès clarifiés';

  @override
  String get syncEventRestoreBefore => 'Avant de rétablir le progrès';

  @override
  String get syncEventRestore => 'Le progrès rétabli';

  @override
  String get billingPaymentIssue =>
      'Il y a un problème avec votre paiement de renouvellement. Mettez à jour votre mode de paiement où vous vous êtes abonné.';

  @override
  String get billingConfirmed => 'Votre abonnement a été mis à jour.';

  @override
  String get billingMemberCount => 'Les membres de l\'espace';

  @override
  String get billingRelayTraffic => 'Trafic Relay';

  @override
  String billingRelayUsage(String used, String total) {
    return '$used / $total Go';
  }

  @override
  String billingRenewsOn(String date) {
    return 'Renouvellement le $date';
  }

  @override
  String billingAccessEnds(String date) {
    return 'Le renouvellement automatique est désactivé. L’accès prend fin le $date.';
  }

  @override
  String get billingContactAdmin =>
      'Contactez votre administrateur de l\'espace pour modifier le plan.';

  @override
  String get billingRelayContactAdmin =>
      'Cet espace a épuisé son quota Relay. Contactez un administrateur de l’espace ou attendez la prochaine période de facturation.';

  @override
  String get billingMemberLimit =>
      'Cet espace a atteint sa limite de membre. Choisissez un membre existant pour cet appareil ou révisez vos plans.';

  @override
  String get billingLocalPlayback =>
      'Les membres partagent ce plan. La lecture locale est toujours disponible.';

  @override
  String get billingFamilyPlans => 'famille';

  @override
  String get billingContinue => 'Continuez';

  @override
  String get billingConfirmPlan => 'Confirmation du plan';

  @override
  String billingChannel(String channel) {
    return 'Canal de paiement : $channel';
  }

  @override
  String get billingRenewalTerms =>
      'La facturation est mensuelle et le renouvellement automatique. Vérifiez le montant final et la date de renouvellement sur votre canal de paiement.';

  @override
  String get billingChangeTerms =>
      'Au paiement, vérifiez le montant final, les éventuels ajustements au prorata et la date de prise d’effet du changement.';

  @override
  String get billingCancelTerms =>
      'Désactivez le renouvellement automatique là où vous avez souscrit. Le forfait payant reste actif jusqu’à la fin de la période de facturation, puis les limites de l’offre gratuite s’appliquent.';

  @override
  String get billingManageTerms =>
      'Gérer les renouvellements, mettre à jour votre mode de paiement ou afficher les factures auxquelles vous vous êtes abonné.';

  @override
  String get billingTitle => 'Abonnement';

  @override
  String get billingLoginRequired =>
      'Connectez-vous et connectez votre compte dans les paramètres de l\'espace avant d\'acheter.';

  @override
  String get billingUnavailable =>
      'Les informations d\'abonnement ne sont pas disponibles.Veuillez réessayer plus tard.';

  @override
  String get billingNotConfigured =>
      'Les abonnements ne sont pas encore disponibles.';

  @override
  String get billingRefresh => 'Actualiser la consommation';

  @override
  String get billingRestore => 'Restaurer les achats';

  @override
  String get billingRestoreDone => 'Abonnement restauré.';

  @override
  String get billingRestoreNothing => 'Aucun achat à restaurer.';

  @override
  String get billingManage => 'Gérer l’abonnement';

  @override
  String get billingBuy => 'S’abonner';

  @override
  String get billingUsed => 'Utilisé';

  @override
  String get billingAvailable => 'Disponible';

  @override
  String get billingReserved => 'Réservé pour des séances actives';

  @override
  String get billingHeld => 'En attente de comptabilisation';

  @override
  String get billingExpiry => 'La période actuelle se termine';

  @override
  String billingNextPlan(String plan, String date) {
    return 'Changements à $plan sur $date';
  }

  @override
  String get billingScheduledPlan => 'Prévu';

  @override
  String get billingMonthly => 'par mois';

  @override
  String get billingProcessing => 'En attente de confirmation d’achat...';

  @override
  String get billingOriginalChannel =>
      'Gérez cet abonnement là où vous l’avez souscrit.';

  @override
  String get billingStoreUnavailable =>
      'Le magasin ou les produits d\'abonnement ne sont pas disponibles sur cet appareil.';

  @override
  String get billingPurchaseFailed =>
      'Impossible de confirmer l’achat. Actualisez ou restaurez les achats, puis réessayez.';

  @override
  String get billingPlanFree => 'Gratuit';

  @override
  String get billingPlanFamily6 => 'Famille Essentiel';

  @override
  String get billingPlanFamily12 => 'Famille Plus';

  @override
  String get billingPlanRelay30 => 'Relay Essentiel';

  @override
  String get billingPlanRelay100 => 'Relay Standard';

  @override
  String get billingPlanRelay500 => 'Relay Grande capacité';

  @override
  String get billingRestoreBeforeChange =>
      'Rétablissez vos achats avant de modifier cet abonnement.';

  @override
  String get billingPurchaseInProgress =>
      'Un achat est déjà en cours. Terminez-le ou réessayez plus tard.';

  @override
  String get billingQuotaExhausted =>
      'Cet espace a épuisé son quota Relay. Changez d’offre ou attendez la prochaine période de facturation.';

  @override
  String get billingIntro => 'Un peu plus de place pour tous à la maison.';

  @override
  String get billingCurrentPlan => 'Le plan actuel';

  @override
  String get billingNoSubscription => 'Sans abonnement';

  @override
  String get billingFreeDescription =>
      'Vous pouvez l’utiliser, même sans abonnement.';

  @override
  String get billingChoosePlan => 'Choisissez votre plan';

  @override
  String get billingPricePending => 'Prix indisponible';

  @override
  String billingMonthlyTraffic(String amount) {
    return '$amount Go par mois';
  }

  @override
  String billingMembers(int count) {
    return '$count membres de la famille';
  }

  @override
  String billingSpeed(String amount) {
    return 'Jusqu\'à $amount MB/s';
  }

  @override
  String get usageTitle => 'Utilisation';

  @override
  String usageAmount(String amount) {
    return '$amount Go';
  }

  @override
  String usageTotal(String amount) {
    return 'sur $amount Go pour ce cycle';
  }

  @override
  String usageUsed(String amount) {
    return '$amount Go utilisés';
  }

  @override
  String get usageExhausted => 'Quota épuisé';

  @override
  String usageProgress(String used, String total) {
    return '$used Go utilisés sur $total Go.';
  }

  @override
  String usageRenews(String date) {
    return 'Le quota est réinitialisé le $date';
  }

  @override
  String usageEnds(String date) {
    return 'Le cycle actuel se termine le $date';
  }

  @override
  String get usageViewPlans => 'Voir les offres';

  @override
  String get usageScope =>
      'Seuls les transferts via le Relay officiel sont décomptés de ce quota. Les connexions locales et votre propre Relay sont indépendants.';

  @override
  String get usageNotEnabled =>
      'Le suivi de l\'utilisation n\'est pas encore disponible. Votre plan apparaîtra ici une fois qu\'il sera activé.';

  @override
  String get plAudioCdRequired =>
      'Les fichiers CDA pointent vers un audio CD.Ouvrez la piste à partir d\'un lecteur optique Windows avec le disque d\'origine inséré.';

  @override
  String get plProtectedAudioUnsupported =>
      'La lecture de Protected Audible/AAX n\'est pas prise en charge; sélectionnez un fichier audio non crypté autorisé.';

  @override
  String get tvSettingsDescription =>
      'Ajustez la lecture, les sous-titres, l’apparence et le partage.\nOuvrez un paramètre pour plus d\'options.';

  @override
  String get videoCacheTitle => 'Cache vidéo';

  @override
  String get videoCacheDescription =>
      'Stocke sur cet appareil les index vidéo, les données visionnées récemment et les données préchargées. Le cache est conservé au redémarrage de l’application.';

  @override
  String get videoCacheSize => 'Limite du cache';

  @override
  String get videoCacheLimitDescription =>
      'Quand le cache est plein, les données vidéo utilisées le moins récemment sont supprimées automatiquement.';

  @override
  String get videoCacheUsed => 'Données en cache';

  @override
  String get videoCacheClear => 'Vider le cache vidéo';

  @override
  String get videoCacheClearTitle => 'Vider le cache vidéo ?';

  @override
  String get videoCacheClearDescription =>
      'Supprime les index et segments vidéo en cache. Les vidéos d’origine et l’historique sont conservés. La lecture en cours peut s’interrompre brièvement le temps du rechargement.';

  @override
  String get videoCacheCleared => 'Cache vidéo vidé.';

  @override
  String get videoCacheClearFailed =>
      'Impossible de vider le cache vidéo. Réessayez.';

  @override
  String get videoCacheDisabled => 'Désactivé';

  @override
  String get videoCacheUnavailable => 'Indisponible';

  @override
  String get plInfoDynamicRange => 'Range dynamique de source';

  @override
  String get plInfoVideoOutput => 'Affichage de la sortie';

  @override
  String get plInfoRenderer => 'Vidéo Render';

  @override
  String aiToolCallsSummary(int count) {
    return 'Téléchargement de l\'appel d\'outils $count';
  }

  @override
  String get aiReasoningDetails => 'raisonnable';

  @override
  String get deviceEnrollmentTitle => 'Mettre en place ce dispositif';

  @override
  String deviceEnrollmentCount(int used, int limit) {
    return 'Éléments : $used / $limit';
  }

  @override
  String get deviceEnrollmentFull =>
      'La limite de votre appareil a été atteinte. Sélectionnez un appareil pour vous déconnecter et remplacez-le par celui-ci.';

  @override
  String get deviceEnrollmentAvailable =>
      'Vous pouvez continuer sur cet appareil, ou sélectionner un ancien appareil à remplacer.';

  @override
  String get deviceEnrollmentReplace =>
      'Remplacer l\'appareil sélectionné et poursuivre';

  @override
  String get deviceEnrollmentContinue => 'Continuer sur cet appareil';

  @override
  String get deviceEnrollmentConfirm =>
      'L\'appareil sélectionné sera désinscrit et perdra son accès.L\'historique de son horloge demeure, et cet appareil utilisera son groupe d\'horloge.';

  @override
  String get deviceEnrollmentAuthRequired =>
      'Connectez-vous à nouveau avec un compte d\'administrateur d\'espace pour gérer les appareils.';

  @override
  String get deviceEnrollmentRefresh => 'Récupération des appareils';

  @override
  String get spaceAutomaticSync => 'La synchronisation automatique est en';

  @override
  String get spaceAutomaticSyncHint =>
      'Les changements se synchronisent automatiquement en arrière-plan.';

  @override
  String get spaceSyncWaiting => 'En attendant la synchronisation';

  @override
  String get spaceSyncWorking => 'Synchronisation';

  @override
  String get pairingDeviceHeading => 'Ajouter un appareil de lecture';

  @override
  String get pairingDevicePrepare =>
      'Sur le nouvel appareil, sélectionnez Rejoindre un espace existant et laissez le code QR sur l\'écran.';

  @override
  String get pairingDeviceReview =>
      'Vérifiez le nom de l’appareil et choisissez son groupe de visionnage. L’appareil rejoindra l’espace après votre confirmation.';

  @override
  String get pairingConnectorHeading => 'Connecter vos services multimédias';

  @override
  String get pairingConnectorPrepare =>
      'Dans le gestionnaire Connector, ouvrez Réglages → Association à l’espace → Créer un code d’association. Laissez le code affiché.';

  @override
  String get pairingConnectorReview =>
      'Vérifiez le nom du connecteur avant de confirmer. Ses services de médias publiés seront alors disponibles pour cet espace.';

  @override
  String get pairingPrepare => 'Préparer l’autre appareil';

  @override
  String get pairingConfirm => 'Vérifier avant de confirmer';

  @override
  String get pairingManual => 'Saisir un code d’association';

  @override
  String get pairingCodeHint =>
      'Utilisez le code affiché sur l\'autre appareil, ou collez son lien de paire. La validité suit le appareil générateur; si elle expire, générez un nouveau code là.';

  @override
  String get pairingReview => 'Suivant : vérifier les informations';

  @override
  String get pairingScanHint =>
      'Scannez le code QR affiché sur l’autre appareil. Vous pourrez vérifier les informations avant l’ajout.';

  @override
  String get billingPrivacyPolicy => 'Politique de confidentialité';

  @override
  String get billingTermsOfUse => 'Conditions d\'utilisation';

  @override
  String get accountDeleteTitle => 'Supprimer le compte';

  @override
  String get accountDeleteDescription =>
      'Supprimez définitivement votre compte et déconnectez-vous sur tous les appareils.';

  @override
  String get accountDeleteConfirmBody =>
      'Votre compte OpenPlayX sera définitivement supprimé et vous vous déconnecterez de tous les appareils. Annuler chaque abonnement actif séparément dans l\'App Store, Google Play ou sur le site Web sur lequel vous vous êtes abonné.';

  @override
  String get accountDeleteConfirmAction => 'Désactiver définitivement';

  @override
  String get spacePasswordTitle => 'Mot de passe de l’espace';

  @override
  String get spacePasswordSetup => 'Définir le mot de passe de l’espace';

  @override
  String get spacePasswordUnlock => 'Déverrouiller l’espace';

  @override
  String get spacePasswordChange => 'Changer le mot de passe de l’espace';

  @override
  String get spacePasswordHint =>
      'Optionnel. Utilisez au moins 12 caractères pour débloquer les informations d\'identification de service sauvegardées sur de nouveaux appareils. Votre mot de passe spatial n\'est pas envoyé au serveur.';

  @override
  String get spacePasswordUnlockHint =>
      'Saisissez une fois le mot de passe de l’espace pour déverrouiller les mots de passe de service enregistrés sur cet appareil.';

  @override
  String get spacePasswordConfirm => 'Confirmer le mot de passe de l’espace';

  @override
  String get spacePasswordPrevious => 'Mot de passe actuel de l’espace';

  @override
  String get spacePasswordInvalid =>
      'Le mot de passe est incorrect ou la sauvegarde chiffrée a changé. Réessayez.';

  @override
  String get spacePasswordLength =>
      'Utilisez au moins 12 caractères et pas plus de 1024 octets (UTF-8).';

  @override
  String get spacePasswordMismatch => 'Les mots de passe ne correspondent pas.';

  @override
  String get spacePasswordForgot => 'Mot de passe de l’espace oublié';

  @override
  String get spacePasswordReset => 'Réinitialiser le mot de passe de l’espace';

  @override
  String get spacePasswordResetWarning =>
      'La réinitialisation remplace la clé de chiffrement.Les informations de service chiffrées sauvegardées devront être saisies à nouveau; l\'historique de la bibliothèque et de la visualisation demeurent.';

  @override
  String get spacePasswordLegacyMissing =>
      'Obtenez l\'accès à partir d\'un appareil existant, ou réinitialisez avec votre compte de messagerie lié et entrez à nouveau les informations d\'identification du service.';

  @override
  String get spacePasswordFailed =>
      'Vérifiez la connexion et réessayez. Si le mot de passe a été modifié depuis un autre appareil, rouvrez cette page.';

  @override
  String get spacePasswordRemember =>
      'Gardez ce mot de passe. Il n\'y a pas de clé de récupération séparée. Si aucun appareil ne peut débloquer l\'espace, un compte de messagerie lié peut le réinitialiser, mais les informations de service enregistrées doivent être saisies à nouveau.';

  @override
  String get spacePasswordSpaceId => 'Identifiant de l’espace';

  @override
  String get spacePasswordRecoverHint =>
      'Si vous avez associé une adresse e-mail, utilisez-la pour vous connecter. Sinon, saisissez l’identifiant et le mot de passe de l’espace. L’identifiant figure dans les réglages de l’espace.';

  @override
  String get spacePasswordLegacyRecovery => 'Ancienne clé de récupération';

  @override
  String get spacePasswordSkip => 'Pas maintenant';

  @override
  String get spacePasswordSkipHint =>
      'Les nouveaux appareils ont besoin d’un mot de passe ou d’un jeton pour chaque service. Cet appareil peut les mémoriser.';

  @override
  String get extLocalToken => 'Télécharger sur ce dispositif';

  @override
  String get extLocalTokenHint =>
      'Ce jeton demeure sur cet appareil. Vous pouvez utiliser le service sans votre mot de passe d\'espace.';

  @override
  String get spacePasswordAnonymousSkipHint =>
      'Sans un e-mail lié ou un mot de passe d\'espace, la perte de tous les appareils joints signifie que cet espace ne peut pas être récupéré.';

  @override
  String get flowNext => 'Continuez';

  @override
  String get flowDetails => 'En savoir plus';

  @override
  String get flowEmailTitle => 'Quel est votre email ?';

  @override
  String get flowEmailHint => 'Nous vous enverrons un code de vérification.';

  @override
  String get flowCodeTitle => 'Vérifiez votre email';

  @override
  String get flowAccountTitle => 'Choisissez un mot de passe de connexion';

  @override
  String get flowAccountHint =>
      'Au moins 12 caractères, pour vous connecter à votre compte.';

  @override
  String get flowSyncTitle => 'Synchroniser vos mots de passe de service ?';

  @override
  String get flowSyncHint =>
      'Utilisé pour récupérer cet espace et déverrouiller les informations de service enregistrées sur de nouveaux appareils – séparés de votre mot de passe de connexion par courriel.';

  @override
  String get flowEnableSync => 'Activer la synchronisation des mots de passe';

  @override
  String get flowNewTitle => 'Choisissez un mot de passe pour l’espace';

  @override
  String get flowNewHint =>
      'Au moins 12 caractères. Utilisé pour la récupération de l\'espace sur de nouveaux appareils, séparé de votre mot de passe de connexion par courriel.';

  @override
  String get flowConfirmTitle => 'Entrez-le encore une fois';

  @override
  String get flowConfirmHint =>
      'Saisissez à nouveau le nouveau mot de passe de l’espace.';

  @override
  String get flowUnlockTitle =>
      'Déverrouiller les mots de passe de service sauvegardés';

  @override
  String get flowUnlockHint =>
      'Vous n\'avez qu\'à déverrouiller une fois sur cet appareil.';

  @override
  String get flowCurrentTitle => 'Saisissez le mot de passe actuel de l’espace';

  @override
  String get flowCurrentHint =>
      'Vérifiez-le, puis choisissez un nouveau mot de passe.';

  @override
  String get flowResetTitle =>
      'Reconfigurer la synchronisation des mots de passe ?';

  @override
  String get flowResetHint =>
      'Vous devrez saisir à nouveau les mots de passe des services. Votre bibliothèque et votre historique de lecture sont conservés.';

  @override
  String get flowResetContinue => 'Continuer la vérification du compte';

  @override
  String get flowResetVerify => 'Vérifiez votre compte email';

  @override
  String get flowResetVerifyHint =>
      'Saisissez le mot de passe de connexion à votre compte.';

  @override
  String get flowSpaceIdTitle => 'Saisissez l’identifiant de l’espace';

  @override
  String get flowSpaceIdHint =>
      'Vous le trouverez dans les réglages de l’espace sur votre appareil d’origine.';

  @override
  String get flowPasswordSaved => 'Synchronisation des mots de passe activée';

  @override
  String get flowPasswordChanged => 'Le mot de passe de l’espace a été modifié';

  @override
  String get flowPasswordReset =>
      'Réinitialisation du mot de passe de l’espace';

  @override
  String get flowPasswordUnlocked => 'Cet appareil est déverrouillé';

  @override
  String get flowAnonymousWarning =>
      'Si vous sautez le mot de passe, gardez un appareil joint. Sans email ou mot de passe, perdre tous les appareils signifie que vous ne pouvez pas récupérer cet espace.';

  @override
  String get flowNotNow => 'Pas maintenant';

  @override
  String flowStep(int current, int total) {
    return 'Étape $current sur $total';
  }

  @override
  String get flowSyncOff => 'Synchronisation des mots de passe désactivée';

  @override
  String get flowSyncOn => 'Synchronisation des mots de passe activée';

  @override
  String get flowDeviceLocked => 'Déverrouiller sur cet appareil';

  @override
  String get spaceHomeIdentity => 'Mon espace';

  @override
  String get spaceHomeDaily => 'Utilisez sur vos appareils';

  @override
  String get spaceHomeManage => 'Gérer votre espace';

  @override
  String get spaceHomeDevicesHint => 'Afficher les appareils dans cet espace';

  @override
  String get spaceHomeMediaHint =>
      'Choisir les sources de médias pour partager et parcourir les médias partagés';

  @override
  String get spaceHomeRemoteHint =>
      'Gérer les connecteurs à domicile, les services partagés et l\'utilisation du relais';

  @override
  String get spaceHomeAccountHint =>
      'Gestion de l’email et de l’enregistrement';

  @override
  String get spaceRemotePurpose =>
      'Accéder aux services à domicile en étant à l\'écart';

  @override
  String get spaceRemoteHint =>
      'Connectez votre connecteur maison, puis utilisez les services qu\'il publie.';

  @override
  String get spaceConnectorMeaning =>
      'Connecteur connecté à vos services à domicile';

  @override
  String get spaceConnectorMeaningHint =>
      'Connecte les services ménagers tels que votre NAS à cet espace.';

  @override
  String get spaceRelayMeaning => 'Le relais fournit le chemin à distance';

  @override
  String get spaceRelayMeaningHint =>
      'Avance les connexions entre l\'application et Connector ; le nœud est automatiquement sélectionné.';

  @override
  String get spaceRemoteEmpty => 'Aucun appareil domestique connecté';

  @override
  String get spaceRemoteEmptyHint =>
      'Suivez les étapes ci-dessous pour installer et lier Connector sur votre ordinateur domestique ou NAS.';

  @override
  String get spaceDiagramPhone => 'Votre téléphone';

  @override
  String get spaceDiagramForward => 'Transfert à distance';

  @override
  String get spaceDiagramHome => 'à la maison';

  @override
  String get spaceDiagramConnect => 'Services de connexion';

  @override
  String get spaceDiagramServices => 'Home Services';

  @override
  String get spaceDiagramAutomatic =>
      'Le nœud relay est sélectionné automatiquement';

  @override
  String get spaceDiagramAccessible =>
      'Accès à distance : votre application téléphonique se connecte via Relay à votre connecteur maison pour accéder aux fichiers ou utiliser les services de téléchargement.';

  @override
  String get spaceDiagramExamples => 'Fichiers / Médias / Téléchargements';

  @override
  String get spaceConnectorDownload => 'Télécharger et installer Connector';

  @override
  String get spaceConnectorDownloadStep => 'Télécharger et installer Connector';

  @override
  String get spaceConnectorBindStep => '2 – Se connecter à cet espace';

  @override
  String get spaceConnectorDownloadFailed =>
      'Je n\'arrive pas à ouvrir la page de téléchargement.Veuillez réessayer.';

  @override
  String get spaceConnectorAdd => 'Ajouter un connecteur';

  @override
  String get spaceAddDeviceHint =>
      'Scannez le code QR affiché sur le nouvel appareil.';

  @override
  String get spaceReviewDevice => 'Révision du dispositif';

  @override
  String get spaceDeviceGroupQuestion =>
      'Quel groupe devrait utiliser cet appareil?';

  @override
  String get spaceDeviceNewGroup => 'Créer un groupe d\'horloge';

  @override
  String get spaceDeviceConfirm => 'Confirmez et ajoutez le dispositif';

  @override
  String get spaceDeviceApproved =>
      'Appareil approuvé. Il se joindra automatiquement.';

  @override
  String get syncSpaceJoining =>
      'Approbation reçue. Configuration de cet appareil...';

  @override
  String get spacePairingUnavailable =>
      'Cette requête n\'est plus disponible. Demandez au nouvel appareil un code frais.';

  @override
  String get spacePairingKeyMismatch =>
      'Le code QR et la demande ne correspondent pas. Générez un nouveau code sur l’appareil à associer.';

  @override
  String get spaceRemoteStatusUnavailable =>
      'Impossible de charger le statut du connecteur';

  @override
  String get spaceRemoteNoPublishedServices => 'Pas de services actifs';

  @override
  String get spaceRemoteServicesPublished => 'Home Services Publié';

  @override
  String get spaceRemotePublishedHint =>
      'Testez un service publié à partir d\'un autre réseau pour vérifier l\'accès à distance.';

  @override
  String get spaceRemoteSetupTitle => 'Mettre en place un connecteur';

  @override
  String get spaceRemoteInstallStepHint =>
      'Installez et démarrez Connector sur un appareil qui reste connecté à la maison.';

  @override
  String get spaceRemoteBindStepHint =>
      'Scannez le code QR ou saisissez le code d’association affiché dans Connector.';

  @override
  String get spaceRemotePublishStep => '3 – Offrir un service';

  @override
  String get spaceRemotePublishStepHint =>
      'Dans le gestionnaire Connector, ajoutez et activez les services que vous souhaitez partager.';

  @override
  String get spaceRemoteHowItWorks => 'Comment fonctionne l\'accès à distance';

  @override
  String get spaceRemoteMediaAccess => 'Accès médiatique';

  @override
  String get spaceRemoteMediaAccessHint =>
      'Jouez à partir de votre bibliothèque comme d\'habitude. OpenPlayX utilise une connexion directe lorsque disponible et relay pour les sources publiées lorsque nécessaire.';

  @override
  String get spaceRemoteServiceAccess => 'API / MCP Accès';

  @override
  String get spaceRemoteServiceAccessHint =>
      'Ouvrez un service publié dans Réglages → Extensions → Extensions MCP pour vérifier sa connexion.';

  @override
  String get spaceRemoteOtherServices => 'Autres services publiés';

  @override
  String get spaceRemoteConnectorStatus => 'Statut du connecteur';

  @override
  String get spaceRemoteNoRelayReport =>
      'Aucune connexion de relay encore signalée.';

  @override
  String spaceRemoteLastRelayReport(String time) {
    return 'Dernier rapport relay $time';
  }

  @override
  String get diagTitle => 'Diagnostiques';

  @override
  String get diagHealth => 'Système de santé';

  @override
  String get diagChecking => 'Vérifier...';

  @override
  String diagIssues(int count) {
    return 'Articles à surveiller : $count';
  }

  @override
  String get diagNoIssues => 'Aucun problème dans les contrôles vérifiés';

  @override
  String get diagNoVerifiedIssues => 'En attente de résultats vérifiés';

  @override
  String diagLastChecked(String time) {
    return 'Voir le $time';
  }

  @override
  String diagLastSync(String time) {
    return 'Dernière tentative de synchronisation : $time';
  }

  @override
  String get diagPlaybackIssue => 'Lecture et accès';

  @override
  String get diagSources => 'Sources médiatiques';

  @override
  String get diagSync => 'Espace synchronisé';

  @override
  String get diagPlayerStorage => 'Joueur et stockage';

  @override
  String get diagExternal => 'AI - Services externes';

  @override
  String get diagHealthy => 'Normalement';

  @override
  String get diagAttention => 'Besoin d\'attention';

  @override
  String get diagUnavailable => 'indisponible';

  @override
  String get diagUnconfigured => 'Pas configuré';

  @override
  String get diagUnknown => 'inconnues';

  @override
  String get diagRecorded =>
      'Basé sur l\'état le plus récent disponible pour cet appareil.';

  @override
  String get diagUnchecked => 'Le dernier statut n\'a pas été vérifié.';

  @override
  String get diagTimeout =>
      'Testez à nouveau ou vérifiez les paramètres de connexion.';

  @override
  String get diagCheckFailed =>
      'L\'enquête n\'a pas permis de confirmer la cause.';

  @override
  String get diagAccessDenied =>
      'L\'accès a été refusé.Réviser les autorisations de source ou vous connecter à nouveau.';

  @override
  String get diagFileMissing =>
      'Les médias demandés n\'ont pas pu être trouvés.';

  @override
  String get diagNoRoute =>
      'La route de connexion demandée n\'est pas disponible.';

  @override
  String get diagSyncPending =>
      'Cet appareil a des changements en attente de synchronisation.';

  @override
  String get diagSyncFailed =>
      'La dernière synchronisation a signalé un problème.';

  @override
  String get diagSpaceKey =>
      'Débloquer l\'espace sur cet appareil pour synchroniser les données protégées.';

  @override
  String get diagProfile =>
      'Le profil Relay n\'a pas pu être chargé ou a expiré.';

  @override
  String get diagRelayConfigured =>
      'Un itinéraire Relay est configuré. L\'accessibilité en direct n\'a pas été vérifiée.';

  @override
  String get diagPaymentIssue =>
      'L\'abonnement a signalé un problème de paiement.';

  @override
  String get diagLowDisk => 'Le stockage disponible est faible.';

  @override
  String get diagUnknownDisk =>
      'La lecture est prise en charge. La capacité de stockage n\'est pas disponible sur cet appareil.';

  @override
  String get diagUnsupportedPlayer =>
      'Cet appareil n\'a pas de moteur de lecture pris en charge.';

  @override
  String get diagFolderReachable =>
      'Peut lister le dossier source en utilisant votre accès actuel.';

  @override
  String diagConfiguredCount(int count) {
    return 'Résultats de recherche : $count';
  }

  @override
  String diagPending(int count) {
    return 'Modifications en attente : $count';
  }

  @override
  String diagDisk(String amount) {
    return 'Disponible sur cet appareil : $amount GB';
  }

  @override
  String diagQuota(String amount) {
    return 'Indemnité de relais restante: $amount GB';
  }

  @override
  String get diagSourceHint =>
      'Les vérifications de dossiers sont disponibles pour les sources directes prises en charge. Les sources distantes et cloud utilisent leur statut enregistré le plus récent.';

  @override
  String get diagCheckFolder => 'vérifier';

  @override
  String get diagRetrySync => 'Retour sur Sync';

  @override
  String get diagOpenSettings => 'Réglages liés à l\'ouverture';

  @override
  String get diagTechnical => 'Détails techniques';

  @override
  String get diagReport => 'Rapport et feedback';

  @override
  String get diagReportHint =>
      'Prévisualiser, copier ou joindre un rapport de diagnostic.';

  @override
  String get diagReportPreview => 'Rapport prévisionnel';

  @override
  String get diagPrivacy =>
      'Le rapport comprend les résultats de vérification et les timestamps. Il exclut les noms de source, les chemins, les adresses, les informations d\'identification et le contenu multimédia.';

  @override
  String get diagEnvironment => 'Inclut l\'application et les versions OS';

  @override
  String get diagSaveReport => 'Enregistrer le rapport JSON';

  @override
  String get diagExportFailed =>
      'Impossible d\'exporter le rapport. essayez à nouveau.';

  @override
  String get diagFeedbackPrivacy =>
      'OpenPlayX envoie votre message et tout rapport sélectionné lorsque vous choisissez Envoyer.';

  @override
  String get diagReproSteps => 'Les étapes pour reproduire (facultatif)';

  @override
  String get diagAttach => 'Rapport Diagnostic de l\'Accueil';

  @override
  String diagLastObserved(String time) {
    return 'Dernier rapport relay : $time';
  }

  @override
  String get diagConnectorReported =>
      'Un connecteur a signalé un nœud Relay. L\'accessibilité en direct n\'a pas été vérifiée.';

  @override
  String get diagRecheckMedia => 'Vérifiez à nouveau les médias';

  @override
  String get diagRetryPlayback => 'Revenir et réessayer la lecture';

  @override
  String get diagMediaAccess => 'Fichier d\'accès';

  @override
  String get diagDirectPath => 'Chemin direct';

  @override
  String get diagRelayPath => 'Route de relief';

  @override
  String get diagDecoder => 'Décodage';

  @override
  String get diagFileReachable =>
      'La source a répertorié cet élément ou le périphérique a ouvert le fichier local.';

  @override
  String get diagDirectReachable =>
      'Le point final direct a répondu avec son identité paire.';

  @override
  String get diagDirectUnavailable =>
      'Impossible de vérifier le point final direct depuis cet appareil.';

  @override
  String get diagRelayEntryReachable =>
      'L\'entrée de relais a passé le contrôle TLS. l\'accès aux médias a encore besoin de vérification.';

  @override
  String get diagRelayEntryUnavailable =>
      'L\'entrée de Relay n\'a pas pu être atteinte ou vérifiée.';

  @override
  String get diagConnectorRecent =>
      'Le Connector a récemment rapporté son nœud Relay.';

  @override
  String get diagConnectorStale =>
      'Un connecteur n\'a pas signalé son nœud de relay récemment. Vérifiez le serveur si la lecture est affectée.';

  @override
  String get diagSyncConflict =>
      'Un changement de configuration est en conflit avec un autre changement.';

  @override
  String get diagCodecUnverified =>
      'La compatibilité des codecs ne peut être vérifiée qu\'en ouvrant les médias dans le lecteur.';

  @override
  String get diagCompatibilityTried =>
      'Le joueur a déjà essayé un deuxième moteur de décodage.';

  @override
  String get diagProtectedMedia =>
      'Ce support nécessite un disque audio ou utilise une protection contre la copie non prise en charge.';

  @override
  String get diagExternalVerified =>
      'Le répertoire de modèle ou la liste d\'outils a confirmé la capacité configurée.';

  @override
  String get diagExternalIncompatible =>
      'Le service a répondu, mais son répertoire de modèle ou sa liste d\'outils ne correspondaient pas à la configuration.';

  @override
  String get diagNetworkUnavailable =>
      'La source n\'a pas pu être atteinte via la connexion actuelle.';

  @override
  String get diagCodecs => 'Codecs détectés';

  @override
  String get diagCodecIdentified =>
      'Les métadonnées du fichier ont identifié ces codecs. Le moteur de lecture a encore besoin de vérifier le décodage.';

  @override
  String get remotePlatformForgotPassword => 'Oublier son mot de passe ?';

  @override
  String get remotePlatformForgotPasswordHelp =>
      'La réinitialisation du mot de passe dans l’application n’est pas encore disponible. Si vous avez associé Google ou Apple, utilisez ce fournisseur pour vous connecter. Pour rejoindre un espace existant, vous pouvez aussi utiliser un autre appareil ou récupérer l’accès avec le mot de passe de l’espace ou la clé de récupération.';

  @override
  String get remotePlatformEmailAlreadyRegistered =>
      'Cet e-mail est déjà enregistré. Vous pouvez changer directement pour vous connecter.';

  @override
  String get remotePlatformSwitchToLogin => 'Passer à la connexion';

  @override
  String get syncFailureUnavailable =>
      'Impossible d\'accéder au service de synchronisation en ce moment. Vérifiez votre réseau et réessayez.';

  @override
  String get syncFailureNetwork =>
      'La connexion réseau a échoué pendant la synchronisation. Vérifiez votre réseau et essayez à nouveau.';

  @override
  String get syncFailureAuth =>
      'Votre session de synchronisation a expiré ou nécessite une vérification. Veuillez vous connecter ou ré-verifier cet appareil.';

  @override
  String get syncContinueLocal => 'Continuez avec les médias locaux / cachés';

  @override
  String get spaceNotJoinedStatus => 'Pas dans un espace';

  @override
  String get pairingApproveAdminRequired =>
      'Seul un administrateur de l\'espace peut ajouter des appareils. Approuvez à partir d\'un appareil d\'administration ou demandez à votre administrateur de l\'espace de l\'aide.';

  @override
  String get pairingScanUnsupportedTv =>
      'La lecture de codes QR n’est pas disponible sur les téléviseurs. Saisissez le code d’association manuellement ci-dessous.';

  @override
  String get pairingScanUnsupportedPlatform =>
      'Cette plateforme ne peut pas lire les codes QR. Saisissez le code d’association manuellement ci-dessous.';

  @override
  String get pairingScanErrorPermission =>
      'L’accès à la caméra a été refusé. Autorisez-le dans les réglages système, choisissez une image contenant un code QR ci-dessous ou revenez en arrière pour saisir le code d’association.';

  @override
  String get pairingScanErrorUnsupported =>
      'Aucune caméra utilisable n\'a été détectée sur cet appareil ou sur ce simulateur. Choisissez une image QR ci-dessous, ou revenez pour entrer le code de paire manuellement.';

  @override
  String get pairingScanBackToManual =>
      'Revenir pour saisir le code manuellement';

  @override
  String get syncCoverageSummaryAutoTitle => 'Synchronisation automatique';

  @override
  String get syncCoverageSummaryAutoBody =>
      'Partages de réseau et serveurs multimédias (Jellyfin, Emby, Plex): paramètres de connexion, identifiants cryptés, catalogue de bibliothèque et historique de visualisation des groupes.';

  @override
  String get syncCoverageSummaryReloginTitle =>
      'Récupérez-vous sur chaque appareil';

  @override
  String get syncCoverageSummaryReloginBody =>
      'Les lecteurs cloud synchronisent leur configuration de compte et de dossier, mais l\'autorisation de connexion reste par appareil.';

  @override
  String get syncCoverageSummaryLocalTitle =>
      'Restez sur cet appareil uniquement';

  @override
  String get syncCoverageSummaryLocalBody =>
      'Les dossiers et fichiers locaux sur cet appareil ne sont jamais téléchargés ou synchronisés.';

  @override
  String get syncCoverageDetailsTitle =>
      'Table de synchronisation complète & détails';

  @override
  String get syncSpaceRolesPending => 'Confirmation de synchronisation';

  @override
  String get spaceRemotePlainIntro =>
      'Accédez et diffusez votre bibliothèque de médias à domicile pendant que vous êtes loin de chez vous. Suivez les étapes de configuration ci-dessous pour vous connecter à votre serveur à domicile.';

  @override
  String get spaceRemoteStepDone => 'Terminé';

  @override
  String get spaceRemoteStepPending => 'pas fait';

  @override
  String get spaceRemoteBindDoneHint =>
      'Connectez-vous à cet espace. Vous pouvez connecter un autre connecteur si nécessaire.';

  @override
  String get removeSource => 'Supprimer la source';

  @override
  String removeSourceTitle(String name) {
    return 'Supprimer la source « $name » ?';
  }

  @override
  String get removeSourceWillClearTitle => 'Des données locales à nettoyer';

  @override
  String get removeSourceWillKeepTitle => 'Reste intacte';

  @override
  String removeSourceClearConnectionItems(int fileSources) {
    return 'Paramètres de connexion, détails de connexion et sources de fichiers $fileSources (index de bibliothèque, progrès de lecture et informations médias).';
  }

  @override
  String removeSourceActiveWorkNote(int playing, int running) {
    return '$playing reproductions actives et $running demandes peuvent être terminées.';
  }

  @override
  String removeSourceClearFileSourceItems(int count) {
    return 'Index de la bibliothèque, enregistrements de fichiers, progrès de lecture et informations médias pour les articles liés $count.';
  }

  @override
  String get removeSourceKeepFilesDetail =>
      'Les fichiers originaux de votre appareil, NAS, serveur multimédia ou stockage cloud ne seront pas supprimés.';

  @override
  String get sourceCommonSection => 'Sources communes';

  @override
  String get scopeOverlapTitle => 'Follet de gamme Overlaps';

  @override
  String scopeOverlapExact(String name, String path) {
    return 'J’ai déjà ajouté « $name » ($path).';
  }

  @override
  String scopeOverlapCoveredBy(String name, String path) {
    return 'Déjà couvert par le dossier parent \"$name\" ($path).';
  }

  @override
  String scopeOverlapCovers(String name, String path) {
    return 'Contient le sous-dossier déjà ajouté \"$name\" ($path).';
  }

  @override
  String scopeOverlapMore(int count) {
    return '$count plus de dossiers surplombants';
  }

  @override
  String get scopeOverlapReuse => 'Réutiliser l’existence';

  @override
  String get scopeOverlapAdjust => 'Adapter la sélection';

  @override
  String get scopeOverlapContinue => 'Les importations de toute façon';

  @override
  String get scanProgressTitle => 'Fichier de scan';

  @override
  String get scanProgressDoneTitle => 'Scan complet';

  @override
  String get scanProgressFailedTitle => 'Le scan échoue';

  @override
  String get scanProgressScanningHint =>
      'Les vidéos apparaissent comme elles sont trouvées. Vous pouvez commencer à naviguer maintenant ou continuer dans le fond.';

  @override
  String get scanProgressDoneEmptyHint =>
      'Aucun fichier vidéo pris en charge n\'a encore été trouvé dans ce dossier.';

  @override
  String get scanProgressStartBrowsing => 'Démarrer le browsing';

  @override
  String get scanProgressContinueInBackground => 'Continuer en arrière-plan';

  @override
  String get localChangeFolder => 'Modifier le dossier';

  @override
  String get localSelectedFolderLabel => 'Fichier sélectionné';

  @override
  String get localFolderPickCancelled =>
      'La sélection de dossier a été annulée. Appuyez sur le dessus pour sélectionner un dossier.';

  @override
  String get localFolderPermissionDenied =>
      'L\'accès à ce dossier a été refusé. Permettez l\'accès au stockage dans les paramètres système et essayez à nouveau.';

  @override
  String get localFolderNoVideos =>
      'Aucun fichier vidéo pris en charge n\'a été trouvé dans ce dossier. Vous pouvez choisir un autre dossier ou ajouter des vidéos plus tard.';

  @override
  String get cloudSignInHelpOneDrive =>
      'Accès uniquement à la lecture. Sélectionnez le dossier racine ci-dessous. Pour vous déconnecter complètement de OneDrive, supprimez également cette application dans les autorisations de votre compte Microsoft.';

  @override
  String get cloudSignInHelpGoogleDrive =>
      'Accès uniquement à la lecture sur Google Drive. Sélectionnez le dossier racine ci-dessous après vous être connecté. Pour révoquer complètement l’accès, supprimez également cette application dans les autorisations de votre compte Google.';

  @override
  String get cloudSignInHelpDropbox =>
      'Accès uniquement à la lecture à Dropbox. Sélectionnez le dossier racine ci-dessous après vous être connecté. Pour révoquer complètement l’accès, supprimez également cette application dans vos paramètres d’applications Dropbox Connected.';

  @override
  String get cloudDisconnectHelpOneDrive =>
      'Nettoie les identifiants locaux et arrête les demandes OneDrive. Supprimez également cette application dans les autorisations de votre compte Microsoft pour révoquer la subvention de la plate-forme.';

  @override
  String get cloudDisconnectHelpGoogleDrive =>
      'Nettoie les identifiants locaux et arrête les demandes Google Drive. Supprimez également cette application dans les autorisations de votre compte Google pour révoquer la subvention de la plateforme.';

  @override
  String get cloudDisconnectHelpDropbox =>
      'Nettoie les identifiants locaux et arrête les demandes Dropbox. Supprimez également cette application dans vos paramètres Dropbox Connected Apps pour révoquer la subvention de la plate-forme.';

  @override
  String get cloudAuthStatusUnauthorized => 'pas autorisé';

  @override
  String get cloudAuthStatusAuthorizing => 'Autorisation ...';

  @override
  String get cloudAuthStatusAuthorized => 'autorisée';

  @override
  String get cloudAuthStatusExpired => 'Expiré ou révoqué';

  @override
  String get cloudReauthorizeAction => 'Réautorisations';

  @override
  String cloudAuthorizedAccount(String account) {
    return 'Numéro de compte : $account';
  }

  @override
  String get cloudFolderSelectPrompt =>
      'Sélectionnez un dossier ci-dessous pour limiter l\'accès, ou enregistrer maintenant pour utiliser tous les fichiers.';

  @override
  String get cloudUseAllFiles => 'Utiliser tous les fichiers (root)';

  @override
  String get webdavPresetRequiredAccountHelp =>
      'Requise. Entrez le compte pour ce service WebDAV.';

  @override
  String get webdavPresetRequiredPasswordHelp =>
      'Requise. Entrez le mot de passe de l\'application WebDAV.';

  @override
  String webdavPresetUrlExample(String url) {
    return 'Exemple URL : $url';
  }

  @override
  String get webdavPresetCredentialsRequired =>
      'Entrez le nom d\'utilisateur et le mot de passe WebDAV.';

  @override
  String get s3AccessModeLabel => 'Mode d’accès';

  @override
  String get s3ModeCredentials => 'Identifiants';

  @override
  String get s3ModePublic => 'Accès public';

  @override
  String get s3ModeCredentialsHelp =>
      'Requiert la clé d\'accès ID et la clé d\'accès secret pour signer les demandes.';

  @override
  String get s3ModePublicHelp =>
      'Aucune clé d\'accès n\'est requise ou envoyée.';

  @override
  String get s3AccessKeyHelp =>
      'Identifier votre compte S3 ou votre compte utilisateur IAM.';

  @override
  String get s3SecretKeyHelp =>
      'La clé d’accès privée utilisée pour signer les demandes (requis).';

  @override
  String get s3AccessKeyRequired => 'Entrez la clé d\'accès ID.';

  @override
  String get s3SecretKeyRequired => 'Entrez la clé d’accès secrète.';

  @override
  String get plexSignedInAccount => 'Accéder au compte Plex';

  @override
  String get plexConnectDisabledSignIn =>
      'Connectez-vous d\'abord à votre compte Plex pour permettre la connexion.';

  @override
  String get plexConnectDisabledSelectServer =>
      'Sélectionnez un serveur Plex ci-dessus pour permettre la connexion.';

  @override
  String get plUnmute => 'Immuable';

  @override
  String get plErrorNetworkTitle => 'Connexion réseau échouée';

  @override
  String get plErrorNetworkHint =>
      'Vérifiez votre connexion réseau ou serveur et réessayez.';

  @override
  String get plErrorAuthTitle => 'Inscription expirée ou accès refusé';

  @override
  String get plErrorAuthHint =>
      'Connectez-vous à cette source à nouveau ou vérifiez vos autorisations de fichier.';

  @override
  String get plErrorNotFoundTitle => 'Fichier non trouvé';

  @override
  String get plErrorNotFoundHint =>
      'Le fichier a pu être déplacé, renommé ou supprimé.Retournez pour choisir une autre source.';

  @override
  String get plErrorFormatTitle => 'Format ou codec non pris en charge';

  @override
  String get plErrorFormatHint =>
      'Ce lecteur ne pouvait pas décoder le format vidéo. Essayez une autre version ou exécutez le diagnostic.';

  @override
  String get plErrorFallbackHint =>
      'Vous pouvez réinitialiser la lecture, revenir aux détails pour changer de source ou exécuter le diagnostic.';

  @override
  String get plErrorBackToDetail => 'Retour aux détails';

  @override
  String get extVideoSearchEntry => 'Recherche vidéo externe';

  @override
  String get extDownloadTasksTitle => 'Tâches de téléchargement vidéo';

  @override
  String get extDownloadTasksEmpty => 'Pas encore de téléchargement de vidéos.';

  @override
  String get extCreateDownloadTask => 'Créer une tâche de download';

  @override
  String get extTransferAwaitingPath =>
      'Transfert terminé, en attente d\'un chemin accessible';

  @override
  String get extTransferPlayNow => 'Joue maintenant';

  @override
  String get extTransferAddToLibrary => 'Ajouter à la bibliothèque';

  @override
  String get extTransferViewDetails => 'Détails';

  @override
  String get extTransferTargetSource => 'La source cible';

  @override
  String get extTransferTargetFolder => 'Fichier cible';

  @override
  String get aiStageConnecting => 'Connexion';

  @override
  String get aiStageDownloading => 'Télécharger';

  @override
  String get aiStageWriting => 'écriture';

  @override
  String get aiStageComplete => 'complétée';

  @override
  String get assistantAdvancedSettingsHint =>
      'Le modèle de chat et la transcription vocale sont configurés indépendamment.';

  @override
  String get advancedModeCloud => 'Actualité : Cloud Service';

  @override
  String advancedModeCustom(String model) {
    return 'Actuellement: Custom API · $model';
  }

  @override
  String get aiTabCustomApi => 'Résultats API';

  @override
  String get aiEnableCustomApi => 'Télécharger le code API';

  @override
  String get aiSettingsApplied => 'Enregistré et actif.';

  @override
  String get statusBuiltInSupported => 'bâtiments';

  @override
  String get statusInstanceConfigured => 'Connexion configurée';

  @override
  String get statusNoInstanceConfigured => 'Pas de connexion';

  @override
  String get statusCurrentlyAvailable => 'Disponible maintenant';

  @override
  String get plgLocalModelNotInstalled => 'Modèle local non installé';

  @override
  String get plgInstallOrConfigure => 'Installation / Configuration';

  @override
  String get asrProtocolOpenAiHint =>
      'L’URL du service et le modèle sont obligatoires. Utilise /audio/transcriptions. La clé API est facultative pour les serveurs auto-hébergés.';

  @override
  String get asrProtocolOpenPlayXHint =>
      'L’URL du service et le modèle sont obligatoires. Utilise les API OpenPlayX /v1/capabilities et /v1/transcription-jobs.';

  @override
  String get asrServiceModelRequired => 'Entrez un nom de modèle.';

  @override
  String get asrServiceLanguageInvalid =>
      'Entrez « auto » ou un code de langue de 2 à 3 lettres (p. ex. zh, en).';

  @override
  String get asrServiceTestOk =>
      'Test de connexion passé. Tapez sur Sauvegarder pour appliquer.';

  @override
  String get asrServiceTestUnauthorized =>
      'L’authentification a échoué. Vérifiez votre jeton d’accès.';

  @override
  String get asrServiceTestModelMissing =>
      'Connecté, mais le modèle spécifié n\'est pas disponible sur ce service.';

  @override
  String get asrServiceTestUnreachable =>
      'Ne pas pouvoir accéder au service. Vérifiez le URL et le réseau.';

  @override
  String get asrServiceTestTimeout => 'La connexion est temporisée.';

  @override
  String get asrServiceTestTlsFailed =>
      'TLS vérification de certificat échoué.';

  @override
  String get asrServiceTestFailed =>
      'Le test de connexion a échoué. Vérifiez le protocole, URL, et les informations d\'identification.';

  @override
  String get asrModeReady => 'prêt';

  @override
  String get asrModeNeedDownload => 'Modèle de téléchargement requis';

  @override
  String get asrModeNeedConfig => 'Installation du service nécessaire';

  @override
  String get pluginSetupSteps => 'Étapes de configuration';

  @override
  String get tmdbGoogleSignIn => 'Se connecter à TMDB avec Google';

  @override
  String get tmdbGoogleSignInHint =>
      'Connectez-vous dans votre navigateur, puis revenez ici. sautez cette étape si vous êtes déjà connecté.';

  @override
  String get tmdbRequestToken => '2 - Demander et copier le token';

  @override
  String get tmdbRequestTokenHint =>
      'Ouvrez TMDB API Paramètres et copiez votre API Read Access Token une fois disponible.';

  @override
  String get tmdbPasteToken => '3 – Passez et vérifiez le token';

  @override
  String get tmdbPasteTokenHint =>
      'Insérez-le dans le champ TMDB Read Access Token ci-dessus, puis sélectionnez Vérifier et enregistrer.';

  @override
  String get tmdbTabCustomToken => 'Coup de coeur (direct)';

  @override
  String get tmdbEnableCustomToken => 'Activer le custom token';

  @override
  String get followSystemOrientationDescription =>
      'Lorsque le lecteur est éteint, la lecture reste dans l\'orientation actuelle de l\'écran au lieu de la rotation automatique ; vous pouvez toujours rouler manuellement dans le lecteur.';

  @override
  String get videoCacheEmptyHint => 'Le cache vidéo est vide.';

  @override
  String videoCacheClearedDetail(String freed, String remaining) {
    return 'Espace libéré : $freed. Espace encore utilisé : $remaining.';
  }

  @override
  String get subtitleDefaultLanguageDescription =>
      'Ce réglage concerne la sélection automatique des sous-titres. La langue de l’interface se règle séparément. « Système » suit la langue de l’appareil. En l’absence de correspondance, une piste forcée ou par défaut est utilisée. À défaut, les sous-titres sont désactivés.';

  @override
  String get subtitleSizePreviewLabel => 'prévisions';

  @override
  String get subtitleSizePreviewSample => 'Aperçu des sous-titres';

  @override
  String get updateAppTitle => 'App mise à jour';

  @override
  String get updateNotChecked =>
      'Appuyez sur pour vérifier les nouvelles versions.';

  @override
  String get userFeedbackContextTitle => 'Contexte diagnostique';

  @override
  String get userFeedbackDraftRestored =>
      'Le projet est conservé.Il sera clair après soumission.';

  @override
  String get diagHealthyWithOthers =>
      'Les éléments contrôlés sont sains ; certains éléments sont non contrôlés ou non configurés.';

  @override
  String get diagNoCheckedItems =>
      'Aucun élément sain n\'a encore été vérifié; certains éléments ne sont pas vérifiés ou non configurés.';

  @override
  String diagCountHealthy(int count) {
    return 'Opérationnels · $count';
  }

  @override
  String diagCountIssues(int count) {
    return 'Résultats $count';
  }

  @override
  String diagCountUnknown(int count) {
    return 'Résultats de recherche $count';
  }

  @override
  String diagCountUnconfigured(int count) {
    return 'Non configuré $count';
  }

  @override
  String get diagVerifyAllSources => 'Vérifier toutes les sources';

  @override
  String diagVerifyingSourcesProgress(int completed, int total) {
    return 'Vérification $completed/$total ...';
  }

  @override
  String get diagExternalServices => 'Services externes configurés';

  @override
  String get remotePlatformLoginOrRegister =>
      'Se connecter ou créer un compte par e-mail';

  @override
  String get remotePlatformNetworkRetry =>
      'Réseau indisponible. Vérifiez votre connexion et réessayez.';

  @override
  String syncSpaceExpiresIn(String remaining) {
    return 'Le code expire à $remaining. Aucune donnée n\'est partagée jusqu\'à ce qu\'un appareil existant l\'approuve.';
  }

  @override
  String get syncSpaceExpiresFallback =>
      'Ce code d’association expire. Les données sont partagées après approbation depuis un appareil déjà associé.';

  @override
  String get welcomeSyncRecoveryTitle => 'Récupérer l’espace synchronisé';

  @override
  String get welcomeSyncRecoveryAction => 'Récupération de synchronisation';

  @override
  String get spacePasswordSpaceIdRequired =>
      'Saisissez l’identifiant de l’espace.';

  @override
  String get sourceVerifyAction => 'vérifier';

  @override
  String get sourceRepairAction => 'Corriger';

  @override
  String get browseFullPathTitle => 'Le chemin complet';

  @override
  String get browseViewFullPath => 'Voir le parcours complet';

  @override
  String get savedConnectionIndexOnlyHelp =>
      'Sélectionnez une connexion enregistrée pour sélectionner un dossier. Le scan ne crée qu\'un index et ne télécharge pas ou ne modifie pas vos fichiers.';

  @override
  String scanScopeCurrentTarget(String path) {
    return 'Route cible : $path';
  }

  @override
  String get smbUnsupportedPortInline =>
      'Seul le port standard SMB 445 est pris en charge pour le moment. Supprimez le port personnalisé, par exemple 192.168.1.10 ou smb://192.168.1.10/Movies.';

  @override
  String get remoteRelayLastCheck => 'Vérifier le statut de l\'appareil';

  @override
  String remoteRelayLastCheckedAt(String time) {
    return 'Dernière visite : $time';
  }

  @override
  String get remoteRelayNotChecked =>
      'Pas encore vérifié. Actualisez pour vérifier l’état de Relay.';

  @override
  String get remoteRelayUnconfigured =>
      'Le relais n\'est pas configuré pour cet espace.';

  @override
  String get remoteRelayCheckFailed =>
      'Échec de la vérification. Actualisez pour réessayer.';

  @override
  String billingRelayRemaining(String amount) {
    return '$amount Go restants';
  }

  @override
  String get homeSyncOfflineLocalEmpty =>
      'Votre espace reste connecté – vous pouvez ouvrir un fichier vidéo local pour le lire.';

  @override
  String get librarySearchNoResultsHint =>
      'Essayez un mot clé différent ou effacez la recherche pour parcourir votre bibliothèque.';

  @override
  String get libraryBrowseAllMovies => 'Tous les films';

  @override
  String get libraryBrowseAllShows => 'Toutes les séries';

  @override
  String get libraryBrowseUnwatched => 'Non vus';

  @override
  String get libraryBrowseByGenre => 'Par genre';

  @override
  String get libraryBrowseByYear => 'Par année';

  @override
  String get libraryBrowseSearch => 'Recherche';

  @override
  String get libraryBrowseByScore => 'Par note';

  @override
  String get libraryBrowseByAge => 'Par classification d’âge';

  @override
  String get libraryBrowseAllAges => 'Tous publics';

  @override
  String get librarySearchClear => 'Effacer la recherche';

  @override
  String get detailPlayFromBeginning => 'Jouer dès le début';

  @override
  String get extDownloadConfirmTitle => 'Confirmation de la tâche de download';

  @override
  String get extDownloadTargetVideo => 'Vidéo cible';

  @override
  String get extDownloadSummary => 'Résumé de la tâche';

  @override
  String get extDownloadSubmit => 'Démarrer le download';

  @override
  String get extDownloadCreateFailed =>
      'Impossible de créer une tâche de téléchargement. Vérifiez les paramètres et réessayez.';

  @override
  String get extStatusNeedsAuth => 'Autorisation requise';

  @override
  String get extStatusConnectFailed => 'Connexion échouée';

  @override
  String get extStatusUnknown => 'Statut inconnu';

  @override
  String get aiToolsExpandDetails =>
      'Afficher les détails de l\'outil AI avancé';

  @override
  String get aiToolsCollapseDetails => 'Hide advanced AI détails de l\'outil';

  @override
  String detailViewAllSeasonEpisodes(String season, int count) {
    return 'Voir tous les $count dans $season';
  }

  @override
  String get aiTestBeforeSaveHint =>
      'Vous pouvez d\'abord tester la connexion.Le test ne sauvegarde pas automatiquement — appuyez sur Sauvegarder pour appliquer.';

  @override
  String get statusConnectionUnverified => 'Connexion non vérifiée';

  @override
  String get diagSourceNotVerified =>
      'Pas encore vérifié · Appuyez sur Vérifier pour vérifier la connexion';

  @override
  String get diagSourceNotVerifiedRemote =>
      'Pas encore vérifié · Vérifié automatiquement lors du prochain accès';

  @override
  String get diagSourceLastOk =>
      'Accès réussi · Non ré-verifié dans cette session';

  @override
  String get diagSourceLastFailed =>
      'La dernière connexion a échoué · Appuyez sur Vérifier pour réécouter';

  @override
  String diagBatchVerifySummary(int healthy, int issues) {
    return 'Vérification du dernier lot: $healthy sain, $issues avec des problèmes';
  }

  @override
  String get plPrefBack => 'Retour rapide';

  @override
  String get plPrefForward => 'Avance rapide';

  @override
  String get plPrefDoubleTap => 'Double appui à gauche ou à droite';

  @override
  String get plPrefSameAsButtons => 'Comme les boutons';

  @override
  String get plPrefSwipe => 'Balayer la vidéo';

  @override
  String get plPrefSwipeHint =>
      'Horizontalement pour se déplacer, verticalement pour la luminosité et le volume. Si désactivé, utilisez la barre de lecture et les réglages de l’appareil.';

  @override
  String get plPrefBoost => 'Appui long sur la vidéo pour accélérer';

  @override
  String get plPrefBoostTv => 'Appui long sur OK pour accélérer';

  @override
  String get plPrefBoostHint =>
      'S’arrête au relâchement. Le bouton de vitesse reste disponible.';

  @override
  String get plPrefWindowControls => 'Commandes en fenêtre';

  @override
  String get plPrefFullscreenControls => 'Commandes en plein écran';

  @override
  String get plPrefControlsAnywhere => 'Au moindre mouvement de la souris';

  @override
  String get plPrefControlsEdge => 'Près du bord supérieur ou inférieur';

  @override
  String get plPrefCenterButtons => 'Boutons de lecture au centre de la vidéo';

  @override
  String get plPrefCenterButtonsHint =>
      'Si désactivé, lecture, pause et saut se trouvent dans la barre du bas.';

  @override
  String get plPrefEdgeProgress => 'Fine ligne de progression';

  @override
  String get plPrefEdgeProgressHint =>
      'En bas de la vidéo lorsque les commandes sont masquées.';

  @override
  String get plPrefClickPause =>
      'Cliquer sur la vidéo pour mettre en pause ou lire';

  @override
  String get plPrefClickPauseHint =>
      'Si désactivé, un clic affiche ou masque les commandes.';

  @override
  String get plPrefDigitSeek => 'Sauter avec les touches numériques';

  @override
  String get plPrefDigitSeekHint => '0–9 vont à 0 % – 90 % de la vidéo.';

  @override
  String get plPrefResumeRewind => 'Revenir en arrière à la reprise';

  @override
  String get plPrefResumeRewindHint =>
      'Reprend un peu avant l’endroit où vous vous étiez arrêté, à partir de l’historique. Sans effet après une pause.';

  @override
  String get plPrefHideDelay => 'Masquer les commandes après';

  @override
  String get plPrefTvDirect => 'Contrôler directement la lecture';

  @override
  String get plPrefTvDirectHint =>
      'Lorsque les commandes sont masquées, gauche et droite font un saut et OK met en pause ou lit. Si désactivé, ces touches affichent d’abord les commandes.';

  @override
  String get plPrefTvFastJump => 'Saut rapide';

  @override
  String get plPrefTvFastJumpHint =>
      'Chaque pas lorsque gauche ou droite est maintenue, et les touches de retour et d’avance rapide de la télécommande.';

  @override
  String get plPrefResetMessage =>
      'Seules les commandes de lecture de cette page sont réinitialisées. Les sous-titres et les autres réglages ne changent pas.';

  @override
  String get plChapters => 'Chapitres';

  @override
  String plChapterNumber(int number) {
    return 'Chapitre $number';
  }

  @override
  String get plDiscTitles => 'Titres';

  @override
  String plDiscTitleNumber(int number) {
    return 'Titre $number';
  }

  @override
  String get plDiscMenu => 'Menu du disque';

  @override
  String get plEnhancement => 'Amélioration de l’image';

  @override
  String get plEnhancementStandard => 'Standard';

  @override
  String get plEnhancementMovie => 'Suréchantillonnage (film)';

  @override
  String get plEnhancementAnime => 'Suréchantillonnage (animation)';

  @override
  String get plEnhancementHint =>
      'Pour les vidéos SDR. Le suréchantillonnage aide surtout les basses résolutions et consomme plus de batterie. Un mode plus léger est utilisé si des images sont perdues.';

  @override
  String get plHighlights => 'Hautes lumières HDR';

  @override
  String get plHighlightsHint =>
      'Rend les lampes, le soleil et les reflets plus lumineux dans les vidéos SDR. Effet plus faible à forte luminosité ; consomme plus de batterie.';

  @override
  String plEnhancementActive(String mode) {
    return 'Utilisé actuellement : $mode';
  }

  @override
  String get plDeinterlace => 'Désentrelacement';

  @override
  String get plDeinterlaceAuto => 'Automatique';

  @override
  String get plPreviousChapter => 'Chapitre précédent';

  @override
  String get plNextChapter => 'Chapitre suivant';

  @override
  String get plEpisodes => 'Épisodes';

  @override
  String get plPreviousEpisode => 'Épisode précédent';

  @override
  String get plNextEpisode => 'Épisode suivant';

  @override
  String get plListSearch => 'Rechercher';

  @override
  String get plListNoMatch => 'Aucun résultat';

  @override
  String get plShortcutPercent => 'Aller à 0 % – 90 %';

  @override
  String get plKeyHint =>
      'Sélectionnez une commande, puis appuyez sur sa nouvelle touche : une lettre ou un signe, seul ou avec Maj. Échap annule. Les touches des autres commandes ne peuvent pas être prises.';

  @override
  String get plKeyPress => 'Appuyez sur une touche…';

  @override
  String plKeyTaken(String key, String command) {
    return '$key est utilisé par « $command ». La touche n’a pas été modifiée.';
  }

  @override
  String plKeyUnusable(String key) {
    return '$key ne peut pas être utilisé ici. La touche n’a pas été modifiée.';
  }

  @override
  String get plKeyResetMessage =>
      'Toutes les commandes du lecteur retrouvent leurs touches d’origine. Les autres réglages ne changent pas.';

  @override
  String get onlineSubtitles => 'Sous-titres en ligne';

  @override
  String get openSubtitlesTitle => 'Sous-titres en ligne (OpenSubtitles)';

  @override
  String get openSubtitlesSummary =>
      'Rechercher et télécharger des sous-titres sur OpenSubtitles.com';

  @override
  String get openSubtitlesCloudHint =>
      'Prêt à l\'emploi sans clé API. Le quota gratuit partagé de téléchargements peut être limité.';

  @override
  String get openSubtitlesLocalHint =>
      'Utilisez votre propre clé API OpenSubtitles.com pour une connexion directe.';

  @override
  String get openSubtitlesApiKey => 'Clé API';

  @override
  String get openSubtitlesRequestKey => 'Créer une clé API OpenSubtitles';

  @override
  String get openSubtitlesRequestKeyHint =>
      'Connectez-vous sur opensubtitles.com, ouvrez API Consumers et créez une clé.';

  @override
  String get openSubtitlesPasteKey => 'Coller votre clé API';

  @override
  String get openSubtitlesPasteKeyHint =>
      'Collez la clé API ci-dessus et appuyez sur Vérifier et enregistrer.';

  @override
  String get openSubtitlesForgetKey => 'Oublier la clé API enregistrée';

  @override
  String get openSubtitlesSearchHint => 'Rechercher des sous-titres par titre';

  @override
  String get openSubtitlesAllLanguages => 'Toutes';

  @override
  String get openSubtitlesEmpty => 'Aucun sous-titre correspondant trouvé.';

  @override
  String get errOpenSubtitlesKeyRequired =>
      'Saisissez d\'abord une clé API OpenSubtitles.';

  @override
  String get errOpenSubtitlesAuth => 'OpenSubtitles a refusé cette clé API.';

  @override
  String get errOpenSubtitlesNotFound =>
      'Sous-titre introuvable sur OpenSubtitles.';

  @override
  String get errOpenSubtitlesQuotaExceeded =>
      'Limite quotidienne de téléchargements OpenSubtitles atteinte. Réessayez plus tard ou configurez votre propre clé API dans les réglages.';

  @override
  String get errOpenSubtitlesRateLimited =>
      'OpenSubtitles limite actuellement les requêtes. Réessayez bientôt.';

  @override
  String get errOpenSubtitlesUnavailable =>
      'OpenSubtitles est temporairement indisponible.';
}
