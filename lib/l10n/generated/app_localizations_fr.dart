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
  String get pluginSubtitleRecognition => 'Reconnaissance des sous-titres';

  @override
  String get pluginMetadataLookup =>
      'Métadonnées et informations sur les médias';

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
      'Connectez des outils et services externes à l’assistant IA.';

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
  String get pluginLanguageModelSection => 'Modèle de langage';

  @override
  String get pluginVoiceInputSection => 'Saisie vocale';

  @override
  String get pluginCurrentSelection => 'Sélection actuelle';

  @override
  String get pluginModelPlatformSummary =>
      'Fourni par OpenPlayX, sans configuration.';

  @override
  String get pluginVoicePlatformSummary =>
      'Aucune configuration requise. Les enregistrements vocaux sont envoyés dans le cloud pour être transcrits.';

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
  String get pluginMcpManualSummary => 'Saisissez l’adresse du service';

  @override
  String get pluginMcpConnectorTitle => 'Connector du domicile';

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
  String get pluginMcpConfirm => 'Confirmer la connexion';

  @override
  String get pluginMcpEditDetails => 'Modifier les détails de la connexion';

  @override
  String get pluginMcpAllowAi => 'Autoriser l’utilisation par l’IA';

  @override
  String get pluginMcpAllowAiLater =>
      'Après la connexion, vous pourrez gérer l’accès de l’IA dans les détails du service.';

  @override
  String get pluginMcpUpdateToken => 'Mettre à jour le jeton d’accès';

  @override
  String get pluginMcpTokenOptional => 'Jeton d’accès (facultatif)';

  @override
  String get pluginVerifyAndSave => 'Vérifier et enregistrer';

  @override
  String get pluginUsePlatform => 'Utiliser le service de la plateforme';

  @override
  String get pluginPlatformService => 'Service de la plateforme';

  @override
  String get pluginServiceMode => 'Mode de service';

  @override
  String get pluginPlatformPreset => 'Préréglage de la plateforme';

  @override
  String get pluginPublicService => 'Service public';

  @override
  String get pluginVoiceUploadNotice =>
      'L’enregistrement audio est envoyé au service que vous avez configuré. La clé API est conservée uniquement sur cet appareil.';

  @override
  String get pluginNfoContents =>
      'Lit les titres, les résumés et d’autres informations dans les fichiers NFO placés à côté des médias.';

  @override
  String get pluginTmdbCustomKey => 'Clé API personnalisée';

  @override
  String get pluginSetAsDefault => 'Définir par défaut';

  @override
  String get pluginWhisperAvailable => 'Disponible au téléchargement';

  @override
  String get pluginWhisperTiny =>
      'Le plus rapide, le moins gourmand en ressources';

  @override
  String get pluginWhisperBase =>
      'Équilibre entre vitesse et qualité de reconnaissance';

  @override
  String get pluginWhisperSmall =>
      'Meilleure qualité de reconnaissance, plus gourmand en ressources';

  @override
  String get pluginWhisperRecommended => 'Point de départ recommandé';

  @override
  String get aiTools => 'Outils d’IA';

  @override
  String get aiToolsTvLookup =>
      'Rechercher des séries et leurs dates de diffusion';

  @override
  String get aiToolsAnimeLookup => 'Rechercher des animes';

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
      'Recherchez sur le Web ou lisez le contenu d’une page précise.';

  @override
  String get aiToolsOpen => 'Ouvrir l’outil';

  @override
  String get aiToolsSettings => 'Ouvrir les réglages';

  @override
  String get aiToolsUse => 'Utiliser dans l’assistant';

  @override
  String aiToolsDraft(String tool) {
    return 'Utilise « $tool » pour m’aider à : ';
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
  String get themeAppleTv => 'Apple TV';

  @override
  String get themeBlueRadiance => 'Éclat bleu';

  @override
  String get themePurpleHaze => 'Brume violette';

  @override
  String get themeWmc => 'WMC';

  @override
  String get appearance => 'Apparence';

  @override
  String get themeMode => 'Thème';

  @override
  String get themeDescription =>
      'S’applique immédiatement et sera rétabli au prochain lancement';

  @override
  String get language => 'Langue';

  @override
  String get preferenceSaveFailed => 'Impossible d’enregistrer les préférences';

  @override
  String get preferenceSaveRetry =>
      'Votre modification n’a pas été enregistrée. Vérifiez la connexion ou résolvez le conflit dans Synchronisation du compte, puis réessayez.';

  @override
  String get manage => 'Gérer';

  @override
  String get about => 'À propos d’OpenPlayX';

  @override
  String get aboutDescription =>
      'Votre bibliothèque multimédia.\nReprenez sur un autre appareil.';

  @override
  String get aboutWebsite => 'Site officiel';

  @override
  String get aboutWebsiteOpenFailed => 'Impossible d’ouvrir le site OpenPlayX.';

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
      'Reprenez là où vous vous étiez arrêté ou explorez votre bibliothèque.';

  @override
  String get welcomeStartDescription => 'Choisissez comment commencer.';

  @override
  String get welcomeAccount => 'Se connecter ou créer un compte';

  @override
  String get welcomeEmail => 'Continuer avec une adresse e-mail';

  @override
  String get welcomeJoinHint =>
      'Demandez à un administrateur de l’espace de scanner votre code QR et d’approuver cet appareil. Aucun compte requis.';

  @override
  String get welcomeShowQr => 'Afficher le code QR';

  @override
  String get welcomeSkip => 'Ignorer pour l’instant';

  @override
  String get welcomeBack => 'Retour à l’écran de bienvenue';

  @override
  String get welcomeSyncRecoveryHint =>
      'Cet appareil est toujours connecté à l’espace. Vous pouvez relancer la synchronisation ou vous déconnecter pour choisir une autre façon de commencer.';

  @override
  String get welcomeWaitingApproval =>
      'En attente de l’approbation d’un administrateur';

  @override
  String get welcomePairExpired =>
      'Ce code QR a expiré. Générez-en un nouveau pour réessayer.';

  @override
  String get welcomePairDeclined =>
      'Cette demande d’association est terminée. Générez un nouveau code pour réessayer.';

  @override
  String get welcomeLibrarySyncing =>
      'Synchronisation de votre bibliothèque partagée…';

  @override
  String get welcomeSharedEmptyAdmin =>
      'Aucun média dans cet espace pour le moment. Ajoutez une source multimédia.';

  @override
  String get welcomeSharedEmptyMember =>
      'Il n’y a pas encore de médias dans cet espace. Demandez à un administrateur de l’espace d’en ajouter.';

  @override
  String get continueWatching => 'Reprendre la lecture';

  @override
  String get continueEmpty =>
      'Les vidéos que vous n’avez pas terminées s’afficheront ici.';

  @override
  String get recentEmpty =>
      'Aucun historique de lecture pour le moment. Choisissez une vidéo dans votre bibliothèque ou vos sources.';

  @override
  String get rewatch => 'Terminé · Relire';

  @override
  String get libraryOpenFailed =>
      'Impossible d’ouvrir la bibliothèque. Réessayez.';

  @override
  String get platformUnsupported =>
      'La lecture n’est pas disponible sur cette plateforme.';

  @override
  String get historyUnavailable =>
      'Le fichier correspondant à cet élément de l’historique n’est plus disponible.';

  @override
  String get fileUnavailable => 'Fichier indisponible';

  @override
  String get historyOpenFailed =>
      'Impossible de lire cet élément. Vérifiez le fichier et sa source.';

  @override
  String get libraryLoadFailed =>
      'Impossible d’ouvrir la bibliothèque. Revenez en arrière et réessayez.';

  @override
  String get createLibrary => 'Créer une bibliothèque';

  @override
  String get contentType => 'Type de contenu';

  @override
  String get mixed => 'Mixte';

  @override
  String get movie => 'Films';

  @override
  String get series => 'Séries';

  @override
  String get homeVideos => 'Vidéos personnelles';

  @override
  String get audio => 'Audio';

  @override
  String get chooseScopeSource => 'Choisir une source à analyser';

  @override
  String get addEnabledSource => 'Ajoutez et activez d’abord une source.';

  @override
  String get bindFailed =>
      'Impossible d’ajouter la source. Vérifiez la connexion et réessayez.';

  @override
  String get scanFailedRetained =>
      'L’analyse a échoué. Les médias déjà indexés restent dans la bibliothèque. Réessayez.';

  @override
  String get localUnavailable => 'Fichier local indisponible';

  @override
  String get watchedSuffix => ' · Terminé';

  @override
  String get missingOnScan => 'Fichier introuvable lors de la dernière analyse';

  @override
  String get verifyOnPlay =>
      'La disponibilité du fichier est vérifiée au moment de la lecture';

  @override
  String get chooseVersion =>
      'Choisissez une version. La position de lecture est propre à chacune.';

  @override
  String get season => 'Saison';

  @override
  String get episode => 'Épisode';

  @override
  String get media => 'Médias';

  @override
  String get previousPage => 'Précédent';

  @override
  String get nextPage => 'Suivant';

  @override
  String get versionOpenFailed =>
      'Impossible d’ouvrir cette version. Vérifiez sa source ou choisissez-en une autre.';

  @override
  String get addToLibrary => 'Ajouter à une autre bibliothèque';

  @override
  String get chooseLibrary => 'Choisir une bibliothèque';

  @override
  String get correctTitle => 'Modifier le titre';

  @override
  String get continueIncludingHistory =>
      'Reprendre la lecture (y compris les éléments hors de votre bibliothèque)';

  @override
  String get allLibraries => 'Toutes les bibliothèques';

  @override
  String get renameLibrary => 'Renommer la bibliothèque';

  @override
  String get addSourceScope => 'Ajouter un dossier à analyser';

  @override
  String get deleteLibrary => 'Supprimer la bibliothèque';

  @override
  String get deleteLibraryConfirm => 'Supprimer cette bibliothèque ?';

  @override
  String get deleteLibraryDescription =>
      'La bibliothèque sera supprimée. Vos médias, vos fichiers d’origine et vos favoris sont conservés.';

  @override
  String get searchLibrary => 'Rechercher dans la bibliothèque';

  @override
  String get allSources => 'Toutes les sources';

  @override
  String get allTypes => 'Tous les types';

  @override
  String get video => 'Vidéo';

  @override
  String get allWatchStates => 'Tous les états de visionnage';

  @override
  String get watched => 'Terminé';

  @override
  String get unwatched => 'Non terminé';

  @override
  String get restoreIgnored =>
      'Restaurer les éléments ignorés lors de la prochaine analyse';

  @override
  String get sourceNeedsSetup => 'Source à configurer';

  @override
  String get rescan => 'Analyser à nouveau';

  @override
  String get removeBinding => 'Retirer la source de fichiers';

  @override
  String get removeBindingConfirm => 'Retirer cette source de fichiers ?';

  @override
  String get createFirstLibrary => 'Créez votre première bibliothèque';

  @override
  String get noMatchingMedia => 'Aucun média correspondant';

  @override
  String get libraryEmpty =>
      'Aucun média pour le moment. Choisissez un dossier à analyser ou relancez l’analyse.';

  @override
  String get browseFailed =>
      'Impossible de parcourir la source. Vérifiez qu’elle est disponible et réessayez.';

  @override
  String get scopeDescription =>
      'Choisissez un dossier ou une bibliothèque de serveur auquel vous avez accès. L’analyse ajoute les médias à votre bibliothèque sans les télécharger.';

  @override
  String get parent => 'Dossier parent';

  @override
  String get loadMore => 'Afficher plus';

  @override
  String get rootFolder => 'Dossier racine';

  @override
  String get confirmScanScope => 'Analyser ce dossier';

  @override
  String get chooseScanScope => 'Choisir un dossier à analyser';

  @override
  String get defaultDescription =>
      'Les sources par défaut s’appliquent lorsqu’aucune source n’est sélectionnée. Les ressources existantes conservent leur source et leur compte d’origine.';

  @override
  String get defaultBrowse => 'Source de navigation par défaut';

  @override
  String get defaultResolve => 'Source de résolution par défaut';

  @override
  String get localFolder => 'Dossier local';

  @override
  String get pickFolderFailed => 'Impossible de choisir un dossier. Réessayez.';

  @override
  String get pickFolderUnavailable =>
      'Cet appareil n’a pas de sélecteur de dossiers système : impossible d’ajouter un dossier local. Utilisez un autre type de source.';

  @override
  String get openBrowserFailed =>
      'Impossible d’ouvrir le navigateur. Utilisez le lien de connexion pour réessayer.';

  @override
  String get noPlexServers => 'Aucun serveur accessible avec ce compte Plex.';

  @override
  String get plexSignInFailed => 'Échec de la connexion à Plex. Réessayez.';

  @override
  String get enterToken => 'Saisissez un jeton d’accès pour vous connecter.';

  @override
  String get signInPlexFirst =>
      'Connectez-vous à Plex et choisissez d’abord un serveur.';

  @override
  String get connectionFormFailed =>
      'La connexion a échoué. Vérifiez l’adresse et les identifiants.';

  @override
  String get hidePassword => 'Masquer le mot de passe';

  @override
  String get showPassword => 'Afficher le mot de passe';

  @override
  String get copyPassword => 'Copier le mot de passe';

  @override
  String get passwordCopied => 'Mot de passe copié';

  @override
  String get address => 'Adresse';

  @override
  String get addressHint => '192.168.1.10 ou https://media.example.com';

  @override
  String get username => 'Nom d’utilisateur';

  @override
  String get guestHelp =>
      'Laissez le nom d’utilisateur et le mot de passe vides pour un accès invité.';

  @override
  String get password => 'Mot de passe';

  @override
  String get keepCredentials =>
      'Laissez vide pour conserver la connexion actuelle.';

  @override
  String get advanced => 'Avancé';

  @override
  String get port => 'Port';

  @override
  String get optionalPath => 'Chemin (facultatif)';

  @override
  String get smbPathHint => 'Partage/dossier-vidéos';

  @override
  String get serverPathHint => 'Par exemple jellyfin ; sinon, laissez vide.';

  @override
  String get scanExtensions => 'Extensions de fichiers à analyser';

  @override
  String get scanExtensionsHelp =>
      'Choisissez les extensions de fichiers à analyser. Les fichiers masqués sont ignorés.';

  @override
  String get scanExtensionsAllFiles =>
      'Si aucune n’est sélectionnée, les fichiers sont analysés quelle que soit leur extension.';

  @override
  String get scanExtensionsVideo => 'Vidéo';

  @override
  String get scanExtensionsAudio => 'Audio';

  @override
  String get scanExtensionsCustom => 'Personnalisé';

  @override
  String scanExtensionsSelected(int count, int total) {
    return '$count sur $total sélectionnées';
  }

  @override
  String get scanExtensionsSelectAll => 'Tout sélectionner';

  @override
  String get scanExtensionsSelectNone => 'Effacer';

  @override
  String get scanExtensionsAddHint => 'par ex. iso';

  @override
  String get scanExtensionsInvalid =>
      'Utilisez uniquement des lettres, des chiffres, - et +, en commençant par une lettre ou un chiffre, avec 16 caractères maximum par extension.';

  @override
  String scanExtensionsRemove(String extension) {
    return 'Retirer $extension';
  }

  @override
  String get scanExtensionsRestoreDefaults => 'Rétablir les valeurs par défaut';

  @override
  String get optionalDomain => 'Groupe de travail (facultatif)';

  @override
  String get waitingPlex => 'En attente de l’autorisation de Plex…';

  @override
  String get signInPlex => 'Se connecter à Plex';

  @override
  String get signInPlexAgain => 'Se reconnecter à Plex';

  @override
  String get plexBrowserHelp =>
      'Connectez-vous à Plex dans votre navigateur, puis choisissez un serveur.';

  @override
  String get reopenSignIn => 'Rouvrir la page de connexion';

  @override
  String get server => 'Serveur';

  @override
  String get manualServer => 'Se connecter manuellement';

  @override
  String get serverAddress => 'Adresse du serveur';

  @override
  String get portInAddress =>
      'Si vous utilisez un port personnalisé, indiquez-le dans l’adresse.';

  @override
  String get accessToken => 'Jeton d’accès';

  @override
  String get addSource => 'Ajouter une source multimédia';

  @override
  String get editSource => 'Modifier la source multimédia';

  @override
  String get type => 'Type';

  @override
  String get optionalName => 'Nom (facultatif)';

  @override
  String get chooseFolder => 'Choisir un dossier';

  @override
  String get folderAccessHelp =>
      'Choisissez un dossier auquel cette application est autorisée à accéder.';

  @override
  String get loadSourcesFailed =>
      'Impossible de charger les sources. Réessayez.';

  @override
  String get filePlayFailed => 'Impossible de lire ce fichier.';

  @override
  String get backToParent => 'Revenir au dossier parent';

  @override
  String get disableSourceConfirm => 'Désactiver la source multimédia ?';

  @override
  String get disable => 'Désactiver';

  @override
  String get toggleSourceFailed =>
      'Impossible de modifier l’état de la source. Réessayez.';

  @override
  String get connectionFailed => 'Échec de la connexion.';

  @override
  String get deleteSourceFailed =>
      'Impossible de supprimer la source. Réessayez.';

  @override
  String get folderEmpty => 'Aucun média consultable dans ce dossier.';

  @override
  String get addSourceShort => 'Ajouter une source';

  @override
  String get playerClosed => 'Le lecteur est fermé';

  @override
  String get historySaveFailed =>
      'Impossible d’enregistrer l’historique. La lecture peut continuer.';

  @override
  String get adjustFailed => 'Le réglage a échoué. Réessayez.';

  @override
  String get audioTrack => 'Piste audio';

  @override
  String get noAudioTracks => 'Aucune piste audio disponible';

  @override
  String get plDefaultAudioTrackOnly =>
      'Ce téléviseur lit la piste audio par défaut de la vidéo';

  @override
  String get subtitleTrack => 'Sous-titres';

  @override
  String get noSubtitleTracks => 'Aucun sous-titre disponible';

  @override
  String get subtitleOff => 'Sous-titres désactivés';

  @override
  String numberedSubtitleTrack(int id) {
    return 'Sous-titre $id';
  }

  @override
  String get playbackCommandFailed =>
      'Lecture impossible. Essayez de rouvrir le fichier.';

  @override
  String get openFileFailed =>
      'Impossible d’ouvrir le fichier. Choisissez-en un autre.';

  @override
  String get stopPlaybackFailed =>
      'Impossible d’arrêter la lecture. Essayez de revenir en arrière à nouveau.';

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
  String get lockControls => 'Verrouiller les commandes';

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
  String get unlockControls => 'Déverrouiller les commandes';

  @override
  String get saving => 'Enregistrement…';

  @override
  String get loading => 'Chargement…';

  @override
  String watchProgress(int position, int duration) {
    return 'Vu : $position / $duration min';
  }

  @override
  String metadataProgressLabel(int done, int total) {
    return 'Recherche d’informations sur les médias $done/$total';
  }

  @override
  String watchedMinutes(int minutes) {
    return ' · $minutes min vues';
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
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '$count élément',
    );
    return 'Cette source est liée à $_temp0. La retirer supprime les entrées de fichiers, la progression de lecture et les informations des éléments présents uniquement ici. Les fichiers d’origine sont conservés.';
  }

  @override
  String disableSourceDescription(int playing, int running) {
    return '$playing en cours de lecture, $running requêtes en cours. Les lectures commencées peuvent se terminer. Cette source n’acceptera plus de nouvelles requêtes. Les réglages, les favoris et les fichiers générés sont conservés.';
  }

  @override
  String deleteSourceDescription(int fileSources, int playing, int running) {
    return 'Les réglages de connexion, les identifiants et les $fileSources sources de fichiers seront supprimés avec leurs entrées, leur progression et leurs informations multimédias. Les fichiers d’origine sont conservés. Les lectures en cours ($playing) et les requêtes en cours ($running) peuvent se terminer.';
  }

  @override
  String deleteNamedSource(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String numberedAudioTrack(int id) {
    return 'Piste audio $id';
  }

  @override
  String remainingTime(String time) {
    return '$time restantes';
  }

  @override
  String readSpeed(String speed) {
    return '$speed Mo/s';
  }

  @override
  String get plRemoteBadge => 'Distant';

  @override
  String get plRemoteBadgeTip =>
      'Lecture via l’accès à distance. Consomme du trafic serveur.';

  @override
  String get notVerified => 'Pas encore vérifié';

  @override
  String get disabled => 'Désactivé';

  @override
  String get pendingApply => 'En attente';

  @override
  String get applied => 'Appliqué';

  @override
  String get applyFailed => 'Impossible d’appliquer';

  @override
  String get credentialsMissing => 'Connexion requise';

  @override
  String get credentialsReady => 'Identifiants enregistrés';

  @override
  String get localSource => 'Dossier local';

  @override
  String get credentialsUnknown => 'État des identifiants inconnu';

  @override
  String get screenOrientation => 'Orientation de l’écran';

  @override
  String get orientationSystem => 'Suivre le système';

  @override
  String get orientationPortrait => 'Portrait';

  @override
  String get orientationLandscape => 'Paysage';

  @override
  String get videoRotation => 'Rotation de la vidéo';

  @override
  String get rotationOriginal => 'Origine (0°)';

  @override
  String get sourceReady => 'Prêt';

  @override
  String get sourceConnectionFailed => 'Échec de la connexion';

  @override
  String get sourceInitialized => 'Prêt pour le test de connexion';

  @override
  String get sourceSaved => 'Enregistré · Pas encore vérifié';

  @override
  String get credentialsNotRequired => 'Aucun identifiant requis';

  @override
  String get credentialsUnverified => 'Identifiants enregistrés · Non vérifiés';

  @override
  String get credentialsExpiring => 'Le jeton expire dans moins de 7 jours';

  @override
  String get credentialsExpired => 'Jeton expiré';

  @override
  String get credentialsRejected =>
      'Échec de l’authentification · Mettez à jour les identifiants';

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
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fichiers multimédias trouvés',
      one: '$n fichier multimédia trouvé',
    );
    return '$_temp0';
  }

  @override
  String get detailOverview => 'Synopsis';

  @override
  String get detailCast => 'Distribution';

  @override
  String get detailDirectors => 'Réalisation';

  @override
  String seasonLabel(int n) {
    return 'Saison $n';
  }

  @override
  String episodeLabel(int n) {
    return 'Épisode $n';
  }

  @override
  String get detailNoEpisodes =>
      'Aucun épisode disponible à la lecture pour le moment.';

  @override
  String get detailExtras => 'Bonus';

  @override
  String get metadata => 'Métadonnées';

  @override
  String get metadataIdentify =>
      'Identifier ou rechercher une autre correspondance';

  @override
  String get metadataImport =>
      'Importer les fichiers NFO et les images de ce dossier';

  @override
  String get metadataRefresh => 'Actualiser les informations associées';

  @override
  String get metadataSource => 'Sources des champs';

  @override
  String get metadataFilename => 'Nom du fichier';

  @override
  String get metadataQuery => 'Titre ou nom';

  @override
  String get metadataYear => 'Année (facultatif)';

  @override
  String get metadataProviderId => 'ID TMDB (facultatif)';

  @override
  String get metadataLanguage => 'Langue des métadonnées';

  @override
  String get metadataToken => 'Jeton d’accès en lecture TMDB';

  @override
  String get metadataConfigure => 'Configurer TMDB';

  @override
  String get metadataPrivacy =>
      'Identifie les médias automatiquement. Seuls les titres, les années, les identifiants et la langue sont envoyés à TMDB.';

  @override
  String get metadataSaved => 'Configuration TMDB enregistrée';

  @override
  String get metadataCandidates => 'Choisir une œuvre';

  @override
  String get metadataChooseChildren => 'Choisir une saison et un épisode';

  @override
  String get metadataConfirm => 'Confirmer cette correspondance';

  @override
  String get metadataKeepLocks =>
      'Les informations et affiches verrouillées, la progression de lecture et les versions des médias sont conservées.';

  @override
  String get metadataOverview => 'Synopsis';

  @override
  String get metadataOriginalTitle => 'Titre original';

  @override
  String get metadataGenres => 'Genres';

  @override
  String get metadataEdit => 'Modifier et verrouiller les informations';

  @override
  String get metadataRestore => 'Rétablir la valeur automatique';

  @override
  String get metadataArtwork => 'Choisir une affiche';

  @override
  String get metadataArtworkLocked => 'Affiche verrouillée';

  @override
  String get metadataReset => 'Réinitialiser la correspondance';

  @override
  String get metadataResetDescription =>
      'Les informations importées et la correspondance seront supprimées. Vos modifications, les affiches verrouillées et les données de lecture sont conservées.';

  @override
  String get metadataClearCache => 'Vider le cache d’images';

  @override
  String get metadataBatch => 'Importer les métadonnées de la bibliothèque';

  @override
  String get metadataBatchDone =>
      'Importation des métadonnées de la bibliothèque terminée. Consultez l’état de chaque élément.';

  @override
  String get metadataUnmatched => 'Aucune métadonnée correspondante';

  @override
  String get metadataAwaiting => 'Choisir une correspondance';

  @override
  String get metadataCompleted => 'Métadonnées enregistrées';

  @override
  String get metadataCancelled =>
      'Annulé ou interrompu ; les informations enregistrées sont conservées';

  @override
  String get metadataBusy => 'Recherche des métadonnées…';

  @override
  String get metadataNotStarted => 'Non identifié';

  @override
  String get metadataFailed =>
      'Impossible de lire les métadonnées. Les médias existants restent disponibles.';

  @override
  String get metadataConflict =>
      'Les informations correspondent à des œuvres différentes. Choisissez la bonne correspondance.';

  @override
  String get metadataStale =>
      'Les informations ont changé pendant la recherche. Relancez-la.';

  @override
  String get metadataAuth =>
      'Configurez un jeton d’accès en lecture TMDB valide.';

  @override
  String get metadataOffline =>
      'La requête réseau a échoué. Réessayez une fois connecté.';

  @override
  String get metadataPermission =>
      'La source n’autorise pas la lecture de ce fichier associé.';

  @override
  String get metadataRateLimited =>
      'Trop de requêtes TMDB. Réessayez plus tard.';

  @override
  String get metadataMissingSource => 'Fichier source manquant';

  @override
  String get metadataForgetToken => 'Supprimer le jeton TMDB';

  @override
  String get metadataTokenSaved => 'Jeton TMDB enregistré sur cet appareil.';

  @override
  String get metadataTokenMissing => 'Aucun jeton TMDB configuré.';

  @override
  String get metadataTokenStatusSaved => 'Enregistré';

  @override
  String get metadataTokenStatusMissing => 'Non configuré';

  @override
  String get metadataSearch => 'Rechercher sur TMDB';

  @override
  String get aiAssistant => 'Assistant';

  @override
  String get aiPrivacyNotice =>
      'Vos messages, le contexte sélectionné et les résultats des outils sont envoyés au fournisseur de modèle que vous avez configuré.';

  @override
  String get aiWelcome =>
      'Demandez-moi de trouver des médias, de reprendre une lecture ou de contrôler la lecture. Configurez un modèle pour commencer.';

  @override
  String get aiYou => 'Vous';

  @override
  String get aiToolResult => 'Résultat de l’outil';

  @override
  String get aiConfirmAction => 'Confirmer cette modification';

  @override
  String get aiApprove => 'Approuver';

  @override
  String get aiInputHint => 'Que souhaitez-vous regarder ?';

  @override
  String get aiStop => 'Arrêter la génération';

  @override
  String get aiSend => 'Envoyer';

  @override
  String get aiToolFailed => 'L’outil n’a pas abouti';

  @override
  String get aiConfigureFirst =>
      'Dans Réglages du modèle, saisissez l’URL de l’API, le nom du modèle et la clé API.';

  @override
  String get aiSendFailed =>
      'Envoi impossible. Vérifiez la longueur du message et réessayez.';

  @override
  String get aiCancelled =>
      'Génération arrêtée. Les actions terminées sont conservées.';

  @override
  String get aiTimeout =>
      'La requête a expiré. Les actions terminées sont conservées.';

  @override
  String get aiBudgetReached =>
      'Limite atteinte pour cet échange. Les résultats obtenus sont conservés.';

  @override
  String get aiProviderFailed =>
      'La requête au modèle a échoué. Vérifiez la clé API, l’URL et le modèle.';

  @override
  String get aiInterrupted =>
      'L’application s’est fermée avant la fin. Les actions ne seront pas réexécutées.';

  @override
  String aiTokenUsage(int count) {
    return 'Jetons déclarés par le fournisseur : $count';
  }

  @override
  String get aiModelSettings => 'Réglages du modèle';

  @override
  String get aiProviderDescription =>
      'API compatible OpenAI. Les clés sont conservées uniquement sur cet appareil.';

  @override
  String get aiEndpoint => 'URL de l’API';

  @override
  String get aiModel => 'Nom du modèle';

  @override
  String get aiApiKey => 'Clé API';

  @override
  String get aiKeyRequired => 'Saisissez une clé API';

  @override
  String get aiKeySaved => 'Laissez vide pour conserver la clé enregistrée';

  @override
  String get aiSaveFailed =>
      'Enregistrement impossible. Vérifiez la configuration et l’accès au stockage des identifiants du système.';

  @override
  String aiExecuting(String name) {
    return 'Exécution de $name…';
  }

  @override
  String get aiAuthenticationFailed =>
      'Échec de l’authentification. Vérifiez que la clé API et l’URL proviennent du même fournisseur.';

  @override
  String get aiRateLimited =>
      'Limite de requêtes du fournisseur atteinte. Réessayez plus tard.';

  @override
  String get aiRequestRateLimited =>
      'Les requêtes sont trop fréquentes. Patientez une minute et réessayez.';

  @override
  String get aiDailyQuotaExceeded =>
      'Le quota gratuit du jour est épuisé. Réessayez demain ou utilisez votre propre service de modèle dans Réglages.';

  @override
  String get aiProviderBusy =>
      'Le service de modèle est surchargé. Réessayez plus tard.';

  @override
  String get aiProtocolMismatch =>
      'Cette URL d’API ou ce modèle ne prend pas en charge la requête. Consultez les résultats du test de connexion.';

  @override
  String get aiTextToolCall =>
      'Après une nouvelle tentative, le modèle renvoie toujours les appels d’outils sous forme de texte. Vérifiez que le modèle et l’API prennent en charge les appels d’outils.';

  @override
  String get metadataAutomaticQueued => 'En attente d’identification';

  @override
  String get metadataAutomaticWaitingConfig =>
      'Ajoutez un jeton TMDB valide pour trouver automatiquement les informations sur les médias. L’importation de NFO locaux et la lecture restent disponibles.';

  @override
  String get metadataAutomaticRetry => 'Relancer les recherches inachevées';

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
  String get fileSources => 'Sources de fichiers';

  @override
  String get nameFileSource => 'Nommer cette source de fichiers';

  @override
  String get fileSourceEnable => 'Activer';

  @override
  String get fileSourceDisable => 'Désactiver';

  @override
  String get fileSourceDisabled => 'Désactivé';

  @override
  String get noFileSources =>
      'Aucune source de fichiers. Ajoutez un dossier pour créer votre bibliothèque.';

  @override
  String get removeFileSourceConfirm => 'Retirer cette source de fichiers ?';

  @override
  String get libraryEmptyNoMedia =>
      'Aucun média trouvé. Relancez l’analyse ou vérifiez les noms de vos fichiers.';

  @override
  String get chooseFolderDescription =>
      'Choisissez un dossier comme source de fichiers. L’analyse ajoute les médias à votre bibliothèque sans les télécharger.';

  @override
  String get confirmFolder => 'Utiliser ce dossier';

  @override
  String get libraryNoFileSources =>
      'Aucune source de fichiers. Ajoutez un dossier à une connexion dans Sources.';

  @override
  String get sourceTabConnections => 'Connexions';

  @override
  String get sourceTabFileSources => 'Sources de fichiers';

  @override
  String get aiNewChat => 'Nouvelle conversation';

  @override
  String get aiChatHistory => 'Conversations';

  @override
  String get aiShowMedia => 'Afficher le contenu de l’accueil';

  @override
  String get aiExpandChat => 'Agrandir dans l’accueil';

  @override
  String get aiLatest => 'Revenir au plus récent';

  @override
  String get aiDraftNext =>
      'Réponse en cours. Vous pouvez préparer votre prochain message.';

  @override
  String get aiSuggestMedia => 'Aide-moi à trouver un film';

  @override
  String get aiSuggestResume => 'Où est-ce que je m’étais arrêté ?';

  @override
  String get aiToolPreparing => 'Préparation';

  @override
  String get aiToolRunning => 'En cours';

  @override
  String get aiToolWaiting => 'En attente de confirmation';

  @override
  String get aiToolSucceeded => 'Terminé';

  @override
  String get aiToolCancelled => 'Non exécuté ou annulé';

  @override
  String get aiActionExpired =>
      'Cette action n’est plus disponible. Refaites votre sélection.';

  @override
  String get aiRemoteImageBlocked => 'Image distante non chargée';

  @override
  String get aiOpenLink => 'Ouvrir le lien externe ?';

  @override
  String get aiLinkBlocked => 'Impossible d’ouvrir ce lien';

  @override
  String get aiTaskSubmitted => 'Tâche envoyée';

  @override
  String get aiPartialFailure => 'Certaines sources sont indisponibles';

  @override
  String get aiMoreResults =>
      'D’autres résultats sont disponibles. Demandez à voir une autre page.';

  @override
  String get aiNoResults => 'Aucun résultat correspondant';

  @override
  String get aiUntitledChat => 'Nouvelle conversation';

  @override
  String get aiHistoryEmpty => 'Aucune conversation pour le moment';

  @override
  String get aiReplying => 'Réponse en cours…';

  @override
  String get aiToolSummary =>
      'Les actions et les résultats proviennent des services locaux';

  @override
  String get aiEarlier => 'Charger les messages précédents';

  @override
  String get anonymousHelp =>
      'Laissez le nom d’utilisateur et le mot de passe vides pour un accès anonyme.';

  @override
  String get s3AccessKey => 'ID de clé d’accès (Access Key ID)';

  @override
  String get s3SecretKey => 'Clé d’accès secrète (Secret Access Key)';

  @override
  String get s3AnonymousHelp =>
      'Les buckets publics ne nécessitent pas de clés.';

  @override
  String get s3Region => 'Région (facultatif, us-east-1 par défaut)';

  @override
  String get s3PathHint => 'bucket/préfixe-facultatif, par ex. media/movies';

  @override
  String get remotePathHint =>
      'par ex. media/movies ; laissez vide pour la racine';

  @override
  String get dlnaSearch => 'Rechercher sur le réseau local';

  @override
  String get dlnaSearching => 'Recherche…';

  @override
  String get dlnaNoDevices =>
      'Aucun serveur multimédia trouvé. Vous pouvez saisir manuellement l’URL de description de l’appareil.';

  @override
  String get lanDiscoveryNoServices =>
      'Aucun service trouvé sur votre réseau local. Vous pouvez saisir l’adresse du serveur manuellement.';

  @override
  String get dlnaDevice => 'Appareil';

  @override
  String get dlnaAddress => 'URL de description de l’appareil';

  @override
  String get dlnaAddressHelp =>
      'Renseignée lorsque vous choisissez un appareil détecté ; vous pouvez aussi la saisir manuellement.';

  @override
  String get aiOpenExternal => 'Ouvrir le lien';

  @override
  String get serverBrowseAll => 'Tout';

  @override
  String get serverUnavailable => 'Impossible de joindre ce serveur';

  @override
  String get serverEmpty => 'Rien ici pour le moment';

  @override
  String get serverLoadMore => 'Afficher plus';

  @override
  String get localLibrary => 'Bibliothèque locale';

  @override
  String get remoteHomeAccess => 'Accès à distance au domicile';

  @override
  String get remoteProxy => 'Service (proxy frpc)';

  @override
  String get remoteNoProxies =>
      'Aucun service distant disponible. Rejoignez un espace dans Réglages → Partage et synchronisation, puis actualisez les services distants.';

  @override
  String remoteProxyMissing(String name) {
    return '$name (absent des réglages de l’application)';
  }

  @override
  String get remoteLanAddress => 'Adresse HTTPS LAN associée';

  @override
  String get remoteLanFingerprint => 'SHA-256 du certificat du service LAN';

  @override
  String get remoteLanIdentityHelp =>
      'Vérifiez l’empreinte hexadécimale de 64 caractères par un canal fiable. Le certificat doit aussi être approuvé par le système.';

  @override
  String get remoteAutomatic => 'Automatique : LAN vérifié, sinon à distance';

  @override
  String get remoteLocalOnly => 'LAN uniquement';

  @override
  String get remoteRemoteOnly => 'À distance uniquement';

  @override
  String get developerMode => 'Mode développeur';

  @override
  String get developerModeDescription => 'Afficher les outils de débogage.';

  @override
  String get debugToolsSwitch => 'Outils de débogage';

  @override
  String get developerEntryUnlocked =>
      'Les options pour les développeurs sont désormais visibles dans Réglages.';

  @override
  String get developerEntryAlreadyUnlocked =>
      'Les options pour les développeurs sont déjà affichées.';

  @override
  String developerUnlockRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Touchez encore $count fois pour afficher les options pour les développeurs',
      one:
          'Touchez encore $count fois pour afficher les options pour les développeurs',
    );
    return '$_temp0';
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
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '$count élément',
    );
    return '$_temp0';
  }

  @override
  String get scrapeStorage => 'Stockage utilisé';

  @override
  String scrapeStorageDetail(String database, String artwork) {
    return 'Base de données $database · Cache d’images $artwork';
  }

  @override
  String get scrapeLoading => 'Calcul en cours…';

  @override
  String get scrapeClear => 'Effacer les métadonnées importées';

  @override
  String get scrapeClearHint =>
      'Supprime les informations TMDB et NFO ainsi que les affiches en cache.';

  @override
  String get scrapeClearTitle => 'Effacer les métadonnées importées ?';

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
  String get metadataProgressDone => 'Recherche d’informations terminée';

  @override
  String get edit => 'Modifier';

  @override
  String get refresh => 'Actualiser';

  @override
  String get addFileSourceShort => 'Ajouter un dossier';

  @override
  String shelfViewAll(int count) {
    return 'Tout · $count';
  }

  @override
  String get recentlyAdded => 'Ajouts récents';

  @override
  String get homeFeatured => 'À la une';

  @override
  String get homeHeroDetails => 'Détails';

  @override
  String get detailResume => 'Reprendre';

  @override
  String detailResumeEpisode(int season, int episode) {
    return 'Reprendre S$season · É$episode';
  }

  @override
  String get detailMovieParts => 'Parties du film';

  @override
  String moviePartNumber(int number) {
    return 'Partie $number';
  }

  @override
  String detailPlayEpisode(int season, int episode) {
    return 'Lire S$season · É$episode';
  }

  @override
  String detailMinutesLeft(int n) {
    return '$n min restantes';
  }

  @override
  String detailVersionTag(String tag) {
    return 'Version · $tag';
  }

  @override
  String get detailStarring => 'Avec';

  @override
  String get detailSource => 'Source';

  @override
  String get detailMore => 'Plus';

  @override
  String get tvShows => 'Séries TV';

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
  String get detailCollection => 'Collection';

  @override
  String get detailVersions => 'Versions';

  @override
  String get detailViewAll => 'Tout afficher';

  @override
  String get detailScrollStart => 'Revenir au début';

  @override
  String get detailScrollEnd => 'Aller à la fin';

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
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n films',
      one: '$n film',
    );
    return '$_temp0';
  }

  @override
  String detailRuntime(int n) {
    return '$n min';
  }

  @override
  String get markWatched => 'Marquer comme vu';

  @override
  String get markUnwatched => 'Marquer comme non vu';

  @override
  String get aiMore => 'Plus';

  @override
  String get aiGreeting => 'Que souhaitez-vous regarder ce soir ?';

  @override
  String get aiSuggestTonight => 'Recommande-moi un film pour ce soir';

  @override
  String get aiSuggestContinue => 'Reprends ce que je regardais';

  @override
  String get aiSuggestSciFi =>
      'Quels films de science-fiction y a-t-il dans ma bibliothèque ?';

  @override
  String get aiTestConnection => 'Tester la connexion';

  @override
  String get aiCheckingConnection => 'Test de la connexion…';

  @override
  String get aiConnectionOk =>
      'Test de connexion réussi (pas encore enregistré). Appuyez sur Enregistrer pour appliquer.';

  @override
  String get aiConnectionOkNoTools =>
      'Test de connexion réussi, sans prise en charge des outils (pas encore enregistré). Appuyez sur Enregistrer pour appliquer.';

  @override
  String get aiInvalidSettings =>
      'Saisissez une URL d’API HTTPS valide et un nom de modèle.';

  @override
  String get remoteConnectionMode => 'Mode de connexion';

  @override
  String get ffmpegSnapshotDebug => 'Débogage des captures FFmpeg';

  @override
  String get ffmpegSnapshotAgain => 'Refaire une capture';

  @override
  String ffmpegSnapshotAt(String time, String duration) {
    return 'Image à $time sur $duration';
  }

  @override
  String ffmpegSnapshotFailed(String reason) {
    return 'Échec de la capture ($reason).';
  }

  @override
  String get ffmpegUnavailable =>
      'Le traitement FFmpeg n’est pas disponible dans cette version.';

  @override
  String get asrDebugTitle => 'Débogage audio et sous-titres';

  @override
  String get asrChooseEpisode => 'Choisir un épisode';

  @override
  String get asrSectionResource => 'Ressource actuelle';

  @override
  String get asrSectionInput => 'Entrée';

  @override
  String get asrSectionBackend => 'Reconnaissance';

  @override
  String get asrSectionActions => 'Actions';

  @override
  String get asrSectionStatus => 'État';

  @override
  String get asrSectionAudio => 'Résultat audio';

  @override
  String get asrSectionSubtitles => 'Sous-titres';

  @override
  String get asrSectionDebug => 'Infos de débogage';

  @override
  String get asrTitle => 'Titre';

  @override
  String get asrEpisode => 'Épisode';

  @override
  String get asrVersion => 'Version';

  @override
  String get asrDuration => 'Durée';

  @override
  String get asrUnknown => 'Inconnu';

  @override
  String get asrStart => 'Début (s ou mm:ss)';

  @override
  String get asrEnd => 'Fin (s ou mm:ss)';

  @override
  String get asrWhole => 'Épisode entier';

  @override
  String get asrRangeHint =>
      'Les 60 premières secondes sont sélectionnées. Choisissez Épisode entier pour tout traiter.';

  @override
  String get asrWholeUnavailable =>
      'La durée est inconnue. Choisissez un extrait à traiter.';

  @override
  String get asrRangeInvalid =>
      'Choisissez une fin postérieure au début et comprise dans la durée de la vidéo.';

  @override
  String asrChannels(int n) {
    return '$n canaux';
  }

  @override
  String get asrNotDecodable => 'décodage impossible';

  @override
  String get asrEmbedded => 'Sur l’appareil';

  @override
  String get asrHttp => 'Service HTTP';

  @override
  String get asrNoBackends =>
      'Configurez un service ou un modèle de reconnaissance.';

  @override
  String get asrChecking => 'Vérification…';

  @override
  String asrBackendReady(String engine, String revision) {
    return 'Prêt · $engine · modèle $revision';
  }

  @override
  String asrBackendUnavailable(String reason) {
    return 'Indisponible : $reason';
  }

  @override
  String get asrExtractOnly => 'Extraire uniquement l’audio';

  @override
  String get asrExtractAndTranscribe =>
      'Extraire l’audio et créer les sous-titres';

  @override
  String get asrStagePreparing => 'Préparation du média';

  @override
  String get asrStageExtracting => 'Extraction de l’audio';

  @override
  String get asrStageUploading => 'Envoi';

  @override
  String get asrStageQueued => 'En file d’attente';

  @override
  String get asrStageTranscribing => 'Transcription de la parole';

  @override
  String get asrStageFormatting => 'Création des sous-titres';

  @override
  String get asrCancelling => 'Annulation…';

  @override
  String get asrCancelled => 'Annulé';

  @override
  String get asrSucceeded => 'Terminé';

  @override
  String asrFailed(String reason) {
    return 'Échec : $reason';
  }

  @override
  String get asrAudioTrack => 'Piste';

  @override
  String get asrAudioFormat => 'Format';

  @override
  String get asrAudioSize => 'Taille';

  @override
  String get asrAudioReused =>
      'Utilisation de l’audio déjà extrait avec les mêmes réglages';

  @override
  String get asrNoSpeech => 'Aucune parole reconnue dans cet extrait.';

  @override
  String get asrWholeResult => 'Épisode entier';

  @override
  String asrPartialResult(String start, String end) {
    return 'Extrait sélectionné : $start – $end';
  }

  @override
  String get asrSave => 'Enregistrer les sous-titres';

  @override
  String get asrExport => 'Exporter…';

  @override
  String get asrExported => 'Exporté.';

  @override
  String get asrSaved =>
      'Enregistré. Cherchez « Reconnu » dans la liste des sous-titres.';

  @override
  String get asrSavedPartial =>
      'Extrait enregistré. Cherchez « Reconnu » dans la liste des sous-titres.';

  @override
  String get asrSaveHint =>
      'Enregistrez avant de quitter pour conserver les nouveaux sous-titres. Les sous-titres existants et la lecture en cours ne changent pas.';

  @override
  String get asrTaskId => 'ID de tâche';

  @override
  String get asrBackendLabel => 'Service de traitement';

  @override
  String get asrModel => 'Modèle';

  @override
  String get asrEngine => 'Moteur';

  @override
  String get asrLanguage => 'Langue (auto / zh / en …)';

  @override
  String get asrRemoteJob => 'Tâche distante';

  @override
  String get asrError => 'Erreur';

  @override
  String get asrContinue => 'Continuer';

  @override
  String get asrWholeTitle => 'Traiter la vidéo entière ?';

  @override
  String asrWholeBody(String duration, String size) {
    return 'Durée $duration, environ $size d’audio. Cela peut prendre un certain temps.';
  }

  @override
  String get asrUploadTitle =>
      'Envoyer l’audio à un service de reconnaissance ?';

  @override
  String asrUploadBody(String host, String range, String insecure) {
    return 'L’audio ($range) sera envoyé à $host. $insecure';
  }

  @override
  String get asrUploadInsecure =>
      'Ce service utilise HTTP : votre audio est transmis sans chiffrement.';

  @override
  String get asrUploadAllow => 'Autoriser l’envoi';

  @override
  String get asrUploadAuthorized => 'envois autorisés';

  @override
  String get asrErrorNoAudio => 'Ce fichier n’a pas de piste audio.';

  @override
  String get asrErrorDurationUnknown => 'Durée inconnue.';

  @override
  String get asrErrorModelMissing => 'Modèle non installé.';

  @override
  String get asrErrorEngineUnavailable =>
      'La reconnaissance sur l’appareil n’est pas prise en charge dans cette version.';

  @override
  String get asrErrorUnreachable => 'Impossible de joindre le service.';

  @override
  String get asrErrorUnauthorized =>
      'Le service a refusé la connexion. Vérifiez votre jeton d’accès.';

  @override
  String get asrErrorUploadConsent =>
      'L’envoi vers ce service n’a pas été autorisé.';

  @override
  String get asrErrorTls => 'Le certificat du service n’a pas pu être vérifié.';

  @override
  String get asrErrorRemoteStream =>
      'Cette source ne peut pas encore être lue localement.';

  @override
  String get asrErrorTrackChanged =>
      'Le fichier a changé. Sélectionnez à nouveau la piste audio.';

  @override
  String get asrSettingsTitle => 'Reconnaissance vocale';

  @override
  String get asrModelFooter =>
      'Téléchargez un modèle pour l’utiliser. OpenPlayX vérifie d’abord le fichier.';

  @override
  String get asrModelDownload => 'Télécharger';

  @override
  String asrModelDownloading(String done, String total) {
    return 'Téléchargement : $done / $total';
  }

  @override
  String get asrModelDownloadFailed =>
      'Le téléchargement a échoué ou la vérification du fichier n’a pas abouti.';

  @override
  String get asrModelImport => 'Importer un fichier de modèle…';

  @override
  String get asrModelImportRejected =>
      'La taille ou la somme de contrôle du fichier de modèle ne correspond pas.';

  @override
  String get asrModelInstalled => 'Installé';

  @override
  String get asrModelInUse => 'Installé · en cours d’utilisation';

  @override
  String get asrModelNotInstalled => 'Non installé';

  @override
  String get asrModelUse => 'Utiliser';

  @override
  String get asrModelRemove => 'Supprimer';

  @override
  String get asrServicesTitle => 'Services de reconnaissance';

  @override
  String get asrAddService => 'Ajouter un service HTTP';

  @override
  String get asrEditService => 'Modifier le service';

  @override
  String get asrRemoveService => 'Supprimer';

  @override
  String get asrServicePrivacy =>
      'L’audio est envoyé avec votre autorisation, sans les liens vidéo ni les identifiants NAS.';

  @override
  String get asrServiceName => 'Nom';

  @override
  String get asrServiceUrl => 'URL du service';

  @override
  String get asrServiceToken => 'Jeton d’accès';

  @override
  String get asrServiceUrlInvalid =>
      'Saisissez une URL https:// sans identifiants (http:// uniquement si autorisé ci-dessous).';

  @override
  String get asrServiceInvalid => 'Vérifiez le modèle et la langue.';

  @override
  String get asrAllowHttp => 'Autoriser HTTP non chiffré (LAN uniquement)';

  @override
  String get asrAllowHttpHint =>
      'L’audio serait transmis sans chiffrement. La vérification des certificats HTTPS n’est jamais désactivée.';

  @override
  String get asrInstallModel => 'Choisir ou installer un modèle';

  @override
  String get asrRecheck => 'Vérifier à nouveau';

  @override
  String asrTranscribeBlocked(String reason) {
    return 'Reconnaissance indisponible : $reason';
  }

  @override
  String get embeddedSubtitles => 'Sous-titres intégrés';

  @override
  String get externalSubtitles => 'Sous-titres externes';

  @override
  String get recognizedSubtitles => 'Sous-titres reconnus';

  @override
  String get recognizedSubtitleBadge => 'Reconnu';

  @override
  String recognizedSubtitleTitle(String time) {
    return 'Enregistré $time';
  }

  @override
  String recognizedSubtitlePartial(String start, String end) {
    return 'Partiel $start–$end';
  }

  @override
  String get recognizedSubtitleFull => 'Épisode entier';

  @override
  String get addSourceConnection => 'Ajouter une connexion';

  @override
  String get sourcesDescription =>
      'Connectez un serveur, un espace de stockage cloud ou un dossier.';

  @override
  String sourceActions(String name) {
    return 'Actions pour $name';
  }

  @override
  String get browseSourceFiles => 'Parcourir les fichiers';

  @override
  String get sourceAwaitingVerification => 'En attente de vérification';

  @override
  String sourceFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sources de fichiers',
      one: '$count source de fichiers',
    );
    return '$_temp0';
  }

  @override
  String get sourceRootFolder => 'Dossier racine';

  @override
  String get rescanFileSource => 'Analyser à nouveau';

  @override
  String plAbASet(String time) {
    return 'Point A défini à $time';
  }

  @override
  String get plAbClear => 'Supprimer la boucle A-B';

  @override
  String get plAbCleared => 'Boucle A-B supprimée';

  @override
  String get plAbLoop => 'Boucle A-B';

  @override
  String plAbLooping(String a, String b) {
    return 'Boucle $a – $b';
  }

  @override
  String get plAbSetA => 'Définir le point A';

  @override
  String get plAbSetB => 'Définir le point B';

  @override
  String get plAdvancedTools => 'Barre d’outils avancés';

  @override
  String get plAspectDefault => 'Par défaut';

  @override
  String get plAspectRatio => 'Format de l’image';

  @override
  String get plAudioDelay => 'Décalage audio';

  @override
  String plBoosting(String speed) {
    return 'Avance rapide $speed · relâchez pour revenir';
  }

  @override
  String get plDelayHint =>
      'Une valeur positive retarde le son ou les sous-titres.';

  @override
  String get plExitFullscreen => 'Quitter le plein écran';

  @override
  String get plFaster => 'Plus vite';

  @override
  String get plFitBest => 'Ajuster à l’écran';

  @override
  String get plFitFill => 'Remplir l’écran';

  @override
  String get plFitMode => 'Taille de l’image';

  @override
  String get plFitOriginal => 'Taille originale';

  @override
  String get plFullscreen => 'Plein écran';

  @override
  String get plGo => 'Aller';

  @override
  String get plInfo => 'Infos';

  @override
  String get plInfoDuration => 'Durée';

  @override
  String get plInfoResolution => 'Résolution';

  @override
  String get plInfoTitle => 'Titre';

  @override
  String get plJumpBackMedium => 'Reculer de 1 minute';

  @override
  String get plJumpExtraShort => 'Saut de 3 secondes';

  @override
  String get plJumpForwardMedium => 'Avancer de 1 minute';

  @override
  String get plJumpLong => 'Saut de 5 minutes';

  @override
  String plJumpSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get plJumpToTime => 'Aller à un moment précis';

  @override
  String get plJumpToTimeInvalid =>
      'Saisissez un temps comme 1:23:45 ou 12:30.';

  @override
  String get plLoadSubtitle => 'Charger un fichier de sous-titres…';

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
  String get plMute => 'Couper le son';

  @override
  String get plMuted => 'Son coupé';

  @override
  String get plNextAudioTrack => 'Piste audio suivante';

  @override
  String get plNextSubtitle => 'Sous-titre suivant';

  @override
  String get plNormalSpeed => 'Vitesse normale';

  @override
  String get plOrientationShort => 'Rotation';

  @override
  String get plPicture => 'Image';

  @override
  String get plPictureAndSound => 'Image et son';

  @override
  String get plInvertColors => 'Inverser les couleurs';

  @override
  String get plInvertColorsOn => 'Activé';

  @override
  String get plInvertColorsOff => 'Désactivé';

  @override
  String get plInvertColorsUnavailable => 'Indisponible';

  @override
  String get plInvertColorsFailed =>
      'Impossible de modifier l’inversion des couleurs de la vidéo.';

  @override
  String get plRepeatMode => 'Répétition';

  @override
  String get plRepeatOff => 'Pas de répétition';

  @override
  String get plRepeatOne => 'Répéter cet élément';

  @override
  String get plReset => 'Réinitialiser';

  @override
  String get plSettingsAndEffects => 'Réglages et effets';

  @override
  String get plShortcuts => 'Raccourcis clavier';

  @override
  String plShortcutJump(String time) {
    return 'Saut de $time';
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
  String get plShortcutDiscard => 'Annuler l’aperçu';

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
  String get plSlideToUnlock => 'Glissez vers la droite pour déverrouiller';

  @override
  String get plSlower => 'Moins vite';

  @override
  String get plSnapshot => 'Capture d’image';

  @override
  String get plSnapshotFailed => 'Impossible d’enregistrer la capture';

  @override
  String plSnapshotSaved(String path) {
    return 'Capture enregistrée : $path';
  }

  @override
  String get plSnapshotSavedToPhotos => 'Capture enregistrée dans vos photos';

  @override
  String get plSnapshotPhotosDenied =>
      'OpenPlayX n’est pas autorisé à ajouter des photos. Autorisez-le dans les réglages du système, puis réessayez.';

  @override
  String get plSpeedShort => 'Vitesse';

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
  String get plDecodingSoftware => 'Logiciel';

  @override
  String get plDecodingUnknown => 'Inconnu';

  @override
  String get plStatsFrames => 'Images affichées / perdues';

  @override
  String get plStatsInput => 'Débit d’entrée';

  @override
  String get plStatsOverlay => 'Afficher les statistiques';

  @override
  String get plStatsRead => 'Vitesse de lecture des données';

  @override
  String get plStop => 'Arrêter';

  @override
  String get plSubtitleDelay => 'Décalage des sous-titres';

  @override
  String get plSync => 'Synchronisation';

  @override
  String get plTimeTooltip =>
      'Clic : durée totale/restante · Double-clic : aller à un moment précis';

  @override
  String get plToggleControls => 'Afficher/masquer les commandes';

  @override
  String get plToggleSubtitles => 'Activer/désactiver les sous-titres';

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
  String get plUnsupported => 'Non disponible avec ce lecteur';

  @override
  String get plZoom => 'Zoom';

  @override
  String get plZoomOriginal => 'Origine';

  @override
  String get plMenuPlaybackControl => 'Commandes de lecture';

  @override
  String plBoostingShort(String speed) {
    return 'Avance rapide $speed';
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
  String get plTooSlow =>
      'Cette vidéo est trop exigeante pour être lue de façon fluide sur cet appareil. Essayez une version à débit plus faible ou un appareil plus puissant.';

  @override
  String plTooSlowSwitch(String quality) {
    return 'Passer en $quality';
  }

  @override
  String get plTooSlowSwitchLighter => 'Passer à un débit plus faible';

  @override
  String get plLayerNotice =>
      'Cette vidéo contient une couche d’amélioration Dolby Vision (FEL). Cet appareil ne la combine pas et lit l’image de base.';

  @override
  String get plLayerNoticeNever => 'Ne plus me le rappeler';

  @override
  String get plLayerNoticeOff =>
      'Rappel désactivé. Vous pouvez le réactiver dans Réglages > Lecteur.';

  @override
  String get plStatsLayer => 'Couche d’amélioration Dolby Vision';

  @override
  String get plStatsLayerCombined => 'Combinée';

  @override
  String get plStatsLayerMissing => 'Non combinée';

  @override
  String get plPrefLayerNotice =>
      'Rappel sur la couche d’amélioration Dolby Vision';

  @override
  String get plPrefLayerNoticeHint =>
      'Vous prévient une fois par vidéo lorsque la couche d’amélioration (FEL) n’est pas combinée.';

  @override
  String get plTooSlowDismiss => 'Compris';

  @override
  String get plTooSlowFailed => 'Impossible de changer de version';

  @override
  String plSeekDone(String time) {
    return 'Position : $time';
  }

  @override
  String get plPreciseSeek => 'Position précise';

  @override
  String get plSeekReleaseToCancel => 'Relâchez pour annuler';

  @override
  String get plSeekOrigin => 'Position d’origine';

  @override
  String get plAtStart => 'Déjà au début';

  @override
  String get plAtEnd => 'Déjà à la fin';

  @override
  String get plSwipeUpToLock => 'Balayez vers le haut pour verrouiller';

  @override
  String plSpeedLocked(String speed) {
    return 'Vitesse verrouillée à $speed';
  }

  @override
  String get plExternalSubtitleShort => '+ Externe';

  @override
  String get listSeparator => ', ';

  @override
  String get remoteAccess => 'Accès à distance';

  @override
  String get remoteHomeAndRoutes => 'Domicile et routes de connexion';

  @override
  String get remoteImportTitle => 'Importer une configuration distante';

  @override
  String get remoteImportFooter =>
      'Collez la configuration de l’application exportée par Relay. Elle prend effet dès l’importation.';

  @override
  String get remoteImportPlaceholder =>
      'JSON de configuration de l’application';

  @override
  String get remoteImport => 'Importer';

  @override
  String get remoteImporting => 'Importation…';

  @override
  String get remoteImported => 'Importé et appliqué.';

  @override
  String get remoteClearConfirmTitle => 'Effacer la configuration distante ?';

  @override
  String get remoteClearConfirmMessage =>
      'La configuration distante et ses identifiants seront supprimés de cet appareil. Importez-les à nouveau pour rétablir l’accès à distance.';

  @override
  String get remoteClear => 'Effacer';

  @override
  String get remoteClearing => 'Effacement…';

  @override
  String get remoteCleared => 'Configuration distante effacée.';

  @override
  String get remoteNotImported => 'Pas encore importé';

  @override
  String get remoteNotImportedHint =>
      'Appuyez sur « Importer » pour ajouter une configuration distante.';

  @override
  String get remoteServerName => 'Nom du serveur';

  @override
  String get remoteCredentials => 'Identifiants';

  @override
  String get remoteCredentialsSecure =>
      'Enregistrés dans le stockage sécurisé du système';

  @override
  String get remoteProxyUnused => 'Utilisé par aucune source';

  @override
  String remoteProxyUsedBy(String sources) {
    return 'Sources : $sources';
  }

  @override
  String remoteProxyPort(int port) {
    return 'Port $port';
  }

  @override
  String get remoteConnectionDetails => 'Détails de la connexion';

  @override
  String get remoteRelayServer => 'Serveur Relay';

  @override
  String get remoteRelayFooter =>
      'Toute l’application partage cette connexion. Les identifiants sont conservés dans le stockage sécurisé du système.';

  @override
  String get remoteAvailableServices => 'Services disponibles';

  @override
  String get remoteAvailableServicesFooter =>
      'Les services sont fournis par l’espace actuel. Choisissez-en un dans Modifier la source multimédia → Accès à distance au domicile.';

  @override
  String get remoteNeedsAttention => 'Intervention requise';

  @override
  String get remoteSourceProxyMissing =>
      'Ce service n’est pas disponible à distance dans cet espace.';

  @override
  String get statusConfigured => 'Configuré';

  @override
  String get statusNotConfigured => 'Non configuré';

  @override
  String get statusAvailable => 'Disponible';

  @override
  String get statusUnavailable => 'Indisponible';

  @override
  String get plgGroupModel => 'Modèles';

  @override
  String get plgGroupExternal => 'Capacités externes';

  @override
  String get plgGroupBuiltIn => 'Capacités intégrées';

  @override
  String get plgGroupModelDescription =>
      'Configurer le modèle utilisé par l’agent';

  @override
  String get plgGroupExternalDescription =>
      'Services auto-hébergés ou cloud que vous ajoutez';

  @override
  String get plgGroupBuiltInDescription =>
      'Fournies avec l’application, toutes activées par défaut';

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
      'Saisissez une adresse et un jeton pour détecter et configurer automatiquement un service';

  @override
  String get plgExternalEmpty => 'Aucun service externe pour le moment';

  @override
  String get extConfigureTitle => 'Configurer une capacité externe';

  @override
  String plgBuiltInHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count capacités intégrées',
      one: '$count capacité intégrée',
    );
    return '$_temp0. « Intégré » signifie que l’application fournit la capacité ; la connexion aux sources distantes doit tout de même être vérifiée.';
  }

  @override
  String plgShowUnconfigured(int count) {
    return 'Afficher les éléments non configurés ($count)';
  }

  @override
  String get plgHideUnconfigured => 'Masquer les éléments non configurés';

  @override
  String get plgNoneConfigured => 'Rien n’est encore configuré';

  @override
  String plgGroupEmpty(String group) {
    return '$group : aucun élément pour le moment';
  }

  @override
  String get plgNoAssistant => 'Cette version n’inclut pas l’assistant IA';

  @override
  String get plgSelectForDetail =>
      'Sélectionnez un élément pour voir les détails';

  @override
  String get plgDeviceUnsupported => 'Non pris en charge sur cet appareil';

  @override
  String get plgTemporarilyUnavailable => 'Temporairement indisponible';

  @override
  String get plgDisabled => 'Extension désactivée';

  @override
  String plgDisableConfirmTitle(String name) {
    return 'Désactiver « $name » ?';
  }

  @override
  String get plgImpactIntro =>
      'Les nouveaux appels sont bloqués immédiatement. Les réglages des instances, les sous-titres générés et l’historique sont conservés.';

  @override
  String plgImpactPlaying(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count sessions de lecture se poursuivent jusqu’à la fin, puis libèrent leurs connexions.',
      one:
          '$count session de lecture se poursuit jusqu’à la fin, puis libère sa connexion.',
    );
    return '$_temp0';
  }

  @override
  String plgImpactRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count requêtes en cours seront libérées une fois terminées.',
      one: '$count requête en cours sera libérée une fois terminée.',
    );
    return '$_temp0';
  }

  @override
  String plgImpactInstances(String instances) {
    return 'Instances concernées : $instances.';
  }

  @override
  String get actionFailedRetry => 'Une erreur s’est produite. Réessayez.';

  @override
  String get plgUnavailableReason => 'Raison de l’indisponibilité';

  @override
  String get plgSwitch => 'Activer ou désactiver l’extension';

  @override
  String get plgSwitchOn => 'Accepte les nouveaux appels';

  @override
  String get plgSwitchOff =>
      'Les nouveaux appels sont bloqués ; les réglages des instances sont conservés';

  @override
  String get plgLocation => 'Lieu d’exécution';

  @override
  String get plgLocationDevice => 'S’exécute sur cet appareil';

  @override
  String get plgLocationNetwork =>
      'L’application se connecte depuis cet appareil au stockage que vous avez configuré';

  @override
  String get plgLocationSelfHosted =>
      'L’application exécute l’adaptateur sur cet appareil ; le traitement a lieu sur le serveur que vous avez configuré';

  @override
  String get plgLocationCloudApi =>
      'L’application appelle une API cloud depuis cet appareil';

  @override
  String get plgDependencies => 'Dépendances';

  @override
  String plgDependency(String name, String status) {
    return '$name ($status)';
  }

  @override
  String get plgCapabilities => 'Capacités';

  @override
  String get plgCapabilitiesFooter =>
      'Seules les méthodes réellement implémentées par cette extension sont listées.';

  @override
  String plgInstancesTitle(int count) {
    return 'Connexions ($count)';
  }

  @override
  String plgInstanceBusy(int playing, int running) {
    return 'En cours d’utilisation : $playing lectures · $running requêtes';
  }

  @override
  String get plgNoInstances => 'Aucune connexion';

  @override
  String get plgOpenSettings => 'Ouvrir les réglages';

  @override
  String get plgManageSources => 'Gérer les connexions';

  @override
  String get plgRuntime => 'État et diagnostic';

  @override
  String plgRevisions(String saved, String applied) {
    return 'Révision enregistrée $saved · En vigueur $applied';
  }

  @override
  String get plgNotApplied => 'pas encore';

  @override
  String get plgPendingApply =>
      'Nouveaux réglages en attente ; l’ancienne révision traite encore les appels en cours';

  @override
  String plgActivity(int playing, int running) {
    return 'Lectures actives $playing · Requêtes en cours $running';
  }

  @override
  String plgLastError(String code) {
    return 'Dernière erreur : $code';
  }

  @override
  String get plgRefreshStatus => 'Actualiser l’état';

  @override
  String get plgCopyDiagnostics => 'Copier le diagnostic anonymisé';

  @override
  String get plgCopyDiagnosticsHint =>
      'Sans adresses, comptes, chemins ni clés';

  @override
  String get plgDiagnosticsCopied => 'Diagnostic copié';

  @override
  String get extConnectionOk => 'Connexion établie';

  @override
  String extRemoveConfirmTitle(String name) {
    return 'Retirer « $name » ?';
  }

  @override
  String get extRemoveConfirmMessage =>
      'L’adresse et le jeton seront supprimés de l’application. Les données du serveur sont conservées.';

  @override
  String get extNeedsRecheck => 'Actualisez les outils pour l’utiliser';

  @override
  String extToolAiUnavailable(String problem) {
    return 'Non disponible pour l’IA : $problem';
  }

  @override
  String get extToolNeedsConfirm => 'Demande d’abord votre confirmation';

  @override
  String get extAiServiceUnavailable =>
      'Le service est indisponible ; l’IA ne peut pas l’appeler pour le moment';

  @override
  String get extAiNeedsRecheck =>
      'Sélectionnez « Actualiser les outils » pour charger leurs détails.';

  @override
  String extAiSummary(int usable, int total) {
    return 'L’IA peut utiliser $usable outils sur $total. Vous devrez d’abord confirmer toute modification.';
  }

  @override
  String get extRemoved => 'Cette capacité externe a été retirée';

  @override
  String extVersion(String version) {
    return 'Version $version';
  }

  @override
  String get extAiCalls => 'Appels de l’IA';

  @override
  String extToolsTitle(int count) {
    return 'Outils ($count)';
  }

  @override
  String get extNoTools => 'Aucun outil';

  @override
  String get extRecheck => 'Actualiser les outils';

  @override
  String get extCheckAccess => 'Vérifier l’accès au service';

  @override
  String get extConnecting => 'Connexion et détection…';

  @override
  String extAdded(String name) {
    return '« $name » ajouté';
  }

  @override
  String get extConfigureFooter =>
      'Saisissez l’adresse et le jeton du service. L’application utilise MCP pour trouver ses outils.';

  @override
  String get extOfficialProviders => 'Fournisseurs officiels';

  @override
  String get extOfficialTvmaze =>
      'Recherchez des séries et les prochains épisodes. Les requêtes sont envoyées directement à TVmaze.';

  @override
  String get extOfficialAnilist =>
      'Recherchez des informations publiques sur les animes. Les requêtes sont envoyées directement à AniList.';

  @override
  String get extOfficialTavily =>
      'Recherchez sur le Web avec votre propre clé et votre quota Tavily.';

  @override
  String get extOfficialEnable => 'Activer';

  @override
  String get extOfficialConnectTavily => 'Connecter Tavily';

  @override
  String get extOfficialGetKey => 'Obtenir une clé API';

  @override
  String get extOfficialKey => 'Clé API Tavily';

  @override
  String get extOfficialKeyNotice =>
      'OpenPlayX conserve la clé API uniquement pour la session en cours de l’application. Saisissez-la à nouveau après avoir quitté l’application. La vérification lance une recherche Tavily et peut consommer des crédits de votre compte.';

  @override
  String get tavilyGetKeyStep => '1. Obtenir une clé API Tavily';

  @override
  String get tavilyGetKeyStepHint =>
      'Connectez-vous au tableau de bord Tavily et copiez votre clé API.';

  @override
  String get tavilyConnectStep => '2. Coller la clé et se connecter';

  @override
  String get tavilyConnectStepHint =>
      'Collez la clé dans le champ ci-dessus, puis sélectionnez Vérifier et connecter.';

  @override
  String get extOfficialVerify => 'Vérifier et connecter';

  @override
  String get extOfficialQuota =>
      'Le service a atteint sa limite de requêtes ou son quota. Réessayez plus tard.';

  @override
  String get extOfficialUpdateKey => 'Mettre à jour la clé API';

  @override
  String get extOfficialEnableTvmaze => 'Activer TVmaze';

  @override
  String get extOfficialEnableAnilist => 'Activer AniList';

  @override
  String get extOfficialSearchTvmaze => 'Rechercher sur TVmaze';

  @override
  String get extOfficialSearchAnilist => 'Rechercher sur AniList';

  @override
  String get extOfficialSearchTavily => 'Rechercher avec Tavily';

  @override
  String get extPresets => 'Inclus avec OpenPlayX';

  @override
  String get extPresetHint =>
      'Touchez pour ajouter. Ni adresse ni jeton nécessaires.';

  @override
  String get extServiceAddress => 'Adresse du service';

  @override
  String get extAccessToken => 'Jeton d’accès';

  @override
  String get extNameOptional => 'Nom (facultatif)';

  @override
  String get extDetected => 'Détecté';

  @override
  String get extTools => 'Outils';

  @override
  String get extConnect => 'Connecter et détecter';

  @override
  String get scanStatusPending => 'Non analysé';

  @override
  String get scanStatusScanning => 'Analyse en cours';

  @override
  String get scanStatusDone => 'Analyse terminée';

  @override
  String get scanStatusFailed => 'Échec de l’analyse';

  @override
  String get scanStatusInterrupted => 'Analyse interrompue';

  @override
  String get scanRescanHint => 'Relancez l’analyse';

  @override
  String get libraryDbTooNew =>
      'La bibliothèque a été créée par une version plus récente. Veuillez mettre à jour l’application.';

  @override
  String get errConfigUnknownFields =>
      'La configuration contient des champs inconnus ; l’original doit être conservé.';

  @override
  String get errRemoteKinds =>
      'L’accès à distance prend en charge Jellyfin, Emby, Plex, SMB, WebDAV et SFTP.';

  @override
  String get errRemoteProtocolMismatch =>
      'Le protocole du service distant ne correspond pas ; SMB ne prend actuellement en charge que le mode à distance uniquement.';

  @override
  String get errConfigVersionNoOverwrite =>
      'Version de configuration incompatible ; elle ne peut pas être écrasée.';

  @override
  String get errAddressRequired => 'Veuillez saisir une adresse.';

  @override
  String get errTimeoutConcurrency =>
      'Le délai d’expiration des requêtes doit être compris entre 1 et 120 secondes et le nombre de requêtes simultanées entre 1 et 8.';

  @override
  String get errScopeCount =>
      'Définissez au moins un périmètre d’accès ; 100 périmètres et 100 exclusions au maximum.';

  @override
  String get errScopeRelative =>
      'Les périmètres et exclusions doivent être des chemins relatifs à l’intérieur de la racine ; .. et les chemins absolus ne sont pas autorisés.';

  @override
  String get errBrowseModeUnsupported =>
      'Cette extension ne prend pas en charge ce mode de navigation.';

  @override
  String get errNoSearchIndex =>
      'Cette extension ne propose pas encore la recherche ni l’indexation en arrière-plan.';

  @override
  String get errLibraryNoDirPolicy =>
      'Les sources de type bibliothèque ne prennent pas encore en charge les règles de dossiers.';

  @override
  String get errChooseLocalFolder => 'Veuillez choisir un dossier local.';

  @override
  String get errAddressRelativeSegments =>
      'L’adresse ne peut pas contenir de segments de chemin relatifs.';

  @override
  String get errInvalidServerAddress =>
      'Saisissez une adresse de serveur valide ; indiquez les identifiants dans les champs prévus.';

  @override
  String get errSmbAddressFormat =>
      'SMB utilise le port standard 445 : smb://hôte/partage/dossier-facultatif.';

  @override
  String errUserIdRequired(String kind) {
    return 'Veuillez saisir l’ID utilisateur $kind.';
  }

  @override
  String get errSftpUsernameRequired =>
      'Veuillez saisir le nom d’utilisateur SFTP.';

  @override
  String get errServerAddressRequired =>
      'Veuillez saisir l’adresse du serveur.';

  @override
  String get errInvalidHost =>
      'Saisissez une adresse IP, un nom d’hôte ou une adresse de serveur valide.';

  @override
  String get errPortRange => 'Le port doit être compris entre 1 et 65535.';

  @override
  String get errSmbPort =>
      'Seul le port SMB standard 445 est pris en charge. Utilisez une adresse sans port personnalisé, par exemple 192.168.1.10 ou smb://192.168.1.10/Movies.';

  @override
  String get errPathDots => 'Le chemin ne peut pas contenir « . » ou « .. ».';

  @override
  String get errSignInFailed =>
      'Échec de la connexion. Vérifiez le compte et le mot de passe, ou renouvelez l’autorisation.';

  @override
  String get errAddressRedirected =>
      'L’adresse est redirigée. Saisissez le point d’entrée réel du serveur.';

  @override
  String get errCannotConnectService =>
      'Impossible de se connecter au service. Vérifiez l’adresse et le réseau.';

  @override
  String get errConnectTimeout => 'Le délai de connexion a expiré. Réessayez.';

  @override
  String errKindUsernameRequired(String kind) {
    return 'Veuillez saisir le nom d’utilisateur $kind.';
  }

  @override
  String get errNoValidSignIn =>
      'Le serveur n’a pas renvoyé de résultat de connexion valide.';

  @override
  String get errPlexSessionExpired =>
      'Votre session a expiré. Reconnectez-vous à Plex.';

  @override
  String get errPlexServerUnreachable =>
      'Impossible de se connecter à ce serveur Plex. Vérifiez qu’il est en ligne.';

  @override
  String errDlnaHttp(int status) {
    return 'La requête à l’appareil DLNA a échoué (HTTP $status).';
  }

  @override
  String get errDlnaForeignHost =>
      'L’appareil DLNA a renvoyé une adresse sur un autre hôte.';

  @override
  String get errDlnaNotMediaServer =>
      'Cet appareil n’est pas un serveur multimédia (aucun service de répertoire de contenu).';

  @override
  String get errChooseFolder => 'Veuillez sélectionner un dossier.';

  @override
  String get untitled => 'Sans titre';

  @override
  String get errChooseVideoOrAudio =>
      'Veuillez sélectionner un élément vidéo ou audio.';

  @override
  String get errNoPlayableAddress => 'Cet élément n’a pas d’adresse lisible.';

  @override
  String get plexPartMedia => 'Médias';

  @override
  String get errPathOutsideRoot =>
      'Le chemin est en dehors de la racine configurée.';

  @override
  String get errOutsideScope =>
      'Ce dossier est situé en dehors de la zone à laquelle cette connexion peut accéder.';

  @override
  String get errAttachmentTooLarge => 'Fichier associé trop volumineux';

  @override
  String errServiceAccessDenied(String service, int status) {
    return '$service a refusé l’accès (HTTP $status). Vérifiez le nom d’utilisateur et le mot de passe.';
  }

  @override
  String get errFileNotFound => 'Le fichier ou le dossier n’existe pas.';

  @override
  String errServiceRequestFailed(String service, int status) {
    return 'La requête $service a échoué (HTTP $status).';
  }

  @override
  String get errFtpRefused => 'Le serveur FTP a refusé la connexion.';

  @override
  String get errFtpLogin =>
      'Échec de la connexion FTP. Vérifiez le nom d’utilisateur et le mot de passe.';

  @override
  String get errFtpNoBinary =>
      'Le serveur FTP ne prend pas en charge les transferts binaires.';

  @override
  String get errPathChars =>
      'Le chemin contient des caractères non pris en charge.';

  @override
  String get errFtpNoPassive =>
      'Le serveur FTP ne prend pas en charge le mode passif.';

  @override
  String get errFolderNotFoundOrDenied =>
      'Le dossier n’existe pas ou vous n’y avez pas accès.';

  @override
  String get errFtpList => 'Impossible d’afficher le contenu du dossier FTP.';

  @override
  String get errFtpNoResume =>
      'Le serveur FTP ne prend pas en charge la reprise ; il est impossible de se déplacer dans la vidéo.';

  @override
  String get errFtpRead => 'Impossible de lire ce fichier FTP.';

  @override
  String get errFtpNoSize =>
      'Le serveur FTP n’a pas indiqué la taille du fichier ; la lecture est impossible.';

  @override
  String get errSftpLogin =>
      'Échec de la connexion SFTP. Vérifiez le nom d’utilisateur et le mot de passe.';

  @override
  String get errSftpDisabled => 'SFTP n’est pas activé sur le serveur.';

  @override
  String get errPathDenied => 'Vous n’êtes pas autorisé à accéder à ce chemin.';

  @override
  String get errSftpRequest => 'La requête SFTP a échoué.';

  @override
  String get errSftpConnect => 'Échec de la connexion SFTP.';

  @override
  String get errSftpPlay => 'Impossible de lire ce fichier SFTP.';

  @override
  String get errChooseFile => 'Veuillez sélectionner un fichier.';

  @override
  String get errConnectionClosed => 'La connexion est fermée.';

  @override
  String get errUnsafeResourceUrl =>
      'Le service multimédia a renvoyé une adresse de ressource non sécurisée.';

  @override
  String errMediaServerHttp(int status) {
    return 'La requête au service multimédia a échoué (HTTP $status). Vérifiez l’adresse et les identifiants.';
  }

  @override
  String get errServerArtworkUnavailable => 'Image du serveur indisponible';

  @override
  String get errImageTooLarge => 'Image trop volumineuse';

  @override
  String get errNoPlayableVersion => 'Ce média n’a pas de version lisible.';

  @override
  String get errReselectVersion =>
      'Retournez à la bibliothèque et choisissez à nouveau une version.';

  @override
  String get errServerIdentityMismatch =>
      'L’identité de l’élément du serveur ne correspond pas';

  @override
  String plexPartLabel(int index, String container) {
    return 'Fichier $index · $container';
  }

  @override
  String get errNoPlayableFile => 'Ce média n’a pas de fichier lisible.';

  @override
  String get errMultiPartUnsupported =>
      'Ce média comporte plusieurs versions ou parties, qui ne peuvent pas encore être lues directement.';

  @override
  String get errMetadataNotThisServer =>
      'La requête de métadonnées n’appartient pas à cette instance de serveur';

  @override
  String get errArtworkNotThisServer =>
      'L’image n’appartient pas à cette instance de serveur';

  @override
  String get srcFieldFolder => 'Dossier';

  @override
  String get srcFieldWorkgroup => 'Groupe de travail (facultatif)';

  @override
  String get srcFieldRegion => 'Région (facultatif)';

  @override
  String srcFieldRequired(String field) {
    return 'Veuillez renseigner le champ « $field ».';
  }

  @override
  String get errResourceNotThisSource =>
      'Cette ressource n’appartient pas à cette source multimédia.';

  @override
  String get errOutsideAuthorizedFolder =>
      'Le fichier se trouve en dehors du dossier autorisé.';

  @override
  String get errOutsideSmbShare =>
      'Le chemin est en dehors du partage SMB configuré.';

  @override
  String get errSmbListShares =>
      'Impossible de lire la liste des partages. Saisissez le chemin du dossier partagé sous « Avancé » et réessayez.';

  @override
  String get errSmbPlay => 'Impossible de lire ce fichier SMB.';

  @override
  String get errAttachmentNotFound => 'Fichier associé introuvable';

  @override
  String get errInvalidFileName => 'Nom de fichier non valide.';

  @override
  String get errUnknownWriteShare =>
      'Impossible de déterminer dans quel partage écrire.';

  @override
  String get errOpenPlayXFolderBlocked =>
      'Un fichier du même nom existe dans le partage ; le dossier OpenPlayX ne peut pas être créé.';

  @override
  String get errTooManySameName =>
      'Trop de fichiers portent le même nom. Rangez d’abord le dossier OpenPlayX.';

  @override
  String get errTempNameConflict =>
      'Conflit de nom de fichier temporaire. Réessayez.';

  @override
  String get errUploadIncomplete =>
      'L’envoi est incomplet ; le fichier temporaire a été supprimé.';

  @override
  String get errSmbWrite =>
      'Échec de l’écriture sur SMB. Vérifiez que le compte peut écrire dans ce partage.';

  @override
  String get errAttachmentTypeOrLimit =>
      'Type de fichier associé ou limite de lecture non pris en charge';

  @override
  String get errSourceMissing =>
      'La source multimédia n’existe pas ou sa configuration est incompatible.';

  @override
  String get errSourceKindChange =>
      'Le type de source ne peut pas être changé lors de la modification.';

  @override
  String get errTokenRequired => 'Veuillez saisir le jeton d’accès.';

  @override
  String get srcStatusDisabled => 'Désactivé';

  @override
  String get srcStatusReady => 'Prêt';

  @override
  String get srcStatusFailed => 'Échec de la connexion';

  @override
  String get srcStatusInitialized => 'Prêt pour le test de connexion';

  @override
  String get srcStatusSaved => 'Enregistré · Pas encore vérifié';

  @override
  String get errArtworkCacheLimit =>
      'Limite de cache d’images non prise en charge.';

  @override
  String get errExtensions =>
      'Les extensions de fichiers ne peuvent contenir que des lettres, des chiffres, - et +, dans la limite de 256 extensions.';

  @override
  String get errSourceDisabled =>
      'La source multimédia est désactivée ; sa configuration est conservée.';

  @override
  String get errPluginDisabled =>
      'Cette extension est désactivée ; les réglages des instances sont conservés.';

  @override
  String get errTokenExpired =>
      'Le jeton a expiré. Mettez à jour les identifiants.';

  @override
  String get errReselectLocalFolder =>
      'Choisissez à nouveau le dossier local pour rétablir l’accès.';

  @override
  String get errCredentialsUnavailable =>
      'Les identifiants ne sont pas disponibles. Reconnectez-vous ou mettez-les à jour.';

  @override
  String get errInstanceChanged =>
      'Les réglages de l’instance ont changé. Réessayez.';

  @override
  String get errRequestTimedOut => 'La requête a expiré.';

  @override
  String get errSourceUnreachable =>
      'Impossible d’accéder à la source multimédia. Vérifiez l’adresse, les autorisations et les identifiants.';

  @override
  String get errSourceBusy =>
      'La source multimédia est occupée ou reçoit trop de requêtes. Réessayez dans un instant.';

  @override
  String get errCloudQuota =>
      'Le quota de téléchargement ou d’accès du stockage cloud est épuisé. Réessayez dans quelques heures ou demain.';

  @override
  String get errInvalidPaging => 'Paramètres de pagination non valides.';

  @override
  String get errInvalidSearchPaging => 'Recherche ou pagination non valide';

  @override
  String get errSearchUnsupported =>
      'Cette source ne prend pas en charge la recherche';

  @override
  String get errMetadataUnsupported =>
      'Cette source ne prend pas en charge la recherche de métadonnées';

  @override
  String get errAttachmentsUnsupported =>
      'Cette source ne prend pas en charge la lecture des fichiers associés';

  @override
  String get errWriteUnsupported =>
      'Cette source ne prend pas en charge l’écriture.';

  @override
  String get errWriteTimeout =>
      'Le délai d’écriture a expiré. Des fichiers temporaires commençant par .openplayx- peuvent rester sur le serveur.';

  @override
  String get errSourceProxyMissing =>
      'Ce service distant n’est pas disponible dans l’espace actuel. Vérifiez le service et actualisez dans Réglages → Accès à distance.';

  @override
  String get errReloadBeforeTest =>
      'Rechargez la configuration avant de lancer le test.';

  @override
  String get errTestTimeout => 'Le test de connexion a expiré.';

  @override
  String get errTestFailed =>
      'Le test de connexion a échoué. Vérifiez l’adresse, les autorisations et les identifiants.';

  @override
  String get errManualScanDisabled =>
      'L’analyse manuelle des fichiers n’est pas activée pour cette source.';

  @override
  String get errScanLimit =>
      'La limite d’analyse doit être comprise entre 1 et 5000.';

  @override
  String get errScanPageLimit =>
      'L’analyse a atteint la limite de 1000 pages de dossiers. Réduisez le périmètre d’accès.';

  @override
  String get errScanConfigChanged =>
      'Les réglages de la source ont changé pendant l’analyse. Relancez l’analyse.';

  @override
  String get errTooManyQueued =>
      'Trop de requêtes en attente pour cette source. Réessayez plus tard.';

  @override
  String get credNotRequired => 'Aucun identifiant de compte requis';

  @override
  String get credMissing => 'Identifiants manquants';

  @override
  String get credConfigured => 'Identifiants enregistrés · Pas encore vérifiés';

  @override
  String get credExpiring => 'Le jeton expire dans moins de 7 jours';

  @override
  String get credExpired => 'Jeton expiré';

  @override
  String get credRejected =>
      'Échec de l’authentification · Mettez à jour les identifiants';

  @override
  String get credVerified => 'Connexion vérifiée';

  @override
  String get errConfigDbTooNew =>
      'La base de données de configuration locale provient d’une version plus récente. Veuillez mettre à jour l’application.';

  @override
  String get errConfigVersionKept =>
      'Version de configuration incompatible ; les données d’origine sont conservées.';

  @override
  String get errInstanceMetaMismatch =>
      'La configuration de l’instance ne correspond pas à ses métadonnées.';

  @override
  String get errInstanceQuarantined =>
      'La configuration de l’instance est incompatible ou endommagée ; elle a été isolée et les données d’origine ont été conservées.';

  @override
  String get errInstanceNoOverwrite =>
      'Une configuration d’instance dont la version est incompatible ne peut pas être écrasée.';

  @override
  String get errConfigChangedElsewhereEdit =>
      'La configuration a été modifiée dans une autre fenêtre. Rechargez-la avant de la modifier.';

  @override
  String get errConfigChangedDelete =>
      'La configuration a été mise à jour. Rechargez-la avant de supprimer.';

  @override
  String get errDefaultInstanceChanged =>
      'Le réglage de la source par défaut a été mis à jour. Veuillez recharger.';

  @override
  String get errSettingsChangedElsewhere =>
      'Les réglages ont été modifiés dans une autre fenêtre. Veuillez recharger.';

  @override
  String get pickerVideoAudio => 'Vidéo et audio';

  @override
  String get pickerAllFiles => 'Tous les fichiers';

  @override
  String get errSeriesIdentityConflict =>
      'Conflit d’identité de la série ou de la saison';

  @override
  String get errInfoChangedReload =>
      'Les informations ont changé. Rechargez et réessayez';

  @override
  String get errWorkIdConflict =>
      'Conflit d’ID d’œuvre ; confirmation manuelle nécessaire';

  @override
  String get errInvalidFieldValue => 'Valeur de champ non valide';

  @override
  String get errPosterNotThisWork => 'L’affiche n’appartient pas à cette œuvre';

  @override
  String get errRemoteConfigVersion =>
      'La version de la configuration d’accès à distance est incompatible ou contient des champs inconnus.';

  @override
  String get errRemoteOutboundCredential =>
      'Fournissez à la fois la configuration « outbound » et ses identifiants.';

  @override
  String get errRemoteUuidPlacement =>
      'L’UUID ne peut être enregistré que dans le champ credential.';

  @override
  String get errRemoteCredentialInvalid => 'Identifiants distants non valides.';

  @override
  String get errRemoteProxiesInvalid =>
      'Les noms de proxy doivent être non vides et uniques, et remotePort doit être un port valide.';

  @override
  String get errRemotePolicyUnsupported =>
      'La politique de connexion à distance n’est pas prise en charge.';

  @override
  String get errRemoteLanNeedsHttps =>
      'L’accès LAN automatique nécessite un point de terminaison HTTPS et l’empreinte SHA-256 d’un certificat associé.';

  @override
  String get errRemoteUnknownField => 'Champ d’accès à distance inconnu.';

  @override
  String get errRemoteChooseProxy =>
      'Choisissez le proxy à utiliser pour l’accès à distance.';

  @override
  String get errRemoteEndpoint =>
      'L’accès à distance nécessite un point de terminaison HTTP(S) ou SMB valide.';

  @override
  String get errRemoteProxyRef =>
      'Vérifiez le nom du proxy, remotePort et la référence des identifiants.';

  @override
  String get errRemoteProxyHost =>
      'Hôte proxy ou longueur de configuration non valide.';

  @override
  String get errRemoteTlsName => 'Nom de serveur TLS du proxy non valide.';

  @override
  String get errRemoteNeedsVless =>
      'Pour associer l’appareil, configurez une sortie VLESS avec TLS ou REALITY et activez la vérification du certificat.';

  @override
  String get errRemoteCaPrivateKey =>
      'La configuration CA ne peut pas contenir de clé privée.';

  @override
  String get errRemoteRealityPublic =>
      'Le client REALITY stocke uniquement les paramètres publics.';

  @override
  String get errRemoteAuthHeader =>
      'Les en-têtes d’authentification du transport ne peuvent pas être écrits dans la configuration publique de la route.';

  @override
  String get errRemoteTlsField =>
      'Champ de configuration TLS non pris en charge.';

  @override
  String get errRemoteConfigTooLarge =>
      'La configuration est trop volumineuse.';

  @override
  String get errRemoteInvalidJson =>
      'JSON non valide. Collez la configuration complète exportée par Relay.';

  @override
  String get errRemoteAppConfigShape =>
      'La configuration de l’application doit être un objet JSON contenant uniquement « outbound » (objet) et « proxies » (tableau).';

  @override
  String get errRemoteProxyShape =>
      'Chaque proxy doit contenir uniquement « name » (chaîne) et « remotePort » (port).';

  @override
  String get errRemoteProxiesEmpty =>
      'La liste « proxies » ne peut pas être vide et les noms doivent être uniques.';

  @override
  String get errRemoteOutsideEndpoint =>
      'La requête est en dehors du point de terminaison de service autorisé.';

  @override
  String get errRemoteRedirectElsewhere =>
      'Ce fichier ne peut pas être lu à distance : le serveur le redirige vers un autre site web. Lisez-le sur votre réseau domestique.';

  @override
  String get errRemoteCertMismatch =>
      'Le certificat de service ne correspond pas à l’identité associée.';

  @override
  String get errRemoteOutsidePaired =>
      'La connexion est en dehors du service associé.';

  @override
  String get errRemoteLanUnreachable =>
      'Le service LAN est injoignable ou la vérification de son identité a échoué.';

  @override
  String get errRemoteCellularBlocked =>
      'L’accès à distance via le réseau mobile est désactivé, ou le réseau actuel ne peut pas être déterminé.';

  @override
  String get errRemoteCellularUnknown =>
      'Impossible de déterminer l’état du réseau mobile ; la connexion à distance a été bloquée.';

  @override
  String get errRemoteNoCore =>
      'Il manque à cette version le moteur de connexion à distance. Installez une version qui inclut sing-box.';

  @override
  String get errRemoteNativeConfigTooLarge =>
      'La configuration de la connexion à distance est trop volumineuse.';

  @override
  String get errRemoteCoreStart =>
      'Le moteur de connexion à distance n’a pas pu démarrer. Vérifiez la configuration de la route.';

  @override
  String get rtDisabled => 'Désactivé';

  @override
  String get rtUnchecked => 'Non vérifié';

  @override
  String get rtStarting => 'Démarrage';

  @override
  String get rtBlocked => 'Intervention requise';

  @override
  String get rtError => 'Erreur';

  @override
  String get rtDraining => 'Finalisation';

  @override
  String get healthLastOk => 'Dernière connexion réussie';

  @override
  String get healthLocal => 'Cet appareil';

  @override
  String get plgDraining =>
      'Nouveaux appels bloqués ; en attente de la fin de la lecture ou des tâches';

  @override
  String plgDependencyBlocked(String name) {
    return 'La dépendance « $name » est désactivée ou indisponible';
  }

  @override
  String get plgNoInstanceAdded => 'Aucune connexion ajoutée';

  @override
  String get plgAllInstancesDisabled =>
      'Toutes les connexions sont désactivées';

  @override
  String get plgInstanceFailing => 'Une connexion a échoué';

  @override
  String get plgSomeInstancesBlocked =>
      'Certaines connexions nécessitent une intervention';

  @override
  String get plgNfoInstance => 'Règles des fichiers voisins';

  @override
  String get plgNoTmdb => 'Cette version n’inclut pas les réglages TMDB';

  @override
  String get plgTmdbInstance => 'Réglages TMDB';

  @override
  String get plgTmdbNoToken => 'Aucun jeton d’accès configuré';

  @override
  String get plgNoFfmpeg =>
      'Cette plateforme ou cette version n’inclut pas le traitement multimédia FFmpeg';

  @override
  String get plgFfmpegInstance => 'Traitement sur l’appareil';

  @override
  String get plgModelNotConfigured => 'Aucun modèle ou aucune clé configurés';

  @override
  String get plgNoSources =>
      'Cette version n’inclut pas les sources multimédias';

  @override
  String get plgNoAsr => 'Cette version n’inclut pas la reconnaissance vocale';

  @override
  String plgModelDetail(String model) {
    return 'Modèle $model';
  }

  @override
  String get plgLocalAsrUnavailable =>
      'Le moteur de reconnaissance local n’est pas disponible';

  @override
  String get errTmdbTokenRequired =>
      'Configurez un jeton d’accès en lecture TMDB';

  @override
  String get errQueryCancelled => 'La requête a été annulée';

  @override
  String get errTmdbResponseTooLarge =>
      'La réponse de TMDB est trop volumineuse';

  @override
  String get errTmdbAuth =>
      'Échec de l’authentification TMDB. Mettez à jour le jeton';

  @override
  String get errTmdbNotFound => 'L’élément n’existe pas sur TMDB';

  @override
  String get errTmdbRateLimited =>
      'Trop de requêtes TMDB. Réessayez plus tard.';

  @override
  String get errTmdbUnavailable => 'TMDB est temporairement indisponible';

  @override
  String get errTmdbRequestFailed => 'La requête TMDB a échoué';

  @override
  String get errTmdbInvalidResponse => 'Format de réponse TMDB non valide';

  @override
  String get errTmdbUnreachable =>
      'Impossible de se connecter à TMDB. Vérifiez le réseau';

  @override
  String get errTmdbNoAttachments =>
      'TMDB ne lit pas les fichiers associés de la source';

  @override
  String get errTmdbInvalidIds =>
      'ID TMDB ou numéro de saison/épisode non valide';

  @override
  String get errIdentifySeriesFirst =>
      'Identifiez d’abord la série, puis choisissez la saison et l’épisode';

  @override
  String get errTmdbRefRequired => 'Les détails nécessitent une référence TMDB';

  @override
  String get errTmdbInvalidIdentity =>
      'Identité ou titre de l’élément TMDB non valide';

  @override
  String get errBangumiResponseTooLarge =>
      'La réponse de Bangumi est trop volumineuse';

  @override
  String get errBangumiAuth => 'Bangumi a refusé la requête';

  @override
  String get errBangumiNotFound => 'L’élément n’existe pas sur Bangumi';

  @override
  String get errBangumiRateLimited =>
      'Trop de requêtes vers Bangumi. Réessayez plus tard.';

  @override
  String get errBangumiUnavailable => 'Bangumi est temporairement indisponible';

  @override
  String get errBangumiRequestFailed => 'La requête Bangumi a échoué';

  @override
  String get errBangumiInvalidResponse =>
      'Format de réponse Bangumi non valide';

  @override
  String get errBangumiUnreachable =>
      'Impossible de se connecter à Bangumi. Vérifiez le réseau';

  @override
  String get errBangumiNoAttachments =>
      'Bangumi ne lit pas les fichiers associés de la source';

  @override
  String get errBangumiInvalidIds =>
      'ID Bangumi ou numéro de saison/épisode non valide';

  @override
  String get errBangumiRefRequired =>
      'Les détails nécessitent une référence Bangumi';

  @override
  String get errBangumiInvalidIdentity =>
      'Identité ou titre de l’élément Bangumi non valide';

  @override
  String get errNfoRefRequired =>
      'Les détails NFO nécessitent une référence au fichier associé';

  @override
  String get errNfoParse => 'Impossible d’analyser le fichier NFO';

  @override
  String get errNfoTooLarge => 'Le fichier NFO dépasse 1 Mio';

  @override
  String get errNfoDtd =>
      'Les déclarations DTD et d’entités ne sont pas autorisées dans les fichiers NFO';

  @override
  String get errNfoTooManyNodes => 'Le fichier NFO contient trop de nœuds';

  @override
  String get errNfoTooDeep =>
      'Le fichier NFO contient trop de niveaux d’imbrication';

  @override
  String get errNfoType => 'Type d’élément NFO non pris en charge';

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
  String get errBackgroundIdentify =>
      'Échec de l’identification en arrière-plan';

  @override
  String get errQueryStale => 'La requête a expiré ou a été annulée';

  @override
  String get errTmdbConfigChanged => 'Les réglages TMDB ont changé';

  @override
  String get errRequeryCandidates => 'Relancez la recherche de candidats';

  @override
  String get errChooseEpisodeFirst =>
      'Choisissez d’abord une saison et un épisode précis';

  @override
  String get errCandidateNotThisQuery =>
      'Le candidat n’appartient pas à cette requête';

  @override
  String get errDetailIdentityMismatch =>
      'L’identité des détails ne correspond pas';

  @override
  String get errReloadCandidates => 'Rechargez les candidats';

  @override
  String get errInvalidLocalCandidate => 'Candidat local non valide';

  @override
  String get errChooseSeriesFirst => 'Choisissez d’abord une série';

  @override
  String get errConfirmMatchFirst => 'Confirmez d’abord la correspondance';

  @override
  String get errCatalogTooLarge =>
      'Le catalogue est trop volumineux. Réduisez le périmètre des métadonnées';

  @override
  String get errCursorStuck => 'Le curseur de pagination n’a pas avancé';

  @override
  String get errEpisodeSeasonMissing => 'La saison de l’épisode n’existe pas';

  @override
  String get errSourceConfigChanged => 'La configuration de la source a changé';

  @override
  String get errInvalidYear => 'Année non valide';

  @override
  String get catSourceBrowse => 'Parcourir les dossiers';

  @override
  String get catSourceBrowseDesc =>
      'Liste les dossiers et fichiers de cette source';

  @override
  String get catSourceResolve => 'Lire';

  @override
  String get catSourceResolveDesc =>
      'Transmet l’élément sélectionné au lecteur, strictement lié à son instance';

  @override
  String get catSourceAttachments => 'Lire les fichiers associés';

  @override
  String get catSourceAttachmentsDesc =>
      'Lit les petits fichiers tels que les NFO et les sous-titres externes (taille limitée)';

  @override
  String get catSearchMedia => 'Rechercher des médias';

  @override
  String get catSearchMediaDesc =>
      'Recherche des films et des séries sur le serveur';

  @override
  String get catMetadataLookup => 'Métadonnées';

  @override
  String get catMetadataLookupDesc =>
      'Lit les métadonnées organisées par le serveur multimédia';

  @override
  String get catSourceWrite => 'Écrire de nouveaux fichiers';

  @override
  String get catSourceWriteDesc =>
      'Enregistre les extraits créés dans l’application et les téléchargements externes comme nouveaux fichiers dans un dossier de la source ; n’écrase jamais les fichiers existants et demande une confirmation à chaque fois';

  @override
  String get catSummaryLocal => 'Dossiers de cet appareil ou montés';

  @override
  String get catSummarySmb => 'Partages Windows et partages SMB de NAS';

  @override
  String get catSummaryWebdav => 'Stockages cloud WebDAV ou dossiers NAS';

  @override
  String get catSummaryFtp => 'Dossiers d’un serveur FTP';

  @override
  String get catSummarySftp => 'Dossiers d’un serveur via SSH';

  @override
  String get catSummaryS3 => 'Buckets de stockage objet compatibles S3';

  @override
  String get catSummaryPlex => 'Serveur multimédia Plex';

  @override
  String get catSummaryJellyfin => 'Serveur multimédia Jellyfin';

  @override
  String get catSummaryEmby => 'Serveur multimédia Emby';

  @override
  String get catSummaryDlna => 'Serveurs multimédias DLNA du réseau local';

  @override
  String get catDataLocal => 'Lit uniquement les dossiers que vous autorisez.';

  @override
  String get catDataRemote =>
      'L’application se connecte depuis cet appareil au serveur que vous avez configuré ; les noms de fichiers et de dossiers apparaissent dans les conversations avec l’IA (uniquement si son utilisation est autorisée).';

  @override
  String get catNfoName => 'Métadonnées NFO';

  @override
  String get catNfoSummary =>
      'Lit les fichiers .nfo stockés à côté de vos vidéos';

  @override
  String get catNfoToggle =>
      'Vous pouvez effacer les informations importées dans « Métadonnées importées ». La recherche automatique n’a pas d’interrupteur séparé.';

  @override
  String get catNfoCap => 'Métadonnées locales';

  @override
  String get catNfoCapDesc =>
      'Associe les informations des films à l’aide des fichiers NFO du même dossier';

  @override
  String get catTmdbSummary =>
      'Recherche des films et des séries sur The Movie Database';

  @override
  String get catTmdbToggle =>
      'Supprimez le jeton d’accès pour ne plus utiliser TMDB. La recherche automatique n’a pas d’interrupteur séparé.';

  @override
  String get catTmdbData =>
      'Les recherches envoient à TMDB le titre et l’année détectés, jamais le contenu des fichiers.';

  @override
  String get catTmdbCap => 'Rechercher des métadonnées';

  @override
  String get catTmdbCapDesc =>
      'Recherche et associe des films et des séries ; l’écriture est effectuée par l’application';

  @override
  String get catFfmpegName => 'Traitement multimédia FFmpeg';

  @override
  String get catFfmpegSummary =>
      'Captures, analyse, transcodage et extraction audio';

  @override
  String get catFfmpegData =>
      'Traite les médias sur cet appareil ; les fichiers produits sont conservés dans le dossier de l’application.';

  @override
  String get catProbe => 'Analyser';

  @override
  String get catProbeDesc => 'Lit la durée, les codecs et les pistes';

  @override
  String get catTranscode => 'Transcoder';

  @override
  String get catTranscodeDesc =>
      'Transcode vers un nouveau fichier selon un préréglage';

  @override
  String get dvHdr10LossWarning =>
      'Exportation HDR10 uniquement. Les métadonnées Dolby Vision et la couche d’amélioration ont été retirées. Les détails FEL sont perdus.';

  @override
  String get catDetectSkips => 'Détecter les génériques de début et de fin';

  @override
  String get catDetectSkipsDesc =>
      'Compare localement l’audio de la saison et corrige les intervalles à passer';

  @override
  String get skipIntro => 'Passer l’intro';

  @override
  String get skipOutro => 'Passer le générique de fin';

  @override
  String get skipAdjust => 'Ajuster l’intervalle à passer';

  @override
  String get skipStartHere => 'Définir le début à la position actuelle';

  @override
  String get skipEndHere => 'Définir la fin à la position actuelle';

  @override
  String get skipDismiss => 'Masquer pour cette lecture';

  @override
  String get catExtractSubtitle => 'Extraire les sous-titres';

  @override
  String get catExtractSubtitleDesc =>
      'Exporte les pistes de sous-titres intégrées, texte ou bitmap';

  @override
  String get catExtractAudio => 'Extraire l’audio';

  @override
  String get catExtractAudioDesc =>
      'Exporte une piste audio pour la reconnaissance ou l’enregistrement';

  @override
  String get catSnapshot => 'Capture d’image';

  @override
  String get catSnapshotDesc => 'Capture l’image à un moment donné';

  @override
  String get catAsrName => 'Reconnaissance vocale';

  @override
  String get catAsrSummary =>
      'Génère des sous-titres et des transcriptions dans la langue d’origine des vidéos';

  @override
  String get catAsrCapDesc =>
      'Génère des sous-titres/transcriptions dans la langue d’origine ; pas de traduction';

  @override
  String get catLlmName => 'Modèle de conversation';

  @override
  String get catLlmSummary =>
      'Fournit le grand modèle de langage de l’assistant IA';

  @override
  String get catLlmToggle =>
      'Configurez ou effacez le modèle dans « Chat avec l’IA et saisie vocale » ; il ne crée jamais d’outils de raisonnement qui s’appellent eux-mêmes.';

  @override
  String get catLlmData =>
      'Le contenu des conversations, les résumés de pages et les résultats des outils sont envoyés au service de modèle configuré, ce qui peut entraîner des frais.';

  @override
  String get catLlmCap => 'Raisonnement conversationnel';

  @override
  String get catLlmCapDesc =>
      'Génère les réponses et les appels d’outils de l’assistant IA';

  @override
  String get catCategorySource => 'Sources multimédias';

  @override
  String get catCategoryMetadata => 'Métadonnées';

  @override
  String get catCategoryMediaProcessing => 'Traitement des médias';

  @override
  String get catCategorySpeech => 'Reconnaissance des sous-titres';

  @override
  String get catLocationNetwork => 'Stockage réseau';

  @override
  String get catLocationSelfHosted => 'Service auto-hébergé';

  @override
  String get catLocationCloudApi => 'API cloud';

  @override
  String get webSearchPresetName => 'Recherche sur le Web';

  @override
  String get webSearchCloudHint =>
      'Utilisez la recherche sur le Web d’OpenPlayX sans clé API. Les limites d’utilisation de la plateforme s’appliquent.';

  @override
  String get errAssistantConfig =>
      'Saisissez une URL de base d’API HTTPS valide (http uniquement pour un serveur sur cet appareil, par exemple http://localhost:11434/v1), un modèle et une limite de sortie (128–16384)';

  @override
  String get errExtRootAddress =>
      'Saisissez l’adresse racine du service, par exemple https://bt.example.com';

  @override
  String get errExtHttpsRequired =>
      'Les adresses publiques doivent utiliser HTTPS ; HTTP n’est autorisé que pour les adresses LAN ou locales';

  @override
  String get errExtTokenRequired => 'Veuillez saisir le jeton d’accès';

  @override
  String get errExtTimeout => 'Délai de connexion dépassé';

  @override
  String get errExtUnreachable => 'Impossible de se connecter à cette adresse';

  @override
  String get errExtConnectorKeyMissing =>
      'Aucun jeton d’accès sur cet appareil. Saisissez-en un ici ou autorisez ce Connector à synchroniser les mots de passe.';

  @override
  String get errExtTls => 'Échec de la vérification du certificat TLS';

  @override
  String get errExtTooLarge => 'Le service a renvoyé trop de données';

  @override
  String errExtRejected(String reason) {
    return 'Le service a rejeté la requête : $reason';
  }

  @override
  String errExtError(String code) {
    return 'Le service a renvoyé une erreur ($code)';
  }

  @override
  String get errExtTokenInvalid => 'Jeton d’accès non valide';

  @override
  String get errExtNoMcp =>
      'Cette adresse ne propose pas de point de terminaison MCP';

  @override
  String get errArtworkCancelled => 'Le chargement de l’image a été annulé';

  @override
  String get errArtworkQuota => 'Espace insuffisant dans le cache d’images';

  @override
  String get errArtworkUnauthorized =>
      'L’adresse de l’image n’est pas autorisée';

  @override
  String get errArtworkTypeSize => 'Type ou taille d’image non valide';

  @override
  String get errArtworkEmptyOrLarge => 'L’image est vide ou trop volumineuse';

  @override
  String get errArtworkContentType =>
      'Type de contenu d’image non pris en charge';

  @override
  String get errArtworkDecodeSize => 'L’image décodée est trop grande';

  @override
  String get errArtworkWait => 'Attendez la fin du chargement de l’image';

  @override
  String get errLibraryClosing => 'La bibliothèque est en cours de fermeture';

  @override
  String get errNameRequired => 'Veuillez saisir un nom';

  @override
  String get errSeasonCycle =>
      'La source a renvoyé une relation saison/épisode circulaire';

  @override
  String get errInvalidPagingShort => 'Pagination non valide';

  @override
  String get errTitleRequired => 'Veuillez saisir un titre';

  @override
  String get errScanRunning => 'Une analyse est déjà en cours.';

  @override
  String get errFileSourceMissing => 'La source de fichiers n’existe pas';

  @override
  String get errFileSourceDisabled => 'La source de fichiers est désactivée';

  @override
  String get errSourceScanDisabled =>
      'L’analyse n’est pas activée pour cette source';

  @override
  String get errScanTooLarge =>
      'Le périmètre d’analyse est trop vaste. Réduisez-le';

  @override
  String get errScanBindingChanged =>
      'La connexion ou la source de fichiers a changé. Relancez l’analyse.';

  @override
  String get errSourceIdentityMismatch =>
      'L’identité de la source ne correspond pas';

  @override
  String get errSourceCursorStuck =>
      'Le curseur de pagination de la source n’a pas avancé';

  @override
  String get errScanIncomplete =>
      'L’analyse n’a pas abouti. Vérifiez la source et réessayez';

  @override
  String get aiToolContextGet => 'Lire la page actuelle';

  @override
  String get aiToolSourceList => 'Lister les sources multimédias';

  @override
  String get aiToolSourceBrowse => 'Parcourir le dossier';

  @override
  String get aiToolLibraryQuery => 'Interroger la bibliothèque';

  @override
  String get aiToolMediaGet => 'Afficher les détails du média';

  @override
  String get aiToolNfoRead => 'Lire les métadonnées NFO';

  @override
  String get aiToolSearchMedia => 'Rechercher des médias';

  @override
  String get aiToolProgressQuery => 'Voir la progression de visionnage';

  @override
  String get aiToolPlaybackGet => 'Consulter l’état de la lecture';

  @override
  String get aiToolPlaybackOpen => 'Lancer la lecture';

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
      'Consulter les capacités de traitement des médias';

  @override
  String get aiToolMediaProbe => 'Analyser le média';

  @override
  String get aiToolMediaTranscode => 'Transcoder / extraire un clip';

  @override
  String get aiToolMediaExtractAudio => 'Extraire l’audio';

  @override
  String get aiToolMediaSnapshot => 'Capture d’image';

  @override
  String get aiToolMediaSaveToSource => 'Enregistrer dans la source';

  @override
  String get aiToolTaskGet => 'Consulter la tâche de traitement';

  @override
  String get aiToolTaskList => 'Lister les tâches de traitement';

  @override
  String get aiToolTaskCancel => 'Annuler la tâche de traitement';

  @override
  String get aiToolTaskRetry => 'Relancer la tâche de traitement';

  @override
  String get aiToolSpeechRecognitionStatus =>
      'Consulter l’état de la reconnaissance vocale';

  @override
  String get aiToolSubtitleGenerate => 'Reconnaître les sous-titres';

  @override
  String get aiToolTranscriptGenerate => 'Générer une transcription';

  @override
  String get aiToolSubtitleTaskGet => 'Consulter la tâche de sous-titrage';

  @override
  String get aiToolSubtitleTaskCancel => 'Annuler la tâche de sous-titrage';

  @override
  String get aiToolSubtitleSave => 'Enregistrer les sous-titres';

  @override
  String get aiToolPluginStatus => 'Voir l’état des extensions';

  @override
  String get aiToolMcpTavilyWebSearch => 'Recherche sur le Web';

  @override
  String get aiToolWebFetch => 'Lire la page Web';

  @override
  String get aiArgQuery => 'Requête';

  @override
  String get aiArgUrl => 'URL';

  @override
  String get aiArgRange => 'Plage';

  @override
  String get aiArgEnd => 'fin';

  @override
  String get aiArgWholeMedia => 'média entier';

  @override
  String get aiArgTime => 'Temps';

  @override
  String get aiArgPosition => 'Position';

  @override
  String get aiArgPreset => 'Préréglage';

  @override
  String get aiArgLanguage => 'Langue';

  @override
  String get aiArgFormat => 'Format';

  @override
  String get aiArgSpeed => 'Vitesse';

  @override
  String get aiArgVolume => 'Volume';

  @override
  String get aiArgSwitch => 'Activation';

  @override
  String get aiArgOff => 'désactivé';

  @override
  String get aiArgWait => 'Attente';

  @override
  String get aiToolInput => 'ENTRÉE';

  @override
  String get aiToolOutput => 'SORTIE';

  @override
  String get aiActivityThinking => 'Réflexion';

  @override
  String get aiActivityAnswering => 'Réponse en cours';

  @override
  String get aiActivityRunningDefault => 'En cours';

  @override
  String get aiReasoningStreaming => 'Réflexion…';

  @override
  String get aiReasoningDone => 'Réflexion terminée';

  @override
  String get aiReasoningUnderSecond => 'A réfléchi pendant moins d’une seconde';

  @override
  String get aiStillRunning => 'La tâche se poursuit en arrière-plan.';

  @override
  String get aiStatusQueued => 'en file d’attente';

  @override
  String get aiStatusPreparing => 'préparation';

  @override
  String get aiStatusRunning => 'en cours';

  @override
  String get aiStatusCancelling => 'annulation';

  @override
  String get aiStatusSucceeded => 'réussi';

  @override
  String get aiStatusFailed => 'échec';

  @override
  String get aiStatusCancelled => 'annulé';

  @override
  String get aiStatusInterrupted => 'interrompu';

  @override
  String get aiStageExtracting => 'extraction';

  @override
  String get aiStageUploading => 'envoi';

  @override
  String get aiStageQueued => 'en file d’attente';

  @override
  String get aiStageTranscribing => 'transcription';

  @override
  String get aiStageFormatting => 'mise en forme';

  @override
  String aiArgWaitValue(String seconds) {
    return 'attente ≤ $seconds s';
  }

  @override
  String aiStepPreparing(String name) {
    return 'Préparation de $name…';
  }

  @override
  String aiStepRunning(String name) {
    return 'Exécution de $name…';
  }

  @override
  String aiStepWaiting(String name) {
    return 'Autoriser $name ?';
  }

  @override
  String aiStepFailed(String name) {
    return 'Échec de $name';
  }

  @override
  String aiStepCancelled(String name) {
    return '$name annulé';
  }

  @override
  String aiShowAll(int count) {
    return 'Tout afficher ($count caractères)';
  }

  @override
  String aiActivityPreparingTool(String name) {
    return 'Préparation : $name';
  }

  @override
  String aiActivityTool(String name) {
    return 'En cours : $name';
  }

  @override
  String aiActivityConfirm(String name) {
    return 'En attente de votre confirmation : $name';
  }

  @override
  String aiStepNumber(int step) {
    return 'étape $step';
  }

  @override
  String aiReasoningSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds secondes',
      one: '$seconds seconde',
    );
    return 'A réfléchi pendant $_temp0';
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
  String get cloudJianguoyun => 'Jianguoyun';

  @override
  String get cloud123 => '123 Cloud Drive';

  @override
  String get cloudJianguoyunHelp =>
      'Utilisez votre compte et un mot de passe pour application tierce. Le dossier WebDAV par défaut peut être modifié.';

  @override
  String get cloud123Help =>
      'Vérifiez d’abord que votre compte 123 inclut l’accès WebDAV. Saisissez l’URL exacte et les identifiants fournis par la console officielle ; la disponibilité dépend de votre forfait.';

  @override
  String get cloudPreset => 'Préréglage WebDAV';

  @override
  String get cloudCustom => 'WebDAV personnalisé';

  @override
  String get catSummaryCloudDrive =>
      'Parcourez et lisez les fichiers de votre stockage cloud.';

  @override
  String get cloudSignIn => 'Se connecter avec le navigateur';

  @override
  String get cloudSignInHelp =>
      'Accès en lecture seule. Choisissez le dossier racine ci-dessous. Pour déconnecter complètement OneDrive, retirez aussi cette application des autorisations de votre compte Microsoft.';

  @override
  String get cloudNotConfigured =>
      'La connexion au cloud n’est pas disponible dans cette version. L’éditeur doit configurer une application OAuth.';

  @override
  String get cloudSignInFailed => 'Échec de la connexion au cloud. Réessayez.';

  @override
  String get cloudUnsupportedOnTv =>
      'Ce téléviseur ne permet pas de se connecter à ce service cloud. Utilisez-le sur votre téléphone ou votre ordinateur, ou ajoutez vos fichiers ici via WebDAV ou SMB.';

  @override
  String get cloudNoBrowser =>
      'Aucun navigateur n’est disponible sur cet appareil pour la connexion au cloud. Installez-en un et réessayez, ou ajoutez vos fichiers via WebDAV ou SMB.';

  @override
  String cloudDeviceCodeHint(String url) {
    return 'Scannez le code QR avec votre téléphone ou ouvrez $url, puis saisissez ce code et connectez-vous.';
  }

  @override
  String get cloudCallbackInvalid =>
      'Le rappel d’autorisation n’a pas pu être vérifié.';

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
  String get cloudRoot => 'Dossier racine sélectionné';

  @override
  String get cloudRootHelp =>
      'Ouvrez un dossier pour le sélectionner comme racine. Seuls les fichiers de ce dossier et de ses sous-dossiers seront parcourus et analysés.';

  @override
  String get cloudReauthorize =>
      'L’autorisation a expiré ou a été révoquée. Reconnectez-vous.';

  @override
  String get cloudPersonalOnly =>
      'Seuls les comptes OneDrive personnels sont pris en charge.';

  @override
  String get cloudDisconnect => 'Déconnecter le compte';

  @override
  String get cloudDisconnectHelp =>
      'Supprime cette source, ses entrées dans la médiathèque et la connexion enregistrée sur cet appareil. La lecture en cours s’arrête ; les fichiers de votre espace cloud restent intacts. Retirez aussi cette application des autorisations de votre compte Microsoft ou Dropbox pour révoquer l’accès accordé sur la plateforme.';

  @override
  String get plSwitchToLandscape => 'Passer en mode paysage';

  @override
  String get plSwitchToPortrait => 'Passer en mode portrait';

  @override
  String get followSystemOrientation => 'Suivre l’orientation du système';

  @override
  String get aiUsePlatform => 'Utiliser le service par défaut de la plateforme';

  @override
  String get aiUsePlatformHint =>
      'Aucune URL d’API, aucun modèle ni aucune clé nécessaires.';

  @override
  String get aiPlatformService => 'Service de la plateforme';

  @override
  String get aiPlatformPrivacy =>
      'Les conversations et le contexte des outils sont envoyés à OpenPlayX Cloud. Aucune clé API nécessaire ; soumis aux quotas et aux limites de débit de la plateforme.';

  @override
  String get aiCustomService => 'Utiliser votre propre service d’IA';

  @override
  String get aiCustomServiceHint =>
      'Les conversations et le contexte des outils sont envoyés directement au point de terminaison d’API configuré. L’utilisation est facturée ou limitée par votre fournisseur (ou par les ressources locales avec localhost). Votre clé API reste sur cet appareil.';

  @override
  String get detailVideoFile => 'Fichier vidéo';

  @override
  String get detailNoCatalogInfo =>
      'Aucune information sur le film ou la série pour le moment. Vous pouvez lire cette vidéo directement.';

  @override
  String get detailPlaybackProgress => 'Progression de la lecture';

  @override
  String get detailFiles => 'Fichiers vidéo';

  @override
  String get voiceSettings => 'Transcription vocale';

  @override
  String get voiceSettingsHint =>
      'L’audio est envoyé après l’enregistrement. Arrêtez pour modifier le texte, ou touchez Envoyer pour transcrire et envoyer.';

  @override
  String get voiceSettingsError =>
      'Vérifiez l’adresse de transcription, le modèle et la clé API dans les réglages. La clé doit être enregistrée dans le stockage local sécurisé.';

  @override
  String get voiceStart => 'Démarrer la saisie vocale';

  @override
  String get voiceStop => 'Arrêter et transcrire';

  @override
  String get voiceSend => 'Transcrire et envoyer';

  @override
  String get voiceRecording =>
      'Enregistrement… Cliquez sur Arrêter pour transcrire ou sur Annuler pour supprimer l’enregistrement.';

  @override
  String get voiceTranscribing => 'Transcription…';

  @override
  String get voicePreparing => 'Préparation du micro…';

  @override
  String get voiceUnsupported =>
      'L’enregistrement vocal n’est pas pris en charge sur cette plateforme ou cet appareil.';

  @override
  String get voiceRecorderMissing =>
      'La saisie vocale nécessite la commande parecord. Installez le paquet pulseaudio-utils et réessayez.';

  @override
  String get voicePermission =>
      'Accès au microphone refusé. Autorisez-le dans les réglages du système et réessayez.';

  @override
  String get voiceEmpty => 'Aucune parole n’a été reconnue. Réessayez.';

  @override
  String get voiceTooLarge =>
      'L’enregistrement est trop volumineux. Enregistrez un message plus court.';

  @override
  String get voiceRecordingError =>
      'Impossible d’enregistrer l’audio. Vérifiez votre microphone et réessayez.';

  @override
  String get voiceTranscriptionError =>
      'Échec de la transcription. Vérifiez votre réseau et les réglages de transcription, puis réessayez.';

  @override
  String get sourceCategoryMediaServer => 'Serveurs multimédias';

  @override
  String get sourceCategoryCloud => 'Stockage cloud';

  @override
  String get sourceCategoryLocal => 'Stockage local';

  @override
  String get sourcePickerHelp =>
      'Choisissez une source et un dossier multimédia. L’analyse crée un index sans télécharger les fichiers. Les vidéos apparaissent dans l’accueil à mesure qu’elles sont détectées.';

  @override
  String get sourceChooseMediaFolder => 'Choisir un dossier multimédia';

  @override
  String get sourceAddFolderToLibrary => 'Ajouter le dossier à la bibliothèque';

  @override
  String get sourceConnect => 'Se connecter';

  @override
  String get homeAddSourceHelp =>
      'Ajoutez une source multimédia et vos vidéos s’afficheront ici.';

  @override
  String get addVideo => 'Ajouter des vidéos';

  @override
  String get addAndShowHome => 'Ajouter et afficher dans l’accueil';

  @override
  String get homeScanScope => 'Dossier vidéo ou bibliothèque';

  @override
  String get homeScanScopeHelp =>
      'Les vidéos de ce dossier et de ses sous-dossiers s’affichent dans l’accueil. Si nécessaire, choisissez ensuite un partage, un bucket ou une bibliothèque.';

  @override
  String get homeSavedConnections => 'Connexions enregistrées';

  @override
  String get homeBindingFailed =>
      'La connexion est enregistrée, mais les vidéos n’ont pas été ajoutées à l’accueil. Réessayez ici ou choisissez la connexion enregistrée dans Ajouter des vidéos.';

  @override
  String homeFindingVideos(int count) {
    return 'Recherche de vidéos · $count trouvées';
  }

  @override
  String get homeScanInterrupted =>
      'Analyse interrompue. Les vidéos déjà trouvées sont disponibles.';

  @override
  String get homeNoVideos => 'Aucune vidéo trouvée à cet emplacement.';

  @override
  String get homeAdjustScope => 'Choisir un autre dossier';

  @override
  String get remotePlatformTitle => 'Configuration de la plateforme';

  @override
  String get remotePlatformHint =>
      'Connectez-vous pour charger les nœuds Relay de la plateforme et les services accordés à cet appareil.';

  @override
  String get remotePlatformLogin => 'Se connecter';

  @override
  String get remotePlatformGoogle => 'Continuer avec Google';

  @override
  String get remotePlatformApple => 'Continuer avec Apple';

  @override
  String get remotePlatformSocialEmailRequired =>
      'Autorisez l’accès à votre adresse e-mail et réessayez. Avec Apple, vous pouvez la partager ou la masquer.';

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
      'Configuration de la plateforme en cours d’utilisation';

  @override
  String get remoteCustomActive =>
      'Configuration personnalisée en cours d’utilisation';

  @override
  String get remotePlatformEmail => 'E-mail du compte';

  @override
  String get remotePlatformAutomatic =>
      'Choisi automatiquement par votre Connector';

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
      'Actualisez pour obtenir les derniers réglages de la plateforme. Les réglages précédents sont toujours utilisés.';

  @override
  String remotePlatformRequestFailed(String code) {
    return 'Échec de la requête à la plateforme : $code';
  }

  @override
  String get remotePlatformNodeUnavailable =>
      'En attente du nœud Relay indiqué par votre Connector';

  @override
  String get remoteNodeTest => 'Tester les nœuds';

  @override
  String get remoteNodeTestHint =>
      'Vérifie la connexion TCP/TLS de cet appareil aux nœuds Relay. Vérifiez séparément les services de votre domicile. L’application utilise le nœud choisi par votre Connector.';

  @override
  String get remoteNodeUnreachable => 'Injoignable';

  @override
  String remoteNodeLatency(int ms) {
    return '$ms ms';
  }

  @override
  String get remotePlatformNotLoaded =>
      'Impossible de charger la configuration de la plateforme. Actualisez pour réessayer.';

  @override
  String get remotePlatformRegister => 'Créer un compte sur la plateforme';

  @override
  String get remotePlatformRegisterHint =>
      'Saisissez votre adresse e-mail. Nous vous enverrons un code à 6 chiffres pour terminer l’inscription.';

  @override
  String get remotePlatformSendRegistration =>
      'Envoyer le code de vérification';

  @override
  String get remotePlatformRegistrationSent =>
      'Si cette adresse e-mail peut être utilisée pour l’inscription, un code de vérification a été envoyé. Vérifiez votre boîte de réception et vos courriers indésirables.';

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
  String get remotePlatformConfirmPassword => 'Confirmer le mot de passe';

  @override
  String get remotePlatformCompleteRegistration => 'Créer un compte';

  @override
  String get remotePlatformResendCode => 'Renvoyer le code';

  @override
  String remotePlatformResendCodeIn(int seconds) {
    return 'Renvoi dans $seconds s';
  }

  @override
  String get remotePlatformChangeEmail => 'Changer d’adresse e-mail';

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
  String get remotePlatformInvalidEmail =>
      'Saisissez une adresse e-mail valide.';

  @override
  String get remotePlatformRegistrationFailed =>
      'Impossible de terminer l’inscription. Réessayez.';

  @override
  String get remoteTabCloud => 'Cloud';

  @override
  String get remoteTabLocal => 'Importation locale';

  @override
  String get remoteModeActive => 'Utilisé';

  @override
  String get remoteModeInactive => 'Non utilisé';

  @override
  String get remoteCloudInactiveHint =>
      'L’accès à distance utilise la configuration importée localement. Activez la configuration cloud pour changer.';

  @override
  String get remoteLocalInactiveHint =>
      'L’accès à distance utilise la configuration cloud. Activez l’importation locale pour changer.';

  @override
  String get remoteLocalEmptyHint =>
      'Importez les réglages exportés par Relay pour les utiliser immédiatement pour l’accès à distance.';

  @override
  String get remoteEnableCloud => 'Activer la configuration cloud';

  @override
  String get remoteEnableLocal => 'Activer l’importation locale';

  @override
  String get remoteEnableCloudConfirmTitle =>
      'Passer à la configuration cloud ?';

  @override
  String get remoteEnableCloudConfirmMessage =>
      'Les réglages locaux restent sur cet appareil. Vous pourrez y revenir à tout moment.';

  @override
  String get remoteEnableLocalConfirmTitle => 'Passer à l’importation locale ?';

  @override
  String get remoteEnableLocalConfirmMessage =>
      'Votre compte cloud reste connecté. Vous pourrez y revenir à tout moment.';

  @override
  String get remoteImportReplaceCloudTitle =>
      'Importer et basculer sur cette configuration ?';

  @override
  String get remoteImportReplaceCloudMessage =>
      'L’accès à distance bascule immédiatement sur les réglages importés. Vous pourrez revenir en arrière dans l’onglet Cloud.';

  @override
  String get remoteClearActiveMessage =>
      'Supprime de cet appareil la configuration importée et ses identifiants. L’accès à distance bascule sur la configuration cloud.';

  @override
  String get remoteSwitched => 'Changement effectué.';

  @override
  String get remoteSwitch => 'Basculer';

  @override
  String get tmdbCloudHint =>
      'OpenPlayX interroge TMDB pour vous, sans clé API. Seuls les titres, les années, les ID et la langue sont envoyés.';

  @override
  String get tmdbLocalHint =>
      'Connectez-vous directement à TMDB avec votre propre clé API. La clé reste sur cet appareil.';

  @override
  String get voiceCloudHint =>
      'L’audio est envoyé à OpenAI via OpenPlayX pour être transcrit. Aucune clé API nécessaire.';

  @override
  String get voiceConnectionOk =>
      'Connecté. Le service de transcription a accepté l’audio de test.';

  @override
  String get voiceConnectionTimeout =>
      'Le test de connexion a expiré. Vérifiez l’adresse du service et le réseau, puis réessayez.';

  @override
  String get voiceConnectionTestHint =>
      'Envoie une seconde de silence. N’utilise pas le microphone et n’enregistre pas les modifications.';

  @override
  String get llmModelSettings => 'Modèle de conversation (LLM)';

  @override
  String get whisperModelSettings => 'Modèle Whisper';

  @override
  String get assistantAdvancedSettings => 'Réglages avancés';

  @override
  String get settingsPlayer => 'Lecteur';

  @override
  String get settingsSubtitles => 'Sous-titres';

  @override
  String get connectorSources => 'Depuis Connector';

  @override
  String get connectorSourceDiscovered =>
      'Détecté automatiquement. Connectez-vous pour choisir un dossier.';

  @override
  String get connectorSourceLogin => 'S’identifier et connecter';

  @override
  String get connectorSourceSetup => 'Connecter le service';

  @override
  String get connectorSourceManaged =>
      'Les réglages du service sont gérés par Connector. La connexion et les dossiers restent sur cet appareil.';

  @override
  String get connectorSourceHide => 'Masquer sur cet appareil';

  @override
  String get connectorSourceHideHelp =>
      'La source est masquée dans cette liste. La connexion et les dossiers sont conservés, et le contenu déjà présent dans l’accueil reste disponible. Désactivez la connexion pour ne plus l’utiliser.';

  @override
  String get connectorSourcesHidden => 'Sources masquées';

  @override
  String get connectorSourceRestore => 'Réafficher';

  @override
  String get connectorSourceNoneHidden => 'Aucune source masquée';

  @override
  String get connectorSourceDisabled => 'Service désactivé';

  @override
  String get connectorSourceRemoved => 'Service supprimé';

  @override
  String get connectorSourceSync => 'Synchroniser les sources';

  @override
  String get connectorSourceSyncFailed =>
      'Synchronisation impossible. La dernière liste de sources récupérée est conservée.';

  @override
  String get connectorSourceConnectionSettings => 'Réglages de connexion';

  @override
  String get connectorSourceLoginHelp =>
      'Utilisez le compte du serveur multimédia. Laissez les deux champs vides pour un accès invité, s’il est pris en charge.';

  @override
  String get connectorSourceRemoteOnlyHelp =>
      'Ce service est accessible par connexion à distance et ne bascule pas vers le réseau local.';

  @override
  String get connectorSourcePending => 'Pas encore connecté';

  @override
  String get connectorSourceLan => 'Connexion LAN';

  @override
  String get connectorSourceRemote => 'Connexion à distance';

  @override
  String get connectorSourceLoginDiscover =>
      'Se connecter pour découvrir les sources';

  @override
  String get connectorSourceDetails => 'Détails du service';

  @override
  String get connectorSourceAccount => 'Vérification du compte requise';

  @override
  String get connectorSourceProtocolChanged =>
      'Le type de service a changé. Configurez à nouveau la connexion.';

  @override
  String get connectorSourceNotReady =>
      'Le Connector n’a pas encore indiqué de route.';

  @override
  String get connectorSourceClearLocal =>
      'Effacer la configuration de l’appareil';

  @override
  String get connectorSourceClearLocalHelp =>
      'Efface la connexion et les dossiers de cet appareil, et masque la source. Le Connector continue de partager le service. Réaffichez la source pour la configurer à nouveau.';

  @override
  String get asrPlatform => 'Reconnaissance cloud intégrée';

  @override
  String get asrPlatformHint =>
      'Aucune configuration nécessaire. L’audio est envoyé dans le cloud.';

  @override
  String get asrLocal => 'Modèle sur l’appareil';

  @override
  String get asrLocalHint =>
      'Téléchargez d’abord un modèle. L’audio reste sur cet appareil.';

  @override
  String get asrCustom => 'API personnalisée';

  @override
  String get asrCustomHint =>
      'Connectez votre propre service de reconnaissance vocale via une API compatible OpenAI.';

  @override
  String get asrProtocol => 'Protocole d’API';

  @override
  String get asrGenerateWhole => 'Générer tous les sous-titres';

  @override
  String asrChunkProgress(String done, String total) {
    return '$done segments sur $total traités. Réessayez pour continuer.';
  }

  @override
  String get asrBusyRetry =>
      'Le service est surchargé. Réessayez pour reprendre là où le traitement s’est arrêté.';

  @override
  String get asrPlatformUnavailable =>
      'Limite de reconnaissance en ligne atteinte. Réessayez plus tard ou changez de service.';

  @override
  String get plPictureInPicture => 'Image dans l’image';

  @override
  String get plExitPictureInPicture => 'Quitter l’image dans l’image';

  @override
  String get plPictureInPictureFailed =>
      'Impossible d’activer l’image dans l’image. Réessayez.';

  @override
  String get alignTitle => 'Alignement des sous-titres';

  @override
  String get alignAuto => 'Alignement sur une référence';

  @override
  String get alignManual => 'Décalage manuel';

  @override
  String get alignHistory => 'Historique d’alignement';

  @override
  String get alignIntro =>
      'Choisissez un fichier SRT déjà synchronisé avec cette vidéo et dans la même langue que les dialogues. L’alignement s’effectue sur cet appareil.';

  @override
  String get alignSource => 'Sous-titres actuels';

  @override
  String get alignReference => 'Choisir un SRT de référence';

  @override
  String get alignStart => 'Démarrer l’alignement';

  @override
  String get alignReading => 'Lecture des fichiers de sous-titres…';

  @override
  String get alignMatching =>
      'Comparaison des dialogues et vérification de la synchronisation…';

  @override
  String get alignResult => 'Alignement prêt à être prévisualisé';

  @override
  String get alignReview => 'Alignement à vérifier';

  @override
  String get alignReviewHelp =>
      'Sous-titres inchangés. Vérifiez la version et la langue de la référence, ou réglez le décalage manuellement.';

  @override
  String get alignApply => 'Utiliser la copie alignée';

  @override
  String get alignPreview => 'Aperçu dans le lecteur';

  @override
  String get alignOriginal => 'Revenir à l’original';

  @override
  String get alignApplied => 'Sous-titres alignés appliqués';

  @override
  String get alignPreviewing => 'Aperçu des sous-titres alignés';

  @override
  String get alignRetained => 'Vous pouvez revenir aux sous-titres d’origine.';

  @override
  String get alignCoverage => 'Dialogues correspondants';

  @override
  String get alignError => 'Erreur P95 des points d’ancrage témoins';

  @override
  String get alignScale => 'Échelle temporelle';

  @override
  String get alignOffset => 'Décalage temporel';

  @override
  String get alignInvalid => 'Sous-titres non valides après l’alignement';

  @override
  String get alignEvidence =>
      'Les mesures indiquent la concordance avec la référence, et non une probabilité d’exactitude. Seules les corrections fixes et linéaires sont prises en charge.';

  @override
  String get alignChooseFiles =>
      'Sélectionnez d’abord un fichier de sous-titres SRT local et un autre SRT de référence.';

  @override
  String get alignInsufficient =>
      'Trop peu de répliques distinctes correspondent. Essayez une référence de même langue et de même version.';

  @override
  String get alignReadFailed =>
      'Impossible de lire ou de traiter ces sous-titres. Utilisez des fichiers SRT UTF-8 valides, de 4 Mo et 12 000 répliques au maximum.';

  @override
  String get alignApplyFailed =>
      'Impossible de changer de sous-titres. Vérifiez la piste sélectionnée et réessayez.';

  @override
  String get alignSourceChanged =>
      'Les sous-titres sélectionnés ont changé. Rétablissez-les ou relancez l’alignement.';

  @override
  String get alignDelayHelp =>
      'Une valeur positive affiche les sous-titres plus tard, une valeur négative plus tôt. Le fichier reste inchangé.';

  @override
  String get alignHistoryEmpty =>
      'Aucun alignement n’a été appliqué pendant cette session de lecture.';

  @override
  String get alignHistorySession =>
      'L’historique ne concerne que cette session de lecture. Les copies générées sont conservées dans le stockage de l’application.';

  @override
  String get alignCollapse => 'Réduire et continuer à regarder';

  @override
  String get alignPreviewAnchor => 'Aller à un point de contrôle';

  @override
  String get alignReset => 'Réinitialiser le décalage';

  @override
  String get alignReferenceSaved =>
      'Utiliser les sous-titres enregistrés de la reconnaissance vocale';

  @override
  String get alignTvNoReference =>
      'Aucun sous-titre de référence pour l’instant. Récupérez d’abord un SRT correspondant dans Sous-titres en ligne, ou utilisez Décalage manuel.';

  @override
  String get alignNoSource =>
      'Choisissez des sous-titres SRT externes ou enregistrés à aligner. Les sous-titres intégrés et en image ne sont pas pris en charge ici.';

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
      'Seuls les dossiers activés et sélectionnés sont partagés. Arrêter le partage interrompt la lecture.';

  @override
  String get webPlaybackNoScopes =>
      'Ajoutez un dossier à la bibliothèque et analysez-le avant de le partager.';

  @override
  String get webPlaybackSessions => 'Lecture en cours';

  @override
  String get webPlaybackNoSessions =>
      'Aucun appareil n’est en train de regarder.';

  @override
  String get webPlaybackEndSession =>
      'Arrêter la lecture sur l’appareil distant';

  @override
  String get webPlaybackDirect => 'Lecture directe · Qualité d’origine';

  @override
  String get webPlaybackKeepOpen =>
      'Gardez l’application ouverte. Les formats compatibles varient selon le navigateur.';

  @override
  String get webPlaybackHttpNotice =>
      'À utiliser sur un réseau local de confiance. Le trafic HTTP n’est pas chiffré. Arrêter le service déconnecte tous les appareils.';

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
      'Gauche / droite pour prévisualiser · OK pour s’y rendre · Retour pour annuler';

  @override
  String get tvPreciseHint => 'Haut pour affiner';

  @override
  String get syncTitle => 'Espace partagé';

  @override
  String get syncDescription =>
      'Partagez les préférences, les identités des ressources et l’historique de visionnage. Les identifiants et les autorisations de l’appareil restent locaux.';

  @override
  String get syncEnable => 'Activer la synchronisation de l’espace';

  @override
  String get syncDisable => 'Suspendre la synchronisation';

  @override
  String get syncNow => 'Synchroniser maintenant';

  @override
  String get syncEnabled => 'Synchronisation de l’espace activée';

  @override
  String get syncDisabled => 'Synchronisation de l’espace non activée';

  @override
  String get syncCoverageTitle => 'Éléments synchronisés';

  @override
  String get syncCoverageEntry => 'Éléments synchronisés';

  @override
  String get syncCoverageEntryHint =>
      'Voyez, par type de source, si les connexions, les mots de passe, les catalogues multimédias et l’historique de visionnage sont synchronisés.';

  @override
  String get syncCoverageIntro =>
      'Une fois la synchronisation lancée, l’espace traite les sources multimédias de cet appareil comme indiqué ci-dessous. Les appareils qui rejoignent l’espace reçoivent automatiquement ces sources.';

  @override
  String get syncCoverageSource => 'Source';

  @override
  String get syncCoverageConnection => 'Connexion';

  @override
  String get syncCoverageSecret => 'Mot de passe';

  @override
  String get syncCoverageLibrary => 'Médias et historique';

  @override
  String get syncCoverageNetwork => 'SMB, WebDAV, FTP, SFTP, S3';

  @override
  String get syncCoverageMediaServers => 'Jellyfin, Emby et Plex';

  @override
  String get syncCoverageCloudDrives => 'OneDrive, Dropbox et Google Drive';

  @override
  String get syncCoverageLocal => 'Dossiers locaux, DLNA';

  @override
  String get syncCoverageAuto => 'Automatique';

  @override
  String get syncCoverageEncrypted => 'Chiffré';

  @override
  String get syncCoverageSynced => 'Synchronisé';

  @override
  String get syncCoverageAccountFolder => 'Compte et dossier';

  @override
  String get syncCoverageSignInEach => 'Connexion sur chacun';

  @override
  String get syncCoverageStaysLocal => 'Cet appareil';

  @override
  String get syncCoverageNotSynced => 'Non synchronisé';

  @override
  String get syncCoverageNoteSecrets =>
      'Les mots de passe et les jetons des serveurs multimédias sont synchronisés chiffrés avec la clé de l’espace ; le serveur ne les voit jamais. Les jetons de connexion des stockages cloud sont renouvelés régulièrement : chaque appareil doit donc se connecter lui-même au même compte.';

  @override
  String get syncCoverageNoteWebdav =>
      'WebDAV comprend Jianguoyun et 123 Cloud Drive.';

  @override
  String get syncCoverageNoteHistory =>
      'L’historique de visionnage local existant n’est pas importé automatiquement.';

  @override
  String get syncCoverageNoteJoin =>
      'Lorsque vous rejoignez un espace existant, les sources déjà présentes sur cet appareil n’y sont pas ajoutées et réapparaissent si vous le quittez.';

  @override
  String get syncCoverageNoteDelete =>
      'Supprimer une connexion synchronisée sur un appareil ne la retire que de cet appareil.';

  @override
  String get syncCoverageAccept => 'Accepter et continuer';

  @override
  String syncCatalogProgress(int done, int total) {
    return 'Envoi du catalogue multimédia : $done / $total';
  }

  @override
  String syncFailure(String code) {
    return 'La synchronisation n’a pas pu se terminer ($code). Les données en cache sont conservées.';
  }

  @override
  String get syncMemberPaused =>
      'Le forfait de l’espace a expiré ou a changé ; la synchronisation est suspendue pour vous. Contactez l’administrateur de l’espace.';

  @override
  String get syncSources => 'Sources partagées';

  @override
  String get syncResources => 'Ressources et historique de visionnage';

  @override
  String get syncHistory => 'Historique de visionnage';

  @override
  String get syncHistoryNotSynced =>
      'Ce média n’est pas encore synchronisé ; son historique de visionnage partagé n’est donc pas disponible. Vérifiez sa source et l’état de la synchronisation dans Réglages.';

  @override
  String get syncHistoryEmpty =>
      'Aucun historique de visionnage pour le moment.';

  @override
  String get syncRestore => 'Reprendre à ce point';

  @override
  String get syncRestoreConfirm =>
      'Enregistrer la position actuelle dans l’historique et démarrer une nouvelle session à la position choisie ?';

  @override
  String get syncConflict => 'Un autre appareil a modifié ces données';

  @override
  String get syncConflictDescription =>
      'Votre modification est conservée. Consultez l’état le plus récent avant de choisir la version à garder.';

  @override
  String get syncKeepMine => 'Garder ma modification';

  @override
  String get syncKeepCloud => 'Utiliser la version du cloud';

  @override
  String get syncCandidates => 'Points de reprise hors ligne';

  @override
  String get syncEmpty => 'Aucun élément partagé pour le moment.';

  @override
  String get syncOnlyEpisode =>
      'Choix des sous-titres : cet épisode ou élément uniquement';

  @override
  String get syncWholeSeries => 'Choix des sous-titres : toute la série';

  @override
  String get syncReplace => 'Confirmer le remplacement du contenu';

  @override
  String get syncReplaceConfirm =>
      'Enregistrer une nouvelle identité de ressource pour ce contenu ? L’ancien historique de visionnage restera associé à la ressource d’origine.';

  @override
  String get syncLegacyDatabase =>
      'Cette ancienne bibliothèque nécessite une migration explicite. Ses données ont été préservées ; sauvegardez-les avant la conversion.';

  @override
  String get syncPublicTemplate =>
      'Modèle de source partagée et règles d’analyse';

  @override
  String get syncScanRoots =>
      'Dossiers racines relatifs à analyser (un par ligne)';

  @override
  String get syncScanExclusions => 'Exclusions relatives (une par ligne)';

  @override
  String get syncMediaOverrides => 'Images et métadonnées partagées';

  @override
  String get syncHidden => 'Masquer dans ce compte';

  @override
  String get syncTitleOverride => 'Titre affiché';

  @override
  String get syncOverviewOverride => 'Description';

  @override
  String get syncArtworkKey => 'Chemin de l’affiche TMDB (facultatif)';

  @override
  String get syncDiscardCandidate =>
      'Garder la position du cloud et conserver l’historique';

  @override
  String get syncStateWatched => 'Marquer comme vu';

  @override
  String get syncStateUnwatched => 'Marquer comme non vu';

  @override
  String get syncStateClear => 'Effacer la progression actuelle';

  @override
  String get syncDevice => 'Appareil';

  @override
  String get syncEvent => 'Événement';

  @override
  String get syncCurrent => 'Point de reprise actuel';

  @override
  String get syncRuleSaveFailed =>
      'La règle de sous-titres partagée n’a pas été enregistrée ; ce choix reste local à cette lecture.';

  @override
  String get syncRevoke => 'Révoquer l’accès à la synchronisation';

  @override
  String get syncRevokeConfirm =>
      'Révoquer l’accès de cet appareil à la synchronisation ? Ses données en cache restent locales. La connexion au compte et l’accès Relay sont gérés séparément.';

  @override
  String get syncReactivate => 'Se reconnecter pour rétablir cet appareil';

  @override
  String get syncDevices => 'Appareils synchronisés';

  @override
  String get syncThisDevice => 'Cet appareil';

  @override
  String get syncSpaceTitle => 'Espace partagé';

  @override
  String get syncSpaceDescription =>
      'Partagez vos médias et votre historique de visionnage entre vos appareils.';

  @override
  String get syncSpaceCreating => 'Création de votre espace…';

  @override
  String get syncSpacePreparingDevice =>
      'Préparation de cet appareil pour la synchronisation et l’accès à distance…';

  @override
  String get syncSpaceCreate => 'Créer un espace partagé';

  @override
  String get syncSpaceJoin => 'Rejoindre depuis un nouvel appareil';

  @override
  String get syncSpaceCreateHint =>
      'Aucune adresse e-mail nécessaire. Vous pouvez définir un mot de passe de l’espace. Cet appareil devient administrateur ; ses sources et son historique de visionnage sont transférés dans le nouvel espace.';

  @override
  String get syncSpaceJoinHint =>
      'Sur un appareil déjà dans l’espace, scannez le code QR ou saisissez le code d’association pour approuver la demande. Les sources et l’historique de cet appareil sont masqués pour l’instant et réapparaissent si vous quittez l’espace.';

  @override
  String get syncSpaceRecover => 'Récupérer l’espace';

  @override
  String get syncSpaceEmailRegisterAction => 'S’inscrire';

  @override
  String get syncSpaceEmailLoginAction => 'Se connecter';

  @override
  String get syncSpaceRecoverAction => 'Récupérer';

  @override
  String get syncSpaceJoinAction => 'Rejoindre';

  @override
  String get syncSpaceCreateAction => 'Créer';

  @override
  String get syncSpaceEmailRegisterHint =>
      'Inscrivez-vous avec un code envoyé à votre adresse e-mail, puis connectez-vous.';

  @override
  String get syncSpaceEmailRegister => 'Créer un compte e-mail';

  @override
  String get syncSpaceEmailLoginHint =>
      'Pour les personnes qui ont déjà un compte e-mail.';

  @override
  String get syncSpaceEmailLogin => 'Se connecter par e-mail';

  @override
  String get syncSpaceEmailFooter =>
      'Connectez-vous par e-mail. Vous pouvez définir un mot de passe de l’espace pour déverrouiller les mots de passe de service enregistrés sur de nouveaux appareils.';

  @override
  String get syncSpaceEmailSection => 'Compte e-mail';

  @override
  String get syncSpaceRecoverHint =>
      'Si vous avez associé une adresse e-mail, utilisez-la pour vous connecter. Sinon, saisissez l’ID de l’espace et le mot de passe de l’espace. L’ID figure dans Réglages de l’espace.';

  @override
  String get syncSpaceJoinByDevice => 'Rejoindre depuis un autre appareil';

  @override
  String get syncSpaceJoinExisting => 'Rejoindre un espace existant';

  @override
  String get syncSpaceRecommended => 'Sans e-mail';

  @override
  String get syncSpaceRecoveryKey => 'Clé de récupération';

  @override
  String get syncSpaceRecoveryKeyFormat =>
      'Le format de la clé de récupération est incorrect. Saisissez la clé complète, qui commence par OPX1.';

  @override
  String get syncSpaceRecoveryKeyInvalid =>
      'Cette clé de récupération n’est pas valide. Vérifiez que vous utilisez la clé la plus récente de l’espace.';

  @override
  String get syncSpaceRecoveryWarning =>
      'Conservez cette clé en lieu sûr. Elle peut donner accès à votre espace partagé. Si vous perdez tous vos appareils et cette clé, l’espace ne pourra pas être récupéré.';

  @override
  String get syncSpaceNoKey =>
      'Cet appareil n’a pas de clé de récupération enregistrée. Vous pouvez créer une clé de remplacement.';

  @override
  String get syncSpaceCopyKey => 'Copier la clé';

  @override
  String get syncSpaceSavedKey => 'J’ai enregistré la clé';

  @override
  String get syncSpaceRotateKey => 'Remplacer la clé de récupération';

  @override
  String get syncSpaceRotateWarning =>
      'La clé de récupération précédente cessera de fonctionner. Les appareils associés restent connectés. Enregistrez la clé de remplacement.';

  @override
  String get syncSpaceWaiting =>
      'Demandez à un administrateur d’ouvrir Partage et synchronisation → Ajouter un appareil sur un appareil existant, puis de scanner ou de saisir ce code.';

  @override
  String get syncSpaceExpires =>
      'Valable 5 minutes. Aucune donnée n’est partagée tant qu’un appareil existant n’a pas donné son accord.';

  @override
  String syncSpaceSafetyCode(String code) {
    return 'Code de sécurité $code';
  }

  @override
  String get syncSpaceKeyWaiting =>
      'Sur un appareil qui synchronise déjà les mots de passe, ouvrez Partage et synchronisation → Gestion des appareils → Ajouter un appareil. Scannez ce code QR et autorisez l’accès.';

  @override
  String get syncSpaceKeyMissing =>
      'Les mots de passe ne sont pas encore synchronisés sur cet appareil';

  @override
  String get syncSpaceKeyMissingDescription =>
      'Déverrouillez cet appareil avec le mot de passe de l’espace.';

  @override
  String get syncSpaceGetKey => 'Obtenir depuis un autre appareil';

  @override
  String get syncSpaceApprove => 'Ajouter un appareil';

  @override
  String get syncSpaceVerify =>
      'Vérifiez le nom de l’appareil et le code d’association. Si vous l’autorisez, il pourra accéder à la bibliothèque partagée et aux services multimédias à distance.';

  @override
  String get syncSpaceReject => 'Refuser';

  @override
  String get syncSpaceCode => 'Code d’association';

  @override
  String get syncSpaceScan => 'Scanner le code QR du nouvel appareil';

  @override
  String get syncSpaceCameraFallback =>
      'Appareil photo indisponible ou accès refusé. Revenez en arrière et saisissez le code d’association.';

  @override
  String get syncSpaceRequestFailed =>
      'Vérifiez la connexion, puis la clé ou le code. Si la demande d’association a expiré ou a été refusée, demandez un nouveau code.';

  @override
  String get syncSpaceRetry => 'Obtenir un nouveau code';

  @override
  String get syncSpaceLeave => 'Se déconnecter de cet espace';

  @override
  String get syncSpaceLeaveWarning =>
      'Pour rejoindre à nouveau l’espace, connectez-vous avec l’adresse e-mail associée ou utilisez l’ID de l’espace et le mot de passe de l’espace. La déconnexion met fin à la synchronisation et à l’accès à distance sur cet appareil. Elle supprime ici les sources, l’historique de visionnage et les réglages de l’espace, et rétablit votre contenu local précédent.';

  @override
  String get syncSpaceLinkAccount => 'Associer un compte e-mail';

  @override
  String get syncSpaceAccountLinked => 'Compte e-mail associé';

  @override
  String get syncSpaceAccountDescription =>
      'Associez une adresse e-mail pour accéder à cet espace avec elle.';

  @override
  String get syncSpaceAccountConflict =>
      'Ce compte ou cet espace est déjà associé. Utilisez l’espace existant ; les données d’espaces différents ne sont pas fusionnées automatiquement.';

  @override
  String get remoteSpaceHint =>
      'L’accès à distance est accordé par votre espace. Gérez les appareils et les accès dans Réglages de l’espace.';

  @override
  String get remoteSpaceJoinHint =>
      'Rejoignez un espace dans Réglages pour accéder automatiquement à ses services multimédias distants.';

  @override
  String get userFeedback => 'Commentaires';

  @override
  String get userFeedbackPlaceholder =>
      'Que s’est-il passé ? À quoi vous attendiez-vous ? N’indiquez pas de mots de passe ni d’autres informations sensibles.';

  @override
  String get userFeedbackName => 'Nom (facultatif)';

  @override
  String get userFeedbackEmail => 'E-mail (facultatif)';

  @override
  String get userFeedbackSubmit => 'Envoyer des commentaires';

  @override
  String get userFeedbackSuccess => 'Merci pour vos commentaires !';

  @override
  String get userFeedbackError =>
      'Impossible d’envoyer les commentaires. Réessayez.';

  @override
  String get userFeedbackRequired => 'Veuillez saisir une description.';

  @override
  String get userFeedbackRequiredLabel => ' (obligatoire)';

  @override
  String get userFeedbackUnavailable =>
      'L’envoi de commentaires n’est pas disponible pour le moment. Réessayez plus tard.';

  @override
  String get userFeedbackMessage => 'Description';

  @override
  String get updateCheck => 'Rechercher les mises à jour';

  @override
  String get updateChecking => 'Vérification…';

  @override
  String updateAvailable(String version) {
    return 'Une nouvelle version $version est disponible';
  }

  @override
  String get updateViewRelease => 'Voir la mise à jour';

  @override
  String get updateLater => 'Plus tard';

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
      'Impossible de rechercher les mises à jour. Réessayez.';

  @override
  String get updateOpenFailed => 'Impossible d’ouvrir la page de mise à jour.';

  @override
  String get connectorBindTitle => 'Associer un Connector';

  @override
  String get connectorBindHint =>
      'Générez un code d’association sur la page de Connector, puis scannez-le ou saisissez-le ici.';

  @override
  String connectorBindConfirm(String name, String space, String code) {
    return 'Associer « $name » à cet espace ?\n\nEspace : $space\nCode d’association : $code\n\nLes appareils de cet espace pourront accéder aux services multimédias publiés par ce Connector.';
  }

  @override
  String get connectorBindApprove => 'Vérifier et associer';

  @override
  String get connectorBindScan => 'Scanner le code QR du Connector';

  @override
  String get connectorBindDone =>
      'Association approuvée. Le Connector terminera la connexion automatiquement.';

  @override
  String get connectorBindInvalid =>
      'Saisissez un code d’association Connector valide de 10 caractères ou scannez son code QR.';

  @override
  String get connectorBindExpired =>
      'Ce code d’association a expiré ou a déjà été utilisé. Créez un nouveau code sur le Connector.';

  @override
  String get connectorBindFailed =>
      'Impossible d’associer ce Connector. Vérifiez votre connexion et assurez-vous que cet appareil est administrateur de l’espace.';

  @override
  String get connectorBindAdminRequired =>
      'Scannez le code du Connector sur un appareil administrateur de l’espace.';

  @override
  String get connectorKeyTitle =>
      'Autoriser la synchronisation des mots de passe';

  @override
  String connectorKeyConfirm(String name) {
    return 'Autoriser « $name » à synchroniser les mots de passe des médias ?\n\nL’application chiffre la clé de l’espace pour ce Connector uniquement. Il l’utilise pour partager en toute sécurité les mots de passe de ses services afin que vos appareils puissent se connecter. Il peut aussi déchiffrer les autres mots de passe enregistrés dans l’espace.';
  }

  @override
  String get connectorKeyApprove => 'Autoriser';

  @override
  String get connectorKeyNeedsScan =>
      'Scannez le code QR affiché sur le Connector ou collez le lien d’association copié depuis cette page. Le code d’association de 10 caractères ne suffit pas pour partager la clé de chiffrement.';

  @override
  String get connectorKeyMissing =>
      'Déverrouillez l’espace sur cet appareil, puis réessayez.';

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
      'Un espace peut avoir plusieurs appareils administrateurs. Les administrateurs approuvent les appareils et les associations de Connector ; les membres peuvent synchroniser et lire les médias partagés.';

  @override
  String get syncSpaceOverview => 'Détails de l’espace';

  @override
  String get syncSpaceOverviewHint =>
      'Tout ce qui est associé à cet espace : compte, appareils, Connectors, services et ressources partagées.';

  @override
  String get syncSpaceId => 'ID de l’espace';

  @override
  String get syncSpaceLinkedEmail => 'E-mail associé';

  @override
  String get syncSpaceNoEmail => 'Non associé';

  @override
  String get syncSpaceE2eeKey => 'Clé de bout en bout';

  @override
  String get syncSpaceKeyReady => 'Établie';

  @override
  String get syncSpaceKeyBackedUp =>
      'Établie · récupérable avec la clé de récupération';

  @override
  String get syncSpaceKeyNone => 'Non configurée';

  @override
  String get syncSpaceRecoveryVersion => 'Version de la clé de récupération';

  @override
  String get syncSpaceRoles => 'Rôles';

  @override
  String syncSpaceRoleCounts(int admins, int members) {
    return 'Admins $admins · Membres $members';
  }

  @override
  String get syncSpaceResourceSummary => 'Ressources';

  @override
  String syncSpaceResourceCounts(int sources, int resources) {
    return 'Sources partagées $sources · Ressources $resources';
  }

  @override
  String get syncSpaceConnectors => 'Connectors associés';

  @override
  String get syncSpaceNoConnectors =>
      'Aucun Connector n’est associé à cet espace.';

  @override
  String get syncSpaceServices => 'Services multimédias';

  @override
  String get syncSpaceNoServices => 'Aucun service multimédia pour le moment.';

  @override
  String get syncSpaceStatusEnabled => 'Activé';

  @override
  String get syncSpaceStatusDisabled => 'Désactivé';

  @override
  String get syncSpaceDeviceRevoked => 'Révoqué';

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
  String get syncProgressQueued => 'En attente d’envoi';

  @override
  String get syncProgressQueuedHint => 'Envoi automatique une fois connecté.';

  @override
  String get syncProgressUnmapped => 'En attente de l’enregistrement du média';

  @override
  String get syncProgressUnmappedHint =>
      'Mis en file d’attente automatiquement une fois la ressource enregistrée.';

  @override
  String get syncProgressUploadsFooter =>
      'Progression de lecture uniquement. La progression de l’envoi du catalogue s’affiche en haut.';

  @override
  String get serverEnvironment => 'Environnement du serveur';

  @override
  String get serverProduction => 'Serveur de production';

  @override
  String get serverTest => 'Serveur de test (api-local)';

  @override
  String get serverEnvironmentDescription =>
      'Redémarrez l’application après avoir changé de serveur.';

  @override
  String get serverSwitchTitle => 'Changer de serveur au prochain lancement ?';

  @override
  String get serverSwitchDescription =>
      'Chaque serveur possède ses propres données locales et identifiants. À la première utilisation, le serveur de test est vide. Revenir au serveur de production rétablit vos données. Les fichiers multimédias ne sont pas supprimés. Quittez complètement toutes les fenêtres de l’application, puis rouvrez-la pour appliquer le changement.';

  @override
  String get serverRestartRequired => 'Redémarrage nécessaire';

  @override
  String get serverRestartDescription =>
      'Votre choix est enregistré. Quittez complètement toutes les fenêtres de l’application, puis rouvrez-la. D’ici là, l’application continue d’utiliser le serveur et les données actuels.';

  @override
  String get syncWatchGroup => 'Groupe de visionnage';

  @override
  String get syncWatchGroupDefault => 'Groupe de visionnage par défaut';

  @override
  String get syncWatchGroupIndependent =>
      'Regarder indépendamment (nouveau groupe)';

  @override
  String get syncWatchGroupName => 'Nom du groupe';

  @override
  String get syncWatchGroupHint =>
      'Les appareils d’un même groupe partagent la progression de visionnage. Tous les groupes peuvent regarder les médias partagés.';

  @override
  String get syncWatchGroupChangeHint =>
      'Cet appareil utilisera la progression du nouveau groupe. La progression antérieure et la lecture en cours restent dans l’ancien groupe.';

  @override
  String get syncScanImage => 'Scanner un code QR depuis les photos';

  @override
  String get syncScanImageFailed =>
      'Aucun code QR valide trouvé. Choisissez une capture d’écran d’association récente.';

  @override
  String get spaceManagementTitle => 'Partage et synchronisation';

  @override
  String get spaceHomeHint =>
      'Gérez les médias partagés, les groupes de visionnage et les appareils connectés.';

  @override
  String get spaceFamilyWatching => 'Visionnage en famille';

  @override
  String get spaceViewingGroups => 'Groupes de visionnage';

  @override
  String get spaceDevicesTitle => 'Gestion des appareils';

  @override
  String get spaceMediaConnections => 'Médias et connexions';

  @override
  String get spaceSharedMedia => 'Contenu partagé';

  @override
  String get spaceConnections => 'Accès à distance';

  @override
  String get spaceConnectionDetails => 'Connexion Relay et diagnostic';

  @override
  String get spaceSettingsTitle => 'Réglages de l’espace';

  @override
  String get spaceSyncPreferences => 'Détails de la synchronisation';

  @override
  String get spaceAccountRecovery => 'Gestion du compte';

  @override
  String get spaceThisViewingGroup => 'Groupe de cet appareil';

  @override
  String get spaceSearchResources => 'Rechercher les ressources par nom';

  @override
  String get spaceShowMore => 'Afficher plus';

  @override
  String get subtitleSize => 'Taille des sous-titres';

  @override
  String get subtitleDefaultLanguage => 'Langue des sous-titres par défaut';

  @override
  String get asrOpenAiCompatible => 'Compatible OpenAI';

  @override
  String get errSelectSmbShare => 'Sélectionnez d’abord un partage SMB.';

  @override
  String get errConfigureSmbShare =>
      'Configurez un partage SMB de destination.';

  @override
  String get errTargetFolderIsFile =>
      'Un fichier du même nom existe déjà à l’emplacement du dossier de destination.';

  @override
  String get errPartialDestinationChanged =>
      'La partie déjà transférée du fichier de destination a changé. Relancez le transfert.';

  @override
  String get errInvalidDestinationName =>
      'Nom du fichier de destination non valide.';

  @override
  String get errWriteFolderRelative =>
      'Le dossier doit être relatif à la racine de la source.';

  @override
  String get errTransferTooLarge => 'Le fichier est plus volumineux que prévu.';

  @override
  String get errTransferIncomplete => 'Le transfert du fichier est incomplet.';

  @override
  String get errDestinationNotDirectory =>
      'La destination n’est pas un dossier.';

  @override
  String get errSourceNotWritable =>
      'Impossible d’écrire dans la source de destination.';

  @override
  String get errTransferCancelled => 'Transfert annulé.';

  @override
  String get errTransferSameNameLimit =>
      'Trop de fichiers portent le même nom.';

  @override
  String get syncEventPause => 'En pause';

  @override
  String get syncEventComplete => 'Terminé';

  @override
  String get syncEventExit => 'Lecteur fermé';

  @override
  String get syncEventSeekBefore => 'Avant le déplacement';

  @override
  String get syncEventProgress => 'Progression enregistrée';

  @override
  String get syncEventStart => 'Lecture démarrée';

  @override
  String get syncEventBackground => 'Application en arrière-plan';

  @override
  String get syncEventMarkWatched => 'Marqué comme vu';

  @override
  String get syncEventMarkUnwatched => 'Marqué comme non vu';

  @override
  String get syncEventClear => 'Progression effacée';

  @override
  String get syncEventRestoreBefore =>
      'Avant le rétablissement de la progression';

  @override
  String get syncEventRestore => 'Progression rétablie';

  @override
  String get billingPaymentIssue =>
      'Un problème est survenu lors du paiement de votre renouvellement. Mettez à jour votre moyen de paiement là où vous vous êtes abonné.';

  @override
  String get billingConfirmed => 'Votre abonnement a été mis à jour.';

  @override
  String get billingMemberCount => 'Membres de l’espace';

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
      'Contactez l’administrateur de votre espace pour changer de forfait.';

  @override
  String get billingRelayContactAdmin =>
      'Cet espace a épuisé son trafic Relay. Contactez un administrateur de l’espace ou attendez la prochaine période de facturation.';

  @override
  String get billingMemberLimit =>
      'Cet espace a atteint sa limite de membres. Choisissez un membre existant pour cet appareil ou consultez les forfaits.';

  @override
  String get billingLocalPlayback =>
      'Les membres partagent ce forfait. La lecture locale est toujours disponible.';

  @override
  String get billingFamilyPlans => 'Famille';

  @override
  String get billingContinue => 'Continuer';

  @override
  String get billingConfirmPlan => 'Confirmer le forfait';

  @override
  String billingChannel(String channel) {
    return 'Canal de paiement : $channel';
  }

  @override
  String get billingRenewalTerms =>
      'Facturation mensuelle avec renouvellement automatique. Vérifiez le montant final et la date de renouvellement au moment du paiement.';

  @override
  String get billingChangeTerms =>
      'Au paiement, vérifiez le montant final, les éventuels ajustements au prorata et la date de prise d’effet du changement.';

  @override
  String get billingCancelTerms =>
      'Désactivez le renouvellement automatique là où vous avez souscrit. Votre forfait payant reste actif jusqu’à la fin de la période de facturation, puis les limites du forfait gratuit s’appliquent.';

  @override
  String get billingManageTerms =>
      'Gérez le renouvellement, mettez à jour votre moyen de paiement ou consultez vos factures là où vous vous êtes abonné.';

  @override
  String get billingManageOnOtherDevice =>
      'Gérez votre forfait dans OpenPlayX sur votre téléphone ou votre ordinateur.';

  @override
  String get billingManageAppleTv =>
      'Sur l’Apple TV, ouvrez Réglages, accédez à votre compte et sélectionnez Abonnements.';

  @override
  String get billingTitle => 'Abonnement';

  @override
  String get billingLoginRequired =>
      'Connectez-vous et associez votre compte dans Réglages de l’espace avant tout achat.';

  @override
  String get billingUnavailable =>
      'Les informations d’abonnement ne sont pas disponibles. Réessayez plus tard.';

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
  String get billingReserved => 'Réservé aux sessions actives';

  @override
  String get billingHeld => 'En attente de comptabilisation';

  @override
  String get billingExpiry => 'Fin de la période en cours';

  @override
  String billingNextPlan(String plan, String date) {
    return 'Passage à $plan le $date';
  }

  @override
  String get billingScheduledPlan => 'Prévu';

  @override
  String get billingMonthly => 'par mois';

  @override
  String get billingProcessing => 'En attente de la confirmation de l’achat…';

  @override
  String get billingOriginalChannel =>
      'Gérez cet abonnement là où vous l’avez souscrit.';

  @override
  String get billingStoreUnavailable =>
      'La boutique ou les abonnements ne sont pas disponibles sur cet appareil pour le moment. Réessayez plus tard.';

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
  String get billingPlanRelay30 => 'Relay Léger';

  @override
  String get billingPlanRelay100 => 'Relay Standard';

  @override
  String get billingPlanRelay500 => 'Relay Grande capacité';

  @override
  String get billingRestoreBeforeChange =>
      'Restaurez vos achats avant de modifier cet abonnement.';

  @override
  String get billingPurchaseInProgress =>
      'Un achat est déjà en cours. Terminez-le ou réessayez plus tard.';

  @override
  String get billingQuotaExhausted =>
      'Cet espace a épuisé son trafic Relay. Passez à un forfait supérieur ou attendez la prochaine période de facturation.';

  @override
  String get billingIntro =>
      'Choisissez un forfait pour le partage en famille et la lecture à distance.';

  @override
  String get billingCurrentPlan => 'Forfait actuel';

  @override
  String get billingNoSubscription => 'Aucun abonnement nécessaire';

  @override
  String get billingFreeDescription => 'À vous, même sans abonnement.';

  @override
  String get billingChoosePlan => 'Choisissez votre forfait';

  @override
  String get billingPricePending => 'Prix indisponible';

  @override
  String billingMonthlyTraffic(String amount) {
    return '$amount Go par mois';
  }

  @override
  String billingMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres de la famille',
      one: '$count membre de la famille',
    );
    return '$_temp0';
  }

  @override
  String billingSpeed(String amount) {
    return 'Jusqu’à $amount Mo/s';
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
  String get usageViewPlans => 'Voir les forfaits';

  @override
  String get usageScope =>
      'Seuls les transferts via le Relay officiel sont décomptés de ce quota. Les connexions locales et votre propre Relay sont indépendants.';

  @override
  String get usageNotEnabled =>
      'Le suivi de l’utilisation n’est pas encore disponible. Votre quota restant s’affichera ici une fois le suivi activé.';

  @override
  String get plAudioCdRequired =>
      'Les fichiers CDA renvoient à un CD audio. Ouvrez la piste depuis un lecteur optique sous Windows, avec le disque d’origine inséré.';

  @override
  String get plProtectedAudioUnsupported =>
      'Cet audio est chiffré. La lecture des fichiers Audible/AAX protégés n’est pas prise en charge ; choisissez un fichier audio non chiffré que vous êtes autorisé à utiliser.';

  @override
  String get tvSettingsDescription =>
      'Réglez la lecture, les sous-titres, l’apparence et le partage.\nOuvrez un réglage pour plus d’options.';

  @override
  String get videoCacheTitle => 'Cache vidéo';

  @override
  String get videoCacheDescription =>
      'Stocke sur cet appareil les index vidéo, les vidéos regardées récemment et les segments préchargés. Le cache est conservé lorsque vous quittez ou redémarrez l’application.';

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
  String get videoCacheClearTitle => 'Vider le cache vidéo ?';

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
  String get videoCacheAuto => 'Automatique (recommandé)';

  @override
  String get videoCacheAutoDescription =>
      'S’adapte à l’espace libre de l’appareil. Quand le cache est plein, les données vidéo utilisées le moins récemment sont supprimées automatiquement.';

  @override
  String get videoCacheFree => 'Espace libre sur l’appareil';

  @override
  String get videoCacheActiveLimit => 'Limite appliquée actuellement';

  @override
  String get videoCacheLowSpace =>
      'L’espace de stockage de l’appareil est faible : le cache a été réduit automatiquement.';

  @override
  String get videoCachePaused =>
      'L’espace de stockage de l’appareil est faible : la mise en cache est suspendue. La lecture n’est pas affectée.';

  @override
  String get plInfoDynamicRange => 'Plage dynamique de la source';

  @override
  String get plInfoVideoOutput => 'Sortie d’affichage';

  @override
  String get plInfoRenderer => 'Moteur de rendu vidéo';

  @override
  String aiViewOn(String platform) {
    return 'Voir sur $platform';
  }

  @override
  String aiViewOnPhone(String platform) {
    return 'Voir sur $platform avec votre téléphone';
  }

  @override
  String aiViews(String count) {
    return '$count vues';
  }

  @override
  String get aiInLibrary => 'Dans votre médiathèque';

  @override
  String get aiJustOpened => 'Ouvert à l’instant';

  @override
  String get aiDownload => 'Télécharger';

  @override
  String aiDownloadFrom(String platform) {
    return 'Depuis $platform';
  }

  @override
  String get aiDownloadQuality => 'Qualité';

  @override
  String get aiDownloadRecommended =>
      'Recommandée, convient à la plupart des écrans';

  @override
  String get aiDownloadSharper => 'Image plus nette, fichier plus lourd';

  @override
  String get aiDownloadSmall => 'Fichier léger';

  @override
  String get aiDownloadSmallest => 'Fichier le plus léger';

  @override
  String get aiDownloadNoRoom =>
      'Trop volumineux pour le service de téléchargement';

  @override
  String get aiDownloadSubtitles => 'Sous-titres';

  @override
  String get aiDownloadNoSubtitles => 'Aucun';

  @override
  String get aiDownloadSaveTo => 'Enregistré dans';

  @override
  String aiDownloadInSource(String source) {
    return 'Source « $source »';
  }

  @override
  String get aiDownloadServiceDecides =>
      'Choisi par le service de téléchargement';

  @override
  String get aiDownloadAfterwards => 'Une fois terminé';

  @override
  String get aiDownloadPlaysAfterwards => 'Lecture possible ici';

  @override
  String get aiDownloadPlaysIfReachable =>
      'Lecture possible dès que l’app accède au fichier';

  @override
  String get aiDownloadNote =>
      'Le service de téléchargement récupère et conserve le fichier de son côté, sans occuper d’espace sur cet appareil.';

  @override
  String get aiDownloadStart => 'Confier au service';

  @override
  String aiDownloadStartSize(String size) {
    return 'Confier au service · environ $size';
  }

  @override
  String get aiDownloadTv => 'Confier au service et regarder sur la télé';

  @override
  String aiDownloadRequest(String title) {
    return 'Télécharger « $title »';
  }

  @override
  String aiDownloadRequestQuality(String title, String quality) {
    return 'Télécharger « $title » en $quality';
  }

  @override
  String get aiDownloadHandedOver =>
      'C’est confié au service de téléchargement.';

  @override
  String get aiDownloadQueued => 'En attente auprès du service';

  @override
  String get aiDownloadRunning => 'Le service télécharge';

  @override
  String aiDownloadRunningPercent(String percent) {
    return 'Le service télécharge : $percent';
  }

  @override
  String get aiDownloadFinishing => 'Presque terminé, assemblage du fichier';

  @override
  String aiDownloadSince(String time) {
    return 'Commencé : $time';
  }

  @override
  String get aiDownloadKeepsGoing =>
      'Le téléchargement se poursuit côté service, même si vous fermez l’app.';

  @override
  String get aiDownloadCancel => 'Annuler le téléchargement';

  @override
  String get aiDownloadCannotCancel =>
      'Pour l’arrêter, passez par le service de téléchargement.';

  @override
  String get aiDownloadUnreachable =>
      'Le service de téléchargement ne répond pas. L’app réessaiera sous peu.';

  @override
  String get aiDownloadSearching => 'Téléchargé, recherche du fichier';

  @override
  String get aiDownloadReady => 'Prêt à être lu';

  @override
  String get aiDownloadMissing => 'Téléchargé, mais pas encore lisible ici';

  @override
  String get aiDownloadMissingHelp =>
      'Le fichier se trouve côté service et dans aucune de vos sources. Ajoutez son dossier comme source pour le lire ici.';

  @override
  String get aiDownloadMissingTvHelp =>
      'Le fichier se trouve côté service et dans aucune de vos sources. Ajoutez son dossier comme source dans OpenPlayX sur un téléphone ou un ordinateur.';

  @override
  String get aiDownloadAddSource => 'Ajouter une source';

  @override
  String get aiDownloadSearchAgain => 'Chercher à nouveau';

  @override
  String get aiDownloadFailed => 'Échec du téléchargement';

  @override
  String aiDownloadFailedHelp(String platform) {
    return 'Le service n’a pas pu récupérer la vidéo sur $platform. Vous pouvez réessayer plus tard.';
  }

  @override
  String get aiDownloadNoSpace => 'Le service manque d’espace';

  @override
  String get aiDownloadNoSpaceHelp =>
      'Choisissez une qualité plus légère ou libérez de l’espace côté service.';

  @override
  String aiDownloadUseQuality(String quality, String size) {
    return 'Passer en $quality · environ $size';
  }

  @override
  String get aiDownloadOtherQuality => 'Autre qualité';

  @override
  String get aiDownloadCancelled => 'Annulé';

  @override
  String get aiDownloadCancelledHelp =>
      'Le service de téléchargement l’a arrêté.';

  @override
  String get aiDownloadInterrupted => 'Interrompu';

  @override
  String get aiDownloadInterruptedHelp =>
      'Le service a redémarré ou supprimé cette tâche. Relancez le téléchargement.';

  @override
  String get aiDownloadAgain => 'Relancer le téléchargement';

  @override
  String get aiDownloadLive =>
      'Le service ne peut pas télécharger les directs.';

  @override
  String get aiDownloadPlaylist =>
      'C’est une playlist. Choisissez l’une de ses vidéos.';

  @override
  String get aiDownloadTooLong =>
      'La vidéo dépasse la durée autorisée par le service.';

  @override
  String get aiDownloadTooLarge =>
      'Le fichier dépasse la taille autorisée par le service.';

  @override
  String get aiDownloadUnsupported =>
      'Le service ne prend pas en charge cette vidéo.';

  @override
  String get aiDownloadBusy =>
      'Le service est complet. Réessayez quand un téléchargement sera terminé.';

  @override
  String get aiDownloadServiceGone =>
      'Ce service de téléchargement n’est plus connecté.';

  @override
  String get aiDownloadNoService =>
      'Aucun service de téléchargement disponible';

  @override
  String get aiDownloadNoServiceHelp =>
      'Connectez-en un pour télécharger des vidéos à distance.';

  @override
  String get aiDownloadNoServiceTvHelp =>
      'Connectez-en un dans OpenPlayX sur un téléphone ou un ordinateur pour télécharger des vidéos et les regarder sur la télé.';

  @override
  String get aiDownloadConnect => 'Connecter';

  @override
  String get aiDownloadNeedsAuth =>
      'Le service de téléchargement demande une autorisation';

  @override
  String get aiDownloadNeedsAuthHelp =>
      'Autorisez-le, puis relancez le téléchargement.';

  @override
  String get aiDownloadAuthorize => 'Autoriser';

  @override
  String get aiDownloadServiceOffline =>
      'Service de téléchargement injoignable';

  @override
  String get aiDownloadServiceOfflineHelp =>
      'Il est peut-être éteint, ou cet appareil n’est pas sur son réseau.';

  @override
  String get aiDownloadTasks => 'Téléchargements à distance';

  @override
  String get aiDownloadTasksEmpty =>
      'Aucun téléchargement à distance pour le moment';

  @override
  String get aiDownloadTasksActive => 'En cours';

  @override
  String get aiDownloadTasksEnded => 'Terminés';

  @override
  String get aiResultPages => 'Sources';

  @override
  String get aiResultFiles => 'Fichiers dans vos sources';

  @override
  String get aiResultVideos => 'Vidéos en ligne';

  @override
  String aiSourceNoAnswer(String source) {
    return '« $source » n’a pas répondu. Certains résultats peuvent manquer.';
  }

  @override
  String get aiRetrySource => 'Réessayer cette source';

  @override
  String get aiWebQuotaReached =>
      'Les recherches web du jour sont épuisées. Vous pourrez en refaire demain.';

  @override
  String get aiTryAnother => 'Essayez autrement :';

  @override
  String get aiSuggestWeb => 'Trouve quelques courts métrages libres en ligne';

  @override
  String aiVersionProgress(int position, int duration) {
    return '$position min vues sur $duration';
  }

  @override
  String aiToolCallsSummary(int count) {
    return 'Appels d’outils · $count';
  }

  @override
  String get aiReasoningDetails => 'Raisonnement';

  @override
  String get deviceEnrollmentTitle => 'Configurer cet appareil';

  @override
  String deviceEnrollmentCount(int used, int limit) {
    return 'Appareils : $used/$limit';
  }

  @override
  String get deviceEnrollmentFull =>
      'Vous avez atteint votre limite d’appareils. Sélectionnez un appareil à déconnecter et à remplacer par celui-ci.';

  @override
  String get deviceEnrollmentAvailable =>
      'Vous pouvez continuer sur cet appareil, ou sélectionner un ancien appareil à remplacer.';

  @override
  String get deviceEnrollmentReplace =>
      'Remplacer l’appareil sélectionné et continuer';

  @override
  String get deviceEnrollmentContinue => 'Continuer sur cet appareil';

  @override
  String get deviceEnrollmentConfirm =>
      'L’appareil sélectionné sera déconnecté et perdra son accès. Son historique de visionnage est conservé et cet appareil utilisera son groupe de visionnage.';

  @override
  String get deviceEnrollmentAuthRequired =>
      'Reconnectez-vous avec un compte administrateur de l’espace pour gérer les appareils.';

  @override
  String get deviceEnrollmentRefresh => 'Actualiser les appareils';

  @override
  String get spaceAutomaticSync => 'La synchronisation automatique est activée';

  @override
  String get spaceAutomaticSyncHint =>
      'Les modifications sont synchronisées automatiquement en arrière-plan.';

  @override
  String get spaceSyncWaiting => 'En attente de synchronisation';

  @override
  String get spaceSyncWorking => 'Synchronisation en cours';

  @override
  String get pairingDeviceHeading => 'Ajouter un appareil de lecture';

  @override
  String get pairingDevicePrepare =>
      'Sur le nouvel appareil, choisissez Rejoindre un espace existant et laissez le code QR affiché à l’écran.';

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
      'Vérifiez le nom du Connector avant de confirmer. Cet espace pourra ensuite accéder aux services multimédias qu’il publie.';

  @override
  String get pairingPrepare => 'Préparez l’autre appareil';

  @override
  String get pairingConfirm => 'Vérifier avant de confirmer';

  @override
  String get pairingManual => 'Saisir plutôt un code d’association';

  @override
  String get pairingCodeHint =>
      'Saisissez le code à 10 caractères affiché sur l’autre appareil ou collez son lien d’association. L’autre appareil indique la durée de validité du code ; s’il expire, générez-y un nouveau code.';

  @override
  String get pairingReview => 'Suivant : vérifier les informations';

  @override
  String get pairingScanHint =>
      'Scannez le code QR affiché sur l’autre appareil. Vous pourrez vérifier les informations avant l’ajout.';

  @override
  String get billingPrivacyPolicy => 'Politique de confidentialité';

  @override
  String get billingTermsOfUse => 'Conditions d’utilisation';

  @override
  String get accountDeleteTitle => 'Supprimer le compte';

  @override
  String get accountDeleteDescription =>
      'Supprime définitivement votre compte et vous déconnecte de tous les appareils.';

  @override
  String get accountDeleteConfirmBody =>
      'Votre compte OpenPlayX sera définitivement supprimé et déconnecté de tous les appareils. Résiliez séparément tout abonnement actif dans l’App Store, sur Google Play ou sur le site Web où vous vous êtes abonné.';

  @override
  String get accountDeleteConfirmAction => 'Supprimer définitivement';

  @override
  String get accountDeleteSignInAgain =>
      'Pour protéger votre compte, reconnectez-vous à celui-ci. Il sera supprimé juste après la connexion.';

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
      'Facultatif. Au moins 12 caractères. Permet de déverrouiller, sur de nouveaux appareils, les identifiants de service enregistrés pris en charge. Votre mot de passe de l’espace n’est pas envoyé au serveur.';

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
      'La réinitialisation remplace la clé de chiffrement. Les identifiants de service chiffrés enregistrés devront être saisis à nouveau ; la bibliothèque et l’historique de visionnage sont conservés. Vous devrez vous reconnecter au compte e-mail associé.';

  @override
  String get spacePasswordLegacyMissing =>
      'Cet appareil ne possède pas la clé de chiffrement existante. Obtenez l’accès depuis un appareil existant, ou réinitialisez avec le compte e-mail associé et saisissez à nouveau les identifiants de service.';

  @override
  String get spacePasswordFailed =>
      'Vérifiez la connexion et réessayez. Si le mot de passe a été modifié depuis un autre appareil, rouvrez cette page.';

  @override
  String get spacePasswordRemember =>
      'Conservez bien ce mot de passe. Il n’y a pas de clé de récupération séparée. Si aucun appareil ne peut déverrouiller l’espace, un compte e-mail associé permet de réinitialiser le mot de passe, mais les identifiants de service enregistrés devront être saisis à nouveau.';

  @override
  String get spacePasswordSpaceId => 'ID de l’espace';

  @override
  String get spacePasswordRecoverHint =>
      'Si vous avez associé une adresse e-mail, utilisez-la pour vous connecter. Sinon, saisissez l’ID de l’espace et le mot de passe de l’espace. L’ID figure dans Réglages de l’espace.';

  @override
  String get spacePasswordLegacyRecovery => 'Ancienne clé de récupération';

  @override
  String get spacePasswordSkip => 'Pas maintenant';

  @override
  String get spacePasswordSkipHint =>
      'Les nouveaux appareils ont besoin d’un mot de passe ou d’un jeton pour chaque service. Cet appareil peut les mémoriser.';

  @override
  String get extLocalToken => 'Jeton sur cet appareil';

  @override
  String get extLocalTokenHint =>
      'Ce jeton reste sur cet appareil. Vous pouvez utiliser le service sans le mot de passe de l’espace.';

  @override
  String get spacePasswordAnonymousSkipHint =>
      'Sans adresse e-mail associée ni mot de passe de l’espace, la perte de tous les appareils membres rend cet espace irrécupérable. Vous pourrez associer une adresse e-mail plus tard dans Réglages de l’espace.';

  @override
  String get sourceAuthentication => 'Authentification';

  @override
  String get sourceAccountAndPassword => 'Nom d’utilisateur et mot de passe';

  @override
  String sourceReuseSignInTitle(String host) {
    return 'Utiliser la connexion enregistrée pour $host ?';
  }

  @override
  String get sourceReuseSignInHelp =>
      'L’adresse mène à un autre hôte, ou le mode de connexion a changé. S’il s’agit toujours de votre propre serveur, vous pouvez garder la connexion actuelle. En cas de doute, saisissez à nouveau le mot de passe.';

  @override
  String get sourceReuseSignInUse => 'Garder la connexion';

  @override
  String get sourceReuseSignInAgain => 'Saisir le mot de passe';

  @override
  String get errPasswordForNewAddress =>
      'Aucune connexion enregistrée n’est valable à cette adresse. Saisissez le mot de passe, puis connectez-vous.';

  @override
  String get sourceGuestAccess => 'Accès invité';

  @override
  String get sourceAddressDnsFailed =>
      'Impossible de résoudre ce nom d’hôte. Vérifiez la saisie ou essayez l’adresse IP du serveur.';

  @override
  String get sourceAddressProtocolMismatch =>
      'Cette adresse n’a pas répondu comme le type de source sélectionné. Vérifiez l’adresse et le port.';

  @override
  String get sourceSftpFingerprint => 'Empreinte de clé hôte SSH (facultative)';

  @override
  String get sourceSftpFingerprintInvalid =>
      'Saisissez une empreinte SHA256 de clé hôte au format OpenSSH.';

  @override
  String get sourceSftpFingerprintMismatch =>
      'La clé hôte SSH ne correspond pas à l’empreinte configurée. Vérifiez l’identité du serveur.';

  @override
  String get flowNext => 'Continuer';

  @override
  String get flowDetails => 'En savoir plus';

  @override
  String get flowEmailTitle => 'Quelle est votre adresse e-mail ?';

  @override
  String get flowEmailHint =>
      'Nous vous enverrons un code de vérification par e-mail.';

  @override
  String get flowCodeTitle => 'Consultez vos e-mails';

  @override
  String get flowAccountTitle => 'Choisissez un mot de passe de connexion';

  @override
  String get flowAccountHint =>
      'Au moins 12 caractères, pour vous connecter à votre compte.';

  @override
  String get flowSyncTitle => 'Synchroniser vos mots de passe de service ?';

  @override
  String get flowSyncHint =>
      'Sert à récupérer cet espace et à déverrouiller les identifiants de service enregistrés sur de nouveaux appareils. Il est distinct du mot de passe de connexion de votre compte e-mail.';

  @override
  String get flowEnableSync => 'Activer la synchronisation des mots de passe';

  @override
  String get flowNewTitle => 'Choisissez un mot de passe pour l’espace';

  @override
  String get flowNewHint =>
      'Au moins 12 caractères. Sert à récupérer l’espace sur de nouveaux appareils. Il est distinct du mot de passe de connexion de votre compte e-mail.';

  @override
  String get flowConfirmTitle => 'Saisissez-le encore une fois';

  @override
  String get flowConfirmHint =>
      'Saisissez à nouveau le nouveau mot de passe de l’espace.';

  @override
  String get flowUnlockTitle =>
      'Déverrouiller les mots de passe de service enregistrés';

  @override
  String get flowUnlockHint =>
      'Vous n’aurez à le faire qu’une seule fois sur cet appareil.';

  @override
  String get flowCurrentTitle => 'Saisissez le mot de passe actuel de l’espace';

  @override
  String get flowCurrentHint =>
      'Vérifiez-le, puis choisissez un nouveau mot de passe.';

  @override
  String get flowResetTitle =>
      'Reconfigurer la synchronisation des mots de passe ?';

  @override
  String get flowResetHint =>
      'Vous devrez saisir à nouveau les mots de passe des services. Votre bibliothèque et votre historique de visionnage sont conservés.';

  @override
  String get flowResetContinue => 'Continuer et vérifier le compte';

  @override
  String get flowResetVerify => 'Vérifiez votre compte e-mail';

  @override
  String get flowResetVerifyHint =>
      'Saisissez le mot de passe de connexion de votre compte.';

  @override
  String get flowSpaceIdTitle => 'Saisissez l’ID de l’espace';

  @override
  String get flowSpaceIdHint =>
      'Vous le trouverez dans les réglages de l’espace sur votre appareil d’origine.';

  @override
  String get flowPasswordSaved => 'Synchronisation des mots de passe activée';

  @override
  String get flowPasswordChanged => 'Le mot de passe de l’espace a été modifié';

  @override
  String get flowPasswordReset =>
      'Le mot de passe de l’espace a été réinitialisé';

  @override
  String get flowPasswordUnlocked => 'Cet appareil est déverrouillé';

  @override
  String get flowAnonymousWarning =>
      'Si vous ne définissez pas de mot de passe, conservez un appareil membre de l’espace. Sans adresse e-mail ni mot de passe, la perte de tous les appareils rend cet espace irrécupérable.';

  @override
  String get flowNotNow => 'Plus tard';

  @override
  String flowStep(int current, int total) {
    return 'Étape $current sur $total';
  }

  @override
  String get flowSyncOff => 'Synchronisation des mots de passe désactivée';

  @override
  String get flowSyncOn => 'Synchronisation des mots de passe activée';

  @override
  String get flowDeviceLocked => 'À déverrouiller sur cet appareil';

  @override
  String get spaceHomeIdentity => 'Mon espace';

  @override
  String get spaceHomeDaily => 'Utiliser sur vos appareils';

  @override
  String get spaceHomeManage => 'Gérer votre espace';

  @override
  String get spaceHomeDevicesHint => 'Voir les appareils de cet espace';

  @override
  String get spaceHomeMediaHint =>
      'Choisissez les sources multimédias à partager et parcourez les médias partagés';

  @override
  String get spaceHomeRemoteHint =>
      'Gérez les Connectors du domicile, les services partagés et la consommation Relay';

  @override
  String get spaceHomeAccountHint => 'Gérer l’adresse e-mail et la connexion';

  @override
  String get spaceRemotePurpose =>
      'Accédez aux services de votre domicile à distance';

  @override
  String get spaceRemoteHint =>
      'Associez le Connector de votre domicile, puis utilisez les services qu’il publie.';

  @override
  String get spaceConnectorMeaning =>
      'Connector se connecte aux services de votre domicile';

  @override
  String get spaceConnectorMeaningHint =>
      'Relie à cet espace les services de votre domicile, comme votre NAS.';

  @override
  String get spaceRelayMeaning => 'Relay fournit le chemin à distance';

  @override
  String get spaceRelayMeaningHint =>
      'Transmet les connexions entre l’application et Connector ; le nœud est sélectionné automatiquement.';

  @override
  String get spaceRemoteEmpty => 'Aucun appareil du domicile connecté';

  @override
  String get spaceRemoteEmptyHint =>
      'Suivez les étapes ci-dessous pour installer et associer Connector sur votre ordinateur ou NAS à domicile.';

  @override
  String get spaceDiagramPhone => 'Votre téléphone';

  @override
  String get spaceDiagramForward => 'Transfert à distance';

  @override
  String get spaceDiagramHome => 'À domicile';

  @override
  String get spaceDiagramConnect => 'Connecte les services';

  @override
  String get spaceDiagramServices => 'Services du domicile';

  @override
  String get spaceDiagramAutomatic =>
      'Le nœud Relay est sélectionné automatiquement';

  @override
  String get spaceDiagramAccessible =>
      'Accès à distance : l’application de votre téléphone se connecte via Relay au Connector de votre domicile pour accéder aux fichiers ou utiliser les services de téléchargement. Le nœud Relay est sélectionné automatiquement.';

  @override
  String get spaceDiagramExamples => 'Fichiers / Médias / Téléchargements';

  @override
  String get spaceConnectorDownload => 'Télécharger et installer Connector';

  @override
  String get spaceConnectorDownloadStep =>
      '1. Télécharger et installer Connector';

  @override
  String get spaceConnectorBindStep => '2. Associer à cet espace';

  @override
  String get spaceConnectorDownloadFailed =>
      'Impossible d’ouvrir la page de téléchargement. Réessayez.';

  @override
  String get spaceConnectorAdd => 'Ajouter un Connector';

  @override
  String get spaceAddDeviceHint =>
      'Scannez le code QR affiché sur le nouvel appareil.';

  @override
  String get spaceReviewDevice => 'Vérifier l’appareil';

  @override
  String get spaceDeviceGroupQuestion =>
      'Quel groupe cet appareil doit-il utiliser ?';

  @override
  String get spaceDeviceNewGroup => 'Créer un groupe de visionnage';

  @override
  String get spaceDeviceConfirm => 'Confirmer et ajouter l’appareil';

  @override
  String get spaceDeviceApproved =>
      'Appareil approuvé. Il rejoindra l’espace automatiquement.';

  @override
  String get syncSpaceJoining =>
      'Approbation reçue. Configuration de cet appareil…';

  @override
  String get spacePairingUnavailable =>
      'Cette demande n’est plus disponible. Générez un nouveau code sur le nouvel appareil.';

  @override
  String get spacePairingKeyMismatch =>
      'Le code QR et la demande ne correspondent pas. Générez un nouveau code sur le nouvel appareil.';

  @override
  String get spaceRemoteStatusUnavailable =>
      'Impossible de charger l’état du Connector';

  @override
  String get spaceRemoteNoPublishedServices => 'Aucun service actif';

  @override
  String get spaceRemoteServicesPublished => 'Services du domicile publiés';

  @override
  String get spaceRemotePublishedHint =>
      'Testez un service publié depuis un autre réseau pour vérifier l’accès à distance.';

  @override
  String get spaceRemoteSetupTitle => 'Configurer un Connector';

  @override
  String get spaceRemoteInstallStepHint =>
      'Installez et démarrez Connector sur un appareil qui reste allumé chez vous.';

  @override
  String get spaceRemoteBindStepHint =>
      'Scannez le code QR ou saisissez le code d’association affiché dans Connector.';

  @override
  String get spaceRemotePublishStep => '3. Publier un service';

  @override
  String get spaceRemotePublishStepHint =>
      'Dans le gestionnaire Connector, ajoutez et activez les services que vous souhaitez partager. Actualisez ensuite cette page.';

  @override
  String get spaceRemoteHowItWorks => 'Fonctionnement de l’accès à distance';

  @override
  String get spaceRemoteMediaAccess => 'Accès aux médias';

  @override
  String get spaceRemoteMediaAccessHint =>
      'Lisez vos médias depuis votre bibliothèque comme d’habitude. OpenPlayX utilise une connexion directe lorsqu’elle est disponible et, si nécessaire, Relay pour les sources publiées.';

  @override
  String get spaceRemoteServiceAccess => 'Accès API / MCP';

  @override
  String get spaceRemoteServiceAccessHint =>
      'Ouvrez un service MCP publié dans Réglages → Extensions → Extensions MCP pour vérifier sa connexion.';

  @override
  String get spaceRemoteOtherServices => 'Autres services publiés';

  @override
  String get spaceRemoteConnectorStatus => 'État du Connector';

  @override
  String get spaceRemoteNoRelayReport =>
      'Aucune connexion Relay signalée pour le moment.';

  @override
  String spaceRemoteLastRelayReport(String time) {
    return 'Dernier rapport Relay $time';
  }

  @override
  String get diagTitle => 'Diagnostic';

  @override
  String get diagHealth => 'État du système';

  @override
  String get diagChecking => 'Vérification…';

  @override
  String diagIssues(int count) {
    return 'Éléments nécessitant votre attention : $count';
  }

  @override
  String get diagNoIssues => 'Aucun problème dans les éléments vérifiés';

  @override
  String get diagNoVerifiedIssues => 'En attente de résultats vérifiés';

  @override
  String diagLastChecked(String time) {
    return 'Vérifié $time';
  }

  @override
  String diagLastSync(String time) {
    return 'Dernière tentative de synchronisation : $time';
  }

  @override
  String get diagPlaybackIssue => 'Lecture et accès';

  @override
  String get diagSources => 'Sources multimédias';

  @override
  String get diagSync => 'Synchronisation de l’espace';

  @override
  String get diagPlayerStorage => 'Lecteur et stockage';

  @override
  String get diagExternal => 'IA et services externes';

  @override
  String get diagHealthy => 'Normal';

  @override
  String get diagAttention => 'À surveiller';

  @override
  String get diagUnavailable => 'Indisponible';

  @override
  String get diagUnconfigured => 'Non configuré';

  @override
  String get diagUnknown => 'Inconnu';

  @override
  String get diagRecorded =>
      'D’après l’état le plus récent connu de cet appareil.';

  @override
  String get diagUnchecked => 'L’état actuel n’a pas été vérifié.';

  @override
  String get diagTimeout =>
      'La vérification a expiré. Réessayez ou contrôlez les réglages de connexion.';

  @override
  String get diagCheckFailed =>
      'La vérification n’a pas permis de confirmer une cause.';

  @override
  String get diagAccessDenied =>
      'L’accès a été refusé. Vérifiez les autorisations de la source ou reconnectez-vous.';

  @override
  String get diagFileMissing => 'Le média demandé est introuvable.';

  @override
  String get diagNoRoute =>
      'La route de connexion demandée n’est pas disponible.';

  @override
  String get diagSyncPending =>
      'Cet appareil a des modifications en attente de synchronisation.';

  @override
  String get diagSyncFailed =>
      'La dernière synchronisation a signalé un problème.';

  @override
  String get diagSpaceKey =>
      'Déverrouillez l’espace sur cet appareil pour synchroniser les données protégées.';

  @override
  String get diagProfile =>
      'Le profil Relay n’a pas pu être chargé ou a expiré.';

  @override
  String get diagRelayConfigured =>
      'Une route Relay est configurée. Son accessibilité actuelle n’a pas été vérifiée.';

  @override
  String get diagPaymentIssue =>
      'L’abonnement a signalé un problème de paiement.';

  @override
  String get diagLowDisk =>
      'L’espace de stockage disponible sur l’appareil est faible.';

  @override
  String get diagUnknownDisk =>
      'La lecture est prise en charge. L’espace de stockage disponible ne peut pas être déterminé sur cet appareil.';

  @override
  String get diagUnsupportedPlayer =>
      'Cet appareil n’a pas de moteur de lecture pris en charge.';

  @override
  String get diagFolderReachable =>
      'Le dossier source a pu être lu avec vos droits d’accès actuels.';

  @override
  String diagConfiguredCount(int count) {
    return 'Configurés : $count';
  }

  @override
  String diagPending(int count) {
    return 'Modifications en attente : $count';
  }

  @override
  String diagDisk(String amount) {
    return 'Disponible sur cet appareil : $amount Go';
  }

  @override
  String diagQuota(String amount) {
    return 'Quota Relay restant : $amount Go';
  }

  @override
  String get diagSourceHint =>
      'La vérification des dossiers est disponible pour les sources directes prises en charge. Pour les sources distantes et cloud, le dernier état enregistré est utilisé.';

  @override
  String get diagCheckFolder => 'Vérifier';

  @override
  String get diagRetrySync => 'Relancer la synchronisation';

  @override
  String get diagOpenSettings => 'Ouvrir les réglages associés';

  @override
  String get diagTechnical => 'Détails techniques';

  @override
  String get diagReport => 'Rapport et commentaires';

  @override
  String get diagReportHint =>
      'Prévisualisez, copiez ou joignez un rapport de diagnostic.';

  @override
  String get diagReportPreview => 'Aperçu du rapport';

  @override
  String get diagPrivacy =>
      'Le rapport comprend les résultats des vérifications et leur horodatage. Il exclut les noms de sources, les chemins, les adresses, les identifiants et le contenu multimédia.';

  @override
  String get diagEnvironment =>
      'Inclure les versions de l’application et du système';

  @override
  String get diagSaveReport => 'Enregistrer le rapport JSON';

  @override
  String get diagExportFailed => 'Impossible d’exporter le rapport. Réessayez.';

  @override
  String get diagFeedbackPrivacy =>
      'OpenPlayX envoie votre message et tout rapport sélectionné lorsque vous choisissez Envoyer. N’indiquez pas d’informations privées dans votre message.';

  @override
  String get diagReproSteps =>
      'Étapes pour reproduire le problème (facultatif)';

  @override
  String get diagAttach => 'Joindre un rapport de diagnostic';

  @override
  String diagLastObserved(String time) {
    return 'Dernier rapport Relay : $time';
  }

  @override
  String get diagConnectorReported =>
      'Un Connector a signalé un nœud Relay. Son accessibilité actuelle n’a pas été vérifiée.';

  @override
  String get diagRecheckMedia => 'Vérifier à nouveau ce média';

  @override
  String get diagRetryPlayback => 'Revenir et relancer la lecture';

  @override
  String get diagMediaAccess => 'Accès au fichier';

  @override
  String get diagDirectPath => 'Chemin direct';

  @override
  String get diagRelayPath => 'Chemin Relay';

  @override
  String get diagDecoder => 'Décodage';

  @override
  String get diagFileReachable =>
      'La source a répertorié cet élément ou l’appareil a ouvert le fichier local.';

  @override
  String get diagDirectReachable =>
      'Le point de terminaison direct a répondu avec son identité associée.';

  @override
  String get diagDirectUnavailable =>
      'Impossible de vérifier le point de terminaison direct depuis cet appareil.';

  @override
  String get diagRelayEntryReachable =>
      'Le point d’entrée Relay a passé la vérification TLS. L’accès aux médias doit encore être vérifié.';

  @override
  String get diagRelayEntryUnavailable =>
      'Le point d’entrée Relay n’a pas pu être joint ou vérifié.';

  @override
  String get diagConnectorRecent =>
      'Le Connector a récemment signalé son nœud Relay.';

  @override
  String get diagConnectorStale =>
      'Un Connector n’a pas signalé son nœud Relay récemment. Vérifiez le serveur si la lecture est affectée.';

  @override
  String get diagSyncConflict =>
      'Une modification de la configuration est en conflit avec une autre. Examinez-la dans Synchronisation de l’espace.';

  @override
  String get diagCodecUnverified =>
      'La compatibilité des codecs ne peut être vérifiée qu’en ouvrant le média dans le lecteur.';

  @override
  String get diagCompatibilityTried =>
      'Le lecteur a déjà essayé un second moteur de décodage.';

  @override
  String get diagProtectedMedia =>
      'Ce média nécessite un disque audio ou utilise une protection contre la copie non prise en charge.';

  @override
  String get diagExternalVerified =>
      'Le catalogue de modèles ou la liste d’outils a confirmé la capacité configurée.';

  @override
  String get diagExternalIncompatible =>
      'Le service a répondu, mais son catalogue de modèles ou sa liste d’outils ne correspond pas à la configuration.';

  @override
  String get diagNetworkUnavailable =>
      'La source n’a pas pu être jointe via la connexion actuelle.';

  @override
  String get diagCodecs => 'Codecs détectés';

  @override
  String get diagCodecIdentified =>
      'Ces codecs ont été identifiés à partir des métadonnées du fichier. Le moteur de lecture doit encore vérifier leur décodage.';

  @override
  String get remotePlatformForgotPassword => 'Mot de passe oublié ?';

  @override
  String get remotePlatformForgotPasswordHelp =>
      'La réinitialisation du mot de passe dans l’application n’est pas encore disponible. Si vous avez associé Google ou Apple, connectez-vous avec ce fournisseur. Pour récupérer un espace, vous pouvez aussi le rejoindre depuis un autre appareil ou utiliser le mot de passe de l’espace ou la clé de récupération.';

  @override
  String get remotePlatformEmailAlreadyRegistered =>
      'Cette adresse e-mail est déjà enregistrée. Vous pouvez passer directement à la connexion.';

  @override
  String get remotePlatformSwitchToLogin => 'Passer à la connexion';

  @override
  String get syncFailureUnavailable =>
      'Impossible de joindre le service de synchronisation pour le moment. Vérifiez votre réseau et réessayez. Les données en cache sont conservées sur cet appareil.';

  @override
  String get syncFailureNetwork =>
      'La connexion réseau a échoué pendant la synchronisation. Vérifiez votre réseau et essayez à nouveau.';

  @override
  String get syncFailureStorageFull =>
      'Le stockage de cet espace est plein : les nouvelles modifications ne peuvent pas être synchronisées pour le moment. Elles sont conservées sur cet appareil et seront synchronisées automatiquement dès que possible.';

  @override
  String get syncFailureAuth =>
      'Votre session de synchronisation a expiré ou doit être vérifiée. Reconnectez-vous ou vérifiez à nouveau cet appareil.';

  @override
  String get syncContinueLocal => 'Continuer avec les médias locaux / en cache';

  @override
  String get spaceNotJoinedStatus => 'Aucun espace rejoint';

  @override
  String get pairingApproveAdminRequired =>
      'Seul un administrateur de l’espace peut ajouter des appareils. Approuvez la demande depuis un appareil administrateur ou demandez de l’aide à l’administrateur de votre espace.';

  @override
  String get pairingScanUnsupportedTv =>
      'La lecture de codes QR n’est pas disponible sur les téléviseurs. Saisissez le code d’association manuellement ci-dessous.';

  @override
  String get pairingScanUnsupportedPlatform =>
      'Cette plateforme ne peut pas lire les codes QR. Saisissez le code d’association manuellement ci-dessous.';

  @override
  String get pairingScanErrorPermission =>
      'L’accès à l’appareil photo a été refusé. Autorisez-le dans les réglages du système, choisissez une image contenant un code QR ci-dessous ou revenez en arrière pour saisir le code d’association manuellement.';

  @override
  String get pairingScanErrorUnsupported =>
      'Aucun appareil photo utilisable n’a été détecté sur cet appareil ou ce simulateur. Choisissez une image contenant un code QR ci-dessous ou revenez en arrière pour saisir le code d’association manuellement.';

  @override
  String get pairingScanBackToManual =>
      'Revenir pour saisir le code manuellement';

  @override
  String get syncCoverageSummaryAutoTitle => 'Synchronisé automatiquement';

  @override
  String get syncCoverageSummaryAutoBody =>
      'Partages réseau et serveurs multimédias (Jellyfin, Emby, Plex) : réglages de connexion, identifiants chiffrés, catalogue de la bibliothèque et historique de visionnage au sein du même groupe de visionnage.';

  @override
  String get syncCoverageSummaryReloginTitle =>
      'Reconnexion nécessaire sur chaque appareil';

  @override
  String get syncCoverageSummaryReloginBody =>
      'Pour les stockages cloud, le compte et la configuration des dossiers sont synchronisés, mais l’autorisation de connexion reste propre à chaque appareil.';

  @override
  String get syncCoverageSummaryLocalTitle =>
      'Reste uniquement sur cet appareil';

  @override
  String get syncCoverageSummaryLocalBody =>
      'Les dossiers et fichiers locaux de cet appareil ne sont jamais envoyés ni synchronisés.';

  @override
  String get syncCoverageDetailsTitle =>
      'Tableau de synchronisation complet et détails';

  @override
  String get syncSpaceRolesPending =>
      'En attente de confirmation de la synchronisation';

  @override
  String get spaceRemotePlainIntro =>
      'Accédez à votre bibliothèque multimédia et regardez vos vidéos même loin de chez vous. Suivez les étapes ci-dessous pour connecter votre serveur domestique.';

  @override
  String get spaceRemoteStepDone => 'Terminé';

  @override
  String get spaceRemoteStepPending => 'À faire';

  @override
  String get spaceRemoteBindDoneHint =>
      'Associé à cet espace. Vous pouvez associer un autre Connector si nécessaire.';

  @override
  String get removeSource => 'Retirer la source';

  @override
  String removeSourceTitle(String name) {
    return 'Retirer la source « $name » ?';
  }

  @override
  String get removeSourceWillClearTitle => 'Retiré d’OpenPlayX';

  @override
  String get removeSourceWillKeepTitle => 'Vos fichiers restent intacts';

  @override
  String removeSourceClearConnectionItems(int fileSources) {
    String _temp0 = intl.Intl.pluralLogic(
      fileSources,
      locale: localeName,
      other:
          'Connexion, identifiants et données de bibliothèque de $fileSources dossiers.',
      one: 'Connexion, identifiants et données de bibliothèque d’1 dossier.',
      zero: 'Connexion et identifiants enregistrés.',
    );
    return '$_temp0';
  }

  @override
  String removeSourceActiveWorkNote(int playing, int running) {
    return 'Les lectures ($playing) et tâches ($running) en cours se termineront normalement.';
  }

  @override
  String removeSourceClearFileSourceItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Données et progression de $count éléments.',
      one: 'Données et progression d’1 élément.',
      zero: 'Données de bibliothèque de ce dossier.',
    );
    return '$_temp0';
  }

  @override
  String get removeSourceKeepFilesDetail =>
      'Vos fichiers multimédias d’origine ne seront pas modifiés.';

  @override
  String get sourceCommonSection => 'Sources courantes';

  @override
  String get scopeOverlapTitle => 'Chevauchement de dossiers';

  @override
  String scopeOverlapExact(String name, String path) {
    return 'Déjà ajouté sous le nom « $name » ($path).';
  }

  @override
  String scopeOverlapCoveredBy(String name, String path) {
    return 'Déjà inclus dans le dossier parent « $name » ($path).';
  }

  @override
  String scopeOverlapCovers(String name, String path) {
    return 'Contient le sous-dossier déjà ajouté « $name » ($path).';
  }

  @override
  String scopeOverlapMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autres dossiers en chevauchement',
      one: '$count autre dossier en chevauchement',
    );
    return '$_temp0';
  }

  @override
  String get scopeOverlapReuse => 'Utiliser l’existant';

  @override
  String get scopeOverlapAdjust => 'Modifier la sélection';

  @override
  String get scopeOverlapContinue => 'Importer quand même';

  @override
  String get scanProgressTitle => 'Analyse du dossier';

  @override
  String get scanProgressDoneTitle => 'Analyse terminée';

  @override
  String get scanProgressFailedTitle => 'Échec de l’analyse';

  @override
  String get scanProgressScanningHint =>
      'Les vidéos s’affichent à mesure qu’elles sont trouvées. Vous pouvez commencer à parcourir dès maintenant ou continuer en arrière-plan.';

  @override
  String get scanProgressDoneEmptyHint =>
      'Aucun fichier vidéo pris en charge n’a été trouvé dans ce dossier pour le moment.';

  @override
  String get scanProgressStartBrowsing => 'Commencer à parcourir';

  @override
  String get scanProgressContinueInBackground => 'Continuer en arrière-plan';

  @override
  String get localChangeFolder => 'Changer de dossier';

  @override
  String get localSelectedFolderLabel => 'Dossier sélectionné';

  @override
  String get localFolderPickCancelled =>
      'La sélection du dossier a été annulée. Touchez le bouton ci-dessus pour choisir un dossier.';

  @override
  String get localFolderPermissionDenied =>
      'L’accès à ce dossier a été refusé. Autorisez l’accès au stockage dans les réglages du système et réessayez.';

  @override
  String get localFolderNoVideos =>
      'Aucun fichier vidéo pris en charge n’a été trouvé dans ce dossier. Vous pouvez choisir un autre dossier ou ajouter des vidéos plus tard.';

  @override
  String get cloudSignInHelpOneDrive =>
      'Accès en lecture seule. Choisissez le dossier racine ci-dessous. Pour déconnecter complètement OneDrive, retirez aussi cette application des autorisations de votre compte Microsoft.';

  @override
  String get cloudSignInHelpGoogleDrive =>
      'Accès en lecture seule à Google Drive. Choisissez le dossier racine ci-dessous après vous être connecté. Pour révoquer complètement l’accès, retirez aussi cette application des autorisations de votre compte Google.';

  @override
  String get cloudSignInHelpDropbox =>
      'Accès en lecture seule à Dropbox. Choisissez le dossier racine ci-dessous après vous être connecté. Pour révoquer complètement l’accès, retirez aussi cette application dans les réglages « Applications connectées » de Dropbox.';

  @override
  String get cloudDisconnectHelpOneDrive =>
      'Supprime cette source, ses entrées dans la médiathèque et la connexion enregistrée sur cet appareil. La lecture en cours s’arrête ; les fichiers de votre espace cloud restent intacts. Retirez aussi cette application des autorisations de votre compte Microsoft pour révoquer l’accès accordé sur la plateforme.';

  @override
  String get cloudDisconnectHelpGoogleDrive =>
      'Supprime cette source, ses entrées dans la médiathèque et la connexion enregistrée sur cet appareil. La lecture en cours s’arrête ; les fichiers de votre espace cloud restent intacts. Retirez aussi cette application des autorisations de votre compte Google pour révoquer l’accès accordé sur la plateforme.';

  @override
  String get cloudDisconnectHelpDropbox =>
      'Supprime cette source, ses entrées dans la médiathèque et la connexion enregistrée sur cet appareil. La lecture en cours s’arrête ; les fichiers de votre espace cloud restent intacts. Retirez aussi cette application dans les réglages « Applications connectées » de Dropbox pour révoquer l’accès accordé sur la plateforme.';

  @override
  String get cloudAuthStatusUnauthorized => 'Non autorisé';

  @override
  String get cloudAuthStatusAuthorizing => 'Autorisation…';

  @override
  String get cloudAuthStatusAuthorized => 'Autorisé';

  @override
  String get cloudAuthStatusExpired => 'Autorisation expirée ou révoquée';

  @override
  String get cloudReauthorizeAction => 'Autoriser à nouveau';

  @override
  String cloudAuthorizedAccount(String account) {
    return 'Compte : $account';
  }

  @override
  String get cloudFolderSelectPrompt =>
      'Autorisation terminée. Sélectionnez un dossier ci-dessous pour limiter l’accès, ou enregistrez maintenant pour utiliser tous les fichiers.';

  @override
  String get cloudUseAllFiles => 'Utiliser tous les fichiers (racine)';

  @override
  String get webdavPresetRequiredAccountHelp =>
      'Obligatoire. Saisissez le compte de ce service WebDAV.';

  @override
  String get webdavPresetRequiredPasswordHelp =>
      'Obligatoire. Saisissez le mot de passe d’application WebDAV.';

  @override
  String webdavPresetUrlExample(String url) {
    return 'Exemple d’URL : $url';
  }

  @override
  String get webdavPresetCredentialsRequired =>
      'Saisissez le nom d’utilisateur et le mot de passe WebDAV.';

  @override
  String get s3AccessModeLabel => 'Mode d’accès';

  @override
  String get s3ModeCredentials => 'Identifiants';

  @override
  String get s3ModePublic => 'Accès public';

  @override
  String get s3ModeCredentialsHelp =>
      'L’ID de clé d’accès (Access Key ID) et la clé d’accès secrète (Secret Access Key) sont nécessaires pour signer les requêtes.';

  @override
  String get s3ModePublicHelp =>
      'Pour les buckets en lecture publique. Aucune clé d’accès n’est requise ni envoyée.';

  @override
  String get s3AccessKeyHelp =>
      'Obligatoire. Identifie votre compte S3 ou votre utilisateur IAM.';

  @override
  String get s3SecretKeyHelp =>
      'Clé d’accès privée utilisée pour signer les requêtes (obligatoire).';

  @override
  String get s3AccessKeyRequired =>
      'Saisissez l’ID de clé d’accès (Access Key ID).';

  @override
  String get s3SecretKeyRequired =>
      'Saisissez la clé d’accès secrète (Secret Access Key).';

  @override
  String get plexSignedInAccount => 'Compte Plex connecté';

  @override
  String get plexConnectDisabledSignIn =>
      'Connectez-vous d’abord à votre compte Plex pour pouvoir établir la connexion.';

  @override
  String get plexConnectDisabledSelectServer =>
      'Sélectionnez un serveur Plex ci-dessus pour pouvoir établir la connexion.';

  @override
  String get plUnmute => 'Rétablir le son';

  @override
  String get plErrorNetworkTitle => 'Échec de la connexion réseau';

  @override
  String get plErrorNetworkHint =>
      'Vérifiez votre réseau ou la connexion au serveur, puis réessayez.';

  @override
  String get plErrorAuthTitle => 'Session expirée ou accès refusé';

  @override
  String get plErrorAuthHint =>
      'Reconnectez-vous à cette source ou vérifiez les autorisations du fichier.';

  @override
  String get plErrorNotFoundTitle => 'Fichier introuvable';

  @override
  String get plErrorNotFoundHint =>
      'Le fichier a peut-être été déplacé, renommé ou supprimé. Revenez en arrière pour choisir une autre source.';

  @override
  String get plErrorFormatTitle => 'Format ou codec non pris en charge';

  @override
  String get plErrorFormatHint =>
      'Ce lecteur n’a pas pu décoder le format vidéo. Essayez une autre version ou lancez le diagnostic.';

  @override
  String get plErrorFallbackHint =>
      'Vous pouvez relancer la lecture, revenir aux détails pour changer de source ou lancer le diagnostic.';

  @override
  String get plErrorBackToDetail => 'Retour aux détails';

  @override
  String get extVideoSearchEntry => 'Recherche vidéo externe';

  @override
  String get extDownloadTasksTitle => 'Tâches de téléchargement vidéo';

  @override
  String get extDownloadTasksEmpty =>
      'Aucune tâche de téléchargement vidéo pour le moment.';

  @override
  String get extCreateDownloadTask => 'Créer une tâche de téléchargement';

  @override
  String get extTransferAwaitingPath =>
      'Transfert terminé, en attente d’un chemin accessible';

  @override
  String get extTransferPlayNow => 'Lire maintenant';

  @override
  String get extTransferAddToLibrary => 'Ajouter à la bibliothèque';

  @override
  String get extTransferViewDetails => 'Détails';

  @override
  String get extTransferTargetSource => 'Source de destination';

  @override
  String get extTransferTargetFolder => 'Dossier de destination';

  @override
  String extTransferLeftover(String path) {
    return 'Un fichier incomplet est resté sur le serveur : $path';
  }

  @override
  String get aiStageConnecting => 'Connexion';

  @override
  String get aiStageDownloading => 'Téléchargement';

  @override
  String get aiStageWriting => 'Écriture';

  @override
  String get aiStageComplete => 'Terminé';

  @override
  String get assistantAdvancedSettingsHint =>
      'Le modèle de conversation et la transcription vocale se configurent séparément.';

  @override
  String get advancedModeCloud => 'Actuel : service cloud';

  @override
  String advancedModeCustom(String model) {
    return 'Actuel : API personnalisée · $model';
  }

  @override
  String get aiTabCustomApi => 'API personnalisée';

  @override
  String get aiEnableCustomApi => 'Activer l’API personnalisée';

  @override
  String get aiSettingsApplied => 'Enregistré et actif.';

  @override
  String get statusBuiltInSupported => 'Intégré';

  @override
  String get statusInstanceConfigured => 'Connexion configurée';

  @override
  String get statusNoInstanceConfigured => 'Aucune connexion';

  @override
  String get statusCurrentlyAvailable => 'Disponible maintenant';

  @override
  String get plgLocalModelNotInstalled => 'Modèle local non installé';

  @override
  String get plgInstallOrConfigure => 'Installer / Configurer';

  @override
  String get asrProtocolOpenAiHint =>
      'Obligatoire : URL du service et modèle. Utilise /audio/transcriptions (jeton d’accès facultatif pour les serveurs auto-hébergés).';

  @override
  String get asrProtocolOpenPlayXHint =>
      'Obligatoire : URL du service et modèle. Utilise les API OpenPlayX /v1/capabilities et /v1/transcription-jobs.';

  @override
  String get asrServiceModelRequired => 'Saisissez un nom de modèle.';

  @override
  String get asrServiceLanguageInvalid =>
      'Saisissez « auto » ou un code de langue de 2 à 3 lettres (par ex. zh, en).';

  @override
  String get asrServiceTestOk =>
      'Test de connexion réussi. Appuyez sur Enregistrer pour appliquer.';

  @override
  String get asrServiceTestUnauthorized =>
      'L’authentification a échoué. Vérifiez votre jeton d’accès.';

  @override
  String get asrServiceTestModelMissing =>
      'Connecté, mais le modèle spécifié n’est pas disponible sur ce service.';

  @override
  String get asrServiceTestUnreachable =>
      'Impossible de joindre le service. Vérifiez l’URL et le réseau.';

  @override
  String get asrServiceTestTimeout =>
      'Le délai de connexion a expiré. Réessayez plus tard.';

  @override
  String get asrServiceTestTlsFailed =>
      'Échec de la vérification du certificat TLS.';

  @override
  String get asrServiceTestFailed =>
      'Le test de connexion a échoué. Vérifiez le protocole, l’URL et les identifiants.';

  @override
  String get asrModeReady => 'Prêt';

  @override
  String get asrModeNeedDownload => 'Téléchargement du modèle requis';

  @override
  String get asrModeNeedConfig => 'Configuration du service requise';

  @override
  String get pluginSetupSteps => 'Étapes de configuration';

  @override
  String get tmdbGoogleSignIn => '1. Se connecter à TMDB avec Google';

  @override
  String get tmdbGoogleSignInHint =>
      'Connectez-vous dans votre navigateur, puis revenez ici. Ignorez cette étape si vous êtes déjà connecté.';

  @override
  String get tmdbRequestToken => '2. Demander et copier le jeton';

  @override
  String get tmdbRequestTokenHint =>
      'Ouvrez les réglages API de TMDB et copiez votre « API Read Access Token » dès qu’il est disponible.';

  @override
  String get tmdbPasteToken => '3. Coller et vérifier le jeton';

  @override
  String get tmdbPasteTokenHint =>
      'Collez-le dans le champ Jeton d’accès en lecture TMDB ci-dessus, puis sélectionnez Vérifier et enregistrer.';

  @override
  String get tmdbTabCustomToken => 'Jeton personnalisé (direct)';

  @override
  String get tmdbEnableCustomToken => 'Activer le jeton personnalisé';

  @override
  String get followSystemOrientationDescription =>
      'Si désactivé, la lecture conserve l’orientation actuelle de l’écran au lieu de pivoter automatiquement ; vous pouvez toujours la changer manuellement dans le lecteur. Prend effet immédiatement (la rotation manuelle est conservée pour la lecture en cours).';

  @override
  String get videoCacheEmptyHint => 'Aucune donnée vidéo en cache à effacer.';

  @override
  String videoCacheClearedDetail(String freed, String remaining) {
    return 'Espace libéré : $freed. Espace encore utilisé : $remaining.';
  }

  @override
  String get subtitleDefaultLanguageDescription =>
      'Concerne uniquement la sélection automatique des sous-titres (indépendamment de la langue de l’interface). « Système » suit la langue de l’appareil. En l’absence de correspondance, une piste forcée ou par défaut est utilisée ; à défaut, les sous-titres sont désactivés.';

  @override
  String get subtitleSizePreviewLabel => 'Aperçu';

  @override
  String get subtitleSizePreviewSample => 'Aperçu des sous-titres';

  @override
  String get updateAppTitle => 'Mises à jour de l’application';

  @override
  String get updateNotChecked =>
      'Touchez pour rechercher de nouvelles versions.';

  @override
  String get userFeedbackContextTitle => 'Contexte de diagnostic';

  @override
  String get userFeedbackDraftRestored =>
      'Brouillon conservé. Il sera effacé après l’envoi.';

  @override
  String get diagHealthyWithOthers =>
      'Les éléments vérifiés sont normaux ; certains éléments ne sont pas vérifiés ou pas configurés.';

  @override
  String get diagNoCheckedItems =>
      'Aucun élément vérifié comme normal pour le moment ; certains éléments ne sont pas vérifiés ou pas configurés.';

  @override
  String diagCountHealthy(int count) {
    return 'Normaux : $count';
  }

  @override
  String diagCountIssues(int count) {
    return 'Problèmes : $count';
  }

  @override
  String diagCountUnknown(int count) {
    return 'Non vérifiés : $count';
  }

  @override
  String diagCountUnconfigured(int count) {
    return 'Non configurés : $count';
  }

  @override
  String get diagVerifyAllSources => 'Vérifier toutes les sources';

  @override
  String diagVerifyingSourcesProgress(int completed, int total) {
    return 'Vérification $completed/$total…';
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
    return 'Le code expire dans $remaining. Aucune donnée n’est partagée tant qu’un appareil existant n’a pas donné son accord.';
  }

  @override
  String get syncSpaceExpiresFallback =>
      'Ce code d’association a une durée limitée. Aucune donnée n’est partagée tant qu’un appareil existant n’a pas donné son accord.';

  @override
  String get welcomeSyncRecoveryTitle =>
      'Reprendre la synchronisation de l’espace';

  @override
  String get welcomeSyncRecoveryAction =>
      'Relancer la récupération de la synchronisation';

  @override
  String get spacePasswordSpaceIdRequired =>
      'Veuillez saisir l’ID de l’espace.';

  @override
  String get sourceVerifyAction => 'Vérifier';

  @override
  String get sourceRepairAction => 'Corriger';

  @override
  String get browseFullPathTitle => 'Chemin complet';

  @override
  String get browseViewFullPath => 'Voir le chemin complet';

  @override
  String get savedConnectionIndexOnlyHelp =>
      'Sélectionnez une connexion enregistrée pour choisir un dossier. L’analyse crée uniquement un index ; elle ne télécharge pas et ne modifie pas vos fichiers.';

  @override
  String scanScopeCurrentTarget(String path) {
    return 'Chemin cible : $path';
  }

  @override
  String get smbUnsupportedPortInline =>
      'Seul le port SMB standard 445 est pris en charge pour le moment. Supprimez le port personnalisé, par exemple 192.168.1.10 ou smb://192.168.1.10/Movies.';

  @override
  String get remoteRelayLastCheck => 'Vérification de l’état de Relay';

  @override
  String remoteRelayLastCheckedAt(String time) {
    return 'Dernière vérification : $time';
  }

  @override
  String get remoteRelayNotChecked =>
      'Pas encore vérifié. Actualisez pour vérifier l’état de Relay.';

  @override
  String get remoteRelayUnconfigured =>
      'Relay n’est pas configuré pour cet espace.';

  @override
  String get remoteRelayCheckFailed =>
      'Échec de la vérification. Actualisez pour réessayer.';

  @override
  String billingRelayRemaining(String amount) {
    return '$amount Go restants';
  }

  @override
  String get homeSyncOfflineLocalEmpty =>
      'La synchronisation n’est pas disponible pour le moment. Les réglages de votre espace sont conservés : vous pouvez ouvrir un fichier vidéo local pour le lire.';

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
  String get detailPlayFromBeginning => 'Lire depuis le début';

  @override
  String get extDownloadConfirmTitle => 'Confirmer la tâche de téléchargement';

  @override
  String get extDownloadTargetVideo => 'Vidéo cible';

  @override
  String get extDownloadSummary => 'Résumé de la tâche';

  @override
  String get extDownloadSubmit => 'Démarrer le téléchargement';

  @override
  String get extDownloadCreateFailed =>
      'Impossible de créer la tâche de téléchargement. Vérifiez les réglages et réessayez.';

  @override
  String get extStatusNeedsAuth => 'Autorisation requise';

  @override
  String get extStatusConnectFailed => 'Échec de la connexion';

  @override
  String get extStatusUnknown => 'État inconnu';

  @override
  String get aiToolsExpandDetails =>
      'Afficher les détails avancés des outils d’IA';

  @override
  String get aiToolsCollapseDetails =>
      'Masquer les détails avancés des outils d’IA';

  @override
  String detailViewAllSeasonEpisodes(String season, int count) {
    return '$season : tout afficher ($count)';
  }

  @override
  String get aiTestBeforeSaveHint =>
      'Vous pouvez d’abord tester la connexion. Le test n’enregistre rien automatiquement : appuyez sur Enregistrer pour appliquer.';

  @override
  String get statusConnectionUnverified => 'Connexion non vérifiée';

  @override
  String get diagSourceNotVerified =>
      'Pas encore vérifié · Touchez Vérifier pour contrôler la connexion';

  @override
  String get diagSourceNotVerifiedRemote =>
      'Pas encore vérifié · Le résultat des sources distantes et cloud sera enregistré au prochain accès';

  @override
  String get diagSourceLastOk =>
      'Dernier accès réussi · Non revérifié pendant cette session';

  @override
  String get diagSourceLastFailed =>
      'Échec de la dernière connexion · Touchez Vérifier pour réessayer';

  @override
  String diagBatchVerifySummary(int healthy, int issues) {
    return 'Dernière vérification groupée : $healthy normales, $issues avec des problèmes';
  }

  @override
  String get plPrefBack => 'Saut en arrière';

  @override
  String get plPrefForward => 'Saut en avant';

  @override
  String get plPrefDoubleTap => 'Double appui à gauche ou à droite';

  @override
  String get plPrefSameAsButtons => 'Comme les boutons';

  @override
  String get plPrefSwipe => 'Balayage sur la vidéo';

  @override
  String get plPrefNormalizeLoudness => 'Égalisation automatique du volume';

  @override
  String get plPrefNormalizeLoudnessHint =>
      'Rapproche le niveau sonore des pistes compatibles après leur analyse.';

  @override
  String get plVolumeLeveling => 'Égalisation du volume';

  @override
  String get plVolumeLevelingStandard => 'Standard';

  @override
  String get plVolumeLevelingStrong => 'Fort';

  @override
  String get plVolumeLevelingHint =>
      'Rehausse les dialogues faibles et atténue les effets sonores soudains pour le visionnage nocturne. Se désactive automatiquement pour la musique et le passthrough audio.';

  @override
  String get plVolumeLevelingBypassed =>
      'En pause pour la musique ou le passthrough audio.';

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
  String get plPrefDigitSeekHint => '0–9 vont à 0 % – 90 % de la vidéo.';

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
      'Pour les vidéos SDR. Le suréchantillonnage consomme plus de batterie. Un mode plus léger est utilisé si la lecture n’est pas fluide.';

  @override
  String get plEnhancementHintTv =>
      'Pour les vidéos SDR. Un mode plus léger est utilisé si la lecture n’est pas fluide.';

  @override
  String get plEnhancementOffNote => 'Image d’origine';

  @override
  String get plEnhancementStandardNote =>
      'Image plus nette, dégradés plus lisses';

  @override
  String get plEnhancementMovieNote =>
      'Films et séries basse résolution plus nets';

  @override
  String get plEnhancementAnimeNote =>
      'Traits plus nets, idéal pour l’animation';

  @override
  String get plEnhancementInUse => 'En cours d’utilisation';

  @override
  String get plEnhancementHdr => 'Vidéo HDR : l’image d’origine est conservée.';

  @override
  String plEnhancementTooSlow(String mode) {
    return '« $mode » est utilisé, car la lecture n’était pas fluide. Choisissez à nouveau pour réessayer.';
  }

  @override
  String get plEnhancementTooSlowOff =>
      'Désactivé, car la lecture n’était pas fluide. Choisissez à nouveau pour réessayer.';

  @override
  String plEnhancementLowered(String mode) {
    return 'Lecture peu fluide. Amélioration de l’image réglée sur « $mode »';
  }

  @override
  String get plEnhancementLoweredOff =>
      'Lecture peu fluide. Amélioration de l’image désactivée';

  @override
  String plEnhancementReduced(String chosen, String active) {
    return '$chosen, réduit à $active';
  }

  @override
  String get plEnhancementUnsupported => 'Indisponible pour cette vidéo';

  @override
  String get plEnhancementNoGpu => 'Nécessite l’accélération graphique';

  @override
  String get plHighlights => 'Hautes lumières HDR';

  @override
  String get plHighlightsHint =>
      'Rend les lampes, le soleil et les reflets plus lumineux dans les vidéos SDR. Effet plus faible à forte luminosité ; consomme plus de batterie.';

  @override
  String get plSmoothMotion => 'Mouvement fluide';

  @override
  String get plSmoothMotionHint =>
      'Rend les mouvements plus fluides dans les vidéos à 24 et 30 i/s, sans gagner en netteté. Des défauts sont possibles dans l’action rapide ; consomme plus de batterie.';

  @override
  String get plSmoothMotionDownload =>
      'Télécharger le modèle de mouvement fluide ?';

  @override
  String plSmoothMotionDownloadMessage(String size) {
    return '$size, à télécharger une seule fois, puis utilisable hors ligne.';
  }

  @override
  String get plSmoothMotionDownloadConfirm => 'Télécharger et activer';

  @override
  String plSmoothMotionDownloading(String percent) {
    return 'Téléchargement $percent %';
  }

  @override
  String get plSmoothMotionCancelHint =>
      'Touchez pour annuler le téléchargement.';

  @override
  String get plSmoothMotionStarting => 'Démarrage';

  @override
  String get plSmoothMotionNotNeeded => 'Inutile pour cette vidéo';

  @override
  String get plSmoothMotionPaused => 'En pause pendant la lecture accélérée';

  @override
  String get plSmoothMotionUnsupported => 'Indisponible pour cette vidéo';

  @override
  String get plSmoothMotionTooSlow => 'En pause : appareil trop lent';

  @override
  String get plSmoothMotionFailed => 'Démarrage impossible';

  @override
  String get plSmoothMotionModel => 'Modèle de mouvement fluide';

  @override
  String get plSmoothMotionModelRemove =>
      'Le mouvement fluide sera désactivé. Le réactiver téléchargera à nouveau le modèle.';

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
  String get plShortcutPercent => 'Aller à 0 % – 90 %';

  @override
  String get plKeyHint =>
      'Sélectionnez une commande, puis appuyez sur sa nouvelle touche : une lettre ou un signe, seul ou avec Maj. Échap annule. Les touches des autres commandes ne peuvent pas être prises.';

  @override
  String get plKeyPress => 'Appuyez sur une touche…';

  @override
  String plKeyTaken(String key, String command) {
    return '$key est utilisé par « $command ». La touche n’a pas été modifiée.';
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
      'Prêt à l’emploi sans clé API. Le quota gratuit partagé de téléchargements peut être limité.';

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
      'Saisissez d’abord une clé API OpenSubtitles.';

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
      'OpenSubtitles limite actuellement les requêtes. Réessayez dans un instant.';

  @override
  String get errOpenSubtitlesUnavailable =>
      'OpenSubtitles est temporairement indisponible.';

  @override
  String get sourceVoiceFill => 'Remplir à la voix';

  @override
  String get sourceVoiceFillHint =>
      'Dites l’adresse, l’identifiant et le mot de passe, puis vérifiez-les avant de vous connecter';

  @override
  String get sourceVoiceExample =>
      'Dites le type, l’adresse, l’identifiant et le mot de passe, par exemple : « Jellyfin, adresse 192.168.1.10, port 8096, identifiant admin, mot de passe a b c 1 2 3 ».';

  @override
  String get sourceVoiceCloudNotice =>
      'Ces informations mêlent chiffres, lettres et symboles : un modèle vocal dans le cloud les reconnaît. L’enregistrement démarre dès que vous touchez OK. Il passe par OpenPlayX vers Microsoft Azure pour être reconnu ; OpenPlayX ne conserve ni l’enregistrement ni le résultat. Vous pouvez omettre le mot de passe et ne dire que le reste, ou toucher Annuler pour remplir le formulaire à la main.';

  @override
  String get sourceVoiceConfirm => 'OK';

  @override
  String get sourceVoiceFinish => 'J’ai terminé';

  @override
  String get sourceVoiceSpellHint =>
      'Dites l’identifiant et le mot de passe caractère par caractère, par exemple « K majuscule, dièse, 3 ».';

  @override
  String get sourceVoiceRecognizing => 'Reconnaissance…';

  @override
  String get sourceVoiceFilled =>
      'Rempli d’après ce qui a été entendu. Vérifiez avant de vous connecter, surtout l’identifiant et le mot de passe.';

  @override
  String get sourceVoiceNothingHeard =>
      'Rien à remplir n’a été entendu. Répétez ou remplissez le formulaire à la main.';

  @override
  String get sourceVoiceUnavailable =>
      'La reconnaissance vocale est indisponible pour le moment. Réessayez plus tard ou remplissez le formulaire à la main.';

  @override
  String get sourceVoiceQuotaExceeded =>
      'Le nombre de reconnaissances vocales du jour est épuisé. Réessayez demain ou remplissez le formulaire à la main.';

  @override
  String get sourceVoiceFailed =>
      'La reconnaissance n’a pas abouti. Vérifiez le réseau et réessayez, ou remplissez le formulaire à la main.';

  @override
  String get sourceVoiceChooseType =>
      'Vos informations sont notées. Choisissez un type de source : elles iront dans son formulaire.';

  @override
  String get pluginMetadataBangumiSummary => 'Animes et séries';

  @override
  String get plgBangumiInstance => 'API publique Bangumi';

  @override
  String get catBangumiSummary =>
      'Recherche des métadonnées d’animes et de séries sur Bangumi';

  @override
  String get catBangumiToggle =>
      'Service public intégré ; aucun jeton d’accès requis. La recherche automatique n’a pas encore d’interrupteur séparé.';

  @override
  String get catBangumiData =>
      'Les recherches envoient à Bangumi le titre et l’année détectés, jamais le contenu des fichiers.';

  @override
  String get catBangumiCap => 'Rechercher des métadonnées';

  @override
  String get catBangumiCapDesc =>
      'Recherche et associe les métadonnées d’animes et d’épisodes ; l’écriture est effectuée par l’application';

  @override
  String get serverMetadataPriority => 'Source des infos serveur';

  @override
  String get serverMetadataPriorityDescription =>
      'Choisissez si Jellyfin, Emby et Plex affichent d\'abord les affiches et résumés du serveur.';

  @override
  String get serverMetadataPriorityServer => 'Privilégier le serveur';

  @override
  String get serverMetadataPriorityApp => 'Reconnaissance locale';

  @override
  String get serverMetadataFallback => 'Compléter les infos manquantes';

  @override
  String get serverMetadataFallbackDescription =>
      'Compléter automatiquement affiches, résumés, notes ou acteurs manquants sur le serveur.';

  @override
  String get scrapePolicySection => 'Stratégie de récupération';

  @override
  String get scrapeStorageSection => 'Gestion du stockage';

  @override
  String get autoFetchMediaInfo => 'Récupérer automatiquement les infos média';

  @override
  String get autoFetchMediaInfoDescription =>
      'Associer automatiquement les affiches, résumés et détails des films et séries.';

  @override
  String get serverMetadataFallbackPausedByGlobal =>
      'Le complément automatique est suspendu lorsque la récupération globale est désactivée.';

  @override
  String get autoFetchPausedTitle => 'Récupération automatique désactivée';

  @override
  String get autoFetchPausedDescription =>
      'La correspondance automatique est suspendue pour tous les serveurs et sources. Les données existantes, les infos serveur, la correspondance manuelle et la lecture ne sont pas affectées.';

  @override
  String get autoMatchMedia => 'Associer automatiquement les médias';

  @override
  String get autoMatchOffInSettings => 'Désactivé dans les réglages';

  @override
  String get autoMatchOffForServer => 'Désactivé pour ce serveur';

  @override
  String get autoMatchOffStatus => 'Association auto désactivée';

  @override
  String get cloudPhoneSignIn => 'Se connecter avec le téléphone';

  @override
  String get cloudPhoneSignInHint =>
      'Scannez avec votre téléphone pour vous connecter';

  @override
  String get cloudPhoneFooter =>
      'Les fichiers sont uniquement lus. La connexion est chiffrée pour ce téléviseur seul et n’est conservée ni sur le téléphone ni dans l’espace.';

  @override
  String get cloudPhoneBadgeScan => 'En attente du scan';

  @override
  String get cloudPhoneBadgeSignIn => 'En attente de connexion';

  @override
  String get cloudPhoneBadgePreparing => 'Préparation';

  @override
  String get cloudPhoneTitle => 'Terminez la connexion sur votre téléphone';

  @override
  String get cloudPhoneStepOpen =>
      'Ouvrez « Réglages » dans OpenPlayX sur votre téléphone';

  @override
  String get cloudPhoneStepScan =>
      'Touchez l’icône de scan en haut, puis scannez ce code QR';

  @override
  String cloudPhoneStepSignIn(String service) {
    return 'Suivez les indications du téléphone pour vous connecter à $service';
  }

  @override
  String get cloudPhoneCodeHint =>
      'Ou touchez « Saisir le code d’association » sur la page de scan';

  @override
  String cloudPhoneExpiresIn(String remaining) {
    return 'Le code QR expire dans $remaining';
  }

  @override
  String get cloudPhoneConnected =>
      'Téléphone connecté. Continuez sur le téléphone';

  @override
  String cloudPhoneConnectedHint(String service) {
    return 'Connectez-vous à $service seulement si le téléphone affiche le même code de sécurité. Cet écran continuera ensuite tout seul.';
  }

  @override
  String get cloudPhonePreparing => 'Création du code QR…';

  @override
  String get cloudPhonePreparingHint => 'Cela ne prend que quelques secondes.';

  @override
  String get cloudPhoneSpaceTitle =>
      'Placez d’abord le téléviseur et le téléphone dans le même espace';

  @override
  String cloudPhoneSpaceHint(String service) {
    return 'Ensuite, vous reviendrez ici pour vous connecter à $service.';
  }

  @override
  String get cloudPhoneSpaceJoin => 'Rejoindre l’espace du téléphone';

  @override
  String get cloudPhoneSpaceFooter =>
      'Pas encore d’espace ? Créez-en un sur le téléphone dans « Réglages → Partage et synchronisation ». Aucun e-mail requis.';

  @override
  String get cloudPhoneExpired => 'Code QR expiré';

  @override
  String get cloudPhoneExpiredHint =>
      'Par sécurité, le code QR n’est valable que 10 minutes.';

  @override
  String get cloudPhoneRegenerate => 'Créer un nouveau code QR';

  @override
  String get cloudPhoneRejected => 'Connexion refusée sur le téléphone';

  @override
  String get cloudPhoneRejectedHint =>
      'En cas d’erreur, créez un nouveau code QR et réessayez.';

  @override
  String get cloudPhoneFailed =>
      'Impossible de créer un code QR pour le moment';

  @override
  String get cloudPhoneFailedHint =>
      'Vérifiez la connexion réseau du téléviseur, puis réessayez.';

  @override
  String get cloudSourceSignInNeeded => 'Connexion requise';

  @override
  String get cloudSourceSignInNeededHint =>
      'Depuis votre espace. Connectez-vous sur ce téléviseur pour regarder';

  @override
  String get cloudSourceReauthorize => 'Nouvelle autorisation requise';

  @override
  String get cloudSourceReauthorizeHint =>
      'L’autorisation a expiré ou a été révoquée';

  @override
  String get tvSignInTitle => 'Connecter un cloud pour le téléviseur';

  @override
  String get tvSignInScanHint =>
      'Visez le code QR du téléviseur. Sur celui-ci, choisissez Google Drive ou Dropbox, puis « Se connecter avec le téléphone ».';

  @override
  String get tvSignInEnterCode => 'Saisir le code d’association';

  @override
  String get tvSignInCodeHelp =>
      'Saisissez le code à 10 caractères affiché sur le téléviseur, en majuscules ou en minuscules.';

  @override
  String get tvSignInCodeNext => 'Suivant : vérifier les informations';

  @override
  String get tvSignInCodeInvalid =>
      'Le code est incorrect ou a expiré. Vérifiez-le sur le téléviseur ou créez-en un nouveau.';

  @override
  String tvSignInBrand(String brand) {
    return 'Téléviseur $brand';
  }

  @override
  String get tvSignInSameSpace => 'Dans le même espace que cet appareil';

  @override
  String get tvSignInDrive => 'Service cloud';

  @override
  String get tvSignInSafety => 'Code de sécurité';

  @override
  String tvSignInSafetyHint(String code) {
    return 'Continuez seulement si le téléviseur affiche aussi $code. Sinon, refusez.';
  }

  @override
  String get tvSignInOnlyTv => 'Pour ce téléviseur uniquement';

  @override
  String tvSignInOnlyTvHint(String name) {
    return 'La connexion est chiffrée et remise à $name. Ni cet appareil ni l’espace ne la conserve.';
  }

  @override
  String get tvSignInReadOnly => 'Lecture seule';

  @override
  String get tvSignInReadOnlyHint =>
      'OpenPlayX ne modifie et ne supprime rien dans le cloud.';

  @override
  String tvSignInAction(String service) {
    return 'Se connecter à $service';
  }

  @override
  String tvSignInDelivering(String name) {
    return 'Transmission à $name…';
  }

  @override
  String get tvSignInDeliveringHint => 'Gardez OpenPlayX ouvert.';

  @override
  String tvSignInDone(String name, String service) {
    return '$name est connecté à $service';
  }

  @override
  String get tvSignInDoneHint =>
      'Choisissez maintenant le dossier à regarder sur le téléviseur.';

  @override
  String get tvSignInFinish => 'Terminé';

  @override
  String get tvSignInOtherSpace =>
      'Cet appareil et le téléviseur ne sont pas dans le même espace';

  @override
  String get tvSignInOtherSpaceHint =>
      'Scannez avec un téléphone de l’espace du téléviseur, ou ajoutez d’abord cet appareil à cet espace.';

  @override
  String get tvSignInOpenSpace => 'Ouvrir Partage et synchronisation';

  @override
  String tvSignInUnfinished(String service) {
    return 'Connexion à $service non terminée';
  }

  @override
  String get tvSignInUnfinishedHint =>
      'Le téléviseur attend toujours. Vous pouvez réessayer.';

  @override
  String get tvSignInAgain => 'Se reconnecter';

  @override
  String get tvSignInExpired => 'Le code QR du téléviseur a expiré';

  @override
  String get tvSignInExpiredHint =>
      'Choisissez « Créer un nouveau code QR » sur le téléviseur, puis scannez à nouveau.';

  @override
  String get tvSignInRescan => 'Scanner à nouveau';

  @override
  String get tvSignInOtherAccount => 'Vous avez utilisé un autre compte';

  @override
  String tvSignInOtherAccountHint(String current, String previous) {
    return 'Le téléviseur utilisait $previous ; il s’agit ici de $current. Avec le nouveau compte, choisissez à nouveau le dossier sur le téléviseur.';
  }

  @override
  String get tvSignInKeepAccount => 'Reprendre l’ancien compte';

  @override
  String get tvSignInUseAccount => 'Utiliser le nouveau compte';

  @override
  String tvSignInUndelivered(String name) {
    return 'Échec de la transmission à $name';
  }

  @override
  String get tvSignInUndeliveredHint =>
      'Vérifiez le réseau de cet appareil et du téléviseur. Inutile de vous reconnecter pour réessayer.';

  @override
  String get tvSignInLookupFailed =>
      'Impossible de joindre le téléviseur pour le moment';

  @override
  String get tvSignInLookupFailedHint =>
      'Vérifiez la connexion réseau de cet appareil, puis réessayez.';

  @override
  String get recordDelete => 'Supprimer l’historique de visionnage';

  @override
  String get recordDeleteSeries => 'Supprimer l’historique de toute la série';

  @override
  String recordDeleteTitle(String title) {
    return 'Supprimer l’historique de visionnage de « $title » ?';
  }

  @override
  String get recordDeleteBody =>
      'La progression et la marque « vu » seront supprimées. La prochaine lecture reprendra au début. Cette action est irréversible.';

  @override
  String recordDeleteSeriesBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'La progression et les marques « vu » de $count épisodes seront supprimées. Cette action est irréversible.',
      one: 'La progression et la marque « vu » de 1 épisode seront supprimées. Cette action est irréversible.',
    );
    return '$_temp0';
  }

  @override
  String recordReachAll(String servers) {
    return 'Également supprimé sur les autres appareils du même groupe de visionnage et sur $servers. Les fichiers vidéo sont conservés.';
  }

  @override
  String get recordReachDevices =>
      'Également supprimé sur les autres appareils du même groupe de visionnage. Les fichiers vidéo sont conservés.';

  @override
  String recordReachServers(String servers) {
    return 'Également supprimé sur $servers. Les fichiers vidéo sont conservés.';
  }

  @override
  String get recordReachLocal => 'Les fichiers vidéo sont conservés.';

  @override
  String get recordStartsOver => 'La prochaine lecture reprendra au début.';

  @override
  String recordDeleted(String title) {
    return 'Historique de visionnage de « $title » supprimé';
  }

  @override
  String get recordDeleteFailed =>
      'Suppression impossible. L’historique n’a pas changé.';

  @override
  String get recordUndo => 'Annuler la suppression';

  @override
  String get recordUndoTooLate => 'Il est trop tard pour annuler';

  @override
  String recordPosition(String time) {
    return 'Vu jusqu’à $time';
  }

  @override
  String get recordLastWatched => 'Dernier visionnage';

  @override
  String get recordHistory => 'Lectures précédentes';

  @override
  String get recordStarted => 'En cours';

  @override
  String recordTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titres',
      one: '1 titre',
    );
    return '$_temp0';
  }

  @override
  String get recordClearAlso => 'Également effacé';

  @override
  String recordClearGroup(String name) {
    return 'Groupe de visionnage « $name »';
  }

  @override
  String recordClearDevices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count appareils partagent cet historique',
      one: '1 appareil utilise cet historique',
    );
    return '$_temp0';
  }

  @override
  String get recordClearServers =>
      'Les titres correspondants redeviennent non vus et perdent leur progression';

  @override
  String recordClearWaiting(String servers) {
    return '$servers est injoignable pour le moment. L’effacement reprendra dès le retour de la connexion.';
  }

  @override
  String get recordClearAll => 'Effacer tout l’historique de visionnage';

  @override
  String get recordClearAllAction => 'Tout effacer';

  @override
  String recordClearBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'La progression, les marques « vu » et les lectures précédentes de $count titres seront supprimées. Cette action est irréversible.',
      one: 'La progression, la marque « vu » et les lectures précédentes de 1 titre seront supprimées. Cette action est irréversible.',
    );
    return '$_temp0';
  }

  @override
  String get recordClearing => 'Effacement…';

  @override
  String get recordCleared => 'Tout l’historique de visionnage est effacé';

  @override
  String get recordClearFailed =>
      'Effacement impossible. L’historique n’a pas changé.';

  @override
  String get recordClearNote =>
      'Efface uniquement la progression, les marques « vu » et les lectures précédentes. Les fichiers vidéo, les sources et les informations des titres sont conservés.';

  @override
  String get recordMoreHint => 'Maintenir OK pour plus d’options';

  @override
  String get recordClearAllTitle => 'Effacer tout l’historique de visionnage ?';
}
