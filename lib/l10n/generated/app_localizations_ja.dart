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
  String get pluginSubtitleRecognition => '字幕の自動生成';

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
  String get pluginMetadataFooter => 'プロバイダーはさまざまな種類のメディアをカバーしています。';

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
  String get pluginMcpEmptyTitle => 'まだ接続なし';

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
  String get pluginSourcesSummary => '既存のメディアソースの管理';

  @override
  String get pluginMediaProcessingSummary => 'FFmpeg · デバイス上';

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
  String get pluginAsrLocalSummary => 'オーディオはこのデバイスでアップロードすることなく処理されます。';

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
  String get pluginMediaProcessingAvailability => '利用可能度はこのデバイスによって異なります。';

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
  String get pluginMcpConfirm => '接続確認';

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
  String get pluginPublicService => '公開サービス';

  @override
  String get pluginVoiceUploadNotice =>
      '録音した音声は設定済みのサービスへ送信されます。APIキーはこのデバイスに保存されます。';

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
  String get aiToolsWebSummary => 'ウェブを検索したり、特定のページのコンテンツを読んだりします。';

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
  String get system => 'システム';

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
  String get themeDescription => 'Apply now and restore on launch をリリース';

  @override
  String get language => '言語';

  @override
  String get preferenceSaveFailed => '優先順位を保存できない';

  @override
  String get preferenceSaveRetry =>
      '変更は保存されていません。 接続を確認するか、アカウント同期で紛争を解決し、再起動します。';

  @override
  String get manage => '管理';

  @override
  String get about => 'OpenPlayXについて';

  @override
  String get aboutDescription => '自分のメディアライブラリ。\n別のデバイスで続きを。';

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
  String get remove => '取り除く';

  @override
  String get close => '閉じる';

  @override
  String get openFile => 'ファイルを開く';

  @override
  String get welcome => 'OpenPlayXへようこそ';

  @override
  String get welcomeDescription => 'あなたが残した場所を拾い上げ、またはあなたの図書館を探索してください。';

  @override
  String get welcomeStartDescription => '始める方法を選択します。';

  @override
  String get welcomeAccount => 'サインインまたはアカウントを作成';

  @override
  String get welcomeEmail => 'メールで続ける';

  @override
  String get welcomeJoinHint => 'スペース 管理者にあなたの QR コードをスキャンして、このデバイスを承認してください。';

  @override
  String get welcomeShowQr => 'QRコードを表示';

  @override
  String get welcomeSkip => '今はスキップ';

  @override
  String get welcomeBack => 'ようこそ画面に戻る';

  @override
  String get welcomeSyncRecoveryHint =>
      'このデバイスはまだスペースに接続されています。あなたは再同期または離脱して、別の方法を選択して開始することができます。';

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
  String get continueEmpty => '未完成の動画はこちらで表示されます。';

  @override
  String get recentEmpty => '再生履歴がまだありません. ライブラリまたはソースからビデオを選択します。';

  @override
  String get rewatch => '終了 再び遊ぶ';

  @override
  String get libraryOpenFailed => '図書館を開くことができなかったので、もう一度お試しください。';

  @override
  String get platformUnsupported => 'このプラットフォームでは再生できません。';

  @override
  String get historyUnavailable => 'この再生レコードからのファイルは利用できません。';

  @override
  String get fileUnavailable => 'ファイルを利用できません';

  @override
  String get historyOpenFailed => 'この項目を再生できませんでした. ファイルとそのソースをチェックします。';

  @override
  String get libraryLoadFailed => '図書館を開けられなかったので、再度お試しください。';

  @override
  String get createLibrary => 'ライブラリを作成';

  @override
  String get contentType => 'コンテンツタイプ';

  @override
  String get mixed => 'ミックス';

  @override
  String get movie => '映画';

  @override
  String get series => 'シリーズ';

  @override
  String get homeVideos => 'ホームの動画';

  @override
  String get audio => '音声';

  @override
  String get chooseScopeSource => 'スキャンするソースを選択する';

  @override
  String get addEnabledSource => 'まず、源を追加し、有効にする。';

  @override
  String get bindFailed => '源を追加できませんでした. 接続を確認してリトリします。';

  @override
  String get scanFailedRetained =>
      'スキャンが失敗しました. 以前にインデックスしたメディアは、ライブラリに残ります. 再度試してみてください.';

  @override
  String get localUnavailable => '地元 ファイル 非公開';

  @override
  String get watchedSuffix => ' ■終了';

  @override
  String get missingOnScan => 'Last scan はこのファイルを見つけることができませんでした。';

  @override
  String get verifyOnPlay => 'ファイルの利用可否は再生時に確認されます';

  @override
  String get chooseVersion => 'バージョンを選択してください。再生位置はバージョンごとに保存されます。';

  @override
  String get season => 'シーズン';

  @override
  String get episode => 'イベント';

  @override
  String get media => 'メディア';

  @override
  String get previousPage => '前回の';

  @override
  String get nextPage => '次は';

  @override
  String get versionOpenFailed =>
      'このバージョンを開くことができませんでした。そのソースを確認したり、別のバージョンを選択したりします。';

  @override
  String get addToLibrary => '別の図書館に追加';

  @override
  String get chooseLibrary => '図書館選び';

  @override
  String get correctTitle => 'EDITタイトル';

  @override
  String get continueIncludingHistory => '見続ける(図書館の外の項目を含む)';

  @override
  String get allLibraries => 'すべての図書館';

  @override
  String get renameLibrary => '図書館 rename';

  @override
  String get addSourceScope => 'Source Scope を追加';

  @override
  String get deleteLibrary => '図書館削除';

  @override
  String get deleteLibraryConfirm => 'この図書館を削除する。';

  @override
  String get deleteLibraryDescription =>
      'これによりライブラリが削除されます. メディア、オリジナルのファイル、およびお気に入りは残ります。';

  @override
  String get searchLibrary => 'ライブラリ内を検索';

  @override
  String get allSources => 'すべてのソース';

  @override
  String get allTypes => 'すべてのタイプ';

  @override
  String get video => 'ビデオ';

  @override
  String get allWatchStates => 'All Watch 各州';

  @override
  String get watched => '終了';

  @override
  String get unwatched => '未完成';

  @override
  String get restoreIgnored => '次のスキャンで無視された項目を復元する';

  @override
  String get sourceNeedsSetup => 'ソースの設定が必要';

  @override
  String get rescan => '救出';

  @override
  String get removeBinding => 'ファイル源の削除';

  @override
  String get removeBindingConfirm => 'このファイル源を削除する';

  @override
  String get createFirstLibrary => '最初の図書館を作成する';

  @override
  String get noMatchingMedia => 'メディアの相性なし';

  @override
  String get libraryEmpty => 'まだメディアはありません. どこでスキャンするか、または再スキャンするかを選択します。';

  @override
  String get browseFailed => '調べてみて、源泉を確認して、リリース。';

  @override
  String get scopeDescription =>
      'アクセスできるフォルダーまたはサーバー上のライブラリを選択してください。スキャンすると、ファイルをダウンロードせずにライブラリにメディアを追加できます。';

  @override
  String get parent => '親子フォルダー';

  @override
  String get loadMore => 'Load More';

  @override
  String get rootFolder => 'ルートフォーラム';

  @override
  String get confirmScanScope => 'scan this scope (スキャン)';

  @override
  String get chooseScanScope => 'Scan Scope を選択する';

  @override
  String get defaultDescription => '既存のリソースは、元のソースとアカウントを保持します。';

  @override
  String get defaultBrowse => '閲覧時の既定のソース';

  @override
  String get defaultResolve => '参照先を解決する既定のソース';

  @override
  String get localFolder => '地元フォルダー';

  @override
  String get pickFolderFailed => 'メモリを選択できませんでした. もう一度試してみてください.';

  @override
  String get openBrowserFailed => 'ブラウザを開くことができませんでした ログイン リンクを使用してリリースします。';

  @override
  String get noPlexServers => 'この Plex アカウントにアクセス可能なサーバーはありません。';

  @override
  String get plexSignInFailed => 'Plex サインインが失敗しました. もう一度試してみてください.';

  @override
  String get enterToken => '接続するためのアクセストークンを入力します。';

  @override
  String get signInPlexFirst => 'Plex にログインし、まずサーバーを選択します。';

  @override
  String get connectionFormFailed => '接続が失敗しました. アドレスと認証情報を確認します。';

  @override
  String get hidePassword => 'パスワードを隠す';

  @override
  String get showPassword => 'パスワード表示';

  @override
  String get copyPassword => 'コピーパスワード';

  @override
  String get passwordCopied => 'パスワードコピー';

  @override
  String get address => 'アドレス';

  @override
  String get addressHint => '192.168.1.10 または https://media.example.com';

  @override
  String get username => 'ユーザー名';

  @override
  String get guestHelp => 'ユーザ名とパスワードを空のままにしてゲストアクセス。';

  @override
  String get password => 'パスワード';

  @override
  String get keepCredentials => '現在のログインを保持するために空のままにします。';

  @override
  String get advanced => '進歩';

  @override
  String get port => '港';

  @override
  String get optionalPath => 'コース(オプション)';

  @override
  String get smbPathHint => 'シェア / ビデオ';

  @override
  String get serverPathHint => 'たとえば、Jellyfin、そうでないと空白にします。';

  @override
  String get scanExtensions => 'ファイル拡張子 Scan';

  @override
  String get scanExtensionsHelp => 'どのファイル拡張子をスキャンするかを選択します 隠されたファイルは省略されます。';

  @override
  String get scanExtensionsAllFiles => '選択されていない場合、拡張子に関係なくファイルがスキャンされます。';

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
  String get scanExtensionsSelectNone => '明るい';

  @override
  String get scanExtensionsAddHint => 'イ・ジ・ISO';

  @override
  String get scanExtensionsInvalid =>
      '文字、数字、 - and + only を使用して、文字または数字から始まり、それぞれ最大 16 文字まで使用します。';

  @override
  String scanExtensionsRemove(String extension) {
    return '消しゴム $extension';
  }

  @override
  String get scanExtensionsRestoreDefaults => 'デフォルトに戻す';

  @override
  String get optionalDomain => 'ワークグループ(オプション)';

  @override
  String get waitingPlex => 'PLEXの許可を待つと、';

  @override
  String get signInPlex => 'PLEX にサインインする';

  @override
  String get signInPlexAgain => '再びPlexにサインインする';

  @override
  String get plexBrowserHelp => 'ブラウザでPlexにログインし、サーバーを選択します。';

  @override
  String get reopenSignIn => '再開ページ サインインページ';

  @override
  String get server => 'サーバー';

  @override
  String get manualServer => '手動で接続';

  @override
  String get serverAddress => 'サーバーアドレス';

  @override
  String get portInAddress => '必要な場合はアドレスにポート番号を含めてください。';

  @override
  String get accessToken => 'アクセストークン';

  @override
  String get addSource => 'メディアソースを追加';

  @override
  String get editSource => 'Edit メディアソース';

  @override
  String get type => 'タイプ';

  @override
  String get optionalName => '名称(オプション)';

  @override
  String get chooseFolder => 'フォルダーを選択';

  @override
  String get folderAccessHelp => 'このアプリがアクセスできるフォルダを選択します。';

  @override
  String get loadSourcesFailed => '情報源が表示されませんので、再度お試しください。';

  @override
  String get filePlayFailed => 'このファイルを再生できませんでした。';

  @override
  String get backToParent => 'Back to Parent folder(パターンフォーラム)';

  @override
  String get disableSourceConfirm => 'メディア源を無効に?';

  @override
  String get disable => '障害者';

  @override
  String get toggleSourceFailed => '源の状態を変更できません. 再度お試しください。';

  @override
  String get connectionFailed => '接続できませんでした。';

  @override
  String get deleteSourceFailed => '源を削除できませんでした. 再度お試しください.';

  @override
  String get folderEmpty => 'このフォルダにブラウザ可能なメディアはありません。';

  @override
  String get addSourceShort => 'ソースを追加';

  @override
  String get playerClosed => 'プレイヤー 閉鎖';

  @override
  String get historySaveFailed => '再生履歴を保存できませんでした。再生は続けられます。';

  @override
  String get adjustFailed => '調整が失敗しました! もう一度試してみてください。';

  @override
  String get audioTrack => '音声トラック';

  @override
  String get noAudioTracks => '選択できる音声トラックがありません';

  @override
  String get subtitleTrack => '字幕';

  @override
  String get noSubtitleTracks => '選択可能なサブタイトルなし';

  @override
  String get subtitleOff => '字幕オフ';

  @override
  String numberedSubtitleTrack(int id) {
    return '字幕 $id';
  }

  @override
  String get playbackCommandFailed => '再開できない?再開してみてください。';

  @override
  String get openFileFailed => 'ファイルを開くことができませんでした 再度選択してください。';

  @override
  String get stopPlaybackFailed => '再生を止められませんので、再生してみてください。';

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
  String get lockControls => 'ロックコントロール';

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
  String get unlockControls => 'オフロックコントロール';

  @override
  String get saving => '保存中…';

  @override
  String get loading => '読み込み中…';

  @override
  String watchProgress(int position, int duration) {
    return '観た時間 $position / $duration min';
  }

  @override
  String metadataProgressLabel(int done, int total) {
    return 'メディア情報の検索 $done/$total';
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
    return 'source$progressを設定または有効にする';
  }

  @override
  String removeBindingDescription(int count) {
    return 'このソースには$count件の項目がリンクされています。削除すると、このソースにしかない項目のファイル記録、再生位置、メディア情報が消去されます。元のファイルは保持されます。';
  }

  @override
  String disableSourceDescription(int playing, int running) {
    return '$playing 再生、$running リクエストが進行中です。再生は終了できます。このソースは新しいリクエストを受け入れるのを止めます。設定、お気に入り、生成されたファイルが保存されます。';
  }

  @override
  String deleteSourceDescription(int fileSources, int playing, int running) {
    return '接続設定、サインイン情報、$fileSources件のファイルソースとそれらのファイル記録、再生位置、メディア情報が削除されます。元のファイルは保持されます。再生中の$playing件と処理中の$running件のリクエストは完了できます。';
  }

  @override
  String deleteNamedSource(String name) {
    return '$name を削除します。';
  }

  @override
  String numberedAudioTrack(int id) {
    return 'オーディオ・トラック $id';
  }

  @override
  String remainingTime(String time) {
    return '$time 残り';
  }

  @override
  String readSpeed(String speed) {
    return '$speed MB/s';
  }

  @override
  String get plRemoteBadge => 'リモート';

  @override
  String get plRemoteBadgeTip => '遠隔アクセスでストリーミング サーバートラフィックを使用します。';

  @override
  String get notVerified => '未確認 未確認';

  @override
  String get disabled => '障害者';

  @override
  String get pendingApply => '待望';

  @override
  String get applied => '応用';

  @override
  String get applyFailed => '適用できない';

  @override
  String get credentialsMissing => 'サイン必要';

  @override
  String get credentialsReady => '認証情報を保存済み';

  @override
  String get localSource => '地元フォルダー';

  @override
  String get credentialsUnknown => '認証情報の状態が不明です';

  @override
  String get screenOrientation => 'スクリーン オリエンテーション';

  @override
  String get orientationSystem => 'システムをフォロー';

  @override
  String get orientationPortrait => '肖像画';

  @override
  String get orientationLandscape => '風景';

  @override
  String get videoRotation => '動画 ローテーション';

  @override
  String get rotationOriginal => 'オリジナル(0°)';

  @override
  String get sourceReady => '準備完了';

  @override
  String get sourceConnectionFailed => '接続失敗';

  @override
  String get sourceInitialized => '接続テストの準備';

  @override
  String get sourceSaved => '保存済み · 未確認';

  @override
  String get credentialsNotRequired => '認証情報は不要です';

  @override
  String get credentialsUnverified => 'Credentials saved 未確認';

  @override
  String get credentialsExpiring => 'トークンは7日以内に終了します。';

  @override
  String get credentialsExpired => 'トークン 終了';

  @override
  String get credentialsRejected => '認証に失敗しました · 認証情報を更新';

  @override
  String get credentialsVerified => '接続確認';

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
    return '$n メディアファイルが見つかりました。';
  }

  @override
  String get detailOverview => '概要';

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
    return 'エピソード $n';
  }

  @override
  String get detailNoEpisodes => 'まだエピソードなし。';

  @override
  String get detailExtras => 'エクストラ';

  @override
  String get metadata => 'メタデータ';

  @override
  String get metadataIdentify => '作品を特定・再照合';

  @override
  String get metadataImport => 'NFO をこのフォルダから輸入し、アーティスト作品';

  @override
  String get metadataRefresh => '照合済みの作品情報を更新';

  @override
  String get metadataSource => 'フィールドソース';

  @override
  String get metadataFilename => 'ファイル名';

  @override
  String get metadataQuery => 'タイトルまたは名前';

  @override
  String get metadataYear => '年間(オプション)';

  @override
  String get metadataProviderId => 'TMDB ID（任意）';

  @override
  String get metadataLanguage => 'メタデータ言語';

  @override
  String get metadataToken => 'TMDBの読み取りアクセストークン';

  @override
  String get metadataConfigure => 'コンフィギュア TMDB';

  @override
  String get metadataPrivacy => 'メディアを自動的に識別します. タイトル、年、ID、言語のみが TMDB に送信されます。';

  @override
  String get metadataSaved => 'TMDB Configuration 保存';

  @override
  String get metadataCandidates => '仕事を選ぶ';

  @override
  String get metadataChooseChildren => 'シーズンとエピソードを選択';

  @override
  String get metadataConfirm => 'この試合を確認';

  @override
  String get metadataKeepLocks => '固定済みの情報、画像、再生位置、メディアのバージョンは保持されます。';

  @override
  String get metadataOverview => '概要';

  @override
  String get metadataOriginalTitle => 'オリジナルタイトル';

  @override
  String get metadataGenres => 'ジェンダー';

  @override
  String get metadataEdit => '情報を編集して固定';

  @override
  String get metadataRestore => '自動値の使用';

  @override
  String get metadataArtwork => '選ぶアートワーク';

  @override
  String get metadataArtworkLocked => 'アーティストロック';

  @override
  String get metadataReset => '試合リセット';

  @override
  String get metadataResetDescription =>
      '取り込んだ情報と照合結果を削除します。手動編集、固定済みの画像、再生データは保持されます。';

  @override
  String get metadataClearCache => 'Clear Artwork Cache について';

  @override
  String get metadataBatch => '図書館メタデータの輸入';

  @override
  String get metadataBatchDone =>
      '図書館メタデータのインポートが完了しました. See each item for status.';

  @override
  String get metadataUnmatched => 'No matching metadata found メタデータが見つかりませんでした';

  @override
  String get metadataAwaiting => '試合を選択';

  @override
  String get metadataCompleted => 'メタデータを保存しました';

  @override
  String get metadataCancelled => 'キャンセルまたは中断;保存された情報は保存されます。';

  @override
  String get metadataBusy => 'メタデータを見ると、';

  @override
  String get metadataNotStarted => '未識別';

  @override
  String get metadataFailed => 'メタデータは読み取れなかった. 既存のメディアは利用可能である。';

  @override
  String get metadataConflict => 'メディアの詳細は、異なるタイトルを指します. 適切なマッチを選択します。';

  @override
  String get metadataStale => '検索結果が変更されました 検索結果を再度検索';

  @override
  String get metadataAuth => '有効なTMDBの読み取りアクセストークンを設定してください。';

  @override
  String get metadataOffline => 'ネットワークリクエストが失敗しました. 接続したときにリリースしてください。';

  @override
  String get metadataPermission => '源はこの添付書を読み取ることを許さない。';

  @override
  String get metadataRateLimited => 'TMDB リクエストが多すぎます 後で再度お試しください。';

  @override
  String get metadataMissingSource => '消えたファイルの源泉';

  @override
  String get metadataForgetToken => 'TMDB トークン削除';

  @override
  String get metadataTokenSaved => 'TMDB トークンがこのデバイスに保存されました。';

  @override
  String get metadataTokenMissing => 'TMDB トークン設定';

  @override
  String get metadataTokenStatusSaved => '保存済み';

  @override
  String get metadataTokenStatusMissing => '設定なし';

  @override
  String get metadataSearch => '検索結果 TMDB';

  @override
  String get aiAssistant => 'アシスタント';

  @override
  String get aiPrivacyNotice =>
      'メッセージ、選択したコンテキスト、およびツールの結果は、設定したモデルプロバイダーに送信されます。';

  @override
  String get aiWelcome => 'メディアを見つけ、視聴を続けるか、再生を制御するようにお願いします。';

  @override
  String get aiYou => 'あなた';

  @override
  String get aiToolResult => 'ツール 結果';

  @override
  String get aiConfirmAction => 'この変更を確認';

  @override
  String get aiApprove => '承認';

  @override
  String get aiInputHint => '何を観たいのか?';

  @override
  String get aiStop => '生産停止';

  @override
  String get aiSend => '送る';

  @override
  String get aiToolFailed => 'Tool 未完成';

  @override
  String get aiConfigureFirst => 'モデル設定で、API URL モデル名と API キーを入力します。';

  @override
  String get aiSendFailed => '送信できません. 入力の長さを確認し、再度お試しください。';

  @override
  String get aiCancelled => '完成した作業が停止し、完成した作業が保存されます。';

  @override
  String get aiTimeout => '注文が完了しましたが、完了した作業が保存されます。';

  @override
  String get aiBudgetReached => 'ターン制限が達成され、完成した結果が保持されます。';

  @override
  String get aiProviderFailed =>
      'モデルリクエストが失敗しました。あなたのAPIキー、URL、およびモデルをチェックします。';

  @override
  String get aiInterrupted => 'アプリはこれが終了する前に閉じられました. アクションは再度実行されません。';

  @override
  String aiTokenUsage(int count) {
    return 'レポートされたトークン: $count';
  }

  @override
  String get aiModelSettings => 'モデル設定';

  @override
  String get aiProviderDescription => 'OpenAI-compatible API キーはこのデバイスに保存されます。';

  @override
  String get aiEndpoint => 'API URL';

  @override
  String get aiModel => 'モデル名';

  @override
  String get aiApiKey => 'API キー';

  @override
  String get aiKeyRequired => 'API キーを入力する';

  @override
  String get aiKeySaved =>
      'Leave blank to keep the saved key. 保存されたキーを保持するために空のままにします。';

  @override
  String get aiSaveFailed =>
      '保存できません. Configuration and credential store access を確認します。';

  @override
  String aiExecuting(String name) {
    return '$name はじまり';
  }

  @override
  String get aiAuthenticationFailed =>
      '認証できない あなたの API キーと URL キーが同じプロバイダーから来ていることを確認してください。';

  @override
  String get aiRateLimited => 'プロバイダの料金制限が達しました. 後で再度お試しください.';

  @override
  String get aiRequestRateLimited => 'リクエストが頻繁すぎるので、ちょっと待って、もう一度試してみてください。';

  @override
  String get aiDailyQuotaExceeded =>
      '今日の無料配当は使われてしまい、明日また試してみるか、設定で自分のモデルサービスを使用してください。';

  @override
  String get aiProviderBusy => 'サービスが忙しいので、後で再度お試しください。';

  @override
  String get aiProtocolMismatch => 'この API URL モデルまたはモデルは、このリクエストをサポートしていません。';

  @override
  String get aiTextToolCall =>
      'モデルは、リトリの後にまだテキストとしてツールの呼び出しを返しました。 モデルとAPIのサポートツールの呼び出しを確認してください。';

  @override
  String get metadataAutomaticQueued => 'アイデンティティーのためのカバー';

  @override
  String get metadataAutomaticWaitingConfig =>
      '正規の TMDB トークンを追加して、自動的にメディア情報を検索します。 ローカル NFO インポートと再生はまだ利用可能です。';

  @override
  String get metadataAutomaticRetry => 'Retry Unfinished Lookups(未完成のロックアップ)';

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
  String get fileSources => 'ファイル源';

  @override
  String get nameFileSource => 'Name this file source このファイルの名前';

  @override
  String get fileSourceEnable => '可能な';

  @override
  String get fileSourceDisable => '障害者';

  @override
  String get fileSourceDisabled => '障害者';

  @override
  String get noFileSources => 'まだファイル源はありません. フォルダを追加してライブラリを構築します。';

  @override
  String get removeFileSourceConfirm => 'このファイル源を削除する';

  @override
  String get libraryEmptyNoMedia => 'メディアが見つかりませんでした. 再スキャンまたはファイル名を確認します。';

  @override
  String get chooseFolderDescription =>
      'ファイルソースとして使うフォルダーを選択してください。スキャンすると、ファイルをダウンロードせずにライブラリにメディアを追加できます。';

  @override
  String get confirmFolder => 'このフォルダーを使用する';

  @override
  String get libraryNoFileSources => 'ファイル ソースはありません. フォルダをソースの下で接続に追加します。';

  @override
  String get sourceTabConnections => 'コネクション';

  @override
  String get sourceTabFileSources => 'ファイルソース';

  @override
  String get aiNewChat => '新しい会話';

  @override
  String get aiChatHistory => '会話';

  @override
  String get aiShowMedia => 'ホーム > コンテンツ';

  @override
  String get aiExpandChat => 'ホーム > Expand';

  @override
  String get aiLatest => 'Back to 最新';

  @override
  String get aiDraftNext => '次のメッセージを書くことができます(次のメッセージを書くことができます)。';

  @override
  String get aiSuggestMedia => '映画を見つける手助け';

  @override
  String get aiSuggestResume => 'どこに捨てたのか。';

  @override
  String get aiToolPreparing => '準備';

  @override
  String get aiToolRunning => '走る';

  @override
  String get aiToolWaiting => '確認を待つ';

  @override
  String get aiToolSucceeded => '完成';

  @override
  String get aiToolCancelled => '未実施またはキャンセル';

  @override
  String get aiActionExpired => 'このアクションはもう利用できません. 再度選択します。';

  @override
  String get aiRemoteImageBlocked => '外部画像を読み込んでいません';

  @override
  String get aiOpenLink => '外部リンクを開きますか？';

  @override
  String get aiLinkBlocked => 'このリンクは開けられない。';

  @override
  String get aiTaskSubmitted => '提出された課題';

  @override
  String get aiPartialFailure => 'いくつかのソースが利用できません。';

  @override
  String get aiMoreResults => '他のページを見るようにお願いします。';

  @override
  String get aiNoResults => '合致しない結果';

  @override
  String get aiUntitledChat => '新しい会話';

  @override
  String get aiHistoryEmpty => 'まだ会話なし';

  @override
  String get aiReplying => '返事...';

  @override
  String get aiToolSummary => '活動と結果は地域サービスから来る。';

  @override
  String get aiEarlier => '以前のメッセージをロード';

  @override
  String get anonymousHelp => 'ユーザー名とパスワードを空のままにし、匿名のアクセスのために。';

  @override
  String get s3AccessKey => 'アクセスキー ID';

  @override
  String get s3SecretKey => '秘密アクセスキー';

  @override
  String get s3AnonymousHelp => '公共のカートは鍵を必要としない。';

  @override
  String get s3Region => 'エリア(オプション、デフォルト US-East-1)';

  @override
  String get s3PathHint => 'bucket/optional-prefix, e.g. media/movies など';

  @override
  String get remotePathHint =>
      'e.g. media/movies; leave blank for the root. メディア/映画を例にします。';

  @override
  String get dlnaSearch => '地元ネットワーク検索';

  @override
  String get dlnaSearching => '検索...';

  @override
  String get dlnaNoDevices => 'メディアサーバーが見つかりませんでした. デバイス説明URLを手動で入力できます。';

  @override
  String get dlnaDevice => 'デバイス';

  @override
  String get dlnaAddress => 'デバイス説明 URL';

  @override
  String get dlnaAddressHelp => '発見されたデバイスを選択したときに記入され、手動で入力することもできます。';

  @override
  String get aiOpenExternal => 'オープンリンク';

  @override
  String get serverBrowseAll => 'すべて';

  @override
  String get serverUnavailable => 'このサーバーにアクセスできません。';

  @override
  String get serverEmpty => 'まだ何もここに';

  @override
  String get serverLoadMore => 'Load More';

  @override
  String get localLibrary => '地元図書館';

  @override
  String get remoteHomeAccess => 'ホーム > Remote Access';

  @override
  String get remoteProxy => 'プロキシ (frpc proxy)';

  @override
  String get remoteNoProxies =>
      '利用できるリモートサービスがありません。「設定」→「共有スペース」でスペースに参加し、リモートサービスを更新してください。';

  @override
  String remoteProxyMissing(String name) {
    return '$name(アプリ設定で欠けている)';
  }

  @override
  String get remoteLanAddress => 'LAN HTTPS アドレス';

  @override
  String get remoteLanFingerprint => 'LAN サービス証明書 SHA-256';

  @override
  String get remoteLanIdentityHelp => '64 桁のヘクサデシマル指紋を信頼できるチャンネルで確認する。';

  @override
  String get remoteAutomatic => '自動:検証 LAN 、その他リモート';

  @override
  String get remoteLocalOnly => 'LAN たったの';

  @override
  String get remoteRemoteOnly => '遠隔のみ';

  @override
  String get developerMode => '開発者 ファッション';

  @override
  String get developerModeDescription => 'デバッグツールを表示する';

  @override
  String get debugToolsSwitch => 'Debug ツール';

  @override
  String get developerEntryUnlocked => '設定に開発者向けの項目が表示されるようになりました。';

  @override
  String get developerEntryAlreadyUnlocked => '開発者入力が既に表示されています。';

  @override
  String developerUnlockRemaining(int count) {
    return 'あと$count回タップすると開発者向けメニューが表示されます';
  }

  @override
  String get metadataConfigureInSettings =>
      '検索するには「設定」→「TMDB」で読み取りアクセストークンを追加してください。';

  @override
  String get scrapeManagement => '輸入メディア情報';

  @override
  String get scrapedCount => 'Imported Info を含むアイテム';

  @override
  String scrapedCountValue(int count) {
    return '$count件の商品';
  }

  @override
  String get scrapeStorage => '使用する倉庫';

  @override
  String scrapeStorageDetail(String database, String artwork) {
    return 'データベース $database · 画像キャッシュ $artwork';
  }

  @override
  String get scrapeLoading => '計算...';

  @override
  String get scrapeClear => 'Clear Imported Media Info を参照';

  @override
  String get scrapeClearHint => 'TMDBやNFOから取得した情報と、キャッシュされたポスターを削除します。';

  @override
  String get scrapeClearTitle => '輸入メディア情報は?';

  @override
  String get scrapeClearDescription =>
      'TMDBとNFOの情報、照合結果、ダウンロードしたポスターを完全に削除します。動画ファイル、再生位置、サーバーが提供した情報、編集内容は保持されます。TMDBが設定されている場合は自動検索が再開されます。';

  @override
  String get scrapeCleared => 'メディア情報がクリアされました。';

  @override
  String get scrapeClearFailed => 'わかりませんので、後で再度お試しください。';

  @override
  String get artworkCacheLimit => '画像キャッシュ制限';

  @override
  String get artworkCacheLimitDescription =>
      '最古のダウンロードを完全にダウンロードすると削除します ロックされた画像は保存されます。';

  @override
  String get metadataProgressDone => 'メディア全般検索';

  @override
  String get edit => '編集';

  @override
  String get refresh => 'リフレッシュ';

  @override
  String get addFileSourceShort => '追加フォルダー';

  @override
  String shelfViewAll(int count) {
    return 'すべて $count';
  }

  @override
  String get recentlyAdded => '最近追加';

  @override
  String get homeFeatured => 'おすすめ';

  @override
  String get homeHeroDetails => '詳細';

  @override
  String get detailResume => '概要';

  @override
  String detailResumeEpisode(int season, int episode) {
    return 'シーズン$season · 第$episode話の続き';
  }

  @override
  String detailPlayEpisode(int season, int episode) {
    return 'シーズン$season · 第$episode話を再生';
  }

  @override
  String detailMinutesLeft(int n) {
    return '$n 残り時間';
  }

  @override
  String detailVersionTag(String tag) {
    return 'バージョン $tag';
  }

  @override
  String get detailStarring => '出演';

  @override
  String get detailSource => '源泉';

  @override
  String get detailMore => 'もっと';

  @override
  String get tvShows => 'TV ショー';

  @override
  String seasonCount(int n) {
    return '$nシーズン';
  }

  @override
  String seasonEpisodeShort(int season, int episode) {
    return 'S$season 第$episode話';
  }

  @override
  String get detailCastAndCrew => 'キャストとスタッフ';

  @override
  String get detailGenres => 'ジェンダー';

  @override
  String get detailCollection => 'コレクション';

  @override
  String get detailVersions => 'バージョン';

  @override
  String get detailViewAll => 'すべてを見る';

  @override
  String get detailScrollStart => 'Back to スタート';

  @override
  String get detailScrollEnd => '末尾へ移動';

  @override
  String detailEpisodeCount(int count) {
    return '全$count話';
  }

  @override
  String detailMovieCount(int n) {
    return '$n 映画';
  }

  @override
  String detailRuntime(int n) {
    return '$n 時間';
  }

  @override
  String get markWatched => 'マーク見てた';

  @override
  String get markUnwatched => 'Mark as Unwatched(マークは無視)';

  @override
  String get aiMore => 'もっと';

  @override
  String get aiGreeting => '今夜は何を観たいですか?';

  @override
  String get aiSuggestTonight => '今夜の映画をおすすめします♪';

  @override
  String get aiSuggestContinue => 'Continue What I Was Watching 見ていたことを続ける';

  @override
  String get aiSuggestSciFi => '私の図書館にどんなSci-Fiがあるの?';

  @override
  String get aiTestConnection => '接続テスト';

  @override
  String get aiCheckingConnection => '接続テスト...';

  @override
  String get aiConnectionOk => '接続テストが完了しました(まだ保存されていません)。';

  @override
  String get aiConnectionOkNoTools => '接続テストは、ツールサポートなしで完了しました(まだ保存されていません)。';

  @override
  String get aiInvalidSettings => '正規の HTTPS API URL とモデル名を入力します。';

  @override
  String get remoteConnectionMode => 'コネクションモード';

  @override
  String get ffmpegSnapshotDebug => 'FFmpeg スナップショットデバッグ';

  @override
  String get ffmpegSnapshotAgain => 'もう一つ取る';

  @override
  String ffmpegSnapshotAt(String time, String duration) {
    return 'フレーム番号 $time of $duration';
  }

  @override
  String ffmpegSnapshotFailed(String reason) {
    return 'スナップショットが失敗した($reason)';
  }

  @override
  String get ffmpegUnavailable => 'FFmpeg プロセッサはこのバージョンでは利用できません。';

  @override
  String get asrDebugTitle => 'オーディオ&サブタイトル debug';

  @override
  String get asrChooseEpisode => 'エピソードを選択する';

  @override
  String get asrSectionResource => '現在の資源';

  @override
  String get asrSectionInput => '入力';

  @override
  String get asrSectionBackend => '認定';

  @override
  String get asrSectionActions => 'アクション';

  @override
  String get asrSectionStatus => 'ステータス';

  @override
  String get asrSectionAudio => 'オーディオ結果';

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
  String get asrUnknown => '未知の';

  @override
  String get asrStart => 'スタート(s または mm:ss)';

  @override
  String get asrEnd => 'エンド(s または mm:ss)';

  @override
  String get asrWhole => '全エピソード';

  @override
  String get asrRangeHint => '最初の 60 秒が選択されます. すべてを処理するために全エピソードを選択します。';

  @override
  String get asrWholeUnavailable => '期間は不明です. プロセスする範囲を選択します。';

  @override
  String get asrRangeInvalid => '開始後の終了時間とビデオの期間内を選択します。';

  @override
  String asrChannels(int n) {
    return '$nチャンネル';
  }

  @override
  String get asrNotDecodable => 'デコードできない';

  @override
  String get asrEmbedded => 'デバイス';

  @override
  String get asrHttp => 'HTTP サービス';

  @override
  String get asrNoBackends => '認証サービスまたはモデルを設定します。';

  @override
  String get asrChecking => 'チェック...';

  @override
  String asrBackendReady(String engine, String revision) {
    return '$engine モデル $revision';
  }

  @override
  String asrBackendUnavailable(String reason) {
    return '未使用: $reason';
  }

  @override
  String get asrExtractOnly => 'オーディオ オリジナルタイトル Only Audio';

  @override
  String get asrExtractAndTranscribe => 'オーディオを抽出し、サブタイトルを作成する';

  @override
  String get asrStagePreparing => 'メディアの準備';

  @override
  String get asrStageExtracting => 'オーディオ抽出';

  @override
  String get asrStageUploading => 'アップロード';

  @override
  String get asrStageQueued => 'ケータイ';

  @override
  String get asrStageTranscribing => '翻訳スピーチ';

  @override
  String get asrStageFormatting => 'Subtitlesの構築';

  @override
  String get asrCancelling => 'キャンセル...';

  @override
  String get asrCancelled => 'キャンセル';

  @override
  String get asrSucceeded => '終了';

  @override
  String asrFailed(String reason) {
    return '出演数:$reason';
  }

  @override
  String get asrAudioTrack => 'トラック';

  @override
  String get asrAudioFormat => 'フォーマット';

  @override
  String get asrAudioSize => 'サイズ';

  @override
  String get asrAudioReused => 'Matching extraction からオーディオを使用する';

  @override
  String get asrNoSpeech => 'この範囲で認められたスピーチはありません。';

  @override
  String get asrWholeResult => '全エピソード';

  @override
  String asrPartialResult(String start, String end) {
    return '選択範囲: $start - $end';
  }

  @override
  String get asrSave => '字幕を保存';

  @override
  String get asrExport => '輸出...';

  @override
  String get asrExported => '輸出する';

  @override
  String get asrSaved => '保存. サブタイトルのリストで「認識」を検索します。';

  @override
  String get asrSavedPartial => 'この範囲を保存しました. サブタイトルリストで「認められた」を検索します。';

  @override
  String get asrSaveHint => '出る前に保存して新しいサブタイトルを保存します。既存のサブタイトルと再生は同じです。';

  @override
  String get asrTaskId => 'タスク ID';

  @override
  String get asrBackendLabel => 'バックエンド';

  @override
  String get asrModel => 'モデル';

  @override
  String get asrEngine => 'エンジン';

  @override
  String get asrLanguage => '言語(auto / zh / en ...)';

  @override
  String get asrRemoteJob => '遠隔仕事';

  @override
  String get asrError => 'エラー';

  @override
  String get asrContinue => '続ける';

  @override
  String get asrWholeTitle => '動画を完全に処理する?';

  @override
  String asrWholeBody(String duration, String size) {
    return '時間 $duration オーディオの約 $size 時間がかかる可能性があります。';
  }

  @override
  String get asrUploadTitle => 'オーディオを認識サービスにアップロードしますか?';

  @override
  String asrUploadBody(String host, String range, String insecure) {
    return '$rangeの音声が$hostにアップロードされます。$insecure';
  }

  @override
  String get asrUploadInsecure => 'このサービスは HTTP を使用しますので、オーディオは暗号化されずに移動します。';

  @override
  String get asrUploadAllow => 'アップロード 許可';

  @override
  String get asrUploadAuthorized => 'アップロード許可';

  @override
  String get asrErrorNoAudio => 'このファイルにはオーディオトラックがありません。';

  @override
  String get asrErrorDurationUnknown => '期間不明';

  @override
  String get asrErrorModelMissing => 'モデルがインストールされていない。';

  @override
  String get asrErrorEngineUnavailable => 'このデバイスでは端末内の音声認識を利用できません。';

  @override
  String get asrErrorUnreachable => 'サービスには届かない。';

  @override
  String get asrErrorUnauthorized => 'サービスにサインインできませんでした。アクセストークンを確認してください。';

  @override
  String get asrErrorUploadConsent => 'このサービスへのアップロードは許可されていません。';

  @override
  String get asrErrorTls => 'サービス証明書は確認できませんでした。';

  @override
  String get asrErrorRemoteStream => '現地ではまだこの情報源は読めません。';

  @override
  String get asrErrorTrackChanged => 'ファイルが変更されました. 再度オーディオ トラックを選択します。';

  @override
  String get asrSettingsTitle => 'スピーチ認証';

  @override
  String get asrModelFooter => 'OpenPlayX は、ファイルをまずチェックします。';

  @override
  String get asrModelDownload => 'ダウンロード';

  @override
  String asrModelDownloading(String done, String total) {
    return 'ダウンロード $done / $total';
  }

  @override
  String get asrModelDownloadFailed => 'ダウンロードまたはファイルの検証に失敗しました。';

  @override
  String get asrModelImport => '輸入ファイルモデル...';

  @override
  String get asrModelImportRejected => '未知のモデルファイル. サイズまたはチェック金額を確認します。';

  @override
  String get asrModelInstalled => '設置';

  @override
  String get asrModelInUse => '使用中 使用中';

  @override
  String get asrModelNotInstalled => '未設置';

  @override
  String get asrModelUse => '利用';

  @override
  String get asrModelRemove => '削除';

  @override
  String get asrServicesTitle => '認証サービス';

  @override
  String get asrAddService => 'HTTP サービス';

  @override
  String get asrEditService => 'サービスを編集';

  @override
  String get asrRemoveService => '削除';

  @override
  String get asrServicePrivacy => 'あなたの許可を得てオーディオをアップロードし、ビデオリンクとNASの認証を除く。';

  @override
  String get asrServiceName => '名称';

  @override
  String get asrServiceUrl => 'サービス URL';

  @override
  String get asrServiceToken => 'アクセストークン';

  @override
  String get asrServiceUrlInvalid =>
      '認証情報を含まない https:// URLを入力してください。http:// は下の設定で許可した場合にのみ使えます。';

  @override
  String get asrServiceInvalid => 'モデルと言語をチェック';

  @override
  String get asrAllowHttp => 'Allow plain HTTP (LAN のみ)';

  @override
  String get asrAllowHttpHint =>
      'オーディオは暗号化されずに移動します。HTTPS証明書のチェックは決して無効ではありません。';

  @override
  String get asrInstallModel => 'モデルをインストールまたは選択';

  @override
  String get asrRecheck => '再度チェック';

  @override
  String asrTranscribeBlocked(String reason) {
    return '未確認: $reason';
  }

  @override
  String get embeddedSubtitles => 'サブタイトル Subtitles';

  @override
  String get externalSubtitles => '外部サブタイトル';

  @override
  String get recognizedSubtitles => '認められたサブタイトル';

  @override
  String get recognizedSubtitleBadge => '認定';

  @override
  String recognizedSubtitleTitle(String time) {
    return '$time 救い主';
  }

  @override
  String recognizedSubtitlePartial(String start, String end) {
    return 'シェア $start - $end';
  }

  @override
  String get recognizedSubtitleFull => '全エピソード';

  @override
  String get addSourceConnection => 'リンク追加';

  @override
  String get sourcesDescription => 'サーバー、クラウドドライブ、またはフォルダーを接続します。';

  @override
  String sourceActions(String name) {
    return '$nameの操作';
  }

  @override
  String get browseSourceFiles => 'ブラウスファイル';

  @override
  String get sourceAwaitingVerification => '確認待ち';

  @override
  String sourceFileCount(int count) {
    return '$count ファイルソース';
  }

  @override
  String get sourceRootFolder => '最上位のフォルダー';

  @override
  String get rescanFileSource => '救出';

  @override
  String plAbASet(String time) {
    return 'タイトル : $time';
  }

  @override
  String get plAbClear => 'A-B ループ';

  @override
  String get plAbCleared => 'A-B ループクリア';

  @override
  String get plAbLoop => 'A-B ループ';

  @override
  String plAbLooping(String a, String b) {
    return 'ラウンド $a - $b';
  }

  @override
  String get plAbSetA => 'ポイントA';

  @override
  String get plAbSetB => 'ポイントB';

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
    return '$speedで早送り · 離すと元の速度に戻る';
  }

  @override
  String get plDelayHint => 'ポジティブな値は、後でオーディオを再生するか、サブタイトルを表示します。';

  @override
  String get plExitFullscreen => '完全スクリーン外出';

  @override
  String get plFaster => '早い';

  @override
  String get plFitBest => 'ベストフィット';

  @override
  String get plFitFill => 'フィール';

  @override
  String get plFitMode => '画像サイズ';

  @override
  String get plFitOriginal => 'オリジナルサイズ';

  @override
  String get plFullscreen => '完全スクリーン';

  @override
  String get plGo => '行こう';

  @override
  String get plInfo => 'INFO';

  @override
  String get plInfoDuration => '長さ';

  @override
  String get plInfoResolution => '決議案';

  @override
  String get plInfoTitle => 'タイトル';

  @override
  String get plJumpBackMedium => '戻る 1分';

  @override
  String get plJumpExtraShort => 'ジャンプ 3秒';

  @override
  String get plJumpForwardMedium => '1分前後';

  @override
  String get plJumpLong => 'ジャンプ 5分';

  @override
  String plJumpSeconds(String seconds) {
    return '$seconds秒';
  }

  @override
  String get plJumpToTime => '指定した時間に移動';

  @override
  String get plJumpToTimeInvalid => '1:23:45 または 12:30 のような時間を入力します。';

  @override
  String get plLoadSubtitle => 'サブタイトルファイルをダウンロード...';

  @override
  String get plLockShort => 'ロック';

  @override
  String get plMediaInfo => 'メディア情報';

  @override
  String get plMenuAudio => '音声';

  @override
  String get plMenuPlayback => '再生';

  @override
  String get plMenuSubtitle => 'サブタイトル';

  @override
  String get plMenuVideo => 'ビデオ';

  @override
  String get plMenuView => '視点';

  @override
  String get plMute => 'ムート';

  @override
  String get plMuted => 'ムード';

  @override
  String get plNextAudioTrack => '次のオーディオ・トラック';

  @override
  String get plNextSubtitle => '次のサブタイトル';

  @override
  String get plNormalSpeed => '普通の速度';

  @override
  String get plOrientationShort => 'ルート';

  @override
  String get plPicture => '画像';

  @override
  String get plPictureAndSound => '画像&サウンド';

  @override
  String get plInvertColors => '色の逆転';

  @override
  String get plInvertColorsOn => 'オス';

  @override
  String get plInvertColorsOff => 'オフ';

  @override
  String get plInvertColorsUnavailable => '未利用';

  @override
  String get plInvertColorsFailed => 'ビデオの色の逆転を変えることはできません。';

  @override
  String get plRepeatMode => '繰り返し';

  @override
  String get plRepeatOff => '繰り返しなし';

  @override
  String get plRepeatOne => 'この項目を繰り返す';

  @override
  String get plReset => 'リセット';

  @override
  String get plSettingsAndEffects => '設定とエフェクト';

  @override
  String get plShortcuts => 'キーボードショートカット';

  @override
  String plShortcutJump(String time) {
    return '$time 移動';
  }

  @override
  String get plSpeedFine => '速度の微調整';

  @override
  String get plPreviousSubtitle => '前の字幕';

  @override
  String get plShortcutFocus => '次のコントロール';

  @override
  String get plShortcutClose => '1 階層閉じる / 戻る';

  @override
  String get plShortcutTimeline => 'タイムライン（先に Tab で選択）';

  @override
  String get plShortcutPreview => '位置をプレビュー';

  @override
  String get plShortcutEnds => '先頭 / 末尾をプレビュー';

  @override
  String get plShortcutCommit => 'プレビュー位置へ移動';

  @override
  String get plShortcutDiscard => 'プレビューを取り消す';

  @override
  String get plShowPosition => 'ポジション展示';

  @override
  String get plSleepEndOfItem => '終点のポイント';

  @override
  String get plSleepFinished => 'スリープタイマーで再生を一時停止しました。';

  @override
  String plSleepMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String get plSleepOff => 'オフ';

  @override
  String get plSleepShort => '眠り';

  @override
  String get plSleepTimer => '睡眠時間';

  @override
  String get plSlideToUnlock => 'Slide right to unlock をクリックする';

  @override
  String get plSlower => 'ゆっくり';

  @override
  String get plSnapshot => 'スナップショット';

  @override
  String get plSnapshotFailed => 'スナップショットを保存できない';

  @override
  String plSnapshotSaved(String path) {
    return '保存されたスナップショット: $path';
  }

  @override
  String get plSpeedShort => 'スピード';

  @override
  String get plStatistics => '統計';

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
  String get plDecodingUnknown => '未知の';

  @override
  String get plStatsFrames => 'フレーム：表示数／欠落数';

  @override
  String get plStatsInput => '入力ビットレート';

  @override
  String get plStatsOverlay => '統計を重ねて表示';

  @override
  String get plStatsRead => '読み取り速度';

  @override
  String get plStop => '止む';

  @override
  String get plSubtitleDelay => 'サブタイトル 遅刻';

  @override
  String get plSync => '同期';

  @override
  String get plTimeTooltip => 'クリック：全体時間と残り時間を切り替え · ダブルクリック：時間を指定して移動';

  @override
  String get plToggleControls => 'Show/Hide コントロール';

  @override
  String get plToggleSubtitles => 'サブタイトル ON/OFF';

  @override
  String get plTrackAudio => '音声';

  @override
  String get plTracks => 'オーディオ&サブタイトル';

  @override
  String get plTracksShort => 'トラック';

  @override
  String get plTrackSubtitle => '字幕';

  @override
  String get plTrackVideo => 'ビデオ';

  @override
  String get plUnsupported => 'このプレーヤーでは利用できません';

  @override
  String get plZoom => 'ゾウム';

  @override
  String get plZoomOriginal => 'オリジナル';

  @override
  String get plMenuPlaybackControl => '再生操作';

  @override
  String plBoostingShort(String speed) {
    return '$speed 早速進む';
  }

  @override
  String get plSeekWaiting => '移動中…';

  @override
  String get plSeekBuffering => 'バッファ中…';

  @override
  String get plSeekFailed => '移動できませんでした';

  @override
  String get plSeekTimedOut => '移動がタイムアウトしました';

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
  String get plSwipeUpToLock => 'Swipe up to lock ロック';

  @override
  String plSpeedLocked(String speed) {
    return 'スピードロック $speed';
  }

  @override
  String get plExternalSubtitleShort => '+ 外部';

  @override
  String get listSeparator => '、';

  @override
  String get remoteAccess => '遠隔アクセス';

  @override
  String get remoteHomeAndRoutes => 'ホーム&接続ルート';

  @override
  String get remoteImportTitle => 'リモートコンフィギュレーション';

  @override
  String get remoteImportFooter =>
      'Relay によってエクスポートされた App 構成を挿入します. It takes effect immediately after import.';

  @override
  String get remoteImportPlaceholder => 'アプリ構成 JSON';

  @override
  String get remoteImport => '輸入';

  @override
  String get remoteImporting => '輸入...';

  @override
  String get remoteImported => '輸入・適用';

  @override
  String get remoteClearConfirmTitle => '遠隔設定は?';

  @override
  String get remoteClearConfirmMessage =>
      'このデバイスからリモート構成と認証を削除します。リモートアクセスを復元するために、再度インポートします。';

  @override
  String get remoteClear => '明るい';

  @override
  String get remoteClearing => '清掃...';

  @override
  String get remoteCleared => '遠隔設定がクリア';

  @override
  String get remoteNotImported => 'まだ輸入されていない';

  @override
  String get remoteNotImportedHint => '「Import」をタップして、リモート構成を追加します。';

  @override
  String get remoteServerName => 'サーバー名';

  @override
  String get remoteCredentials => '認証情報';

  @override
  String get remoteCredentialsSecure => 'システムの安全な貯蔵庫に保存';

  @override
  String get remoteProxyUnused => 'どの情報源からも使われていない';

  @override
  String remoteProxyUsedBy(String sources) {
    return 'ソース: $sources';
  }

  @override
  String remoteProxyPort(int port) {
    return 'ポート $port';
  }

  @override
  String get remoteConnectionDetails => '接続詳細';

  @override
  String get remoteRelayServer => 'リレーサーバー';

  @override
  String get remoteRelayFooter =>
      'アプリ全体がこの接続を共有しています. 認証情報はシステムのセキュアなストレージに保管されます。';

  @override
  String get remoteAvailableServices => '利用できるサービス';

  @override
  String get remoteAvailableServicesFooter =>
      '現在のスペースが提供するサービスです。「ソースを編集」→「自宅へのリモートアクセス」でサービスを選択してください。';

  @override
  String get remoteNeedsAttention => '対応が必要';

  @override
  String get remoteSourceProxyMissing => 'このスペースでは、このサービスにリモートアクセスできません。';

  @override
  String get statusConfigured => '構成';

  @override
  String get statusNotConfigured => '非構成';

  @override
  String get statusAvailable => '利用可能';

  @override
  String get statusUnavailable => '未利用';

  @override
  String get plgGroupModel => 'モデル';

  @override
  String get plgGroupExternal => '外部能力';

  @override
  String get plgGroupBuiltIn => '構築能力';

  @override
  String get plgGroupModelDescription => 'エージェントが使用するモデルを設定する';

  @override
  String get plgGroupExternalDescription =>
      'Self-hosted or cloud services you add. (あなたが追加する自社ホスティングまたはクラウドサービス)';

  @override
  String get plgGroupBuiltInDescription => 'App を搭載した船舶、すべてデフォルトで開く';

  @override
  String plgCount(int count) {
    return '$count';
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
  String get plgExternalHint => 'アドレスとトークンを入力して、自動的にサービスを検出し、設定します。';

  @override
  String get plgExternalEmpty => 'まだ外部サービスなし';

  @override
  String get extConfigureTitle => '外部能力の確立';

  @override
  String plgBuiltInHint(int count) {
    return '$count 内蔵機能. 内蔵サポートは、このアプリが機能を提供していることを意味します; リモート ソースはまだ接続の検証が必要です。';
  }

  @override
  String plgShowUnconfigured(int count) {
    return '表示 $count 未設定';
  }

  @override
  String get plgHideUnconfigured => 'Hide Not Configured コピー';

  @override
  String get plgNoneConfigured => 'まだ何も設定されていません';

  @override
  String plgGroupEmpty(String group) {
    return '$group まだまだ';
  }

  @override
  String get plgNoAssistant => 'このビルドには AI アシスタントが含まれていません。';

  @override
  String get plgSelectForDetail => '詳細を見るために項目を選択する';

  @override
  String get plgDeviceUnsupported => 'このデバイスでサポートされていない';

  @override
  String get plgTemporarilyUnavailable => '暫定的に利用不可';

  @override
  String get plgDisabled => 'プラグイン 障害者';

  @override
  String plgDisableConfirmTitle(String name) {
    return '「$name」を無効にします。';
  }

  @override
  String get plgImpactIntro =>
      '新たな呼び出しはすぐにブロックされます。インスタンス設定、生成されたサブタイトル、および履歴は保存されます。';

  @override
  String plgImpactPlaying(int count) {
    return '$count プレイセッションは再生が終了するまで続いて、その後、その接続を解放します。';
  }

  @override
  String plgImpactRunning(int count) {
    return '$count 実行リクエストは、終了時にリリースされます。';
  }

  @override
  String plgImpactInstances(String instances) {
    return '受講者数:$instances名';
  }

  @override
  String get actionFailedRetry => '何かが間違ったので、もう一度お試しください。';

  @override
  String get plgUnavailableReason => 'なぜ、非公開なのか';

  @override
  String get plgSwitch => 'プラグイン スイッチ';

  @override
  String get plgSwitchOn => '新たな呼び出しを受け入れる';

  @override
  String get plgSwitchOff => '新たな呼び出しがブロックされ、インスタンス設定が保持されます。';

  @override
  String get plgLocation => '走る場所';

  @override
  String get plgLocationDevice => 'Run on this device このデバイスで';

  @override
  String get plgLocationNetwork => 'アプリは、このデバイスから設定したストレージに接続します。';

  @override
  String get plgLocationSelfHosted =>
      'アプリはこのデバイスでアダプタを実行します; 作業は、設定したサーバーで行われます';

  @override
  String get plgLocationCloudApi => 'アプリはこのデバイスからクラウド API を呼び出す';

  @override
  String get plgDependencies => '依存性';

  @override
  String plgDependency(String name, String status) {
    return '$name（$status）';
  }

  @override
  String get plgCapabilities => '能力';

  @override
  String get plgCapabilitiesFooter => 'このプラグインが実際に実装する方法のみがリストに記載されています。';

  @override
  String plgInstancesTitle(int count) {
    return 'コンピュータ($count)';
  }

  @override
  String plgInstanceBusy(int playing, int running) {
    return '使用中: $playing プレイ · $running リクエスト';
  }

  @override
  String get plgNoInstances => '接続なし';

  @override
  String get plgOpenSettings => '設定を開く';

  @override
  String get plgManageSources => 'コネクション管理';

  @override
  String get plgRuntime => '状態と診断';

  @override
  String plgRevisions(String saved, String applied) {
    return '保存された修正 $saved · 効力 $applied';
  }

  @override
  String get plgNotApplied => 'まだない';

  @override
  String get plgPendingApply => '新しい設定が待機中; 古い修正はまだ進行中の通話にサービスしています。';

  @override
  String plgActivity(int playing, int running) {
    return 'アクティブ再生 $playing · 実行リクエスト $running';
  }

  @override
  String plgLastError(String code) {
    return '最後のエラー: $code';
  }

  @override
  String get plgRefreshStatus => '状態を更新';

  @override
  String get plgCopyDiagnostics => 'コピー編集診断';

  @override
  String get plgCopyDiagnosticsHint => 'アドレス、アカウント、パス、キーなし';

  @override
  String get plgDiagnosticsCopied => '診断コピー';

  @override
  String get extConnectionOk => 'コネクタ OK';

  @override
  String extRemoveConfirmTitle(String name) {
    return '「$name」を削除する';
  }

  @override
  String get extRemoveConfirmMessage =>
      'これにより、アドレスとトークンがアプリから削除されます. Server data remains as it is.';

  @override
  String get extNeedsRecheck => '使うにはツール一覧を更新してください。';

  @override
  String extToolAiUnavailable(String problem) {
    return 'AI: $problem で利用できません。';
  }

  @override
  String get extToolNeedsConfirm => 'まずは確認を求める';

  @override
  String get extAiServiceUnavailable => 'サービスは利用できませんので、AIは今すぐ呼び出せません';

  @override
  String get extAiNeedsRecheck => '「ツール一覧を更新」を選択して、ツールの詳細を読み込んでください。';

  @override
  String extAiSummary(int usable, int total) {
    return 'AI は $usable の $total ツールを使用できます。';
  }

  @override
  String get extRemoved => 'この外部能力は削除された。';

  @override
  String extVersion(String version) {
    return 'バージョン $version';
  }

  @override
  String get extAiCalls => 'AI 電話';

  @override
  String extToolsTitle(int count) {
    return 'トップ > ツール($count)';
  }

  @override
  String get extNoTools => 'ツールなし';

  @override
  String get extRecheck => 'ツール一覧を更新';

  @override
  String get extCheckAccess => 'サービスアクセスチェック';

  @override
  String get extConnecting => '接続・検出...';

  @override
  String extAdded(String name) {
    return '「$name」を追加する';
  }

  @override
  String get extConfigureFooter =>
      'サービスアドレスとトークンを入力します。アプリはMCPを使用してサービスのツールを検索します。';

  @override
  String get extOfficialProviders => '公式プロバイダー';

  @override
  String get extOfficialTvmaze => '検索 TV 番組と今後のエピソード. クエリはTVmazeに直接行きます。';

  @override
  String get extOfficialAnilist =>
      '公開アニメ情報を検索. Queries go directly to AniList. クエリは AniList に直接行きます。';

  @override
  String get extOfficialTavily => '自分のTavilyキーと割引でWebを検索します。';

  @override
  String get extOfficialEnable => '可能な';

  @override
  String get extOfficialConnectTavily => 'タヴィリーの接続';

  @override
  String get extOfficialGetKey => 'API キーを取得する';

  @override
  String get extOfficialKey => 'タヴィリ API キー';

  @override
  String get extOfficialKeyNotice =>
      'OpenPlayX は、API キーを現在のアプリ セッションのみ保持します。アプリを終了した後、再度入力します。';

  @override
  String get tavilyGetKeyStep => 'Tavily API キー';

  @override
  String get tavilyGetKeyStepHint => 'Tavily ダッシュボードにログインし、あなたの API キーをコピーします。';

  @override
  String get tavilyConnectStep => '2.キーを押して接続する';

  @override
  String get tavilyConnectStepHint => 'キーを上記のフィールドに貼り付け、確認と接続を選択します。';

  @override
  String get extOfficialVerify => 'チェック&接続';

  @override
  String get extOfficialQuota => 'サービスはリクエスト制限または割合に達しました。後で再度お試しください。';

  @override
  String get extOfficialUpdateKey => 'API キーの更新';

  @override
  String get extOfficialEnableTvmaze => 'TVMAZE を可能にする';

  @override
  String get extOfficialEnableAnilist => 'アニメーション可能';

  @override
  String get extOfficialSearchTvmaze => 'テレビマジック検索';

  @override
  String get extOfficialSearchAnilist => 'アニメ検索';

  @override
  String get extOfficialSearchTavily => 'タヴィリー検索';

  @override
  String get extPresets => 'タイトル: OpenPlayX';

  @override
  String get extPresetHint => 'アドレスやトークンは必要ありません。';

  @override
  String get extServiceAddress => 'サービスアドレス';

  @override
  String get extAccessToken => 'アクセストークン';

  @override
  String get extNameOptional => '名称(オプション)';

  @override
  String get extDetected => '発見';

  @override
  String get extTools => 'ツール';

  @override
  String get extConnect => '接続&検出';

  @override
  String get scanStatusPending => 'スキャンしない';

  @override
  String get scanStatusScanning => 'スキャン';

  @override
  String get scanStatusDone => '完全スキャン';

  @override
  String get scanStatusFailed => 'スキャン失敗';

  @override
  String get scanStatusInterrupted => 'スキャン中断';

  @override
  String get scanRescanHint => 'もう一度スキャンしてください。';

  @override
  String get libraryDbTooNew => '図書館は新しいバージョンで作成されました. アプリを更新してください。';

  @override
  String get errConfigUnknownFields =>
      '構成には未知のフィールドが含まれていますが、元のフィールドは保持する必要があります。';

  @override
  String get errRemoteKinds => 'リモートアクセスは現在、Jellyfin、Emby、Plex、SMBをサポートしています。';

  @override
  String get errRemoteProtocolMismatch =>
      'リモート サービス プロトコルは一致しません SMB は現在リモート モードのみをサポートしています。';

  @override
  String get errConfigVersionNoOverwrite => '設定のバージョンに互換性がないため、上書きできません。';

  @override
  String get errAddressRequired => 'アドレスを入力してください。';

  @override
  String get errTimeoutConcurrency =>
      'リクエストのタイムアウトは1〜120秒、同時リクエスト数は1〜8に設定してください。';

  @override
  String get errScopeCount => '少なくとも 1 つのアクセス範囲を設定します; 最大 100 つの範囲と 100 つの除外。';

  @override
  String get errScopeRelative => '範囲と排除は根の中の相対的な道であり、絶対的な道は許されない。';

  @override
  String get errBrowseModeUnsupported => 'このプラグインは、このブラウザモードをサポートしません。';

  @override
  String get errNoSearchIndex => 'このプラグインはまだ検索や背景のインデックスを提供していません。';

  @override
  String get errLibraryNoDirPolicy => '図書館ソースは、フォルダー ポリシーをまだサポートしていません。';

  @override
  String get errChooseLocalFolder => '地元のフォルダーを選択してください。';

  @override
  String get errAddressRelativeSegments => 'アドレスには、相対的なパスセグメントが含まれません。';

  @override
  String get errInvalidServerAddress => '有効なサーバーアドレスを入力し、自分のフィールドに認証を置く。';

  @override
  String get errSmbAddressFormat =>
      'SMB は、標準ポート 445 を使用します: smb://host/share/optional-folder.';

  @override
  String errUserIdRequired(String kind) {
    return '$kind ユーザー ID を入力してください。';
  }

  @override
  String get errSftpUsernameRequired => 'SFTP ユーザ名を入力してください。';

  @override
  String get errServerAddressRequired => 'サーバーのアドレスを入力してください。';

  @override
  String get errInvalidHost => '正しい IP ホスト名またはサーバーアドレスを入力します。';

  @override
  String get errPortRange => 'ポートは 1 ～ 65535 でなければなりません。';

  @override
  String get errSmbPort =>
      '標準の SMB ポート 445 のみがサポートされています. アドレスを使用して、カスタム ポートがない場合、例えば 192.168.1.10 または smb://192.168.1.10/Movies を使用します。';

  @override
  String get errPathDots => '道は「」または「......」を含むことはできません。';

  @override
  String get errSignInFailed => 'アカウントとパスワードを確認するか、または再度認証します。';

  @override
  String get errAddressRedirected => 'アドレスをリダイレクトする. サーバーの実際の入力ポイントを入力します。';

  @override
  String get errCannotConnectService => 'サービスに接続できません. アドレスとネットワークを確認します。';

  @override
  String get errConnectTimeout => '接続が終了しましたので、再度お試しください。';

  @override
  String errKindUsernameRequired(String kind) {
    return '$kind ユーザ名を入力してください。';
  }

  @override
  String get errNoValidSignIn => 'サーバーは有効なログイン結果を返しませんでした。';

  @override
  String get errPlexSessionExpired => '再度、Plex にログインしてください。';

  @override
  String get errPlexServerUnreachable =>
      'この Plex サーバーに接続できません. オンラインであることを確認してください.';

  @override
  String errDlnaHttp(int status) {
    return 'DLNA デバイスリクエストが失敗しました(HTTP $status)。';
  }

  @override
  String get errDlnaForeignHost => 'DLNA デバイスは別のホストのアドレスを返しました。';

  @override
  String get errDlnaNotMediaServer =>
      'このデバイスはメディアサーバーではありません(コンテンツディレクトリサービスではありません)。';

  @override
  String get errChooseFolder => 'フォルダーを選択してください。';

  @override
  String get untitled => '無名';

  @override
  String get errChooseVideoOrAudio => 'ビデオまたはオーディオの項目を選択してください。';

  @override
  String get errNoPlayableAddress => 'この項目には、再生可能なアドレスがありません。';

  @override
  String get plexPartMedia => 'メディア';

  @override
  String get errPathOutsideRoot => 'パスは、構成されたルートの外側にあります。';

  @override
  String get errOutsideScope => 'このフォルダは、この接続がアクセスできる領域の外にあります。';

  @override
  String get errAttachmentTooLarge => '添付が大きすぎる';

  @override
  String errServiceAccessDenied(String service, int status) {
    return '$service アクセス拒否(HTTP $status) ユーザー名とパスワードを確認します。';
  }

  @override
  String get errFileNotFound => 'ファイルやフォルダは存在しません。';

  @override
  String errServiceRequestFailed(String service, int status) {
    return '$service リクエストが失敗しました(HTTP $status)。';
  }

  @override
  String get errFtpRefused => 'FTP サーバーが接続を拒否しました。';

  @override
  String get errFtpLogin => 'FTP ログインが失敗しました. ユーザー名とパスワードを確認します。';

  @override
  String get errFtpNoBinary => 'FTP サーバーは、バイナリー トランスファーをサポートしません。';

  @override
  String get errPathChars => 'サポートされていないキャラクターが含まれています。';

  @override
  String get errFtpNoPassive => 'FTP サーバーは、受動モードをサポートしません。';

  @override
  String get errFolderNotFoundOrDenied => 'フォルダは存在しないか、アクセスが欠けているか。';

  @override
  String get errFtpList => 'FTP は、フォルダをリストできませんでした。';

  @override
  String get errFtpNoResume => 'FTP サーバーは再起動をサポートしませんので、検索は利用できません。';

  @override
  String get errFtpRead => 'この FTP ファイルを読み取ることができません。';

  @override
  String get errFtpNoSize => 'FTP サーバーはファイルサイズを報告しなかったため、再生できません。';

  @override
  String get errSftpLogin => 'SFTP ログインが失敗しました. ユーザー名とパスワードを確認します。';

  @override
  String get errSftpDisabled => 'SFTP はサーバーで有効ではありません。';

  @override
  String get errPathDenied => 'この道にアクセスする許可はありません。';

  @override
  String get errSftpRequest => 'SFTP リクエスト失敗しました。';

  @override
  String get errSftpConnect => 'SFTP 接続が失敗しました。';

  @override
  String get errSftpPlay => 'この SFTP ファイルを再生できません。';

  @override
  String get errChooseFile => 'ファイルを選択してください。';

  @override
  String get errConnectionClosed => '接続は閉鎖です。';

  @override
  String get errUnsafeResourceUrl => 'メディアサービスは、不安全なリソースのアドレスを返しました。';

  @override
  String errMediaServerHttp(int status) {
    return 'メディアサービスのリクエストが失敗しました(HTTP $status)。';
  }

  @override
  String get errServerArtworkUnavailable =>
      'Server artwork is unavailable.サーバーアートワークは利用できません';

  @override
  String get errImageTooLarge => '画像が大きすぎる';

  @override
  String get errNoPlayableVersion => 'このメディアには、再生可能なバージョンがありません。';

  @override
  String get errReselectVersion => '図書館に戻り、再度バージョンを選択します。';

  @override
  String get errServerIdentityMismatch => 'サーバーアイテムのアイデンティティが一致しない';

  @override
  String plexPartLabel(int index, String container) {
    return 'ファイル $index · $container';
  }

  @override
  String get errNoPlayableFile => 'このメディアには再生可能なファイルがありません。';

  @override
  String get errMultiPartUnsupported => 'このメディアには複数のバージョンや部分があり、まだ直接再生できません。';

  @override
  String get errMetadataNotThisServer => 'メタデータ クエリは、このサーバーインスタンスに属しません。';

  @override
  String get errArtworkNotThisServer => 'このアーティストワークは、このサーバーインスタンスに属しません。';

  @override
  String get srcFieldFolder => 'フォルダー';

  @override
  String get srcFieldWorkgroup => 'ワークグループ(オプション)';

  @override
  String get srcFieldRegion => '地域(オプション)';

  @override
  String srcFieldRequired(String field) {
    return '$field 入力してください。';
  }

  @override
  String get errResourceNotThisSource => 'このリソースは、このメディアソースに属しません。';

  @override
  String get errOutsideAuthorizedFolder => 'ファイルは許可されたフォルダの外にあります。';

  @override
  String get errOutsideSmbShare => 'パスは、構成された SMB シェアの外側にあります。';

  @override
  String get errSmbListShares =>
      '共有リストを読み取ることができません。「Advanced」の下に共有フォルダのパスを入力して、再度試してみてください。';

  @override
  String get errSmbPlay => 'この SMB ファイルを再生できません。';

  @override
  String get errAttachmentNotFound => '添付が見つかりませんでした';

  @override
  String get errInvalidFileName => 'ファイル名不正';

  @override
  String get errUnknownWriteShare => 'どの部分に書くか分からない。';

  @override
  String get errOpenPlayXFolderBlocked =>
      '同じ名前のファイルが共有に存在するため、OpenPlayX フォルダは作成できません。';

  @override
  String get errTooManySameName => '同じ名前のファイルが多すぎる まず OpenPlayX フォルダをアップします。';

  @override
  String get errTempNameConflict => 'ファイル名の紛争が発生しましたので、再度お試しください。';

  @override
  String get errUploadIncomplete => 'アップロードは不完全であり、一時ファイルは廃棄されました。';

  @override
  String get errSmbWrite =>
      'SMB に書き込むことが失敗しました. アカウントがこのシェアに書き込むことができることを確認してください.';

  @override
  String get errAttachmentTypeOrLimit => 'サポートされていない添付タイプまたは読み込み制限';

  @override
  String get errSourceMissing => 'メディア ソースは存在しないか、またはその構成が互換性がない。';

  @override
  String get errSourceKindChange => '編集の際にソースタイプを変更することはできません。';

  @override
  String get errTokenRequired => 'アクセストークンを入力してください。';

  @override
  String get srcStatusDisabled => '障害者';

  @override
  String get srcStatusReady => '準備';

  @override
  String get srcStatusFailed => '接続失敗';

  @override
  String get srcStatusInitialized => '接続テストの準備';

  @override
  String get srcStatusSaved => '保存済み · 未確認';

  @override
  String get errArtworkCacheLimit => 'サポートされていない画像キャッシュ制限';

  @override
  String get errExtensions => 'ファイル拡張子は、文字、数字、 - 、 + を含むことができ、最大 256 まで。';

  @override
  String get errSourceDisabled => 'メディア ソースが無効となり、その構成が保持されます。';

  @override
  String get errPluginDisabled => 'このプラグインは無効となり、インスタンス設定は保持されます。';

  @override
  String get errTokenExpired => 'トークンは終了しましたので、クレジット情報を更新してください。';

  @override
  String get errReselectLocalFolder => '再度、ローカル フォルダを選択してアクセスを復元します。';

  @override
  String get errCredentialsUnavailable => '認証は利用できません. 再度ログインまたは更新します。';

  @override
  String get errInstanceChanged => 'インスタンス設定が変わりましたので、もう一度お試しください。';

  @override
  String get errRequestTimedOut => '要望がタイムアップ。';

  @override
  String get errSourceUnreachable =>
      'メディア ソースにアクセスできません. アドレス、許可、および認証情報を確認します。';

  @override
  String get errInvalidPaging => 'パラメータの不適切なパラメータ';

  @override
  String get errInvalidSearchPaging =>
      'Invalid search or paging(不正な検索またはページリング)';

  @override
  String get errSearchUnsupported => 'このソースは検索をサポートしません。';

  @override
  String get errMetadataUnsupported => 'このソースは、メタデータ検索をサポートしません。';

  @override
  String get errAttachmentsUnsupported => 'このソースは、読み込み添付ファイルをサポートしません。';

  @override
  String get errWriteUnsupported => 'このソースは書き込みをサポートしません。';

  @override
  String get errWriteTimeout => 'Openplayx- で始まる臨時ファイルは、サーバーに残る可能性があります。';

  @override
  String get errSourceProxyMissing =>
      'このリモート サービスは現在のスペースでは利用できません。 サービスを確認して、設定 →リモート アクセスで更新します。';

  @override
  String get errReloadBeforeTest => 'テストの前に設定を再ロードします。';

  @override
  String get errTestTimeout => '接続テストが終了しました。';

  @override
  String get errTestFailed => '接続テストが失敗しました. アドレス、許可、および認証情報を確認します。';

  @override
  String get errManualScanDisabled => 'このソースでは手動ファイルスキャンが有効ではありません。';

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
  String get credNotRequired => 'アカウント クレジット 不要';

  @override
  String get credMissing => '失われたクレジット';

  @override
  String get credConfigured => '認証情報を保存済み · 未確認';

  @override
  String get credExpiring => 'トークンは7日以内に終了します。';

  @override
  String get credExpired => 'トークン 終了';

  @override
  String get credRejected => '認証に失敗しました · 認証情報を更新';

  @override
  String get credVerified => '接続確認';

  @override
  String get errConfigDbTooNew => 'ローカル構成データベースは、新しいバージョンのものですので、アプリを更新してください。';

  @override
  String get errConfigVersionKept => '互換性のない構成バージョン; オリジナルデータが保存されます。';

  @override
  String get errInstanceMetaMismatch => 'インスタンスの構成は、そのメタデータと一致しません。';

  @override
  String get errInstanceQuarantined =>
      'インスタンス構成が不適合または破損した場合、そのインスタンスは隔離され、元のデータは保存されました。';

  @override
  String get errInstanceNoOverwrite => '互換性のないバージョンを持つインスタンス構成は、書き換えられない。';

  @override
  String get errConfigChangedElsewhereEdit => '別のウィンドウで設定が変更されました 編集前にリロードします。';

  @override
  String get errConfigChangedDelete => '設定が更新されました 削除前にリロードします。';

  @override
  String get errDefaultInstanceChanged => '既定のソース設定が更新されました。画面を読み込み直してください。';

  @override
  String get errSettingsChangedElsewhere => '設定は別のウィンドウで変更されました 再ロードしてください。';

  @override
  String get pickerVideoAudio => 'ビデオ&オーディオ';

  @override
  String get pickerAllFiles => 'すべてのファイル';

  @override
  String get errSeriesIdentityConflict => 'シリーズまたは季節のアイデンティティ・コルフ';

  @override
  String get errInfoChangedReload => '情報が変更されました。読み込み直して、もう一度お試しください。';

  @override
  String get errWorkIdConflict => '作品IDが競合しています。手動で確認してください。';

  @override
  String get errInvalidFieldValue => 'Invalid Field Value(無効なフィールド値)';

  @override
  String get errPosterNotThisWork => 'ポスターはこの作品に属していない。';

  @override
  String get errRemoteConfigVersion =>
      'リモート アクセスの構成には、不互換なバージョンまたは未知のフィールドがあります。';

  @override
  String get errRemoteOutboundCredential => '「アウトバウンド」設定とその認証を含む。';

  @override
  String get errRemoteUuidPlacement => 'UUID は、認証書にのみ保存できます。';

  @override
  String get errRemoteCredentialInvalid => '無効な遠隔認証';

  @override
  String get errRemoteProxiesInvalid =>
      'プロキシ名は空白でなく、ユニークでなければならず、RemotePort は有効なポートでなければなりません。';

  @override
  String get errRemotePolicyUnsupported => '遠隔接続ポリシーはサポートされていません。';

  @override
  String get errRemoteLanNeedsHttps =>
      '自動 LAN アクセスには、HTTPS エンドポイントと SHA-256 証明書が必要です。';

  @override
  String get errRemoteUnknownField => '未知のリモートアクセスフィールド';

  @override
  String get errRemoteChooseProxy => '遠隔アクセスに使用するプロキシを選択します。';

  @override
  String get errRemoteEndpoint =>
      'リモート アクセスには、有効な HTTP(S) または SMB サービスエンドポイントが必要です。';

  @override
  String get errRemoteProxyRef => 'プロキシ名、RemotePort、および認証参照を確認します。';

  @override
  String get errRemoteProxyHost => 'プロキシホストまたは構成の長さが不正です。';

  @override
  String get errRemoteTlsName => 'プロキシ TLS サーバー名';

  @override
  String get errRemoteNeedsVless => 'ペアリングには、VLESS TLS/REALITY 出力と証明書検証が必要です。';

  @override
  String get errRemoteCaPrivateKey => 'CA 構成では、プライベート キーが含まれません。';

  @override
  String get errRemoteRealityPublic => 'REALITY クライアントは、公開パラメータのみを格納します。';

  @override
  String get errRemoteAuthHeader => 'Transport auth header は、公共のルート構成に書き込まない。';

  @override
  String get errRemoteTlsField => 'TLS Configuration field がサポートされていません。';

  @override
  String get errRemoteConfigTooLarge => '構成が広すぎる。';

  @override
  String get errRemoteInvalidJson => 'Invalid JSON リレーによって輸出された完全な設定を挿入します。';

  @override
  String get errRemoteAppConfigShape =>
      'アプリの構成は「Outbound(オブジェクト)」と「Proxies(マレージ)」のみを含む JSON オブジェクトでなければなりません。';

  @override
  String get errRemoteProxyShape =>
      '各プロキシには「名前」(ストレンド)と「remotePort」(ポート)のみが含まれなければなりません。';

  @override
  String get errRemoteProxiesEmpty => 'プロキシは空であってはならないし、名前はユニークでなければならない。';

  @override
  String get errRemoteOutsideEndpoint => 'リクエストは、承認されたサービスエンドポイントの外にあります。';

  @override
  String get errRemoteCertMismatch => 'サービス証明書は、カップルされたアイデンティティと一致しません。';

  @override
  String get errRemoteOutsidePaired => '接続は、パールドサービスの外にあります。';

  @override
  String get errRemoteLanUnreachable =>
      'LAN サービスは、アクセスできない、またはアイデンティティの検証が失敗した場合です。';

  @override
  String get errRemoteCellularBlocked =>
      '携帯電話によるリモートアクセスが無効になっているか、現在のネットワークが特定できない場合があります。';

  @override
  String get errRemoteCellularUnknown => '細胞の状態を特定できないので、遠隔接続がブロックされました。';

  @override
  String get errRemoteNoCore =>
      'このビルドにはリモート接続コアが欠けています。Sing-box を含むビルドをインストールします。';

  @override
  String get errRemoteNativeConfigTooLarge => '遠隔接続の構成が大きすぎます。';

  @override
  String get errRemoteCoreStart => 'リモートコアが起動できなかった. ルート設定を確認します。';

  @override
  String get rtDisabled => '障害者';

  @override
  String get rtUnchecked => 'チェックなし';

  @override
  String get rtStarting => 'スタート';

  @override
  String get rtBlocked => '注意が必要';

  @override
  String get rtError => 'エラー';

  @override
  String get rtDraining => '完成 アップ';

  @override
  String get healthLastOk => '最後の接続成功';

  @override
  String get healthLocal => 'この装置';

  @override
  String get plgDraining => '新たな通話がブロックされ、再生またはタスクが完了するのを待つ';

  @override
  String plgDependencyBlocked(String name) {
    return '依存度「$name」が無効または利用できない';
  }

  @override
  String get plgNoInstanceAdded => 'リンクはまだ追加されていません';

  @override
  String get plgAllInstancesDisabled => 'すべての接続が障害';

  @override
  String get plgInstanceFailing => '接続失敗';

  @override
  String get plgSomeInstancesBlocked => 'いくつかの接続には注意が必要';

  @override
  String get plgNfoInstance => '付近ファイルルール';

  @override
  String get plgNoTmdb => 'このビルドには TMDB 設定が含まれていません。';

  @override
  String get plgTmdbInstance => 'TMDB シングル';

  @override
  String get plgTmdbNoToken => 'アクセストークン設定なし';

  @override
  String get plgNoFfmpeg => 'このプラットフォームまたはビルドには、FFmpeg メディア処理が含まれていません。';

  @override
  String get plgFfmpegInstance => 'デバイス上で処理';

  @override
  String get plgModelNotConfigured =>
      'No model or key configured モデルまたはキーが設定されていない';

  @override
  String get plgNoSources => 'このビルドにはメディアソースが含まれていません。';

  @override
  String get plgNoAsr => 'この構築には、スピーチ認識が含まれていません。';

  @override
  String plgModelDetail(String model) {
    return 'モデル $model';
  }

  @override
  String get plgLocalAsrUnavailable => 'ローカル認識エンジンが利用できません。';

  @override
  String get errTmdbTokenRequired => 'TMDBの読み取りアクセストークンを設定';

  @override
  String get errQueryCancelled => '質問がキャンセルされました。';

  @override
  String get errTmdbResponseTooLarge => 'TMDB 答えが大きすぎる';

  @override
  String get errTmdbAuth => 'TMDB 認証が失敗しました. トークンを更新';

  @override
  String get errTmdbNotFound => 'TMDB アイテムは存在しません';

  @override
  String get errTmdbRateLimited => 'TMDB リクエストが多すぎます 後で再度お試しください。';

  @override
  String get errTmdbUnavailable => 'TMDB は一時的に利用できません。';

  @override
  String get errTmdbRequestFailed => 'TMDB リクエスト失敗';

  @override
  String get errTmdbInvalidResponse => '無効な TMDB 応答形式';

  @override
  String get errTmdbUnreachable => 'TMDB に接続できません。ネットワークをチェック';

  @override
  String get errTmdbNoAttachments => 'TMDB ソース 添付ファイルを読み取らない';

  @override
  String get errTmdbInvalidIds => '無効 TMDB ID またはシーズン/エピソード番号';

  @override
  String get errIdentifySeriesFirst => 'シリーズを最初に識別し、シーズンとエピソードを選択します。';

  @override
  String get errTmdbRefRequired => '詳細情報を取得するにはTMDBの参照情報が必要です。';

  @override
  String get errTmdbInvalidIdentity => '無効な TMDB アイテムのアイデンティティまたはタイトル';

  @override
  String get errNfoRefRequired => 'NFOの詳細を読み込むには添付ファイルの参照情報が必要です。';

  @override
  String get errNfoParse => 'NFO を解くことができない';

  @override
  String get errNfoTooLarge => 'NFO は 1 MiB より大きい';

  @override
  String get errNfoDtd => 'DTDおよびエンティティ宣言は、NFOで許可されません。';

  @override
  String get errNfoTooManyNodes => 'NFO ノードが多すぎる';

  @override
  String get errNfoTooDeep => 'NFOはあまりにも深く巣立っている。';

  @override
  String get errNfoType => 'サポートされていない NFO アイテムタイプ';

  @override
  String get errNfoFieldTooLong => 'NFO フィールドは長すぎます。';

  @override
  String get errInvalidMetadataQuery =>
      'Invalid Metadata Query Parameters(不正なメタデータクエリパラメータ)';

  @override
  String get errMetadataQueryUnsupported => 'このメタデータインスタンスは、このクエリをサポートしません。';

  @override
  String get errMediaKindUnsupported => 'このメディアタイプのメタデータはサポートされていません。';

  @override
  String get errBackgroundIdentify => '背景認証失敗';

  @override
  String get errQueryStale => 'クエリが終了またはキャンセルされました。';

  @override
  String get errTmdbConfigChanged => 'TMDB 設定が変更されました。';

  @override
  String get errRequeryCandidates => '再び候補者を探す。';

  @override
  String get errChooseEpisodeFirst => '特定のシーズンとエピソードを最初に選ぶ';

  @override
  String get errCandidateNotThisQuery => '候補者はこのクエリに属しない';

  @override
  String get errDetailIdentityMismatch => '詳細なアイデンティティが一致しない';

  @override
  String get errReloadCandidates => '候補者をリロード';

  @override
  String get errInvalidLocalCandidate => '無効な地方候補者';

  @override
  String get errChooseSeriesFirst => 'まずはシリーズを選ぶ。';

  @override
  String get errConfirmMatchFirst => '先に照合結果を確認してください。';

  @override
  String get errCatalogTooLarge => 'カタログが大きすぎます。メタデータの取得範囲を絞ってください。';

  @override
  String get errCursorStuck => 'ページ送りのカーソルが進みませんでした。';

  @override
  String get errEpisodeSeasonMissing => 'このエピソードのシーズンが見つかりません。';

  @override
  String get errSourceConfigChanged => 'Source Configuration が変更';

  @override
  String get errInvalidYear => '障害年';

  @override
  String get catSourceBrowse => 'ブラウザフォルダー';

  @override
  String get catSourceBrowseDesc => 'このソースのフォルダとファイルをリストする';

  @override
  String get catSourceResolve => '遊ぶ';

  @override
  String get catSourceResolveDesc => '選択したアイテムをプレーヤーに手渡し、そのインスタンスに厳密に結びつける';

  @override
  String get catSourceAttachments => '読書 附属品';

  @override
  String get catSourceAttachmentsDesc => 'NFO などの小さなファイルと外部のサブタイトルを読む(サイズ制限)';

  @override
  String get catSearchMedia => 'メディア検索';

  @override
  String get catSearchMediaDesc => 'サーバー上で映画や番組を検索';

  @override
  String get catMetadataLookup => 'メタデータ';

  @override
  String get catMetadataLookupDesc =>
      'Read metadata organized by the media server メディアサーバーのメタデータ';

  @override
  String get catSourceWrite => '新しいファイルを書く';

  @override
  String get catSourceWriteDesc =>
      'アプリのクリップと外部のダウンロードをソース フォルダの新しいファイルとして保存する; 既存のファイルを書き込みしないで、確認が必要';

  @override
  String get catSummaryLocal => 'このデバイス上のフォルダーまたはマウントされた';

  @override
  String get catSummarySmb => 'Windows 株および NAS SMB 株';

  @override
  String get catSummaryWebdav => 'WebDAV クラウド ドライブまたは NAS フォルダ';

  @override
  String get catSummaryFtp => 'FTP サーバー フォルダ';

  @override
  String get catSummarySftp => 'サーバー フォルダ SSH';

  @override
  String get catSummaryS3 => 'S3 コンプライアンス オブジェクト ストレージ バケット';

  @override
  String get catSummaryPlex => 'PLEXメディアサーバー';

  @override
  String get catSummaryJellyfin => 'Jellyfin Media Serverの検索結果';

  @override
  String get catSummaryEmby => 'EMBYメディアサーバー';

  @override
  String get catSummaryDlna => 'DLNA ローカルネットワーク上のメディアサーバー';

  @override
  String get catDataLocal => 'あなたが許可したフォルダのみを読み取ります。';

  @override
  String get catDataRemote =>
      'アプリはこのデバイスから設定したサーバーに接続し、AIチャットにファイルとフォルダ名が表示されます(AIの使用が許可されている場合のみ)。';

  @override
  String get catNfoName => 'NFO メタデータ';

  @override
  String get catNfoSummary => 'あなたのビデオの隣に保存された .nfo ファイルを読み取ります';

  @override
  String get catNfoToggle => '「輸入メディア情報」の入力情報をクリアします。自動検索には別々のスイッチはありません。';

  @override
  String get catNfoCap => '地元メタデータ';

  @override
  String get catNfoCapDesc => '近くの NFO ファイルを使用して映画の詳細に一致する';

  @override
  String get catTmdbSummary => 'The Movie Databaseで映画やテレビ番組を検索';

  @override
  String get catTmdbToggle => 'アクセストークンを削除して、TMDBを使用しないようにします。';

  @override
  String get catTmdbData =>
      'Lookups は、解析されたタイトルと年を TMDB に送信し、ファイルコンテンツを決して送信しません。';

  @override
  String get catTmdbCap => 'メタデータを見る';

  @override
  String get catTmdbCapDesc =>
      'Search and match movies and shows; the host does the writing. ホストは書くことをします。';

  @override
  String get catFfmpegName => 'FFmpeg メディア処理';

  @override
  String get catFfmpegSummary =>
      'Snapshots, probing, transcoding, and audio extraction について';

  @override
  String get catFfmpegData => 'このデバイスでメディアを処理し、出力はアプリケーション フォルダに保存されます。';

  @override
  String get catProbe => 'テスト';

  @override
  String get catProbeDesc => 'Read duration, codecs and tracks トレース';

  @override
  String get catTranscode => 'トランスコード';

  @override
  String get catTranscodeDesc =>
      'Transcode to a new file with a preset (プレセット付きの新しいファイルにトランスコード)';

  @override
  String get dvHdr10LossWarning =>
      '書き出しはHDR10のみです。Dolby Visionのメタデータと拡張レイヤーが取り除かれ、FELの詳細は失われています。';

  @override
  String get catDetectSkips => 'INTROS AND OTHERS を検索';

  @override
  String get catDetectSkipsDesc => 'シーズンオーディオを現地で比較し、スパイ・インターバルを正しく';

  @override
  String get skipIntro => 'SKIP INTRO';

  @override
  String get skipOutro => 'スキー もう一つ';

  @override
  String get skipAdjust => 'スキーインターバル調整';

  @override
  String get skipStartHere => 'Start to current position (現在の位置からスタート)';

  @override
  String get skipEndHere => '現状の位置に終止符を置く';

  @override
  String get skipDismiss => '今回の再生では非表示';

  @override
  String get catExtractSubtitle => '抽出サブタイトル';

  @override
  String get catExtractSubtitleDesc =>
      'Embedded text or bitmap subtitle tracks を輸出する';

  @override
  String get catExtractAudio => 'オーディオ抽出';

  @override
  String get catExtractAudioDesc => '認識または保存のためのオーディオトラックの輸出';

  @override
  String get catSnapshot => 'スナップショット';

  @override
  String get catSnapshotDesc => '特定の時間にフレームをキャプチャする';

  @override
  String get catAsrName => 'スピーチ認証';

  @override
  String get catAsrSummary => '動画のオリジナル言語のサブタイトルとトランスクリプトを生成する';

  @override
  String get catAsrCapDesc => 'オリジナル言語のサブタイトル/トランスクリプトを生成する; no translation';

  @override
  String get catLlmName => 'チャットモデル';

  @override
  String get catLlmSummary => 'AI アシスタントの大きな言語モデルを提供します。';

  @override
  String get catLlmToggle =>
      '「AIとモデル」の下でモデルを設定または削除する; それは決して自分自身を呼ぶ推論ツールを作成しない。';

  @override
  String get catLlmData =>
      'チャットのコンテンツ、ページ概要、ツールの結果は、構成されたモデルサービスに送信され、費用がかかる可能性があります。';

  @override
  String get catLlmCap => 'チャット 論理';

  @override
  String get catLlmCapDesc => 'AI アシスタントの回答とツール呼び出しを生成する';

  @override
  String get catCategorySource => 'メディアソース';

  @override
  String get catCategoryMetadata => 'メタデータ';

  @override
  String get catCategoryMediaProcessing => 'メディア加工';

  @override
  String get catCategorySpeech => 'サブタイトル認定';

  @override
  String get catLocationNetwork => 'ネットワークストレージ';

  @override
  String get catLocationSelfHosted => '自営業サービス';

  @override
  String get catLocationCloudApi => 'クラウド API';

  @override
  String get webSearchPresetName => 'WEB 検索';

  @override
  String get webSearchCloudHint =>
      'OpenPlayX ウェブ検索を使用して、キーを API なしで、プラットフォームの使用制限が適用されます。';

  @override
  String get errAssistantConfig =>
      '有効なHTTPSのAPIベースURL、モデル、出力上限（128〜16384）を入力してください。HTTPは、このデバイス上のサーバー（例： http://localhost:11434/v1 ）にのみ使用できます。';

  @override
  String get errExtRootAddress =>
      'サービスのベースアドレスを入力してください。例： https://bt.example.com';

  @override
  String get errExtHttpsRequired =>
      '公開アドレスはHTTPSを使用する必要があります; HTTPはLANまたはローカルアドレスのみで許可されます。';

  @override
  String get errExtTokenRequired => 'アクセストークンを入力してください。';

  @override
  String get errExtTimeout => '接続がタイムアウトしました';

  @override
  String get errExtUnreachable => 'このアドレスに接続できない';

  @override
  String get errExtConnectorKeyMissing =>
      'このデバイスにアクセストークンはありません. ここで1つを入力するか、このコネクタがパスワードを同期することを許可します。';

  @override
  String get errExtTls => 'TLS 証明書検証失敗';

  @override
  String get errExtTooLarge => 'サービスがあまりにも多くのデータを返しました。';

  @override
  String errExtRejected(String reason) {
    return 'サービスは要請を拒否しました: $reason';
  }

  @override
  String errExtError(String code) {
    return 'サービスがエラー($code)を返しました。';
  }

  @override
  String get errExtTokenInvalid => '無効なアクセストークン';

  @override
  String get errExtNoMcp => 'このアドレスは MCP エンドポイントを提供しません。';

  @override
  String get errArtworkCancelled => '画像のアップロードがキャンセルされました。';

  @override
  String get errArtworkQuota => '画像キャッシュスペース不足';

  @override
  String get errArtworkUnauthorized => '画像アドレスが許可されていない';

  @override
  String get errArtworkTypeSize => '無効な画像の種類またはサイズ';

  @override
  String get errArtworkEmptyOrLarge => '画像が空っぽまたは大きすぎる';

  @override
  String get errArtworkContentType => 'サポートされていない画像コンテンツタイプ';

  @override
  String get errArtworkDecodeSize => 'デコードされた画像が大きすぎる';

  @override
  String get errArtworkWait => '画像のロードを完了するのを待つ';

  @override
  String get errLibraryClosing => '図書館が閉鎖';

  @override
  String get errNameRequired => '名前を入力してください。';

  @override
  String get errSeasonCycle =>
      'The source returned a circular season/episode relationship シーズン/エピソードの関係を返しました。';

  @override
  String get errInvalidPagingShort => 'Invalid Paging パッケージ';

  @override
  String get errTitleRequired => 'タイトルを入力してください。';

  @override
  String get errScanRunning => 'すでにスキャンが進行中です。';

  @override
  String get errFileSourceMissing => 'ファイル源は存在しない';

  @override
  String get errFileSourceDisabled => 'ファイルソースが無効になっている';

  @override
  String get errSourceScanDisabled => 'スキャンはこのソースで有効ではありません。';

  @override
  String get errScanTooLarge => 'スキャンの範囲が広すぎます 絞り込みます';

  @override
  String get errScanBindingChanged => '接続またはファイルソースが変更されました 再度スキャンします。';

  @override
  String get errSourceIdentityMismatch => 'ソースアイデンティティが一致しない';

  @override
  String get errSourceCursorStuck => 'Source Paging Cursor は進まなかった';

  @override
  String get errScanIncomplete => 'スキャンは終了しなかった. ソースを確認して、再度試してみてください。';

  @override
  String get aiToolContextGet => '現在のページを読む';

  @override
  String get aiToolSourceList => 'メディアソースリスト';

  @override
  String get aiToolSourceBrowse => 'ブラウザフォルダー';

  @override
  String get aiToolLibraryQuery => '図書館 Query';

  @override
  String get aiToolMediaGet => 'メディアの詳細を表示';

  @override
  String get aiToolNfoRead => 'NFO メタデータ';

  @override
  String get aiToolSearchMedia => 'メディア検索';

  @override
  String get aiToolProgressQuery => '進捗状況をチェック';

  @override
  String get aiToolPlaybackGet => '再生状態を取得';

  @override
  String get aiToolPlaybackOpen => '再生画面を開く';

  @override
  String get aiToolPlaybackPause => '休憩';

  @override
  String get aiToolPlaybackResume => '再生を再開';

  @override
  String get aiToolPlaybackStop => '再生を停止';

  @override
  String get aiToolPlaybackSeek => '検索';

  @override
  String get aiToolPlaybackSetSpeed => 'スピード設定';

  @override
  String get aiToolPlaybackSetVolume => 'Volume セット';

  @override
  String get aiToolPlaybackSetSubtitle => 'サブタイトルセット';

  @override
  String get aiToolMediaProcessingCapabilities => 'Query メディア処理能力';

  @override
  String get aiToolMediaProbe => 'メディア分析';

  @override
  String get aiToolMediaTranscode => 'トランスコード / Clip';

  @override
  String get aiToolMediaExtractAudio => 'オーディオ抽出';

  @override
  String get aiToolMediaSnapshot => 'スナップショット';

  @override
  String get aiToolMediaSaveToSource => 'ソースに書き戻す';

  @override
  String get aiToolTaskGet => 'Query 処理タスク';

  @override
  String get aiToolTaskList => 'リスト処理タスク';

  @override
  String get aiToolTaskCancel => '処理タスクのキャンセル';

  @override
  String get aiToolTaskRetry => 'Retry 処理タスク';

  @override
  String get aiToolSpeechRecognitionStatus =>
      'Query Speech Recognition Status について';

  @override
  String get aiToolSubtitleGenerate => 'サブタイトル認知';

  @override
  String get aiToolTranscriptGenerate => 'トランスクリプト生成';

  @override
  String get aiToolSubtitleTaskGet => 'Query Subtitle タスク';

  @override
  String get aiToolSubtitleTaskCancel => 'タイトル タスク キャンセル';

  @override
  String get aiToolSubtitleSave => '字幕を保存';

  @override
  String get aiToolPluginStatus => 'プラグインの状態を確認';

  @override
  String get aiToolMcpTavilyWebSearch => 'WEB 検索';

  @override
  String get aiToolWebFetch => '読書ページ WEB';

  @override
  String get aiArgQuery => '欲しさ';

  @override
  String get aiArgUrl => 'URL';

  @override
  String get aiArgRange => '範囲';

  @override
  String get aiArgEnd => '終わり';

  @override
  String get aiArgWholeMedia => 'メディア全般';

  @override
  String get aiArgTime => 'タイム';

  @override
  String get aiArgPosition => 'ポジション';

  @override
  String get aiArgPreset => 'プレス';

  @override
  String get aiArgLanguage => '言語';

  @override
  String get aiArgFormat => 'フォーマット';

  @override
  String get aiArgSpeed => 'スピード';

  @override
  String get aiArgVolume => 'ボリューム';

  @override
  String get aiArgSwitch => 'スイッチ';

  @override
  String get aiArgOff => 'オフ';

  @override
  String get aiArgWait => '待って';

  @override
  String get aiToolInput => '入力';

  @override
  String get aiToolOutput => '出力';

  @override
  String get aiActivityThinking => '考える';

  @override
  String get aiActivityAnswering => '応答';

  @override
  String get aiActivityRunningDefault => '走る';

  @override
  String get aiReasoningStreaming => '考える...';

  @override
  String get aiReasoningDone => '考える';

  @override
  String get aiReasoningUnderSecond => '思いつきは1秒未満';

  @override
  String get aiStillRunning => '課題はまだ背景にあります。';

  @override
  String get aiStatusQueued => 'ケータイ';

  @override
  String get aiStatusPreparing => '準備';

  @override
  String get aiStatusRunning => '走る';

  @override
  String get aiStatusCancelling => 'キャンセル';

  @override
  String get aiStatusSucceeded => '成功';

  @override
  String get aiStatusFailed => '失敗';

  @override
  String get aiStatusCancelled => 'キャンセル';

  @override
  String get aiStatusInterrupted => '中断';

  @override
  String get aiStageExtracting => '抽出';

  @override
  String get aiStageUploading => 'アップロード';

  @override
  String get aiStageQueued => 'ケータイ';

  @override
  String get aiStageTranscribing => 'トランスクリプション';

  @override
  String get aiStageFormatting => '形式化';

  @override
  String aiArgWaitValue(String seconds) {
    return '待ち時間 ≤${seconds}s';
  }

  @override
  String aiStepPreparing(String name) {
    return '$name を購入する';
  }

  @override
  String aiStepRunning(String name) {
    return '$name 実行する';
  }

  @override
  String aiStepWaiting(String name) {
    return '$nameを買う。';
  }

  @override
  String aiStepFailed(String name) {
    return '$name 失敗した';
  }

  @override
  String aiStepCancelled(String name) {
    return 'キャンセル $name';
  }

  @override
  String aiShowAll(int count) {
    return 'すべてを表示する($count文字)';
  }

  @override
  String aiActivityPreparingTool(String name) {
    return '出典: $name';
  }

  @override
  String aiActivityTool(String name) {
    return 'ランキング: $name';
  }

  @override
  String aiActivityConfirm(String name) {
    return 'あなたを待っています $name';
  }

  @override
  String aiStepNumber(int step) {
    return 'ステップ $step';
  }

  @override
  String aiReasoningSeconds(int seconds) {
    return '$seconds 秒間';
  }

  @override
  String aiReasoningMinutes(int minutes) {
    return '$minutes分間考えました';
  }

  @override
  String get cloudJianguoyun => '江戸';

  @override
  String get cloud123 => '123 クラウドドライブ';

  @override
  String get cloudJianguoyunHelp =>
      '自分のアカウントとサードパーティのアプリのパスワードを使用してください. デフォルトの WebDAV フォルダは変更できます。';

  @override
  String get cloud123Help =>
      'まず123アカウントでWebDAVを有効にしてください。公式の管理画面が発行した正確なURLと認証情報を入力してください。利用可否は契約プランによって異なります。';

  @override
  String get cloudPreset => 'WebDAV プレセット';

  @override
  String get cloudCustom => 'カスタムWebDAV';

  @override
  String get catSummaryCloudDrive => 'あなたのクラウドドライブでファイルをブラウジングし、再生します。';

  @override
  String get cloudSignIn => 'ブラウザでログイン';

  @override
  String get cloudSignInHelp =>
      '読み込みのみのアクセス. 以下のルート フォルダを選択します. OneDrive を完全に切断するには、Microsoft アカウントの権限からこのアプリを削除します。';

  @override
  String get cloudNotConfigured =>
      'Cloud ログインはこのビルドでは利用できません. Publisher must configure an OAuth application.';

  @override
  String get cloudSignInFailed => 'クラウドログインが失敗しました. 再度お試しください。';

  @override
  String get cloudCallbackInvalid => '認証コールバックは確認できませんでした。';

  @override
  String get cloudBrowserDone =>
      'サインインの結果を受け取りました。このページを閉じて OpenPlayX に戻ってください。';

  @override
  String get cloudSignInTimedOut => 'サインインがタイムアウトしました。もう一度お試しください。';

  @override
  String get cloudPortInUse =>
      'サインインに必要なポートが他のプログラムで使用されています。そのプログラムを終了して、もう一度お試しください。';

  @override
  String get cloudRoot => '選択した root フォルダー';

  @override
  String get cloudRootHelp =>
      'フォルダを開いて、ルートとして選択します. このフォルダの下のファイルのみが閲覧され、スキャンされます。';

  @override
  String get cloudReauthorize => '登録が終了またはキャンセルされました. 再度登録してください.';

  @override
  String get cloudPersonalOnly => '個人用 OneDrive アカウントのみがサポートされます。';

  @override
  String get cloudDisconnect => 'アカウント解約';

  @override
  String get cloudDisconnectHelp =>
      'ローカル認証をクリアし、クラウドリクエストを停止します. また、このアプリを Microsoft または Dropbox アカウントの権限から削除して、プラットフォームの補助金を取り消します。';

  @override
  String get plSwitchToLandscape => 'Switch to Landscape シングル';

  @override
  String get plSwitchToPortrait => '変身 肖像画';

  @override
  String get followSystemOrientation => 'システム指向を遵守';

  @override
  String get aiUsePlatform => 'プラットフォームデフォルトサービスの使用';

  @override
  String get aiUsePlatformHint => '番号 API URL モデル、またはキーが必要です。';

  @override
  String get aiPlatformService => 'プラットフォームサービス';

  @override
  String get aiPlatformPrivacy =>
      '会話とツールのコンテキストはOpenPlayX Cloudに送信されます。APIキーは不要です。プラットフォームの利用枠とリクエスト頻度の制限が適用されます。';

  @override
  String get aiCustomService => 'AI サービスをご利用ください。';

  @override
  String get aiCustomServiceHint =>
      '会話とツールのコンテキストは、設定したAPIエンドポイントに直接送信されます。利用料金や制限はプロバイダーによって決まり、localhostの場合はローカルのリソースに依存します。APIキーはこのデバイスに保持されます。';

  @override
  String get detailVideoFile => '動画ファイル';

  @override
  String get detailNoCatalogInfo => '映画やテレビ番組の情報はまだありません。この動画はそのまま再生できます。';

  @override
  String get detailPlaybackProgress => '再生の進捗';

  @override
  String get detailFiles => '動画ファイル';

  @override
  String get voiceSettings => '音声トランスクリプション';

  @override
  String get voiceSettingsHint =>
      '録音後にオーディオがアップロードされます。テキストの編集を停止するか、転写して送信するように送信します。';

  @override
  String get voiceSettingsError =>
      '設定のトランスクリプションアドレス、モデル、および API キーを確認してください. The key must be saved in secure local storage.';

  @override
  String get voiceStart => '音声入力開始';

  @override
  String get voiceStop => '録音を停止して文字起こし';

  @override
  String get voiceSend => 'Transcribe and Send を送信する';

  @override
  String get voiceRecording => '録音... 停止をクリックして転写するか、またはキャンセルして廃棄します。';

  @override
  String get voiceTranscribing => '文字起こし中…';

  @override
  String get voicePreparing => 'マイクを準備中…';

  @override
  String get voiceUnsupported => 'このプラットフォームまたはデバイスでは音声録音はサポートされていません。';

  @override
  String get voiceRecorderMissing =>
      '音声入力には parecord コマンドが必要です。pulseaudio-utils パッケージをインストールして、もう一度お試しください。';

  @override
  String get voicePermission => 'マイクの許可が拒否されました システム設定でマイクのアクセスを許可し、再度お試しください。';

  @override
  String get voiceEmpty => '音声を認識できませんでした。もう一度お試しください。';

  @override
  String get voiceTooLarge => 'レコーディングが長すぎますので、短いメッセージをお願いします。';

  @override
  String get voiceRecordingError => '音声を録音できませんでした マイクを確認して、再度試してみてください。';

  @override
  String get voiceTranscriptionError =>
      'トランスクリプションが失敗しました。ネットワークとトランスクリプションの設定を確認し、再度試してみてください。';

  @override
  String get sourceCategoryMediaServer => 'メディアサーバー';

  @override
  String get sourceCategoryCloud => 'クラウドストレージ';

  @override
  String get sourceCategoryLocal => 'ローカルストレージ';

  @override
  String get sourcePickerHelp =>
      'ソースとメディア フォルダを選択します. Scanning only builds an index without downloading files, and videos appear on Home as they are found. Scanning only builds an index without downloading files, and videos appear on Home as they are found.';

  @override
  String get sourceChooseMediaFolder => 'メディアフォルダーを選択';

  @override
  String get sourceAddFolderToLibrary => 'フォルダーをライブラリに追加';

  @override
  String get sourceConnect => '接続';

  @override
  String get homeAddSourceHelp => 'メディア フォルダを追加し、動画は見つかったようにここに表示されます。';

  @override
  String get addVideo => '動画追加';

  @override
  String get addAndShowHome => 'Add and Show on Home ホーム';

  @override
  String get homeScanScope => '動画フォルダーまたはライブラリ';

  @override
  String get homeScanScopeHelp => 'ホームに動画が表示されます. 次の共有、バケット、またはライブラリを選択してください。';

  @override
  String get homeSavedConnections => '保存済みの接続';

  @override
  String get homeBindingFailed =>
      '接続は保存されたが、ビデオはホームに追加されていない。ここに戻るか、保存された接続を選択してビデオを追加します。';

  @override
  String homeFindingVideos(int count) {
    return '動画を検索中 · $count件見つかりました';
  }

  @override
  String get homeScanInterrupted => 'スキャンが中断されました。見つかった動画は再生できます。';

  @override
  String get homeNoVideos => 'この範囲内で動画が見つかりませんでした。';

  @override
  String get homeAdjustScope => '別のフォルダーを選択する';

  @override
  String get remotePlatformTitle => 'デフォルトプラットフォーム';

  @override
  String get remotePlatformHint =>
      'このデバイスに付与されたプラットフォームリレーノードやサービスをロードするためにサインインします。';

  @override
  String get remotePlatformLogin => 'サイン in';

  @override
  String get remotePlatformGoogle => '続けてGoogle';

  @override
  String get remotePlatformApple => '続いてApple';

  @override
  String get remotePlatformSocialEmailRequired =>
      '電子メールへのアクセスを許可し、再度試してみてください。Apple では、電子メールを共有したり隠したりすることも機能します。';

  @override
  String get remotePlatformSocialFailed => '登録が完了しませんので、もう一度お試しください。';

  @override
  String get remotePlatformSocialUnavailable => 'このサインイン方法はまだ利用できません。';

  @override
  String get remotePlatformLogout => 'サインアウト';

  @override
  String get remotePlatformRestore => 'デフォルトプラットフォームの使用';

  @override
  String get remotePlatformActive => 'プラットフォーム構成の使用';

  @override
  String get remoteCustomActive => 'カスタム設定を使用中';

  @override
  String get remotePlatformEmail => 'メールアカウント';

  @override
  String get remotePlatformAutomatic => 'あなたのコネクタによって自動的に選択される';

  @override
  String get remotePlatformNode => 'レイヤーノード';

  @override
  String get remotePlatformEmpty => '利用できるRelayノードがありません。管理者が有効にしたあとで更新してください。';

  @override
  String get remotePlatformNoServices => 'このデバイスはまだサービスにアクセスできません。';

  @override
  String get remotePlatformExpired => '最新のプラットフォーム設定を更新します. 最新の設定はまだ使用中です。';

  @override
  String remotePlatformRequestFailed(String code) {
    return 'プラットフォームリクエスト失敗: $code';
  }

  @override
  String get remotePlatformNodeUnavailable => 'あなたのコネクタがそのリレーノードをレポートするのを待つ';

  @override
  String get remoteNodeTest => 'ノードテスト';

  @override
  String get remoteNodeTestHint =>
      'このデバイスの TCP/TLS が Relay ノードに接続されていることを確認します。 ホーム サービスを別々にチェックします。 アプリケーションは、Connector が選択したノードを使用します。';

  @override
  String get remoteNodeUnreachable => '未達成';

  @override
  String remoteNodeLatency(int ms) {
    return '$ms ms';
  }

  @override
  String get remotePlatformNotLoaded =>
      'プラットフォーム設定を読み込めませんでした。更新してもう一度お試しください。';

  @override
  String get remotePlatformRegister => 'プラットフォームアカウント登録';

  @override
  String get remotePlatformRegisterHint =>
      'あなたのメールを入力します. 登録を完了するために6桁のコードを送信します。';

  @override
  String get remotePlatformSendRegistration => '確認コードを送信';

  @override
  String get remotePlatformRegistrationSent =>
      'このメールアドレスを登録できる場合は、確認コードが送信されます。受信トレイと迷惑メールフォルダーを確認してください。';

  @override
  String remotePlatformCodeSentTo(String email) {
    return '$email に送信された6桁のコードを入力し、パスワードを設定してください。コードの有効期限は30分です。';
  }

  @override
  String get remotePlatformCode => '検証コード';

  @override
  String get remotePlatformNewPassword => 'パスワード(少なくとも12文字)';

  @override
  String get remotePlatformConfirmPassword => 'パスワード確認';

  @override
  String get remotePlatformCompleteRegistration => 'アカウント作成';

  @override
  String get remotePlatformResendCode => 'コード リリース';

  @override
  String remotePlatformResendCodeIn(int seconds) {
    return '${seconds}s に戻る';
  }

  @override
  String get remotePlatformChangeEmail => 'メール変更';

  @override
  String get remotePlatformInvalidCode => '検証コードが間違っています。';

  @override
  String get remotePlatformCodeExpired => 'このコードは有効期限が切れたか、誤った試みが多すぎました。';

  @override
  String get remotePlatformPasswordTooShort => 'パスワードは少なくとも12文字でなければなりません。';

  @override
  String get remotePlatformPasswordMismatch => 'パスワードは一致しない。';

  @override
  String get remotePlatformRegistered => 'アカウント作成. あなたの新しいパスワードでサインインします。';

  @override
  String get remotePlatformInvalidEmail => '有効なメールアドレスを入力します。';

  @override
  String get remotePlatformRegistrationFailed => '登録を完了できませんでした。もう一度お試しください。';

  @override
  String get remoteTabCloud => '雲';

  @override
  String get remoteTabLocal => '国内輸入';

  @override
  String get remoteModeActive => '使用中';

  @override
  String get remoteModeInactive => '未使用';

  @override
  String get remoteCloudInactiveHint =>
      'Remote Access は、ローカル インポートを使用しています。Cloud 設定を有効にします。';

  @override
  String get remoteLocalInactiveHint =>
      'Remote Access は、クラウド設定を使用しています. ローカル インポートが切り替わるようにします。';

  @override
  String get remoteLocalEmptyHint => 'リレーからインポートする設定は、すぐにリモートアクセスのために使用します。';

  @override
  String get remoteEnableCloud => 'Cloud Configuration を起動する';

  @override
  String get remoteEnableLocal => '現地輸入を可能にする';

  @override
  String get remoteEnableCloudConfirmTitle => 'クラウド構成に切り替える?';

  @override
  String get remoteEnableCloudConfirmMessage =>
      '現地設定はこのデバイスに留まります. いつでも再び切り替えることができます。';

  @override
  String get remoteEnableLocalConfirmTitle => '地元の輸入に移行する。';

  @override
  String get remoteEnableLocalConfirmMessage =>
      'クラウドアカウントにはサインインしたままです。いつでも元の設定に戻せます。';

  @override
  String get remoteImportReplaceCloudTitle => '輸入して切り替えるのか?';

  @override
  String get remoteImportReplaceCloudMessage =>
      'リモート アクセス は、インポートされた設定にすぐに切り替えます. Switch back on the Cloud tab.';

  @override
  String get remoteClearActiveMessage =>
      'このデバイスからローカルインポートとその認証を削除します 遠隔アクセスは、クラウド構成に切り替えます。';

  @override
  String get remoteSwitched => '変身する';

  @override
  String get remoteSwitch => 'スイッチ';

  @override
  String get tmdbCloudHint =>
      'OpenPlayXがTMDBを検索します。APIキーは不要です。送信されるのはタイトル、年、ID、言語のみです。';

  @override
  String get tmdbLocalHint => 'API キーを使用して TMDB に直接接続します。';

  @override
  String get voiceCloudHint => 'オーディオはOpenPlayXを経由してOpenAIに送信され、APIキーが必要です。';

  @override
  String get voiceConnectionOk => 'トランスクリプションサービスはテストオーディオを受け入れた。';

  @override
  String get voiceConnectionTimeout =>
      '接続テストが終了しました. エンドポイントとネットワークを確認し、再度試してみてください。';

  @override
  String get voiceConnectionTestHint => '1秒間の沈黙を送信します. マイクを使用したり、変更を保存したりしません。';

  @override
  String get llmModelSettings => 'チャットモデル(LLM)';

  @override
  String get whisperModelSettings => 'シューズモデル';

  @override
  String get assistantAdvancedSettings => 'Advanced 設定';

  @override
  String get settingsPlayer => 'プレーヤー';

  @override
  String get settingsSubtitles => '字幕';

  @override
  String get connectorSources => 'コネクターから';

  @override
  String get connectorSourceDiscovered => '自動的に発見されました. ログインしてフォルダを選択します。';

  @override
  String get connectorSourceLogin => 'サインインして接続';

  @override
  String get connectorSourceSetup => 'Connect サービス';

  @override
  String get connectorSourceManaged =>
      'サービス設定は Connector によって管理されます. Login and folders remain on this device. ログインとフォルダはこのデバイスに残ります。';

  @override
  String get connectorSourceHide => 'このデバイスに隠す';

  @override
  String get connectorSourceHideHelp =>
      'これにより、このリストからソースを隠します。ログインとフォルダは保持され、既存のホームコンテンツは利用可能なままです。';

  @override
  String get connectorSourcesHidden => '隠れた源泉';

  @override
  String get connectorSourceRestore => '復元';

  @override
  String get connectorSourceNoneHidden => '隠された源泉なし';

  @override
  String get connectorSourceDisabled => 'サービス障害者';

  @override
  String get connectorSourceRemoved => 'サービス削除';

  @override
  String get connectorSourceSync => 'Sync ソース';

  @override
  String get connectorSourceSyncFailed => '同期できない あなたの最後の成功したソースリストが保存されます。';

  @override
  String get connectorSourceConnectionSettings => '接続設定';

  @override
  String get connectorSourceLoginHelp =>
      'メディアサーバーアカウントを使用して、サポートされている場合のゲストアクセスのための両方のフィールドを空のままにします。';

  @override
  String get connectorSourceRemoteOnlyHelp =>
      'このサービスでは現在、リモートアクセスを使用しています。SMB LAN スイッチングには、サポートされている安全なローカル トランスポートが必要です。';

  @override
  String get connectorSourcePending => 'まだ接続していない';

  @override
  String get connectorSourceLan => 'LAN コネクション';

  @override
  String get connectorSourceRemote => '遠隔接続';

  @override
  String get connectorSourceLoginDiscover => 'サインインしてソースを検出';

  @override
  String get connectorSourceDetails => 'サービスの詳細';

  @override
  String get connectorSourceAccount => '必要アカウント確認';

  @override
  String get connectorSourceProtocolChanged => 'サービスタイプが変更されました. 接続を再設定します。';

  @override
  String get connectorSourceNotReady => 'コネクターはまだルートを確認していません。';

  @override
  String get connectorSourceClearLocal => 'デバイスの設定を消去';

  @override
  String get connectorSourceClearLocalHelp =>
      'このデバイスのログインとフォルダをクリアし、ソースを隠します。コネクタはまだサービスを共有しています。';

  @override
  String get asrPlatform => '内蔵クラウド認識';

  @override
  String get asrPlatformHint =>
      'インストールは不要です. Audio is uploaded to the cloud. オーディオはクラウドにアップロードされます。';

  @override
  String get asrLocal => 'デバイス上のモデル';

  @override
  String get asrLocalHint => '最初にモデルをダウンロードします. オーディオはこのデバイスに残ります。';

  @override
  String get asrCustom => 'トップページ > API';

  @override
  String get asrCustomHint => 'OpenAI 対応の API を使用して独自の音声認識サービスを接続します。';

  @override
  String get asrProtocol => 'API プロトコル';

  @override
  String get asrGenerateWhole => '完全なサブタイトルを生成';

  @override
  String asrChunkProgress(String done, String total) {
    return '$total件中$done件の区間が完了しました。続行するには再試行してください。';
  }

  @override
  String get asrBusyRetry => '仕事が忙しいので、止まっていた場所に戻ります。';

  @override
  String get asrPlatformUnavailable => 'オンライン認識制限が達しました. 後で再起動またはサービスの切り替え';

  @override
  String get plPictureInPicture => '写真 in 画像';

  @override
  String get plExitPictureInPicture => '写真の外出写真';

  @override
  String get plPictureInPictureFailed => '画像を始めることができませんでしたので、再度お試しください。';

  @override
  String get alignTitle => 'Subtitle Alignment シングル';

  @override
  String get alignAuto => '参照アライアンス';

  @override
  String get alignManual => 'マニュアルオフセット';

  @override
  String get alignHistory => 'Alignmentの歴史';

  @override
  String get alignIntro => 'このビデオとすでに一致し、同じ対話言語を使用している SRT を選択します。';

  @override
  String get alignSource => '現在のサブタイトル';

  @override
  String get alignReference => '選択してください 参考 SRT';

  @override
  String get alignStart => 'スタートアライアンス';

  @override
  String get alignReading => 'サブタイトルファイルの読み方';

  @override
  String get alignMatching => '対話のタイミングをチェックし、';

  @override
  String get alignResult => 'Alignment Ready to Preview(プレビューの準備)';

  @override
  String get alignReview => '調節にはチェックが必要';

  @override
  String get alignReviewHelp =>
      'Subtitles unchanged. Check the reference version and language, or adjust the delay manually. リファレンスバージョンと言語を確認するか、遅延を手動で調整します。';

  @override
  String get alignApply => 'Aligned Copy を使用する';

  @override
  String get alignPreview => 'プレビュー in Player';

  @override
  String get alignOriginal => '元の元に戻る';

  @override
  String get alignApplied => 'Aligned Subtitle Applied アプリケーション';

  @override
  String get alignPreviewing => 'Preview Aligned Subtitle シングル';

  @override
  String get alignRetained => '元のサブタイトルに戻ることができます。';

  @override
  String get alignCoverage => '対話 対話 対話';

  @override
  String get alignError => 'アンカー P95';

  @override
  String get alignScale => 'タイムラインスケール';

  @override
  String get alignOffset => 'タイムラインのずれ';

  @override
  String get alignInvalid => 'Invalid cues after alignment(アライアニング後の不適切なキー)';

  @override
  String get alignEvidence =>
      'Metrics measure agreement with the reference, not a probability of correctness. Only fixed and linear corrections are supported. 正確性の確率ではなく、参照と一致する。';

  @override
  String get alignChooseFiles => 'まず、ローカル SRT サブタイトルと異なる参照 SRT を選択します。';

  @override
  String get alignInsufficient => 'いくつかの異なった行が一致するが、同じ言語とバージョンの参照を試してみる。';

  @override
  String get alignReadFailed =>
      '字幕を読み込みまたは処理できませんでした。4 MB以下、字幕項目が12,000件以下の有効なUTF-8形式のSRTファイルを使用してください。';

  @override
  String get alignApplyFailed => 'サブタイトルを変更できませんでした. 選択したトラックをチェックし、リトリします。';

  @override
  String get alignSourceChanged => '選択したサブタイトルが変更されました. 再起動または再起動します。';

  @override
  String get alignDelayHelp => 'ポジティブな値は後でサブタイトルを表示します。ネガティブな値はそれらを前に表示します。';

  @override
  String get alignHistoryEmpty => 'この再生では同期調整が適用されていません。';

  @override
  String get alignHistorySession =>
      '歴史はこの再生セッションのためのものです。生成されたコピーは、アプリケーションストレージに保存されます。';

  @override
  String get alignCollapse => '崩壊し続けて見る';

  @override
  String get alignPreviewAnchor => 'タイミングの確認位置に移動';

  @override
  String get alignReset => 'リセット遅延';

  @override
  String get alignReferenceSaved => '保存されたスピーチ認識サブタイトルを使用する';

  @override
  String get alignTvNoReference =>
      '参照できる字幕がまだありません。先にオンライン字幕から一致する SRT を取得するか、手動オフセットを使用してください。';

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
      '現地の IPv4 アドレスが見つかりませんでした. 現地のネットワークに接続し、再起動します。';

  @override
  String get webPlaybackAddress => 'ブラウザーで開くアドレス';

  @override
  String get webPlaybackPreview => 'ブラウザーを開く';

  @override
  String get webPlaybackPairing => 'デバイスを接続';

  @override
  String get webPlaybackCode => 'ペアリングコード';

  @override
  String get webPlaybackCodeHelp => '別のデバイスで上記のアドレスを開いて、このコードを入力します。';

  @override
  String get webPlaybackRefreshCode => '新しいペアリングコード';

  @override
  String get webPlaybackExpired => 'コードは期限切れです。新しいペアリングコードを取得してください。';

  @override
  String get webPlaybackShare => '共有フォルダー';

  @override
  String get webPlaybackShareHelp => '選択したフォルダのみが共有されます. Unsharing は再生を停止します。';

  @override
  String get webPlaybackNoScopes => 'フォルダをライブラリに追加し、共有する前にスキャンします。';

  @override
  String get webPlaybackSessions => '再生中';

  @override
  String get webPlaybackNoSessions => '現在、再生中のデバイスはありません。';

  @override
  String get webPlaybackEndSession => 'リモート再生を終了';

  @override
  String get webPlaybackDirect => 'Direct Play オリジナル品質';

  @override
  String get webPlaybackKeepOpen =>
      'アプリを開いておいてください. サポートされているフォーマットはブラウザによって異なります。';

  @override
  String get webPlaybackHttpNotice =>
      '信頼できるローカルネットワークでの使用 HTTP トラフィックは暗号化されていません。';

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
      '設定を共有し、リソースアイデンティティを共有し、歴史を表示します。デバイス認証と許可はローカルに留まります。';

  @override
  String get syncEnable => 'スペース・シンクを有効にする';

  @override
  String get syncDisable => '休憩 シンク';

  @override
  String get syncNow => '今すぐ同期';

  @override
  String get syncEnabled => 'スペース・シンク 可能';

  @override
  String get syncDisabled => 'Space Sync 休止';

  @override
  String get syncCoverageTitle => '何のシンクス';

  @override
  String get syncCoverageEntry => '何のシンクス';

  @override
  String get syncCoverageEntryHint =>
      'ソースタイプによって、接続、パスワード、メディアカタログ、および視聴履歴の同期かどうかを参照してください。';

  @override
  String get syncCoverageIntro => '同期が始まると、スペースは以下の通り、このデバイスのメディアソースを処理します。';

  @override
  String get syncCoverageSource => '源泉';

  @override
  String get syncCoverageConnection => 'コネクション';

  @override
  String get syncCoverageSecret => 'パスワード';

  @override
  String get syncCoverageLibrary => 'メディア&歴史';

  @override
  String get syncCoverageNetwork => 'SMB WebDAV FTP SFTP S3';

  @override
  String get syncCoverageMediaServers => 'Jellyfin、Emby、Plex';

  @override
  String get syncCoverageCloudDrives => 'OneDrive、Dropbox、Google Drive';

  @override
  String get syncCoverageLocal => '地元のフォルダ DLNA';

  @override
  String get syncCoverageAuto => '参加者';

  @override
  String get syncCoverageEncrypted => '暗号化';

  @override
  String get syncCoverageSynced => '生まれつき';

  @override
  String get syncCoverageAccountFolder => 'アカウント&フォルダー';

  @override
  String get syncCoverageSignInEach => '各端末でサインイン';

  @override
  String get syncCoverageStaysLocal => 'この装置';

  @override
  String get syncCoverageNotSynced => 'ノー';

  @override
  String get syncCoverageNoteSecrets =>
      'パスワードとメディアサーバーのトークンは、スペースキーで暗号化され、サーバーはそれらを見ることはありません。';

  @override
  String get syncCoverageNoteWebdav =>
      'WebDAV には Jianguoyun と 123 Cloud Drive が含まれています。';

  @override
  String get syncCoverageNoteHistory => '既存のローカル時計履歴は自動的にインポートされません。';

  @override
  String get syncCoverageNoteJoin =>
      '既存のスペースに接続すると、このデバイスの既存のソースはそのスペースから外れ、あなたが離れた場合に戻ります。';

  @override
  String get syncCoverageNoteDelete =>
      '1 つのデバイスで同期された接続を削除すると、そのデバイスからのみ削除されます。';

  @override
  String get syncCoverageAccept => '賛成&継続';

  @override
  String syncCatalogProgress(int done, int total) {
    return 'アップロードメディアカタログ: $done / $total';
  }

  @override
  String syncFailure(String code) {
    return '同期が完了できなかった($code) キャッシュされたデータが保持されます。';
  }

  @override
  String get syncMemberPaused =>
      'The Space のプランが終了または変更されたので、Sync はあなたのために停止されます。';

  @override
  String get syncSources => '共有ソース';

  @override
  String get syncResources => 'リソースと再生履歴';

  @override
  String get syncHistory => '再生履歴';

  @override
  String get syncHistoryNotSynced => 'このメディアはまだ同期されていません。設定でソースと同期状態を確認してください。';

  @override
  String get syncHistoryEmpty => '再生履歴はまだありません。';

  @override
  String get syncRestore => 'このポイントを復元';

  @override
  String get syncRestoreConfirm => '現在のポイントを履歴に保存し、選択したポイントで新しいセッションを開始しますか?';

  @override
  String get syncConflict => '別のデバイスがこのデータを変更しました';

  @override
  String get syncConflictDescription =>
      'あなたの提案は保存されます。保存する変更を選択する前に、最新の状態をレビューします。';

  @override
  String get syncKeepMine => '僕の変化を保つ';

  @override
  String get syncKeepCloud => 'Cloud State を利用する';

  @override
  String get syncCandidates => 'Offline 候補者募集';

  @override
  String get syncEmpty => 'まだ共有レコードはありません。';

  @override
  String get syncOnlyEpisode =>
      'Subtitle choice: this resource only (このリソースのみ)';

  @override
  String get syncWholeSeries => 'Subtitle Choice: シリーズ全体';

  @override
  String get syncReplace => 'コンテンツの置き換えを確認';

  @override
  String get syncReplaceConfirm =>
      'このコンテンツのための新しいリソースアイデンティティを登録しますか? 古いウォッチ履歴は、元のリソースと一緒に残ります。';

  @override
  String get syncLegacyDatabase =>
      'この古いライブラリは、明示的な移行を必要とします。そのデータは保存され、変換前にバックアップされています。';

  @override
  String get syncPublicTemplate =>
      'Shared source template and scan rules シェアソーステンプレートとスキャンルール';

  @override
  String get syncScanRoots => 'スキャンの相対パス（1行に1つ）';

  @override
  String get syncScanExclusions => '除外する相対パス（1行に1つ）';

  @override
  String get syncMediaOverrides => 'シェアされたアートワークとメタデータ';

  @override
  String get syncHidden => 'このアカウントに隠す';

  @override
  String get syncTitleOverride => '展示タイトル';

  @override
  String get syncOverviewOverride => '描写';

  @override
  String get syncArtworkKey => 'TMDB Poster Path (オプション)';

  @override
  String get syncDiscardCandidate => 'クラウドポイントを維持し、歴史を保存する';

  @override
  String get syncStateWatched => 'マーク見る';

  @override
  String get syncStateUnwatched => 'Mark Unwatched(マーク無視)';

  @override
  String get syncStateClear => '明確な現在の進展';

  @override
  String get syncDevice => 'デバイス';

  @override
  String get syncEvent => 'イベント';

  @override
  String get syncCurrent => '現在の概要ポイント';

  @override
  String get syncRuleSaveFailed => '共有サブタイトルルールは保存されず、この再生選択はローカルに残ります。';

  @override
  String get syncRevoke => 'Sync Access を削除する';

  @override
  String get syncRevokeConfirm =>
      'このデバイスの同期アクセスを撤回しますか?そのキャッシュデータはローカルに留まります。アカウントログインとリレーアクセスは独立しています。';

  @override
  String get syncReactivate => 'このデバイスを復元するために再度サインインします。';

  @override
  String get syncDevices => 'Sync デバイス';

  @override
  String get syncThisDevice => 'この装置';

  @override
  String get syncSpaceTitle => '共有スペース';

  @override
  String get syncSpaceDescription => 'メディアを共有し、デバイスごとに歴史を閲覧します。';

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
      '電子メールは必要ありません. スペースパスワードを設定できます. このデバイスは管理者になり、そのソースと視聴履歴が新しいスペースに移動します。';

  @override
  String get syncSpaceJoinHint =>
      '既にスペースに存在しているデバイスでは、コード QR をスキャンするか、パイリング コードを入力して承認します。このデバイスのソースと履歴はプライベートで保存され、出発した場合に戻ります。';

  @override
  String get syncSpaceRecover => 'スペースを復元';

  @override
  String get syncSpaceEmailRegisterAction => '登録';

  @override
  String get syncSpaceEmailLoginAction => 'サインイン';

  @override
  String get syncSpaceRecoverAction => '回復';

  @override
  String get syncSpaceJoinAction => '参加';

  @override
  String get syncSpaceCreateAction => '創る';

  @override
  String get syncSpaceEmailRegisterHint => 'あなたのメールに送信されたコードで登録し、それからサインインします。';

  @override
  String get syncSpaceEmailRegister => 'メールアドレスでアカウントを作成';

  @override
  String get syncSpaceEmailLoginHint => 'すでにメールアカウントを持っている人';

  @override
  String get syncSpaceEmailLogin => 'メールでサインイン';

  @override
  String get syncSpaceEmailFooter =>
      'メールでログインします. スペースパスワードを設定して、新しいデバイスで保存されたサービスパスワードをロック解除できます。';

  @override
  String get syncSpaceEmailSection => 'メールアカウント';

  @override
  String get syncSpaceRecoverHint =>
      'メールアドレスを連携済みの場合は、そのアドレスでサインインしてください。それ以外の場合は、スペースIDとパスワードを入力してください。IDはスペースの設定で確認できます。';

  @override
  String get syncSpaceJoinByDevice => '別のデバイスから参加';

  @override
  String get syncSpaceJoinExisting => '既存のスペースに参加';

  @override
  String get syncSpaceRecommended => 'メールなし';

  @override
  String get syncSpaceRecoveryKey => '復旧キー';

  @override
  String get syncSpaceRecoveryWarning =>
      'このキーを安全な場所に保管してください. 共有スペースへのアクセスを許可できます. すべてのデバイスとこのキーが失われた場合、そのスペースは回収できません。';

  @override
  String get syncSpaceNoKey =>
      'このデバイスには、保存された回復キーがありません. あなたは交換キーを作成することができます。';

  @override
  String get syncSpaceCopyKey => 'キーをコピー';

  @override
  String get syncSpaceSavedKey => 'キーを保存しました';

  @override
  String get syncSpaceRotateKey => '復旧キーを置き換える';

  @override
  String get syncSpaceRotateWarning =>
      '前回の復元キーは動作を停止します. 配列されたデバイスは接続され続けます. 交換キーを保存します.';

  @override
  String get syncSpaceWaiting =>
      '管理者に「Share & Sync 」を開いて既存のデバイスにデバイスを追加し、このコードをスキャンまたは入力してください。';

  @override
  String get syncSpaceExpires => '既存のデバイスが承認するまで、データは共有されません。';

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
  String get syncSpaceKeyMissingDescription => 'このデバイスをスペースパスワードでロック解除します。';

  @override
  String get syncSpaceGetKey => '別のデバイスから取得';

  @override
  String get syncSpaceApprove => 'デバイスを追加';

  @override
  String get syncSpaceVerify =>
      'デバイス名とパイリングコードを確認します。 承認により、このデバイスは共有ライブラリおよびリモートメディアサービスにアクセスできます。';

  @override
  String get syncSpaceReject => '拒否';

  @override
  String get syncSpaceCode => 'ペアリングコード';

  @override
  String get syncSpaceScan => '新しいデバイスのQRコードをスキャン';

  @override
  String get syncSpaceCameraFallback =>
      'カメラが利用できないか、アクセスが拒否されたか、戻ってパイアリングコードを入力します。';

  @override
  String get syncSpaceRequestFailed =>
      '接続とキーまたはコードを確認してください. 配列が終了した場合または拒否された場合は、新しいコードを取得します。';

  @override
  String get syncSpaceRetry => '新しいコードを取得する';

  @override
  String get syncSpaceLeave => 'このスペースとの接続を解除';

  @override
  String get syncSpaceLeaveWarning =>
      '再び参加するには、リンクされたメールでログインするか、Space IDとSpaceパスワードを使用してログインします。 解除すると、このデバイスでの同期とリモートアクセスを終了します。 スペースのソース、見る歴史、設定を削除し、以前のローカルコンテンツを復元します。';

  @override
  String get syncSpaceLinkAccount => 'メールアカウントを連携';

  @override
  String get syncSpaceAccountLinked => 'メールアカウントを連携しました';

  @override
  String get syncSpaceAccountDescription => 'このスペースにアクセスするために電子メールをリンクします。';

  @override
  String get syncSpaceAccountConflict =>
      'このアカウントまたはスペースは既にリンクされています。既存のスペースを使用して、異なるスペースからのデータは自動的に統合されません。';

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
      '何が起こったのか? 何を期待していたのか? パスワードや他の機密情報を避けてください。';

  @override
  String get userFeedbackName => '名称(オプション)';

  @override
  String get userFeedbackEmail => '電子メール(オプション)';

  @override
  String get userFeedbackSubmit => 'フィードバックを送る';

  @override
  String get userFeedbackSuccess => 'フィードバックありがとうございます!';

  @override
  String get userFeedbackError => 'フィードバックは送れませんので、もう一度お試しください。';

  @override
  String get userFeedbackRequired => '説明を入力してください。';

  @override
  String get userFeedbackRequiredLabel => ' (必要)';

  @override
  String get userFeedbackUnavailable => 'フィードバックは現在利用できませんので、後で再度お試しください。';

  @override
  String get userFeedbackMessage => '描写';

  @override
  String get updateCheck => 'Update をチェック';

  @override
  String get updateChecking => 'チェック...';

  @override
  String updateAvailable(String version) {
    return '新しいバージョン $version が利用可能';
  }

  @override
  String get updateViewRelease => '見る 更新';

  @override
  String get updateLater => '後日';

  @override
  String get updateIgnore => 'このバージョンを無視';

  @override
  String get updateCurrent => '利用可能な最新バージョンを使用しています。';

  @override
  String get updateRequiredTitle => 'アップデートが必要です';

  @override
  String get updateRequiredSync => 'スペースの同期を再開するには、OpenPlayX をアップデートしてください。';

  @override
  String get updateAppleTvInstructions =>
      'Apple TV で App Store を開き、OpenPlayX を検索して「アップデート」を選択してください。';

  @override
  String get updateCheckFailed => '更新は確認できませんでしたので、もう一度お試しください。';

  @override
  String get updateOpenFailed => '更新ページを開くことができませんでした。';

  @override
  String get connectorBindTitle => 'コネクターを接続する';

  @override
  String get connectorBindHint =>
      'Connector ページでペアリング コードを作成し、スキャンまたはここで入力します。';

  @override
  String connectorBindConfirm(String name, String space, String code) {
    return '「$name」をこのスペースに結び付けるか?\n\nスペース: $space\nコード : $code\n\nこのスペースのデバイスは、このコネクタによって公開されたメディアサービスにアクセスできるようになります。';
  }

  @override
  String get connectorBindApprove => 'レビュー&Bind';

  @override
  String get connectorBindScan => 'スキャンコネクタ QRコード';

  @override
  String get connectorBindDone => '接続が承認され、コネクタは自動的に接続を終了します。';

  @override
  String get connectorBindInvalid =>
      '正しい 10 文字の Connector パアリング コードを入力するか、そのコード QR をスキャンします。';

  @override
  String get connectorBindExpired =>
      'このパイアリングコードは既に使用済みまたは使用済みです コネクタで新しいコードを作成します。';

  @override
  String get connectorBindFailed =>
      'このコネクタを接続できません。接続を確認し、このデバイスがスペース管理者であることを確認します。';

  @override
  String get connectorBindAdminRequired =>
      'スペース マネージャー デバイスで Connector コードをスキャンします。';

  @override
  String get connectorKeyTitle => 'パスワードの同期を許可';

  @override
  String connectorKeyConfirm(String name) {
    return 'メディアパスワードを同期する「$name」を許可しますか?\n\nアプリはこのコネクタのためのスペースキーのみを暗号化します。このキーを使用して、デバイスがログインできるように、サービスパスワードを安全に共有します。';
  }

  @override
  String get connectorKeyApprove => '許可';

  @override
  String get connectorKeyNeedsScan =>
      'コード QR をコネクタでスキャンします. 入力したペアリング コードは、暗号化 キーを共有できません。';

  @override
  String get connectorKeyMissing => 'このデバイスでスペースをロックし、再度試してみてください。';

  @override
  String get syncCurrentAccountRole => '現在の口座役割';

  @override
  String get syncDeviceRoleAdmin => '管理人';

  @override
  String get syncDeviceRoleMember => '家族メンバー';

  @override
  String get syncDeviceRoleUnknown => '未確認 — sync to check';

  @override
  String get syncDeviceRolesHint =>
      '管理者はデバイスとコネクタの結合を承認し、メンバーは共有メディアを同期し、再生することができます。';

  @override
  String get syncSpaceOverview => 'スペースの詳細';

  @override
  String get syncSpaceOverviewHint =>
      'このスペースに関連するすべてのもの:アカウント、デバイス、コネクター、サービス、共有リソース。';

  @override
  String get syncSpaceId => 'スペースID';

  @override
  String get syncSpaceLinkedEmail => '連携済みメールアドレス';

  @override
  String get syncSpaceNoEmail => 'リンクなし';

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
    return 'アドミン $admins · メンバー $members';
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
  String get syncSpaceDeviceRevoked => 'アクセスを取り消しました';

  @override
  String syncSpaceServiceCount(int count) {
    return 'サービス $count 件';
  }

  @override
  String get syncProgressUploads => '再生の進捗のアップロード';

  @override
  String get syncProgressQueued => 'Upload を待つ';

  @override
  String get syncProgressQueuedHint => '接続したときに自動でアップロードします。';

  @override
  String get syncProgressUnmapped => 'メディア登録を待つ';

  @override
  String get syncProgressUnmappedHint => 'リソースが登録されると自動的に列車されます。';

  @override
  String get syncProgressUploadsFooter =>
      'ここには再生の進捗のみが表示されます。カタログのアップロード状況は上部に表示されます。';

  @override
  String get serverEnvironment => 'サーバー環境';

  @override
  String get serverProduction => '生産サーバー';

  @override
  String get serverTest => 'テストサーバー(api-local)';

  @override
  String get serverEnvironmentDescription => 'サーバーを変更した後、アプリを再起動します。';

  @override
  String get serverSwitchTitle => '次回のランキングでサーバーを変える?';

  @override
  String get serverSwitchDescription =>
      'それぞれのサーバーには別々のローカルデータと認証があります。テストサーバーへの最初の訪問は空っぽで始まります。再起動は生産データを復元します。メディアファイルは削除されません。すべてのアプリウィンドウを完全に終了し、変更を適用するために再開します。';

  @override
  String get serverRestartRequired => '再起動必要';

  @override
  String get serverRestartDescription =>
      '選択が保存されます. すべてのアプリウィンドウを完全に終了し、再開します. その時まで、このアプリは現在のサーバーとデータを使用し続けます。';

  @override
  String get syncWatchGroup => 'グループ見る';

  @override
  String get syncWatchGroupDefault => '既定の視聴グループ';

  @override
  String get syncWatchGroupIndependent => '独立して見る(新グループ)';

  @override
  String get syncWatchGroupName => 'グループ名';

  @override
  String get syncWatchGroupHint => 'グループ内のデバイスは、共有メディアをすべて見ることができます。';

  @override
  String get syncWatchGroupChangeHint =>
      'このデバイスは、新しいグループの時計の進捗状況を使用します. 以前の進捗状況と、今遊んでいるものは、古いグループと一緒に残ります。';

  @override
  String get syncScanImage => '写真から QR コードをスキャンする';

  @override
  String get syncScanImageFailed =>
      '無効な QR コードが見つかりました。現在のペアリング スクリーンショットを選択します。';

  @override
  String get spaceManagementTitle => '共有と同期';

  @override
  String get spaceHomeHint => '共有メディア、視聴グループ、および接続されたデバイスを管理します。';

  @override
  String get spaceFamilyWatching => '家族観察';

  @override
  String get spaceViewingGroups => 'グループを見る';

  @override
  String get spaceDevicesTitle => 'デバイス管理';

  @override
  String get spaceMediaConnections => 'メディアとコネクション';

  @override
  String get spaceSharedMedia => '共有コンテンツ';

  @override
  String get spaceConnections => '遠隔アクセス';

  @override
  String get spaceConnectionDetails => 'Relay Connection & Diagnostics について';

  @override
  String get spaceSettingsTitle => 'スペース設定';

  @override
  String get spaceSyncPreferences => '同期の詳細';

  @override
  String get spaceAccountRecovery => 'アカウント管理';

  @override
  String get spaceThisViewingGroup => 'このデバイスのグループ';

  @override
  String get spaceSearchResources => '名前による資源検索';

  @override
  String get spaceShowMore => 'もっと見せて';

  @override
  String get subtitleSize => 'Subtitle サイズ';

  @override
  String get subtitleDefaultLanguage => '字幕の既定の言語';

  @override
  String get asrOpenAiCompatible => 'オープン対応';

  @override
  String get errSelectSmbShare => 'SMB シェアを最初に選択します。';

  @override
  String get errConfigureSmbShare => 'ターゲット SMB を共有する。';

  @override
  String get errTargetFolderIsFile => 'ターゲットフォルダはファイルです。';

  @override
  String get errPartialDestinationChanged => '部分的な目的地が変わりました。';

  @override
  String get errInvalidDestinationName => '無効なファイルの目的地';

  @override
  String get errWriteFolderRelative => 'フォルダは、ソースルートに相対的になければなりません。';

  @override
  String get errTransferTooLarge => 'ファイルは予想以上に大きい。';

  @override
  String get errTransferIncomplete => 'ファイルの転送が不完全でした。';

  @override
  String get errDestinationNotDirectory => '目的地はディレクトリではありません。';

  @override
  String get errSourceNotWritable => 'ターゲットソースは書き込みができません。';

  @override
  String get errTransferCancelled => '転送キャンセル';

  @override
  String get errTransferSameNameLimit => '同じ名前のファイルが多すぎる。';

  @override
  String get syncEventPause => '休憩';

  @override
  String get syncEventComplete => '完成';

  @override
  String get syncEventExit => 'プレイヤー閉鎖';

  @override
  String get syncEventSeekBefore => '探す前に';

  @override
  String get syncEventProgress => '進捗を保存しました';

  @override
  String get syncEventStart => '再生を開始';

  @override
  String get syncEventBackground => 'App バックアップ';

  @override
  String get syncEventMarkWatched => '注目されたようにマーク';

  @override
  String get syncEventMarkUnwatched => '未視聴に設定';

  @override
  String get syncEventClear => '進歩明確化';

  @override
  String get syncEventRestoreBefore => '進歩を回復する前に';

  @override
  String get syncEventRestore => '回復進歩';

  @override
  String get billingPaymentIssue => '更新支払いに問題が発生しました. サブスクリプションした支払い方法を更新します。';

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
  String get billingContactAdmin => 'スペース管理者に連絡してプランを変更します。';

  @override
  String get billingRelayContactAdmin =>
      'このスペースはリレーのトラフィックがなくなりました。スペース管理者に連絡するか、次の請求期間を待つ。';

  @override
  String get billingMemberLimit =>
      'This Space はメンバー制限に達しました。このデバイスで既存のメンバーを選択したり、プランをレビューしたりします。';

  @override
  String get billingLocalPlayback => 'メンバーはこのプランを共有しています. ローカルプレーバックは常に利用可能です。';

  @override
  String get billingFamilyPlans => 'ファミリー';

  @override
  String get billingContinue => '続ける';

  @override
  String get billingConfirmPlan => 'プラン確認';

  @override
  String billingChannel(String channel) {
    return '支払いチャンネル:$channel';
  }

  @override
  String get billingRenewalTerms => '毎月請求され、自動的に更新されます。支払う場所の最終合計と更新日を確認します。';

  @override
  String get billingChangeTerms =>
      'チェックアウト時には、最終料金、有効期限、変更が効力を生ずる時をチェックしてください。';

  @override
  String get billingCancelTerms =>
      'サブスクリプションした場所の自動更新をオフにします. あなたの有料プランはこの請求期間を通じて続きます. then Free limits apply.';

  @override
  String get billingManageTerms => '更新を管理し、支払い方法を更新したり、サブスクリプトした請求書を表示したりします。';

  @override
  String get billingTitle => 'サブスクリプション';

  @override
  String get billingLoginRequired => '購入前にスペース設定でアカウントをログインしてリンクします。';

  @override
  String get billingUnavailable => '登録情報は利用できませんので、後で再度お試しください。';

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
  String get billingReserved => 'アクティブセッションのための予約';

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
  String get billingOriginalChannel => 'このサブスクリプションを購入した場所で管理します。';

  @override
  String get billingStoreUnavailable => 'ストアまたはサブスクリプション製品は、このデバイスでは利用できません。';

  @override
  String get billingPurchaseFailed => '購入を確認できませんでした 購入を更新または復元し、再度お試しください。';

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
  String get billingPurchaseInProgress => '購入は既に進行中ですが、後で再度お試しください。';

  @override
  String get billingQuotaExhausted =>
      'このスペースはリレートラフィックがなくなりました. Upgrade or wait for the next billing period.';

  @override
  String get billingIntro => '家にいるみんなのために、もう少しスペースを。';

  @override
  String get billingCurrentPlan => '現在のプラン';

  @override
  String get billingNoSubscription => 'サブスクリプション不要';

  @override
  String get billingFreeDescription => '利用できるのは、サブスクリプションなしでも';

  @override
  String get billingChoosePlan => 'プランを選択する';

  @override
  String get billingPricePending => '価格 未提供';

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
    return '$amount MB/s まで';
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
    return '$amount GB 使用済み';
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
  String get usageScope => '公式のリレーを通じて送信する場合のみ、この許可を使用します。ローカル接続と独自のリレーは別々です。';

  @override
  String get usageNotEnabled => '使用追跡はまだ利用できません. プランが有効になったらここに表示されます。';

  @override
  String get plAudioCdRequired => 'CDA ファイルは、オーディオ CD を指します。';

  @override
  String get plProtectedAudioUnsupported =>
      'Protected Audible/AAX 再生はサポートされていません; 許可された未暗号のオーディオ ファイルを選択します。';

  @override
  String get tvSettingsDescription =>
      '再生、サブタイトル、外観、共有を調整します。\nより多くのオプションのための設定を開きます。';

  @override
  String get videoCacheTitle => '動画キャッシュ';

  @override
  String get videoCacheDescription =>
      '動画のインデックス、最近再生したデータ、先読みしたデータをこのデバイスに保存します。アプリを再起動しても保持されます。';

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
  String get plInfoDynamicRange => 'Source Dynamic Range ダイナミック・レンジ';

  @override
  String get plInfoVideoOutput => '展示出力';

  @override
  String get plInfoRenderer => 'ビデオレンダー';

  @override
  String aiToolCallsSummary(int count) {
    return 'ツール・コール $count';
  }

  @override
  String get aiReasoningDetails => '理性';

  @override
  String get deviceEnrollmentTitle => 'この装置を設定する';

  @override
  String deviceEnrollmentCount(int used, int limit) {
    return 'デバイス: $used/$limit';
  }

  @override
  String get deviceEnrollmentFull => 'デバイス制限が達成されました. デバイスを選択して、このデバイスに置き換える。';

  @override
  String get deviceEnrollmentAvailable =>
      'このデバイスで継続するか、古いデバイスを選択して置き換えることができます。';

  @override
  String get deviceEnrollmentReplace => '選択したデバイスを置き換え、継続する';

  @override
  String get deviceEnrollmentContinue => 'このデバイスで続ける';

  @override
  String get deviceEnrollmentConfirm =>
      '選択したデバイスはサインアウトされ、アクセスが失われ、その時計の履歴は残っており、このデバイスはその時計グループを使用します。';

  @override
  String get deviceEnrollmentAuthRequired =>
      'Space Administrator アカウントで再度ログインしてデバイスを管理します。';

  @override
  String get deviceEnrollmentRefresh => 'リフレッシュデバイス';

  @override
  String get spaceAutomaticSync => '自動シンクが起動';

  @override
  String get spaceAutomaticSyncHint => '変更は、背景で自動的に同期します。';

  @override
  String get spaceSyncWaiting => 'Sync を待つ';

  @override
  String get spaceSyncWorking => '同期中';

  @override
  String get pairingDeviceHeading => '視覚装置を追加';

  @override
  String get pairingDevicePrepare => '新しいデバイスでは、既存のスペースに加わるを選択し、QRコードを画面に残します。';

  @override
  String get pairingDeviceReview => 'デバイスの名前を確認し、その表示グループを選択します。';

  @override
  String get pairingConnectorHeading => 'あなたのメディアサービスを接続する';

  @override
  String get pairingConnectorPrepare =>
      'Connectorマネージャーで「設定」→「スペースに接続」→「ペアリングコードを作成」を開き、コードを画面に表示したままにしてください。';

  @override
  String get pairingConnectorReview =>
      '確認する前に、Connector 名を確認してください。その公開メディアサービスは、このスペースで利用可能になります。';

  @override
  String get pairingPrepare => '他のデバイスで準備';

  @override
  String get pairingConfirm => '確認する前に確認';

  @override
  String get pairingManual => '代わりにコードを入力する';

  @override
  String get pairingCodeHint =>
      '他のデバイスに表示されたコードを使用するか、またはそのパイアリングリンクを貼り付けます。Validity follows the generating device; if it expires, generate a new code there. 生成デバイスに適用されます。';

  @override
  String get pairingReview => '次へ：詳細を確認';

  @override
  String get pairingScanHint =>
      'もう一方のデバイスに表示されたQRコードをスキャンしてください。追加する前に詳細を確認できます。';

  @override
  String get billingPrivacyPolicy => 'プライバシーポリシー';

  @override
  String get billingTermsOfUse => '利用条件';

  @override
  String get accountDeleteTitle => 'アカウント削除';

  @override
  String get accountDeleteDescription => 'アカウントを永久に削除し、デバイス間でログアウトします。';

  @override
  String get accountDeleteConfirmBody =>
      'あなたの OpenPlayX アカウントは永久に削除され、すべてのデバイスでサインアウトされます。App Store、Google Play、またはサブスクリプションしたウェブサイトで、アクティブなサブスクリプションを別々にキャンセルします。';

  @override
  String get accountDeleteConfirmAction => '永久削除';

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
      'オプション. 少なくとも 12 文字を使用して、新しいデバイスでサポートされた保存されたサービス認証をロック解除します. あなたのスペースパスワードはサーバーに送信されません.';

  @override
  String get spacePasswordUnlockHint =>
      'スペースパスワードを一度入力して、このデバイスで保存されたサービスパスワードを解除します。';

  @override
  String get spacePasswordConfirm => 'スペースのパスワードを確認';

  @override
  String get spacePasswordPrevious => '現在のスペースのパスワード';

  @override
  String get spacePasswordInvalid => 'パスワードが間違っているか、暗号化されたバックアップが変更されました。';

  @override
  String get spacePasswordLength => '12文字以上、UTF-8で1,024バイト以内にしてください。';

  @override
  String get spacePasswordMismatch => 'パスワードは一致しない。';

  @override
  String get spacePasswordForgot => 'スペースのパスワードを忘れた場合';

  @override
  String get spacePasswordReset => 'スペースのパスワードをリセット';

  @override
  String get spacePasswordResetWarning =>
      'リセットは暗号化キーを置き換える。保存された暗号化されたサービス認証情報は再度入力する必要があり、ライブラリと視聴履歴は残ります。';

  @override
  String get spacePasswordLegacyMissing =>
      'このデバイスは既存の暗号化キーを保有していません。既存のデバイスからアクセスするか、リンクされたメールアカウントでリセットして、サービス認証情報を再度入力します。';

  @override
  String get spacePasswordFailed => '接続を確認し、別のデバイスがパスワードを変更した場合は、このページを再度開きます。';

  @override
  String get spacePasswordRemember =>
      'このパスワードを保持する 別々の回復キーはありません. デバイスがスペースをロックできない場合は、リンクされたメールアカウントがそれをリセットできますが、保存されたサービス認証情報を再度入力する必要があります。';

  @override
  String get spacePasswordSpaceId => 'スペースID';

  @override
  String get spacePasswordRecoverHint =>
      'メールアドレスを連携済みの場合は、そのアドレスでサインインしてください。それ以外の場合は、スペースIDとパスワードを入力してください。IDはスペースの設定で確認できます。';

  @override
  String get spacePasswordLegacyRecovery => '旧形式の復旧キー';

  @override
  String get spacePasswordSkip => '今じゃなくて';

  @override
  String get spacePasswordSkipHint => '新しいデバイスは、各サービスのためのパスワードまたはトークンが必要です。';

  @override
  String get extLocalToken => 'このデバイスのトークン';

  @override
  String get extLocalTokenHint =>
      'このトークンはこのデバイスに残ります. あなたはあなたのスペースパスワードなしでサービスを使用することができます。';

  @override
  String get spacePasswordAnonymousSkipHint =>
      'リンクされた電子メールやスペースパスワードがなければ、すべての接続されたデバイスを失うと、このスペースは復元できないことを意味します。';

  @override
  String get flowNext => '続ける';

  @override
  String get flowDetails => 'もっと学ぶ';

  @override
  String get flowEmailTitle => 'あなたのメールは何ですか?';

  @override
  String get flowEmailHint => '確認コードを送信します。';

  @override
  String get flowCodeTitle => 'あなたのメールチェック';

  @override
  String get flowAccountTitle => 'ログインパスワードを選択';

  @override
  String get flowAccountHint => 'アカウントへのサインインに使います。12文字以上を入力してください。';

  @override
  String get flowSyncTitle => 'サービスパスワードをシンクしますか?';

  @override
  String get flowSyncHint =>
      'このスペースを回復し、新しいデバイスで保存されたサービス認証をロックするために使用され、電子メールのログインパスワードから別々に。';

  @override
  String get flowEnableSync => 'Password Sync を有効にする';

  @override
  String get flowNewTitle => 'スペースパスワードを選択';

  @override
  String get flowNewHint =>
      '少なくとも 12 文字. 新しいデバイスでのスペース回復に使用され、電子メールのログインパスワードとは別に。';

  @override
  String get flowConfirmTitle => 'もう一度入力する';

  @override
  String get flowConfirmHint => '新しいスペースパスワードをもう一度入力します。';

  @override
  String get flowUnlockTitle => '保存済みのサービスパスワードのロックを解除';

  @override
  String get flowUnlockHint => 'このデバイスで一度だけ解除する必要があります。';

  @override
  String get flowCurrentTitle => '現在のスペースパスワードを入力する';

  @override
  String get flowCurrentHint => '確認して、新しいパスワードを選択します。';

  @override
  String get flowResetTitle => 'パスワードシンクを再起動するには?';

  @override
  String get flowResetHint => 'サービスパスワードを再度入力する必要があります. あなたのライブラリと歴史の見る滞在。';

  @override
  String get flowResetContinue => 'アカウントをチェックし続ける';

  @override
  String get flowResetVerify => 'メールアカウントをチェック';

  @override
  String get flowResetVerifyHint => '自分のログインパスワードを入力します。';

  @override
  String get flowSpaceIdTitle => 'あなたのスペースを入力する ID';

  @override
  String get flowSpaceIdHint => '元のデバイスのスペース設定で検索します。';

  @override
  String get flowPasswordSaved => 'Password Sync が有効';

  @override
  String get flowPasswordChanged => 'スペースパスワード変更';

  @override
  String get flowPasswordReset => 'スペースのパスワードをリセットしました';

  @override
  String get flowPasswordUnlocked => 'このデバイスは、ブロック解除';

  @override
  String get flowAnonymousWarning =>
      'パスワードを省略する場合は、接続されたデバイスを保持します. メールやパスワードがなければ、すべてのデバイスを失うことは、このスペースを回復できないことを意味します。';

  @override
  String get flowNotNow => '今じゃなくて';

  @override
  String flowStep(int current, int total) {
    return 'ステップ $current of $total';
  }

  @override
  String get flowSyncOff => 'パスワード シンクオフ';

  @override
  String get flowSyncOn => 'パスワード シンク ON';

  @override
  String get flowDeviceLocked => 'Unlock on this device (このデバイスでロックを解除)';

  @override
  String get spaceHomeIdentity => '私のスペース';

  @override
  String get spaceHomeDaily => 'あなたのデバイスで使用する';

  @override
  String get spaceHomeManage => 'あなたの空間を管理';

  @override
  String get spaceHomeDevicesHint => 'このスペースのデバイスを見る';

  @override
  String get spaceHomeMediaHint => '共有するメディアソースを選択し、共有メディアを閲覧する';

  @override
  String get spaceHomeRemoteHint => 'ホームコネクタ、共有サービス、リレー使用の管理';

  @override
  String get spaceHomeAccountHint => 'メール管理とログイン';

  @override
  String get spaceRemotePurpose => '遠く離れた時にホームサービス';

  @override
  String get spaceRemoteHint => 'ホームコネクタを接続し、その後公開するサービスを使用します。';

  @override
  String get spaceConnectorMeaning => 'Connectorはご自宅のサービスに接続します';

  @override
  String get spaceConnectorMeaningHint => 'あなたの NAS などのホーム サービスをこのスペースに接続します。';

  @override
  String get spaceRelayMeaning =>
      'Relay provides the remote path. リレーは遠隔路を提供します。';

  @override
  String get spaceRelayMeaningHint => 'アプリとコネクタ間の接続を前進させます; ノードは自動的に選択されます。';

  @override
  String get spaceRemoteEmpty => 'ホーム > まだ接続されていない';

  @override
  String get spaceRemoteEmptyHint =>
      '以下の手順に従って、ホームコンピュータまたは NAS に Connector をインストールして接続します。';

  @override
  String get spaceDiagramPhone => 'あなたの電話';

  @override
  String get spaceDiagramForward => '遠隔送信';

  @override
  String get spaceDiagramHome => 'ホーム >';

  @override
  String get spaceDiagramConnect => '接続サービス';

  @override
  String get spaceDiagramServices => 'ホームサービス';

  @override
  String get spaceDiagramAutomatic => 'Relay Node が自動的に選択されます。';

  @override
  String get spaceDiagramAccessible =>
      'リモートアクセス: 電話アプリが Relay を介してホーム コネクタに接続してファイルにアクセスしたり、ダウンロードサービスを使用します。';

  @override
  String get spaceDiagramExamples => 'ファイル / メディア / ダウンロード';

  @override
  String get spaceConnectorDownload => 'Connectorをダウンロードしてインストール';

  @override
  String get spaceConnectorDownloadStep => '1. Connectorをダウンロードしてインストール';

  @override
  String get spaceConnectorBindStep => '2.この空間に縛られる';

  @override
  String get spaceConnectorDownloadFailed =>
      'ダウンロードページを開くことができませんでしたので、もう一度お試しください。';

  @override
  String get spaceConnectorAdd => 'コネクター追加';

  @override
  String get spaceAddDeviceHint => '新しいデバイスに表示される QR コードをスキャンします。';

  @override
  String get spaceReviewDevice => 'デバイスレビュー';

  @override
  String get spaceDeviceGroupQuestion => 'どのグループがこのデバイスを使用するべきですか?';

  @override
  String get spaceDeviceNewGroup => 'Watch Group を作成する';

  @override
  String get spaceDeviceConfirm => 'デバイスを確認して追加する';

  @override
  String get spaceDeviceApproved => '機器が承認され、自動的に加入します。';

  @override
  String get syncSpaceJoining => '承認されました。このデバイスを設定しています…';

  @override
  String get spacePairingUnavailable =>
      'このリクエストは、もはや利用できません。新しいデバイスに新しいコードを要求します。';

  @override
  String get spacePairingKeyMismatch =>
      'QR コードとリクエストが一致しません 新しいデバイスに新しいコードを要求します。';

  @override
  String get spaceRemoteStatusUnavailable => 'コネクタの状態が表示されません。';

  @override
  String get spaceRemoteNoPublishedServices => 'アクティブサービスなし';

  @override
  String get spaceRemoteServicesPublished => 'Home サービス 掲載';

  @override
  String get spaceRemotePublishedHint =>
      '別のネットワークから公開されたサービスをテストして、リモートアクセスを確認します。';

  @override
  String get spaceRemoteSetupTitle => 'コネクターを設定する';

  @override
  String get spaceRemoteInstallStepHint =>
      'Connector を自宅で起動するデバイスにインストールして起動します。';

  @override
  String get spaceRemoteBindStepHint =>
      'コード QR をスキャンするか、Connector によって示されたパアリング コードを入力します。';

  @override
  String get spaceRemotePublishStep => '3. サービスを公開する';

  @override
  String get spaceRemotePublishStepHint =>
      'Connector Manager で、共有したいサービスを追加して有効にします。';

  @override
  String get spaceRemoteHowItWorks => 'Remote Access がどのように機能するか';

  @override
  String get spaceRemoteMediaAccess => 'メディアアクセス';

  @override
  String get spaceRemoteMediaAccessHint =>
      '通常のようにライブラリから再生します。OpenPlayX は、必要に応じて公開されたソースのためのリレーと、利用可能な場合に直接接続を使用します。';

  @override
  String get spaceRemoteServiceAccess => 'API / MCP アクセス';

  @override
  String get spaceRemoteServiceAccessHint =>
      '「設定」→「プラグイン」→「MCP拡張機能」で公開済みのMCPサービスを開き、接続を確認します。';

  @override
  String get spaceRemoteOtherServices => 'その他の公開サービス';

  @override
  String get spaceRemoteConnectorStatus => 'コネクターの状態';

  @override
  String get spaceRemoteNoRelayReport => 'レイアウト接続はまだありません。';

  @override
  String spaceRemoteLastRelayReport(String time) {
    return '最終回のレイヤーレポート $time';
  }

  @override
  String get diagTitle => '診断';

  @override
  String get diagHealth => '健康システム';

  @override
  String get diagChecking => 'チェック...';

  @override
  String diagIssues(int count) {
    return '注目すべき項目:$count';
  }

  @override
  String get diagNoIssues => '検証済みチェックの問題なし';

  @override
  String get diagNoVerifiedIssues => '検証された結果を待つ';

  @override
  String diagLastChecked(String time) {
    return 'チェックイン $time';
  }

  @override
  String diagLastSync(String time) {
    return '最後の同期試み: $time';
  }

  @override
  String get diagPlaybackIssue => '再生とアクセス';

  @override
  String get diagSources => 'メディアソース';

  @override
  String get diagSync => 'スペース・シンク';

  @override
  String get diagPlayerStorage => 'プレイヤーとストレージ';

  @override
  String get diagExternal => 'AI 外部サービス';

  @override
  String get diagHealthy => '普通';

  @override
  String get diagAttention => '注意が必要';

  @override
  String get diagUnavailable => '未利用';

  @override
  String get diagUnconfigured => '非構成';

  @override
  String get diagUnknown => '未知の';

  @override
  String get diagRecorded => 'このデバイスで利用可能な最新の状態に基づいて。';

  @override
  String get diagUnchecked => '最新の状態は確認されていません。';

  @override
  String get diagTimeout => 'チェックが終了しました. 再度試してみるか、接続設定を確認してください。';

  @override
  String get diagCheckFailed => '検査は原因を確認できませんでした。';

  @override
  String get diagAccessDenied => 'アクセスが拒否されました. ソースの許可を確認するか、または再度サインインします。';

  @override
  String get diagFileMissing => '求められたメディアは見つかりませんでした。';

  @override
  String get diagNoRoute => '要求された接続ルートは利用できません。';

  @override
  String get diagSyncPending => 'このデバイスには、同期を待つ変更があります。';

  @override
  String get diagSyncFailed => '最後のシンクスは問題を報告しました。';

  @override
  String get diagSpaceKey => '保護されたデータを同期するには、このデバイスでスペースのロックを解除してください。';

  @override
  String get diagProfile => 'Relay プロフィールはロードできませんでしたか、または有効期限が切れました。';

  @override
  String get diagRelayConfigured => 'Relayルートは設定済みです。現在接続できるかどうかはまだ確認されていません。';

  @override
  String get diagPaymentIssue => 'サブスクリプションは支払い問題を報告しました。';

  @override
  String get diagLowDisk => '利用可能なデバイスストレージは低い。';

  @override
  String get diagUnknownDisk => '再生がサポートされています ストレージ容量はこのデバイスではご利用いただけません。';

  @override
  String get diagUnsupportedPlayer => 'このデバイスで利用できる再生エンジンがありません。';

  @override
  String get diagFolderReachable => '現在のアクセスを使用してソース フォルダをリストすることができます。';

  @override
  String diagConfiguredCount(int count) {
    return 'コンフィギュレーション : $count';
  }

  @override
  String diagPending(int count) {
    return '変更の予定:$count';
  }

  @override
  String diagDisk(String amount) {
    return 'このデバイスで利用可能: $amount GB';
  }

  @override
  String diagQuota(String amount) {
    return 'レレイヤーの残りの許可: $amount GB';
  }

  @override
  String get diagSourceHint =>
      'フォルダチェックは、サポートされている直接ソースで利用できます。Remote ソースと Cloud ソースは、最新のレコード状態を使用します。';

  @override
  String get diagCheckFolder => 'チェック';

  @override
  String get diagRetrySync => 'リリース シンク';

  @override
  String get diagOpenSettings => 'オープン関連設定';

  @override
  String get diagTechnical => '技術詳細';

  @override
  String get diagReport => 'レポート&Feedback';

  @override
  String get diagReportHint => '予告、コピー、または診断レポートを添付します。';

  @override
  String get diagReportPreview => 'Preview レポート';

  @override
  String get diagPrivacy =>
      'レポートには、チェック結果とタイムスタンプが含まれています. It excludes source names, paths, addresses, credentials, and media content.';

  @override
  String get diagEnvironment => 'アプリとOSバージョンが含まれています。';

  @override
  String get diagSaveReport => 'JSON レポートを保存';

  @override
  String get diagExportFailed => 'レポートを輸出できませんでした. 再度お試しください.';

  @override
  String get diagFeedbackPrivacy =>
      'OpenPlayX は、送信を選択したときにメッセージと選択したレポートを送信します。';

  @override
  String get diagReproSteps => '再生するためのステップ(オプション)';

  @override
  String get diagAttach => '診断報告書の添付';

  @override
  String diagLastObserved(String time) {
    return '最終回のレレイアウトレポート: $time';
  }

  @override
  String get diagConnectorReported =>
      'Connector が Relay ノードを報告しました. Live reachability has not been verified.';

  @override
  String get diagRecheckMedia => 'メディアをもう一度チェック';

  @override
  String get diagRetryPlayback => '戻って再生をやり直す';

  @override
  String get diagMediaAccess => 'ファイルアクセス';

  @override
  String get diagDirectPath => '直接の道';

  @override
  String get diagRelayPath => 'リレー・パス';

  @override
  String get diagDecoder => 'デコード';

  @override
  String get diagFileReachable => 'ソースがこの項目をリストしたか、またはデバイスがローカルファイルを開いた。';

  @override
  String get diagDirectReachable => '直接のエンドポイントは、その配列されたアイデンティティで答えました。';

  @override
  String get diagDirectUnavailable => 'このデバイスから直接エンドポイントを確認できませんでした。';

  @override
  String get diagRelayEntryReachable =>
      'リレー エントリは、TLS チェックを通り過ぎました. Media access still needs verification.';

  @override
  String get diagRelayEntryUnavailable => 'Relay 入力はアクセスまたは検証できませんでした。';

  @override
  String get diagConnectorRecent => 'Connectorは最近、Relayノードを報告しました。';

  @override
  String get diagConnectorStale =>
      'Connector は最近、リレーノードを報告していません。再生が影響を受けた場合、サーバーをチェックします。';

  @override
  String get diagSyncConflict => '構成変更は別の変更と衝突します。Space sync でそれをレビューします。';

  @override
  String get diagCodecUnverified => 'コーデックの互換性は、プレーヤー内のメディアを開くことによってのみ確認できます。';

  @override
  String get diagCompatibilityTried => 'プレイヤーはすでに2回目のデコードエンジンを試みました。';

  @override
  String get diagProtectedMedia =>
      'このメディアはオーディオディスクを必要とするか、サポートされていないコピー保護を使用します。';

  @override
  String get diagExternalVerified => 'モデルディレクトリまたはツールリストは、構成された機能を確認しました。';

  @override
  String get diagExternalIncompatible =>
      'サービスは応答したが、モデルディレクトリやツールリストは構成に一致しなかった。';

  @override
  String get diagNetworkUnavailable => '現在の接続を通じてソースにアクセスすることはできませんでした。';

  @override
  String get diagCodecs => '発見コード';

  @override
  String get diagCodecIdentified =>
      'ファイルメタデータはこれらのコーデックを識別しました. 再生エンジンはまだ解読を検証する必要があります。';

  @override
  String get remotePlatformForgotPassword => 'パスワード忘れた?';

  @override
  String get remotePlatformForgotPasswordHelp =>
      'アプリ内パスワードのリセットはまだ利用できません. Google または Apple をリンクした場合は、そのプロバイダーにサインインします;既存の Space に加入している場合は、別のデバイスからサインすることもできます。';

  @override
  String get remotePlatformEmailAlreadyRegistered =>
      'このメールはすでに登録されていますので、直接ログインするように切り替えることができます。';

  @override
  String get remotePlatformSwitchToLogin => 'サインインに切り替える';

  @override
  String get syncFailureUnavailable =>
      '現在同期サービスにアクセスできません。ネットワークをチェックして再度試してみてください。キャッシュされたデータはこのデバイスに保存されます。';

  @override
  String get syncFailureNetwork =>
      'ネットワーク接続が同期中に失敗しました. ネットワークをチェックして再度お試しください。';

  @override
  String get syncFailureAuth =>
      '同期セッションが終了したか、検証が必要です。このデバイスにサインインまたは再検証してください。';

  @override
  String get syncContinueLocal => 'Local/Cached Media を活用する';

  @override
  String get spaceNotJoinedStatus => 'スペースに未参加';

  @override
  String get pairingApproveAdminRequired =>
      'Space 管理者だけがデバイスを追加できます。Admin デバイスから承認するか、Space 管理者に助けを求めます。';

  @override
  String get pairingScanUnsupportedTv => 'QR スキャンは TV デバイスでは利用できません。';

  @override
  String get pairingScanUnsupportedPlatform =>
      'QR スキャンはこのプラットフォームではサポートされていません。';

  @override
  String get pairingScanErrorPermission =>
      'カメラのアクセスをシステム設定で許可するか、下の QR 画像を選択するか、または手動でペアリング コードを入力するために戻ります。';

  @override
  String get pairingScanErrorUnsupported =>
      'このデバイスまたはシミュレータで使用可能なカメラが検出されていません。下の QR 画像を選択するか、または手動でペアリング コードを入力するために戻ります。';

  @override
  String get pairingScanBackToManual => 'コードを手動で入力するために戻る';

  @override
  String get syncCoverageSummaryAutoTitle => 'Sync 自動化';

  @override
  String get syncCoverageSummaryAutoBody =>
      'ネットワーク共有およびメディアサーバー(Jellyfin、Emby、Plex):接続設定、暗号化された認証情報、ライブラリカタログ、およびビューリンググループの視聴履歴。';

  @override
  String get syncCoverageSummaryReloginTitle => '各デバイスで再度ログイン';

  @override
  String get syncCoverageSummaryReloginBody =>
      'Cloud ドライブはアカウントとフォルダの設定を同期しますが、ログイン認証はデバイスごとに残ります。';

  @override
  String get syncCoverageSummaryLocalTitle => 'このデバイスだけに留まる';

  @override
  String get syncCoverageSummaryLocalBody =>
      'このデバイスのローカルフォルダやファイルは、決してアップロードまたは同期されません。';

  @override
  String get syncCoverageDetailsTitle => '同期の全項目と詳細';

  @override
  String get syncSpaceRolesPending => '同期の確認待ち';

  @override
  String get spaceRemotePlainIntro =>
      'ホーム メディア ライブラリにアクセスしてストリーミングして、自宅から離れたときに、以下の設定手順に従ってホーム サーバーに接続します。';

  @override
  String get spaceRemoteStepDone => '完了';

  @override
  String get spaceRemoteStepPending => '未完成';

  @override
  String get spaceRemoteBindDoneHint => 'このスペースに結び付ける. 必要に応じて別のコネクタを結ぶことができます。';

  @override
  String get removeSource => '源泉削除';

  @override
  String removeSourceTitle(String name) {
    return '「$name」を削除する';
  }

  @override
  String get removeSourceWillClearTitle => '現地データがクリアされる';

  @override
  String get removeSourceWillKeepTitle => '未触れのまま';

  @override
  String removeSourceClearConnectionItems(int fileSources) {
    return '接続設定、ログイン詳細、$fileSourcesファイルソース(ライブラリインデックス、再生の進捗状況、メディア情報)';
  }

  @override
  String removeSourceActiveWorkNote(int playing, int running) {
    return '$playing アクティブな再生と $running リクエストが完了できます。';
  }

  @override
  String removeSourceClearFileSourceItems(int count) {
    return '図書館のインデックス、ファイルレコード、再生の進捗状況、および $count リンクされたアイテムのメディア情報。';
  }

  @override
  String get removeSourceKeepFilesDetail =>
      'デバイス、NAS、メディアサーバー、またはクラウドストレージ上のオリジナルファイルは削除されません。';

  @override
  String get sourceCommonSection => 'よく使うソース';

  @override
  String get scopeOverlapTitle => 'フォルダーRange Overlaps';

  @override
  String scopeOverlapExact(String name, String path) {
    return 'すでに「$name($path)」として追加されています。';
  }

  @override
  String scopeOverlapCoveredBy(String name, String path) {
    return 'すでに「$name($path)」のマザー・フォルダでカバーされています。';
  }

  @override
  String scopeOverlapCovers(String name, String path) {
    return 'すでに追加されたサブフォルダ「$name」($path)を含みます。';
  }

  @override
  String scopeOverlapMore(int count) {
    return '$count more overlapping folders より多くの重複するフォルダ';
  }

  @override
  String get scopeOverlapReuse => '既存の再利用';

  @override
  String get scopeOverlapAdjust => '選択の調整';

  @override
  String get scopeOverlapContinue => 'とにかく輸入';

  @override
  String get scanProgressTitle => 'スキャンフォルダー';

  @override
  String get scanProgressDoneTitle => '完全スキャン';

  @override
  String get scanProgressFailedTitle => 'スキャン失敗';

  @override
  String get scanProgressScanningHint =>
      '見つかった動画から順に表示されます。すぐに閲覧したり、バックグラウンドでスキャンを続けたりできます。';

  @override
  String get scanProgressDoneEmptyHint =>
      'このフォルダではまだサポートされているビデオファイルが見つかりませんでした。';

  @override
  String get scanProgressStartBrowsing => 'ブラウザ開始';

  @override
  String get scanProgressContinueInBackground => '背景に続く';

  @override
  String get localChangeFolder => 'フォルダー変更';

  @override
  String get localSelectedFolderLabel => '選択したフォルダー';

  @override
  String get localFolderPickCancelled =>
      'フォルダ選択がキャンセルされました. フォルダを選択するために上にタップします。';

  @override
  String get localFolderPermissionDenied =>
      'このフォルダへのアクセス許可が拒否されました. システム設定でストレージへのアクセスを許可し、再度お試しください。';

  @override
  String get localFolderNoVideos =>
      'このフォルダではサポートされているビデオファイルが見つかりませんでした. 別のフォルダを選択したり、後にビデオを追加したりできます。';

  @override
  String get cloudSignInHelpOneDrive =>
      '読み込みのみのアクセス. 以下のルート フォルダを選択します. OneDrive を完全に切断するには、Microsoft アカウントの権限からこのアプリを削除します。';

  @override
  String get cloudSignInHelpGoogleDrive =>
      'Google Driveへのアクセスは読み取り専用です。サインイン後、下から最上位のフォルダーを選択してください。アクセスを完全に取り消すには、Googleアカウントの権限設定でもこのアプリを削除してください。';

  @override
  String get cloudSignInHelpDropbox =>
      'Dropbox への読みに限ったアクセス. ログイン後、下のルート フォルダを選択します. 完全にアクセスを撤回するには、Dropbox Connected Apps の設定でこのアプリを削除します。';

  @override
  String get cloudDisconnectHelpOneDrive =>
      'ローカル認証をクリアし、OneDrive リクエストを停止します. また、このアプリを Microsoft アカウントの権限から削除して、プラットフォームの授与を撤回します。';

  @override
  String get cloudDisconnectHelpGoogleDrive =>
      'ローカル認証をクリアし、Google Drive リクエストを停止します. また、Google アカウントの権限からこのアプリを削除して、プラットフォームの授与を撤回します。';

  @override
  String get cloudDisconnectHelpDropbox =>
      'ローカル認証をクリアし、Dropbox リクエストを停止します. また、このアプリを Dropbox Connected Apps の設定から削除して、プラットフォームの補助金を取り消します。';

  @override
  String get cloudAuthStatusUnauthorized => '許可なし';

  @override
  String get cloudAuthStatusAuthorizing => '許可...';

  @override
  String get cloudAuthStatusAuthorized => '許可';

  @override
  String get cloudAuthStatusExpired => '終了または撤回';

  @override
  String get cloudReauthorizeAction => '再認可';

  @override
  String cloudAuthorizedAccount(String account) {
    return 'アカウント数:$account';
  }

  @override
  String get cloudFolderSelectPrompt =>
      '認証が完了しました。アクセスを制限するには下からフォルダーを選択してください。すべてのファイルを使う場合はそのまま保存してください。';

  @override
  String get cloudUseAllFiles => 'すべてのファイルを使用する(root)';

  @override
  String get webdavPresetRequiredAccountHelp => 'この WebDAV サービスのアカウントを入力します。';

  @override
  String get webdavPresetRequiredPasswordHelp => 'WebDAV アプリのパスワードを入力します。';

  @override
  String webdavPresetUrlExample(String url) {
    return '例 URL: $url';
  }

  @override
  String get webdavPresetCredentialsRequired => 'WebDAVユーザ名とパスワードを入力します。';

  @override
  String get s3AccessModeLabel => 'アクセスモード';

  @override
  String get s3ModeCredentials => '認証情報';

  @override
  String get s3ModePublic => '公共アクセス';

  @override
  String get s3ModeCredentialsHelp =>
      'リクエストにサインするには、Access Key ID と Secret Access Key が必要です。';

  @override
  String get s3ModePublicHelp => '公開読書用バケット用. アクセスキーは必要または送信されません。';

  @override
  String get s3AccessKeyHelp => 'あなたの S3 アカウントまたは IAM ユーザーを識別します。';

  @override
  String get s3SecretKeyHelp => 'リクエストに署名するために使用されるプライベート アクセス キー(必須)';

  @override
  String get s3AccessKeyRequired => 'アクセスキー ID を入力します。';

  @override
  String get s3SecretKeyRequired => '秘密のアクセスキーを入力します。';

  @override
  String get plexSignedInAccount => 'PLEXアカウント';

  @override
  String get plexConnectDisabledSignIn => 'Plex アカウントにログインして、最初に接続を有効にする。';

  @override
  String get plexConnectDisabledSelectServer => '上の Plex サーバーを選択して接続を可能にします。';

  @override
  String get plUnmute => '無口';

  @override
  String get plErrorNetworkTitle => 'ネットワーク接続失敗';

  @override
  String get plErrorNetworkHint => 'ネットワークまたはサーバー接続を確認し、再度お試しください。';

  @override
  String get plErrorAuthTitle => 'ログイン 終了またはアクセス拒否';

  @override
  String get plErrorAuthHint => 'このソースに再度サインインするか、ファイルの許可を確認します。';

  @override
  String get plErrorNotFoundTitle => 'ファイルが見つかりませんでした';

  @override
  String get plErrorNotFoundHint => 'ファイルが移動、改名、または削除された場合があります。';

  @override
  String get plErrorFormatTitle => 'サポートされていないフォーマットまたはコデック';

  @override
  String get plErrorFormatHint =>
      'このプレーヤーはビデオ形式を解読できませんでした. 別のバージョンを試すか、診断を実行してください.';

  @override
  String get plErrorFallbackHint => '再生をやり直す、詳細画面に戻ってソースを切り替える、または診断を実行できます。';

  @override
  String get plErrorBackToDetail => '詳細画面に戻る';

  @override
  String get extVideoSearchEntry => '外部ビデオ検索';

  @override
  String get extDownloadTasksTitle => '動画のダウンロード';

  @override
  String get extDownloadTasksEmpty => '動画ダウンロードはまだありません。';

  @override
  String get extCreateDownloadTask => 'ダウンロードタスクを作成';

  @override
  String get extTransferAwaitingPath => '移転完了、アクセス可能なルートを待つ';

  @override
  String get extTransferPlayNow => '遊ぶ今';

  @override
  String get extTransferAddToLibrary => '図書館に追加';

  @override
  String get extTransferViewDetails => '詳細';

  @override
  String get extTransferTargetSource => 'ターゲット源';

  @override
  String get extTransferTargetFolder => 'ターゲットフォルダー';

  @override
  String get aiStageConnecting => 'つながり';

  @override
  String get aiStageDownloading => 'ダウンロード';

  @override
  String get aiStageWriting => '書く';

  @override
  String get aiStageComplete => '完成';

  @override
  String get assistantAdvancedSettingsHint =>
      'チャットモデルと音声トランスクリプションは独立して構成されます。';

  @override
  String get advancedModeCloud => 'タグ: クラウドサービス';

  @override
  String advancedModeCustom(String model) {
    return '現在：カスタムAPI · $model';
  }

  @override
  String get aiTabCustomApi => 'トップページ > API';

  @override
  String get aiEnableCustomApi => 'オプション オプション API';

  @override
  String get aiSettingsApplied => '保存して適用しました。';

  @override
  String get statusBuiltInSupported => '建物内';

  @override
  String get statusInstanceConfigured => 'コンフィギュレーション CONNECT';

  @override
  String get statusNoInstanceConfigured => '接続なし';

  @override
  String get statusCurrentlyAvailable => '現在利用可能';

  @override
  String get plgLocalModelNotInstalled => 'インストールされていない現地モデル';

  @override
  String get plgInstallOrConfigure => 'インストール / Configure';

  @override
  String get asrProtocolOpenAiHint =>
      'サービスURLとモデルは必須です。/audio/transcriptions を使用します。セルフホスト型サーバーではAPIキーは任意です。';

  @override
  String get asrProtocolOpenPlayXHint =>
      'サービスURLとモデルは必須です。OpenPlayXの /v1/capabilities と /v1/transcription-jobs APIを使用します。';

  @override
  String get asrServiceModelRequired => 'モデル名を入力します。';

  @override
  String get asrServiceLanguageInvalid =>
      '「auto」または2〜3文字の言語コード(例えば zh、en)を入力します。';

  @override
  String get asrServiceTestOk => '接続テストに成功しました。「保存」を選択して適用してください。';

  @override
  String get asrServiceTestUnauthorized => '認証が失敗しました. アクセストークンを確認します。';

  @override
  String get asrServiceTestModelMissing =>
      '接続済みですが、指定されたモデルはこのサービスではご利用いただけません。';

  @override
  String get asrServiceTestUnreachable =>
      'サービスにアクセスできませんでした。URLとネットワークをチェックします。';

  @override
  String get asrServiceTestTimeout => '接続タイムが切れてしまいました。';

  @override
  String get asrServiceTestTlsFailed => 'TLS 証明書の検証が失敗しました。';

  @override
  String get asrServiceTestFailed => '接続テストが失敗しました。プロトコル、URLと認証情報を確認します。';

  @override
  String get asrModeReady => '準備';

  @override
  String get asrModeNeedDownload => 'モデルのダウンロードが必要';

  @override
  String get asrModeNeedConfig => 'サービス設定必要';

  @override
  String get pluginSetupSteps => 'ステップ設定';

  @override
  String get tmdbGoogleSignIn => 'Google で TMDB にログインする';

  @override
  String get tmdbGoogleSignInHint =>
      'あなたのブラウザでログインし、ここに戻ります. すでにログインしている場合は、このステップを省略します。';

  @override
  String get tmdbRequestToken =>
      '2. Request and Copy the Token (トークンをリクエストしてコピー)';

  @override
  String get tmdbRequestTokenHint =>
      'TMDBのAPI設定を開き、読み取りアクセストークンが発行されたらコピーしてください。';

  @override
  String get tmdbPasteToken => '3.Paste and verify the token(トークン)';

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
      '字幕の自動選択に適用されます。「システム」はデバイスの言語に従います。一致する字幕がない場合は、強制字幕または既定の字幕を使用します。どちらもない場合は字幕をオフにします。';

  @override
  String get subtitleSizePreviewLabel => '予想';

  @override
  String get subtitleSizePreviewSample => '字幕のプレビュー';

  @override
  String get updateAppTitle => 'App 更新';

  @override
  String get updateNotChecked => '新しいバージョンをチェックするためにタップします。';

  @override
  String get userFeedbackContextTitle => '診断の文脈';

  @override
  String get userFeedbackDraftRestored => '内容は明らかにしますが、提出後は明らかにします。';

  @override
  String get diagHealthyWithOthers =>
      'チェックされたアイテムは健康で、一部のアイテムはチェックされていないか、構成されていない。';

  @override
  String get diagNoCheckedItems => '健康的なアイテムはまだ検証されていません;一部のアイテムは検証されていません。';

  @override
  String diagCountHealthy(int count) {
    return '正常 · $count';
  }

  @override
  String diagCountIssues(int count) {
    return 'トップページ > $count';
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
  String get diagVerifyAllSources => 'すべてのソースをチェック';

  @override
  String diagVerifyingSourcesProgress(int completed, int total) {
    return '$completed/$total を確認する';
  }

  @override
  String get diagExternalServices => 'Configured External Services (外部サービス)';

  @override
  String get remotePlatformLoginOrRegister => 'ログイン or register with email';

  @override
  String get remotePlatformNetworkRetry => 'ネットワークが利用できない. 接続を確認して、再度お試しください。';

  @override
  String syncSpaceExpiresIn(String remaining) {
    return 'コードは $remaining で終了します。既存のデバイスが承認するまで、データは共有されません。';
  }

  @override
  String get syncSpaceExpiresFallback =>
      'このパイリングコードは時間限定です. 既存のデバイスが承認するまで、データは共有されません。';

  @override
  String get welcomeSyncRecoveryTitle => 'スペースの同期を再開';

  @override
  String get welcomeSyncRecoveryAction => '同期の復旧を再試行';

  @override
  String get spacePasswordSpaceIdRequired => 'スペースIDを入力してください。';

  @override
  String get sourceVerifyAction => 'チェック';

  @override
  String get sourceRepairAction => '修正';

  @override
  String get browseFullPathTitle => '完全な道';

  @override
  String get browseViewFullPath => 'View Full コース';

  @override
  String get savedConnectionIndexOnlyHelp =>
      '保存済みの接続を選び、フォルダーを指定してください。スキャンでは索引だけを作成し、ファイルのダウンロードや変更は行いません。';

  @override
  String scanScopeCurrentTarget(String path) {
    return 'ターゲットパス:$path';
  }

  @override
  String get smbUnsupportedPortInline =>
      '現在、標準の SMB ポート 445 のみがサポートされています。 たとえば、192.168.1.10 または smb://192.168.1.10/Movies を削除します。';

  @override
  String get remoteRelayLastCheck => 'レイヤーステータスチェック';

  @override
  String remoteRelayLastCheckedAt(String time) {
    return '最後のチェック: $time';
  }

  @override
  String get remoteRelayNotChecked => 'まだチェックされていません レイヤーの状態を確認するために更新します。';

  @override
  String get remoteRelayUnconfigured => 'Relay はこのスペースに設定されていません。';

  @override
  String get remoteRelayCheckFailed => 'チェックが失敗しました. 再度試してみるためにリフレッシュします。';

  @override
  String billingRelayRemaining(String amount) {
    return '$amount GB 残り';
  }

  @override
  String get homeSyncOfflineLocalEmpty =>
      'Sync は現在利用できません。あなたのスペースは接続されていません―ローカルなビデオファイルを開いて再生できます。';

  @override
  String get librarySearchNoResultsHint =>
      '別のキーワードを試してみるか、検索をクリアしてライブラリを閲覧してください。';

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
  String get librarySearchClear => '明確な検索';

  @override
  String get detailPlayFromBeginning => '最初から再生';

  @override
  String get extDownloadConfirmTitle => 'ダウンロードを確認';

  @override
  String get extDownloadTargetVideo => 'ターゲット動画';

  @override
  String get extDownloadSummary => 'タスク概要';

  @override
  String get extDownloadSubmit => 'ダウンロードを開始';

  @override
  String get extDownloadCreateFailed =>
      'ダウンロードタスクを作成できませんでした。設定を確認して、もう一度お試しください。';

  @override
  String get extStatusNeedsAuth => '許可要件';

  @override
  String get extStatusConnectFailed => '接続失敗';

  @override
  String get extStatusUnknown => 'Status Unknown';

  @override
  String get aiToolsExpandDetails => 'Advanced AI ツールの詳細を表示する';

  @override
  String get aiToolsCollapseDetails => '高度な AI ツールの詳細を隠す';

  @override
  String detailViewAllSeasonEpisodes(String season, int count) {
    return 'すべての $count を表示する $season';
  }

  @override
  String get aiTestBeforeSaveHint => '先に接続をテストできます。設定を適用するには「保存」を選択してください。';

  @override
  String get statusConnectionUnverified => '未確認接続';

  @override
  String get diagSourceNotVerified =>
      'Not verified yet · タップ Verify to check connection 接続を確認する';

  @override
  String get diagSourceNotVerifiedRemote => '未確認 · 次のアクセス時に自動的に確認';

  @override
  String get diagSourceLastOk => '最後のアクセス成功 · このセッションで再確認されていません';

  @override
  String get diagSourceLastFailed => '前回の接続に失敗しました · 「確認」をタップして再試行';

  @override
  String diagBatchVerifySummary(int healthy, int issues) {
    return '最後のバッチチェック: $healthy 健康、$issues 問題';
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
  String get plPrefSwipeHint =>
      '左右で再生位置、上下で明るさと音量を調整します。オフのときはシークバーと端末の明るさ・音量調整を使います。';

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
  String get plPrefDigitSeekHint => '0～9 で動画の 0%～90% の位置へ移動します。';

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
      'SDR 動画のみ有効です。超解像は低解像度の動画で特に効果があり、電池の消費が増えます。コマ落ちが続くと自動で軽いモードに切り替わります。';

  @override
  String get plHighlights => 'HDR ハイライト';

  @override
  String get plHighlightsHint =>
      'SDR 動画の照明や太陽、反射をより明るく表示します。画面が明るいほど効果は弱まり、電池の消費が増えます。';

  @override
  String plEnhancementActive(String mode) {
    return '現在の適用：$mode';
  }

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
      '操作を選び、新しいキーを押します。文字または記号キーを単独か Shift と一緒に使えます。Esc でキャンセルします。ほかの操作のキーは使えません。';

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
  String get openSubtitlesSummary => 'OpenSubtitles.com から字幕を検索してダウンロード';

  @override
  String get openSubtitlesCloudHint =>
      'API キーなしですぐに利用できます。共有の無料ダウンロード枠には上限がある場合があります。';

  @override
  String get openSubtitlesLocalHint =>
      'ご自身の OpenSubtitles.com API キーを使って直接接続します。';

  @override
  String get openSubtitlesApiKey => 'API キー';

  @override
  String get openSubtitlesRequestKey => 'OpenSubtitles API キーを作成';

  @override
  String get openSubtitlesRequestKeyHint =>
      'opensubtitles.com にサインインし、API Consumers からコンシューマーキーを作成します。';

  @override
  String get openSubtitlesPasteKey => 'API キーを貼り付け';

  @override
  String get openSubtitlesPasteKeyHint => '取得した API キーを上に貼り付けて「確認して保存」をタップします。';

  @override
  String get openSubtitlesForgetKey => '保存済みの API キーを削除';

  @override
  String get openSubtitlesSearchHint => 'タイトルで字幕を検索';

  @override
  String get openSubtitlesAllLanguages => 'すべて';

  @override
  String get openSubtitlesEmpty => '一致する字幕が見つかりませんでした。';

  @override
  String get errOpenSubtitlesKeyRequired => '先に OpenSubtitles API キーを入力してください。';

  @override
  String get errOpenSubtitlesAuth => 'OpenSubtitles によりこの API キーが拒否されました。';

  @override
  String get errOpenSubtitlesNotFound => 'OpenSubtitles に字幕が見つかりませんでした。';

  @override
  String get errOpenSubtitlesQuotaExceeded =>
      'OpenSubtitles の 1 日のダウンロード上限に達しました。しばらくしてから再試行するか、設定でご自身の API キーを登録してください。';

  @override
  String get errOpenSubtitlesRateLimited =>
      'OpenSubtitles のリクエスト制限に達しました。しばらくしてから再試行してください。';

  @override
  String get errOpenSubtitlesUnavailable => 'OpenSubtitles は一時的に利用できません。';
}
