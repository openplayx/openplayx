// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get home => 'Startseite';

  @override
  String get library => 'Mediathek';

  @override
  String get sources => 'Quellen';

  @override
  String get plugins => 'Assistent';

  @override
  String get settingsPlugins => 'Erweiterungen';

  @override
  String get pluginPresetBadge => 'Vorinstalliert';

  @override
  String get pluginLocalBadge => 'Lokal';

  @override
  String get pluginCustomBadge => 'Benutzerdefiniert';

  @override
  String get pluginSubtitleRecognition => 'Untertitelerkennung';

  @override
  String get pluginMetadataLookup => 'Metadatenabruf und Medieninformationen';

  @override
  String get pluginMetadataExtraction =>
      'Film- und Serieninformationen erfassen';

  @override
  String get pluginWebExploration => 'Websuche';

  @override
  String get pluginMediaProcessing => 'Medienverarbeitung';

  @override
  String get pluginAskModel => 'Chatmodell des Assistenten';

  @override
  String get pluginAskVoiceInput => 'Spracheingabe des Assistenten';

  @override
  String get pluginCustomPlugins => 'MCP-Erweiterungen';

  @override
  String get pluginCustomPluginsHint =>
      'Verbinden Sie eigene Dienste per MCP, um deren KI-Werkzeuge anzuzeigen.';

  @override
  String get pluginConnectMcp => 'MCP-Dienst hinzufügen';

  @override
  String get pluginAiAndVoiceSection => 'KI und Sprache';

  @override
  String get pluginAiAndVoiceTitle => 'KI-Chat und Spracheingabe';

  @override
  String get pluginAiAndVoiceSummary => 'Sprachmodell und Spracheingabe';

  @override
  String get pluginRecognitionSummary =>
      'Gesprochenes im Video in Untertitel umwandeln';

  @override
  String get pluginMetadataSection => 'Medieninformationen';

  @override
  String get pluginMetadataOnline => 'Online-Metadaten';

  @override
  String get pluginMetadataLocal => 'Lokale Metadaten';

  @override
  String get pluginMetadataFooter =>
      'Anbieter decken verschiedene Arten von Medien ab.';

  @override
  String get pluginMetadataTmdbSummary => 'Filme und Serien';

  @override
  String get pluginMetadataNfoSummary =>
      'NFO-Dateien neben den Mediendateien lesen';

  @override
  String get pluginNetworkSection => 'Netzwerk und Erweiterungen';

  @override
  String get pluginWebSummary => 'Websuche für den KI-Assistenten';

  @override
  String get pluginWebServiceSection => 'Suchdienst';

  @override
  String get pluginWebCustomTitle => 'Eigener Tavily-Zugang';

  @override
  String get pluginWebCustomSummary => 'Tavily-API-Schlüssel eingeben';

  @override
  String get pluginMcpEmptyTitle => 'Noch keine Verbindungen';

  @override
  String get pluginMcpEmptySummary =>
      'Externe Werkzeuge und Dienste mit dem KI-Assistenten verbinden.';

  @override
  String get pluginMcpTrustFooter =>
      'Verbinden Sie nur Dienste, denen Sie vertrauen. Nach dem Verbinden können Sie Werkzeuge und Zugriffsrechte verwalten.';

  @override
  String get pluginMcpServicesTitle => 'Verbundene Dienste';

  @override
  String pluginMcpServiceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verbundene Dienste',
      one: '1 verbundener Dienst',
    );
    return '$_temp0';
  }

  @override
  String get pluginMediaSources => 'Medienquellen';

  @override
  String get pluginSourcesSummary => 'Vorhandene Medienquellen verwalten';

  @override
  String get pluginMediaProcessingSummary => 'FFmpeg · Auf diesem Gerät';

  @override
  String get pluginLanguageModelSection => 'Sprachmodell';

  @override
  String get pluginVoiceInputSection => 'Spracheingabe';

  @override
  String get pluginCurrentSelection => 'Aktuelle Auswahl';

  @override
  String get pluginModelPlatformSummary =>
      'Keine Einrichtung nötig. Bereitgestellt von OpenPlayX.';

  @override
  String get pluginVoicePlatformSummary =>
      'Keine Einrichtung erforderlich. Sprachaufnahmen werden zur Transkription hochgeladen.';

  @override
  String get pluginCustomServiceTitle => 'Eigener Dienst';

  @override
  String get pluginCustomVoiceTitle => 'Eigener Sprachdienst';

  @override
  String get pluginModelCustomSummary =>
      'Eigenen API-Schlüssel und eigenes Modell verwenden';

  @override
  String get pluginVoiceCustomSummary =>
      'Adresse, Modell und API-Schlüssel festlegen';

  @override
  String get pluginAsrDefaultSection => 'Standarddienst für Spracherkennung';

  @override
  String get pluginAsrLocalSummary =>
      'Audio wird auf diesem Gerät verarbeitet, ohne es hochzuladen.';

  @override
  String get pluginAdvancedInfo => 'Erweiterte Informationen';

  @override
  String get pluginAsrLocalTitle => 'Spracherkennung auf dem Gerät';

  @override
  String get pluginAsrModelsTitle => 'Whisper-Modelle';

  @override
  String get pluginAsrCustomTitle => 'Eigener Spracherkennungsdienst';

  @override
  String get pluginSourcesPermissions =>
      'Verbindungen und Schreibrechte pro Quelle verwalten.';

  @override
  String get pluginSourcesOpen => 'Quellenverwaltung öffnen';

  @override
  String get pluginMediaProcessingAvailability =>
      'Die Verfügbarkeit hängt von diesem Gerät ab.';

  @override
  String get pluginSupportedCapabilities => 'Unterstützte Funktionen';

  @override
  String get pluginMcpConnectionMethod => 'Verbindungsmethode';

  @override
  String get pluginMcpManualTitle => 'Eigener HTTP-/MCP-Dienst';

  @override
  String get pluginMcpManualSummary => 'Dienstadresse eingeben';

  @override
  String get pluginMcpConnectorTitle => 'Heim-Connector';

  @override
  String get pluginMcpConnectorSummary =>
      'Einen veröffentlichten MCP-Dienst auswählen';

  @override
  String get pluginMcpConnectionFooter =>
      'Der Dienst muss von diesem Gerät aus erreichbar sein.';

  @override
  String get pluginMcpPublishedServices => 'Veröffentlichte MCP-Dienste';

  @override
  String get pluginMcpConnectorEmpty =>
      'Veröffentlichen Sie unter „Fernzugriff“ einen MCP-Dienst, um ihn hier zu verwenden.';

  @override
  String get pluginMcpManualPage => 'MCP-Dienst verbinden';

  @override
  String get pluginMcpDetect => 'Dienst erkennen';

  @override
  String get pluginMcpConfirm => 'Verbindung bestätigen';

  @override
  String get pluginMcpEditDetails => 'Verbindungsdaten bearbeiten';

  @override
  String get pluginMcpAllowAi => 'KI-Zugriff erlauben';

  @override
  String get pluginMcpAllowAiLater =>
      'Nach dem Verbinden können Sie den KI-Zugriff in den Dienstdetails verwalten.';

  @override
  String get pluginMcpUpdateToken => 'Zugriffstoken aktualisieren';

  @override
  String get pluginMcpTokenOptional => 'Zugriffstoken (optional)';

  @override
  String get pluginVerifyAndSave => 'Prüfen und speichern';

  @override
  String get pluginUsePlatform => 'Plattformdienst verwenden';

  @override
  String get pluginPlatformService => 'Plattformdienst';

  @override
  String get pluginServiceMode => 'Dienstmodus';

  @override
  String get pluginPlatformPreset => 'Plattformvorgabe';

  @override
  String get pluginPublicService => 'Öffentlicher Dienst';

  @override
  String get pluginVoiceUploadNotice =>
      'Aufnahmen werden an den eingerichteten Dienst gesendet. Der API-Schlüssel wird nur auf diesem Gerät gespeichert.';

  @override
  String get pluginNfoContents =>
      'Titel, Zusammenfassungen und weitere Angaben aus NFO-Dateien neben den Mediendateien lesen.';

  @override
  String get pluginTmdbCustomKey => 'Eigener API-Schlüssel';

  @override
  String get pluginSetAsDefault => 'Als Standard festlegen';

  @override
  String get pluginWhisperAvailable => 'Zum Download verfügbar';

  @override
  String get pluginWhisperTiny =>
      'Am schnellsten, benötigt die wenigsten Ressourcen';

  @override
  String get pluginWhisperBase =>
      'Ausgewogenes Verhältnis zwischen Tempo und Erkennungsqualität';

  @override
  String get pluginWhisperSmall =>
      'Bessere Erkennung, benötigt mehr Ressourcen';

  @override
  String get pluginWhisperRecommended => 'Für den Einstieg empfohlen';

  @override
  String get aiTools => 'KI-Werkzeuge';

  @override
  String get aiToolsTvLookup => 'Fernsehserien und Sendetermine nachschlagen';

  @override
  String get aiToolsAnimeLookup => 'Anime nachschlagen';

  @override
  String get extCategorySearch => 'Suche';

  @override
  String get extCategoryDownload => 'Download';

  @override
  String get extCategoryWatch => 'Ansehen';

  @override
  String get aiToolsLibrary => 'Mediathek und Wiedergabe';

  @override
  String get aiToolsWebSummary =>
      'Suchen Sie im Web oder lesen Sie den Inhalt einer bestimmten Seite.';

  @override
  String get aiToolsOpen => 'Werkzeug öffnen';

  @override
  String get aiToolsSettings => 'Einstellungen öffnen';

  @override
  String get aiToolsUse => 'Im Assistenten verwenden';

  @override
  String aiToolsDraft(String tool) {
    return 'Bitte hilf mir mit $tool: ';
  }

  @override
  String get pluginAiMethods => 'Für die KI verfügbare Methoden';

  @override
  String get settings => 'Einstellungen';

  @override
  String get settingsGeneral => 'Allgemein';

  @override
  String get settingsAccount => 'Konto';

  @override
  String get settingsMediaLibrary => 'Mediathek';

  @override
  String get settingsApplication => 'App';

  @override
  String get system => 'System';

  @override
  String get light => 'Hell';

  @override
  String get dark => 'Dunkel';

  @override
  String get themeAppleTv => 'Apple TV';

  @override
  String get themeBlueRadiance => 'Blue Radiance';

  @override
  String get themePurpleHaze => 'Purple Haze';

  @override
  String get themeWmc => 'WMC';

  @override
  String get appearance => 'Darstellung';

  @override
  String get themeMode => 'Design';

  @override
  String get themeDescription =>
      'Wird sofort angewendet und beim nächsten Start wiederhergestellt';

  @override
  String get language => 'Sprache';

  @override
  String get preferenceSaveFailed =>
      'Einstellungen konnten nicht gespeichert werden';

  @override
  String get preferenceSaveRetry =>
      'Ihre Änderung wurde nicht gespeichert. Prüfen Sie die Verbindung oder lösen Sie den Konflikt unter „Kontosynchronisierung“ und versuchen Sie es dann erneut.';

  @override
  String get manage => 'Verwalten';

  @override
  String get about => 'Über OpenPlayX';

  @override
  String get aboutDescription =>
      'Ihre Mediathek.\nAuf allen Geräten weiterschauen.';

  @override
  String get aboutWebsite => 'Offizielle Website';

  @override
  String get aboutWebsiteOpenFailed =>
      'Die OpenPlayX-Website konnte nicht geöffnet werden.';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get aiSettingsSaved => 'Gespeichert.';

  @override
  String get save => 'Speichern';

  @override
  String get add => 'Hinzufügen';

  @override
  String get delete => 'Löschen';

  @override
  String get remove => 'Entfernen';

  @override
  String get close => 'Schließen';

  @override
  String get openFile => 'Datei öffnen';

  @override
  String get welcome => 'Willkommen bei OpenPlayX';

  @override
  String get welcomeDescription =>
      'Machen Sie dort weiter, wo Sie aufgehört haben, oder stöbern Sie in Ihrer Mediathek.';

  @override
  String get welcomeStartDescription => 'Wählen Sie, wie Sie beginnen möchten.';

  @override
  String get welcomeAccount => 'Anmelden oder ein Konto erstellen';

  @override
  String get welcomeEmail => 'Mit E-Mail fortfahren';

  @override
  String get welcomeJoinHint =>
      'Bitten Sie einen Administrator des Bereichs, Ihren QR-Code zu scannen und dieses Gerät zu genehmigen. Kein Konto erforderlich.';

  @override
  String get welcomeShowQr => 'QR-Code anzeigen';

  @override
  String get welcomeSkip => 'Jetzt überspringen';

  @override
  String get welcomeBack => 'Zurück zur Willkommensseite';

  @override
  String get welcomeSyncRecoveryHint =>
      'Dieses Gerät ist noch mit dem gemeinsamen Bereich verbunden. Sie können die Synchronisierung erneut versuchen oder die Verbindung trennen und eine andere Startmöglichkeit wählen.';

  @override
  String get welcomeWaitingApproval =>
      'Warten auf Freigabe durch einen Administrator';

  @override
  String get welcomePairExpired =>
      'Dieser QR-Code ist abgelaufen. Fordern Sie einen neuen Code an und versuchen Sie es erneut.';

  @override
  String get welcomePairDeclined =>
      'Diese Kopplungsanfrage wurde beendet. Fordern Sie einen neuen Code an und versuchen Sie es erneut.';

  @override
  String get welcomeLibrarySyncing =>
      'Gemeinsame Mediathek wird synchronisiert…';

  @override
  String get welcomeSharedEmptyAdmin =>
      'In diesem Bereich gibt es noch keine Medien. Fügen Sie eine Medienquelle hinzu.';

  @override
  String get welcomeSharedEmptyMember =>
      'In diesem Bereich gibt es noch keine Medien. Bitten Sie einen Administrator, Medien hinzuzufügen.';

  @override
  String get continueWatching => 'Weiterschauen';

  @override
  String get continueEmpty =>
      'Videos, die Sie noch nicht beendet haben, werden hier angezeigt.';

  @override
  String get recentEmpty =>
      'Noch kein Wiedergabeverlauf. Wählen Sie ein Video aus Ihrer Mediathek oder Ihren Quellen.';

  @override
  String get rewatch => 'Gesehen · Erneut abspielen';

  @override
  String get libraryOpenFailed =>
      'Die Mediathek konnte nicht geöffnet werden. Versuchen Sie es erneut.';

  @override
  String get platformUnsupported =>
      'Auf dieser Plattform ist keine Wiedergabe möglich.';

  @override
  String get historyUnavailable =>
      'Die Datei zu diesem Wiedergabeeintrag ist nicht mehr verfügbar.';

  @override
  String get fileUnavailable => 'Datei nicht verfügbar';

  @override
  String get historyOpenFailed =>
      'Dieses Element konnte nicht abgespielt werden. Prüfen Sie die Datei und ihre Quelle.';

  @override
  String get libraryLoadFailed =>
      'Die Mediathek konnte nicht geöffnet werden. Gehen Sie zurück und versuchen Sie es erneut.';

  @override
  String get createLibrary => 'Mediathek erstellen';

  @override
  String get contentType => 'Inhaltstyp';

  @override
  String get mixed => 'Gemischt';

  @override
  String get movie => 'Filme';

  @override
  String get series => 'Serien';

  @override
  String get homeVideos => 'Privatvideos';

  @override
  String get audio => 'Audio';

  @override
  String get chooseScopeSource => 'Quelle zum Scannen auswählen';

  @override
  String get addEnabledSource =>
      'Fügen Sie zuerst eine Quelle hinzu und aktivieren Sie sie.';

  @override
  String get bindFailed =>
      'Die Quelle konnte nicht hinzugefügt werden. Prüfen Sie die Verbindung und versuchen Sie es erneut.';

  @override
  String get scanFailedRetained =>
      'Scan fehlgeschlagen. Bereits erfasste Medien bleiben in der Mediathek. Versuchen Sie es erneut.';

  @override
  String get localUnavailable => 'Lokale Datei nicht verfügbar';

  @override
  String get watchedSuffix => ' · Gesehen';

  @override
  String get missingOnScan => 'Datei beim letzten Scan nicht gefunden';

  @override
  String get verifyOnPlay =>
      'Dateiverfügbarkeit wird bei der Wiedergabe geprüft';

  @override
  String get chooseVersion =>
      'Wählen Sie eine Version. Die Wiedergabeposition wird für jede Version separat gespeichert.';

  @override
  String get season => 'Staffel';

  @override
  String get episode => 'Folge';

  @override
  String get media => 'Medien';

  @override
  String get previousPage => 'Zurück';

  @override
  String get nextPage => 'Weiter';

  @override
  String get versionOpenFailed =>
      'Diese Version konnte nicht geöffnet werden. Überprüfen Sie die Quelle oder wählen Sie eine andere.';

  @override
  String get addToLibrary => 'Zu einer anderen Mediathek hinzufügen';

  @override
  String get chooseLibrary => 'Mediathek auswählen';

  @override
  String get correctTitle => 'Titel bearbeiten';

  @override
  String get continueIncludingHistory =>
      'Weiterschauen (einschließlich Elementen außerhalb Ihrer Mediathek)';

  @override
  String get allLibraries => 'Alle Mediatheken';

  @override
  String get renameLibrary => 'Mediathek umbenennen';

  @override
  String get addSourceScope => 'Quellenbereich hinzufügen';

  @override
  String get deleteLibrary => 'Mediathek löschen';

  @override
  String get deleteLibraryConfirm => 'Diese Mediathek löschen?';

  @override
  String get deleteLibraryDescription =>
      'Die Mediathek wird entfernt. Ihre Medien, Originaldateien und Favoriten bleiben erhalten.';

  @override
  String get searchLibrary => 'Mediathek durchsuchen';

  @override
  String get allSources => 'Alle Quellen';

  @override
  String get allTypes => 'Alle Typen';

  @override
  String get video => 'Video';

  @override
  String get allWatchStates => 'Gesehen und nicht gesehen';

  @override
  String get watched => 'Gesehen';

  @override
  String get unwatched => 'Nicht gesehen';

  @override
  String get restoreIgnored =>
      'Ignorierte Elemente beim nächsten Scan wiederherstellen';

  @override
  String get sourceNeedsSetup => 'Quelle muss eingerichtet werden';

  @override
  String get rescan => 'Erneut scannen';

  @override
  String get removeBinding => 'Dateiquelle entfernen';

  @override
  String get removeBindingConfirm => 'Diese Dateiquelle entfernen?';

  @override
  String get createFirstLibrary => 'Erste Mediathek erstellen';

  @override
  String get noMatchingMedia => 'Keine passenden Medien';

  @override
  String get libraryEmpty =>
      'Noch keine Medien. Wählen Sie aus, was gescannt werden soll, oder scannen Sie erneut.';

  @override
  String get browseFailed =>
      'Durchsuchen nicht möglich. Prüfen Sie die Quelle und versuchen Sie es erneut.';

  @override
  String get scopeDescription =>
      'Wählen Sie einen Ordner oder eine Servermediathek aus, auf die Sie zugreifen können. Der Scan fügt Medien zur Mediathek hinzu, ohne sie herunterzuladen.';

  @override
  String get parent => 'Übergeordneter Ordner';

  @override
  String get loadMore => 'Mehr laden';

  @override
  String get rootFolder => 'Stammordner';

  @override
  String get confirmScanScope => 'Diesen Bereich scannen';

  @override
  String get chooseScanScope => 'Scanbereich auswählen';

  @override
  String get defaultDescription =>
      'Die Standardquellen gelten, wenn keine Quelle ausgewählt ist. Vorhandene Ressourcen behalten ihre ursprüngliche Quelle und ihr Konto.';

  @override
  String get defaultBrowse => 'Standardquelle zum Durchsuchen';

  @override
  String get defaultResolve => 'Standardquelle zum Auflösen';

  @override
  String get localFolder => 'Lokaler Ordner';

  @override
  String get pickFolderFailed =>
      'Es konnte kein Ordner ausgewählt werden. Versuchen Sie es erneut.';

  @override
  String get pickFolderUnavailable =>
      'Dieses Gerät hat keine Ordnerauswahl des Systems, daher können keine lokalen Ordner hinzugefügt werden. Verwenden Sie eine andere Art von Quelle.';

  @override
  String get openBrowserFailed =>
      'Der Browser konnte nicht geöffnet werden. Versuchen Sie es über den Anmeldelink erneut.';

  @override
  String get noPlexServers => 'Keine erreichbaren Server in diesem Plex-Konto.';

  @override
  String get plexSignInFailed =>
      'Plex-Anmeldung fehlgeschlagen. Versuchen Sie es erneut.';

  @override
  String get enterToken => 'Geben Sie zum Verbinden ein Zugriffstoken ein.';

  @override
  String get signInPlexFirst =>
      'Melden Sie sich zuerst bei Plex an und wählen Sie einen Server aus.';

  @override
  String get connectionFormFailed =>
      'Verbindung fehlgeschlagen. Prüfen Sie die Adresse und die Zugangsdaten.';

  @override
  String get hidePassword => 'Passwort ausblenden';

  @override
  String get showPassword => 'Passwort anzeigen';

  @override
  String get copyPassword => 'Passwort kopieren';

  @override
  String get passwordCopied => 'Passwort kopiert';

  @override
  String get address => 'Adresse';

  @override
  String get addressHint => '192.168.1.10 oder https://media.example.com';

  @override
  String get username => 'Benutzername';

  @override
  String get guestHelp =>
      'Benutzername und Passwort für den Gastzugriff leer lassen.';

  @override
  String get password => 'Passwort';

  @override
  String get keepCredentials =>
      'Leer lassen, um die aktuelle Anmeldung beizubehalten.';

  @override
  String get advanced => 'Erweitert';

  @override
  String get port => 'Port';

  @override
  String get optionalPath => 'Pfad (optional)';

  @override
  String get smbPathHint => 'Freigabe/Videoordner';

  @override
  String get serverPathHint => 'Zum Beispiel jellyfin, sonst leer lassen.';

  @override
  String get scanExtensions => 'Zu scannende Dateiendungen';

  @override
  String get scanExtensionsHelp =>
      'Wählen Sie aus, welche Dateiendungen gescannt werden sollen. Versteckte Dateien werden übersprungen.';

  @override
  String get scanExtensionsAllFiles =>
      'Ist keine ausgewählt, werden Dateien unabhängig von der Endung gescannt.';

  @override
  String get scanExtensionsVideo => 'Video';

  @override
  String get scanExtensionsAudio => 'Audio';

  @override
  String get scanExtensionsCustom => 'Benutzerdefiniert';

  @override
  String scanExtensionsSelected(int count, int total) {
    return '$count von $total ausgewählt';
  }

  @override
  String get scanExtensionsSelectAll => 'Alle auswählen';

  @override
  String get scanExtensionsSelectNone => 'Auswahl aufheben';

  @override
  String get scanExtensionsAddHint => 'z. B. iso';

  @override
  String get scanExtensionsInvalid =>
      'Nur Buchstaben, Ziffern, - und + verwenden, beginnend mit einem Buchstaben oder einer Ziffer, jeweils höchstens 16 Zeichen.';

  @override
  String scanExtensionsRemove(String extension) {
    return '$extension entfernen';
  }

  @override
  String get scanExtensionsRestoreDefaults => 'Standardwerte wiederherstellen';

  @override
  String get optionalDomain => 'Arbeitsgruppe (optional)';

  @override
  String get waitingPlex => 'Warten auf Plex-Autorisierung…';

  @override
  String get signInPlex => 'Bei Plex anmelden';

  @override
  String get signInPlexAgain => 'Erneut bei Plex anmelden';

  @override
  String get plexBrowserHelp =>
      'Melden Sie sich in Ihrem Browser bei Plex an und wählen Sie dann einen Server aus.';

  @override
  String get reopenSignIn => 'Anmeldeseite erneut öffnen';

  @override
  String get server => 'Server';

  @override
  String get manualServer => 'Manuell verbinden';

  @override
  String get serverAddress => 'Serveradresse';

  @override
  String get portInAddress =>
      'Geben Sie bei Bedarf einen eigenen Port in der Adresse an.';

  @override
  String get accessToken => 'Zugriffstoken';

  @override
  String get addSource => 'Medienquelle hinzufügen';

  @override
  String get editSource => 'Medienquelle bearbeiten';

  @override
  String get type => 'Typ';

  @override
  String get optionalName => 'Name (optional)';

  @override
  String get chooseFolder => 'Ordner auswählen';

  @override
  String get folderAccessHelp =>
      'Wählen Sie einen Ordner aus, auf den diese App zugreifen darf.';

  @override
  String get loadSourcesFailed =>
      'Die Quellen konnten nicht geladen werden. Versuchen Sie es erneut.';

  @override
  String get filePlayFailed => 'Diese Datei konnte nicht abgespielt werden.';

  @override
  String get backToParent => 'Zurück zum übergeordneten Ordner';

  @override
  String get disableSourceConfirm => 'Medienquelle deaktivieren?';

  @override
  String get disable => 'Deaktivieren';

  @override
  String get toggleSourceFailed =>
      'Der Status der Quelle konnte nicht geändert werden. Versuchen Sie es erneut.';

  @override
  String get connectionFailed => 'Verbindung fehlgeschlagen.';

  @override
  String get deleteSourceFailed =>
      'Die Quelle konnte nicht gelöscht werden. Versuchen Sie es erneut.';

  @override
  String get folderEmpty => 'Keine anzeigbaren Medien in diesem Ordner.';

  @override
  String get addSourceShort => 'Quelle hinzufügen';

  @override
  String get playerClosed => 'Der Player ist geschlossen';

  @override
  String get historySaveFailed =>
      'Der Wiedergabeverlauf konnte nicht gespeichert werden. Die Wiedergabe kann fortgesetzt werden.';

  @override
  String get adjustFailed =>
      'Anpassung fehlgeschlagen. Versuchen Sie es erneut.';

  @override
  String get audioTrack => 'Audiospur';

  @override
  String get noAudioTracks => 'Keine auswählbaren Audiospuren';

  @override
  String get plDefaultAudioTrackOnly =>
      'Dieser Fernseher spielt die Standard-Audiospur des Videos ab';

  @override
  String get subtitleTrack => 'Untertitel';

  @override
  String get noSubtitleTracks => 'Keine auswählbaren Untertitel';

  @override
  String get subtitleOff => 'Untertitel aus';

  @override
  String numberedSubtitleTrack(int id) {
    return 'Untertitel $id';
  }

  @override
  String get playbackCommandFailed =>
      'Wiedergabe fehlgeschlagen. Öffnen Sie das Video erneut.';

  @override
  String get openFileFailed =>
      'Die Datei konnte nicht geöffnet werden. Wählen Sie erneut eine aus.';

  @override
  String get stopPlaybackFailed =>
      'Die Wiedergabe konnte nicht beendet werden. Gehen Sie noch einmal zurück.';

  @override
  String get volume => 'Lautstärke';

  @override
  String get brightness => 'Helligkeit';

  @override
  String rewind(int seconds) {
    return '$seconds Sekunden zurück';
  }

  @override
  String get pause => 'Pausieren';

  @override
  String get play => 'Abspielen';

  @override
  String forward(int seconds) {
    return '$seconds Sekunden vor';
  }

  @override
  String get playbackSpeed => 'Wiedergabegeschwindigkeit';

  @override
  String get morePlaybackSettings => 'Weitere Wiedergabeeinstellungen';

  @override
  String get lockControls => 'Bedienelemente sperren';

  @override
  String get playerVolume => 'Player-Lautstärke';

  @override
  String get playerEmpty => 'Öffnen Sie ein Video, um es anzusehen';

  @override
  String get back => 'Zurück';

  @override
  String get playbackFailed =>
      'Die Datei konnte nicht abgespielt werden. Prüfen Sie die Datei oder wählen Sie eine andere aus.';

  @override
  String get boost => 'Vorübergehend 2× · Zum Zurücksetzen loslassen';

  @override
  String get unlockControls => 'Bedienelemente entsperren';

  @override
  String get saving => 'Wird gespeichert…';

  @override
  String get loading => 'Wird geladen…';

  @override
  String watchProgress(int position, int duration) {
    return '$position / $duration Min. angesehen';
  }

  @override
  String metadataProgressLabel(int done, int total) {
    return 'Medieninformationen werden gesucht $done/$total';
  }

  @override
  String watchedMinutes(int minutes) {
    return ' · $minutes Min. angesehen';
  }

  @override
  String localResource(String progress) {
    return 'Lokale Datei (Zugriff wird bei der Wiedergabe geprüft)$progress';
  }

  @override
  String setupResource(String progress) {
    return 'Quelle einrichten oder aktivieren$progress';
  }

  @override
  String removeBindingDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sind $count Elemente',
      one: 'ist 1 Element',
    );
    return 'Mit dieser Quelle $_temp0 verknüpft. Beim Entfernen werden Dateieinträge, Wiedergabefortschritt und Medieninformationen zu Elementen gelöscht, die nur hier gefunden wurden. Die Originaldateien bleiben erhalten.';
  }

  @override
  String disableSourceDescription(int playing, int running) {
    return '$playing Wiedergaben aktiv, $running Anfragen in Bearbeitung. Laufende Wiedergaben können beendet werden. Neue Anfragen nimmt diese Quelle nicht mehr an. Einstellungen, Favoriten und erzeugte Dateien bleiben erhalten.';
  }

  @override
  String deleteSourceDescription(int fileSources, int playing, int running) {
    return 'Die Verbindungseinstellungen, Anmeldedaten und $fileSources Dateiquellen mit Dateieinträgen, Wiedergabefortschritt und Medieninformationen werden gelöscht. Die Originaldateien bleiben erhalten. Aktive Wiedergaben ($playing) und laufende Anfragen ($running) können abgeschlossen werden.';
  }

  @override
  String deleteNamedSource(String name) {
    return '$name löschen?';
  }

  @override
  String numberedAudioTrack(int id) {
    return 'Audiospur $id';
  }

  @override
  String remainingTime(String time) {
    return 'Noch $time';
  }

  @override
  String readSpeed(String speed) {
    return '$speed MB/s';
  }

  @override
  String get plRemoteBadge => 'Fernzugriff';

  @override
  String get plRemoteBadgeTip =>
      'Streaming über Fernzugriff. Verbraucht Server-Datenvolumen.';

  @override
  String get notVerified => 'Noch nicht geprüft';

  @override
  String get disabled => 'Deaktiviert';

  @override
  String get pendingApply => 'Ausstehend';

  @override
  String get applied => 'Angewendet';

  @override
  String get applyFailed => 'Konnte nicht angewendet werden';

  @override
  String get credentialsMissing => 'Anmeldung erforderlich';

  @override
  String get credentialsReady => 'Zugangsdaten gespeichert';

  @override
  String get localSource => 'Lokaler Ordner';

  @override
  String get credentialsUnknown => 'Status der Zugangsdaten unbekannt';

  @override
  String get screenOrientation => 'Bildschirmausrichtung';

  @override
  String get orientationSystem => 'Wie System';

  @override
  String get orientationPortrait => 'Hochformat';

  @override
  String get orientationLandscape => 'Querformat';

  @override
  String get videoRotation => 'Videodrehung';

  @override
  String get rotationOriginal => 'Original (0°)';

  @override
  String get sourceReady => 'Bereit';

  @override
  String get sourceConnectionFailed => 'Verbindung fehlgeschlagen';

  @override
  String get sourceInitialized => 'Bereit zum Verbindungstest';

  @override
  String get sourceSaved => 'Gespeichert · noch nicht geprüft';

  @override
  String get credentialsNotRequired => 'Keine Zugangsdaten erforderlich';

  @override
  String get credentialsUnverified =>
      'Zugangsdaten gespeichert · Noch nicht geprüft';

  @override
  String get credentialsExpiring => 'Token läuft innerhalb von 7 Tagen aus';

  @override
  String get credentialsExpired => 'Token abgelaufen';

  @override
  String get credentialsRejected =>
      'Authentifizierung fehlgeschlagen · Zugangsdaten aktualisieren';

  @override
  String get credentialsVerified => 'Verbindung geprüft';

  @override
  String get playbackPosition => 'Wiedergabeposition';

  @override
  String get shadHours => 'Stunden';

  @override
  String get shadMinutes => 'Minuten';

  @override
  String get shadSeconds => 'Sekunden';

  @override
  String get shadPeriod => 'Tageshälfte';

  @override
  String get shadMorning => 'AM';

  @override
  String get shadSelectDate => 'Datum auswählen';

  @override
  String get shadCut => 'Ausschneiden';

  @override
  String get shadCopy => 'Kopieren';

  @override
  String get shadPaste => 'Einfügen';

  @override
  String get shadSelectAll => 'Alles auswählen';

  @override
  String get shadDone => 'Fertig';

  @override
  String scanFoundMedia(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Mediendateien gefunden',
      one: '1 Mediendatei gefunden',
    );
    return '$_temp0';
  }

  @override
  String get detailOverview => 'Handlung';

  @override
  String get detailCast => 'Besetzung';

  @override
  String get detailDirectors => 'Regie';

  @override
  String seasonLabel(int n) {
    return 'Staffel $n';
  }

  @override
  String episodeLabel(int n) {
    return 'Folge $n';
  }

  @override
  String get detailNoEpisodes => 'Noch keine abspielbaren Folgen.';

  @override
  String get detailExtras => 'Extras';

  @override
  String get metadata => 'Metadaten';

  @override
  String get metadataIdentify => 'Identifizieren oder neu zuordnen';

  @override
  String get metadataImport => 'NFO und Bilder aus diesem Ordner importieren';

  @override
  String get metadataRefresh => 'Zugeordnete Metadaten aktualisieren';

  @override
  String get metadataSource => 'Herkunft der Felder';

  @override
  String get metadataFilename => 'Dateiname';

  @override
  String get metadataQuery => 'Titel oder Name';

  @override
  String get metadataYear => 'Jahr (optional)';

  @override
  String get metadataProviderId => 'TMDB-ID (optional)';

  @override
  String get metadataLanguage => 'Sprache der Metadaten';

  @override
  String get metadataToken => 'TMDB-Lesezugriffstoken';

  @override
  String get metadataConfigure => 'TMDB einrichten';

  @override
  String get metadataPrivacy =>
      'Medien werden automatisch erkannt. Nur Titel, Jahre, IDs und Sprache werden an TMDB gesendet.';

  @override
  String get metadataSaved => 'TMDB-Konfiguration gespeichert';

  @override
  String get metadataCandidates => 'Titel auswählen';

  @override
  String get metadataChooseChildren => 'Staffel und Folge auswählen';

  @override
  String get metadataConfirm => 'Zuordnung bestätigen';

  @override
  String get metadataKeepLocks =>
      'Gesperrte Angaben, Bilder, Wiedergabefortschritt und Medienversionen bleiben erhalten.';

  @override
  String get metadataOverview => 'Handlung';

  @override
  String get metadataOriginalTitle => 'Originaltitel';

  @override
  String get metadataGenres => 'Genres';

  @override
  String get metadataEdit => 'Angaben bearbeiten und sperren';

  @override
  String get metadataRestore => 'Automatischen Wert verwenden';

  @override
  String get metadataArtwork => 'Poster auswählen';

  @override
  String get metadataArtworkLocked => 'Poster gesperrt';

  @override
  String get metadataReset => 'Zuordnung zurücksetzen';

  @override
  String get metadataResetDescription =>
      'Importierte Angaben und ihre Zuordnung werden entfernt. Ihre Änderungen, gesperrte Bilder und Wiedergabedaten bleiben erhalten.';

  @override
  String get metadataClearCache => 'Bildcache leeren';

  @override
  String get metadataBatch => 'Metadaten für die gesamte Mediathek importieren';

  @override
  String get metadataBatchDone =>
      'Metadatenimport für die Mediathek abgeschlossen. Den Status finden Sie beim jeweiligen Element.';

  @override
  String get metadataUnmatched => 'Keine passenden Metadaten gefunden';

  @override
  String get metadataAwaiting => 'Zuordnung auswählen';

  @override
  String get metadataCompleted => 'Metadaten gespeichert';

  @override
  String get metadataCancelled =>
      'Abgebrochen oder unterbrochen; gespeicherte Informationen bleiben erhalten';

  @override
  String get metadataBusy => 'Metadaten werden abgerufen…';

  @override
  String get metadataNotStarted => 'Nicht erkannt';

  @override
  String get metadataFailed =>
      'Metadaten konnten nicht gelesen werden. Bestehende Medien bleiben verfügbar.';

  @override
  String get metadataConflict =>
      'Die Medienangaben verweisen auf verschiedene Titel. Wählen Sie die richtige Zuordnung aus.';

  @override
  String get metadataStale =>
      'Die Informationen haben sich während des Suchvorgangs geändert. Suchen Sie erneut.';

  @override
  String get metadataAuth =>
      'Richten Sie ein gültiges TMDB-Lesezugriffstoken ein.';

  @override
  String get metadataOffline =>
      'Netzwerkanfrage fehlgeschlagen. Versuchen Sie es erneut, sobald Sie verbunden sind.';

  @override
  String get metadataPermission =>
      'Die Quelle erlaubt das Lesen dieses Anhangs nicht.';

  @override
  String get metadataRateLimited =>
      'Zu viele TMDB-Anfragen. Versuchen Sie es später erneut.';

  @override
  String get metadataMissingSource => 'Quelldatei fehlt';

  @override
  String get metadataForgetToken => 'TMDB-Token entfernen';

  @override
  String get metadataTokenSaved => 'TMDB-Token auf diesem Gerät gespeichert.';

  @override
  String get metadataTokenMissing => 'Kein TMDB-Token eingerichtet.';

  @override
  String get metadataTokenStatusSaved => 'Gespeichert';

  @override
  String get metadataTokenStatusMissing => 'Nicht eingerichtet';

  @override
  String get metadataSearch => 'TMDB durchsuchen';

  @override
  String get aiAssistant => 'Assistent';

  @override
  String get aiPrivacyNotice =>
      'Ihre Nachrichten, der ausgewählte Kontext und die Werkzeugergebnisse werden an den von Ihnen eingerichteten Modellanbieter gesendet.';

  @override
  String get aiWelcome =>
      'Bitten Sie mich, Medien zu finden, weiterzuschauen oder die Wiedergabe zu steuern. Richten Sie zuerst ein Modell ein.';

  @override
  String get aiYou => 'Sie';

  @override
  String get aiToolResult => 'Werkzeugergebnis';

  @override
  String get aiConfirmAction => 'Diese Änderung bestätigen';

  @override
  String get aiApprove => 'Genehmigen';

  @override
  String get aiInputHint => 'Was möchten Sie ansehen?';

  @override
  String get aiStop => 'Generierung stoppen';

  @override
  String get aiSend => 'Senden';

  @override
  String get aiToolFailed => 'Werkzeug wurde nicht abgeschlossen';

  @override
  String get aiConfigureFirst =>
      'Geben Sie in den Modelleinstellungen die API-URL, den Modellnamen und den API-Schlüssel ein.';

  @override
  String get aiSendFailed =>
      'Senden nicht möglich. Prüfen Sie die Länge der Eingabe und versuchen Sie es erneut.';

  @override
  String get aiCancelled =>
      'Generierung gestoppt. Abgeschlossene Aktionen bleiben erhalten.';

  @override
  String get aiTimeout =>
      'Zeitüberschreitung bei der Anfrage. Abgeschlossene Aktionen bleiben erhalten.';

  @override
  String get aiBudgetReached =>
      'Limit für diese Runde erreicht. Fertige Ergebnisse bleiben erhalten.';

  @override
  String get aiProviderFailed =>
      'Die Modellanfrage ist fehlgeschlagen. Prüfen Sie API-Schlüssel, URL und Modell.';

  @override
  String get aiInterrupted =>
      'Die App wurde vor dem Abschluss geschlossen. Aktionen werden nicht erneut ausgeführt.';

  @override
  String aiTokenUsage(int count) {
    return 'Gemeldete Token: $count';
  }

  @override
  String get aiModelSettings => 'Modelleinstellungen';

  @override
  String get aiProviderDescription =>
      'OpenAI-kompatible API. Schlüssel werden nur auf diesem Gerät gespeichert.';

  @override
  String get aiEndpoint => 'API-URL';

  @override
  String get aiModel => 'Modellname';

  @override
  String get aiApiKey => 'API-Schlüssel';

  @override
  String get aiKeyRequired => 'API-Schlüssel eingeben';

  @override
  String get aiKeySaved =>
      'Leer lassen, um den gespeicherten Schlüssel zu behalten';

  @override
  String get aiSaveFailed =>
      'Speichern nicht möglich. Prüfen Sie die Konfiguration und den Zugriff auf den Anmeldedatenspeicher des Systems.';

  @override
  String aiExecuting(String name) {
    return '$name wird ausgeführt…';
  }

  @override
  String get aiAuthenticationFailed =>
      'Authentifizierung fehlgeschlagen. Prüfen Sie, ob API-Schlüssel und URL vom selben Anbieter stammen.';

  @override
  String get aiRateLimited =>
      'Anfragelimit des Anbieters erreicht. Versuchen Sie es später erneut.';

  @override
  String get aiRequestRateLimited =>
      'Zu viele Anfragen. Warten Sie eine Minute und versuchen Sie es erneut.';

  @override
  String get aiDailyQuotaExceeded =>
      'Das heutige kostenlose Kontingent ist aufgebraucht. Versuchen Sie es morgen erneut oder verwenden Sie in den Einstellungen Ihren eigenen Modelldienst.';

  @override
  String get aiProviderBusy =>
      'Der Modelldienst ist ausgelastet. Versuchen Sie es später erneut.';

  @override
  String get aiProtocolMismatch =>
      'Diese API-URL oder dieses Modell unterstützt die Anfrage nicht. Sehen Sie sich die Ergebnisse des Verbindungstests an.';

  @override
  String get aiTextToolCall =>
      'Das Modell hat Werkzeugaufrufe auch nach erneutem Versuch als Text zurückgegeben. Prüfen Sie, ob Modell und API Werkzeugaufrufe unterstützen.';

  @override
  String get metadataAutomaticQueued => 'Wartet auf automatische Erkennung';

  @override
  String get metadataAutomaticWaitingConfig =>
      'Fügen Sie ein gültiges TMDB-Token hinzu, um Medieninformationen automatisch zu finden. Lokaler NFO-Import und Wiedergabe sind weiterhin möglich.';

  @override
  String get metadataAutomaticRetry => 'Unvollendete Suchen erneut versuchen';

  @override
  String metadataAutomaticStatus(
    int queued,
    int running,
    int waiting,
    int failed,
  ) {
    return 'Hintergrundsuche · $queued vorgemerkt · $running in Arbeit · $waiting warten auf Auswahl · $failed fehlgeschlagen';
  }

  @override
  String get fileSources => 'Dateiquellen';

  @override
  String get nameFileSource => 'Dateiquelle benennen';

  @override
  String get fileSourceEnable => 'Aktivieren';

  @override
  String get fileSourceDisable => 'Deaktivieren';

  @override
  String get fileSourceDisabled => 'Deaktiviert';

  @override
  String get noFileSources =>
      'Noch keine Dateiquellen. Fügen Sie einen Ordner hinzu, um Ihre Mediathek aufzubauen.';

  @override
  String get removeFileSourceConfirm => 'Diese Dateiquelle entfernen?';

  @override
  String get libraryEmptyNoMedia =>
      'Keine Medien gefunden. Scannen Sie erneut oder prüfen Sie die Dateinamen.';

  @override
  String get chooseFolderDescription =>
      'Wählen Sie einen Ordner als Dateiquelle aus. Der Scan fügt Medien zur Mediathek hinzu, ohne sie herunterzuladen.';

  @override
  String get confirmFolder => 'Diesen Ordner verwenden';

  @override
  String get libraryNoFileSources =>
      'Noch keine Dateiquellen. Fügen Sie unter „Quellen“ einen Ordner zu einer Verbindung hinzu.';

  @override
  String get sourceTabConnections => 'Verbindungen';

  @override
  String get sourceTabFileSources => 'Dateiquellen';

  @override
  String get aiNewChat => 'Neue Unterhaltung';

  @override
  String get aiChatHistory => 'Unterhaltungen';

  @override
  String get aiShowMedia => 'Startseiteninhalte anzeigen';

  @override
  String get aiExpandChat => 'Auf der Startseite erweitern';

  @override
  String get aiLatest => 'Zum neuesten Beitrag';

  @override
  String get aiDraftNext =>
      'Antwort läuft. Sie können Ihre nächste Nachricht schon entwerfen.';

  @override
  String get aiSuggestMedia => 'Hilf mir, einen Film zu finden';

  @override
  String get aiSuggestResume => 'Wo habe ich aufgehört?';

  @override
  String get aiToolPreparing => 'Wird vorbereitet';

  @override
  String get aiToolRunning => 'Wird ausgeführt';

  @override
  String get aiToolWaiting => 'Warten auf Bestätigung';

  @override
  String get aiToolSucceeded => 'Abgeschlossen';

  @override
  String get aiToolCancelled => 'Nicht ausgeführt oder abgebrochen';

  @override
  String get aiActionExpired =>
      'Diese Aktion ist nicht mehr verfügbar. Wählen Sie erneut.';

  @override
  String get aiRemoteImageBlocked => 'Externes Bild wurde nicht geladen';

  @override
  String get aiOpenLink => 'Externen Link öffnen?';

  @override
  String get aiLinkBlocked => 'Dieser Link kann nicht geöffnet werden';

  @override
  String get aiTaskSubmitted => 'Aufgabe übermittelt';

  @override
  String get aiPartialFailure => 'Einige Quellen sind nicht verfügbar';

  @override
  String get aiMoreResults =>
      'Weitere Ergebnisse sind verfügbar. Bitten Sie um die nächste Seite.';

  @override
  String get aiNoResults => 'Keine passenden Ergebnisse';

  @override
  String get aiUntitledChat => 'Neue Unterhaltung';

  @override
  String get aiHistoryEmpty => 'Noch keine Unterhaltungen';

  @override
  String get aiReplying => 'Antwortet…';

  @override
  String get aiToolSummary =>
      'Aktionen und Ergebnisse stammen von Diensten auf diesem Gerät';

  @override
  String get aiEarlier => 'Frühere Nachrichten laden';

  @override
  String get anonymousHelp =>
      'Benutzername und Passwort für den anonymen Zugriff leer lassen.';

  @override
  String get s3AccessKey => 'Access Key ID';

  @override
  String get s3SecretKey => 'Secret Access Key';

  @override
  String get s3AnonymousHelp =>
      'Öffentliche Buckets benötigen keine Schlüssel.';

  @override
  String get s3Region => 'Region (optional, Standard us-east-1)';

  @override
  String get s3PathHint => 'bucket/optionales-Präfix, z. B. media/movies';

  @override
  String get remotePathHint =>
      'z. B. media/movies; für das Stammverzeichnis leer lassen';

  @override
  String get dlnaSearch => 'Lokales Netzwerk durchsuchen';

  @override
  String get dlnaSearching => 'Suche läuft…';

  @override
  String get dlnaNoDevices =>
      'Keine Medienserver gefunden. Sie können die URL der Gerätebeschreibung manuell eingeben.';

  @override
  String get lanDiscoveryNoServices =>
      'Im lokalen Netzwerk wurden keine Dienste gefunden. Sie können die Serveradresse manuell eingeben.';

  @override
  String get dlnaDevice => 'Gerät';

  @override
  String get dlnaAddress => 'URL der Gerätebeschreibung';

  @override
  String get dlnaAddressHelp =>
      'Wird ausgefüllt, wenn Sie ein gefundenes Gerät auswählen; manuelle Eingabe ist ebenfalls möglich.';

  @override
  String get aiOpenExternal => 'Link öffnen';

  @override
  String get serverBrowseAll => 'Alle';

  @override
  String get serverUnavailable => 'Dieser Server ist nicht erreichbar';

  @override
  String get serverEmpty => 'Hier ist noch nichts vorhanden';

  @override
  String get serverLoadMore => 'Mehr laden';

  @override
  String get localLibrary => 'Lokale Mediathek';

  @override
  String get remoteHomeAccess => 'Heim-Fernzugriff';

  @override
  String get remoteProxy => 'Dienst (frpc proxy)';

  @override
  String get remoteNoProxies =>
      'Keine Ferndienste verfügbar. Treten Sie unter „Einstellungen → Teilen und Synchronisieren“ einem Bereich bei und aktualisieren Sie die Ferndienste.';

  @override
  String remoteProxyMissing(String name) {
    return '$name (fehlt in den App-Einstellungen)';
  }

  @override
  String get remoteLanAddress => 'HTTPS-Adresse des gekoppelten LAN-Dienstes';

  @override
  String get remoteLanFingerprint => 'SHA-256 des LAN-Dienstzertifikats';

  @override
  String get remoteLanIdentityHelp =>
      'Bestätigen Sie den 64-stelligen hexadezimalen Fingerabdruck über einen vertrauenswürdigen Kanal. Das Zertifikat muss außerdem die Vertrauensprüfung des Systems bestehen.';

  @override
  String get remoteAutomatic => 'Automatisch: geprüftes LAN, sonst Fernzugriff';

  @override
  String get remoteLocalOnly => 'Nur LAN';

  @override
  String get remoteRemoteOnly => 'Nur Fernzugriff';

  @override
  String get developerMode => 'Entwicklermodus';

  @override
  String get developerModeDescription => 'Debug-Werkzeuge anzeigen.';

  @override
  String get debugToolsSwitch => 'Debug-Werkzeuge';

  @override
  String get developerEntryUnlocked =>
      'Die Entwickleroptionen werden jetzt in den Einstellungen angezeigt.';

  @override
  String get developerEntryAlreadyUnlocked =>
      'Die Entwickleroptionen werden bereits angezeigt.';

  @override
  String developerUnlockRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mal',
      one: '1 Mal',
    );
    return 'Noch $_temp0 tippen, um die Entwickleroptionen einzublenden';
  }

  @override
  String get metadataConfigureInSettings =>
      'Fügen Sie unter „Einstellungen → TMDB“ ein Lesezugriffstoken hinzu, um zu suchen.';

  @override
  String get scrapeManagement => 'Importierte Medieninformationen';

  @override
  String get scrapedCount => 'Elemente mit importierten Informationen';

  @override
  String scrapedCountValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente',
      one: '1 Element',
    );
    return '$_temp0';
  }

  @override
  String get scrapeStorage => 'Belegter Speicher';

  @override
  String scrapeStorageDetail(String database, String artwork) {
    return 'Datenbank $database · Bildcache $artwork';
  }

  @override
  String get scrapeLoading => 'Wird berechnet…';

  @override
  String get scrapeClear => 'Importierte Medieninformationen löschen';

  @override
  String get scrapeClearHint =>
      'Löscht TMDB- und NFO-Angaben sowie zwischengespeicherte Poster.';

  @override
  String get scrapeClearTitle => 'Importierte Medieninformationen löschen?';

  @override
  String get scrapeClearDescription =>
      'TMDB- und NFO-Informationen, Zuordnungen und heruntergeladene Poster werden endgültig gelöscht. Videodateien, Wiedergabefortschritt, Serverinformationen und eigene Änderungen bleiben erhalten. Ist TMDB eingerichtet, startet die automatische Suche erneut.';

  @override
  String get scrapeCleared => 'Importierte Medieninformationen gelöscht.';

  @override
  String get scrapeClearFailed =>
      'Löschen nicht möglich. Versuchen Sie es später erneut.';

  @override
  String get artworkCacheLimit => 'Limit für Bildcache';

  @override
  String get artworkCacheLimitDescription =>
      'Entfernt bei vollem Cache die ältesten Downloads. Gesperrte Bilder bleiben erhalten.';

  @override
  String get metadataProgressDone =>
      'Suche nach Medieninformationen abgeschlossen';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get addFileSourceShort => 'Ordner hinzufügen';

  @override
  String shelfViewAll(int count) {
    return 'Alle · $count';
  }

  @override
  String get recentlyAdded => 'Kürzlich hinzugefügt';

  @override
  String get homeFeatured => 'Empfehlungen';

  @override
  String get homeHeroDetails => 'Details';

  @override
  String get detailResume => 'Fortsetzen';

  @override
  String detailResumeEpisode(int season, int episode) {
    return 'S$season · F$episode fortsetzen';
  }

  @override
  String get detailMovieParts => 'Filmteile';

  @override
  String moviePartNumber(int number) {
    return 'Teil $number';
  }

  @override
  String detailPlayEpisode(int season, int episode) {
    return 'S$season · F$episode abspielen';
  }

  @override
  String detailMinutesLeft(int n) {
    return 'Noch $n Min.';
  }

  @override
  String detailVersionTag(String tag) {
    return 'Version · $tag';
  }

  @override
  String get detailStarring => 'Mit';

  @override
  String get detailSource => 'Quelle';

  @override
  String get detailMore => 'Mehr';

  @override
  String get tvShows => 'Serien';

  @override
  String seasonCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Staffeln',
      one: '1 Staffel',
    );
    return '$_temp0';
  }

  @override
  String seasonEpisodeShort(int season, int episode) {
    return 'S$season F$episode';
  }

  @override
  String get detailCastAndCrew => 'Besetzung und Crew';

  @override
  String get detailGenres => 'Genres';

  @override
  String get detailCollection => 'Filmreihe';

  @override
  String get detailVersions => 'Versionen';

  @override
  String get detailViewAll => 'Alle anzeigen';

  @override
  String get detailScrollStart => 'Zurück zum Anfang';

  @override
  String get detailScrollEnd => 'Zum Ende springen';

  @override
  String detailEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Folgen',
      one: '1 Folge',
    );
    return '$_temp0';
  }

  @override
  String detailMovieCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Filme',
      one: '1 Film',
    );
    return '$_temp0';
  }

  @override
  String detailRuntime(int n) {
    return '$n Min.';
  }

  @override
  String get markWatched => 'Als gesehen markieren';

  @override
  String get markUnwatched => 'Als nicht gesehen markieren';

  @override
  String get aiMore => 'Mehr';

  @override
  String get aiGreeting => 'Was möchten Sie heute Abend ansehen?';

  @override
  String get aiSuggestTonight => 'Empfiehl mir einen Film für heute Abend';

  @override
  String get aiSuggestContinue =>
      'Weiterschauen, was ich zuletzt angesehen habe';

  @override
  String get aiSuggestSciFi =>
      'Welche Science-Fiction-Titel sind in meiner Mediathek?';

  @override
  String get aiTestConnection => 'Verbindung testen';

  @override
  String get aiCheckingConnection => 'Verbindung wird getestet…';

  @override
  String get aiConnectionOk =>
      'Verbindungstest bestanden (noch nicht gespeichert). Tippen Sie zum Übernehmen auf „Speichern“.';

  @override
  String get aiConnectionOkNoTools =>
      'Verbindungstest ohne Werkzeugunterstützung bestanden (noch nicht gespeichert). Tippen Sie zum Übernehmen auf „Speichern“.';

  @override
  String get aiInvalidSettings =>
      'Geben Sie eine gültige HTTPS-API-URL und einen Modellnamen ein.';

  @override
  String get remoteConnectionMode => 'Verbindungsmodus';

  @override
  String get ffmpegSnapshotDebug => 'FFmpeg-Standbild-Debugging';

  @override
  String get ffmpegSnapshotAgain => 'Weiteres aufnehmen';

  @override
  String ffmpegSnapshotAt(String time, String duration) {
    return 'Bild bei $time von $duration';
  }

  @override
  String ffmpegSnapshotFailed(String reason) {
    return 'Standbild fehlgeschlagen ($reason).';
  }

  @override
  String get ffmpegUnavailable =>
      'Die FFmpeg-Verarbeitung ist in diesem Build nicht verfügbar.';

  @override
  String get asrDebugTitle => 'Audio- und Untertitel-Debugging';

  @override
  String get asrChooseEpisode => 'Folge auswählen';

  @override
  String get asrSectionResource => 'Aktuelle Ressource';

  @override
  String get asrSectionInput => 'Eingabe';

  @override
  String get asrSectionBackend => 'Erkennung';

  @override
  String get asrSectionActions => 'Aktionen';

  @override
  String get asrSectionStatus => 'Status';

  @override
  String get asrSectionAudio => 'Audioergebnis';

  @override
  String get asrSectionSubtitles => 'Untertitel';

  @override
  String get asrSectionDebug => 'Debuginformationen';

  @override
  String get asrTitle => 'Titel';

  @override
  String get asrEpisode => 'Folge';

  @override
  String get asrVersion => 'Version';

  @override
  String get asrDuration => 'Dauer';

  @override
  String get asrUnknown => 'Unbekannt';

  @override
  String get asrStart => 'Start (s oder mm:ss)';

  @override
  String get asrEnd => 'Ende (s oder mm:ss)';

  @override
  String get asrWhole => 'Ganze Folge';

  @override
  String get asrRangeHint =>
      'Die ersten 60 Sekunden sind ausgewählt. Wählen Sie „Ganze Folge“, um alles zu verarbeiten.';

  @override
  String get asrWholeUnavailable =>
      'Die Dauer ist unbekannt. Wählen Sie einen zu verarbeitenden Abschnitt aus.';

  @override
  String get asrRangeInvalid =>
      'Die Endzeit muss nach der Startzeit und innerhalb der Videodauer liegen.';

  @override
  String asrChannels(int n) {
    return '$n Kanäle';
  }

  @override
  String get asrNotDecodable => 'nicht dekodierbar';

  @override
  String get asrEmbedded => 'Auf dem Gerät';

  @override
  String get asrHttp => 'HTTP-Dienst';

  @override
  String get asrNoBackends =>
      'Richten Sie einen Erkennungsdienst oder ein Modell ein.';

  @override
  String get asrChecking => 'Wird geprüft…';

  @override
  String asrBackendReady(String engine, String revision) {
    return 'Bereit · $engine · Modell $revision';
  }

  @override
  String asrBackendUnavailable(String reason) {
    return 'Nicht verfügbar: $reason';
  }

  @override
  String get asrExtractOnly => 'Nur Audio extrahieren';

  @override
  String get asrExtractAndTranscribe =>
      'Audio extrahieren und Untertitel erstellen';

  @override
  String get asrStagePreparing => 'Medien werden vorbereitet';

  @override
  String get asrStageExtracting => 'Audio wird extrahiert';

  @override
  String get asrStageUploading => 'Wird hochgeladen';

  @override
  String get asrStageQueued => 'In der Warteschlange';

  @override
  String get asrStageTranscribing => 'Sprache wird erkannt';

  @override
  String get asrStageFormatting => 'Untertitel werden erstellt';

  @override
  String get asrCancelling => 'Wird abgebrochen…';

  @override
  String get asrCancelled => 'Abgebrochen';

  @override
  String get asrSucceeded => 'Abgeschlossen';

  @override
  String asrFailed(String reason) {
    return 'Fehlgeschlagen: $reason';
  }

  @override
  String get asrAudioTrack => 'Spur';

  @override
  String get asrAudioFormat => 'Format';

  @override
  String get asrAudioSize => 'Größe';

  @override
  String get asrAudioReused =>
      'Bereits mit denselben Einstellungen extrahiertes Audio wird verwendet';

  @override
  String get asrNoSpeech => 'In diesem Abschnitt wurde keine Sprache erkannt.';

  @override
  String get asrWholeResult => 'Ganze Folge';

  @override
  String asrPartialResult(String start, String end) {
    return 'Ausgewählter Abschnitt: $start – $end';
  }

  @override
  String get asrSave => 'Untertitel speichern';

  @override
  String get asrExport => 'Exportieren…';

  @override
  String get asrExported => 'Exportiert.';

  @override
  String get asrSaved =>
      'Gespeichert. Wählen Sie in der Untertitelliste den Eintrag „Erkannt“.';

  @override
  String get asrSavedPartial =>
      'Abschnitt gespeichert. Wählen Sie in der Untertitelliste den Eintrag „Erkannt“.';

  @override
  String get asrSaveHint =>
      'Speichern Sie vor dem Verlassen, um neue Untertitel zu behalten. Vorhandene Untertitel und die Wiedergabe bleiben unverändert.';

  @override
  String get asrTaskId => 'Aufgaben-ID';

  @override
  String get asrBackendLabel => 'Backend';

  @override
  String get asrModel => 'Modell';

  @override
  String get asrEngine => 'Engine';

  @override
  String get asrLanguage => 'Sprache (auto / zh / en …)';

  @override
  String get asrRemoteJob => 'Entfernte Aufgabe';

  @override
  String get asrError => 'Fehler';

  @override
  String get asrContinue => 'Fortfahren';

  @override
  String get asrWholeTitle => 'Gesamtes Video verarbeiten?';

  @override
  String asrWholeBody(String duration, String size) {
    return 'Dauer $duration, etwa $size Audio. Dies kann eine Weile dauern.';
  }

  @override
  String get asrUploadTitle => 'Audio an einen Erkennungsdienst hochladen?';

  @override
  String asrUploadBody(String host, String range, String insecure) {
    return 'Audio von $range wird zu $host hochgeladen. $insecure';
  }

  @override
  String get asrUploadInsecure =>
      'Dieser Dienst verwendet HTTP, Ihr Audio wird daher unverschlüsselt übertragen.';

  @override
  String get asrUploadAllow => 'Hochladen erlauben';

  @override
  String get asrUploadAuthorized => 'Hochladen erlaubt';

  @override
  String get asrErrorNoAudio => 'Diese Datei hat keine Audiospur.';

  @override
  String get asrErrorDurationUnknown => 'Dauer unbekannt.';

  @override
  String get asrErrorModelMissing => 'Modell nicht installiert.';

  @override
  String get asrErrorEngineUnavailable =>
      'Die Spracherkennung auf dem Gerät wird in dieser Version nicht unterstützt.';

  @override
  String get asrErrorUnreachable => 'Der Dienst ist nicht erreichbar.';

  @override
  String get asrErrorUnauthorized =>
      'Die Anmeldung beim Dienst ist fehlgeschlagen. Prüfen Sie das Zugriffstoken.';

  @override
  String get asrErrorUploadConsent =>
      'Das Hochladen zu diesem Dienst wurde nicht autorisiert.';

  @override
  String get asrErrorTls =>
      'Das Zertifikat des Dienstes konnte nicht überprüft werden.';

  @override
  String get asrErrorRemoteStream =>
      'Diese Quelle kann noch nicht lokal gelesen werden.';

  @override
  String get asrErrorTrackChanged =>
      'Die Datei wurde geändert. Wählen Sie die Audiospur erneut aus.';

  @override
  String get asrSettingsTitle => 'Spracherkennung';

  @override
  String get asrModelFooter =>
      'Laden Sie ein Modell herunter, um es zu verwenden. OpenPlayX prüft zuerst die Datei.';

  @override
  String get asrModelDownload => 'Herunterladen';

  @override
  String asrModelDownloading(String done, String total) {
    return 'Wird heruntergeladen $done / $total';
  }

  @override
  String get asrModelDownloadFailed =>
      'Der Download oder die Überprüfung der Datei ist fehlgeschlagen.';

  @override
  String get asrModelImport => 'Modelldatei importieren…';

  @override
  String get asrModelImportRejected =>
      'Größe oder Prüfsumme der Modelldatei stimmt nicht überein.';

  @override
  String get asrModelInstalled => 'Installiert';

  @override
  String get asrModelInUse => 'Installiert · Wird verwendet';

  @override
  String get asrModelNotInstalled => 'Nicht installiert';

  @override
  String get asrModelUse => 'Verwenden';

  @override
  String get asrModelRemove => 'Entfernen';

  @override
  String get asrServicesTitle => 'Erkennungsdienste';

  @override
  String get asrAddService => 'HTTP-Dienst hinzufügen';

  @override
  String get asrEditService => 'Dienst bearbeiten';

  @override
  String get asrRemoveService => 'Entfernen';

  @override
  String get asrServicePrivacy =>
      'Lädt Audio mit Ihrer Erlaubnis hoch, jedoch keine Videolinks oder NAS-Zugangsdaten.';

  @override
  String get asrServiceName => 'Name';

  @override
  String get asrServiceUrl => 'Dienst-URL';

  @override
  String get asrServiceToken => 'Zugriffstoken';

  @override
  String get asrServiceUrlInvalid =>
      'Geben Sie eine https://-URL ohne Anmeldedaten ein. http:// ist nur zulässig, wenn es unten erlaubt ist.';

  @override
  String get asrServiceInvalid => 'Prüfen Sie das Modell und die Sprache.';

  @override
  String get asrAllowHttp => 'Unverschlüsseltes HTTP erlauben (nur LAN)';

  @override
  String get asrAllowHttpHint =>
      'Audio wird unverschlüsselt übertragen. Die HTTPS-Zertifikatsprüfung wird nie deaktiviert.';

  @override
  String get asrInstallModel => 'Modell installieren oder auswählen';

  @override
  String get asrRecheck => 'Erneut prüfen';

  @override
  String asrTranscribeBlocked(String reason) {
    return 'Erkennung nicht verfügbar: $reason';
  }

  @override
  String get embeddedSubtitles => 'Eingebettete Untertitel';

  @override
  String get externalSubtitles => 'Externe Untertitel';

  @override
  String get recognizedSubtitles => 'Erkannte Untertitel';

  @override
  String get recognizedSubtitleBadge => 'Erkannt';

  @override
  String recognizedSubtitleTitle(String time) {
    return 'Gespeichert: $time';
  }

  @override
  String recognizedSubtitlePartial(String start, String end) {
    return 'Teilweise $start–$end';
  }

  @override
  String get recognizedSubtitleFull => 'Ganze Folge';

  @override
  String get addSourceConnection => 'Verbindung hinzufügen';

  @override
  String get sourcesDescription =>
      'Verbinden Sie einen Server, ein Cloud-Laufwerk oder einen Ordner.';

  @override
  String sourceActions(String name) {
    return 'Aktionen für $name';
  }

  @override
  String get browseSourceFiles => 'Dateien durchsuchen';

  @override
  String get sourceAwaitingVerification => 'Prüfung ausstehend';

  @override
  String sourceFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateiquellen',
      one: '1 Dateiquelle',
    );
    return '$_temp0';
  }

  @override
  String get sourceRootFolder => 'Stammordner';

  @override
  String get rescanFileSource => 'Erneut scannen';

  @override
  String plAbASet(String time) {
    return 'Punkt A bei $time gesetzt';
  }

  @override
  String get plAbClear => 'A-B-Schleife löschen';

  @override
  String get plAbCleared => 'A-B-Schleife gelöscht';

  @override
  String get plAbLoop => 'A-B-Schleife';

  @override
  String plAbLooping(String a, String b) {
    return 'Schleife $a – $b';
  }

  @override
  String get plAbSetA => 'Punkt A setzen';

  @override
  String get plAbSetB => 'Punkt B setzen';

  @override
  String get plAdvancedTools => 'Leiste mit erweiterten Werkzeugen';

  @override
  String get plAspectDefault => 'Standard';

  @override
  String get plAspectRatio => 'Seitenverhältnis';

  @override
  String get plAudioDelay => 'Audioverzögerung';

  @override
  String plBoosting(String speed) {
    return '$speed vorspulen · Loslassen für normales Tempo';
  }

  @override
  String get plDelayHint =>
      'Bei positiven Werten werden Ton oder Untertitel später ausgegeben.';

  @override
  String get plExitFullscreen => 'Vollbild beenden';

  @override
  String get plFaster => 'Schneller';

  @override
  String get plFitBest => 'Optimal anpassen';

  @override
  String get plFitFill => 'Füllen';

  @override
  String get plFitMode => 'Bildgröße';

  @override
  String get plFitOriginal => 'Originalgröße';

  @override
  String get plFullscreen => 'Vollbild';

  @override
  String get plGo => 'Los';

  @override
  String get plInfo => 'Info';

  @override
  String get plInfoDuration => 'Dauer';

  @override
  String get plInfoResolution => 'Auflösung';

  @override
  String get plInfoTitle => 'Titel';

  @override
  String get plJumpBackMedium => '1 Minute zurück';

  @override
  String get plJumpExtraShort => '3 Sekunden springen';

  @override
  String get plJumpForwardMedium => '1 Minute vorwärts';

  @override
  String get plJumpLong => '5 Minuten springen';

  @override
  String plJumpSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get plJumpToTime => 'Zu einer Zeitposition springen';

  @override
  String get plJumpToTimeInvalid =>
      'Geben Sie eine Zeit wie 1:23:45 oder 12:30 ein.';

  @override
  String get plLoadSubtitle => 'Untertiteldatei laden…';

  @override
  String get plLockShort => 'Sperren';

  @override
  String get plMediaInfo => 'Medieninformationen';

  @override
  String get plMenuAudio => 'Audio';

  @override
  String get plMenuPlayback => 'Wiedergabe';

  @override
  String get plMenuSubtitle => 'Untertitel';

  @override
  String get plMenuVideo => 'Video';

  @override
  String get plMenuView => 'Ansicht';

  @override
  String get plMute => 'Stummschalten';

  @override
  String get plMuted => 'Stummgeschaltet';

  @override
  String get plNextAudioTrack => 'Nächste Audiospur';

  @override
  String get plNextSubtitle => 'Nächster Untertitel';

  @override
  String get plNormalSpeed => 'Normale Geschwindigkeit';

  @override
  String get plOrientationShort => 'Drehen';

  @override
  String get plPicture => 'Bild';

  @override
  String get plPictureAndSound => 'Bild & Ton';

  @override
  String get plInvertColors => 'Farben umkehren';

  @override
  String get plInvertColorsOn => 'Ein';

  @override
  String get plInvertColorsOff => 'Aus';

  @override
  String get plInvertColorsUnavailable => 'Nicht verfügbar';

  @override
  String get plInvertColorsFailed =>
      'Die Farbumkehr des Videos konnte nicht geändert werden.';

  @override
  String get plRepeatMode => 'Wiederholung';

  @override
  String get plRepeatOff => 'Keine Wiederholung';

  @override
  String get plRepeatOne => 'Dieses Element wiederholen';

  @override
  String get plReset => 'Zurücksetzen';

  @override
  String get plSettingsAndEffects => 'Einstellungen und Effekte';

  @override
  String get plShortcuts => 'Tastenkürzel';

  @override
  String plShortcutJump(String time) {
    return '$time springen';
  }

  @override
  String get plSpeedFine => 'Tempo fein anpassen';

  @override
  String get plPreviousSubtitle => 'Vorheriger Untertitel';

  @override
  String get plShortcutFocus => 'Nächstes Bedienelement';

  @override
  String get plShortcutClose => 'Eine Ebene schließen oder zurück';

  @override
  String get plShortcutTimeline => 'Zeitleiste (zuerst mit Tab ansteuern)';

  @override
  String get plShortcutPreview => 'Position ansehen';

  @override
  String get plShortcutEnds => 'Anfang / Ende ansehen';

  @override
  String get plShortcutCommit => 'Zur Vorschau springen';

  @override
  String get plShortcutDiscard => 'Vorschau verwerfen';

  @override
  String get plShowPosition => 'Position anzeigen';

  @override
  String get plSleepEndOfItem => 'Ende des Titels';

  @override
  String get plSleepFinished => 'Der Sleep-Timer hat die Wiedergabe pausiert.';

  @override
  String plSleepMinutes(int minutes) {
    return '$minutes Minuten';
  }

  @override
  String get plSleepOff => 'Aus';

  @override
  String get plSleepShort => 'Ruhezustand';

  @override
  String get plSleepTimer => 'Sleep-Timer';

  @override
  String get plSlideToUnlock => 'Zum Entsperren nach rechts wischen';

  @override
  String get plSlower => 'Langsamer';

  @override
  String get plSnapshot => 'Standbild';

  @override
  String get plSnapshotFailed =>
      'Das Standbild konnte nicht gespeichert werden';

  @override
  String plSnapshotSaved(String path) {
    return 'Standbild gespeichert: $path';
  }

  @override
  String get plSnapshotSavedToPhotos => 'Standbild in Ihren Fotos gespeichert';

  @override
  String get plSnapshotPhotosDenied =>
      'OpenPlayX darf keine Fotos hinzufügen. Erlauben Sie es in den Systemeinstellungen und versuchen Sie es erneut.';

  @override
  String get plSpeedShort => 'Tempo';

  @override
  String get plStatistics => 'Statistiken';

  @override
  String get plStatsAudio => 'Audiopuffer: abgespielt / verloren';

  @override
  String get plStatsDemux => 'Demux-Bitrate';

  @override
  String get plStatsDecoding => 'Videodekodierung';

  @override
  String get plDecodingHardware => 'Hardware';

  @override
  String get plDecodingSoftware => 'Software';

  @override
  String get plDecodingUnknown => 'Unbekannt';

  @override
  String get plStatsFrames => 'Bilder: angezeigt / verloren';

  @override
  String get plStatsInput => 'Eingangsbitrate';

  @override
  String get plStatsOverlay => 'Statistik einblenden';

  @override
  String get plStatsRead => 'Lesegeschwindigkeit';

  @override
  String get plStop => 'Stoppen';

  @override
  String get plSubtitleDelay => 'Untertitelverzögerung';

  @override
  String get plSync => 'Synchronisieren';

  @override
  String get plTimeTooltip =>
      'Klick: Gesamt- oder Restzeit · Doppelklick: Zeitposition wählen';

  @override
  String get plToggleControls => 'Bedienelemente ein-/ausblenden';

  @override
  String get plToggleSubtitles => 'Untertitel ein/aus';

  @override
  String get plTrackAudio => 'Audio';

  @override
  String get plTracks => 'Audio & Untertitel';

  @override
  String get plTracksShort => 'Spuren';

  @override
  String get plTrackSubtitle => 'Untertitel';

  @override
  String get plTrackVideo => 'Video';

  @override
  String get plUnsupported => 'Für diesen Player nicht verfügbar';

  @override
  String get plZoom => 'Zoom';

  @override
  String get plZoomOriginal => 'Original';

  @override
  String get plMenuPlaybackControl => 'Wiedergabesteuerung';

  @override
  String plBoostingShort(String speed) {
    return '$speed vorspulen';
  }

  @override
  String get plSeekWaiting => 'Springe…';

  @override
  String get plSeekBuffering => 'Puffern…';

  @override
  String get plSeekFailed => 'Sprung fehlgeschlagen';

  @override
  String get plSeekTimedOut => 'Zeitüberschreitung beim Springen';

  @override
  String get plTooSlow =>
      'Dieses Video ist zu anspruchsvoll, um auf diesem Gerät flüssig zu laufen. Versuchen Sie eine Version mit niedrigerer Bitrate oder ein leistungsstärkeres Gerät.';

  @override
  String plTooSlowSwitch(String quality) {
    return 'Zu $quality wechseln';
  }

  @override
  String get plTooSlowSwitchLighter => 'Zu niedrigerer Bitrate wechseln';

  @override
  String get plLayerNotice =>
      'Dieses Video enthält eine Dolby-Vision-Erweiterungsebene (FEL). Dieses Gerät fügt sie nicht hinzu und spielt das Basisbild ab.';

  @override
  String get plLayerNoticeNever => 'Nicht mehr erinnern';

  @override
  String get plLayerNoticeOff =>
      'Hinweis deaktiviert. Sie können ihn unter „Einstellungen > Player“ wieder einschalten.';

  @override
  String get plStatsLayer => 'Dolby-Vision-Erweiterungsebene';

  @override
  String get plStatsLayerCombined => 'Hinzugefügt';

  @override
  String get plStatsLayerMissing => 'Nicht hinzugefügt';

  @override
  String get plPrefLayerNotice => 'Hinweis zur Dolby-Vision-Erweiterungsebene';

  @override
  String get plPrefLayerNoticeHint =>
      'Weist einmal pro Video darauf hin, wenn die Erweiterungsebene (FEL) nicht hinzugefügt wird.';

  @override
  String get plTooSlowDismiss => 'Verstanden';

  @override
  String get plTooSlowFailed => 'Version konnte nicht gewechselt werden';

  @override
  String plSeekDone(String time) {
    return 'Gesprungen zu $time';
  }

  @override
  String get plPreciseSeek => 'Genau positionieren';

  @override
  String get plSeekReleaseToCancel => 'Loslassen zum Abbrechen';

  @override
  String get plSeekOrigin => 'Ursprüngliche Position';

  @override
  String get plAtStart => 'Bereits am Anfang';

  @override
  String get plAtEnd => 'Bereits am Ende';

  @override
  String get plSwipeUpToLock => 'Zum Sperren nach oben wischen';

  @override
  String plSpeedLocked(String speed) {
    return 'Tempo auf $speed fixiert';
  }

  @override
  String get plExternalSubtitleShort => '+ Extern';

  @override
  String get listSeparator => ', ';

  @override
  String get remoteAccess => 'Fernzugriff';

  @override
  String get remoteHomeAndRoutes => 'Zuhause und Verbindungswege';

  @override
  String get remoteImportTitle => 'Fernzugriffskonfiguration importieren';

  @override
  String get remoteImportFooter =>
      'Fügen Sie die von Relay exportierte App-Konfiguration ein. Sie wird direkt nach dem Import wirksam.';

  @override
  String get remoteImportPlaceholder => 'App-Konfiguration (JSON)';

  @override
  String get remoteImport => 'Importieren';

  @override
  String get remoteImporting => 'Wird importiert…';

  @override
  String get remoteImported => 'Importiert und angewendet.';

  @override
  String get remoteClearConfirmTitle => 'Fernzugriffskonfiguration löschen?';

  @override
  String get remoteClearConfirmMessage =>
      'Entfernt die Fernzugriffskonfiguration und die Zugangsdaten von diesem Gerät. Importieren Sie sie erneut, um den Fernzugriff wiederherzustellen.';

  @override
  String get remoteClear => 'Löschen';

  @override
  String get remoteClearing => 'Wird gelöscht…';

  @override
  String get remoteCleared => 'Fernzugriffskonfiguration gelöscht.';

  @override
  String get remoteNotImported => 'Noch nicht importiert';

  @override
  String get remoteNotImportedHint =>
      'Tippen Sie auf „Importieren“, um eine Fernzugriffskonfiguration hinzuzufügen.';

  @override
  String get remoteServerName => 'Servername';

  @override
  String get remoteCredentials => 'Zugangsdaten';

  @override
  String get remoteCredentialsSecure =>
      'Im sicheren Speicher des Systems gespeichert';

  @override
  String get remoteProxyUnused => 'Von keiner Quelle verwendet';

  @override
  String remoteProxyUsedBy(String sources) {
    return 'Quellen: $sources';
  }

  @override
  String remoteProxyPort(int port) {
    return 'Port $port';
  }

  @override
  String get remoteConnectionDetails => 'Verbindungsdetails';

  @override
  String get remoteRelayServer => 'Relay-Server';

  @override
  String get remoteRelayFooter =>
      'Die gesamte App nutzt diese Verbindung gemeinsam. Die Zugangsdaten werden im sicheren Speicher des Systems aufbewahrt.';

  @override
  String get remoteAvailableServices => 'Verfügbare Dienste';

  @override
  String get remoteAvailableServicesFooter =>
      'Die Dienste werden vom aktuellen Bereich bereitgestellt. Wählen Sie unter „Medienquelle bearbeiten → Heim-Fernzugriff“ einen Dienst aus.';

  @override
  String get remoteNeedsAttention => 'Handlungsbedarf';

  @override
  String get remoteSourceProxyMissing =>
      'Dieser Dienst ist in diesem Bereich nicht per Fernzugriff verfügbar.';

  @override
  String get statusConfigured => 'Konfiguriert';

  @override
  String get statusNotConfigured => 'Nicht konfiguriert';

  @override
  String get statusAvailable => 'Verfügbar';

  @override
  String get statusUnavailable => 'Nicht verfügbar';

  @override
  String get plgGroupModel => 'Modelle';

  @override
  String get plgGroupExternal => 'Externe Funktionen';

  @override
  String get plgGroupBuiltIn => 'Integrierte Funktionen';

  @override
  String get plgGroupModelDescription =>
      'Modell für den Assistenten konfigurieren';

  @override
  String get plgGroupExternalDescription =>
      'Von Ihnen hinzugefügte selbst gehostete Dienste oder Cloud-Dienste';

  @override
  String get plgGroupBuiltInDescription =>
      'Mit der App geliefert, standardmäßig alle verfügbar';

  @override
  String plgCount(int count) {
    return '$count';
  }

  @override
  String extToolCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Werkzeuge',
      one: '1 Werkzeug',
    );
    return '$_temp0';
  }

  @override
  String plgInstanceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Verbindungen',
      one: '1 Verbindung',
    );
    return '$_temp0';
  }

  @override
  String get plgExternalHint =>
      'Geben Sie eine Adresse und ein Token ein, um einen Dienst automatisch zu erkennen und einzurichten';

  @override
  String get plgExternalEmpty => 'Noch keine externen Dienste';

  @override
  String get extConfigureTitle => 'Externe Funktion einrichten';

  @override
  String plgBuiltInHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count integrierte Funktionen',
      one: '1 integrierte Funktion',
    );
    return '$_temp0. „Integriert“ bedeutet, dass die App die Funktion bereitstellt; bei entfernten Quellen muss die Verbindung noch geprüft werden.';
  }

  @override
  String plgShowUnconfigured(int count) {
    return '$count nicht konfigurierte anzeigen';
  }

  @override
  String get plgHideUnconfigured => 'Nicht konfigurierte ausblenden';

  @override
  String get plgNoneConfigured => 'Noch nichts eingerichtet';

  @override
  String plgGroupEmpty(String group) {
    return 'Noch keine Einträge: $group';
  }

  @override
  String get plgNoAssistant => 'Dieser Build enthält keinen KI-Assistenten';

  @override
  String get plgSelectForDetail =>
      'Wählen Sie ein Element aus, um Details anzuzeigen';

  @override
  String get plgDeviceUnsupported => 'Auf diesem Gerät nicht unterstützt';

  @override
  String get plgTemporarilyUnavailable => 'Vorübergehend nicht verfügbar';

  @override
  String get plgDisabled => 'Plugin deaktiviert';

  @override
  String plgDisableConfirmTitle(String name) {
    return '„$name“ deaktivieren?';
  }

  @override
  String get plgImpactIntro =>
      'Neue Aufrufe werden sofort blockiert. Instanzeinstellungen, erzeugte Untertitel und der Verlauf bleiben erhalten.';

  @override
  String plgImpactPlaying(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count laufende Wiedergaben werden bis zum Ende fortgesetzt und geben dann ihre Verbindungen frei.',
      one: '1 laufende Wiedergabe wird bis zum Ende fortgesetzt und gibt dann ihre Verbindung frei.',
    );
    return '$_temp0';
  }

  @override
  String plgImpactRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count laufende Anfragen werden nach ihrem Abschluss freigegeben.',
      one: '1 laufende Anfrage wird nach ihrem Abschluss freigegeben.',
    );
    return '$_temp0';
  }

  @override
  String plgImpactInstances(String instances) {
    return 'Betroffene Instanzen: $instances.';
  }

  @override
  String get actionFailedRetry =>
      'Etwas ist schiefgelaufen. Versuchen Sie es erneut.';

  @override
  String get plgUnavailableReason => 'Grund der Nichtverfügbarkeit';

  @override
  String get plgSwitch => 'Plugin-Schalter';

  @override
  String get plgSwitchOn => 'Neue Aufrufe werden angenommen';

  @override
  String get plgSwitchOff =>
      'Neue Aufrufe sind blockiert; Instanzeinstellungen bleiben erhalten';

  @override
  String get plgLocation => 'Ausführungsort';

  @override
  String get plgLocationDevice => 'Läuft auf diesem Gerät';

  @override
  String get plgLocationNetwork =>
      'Die App verbindet sich von diesem Gerät aus mit dem von Ihnen eingerichteten Speicher';

  @override
  String get plgLocationSelfHosted =>
      'Die App führt den Adapter auf diesem Gerät aus; die eigentliche Arbeit erfolgt auf dem von Ihnen eingerichteten Server';

  @override
  String get plgLocationCloudApi =>
      'Die App ruft von diesem Gerät aus eine Cloud-API auf';

  @override
  String get plgDependencies => 'Abhängigkeiten';

  @override
  String plgDependency(String name, String status) {
    return '$name ($status)';
  }

  @override
  String get plgCapabilities => 'Funktionen';

  @override
  String get plgCapabilitiesFooter =>
      'Es werden nur Methoden aufgeführt, die dieses Plugin tatsächlich implementiert.';

  @override
  String plgInstancesTitle(int count) {
    return 'Verbindungen ($count)';
  }

  @override
  String plgInstanceBusy(int playing, int running) {
    return 'In Verwendung: $playing Wiedergaben · $running Anfragen';
  }

  @override
  String get plgNoInstances => 'Keine Verbindungen';

  @override
  String get plgOpenSettings => 'Einstellungen öffnen';

  @override
  String get plgManageSources => 'Verbindungen verwalten';

  @override
  String get plgRuntime => 'Status und Diagnostik';

  @override
  String plgRevisions(String saved, String applied) {
    return 'Gespeicherte Revision $saved · Wirksam $applied';
  }

  @override
  String get plgNotApplied => 'noch nicht';

  @override
  String get plgPendingApply =>
      'Neue Einstellungen ausstehend; laufende Aufrufe nutzen noch die alte Revision';

  @override
  String plgActivity(int playing, int running) {
    return 'Aktive Wiedergaben $playing · Laufende Anfragen $running';
  }

  @override
  String plgLastError(String code) {
    return 'Letzter Fehler: $code';
  }

  @override
  String get plgRefreshStatus => 'Status aktualisieren';

  @override
  String get plgCopyDiagnostics => 'Bereinigte Diagnosedaten kopieren';

  @override
  String get plgCopyDiagnosticsHint =>
      'Keine Adressen, Konten, Pfade oder Schlüssel';

  @override
  String get plgDiagnosticsCopied => 'Diagnosedaten kopiert';

  @override
  String get extConnectionOk => 'Verbindung OK';

  @override
  String extRemoveConfirmTitle(String name) {
    return '„$name“ entfernen?';
  }

  @override
  String get extRemoveConfirmMessage =>
      'Dadurch werden Adresse und Token aus der App entfernt. Die Daten auf dem Server bleiben unverändert.';

  @override
  String get extNeedsRecheck =>
      'Aktualisieren Sie die Werkzeugliste, um dies zu verwenden.';

  @override
  String extToolAiUnavailable(String problem) {
    return 'Für die KI nicht verfügbar: $problem';
  }

  @override
  String get extToolNeedsConfirm => 'Fragt vorher nach Ihrer Bestätigung';

  @override
  String get extAiServiceUnavailable =>
      'Der Dienst ist nicht verfügbar, daher kann die KI ihn derzeit nicht aufrufen';

  @override
  String get extAiNeedsRecheck =>
      'Wählen Sie „Werkzeugliste aktualisieren“, um die Angaben zum Werkzeug zu laden.';

  @override
  String extAiSummary(int usable, int total) {
    return 'Die KI kann $usable von $total Werkzeugen verwenden. Änderungen müssen Sie vorher bestätigen.';
  }

  @override
  String get extRemoved => 'Diese externe Funktion wurde entfernt';

  @override
  String extVersion(String version) {
    return 'Version $version';
  }

  @override
  String get extAiCalls => 'KI-Aufrufe';

  @override
  String extToolsTitle(int count) {
    return 'Werkzeuge ($count)';
  }

  @override
  String get extNoTools => 'Keine Werkzeuge';

  @override
  String get extRecheck => 'Werkzeugliste aktualisieren';

  @override
  String get extCheckAccess => 'Dienstzugriff prüfen';

  @override
  String get extConnecting => 'Verbinden und erkennen…';

  @override
  String extAdded(String name) {
    return '„$name“ hinzugefügt';
  }

  @override
  String get extConfigureFooter =>
      'Geben Sie Dienstadresse und Token ein. Die App ermittelt die Werkzeuge des Dienstes über MCP.';

  @override
  String get extOfficialProviders => 'Offizielle Anbieter';

  @override
  String get extOfficialTvmaze =>
      'Suche nach Serien und kommenden Folgen. Anfragen gehen direkt an TVmaze.';

  @override
  String get extOfficialAnilist =>
      'Suche nach öffentlichen Anime-Informationen. Anfragen gehen direkt an AniList.';

  @override
  String get extOfficialTavily =>
      'Websuche mit Ihrem eigenen Tavily-Schlüssel und Kontingent.';

  @override
  String get extOfficialEnable => 'Aktivieren';

  @override
  String get extOfficialConnectTavily => 'Tavily verbinden';

  @override
  String get extOfficialGetKey => 'API-Schlüssel anfordern';

  @override
  String get extOfficialKey => 'Tavily-API-Schlüssel';

  @override
  String get extOfficialKeyNotice =>
      'OpenPlayX behält den API-Schlüssel nur für die aktuelle App-Sitzung. Geben Sie ihn nach dem Beenden der App erneut ein. Bei der Prüfung wird eine Tavily-Suche ausgeführt, die Guthaben Ihres Kontos verbrauchen kann.';

  @override
  String get tavilyGetKeyStep => '1. Tavily-API-Schlüssel anfordern';

  @override
  String get tavilyGetKeyStepHint =>
      'Melden Sie sich im Tavily-Dashboard an und kopieren Sie Ihren API-Schlüssel.';

  @override
  String get tavilyConnectStep => '2. Schlüssel einfügen und verbinden';

  @override
  String get tavilyConnectStepHint =>
      'Fügen Sie den Schlüssel in das Feld oben ein und wählen Sie dann „Prüfen und verbinden“.';

  @override
  String get extOfficialVerify => 'Prüfen und verbinden';

  @override
  String get extOfficialQuota =>
      'Der Dienst hat sein Anfragelimit oder Kontingent erreicht. Versuchen Sie es später erneut.';

  @override
  String get extOfficialUpdateKey => 'API-Schlüssel aktualisieren';

  @override
  String get extOfficialEnableTvmaze => 'TVmaze aktivieren';

  @override
  String get extOfficialEnableAnilist => 'AniList aktivieren';

  @override
  String get extOfficialSearchTvmaze => 'TVmaze durchsuchen';

  @override
  String get extOfficialSearchAnilist => 'AniList durchsuchen';

  @override
  String get extOfficialSearchTavily => 'Tavily durchsuchen';

  @override
  String get extPresets => 'In OpenPlayX enthalten';

  @override
  String get extPresetHint =>
      'Zum Hinzufügen tippen. Keine Adresse und kein Token nötig.';

  @override
  String get extServiceAddress => 'Dienstadresse';

  @override
  String get extAccessToken => 'Zugriffstoken';

  @override
  String get extNameOptional => 'Name (optional)';

  @override
  String get extDetected => 'Erkannt';

  @override
  String get extTools => 'Werkzeuge';

  @override
  String get extConnect => 'Verbinden und erkennen';

  @override
  String get scanStatusPending => 'Nicht gescannt';

  @override
  String get scanStatusScanning => 'Wird gescannt';

  @override
  String get scanStatusDone => 'Scan abgeschlossen';

  @override
  String get scanStatusFailed => 'Scan fehlgeschlagen';

  @override
  String get scanStatusInterrupted => 'Scan unterbrochen';

  @override
  String get scanRescanHint => 'Bitte erneut scannen';

  @override
  String get libraryDbTooNew =>
      'Die Mediathek wurde mit einer neueren Version erstellt. Bitte aktualisieren Sie die App.';

  @override
  String get errConfigUnknownFields =>
      'Die Konfiguration enthält unbekannte Felder; das Original muss erhalten bleiben.';

  @override
  String get errRemoteKinds =>
      'Der Fernzugriff unterstützt Jellyfin, Emby, Plex, SMB, WebDAV und SFTP.';

  @override
  String get errRemoteProtocolMismatch =>
      'Das Protokoll des Ferndienstes stimmt nicht überein; SMB unterstützt derzeit nur den Modus „Nur Fernzugriff“.';

  @override
  String get errConfigVersionNoOverwrite =>
      'Die Konfigurationsversion ist inkompatibel und kann nicht überschrieben werden.';

  @override
  String get errAddressRequired => 'Bitte geben Sie eine Adresse ein.';

  @override
  String get errTimeoutConcurrency =>
      'Die Zeitüberschreitung pro Anfrage muss 1 bis 120 Sekunden betragen. Es sind 1 bis 8 gleichzeitige Anfragen zulässig.';

  @override
  String get errScopeCount =>
      'Legen Sie mindestens einen Zugriffsbereich fest; höchstens 100 Bereiche und 100 Ausschlüsse.';

  @override
  String get errScopeRelative =>
      'Bereiche und Ausschlüsse müssen relative Pfade innerhalb des Stammverzeichnisses sein; .. und absolute Pfade sind nicht zulässig.';

  @override
  String get errBrowseModeUnsupported =>
      'Dieses Plugin unterstützt diese Art des Durchsuchens nicht.';

  @override
  String get errNoSearchIndex =>
      'Dieses Plugin bietet noch keine Suche oder Hintergrundindizierung.';

  @override
  String get errLibraryNoDirPolicy =>
      'Mediathekquellen unterstützen noch keine Ordnerrichtlinien.';

  @override
  String get errChooseLocalFolder =>
      'Bitte wählen Sie einen lokalen Ordner aus.';

  @override
  String get errAddressRelativeSegments =>
      'Die Adresse darf keine relativen Pfadsegmente enthalten.';

  @override
  String get errInvalidServerAddress =>
      'Geben Sie eine gültige Serveradresse ein und tragen Sie die Zugangsdaten in die dafür vorgesehenen Felder ein.';

  @override
  String get errSmbAddressFormat =>
      'SMB verwendet den Standardport 445: smb://host/freigabe/optionaler-ordner.';

  @override
  String errUserIdRequired(String kind) {
    return 'Geben Sie die Benutzer-ID für $kind ein.';
  }

  @override
  String get errSftpUsernameRequired =>
      'Bitte geben Sie den SFTP-Benutzernamen ein.';

  @override
  String get errServerAddressRequired =>
      'Bitte geben Sie die Serveradresse ein.';

  @override
  String get errInvalidHost =>
      'Geben Sie eine gültige IP-Adresse, einen Hostnamen oder eine Serveradresse ein.';

  @override
  String get errPortRange => 'Der Port muss zwischen 1 und 65535 liegen.';

  @override
  String get errSmbPort =>
      'Nur der SMB-Standardport 445 wird unterstützt. Verwenden Sie eine Adresse ohne eigenen Port, z. B. 192.168.1.10 oder smb://192.168.1.10/Movies.';

  @override
  String get errPathDots => 'Der Pfad darf weder „.“ noch „..“ enthalten.';

  @override
  String get errSignInFailed =>
      'Anmeldung fehlgeschlagen. Prüfen Sie Konto und Passwort oder autorisieren Sie den Zugriff erneut.';

  @override
  String get errAddressRedirected =>
      'Die Adresse leitet weiter. Geben Sie die tatsächliche Adresse des Servers ein.';

  @override
  String get errCannotConnectService =>
      'Keine Verbindung zum Dienst möglich. Prüfen Sie die Adresse und das Netzwerk.';

  @override
  String get errConnectTimeout =>
      'Zeitüberschreitung bei der Verbindung. Bitte versuchen Sie es erneut.';

  @override
  String errKindUsernameRequired(String kind) {
    return 'Bitte geben Sie den $kind-Benutzernamen ein.';
  }

  @override
  String get errNoValidSignIn =>
      'Der Server hat kein gültiges Anmeldeergebnis zurückgegeben.';

  @override
  String get errPlexSessionExpired =>
      'Ihre Anmeldung ist abgelaufen. Bitte melden Sie sich erneut bei Plex an.';

  @override
  String get errPlexServerUnreachable =>
      'Keine Verbindung zu diesem Plex-Server möglich. Stellen Sie sicher, dass er online ist.';

  @override
  String errDlnaHttp(int status) {
    return 'DLNA-Geräteanfrage fehlgeschlagen (HTTP $status).';
  }

  @override
  String get errDlnaForeignHost =>
      'Das DLNA-Gerät hat eine Adresse auf einem anderen Host zurückgegeben.';

  @override
  String get errDlnaNotMediaServer =>
      'Dieses Gerät ist kein Medienserver (kein Content-Directory-Dienst).';

  @override
  String get errChooseFolder => 'Bitte wählen Sie einen Ordner aus.';

  @override
  String get untitled => 'Unbenannt';

  @override
  String get errChooseVideoOrAudio =>
      'Bitte wählen Sie ein Video- oder Audioelement aus.';

  @override
  String get errNoPlayableAddress =>
      'Dieses Element hat keine abspielbare Adresse.';

  @override
  String get plexPartMedia => 'Medien';

  @override
  String get errPathOutsideRoot =>
      'Der Pfad liegt außerhalb des konfigurierten Stammverzeichnisses.';

  @override
  String get errOutsideScope =>
      'Dieser Ordner liegt außerhalb des Bereichs, auf den diese Verbindung zugreifen darf.';

  @override
  String get errAttachmentTooLarge => 'Anhang zu groß';

  @override
  String errServiceAccessDenied(String service, int status) {
    return '$service hat den Zugriff verweigert (HTTP $status). Prüfen Sie Benutzername und Passwort.';
  }

  @override
  String get errFileNotFound => 'Die Datei oder der Ordner existiert nicht.';

  @override
  String errServiceRequestFailed(String service, int status) {
    return '$service-Anfrage fehlgeschlagen (HTTP $status).';
  }

  @override
  String get errFtpRefused => 'Der FTP-Server hat die Verbindung abgelehnt.';

  @override
  String get errFtpLogin =>
      'FTP-Anmeldung fehlgeschlagen. Prüfen Sie Benutzername und Passwort.';

  @override
  String get errFtpNoBinary =>
      'Der FTP-Server unterstützt keine binären Übertragungen.';

  @override
  String get errPathChars => 'Der Pfad enthält nicht unterstützte Zeichen.';

  @override
  String get errFtpNoPassive =>
      'Der FTP-Server unterstützt keinen passiven Modus.';

  @override
  String get errFolderNotFoundOrDenied =>
      'Der Ordner existiert nicht oder Sie haben keinen Zugriff darauf.';

  @override
  String get errFtpList =>
      'Der Ordnerinhalt konnte über FTP nicht aufgelistet werden.';

  @override
  String get errFtpNoResume =>
      'Der FTP-Server unterstützt kein Fortsetzen von Übertragungen, daher ist das Springen in der Wiedergabe nicht möglich.';

  @override
  String get errFtpRead => 'Diese FTP-Datei kann nicht gelesen werden.';

  @override
  String get errFtpNoSize =>
      'Der FTP-Server hat die Dateigröße nicht gemeldet, daher kann die Datei nicht abgespielt werden.';

  @override
  String get errSftpLogin =>
      'SFTP-Anmeldung fehlgeschlagen. Prüfen Sie Benutzername und Passwort.';

  @override
  String get errSftpDisabled => 'SFTP ist auf dem Server nicht aktiviert.';

  @override
  String get errPathDenied =>
      'Keine Berechtigung für den Zugriff auf diesen Pfad.';

  @override
  String get errSftpRequest => 'SFTP-Anfrage fehlgeschlagen.';

  @override
  String get errSftpConnect => 'SFTP-Verbindung fehlgeschlagen.';

  @override
  String get errSftpPlay => 'Diese SFTP-Datei kann nicht abgespielt werden.';

  @override
  String get errChooseFile => 'Bitte wählen Sie eine Datei aus.';

  @override
  String get errConnectionClosed => 'Die Verbindung ist geschlossen.';

  @override
  String get errUnsafeResourceUrl =>
      'Der Mediendienst hat eine unsichere Ressourcenadresse zurückgegeben.';

  @override
  String errMediaServerHttp(int status) {
    return 'Anfrage an den Mediendienst fehlgeschlagen (HTTP $status). Prüfen Sie die Adresse und die Zugangsdaten.';
  }

  @override
  String get errServerArtworkUnavailable =>
      'Bilder vom Server sind nicht verfügbar';

  @override
  String get errImageTooLarge => 'Bild zu groß';

  @override
  String get errNoPlayableVersion =>
      'Dieses Medium hat keine abspielbare Version.';

  @override
  String get errReselectVersion =>
      'Kehren Sie zur Mediathek zurück und wählen Sie erneut eine Version aus.';

  @override
  String get errServerIdentityMismatch =>
      'Die Identität des Serverelements stimmt nicht überein';

  @override
  String plexPartLabel(int index, String container) {
    return 'Datei $index · $container';
  }

  @override
  String get errNoPlayableFile => 'Dieses Medium hat keine abspielbare Datei.';

  @override
  String get errMultiPartUnsupported =>
      'Dieses Medium hat mehrere Versionen oder Teile, die noch nicht direkt abgespielt werden können.';

  @override
  String get errMetadataNotThisServer =>
      'Die Metadatenabfrage gehört nicht zu dieser Serverinstanz';

  @override
  String get errArtworkNotThisServer =>
      'Das Bild gehört nicht zu dieser Serverinstanz';

  @override
  String get srcFieldFolder => 'Ordner';

  @override
  String get srcFieldWorkgroup => 'Arbeitsgruppe (optional)';

  @override
  String get srcFieldRegion => 'Region (optional)';

  @override
  String srcFieldRequired(String field) {
    return 'Bitte geben Sie $field ein.';
  }

  @override
  String get errResourceNotThisSource =>
      'Die Ressource gehört nicht zu dieser Medienquelle.';

  @override
  String get errOutsideAuthorizedFolder =>
      'Die Datei befindet sich außerhalb des autorisierten Ordners.';

  @override
  String get errOutsideSmbShare =>
      'Der Pfad liegt außerhalb der konfigurierten SMB-Freigabe.';

  @override
  String get errSmbListShares =>
      'Die Liste der Freigaben kann nicht gelesen werden. Geben Sie unter „Erweitert“ den Pfad des freigegebenen Ordners ein und versuchen Sie es erneut.';

  @override
  String get errSmbPlay => 'Diese SMB-Datei kann nicht abgespielt werden.';

  @override
  String get errAttachmentNotFound => 'Anhang nicht gefunden';

  @override
  String get errInvalidFileName => 'Ungültiger Dateiname.';

  @override
  String get errUnknownWriteShare =>
      'Es kann nicht ermittelt werden, in welche Freigabe geschrieben werden soll.';

  @override
  String get errOpenPlayXFolderBlocked =>
      'In der Freigabe gibt es bereits eine gleichnamige Datei, daher kann der Ordner „OpenPlayX“ nicht erstellt werden.';

  @override
  String get errTooManySameName =>
      'Zu viele Dateien mit demselben Namen. Räumen Sie zuerst den Ordner „OpenPlayX“ auf.';

  @override
  String get errTempNameConflict =>
      'Namenskonflikt bei der temporären Datei. Bitte versuchen Sie es erneut.';

  @override
  String get errUploadIncomplete =>
      'Der Upload war unvollständig; die temporäre Datei wurde verworfen.';

  @override
  String get errSmbWrite =>
      'Schreiben auf SMB fehlgeschlagen. Stellen Sie sicher, dass das Konto Schreibrechte für diese Freigabe hat.';

  @override
  String get errAttachmentTypeOrLimit =>
      'Nicht unterstützter Anhangstyp oder Leselimit überschritten';

  @override
  String get errSourceMissing =>
      'Die Medienquelle existiert nicht oder ihre Konfiguration ist inkompatibel.';

  @override
  String get errSourceKindChange =>
      'Der Quellentyp kann beim Bearbeiten nicht geändert werden.';

  @override
  String get errTokenRequired => 'Bitte geben Sie das Zugriffstoken ein.';

  @override
  String get srcStatusDisabled => 'Deaktiviert';

  @override
  String get srcStatusReady => 'Bereit';

  @override
  String get srcStatusFailed => 'Verbindung fehlgeschlagen';

  @override
  String get srcStatusInitialized => 'Bereit zum Verbindungstest';

  @override
  String get srcStatusSaved => 'Gespeichert · noch nicht geprüft';

  @override
  String get errArtworkCacheLimit =>
      'Nicht unterstütztes Limit für den Bildcache.';

  @override
  String get errExtensions =>
      'Dateiendungen dürfen nur Buchstaben, Ziffern, - und + enthalten; höchstens 256 Endungen.';

  @override
  String get errSourceDisabled =>
      'Die Medienquelle ist deaktiviert; ihre Konfiguration bleibt erhalten.';

  @override
  String get errPluginDisabled =>
      'Dieses Plugin ist deaktiviert; die Instanzeinstellungen bleiben erhalten.';

  @override
  String get errTokenExpired =>
      'Das Token ist abgelaufen. Bitte aktualisieren Sie die Zugangsdaten.';

  @override
  String get errReselectLocalFolder =>
      'Wählen Sie den lokalen Ordner erneut aus, um den Zugriff wiederherzustellen.';

  @override
  String get errCredentialsUnavailable =>
      'Zugangsdaten nicht verfügbar. Melden Sie sich erneut an oder aktualisieren Sie sie.';

  @override
  String get errInstanceChanged =>
      'Die Instanzeinstellungen haben sich geändert. Bitte versuchen Sie es erneut.';

  @override
  String get errRequestTimedOut => 'Zeitüberschreitung bei der Anfrage.';

  @override
  String get errSourceUnreachable =>
      'Die Medienquelle ist nicht erreichbar. Prüfen Sie Adresse, Berechtigungen und Zugangsdaten.';

  @override
  String get errSourceBusy =>
      'Die Medienquelle ist ausgelastet oder erhält zu viele Anfragen. Bitte versuchen Sie es gleich noch einmal.';

  @override
  String get errCloudQuota =>
      'Das Download- oder Zugriffskontingent des Cloud-Speichers ist aufgebraucht. Versuchen Sie es in einigen Stunden oder morgen erneut.';

  @override
  String get errInvalidPaging => 'Ungültige Seitenparameter.';

  @override
  String get errInvalidSearchPaging => 'Ungültige Suche oder Seitenangabe';

  @override
  String get errSearchUnsupported => 'Diese Quelle unterstützt keine Suche';

  @override
  String get errMetadataUnsupported =>
      'Diese Quelle unterstützt keine Metadatensuche';

  @override
  String get errAttachmentsUnsupported =>
      'Diese Quelle unterstützt das Lesen von Anhängen nicht';

  @override
  String get errWriteUnsupported =>
      'Diese Quelle unterstützt das Schreiben nicht.';

  @override
  String get errWriteTimeout =>
      'Zeitüberschreitung beim Schreiben. Temporäre Dateien, die mit .openplayx- beginnen, können auf dem Server zurückbleiben.';

  @override
  String get errSourceProxyMissing =>
      'Dieser Ferndienst ist im aktuellen Bereich nicht verfügbar. Prüfen Sie den Dienst und aktualisieren Sie unter „Einstellungen → Fernzugriff“.';

  @override
  String get errReloadBeforeTest =>
      'Laden Sie die Konfiguration vor dem Testen neu.';

  @override
  String get errTestTimeout => 'Zeitüberschreitung beim Verbindungstest.';

  @override
  String get errTestFailed =>
      'Verbindungstest fehlgeschlagen. Prüfen Sie Adresse, Berechtigungen und Zugangsdaten.';

  @override
  String get errManualScanDisabled =>
      'Das manuelle Scannen von Dateien ist für diese Quelle nicht aktiviert.';

  @override
  String get errScanLimit => 'Das Scan-Limit muss zwischen 1 und 5000 liegen.';

  @override
  String get errScanPageLimit =>
      'Beim Scan wurde die Grenze von 1000 Ordnerseiten erreicht. Schränken Sie den Zugriffsbereich ein.';

  @override
  String get errScanConfigChanged =>
      'Die Quelleneinstellungen wurden während des Scans geändert. Starten Sie den Scan erneut.';

  @override
  String get errTooManyQueued =>
      'Für diese Quelle warten zu viele Anfragen. Versuchen Sie es später erneut.';

  @override
  String get credNotRequired => 'Keine Kontozugangsdaten erforderlich';

  @override
  String get credMissing => 'Zugangsdaten fehlen';

  @override
  String get credConfigured => 'Zugangsdaten gespeichert · Noch nicht geprüft';

  @override
  String get credExpiring => 'Token läuft innerhalb von 7 Tagen aus';

  @override
  String get credExpired => 'Token abgelaufen';

  @override
  String get credRejected =>
      'Authentifizierung fehlgeschlagen · Zugangsdaten aktualisieren';

  @override
  String get credVerified => 'Verbindung geprüft';

  @override
  String get errConfigDbTooNew =>
      'Die lokale Konfigurationsdatenbank stammt von einer neueren Version. Bitte aktualisieren Sie die App.';

  @override
  String get errConfigVersionKept =>
      'Inkompatible Konfigurationsversion; die ursprünglichen Daten bleiben erhalten.';

  @override
  String get errInstanceMetaMismatch =>
      'Die Instanzkonfiguration stimmt nicht mit ihren Metadaten überein.';

  @override
  String get errInstanceQuarantined =>
      'Die Instanzkonfiguration ist inkompatibel oder beschädigt; sie wurde isoliert und die ursprünglichen Daten wurden beibehalten.';

  @override
  String get errInstanceNoOverwrite =>
      'Eine Instanzkonfiguration mit inkompatibler Version kann nicht überschrieben werden.';

  @override
  String get errConfigChangedElsewhereEdit =>
      'Die Konfiguration wurde in einem anderen Fenster geändert. Laden Sie sie vor dem Bearbeiten neu.';

  @override
  String get errConfigChangedDelete =>
      'Die Konfiguration wurde aktualisiert. Laden Sie sie vor dem Löschen neu.';

  @override
  String get errDefaultInstanceChanged =>
      'Die Standardquelle wurde geändert. Laden Sie die Ansicht erneut.';

  @override
  String get errSettingsChangedElsewhere =>
      'Die Einstellungen wurden in einem anderen Fenster geändert. Bitte neu laden.';

  @override
  String get pickerVideoAudio => 'Video und Audio';

  @override
  String get pickerAllFiles => 'Alle Dateien';

  @override
  String get errSeriesIdentityConflict =>
      'Die Identität der Serie oder Staffel steht im Konflikt';

  @override
  String get errInfoChangedReload =>
      'Die Angaben wurden geändert. Laden Sie sie erneut und versuchen Sie es noch einmal.';

  @override
  String get errWorkIdConflict =>
      'Konflikt der Werk-ID; manuelle Bestätigung erforderlich';

  @override
  String get errInvalidFieldValue => 'Ungültiger Feldwert';

  @override
  String get errPosterNotThisWork => 'Das Poster gehört nicht zu diesem Werk';

  @override
  String get errRemoteConfigVersion =>
      'Die Fernzugriffskonfiguration hat eine inkompatible Version oder enthält unbekannte Felder.';

  @override
  String get errRemoteOutboundCredential =>
      'Geben Sie sowohl die „outbound“-Einstellung als auch die zugehörigen Zugangsdaten an.';

  @override
  String get errRemoteUuidPlacement =>
      'Die UUID darf nur in den Zugangsdaten gespeichert werden.';

  @override
  String get errRemoteCredentialInvalid =>
      'Ungültige Anmeldedaten für den Fernzugriff.';

  @override
  String get errRemoteProxiesInvalid =>
      'Proxy-Namen dürfen nicht leer sein und müssen eindeutig sein; remotePort muss ein gültiger Port sein.';

  @override
  String get errRemotePolicyUnsupported =>
      'Die Richtlinie für Fernverbindungen wird nicht unterstützt.';

  @override
  String get errRemoteLanNeedsHttps =>
      'Der automatische LAN-Zugriff benötigt einen HTTPS-Endpunkt und den SHA-256-Wert des gekoppelten Zertifikats.';

  @override
  String get errRemoteUnknownField => 'Unbekanntes Fernzugriffsfeld.';

  @override
  String get errRemoteChooseProxy =>
      'Wählen Sie den Proxy für den Fernzugriff aus.';

  @override
  String get errRemoteEndpoint =>
      'Der Fernzugriff benötigt einen gültigen HTTP(S)- oder SMB-Dienstendpunkt.';

  @override
  String get errRemoteProxyRef =>
      'Prüfen Sie Proxy-Namen, remotePort und den Verweis auf die Zugangsdaten.';

  @override
  String get errRemoteProxyHost =>
      'Ungültiger Proxy-Host oder ungültige Konfigurationslänge.';

  @override
  String get errRemoteTlsName => 'Ungültiger TLS-Servername des Proxys.';

  @override
  String get errRemoteNeedsVless =>
      'Zum Koppeln ist ein VLESS-TLS/REALITY-Outbound mit aktivierter Zertifikatsprüfung erforderlich.';

  @override
  String get errRemoteCaPrivateKey =>
      'Die CA-Konfiguration darf keinen privaten Schlüssel enthalten.';

  @override
  String get errRemoteRealityPublic =>
      'Der REALITY-Client speichert nur öffentliche Parameter.';

  @override
  String get errRemoteAuthHeader =>
      'Authentifizierungs-Header für den Transport dürfen nicht in die öffentliche Routenkonfiguration geschrieben werden.';

  @override
  String get errRemoteTlsField => 'Nicht unterstütztes TLS-Konfigurationsfeld.';

  @override
  String get errRemoteConfigTooLarge => 'Die Konfiguration ist zu groß.';

  @override
  String get errRemoteInvalidJson =>
      'Ungültiges JSON. Fügen Sie die vollständigen von Relay exportierten Einstellungen ein.';

  @override
  String get errRemoteAppConfigShape =>
      'Die App-Konfiguration muss ein JSON-Objekt sein, das nur „outbound“ (Objekt) und „proxies“ (Array) enthält.';

  @override
  String get errRemoteProxyShape =>
      'Jeder Proxy darf nur „name“ (String) und „remotePort“ (Port) enthalten.';

  @override
  String get errRemoteProxiesEmpty =>
      '„proxies“ darf nicht leer sein und die Namen müssen eindeutig sein.';

  @override
  String get errRemoteOutsideEndpoint =>
      'Die Anfrage liegt außerhalb des autorisierten Dienstendpunkts.';

  @override
  String get errRemoteRedirectElsewhere =>
      'Diese Datei kann aus der Ferne nicht wiedergegeben werden: Der Server leitet sie an eine andere Website weiter. Spielen Sie sie in Ihrem Heimnetzwerk ab.';

  @override
  String get errRemoteCertMismatch =>
      'Das Dienstzertifikat stimmt nicht mit der gekoppelten Identität überein.';

  @override
  String get errRemoteOutsidePaired =>
      'Die Verbindung liegt außerhalb des gekoppelten Dienstes.';

  @override
  String get errRemoteLanUnreachable =>
      'Der LAN-Dienst ist nicht erreichbar oder die Identitätsprüfung ist fehlgeschlagen.';

  @override
  String get errRemoteCellularBlocked =>
      'Der Fernzugriff über Mobilfunk ist deaktiviert oder das aktuelle Netzwerk kann nicht ermittelt werden.';

  @override
  String get errRemoteCellularUnknown =>
      'Der Mobilfunkstatus konnte nicht ermittelt werden, daher wurde die Fernverbindung blockiert.';

  @override
  String get errRemoteNoCore =>
      'Diesem Build fehlt der Kern für Fernverbindungen. Installieren Sie einen Build, der sing-box enthält.';

  @override
  String get errRemoteNativeConfigTooLarge =>
      'Die Konfiguration der Fernverbindung ist zu groß.';

  @override
  String get errRemoteCoreStart =>
      'Der Kern für Fernverbindungen konnte nicht gestartet werden. Prüfen Sie die Routenkonfiguration.';

  @override
  String get rtDisabled => 'Deaktiviert';

  @override
  String get rtUnchecked => 'Nicht geprüft';

  @override
  String get rtStarting => 'Wird gestartet';

  @override
  String get rtBlocked => 'Handlungsbedarf';

  @override
  String get rtError => 'Fehler';

  @override
  String get rtDraining => 'Wird abgeschlossen';

  @override
  String get healthLastOk => 'Letzte Verbindung erfolgreich';

  @override
  String get healthLocal => 'Dieses Gerät';

  @override
  String get plgDraining =>
      'Neue Aufrufe blockiert; warten auf das Ende von Wiedergabe oder Aufgaben';

  @override
  String plgDependencyBlocked(String name) {
    return 'Die Abhängigkeit „$name“ ist deaktiviert oder nicht verfügbar';
  }

  @override
  String get plgNoInstanceAdded => 'Noch keine Verbindung hinzugefügt';

  @override
  String get plgAllInstancesDisabled => 'Alle Verbindungen sind deaktiviert';

  @override
  String get plgInstanceFailing => 'Eine Verbindung ist fehlgeschlagen';

  @override
  String get plgSomeInstancesBlocked =>
      'Einige Verbindungen erfordern Ihre Aufmerksamkeit';

  @override
  String get plgNfoInstance => 'Regeln für benachbarte Dateien';

  @override
  String get plgNoTmdb => 'Dieser Build enthält keine TMDB-Einstellungen';

  @override
  String get plgTmdbInstance => 'TMDB-Einstellungen';

  @override
  String get plgTmdbNoToken => 'Kein Zugriffstoken konfiguriert';

  @override
  String get plgNoFfmpeg =>
      'Diese Plattform oder dieser Build enthält keine FFmpeg-Medienverarbeitung';

  @override
  String get plgFfmpegInstance => 'Verarbeitung auf dem Gerät';

  @override
  String get plgModelNotConfigured =>
      'Kein Modell oder kein Schlüssel konfiguriert';

  @override
  String get plgNoSources => 'Dieser Build enthält keine Medienquellen';

  @override
  String get plgNoAsr => 'Dieser Build enthält keine Spracherkennung';

  @override
  String plgModelDetail(String model) {
    return 'Modell $model';
  }

  @override
  String get plgLocalAsrUnavailable =>
      'Die lokale Erkennungs-Engine ist nicht verfügbar';

  @override
  String get errTmdbTokenRequired => 'TMDB-Lesezugriffstoken einrichten';

  @override
  String get errQueryCancelled => 'Die Abfrage wurde abgebrochen';

  @override
  String get errTmdbResponseTooLarge => 'Die TMDB-Antwort ist zu groß';

  @override
  String get errTmdbAuth =>
      'TMDB-Authentifizierung fehlgeschlagen. Aktualisieren Sie das Token';

  @override
  String get errTmdbNotFound => 'Der TMDB-Eintrag existiert nicht';

  @override
  String get errTmdbRateLimited =>
      'Zu viele TMDB-Anfragen. Versuchen Sie es später erneut.';

  @override
  String get errTmdbUnavailable => 'TMDB ist vorübergehend nicht verfügbar';

  @override
  String get errTmdbRequestFailed => 'TMDB-Anfrage fehlgeschlagen';

  @override
  String get errTmdbInvalidResponse => 'Ungültiges Antwortformat von TMDB';

  @override
  String get errTmdbUnreachable =>
      'Keine Verbindung zu TMDB. Überprüfen Sie das Netzwerk';

  @override
  String get errTmdbNoAttachments => 'TMDB liest keine Quellanhänge';

  @override
  String get errTmdbInvalidIds =>
      'Ungültige TMDB-ID oder Staffel-/Folgennummer';

  @override
  String get errIdentifySeriesFirst =>
      'Identifizieren Sie zuerst die Serie und wählen Sie dann Staffel und Folge aus';

  @override
  String get errTmdbRefRequired =>
      'Zum Abrufen der Angaben ist eine TMDB-Referenz erforderlich.';

  @override
  String get errTmdbInvalidIdentity =>
      'Ungültige TMDB-Identität oder ungültiger Titel';

  @override
  String get errBangumiResponseTooLarge =>
      'Die Antwort von Bangumi ist zu groß';

  @override
  String get errBangumiAuth => 'Zugriff auf Bangumi verweigert';

  @override
  String get errBangumiNotFound => 'Der Eintrag existiert auf Bangumi nicht';

  @override
  String get errBangumiRateLimited =>
      'Zu viele Bangumi-Anfragen. Versuchen Sie es später noch einmal.';

  @override
  String get errBangumiUnavailable =>
      'Bangumi ist vorübergehend nicht verfügbar';

  @override
  String get errBangumiRequestFailed => 'Bangumi-Anfrage fehlgeschlagen';

  @override
  String get errBangumiInvalidResponse =>
      'Ungültiges Antwortformat von Bangumi';

  @override
  String get errBangumiUnreachable =>
      'Keine Verbindung zu Bangumi. Überprüfen Sie das Netzwerk';

  @override
  String get errBangumiNoAttachments => 'Bangumi liest keine Quellanhänge';

  @override
  String get errBangumiInvalidIds =>
      'Ungültige Bangumi-ID oder Staffel-/Folgennummer';

  @override
  String get errBangumiRefRequired =>
      'Zum Abrufen der Angaben ist eine Bangumi-Referenz erforderlich.';

  @override
  String get errBangumiInvalidIdentity =>
      'Ungültige Bangumi-Identität oder ungültiger Titel';

  @override
  String get errNfoRefRequired =>
      'Zum Lesen der NFO-Angaben ist eine Anhangreferenz erforderlich.';

  @override
  String get errNfoParse => 'Die NFO-Datei konnte nicht ausgewertet werden';

  @override
  String get errNfoTooLarge => 'Die NFO-Datei ist größer als 1 MiB';

  @override
  String get errNfoDtd =>
      'DTD- und Entity-Deklarationen sind in NFO-Dateien nicht erlaubt';

  @override
  String get errNfoTooManyNodes => 'Die NFO-Datei hat zu viele Knoten';

  @override
  String get errNfoTooDeep => 'Die NFO-Datei ist zu tief verschachtelt';

  @override
  String get errNfoType => 'Nicht unterstützter NFO-Elementtyp';

  @override
  String get errNfoFieldTooLong => 'Ein NFO-Feld ist zu lang';

  @override
  String get errInvalidMetadataQuery =>
      'Ungültige Parameter für die Metadatenabfrage';

  @override
  String get errMetadataQueryUnsupported =>
      'Diese Metadateninstanz unterstützt diese Abfrage nicht';

  @override
  String get errMediaKindUnsupported =>
      'Metadaten für diesen Medientyp werden nicht unterstützt';

  @override
  String get errBackgroundIdentify =>
      'Automatische Erkennung im Hintergrund fehlgeschlagen';

  @override
  String get errQueryStale =>
      'Die Abfrage ist abgelaufen oder wurde abgebrochen';

  @override
  String get errTmdbConfigChanged => 'Die TMDB-Einstellungen wurden geändert';

  @override
  String get errRequeryCandidates => 'Suchen Sie erneut nach Kandidaten';

  @override
  String get errChooseEpisodeFirst =>
      'Wählen Sie zuerst eine bestimmte Staffel und Folge aus';

  @override
  String get errCandidateNotThisQuery =>
      'Der Kandidat gehört nicht zu dieser Abfrage';

  @override
  String get errDetailIdentityMismatch =>
      'Die Identität der Angaben stimmt nicht überein';

  @override
  String get errReloadCandidates => 'Laden Sie die Kandidaten neu';

  @override
  String get errInvalidLocalCandidate => 'Ungültiger lokaler Kandidat';

  @override
  String get errChooseSeriesFirst => 'Wählen Sie zuerst eine Serie aus';

  @override
  String get errConfirmMatchFirst => 'Bestätigen Sie zuerst die Zuordnung.';

  @override
  String get errCatalogTooLarge =>
      'Der Katalog ist zu groß. Grenzen Sie den Bereich für die Metadatensuche ein.';

  @override
  String get errCursorStuck =>
      'Der Cursor für die nächste Ergebnisseite hat sich nicht geändert.';

  @override
  String get errEpisodeSeasonMissing =>
      'Die Staffel dieser Folge existiert nicht.';

  @override
  String get errSourceConfigChanged =>
      'Die Konfiguration der Quelle hat sich geändert';

  @override
  String get errInvalidYear => 'Ungültiges Jahr';

  @override
  String get catSourceBrowse => 'Ordner durchsuchen';

  @override
  String get catSourceBrowseDesc =>
      'Ordner und Dateien dieser Quelle auflisten';

  @override
  String get catSourceResolve => 'Abspielen';

  @override
  String get catSourceResolveDesc =>
      'Das ausgewählte Element an den Player übergeben, fest an seine Instanz gebunden';

  @override
  String get catSourceAttachments => 'Anhänge lesen';

  @override
  String get catSourceAttachmentsDesc =>
      'Kleine Dateien wie NFO und externe Untertitel lesen (Größe begrenzt)';

  @override
  String get catSearchMedia => 'Medien suchen';

  @override
  String get catSearchMediaDesc => 'Filme und Serien auf dem Server suchen';

  @override
  String get catMetadataLookup => 'Metadaten';

  @override
  String get catMetadataLookupDesc =>
      'Vom Medienserver aufbereitete Metadaten lesen';

  @override
  String get catSourceWrite => 'Neue Dateien schreiben';

  @override
  String get catSourceWriteDesc =>
      'In der App erstellte Ausschnitte und externe Downloads als neue Dateien in einem Quellordner speichern; vorhandene Dateien werden nie überschrieben, jedes Mal ist eine Bestätigung erforderlich';

  @override
  String get catSummaryLocal => 'Lokale oder eingebundene Ordner';

  @override
  String get catSummarySmb => 'Windows-Freigaben und SMB-Freigaben auf NAS';

  @override
  String get catSummaryWebdav => 'WebDAV-Cloud-Laufwerke oder NAS-Ordner';

  @override
  String get catSummaryFtp => 'Ordner auf FTP-Servern';

  @override
  String get catSummarySftp => 'Serverordner über SSH';

  @override
  String get catSummaryS3 => 'S3-kompatible Objektspeicher-Buckets';

  @override
  String get catSummaryPlex => 'Plex-Medienserver';

  @override
  String get catSummaryJellyfin => 'Jellyfin-Medienserver';

  @override
  String get catSummaryEmby => 'Emby-Medienserver';

  @override
  String get catSummaryDlna => 'DLNA-Medienserver im lokalen Netzwerk';

  @override
  String get catDataLocal => 'Liest nur die Ordner, die Sie freigeben.';

  @override
  String get catDataRemote =>
      'Die App verbindet sich von diesem Gerät aus mit dem von Ihnen eingerichteten Server; Datei- und Ordnernamen erscheinen in KI-Chats (nur wenn die KI-Nutzung erlaubt ist).';

  @override
  String get catNfoName => 'NFO-Metadaten';

  @override
  String get catNfoSummary =>
      'Liest .nfo-Dateien, die neben Ihren Videos gespeichert sind';

  @override
  String get catNfoToggle =>
      'Importierte Informationen können Sie unter „Importierte Medieninformationen“ löschen. Für die automatische Suche gibt es keinen eigenen Schalter.';

  @override
  String get catNfoCap => 'Lokale Metadaten';

  @override
  String get catNfoCapDesc =>
      'Ordnet Filmangaben anhand von NFO-Dateien im selben Ordner zu';

  @override
  String get catTmdbSummary =>
      'Filme und Serien in The Movie Database nachschlagen';

  @override
  String get catTmdbToggle =>
      'Entfernen Sie das Zugriffstoken, um TMDB nicht mehr zu verwenden. Für die automatische Suche gibt es keinen eigenen Schalter.';

  @override
  String get catTmdbData =>
      'Bei der Suche werden der erkannte Titel und das Jahr an TMDB gesendet, niemals Dateiinhalte.';

  @override
  String get catTmdbCap => 'Metadaten abfragen';

  @override
  String get catTmdbCapDesc =>
      'Filme und Serien suchen und zuordnen; das Schreiben übernimmt die App';

  @override
  String get catFfmpegName => 'FFmpeg-Medienverarbeitung';

  @override
  String get catFfmpegSummary =>
      'Standbilder, Analyse, Transkodierung und Audioextraktion';

  @override
  String get catFfmpegData =>
      'Verarbeitet Medien auf diesem Gerät; die Ergebnisse bleiben im App-Ordner.';

  @override
  String get catProbe => 'Analysieren';

  @override
  String get catProbeDesc => 'Dauer, Codecs und Spuren auslesen';

  @override
  String get catTranscode => 'Transkodieren';

  @override
  String get catTranscodeDesc =>
      'Mit einer Voreinstellung in eine neue Datei transkodieren';

  @override
  String get dvHdr10LossWarning =>
      'Export nur in HDR10. Dolby-Vision-Metadaten und Erweiterungsschicht wurden entfernt; FEL-Details gehen verloren.';

  @override
  String get catDetectSkips => 'Intros und Abspänne erkennen';

  @override
  String get catDetectSkipsDesc =>
      'Audio einer Staffel lokal vergleichen und Überspringbereiche korrigieren';

  @override
  String get skipIntro => 'Intro überspringen';

  @override
  String get skipOutro => 'Abspann überspringen';

  @override
  String get skipAdjust => 'Überspringbereich anpassen';

  @override
  String get skipStartHere => 'Anfang auf aktuelle Position setzen';

  @override
  String get skipEndHere => 'Ende auf aktuelle Position setzen';

  @override
  String get skipDismiss => 'Für diese Wiedergabe ausblenden';

  @override
  String get catExtractSubtitle => 'Untertitel extrahieren';

  @override
  String get catExtractSubtitleDesc =>
      'Eingebettete Text- oder Bitmap-Untertitelspuren exportieren';

  @override
  String get catExtractAudio => 'Audio extrahieren';

  @override
  String get catExtractAudioDesc =>
      'Eine Audiospur zur Erkennung oder zum Speichern exportieren';

  @override
  String get catSnapshot => 'Standbild';

  @override
  String get catSnapshotDesc =>
      'Das Bild zu einem bestimmten Zeitpunkt aufnehmen';

  @override
  String get catAsrName => 'Spracherkennung';

  @override
  String get catAsrSummary =>
      'Untertitel und Transkripte in der Originalsprache für Videos erstellen';

  @override
  String get catAsrCapDesc =>
      'Untertitel/Transkripte in der Originalsprache erstellen; keine Übersetzung';

  @override
  String get catLlmName => 'Chatmodell';

  @override
  String get catLlmSummary =>
      'Stellt das große Sprachmodell für den KI-Assistenten bereit';

  @override
  String get catLlmToggle =>
      'Das Modell wird unter „KI-Chat und Spracheingabe“ konfiguriert oder gelöscht; es werden keine Werkzeuge erzeugt, die sich selbst aufrufen.';

  @override
  String get catLlmData =>
      'Chatinhalte, Seitenzusammenfassungen und Werkzeugergebnisse werden an den konfigurierten Modelldienst gesendet. Dabei können Kosten entstehen.';

  @override
  String get catLlmCap => 'Chat-Verarbeitung';

  @override
  String get catLlmCapDesc =>
      'Antworten und Werkzeugaufrufe für den KI-Assistenten erzeugen';

  @override
  String get catCategorySource => 'Medienquellen';

  @override
  String get catCategoryMetadata => 'Metadaten';

  @override
  String get catCategoryMediaProcessing => 'Medienverarbeitung';

  @override
  String get catCategorySpeech => 'Untertitelerkennung';

  @override
  String get catLocationNetwork => 'Netzwerkspeicher';

  @override
  String get catLocationSelfHosted => 'Selbst gehosteter Dienst';

  @override
  String get catLocationCloudApi => 'Cloud-API';

  @override
  String get webSearchPresetName => 'Websuche';

  @override
  String get webSearchCloudHint =>
      'OpenPlayX-Websuche ohne API-Schlüssel verwenden. Es gelten die Nutzungslimits der Plattform.';

  @override
  String get errAssistantConfig =>
      'Geben Sie eine gültige HTTPS-API-Basis-URL, ein Modell und ein Ausgabelimit von 128 bis 16384 ein. HTTP ist nur für einen Server auf diesem Gerät zulässig, etwa http://localhost:11434/v1';

  @override
  String get errExtRootAddress =>
      'Geben Sie die Basisadresse des Dienstes ein, z. B. https://bt.example.com';

  @override
  String get errExtHttpsRequired =>
      'Öffentliche Adressen müssen HTTPS verwenden; HTTP ist nur für LAN- oder lokale Adressen erlaubt';

  @override
  String get errExtTokenRequired => 'Bitte geben Sie das Zugriffstoken ein';

  @override
  String get errExtTimeout => 'Zeitüberschreitung bei der Verbindung';

  @override
  String get errExtUnreachable => 'Keine Verbindung zu dieser Adresse möglich';

  @override
  String get errExtConnectorKeyMissing =>
      'Kein Zugriffstoken auf diesem Gerät. Geben Sie hier eines ein oder erlauben Sie diesem Connector, Passwörter zu synchronisieren.';

  @override
  String get errExtTls => 'TLS-Zertifikatsprüfung fehlgeschlagen';

  @override
  String get errExtTooLarge => 'Der Dienst hat zu viele Daten zurückgegeben';

  @override
  String errExtRejected(String reason) {
    return 'Der Dienst hat die Anfrage abgelehnt: $reason';
  }

  @override
  String errExtError(String code) {
    return 'Der Dienst hat einen Fehler zurückgegeben ($code)';
  }

  @override
  String get errExtTokenInvalid => 'Ungültiges Zugriffstoken';

  @override
  String get errExtNoMcp => 'Diese Adresse bietet keinen MCP-Endpunkt';

  @override
  String get errArtworkCancelled => 'Das Laden des Bildes wurde abgebrochen';

  @override
  String get errArtworkQuota => 'Nicht genügend Platz im Bildcache';

  @override
  String get errArtworkUnauthorized => 'Bildadresse nicht autorisiert';

  @override
  String get errArtworkTypeSize => 'Ungültiger Bildtyp oder -größe';

  @override
  String get errArtworkEmptyOrLarge => 'Das Bild ist leer oder zu groß';

  @override
  String get errArtworkContentType => 'Nicht unterstützter Bildinhaltstyp';

  @override
  String get errArtworkDecodeSize => 'Das dekodierte Bild ist zu groß';

  @override
  String get errArtworkWait =>
      'Warten Sie, bis das Bild vollständig geladen ist';

  @override
  String get errLibraryClosing => 'Die Mediathek wird geschlossen';

  @override
  String get errNameRequired => 'Bitte geben Sie einen Namen ein';

  @override
  String get errSeasonCycle =>
      'Die Quelle hat eine zirkuläre Staffel-/Folgenbeziehung zurückgegeben';

  @override
  String get errInvalidPagingShort => 'Ungültige Seitenangabe';

  @override
  String get errTitleRequired => 'Bitte geben Sie einen Titel ein';

  @override
  String get errScanRunning => 'Es läuft bereits ein Scan.';

  @override
  String get errFileSourceMissing => 'Die Dateiquelle existiert nicht';

  @override
  String get errFileSourceDisabled => 'Die Dateiquelle ist deaktiviert';

  @override
  String get errSourceScanDisabled =>
      'Das Scannen ist für diese Quelle nicht aktiviert';

  @override
  String get errScanTooLarge =>
      'Der Scanbereich ist zu groß. Schränken Sie ihn ein';

  @override
  String get errScanBindingChanged =>
      'Die Verbindung oder die Dateiquelle hat sich geändert. Scannen Sie erneut.';

  @override
  String get errSourceIdentityMismatch =>
      'Die Identität der Quelle stimmt nicht überein';

  @override
  String get errSourceCursorStuck =>
      'Der Seitencursor der Quelle hat sich nicht weiterbewegt';

  @override
  String get errScanIncomplete =>
      'Der Scan wurde nicht abgeschlossen. Prüfen Sie die Quelle und versuchen Sie es erneut';

  @override
  String get aiToolContextGet => 'Aktuelle Seite lesen';

  @override
  String get aiToolSourceList => 'Medienquellen auflisten';

  @override
  String get aiToolSourceBrowse => 'Ordner durchsuchen';

  @override
  String get aiToolLibraryQuery => 'Mediathek abfragen';

  @override
  String get aiToolMediaGet => 'Mediendetails anzeigen';

  @override
  String get aiToolNfoRead => 'NFO-Metadaten lesen';

  @override
  String get aiToolSearchMedia => 'Medien suchen';

  @override
  String get aiToolProgressQuery => 'Wiedergabefortschritt anzeigen';

  @override
  String get aiToolPlaybackGet => 'Wiedergabestatus abrufen';

  @override
  String get aiToolPlaybackOpen => 'Wiedergabe öffnen';

  @override
  String get aiToolPlaybackPause => 'Pausieren';

  @override
  String get aiToolPlaybackResume => 'Wiedergabe fortsetzen';

  @override
  String get aiToolPlaybackStop => 'Wiedergabe stoppen';

  @override
  String get aiToolPlaybackSeek => 'Springen';

  @override
  String get aiToolPlaybackSetSpeed => 'Geschwindigkeit festlegen';

  @override
  String get aiToolPlaybackSetVolume => 'Lautstärke festlegen';

  @override
  String get aiToolPlaybackSetSubtitle => 'Untertitel festlegen';

  @override
  String get aiToolMediaProcessingCapabilities =>
      'Funktionen zur Medienverarbeitung abfragen';

  @override
  String get aiToolMediaProbe => 'Medien analysieren';

  @override
  String get aiToolMediaTranscode => 'Transkodieren / Ausschnitt erstellen';

  @override
  String get aiToolMediaExtractAudio => 'Audio extrahieren';

  @override
  String get aiToolMediaSnapshot => 'Standbild';

  @override
  String get aiToolMediaSaveToSource => 'In der Quelle speichern';

  @override
  String get aiToolTaskGet => 'Verarbeitungsaufgabe abfragen';

  @override
  String get aiToolTaskList => 'Verarbeitungsaufgaben auflisten';

  @override
  String get aiToolTaskCancel => 'Verarbeitungsaufgabe abbrechen';

  @override
  String get aiToolTaskRetry => 'Verarbeitungsaufgabe erneut versuchen';

  @override
  String get aiToolSpeechRecognitionStatus =>
      'Status der Spracherkennung abfragen';

  @override
  String get aiToolSubtitleGenerate => 'Untertitel erkennen';

  @override
  String get aiToolTranscriptGenerate => 'Transkript erstellen';

  @override
  String get aiToolSubtitleTaskGet => 'Untertitelaufgabe abfragen';

  @override
  String get aiToolSubtitleTaskCancel => 'Untertitelaufgabe abbrechen';

  @override
  String get aiToolSubtitleSave => 'Untertitel speichern';

  @override
  String get aiToolPluginStatus => 'Plugin-Status anzeigen';

  @override
  String get aiToolMcpTavilyWebSearch => 'Websuche';

  @override
  String get aiToolWebFetch => 'Webseite lesen';

  @override
  String get aiArgQuery => 'Suchbegriff';

  @override
  String get aiArgUrl => 'URL';

  @override
  String get aiArgRange => 'Bereich';

  @override
  String get aiArgEnd => 'Ende';

  @override
  String get aiArgWholeMedia => 'gesamtes Medium';

  @override
  String get aiArgTime => 'Zeit';

  @override
  String get aiArgPosition => 'Position';

  @override
  String get aiArgPreset => 'Voreinstellung';

  @override
  String get aiArgLanguage => 'Sprache';

  @override
  String get aiArgFormat => 'Format';

  @override
  String get aiArgSpeed => 'Geschwindigkeit';

  @override
  String get aiArgVolume => 'Lautstärke';

  @override
  String get aiArgSwitch => 'Schalter';

  @override
  String get aiArgOff => 'aus';

  @override
  String get aiArgWait => 'Warten';

  @override
  String get aiToolInput => 'EINGABE';

  @override
  String get aiToolOutput => 'AUSGABE';

  @override
  String get aiActivityThinking => 'Denkt nach';

  @override
  String get aiActivityAnswering => 'Antwortet';

  @override
  String get aiActivityRunningDefault => 'Wird ausgeführt';

  @override
  String get aiReasoningStreaming => 'Denkt nach…';

  @override
  String get aiReasoningDone => 'Nachgedacht';

  @override
  String get aiReasoningUnderSecond => 'Weniger als eine Sekunde nachgedacht';

  @override
  String get aiStillRunning => 'Die Aufgabe läuft noch im Hintergrund.';

  @override
  String get aiStatusQueued => 'in Warteschlange';

  @override
  String get aiStatusPreparing => 'wird vorbereitet';

  @override
  String get aiStatusRunning => 'wird ausgeführt';

  @override
  String get aiStatusCancelling => 'wird abgebrochen';

  @override
  String get aiStatusSucceeded => 'abgeschlossen';

  @override
  String get aiStatusFailed => 'fehlgeschlagen';

  @override
  String get aiStatusCancelled => 'abgebrochen';

  @override
  String get aiStatusInterrupted => 'unterbrochen';

  @override
  String get aiStageExtracting => 'Audio wird extrahiert';

  @override
  String get aiStageUploading => 'wird hochgeladen';

  @override
  String get aiStageQueued => 'in Warteschlange';

  @override
  String get aiStageTranscribing => 'wird transkribiert';

  @override
  String get aiStageFormatting => 'wird formatiert';

  @override
  String aiArgWaitValue(String seconds) {
    return 'max. $seconds s warten';
  }

  @override
  String aiStepPreparing(String name) {
    return '$name wird vorbereitet…';
  }

  @override
  String aiStepRunning(String name) {
    return '$name wird ausgeführt…';
  }

  @override
  String aiStepWaiting(String name) {
    return '$name erlauben?';
  }

  @override
  String aiStepFailed(String name) {
    return '$name fehlgeschlagen';
  }

  @override
  String aiStepCancelled(String name) {
    return '$name abgebrochen';
  }

  @override
  String aiShowAll(int count) {
    return 'Alle anzeigen ($count Zeichen)';
  }

  @override
  String aiActivityPreparingTool(String name) {
    return 'Wird vorbereitet: $name';
  }

  @override
  String aiActivityTool(String name) {
    return 'Wird ausgeführt: $name';
  }

  @override
  String aiActivityConfirm(String name) {
    return 'Wartet auf Ihre Bestätigung: $name';
  }

  @override
  String aiStepNumber(int step) {
    return 'Schritt $step';
  }

  @override
  String aiReasoningSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds Sekunden',
      one: '1 Sekunde',
    );
    return '$_temp0 nachgedacht';
  }

  @override
  String aiReasoningMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten nachgedacht',
      one: 'Eine Minute nachgedacht',
    );
    return '$_temp0';
  }

  @override
  String get cloudJianguoyun => 'Jianguoyun';

  @override
  String get cloud123 => '123 Cloud Drive';

  @override
  String get cloudJianguoyunHelp =>
      'Verwenden Sie Ihr Konto und ein Passwort für eine App von Drittanbietern. Der Standard-WebDAV-Ordner kann geändert werden.';

  @override
  String get cloud123Help =>
      'Stellen Sie zuerst sicher, dass Ihr 123-Konto WebDAV-Zugriff umfasst. Geben Sie die genaue URL und die Zugangsdaten aus der offiziellen Konsole ein. Die Verfügbarkeit hängt von Ihrem Tarif ab.';

  @override
  String get cloudPreset => 'WebDAV-Voreinstellung';

  @override
  String get cloudCustom => 'Eigener WebDAV-Dienst';

  @override
  String get catSummaryCloudDrive =>
      'Dateien in Ihrem Cloud-Laufwerk durchsuchen und abspielen.';

  @override
  String get cloudSignIn => 'Im Browser anmelden';

  @override
  String get cloudSignInHelp =>
      'Nur Lesezugriff. Wählen Sie unten den Stammordner aus. Um OneDrive vollständig zu trennen, entfernen Sie diese App auch in den Berechtigungen Ihres Microsoft-Kontos.';

  @override
  String get cloudNotConfigured =>
      'Die Cloud-Anmeldung ist in diesem Build nicht verfügbar. Der Herausgeber muss eine OAuth-Anwendung konfigurieren.';

  @override
  String get cloudSignInFailed =>
      'Cloud-Anmeldung fehlgeschlagen. Bitte versuchen Sie es erneut.';

  @override
  String get cloudUnsupportedOnTv =>
      'Auf diesem Fernseher ist die Anmeldung bei diesem Cloud-Speicher nicht möglich. Verwenden Sie ihn auf Smartphone oder Computer, oder fügen Sie Ihre Dateien hier über WebDAV oder SMB hinzu.';

  @override
  String get cloudNoBrowser =>
      'Auf diesem Gerät ist kein Browser für die Cloud-Anmeldung verfügbar. Installieren Sie einen und versuchen Sie es erneut, oder fügen Sie Ihre Dateien über WebDAV oder SMB hinzu.';

  @override
  String cloudDeviceCodeHint(String url) {
    return 'Scannen Sie den QR-Code mit Ihrem Smartphone oder öffnen Sie $url. Geben Sie dann diesen Code ein und melden Sie sich an.';
  }

  @override
  String get cloudCallbackInvalid =>
      'Der Autorisierungs-Callback konnte nicht überprüft werden.';

  @override
  String get cloudBrowserDone =>
      'Anmeldung empfangen. Sie können diese Seite schließen und zu OpenPlayX zurückkehren.';

  @override
  String get cloudSignInTimedOut =>
      'Zeitüberschreitung bei der Anmeldung. Bitte versuchen Sie es erneut.';

  @override
  String get cloudPortInUse =>
      'Der für die Anmeldung benötigte Port wird von einem anderen Programm verwendet. Schließen Sie es und versuchen Sie es erneut.';

  @override
  String get cloudRoot => 'Ausgewählter Stammordner';

  @override
  String get cloudRootHelp =>
      'Öffnen Sie einen Ordner, um ihn als Stammordner auszuwählen. Nur Dateien unterhalb dieses Ordners werden durchsucht und gescannt.';

  @override
  String get cloudReauthorize =>
      'Die Autorisierung ist abgelaufen oder wurde widerrufen. Bitte melden Sie sich erneut an.';

  @override
  String get cloudPersonalOnly =>
      'Nur persönliche OneDrive-Konten werden unterstützt.';

  @override
  String get cloudDisconnect => 'Konto trennen';

  @override
  String get cloudDisconnectHelp =>
      'Entfernt diese Quelle samt ihren Mediathekseinträgen und der Anmeldung auf diesem Gerät. Die laufende Wiedergabe daraus endet; die Dateien im Cloudspeicher bleiben unverändert. Entfernen Sie diese App auch in den Berechtigungen Ihres Microsoft- oder Dropbox-Kontos, um die Autorisierung der Plattform zu widerrufen.';

  @override
  String get plSwitchToLandscape => 'Zum Querformat wechseln';

  @override
  String get plSwitchToPortrait => 'Zum Hochformat wechseln';

  @override
  String get followSystemOrientation => 'Systemausrichtung folgen';

  @override
  String get aiUsePlatform => 'Standarddienst der Plattform verwenden';

  @override
  String get aiUsePlatformHint =>
      'Keine API-URL, kein Modell und kein Schlüssel erforderlich.';

  @override
  String get aiPlatformService => 'Plattformdienst';

  @override
  String get aiPlatformPrivacy =>
      'Unterhaltungen und Werkzeugkontext werden an die OpenPlayX Cloud gesendet. Kein API-Schlüssel erforderlich; es gelten Kontingente und Anfragelimits der Plattform.';

  @override
  String get aiCustomService => 'Eigenen KI-Dienst verwenden';

  @override
  String get aiCustomServiceHint =>
      'Unterhaltungen und Werkzeugkontext werden direkt an den konfigurierten API-Endpunkt gesendet. Der Anbieter berechnet oder begrenzt die Nutzung. Bei localhost gelten die verfügbaren lokalen Ressourcen. Ihr API-Schlüssel bleibt auf diesem Gerät.';

  @override
  String get detailVideoFile => 'Videodatei';

  @override
  String get detailNoCatalogInfo =>
      'Es liegen noch keine Film- oder Serieninformationen vor. Das Video kann direkt abgespielt werden.';

  @override
  String get detailPlaybackProgress => 'Wiedergabefortschritt';

  @override
  String get detailFiles => 'Videodateien';

  @override
  String get voiceSettings => 'Sprachtranskription';

  @override
  String get voiceSettingsHint =>
      'Audio wird nach der Aufnahme hochgeladen. Mit „Stoppen“ können Sie den Text bearbeiten, mit „Senden“ wird er transkribiert und direkt gesendet.';

  @override
  String get voiceSettingsError =>
      'Prüfen Sie Transkriptionsadresse, Modell und API-Schlüssel in den Einstellungen. Der Schlüssel muss im sicheren lokalen Speicher gespeichert sein.';

  @override
  String get voiceStart => 'Spracheingabe starten';

  @override
  String get voiceStop => 'Stoppen und transkribieren';

  @override
  String get voiceSend => 'Transkribieren und senden';

  @override
  String get voiceRecording =>
      'Aufnahme läuft… Stoppen, um zu transkribieren, oder abbrechen, um sie zu verwerfen.';

  @override
  String get voiceTranscribing => 'Wird transkribiert…';

  @override
  String get voicePreparing => 'Mikrofon wird vorbereitet…';

  @override
  String get voiceUnsupported =>
      'Sprachaufnahmen werden auf dieser Plattform oder diesem Gerät nicht unterstützt.';

  @override
  String get voiceRecorderMissing =>
      'Die Spracheingabe benötigt den Befehl parecord. Installieren Sie das Paket pulseaudio-utils und versuchen Sie es erneut.';

  @override
  String get voicePermission =>
      'Mikrofonberechtigung verweigert. Erlauben Sie den Zugriff auf das Mikrofon in den Systemeinstellungen und versuchen Sie es erneut.';

  @override
  String get voiceEmpty =>
      'Es wurde keine Sprache erkannt. Versuchen Sie es erneut.';

  @override
  String get voiceTooLarge =>
      'Die Aufnahme ist zu groß. Bitte nehmen Sie eine kürzere Nachricht auf.';

  @override
  String get voiceRecordingError =>
      'Audio konnte nicht aufgenommen werden. Prüfen Sie Ihr Mikrofon und versuchen Sie es erneut.';

  @override
  String get voiceTranscriptionError =>
      'Transkription fehlgeschlagen. Prüfen Sie Netzwerk und Transkriptionseinstellungen und versuchen Sie es erneut.';

  @override
  String get sourceCategoryMediaServer => 'Medienserver';

  @override
  String get sourceCategoryCloud => 'Cloud-Speicher';

  @override
  String get sourceCategoryLocal => 'Lokaler Speicher';

  @override
  String get sourcePickerHelp =>
      'Wählen Sie eine Quelle und einen Medienordner aus. Beim Scannen wird nur ein Index erstellt, ohne Dateien herunterzuladen. Gefundene Videos erscheinen nach und nach auf der Startseite.';

  @override
  String get sourceChooseMediaFolder => 'Medienordner auswählen';

  @override
  String get sourceAddFolderToLibrary => 'Ordner zur Mediathek hinzufügen';

  @override
  String get sourceConnect => 'Verbinden';

  @override
  String get homeAddSourceHelp =>
      'Fügen Sie eine Medienquelle hinzu, und Ihre Videos erscheinen hier.';

  @override
  String get addVideo => 'Videos hinzufügen';

  @override
  String get addAndShowHome => 'Hinzufügen und auf der Startseite anzeigen';

  @override
  String get homeScanScope => 'Videoordner oder Mediathek';

  @override
  String get homeScanScopeHelp =>
      'Videos in diesem Ordner und seinen Unterordnern erscheinen auf der Startseite. Wählen Sie bei Bedarf im nächsten Schritt eine Freigabe, einen Bucket oder eine Mediathek aus.';

  @override
  String get homeSavedConnections => 'Gespeicherte Verbindungen';

  @override
  String get homeBindingFailed =>
      'Die Verbindung wurde gespeichert, aber die Videos wurden noch nicht zur Startseite hinzugefügt. Versuchen Sie es hier erneut oder wählen Sie die gespeicherte Verbindung unter „Videos hinzufügen“ aus.';

  @override
  String homeFindingVideos(int count) {
    return 'Videos werden gesucht · $count gefunden';
  }

  @override
  String get homeScanInterrupted =>
      'Der Scan wurde unterbrochen. Bereits gefundene Videos sind verfügbar.';

  @override
  String get homeNoVideos => 'Keine Videos in diesem Bereich gefunden.';

  @override
  String get homeAdjustScope => 'Anderen Ordner auswählen';

  @override
  String get remotePlatformTitle => 'Plattformstandard';

  @override
  String get remotePlatformHint =>
      'Melden Sie sich an, um die Relay-Knoten der Plattform und die für dieses Gerät freigegebenen Dienste zu laden.';

  @override
  String get remotePlatformLogin => 'Anmelden';

  @override
  String get remotePlatformGoogle => 'Weiter mit Google';

  @override
  String get remotePlatformApple => 'Weiter mit Apple';

  @override
  String get remotePlatformSocialEmailRequired =>
      'Erlauben Sie den E-Mail-Zugriff und versuchen Sie es erneut. Bei Apple können Sie Ihre E-Mail-Adresse teilen oder verbergen.';

  @override
  String get remotePlatformSocialFailed =>
      'Die Anmeldung wurde nicht abgeschlossen. Bitte versuchen Sie es erneut.';

  @override
  String get remotePlatformSocialUnavailable =>
      'Diese Anmeldemethode ist noch nicht verfügbar.';

  @override
  String get remotePlatformLogout => 'Abmelden';

  @override
  String get remotePlatformRestore => 'Plattformstandard verwenden';

  @override
  String get remotePlatformActive => 'Plattformkonfiguration aktiv';

  @override
  String get remoteCustomActive => 'Eigene Konfiguration aktiv';

  @override
  String get remotePlatformEmail => 'E-Mail-Adresse des Kontos';

  @override
  String get remotePlatformAutomatic =>
      'Wird automatisch von Ihrem Connector ausgewählt';

  @override
  String get remotePlatformNode => 'Relay-Knoten';

  @override
  String get remotePlatformEmpty =>
      'Es sind keine Relay-Knoten bereit. Aktualisieren Sie die Ansicht, sobald ein Administrator einen Knoten aktiviert hat.';

  @override
  String get remotePlatformNoServices =>
      'Dieses Gerät hat noch keinen Zugriff auf Dienste.';

  @override
  String get remotePlatformExpired =>
      'Aktualisieren Sie, um die neuesten Plattformeinstellungen abzurufen. Die letzten Einstellungen werden weiterhin verwendet.';

  @override
  String remotePlatformRequestFailed(String code) {
    return 'Plattformanfrage fehlgeschlagen: $code';
  }

  @override
  String get remotePlatformNodeUnavailable =>
      'Warten, bis Ihr Connector seinen Relay-Knoten meldet';

  @override
  String get remoteNodeTest => 'Knoten testen';

  @override
  String get remoteNodeTestHint =>
      'Prüft die TCP/TLS-Verbindung dieses Geräts zu Relay-Knoten. Dienste zu Hause müssen Sie separat prüfen. Die App verwendet den Knoten, den Ihr Connector auswählt.';

  @override
  String get remoteNodeUnreachable => 'Nicht erreichbar';

  @override
  String remoteNodeLatency(int ms) {
    return '$ms ms';
  }

  @override
  String get remotePlatformNotLoaded =>
      'Die Plattformeinstellungen konnten nicht geladen werden. Aktualisieren Sie die Ansicht, um es erneut zu versuchen.';

  @override
  String get remotePlatformRegister => 'Plattformkonto registrieren';

  @override
  String get remotePlatformRegisterHint =>
      'Geben Sie Ihre E-Mail-Adresse ein. Wir senden Ihnen einen 6-stelligen Code, um die Registrierung abzuschließen.';

  @override
  String get remotePlatformSendRegistration => 'Bestätigungscode senden';

  @override
  String get remotePlatformRegistrationSent =>
      'Wenn diese E-Mail-Adresse registriert werden kann, wurde ein Bestätigungscode gesendet. Prüfen Sie Ihren Posteingang und Spam-Ordner.';

  @override
  String remotePlatformCodeSentTo(String email) {
    return 'Geben Sie den an $email gesendeten 6-stelligen Code ein und legen Sie ein Passwort fest. Der Code läuft nach 30 Minuten ab.';
  }

  @override
  String get remotePlatformCode => 'Bestätigungscode';

  @override
  String get remotePlatformNewPassword => 'Passwort (mindestens 12 Zeichen)';

  @override
  String get remotePlatformConfirmPassword => 'Passwort bestätigen';

  @override
  String get remotePlatformCompleteRegistration => 'Konto erstellen';

  @override
  String get remotePlatformResendCode => 'Code erneut senden';

  @override
  String remotePlatformResendCodeIn(int seconds) {
    return 'Erneut senden in $seconds s';
  }

  @override
  String get remotePlatformChangeEmail => 'E-Mail-Adresse ändern';

  @override
  String get remotePlatformInvalidCode => 'Der Bestätigungscode ist falsch.';

  @override
  String get remotePlatformCodeExpired =>
      'Dieser Code ist abgelaufen oder wurde zu oft falsch eingegeben. Senden Sie einen neuen Code.';

  @override
  String get remotePlatformPasswordTooShort =>
      'Das Passwort muss mindestens 12 Zeichen umfassen.';

  @override
  String get remotePlatformPasswordMismatch =>
      'Die Passwörter stimmen nicht überein.';

  @override
  String get remotePlatformRegistered =>
      'Konto erstellt. Melden Sie sich mit Ihrem neuen Passwort an.';

  @override
  String get remotePlatformInvalidEmail =>
      'Geben Sie eine gültige E-Mail-Adresse ein.';

  @override
  String get remotePlatformRegistrationFailed =>
      'Die Registrierung konnte nicht abgeschlossen werden. Versuchen Sie es erneut.';

  @override
  String get remoteTabCloud => 'Cloud';

  @override
  String get remoteTabLocal => 'Lokaler Import';

  @override
  String get remoteModeActive => 'Aktiv';

  @override
  String get remoteModeInactive => 'Nicht aktiv';

  @override
  String get remoteCloudInactiveHint =>
      'Der Fernzugriff verwendet den lokalen Import. Aktivieren Sie die Cloud-Konfiguration, um zu wechseln.';

  @override
  String get remoteLocalInactiveHint =>
      'Der Fernzugriff verwendet die Cloud-Konfiguration. Aktivieren Sie den lokalen Import, um zu wechseln.';

  @override
  String get remoteLocalEmptyHint =>
      'Importieren Sie Einstellungen aus Relay, um sie sofort für den Fernzugriff zu verwenden.';

  @override
  String get remoteEnableCloud => 'Cloud-Konfiguration aktivieren';

  @override
  String get remoteEnableLocal => 'Lokalen Import aktivieren';

  @override
  String get remoteEnableCloudConfirmTitle =>
      'Zur Cloud-Konfiguration wechseln?';

  @override
  String get remoteEnableCloudConfirmMessage =>
      'Die lokalen Einstellungen bleiben auf diesem Gerät. Sie können jederzeit zurückwechseln.';

  @override
  String get remoteEnableLocalConfirmTitle => 'Zum lokalen Import wechseln?';

  @override
  String get remoteEnableLocalConfirmMessage =>
      'Ihr Cloud-Konto bleibt angemeldet. Sie können jederzeit zurückwechseln.';

  @override
  String get remoteImportReplaceCloudTitle => 'Importieren und dazu wechseln?';

  @override
  String get remoteImportReplaceCloudMessage =>
      'Der Fernzugriff wechselt sofort zu den importierten Einstellungen. Auf dem Tab „Cloud“ können Sie zurückwechseln.';

  @override
  String get remoteClearActiveMessage =>
      'Entfernt den lokalen Import und seine Zugangsdaten von diesem Gerät. Der Fernzugriff wechselt zur Cloud-Konfiguration.';

  @override
  String get remoteSwitched => 'Gewechselt.';

  @override
  String get remoteSwitch => 'Wechseln';

  @override
  String get tmdbCloudHint =>
      'OpenPlayX fragt TMDB für Sie ab, ohne dass Sie einen API-Schlüssel benötigen. Nur Titel, Jahre, IDs und Sprache werden gesendet.';

  @override
  String get tmdbLocalHint =>
      'Verbinden Sie sich direkt mit Ihrem eigenen API-Schlüssel mit TMDB. Der Schlüssel bleibt auf diesem Gerät.';

  @override
  String get voiceCloudHint =>
      'Audio wird zur Transkription über OpenPlayX an OpenAI gesendet. Kein API-Schlüssel erforderlich.';

  @override
  String get voiceConnectionOk =>
      'Verbunden. Der Transkriptionsdienst hat das Test-Audio akzeptiert.';

  @override
  String get voiceConnectionTimeout =>
      'Zeitüberschreitung beim Verbindungstest. Prüfen Sie Endpunkt und Netzwerk und versuchen Sie es erneut.';

  @override
  String get voiceConnectionTestHint =>
      'Sendet eine Sekunde Stille. Das Mikrofon wird nicht verwendet und Änderungen werden nicht gespeichert.';

  @override
  String get llmModelSettings => 'Chatmodell (LLM)';

  @override
  String get whisperModelSettings => 'Whisper-Modell';

  @override
  String get assistantAdvancedSettings => 'Erweiterte Einstellungen';

  @override
  String get settingsPlayer => 'Player';

  @override
  String get settingsSubtitles => 'Untertitel';

  @override
  String get connectorSources => 'Vom Connector';

  @override
  String get connectorSourceDiscovered =>
      'Automatisch erkannt. Melden Sie sich an, um einen Ordner auszuwählen.';

  @override
  String get connectorSourceLogin => 'Anmelden und verbinden';

  @override
  String get connectorSourceSetup => 'Dienst verbinden';

  @override
  String get connectorSourceManaged =>
      'Die Diensteinstellungen werden vom Connector verwaltet. Anmeldung und Ordner bleiben auf diesem Gerät.';

  @override
  String get connectorSourceHide => 'Auf diesem Gerät ausblenden';

  @override
  String get connectorSourceHideHelp =>
      'Blendet die Quelle nur in dieser Liste aus. Anmeldung und Ordner bleiben erhalten und vorhandene Inhalte auf der Startseite sind weiterhin verfügbar. Deaktivieren Sie die Verbindung, um sie nicht mehr zu verwenden.';

  @override
  String get connectorSourcesHidden => 'Ausgeblendete Quellen';

  @override
  String get connectorSourceRestore => 'Wieder einblenden';

  @override
  String get connectorSourceNoneHidden => 'Keine ausgeblendeten Quellen';

  @override
  String get connectorSourceDisabled => 'Dienst deaktiviert';

  @override
  String get connectorSourceRemoved => 'Dienst entfernt';

  @override
  String get connectorSourceSync => 'Quellen synchronisieren';

  @override
  String get connectorSourceSyncFailed =>
      'Synchronisierung nicht möglich. Die zuletzt erfolgreich geladene Quellenliste bleibt erhalten.';

  @override
  String get connectorSourceConnectionSettings => 'Verbindungseinstellungen';

  @override
  String get connectorSourceLoginHelp =>
      'Verwenden Sie das Konto des Medienservers. Lassen Sie beide Felder für den Gastzugriff leer, sofern dieser unterstützt wird.';

  @override
  String get connectorSourceRemoteOnlyHelp =>
      'Dieser Dienst wird über den Fernzugriff erreicht und wechselt nicht ins lokale Netzwerk.';

  @override
  String get connectorSourcePending => 'Noch nicht verbunden';

  @override
  String get connectorSourceLan => 'LAN-Verbindung';

  @override
  String get connectorSourceRemote => 'Fernverbindung';

  @override
  String get connectorSourceLoginDiscover => 'Anmelden, um Quellen zu finden';

  @override
  String get connectorSourceDetails => 'Dienstdetails';

  @override
  String get connectorSourceAccount => 'Kontoüberprüfung erforderlich';

  @override
  String get connectorSourceProtocolChanged =>
      'Diensttyp geändert. Richten Sie die Verbindung erneut ein.';

  @override
  String get connectorSourceNotReady =>
      'Der Connector hat noch keine Route gemeldet.';

  @override
  String get connectorSourceClearLocal => 'Gerätekonfiguration löschen';

  @override
  String get connectorSourceClearLocalHelp =>
      'Löscht Anmeldung und Ordner dieses Geräts und blendet die Quelle aus. Der Connector gibt den Dienst weiterhin frei. Blenden Sie die Quelle wieder ein, um sie neu einzurichten.';

  @override
  String get asrPlatform => 'Integrierte Cloud-Erkennung';

  @override
  String get asrPlatformHint =>
      'Keine Einrichtung erforderlich. Audio wird in die Cloud hochgeladen.';

  @override
  String get asrLocal => 'Modell auf dem Gerät';

  @override
  String get asrLocalHint =>
      'Laden Sie zuerst ein Modell herunter. Audio bleibt auf diesem Gerät.';

  @override
  String get asrCustom => 'Eigene API';

  @override
  String get asrCustomHint =>
      'Verbinden Sie Ihren eigenen Spracherkennungsdienst über eine OpenAI-kompatible API.';

  @override
  String get asrProtocol => 'API-Protokoll';

  @override
  String get asrGenerateWhole => 'Vollständige Untertitel erstellen';

  @override
  String asrChunkProgress(String done, String total) {
    return '$done von $total Abschnitten fertig. Versuchen Sie es erneut, um fortzufahren.';
  }

  @override
  String get asrBusyRetry =>
      'Der Dienst ist ausgelastet. Versuchen Sie es erneut, um an der letzten Stelle fortzufahren.';

  @override
  String get asrPlatformUnavailable =>
      'Limit für die Online-Erkennung erreicht. Versuchen Sie es später erneut oder wechseln Sie den Dienst.';

  @override
  String get plPictureInPicture => 'Bild in Bild';

  @override
  String get plExitPictureInPicture => 'Bild in Bild beenden';

  @override
  String get plPictureInPictureFailed =>
      'Bild in Bild konnte nicht gestartet werden. Versuchen Sie es erneut.';

  @override
  String get alignTitle => 'Untertitel ausrichten';

  @override
  String get alignAuto => 'Referenzausrichtung';

  @override
  String get alignManual => 'Manueller Versatz';

  @override
  String get alignHistory => 'Ausrichtungsverlauf';

  @override
  String get alignIntro =>
      'Wählen Sie eine SRT-Datei, die bereits zu diesem Video passt und dieselbe Dialogsprache verwendet. Die Ausrichtung erfolgt auf diesem Gerät.';

  @override
  String get alignSource => 'Aktueller Untertitel';

  @override
  String get alignReference => 'Referenz-SRT auswählen';

  @override
  String get alignStart => 'Ausrichtung starten';

  @override
  String get alignReading => 'Untertiteldateien werden gelesen…';

  @override
  String get alignMatching => 'Dialoge werden abgeglichen und Zeiten geprüft…';

  @override
  String get alignResult => 'Ausrichtung bereit zur Vorschau';

  @override
  String get alignReview => 'Ausrichtung muss geprüft werden';

  @override
  String get alignReviewHelp =>
      'Untertitel unverändert. Prüfen Sie Version und Sprache der Referenz oder passen Sie die Verzögerung manuell an.';

  @override
  String get alignApply => 'Ausgerichtete Kopie verwenden';

  @override
  String get alignPreview => 'Vorschau im Player';

  @override
  String get alignOriginal => 'Zurück zum Original';

  @override
  String get alignApplied => 'Ausgerichteter Untertitel angewendet';

  @override
  String get alignPreviewing => 'Vorschau des ausgerichteten Untertitels';

  @override
  String get alignRetained =>
      'Sie können zu den ursprünglichen Untertiteln zurückwechseln.';

  @override
  String get alignCoverage => 'Übereinstimmende Dialoge';

  @override
  String get alignError => 'P95-Abweichung unabhängiger Ankerpunkte';

  @override
  String get alignScale => 'Skalierung der Zeitachse';

  @override
  String get alignOffset => 'Versatz der Zeitachse';

  @override
  String get alignInvalid =>
      'Ungültige Untertiteleinträge nach der Ausrichtung';

  @override
  String get alignEvidence =>
      'Die Werte zeigen die Übereinstimmung mit der Referenz, nicht die Wahrscheinlichkeit der Richtigkeit. Nur feste und lineare Korrekturen werden unterstützt.';

  @override
  String get alignChooseFiles =>
      'Wählen Sie zuerst einen lokalen SRT-Untertitel und eine andere Referenz-SRT aus.';

  @override
  String get alignInsufficient =>
      'Es stimmen zu wenige unterschiedliche Zeilen überein. Versuchen Sie eine Referenz in derselben Sprache und Version.';

  @override
  String get alignReadFailed =>
      'Diese Untertitel konnten nicht gelesen oder verarbeitet werden. Verwenden Sie gültige UTF-8-kodierte SRT-Dateien mit bis zu 4 MB und 12.000 Einträgen.';

  @override
  String get alignApplyFailed =>
      'Untertitel konnten nicht gewechselt werden. Prüfen Sie die ausgewählte Spur und versuchen Sie es erneut.';

  @override
  String get alignSourceChanged =>
      'Der ausgewählte Untertitel hat sich geändert. Stellen Sie ihn wieder her oder führen Sie die Ausrichtung erneut aus.';

  @override
  String get alignDelayHelp =>
      'Bei positiven Werten erscheinen Untertitel später, bei negativen früher. Die Datei bleibt unverändert.';

  @override
  String get alignHistoryEmpty =>
      'In dieser Wiedergabesitzung wurde keine Ausrichtung angewendet.';

  @override
  String get alignHistorySession =>
      'Der Verlauf gilt nur für diese Wiedergabesitzung. Erstellte Kopien bleiben im App-Speicher erhalten.';

  @override
  String get alignCollapse => 'Einklappen und weiterschauen';

  @override
  String get alignPreviewAnchor => 'Zum Prüfzeitpunkt springen';

  @override
  String get alignReset => 'Verzögerung zurücksetzen';

  @override
  String get alignReferenceSaved =>
      'Gespeicherte Untertitel aus der Spracherkennung verwenden';

  @override
  String get alignTvNoReference =>
      'Noch kein Referenzuntertitel vorhanden. Laden Sie zuerst eine passende SRT-Datei über „Online-Untertitel“ oder verwenden Sie „Manueller Versatz“.';

  @override
  String get alignNoSource =>
      'Wählen Sie externe oder gespeicherte SRT-Untertitel zum Ausrichten aus. Eingebettete und bildbasierte Untertitel werden hier nicht unterstützt.';

  @override
  String get webPlaybackTitle => 'Web-Wiedergabe';

  @override
  String get webPlaybackDescription =>
      'Freigegebene Medien im Browser im selben lokalen Netzwerk ansehen.';

  @override
  String get webPlaybackEnabled => 'Web-Wiedergabe aktivieren';

  @override
  String get webPlaybackInterface => 'Netzwerkschnittstelle';

  @override
  String get webPlaybackNoNetwork =>
      'Keine lokale IPv4-Adresse gefunden. Verbinden Sie sich mit Ihrem lokalen Netzwerk und versuchen Sie es erneut.';

  @override
  String get webPlaybackAddress => 'Adresse für den Browser';

  @override
  String get webPlaybackPreview => 'Browser öffnen';

  @override
  String get webPlaybackPairing => 'Gerät verbinden';

  @override
  String get webPlaybackCode => 'Kopplungscode';

  @override
  String get webPlaybackCodeHelp =>
      'Öffnen Sie die obige Adresse auf einem anderen Gerät und geben Sie diesen Code ein. Er ist 5 Minuten gültig.';

  @override
  String get webPlaybackRefreshCode => 'Neuer Kopplungscode';

  @override
  String get webPlaybackExpired =>
      'Der Code ist abgelaufen. Fordern Sie einen neuen Kopplungscode an.';

  @override
  String get webPlaybackShare => 'Freigegebene Ordner';

  @override
  String get webPlaybackShareHelp =>
      'Nur ausgewählte, aktivierte Ordner werden freigegeben. Beim Aufheben der Freigabe wird die Wiedergabe gestoppt.';

  @override
  String get webPlaybackNoScopes =>
      'Fügen Sie einen Ordner zu Ihrer Mediathek hinzu und scannen Sie ihn, bevor Sie ihn freigeben.';

  @override
  String get webPlaybackSessions => 'Laufende Wiedergaben';

  @override
  String get webPlaybackNoSessions => 'Derzeit sieht sich kein Gerät etwas an.';

  @override
  String get webPlaybackEndSession => 'Fernwiedergabe beenden';

  @override
  String get webPlaybackDirect => 'Direct Play · Originalqualität';

  @override
  String get webPlaybackKeepOpen =>
      'Lassen Sie die App geöffnet. Die unterstützten Formate variieren je nach Browser.';

  @override
  String get webPlaybackHttpNotice =>
      'Nur in einem vertrauenswürdigen lokalen Netzwerk verwenden. HTTP-Datenverkehr ist nicht verschlüsselt. Beim Beenden des Dienstes werden alle Geräte getrennt.';

  @override
  String get webPlaybackFailed =>
      'Die Web-Wiedergabe konnte nicht aktualisiert werden. Prüfen Sie das Netzwerk und stellen Sie sicher, dass Port 8090 nicht belegt ist.';

  @override
  String get webPlaybackCopied => 'Adresse kopiert';

  @override
  String get webPlaybackStopped => 'Dienst deaktiviert';

  @override
  String get tvViewDetails => 'Details ansehen';

  @override
  String get tvSeekHint =>
      'Links/rechts zur Vorschau · Bestätigen zum Springen · Zurück zum Abbrechen';

  @override
  String get tvPreciseHint => 'Nach oben für genaue Auswahl';

  @override
  String get syncTitle => 'Gemeinsamer Bereich';

  @override
  String get syncDescription =>
      'Einstellungen, Ressourcenidentitäten und Wiedergabeverlauf teilen. Zugangsdaten und Berechtigungen des Geräts bleiben lokal.';

  @override
  String get syncEnable => 'Bereichssynchronisierung aktivieren';

  @override
  String get syncDisable => 'Synchronisierung pausieren';

  @override
  String get syncNow => 'Jetzt synchronisieren';

  @override
  String get syncEnabled => 'Bereichssynchronisierung aktiviert';

  @override
  String get syncDisabled => 'Bereichssynchronisierung nicht aktiviert';

  @override
  String get syncCoverageTitle => 'Was wird synchronisiert?';

  @override
  String get syncCoverageEntry => 'Was wird synchronisiert?';

  @override
  String get syncCoverageEntryHint =>
      'Sehen Sie nach Quellentyp, ob Verbindungen, Passwörter, Medienkataloge und Wiedergabeverlauf synchronisiert werden.';

  @override
  String get syncCoverageIntro =>
      'Sobald die Synchronisierung beginnt, behandelt der Bereich die Medienquellen dieses Geräts wie unten dargestellt. Geräte, die dem Bereich beitreten, erhalten diese Quellen automatisch.';

  @override
  String get syncCoverageSource => 'Quelle';

  @override
  String get syncCoverageConnection => 'Verbindung';

  @override
  String get syncCoverageSecret => 'Passwort';

  @override
  String get syncCoverageLibrary => 'Medien & Verlauf';

  @override
  String get syncCoverageNetwork => 'SMB, WebDAV, FTP, SFTP, S3';

  @override
  String get syncCoverageMediaServers => 'Jellyfin, Emby, Plex';

  @override
  String get syncCoverageCloudDrives => 'OneDrive, Dropbox, Google Drive';

  @override
  String get syncCoverageLocal => 'Lokale Ordner, DLNA';

  @override
  String get syncCoverageAuto => 'Automatisch';

  @override
  String get syncCoverageEncrypted => 'Verschlüsselt';

  @override
  String get syncCoverageSynced => 'Synchronisiert';

  @override
  String get syncCoverageAccountFolder => 'Konto & Ordner';

  @override
  String get syncCoverageSignInEach => 'Auf jedem Gerät anmelden';

  @override
  String get syncCoverageStaysLocal => 'Dieses Gerät';

  @override
  String get syncCoverageNotSynced => 'Nicht synchronisiert';

  @override
  String get syncCoverageNoteSecrets =>
      'Passwörter und Medienserver-Token werden mit dem Bereichsschlüssel verschlüsselt synchronisiert; der Server sieht sie nie. Anmeldungen bei Cloud-Laufwerken werden regelmäßig erneuert, daher muss sich jedes Gerät selbst beim selben Konto anmelden.';

  @override
  String get syncCoverageNoteWebdav =>
      'WebDAV beinhaltet Jianguoyun und 123 Cloud Drive.';

  @override
  String get syncCoverageNoteHistory =>
      'Der vorhandene lokale Wiedergabeverlauf wird nicht automatisch importiert.';

  @override
  String get syncCoverageNoteJoin =>
      'Wenn Sie einem vorhandenen Bereich beitreten, werden die bisherigen Quellen dieses Geräts nicht übernommen. Beim Verlassen des Bereichs sind sie wieder da.';

  @override
  String get syncCoverageNoteDelete =>
      'Wenn Sie eine synchronisierte Verbindung auf einem Gerät löschen, wird sie nur von diesem Gerät entfernt.';

  @override
  String get syncCoverageAccept => 'Zustimmen und fortfahren';

  @override
  String syncCatalogProgress(int done, int total) {
    return 'Medienkatalog wird hochgeladen: $done / $total';
  }

  @override
  String syncFailure(String code) {
    return 'Die Synchronisierung konnte nicht abgeschlossen werden ($code). Zwischengespeicherte Daten bleiben erhalten.';
  }

  @override
  String get syncMemberPaused =>
      'Der Tarif des Bereichs ist abgelaufen oder wurde geändert, daher ist Ihre Synchronisierung pausiert. Wenden Sie sich an den Administrator des Bereichs.';

  @override
  String get syncSources => 'Gemeinsame Quellen';

  @override
  String get syncResources => 'Ressourcen und Wiedergabeverlauf';

  @override
  String get syncHistory => 'Wiedergabeverlauf';

  @override
  String get syncHistoryNotSynced =>
      'Dieses Medium wurde noch nicht synchronisiert, daher ist sein gemeinsamer Wiedergabeverlauf nicht verfügbar. Prüfen Sie Quelle und Synchronisierungsstatus in den Einstellungen.';

  @override
  String get syncHistoryEmpty => 'Es gibt noch keinen Wiedergabeverlauf.';

  @override
  String get syncRestore => 'Diesen Stand wiederherstellen';

  @override
  String get syncRestoreConfirm =>
      'Aktuellen Stand im Verlauf speichern und an der ausgewählten Stelle eine neue Sitzung starten?';

  @override
  String get syncConflict => 'Ein anderes Gerät hat diese Daten geändert';

  @override
  String get syncConflictDescription =>
      'Ihr Änderungsvorschlag bleibt erhalten. Prüfen Sie den neuesten Stand, bevor Sie entscheiden, welche Änderung beibehalten wird.';

  @override
  String get syncKeepMine => 'Meine Änderung behalten';

  @override
  String get syncKeepCloud => 'Cloud-Stand verwenden';

  @override
  String get syncCandidates => 'Offline-Stände zum Fortsetzen';

  @override
  String get syncEmpty => 'Noch keine gemeinsamen Einträge.';

  @override
  String get syncOnlyEpisode =>
      'Untertitelauswahl: nur diese Folge / dieses Element';

  @override
  String get syncWholeSeries => 'Untertitelauswahl: ganze Serie';

  @override
  String get syncReplace => 'Inhaltsersetzung bestätigen';

  @override
  String get syncReplaceConfirm =>
      'Eine neue Ressourcenidentität für diesen Inhalt registrieren? Der bisherige Wiedergabeverlauf bleibt bei der ursprünglichen Ressource.';

  @override
  String get syncLegacyDatabase =>
      'Diese ältere Mediathek muss ausdrücklich migriert werden. Ihre Daten sind erhalten geblieben; sichern Sie sie vor der Konvertierung.';

  @override
  String get syncPublicTemplate => 'Gemeinsame Quellenvorlage und Scanregeln';

  @override
  String get syncScanRoots => 'Relative Scan-Pfade (einer pro Zeile)';

  @override
  String get syncScanExclusions => 'Relative Ausschlusspfade (einer pro Zeile)';

  @override
  String get syncMediaOverrides => 'Gemeinsame Bilder und Metadaten';

  @override
  String get syncHidden => 'In diesem Konto ausblenden';

  @override
  String get syncTitleOverride => 'Anzeigetitel';

  @override
  String get syncOverviewOverride => 'Beschreibung';

  @override
  String get syncArtworkKey => 'TMDB-Posterpfad (optional)';

  @override
  String get syncDiscardCandidate =>
      'Cloud-Stand behalten und lokalen Verlauf aufbewahren';

  @override
  String get syncStateWatched => 'Als gesehen markieren';

  @override
  String get syncStateUnwatched => 'Als nicht gesehen markieren';

  @override
  String get syncStateClear => 'Aktuellen Fortschritt löschen';

  @override
  String get syncDevice => 'Gerät';

  @override
  String get syncEvent => 'Ereignis';

  @override
  String get syncCurrent => 'Aktueller Fortsetzungspunkt';

  @override
  String get syncRuleSaveFailed =>
      'Die gemeinsame Untertitelregel wurde nicht gespeichert; die Auswahl für diese Wiedergabe bleibt lokal.';

  @override
  String get syncRevoke => 'Synchronisierungszugriff widerrufen';

  @override
  String get syncRevokeConfirm =>
      'Synchronisierungszugriff für dieses Gerät widerrufen? Die zwischengespeicherten Daten bleiben lokal erhalten. Kontoanmeldung und Relay-Zugriff sind davon unabhängig.';

  @override
  String get syncReactivate =>
      'Melden Sie sich erneut an, um dieses Gerät wiederherzustellen';

  @override
  String get syncDevices => 'Synchronisierte Geräte';

  @override
  String get syncThisDevice => 'Dieses Gerät';

  @override
  String get syncSpaceTitle => 'Gemeinsamer Bereich';

  @override
  String get syncSpaceDescription =>
      'Teilen Sie Medien und Wiedergabeverlauf auf allen Ihren Geräten.';

  @override
  String get syncSpaceCreating => 'Ihr Bereich wird erstellt…';

  @override
  String get syncSpacePreparingDevice =>
      'Gerät wird für Synchronisierung und Fernzugriff eingerichtet…';

  @override
  String get syncSpaceCreate => 'Gemeinsamen Bereich erstellen';

  @override
  String get syncSpaceJoin => 'Von einem neuen Gerät beitreten';

  @override
  String get syncSpaceCreateHint =>
      'Keine E-Mail erforderlich. Sie können ein Bereichspasswort festlegen. Dieses Gerät wird Administrator; seine Quellen und sein Wiedergabeverlauf werden in den neuen Bereich übernommen.';

  @override
  String get syncSpaceJoinHint =>
      'Scannen Sie auf einem Gerät, das bereits im Bereich ist, den QR-Code oder geben Sie den Kopplungscode ein, um den Beitritt zu genehmigen. Quellen und Verlauf dieses Geräts werden vorerst ausgeblendet und sind nach dem Verlassen wieder da.';

  @override
  String get syncSpaceRecover => 'Bereich wiederherstellen';

  @override
  String get syncSpaceEmailRegisterAction => 'Registrieren';

  @override
  String get syncSpaceEmailLoginAction => 'Anmelden';

  @override
  String get syncSpaceRecoverAction => 'Wiederherstellen';

  @override
  String get syncSpaceJoinAction => 'Beitreten';

  @override
  String get syncSpaceCreateAction => 'Erstellen';

  @override
  String get syncSpaceEmailRegisterHint =>
      'Registrieren Sie sich mit einem Code, der an Ihre E-Mail gesendet wurde, und melden Sie sich anschließend an.';

  @override
  String get syncSpaceEmailRegister => 'Konto mit E-Mail-Adresse erstellen';

  @override
  String get syncSpaceEmailLoginHint =>
      'Für alle, die bereits ein E-Mail-Konto haben.';

  @override
  String get syncSpaceEmailLogin => 'Mit E-Mail anmelden';

  @override
  String get syncSpaceEmailFooter =>
      'Melden Sie sich mit Ihrer E-Mail-Adresse an. Sie können ein Bereichspasswort festlegen, um gespeicherte Dienstpasswörter auf neuen Geräten zu entsperren.';

  @override
  String get syncSpaceEmailSection => 'E-Mail-Konto';

  @override
  String get syncSpaceRecoverHint =>
      'Wenn Sie eine E-Mail-Adresse verknüpft haben, melden Sie sich damit an. Geben Sie andernfalls die Bereichs-ID und das Bereichspasswort ein. Die ID finden Sie in den Bereichseinstellungen.';

  @override
  String get syncSpaceJoinByDevice => 'Über ein anderes Gerät beitreten';

  @override
  String get syncSpaceJoinExisting => 'Bestehendem Bereich beitreten';

  @override
  String get syncSpaceRecommended => 'Ohne E-Mail';

  @override
  String get syncSpaceRecoveryKey => 'Wiederherstellungsschlüssel';

  @override
  String get syncSpaceRecoveryKeyFormat =>
      'Der Wiederherstellungsschlüssel hat ein falsches Format. Geben Sie den vollständigen Schlüssel ein, der mit OPX1. beginnt.';

  @override
  String get syncSpaceRecoveryKeyInvalid =>
      'Dieser Wiederherstellungsschlüssel ist ungültig. Prüfen Sie, ob Sie den neuesten Schlüssel des Bereichs verwenden.';

  @override
  String get syncSpaceRecoveryWarning =>
      'Bewahren Sie diesen Schlüssel sicher auf. Er kann Zugriff auf Ihren gemeinsamen Bereich gewähren. Wenn alle Geräte und dieser Schlüssel verloren gehen, kann der Bereich nicht wiederhergestellt werden.';

  @override
  String get syncSpaceNoKey =>
      'Dieses Gerät hat keinen gespeicherten Wiederherstellungsschlüssel. Sie können einen Ersatzschlüssel erstellen.';

  @override
  String get syncSpaceCopyKey => 'Schlüssel kopieren';

  @override
  String get syncSpaceSavedKey => 'Ich habe den Schlüssel gespeichert';

  @override
  String get syncSpaceRotateKey => 'Wiederherstellungsschlüssel ersetzen';

  @override
  String get syncSpaceRotateWarning =>
      'Der bisherige Wiederherstellungsschlüssel wird ungültig. Gekoppelte Geräte bleiben verbunden. Speichern Sie den neuen Schlüssel.';

  @override
  String get syncSpaceWaiting =>
      'Bitten Sie einen Administrator, auf einem vorhandenen Gerät „Teilen und Synchronisieren → Gerät hinzufügen“ zu öffnen und diesen Code zu scannen oder einzugeben.';

  @override
  String get syncSpaceExpires =>
      '5 Minuten gültig. Es werden keine Daten freigegeben, bis ein vorhandenes Gerät zustimmt.';

  @override
  String syncSpaceSafetyCode(String code) {
    return 'Sicherheitscode $code';
  }

  @override
  String get syncSpaceKeyWaiting =>
      'Öffnen Sie auf einem Gerät, das bereits Passwörter synchronisiert, „Teilen und Synchronisieren → Geräteverwaltung → Gerät hinzufügen“. Scannen Sie diesen QR-Code und genehmigen Sie die Kopplung.';

  @override
  String get syncSpaceKeyMissing =>
      'Passwörter wurden noch nicht mit diesem Gerät synchronisiert';

  @override
  String get syncSpaceKeyMissingDescription =>
      'Entsperren Sie dieses Gerät mit Ihrem Bereichspasswort.';

  @override
  String get syncSpaceGetKey => 'Von einem anderen Gerät abrufen';

  @override
  String get syncSpaceApprove => 'Gerät hinzufügen';

  @override
  String get syncSpaceVerify =>
      'Prüfen Sie Gerätenamen und Kopplungscode. Mit der Genehmigung erhält dieses Gerät Zugriff auf die gemeinsame Mediathek und die entfernten Mediendienste.';

  @override
  String get syncSpaceReject => 'Ablehnen';

  @override
  String get syncSpaceCode => 'Kopplungscode';

  @override
  String get syncSpaceScan => 'QR-Code des neuen Geräts scannen';

  @override
  String get syncSpaceCameraFallback =>
      'Kamera nicht verfügbar oder Zugriff verweigert. Gehen Sie zurück und geben Sie den Kopplungscode ein.';

  @override
  String get syncSpaceRequestFailed =>
      'Prüfen Sie Ihre Verbindung und den Schlüssel oder Code. Wenn die Kopplung abgelaufen ist oder abgelehnt wurde, fordern Sie einen neuen Code an.';

  @override
  String get syncSpaceRetry => 'Neuen Code anfordern';

  @override
  String get syncSpaceLeave => 'Verbindung zu diesem Bereich trennen';

  @override
  String get syncSpaceLeaveWarning =>
      'Für einen erneuten Beitritt melden Sie sich mit Ihrer verknüpften E-Mail-Adresse an oder verwenden Sie Bereichs-ID und Bereichspasswort. Durch das Trennen enden Synchronisierung und Fernzugriff auf diesem Gerät. Quellen, Wiedergabeverlauf und Einstellungen des Bereichs werden hier entfernt und Ihre früheren lokalen Inhalte wiederhergestellt.';

  @override
  String get syncSpaceLinkAccount => 'E-Mail-Konto verknüpfen';

  @override
  String get syncSpaceAccountLinked => 'E-Mail-Konto verknüpft';

  @override
  String get syncSpaceAccountDescription =>
      'Verknüpfen Sie eine E-Mail-Adresse, um damit auf diesen Bereich zuzugreifen.';

  @override
  String get syncSpaceAccountConflict =>
      'Dieses Konto oder dieser Bereich ist bereits verknüpft. Verwenden Sie den vorhandenen Bereich; Daten aus verschiedenen Bereichen werden nicht automatisch zusammengeführt.';

  @override
  String get remoteSpaceHint =>
      'Ihr Bereich gewährt den Fernzugriff. Verwalten Sie Geräte und Zugriffsrechte in den Bereichseinstellungen.';

  @override
  String get remoteSpaceJoinHint =>
      'Treten Sie in den Einstellungen einem Bereich bei, um automatisch auf dessen entfernte Mediendienste zuzugreifen.';

  @override
  String get userFeedback => 'Feedback';

  @override
  String get userFeedbackPlaceholder =>
      'Was ist passiert? Was haben Sie erwartet? Bitte geben Sie keine Passwörter oder andere sensible Informationen an.';

  @override
  String get userFeedbackName => 'Name (optional)';

  @override
  String get userFeedbackEmail => 'E-Mail (optional)';

  @override
  String get userFeedbackSubmit => 'Feedback senden';

  @override
  String get userFeedbackSuccess => 'Vielen Dank für Ihr Feedback!';

  @override
  String get userFeedbackError =>
      'Das Feedback konnte nicht gesendet werden. Bitte versuchen Sie es erneut.';

  @override
  String get userFeedbackRequired => 'Bitte geben Sie eine Beschreibung ein.';

  @override
  String get userFeedbackRequiredLabel => ' (Erforderlich)';

  @override
  String get userFeedbackUnavailable =>
      'Feedback ist derzeit nicht verfügbar. Bitte versuchen Sie es später noch einmal.';

  @override
  String get userFeedbackMessage => 'Beschreibung';

  @override
  String get updateCheck => 'Nach Updates suchen';

  @override
  String get updateChecking => 'Wird geprüft…';

  @override
  String updateAvailable(String version) {
    return 'Neue Version $version verfügbar';
  }

  @override
  String get updateViewRelease => 'Update ansehen';

  @override
  String get updateLater => 'Später';

  @override
  String get updateIgnore => 'Diese Version ignorieren';

  @override
  String get updateCurrent => 'Sie verwenden die neueste verfügbare Version.';

  @override
  String get updateRequiredTitle => 'Update erforderlich';

  @override
  String get updateRequiredSync =>
      'Aktualisieren Sie OpenPlayX, um die Bereichssynchronisierung fortzusetzen.';

  @override
  String get updateAppleTvInstructions =>
      'Öffnen Sie auf dem Apple TV den App Store, suchen Sie nach OpenPlayX und wählen Sie „Aktualisieren“.';

  @override
  String get updateCheckFailed =>
      'Es konnte nicht nach Updates gesucht werden. Bitte versuchen Sie es erneut.';

  @override
  String get updateOpenFailed =>
      'Die Update-Seite konnte nicht geöffnet werden.';

  @override
  String get connectorBindTitle => 'Connector verknüpfen';

  @override
  String get connectorBindHint =>
      'Erstellen Sie auf der Connector-Seite einen Kopplungscode und scannen Sie ihn hier oder geben Sie ihn ein.';

  @override
  String connectorBindConfirm(String name, String space, String code) {
    return '„$name“ mit diesem Bereich verknüpfen?\n\nBereich: $space\nKopplungscode: $code\n\nGeräte in diesem Bereich können dann auf die von diesem Connector veröffentlichten Mediendienste zugreifen.';
  }

  @override
  String get connectorBindApprove => 'Prüfen und verknüpfen';

  @override
  String get connectorBindScan => 'Connector-QR-Code scannen';

  @override
  String get connectorBindDone =>
      'Verknüpfung genehmigt. Der Connector schließt die Verbindung automatisch ab.';

  @override
  String get connectorBindInvalid =>
      'Geben Sie einen gültigen 10-stelligen Connector-Kopplungscode ein oder scannen Sie den QR-Code des Connectors.';

  @override
  String get connectorBindExpired =>
      'Dieser Kopplungscode ist abgelaufen oder wurde bereits verwendet. Erstellen Sie auf dem Connector einen neuen Code.';

  @override
  String get connectorBindFailed =>
      'Dieser Connector konnte nicht verknüpft werden. Prüfen Sie Ihre Verbindung und stellen Sie sicher, dass dieses Gerät Administrator des Bereichs ist.';

  @override
  String get connectorBindAdminRequired =>
      'Scannen Sie den Connector-Code auf einem Administratorgerät des Bereichs.';

  @override
  String get connectorKeyTitle => 'Passwortsynchronisierung erlauben';

  @override
  String connectorKeyConfirm(String name) {
    return '„$name“ erlauben, Medienpasswörter zu synchronisieren?\n\nDie App verschlüsselt den Bereichsschlüssel nur für diesen Connector. Er teilt damit seine Dienstpasswörter sicher, sodass sich Ihre Geräte anmelden können. Er kann auch andere im Bereich gespeicherte Passwörter entschlüsseln.';
  }

  @override
  String get connectorKeyApprove => 'Autorisieren';

  @override
  String get connectorKeyNeedsScan =>
      'Scannen Sie den QR-Code auf dem Connector oder fügen Sie den dort kopierten Kopplungslink ein. Der 10-stellige Kopplungscode allein kann den Verschlüsselungsschlüssel nicht übertragen.';

  @override
  String get connectorKeyMissing =>
      'Entsperren Sie den Bereich auf diesem Gerät und versuchen Sie es dann erneut.';

  @override
  String get syncCurrentAccountRole => 'Aktuelle Kontorolle';

  @override
  String get syncDeviceRoleAdmin => 'Administrator';

  @override
  String get syncDeviceRoleMember => 'Familienmitglied';

  @override
  String get syncDeviceRoleUnknown =>
      'Nicht bestätigt – zum Prüfen synchronisieren';

  @override
  String get syncDeviceRolesHint =>
      'Ein Bereich kann mehrere Administratorgeräte haben. Administratoren genehmigen Geräte und Connector-Verknüpfungen; Mitglieder können synchronisieren und gemeinsame Medien abspielen.';

  @override
  String get syncSpaceOverview => 'Bereichsdetails';

  @override
  String get syncSpaceOverviewHint =>
      'Alles, was zu diesem Bereich gehört: Konto, Geräte, Connectors, Dienste und gemeinsame Ressourcen.';

  @override
  String get syncSpaceId => 'Bereichs-ID';

  @override
  String get syncSpaceLinkedEmail => 'Verknüpfte E-Mail-Adresse';

  @override
  String get syncSpaceNoEmail => 'Nicht verknüpft';

  @override
  String get syncSpaceE2eeKey => 'Schlüssel für Ende-zu-Ende-Verschlüsselung';

  @override
  String get syncSpaceKeyReady => 'Eingerichtet';

  @override
  String get syncSpaceKeyBackedUp =>
      'Eingerichtet · Mit dem Wiederherstellungsschlüssel wiederherstellbar';

  @override
  String get syncSpaceKeyNone => 'Nicht eingerichtet';

  @override
  String get syncSpaceRecoveryVersion =>
      'Version des Wiederherstellungsschlüssels';

  @override
  String get syncSpaceRoles => 'Rollen';

  @override
  String syncSpaceRoleCounts(int admins, int members) {
    return 'Administratoren $admins · Mitglieder $members';
  }

  @override
  String get syncSpaceResourceSummary => 'Ressourcen';

  @override
  String syncSpaceResourceCounts(int sources, int resources) {
    return 'Gemeinsame Quellen $sources · Ressourcen $resources';
  }

  @override
  String get syncSpaceConnectors => 'Verknüpfte Connectors';

  @override
  String get syncSpaceNoConnectors =>
      'Mit diesem Bereich ist kein Connector verknüpft.';

  @override
  String get syncSpaceServices => 'Mediendienste';

  @override
  String get syncSpaceNoServices => 'Noch keine Mediendienste.';

  @override
  String get syncSpaceStatusEnabled => 'Aktiviert';

  @override
  String get syncSpaceStatusDisabled => 'Deaktiviert';

  @override
  String get syncSpaceDeviceRevoked => 'Zugriff widerrufen';

  @override
  String syncSpaceServiceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dienste',
      one: '1 Dienst',
    );
    return '$_temp0';
  }

  @override
  String get syncProgressUploads => 'Upload des Wiedergabefortschritts';

  @override
  String get syncProgressQueued => 'Warten auf Upload';

  @override
  String get syncProgressQueuedHint =>
      'Wird automatisch hochgeladen, sobald eine Verbindung besteht.';

  @override
  String get syncProgressUnmapped => 'Warten auf Medienregistrierung';

  @override
  String get syncProgressUnmappedHint =>
      'Wird automatisch eingereiht, sobald die Ressource registriert ist.';

  @override
  String get syncProgressUploadsFooter =>
      'Hier wird nur der Wiedergabefortschritt angezeigt. Der Uploadfortschritt des Katalogs steht oben.';

  @override
  String get serverEnvironment => 'Serverumgebung';

  @override
  String get serverProduction => 'Produktionsserver';

  @override
  String get serverTest => 'Testserver (api-local)';

  @override
  String get serverEnvironmentDescription =>
      'Starten Sie die App nach dem Serverwechsel neu.';

  @override
  String get serverSwitchTitle => 'Server beim nächsten Start wechseln?';

  @override
  String get serverSwitchDescription =>
      'Jeder Server hat eigene lokale Daten und Zugangsdaten. Beim ersten Besuch ist der Testserver leer. Beim Zurückwechseln sind Ihre Produktionsdaten wieder da. Mediendateien werden nicht gelöscht. Beenden Sie alle App-Fenster vollständig und öffnen Sie die App erneut, um die Änderung anzuwenden.';

  @override
  String get serverRestartRequired => 'Neustart erforderlich';

  @override
  String get serverRestartDescription =>
      'Die Auswahl ist gespeichert. Beenden Sie alle App-Fenster vollständig und öffnen Sie die App erneut. Bis dahin verwendet die App weiterhin den aktuellen Server und dessen Daten.';

  @override
  String get syncWatchGroup => 'Wiedergabegruppe';

  @override
  String get syncWatchGroupDefault => 'Standard-Wiedergabegruppe';

  @override
  String get syncWatchGroupIndependent => 'Unabhängig ansehen (neue Gruppe)';

  @override
  String get syncWatchGroupName => 'Gruppenname';

  @override
  String get syncWatchGroupHint =>
      'Geräte in einer Gruppe teilen den Wiedergabefortschritt. Alle Gruppen können gemeinsame Medien ansehen.';

  @override
  String get syncWatchGroupChangeHint =>
      'Dieses Gerät verwendet künftig den Wiedergabefortschritt der neuen Gruppe. Bisheriger Fortschritt und die laufende Wiedergabe bleiben bei der alten Gruppe.';

  @override
  String get syncScanImage => 'QR-Code aus Fotos scannen';

  @override
  String get syncScanImageFailed =>
      'Kein gültiger QR-Code gefunden. Wählen Sie einen aktuellen Screenshot der Kopplung.';

  @override
  String get spaceManagementTitle => 'Teilen und Synchronisieren';

  @override
  String get spaceHomeHint =>
      'Gemeinsame Medien, Wiedergabegruppen und verbundene Geräte verwalten.';

  @override
  String get spaceFamilyWatching => 'Gemeinsam in der Familie ansehen';

  @override
  String get spaceViewingGroups => 'Wiedergabegruppen';

  @override
  String get spaceDevicesTitle => 'Geräteverwaltung';

  @override
  String get spaceMediaConnections => 'Medien und Verbindungen';

  @override
  String get spaceSharedMedia => 'Gemeinsame Inhalte';

  @override
  String get spaceConnections => 'Fernzugriff';

  @override
  String get spaceConnectionDetails => 'Relay-Verbindung & Diagnose';

  @override
  String get spaceSettingsTitle => 'Bereichseinstellungen';

  @override
  String get spaceSyncPreferences => 'Synchronisierungsdetails';

  @override
  String get spaceAccountRecovery => 'Kontoverwaltung';

  @override
  String get spaceThisViewingGroup => 'Gruppe dieses Geräts';

  @override
  String get spaceSearchResources => 'Ressourcen nach Namen suchen';

  @override
  String get spaceShowMore => 'Mehr anzeigen';

  @override
  String get subtitleSize => 'Untertitelgröße';

  @override
  String get subtitleDefaultLanguage => 'Standardsprache für Untertitel';

  @override
  String get asrOpenAiCompatible => 'OpenAI-kompatibel';

  @override
  String get errSelectSmbShare => 'Wählen Sie zuerst eine SMB-Freigabe aus.';

  @override
  String get errConfigureSmbShare => 'Konfigurieren Sie eine SMB-Zielfreigabe.';

  @override
  String get errTargetFolderIsFile =>
      'Am Speicherort des Zielordners gibt es bereits eine Datei mit demselben Namen.';

  @override
  String get errPartialDestinationChanged =>
      'Die teilweise übertragene Zieldatei wurde geändert. Übertragen Sie sie erneut.';

  @override
  String get errInvalidDestinationName => 'Ungültiger Zieldateiname.';

  @override
  String get errWriteFolderRelative =>
      'Der Ordner muss relativ zum Stammverzeichnis der Quelle angegeben werden.';

  @override
  String get errTransferTooLarge => 'Die Datei ist größer als erwartet.';

  @override
  String get errTransferIncomplete => 'Die Dateiübertragung war unvollständig.';

  @override
  String get errDestinationNotDirectory => 'Das Ziel ist kein Verzeichnis.';

  @override
  String get errSourceNotWritable =>
      'In die Zielquelle kann nicht geschrieben werden.';

  @override
  String get errTransferCancelled => 'Übertragung abgebrochen.';

  @override
  String get errTransferSameNameLimit =>
      'Zu viele Dateien mit demselben Namen.';

  @override
  String get syncEventPause => 'Pausiert';

  @override
  String get syncEventComplete => 'Zu Ende gesehen';

  @override
  String get syncEventExit => 'Player geschlossen';

  @override
  String get syncEventSeekBefore => 'Vor dem Springen';

  @override
  String get syncEventProgress => 'Fortschritt gespeichert';

  @override
  String get syncEventStart => 'Wiedergabe gestartet';

  @override
  String get syncEventBackground => 'App im Hintergrund';

  @override
  String get syncEventMarkWatched => 'Als gesehen markiert';

  @override
  String get syncEventMarkUnwatched => 'Als nicht gesehen markiert';

  @override
  String get syncEventClear => 'Fortschritt gelöscht';

  @override
  String get syncEventRestoreBefore =>
      'Vor der Wiederherstellung des Fortschritts';

  @override
  String get syncEventRestore => 'Fortschritt wiederhergestellt';

  @override
  String get billingPaymentIssue =>
      'Bei der Zahlung für Ihre Verlängerung ist ein Problem aufgetreten. Aktualisieren Sie Ihre Zahlungsmethode dort, wo Sie das Abonnement abgeschlossen haben.';

  @override
  String get billingConfirmed => 'Ihr Abonnement wurde aktualisiert.';

  @override
  String get billingMemberCount => 'Mitglieder des Bereichs';

  @override
  String get billingRelayTraffic => 'Relay-Datenverkehr';

  @override
  String billingRelayUsage(String used, String total) {
    return '$used / $total GB';
  }

  @override
  String billingRenewsOn(String date) {
    return 'Verlängert sich am $date';
  }

  @override
  String billingAccessEnds(String date) {
    return 'Die automatische Verlängerung ist deaktiviert. Der Zugriff endet am $date.';
  }

  @override
  String get billingContactAdmin =>
      'Wenden Sie sich an den Administrator des Bereichs, um den Tarif zu ändern.';

  @override
  String get billingRelayContactAdmin =>
      'Das Relay-Datenvolumen dieses Bereichs ist aufgebraucht. Wenden Sie sich an einen Administrator des Bereichs oder warten Sie auf den nächsten Abrechnungszeitraum.';

  @override
  String get billingMemberLimit =>
      'Dieser Bereich hat sein Mitgliederlimit erreicht. Wählen Sie für dieses Gerät ein vorhandenes Mitglied aus oder sehen Sie sich die Tarife an.';

  @override
  String get billingLocalPlayback =>
      'Alle Mitglieder teilen sich diesen Tarif. Lokale Wiedergabe ist immer verfügbar.';

  @override
  String get billingFamilyPlans => 'Familie';

  @override
  String get billingContinue => 'Weiter';

  @override
  String get billingConfirmPlan => 'Tarif bestätigen';

  @override
  String billingChannel(String channel) {
    return 'Zahlungsweg: $channel';
  }

  @override
  String get billingRenewalTerms =>
      'Monatliche Abrechnung mit automatischer Verlängerung. Prüfen Sie Gesamtbetrag und Verlängerungsdatum auf der Zahlungsseite.';

  @override
  String get billingChangeTerms =>
      'Prüfen Sie vor dem Bezahlen den endgültigen Betrag, eine mögliche anteilige Verrechnung und den Zeitpunkt, ab dem die Änderung gilt.';

  @override
  String get billingCancelTerms =>
      'Deaktivieren Sie die automatische Verlängerung dort, wo Sie das Abonnement abgeschlossen haben. Ihr bezahlter Tarif gilt bis zum Ende dieses Abrechnungszeitraums, danach gelten die Limits des kostenlosen Tarifs.';

  @override
  String get billingManageTerms =>
      'Verlängerung verwalten, Zahlungsmethode aktualisieren oder Rechnungen ansehen können Sie dort, wo Sie das Abonnement abgeschlossen haben.';

  @override
  String get billingManageOnOtherDevice =>
      'Verwalten Sie Ihren Tarif in OpenPlayX auf dem Smartphone oder Computer.';

  @override
  String get billingManageAppleTv =>
      'Öffnen Sie auf dem Apple TV die Einstellungen, gehen Sie zu Ihrem Account und wählen Sie „Abonnements“.';

  @override
  String get billingTitle => 'Abonnement';

  @override
  String get billingLoginRequired =>
      'Melden Sie sich vor dem Kauf an und verknüpfen Sie Ihr Konto in den Bereichseinstellungen.';

  @override
  String get billingUnavailable =>
      'Abonnementdaten sind nicht verfügbar. Bitte versuchen Sie es später erneut.';

  @override
  String get billingNotConfigured => 'Abonnements sind noch nicht verfügbar.';

  @override
  String get billingRefresh => 'Verbrauch aktualisieren';

  @override
  String get billingRestore => 'Käufe wiederherstellen';

  @override
  String get billingRestoreDone => 'Abonnement wiederhergestellt.';

  @override
  String get billingRestoreNothing =>
      'Keine Käufe zum Wiederherstellen gefunden.';

  @override
  String get billingManage => 'Abonnement verwalten';

  @override
  String get billingBuy => 'Abonnieren';

  @override
  String get billingUsed => 'Verbraucht';

  @override
  String get billingAvailable => 'Verfügbar';

  @override
  String get billingReserved => 'Reserviert für aktive Sitzungen';

  @override
  String get billingHeld => 'Verbrauch wird abgeglichen';

  @override
  String get billingExpiry => 'Aktueller Zeitraum endet';

  @override
  String billingNextPlan(String plan, String date) {
    return 'Wechsel zu $plan am $date';
  }

  @override
  String get billingScheduledPlan => 'Wechsel geplant';

  @override
  String get billingMonthly => 'pro Monat';

  @override
  String get billingProcessing => 'Kaufbestätigung ausstehend…';

  @override
  String get billingOriginalChannel =>
      'Verwalten Sie dieses Abonnement dort, wo Sie es gekauft haben.';

  @override
  String get billingStoreUnavailable =>
      'Der Store oder die Abonnementprodukte sind auf diesem Gerät derzeit nicht verfügbar. Versuchen Sie es später erneut.';

  @override
  String get billingPurchaseFailed =>
      'Der Kauf konnte nicht bestätigt werden. Aktualisieren Sie die Ansicht oder stellen Sie Käufe wieder her und versuchen Sie es erneut.';

  @override
  String get billingPlanFree => 'Kostenlos';

  @override
  String get billingPlanFamily6 => 'Familie Basis';

  @override
  String get billingPlanFamily12 => 'Familie Plus';

  @override
  String get billingPlanRelay30 => 'Relay Light';

  @override
  String get billingPlanRelay100 => 'Relay Standard';

  @override
  String get billingPlanRelay500 => 'Relay Large';

  @override
  String get billingRestoreBeforeChange =>
      'Stellen Sie Ihre Käufe wieder her, bevor Sie dieses Abonnement ändern.';

  @override
  String get billingPurchaseInProgress =>
      'Es läuft bereits ein Kauf. Schließen Sie ihn ab oder versuchen Sie es später erneut.';

  @override
  String get billingQuotaExhausted =>
      'Das Relay-Datenvolumen dieses Bereichs ist aufgebraucht. Führen Sie ein Upgrade durch oder warten Sie auf den nächsten Abrechnungszeitraum.';

  @override
  String get billingIntro =>
      'Wählen Sie einen Tarif zum Teilen in der Familie und für die Fernwiedergabe.';

  @override
  String get billingCurrentPlan => 'Aktueller Tarif';

  @override
  String get billingNoSubscription => 'Kein Abonnement erforderlich';

  @override
  String get billingFreeDescription => 'Auch ohne Abonnement für Sie nutzbar.';

  @override
  String get billingChoosePlan => 'Tarif auswählen';

  @override
  String get billingPricePending => 'Preis nicht verfügbar';

  @override
  String billingMonthlyTraffic(String amount) {
    return '$amount GB / Monat';
  }

  @override
  String billingMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Familienmitglieder',
      one: '1 Familienmitglied',
    );
    return '$_temp0';
  }

  @override
  String billingSpeed(String amount) {
    return 'Bis zu $amount MB/s';
  }

  @override
  String get usageTitle => 'Verbrauch';

  @override
  String usageAmount(String amount) {
    return '$amount GB';
  }

  @override
  String usageTotal(String amount) {
    return 'von $amount GB in diesem Zeitraum';
  }

  @override
  String usageUsed(String amount) {
    return '$amount GB verbraucht';
  }

  @override
  String get usageExhausted => 'Aufgebraucht';

  @override
  String usageProgress(String used, String total) {
    return '$used GB von $total GB verbraucht.';
  }

  @override
  String usageRenews(String date) {
    return 'Kontingent wird am $date erneuert';
  }

  @override
  String usageEnds(String date) {
    return 'Der aktuelle Zeitraum endet am $date';
  }

  @override
  String get usageViewPlans => 'Tarife';

  @override
  String get usageScope =>
      'Nur Übertragungen über das offizielle Relay verbrauchen dieses Kontingent. Lokale Verbindungen und Ihr eigenes Relay zählen nicht dazu.';

  @override
  String get usageNotEnabled =>
      'Die Verbrauchsmessung ist noch nicht verfügbar. Ihr verbleibendes Kontingent wird hier angezeigt, sobald sie aktiviert ist.';

  @override
  String get plAudioCdRequired =>
      'CDA-Dateien verweisen auf eine Audio-CD. Öffnen Sie den Titel über ein optisches Laufwerk unter Windows, in das die Original-CD eingelegt ist.';

  @override
  String get plProtectedAudioUnsupported =>
      'Diese Audiodatei ist verschlüsselt. Geschützte Audible-/AAX-Wiedergabe wird nicht unterstützt; wählen Sie eine unverschlüsselte Audiodatei, die Sie nutzen dürfen.';

  @override
  String get tvSettingsDescription =>
      'Wiedergabe, Untertitel, Darstellung und Freigabe anpassen.\nÖffnen Sie eine Einstellung für weitere Optionen.';

  @override
  String get videoCacheTitle => 'Video-Cache';

  @override
  String get videoCacheDescription =>
      'Speichert Videoindizes, zuletzt angesehene Videos und vorgeladene Abschnitte auf diesem Gerät. Bleibt beim Beenden oder Neustart der App erhalten.';

  @override
  String get videoCacheSize => 'Cache-Limit';

  @override
  String get videoCacheLimitDescription =>
      'Ist der Cache voll, werden die am längsten ungenutzten Videodaten automatisch entfernt.';

  @override
  String get videoCacheUsed => 'Daten im Cache';

  @override
  String get videoCacheClear => 'Video-Cache leeren';

  @override
  String get videoCacheClearTitle => 'Video-Cache leeren?';

  @override
  String get videoCacheClearDescription =>
      'Entfernt zwischengespeicherte Indizes und Videoabschnitte. Originalvideos und Wiedergabeverlauf bleiben erhalten. Laufende Videos können kurz nachladen.';

  @override
  String get videoCacheCleared => 'Video-Cache geleert.';

  @override
  String get videoCacheClearFailed =>
      'Der Video-Cache konnte nicht geleert werden. Versuchen Sie es erneut.';

  @override
  String get videoCacheDisabled => 'Aus';

  @override
  String get videoCacheUnavailable => 'Nicht verfügbar';

  @override
  String get videoCacheAuto => 'Automatisch (empfohlen)';

  @override
  String get videoCacheAutoDescription =>
      'Passt sich dem freien Speicherplatz des Geräts an. Ist der Cache voll, werden die am längsten ungenutzten Videodaten automatisch entfernt.';

  @override
  String get videoCacheFree => 'Freier Speicherplatz auf dem Gerät';

  @override
  String get videoCacheActiveLimit => 'Aktuell geltendes Limit';

  @override
  String get videoCacheLowSpace =>
      'Der Speicherplatz auf dem Gerät ist knapp, daher wurde der Cache automatisch verkleinert.';

  @override
  String get videoCachePaused =>
      'Der Speicherplatz auf dem Gerät ist knapp, daher pausiert der Cache. Die Wiedergabe ist nicht betroffen.';

  @override
  String get plInfoDynamicRange => 'Dynamikumfang der Quelle';

  @override
  String get plInfoVideoOutput => 'Bildschirmausgabe';

  @override
  String get plInfoRenderer => 'Video-Renderer';

  @override
  String aiViewOn(String platform) {
    return 'Auf $platform ansehen';
  }

  @override
  String aiViewOnPhone(String platform) {
    return 'Mit dem Smartphone auf $platform ansehen';
  }

  @override
  String aiViews(String count) {
    return '$count Aufrufe';
  }

  @override
  String get aiInLibrary => 'In deiner Mediathek';

  @override
  String get aiJustOpened => 'Gerade geöffnet';

  @override
  String get aiDownload => 'Herunterladen';

  @override
  String aiDownloadFrom(String platform) {
    return 'Von $platform';
  }

  @override
  String get aiDownloadQuality => 'Qualität';

  @override
  String get aiDownloadRecommended =>
      'Empfohlen, passt für die meisten Bildschirme';

  @override
  String get aiDownloadSharper => 'Schärferes Bild, größere Datei';

  @override
  String get aiDownloadSmall => 'Kleine Datei';

  @override
  String get aiDownloadSmallest => 'Kleinste Datei';

  @override
  String get aiDownloadNoRoom => 'Zu groß für den Download-Dienst';

  @override
  String get aiDownloadSubtitles => 'Untertitel';

  @override
  String get aiDownloadNoSubtitles => 'Keine';

  @override
  String get aiDownloadSaveTo => 'Speicherort';

  @override
  String aiDownloadInSource(String source) {
    return 'Quelle „$source“';
  }

  @override
  String get aiDownloadServiceDecides => 'Bestimmt der Download-Dienst';

  @override
  String get aiDownloadAfterwards => 'Danach';

  @override
  String get aiDownloadPlaysAfterwards => 'Direkt hier abspielbar';

  @override
  String get aiDownloadPlaysIfReachable =>
      'Abspielbar, sobald die App die Datei erreicht';

  @override
  String get aiDownloadNote =>
      'Der Download-Dienst lädt und speichert die Datei bei sich. Auf diesem Gerät wird kein Speicher belegt.';

  @override
  String get aiDownloadStart => 'Vom Dienst laden lassen';

  @override
  String aiDownloadStartSize(String size) {
    return 'Vom Dienst laden lassen · etwa $size';
  }

  @override
  String get aiDownloadTv => 'Vom Dienst laden lassen und am Fernseher ansehen';

  @override
  String aiDownloadRequest(String title) {
    return '„$title“ herunterladen';
  }

  @override
  String aiDownloadRequestQuality(String title, String quality) {
    return '„$title“ in $quality herunterladen';
  }

  @override
  String get aiDownloadHandedOver => 'Der Download-Dienst übernimmt das jetzt.';

  @override
  String get aiDownloadQueued => 'Wartet beim Download-Dienst';

  @override
  String get aiDownloadRunning => 'Der Dienst lädt herunter';

  @override
  String aiDownloadRunningPercent(String percent) {
    return 'Der Dienst lädt herunter: $percent';
  }

  @override
  String get aiDownloadFinishing =>
      'Fast fertig, die Datei wird zusammengesetzt';

  @override
  String aiDownloadSince(String time) {
    return 'Gestartet: $time';
  }

  @override
  String get aiDownloadKeepsGoing =>
      'Der Download läuft beim Dienst weiter, auch wenn du die App schließt.';

  @override
  String get aiDownloadCancel => 'Download abbrechen';

  @override
  String get aiDownloadCannotCancel =>
      'Anhalten kannst du ihn direkt beim Download-Dienst.';

  @override
  String get aiDownloadUnreachable =>
      'Der Download-Dienst antwortet gerade nicht. Die App versucht es gleich erneut.';

  @override
  String get aiDownloadSearching => 'Heruntergeladen, die Datei wird gesucht';

  @override
  String get aiDownloadReady => 'Bereit zum Abspielen';

  @override
  String get aiDownloadMissing =>
      'Heruntergeladen, hier aber noch nicht abspielbar';

  @override
  String get aiDownloadMissingHelp =>
      'Die Datei liegt beim Download-Dienst und in keiner deiner Quellen. Füge ihren Ordner als Quelle hinzu, um sie hier abzuspielen.';

  @override
  String get aiDownloadMissingTvHelp =>
      'Die Datei liegt beim Download-Dienst und in keiner deiner Quellen. Füge ihren Ordner in OpenPlayX auf einem Smartphone oder Computer als Quelle hinzu.';

  @override
  String get aiDownloadAddSource => 'Quelle hinzufügen';

  @override
  String get aiDownloadSearchAgain => 'Erneut suchen';

  @override
  String get aiDownloadFailed => 'Download fehlgeschlagen';

  @override
  String aiDownloadFailedHelp(String platform) {
    return 'Der Download-Dienst konnte das Video nicht von $platform laden. Versuche es später noch einmal.';
  }

  @override
  String get aiDownloadNoSpace =>
      'Der Download-Dienst hat zu wenig Speicherplatz';

  @override
  String get aiDownloadNoSpaceHelp =>
      'Wähle eine kleinere Qualität oder gib dort Speicherplatz frei.';

  @override
  String aiDownloadUseQuality(String quality, String size) {
    return '$quality nehmen · etwa $size';
  }

  @override
  String get aiDownloadOtherQuality => 'Andere Qualität';

  @override
  String get aiDownloadCancelled => 'Abgebrochen';

  @override
  String get aiDownloadCancelledHelp =>
      'Der Download-Dienst hat den Vorgang angehalten.';

  @override
  String get aiDownloadInterrupted => 'Unterbrochen';

  @override
  String get aiDownloadInterruptedHelp =>
      'Der Download-Dienst wurde neu gestartet oder hat den Vorgang entfernt. Starte den Download erneut.';

  @override
  String get aiDownloadAgain => 'Erneut herunterladen';

  @override
  String get aiDownloadLive =>
      'Der Download-Dienst kann keine Livestreams laden.';

  @override
  String get aiDownloadPlaylist =>
      'Das ist eine Playlist. Wähle eines ihrer Videos.';

  @override
  String get aiDownloadTooLong =>
      'Das Video ist länger, als der Download-Dienst erlaubt.';

  @override
  String get aiDownloadTooLarge =>
      'Die Datei ist größer, als der Download-Dienst erlaubt.';

  @override
  String get aiDownloadUnsupported =>
      'Der Download-Dienst unterstützt dieses Video nicht.';

  @override
  String get aiDownloadBusy =>
      'Der Download-Dienst ist ausgelastet. Versuche es erneut, wenn ein Download fertig ist.';

  @override
  String get aiDownloadServiceGone =>
      'Dieser Download-Dienst ist nicht mehr verbunden.';

  @override
  String get aiDownloadNoService => 'Kein Download-Dienst verfügbar';

  @override
  String get aiDownloadNoServiceHelp =>
      'Verbinde einen, um Videos aus der Ferne laden zu lassen.';

  @override
  String get aiDownloadNoServiceTvHelp =>
      'Verbinde einen in OpenPlayX auf einem Smartphone oder Computer, um Videos laden zu lassen und am Fernseher anzusehen.';

  @override
  String get aiDownloadConnect => 'Verbinden';

  @override
  String get aiDownloadNeedsAuth =>
      'Der Download-Dienst braucht eine Autorisierung';

  @override
  String get aiDownloadNeedsAuthHelp =>
      'Autorisiere ihn und starte den Download dann erneut.';

  @override
  String get aiDownloadAuthorize => 'Autorisieren';

  @override
  String get aiDownloadServiceOffline => 'Download-Dienst nicht erreichbar';

  @override
  String get aiDownloadServiceOfflineHelp =>
      'Vielleicht ist er ausgeschaltet oder dieses Gerät ist nicht in seinem Netzwerk.';

  @override
  String get aiDownloadTasks => 'Downloads auf dem Dienst';

  @override
  String get aiDownloadTasksEmpty => 'Noch keine Downloads auf dem Dienst';

  @override
  String get aiDownloadTasksActive => 'Laufend';

  @override
  String get aiDownloadTasksEnded => 'Beendet';

  @override
  String get aiResultPages => 'Quellen';

  @override
  String get aiResultFiles => 'Dateien in deinen Quellen';

  @override
  String get aiResultVideos => 'Videos im Internet';

  @override
  String aiSourceNoAnswer(String source) {
    return '„$source“ hat nicht geantwortet. Einige Ergebnisse fehlen möglicherweise.';
  }

  @override
  String get aiRetrySource => 'Diese Quelle erneut versuchen';

  @override
  String get aiWebQuotaReached =>
      'Die Websuchen für heute sind aufgebraucht. Morgen kannst du wieder suchen.';

  @override
  String get aiTryAnother => 'Versuche es anders:';

  @override
  String get aiSuggestWeb => 'Finde ein paar freie Kurzfilme im Internet';

  @override
  String aiVersionProgress(int position, int duration) {
    return '$position von $duration Min. gesehen';
  }

  @override
  String aiToolCallsSummary(int count) {
    return 'Werkzeugaufrufe · $count';
  }

  @override
  String get aiReasoningDetails => 'Gedankengang';

  @override
  String get deviceEnrollmentTitle => 'Dieses Gerät einrichten';

  @override
  String deviceEnrollmentCount(int used, int limit) {
    return 'Geräte: $used/$limit';
  }

  @override
  String get deviceEnrollmentFull =>
      'Ihr Gerätelimit ist erreicht. Wählen Sie ein Gerät aus, das abgemeldet und durch dieses ersetzt werden soll.';

  @override
  String get deviceEnrollmentAvailable =>
      'Sie können auf diesem Gerät fortfahren oder ein altes Gerät auswählen, das ersetzt werden soll.';

  @override
  String get deviceEnrollmentReplace =>
      'Ausgewähltes Gerät ersetzen und fortfahren';

  @override
  String get deviceEnrollmentContinue => 'Auf diesem Gerät fortfahren';

  @override
  String get deviceEnrollmentConfirm =>
      'Das ausgewählte Gerät wird abgemeldet und verliert den Zugriff. Sein Wiedergabeverlauf bleibt erhalten und dieses Gerät übernimmt seine Wiedergabegruppe.';

  @override
  String get deviceEnrollmentAuthRequired =>
      'Melden Sie sich erneut mit einem Administratorkonto des Bereichs an, um Geräte zu verwalten.';

  @override
  String get deviceEnrollmentRefresh => 'Geräte aktualisieren';

  @override
  String get spaceAutomaticSync =>
      'Automatische Synchronisierung ist aktiviert';

  @override
  String get spaceAutomaticSyncHint =>
      'Änderungen werden automatisch im Hintergrund synchronisiert.';

  @override
  String get spaceSyncWaiting => 'Warten auf Synchronisierung';

  @override
  String get spaceSyncWorking => 'Wird synchronisiert';

  @override
  String get pairingDeviceHeading => 'Wiedergabegerät hinzufügen';

  @override
  String get pairingDevicePrepare =>
      'Wählen Sie auf dem neuen Gerät „Bestehendem Bereich beitreten“ und lassen Sie den QR-Code auf dem Bildschirm geöffnet.';

  @override
  String get pairingDeviceReview =>
      'Prüfen Sie den Gerätenamen und wählen Sie die Wiedergabegruppe aus. Das Gerät tritt erst nach Ihrer Bestätigung bei.';

  @override
  String get pairingConnectorHeading => 'Mediendienste verbinden';

  @override
  String get pairingConnectorPrepare =>
      'Öffnen Sie im Connector-Manager „Einstellungen → Bereich verknüpfen → Kopplungscode erstellen“. Lassen Sie den Code auf dem Bildschirm sichtbar.';

  @override
  String get pairingConnectorReview =>
      'Prüfen Sie vor dem Bestätigen den Namen des Connectors. Die von ihm veröffentlichten Mediendienste sind danach in diesem Bereich verfügbar.';

  @override
  String get pairingPrepare => 'Auf dem anderen Gerät vorbereiten';

  @override
  String get pairingConfirm => 'Vor dem Bestätigen prüfen';

  @override
  String get pairingManual => 'Stattdessen Kopplungscode eingeben';

  @override
  String get pairingCodeHint =>
      'Geben Sie den 10-stelligen Code ein, der auf dem anderen Gerät angezeigt wird, oder fügen Sie dessen Kopplungslink ein. Wie lange der Code gültig ist, zeigt das andere Gerät an; erstellen Sie dort nach Ablauf einen neuen Code.';

  @override
  String get pairingReview => 'Weiter: Angaben prüfen';

  @override
  String get pairingScanHint =>
      'Scannen Sie den QR-Code auf dem anderen Gerät. Prüfen Sie anschließend die Angaben, bevor etwas hinzugefügt wird.';

  @override
  String get billingPrivacyPolicy => 'Datenschutzerklärung';

  @override
  String get billingTermsOfUse => 'Nutzungsbedingungen';

  @override
  String get accountDeleteTitle => 'Konto löschen';

  @override
  String get accountDeleteDescription =>
      'Konto dauerhaft löschen und auf allen Geräten abmelden.';

  @override
  String get accountDeleteConfirmBody =>
      'Ihr OpenPlayX-Konto wird dauerhaft gelöscht und auf allen Geräten abgemeldet. Kündigen Sie ein aktives Abonnement separat im App Store, bei Google Play oder auf der Website, auf der Sie es abgeschlossen haben.';

  @override
  String get accountDeleteConfirmAction => 'Dauerhaft löschen';

  @override
  String get accountDeleteSignInAgain =>
      'Melden Sie sich zum Schutz Ihres Kontos erneut bei diesem Konto an. Es wird direkt nach der Anmeldung gelöscht.';

  @override
  String get spacePasswordTitle => 'Bereichspasswort';

  @override
  String get spacePasswordSetup => 'Bereichspasswort festlegen';

  @override
  String get spacePasswordUnlock => 'Bereich entsperren';

  @override
  String get spacePasswordChange => 'Bereichspasswort ändern';

  @override
  String get spacePasswordHint =>
      'Optional. Verwenden Sie mindestens 12 Zeichen, um unterstützte gespeicherte Dienstzugangsdaten auf neuen Geräten zu entsperren. Ihr Bereichspasswort wird nicht an den Server gesendet.';

  @override
  String get spacePasswordUnlockHint =>
      'Geben Sie Ihr Bereichspasswort einmal ein, um gespeicherte Dienstpasswörter auf diesem Gerät zu entsperren.';

  @override
  String get spacePasswordConfirm => 'Bereichspasswort bestätigen';

  @override
  String get spacePasswordPrevious => 'Aktuelles Bereichspasswort';

  @override
  String get spacePasswordInvalid =>
      'Das Passwort ist falsch oder das verschlüsselte Backup wurde geändert. Bitte versuchen Sie es erneut.';

  @override
  String get spacePasswordLength =>
      'Verwenden Sie mindestens 12 Zeichen und höchstens 1.024 Bytes (UTF-8).';

  @override
  String get spacePasswordMismatch => 'Die Passwörter stimmen nicht überein.';

  @override
  String get spacePasswordForgot => 'Bereichspasswort vergessen';

  @override
  String get spacePasswordReset => 'Bereichspasswort zurücksetzen';

  @override
  String get spacePasswordResetWarning =>
      'Beim Zurücksetzen wird der Verschlüsselungsschlüssel ersetzt. Gespeicherte verschlüsselte Dienstzugangsdaten müssen erneut eingegeben werden; Mediathek und Wiedergabeverlauf bleiben erhalten. Sie müssen sich erneut beim verknüpften E-Mail-Konto anmelden.';

  @override
  String get spacePasswordLegacyMissing =>
      'Auf diesem Gerät ist der vorhandene Verschlüsselungsschlüssel nicht gespeichert. Fordern Sie den Zugriff von einem vorhandenen Gerät an oder setzen Sie das Passwort mit Ihrem verknüpften E-Mail-Konto zurück und geben Sie die Dienstzugangsdaten erneut ein.';

  @override
  String get spacePasswordFailed =>
      'Überprüfen Sie Ihre Verbindung und versuchen Sie es erneut. Wenn ein anderes Gerät das Passwort geändert hat, öffnen Sie diese Seite erneut.';

  @override
  String get spacePasswordRemember =>
      'Merken Sie sich dieses Passwort. Es gibt keinen separaten Wiederherstellungsschlüssel. Wenn kein Gerät den Bereich entsperren kann, lässt es sich über ein verknüpftes E-Mail-Konto zurücksetzen; gespeicherte Dienstzugangsdaten müssen dann aber erneut eingegeben werden.';

  @override
  String get spacePasswordSpaceId => 'Bereichs-ID';

  @override
  String get spacePasswordRecoverHint =>
      'Wenn Sie eine E-Mail-Adresse verknüpft haben, melden Sie sich damit an. Geben Sie andernfalls die Bereichs-ID und das Bereichspasswort ein. Die ID finden Sie in den Bereichseinstellungen.';

  @override
  String get spacePasswordLegacyRecovery =>
      'Älterer Wiederherstellungsschlüssel';

  @override
  String get spacePasswordSkip => 'Nicht jetzt';

  @override
  String get spacePasswordSkipHint =>
      'Neue Geräte benötigen für jeden Dienst ein Passwort oder Token. Dieses Gerät kann sie speichern.';

  @override
  String get extLocalToken => 'Token auf diesem Gerät';

  @override
  String get extLocalTokenHint =>
      'Dieses Token bleibt auf diesem Gerät. Sie können den Dienst ohne Ihr Bereichspasswort nutzen.';

  @override
  String get spacePasswordAnonymousSkipHint =>
      'Ohne verknüpfte E-Mail-Adresse oder Bereichspasswort kann dieser Bereich nicht wiederhergestellt werden, wenn alle beigetretenen Geräte verloren gehen. Sie können später in den Bereichseinstellungen eine E-Mail-Adresse verknüpfen.';

  @override
  String get sourceAuthentication => 'Authentifizierung';

  @override
  String get sourceAccountAndPassword => 'Benutzername und Passwort';

  @override
  String sourceReuseSignInTitle(String host) {
    return 'Gespeicherte Anmeldung für $host verwenden?';
  }

  @override
  String get sourceReuseSignInHelp =>
      'Die Adresse führt zu einem anderen Host oder die Verbindungsart hat sich geändert. Ist es weiterhin Ihr eigener Server, können Sie die bisherige Anmeldung behalten. Geben Sie im Zweifel das Passwort erneut ein.';

  @override
  String get sourceReuseSignInUse => 'Anmeldung behalten';

  @override
  String get sourceReuseSignInAgain => 'Passwort eingeben';

  @override
  String get errPasswordForNewAddress =>
      'Für diese Adresse gibt es keine gültige gespeicherte Anmeldung. Geben Sie das Passwort ein und verbinden Sie sich dann.';

  @override
  String get sourceGuestAccess => 'Gastzugriff';

  @override
  String get sourceAddressDnsFailed =>
      'Der Hostname konnte nicht aufgelöst werden. Prüfe die Schreibweise oder verwende die IP-Adresse des Servers.';

  @override
  String get sourceAddressProtocolMismatch =>
      'Diese Adresse hat nicht wie der gewählte Quelltyp geantwortet. Prüfe die Adresse und den Port.';

  @override
  String get sourceSftpFingerprint =>
      'Fingerabdruck des SSH-Hostschlüssels (optional)';

  @override
  String get sourceSftpFingerprintInvalid =>
      'Gib einen SHA256-Fingerabdruck des Hostschlüssels im OpenSSH-Format ein.';

  @override
  String get sourceSftpFingerprintMismatch =>
      'Der SSH-Hostschlüssel stimmt nicht mit dem konfigurierten Fingerabdruck überein. Prüfe die Identität des Servers.';

  @override
  String get flowNext => 'Weiter';

  @override
  String get flowDetails => 'Weitere Informationen';

  @override
  String get flowEmailTitle => 'Wie lautet Ihre E-Mail-Adresse?';

  @override
  String get flowEmailHint =>
      'Wir senden Ihnen einen Bestätigungscode per E-Mail.';

  @override
  String get flowCodeTitle => 'E-Mails prüfen';

  @override
  String get flowAccountTitle => 'Anmeldepasswort festlegen';

  @override
  String get flowAccountHint =>
      'Verwenden Sie mindestens 12 Zeichen für die Anmeldung bei Ihrem Konto.';

  @override
  String get flowSyncTitle => 'Dienstpasswörter synchronisieren?';

  @override
  String get flowSyncHint =>
      'Damit stellen Sie diesen Bereich auf neuen Geräten wieder her und entsperren gespeicherte Dienstzugangsdaten – unabhängig vom Anmeldepasswort Ihres E-Mail-Kontos.';

  @override
  String get flowEnableSync => 'Passwortsynchronisierung aktivieren';

  @override
  String get flowNewTitle => 'Bereichspasswort festlegen';

  @override
  String get flowNewHint =>
      'Mindestens 12 Zeichen. Dient zur Wiederherstellung des Bereichs auf neuen Geräten und ist unabhängig vom Anmeldepasswort Ihres E-Mail-Kontos.';

  @override
  String get flowConfirmTitle => 'Noch einmal eingeben';

  @override
  String get flowConfirmHint =>
      'Geben Sie Ihr neues Bereichspasswort erneut ein.';

  @override
  String get flowUnlockTitle => 'Gespeicherte Dienstpasswörter entsperren';

  @override
  String get flowUnlockHint =>
      'Auf diesem Gerät ist die Entsperrung nur einmal nötig.';

  @override
  String get flowCurrentTitle => 'Aktuelles Bereichspasswort eingeben';

  @override
  String get flowCurrentHint =>
      'Nach der Prüfung legen Sie ein neues Passwort fest.';

  @override
  String get flowResetTitle => 'Passwortsynchronisierung neu beginnen?';

  @override
  String get flowResetHint =>
      'Sie müssen die Dienstpasswörter erneut eingeben. Mediathek und Wiedergabeverlauf bleiben erhalten.';

  @override
  String get flowResetContinue => 'Weiter zur Kontobestätigung';

  @override
  String get flowResetVerify => 'E-Mail-Konto bestätigen';

  @override
  String get flowResetVerifyHint =>
      'Geben Sie das Anmeldepasswort Ihres Kontos ein.';

  @override
  String get flowSpaceIdTitle => 'Bereichs-ID eingeben';

  @override
  String get flowSpaceIdHint =>
      'Sie finden sie auf Ihrem ursprünglichen Gerät in den Bereichseinstellungen.';

  @override
  String get flowPasswordSaved => 'Passwortsynchronisierung aktiviert';

  @override
  String get flowPasswordChanged => 'Bereichspasswort geändert';

  @override
  String get flowPasswordReset => 'Bereichspasswort zurückgesetzt';

  @override
  String get flowPasswordUnlocked => 'Dieses Gerät ist entsperrt';

  @override
  String get flowAnonymousWarning =>
      'Wenn Sie das Passwort überspringen, behalten Sie mindestens ein beigetretenes Gerät. Ohne E-Mail-Adresse oder Passwort können Sie diesen Bereich nicht wiederherstellen, wenn alle Geräte verloren gehen.';

  @override
  String get flowNotNow => 'Nicht jetzt';

  @override
  String flowStep(int current, int total) {
    return 'Schritt $current von $total';
  }

  @override
  String get flowSyncOff => 'Passwortsynchronisierung aus';

  @override
  String get flowSyncOn => 'Passwortsynchronisierung ein';

  @override
  String get flowDeviceLocked => 'Auf diesem Gerät entsperren';

  @override
  String get spaceHomeIdentity => 'Mein Bereich';

  @override
  String get spaceHomeDaily => 'Auf Ihren Geräten verwenden';

  @override
  String get spaceHomeManage => 'Bereich verwalten';

  @override
  String get spaceHomeDevicesHint => 'Geräte in diesem Bereich anzeigen';

  @override
  String get spaceHomeMediaHint =>
      'Medienquellen zum Teilen auswählen und gemeinsame Medien durchsuchen';

  @override
  String get spaceHomeRemoteHint =>
      'Heim-Connectors, freigegebene Dienste und Relay-Nutzung verwalten';

  @override
  String get spaceHomeAccountHint => 'E-Mail und Anmeldung verwalten';

  @override
  String get spaceRemotePurpose => 'Dienste zu Hause von unterwegs erreichen';

  @override
  String get spaceRemoteHint =>
      'Verknüpfen Sie Ihren Heim-Connector und nutzen Sie dann die von ihm veröffentlichten Dienste.';

  @override
  String get spaceConnectorMeaning =>
      'Der Connector stellt die Verbindung zu Ihren Diensten zu Hause her';

  @override
  String get spaceConnectorMeaningHint =>
      'Verbindet Dienste zu Hause, z. B. Ihr NAS, mit diesem Bereich.';

  @override
  String get spaceRelayMeaning => 'Relay stellt den Fernzugriffsweg bereit';

  @override
  String get spaceRelayMeaningHint =>
      'Leitet Verbindungen zwischen App und Connector weiter; der Knoten wird automatisch ausgewählt.';

  @override
  String get spaceRemoteEmpty => 'Noch kein Gerät zu Hause verbunden';

  @override
  String get spaceRemoteEmptyHint =>
      'Folgen Sie den Schritten unten, um Connector auf Ihrem Computer oder NAS zu Hause zu installieren und zu verknüpfen.';

  @override
  String get spaceDiagramPhone => 'Ihr Smartphone';

  @override
  String get spaceDiagramForward => 'Fernweiterleitung';

  @override
  String get spaceDiagramHome => 'Zuhause';

  @override
  String get spaceDiagramConnect => 'Verbindet Dienste';

  @override
  String get spaceDiagramServices => 'Dienste zu Hause';

  @override
  String get spaceDiagramAutomatic =>
      'Relay-Knoten wird automatisch ausgewählt';

  @override
  String get spaceDiagramAccessible =>
      'Fernzugriff: Die App auf Ihrem Smartphone verbindet sich über Relay mit Ihrem Heim-Connector, um auf Dateien zuzugreifen oder Downloaddienste zu nutzen. Der Relay-Knoten wird automatisch ausgewählt.';

  @override
  String get spaceDiagramExamples => 'Dateien / Medien / Downloads';

  @override
  String get spaceConnectorDownload =>
      'Connector herunterladen und installieren';

  @override
  String get spaceConnectorDownloadStep =>
      '1. Connector herunterladen und installieren';

  @override
  String get spaceConnectorBindStep => '2. Mit diesem Bereich verknüpfen';

  @override
  String get spaceConnectorDownloadFailed =>
      'Die Download-Seite konnte nicht geöffnet werden. Bitte versuchen Sie es erneut.';

  @override
  String get spaceConnectorAdd => 'Connector hinzufügen';

  @override
  String get spaceAddDeviceHint =>
      'Scannen Sie den auf dem neuen Gerät angezeigten QR-Code.';

  @override
  String get spaceReviewDevice => 'Gerät prüfen';

  @override
  String get spaceDeviceGroupQuestion =>
      'Welche Gruppe soll dieses Gerät verwenden?';

  @override
  String get spaceDeviceNewGroup => 'Wiedergabegruppe erstellen';

  @override
  String get spaceDeviceConfirm => 'Bestätigen und Gerät hinzufügen';

  @override
  String get spaceDeviceApproved =>
      'Gerät genehmigt. Es tritt automatisch bei.';

  @override
  String get syncSpaceJoining => 'Freigabe erteilt. Gerät wird eingerichtet…';

  @override
  String get spacePairingUnavailable =>
      'Diese Anfrage ist nicht mehr verfügbar. Fordern Sie auf dem neuen Gerät einen neuen Code an.';

  @override
  String get spacePairingKeyMismatch =>
      'QR-Code und Anfrage stimmen nicht überein. Fordern Sie auf dem neuen Gerät einen neuen Code an.';

  @override
  String get spaceRemoteStatusUnavailable =>
      'Der Connector-Status konnte nicht geladen werden';

  @override
  String get spaceRemoteNoPublishedServices => 'Keine aktiven Dienste';

  @override
  String get spaceRemoteServicesPublished => 'Dienste zu Hause veröffentlicht';

  @override
  String get spaceRemotePublishedHint =>
      'Testen Sie einen veröffentlichten Dienst aus einem anderen Netzwerk, um den Fernzugriff zu prüfen.';

  @override
  String get spaceRemoteSetupTitle => 'Connector einrichten';

  @override
  String get spaceRemoteInstallStepHint =>
      'Installieren und starten Sie Connector auf einem Gerät, das zu Hause dauerhaft eingeschaltet ist.';

  @override
  String get spaceRemoteBindStepHint =>
      'Scannen Sie den vom Connector angezeigten QR-Code oder geben Sie den Kopplungscode ein.';

  @override
  String get spaceRemotePublishStep => '3. Dienst veröffentlichen';

  @override
  String get spaceRemotePublishStepHint =>
      'Fügen Sie im Connector-Manager die Dienste hinzu, die Sie teilen möchten, und aktivieren Sie sie. Aktualisieren Sie dann diese Seite.';

  @override
  String get spaceRemoteHowItWorks => 'So funktioniert der Fernzugriff';

  @override
  String get spaceRemoteMediaAccess => 'Medienzugriff';

  @override
  String get spaceRemoteMediaAccessHint =>
      'Spielen Sie Medien wie gewohnt aus Ihrer Mediathek ab. OpenPlayX nutzt nach Möglichkeit eine direkte Verbindung und bei Bedarf Relay für veröffentlichte Quellen.';

  @override
  String get spaceRemoteServiceAccess => 'API- / MCP-Zugriff';

  @override
  String get spaceRemoteServiceAccessHint =>
      'Öffnen Sie einen veröffentlichten MCP-Dienst unter „Einstellungen → Erweiterungen → MCP-Erweiterungen“, um die Verbindung zu prüfen.';

  @override
  String get spaceRemoteOtherServices => 'Andere veröffentlichte Dienste';

  @override
  String get spaceRemoteConnectorStatus => 'Connector-Status';

  @override
  String get spaceRemoteNoRelayReport =>
      'Noch keine Relay-Verbindung gemeldet.';

  @override
  String spaceRemoteLastRelayReport(String time) {
    return 'Letzter Relay-Bericht $time';
  }

  @override
  String get diagTitle => 'Diagnose';

  @override
  String get diagHealth => 'Systemzustand';

  @override
  String get diagChecking => 'Wird geprüft…';

  @override
  String diagIssues(int count) {
    return 'Punkte mit Handlungsbedarf: $count';
  }

  @override
  String get diagNoIssues => 'Keine Probleme bei den geprüften Punkten';

  @override
  String get diagNoVerifiedIssues => 'Warten auf geprüfte Ergebnisse';

  @override
  String diagLastChecked(String time) {
    return 'Geprüft: $time';
  }

  @override
  String diagLastSync(String time) {
    return 'Letzter Synchronisierungsversuch: $time';
  }

  @override
  String get diagPlaybackIssue => 'Wiedergabe und Zugriff';

  @override
  String get diagSources => 'Medienquellen';

  @override
  String get diagSync => 'Bereichssynchronisierung';

  @override
  String get diagPlayerStorage => 'Player und Speicher';

  @override
  String get diagExternal => 'KI und externe Dienste';

  @override
  String get diagHealthy => 'Normal';

  @override
  String get diagAttention => 'Handlungsbedarf';

  @override
  String get diagUnavailable => 'Nicht verfügbar';

  @override
  String get diagUnconfigured => 'Nicht konfiguriert';

  @override
  String get diagUnknown => 'Unbekannt';

  @override
  String get diagRecorded =>
      'Basierend auf dem neuesten auf diesem Gerät verfügbaren Status.';

  @override
  String get diagUnchecked => 'Der neueste Status wurde nicht geprüft.';

  @override
  String get diagTimeout =>
      'Zeitüberschreitung bei der Prüfung. Versuchen Sie es erneut oder prüfen Sie die Verbindungseinstellungen.';

  @override
  String get diagCheckFailed => 'Die Prüfung konnte keine Ursache feststellen.';

  @override
  String get diagAccessDenied =>
      'Der Zugriff wurde verweigert. Prüfen Sie die Berechtigungen der Quelle oder melden Sie sich erneut an.';

  @override
  String get diagFileMissing =>
      'Die angeforderten Medien konnten nicht gefunden werden.';

  @override
  String get diagNoRoute =>
      'Der angeforderte Verbindungsweg ist nicht verfügbar.';

  @override
  String get diagSyncPending =>
      'Auf diesem Gerät warten Änderungen auf die Synchronisierung.';

  @override
  String get diagSyncFailed =>
      'Bei der letzten Synchronisierung ist ein Problem aufgetreten.';

  @override
  String get diagSpaceKey =>
      'Entsperren Sie den Bereich auf diesem Gerät, um geschützte Daten zu synchronisieren.';

  @override
  String get diagProfile =>
      'Das Relay-Profil konnte nicht geladen werden oder ist abgelaufen.';

  @override
  String get diagRelayConfigured =>
      'Eine Relay-Route ist eingerichtet. Die aktuelle Erreichbarkeit wurde noch nicht geprüft.';

  @override
  String get diagPaymentIssue =>
      'Für das Abonnement wurde ein Zahlungsproblem gemeldet.';

  @override
  String get diagLowDisk =>
      'Auf dem Gerät ist nur noch wenig Speicherplatz frei.';

  @override
  String get diagUnknownDisk =>
      'Wiedergabe wird unterstützt. Der verfügbare Speicherplatz kann auf diesem Gerät nicht ermittelt werden.';

  @override
  String get diagUnsupportedPlayer =>
      'Auf diesem Gerät ist keine unterstützte Wiedergabe-Engine verfügbar.';

  @override
  String get diagFolderReachable =>
      'Der Quellordner konnte mit Ihrem aktuellen Zugriff aufgelistet werden.';

  @override
  String diagConfiguredCount(int count) {
    return 'Konfiguriert: $count';
  }

  @override
  String diagPending(int count) {
    return 'Ausstehende Änderungen: $count';
  }

  @override
  String diagDisk(String amount) {
    return 'Verfügbar auf diesem Gerät: $amount GB';
  }

  @override
  String diagQuota(String amount) {
    return 'Verbleibendes Relay-Kontingent: $amount GB';
  }

  @override
  String get diagSourceHint =>
      'Ordnerprüfungen sind für unterstützte direkte Quellen verfügbar. Bei entfernten Quellen und Cloud-Quellen wird der zuletzt aufgezeichnete Status verwendet.';

  @override
  String get diagCheckFolder => 'Prüfen';

  @override
  String get diagRetrySync => 'Synchronisierung erneut versuchen';

  @override
  String get diagOpenSettings => 'Zugehörige Einstellungen öffnen';

  @override
  String get diagTechnical => 'Technische Details';

  @override
  String get diagReport => 'Bericht und Feedback';

  @override
  String get diagReportHint =>
      'Diagnosebericht ansehen, kopieren oder anhängen.';

  @override
  String get diagReportPreview => 'Berichtsvorschau';

  @override
  String get diagPrivacy =>
      'Der Bericht enthält Prüfergebnisse und Zeitstempel. Namen von Quellen, Pfade, Adressen, Zugangsdaten und Medieninhalte sind nicht enthalten.';

  @override
  String get diagEnvironment => 'App- und Betriebssystemversion einschließen';

  @override
  String get diagSaveReport => 'JSON-Bericht speichern';

  @override
  String get diagExportFailed =>
      'Der Bericht konnte nicht exportiert werden. Versuchen Sie es erneut.';

  @override
  String get diagFeedbackPrivacy =>
      'OpenPlayX sendet Ihre Nachricht und einen ausgewählten Bericht, wenn Sie „Senden“ wählen. Geben Sie in der Nachricht keine privaten Daten an.';

  @override
  String get diagReproSteps => 'Schritte zur Reproduktion (optional)';

  @override
  String get diagAttach => 'Diagnosebericht anhängen';

  @override
  String diagLastObserved(String time) {
    return 'Letzter Relay-Bericht: $time';
  }

  @override
  String get diagConnectorReported =>
      'Ein Connector hat einen Relay-Knoten gemeldet. Die aktuelle Erreichbarkeit wurde noch nicht geprüft.';

  @override
  String get diagRecheckMedia => 'Dieses Medium erneut prüfen';

  @override
  String get diagRetryPlayback => 'Zurück und Wiedergabe erneut versuchen';

  @override
  String get diagMediaAccess => 'Dateizugriff';

  @override
  String get diagDirectPath => 'Direkter Weg';

  @override
  String get diagRelayPath => 'Relay-Weg';

  @override
  String get diagDecoder => 'Dekodierung';

  @override
  String get diagFileReachable =>
      'Die Quelle hat dieses Element aufgelistet oder das Gerät hat die lokale Datei geöffnet.';

  @override
  String get diagDirectReachable =>
      'Der direkte Endpunkt hat mit seiner gekoppelten Identität geantwortet.';

  @override
  String get diagDirectUnavailable =>
      'Der direkte Endpunkt konnte von diesem Gerät aus nicht überprüft werden.';

  @override
  String get diagRelayEntryReachable =>
      'Der Relay-Zugangspunkt hat die TLS-Prüfung bestanden. Der Medienzugriff muss noch geprüft werden.';

  @override
  String get diagRelayEntryUnavailable =>
      'Der Relay-Zugangspunkt konnte nicht erreicht oder überprüft werden.';

  @override
  String get diagConnectorRecent =>
      'Der Connector hat kürzlich seinen Relay-Knoten gemeldet.';

  @override
  String get diagConnectorStale =>
      'Ein Connector hat seinen Relay-Knoten seit einiger Zeit nicht gemeldet. Prüfen Sie den Server, falls die Wiedergabe beeinträchtigt ist.';

  @override
  String get diagSyncConflict =>
      'Eine Konfigurationsänderung steht im Konflikt mit einer anderen Änderung. Prüfen Sie sie unter „Bereichssynchronisierung“.';

  @override
  String get diagCodecUnverified =>
      'Die Codec-Kompatibilität kann nur geprüft werden, indem das Medium im Player geöffnet wird.';

  @override
  String get diagCompatibilityTried =>
      'Der Player hat bereits eine zweite Dekodier-Engine ausprobiert.';

  @override
  String get diagProtectedMedia =>
      'Dieses Medium erfordert eine Audio-CD oder verwendet einen nicht unterstützten Kopierschutz.';

  @override
  String get diagExternalVerified =>
      'Das Modellverzeichnis oder die Werkzeugliste hat die konfigurierte Funktion bestätigt.';

  @override
  String get diagExternalIncompatible =>
      'Der Dienst hat geantwortet, aber Modellverzeichnis oder Werkzeugliste stimmen nicht mit der Konfiguration überein.';

  @override
  String get diagNetworkUnavailable =>
      'Die Quelle konnte über die aktuelle Verbindung nicht erreicht werden.';

  @override
  String get diagCodecs => 'Erkannte Codecs';

  @override
  String get diagCodecIdentified =>
      'Diese Codecs wurden anhand der Dateimetadaten erkannt. Die Wiedergabe-Engine muss die Dekodierung noch prüfen.';

  @override
  String get remotePlatformForgotPassword => 'Passwort vergessen?';

  @override
  String get remotePlatformForgotPasswordHelp =>
      'Das Zurücksetzen des Passworts in der App ist noch nicht möglich. Wenn Sie Google oder Apple verknüpft haben, melden Sie sich bei diesem Anbieter an. Um einen Bereich wiederherzustellen, können Sie auch über ein anderes Gerät beitreten oder Ihr Bereichspasswort oder Ihren Wiederherstellungsschlüssel verwenden.';

  @override
  String get remotePlatformEmailAlreadyRegistered =>
      'Diese E-Mail-Adresse ist bereits registriert. Sie können sich direkt anmelden.';

  @override
  String get remotePlatformSwitchToLogin => 'Zur Anmeldung wechseln';

  @override
  String get syncFailureUnavailable =>
      'Der Synchronisierungsdienst ist derzeit nicht erreichbar. Prüfen Sie Ihr Netzwerk und versuchen Sie es erneut. Zwischengespeicherte Daten bleiben auf diesem Gerät erhalten.';

  @override
  String get syncFailureNetwork =>
      'Beim Synchronisieren ist die Netzwerkverbindung fehlgeschlagen. Prüfen Sie Ihr Netzwerk und versuchen Sie es erneut.';

  @override
  String get syncFailureStorageFull =>
      'Der Speicher dieses Bereichs ist voll, daher können neue Änderungen derzeit nicht synchronisiert werden. Sie bleiben auf diesem Gerät gespeichert und werden automatisch synchronisiert, sobald wieder Platz ist.';

  @override
  String get syncFailureAuth =>
      'Ihre Synchronisierungssitzung ist abgelaufen oder muss bestätigt werden. Bitte melden Sie sich an oder bestätigen Sie dieses Gerät erneut.';

  @override
  String get syncContinueLocal =>
      'Mit lokalen / zwischengespeicherten Medien fortfahren';

  @override
  String get spaceNotJoinedStatus => 'Keinem Bereich beigetreten';

  @override
  String get pairingApproveAdminRequired =>
      'Nur ein Administrator des Bereichs kann Geräte hinzufügen. Genehmigen Sie die Anfrage auf einem Administratorgerät oder bitten Sie einen Administrator des Bereichs um Hilfe.';

  @override
  String get pairingScanUnsupportedTv =>
      'Auf TV-Geräten können keine QR-Codes gescannt werden. Geben Sie den Kopplungscode unten manuell ein.';

  @override
  String get pairingScanUnsupportedPlatform =>
      'Das Scannen von QR-Codes wird auf dieser Plattform nicht unterstützt. Geben Sie den Kopplungscode unten manuell ein.';

  @override
  String get pairingScanErrorPermission =>
      'Der Kamerazugriff wurde verweigert. Erlauben Sie ihn in den Systemeinstellungen, wählen Sie unten „QR-Code aus Fotos scannen“ oder gehen Sie zurück, um den Kopplungscode manuell einzugeben.';

  @override
  String get pairingScanErrorUnsupported =>
      'Auf diesem Gerät oder Simulator wurde keine nutzbare Kamera gefunden. Wählen Sie unten „QR-Code aus Fotos scannen“ oder gehen Sie zurück, um den Kopplungscode manuell einzugeben.';

  @override
  String get pairingScanBackToManual => 'Zurück zur manuellen Codeeingabe';

  @override
  String get syncCoverageSummaryAutoTitle => 'Wird automatisch synchronisiert';

  @override
  String get syncCoverageSummaryAutoBody =>
      'Netzwerkfreigaben und Medienserver (Jellyfin, Emby, Plex): Verbindungseinstellungen, verschlüsselte Zugangsdaten, Mediathekkatalog und Wiedergabeverlauf innerhalb derselben Wiedergabegruppe.';

  @override
  String get syncCoverageSummaryReloginTitle =>
      'Auf jedem Gerät erneut anmelden';

  @override
  String get syncCoverageSummaryReloginBody =>
      'Bei Cloud-Laufwerken werden Konto- und Ordnereinstellungen synchronisiert, die Anmeldung muss aber auf jedem Gerät einzeln erfolgen.';

  @override
  String get syncCoverageSummaryLocalTitle => 'Bleibt nur auf diesem Gerät';

  @override
  String get syncCoverageSummaryLocalBody =>
      'Lokale Ordner und Dateien auf diesem Gerät werden nie hochgeladen oder synchronisiert.';

  @override
  String get syncCoverageDetailsTitle =>
      'Vollständige Übersicht zur Synchronisierung';

  @override
  String get syncSpaceRolesPending => 'Synchronisierungsbestätigung ausstehend';

  @override
  String get spaceRemotePlainIntro =>
      'Greifen Sie von unterwegs auf Ihre Mediathek zu Hause zu und streamen Sie daraus. Folgen Sie den Schritten unten, um Ihren Server zu Hause zu verbinden.';

  @override
  String get spaceRemoteStepDone => 'Erledigt';

  @override
  String get spaceRemoteStepPending => 'Nicht erledigt';

  @override
  String get spaceRemoteBindDoneHint =>
      'Mit diesem Bereich verknüpft. Bei Bedarf können Sie einen weiteren Connector verknüpfen.';

  @override
  String get removeSource => 'Quelle entfernen';

  @override
  String removeSourceTitle(String name) {
    return 'Quelle „$name“ entfernen?';
  }

  @override
  String get removeSourceWillClearTitle => 'Wird aus OpenPlayX entfernt';

  @override
  String get removeSourceWillKeepTitle => 'Ihre Dateien bleiben erhalten';

  @override
  String removeSourceClearConnectionItems(int fileSources) {
    String _temp0 = intl.Intl.pluralLogic(
      fileSources,
      locale: localeName,
      other:
          'Verbindung, Anmeldung und Mediathek-Einträge für $fileSources Ordner.',
      one: 'Verbindung, Anmeldung und Mediathek-Einträge für 1 Ordner.',
      zero: 'Gespeicherte Verbindung und Anmeldung.',
    );
    return '$_temp0';
  }

  @override
  String removeSourceActiveWorkNote(int playing, int running) {
    return 'Laufende Wiedergaben ($playing) und Aufgaben ($running) werden normal beendet.';
  }

  @override
  String removeSourceClearFileSourceItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Mediathek-Einträge und Wiedergabefortschritt für $count Elemente.',
      one: 'Mediathek-Eintrag und Wiedergabefortschritt für 1 Element.',
      zero: 'Mediathek-Einträge für diesen Ordner.',
    );
    return '$_temp0';
  }

  @override
  String get removeSourceKeepFilesDetail =>
      'Ihre ursprünglichen Mediendateien bleiben unangetastet.';

  @override
  String get sourceCommonSection => 'Häufig verwendete Quellen';

  @override
  String get scopeOverlapTitle => 'Ordnerbereiche überschneiden sich';

  @override
  String scopeOverlapExact(String name, String path) {
    return 'Bereits als „$name“ hinzugefügt ($path).';
  }

  @override
  String scopeOverlapCoveredBy(String name, String path) {
    return 'Bereits durch den übergeordneten Ordner „$name“ abgedeckt ($path).';
  }

  @override
  String scopeOverlapCovers(String name, String path) {
    return 'Enthält den bereits hinzugefügten Unterordner „$name“ ($path).';
  }

  @override
  String scopeOverlapMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere überlappende Ordner',
      one: '1 weiterer überlappender Ordner',
    );
    return '$_temp0';
  }

  @override
  String get scopeOverlapReuse => 'Vorhandenen verwenden';

  @override
  String get scopeOverlapAdjust => 'Auswahl anpassen';

  @override
  String get scopeOverlapContinue => 'Trotzdem importieren';

  @override
  String get scanProgressTitle => 'Ordner wird gescannt';

  @override
  String get scanProgressDoneTitle => 'Scan abgeschlossen';

  @override
  String get scanProgressFailedTitle => 'Scan fehlgeschlagen';

  @override
  String get scanProgressScanningHint =>
      'Videos werden angezeigt, sobald sie gefunden wurden. Sie können die Mediathek bereits durchsuchen oder den Scan im Hintergrund fortsetzen.';

  @override
  String get scanProgressDoneEmptyHint =>
      'In diesem Ordner wurden noch keine unterstützten Videodateien gefunden.';

  @override
  String get scanProgressStartBrowsing => 'Jetzt stöbern';

  @override
  String get scanProgressContinueInBackground => 'Im Hintergrund fortfahren';

  @override
  String get localChangeFolder => 'Ordner ändern';

  @override
  String get localSelectedFolderLabel => 'Ausgewählter Ordner';

  @override
  String get localFolderPickCancelled =>
      'Die Ordnerauswahl wurde abgebrochen. Tippen Sie oben, um einen Ordner auszuwählen.';

  @override
  String get localFolderPermissionDenied =>
      'Der Zugriff auf diesen Ordner wurde verweigert. Erlauben Sie den Speicherzugriff in den Systemeinstellungen und versuchen Sie es erneut.';

  @override
  String get localFolderNoVideos =>
      'In diesem Ordner wurden keine unterstützten Videodateien gefunden. Sie können einen anderen Ordner auswählen oder Videos später hinzufügen.';

  @override
  String get cloudSignInHelpOneDrive =>
      'Nur Lesezugriff. Wählen Sie unten den Stammordner aus. Um OneDrive vollständig zu trennen, entfernen Sie diese App auch in den Berechtigungen Ihres Microsoft-Kontos.';

  @override
  String get cloudSignInHelpGoogleDrive =>
      'Nur Lesezugriff auf Google Drive. Wählen Sie nach der Anmeldung unten den Stammordner aus. Um den Zugriff vollständig zu widerrufen, entfernen Sie die App auch aus den Berechtigungen Ihres Google-Kontos.';

  @override
  String get cloudSignInHelpDropbox =>
      'Nur Lesezugriff auf Dropbox. Wählen Sie nach der Anmeldung unten den Stammordner aus. Um den Zugriff vollständig zu widerrufen, entfernen Sie die App auch in den Dropbox-Einstellungen unter „Verbundene Apps“.';

  @override
  String get cloudDisconnectHelpOneDrive =>
      'Entfernt diese Quelle samt ihren Mediathekseinträgen und der Anmeldung auf diesem Gerät. Die laufende Wiedergabe daraus endet; die Dateien im Cloudspeicher bleiben unverändert. Entfernen Sie diese App auch in den Berechtigungen Ihres Microsoft-Kontos, um die Autorisierung der Plattform zu widerrufen.';

  @override
  String get cloudDisconnectHelpGoogleDrive =>
      'Entfernt diese Quelle samt ihren Mediathekseinträgen und der Anmeldung auf diesem Gerät. Die laufende Wiedergabe daraus endet; die Dateien im Cloudspeicher bleiben unverändert. Entfernen Sie diese App auch in den Berechtigungen Ihres Google-Kontos, um die Autorisierung der Plattform zu widerrufen.';

  @override
  String get cloudDisconnectHelpDropbox =>
      'Entfernt diese Quelle samt ihren Mediathekseinträgen und der Anmeldung auf diesem Gerät. Die laufende Wiedergabe daraus endet; die Dateien im Cloudspeicher bleiben unverändert. Entfernen Sie diese App auch in den Dropbox-Einstellungen unter „Verbundene Apps“, um die Autorisierung der Plattform zu widerrufen.';

  @override
  String get cloudAuthStatusUnauthorized => 'Nicht autorisiert';

  @override
  String get cloudAuthStatusAuthorizing => 'Wird autorisiert…';

  @override
  String get cloudAuthStatusAuthorized => 'Autorisiert';

  @override
  String get cloudAuthStatusExpired => 'Abgelaufen oder widerrufen';

  @override
  String get cloudReauthorizeAction => 'Erneut autorisieren';

  @override
  String cloudAuthorizedAccount(String account) {
    return 'Konto: $account';
  }

  @override
  String get cloudFolderSelectPrompt =>
      'Die Autorisierung ist abgeschlossen. Wählen Sie unten einen Ordner aus, um den Zugriff einzuschränken, oder speichern Sie, um alle Dateien zu verwenden.';

  @override
  String get cloudUseAllFiles => 'Alle Dateien verwenden (Stammordner)';

  @override
  String get webdavPresetRequiredAccountHelp =>
      'Erforderlich. Geben Sie das Konto für diesen WebDAV-Dienst ein.';

  @override
  String get webdavPresetRequiredPasswordHelp =>
      'Erforderlich. Geben Sie das WebDAV-App-Passwort ein.';

  @override
  String webdavPresetUrlExample(String url) {
    return 'Beispiel-URL: $url';
  }

  @override
  String get webdavPresetCredentialsRequired =>
      'Geben Sie den WebDAV-Benutzernamen und das Passwort ein.';

  @override
  String get s3AccessModeLabel => 'Zugriffsmodus';

  @override
  String get s3ModeCredentials => 'Mit Zugangsdaten';

  @override
  String get s3ModePublic => 'Öffentlicher Zugriff';

  @override
  String get s3ModeCredentialsHelp =>
      'Access Key ID und Secret Access Key sind zum Signieren von Anfragen erforderlich.';

  @override
  String get s3ModePublicHelp =>
      'Für öffentlich lesbare Buckets. Zugriffsschlüssel sind nicht erforderlich und werden nicht gesendet.';

  @override
  String get s3AccessKeyHelp =>
      'Erforderlich. Identifiziert Ihr S3-Konto oder Ihren IAM-Benutzer.';

  @override
  String get s3SecretKeyHelp =>
      'Privater Zugriffsschlüssel zum Signieren von Anfragen (erforderlich).';

  @override
  String get s3AccessKeyRequired => 'Geben Sie die Access Key ID ein.';

  @override
  String get s3SecretKeyRequired => 'Geben Sie den Secret Access Key ein.';

  @override
  String get plexSignedInAccount => 'Angemeldetes Plex-Konto';

  @override
  String get plexConnectDisabledSignIn =>
      'Melden Sie sich zuerst bei Ihrem Plex-Konto an, um eine Verbindung herstellen zu können.';

  @override
  String get plexConnectDisabledSelectServer =>
      'Wählen Sie oben einen Plex-Server aus, um eine Verbindung herstellen zu können.';

  @override
  String get plUnmute => 'Ton einschalten';

  @override
  String get plErrorNetworkTitle => 'Netzwerkverbindung fehlgeschlagen';

  @override
  String get plErrorNetworkHint =>
      'Überprüfen Sie Ihre Netzwerk- oder Serververbindung und versuchen Sie es erneut.';

  @override
  String get plErrorAuthTitle => 'Anmeldung abgelaufen oder Zugriff verweigert';

  @override
  String get plErrorAuthHint =>
      'Melden Sie sich erneut bei dieser Quelle an oder überprüfen Sie Ihre Dateiberechtigungen.';

  @override
  String get plErrorNotFoundTitle => 'Datei nicht gefunden';

  @override
  String get plErrorNotFoundHint =>
      'Die Datei wurde möglicherweise verschoben, umbenannt oder gelöscht. Gehen Sie zurück, um eine andere Quelle auszuwählen.';

  @override
  String get plErrorFormatTitle => 'Format oder Codec nicht unterstützt';

  @override
  String get plErrorFormatHint =>
      'Dieser Player konnte das Videoformat nicht dekodieren. Versuchen Sie eine andere Version oder führen Sie die Diagnose aus.';

  @override
  String get plErrorFallbackHint =>
      'Sie können die Wiedergabe erneut versuchen, in der Detailansicht die Quelle wechseln oder die Diagnose ausführen.';

  @override
  String get plErrorBackToDetail => 'Zur Detailansicht zurück';

  @override
  String get extVideoSearchEntry => 'Externe Videosuche';

  @override
  String get extDownloadTasksTitle => 'Video-Downloads';

  @override
  String get extDownloadTasksEmpty => 'Noch keine Video-Downloads.';

  @override
  String get extCreateDownloadTask => 'Download-Aufgabe erstellen';

  @override
  String get extTransferAwaitingPath =>
      'Übertragung abgeschlossen, warten auf einen zugänglichen Pfad';

  @override
  String get extTransferPlayNow => 'Jetzt abspielen';

  @override
  String get extTransferAddToLibrary => 'Zur Mediathek hinzufügen';

  @override
  String get extTransferViewDetails => 'Details';

  @override
  String get extTransferTargetSource => 'Zielquelle';

  @override
  String get extTransferTargetFolder => 'Zielordner';

  @override
  String extTransferLeftover(String path) {
    return 'Eine unvollständige Datei ist auf dem Server geblieben: $path';
  }

  @override
  String get aiStageConnecting => 'Wird verbunden';

  @override
  String get aiStageDownloading => 'Wird heruntergeladen';

  @override
  String get aiStageWriting => 'Wird geschrieben';

  @override
  String get aiStageComplete => 'Abgeschlossen';

  @override
  String get assistantAdvancedSettingsHint =>
      'Chatmodell und Sprachtranskription werden unabhängig voneinander konfiguriert.';

  @override
  String get advancedModeCloud => 'Aktuell: Cloud-Dienst';

  @override
  String advancedModeCustom(String model) {
    return 'Aktuell: Eigene API · $model';
  }

  @override
  String get aiTabCustomApi => 'Eigene API';

  @override
  String get aiEnableCustomApi => 'Eigene API aktivieren';

  @override
  String get aiSettingsApplied => 'Gespeichert und aktiv.';

  @override
  String get statusBuiltInSupported => 'Integriert';

  @override
  String get statusInstanceConfigured => 'Verbindung konfiguriert';

  @override
  String get statusNoInstanceConfigured => 'Keine Verbindung';

  @override
  String get statusCurrentlyAvailable => 'Jetzt verfügbar';

  @override
  String get plgLocalModelNotInstalled => 'Lokales Modell nicht installiert';

  @override
  String get plgInstallOrConfigure => 'Installieren / Konfigurieren';

  @override
  String get asrProtocolOpenAiHint =>
      'Erforderlich: Dienst-URL und Modell. Verwendet /audio/transcriptions. Bei selbst gehosteten Servern ist das Zugriffstoken optional.';

  @override
  String get asrProtocolOpenPlayXHint =>
      'Erforderlich: Dienst-URL und Modell. Verwendet die OpenPlayX-API-Endpunkte /v1/capabilities und /v1/transcription-jobs.';

  @override
  String get asrServiceModelRequired => 'Geben Sie einen Modellnamen ein.';

  @override
  String get asrServiceLanguageInvalid =>
      'Geben Sie „auto“ oder einen Sprachcode mit 2–3 Buchstaben ein (z. B. zh, en).';

  @override
  String get asrServiceTestOk =>
      'Verbindungstest erfolgreich. Wählen Sie „Speichern“, um die Änderungen zu übernehmen.';

  @override
  String get asrServiceTestUnauthorized =>
      'Authentifizierung fehlgeschlagen. Prüfen Sie Ihr Zugriffstoken.';

  @override
  String get asrServiceTestModelMissing =>
      'Verbunden, aber das angegebene Modell ist bei diesem Dienst nicht verfügbar.';

  @override
  String get asrServiceTestUnreachable =>
      'Der Dienst ist nicht erreichbar. Prüfen Sie URL und Netzwerk.';

  @override
  String get asrServiceTestTimeout =>
      'Zeitüberschreitung bei der Verbindung. Versuchen Sie es später erneut.';

  @override
  String get asrServiceTestTlsFailed =>
      'TLS-Zertifikatsprüfung fehlgeschlagen.';

  @override
  String get asrServiceTestFailed =>
      'Verbindungstest fehlgeschlagen. Prüfen Sie Protokoll, URL und Zugangsdaten.';

  @override
  String get asrModeReady => 'Bereit';

  @override
  String get asrModeNeedDownload => 'Modelldownload erforderlich';

  @override
  String get asrModeNeedConfig => 'Diensteinrichtung erforderlich';

  @override
  String get pluginSetupSteps => 'Einrichtungsschritte';

  @override
  String get tmdbGoogleSignIn => '1. Mit Google bei TMDB anmelden';

  @override
  String get tmdbGoogleSignInHint =>
      'Melden Sie sich im Browser an und kehren Sie dann hierher zurück. Überspringen Sie diesen Schritt, wenn Sie bereits angemeldet sind.';

  @override
  String get tmdbRequestToken => '2. Token anfordern und kopieren';

  @override
  String get tmdbRequestTokenHint =>
      'Öffnen Sie die API-Einstellungen von TMDB und kopieren Sie das API Read Access Token, sobald es verfügbar ist.';

  @override
  String get tmdbPasteToken => '3. Token einfügen und prüfen';

  @override
  String get tmdbPasteTokenHint =>
      'Fügen Sie das Token oben in „TMDB-Lesezugriffstoken“ ein und wählen Sie „Prüfen und speichern“.';

  @override
  String get tmdbTabCustomToken => 'Eigenes Token (direkt)';

  @override
  String get tmdbEnableCustomToken => 'Eigenes Token aktivieren';

  @override
  String get followSystemOrientationDescription =>
      'Bei deaktivierter Option bleibt die aktuelle Bildschirmausrichtung bei der Wiedergabe erhalten, statt sich automatisch zu drehen. Sie können den Bildschirm im Player weiterhin manuell drehen. Die Einstellung gilt sofort; eine manuelle Drehung gilt für die laufende Wiedergabe.';

  @override
  String get videoCacheEmptyHint =>
      'Keine Daten im Video-Cache zum Löschen vorhanden.';

  @override
  String videoCacheClearedDetail(String freed, String remaining) {
    return 'Freigegeben: $freed, verbleibend: $remaining.';
  }

  @override
  String get subtitleDefaultLanguageDescription =>
      'Gilt nur für die automatische Untertitelauswahl (unabhängig von der Sprache der App). „System“ folgt der Gerätesprache. Gibt es keine passende Spur, wird eine erzwungene oder Standardspur verwendet, andernfalls bleiben die Untertitel aus.';

  @override
  String get subtitleSizePreviewLabel => 'Vorschau';

  @override
  String get subtitleSizePreviewSample => 'Untertitelvorschau · 字幕效果预览';

  @override
  String get updateAppTitle => 'App-Updates';

  @override
  String get updateNotChecked => 'Tippen, um nach neuen Versionen zu suchen.';

  @override
  String get userFeedbackContextTitle => 'Diagnosekontext';

  @override
  String get userFeedbackDraftRestored =>
      'Entwurf wiederhergestellt. Er wird nach dem Senden gelöscht.';

  @override
  String get diagHealthyWithOthers =>
      'Geprüfte Punkte sind in Ordnung; einige Punkte sind nicht geprüft oder nicht konfiguriert.';

  @override
  String get diagNoCheckedItems =>
      'Noch keine als fehlerfrei bestätigten Punkte; einige Punkte sind nicht geprüft oder nicht konfiguriert.';

  @override
  String diagCountHealthy(int count) {
    return 'In Ordnung: $count';
  }

  @override
  String diagCountIssues(int count) {
    return 'Probleme: $count';
  }

  @override
  String diagCountUnknown(int count) {
    return 'Nicht geprüft: $count';
  }

  @override
  String diagCountUnconfigured(int count) {
    return 'Nicht konfiguriert: $count';
  }

  @override
  String get diagVerifyAllSources => 'Alle Quellen prüfen';

  @override
  String diagVerifyingSourcesProgress(int completed, int total) {
    return 'Wird geprüft: $completed/$total…';
  }

  @override
  String get diagExternalServices => 'Konfigurierte externe Dienste';

  @override
  String get remotePlatformLoginOrRegister =>
      'Mit E-Mail anmelden oder registrieren';

  @override
  String get remotePlatformNetworkRetry =>
      'Netzwerk nicht verfügbar. Prüfen Sie Ihre Verbindung und versuchen Sie es erneut.';

  @override
  String syncSpaceExpiresIn(String remaining) {
    return 'Der Code läuft in $remaining ab. Es werden keine Daten freigegeben, bis ein vorhandenes Gerät zustimmt.';
  }

  @override
  String get syncSpaceExpiresFallback =>
      'Dieser Kopplungscode ist zeitlich begrenzt. Es werden keine Daten freigegeben, bis ein vorhandenes Gerät zustimmt.';

  @override
  String get welcomeSyncRecoveryTitle => 'Bereichssynchronisierung fortsetzen';

  @override
  String get welcomeSyncRecoveryAction => 'Synchronisierung erneut versuchen';

  @override
  String get spacePasswordSpaceIdRequired => 'Geben Sie die Bereichs-ID ein.';

  @override
  String get sourceVerifyAction => 'Prüfen';

  @override
  String get sourceRepairAction => 'Beheben';

  @override
  String get browseFullPathTitle => 'Vollständiger Pfad';

  @override
  String get browseViewFullPath => 'Vollständigen Pfad anzeigen';

  @override
  String get savedConnectionIndexOnlyHelp =>
      'Wählen Sie eine gespeicherte Verbindung und anschließend einen Ordner. Der Scan erstellt nur einen Index. Ihre Dateien werden dabei weder heruntergeladen noch verändert.';

  @override
  String scanScopeCurrentTarget(String path) {
    return 'Zielpfad: $path';
  }

  @override
  String get smbUnsupportedPortInline =>
      'Derzeit wird nur der SMB-Standardport 445 unterstützt. Entfernen Sie den eigenen Port, z. B. 192.168.1.10 oder smb://192.168.1.10/Movies.';

  @override
  String get remoteRelayLastCheck => 'Relay-Statusprüfung';

  @override
  String remoteRelayLastCheckedAt(String time) {
    return 'Zuletzt geprüft: $time';
  }

  @override
  String get remoteRelayNotChecked =>
      'Noch nicht geprüft. Aktualisieren Sie, um den Relay-Status zu prüfen.';

  @override
  String get remoteRelayUnconfigured =>
      'Relay ist für diesen Bereich nicht konfiguriert.';

  @override
  String get remoteRelayCheckFailed =>
      'Prüfung fehlgeschlagen. Aktualisieren Sie, um es erneut zu versuchen.';

  @override
  String billingRelayRemaining(String amount) {
    return 'Noch $amount GB';
  }

  @override
  String get homeSyncOfflineLocalEmpty =>
      'Die Synchronisierung ist derzeit nicht verfügbar. Ihre Bereichseinstellungen bleiben erhalten – Sie können eine lokale Videodatei öffnen und abspielen.';

  @override
  String get librarySearchNoResultsHint =>
      'Versuchen Sie einen anderen Suchbegriff oder löschen Sie die Suche, um Ihre Mediathek zu durchstöbern.';

  @override
  String get libraryBrowseAllMovies => 'Alle Filme';

  @override
  String get libraryBrowseAllShows => 'Alle Serien';

  @override
  String get libraryBrowseUnwatched => 'Nicht gesehen';

  @override
  String get libraryBrowseByGenre => 'Nach Genre';

  @override
  String get libraryBrowseByYear => 'Nach Jahr';

  @override
  String get libraryBrowseSearch => 'Suchen';

  @override
  String get libraryBrowseByScore => 'Nach Bewertung';

  @override
  String get libraryBrowseByAge => 'Nach Altersfreigabe';

  @override
  String get libraryBrowseAllAges => 'Alle Altersstufen';

  @override
  String get librarySearchClear => 'Suche löschen';

  @override
  String get detailPlayFromBeginning => 'Von Anfang an abspielen';

  @override
  String get extDownloadConfirmTitle => 'Download bestätigen';

  @override
  String get extDownloadTargetVideo => 'Zielvideo';

  @override
  String get extDownloadSummary => 'Zusammenfassung der Aufgabe';

  @override
  String get extDownloadSubmit => 'Download starten';

  @override
  String get extDownloadCreateFailed =>
      'Die Download-Aufgabe konnte nicht erstellt werden. Prüfen Sie die Einstellungen und versuchen Sie es erneut.';

  @override
  String get extStatusNeedsAuth => 'Autorisierung erforderlich';

  @override
  String get extStatusConnectFailed => 'Verbindung fehlgeschlagen';

  @override
  String get extStatusUnknown => 'Status unbekannt';

  @override
  String get aiToolsExpandDetails =>
      'Erweiterte Details zu KI-Werkzeugen anzeigen';

  @override
  String get aiToolsCollapseDetails =>
      'Erweiterte Details zu KI-Werkzeugen ausblenden';

  @override
  String detailViewAllSeasonEpisodes(String season, int count) {
    return 'Alle $count in $season anzeigen';
  }

  @override
  String get aiTestBeforeSaveHint =>
      'Sie können zuerst die Verbindung testen. Beim Testen wird nicht automatisch gespeichert – wählen Sie „Speichern“, um die Einstellungen zu übernehmen.';

  @override
  String get statusConnectionUnverified => 'Verbindung nicht geprüft';

  @override
  String get diagSourceNotVerified =>
      'Noch nicht geprüft · Zum Prüfen der Verbindung auf „Prüfen“ tippen';

  @override
  String get diagSourceNotVerifiedRemote =>
      'Noch nicht geprüft · Bei entfernten Quellen und Cloud-Quellen wird das Ergebnis beim nächsten Zugriff erfasst';

  @override
  String get diagSourceLastOk =>
      'Letzter Zugriff erfolgreich · In dieser Sitzung nicht erneut geprüft';

  @override
  String get diagSourceLastFailed =>
      'Letzte Verbindung fehlgeschlagen · Zum erneuten Prüfen auf „Prüfen“ tippen';

  @override
  String diagBatchVerifySummary(int healthy, int issues) {
    return 'Letzte Sammelprüfung: $healthy in Ordnung, $issues mit Problemen';
  }

  @override
  String get plPrefBack => 'Zurückspringen';

  @override
  String get plPrefForward => 'Vorspringen';

  @override
  String get plPrefDoubleTap => 'Doppeltippen links oder rechts';

  @override
  String get plPrefSameAsButtons => 'Wie die Tasten im Player';

  @override
  String get plPrefSwipe => 'Wischen auf dem Video';

  @override
  String get plPrefNormalizeLoudness => 'Automatischer Lautstärkeausgleich';

  @override
  String get plPrefNormalizeLoudnessHint =>
      'Gleicht die Lautheit unterstützter Tonspuren nach der Analyse an.';

  @override
  String get plVolumeLeveling => 'Lautstärkeausgleich';

  @override
  String get plVolumeLevelingStandard => 'Standard';

  @override
  String get plVolumeLevelingStrong => 'Stark';

  @override
  String get plVolumeLevelingHint =>
      'Hebt leise Dialoge an und dämpft plötzliche laute Effekte für nächtliches Schauen. Pausiert automatisch bei Musik und Audio-Passthrough.';

  @override
  String get plVolumeLevelingBypassed =>
      'Für Musik oder Audio-Passthrough pausiert.';

  @override
  String get plPrefSwipeHint =>
      'Seitlich zum Spulen, nach oben oder unten für Helligkeit und Lautstärke. Wenn aus, verwenden Sie die Zeitleiste und die Regler des Geräts.';

  @override
  String get plPrefBoost => 'Video gedrückt halten: schneller abspielen';

  @override
  String get plPrefBoostTv => 'OK gedrückt halten: schneller abspielen';

  @override
  String get plPrefBoostHint =>
      'Endet beim Loslassen. Die Tempo-Taste funktioniert weiterhin.';

  @override
  String get plPrefWindowControls => 'Steuerung im Fenster';

  @override
  String get plPrefFullscreenControls => 'Steuerung im Vollbild';

  @override
  String get plPrefControlsAnywhere => 'Bei jeder Mausbewegung';

  @override
  String get plPrefControlsEdge => 'Nur am oberen oder unteren Rand';

  @override
  String get plPrefCenterButtons => 'Wiedergabetasten in der Bildmitte';

  @override
  String get plPrefCenterButtonsHint =>
      'Wenn aus, sind Wiedergabe, Pause und Springen in der unteren Leiste.';

  @override
  String get plPrefEdgeProgress => 'Schmale Fortschrittslinie';

  @override
  String get plPrefEdgeProgressHint =>
      'Am unteren Bildrand, solange die Steuerung ausgeblendet ist.';

  @override
  String get plPrefClickPause => 'Klick auf das Video: Pause oder Wiedergabe';

  @override
  String get plPrefClickPauseHint =>
      'Wenn aus, blendet ein Klick die Steuerung ein oder aus.';

  @override
  String get plPrefDigitSeek => 'Mit Zifferntasten springen';

  @override
  String get plPrefDigitSeekHint => '0–9 springt zu 0 % – 90 % des Videos.';

  @override
  String get plPrefResumeRewind => 'Beim Fortsetzen zurückspringen';

  @override
  String get plPrefResumeRewindHint =>
      'Startet etwas vor der letzten Stelle, wenn ein Video aus dem Wiedergabeverlauf fortgesetzt wird. Gilt nicht nach einer Pause.';

  @override
  String get plPrefHideDelay => 'Steuerung ausblenden nach';

  @override
  String get plPrefTvDirect => 'Wiedergabe direkt steuern';

  @override
  String get plPrefTvDirectHint =>
      'Bei ausgeblendeter Steuerung springen Links und Rechts, OK pausiert oder spielt ab. Wenn aus, blenden diese Tasten zuerst die Steuerung ein.';

  @override
  String get plPrefTvFastJump => 'Schneller Sprung';

  @override
  String get plPrefTvFastJumpHint =>
      'Jeder Schritt bei gedrückter Links- oder Rechtstaste sowie die Spultasten der Fernbedienung.';

  @override
  String get plPrefResetMessage =>
      'Nur die Wiedergabesteuerung auf dieser Seite wird zurückgesetzt. Untertitel und andere Einstellungen bleiben unverändert.';

  @override
  String get plChapters => 'Kapitel';

  @override
  String plChapterNumber(int number) {
    return 'Kapitel $number';
  }

  @override
  String get plDiscTitles => 'Titel';

  @override
  String plDiscTitleNumber(int number) {
    return 'Titel $number';
  }

  @override
  String get plDiscMenu => 'Disc-Menü';

  @override
  String get plEnhancement => 'Bildverbesserung';

  @override
  String get plEnhancementStandard => 'Standard';

  @override
  String get plEnhancementMovie => 'Hochskalierung (Film)';

  @override
  String get plEnhancementAnime => 'Hochskalierung (Animation)';

  @override
  String get plEnhancementHint =>
      'Für SDR-Videos. Hochskalierung verbraucht mehr Akku. Läuft das Video nicht flüssig, wird ein leichterer Modus verwendet.';

  @override
  String get plEnhancementHintTv =>
      'Für SDR-Videos. Läuft das Video nicht flüssig, wird ein leichterer Modus verwendet.';

  @override
  String get plEnhancementOffNote => 'Originalbild';

  @override
  String get plEnhancementStandardNote => 'Schärferes Bild, weniger Farbstufen';

  @override
  String get plEnhancementMovieNote =>
      'Filme und Serien in niedriger Auflösung klarer';

  @override
  String get plEnhancementAnimeNote => 'Klarere Linien, ideal für Animation';

  @override
  String get plEnhancementInUse => 'In Verwendung';

  @override
  String get plEnhancementHdr =>
      'Dies ist ein HDR-Video, das Originalbild bleibt erhalten.';

  @override
  String plEnhancementTooSlow(String mode) {
    return '„$mode“ wird verwendet, weil das Video nicht flüssig lief. Zum Wiederholen erneut auswählen.';
  }

  @override
  String get plEnhancementTooSlowOff =>
      'Ausgeschaltet, weil das Video nicht flüssig lief. Zum Wiederholen erneut auswählen.';

  @override
  String plEnhancementLowered(String mode) {
    return 'Wiedergabe nicht flüssig. Bildverbesserung jetzt: „$mode“';
  }

  @override
  String get plEnhancementLoweredOff =>
      'Wiedergabe nicht flüssig. Bildverbesserung ausgeschaltet';

  @override
  String plEnhancementReduced(String chosen, String active) {
    return '$chosen, reduziert auf $active';
  }

  @override
  String get plEnhancementUnsupported => 'Für dieses Video nicht verfügbar';

  @override
  String get plEnhancementNoGpu => 'Benötigt Grafikbeschleunigung';

  @override
  String get plHighlights => 'HDR-Lichter';

  @override
  String get plHighlightsHint =>
      'Zeigt Lampen, Sonne und Reflexe in SDR-Videos heller. Bei hoher Bildschirmhelligkeit schwächer; verbraucht mehr Akku.';

  @override
  String get plSmoothMotion => 'Flüssige Bewegung';

  @override
  String get plSmoothMotionHint =>
      'Macht Bewegungen in Videos mit 24 und 30 Bildern/s flüssiger, aber nicht schärfer. Bei schneller Action sind Bildfehler möglich; höherer Stromverbrauch.';

  @override
  String get plSmoothMotionDownload => 'Modell für flüssige Bewegung laden?';

  @override
  String plSmoothMotionDownloadMessage(String size) {
    return '$size, einmaliger Download, danach offline verfügbar.';
  }

  @override
  String get plSmoothMotionDownloadConfirm => 'Laden und einschalten';

  @override
  String plSmoothMotionDownloading(String percent) {
    return 'Wird geladen: $percent %';
  }

  @override
  String get plSmoothMotionCancelHint => 'Zum Abbrechen des Downloads tippen.';

  @override
  String get plSmoothMotionStarting => 'Wird gestartet';

  @override
  String get plSmoothMotionNotNeeded => 'Für dieses Video nicht nötig';

  @override
  String get plSmoothMotionPaused => 'Pausiert bei schneller Wiedergabe';

  @override
  String get plSmoothMotionUnsupported => 'Für dieses Video nicht verfügbar';

  @override
  String get plSmoothMotionTooSlow => 'Pausiert: Gerät zu langsam';

  @override
  String get plSmoothMotionFailed => 'Start fehlgeschlagen';

  @override
  String get plSmoothMotionModel => 'Modell für flüssige Bewegung';

  @override
  String get plSmoothMotionModelRemove =>
      'Flüssige Bewegung wird ausgeschaltet. Beim erneuten Einschalten wird das Modell wieder geladen.';

  @override
  String get plDeinterlace => 'Deinterlacing';

  @override
  String get plDeinterlaceAuto => 'Automatisch';

  @override
  String get plPreviousChapter => 'Vorheriges Kapitel';

  @override
  String get plNextChapter => 'Nächstes Kapitel';

  @override
  String get plEpisodes => 'Folgen';

  @override
  String get plPreviousEpisode => 'Vorherige Folge';

  @override
  String get plNextEpisode => 'Nächste Folge';

  @override
  String get plListSearch => 'Suchen';

  @override
  String get plListNoMatch => 'Keine Treffer';

  @override
  String get plShortcutPercent => 'Zu 0 % – 90 % springen';

  @override
  String get plKeyHint =>
      'Befehl auswählen, dann die neue Taste drücken: ein Buchstabe oder Zeichen, allein oder mit Umschalt. Esc bricht ab. Tasten anderer Befehle sind nicht verfügbar.';

  @override
  String get plKeyPress => 'Taste drücken …';

  @override
  String plKeyTaken(String key, String command) {
    return '$key gehört zu „$command“. Die Taste wurde nicht geändert.';
  }

  @override
  String plKeyUnusable(String key) {
    return '$key kann hier nicht verwendet werden. Die Taste wurde nicht geändert.';
  }

  @override
  String get plKeyResetMessage =>
      'Alle Befehle des Players erhalten wieder ihre ursprünglichen Tasten. Andere Einstellungen bleiben unverändert.';

  @override
  String get onlineSubtitles => 'Online-Untertitel';

  @override
  String get openSubtitlesTitle => 'Online-Untertitel (OpenSubtitles)';

  @override
  String get openSubtitlesSummary =>
      'Untertitel auf OpenSubtitles.com suchen und herunterladen';

  @override
  String get openSubtitlesCloudHint =>
      'Ohne API-Schlüssel sofort einsatzbereit. Das geteilte kostenlose Download-Kontingent kann begrenzt sein.';

  @override
  String get openSubtitlesLocalHint =>
      'Eigenen OpenSubtitles.com-API-Schlüssel für die direkte Verbindung verwenden.';

  @override
  String get openSubtitlesApiKey => 'API-Schlüssel';

  @override
  String get openSubtitlesRequestKey => 'OpenSubtitles-API-Schlüssel erstellen';

  @override
  String get openSubtitlesRequestKeyHint =>
      'Auf opensubtitles.com anmelden, API Consumers öffnen und einen Consumer-Schlüssel erstellen.';

  @override
  String get openSubtitlesPasteKey => 'API-Schlüssel einfügen';

  @override
  String get openSubtitlesPasteKeyHint =>
      'Den Consumer-API-Schlüssel oben einfügen und auf „Prüfen und speichern“ tippen.';

  @override
  String get openSubtitlesForgetKey => 'Gespeicherten API-Schlüssel entfernen';

  @override
  String get openSubtitlesSearchHint => 'Untertitel nach Titel suchen';

  @override
  String get openSubtitlesAllLanguages => 'Alle';

  @override
  String get openSubtitlesEmpty => 'Keine passenden Untertitel gefunden.';

  @override
  String get errOpenSubtitlesKeyRequired =>
      'Bitte zuerst einen OpenSubtitles-API-Schlüssel eingeben.';

  @override
  String get errOpenSubtitlesAuth =>
      'OpenSubtitles hat diesen API-Schlüssel abgelehnt.';

  @override
  String get errOpenSubtitlesNotFound =>
      'Untertitel auf OpenSubtitles nicht gefunden.';

  @override
  String get errOpenSubtitlesQuotaExceeded =>
      'Tägliches Download-Limit von OpenSubtitles erreicht. Später erneut versuchen oder eigenen API-Schlüssel in den Einstellungen hinterlegen.';

  @override
  String get errOpenSubtitlesRateLimited =>
      'OpenSubtitles begrenzt derzeit die Anfragen. Bitte kurz warten.';

  @override
  String get errOpenSubtitlesUnavailable =>
      'OpenSubtitles ist vorübergehend nicht erreichbar.';

  @override
  String get sourceVoiceFill => 'Per Sprache ausfüllen';

  @override
  String get sourceVoiceFillHint =>
      'Adresse, Benutzername und Passwort sagen, dann vor dem Verbinden prüfen';

  @override
  String get sourceVoiceExample =>
      'Sagen Sie Typ, Adresse, Benutzername und Passwort, zum Beispiel: „Jellyfin, Adresse 192.168.1.10, Port 8096, Benutzername admin, Passwort a b c 1 2 3“.';

  @override
  String get sourceVoiceCloudNotice =>
      'Solche Angaben mischen Ziffern, Buchstaben und Symbole, deshalb erkennt sie ein Sprachmodell in der Cloud. Die Aufnahme beginnt, sobald Sie auf OK tippen, und geht über OpenPlayX zur Erkennung an Microsoft Azure; OpenPlayX speichert weder Aufnahme noch Ergebnis. Sie können das Passwort weglassen und nur den Rest sagen oder auf Abbrechen tippen und das Formular von Hand ausfüllen.';

  @override
  String get sourceVoiceConfirm => 'OK';

  @override
  String get sourceVoiceFinish => 'Fertig gesprochen';

  @override
  String get sourceVoiceSpellHint =>
      'Sagen Sie Benutzername und Passwort Zeichen für Zeichen, zum Beispiel „großes K, Raute, 3“.';

  @override
  String get sourceVoiceRecognizing => 'Wird erkannt …';

  @override
  String get sourceVoiceFilled =>
      'Nach dem Gehörten ausgefüllt. Prüfen Sie es vor dem Verbinden, vor allem Benutzername und Passwort.';

  @override
  String get sourceVoiceNothingHeard =>
      'Es war nichts zum Ausfüllen zu hören. Sagen Sie es noch einmal oder füllen Sie das Formular von Hand aus.';

  @override
  String get sourceVoiceUnavailable =>
      'Die Spracherkennung ist gerade nicht verfügbar. Versuchen Sie es später erneut oder füllen Sie das Formular von Hand aus.';

  @override
  String get sourceVoiceQuotaExceeded =>
      'Die Spracherkennungen für heute sind aufgebraucht. Versuchen Sie es morgen erneut oder füllen Sie das Formular von Hand aus.';

  @override
  String get sourceVoiceFailed =>
      'Die Erkennung war nicht erfolgreich. Prüfen Sie das Netzwerk und versuchen Sie es erneut, oder füllen Sie das Formular von Hand aus.';

  @override
  String get sourceVoiceChooseType =>
      'Ihre Angaben sind notiert. Wählen Sie einen Quellentyp, dann kommen sie in dessen Formular.';

  @override
  String get pluginMetadataBangumiSummary => 'Anime & Serien';

  @override
  String get plgBangumiInstance => 'Öffentliche Bangumi-API';

  @override
  String get catBangumiSummary =>
      'Anime- und Serien-Metadaten über Bangumi nachschlagen';

  @override
  String get catBangumiToggle =>
      'Integrierter öffentlicher Dienst; kein Zugriffstoken erforderlich. Für die automatische Suche gibt es noch keinen eigenen Schalter.';

  @override
  String get catBangumiData =>
      'Suchanfragen senden nur den erkannten Titel und das Jahr an Bangumi, niemals Dateiinhalte.';

  @override
  String get catBangumiCap => 'Metadaten nachschlagen';

  @override
  String get catBangumiCapDesc =>
      'Anime- und Folgen-Metadaten suchen und zuordnen; das Schreiben übernimmt die App';

  @override
  String get serverMetadataPriority => 'Medienserver-Details';

  @override
  String get serverMetadataPriorityDescription =>
      'Wählen Sie, ob Jellyfin, Emby und Plex zuerst Cover und Infos vom Server anzeigen.';

  @override
  String get serverMetadataPriorityServer => 'Server-Details bevorzugen';

  @override
  String get serverMetadataPriorityApp => 'Lokale Erkennung bevorzugen';

  @override
  String get serverMetadataFallback => 'Fehlende Details ergänzen';

  @override
  String get serverMetadataFallbackDescription =>
      'Fehlende Poster, Beschreibungen, Bewertungen oder Besetzung automatisch ergänzen.';

  @override
  String get scrapePolicySection => 'Abrufstrategie';

  @override
  String get scrapeStorageSection => 'Speicherverwaltung';

  @override
  String get autoFetchMediaInfo => 'Medieninfos automatisch abrufen';

  @override
  String get autoFetchMediaInfoDescription =>
      'Poster, Inhaltsangaben und Details für Filme und Serien automatisch abrufen.';

  @override
  String get serverMetadataFallbackPausedByGlobal =>
      'Bei globaler Deaktivierung erfolgt keine automatische Ergänzung.';

  @override
  String get autoFetchPausedTitle => 'Automatischer Abruf ist aus';

  @override
  String get autoFetchPausedDescription =>
      'Die automatische Zuordnung ist für alle Server und Dateiquellen pausiert. Vorhandene Daten, Serverinfos, manuelle Zuordnung und Wiedergabe bleiben unberührt.';

  @override
  String get autoMatchMedia => 'Medien automatisch zuordnen';

  @override
  String get autoMatchOffInSettings => 'In Einstellungen deaktiviert';

  @override
  String get autoMatchOffForServer => 'Für diesen Server deaktiviert';

  @override
  String get autoMatchOffStatus => 'Auto-Zuordnung aus';

  @override
  String get cloudPhoneSignIn => 'Mit dem Smartphone anmelden';

  @override
  String get cloudPhoneSignInHint => 'Zum Anmelden mit dem Smartphone scannen';

  @override
  String get cloudPhoneFooter =>
      'Dateien werden nur gelesen. Die Anmeldung wird nur für diesen Fernseher verschlüsselt und weder auf dem Smartphone noch im Bereich gespeichert.';

  @override
  String get cloudPhoneBadgeScan => 'Warten auf Scan';

  @override
  String get cloudPhoneBadgeSignIn => 'Warten auf Anmeldung';

  @override
  String get cloudPhoneBadgePreparing => 'Wird vorbereitet';

  @override
  String get cloudPhoneTitle => 'Anmeldung auf dem Smartphone abschließen';

  @override
  String get cloudPhoneStepOpen =>
      'Öffnen Sie in OpenPlayX auf dem Smartphone „Einstellungen“';

  @override
  String get cloudPhoneStepScan =>
      'Tippen Sie oben auf das Scan-Symbol und scannen Sie diesen QR-Code';

  @override
  String cloudPhoneStepSignIn(String service) {
    return 'Folgen Sie den Anweisungen zur Anmeldung bei $service';
  }

  @override
  String get cloudPhoneCodeHint =>
      'Oder tippen Sie auf der Scan-Seite auf „Kopplungscode eingeben“';

  @override
  String cloudPhoneExpiresIn(String remaining) {
    return 'QR-Code läuft in $remaining ab';
  }

  @override
  String get cloudPhoneConnected =>
      'Smartphone verbunden. Fahren Sie dort fort';

  @override
  String cloudPhoneConnectedHint(String service) {
    return 'Melden Sie sich nur bei $service an, wenn das Smartphone denselben Sicherheitscode zeigt. Danach geht es hier automatisch weiter.';
  }

  @override
  String get cloudPhonePreparing => 'QR-Code wird erstellt…';

  @override
  String get cloudPhonePreparingHint => 'Das dauert nur wenige Sekunden.';

  @override
  String get cloudPhoneSpaceTitle =>
      'Fernseher und Smartphone müssen zuerst im selben Bereich sein';

  @override
  String cloudPhoneSpaceHint(String service) {
    return 'Nach dem Beitritt geht es hier mit der Anmeldung bei $service weiter.';
  }

  @override
  String get cloudPhoneSpaceJoin => 'Dem Bereich des Smartphones beitreten';

  @override
  String get cloudPhoneSpaceFooter =>
      'Noch kein Bereich? Erstellen Sie auf dem Smartphone einen unter „Einstellungen → Teilen und Synchronisieren“. Keine E-Mail nötig.';

  @override
  String get cloudPhoneExpired => 'QR-Code abgelaufen';

  @override
  String get cloudPhoneExpiredHint =>
      'Zu Ihrer Sicherheit gilt der QR-Code nur 10 Minuten.';

  @override
  String get cloudPhoneRegenerate => 'Neuen QR-Code erstellen';

  @override
  String get cloudPhoneRejected => 'Anmeldung auf dem Smartphone abgelehnt';

  @override
  String get cloudPhoneRejectedHint =>
      'Falls das ein Versehen war, erstellen Sie einen neuen QR-Code und versuchen Sie es erneut.';

  @override
  String get cloudPhoneFailed => 'QR-Code kann gerade nicht erstellt werden';

  @override
  String get cloudPhoneFailedHint =>
      'Prüfen Sie die Netzwerkverbindung des Fernsehers und versuchen Sie es erneut.';

  @override
  String get cloudSourceSignInNeeded => 'Anmeldung nötig';

  @override
  String get cloudSourceSignInNeededHint =>
      'Aus Ihrem Bereich. Zum Ansehen auf diesem Fernseher anmelden';

  @override
  String get cloudSourceReauthorize => 'Neu autorisieren';

  @override
  String get cloudSourceReauthorizeHint =>
      'Die Autorisierung ist abgelaufen oder wurde widerrufen';

  @override
  String get tvSignInTitle => 'Cloudspeicher für den Fernseher anmelden';

  @override
  String get tvSignInScanHint =>
      'Richten Sie die Kamera auf den QR-Code. Wählen Sie am Fernseher Google Drive oder Dropbox und dann „Mit dem Smartphone anmelden“.';

  @override
  String get tvSignInEnterCode => 'Kopplungscode eingeben';

  @override
  String get tvSignInCodeHelp =>
      'Geben Sie den 10-stelligen Code vom Fernseher ein. Groß- und Kleinschreibung ist egal.';

  @override
  String get tvSignInCodeNext => 'Weiter: Angaben prüfen';

  @override
  String get tvSignInCodeInvalid =>
      'Der Code ist falsch oder abgelaufen. Vergleichen Sie ihn mit dem Fernseher oder erstellen Sie dort einen neuen.';

  @override
  String tvSignInBrand(String brand) {
    return '$brand-Fernseher';
  }

  @override
  String get tvSignInSameSpace => 'Im selben Bereich wie dieses Gerät';

  @override
  String get tvSignInDrive => 'Cloudspeicher';

  @override
  String get tvSignInSafety => 'Sicherheitscode';

  @override
  String tvSignInSafetyHint(String code) {
    return 'Fahren Sie nur fort, wenn der Fernseher auch $code zeigt. Lehnen Sie sonst ab.';
  }

  @override
  String get tvSignInOnlyTv => 'Nur für diesen Fernseher';

  @override
  String tvSignInOnlyTvHint(String name) {
    return 'Die Anmeldung geht verschlüsselt an $name. Weder dieses Gerät noch der Bereich speichert sie.';
  }

  @override
  String get tvSignInReadOnly => 'Nur Lesezugriff';

  @override
  String get tvSignInReadOnlyHint =>
      'OpenPlayX ändert oder löscht nichts im Cloudspeicher.';

  @override
  String tvSignInAction(String service) {
    return 'Bei $service anmelden';
  }

  @override
  String tvSignInDelivering(String name) {
    return 'Übergabe an $name…';
  }

  @override
  String get tvSignInDeliveringHint => 'Lassen Sie OpenPlayX geöffnet.';

  @override
  String tvSignInDone(String name, String service) {
    return '$name ist bei $service angemeldet';
  }

  @override
  String get tvSignInDoneHint =>
      'Wählen Sie jetzt am Fernseher den gewünschten Ordner.';

  @override
  String get tvSignInFinish => 'Fertig';

  @override
  String get tvSignInOtherSpace =>
      'Dieses Gerät und der Fernseher sind nicht im selben Bereich';

  @override
  String get tvSignInOtherSpaceHint =>
      'Scannen Sie mit einem Smartphone aus dem Bereich des Fernsehers oder treten Sie diesem Bereich zuerst bei.';

  @override
  String get tvSignInOpenSpace => 'Teilen und Synchronisieren öffnen';

  @override
  String tvSignInUnfinished(String service) {
    return 'Anmeldung bei $service nicht abgeschlossen';
  }

  @override
  String get tvSignInUnfinishedHint =>
      'Der Fernseher wartet noch. Versuchen Sie es erneut.';

  @override
  String get tvSignInAgain => 'Erneut anmelden';

  @override
  String get tvSignInExpired => 'Der QR-Code auf dem Fernseher ist abgelaufen';

  @override
  String get tvSignInExpiredHint =>
      'Wählen Sie am Fernseher „Neuen QR-Code erstellen“ und scannen Sie erneut.';

  @override
  String get tvSignInRescan => 'Erneut scannen';

  @override
  String get tvSignInOtherAccount =>
      'Sie haben sich mit einem anderen Konto angemeldet';

  @override
  String tvSignInOtherAccountHint(String current, String previous) {
    return 'Der Fernseher nutzte $previous, jetzt ist es $current. Mit dem neuen Konto müssen Sie den Ordner am Fernseher neu wählen.';
  }

  @override
  String get tvSignInKeepAccount => 'Bisheriges Konto verwenden';

  @override
  String get tvSignInUseAccount => 'Neues Konto verwenden';

  @override
  String tvSignInUndelivered(String name) {
    return 'Übergabe an $name fehlgeschlagen';
  }

  @override
  String get tvSignInUndeliveredHint =>
      'Prüfen Sie das Netzwerk dieses Geräts und des Fernsehers. Beim Wiederholen ist keine neue Anmeldung nötig.';

  @override
  String get tvSignInLookupFailed =>
      'Der Fernseher ist gerade nicht erreichbar';

  @override
  String get tvSignInLookupFailedHint =>
      'Prüfen Sie die Netzwerkverbindung dieses Geräts und versuchen Sie es erneut.';

  @override
  String get recordDelete => 'Wiedergabeverlauf löschen';

  @override
  String get recordDeleteSeries => 'Wiedergabeverlauf der ganzen Serie löschen';

  @override
  String recordDeleteTitle(String title) {
    return 'Wiedergabeverlauf von „$title“ löschen?';
  }

  @override
  String get recordDeleteBody =>
      'Fortschritt und Gesehen-Markierung werden gelöscht. Beim nächsten Mal beginnt die Wiedergabe von vorn. Das lässt sich nicht rückgängig machen.';

  @override
  String recordDeleteSeriesBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Fortschritt und Gesehen-Markierungen von $count Folgen werden gelöscht. Das lässt sich nicht rückgängig machen.',
      one: 'Fortschritt und Gesehen-Markierung von 1 Folge werden gelöscht. Das lässt sich nicht rückgängig machen.',
    );
    return '$_temp0';
  }

  @override
  String recordReachAll(String servers) {
    return 'Wird auch auf anderen Geräten derselben Wiedergabegruppe und auf $servers gelöscht. Videodateien bleiben erhalten.';
  }

  @override
  String get recordReachDevices =>
      'Wird auch auf anderen Geräten derselben Wiedergabegruppe gelöscht. Videodateien bleiben erhalten.';

  @override
  String recordReachServers(String servers) {
    return 'Wird auch auf $servers gelöscht. Videodateien bleiben erhalten.';
  }

  @override
  String get recordReachLocal => 'Videodateien bleiben erhalten.';

  @override
  String get recordStartsOver => 'Beginnt beim nächsten Mal von vorn.';

  @override
  String recordDeleted(String title) {
    return 'Wiedergabeverlauf von „$title“ gelöscht';
  }

  @override
  String get recordDeleteFailed =>
      'Löschen nicht möglich. Der Wiedergabeverlauf ist unverändert.';

  @override
  String get recordUndo => 'Rückgängig';

  @override
  String get recordUndoTooLate => 'Rückgängig machen ist nicht mehr möglich';

  @override
  String recordPosition(String time) {
    return 'Gesehen bis $time';
  }

  @override
  String get recordLastWatched => 'Zuletzt gesehen';

  @override
  String get recordHistory => 'Frühere Wiedergaben';

  @override
  String get recordStarted => 'Angefangen';

  @override
  String recordTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Titel',
      one: '1 Titel',
    );
    return '$_temp0';
  }

  @override
  String get recordClearAlso => 'Wird ebenfalls gelöscht';

  @override
  String recordClearGroup(String name) {
    return 'Wiedergabegruppe „$name“';
  }

  @override
  String recordClearDevices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Geräte teilen diesen Wiedergabeverlauf',
      one: '1 Gerät nutzt diesen Wiedergabeverlauf',
    );
    return '$_temp0';
  }

  @override
  String get recordClearServers =>
      'Passende Titel gelten als ungesehen und verlieren ihren Fortschritt';

  @override
  String recordClearWaiting(String servers) {
    return '$servers ist gerade nicht erreichbar. Das Löschen geht weiter, sobald die Verbindung steht.';
  }

  @override
  String get recordClearAll => 'Gesamten Wiedergabeverlauf löschen';

  @override
  String get recordClearAllAction => 'Alles löschen';

  @override
  String recordClearBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Fortschritt, Gesehen-Markierungen und frühere Wiedergaben von $count Titeln werden gelöscht. Das lässt sich nicht rückgängig machen.',
      one: 'Fortschritt, Gesehen-Markierung und frühere Wiedergaben von 1 Titel werden gelöscht. Das lässt sich nicht rückgängig machen.',
    );
    return '$_temp0';
  }

  @override
  String get recordClearing => 'Wird gelöscht …';

  @override
  String get recordCleared => 'Gesamter Wiedergabeverlauf gelöscht';

  @override
  String get recordClearFailed =>
      'Löschen nicht möglich. Der Wiedergabeverlauf ist unverändert.';

  @override
  String get recordClearNote =>
      'Löscht nur Fortschritt, Gesehen-Markierungen und frühere Wiedergaben. Videodateien, Quellen und Medieninfos bleiben erhalten.';

  @override
  String get recordMoreHint => 'OK gedrückt halten für mehr';

  @override
  String get recordClearAllTitle => 'Gesamten Wiedergabeverlauf löschen?';
}
