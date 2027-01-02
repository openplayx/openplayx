// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get home => 'ホーム';

  @override
  String get library => 'ライブラリ';

  @override
  String get sources => 'ソース';

  @override
  String get plugins => 'アシスタント';

  @override
  String get settingsPlugins => 'プラグイン';

  @override
  String get pluginPresetBadge => 'プリセット';

  @override
  String get pluginLocalBadge => 'ローカル';

  @override
  String get pluginCustomBadge => 'カスタム';

  @override
  String get pluginSubtitleRecognition => '字幕認識';

  @override
  String get pluginMetadataLookup => 'メディア情報の取得';

  @override
  String get pluginMetadataExtraction => '映画やテレビ番組の情報を取得';

  @override
  String get pluginWebExploration => 'ウェブ検索';

  @override
  String get pluginMediaProcessing => 'メディア処理';

  @override
  String get pluginAskModel => 'アシスタントのチャットモデル';

  @override
  String get pluginAskVoiceInput => 'アシスタントの音声入力';

  @override
  String get pluginCustomPlugins => 'MCP拡張機能';

  @override
  String get pluginCustomPluginsHint =>
      'MCPでカスタムサービスに接続すると、そのサービスが提供するAIツールを確認できます。';

  @override
  String get pluginConnectMcp => 'MCPサービスを追加';

  @override
  String get pluginAiAndVoiceSection => 'AIと音声';

  @override
  String get pluginAiAndVoiceTitle => 'AIチャットと音声入力';

  @override
  String get pluginAiAndVoiceSummary => '言語モデルと音声入力';

  @override
  String get pluginRecognitionSummary => '動画の音声を字幕に変換';

  @override
  String get pluginMetadataSection => 'メディア情報';

  @override
  String get pluginMetadataOnline => 'オンラインメタデータ';

  @override
  String get pluginMetadataLocal => 'ローカルのメタデータ';

  @override
  String get pluginMetadataFooter => '対応するメディアの種類はプロバイダーによって異なります。';

  @override
  String get pluginMetadataTmdbSummary => '映画とシリーズ';

  @override
  String get pluginMetadataNfoSummary => 'メディアと同じフォルダーのNFOファイルを読み込む';

  @override
  String get pluginNetworkSection => 'ネットワークと拡張';

  @override
  String get pluginWebSummary => 'AIアシスタント向けウェブ検索';

  @override
  String get pluginWebServiceSection => '検索サービス';

  @override
  String get pluginWebCustomTitle => 'カスタムTavily';

  @override
  String get pluginWebCustomSummary => 'TavilyのAPIキーを入力';

  @override
  String get pluginMcpEmptyTitle => '接続はまだありません';

  @override
  String get pluginMcpEmptySummary => '外部ツールやサービスをAIアシスタントに接続します。';

  @override
  String get pluginMcpTrustFooter =>
      '信頼できるサービスにのみ接続してください。接続後にツールとアクセス権を管理できます。';

  @override
  String get pluginMcpServicesTitle => '接続済みのサービス';

  @override
  String pluginMcpServiceCount(int count) {
    return '接続済みのサービス $count 件';
  }

  @override
  String get pluginMediaSources => 'メディアソース';

  @override
  String get pluginSourcesSummary => '既存のメディアソースを管理';

  @override
  String get pluginMediaProcessingSummary => 'FFmpeg · デバイス内で処理';

  @override
  String get pluginLanguageModelSection => '言語モデル';

  @override
  String get pluginVoiceInputSection => '音声入力';

  @override
  String get pluginCurrentSelection => '現在の選択';

  @override
  String get pluginModelPlatformSummary => 'OpenPlayXが提供するモデルです。設定は不要です。';

  @override
  String get pluginVoicePlatformSummary =>
      '設定は不要です。音声入力の録音は文字起こしのためにアップロードされます。';

  @override
  String get pluginCustomServiceTitle => 'カスタムサービス';

  @override
  String get pluginCustomVoiceTitle => 'カスタム音声サービス';

  @override
  String get pluginModelCustomSummary => 'お持ちのAPIキーとモデルを使用';

  @override
  String get pluginVoiceCustomSummary => 'アドレス、モデル、APIキーを設定';

  @override
  String get pluginAsrDefaultSection => '既定の音声認識サービス';

  @override
  String get pluginAsrLocalSummary => '音声はアップロードされず、このデバイス上で処理されます。';

  @override
  String get pluginAdvancedInfo => '詳細情報';

  @override
  String get pluginAsrLocalTitle => 'デバイス上の音声認識';

  @override
  String get pluginAsrModelsTitle => 'Whisperモデル';

  @override
  String get pluginAsrCustomTitle => 'カスタム音声認識';

  @override
  String get pluginSourcesPermissions => 'ソースごとに接続と書き込み権限を管理します。';

  @override
  String get pluginSourcesOpen => 'ソース管理を開く';

  @override
  String get pluginMediaProcessingAvailability => '利用できる機能はデバイスによって異なります。';

  @override
  String get pluginSupportedCapabilities => '対応機能';

  @override
  String get pluginMcpConnectionMethod => '接続方法';

  @override
  String get pluginMcpManualTitle => 'カスタムHTTP／MCP';

  @override
  String get pluginMcpManualSummary => 'サービスアドレスを入力';

  @override
  String get pluginMcpConnectorTitle => '自宅のConnector';

  @override
  String get pluginMcpConnectorSummary => '公開済みのMCPサービスを選択';

  @override
  String get pluginMcpConnectionFooter => 'このサービスは、このデバイスからアクセスできる必要があります。';

  @override
  String get pluginMcpPublishedServices => '公開済みのMCPサービス';

  @override
  String get pluginMcpConnectorEmpty => 'ここで使うには、リモートアクセスでMCPサービスを公開してください。';

  @override
  String get pluginMcpManualPage => 'MCPサービスに接続';

  @override
  String get pluginMcpDetect => 'サービスを検出';

  @override
  String get pluginMcpConfirm => '接続を確認';

  @override
  String get pluginMcpEditDetails => '接続情報を編集';

  @override
  String get pluginMcpAllowAi => 'AIからのアクセスを許可';

  @override
  String get pluginMcpAllowAiLater => '接続後、サービスの詳細画面でAIのアクセス権を管理できます。';

  @override
  String get pluginMcpUpdateToken => 'アクセストークンを更新';

  @override
  String get pluginMcpTokenOptional => 'アクセストークン（任意）';

  @override
  String get pluginVerifyAndSave => '確認して保存';

  @override
  String get pluginUsePlatform => 'プラットフォームのサービスを使用';

  @override
  String get pluginPlatformService => 'プラットフォームのサービス';

  @override
  String get pluginServiceMode => 'サービスモード';

  @override
  String get pluginPlatformPreset => 'プラットフォームのプリセット';

  @override
  String get pluginPublicService => 'パブリックサービス';

  @override
  String get pluginVoiceUploadNotice =>
      '録音した音声は設定済みのサービスへ送信されます。APIキーはこのデバイスにのみ保存されます。';

  @override
  String get pluginNfoContents =>
      'メディアと同じフォルダーにあるNFOファイルから、タイトルやあらすじなどを読み込みます。';

  @override
  String get pluginTmdbCustomKey => 'カスタムAPIキー';

  @override
  String get pluginSetAsDefault => '既定に設定';

  @override
  String get pluginWhisperAvailable => 'ダウンロードできます';

  @override
  String get pluginWhisperTiny => '最も高速で、リソース消費が最小';

  @override
  String get pluginWhisperBase => '速度と認識精度のバランスを重視';

  @override
  String get pluginWhisperSmall => '認識精度が高く、リソースを多く使用';

  @override
  String get pluginWhisperRecommended => '初めて使うときにおすすめ';

  @override
  String get aiTools => 'AIツール';

  @override
  String get aiToolsTvLookup => 'テレビ番組と放送日を調べる';

  @override
  String get aiToolsAnimeLookup => 'アニメを調べる';

  @override
  String get extCategorySearch => '検索';

  @override
  String get extCategoryDownload => 'ダウンロード';

  @override
  String get extCategoryWatch => '視聴';

  @override
  String get aiToolsLibrary => 'ライブラリと再生';

  @override
  String get aiToolsWebSummary => 'ウェブを検索したり、指定したページの内容を読み取ったりします。';

  @override
  String get aiToolsOpen => 'ツールを開く';

  @override
  String get aiToolsSettings => '設定を開く';

  @override
  String get aiToolsUse => 'アシスタントで使う';

  @override
  String aiToolsDraft(String tool) {
    return '$toolを使って次のことを手伝ってください：';
  }

  @override
  String get pluginAiMethods => 'AIが呼び出せるメソッド';

  @override
  String get settings => '設定';

  @override
  String get settingsGeneral => '一般';

  @override
  String get settingsAccount => 'アカウント';

  @override
  String get settingsMediaLibrary => 'メディアライブラリ';

  @override
  String get settingsApplication => 'アプリ';

  @override
  String get system => 'システムに合わせる';

  @override
  String get light => 'ライト';

  @override
  String get dark => 'ダーク';

  @override
  String get themeAppleTv => 'Apple TV';

  @override
  String get themeBlueRadiance => 'ブルーラディアンス';

  @override
  String get themePurpleHaze => 'パープルヘイズ';

  @override
  String get themeWmc => 'WMC';

  @override
  String get appearance => '外観';

  @override
  String get themeMode => 'テーマ';

  @override
  String get themeDescription => 'すぐに適用され、次回の起動時も保たれます';

  @override
  String get language => '言語';

  @override
  String get preferenceSaveFailed => '設定を保存できませんでした';

  @override
  String get preferenceSaveRetry =>
      '変更は保存されていません。接続を確認するか、「アカウント同期」で競合を解決してから、もう一度お試しください。';

  @override
  String get manage => '管理';

  @override
  String get about => 'OpenPlayXについて';

  @override
  String get aboutDescription => 'あなたのメディアライブラリ。\n別のデバイスで続きを。';

  @override
  String get aboutWebsite => '公式サイト';

  @override
  String get aboutWebsiteOpenFailed => 'OpenPlayXの公式サイトを開けませんでした。';

  @override
  String get retry => '再試行';

  @override
  String get cancel => 'キャンセル';

  @override
  String get aiSettingsSaved => '保存しました。';

  @override
  String get save => '保存';

  @override
  String get add => '追加';

  @override
  String get delete => '削除';

  @override
  String get remove => '削除';

  @override
  String get close => '閉じる';

  @override
  String get openFile => 'ファイルを開く';

  @override
  String get welcome => 'OpenPlayXへようこそ';

  @override
  String get welcomeDescription => '前回の続きから再生するか、ライブラリを見てみましょう。';

  @override
  String get welcomeStartDescription => '利用を始める方法を選択してください。';

  @override
  String get welcomeAccount => 'サインインまたはアカウントを作成';

  @override
  String get welcomeEmail => 'メールアドレスで続ける';

  @override
  String get welcomeJoinHint =>
      'スペースの管理者にQRコードをスキャンしてもらい、このデバイスの参加を承認してもらってください。アカウントは不要です。';

  @override
  String get welcomeShowQr => 'QRコードを表示';

  @override
  String get welcomeSkip => '今はスキップ';

  @override
  String get welcomeBack => 'ようこそ画面に戻る';

  @override
  String get welcomeSyncRecoveryHint =>
      'このデバイスはまだスペースに接続されています。同期を再試行するか、接続を解除して別の方法で始められます。';

  @override
  String get welcomeWaitingApproval => '管理者の承認を待っています';

  @override
  String get welcomePairExpired => 'このQRコードは期限切れです。新しいコードを取得して、もう一度お試しください。';

  @override
  String get welcomePairDeclined =>
      'このペアリングリクエストは終了しました。新しいコードを取得して、もう一度お試しください。';

  @override
  String get welcomeLibrarySyncing => '共有ライブラリを同期しています…';

  @override
  String get welcomeSharedEmptyAdmin =>
      'このスペースにはまだメディアがありません。メディアソースを追加してください。';

  @override
  String get welcomeSharedEmptyMember =>
      'このスペースにはまだメディアがありません。管理者にメディアの追加を依頼してください。';

  @override
  String get continueWatching => '視聴を続ける';

  @override
  String get continueEmpty => '見終わっていない動画がここに表示されます。';

  @override
  String get recentEmpty => '再生履歴はまだありません。ライブラリまたはソースから動画を選択してください。';

  @override
  String get rewatch => '視聴済み · もう一度再生';

  @override
  String get libraryOpenFailed => 'ライブラリを開けませんでした。もう一度お試しください。';

  @override
  String get platformUnsupported => 'このプラットフォームでは再生できません。';

  @override
  String get historyUnavailable => 'この再生履歴のファイルは利用できません。';

  @override
  String get fileUnavailable => 'ファイルを利用できません';

  @override
  String get historyOpenFailed => 'この項目を再生できませんでした。ファイルとソースを確認してください。';

  @override
  String get libraryLoadFailed => 'ライブラリを開けませんでした。前の画面に戻って、もう一度お試しください。';

  @override
  String get createLibrary => 'ライブラリを作成';

  @override
  String get contentType => 'コンテンツの種類';

  @override
  String get mixed => '混合';

  @override
  String get movie => '映画';

  @override
  String get series => 'シリーズ';

  @override
  String get homeVideos => 'ホームビデオ';

  @override
  String get audio => '音声';

  @override
  String get chooseScopeSource => 'スキャンするソースを選択';

  @override
  String get addEnabledSource => '先にソースを追加して有効にしてください。';

  @override
  String get bindFailed => 'ソースを追加できませんでした。接続を確認して、もう一度お試しください。';

  @override
  String get scanFailedRetained =>
      'スキャンに失敗しました。登録済みのメディアはライブラリに残ります。もう一度お試しください。';

  @override
  String get localUnavailable => 'ローカルファイルを利用できません';

  @override
  String get watchedSuffix => ' · 視聴済み';

  @override
  String get missingOnScan => '前回のスキャンでこのファイルが見つかりませんでした';

  @override
  String get verifyOnPlay => 'ファイルの利用可否は再生時に確認されます';

  @override
  String get chooseVersion => 'バージョンを選択してください。再生位置はバージョンごとに保存されます。';

  @override
  String get season => 'シーズン';

  @override
  String get episode => 'エピソード';

  @override
  String get media => 'メディア';

  @override
  String get previousPage => '前へ';

  @override
  String get nextPage => '次へ';

  @override
  String get versionOpenFailed =>
      'このバージョンを開けませんでした。ソースを確認するか、別のバージョンを選択してください。';

  @override
  String get addToLibrary => '別のライブラリに追加';

  @override
  String get chooseLibrary => 'ライブラリを選択';

  @override
  String get correctTitle => 'タイトルを編集';

  @override
  String get continueIncludingHistory => '視聴を続ける（ライブラリ外の項目を含む）';

  @override
  String get allLibraries => 'すべてのライブラリ';

  @override
  String get renameLibrary => 'ライブラリの名前を変更';

  @override
  String get addSourceScope => 'ソースの範囲を追加';

  @override
  String get deleteLibrary => 'ライブラリを削除';

  @override
  String get deleteLibraryConfirm => 'このライブラリを削除しますか？';

  @override
  String get deleteLibraryDescription =>
      'ライブラリのみが削除されます。メディア、元のファイル、お気に入りは残ります。';

  @override
  String get searchLibrary => 'ライブラリ内を検索';

  @override
  String get allSources => 'すべてのソース';

  @override
  String get allTypes => 'すべての種類';

  @override
  String get video => '動画';

  @override
  String get allWatchStates => 'すべての視聴状態';

  @override
  String get watched => '視聴済み';

  @override
  String get unwatched => '未視聴';

  @override
  String get restoreIgnored => '無視した項目を次回のスキャンで復元';

  @override
  String get sourceNeedsSetup => 'ソースの設定が必要';

  @override
  String get rescan => '再スキャン';

  @override
  String get removeBinding => 'ファイルソースを削除';

  @override
  String get removeBindingConfirm => 'このファイルソースを削除しますか？';

  @override
  String get createFirstLibrary => '最初のライブラリを作成';

  @override
  String get noMatchingMedia => '条件に一致するメディアはありません';

  @override
  String get libraryEmpty => 'メディアはまだありません。スキャンする場所を選択するか、もう一度スキャンしてください。';

  @override
  String get browseFailed => '参照できませんでした。ソースを確認して、もう一度お試しください。';

  @override
  String get scopeDescription =>
      'アクセスできるフォルダーまたはサーバー上のライブラリを選択してください。スキャンすると、ファイルをダウンロードせずにライブラリにメディアを追加できます。';

  @override
  String get parent => '上のフォルダー';

  @override
  String get loadMore => 'さらに読み込む';

  @override
  String get rootFolder => 'ルートフォルダー';

  @override
  String get confirmScanScope => 'この範囲をスキャン';

  @override
  String get chooseScanScope => 'スキャン範囲を選択';

  @override
  String get defaultDescription =>
      '既定のソースは、ソースを選択していない操作にのみ使われます。既存のリソースには、元のソースとアカウントが引き続き使われます。';

  @override
  String get defaultBrowse => '閲覧時の既定のソース';

  @override
  String get defaultResolve => '参照先を解決する既定のソース';

  @override
  String get localFolder => 'ローカルフォルダー';

  @override
  String get pickFolderFailed => 'フォルダーを選択できませんでした。もう一度お試しください。';

  @override
  String get pickFolderUnavailable =>
      'このデバイスにはシステムのフォルダー選択画面がないため、ローカルフォルダーを追加できません。別の種類のソースをご利用ください。';

  @override
  String get openBrowserFailed => 'ブラウザを開けませんでした。サインイン用リンクからもう一度お試しください。';

  @override
  String get noPlexServers => 'このPlexアカウントでアクセスできるサーバーはありません。';

  @override
  String get plexSignInFailed => 'Plexにサインインできませんでした。もう一度お試しください。';

  @override
  String get enterToken => '接続するにはアクセストークンを入力してください。';

  @override
  String get signInPlexFirst => '先にPlexにサインインして、サーバーを選択してください。';

  @override
  String get connectionFormFailed => '接続できませんでした。アドレスとサインイン情報を確認してください。';

  @override
  String get hidePassword => 'パスワードを隠す';

  @override
  String get showPassword => 'パスワードを表示';

  @override
  String get copyPassword => 'パスワードをコピー';

  @override
  String get passwordCopied => 'パスワードをコピーしました';

  @override
  String get address => 'アドレス';

  @override
  String get addressHint => '192.168.1.10またはhttps://media.example.com';

  @override
  String get username => 'ユーザー名';

  @override
  String get guestHelp => 'ゲストとしてアクセスする場合は、ユーザー名とパスワードを空欄にしてください。';

  @override
  String get password => 'パスワード';

  @override
  String get keepCredentials => '現在のサインイン情報を維持する場合は空欄にしてください。';

  @override
  String get advanced => '詳細設定';

  @override
  String get port => 'ポート';

  @override
  String get optionalPath => 'パス（任意）';

  @override
  String get smbPathHint => '共有名/動画フォルダー';

  @override
  String get serverPathHint => '例：jellyfin。ない場合は空欄にしてください。';

  @override
  String get scanExtensions => 'スキャンするファイル拡張子';

  @override
  String get scanExtensionsHelp => 'スキャンするファイル拡張子を選択してください。隠しファイルはスキップされます。';

  @override
  String get scanExtensionsAllFiles => '何も選択しない場合は、拡張子に関係なくすべてのファイルがスキャンされます。';

  @override
  String get scanExtensionsVideo => '動画';

  @override
  String get scanExtensionsAudio => '音声';

  @override
  String get scanExtensionsCustom => 'カスタム';

  @override
  String scanExtensionsSelected(int count, int total) {
    return '$total件中$count件を選択';
  }

  @override
  String get scanExtensionsSelectAll => 'すべてを選択';

  @override
  String get scanExtensionsSelectNone => 'クリア';

  @override
  String get scanExtensionsAddHint => '例：iso';

  @override
  String get scanExtensionsInvalid =>
      '使えるのは英字、数字、-、+ だけです。英字または数字で始め、それぞれ16文字以内にしてください。';

  @override
  String scanExtensionsRemove(String extension) {
    return '$extensionを削除';
  }

  @override
  String get scanExtensionsRestoreDefaults => '既定に戻す';

  @override
  String get optionalDomain => 'ワークグループ（任意）';

  @override
  String get waitingPlex => 'Plexの認証を待っています…';

  @override
  String get signInPlex => 'Plexにサインイン';

  @override
  String get signInPlexAgain => 'Plexに再度サインイン';

  @override
  String get plexBrowserHelp => 'ブラウザでPlexにサインインしてから、サーバーを選択してください。';

  @override
  String get reopenSignIn => 'サインインページを再度開く';

  @override
  String get server => 'サーバー';

  @override
  String get manualServer => '手動で接続';

  @override
  String get serverAddress => 'サーバーアドレス';

  @override
  String get portInAddress => 'カスタムポートを使う場合は、アドレスにポート番号を含めてください。';

  @override
  String get accessToken => 'アクセストークン';

  @override
  String get addSource => 'メディアソースを追加';

  @override
  String get editSource => 'メディアソースを編集';

  @override
  String get type => '種類';

  @override
  String get optionalName => '名前（任意）';

  @override
  String get chooseFolder => 'フォルダーを選択';

  @override
  String get folderAccessHelp => 'このアプリにアクセスが許可されているフォルダーを選択してください。';

  @override
  String get loadSourcesFailed => 'ソースを読み込めませんでした。もう一度お試しください。';

  @override
  String get filePlayFailed => 'このファイルを再生できませんでした。';

  @override
  String get backToParent => '上のフォルダーに戻る';

  @override
  String get disableSourceConfirm => 'メディアソースを無効にしますか？';

  @override
  String get disable => '無効にする';

  @override
  String get toggleSourceFailed => 'ソースの状態を変更できませんでした。もう一度お試しください。';

  @override
  String get connectionFailed => '接続できませんでした。';

  @override
  String get deleteSourceFailed => 'ソースを削除できませんでした。もう一度お試しください。';

  @override
  String get folderEmpty => 'このフォルダーに表示できるメディアはありません。';

  @override
  String get addSourceShort => 'ソースを追加';

  @override
  String get playerClosed => 'プレーヤーは閉じられています';

  @override
  String get historySaveFailed => '再生履歴を保存できませんでした。再生は続けられます。';

  @override
  String get adjustFailed => '調整できませんでした。もう一度お試しください。';

  @override
  String get audioTrack => '音声トラック';

  @override
  String get noAudioTracks => '選択できる音声トラックがありません';

  @override
  String get plDefaultAudioTrackOnly => 'このテレビでは動画の既定の音声トラックが再生されます';

  @override
  String get subtitleTrack => '字幕';

  @override
  String get noSubtitleTracks => '選択できる字幕がありません';

  @override
  String get subtitleOff => '字幕オフ';

  @override
  String numberedSubtitleTrack(int id) {
    return '字幕 $id';
  }

  @override
  String get playbackCommandFailed => '再生できませんでした。もう一度開いてみてください。';

  @override
  String get openFileFailed => 'ファイルを開けませんでした。もう一度選択してください。';

  @override
  String get stopPlaybackFailed => '再生を停止できませんでした。もう一度戻る操作をしてください。';

  @override
  String get volume => '音量';

  @override
  String get brightness => '明るさ';

  @override
  String rewind(int seconds) {
    return '$seconds秒戻る';
  }

  @override
  String get pause => '一時停止';

  @override
  String get play => '再生';

  @override
  String forward(int seconds) {
    return '$seconds秒進む';
  }

  @override
  String get playbackSpeed => '再生速度';

  @override
  String get morePlaybackSettings => 'その他の再生設定';

  @override
  String get lockControls => '操作をロック';

  @override
  String get playerVolume => 'プレーヤーの音量';

  @override
  String get playerEmpty => '動画を開いて視聴を開始';

  @override
  String get back => '戻る';

  @override
  String get playbackFailed => 'ファイルを再生できませんでした。ファイルを確認するか、別のファイルをお試しください。';

  @override
  String get boost => '一時的に2倍速 · 離すと元に戻ります';

  @override
  String get unlockControls => '操作のロックを解除';

  @override
  String get saving => '保存中…';

  @override
  String get loading => '読み込み中…';

  @override
  String watchProgress(int position, int duration) {
    return '視聴済み $position / $duration 分';
  }

  @override
  String metadataProgressLabel(int done, int total) {
    return 'メディア情報を検索中 $done/$total';
  }

  @override
  String watchedMinutes(int minutes) {
    return ' · $minutes分視聴済み';
  }

  @override
  String localResource(String progress) {
    return 'ローカルファイル（再生時にアクセスを確認）$progress';
  }

  @override
  String setupResource(String progress) {
    return 'ソースの設定または有効化が必要です$progress';
  }

  @override
  String removeBindingDescription(int count) {
    return 'このソースには$count件の項目がリンクされています。削除すると、このソースにしかない項目のファイル記録、再生位置、メディア情報が消去されます。元のファイルは保持されます。';
  }

  @override
  String disableSourceDescription(int playing, int running) {
    return '再生中が$playing件、処理中のリクエストが$running件あります。再生は最後まで続けられますが、このソースは新しいリクエストを受け付けなくなります。設定、お気に入り、生成されたファイルは保持されます。';
  }

  @override
  String deleteSourceDescription(int fileSources, int playing, int running) {
    return '接続設定、サインイン情報、$fileSources件のファイルソースとそれらのファイル記録、再生位置、メディア情報が削除されます。元のファイルは保持されます。再生中の$playing件と処理中の$running件のリクエストは完了できます。';
  }

  @override
  String deleteNamedSource(String name) {
    return '$nameを削除しますか？';
  }

  @override
  String numberedAudioTrack(int id) {
    return '音声トラック $id';
  }

  @override
  String remainingTime(String time) {
    return '残り $time';
  }

  @override
  String readSpeed(String speed) {
    return '$speed MB/s';
  }

  @override
  String get plRemoteBadge => 'リモート';

  @override
  String get plRemoteBadgeTip => 'リモートアクセス経由でストリーミング中です。サーバーの通信量を消費します。';

  @override
  String get notVerified => '未確認';

  @override
  String get disabled => '無効';

  @override
  String get pendingApply => '適用待ち';

  @override
  String get applied => '適用済み';

  @override
  String get applyFailed => '適用できませんでした';

  @override
  String get credentialsMissing => 'サインインが必要です';

  @override
  String get credentialsReady => '認証情報を保存済み';

  @override
  String get localSource => 'ローカルフォルダー';

  @override
  String get credentialsUnknown => '認証情報の状態が不明です';

  @override
  String get screenOrientation => '画面の向き';

  @override
  String get orientationSystem => 'システムに合わせる';

  @override
  String get orientationPortrait => '縦向き';

  @override
  String get orientationLandscape => '横向き';

  @override
  String get videoRotation => '映像の回転';

  @override
  String get rotationOriginal => '元の向き（0°）';

  @override
  String get sourceReady => '準備完了';

  @override
  String get sourceConnectionFailed => '接続できませんでした';

  @override
  String get sourceInitialized => '接続テスト待ち';

  @override
  String get sourceSaved => '保存済み · 未確認';

  @override
  String get credentialsNotRequired => '認証情報は不要です';

  @override
  String get credentialsUnverified => '認証情報を保存済み · 未確認';

  @override
  String get credentialsExpiring => 'トークンの有効期限は7日以内に切れます';

  @override
  String get credentialsExpired => 'トークンの有効期限が切れています';

  @override
  String get credentialsRejected => '認証に失敗しました · 認証情報を更新してください';

  @override
  String get credentialsVerified => '接続を確認済み';

  @override
  String get playbackPosition => '再生位置';

  @override
  String get shadHours => '時';

  @override
  String get shadMinutes => '分';

  @override
  String get shadSeconds => '秒';

  @override
  String get shadPeriod => '午前／午後';

  @override
  String get shadMorning => '午前';

  @override
  String get shadSelectDate => '日付を選択';

  @override
  String get shadCut => '切り取り';

  @override
  String get shadCopy => 'コピー';

  @override
  String get shadPaste => '貼り付け';

  @override
  String get shadSelectAll => 'すべて選択';

  @override
  String get shadDone => '完了';

  @override
  String scanFoundMedia(int n) {
    return 'メディアファイルが$n件見つかりました';
  }

  @override
  String get detailOverview => 'あらすじ';

  @override
  String get detailCast => 'キャスト';

  @override
  String get detailDirectors => '監督';

  @override
  String seasonLabel(int n) {
    return 'シーズン$n';
  }

  @override
  String episodeLabel(int n) {
    return '第$n話';
  }

  @override
  String get detailNoEpisodes => '再生できるエピソードはまだありません。';

  @override
  String get detailExtras => '特典映像';

  @override
  String get metadata => 'メタデータ';

  @override
  String get metadataIdentify => '作品を特定・再照合';

  @override
  String get metadataImport => 'このフォルダーのNFOと画像を読み込む';

  @override
  String get metadataRefresh => '照合済みの作品情報を更新';

  @override
  String get metadataSource => '各項目の取得元';

  @override
  String get metadataFilename => 'ファイル名';

  @override
  String get metadataQuery => '作品名';

  @override
  String get metadataYear => '年（任意）';

  @override
  String get metadataProviderId => 'TMDB ID（任意）';

  @override
  String get metadataLanguage => 'メタデータの言語';

  @override
  String get metadataToken => 'TMDBの読み取りアクセストークン';

  @override
  String get metadataConfigure => 'TMDBを設定';

  @override
  String get metadataPrivacy => 'メディアを自動的に識別します。TMDBに送信されるのは、タイトル、年、ID、言語のみです。';

  @override
  String get metadataSaved => 'TMDBの設定を保存しました';

  @override
  String get metadataCandidates => '作品を選択';

  @override
  String get metadataChooseChildren => 'シーズンとエピソードを選択';

  @override
  String get metadataConfirm => 'この照合結果で確定';

  @override
  String get metadataKeepLocks => '固定済みの情報、画像、再生位置、メディアのバージョンは保持されます。';

  @override
  String get metadataOverview => 'あらすじ';

  @override
  String get metadataOriginalTitle => '原題';

  @override
  String get metadataGenres => 'ジャンル';

  @override
  String get metadataEdit => '情報を編集して固定';

  @override
  String get metadataRestore => '自動取得の値に戻す';

  @override
  String get metadataArtwork => '画像を選択';

  @override
  String get metadataArtworkLocked => '画像は固定済み';

  @override
  String get metadataReset => '照合をリセット';

  @override
  String get metadataResetDescription =>
      '取り込んだ情報と照合結果を削除します。手動編集、固定済みの画像、再生データは保持されます。';

  @override
  String get metadataClearCache => '画像キャッシュを消去';

  @override
  String get metadataBatch => 'ライブラリ全体のメタデータを取得';

  @override
  String get metadataBatchDone => 'ライブラリ全体のメタデータの取得が完了しました。状態は各項目で確認できます。';

  @override
  String get metadataUnmatched => '一致するメタデータが見つかりませんでした';

  @override
  String get metadataAwaiting => '照合結果を選択してください';

  @override
  String get metadataCompleted => 'メタデータを保存しました';

  @override
  String get metadataCancelled => 'キャンセルまたは中断されました。保存済みの情報は保持されます。';

  @override
  String get metadataBusy => 'メタデータを取得中…';

  @override
  String get metadataNotStarted => '未識別';

  @override
  String get metadataFailed => 'メタデータを読み取れませんでした。既存のメディアは引き続き利用できます。';

  @override
  String get metadataConflict => 'メディア情報が別々の作品を示しています。正しい照合結果を選択してください。';

  @override
  String get metadataStale => '検索中に情報が変更されました。もう一度検索してください。';

  @override
  String get metadataAuth => '有効なTMDBの読み取りアクセストークンを設定してください。';

  @override
  String get metadataOffline => 'ネットワークリクエストに失敗しました。接続を確認してからもう一度お試しください。';

  @override
  String get metadataPermission => 'ソースがこの添付ファイルの読み取りを許可していません。';

  @override
  String get metadataRateLimited => 'TMDBへのリクエストが多すぎます。しばらくしてからもう一度お試しください。';

  @override
  String get metadataMissingSource => 'ソースファイルが見つかりません';

  @override
  String get metadataForgetToken => 'TMDBトークンを削除';

  @override
  String get metadataTokenSaved => 'TMDBトークンをこのデバイスに保存しました。';

  @override
  String get metadataTokenMissing => 'TMDBトークンが設定されていません。';

  @override
  String get metadataTokenStatusSaved => '保存済み';

  @override
  String get metadataTokenStatusMissing => '未設定';

  @override
  String get metadataSearch => 'TMDBを検索';

  @override
  String get aiAssistant => 'アシスタント';

  @override
  String get aiPrivacyNotice =>
      'メッセージ、選択したコンテキスト、ツールの結果は、設定したモデルのプロバイダーに送信されます。';

  @override
  String get aiWelcome => 'メディアを探す、続きを見る、再生を操作するなど、何でも頼めます。まずモデルを設定してください。';

  @override
  String get aiYou => 'あなた';

  @override
  String get aiToolResult => 'ツールの結果';

  @override
  String get aiConfirmAction => 'この変更の確認';

  @override
  String get aiApprove => '承認';

  @override
  String get aiInputHint => '何を見たいですか？';

  @override
  String get aiStop => '生成を停止';

  @override
  String get aiSend => '送信';

  @override
  String get aiToolFailed => 'ツールの実行が完了しませんでした';

  @override
  String get aiConfigureFirst => '「モデル設定」でAPI URL、モデル名、APIキーを入力してください。';

  @override
  String get aiSendFailed => '送信できませんでした。入力の長さを確認して、もう一度お試しください。';

  @override
  String get aiCancelled => '生成を停止しました。完了した操作はそのまま保持されます。';

  @override
  String get aiTimeout => 'リクエストがタイムアウトしました。完了した操作はそのまま保持されます。';

  @override
  String get aiBudgetReached => 'このターンの上限に達しました。完了した結果は保持されます。';

  @override
  String get aiProviderFailed => 'モデルへのリクエストに失敗しました。APIキー、URL、モデルを確認してください。';

  @override
  String get aiInterrupted => '完了前にアプリが終了したため中断されました。操作が再実行されることはありません。';

  @override
  String aiTokenUsage(int count) {
    return 'プロバイダー報告の使用量：$countトークン';
  }

  @override
  String get aiModelSettings => 'モデル設定';

  @override
  String get aiProviderDescription => 'OpenAI互換API。キーはこのデバイスにのみ保存されます。';

  @override
  String get aiEndpoint => 'API URL';

  @override
  String get aiModel => 'モデル名';

  @override
  String get aiApiKey => 'APIキー';

  @override
  String get aiKeyRequired => 'APIキーを入力してください';

  @override
  String get aiKeySaved => '空のままにすると、保存済みのキーを使います';

  @override
  String get aiSaveFailed => '保存できません。設定と、認証情報の保存場所へのアクセスを確認してください。';

  @override
  String aiExecuting(String name) {
    return '$nameを実行中…';
  }

  @override
  String get aiAuthenticationFailed =>
      '認証できませんでした。APIキーとURLが同じプロバイダーのものか確認してください。';

  @override
  String get aiRateLimited => 'プロバイダーのリクエスト上限に達しました。しばらくしてからもう一度お試しください。';

  @override
  String get aiRequestRateLimited => 'リクエストの頻度が高すぎます。1分ほど待ってからもう一度お試しください。';

  @override
  String get aiDailyQuotaExceeded =>
      '今日の無料利用枠を使い切りました。明日もう一度試すか、設定で自分のモデルサービスを使用してください。';

  @override
  String get aiProviderBusy => 'モデルサービスが混み合っています。しばらくしてからもう一度お試しください。';

  @override
  String get aiProtocolMismatch =>
      'このAPI URLまたはモデルは、このリクエストに対応していません。接続テストの結果を確認してください。';

  @override
  String get aiTextToolCall =>
      '再試行後も、モデルがツール呼び出しをテキストとして返しました。モデルとAPIがツール呼び出しに対応しているか確認してください。';

  @override
  String get metadataAutomaticQueued => '自動識別待ち';

  @override
  String get metadataAutomaticWaitingConfig =>
      '有効なTMDBトークンを追加すると、メディア情報を自動的に検索できます。ローカルNFOの読み込みと再生は引き続き利用できます。';

  @override
  String get metadataAutomaticRetry => '未完了の検索を再試行';

  @override
  String metadataAutomaticStatus(
    int queued,
    int running,
    int waiting,
    int failed,
  ) {
    return 'バックグラウンド検索 · 待機 $queued件 · 確認中 $running件 · 選択待ち $waiting件 · 失敗 $failed件';
  }

  @override
  String get fileSources => 'ファイルソース';

  @override
  String get nameFileSource => 'このファイルソースに名前を付ける';

  @override
  String get fileSourceEnable => '有効にする';

  @override
  String get fileSourceDisable => '無効にする';

  @override
  String get fileSourceDisabled => '無効';

  @override
  String get noFileSources => 'ファイルソースはまだありません。フォルダーを追加してライブラリを作成しましょう。';

  @override
  String get removeFileSourceConfirm => 'このファイルソースを削除しますか？';

  @override
  String get libraryEmptyNoMedia =>
      'メディアが見つかりませんでした。もう一度スキャンするか、ファイル名を確認してください。';

  @override
  String get chooseFolderDescription =>
      'ファイルソースとして使うフォルダーを選択してください。スキャンすると、ファイルをダウンロードせずにライブラリにメディアを追加できます。';

  @override
  String get confirmFolder => 'このフォルダーを使用する';

  @override
  String get libraryNoFileSources => 'ファイルソースはまだありません。「ソース」で接続にフォルダーを追加してください。';

  @override
  String get sourceTabConnections => '接続';

  @override
  String get sourceTabFileSources => 'ファイルソース';

  @override
  String get aiNewChat => '新しい会話';

  @override
  String get aiChatHistory => '会話履歴';

  @override
  String get aiShowMedia => 'ホームのコンテンツに戻る';

  @override
  String get aiExpandChat => 'ホームで展開';

  @override
  String get aiLatest => '最新に戻る';

  @override
  String get aiDraftNext => '返信中です。次のメッセージを入力しておけます。';

  @override
  String get aiSuggestMedia => '映画を探して';

  @override
  String get aiSuggestResume => '前回はどこまで見た？';

  @override
  String get aiToolPreparing => '準備中';

  @override
  String get aiToolRunning => '実行中';

  @override
  String get aiToolWaiting => '確認待ち';

  @override
  String get aiToolSucceeded => '完了';

  @override
  String get aiToolCancelled => '未実行またはキャンセル済み';

  @override
  String get aiActionExpired => 'この操作は無効になりました。もう一度選択してください。';

  @override
  String get aiRemoteImageBlocked => '外部画像を読み込んでいません';

  @override
  String get aiOpenLink => '外部リンクを開きますか？';

  @override
  String get aiLinkBlocked => 'このリンクは開けません';

  @override
  String get aiTaskSubmitted => 'タスクを送信しました';

  @override
  String get aiPartialFailure => '一部のソースを利用できません';

  @override
  String get aiMoreResults => 'ほかにも結果があります。続きを見るには、続けて質問してください。';

  @override
  String get aiNoResults => '一致する結果はありません';

  @override
  String get aiUntitledChat => '新しい会話';

  @override
  String get aiHistoryEmpty => '会話はまだありません';

  @override
  String get aiReplying => '返信中…';

  @override
  String get aiToolSummary => '操作と結果は、このデバイス上のサービスによるものです';

  @override
  String get aiEarlier => '以前のメッセージを読み込む';

  @override
  String get anonymousHelp => '匿名でアクセスする場合は、ユーザー名とパスワードを空欄にしてください。';

  @override
  String get s3AccessKey => 'アクセスキーID';

  @override
  String get s3SecretKey => 'シークレットアクセスキー';

  @override
  String get s3AnonymousHelp => '公開バケットの場合、キーは不要です。';

  @override
  String get s3Region => 'リージョン（任意、既定値us-east-1）';

  @override
  String get s3PathHint => 'bucket/optional-prefix（例：media/movies）';

  @override
  String get remotePathHint => '例：media/movies。ルートの場合は空欄';

  @override
  String get dlnaSearch => 'ローカルネットワークを検索';

  @override
  String get dlnaSearching => '検索中…';

  @override
  String get dlnaNoDevices => 'メディアサーバーが見つかりませんでした。デバイス記述URLを手動で入力できます。';

  @override
  String get lanDiscoveryNoServices =>
      'ローカルネットワーク上にサービスが見つかりませんでした。サーバーアドレスを手動で入力できます。';

  @override
  String get dlnaDevice => 'デバイス';

  @override
  String get dlnaAddress => 'デバイス記述URL';

  @override
  String get dlnaAddressHelp => '検出されたデバイスを選択すると自動入力されます。手動で入力することもできます。';

  @override
  String get aiOpenExternal => 'リンクを開く';

  @override
  String get serverBrowseAll => 'すべて';

  @override
  String get serverUnavailable => 'このサーバーに接続できません';

  @override
  String get serverEmpty => 'まだ何もありません';

  @override
  String get serverLoadMore => 'さらに読み込む';

  @override
  String get localLibrary => 'ローカルライブラリ';

  @override
  String get remoteHomeAccess => '自宅へのリモートアクセス';

  @override
  String get remoteProxy => 'サービス（frpc proxy）';

  @override
  String get remoteNoProxies =>
      '利用できるリモートサービスがありません。「設定」→「共有と同期」でスペースに参加し、リモートサービスを更新してください。';

  @override
  String remoteProxyMissing(String name) {
    return '$name（アプリの設定にありません）';
  }

  @override
  String get remoteLanAddress => 'ペアリング済みのLAN HTTPSアドレス';

  @override
  String get remoteLanFingerprint => 'LANサービス証明書のSHA-256';

  @override
  String get remoteLanIdentityHelp =>
      '64桁の16進数フィンガープリントを信頼できる経路で確認してください。証明書はシステムの信頼性チェックにも合格する必要があります。';

  @override
  String get remoteAutomatic => '自動：確認済みのLANを優先し、それ以外はリモート';

  @override
  String get remoteLocalOnly => 'LANのみ';

  @override
  String get remoteRemoteOnly => 'リモートのみ';

  @override
  String get developerMode => '開発者モード';

  @override
  String get developerModeDescription => 'デバッグツールを表示します。';

  @override
  String get debugToolsSwitch => 'デバッグツール';

  @override
  String get developerEntryUnlocked => '設定に開発者向けの項目が表示されるようになりました。';

  @override
  String get developerEntryAlreadyUnlocked => '開発者向けの項目はすでに表示されています。';

  @override
  String developerUnlockRemaining(int count) {
    return 'あと$count回タップすると開発者向けの項目が表示されます';
  }

  @override
  String get metadataConfigureInSettings =>
      '検索するには「設定」→「TMDB」で読み取りアクセストークンを追加してください。';

  @override
  String get scrapeManagement => '取得済みのメディア情報';

  @override
  String get scrapedCount => '情報を取得した項目';

  @override
  String scrapedCountValue(int count) {
    return '$count件';
  }

  @override
  String get scrapeStorage => '使用容量';

  @override
  String scrapeStorageDetail(String database, String artwork) {
    return 'データベース $database · 画像キャッシュ $artwork';
  }

  @override
  String get scrapeLoading => '計算中…';

  @override
  String get scrapeClear => '取得済みのメディア情報を消去';

  @override
  String get scrapeClearHint => 'TMDBやNFOから取得した情報と、キャッシュされたポスターを削除します。';

  @override
  String get scrapeClearTitle => '取得済みのメディア情報を消去しますか？';

  @override
  String get scrapeClearDescription =>
      'TMDBとNFOの情報、照合結果、ダウンロードしたポスターを完全に削除します。動画ファイル、再生位置、サーバーが提供した情報、編集内容は保持されます。TMDBが設定されている場合は自動検索が再開されます。';

  @override
  String get scrapeCleared => '取得済みのメディア情報を消去しました。';

  @override
  String get scrapeClearFailed => '消去できませんでした。しばらくしてからもう一度お試しください。';

  @override
  String get artworkCacheLimit => '画像キャッシュの上限';

  @override
  String get artworkCacheLimitDescription =>
      '上限に達すると、古い画像から削除されます。固定済みの画像は保持されます。';

  @override
  String get metadataProgressDone => 'メディア情報の検索が完了しました';

  @override
  String get edit => '編集';

  @override
  String get refresh => '更新';

  @override
  String get addFileSourceShort => 'フォルダーを追加';

  @override
  String shelfViewAll(int count) {
    return 'すべて · $count';
  }

  @override
  String get recentlyAdded => '最近追加した項目';

  @override
  String get homeFeatured => 'おすすめ';

  @override
  String get homeHeroDetails => '詳細';

  @override
  String get detailResume => '続きから再生';

  @override
  String detailResumeEpisode(int season, int episode) {
    return 'シーズン$season · 第$episode話の続きを再生';
  }

  @override
  String get detailMovieParts => '映画のパート';

  @override
  String moviePartNumber(int number) {
    return 'パート $number';
  }

  @override
  String detailPlayEpisode(int season, int episode) {
    return 'シーズン$season · 第$episode話を再生';
  }

  @override
  String detailMinutesLeft(int n) {
    return '残り$n分';
  }

  @override
  String detailVersionTag(String tag) {
    return 'バージョン · $tag';
  }

  @override
  String get detailStarring => '出演';

  @override
  String get detailSource => 'ソース';

  @override
  String get detailMore => 'もっと見る';

  @override
  String get tvShows => 'テレビ番組';

  @override
  String seasonCount(int n) {
    return '全$nシーズン';
  }

  @override
  String seasonEpisodeShort(int season, int episode) {
    return 'シーズン$season 第$episode話';
  }

  @override
  String get detailCastAndCrew => 'キャストとスタッフ';

  @override
  String get detailGenres => 'ジャンル';

  @override
  String get detailCollection => 'コレクション';

  @override
  String get detailVersions => 'バージョン';

  @override
  String get detailViewAll => 'すべてを見る';

  @override
  String get detailScrollStart => '先頭に戻る';

  @override
  String get detailScrollEnd => '末尾へ移動';

  @override
  String detailEpisodeCount(int count) {
    return '全$count話';
  }

  @override
  String detailMovieCount(int n) {
    return '全$n作品';
  }

  @override
  String detailRuntime(int n) {
    return '$n分';
  }

  @override
  String get markWatched => '視聴済みにする';

  @override
  String get markUnwatched => '未視聴にする';

  @override
  String get aiMore => 'その他';

  @override
  String get aiGreeting => '今夜は何を見ますか？';

  @override
  String get aiSuggestTonight => '今夜見る映画をおすすめして';

  @override
  String get aiSuggestContinue => '見ていた動画の続きを再生して';

  @override
  String get aiSuggestSciFi => 'ライブラリにあるSF映画は？';

  @override
  String get aiTestConnection => '接続テスト';

  @override
  String get aiCheckingConnection => '接続をテスト中…';

  @override
  String get aiConnectionOk => '接続テストに成功しました（まだ保存されていません）。「保存」をタップして適用してください。';

  @override
  String get aiConnectionOkNoTools =>
      '接続テストに成功しましたが、ツールには対応していません（まだ保存されていません）。「保存」をタップして適用してください。';

  @override
  String get aiInvalidSettings => '有効なHTTPSのAPI URLとモデル名を入力してください。';

  @override
  String get remoteConnectionMode => '接続方法';

  @override
  String get ffmpegSnapshotDebug => 'FFmpegスナップショットデバッグ';

  @override
  String get ffmpegSnapshotAgain => 'もう1枚撮る';

  @override
  String ffmpegSnapshotAt(String time, String duration) {
    return '$time / $duration のフレーム';
  }

  @override
  String ffmpegSnapshotFailed(String reason) {
    return 'スナップショットを撮れませんでした（$reason）。';
  }

  @override
  String get ffmpegUnavailable => 'このビルドではFFmpegによるメディア処理を利用できません。';

  @override
  String get asrDebugTitle => '音声と字幕のデバッグ';

  @override
  String get asrChooseEpisode => 'エピソードを選択';

  @override
  String get asrSectionResource => '現在のリソース';

  @override
  String get asrSectionInput => '入力';

  @override
  String get asrSectionBackend => '認識方法';

  @override
  String get asrSectionActions => '操作';

  @override
  String get asrSectionStatus => 'ステータス';

  @override
  String get asrSectionAudio => '音声の結果';

  @override
  String get asrSectionSubtitles => '字幕';

  @override
  String get asrSectionDebug => 'デバッグ情報';

  @override
  String get asrTitle => 'タイトル';

  @override
  String get asrEpisode => 'エピソード';

  @override
  String get asrVersion => 'バージョン';

  @override
  String get asrDuration => '長さ';

  @override
  String get asrUnknown => '不明';

  @override
  String get asrStart => '開始（秒または分:秒）';

  @override
  String get asrEnd => '終了（秒または分:秒）';

  @override
  String get asrWhole => 'エピソード全体';

  @override
  String get asrRangeHint => '最初の60秒が選択されています。すべて処理するには「エピソード全体」を選択してください。';

  @override
  String get asrWholeUnavailable => '長さが不明です。処理する範囲を選択してください。';

  @override
  String get asrRangeInvalid => '終了時間は、開始時間より後で、動画の長さ以内に設定してください。';

  @override
  String asrChannels(int n) {
    return '$nチャンネル';
  }

  @override
  String get asrNotDecodable => 'デコード不可';

  @override
  String get asrEmbedded => 'デバイス上';

  @override
  String get asrHttp => 'HTTPサービス';

  @override
  String get asrNoBackends => '音声認識サービスまたはモデルを設定してください。';

  @override
  String get asrChecking => '確認中…';

  @override
  String asrBackendReady(String engine, String revision) {
    return '利用可能 · $engine · モデル $revision';
  }

  @override
  String asrBackendUnavailable(String reason) {
    return '利用不可：$reason';
  }

  @override
  String get asrExtractOnly => '音声のみを抽出';

  @override
  String get asrExtractAndTranscribe => '音声を抽出して字幕を作成';

  @override
  String get asrStagePreparing => 'メディアを準備中';

  @override
  String get asrStageExtracting => '音声を抽出中';

  @override
  String get asrStageUploading => 'アップロード中';

  @override
  String get asrStageQueued => '待機中';

  @override
  String get asrStageTranscribing => '音声を文字起こし中';

  @override
  String get asrStageFormatting => '字幕を生成中';

  @override
  String get asrCancelling => 'キャンセル中…';

  @override
  String get asrCancelled => 'キャンセルしました';

  @override
  String get asrSucceeded => '完了';

  @override
  String asrFailed(String reason) {
    return '失敗：$reason';
  }

  @override
  String get asrAudioTrack => 'トラック';

  @override
  String get asrAudioFormat => 'フォーマット';

  @override
  String get asrAudioSize => 'サイズ';

  @override
  String get asrAudioReused => '一致する抽出済みの音声を使用しています';

  @override
  String get asrNoSpeech => 'この範囲では音声が認識されませんでした。';

  @override
  String get asrWholeResult => 'エピソード全体';

  @override
  String asrPartialResult(String start, String end) {
    return '選択範囲：$start – $end';
  }

  @override
  String get asrSave => '字幕を保存';

  @override
  String get asrExport => '書き出す…';

  @override
  String get asrExported => '書き出しました。';

  @override
  String get asrSaved => '保存しました。字幕リストで「認識」と表示された字幕を選択してください。';

  @override
  String get asrSavedPartial => 'この範囲の字幕を保存しました。字幕リストで「認識」と表示された字幕を選択してください。';

  @override
  String get asrSaveHint => '新しい字幕を残すには、画面を離れる前に保存してください。既存の字幕と再生には影響しません。';

  @override
  String get asrTaskId => 'タスクID';

  @override
  String get asrBackendLabel => 'バックエンド';

  @override
  String get asrModel => 'モデル';

  @override
  String get asrEngine => 'エンジン';

  @override
  String get asrLanguage => '言語（auto / zh / en …）';

  @override
  String get asrRemoteJob => 'リモートジョブ';

  @override
  String get asrError => 'エラー';

  @override
  String get asrContinue => '続ける';

  @override
  String get asrWholeTitle => '動画全体を処理しますか？';

  @override
  String asrWholeBody(String duration, String size) {
    return '長さは$duration、音声は約$sizeです。時間がかかる場合があります。';
  }

  @override
  String get asrUploadTitle => '音声を認識サービスにアップロードしますか？';

  @override
  String asrUploadBody(String host, String range, String insecure) {
    return '$rangeの音声が$hostにアップロードされます。$insecure';
  }

  @override
  String get asrUploadInsecure => 'このサービスはHTTPを使用しているため、音声は暗号化されずに送信されます。';

  @override
  String get asrUploadAllow => 'アップロードを許可';

  @override
  String get asrUploadAuthorized => 'アップロード許可済み';

  @override
  String get asrErrorNoAudio => 'このファイルには音声トラックがありません。';

  @override
  String get asrErrorDurationUnknown => '長さが不明です。';

  @override
  String get asrErrorModelMissing => 'モデルがインストールされていません。';

  @override
  String get asrErrorEngineUnavailable => 'このバージョンはデバイス上の音声認識に対応していません。';

  @override
  String get asrErrorUnreachable => 'サービスに接続できませんでした。';

  @override
  String get asrErrorUnauthorized => 'サービスにサインインできませんでした。アクセストークンを確認してください。';

  @override
  String get asrErrorUploadConsent => 'このサービスへのアップロードはまだ許可されていません。';

  @override
  String get asrErrorTls => 'サービスの証明書を検証できませんでした。';

  @override
  String get asrErrorRemoteStream => 'このソースはまだデバイス上での読み取りに対応していません。';

  @override
  String get asrErrorTrackChanged => 'ファイルが変更されました。音声トラックをもう一度選択してください。';

  @override
  String get asrSettingsTitle => '音声認識';

  @override
  String get asrModelFooter => '使用するにはモデルをダウンロードしてください。OpenPlayXが先にファイルを検証します。';

  @override
  String get asrModelDownload => 'ダウンロード';

  @override
  String asrModelDownloading(String done, String total) {
    return 'ダウンロード中 $done / $total';
  }

  @override
  String get asrModelDownloadFailed => 'ダウンロードに失敗したか、ファイルを検証できませんでした。';

  @override
  String get asrModelImport => 'モデルファイルを読み込む…';

  @override
  String get asrModelImportRejected => 'モデルファイルのサイズまたはチェックサムが一致しません。';

  @override
  String get asrModelInstalled => 'インストール済み';

  @override
  String get asrModelInUse => 'インストール済み · 使用中';

  @override
  String get asrModelNotInstalled => '未インストール';

  @override
  String get asrModelUse => '使用';

  @override
  String get asrModelRemove => '削除';

  @override
  String get asrServicesTitle => '認識サービス';

  @override
  String get asrAddService => 'HTTPサービスを追加';

  @override
  String get asrEditService => 'サービスを編集';

  @override
  String get asrRemoveService => '削除';

  @override
  String get asrServicePrivacy =>
      '許可を得たうえで音声をアップロードします。動画のリンクやNASの認証情報は含まれません。';

  @override
  String get asrServiceName => '名前';

  @override
  String get asrServiceUrl => 'サービスURL';

  @override
  String get asrServiceToken => 'アクセストークン';

  @override
  String get asrServiceUrlInvalid =>
      '認証情報を含まないhttps:// URLを入力してください。http:// は下の設定で許可した場合にのみ使えます。';

  @override
  String get asrServiceInvalid => 'モデルと言語を確認してください。';

  @override
  String get asrAllowHttp => '暗号化なしのHTTPを許可（LANのみ）';

  @override
  String get asrAllowHttpHint =>
      '音声は暗号化されずに送信されます。HTTPSの証明書チェックが無効になることはありません。';

  @override
  String get asrInstallModel => 'モデルをインストールまたは選択';

  @override
  String get asrRecheck => '再確認';

  @override
  String asrTranscribeBlocked(String reason) {
    return '音声認識を利用できません：$reason';
  }

  @override
  String get embeddedSubtitles => '埋め込み字幕';

  @override
  String get externalSubtitles => '外部字幕';

  @override
  String get recognizedSubtitles => '認識字幕';

  @override
  String get recognizedSubtitleBadge => '認識';

  @override
  String recognizedSubtitleTitle(String time) {
    return '$timeに保存';
  }

  @override
  String recognizedSubtitlePartial(String start, String end) {
    return '一部 $start–$end';
  }

  @override
  String get recognizedSubtitleFull => 'エピソード全体';

  @override
  String get addSourceConnection => '接続を追加';

  @override
  String get sourcesDescription => 'サーバー、クラウドドライブ、またはフォルダーを接続します。';

  @override
  String sourceActions(String name) {
    return '$nameの操作';
  }

  @override
  String get browseSourceFiles => 'ファイルを参照';

  @override
  String get sourceAwaitingVerification => '確認待ち';

  @override
  String sourceFileCount(int count) {
    return 'ファイルソース $count件';
  }

  @override
  String get sourceRootFolder => 'ルートフォルダー';

  @override
  String get rescanFileSource => '再スキャン';

  @override
  String plAbASet(String time) {
    return 'A点を$timeに設定しました';
  }

  @override
  String get plAbClear => 'A-Bリピートを解除';

  @override
  String get plAbCleared => 'A-Bリピートを解除しました';

  @override
  String get plAbLoop => 'A-Bリピート';

  @override
  String plAbLooping(String a, String b) {
    return '$a – $b をリピート中';
  }

  @override
  String get plAbSetA => 'A点を設定';

  @override
  String get plAbSetB => 'B点を設定';

  @override
  String get plAdvancedTools => '詳細ツールバー';

  @override
  String get plAspectDefault => '既定';

  @override
  String get plAspectRatio => 'アスペクト比';

  @override
  String get plAudioDelay => '音声の遅延';

  @override
  String plBoosting(String speed) {
    return '$speedで早送り中 · 離すと元の速度に戻ります';
  }

  @override
  String get plDelayHint => '正の値にすると、音声や字幕が遅れて再生・表示されます。';

  @override
  String get plExitFullscreen => '全画面表示を終了';

  @override
  String get plFaster => '速く';

  @override
  String get plFitBest => '最適';

  @override
  String get plFitFill => '画面いっぱい';

  @override
  String get plFitMode => '画面サイズ';

  @override
  String get plFitOriginal => '元のサイズ';

  @override
  String get plFullscreen => '全画面表示';

  @override
  String get plGo => '移動';

  @override
  String get plInfo => '情報';

  @override
  String get plInfoDuration => '長さ';

  @override
  String get plInfoResolution => '解像度';

  @override
  String get plInfoTitle => 'タイトル';

  @override
  String get plJumpBackMedium => '1分戻る';

  @override
  String get plJumpExtraShort => '3秒移動';

  @override
  String get plJumpForwardMedium => '1分進む';

  @override
  String get plJumpLong => '5分移動';

  @override
  String plJumpSeconds(String seconds) {
    return '$seconds秒';
  }

  @override
  String get plJumpToTime => '指定した時間に移動';

  @override
  String get plJumpToTimeInvalid => '1:23:45や12:30のように時間を入力してください。';

  @override
  String get plLoadSubtitle => '字幕ファイルを読み込む…';

  @override
  String get plLockShort => 'ロック';

  @override
  String get plMediaInfo => 'メディア情報';

  @override
  String get plMenuAudio => '音声';

  @override
  String get plMenuPlayback => '再生';

  @override
  String get plMenuSubtitle => '字幕';

  @override
  String get plMenuVideo => '映像';

  @override
  String get plMenuView => '表示';

  @override
  String get plMute => 'ミュート';

  @override
  String get plMuted => 'ミュート中';

  @override
  String get plNextAudioTrack => '次の音声トラック';

  @override
  String get plNextSubtitle => '次の字幕';

  @override
  String get plNormalSpeed => '標準速度';

  @override
  String get plOrientationShort => '回転';

  @override
  String get plPicture => '映像';

  @override
  String get plPictureAndSound => '映像と音声';

  @override
  String get plInvertColors => '色を反転';

  @override
  String get plInvertColorsOn => 'オン';

  @override
  String get plInvertColorsOff => 'オフ';

  @override
  String get plInvertColorsUnavailable => '利用不可';

  @override
  String get plInvertColorsFailed => '映像の色反転を切り替えられませんでした。';

  @override
  String get plRepeatMode => 'リピート';

  @override
  String get plRepeatOff => 'リピートなし';

  @override
  String get plRepeatOne => 'この項目をリピート';

  @override
  String get plReset => 'リセット';

  @override
  String get plSettingsAndEffects => '設定とエフェクト';

  @override
  String get plShortcuts => 'キーボードショートカット';

  @override
  String plShortcutJump(String time) {
    return '$time移動';
  }

  @override
  String get plSpeedFine => '速度の微調整';

  @override
  String get plPreviousSubtitle => '前の字幕';

  @override
  String get plShortcutFocus => '次のコントロール';

  @override
  String get plShortcutClose => '閉じる、または1つ前に戻る';

  @override
  String get plShortcutTimeline => 'タイムライン（先にTabで選択）';

  @override
  String get plShortcutPreview => '位置をプレビュー';

  @override
  String get plShortcutEnds => '先頭 / 末尾をプレビュー';

  @override
  String get plShortcutCommit => 'プレビュー位置へ移動';

  @override
  String get plShortcutDiscard => 'プレビューを取り消す';

  @override
  String get plShowPosition => '現在の位置を表示';

  @override
  String get plSleepEndOfItem => 'この項目の終了時';

  @override
  String get plSleepFinished => 'スリープタイマーで再生を一時停止しました。';

  @override
  String plSleepMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String get plSleepOff => 'オフ';

  @override
  String get plSleepShort => 'スリープ';

  @override
  String get plSleepTimer => 'スリープタイマー';

  @override
  String get plSlideToUnlock => '右にスライドしてロック解除';

  @override
  String get plSlower => '遅く';

  @override
  String get plSnapshot => 'スナップショット';

  @override
  String get plSnapshotFailed => 'スナップショットを保存できませんでした';

  @override
  String plSnapshotSaved(String path) {
    return 'スナップショットを保存しました：$path';
  }

  @override
  String get plSnapshotSavedToPhotos => 'スナップショットを写真に保存しました';

  @override
  String get plSnapshotPhotosDenied =>
      '写真への保存が許可されていません。システム設定でOpenPlayXに写真の追加を許可してから、もう一度お試しください。';

  @override
  String get plSpeedShort => 'スピード';

  @override
  String get plStatistics => '統計情報';

  @override
  String get plStatsAudio => '音声バッファ：再生数／欠落数';

  @override
  String get plStatsDemux => 'デマルチプレクサーのビットレート';

  @override
  String get plStatsDecoding => '動画のデコード';

  @override
  String get plDecodingHardware => 'ハードウェア';

  @override
  String get plDecodingSoftware => 'ソフトウェア';

  @override
  String get plDecodingUnknown => '不明';

  @override
  String get plStatsFrames => 'フレーム：表示数／欠落数';

  @override
  String get plStatsInput => '入力ビットレート';

  @override
  String get plStatsOverlay => '統計を重ねて表示';

  @override
  String get plStatsRead => '読み取り速度';

  @override
  String get plStop => '停止';

  @override
  String get plSubtitleDelay => '字幕の遅延';

  @override
  String get plSync => '同期';

  @override
  String get plTimeTooltip => 'クリック：全体時間と残り時間を切り替え · ダブルクリック：時間を指定して移動';

  @override
  String get plToggleControls => '操作パネルの表示/非表示';

  @override
  String get plToggleSubtitles => '字幕のオン/オフ';

  @override
  String get plTrackAudio => '音声';

  @override
  String get plTracks => '音声と字幕';

  @override
  String get plTracksShort => 'トラック';

  @override
  String get plTrackSubtitle => '字幕';

  @override
  String get plTrackVideo => '映像';

  @override
  String get plUnsupported => 'このプレーヤーでは利用できません';

  @override
  String get plZoom => 'ズーム';

  @override
  String get plZoomOriginal => '元のサイズ';

  @override
  String get plMenuPlaybackControl => '再生操作';

  @override
  String plBoostingShort(String speed) {
    return '$speedで早送り中';
  }

  @override
  String get plSeekWaiting => '移動中…';

  @override
  String get plSeekBuffering => 'バッファリング中…';

  @override
  String get plSeekFailed => '移動できませんでした';

  @override
  String get plSeekTimedOut => '移動がタイムアウトしました';

  @override
  String get plTooSlow =>
      'このデバイスでは、この動画を滑らかに再生できない可能性があります。ビットレートの低いバージョンか、より高性能なデバイスをお試しください。';

  @override
  String plTooSlowSwitch(String quality) {
    return '$quality に切り替え';
  }

  @override
  String get plTooSlowSwitchLighter => '低ビットレート版に切り替え';

  @override
  String get plLayerNotice =>
      'この動画にはドルビービジョンのエンハンスメントレイヤー（FEL）が含まれています。このデバイスでは合成されず、ベース映像を再生しています。';

  @override
  String get plLayerNoticeNever => '今後表示しない';

  @override
  String get plLayerNoticeOff => 'この通知をオフにしました。「設定 > プレーヤー」でオンに戻せます。';

  @override
  String get plStatsLayer => 'ドルビービジョン エンハンスメントレイヤー';

  @override
  String get plStatsLayerCombined => '合成済み';

  @override
  String get plStatsLayerMissing => '未合成';

  @override
  String get plPrefLayerNotice => 'ドルビービジョン エンハンスメントレイヤーの通知';

  @override
  String get plPrefLayerNoticeHint =>
      'エンハンスメントレイヤー（FEL）が合成されないとき、動画ごとに一度お知らせします。';

  @override
  String get plTooSlowDismiss => 'OK';

  @override
  String get plTooSlowFailed => 'バージョンを切り替えられませんでした';

  @override
  String plSeekDone(String time) {
    return '$time に移動しました';
  }

  @override
  String get plPreciseSeek => '細かく位置を指定';

  @override
  String get plSeekReleaseToCancel => '離すとキャンセル';

  @override
  String get plSeekOrigin => '元の位置';

  @override
  String get plAtStart => 'すでに先頭です';

  @override
  String get plAtEnd => 'すでに末尾です';

  @override
  String get plSwipeUpToLock => '上にスワイプしてロック';

  @override
  String plSpeedLocked(String speed) {
    return '$speedに速度を固定しました';
  }

  @override
  String get plExternalSubtitleShort => '+ 外部字幕';

  @override
  String get listSeparator => '、';

  @override
  String get remoteAccess => 'リモートアクセス';

  @override
  String get remoteHomeAndRoutes => '自宅と接続ルート';

  @override
  String get remoteImportTitle => 'リモート構成を読み込む';

  @override
  String get remoteImportFooter =>
      'Relayが書き出したアプリ構成を貼り付けてください。読み込むとすぐに有効になります。';

  @override
  String get remoteImportPlaceholder => 'アプリ構成のJSON';

  @override
  String get remoteImport => '読み込む';

  @override
  String get remoteImporting => '読み込み中…';

  @override
  String get remoteImported => '読み込んで適用しました。';

  @override
  String get remoteClearConfirmTitle => 'リモート構成を消去しますか？';

  @override
  String get remoteClearConfirmMessage =>
      'このデバイスからリモート構成と認証情報を削除します。もう一度読み込むと、リモートアクセスを復元できます。';

  @override
  String get remoteClear => '消去';

  @override
  String get remoteClearing => '消去中…';

  @override
  String get remoteCleared => 'リモート構成を消去しました。';

  @override
  String get remoteNotImported => 'まだ読み込まれていません';

  @override
  String get remoteNotImportedHint => '「読み込む」をタップしてリモート構成を追加してください。';

  @override
  String get remoteServerName => 'サーバー名';

  @override
  String get remoteCredentials => '認証情報';

  @override
  String get remoteCredentialsSecure => 'システムの安全なストレージに保存済み';

  @override
  String get remoteProxyUnused => 'どのソースでも使われていません';

  @override
  String remoteProxyUsedBy(String sources) {
    return 'ソース：$sources';
  }

  @override
  String remoteProxyPort(int port) {
    return 'ポート $port';
  }

  @override
  String get remoteConnectionDetails => '接続の詳細';

  @override
  String get remoteRelayServer => 'Relayサーバー';

  @override
  String get remoteRelayFooter => 'アプリ全体でこの接続を共有します。認証情報はシステムの安全なストレージに保管されます。';

  @override
  String get remoteAvailableServices => '利用できるサービス';

  @override
  String get remoteAvailableServicesFooter =>
      '現在のスペースが提供するサービスです。「メディアソースを編集」→「自宅へのリモートアクセス」で選択してください。';

  @override
  String get remoteNeedsAttention => '対応が必要';

  @override
  String get remoteSourceProxyMissing => 'このスペースでは、このサービスにリモートアクセスできません。';

  @override
  String get statusConfigured => '設定済み';

  @override
  String get statusNotConfigured => '未設定';

  @override
  String get statusAvailable => '利用可能';

  @override
  String get statusUnavailable => '利用不可';

  @override
  String get plgGroupModel => 'モデル';

  @override
  String get plgGroupExternal => '外部機能';

  @override
  String get plgGroupBuiltIn => '内蔵機能';

  @override
  String get plgGroupModelDescription => 'エージェントが使用するモデルを設定します';

  @override
  String get plgGroupExternalDescription => '自分で追加する、セルフホストまたはクラウドのサービス';

  @override
  String get plgGroupBuiltInDescription => 'アプリに付属し、既定ですべて利用できます';

  @override
  String plgCount(int count) {
    return '$count件';
  }

  @override
  String extToolCount(int count) {
    return 'ツール $count 件';
  }

  @override
  String plgInstanceCount(int count) {
    return '接続 $count 件';
  }

  @override
  String get plgExternalHint => 'アドレスとトークンを入力すると、サービスを自動的に検出して設定します';

  @override
  String get plgExternalEmpty => '外部サービスはまだありません';

  @override
  String get extConfigureTitle => '外部機能を設定';

  @override
  String plgBuiltInHint(int count) {
    return '内蔵機能は$count件です。内蔵対応とは、このアプリがその機能を備えていることを示します。リモートのソースは、別途接続の確認が必要です。';
  }

  @override
  String plgShowUnconfigured(int count) {
    return '未設定の$count件を表示';
  }

  @override
  String get plgHideUnconfigured => '未設定の項目を隠す';

  @override
  String get plgNoneConfigured => 'まだ何も設定されていません';

  @override
  String plgGroupEmpty(String group) {
    return '$groupはまだありません';
  }

  @override
  String get plgNoAssistant => 'このビルドにはAIアシスタントが含まれていません';

  @override
  String get plgSelectForDetail => '項目を選択すると詳細が表示されます';

  @override
  String get plgDeviceUnsupported => 'このデバイスではサポートされていません';

  @override
  String get plgTemporarilyUnavailable => '一時的に利用できません';

  @override
  String get plgDisabled => 'プラグインは無効です';

  @override
  String plgDisableConfirmTitle(String name) {
    return '「$name」を無効にしますか？';
  }

  @override
  String get plgImpactIntro =>
      '新しい呼び出しはすぐにブロックされます。インスタンスの設定、生成済みの字幕、履歴は保持されます。';

  @override
  String plgImpactPlaying(int count) {
    return '再生中の$count件のセッションは、再生が終わるまで続いた後、接続を解放します。';
  }

  @override
  String plgImpactRunning(int count) {
    return '実行中の$count件のリクエストは、完了後に解放されます。';
  }

  @override
  String plgImpactInstances(String instances) {
    return '影響を受けるインスタンス：$instances。';
  }

  @override
  String get actionFailedRetry => '問題が発生しました。もう一度お試しください。';

  @override
  String get plgUnavailableReason => '利用できない理由';

  @override
  String get plgSwitch => 'プラグインのオン/オフ';

  @override
  String get plgSwitchOn => '新しい呼び出しを受け付けます';

  @override
  String get plgSwitchOff => '新しい呼び出しはブロックされ、インスタンスの設定は保持されます';

  @override
  String get plgLocation => '実行場所';

  @override
  String get plgLocationDevice => 'このデバイスで動作';

  @override
  String get plgLocationNetwork => 'アプリはこのデバイスから、設定したストレージに接続します';

  @override
  String get plgLocationSelfHosted =>
      'アプリはこのデバイスでアダプターを実行し、実際の処理は設定したサーバーで行われます';

  @override
  String get plgLocationCloudApi => 'アプリはこのデバイスからクラウドAPIを呼び出します';

  @override
  String get plgDependencies => '依存関係';

  @override
  String plgDependency(String name, String status) {
    return '$name（$status）';
  }

  @override
  String get plgCapabilities => '機能';

  @override
  String get plgCapabilitiesFooter => 'このプラグインが実際に実装しているメソッドのみが表示されます。';

  @override
  String plgInstancesTitle(int count) {
    return '接続（$count件）';
  }

  @override
  String plgInstanceBusy(int playing, int running) {
    return '使用中：再生 $playing件 · リクエスト $running件';
  }

  @override
  String get plgNoInstances => '接続なし';

  @override
  String get plgOpenSettings => '設定を開く';

  @override
  String get plgManageSources => '接続を管理';

  @override
  String get plgRuntime => '状態と診断';

  @override
  String plgRevisions(String saved, String applied) {
    return '保存済みリビジョン $saved · 適用中 $applied';
  }

  @override
  String get plgNotApplied => '未適用';

  @override
  String get plgPendingApply => '新しい設定は適用待ちです。進行中の呼び出しには古いリビジョンが使われています';

  @override
  String plgActivity(int playing, int running) {
    return '再生中 $playing件 · 実行中のリクエスト $running件';
  }

  @override
  String plgLastError(String code) {
    return '直近のエラー：$code';
  }

  @override
  String get plgRefreshStatus => '状態を更新';

  @override
  String get plgCopyDiagnostics => '匿名化した診断情報をコピー';

  @override
  String get plgCopyDiagnosticsHint => 'アドレス、アカウント、パス、キーは含まれません';

  @override
  String get plgDiagnosticsCopied => '診断情報をコピーしました';

  @override
  String get extConnectionOk => '接続は正常です';

  @override
  String extRemoveConfirmTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get extRemoveConfirmMessage =>
      'アドレスとトークンがアプリから削除されます。サーバーのデータはそのまま残ります。';

  @override
  String get extNeedsRecheck => '使うにはツール一覧を更新してください。';

  @override
  String extToolAiUnavailable(String problem) {
    return 'AIでは利用できません：$problem';
  }

  @override
  String get extToolNeedsConfirm => '実行前に確認を求めます';

  @override
  String get extAiServiceUnavailable => 'サービスを利用できないため、AIは現在呼び出せません';

  @override
  String get extAiNeedsRecheck => '「ツール一覧を更新」を選択して、ツールの詳細を読み込んでください。';

  @override
  String extAiSummary(int usable, int total) {
    return 'AIは$total個中$usable個のツールを使用できます。変更を伴う操作は、事前に確認を求めます。';
  }

  @override
  String get extRemoved => 'この外部機能は削除されました';

  @override
  String extVersion(String version) {
    return 'バージョン $version';
  }

  @override
  String get extAiCalls => 'AIからの呼び出し';

  @override
  String extToolsTitle(int count) {
    return 'ツール（$count個）';
  }

  @override
  String get extNoTools => 'ツールなし';

  @override
  String get extRecheck => 'ツール一覧を更新';

  @override
  String get extCheckAccess => 'サービスへのアクセスを確認';

  @override
  String get extConnecting => '接続して検出中…';

  @override
  String extAdded(String name) {
    return '「$name」を追加しました';
  }

  @override
  String get extConfigureFooter =>
      'サービスのアドレスとトークンを入力してください。アプリがMCPでサービスのツールを取得します。';

  @override
  String get extOfficialProviders => '公式プロバイダー';

  @override
  String get extOfficialTvmaze => 'テレビ番組と今後の放送予定を検索します。検索内容はTVmazeに直接送信されます。';

  @override
  String get extOfficialAnilist => '公開されているアニメ情報を検索します。検索内容はAniListに直接送信されます。';

  @override
  String get extOfficialTavily => '自分のTavilyキーと利用枠でウェブを検索します。';

  @override
  String get extOfficialEnable => '有効にする';

  @override
  String get extOfficialConnectTavily => 'Tavilyに接続';

  @override
  String get extOfficialGetKey => 'APIキーを取得';

  @override
  String get extOfficialKey => 'Tavily APIキー';

  @override
  String get extOfficialKeyNotice =>
      'OpenPlayXはAPIキーをアプリの実行中のみ保持します。アプリを終了した後は、もう一度入力してください。確認時にTavilyの検索が1回実行され、アカウントのクレジットを消費する場合があります。';

  @override
  String get tavilyGetKeyStep => '1. Tavily APIキーを取得';

  @override
  String get tavilyGetKeyStepHint => 'Tavilyのダッシュボードにサインインして、APIキーをコピーしてください。';

  @override
  String get tavilyConnectStep => '2. キーを貼り付けて接続';

  @override
  String get tavilyConnectStepHint => '上の入力欄にキーを貼り付け、「確認して接続」を選択してください。';

  @override
  String get extOfficialVerify => '確認して接続';

  @override
  String get extOfficialQuota =>
      'サービスのリクエスト上限または利用枠に達しました。しばらくしてからもう一度お試しください。';

  @override
  String get extOfficialUpdateKey => 'APIキーを更新';

  @override
  String get extOfficialEnableTvmaze => 'TVmazeを有効にする';

  @override
  String get extOfficialEnableAnilist => 'AniListを有効にする';

  @override
  String get extOfficialSearchTvmaze => 'TVmazeを検索';

  @override
  String get extOfficialSearchAnilist => 'AniListを検索';

  @override
  String get extOfficialSearchTavily => 'Tavilyを検索';

  @override
  String get extPresets => 'OpenPlayXに付属';

  @override
  String get extPresetHint => 'タップして追加できます。アドレスやトークンは不要です。';

  @override
  String get extServiceAddress => 'サービスアドレス';

  @override
  String get extAccessToken => 'アクセストークン';

  @override
  String get extNameOptional => '名前（任意）';

  @override
  String get extDetected => '検出結果';

  @override
  String get extTools => 'ツール';

  @override
  String get extConnect => '接続して検出';

  @override
  String get scanStatusPending => '未スキャン';

  @override
  String get scanStatusScanning => 'スキャン中';

  @override
  String get scanStatusDone => 'スキャン完了';

  @override
  String get scanStatusFailed => 'スキャンに失敗しました';

  @override
  String get scanStatusInterrupted => 'スキャンが中断されました';

  @override
  String get scanRescanHint => 'もう一度スキャンしてください。';

  @override
  String get libraryDbTooNew =>
      'このライブラリは新しいバージョンのアプリで作成されています。アプリをアップデートしてください。';

  @override
  String get errConfigUnknownFields => '構成に不明なフィールドが含まれているため、元の構成を保持する必要があります。';

  @override
  String get errRemoteKinds =>
      'リモートアクセスはJellyfin、Emby、Plex、SMB、WebDAV、SFTPに対応しています。';

  @override
  String get errRemoteProtocolMismatch =>
      'リモートサービスのプロトコルが一致しません。SMBは現在「リモートのみ」モードにのみ対応しています。';

  @override
  String get errConfigVersionNoOverwrite => '設定のバージョンに互換性がないため、上書きできません。';

  @override
  String get errAddressRequired => 'アドレスを入力してください。';

  @override
  String get errTimeoutConcurrency =>
      'リクエストのタイムアウトは1〜120秒、同時リクエスト数は1〜8に設定してください。';

  @override
  String get errScopeCount => 'アクセス範囲を1つ以上設定してください。範囲と除外項目はそれぞれ最大100件です。';

  @override
  String get errScopeRelative => '範囲と除外項目には、ルート内の相対パスを指定してください。.. と絶対パスは使えません。';

  @override
  String get errBrowseModeUnsupported => 'このプラグインは、この参照モードに対応していません。';

  @override
  String get errNoSearchIndex => 'このプラグインは、検索とバックグラウンドでのインデックス作成にまだ対応していません。';

  @override
  String get errLibraryNoDirPolicy => 'ライブラリソースは、フォルダーポリシーにまだ対応していません。';

  @override
  String get errChooseLocalFolder => 'ローカルフォルダーを選択してください。';

  @override
  String get errAddressRelativeSegments => 'アドレスに相対パスを含めることはできません。';

  @override
  String get errInvalidServerAddress =>
      '有効なサーバーアドレスを入力してください。認証情報は専用の欄に入力してください。';

  @override
  String get errSmbAddressFormat =>
      'SMBは標準ポート445を使います：smb://host/share/optional-folder';

  @override
  String errUserIdRequired(String kind) {
    return '$kindのユーザーIDを入力してください。';
  }

  @override
  String get errSftpUsernameRequired => 'SFTPのユーザー名を入力してください。';

  @override
  String get errServerAddressRequired => 'サーバーアドレスを入力してください。';

  @override
  String get errInvalidHost => '有効なIPアドレス、ホスト名、またはサーバーアドレスを入力してください。';

  @override
  String get errPortRange => 'ポートは1～65535の範囲で指定してください。';

  @override
  String get errSmbPort =>
      'SMBの標準ポート445のみに対応しています。192.168.1.10やsmb://192.168.1.10/Moviesのように、カスタムポートを含まないアドレスを使用してください。';

  @override
  String get errPathDots => 'パスに「.」や「..」を含めることはできません。';

  @override
  String get errSignInFailed => 'サインインできませんでした。アカウントとパスワードを確認するか、もう一度認証してください。';

  @override
  String get errAddressRedirected => 'アドレスがリダイレクトされます。サーバーの実際のアドレスを入力してください。';

  @override
  String get errCannotConnectService => 'サービスに接続できません。アドレスとネットワークを確認してください。';

  @override
  String get errConnectTimeout => '接続がタイムアウトしました。もう一度お試しください。';

  @override
  String errKindUsernameRequired(String kind) {
    return '$kindのユーザー名を入力してください。';
  }

  @override
  String get errNoValidSignIn => 'サーバーから有効なサインイン結果が返されませんでした。';

  @override
  String get errPlexSessionExpired => 'サインインの有効期限が切れました。Plexにもう一度サインインしてください。';

  @override
  String get errPlexServerUnreachable =>
      'このPlexサーバーに接続できません。サーバーがオンラインか確認してください。';

  @override
  String errDlnaHttp(int status) {
    return 'DLNAデバイスへのリクエストに失敗しました（HTTP $status）。';
  }

  @override
  String get errDlnaForeignHost => 'DLNAデバイスは別のホストのアドレスを返しました。';

  @override
  String get errDlnaNotMediaServer =>
      'このデバイスはメディアサーバーではありません（コンテンツディレクトリサービスがありません）。';

  @override
  String get errChooseFolder => 'フォルダーを選択してください。';

  @override
  String get untitled => '無題';

  @override
  String get errChooseVideoOrAudio => '動画または音声を選択してください。';

  @override
  String get errNoPlayableAddress => 'この項目には、再生可能なアドレスがありません。';

  @override
  String get plexPartMedia => 'メディア';

  @override
  String get errPathOutsideRoot => 'パスが、設定されたルートの範囲外です。';

  @override
  String get errOutsideScope => 'このフォルダーは、この接続でアクセスできる範囲の外にあります。';

  @override
  String get errAttachmentTooLarge => '添付ファイルが大きすぎます';

  @override
  String errServiceAccessDenied(String service, int status) {
    return '$serviceがアクセスを拒否しました（HTTP $status）。ユーザー名とパスワードを確認してください。';
  }

  @override
  String get errFileNotFound => 'ファイルまたはフォルダーが存在しません。';

  @override
  String errServiceRequestFailed(String service, int status) {
    return '$serviceへのリクエストに失敗しました（HTTP $status）。';
  }

  @override
  String get errFtpRefused => 'FTPサーバーが接続を拒否しました。';

  @override
  String get errFtpLogin => 'FTPにサインインできませんでした。ユーザー名とパスワードを確認してください。';

  @override
  String get errFtpNoBinary => 'このFTPサーバーはバイナリ転送に対応していません。';

  @override
  String get errPathChars => 'パスに使用できない文字が含まれています。';

  @override
  String get errFtpNoPassive => 'このFTPサーバーはパッシブモードに対応していません。';

  @override
  String get errFolderNotFoundOrDenied => 'フォルダーが存在しないか、アクセス権がありません。';

  @override
  String get errFtpList => 'FTPでフォルダーの一覧を取得できませんでした。';

  @override
  String get errFtpNoResume => 'このFTPサーバーは途中からの転送に対応していないため、再生位置を移動できません。';

  @override
  String get errFtpRead => 'このFTPファイルを読み取れません。';

  @override
  String get errFtpNoSize => 'FTPサーバーからファイルサイズが返されなかったため、再生できません。';

  @override
  String get errSftpLogin => 'SFTPにサインインできませんでした。ユーザー名とパスワードを確認してください。';

  @override
  String get errSftpDisabled => 'サーバーでSFTPが有効になっていません。';

  @override
  String get errPathDenied => 'このパスにアクセスする権限がありません。';

  @override
  String get errSftpRequest => 'SFTPリクエストに失敗しました。';

  @override
  String get errSftpConnect => 'SFTPで接続できませんでした。';

  @override
  String get errSftpPlay => 'このSFTPファイルを再生できません。';

  @override
  String get errChooseFile => 'ファイルを選択してください。';

  @override
  String get errConnectionClosed => '接続が閉じられています。';

  @override
  String get errUnsafeResourceUrl => 'メディアサービスから安全でないリソースアドレスが返されました。';

  @override
  String errMediaServerHttp(int status) {
    return 'メディアサービスへのリクエストに失敗しました（HTTP $status）。アドレスと認証情報を確認してください。';
  }

  @override
  String get errServerArtworkUnavailable => 'サーバーの画像を利用できません';

  @override
  String get errImageTooLarge => '画像が大きすぎます';

  @override
  String get errNoPlayableVersion => 'このメディアには、再生可能なバージョンがありません。';

  @override
  String get errReselectVersion => 'ライブラリに戻って、もう一度バージョンを選択してください。';

  @override
  String get errServerIdentityMismatch => 'サーバー上の項目の識別情報が一致しません';

  @override
  String plexPartLabel(int index, String container) {
    return 'ファイル $index · $container';
  }

  @override
  String get errNoPlayableFile => 'このメディアには再生可能なファイルがありません。';

  @override
  String get errMultiPartUnsupported =>
      'このメディアには複数のバージョンまたはパートがあり、まだ直接再生できません。';

  @override
  String get errMetadataNotThisServer => 'メタデータの検索対象がこのサーバーインスタンスのものではありません';

  @override
  String get errArtworkNotThisServer => '画像がこのサーバーインスタンスのものではありません';

  @override
  String get srcFieldFolder => 'フォルダー';

  @override
  String get srcFieldWorkgroup => 'ワークグループ（任意）';

  @override
  String get srcFieldRegion => 'リージョン（任意）';

  @override
  String srcFieldRequired(String field) {
    return '$fieldを入力してください。';
  }

  @override
  String get errResourceNotThisSource => 'リソースがこのメディアソースのものではありません。';

  @override
  String get errOutsideAuthorizedFolder => 'ファイルが、許可されたフォルダーの外にあります。';

  @override
  String get errOutsideSmbShare => 'パスが、設定されたSMB共有の範囲外です。';

  @override
  String get errSmbListShares =>
      '共有の一覧を読み取れません。「詳細設定」で共有フォルダーのパスを入力して、もう一度お試しください。';

  @override
  String get errSmbPlay => 'このSMBファイルを再生できません。';

  @override
  String get errAttachmentNotFound => '添付ファイルが見つかりません';

  @override
  String get errInvalidFileName => 'ファイル名が無効です。';

  @override
  String get errUnknownWriteShare => '書き込み先の共有を特定できません。';

  @override
  String get errOpenPlayXFolderBlocked =>
      '共有内に同じ名前のファイルがあるため、OpenPlayXフォルダーを作成できません。';

  @override
  String get errTooManySameName => '同じ名前のファイルが多すぎます。先にOpenPlayXフォルダーを整理してください。';

  @override
  String get errTempNameConflict => '一時ファイルの名前が競合しました。もう一度お試しください。';

  @override
  String get errUploadIncomplete => 'アップロードが完了しなかったため、一時ファイルを破棄しました。';

  @override
  String get errSmbWrite => 'SMBに書き込めませんでした。アカウントにこの共有への書き込み権限があるか確認してください。';

  @override
  String get errAttachmentTypeOrLimit => '添付ファイルの種類または読み取り上限がサポートされていません';

  @override
  String get errSourceMissing => 'メディアソースが存在しないか、構成に互換性がありません。';

  @override
  String get errSourceKindChange => '編集時にソースの種類を変更することはできません。';

  @override
  String get errTokenRequired => 'アクセストークンを入力してください。';

  @override
  String get srcStatusDisabled => '無効';

  @override
  String get srcStatusReady => '準備完了';

  @override
  String get srcStatusFailed => '接続できませんでした';

  @override
  String get srcStatusInitialized => '接続テスト待ち';

  @override
  String get srcStatusSaved => '保存済み · 未確認';

  @override
  String get errArtworkCacheLimit => 'サポートされていない画像キャッシュの上限です。';

  @override
  String get errExtensions => 'ファイル拡張子に使えるのは英字、数字、-、+ のみで、最大256個までです。';

  @override
  String get errSourceDisabled => 'メディアソースは無効です。設定は保持されています。';

  @override
  String get errPluginDisabled => 'このプラグインは無効です。インスタンスの設定は保持されています。';

  @override
  String get errTokenExpired => 'トークンの有効期限が切れました。認証情報を更新してください。';

  @override
  String get errReselectLocalFolder => 'アクセス権を復元するには、ローカルフォルダーをもう一度選択してください。';

  @override
  String get errCredentialsUnavailable =>
      '認証情報を利用できません。もう一度サインインするか、認証情報を更新してください。';

  @override
  String get errInstanceChanged => 'インスタンスの設定が変更されました。もう一度お試しください。';

  @override
  String get errRequestTimedOut => 'リクエストがタイムアウトしました。';

  @override
  String get errSourceUnreachable => 'メディアソースにアクセスできません。アドレス、権限、認証情報を確認してください。';

  @override
  String get errSourceBusy => 'メディアソースが混み合っているか、リクエストが多すぎます。しばらくしてから再試行してください。';

  @override
  String get errCloudQuota =>
      'クラウドドライブのダウンロードまたはアクセスの上限に達しました。数時間後または明日、もう一度お試しください。';

  @override
  String get errInvalidPaging => 'ページ指定のパラメーターが無効です。';

  @override
  String get errInvalidSearchPaging => '検索条件またはページ指定が正しくありません';

  @override
  String get errSearchUnsupported => 'このソースは検索に対応していません';

  @override
  String get errMetadataUnsupported => 'このソースはメタデータの検索に対応していません';

  @override
  String get errAttachmentsUnsupported => 'このソースは添付ファイルの読み取りに対応していません';

  @override
  String get errWriteUnsupported => 'このソースは書き込みに対応していません。';

  @override
  String get errWriteTimeout =>
      '書き込みがタイムアウトしました。.openplayx- で始まる一時ファイルがサーバーに残っている可能性があります。';

  @override
  String get errSourceProxyMissing =>
      '現在のスペースではこのリモートサービスを利用できません。サービスを確認し、「設定」→「リモートアクセス」で更新してください。';

  @override
  String get errReloadBeforeTest => '構成を再読み込みしてからテストしてください。';

  @override
  String get errTestTimeout => '接続テストがタイムアウトしました。';

  @override
  String get errTestFailed => '接続テストに失敗しました。アドレス、権限、認証情報を確認してください。';

  @override
  String get errManualScanDisabled => 'このソースでは手動でのファイルスキャンが有効になっていません。';

  @override
  String get errScanLimit => 'スキャン上限は1〜5000に設定してください。';

  @override
  String get errScanPageLimit =>
      'フォルダー一覧のスキャンが上限の1000ページに達しました。アクセス範囲を絞ってください。';

  @override
  String get errScanConfigChanged => 'スキャン中にソース設定が変更されました。もう一度スキャンしてください。';

  @override
  String get errTooManyQueued => 'このソースには保留中のリクエストが多すぎます。しばらくしてからお試しください。';

  @override
  String get credNotRequired => 'アカウントの認証情報は不要です';

  @override
  String get credMissing => '認証情報がありません';

  @override
  String get credConfigured => '認証情報を保存済み · 未確認';

  @override
  String get credExpiring => 'トークンの有効期限は7日以内に切れます';

  @override
  String get credExpired => 'トークンの有効期限が切れています';

  @override
  String get credRejected => '認証に失敗しました · 認証情報を更新してください';

  @override
  String get credVerified => '接続を確認済み';

  @override
  String get errConfigDbTooNew =>
      'ローカルの構成データベースは新しいバージョンのものです。アプリをアップデートしてください。';

  @override
  String get errConfigVersionKept => '構成のバージョンに互換性がありません。元のデータは保持されています。';

  @override
  String get errInstanceMetaMismatch => 'インスタンスの構成がメタデータと一致しません。';

  @override
  String get errInstanceQuarantined =>
      'インスタンスの構成に互換性がないか破損しているため、隔離しました。元のデータは保持されています。';

  @override
  String get errInstanceNoOverwrite => 'バージョンに互換性のないインスタンス構成は上書きできません。';

  @override
  String get errConfigChangedElsewhereEdit =>
      '構成が別のウィンドウで変更されました。再読み込みしてから編集してください。';

  @override
  String get errConfigChangedDelete => '構成が更新されました。再読み込みしてから削除してください。';

  @override
  String get errDefaultInstanceChanged => '既定のソースの設定が更新されました。再読み込みしてください。';

  @override
  String get errSettingsChangedElsewhere => '設定が別のウィンドウで変更されました。再読み込みしてください。';

  @override
  String get pickerVideoAudio => '動画と音声';

  @override
  String get pickerAllFiles => 'すべてのファイル';

  @override
  String get errSeriesIdentityConflict => 'シリーズまたはシーズンの識別情報が競合しています';

  @override
  String get errInfoChangedReload => '情報が変更されました。読み込み直して、もう一度お試しください。';

  @override
  String get errWorkIdConflict => '作品IDが競合しています。手動で確認してください。';

  @override
  String get errInvalidFieldValue => '項目の値が正しくありません';

  @override
  String get errPosterNotThisWork => 'ポスターがこの作品のものではありません';

  @override
  String get errRemoteConfigVersion =>
      'リモートアクセス構成のバージョンに互換性がないか、不明なフィールドが含まれています。';

  @override
  String get errRemoteOutboundCredential =>
      '「outbound」の設定と対応する認証情報の両方を含めてください。';

  @override
  String get errRemoteUuidPlacement => 'UUIDはcredentialにのみ保存できます。';

  @override
  String get errRemoteCredentialInvalid => 'リモートの認証情報が無効です。';

  @override
  String get errRemoteProxiesInvalid =>
      'proxiesのnameは空や重複が許されず、remotePortは有効なポートである必要があります。';

  @override
  String get errRemotePolicyUnsupported => 'このリモート接続ポリシーはサポートされていません。';

  @override
  String get errRemoteLanNeedsHttps =>
      'LANへの自動アクセスには、HTTPSエンドポイントと、ペアリング済み証明書のSHA-256が必要です。';

  @override
  String get errRemoteUnknownField => '不明なリモートアクセスフィールドです。';

  @override
  String get errRemoteChooseProxy => 'リモートアクセスに使用するプロキシを選択してください。';

  @override
  String get errRemoteEndpoint =>
      'リモートアクセスには、有効なHTTP(S)またはSMBのサービスエンドポイントが必要です。';

  @override
  String get errRemoteProxyRef => 'プロキシ名、remotePort、認証情報の参照を確認してください。';

  @override
  String get errRemoteProxyHost => 'プロキシのホストまたは構成の長さが無効です。';

  @override
  String get errRemoteTlsName => 'プロキシのTLSサーバー名が無効です。';

  @override
  String get errRemoteNeedsVless =>
      'ペアリングには、証明書の検証を有効にしたVLESS TLS/REALITYのoutboundが必要です。';

  @override
  String get errRemoteCaPrivateKey => 'CA構成に秘密鍵を含めることはできません。';

  @override
  String get errRemoteRealityPublic => 'REALITYクライアントには公開パラメーターのみが保存されます。';

  @override
  String get errRemoteAuthHeader => '転送用の認証ヘッダーは、公開ルートの設定に書き込めません。';

  @override
  String get errRemoteTlsField => '対応していないTLS設定項目です。';

  @override
  String get errRemoteConfigTooLarge => '構成が大きすぎます。';

  @override
  String get errRemoteInvalidJson => 'JSONの形式が無効です。Relayが書き出した完全な構成を貼り付けてください。';

  @override
  String get errRemoteAppConfigShape =>
      'アプリ構成は、「outbound」（オブジェクト）と「proxies」（配列）のみを含むJSONオブジェクトである必要があります。';

  @override
  String get errRemoteProxyShape =>
      'proxiesの各項目には、「name」（文字列）と「remotePort」（ポート）のみを含めてください。';

  @override
  String get errRemoteProxiesEmpty =>
      'proxiesを空にすることはできません。nameは重複しないようにしてください。';

  @override
  String get errRemoteOutsideEndpoint => 'リクエストが、許可されたサービスエンドポイントの範囲外です。';

  @override
  String get errRemoteRedirectElsewhere =>
      'このファイルはリモートアクセスでは再生できません。サーバーが別のサイトへ転送しています。自宅のネットワークに接続して再生してください。';

  @override
  String get errRemoteCertMismatch => 'サービスの証明書が、ペアリング済みの識別情報と一致しません。';

  @override
  String get errRemoteOutsidePaired => '接続先が、ペアリング済みのサービスの範囲外です。';

  @override
  String get errRemoteLanUnreachable => 'LANサービスに接続できないか、本人確認に失敗しました。';

  @override
  String get errRemoteCellularBlocked =>
      'モバイル通信でのリモートアクセスが無効になっているか、現在のネットワークを判別できません。';

  @override
  String get errRemoteCellularUnknown => 'モバイル通信の状態を判別できないため、リモート接続をブロックしました。';

  @override
  String get errRemoteNoCore =>
      'このビルドにはリモート接続コアが含まれていません。sing-boxを含むビルドをインストールしてください。';

  @override
  String get errRemoteNativeConfigTooLarge => 'リモート接続の構成が大きすぎます。';

  @override
  String get errRemoteCoreStart => 'リモートコアを起動できませんでした。ルートの構成を確認してください。';

  @override
  String get rtDisabled => '無効';

  @override
  String get rtUnchecked => '未確認';

  @override
  String get rtStarting => '起動中';

  @override
  String get rtBlocked => '対応が必要';

  @override
  String get rtError => 'エラー';

  @override
  String get rtDraining => '終了処理中';

  @override
  String get healthLastOk => '前回の接続は成功';

  @override
  String get healthLocal => 'このデバイス';

  @override
  String get plgDraining => '新しい呼び出しをブロックしました。再生またはタスクの終了を待っています';

  @override
  String plgDependencyBlocked(String name) {
    return '依存先の「$name」が無効か、利用できません';
  }

  @override
  String get plgNoInstanceAdded => '接続はまだ追加されていません';

  @override
  String get plgAllInstancesDisabled => 'すべての接続が無効です';

  @override
  String get plgInstanceFailing => '失敗している接続があります';

  @override
  String get plgSomeInstancesBlocked => '一部の接続に対応が必要です';

  @override
  String get plgNfoInstance => '隣接ファイルのルール';

  @override
  String get plgNoTmdb => 'このビルドにはTMDB設定が含まれていません';

  @override
  String get plgTmdbInstance => 'TMDB設定';

  @override
  String get plgTmdbNoToken => 'アクセストークンが設定されていません';

  @override
  String get plgNoFfmpeg => 'このプラットフォームまたはビルドには、FFmpegによるメディア処理が含まれていません';

  @override
  String get plgFfmpegInstance => 'デバイス上で処理';

  @override
  String get plgModelNotConfigured => 'モデルまたはキーが設定されていません';

  @override
  String get plgNoSources => 'このビルドにはメディアソースが含まれていません';

  @override
  String get plgNoAsr => 'このビルドには音声認識が含まれていません';

  @override
  String plgModelDetail(String model) {
    return 'モデル $model';
  }

  @override
  String get plgLocalAsrUnavailable => 'ローカルの認識エンジンを利用できません';

  @override
  String get errTmdbTokenRequired => 'TMDBの読み取りアクセストークンを設定してください';

  @override
  String get errQueryCancelled => '検索がキャンセルされました';

  @override
  String get errTmdbResponseTooLarge => 'TMDBの応答が大きすぎます';

  @override
  String get errTmdbAuth => 'TMDBの認証に失敗しました。トークンを更新してください';

  @override
  String get errTmdbNotFound => 'TMDBの項目が存在しません';

  @override
  String get errTmdbRateLimited => 'TMDBへのリクエストが多すぎます。しばらくしてからもう一度お試しください。';

  @override
  String get errTmdbUnavailable => 'TMDBは一時的に利用できません';

  @override
  String get errTmdbRequestFailed => 'TMDBへのリクエストに失敗しました';

  @override
  String get errTmdbInvalidResponse => 'TMDBの応答形式が無効です';

  @override
  String get errTmdbUnreachable => 'TMDBに接続できません。ネットワークを確認してください';

  @override
  String get errTmdbNoAttachments => 'TMDBはソースの添付ファイルを読み取りません';

  @override
  String get errTmdbInvalidIds => 'TMDB ID、またはシーズン・エピソード番号が無効です';

  @override
  String get errIdentifySeriesFirst => '先にシリーズを特定してから、シーズンとエピソードを選択してください';

  @override
  String get errTmdbRefRequired => '詳細情報を取得するにはTMDBの参照情報が必要です。';

  @override
  String get errTmdbInvalidIdentity => 'TMDBの項目の識別情報またはタイトルが無効です';

  @override
  String get errBangumiResponseTooLarge => 'Bangumiの応答が大きすぎます';

  @override
  String get errBangumiAuth => 'Bangumiへのアクセスが拒否されました';

  @override
  String get errBangumiNotFound => 'Bangumiの項目が見つかりません';

  @override
  String get errBangumiRateLimited =>
      'Bangumiへのリクエストが多すぎます。しばらくしてからもう一度お試しください。';

  @override
  String get errBangumiUnavailable => 'Bangumiは一時的に利用できません';

  @override
  String get errBangumiRequestFailed => 'Bangumiリクエストに失敗しました';

  @override
  String get errBangumiInvalidResponse => 'Bangumiの応答形式が無効です';

  @override
  String get errBangumiUnreachable => 'Bangumiに接続できません。ネットワークを確認してください。';

  @override
  String get errBangumiNoAttachments => 'Bangumiはソースの添付ファイルを読み取りません';

  @override
  String get errBangumiInvalidIds => 'Bangumi IDまたはシーズン・エピソード番号が無効です';

  @override
  String get errBangumiRefRequired => '詳細の取得にはBangumi参照が必要です';

  @override
  String get errBangumiInvalidIdentity => 'Bangumiの項目の識別情報またはタイトルが無効です';

  @override
  String get errNfoRefRequired => 'NFOの詳細を読み込むには添付ファイルの参照情報が必要です。';

  @override
  String get errNfoParse => 'NFOを解析できませんでした';

  @override
  String get errNfoTooLarge => 'NFOが1 MiBを超えています';

  @override
  String get errNfoDtd => 'NFOではDTDおよびエンティティ宣言を使用できません';

  @override
  String get errNfoTooManyNodes => 'NFOのノードが多すぎます';

  @override
  String get errNfoTooDeep => 'NFOの入れ子が深すぎます';

  @override
  String get errNfoType => 'サポートされていないNFOの項目タイプです';

  @override
  String get errNfoFieldTooLong => 'NFOのフィールドが長すぎます';

  @override
  String get errInvalidMetadataQuery => 'メタデータの検索条件が正しくありません';

  @override
  String get errMetadataQueryUnsupported => 'このメタデータインスタンスは、この検索に対応していません';

  @override
  String get errMediaKindUnsupported => 'この種類のメディアのメタデータには対応していません';

  @override
  String get errBackgroundIdentify => 'バックグラウンドでの識別に失敗しました';

  @override
  String get errQueryStale => '検索の有効期限が切れたか、キャンセルされました';

  @override
  String get errTmdbConfigChanged => 'TMDBの設定が変更されました';

  @override
  String get errRequeryCandidates => '候補をもう一度検索してください';

  @override
  String get errChooseEpisodeFirst => '先にシーズンとエピソードを選択してください';

  @override
  String get errCandidateNotThisQuery => '候補がこの検索のものではありません';

  @override
  String get errDetailIdentityMismatch => '詳細情報の識別情報が一致しません';

  @override
  String get errReloadCandidates => '候補を再読み込みしてください';

  @override
  String get errInvalidLocalCandidate => 'ローカルの候補が無効です';

  @override
  String get errChooseSeriesFirst => '先にシリーズを選択してください';

  @override
  String get errConfirmMatchFirst => '先に照合結果を確定してください';

  @override
  String get errCatalogTooLarge => 'カタログが大きすぎます。メタデータの取得範囲を絞ってください。';

  @override
  String get errCursorStuck => 'ページ送りのカーソルが進みませんでした。';

  @override
  String get errEpisodeSeasonMissing => 'このエピソードのシーズンが見つかりません。';

  @override
  String get errSourceConfigChanged => 'ソースの設定が変更されました';

  @override
  String get errInvalidYear => '年が無効です';

  @override
  String get catSourceBrowse => 'フォルダーを参照';

  @override
  String get catSourceBrowseDesc => 'このソースのフォルダーとファイルを一覧表示します';

  @override
  String get catSourceResolve => '再生';

  @override
  String get catSourceResolveDesc =>
      '選択した項目をプレーヤーに渡します。項目は所属するインスタンスに厳密に紐付けられます';

  @override
  String get catSourceAttachments => '添付ファイルを読み取る';

  @override
  String get catSourceAttachmentsDesc => 'NFOや外部字幕などの小さなファイルを読み取ります（サイズ制限あり）';

  @override
  String get catSearchMedia => 'メディアを検索';

  @override
  String get catSearchMediaDesc => 'サーバー上の映画や番組を検索します';

  @override
  String get catMetadataLookup => 'メタデータ';

  @override
  String get catMetadataLookupDesc => 'メディアサーバーが整理したメタデータを読み込みます';

  @override
  String get catSourceWrite => '新しいファイルを書き込む';

  @override
  String get catSourceWriteDesc =>
      'アプリで切り出したクリップや外部からのダウンロードを、ソースのフォルダーに新しいファイルとして保存します。既存のファイルは上書きせず、毎回確認が必要です';

  @override
  String get catSummaryLocal => 'このデバイス上のフォルダー、またはマウントされたフォルダー';

  @override
  String get catSummarySmb => 'Windowsの共有フォルダーとNASのSMB共有';

  @override
  String get catSummaryWebdav => 'WebDAVのクラウドドライブまたはNASのフォルダー';

  @override
  String get catSummaryFtp => 'FTPサーバーのフォルダー';

  @override
  String get catSummarySftp => 'SSH経由でアクセスするサーバーのフォルダー';

  @override
  String get catSummaryS3 => 'S3互換オブジェクトストレージのバケット';

  @override
  String get catSummaryPlex => 'Plexメディアサーバー';

  @override
  String get catSummaryJellyfin => 'Jellyfinメディアサーバー';

  @override
  String get catSummaryEmby => 'Embyメディアサーバー';

  @override
  String get catSummaryDlna => 'ローカルネットワーク上のDLNAメディアサーバー';

  @override
  String get catDataLocal => '許可したフォルダーのみを読み取ります。';

  @override
  String get catDataRemote =>
      'アプリはこのデバイスから、設定したサーバーに接続します。ファイル名とフォルダー名はAIチャットに表示されます（AIの使用を許可している場合のみ）。';

  @override
  String get catNfoName => 'NFOメタデータ';

  @override
  String get catNfoSummary => '動画と同じ場所に保存された .nfoファイルを読み取ります';

  @override
  String get catNfoToggle =>
      '読み込んだ情報は「取得済みのメディア情報」で消去できます。自動検索を個別にオフにする設定はありません。';

  @override
  String get catNfoCap => 'ローカルのメタデータ';

  @override
  String get catNfoCapDesc => '同じフォルダーにあるNFOファイルを使って映画の情報を照合します';

  @override
  String get catTmdbSummary => 'The Movie Databaseで映画やドラマを検索';

  @override
  String get catTmdbToggle =>
      'TMDBの使用をやめるには、アクセストークンを削除してください。自動検索を個別にオフにする設定はありません。';

  @override
  String get catTmdbData => '検索時には、解析したタイトルと年をTMDBに送信します。ファイルの内容は送信しません。';

  @override
  String get catTmdbCap => 'メタデータを検索';

  @override
  String get catTmdbCapDesc => '映画やドラマを検索して照合します。書き込みはアプリ本体が行います';

  @override
  String get catFfmpegName => 'FFmpegメディア処理';

  @override
  String get catFfmpegSummary => 'スナップショット、解析、変換、音声の抽出';

  @override
  String get catFfmpegData => 'このデバイスでメディアを処理します。出力はアプリのフォルダーに保存されます。';

  @override
  String get catProbe => '解析';

  @override
  String get catProbeDesc => '長さ、コーデック、トラックを読み取ります';

  @override
  String get catTranscode => 'トランスコード';

  @override
  String get catTranscodeDesc => 'プリセットを使って新しいファイルに変換します';

  @override
  String get dvHdr10LossWarning =>
      '書き出しはHDR10のみです。Dolby Visionのメタデータと拡張レイヤーが取り除かれ、FELの詳細は失われています。';

  @override
  String get catDetectSkips => 'オープニングとエンディングを検出';

  @override
  String get catDetectSkipsDesc => '同じシーズンの音声をデバイス上で比較し、スキップ区間を補正します';

  @override
  String get skipIntro => 'オープニングをスキップ';

  @override
  String get skipOutro => 'エンディングをスキップ';

  @override
  String get skipAdjust => 'スキップ区間を調整';

  @override
  String get skipStartHere => '現在の位置を開始点にする';

  @override
  String get skipEndHere => '現在の位置を終了点にする';

  @override
  String get skipDismiss => '今回の再生では非表示';

  @override
  String get catExtractSubtitle => '字幕を抽出';

  @override
  String get catExtractSubtitleDesc => '埋め込みのテキスト字幕や画像字幕のトラックを書き出します';

  @override
  String get catExtractAudio => '音声を抽出';

  @override
  String get catExtractAudioDesc => '認識や保存のために音声トラックを書き出します';

  @override
  String get catSnapshot => 'スナップショット';

  @override
  String get catSnapshotDesc => '指定した時間のフレームを取り込みます';

  @override
  String get catAsrName => '音声認識';

  @override
  String get catAsrSummary => '動画の元の言語で字幕と文字起こしを生成します';

  @override
  String get catAsrCapDesc => '元の言語の字幕や文字起こしを作成します。翻訳はしません';

  @override
  String get catLlmName => 'チャットモデル';

  @override
  String get catLlmSummary => 'AIアシスタントに大規模言語モデルを提供します';

  @override
  String get catLlmToggle =>
      'モデルの設定や消去は「AIチャットと音声入力」で行います。自分自身を呼び出す推論ツールが作られることはありません。';

  @override
  String get catLlmData =>
      'チャットの内容、ページの要約、ツールの結果は、設定したモデルサービスに送信されます。料金が発生する場合があります。';

  @override
  String get catLlmCap => 'チャットの推論';

  @override
  String get catLlmCapDesc => 'AIアシスタントの返信とツール呼び出しを生成します';

  @override
  String get catCategorySource => 'メディアソース';

  @override
  String get catCategoryMetadata => 'メタデータ';

  @override
  String get catCategoryMediaProcessing => 'メディア処理';

  @override
  String get catCategorySpeech => '字幕認識';

  @override
  String get catLocationNetwork => 'ネットワークストレージ';

  @override
  String get catLocationSelfHosted => 'セルフホストサービス';

  @override
  String get catLocationCloudApi => 'クラウドAPI';

  @override
  String get webSearchPresetName => 'ウェブ検索';

  @override
  String get webSearchCloudHint =>
      'APIキーなしでOpenPlayXのウェブ検索を利用できます。プラットフォームの利用上限が適用されます。';

  @override
  String get errAssistantConfig =>
      '有効なHTTPSのAPIベースURL、モデル、出力上限（128〜16384）を入力してください。HTTPは、このデバイス上のサーバー（例： http://localhost:11434/v1 ）にのみ使用できます。';

  @override
  String get errExtRootAddress =>
      'サービスのベースアドレスを入力してください。例： https://bt.example.com';

  @override
  String get errExtHttpsRequired =>
      '公開アドレスではHTTPSを使用する必要があります。HTTPはLANまたはローカルのアドレスでのみ使用できます';

  @override
  String get errExtTokenRequired => 'アクセストークンを入力してください';

  @override
  String get errExtTimeout => '接続がタイムアウトしました';

  @override
  String get errExtUnreachable => 'このアドレスに接続できません';

  @override
  String get errExtConnectorKeyMissing =>
      'このデバイスにアクセストークンがありません。ここで入力するか、このConnectorにパスワードの同期を許可してください。';

  @override
  String get errExtTls => 'TLS証明書の検証に失敗しました';

  @override
  String get errExtTooLarge => 'サービスから返されたデータが大きすぎます';

  @override
  String errExtRejected(String reason) {
    return 'サービスがリクエストを拒否しました：$reason';
  }

  @override
  String errExtError(String code) {
    return 'サービスがエラーを返しました（$code）';
  }

  @override
  String get errExtTokenInvalid => 'アクセストークンが無効です';

  @override
  String get errExtNoMcp => 'このアドレスではMCPエンドポイントが提供されていません';

  @override
  String get errArtworkCancelled => '画像の読み込みがキャンセルされました';

  @override
  String get errArtworkQuota => '画像キャッシュの空き容量が不足しています';

  @override
  String get errArtworkUnauthorized => 'この画像アドレスは許可されていません';

  @override
  String get errArtworkTypeSize => '画像の種類またはサイズが無効です';

  @override
  String get errArtworkEmptyOrLarge => '画像が空か、大きすぎます';

  @override
  String get errArtworkContentType => 'サポートされていない画像のコンテンツタイプです';

  @override
  String get errArtworkDecodeSize => 'デコード後の画像が大きすぎます';

  @override
  String get errArtworkWait => '画像の読み込みが完了するまでお待ちください';

  @override
  String get errLibraryClosing => 'ライブラリを閉じています';

  @override
  String get errNameRequired => '名前を入力してください';

  @override
  String get errSeasonCycle => 'ソースから返されたシーズンとエピソードの関係が循環しています';

  @override
  String get errInvalidPagingShort => 'ページ指定が正しくありません';

  @override
  String get errTitleRequired => 'タイトルを入力してください';

  @override
  String get errScanRunning => 'すでにスキャンが進行中です。';

  @override
  String get errFileSourceMissing => 'ファイルソースが存在しません';

  @override
  String get errFileSourceDisabled => 'ファイルソースが無効になっています';

  @override
  String get errSourceScanDisabled => 'このソースではスキャンが有効になっていません';

  @override
  String get errScanTooLarge => 'スキャン範囲が広すぎます。範囲を絞ってください';

  @override
  String get errScanBindingChanged => '接続またはファイルソースが変更されました。もう一度スキャンしてください。';

  @override
  String get errSourceIdentityMismatch => 'ソースの識別情報が一致しません';

  @override
  String get errSourceCursorStuck => 'ソースのページ送りが進みませんでした';

  @override
  String get errScanIncomplete => 'スキャンが完了しませんでした。ソースを確認して、もう一度お試しください';

  @override
  String get aiToolContextGet => '現在のページを読む';

  @override
  String get aiToolSourceList => 'メディアソースを一覧表示';

  @override
  String get aiToolSourceBrowse => 'フォルダーを参照';

  @override
  String get aiToolLibraryQuery => 'ライブラリを照会';

  @override
  String get aiToolMediaGet => 'メディアの詳細を表示';

  @override
  String get aiToolNfoRead => 'NFOメタデータを読み取る';

  @override
  String get aiToolSearchMedia => 'メディアを検索';

  @override
  String get aiToolProgressQuery => '視聴の進み具合を表示';

  @override
  String get aiToolPlaybackGet => '再生状態を取得';

  @override
  String get aiToolPlaybackOpen => '再生画面を開く';

  @override
  String get aiToolPlaybackPause => '一時停止';

  @override
  String get aiToolPlaybackResume => '再生を再開';

  @override
  String get aiToolPlaybackStop => '再生を停止';

  @override
  String get aiToolPlaybackSeek => '再生位置を移動';

  @override
  String get aiToolPlaybackSetSpeed => '再生速度を設定';

  @override
  String get aiToolPlaybackSetVolume => '音量を設定';

  @override
  String get aiToolPlaybackSetSubtitle => '字幕を設定';

  @override
  String get aiToolMediaProcessingCapabilities => 'メディア処理機能を照会';

  @override
  String get aiToolMediaProbe => 'メディアを解析';

  @override
  String get aiToolMediaTranscode => '変換・切り出し';

  @override
  String get aiToolMediaExtractAudio => '音声を抽出';

  @override
  String get aiToolMediaSnapshot => 'スナップショット';

  @override
  String get aiToolMediaSaveToSource => 'ソースに書き戻す';

  @override
  String get aiToolTaskGet => '処理タスクを確認';

  @override
  String get aiToolTaskList => '処理タスクを一覧表示';

  @override
  String get aiToolTaskCancel => '処理タスクをキャンセル';

  @override
  String get aiToolTaskRetry => '処理タスクを再試行';

  @override
  String get aiToolSpeechRecognitionStatus => '音声認識の状態を確認';

  @override
  String get aiToolSubtitleGenerate => '字幕を認識';

  @override
  String get aiToolTranscriptGenerate => '文字起こしを生成';

  @override
  String get aiToolSubtitleTaskGet => '字幕タスクを確認';

  @override
  String get aiToolSubtitleTaskCancel => '字幕タスクをキャンセル';

  @override
  String get aiToolSubtitleSave => '字幕を保存';

  @override
  String get aiToolPluginStatus => 'プラグインの状態を確認';

  @override
  String get aiToolMcpTavilyWebSearch => 'ウェブ検索';

  @override
  String get aiToolWebFetch => 'ウェブページを読み取る';

  @override
  String get aiArgQuery => '検索語';

  @override
  String get aiArgUrl => 'URL';

  @override
  String get aiArgRange => '範囲';

  @override
  String get aiArgEnd => '終わり';

  @override
  String get aiArgWholeMedia => '全体';

  @override
  String get aiArgTime => '時間';

  @override
  String get aiArgPosition => '位置';

  @override
  String get aiArgPreset => 'プリセット';

  @override
  String get aiArgLanguage => '言語';

  @override
  String get aiArgFormat => 'フォーマット';

  @override
  String get aiArgSpeed => '速度';

  @override
  String get aiArgVolume => '音量';

  @override
  String get aiArgSwitch => '切り替え';

  @override
  String get aiArgOff => 'オフ';

  @override
  String get aiArgWait => '待機';

  @override
  String get aiToolInput => '入力';

  @override
  String get aiToolOutput => '出力';

  @override
  String get aiActivityThinking => '考え中';

  @override
  String get aiActivityAnswering => '返信中';

  @override
  String get aiActivityRunningDefault => '実行中';

  @override
  String get aiReasoningStreaming => '考え中…';

  @override
  String get aiReasoningDone => '思考完了';

  @override
  String get aiReasoningUnderSecond => '1秒未満考えました';

  @override
  String get aiStillRunning => 'タスクはまだバックグラウンドで実行中です。';

  @override
  String get aiStatusQueued => '待機中';

  @override
  String get aiStatusPreparing => '準備中';

  @override
  String get aiStatusRunning => '実行中';

  @override
  String get aiStatusCancelling => 'キャンセル中';

  @override
  String get aiStatusSucceeded => '完了';

  @override
  String get aiStatusFailed => '失敗';

  @override
  String get aiStatusCancelled => 'キャンセル済み';

  @override
  String get aiStatusInterrupted => '中断';

  @override
  String get aiStageExtracting => '音声を抽出中';

  @override
  String get aiStageUploading => 'アップロード中';

  @override
  String get aiStageQueued => '待機中';

  @override
  String get aiStageTranscribing => '文字起こし中';

  @override
  String get aiStageFormatting => '字幕を整形中';

  @override
  String aiArgWaitValue(String seconds) {
    return '最大$seconds秒待機';
  }

  @override
  String aiStepPreparing(String name) {
    return '$nameを準備中…';
  }

  @override
  String aiStepRunning(String name) {
    return '$nameを実行中…';
  }

  @override
  String aiStepWaiting(String name) {
    return '$nameの実行を許可しますか？';
  }

  @override
  String aiStepFailed(String name) {
    return '$nameに失敗しました';
  }

  @override
  String aiStepCancelled(String name) {
    return '$nameをキャンセルしました';
  }

  @override
  String aiShowAll(int count) {
    return 'すべて表示（$count文字）';
  }

  @override
  String aiActivityPreparingTool(String name) {
    return '準備中：$name';
  }

  @override
  String aiActivityTool(String name) {
    return '実行中：$name';
  }

  @override
  String aiActivityConfirm(String name) {
    return '確認待ち：$name';
  }

  @override
  String aiStepNumber(int step) {
    return 'ステップ $step';
  }

  @override
  String aiReasoningSeconds(int seconds) {
    return '$seconds秒間考えました';
  }

  @override
  String aiReasoningMinutes(int minutes) {
    return '$minutes分間考えました';
  }

  @override
  String get cloudJianguoyun => 'Jianguoyun';

  @override
  String get cloud123 => '123クラウドドライブ';

  @override
  String get cloudJianguoyunHelp =>
      'アカウントと、サードパーティアプリ用パスワードを使用してください。既定のWebDAVフォルダーは変更できます。';

  @override
  String get cloud123Help =>
      'まず、123アカウントでWebDAVを利用できることを確認してください。公式の管理画面が発行した正確なURLと認証情報を入力してください。利用可否は契約プランによって異なります。';

  @override
  String get cloudPreset => 'WebDAVプリセット';

  @override
  String get cloudCustom => 'カスタムWebDAV';

  @override
  String get catSummaryCloudDrive => 'クラウドドライブのファイルを参照して再生します。';

  @override
  String get cloudSignIn => 'ブラウザでサインイン';

  @override
  String get cloudSignInHelp =>
      '読み取り専用でアクセスします。下でルートフォルダーを選択してください。OneDriveとの接続を完全に解除するには、Microsoftアカウントの権限ページでもこのアプリを削除してください。';

  @override
  String get cloudNotConfigured =>
      'このビルドではクラウドにサインインできません。配布元がOAuthアプリケーションを設定する必要があります。';

  @override
  String get cloudSignInFailed => 'クラウドにサインインできませんでした。もう一度お試しください。';

  @override
  String get cloudUnsupportedOnTv =>
      'このテレビではこのクラウドドライブにサインインできません。スマートフォンやパソコンで利用するか、このテレビではWebDAVまたはSMBでファイルを追加してください。';

  @override
  String get cloudNoBrowser =>
      'このデバイスにはクラウドへのサインインに使えるブラウザがありません。ブラウザをインストールしてもう一度お試しいただくか、WebDAVまたはSMBでファイルを追加してください。';

  @override
  String cloudDeviceCodeHint(String url) {
    return 'スマートフォンでQRコードをスキャンするか$urlを開き、次のコードを入力してサインインしてください。';
  }

  @override
  String get cloudCallbackInvalid => '認証コールバックを検証できませんでした。';

  @override
  String get cloudBrowserDone => 'サインインの結果を受け取りました。このページを閉じてOpenPlayXに戻ってください。';

  @override
  String get cloudSignInTimedOut => 'サインインがタイムアウトしました。もう一度お試しください。';

  @override
  String get cloudPortInUse =>
      'サインインに必要なポートが他のプログラムで使用されています。そのプログラムを終了して、もう一度お試しください。';

  @override
  String get cloudRoot => '選択したルートフォルダー';

  @override
  String get cloudRootHelp =>
      'フォルダーを開くと、そのフォルダーがルートとして選択されます。参照とスキャンの対象は、このフォルダー以下のファイルのみです。';

  @override
  String get cloudReauthorize => '認証の有効期限が切れたか、取り消されました。もう一度サインインしてください。';

  @override
  String get cloudPersonalOnly => '個人用のOneDriveアカウントのみに対応しています。';

  @override
  String get cloudDisconnect => 'アカウントの接続を解除';

  @override
  String get cloudDisconnectHelp =>
      'このソースとライブラリの記録、このデバイスのサインイン情報を削除します。再生中の場合は停止しますが、ドライブ内のファイルはそのまま残ります。プラットフォーム側の許可を取り消すには、MicrosoftまたはDropboxアカウントの権限ページでもこのアプリを削除してください。';

  @override
  String get plSwitchToLandscape => '横向きに切り替え';

  @override
  String get plSwitchToPortrait => '縦向きに切り替え';

  @override
  String get followSystemOrientation => '画面の向きをシステムに合わせる';

  @override
  String get aiUsePlatform => 'プラットフォームの既定のサービスを使用';

  @override
  String get aiUsePlatformHint => 'API URL、モデル、キーの入力は不要です。';

  @override
  String get aiPlatformService => 'プラットフォームのサービス';

  @override
  String get aiPlatformPrivacy =>
      '会話とツールのコンテキストはOpenPlayX Cloudに送信されます。APIキーは不要です。プラットフォームの利用枠とリクエスト頻度の制限が適用されます。';

  @override
  String get aiCustomService => '自分のAIサービスを使用';

  @override
  String get aiCustomServiceHint =>
      '会話とツールのコンテキストは、設定したAPIエンドポイントに直接送信されます。利用料金や制限はプロバイダーによって決まり、localhostの場合はローカルのリソースに依存します。APIキーはこのデバイスに保持されます。';

  @override
  String get detailVideoFile => '動画ファイル';

  @override
  String get detailNoCatalogInfo => '映画やテレビ番組の情報はまだありません。この動画はそのまま再生できます。';

  @override
  String get detailPlaybackProgress => '再生位置';

  @override
  String get detailFiles => '動画ファイル';

  @override
  String get voiceSettings => '音声の文字起こし';

  @override
  String get voiceSettingsHint =>
      '音声は録音後にアップロードされます。「停止」でテキストを編集でき、「送信」で文字起こししてそのまま送信します。';

  @override
  String get voiceSettingsError =>
      '設定で文字起こしのアドレス、モデル、APIキーを確認してください。キーはデバイスの安全な保存領域に保存されている必要があります。';

  @override
  String get voiceStart => '音声入力を開始';

  @override
  String get voiceStop => '停止して文字起こし';

  @override
  String get voiceSend => '文字起こしして送信';

  @override
  String get voiceRecording => '録音中…「停止」をクリックすると文字起こしし、「キャンセル」で破棄します。';

  @override
  String get voiceTranscribing => '文字起こし中…';

  @override
  String get voicePreparing => 'マイクを準備中…';

  @override
  String get voiceUnsupported => 'このプラットフォームまたはデバイスは録音に対応していません。';

  @override
  String get voiceRecorderMissing =>
      '音声入力にはparecordコマンドが必要です。pulseaudio-utilsパッケージをインストールして、もう一度お試しください。';

  @override
  String get voicePermission =>
      'マイクの使用が許可されていません。システム設定でマイクへのアクセスを許可してから、もう一度お試しください。';

  @override
  String get voiceEmpty => '音声を認識できませんでした。もう一度お試しください。';

  @override
  String get voiceTooLarge => '録音データが大きすぎます。短く録音し直してください。';

  @override
  String get voiceRecordingError => '録音できませんでした。マイクを確認して、もう一度お試しください。';

  @override
  String get voiceTranscriptionError =>
      '文字起こしに失敗しました。ネットワークと文字起こしの設定を確認して、もう一度お試しください。';

  @override
  String get sourceCategoryMediaServer => 'メディアサーバー';

  @override
  String get sourceCategoryCloud => 'クラウドストレージ';

  @override
  String get sourceCategoryLocal => 'ローカルストレージ';

  @override
  String get sourcePickerHelp =>
      'ソースとメディアフォルダーを選択してください。スキャンは索引を作るだけで、ファイルはダウンロードしません。見つかった動画は順にホームに表示されます。';

  @override
  String get sourceChooseMediaFolder => 'メディアフォルダーを選択';

  @override
  String get sourceAddFolderToLibrary => 'フォルダーをライブラリに追加';

  @override
  String get sourceConnect => '接続';

  @override
  String get homeAddSourceHelp => 'メディアソースを追加すると、動画がここに表示されます。';

  @override
  String get addVideo => '動画を追加';

  @override
  String get addAndShowHome => '追加してホームに表示';

  @override
  String get homeScanScope => '動画フォルダーまたはライブラリ';

  @override
  String get homeScanScopeHelp =>
      'このフォルダーとサブフォルダー内の動画がホームに表示されます。必要な場合は、次に共有、バケット、またはライブラリを選択してください。';

  @override
  String get homeSavedConnections => '保存済みの接続';

  @override
  String get homeBindingFailed =>
      '接続は保存されましたが、動画はまだホームに追加されていません。ここで再試行するか、「動画を追加」から保存済みの接続を選択してください。';

  @override
  String homeFindingVideos(int count) {
    return '動画を検索中 · $count件見つかりました';
  }

  @override
  String get homeScanInterrupted => 'スキャンが中断されました。見つかった動画は再生できます。';

  @override
  String get homeNoVideos => 'この範囲では動画が見つかりませんでした。';

  @override
  String get homeAdjustScope => '別のフォルダーを選択';

  @override
  String get remotePlatformTitle => 'プラットフォームの既定';

  @override
  String get remotePlatformHint =>
      'サインインすると、プラットフォームのRelayノードと、このデバイスに許可されたサービスが読み込まれます。';

  @override
  String get remotePlatformLogin => 'サインイン';

  @override
  String get remotePlatformGoogle => 'Googleで続ける';

  @override
  String get remotePlatformApple => 'Appleで続ける';

  @override
  String get remotePlatformSocialEmailRequired =>
      'メールアドレスへのアクセスを許可して、もう一度お試しください。Appleの場合は、メールを共有しても非公開にしても利用できます。';

  @override
  String get remotePlatformSocialFailed => 'サインインが完了しませんでした。もう一度お試しください。';

  @override
  String get remotePlatformSocialUnavailable => 'このサインイン方法はまだ利用できません。';

  @override
  String get remotePlatformLogout => 'サインアウト';

  @override
  String get remotePlatformRestore => 'プラットフォームの既定を使用';

  @override
  String get remotePlatformActive => 'プラットフォームの構成を使用中';

  @override
  String get remoteCustomActive => 'カスタム構成を使用中';

  @override
  String get remotePlatformEmail => 'アカウントのメールアドレス';

  @override
  String get remotePlatformAutomatic => 'Connectorが自動的に選択';

  @override
  String get remotePlatformNode => 'Relayノード';

  @override
  String get remotePlatformEmpty => '利用できるRelayノードがありません。管理者が有効にしたあとで更新してください。';

  @override
  String get remotePlatformNoServices => 'このデバイスはまだサービスにアクセスできません。';

  @override
  String get remotePlatformExpired =>
      '更新して最新のプラットフォーム設定を取得してください。現在は前回の設定を使用しています。';

  @override
  String remotePlatformRequestFailed(String code) {
    return 'プラットフォームへのリクエストに失敗しました：$code';
  }

  @override
  String get remotePlatformNodeUnavailable => 'ConnectorからのRelayノードの報告を待っています';

  @override
  String get remoteNodeTest => 'ノードをテスト';

  @override
  String get remoteNodeTestHint =>
      'このデバイスからRelayノードへのTCP/TLS接続のみを確認します。自宅のサービスは別途確認してください。アプリはConnectorが選んだノードを使用します。';

  @override
  String get remoteNodeUnreachable => '接続できません';

  @override
  String remoteNodeLatency(int ms) {
    return '$ms ms';
  }

  @override
  String get remotePlatformNotLoaded =>
      'プラットフォーム設定を読み込めませんでした。更新してもう一度お試しください。';

  @override
  String get remotePlatformRegister => 'プラットフォームのアカウントを登録';

  @override
  String get remotePlatformRegisterHint =>
      'メールアドレスを入力してください。登録を完了するための6桁のコードを送信します。';

  @override
  String get remotePlatformSendRegistration => '確認コードを送信';

  @override
  String get remotePlatformRegistrationSent =>
      'このメールアドレスを登録できる場合は、確認コードが送信されます。受信トレイと迷惑メールフォルダーを確認してください。';

  @override
  String remotePlatformCodeSentTo(String email) {
    return '$emailに送信された6桁のコードを入力し、パスワードを設定してください。コードの有効期限は30分です。';
  }

  @override
  String get remotePlatformCode => '確認コード';

  @override
  String get remotePlatformNewPassword => 'パスワード（12文字以上）';

  @override
  String get remotePlatformConfirmPassword => 'パスワードの確認';

  @override
  String get remotePlatformCompleteRegistration => 'アカウントを作成';

  @override
  String get remotePlatformResendCode => 'コードを再送信';

  @override
  String remotePlatformResendCodeIn(int seconds) {
    return '$seconds秒後に再送信できます';
  }

  @override
  String get remotePlatformChangeEmail => 'メールアドレスを変更';

  @override
  String get remotePlatformInvalidCode => '確認コードが正しくありません。';

  @override
  String get remotePlatformCodeExpired =>
      'コードの有効期限が切れたか、入力ミスの回数が多すぎます。新しいコードを送信してください。';

  @override
  String get remotePlatformPasswordTooShort => 'パスワードは12文字以上にしてください。';

  @override
  String get remotePlatformPasswordMismatch => 'パスワードが一致しません。';

  @override
  String get remotePlatformRegistered => 'アカウントを作成しました。新しいパスワードでサインインしてください。';

  @override
  String get remotePlatformInvalidEmail => '有効なメールアドレスを入力してください。';

  @override
  String get remotePlatformRegistrationFailed => '登録を完了できませんでした。もう一度お試しください。';

  @override
  String get remoteTabCloud => 'クラウド';

  @override
  String get remoteTabLocal => 'ローカル読み込み';

  @override
  String get remoteModeActive => '使用中';

  @override
  String get remoteModeInactive => '未使用';

  @override
  String get remoteCloudInactiveHint =>
      'リモートアクセスはローカルに読み込んだ構成を使用中です。切り替えるにはクラウド構成を有効にしてください。';

  @override
  String get remoteLocalInactiveHint =>
      'リモートアクセスはクラウド構成を使用中です。切り替えるにはローカルに読み込んだ構成を有効にしてください。';

  @override
  String get remoteLocalEmptyHint => 'Relayが書き出した構成を読み込むと、すぐにリモートアクセスに使用されます。';

  @override
  String get remoteEnableCloud => 'クラウド構成を有効にする';

  @override
  String get remoteEnableLocal => 'ローカル構成を有効にする';

  @override
  String get remoteEnableCloudConfirmTitle => 'クラウド構成に切り替えますか？';

  @override
  String get remoteEnableCloudConfirmMessage =>
      'ローカルの構成はこのデバイスに残ります。いつでも元に戻せます。';

  @override
  String get remoteEnableLocalConfirmTitle => 'ローカルに読み込んだ構成に切り替えますか？';

  @override
  String get remoteEnableLocalConfirmMessage =>
      'クラウドアカウントにはサインインしたままです。いつでも元に戻せます。';

  @override
  String get remoteImportReplaceCloudTitle => '読み込んで切り替えますか？';

  @override
  String get remoteImportReplaceCloudMessage =>
      'リモートアクセスは、読み込んだ構成にすぐ切り替わります。「クラウド」タブで元に戻せます。';

  @override
  String get remoteClearActiveMessage =>
      'ローカルに読み込んだ構成とその認証情報をこのデバイスから削除します。リモートアクセスはクラウド構成に切り替わります。';

  @override
  String get remoteSwitched => '切り替えました。';

  @override
  String get remoteSwitch => '切り替える';

  @override
  String get tmdbCloudHint =>
      'OpenPlayXがTMDBを検索します。APIキーは不要です。送信されるのはタイトル、年、ID、言語のみです。';

  @override
  String get tmdbLocalHint => '自分のAPIキーを使ってTMDBに直接接続します。キーはこのデバイスにのみ保存されます。';

  @override
  String get voiceCloudHint =>
      '音声はOpenPlayXを経由してOpenAIに送信され、文字起こしされます。APIキーは不要です。';

  @override
  String get voiceConnectionOk => '接続しました。文字起こしサービスがテスト音声を受け付けました。';

  @override
  String get voiceConnectionTimeout =>
      '接続テストがタイムアウトしました。エンドポイントとネットワークを確認して、もう一度お試しください。';

  @override
  String get voiceConnectionTestHint => '1秒間の無音を送信します。マイクの使用や変更の保存は行いません。';

  @override
  String get llmModelSettings => 'チャットモデル（LLM）';

  @override
  String get whisperModelSettings => 'Whisperモデル';

  @override
  String get assistantAdvancedSettings => '詳細設定';

  @override
  String get settingsPlayer => 'プレーヤー';

  @override
  String get settingsSubtitles => '字幕';

  @override
  String get connectorSources => 'Connectorから';

  @override
  String get connectorSourceDiscovered => '自動的に検出されました。サインインしてフォルダーを選択してください。';

  @override
  String get connectorSourceLogin => 'サインインして接続';

  @override
  String get connectorSourceSetup => 'サービスに接続';

  @override
  String get connectorSourceManaged =>
      'サービスの設定はConnectorが管理します。サインイン情報とフォルダーはこのデバイスに保存されます。';

  @override
  String get connectorSourceHide => 'このデバイスで非表示にする';

  @override
  String get connectorSourceHideHelp =>
      'ソースをこのリストでのみ非表示にします。サインイン情報とフォルダーは保持され、ホームの既存のコンテンツも引き続き利用できます。使用をやめるには、接続を無効にしてください。';

  @override
  String get connectorSourcesHidden => '非表示のソース';

  @override
  String get connectorSourceRestore => '再表示';

  @override
  String get connectorSourceNoneHidden => '非表示のソースはありません';

  @override
  String get connectorSourceDisabled => 'サービスは無効です';

  @override
  String get connectorSourceRemoved => 'サービスは削除されました';

  @override
  String get connectorSourceSync => 'ソースを同期';

  @override
  String get connectorSourceSyncFailed => '同期できませんでした。前回正常に取得したソースの一覧を保持しています。';

  @override
  String get connectorSourceConnectionSettings => '接続設定';

  @override
  String get connectorSourceLoginHelp =>
      'メディアサーバーのアカウントを使用してください。ゲストアクセスに対応している場合は、両方の欄を空欄にできます。';

  @override
  String get connectorSourceRemoteOnlyHelp =>
      'このサービスにはリモート接続でアクセスします。ローカルネットワークへの切り替えはありません。';

  @override
  String get connectorSourcePending => '未接続';

  @override
  String get connectorSourceLan => 'LAN接続';

  @override
  String get connectorSourceRemote => 'リモート接続';

  @override
  String get connectorSourceLoginDiscover => 'サインインしてソースを検出';

  @override
  String get connectorSourceDetails => 'サービスの詳細';

  @override
  String get connectorSourceAccount => 'アカウントの確認が必要です';

  @override
  String get connectorSourceProtocolChanged =>
      'サービスの種類が変更されました。接続をもう一度設定してください。';

  @override
  String get connectorSourceNotReady => 'Connectorはまだ接続ルートを報告していません。';

  @override
  String get connectorSourceClearLocal => 'このデバイスの構成を消去';

  @override
  String get connectorSourceClearLocalHelp =>
      'このデバイスのサインイン情報とフォルダーを消去し、ソースを非表示にします。Connectorは引き続きサービスを共有します。もう一度設定するには、ソースを再表示してください。';

  @override
  String get asrPlatform => '内蔵クラウド認識';

  @override
  String get asrPlatformHint => '設定は不要です。音声はクラウドにアップロードされます。';

  @override
  String get asrLocal => 'デバイス上のモデル';

  @override
  String get asrLocalHint => '先にモデルをダウンロードしてください。音声はこのデバイスから送信されません。';

  @override
  String get asrCustom => 'カスタムAPI';

  @override
  String get asrCustomHint => 'OpenAI互換APIを使って、自分の音声認識サービスに接続します。';

  @override
  String get asrProtocol => 'APIプロトコル';

  @override
  String get asrGenerateWhole => '全編の字幕を生成';

  @override
  String asrChunkProgress(String done, String total) {
    return '$total件中$done件の区間が完了しました。続行するには再試行してください。';
  }

  @override
  String get asrBusyRetry => 'サービスが混み合っています。再試行すると、中断したところから続行します。';

  @override
  String get asrPlatformUnavailable =>
      'オンライン音声認識の利用上限に達しました。しばらくしてから再試行するか、別のサービスに切り替えてください。';

  @override
  String get plPictureInPicture => 'ピクチャ・イン・ピクチャ';

  @override
  String get plExitPictureInPicture => 'ピクチャ・イン・ピクチャを終了';

  @override
  String get plPictureInPictureFailed => 'ピクチャ・イン・ピクチャを開始できませんでした。もう一度お試しください。';

  @override
  String get alignTitle => '字幕の同期調整';

  @override
  String get alignAuto => '基準字幕に合わせる';

  @override
  String get alignManual => '手動オフセット';

  @override
  String get alignHistory => '調整履歴';

  @override
  String get alignIntro =>
      'この動画とタイミングが合っていて、せりふの言語が同じSRTを選択してください。調整はこのデバイス上で行われます。';

  @override
  String get alignSource => '現在の字幕';

  @override
  String get alignReference => '基準にするSRTを選択';

  @override
  String get alignStart => '調整を開始';

  @override
  String get alignReading => '字幕ファイルを読み取り中…';

  @override
  String get alignMatching => 'せりふを照合し、タイミングを確認中…';

  @override
  String get alignResult => '調整結果をプレビューできます';

  @override
  String get alignReview => '調整結果の確認が必要です';

  @override
  String get alignReviewHelp =>
      '字幕は変更されていません。基準となる字幕のバージョンと言語を確認するか、遅延を手動で調整してください。';

  @override
  String get alignApply => '調整済みのコピーを使う';

  @override
  String get alignPreview => 'プレーヤーでプレビュー';

  @override
  String get alignOriginal => '元の字幕に戻す';

  @override
  String get alignApplied => '調整済みの字幕を適用しました';

  @override
  String get alignPreviewing => '調整済みの字幕をプレビュー中';

  @override
  String get alignRetained => '元の字幕にはいつでも戻せます。';

  @override
  String get alignCoverage => '一致したせりふ';

  @override
  String get alignError => '検証用アンカーの誤差P95';

  @override
  String get alignScale => 'タイムラインの伸縮率';

  @override
  String get alignOffset => 'タイムラインのずれ';

  @override
  String get alignInvalid => '調整後の異常な字幕';

  @override
  String get alignEvidence =>
      'この数値は基準の字幕との一致度で、正しさの確率ではありません。補正できるのは、一定のずれと一定の割合で広がるずれだけです。';

  @override
  String get alignChooseFiles => '先にローカルのSRT字幕と、基準にする別のSRTを選択してください。';

  @override
  String get alignInsufficient => '一致するせりふが少なすぎます。言語とバージョンが同じ字幕を基準にしてください。';

  @override
  String get alignReadFailed =>
      '字幕を読み込みまたは処理できませんでした。4 MB以下、字幕項目が12,000件以下の有効なUTF-8形式のSRTファイルを使用してください。';

  @override
  String get alignApplyFailed => '字幕を切り替えられませんでした。選択したトラックを確認して、もう一度お試しください。';

  @override
  String get alignSourceChanged => '選択中の字幕が変更されました。元に戻すか、もう一度調整を実行してください。';

  @override
  String get alignDelayHelp => '正の値にすると字幕が遅く、負の値にすると早く表示されます。ファイルは変更されません。';

  @override
  String get alignHistoryEmpty => 'この再生では同期調整が適用されていません。';

  @override
  String get alignHistorySession =>
      '履歴は今回の再生のみのものです。生成されたコピーはアプリのストレージに保持されます。';

  @override
  String get alignCollapse => '閉じて視聴を続ける';

  @override
  String get alignPreviewAnchor => 'タイミングの確認位置に移動';

  @override
  String get alignReset => '遅延をリセット';

  @override
  String get alignReferenceSaved => '保存済みの音声認識字幕を使用';

  @override
  String get alignTvNoReference =>
      '基準にできる字幕がまだありません。先に「オンライン字幕」から一致するSRTを取得するか、「手動オフセット」を使用してください。';

  @override
  String get alignNoSource =>
      'タイミングを合わせるには、外部または保存済みのSRT字幕を選択してください。埋め込み字幕と画像字幕はここでは使えません。';

  @override
  String get webPlaybackTitle => 'Web再生';

  @override
  String get webPlaybackDescription => '同じローカルネットワーク上のブラウザで共有メディアを視聴します。';

  @override
  String get webPlaybackEnabled => 'Web再生を有効にする';

  @override
  String get webPlaybackInterface => 'ネットワークインターフェイス';

  @override
  String get webPlaybackNoNetwork =>
      'ローカルのIPv4アドレスが見つかりません。ローカルネットワークに接続して、もう一度お試しください。';

  @override
  String get webPlaybackAddress => 'ブラウザで開くアドレス';

  @override
  String get webPlaybackPreview => 'ブラウザを開く';

  @override
  String get webPlaybackPairing => 'デバイスを接続';

  @override
  String get webPlaybackCode => 'ペアリングコード';

  @override
  String get webPlaybackCodeHelp =>
      '別のデバイスで上記のアドレスを開き、このコードを入力してください。有効期限は5分です。';

  @override
  String get webPlaybackRefreshCode => '新しいペアリングコード';

  @override
  String get webPlaybackExpired => 'コードは期限切れです。新しいペアリングコードを取得してください。';

  @override
  String get webPlaybackShare => '共有フォルダー';

  @override
  String get webPlaybackShareHelp => '選択した有効なフォルダーのみが共有されます。共有を解除すると、再生も停止します。';

  @override
  String get webPlaybackNoScopes => '共有する前に、フォルダーをライブラリに追加してスキャンしてください。';

  @override
  String get webPlaybackSessions => '再生中';

  @override
  String get webPlaybackNoSessions => '現在、再生中のデバイスはありません。';

  @override
  String get webPlaybackEndSession => 'リモート再生を終了';

  @override
  String get webPlaybackDirect => 'ダイレクト再生 · オリジナル画質';

  @override
  String get webPlaybackKeepOpen => 'アプリは開いたままにしてください。対応形式はブラウザによって異なります。';

  @override
  String get webPlaybackHttpNotice =>
      '信頼できるローカルネットワークで使用してください。HTTP通信は暗号化されません。サービスを停止すると、すべてのデバイスの接続が切断されます。';

  @override
  String get webPlaybackFailed =>
      'Web再生を更新できませんでした。ネットワークを確認し、ポート8090が使用中でないことを確認してください。';

  @override
  String get webPlaybackCopied => 'アドレスをコピーしました';

  @override
  String get webPlaybackStopped => 'サービスは停止しています';

  @override
  String get tvViewDetails => '詳細を見る';

  @override
  String get tvSeekHint => '左右でプレビュー · 決定で移動 · 戻るでキャンセル';

  @override
  String get tvPreciseHint => '上で細かく指定';

  @override
  String get syncTitle => '共有スペース';

  @override
  String get syncDescription =>
      '設定、リソースの識別情報、視聴履歴を共有します。デバイスの認証情報とアクセス権はこのデバイスに残ります。';

  @override
  String get syncEnable => 'スペースの同期を有効にする';

  @override
  String get syncDisable => '同期を一時停止';

  @override
  String get syncNow => '今すぐ同期';

  @override
  String get syncEnabled => 'スペースの同期は有効です';

  @override
  String get syncDisabled => 'スペースの同期は有効になっていません';

  @override
  String get syncCoverageTitle => '同期される内容';

  @override
  String get syncCoverageEntry => '同期される内容';

  @override
  String get syncCoverageEntryHint =>
      '接続、パスワード、メディアカタログ、視聴履歴が同期されるかどうかを、ソースの種類別に確認できます。';

  @override
  String get syncCoverageIntro =>
      '同期を開始すると、スペースはこのデバイスのメディアソースを次の表のように扱います。スペースに参加したデバイスには、これらのソースが自動的に追加されます。';

  @override
  String get syncCoverageSource => 'ソース';

  @override
  String get syncCoverageConnection => '接続';

  @override
  String get syncCoverageSecret => 'パスワード';

  @override
  String get syncCoverageLibrary => 'メディアと履歴';

  @override
  String get syncCoverageNetwork => 'SMB、WebDAV、FTP、SFTP、S3';

  @override
  String get syncCoverageMediaServers => 'Jellyfin、Emby、Plex';

  @override
  String get syncCoverageCloudDrives => 'OneDrive、Dropbox、Google Drive';

  @override
  String get syncCoverageLocal => 'ローカルフォルダー、DLNA';

  @override
  String get syncCoverageAuto => '自動で追加';

  @override
  String get syncCoverageEncrypted => '暗号化して同期';

  @override
  String get syncCoverageSynced => '同期';

  @override
  String get syncCoverageAccountFolder => 'アカウントとフォルダー';

  @override
  String get syncCoverageSignInEach => '各デバイスでサインイン';

  @override
  String get syncCoverageStaysLocal => 'このデバイスのみ';

  @override
  String get syncCoverageNotSynced => '同期しない';

  @override
  String get syncCoverageNoteSecrets =>
      'パスワードとメディアサーバーのトークンは、スペースキーで暗号化して同期され、サーバーが内容を見ることはありません。クラウドドライブのサインイン情報は定期的に更新されるため、デバイスごとに同じアカウントでサインインしてください。';

  @override
  String get syncCoverageNoteWebdav => 'WebDAVにはJianguoyunと123クラウドドライブが含まれます。';

  @override
  String get syncCoverageNoteHistory => 'このデバイスの既存の視聴履歴は、自動的には取り込まれません。';

  @override
  String get syncCoverageNoteJoin =>
      '既存のスペースに参加した場合、このデバイスの既存のソースはスペースに追加されず、スペースから退出すると元に戻ります。';

  @override
  String get syncCoverageNoteDelete =>
      '同期された接続を1台のデバイスで削除しても、そのデバイスから削除されるだけです。';

  @override
  String get syncCoverageAccept => '同意して続ける';

  @override
  String syncCatalogProgress(int done, int total) {
    return 'メディアカタログをアップロード中：$done / $total';
  }

  @override
  String syncFailure(String code) {
    return '同期を完了できませんでした（$code）。キャッシュされたデータは保持されています。';
  }

  @override
  String get syncMemberPaused =>
      'スペースのプランが期限切れになったか変更されたため、同期が一時停止しています。スペースの管理者に連絡してください。';

  @override
  String get syncSources => '共有ソース';

  @override
  String get syncResources => 'リソースと視聴履歴';

  @override
  String get syncHistory => '視聴履歴';

  @override
  String get syncHistoryNotSynced =>
      'このメディアはまだ同期されていないため、共有された視聴履歴を表示できません。設定でソースと同期状態を確認してください。';

  @override
  String get syncHistoryEmpty => '視聴履歴はまだありません。';

  @override
  String get syncRestore => 'この位置に戻す';

  @override
  String get syncRestoreConfirm => '現在の位置を履歴に保存し、選択した位置から新しいセッションを開始しますか？';

  @override
  String get syncConflict => '別のデバイスがこのデータを変更しました';

  @override
  String get syncConflictDescription =>
      'あなたの変更案は保持されています。最新の状態を確認してから、どちらの変更を残すか選択してください。';

  @override
  String get syncKeepMine => '自分の変更を残す';

  @override
  String get syncKeepCloud => 'クラウドの状態を使う';

  @override
  String get syncCandidates => 'オフライン再生の続き候補';

  @override
  String get syncEmpty => '共有された記録はまだありません。';

  @override
  String get syncOnlyEpisode => '字幕の選択：このエピソード／項目のみ';

  @override
  String get syncWholeSeries => '字幕の選択：シリーズ全体';

  @override
  String get syncReplace => 'コンテンツの差し替えを確認';

  @override
  String get syncReplaceConfirm =>
      'このコンテンツを新しいリソースとして登録しますか？これまでの視聴履歴は元のリソースに残ります。';

  @override
  String get syncLegacyDatabase =>
      'この古いライブラリは、手動での移行が必要です。データは保持されています。変換する前にバックアップしてください。';

  @override
  String get syncPublicTemplate => '共有ソースのテンプレートとスキャンのルール';

  @override
  String get syncScanRoots => 'スキャンの相対パス（1行に1つ）';

  @override
  String get syncScanExclusions => '除外する相対パス（1行に1つ）';

  @override
  String get syncMediaOverrides => '共有する画像とメタデータ';

  @override
  String get syncHidden => 'このアカウントで非表示にする';

  @override
  String get syncTitleOverride => '表示タイトル';

  @override
  String get syncOverviewOverride => 'あらすじ';

  @override
  String get syncArtworkKey => 'TMDBのポスターのパス（任意）';

  @override
  String get syncDiscardCandidate => 'クラウドの位置を維持し、履歴を残す';

  @override
  String get syncStateWatched => '視聴済みにする';

  @override
  String get syncStateUnwatched => '未視聴にする';

  @override
  String get syncStateClear => '現在の再生位置を消去';

  @override
  String get syncDevice => 'デバイス';

  @override
  String get syncEvent => 'イベント';

  @override
  String get syncCurrent => '現在の続き再生位置';

  @override
  String get syncRuleSaveFailed =>
      '共有の字幕ルールを保存できませんでした。今回の再生では、このデバイスでの選択が使われます。';

  @override
  String get syncRevoke => '同期のアクセス権を取り消す';

  @override
  String get syncRevokeConfirm =>
      'このデバイスの同期アクセスを取り消しますか？キャッシュされたデータはこのデバイスに残ります。アカウントのサインインとRelayのアクセス権は別に管理されます。';

  @override
  String get syncReactivate => 'もう一度サインインしてこのデバイスを復元';

  @override
  String get syncDevices => '同期デバイス';

  @override
  String get syncThisDevice => 'このデバイス';

  @override
  String get syncSpaceTitle => '共有スペース';

  @override
  String get syncSpaceDescription => 'メディアと視聴履歴を複数のデバイスで共有します。';

  @override
  String get syncSpaceCreating => 'スペースを作成しています…';

  @override
  String get syncSpacePreparingDevice => 'このデバイスの同期とリモートアクセスを設定しています…';

  @override
  String get syncSpaceCreate => '共有スペースを作成';

  @override
  String get syncSpaceJoin => '新しいデバイスで参加';

  @override
  String get syncSpaceCreateHint =>
      'メールアドレスは不要です。スペースのパスワードを設定できます。このデバイスが管理者になり、ソースと視聴履歴は新しいスペースに移動します。';

  @override
  String get syncSpaceJoinHint =>
      'すでにスペースに参加しているデバイスで、QRコードをスキャンするかペアリングコードを入力して承認してください。このデバイスのソースと履歴は一時的に非表示になり、スペースから退出すると元に戻ります。';

  @override
  String get syncSpaceRecover => 'スペースを復元';

  @override
  String get syncSpaceEmailRegisterAction => '登録';

  @override
  String get syncSpaceEmailLoginAction => 'サインイン';

  @override
  String get syncSpaceRecoverAction => '復元';

  @override
  String get syncSpaceJoinAction => '参加';

  @override
  String get syncSpaceCreateAction => '作成';

  @override
  String get syncSpaceEmailRegisterHint => 'メールで届くコードを使って登録し、その後サインインします。';

  @override
  String get syncSpaceEmailRegister => 'メールアドレスでアカウントを作成';

  @override
  String get syncSpaceEmailLoginHint => 'すでにメールアカウントをお持ちの方向けです。';

  @override
  String get syncSpaceEmailLogin => 'メールでサインイン';

  @override
  String get syncSpaceEmailFooter =>
      'メールアドレスでサインインします。スペースのパスワードを設定すると、新しいデバイスで保存済みのサービスパスワードのロックを解除できます。';

  @override
  String get syncSpaceEmailSection => 'メールアカウント';

  @override
  String get syncSpaceRecoverHint =>
      'メールアドレスを連携済みの場合は、そのアドレスでサインインしてください。それ以外の場合は、スペースIDとスペースのパスワードを入力してください。スペースIDはスペースの設定で確認できます。';

  @override
  String get syncSpaceJoinByDevice => '別のデバイスから参加';

  @override
  String get syncSpaceJoinExisting => '既存のスペースに参加';

  @override
  String get syncSpaceRecommended => 'メールを使わない';

  @override
  String get syncSpaceRecoveryKey => '復旧キー';

  @override
  String get syncSpaceRecoveryKeyFormat =>
      '復旧キーの形式が正しくありません。OPX1. で始まるキー全体を入力してください。';

  @override
  String get syncSpaceRecoveryKeyInvalid => 'この復旧キーは無効です。スペースの最新のキーか確認してください。';

  @override
  String get syncSpaceRecoveryWarning =>
      'このキーは安全な場所に保管してください。このキーがあれば共有スペースにアクセスできます。すべてのデバイスとこのキーを失うと、スペースは復元できません。';

  @override
  String get syncSpaceNoKey => 'このデバイスには復旧キーが保存されていません。代わりのキーを作成できます。';

  @override
  String get syncSpaceCopyKey => 'キーをコピー';

  @override
  String get syncSpaceSavedKey => 'キーを保存しました';

  @override
  String get syncSpaceRotateKey => '復旧キーを置き換える';

  @override
  String get syncSpaceRotateWarning =>
      '以前の復旧キーは使えなくなります。ペアリング済みのデバイスは接続されたままです。新しいキーを保存してください。';

  @override
  String get syncSpaceWaiting =>
      '管理者に、既存のデバイスで「共有と同期」→「デバイスを追加」を開き、このコードをスキャンまたは入力してもらってください。';

  @override
  String get syncSpaceExpires => '5分間有効です。既存のデバイスが承認するまで、データは共有されません。';

  @override
  String syncSpaceSafetyCode(String code) {
    return 'セキュリティコード $code';
  }

  @override
  String get syncSpaceKeyWaiting =>
      'パスワードを同期しているデバイスで「共有と同期」→「デバイス管理」→「デバイスを追加」を開きます。このQRコードをスキャンし、参加を承認してください。';

  @override
  String get syncSpaceKeyMissing => 'パスワードはまだこのデバイスに同期されていません';

  @override
  String get syncSpaceKeyMissingDescription =>
      'スペースのパスワードで、このデバイスのロックを解除してください。';

  @override
  String get syncSpaceGetKey => '別のデバイスから取得';

  @override
  String get syncSpaceApprove => 'デバイスを追加';

  @override
  String get syncSpaceVerify =>
      'デバイス名とペアリングコードを確認してください。承認すると、このデバイスは共有ライブラリとリモートのメディアサービスにアクセスできるようになります。';

  @override
  String get syncSpaceReject => '拒否';

  @override
  String get syncSpaceCode => 'ペアリングコード';

  @override
  String get syncSpaceScan => '新しいデバイスのQRコードをスキャン';

  @override
  String get syncSpaceCameraFallback =>
      'カメラを利用できないか、アクセスが許可されていません。前の画面に戻って、ペアリングコードを入力してください。';

  @override
  String get syncSpaceRequestFailed =>
      '接続と、入力したキーまたはコードを確認してください。ペアリングの期限が切れたか拒否された場合は、新しいコードを取得してください。';

  @override
  String get syncSpaceRetry => '新しいコードを取得';

  @override
  String get syncSpaceLeave => 'このスペースとの接続を解除';

  @override
  String get syncSpaceLeaveWarning =>
      '再び参加するには、連携済みのメールアドレスでサインインするか、スペースIDとスペースのパスワードを使用してください。接続を解除すると、このデバイスでの同期とリモートアクセスが終了します。スペースのソース、視聴履歴、設定はこのデバイスから削除され、以前のローカルコンテンツが復元されます。';

  @override
  String get syncSpaceLinkAccount => 'メールアカウントを連携';

  @override
  String get syncSpaceAccountLinked => 'メールアカウントを連携しました';

  @override
  String get syncSpaceAccountDescription =>
      'メールアドレスを連携すると、そのアドレスでこのスペースにアクセスできます。';

  @override
  String get syncSpaceAccountConflict =>
      'このアカウントまたはスペースはすでに連携されています。既存のスペースを使用してください。異なるスペースのデータが自動的に統合されることはありません。';

  @override
  String get remoteSpaceHint =>
      'リモートアクセス権はスペースから付与されます。デバイスとアクセス権はスペースの設定で管理できます。';

  @override
  String get remoteSpaceJoinHint =>
      '設定で共有スペースに参加すると、そのスペースのリモートメディアサービスに自動的にアクセスできます。';

  @override
  String get userFeedback => 'ユーザーフィードバック';

  @override
  String get userFeedbackPlaceholder =>
      '何が起きましたか？どのような結果を期待していましたか？パスワードなどの機密情報は入力しないでください。';

  @override
  String get userFeedbackName => '名前（任意）';

  @override
  String get userFeedbackEmail => 'メールアドレス（任意）';

  @override
  String get userFeedbackSubmit => 'フィードバックを送信';

  @override
  String get userFeedbackSuccess => 'フィードバックをお寄せいただき、ありがとうございます！';

  @override
  String get userFeedbackError => 'フィードバックを送信できませんでした。もう一度お試しください。';

  @override
  String get userFeedbackRequired => '内容を入力してください。';

  @override
  String get userFeedbackRequiredLabel => '（必須）';

  @override
  String get userFeedbackUnavailable =>
      'フィードバックは現在利用できません。しばらくしてからもう一度お試しください。';

  @override
  String get userFeedbackMessage => '内容';

  @override
  String get updateCheck => 'アップデートを確認';

  @override
  String get updateChecking => '確認中…';

  @override
  String updateAvailable(String version) {
    return '新しいバージョン $version を利用できます';
  }

  @override
  String get updateViewRelease => 'アップデートを見る';

  @override
  String get updateLater => 'あとで';

  @override
  String get updateIgnore => 'このバージョンをスキップ';

  @override
  String get updateCurrent => '利用可能な最新バージョンを使用しています。';

  @override
  String get updateRequiredTitle => 'アップデートが必要です';

  @override
  String get updateRequiredSync => 'スペースの同期を再開するには、OpenPlayXをアップデートしてください。';

  @override
  String get updateAppleTvInstructions =>
      'Apple TVでApp Storeを開き、OpenPlayXを検索して「アップデート」を選択してください。';

  @override
  String get updateCheckFailed => 'アップデートを確認できませんでした。もう一度お試しください。';

  @override
  String get updateOpenFailed => 'アップデートページを開けませんでした。';

  @override
  String get connectorBindTitle => 'Connectorを連携';

  @override
  String get connectorBindHint =>
      'Connectorのページでペアリングコードを作成し、ここでスキャンまたは入力してください。';

  @override
  String connectorBindConfirm(String name, String space, String code) {
    return '「$name」をこのスペースに連携しますか？\n\nスペース：$space\nペアリングコード：$code\n\nこのスペースのデバイスは、このConnectorが公開しているメディアサービスにアクセスできるようになります。';
  }

  @override
  String get connectorBindApprove => '確認して連携';

  @override
  String get connectorBindScan => 'ConnectorのQRコードをスキャン';

  @override
  String get connectorBindDone => '連携を承認しました。Connectorは自動的に接続を完了します。';

  @override
  String get connectorBindInvalid =>
      '有効な10文字のConnectorペアリングコードを入力するか、QRコードをスキャンしてください。';

  @override
  String get connectorBindExpired =>
      'このペアリングコードは期限切れか、すでに使用されています。Connectorで新しいコードを作成してください。';

  @override
  String get connectorBindFailed =>
      'このConnectorを連携できませんでした。接続を確認し、このデバイスがスペースの管理者であることを確かめてください。';

  @override
  String get connectorBindAdminRequired =>
      'スペースの管理者のデバイスでConnectorのコードをスキャンしてください。';

  @override
  String get connectorKeyTitle => 'パスワードの同期を許可';

  @override
  String connectorKeyConfirm(String name) {
    return '「$name」にメディアのパスワードの同期を許可しますか？\n\nアプリは、このConnectorだけが開けるようにスペースキーを暗号化して渡します。Connectorはこのキーを使って自身のサービスのパスワードを安全に共有し、あなたのデバイスがサインインできるようにします。また、スペースに保存されているほかのパスワードも復号できます。';
  }

  @override
  String get connectorKeyApprove => '許可';

  @override
  String get connectorKeyNeedsScan =>
      'ConnectorのQRコードをスキャンするか、同じ画面でコピーしたペアリングリンクを貼り付けてください。10文字のペアリングコードだけでは、暗号化キーを共有できません。';

  @override
  String get connectorKeyMissing => 'このデバイスでスペースのロックを解除してから、もう一度お試しください。';

  @override
  String get syncCurrentAccountRole => '現在のアカウントの役割';

  @override
  String get syncDeviceRoleAdmin => '管理者';

  @override
  String get syncDeviceRoleMember => '家族メンバー';

  @override
  String get syncDeviceRoleUnknown => '未確認 — 同期して確認してください';

  @override
  String get syncDeviceRolesHint =>
      '1つのスペースに複数の管理者デバイスを置けます。管理者はデバイスの参加とConnectorの連携を承認でき、メンバーは共有メディアの同期と再生ができます。';

  @override
  String get syncSpaceOverview => 'スペースの詳細';

  @override
  String get syncSpaceOverviewHint =>
      'このスペースに関連するすべての情報：アカウント、デバイス、Connector、サービス、共有リソース。';

  @override
  String get syncSpaceId => 'スペースID';

  @override
  String get syncSpaceLinkedEmail => '連携済みメールアドレス';

  @override
  String get syncSpaceNoEmail => '未連携';

  @override
  String get syncSpaceE2eeKey => 'エンドツーエンド暗号化キー';

  @override
  String get syncSpaceKeyReady => '設定済み';

  @override
  String get syncSpaceKeyBackedUp => '設定済み · 復旧キーで復元可能';

  @override
  String get syncSpaceKeyNone => '未設定';

  @override
  String get syncSpaceRecoveryVersion => '復旧キーのバージョン';

  @override
  String get syncSpaceRoles => '役割';

  @override
  String syncSpaceRoleCounts(int admins, int members) {
    return '管理者 $admins · メンバー $members';
  }

  @override
  String get syncSpaceResourceSummary => 'リソース';

  @override
  String syncSpaceResourceCounts(int sources, int resources) {
    return '共有ソース $sources · リソース $resources';
  }

  @override
  String get syncSpaceConnectors => '連携済みのConnector';

  @override
  String get syncSpaceNoConnectors => 'このスペースにはConnectorが連携されていません。';

  @override
  String get syncSpaceServices => 'メディアサービス';

  @override
  String get syncSpaceNoServices => 'メディアサービスはまだありません。';

  @override
  String get syncSpaceStatusEnabled => '有効';

  @override
  String get syncSpaceStatusDisabled => '無効';

  @override
  String get syncSpaceDeviceRevoked => '取り消し済み';

  @override
  String syncSpaceServiceCount(int count) {
    return 'サービス $count 件';
  }

  @override
  String get syncProgressUploads => '再生位置のアップロード';

  @override
  String get syncProgressQueued => 'アップロード待ち';

  @override
  String get syncProgressQueuedHint => '接続すると自動的にアップロードされます。';

  @override
  String get syncProgressUnmapped => 'メディアの登録待ち';

  @override
  String get syncProgressUnmappedHint => 'リソースが登録されると、自動的にアップロード待ちに追加されます。';

  @override
  String get syncProgressUploadsFooter =>
      'ここには再生位置のみが表示されます。カタログのアップロード状況は上部に表示されます。';

  @override
  String get serverEnvironment => 'サーバー環境';

  @override
  String get serverProduction => '本番サーバー';

  @override
  String get serverTest => 'テストサーバー（api-local）';

  @override
  String get serverEnvironmentDescription => 'サーバーを切り替えた後は、アプリを再起動してください。';

  @override
  String get serverSwitchTitle => '次回の起動時にサーバーを切り替えますか？';

  @override
  String get serverSwitchDescription =>
      'ローカルデータと認証情報はサーバーごとに別々です。テストサーバーは、初回は空の状態で始まります。本番サーバーに戻すと、元のデータが復元されます。メディアファイルは削除されません。変更を適用するには、アプリのすべてのウィンドウを完全に終了してから開き直してください。';

  @override
  String get serverRestartRequired => '再起動が必要です';

  @override
  String get serverRestartDescription =>
      '選択内容を保存しました。アプリのすべてのウィンドウを完全に終了してから開き直してください。それまでは、現在のサーバーとデータが引き続き使用されます。';

  @override
  String get syncWatchGroup => '視聴グループ';

  @override
  String get syncWatchGroupDefault => '既定の視聴グループ';

  @override
  String get syncWatchGroupIndependent => '個別に視聴（新しいグループ）';

  @override
  String get syncWatchGroupName => 'グループ名';

  @override
  String get syncWatchGroupHint =>
      '同じグループのデバイスは再生位置を共有します。共有メディアはすべてのグループで視聴できます。';

  @override
  String get syncWatchGroupChangeHint =>
      'このデバイスでは新しいグループの再生位置が使われます。これまでの再生位置と現在再生中の内容は、元のグループに残ります。';

  @override
  String get syncScanImage => '写真からQRコードをスキャン';

  @override
  String get syncScanImageFailed =>
      '有効なQRコードが見つかりませんでした。期限内のペアリング画面のスクリーンショットを選択してください。';

  @override
  String get spaceManagementTitle => '共有と同期';

  @override
  String get spaceHomeHint => '共有メディア、視聴グループ、接続中のデバイスを管理します。';

  @override
  String get spaceFamilyWatching => '家族での視聴';

  @override
  String get spaceViewingGroups => '視聴グループ';

  @override
  String get spaceDevicesTitle => 'デバイス管理';

  @override
  String get spaceMediaConnections => 'メディアと接続';

  @override
  String get spaceSharedMedia => '共有コンテンツ';

  @override
  String get spaceConnections => 'リモートアクセス';

  @override
  String get spaceConnectionDetails => 'Relayの接続と診断';

  @override
  String get spaceSettingsTitle => 'スペースの設定';

  @override
  String get spaceSyncPreferences => '同期の詳細';

  @override
  String get spaceAccountRecovery => 'アカウント管理';

  @override
  String get spaceThisViewingGroup => 'このデバイスのグループ';

  @override
  String get spaceSearchResources => 'リソースを名前で検索';

  @override
  String get spaceShowMore => 'さらに表示';

  @override
  String get subtitleSize => '字幕のサイズ';

  @override
  String get subtitleDefaultLanguage => '字幕の既定の言語';

  @override
  String get asrOpenAiCompatible => 'OpenAI互換';

  @override
  String get errSelectSmbShare => '先にSMB共有を選択してください。';

  @override
  String get errConfigureSmbShare => '保存先のSMB共有を設定してください。';

  @override
  String get errTargetFolderIsFile => '保存先フォルダーの場所に同じ名前のファイルがすでに存在します。';

  @override
  String get errPartialDestinationChanged =>
      '保存先の転送途中のファイルが変更されました。もう一度転送してください。';

  @override
  String get errInvalidDestinationName => '保存先のファイル名が無効です。';

  @override
  String get errWriteFolderRelative => 'フォルダーは、ソースのルートからの相対パスで指定してください。';

  @override
  String get errTransferTooLarge => 'ファイルサイズが想定より大きくなっています。';

  @override
  String get errTransferIncomplete => 'ファイルの転送が完了しませんでした。';

  @override
  String get errDestinationNotDirectory => '保存先がフォルダーではありません。';

  @override
  String get errSourceNotWritable => '保存先のソースに書き込めません。';

  @override
  String get errTransferCancelled => '転送をキャンセルしました。';

  @override
  String get errTransferSameNameLimit => '同じ名前のファイルが多すぎます。';

  @override
  String get syncEventPause => '一時停止';

  @override
  String get syncEventComplete => '視聴完了';

  @override
  String get syncEventExit => 'プレーヤーを閉じました';

  @override
  String get syncEventSeekBefore => '再生位置の移動前';

  @override
  String get syncEventProgress => '再生位置を保存しました';

  @override
  String get syncEventStart => '再生を開始';

  @override
  String get syncEventBackground => 'アプリがバックグラウンドに移行しました';

  @override
  String get syncEventMarkWatched => '視聴済みに設定';

  @override
  String get syncEventMarkUnwatched => '未視聴に設定';

  @override
  String get syncEventClear => '再生位置を消去しました';

  @override
  String get syncEventRestoreBefore => '再生位置の復元前';

  @override
  String get syncEventRestore => '再生位置を復元しました';

  @override
  String get billingPaymentIssue =>
      '更新時の支払いに問題があります。サブスクリプションを登録した場所で支払い方法を更新してください。';

  @override
  String get billingConfirmed => 'サブスクリプションが更新されました。';

  @override
  String get billingMemberCount => 'スペースメンバー';

  @override
  String get billingRelayTraffic => 'Relay通信量';

  @override
  String billingRelayUsage(String used, String total) {
    return '$used / $total GB';
  }

  @override
  String billingRenewsOn(String date) {
    return '$dateに更新';
  }

  @override
  String billingAccessEnds(String date) {
    return '自動更新はオフです。$dateに利用期限が切れます。';
  }

  @override
  String get billingContactAdmin => 'プランを変更するには、スペースの管理者に連絡してください。';

  @override
  String get billingRelayContactAdmin =>
      'このスペースのRelay通信量を使い切りました。スペースの管理者に連絡するか、次の請求期間までお待ちください。';

  @override
  String get billingMemberLimit =>
      'このスペースはメンバー数の上限に達しました。このデバイスに既存のメンバーを選ぶか、プランを確認してください。';

  @override
  String get billingLocalPlayback => 'このプランはメンバーで共有します。ローカル再生はいつでも利用できます。';

  @override
  String get billingFamilyPlans => 'ファミリープラン';

  @override
  String get billingContinue => '続ける';

  @override
  String get billingConfirmPlan => 'プランを確認';

  @override
  String billingChannel(String channel) {
    return '支払い方法：$channel';
  }

  @override
  String get billingRenewalTerms =>
      '月額制で、自動的に更新されます。最終的な合計金額と更新日は、支払い画面で確認してください。';

  @override
  String get billingChangeTerms =>
      '支払い手続きの際に、最終的な請求額、日割り計算の有無、変更が有効になる日を確認してください。';

  @override
  String get billingCancelTerms =>
      '自動更新は、サブスクリプションを登録した場所でオフにしてください。有料プランは現在の請求期間の終わりまで利用でき、その後は無料プランの上限が適用されます。';

  @override
  String get billingManageTerms =>
      '更新の管理、支払い方法の変更、請求書の確認は、サブスクリプションを登録した場所で行ってください。';

  @override
  String get billingManageOnOtherDevice =>
      'プランの管理は、スマートフォンまたはパソコンのOpenPlayXで行ってください。';

  @override
  String get billingManageAppleTv =>
      'Apple TVで「設定」を開き、ご自分のアカウントに進んで「サブスクリプション」を選択してください。';

  @override
  String get billingTitle => 'サブスクリプション';

  @override
  String get billingLoginRequired => '購入する前に、スペースの設定でサインインしてアカウントを連携してください。';

  @override
  String get billingUnavailable => 'サブスクリプション情報を取得できません。しばらくしてからもう一度お試しください。';

  @override
  String get billingNotConfigured => 'サブスクリプションはまだ利用できません。';

  @override
  String get billingRefresh => '使用量を更新';

  @override
  String get billingRestore => '購入を復元';

  @override
  String get billingRestoreDone => 'サブスクリプションを復元しました。';

  @override
  String get billingRestoreNothing => '復元できる購入はありません。';

  @override
  String get billingManage => 'サブスクリプションを管理';

  @override
  String get billingBuy => '登録する';

  @override
  String get billingUsed => '使用済み';

  @override
  String get billingAvailable => '利用可能';

  @override
  String get billingReserved => '使用中のセッション用に確保';

  @override
  String get billingHeld => '使用量を照合中';

  @override
  String get billingExpiry => '現在の利用期間の終了';

  @override
  String billingNextPlan(String plan, String date) {
    return '$dateに$planへ変更';
  }

  @override
  String get billingScheduledPlan => '変更予定';

  @override
  String get billingMonthly => '毎月';

  @override
  String get billingProcessing => '購入の確定を待っています…';

  @override
  String get billingOriginalChannel => 'このサブスクリプションは、購入した場所で管理してください。';

  @override
  String get billingStoreUnavailable =>
      '現在このデバイスでは、ストアまたはサブスクリプション商品を利用できません。しばらくしてからもう一度お試しください。';

  @override
  String get billingPurchaseFailed =>
      '購入を確認できませんでした。更新するか購入を復元してから、もう一度お試しください。';

  @override
  String get billingPlanFree => '無料';

  @override
  String get billingPlanFamily6 => 'ファミリーベーシック';

  @override
  String get billingPlanFamily12 => 'ファミリープラス';

  @override
  String get billingPlanRelay30 => 'Relayライト';

  @override
  String get billingPlanRelay100 => 'Relayスタンダード';

  @override
  String get billingPlanRelay500 => 'Relayラージ';

  @override
  String get billingRestoreBeforeChange => 'このサブスクリプションを変更する前に購入を復元してください。';

  @override
  String get billingPurchaseInProgress =>
      'すでに購入手続きが進行中です。手続きを完了するか、しばらくしてからもう一度お試しください。';

  @override
  String get billingQuotaExhausted =>
      'このスペースのRelay通信量を使い切りました。プランをアップグレードするか、次の請求期間までお待ちください。';

  @override
  String get billingIntro => '家族での共有とリモート再生に合ったプランを選択してください。';

  @override
  String get billingCurrentPlan => '現在のプラン';

  @override
  String get billingNoSubscription => 'サブスクリプションは不要です';

  @override
  String get billingFreeDescription => 'サブスクリプションに登録しなくても利用できます。';

  @override
  String get billingChoosePlan => 'プランを選択';

  @override
  String get billingPricePending => '価格を確認できません';

  @override
  String billingMonthlyTraffic(String amount) {
    return '$amount GB / 月';
  }

  @override
  String billingMembers(int count) {
    return '家族$count人';
  }

  @override
  String billingSpeed(String amount) {
    return '最大 $amount MB/s';
  }

  @override
  String get usageTitle => '使用量';

  @override
  String usageAmount(String amount) {
    return '$amount GB';
  }

  @override
  String usageTotal(String amount) {
    return '今期の上限：$amount GB';
  }

  @override
  String usageUsed(String amount) {
    return '$amount GB使用済み';
  }

  @override
  String get usageExhausted => '使い切りました';

  @override
  String usageProgress(String used, String total) {
    return '$total GBのうち$used GBを使用しました。';
  }

  @override
  String usageRenews(String date) {
    return '$dateに利用枠が更新されます';
  }

  @override
  String usageEnds(String date) {
    return '現在の利用期間は$dateに終了';
  }

  @override
  String get usageViewPlans => 'プラン';

  @override
  String get usageScope =>
      'この利用枠を消費するのは、公式Relayを経由した転送のみです。ローカル接続と自分で構築したRelayは対象外です。';

  @override
  String get usageNotEnabled => '使用量の計測はまだ利用できません。有効になると、ここに残りの利用枠が表示されます。';

  @override
  String get plAudioCdRequired =>
      'CDAファイルはオーディオCDのトラックを指すだけのファイルです。元のディスクを挿入し、Windowsの光学ドライブからトラックを開いてください。';

  @override
  String get plProtectedAudioUnsupported =>
      'この音声は暗号化されています。保護されたAudible/AAXの再生には対応していません。利用が許可された、暗号化されていない音声ファイルを選んでください。';

  @override
  String get tvSettingsDescription =>
      '再生、字幕、外観、共有を設定します。\n各設定を開くと、さらに詳しいオプションを変更できます。';

  @override
  String get videoCacheTitle => '動画キャッシュ';

  @override
  String get videoCacheDescription =>
      '動画のインデックス、最近再生した動画、先読みした部分をこのデバイスに保存します。アプリを終了または再起動しても保持されます。';

  @override
  String get videoCacheSize => 'キャッシュの上限';

  @override
  String get videoCacheLimitDescription =>
      '容量の上限に達すると、長期間使われていない動画データから自動的に削除されます。';

  @override
  String get videoCacheUsed => 'キャッシュ済みデータ';

  @override
  String get videoCacheClear => '動画キャッシュを消去';

  @override
  String get videoCacheClearTitle => '動画キャッシュを消去しますか？';

  @override
  String get videoCacheClearDescription =>
      'キャッシュされたインデックスと動画の一部を消去します。元の動画と再生履歴は保持されます。再生中の動画は一時的に読み込み直すことがあります。';

  @override
  String get videoCacheCleared => '動画キャッシュを消去しました。';

  @override
  String get videoCacheClearFailed => '動画キャッシュを消去できませんでした。もう一度お試しください。';

  @override
  String get videoCacheDisabled => 'オフ';

  @override
  String get videoCacheUnavailable => '利用できません';

  @override
  String get videoCacheAuto => '自動（推奨）';

  @override
  String get videoCacheAutoDescription =>
      'デバイスの空き容量に合わせて調整します。上限に達すると、長期間使われていない動画データから自動的に削除されます。';

  @override
  String get videoCacheFree => 'デバイスの空き容量';

  @override
  String get videoCacheActiveLimit => '現在有効な上限';

  @override
  String get videoCacheLowSpace => 'デバイスの空き容量が少ないため、キャッシュを自動的に縮小しました。';

  @override
  String get videoCachePaused => 'デバイスの空き容量が少ないため、キャッシュを一時停止しています。再生には影響しません。';

  @override
  String get plInfoDynamicRange => '元のダイナミックレンジ';

  @override
  String get plInfoVideoOutput => 'ディスプレイ出力';

  @override
  String get plInfoRenderer => 'ビデオレンダラー';

  @override
  String aiViewOn(String platform) {
    return '$platform で見る';
  }

  @override
  String aiViewOnPhone(String platform) {
    return 'スマートフォンで $platform を開いて見る';
  }

  @override
  String aiViews(String count) {
    return '$count回視聴';
  }

  @override
  String get aiInLibrary => 'ライブラリにあります';

  @override
  String get aiJustOpened => 'さきほど開きました';

  @override
  String get aiDownload => 'ダウンロード';

  @override
  String aiDownloadFrom(String platform) {
    return '$platform の動画';
  }

  @override
  String get aiDownloadQuality => '画質';

  @override
  String get aiDownloadRecommended => 'おすすめ。ほとんどの画面に合います';

  @override
  String get aiDownloadSharper => 'より鮮明ですが、ファイルが大きくなります';

  @override
  String get aiDownloadSmall => 'ファイルが小さめ';

  @override
  String get aiDownloadSmallest => 'ファイルが最小';

  @override
  String get aiDownloadNoRoom => 'ダウンロードサービスに入りきりません';

  @override
  String get aiDownloadSubtitles => '字幕';

  @override
  String get aiDownloadNoSubtitles => 'なし';

  @override
  String get aiDownloadSaveTo => '保存先';

  @override
  String aiDownloadInSource(String source) {
    return 'ソース「$source」';
  }

  @override
  String get aiDownloadServiceDecides => 'ダウンロードサービスが決めます';

  @override
  String get aiDownloadAfterwards => 'ダウンロード後';

  @override
  String get aiDownloadPlaysAfterwards => 'ここで再生できます';

  @override
  String get aiDownloadPlaysIfReachable => 'ファイルにアクセスできれば再生できます';

  @override
  String get aiDownloadNote => 'ダウンロードと保存はダウンロードサービス側で行われ、このデバイスの容量は使いません。';

  @override
  String get aiDownloadStart => 'サービスでダウンロード';

  @override
  String aiDownloadStartSize(String size) {
    return 'サービスでダウンロード · 約 $size';
  }

  @override
  String get aiDownloadTv => 'サービスでダウンロードしてテレビで見る';

  @override
  String aiDownloadRequest(String title) {
    return '「$title」をダウンロード';
  }

  @override
  String aiDownloadRequestQuality(String title, String quality) {
    return '「$title」を $quality でダウンロード';
  }

  @override
  String get aiDownloadHandedOver => 'ダウンロードサービスに依頼しました。';

  @override
  String get aiDownloadQueued => 'ダウンロードサービスで順番待ち中';

  @override
  String get aiDownloadRunning => 'サービスがダウンロード中';

  @override
  String aiDownloadRunningPercent(String percent) {
    return 'サービスがダウンロード中 $percent';
  }

  @override
  String get aiDownloadFinishing => 'まもなく完了します。ファイルを整えています';

  @override
  String aiDownloadSince(String time) {
    return '$time に開始';
  }

  @override
  String get aiDownloadKeepsGoing => 'アプリを閉じても、ダウンロードはサービス側で続きます。';

  @override
  String get aiDownloadCancel => 'ダウンロードを中止';

  @override
  String get aiDownloadCannotCancel => '停止するには、ダウンロードサービス側で操作してください。';

  @override
  String get aiDownloadUnreachable => 'ダウンロードサービスに接続できません。まもなく自動で再試行します。';

  @override
  String get aiDownloadSearching => 'ダウンロード完了。ファイルを探しています';

  @override
  String get aiDownloadReady => '再生できます';

  @override
  String get aiDownloadMissing => 'ダウンロード完了。まだ再生できません';

  @override
  String get aiDownloadMissingHelp =>
      'ファイルはダウンロードサービス側にあり、接続済みのソースには見つかりませんでした。保存先のフォルダをソースに追加すると、ここで再生できます。';

  @override
  String get aiDownloadMissingTvHelp =>
      'ファイルはダウンロードサービス側にあり、接続済みのソースには見つかりませんでした。スマートフォンまたはパソコンの OpenPlayX で、保存先のフォルダをソースに追加してください。';

  @override
  String get aiDownloadAddSource => 'ソースを追加';

  @override
  String get aiDownloadSearchAgain => 'もう一度探す';

  @override
  String get aiDownloadFailed => 'ダウンロードできませんでした';

  @override
  String aiDownloadFailedHelp(String platform) {
    return 'ダウンロードサービスが $platform から動画を取得できませんでした。時間をおいてもう一度お試しください。';
  }

  @override
  String get aiDownloadNoSpace => 'ダウンロードサービスの空き容量が足りません';

  @override
  String get aiDownloadNoSpaceHelp => '画質を下げるか、サービス側の空き容量を増やしてください。';

  @override
  String aiDownloadUseQuality(String quality, String size) {
    return '$quality にする · 約 $size';
  }

  @override
  String get aiDownloadOtherQuality => '画質を変更';

  @override
  String get aiDownloadCancelled => '中止しました';

  @override
  String get aiDownloadCancelledHelp => 'ダウンロードサービスが停止しました。';

  @override
  String get aiDownloadInterrupted => '中断されました';

  @override
  String get aiDownloadInterruptedHelp =>
      'ダウンロードサービスが再起動したか、このタスクを削除しました。もう一度ダウンロードしてください。';

  @override
  String get aiDownloadAgain => 'もう一度ダウンロード';

  @override
  String get aiDownloadLive => 'ダウンロードサービスはライブ配信をダウンロードできません。';

  @override
  String get aiDownloadPlaylist => 'これは再生リストです。動画を 1 本選んでください。';

  @override
  String get aiDownloadTooLong => '動画が長すぎて、ダウンロードサービスの上限を超えています。';

  @override
  String get aiDownloadTooLarge => 'ファイルが大きすぎて、ダウンロードサービスの上限を超えています。';

  @override
  String get aiDownloadUnsupported => 'ダウンロードサービスはこの動画に対応していません。';

  @override
  String get aiDownloadBusy => 'ダウンロードサービスのタスクがいっぱいです。どれかが完了してからお試しください。';

  @override
  String get aiDownloadServiceGone => 'このダウンロードサービスは接続されていません。';

  @override
  String get aiDownloadNoService => '利用できるダウンロードサービスがありません';

  @override
  String get aiDownloadNoServiceHelp => '接続すると、動画をリモートでダウンロードできます。';

  @override
  String get aiDownloadNoServiceTvHelp =>
      'スマートフォンまたはパソコンの OpenPlayX で接続すると、ダウンロードした動画をテレビで見られます。';

  @override
  String get aiDownloadConnect => '接続する';

  @override
  String get aiDownloadNeedsAuth => 'ダウンロードサービスの認証が必要です';

  @override
  String get aiDownloadNeedsAuthHelp => '認証してから、もう一度ダウンロードしてください。';

  @override
  String get aiDownloadAuthorize => '認証する';

  @override
  String get aiDownloadServiceOffline => 'ダウンロードサービスに接続できません';

  @override
  String get aiDownloadServiceOfflineHelp =>
      '電源が切れているか、このデバイスが同じネットワークにない可能性があります。';

  @override
  String get aiDownloadTasks => 'リモートダウンロード';

  @override
  String get aiDownloadTasksEmpty => 'リモートダウンロードはまだありません';

  @override
  String get aiDownloadTasksActive => '進行中';

  @override
  String get aiDownloadTasksEnded => '終了';

  @override
  String get aiResultPages => '情報源';

  @override
  String get aiResultFiles => 'ソース内のファイル';

  @override
  String get aiResultVideos => 'ネット上の動画';

  @override
  String aiSourceNoAnswer(String source) {
    return '「$source」が応答しないため、一部の結果が表示されていない可能性があります。';
  }

  @override
  String get aiRetrySource => 'このソースを再試行';

  @override
  String get aiWebQuotaReached => '今日のウェブ検索の回数を使い切りました。明日また検索できます。';

  @override
  String get aiTryAnother => '別の言い方で試してください：';

  @override
  String get aiSuggestWeb => 'ネットでオープンソースの短編映画を探して';

  @override
  String aiVersionProgress(int position, int duration) {
    return '$duration 分中 $position 分まで視聴';
  }

  @override
  String aiToolCallsSummary(int count) {
    return 'ツール呼び出し · $count';
  }

  @override
  String get aiReasoningDetails => '推論の過程';

  @override
  String get deviceEnrollmentTitle => 'このデバイスを設定';

  @override
  String deviceEnrollmentCount(int used, int limit) {
    return 'デバイス：$used/$limit';
  }

  @override
  String get deviceEnrollmentFull =>
      'デバイス数の上限に達しました。サインアウトさせて、このデバイスと置き換えるデバイスを選択してください。';

  @override
  String get deviceEnrollmentAvailable => 'このデバイスでそのまま続けるか、置き換える古いデバイスを選択できます。';

  @override
  String get deviceEnrollmentReplace => '選択したデバイスを置き換えて続ける';

  @override
  String get deviceEnrollmentContinue => 'このデバイスで続ける';

  @override
  String get deviceEnrollmentConfirm =>
      '選択したデバイスはサインアウトされ、アクセスできなくなります。視聴履歴は残り、このデバイスがその視聴グループを引き継ぎます。';

  @override
  String get deviceEnrollmentAuthRequired =>
      'デバイスを管理するには、スペースの管理者アカウントで再度サインインしてください。';

  @override
  String get deviceEnrollmentRefresh => 'デバイス一覧を更新';

  @override
  String get spaceAutomaticSync => '自動同期はオンです';

  @override
  String get spaceAutomaticSyncHint => '変更はバックグラウンドで自動的に同期されます。';

  @override
  String get spaceSyncWaiting => '同期待ち';

  @override
  String get spaceSyncWorking => '同期中';

  @override
  String get pairingDeviceHeading => '一緒に視聴するデバイスを追加';

  @override
  String get pairingDevicePrepare =>
      '新しいデバイスで「既存のスペースに参加」を選択し、QRコードを画面に表示したままにしてください。';

  @override
  String get pairingDeviceReview =>
      'デバイス名を確認し、視聴グループを選択してください。確定するまで、デバイスはスペースに参加しません。';

  @override
  String get pairingConnectorHeading => 'メディアサービスを接続';

  @override
  String get pairingConnectorPrepare =>
      'Connectorの管理ページで「設定」→「スペースに接続」→「ペアリングコードを作成」を開き、コードを画面に表示したままにしてください。';

  @override
  String get pairingConnectorReview =>
      '確定する前にConnector名を確認してください。確定すると、公開されているメディアサービスをこのスペースで利用できるようになります。';

  @override
  String get pairingPrepare => 'もう一方のデバイスで準備';

  @override
  String get pairingConfirm => '内容を確認してから確定';

  @override
  String get pairingManual => '代わりにペアリングコードを入力';

  @override
  String get pairingCodeHint =>
      'もう一方のデバイスに表示された10文字のコードを入力するか、ペアリング用のリンクを貼り付けてください。有効期限はもう一方のデバイスに表示されます。期限が切れたら、そのデバイスで新しいコードを作成してください。';

  @override
  String get pairingReview => '次へ：詳細を確認';

  @override
  String get pairingScanHint =>
      'もう一方のデバイスに表示されたQRコードをスキャンしてください。追加する前に詳細を確認できます。';

  @override
  String get billingPrivacyPolicy => 'プライバシーポリシー';

  @override
  String get billingTermsOfUse => '利用規約';

  @override
  String get accountDeleteTitle => 'アカウントを削除';

  @override
  String get accountDeleteDescription => 'アカウントを完全に削除し、すべてのデバイスからサインアウトします。';

  @override
  String get accountDeleteConfirmBody =>
      'OpenPlayXアカウントは完全に削除され、すべてのデバイスでサインアウトされます。利用中のサブスクリプションは、App Store、Google Play、または購入したウェブサイトで別途解約してください。';

  @override
  String get accountDeleteConfirmAction => '完全に削除';

  @override
  String get accountDeleteSignInAgain =>
      'アカウント保護のため、このアカウントにもう一度ログインしてください。ログイン後すぐに削除されます。';

  @override
  String get spacePasswordTitle => 'スペースのパスワード';

  @override
  String get spacePasswordSetup => 'スペースのパスワードを設定';

  @override
  String get spacePasswordUnlock => 'スペースのロックを解除';

  @override
  String get spacePasswordChange => 'スペースのパスワードを変更';

  @override
  String get spacePasswordHint =>
      '任意です。12文字以上で設定すると、新しいデバイスで、対応する保存済みのサービス認証情報のロックを解除できます。スペースのパスワードがサーバーに送信されることはありません。';

  @override
  String get spacePasswordUnlockHint =>
      'スペースのパスワードを一度入力すると、このデバイスで保存済みのサービスパスワードを使えるようになります。';

  @override
  String get spacePasswordConfirm => 'スペースのパスワードを確認';

  @override
  String get spacePasswordPrevious => '現在のスペースのパスワード';

  @override
  String get spacePasswordInvalid =>
      'パスワードが正しくないか、暗号化されたバックアップが変更されています。もう一度お試しください。';

  @override
  String get spacePasswordLength => '12文字以上、UTF-8で1,024バイト以内にしてください。';

  @override
  String get spacePasswordMismatch => 'パスワードが一致しません。';

  @override
  String get spacePasswordForgot => 'スペースのパスワードを忘れた場合';

  @override
  String get spacePasswordReset => 'スペースのパスワードをリセット';

  @override
  String get spacePasswordResetWarning =>
      'リセットすると、暗号化キーが新しいものに置き換わります。保存済みの暗号化されたサービス認証情報は再入力が必要になりますが、ライブラリと視聴履歴は残ります。続けるには、連携済みのメールアカウントにもう一度サインインしてください。';

  @override
  String get spacePasswordLegacyMissing =>
      'このデバイスには既存の暗号化キーがありません。既存のデバイスから取得するか、連携済みのメールアカウントでリセットして、サービスの認証情報を入力し直してください。';

  @override
  String get spacePasswordFailed =>
      '接続を確認して、もう一度お試しください。別のデバイスでパスワードが変更された場合は、このページを開き直してください。';

  @override
  String get spacePasswordRemember =>
      'このパスワードを忘れないようにしてください。別の復旧キーはありません。どのデバイスでもスペースのロックを解除できない場合は、連携済みのメールアカウントでリセットできますが、保存済みのサービス認証情報は再入力が必要です。';

  @override
  String get spacePasswordSpaceId => 'スペースID';

  @override
  String get spacePasswordRecoverHint =>
      'メールアドレスを連携済みの場合は、そのアドレスでサインインしてください。それ以外の場合は、スペースIDとスペースのパスワードを入力してください。スペースIDはスペースの設定で確認できます。';

  @override
  String get spacePasswordLegacyRecovery => '旧形式の復旧キー';

  @override
  String get spacePasswordSkip => '今はしない';

  @override
  String get spacePasswordSkipHint =>
      '新しいデバイスでは、サービスごとにパスワードまたはトークンの入力が必要です。このデバイスには保存しておけます。';

  @override
  String get extLocalToken => 'このデバイスのトークン';

  @override
  String get extLocalTokenHint =>
      'このトークンはこのデバイスにのみ保存されます。スペースのパスワードがなくてもサービスを使用できます。';

  @override
  String get spacePasswordAnonymousSkipHint =>
      'メールアドレスの連携もスペースのパスワードもない場合、参加済みのデバイスをすべて失うと、このスペースは復元できません。メールアドレスは、後でスペースの設定から連携できます。';

  @override
  String get sourceAuthentication => '認証';

  @override
  String get sourceAccountAndPassword => 'ユーザー名とパスワード';

  @override
  String sourceReuseSignInTitle(String host) {
    return '保存済みのサインインで$hostに接続しますか？';
  }

  @override
  String get sourceReuseSignInHelp =>
      'アドレスが別のホストに変わったか、接続方法が変わりました。ご自身のサーバーであれば、現在のサインインをそのまま使えます。確信がない場合は、パスワードを入力し直してください。';

  @override
  String get sourceReuseSignInUse => 'サインインをそのまま使う';

  @override
  String get sourceReuseSignInAgain => 'パスワードを入力';

  @override
  String get errPasswordForNewAddress =>
      'このアドレスで使える保存済みのサインインがありません。パスワードを入力してから接続してください。';

  @override
  String get sourceGuestAccess => 'ゲストアクセス';

  @override
  String get sourceAddressDnsFailed =>
      'ホスト名を解決できませんでした。入力を確認するか、サーバーの IP アドレスを指定してください。';

  @override
  String get sourceAddressProtocolMismatch =>
      'このアドレスは選択したソースの種類に対応する応答を返しませんでした。アドレスとポートを確認してください。';

  @override
  String get sourceSftpFingerprint => 'SSH ホスト鍵のフィンガープリント（任意）';

  @override
  String get sourceSftpFingerprintInvalid =>
      'OpenSSH 形式の SHA256 ホスト鍵フィンガープリントを入力してください。';

  @override
  String get sourceSftpFingerprintMismatch =>
      'SSH ホスト鍵が設定済みのフィンガープリントと一致しません。サーバーの身元を確認してください。';

  @override
  String get flowNext => '続ける';

  @override
  String get flowDetails => '詳しく見る';

  @override
  String get flowEmailTitle => 'メールアドレスを入力';

  @override
  String get flowEmailHint => '確認コードをメールで送信します。';

  @override
  String get flowCodeTitle => 'メールを確認してください';

  @override
  String get flowAccountTitle => 'サインイン用パスワードを設定';

  @override
  String get flowAccountHint => 'アカウントへのサインインに使います。12文字以上を入力してください。';

  @override
  String get flowSyncTitle => 'サービスのパスワードを同期しますか？';

  @override
  String get flowSyncHint =>
      '新しいデバイスでこのスペースを復元し、保存済みのサービス認証情報のロックを解除するために使います。メールアカウントのサインイン用パスワードとは別のものです。';

  @override
  String get flowEnableSync => 'パスワードの同期を有効にする';

  @override
  String get flowNewTitle => 'スペースのパスワードを設定';

  @override
  String get flowNewHint =>
      '12文字以上で設定してください。新しいデバイスでスペースを復元するときに使います。メールアカウントのサインイン用パスワードとは別のものです。';

  @override
  String get flowConfirmTitle => 'もう一度入力';

  @override
  String get flowConfirmHint => '新しいスペースのパスワードをもう一度入力してください。';

  @override
  String get flowUnlockTitle => '保存済みのサービスパスワードのロックを解除';

  @override
  String get flowUnlockHint => 'このデバイスでのロック解除は一度だけで済みます。';

  @override
  String get flowCurrentTitle => '現在のスペースのパスワードを入力';

  @override
  String get flowCurrentHint => '確認後、新しいパスワードを設定します。';

  @override
  String get flowResetTitle => 'パスワードの同期をやり直しますか？';

  @override
  String get flowResetHint => 'サービスのパスワードを入力し直す必要があります。ライブラリと視聴履歴は残ります。';

  @override
  String get flowResetContinue => 'アカウントの確認に進む';

  @override
  String get flowResetVerify => 'メールアカウントを確認';

  @override
  String get flowResetVerifyHint => 'アカウントのサインイン用パスワードを入力してください。';

  @override
  String get flowSpaceIdTitle => 'スペースIDを入力';

  @override
  String get flowSpaceIdHint => '元のデバイスの「スペースの設定」で確認できます。';

  @override
  String get flowPasswordSaved => 'パスワードの同期を有効にしました';

  @override
  String get flowPasswordChanged => 'スペースのパスワードを変更しました';

  @override
  String get flowPasswordReset => 'スペースのパスワードをリセットしました';

  @override
  String get flowPasswordUnlocked => 'このデバイスのロックを解除しました';

  @override
  String get flowAnonymousWarning =>
      'パスワードの設定をスキップする場合は、参加済みのデバイスを1台は残してください。メールアドレスもパスワードもない場合、すべてのデバイスを失うとこのスペースは復元できません。';

  @override
  String get flowNotNow => '今はしない';

  @override
  String flowStep(int current, int total) {
    return 'ステップ $current / $total';
  }

  @override
  String get flowSyncOff => 'パスワードの同期はオフ';

  @override
  String get flowSyncOn => 'パスワードの同期はオン';

  @override
  String get flowDeviceLocked => 'このデバイスでロックを解除';

  @override
  String get spaceHomeIdentity => 'マイスペース';

  @override
  String get spaceHomeDaily => 'デバイスで使う';

  @override
  String get spaceHomeManage => 'スペースを管理';

  @override
  String get spaceHomeDevicesHint => 'このスペースのデバイスを確認';

  @override
  String get spaceHomeMediaHint => '共有するメディアソースを選択し、共有メディアを見る';

  @override
  String get spaceHomeRemoteHint => '自宅のConnector、共有サービス、Relayの使用量を管理';

  @override
  String get spaceHomeAccountHint => 'メールアドレスとサインインを管理';

  @override
  String get spaceRemotePurpose => '外出先から自宅のサービスにアクセス';

  @override
  String get spaceRemoteHint => '自宅のConnectorを連携すると、公開されたサービスを利用できます。';

  @override
  String get spaceConnectorMeaning => 'Connectorはご自宅のサービスに接続します';

  @override
  String get spaceConnectorMeaningHint => 'NASなど自宅のサービスをこのスペースに接続します。';

  @override
  String get spaceRelayMeaning => 'Relayは外出先からの接続経路を提供します';

  @override
  String get spaceRelayMeaningHint =>
      'アプリとConnectorの間の接続を中継します。ノードは自動的に選択されます。';

  @override
  String get spaceRemoteEmpty => '自宅のデバイスはまだ接続されていません';

  @override
  String get spaceRemoteEmptyHint =>
      '以下の手順に従って、自宅のパソコンまたはNASにConnectorをインストールし、連携してください。';

  @override
  String get spaceDiagramPhone => 'スマートフォン';

  @override
  String get spaceDiagramForward => 'リモート転送';

  @override
  String get spaceDiagramHome => '自宅';

  @override
  String get spaceDiagramConnect => 'サービスに接続';

  @override
  String get spaceDiagramServices => '自宅のサービス';

  @override
  String get spaceDiagramAutomatic => 'Relayノードは自動的に選択されます';

  @override
  String get spaceDiagramAccessible =>
      'リモートアクセス：スマートフォンのアプリがRelayを経由して自宅のConnectorに接続し、ファイルへのアクセスやダウンロードサービスの利用ができます。Relayノードは自動的に選択されます。';

  @override
  String get spaceDiagramExamples => 'ファイル / メディア / ダウンロード';

  @override
  String get spaceConnectorDownload => 'Connectorをダウンロードしてインストール';

  @override
  String get spaceConnectorDownloadStep => '1. Connectorをダウンロードしてインストール';

  @override
  String get spaceConnectorBindStep => '2. このスペースに連携';

  @override
  String get spaceConnectorDownloadFailed => 'ダウンロードページを開けませんでした。もう一度お試しください。';

  @override
  String get spaceConnectorAdd => 'Connectorを追加';

  @override
  String get spaceAddDeviceHint => '新しいデバイスに表示されているQRコードをスキャンしてください。';

  @override
  String get spaceReviewDevice => 'デバイスを確認';

  @override
  String get spaceDeviceGroupQuestion => 'このデバイスはどのグループを使いますか？';

  @override
  String get spaceDeviceNewGroup => '視聴グループを作成';

  @override
  String get spaceDeviceConfirm => '確認してデバイスを追加';

  @override
  String get spaceDeviceApproved => 'デバイスを承認しました。自動的に参加します。';

  @override
  String get syncSpaceJoining => '承認されました。このデバイスを設定しています…';

  @override
  String get spacePairingUnavailable =>
      'このリクエストは無効になりました。新しいデバイスで新しいコードを取得してください。';

  @override
  String get spacePairingKeyMismatch =>
      'QRコードとリクエストが一致しません。新しいデバイスで新しいコードを取得してください。';

  @override
  String get spaceRemoteStatusUnavailable => 'Connectorの状態を取得できませんでした';

  @override
  String get spaceRemoteNoPublishedServices => '有効なサービスはありません';

  @override
  String get spaceRemoteServicesPublished => '自宅のサービスを公開済み';

  @override
  String get spaceRemotePublishedHint =>
      '別のネットワークから公開済みのサービスを試して、リモートアクセスを確認してください。';

  @override
  String get spaceRemoteSetupTitle => 'Connectorを設定';

  @override
  String get spaceRemoteInstallStepHint =>
      '自宅で常に電源が入っているデバイスにConnectorをインストールして起動してください。';

  @override
  String get spaceRemoteBindStepHint =>
      'Connectorに表示されたQRコードをスキャンするか、ペアリングコードを入力してください。';

  @override
  String get spaceRemotePublishStep => '3. サービスを公開';

  @override
  String get spaceRemotePublishStepHint =>
      'Connectorの管理画面で、共有したいサービスを追加して有効にしてください。その後、このページを更新してください。';

  @override
  String get spaceRemoteHowItWorks => 'リモートアクセスの仕組み';

  @override
  String get spaceRemoteMediaAccess => 'メディアへのアクセス';

  @override
  String get spaceRemoteMediaAccessHint =>
      '通常どおりライブラリから再生できます。直接接続できる場合は直接接続し、公開済みのソースには必要に応じてRelayを使用します。';

  @override
  String get spaceRemoteServiceAccess => 'API / MCPへのアクセス';

  @override
  String get spaceRemoteServiceAccessHint =>
      '「設定」→「プラグイン」→「MCP拡張機能」で公開済みのMCPサービスを開き、接続を確認します。';

  @override
  String get spaceRemoteOtherServices => 'その他の公開済みサービス';

  @override
  String get spaceRemoteConnectorStatus => 'Connectorの状態';

  @override
  String get spaceRemoteNoRelayReport => 'Relay接続の報告はまだありません。';

  @override
  String spaceRemoteLastRelayReport(String time) {
    return '前回のRelay報告：$time';
  }

  @override
  String get diagTitle => '診断';

  @override
  String get diagHealth => 'システムの状態';

  @override
  String get diagChecking => '確認中…';

  @override
  String diagIssues(int count) {
    return '対応が必要な項目：$count件';
  }

  @override
  String get diagNoIssues => '確認済みの項目に問題はありません';

  @override
  String get diagNoVerifiedIssues => '確認結果を待っています';

  @override
  String diagLastChecked(String time) {
    return '確認日時：$time';
  }

  @override
  String diagLastSync(String time) {
    return '前回の同期試行：$time';
  }

  @override
  String get diagPlaybackIssue => '再生とアクセス';

  @override
  String get diagSources => 'メディアソース';

  @override
  String get diagSync => 'スペースの同期';

  @override
  String get diagPlayerStorage => 'プレーヤーとストレージ';

  @override
  String get diagExternal => 'AIと外部サービス';

  @override
  String get diagHealthy => '正常';

  @override
  String get diagAttention => '対応が必要';

  @override
  String get diagUnavailable => '利用不可';

  @override
  String get diagUnconfigured => '未設定';

  @override
  String get diagUnknown => '不明';

  @override
  String get diagRecorded => 'このデバイスで取得できる最新の状態に基づいています。';

  @override
  String get diagUnchecked => '最新の状態は確認されていません。';

  @override
  String get diagTimeout => '確認がタイムアウトしました。もう一度試すか、接続設定を確認してください。';

  @override
  String get diagCheckFailed => '原因を特定できませんでした。';

  @override
  String get diagAccessDenied => 'アクセスが拒否されました。ソースの権限を確認するか、もう一度サインインしてください。';

  @override
  String get diagFileMissing => '指定されたメディアが見つかりませんでした。';

  @override
  String get diagNoRoute => '要求された接続ルートを利用できません。';

  @override
  String get diagSyncPending => 'このデバイスに同期待ちの変更があります。';

  @override
  String get diagSyncFailed => '前回の同期で問題が報告されました。';

  @override
  String get diagSpaceKey => '保護されたデータを同期するには、このデバイスでスペースのロックを解除してください。';

  @override
  String get diagProfile => 'Relayのプロファイルを読み込めなかったか、有効期限が切れています。';

  @override
  String get diagRelayConfigured => 'Relayルートは設定済みです。現在接続できるかどうかはまだ確認されていません。';

  @override
  String get diagPaymentIssue => 'サブスクリプションの支払いに問題が報告されました。';

  @override
  String get diagLowDisk => 'デバイスの空き容量が少なくなっています。';

  @override
  String get diagUnknownDisk => '再生に対応しています。このデバイスでは空き容量を確認できません。';

  @override
  String get diagUnsupportedPlayer => 'このデバイスで利用できる再生エンジンがありません。';

  @override
  String get diagFolderReachable => '現在のアクセス権でソースのフォルダーを一覧表示できました。';

  @override
  String diagConfiguredCount(int count) {
    return '設定済み：$count件';
  }

  @override
  String diagPending(int count) {
    return '同期待ちの変更：$count件';
  }

  @override
  String diagDisk(String amount) {
    return 'このデバイスの空き容量：$amount GB';
  }

  @override
  String diagQuota(String amount) {
    return 'Relayの残り利用枠：$amount GB';
  }

  @override
  String get diagSourceHint =>
      'フォルダーの確認は、対応する直接接続のソースで利用できます。リモートとクラウドのソースには、最後に記録された状態が表示されます。';

  @override
  String get diagCheckFolder => '確認';

  @override
  String get diagRetrySync => '同期を再試行';

  @override
  String get diagOpenSettings => '関連する設定を開く';

  @override
  String get diagTechnical => '技術的な詳細';

  @override
  String get diagReport => 'レポートとフィードバック';

  @override
  String get diagReportHint => '診断レポートをプレビュー、コピー、または添付します。';

  @override
  String get diagReportPreview => 'レポートをプレビュー';

  @override
  String get diagPrivacy =>
      'レポートには確認結果と時刻が含まれます。ソース名、パス、アドレス、認証情報、メディアの内容は含まれません。';

  @override
  String get diagEnvironment => 'アプリとOSのバージョンを含める';

  @override
  String get diagSaveReport => 'JSONレポートを保存';

  @override
  String get diagExportFailed => 'レポートを書き出せませんでした。もう一度お試しください。';

  @override
  String get diagFeedbackPrivacy =>
      '「送信」を選択すると、メッセージと選択したレポートがOpenPlayXに送信されます。メッセージに個人情報を書かないでください。';

  @override
  String get diagReproSteps => '再現手順（任意）';

  @override
  String get diagAttach => '診断レポートを添付';

  @override
  String diagLastObserved(String time) {
    return '前回のRelay報告：$time';
  }

  @override
  String get diagConnectorReported =>
      'ConnectorがRelayノードを報告しました。実際に接続できるかはまだ確認していません。';

  @override
  String get diagRecheckMedia => 'このメディアをもう一度確認';

  @override
  String get diagRetryPlayback => '戻って再生をやり直す';

  @override
  String get diagMediaAccess => 'ファイルへのアクセス';

  @override
  String get diagDirectPath => '直接接続の経路';

  @override
  String get diagRelayPath => 'Relay経由の経路';

  @override
  String get diagDecoder => 'デコード';

  @override
  String get diagFileReachable => 'ソースにこの項目が表示されたか、デバイスでローカルファイルを開けました。';

  @override
  String get diagDirectReachable => '直接接続のエンドポイントが応答し、ペアリング済みの識別情報と一致しました。';

  @override
  String get diagDirectUnavailable => 'このデバイスから直接接続のエンドポイントを確認できませんでした。';

  @override
  String get diagRelayEntryReachable =>
      'Relayの入口はTLSの確認に成功しました。メディアにアクセスできるかはまだ確認が必要です。';

  @override
  String get diagRelayEntryUnavailable => 'Relayの入口に接続できないか、確認できませんでした。';

  @override
  String get diagConnectorRecent => 'Connectorは最近、Relayノードを報告しました。';

  @override
  String get diagConnectorStale =>
      'しばらくRelayノードを報告していないConnectorがあります。再生に影響がある場合は、サーバーを確認してください。';

  @override
  String get diagSyncConflict => '設定の変更が別の変更と競合しています。スペースの同期で確認してください。';

  @override
  String get diagCodecUnverified => 'コーデックの互換性は、プレーヤーでメディアを開かないと確認できません。';

  @override
  String get diagCompatibilityTried => 'プレーヤーは2つ目のデコードエンジンもすでに試しました。';

  @override
  String get diagProtectedMedia => 'このメディアはオーディオディスクが必要か、対応していないコピー保護が使われています。';

  @override
  String get diagExternalVerified => 'モデル一覧またはツール一覧で、設定した機能を確認しました。';

  @override
  String get diagExternalIncompatible =>
      'サービスは応答しましたが、モデル一覧またはツール一覧が設定と一致しませんでした。';

  @override
  String get diagNetworkUnavailable => '現在の接続ではソースにアクセスできませんでした。';

  @override
  String get diagCodecs => '検出されたコーデック';

  @override
  String get diagCodecIdentified =>
      'ファイルのメタデータからこれらのコーデックを検出しました。実際にデコードできるかは、再生エンジンでの確認が必要です。';

  @override
  String get remotePlatformForgotPassword => 'パスワードをお忘れですか？';

  @override
  String get remotePlatformForgotPasswordHelp =>
      'アプリ内でのパスワードのリセットはまだ利用できません。GoogleまたはAppleを連携済みの場合は、そのアカウントでサインインしてください。スペースを復元するには、別のデバイスから参加するか、スペースのパスワードまたは復旧キーを使うこともできます。';

  @override
  String get remotePlatformEmailAlreadyRegistered =>
      'このメールアドレスはすでに登録されています。そのままサインインに切り替えられます。';

  @override
  String get remotePlatformSwitchToLogin => 'サインインに切り替える';

  @override
  String get syncFailureUnavailable =>
      '現在、同期サービスに接続できません。ネットワークを確認して、もう一度お試しください。キャッシュされたデータはこのデバイスに保持されています。';

  @override
  String get syncFailureNetwork =>
      '同期中にネットワーク接続が失われました。ネットワークを確認して、もう一度お試しください。';

  @override
  String get syncFailureStorageFull =>
      'このスペースの保存容量がいっぱいのため、新しい変更を同期できません。変更はこのデバイスに保存され、容量が空くと自動的に同期されます。';

  @override
  String get syncFailureAuth =>
      '同期セッションの有効期限が切れたか、確認が必要です。サインインするか、このデバイスをもう一度確認してください。';

  @override
  String get syncContinueLocal => 'ローカルまたはキャッシュ済みのメディアで続ける';

  @override
  String get spaceNotJoinedStatus => 'スペースに未参加';

  @override
  String get pairingApproveAdminRequired =>
      'デバイスを追加できるのはスペースの管理者のみです。管理者のデバイスで承認するか、スペースの管理者に依頼してください。';

  @override
  String get pairingScanUnsupportedTv =>
      'テレビではQRコードをスキャンできません。下にペアリングコードを入力してください。';

  @override
  String get pairingScanUnsupportedPlatform =>
      'このプラットフォームはQRコードのスキャンに対応していません。下にペアリングコードを入力してください。';

  @override
  String get pairingScanErrorPermission =>
      'カメラの使用が許可されていません。システム設定でカメラへのアクセスを許可するか、下の「写真からQRコードをスキャン」を使用してください。前の画面に戻って、ペアリングコードを手動で入力することもできます。';

  @override
  String get pairingScanErrorUnsupported =>
      'このデバイスまたはシミュレーターで使用できるカメラが見つかりません。下の「写真からQRコードをスキャン」を使用するか、前の画面に戻ってペアリングコードを手動で入力してください。';

  @override
  String get pairingScanBackToManual => '戻ってコードを手動で入力';

  @override
  String get syncCoverageSummaryAutoTitle => '自動的に同期';

  @override
  String get syncCoverageSummaryAutoBody =>
      'ネットワーク共有とメディアサーバー（Jellyfin、Emby、Plex）：接続設定、暗号化された認証情報、ライブラリカタログ、同じ視聴グループ内の視聴履歴。';

  @override
  String get syncCoverageSummaryReloginTitle => '各デバイスで再度サインイン';

  @override
  String get syncCoverageSummaryReloginBody =>
      'クラウドドライブのアカウントとフォルダーの設定は同期されますが、サインインの認証はデバイスごとに必要です。';

  @override
  String get syncCoverageSummaryLocalTitle => 'このデバイスにのみ保存';

  @override
  String get syncCoverageSummaryLocalBody =>
      'このデバイスのローカルフォルダーとファイルがアップロードまたは同期されることはありません。';

  @override
  String get syncCoverageDetailsTitle => '同期の全項目と詳細';

  @override
  String get syncSpaceRolesPending => '同期の確認待ち';

  @override
  String get spaceRemotePlainIntro =>
      '外出先から自宅のメディアライブラリにアクセスして再生できます。以下の手順に従って、自宅のサーバーに接続してください。';

  @override
  String get spaceRemoteStepDone => '完了';

  @override
  String get spaceRemoteStepPending => '未完了';

  @override
  String get spaceRemoteBindDoneHint =>
      'このスペースに連携済みです。必要に応じて、別のConnectorも連携できます。';

  @override
  String get removeSource => 'ソースを削除';

  @override
  String removeSourceTitle(String name) {
    return 'ソース「$name」を削除しますか？';
  }

  @override
  String get removeSourceWillClearTitle => 'OpenPlayXから削除されるもの';

  @override
  String get removeSourceWillKeepTitle => '元のファイルはそのまま残ります';

  @override
  String removeSourceClearConnectionItems(int fileSources) {
    String _temp0 = intl.Intl.pluralLogic(
      fileSources,
      locale: localeName,
      other: '保存済みの接続、サインイン情報、および$fileSources個のフォルダーのライブラリ記録。',
      zero: '保存済みの接続とサインイン情報。',
    );
    return '$_temp0';
  }

  @override
  String removeSourceActiveWorkNote(int playing, int running) {
    return '進行中の再生（$playing 件）とタスク（$running 件）はそのまま完了します。';
  }

  @override
  String removeSourceClearFileSourceItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のライブラリ記録と再生位置。',
      zero: 'このフォルダーのライブラリ記録。',
    );
    return '$_temp0';
  }

  @override
  String get removeSourceKeepFilesDetail => '元の動画やファイルは一切削除されません。';

  @override
  String get sourceCommonSection => 'よく使うソース';

  @override
  String get scopeOverlapTitle => 'フォルダーの範囲が重複しています';

  @override
  String scopeOverlapExact(String name, String path) {
    return 'すでに「$name」（$path）として追加されています。';
  }

  @override
  String scopeOverlapCoveredBy(String name, String path) {
    return '上位のフォルダー「$name」（$path）にすでに含まれています。';
  }

  @override
  String scopeOverlapCovers(String name, String path) {
    return '追加済みのサブフォルダー「$name」（$path）が含まれています。';
  }

  @override
  String scopeOverlapMore(int count) {
    return '重複するフォルダーがほかに$count個あります';
  }

  @override
  String get scopeOverlapReuse => '既存のフォルダーを使用';

  @override
  String get scopeOverlapAdjust => '選択を変更';

  @override
  String get scopeOverlapContinue => 'このまま追加';

  @override
  String get scanProgressTitle => 'フォルダーをスキャン中';

  @override
  String get scanProgressDoneTitle => 'スキャン完了';

  @override
  String get scanProgressFailedTitle => 'スキャンに失敗しました';

  @override
  String get scanProgressScanningHint =>
      '見つかった動画から順に表示されます。すぐに閲覧したり、バックグラウンドでスキャンを続けたりできます。';

  @override
  String get scanProgressDoneEmptyHint => 'このフォルダーには、対応する動画ファイルがまだ見つかりませんでした。';

  @override
  String get scanProgressStartBrowsing => '見てみる';

  @override
  String get scanProgressContinueInBackground => 'バックグラウンドで続ける';

  @override
  String get localChangeFolder => 'フォルダーを変更';

  @override
  String get localSelectedFolderLabel => '選択したフォルダー';

  @override
  String get localFolderPickCancelled =>
      'フォルダーの選択がキャンセルされました。上のボタンをタップしてフォルダーを選択してください。';

  @override
  String get localFolderPermissionDenied =>
      'このフォルダーへのアクセスが許可されませんでした。システム設定でストレージへのアクセスを許可してから、もう一度お試しください。';

  @override
  String get localFolderNoVideos =>
      'このフォルダーには、対応する動画ファイルが見つかりませんでした。別のフォルダーを選択するか、後で動画を追加してください。';

  @override
  String get cloudSignInHelpOneDrive =>
      '読み取り専用でアクセスします。下でルートフォルダーを選択してください。OneDriveとの接続を完全に解除するには、Microsoftアカウントの権限ページでもこのアプリを削除してください。';

  @override
  String get cloudSignInHelpGoogleDrive =>
      'Google Driveに読み取り専用でアクセスします。サインイン後、下でルートフォルダーを選択してください。アクセス権を完全に取り消すには、Googleアカウントの権限ページでもこのアプリを削除してください。';

  @override
  String get cloudSignInHelpDropbox =>
      'Dropboxに読み取り専用でアクセスします。サインイン後、下でルートフォルダーを選択してください。アクセス権を完全に取り消すには、Dropboxの「接続済みアプリ」の設定でもこのアプリを削除してください。';

  @override
  String get cloudDisconnectHelpOneDrive =>
      'このソースとライブラリの記録、このデバイスのサインイン情報を削除します。再生中の場合は停止しますが、ドライブ内のファイルはそのまま残ります。許可を取り消すには、Microsoftアカウントの権限ページでもこのアプリを削除してください。';

  @override
  String get cloudDisconnectHelpGoogleDrive =>
      'このソースとライブラリの記録、このデバイスのサインイン情報を削除します。再生中の場合は停止しますが、ドライブ内のファイルはそのまま残ります。許可を取り消すには、Googleアカウントの権限設定からもこのアプリを削除してください。';

  @override
  String get cloudDisconnectHelpDropbox =>
      'このソースとライブラリの記録、このデバイスのサインイン情報を削除します。再生中の場合は停止しますが、ドライブ内のファイルはそのまま残ります。許可を取り消すには、Dropboxの「接続済みアプリ」の設定からもこのアプリを削除してください。';

  @override
  String get cloudAuthStatusUnauthorized => '未認証';

  @override
  String get cloudAuthStatusAuthorizing => '認証中…';

  @override
  String get cloudAuthStatusAuthorized => '認証済み';

  @override
  String get cloudAuthStatusExpired => '期限切れまたは取り消し済み';

  @override
  String get cloudReauthorizeAction => '再認証';

  @override
  String cloudAuthorizedAccount(String account) {
    return 'アカウント：$account';
  }

  @override
  String get cloudFolderSelectPrompt =>
      '認証が完了しました。アクセスを制限するには下からフォルダーを選択してください。すべてのファイルを使う場合はそのまま保存してください。';

  @override
  String get cloudUseAllFiles => 'すべてのファイルを使う（ルート）';

  @override
  String get webdavPresetRequiredAccountHelp =>
      '必須。このWebDAVサービスのアカウントを入力してください。';

  @override
  String get webdavPresetRequiredPasswordHelp => '必須。WebDAVのアプリパスワードを入力してください。';

  @override
  String webdavPresetUrlExample(String url) {
    return 'URLの例：$url';
  }

  @override
  String get webdavPresetCredentialsRequired => 'WebDAVのユーザー名とパスワードを入力してください。';

  @override
  String get s3AccessModeLabel => 'アクセス方法';

  @override
  String get s3ModeCredentials => '認証情報';

  @override
  String get s3ModePublic => '公開アクセス';

  @override
  String get s3ModeCredentialsHelp => 'リクエストの署名には、アクセスキーIDとシークレットアクセスキーが必要です。';

  @override
  String get s3ModePublicHelp => '公開読み取りが可能なバケット用です。アクセスキーは不要で、送信もされません。';

  @override
  String get s3AccessKeyHelp => '必須。S3アカウントまたはIAMユーザーを識別します。';

  @override
  String get s3SecretKeyHelp => 'リクエストの署名に使用する非公開のアクセスキー（必須）。';

  @override
  String get s3AccessKeyRequired => 'アクセスキーIDを入力してください。';

  @override
  String get s3SecretKeyRequired => 'シークレットアクセスキーを入力してください。';

  @override
  String get plexSignedInAccount => 'サインイン中のPlexアカウント';

  @override
  String get plexConnectDisabledSignIn => '接続するには、先にPlexアカウントにサインインしてください。';

  @override
  String get plexConnectDisabledSelectServer => '接続するには、上でPlexサーバーを選択してください。';

  @override
  String get plUnmute => 'ミュートを解除';

  @override
  String get plErrorNetworkTitle => 'ネットワークに接続できませんでした';

  @override
  String get plErrorNetworkHint => 'ネットワークまたはサーバーへの接続を確認して、もう一度お試しください。';

  @override
  String get plErrorAuthTitle => 'サインインの期限切れ、またはアクセス拒否';

  @override
  String get plErrorAuthHint => 'このソースにもう一度サインインするか、ファイルのアクセス権を確認してください。';

  @override
  String get plErrorNotFoundTitle => 'ファイルが見つかりませんでした';

  @override
  String get plErrorNotFoundHint =>
      'ファイルが移動、名前変更、または削除された可能性があります。戻って別のソースを選択してください。';

  @override
  String get plErrorFormatTitle => '対応していない形式またはコーデック';

  @override
  String get plErrorFormatHint =>
      'このプレーヤーでは動画の形式をデコードできませんでした。別のバージョンを試すか、診断を実行してください。';

  @override
  String get plErrorFallbackHint => '再生をやり直す、詳細画面に戻ってソースを切り替える、または診断を実行できます。';

  @override
  String get plErrorBackToDetail => '詳細画面に戻る';

  @override
  String get extVideoSearchEntry => '外部の動画を検索';

  @override
  String get extDownloadTasksTitle => '動画のダウンロードタスク';

  @override
  String get extDownloadTasksEmpty => '動画のダウンロードタスクはまだありません。';

  @override
  String get extCreateDownloadTask => 'ダウンロードタスクを作成';

  @override
  String get extTransferAwaitingPath => '転送が完了しました。アクセス可能なパスを待っています';

  @override
  String get extTransferPlayNow => '今すぐ再生';

  @override
  String get extTransferAddToLibrary => 'ライブラリに追加';

  @override
  String get extTransferViewDetails => '詳細';

  @override
  String get extTransferTargetSource => '保存先のソース';

  @override
  String get extTransferTargetFolder => '保存先フォルダー';

  @override
  String extTransferLeftover(String path) {
    return 'サーバーに未完了のファイルが残っています: $path';
  }

  @override
  String get aiStageConnecting => '接続中';

  @override
  String get aiStageDownloading => 'ダウンロード中';

  @override
  String get aiStageWriting => '書き込み中';

  @override
  String get aiStageComplete => '完了';

  @override
  String get assistantAdvancedSettingsHint => 'チャットモデルと音声の文字起こしは別々に設定します。';

  @override
  String get advancedModeCloud => '現在：クラウドサービス';

  @override
  String advancedModeCustom(String model) {
    return '現在：カスタムAPI · $model';
  }

  @override
  String get aiTabCustomApi => 'カスタムAPI';

  @override
  String get aiEnableCustomApi => 'カスタムAPIを有効にする';

  @override
  String get aiSettingsApplied => '保存して適用しました。';

  @override
  String get statusBuiltInSupported => '内蔵';

  @override
  String get statusInstanceConfigured => '接続を設定済み';

  @override
  String get statusNoInstanceConfigured => '接続なし';

  @override
  String get statusCurrentlyAvailable => '現在利用可能';

  @override
  String get plgLocalModelNotInstalled => 'ローカルモデルが未インストールです';

  @override
  String get plgInstallOrConfigure => 'インストール / 設定';

  @override
  String get asrProtocolOpenAiHint =>
      'サービスURLとモデルは必須です。/audio/transcriptionsを使用します。セルフホスト型サーバーではアクセストークンは任意です。';

  @override
  String get asrProtocolOpenPlayXHint =>
      'サービスURLとモデルは必須です。OpenPlayXの /v1/capabilitiesと /v1/transcription-jobs APIを使用します。';

  @override
  String get asrServiceModelRequired => 'モデル名を入力してください。';

  @override
  String get asrServiceLanguageInvalid =>
      '「auto」または2～3文字の言語コード（例：zh、en）を入力してください。';

  @override
  String get asrServiceTestOk => '接続テストに成功しました。「保存」を選択して適用してください。';

  @override
  String get asrServiceTestUnauthorized => '認証に失敗しました。アクセストークンを確認してください。';

  @override
  String get asrServiceTestModelMissing => '接続できましたが、指定されたモデルはこのサービスで利用できません。';

  @override
  String get asrServiceTestUnreachable =>
      'サービスに接続できませんでした。URLとネットワークを確認してください。';

  @override
  String get asrServiceTestTimeout => '接続がタイムアウトしました。しばらくしてからもう一度お試しください。';

  @override
  String get asrServiceTestTlsFailed => 'TLS証明書の検証に失敗しました。';

  @override
  String get asrServiceTestFailed => '接続テストに失敗しました。プロトコル、URL、認証情報を確認してください。';

  @override
  String get asrModeReady => '準備完了';

  @override
  String get asrModeNeedDownload => 'モデルのダウンロードが必要';

  @override
  String get asrModeNeedConfig => 'サービスの設定が必要';

  @override
  String get pluginSetupSteps => '設定手順';

  @override
  String get tmdbGoogleSignIn => '1. GoogleでTMDBにサインイン';

  @override
  String get tmdbGoogleSignInHint =>
      'ブラウザでサインインしてから、ここに戻ってください。サインイン済みの場合、この手順は不要です。';

  @override
  String get tmdbRequestToken => '2. トークンを申請してコピー';

  @override
  String get tmdbRequestTokenHint =>
      'TMDBのAPI設定を開き、読み取りアクセストークンが発行されたらコピーしてください。';

  @override
  String get tmdbPasteToken => '3. トークンを貼り付けて確認';

  @override
  String get tmdbPasteTokenHint =>
      '上の「TMDBの読み取りアクセストークン」欄に貼り付け、「確認して保存」を選択してください。';

  @override
  String get tmdbTabCustomToken => 'カスタムトークン（直接接続）';

  @override
  String get tmdbEnableCustomToken => 'カスタムトークンを使用';

  @override
  String get followSystemOrientationDescription =>
      'オフの場合は、再生中に画面の向きが自動で変わりません。プレーヤーで手動回転はできます。設定はすぐに反映され、手動回転は現在の再生中のみ有効です。';

  @override
  String get videoCacheEmptyHint => '消去できる動画キャッシュはありません。';

  @override
  String videoCacheClearedDetail(String freed, String remaining) {
    return '解放済み：$freed、残り：$remaining。';
  }

  @override
  String get subtitleDefaultLanguageDescription =>
      '字幕の自動選択にのみ影響します（アプリの表示言語とは別です）。「システムに合わせる」ではデバイスの言語に従います。一致する字幕がない場合は、強制字幕または既定の字幕を使用し、どちらもない場合は字幕をオフにします。';

  @override
  String get subtitleSizePreviewLabel => 'プレビュー';

  @override
  String get subtitleSizePreviewSample => '字幕のプレビュー';

  @override
  String get updateAppTitle => 'アプリのアップデート';

  @override
  String get updateNotChecked => 'タップして新しいバージョンを確認します。';

  @override
  String get userFeedbackContextTitle => '診断情報';

  @override
  String get userFeedbackDraftRestored => '下書きを保存しています。送信後に消去されます。';

  @override
  String get diagHealthyWithOthers => '確認済みの項目は正常です。未確認または未設定の項目があります。';

  @override
  String get diagNoCheckedItems => '正常と確認できた項目はまだありません。未確認または未設定の項目があります。';

  @override
  String diagCountHealthy(int count) {
    return '正常 $count';
  }

  @override
  String diagCountIssues(int count) {
    return '問題あり $count';
  }

  @override
  String diagCountUnknown(int count) {
    return '未確認 $count';
  }

  @override
  String diagCountUnconfigured(int count) {
    return '未設定 $count';
  }

  @override
  String get diagVerifyAllSources => 'すべてのソースを確認';

  @override
  String diagVerifyingSourcesProgress(int completed, int total) {
    return '確認中 $completed/$total…';
  }

  @override
  String get diagExternalServices => '設定済みの外部サービス';

  @override
  String get remotePlatformLoginOrRegister => 'メールでサインインまたは登録';

  @override
  String get remotePlatformNetworkRetry =>
      'ネットワークに接続できません。接続を確認して、もう一度お試しください。';

  @override
  String syncSpaceExpiresIn(String remaining) {
    return 'コードの有効期限はあと$remainingです。既存のデバイスが承認するまで、データは共有されません。';
  }

  @override
  String get syncSpaceExpiresFallback =>
      'このペアリングコードには有効期限があります。既存のデバイスが承認するまで、データは共有されません。';

  @override
  String get welcomeSyncRecoveryTitle => 'スペースの同期を再開';

  @override
  String get welcomeSyncRecoveryAction => '同期の復旧を再試行';

  @override
  String get spacePasswordSpaceIdRequired => 'スペースIDを入力してください。';

  @override
  String get sourceVerifyAction => '確認';

  @override
  String get sourceRepairAction => '修復';

  @override
  String get browseFullPathTitle => 'フルパス';

  @override
  String get browseViewFullPath => 'フルパスを表示';

  @override
  String get savedConnectionIndexOnlyHelp =>
      '保存済みの接続を選び、フォルダーを指定してください。スキャンでは索引だけを作成し、ファイルのダウンロードや変更は行いません。';

  @override
  String scanScopeCurrentTarget(String path) {
    return '対象のパス：$path';
  }

  @override
  String get smbUnsupportedPortInline =>
      '現在はSMBの標準ポート445のみに対応しています。カスタムポートを削除してください。例：192.168.1.10またはsmb://192.168.1.10/Movies';

  @override
  String get remoteRelayLastCheck => 'Relayの状態確認';

  @override
  String remoteRelayLastCheckedAt(String time) {
    return '前回の確認：$time';
  }

  @override
  String get remoteRelayNotChecked => 'まだ確認していません。更新するとRelayの状態を確認できます。';

  @override
  String get remoteRelayUnconfigured => 'このスペースにはRelayが設定されていません。';

  @override
  String get remoteRelayCheckFailed => '確認に失敗しました。更新して、もう一度お試しください。';

  @override
  String billingRelayRemaining(String amount) {
    return '残り $amount GB';
  }

  @override
  String get homeSyncOfflineLocalEmpty =>
      '現在、同期を利用できません。スペースの設定は保持されています。ローカルの動画ファイルを開いて再生できます。';

  @override
  String get librarySearchNoResultsHint =>
      '別のキーワードを試すか、検索をクリアしてライブラリを表示してください。';

  @override
  String get libraryBrowseAllMovies => 'すべての映画';

  @override
  String get libraryBrowseAllShows => 'すべてのテレビ番組';

  @override
  String get libraryBrowseUnwatched => '未視聴';

  @override
  String get libraryBrowseByGenre => 'ジャンル別';

  @override
  String get libraryBrowseByYear => '年別';

  @override
  String get libraryBrowseSearch => '検索';

  @override
  String get libraryBrowseByScore => '評価別';

  @override
  String get libraryBrowseByAge => '年齢制限別';

  @override
  String get libraryBrowseAllAges => '全年齢';

  @override
  String get librarySearchClear => '検索をクリア';

  @override
  String get detailPlayFromBeginning => '最初から再生';

  @override
  String get extDownloadConfirmTitle => 'ダウンロードタスクの確認';

  @override
  String get extDownloadTargetVideo => '対象の動画';

  @override
  String get extDownloadSummary => 'タスクの概要';

  @override
  String get extDownloadSubmit => 'ダウンロードを開始';

  @override
  String get extDownloadCreateFailed =>
      'ダウンロードタスクを作成できませんでした。設定を確認して、もう一度お試しください。';

  @override
  String get extStatusNeedsAuth => '認証が必要です';

  @override
  String get extStatusConnectFailed => '接続できませんでした';

  @override
  String get extStatusUnknown => '状態は不明です';

  @override
  String get aiToolsExpandDetails => 'AIツールの詳細情報を表示';

  @override
  String get aiToolsCollapseDetails => 'AIツールの詳細情報を隠す';

  @override
  String detailViewAllSeasonEpisodes(String season, int count) {
    return '$seasonの全$count話を表示';
  }

  @override
  String get aiTestBeforeSaveHint =>
      '先に接続をテストできます。テストしても自動では保存されません。設定を適用するには「保存」をタップしてください。';

  @override
  String get statusConnectionUnverified => '接続は未確認';

  @override
  String get diagSourceNotVerified => '未確認 · 「確認」をタップして接続を確かめてください';

  @override
  String get diagSourceNotVerifiedRemote =>
      '未確認 · リモートとクラウドのソースは、次回のアクセス時に結果が記録されます';

  @override
  String get diagSourceLastOk => '前回のアクセスは成功 · このセッションでは未確認';

  @override
  String get diagSourceLastFailed => '前回は接続できませんでした · 「確認」をタップして再確認';

  @override
  String diagBatchVerifySummary(int healthy, int issues) {
    return '前回の一括確認：正常 $healthy件、問題あり $issues件';
  }

  @override
  String get plPrefBack => '早戻しの長さ';

  @override
  String get plPrefForward => '早送りの長さ';

  @override
  String get plPrefDoubleTap => '画面の左右をダブルタップ';

  @override
  String get plPrefSameAsButtons => 'ボタンと同じ';

  @override
  String get plPrefSwipe => '画面のスワイプ操作';

  @override
  String get plPrefNormalizeLoudness => '音量の自動調整';

  @override
  String get plPrefNormalizeLoudnessHint => '分析後、対応する音声トラックの聞こえる音量をそろえます。';

  @override
  String get plVolumeLeveling => '音量の均一化';

  @override
  String get plVolumeLevelingStandard => '標準';

  @override
  String get plVolumeLevelingStrong => '強';

  @override
  String get plVolumeLevelingHint =>
      '小さなセリフを聞き取りやすくし、突然の大きな効果音を抑えます。音楽やパススルー時は自動で停止します。';

  @override
  String get plVolumeLevelingBypassed => '音楽または音声パススルーのため自動停止中です。';

  @override
  String get plPrefSwipeHint =>
      '左右で再生位置、上下で明るさと音量を調整します。オフのときはシークバーとデバイスの明るさ・音量調整を使います。';

  @override
  String get plPrefBoost => '画面の長押しで高速再生';

  @override
  String get plPrefBoostTv => '決定ボタンの長押しで高速再生';

  @override
  String get plPrefBoostHint => '離すと元の速度に戻ります。オフでも速度ボタンは使えます。';

  @override
  String get plPrefWindowControls => 'ウィンドウ表示のコントロール';

  @override
  String get plPrefFullscreenControls => '全画面表示のコントロール';

  @override
  String get plPrefControlsAnywhere => 'マウスを動かすと表示';

  @override
  String get plPrefControlsEdge => '上下の端に近づくと表示';

  @override
  String get plPrefCenterButtons => '画面中央に再生ボタンを表示';

  @override
  String get plPrefCenterButtonsHint => 'オフにすると、再生・一時停止とスキップのボタンを下部のバーに表示します。';

  @override
  String get plPrefEdgeProgress => '細い進行状況バー';

  @override
  String get plPrefEdgeProgressHint => 'コントロールが隠れている間、画面の下端に表示します。';

  @override
  String get plPrefClickPause => '画面のクリックで一時停止・再生';

  @override
  String get plPrefClickPauseHint => 'オフにすると、クリックでコントロールの表示と非表示を切り替えます。';

  @override
  String get plPrefDigitSeek => '数字キーで移動';

  @override
  String get plPrefDigitSeekHint => '0～9で動画の0%～90% の位置へ移動します。';

  @override
  String get plPrefResumeRewind => '続きから再生するときに戻る';

  @override
  String get plPrefResumeRewindHint =>
      '視聴履歴から再開するときに、前回の位置より少し前から再生します。一時停止からの再生には影響しません。';

  @override
  String get plPrefHideDelay => 'コントロールを隠すまでの時間';

  @override
  String get plPrefTvDirect => 'リモコンで直接操作';

  @override
  String get plPrefTvDirectHint =>
      'コントロールが隠れているとき、左右ボタンで早戻し・早送り、決定ボタンで一時停止・再生します。オフにすると、最初にコントロールを表示します。';

  @override
  String get plPrefTvFastJump => '高速スキップの長さ';

  @override
  String get plPrefTvFastJumpHint =>
      '左右ボタンを押し続けたときの1回分の長さです。リモコンの早戻し・早送りボタンにも使います。';

  @override
  String get plPrefResetMessage => 'このページの再生操作だけをリセットします。字幕などの設定は変わりません。';

  @override
  String get plChapters => 'チャプター';

  @override
  String plChapterNumber(int number) {
    return 'チャプター $number';
  }

  @override
  String get plDiscTitles => 'タイトル';

  @override
  String plDiscTitleNumber(int number) {
    return 'タイトル $number';
  }

  @override
  String get plDiscMenu => 'ディスクメニュー';

  @override
  String get plEnhancement => '画質補正';

  @override
  String get plEnhancementStandard => '標準';

  @override
  String get plEnhancementMovie => '超解像（実写）';

  @override
  String get plEnhancementAnime => '超解像（アニメ）';

  @override
  String get plEnhancementHint =>
      'SDR動画のみ有効です。超解像は電池の消費が増えます。再生が滑らかでないときは自動で軽いモードに切り替わります。';

  @override
  String get plEnhancementHintTv => 'SDR動画のみ有効です。再生が滑らかでないときは自動で軽いモードに切り替わります。';

  @override
  String get plEnhancementOffNote => '元の画質のまま';

  @override
  String get plEnhancementStandardNote => '輪郭をくっきりさせ、色の縞を低減';

  @override
  String get plEnhancementMovieNote => '低解像度の映画やドラマを鮮明に';

  @override
  String get plEnhancementAnimeNote => '線をくっきり表示、アニメ向け';

  @override
  String get plEnhancementInUse => '使用中';

  @override
  String get plEnhancementHdr => 'HDR動画のため、元の画質で表示しています。';

  @override
  String plEnhancementTooSlow(String mode) {
    return '再生が滑らかでないため「$mode」を使用中です。もう一度選ぶと再試行します。';
  }

  @override
  String get plEnhancementTooSlowOff => '再生が滑らかでないためオフになりました。もう一度選ぶと再試行します。';

  @override
  String plEnhancementLowered(String mode) {
    return '再生が滑らかでないため、画質補正を「$mode」に変更しました';
  }

  @override
  String get plEnhancementLoweredOff => '再生が滑らかでないため、画質補正をオフにしました';

  @override
  String plEnhancementReduced(String chosen, String active) {
    return '$chosen（$activeに変更中）';
  }

  @override
  String get plEnhancementUnsupported => 'この動画には対応していません';

  @override
  String get plEnhancementNoGpu => 'グラフィックアクセラレーションが必要です';

  @override
  String get plHighlights => 'HDRハイライト';

  @override
  String get plHighlightsHint =>
      'SDR動画の照明や太陽、反射をより明るく表示します。画面が明るいほど効果は弱まり、電池の消費が増えます。';

  @override
  String get plSmoothMotion => 'なめらか補間';

  @override
  String get plSmoothMotionHint =>
      '24/30 fpsの動画の動きをなめらかにします。解像感は上がりません。速い動きでは乱れることがあり、電力消費が増えます。';

  @override
  String get plSmoothMotionDownload => 'フレーム補間モデルをダウンロードしますか？';

  @override
  String plSmoothMotionDownloadMessage(String size) {
    return 'サイズは $size です。一度ダウンロードすればオフラインで使えます。';
  }

  @override
  String get plSmoothMotionDownloadConfirm => 'ダウンロードしてオンにする';

  @override
  String plSmoothMotionDownloading(String percent) {
    return 'ダウンロード中 $percent%';
  }

  @override
  String get plSmoothMotionCancelHint => 'タップするとダウンロードをキャンセルします。';

  @override
  String get plSmoothMotionStarting => '起動中';

  @override
  String get plSmoothMotionNotNeeded => 'この動画には不要です';

  @override
  String get plSmoothMotionPaused => '倍速再生中は一時停止';

  @override
  String get plSmoothMotionUnsupported => 'この動画には対応していません';

  @override
  String get plSmoothMotionTooSlow => '性能不足のため一時停止';

  @override
  String get plSmoothMotionFailed => '起動できませんでした';

  @override
  String get plSmoothMotionModel => 'フレーム補間モデル';

  @override
  String get plSmoothMotionModelRemove =>
      '削除するとなめらか補間がオフになります。再度オンにするにはダウンロードし直す必要があります。';

  @override
  String get plDeinterlace => 'インターレース解除';

  @override
  String get plDeinterlaceAuto => '自動';

  @override
  String get plPreviousChapter => '前のチャプター';

  @override
  String get plNextChapter => '次のチャプター';

  @override
  String get plEpisodes => 'エピソード';

  @override
  String get plPreviousEpisode => '前のエピソード';

  @override
  String get plNextEpisode => '次のエピソード';

  @override
  String get plListSearch => '検索';

  @override
  String get plListNoMatch => '一致する項目がありません';

  @override
  String get plShortcutPercent => '0%～90% の位置へ移動';

  @override
  String get plKeyHint =>
      '操作を選び、新しいキーを押します。文字または記号キーを単独かShiftと一緒に使えます。Escでキャンセルします。ほかの操作のキーは使えません。';

  @override
  String get plKeyPress => 'キーを押してください…';

  @override
  String plKeyTaken(String key, String command) {
    return '$key は「$command」で使われています。キーは変更されていません。';
  }

  @override
  String plKeyUnusable(String key) {
    return '$key はここでは使えません。キーは変更されていません。';
  }

  @override
  String get plKeyResetMessage => 'プレーヤーのすべての操作を初期設定のキーに戻します。ほかの設定は変わりません。';

  @override
  String get onlineSubtitles => 'オンライン字幕';

  @override
  String get openSubtitlesTitle => 'オンライン字幕（OpenSubtitles）';

  @override
  String get openSubtitlesSummary => 'OpenSubtitles.comから字幕を検索してダウンロード';

  @override
  String get openSubtitlesCloudHint =>
      'APIキーなしですぐに利用できます。共有の無料ダウンロード枠には上限がある場合があります。';

  @override
  String get openSubtitlesLocalHint =>
      'ご自身のOpenSubtitles.com APIキーを使って直接接続します。';

  @override
  String get openSubtitlesApiKey => 'APIキー';

  @override
  String get openSubtitlesRequestKey => 'OpenSubtitles APIキーを作成';

  @override
  String get openSubtitlesRequestKeyHint =>
      'opensubtitles.comにサインインし、API Consumersを開いてキーを作成します。';

  @override
  String get openSubtitlesPasteKey => 'APIキーを貼り付け';

  @override
  String get openSubtitlesPasteKeyHint => '取得したAPIキーを上に貼り付けて「確認して保存」をタップします。';

  @override
  String get openSubtitlesForgetKey => '保存済みのAPIキーを削除';

  @override
  String get openSubtitlesSearchHint => 'タイトルで字幕を検索';

  @override
  String get openSubtitlesAllLanguages => 'すべて';

  @override
  String get openSubtitlesEmpty => '一致する字幕が見つかりませんでした。';

  @override
  String get errOpenSubtitlesKeyRequired => '先にOpenSubtitles APIキーを入力してください。';

  @override
  String get errOpenSubtitlesAuth => 'OpenSubtitlesによりこのAPIキーが拒否されました。';

  @override
  String get errOpenSubtitlesNotFound => 'OpenSubtitlesに字幕が見つかりませんでした。';

  @override
  String get errOpenSubtitlesQuotaExceeded =>
      'OpenSubtitlesの1日のダウンロード上限に達しました。しばらくしてから再試行するか、設定でご自身のAPIキーを登録してください。';

  @override
  String get errOpenSubtitlesRateLimited =>
      'OpenSubtitlesのリクエスト制限に達しました。しばらくしてから再試行してください。';

  @override
  String get errOpenSubtitlesUnavailable => 'OpenSubtitlesは一時的に利用できません。';

  @override
  String get sourceVoiceFill => '音声で入力';

  @override
  String get sourceVoiceFillHint => 'アドレス、ユーザー名、パスワードを話し、確認してから接続します';

  @override
  String get sourceVoiceExample =>
      '種類、アドレス、ユーザー名、パスワードをそのまま話してください。例：「Jellyfin、アドレス192.168.1.10、ポート8096、ユーザー名admin、パスワードa b c 1 2 3」';

  @override
  String get sourceVoiceCloudNotice =>
      '数字、英字、記号が混ざる内容のため、クラウドの音声モデルで認識します。「OK」を押すとすぐに録音が始まり、録音はOpenPlayXを経由してMicrosoft Azureに送られ、認識されます。OpenPlayXは録音も認識結果も保存しません。パスワードを省いてほかの項目だけ話すこともできます。「キャンセル」を押すと手動で入力できます。';

  @override
  String get sourceVoiceConfirm => 'OK';

  @override
  String get sourceVoiceFinish => '話し終えた';

  @override
  String get sourceVoiceSpellHint =>
      'ユーザー名とパスワードは1文字ずつ話してください。例：「大文字のK、シャープ、3」';

  @override
  String get sourceVoiceRecognizing => '認識中…';

  @override
  String get sourceVoiceFilled => '聞き取った内容を入力しました。接続前に、特にユーザー名とパスワードを確認してください。';

  @override
  String get sourceVoiceNothingHeard =>
      '入力できる内容が聞き取れませんでした。もう一度話すか、手動で入力してください。';

  @override
  String get sourceVoiceUnavailable => '音声認識は現在利用できません。後でもう一度試すか、手動で入力してください。';

  @override
  String get sourceVoiceQuotaExceeded =>
      '本日の音声認識の利用回数を使い切りました。明日もう一度試すか、手動で入力してください。';

  @override
  String get sourceVoiceFailed => '認識できませんでした。ネットワークを確認して再試行するか、手動で入力してください。';

  @override
  String get sourceVoiceChooseType => '話した内容を控えました。ソースの種類を選ぶとフォームに入力されます。';

  @override
  String get pluginMetadataBangumiSummary => 'アニメ・ドラマ';

  @override
  String get plgBangumiInstance => 'Bangumi公開API';

  @override
  String get catBangumiSummary => 'Bangumiでアニメや番組のメタデータを検索します';

  @override
  String get catBangumiToggle =>
      '内蔵の公開サービスのため、アクセストークンは不要です。自動検索を個別にオフにする設定はまだありません。';

  @override
  String get catBangumiData => '解析したタイトルと年のみをBangumiに送信し、ファイル内容は送信しません。';

  @override
  String get catBangumiCap => 'メタデータを検索';

  @override
  String get catBangumiCapDesc => 'アニメやエピソードのメタデータを検索して照合します。書き込みはアプリが行います';

  @override
  String get serverMetadataPriority => 'メディアサーバーの情報';

  @override
  String get serverMetadataPriorityDescription =>
      'Jellyfin・Emby・Plex の作品で、サーバーとこのデバイスのどちらのポスターやあらすじを優先して表示するか選びます。';

  @override
  String get serverMetadataPriorityServer => 'サーバーの情報を優先';

  @override
  String get serverMetadataPriorityApp => 'このデバイスでの照合を優先';

  @override
  String get serverMetadataFallback => '不足している情報を自動補完';

  @override
  String get serverMetadataFallbackDescription =>
      'サーバーにポスター・あらすじ・評価・キャストがない場合、自動で補完します。';

  @override
  String get scrapePolicySection => '取得ポリシー';

  @override
  String get scrapeStorageSection => 'ストレージ管理';

  @override
  String get autoFetchMediaInfo => 'メディア情報を自動取得';

  @override
  String get autoFetchMediaInfoDescription => '映画やテレビ番組のポスターやあらすじなどを自動で一致させます。';

  @override
  String get serverMetadataFallbackPausedByGlobal => '全体設定がオフの間は自動補完を行いません。';

  @override
  String get autoFetchPausedTitle => '自動取得はオフです';

  @override
  String get autoFetchPausedDescription =>
      'すべてのサーバーとファイルソースの自動一致が一時停止されます。既存の資料、サーバー情報、手動一致、再生には影響しません。';

  @override
  String get autoMatchMedia => 'メディアを自動一致';

  @override
  String get autoMatchOffInSettings => '設定でオフ';

  @override
  String get autoMatchOffForServer => 'このサーバーでオフ';

  @override
  String get autoMatchOffStatus => '自動一致オフ';

  @override
  String get cloudPhoneSignIn => 'スマートフォンでログイン';

  @override
  String get cloudPhoneSignInHint => 'スマートフォンでスキャンしてログイン';

  @override
  String get cloudPhoneFooter =>
      'ファイルの読み取りのみ行います。ログイン情報は暗号化してこのテレビだけに渡され、スマートフォンやスペースには残りません。';

  @override
  String get cloudPhoneBadgeScan => 'スキャン待ち';

  @override
  String get cloudPhoneBadgeSignIn => 'ログイン待ち';

  @override
  String get cloudPhoneBadgePreparing => '準備中';

  @override
  String get cloudPhoneTitle => 'スマートフォンでログインを完了';

  @override
  String get cloudPhoneStepOpen => 'スマートフォンの OpenPlayX で「設定」を開く';

  @override
  String get cloudPhoneStepScan => '上部のスキャンアイコンをタップし、この QR コードをスキャン';

  @override
  String cloudPhoneStepSignIn(String service) {
    return '画面の案内に従って $service にログイン';
  }

  @override
  String get cloudPhoneCodeHint => 'スキャン画面の「ペアリングコードを入力」も使えます';

  @override
  String cloudPhoneExpiresIn(String remaining) {
    return 'QR コードの有効期限はあと $remaining';
  }

  @override
  String get cloudPhoneConnected => 'スマートフォンが接続されました。スマートフォンで続けてください';

  @override
  String cloudPhoneConnectedHint(String service) {
    return 'スマートフォンに同じセキュリティコードが表示されていることを確認してから $service にログインしてください。完了すると自動的に進みます。';
  }

  @override
  String get cloudPhonePreparing => 'QR コードを作成中…';

  @override
  String get cloudPhonePreparingHint => '数秒で完了します。';

  @override
  String get cloudPhoneSpaceTitle => 'まずテレビとスマートフォンを同じスペースに入れてください';

  @override
  String cloudPhoneSpaceHint(String service) {
    return '参加後は自動的にここへ戻り、$service のログインを続けます。';
  }

  @override
  String get cloudPhoneSpaceJoin => 'スマートフォンのスペースに参加';

  @override
  String get cloudPhoneSpaceFooter =>
      'スペースがない場合は、スマートフォンの「設定 → 共有と同期」で作成できます。メールアドレスは不要です。';

  @override
  String get cloudPhoneExpired => 'QR コードの有効期限が切れました';

  @override
  String get cloudPhoneExpiredHint => '安全のため、QR コードの有効期間は 10 分です。';

  @override
  String get cloudPhoneRegenerate => 'QR コードを再作成';

  @override
  String get cloudPhoneRejected => 'スマートフォンでログインが拒否されました';

  @override
  String get cloudPhoneRejectedHint => '誤操作の場合は、QR コードを再作成してもう一度お試しください。';

  @override
  String get cloudPhoneFailed => '現在 QR コードを作成できません';

  @override
  String get cloudPhoneFailedHint => 'テレビのネットワーク接続を確認して、もう一度お試しください。';

  @override
  String get cloudSourceSignInNeeded => 'ログインが必要';

  @override
  String get cloudSourceSignInNeededHint => 'スペースから追加されました。このテレビでログインすると視聴できます';

  @override
  String get cloudSourceReauthorize => '再認証が必要';

  @override
  String get cloudSourceReauthorizeHint => '認証の有効期限が切れたか、取り消されました';

  @override
  String get tvSignInTitle => 'テレビのクラウドドライブにログイン';

  @override
  String get tvSignInScanHint =>
      'テレビの QR コードに合わせてください。テレビで Google Drive または Dropbox を選び、「スマートフォンでログイン」を選択します。';

  @override
  String get tvSignInEnterCode => 'ペアリングコードを入力';

  @override
  String get tvSignInCodeHelp => 'テレビに表示された 10 文字のコードを入力してください。大文字と小文字は区別しません。';

  @override
  String get tvSignInCodeNext => '次へ：内容を確認';

  @override
  String get tvSignInCodeInvalid =>
      'コードが正しくないか、有効期限が切れています。テレビのコードを確認し、期限切れの場合はテレビで再作成してください。';

  @override
  String tvSignInBrand(String brand) {
    return '$brand テレビ';
  }

  @override
  String get tvSignInSameSpace => 'このデバイスと同じスペース';

  @override
  String get tvSignInDrive => 'ログインするクラウドドライブ';

  @override
  String get tvSignInSafety => 'セキュリティコード';

  @override
  String tvSignInSafetyHint(String code) {
    return 'テレビにも $code と表示されている場合のみ続けてください。異なる場合は拒否してください。';
  }

  @override
  String get tvSignInOnlyTv => 'このテレビ専用';

  @override
  String tvSignInOnlyTvHint(String name) {
    return 'ログイン情報は暗号化して$nameに渡され、このデバイスにもスペースにも残りません。';
  }

  @override
  String get tvSignInReadOnly => 'ファイルの読み取りのみ';

  @override
  String get tvSignInReadOnlyHint =>
      'OpenPlayX がクラウドドライブの内容を変更または削除することはありません。';

  @override
  String tvSignInAction(String service) {
    return '$service にログイン';
  }

  @override
  String tvSignInDelivering(String name) {
    return '$nameに渡しています…';
  }

  @override
  String get tvSignInDeliveringHint => 'OpenPlayX を開いたままにしてください。';

  @override
  String tvSignInDone(String name, String service) {
    return '$nameで $service にログインしました';
  }

  @override
  String get tvSignInDoneHint => 'テレビで視聴するフォルダーを選択できます。';

  @override
  String get tvSignInFinish => '完了';

  @override
  String get tvSignInOtherSpace => 'このデバイスとテレビは別のスペースにあります';

  @override
  String get tvSignInOtherSpaceHint =>
      'テレビと同じスペースにあるスマートフォンでスキャンするか、先にこのデバイスをそのスペースに参加させてください。';

  @override
  String get tvSignInOpenSpace => '共有と同期を開く';

  @override
  String tvSignInUnfinished(String service) {
    return '$service のログインが完了していません';
  }

  @override
  String get tvSignInUnfinishedHint => 'テレビはまだ待機中です。もう一度お試しください。';

  @override
  String get tvSignInAgain => 'もう一度ログイン';

  @override
  String get tvSignInExpired => 'テレビの QR コードの有効期限が切れました';

  @override
  String get tvSignInExpiredHint => 'テレビで「QR コードを再作成」を選び、もう一度スキャンしてください。';

  @override
  String get tvSignInRescan => 'もう一度スキャン';

  @override
  String get tvSignInOtherAccount => '別のアカウントでログインしました';

  @override
  String tvSignInOtherAccountHint(String current, String previous) {
    return 'テレビでは $previous を使用していましたが、今回は $current です。アカウントを変更すると、テレビでフォルダーを選び直す必要があります。';
  }

  @override
  String get tvSignInKeepAccount => '元のアカウントに戻す';

  @override
  String get tvSignInUseAccount => '新しいアカウントを使用';

  @override
  String tvSignInUndelivered(String name) {
    return '$nameに渡せませんでした';
  }

  @override
  String get tvSignInUndeliveredHint =>
      'このデバイスとテレビのネットワークを確認してください。再試行時に再度ログインする必要はありません。';

  @override
  String get tvSignInLookupFailed => '現在テレビに接続できません';

  @override
  String get tvSignInLookupFailedHint => 'このデバイスのネットワーク接続を確認して、もう一度お試しください。';

  @override
  String get recordDelete => '視聴履歴を削除';

  @override
  String get recordDeleteSeries => 'シリーズ全体の視聴履歴を削除';

  @override
  String recordDeleteTitle(String title) {
    return '「$title」の視聴履歴を削除しますか？';
  }

  @override
  String get recordDeleteBody => '再生位置と視聴済みマークが削除され、次回は最初から再生されます。元に戻せません。';

  @override
  String recordDeleteSeriesBody(int count) {
    return '$count 話分の再生位置と視聴済みマークが削除されます。元に戻せません。';
  }

  @override
  String recordReachAll(String servers) {
    return '同じ視聴グループの他のデバイスと $servers からも削除されます。動画ファイルは残ります。';
  }

  @override
  String get recordReachDevices => '同じ視聴グループの他のデバイスからも削除されます。動画ファイルは残ります。';

  @override
  String recordReachServers(String servers) {
    return '$servers からも削除されます。動画ファイルは残ります。';
  }

  @override
  String get recordReachLocal => '動画ファイルは残ります。';

  @override
  String get recordStartsOver => '次回は最初から再生します。';

  @override
  String recordDeleted(String title) {
    return '「$title」の視聴履歴を削除しました';
  }

  @override
  String get recordDeleteFailed => '削除できませんでした。視聴履歴は変わっていません';

  @override
  String get recordUndo => '元に戻す';

  @override
  String get recordUndoTooLate => 'もう元に戻せません';

  @override
  String recordPosition(String time) {
    return '$time まで視聴';
  }

  @override
  String get recordLastWatched => '前回の視聴';

  @override
  String get recordHistory => '再生の記録';

  @override
  String get recordStarted => '視聴途中';

  @override
  String recordTitles(int count) {
    return '$count 作品';
  }

  @override
  String get recordClearAlso => '一緒に消去されるもの';

  @override
  String recordClearGroup(String name) {
    return '視聴グループ「$name」';
  }

  @override
  String recordClearDevices(int count) {
    return '$count 台のデバイスで視聴履歴を共有';
  }

  @override
  String get recordClearServers => '対応する作品は未視聴になり、再生位置も消えます';

  @override
  String recordClearWaiting(String servers) {
    return '$servers に接続できません。接続が戻ると消去を続けます';
  }

  @override
  String get recordClearAll => 'すべての視聴履歴を消去';

  @override
  String get recordClearAllAction => 'すべて消去';

  @override
  String recordClearBody(int count) {
    return '$count 作品の再生位置、視聴済みマーク、再生の記録が削除されます。元に戻せません。';
  }

  @override
  String get recordClearing => '消去中…';

  @override
  String get recordCleared => 'すべての視聴履歴を消去しました';

  @override
  String get recordClearFailed => '消去できませんでした。視聴履歴は変わっていません';

  @override
  String get recordClearNote =>
      '消去するのは再生位置、視聴済みマーク、再生の記録だけです。動画ファイル、ソース、作品情報は残ります。';

  @override
  String get recordMoreHint => '決定ボタン長押しでその他の操作';

  @override
  String get recordClearAllTitle => 'すべての視聴履歴を消去しますか？';
}
