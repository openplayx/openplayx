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
  String get pluginPresetBadge => 'Voreinstellung';

  @override
  String get pluginLocalBadge => 'Lokal';

  @override
  String get pluginCustomBadge => 'Benutzerdefiniert';

  @override
  String get pluginSubtitleRecognition => 'Untertitel automatisch erstellen';

  @override
  String get pluginMetadataLookup => 'Metadaten und Mediensuche';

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
  String get pluginAiAndVoiceSummary => 'Sprachmodell und Sprachingabe';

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
  String get pluginSourcesSummary => 'Verwaltung bestehender Medienquellen';

  @override
  String get pluginMediaProcessingSummary => 'FFmpeg · Auf dem Gerät';

  @override
  String get pluginLanguageModelSection => 'Sprachmodell';

  @override
  String get pluginVoiceInputSection => 'Spracheingabe';

  @override
  String get pluginCurrentSelection => 'Aktuelle Auswahl';

  @override
  String get pluginModelPlatformSummary =>
      'OpenPlayX stellt das Modell ohne Einrichtung bereit.';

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
  String get pluginMcpManualSummary => 'Geben Sie die Service-Adresse ein';

  @override
  String get pluginMcpConnectorTitle => 'Heim-Connector';

  @override
  String get pluginMcpConnectorSummary =>
      'Einen veröffentlichten MCP-Dienst auswählen';

  @override
  String get pluginMcpConnectionFooter =>
      'Der Service muss von diesem Gerät aus erreichbar sein.';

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
      'Audioaufnahmen werden an den eingerichteten Dienst gesendet. Der API-Schlüssel bleibt auf diesem Gerät gespeichert.';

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
      'Jetzt anwenden und beim Launch wiederherstellen';

  @override
  String get language => 'Sprache';

  @override
  String get preferenceSaveFailed => 'Präferenzen nicht speichern können';

  @override
  String get preferenceSaveRetry =>
      'Überprüfen Sie die Verbindung oder lösen Sie den Konflikt in Konto-Synchronisierung, und führen Sie dann erneut vor.';

  @override
  String get manage => 'Verwalten';

  @override
  String get about => 'Über OpenPlayX';

  @override
  String get aboutDescription =>
      'Ihre Mediathek.\nAuf anderen Geräten weiterschauen.';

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
      'Holen Sie sich dort, wo Sie aufgehört haben, oder erkunden Sie Ihre Bibliothek.';

  @override
  String get welcomeStartDescription => 'Wählen Sie, wie Sie beginnen.';

  @override
  String get welcomeAccount => 'Anmelden oder ein Konto erstellen';

  @override
  String get welcomeEmail => 'Mit E-Mail fortfahren';

  @override
  String get welcomeJoinHint =>
      'Bitten Sie einen Space-Administrator, Ihren QR-Code zu scannen und dieses Gerät zu genehmigen.';

  @override
  String get welcomeShowQr => 'QR-Code anzeigen';

  @override
  String get welcomeSkip => 'Jetzt überspringen';

  @override
  String get welcomeBack => 'Zurück zur Startseite der Einrichtung';

  @override
  String get welcomeSyncRecoveryHint =>
      'Dieses Gerät ist immer noch mit dem Raum verbunden. Sie können die Synchronisierung erneut durchführen oder die Verbindung trennen, um eine andere Möglichkeit zu wählen, um zu starten.';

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
      'Noch keine Wiedergabeverlauf. Wählen Sie ein Video aus Ihrer Bibliothek oder Quellen.';

  @override
  String get rewatch => 'Beendet · Wieder spielen';

  @override
  String get libraryOpenFailed =>
      'Kann die Bibliothek nicht öffnen.Versuchen Sie es noch einmal.';

  @override
  String get platformUnsupported =>
      'Auf dieser Plattform ist keine Wiedergabe möglich.';

  @override
  String get historyUnavailable =>
      'Die Datei aus dieser Wiedergabeaufzeichnung ist nicht verfügbar.';

  @override
  String get fileUnavailable => 'Datei nicht verfügbar';

  @override
  String get historyOpenFailed =>
      'Kann dieses Element nicht wiedergeben. Überprüfen Sie die Datei und ihre Quelle.';

  @override
  String get libraryLoadFailed =>
      'Kann die Bibliothek nicht öffnen.Gehen Sie zurück und versuchen Sie es erneut.';

  @override
  String get createLibrary => 'Mediathek erstellen';

  @override
  String get contentType => 'Inhaltstyp';

  @override
  String get mixed => 'Mischung';

  @override
  String get movie => 'Filme';

  @override
  String get series => 'Serie zu';

  @override
  String get homeVideos => 'Videos auf der Startseite';

  @override
  String get audio => 'Audio';

  @override
  String get chooseScopeSource => 'Wählen Sie eine Quelle zum Scannen aus';

  @override
  String get addEnabledSource =>
      'Zuerst eine Quelle hinzufügen und aktivieren.';

  @override
  String get bindFailed =>
      'Könnte die Quelle nicht hinzufügen. Überprüfen Sie die Verbindung und rethry.';

  @override
  String get scanFailedRetained =>
      'Das Scan scheiterte. Die zuvor indizierten Medien bleiben in der Bibliothek. Versuchen Sie es erneut.';

  @override
  String get localUnavailable => 'Lokale Datei nicht verfügbar';

  @override
  String get watchedSuffix => ' · abgeschlossen';

  @override
  String get missingOnScan => 'Last Scan konnte diese Datei nicht finden';

  @override
  String get verifyOnPlay =>
      'Dateiverfügbarkeit wird bei der Wiedergabe geprüft';

  @override
  String get chooseVersion =>
      'Wählen Sie eine Version. Die Wiedergabeposition wird für jede Version separat gespeichert.';

  @override
  String get season => 'Die Saison';

  @override
  String get episode => 'Episoden';

  @override
  String get media => 'Medien';

  @override
  String get previousPage => 'Vorheriger';

  @override
  String get nextPage => 'Nächster';

  @override
  String get versionOpenFailed =>
      'Diese Version konnte nicht geöffnet werden. Überprüfen Sie die Quelle oder wählen Sie eine andere.';

  @override
  String get addToLibrary => 'Hinzufügen in eine andere Bibliothek';

  @override
  String get chooseLibrary => 'Bibliothek auswählen';

  @override
  String get correctTitle => 'Edit Titel';

  @override
  String get continueIncludingHistory =>
      'Weiterlesen (einschließlich Elemente außerhalb Ihrer Bibliothek)';

  @override
  String get allLibraries => 'Alle Bibliotheken';

  @override
  String get renameLibrary => 'Rename Bibliothek';

  @override
  String get addSourceScope => 'Quellbereich hinzufügen';

  @override
  String get deleteLibrary => 'Bibliothek löschen';

  @override
  String get deleteLibraryConfirm => 'Diese Bibliothek löschen?';

  @override
  String get deleteLibraryDescription =>
      'Dadurch wird die Bibliothek entfernt. Ihre Medien, Originaldateien und Favoriten bleiben.';

  @override
  String get searchLibrary => 'Mediathek durchsuchen';

  @override
  String get allSources => 'Alle Quellen';

  @override
  String get allTypes => 'Alle Typen';

  @override
  String get video => 'Video zu';

  @override
  String get allWatchStates => 'Alle Staaten beobachten';

  @override
  String get watched => 'abgeschlossen';

  @override
  String get unwatched => 'Unvollendet';

  @override
  String get restoreIgnored =>
      'Wiederherstellen ignorierter Elemente beim nächsten Scannen';

  @override
  String get sourceNeedsSetup => 'Quelle muss eingerichtet werden';

  @override
  String get rescan => 'Rettung';

  @override
  String get removeBinding => 'Entfernen der Datei Quelle';

  @override
  String get removeBindingConfirm => 'Entfernen Sie diese Datei Quelle?';

  @override
  String get createFirstLibrary => 'Erstellen Sie Ihre erste Bibliothek';

  @override
  String get noMatchingMedia => 'Keine Medienkompatibilität';

  @override
  String get libraryEmpty =>
      'Noch keine Medien. Wählen Sie, wo Sie scannen oder erneut scannen möchten.';

  @override
  String get browseFailed =>
      'Kann nicht durchsuchen. Überprüfen Sie die Quelle und retry.';

  @override
  String get scopeDescription =>
      'Wählen Sie einen Ordner oder eine Servermediathek aus, auf die Sie zugreifen können. Der Scan fügt Medien zur Mediathek hinzu, ohne sie herunterzuladen.';

  @override
  String get parent => 'Elternfolier';

  @override
  String get loadMore => 'Laden Sie mehr';

  @override
  String get rootFolder => 'Root Folder';

  @override
  String get confirmScanScope => 'Scannen Sie diesen Bereich';

  @override
  String get chooseScanScope => 'Wählen Sie Scan Scope';

  @override
  String get defaultDescription =>
      'Die Standardeinstellungen gelten, wenn keine Quelle ausgewählt wird. Bestehende Ressourcen behalten ihre ursprüngliche Quelle und ihr Konto.';

  @override
  String get defaultBrowse => 'Standardquelle zum Durchsuchen';

  @override
  String get defaultResolve => 'Standardquelle zum Auflösen';

  @override
  String get localFolder => 'Lokale Folien';

  @override
  String get pickFolderFailed =>
      'Ich konnte keinen Ordner auswählen.Versuchen Sie es noch einmal.';

  @override
  String get openBrowserFailed =>
      'Kann den Browser nicht öffnen. Verwenden Sie den Login-Link, um es wieder zu starten.';

  @override
  String get noPlexServers => 'Keine zugänglichen Server in diesem Plex-Konto.';

  @override
  String get plexSignInFailed =>
      'Plex Sign-in fehlgeschlagen. Versuchen Sie es erneut.';

  @override
  String get enterToken =>
      'Geben Sie einen Access Token ein, um sich zu verbinden.';

  @override
  String get signInPlexFirst =>
      'Melden Sie sich bei Plex an und wählen Sie zuerst einen Server aus.';

  @override
  String get connectionFormFailed =>
      'Die Verbindung scheiterte. Überprüfen Sie die Adresse und die Anmeldeinformationen.';

  @override
  String get hidePassword => 'Passwort verstecken';

  @override
  String get showPassword => 'Passwort zeigen';

  @override
  String get copyPassword => 'Kopieren Sie Passwort';

  @override
  String get passwordCopied => 'Passwort kopiert';

  @override
  String get address => 'Adresse zu';

  @override
  String get addressHint => '192.168.1.10 oder https://media.example.com';

  @override
  String get username => 'Benutzername';

  @override
  String get guestHelp =>
      'Benutzername und Passwort für den Gastzugriff leer lassen.';

  @override
  String get password => 'Das Passwort';

  @override
  String get keepCredentials =>
      'Bleiben Sie leer, um das aktuelle Sign-in zu behalten.';

  @override
  String get advanced => 'fortgeschritten';

  @override
  String get port => 'Port ist';

  @override
  String get optionalPath => 'Der Weg (optional)';

  @override
  String get smbPathHint => 'Teilen / Video Folder';

  @override
  String get serverPathHint =>
      'Zum Beispiel jellyfin; andernfalls blank lassen.';

  @override
  String get scanExtensions => 'Datei-Erweiterungen zum Scannen';

  @override
  String get scanExtensionsHelp =>
      'Wählen Sie aus, welche Dateiendungen Sie scannen möchten.Versteckte Dateien werden übersprungen.';

  @override
  String get scanExtensionsAllFiles =>
      'Wenn keine ausgewählt wird, werden Dateien unabhängig von der Erweiterung gescannt.';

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
  String get scanExtensionsSelectAll => 'Wählen Sie alle';

  @override
  String get scanExtensionsSelectNone => 'klar';

  @override
  String get scanExtensionsAddHint => 'E.G. Die ISO';

  @override
  String get scanExtensionsInvalid =>
      'Verwenden Sie Buchstaben, Ziffern - und + nur, beginnend mit einem Buchstaben oder einer Ziffer, bis zu 16 Zeichen.';

  @override
  String scanExtensionsRemove(String extension) {
    return 'Entfernung $extension';
  }

  @override
  String get scanExtensionsRestoreDefaults => 'Standardwerte wiederherstellen';

  @override
  String get optionalDomain => 'Die Arbeitsgruppe (optional)';

  @override
  String get waitingPlex => 'Warten auf die Plex Genehmigung ...';

  @override
  String get signInPlex => 'Anschreiben in Plex';

  @override
  String get signInPlexAgain => 'Plex erneut anmelden';

  @override
  String get plexBrowserHelp =>
      'Melden Sie sich in Ihrem Browser bei Plex an und wählen Sie dann einen Server aus.';

  @override
  String get reopenSignIn => 'Wiedereröffnung der Sign-in Seite';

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
  String get accessToken => 'Zugang Token';

  @override
  String get addSource => 'Medienquelle hinzufügen';

  @override
  String get editSource => 'Edit Media Quelle';

  @override
  String get type => 'Typ Typ';

  @override
  String get optionalName => 'Name (optional zu wählen)';

  @override
  String get chooseFolder => 'Ordner auswählen';

  @override
  String get folderAccessHelp =>
      'Wählen Sie einen Ordner, auf den diese App zugreifen darf.';

  @override
  String get loadSourcesFailed =>
      'Kann keine Quellen laden. versuchen Sie es erneut.';

  @override
  String get filePlayFailed => 'Ich konnte diese Datei nicht spielen.';

  @override
  String get backToParent => 'Zurück zu Elternfolder';

  @override
  String get disableSourceConfirm => 'Medienquellen deaktivieren?';

  @override
  String get disable => 'Behinderte';

  @override
  String get toggleSourceFailed =>
      'Kann den Quellstatus nicht ändern.Versuchen Sie es erneut.';

  @override
  String get connectionFailed => 'Verbindung fehlgeschlagen.';

  @override
  String get deleteSourceFailed =>
      'Kann die Quelle nicht löschen.Versuchen Sie es erneut.';

  @override
  String get folderEmpty => 'Keine Browsable Media in diesem Ordner.';

  @override
  String get addSourceShort => 'Quelle hinzufügen';

  @override
  String get playerClosed => 'Der Spieler ist geschlossen';

  @override
  String get historySaveFailed =>
      'Der Wiedergabeverlauf konnte nicht gespeichert werden. Die Wiedergabe kann fortgesetzt werden.';

  @override
  String get adjustFailed =>
      'Anpassung fehlgeschlagen. versuchen Sie es erneut.';

  @override
  String get audioTrack => 'Audiospur';

  @override
  String get noAudioTracks => 'Keine Audiospuren verfügbar';

  @override
  String get subtitleTrack => 'Untertitel';

  @override
  String get noSubtitleTracks => 'Keine ausgewählten Untertitel';

  @override
  String get subtitleOff => 'Untertitel aus';

  @override
  String numberedSubtitleTrack(int id) {
    return 'Untertitel $id';
  }

  @override
  String get playbackCommandFailed =>
      'Kann das nicht spielen. versuchen Sie es wieder zu öffnen.';

  @override
  String get openFileFailed =>
      'Kann die Datei nicht öffnen. Wählen Sie erneut aus.';

  @override
  String get stopPlaybackFailed =>
      'Kann nicht aufhören zu spielen. versuchen Sie wieder zu gehen.';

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
  String get lockControls => 'Lock Kontrolle';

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
  String get unlockControls => 'Unlock der Kontrollen';

  @override
  String get saving => 'Wird gespeichert…';

  @override
  String get loading => 'Wird geladen…';

  @override
  String watchProgress(int position, int duration) {
    return 'Geschaffene $position / $duration min';
  }

  @override
  String metadataProgressLabel(int done, int total) {
    return 'Medieninformationen finden $done/$total';
  }

  @override
  String watchedMinutes(int minutes) {
    return ' · $minutes Min. angesehen';
  }

  @override
  String localResource(String progress) {
    return 'Lokale Datei (Zugriff überprüft auf Wiedergabe)$progress';
  }

  @override
  String setupResource(String progress) {
    return 'Konfigurieren oder Aktivieren der Quelle$progress';
  }

  @override
  String removeBindingDescription(int count) {
    return 'Diese Quelle verknüpft $count Elemente. Beim Entfernen werden Dateieinträge, Wiedergabefortschritt und Medieninformationen zu Elementen gelöscht, die nur hier vorhanden sind. Die Originaldateien bleiben erhalten.';
  }

  @override
  String disableSourceDescription(int playing, int running) {
    return '$playing spielt, $running Anfragen laufen. Wiedergabe kann beendet werden. Diese Quelle stoppt die Annahme neuer Anfragen. Einstellungen, Favoriten und erzeugte Dateien werden beibehalten.';
  }

  @override
  String deleteSourceDescription(int fileSources, int playing, int running) {
    return 'Die Verbindungseinstellungen, Anmeldedaten und $fileSources Dateiquellen mit Dateieinträgen, Wiedergabefortschritt und Medieninformationen werden gelöscht. Die Originaldateien bleiben erhalten. Aktive Wiedergaben ($playing) und laufende Anfragen ($running) können abgeschlossen werden.';
  }

  @override
  String deleteNamedSource(String name) {
    return 'Siehe $name?';
  }

  @override
  String numberedAudioTrack(int id) {
    return 'Audio-Track $id';
  }

  @override
  String remainingTime(String time) {
    return '$time übriggeblieben';
  }

  @override
  String readSpeed(String speed) {
    return '$speed MB/s';
  }

  @override
  String get plRemoteBadge => 'Remotezugriff';

  @override
  String get plRemoteBadgeTip =>
      'Streaming über Remote Access. Nutzt den Serververkehr.';

  @override
  String get notVerified => 'noch nicht überprüft';

  @override
  String get disabled => 'Behinderten';

  @override
  String get pendingApply => 'warten';

  @override
  String get applied => 'angewandt';

  @override
  String get applyFailed => 'konnte nicht angewendet werden';

  @override
  String get credentialsMissing => 'Sign-in erforderlich';

  @override
  String get credentialsReady => 'Zugangsdaten gespeichert';

  @override
  String get localSource => 'Lokale Folien';

  @override
  String get credentialsUnknown => 'Credential Status unbekannt';

  @override
  String get screenOrientation => 'Bildschirmorientierung';

  @override
  String get orientationSystem => 'Folgen Sie System';

  @override
  String get orientationPortrait => 'Porträt';

  @override
  String get orientationLandscape => 'Landschaft';

  @override
  String get videoRotation => 'Video Rotation';

  @override
  String get rotationOriginal => 'Originelle Ausgabe (0°)';

  @override
  String get sourceReady => 'Bereit';

  @override
  String get sourceConnectionFailed => 'Verbindung fehlgeschlagen';

  @override
  String get sourceInitialized => 'Bereit zum Testen der Verbindung';

  @override
  String get sourceSaved => 'Gespeichert · noch nicht geprüft';

  @override
  String get credentialsNotRequired => 'Keine Credentials erforderlich';

  @override
  String get credentialsUnverified =>
      'Credentials gespeichert · Nicht überprüft';

  @override
  String get credentialsExpiring => 'Token läuft innerhalb von 7 Tagen aus';

  @override
  String get credentialsExpired => 'Token abgelaufen';

  @override
  String get credentialsRejected =>
      'Authentifizierung fehlgeschlagen · Zugangsdaten aktualisieren';

  @override
  String get credentialsVerified => 'Verbindung überprüft';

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
    return '$n Media-Dateien gefunden';
  }

  @override
  String get detailOverview => 'Übersicht';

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
  String get detailNoEpisodes => 'Noch keine Episoden.';

  @override
  String get detailExtras => 'Extras zu';

  @override
  String get metadata => 'Metadaten';

  @override
  String get metadataIdentify => 'Identifizieren oder neu zuordnen';

  @override
  String get metadataImport =>
      'Importieren NFO und Kunstwerke aus diesem Ordner';

  @override
  String get metadataRefresh => 'Zugeordnete Metadaten aktualisieren';

  @override
  String get metadataSource => 'Feldquellen';

  @override
  String get metadataFilename => 'Dateiname';

  @override
  String get metadataQuery => 'Titel oder Name';

  @override
  String get metadataYear => 'Jahr (optional )';

  @override
  String get metadataProviderId => 'TMDB-ID (optional)';

  @override
  String get metadataLanguage => 'Metadaten Sprache';

  @override
  String get metadataToken => 'TMDB-Lesezugriffstoken';

  @override
  String get metadataConfigure => 'Konfiguration TMDB';

  @override
  String get metadataPrivacy =>
      'Nur Titel, Jahre, IDs und Sprache werden an TMDB gesendet.';

  @override
  String get metadataSaved => 'TMDB Konfiguration gespeichert';

  @override
  String get metadataCandidates => 'Wählen Sie eine Arbeit';

  @override
  String get metadataChooseChildren =>
      'Wählen Sie eine Saison und eine Episode';

  @override
  String get metadataConfirm => 'Bestätigen Sie dieses Spiel';

  @override
  String get metadataKeepLocks =>
      'Gesperrte Angaben, Bilder, Wiedergabefortschritt und Medienversionen bleiben erhalten.';

  @override
  String get metadataOverview => 'Übersicht';

  @override
  String get metadataOriginalTitle => 'Originaltitel';

  @override
  String get metadataGenres => 'Genre';

  @override
  String get metadataEdit => 'Angaben bearbeiten und sperren';

  @override
  String get metadataRestore => 'Verwenden Sie den automatischen Wert';

  @override
  String get metadataArtwork => 'Wählen Sie Kunstwerk';

  @override
  String get metadataArtworkLocked => 'Kunstwerk geschlossen';

  @override
  String get metadataReset => 'Match wieder aufstellen';

  @override
  String get metadataResetDescription =>
      'Importierte Angaben und ihre Zuordnung werden entfernt. Ihre Änderungen, gesperrte Bilder und Wiedergabedaten bleiben erhalten.';

  @override
  String get metadataClearCache => 'Klarer Kunstwerk Cache';

  @override
  String get metadataBatch => 'Importieren von Bibliotheksmetadaten';

  @override
  String get metadataBatchDone =>
      'Bibliotheksmetadatenimport abgeschlossen. Siehe jedes Element für den Status.';

  @override
  String get metadataUnmatched => 'Keine passenden Metadaten gefunden';

  @override
  String get metadataAwaiting => 'Wählen Sie ein Spiel';

  @override
  String get metadataCompleted => 'Metadaten gespeichert';

  @override
  String get metadataCancelled =>
      'gelöscht oder unterbrochen; gespeicherte Informationen werden beibehalten';

  @override
  String get metadataBusy => 'Mit Blick auf die Metadaten...';

  @override
  String get metadataNotStarted => 'nicht identifiziert';

  @override
  String get metadataFailed =>
      'Metadaten konnten nicht gelesen werden. Bestehende Medien bleiben verfügbar.';

  @override
  String get metadataConflict =>
      'Mediendetails weisen auf verschiedene Titel hin. Wählen Sie das richtige Match.';

  @override
  String get metadataStale =>
      'Die Informationen haben sich während des Suchvorgangs geändert. Suchen Sie erneut.';

  @override
  String get metadataAuth =>
      'Richten Sie ein gültiges TMDB-Lesezugriffstoken ein.';

  @override
  String get metadataOffline =>
      'Netzwerk-Anfrage fehlgeschlagen. Bitte wiederholen, wenn Sie verbunden sind.';

  @override
  String get metadataPermission =>
      'Die Quelle erlaubt nicht, diesen Anhang zu lesen.';

  @override
  String get metadataRateLimited =>
      'Zu viele TMDB Anfragen. versuchen Sie es später noch einmal.';

  @override
  String get metadataMissingSource => 'Quelldatei fehlt';

  @override
  String get metadataForgetToken => 'Entfernen Sie TMDB Token';

  @override
  String get metadataTokenSaved => 'TMDB Token auf diesem Gerät gespeichert.';

  @override
  String get metadataTokenMissing => 'Nr. TMDB Token konfiguriert.';

  @override
  String get metadataTokenStatusSaved => 'Gespeichert';

  @override
  String get metadataTokenStatusMissing => 'nicht festgelegt';

  @override
  String get metadataSearch => 'Suche TMDB';

  @override
  String get aiAssistant => 'Assistent';

  @override
  String get aiPrivacyNotice =>
      'Ihre Nachrichten, der ausgewählte Kontext und die Werkzeugergebnisse gehen an den Modellanbieter, den Sie eingerichtet haben.';

  @override
  String get aiWelcome =>
      'Bitten Sie mich, Medien zu finden, weiterzusehen oder das Wiedergeben zu steuern.';

  @override
  String get aiYou => 'Du bist';

  @override
  String get aiToolResult => 'Tool Ergebnis';

  @override
  String get aiConfirmAction => 'Bestätigen Sie diese Änderung';

  @override
  String get aiApprove => 'genehmigen';

  @override
  String get aiInputHint => 'Was möchtest du gerne beobachten?';

  @override
  String get aiStop => 'Hören Sie auf zu generieren';

  @override
  String get aiSend => 'Senden Sie';

  @override
  String get aiToolFailed => 'Tool nicht abgeschlossen';

  @override
  String get aiConfigureFirst =>
      'Geben Sie unter Modell-Einstellungen den API URL-Modellnamen und den API-Schlüssel ein.';

  @override
  String get aiSendFailed =>
      'Nicht gesendet werden kann. Überprüfen Sie die Eingabe Länge und versuchen Sie es erneut.';

  @override
  String get aiCancelled =>
      'Generation gestoppt, abgeschlossene Aktionen bleiben erhalten.';

  @override
  String get aiTimeout =>
      'Die Anfrage wurde abgeschlossen. Abgeschlossene Aktionen bleiben erhalten.';

  @override
  String get aiBudgetReached =>
      'Drehgrenze erreicht. Fertige Ergebnisse bleiben erhalten.';

  @override
  String get aiProviderFailed =>
      'Überprüfen Sie Ihren API Schlüssel, URL und Modell.';

  @override
  String get aiInterrupted =>
      'Die App wurde geschlossen, bevor dies beendet wurde. Aktionen werden nicht mehr ausgeführt.';

  @override
  String aiTokenUsage(int count) {
    return 'gemeldete Token: $count';
  }

  @override
  String get aiModelSettings => 'Modell Einstellungen';

  @override
  String get aiProviderDescription =>
      'OpenAI-kompatibel API. Die Schlüssel werden auf diesem Gerät gespeichert.';

  @override
  String get aiEndpoint => 'API URL';

  @override
  String get aiModel => 'Modell Name';

  @override
  String get aiApiKey => 'API Schlüssel';

  @override
  String get aiKeyRequired => 'Geben Sie einen API Schlüssel ein';

  @override
  String get aiKeySaved =>
      'Hinterlassen Sie blank, um den gespeicherten Schlüssel zu behalten';

  @override
  String get aiSaveFailed =>
      'Kann nicht gespeichert werden. Überprüfen Sie die Konfiguration und den Credential Store-Zugriff.';

  @override
  String aiExecuting(String name) {
    return 'Die Ausführung $name ...';
  }

  @override
  String get aiAuthenticationFailed =>
      'Überprüfen Sie, ob Ihr API-Schlüssel und URL vom gleichen Anbieter stammen.';

  @override
  String get aiRateLimited =>
      'Anbieter-Rate-Limit erreicht. Versuchen Sie es später noch einmal.';

  @override
  String get aiRequestRateLimited =>
      'Anfragen sind zu häufig. Warten Sie eine Minute und versuchen Sie es erneut.';

  @override
  String get aiDailyQuotaExceeded =>
      'Versuchen Sie es morgen noch einmal oder verwenden Sie Ihren eigenen Modelldienst in den Einstellungen.';

  @override
  String get aiProviderBusy =>
      'Der Modelldienst ist beschäftigt. Versuchen Sie es später noch einmal.';

  @override
  String get aiProtocolMismatch =>
      'Dieses API URL-Modell oder -modell unterstützt die Anfrage nicht.';

  @override
  String get aiTextToolCall =>
      'Das Modell kehrte nach dem Wiederholen immer noch Tool-Anrufe als Text zurück. Überprüfen Sie, ob das Modell und das API Support-Tool Anrufe tätigen.';

  @override
  String get metadataAutomaticQueued => 'Kiefer für die Identifizierung';

  @override
  String get metadataAutomaticWaitingConfig =>
      'Fügen Sie einen gültigen TMDB-Token hinzu, um automatisch Medieninformationen zu finden. Lokale NFO Import und Wiedergabe sind immer noch verfügbar.';

  @override
  String get metadataAutomaticRetry => 'Unvollendete Lookups';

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
  String get fileSources => 'Datei Quellen';

  @override
  String get nameFileSource => 'Name dieser Datei Quelle';

  @override
  String get fileSourceEnable => 'ermöglichen';

  @override
  String get fileSourceDisable => 'Behinderte';

  @override
  String get fileSourceDisabled => 'Behinderten';

  @override
  String get noFileSources =>
      'Keine Dateiquellen noch. Fügen Sie einen Ordner hinzu, um Ihre Bibliothek zu erstellen.';

  @override
  String get removeFileSourceConfirm => 'Entfernen Sie diese Datei Quelle?';

  @override
  String get libraryEmptyNoMedia =>
      'Keine Medien gefunden. Scan erneut oder überprüfen Sie Ihre Dateinamen.';

  @override
  String get chooseFolderDescription =>
      'Wählen Sie einen Ordner als Dateiquelle aus. Der Scan fügt Medien zur Mediathek hinzu, ohne sie herunterzuladen.';

  @override
  String get confirmFolder => 'Verwenden Sie dieses Folder';

  @override
  String get libraryNoFileSources =>
      'Noch keine Dateiquellen.Ein Ordner zu einer Verbindung unter Quellen hinzufügen.';

  @override
  String get sourceTabConnections => 'Verbindungen';

  @override
  String get sourceTabFileSources => 'Dateiquellen';

  @override
  String get aiNewChat => 'Neues Gespräch';

  @override
  String get aiChatHistory => 'Gespräche';

  @override
  String get aiShowMedia => 'Home Inhalte zeigen';

  @override
  String get aiExpandChat => 'Erweitern Sie zu Hause';

  @override
  String get aiLatest => 'Zurück zum Letzten';

  @override
  String get aiDraftNext =>
      'Antwort. – Sie können Ihre nächste Nachricht entwerfen.';

  @override
  String get aiSuggestMedia => 'Helfen Sie mir, einen Film zu finden';

  @override
  String get aiSuggestResume => 'Wo habe ich mich verlassen?';

  @override
  String get aiToolPreparing => 'Vorbereitung';

  @override
  String get aiToolRunning => 'Laufen';

  @override
  String get aiToolWaiting => 'Warten auf Bestätigung';

  @override
  String get aiToolSucceeded => 'abgeschlossen';

  @override
  String get aiToolCancelled => 'Nicht ausgeführt oder abgesagt';

  @override
  String get aiActionExpired =>
      'Diese Aktion ist nicht mehr verfügbar. Wählen Sie erneut aus.';

  @override
  String get aiRemoteImageBlocked => 'Externes Bild wurde nicht geladen';

  @override
  String get aiOpenLink => 'Externen Link öffnen?';

  @override
  String get aiLinkBlocked => 'Dieser Link kann nicht geöffnet werden';

  @override
  String get aiTaskSubmitted => 'Aufgabe eingereicht';

  @override
  String get aiPartialFailure => 'Einige Quellen sind nicht verfügbar';

  @override
  String get aiMoreResults =>
      'Weitere Ergebnisse sind verfügbar. Bitten Sie um eine andere Seite zu sehen.';

  @override
  String get aiNoResults => 'Keine Übereinstimmungsergebnisse';

  @override
  String get aiUntitledChat => 'Neues Gespräch';

  @override
  String get aiHistoryEmpty => 'Noch keine Gespräche';

  @override
  String get aiReplying => 'Reagieren ...';

  @override
  String get aiToolSummary =>
      'Aktionen und Ergebnisse kommen von lokalen Dienstleistungen';

  @override
  String get aiEarlier => 'Laden Sie frühere Nachrichten';

  @override
  String get anonymousHelp =>
      'Benutzername und Passwort leer lassen für den anonymen Zugriff.';

  @override
  String get s3AccessKey => 'Zugriffsschlüssel ID';

  @override
  String get s3SecretKey => 'Geheime Zugangsschlüssel';

  @override
  String get s3AnonymousHelp => 'Öffentliche Tücher brauchen keine Schlüssel.';

  @override
  String get s3Region => 'Region (optional, Standard us-east-1)';

  @override
  String get s3PathHint => 'bucket/optional-Präfix, z.B. Medien / Filme';

  @override
  String get remotePathHint => 'z.B. Medien/Filme; für die Wurzel leer lassen';

  @override
  String get dlnaSearch => 'Lokales Netzwerk suchen';

  @override
  String get dlnaSearching => 'Suche ...';

  @override
  String get dlnaNoDevices =>
      'Sie können die Gerätebeschreibung URL manuell eingeben.';

  @override
  String get dlnaDevice => 'Geräte';

  @override
  String get dlnaAddress => 'Beschreibung des Geräts URL';

  @override
  String get dlnaAddressHelp =>
      'Gefüllt, wenn Sie ein entdecktes Gerät auswählen; Sie können es auch manuell eingeben.';

  @override
  String get aiOpenExternal => 'Offener Link';

  @override
  String get serverBrowseAll => 'Alle';

  @override
  String get serverUnavailable => 'Ich kann diesen Server nicht erreichen';

  @override
  String get serverEmpty => 'Nichts hier noch';

  @override
  String get serverLoadMore => 'Laden Sie mehr';

  @override
  String get localLibrary => 'Die lokale Bibliothek';

  @override
  String get remoteHomeAccess => 'Home Remote Zugriff';

  @override
  String get remoteProxy => 'Der Service (frpc proxy)';

  @override
  String get remoteNoProxies =>
      'Keine Ferndienste verfügbar. Treten Sie unter „Einstellungen → Gemeinsamer Bereich“ einem Bereich bei und aktualisieren Sie die Ferndienste.';

  @override
  String remoteProxyMissing(String name) {
    return '$name (aus den App-Einstellungen fehlt)';
  }

  @override
  String get remoteLanAddress => 'Paired LAN HTTPS Adresse';

  @override
  String get remoteLanFingerprint => 'LAN Service-Zertifikat SHA-256';

  @override
  String get remoteLanIdentityHelp =>
      'Bestätigen Sie den 64-stelligen hexadezimalen Fingerabdruck über einen vertrauenswürdigen Kanal.';

  @override
  String get remoteAutomatic =>
      'Automatisch: überprüft LAN, andernfalls Remote';

  @override
  String get remoteLocalOnly => 'LAN nur';

  @override
  String get remoteRemoteOnly => 'Remote nur';

  @override
  String get developerMode => 'Entwickler Mode';

  @override
  String get developerModeDescription => 'Zeigen Sie Debugging Tools.';

  @override
  String get debugToolsSwitch => 'Debugging Werkzeuge';

  @override
  String get developerEntryUnlocked =>
      'Die Entwickleroptionen werden jetzt in den Einstellungen angezeigt.';

  @override
  String get developerEntryAlreadyUnlocked =>
      'Der Entwickler-Eintrag ist bereits angezeigt.';

  @override
  String developerUnlockRemaining(int count) {
    return 'Noch $count Mal tippen, um die Entwickleroptionen einzublenden';
  }

  @override
  String get metadataConfigureInSettings =>
      'Fügen Sie zur Suche unter „Einstellungen → TMDB“ ein Lesetoken hinzu.';

  @override
  String get scrapeManagement => 'Importierte Medieninformationen';

  @override
  String get scrapedCount => 'Artikel mit importierten Infos';

  @override
  String scrapedCountValue(int count) {
    return '$count Einträge';
  }

  @override
  String get scrapeStorage => 'Lagerung verwendet';

  @override
  String scrapeStorageDetail(String database, String artwork) {
    return 'Datenbank $database · Bildcache $artwork';
  }

  @override
  String get scrapeLoading => 'Berechnen ...';

  @override
  String get scrapeClear => 'Klar importierte Medieninformationen';

  @override
  String get scrapeClearHint =>
      'Löscht TMDB- und NFO-Angaben sowie zwischengespeicherte Poster.';

  @override
  String get scrapeClearTitle => 'Klare importierte Medieninformationen?';

  @override
  String get scrapeClearDescription =>
      'TMDB- und NFO-Informationen, Zuordnungen und heruntergeladene Poster werden endgültig gelöscht. Videodateien, Wiedergabefortschritt, Serverinformationen und eigene Änderungen bleiben erhalten. Ist TMDB eingerichtet, startet die automatische Suche erneut.';

  @override
  String get scrapeCleared => 'Importierte Medieninformationen gelöscht.';

  @override
  String get scrapeClearFailed =>
      'Keine Klarheit, versuchen Sie es später noch einmal.';

  @override
  String get artworkCacheLimit => 'Bild Cache Limit';

  @override
  String get artworkCacheLimitDescription =>
      'Entfernt die ältesten Downloads, wenn sie voll sind.';

  @override
  String get metadataProgressDone => 'Media Lookup vollständig';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get refresh => 'Erfrischung';

  @override
  String get addFileSourceShort => 'Follower hinzufügen';

  @override
  String shelfViewAll(int count) {
    return 'Alle $count';
  }

  @override
  String get recentlyAdded => 'vor kurzem hinzugefügt';

  @override
  String get homeFeatured => 'Empfehlungen';

  @override
  String get homeHeroDetails => 'Details';

  @override
  String get detailResume => 'Zusammenfassung';

  @override
  String detailResumeEpisode(int season, int episode) {
    return 'Fortsetzen: Staffel $season · Folge $episode';
  }

  @override
  String detailPlayEpisode(int season, int episode) {
    return 'Abspielen: Staffel $season · Folge $episode';
  }

  @override
  String detailMinutesLeft(int n) {
    return '$n Minuten zurück';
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
  String get detailMore => 'mehr';

  @override
  String get tvShows => 'TV Anzeigen';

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
  String get detailGenres => 'Genre';

  @override
  String get detailCollection => 'Kollektion';

  @override
  String get detailVersions => 'Versionen';

  @override
  String get detailViewAll => 'Sehen Sie alle';

  @override
  String get detailScrollStart => 'Zurück zum Start';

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
    return '$n Filme';
  }

  @override
  String detailRuntime(int n) {
    return '$n Minuten';
  }

  @override
  String get markWatched => 'Mark wie beobachtet';

  @override
  String get markUnwatched => 'Mark als unbeobachtet';

  @override
  String get aiMore => 'mehr';

  @override
  String get aiGreeting => 'Was möchtest du heute Abend gerne sehen?';

  @override
  String get aiSuggestTonight => 'Ein Film für heute Abend empfehlen';

  @override
  String get aiSuggestContinue => 'Fortsetzung dessen, was ich beobachtete';

  @override
  String get aiSuggestSciFi => 'Was ist Sci-Fi in meiner Bibliothek?';

  @override
  String get aiTestConnection => 'Verbindungstest';

  @override
  String get aiCheckingConnection => 'Test der Verbindung...';

  @override
  String get aiConnectionOk =>
      'Verbindungstest bestanden (noch nicht gespeichert). Tippen Sie auf Speichern, um anzuwenden.';

  @override
  String get aiConnectionOkNoTools =>
      'Der Anschlusstest wurde ohne Tool-Unterstützung bestanden (noch nicht gespeichert).';

  @override
  String get aiInvalidSettings =>
      'Geben Sie einen gültigen HTTPS API URL und einen Modellnamen ein.';

  @override
  String get remoteConnectionMode => 'Connect Mode';

  @override
  String get ffmpegSnapshotDebug => 'FFmpeg Snapshot Debug';

  @override
  String get ffmpegSnapshotAgain => 'Nehmen Sie ein weiteres';

  @override
  String ffmpegSnapshotAt(String time, String duration) {
    return 'Frame unter $time von $duration';
  }

  @override
  String ffmpegSnapshotFailed(String reason) {
    return 'Snapshot gescheitert ($reason)';
  }

  @override
  String get ffmpegUnavailable =>
      'Die FFmpeg-Verarbeitung ist in diesem Build nicht verfügbar.';

  @override
  String get asrDebugTitle => 'Audio & Subtitle Debug';

  @override
  String get asrChooseEpisode => 'Wählen Sie eine Episode';

  @override
  String get asrSectionResource => 'Aktuelle Ressourcen';

  @override
  String get asrSectionInput => 'Eintritt';

  @override
  String get asrSectionBackend => 'Anerkennung';

  @override
  String get asrSectionActions => 'Aktionen';

  @override
  String get asrSectionStatus => 'Status ist';

  @override
  String get asrSectionAudio => 'Audio Ergebnis';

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
  String get asrEnd => 'End (s oder mm:ss)';

  @override
  String get asrWhole => 'Die gesamte Episode';

  @override
  String get asrRangeHint =>
      'Die ersten 60 Sekunden werden ausgewählt. Wählen Sie die gesamte Episode, um sie alle zu verarbeiten.';

  @override
  String get asrWholeUnavailable =>
      'Die Dauer ist unbekannt. Wählen Sie einen Zeitraum aus.';

  @override
  String get asrRangeInvalid =>
      'Wählen Sie eine Endzeit nach dem Start und innerhalb der Dauer des Videos aus.';

  @override
  String asrChannels(int n) {
    return '$n Kanäle';
  }

  @override
  String get asrNotDecodable => 'Nicht dekodierbar';

  @override
  String get asrEmbedded => 'Das Gerät';

  @override
  String get asrHttp => 'HTTP Dienstleistungen';

  @override
  String get asrNoBackends =>
      'Einrichten eines Anerkennungsdienstes oder Modells.';

  @override
  String get asrChecking => 'Überprüfen ...';

  @override
  String asrBackendReady(String engine, String revision) {
    return 'Bereit · $engine · Modell $revision';
  }

  @override
  String asrBackendUnavailable(String reason) {
    return 'Nicht verfügbar: $reason';
  }

  @override
  String get asrExtractOnly => 'Audio nur extrahieren';

  @override
  String get asrExtractAndTranscribe =>
      'Audio extrahieren und Untertitel erstellen';

  @override
  String get asrStagePreparing => 'Medien vorbereiten';

  @override
  String get asrStageExtracting => 'Audio extrahieren';

  @override
  String get asrStageUploading => 'Hochladen';

  @override
  String get asrStageQueued => 'Kiefern';

  @override
  String get asrStageTranscribing => 'Übersetzung der Rede';

  @override
  String get asrStageFormatting => 'Aufbau von Untertiteln';

  @override
  String get asrCancelling => 'Stornierung ...';

  @override
  String get asrCancelled => 'abgesagt';

  @override
  String get asrSucceeded => 'abgeschlossen';

  @override
  String asrFailed(String reason) {
    return 'Gesamtwertung: $reason';
  }

  @override
  String get asrAudioTrack => 'Spur';

  @override
  String get asrAudioFormat => 'Formate';

  @override
  String get asrAudioSize => 'Größe';

  @override
  String get asrAudioReused =>
      'Verwendung von Audio aus einer passenden Extraktion';

  @override
  String get asrNoSpeech => 'Keine Rede in diesem Bereich anerkannt.';

  @override
  String get asrWholeResult => 'Die gesamte Episode';

  @override
  String asrPartialResult(String start, String end) {
    return 'Ausgewählter Bereich: $start – $end';
  }

  @override
  String get asrSave => 'Untertitel speichern';

  @override
  String get asrExport => 'Ausfuhr ...';

  @override
  String get asrExported => 'exportiert werden.';

  @override
  String get asrSaved =>
      'Gespeichert. Suchen Sie in der Liste der Untertitel nach „Erkannt“.';

  @override
  String get asrSavedPartial =>
      'Diese Bandbreite gespeichert. Suchen Sie in der Liste der Untertitel nach „Erkannt“.';

  @override
  String get asrSaveHint =>
      'Speichern vor dem Verlassen, um einen neuen Untertitel zu behalten. Bestehende Untertitel und Wiedergabe bleiben gleich.';

  @override
  String get asrTaskId => 'Arbeit ID';

  @override
  String get asrBackendLabel => 'Backend';

  @override
  String get asrModel => 'Modell zu';

  @override
  String get asrEngine => 'Motoren';

  @override
  String get asrLanguage => 'Sprache (auto / zh / en ...)';

  @override
  String get asrRemoteJob => 'Remote Arbeit';

  @override
  String get asrError => 'Fehlern';

  @override
  String get asrContinue => 'Weitermachen';

  @override
  String get asrWholeTitle => 'Verarbeiten Sie das komplette Video?';

  @override
  String asrWholeBody(String duration, String size) {
    return 'Dauer $duration, etwa $size von Audio. Dies kann eine Weile dauern.';
  }

  @override
  String get asrUploadTitle =>
      'Audio auf einen Wiedererkennungsdienst hochladen?';

  @override
  String asrUploadBody(String host, String range, String insecure) {
    return 'Der Ton von $range wird an $host übertragen. $insecure';
  }

  @override
  String get asrUploadInsecure =>
      'Dieser Dienst verwendet HTTP, so dass Ihr Audio unverschlüsselt reist.';

  @override
  String get asrUploadAllow => 'Erlauben Sie das Upload';

  @override
  String get asrUploadAuthorized => 'Uploads erlaubt';

  @override
  String get asrErrorNoAudio => 'Diese Datei hat keinen Audio-Track.';

  @override
  String get asrErrorDurationUnknown => 'Dauer unbekannt';

  @override
  String get asrErrorModelMissing => 'Modell nicht installiert.';

  @override
  String get asrErrorEngineUnavailable =>
      'Die Spracherkennung auf dem Gerät ist hier nicht verfügbar.';

  @override
  String get asrErrorUnreachable => 'Der Service nicht erreichen konnte.';

  @override
  String get asrErrorUnauthorized =>
      'Die Anmeldung beim Dienst ist fehlgeschlagen. Prüfen Sie das Zugriffstoken.';

  @override
  String get asrErrorUploadConsent =>
      'Upload zu diesem Service wurde nicht autorisiert.';

  @override
  String get asrErrorTls =>
      'Das Servicecertifikat konnte nicht überprüft werden.';

  @override
  String get asrErrorRemoteStream =>
      'Diese Quelle kann vor Ort noch nicht gelesen werden.';

  @override
  String get asrErrorTrackChanged =>
      'Die Datei wurde geändert. Wählen Sie den Audio-Track erneut aus.';

  @override
  String get asrSettingsTitle => 'Anerkennung der Sprache';

  @override
  String get asrModelFooter =>
      'Laden Sie ein Modell herunter, um es zu verwenden. OpenPlayX überprüft zuerst die Datei.';

  @override
  String get asrModelDownload => 'Herunterladen';

  @override
  String asrModelDownloading(String done, String total) {
    return 'Herunterladen $done / $total';
  }

  @override
  String get asrModelDownloadFailed =>
      'Der Download oder die Überprüfung der Datei ist fehlgeschlagen.';

  @override
  String get asrModelImport => 'Importieren von Dateimodellen...';

  @override
  String get asrModelImportRejected =>
      'Unbekannter Modelldatei. Überprüfen Sie die Größe oder den Checksum.';

  @override
  String get asrModelInstalled => 'installiert';

  @override
  String get asrModelInUse => 'installiert · in Gebrauch';

  @override
  String get asrModelNotInstalled => 'nicht installiert';

  @override
  String get asrModelUse => 'benutzen';

  @override
  String get asrModelRemove => 'Entfernen';

  @override
  String get asrServicesTitle => 'Anerkennungsdienste';

  @override
  String get asrAddService => 'HTTP Service hinzufügen';

  @override
  String get asrEditService => 'Dienst bearbeiten';

  @override
  String get asrRemoveService => 'Entfernen';

  @override
  String get asrServicePrivacy =>
      'Laden Sie Audio mit Ihrer Erlaubnis hoch; Ausschluss von Video-Links und NAS-Auskünfte.';

  @override
  String get asrServiceName => 'Name ist';

  @override
  String get asrServiceUrl => 'Dienstleistung URL';

  @override
  String get asrServiceToken => 'Zugang Token';

  @override
  String get asrServiceUrlInvalid =>
      'Geben Sie eine https://-URL ohne Anmeldedaten ein. http:// ist nur zulässig, wenn es unten erlaubt ist.';

  @override
  String get asrServiceInvalid => 'Überprüfen Sie das Modell und die Sprache.';

  @override
  String get asrAllowHttp => 'Erlauben Sie einfache HTTP (nur LAN)';

  @override
  String get asrAllowHttpHint =>
      'Audio würde unverschlüsselt reisen. HTTPS Zertifikatsprüfungen werden nie deaktiviert.';

  @override
  String get asrInstallModel => 'Modell installieren oder auswählen';

  @override
  String get asrRecheck => 'Überprüfen Sie erneut';

  @override
  String asrTranscribeBlocked(String reason) {
    return 'Anerkennung nicht verfügbar: $reason';
  }

  @override
  String get embeddedSubtitles => 'Eingebettete Untertitel';

  @override
  String get externalSubtitles => 'Externe Untertitel';

  @override
  String get recognizedSubtitles => 'Anerkannte Untertitel';

  @override
  String get recognizedSubtitleBadge => 'erkannt';

  @override
  String recognizedSubtitleTitle(String time) {
    return 'Rettungsschicht $time';
  }

  @override
  String recognizedSubtitlePartial(String start, String end) {
    return 'Teilweise $start–$end';
  }

  @override
  String get recognizedSubtitleFull => 'Die gesamte Episode';

  @override
  String get addSourceConnection => 'Verbindung hinzufügen';

  @override
  String get sourcesDescription =>
      'Verbinden Sie einen Server, einen Cloud-Laufwerk oder einen Ordner.';

  @override
  String sourceActions(String name) {
    return 'Aktionen für $name';
  }

  @override
  String get browseSourceFiles => 'Browse Dateien';

  @override
  String get sourceAwaitingVerification => 'Prüfung ausstehend';

  @override
  String sourceFileCount(int count) {
    return '$count Dateiquellen';
  }

  @override
  String get sourceRootFolder => 'Stammordner';

  @override
  String get rescanFileSource => 'Rettung';

  @override
  String plAbASet(String time) {
    return 'Einfache Anzeige $time';
  }

  @override
  String get plAbClear => 'Klarer A-B Lauf';

  @override
  String get plAbCleared => 'A-B-Schleife ausgeräumt';

  @override
  String get plAbLoop => 'A-B Lauf';

  @override
  String plAbLooping(String a, String b) {
    return 'Laufwerk $a – $b';
  }

  @override
  String get plAbSetA => 'Set Punkt A';

  @override
  String get plAbSetB => 'Punkt B festlegen';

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
      'Positive Werte spielen später Audio oder zeigen Untertitel an.';

  @override
  String get plExitFullscreen => 'Ausgang Vollbildschirm';

  @override
  String get plFaster => 'schneller';

  @override
  String get plFitBest => 'Bester fit';

  @override
  String get plFitFill => 'Füllen';

  @override
  String get plFitMode => 'Bildgröße';

  @override
  String get plFitOriginal => 'Originalgröße';

  @override
  String get plFullscreen => 'Vollbildschirm';

  @override
  String get plGo => 'Gehen';

  @override
  String get plInfo => 'Info';

  @override
  String get plInfoDuration => 'Dauer';

  @override
  String get plInfoResolution => 'Entschließung';

  @override
  String get plInfoTitle => 'Titeln';

  @override
  String get plJumpBackMedium => '1 Minute zurück';

  @override
  String get plJumpExtraShort => 'Sprung 3 Sekunden';

  @override
  String get plJumpForwardMedium => '1 Minute vorwärts';

  @override
  String get plJumpLong => 'Sprung 5 Minuten';

  @override
  String plJumpSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get plJumpToTime => 'Zu einer Zeitposition springen';

  @override
  String get plJumpToTimeInvalid =>
      'Geben Sie eine Zeit ein wie 1:23:45 oder 12:30.';

  @override
  String get plLoadSubtitle => 'Laden Sie die Untertitel-Datei ...';

  @override
  String get plLockShort => 'Sperren';

  @override
  String get plMediaInfo => 'Medieninformationen';

  @override
  String get plMenuAudio => 'Audio';

  @override
  String get plMenuPlayback => 'Wiedergabe';

  @override
  String get plMenuSubtitle => 'Untertiteln';

  @override
  String get plMenuVideo => 'Video zu';

  @override
  String get plMenuView => 'Blickwinkel';

  @override
  String get plMute => 'mute';

  @override
  String get plMuted => 'mutierte';

  @override
  String get plNextAudioTrack => 'Nächster Audio Track';

  @override
  String get plNextSubtitle => 'Nächster Untertitel';

  @override
  String get plNormalSpeed => 'Normale Geschwindigkeit';

  @override
  String get plOrientationShort => 'Rotation';

  @override
  String get plPicture => 'Bildschirm';

  @override
  String get plPictureAndSound => 'Bild & Sound';

  @override
  String get plInvertColors => 'Invertierung der Farben';

  @override
  String get plInvertColorsOn => 'ist';

  @override
  String get plInvertColorsOff => 'off';

  @override
  String get plInvertColorsUnavailable => 'Nicht verfügbar';

  @override
  String get plInvertColorsFailed =>
      'Kann die Farbinversion des Videos nicht ändern.';

  @override
  String get plRepeatMode => 'Wiederholung';

  @override
  String get plRepeatOff => 'Keine Wiederholung';

  @override
  String get plRepeatOne => 'Wiederholen Sie diesen Artikel';

  @override
  String get plReset => 'Zurücksetzen';

  @override
  String get plSettingsAndEffects => 'Einstellungen und Effekte';

  @override
  String get plShortcuts => 'Tastenkürzel';

  @override
  String plShortcutJump(String time) {
    return 'Sprung $time';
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
  String get plShowPosition => 'Position zeigen';

  @override
  String get plSleepEndOfItem => 'Ende des Punktes';

  @override
  String get plSleepFinished => 'Der Sleep-Timer hat die Wiedergabe pausiert.';

  @override
  String plSleepMinutes(int minutes) {
    return '$minutes Minuten';
  }

  @override
  String get plSleepOff => 'Aus';

  @override
  String get plSleepShort => 'Schlafen';

  @override
  String get plSleepTimer => 'Schlafstunden';

  @override
  String get plSlideToUnlock => 'Slide Right zum Unlock';

  @override
  String get plSlower => 'Langsamer';

  @override
  String get plSnapshot => 'Standbild';

  @override
  String get plSnapshotFailed => 'Kann das Snapshot nicht speichern';

  @override
  String plSnapshotSaved(String path) {
    return 'Snapshot gespeichert: $path';
  }

  @override
  String get plSpeedShort => 'Geschwindigkeit';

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
  String get plDecodingSoftware => '- Software';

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
  String get plStop => 'Stoppen Sie';

  @override
  String get plSubtitleDelay => 'Untertitel Verspätung';

  @override
  String get plSync => 'Synchronisieren';

  @override
  String get plTimeTooltip =>
      'Klick: Gesamt- oder Restzeit · Doppelklick: Zeitposition wählen';

  @override
  String get plToggleControls => 'Show/Hide Steuerung';

  @override
  String get plToggleSubtitles => 'Untertitel On/Off';

  @override
  String get plTrackAudio => 'Audio';

  @override
  String get plTracks => 'Audio & Untertitel';

  @override
  String get plTracksShort => 'Spuren';

  @override
  String get plTrackSubtitle => 'Untertitel';

  @override
  String get plTrackVideo => 'Video zu';

  @override
  String get plUnsupported => 'Für diesen Player nicht verfügbar';

  @override
  String get plZoom => 'Zoom';

  @override
  String get plZoomOriginal => 'Original ist';

  @override
  String get plMenuPlaybackControl => 'Wiedergabesteuerung';

  @override
  String plBoostingShort(String speed) {
    return '$speed schnell vorwärts';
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
  String get plSwipeUpToLock => 'Swipe Up zum Lock';

  @override
  String plSpeedLocked(String speed) {
    return 'Geschwindigkeit bei $speed gesperrt';
  }

  @override
  String get plExternalSubtitleShort => '+ Externer';

  @override
  String get listSeparator => ', ';

  @override
  String get remoteAccess => 'Remote Zugang';

  @override
  String get remoteHomeAndRoutes => 'Home und Verbindungsrouten';

  @override
  String get remoteImportTitle => 'Remote Konfiguration importieren';

  @override
  String get remoteImportFooter =>
      'Fügen Sie die von Relay exportierte App-Konfiguration ein. Es tritt unmittelbar nach dem Import in Kraft.';

  @override
  String get remoteImportPlaceholder => 'App-Konfiguration JSON';

  @override
  String get remoteImport => 'Importieren';

  @override
  String get remoteImporting => 'Importieren ...';

  @override
  String get remoteImported => 'Importiert und angewendet.';

  @override
  String get remoteClearConfirmTitle => 'Eine klare Remote-Konfiguration';

  @override
  String get remoteClearConfirmMessage =>
      'Entfernt die Remote-Konfiguration und die Anmeldeinformationen von diesem Gerät. Importieren Sie erneut, um den Remote-Zugriff wiederherzustellen.';

  @override
  String get remoteClear => 'klar';

  @override
  String get remoteClearing => 'Reinigung ...';

  @override
  String get remoteCleared => 'Die Remote-Konfiguration wird gelöscht.';

  @override
  String get remoteNotImported => 'Noch nicht importiert';

  @override
  String get remoteNotImportedHint =>
      'Tippen Sie auf \"Importieren\", um eine Remote-Konfiguration hinzuzufügen.';

  @override
  String get remoteServerName => 'Name des Servers';

  @override
  String get remoteCredentials => 'Zugangsdaten';

  @override
  String get remoteCredentialsSecure =>
      'Im System gesichert in sicherer Speicherung';

  @override
  String get remoteProxyUnused => 'Nicht von jeder Quelle verwendet';

  @override
  String remoteProxyUsedBy(String sources) {
    return 'Quelle: $sources';
  }

  @override
  String remoteProxyPort(int port) {
    return 'Port $port';
  }

  @override
  String get remoteConnectionDetails => 'Verbindungsdetails';

  @override
  String get remoteRelayServer => 'Relay Server abrufen';

  @override
  String get remoteRelayFooter =>
      'Die gesamte App teilt diese Verbindung. Die Anmeldeinformationen werden in einem sicheren Speicher gespeichert.';

  @override
  String get remoteAvailableServices => 'Verfügbare Dienste';

  @override
  String get remoteAvailableServicesFooter =>
      'Die Dienste werden vom aktuellen Bereich bereitgestellt. Wählen Sie unter „Quelle bearbeiten → Fernzugriff von zu Hause“ einen Dienst aus.';

  @override
  String get remoteNeedsAttention => 'Handlungsbedarf';

  @override
  String get remoteSourceProxyMissing =>
      'Dieser Dienst ist in diesem Bereich nicht per Fernzugriff verfügbar.';

  @override
  String get statusConfigured => 'Konfiguriert';

  @override
  String get statusNotConfigured => 'nicht konfiguriert';

  @override
  String get statusAvailable => 'Verfügbarkeit';

  @override
  String get statusUnavailable => 'Nicht verfügbar';

  @override
  String get plgGroupModel => 'Modelle';

  @override
  String get plgGroupExternal => 'Externe Fähigkeiten';

  @override
  String get plgGroupBuiltIn => '- eingebaute Fähigkeiten';

  @override
  String get plgGroupModelDescription =>
      'Konfigurieren Sie das Modell, das der Agent verwendet';

  @override
  String get plgGroupExternalDescription =>
      'Selbsthostete oder Cloud-Dienste, die Sie hinzufügen';

  @override
  String get plgGroupBuiltInDescription =>
      'Schiffe mit der App, alle standardmäßig geöffnet';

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
      'Geben Sie eine Adresse und ein Token ein, um einen Service automatisch zu erkennen und zu konfigurieren';

  @override
  String get plgExternalEmpty => 'Noch keine externen Dienstleistungen';

  @override
  String get extConfigureTitle => 'Außenkapazität aufbauen';

  @override
  String plgBuiltInHint(int count) {
    return '$count eingebaute Funktionen Integrierte Unterstützung bedeutet, dass diese App die Funktion bietet; Remote-Quellen benötigen immer noch die Verbindungsauthentifizierung.';
  }

  @override
  String plgShowUnconfigured(int count) {
    return 'Zeige $count nicht konfiguriert';
  }

  @override
  String get plgHideUnconfigured => 'Verstecken nicht konfiguriert';

  @override
  String get plgNoneConfigured => 'Noch nichts eingerichtet';

  @override
  String plgGroupEmpty(String group) {
    return 'Nr. $group noch nicht';
  }

  @override
  String get plgNoAssistant => 'Dieses Build enthält nicht den AI Assistenten';

  @override
  String get plgSelectForDetail =>
      'Wählen Sie ein Element aus, um Details anzuzeigen';

  @override
  String get plgDeviceUnsupported => 'Nicht unterstützt auf diesem Gerät';

  @override
  String get plgTemporarilyUnavailable => 'vorübergehend nicht verfügbar';

  @override
  String get plgDisabled => 'Plugin für Behinderte';

  @override
  String plgDisableConfirmTitle(String name) {
    return 'Sie haben „$name“ deaktiviert?';
  }

  @override
  String get plgImpactIntro =>
      'Neue Anrufe werden sofort blockiert. Instanzeinstellungen, generierte Untertitel und Historie werden beibehalten.';

  @override
  String plgImpactPlaying(int count) {
    return '$count Spielsitzungen werden fortgesetzt, bis das Wiedergeben endet, und dann ihre Verbindungen freigeben.';
  }

  @override
  String plgImpactRunning(int count) {
    return '$count laufende Anfragen werden freigegeben, wenn sie abgeschlossen sind.';
  }

  @override
  String plgImpactInstances(String instances) {
    return 'Betroffene Instanzen: $instances';
  }

  @override
  String get actionFailedRetry =>
      'Irgendetwas ist falsch gegangen, versuchen Sie es bitte noch einmal.';

  @override
  String get plgUnavailableReason => 'Warum es nicht verfügbar ist';

  @override
  String get plgSwitch => 'Plugin Schalter';

  @override
  String get plgSwitchOn => 'Neue Anrufe akzeptieren';

  @override
  String get plgSwitchOff =>
      'Neue Anrufe werden blockiert; Instance-Einstellungen bleiben erhalten';

  @override
  String get plgLocation => 'Rennen wo';

  @override
  String get plgLocationDevice => 'läuft auf diesem Gerät';

  @override
  String get plgLocationNetwork =>
      'Die App verbindet sich von diesem Gerät mit dem von Ihnen konfigurierten Speicher';

  @override
  String get plgLocationSelfHosted =>
      'Die App führt den Adapter auf diesem Gerät aus; die Arbeit erfolgt auf dem Server, den Sie konfiguriert haben';

  @override
  String get plgLocationCloudApi =>
      'Die App ruft eine Cloud API von diesem Gerät aus an';

  @override
  String get plgDependencies => 'Abhängigkeiten';

  @override
  String plgDependency(String name, String status) {
    return '$name ($status)';
  }

  @override
  String get plgCapabilities => 'Fähigkeiten';

  @override
  String get plgCapabilitiesFooter =>
      'Nur die Methoden, die dieses Plugin tatsächlich implementiert, sind aufgeführt.';

  @override
  String plgInstancesTitle(int count) {
    return 'Anschlüsselung ($count)';
  }

  @override
  String plgInstanceBusy(int playing, int running) {
    return 'In Gebrauch: $playing spielt · $running Anfragen';
  }

  @override
  String get plgNoInstances => 'Keine Verbindungen';

  @override
  String get plgOpenSettings => 'Einstellungen öffnen';

  @override
  String get plgManageSources => 'Verwalten von Verbindungen';

  @override
  String get plgRuntime => 'Status und Diagnostik';

  @override
  String plgRevisions(String saved, String applied) {
    return 'Gespeichert Revision $saved · In Wirkung $applied';
  }

  @override
  String get plgNotApplied => 'noch nicht';

  @override
  String get plgPendingApply =>
      'Neue Einstellungen warten; die alte Revision bedient immer noch laufende Anrufe';

  @override
  String plgActivity(int playing, int running) {
    return 'Aktive Wiedergabe $playing · Ausführende Anfragen $running';
  }

  @override
  String plgLastError(String code) {
    return 'Letzter Fehler: $code';
  }

  @override
  String get plgRefreshStatus => 'Status aktualisieren';

  @override
  String get plgCopyDiagnostics => 'Kopie der redaktionellen Diagnostik';

  @override
  String get plgCopyDiagnosticsHint =>
      'Keine Adressen, Konten, Wege oder Schlüssel';

  @override
  String get plgDiagnosticsCopied => 'Diagnostik kopiert';

  @override
  String get extConnectionOk => 'Anschluss OK';

  @override
  String extRemoveConfirmTitle(String name) {
    return 'Siehe auch „$name“.';
  }

  @override
  String get extRemoveConfirmMessage =>
      'Dadurch werden die Adresse und das Token aus der App entfernt. Serverdaten bleiben so, wie sie sind.';

  @override
  String get extNeedsRecheck =>
      'Aktualisieren Sie die Werkzeugliste, um dies zu verwenden.';

  @override
  String extToolAiUnavailable(String problem) {
    return 'Nicht verfügbar für AI: $problem';
  }

  @override
  String get extToolNeedsConfirm => 'Er fragt zuerst nach Ihrer Bestätigung';

  @override
  String get extAiServiceUnavailable =>
      'Der Dienst ist nicht verfügbar, so dass AI es derzeit nicht anrufen kann';

  @override
  String get extAiNeedsRecheck =>
      'Wählen Sie „Werkzeugliste aktualisieren“, um die Angaben zum Werkzeug zu laden.';

  @override
  String extAiSummary(int usable, int total) {
    return 'AI kann $usable von $total-Tools verwenden.';
  }

  @override
  String get extRemoved => 'Diese äußere Fähigkeit wurde entfernt';

  @override
  String extVersion(String version) {
    return 'Version $version';
  }

  @override
  String get extAiCalls => 'AI Anrufe';

  @override
  String extToolsTitle(int count) {
    return 'Das Werkzeug ($count)';
  }

  @override
  String get extNoTools => 'Keine Werkzeuge';

  @override
  String get extRecheck => 'Werkzeugliste aktualisieren';

  @override
  String get extCheckAccess => 'Service-Zugang überprüfen';

  @override
  String get extConnecting => 'Verbindung und Erkennung...';

  @override
  String extAdded(String name) {
    return 'Weitere Informationen zu „$name“';
  }

  @override
  String get extConfigureFooter =>
      'Geben Sie die Dienstadresse und den Token ein. Die App verwendet MCP um die Dienstwerkzeuge zu finden.';

  @override
  String get extOfficialProviders => 'Offizielle Anbieter';

  @override
  String get extOfficialTvmaze =>
      'Suchen Sie nach TV shows und kommenden episoden. queries go directly to TVmaze.';

  @override
  String get extOfficialAnilist =>
      'Suchen Sie nach öffentlichen Anime-Informationen. Anfragen gehen direkt zu AniList.';

  @override
  String get extOfficialTavily =>
      'Suchen Sie im Web mit Ihrem eigenen Tavily-Schlüssel und Quota.';

  @override
  String get extOfficialEnable => 'ermöglichen';

  @override
  String get extOfficialConnectTavily => 'Kontakt Tavily';

  @override
  String get extOfficialGetKey => 'Holen Sie sich einen API Schlüssel';

  @override
  String get extOfficialKey => 'Tavily API Schlüssel';

  @override
  String get extOfficialKeyNotice =>
      'OpenPlayX speichert den API-Schlüssel nur für die aktuelle App-Sitzung. Geben Sie ihn nach dem Ausstieg aus der App erneut ein.';

  @override
  String get tavilyGetKeyStep => '1. Holen Sie sich einen Tavily API Schlüssel';

  @override
  String get tavilyGetKeyStepHint =>
      'Melden Sie sich an das Tavily Dashboard an und kopieren Sie Ihren API-Tasten.';

  @override
  String get tavilyConnectStep =>
      '2. Setzen Sie den Schlüssel ein und verbinden Sie';

  @override
  String get tavilyConnectStepHint =>
      'Geben Sie den Schlüssel in das obige Feld ein, und wählen Sie dann Verifizieren und Verbinden aus.';

  @override
  String get extOfficialVerify => 'Überprüfen und verbinden';

  @override
  String get extOfficialQuota =>
      'Der Dienst hat seine Anforderungslimite oder Quote erreicht. Versuchen Sie es später noch einmal.';

  @override
  String get extOfficialUpdateKey => 'Aktualisierung API Schlüssel';

  @override
  String get extOfficialEnableTvmaze => 'TVmaze ermöglichen';

  @override
  String get extOfficialEnableAnilist => 'Ermöglichen Sie AniList';

  @override
  String get extOfficialSearchTvmaze => 'Suche nach TVmaze';

  @override
  String get extOfficialSearchAnilist => 'Suche nach AniList';

  @override
  String get extOfficialSearchTavily => 'Suche nach Tavily';

  @override
  String get extPresets => 'Inbegriffen mit OpenPlayX';

  @override
  String get extPresetHint =>
      'Tippen Sie auf Add. Keine Adresse oder Token erforderlich.';

  @override
  String get extServiceAddress => 'Service Adresse';

  @override
  String get extAccessToken => 'Zugang Token';

  @override
  String get extNameOptional => 'Name (optional zu wählen)';

  @override
  String get extDetected => 'Detektiert';

  @override
  String get extTools => 'Werkzeuge';

  @override
  String get extConnect => 'Verbinden und Erkennen';

  @override
  String get scanStatusPending => 'nicht gescannt';

  @override
  String get scanStatusScanning => 'Scannen';

  @override
  String get scanStatusDone => 'Vollständiger Scan';

  @override
  String get scanStatusFailed => 'Scan scheitert';

  @override
  String get scanStatusInterrupted => 'Scan unterbrochen';

  @override
  String get scanRescanHint => 'Bitte wieder scannen';

  @override
  String get libraryDbTooNew =>
      'Die Bibliothek wurde von einer neueren Version erstellt. Bitte aktualisieren Sie die App.';

  @override
  String get errConfigUnknownFields =>
      'Die Konfiguration enthält unbekannte Felder; das Original muss beibehalten werden.';

  @override
  String get errRemoteKinds =>
      'Remote Access unterstützt derzeit Jellyfin, Emby, Plex und SMB.';

  @override
  String get errRemoteProtocolMismatch =>
      'Das Remote-Service-Protokoll passt nicht; SMB unterstützt derzeit den Remote-Only-Modus.';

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
      'Setzen Sie mindestens einen Zugriffsbereich ein; maximal 100 Bereiche und 100 Ausnahmen.';

  @override
  String get errScopeRelative =>
      'Umfang und Ausschluss müssen relative Wege innerhalb der Wurzel sein; und absolute Wege sind nicht erlaubt.';

  @override
  String get errBrowseModeUnsupported =>
      'Dieses Plugin unterstützt diesen Browsermodus nicht.';

  @override
  String get errNoSearchIndex =>
      'Dieses Plugin bietet noch keine Such- oder Hintergrundindexierung.';

  @override
  String get errLibraryNoDirPolicy =>
      'Bibliotheksquellen unterstützen die Ordnerrichtlinien noch nicht.';

  @override
  String get errChooseLocalFolder =>
      'Bitte wählen Sie einen lokalen Ordner aus.';

  @override
  String get errAddressRelativeSegments =>
      'Die Adresse kann keine relativen Pfadesegmente enthalten.';

  @override
  String get errInvalidServerAddress =>
      'Geben Sie eine gültige Serveradresse ein; legen Sie die Anmeldeinformationen in ihre eigenen Felder.';

  @override
  String get errSmbAddressFormat =>
      'SMB verwendet den Standardport 445: smb://host/share/optional-folder.';

  @override
  String errUserIdRequired(String kind) {
    return 'Geben Sie die Benutzer-ID für $kind ein.';
  }

  @override
  String get errSftpUsernameRequired =>
      'Bitte geben Sie den Benutzernamen SFTP ein.';

  @override
  String get errServerAddressRequired =>
      'Bitte geben Sie die Serveradresse ein.';

  @override
  String get errInvalidHost =>
      'Geben Sie einen gültigen IP Hostname oder Serveradresse ein.';

  @override
  String get errPortRange => 'Der Port muss 1 bis 65535.';

  @override
  String get errSmbPort =>
      'Nur Standardport SMB 445 wird unterstützt. Verwenden Sie eine Adresse ohne benutzerdefinierten Port, z. B. 192.168.1.10 oder smb://192.168.1.10/Movies.';

  @override
  String get errPathDots => 'Der Pfad kann nicht enthalten „.“ oder „...“.';

  @override
  String get errSignInFailed =>
      'Anmeldung fehlgeschlagen. Überprüfen Sie das Konto und das Passwort oder autorisieren Sie es erneut.';

  @override
  String get errAddressRedirected =>
      'Die Adresse umleitet. Geben Sie den tatsächlichen Eingangspunkt des Servers ein.';

  @override
  String get errCannotConnectService =>
      'Keine Verbindung zum Dienst. Überprüfen Sie die Adresse und das Netzwerk.';

  @override
  String get errConnectTimeout =>
      'Die Verbindung ist abgeschaltet. Bitte versuchen Sie es erneut.';

  @override
  String errKindUsernameRequired(String kind) {
    return 'Bitte geben Sie den Benutzernamen $kind ein.';
  }

  @override
  String get errNoValidSignIn =>
      'Der Server hat kein gültiges Login-Ergebnis zurückgegeben.';

  @override
  String get errPlexSessionExpired =>
      'Ihre Anmeldung ist abgelaufen. Bitte melden Sie sich erneut bei Plex an.';

  @override
  String get errPlexServerUnreachable =>
      'Kann sich nicht mit diesem Plex-Server verbinden. Stellen Sie sicher, dass es online ist.';

  @override
  String errDlnaHttp(int status) {
    return 'DLNA Geräteanfrage fehlgeschlagen (HTTP $status).';
  }

  @override
  String get errDlnaForeignHost =>
      'Das Gerät DLNA gab eine Adresse auf einem anderen Host zurück.';

  @override
  String get errDlnaNotMediaServer =>
      'Dieses Gerät ist kein Media-Server (kein Content Directory-Dienst).';

  @override
  String get errChooseFolder => 'Bitte wählen Sie einen Ordner aus.';

  @override
  String get untitled => 'Untituliert';

  @override
  String get errChooseVideoOrAudio =>
      'Bitte wählen Sie ein Video- oder Audioelement aus.';

  @override
  String get errNoPlayableAddress =>
      'Dieser Artikel hat keine spielbare Adresse.';

  @override
  String get plexPartMedia => 'Medien';

  @override
  String get errPathOutsideRoot =>
      'Der Pfad befindet sich außerhalb der konfigurierten Wurzel.';

  @override
  String get errOutsideScope =>
      'Dieser Ordner befindet sich außerhalb des Bereichs, auf den diese Verbindung zugreifen kann.';

  @override
  String get errAttachmentTooLarge => 'Anschluss zu groß';

  @override
  String errServiceAccessDenied(String service, int status) {
    return '$service Zugriff verweigert (HTTP $status). Überprüfen Sie den Benutzernamen und das Passwort.';
  }

  @override
  String get errFileNotFound => 'Die Datei oder der Ordner existiert nicht.';

  @override
  String errServiceRequestFailed(String service, int status) {
    return '$service Anfrage fehlgeschlagen (HTTP $status).';
  }

  @override
  String get errFtpRefused => 'Der Server FTP lehnte die Verbindung ab.';

  @override
  String get errFtpLogin =>
      'FTP Anmeldung fehlgeschlagen. Überprüfen Sie den Benutzernamen und das Passwort.';

  @override
  String get errFtpNoBinary =>
      'Der Server FTP unterstützt keine binären Transfers.';

  @override
  String get errPathChars => 'Der Weg enthält ununterstützte Charaktere.';

  @override
  String get errFtpNoPassive =>
      'Der Server FTP unterstützt keinen passiven Modus.';

  @override
  String get errFolderNotFoundOrDenied =>
      'Der Ordner existiert nicht oder Sie haben keinen Zugriff.';

  @override
  String get errFtpList => 'FTP konnte den Ordner nicht auflisten.';

  @override
  String get errFtpNoResume =>
      'Der FTP-Server unterstützt keine Wiederaufnahme, daher ist die Suche nicht verfügbar.';

  @override
  String get errFtpRead => 'Ich kann diese Datei FTP nicht lesen.';

  @override
  String get errFtpNoSize =>
      'Der FTP-Server berichtete nicht über die Dateigröße, sodass er nicht abspielen kann.';

  @override
  String get errSftpLogin =>
      'SFTP Anmeldung fehlgeschlagen. Überprüfen Sie den Benutzernamen und das Passwort.';

  @override
  String get errSftpDisabled => 'SFTP ist auf dem Server nicht aktiviert.';

  @override
  String get errPathDenied => 'Keine Genehmigung für den Zugang zu diesem Weg.';

  @override
  String get errSftpRequest => 'SFTP Anfrage gescheitert.';

  @override
  String get errSftpConnect => 'SFTP Verbindung gescheitert.';

  @override
  String get errSftpPlay => 'Kann diese Datei SFTP nicht wiedergeben.';

  @override
  String get errChooseFile => 'Bitte wählen Sie eine Datei aus.';

  @override
  String get errConnectionClosed => 'Die Verbindung ist geschlossen.';

  @override
  String get errUnsafeResourceUrl =>
      'Der Mediendienst hat eine unsichere Ressourcenadresse zurückgegeben.';

  @override
  String errMediaServerHttp(int status) {
    return 'Mediendienstanfrage fehlgeschlagen (HTTP $status). Überprüfen Sie die Adresse und die Anmeldeinformationen.';
  }

  @override
  String get errServerArtworkUnavailable =>
      'Server artwork ist nicht verfügbar';

  @override
  String get errImageTooLarge => 'Bild zu groß';

  @override
  String get errNoPlayableVersion =>
      'Dieses Medium hat keine spielbare Version.';

  @override
  String get errReselectVersion =>
      'Gehen Sie in die Bibliothek zurück und wählen Sie eine Version erneut aus.';

  @override
  String get errServerIdentityMismatch =>
      'Die Identität des Serverelements entspricht nicht';

  @override
  String plexPartLabel(int index, String container) {
    return 'Datei $index · $container';
  }

  @override
  String get errNoPlayableFile => 'Dieses Medium hat keine spielbare Datei.';

  @override
  String get errMultiPartUnsupported =>
      'Dieses Medium hat mehrere Versionen oder Teile, die noch nicht direkt abgespielt werden können.';

  @override
  String get errMetadataNotThisServer =>
      'Die Metadatenabfrage gehört nicht zu dieser Serverinstanz';

  @override
  String get errArtworkNotThisServer =>
      'Das Kunstwerk gehört nicht zu dieser Serverinstanz';

  @override
  String get srcFieldFolder => 'Ordner';

  @override
  String get srcFieldWorkgroup => 'Die Arbeitsgruppe (optional)';

  @override
  String get srcFieldRegion => 'Die Region (optional)';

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
      'Der Pfad befindet sich außerhalb des konfigurierten SMB-Teils.';

  @override
  String get errSmbListShares =>
      'Geben Sie den Weg zum freigegebenen Ordner unter \"Erweiterte\" ein und versuchen Sie es erneut.';

  @override
  String get errSmbPlay => 'Kann diese Datei SMB nicht wiedergeben.';

  @override
  String get errAttachmentNotFound => 'Anhang nicht gefunden';

  @override
  String get errInvalidFileName => 'Invalid Dateiname.';

  @override
  String get errUnknownWriteShare =>
      'Ich kann nicht feststellen, welcher Teil zu schreiben ist.';

  @override
  String get errOpenPlayXFolderBlocked =>
      'Eine Datei mit dem gleichen Namen existiert im Share, so dass der OpenPlayX-Ordner nicht erstellt werden kann.';

  @override
  String get errTooManySameName =>
      'Zu viele Dateien mit dem gleichen Namen. Zuerst den Ordner OpenPlayX hochladen.';

  @override
  String get errTempNameConflict =>
      'Datei-Namenkonflikt vorübergehend. Bitte versuchen Sie es erneut.';

  @override
  String get errUploadIncomplete =>
      'Der Upload war unvollständig; die temporäre Datei wurde entfernt.';

  @override
  String get errSmbWrite =>
      'Das Schreiben auf SMB ist gescheitert. Stellen Sie sicher, dass das Konto in diesem Teil schreiben kann.';

  @override
  String get errAttachmentTypeOrLimit =>
      'Nicht unterstütztes Anhangstyp oder Lesebegrenzung';

  @override
  String get errSourceMissing =>
      'Die Medienquelle existiert nicht oder ihre Konfiguration ist unvereinbar.';

  @override
  String get errSourceKindChange =>
      'Der Quelltyp kann während der Bearbeitung nicht geändert werden.';

  @override
  String get errTokenRequired => 'Bitte geben Sie den Access Token ein.';

  @override
  String get srcStatusDisabled => 'Behinderten';

  @override
  String get srcStatusReady => 'Bereit';

  @override
  String get srcStatusFailed => 'Verbindung fehlgeschlagen';

  @override
  String get srcStatusInitialized => 'Bereit zum Testen der Verbindung';

  @override
  String get srcStatusSaved => 'Gespeichert · noch nicht geprüft';

  @override
  String get errArtworkCacheLimit =>
      'Nicht unterstützte Cache-Limit für Bilder.';

  @override
  String get errExtensions =>
      'Dateiendungen können nur Buchstaben, Ziffern - und + bis zu 256 enthalten.';

  @override
  String get errSourceDisabled =>
      'Die Medienquelle ist deaktiviert; ihre Konfiguration wird beibehalten.';

  @override
  String get errPluginDisabled =>
      'Dieses Plugin ist deaktiviert; Instance-Einstellungen werden beibehalten.';

  @override
  String get errTokenExpired =>
      'Der Token ist abgelaufen. Bitte aktualisieren Sie die Credentials.';

  @override
  String get errReselectLocalFolder =>
      'Wählen Sie den lokalen Ordner erneut aus, um den Zugriff wiederherzustellen.';

  @override
  String get errCredentialsUnavailable =>
      'Benutzerkennungen sind nicht verfügbar. Melden Sie sich erneut an oder aktualisieren Sie sie.';

  @override
  String get errInstanceChanged =>
      'Die Instanz-Einstellungen haben sich geändert. Bitte versuchen Sie es erneut.';

  @override
  String get errRequestTimedOut => 'Der Antrag ist zeitlich ausgeschlossen.';

  @override
  String get errSourceUnreachable =>
      'Sie können die Medienquelle nicht erreichen. Überprüfen Sie die Adresse, Berechtigungen und Anmeldeinformationen.';

  @override
  String get errInvalidPaging => 'Invalid Paging Parameter eingeben.';

  @override
  String get errInvalidSearchPaging => 'Ungültige Suche oder Paging';

  @override
  String get errSearchUnsupported => 'Diese Quelle unterstützt die Suche nicht';

  @override
  String get errMetadataUnsupported =>
      'Diese Quelle unterstützt kein Metadaten-Lookup';

  @override
  String get errAttachmentsUnsupported =>
      'Diese Quelle unterstützt nicht Lesen Anhänge';

  @override
  String get errWriteUnsupported =>
      'Diese Quelle unterstützt das Schreiben nicht.';

  @override
  String get errWriteTimeout =>
      'Temporäre Dateien, die mit .openplayx- beginnen, können auf dem Server bleiben.';

  @override
  String get errSourceProxyMissing =>
      'Dieser Remote-Dienst ist im aktuellen Raum nicht verfügbar. Überprüfen Sie den Dienst und aktualisieren Sie in Einstellungen → Remote Access.';

  @override
  String get errReloadBeforeTest =>
      'Laden Sie die Konfiguration vor dem Testen erneut ein.';

  @override
  String get errTestTimeout => 'Der Verbindungstest ist abgeschlossen.';

  @override
  String get errTestFailed =>
      'Verbindungstest fehlgeschlagen. Überprüfen Sie die Adresse, Berechtigungen und Anmeldeinformationen.';

  @override
  String get errManualScanDisabled =>
      'Manuelles Datei-Scannen ist für diese Quelle nicht aktiviert.';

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
  String get credNotRequired => 'Keine Konto-Kreditierung erforderlich';

  @override
  String get credMissing => 'Fehlende Credentials';

  @override
  String get credConfigured => 'Credentials gespeichert · noch nicht überprüft';

  @override
  String get credExpiring => 'Token läuft innerhalb von 7 Tagen aus';

  @override
  String get credExpired => 'Token abgelaufen';

  @override
  String get credRejected =>
      'Authentifizierung fehlgeschlagen · Zugangsdaten aktualisieren';

  @override
  String get credVerified => 'Verbindung überprüft';

  @override
  String get errConfigDbTooNew =>
      'Die lokale Konfigurationsdatenbank stammt von einer neueren Version. Bitte aktualisieren Sie die App.';

  @override
  String get errConfigVersionKept =>
      'Inkompatible Konfigurationsversion; die ursprünglichen Daten werden beibehalten.';

  @override
  String get errInstanceMetaMismatch =>
      'Die Instanzkonfiguration entspricht nicht den Metadaten.';

  @override
  String get errInstanceQuarantined =>
      'Die Instanzkonfiguration ist unvereinbar oder beschädigt; sie wurde isoliert und die ursprünglichen Daten wurden beibehalten.';

  @override
  String get errInstanceNoOverwrite =>
      'Eine Instanzkonfiguration mit einer inkompatiblen Version kann nicht übergeschrieben werden.';

  @override
  String get errConfigChangedElsewhereEdit =>
      'Die Konfiguration wurde in einem anderen Fenster geändert.';

  @override
  String get errConfigChangedDelete =>
      'Die Konfiguration wurde aktualisiert. Laden Sie vor dem Löschen neu.';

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
      'Die Serie oder die Saison Identitätskonflikte';

  @override
  String get errInfoChangedReload =>
      'Die Angaben wurden geändert. Laden Sie sie erneut und versuchen Sie es noch einmal.';

  @override
  String get errWorkIdConflict =>
      'Arbeit ID Konflikt; manuelle Bestätigung erforderlich';

  @override
  String get errInvalidFieldValue => 'Invalid Feldwert';

  @override
  String get errPosterNotThisWork => 'Das Poster gehört nicht zu diesem Werk';

  @override
  String get errRemoteConfigVersion =>
      'Die Remote-Access-Konfiguration enthält eine inkompatible Version oder unbekannte Felder.';

  @override
  String get errRemoteOutboundCredential =>
      'Enthalten Sie sowohl die \"Outbound\" -Einstellung als auch ihre Credentials.';

  @override
  String get errRemoteUuidPlacement =>
      'Die UUID kann nur in der Credential gespeichert werden.';

  @override
  String get errRemoteCredentialInvalid => 'Invalid Remote Credential.';

  @override
  String get errRemoteProxiesInvalid =>
      'Proxy-Namen müssen nicht leer und einzigartig sein, und remotePort muss ein gültiger Port sein.';

  @override
  String get errRemotePolicyUnsupported =>
      'Die Remote Connection Policy wird nicht unterstützt.';

  @override
  String get errRemoteLanNeedsHttps =>
      'Für den automatischen LAN-Zugriff benötigen Sie einen HTTPS-Endpunkt und ein vereintes Zertifikat SHA-256.';

  @override
  String get errRemoteUnknownField => 'Unbekanntes Fernzugriffsfeld.';

  @override
  String get errRemoteChooseProxy =>
      'Wählen Sie den Proxy, den Sie für den Remote-Zugriff verwenden möchten.';

  @override
  String get errRemoteEndpoint =>
      'Remote-Zugriff erfordert einen gültigen HTTP(S) oder SMB Service-Endpunkt.';

  @override
  String get errRemoteProxyRef =>
      'Überprüfen Sie den Proxy-Namen, remotePort und die Referenz für Anmeldeinformationen.';

  @override
  String get errRemoteProxyHost =>
      'Ungültiger Proxy-Host oder Konfigurationslänge.';

  @override
  String get errRemoteTlsName => 'Invalid Proxy TLS Servername.';

  @override
  String get errRemoteNeedsVless =>
      'Pairing benötigt einen VLESS TLS/REALITY Ausgang mit Zertifikatüberprüfung.';

  @override
  String get errRemoteCaPrivateKey =>
      'Die Konfiguration CA kann keinen privaten Schlüssel enthalten.';

  @override
  String get errRemoteRealityPublic =>
      'Der REALITY Client speichert nur öffentliche Parameter.';

  @override
  String get errRemoteAuthHeader =>
      'Transport auth-Überschriften können nicht in die öffentliche Routenkonfiguration eingegeben werden.';

  @override
  String get errRemoteTlsField =>
      'Konfigurationsfeld TLS wird nicht unterstützt.';

  @override
  String get errRemoteConfigTooLarge => 'Die Konfiguration ist zu groß.';

  @override
  String get errRemoteInvalidJson =>
      'Ungültig JSON. Fügen Sie die vollständigen Einstellungen ein, die von Relay exportiert wurden.';

  @override
  String get errRemoteAppConfigShape =>
      'Die App-Konfiguration muss ein JSON-Objekt sein, das nur „outbound“ (Objekt) und „proxies“ (Array) enthält.';

  @override
  String get errRemoteProxyShape =>
      'Jeder Proxy muss nur „Name“ (String) und „remotePort“ (Port) haben.';

  @override
  String get errRemoteProxiesEmpty =>
      'Proxys können nicht leer sein und Namen müssen einzigartig sein.';

  @override
  String get errRemoteOutsideEndpoint =>
      'Die Anfrage befindet sich außerhalb des autorisierten Servicecenter.';

  @override
  String get errRemoteCertMismatch =>
      'Das Servicecertifikat entspricht nicht der gepaarten Identität.';

  @override
  String get errRemoteOutsidePaired =>
      'Die Verbindung befindet sich außerhalb des Paarungsdienstes.';

  @override
  String get errRemoteLanUnreachable =>
      'Der LAN Service ist unerreichbar oder fehlgeschlagene Identitätsprüfung.';

  @override
  String get errRemoteCellularBlocked =>
      'Der Remote-Zugriff über Mobilfunk ist deaktiviert oder das aktuelle Netzwerk kann nicht bestimmt werden.';

  @override
  String get errRemoteCellularUnknown =>
      'Der Zellstatus konnte nicht bestimmt werden, so dass die Fernverbindung blockiert wurde.';

  @override
  String get errRemoteNoCore =>
      'Dieses Build fehlt der Remote-Verbindungskern. Installieren Sie ein Build, das sing-box enthält.';

  @override
  String get errRemoteNativeConfigTooLarge =>
      'Die Konfiguration der Remote-Verbindung ist zu groß.';

  @override
  String get errRemoteCoreStart =>
      'Der Remote-Kern konnte nicht starten. Überprüfen Sie die Routenkonfiguration.';

  @override
  String get rtDisabled => 'Behinderten';

  @override
  String get rtUnchecked => 'nicht überprüft';

  @override
  String get rtStarting => 'Beginnend';

  @override
  String get rtBlocked => 'Aufmerksamkeit braucht';

  @override
  String get rtError => 'Fehlern';

  @override
  String get rtDraining => 'Beenden Sie auf';

  @override
  String get healthLastOk => 'Letzte Verbindung gelungen';

  @override
  String get healthLocal => 'Dieses Gerät';

  @override
  String get plgDraining =>
      'Neue Anrufe blockiert; Warten auf Wiedergabe oder Aufgaben zu beenden';

  @override
  String plgDependencyBlocked(String name) {
    return 'Die Abhängigkeit „$name“ ist deaktiviert oder nicht verfügbar';
  }

  @override
  String get plgNoInstanceAdded => 'Keine Verbindung noch hinzugefügt';

  @override
  String get plgAllInstancesDisabled => 'Alle Verbindungen sind deaktiviert';

  @override
  String get plgInstanceFailing => 'Eine Verbindung scheitert';

  @override
  String get plgSomeInstancesBlocked =>
      'Manche Verbindungen brauchen Aufmerksamkeit';

  @override
  String get plgNfoInstance => 'Regeln der angrenzenden Datei';

  @override
  String get plgNoTmdb => 'Dieser Build enthält nicht TMDB Einstellungen';

  @override
  String get plgTmdbInstance => 'TMDB Einrichtungen';

  @override
  String get plgTmdbNoToken => 'Kein Zugriffstoken konfiguriert';

  @override
  String get plgNoFfmpeg =>
      'Diese Plattform oder Build beinhaltet keine FFmpeg Medienverarbeitung';

  @override
  String get plgFfmpegInstance => 'Verarbeitung auf dem Gerät';

  @override
  String get plgModelNotConfigured => 'Kein Modell oder Schlüssel konfiguriert';

  @override
  String get plgNoSources => 'Dieses Build enthält keine Medienquellen';

  @override
  String get plgNoAsr => 'Dieses Build enthält keine Spracherkennung';

  @override
  String plgModelDetail(String model) {
    return 'Modell $model';
  }

  @override
  String get plgLocalAsrUnavailable =>
      'Lokaler Erkennungsmotor nicht verfügbar';

  @override
  String get errTmdbTokenRequired => 'TMDB-Lesezugriffstoken einrichten';

  @override
  String get errQueryCancelled => 'Die Abfrage wurde abgesagt';

  @override
  String get errTmdbResponseTooLarge => 'Die Antwort TMDB ist zu groß';

  @override
  String get errTmdbAuth =>
      'TMDB Authentifizierung fehlgeschlagen. Aktualisieren des Tokens';

  @override
  String get errTmdbNotFound => 'Der Artikel TMDB existiert nicht';

  @override
  String get errTmdbRateLimited =>
      'Zu viele TMDB Anfragen. versuchen Sie es später noch einmal.';

  @override
  String get errTmdbUnavailable => 'TMDB ist vorübergehend nicht verfügbar';

  @override
  String get errTmdbRequestFailed => 'TMDB Anfrage fehlgeschlagen';

  @override
  String get errTmdbInvalidResponse => 'Ungültiges Antwortformat TMDB';

  @override
  String get errTmdbUnreachable =>
      'Keine Verbindung zu TMDB. Überprüfen Sie das Netzwerk';

  @override
  String get errTmdbNoAttachments => 'TMDB liest keine Quellanhänge';

  @override
  String get errTmdbInvalidIds => 'Invalid TMDB ID oder Saison/Episode Nummer';

  @override
  String get errIdentifySeriesFirst =>
      'Identifizieren Sie zuerst die Serie, dann wählen Sie die Saison und Folge';

  @override
  String get errTmdbRefRequired =>
      'Zum Abrufen der Angaben ist eine TMDB-Referenz erforderlich.';

  @override
  String get errTmdbInvalidIdentity => 'Invalid TMDB Identität oder Titel';

  @override
  String get errNfoRefRequired =>
      'Zum Lesen der NFO-Angaben ist eine Anhangreferenz erforderlich.';

  @override
  String get errNfoParse => 'Ich konnte nicht die NFO löschen';

  @override
  String get errNfoTooLarge => 'Der NFO ist größer als 1 MiB';

  @override
  String get errNfoDtd =>
      'DTD und Unternehmenserklärungen sind in NFO nicht erlaubt';

  @override
  String get errNfoTooManyNodes => 'Der NFO hat zu viele Knoten';

  @override
  String get errNfoTooDeep => 'Der NFO ist zu tief eingebettet';

  @override
  String get errNfoType => 'Nicht unterstützt NFO Artikelart';

  @override
  String get errNfoFieldTooLong => 'Ein Feld NFO ist zu lang';

  @override
  String get errInvalidMetadataQuery => 'Invalid Metadaten-Abfrage Parameter';

  @override
  String get errMetadataQueryUnsupported =>
      'Diese Metadateninstanz unterstützt diese Abfrage nicht';

  @override
  String get errMediaKindUnsupported =>
      'Metadaten für diesen Medientyp werden nicht unterstützt';

  @override
  String get errBackgroundIdentify =>
      'Hintergrund-Identifikation fehlgeschlagen';

  @override
  String get errQueryStale => 'Die Abfrage ist abgelaufen oder wurde storniert';

  @override
  String get errTmdbConfigChanged => 'Die TMDB Einstellungen wurden geändert';

  @override
  String get errRequeryCandidates => 'Wieder auf der Suche nach Kandidaten';

  @override
  String get errChooseEpisodeFirst =>
      'Wählen Sie zuerst eine bestimmte Saison und Episode aus';

  @override
  String get errCandidateNotThisQuery =>
      'Der Kandidat gehört nicht zu dieser Abfrage';

  @override
  String get errDetailIdentityMismatch => 'Detailidentität passt nicht';

  @override
  String get errReloadCandidates => 'Die Kandidaten neu aufladen';

  @override
  String get errInvalidLocalCandidate => 'Invalid lokaler Kandidat';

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
  String get errInvalidYear => 'Invalidität Jahr';

  @override
  String get catSourceBrowse => 'Browse Folders';

  @override
  String get catSourceBrowseDesc =>
      'Liste der Ordner und Dateien dieser Quelle';

  @override
  String get catSourceResolve => 'Spielen Sie';

  @override
  String get catSourceResolveDesc =>
      'Geben Sie das ausgewählte Element an den Spieler, streng an seine Instanz gebunden';

  @override
  String get catSourceAttachments => 'Lesen Sie Anhänge';

  @override
  String get catSourceAttachmentsDesc =>
      'Lesen von kleinen Dateien wie NFO und externen Untertiteln (größe begrenzt)';

  @override
  String get catSearchMedia => 'Suche nach Medien';

  @override
  String get catSearchMediaDesc => 'Suche nach Filmen und Shows auf dem Server';

  @override
  String get catMetadataLookup => 'Metadaten';

  @override
  String get catMetadataLookupDesc =>
      'Metadaten lesen, die vom Media Server organisiert werden';

  @override
  String get catSourceWrite => 'Neue Dateien schreiben';

  @override
  String get catSourceWriteDesc =>
      'Speichern von App-Clips und externen Downloads als neue Dateien in einem Quellordner; nie überschreibt vorhandene Dateien und erfordert Bestätigung';

  @override
  String get catSummaryLocal => 'Ordner auf diesem Gerät oder montiert';

  @override
  String get catSummarySmb => 'Windows-Aktien und NAS SMB Aktien';

  @override
  String get catSummaryWebdav => 'WebDAV Cloud-Laufwerke oder NAS Ordner';

  @override
  String get catSummaryFtp => 'FTP Serverordner';

  @override
  String get catSummarySftp => 'Serverordner über SSH';

  @override
  String get catSummaryS3 => 'S3-kompatible Objektspeicherbehälter';

  @override
  String get catSummaryPlex => 'Plex Medienserver';

  @override
  String get catSummaryJellyfin => 'Jellyfin Medienserver';

  @override
  String get catSummaryEmby => 'EMBY Media Server Anzeigen';

  @override
  String get catSummaryDlna => 'DLNA Media-Server im lokalen Netzwerk';

  @override
  String get catDataLocal => 'Lesen Sie nur die Ordner, die Sie autorisieren.';

  @override
  String get catDataRemote =>
      'Die App verbindet sich von diesem Gerät zum Server, den Sie konfiguriert haben; Datei- und Ordnernamen erscheinen in AI-Chats (nur wenn AI-Nutzung erlaubt ist).';

  @override
  String get catNfoName => 'NFO Metadaten';

  @override
  String get catNfoSummary =>
      'Lesen von .nfo-Dateien, die neben Ihren Videos gespeichert sind';

  @override
  String get catNfoToggle =>
      'Klare importierte Informationen in „Importierte Medieninformationen“. Automatisches Suchen hat keinen separaten Switch.';

  @override
  String get catNfoCap => 'Lokale Metadaten';

  @override
  String get catNfoCapDesc =>
      'Treffen Sie Filmdetails mit den nahe gelegenen NFO Dateien';

  @override
  String get catTmdbSummary =>
      'Filme und Serien in The Movie Database nachschlagen';

  @override
  String get catTmdbToggle =>
      'Entfernen Sie den Zugriffstoken, um die Verwendung von TMDB zu beenden.Automatisches Suchen hat keinen separaten Switch.';

  @override
  String get catTmdbData =>
      'Suchanfragen senden den geprüften Titel und das Jahr an TMDB, niemals Dateiinhalte.';

  @override
  String get catTmdbCap => 'Suche nach Metadaten';

  @override
  String get catTmdbCapDesc =>
      'Suche und matche Filme und Shows; der Gastgeber schreibt';

  @override
  String get catFfmpegName => 'FFmpeg Medienverarbeitung';

  @override
  String get catFfmpegSummary =>
      'Snapshots, Sondern, Transcodieren und Audio-Extraktion';

  @override
  String get catFfmpegData =>
      'Verarbeitet Medien auf diesem Gerät; Die Ausgabe wird im App-Ordner gespeichert.';

  @override
  String get catProbe => 'Probieren';

  @override
  String get catProbeDesc => 'Lesen Sie Dauer, Codecs und Tracks';

  @override
  String get catTranscode => 'Transkodieren';

  @override
  String get catTranscodeDesc =>
      'Transcode zu einer neuen Datei mit einer Voreinstellung';

  @override
  String get dvHdr10LossWarning =>
      'Export nur in HDR10. Dolby-Vision-Metadaten und Erweiterungsschicht wurden entfernt. FEL-Details gehen verloren.';

  @override
  String get catDetectSkips => 'Entdecken Sie Intros und andere';

  @override
  String get catDetectSkipsDesc =>
      'Vergleichen Sie saisonalen Audio lokal und korrigieren Sie Skip-Intervalle';

  @override
  String get skipIntro => 'Skip Intro';

  @override
  String get skipOutro => 'Schiff andere';

  @override
  String get skipAdjust => 'Skip Intervall anpassen';

  @override
  String get skipStartHere => 'Set Start auf die aktuelle Position';

  @override
  String get skipEndHere => 'Beenden Sie die aktuelle Position';

  @override
  String get skipDismiss => 'Für diese Wiedergabe ausblenden';

  @override
  String get catExtractSubtitle => 'Auszug aus Untertiteln';

  @override
  String get catExtractSubtitleDesc =>
      'Exportieren von eingebetteten Text- oder Bitmap-Untertitelspuren';

  @override
  String get catExtractAudio => 'Auszug aus Audio';

  @override
  String get catExtractAudioDesc =>
      'Exportieren einer Audiospur zur Erkennung oder Speicherung';

  @override
  String get catSnapshot => 'Standbild';

  @override
  String get catSnapshotDesc => 'Erfassen des Rahmens zu einer bestimmten Zeit';

  @override
  String get catAsrName => 'Anerkennung der Sprache';

  @override
  String get catAsrSummary =>
      'Generieren von Original-Sprach-Subtiteln und Transkripten für Videos';

  @override
  String get catAsrCapDesc =>
      'Generieren Sie Original-Sprache Untertitel / Transkripte; keine Übersetzung';

  @override
  String get catLlmName => 'Chat Modell';

  @override
  String get catLlmSummary =>
      'Bereitstellt das große Sprachmodell für den AI-Assistent';

  @override
  String get catLlmToggle =>
      'Konfigurieren oder löschen Sie das Modell unter „AI und Modelle“; es erstellt niemals Argumentationstools, die sich selbst nennen.';

  @override
  String get catLlmData =>
      'Chat-Inhalte, Seitenübersicht und Werkzeugergebnisse werden an den konfigurierten Modelldienst gesendet, was Geld kosten kann.';

  @override
  String get catLlmCap => 'Chat Argumentation';

  @override
  String get catLlmCapDesc =>
      'Erstellen von Antworten und Tool-Anrufen für den AI-Assistent';

  @override
  String get catCategorySource => 'Medienquellen';

  @override
  String get catCategoryMetadata => 'Metadaten';

  @override
  String get catCategoryMediaProcessing => 'Medienverarbeitung';

  @override
  String get catCategorySpeech => 'Untertitel Anerkennung';

  @override
  String get catLocationNetwork => 'Netzwerklager';

  @override
  String get catLocationSelfHosted => 'Selbstverwaltungsservice';

  @override
  String get catLocationCloudApi => 'Die Cloud API';

  @override
  String get webSearchPresetName => 'WEB Suche';

  @override
  String get webSearchCloudHint =>
      'Verwenden Sie die OpenPlayX Websuche ohne einen API-Schlüssel.';

  @override
  String get errAssistantConfig =>
      'Geben Sie eine gültige HTTPS-API-Basis-URL, ein Modell und ein Ausgabelimit von 128 bis 16384 ein. HTTP ist nur für einen Server auf diesem Gerät zulässig, etwa http://localhost:11434/v1';

  @override
  String get errExtRootAddress =>
      'Geben Sie die Basisadresse des Dienstes ein, z. B. https://bt.example.com';

  @override
  String get errExtHttpsRequired =>
      'Öffentliche Adressen müssen HTTPS verwenden; HTTP ist nur für LAN oder lokale Adressen erlaubt';

  @override
  String get errExtTokenRequired => 'Bitte geben Sie den Access Token ein';

  @override
  String get errExtTimeout => 'Zeitüberschreitung bei der Verbindung';

  @override
  String get errExtUnreachable => 'Keine Verbindung zu dieser Adresse';

  @override
  String get errExtConnectorKeyMissing =>
      'Kein Zugriffstoken auf diesem Gerät. Geben Sie einen hier ein oder lassen Sie diesen Connector Passwörter synchronisieren.';

  @override
  String get errExtTls => 'TLS Zertifikatsprüfung fehlgeschlagen';

  @override
  String get errExtTooLarge => 'Der Service hat zu viele Daten zurückgegeben';

  @override
  String errExtRejected(String reason) {
    return 'Der Dienst lehnte die Anfrage ab: $reason';
  }

  @override
  String errExtError(String code) {
    return 'Der Service hat einen Fehler zurückgegeben ($code)';
  }

  @override
  String get errExtTokenInvalid => 'Invalid Zugriff Token';

  @override
  String get errExtNoMcp => 'Diese Adresse bietet kein MCP Endpunkt';

  @override
  String get errArtworkCancelled => 'Image Loading wurde abgesagt';

  @override
  String get errArtworkQuota => 'Kein ausreichender Bildcache-Raum';

  @override
  String get errArtworkUnauthorized => 'Bildadresse nicht autorisiert';

  @override
  String get errArtworkTypeSize => 'Ungültiger Bildtyp oder -größe';

  @override
  String get errArtworkEmptyOrLarge => 'Das Bild ist leer oder zu groß';

  @override
  String get errArtworkContentType => 'Nicht unterstützte Bildinhalte';

  @override
  String get errArtworkDecodeSize => 'Das entschlüsselte Bild ist zu groß';

  @override
  String get errArtworkWait => 'Warten Sie, bis das Bild das Laden beendet';

  @override
  String get errLibraryClosing => 'Die Bibliothek schließt sich';

  @override
  String get errNameRequired => 'Bitte geben Sie einen Namen ein';

  @override
  String get errSeasonCycle =>
      'Die Quelle gab eine zirkuläre Saison / Episode-Beziehung zurück';

  @override
  String get errInvalidPagingShort => 'Invalid Paging';

  @override
  String get errTitleRequired => 'Bitte geben Sie einen Titel ein';

  @override
  String get errScanRunning => 'Ein Scan ist bereits im Gange.';

  @override
  String get errFileSourceMissing => 'Die Dateiquelle existiert nicht';

  @override
  String get errFileSourceDisabled => 'Die Dateiquelle ist deaktiviert';

  @override
  String get errSourceScanDisabled =>
      'Das Scannen ist für diese Quelle nicht aktiviert';

  @override
  String get errScanTooLarge => 'Der Scanbereich ist zu groß. Verengen Sie ihn';

  @override
  String get errScanBindingChanged =>
      'Die Verbindung oder die Dateiquelle hat sich geändert. Scan erneut.';

  @override
  String get errSourceIdentityMismatch => 'Quellenidentität passt nicht';

  @override
  String get errSourceCursorStuck => 'Der Quellseite-Cursor ging nicht voran';

  @override
  String get errScanIncomplete =>
      'Der Scan ist nicht abgeschlossen. Überprüfen Sie die Quelle und versuchen Sie es erneut';

  @override
  String get aiToolContextGet => 'Aktuelle Seite lesen';

  @override
  String get aiToolSourceList => 'Liste der Medienquellen';

  @override
  String get aiToolSourceBrowse => 'Browse Follower';

  @override
  String get aiToolLibraryQuery => 'Wünsche Bibliothek';

  @override
  String get aiToolMediaGet => 'Medieninformationen anzeigen';

  @override
  String get aiToolNfoRead => 'NFO Metadaten lesen';

  @override
  String get aiToolSearchMedia => 'Suche nach Medien';

  @override
  String get aiToolProgressQuery => 'Beobachten Sie den Fortschritt';

  @override
  String get aiToolPlaybackGet => 'Wiedergabestatus abrufen';

  @override
  String get aiToolPlaybackOpen => 'Wiedergabe öffnen';

  @override
  String get aiToolPlaybackPause => 'Pause';

  @override
  String get aiToolPlaybackResume => 'Wiedergabe fortsetzen';

  @override
  String get aiToolPlaybackStop => 'Wiedergabe stoppen';

  @override
  String get aiToolPlaybackSeek => 'Suche nach';

  @override
  String get aiToolPlaybackSetSpeed => 'Geschwindigkeit festlegen';

  @override
  String get aiToolPlaybackSetVolume => 'Volumen festlegen';

  @override
  String get aiToolPlaybackSetSubtitle => 'Setze Untertitel';

  @override
  String get aiToolMediaProcessingCapabilities =>
      'Query Media Verarbeitung Fähigkeiten';

  @override
  String get aiToolMediaProbe => 'Analyse der Medien';

  @override
  String get aiToolMediaTranscode => 'Transcode / Clip';

  @override
  String get aiToolMediaExtractAudio => 'Auszug aus Audio';

  @override
  String get aiToolMediaSnapshot => 'Standbild';

  @override
  String get aiToolMediaSaveToSource => 'In der Quelle speichern';

  @override
  String get aiToolTaskGet => 'Query Verarbeitungsaufgabe';

  @override
  String get aiToolTaskList => 'Liste der Verarbeitungsarbeiten';

  @override
  String get aiToolTaskCancel => 'Bearbeitungsaufgabe abbrechen';

  @override
  String get aiToolTaskRetry => 'Retry Verarbeitungsaufgabe';

  @override
  String get aiToolSpeechRecognitionStatus => 'Query Spracherkennung Status';

  @override
  String get aiToolSubtitleGenerate => 'Untertitel erkennen';

  @override
  String get aiToolTranscriptGenerate => 'Generieren von Transkripten';

  @override
  String get aiToolSubtitleTaskGet => 'Query Subtitle Aufgabe';

  @override
  String get aiToolSubtitleTaskCancel => 'Untertitel Aufgabe abbrechen';

  @override
  String get aiToolSubtitleSave => 'Untertitel speichern';

  @override
  String get aiToolPluginStatus => 'Plugin Status ansehen';

  @override
  String get aiToolMcpTavilyWebSearch => 'WEB Suche';

  @override
  String get aiToolWebFetch => 'Lesen Sie die Webseite';

  @override
  String get aiArgQuery => 'Wünsche';

  @override
  String get aiArgUrl => 'URL';

  @override
  String get aiArgRange => 'Bereich';

  @override
  String get aiArgEnd => 'Ende';

  @override
  String get aiArgWholeMedia => 'Alle Medien';

  @override
  String get aiArgTime => 'Zeit';

  @override
  String get aiArgPosition => 'Positionierung';

  @override
  String get aiArgPreset => 'Vorwärts';

  @override
  String get aiArgLanguage => 'Sprache';

  @override
  String get aiArgFormat => 'Formate';

  @override
  String get aiArgSpeed => 'Geschwindigkeit';

  @override
  String get aiArgVolume => 'Volumen';

  @override
  String get aiArgSwitch => 'Wechseln';

  @override
  String get aiArgOff => 'aus';

  @override
  String get aiArgWait => 'warten';

  @override
  String get aiToolInput => 'EINGABE';

  @override
  String get aiToolOutput => 'AUSGABE';

  @override
  String get aiActivityThinking => 'Denken';

  @override
  String get aiActivityAnswering => 'Reagieren';

  @override
  String get aiActivityRunningDefault => 'Laufen';

  @override
  String get aiReasoningStreaming => 'Denken ...';

  @override
  String get aiReasoningDone => 'Denken';

  @override
  String get aiReasoningUnderSecond =>
      'Nachdenken für weniger als eine Sekunde';

  @override
  String get aiStillRunning => 'Die Aufgabe läuft immer noch im Hintergrund.';

  @override
  String get aiStatusQueued => 'Quadern';

  @override
  String get aiStatusPreparing => 'Vorbereitung';

  @override
  String get aiStatusRunning => 'Laufen';

  @override
  String get aiStatusCancelling => 'Annullierung';

  @override
  String get aiStatusSucceeded => 'gelungen';

  @override
  String get aiStatusFailed => 'gescheitert';

  @override
  String get aiStatusCancelled => 'abgesagt';

  @override
  String get aiStatusInterrupted => 'unterbrochen';

  @override
  String get aiStageExtracting => 'extrahieren';

  @override
  String get aiStageUploading => 'Hochladen';

  @override
  String get aiStageQueued => 'Quadern';

  @override
  String get aiStageTranscribing => 'Transkription';

  @override
  String get aiStageFormatting => 'Formatieren';

  @override
  String aiArgWaitValue(String seconds) {
    return 'Warten ≤${seconds}s';
  }

  @override
  String aiStepPreparing(String name) {
    return 'Vorbereitung $name ...';
  }

  @override
  String aiStepRunning(String name) {
    return 'Ausführen $name ...';
  }

  @override
  String aiStepWaiting(String name) {
    return 'Wollen Sie $name kaufen?';
  }

  @override
  String aiStepFailed(String name) {
    return '$name fehlgeschlagen';
  }

  @override
  String aiStepCancelled(String name) {
    return 'Abgesagt $name';
  }

  @override
  String aiShowAll(int count) {
    return 'Zeigen Sie alle ($count Zeichen)';
  }

  @override
  String aiActivityPreparingTool(String name) {
    return 'Vorbereitung: $name';
  }

  @override
  String aiActivityTool(String name) {
    return 'Laufzeit: $name';
  }

  @override
  String aiActivityConfirm(String name) {
    return 'Auf Sie warten: $name';
  }

  @override
  String aiStepNumber(int step) {
    return 'Schritte $step';
  }

  @override
  String aiReasoningSeconds(int seconds) {
    return 'Gedacht für $seconds Sekunden';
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
  String get cloudJianguoyun => 'Jiangsuun';

  @override
  String get cloud123 => '123 Cloud-Fahrer';

  @override
  String get cloudJianguoyunHelp =>
      'Verwenden Sie Ihr Konto und ein Passwort für eine App von Drittanbietern. Der Standard-WebDAV-Ordner kann geändert werden.';

  @override
  String get cloud123Help =>
      'Aktivieren Sie zuerst WebDAV in Ihrem 123-Konto. Geben Sie die genaue URL und die Zugangsdaten aus der offiziellen Konsole ein. Die Verfügbarkeit hängt von Ihrem Tarif ab.';

  @override
  String get cloudPreset => 'WebDAV vorbestellen';

  @override
  String get cloudCustom => 'Eigener WebDAV-Dienst';

  @override
  String get catSummaryCloudDrive =>
      'Durchsuchen und Spielen von Dateien in Ihrer Cloud-Laufwerk.';

  @override
  String get cloudSignIn => 'Melden Sie sich mit Browser an';

  @override
  String get cloudSignInHelp =>
      'Wählen Sie den unten stehenden Root-Ordner aus. Um OneDrive vollständig zu deaktivieren, entfernen Sie diese App auch in Ihren Microsoft-Konto-Berechtigungen.';

  @override
  String get cloudNotConfigured =>
      'Cloud-Anmeldefunktion ist in diesem Build nicht verfügbar. Der Publisher muss eine OAuth-Anwendung konfigurieren.';

  @override
  String get cloudSignInFailed =>
      'Cloud-Anmeldefunktion fehlgeschlagen. Bitte versuchen Sie es erneut.';

  @override
  String get cloudCallbackInvalid =>
      'Die Genehmigung Callback konnte nicht überprüft werden.';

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
  String get cloudRoot => 'Ausgewählte Root-Folder';

  @override
  String get cloudRootHelp =>
      'Öffnen Sie einen Ordner, um ihn als die Wurzel auszuwählen. Nur Dateien unter diesem Ordner werden durchsucht und gescannt.';

  @override
  String get cloudReauthorize =>
      'Ihre Genehmigung ist abgelaufen oder wurde widerrufen.Bitte melden Sie sich erneut an.';

  @override
  String get cloudPersonalOnly =>
      'Nur persönliche OneDrive-Konten werden unterstützt.';

  @override
  String get cloudDisconnect => 'Kontodisconnect abschalten';

  @override
  String get cloudDisconnectHelp =>
      'Löscht lokale Anmeldeinformationen und stoppt Cloud-Anfragen.Entfernen Sie diese App auch in Ihren Microsoft- oder Dropbox-Kontoberechtigungen, um die Plattform-Genehmigung zu widerrufen.';

  @override
  String get plSwitchToLandscape => 'Wechseln Sie zu Landschaft';

  @override
  String get plSwitchToPortrait => 'Wechseln Sie zum Porträt';

  @override
  String get followSystemOrientation => 'Folgen Sie der Systemorientierung';

  @override
  String get aiUsePlatform =>
      'Verwenden Sie den Standard-Service der Plattform';

  @override
  String get aiUsePlatformHint =>
      'Nr. API URL, Modell oder Schlüssel benötigt.';

  @override
  String get aiPlatformService => 'Plattform Dienstleistungen';

  @override
  String get aiPlatformPrivacy =>
      'Gespräche und Toolkontexte werden an die OpenPlayX Cloud gesendet. Nr. API Schlüssel erforderlich; unterliegen Plattformquoten und Preislimits.';

  @override
  String get aiCustomService => 'Nutzen Sie Ihren eigenen AI Service';

  @override
  String get aiCustomServiceHint =>
      'Unterhaltungen und Werkzeugkontext werden direkt an den konfigurierten API-Endpunkt gesendet. Der Anbieter berechnet oder begrenzt die Nutzung. Bei localhost gelten die verfügbaren lokalen Ressourcen. Ihr API-Schlüssel bleibt auf diesem Gerät.';

  @override
  String get detailVideoFile => 'Video Datei';

  @override
  String get detailNoCatalogInfo =>
      'Es liegen noch keine Film- oder Serieninformationen vor. Das Video kann direkt abgespielt werden.';

  @override
  String get detailPlaybackProgress => 'Wiedergabefortschritt';

  @override
  String get detailFiles => 'Video Dateien';

  @override
  String get voiceSettings => 'Die Stimmtranscription';

  @override
  String get voiceSettingsHint =>
      'Audio wird nach der Aufnahme hochgeladen. Stoppt die Bearbeitung des Textes oder Senden zum Transkribieren und Senden.';

  @override
  String get voiceSettingsError =>
      'Überprüfen Sie die Transkriptionsadresse, das Modell und den Schlüssel API in den Einstellungen. Der Schlüssel muss in einem sicheren lokalen Speicher gespeichert werden.';

  @override
  String get voiceStart => 'Starten Sie Voice Input';

  @override
  String get voiceStop => 'Stoppen und transkribieren';

  @override
  String get voiceSend => 'Transkribieren und Senden';

  @override
  String get voiceRecording =>
      'Aufzeichnung... Klicken Sie auf Stoppen, um zu transkribieren, oder stornieren, um zu entsorgen.';

  @override
  String get voiceTranscribing => 'Wird transkribiert…';

  @override
  String get voicePreparing => 'Mikrofon wird vorbereitet…';

  @override
  String get voiceUnsupported =>
      'Die Sprachaufzeichnung wird auf dieser Plattform oder Gerät nicht unterstützt.';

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
      'Die Aufnahme ist zu groß. Bitte schreiben Sie eine kürzere Nachricht auf.';

  @override
  String get voiceRecordingError =>
      'Kann kein Audio aufnehmen. Prüfen Sie Ihr Mikrofon und versuchen Sie es erneut.';

  @override
  String get voiceTranscriptionError =>
      'Überprüfen Sie Ihre Netzwerk- und Transkriptionseinstellungen und versuchen Sie es dann erneut.';

  @override
  String get sourceCategoryMediaServer => 'Medienserver';

  @override
  String get sourceCategoryCloud => 'Cloud-Speicher';

  @override
  String get sourceCategoryLocal => 'Lokaler Speicher';

  @override
  String get sourcePickerHelp =>
      'Scannen erstellt nur einen Index, ohne Dateien herunterzuladen, und Videos werden auf Home angezeigt, wie sie gefunden werden.';

  @override
  String get sourceChooseMediaFolder => 'Medienordner auswählen';

  @override
  String get sourceAddFolderToLibrary => 'Ordner zur Mediathek hinzufügen';

  @override
  String get sourceConnect => 'Verbinden';

  @override
  String get homeAddSourceHelp =>
      'Fügen Sie einen Medienordner hinzu und Ihre Videos werden hier angezeigt, wie sie gefunden werden.';

  @override
  String get addVideo => 'Videos hinzufügen';

  @override
  String get addAndShowHome => 'Hinzufügen und Anzeigen auf Home';

  @override
  String get homeScanScope => 'Videoordner oder Mediathek';

  @override
  String get homeScanScopeHelp =>
      'Videos hier und in Unterordnern erscheinen auf Home. Wählen Sie ein Share, Bucket oder Bibliothek nächstes, wenn aufgefordert.';

  @override
  String get homeSavedConnections => 'Gespeicherte Verbindungen';

  @override
  String get homeBindingFailed =>
      'Die Verbindung wurde gespeichert, aber Videos wurden nicht zu Home hinzugefügt. Wiederholen Sie hier oder wählen Sie die gespeicherte Verbindung aus Videos hinzufügen.';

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
  String get homeAdjustScope => 'Wählen Sie einen anderen Ordner';

  @override
  String get remotePlatformTitle => 'Die Plattform ist fehlerhaft';

  @override
  String get remotePlatformHint =>
      'Melden Sie sich an, um die Plattform Relay Knoten und Dienste zu laden, die diesem Gerät gewährt werden.';

  @override
  String get remotePlatformLogin => 'Zeichen in';

  @override
  String get remotePlatformGoogle => 'Weiter mit Google';

  @override
  String get remotePlatformApple => 'Weiter mit Apple';

  @override
  String get remotePlatformSocialEmailRequired =>
      'Erlauben Sie E-Mail-Zugriff und versuchen Sie es erneut. Mit Apple funktioniert entweder das Teilen oder Verbergen Ihrer E-Mail.';

  @override
  String get remotePlatformSocialFailed =>
      'Die Anmeldung ist nicht abgeschlossen. Bitte versuchen Sie es erneut.';

  @override
  String get remotePlatformSocialUnavailable =>
      'Diese Sign-in-Methode ist noch nicht verfügbar.';

  @override
  String get remotePlatformLogout => 'Abmelden';

  @override
  String get remotePlatformRestore => 'Verwendung der Standardplattform';

  @override
  String get remotePlatformActive => 'Konfiguration der Plattform verwenden';

  @override
  String get remoteCustomActive => 'Eigene Konfiguration aktiv';

  @override
  String get remotePlatformEmail => 'E-Mail Rechnung';

  @override
  String get remotePlatformAutomatic =>
      'Automatisch ausgewählt von Ihrem Connector';

  @override
  String get remotePlatformNode => 'Relay Node';

  @override
  String get remotePlatformEmpty =>
      'Es sind keine Relay-Knoten bereit. Aktualisieren Sie die Ansicht, sobald die Verwaltung einen Knoten aktiviert hat.';

  @override
  String get remotePlatformNoServices =>
      'Dieses Gerät hat noch keinen Zugriff auf alle Dienste.';

  @override
  String get remotePlatformExpired =>
      'Aktualisieren Sie, um die neuesten Plattformeinstellungen zu erhalten. Die letzten Einstellungen sind noch in Gebrauch.';

  @override
  String remotePlatformRequestFailed(String code) {
    return 'Plattformanfrage fehlgeschlagen: $code';
  }

  @override
  String get remotePlatformNodeUnavailable =>
      'Warten auf Ihren Connector, um seinen Relay-Node zu melden';

  @override
  String get remoteNodeTest => 'Test Node';

  @override
  String get remoteNodeTestHint =>
      'Überprüft die Verbindung dieses Geräts TCP/TLS zu den Relay-Noden. Überprüft die Heimdienste separat. Die App verwendet den Node, den Ihr Connector auswählt.';

  @override
  String get remoteNodeUnreachable => 'unerreichbar';

  @override
  String remoteNodeLatency(int ms) {
    return '$ms ms';
  }

  @override
  String get remotePlatformNotLoaded =>
      'Die Plattformeinstellungen konnten nicht geladen werden. Aktualisieren Sie die Ansicht, um es erneut zu versuchen.';

  @override
  String get remotePlatformRegister => 'Plattform Konto registrieren';

  @override
  String get remotePlatformRegisterHint =>
      'Geben Sie Ihre E-Mail ein. Wir senden Ihnen einen 6-stelligen Code, um die Registrierung abzuschließen.';

  @override
  String get remotePlatformSendRegistration =>
      'Senden Sie einen Verifizierungskode';

  @override
  String get remotePlatformRegistrationSent =>
      'Wenn diese E-Mail-Adresse registriert werden kann, wurde ein Bestätigungscode gesendet. Prüfen Sie Ihren Posteingang und Spam-Ordner.';

  @override
  String remotePlatformCodeSentTo(String email) {
    return 'Geben Sie den an $email gesendeten 6-stelligen Code ein und legen Sie ein Passwort fest. Der Code läuft nach 30 Minuten ab.';
  }

  @override
  String get remotePlatformCode => 'Verifizierungskodex';

  @override
  String get remotePlatformNewPassword => 'Passwort (mindestens 12 Zeichen)';

  @override
  String get remotePlatformConfirmPassword => 'Passwort bestätigen';

  @override
  String get remotePlatformCompleteRegistration => 'Konto erstellen';

  @override
  String get remotePlatformResendCode => 'Code zurückgeben';

  @override
  String remotePlatformResendCodeIn(int seconds) {
    return 'Wiederherstellen in ${seconds}s';
  }

  @override
  String get remotePlatformChangeEmail => 'Änderung der E-Mail';

  @override
  String get remotePlatformInvalidCode => 'Der Verifizierungscode ist falsch.';

  @override
  String get remotePlatformCodeExpired =>
      'Dieser Code ist abgelaufen oder hat zu viele falsche Versuche gemacht.';

  @override
  String get remotePlatformPasswordTooShort =>
      'Das Passwort muss mindestens 12 Zeichen umfassen.';

  @override
  String get remotePlatformPasswordMismatch =>
      'Passwörter passen nicht zusammen.';

  @override
  String get remotePlatformRegistered =>
      'Konto erstellt.Login mit Ihrem neuen Passwort.';

  @override
  String get remotePlatformInvalidEmail =>
      'Geben Sie eine gültige E-Mail-Adresse ein.';

  @override
  String get remotePlatformRegistrationFailed =>
      'Die Registrierung konnte nicht abgeschlossen werden. Versuchen Sie es erneut.';

  @override
  String get remoteTabCloud => 'Die Cloud';

  @override
  String get remoteTabLocal => 'Lokale Importe';

  @override
  String get remoteModeActive => 'In der Verwendung';

  @override
  String get remoteModeInactive => 'Nicht in Gebrauch';

  @override
  String get remoteCloudInactiveHint =>
      'Remote Access verwendet den lokalen Import. Ermöglichen Sie den Wechsel der Cloud-Einstellungen.';

  @override
  String get remoteLocalInactiveHint =>
      'Remote Access verwendet Cloud-Einstellungen. Ermöglichen Sie den lokalen Import, um zu wechseln.';

  @override
  String get remoteLocalEmptyHint =>
      'Importieren Sie Einstellungen aus Relay, um sie sofort für den Remote-Zugriff zu verwenden.';

  @override
  String get remoteEnableCloud => 'Cloud-Konfiguration aktivieren';

  @override
  String get remoteEnableLocal => 'Lokale Importe ermöglichen';

  @override
  String get remoteEnableCloudConfirmTitle =>
      'Wechseln Sie zur Cloud-Konfiguration?';

  @override
  String get remoteEnableCloudConfirmMessage =>
      'Die lokalen Einstellungen bleiben auf diesem Gerät. Sie können jederzeit wieder wechseln.';

  @override
  String get remoteEnableLocalConfirmTitle =>
      'Wechseln Sie auf lokale Importe?';

  @override
  String get remoteEnableLocalConfirmMessage =>
      'Ihr Cloud-Konto bleibt angemeldet. Sie können jederzeit zurückwechseln.';

  @override
  String get remoteImportReplaceCloudTitle => 'Import und Wechsel zu ihm?';

  @override
  String get remoteImportReplaceCloudMessage =>
      'Remote Access schaltet sofort auf die importierten Einstellungen um. Schalten Sie auf der Registerkarte Cloud zurück.';

  @override
  String get remoteClearActiveMessage =>
      'Entfernt den lokalen Import und seine Anmeldeinformationen von diesem Gerät. Remote Access schaltet auf die Cloud-Konfiguration.';

  @override
  String get remoteSwitched => 'gewechselt werden.';

  @override
  String get remoteSwitch => 'Wechseln';

  @override
  String get tmdbCloudHint =>
      'OpenPlayX sucht TMDB für Sie ohne einen API Schlüssel. Nur Titel, Jahre, IDs und Sprache werden gesendet.';

  @override
  String get tmdbLocalHint =>
      'Verbinden Sie sich direkt mit TMDB mit Ihrem eigenen API-Schlüssel.';

  @override
  String get voiceCloudHint =>
      'Audio wird über OpenPlayX an OpenAI zur Transkription gesendet. No. API Schlüssel benötigt.';

  @override
  String get voiceConnectionOk =>
      'Der Transkriptionsdienst akzeptierte das Test-Audio.';

  @override
  String get voiceConnectionTimeout =>
      'Überprüfen Sie den Endpunkt und das Netzwerk und versuchen Sie es dann erneut.';

  @override
  String get voiceConnectionTestHint =>
      'Senden Sie eine Sekunde Schweigen. Verwenden Sie das Mikrofon nicht oder speichern Sie Änderungen.';

  @override
  String get llmModelSettings => 'Chat Modell (LLM)';

  @override
  String get whisperModelSettings => 'Modelle schweigen';

  @override
  String get assistantAdvancedSettings => 'Fortgeschrittene Einstellungen';

  @override
  String get settingsPlayer => 'Wiedergabeplayer';

  @override
  String get settingsSubtitles => 'Untertitel';

  @override
  String get connectorSources => 'von Connector';

  @override
  String get connectorSourceDiscovered =>
      'Entdeckt automatisch. Anmeldung, um einen Ordner auszuwählen.';

  @override
  String get connectorSourceLogin => 'Anmelden und verbinden';

  @override
  String get connectorSourceSetup => 'Connect Dienstleistung';

  @override
  String get connectorSourceManaged =>
      'Service-Einstellungen werden von Connector verwaltet. Login und Ordner bleiben auf diesem Gerät.';

  @override
  String get connectorSourceHide => 'verstecken auf diesem Gerät';

  @override
  String get connectorSourceHideHelp =>
      'Dadurch wird die Quelle aus dieser Liste verborgen. Login und Ordner werden beibehalten, und vorhandene Home-Inhalte bleiben verfügbar. Deaktivieren Sie die Verbindung, um die Verwendung zu beenden.';

  @override
  String get connectorSourcesHidden => 'versteckte Quellen';

  @override
  String get connectorSourceRestore => 'Wiederherstellung';

  @override
  String get connectorSourceNoneHidden => 'Keine versteckten Quellen';

  @override
  String get connectorSourceDisabled => 'Dienstleistung Behinderte';

  @override
  String get connectorSourceRemoved => 'Service entfernt';

  @override
  String get connectorSourceSync => 'Sync Quellen';

  @override
  String get connectorSourceSyncFailed =>
      'Ihre letzte erfolgreiche Quellliste wird beibehalten.';

  @override
  String get connectorSourceConnectionSettings => 'Verbindungseinstellungen';

  @override
  String get connectorSourceLoginHelp =>
      'Lassen Sie beide Felder leer für den Gastzugriff, wenn sie unterstützt werden.';

  @override
  String get connectorSourceRemoteOnlyHelp =>
      'Derzeit verwendet dieser Dienst Remote-Zugriff. SMB LAN Umschalten erfordert einen unterstützten sicheren lokalen Transport.';

  @override
  String get connectorSourcePending => 'noch nicht verbunden';

  @override
  String get connectorSourceLan => 'LAN Verbindung';

  @override
  String get connectorSourceRemote => 'Remote Verbindung';

  @override
  String get connectorSourceLoginDiscover => 'Anmelden, um Quellen zu finden';

  @override
  String get connectorSourceDetails => 'Dienstdetails';

  @override
  String get connectorSourceAccount => 'Kontoüberprüfung erforderlich';

  @override
  String get connectorSourceProtocolChanged =>
      'Serviceart geändert. Setzen Sie die Verbindung erneut ein.';

  @override
  String get connectorSourceNotReady =>
      'Der Connector hat noch keine Route gemeldet.';

  @override
  String get connectorSourceClearLocal => 'Gerätekonfiguration löschen';

  @override
  String get connectorSourceClearLocalHelp =>
      'Löschen Sie die Anmelde- und Ordner dieses Geräts und verbergen Sie die Quelle. Der Connector teilt den Service immer noch. Wiederherstellen Sie die Quelle, um sie erneut einzurichten.';

  @override
  String get asrPlatform => 'Integrierte Cloud-Erkennung';

  @override
  String get asrPlatformHint =>
      'Keine Installation erforderlich. Audio wird in die Cloud hochgeladen.';

  @override
  String get asrLocal => 'Modell auf dem Gerät';

  @override
  String get asrLocalHint =>
      'Laden Sie zuerst ein Modell herunter. Audio bleibt auf diesem Gerät.';

  @override
  String get asrCustom => 'Schlagwort API';

  @override
  String get asrCustomHint =>
      'Verbinden Sie Ihren eigenen Spracherkennungsservice mit einem OpenAI-kompatiblen API.';

  @override
  String get asrProtocol => 'API Protokoll';

  @override
  String get asrGenerateWhole => 'Generieren Sie vollständige Untertitel';

  @override
  String asrChunkProgress(String done, String total) {
    return '$done von $total Segmente gemacht.';
  }

  @override
  String get asrBusyRetry =>
      'Der Service ist beschäftigt. Retry, um herauszuholen, wo es gestoppt hat.';

  @override
  String get asrPlatformUnavailable =>
      'Online-Erkennungsgrenze erreicht. Wiederholen Sie später oder wechseln Sie Dienste.';

  @override
  String get plPictureInPicture => 'Bild in Bild';

  @override
  String get plExitPictureInPicture => 'Ausgang Bild in Bild';

  @override
  String get plPictureInPictureFailed =>
      'Kann das Bild nicht im Bild starten.Versuchen Sie es noch einmal.';

  @override
  String get alignTitle => 'Untertitel Alignment';

  @override
  String get alignAuto => 'Referenzalignung';

  @override
  String get alignManual => 'Manuelle Offset';

  @override
  String get alignHistory => 'Alignment Geschichte';

  @override
  String get alignIntro =>
      'Wählen Sie einen SRT, der bereits mit diesem Video übereinstimmt und die gleiche Dialogsprache verwendet.';

  @override
  String get alignSource => 'Aktuelle Untertitel';

  @override
  String get alignReference => 'Referenz auswählen SRT';

  @override
  String get alignStart => 'Beginn der Alignment';

  @override
  String get alignReading => 'Lesen Sie Untertitel-Dateien ...';

  @override
  String get alignMatching => 'Dialoge zu treffen und Timing zu überprüfen...';

  @override
  String get alignResult => 'Alignment bereit für die Vorschau';

  @override
  String get alignReview => 'Die Ausrichtung braucht eine Überprüfung';

  @override
  String get alignReviewHelp =>
      'Untertitel unverändert. Überprüfen Sie die Referenzversion und Sprache oder passen Sie die Verzögerung manuell an.';

  @override
  String get alignApply => 'Verwenden Sie Aligned Copy';

  @override
  String get alignPreview => 'Preview im Spieler';

  @override
  String get alignOriginal => 'Zurück zum Original';

  @override
  String get alignApplied => 'Aligned Subtitle angewandt';

  @override
  String get alignPreviewing => 'Preview Aligned Subtitle Vorsicht';

  @override
  String get alignRetained =>
      'Sie können auf die ursprünglichen Untertitel zurückkehren.';

  @override
  String get alignCoverage => 'Gesprächspartnerschaft';

  @override
  String get alignError => 'Held-out Anker P95';

  @override
  String get alignScale => 'Timeline Skala';

  @override
  String get alignOffset => 'Zeitversatz';

  @override
  String get alignInvalid => 'Ungültige Spuren nach der Ausrichtung';

  @override
  String get alignEvidence =>
      'Metriken messen Übereinstimmung mit der Referenz, nicht eine Wahrscheinlichkeit der Korrektur.';

  @override
  String get alignChooseFiles =>
      'Wählen Sie zuerst einen lokalen Untertitel SRT und eine andere Referenz SRT.';

  @override
  String get alignInsufficient =>
      'Zu wenige verschiedene Zeilen passen zusammen. Versuchen Sie eine Referenz in derselben Sprache und Version.';

  @override
  String get alignReadFailed =>
      'Diese Untertitel konnten nicht gelesen oder verarbeitet werden. Verwenden Sie gültige UTF-8-kodierte SRT-Dateien mit bis zu 4 MB und 12.000 Einträgen.';

  @override
  String get alignApplyFailed =>
      'Kann keine Untertitel wechseln. Überprüfen Sie den ausgewählten Track und retuise.';

  @override
  String get alignSourceChanged =>
      'Der ausgewählte Untertitel hat sich geändert. Wiederherstellen oder Ausrichtung erneut ausführen.';

  @override
  String get alignDelayHelp =>
      'Positive Werte zeigen später Untertitel an. Negative Werte zeigen sie früher an. Die Datei bleibt unverändert.';

  @override
  String get alignHistoryEmpty =>
      'In dieser Wiedergabesitzung wurde keine Anpassung angewendet.';

  @override
  String get alignHistorySession =>
      'Die Geschichte ist für diese Wiedergabe-Sitzung. Generierte Kopien werden im App-Speicher gespeichert.';

  @override
  String get alignCollapse => 'Stürze und schaue weiter';

  @override
  String get alignPreviewAnchor => 'Zum Prüfzeitpunkt springen';

  @override
  String get alignReset => 'Verzögerung wiederherstellen';

  @override
  String get alignReferenceSaved =>
      'Verwenden Sie gespeicherte Sprach-Erkennung Untertitel';

  @override
  String get alignTvNoReference =>
      'Noch kein Referenzuntertitel vorhanden. Laden Sie zuerst eine passende SRT über die Online-Untertitel oder verwenden Sie den manuellen Versatz.';

  @override
  String get alignNoSource =>
      'Wählen Sie externe oder gespeicherte SRT-Untertitel zum Synchronisieren aus. Eingebettete und bildbasierte Untertitel werden hier nicht unterstützt.';

  @override
  String get webPlaybackTitle => 'Web-Wiedergabe';

  @override
  String get webPlaybackDescription =>
      'Sehen Sie geteilte Medien in einem Browser im gleichen lokalen Netzwerk an.';

  @override
  String get webPlaybackEnabled => 'Web-Wiedergabe aktivieren';

  @override
  String get webPlaybackInterface => 'Netzwerkschnittstelle';

  @override
  String get webPlaybackNoNetwork =>
      'Keine lokale IPv4-Adresse gefunden. Verbinden Sie sich mit Ihrem lokalen Netzwerk und erneuern Sie es.';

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
      'Öffnen Sie die obige Adresse auf einem anderen Gerät und geben Sie diesen Code ein.';

  @override
  String get webPlaybackRefreshCode => 'Neuer Kopplungscode';

  @override
  String get webPlaybackExpired =>
      'Der Code ist abgelaufen. Fordern Sie einen neuen Kopplungscode an.';

  @override
  String get webPlaybackShare => 'Freigegebene Ordner';

  @override
  String get webPlaybackShareHelp =>
      'Nur ausgewählte, aktivierte Ordner werden freigegeben. Unsharing stoppt die Wiedergabe.';

  @override
  String get webPlaybackNoScopes =>
      'Fügen Sie einen Ordner zu Ihrer Bibliothek hinzu und scannen Sie ihn, bevor Sie ihn teilen.';

  @override
  String get webPlaybackSessions => 'Laufende Wiedergaben';

  @override
  String get webPlaybackNoSessions =>
      'Derzeit spielt kein verbundenes Gerät ein Video ab.';

  @override
  String get webPlaybackEndSession => 'Fernwiedergabe beenden';

  @override
  String get webPlaybackDirect => 'Direct Play · Originalqualität';

  @override
  String get webPlaybackKeepOpen =>
      'Halten Sie die App geöffnet. Die unterstützten Formate variieren je nach Browser.';

  @override
  String get webPlaybackHttpNotice =>
      'Verwenden Sie auf einem vertrauenswürdigen lokalen Netzwerk. HTTP Verkehr wird nicht verschlüsselt. Das Stoppen des Dienstes trennt alle Geräte.';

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
      'Links/rechts zur Vorschau · Bestätigen, um zu suchen · Zurück zur Stornierung';

  @override
  String get tvPreciseHint => 'Nach oben für genaue Auswahl';

  @override
  String get syncTitle => 'Geteilter Bereich';

  @override
  String get syncDescription =>
      'Teilen Sie Präferenzen, Ressourcenidentitäten und beobachten Sie die Historie. Geräte-Aufweisungen und Berechtigungen bleiben lokal.';

  @override
  String get syncEnable => 'Space Sync aktivieren';

  @override
  String get syncDisable => 'Pause Sync';

  @override
  String get syncNow => 'Jetzt synchronisieren';

  @override
  String get syncEnabled => 'Space Sync aktiviert';

  @override
  String get syncDisabled => 'Space Sync unterbrochen';

  @override
  String get syncCoverageTitle => 'Welche Synchronisierungen';

  @override
  String get syncCoverageEntry => 'Welche Synchronisierungen';

  @override
  String get syncCoverageEntryHint =>
      'Siehe nach Quelltyp, ob Verbindungen, Passwörter, Medienkataloge und die Synchronisierung der Historie.';

  @override
  String get syncCoverageIntro =>
      'Sobald die Synchronisierung beginnt, verarbeitet der Raum die Mediakilder dieses Geräts wie unten gezeigt.';

  @override
  String get syncCoverageSource => 'Quelle';

  @override
  String get syncCoverageConnection => 'Verbindungen';

  @override
  String get syncCoverageSecret => 'Das Passwort';

  @override
  String get syncCoverageLibrary => 'Medien & Geschichte';

  @override
  String get syncCoverageNetwork => 'SMB, WebDAV, FTP, SFTP, S3';

  @override
  String get syncCoverageMediaServers => 'Jellyfin, Emby und Plex';

  @override
  String get syncCoverageCloudDrives => 'OneDrive, Dropbox und Google Drive';

  @override
  String get syncCoverageLocal => 'Lokale Ordner, DLNA';

  @override
  String get syncCoverageAuto => 'Vereint werden';

  @override
  String get syncCoverageEncrypted => 'Verschlüsselt';

  @override
  String get syncCoverageSynced => 'Synchronisiert';

  @override
  String get syncCoverageAccountFolder => 'Konto & Folder';

  @override
  String get syncCoverageSignInEach => 'Auf jedem Gerät anmelden';

  @override
  String get syncCoverageStaysLocal => 'Dieses Gerät';

  @override
  String get syncCoverageNotSynced => 'Nein';

  @override
  String get syncCoverageNoteSecrets =>
      'Passwörter und Media-Server-Token synchronisieren mit dem Space-Key verschlüsselt; der Server sieht sie nie.';

  @override
  String get syncCoverageNoteWebdav =>
      'WebDAV beinhaltet Jianguoyun und 123 Cloud Drive.';

  @override
  String get syncCoverageNoteHistory =>
      'Der vorhandene lokale Uhrenverlauf wird nicht automatisch importiert.';

  @override
  String get syncCoverageNoteJoin =>
      'Wenn Sie einem vorhandenen Raum beitreten, bleiben die vorhandenen Quellen dieses Geräts aus dem Gerät und kehren zurück, wenn Sie es verlassen.';

  @override
  String get syncCoverageNoteDelete =>
      'Wenn Sie eine synchronisierte Verbindung auf einem Gerät löschen, wird sie nur von diesem Gerät entfernt.';

  @override
  String get syncCoverageAccept => 'Zustimmen und weitermachen';

  @override
  String syncCatalogProgress(int done, int total) {
    return 'Medienkatalog zum Hochladen: $done / $total';
  }

  @override
  String syncFailure(String code) {
    return 'Sync konnte nicht abgeschlossen werden ($code). Cache-Daten werden beibehalten.';
  }

  @override
  String get syncMemberPaused =>
      'Der Plan von The Space ist abgelaufen oder geändert, so dass Sync für Sie unterbrochen ist.';

  @override
  String get syncSources => 'Gemeinsame Quellen';

  @override
  String get syncResources => 'Ressourcen und Wiedergabeverlauf';

  @override
  String get syncHistory => 'Wiedergabeverlauf';

  @override
  String get syncHistoryNotSynced =>
      'Dieses Medium wurde noch nicht synchronisiert. Prüfen Sie Quelle und Synchronisierungsstatus in den Einstellungen.';

  @override
  String get syncHistoryEmpty => 'Es gibt noch keinen Wiedergabeverlauf.';

  @override
  String get syncRestore => 'Wiederherstellen dieses Punktes';

  @override
  String get syncRestoreConfirm =>
      'Speichern Sie den aktuellen Punkt in der Geschichte und starten Sie eine neue Sitzung am ausgewählten Punkt?';

  @override
  String get syncConflict => 'Ein anderes Gerät änderte diese Daten';

  @override
  String get syncConflictDescription =>
      'Ihr Vorschlag wird beibehalten. Überprüfen Sie den neuesten Zustand, bevor Sie wählen, welche Änderungen beibehalten werden.';

  @override
  String get syncKeepMine => 'Behalte meine Veränderung';

  @override
  String get syncKeepCloud => 'Verwenden Sie Cloud State';

  @override
  String get syncCandidates => 'Offline Bewerbungskandidaten';

  @override
  String get syncEmpty => 'Noch keine gemeinsamen Aufzeichnungen.';

  @override
  String get syncOnlyEpisode => 'Untertitelwahl: Diese Ressource nur';

  @override
  String get syncWholeSeries => 'Untertitel Auswahl: ganze Serie';

  @override
  String get syncReplace => 'Bestätigen Sie die Inhaltsersetzung';

  @override
  String get syncReplaceConfirm =>
      'Registrieren Sie eine neue Ressourcen-Identität für diesen Inhalt? Seine alte Uhrgeschichte bleibt bei der ursprünglichen Ressource.';

  @override
  String get syncLegacyDatabase =>
      'Diese ältere Bibliothek erfordert eine explizite Migration. Ihre Daten wurden erhalten; Sie sichern sie vor der Konvertierung.';

  @override
  String get syncPublicTemplate => 'Shared Source Template und Scan-Regeln';

  @override
  String get syncScanRoots => 'Relative Scan-Pfade (einer pro Zeile)';

  @override
  String get syncScanExclusions => 'Relative Ausschlusspfade (einer pro Zeile)';

  @override
  String get syncMediaOverrides => 'Gemeinsame Kunstwerke und Metadaten';

  @override
  String get syncHidden => 'Verbergen Sie sich in diesem Konto';

  @override
  String get syncTitleOverride => 'Ausstellung Titel';

  @override
  String get syncOverviewOverride => 'Beschreibung';

  @override
  String get syncArtworkKey => 'TMDB Posterpfad (optional)';

  @override
  String get syncDiscardCandidate =>
      'Cloud Point behalten und Geschichte behalten';

  @override
  String get syncStateWatched => 'Mark sieht';

  @override
  String get syncStateUnwatched => 'Mark unbeobachtet';

  @override
  String get syncStateClear => 'Klare aktuelle Fortschritte';

  @override
  String get syncDevice => 'Geräte';

  @override
  String get syncEvent => 'Veranstaltung';

  @override
  String get syncCurrent => 'Aktuelle Resume Point';

  @override
  String get syncRuleSaveFailed =>
      'Die Regel für geteilte Untertitel wurde nicht gespeichert; diese Wiedergabe-Auswahl bleibt lokal.';

  @override
  String get syncRevoke => 'Synchronisierung mit Sync Access';

  @override
  String get syncRevokeConfirm =>
      'Synchronisierungszugriff für dieses Gerät widerrufen? Seine Cache-Daten bleiben lokal. Kontoeinloggen und Relay-Zugriff sind unabhängig.';

  @override
  String get syncReactivate =>
      'Melden Sie sich erneut an, um dieses Gerät wiederherzustellen';

  @override
  String get syncDevices => 'Sync Geräte';

  @override
  String get syncThisDevice => 'Dieses Gerät';

  @override
  String get syncSpaceTitle => 'Gemeinsamer Bereich';

  @override
  String get syncSpaceDescription =>
      'Teilen Sie Ihre Medien und beobachten Sie die Geschichte auf verschiedenen Geräten.';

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
      'Keine E-Mail erforderlich. Sie können ein Raumpasswort festlegen. Dieses Gerät wird zu einem Administrator, und seine Quellen und die Geschichte der Beobachtung bewegen sich in den neuen Raum.';

  @override
  String get syncSpaceJoinHint =>
      'Scannen Sie auf einem Gerät, das bereits im Raum ist, den Code QR oder geben Sie den Paarungscode ein, um ihn zu genehmigen.';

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
      'Sie können ein Space-Passwort einrichten, um gespeicherte Service-Passwörter auf neuen Geräten zu entsperren.';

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
  String get syncSpaceRecoveryWarning =>
      'Halten Sie diesen Schlüssel an einem sicheren Ort. Es kann Zugriff auf Ihren freigegebenen Raum gewähren. Wenn jedes Gerät und dieser Schlüssel verloren gehen, kann der Platz nicht wiederhergestellt werden.';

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
      'Der vorherige Wiederherstellungsschlüssel wird nicht mehr funktionieren. Paarte Geräte bleiben verbunden. Speichern Sie den Ersatzschlüssel.';

  @override
  String get syncSpaceWaiting =>
      'Bitten Sie einen Administrator, Teilen und Synchronisieren → Ein Gerät auf einem vorhandenen Gerät hinzuzufügen, und scannen oder geben Sie diesen Code ein.';

  @override
  String get syncSpaceExpires =>
      'Gültig für 5 Minuten. Keine Daten werden freigegeben, bis ein vorhandenes Gerät genehmigt wurde.';

  @override
  String syncSpaceSafetyCode(String code) {
    return 'Sicherheitscode $code';
  }

  @override
  String get syncSpaceKeyWaiting =>
      'Öffnen Sie auf einem Gerät, das bereits Passwörter synchronisiert, Teilen und Synchronisieren → Geräteverwaltung → Gerät hinzufügen. Scannen Sie diesen QR-Code und genehmigen Sie die Kopplung.';

  @override
  String get syncSpaceKeyMissing =>
      'Passwörter sind noch nicht mit diesem Gerät synchronisiert';

  @override
  String get syncSpaceKeyMissingDescription =>
      'Entsperren Sie dieses Gerät mit Ihrem Space-Passwort.';

  @override
  String get syncSpaceGetKey => 'Von einem anderen Gerät abrufen';

  @override
  String get syncSpaceApprove => 'Gerät hinzufügen';

  @override
  String get syncSpaceVerify =>
      'Überprüfen Sie den Gerätennamen und den Paarungscode. Genehmigung gibt diesem Gerät Zugriff auf die freigegebene Bibliothek und die Remote-Media-Dienste.';

  @override
  String get syncSpaceReject => 'Ablehnung';

  @override
  String get syncSpaceCode => 'Kopplungscode';

  @override
  String get syncSpaceScan => 'QR-Code des neuen Geräts scannen';

  @override
  String get syncSpaceCameraFallback =>
      'Kamera nicht verfügbar oder Zugriff verweigert. Gehen Sie zurück und geben Sie den Pairing-Code ein.';

  @override
  String get syncSpaceRequestFailed =>
      'Überprüfen Sie Ihre Verbindung und den Schlüssel oder Code. Wenn die Pairing abgelaufen ist oder abgelehnt wurde, erhalten Sie einen neuen Code.';

  @override
  String get syncSpaceRetry => 'Holen Sie sich einen neuen Code';

  @override
  String get syncSpaceLeave => 'Verbindung zu diesem Bereich trennen';

  @override
  String get syncSpaceLeaveWarning =>
      'Um sich erneut anzuschließen, melden Sie sich mit Ihrer verknüpften E-Mail an oder verwenden Sie das Space ID und das Space-Passwort. Die Abschaltung beendet die Synchronisierung und den Remote-Zugriff auf diesem Gerät. Es entfernt die Quellen des Raumes, beobachtet die Historie und die Einstellungen hier und stellt Ihre früheren lokalen Inhalte wieder her.';

  @override
  String get syncSpaceLinkAccount => 'E-Mail-Konto verknüpfen';

  @override
  String get syncSpaceAccountLinked => 'E-Mail-Konto verknüpft';

  @override
  String get syncSpaceAccountDescription =>
      'Verknüpfen Sie eine E-Mail, um diesen Raum mit ihm zu erreichen.';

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
  String get userFeedback => 'Nutzer Feedback';

  @override
  String get userFeedbackPlaceholder =>
      'Was ist passiert?Was haben Sie erwartet?Bitte vermeiden Sie Passwörter oder andere sensible Informationen.';

  @override
  String get userFeedbackName => 'Name (optional zu wählen)';

  @override
  String get userFeedbackEmail => 'E-Mail (optional aufgefordert)';

  @override
  String get userFeedbackSubmit => 'Feedback senden';

  @override
  String get userFeedbackSuccess => 'Vielen Dank für Ihr Feedback!';

  @override
  String get userFeedbackError =>
      'Kein Feedback gesendet werden kann. Bitte versuchen Sie es erneut.';

  @override
  String get userFeedbackRequired => 'Bitte geben Sie eine Beschreibung ein.';

  @override
  String get userFeedbackRequiredLabel => ' (Vorforderlich ist das';

  @override
  String get userFeedbackUnavailable =>
      'Feedback ist derzeit nicht verfügbar. Bitte versuchen Sie es später noch einmal.';

  @override
  String get userFeedbackMessage => 'Beschreibung';

  @override
  String get updateCheck => 'Überprüfen Sie Updates';

  @override
  String get updateChecking => 'Überprüfen ...';

  @override
  String updateAvailable(String version) {
    return 'Eine neue Version $version ist verfügbar';
  }

  @override
  String get updateViewRelease => 'Update ansehen';

  @override
  String get updateLater => 'Später';

  @override
  String get updateIgnore => 'Ignorieren Sie diese Version';

  @override
  String get updateCurrent => 'Sie verwenden die neueste verfügbare Version.';

  @override
  String get updateRequiredTitle => 'Update erforderlich';

  @override
  String get updateRequiredSync =>
      'Aktualisiere OpenPlayX, um den Space weiter zu synchronisieren.';

  @override
  String get updateAppleTvInstructions =>
      'Öffne auf dem Apple TV den App Store, suche nach OpenPlayX und wähle „Aktualisieren“.';

  @override
  String get updateCheckFailed =>
      'Kann nicht nach Updates überprüfen. Bitte versuchen Sie es erneut.';

  @override
  String get updateOpenFailed => 'Ich konnte die Update-Seite nicht öffnen.';

  @override
  String get connectorBindTitle => 'Binden Sie einen Connector';

  @override
  String get connectorBindHint =>
      'Erstellen Sie einen Pairing-Code auf der Seite Connector, und scannen Sie ihn dann hier oder geben Sie ihn hier ein.';

  @override
  String connectorBindConfirm(String name, String space, String code) {
    return 'Binden Sie „$name“ an diesen Raum?\n\nPlatz: $space\nKennwort des Pairs: $code\n\nGeräte in diesem Raum können auf die Mediendienste zugreifen, die von diesem Connector veröffentlicht werden.';
  }

  @override
  String get connectorBindApprove => 'Review und Bindung';

  @override
  String get connectorBindScan => 'Scan Connector QR Code';

  @override
  String get connectorBindDone =>
      'Bindung genehmigt. Der Connector schließt die Verbindung automatisch ab.';

  @override
  String get connectorBindInvalid =>
      'Geben Sie einen gültigen 10-stelligen Connector Pairing-Code ein oder scannen Sie seinen Code QR.';

  @override
  String get connectorBindExpired =>
      'Dieser Paarungscode ist abgelaufen oder wurde bereits verwendet. Erstellen Sie einen neuen Code auf dem Connector.';

  @override
  String get connectorBindFailed =>
      'Kann diesen Anschluss nicht binden. Überprüfen Sie Ihre Verbindung und stellen Sie sicher, dass dieses Gerät ein Space-Administrator ist.';

  @override
  String get connectorBindAdminRequired =>
      'Scannen Sie den Connector-Code auf einem Gerät für den Raumadministrator.';

  @override
  String get connectorKeyTitle => 'Passwortsynchronisierung erlauben';

  @override
  String connectorKeyConfirm(String name) {
    return 'Lassen Sie „$name“ Medienpasswörter synchronisieren?\n\nDie App verschlüsselt den Space-Schlüssel nur für diesen Connector. Es verwendet den Schlüssel, um seine Service-Passwörter sicher zu teilen, damit sich Ihre Geräte anmelden können.';
  }

  @override
  String get connectorKeyApprove => 'Autorisieren';

  @override
  String get connectorKeyNeedsScan =>
      'Scannen Sie den Code QR auf dem Connector. Ein eingegebener Paarungscode kann den Verschlüsselungsschlüssel nicht teilen.';

  @override
  String get connectorKeyMissing =>
      'Entsperren Sie den Raum auf diesem Gerät und versuchen Sie es dann erneut.';

  @override
  String get syncCurrentAccountRole => 'Aktuelle Konto Rolle';

  @override
  String get syncDeviceRoleAdmin => 'Administrator';

  @override
  String get syncDeviceRoleMember => 'Familienmitglied';

  @override
  String get syncDeviceRoleUnknown => 'Nicht bestätigt — sync to check';

  @override
  String get syncDeviceRolesHint =>
      'Administratoren genehmigen Geräte und Connector-Bindungen; Mitglieder können geteilte Medien synchronisieren und wiedergeben.';

  @override
  String get syncSpaceOverview => 'Bereichsdetails';

  @override
  String get syncSpaceOverviewHint =>
      'Alles, was mit diesem Raum verbunden ist: Konten, Geräte, Verbindungen, Dienste und gemeinsame Ressourcen.';

  @override
  String get syncSpaceId => 'Bereichs-ID';

  @override
  String get syncSpaceLinkedEmail => 'Verknüpfte E-Mail-Adresse';

  @override
  String get syncSpaceNoEmail => 'nicht verbunden';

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
    return 'Admin $admins · Mitglieder $members';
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
  String get syncSpaceNoServices => 'Noch keine Mediendienstleistungen.';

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
  String get syncProgressQueued => 'Warten auf das Upload';

  @override
  String get syncProgressQueuedHint =>
      'Automatisch hochladen, wenn Sie verbunden sind.';

  @override
  String get syncProgressUnmapped => 'Warten auf Medienregistrierung';

  @override
  String get syncProgressUnmappedHint =>
      'Es wird automatisch gekürzt, sobald die Ressource registriert ist.';

  @override
  String get syncProgressUploadsFooter =>
      'Hier wird nur der Wiedergabefortschritt angezeigt. Der Uploadfortschritt des Katalogs steht oben.';

  @override
  String get serverEnvironment => 'Serverumgebung';

  @override
  String get serverProduction => 'Produktionsserver';

  @override
  String get serverTest => 'Testserver (API-Local) mit lokalen Daten';

  @override
  String get serverEnvironmentDescription =>
      'Starten Sie die App nach dem Wechsel von Servern neu.';

  @override
  String get serverSwitchTitle => 'Serverwechsel beim nächsten Launch?';

  @override
  String get serverSwitchDescription =>
      'Jeder Server verfügt über separate lokale Daten und Anmeldeinformationen. Der erste Besuch am Testserver beginnt leer. Zurückschalten stellt Ihre Produktionsdaten wieder her. Mediendateien werden nicht gelöscht. Beenden Sie alle App-Fenster vollständig und öffnen Sie sie erneut, um die Änderung anzuwenden.';

  @override
  String get serverRestartRequired => 'Neustart erforderlich';

  @override
  String get serverRestartDescription =>
      'Die Auswahl wird gespeichert. Beenden Sie alle App-Fenster vollständig und öffnen Sie sie erneut. Bis dahin verwendet diese App weiterhin ihren aktuellen Server und Daten.';

  @override
  String get syncWatchGroup => 'Gruppe beobachten';

  @override
  String get syncWatchGroupDefault => 'Standard-Wiedergabegruppe';

  @override
  String get syncWatchGroupIndependent => 'Sehen Sie unabhängig (neue Gruppe)';

  @override
  String get syncWatchGroupName => 'Gruppe Name';

  @override
  String get syncWatchGroupHint =>
      'Geräte in einer Gruppe teilen den Fortschritt beobachten. Alle Gruppen können geteilte Medien ansehen.';

  @override
  String get syncWatchGroupChangeHint =>
      'Dieses Gerät wird den Fortschritt der neuen Gruppe nutzen.Vorheriger Fortschritt und alles, was jetzt gespielt wird, bleibt bei der alten Gruppe.';

  @override
  String get syncScanImage => 'Scannen Sie den Code QR aus Fotos';

  @override
  String get syncScanImageFailed =>
      'Kein gültiger Code QR gefunden. Wählen Sie einen aktuellen Paarungsbildschirm.';

  @override
  String get spaceManagementTitle => 'Teilen und synchronisieren';

  @override
  String get spaceHomeHint =>
      'Verwalten von freigegebenen Medien, Watch-Gruppen und verbundenen Geräten.';

  @override
  String get spaceFamilyWatching => 'Familie beobachtet';

  @override
  String get spaceViewingGroups => 'Gruppen ansehen';

  @override
  String get spaceDevicesTitle => 'Gerätemanagement';

  @override
  String get spaceMediaConnections => 'Medien und Verbindungen';

  @override
  String get spaceSharedMedia => 'geteilte Inhalte';

  @override
  String get spaceConnections => 'Remote Zugang';

  @override
  String get spaceConnectionDetails => 'Relay-Verbindung & Diagnostik';

  @override
  String get spaceSettingsTitle => 'Weltraumseinstellungen';

  @override
  String get spaceSyncPreferences => 'Details zur Synchronisierung';

  @override
  String get spaceAccountRecovery => 'Kontoverwaltung';

  @override
  String get spaceThisViewingGroup => 'Die Gruppe dieses Geräts';

  @override
  String get spaceSearchResources => 'Ressourcen nach Namen suchen';

  @override
  String get spaceShowMore => 'mehr zeigen';

  @override
  String get subtitleSize => 'Untertitel Größe';

  @override
  String get subtitleDefaultLanguage => 'Bevorzugte Untertitelsprache';

  @override
  String get asrOpenAiCompatible => 'OpenAI-kompatibel';

  @override
  String get errSelectSmbShare => 'Wählen Sie zuerst einen SMB teilen.';

  @override
  String get errConfigureSmbShare => 'Konfigurieren Sie ein Ziel SMB teilen.';

  @override
  String get errTargetFolderIsFile => 'Target folder ist eine Datei.';

  @override
  String get errPartialDestinationChanged =>
      'Teilweise veränderte sich das Ziel.';

  @override
  String get errInvalidDestinationName => 'Invalid Destination Filename.';

  @override
  String get errWriteFolderRelative =>
      'Der Ordner muss relativ zu der Quellwurzel sein.';

  @override
  String get errTransferTooLarge => 'Die Datei ist größer als erwartet.';

  @override
  String get errTransferIncomplete => 'Die Dateiübertragung war unvollständig.';

  @override
  String get errDestinationNotDirectory => 'Das Ziel ist kein Verzeichnis.';

  @override
  String get errSourceNotWritable => 'Die Zielquelle ist nicht schriftlich.';

  @override
  String get errTransferCancelled => 'Transfer abgesagt werden.';

  @override
  String get errTransferSameNameLimit =>
      'Zu viele Dateien mit dem gleichen Namen.';

  @override
  String get syncEventPause => 'Pausen';

  @override
  String get syncEventComplete => 'abgeschlossen';

  @override
  String get syncEventExit => 'Spieler geschlossen';

  @override
  String get syncEventSeekBefore => 'Bevor Sie suchen';

  @override
  String get syncEventProgress => 'Fortschritt gespeichert';

  @override
  String get syncEventStart => 'Wiedergabe gestartet';

  @override
  String get syncEventBackground => 'App Hintergrund';

  @override
  String get syncEventMarkWatched => 'Markiert wie beobachtet';

  @override
  String get syncEventMarkUnwatched => 'Als ungesehen markiert';

  @override
  String get syncEventClear => 'Fortschritt klären';

  @override
  String get syncEventRestoreBefore =>
      'Vor der Wiederherstellung des Fortschritts';

  @override
  String get syncEventRestore => 'Fortschritt wiederhergestellt';

  @override
  String get billingPaymentIssue =>
      'Es gibt ein Problem mit Ihrer Verlängerungszahlung. Aktualisieren Sie Ihre Zahlungsmethode, auf der Sie sich angemeldet haben.';

  @override
  String get billingConfirmed => 'Ihr Abonnement wurde aktualisiert.';

  @override
  String get billingMemberCount => 'Space Mitglieder';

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
      'Kontaktieren Sie Ihren Space-Administrator, um den Plan zu ändern.';

  @override
  String get billingRelayContactAdmin =>
      'Dieser Raum ist aus dem Relay-Verkehr ausgebrochen. Kontaktieren Sie einen Space-Administrator oder warten Sie auf die nächste Abrechnungsperiode.';

  @override
  String get billingMemberLimit =>
      'Dieser Raum hat seine Mitgliedsgrenze erreicht. Wählen Sie ein vorhandenes Mitglied für dieses Gerät aus oder überprüfen Sie Ihre Pläne.';

  @override
  String get billingLocalPlayback =>
      'Mitglieder teilen diesen Plan. Lokale Wiedergabe ist immer verfügbar.';

  @override
  String get billingFamilyPlans => 'Familie';

  @override
  String get billingContinue => 'Weiter';

  @override
  String get billingConfirmPlan => 'Plan bestätigen';

  @override
  String billingChannel(String channel) {
    return 'Zahlungskanal: $channel';
  }

  @override
  String get billingRenewalTerms =>
      'Monatlich berechnet und automatisch erneuert. Überprüfen Sie den endgültigen Gesamtbetrag und das Erneuerungsdatum, an dem Sie bezahlen.';

  @override
  String get billingChangeTerms =>
      'Beim Checkout überprüfen Sie die endgültige Gebühr, alle Proration und wenn die Änderung wirksam wird.';

  @override
  String get billingCancelTerms =>
      'Deaktivieren Sie die automatische Verlängerung, wo Sie sich angemeldet haben. Ihr bezahlter Plan dauert bis zu dieser Abrechnungsperiode an, dann gelten kostenlose Grenzwerte.';

  @override
  String get billingManageTerms =>
      'Verwalten Sie Verlängerungen, aktualisieren Sie Ihre Zahlungsmethode oder sehen Sie Rechnungen an, auf die Sie sich angemeldet haben.';

  @override
  String get billingTitle => 'Abonnement';

  @override
  String get billingLoginRequired =>
      'Melden Sie sich an und verknüpfen Sie Ihr Konto in Space-Einstellungen, bevor Sie einkaufen.';

  @override
  String get billingUnavailable =>
      'Abonnementdaten sind nicht verfügbar. Bitte versuchen Sie es später noch einmal.';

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
      'Der Store oder die Abonnementprodukte sind auf diesem Gerät nicht verfügbar.';

  @override
  String get billingPurchaseFailed =>
      'Kann den Kauf nicht bestätigen. Aktualisieren oder Wiederherstellen von Einkäufen und erneut versuchen.';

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
      'Wiederherstellen Sie Ihre Einkäufe, bevor Sie dieses Abonnement ändern.';

  @override
  String get billingPurchaseInProgress =>
      'Ein Kauf ist bereits im Gange, beenden Sie es oder versuchen Sie es später erneut.';

  @override
  String get billingQuotaExhausted =>
      'Dieser Raum wurde aus dem Relay-Verkehr ausgelöst. Aktualisieren oder warten Sie auf die nächste Abrechnungsperiode.';

  @override
  String get billingIntro => 'Ein bisschen mehr Platz für alle zu Hause.';

  @override
  String get billingCurrentPlan => 'Der aktuelle Plan';

  @override
  String get billingNoSubscription => 'Kein Abonnement erforderlich';

  @override
  String get billingFreeDescription =>
      'Dein zu verwenden, auch ohne Abonnement.';

  @override
  String get billingChoosePlan => 'Wählen Sie Ihren Plan';

  @override
  String get billingPricePending => 'Preis nicht verfügbar';

  @override
  String billingMonthlyTraffic(String amount) {
    return '$amount GB / Monat';
  }

  @override
  String billingMembers(int count) {
    return '$count Familienmitglieder';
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
    return '$amount GB verwendet';
  }

  @override
  String get usageExhausted => 'Aufgebraucht';

  @override
  String usageProgress(String used, String total) {
    return '$used GB von $total GB verbraucht.';
  }

  @override
  String usageRenews(String date) {
    return 'Kontingent wird am $date zurückgesetzt';
  }

  @override
  String usageEnds(String date) {
    return 'Der aktuelle Zeitraum endet am $date';
  }

  @override
  String get usageViewPlans => 'Pläne';

  @override
  String get usageScope =>
      'Nur Übertragungen über den offiziellen Relay verwenden diese Zulassung. Lokale Verbindungen und Ihr eigenes Relay sind getrennt.';

  @override
  String get usageNotEnabled =>
      'Nutzungsverfolgung ist noch nicht verfügbar. Ihr Plan wird hier angezeigt, sobald es aktiviert ist.';

  @override
  String get plAudioCdRequired =>
      'CDA Dateien weisen auf ein Audio CD hin. Öffnen Sie die Strecke von einem Windows-Optiklaufwerk mit der ursprünglichen Festplatte eingefügt.';

  @override
  String get plProtectedAudioUnsupported =>
      'Die Wiedergabe von Protected Audible/AAX wird nicht unterstützt; wählen Sie eine autorisierte, unverschlüsselte Audio-Datei aus.';

  @override
  String get tvSettingsDescription =>
      'Anpassen von Wiedergabe, Untertiteln, Erscheinung und Freigabe.\nÖffnen Sie eine Einstellung für weitere Optionen.';

  @override
  String get videoCacheTitle => 'Video-Cache';

  @override
  String get videoCacheDescription =>
      'Speichert Videoindizes, zuletzt abgespielte und vorgeladene Daten auf diesem Gerät. Der Cache bleibt beim Neustart der App erhalten.';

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
  String get plInfoDynamicRange => 'Dynamische Quelle Reichweite';

  @override
  String get plInfoVideoOutput => 'Display Ausgang';

  @override
  String get plInfoRenderer => 'Video Renderer';

  @override
  String aiToolCallsSummary(int count) {
    return 'Geräteanrufe · $count';
  }

  @override
  String get aiReasoningDetails => 'Begründung';

  @override
  String get deviceEnrollmentTitle => 'Setzen Sie dieses Gerät ein';

  @override
  String deviceEnrollmentCount(int used, int limit) {
    return 'Geräte: $used/$limit';
  }

  @override
  String get deviceEnrollmentFull =>
      'Ihr Gerätelimit wurde erreicht. Wählen Sie ein Gerät aus, das Sie abmelden möchten, und ersetzen Sie es mit diesem Gerät.';

  @override
  String get deviceEnrollmentAvailable =>
      'Sie können auf diesem Gerät fortfahren oder ein altes Gerät auswählen, das Sie ersetzen möchten.';

  @override
  String get deviceEnrollmentReplace =>
      'Ersetzen Sie das ausgewählte Gerät und fahren Sie weiter';

  @override
  String get deviceEnrollmentContinue => 'Weiterhin auf diesem Gerät';

  @override
  String get deviceEnrollmentConfirm =>
      'Das ausgewählte Gerät wird abgerufen und verliert den Zugriff. Seine Uhrzeitverlauf bleibt, und dieses Gerät wird seine Uhrgruppe verwenden.';

  @override
  String get deviceEnrollmentAuthRequired =>
      'Melden Sie sich erneut mit einem Space-Administrator-Konto an, um Geräte zu verwalten.';

  @override
  String get deviceEnrollmentRefresh => 'Erfrischungsgeräte';

  @override
  String get spaceAutomaticSync => 'Die automatische Synchronisation ist auf';

  @override
  String get spaceAutomaticSyncHint =>
      'Änderungen synchronisieren sich automatisch im Hintergrund.';

  @override
  String get spaceSyncWaiting => 'Warten auf Sync';

  @override
  String get spaceSyncWorking => 'Wird synchronisiert';

  @override
  String get pairingDeviceHeading => 'Hinzufügen eines Anzeigegeräts';

  @override
  String get pairingDevicePrepare =>
      'Wählen Sie auf dem neuen Gerät einen vorhandenen Bereich anschließen und lassen Sie den Code QR auf dem Bildschirm.';

  @override
  String get pairingDeviceReview =>
      'Überprüfen Sie den Gerätennamen und wählen Sie die Anzeigegruppe aus. Er wird erst nach Ihrer Bestätigung angeschlossen.';

  @override
  String get pairingConnectorHeading => 'Verbinden Sie Ihre Mediendienste';

  @override
  String get pairingConnectorPrepare =>
      'Öffnen Sie im Connector-Manager „Einstellungen → Bereich verknüpfen → Kopplungscode erstellen“. Lassen Sie den Code auf dem Bildschirm sichtbar.';

  @override
  String get pairingConnectorReview =>
      'Überprüfen Sie den Namen des Connectors, bevor Sie ihn bestätigen. Seine veröffentlichten Mediendienste werden dann für diesen Raum verfügbar sein.';

  @override
  String get pairingPrepare => 'Vorbereiten auf das andere Gerät';

  @override
  String get pairingConfirm => 'Überprüfung vor der Bestätigung';

  @override
  String get pairingManual => 'Geben Sie stattdessen einen Pairing Code ein';

  @override
  String get pairingCodeHint =>
      'Verwenden Sie den auf dem anderen Gerät angezeigten Code oder fügen Sie seinen Pairing-Link ein. Validität folgt dem generierenden Gerät; wenn er abläuft, generieren Sie dort einen neuen Code.';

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
      'Löschen Sie Ihr Konto dauerhaft und melden Sie sich auf verschiedenen Geräten aus.';

  @override
  String get accountDeleteConfirmBody =>
      'Ihr OpenPlayX-Konto wird dauerhaft gelöscht und auf allen Geräten abgeschaltet.Kündigen Sie jedes aktive Abonnement separat im App Store, Google Play oder auf der Website, auf der Sie sich angemeldet haben.';

  @override
  String get accountDeleteConfirmAction => 'Dauerhaft löschen';

  @override
  String get spacePasswordTitle => 'Passwort für den Bereich';

  @override
  String get spacePasswordSetup => 'Passwort für den Bereich einrichten';

  @override
  String get spacePasswordUnlock => 'Bereich entsperren';

  @override
  String get spacePasswordChange => 'Passwort für den Bereich ändern';

  @override
  String get spacePasswordHint =>
      'Optional. Verwenden Sie mindestens 12 Zeichen, um unterstützte gespeicherte Service-Auskünfte auf neuen Geräten zu entsperren. Ihr Space-Passwort wird nicht an den Server gesendet.';

  @override
  String get spacePasswordUnlockHint =>
      'Geben Sie Ihr Space-Passwort einmal ein, um gespeicherte Service-Passwörter auf diesem Gerät zu entsperren.';

  @override
  String get spacePasswordConfirm => 'Passwort für den Bereich bestätigen';

  @override
  String get spacePasswordPrevious => 'Aktuelles Passwort für den Bereich';

  @override
  String get spacePasswordInvalid =>
      'Das Passwort ist falsch oder die verschlüsselte Sicherung ist geändert. Bitte versuchen Sie es erneut.';

  @override
  String get spacePasswordLength =>
      'Verwenden Sie mindestens 12 Zeichen und höchstens 1.024 Bytes (UTF-8).';

  @override
  String get spacePasswordMismatch => 'Die Passwörter passen nicht zusammen.';

  @override
  String get spacePasswordForgot => 'Passwort für den Bereich vergessen';

  @override
  String get spacePasswordReset => 'Passwort für den Bereich zurücksetzen';

  @override
  String get spacePasswordResetWarning =>
      'Das Reset ersetzt den Verschlüsselungsschlüssel. Die gespeicherten verschlüsselten Servicebestätigungen müssen erneut eingegeben werden; Bibliothek und Beobachtungshistorik bleiben erhalten.';

  @override
  String get spacePasswordLegacyMissing =>
      'Erhalten Sie Zugriff von einem vorhandenen Gerät aus, oder stellen Sie mit Ihrem verknüpften E-Mail-Konto eine Neuinstellung vor und geben Sie die Service-Auskünfte erneut ein.';

  @override
  String get spacePasswordFailed =>
      'Überprüfen Sie Ihre Verbindung und versuchen Sie es erneut. Wenn ein anderes Gerät das Passwort geändert hat, öffnen Sie diese Seite erneut.';

  @override
  String get spacePasswordRemember =>
      'Bewahren Sie dieses Passwort auf. Es gibt keinen separaten Wiederherstellungsschlüssel. Wenn kein Gerät den Speicherplatz freischalten kann, kann ein verknüpftes E-Mail-Konto es wieder einstellen, aber gespeicherte Service-Auskünfte müssen erneut eingegeben werden.';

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
      'Neue Geräte benötigen für jeden Service ein Passwort oder ein Token. Dieses Gerät kann sich an sie erinnern.';

  @override
  String get extLocalToken => 'Token auf diesem Gerät';

  @override
  String get extLocalTokenHint =>
      'Dieses Token bleibt auf diesem Gerät. Sie können den Service ohne Ihr Space-Passwort nutzen.';

  @override
  String get spacePasswordAnonymousSkipHint =>
      'Ohne eine verknüpfte E-Mail oder ein Spatial-Passwort bedeutet der Verlust aller angeschlossenen Geräte, dass dieser Raum nicht wiederhergestellt werden kann.';

  @override
  String get flowNext => 'Weitermachen';

  @override
  String get flowDetails => 'Lernen mehr';

  @override
  String get flowEmailTitle => 'Was ist Ihre E-Mail?';

  @override
  String get flowEmailHint => 'Wir senden Ihnen einen Verifizierungscode.';

  @override
  String get flowCodeTitle => 'Überprüfen Sie Ihre E-Mail';

  @override
  String get flowAccountTitle => 'Wählen Sie ein Login Passwort';

  @override
  String get flowAccountHint =>
      'Verwenden Sie mindestens 12 Zeichen für die Anmeldung bei Ihrem Konto.';

  @override
  String get flowSyncTitle => 'Synchronisieren Sie Ihre Service-Passwörter?';

  @override
  String get flowSyncHint =>
      'Gebraucht, um diesen Raum wiederherzustellen und gespeicherte Service-Auskünfte auf neuen Geräten zu entsperren – getrennt von Ihrem E-Mail-Login-Passwort.';

  @override
  String get flowEnableSync => 'Password Sync aktivieren';

  @override
  String get flowNewTitle => 'Wählen Sie ein Space Password';

  @override
  String get flowNewHint =>
      'Mindestens 12 Zeichen. Verwendet für die Platzwiederherstellung auf neuen Geräten, getrennt von Ihrem E-Mail-Login-Passwort.';

  @override
  String get flowConfirmTitle => 'Geben Sie es noch einmal ein';

  @override
  String get flowConfirmHint =>
      'Geben Sie Ihr neues Space Passwort erneut ein.';

  @override
  String get flowUnlockTitle => 'Gespeicherte Dienstpasswörter entsperren';

  @override
  String get flowUnlockHint =>
      'Sie müssen nur einmal auf diesem Gerät entsperren.';

  @override
  String get flowCurrentTitle => 'Geben Sie Ihr aktuelles Passwort ein';

  @override
  String get flowCurrentHint =>
      'Überprüfen Sie es, und wählen Sie dann ein neues Passwort.';

  @override
  String get flowResetTitle => 'Startet Passwort-Synchronisierung wieder?';

  @override
  String get flowResetHint =>
      'Sie müssen Service-Passwörter erneut eingeben. Ihre Bibliothek und die Geschichte beobachten bleiben.';

  @override
  String get flowResetContinue => 'Kontinuieren Sie die Kontoüberprüfung';

  @override
  String get flowResetVerify => 'Überprüfen Sie Ihr E-Mail-Konto';

  @override
  String get flowResetVerifyHint => 'Geben Sie Ihr Login Passwort ein.';

  @override
  String get flowSpaceIdTitle => 'Geben Sie Ihren Raum ein ID';

  @override
  String get flowSpaceIdHint =>
      'Finden Sie es in Space-Einstellungen auf Ihrem Originalgerät.';

  @override
  String get flowPasswordSaved => 'Password Sync aktiviert';

  @override
  String get flowPasswordChanged => 'Space Password geändert';

  @override
  String get flowPasswordReset => 'Passwort für den Bereich zurückgesetzt';

  @override
  String get flowPasswordUnlocked => 'Dieses Gerät ist unverschlossen';

  @override
  String get flowAnonymousWarning =>
      'Wenn Sie das Passwort überspringen, behalten Sie ein angeschlossenes Gerät. Ohne E-Mail oder ein Passwort bedeutet der Verlust aller Geräte, dass Sie diesen Raum nicht wiederherstellen können.';

  @override
  String get flowNotNow => 'Nicht jetzt';

  @override
  String flowStep(int current, int total) {
    return 'Schritt $current von $total';
  }

  @override
  String get flowSyncOff => 'Passwort sync off';

  @override
  String get flowSyncOn => 'Passwort Sync ist';

  @override
  String get flowDeviceLocked => 'Unlock auf diesem Gerät';

  @override
  String get spaceHomeIdentity => 'Mein Raum';

  @override
  String get spaceHomeDaily => 'Verwenden Sie auf Ihren Geräten';

  @override
  String get spaceHomeManage => 'Verwalten Sie Ihren Raum';

  @override
  String get spaceHomeDevicesHint => 'Anzeigen von Geräten in diesem Raum';

  @override
  String get spaceHomeMediaHint =>
      'Medienquellen auswählen, um geteilte Medien zu teilen und zu durchsuchen';

  @override
  String get spaceHomeRemoteHint =>
      'Verwalten von Home Connectors, Shared Services und Relay-Nutzung';

  @override
  String get spaceHomeAccountHint => 'Verwalten von E-Mail und Sign-in';

  @override
  String get spaceRemotePurpose =>
      'Home Services erreichen, während Sie weg sind';

  @override
  String get spaceRemoteHint =>
      'Binden Sie Ihren Home Connector an, und verwenden Sie dann die von ihm veröffentlichten Dienste.';

  @override
  String get spaceConnectorMeaning =>
      'Der Connector stellt die Verbindung zu Ihren Diensten zu Hause her';

  @override
  String get spaceConnectorMeaningHint =>
      'Verbindet Hausdienstleistungen wie Ihr NAS mit diesem Raum.';

  @override
  String get spaceRelayMeaning => 'Relay bietet den Remote Path';

  @override
  String get spaceRelayMeaningHint =>
      'Weiterleitet Verbindungen zwischen der App und Connector; der Knoten wird automatisch ausgewählt.';

  @override
  String get spaceRemoteEmpty => 'Kein Heimgerät noch verbunden';

  @override
  String get spaceRemoteEmptyHint =>
      'Folgen Sie den folgenden Schritten, um Connector auf Ihrem Heimcomputer oder NAS zu installieren und zu binden.';

  @override
  String get spaceDiagramPhone => 'Ihr Telefon';

  @override
  String get spaceDiagramForward => 'Remote Weiterleitung';

  @override
  String get spaceDiagramHome => 'Zuhause';

  @override
  String get spaceDiagramConnect => 'verbinden Dienstleistungen';

  @override
  String get spaceDiagramServices => 'Home Dienstleistungen';

  @override
  String get spaceDiagramAutomatic => 'Relay Node wird automatisch ausgewählt';

  @override
  String get spaceDiagramAccessible =>
      'Remote-Zugriff: Ihre Telefon-App verbindet sich über Relay mit Ihrem Home Connector, um auf Dateien zuzugreifen oder Downloaddienste zu nutzen.';

  @override
  String get spaceDiagramExamples => 'Files / Medien / Downloads';

  @override
  String get spaceConnectorDownload =>
      'Connector herunterladen und installieren';

  @override
  String get spaceConnectorDownloadStep =>
      '1. Connector herunterladen und installieren';

  @override
  String get spaceConnectorBindStep => '2. Bind dich an diesen Raum';

  @override
  String get spaceConnectorDownloadFailed =>
      'Die Download-Seite konnte nicht geöffnet werden. Bitte versuchen Sie es erneut.';

  @override
  String get spaceConnectorAdd => 'Hinzufügen von Connector';

  @override
  String get spaceAddDeviceHint =>
      'Scannen Sie den auf dem neuen Gerät angezeigten Code QR.';

  @override
  String get spaceReviewDevice => 'Überprüfung des Geräts';

  @override
  String get spaceDeviceGroupQuestion =>
      'Welche Gruppe sollte dieses Gerät verwenden?';

  @override
  String get spaceDeviceNewGroup => 'Erstellen einer Watch Group';

  @override
  String get spaceDeviceConfirm => 'Bestätigen und Hinzufügen von Geräten';

  @override
  String get spaceDeviceApproved =>
      'Gerät genehmigt. Es wird automatisch angeschlossen.';

  @override
  String get syncSpaceJoining => 'Freigabe erteilt. Gerät wird eingerichtet…';

  @override
  String get spacePairingUnavailable =>
      'Diese Anfrage ist nicht mehr verfügbar. Bitten Sie das neue Gerät um einen neuen Code.';

  @override
  String get spacePairingKeyMismatch =>
      'Der Code QR und die Anfrage stimmen nicht überein.';

  @override
  String get spaceRemoteStatusUnavailable =>
      'Können Sie den Connector-Status nicht laden';

  @override
  String get spaceRemoteNoPublishedServices => 'Keine aktiven Dienstleistungen';

  @override
  String get spaceRemoteServicesPublished =>
      'Home Dienstleistungen veröffentlicht';

  @override
  String get spaceRemotePublishedHint =>
      'Testen Sie einen veröffentlichten Dienst aus einem anderen Netzwerk, um den Remote-Zugriff zu überprüfen.';

  @override
  String get spaceRemoteSetupTitle => 'Einrichten eines Connectors';

  @override
  String get spaceRemoteInstallStepHint =>
      'Installieren und starten Sie Connector auf einem Gerät, das zu Hause angeschaltet bleibt.';

  @override
  String get spaceRemoteBindStepHint =>
      'Scannen Sie den Code QR oder geben Sie den von Connector angezeigten Pairing-Code ein.';

  @override
  String get spaceRemotePublishStep => '3. Veröffentlichen Sie einen Service';

  @override
  String get spaceRemotePublishStepHint =>
      'Im Connector-Manager fügen Sie die Dienste hinzu, die Sie teilen möchten, und aktivieren Sie sie.';

  @override
  String get spaceRemoteHowItWorks => 'Wie Remote Access funktioniert';

  @override
  String get spaceRemoteMediaAccess => 'Medienzugang';

  @override
  String get spaceRemoteMediaAccessHint =>
      'Wiedergeben aus Ihrer Bibliothek wie gewohnt. OpenPlayX verwendet eine direkte Verbindung, wenn verfügbar, und Relay für veröffentlichte Quellen, wenn nötig.';

  @override
  String get spaceRemoteServiceAccess => 'API / MCP Zugang';

  @override
  String get spaceRemoteServiceAccessHint =>
      'Öffnen Sie einen veröffentlichten MCP-Dienst unter „Einstellungen → Erweiterungen → MCP-Erweiterungen“, um die Verbindung zu prüfen.';

  @override
  String get spaceRemoteOtherServices =>
      'Andere veröffentlichte Dienstleistungen';

  @override
  String get spaceRemoteConnectorStatus => 'Connector Status';

  @override
  String get spaceRemoteNoRelayReport =>
      'No Relay Verbindung noch nicht berichtet.';

  @override
  String spaceRemoteLastRelayReport(String time) {
    return 'Letzter Relay-Bericht $time';
  }

  @override
  String get diagTitle => 'Diagnostik';

  @override
  String get diagHealth => 'Gesundheitssystem';

  @override
  String get diagChecking => 'Überprüfen ...';

  @override
  String diagIssues(int count) {
    return 'Aufmerksamkeitsbedürftige Artikel: $count';
  }

  @override
  String get diagNoIssues => 'Keine Probleme bei verifizierten Prüfungen';

  @override
  String get diagNoVerifiedIssues => 'Warten auf verifizierte Ergebnisse';

  @override
  String diagLastChecked(String time) {
    return 'Anzeige $time';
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
  String get diagSync => 'Synchronisierung mit Space';

  @override
  String get diagPlayerStorage => 'Player und Speicher';

  @override
  String get diagExternal => 'AI und externe Dienstleistungen';

  @override
  String get diagHealthy => 'Normale';

  @override
  String get diagAttention => 'Aufmerksamkeit braucht';

  @override
  String get diagUnavailable => 'Nicht verfügbar';

  @override
  String get diagUnconfigured => 'nicht konfiguriert';

  @override
  String get diagUnknown => 'Unbekannt';

  @override
  String get diagRecorded =>
      'Basierend auf dem neuesten verfügbaren Status für dieses Gerät.';

  @override
  String get diagUnchecked => 'Der neueste Status wurde nicht überprüft.';

  @override
  String get diagTimeout =>
      'Die Überprüfung ist abgeschlossen. Versuchen Sie es erneut oder überprüfen Sie die Verbindungseinstellungen.';

  @override
  String get diagCheckFailed =>
      'Die Untersuchung konnte die Ursache nicht bestätigen.';

  @override
  String get diagAccessDenied =>
      'Der Zugriff wurde verweigert. Überprüfen Sie die Quellberechtigungen oder melden Sie sich erneut an.';

  @override
  String get diagFileMissing =>
      'Die angeforderten Medien konnten nicht gefunden werden.';

  @override
  String get diagNoRoute => 'Die angeforderte Verbindung ist nicht verfügbar.';

  @override
  String get diagSyncPending =>
      'Dieses Gerät hat Änderungen, die auf Synchronisierung warten.';

  @override
  String get diagSyncFailed =>
      'Die letzte Synchronisation berichtete von einem Problem.';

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
      'Der Abonnement berichtete über ein Zahlungsproblem.';

  @override
  String get diagLowDisk => 'Der verfügbare Speicherplatz ist gering.';

  @override
  String get diagUnknownDisk =>
      'Wiedergabe wird unterstützt. Die Speicherkapazität ist auf diesem Gerät nicht verfügbar.';

  @override
  String get diagUnsupportedPlayer =>
      'Auf diesem Gerät ist keine unterstützte Wiedergabe-Engine verfügbar.';

  @override
  String get diagFolderReachable =>
      'Kann den Quellordner mit Ihrem aktuellen Zugriff auflisten.';

  @override
  String diagConfiguredCount(int count) {
    return 'Gesamtwertung: $count';
  }

  @override
  String diagPending(int count) {
    return 'Veränderungen im Vorfeld: $count';
  }

  @override
  String diagDisk(String amount) {
    return 'Verfügbar auf diesem Gerät: $amount GB';
  }

  @override
  String diagQuota(String amount) {
    return 'Verbleibende Relay-Zulassung: $amount GB';
  }

  @override
  String get diagSourceHint =>
      'Folderprüfungen sind für unterstützte direkte Quellen verfügbar. Remote- und Cloud-Quellen verwenden ihren neuesten aufgezeichneten Status.';

  @override
  String get diagCheckFolder => 'Überprüfen';

  @override
  String get diagRetrySync => 'Synchronisierung Retry';

  @override
  String get diagOpenSettings => 'Offene verwandte Einstellungen';

  @override
  String get diagTechnical => 'Technische Details';

  @override
  String get diagReport => 'Bericht und Feedback';

  @override
  String get diagReportHint =>
      'Vorschau, Kopie oder Beilage eines Diagnoseberichts.';

  @override
  String get diagReportPreview => 'Preview Bericht';

  @override
  String get diagPrivacy =>
      'Der Bericht enthält Ergebnisse und Zeitstempel, die Quellnamen, Wege, Adressen, Anmeldeinformationen und Medieninhalte ausschließen.';

  @override
  String get diagEnvironment => 'Inklusive App und OS Versionen';

  @override
  String get diagSaveReport => 'Speichern Sie JSON Bericht';

  @override
  String get diagExportFailed =>
      'Der Bericht konnte nicht exportiert werden.Versuchen Sie es erneut.';

  @override
  String get diagFeedbackPrivacy =>
      'OpenPlayX sendet Ihre Nachricht und jeden ausgewählten Bericht, wenn Sie Senden auswählen.';

  @override
  String get diagReproSteps => 'Schritte zur Reproduktion (optional)';

  @override
  String get diagAttach => 'Diagnose Bericht hinzufügen';

  @override
  String diagLastObserved(String time) {
    return 'Letzter Relay-Bericht: $time';
  }

  @override
  String get diagConnectorReported =>
      'Ein Connector meldete einen Relay-Node. Live-Reachbarkeit wurde nicht überprüft.';

  @override
  String get diagRecheckMedia => 'Überprüfen Sie diese Medien noch einmal';

  @override
  String get diagRetryPlayback => 'Zurückgehen und erneut abspielen';

  @override
  String get diagMediaAccess => 'Datei Zugang';

  @override
  String get diagDirectPath => 'Der direkte Weg';

  @override
  String get diagRelayPath => 'Relay Pfad';

  @override
  String get diagDecoder => 'Decodierung';

  @override
  String get diagFileReachable =>
      'Die Quelle hat dieses Element aufgelistet oder das Gerät hat die lokale Datei geöffnet.';

  @override
  String get diagDirectReachable =>
      'Der direkte Endpunkt antwortete mit seiner gepaarten Identität.';

  @override
  String get diagDirectUnavailable =>
      'Kann den direkten Endpunkt von diesem Gerät nicht überprüfen.';

  @override
  String get diagRelayEntryReachable =>
      'Der Relay-Eintrag hat die TLS-Check bestanden.';

  @override
  String get diagRelayEntryUnavailable =>
      'Der Relay-Eingang konnte nicht erreicht oder überprüft werden.';

  @override
  String get diagConnectorRecent =>
      'Der Connector hat kürzlich seinen Relay-Node gemeldet.';

  @override
  String get diagConnectorStale =>
      'Ein Connector hat seinen Relay-Node in letzter Zeit nicht gemeldet. Überprüfen Sie den Server, wenn die Wiedergabe betroffen ist.';

  @override
  String get diagSyncConflict =>
      'Eine Konfigurationsänderung widerspricht einer anderen Änderung. Überprüfen Sie sie in Space Sync.';

  @override
  String get diagCodecUnverified =>
      'Die Codec-Kompatibilität kann nur überprüft werden, indem die Medien im Player geöffnet werden.';

  @override
  String get diagCompatibilityTried =>
      'Der Spieler hat bereits eine zweite Entschlüsselungsmaschine ausprobiert.';

  @override
  String get diagProtectedMedia =>
      'Dieses Medium erfordert eine Audio-Disk oder verwendet nicht unterstützten Kopierschutz.';

  @override
  String get diagExternalVerified =>
      'Das Modellverzeichnis oder die Toolliste bestätigte die konfigurierte Fähigkeit.';

  @override
  String get diagExternalIncompatible =>
      'Der Service reagierte, aber sein Modellverzeichnis oder die Toolliste stimmten nicht mit der Konfiguration überein.';

  @override
  String get diagNetworkUnavailable =>
      'Die Quelle konnte über die aktuelle Verbindung nicht erreicht werden.';

  @override
  String get diagCodecs => 'Codecs erkannt';

  @override
  String get diagCodecIdentified =>
      'Die Datei-Metadaten identifizierten diese Codecs. Die Wiedergabe-Engine muss die Entschlüsselung noch überprüfen.';

  @override
  String get remotePlatformForgotPassword => 'Passwort vergessen?';

  @override
  String get remotePlatformForgotPasswordHelp =>
      'Wenn Sie Google oder Apple verknüpft haben, melden Sie sich bei diesem Anbieter an; wenn Sie sich einem vorhandenen Space anschließen, können Sie sich auch von einem anderen Gerät anmelden oder mit Ihrem Space-Passwort oder Wiederherstellungsschlüssel wiederherstellen.';

  @override
  String get remotePlatformEmailAlreadyRegistered =>
      'Diese E-Mail-Adresse ist bereits registriert. Sie können sich direkt anmelden.';

  @override
  String get remotePlatformSwitchToLogin => 'Zur Anmeldung wechseln';

  @override
  String get syncFailureUnavailable =>
      'Der Synchronisierungsdienst ist derzeit nicht erreichbar. Überprüfen Sie Ihr Netzwerk und versuchen Sie es erneut. Cache-Daten werden auf diesem Gerät gespeichert.';

  @override
  String get syncFailureNetwork =>
      'Die Netzwerkverbindung scheiterte beim Synchronisieren. Überprüfen Sie Ihr Netzwerk und versuchen Sie es erneut.';

  @override
  String get syncFailureAuth =>
      'Ihre Synchronisierungssitzung ist abgelaufen oder benötigt eine Verifizierung. Bitte melden Sie sich an oder überprüfen Sie dieses Gerät erneut.';

  @override
  String get syncContinueLocal => 'Fortsetzung mit lokalen / Cache-Medien';

  @override
  String get spaceNotJoinedStatus => 'Keinem Bereich beigetreten';

  @override
  String get pairingApproveAdminRequired =>
      'Nur ein Space-Administrator kann Geräte hinzufügen. Genehmigen Sie von einem Admin-Gerät oder bitten Sie Ihren Space-Administrator um Hilfe.';

  @override
  String get pairingScanUnsupportedTv =>
      'QR Scannen ist auf TV Geräten nicht verfügbar. Geben Sie den Pairing-Code unten manuell ein.';

  @override
  String get pairingScanUnsupportedPlatform =>
      'QR Scannen wird auf dieser Plattform nicht unterstützt. Geben Sie den Paarungscode unten manuell ein.';

  @override
  String get pairingScanErrorPermission =>
      'Erlauben Sie den Kamerazugriff in den Systemeinstellungen, wählen Sie ein Bild QR unten aus oder gehen Sie zurück, um den Pairing-Code manuell einzugeben.';

  @override
  String get pairingScanErrorUnsupported =>
      'Auf diesem Gerät oder Simulator wurde keine benutzerdefinierte Kamera erkannt. Wählen Sie ein Bild von QR unten aus oder gehen Sie zurück, um den Pairing-Code manuell einzugeben.';

  @override
  String get pairingScanBackToManual => 'Zurück zum Code manuell eingeben';

  @override
  String get syncCoverageSummaryAutoTitle => 'Synchronisieren automatisch';

  @override
  String get syncCoverageSummaryAutoBody =>
      'Netzwerkfreigabe und Medienserver (Jellyfin, Emby, Plex): Verbindungseinstellungen, verschlüsselte Anmeldeinformationen, Bibliothekskatalog und Anzeigegruppenverlauf.';

  @override
  String get syncCoverageSummaryReloginTitle =>
      'Melden Sie sich auf jedem Gerät erneut an';

  @override
  String get syncCoverageSummaryReloginBody =>
      'Cloud-Laufwerke synchronisieren ihre Konto- und Ordner-Einstellungen, aber die Anmeldegenehmigung bleibt pro Gerät.';

  @override
  String get syncCoverageSummaryLocalTitle => 'Auf diesem Gerät nur';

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
      'Zugriff und Streaming Ihrer Home-Media-Bibliothek, während Sie nicht zu Hause sind. Folgen Sie den folgenden Installationsschritten, um Ihren Home-Server zu verbinden.';

  @override
  String get spaceRemoteStepDone => 'Fertig';

  @override
  String get spaceRemoteStepPending => 'nicht getan';

  @override
  String get spaceRemoteBindDoneHint =>
      'Bindung an diesen Raum. Sie können bei Bedarf einen anderen Anschluss binden.';

  @override
  String get removeSource => 'Quelle entfernen';

  @override
  String removeSourceTitle(String name) {
    return 'Die Quelle „$name“ entfernen?';
  }

  @override
  String get removeSourceWillClearTitle =>
      'Lokale Daten müssen gelöscht werden';

  @override
  String get removeSourceWillKeepTitle => 'Unberührt bleiben';

  @override
  String removeSourceClearConnectionItems(int fileSources) {
    return 'Verbindungseinstellungen, Anmeldedetails und $fileSources Dateiquellen (Bibliotheksindex, Wiedergabefortschritt und Medieninformationen).';
  }

  @override
  String removeSourceActiveWorkNote(int playing, int running) {
    return '$playing aktive Wiedergaben und $running Anfragen können abgeschlossen werden.';
  }

  @override
  String removeSourceClearFileSourceItems(int count) {
    return 'Bibliotheksindex, Dateiaufzeichnungen, Wiedergabefortschritt und Medieninformationen für $count verknüpfte Elemente.';
  }

  @override
  String get removeSourceKeepFilesDetail =>
      'Originaldateien auf Ihrem Gerät, NAS, Media Server oder Cloud-Speicher werden nicht gelöscht.';

  @override
  String get sourceCommonSection => 'Häufig verwendete Quellen';

  @override
  String get scopeOverlapTitle => 'Folder Range Überlappung';

  @override
  String scopeOverlapExact(String name, String path) {
    return 'Bereits hinzugefügt als \"$name\" ($path).';
  }

  @override
  String scopeOverlapCoveredBy(String name, String path) {
    return 'Bereits mit dem Elternordner \"$name\" ($path) abgedeckt.';
  }

  @override
  String scopeOverlapCovers(String name, String path) {
    return 'Enthält bereits hinzugefügte Unterordner \"$name\" ($path).';
  }

  @override
  String scopeOverlapMore(int count) {
    return '$count mehr überlappende Ordner';
  }

  @override
  String get scopeOverlapReuse => 'Wiederverwendung bestehender';

  @override
  String get scopeOverlapAdjust => 'Auswahl anpassen';

  @override
  String get scopeOverlapContinue => 'Importe in jedem Fall';

  @override
  String get scanProgressTitle => 'Scannen von Folien';

  @override
  String get scanProgressDoneTitle => 'Vollständiger Scan';

  @override
  String get scanProgressFailedTitle => 'Scan scheitert';

  @override
  String get scanProgressScanningHint =>
      'Videos werden angezeigt, sobald sie gefunden wurden. Sie können die Mediathek bereits durchsuchen oder den Scan im Hintergrund fortsetzen.';

  @override
  String get scanProgressDoneEmptyHint =>
      'Keine unterstützten Video-Dateien wurden in diesem Ordner gefunden.';

  @override
  String get scanProgressStartBrowsing => 'Starten Sie Browsing';

  @override
  String get scanProgressContinueInBackground => 'Weiter im Hintergrund';

  @override
  String get localChangeFolder => 'Ändern Sie das Folder';

  @override
  String get localSelectedFolderLabel => 'ausgewählte Folien';

  @override
  String get localFolderPickCancelled =>
      'Die Ordnerwahl wurde abgesagt. Tippen Sie oben, um einen Ordner auszuwählen.';

  @override
  String get localFolderPermissionDenied =>
      'Der Zugriff auf diesen Ordner wurde verweigert. Erlauben Sie den Speicherzugriff in den Systemeinstellungen und versuchen Sie es erneut.';

  @override
  String get localFolderNoVideos =>
      'In diesem Ordner wurden keine unterstützten Videodateien gefunden. Sie können einen anderen Ordner auswählen oder Videos später hinzufügen.';

  @override
  String get cloudSignInHelpOneDrive =>
      'Wählen Sie den unten stehenden Root-Ordner aus. Um OneDrive vollständig zu deaktivieren, entfernen Sie diese App auch in Ihren Microsoft-Konto-Berechtigungen.';

  @override
  String get cloudSignInHelpGoogleDrive =>
      'Nur Lesezugriff auf Google Drive. Wählen Sie nach der Anmeldung unten den Stammordner aus. Um den Zugriff vollständig zu widerrufen, entfernen Sie die App auch aus den Berechtigungen Ihres Google-Kontos.';

  @override
  String get cloudSignInHelpDropbox =>
      'Lesen-nur-Zugriff auf Dropbox. Wählen Sie nach der Anmeldung den unten stehenden Root-Ordner aus. Um den Zugriff vollständig zu widerrufen, entfernen Sie auch diese App in Ihren Dropbox Connected Apps-Einstellungen.';

  @override
  String get cloudDisconnectHelpOneDrive =>
      'Löscht lokale Anmeldeinformationen und stoppt OneDrive-Anfragen.Entfernen Sie diese App auch in Ihren Microsoft-Konto-Berechtigungen, um die Plattformgewährung zu widerrufen.';

  @override
  String get cloudDisconnectHelpGoogleDrive =>
      'Reinigt lokale Anmeldeinformationen und stoppt Google Drive-Anfragen.Entfernen Sie diese App auch in Ihren Google-Konto-Berechtigungen, um die Plattform-Zuschüsse zu widerrufen.';

  @override
  String get cloudDisconnectHelpDropbox =>
      'Löscht lokale Anmeldeinformationen und stoppt Dropbox-Anfragen.Entfernen Sie diese App auch in Ihren Dropbox Connected Apps-Einstellungen, um die Plattformzuschüsse zu widerrufen.';

  @override
  String get cloudAuthStatusUnauthorized => 'Nicht autorisiert';

  @override
  String get cloudAuthStatusAuthorizing => 'Genehmigung ...';

  @override
  String get cloudAuthStatusAuthorized => 'autorisiert';

  @override
  String get cloudAuthStatusExpired => 'Abgelaufen oder widerrufen';

  @override
  String get cloudReauthorizeAction => 'Reautorisieren';

  @override
  String cloudAuthorizedAccount(String account) {
    return 'Rechnung: $account';
  }

  @override
  String get cloudFolderSelectPrompt =>
      'Die Autorisierung ist abgeschlossen. Wählen Sie unten einen Ordner aus, um den Zugriff einzuschränken, oder speichern Sie, um alle Dateien zu verwenden.';

  @override
  String get cloudUseAllFiles => 'Verwenden Sie alle Dateien (Root)';

  @override
  String get webdavPresetRequiredAccountHelp =>
      'Erforderlich. Geben Sie das Konto für diesen WebDAV-Dienst ein.';

  @override
  String get webdavPresetRequiredPasswordHelp =>
      'Erforderlich. Geben Sie das Passwort der WebDAV-App ein.';

  @override
  String webdavPresetUrlExample(String url) {
    return 'Beispiel URL: $url';
  }

  @override
  String get webdavPresetCredentialsRequired =>
      'Geben Sie den WebDAV-Benutzernamen und das Passwort ein.';

  @override
  String get s3AccessModeLabel => 'Zugriffsmodus';

  @override
  String get s3ModeCredentials => 'Zugangsdaten';

  @override
  String get s3ModePublic => 'Öffentlicher Zugang';

  @override
  String get s3ModeCredentialsHelp =>
      'Erfordert den Access-Schlüssel ID und den Secret Access-Schlüssel, um Anfragen zu signieren.';

  @override
  String get s3ModePublicHelp =>
      'Für öffentliche Lesebücher. Keine Zugriffsschlüssel erforderlich oder gesendet.';

  @override
  String get s3AccessKeyHelp =>
      'Identifizieren Sie Ihr S3-Konto oder Ihren IAM-Benutzer.';

  @override
  String get s3SecretKeyHelp =>
      'Private Zugriffsschlüssel, der zur Unterzeichnung von Anfragen verwendet wird (erforderlich).';

  @override
  String get s3AccessKeyRequired => 'Eingeben Sie den Access Key ID.';

  @override
  String get s3SecretKeyRequired => 'Geben Sie den Secret Access Key ein.';

  @override
  String get plexSignedInAccount => 'Plex Konto eingeben';

  @override
  String get plexConnectDisabledSignIn =>
      'Melden Sie sich zuerst bei Ihrem Plex-Konto an, um die Verbindung zu ermöglichen.';

  @override
  String get plexConnectDisabledSelectServer =>
      'Wählen Sie einen Plex-Server oben aus, um die Verbindung zu ermöglichen.';

  @override
  String get plUnmute => 'Unmutig';

  @override
  String get plErrorNetworkTitle => 'Netzwerkverbindung fehlgeschlagen';

  @override
  String get plErrorNetworkHint =>
      'Überprüfen Sie Ihre Netzwerk- oder Serververbindung und versuchen Sie es erneut.';

  @override
  String get plErrorAuthTitle => 'Anmeldung abgelaufen oder Zugang verweigert';

  @override
  String get plErrorAuthHint =>
      'Melden Sie sich erneut bei dieser Quelle an oder überprüfen Sie Ihre Dateiberechtigungen.';

  @override
  String get plErrorNotFoundTitle => 'Datei nicht gefunden';

  @override
  String get plErrorNotFoundHint =>
      'Die Datei wurde möglicherweise verschoben, umbenannt oder gelöscht. Zurückgehen, um eine andere Quelle auszuwählen.';

  @override
  String get plErrorFormatTitle => 'Nicht unterstütztes Format oder Codec';

  @override
  String get plErrorFormatHint =>
      'Dieser Player konnte das Videoformat nicht entschlüsseln. Versuchen Sie eine andere Version oder führen Sie Diagnostik aus.';

  @override
  String get plErrorFallbackHint =>
      'Sie können die Wiedergabe erneut versuchen, in der Detailansicht die Quelle wechseln oder die Diagnose ausführen.';

  @override
  String get plErrorBackToDetail => 'Zur Detailansicht zurück';

  @override
  String get extVideoSearchEntry => 'Externe Video-Suche';

  @override
  String get extDownloadTasksTitle => 'Video-Downloads';

  @override
  String get extDownloadTasksEmpty => 'Keine Video Downloads noch.';

  @override
  String get extCreateDownloadTask => 'Download-Aufgabe erstellen';

  @override
  String get extTransferAwaitingPath =>
      'Transfer abgeschlossen, warten auf einen zugänglichen Weg';

  @override
  String get extTransferPlayNow => 'Spiele jetzt';

  @override
  String get extTransferAddToLibrary => 'Hinzufügen in die Bibliothek';

  @override
  String get extTransferViewDetails => 'Einzelheiten';

  @override
  String get extTransferTargetSource => 'Zielquelle';

  @override
  String get extTransferTargetFolder => 'Zielfolie';

  @override
  String get aiStageConnecting => 'verbinden';

  @override
  String get aiStageDownloading => 'Downloaden';

  @override
  String get aiStageWriting => 'Schreiben';

  @override
  String get aiStageComplete => 'abgeschlossen';

  @override
  String get assistantAdvancedSettingsHint =>
      'Chat-Modell und Sprachtranscription werden unabhängig konfiguriert.';

  @override
  String get advancedModeCloud => 'Aktuell: Cloud Service';

  @override
  String advancedModeCustom(String model) {
    return 'Aktuell: Eigene API · $model';
  }

  @override
  String get aiTabCustomApi => 'Schlagwort API';

  @override
  String get aiEnableCustomApi => 'Ermöglichen Sie die Anpassung API';

  @override
  String get aiSettingsApplied => 'Gespeichert und aktiv.';

  @override
  String get statusBuiltInSupported => 'eingebaute';

  @override
  String get statusInstanceConfigured => 'Verbindung konfiguriert';

  @override
  String get statusNoInstanceConfigured => 'Keine Verbindung';

  @override
  String get statusCurrentlyAvailable => 'Jetzt verfügbar';

  @override
  String get plgLocalModelNotInstalled => 'Lokales Modell nicht installiert';

  @override
  String get plgInstallOrConfigure => 'Installation / Konfiguration';

  @override
  String get asrProtocolOpenAiHint =>
      'Erforderlich: Dienst-URL und Modell. Verwendet /audio/transcriptions. Bei selbst gehosteten Servern ist der API-Schlüssel optional.';

  @override
  String get asrProtocolOpenPlayXHint =>
      'Erforderlich: Dienst-URL und Modell. Verwendet die OpenPlayX-API-Endpunkte /v1/capabilities und /v1/transcription-jobs.';

  @override
  String get asrServiceModelRequired => 'Geben Sie einen Modellnamen ein.';

  @override
  String get asrServiceLanguageInvalid =>
      'Geben Sie \"auto\" oder einen Sprachencode mit 2-3 Buchstaben ein (z.B. zh, en).';

  @override
  String get asrServiceTestOk =>
      'Verbindungstest erfolgreich. Wählen Sie „Speichern“, um die Änderungen zu übernehmen.';

  @override
  String get asrServiceTestUnauthorized =>
      'Authentifizierung fehlgeschlagen. Überprüfen Sie Ihren Zugriffstoken.';

  @override
  String get asrServiceTestModelMissing =>
      'Verbunden, aber das angegebene Modell ist nicht in diesem Service verfügbar.';

  @override
  String get asrServiceTestUnreachable =>
      'Kann den Service nicht erreichen. Überprüfen Sie die URL und das Netzwerk.';

  @override
  String get asrServiceTestTimeout =>
      'Die Verbindung ist zeitlich ausgeschaltet.';

  @override
  String get asrServiceTestTlsFailed =>
      'TLS Zertifikatüberprüfung fehlgeschlagen.';

  @override
  String get asrServiceTestFailed =>
      'Verbindungstest fehlgeschlagen. Überprüfen Sie das Protokoll, URL und die Anmeldeinformationen.';

  @override
  String get asrModeReady => 'Bereit';

  @override
  String get asrModeNeedDownload => 'Das Modell muss heruntergeladen werden';

  @override
  String get asrModeNeedConfig => 'Service-Setup erforderlich';

  @override
  String get pluginSetupSteps => 'Setzen Sie Schritte';

  @override
  String get tmdbGoogleSignIn => '1. Melden Sie sich bei Google bei TMDB an';

  @override
  String get tmdbGoogleSignInHint =>
      'Melden Sie sich in Ihrem Browser an, und kehren Sie hier zurück. überspringen Sie diesen Schritt, wenn Sie bereits angemeldet sind.';

  @override
  String get tmdbRequestToken => '2. Bitten und Kopieren des Tokens';

  @override
  String get tmdbRequestTokenHint =>
      'Öffnen Sie die API-Einstellungen von TMDB und kopieren Sie das Lesezugriffstoken, sobald es verfügbar ist.';

  @override
  String get tmdbPasteToken => '3. Paste und überprüfe den Token';

  @override
  String get tmdbPasteTokenHint =>
      'Fügen Sie das Token oben in „TMDB-Lesezugriffstoken“ ein und wählen Sie „Prüfen und speichern“.';

  @override
  String get tmdbTabCustomToken => 'Eigenes Token (direkt)';

  @override
  String get tmdbEnableCustomToken => 'Eigenes Token aktivieren';

  @override
  String get followSystemOrientationDescription =>
      'Bei deaktivierter Option bleibt die Bildschirmausrichtung während der Wiedergabe unverändert. Sie können den Bildschirm im Player weiterhin manuell drehen. Die Einstellung gilt sofort. Eine manuelle Drehung gilt für die laufende Wiedergabe.';

  @override
  String get videoCacheEmptyHint => 'Der Video-Cache ist leer.';

  @override
  String videoCacheClearedDetail(String freed, String remaining) {
    return 'Freigegeben: $freed. Belegt: $remaining.';
  }

  @override
  String get subtitleDefaultLanguageDescription =>
      'Gilt für die automatische Untertitelauswahl. „System“ verwendet die Gerätesprache. Wenn es keine passende Spur gibt, wird zuerst eine erzwungene oder voreingestellte Spur verwendet. Andernfalls bleiben die Untertitel aus.';

  @override
  String get subtitleSizePreviewLabel => 'Vorsicht';

  @override
  String get subtitleSizePreviewSample => 'Untertitelvorschau';

  @override
  String get updateAppTitle => 'App Aktualisierung';

  @override
  String get updateNotChecked => 'Tippen Sie auf neue Versionen zu überprüfen.';

  @override
  String get userFeedbackContextTitle => 'Diagnostischer Kontext';

  @override
  String get userFeedbackDraftRestored =>
      'Entwurf beibehalten. Es wird nach der Einreichung klar.';

  @override
  String get diagHealthyWithOthers =>
      'Überprüfte Artikel sind gesund; einige Artikel sind nicht überprüft oder nicht konfiguriert.';

  @override
  String get diagNoCheckedItems =>
      'Noch keine gesunden Artikel überprüft; einige Artikel sind nicht überprüft oder nicht konfiguriert.';

  @override
  String diagCountHealthy(int count) {
    return 'Funktionsfähig · $count';
  }

  @override
  String diagCountIssues(int count) {
    return 'Ausgabe $count';
  }

  @override
  String diagCountUnknown(int count) {
    return 'Unbekannt $count';
  }

  @override
  String diagCountUnconfigured(int count) {
    return 'Nicht konfiguriert $count';
  }

  @override
  String get diagVerifyAllSources => 'Alle Quellen überprüfen';

  @override
  String diagVerifyingSourcesProgress(int completed, int total) {
    return 'Überprüfung $completed/$total ...';
  }

  @override
  String get diagExternalServices => 'Konfigurierte externe Dienste';

  @override
  String get remotePlatformLoginOrRegister =>
      'Anmelden oder Registrieren mit E-Mail';

  @override
  String get remotePlatformNetworkRetry =>
      'Netzwerk nicht verfügbar. Überprüfen Sie Ihre Verbindung und versuchen Sie es erneut.';

  @override
  String syncSpaceExpiresIn(String remaining) {
    return 'Der Code läuft bei $remaining aus. Keine Daten werden freigegeben, bis ein vorhandenes Gerät genehmigt wurde.';
  }

  @override
  String get syncSpaceExpiresFallback =>
      'Dieser Pairing-Code ist zeitlich begrenzt. Keine Daten werden geteilt, bis ein vorhandenes Gerät genehmigt wurde.';

  @override
  String get welcomeSyncRecoveryTitle => 'Bereichssynchronisierung fortsetzen';

  @override
  String get welcomeSyncRecoveryAction => 'Synchronisierung erneut versuchen';

  @override
  String get spacePasswordSpaceIdRequired => 'Geben Sie die Bereichs-ID ein.';

  @override
  String get sourceVerifyAction => 'Überprüfen';

  @override
  String get sourceRepairAction => 'Beheben';

  @override
  String get browseFullPathTitle => 'Vollständiger Weg';

  @override
  String get browseViewFullPath => 'Sehen Sie den vollen Weg';

  @override
  String get savedConnectionIndexOnlyHelp =>
      'Wählen Sie eine gespeicherte Verbindung und anschließend einen Ordner. Der Scan erstellt nur einen Index. Ihre Dateien werden dabei weder heruntergeladen noch verändert.';

  @override
  String scanScopeCurrentTarget(String path) {
    return 'Zielweg: $path';
  }

  @override
  String get smbUnsupportedPortInline =>
      'Derzeit wird nur der Standardport SMB 445 unterstützt.Entfernen Sie den benutzerdefinierten Port, z. B. 192.168.1.10 oder smb://192.168.1.10/Movies.';

  @override
  String get remoteRelayLastCheck => 'Relay Status überprüfen';

  @override
  String remoteRelayLastCheckedAt(String time) {
    return 'Letzte Überprüfung: $time';
  }

  @override
  String get remoteRelayNotChecked =>
      'Noch nicht überprüft. Aktualisieren, um den Status von Relay zu überprüfen.';

  @override
  String get remoteRelayUnconfigured =>
      'Relay ist für diesen Raum nicht konfiguriert.';

  @override
  String get remoteRelayCheckFailed =>
      'Die Überprüfung ist gescheitert.Erfrischen Sie, um es erneut zu versuchen.';

  @override
  String billingRelayRemaining(String amount) {
    return '$amount GB übriggeblieben';
  }

  @override
  String get homeSyncOfflineLocalEmpty =>
      'Ihr Raum bleibt verbunden – Sie können eine lokale Videodatei öffnen, um sie abzuspielen.';

  @override
  String get librarySearchNoResultsHint =>
      'Versuchen Sie ein anderes Schlüsselwort oder löschen Sie die Suche, um Ihre Bibliothek zu durchsuchen.';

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
  String get libraryBrowseSearch => 'Suche';

  @override
  String get libraryBrowseByScore => 'Nach Bewertung';

  @override
  String get libraryBrowseByAge => 'Nach Altersfreigabe';

  @override
  String get libraryBrowseAllAges => 'Ohne Altersbeschränkung';

  @override
  String get librarySearchClear => 'Klare Suche';

  @override
  String get detailPlayFromBeginning => 'Von Anfang an abspielen';

  @override
  String get extDownloadConfirmTitle => 'Download bestätigen';

  @override
  String get extDownloadTargetVideo => 'Ziel Video';

  @override
  String get extDownloadSummary => 'Aufgabe Zusammenfassung';

  @override
  String get extDownloadSubmit => 'Download starten';

  @override
  String get extDownloadCreateFailed =>
      'Die Download-Aufgabe konnte nicht erstellt werden. Prüfen Sie die Einstellungen und versuchen Sie es erneut.';

  @override
  String get extStatusNeedsAuth => 'Genehmigung erforderlich';

  @override
  String get extStatusConnectFailed => 'Verbindung fehlgeschlagen';

  @override
  String get extStatusUnknown => 'Status unbekannt';

  @override
  String get aiToolsExpandDetails => 'Zeigen Sie erweiterte AI Werkzeugdetails';

  @override
  String get aiToolsCollapseDetails =>
      'Verbergen Sie erweiterte AI-Tooldetails';

  @override
  String detailViewAllSeasonEpisodes(String season, int count) {
    return 'Alle $count in $season anzeigen';
  }

  @override
  String get aiTestBeforeSaveHint =>
      'Sie können zuerst die Verbindung testen. Wählen Sie anschließend „Speichern“, um die Einstellungen zu übernehmen.';

  @override
  String get statusConnectionUnverified => 'Verbindung nicht überprüft';

  @override
  String get diagSourceNotVerified =>
      'Noch nicht überprüft · Tippen Sie auf Überprüfen, um die Verbindung zu überprüfen';

  @override
  String get diagSourceNotVerifiedRemote =>
      'Noch nicht überprüft · Bei nächsten Zugriffen automatisch überprüft';

  @override
  String get diagSourceLastOk =>
      'Letzter Zugriff gelungen · In dieser Sitzung nicht erneut überprüft';

  @override
  String get diagSourceLastFailed =>
      'Letzte Verbindung fehlgeschlagen · Zum erneuten Prüfen „Überprüfen“ wählen';

  @override
  String diagBatchVerifySummary(int healthy, int issues) {
    return 'Last batch check: $healthy gesund, $issues mit Problemen';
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
  String get plPrefSwipeHint =>
      'Seitlich zum Spulen, nach oben oder unten für Helligkeit und Lautstärke. Wenn aus, nutze die Zeitleiste und die Regler des Geräts.';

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
      'Für SDR-Videos. Hochskalierung hilft vor allem bei niedriger Auflösung und verbraucht mehr Akku. Bei ausgelassenen Bildern wird ein leichterer Modus verwendet.';

  @override
  String get plHighlights => 'HDR-Lichter';

  @override
  String get plHighlightsHint =>
      'Zeigt Lampen, Sonne und Reflexe in SDR-Videos heller. Bei hoher Bildschirmhelligkeit schwächer; verbraucht mehr Akku.';

  @override
  String plEnhancementActive(String mode) {
    return 'Derzeit aktiv: $mode';
  }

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
      'Den Consumer-API-Schlüssel oben einfügen und auf „Prüfen & Speichern“ tippen.';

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
}
