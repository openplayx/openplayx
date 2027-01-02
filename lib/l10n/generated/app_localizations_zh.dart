// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get home => '首页';

  @override
  String get library => '媒体库';

  @override
  String get sources => '来源';

  @override
  String get plugins => '问问';

  @override
  String get settingsPlugins => '插件';

  @override
  String get pluginPresetBadge => '预置';

  @override
  String get pluginLocalBadge => '本地';

  @override
  String get pluginCustomBadge => '自定义';

  @override
  String get pluginSubtitleRecognition => '字幕识别';

  @override
  String get pluginMetadataLookup => '刮削与媒体信息';

  @override
  String get pluginMetadataExtraction => '影视资料提取';

  @override
  String get pluginWebExploration => '网络搜索';

  @override
  String get pluginMediaProcessing => '媒体处理';

  @override
  String get pluginAskModel => '问问对话模型';

  @override
  String get pluginAskVoiceInput => '问问语音输入转写';

  @override
  String get pluginCustomPlugins => 'MCP 扩展';

  @override
  String get pluginCustomPluginsHint => '使用 MCP 协议连接自定义服务，接入后可查看服务提供的 AI 工具。';

  @override
  String get pluginConnectMcp => '添加 MCP 服务';

  @override
  String get pluginAiAndVoiceSection => 'AI 与语音';

  @override
  String get pluginAiAndVoiceTitle => 'AI 对话与语音输入';

  @override
  String get pluginAiAndVoiceSummary => '语言模型、语音输入';

  @override
  String get pluginRecognitionSummary => '影片语音转换为字幕';

  @override
  String get pluginMetadataSection => '媒体信息';

  @override
  String get pluginMetadataOnline => '在线刮削';

  @override
  String get pluginMetadataLocal => '本地信息';

  @override
  String get pluginMetadataFooter => '不同服务适用于不同类型的媒体。';

  @override
  String get pluginMetadataTmdbSummary => '电影与剧集';

  @override
  String get pluginMetadataNfoSummary => '读取媒体旁的 NFO 文件';

  @override
  String get pluginNetworkSection => '网络与扩展';

  @override
  String get pluginWebSummary => 'AI 网页搜索';

  @override
  String get pluginWebServiceSection => '搜索服务';

  @override
  String get pluginWebCustomTitle => '自定义 Tavily';

  @override
  String get pluginWebCustomSummary => '填写 Tavily API Key';

  @override
  String get pluginMcpEmptyTitle => '暂无连接';

  @override
  String get pluginMcpEmptySummary => '将外部工具与服务连接至 AI 助手。';

  @override
  String get pluginMcpTrustFooter => '仅连接你信任的服务；工具与访问权限可在连接后管理。';

  @override
  String get pluginMcpServicesTitle => '已连接服务';

  @override
  String pluginMcpServiceCount(int count) {
    return '已连接 $count 个服务';
  }

  @override
  String get pluginMediaSources => '媒体源';

  @override
  String get pluginSourcesSummary => '管理现有媒体源';

  @override
  String get pluginMediaProcessingSummary => 'FFmpeg · 本机能力';

  @override
  String get pluginLanguageModelSection => '语言模型';

  @override
  String get pluginVoiceInputSection => '语音输入';

  @override
  String get pluginCurrentSelection => '当前选择';

  @override
  String get pluginModelPlatformSummary => '由 OpenPlayX 提供，无需配置。';

  @override
  String get pluginVoicePlatformSummary => '无需配置。录音会上传至云端转成文字。';

  @override
  String get pluginCustomServiceTitle => '自定义服务';

  @override
  String get pluginCustomVoiceTitle => '自定义语音服务';

  @override
  String get pluginModelCustomSummary => '自备 API Key 与模型';

  @override
  String get pluginVoiceCustomSummary => '独立设置地址、模型与密钥';

  @override
  String get pluginAsrDefaultSection => '默认识别服务';

  @override
  String get pluginAsrLocalSummary => '音频在本机处理，无需上传。';

  @override
  String get pluginAdvancedInfo => '高级信息';

  @override
  String get pluginAsrLocalTitle => '本机识别';

  @override
  String get pluginAsrModelsTitle => 'Whisper 模型';

  @override
  String get pluginAsrCustomTitle => '自定义识别';

  @override
  String get pluginSourcesPermissions => '在来源管理中逐个配置连接和写入权限。';

  @override
  String get pluginSourcesOpen => '打开来源管理';

  @override
  String get pluginMediaProcessingAvailability => '实际可用能力取决于当前设备。';

  @override
  String get pluginSupportedCapabilities => '支持能力';

  @override
  String get pluginMcpConnectionMethod => '连接方式';

  @override
  String get pluginMcpManualTitle => '自定义 HTTP / MCP';

  @override
  String get pluginMcpManualSummary => '手动输入服务地址';

  @override
  String get pluginMcpConnectorTitle => '家庭 Connector';

  @override
  String get pluginMcpConnectorSummary => '选择已发布的 MCP 服务';

  @override
  String get pluginMcpConnectionFooter => '所选服务必须能从当前设备访问。';

  @override
  String get pluginMcpPublishedServices => '已发布的 MCP 服务';

  @override
  String get pluginMcpConnectorEmpty => '请在远程访问中发布 MCP 服务。';

  @override
  String get pluginMcpManualPage => '连接 MCP 服务';

  @override
  String get pluginMcpDetect => '检测服务';

  @override
  String get pluginMcpConfirm => '确认连接';

  @override
  String get pluginMcpEditDetails => '返回修改';

  @override
  String get pluginMcpAllowAi => '允许 AI 调用';

  @override
  String get pluginMcpAllowAiLater => '连接后可在服务详情中管理 AI 调用。';

  @override
  String get pluginMcpUpdateToken => '更新访问令牌';

  @override
  String get pluginMcpTokenOptional => '访问令牌（可选）';

  @override
  String get pluginVerifyAndSave => '验证并保存';

  @override
  String get pluginUsePlatform => '改用平台服务';

  @override
  String get pluginPlatformService => '平台服务';

  @override
  String get pluginServiceMode => '服务方式';

  @override
  String get pluginPlatformPreset => '平台预设';

  @override
  String get pluginPublicService => '公共服务';

  @override
  String get pluginVoiceUploadNotice => '录音会上传到你配置的服务，密钥仅保存在本机。';

  @override
  String get pluginNfoContents => '读取媒体文件旁的 NFO，提取标题、简介等影视资料。';

  @override
  String get pluginTmdbCustomKey => '自定义 API Key';

  @override
  String get pluginSetAsDefault => '设为默认';

  @override
  String get pluginWhisperAvailable => '可下载';

  @override
  String get pluginWhisperTiny => '速度快，设备资源需求低';

  @override
  String get pluginWhisperBase => '兼顾速度与识别质量';

  @override
  String get pluginWhisperSmall => '识别质量更高，占用更多设备资源';

  @override
  String get pluginWhisperRecommended => '推荐起点';

  @override
  String get aiTools => 'AI 工具';

  @override
  String get aiToolsTvLookup => '查剧集和播出时间';

  @override
  String get aiToolsAnimeLookup => '查动漫资料';

  @override
  String get extCategorySearch => '搜索';

  @override
  String get extCategoryDownload => '下载';

  @override
  String get extCategoryWatch => '观看';

  @override
  String get aiToolsLibrary => '媒体库与播放';

  @override
  String get aiToolsWebSummary => '搜索网页或读取指定链接的内容。';

  @override
  String get aiToolsOpen => '打开工具';

  @override
  String get aiToolsSettings => '去设置';

  @override
  String get aiToolsUse => '在问问中使用';

  @override
  String aiToolsDraft(String tool) {
    return '请用「$tool」帮我：';
  }

  @override
  String get pluginAiMethods => 'AI 调用方法';

  @override
  String get settings => '设置';

  @override
  String get settingsGeneral => '通用';

  @override
  String get settingsAccount => '账号';

  @override
  String get settingsMediaLibrary => '媒体库';

  @override
  String get settingsApplication => '应用';

  @override
  String get system => '跟随系统';

  @override
  String get light => '浅色';

  @override
  String get dark => '深色';

  @override
  String get themeAppleTv => 'Apple TV';

  @override
  String get themeBlueRadiance => '蓝色光辉';

  @override
  String get themePurpleHaze => '紫色迷雾';

  @override
  String get themeWmc => 'WMC';

  @override
  String get appearance => '外观';

  @override
  String get themeMode => '主题模式';

  @override
  String get themeDescription => '立即应用并在下次启动时恢复';

  @override
  String get language => '界面语言';

  @override
  String get preferenceSaveFailed => '偏好保存失败';

  @override
  String get preferenceSaveRetry => '修改尚未保存。请检查连接，或在账号同步中处理冲突后重试。';

  @override
  String get manage => '管理';

  @override
  String get about => '关于 OpenPlayX';

  @override
  String get aboutDescription => '你的片库，\n多屏接着看。';

  @override
  String get aboutWebsite => '官方网站';

  @override
  String get aboutWebsiteOpenFailed => '无法打开 OpenPlayX 官网。';

  @override
  String get retry => '重试';

  @override
  String get cancel => '取消';

  @override
  String get aiSettingsSaved => '已保存。';

  @override
  String get save => '保存';

  @override
  String get add => '添加';

  @override
  String get delete => '删除';

  @override
  String get remove => '移除';

  @override
  String get close => '关闭';

  @override
  String get openFile => '打开文件';

  @override
  String get welcome => '欢迎使用 OpenPlayX';

  @override
  String get welcomeDescription => '从上次停下的地方继续，或浏览你的媒体库。';

  @override
  String get welcomeStartDescription => '选择一种方式开始使用。';

  @override
  String get welcomeAccount => '注册或登录账号';

  @override
  String get welcomeEmail => '使用邮箱注册或登录';

  @override
  String get welcomeJoinHint => '请空间管理员扫二维码，批准这台设备加入。无需注册账号。';

  @override
  String get welcomeShowQr => '显示二维码';

  @override
  String get welcomeSkip => '跳过，直接使用';

  @override
  String get welcomeBack => '返回欢迎页';

  @override
  String get welcomeSyncRecoveryHint => '此设备仍连接到共享空间。你可以重试同步，或断开空间后选择其他使用方式。';

  @override
  String get welcomeWaitingApproval => '等待管理员批准';

  @override
  String get welcomePairExpired => '二维码已过期，请生成新的二维码。';

  @override
  String get welcomePairDeclined => '这次配对已结束，请生成新的配对码。';

  @override
  String get welcomeLibrarySyncing => '正在同步共享媒体库…';

  @override
  String get welcomeSharedEmptyAdmin => '空间里还没有媒体。先添加媒体源。';

  @override
  String get welcomeSharedEmptyMember => '空间里还没有媒体。请管理员添加。';

  @override
  String get continueWatching => '继续观看';

  @override
  String get continueEmpty => '没看完的视频会显示在这里。';

  @override
  String get recentEmpty => '还没有播放记录。去媒体库或来源中选择视频。';

  @override
  String get rewatch => '已看完 · 重新播放';

  @override
  String get libraryOpenFailed => '无法打开媒体库，请重试';

  @override
  String get platformUnsupported => '当前平台暂不支持播放';

  @override
  String get historyUnavailable => '这条记录对应的文件已无法播放。';

  @override
  String get fileUnavailable => '文件不可用';

  @override
  String get historyOpenFailed => '无法播放，请检查文件和媒体源连接。';

  @override
  String get libraryLoadFailed => '媒体库打开失败，请返回后重试';

  @override
  String get createLibrary => '创建媒体库';

  @override
  String get contentType => '内容类型';

  @override
  String get mixed => '混合';

  @override
  String get movie => '电影';

  @override
  String get series => '剧集';

  @override
  String get homeVideos => '家庭视频';

  @override
  String get audio => '音频';

  @override
  String get chooseScopeSource => '选择来源（仅扫描选定范围）';

  @override
  String get addEnabledSource => '请先在媒体源中添加并启用来源';

  @override
  String get bindFailed => '无法添加来源，请检查连接后重试';

  @override
  String get scanFailedRetained => '扫描失败。已入库的媒体会保留，请重试。';

  @override
  String get localUnavailable => '本地文件不可用';

  @override
  String get watchedSuffix => ' · 已看完';

  @override
  String get missingOnScan => '上次扫描未找到此文件';

  @override
  String get verifyOnPlay => '播放时检查文件是否可用';

  @override
  String get chooseVersion => '选择播放版本。不同版本的进度独立记录。';

  @override
  String get season => '季';

  @override
  String get episode => '单集';

  @override
  String get media => '媒体';

  @override
  String get previousPage => '上一页';

  @override
  String get nextPage => '下一页';

  @override
  String get versionOpenFailed => '此版本无法打开，请检查来源或选择其他版本';

  @override
  String get addToLibrary => '加入其他媒体库';

  @override
  String get chooseLibrary => '选择媒体库';

  @override
  String get correctTitle => '修正标题';

  @override
  String get continueIncludingHistory => '继续观看（包括未入库的播放记录）';

  @override
  String get allLibraries => '全部媒体库';

  @override
  String get renameLibrary => '重命名媒体库';

  @override
  String get addSourceScope => '添加来源范围';

  @override
  String get deleteLibrary => '删除媒体库';

  @override
  String get deleteLibraryConfirm => '删除当前媒体库？';

  @override
  String get deleteLibraryDescription => '删除此媒体库，媒体、原文件和收藏会保留。';

  @override
  String get searchLibrary => '搜索库内媒体';

  @override
  String get allSources => '全部来源';

  @override
  String get allTypes => '全部类型';

  @override
  String get video => '普通视频';

  @override
  String get allWatchStates => '全部观看状态';

  @override
  String get watched => '已看完';

  @override
  String get unwatched => '未看完';

  @override
  String get restoreIgnored => '下次扫描时恢复已忽略的内容';

  @override
  String get sourceNeedsSetup => '需要配置来源';

  @override
  String get rescan => '重新扫描';

  @override
  String get removeBinding => '移除文件源';

  @override
  String get removeBindingConfirm => '移除此文件源？';

  @override
  String get createFirstLibrary => '创建第一个媒体库';

  @override
  String get noMatchingMedia => '没有符合条件的媒体';

  @override
  String get libraryEmpty => '还没有媒体。请添加扫描范围或重新扫描。';

  @override
  String get browseFailed => '无法浏览，请检查来源后重试';

  @override
  String get scopeDescription => '选择有权访问的文件夹或服务器媒体库。扫描只把媒体加入库中，不会下载文件。';

  @override
  String get parent => '上一级';

  @override
  String get loadMore => '加载更多';

  @override
  String get rootFolder => '根目录';

  @override
  String get confirmScanScope => '确认扫描此范围';

  @override
  String get chooseScanScope => '选择扫描范围';

  @override
  String get defaultDescription => '默认来源只用于未显式选择来源的操作。已有资源始终由原来源解析，不自动切换账号。';

  @override
  String get defaultBrowse => '默认浏览来源';

  @override
  String get defaultResolve => '默认资源解析来源';

  @override
  String get localFolder => '本地文件夹';

  @override
  String get pickFolderFailed => '无法选择文件夹，请重试。';

  @override
  String get pickFolderUnavailable => '此设备的系统没有提供文件夹选择器，无法添加本地文件夹。请改用其他类型的来源。';

  @override
  String get openBrowserFailed => '无法打开浏览器，请点击登录链接重试。';

  @override
  String get noPlexServers => '此 Plex 账号下没有可访问的服务器。';

  @override
  String get plexSignInFailed => 'Plex 登录失败，请重试。';

  @override
  String get enterToken => '请填写访问令牌后连接服务器。';

  @override
  String get signInPlexFirst => '请先登录 Plex 并选择服务器。';

  @override
  String get connectionFormFailed => '连接失败，请检查地址和登录信息。';

  @override
  String get hidePassword => '隐藏密码';

  @override
  String get showPassword => '显示密码';

  @override
  String get copyPassword => '复制密码';

  @override
  String get passwordCopied => '密码已复制';

  @override
  String get address => '地址';

  @override
  String get addressHint => '192.168.1.10 或 https://media.example.com';

  @override
  String get username => '用户名';

  @override
  String get guestHelp => '访客访问时，用户名和密码都留空';

  @override
  String get password => '密码';

  @override
  String get keepCredentials => '留空保留当前登录';

  @override
  String get advanced => '高级';

  @override
  String get port => '端口';

  @override
  String get optionalPath => '路径（可选）';

  @override
  String get smbPathHint => '共享文件夹/影片目录';

  @override
  String get serverPathHint => '例如 jellyfin，没有则留空';

  @override
  String get scanExtensions => '扫描的文件后缀';

  @override
  String get scanExtensionsHelp => '选择要扫描的文件后缀。隐藏文件会被跳过。';

  @override
  String get scanExtensionsAllFiles => '全不选时，扫描不限制后缀。';

  @override
  String get scanExtensionsVideo => '视频';

  @override
  String get scanExtensionsAudio => '音频';

  @override
  String get scanExtensionsCustom => '自定义';

  @override
  String scanExtensionsSelected(int count, int total) {
    return '已选 $count / $total';
  }

  @override
  String get scanExtensionsSelectAll => '全选';

  @override
  String get scanExtensionsSelectNone => '清空';

  @override
  String get scanExtensionsAddHint => '例如 iso';

  @override
  String get scanExtensionsInvalid => '后缀只能包含字母、数字、- 和 +，以字母或数字开头，每个最多 16 个字符。';

  @override
  String scanExtensionsRemove(String extension) {
    return '移除 $extension';
  }

  @override
  String get scanExtensionsRestoreDefaults => '恢复默认';

  @override
  String get optionalDomain => '工作组（可选）';

  @override
  String get waitingPlex => '等待 Plex 授权…';

  @override
  String get signInPlex => '登录 Plex';

  @override
  String get signInPlexAgain => '重新登录 Plex';

  @override
  String get plexBrowserHelp => '在浏览器中登录 Plex，然后选择要连接的服务器。';

  @override
  String get reopenSignIn => '重新打开登录页';

  @override
  String get server => '服务器';

  @override
  String get manualServer => '手动连接服务器';

  @override
  String get serverAddress => '服务器地址';

  @override
  String get portInAddress => '使用自定义端口时，请在地址中一并填写。';

  @override
  String get accessToken => '访问令牌';

  @override
  String get addSource => '添加媒体源';

  @override
  String get editSource => '编辑媒体源';

  @override
  String get type => '类型';

  @override
  String get optionalName => '名称（可选）';

  @override
  String get chooseFolder => '选择文件夹';

  @override
  String get folderAccessHelp => '请选择系统允许应用访问的文件夹。';

  @override
  String get loadSourcesFailed => '加载媒体源失败，请重试。';

  @override
  String get filePlayFailed => '无法播放此文件。';

  @override
  String get backToParent => '返回上一级';

  @override
  String get disableSourceConfirm => '禁用媒体源？';

  @override
  String get disable => '禁用';

  @override
  String get toggleSourceFailed => '无法更改媒体源状态，请重试。';

  @override
  String get connectionFailed => '连接失败。';

  @override
  String get deleteSourceFailed => '无法删除媒体源，请重试。';

  @override
  String get folderEmpty => '此目录没有可浏览的媒体。';

  @override
  String get addSourceShort => '添加源';

  @override
  String get playerClosed => '播放器已关闭';

  @override
  String get historySaveFailed => '观看记录暂时无法保存，仍可继续播放';

  @override
  String get adjustFailed => '调整失败，请重试。';

  @override
  String get audioTrack => '音轨';

  @override
  String get noAudioTracks => '此媒体没有可选音轨';

  @override
  String get plDefaultAudioTrackOnly => '这台电视会播放影片的默认音轨';

  @override
  String get subtitleTrack => '字幕';

  @override
  String get noSubtitleTracks => '此媒体没有可选字幕';

  @override
  String get subtitleOff => '关闭字幕';

  @override
  String numberedSubtitleTrack(int id) {
    return '字幕 $id';
  }

  @override
  String get playbackCommandFailed => '播放失败，请重新打开。';

  @override
  String get openFileFailed => '无法打开文件，请重新选择。';

  @override
  String get stopPlaybackFailed => '播放未停止，请再返回一次。';

  @override
  String get volume => '音量';

  @override
  String get brightness => '画面亮度';

  @override
  String rewind(int seconds) {
    return '快退 $seconds 秒';
  }

  @override
  String get pause => '暂停';

  @override
  String get play => '播放';

  @override
  String forward(int seconds) {
    return '快进 $seconds 秒';
  }

  @override
  String get playbackSpeed => '播放速度';

  @override
  String get morePlaybackSettings => '更多播放设置';

  @override
  String get lockControls => '锁定控制';

  @override
  String get playerVolume => '播放器音量';

  @override
  String get playerEmpty => '打开视频开始播放';

  @override
  String get back => '返回';

  @override
  String get playbackFailed => '无法播放，请检查文件或换一个。';

  @override
  String get boost => '临时 2× · 松手恢复';

  @override
  String get unlockControls => '解锁控制';

  @override
  String get saving => '正在保存…';

  @override
  String get loading => '正在加载…';

  @override
  String watchProgress(int position, int duration) {
    return '已看 $position / $duration 分钟';
  }

  @override
  String metadataProgressLabel(int done, int total) {
    return '查找影视资料 $done/$total';
  }

  @override
  String watchedMinutes(int minutes) {
    return ' · 已看 $minutes 分钟';
  }

  @override
  String localResource(String progress) {
    return '本机文件（播放时检查访问权限）$progress';
  }

  @override
  String setupResource(String progress) {
    return '需要配置或启用来源$progress';
  }

  @override
  String removeBindingDescription(int count) {
    return '此来源关联 $count 项内容。移除后，只由它找到的条目会失去文件记录、播放进度和媒体资料，原文件会保留。';
  }

  @override
  String disableSourceDescription(int playing, int running) {
    return '正在播放 $playing 项，另有 $running 项请求在处理。已开始的播放可继续，停用后不再接受新请求。设置、收藏和生成的文件会保留。';
  }

  @override
  String deleteSourceDescription(int fileSources, int playing, int running) {
    return '删除后会清除连接设置、登录信息及其 $fileSources 个文件源的文件记录、播放进度和媒体资料。原文件会保留。已开始的 $playing 项播放和 $running 项请求可继续完成。';
  }

  @override
  String deleteNamedSource(String name) {
    return '删除 $name？';
  }

  @override
  String numberedAudioTrack(int id) {
    return '音轨 $id';
  }

  @override
  String remainingTime(String time) {
    return '剩余 $time';
  }

  @override
  String readSpeed(String speed) {
    return '$speed MB/s';
  }

  @override
  String get plRemoteBadge => '远程';

  @override
  String get plRemoteBadgeTip => '经远程访问中转，会消耗服务器流量';

  @override
  String get notVerified => '尚未验证';

  @override
  String get disabled => '已禁用';

  @override
  String get pendingApply => '待应用';

  @override
  String get applied => '已应用';

  @override
  String get applyFailed => '应用失败';

  @override
  String get credentialsMissing => '需要登录';

  @override
  String get credentialsReady => '凭据已保存';

  @override
  String get localSource => '本地文件夹';

  @override
  String get credentialsUnknown => '凭据状态未知';

  @override
  String get screenOrientation => '屏幕方向';

  @override
  String get orientationSystem => '跟随系统';

  @override
  String get orientationPortrait => '竖屏';

  @override
  String get orientationLandscape => '横屏';

  @override
  String get videoRotation => '画面旋转';

  @override
  String get rotationOriginal => '原始方向（0°）';

  @override
  String get sourceReady => '已就绪';

  @override
  String get sourceConnectionFailed => '连接失败';

  @override
  String get sourceInitialized => '等待测试连接';

  @override
  String get sourceSaved => '已保存 · 尚未验证';

  @override
  String get credentialsNotRequired => '无需账号凭据';

  @override
  String get credentialsUnverified => '凭据已保存 · 尚未验证';

  @override
  String get credentialsExpiring => '令牌将在 7 天内到期';

  @override
  String get credentialsExpired => '令牌已到期';

  @override
  String get credentialsRejected => '认证失败 · 请更新凭据';

  @override
  String get credentialsVerified => '连接已验证';

  @override
  String get playbackPosition => '播放进度';

  @override
  String get shadHours => '时';

  @override
  String get shadMinutes => '分';

  @override
  String get shadSeconds => '秒';

  @override
  String get shadPeriod => '时段';

  @override
  String get shadMorning => '上午';

  @override
  String get shadSelectDate => '选择日期';

  @override
  String get shadCut => '剪切';

  @override
  String get shadCopy => '复制';

  @override
  String get shadPaste => '粘贴';

  @override
  String get shadSelectAll => '全选';

  @override
  String get shadDone => '完成';

  @override
  String scanFoundMedia(int n) {
    return '已发现 $n 个媒体文件';
  }

  @override
  String get detailOverview => '简介';

  @override
  String get detailCast => '演员';

  @override
  String get detailDirectors => '导演';

  @override
  String seasonLabel(int n) {
    return '第 $n 季';
  }

  @override
  String episodeLabel(int n) {
    return '第 $n 集';
  }

  @override
  String get detailNoEpisodes => '还没有可播放的剧集。';

  @override
  String get detailExtras => '花絮';

  @override
  String get metadata => '影视信息';

  @override
  String get metadataIdentify => '识别 / 重新匹配';

  @override
  String get metadataImport => '导入同一文件夹里的 NFO 和图片';

  @override
  String get metadataRefresh => '更新已匹配的影视资料';

  @override
  String get metadataSource => '字段来源';

  @override
  String get metadataFilename => '文件名';

  @override
  String get metadataQuery => '作品名称';

  @override
  String get metadataYear => '年份（可选）';

  @override
  String get metadataProviderId => 'TMDB ID（可选）';

  @override
  String get metadataLanguage => '元数据语言';

  @override
  String get metadataToken => 'TMDB 读取访问令牌';

  @override
  String get metadataConfigure => '配置 TMDB';

  @override
  String get metadataPrivacy => '自动识别影视，仅向 TMDB 发送片名、年份、ID 和语言。';

  @override
  String get metadataSaved => 'TMDB 配置已保存';

  @override
  String get metadataCandidates => '选择作品';

  @override
  String get metadataChooseChildren => '选择季和集';

  @override
  String get metadataConfirm => '确认匹配';

  @override
  String get metadataKeepLocks => '已锁定的资料和海报、播放进度及文件版本都会保留。';

  @override
  String get metadataOverview => '简介';

  @override
  String get metadataOriginalTitle => '原名';

  @override
  String get metadataGenres => '类型';

  @override
  String get metadataEdit => '编辑并锁定资料';

  @override
  String get metadataRestore => '恢复自动填写';

  @override
  String get metadataArtwork => '选择海报';

  @override
  String get metadataArtworkLocked => '海报已锁定';

  @override
  String get metadataReset => '重置匹配';

  @override
  String get metadataResetDescription => '清除导入的资料和匹配记录。你修改的内容、锁定的海报和播放数据会保留。';

  @override
  String get metadataClearCache => '清理图片缓存';

  @override
  String get metadataBatch => '导入全库影视信息';

  @override
  String get metadataBatchDone => '全库导入完成，可查看各条目的识别状态。';

  @override
  String get metadataUnmatched => '未找到匹配信息';

  @override
  String get metadataAwaiting => '请选择匹配结果';

  @override
  String get metadataCompleted => '影视信息已保存';

  @override
  String get metadataCancelled => '已取消或中断，保留已保存信息';

  @override
  String get metadataBusy => '正在获取影视信息…';

  @override
  String get metadataNotStarted => '尚未识别';

  @override
  String get metadataFailed => '读取影视信息失败，已有媒体仍可使用。';

  @override
  String get metadataConflict => '影视资料指向不同作品，请选择正确的匹配结果。';

  @override
  String get metadataStale => '查询期间信息已更改，请重新查询。';

  @override
  String get metadataAuth => '请配置有效的 TMDB 读取访问令牌。';

  @override
  String get metadataOffline => '网络请求失败，请联网后重试。';

  @override
  String get metadataPermission => '来源未授权读取此附件。';

  @override
  String get metadataRateLimited => 'TMDB 请求过多，请稍后重试。';

  @override
  String get metadataMissingSource => '来源文件已缺失';

  @override
  String get metadataForgetToken => '移除 TMDB 令牌';

  @override
  String get metadataTokenSaved => '已在本机保存 TMDB 令牌。';

  @override
  String get metadataTokenMissing => '尚未配置 TMDB 令牌。';

  @override
  String get metadataTokenStatusSaved => '已保存';

  @override
  String get metadataTokenStatusMissing => '未配置';

  @override
  String get metadataSearch => '搜索 TMDB';

  @override
  String get aiAssistant => '问问';

  @override
  String get aiPrivacyNotice => '你的消息、选中的上下文和工具结果会发给你设置的模型服务商。';

  @override
  String get aiWelcome => '可以让我查找媒体、继续观看或控制播放。请先配置模型。';

  @override
  String get aiYou => '你';

  @override
  String get aiToolResult => '工具结果';

  @override
  String get aiConfirmAction => '确认这项变更';

  @override
  String get aiApprove => '同意执行';

  @override
  String get aiInputHint => '想看些什么？';

  @override
  String get aiStop => '停止生成';

  @override
  String get aiSend => '发送';

  @override
  String get aiToolFailed => '工具未完成';

  @override
  String get aiConfigureFirst => '请先在模型设置中填写 API 地址、模型名和 API Key。';

  @override
  String get aiSendFailed => '无法发送，请检查输入长度后重试。';

  @override
  String get aiCancelled => '已停止生成，已完成操作会保留。';

  @override
  String get aiTimeout => '请求超时，已完成操作会保留。';

  @override
  String get aiBudgetReached => '已达到本回合上限，已完成结果会保留。';

  @override
  String get aiProviderFailed => '模型请求失败。请检查 API Key、地址和模型。';

  @override
  String get aiInterrupted => '应用关闭时中断，操作不会重新执行。';

  @override
  String aiTokenUsage(int count) {
    return '服务商报告用量：$count tokens';
  }

  @override
  String get aiModelSettings => '模型设置';

  @override
  String get aiProviderDescription => '支持 OpenAI 兼容接口，密钥仅存本机。';

  @override
  String get aiEndpoint => 'API 地址';

  @override
  String get aiModel => '模型名';

  @override
  String get aiApiKey => 'API Key';

  @override
  String get aiKeyRequired => '填写 API Key';

  @override
  String get aiKeySaved => '留空可保留已保存的密钥';

  @override
  String get aiSaveFailed => '保存失败，请检查配置及系统凭据存储权限。';

  @override
  String aiExecuting(String name) {
    return '正在执行 $name…';
  }

  @override
  String get aiAuthenticationFailed => '验证失败。请检查 API Key 和地址是否来自同一家服务商。';

  @override
  String get aiRateLimited => '已达到服务商的请求上限，请稍后重试。';

  @override
  String get aiRequestRateLimited => '请求太频繁，请等一分钟再试。';

  @override
  String get aiDailyQuotaExceeded => '今天的免费额度已用完，请明天再试，或在设置中改用自己的模型服务。';

  @override
  String get aiProviderBusy => '模型服务繁忙，请稍后重试。';

  @override
  String get aiProtocolMismatch => 'API 地址或模型不支持此请求。请查看连接测试结果。';

  @override
  String get aiTextToolCall => '重试后，模型仍把工具调用当成文字回复。请检查模型和 API 是否支持工具调用。';

  @override
  String get metadataAutomaticQueued => '等待自动识别';

  @override
  String get metadataAutomaticWaitingConfig =>
      '添加有效的 TMDB 读取令牌即可自动查找影视资料。仍可导入本地 NFO 和播放。';

  @override
  String get metadataAutomaticRetry => '重试未完成的查找';

  @override
  String metadataAutomaticStatus(
    int queued,
    int running,
    int waiting,
    int failed,
  ) {
    return '后台查找影视资料 · $queued 待处理 · $running 查找中 · $waiting 待选择 · $failed 失败';
  }

  @override
  String get fileSources => '文件源';

  @override
  String get nameFileSource => '为文件源命名';

  @override
  String get fileSourceEnable => '启用';

  @override
  String get fileSourceDisable => '停用';

  @override
  String get fileSourceDisabled => '已停用';

  @override
  String get noFileSources => '还没有文件源，添加一个文件夹开始建立媒体库';

  @override
  String get removeFileSourceConfirm => '移除此文件源？';

  @override
  String get libraryEmptyNoMedia => '没找到媒体。请重新扫描，或检查文件名。';

  @override
  String get chooseFolderDescription => '选择文件夹作为文件源。扫描只把媒体加入库中，不会下载文件。';

  @override
  String get confirmFolder => '使用此文件夹';

  @override
  String get libraryNoFileSources => '还没有文件源。请在「来源」中为连接添加文件夹';

  @override
  String get sourceTabConnections => '连接';

  @override
  String get sourceTabFileSources => '文件源';

  @override
  String get aiNewChat => '新建对话';

  @override
  String get aiChatHistory => '会话历史';

  @override
  String get aiShowMedia => '返回首页内容';

  @override
  String get aiExpandChat => '在首页展开';

  @override
  String get aiLatest => '回到最新';

  @override
  String get aiDraftNext => '正在回复，你可以先编辑下一条消息。';

  @override
  String get aiSuggestMedia => '帮我找一部电影';

  @override
  String get aiSuggestResume => '我上次看到哪里了？';

  @override
  String get aiToolPreparing => '准备执行';

  @override
  String get aiToolRunning => '执行中';

  @override
  String get aiToolWaiting => '等待确认';

  @override
  String get aiToolSucceeded => '已完成';

  @override
  String get aiToolCancelled => '未执行或已取消';

  @override
  String get aiActionExpired => '此操作已失效，请重新选择。';

  @override
  String get aiRemoteImageBlocked => '远程图片未自动加载';

  @override
  String get aiOpenLink => '打开外部链接？';

  @override
  String get aiLinkBlocked => '无法打开此链接';

  @override
  String get aiTaskSubmitted => '已提交任务';

  @override
  String get aiPartialFailure => '部分来源暂不可用';

  @override
  String get aiMoreResults => '还有更多结果，可继续提问查看。';

  @override
  String get aiNoResults => '没有找到匹配内容';

  @override
  String get aiUntitledChat => '新对话';

  @override
  String get aiHistoryEmpty => '还没有会话记录';

  @override
  String get aiReplying => '正在回复…';

  @override
  String get aiToolSummary => '操作及结果来自本机服务';

  @override
  String get aiEarlier => '加载更早消息';

  @override
  String get anonymousHelp => '匿名访问时，用户名和密码都留空';

  @override
  String get s3AccessKey => 'Access Key ID';

  @override
  String get s3SecretKey => 'Secret Access Key';

  @override
  String get s3AnonymousHelp => '公开存储桶可以不填密钥';

  @override
  String get s3Region => '区域（可选，默认 us-east-1）';

  @override
  String get s3PathHint => '存储桶/可选前缀，例如 media/movies';

  @override
  String get remotePathHint => '例如 media/movies，留空为根目录';

  @override
  String get dlnaSearch => '搜索局域网设备';

  @override
  String get dlnaSearching => '正在搜索…';

  @override
  String get dlnaNoDevices => '没有找到媒体服务器，可以手动填写设备描述地址。';

  @override
  String get lanDiscoveryNoServices => '没有在局域网中找到服务，可以手动填写服务地址。';

  @override
  String get dlnaDevice => '设备';

  @override
  String get dlnaAddress => '设备描述地址';

  @override
  String get dlnaAddressHelp => '选择搜索到的设备会自动填写，也可以手动填写。';

  @override
  String get aiOpenExternal => '打开链接';

  @override
  String get serverBrowseAll => '全部';

  @override
  String get serverUnavailable => '无法连接此服务器';

  @override
  String get serverEmpty => '这里还没有内容';

  @override
  String get serverLoadMore => '加载更多';

  @override
  String get localLibrary => '本地媒体库';

  @override
  String get remoteHomeAccess => '家庭远程访问';

  @override
  String get remoteProxy => '服务（frpc proxy）';

  @override
  String get remoteNoProxies => '暂无可用的远程服务，请在“设置 → 共享与同步”加入空间后刷新服务。';

  @override
  String remoteProxyMissing(String name) {
    return '$name（App 未配置此服务）';
  }

  @override
  String get remoteLanAddress => '已配对的局域网 HTTPS 地址';

  @override
  String get remoteLanFingerprint => '局域网服务证书 SHA-256';

  @override
  String get remoteLanIdentityHelp => '通过可信途径确认的 64 位十六进制指纹；服务证书还须通过系统信任校验。';

  @override
  String get remoteAutomatic => '自动：验证局域网后使用，否则走远程';

  @override
  String get remoteLocalOnly => '仅局域网';

  @override
  String get remoteRemoteOnly => '仅远程';

  @override
  String get developerMode => '开发调试';

  @override
  String get developerModeDescription => '显示调试入口。';

  @override
  String get debugToolsSwitch => '调试工具开关';

  @override
  String get developerEntryUnlocked => '已开启开发调试入口';

  @override
  String get developerEntryAlreadyUnlocked => '开发调试入口已开启';

  @override
  String developerUnlockRemaining(int count) {
    return '再点击 $count 次开启开发调试';
  }

  @override
  String get metadataConfigureInSettings => '请在“设置 → TMDB”中配置读取访问令牌后再搜索。';

  @override
  String get scrapeManagement => '已获取的影视资料';

  @override
  String get scrapedCount => '已获取资料的条目';

  @override
  String scrapedCountValue(int count) {
    return '$count 条';
  }

  @override
  String get scrapeStorage => '占用空间';

  @override
  String scrapeStorageDetail(String database, String artwork) {
    return '数据库 $database · 图片缓存 $artwork';
  }

  @override
  String get scrapeLoading => '正在统计…';

  @override
  String get scrapeClear => '清除已获取的影视资料';

  @override
  String get scrapeClearHint => '删除从 TMDB 和 NFO 获取的资料及缓存海报。';

  @override
  String get scrapeClearTitle => '清除已获取的影视资料？';

  @override
  String get scrapeClearDescription =>
      '将永久删除从 TMDB 和 NFO 获取的资料、匹配记录和下载的海报。视频、播放进度、媒体服务器提供的资料和你的修改会保留。已配置 TMDB 时会自动重新查找。';

  @override
  String get scrapeCleared => '已清除影视资料。';

  @override
  String get scrapeClearFailed => '清除失败，请稍后重试。';

  @override
  String get artworkCacheLimit => '图片缓存上限';

  @override
  String get artworkCacheLimitDescription => '超出上限时清理最早下载的图片，保留已锁定图片。';

  @override
  String get metadataProgressDone => '影视资料查找完成';

  @override
  String get edit => '编辑';

  @override
  String get refresh => '刷新';

  @override
  String get addFileSourceShort => '添加文件源';

  @override
  String shelfViewAll(int count) {
    return '全部 · $count';
  }

  @override
  String get recentlyAdded => '最近添加';

  @override
  String get homeFeatured => '片库精选';

  @override
  String get homeHeroDetails => '详情';

  @override
  String get detailResume => '继续播放';

  @override
  String detailResumeEpisode(int season, int episode) {
    return '继续播放 S$season · E$episode';
  }

  @override
  String get detailMovieParts => '电影分段';

  @override
  String moviePartNumber(int number) {
    return '第 $number 段';
  }

  @override
  String detailPlayEpisode(int season, int episode) {
    return '播放 S$season · E$episode';
  }

  @override
  String detailMinutesLeft(int n) {
    return '还剩 $n 分钟';
  }

  @override
  String detailVersionTag(String tag) {
    return '版本 · $tag';
  }

  @override
  String get detailStarring => '主演';

  @override
  String get detailSource => '来源';

  @override
  String get detailMore => '更多';

  @override
  String get tvShows => '电视剧';

  @override
  String seasonCount(int n) {
    return '共$n季';
  }

  @override
  String seasonEpisodeShort(int season, int episode) {
    return '第$season季 第$episode集';
  }

  @override
  String get detailCastAndCrew => '演职人员';

  @override
  String get detailGenres => '风格';

  @override
  String get detailCollection => '系列电影';

  @override
  String get detailVersions => '版本';

  @override
  String get detailViewAll => '查看全部';

  @override
  String get detailScrollStart => '回到开头';

  @override
  String get detailScrollEnd => '跳到末尾';

  @override
  String detailEpisodeCount(int count) {
    return '共 $count 集';
  }

  @override
  String detailMovieCount(int n) {
    return '共 $n 部';
  }

  @override
  String detailRuntime(int n) {
    return '$n 分钟';
  }

  @override
  String get markWatched => '标记为已看';

  @override
  String get markUnwatched => '标记为未看';

  @override
  String get aiMore => '更多';

  @override
  String get aiGreeting => '今晚想看什么？';

  @override
  String get aiSuggestTonight => '推荐一部今晚看的电影';

  @override
  String get aiSuggestContinue => '继续看上次没看完的';

  @override
  String get aiSuggestSciFi => '我的片库里有哪些科幻片？';

  @override
  String get aiTestConnection => '测试连接';

  @override
  String get aiCheckingConnection => '正在测试连接…';

  @override
  String get aiConnectionOk => '测试通过，尚未保存生效。请点击保存以应用配置。';

  @override
  String get aiConnectionOkNoTools => '测试通过（暂不支持工具调用），尚未保存生效。请点击保存以应用配置。';

  @override
  String get aiInvalidSettings => '请填写有效的 HTTPS API 地址和模型名。';

  @override
  String get remoteConnectionMode => '连接方式';

  @override
  String get ffmpegSnapshotDebug => 'FFmpeg 截图调试';

  @override
  String get ffmpegSnapshotAgain => '再截一张';

  @override
  String ffmpegSnapshotAt(String time, String duration) {
    return '截图时间点 $time / $duration';
  }

  @override
  String ffmpegSnapshotFailed(String reason) {
    return '截图失败（$reason）。';
  }

  @override
  String get ffmpegUnavailable => '此构建未包含 FFmpeg 媒体处理模块。';

  @override
  String get asrDebugTitle => '音频与字幕调试';

  @override
  String get asrChooseEpisode => '选择单集';

  @override
  String get asrSectionResource => '当前资源';

  @override
  String get asrSectionInput => '输入选择';

  @override
  String get asrSectionBackend => '识别方式';

  @override
  String get asrSectionActions => '操作';

  @override
  String get asrSectionStatus => '执行状态';

  @override
  String get asrSectionAudio => '音频结果';

  @override
  String get asrSectionSubtitles => '字幕结果';

  @override
  String get asrSectionDebug => '调试信息';

  @override
  String get asrTitle => '剧名';

  @override
  String get asrEpisode => '季/集';

  @override
  String get asrVersion => '媒体版本';

  @override
  String get asrDuration => '时长';

  @override
  String get asrUnknown => '未知';

  @override
  String get asrStart => '开始（秒或 分:秒）';

  @override
  String get asrEnd => '结束（秒或 分:秒）';

  @override
  String get asrWhole => '整集';

  @override
  String get asrRangeHint => '默认处理前 60 秒。需要全部处理时，请勾选「整集」。';

  @override
  String get asrWholeUnavailable => '暂时读不到时长，请选择要处理的片段。';

  @override
  String get asrRangeInvalid => '结束时间要晚于开始时间，并且不能超过视频时长。';

  @override
  String asrChannels(int n) {
    return '$n 声道';
  }

  @override
  String get asrNotDecodable => '无法解码';

  @override
  String get asrEmbedded => '本机识别';

  @override
  String get asrHttp => 'HTTP 服务';

  @override
  String get asrNoBackends => '请先设置语音识别服务或模型。';

  @override
  String get asrChecking => '检查中…';

  @override
  String asrBackendReady(String engine, String revision) {
    return '可用 · $engine · 模型 $revision';
  }

  @override
  String asrBackendUnavailable(String reason) {
    return '不可用：$reason';
  }

  @override
  String get asrExtractOnly => '仅提取音频';

  @override
  String get asrExtractAndTranscribe => '提取音频并生成字幕';

  @override
  String get asrStagePreparing => '准备媒体';

  @override
  String get asrStageExtracting => '正在提取音频';

  @override
  String get asrStageUploading => '上传';

  @override
  String get asrStageQueued => '排队';

  @override
  String get asrStageTranscribing => '正在识别语音';

  @override
  String get asrStageFormatting => '正在生成字幕';

  @override
  String get asrCancelling => '取消中…';

  @override
  String get asrCancelled => '已取消';

  @override
  String get asrSucceeded => '已完成';

  @override
  String asrFailed(String reason) {
    return '失败：$reason';
  }

  @override
  String get asrAudioTrack => '实际音轨';

  @override
  String get asrAudioFormat => '格式';

  @override
  String get asrAudioSize => '大小';

  @override
  String get asrAudioReused => '使用相同设置下已提取的音频';

  @override
  String get asrNoSpeech => '此区间未识别到语音。';

  @override
  String get asrWholeResult => '整集';

  @override
  String asrPartialResult(String start, String end) {
    return '所选片段：$start – $end';
  }

  @override
  String get asrSave => '保存字幕';

  @override
  String get asrExport => '导出…';

  @override
  String get asrExported => '已导出。';

  @override
  String get asrSaved => '已保存，请在字幕列表里选择标有「识别」的字幕。';

  @override
  String get asrSavedPartial => '片段字幕已保存，请在字幕列表里选择标有「识别」的字幕。';

  @override
  String get asrSaveHint => '离开前请先保存，字幕会单独添加。已有字幕和当前播放不变。';

  @override
  String get asrTaskId => '任务 ID';

  @override
  String get asrBackendLabel => '后端';

  @override
  String get asrModel => '模型';

  @override
  String get asrEngine => '引擎';

  @override
  String get asrLanguage => '语言（auto / zh / en …）';

  @override
  String get asrRemoteJob => '远端任务';

  @override
  String get asrError => '错误';

  @override
  String get asrContinue => '继续';

  @override
  String get asrWholeTitle => '处理整部影片？';

  @override
  String asrWholeBody(String duration, String size) {
    return '时长 $duration，音频约 $size。生成字幕可能需要一些时间。';
  }

  @override
  String get asrUploadTitle => '上传音频到识别服务？';

  @override
  String asrUploadBody(String host, String range, String insecure) {
    return '将上传 $range 的音频到 $host。$insecure';
  }

  @override
  String get asrUploadInsecure => '服务使用 HTTP，音频传输不加密。';

  @override
  String get asrUploadAllow => '允许上传';

  @override
  String get asrUploadAuthorized => '已授权上传';

  @override
  String get asrErrorNoAudio => '这个文件没有音轨。';

  @override
  String get asrErrorDurationUnknown => '时长未知。';

  @override
  String get asrErrorModelMissing => '模型未安装。';

  @override
  String get asrErrorEngineUnavailable => '这个版本不支持本机语音识别。';

  @override
  String get asrErrorUnreachable => '连不上识别服务。';

  @override
  String get asrErrorUnauthorized => '服务验证失败。请检查访问令牌。';

  @override
  String get asrErrorUploadConsent => '尚未授权上传到该服务。';

  @override
  String get asrErrorTls => '无法验证服务证书。';

  @override
  String get asrErrorRemoteStream => '该来源暂不支持本机读取。';

  @override
  String get asrErrorTrackChanged => '文件变了，请重新选择音轨。';

  @override
  String get asrSettingsTitle => '语音识别';

  @override
  String get asrModelFooter => '请先下载模型，检查通过后即可使用。';

  @override
  String get asrModelDownload => '下载';

  @override
  String asrModelDownloading(String done, String total) {
    return '下载中 $done / $total';
  }

  @override
  String get asrModelDownloadFailed => '下载失败或文件校验未通过。';

  @override
  String get asrModelImport => '导入模型文件…';

  @override
  String get asrModelImportRejected => '模型文件的大小或校验值不匹配。';

  @override
  String get asrModelInstalled => '已安装';

  @override
  String get asrModelInUse => '已安装 · 使用中';

  @override
  String get asrModelNotInstalled => '未安装';

  @override
  String get asrModelUse => '使用';

  @override
  String get asrModelRemove => '删除';

  @override
  String get asrServicesTitle => '识别服务';

  @override
  String get asrAddService => '添加 HTTP 服务';

  @override
  String get asrEditService => '编辑服务';

  @override
  String get asrRemoveService => '删除';

  @override
  String get asrServicePrivacy => '经你允许后上传音频，不含视频链接或 NAS 凭据。';

  @override
  String get asrServiceName => '名称';

  @override
  String get asrServiceUrl => '服务地址';

  @override
  String get asrServiceToken => '访问令牌';

  @override
  String get asrServiceUrlInvalid => '请输入不含凭据的 https:// 地址（仅在下方允许时可用 http://）。';

  @override
  String get asrServiceInvalid => '请检查模型与语言。';

  @override
  String get asrAllowHttp => '允许未加密 HTTP（仅局域网）';

  @override
  String get asrAllowHttpHint => '音频将以明文传输。HTTPS 证书校验不会被关闭。';

  @override
  String get asrInstallModel => '安装或选择模型';

  @override
  String get asrRecheck => '重新检查';

  @override
  String asrTranscribeBlocked(String reason) {
    return '暂不能识别：$reason';
  }

  @override
  String get embeddedSubtitles => '内嵌字幕';

  @override
  String get externalSubtitles => '外部字幕';

  @override
  String get recognizedSubtitles => '识别字幕';

  @override
  String get recognizedSubtitleBadge => '识别';

  @override
  String recognizedSubtitleTitle(String time) {
    return '保存于 $time';
  }

  @override
  String recognizedSubtitlePartial(String start, String end) {
    return '部分 $start–$end';
  }

  @override
  String get recognizedSubtitleFull => '整集';

  @override
  String get addSourceConnection => '添加连接';

  @override
  String get sourcesDescription => '连接服务器、网盘或文件夹。';

  @override
  String sourceActions(String name) {
    return '$name 的操作';
  }

  @override
  String get browseSourceFiles => '浏览文件';

  @override
  String get sourceAwaitingVerification => '待验证';

  @override
  String sourceFileCount(int count) {
    return '$count 个文件源';
  }

  @override
  String get sourceRootFolder => '根目录';

  @override
  String get rescanFileSource => '重新扫描';

  @override
  String plAbASet(String time) {
    return '已设置 A 点 $time';
  }

  @override
  String get plAbClear => '清除 A-B 循环';

  @override
  String get plAbCleared => '已清除 A-B 循环';

  @override
  String get plAbLoop => 'A-B 循环';

  @override
  String plAbLooping(String a, String b) {
    return '循环 $a – $b';
  }

  @override
  String get plAbSetA => '设置 A 点';

  @override
  String get plAbSetB => '设置 B 点';

  @override
  String get plAdvancedTools => '高级工具行';

  @override
  String get plAspectDefault => '默认';

  @override
  String get plAspectRatio => '宽高比';

  @override
  String get plAudioDelay => '音频延迟';

  @override
  String plBoosting(String speed) {
    return '$speed 快进中 · 松手恢复';
  }

  @override
  String get plDelayHint => '正值表示声音或字幕延后。';

  @override
  String get plExitFullscreen => '退出全屏';

  @override
  String get plFaster => '加速';

  @override
  String get plFitBest => '最佳适配';

  @override
  String get plFitFill => '填充';

  @override
  String get plFitMode => '画面尺寸';

  @override
  String get plFitOriginal => '原始尺寸';

  @override
  String get plFullscreen => '全屏';

  @override
  String get plGo => '跳转';

  @override
  String get plInfo => '信息';

  @override
  String get plInfoDuration => '时长';

  @override
  String get plInfoResolution => '分辨率';

  @override
  String get plInfoTitle => '标题';

  @override
  String get plJumpBackMedium => '后退 1 分钟';

  @override
  String get plJumpExtraShort => '跳转 3 秒';

  @override
  String get plJumpForwardMedium => '前进 1 分钟';

  @override
  String get plJumpLong => '跳转 5 分钟';

  @override
  String plJumpSeconds(String seconds) {
    return '$seconds 秒';
  }

  @override
  String get plJumpToTime => '跳到时间';

  @override
  String get plJumpToTimeInvalid => '请输入时间，例如 1:23:45 或 12:30。';

  @override
  String get plLoadSubtitle => '加载外部字幕…';

  @override
  String get plLockShort => '锁定';

  @override
  String get plMediaInfo => '媒体信息';

  @override
  String get plMenuAudio => '音频';

  @override
  String get plMenuPlayback => '播放';

  @override
  String get plMenuSubtitle => '字幕';

  @override
  String get plMenuVideo => '视频';

  @override
  String get plMenuView => '视图';

  @override
  String get plMute => '静音';

  @override
  String get plMuted => '已静音';

  @override
  String get plNextAudioTrack => '下一音轨';

  @override
  String get plNextSubtitle => '下一字幕';

  @override
  String get plNormalSpeed => '恢复正常速度';

  @override
  String get plOrientationShort => '方向';

  @override
  String get plPicture => '画面';

  @override
  String get plPictureAndSound => '画面与声音';

  @override
  String get plInvertColors => '画面反相';

  @override
  String get plInvertColorsOn => '开启';

  @override
  String get plInvertColorsOff => '关闭';

  @override
  String get plInvertColorsUnavailable => '不可用';

  @override
  String get plInvertColorsFailed => '无法切换画面反相。';

  @override
  String get plRepeatMode => '重复模式';

  @override
  String get plRepeatOff => '不重复';

  @override
  String get plRepeatOne => '单项循环';

  @override
  String get plReset => '重置';

  @override
  String get plSettingsAndEffects => '设置与效果';

  @override
  String get plShortcuts => '快捷键';

  @override
  String plShortcutJump(String time) {
    return '跳转 $time';
  }

  @override
  String get plSpeedFine => '倍速微调';

  @override
  String get plPreviousSubtitle => '上一字幕';

  @override
  String get plShortcutFocus => '下一个控件';

  @override
  String get plShortcutClose => '关闭或返回一层';

  @override
  String get plShortcutTimeline => '时间轴（先用 Tab 聚焦）';

  @override
  String get plShortcutPreview => '预览位置';

  @override
  String get plShortcutEnds => '预览开头 / 结尾';

  @override
  String get plShortcutCommit => '跳到预览位置';

  @override
  String get plShortcutDiscard => '取消预览';

  @override
  String get plShowPosition => '显示当前位置';

  @override
  String get plSleepEndOfItem => '本集结束后';

  @override
  String get plSleepFinished => '睡眠定时已暂停播放';

  @override
  String plSleepMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get plSleepOff => '关闭';

  @override
  String get plSleepShort => '睡眠';

  @override
  String get plSleepTimer => '睡眠定时';

  @override
  String get plSlideToUnlock => '向右滑动解锁';

  @override
  String get plSlower => '减速';

  @override
  String get plSnapshot => '截图';

  @override
  String get plSnapshotFailed => '截图保存失败';

  @override
  String plSnapshotSaved(String path) {
    return '截图已保存：$path';
  }

  @override
  String get plSnapshotSavedToPhotos => '截图已保存到相册';

  @override
  String get plSnapshotPhotosDenied =>
      '没有保存到相册的权限。请在系统设置中允许 OpenPlayX 添加照片，然后重试。';

  @override
  String get plSpeedShort => '倍速';

  @override
  String get plStatistics => '统计信息';

  @override
  String get plStatsAudio => '音频块 播放/丢失';

  @override
  String get plStatsDemux => '解复用码率';

  @override
  String get plStatsDecoding => '视频解码';

  @override
  String get plDecodingHardware => '硬解';

  @override
  String get plDecodingSoftware => '软解';

  @override
  String get plDecodingUnknown => '暂未获取';

  @override
  String get plStatsFrames => '帧 显示/丢失';

  @override
  String get plStatsInput => '输入码率';

  @override
  String get plStatsOverlay => '统计浮层';

  @override
  String get plStatsRead => '读取速度';

  @override
  String get plStop => '停止';

  @override
  String get plSubtitleDelay => '字幕延迟';

  @override
  String get plSync => '同步';

  @override
  String get plTimeTooltip => '单击切换剩余时间，双击跳到时间';

  @override
  String get plToggleControls => '显示/隐藏控制层';

  @override
  String get plToggleSubtitles => '字幕开关';

  @override
  String get plTrackAudio => '音频';

  @override
  String get plTracks => '音轨与字幕';

  @override
  String get plTracksShort => '音轨字幕';

  @override
  String get plTrackSubtitle => '字幕';

  @override
  String get plTrackVideo => '视频';

  @override
  String get plUnsupported => '当前播放器不支持';

  @override
  String get plZoom => '缩放';

  @override
  String get plZoomOriginal => '原始';

  @override
  String get plMenuPlaybackControl => '播放控制';

  @override
  String plBoostingShort(String speed) {
    return '$speed 快进中';
  }

  @override
  String get plSeekWaiting => '正在定位…';

  @override
  String get plSeekBuffering => '正在缓冲…';

  @override
  String get plSeekFailed => '定位失败';

  @override
  String get plSeekTimedOut => '定位超时';

  @override
  String get plTooSlow => '当前设备可能无法流畅播放这么高清的视频，建议换用码率更低的版本，或性能更强的设备。';

  @override
  String plTooSlowSwitch(String quality) {
    return '切换到 $quality';
  }

  @override
  String get plTooSlowSwitchLighter => '切换到更低码率版本';

  @override
  String get plLayerNotice => '这部影片带有杜比视界增强层（FEL），这台设备没有合成它，正在播放主画面。';

  @override
  String get plLayerNoticeNever => '不再提醒';

  @override
  String get plLayerNoticeOff => '已关闭这项提醒，可在“设置 > 播放器”中重新打开';

  @override
  String get plStatsLayer => '杜比视界增强层';

  @override
  String get plStatsLayerCombined => '已合成';

  @override
  String get plStatsLayerMissing => '未合成';

  @override
  String get plPrefLayerNotice => '杜比视界增强层提醒';

  @override
  String get plPrefLayerNoticeHint => '影片的增强层（FEL）没有合成时，提示一次。';

  @override
  String get plTooSlowDismiss => '知道了';

  @override
  String get plTooSlowFailed => '无法切换版本';

  @override
  String plSeekDone(String time) {
    return '已定位到 $time';
  }

  @override
  String get plPreciseSeek => '精细定位';

  @override
  String get plSeekReleaseToCancel => '松手取消定位';

  @override
  String get plSeekOrigin => '原来的位置';

  @override
  String get plAtStart => '已到开头';

  @override
  String get plAtEnd => '已到结尾';

  @override
  String get plSwipeUpToLock => '上滑锁定';

  @override
  String plSpeedLocked(String speed) {
    return '已锁定 $speed';
  }

  @override
  String get plExternalSubtitleShort => '+ 外部字幕';

  @override
  String get listSeparator => '、';

  @override
  String get remoteAccess => '远程访问';

  @override
  String get remoteHomeAndRoutes => '家庭与连接线路';

  @override
  String get remoteImportTitle => '导入远程配置';

  @override
  String get remoteImportFooter => '粘贴 Relay 导出的 App 配置，导入后立即生效。';

  @override
  String get remoteImportPlaceholder => 'App 配置 JSON';

  @override
  String get remoteImport => '导入';

  @override
  String get remoteImporting => '正在导入…';

  @override
  String get remoteImported => '已导入并生效。';

  @override
  String get remoteClearConfirmTitle => '清空远程配置？';

  @override
  String get remoteClearConfirmMessage => '清空本机的远程配置与凭据，重新导入后可恢复远程访问。';

  @override
  String get remoteClear => '清空';

  @override
  String get remoteClearing => '正在清空…';

  @override
  String get remoteCleared => '已清空远程配置。';

  @override
  String get remoteNotImported => '尚未导入';

  @override
  String get remoteNotImportedHint => '点击“导入”添加远程配置。';

  @override
  String get remoteServerName => '服务器名称';

  @override
  String get remoteCredentials => '认证凭据';

  @override
  String get remoteCredentialsSecure => '已保存在系统安全存储';

  @override
  String get remoteProxyUnused => '未被来源使用';

  @override
  String remoteProxyUsedBy(String sources) {
    return '来源：$sources';
  }

  @override
  String remoteProxyPort(int port) {
    return '端口 $port';
  }

  @override
  String get remoteConnectionDetails => '连接详情';

  @override
  String get remoteRelayServer => 'Relay 服务器';

  @override
  String get remoteRelayFooter => '整个 App 共用此连接；认证凭据保存在系统安全存储。';

  @override
  String get remoteAvailableServices => '可用服务';

  @override
  String get remoteAvailableServicesFooter =>
      '服务由当前空间提供，可在“编辑媒体源 → 家庭远程访问”中选择。';

  @override
  String get remoteNeedsAttention => '需要处理';

  @override
  String get remoteSourceProxyMissing => '当前空间无法远程访问此服务。';

  @override
  String get statusConfigured => '已配置';

  @override
  String get statusNotConfigured => '未配置';

  @override
  String get statusAvailable => '可用';

  @override
  String get statusUnavailable => '不可用';

  @override
  String get plgGroupModel => '模型';

  @override
  String get plgGroupExternal => '外部能力';

  @override
  String get plgGroupBuiltIn => '内置能力';

  @override
  String get plgGroupModelDescription => '配置 Agent 使用的模型';

  @override
  String get plgGroupExternalDescription => '自部署或云端服务，由你添加';

  @override
  String get plgGroupBuiltInDescription => '随 App 提供，默认全部开放';

  @override
  String plgCount(int count) {
    return '$count 项';
  }

  @override
  String extToolCount(int count) {
    return '$count 个工具';
  }

  @override
  String plgInstanceCount(int count) {
    return '$count 个连接';
  }

  @override
  String get plgExternalHint => '填写地址和令牌，自动识别并配置服务';

  @override
  String get plgExternalEmpty => '还没有配置外部服务';

  @override
  String get extConfigureTitle => '配置外部能力';

  @override
  String plgBuiltInHint(int count) {
    return '共 $count 项内置能力。内置支持表示应用已具备该能力，远程来源仍需验证连接后才确认可用。';
  }

  @override
  String plgShowUnconfigured(int count) {
    return '显示 $count 项未配置';
  }

  @override
  String get plgHideUnconfigured => '收起未配置';

  @override
  String get plgNoneConfigured => '尚未配置任何能力';

  @override
  String plgGroupEmpty(String group) {
    return '暂无$group';
  }

  @override
  String get plgNoAssistant => '此构建未接入 AI 助手';

  @override
  String get plgSelectForDetail => '选择一项查看详情';

  @override
  String get plgDeviceUnsupported => '当前设备不支持';

  @override
  String get plgTemporarilyUnavailable => '暂不可用';

  @override
  String get plgDisabled => '插件已停用';

  @override
  String plgDisableConfirmTitle(String name) {
    return '停用「$name」？';
  }

  @override
  String get plgImpactIntro => '停用后立即阻止新的调用；实例配置、已生成的字幕和历史记录都会保留。';

  @override
  String plgImpactPlaying(int count) {
    return '$count 个正在播放的会话会继续到播放结束后再释放连接。';
  }

  @override
  String plgImpactRunning(int count) {
    return '$count 个进行中的请求会在完成后释放。';
  }

  @override
  String plgImpactInstances(String instances) {
    return '受影响的实例：$instances。';
  }

  @override
  String get actionFailedRetry => '操作失败，请重试。';

  @override
  String get plgUnavailableReason => '不可用原因';

  @override
  String get plgSwitch => '插件开关';

  @override
  String get plgSwitchOn => '允许新的调用';

  @override
  String get plgSwitchOff => '已阻止新的调用；实例配置保留';

  @override
  String get plgLocation => '执行位置';

  @override
  String get plgLocationDevice => '在本机运行';

  @override
  String get plgLocationNetwork => 'App 在本机连接你配置的存储服务';

  @override
  String get plgLocationSelfHosted => 'App 在本机运行适配器，实际工作在你配置的服务器上进行';

  @override
  String get plgLocationCloudApi => 'App 在本机调用云端 API';

  @override
  String get plgDependencies => '依赖';

  @override
  String plgDependency(String name, String status) {
    return '$name（$status）';
  }

  @override
  String get plgCapabilities => '能力';

  @override
  String get plgCapabilitiesFooter => '只列出此插件真实实现的方法；未实现的能力不会显示。';

  @override
  String plgInstancesTitle(int count) {
    return '连接（$count 个）';
  }

  @override
  String plgInstanceBusy(int playing, int running) {
    return '使用中：播放 $playing · 请求 $running';
  }

  @override
  String get plgNoInstances => '暂无连接';

  @override
  String get plgOpenSettings => '打开设置';

  @override
  String get plgManageSources => '管理连接';

  @override
  String get plgRuntime => '运行状态与诊断';

  @override
  String plgRevisions(String saved, String applied) {
    return '已保存修订 $saved · 实际生效 $applied';
  }

  @override
  String get plgNotApplied => '尚未生效';

  @override
  String get plgPendingApply => '新配置待生效，旧修订仍在服务进行中的调用';

  @override
  String plgActivity(int playing, int running) {
    return '活动播放 $playing · 进行中请求 $running';
  }

  @override
  String plgLastError(String code) {
    return '最近错误：$code';
  }

  @override
  String get plgRefreshStatus => '刷新状态';

  @override
  String get plgCopyDiagnostics => '复制脱敏诊断信息';

  @override
  String get plgCopyDiagnosticsHint => '不含地址、账号、路径或密钥';

  @override
  String get plgDiagnosticsCopied => '已复制诊断信息';

  @override
  String get extConnectionOk => '连接正常';

  @override
  String extRemoveConfirmTitle(String name) {
    return '移除「$name」？';
  }

  @override
  String get extRemoveConfirmMessage => '移除后，App 会清除服务地址和令牌，服务器上的数据会保留。';

  @override
  String get extNeedsRecheck => '刷新工具列表后可用';

  @override
  String extToolAiUnavailable(String problem) {
    return 'AI 暂不可用：$problem';
  }

  @override
  String get extToolNeedsConfirm => '调用前需要你确认';

  @override
  String get extAiServiceUnavailable => '服务当前不可用，AI 暂时无法调用';

  @override
  String get extAiNeedsRecheck => '选择「刷新工具列表」获取工具详情。';

  @override
  String extAiSummary(int usable, int total) {
    return 'AI 可使用 $usable / $total 个工具。会做出更改的操作需先确认。';
  }

  @override
  String get extRemoved => '这个外部能力已移除';

  @override
  String extVersion(String version) {
    return '版本 $version';
  }

  @override
  String get extAiCalls => 'AI 调用';

  @override
  String extToolsTitle(int count) {
    return '工具（$count 个）';
  }

  @override
  String get extNoTools => '没有工具';

  @override
  String get extRecheck => '刷新工具列表';

  @override
  String get extCheckAccess => '检查服务访问权限';

  @override
  String get extConnecting => '正在连接并识别…';

  @override
  String extAdded(String name) {
    return '已添加「$name」';
  }

  @override
  String get extConfigureFooter => '填写服务地址和访问令牌，App 会通过 MCP 获取工具列表。';

  @override
  String get extOfficialProviders => '官方服务';

  @override
  String get extOfficialTvmaze => '查询剧集和下一集播出时间，查询内容直接发送给 TVmaze。';

  @override
  String get extOfficialAnilist => '查询公开动漫资料，查询内容直接发送给 AniList。';

  @override
  String get extOfficialTavily => '使用自己的 Tavily Key 和额度进行联网搜索。';

  @override
  String get extOfficialEnable => '启用';

  @override
  String get extOfficialConnectTavily => '连接 Tavily';

  @override
  String get extOfficialGetKey => '获取 API Key';

  @override
  String get extOfficialKey => 'Tavily API Key';

  @override
  String get extOfficialKeyNotice =>
      'OpenPlayX 仅在本次运行期间保留 API Key。完全退出 App 后，如需再次使用自定义 Tavily，请重新输入。验证会发起一次 Tavily 搜索，可能消耗账户额度。';

  @override
  String get tavilyGetKeyStep => '1. 获取 Tavily API Key';

  @override
  String get tavilyGetKeyStepHint => '在浏览器登录 Tavily 控制台，复制你的 API Key。';

  @override
  String get tavilyConnectStep => '2. 粘贴密钥并连接';

  @override
  String get tavilyConnectStepHint => '将 API Key 粘贴到上方输入框，再点击「验证并连接」。';

  @override
  String get extOfficialVerify => '验证并连接';

  @override
  String get extOfficialQuota => '已达到服务的请求上限或用量额度，请稍后再试。';

  @override
  String get extOfficialUpdateKey => '更新 API Key';

  @override
  String get extOfficialEnableTvmaze => '启用 TVmaze';

  @override
  String get extOfficialEnableAnilist => '启用 AniList';

  @override
  String get extOfficialSearchTvmaze => '查询 TVmaze';

  @override
  String get extOfficialSearchAnilist => '查询 AniList';

  @override
  String get extOfficialSearchTavily => '搜索 Tavily';

  @override
  String get extPresets => '预置能力';

  @override
  String get extPresetHint => '点按即可添加，无需填写地址和令牌';

  @override
  String get extServiceAddress => '服务地址';

  @override
  String get extAccessToken => '访问令牌';

  @override
  String get extNameOptional => '名称（可选）';

  @override
  String get extDetected => '识别结果';

  @override
  String get extTools => '工具';

  @override
  String get extConnect => '连接并识别';

  @override
  String get scanStatusPending => '待扫描';

  @override
  String get scanStatusScanning => '扫描中';

  @override
  String get scanStatusDone => '扫描完成';

  @override
  String get scanStatusFailed => '扫描失败';

  @override
  String get scanStatusInterrupted => '扫描中断';

  @override
  String get scanRescanHint => '请重新扫描';

  @override
  String get libraryDbTooNew => '媒体库版本较新，请升级应用';

  @override
  String get errConfigUnknownFields => '配置包含未知字段，原始配置必须保留。';

  @override
  String get errRemoteKinds => '远程访问支持 Jellyfin、Emby、Plex、SMB、WebDAV 和 SFTP。';

  @override
  String get errRemoteProtocolMismatch => '远程服务协议不匹配；SMB 当前仅支持远程模式。';

  @override
  String get errConfigVersionNoOverwrite => '配置版本不兼容，不能覆盖保存。';

  @override
  String get errAddressRequired => '请填写地址。';

  @override
  String get errTimeoutConcurrency => '请求超时须为 1–120 秒，并发须为 1–8。';

  @override
  String get errScopeCount => '至少设置一个访问范围，范围和排除项最多各 100 条。';

  @override
  String get errScopeRelative => '访问范围和排除项须为根目录内的相对路径，不允许 .. 或绝对路径。';

  @override
  String get errBrowseModeUnsupported => '此插件不支持该浏览方式。';

  @override
  String get errNoSearchIndex => '此插件尚未提供搜索或后台索引能力。';

  @override
  String get errLibraryNoDirPolicy => '媒体库来源暂不支持文件目录策略。';

  @override
  String get errChooseLocalFolder => '请选择本地文件夹。';

  @override
  String get errAddressRelativeSegments => '地址不能包含相对路径片段。';

  @override
  String get errInvalidServerAddress => '请输入有效的服务器地址，凭据请填在单独字段。';

  @override
  String get errSmbAddressFormat => 'SMB 使用标准 445 端口：smb://主机/共享名/可选目录。';

  @override
  String errUserIdRequired(String kind) {
    return '请填写 $kind 用户 ID。';
  }

  @override
  String get errSftpUsernameRequired => '请填写 SFTP 用户名。';

  @override
  String get errServerAddressRequired => '请填写服务器地址。';

  @override
  String get errInvalidHost => '请输入有效的 IP、主机名或服务器地址。';

  @override
  String get errPortRange => '端口须为 1–65535。';

  @override
  String get errSmbPort =>
      '当前仅支持 SMB 标准 445 端口，请使用不带自定义端口的地址，例如 192.168.1.10 或 smb://192.168.1.10/Movies。';

  @override
  String get errPathDots => '路径不能包含 . 或 ..。';

  @override
  String get errSignInFailed => '登录失败，请检查账号和密码或重新授权。';

  @override
  String get errAddressRedirected => '地址发生跳转，请填写服务器的实际入口。';

  @override
  String get errCannotConnectService => '无法连接服务，请检查地址和网络。';

  @override
  String get errConnectTimeout => '连接超时，请重试。';

  @override
  String errKindUsernameRequired(String kind) {
    return '请填写 $kind 用户名。';
  }

  @override
  String get errNoValidSignIn => '服务器未返回有效的登录结果。';

  @override
  String get errPlexSessionExpired => '登录已过期，请重新登录 Plex。';

  @override
  String get errPlexServerUnreachable => '无法连接这台 Plex 服务器，请确认服务器在线。';

  @override
  String errDlnaHttp(int status) {
    return 'DLNA 设备请求失败（HTTP $status）。';
  }

  @override
  String get errDlnaForeignHost => 'DLNA 设备返回了其他主机的地址。';

  @override
  String get errDlnaNotMediaServer => '该设备不是媒体服务器（没有内容目录服务）。';

  @override
  String get errChooseFolder => '请选择文件夹。';

  @override
  String get untitled => '未命名';

  @override
  String get errChooseVideoOrAudio => '请选择视频或音频。';

  @override
  String get errNoPlayableAddress => '此项目没有可播放的地址。';

  @override
  String get plexPartMedia => '媒体';

  @override
  String get errPathOutsideRoot => '路径超出配置的根目录。';

  @override
  String get errOutsideScope => '此连接没有权限访问这个文件夹。';

  @override
  String get errAttachmentTooLarge => '附件过大';

  @override
  String errServiceAccessDenied(String service, int status) {
    return '$service 拒绝访问（HTTP $status），请检查用户名和密码。';
  }

  @override
  String get errFileNotFound => '文件或文件夹不存在。';

  @override
  String errServiceRequestFailed(String service, int status) {
    return '$service 请求失败（HTTP $status）。';
  }

  @override
  String get errFtpRefused => 'FTP 服务器拒绝连接。';

  @override
  String get errFtpLogin => 'FTP 登录失败，请检查用户名和密码。';

  @override
  String get errFtpNoBinary => 'FTP 服务器不支持二进制传输。';

  @override
  String get errPathChars => '路径包含不支持的字符。';

  @override
  String get errFtpNoPassive => 'FTP 服务器不支持被动模式。';

  @override
  String get errFolderNotFoundOrDenied => '文件夹不存在或无权访问。';

  @override
  String get errFtpList => 'FTP 无法列出文件夹。';

  @override
  String get errFtpNoResume => 'FTP 服务器不支持断点续传，无法拖动进度。';

  @override
  String get errFtpRead => '无法读取该 FTP 文件。';

  @override
  String get errFtpNoSize => 'FTP 服务器未返回文件大小，无法播放。';

  @override
  String get errSftpLogin => 'SFTP 登录失败，请检查用户名和密码。';

  @override
  String get errSftpDisabled => '服务器未启用 SFTP。';

  @override
  String get errPathDenied => '没有权限访问该路径。';

  @override
  String get errSftpRequest => 'SFTP 请求失败。';

  @override
  String get errSftpConnect => 'SFTP 连接失败。';

  @override
  String get errSftpPlay => '无法播放该 SFTP 文件。';

  @override
  String get errChooseFile => '请选择文件。';

  @override
  String get errConnectionClosed => '连接已关闭。';

  @override
  String get errUnsafeResourceUrl => '媒体服务返回了不安全的资源地址。';

  @override
  String errMediaServerHttp(int status) {
    return '媒体服务请求失败（HTTP $status），请检查地址和凭据。';
  }

  @override
  String get errServerArtworkUnavailable => '服务端图片不可用';

  @override
  String get errImageTooLarge => '图片过大';

  @override
  String get errNoPlayableVersion => '此媒体没有可播放版本。';

  @override
  String get errReselectVersion => '请返回媒体库重新选择一个版本。';

  @override
  String get errServerIdentityMismatch => '服务端对象身份不匹配';

  @override
  String plexPartLabel(int index, String container) {
    return '文件 $index · $container';
  }

  @override
  String get errNoPlayableFile => '此媒体没有可播放文件。';

  @override
  String get errMultiPartUnsupported => '该媒体包含多个版本或分段，暂不支持直接播放。';

  @override
  String get errMetadataNotThisServer => '元数据查询不属于此服务端实例';

  @override
  String get errArtworkNotThisServer => '图片不属于此服务端实例';

  @override
  String get srcFieldFolder => '文件夹';

  @override
  String get srcFieldWorkgroup => '工作组（可选）';

  @override
  String get srcFieldRegion => '区域（可选）';

  @override
  String srcFieldRequired(String field) {
    return '请填写$field。';
  }

  @override
  String get errResourceNotThisSource => '资源不属于此媒体源。';

  @override
  String get errOutsideAuthorizedFolder => '文件超出已授权文件夹。';

  @override
  String get errOutsideSmbShare => '路径超出配置的 SMB 共享。';

  @override
  String get errSmbListShares => '无法读取共享列表，请在“高级”中填写共享文件夹路径后重试。';

  @override
  String get errSmbPlay => '无法播放该 SMB 文件。';

  @override
  String get errAttachmentNotFound => '附件不存在';

  @override
  String get errInvalidFileName => '文件名无效。';

  @override
  String get errUnknownWriteShare => '无法确定要写入的共享。';

  @override
  String get errOpenPlayXFolderBlocked => '共享中已有同名文件，无法创建 OpenPlayX 文件夹。';

  @override
  String get errTooManySameName => '同名文件过多，请先整理 OpenPlayX 文件夹。';

  @override
  String get errTempNameConflict => '临时文件名冲突，请重试。';

  @override
  String get errUploadIncomplete => '上传不完整，已丢弃临时文件。';

  @override
  String get errSmbWrite => '写入 SMB 失败，请确认账号对该共享有写权限。';

  @override
  String get errAttachmentTypeOrLimit => '不支持的附件类型或读取上限';

  @override
  String get errSourceMissing => '媒体源不存在或配置不兼容。';

  @override
  String get errSourceKindChange => '编辑时不能更改源类型。';

  @override
  String get errTokenRequired => '请填写访问令牌。';

  @override
  String get srcStatusDisabled => '已禁用';

  @override
  String get srcStatusReady => '已就绪';

  @override
  String get srcStatusFailed => '连接失败';

  @override
  String get srcStatusInitialized => '等待测试连接';

  @override
  String get srcStatusSaved => '已保存 · 尚未验证';

  @override
  String get errArtworkCacheLimit => '不支持的图片缓存上限。';

  @override
  String get errExtensions => '文件后缀只能包含字母、数字、- 和 +，最多 256 个。';

  @override
  String get errSourceDisabled => '媒体源已禁用，配置仍保留。';

  @override
  String get errPluginDisabled => '此插件已停用，实例配置仍保留。';

  @override
  String get errTokenExpired => '令牌已到期，请更新凭据。';

  @override
  String get errReselectLocalFolder => '请重新选择本地文件夹以恢复授权。';

  @override
  String get errCredentialsUnavailable => '凭据不可用，请重新登录或更新凭据。';

  @override
  String get errInstanceChanged => '实例配置已改变，请重试。';

  @override
  String get errRequestTimedOut => '请求已超时。';

  @override
  String get errSourceUnreachable => '无法访问媒体源，请检查地址、权限和凭据。';

  @override
  String get errSourceBusy => '媒体源繁忙或请求过多，请稍后重试。';

  @override
  String get errCloudQuota => '已达到云盘的下载或访问额度，请过几小时或明天再试。';

  @override
  String get errInvalidPaging => '无效的分页参数。';

  @override
  String get errInvalidSearchPaging => '无效搜索或分页';

  @override
  String get errSearchUnsupported => '此来源不支持搜索';

  @override
  String get errMetadataUnsupported => '此来源不支持影视信息查询';

  @override
  String get errAttachmentsUnsupported => '此来源不支持附件读取';

  @override
  String get errWriteUnsupported => '此来源不支持写入。';

  @override
  String get errWriteTimeout => '写入超时，服务器上可能残留以 .openplayx- 开头的临时文件。';

  @override
  String get errSourceProxyMissing => '当前空间中没有此远程服务，请检查服务状态并在“设置 → 远程访问”刷新。';

  @override
  String get errReloadBeforeTest => '请重新加载配置后测试。';

  @override
  String get errTestTimeout => '连接测试超时。';

  @override
  String get errTestFailed => '连接测试失败，请检查地址、权限和凭据。';

  @override
  String get errManualScanDisabled => '此来源未启用手动文件扫描。';

  @override
  String get errScanLimit => '扫描上限须为 1–5000。';

  @override
  String get errScanPageLimit => '扫描达到 1000 次目录分页上限，请缩小访问范围。';

  @override
  String get errScanConfigChanged => '扫描时媒体源设置有变动，请重新扫描。';

  @override
  String get errTooManyQueued => '此来源排队请求过多，请稍后重试。';

  @override
  String get credNotRequired => '无需账号凭据';

  @override
  String get credMissing => '缺少凭据';

  @override
  String get credConfigured => '凭据已保存 · 尚未验证';

  @override
  String get credExpiring => '令牌将在 7 天内到期';

  @override
  String get credExpired => '令牌已到期';

  @override
  String get credRejected => '认证失败 · 请更新凭据';

  @override
  String get credVerified => '连接已验证';

  @override
  String get errConfigDbTooNew => '本地配置数据库版本较新，请升级应用。';

  @override
  String get errConfigVersionKept => '配置版本不兼容，原数据已保留。';

  @override
  String get errInstanceMetaMismatch => '实例配置与元数据不一致。';

  @override
  String get errInstanceQuarantined => '实例配置不兼容或损坏，已隔离且保留原数据。';

  @override
  String get errInstanceNoOverwrite => '不能覆盖版本不兼容的实例配置。';

  @override
  String get errConfigChangedElsewhereEdit => '配置已被其他窗口修改，请重新加载后编辑。';

  @override
  String get errConfigChangedDelete => '配置已更新，请重新加载后删除。';

  @override
  String get errDefaultInstanceChanged => '默认来源设置已更新，请重新加载。';

  @override
  String get errSettingsChangedElsewhere => '设置已被其他窗口修改，请重新加载。';

  @override
  String get pickerVideoAudio => '视频和音频';

  @override
  String get pickerAllFiles => '所有文件';

  @override
  String get errSeriesIdentityConflict => '剧集或季的身份存在冲突';

  @override
  String get errInfoChangedReload => '信息已更改，请重新加载后操作';

  @override
  String get errWorkIdConflict => '作品 ID 冲突，需要人工确认';

  @override
  String get errInvalidFieldValue => '字段值无效';

  @override
  String get errPosterNotThisWork => '海报不属于当前作品';

  @override
  String get errRemoteConfigVersion => '远程访问配置版本不兼容或包含未知字段。';

  @override
  String get errRemoteOutboundCredential => '请同时提供 outbound 配置和对应的凭据。';

  @override
  String get errRemoteUuidPlacement => 'UUID 只能保存在 credential 中。';

  @override
  String get errRemoteCredentialInvalid => '远程凭据无效。';

  @override
  String get errRemoteProxiesInvalid =>
      'proxies 的 name 不能为空或重复，remotePort 须为有效端口。';

  @override
  String get errRemotePolicyUnsupported => '远程连接策略超出支持范围。';

  @override
  String get errRemoteLanNeedsHttps => '局域网自动访问需要 HTTPS 端点和配对确认的证书 SHA-256。';

  @override
  String get errRemoteUnknownField => '未知远程访问字段。';

  @override
  String get errRemoteChooseProxy => '请选择远程访问使用的 proxy。';

  @override
  String get errRemoteEndpoint => '远程访问需要有效的 HTTP(S) 或 SMB 服务端点。';

  @override
  String get errRemoteProxyRef => '请检查代理名称、remotePort 和凭据引用。';

  @override
  String get errRemoteProxyHost => '代理主机或配置长度无效。';

  @override
  String get errRemoteTlsName => '代理 TLS 服务名称无效。';

  @override
  String get errRemoteNeedsVless => '配对需要开启证书校验的 VLESS TLS/REALITY 出站。';

  @override
  String get errRemoteCaPrivateKey => 'CA 配置不能包含私钥。';

  @override
  String get errRemoteRealityPublic => 'REALITY 客户端只保存公开参数。';

  @override
  String get errRemoteAuthHeader => '传输认证头不能写入公开线路配置。';

  @override
  String get errRemoteTlsField => '不支持的 TLS 配置字段。';

  @override
  String get errRemoteConfigTooLarge => '配置过大。';

  @override
  String get errRemoteInvalidJson => 'JSON 格式无效。请粘贴 Relay 导出的完整 App 配置。';

  @override
  String get errRemoteAppConfigShape =>
      'App 配置须为只含“outbound”（对象）和“proxies”（数组）的 JSON 对象。';

  @override
  String get errRemoteProxyShape =>
      'proxies 每项须只含“name”（字符串）和“remotePort”（端口）。';

  @override
  String get errRemoteProxiesEmpty => 'proxies 不能为空，name 不能重复。';

  @override
  String get errRemoteOutsideEndpoint => '请求超出已授权的服务端点。';

  @override
  String get errRemoteRedirectElsewhere =>
      '远程访问时无法播放此文件：服务器把它转到了其他网站。请连接家中网络后播放。';

  @override
  String get errRemoteCertMismatch => '服务证书与已配对身份不匹配。';

  @override
  String get errRemoteOutsidePaired => '连接超出已配对服务。';

  @override
  String get errRemoteLanUnreachable => '局域网服务不可达或身份验证失败。';

  @override
  String get errRemoteCellularBlocked => '当前设置禁止蜂窝网络远程访问，或无法确认当前网络。';

  @override
  String get errRemoteCellularUnknown => '无法确认蜂窝网络状态，已阻止远程连接。';

  @override
  String get errRemoteNoCore => '此构建缺少远程连接内核，请安装包含 sing-box 的构建。';

  @override
  String get errRemoteNativeConfigTooLarge => '远程连接配置过大。';

  @override
  String get errRemoteCoreStart => '远程内核启动失败，请检查线路配置。';

  @override
  String get rtDisabled => '已停用';

  @override
  String get rtUnchecked => '未检测';

  @override
  String get rtStarting => '启动中';

  @override
  String get rtBlocked => '需处理';

  @override
  String get rtError => '出错';

  @override
  String get rtDraining => '收尾中';

  @override
  String get healthLastOk => '上次连接成功';

  @override
  String get healthLocal => '本机';

  @override
  String get plgDraining => '已阻止新调用，正在等待播放或任务结束';

  @override
  String plgDependencyBlocked(String name) {
    return '依赖的「$name」已停用或不可用';
  }

  @override
  String get plgNoInstanceAdded => '尚未添加连接';

  @override
  String get plgAllInstancesDisabled => '所有连接均已停用';

  @override
  String get plgInstanceFailing => '有连接失败';

  @override
  String get plgSomeInstancesBlocked => '部分连接需处理';

  @override
  String get plgNfoInstance => '邻近文件规则';

  @override
  String get plgNoTmdb => '此构建未接入 TMDB 设置';

  @override
  String get plgTmdbInstance => 'TMDB 配置';

  @override
  String get plgTmdbNoToken => '未配置访问令牌';

  @override
  String get plgNoFfmpeg => '当前平台或构建未包含 FFmpeg 媒体处理';

  @override
  String get plgFfmpegInstance => '设备内处理';

  @override
  String get plgModelNotConfigured => '未配置模型或密钥';

  @override
  String get plgNoSources => '此构建未接入媒体源';

  @override
  String get plgNoAsr => '此构建未接入语音识别';

  @override
  String plgModelDetail(String model) {
    return '模型 $model';
  }

  @override
  String get plgLocalAsrUnavailable => '本地识别引擎不可用';

  @override
  String get errTmdbTokenRequired => '请配置 TMDB 读取访问令牌';

  @override
  String get errQueryCancelled => '查询已取消';

  @override
  String get errTmdbResponseTooLarge => 'TMDB 响应过大';

  @override
  String get errTmdbAuth => 'TMDB 认证失败，请更新令牌';

  @override
  String get errTmdbNotFound => 'TMDB 对象不存在';

  @override
  String get errTmdbRateLimited => 'TMDB 请求过多，请稍后重试。';

  @override
  String get errTmdbUnavailable => 'TMDB 暂时不可用';

  @override
  String get errTmdbRequestFailed => 'TMDB 请求失败';

  @override
  String get errTmdbInvalidResponse => 'TMDB 响应格式无效';

  @override
  String get errTmdbUnreachable => '无法连接 TMDB，请检查网络';

  @override
  String get errTmdbNoAttachments => 'TMDB 不读取来源附件';

  @override
  String get errTmdbInvalidIds => 'TMDB ID 或季集编号无效';

  @override
  String get errIdentifySeriesFirst => '请先识别剧集，再选择季集';

  @override
  String get errTmdbRefRequired => '详情需要 TMDB 引用';

  @override
  String get errTmdbInvalidIdentity => 'TMDB 对象身份或标题无效';

  @override
  String get errBangumiResponseTooLarge => 'Bangumi 响应过大';

  @override
  String get errBangumiAuth => 'Bangumi 访问受限';

  @override
  String get errBangumiNotFound => 'Bangumi 条目不存在';

  @override
  String get errBangumiRateLimited => 'Bangumi 请求过多，请稍后重试。';

  @override
  String get errBangumiUnavailable => 'Bangumi 暂时不可用';

  @override
  String get errBangumiRequestFailed => 'Bangumi 请求失败';

  @override
  String get errBangumiInvalidResponse => 'Bangumi 响应格式无效';

  @override
  String get errBangumiUnreachable => '无法连接 Bangumi，请检查网络';

  @override
  String get errBangumiNoAttachments => 'Bangumi 不读取来源附件';

  @override
  String get errBangumiInvalidIds => 'Bangumi ID 或季集编号无效';

  @override
  String get errBangumiRefRequired => '详情需要 Bangumi 引用';

  @override
  String get errBangumiInvalidIdentity => 'Bangumi 条目身份或标题无效';

  @override
  String get errNfoRefRequired => 'NFO 详情需要附件引用';

  @override
  String get errNfoParse => 'NFO 解析失败';

  @override
  String get errNfoTooLarge => 'NFO 超过 1 MiB';

  @override
  String get errNfoDtd => 'NFO 不允许 DTD 或实体声明';

  @override
  String get errNfoTooManyNodes => 'NFO 节点过多';

  @override
  String get errNfoTooDeep => 'NFO 嵌套过深';

  @override
  String get errNfoType => '不支持的 NFO 对象类型';

  @override
  String get errNfoFieldTooLong => 'NFO 字段过长';

  @override
  String get errInvalidMetadataQuery => '无效的元数据查询参数';

  @override
  String get errMetadataQueryUnsupported => '此元数据实例不支持该查询';

  @override
  String get errMediaKindUnsupported => '不支持此媒体类型的影视信息';

  @override
  String get errBackgroundIdentify => '后台识别失败';

  @override
  String get errQueryStale => '查询已过期或已取消';

  @override
  String get errTmdbConfigChanged => 'TMDB 配置已改变';

  @override
  String get errRequeryCandidates => '请重新查询候选';

  @override
  String get errChooseEpisodeFirst => '请先选择具体季集';

  @override
  String get errCandidateNotThisQuery => '候选不属于此查询';

  @override
  String get errDetailIdentityMismatch => '详情身份不匹配';

  @override
  String get errReloadCandidates => '请重新加载候选';

  @override
  String get errInvalidLocalCandidate => '无效的本地候选';

  @override
  String get errChooseSeriesFirst => '请先选择剧集';

  @override
  String get errConfirmMatchFirst => '请先确认匹配';

  @override
  String get errCatalogTooLarge => '目录过大，请缩小元数据范围';

  @override
  String get errCursorStuck => '分页游标未前进';

  @override
  String get errEpisodeSeasonMissing => '单集所属季不存在';

  @override
  String get errSourceConfigChanged => '来源配置已改变';

  @override
  String get errInvalidYear => '年份无效';

  @override
  String get catSourceBrowse => '浏览目录';

  @override
  String get catSourceBrowseDesc => '列出该来源的文件夹与文件';

  @override
  String get catSourceResolve => '播放';

  @override
  String get catSourceResolveDesc => '把选中的资源交给播放器；严格绑定资源所属实例';

  @override
  String get catSourceAttachments => '读取附件';

  @override
  String get catSourceAttachmentsDesc => '读取 NFO、外部字幕等小文件（有大小上限）';

  @override
  String get catSearchMedia => '搜索媒体';

  @override
  String get catSearchMediaDesc => '在服务端搜索影片与剧集';

  @override
  String get catMetadataLookup => '影视信息';

  @override
  String get catMetadataLookupDesc => '读取媒体服务器整理好的影视信息';

  @override
  String get catSourceWrite => '写入新文件';

  @override
  String get catSourceWriteDesc =>
      '把 App 截取的片段和外部下载的文件保存到来源内的文件夹；不覆盖已有文件，每次需确认';

  @override
  String get catSummaryLocal => '本机或已挂载的文件夹';

  @override
  String get catSummarySmb => 'Windows 共享、NAS 的 SMB 共享目录';

  @override
  String get catSummaryWebdav => 'WebDAV 网盘或 NAS 目录';

  @override
  String get catSummaryFtp => 'FTP 服务器目录';

  @override
  String get catSummarySftp => '通过 SSH 访问的服务器目录';

  @override
  String get catSummaryS3 => 'S3 兼容对象存储桶';

  @override
  String get catSummaryPlex => 'Plex 媒体服务器';

  @override
  String get catSummaryJellyfin => 'Jellyfin 媒体服务器';

  @override
  String get catSummaryEmby => 'Emby 媒体服务器';

  @override
  String get catSummaryDlna => '局域网 DLNA 媒体服务器';

  @override
  String get catDataLocal => '只读取你授权的文件夹。';

  @override
  String get catDataRemote =>
      'App 在本机连接你配置的服务器；文件名和目录名会出现在 AI 对话中（仅当允许 AI 使用时）。';

  @override
  String get catNfoName => 'NFO 元数据';

  @override
  String get catNfoSummary => '读取和视频一起存放的 .nfo 文件';

  @override
  String get catNfoToggle => '可在「已获取的影视资料」中清除已导入的资料。自动查找暂时没有单独开关。';

  @override
  String get catNfoCap => '本地元数据';

  @override
  String get catNfoCapDesc => '用同一文件夹里的 NFO 文件匹配影片资料';

  @override
  String get catTmdbSummary => '从 The Movie Database 查询影片与剧集信息';

  @override
  String get catTmdbToggle => '移除访问令牌即可停用 TMDB。自动查找暂时没有单独开关。';

  @override
  String get catTmdbData => '查询时向 TMDB 发送解析出的片名与年份，不发送文件内容。';

  @override
  String get catTmdbCap => '查询元数据';

  @override
  String get catTmdbCapDesc => '搜索、匹配影片与剧集信息；写入由 App 完成';

  @override
  String get catFfmpegName => 'FFmpeg 媒体处理';

  @override
  String get catFfmpegSummary => '截图、探测、转码与音频提取';

  @override
  String get catFfmpegData => '在本机处理媒体，产物保存在应用目录。';

  @override
  String get catProbe => '探测';

  @override
  String get catProbeDesc => '读取时长、编码与音轨';

  @override
  String get catTranscode => '转码';

  @override
  String get catTranscodeDesc => '按预设转码为新文件';

  @override
  String get dvHdr10LossWarning =>
      '此产物仅保留 HDR10 基础层，已移除 Dolby Vision 元数据和增强层；FEL 的额外画面信息会丢失。';

  @override
  String get catDetectSkips => '识别片头片尾';

  @override
  String get catDetectSkipsDesc => '在本机对比同季音频并修正跳过区间';

  @override
  String get skipIntro => '跳过片头';

  @override
  String get skipOutro => '跳过片尾';

  @override
  String get skipAdjust => '调整跳过区间';

  @override
  String get skipStartHere => '起点设为当前位置';

  @override
  String get skipEndHere => '终点设为当前位置';

  @override
  String get skipDismiss => '本次播放隐藏';

  @override
  String get catExtractSubtitle => '提取字幕';

  @override
  String get catExtractSubtitleDesc => '导出内嵌文字或图形字幕轨';

  @override
  String get catExtractAudio => '提取音频';

  @override
  String get catExtractAudioDesc => '导出音轨用于识别或保存';

  @override
  String get catSnapshot => '截图';

  @override
  String get catSnapshotDesc => '截取指定时间的画面';

  @override
  String get catAsrName => '语音识别';

  @override
  String get catAsrSummary => '为视频生成原语言字幕与转录';

  @override
  String get catAsrCapDesc => '生成原语言字幕/转录；不包含翻译';

  @override
  String get catLlmName => '对话模型';

  @override
  String get catLlmSummary => '为 AI 助手提供大语言模型';

  @override
  String get catLlmToggle => '在“AI 对话与语音输入”中配置或清除模型；不会生成可递归调用自身的推理工具。';

  @override
  String get catLlmData => '对话内容、页面摘要与工具结果会发送给所配置的模型服务，可能产生费用。';

  @override
  String get catLlmCap => '对话推理';

  @override
  String get catLlmCapDesc => '为 AI 助手生成回复与工具调用';

  @override
  String get catCategorySource => '媒体源';

  @override
  String get catCategoryMetadata => '元数据';

  @override
  String get catCategoryMediaProcessing => '媒体处理';

  @override
  String get catCategorySpeech => '字幕识别';

  @override
  String get catLocationNetwork => '网络存储';

  @override
  String get catLocationSelfHosted => '自建服务';

  @override
  String get catLocationCloudApi => '云 API';

  @override
  String get webSearchPresetName => '联网搜索';

  @override
  String get webSearchCloudHint =>
      '使用 OpenPlayX 提供的联网搜索，无需填写 API Key，使用量受平台额度限制。';

  @override
  String get errAssistantConfig =>
      '请填写有效的 HTTPS API 基址（本机服务可用 http，例如 http://localhost:11434/v1）、模型和输出上限（128–16384）';

  @override
  String get errExtRootAddress => '请输入服务根地址，例如 https://bt.example.com';

  @override
  String get errExtHttpsRequired => '公网地址必须使用 HTTPS；HTTP 仅允许局域网或本机地址';

  @override
  String get errExtTokenRequired => '请填写访问令牌';

  @override
  String get errExtTimeout => '连接超时';

  @override
  String get errExtUnreachable => '无法连接到这个地址';

  @override
  String get errExtConnectorKeyMissing =>
      '本机没有访问令牌。请在这里填写，或允许此 Connector 同步密码。';

  @override
  String get errExtTls => 'TLS 证书校验失败';

  @override
  String get errExtTooLarge => '服务返回的数据过大';

  @override
  String errExtRejected(String reason) {
    return '服务拒绝了请求：$reason';
  }

  @override
  String errExtError(String code) {
    return '服务返回错误（$code）';
  }

  @override
  String get errExtTokenInvalid => '访问令牌无效';

  @override
  String get errExtNoMcp => '这个地址没有提供 MCP 入口';

  @override
  String get errArtworkCancelled => '图片加载已取消';

  @override
  String get errArtworkQuota => '图片缓存额度不足';

  @override
  String get errArtworkUnauthorized => '图片地址未经授权';

  @override
  String get errArtworkTypeSize => '图片类型或大小无效';

  @override
  String get errArtworkEmptyOrLarge => '图片为空或过大';

  @override
  String get errArtworkContentType => '不支持的图片内容类型';

  @override
  String get errArtworkDecodeSize => '图片解码尺寸过大';

  @override
  String get errArtworkWait => '请等待图片加载完成';

  @override
  String get errLibraryClosing => '媒体库正在关闭';

  @override
  String get errNameRequired => '请输入名称';

  @override
  String get errSeasonCycle => '来源返回了循环季集关系';

  @override
  String get errInvalidPagingShort => '无效分页';

  @override
  String get errTitleRequired => '请输入标题';

  @override
  String get errScanRunning => '正在扫描。';

  @override
  String get errFileSourceMissing => '文件源不存在';

  @override
  String get errFileSourceDisabled => '文件源已停用';

  @override
  String get errSourceScanDisabled => '来源未启用扫描';

  @override
  String get errScanTooLarge => '扫描范围过大，请缩小范围';

  @override
  String get errScanBindingChanged => '连接或文件源有变动，请重新扫描。';

  @override
  String get errSourceIdentityMismatch => '来源身份不匹配';

  @override
  String get errSourceCursorStuck => '来源分页游标未前进';

  @override
  String get errScanIncomplete => '扫描未完成，请检查来源后重试';

  @override
  String get aiToolContextGet => '读取当前页面';

  @override
  String get aiToolSourceList => '列出媒体源';

  @override
  String get aiToolSourceBrowse => '浏览文件夹';

  @override
  String get aiToolLibraryQuery => '查询媒体库';

  @override
  String get aiToolMediaGet => '查看媒体详情';

  @override
  String get aiToolNfoRead => '读取 NFO 元数据';

  @override
  String get aiToolSearchMedia => '搜索媒体';

  @override
  String get aiToolProgressQuery => '查看观看进度';

  @override
  String get aiToolPlaybackGet => '读取播放状态';

  @override
  String get aiToolPlaybackOpen => '打开播放';

  @override
  String get aiToolPlaybackPause => '暂停';

  @override
  String get aiToolPlaybackResume => '继续播放';

  @override
  String get aiToolPlaybackStop => '停止播放';

  @override
  String get aiToolPlaybackSeek => '跳转';

  @override
  String get aiToolPlaybackSetSpeed => '设置倍速';

  @override
  String get aiToolPlaybackSetVolume => '设置音量';

  @override
  String get aiToolPlaybackSetSubtitle => '设置字幕';

  @override
  String get aiToolMediaProcessingCapabilities => '查询媒体处理能力';

  @override
  String get aiToolMediaProbe => '分析媒体';

  @override
  String get aiToolMediaTranscode => '转码 / 截取片段';

  @override
  String get aiToolMediaExtractAudio => '提取音频';

  @override
  String get aiToolMediaSnapshot => '截图';

  @override
  String get aiToolMediaSaveToSource => '存回媒体源';

  @override
  String get aiToolTaskGet => '查询处理任务';

  @override
  String get aiToolTaskList => '列出处理任务';

  @override
  String get aiToolTaskCancel => '取消处理任务';

  @override
  String get aiToolTaskRetry => '重试处理任务';

  @override
  String get aiToolSpeechRecognitionStatus => '查询语音识别状态';

  @override
  String get aiToolSubtitleGenerate => '识别字幕';

  @override
  String get aiToolTranscriptGenerate => '生成转录';

  @override
  String get aiToolSubtitleTaskGet => '查询字幕任务';

  @override
  String get aiToolSubtitleTaskCancel => '取消字幕任务';

  @override
  String get aiToolSubtitleSave => '保存字幕';

  @override
  String get aiToolPluginStatus => '查看插件状态';

  @override
  String get aiToolMcpTavilyWebSearch => '联网搜索';

  @override
  String get aiToolWebFetch => '读取网页';

  @override
  String get aiArgQuery => '关键词';

  @override
  String get aiArgUrl => '网址';

  @override
  String get aiArgRange => '范围';

  @override
  String get aiArgEnd => '结尾';

  @override
  String get aiArgWholeMedia => '整部';

  @override
  String get aiArgTime => '时间';

  @override
  String get aiArgPosition => '位置';

  @override
  String get aiArgPreset => '预设';

  @override
  String get aiArgLanguage => '语言';

  @override
  String get aiArgFormat => '格式';

  @override
  String get aiArgSpeed => '倍速';

  @override
  String get aiArgVolume => '音量';

  @override
  String get aiArgSwitch => '开关';

  @override
  String get aiArgOff => '关闭';

  @override
  String get aiArgWait => '等待';

  @override
  String get aiToolInput => '输入';

  @override
  String get aiToolOutput => '输出';

  @override
  String get aiActivityThinking => '正在思考';

  @override
  String get aiActivityAnswering => '正在回复';

  @override
  String get aiActivityRunningDefault => '运行中';

  @override
  String get aiReasoningStreaming => '思考中…';

  @override
  String get aiReasoningDone => '已思考';

  @override
  String get aiReasoningUnderSecond => '思考了不到 1 秒';

  @override
  String get aiStillRunning => '任务仍在后台运行。';

  @override
  String get aiStatusQueued => '排队中';

  @override
  String get aiStatusPreparing => '准备中';

  @override
  String get aiStatusRunning => '处理中';

  @override
  String get aiStatusCancelling => '取消中';

  @override
  String get aiStatusSucceeded => '已完成';

  @override
  String get aiStatusFailed => '失败';

  @override
  String get aiStatusCancelled => '已取消';

  @override
  String get aiStatusInterrupted => '已中断';

  @override
  String get aiStageExtracting => '提取音频';

  @override
  String get aiStageUploading => '上传';

  @override
  String get aiStageQueued => '排队';

  @override
  String get aiStageTranscribing => '识别';

  @override
  String get aiStageFormatting => '整理字幕';

  @override
  String aiArgWaitValue(String seconds) {
    return '最多等 ${seconds}s';
  }

  @override
  String aiStepPreparing(String name) {
    return '准备调用 $name…';
  }

  @override
  String aiStepRunning(String name) {
    return '正在执行 $name…';
  }

  @override
  String aiStepWaiting(String name) {
    return '允许执行 $name？';
  }

  @override
  String aiStepFailed(String name) {
    return '$name 失败';
  }

  @override
  String aiStepCancelled(String name) {
    return '已取消 $name';
  }

  @override
  String aiShowAll(int count) {
    return '显示全部（$count 个字符）';
  }

  @override
  String aiActivityPreparingTool(String name) {
    return '准备调用：$name';
  }

  @override
  String aiActivityTool(String name) {
    return '正在执行：$name';
  }

  @override
  String aiActivityConfirm(String name) {
    return '等待你确认：$name';
  }

  @override
  String aiStepNumber(int step) {
    return '第 $step 步';
  }

  @override
  String aiReasoningSeconds(int seconds) {
    return '思考了 $seconds 秒';
  }

  @override
  String aiReasoningMinutes(int minutes) {
    return '思考了 $minutes 分钟';
  }

  @override
  String get cloudJianguoyun => '坚果云';

  @override
  String get cloud123 => '123 云盘';

  @override
  String get cloudJianguoyunHelp => '使用账号和第三方应用密码，可调整默认 WebDAV 目录。';

  @override
  String get cloud123Help => '先确认 123 账号具备 WebDAV 权益，填写官方后台提供的地址和凭据；可用性取决于套餐。';

  @override
  String get cloudPreset => 'WebDAV 预设';

  @override
  String get cloudCustom => '自定义 WebDAV';

  @override
  String get catSummaryCloudDrive => '浏览和播放云盘文件。';

  @override
  String get cloudSignIn => '使用浏览器登录';

  @override
  String get cloudSignInHelp =>
      '仅读取文件，请在下方选择根目录。断开 OneDrive 后，还需到微软账号权限页面解除应用授权。';

  @override
  String get cloudNotConfigured => '此构建尚未配置云盘登录，需由发布者配置 OAuth 应用。';

  @override
  String get cloudSignInFailed => '云盘授权失败，请重试。';

  @override
  String get cloudUnsupportedOnTv =>
      '这台电视不支持登录此云盘。请在手机或电脑上使用它，或在电视上改用 WebDAV、SMB 来源。';

  @override
  String get cloudNoBrowser =>
      '这台设备没有可用的浏览器，无法登录云盘。请安装浏览器后重试，或改用 WebDAV、SMB 来源。';

  @override
  String cloudDeviceCodeHint(String url) {
    return '用手机扫描二维码或打开 $url，输入以下代码并登录。';
  }

  @override
  String get cloudCallbackInvalid => '无法验证授权回调。';

  @override
  String get cloudBrowserDone => '已收到登录结果，可以关闭此页面并返回 OpenPlayX。';

  @override
  String get cloudSignInTimedOut => '登录超时，请重试。';

  @override
  String get cloudPortInUse => '登录所需的端口被其他程序占用，请关闭该程序后重试。';

  @override
  String get cloudRoot => '已选根目录';

  @override
  String get cloudRootHelp => '打开文件夹即可选为根目录，仅浏览和扫描此目录下的文件。';

  @override
  String get cloudReauthorize => '授权已过期或撤销，请重新登录。';

  @override
  String get cloudPersonalOnly => '目前仅支持个人 OneDrive 账号。';

  @override
  String get cloudDisconnect => '断开账号';

  @override
  String get cloudDisconnectHelp =>
      '移除这个来源及其影视库记录，并清除本机的登录状态；正在播放的内容会停止，云盘里的文件不受影响。还需在微软或 Dropbox 账号权限页面移除此应用，以解除平台授权。';

  @override
  String get plSwitchToLandscape => '切换到横屏';

  @override
  String get plSwitchToPortrait => '切换到竖屏';

  @override
  String get followSystemOrientation => '横竖屏跟随系统';

  @override
  String get aiUsePlatform => '使用平台默认服务';

  @override
  String get aiUsePlatformHint => '无需填写 API 地址、模型或密钥。';

  @override
  String get aiPlatformService => '平台服务';

  @override
  String get aiPlatformPrivacy =>
      '对话内容与工具上下文将发送至 OpenPlayX 云端，无需自行配置密钥，使用量受平台配额与限流约束。';

  @override
  String get aiCustomService => '使用自己的 AI 服务';

  @override
  String get aiCustomServiceHint =>
      '对话内容与工具上下文直接发送至你配置的接口地址，费用与配额由所选服务商承担（本机模型仅占用本机资源），密钥仅存于本机。';

  @override
  String get detailVideoFile => '视频文件';

  @override
  String get detailNoCatalogInfo => '暂无影片资料，可直接播放视频。';

  @override
  String get detailPlaybackProgress => '播放进度';

  @override
  String get detailFiles => '视频文件';

  @override
  String get voiceSettings => '语音转写';

  @override
  String get voiceSettingsHint => '停止录音后上传：点停止可编辑文字，点发送则直接发送。';

  @override
  String get voiceSettingsError => '请在设置中检查转写地址、模型和 API Key，密钥须成功保存到本机安全存储。';

  @override
  String get voiceStart => '开始语音输入';

  @override
  String get voiceStop => '停止并转写';

  @override
  String get voiceSend => '转写并发送';

  @override
  String get voiceRecording => '正在录音…点击停止进行转写，或取消以丢弃录音。';

  @override
  String get voiceTranscribing => '正在转写…';

  @override
  String get voicePreparing => '正在准备麦克风…';

  @override
  String get voiceUnsupported => '当前平台或设备不支持语音录入。';

  @override
  String get voiceRecorderMissing =>
      '语音输入需要 parecord 命令，请安装 pulseaudio-utils 软件包后重试。';

  @override
  String get voicePermission => '麦克风权限被拒绝，请在系统设置中允许访问麦克风后重试。';

  @override
  String get voiceEmpty => '未识别到语音，请重试。';

  @override
  String get voiceTooLarge => '录音过大，请缩短录音后重试。';

  @override
  String get voiceRecordingError => '录音失败，请检查麦克风后重试。';

  @override
  String get voiceTranscriptionError => '转写失败，请检查网络和语音转写设置后重试。';

  @override
  String get sourceCategoryMediaServer => '媒体服务器';

  @override
  String get sourceCategoryCloud => '云存储';

  @override
  String get sourceCategoryLocal => '本地存储';

  @override
  String get sourcePickerHelp => '选择来源和媒体文件夹。扫描仅建立索引、不会下载原文件，发现的视频会陆续出现在首页。';

  @override
  String get sourceChooseMediaFolder => '选择媒体文件夹';

  @override
  String get sourceAddFolderToLibrary => '将文件夹加入媒体库';

  @override
  String get sourceConnect => '连接';

  @override
  String get homeAddSourceHelp => '添加媒体源，视频会陆续出现在这里。';

  @override
  String get addVideo => '添加视频';

  @override
  String get addAndShowHome => '添加并显示到首页';

  @override
  String get homeScanScope => '视频文件夹或媒体库';

  @override
  String get homeScanScopeHelp => '这里和子文件夹里的视频会出现在首页。需要时，下一步再选共享文件夹、存储桶或媒体库。';

  @override
  String get homeSavedConnections => '已保存的连接';

  @override
  String get homeBindingFailed => '连接已保存，尚未加入首页。请在此重试，或从“添加视频”选择已保存的连接。';

  @override
  String homeFindingVideos(int count) {
    return '正在查找视频 · 已发现 $count 个';
  }

  @override
  String get homeScanInterrupted => '扫描中断，已发现的视频仍可播放。';

  @override
  String get homeNoVideos => '该范围暂未发现视频。';

  @override
  String get homeAdjustScope => '选择其他文件夹';

  @override
  String get remotePlatformTitle => '平台默认';

  @override
  String get remotePlatformHint => '登录后自动加载平台 Relay 节点和已授权服务。';

  @override
  String get remotePlatformLogin => '登录平台账号';

  @override
  String get remotePlatformGoogle => '使用 Google 账号登录';

  @override
  String get remotePlatformApple => '通过 Apple 登录';

  @override
  String get remotePlatformSocialEmailRequired =>
      '请允许访问邮箱后重试。用 Apple 登录时，可以选择共享或隐藏邮箱。';

  @override
  String get remotePlatformSocialFailed => '登录未完成，请重试。';

  @override
  String get remotePlatformSocialUnavailable => '该登录方式暂不可用。';

  @override
  String get remotePlatformLogout => '退出平台账号';

  @override
  String get remotePlatformRestore => '恢复平台默认';

  @override
  String get remotePlatformActive => '正在使用平台配置';

  @override
  String get remoteCustomActive => '正在使用自建配置';

  @override
  String get remotePlatformEmail => '账号邮箱';

  @override
  String get remotePlatformAutomatic => '由 Connector 自动选择';

  @override
  String get remotePlatformNode => 'Relay 节点';

  @override
  String get remotePlatformEmpty => '暂无可用的 Relay 节点。请等管理员启用后再刷新。';

  @override
  String get remotePlatformNoServices => '此设备还没有访问任何服务的权限。';

  @override
  String get remotePlatformExpired => '请刷新以获取最新的配置。目前仍使用上次的配置。';

  @override
  String remotePlatformRequestFailed(String code) {
    return '平台请求失败：$code';
  }

  @override
  String get remotePlatformNodeUnavailable => '等待 Connector 返回 Relay 节点';

  @override
  String get remoteNodeTest => '测试节点';

  @override
  String get remoteNodeTestHint =>
      '只测试本机能否通过 TCP/TLS 连到 Relay 节点，家中服务需另行检查。App 使用 Connector 选定的节点。';

  @override
  String get remoteNodeUnreachable => '连接失败';

  @override
  String remoteNodeLatency(int ms) {
    return '$ms 毫秒';
  }

  @override
  String get remotePlatformNotLoaded => '未能加载平台配置。请刷新重试。';

  @override
  String get remotePlatformRegister => '注册平台账号';

  @override
  String get remotePlatformRegisterHint => '输入邮箱。我们会发送 6 位验证码，供你完成注册。';

  @override
  String get remotePlatformSendRegistration => '发送验证码';

  @override
  String get remotePlatformRegistrationSent => '如果该邮箱可注册，验证码已发送，请检查收件箱及垃圾邮件。';

  @override
  String remotePlatformCodeSentTo(String email) {
    return '输入发送到 $email 的 6 位验证码并设置密码。验证码 30 分钟内有效。';
  }

  @override
  String get remotePlatformCode => '验证码';

  @override
  String get remotePlatformNewPassword => '密码（至少 12 位）';

  @override
  String get remotePlatformConfirmPassword => '确认密码';

  @override
  String get remotePlatformCompleteRegistration => '完成注册';

  @override
  String get remotePlatformResendCode => '重新发送验证码';

  @override
  String remotePlatformResendCodeIn(int seconds) {
    return '$seconds 秒后可重新发送';
  }

  @override
  String get remotePlatformChangeEmail => '更换邮箱';

  @override
  String get remotePlatformInvalidCode => '验证码不正确。';

  @override
  String get remotePlatformCodeExpired => '验证码已过期或错误次数过多，请重新发送。';

  @override
  String get remotePlatformPasswordTooShort => '密码至少需要 12 位。';

  @override
  String get remotePlatformPasswordMismatch => '两次输入的密码不一致。';

  @override
  String get remotePlatformRegistered => '注册成功，请使用新密码登录。';

  @override
  String get remotePlatformInvalidEmail => '请输入有效的邮箱地址。';

  @override
  String get remotePlatformRegistrationFailed => '无法完成注册，请重试。';

  @override
  String get remoteTabCloud => '云端';

  @override
  String get remoteTabLocal => '本地导入';

  @override
  String get remoteModeActive => '生效中';

  @override
  String get remoteModeInactive => '未生效';

  @override
  String get remoteCloudInactiveHint => '远程访问正在使用本地配置。启用云端配置即可切换。';

  @override
  String get remoteLocalInactiveHint => '远程访问正在使用云端配置。启用本地配置即可切换。';

  @override
  String get remoteLocalEmptyHint => '导入 Relay 导出的配置，远程访问会立即切换到本地配置。';

  @override
  String get remoteEnableCloud => '启用云端配置';

  @override
  String get remoteEnableLocal => '启用本地导入配置';

  @override
  String get remoteEnableCloudConfirmTitle => '切换到云端配置？';

  @override
  String get remoteEnableCloudConfirmMessage => '本地配置会保留在此设备上，可随时切换回来。';

  @override
  String get remoteEnableLocalConfirmTitle => '切换到本地导入配置？';

  @override
  String get remoteEnableLocalConfirmMessage => '云端账号会保持登录，可随时切换回来。';

  @override
  String get remoteImportReplaceCloudTitle => '导入并切换？';

  @override
  String get remoteImportReplaceCloudMessage => '远程访问会立即使用导入的配置。可在「云端」标签页切换回来。';

  @override
  String get remoteClearActiveMessage => '从本设备移除本地导入配置及凭据，远程访问将切换为云端配置。';

  @override
  String get remoteSwitched => '已切换。';

  @override
  String get remoteSwitch => '切换';

  @override
  String get tmdbCloudHint => '由 OpenPlayX 代理查询 TMDB，无需配置。仅发送片名、年份、ID 和语言。';

  @override
  String get tmdbLocalHint => '用自己的 API Key 直连 TMDB。密钥仅保存在本机。';

  @override
  String get voiceCloudHint => '录音经 OpenPlayX 发送至 OpenAI 转写，无需密钥。';

  @override
  String get voiceConnectionOk => '连接成功，转写服务已接受测试音频。';

  @override
  String get voiceConnectionTimeout => '连接测试超时，请检查服务地址和网络后重试。';

  @override
  String get voiceConnectionTestHint => '发送 1 秒静音测试，不使用麦克风或保存修改。';

  @override
  String get llmModelSettings => '对话模型（LLM）';

  @override
  String get whisperModelSettings => 'Whisper 模型';

  @override
  String get assistantAdvancedSettings => '高级设置';

  @override
  String get settingsPlayer => '播放器';

  @override
  String get settingsSubtitles => '字幕';

  @override
  String get connectorSources => '来自 Connector';

  @override
  String get connectorSourceDiscovered => '已自动发现，登录后选择目录。';

  @override
  String get connectorSourceLogin => '登录并连接';

  @override
  String get connectorSourceSetup => '连接服务';

  @override
  String get connectorSourceManaged => '服务配置由 Connector 管理，登录和目录保存在此设备。';

  @override
  String get connectorSourceHide => '在本设备隐藏';

  @override
  String get connectorSourceHideHelp =>
      '仅从此列表隐藏。登录和目录会保留，首页已有内容仍可使用；如需停止使用，请停用连接。';

  @override
  String get connectorSourcesHidden => '已隐藏来源';

  @override
  String get connectorSourceRestore => '恢复显示';

  @override
  String get connectorSourceNoneHidden => '没有已隐藏的来源';

  @override
  String get connectorSourceDisabled => '服务已停用';

  @override
  String get connectorSourceRemoved => '服务已移除';

  @override
  String get connectorSourceSync => '同步来源';

  @override
  String get connectorSourceSyncFailed => '暂时无法同步，已保留上次成功的来源列表。';

  @override
  String get connectorSourceConnectionSettings => '连接设置';

  @override
  String get connectorSourceLoginHelp => '填写媒体服务的账号；服务支持访客访问时，用户名和密码均可留空。';

  @override
  String get connectorSourceRemoteOnlyHelp => '此服务通过远程连接访问，不提供局域网切换。';

  @override
  String get connectorSourcePending => '待连接';

  @override
  String get connectorSourceLan => '局域网连接';

  @override
  String get connectorSourceRemote => '远程连接';

  @override
  String get connectorSourceLoginDiscover => '登录并发现来源';

  @override
  String get connectorSourceDetails => '服务详情';

  @override
  String get connectorSourceAccount => '需要验证账号访问权限';

  @override
  String get connectorSourceProtocolChanged => '服务类型已更改，请重新设置连接。';

  @override
  String get connectorSourceNotReady => 'Connector 还没有提供可用的连接线路。';

  @override
  String get connectorSourceClearLocal => '清除本机配置';

  @override
  String get connectorSourceClearLocalHelp =>
      '清除本机的登录信息和文件夹设置，并隐藏此来源。Connector 仍会共享此服务。恢复显示后可重新设置。';

  @override
  String get asrPlatform => '内置云端识别';

  @override
  String get asrPlatformHint => '无需配置，即可使用。音频会上传至云端。';

  @override
  String get asrLocal => '本地模型';

  @override
  String get asrLocalHint => '请先下载模型。音频留在本机。';

  @override
  String get asrCustom => '自定义 API';

  @override
  String get asrCustomHint => '连接你自己的语音识别服务，支持兼容 OpenAI 的接口。';

  @override
  String get asrProtocol => 'API 协议';

  @override
  String get asrGenerateWhole => '生成整部字幕';

  @override
  String asrChunkProgress(String done, String total) {
    return '已完成 $done / $total 个片段，重试可接着处理。';
  }

  @override
  String get asrBusyRetry => '服务正忙，重试可接着处理。';

  @override
  String get asrPlatformUnavailable => '在线识别已达使用上限，请稍后重试或换个服务。';

  @override
  String get plPictureInPicture => '画中画';

  @override
  String get plExitPictureInPicture => '退出画中画';

  @override
  String get plPictureInPictureFailed => '无法开启画中画，请重试。';

  @override
  String get alignTitle => '字幕智能对齐';

  @override
  String get alignAuto => '参考字幕对齐';

  @override
  String get alignManual => '手动偏移';

  @override
  String get alignHistory => '对齐记录';

  @override
  String get alignIntro => '请选择已对上这个视频、对白语言相同的 SRT 字幕。对齐在本机完成。';

  @override
  String get alignSource => '当前字幕';

  @override
  String get alignReference => '选择参考字幕 SRT';

  @override
  String get alignStart => '开始对齐';

  @override
  String get alignReading => '正在读取字幕文件…';

  @override
  String get alignMatching => '正在比对白和字幕时间…';

  @override
  String get alignResult => '对齐完成，可以预览';

  @override
  String get alignReview => '需要检查对齐结果';

  @override
  String get alignReviewHelp => '未调整字幕。请检查参考字幕的版本和语言，或手动调延迟。';

  @override
  String get alignApply => '使用对齐后的字幕';

  @override
  String get alignPreview => '在播放器中预览';

  @override
  String get alignOriginal => '恢复原始字幕';

  @override
  String get alignApplied => '已应用对齐字幕';

  @override
  String get alignPreviewing => '正在预览对齐字幕';

  @override
  String get alignRetained => '原字幕已保留，可以切换回来。';

  @override
  String get alignCoverage => '匹配对白覆盖率';

  @override
  String get alignError => '独立锚点误差 P95';

  @override
  String get alignScale => '时间轴缩放';

  @override
  String get alignOffset => '时间轴偏移';

  @override
  String get alignInvalid => '对齐后的异常字幕';

  @override
  String get alignEvidence => '指标表示与参考字幕的一致程度，不是正确概率。当前支持固定偏移和线性校正。';

  @override
  String get alignChooseFiles => '请先选择本地 SRT 字幕和另一份参考 SRT。';

  @override
  String get alignInsufficient => '能匹配的不同对白太少，请换一份语言和版本相同的参考字幕。';

  @override
  String get alignReadFailed =>
      '无法读取或处理字幕。请使用有效的 UTF-8 SRT，每个文件最多 4 MB、12,000 条。';

  @override
  String get alignApplyFailed => '切换字幕失败，请检查选中的字幕后重试。';

  @override
  String get alignSourceChanged => '当前字幕已切换，请恢复原字幕或重新对齐。';

  @override
  String get alignDelayHelp => '正值让字幕晚一点出现，负值让字幕早一点出现。字幕文件不变。';

  @override
  String get alignHistoryEmpty => '本次播放尚未应用对齐结果。';

  @override
  String get alignHistorySession => '记录仅限本次播放。生成的字幕副本保留在应用存储中。';

  @override
  String get alignCollapse => '收起并继续观看';

  @override
  String get alignPreviewAnchor => '跳到检查字幕的时间点';

  @override
  String get alignReset => '重置延迟';

  @override
  String get alignReferenceSaved => '使用已保存的语音识别字幕';

  @override
  String get alignTvNoReference => '还没有可用的参考字幕。请先在“在线字幕”中下载一份匹配的 SRT，或使用手动偏移。';

  @override
  String get alignNoSource => '请选择外部或已保存的 SRT 字幕。此处暂不支持内嵌和图片字幕。';

  @override
  String get webPlaybackTitle => 'Web 播放服务';

  @override
  String get webPlaybackDescription => '在同一局域网内，用浏览器观看共享媒体。';

  @override
  String get webPlaybackEnabled => '启用 Web 播放服务';

  @override
  String get webPlaybackInterface => '局域网接口';

  @override
  String get webPlaybackNoNetwork => '没找到本机的 IPv4 地址，请连接局域网后重试。';

  @override
  String get webPlaybackAddress => '浏览器访问地址';

  @override
  String get webPlaybackPreview => '打开浏览器';

  @override
  String get webPlaybackPairing => '连接新设备';

  @override
  String get webPlaybackCode => '配对码';

  @override
  String get webPlaybackCodeHelp => '在另一台设备打开上方地址，输入配对码。有效期 5 分钟。';

  @override
  String get webPlaybackRefreshCode => '换一个配对码';

  @override
  String get webPlaybackExpired => '配对码已过期，请换一个。';

  @override
  String get webPlaybackShare => '共享文件夹';

  @override
  String get webPlaybackShareHelp => '只共享已启用且勾选的文件夹。取消共享会停止对应的播放。';

  @override
  String get webPlaybackNoScopes => '把文件夹加入媒体库，扫描后即可共享。';

  @override
  String get webPlaybackSessions => '正在观看';

  @override
  String get webPlaybackNoSessions => '还没有设备在观看。';

  @override
  String get webPlaybackEndSession => '结束远端播放';

  @override
  String get webPlaybackDirect => '原画直出';

  @override
  String get webPlaybackKeepOpen => '请保持 App 运行。各浏览器支持的格式不同。';

  @override
  String get webPlaybackHttpNotice => '请在可信局域网使用，HTTP 传输未加密。关闭服务会断开所有设备。';

  @override
  String get webPlaybackFailed => 'Web 播放服务设置失败，请检查网络和 8090 端口是否可用。';

  @override
  String get webPlaybackCopied => '地址已复制';

  @override
  String get webPlaybackStopped => '服务已关闭';

  @override
  String get tvViewDetails => '影片详情';

  @override
  String get tvSeekHint => '左右预览 · 确认定位 · 返回取消';

  @override
  String get tvPreciseHint => '按上键精细定位';

  @override
  String get syncTitle => '共享空间';

  @override
  String get syncDescription => '同步偏好、资源身份与观看记录。凭据和目录授权保留在本机。';

  @override
  String get syncEnable => '启用空间同步';

  @override
  String get syncDisable => '暂停同步';

  @override
  String get syncNow => '立即同步';

  @override
  String get syncEnabled => '空间同步已启用';

  @override
  String get syncDisabled => '空间同步未启用';

  @override
  String get syncCoverageTitle => '同步内容';

  @override
  String get syncCoverageEntry => '同步哪些内容';

  @override
  String get syncCoverageEntryHint => '按来源类型查看连接、密码、媒体目录和观看记录是否同步。';

  @override
  String get syncCoverageIntro => '开始同步后，空间按下表处理本机的媒体源。其他设备加入空间后会自动获得这些来源。';

  @override
  String get syncCoverageSource => '来源';

  @override
  String get syncCoverageConnection => '连接';

  @override
  String get syncCoverageSecret => '密码';

  @override
  String get syncCoverageLibrary => '媒体与观看记录';

  @override
  String get syncCoverageNetwork => 'SMB、WebDAV、FTP、SFTP、S3';

  @override
  String get syncCoverageMediaServers => 'Jellyfin、Emby、Plex';

  @override
  String get syncCoverageCloudDrives => 'OneDrive、Dropbox、Google Drive';

  @override
  String get syncCoverageLocal => '本地文件夹、DLNA';

  @override
  String get syncCoverageAuto => '自动加入';

  @override
  String get syncCoverageEncrypted => '加密同步';

  @override
  String get syncCoverageSynced => '同步';

  @override
  String get syncCoverageAccountFolder => '账号与目录';

  @override
  String get syncCoverageSignInEach => '各自登录';

  @override
  String get syncCoverageStaysLocal => '留在本机';

  @override
  String get syncCoverageNotSynced => '不同步';

  @override
  String get syncCoverageNoteSecrets =>
      '密码和媒体服务器令牌用空间密钥加密后同步，服务器看不到明文。云盘的登录令牌会轮换，每台设备需自行登录同一账号。';

  @override
  String get syncCoverageNoteWebdav => 'WebDAV 包含坚果云、123 云盘。';

  @override
  String get syncCoverageNoteHistory => '现有本机观看记录不会自动导入。';

  @override
  String get syncCoverageNoteJoin => '加入已有空间时，本机原有的来源不会带入空间，退出空间后恢复。';

  @override
  String get syncCoverageNoteDelete => '在某台设备上删除已同步的连接，只会从这台设备移除。';

  @override
  String get syncCoverageAccept => '同意并继续';

  @override
  String syncCatalogProgress(int done, int total) {
    return '正在上传媒体目录：$done / $total';
  }

  @override
  String syncFailure(String code) {
    return '同步未完成（$code），缓存数据已保留。';
  }

  @override
  String get syncMemberPaused => '空间套餐已到期或已变更，你的同步已暂停，请联系空间管理员。';

  @override
  String get syncSources => '共享来源';

  @override
  String get syncResources => '资源与观看记录';

  @override
  String get syncHistory => '观看记录';

  @override
  String get syncHistoryNotSynced => '此影片尚未加入同步，暂时无法查看共享观看记录。请在设置中检查来源和同步状态。';

  @override
  String get syncHistoryEmpty => '暂无观看记录。';

  @override
  String get syncRestore => '恢复到这里';

  @override
  String get syncRestoreConfirm => '将当前点保留为历史，并从所选位置开启新会话？';

  @override
  String get syncConflict => '另一设备修改了数据';

  @override
  String get syncConflictDescription => '你的提案已保留，请查看最新状态后选择保留哪次修改。';

  @override
  String get syncKeepMine => '保留我的修改';

  @override
  String get syncKeepCloud => '采用云端状态';

  @override
  String get syncCandidates => '离线续播候选';

  @override
  String get syncEmpty => '暂无共享记录。';

  @override
  String get syncOnlyEpisode => '字幕选择：仅本集／资源';

  @override
  String get syncWholeSeries => '字幕选择：整部剧';

  @override
  String get syncReplace => '确认内容已替换';

  @override
  String get syncReplaceConfirm => '为新内容登记新的资源身份？原观看记录将保留在旧资源上。';

  @override
  String get syncLegacyDatabase => '此旧版媒体库需要显式迁移。数据已保留，请先备份后转换。';

  @override
  String get syncPublicTemplate => '共享源模板与扫描规则';

  @override
  String get syncScanRoots => '相对扫描目录（每行一个）';

  @override
  String get syncScanExclusions => '相对排除目录（每行一个）';

  @override
  String get syncMediaOverrides => '共享选图与人工元数据';

  @override
  String get syncHidden => '在此账号隐藏';

  @override
  String get syncTitleOverride => '显示标题';

  @override
  String get syncOverviewOverride => '简介';

  @override
  String get syncArtworkKey => 'TMDB 海报路径（可选）';

  @override
  String get syncDiscardCandidate => '保留云端当前点与本机历史';

  @override
  String get syncStateWatched => '标记已看';

  @override
  String get syncStateUnwatched => '标记未看';

  @override
  String get syncStateClear => '清除当前进度';

  @override
  String get syncDevice => '设备';

  @override
  String get syncEvent => '事件';

  @override
  String get syncCurrent => '当前续播点';

  @override
  String get syncRuleSaveFailed => '共享字幕规则未保存，本次播放仍使用本机选择。';

  @override
  String get syncRevoke => '撤销同步访问';

  @override
  String get syncRevokeConfirm => '撤销此设备的同步访问？本机缓存会保留。账号登录和 Relay 访问分别管理。';

  @override
  String get syncReactivate => '重新登录并恢复本设备';

  @override
  String get syncDevices => '同步设备';

  @override
  String get syncThisDevice => '本机';

  @override
  String get syncSpaceTitle => '共享空间';

  @override
  String get syncSpaceDescription => '在多台设备上共享媒体和观看记录。';

  @override
  String get syncSpaceCreating => '正在创建空间…';

  @override
  String get syncSpacePreparingDevice => '正在为此设备准备同步和远程访问权限…';

  @override
  String get syncSpaceCreate => '创建共享空间';

  @override
  String get syncSpaceJoin => '新设备加入';

  @override
  String get syncSpaceCreateHint =>
      '创建空间无需邮箱，可选设空间密码。本机将成为管理员，已有媒体源和观看记录会移入新空间。';

  @override
  String get syncSpaceJoinHint =>
      '请在已加入空间的设备上扫码或输入配对码，批准新设备加入。本机原有的媒体源和观看记录会暂时隐藏，退出后恢复。';

  @override
  String get syncSpaceRecover => '恢复空间';

  @override
  String get syncSpaceEmailRegisterAction => '注册';

  @override
  String get syncSpaceEmailLoginAction => '登录';

  @override
  String get syncSpaceRecoverAction => '恢复';

  @override
  String get syncSpaceJoinAction => '加入';

  @override
  String get syncSpaceCreateAction => '创建';

  @override
  String get syncSpaceEmailRegisterHint => '通过邮箱验证码注册，完成后登录。';

  @override
  String get syncSpaceEmailRegister => '注册邮箱账号';

  @override
  String get syncSpaceEmailLoginHint => '已经有邮箱账号时使用。';

  @override
  String get syncSpaceEmailLogin => '邮箱登录';

  @override
  String get syncSpaceEmailFooter => '用邮箱登录。你也可以设置空间密码，在新设备上解锁保存的服务密码。';

  @override
  String get syncSpaceEmailSection => '邮箱账号';

  @override
  String get syncSpaceRecoverHint =>
      '已关联邮箱时，用邮箱登录。否则请输入空间 ID 和空间密码。空间 ID 可在空间设置中查看。';

  @override
  String get syncSpaceJoinByDevice => '用已有设备扫码加入';

  @override
  String get syncSpaceJoinExisting => '加入已有空间';

  @override
  String get syncSpaceRecommended => '不使用邮箱';

  @override
  String get syncSpaceRecoveryKey => '恢复密钥';

  @override
  String get syncSpaceRecoveryKeyFormat => '恢复密钥格式不正确，请输入以 OPX1. 开头的完整密钥。';

  @override
  String get syncSpaceRecoveryKeyInvalid => '恢复密钥无效，请确认使用的是该空间最新的密钥。';

  @override
  String get syncSpaceRecoveryWarning =>
      '请妥善保存这份密钥，持有它即可恢复共享空间。若所有设备与密钥都丢失，将无法找回。';

  @override
  String get syncSpaceNoKey => '本设备未保存恢复密钥，可生成一份替代密钥。';

  @override
  String get syncSpaceCopyKey => '复制密钥';

  @override
  String get syncSpaceSavedKey => '已保存密钥';

  @override
  String get syncSpaceRotateKey => '更换恢复密钥';

  @override
  String get syncSpaceRotateWarning => '旧恢复密钥将立即失效，已配对设备仍可使用。请保存新的密钥。';

  @override
  String get syncSpaceWaiting => '请管理员在已有设备的「共享与同步 → 添加设备」中扫码或输入配对码批准。';

  @override
  String get syncSpaceExpires => '配对码 5 分钟有效，已有设备确认前不会共享数据。';

  @override
  String syncSpaceSafetyCode(String code) {
    return '安全码 $code';
  }

  @override
  String get syncSpaceKeyWaiting =>
      '请在已同步密码的设备打开「共享与同步 → 设备管理 → 添加设备」，扫描此二维码并批准。';

  @override
  String get syncSpaceKeyMissing => '本设备还未同步密码';

  @override
  String get syncSpaceKeyMissingDescription => '输入空间密码以解锁此设备。';

  @override
  String get syncSpaceGetKey => '从已有设备获取';

  @override
  String get syncSpaceApprove => '添加设备';

  @override
  String get syncSpaceVerify => '请核对设备名称与配对码。批准后，这台设备可以访问共享媒体库和远程媒体服务。';

  @override
  String get syncSpaceReject => '拒绝';

  @override
  String get syncSpaceCode => '配对码';

  @override
  String get syncSpaceScan => '扫描新设备二维码';

  @override
  String get syncSpaceCameraFallback => '摄像头不可用或未获授权，请返回后输入配对码。';

  @override
  String get syncSpaceRequestFailed => '请检查网络和输入的密钥或配对码。配对已过期或被拒绝时，请生成新码。';

  @override
  String get syncSpaceRetry => '重新生成配对码';

  @override
  String get syncSpaceLeave => '断开本空间';

  @override
  String get syncSpaceLeaveWarning =>
      '重新加入时，请用关联邮箱登录，或输入空间 ID 和空间密码。断开后，本机将停止同步和远程访问，移除空间的媒体源、观看记录和设置，并恢复加入前的本机内容。';

  @override
  String get syncSpaceLinkAccount => '关联邮箱账号';

  @override
  String get syncSpaceAccountLinked => '已关联邮箱账号';

  @override
  String get syncSpaceAccountDescription => '关联邮箱后可通过邮箱访问此空间。';

  @override
  String get syncSpaceAccountConflict => '该邮箱或空间已有关联，请使用原空间。两个空间的数据不会自动合并。';

  @override
  String get remoteSpaceHint => '远程访问权限由空间自动授予，请在空间设置中管理设备与权限。';

  @override
  String get remoteSpaceJoinHint => '在设置中加入空间，即可自动获得空间媒体服务的远程访问权限。';

  @override
  String get userFeedback => '用户反馈';

  @override
  String get userFeedbackPlaceholder => '发生了什么？你期望的结果是什么？请勿填写密码等敏感信息。';

  @override
  String get userFeedbackName => '姓名（选填）';

  @override
  String get userFeedbackEmail => '邮箱（选填）';

  @override
  String get userFeedbackSubmit => '发送反馈';

  @override
  String get userFeedbackSuccess => '感谢你的反馈！';

  @override
  String get userFeedbackError => '反馈发送失败，请重试。';

  @override
  String get userFeedbackRequired => '请填写问题描述。';

  @override
  String get userFeedbackRequiredLabel => '（必填）';

  @override
  String get userFeedbackUnavailable => '反馈功能暂不可用，请稍后重试。';

  @override
  String get userFeedbackMessage => '问题描述';

  @override
  String get updateCheck => '检查更新';

  @override
  String get updateChecking => '正在检查…';

  @override
  String updateAvailable(String version) {
    return '发现新版本 $version';
  }

  @override
  String get updateViewRelease => '查看更新';

  @override
  String get updateLater => '稍后';

  @override
  String get updateIgnore => '忽略此版本';

  @override
  String get updateCurrent => '当前已是最新可用版本。';

  @override
  String get updateRequiredTitle => '需要更新';

  @override
  String get updateRequiredSync => '更新 OpenPlayX 后才能继续同步空间。';

  @override
  String get updateAppleTvInstructions =>
      '在 Apple TV 上打开 App Store，搜索 OpenPlayX，然后选择「更新」。';

  @override
  String get updateCheckFailed => '检查更新失败，请重试。';

  @override
  String get updateOpenFailed => '无法打开更新页面。';

  @override
  String get connectorBindTitle => '绑定 Connector';

  @override
  String get connectorBindHint => '在 Connector 网页生成配对码，扫码或输入后绑定。';

  @override
  String connectorBindConfirm(String name, String space, String code) {
    return '将“$name”绑定到当前空间？\n\n空间：$space\n配对码：$code\n\n此空间的设备将可以访问该 Connector 发布的媒体服务。';
  }

  @override
  String get connectorBindApprove => '核对并绑定';

  @override
  String get connectorBindScan => '扫描 Connector 二维码';

  @override
  String get connectorBindDone => '已批准绑定，Connector 将自动完成连接。';

  @override
  String get connectorBindInvalid => '请输入有效的 10 位 Connector 配对码，或扫描其二维码。';

  @override
  String get connectorBindExpired => '配对码已过期或已使用，请在 Connector 网页重新生成。';

  @override
  String get connectorBindFailed => '未能绑定 Connector，请检查网络，并确认本设备是空间管理员。';

  @override
  String get connectorBindAdminRequired => '请在空间管理员设备上扫码绑定 Connector。';

  @override
  String get connectorKeyTitle => '授权密码同步';

  @override
  String connectorKeyConfirm(String name) {
    return '允许「$name」同步媒体密码？\n\nApp 会加密空间密钥，只有此 Connector 能解开。它会加密并共享服务密码，方便空间内的设备登录。它也能解密空间里的其他已保存密码。';
  }

  @override
  String get connectorKeyApprove => '授权';

  @override
  String get connectorKeyNeedsScan =>
      '请扫描 Connector 上的二维码，或粘贴该页面复制的配对链接。只输入 10 位配对码无法传递加密密钥。';

  @override
  String get connectorKeyMissing => '请先在本机解锁空间，再试一次。';

  @override
  String get syncCurrentAccountRole => '当前账号角色';

  @override
  String get syncDeviceRoleAdmin => '管理员';

  @override
  String get syncDeviceRoleMember => '家庭成员';

  @override
  String get syncDeviceRoleUnknown => '尚未确认，请同步后查看';

  @override
  String get syncDeviceRolesHint =>
      '一个空间可以有多台管理员设备。管理员可批准设备加入及 Connector 绑定；成员可同步和播放共享媒体。';

  @override
  String get syncSpaceOverview => '空间信息';

  @override
  String get syncSpaceOverviewHint => '此空间关联的全部信息：账号、设备、Connector、媒体服务与共享资源。';

  @override
  String get syncSpaceId => '空间 ID';

  @override
  String get syncSpaceLinkedEmail => '关联邮箱';

  @override
  String get syncSpaceNoEmail => '未关联';

  @override
  String get syncSpaceE2eeKey => '端到端密钥';

  @override
  String get syncSpaceKeyReady => '已建立';

  @override
  String get syncSpaceKeyBackedUp => '已建立 · 可用恢复密钥找回';

  @override
  String get syncSpaceKeyNone => '未建立';

  @override
  String get syncSpaceRecoveryVersion => '恢复密钥版本';

  @override
  String get syncSpaceRoles => '角色';

  @override
  String syncSpaceRoleCounts(int admins, int members) {
    return '管理员 $admins · 成员 $members';
  }

  @override
  String get syncSpaceResourceSummary => '资源';

  @override
  String syncSpaceResourceCounts(int sources, int resources) {
    return '共享来源 $sources · 资源 $resources';
  }

  @override
  String get syncSpaceConnectors => '绑定的 Connector';

  @override
  String get syncSpaceNoConnectors => '此空间尚未绑定 Connector。';

  @override
  String get syncSpaceServices => '媒体服务';

  @override
  String get syncSpaceNoServices => '暂无媒体服务。';

  @override
  String get syncSpaceStatusEnabled => '已启用';

  @override
  String get syncSpaceStatusDisabled => '已停用';

  @override
  String get syncSpaceDeviceRevoked => '已撤销';

  @override
  String syncSpaceServiceCount(int count) {
    return '$count 个服务';
  }

  @override
  String get syncProgressUploads => '播放进度上传';

  @override
  String get syncProgressQueued => '等待上传';

  @override
  String get syncProgressQueuedHint => '联网后自动上传。';

  @override
  String get syncProgressUnmapped => '等待资源登记';

  @override
  String get syncProgressUnmappedHint => '资源登记后自动加入上传队列。';

  @override
  String get syncProgressUploadsFooter => '仅统计播放进度；媒体目录上传进度见页面顶部。';

  @override
  String get serverEnvironment => '服务器环境';

  @override
  String get serverProduction => '正式服务器';

  @override
  String get serverTest => '测试服务器（api-local）';

  @override
  String get serverEnvironmentDescription => '切换服务器后需重启 App。';

  @override
  String get serverSwitchTitle => '下次启动时切换服务器？';

  @override
  String get serverSwitchDescription =>
      '各服务器使用独立的本地数据和凭据。首次进入测试服务器时为空白状态，切回正式服务器后原有数据仍在，不会删除视频文件。保存后请完全退出所有 App 窗口，再重新打开。';

  @override
  String get serverRestartRequired => '需要重启 App';

  @override
  String get serverRestartDescription =>
      '选择已保存。请完全退出所有 App 窗口，再重新打开。在此之前，App 仍使用当前服务器和数据。';

  @override
  String get syncWatchGroup => '观看组';

  @override
  String get syncWatchGroupDefault => '默认观看组';

  @override
  String get syncWatchGroupIndependent => '独立观看（新观看组）';

  @override
  String get syncWatchGroupName => '观看组名称';

  @override
  String get syncWatchGroupHint => '同组共用观看进度，各组均可观看共享内容。';

  @override
  String get syncWatchGroupChangeHint => '本机会使用新观看组的观看进度。已有进度和正在播放的内容仍记在原观看组。';

  @override
  String get syncScanImage => '从相册识别二维码';

  @override
  String get syncScanImageFailed => '未能识别有效的二维码，请选择未过期的配对截图。';

  @override
  String get spaceManagementTitle => '共享与同步';

  @override
  String get spaceHomeHint => '管理家庭共享内容、观看组和接入设备。';

  @override
  String get spaceFamilyWatching => '家庭观看';

  @override
  String get spaceViewingGroups => '观看组';

  @override
  String get spaceDevicesTitle => '设备管理';

  @override
  String get spaceMediaConnections => '媒体与连接';

  @override
  String get spaceSharedMedia => '共享内容';

  @override
  String get spaceConnections => '远程访问';

  @override
  String get spaceConnectionDetails => 'Relay 连接与诊断';

  @override
  String get spaceSettingsTitle => '空间设置';

  @override
  String get spaceSyncPreferences => '同步详情';

  @override
  String get spaceAccountRecovery => '账号管理';

  @override
  String get spaceThisViewingGroup => '本设备所在观看组';

  @override
  String get spaceSearchResources => '搜索资源名称';

  @override
  String get spaceShowMore => '显示更多';

  @override
  String get subtitleSize => '字幕大小';

  @override
  String get subtitleDefaultLanguage => '默认字幕语言';

  @override
  String get asrOpenAiCompatible => '兼容 OpenAI';

  @override
  String get errSelectSmbShare => '请先选择 SMB 共享文件夹。';

  @override
  String get errConfigureSmbShare => '请配置目标 SMB 共享文件夹。';

  @override
  String get errTargetFolderIsFile => '目标文件夹位置已存在同名文件。';

  @override
  String get errPartialDestinationChanged => '目标文件的已传输部分已更改，请重新传输。';

  @override
  String get errInvalidDestinationName => '目标文件名无效。';

  @override
  String get errWriteFolderRelative => '文件夹必须使用相对于媒体源根目录的路径。';

  @override
  String get errTransferTooLarge => '文件大小超出预期。';

  @override
  String get errTransferIncomplete => '文件传输未完成。';

  @override
  String get errDestinationNotDirectory => '目标路径不是文件夹。';

  @override
  String get errSourceNotWritable => '无法写入目标媒体源。';

  @override
  String get errTransferCancelled => '传输已取消。';

  @override
  String get errTransferSameNameLimit => '同名文件过多。';

  @override
  String get syncEventPause => '已暂停';

  @override
  String get syncEventComplete => '已看完';

  @override
  String get syncEventExit => '已关闭播放器';

  @override
  String get syncEventSeekBefore => '跳转前';

  @override
  String get syncEventProgress => '已保存进度';

  @override
  String get syncEventStart => '开始播放';

  @override
  String get syncEventBackground => '应用进入后台';

  @override
  String get syncEventMarkWatched => '已标记为看过';

  @override
  String get syncEventMarkUnwatched => '已标记为未看';

  @override
  String get syncEventClear => '已清除进度';

  @override
  String get syncEventRestoreBefore => '恢复进度前';

  @override
  String get syncEventRestore => '已恢复进度';

  @override
  String get billingPaymentIssue => '续费付款有问题。请到原订阅平台更新付款方式。';

  @override
  String get billingConfirmed => '空间订阅已更新。';

  @override
  String get billingMemberCount => '空间成员';

  @override
  String get billingRelayTraffic => 'Relay 流量';

  @override
  String billingRelayUsage(String used, String total) {
    return '$used / $total GB';
  }

  @override
  String billingRenewsOn(String date) {
    return '将于 $date 续费';
  }

  @override
  String billingAccessEnds(String date) {
    return '已关闭自动续费，权益保留至 $date。';
  }

  @override
  String get billingContactAdmin => '如需变更套餐，请联系空间管理员。';

  @override
  String get billingRelayContactAdmin => '空间的 Relay 流量已用完。请联系管理员，或等下个账期。';

  @override
  String get billingMemberLimit => '空间成员已达上限。可为这台设备选择现有成员，或查看套餐。';

  @override
  String get billingLocalPlayback => '套餐由空间成员共享，本地播放始终可用。';

  @override
  String get billingFamilyPlans => '家庭套餐';

  @override
  String get billingContinue => '继续';

  @override
  String get billingConfirmPlan => '确认套餐';

  @override
  String billingChannel(String channel) {
    return '付款渠道：$channel';
  }

  @override
  String get billingRenewalTerms => '按月付费并自动续费。请在付款页面确认最终金额和续费日期。';

  @override
  String get billingChangeTerms => '付款前确认实际扣款（含可能的差价）和生效日期。';

  @override
  String get billingCancelTerms => '在原订阅平台关闭自动续费。本期结束前仍可使用付费套餐，到期后按免费套餐额度使用。';

  @override
  String get billingManageTerms => '到原订阅平台管理续费、更新付款方式或查看账单。';

  @override
  String get billingManageOnOtherDevice => '请在手机或电脑上的 OpenPlayX 中管理套餐。';

  @override
  String get billingManageAppleTv => '在 Apple TV 上打开「设置」，进入你的账户，然后选择「订阅」。';

  @override
  String get billingTitle => '订阅';

  @override
  String get billingLoginRequired => '请先在空间设置中登录并关联账号，再购买订阅。';

  @override
  String get billingUnavailable => '暂时无法获取订阅信息，请稍后重试。';

  @override
  String get billingNotConfigured => '订阅购买暂未开放。';

  @override
  String get billingRefresh => '刷新用量';

  @override
  String get billingRestore => '恢复购买';

  @override
  String get billingRestoreDone => '已恢复订阅。';

  @override
  String get billingRestoreNothing => '没有可恢复的购买。';

  @override
  String get billingManage => '管理订阅';

  @override
  String get billingBuy => '订阅';

  @override
  String get billingUsed => '已用流量';

  @override
  String get billingAvailable => '可用流量';

  @override
  String get billingReserved => '会话预留中';

  @override
  String get billingHeld => '待核对流量';

  @override
  String get billingExpiry => '本期到期时间';

  @override
  String billingNextPlan(String plan, String date) {
    return '$date 起改为$plan';
  }

  @override
  String get billingScheduledPlan => '已预约';

  @override
  String get billingMonthly => '每月';

  @override
  String get billingProcessing => '正在等待购买确认…';

  @override
  String get billingOriginalChannel => '请到原订阅平台管理此订阅。';

  @override
  String get billingStoreUnavailable => '此设备暂时无法使用商店订阅，请稍后重试。';

  @override
  String get billingPurchaseFailed => '未能确认购买结果。请刷新或恢复购买后重试。';

  @override
  String get billingPlanFree => '免费版';

  @override
  String get billingPlanFamily6 => '家庭基础版';

  @override
  String get billingPlanFamily12 => '家庭高级版';

  @override
  String get billingPlanRelay30 => 'Relay 轻量版';

  @override
  String get billingPlanRelay100 => 'Relay 标准版';

  @override
  String get billingPlanRelay500 => 'Relay 大流量版';

  @override
  String get billingRestoreBeforeChange => '请先恢复购买，再变更订阅。';

  @override
  String get billingPurchaseInProgress => '已有购买流程进行中，请先完成或稍后重试。';

  @override
  String get billingQuotaExhausted => '空间的 Relay 流量已用完。可升级套餐，或等下个账期。';

  @override
  String get billingIntro => '为家人共享与远程播放，选一个合适的套餐。';

  @override
  String get billingCurrentPlan => '当前套餐';

  @override
  String get billingNoSubscription => '无需订阅';

  @override
  String get billingFreeDescription => '不订阅，也能享用这些基础权益。';

  @override
  String get billingChoosePlan => '选择套餐';

  @override
  String get billingPricePending => '价格待确认';

  @override
  String billingMonthlyTraffic(String amount) {
    return '$amount GB / 月';
  }

  @override
  String billingMembers(int count) {
    return '$count 位家庭成员';
  }

  @override
  String billingSpeed(String amount) {
    return '最高 $amount MB/s';
  }

  @override
  String get usageTitle => '用量';

  @override
  String usageAmount(String amount) {
    return '$amount GB';
  }

  @override
  String usageTotal(String amount) {
    return '本期共 $amount GB';
  }

  @override
  String usageUsed(String amount) {
    return '已用 $amount GB';
  }

  @override
  String get usageExhausted => '已用完';

  @override
  String usageProgress(String used, String total) {
    return '共 $total GB，已用 $used GB。';
  }

  @override
  String usageRenews(String date) {
    return '$date 更新额度';
  }

  @override
  String usageEnds(String date) {
    return '本期至 $date';
  }

  @override
  String get usageViewPlans => '看套餐';

  @override
  String get usageScope => '仅通过官方 Relay 的传输消耗额度。局域网直连和自建 Relay 不消耗这份流量。';

  @override
  String get usageNotEnabled => '流量计量尚未启用，启用后可在这里查看剩余额度。';

  @override
  String get plAudioCdRequired => 'CDA 只是音乐 CD 的音轨索引。请插入原始光盘，从 Windows 光驱打开音轨。';

  @override
  String get plProtectedAudioUnsupported =>
      '此音频已加密，暂不支持受保护的 Audible/AAX 播放。请选择有权使用的未加密音频。';

  @override
  String get tvSettingsDescription => '设置播放、字幕、外观与共享。\n更多选项可在对应页面中调整。';

  @override
  String get videoCacheTitle => '视频缓存';

  @override
  String get videoCacheDescription => '缓存视频索引、最近观看和已预加载的片段，退出或重启 App 后仍保留。';

  @override
  String get videoCacheSize => '缓存上限';

  @override
  String get videoCacheLimitDescription => '缓存达到上限时，自动清除最久未使用的视频缓存。';

  @override
  String get videoCacheUsed => '已缓存';

  @override
  String get videoCacheClear => '清理视频缓存';

  @override
  String get videoCacheClearTitle => '清理视频缓存？';

  @override
  String get videoCacheClearDescription =>
      '清除已缓存的索引和视频片段，不影响原视频文件和观看记录。正在播放的视频缓存也会被清理，可能需要短暂重新缓冲。';

  @override
  String get videoCacheCleared => '视频缓存已清理。';

  @override
  String get videoCacheClearFailed => '清理失败，请重试。';

  @override
  String get videoCacheDisabled => '关闭';

  @override
  String get videoCacheUnavailable => '暂不可用';

  @override
  String get videoCacheAuto => '自动（推荐）';

  @override
  String get videoCacheAutoDescription => '根据设备可用空间动态调整；缓存满时自动清除最久未使用的视频缓存。';

  @override
  String get videoCacheFree => '设备可用空间';

  @override
  String get videoCacheActiveLimit => '当前生效上限';

  @override
  String get videoCacheLowSpace => '设备空间不足，已自动缩小缓存。';

  @override
  String get videoCachePaused => '设备空间不足，已暂停缓存，不影响播放。';

  @override
  String get plInfoDynamicRange => '片源动态范围';

  @override
  String get plInfoVideoOutput => '显示输出';

  @override
  String get plInfoRenderer => '视频渲染器';

  @override
  String aiViewOn(String platform) {
    return '去 $platform 看';
  }

  @override
  String aiViewOnPhone(String platform) {
    return '用手机去 $platform 看';
  }

  @override
  String aiViews(String count) {
    return '$count次观看';
  }

  @override
  String get aiInLibrary => '已在片库';

  @override
  String get aiJustOpened => '刚刚打开过';

  @override
  String get aiDownload => '下载';

  @override
  String aiDownloadFrom(String platform) {
    return '来自 $platform';
  }

  @override
  String get aiDownloadQuality => '画质';

  @override
  String get aiDownloadRecommended => '推荐，适合大多数屏幕';

  @override
  String get aiDownloadSharper => '画面更清晰，文件更大';

  @override
  String get aiDownloadSmall => '文件小';

  @override
  String get aiDownloadSmallest => '文件最小';

  @override
  String get aiDownloadNoRoom => '下载服务放不下';

  @override
  String get aiDownloadSubtitles => '字幕';

  @override
  String get aiDownloadNoSubtitles => '没有';

  @override
  String get aiDownloadSaveTo => '保存到';

  @override
  String aiDownloadInSource(String source) {
    return '来源「$source」';
  }

  @override
  String get aiDownloadServiceDecides => '由下载服务决定';

  @override
  String get aiDownloadAfterwards => '下载完以后';

  @override
  String get aiDownloadPlaysAfterwards => '可以直接播放';

  @override
  String get aiDownloadPlaysIfReachable => '能访问到文件就能播放';

  @override
  String get aiDownloadNote => '下载服务会在它那边下载并保存，不占用这台设备的空间。';

  @override
  String get aiDownloadStart => '让服务下载';

  @override
  String aiDownloadStartSize(String size) {
    return '让服务下载 · 约 $size';
  }

  @override
  String get aiDownloadTv => '让服务下载，在电视上看';

  @override
  String aiDownloadRequest(String title) {
    return '下载《$title》';
  }

  @override
  String aiDownloadRequestQuality(String title, String quality) {
    return '下载《$title》，$quality';
  }

  @override
  String get aiDownloadHandedOver => '好的，已交给下载服务。';

  @override
  String get aiDownloadQueued => '在下载服务那边排队';

  @override
  String get aiDownloadRunning => '下载服务正在下载';

  @override
  String aiDownloadRunningPercent(String percent) {
    return '下载服务正在下载 $percent';
  }

  @override
  String get aiDownloadFinishing => '快好了，正在整理文件';

  @override
  String aiDownloadSince(String time) {
    return '$time 开始';
  }

  @override
  String get aiDownloadKeepsGoing => '下载在下载服务那边进行，关掉 App 也会继续。';

  @override
  String get aiDownloadCancel => '取消下载';

  @override
  String get aiDownloadCannotCancel => '需要时请到下载服务里停止。';

  @override
  String get aiDownloadUnreachable => '暂时连不上下载服务，稍后会自动再试。';

  @override
  String get aiDownloadSearching => '下载完了，正在查找文件';

  @override
  String get aiDownloadReady => '可以播放';

  @override
  String get aiDownloadMissing => '下载完了，还不能播放';

  @override
  String get aiDownloadMissingHelp =>
      '文件保存在下载服务那边，已连接的来源里没有找到它。把存放它的文件夹添加为来源，就能在这里播放。';

  @override
  String get aiDownloadMissingTvHelp =>
      '文件保存在下载服务那边，已连接的来源里没有找到它。在手机或电脑的 OpenPlayX 里，把存放它的文件夹添加为来源。';

  @override
  String get aiDownloadAddSource => '添加来源';

  @override
  String get aiDownloadSearchAgain => '再找一次';

  @override
  String get aiDownloadFailed => '下载失败';

  @override
  String aiDownloadFailedHelp(String platform) {
    return '下载服务没有从 $platform 取到视频，可以稍后再试。';
  }

  @override
  String get aiDownloadNoSpace => '下载服务空间不够';

  @override
  String get aiDownloadNoSpaceHelp => '可以换小一点的画质，或清理它的空间。';

  @override
  String aiDownloadUseQuality(String quality, String size) {
    return '改用 $quality · 约 $size';
  }

  @override
  String get aiDownloadOtherQuality => '换画质';

  @override
  String get aiDownloadCancelled => '已取消';

  @override
  String get aiDownloadCancelledHelp => '下载服务已停止这个任务。';

  @override
  String get aiDownloadInterrupted => '已中断';

  @override
  String get aiDownloadInterruptedHelp => '下载服务重启过，或已移除这个任务，需要重新下载。';

  @override
  String get aiDownloadAgain => '重新下载';

  @override
  String get aiDownloadLive => '下载服务不能下载直播。';

  @override
  String get aiDownloadPlaylist => '这是播放列表，请选择其中一个视频。';

  @override
  String get aiDownloadTooLong => '视频太长，超出了下载服务的限制。';

  @override
  String get aiDownloadTooLarge => '文件太大，超出了下载服务的限制。';

  @override
  String get aiDownloadUnsupported => '下载服务不支持这个视频。';

  @override
  String get aiDownloadBusy => '下载服务的任务已满，等有任务完成后再试。';

  @override
  String get aiDownloadServiceGone => '这个下载服务已不再连接。';

  @override
  String get aiDownloadNoService => '没有可用的下载服务';

  @override
  String get aiDownloadNoServiceHelp => '连接后，可以让它远程下载视频。';

  @override
  String get aiDownloadNoServiceTvHelp =>
      '在手机或电脑的 OpenPlayX 里连接后，可以让它下载，再在电视上看。';

  @override
  String get aiDownloadConnect => '去连接';

  @override
  String get aiDownloadNeedsAuth => '下载服务需要授权';

  @override
  String get aiDownloadNeedsAuthHelp => '授权后再下载一次。';

  @override
  String get aiDownloadAuthorize => '去授权';

  @override
  String get aiDownloadServiceOffline => '连不上下载服务';

  @override
  String get aiDownloadServiceOfflineHelp => '可能已关机，或这台设备不在它的网络里。';

  @override
  String get aiDownloadTasks => '远程下载任务';

  @override
  String get aiDownloadTasksEmpty => '还没有远程下载任务';

  @override
  String get aiDownloadTasksActive => '进行中';

  @override
  String get aiDownloadTasksEnded => '已结束';

  @override
  String get aiResultPages => '资料来源';

  @override
  String get aiResultFiles => '来源里的文件';

  @override
  String get aiResultVideos => '网上的视频';

  @override
  String aiSourceNoAnswer(String source) {
    return '「$source」没有响应，结果可能不全。';
  }

  @override
  String get aiRetrySource => '重试这个来源';

  @override
  String get aiWebQuotaReached => '今天的联网搜索次数已用完，明天可以继续搜索。';

  @override
  String get aiTryAnother => '换个说法试试：';

  @override
  String get aiSuggestWeb => '从网上找几部开源短片';

  @override
  String aiVersionProgress(int position, int duration) {
    return '已看 $position / $duration 分钟';
  }

  @override
  String aiToolCallsSummary(int count) {
    return '工具调用 · $count';
  }

  @override
  String get aiReasoningDetails => '推理过程';

  @override
  String get deviceEnrollmentTitle => '设置本机设备';

  @override
  String deviceEnrollmentCount(int used, int limit) {
    return '设备数量：$used/$limit';
  }

  @override
  String get deviceEnrollmentFull => '设备数量已达上限。请选择一台设备退出登录，并用本机替换。';

  @override
  String get deviceEnrollmentAvailable => '可以直接在本机继续使用，也可以选择替换一台旧设备。';

  @override
  String get deviceEnrollmentReplace => '替换所选设备并继续';

  @override
  String get deviceEnrollmentContinue => '在本机继续使用';

  @override
  String get deviceEnrollmentConfirm => '所选设备将退出登录并失去访问权限。观看记录会保留，本机会接用它的观看组。';

  @override
  String get deviceEnrollmentAuthRequired => '请使用空间管理员账号重新登录后管理设备。';

  @override
  String get deviceEnrollmentRefresh => '刷新设备列表';

  @override
  String get spaceAutomaticSync => '自动同步已开启';

  @override
  String get spaceAutomaticSyncHint => '更改会在后台自动同步。';

  @override
  String get spaceSyncWaiting => '等待同步';

  @override
  String get spaceSyncWorking => '正在同步';

  @override
  String get pairingDeviceHeading => '添加一起观看的设备';

  @override
  String get pairingDevicePrepare => '在新设备选择「加入已有空间」，并保持二维码页面打开。';

  @override
  String get pairingDeviceReview => '扫码后核对设备名称，并选择观看组；确认后，新设备才会加入当前空间。';

  @override
  String get pairingConnectorHeading => '连接你的媒体服务';

  @override
  String get pairingConnectorPrepare =>
      '在 Connector 管理页打开「设置 → 空间绑定 → 生成配对码」，并保持配对码显示。';

  @override
  String get pairingConnectorReview =>
      '扫码后核对 Connector 名称；确认绑定后，当前空间即可访问它发布的媒体服务。';

  @override
  String get pairingPrepare => '先在另一台设备上准备';

  @override
  String get pairingConfirm => '确认前会核对信息';

  @override
  String get pairingManual => '改为输入配对码';

  @override
  String get pairingCodeHint =>
      '输入另一台设备显示的 10 位配对码，也可以粘贴配对链接。配对码有效期以生成端显示为准，过期请重新获取。';

  @override
  String get pairingReview => '下一步：核对信息';

  @override
  String get pairingScanHint => '扫描另一台设备显示的二维码，核对并确认后才会添加。';

  @override
  String get billingPrivacyPolicy => '隐私政策';

  @override
  String get billingTermsOfUse => '使用条款';

  @override
  String get accountDeleteTitle => '删除账号';

  @override
  String get accountDeleteDescription => '永久删除你的账号并在所有设备退出登录。';

  @override
  String get accountDeleteConfirmBody =>
      '你的 OpenPlayX 账号将永久删除，所有设备都会退出登录。如果还有有效订阅，请到原购买渠道单独取消续订。';

  @override
  String get accountDeleteConfirmAction => '确认永久删除';

  @override
  String get accountDeleteSignInAgain => '为保护你的账号，请重新登录这个账号。登录后会立即永久删除。';

  @override
  String get spacePasswordTitle => '空间密码';

  @override
  String get spacePasswordSetup => '设置空间密码';

  @override
  String get spacePasswordUnlock => '解锁空间';

  @override
  String get spacePasswordChange => '修改空间密码';

  @override
  String get spacePasswordHint =>
      '可选设置，至少 12 个字符。新设备输入后可解锁支持同步的服务凭据，空间密码不会发送到服务端。';

  @override
  String get spacePasswordUnlockHint => '输入一次空间密码，即可在本机使用已保存的服务密码。';

  @override
  String get spacePasswordConfirm => '确认空间密码';

  @override
  String get spacePasswordPrevious => '当前空间密码';

  @override
  String get spacePasswordInvalid => '密码不正确，或加密备份已变更，请重试。';

  @override
  String get spacePasswordLength => '请使用至少 12 个字符，且不超过 1,024 字节（UTF-8）。';

  @override
  String get spacePasswordMismatch => '两次输入的密码不一致。';

  @override
  String get spacePasswordForgot => '忘记空间密码';

  @override
  String get spacePasswordReset => '重设空间密码';

  @override
  String get spacePasswordResetWarning =>
      '重设会更换加密密钥，已保存的加密服务凭据需要重新填写；媒体库和观看记录会保留。继续前需要重新登录已关联的邮箱账号。';

  @override
  String get spacePasswordLegacyMissing =>
      '本设备没有现有的加密密钥。请从已有设备获取，或通过关联邮箱重设后重新填写服务凭据。';

  @override
  String get spacePasswordFailed => '请检查网络后重试。如果密码已在其他设备上修改，请重新打开此页面。';

  @override
  String get spacePasswordRemember =>
      '请记住此密码，无需另外保存恢复密钥。如果所有设备都无法解锁，可通过关联邮箱重设，但需要重新填写服务凭据。';

  @override
  String get spacePasswordSpaceId => '空间 ID';

  @override
  String get spacePasswordRecoverHint =>
      '已关联邮箱时，用邮箱登录。否则请输入空间 ID 和空间密码。空间 ID 可在空间设置中查看。';

  @override
  String get spacePasswordLegacyRecovery => '旧版恢复密钥';

  @override
  String get spacePasswordSkip => '暂不设置';

  @override
  String get spacePasswordSkipHint => '新设备需逐个填写服务密码或访问令牌。本机可以记住。';

  @override
  String get extLocalToken => '本机访问令牌';

  @override
  String get extLocalTokenHint => '令牌只保存在本机。使用此服务时无需输入空间密码。';

  @override
  String get spacePasswordAnonymousSkipHint =>
      '未关联邮箱且未设置空间密码时，丢失所有已加入设备后将无法恢复空间。之后可在空间设置中关联邮箱。';

  @override
  String get sourceAuthentication => '身份验证';

  @override
  String get sourceAccountAndPassword => '账号和密码';

  @override
  String sourceReuseSignInTitle(String host) {
    return '用已保存的登录连接 $host？';
  }

  @override
  String get sourceReuseSignInHelp =>
      '地址换成了另一台主机，或连接方式变了。确认它仍是你自己的服务器后，可以直接沿用原来的登录；不确定时请重新输入密码。';

  @override
  String get sourceReuseSignInUse => '沿用原来的登录';

  @override
  String get sourceReuseSignInAgain => '重新输入密码';

  @override
  String get errPasswordForNewAddress => '这个地址没有可沿用的登录，请输入密码后再连接。';

  @override
  String get sourceGuestAccess => '访客访问';

  @override
  String get sourceAddressDnsFailed => '无法解析此主机名。请检查拼写，或改用服务器 IP 地址。';

  @override
  String get sourceAddressProtocolMismatch => '此地址未按所选来源类型响应。请检查地址和端口。';

  @override
  String get sourceSftpFingerprint => 'SSH 主机密钥指纹（可选）';

  @override
  String get sourceSftpFingerprintInvalid => '请输入 OpenSSH 格式的 SHA256 主机密钥指纹。';

  @override
  String get sourceSftpFingerprintMismatch => 'SSH 主机密钥与已配置的指纹不匹配。请核实服务器身份。';

  @override
  String get flowNext => '继续';

  @override
  String get flowDetails => '了解更多';

  @override
  String get flowEmailTitle => '你的邮箱是什么？';

  @override
  String get flowEmailHint => '我们会发送一封验证码邮件。';

  @override
  String get flowCodeTitle => '查看邮箱验证码';

  @override
  String get flowAccountTitle => '设置登录密码';

  @override
  String get flowAccountHint => '至少 12 个字符，用于登录邮箱账号。';

  @override
  String get flowSyncTitle => '要同步服务密码吗？';

  @override
  String get flowSyncHint => '用于在新设备恢复空间并解锁已保存的服务凭据，与邮箱登录密码用途不同。';

  @override
  String get flowEnableSync => '开启密码同步';

  @override
  String get flowNewTitle => '设置一个空间密码';

  @override
  String get flowNewHint => '至少 12 个字符。用于空间恢复与换设备解锁，与邮箱登录密码不同。';

  @override
  String get flowConfirmTitle => '再输入一次';

  @override
  String get flowConfirmHint => '再输入一次刚设置的空间密码。';

  @override
  String get flowUnlockTitle => '解锁已保存的服务密码';

  @override
  String get flowUnlockHint => '这台设备只需解锁一次。';

  @override
  String get flowCurrentTitle => '输入当前空间密码';

  @override
  String get flowCurrentHint => '验证后，再设置新密码。';

  @override
  String get flowResetTitle => '重新开始密码同步？';

  @override
  String get flowResetHint => '服务密码需要重新填写。媒体库和观看记录会保留。';

  @override
  String get flowResetContinue => '继续，验证邮箱账号';

  @override
  String get flowResetVerify => '验证邮箱账号';

  @override
  String get flowResetVerifyHint => '输入邮箱账号的登录密码。';

  @override
  String get flowSpaceIdTitle => '输入空间 ID';

  @override
  String get flowSpaceIdHint => '可在原设备的空间设置中找到。';

  @override
  String get flowPasswordSaved => '密码同步已开启';

  @override
  String get flowPasswordChanged => '空间密码已修改';

  @override
  String get flowPasswordReset => '空间密码已重设';

  @override
  String get flowPasswordUnlocked => '此设备已解锁';

  @override
  String get flowAnonymousWarning =>
      '如果暂不设置密码，请保留一台已加入的设备；未关联邮箱且没有密码时，丢失所有设备后无法找回空间。';

  @override
  String get flowNotNow => '以后再说';

  @override
  String flowStep(int current, int total) {
    return '第 $current 步，共 $total 步';
  }

  @override
  String get flowSyncOff => '未开启密码同步';

  @override
  String get flowSyncOn => '已开启密码同步';

  @override
  String get flowDeviceLocked => '此设备待解锁';

  @override
  String get spaceHomeIdentity => '我的空间';

  @override
  String get spaceHomeDaily => '在设备上使用';

  @override
  String get spaceHomeManage => '管理空间';

  @override
  String get spaceHomeDevicesHint => '查看已加入空间的设备';

  @override
  String get spaceHomeMediaHint => '选择要共享的媒体源，查看共享媒体';

  @override
  String get spaceHomeRemoteHint => '管理家中 Connector、已发布服务和 Relay 用量';

  @override
  String get spaceHomeAccountHint => '管理邮箱和登录';

  @override
  String get spaceRemotePurpose => '在外也能访问家中服务';

  @override
  String get spaceRemoteHint => '先绑定家中的 Connector，再使用它发布的服务。';

  @override
  String get spaceConnectorMeaning => 'Connector 连接家中的服务';

  @override
  String get spaceConnectorMeaningHint => '把家中的 NAS 等服务接入空间。';

  @override
  String get spaceRelayMeaning => 'Relay 提供远程通道';

  @override
  String get spaceRelayMeaningHint => '在 App 和 Connector 之间转发连接，节点自动选择。';

  @override
  String get spaceRemoteEmpty => '还未连接家中设备';

  @override
  String get spaceRemoteEmptyHint => '按下方步骤在家中电脑或 NAS 上安装并绑定 Connector。';

  @override
  String get spaceDiagramPhone => '你的手机';

  @override
  String get spaceDiagramForward => '远程转发';

  @override
  String get spaceDiagramHome => '家中';

  @override
  String get spaceDiagramConnect => '连接服务';

  @override
  String get spaceDiagramServices => '家中服务';

  @override
  String get spaceDiagramAutomatic => 'Relay 节点自动选择，无需手动配置';

  @override
  String get spaceDiagramAccessible =>
      '远程访问路径：手机 App 通过 Relay 连接家中的 Connector，再访问文件或调用下载服务。Relay 节点自动选择。';

  @override
  String get spaceDiagramExamples => '文件 / 影音 / 下载';

  @override
  String get spaceConnectorDownload => '下载并安装 Connector';

  @override
  String get spaceConnectorDownloadStep => '1. 下载并安装 Connector';

  @override
  String get spaceConnectorBindStep => '2. 绑定到此空间';

  @override
  String get spaceConnectorDownloadFailed => '无法打开下载页面，请稍后重试。';

  @override
  String get spaceConnectorAdd => '添加 Connector';

  @override
  String get spaceAddDeviceHint => '扫描新设备上显示的二维码。';

  @override
  String get spaceReviewDevice => '核对加入请求';

  @override
  String get spaceDeviceGroupQuestion => '这台设备使用哪个观看组？';

  @override
  String get spaceDeviceNewGroup => '创建观看组';

  @override
  String get spaceDeviceConfirm => '确认并添加设备';

  @override
  String get spaceDeviceApproved => '已批准，新设备将自动加入。';

  @override
  String get syncSpaceJoining => '已获批准，正在设置这台设备…';

  @override
  String get spacePairingUnavailable => '此请求已失效。请在新设备上获取新的配对码。';

  @override
  String get spacePairingKeyMismatch => '二维码与加入请求不匹配。请在新设备上获取新的配对码。';

  @override
  String get spaceRemoteStatusUnavailable => '无法获取 Connector 状态';

  @override
  String get spaceRemoteNoPublishedServices => '暂无启用的服务';

  @override
  String get spaceRemoteServicesPublished => '家中服务已发布';

  @override
  String get spaceRemotePublishedHint => '可切换到外部网络试用已发布的服务，确认远程访问。';

  @override
  String get spaceRemoteSetupTitle => '设置 Connector';

  @override
  String get spaceRemoteInstallStepHint => '在家中常开的设备上安装并启动 Connector。';

  @override
  String get spaceRemoteBindStepHint => '扫描 Connector 显示的二维码，或输入配对码。';

  @override
  String get spaceRemotePublishStep => '3. 发布服务';

  @override
  String get spaceRemotePublishStepHint => '在 Connector 管理页添加并启用要共享的服务，然后刷新此页。';

  @override
  String get spaceRemoteHowItWorks => '如何使用远程访问';

  @override
  String get spaceRemoteMediaAccess => '媒体访问';

  @override
  String get spaceRemoteMediaAccessHint =>
      '照常从媒体库播放。可直连时优先直连，需要时通过 Relay 访问已发布的媒体源。';

  @override
  String get spaceRemoteServiceAccess => 'API / MCP 服务';

  @override
  String get spaceRemoteServiceAccessHint =>
      '在「设置 → 插件 → MCP 扩展」中查看已发布的 MCP 服务并检查连接。';

  @override
  String get spaceRemoteOtherServices => '其他已发布服务';

  @override
  String get spaceRemoteConnectorStatus => 'Connector 状态';

  @override
  String get spaceRemoteNoRelayReport => '尚无 Relay 连接报告。';

  @override
  String spaceRemoteLastRelayReport(String time) {
    return '最近一次 Relay 报告于 $time';
  }

  @override
  String get diagTitle => '诊断';

  @override
  String get diagHealth => '系统健康';

  @override
  String get diagChecking => '正在检查…';

  @override
  String diagIssues(int count) {
    return '$count 项需要关注';
  }

  @override
  String get diagNoIssues => '已验证项目未发现异常';

  @override
  String get diagNoVerifiedIssues => '暂无已验证的结果';

  @override
  String diagLastChecked(String time) {
    return '最近检查：$time';
  }

  @override
  String diagLastSync(String time) {
    return '最近尝试同步：$time';
  }

  @override
  String get diagPlaybackIssue => '播放与访问';

  @override
  String get diagSources => '媒体源';

  @override
  String get diagSync => '空间同步';

  @override
  String get diagPlayerStorage => '播放器与存储';

  @override
  String get diagExternal => 'AI 与外部服务';

  @override
  String get diagHealthy => '正常';

  @override
  String get diagAttention => '需关注';

  @override
  String get diagUnavailable => '不可用';

  @override
  String get diagUnconfigured => '未配置';

  @override
  String get diagUnknown => '未知';

  @override
  String get diagRecorded => '根据本机可用的最近状态判断。';

  @override
  String get diagUnchecked => '尚未验证当前状态。';

  @override
  String get diagTimeout => '检查超时，可以重试或检查连接设置。';

  @override
  String get diagCheckFailed => '暂时无法确认原因。';

  @override
  String get diagAccessDenied => '访问被拒绝，请检查来源权限或重新授权。';

  @override
  String get diagFileMissing => '找不到要打开的媒体。';

  @override
  String get diagNoRoute => '当前连接路径不可用。';

  @override
  String get diagSyncPending => '本机还有更改等待同步。';

  @override
  String get diagSyncFailed => '最近一次同步报告了异常。';

  @override
  String get diagSpaceKey => '先在本机解锁空间，再同步受保护的数据。';

  @override
  String get diagProfile => 'Relay 配置加载失败或已过期。';

  @override
  String get diagRelayConfigured => '已配置 Relay 路径，尚未验证当前连通性。';

  @override
  String get diagPaymentIssue => '订阅报告了付款问题。';

  @override
  String get diagLowDisk => '设备可用存储空间不足。';

  @override
  String get diagUnknownDisk => '本机支持播放，暂时无法读取可用空间。';

  @override
  String get diagUnsupportedPlayer => '本机没有受支持的播放引擎。';

  @override
  String get diagFolderReachable => '已用当前权限成功读取来源目录。';

  @override
  String diagConfiguredCount(int count) {
    return '已配置 $count 项';
  }

  @override
  String diagPending(int count) {
    return '待同步 $count 项';
  }

  @override
  String diagDisk(String amount) {
    return '本机可用空间：$amount GB';
  }

  @override
  String diagQuota(String amount) {
    return 'Relay 剩余额度：$amount GB';
  }

  @override
  String get diagSourceHint => '支持的直连来源可以检查目录。远程和云端来源使用最近记录的状态。';

  @override
  String get diagCheckFolder => '验证';

  @override
  String get diagRetrySync => '重试同步';

  @override
  String get diagOpenSettings => '打开相关设置';

  @override
  String get diagTechnical => '技术详情';

  @override
  String get diagReport => '报告与反馈';

  @override
  String get diagReportHint => '预览、复制或附带诊断报告。';

  @override
  String get diagReportPreview => '预览报告';

  @override
  String get diagPrivacy => '报告包含检查结果和时间，不含来源名称、路径、地址、凭据和媒体内容。';

  @override
  String get diagEnvironment => '包含应用与系统版本';

  @override
  String get diagSaveReport => '保存 JSON 报告';

  @override
  String get diagExportFailed => '无法导出报告，请重试。';

  @override
  String get diagFeedbackPrivacy =>
      '点击发送后，OpenPlayX 会发送你的留言和选中的报告。请勿在留言里填写私人信息。';

  @override
  String get diagReproSteps => '复现步骤（选填）';

  @override
  String get diagAttach => '附带诊断报告';

  @override
  String diagLastObserved(String time) {
    return '最近一次 Relay 报告：$time';
  }

  @override
  String get diagConnectorReported => 'Connector 曾上报使用的 Relay 节点，尚未验证当前连通性。';

  @override
  String get diagRecheckMedia => '重新检查此媒体';

  @override
  String get diagRetryPlayback => '返回并重试播放';

  @override
  String get diagMediaAccess => '文件访问';

  @override
  String get diagDirectPath => '直连路径';

  @override
  String get diagRelayPath => 'Relay 路径';

  @override
  String get diagDecoder => '解码';

  @override
  String get diagFileReachable => '来源列出了此文件，或设备已打开本地文件。';

  @override
  String get diagDirectReachable => '直连端点已响应，身份与配对记录一致。';

  @override
  String get diagDirectUnavailable => '本机未能验证直连端点。';

  @override
  String get diagRelayEntryReachable => 'Relay 入口已通过 TLS 检查，媒体访问仍待验证。';

  @override
  String get diagRelayEntryUnavailable => '无法连接或验证 Relay 入口。';

  @override
  String get diagConnectorRecent => 'Connector 最近上报了 Relay 节点。';

  @override
  String get diagConnectorStale =>
      '有 Connector 一段时间未上报 Relay 节点。如果播放受影响，请检查服务器。';

  @override
  String get diagSyncConflict => '配置更改发生冲突，请前往空间同步查看并处理。';

  @override
  String get diagCodecUnverified => '需要在播放器中打开此媒体，才能验证编码兼容性。';

  @override
  String get diagCompatibilityTried => '播放器已尝试备用解码引擎。';

  @override
  String get diagProtectedMedia => '此媒体需要音频光盘，或使用了播放器不支持的版权保护。';

  @override
  String get diagExternalVerified => '模型目录或工具列表已确认配置的能力。';

  @override
  String get diagExternalIncompatible => '服务已响应，但模型目录或工具列表与配置不符。';

  @override
  String get diagNetworkUnavailable => '当前连接无法访问来源。';

  @override
  String get diagCodecs => '检测到的编码';

  @override
  String get diagCodecIdentified => '已从文件元数据识别编码，仍需由播放器验证能否解码。';

  @override
  String get remotePlatformForgotPassword => '忘记密码？';

  @override
  String get remotePlatformForgotPasswordHelp =>
      '暂不支持在应用内重置邮箱密码。如已关联 Google 或 Apple 账号，可直接使用第三方登录；如需恢复空间，也可以通过已有设备扫码加入，或使用空间密码或恢复密钥找回。';

  @override
  String get remotePlatformEmailAlreadyRegistered => '该邮箱已注册，你可以直接切换到登录。';

  @override
  String get remotePlatformSwitchToLogin => '去登录';

  @override
  String get syncFailureUnavailable => '暂时无法连接同步服务，请检查网络后重试。本机缓存数据已保留。';

  @override
  String get syncFailureNetwork => '同步时网络连接失败，请检查网络后重试。';

  @override
  String get syncFailureStorageFull =>
      '空间的云端存储已满，暂时无法同步新的改动。改动已保存在本机，有可用容量后会自动同步。';

  @override
  String get syncFailureAuth => '同步登录状态已失效，请重新登录或重新验证此设备。';

  @override
  String get syncContinueLocal => '继续使用本地/缓存媒体';

  @override
  String get spaceNotJoinedStatus => '未加入空间';

  @override
  String get pairingApproveAdminRequired =>
      '仅空间管理员可以添加设备。请在管理员设备上扫码批准，或联系空间管理员操作。';

  @override
  String get pairingScanUnsupportedTv => '电视设备不支持摄像头扫码，请在下方手动输入配对码。';

  @override
  String get pairingScanUnsupportedPlatform => '当前平台不支持摄像头扫码，请在下方手动输入配对码。';

  @override
  String get pairingScanErrorPermission =>
      '未获得相机权限。请在系统设置中允许相机访问，或使用下方「从相册识别二维码」，也可返回手动输入配对码。';

  @override
  String get pairingScanErrorUnsupported =>
      '当前设备或模拟环境没有可用相机。可使用下方「从相册识别二维码」，或返回手动输入配对码。';

  @override
  String get pairingScanBackToManual => '返回手动输入配对码';

  @override
  String get syncCoverageSummaryAutoTitle => '会自动同步';

  @override
  String get syncCoverageSummaryAutoBody =>
      '网络共享与媒体服务器（Jellyfin、Emby、Plex）的连接信息、加密凭据、媒体库与同观看组的观看记录。';

  @override
  String get syncCoverageSummaryReloginTitle => '需在各设备重新登录';

  @override
  String get syncCoverageSummaryReloginBody =>
      '网盘来源会同步账号与目录配置，但登录授权不会同步，需在每台设备单独登录。';

  @override
  String get syncCoverageSummaryLocalTitle => '仅保留在本机';

  @override
  String get syncCoverageSummaryLocalBody => '本机文件夹与本地文件不会上传或同步到其他设备。';

  @override
  String get syncCoverageDetailsTitle => '查看完整同步对照表与说明';

  @override
  String get syncSpaceRolesPending => '待同步确认';

  @override
  String get spaceRemotePlainIntro =>
      '在外面也能访问家中的影片和媒体库。按以下步骤完成后，外出时即可自动连接家中媒体。';

  @override
  String get spaceRemoteStepDone => '已完成';

  @override
  String get spaceRemoteStepPending => '待完成';

  @override
  String get spaceRemoteBindDoneHint => '已绑定到当前空间，如需添加更多设备可再次绑定。';

  @override
  String get removeSource => '移除来源';

  @override
  String removeSourceTitle(String name) {
    return '移除来源「$name」？';
  }

  @override
  String get removeSourceWillClearTitle => '从应用中移除';

  @override
  String get removeSourceWillKeepTitle => '原文件不受影响';

  @override
  String removeSourceClearConnectionItems(int fileSources) {
    String _temp0 = intl.Intl.pluralLogic(
      fileSources,
      locale: localeName,
      other: '连接、登录信息，以及 $fileSources 个文件夹的库记录。',
      zero: '连接与登录信息。',
    );
    return '$_temp0';
  }

  @override
  String removeSourceActiveWorkNote(int playing, int running) {
    return '正在进行的 $playing 项播放和 $running 项任务会正常完成。';
  }

  @override
  String removeSourceClearFileSourceItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 项的库记录与观看进度。',
      zero: '该文件夹的库记录。',
    );
    return '$_temp0';
  }

  @override
  String get removeSourceKeepFilesDetail => '不会删除任何原始视频或文件。';

  @override
  String get sourceCommonSection => '常用来源';

  @override
  String get scopeOverlapTitle => '目录范围存在重叠';

  @override
  String scopeOverlapExact(String name, String path) {
    return '该目录已入库为「$name」（$path）。';
  }

  @override
  String scopeOverlapCoveredBy(String name, String path) {
    return '所选子目录已被已入库的上级目录「$name」（$path）覆盖。';
  }

  @override
  String scopeOverlapCovers(String name, String path) {
    return '所选上级目录包含已入库的子目录「$name」（$path）。';
  }

  @override
  String scopeOverlapMore(int count) {
    return '另有 $count 个重叠目录';
  }

  @override
  String get scopeOverlapReuse => '复用已有目录';

  @override
  String get scopeOverlapAdjust => '调整选择';

  @override
  String get scopeOverlapContinue => '继续导入';

  @override
  String get scanProgressTitle => '正在入库扫描';

  @override
  String get scanProgressDoneTitle => '入库扫描完成';

  @override
  String get scanProgressFailedTitle => '入库扫描失败';

  @override
  String get scanProgressScanningHint => '扫描发现的视频会陆续出现，你可以现在开始浏览或在后台继续。';

  @override
  String get scanProgressDoneEmptyHint => '该目录暂未发现支持的视频文件。';

  @override
  String get scanProgressStartBrowsing => '开始浏览';

  @override
  String get scanProgressContinueInBackground => '后台继续';

  @override
  String get localChangeFolder => '更换文件夹';

  @override
  String get localSelectedFolderLabel => '已选择文件夹';

  @override
  String get localFolderPickCancelled => '已取消选择文件夹，可点击上方按钮重新选择。';

  @override
  String get localFolderPermissionDenied => '未获得文件夹访问权限，请在系统设置中授权后重试。';

  @override
  String get localFolderNoVideos => '该文件夹中暂未发现支持的视频文件，可更换其他文件夹或稍后再放入视频。';

  @override
  String get cloudSignInHelpOneDrive =>
      '仅读取文件，授权后可在下方选择根目录。如需完全断开 OneDrive，还需到微软账号权限页面移除此应用。';

  @override
  String get cloudSignInHelpGoogleDrive =>
      '仅读取 Google Drive 文件，授权后可在下方选择根目录。如需完全撤销授权，还需到 Google 账号权限页面移除此应用。';

  @override
  String get cloudSignInHelpDropbox =>
      '仅读取 Dropbox 文件，授权后可在下方选择根目录。如需完全撤销授权，还需到 Dropbox「已连接的应用」设置中移除此应用。';

  @override
  String get cloudDisconnectHelpOneDrive =>
      '移除这个来源及其影视库记录，并清除本机的登录状态；正在播放的内容会停止，云盘里的文件不受影响。还需在微软账号权限页面移除此应用，以解除平台授权。';

  @override
  String get cloudDisconnectHelpGoogleDrive =>
      '移除这个来源及其影视库记录，并清除本机的登录状态；正在播放的内容会停止，云盘里的文件不受影响。还需在 Google 账号权限页面移除此应用，以解除平台授权。';

  @override
  String get cloudDisconnectHelpDropbox =>
      '移除这个来源及其影视库记录，并清除本机的登录状态；正在播放的内容会停止，云盘里的文件不受影响。还需在 Dropbox「已连接的应用」设置中移除此应用，以解除平台授权。';

  @override
  String get cloudAuthStatusUnauthorized => '未授权';

  @override
  String get cloudAuthStatusAuthorizing => '授权中…';

  @override
  String get cloudAuthStatusAuthorized => '已授权';

  @override
  String get cloudAuthStatusExpired => '授权已过期或已撤销';

  @override
  String get cloudReauthorizeAction => '重新授权';

  @override
  String cloudAuthorizedAccount(String account) {
    return '当前账号：$account';
  }

  @override
  String get cloudFolderSelectPrompt => '授权成功！请在下方选择要浏览的目录，或直接保存以使用全部文件。';

  @override
  String get cloudUseAllFiles => '使用全部文件（根目录）';

  @override
  String get webdavPresetRequiredAccountHelp => '必填，请填写该网盘的 WebDAV 账号。';

  @override
  String get webdavPresetRequiredPasswordHelp => '必填，请填写 WebDAV 应用密码。';

  @override
  String webdavPresetUrlExample(String url) {
    return 'URL 示例：$url';
  }

  @override
  String get webdavPresetCredentialsRequired => '请填写 WebDAV 用户名和密码。';

  @override
  String get s3AccessModeLabel => '访问方式';

  @override
  String get s3ModeCredentials => '凭据访问';

  @override
  String get s3ModePublic => '公开访问';

  @override
  String get s3ModeCredentialsHelp =>
      '需要填写 Access Key ID 与 Secret Access Key 进行请求签名。';

  @override
  String get s3ModePublicHelp => '适用于公开可读的存储桶，无需填写也不会发送访问密钥。';

  @override
  String get s3AccessKeyHelp => '必填，访问密钥 ID，用于标识账号或访问身份。';

  @override
  String get s3SecretKeyHelp => '私有访问密钥，用于请求签名（必填）。';

  @override
  String get s3AccessKeyRequired => '请填写 Access Key ID。';

  @override
  String get s3SecretKeyRequired => '请填写 Secret Access Key。';

  @override
  String get plexSignedInAccount => '已登录 Plex 账号';

  @override
  String get plexConnectDisabledSignIn => '请先登录 Plex 账号并获取服务器列表后，再点击连接。';

  @override
  String get plexConnectDisabledSelectServer => '请在上方选择一台 Plex 服务器后，再点击连接。';

  @override
  String get plUnmute => '取消静音';

  @override
  String get plErrorNetworkTitle => '网络连接中断或超时';

  @override
  String get plErrorNetworkHint => '请检查网络连接或服务器状态后重试。';

  @override
  String get plErrorAuthTitle => '认证已失效或无访问权限';

  @override
  String get plErrorAuthHint => '请重新登录该来源，或检查文件访问权限。';

  @override
  String get plErrorNotFoundTitle => '找不到此文件';

  @override
  String get plErrorNotFoundHint => '文件可能已被移动、重命名或删除，请返回详情切换来源。';

  @override
  String get plErrorFormatTitle => '不支持此格式或编码';

  @override
  String get plErrorFormatHint => '当前播放器无法解码该格式，可尝试切换版本或运行诊断。';

  @override
  String get plErrorFallbackHint => '你可以重试播放、返回详情切换来源，或运行播放诊断。';

  @override
  String get plErrorBackToDetail => '返回详情';

  @override
  String get extVideoSearchEntry => '外部视频搜索';

  @override
  String get extDownloadTasksTitle => '视频下载任务';

  @override
  String get extDownloadTasksEmpty => '暂无视频下载任务';

  @override
  String get extCreateDownloadTask => '创建下载任务';

  @override
  String get extTransferAwaitingPath => '传输已完成，等待可访问路径';

  @override
  String get extTransferPlayNow => '立即播放';

  @override
  String get extTransferAddToLibrary => '加入媒体库';

  @override
  String get extTransferViewDetails => '查看详情';

  @override
  String get extTransferTargetSource => '目标来源';

  @override
  String get extTransferTargetFolder => '保存位置';

  @override
  String extTransferLeftover(String path) {
    return '服务器上留下了没传完的文件：$path';
  }

  @override
  String get aiStageConnecting => '连接中';

  @override
  String get aiStageDownloading => '下载中';

  @override
  String get aiStageWriting => '写入中';

  @override
  String get aiStageComplete => '已完成';

  @override
  String get assistantAdvancedSettingsHint => '对话模型与语音转写分别独立配置，互不影响。';

  @override
  String get advancedModeCloud => '当前：云端服务';

  @override
  String advancedModeCustom(String model) {
    return '当前：自定义 API · $model';
  }

  @override
  String get aiTabCustomApi => '自定义 API';

  @override
  String get aiEnableCustomApi => '启用自定义 API';

  @override
  String get aiSettingsApplied => '已保存并生效。';

  @override
  String get statusBuiltInSupported => '内置支持';

  @override
  String get statusInstanceConfigured => '连接已配置';

  @override
  String get statusNoInstanceConfigured => '未配置连接';

  @override
  String get statusCurrentlyAvailable => '当前可用';

  @override
  String get plgLocalModelNotInstalled => '尚未安装本地模型';

  @override
  String get plgInstallOrConfigure => '安装或配置';

  @override
  String get asrProtocolOpenAiHint =>
      '必填：服务地址、模型。兼容 OpenAI /audio/transcriptions 接口（自建服务可不填令牌）。';

  @override
  String get asrProtocolOpenPlayXHint =>
      '必填：服务地址、模型。使用 OpenPlayX /v1/capabilities 与 /v1/transcription-jobs 接口。';

  @override
  String get asrServiceModelRequired => '请填写模型名称。';

  @override
  String get asrServiceLanguageInvalid => '语言请填写 auto 或 2-3 位语言代码（如 zh、en）。';

  @override
  String get asrServiceTestOk => '连接测试通过，保存后生效。';

  @override
  String get asrServiceTestUnauthorized => '认证失败，请检查访问令牌。';

  @override
  String get asrServiceTestModelMissing => '服务已连接，但未找到所填模型。';

  @override
  String get asrServiceTestUnreachable => '无法连接到服务，请检查地址与网络。';

  @override
  String get asrServiceTestTimeout => '连接超时，请稍后重试。';

  @override
  String get asrServiceTestTlsFailed => 'TLS 证书验证失败。';

  @override
  String get asrServiceTestFailed => '连接测试失败，请检查协议、地址与凭据。';

  @override
  String get asrModeReady => '就绪';

  @override
  String get asrModeNeedDownload => '需下载模型';

  @override
  String get asrModeNeedConfig => '需配置服务';

  @override
  String get pluginSetupSteps => '配置步骤';

  @override
  String get tmdbGoogleSignIn => '1. 用 Google 登录 TMDB';

  @override
  String get tmdbGoogleSignInHint => '在浏览器登录后返回本页。已登录可跳过此步。';

  @override
  String get tmdbRequestToken => '2. 申请并复制令牌';

  @override
  String get tmdbRequestTokenHint =>
      '打开 TMDB 的 API 设置，申请后复制 API Read Access Token。';

  @override
  String get tmdbPasteToken => '3. 粘贴并验证令牌';

  @override
  String get tmdbPasteTokenHint => '粘贴到上方「TMDB 读取访问令牌」输入框，再点击「验证并保存」。';

  @override
  String get tmdbTabCustomToken => '自定义令牌（直连）';

  @override
  String get tmdbEnableCustomToken => '启用自定义令牌';

  @override
  String get followSystemOrientationDescription =>
      '关闭后，开始播放时保持当前屏幕方向而不随设备自动旋转，仍可在播放器内手动切换横竖屏。修改后立即生效（手动切换后本次播放保持手动方向）。';

  @override
  String get videoCacheEmptyHint => '当前无缓存，无需清理。';

  @override
  String videoCacheClearedDetail(String freed, String remaining) {
    return '已释放 $freed，当前剩余 $remaining。';
  }

  @override
  String get subtitleDefaultLanguageDescription =>
      '仅影响字幕自动选择，与 App 界面语言相互独立。「跟随系统」按设备系统语言匹配；若无对应字幕，依次回退到强制字幕或默认字幕，否则关闭字幕。';

  @override
  String get subtitleSizePreviewLabel => '效果预览';

  @override
  String get subtitleSizePreviewSample => '字幕大小实时预览 · Subtitle Preview';

  @override
  String get updateAppTitle => '应用更新';

  @override
  String get updateNotChecked => '点击检查是否有可用更新。';

  @override
  String get userFeedbackContextTitle => '诊断上下文';

  @override
  String get userFeedbackDraftRestored => '已保留未提交草稿，提交成功后将自动清空。';

  @override
  String get diagHealthyWithOthers => '已检查项正常，另有未检查或未配置项。';

  @override
  String get diagNoCheckedItems => '尚无已验证的正常项，存在未检查或未配置项。';

  @override
  String diagCountHealthy(int count) {
    return '正常 $count';
  }

  @override
  String diagCountIssues(int count) {
    return '异常 $count';
  }

  @override
  String diagCountUnknown(int count) {
    return '未检查 $count';
  }

  @override
  String diagCountUnconfigured(int count) {
    return '未配置 $count';
  }

  @override
  String get diagVerifyAllSources => '验证全部来源';

  @override
  String diagVerifyingSourcesProgress(int completed, int total) {
    return '正在验证 $completed/$total…';
  }

  @override
  String get diagExternalServices => '已配置的外部服务';

  @override
  String get remotePlatformLoginOrRegister => '邮箱登录或注册';

  @override
  String get remotePlatformNetworkRetry => '网络连接失败，请检查网络后重试。';

  @override
  String syncSpaceExpiresIn(String remaining) {
    return '配对码将在 $remaining 后过期，已有设备确认前不会共享数据。';
  }

  @override
  String get syncSpaceExpiresFallback => '配对码限时有效，已有设备确认前不会共享数据。';

  @override
  String get welcomeSyncRecoveryTitle => '恢复空间同步';

  @override
  String get welcomeSyncRecoveryAction => '重试同步恢复';

  @override
  String get spacePasswordSpaceIdRequired => '请输入空间 ID。';

  @override
  String get sourceVerifyAction => '验证';

  @override
  String get sourceRepairAction => '修复';

  @override
  String get browseFullPathTitle => '完整路径';

  @override
  String get browseViewFullPath => '查看完整路径';

  @override
  String get savedConnectionIndexOnlyHelp =>
      '点击已保存连接以选择文件夹。扫描仅建立媒体索引，不会下载或改动原文件。';

  @override
  String scanScopeCurrentTarget(String path) {
    return '当前目标路径：$path';
  }

  @override
  String get smbUnsupportedPortInline =>
      '当前仅支持 SMB 标准 445 端口，请移除自定义端口。示例：192.168.1.10 或 smb://192.168.1.10/Movies。';

  @override
  String get remoteRelayLastCheck => 'Relay 状态检查';

  @override
  String remoteRelayLastCheckedAt(String time) {
    return '最近检查：$time';
  }

  @override
  String get remoteRelayNotChecked => '尚未检查，点击刷新以检查 Relay 状态。';

  @override
  String get remoteRelayUnconfigured => '尚未配置 Relay。';

  @override
  String get remoteRelayCheckFailed => '检查失败，请刷新重试。';

  @override
  String billingRelayRemaining(String amount) {
    return '剩余 $amount GB';
  }

  @override
  String get homeSyncOfflineLocalEmpty => '当前无法同步媒体库，空间设置已保留。你可以先选择本地视频文件播放。';

  @override
  String get librarySearchNoResultsHint => '请尝试更换关键词，或清空搜索以浏览当前媒体库。';

  @override
  String get libraryBrowseAllMovies => '所有电影';

  @override
  String get libraryBrowseAllShows => '所有剧集';

  @override
  String get libraryBrowseUnwatched => '未观看';

  @override
  String get libraryBrowseByGenre => '按类型';

  @override
  String get libraryBrowseByYear => '按年份';

  @override
  String get libraryBrowseSearch => '搜索';

  @override
  String get libraryBrowseByScore => '按评分';

  @override
  String get libraryBrowseByAge => '按年龄分级';

  @override
  String get libraryBrowseAllAges => '全年龄';

  @override
  String get librarySearchClear => '清空搜索';

  @override
  String get detailPlayFromBeginning => '从头播放';

  @override
  String get extDownloadConfirmTitle => '确认下载任务';

  @override
  String get extDownloadTargetVideo => '目标视频';

  @override
  String get extDownloadSummary => '任务摘要';

  @override
  String get extDownloadSubmit => '开始下载';

  @override
  String get extDownloadCreateFailed => '创建下载任务失败，请检查设置后重试。';

  @override
  String get extStatusNeedsAuth => '需要授权';

  @override
  String get extStatusConnectFailed => '连接失败';

  @override
  String get extStatusUnknown => '状态未知';

  @override
  String get aiToolsExpandDetails => '展开查看 AI 工具高级信息说明';

  @override
  String get aiToolsCollapseDetails => '收起 AI 工具高级信息说明';

  @override
  String detailViewAllSeasonEpisodes(String season, int count) {
    return '查看$season全部 $count 集';
  }

  @override
  String get aiTestBeforeSaveHint => '可先测试连接，测试不会自动保存；确认通过后请点击保存使其生效。';

  @override
  String get statusConnectionUnverified => '连接待验证';

  @override
  String get diagSourceNotVerified => '尚未验证 · 点击验证检查连接';

  @override
  String get diagSourceNotVerifiedRemote => '尚未验证 · 远程/云端来源将在下次访问时记录结果';

  @override
  String get diagSourceLastOk => '上次访问正常 · 本次尚未重新验证';

  @override
  String get diagSourceLastFailed => '上次连接失败 · 点击验证重新排查';

  @override
  String diagBatchVerifySummary(int healthy, int issues) {
    return '上次批量验证：$healthy 项正常，$issues 项异常';
  }

  @override
  String get plPrefBack => '快退时长';

  @override
  String get plPrefForward => '快进时长';

  @override
  String get plPrefDoubleTap => '双击画面左右两侧';

  @override
  String get plPrefSameAsButtons => '与按钮相同';

  @override
  String get plPrefSwipe => '画面滑动手势';

  @override
  String get plPrefNormalizeLoudness => '自动均衡音量';

  @override
  String get plPrefNormalizeLoudnessHint => '分析完成后，让支持的音轨听起来更接近。';

  @override
  String get plVolumeLeveling => '音量均衡';

  @override
  String get plVolumeLevelingStandard => '标准';

  @override
  String get plVolumeLevelingStrong => '强';

  @override
  String get plVolumeLevelingHint => '调大轻声对白、压低突发音效，适合夜间看片。音乐和音频直通时自动停用。';

  @override
  String get plVolumeLevelingBypassed => '当前为音乐或音频直通，已自动停用。';

  @override
  String get plPrefSwipeHint => '左右滑动调整进度，上下滑动调节亮度和音量。关闭后可用进度条和设备自带的亮度、音量控制。';

  @override
  String get plPrefBoost => '长按画面加速播放';

  @override
  String get plPrefBoostTv => '长按确认键加速播放';

  @override
  String get plPrefBoostHint => '松手后恢复原速。关闭后仍可用倍速按钮调整。';

  @override
  String get plPrefWindowControls => '窗口播放时的控制栏';

  @override
  String get plPrefFullscreenControls => '全屏播放时的控制栏';

  @override
  String get plPrefControlsAnywhere => '移动鼠标就显示';

  @override
  String get plPrefControlsEdge => '靠近上下边缘才显示';

  @override
  String get plPrefCenterButtons => '在画面中间显示播放按钮';

  @override
  String get plPrefCenterButtonsHint => '关闭后，播放、暂停和快进快退按钮移到底部控制栏。';

  @override
  String get plPrefEdgeProgress => '细进度条';

  @override
  String get plPrefEdgeProgressHint => '控制栏隐藏时显示在画面底部。';

  @override
  String get plPrefClickPause => '单击画面暂停或播放';

  @override
  String get plPrefClickPauseHint => '关闭后，单击画面改为显示或隐藏控制栏。';

  @override
  String get plPrefDigitSeek => '数字键跳转';

  @override
  String get plPrefDigitSeekHint => '按 0–9 跳转到视频的 0%–90%。';

  @override
  String get plPrefResumeRewind => '续播时回退';

  @override
  String get plPrefResumeRewindHint => '从观看记录继续播放时，比上次的位置提前一点开始。暂停后继续播放不受影响。';

  @override
  String get plPrefHideDelay => '控制栏自动隐藏';

  @override
  String get plPrefTvDirect => '遥控器直接控制播放';

  @override
  String get plPrefTvDirectHint =>
      '控制栏隐藏时，左右键直接快退或快进，确认键直接暂停或播放。关闭后，按键会先显示控制栏。';

  @override
  String get plPrefTvFastJump => '快速跳转时长';

  @override
  String get plPrefTvFastJumpHint => '按住左右键时每次跳转的时长，也用于遥控器上的快退、快进专用键。';

  @override
  String get plPrefResetMessage => '只重置本页的播放控制，字幕等其他设置不变。';

  @override
  String get plChapters => '章节';

  @override
  String plChapterNumber(int number) {
    return '第 $number 章';
  }

  @override
  String get plDiscTitles => '标题';

  @override
  String plDiscTitleNumber(int number) {
    return '标题 $number';
  }

  @override
  String get plDiscMenu => '光盘菜单';

  @override
  String get plEnhancement => '画质增强';

  @override
  String get plEnhancementStandard => '标准';

  @override
  String get plEnhancementMovie => '超分（影视）';

  @override
  String get plEnhancementAnime => '超分（动画）';

  @override
  String get plEnhancementHint => '仅对 SDR 视频生效。超分更耗电，播放不流畅时自动降档。';

  @override
  String get plEnhancementHintTv => '仅对 SDR 视频生效，播放不流畅时自动降档。';

  @override
  String get plEnhancementOffNote => '保持原画';

  @override
  String get plEnhancementStandardNote => '锐化画面，减少色带';

  @override
  String get plEnhancementMovieNote => '低清电影和剧集更清晰';

  @override
  String get plEnhancementAnimeNote => '线条更锐利，适合动画';

  @override
  String get plEnhancementInUse => '正在使用';

  @override
  String get plEnhancementHdr => '这是 HDR 视频，已保持原画。';

  @override
  String plEnhancementTooSlow(String mode) {
    return '因播放不流畅改用「$mode」，再选一次可重试。';
  }

  @override
  String get plEnhancementTooSlowOff => '因播放不流畅已关闭，再选一次可重试。';

  @override
  String plEnhancementLowered(String mode) {
    return '播放不够流畅，画质增强已降为「$mode」';
  }

  @override
  String get plEnhancementLoweredOff => '播放不够流畅，已关闭画质增强';

  @override
  String plEnhancementReduced(String chosen, String active) {
    return '$chosen，已降为$active';
  }

  @override
  String get plEnhancementUnsupported => '此视频不支持';

  @override
  String get plEnhancementNoGpu => '需要显卡加速';

  @override
  String get plHighlights => 'HDR 高光';

  @override
  String get plHighlightsHint => '让 SDR 视频里的灯光、太阳和反光更亮。屏幕亮度越高效果越弱，也更耗电。';

  @override
  String get plSmoothMotion => '流畅补帧';

  @override
  String get plSmoothMotionHint => '让 24/30 帧视频的运动更流畅，不提高清晰度。快速动作偶尔会有瑕疵，耗电更高。';

  @override
  String get plSmoothMotionDownload => '下载补帧模型？';

  @override
  String plSmoothMotionDownloadMessage(String size) {
    return '大小 $size，只需下载一次，之后可离线使用。';
  }

  @override
  String get plSmoothMotionDownloadConfirm => '下载并开启';

  @override
  String plSmoothMotionDownloading(String percent) {
    return '正在下载 $percent%';
  }

  @override
  String get plSmoothMotionCancelHint => '点按可取消下载。';

  @override
  String get plSmoothMotionStarting => '正在启动';

  @override
  String get plSmoothMotionNotNeeded => '当前视频无需补帧';

  @override
  String get plSmoothMotionPaused => '倍速播放时暂停';

  @override
  String get plSmoothMotionUnsupported => '不支持当前视频';

  @override
  String get plSmoothMotionTooSlow => '性能不足，已暂停';

  @override
  String get plSmoothMotionFailed => '无法启动';

  @override
  String get plSmoothMotionModel => '补帧模型';

  @override
  String get plSmoothMotionModelRemove => '删除后会关闭流畅补帧，再次开启时需要重新下载。';

  @override
  String get plDeinterlace => '去隔行';

  @override
  String get plDeinterlaceAuto => '自动';

  @override
  String get plPreviousChapter => '上一章';

  @override
  String get plNextChapter => '下一章';

  @override
  String get plEpisodes => '选集';

  @override
  String get plPreviousEpisode => '上一集';

  @override
  String get plNextEpisode => '下一集';

  @override
  String get plListSearch => '搜索';

  @override
  String get plListNoMatch => '没有匹配项';

  @override
  String get plShortcutPercent => '跳转到 0%–90%';

  @override
  String get plKeyHint => '选择一项操作，再按下新的按键：字母或符号，可加 Shift。按 Esc 取消。其他操作的按键不能占用。';

  @override
  String get plKeyPress => '请按键…';

  @override
  String plKeyTaken(String key, String command) {
    return '$key 已用于“$command”，按键未更改。';
  }

  @override
  String plKeyUnusable(String key) {
    return '$key 不能用作快捷键，按键未更改。';
  }

  @override
  String get plKeyResetMessage => '播放器的所有操作都恢复为内置按键，其他设置不变。';

  @override
  String get onlineSubtitles => '在线字幕';

  @override
  String get openSubtitlesTitle => '在线字幕（OpenSubtitles）';

  @override
  String get openSubtitlesSummary => '从 OpenSubtitles.com 搜索并下载字幕';

  @override
  String get openSubtitlesCloudHint => '无需配置 API Key，开箱即用。免费共享下载额度可能受限。';

  @override
  String get openSubtitlesLocalHint =>
      '使用你自己的 OpenSubtitles.com API Key 直连查询与下载。';

  @override
  String get openSubtitlesApiKey => 'API Key';

  @override
  String get openSubtitlesRequestKey => '获取 OpenSubtitles API Key';

  @override
  String get openSubtitlesRequestKeyHint =>
      '登录 opensubtitles.com，进入 API Consumers 页面创建应用密钥。';

  @override
  String get openSubtitlesPasteKey => '粘贴 API Key';

  @override
  String get openSubtitlesPasteKeyHint => '将获取到的 API Key 粘贴到上方输入框，再点击「验证并保存」。';

  @override
  String get openSubtitlesForgetKey => '清除已保存的 API Key';

  @override
  String get openSubtitlesSearchHint => '输入片名搜索字幕';

  @override
  String get openSubtitlesAllLanguages => '全部';

  @override
  String get openSubtitlesEmpty => '未找到匹配的字幕。';

  @override
  String get errOpenSubtitlesKeyRequired => '请先输入 OpenSubtitles API Key。';

  @override
  String get errOpenSubtitlesAuth => 'OpenSubtitles 拒绝了此 API Key。';

  @override
  String get errOpenSubtitlesNotFound => '在 OpenSubtitles 上未找到该字幕。';

  @override
  String get errOpenSubtitlesQuotaExceeded =>
      '已达到 OpenSubtitles 每日下载上限，请稍后再试或在设置中配置自己的 API Key。';

  @override
  String get errOpenSubtitlesRateLimited => 'OpenSubtitles 请求过于频繁，请稍后重试。';

  @override
  String get errOpenSubtitlesUnavailable => 'OpenSubtitles 服务暂时不可用。';

  @override
  String get sourceVoiceFill => '用语音填写';

  @override
  String get sourceVoiceFillHint => '说出地址、用户名和密码，核对后再连接';

  @override
  String get sourceVoiceExample =>
      '直接说出类型、地址、用户名和密码，例如：“Jellyfin，地址 192.168.1.10，端口 8096，用户名 admin，密码 a b c 1 2 3”。';

  @override
  String get sourceVoiceCloudNotice =>
      '这类内容夹着数字、字母和符号，需要由云端的语音模型来识别。点“确定”后会立即开始录音，录音经 OpenPlayX 发送到 Microsoft Azure 识别，OpenPlayX 不保存录音和识别结果。不想说密码的话，只说其他部分也可以；点“取消”就手动填写。';

  @override
  String get sourceVoiceConfirm => '确定';

  @override
  String get sourceVoiceFinish => '说完了';

  @override
  String get sourceVoiceSpellHint => '用户名和密码请逐个字符说，例如“大写 K、井号、3”。';

  @override
  String get sourceVoiceRecognizing => '正在识别…';

  @override
  String get sourceVoiceFilled => '已按听到的内容填写，请核对后再连接，尤其是用户名和密码。';

  @override
  String get sourceVoiceNothingHeard => '没有听到可以填写的内容，请再说一次，或手动填写。';

  @override
  String get sourceVoiceUnavailable => '语音识别暂时不可用，请稍后再试，或手动填写。';

  @override
  String get sourceVoiceQuotaExceeded => '今天的语音识别次数已用完，请明天再试，或手动填写。';

  @override
  String get sourceVoiceFailed => '识别没有成功，请检查网络后重试，或手动填写。';

  @override
  String get sourceVoiceChooseType => '已记下你说的内容，选择来源类型后会填进表单。';

  @override
  String get pluginMetadataBangumiSummary => '动漫与剧集';

  @override
  String get plgBangumiInstance => 'Bangumi 公开接口';

  @override
  String get catBangumiSummary => '从 Bangumi（番组计划）查询动漫与剧集信息';

  @override
  String get catBangumiToggle => '内置公开服务，无需配置访问令牌。自动查找暂时没有单独开关。';

  @override
  String get catBangumiData => '查询时向 Bangumi 发送解析出的片名与年份，不发送文件内容。';

  @override
  String get catBangumiCap => '查询元数据';

  @override
  String get catBangumiCapDesc => '搜索、匹配动漫与分集信息；写入由 App 完成';

  @override
  String get serverMetadataPriority => '媒体服务器资料来源';

  @override
  String get serverMetadataPriorityDescription =>
      '连接 Jellyfin、Emby、Plex 时，优先显示哪一方整理的封面与简介。';

  @override
  String get serverMetadataPriorityServer => '优先使用服务器资料';

  @override
  String get serverMetadataPriorityApp => '优先由本机识别';

  @override
  String get serverMetadataFallback => '自动补全缺失资料';

  @override
  String get serverMetadataFallbackDescription => '服务器缺少封面、简介、评分或演员信息时，自动联网补全。';

  @override
  String get scrapePolicySection => '获取策略';

  @override
  String get scrapeStorageSection => '存储管理';

  @override
  String get autoFetchMediaInfo => '自动获取影视资料';

  @override
  String get autoFetchMediaInfoDescription => '自动匹配电影、电视剧的封面、简介等资料。';

  @override
  String get serverMetadataFallbackPausedByGlobal => '全局关闭时不执行自动补全。';

  @override
  String get autoFetchPausedTitle => '自动获取已关闭';

  @override
  String get autoFetchPausedDescription =>
      '所有服务器及文件来源的自动匹配均暂停。已有资料、服务器元信息、手动匹配及播放不受影响。';

  @override
  String get autoMatchMedia => '自动匹配影视资料';

  @override
  String get autoMatchOffInSettings => '已在设置中关闭';

  @override
  String get autoMatchOffForServer => '已在此服务器关闭';

  @override
  String get autoMatchOffStatus => '已关闭自动匹配';

  @override
  String get cloudPhoneSignIn => '用手机登录';

  @override
  String get cloudPhoneSignInHint => '用手机扫码登录';

  @override
  String get cloudPhoneFooter => '仅读取文件。登录信息加密后只交给这台电视，不会留在手机或空间里。';

  @override
  String get cloudPhoneBadgeScan => '等待手机扫码';

  @override
  String get cloudPhoneBadgeSignIn => '等待手机登录';

  @override
  String get cloudPhoneBadgePreparing => '准备中';

  @override
  String get cloudPhoneTitle => '用手机完成登录';

  @override
  String get cloudPhoneStepOpen => '在手机上打开 OpenPlayX 的「设置」';

  @override
  String get cloudPhoneStepScan => '点右上角的扫码图标，扫描这里的二维码';

  @override
  String cloudPhoneStepSignIn(String service) {
    return '按手机提示登录 $service';
  }

  @override
  String get cloudPhoneCodeHint => '也可在扫码页点「输入配对码」';

  @override
  String cloudPhoneExpiresIn(String remaining) {
    return '二维码 $remaining 后过期';
  }

  @override
  String get cloudPhoneConnected => '手机已连接，请在手机上继续';

  @override
  String cloudPhoneConnectedHint(String service) {
    return '手机上显示的安全码一致时，再登录 $service。完成后这里会自动继续。';
  }

  @override
  String get cloudPhonePreparing => '正在生成二维码…';

  @override
  String get cloudPhonePreparingHint => '只需几秒钟。';

  @override
  String get cloudPhoneSpaceTitle => '先让电视和手机在同一个空间';

  @override
  String cloudPhoneSpaceHint(String service) {
    return '加入后会自动回到这里，继续登录 $service。';
  }

  @override
  String get cloudPhoneSpaceJoin => '加入手机所在的空间';

  @override
  String get cloudPhoneSpaceFooter => '还没有空间？先在手机的「设置 → 共享与同步」中创建，无需邮箱。';

  @override
  String get cloudPhoneExpired => '二维码已过期';

  @override
  String get cloudPhoneExpiredHint => '为了安全，二维码只在 10 分钟内有效。';

  @override
  String get cloudPhoneRegenerate => '重新生成二维码';

  @override
  String get cloudPhoneRejected => '手机上拒绝了这次登录';

  @override
  String get cloudPhoneRejectedHint => '如果是误操作，可以重新生成二维码再试。';

  @override
  String get cloudPhoneFailed => '暂时无法生成二维码';

  @override
  String get cloudPhoneFailedHint => '请检查电视的网络连接，然后重试。';

  @override
  String get cloudSourceSignInNeeded => '待登录';

  @override
  String get cloudSourceSignInNeededHint => '来自空间，在这台电视上登录后即可观看';

  @override
  String get cloudSourceReauthorize => '需重新授权';

  @override
  String get cloudSourceReauthorizeHint => '授权已过期或已撤销';

  @override
  String get tvSignInTitle => '为电视登录云盘';

  @override
  String get tvSignInScanHint =>
      '对准电视上的二维码。电视上先选 Google Drive 或 Dropbox，再选「用手机登录」。';

  @override
  String get tvSignInEnterCode => '输入配对码';

  @override
  String get tvSignInCodeHelp => '输入电视上显示的 10 位配对码，不区分大小写。';

  @override
  String get tvSignInCodeNext => '下一步：核对信息';

  @override
  String get tvSignInCodeInvalid => '配对码不正确或已过期。请核对电视上的配对码，过期时在电视上重新生成。';

  @override
  String tvSignInBrand(String brand) {
    return '$brand 电视';
  }

  @override
  String get tvSignInSameSpace => '与这台设备在同一空间';

  @override
  String get tvSignInDrive => '要登录的云盘';

  @override
  String get tvSignInSafety => '安全码';

  @override
  String tvSignInSafetyHint(String code) {
    return '电视上也显示 $code 时再继续，不一致请拒绝。';
  }

  @override
  String get tvSignInOnlyTv => '只给这台电视';

  @override
  String tvSignInOnlyTvHint(String name) {
    return '登录信息加密后交给$name，这台设备和空间都不保留。';
  }

  @override
  String get tvSignInReadOnly => '仅读取文件';

  @override
  String get tvSignInReadOnlyHint => 'OpenPlayX 不会修改或删除云盘里的内容。';

  @override
  String tvSignInAction(String service) {
    return '登录 $service';
  }

  @override
  String tvSignInDelivering(String name) {
    return '正在交给$name…';
  }

  @override
  String get tvSignInDeliveringHint => '请保持 OpenPlayX 打开。';

  @override
  String tvSignInDone(String name, String service) {
    return '$name已登录 $service';
  }

  @override
  String get tvSignInDoneHint => '现在可以在电视上选择要观看的文件夹。';

  @override
  String get tvSignInFinish => '完成';

  @override
  String get tvSignInOtherSpace => '这台设备和电视不在同一个空间';

  @override
  String get tvSignInOtherSpaceHint => '请用电视所在空间里的手机扫码，或先让这台设备加入那个空间。';

  @override
  String get tvSignInOpenSpace => '打开共享与同步';

  @override
  String tvSignInUnfinished(String service) {
    return '$service 登录未完成';
  }

  @override
  String get tvSignInUnfinishedHint => '电视仍在等待，可以再试一次。';

  @override
  String get tvSignInAgain => '重新登录';

  @override
  String get tvSignInExpired => '电视上的二维码已过期';

  @override
  String get tvSignInExpiredHint => '在电视上选「重新生成二维码」，然后再扫一次。';

  @override
  String get tvSignInRescan => '重新扫码';

  @override
  String get tvSignInOtherAccount => '这次登录的是另一个账号';

  @override
  String tvSignInOtherAccountHint(String current, String previous) {
    return '电视上原来用的是 $previous，这次是 $current。换账号后，需要在电视上重新选择文件夹。';
  }

  @override
  String get tvSignInKeepAccount => '换回原账号';

  @override
  String get tvSignInUseAccount => '使用新账号';

  @override
  String tvSignInUndelivered(String name) {
    return '没能交给$name';
  }

  @override
  String get tvSignInUndeliveredHint => '请检查这台设备和电视的网络。重试时不用重新登录。';

  @override
  String get tvSignInLookupFailed => '暂时无法连接电视';

  @override
  String get tvSignInLookupFailedHint => '请检查这台设备的网络连接，然后重试。';

  @override
  String get recordDelete => '删除观看记录';

  @override
  String get recordDeleteSeries => '删除整部剧的观看记录';

  @override
  String recordDeleteTitle(String title) {
    return '删除《$title》的观看记录？';
  }

  @override
  String get recordDeleteBody => '播放进度和已看标记会被删除，下次从头播放，无法恢复。';

  @override
  String recordDeleteSeriesBody(int count) {
    return '$count 集的进度和已看标记会被删除，无法恢复。';
  }

  @override
  String recordReachAll(String servers) {
    return '同一观看组的其他设备和 $servers 也会删除，视频文件会保留。';
  }

  @override
  String get recordReachDevices => '同一观看组的其他设备也会删除，视频文件会保留。';

  @override
  String recordReachServers(String servers) {
    return '$servers 也会删除，视频文件会保留。';
  }

  @override
  String get recordReachLocal => '视频文件会保留。';

  @override
  String get recordStartsOver => '下次从头播放。';

  @override
  String recordDeleted(String title) {
    return '已删除《$title》的观看记录';
  }

  @override
  String get recordDeleteFailed => '没能删除，观看记录没有变化';

  @override
  String get recordUndo => '撤销';

  @override
  String get recordUndoTooLate => '已经无法撤销';

  @override
  String recordPosition(String time) {
    return '看到 $time';
  }

  @override
  String get recordLastWatched => '上次观看';

  @override
  String get recordHistory => '观看历史';

  @override
  String get recordStarted => '看到一半';

  @override
  String recordTitles(int count) {
    return '$count 部';
  }

  @override
  String get recordClearAlso => '清除时会一起处理';

  @override
  String recordClearGroup(String name) {
    return '观看组「$name」';
  }

  @override
  String recordClearDevices(int count) {
    return '$count 台设备共用观看记录';
  }

  @override
  String get recordClearServers => '对应影片改为未看，进度归零';

  @override
  String recordClearWaiting(String servers) {
    return '$servers 暂时连不上，恢复连接后会继续清除';
  }

  @override
  String get recordClearAll => '清除全部观看记录';

  @override
  String get recordClearAllAction => '清除全部';

  @override
  String recordClearBody(int count) {
    return '$count 部影片和剧集的播放进度、已看标记和观看历史会被删除，无法恢复。';
  }

  @override
  String get recordClearing => '正在清除…';

  @override
  String get recordCleared => '已清除全部观看记录';

  @override
  String get recordClearFailed => '没能清除，观看记录没有变化';

  @override
  String get recordClearNote => '只清除播放进度、已看标记和观看历史。视频文件、来源和影视资料会保留。';

  @override
  String get recordMoreHint => '长按确定键，更多操作';

  @override
  String get recordClearAllTitle => '清除全部观看记录？';
}

/// The translations for Chinese, using the Han script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans() : super('zh_Hans');

  @override
  String get home => '首页';

  @override
  String get library => '媒体库';

  @override
  String get sources => '来源';

  @override
  String get plugins => '问问';

  @override
  String get settingsPlugins => '插件';

  @override
  String get pluginPresetBadge => '预置';

  @override
  String get pluginLocalBadge => '本地';

  @override
  String get pluginCustomBadge => '自定义';

  @override
  String get pluginSubtitleRecognition => '字幕识别';

  @override
  String get pluginMetadataLookup => '刮削与媒体信息';

  @override
  String get pluginMetadataExtraction => '影视资料提取';

  @override
  String get pluginWebExploration => '网络搜索';

  @override
  String get pluginMediaProcessing => '媒体处理';

  @override
  String get pluginAskModel => '问问对话模型';

  @override
  String get pluginAskVoiceInput => '问问语音输入转写';

  @override
  String get pluginCustomPlugins => 'MCP 扩展';

  @override
  String get pluginCustomPluginsHint => '使用 MCP 协议连接自定义服务，接入后可查看服务提供的 AI 工具。';

  @override
  String get pluginConnectMcp => '添加 MCP 服务';

  @override
  String get pluginAiAndVoiceSection => 'AI 与语音';

  @override
  String get pluginAiAndVoiceTitle => 'AI 对话与语音输入';

  @override
  String get pluginAiAndVoiceSummary => '语言模型、语音输入';

  @override
  String get pluginRecognitionSummary => '影片语音转换为字幕';

  @override
  String get pluginMetadataSection => '媒体信息';

  @override
  String get pluginMetadataOnline => '在线刮削';

  @override
  String get pluginMetadataLocal => '本地信息';

  @override
  String get pluginMetadataFooter => '不同服务适用于不同类型的媒体。';

  @override
  String get pluginMetadataTmdbSummary => '电影与剧集';

  @override
  String get pluginMetadataNfoSummary => '读取媒体旁的 NFO 文件';

  @override
  String get pluginNetworkSection => '网络与扩展';

  @override
  String get pluginWebSummary => 'AI 网页搜索';

  @override
  String get pluginWebServiceSection => '搜索服务';

  @override
  String get pluginWebCustomTitle => '自定义 Tavily';

  @override
  String get pluginWebCustomSummary => '填写 Tavily API Key';

  @override
  String get pluginMcpEmptyTitle => '暂无连接';

  @override
  String get pluginMcpEmptySummary => '将外部工具与服务连接至 AI 助手。';

  @override
  String get pluginMcpTrustFooter => '仅连接你信任的服务；工具与访问权限可在连接后管理。';

  @override
  String get pluginMcpServicesTitle => '已连接服务';

  @override
  String pluginMcpServiceCount(int count) {
    return '已连接 $count 个服务';
  }

  @override
  String get pluginMediaSources => '媒体源';

  @override
  String get pluginSourcesSummary => '管理现有媒体源';

  @override
  String get pluginMediaProcessingSummary => 'FFmpeg · 本机能力';

  @override
  String get pluginLanguageModelSection => '语言模型';

  @override
  String get pluginVoiceInputSection => '语音输入';

  @override
  String get pluginCurrentSelection => '当前选择';

  @override
  String get pluginModelPlatformSummary => '由 OpenPlayX 提供，无需配置。';

  @override
  String get pluginVoicePlatformSummary => '无需配置。录音会上传至云端转成文字。';

  @override
  String get pluginCustomServiceTitle => '自定义服务';

  @override
  String get pluginCustomVoiceTitle => '自定义语音服务';

  @override
  String get pluginModelCustomSummary => '自备 API Key 与模型';

  @override
  String get pluginVoiceCustomSummary => '独立设置地址、模型与密钥';

  @override
  String get pluginAsrDefaultSection => '默认识别服务';

  @override
  String get pluginAsrLocalSummary => '音频在本机处理，无需上传。';

  @override
  String get pluginAdvancedInfo => '高级信息';

  @override
  String get pluginAsrLocalTitle => '本机识别';

  @override
  String get pluginAsrModelsTitle => 'Whisper 模型';

  @override
  String get pluginAsrCustomTitle => '自定义识别';

  @override
  String get pluginSourcesPermissions => '在来源管理中逐个配置连接和写入权限。';

  @override
  String get pluginSourcesOpen => '打开来源管理';

  @override
  String get pluginMediaProcessingAvailability => '实际可用能力取决于当前设备。';

  @override
  String get pluginSupportedCapabilities => '支持能力';

  @override
  String get pluginMcpConnectionMethod => '连接方式';

  @override
  String get pluginMcpManualTitle => '自定义 HTTP / MCP';

  @override
  String get pluginMcpManualSummary => '手动输入服务地址';

  @override
  String get pluginMcpConnectorTitle => '家庭 Connector';

  @override
  String get pluginMcpConnectorSummary => '选择已发布的 MCP 服务';

  @override
  String get pluginMcpConnectionFooter => '所选服务必须能从当前设备访问。';

  @override
  String get pluginMcpPublishedServices => '已发布的 MCP 服务';

  @override
  String get pluginMcpConnectorEmpty => '请在远程访问中发布 MCP 服务。';

  @override
  String get pluginMcpManualPage => '连接 MCP 服务';

  @override
  String get pluginMcpDetect => '检测服务';

  @override
  String get pluginMcpConfirm => '确认连接';

  @override
  String get pluginMcpEditDetails => '返回修改';

  @override
  String get pluginMcpAllowAi => '允许 AI 调用';

  @override
  String get pluginMcpAllowAiLater => '连接后可在服务详情中管理 AI 调用。';

  @override
  String get pluginMcpUpdateToken => '更新访问令牌';

  @override
  String get pluginMcpTokenOptional => '访问令牌（可选）';

  @override
  String get pluginVerifyAndSave => '验证并保存';

  @override
  String get pluginUsePlatform => '改用平台服务';

  @override
  String get pluginPlatformService => '平台服务';

  @override
  String get pluginServiceMode => '服务方式';

  @override
  String get pluginPlatformPreset => '平台预设';

  @override
  String get pluginPublicService => '公共服务';

  @override
  String get pluginVoiceUploadNotice => '录音会上传到你配置的服务，密钥仅保存在本机。';

  @override
  String get pluginNfoContents => '读取媒体文件旁的 NFO，提取标题、简介等影视资料。';

  @override
  String get pluginTmdbCustomKey => '自定义 API Key';

  @override
  String get pluginSetAsDefault => '设为默认';

  @override
  String get pluginWhisperAvailable => '可下载';

  @override
  String get pluginWhisperTiny => '速度快，设备资源需求低';

  @override
  String get pluginWhisperBase => '兼顾速度与识别质量';

  @override
  String get pluginWhisperSmall => '识别质量更高，占用更多设备资源';

  @override
  String get pluginWhisperRecommended => '推荐起点';

  @override
  String get aiTools => 'AI 工具';

  @override
  String get aiToolsTvLookup => '查剧集和播出时间';

  @override
  String get aiToolsAnimeLookup => '查动漫资料';

  @override
  String get extCategorySearch => '搜索';

  @override
  String get extCategoryDownload => '下载';

  @override
  String get extCategoryWatch => '观看';

  @override
  String get aiToolsLibrary => '媒体库与播放';

  @override
  String get aiToolsWebSummary => '搜索网页或读取指定链接的内容。';

  @override
  String get aiToolsOpen => '打开工具';

  @override
  String get aiToolsSettings => '去设置';

  @override
  String get aiToolsUse => '在问问中使用';

  @override
  String aiToolsDraft(String tool) {
    return '请用「$tool」帮我：';
  }

  @override
  String get pluginAiMethods => 'AI 调用方法';

  @override
  String get settings => '设置';

  @override
  String get settingsGeneral => '通用';

  @override
  String get settingsAccount => '账号';

  @override
  String get settingsMediaLibrary => '媒体库';

  @override
  String get settingsApplication => '应用';

  @override
  String get system => '跟随系统';

  @override
  String get light => '浅色';

  @override
  String get dark => '深色';

  @override
  String get themeAppleTv => 'Apple TV';

  @override
  String get themeBlueRadiance => '蓝色光辉';

  @override
  String get themePurpleHaze => '紫色迷雾';

  @override
  String get themeWmc => 'WMC';

  @override
  String get appearance => '外观';

  @override
  String get themeMode => '主题模式';

  @override
  String get themeDescription => '立即应用并在下次启动时恢复';

  @override
  String get language => '界面语言';

  @override
  String get preferenceSaveFailed => '偏好保存失败';

  @override
  String get preferenceSaveRetry => '修改尚未保存。请检查连接，或在账号同步中处理冲突后重试。';

  @override
  String get manage => '管理';

  @override
  String get about => '关于 OpenPlayX';

  @override
  String get aboutDescription => '你的片库，\n多屏接着看。';

  @override
  String get aboutWebsite => '官方网站';

  @override
  String get aboutWebsiteOpenFailed => '无法打开 OpenPlayX 官网。';

  @override
  String get retry => '重试';

  @override
  String get cancel => '取消';

  @override
  String get aiSettingsSaved => '已保存。';

  @override
  String get save => '保存';

  @override
  String get add => '添加';

  @override
  String get delete => '删除';

  @override
  String get remove => '移除';

  @override
  String get close => '关闭';

  @override
  String get openFile => '打开文件';

  @override
  String get welcome => '欢迎使用 OpenPlayX';

  @override
  String get welcomeDescription => '从上次停下的地方继续，或浏览你的媒体库。';

  @override
  String get welcomeStartDescription => '选择一种方式开始使用。';

  @override
  String get welcomeAccount => '注册或登录账号';

  @override
  String get welcomeEmail => '使用邮箱注册或登录';

  @override
  String get welcomeJoinHint => '请空间管理员扫二维码，批准这台设备加入。无需注册账号。';

  @override
  String get welcomeShowQr => '显示二维码';

  @override
  String get welcomeSkip => '跳过，直接使用';

  @override
  String get welcomeBack => '返回欢迎页';

  @override
  String get welcomeSyncRecoveryHint => '此设备仍连接到共享空间。你可以重试同步，或断开空间后选择其他使用方式。';

  @override
  String get welcomeWaitingApproval => '等待管理员批准';

  @override
  String get welcomePairExpired => '二维码已过期，请生成新的二维码。';

  @override
  String get welcomePairDeclined => '这次配对已结束，请生成新的配对码。';

  @override
  String get welcomeLibrarySyncing => '正在同步共享媒体库…';

  @override
  String get welcomeSharedEmptyAdmin => '空间里还没有媒体。先添加媒体源。';

  @override
  String get welcomeSharedEmptyMember => '空间里还没有媒体。请管理员添加。';

  @override
  String get continueWatching => '继续观看';

  @override
  String get continueEmpty => '没看完的视频会显示在这里。';

  @override
  String get recentEmpty => '还没有播放记录。去媒体库或来源中选择视频。';

  @override
  String get rewatch => '已看完 · 重新播放';

  @override
  String get libraryOpenFailed => '无法打开媒体库，请重试';

  @override
  String get platformUnsupported => '当前平台暂不支持播放';

  @override
  String get historyUnavailable => '这条记录对应的文件已无法播放。';

  @override
  String get fileUnavailable => '文件不可用';

  @override
  String get historyOpenFailed => '无法播放，请检查文件和媒体源连接。';

  @override
  String get libraryLoadFailed => '媒体库打开失败，请返回后重试';

  @override
  String get createLibrary => '创建媒体库';

  @override
  String get contentType => '内容类型';

  @override
  String get mixed => '混合';

  @override
  String get movie => '电影';

  @override
  String get series => '剧集';

  @override
  String get homeVideos => '家庭视频';

  @override
  String get audio => '音频';

  @override
  String get chooseScopeSource => '选择来源（仅扫描选定范围）';

  @override
  String get addEnabledSource => '请先在媒体源中添加并启用来源';

  @override
  String get bindFailed => '无法添加来源，请检查连接后重试';

  @override
  String get scanFailedRetained => '扫描失败。已入库的媒体会保留，请重试。';

  @override
  String get localUnavailable => '本地文件不可用';

  @override
  String get watchedSuffix => ' · 已看完';

  @override
  String get missingOnScan => '上次扫描未找到此文件';

  @override
  String get verifyOnPlay => '播放时检查文件是否可用';

  @override
  String get chooseVersion => '选择播放版本。不同版本的进度独立记录。';

  @override
  String get season => '季';

  @override
  String get episode => '单集';

  @override
  String get media => '媒体';

  @override
  String get previousPage => '上一页';

  @override
  String get nextPage => '下一页';

  @override
  String get versionOpenFailed => '此版本无法打开，请检查来源或选择其他版本';

  @override
  String get addToLibrary => '加入其他媒体库';

  @override
  String get chooseLibrary => '选择媒体库';

  @override
  String get correctTitle => '修正标题';

  @override
  String get continueIncludingHistory => '继续观看（包括未入库的播放记录）';

  @override
  String get allLibraries => '全部媒体库';

  @override
  String get renameLibrary => '重命名媒体库';

  @override
  String get addSourceScope => '添加来源范围';

  @override
  String get deleteLibrary => '删除媒体库';

  @override
  String get deleteLibraryConfirm => '删除当前媒体库？';

  @override
  String get deleteLibraryDescription => '删除此媒体库，媒体、原文件和收藏会保留。';

  @override
  String get searchLibrary => '搜索库内媒体';

  @override
  String get allSources => '全部来源';

  @override
  String get allTypes => '全部类型';

  @override
  String get video => '普通视频';

  @override
  String get allWatchStates => '全部观看状态';

  @override
  String get watched => '已看完';

  @override
  String get unwatched => '未看完';

  @override
  String get restoreIgnored => '下次扫描时恢复已忽略的内容';

  @override
  String get sourceNeedsSetup => '需要配置来源';

  @override
  String get rescan => '重新扫描';

  @override
  String get removeBinding => '移除文件源';

  @override
  String get removeBindingConfirm => '移除此文件源？';

  @override
  String get createFirstLibrary => '创建第一个媒体库';

  @override
  String get noMatchingMedia => '没有符合条件的媒体';

  @override
  String get libraryEmpty => '还没有媒体。请添加扫描范围或重新扫描。';

  @override
  String get browseFailed => '无法浏览，请检查来源后重试';

  @override
  String get scopeDescription => '选择有权访问的文件夹或服务器媒体库。扫描只把媒体加入库中，不会下载文件。';

  @override
  String get parent => '上一级';

  @override
  String get loadMore => '加载更多';

  @override
  String get rootFolder => '根目录';

  @override
  String get confirmScanScope => '确认扫描此范围';

  @override
  String get chooseScanScope => '选择扫描范围';

  @override
  String get defaultDescription => '默认来源只用于未显式选择来源的操作。已有资源始终由原来源解析，不自动切换账号。';

  @override
  String get defaultBrowse => '默认浏览来源';

  @override
  String get defaultResolve => '默认资源解析来源';

  @override
  String get localFolder => '本地文件夹';

  @override
  String get pickFolderFailed => '无法选择文件夹，请重试。';

  @override
  String get pickFolderUnavailable => '此设备的系统没有提供文件夹选择器，无法添加本地文件夹。请改用其他类型的来源。';

  @override
  String get openBrowserFailed => '无法打开浏览器，请点击登录链接重试。';

  @override
  String get noPlexServers => '此 Plex 账号下没有可访问的服务器。';

  @override
  String get plexSignInFailed => 'Plex 登录失败，请重试。';

  @override
  String get enterToken => '请填写访问令牌后连接服务器。';

  @override
  String get signInPlexFirst => '请先登录 Plex 并选择服务器。';

  @override
  String get connectionFormFailed => '连接失败，请检查地址和登录信息。';

  @override
  String get hidePassword => '隐藏密码';

  @override
  String get showPassword => '显示密码';

  @override
  String get copyPassword => '复制密码';

  @override
  String get passwordCopied => '密码已复制';

  @override
  String get address => '地址';

  @override
  String get addressHint => '192.168.1.10 或 https://media.example.com';

  @override
  String get username => '用户名';

  @override
  String get guestHelp => '访客访问时，用户名和密码都留空';

  @override
  String get password => '密码';

  @override
  String get keepCredentials => '留空保留当前登录';

  @override
  String get advanced => '高级';

  @override
  String get port => '端口';

  @override
  String get optionalPath => '路径（可选）';

  @override
  String get smbPathHint => '共享文件夹/影片目录';

  @override
  String get serverPathHint => '例如 jellyfin，没有则留空';

  @override
  String get scanExtensions => '扫描的文件后缀';

  @override
  String get scanExtensionsHelp => '选择要扫描的文件后缀。隐藏文件会被跳过。';

  @override
  String get scanExtensionsAllFiles => '全不选时，扫描不限制后缀。';

  @override
  String get scanExtensionsVideo => '视频';

  @override
  String get scanExtensionsAudio => '音频';

  @override
  String get scanExtensionsCustom => '自定义';

  @override
  String scanExtensionsSelected(int count, int total) {
    return '已选 $count / $total';
  }

  @override
  String get scanExtensionsSelectAll => '全选';

  @override
  String get scanExtensionsSelectNone => '清空';

  @override
  String get scanExtensionsAddHint => '例如 iso';

  @override
  String get scanExtensionsInvalid => '后缀只能包含字母、数字、- 和 +，以字母或数字开头，每个最多 16 个字符。';

  @override
  String scanExtensionsRemove(String extension) {
    return '移除 $extension';
  }

  @override
  String get scanExtensionsRestoreDefaults => '恢复默认';

  @override
  String get optionalDomain => '工作组（可选）';

  @override
  String get waitingPlex => '等待 Plex 授权…';

  @override
  String get signInPlex => '登录 Plex';

  @override
  String get signInPlexAgain => '重新登录 Plex';

  @override
  String get plexBrowserHelp => '在浏览器中登录 Plex，然后选择要连接的服务器。';

  @override
  String get reopenSignIn => '重新打开登录页';

  @override
  String get server => '服务器';

  @override
  String get manualServer => '手动连接服务器';

  @override
  String get serverAddress => '服务器地址';

  @override
  String get portInAddress => '使用自定义端口时，请在地址中一并填写。';

  @override
  String get accessToken => '访问令牌';

  @override
  String get addSource => '添加媒体源';

  @override
  String get editSource => '编辑媒体源';

  @override
  String get type => '类型';

  @override
  String get optionalName => '名称（可选）';

  @override
  String get chooseFolder => '选择文件夹';

  @override
  String get folderAccessHelp => '请选择系统允许应用访问的文件夹。';

  @override
  String get loadSourcesFailed => '加载媒体源失败，请重试。';

  @override
  String get filePlayFailed => '无法播放此文件。';

  @override
  String get backToParent => '返回上一级';

  @override
  String get disableSourceConfirm => '禁用媒体源？';

  @override
  String get disable => '禁用';

  @override
  String get toggleSourceFailed => '无法更改媒体源状态，请重试。';

  @override
  String get connectionFailed => '连接失败。';

  @override
  String get deleteSourceFailed => '无法删除媒体源，请重试。';

  @override
  String get folderEmpty => '此目录没有可浏览的媒体。';

  @override
  String get addSourceShort => '添加源';

  @override
  String get playerClosed => '播放器已关闭';

  @override
  String get historySaveFailed => '观看记录暂时无法保存，仍可继续播放';

  @override
  String get adjustFailed => '调整失败，请重试。';

  @override
  String get audioTrack => '音轨';

  @override
  String get noAudioTracks => '此媒体没有可选音轨';

  @override
  String get plDefaultAudioTrackOnly => '这台电视会播放影片的默认音轨';

  @override
  String get subtitleTrack => '字幕';

  @override
  String get noSubtitleTracks => '此媒体没有可选字幕';

  @override
  String get subtitleOff => '关闭字幕';

  @override
  String numberedSubtitleTrack(int id) {
    return '字幕 $id';
  }

  @override
  String get playbackCommandFailed => '播放失败，请重新打开。';

  @override
  String get openFileFailed => '无法打开文件，请重新选择。';

  @override
  String get stopPlaybackFailed => '播放未停止，请再返回一次。';

  @override
  String get volume => '音量';

  @override
  String get brightness => '画面亮度';

  @override
  String rewind(int seconds) {
    return '快退 $seconds 秒';
  }

  @override
  String get pause => '暂停';

  @override
  String get play => '播放';

  @override
  String forward(int seconds) {
    return '快进 $seconds 秒';
  }

  @override
  String get playbackSpeed => '播放速度';

  @override
  String get morePlaybackSettings => '更多播放设置';

  @override
  String get lockControls => '锁定控制';

  @override
  String get playerVolume => '播放器音量';

  @override
  String get playerEmpty => '打开视频开始播放';

  @override
  String get back => '返回';

  @override
  String get playbackFailed => '无法播放，请检查文件或换一个。';

  @override
  String get boost => '临时 2× · 松手恢复';

  @override
  String get unlockControls => '解锁控制';

  @override
  String get saving => '正在保存…';

  @override
  String get loading => '正在加载…';

  @override
  String watchProgress(int position, int duration) {
    return '已看 $position / $duration 分钟';
  }

  @override
  String metadataProgressLabel(int done, int total) {
    return '查找影视资料 $done/$total';
  }

  @override
  String watchedMinutes(int minutes) {
    return ' · 已看 $minutes 分钟';
  }

  @override
  String localResource(String progress) {
    return '本机文件（播放时检查访问权限）$progress';
  }

  @override
  String setupResource(String progress) {
    return '需要配置或启用来源$progress';
  }

  @override
  String removeBindingDescription(int count) {
    return '此来源关联 $count 项内容。移除后，只由它找到的条目会失去文件记录、播放进度和媒体资料，原文件会保留。';
  }

  @override
  String disableSourceDescription(int playing, int running) {
    return '正在播放 $playing 项，另有 $running 项请求在处理。已开始的播放可继续，停用后不再接受新请求。设置、收藏和生成的文件会保留。';
  }

  @override
  String deleteSourceDescription(int fileSources, int playing, int running) {
    return '删除后会清除连接设置、登录信息及其 $fileSources 个文件源的文件记录、播放进度和媒体资料。原文件会保留。已开始的 $playing 项播放和 $running 项请求可继续完成。';
  }

  @override
  String deleteNamedSource(String name) {
    return '删除 $name？';
  }

  @override
  String numberedAudioTrack(int id) {
    return '音轨 $id';
  }

  @override
  String remainingTime(String time) {
    return '剩余 $time';
  }

  @override
  String readSpeed(String speed) {
    return '$speed MB/s';
  }

  @override
  String get plRemoteBadge => '远程';

  @override
  String get plRemoteBadgeTip => '经远程访问中转，会消耗服务器流量';

  @override
  String get notVerified => '尚未验证';

  @override
  String get disabled => '已禁用';

  @override
  String get pendingApply => '待应用';

  @override
  String get applied => '已应用';

  @override
  String get applyFailed => '应用失败';

  @override
  String get credentialsMissing => '需要登录';

  @override
  String get credentialsReady => '凭据已保存';

  @override
  String get localSource => '本地文件夹';

  @override
  String get credentialsUnknown => '凭据状态未知';

  @override
  String get screenOrientation => '屏幕方向';

  @override
  String get orientationSystem => '跟随系统';

  @override
  String get orientationPortrait => '竖屏';

  @override
  String get orientationLandscape => '横屏';

  @override
  String get videoRotation => '画面旋转';

  @override
  String get rotationOriginal => '原始方向（0°）';

  @override
  String get sourceReady => '已就绪';

  @override
  String get sourceConnectionFailed => '连接失败';

  @override
  String get sourceInitialized => '等待测试连接';

  @override
  String get sourceSaved => '已保存 · 尚未验证';

  @override
  String get credentialsNotRequired => '无需账号凭据';

  @override
  String get credentialsUnverified => '凭据已保存 · 尚未验证';

  @override
  String get credentialsExpiring => '令牌将在 7 天内到期';

  @override
  String get credentialsExpired => '令牌已到期';

  @override
  String get credentialsRejected => '认证失败 · 请更新凭据';

  @override
  String get credentialsVerified => '连接已验证';

  @override
  String get playbackPosition => '播放进度';

  @override
  String get shadHours => '时';

  @override
  String get shadMinutes => '分';

  @override
  String get shadSeconds => '秒';

  @override
  String get shadPeriod => '时段';

  @override
  String get shadMorning => '上午';

  @override
  String get shadSelectDate => '选择日期';

  @override
  String get shadCut => '剪切';

  @override
  String get shadCopy => '复制';

  @override
  String get shadPaste => '粘贴';

  @override
  String get shadSelectAll => '全选';

  @override
  String get shadDone => '完成';

  @override
  String scanFoundMedia(int n) {
    return '已发现 $n 个媒体文件';
  }

  @override
  String get detailOverview => '简介';

  @override
  String get detailCast => '演员';

  @override
  String get detailDirectors => '导演';

  @override
  String seasonLabel(int n) {
    return '第 $n 季';
  }

  @override
  String episodeLabel(int n) {
    return '第 $n 集';
  }

  @override
  String get detailNoEpisodes => '还没有可播放的剧集。';

  @override
  String get detailExtras => '花絮';

  @override
  String get metadata => '影视信息';

  @override
  String get metadataIdentify => '识别 / 重新匹配';

  @override
  String get metadataImport => '导入同一文件夹里的 NFO 和图片';

  @override
  String get metadataRefresh => '更新已匹配的影视资料';

  @override
  String get metadataSource => '字段来源';

  @override
  String get metadataFilename => '文件名';

  @override
  String get metadataQuery => '作品名称';

  @override
  String get metadataYear => '年份（可选）';

  @override
  String get metadataProviderId => 'TMDB ID（可选）';

  @override
  String get metadataLanguage => '元数据语言';

  @override
  String get metadataToken => 'TMDB 读取访问令牌';

  @override
  String get metadataConfigure => '配置 TMDB';

  @override
  String get metadataPrivacy => '自动识别影视，仅向 TMDB 发送片名、年份、ID 和语言。';

  @override
  String get metadataSaved => 'TMDB 配置已保存';

  @override
  String get metadataCandidates => '选择作品';

  @override
  String get metadataChooseChildren => '选择季和集';

  @override
  String get metadataConfirm => '确认匹配';

  @override
  String get metadataKeepLocks => '已锁定的资料和海报、播放进度及文件版本都会保留。';

  @override
  String get metadataOverview => '简介';

  @override
  String get metadataOriginalTitle => '原名';

  @override
  String get metadataGenres => '类型';

  @override
  String get metadataEdit => '编辑并锁定资料';

  @override
  String get metadataRestore => '恢复自动填写';

  @override
  String get metadataArtwork => '选择海报';

  @override
  String get metadataArtworkLocked => '海报已锁定';

  @override
  String get metadataReset => '重置匹配';

  @override
  String get metadataResetDescription => '清除导入的资料和匹配记录。你修改的内容、锁定的海报和播放数据会保留。';

  @override
  String get metadataClearCache => '清理图片缓存';

  @override
  String get metadataBatch => '导入全库影视信息';

  @override
  String get metadataBatchDone => '全库导入完成，可查看各条目的识别状态。';

  @override
  String get metadataUnmatched => '未找到匹配信息';

  @override
  String get metadataAwaiting => '请选择匹配结果';

  @override
  String get metadataCompleted => '影视信息已保存';

  @override
  String get metadataCancelled => '已取消或中断，保留已保存信息';

  @override
  String get metadataBusy => '正在获取影视信息…';

  @override
  String get metadataNotStarted => '尚未识别';

  @override
  String get metadataFailed => '读取影视信息失败，已有媒体仍可使用。';

  @override
  String get metadataConflict => '影视资料指向不同作品，请选择正确的匹配结果。';

  @override
  String get metadataStale => '查询期间信息已更改，请重新查询。';

  @override
  String get metadataAuth => '请配置有效的 TMDB 读取访问令牌。';

  @override
  String get metadataOffline => '网络请求失败，请联网后重试。';

  @override
  String get metadataPermission => '来源未授权读取此附件。';

  @override
  String get metadataRateLimited => 'TMDB 请求过多，请稍后重试。';

  @override
  String get metadataMissingSource => '来源文件已缺失';

  @override
  String get metadataForgetToken => '移除 TMDB 令牌';

  @override
  String get metadataTokenSaved => '已在本机保存 TMDB 令牌。';

  @override
  String get metadataTokenMissing => '尚未配置 TMDB 令牌。';

  @override
  String get metadataTokenStatusSaved => '已保存';

  @override
  String get metadataTokenStatusMissing => '未配置';

  @override
  String get metadataSearch => '搜索 TMDB';

  @override
  String get aiAssistant => '问问';

  @override
  String get aiPrivacyNotice => '你的消息、选中的上下文和工具结果会发给你设置的模型服务商。';

  @override
  String get aiWelcome => '可以让我查找媒体、继续观看或控制播放。请先配置模型。';

  @override
  String get aiYou => '你';

  @override
  String get aiToolResult => '工具结果';

  @override
  String get aiConfirmAction => '确认这项变更';

  @override
  String get aiApprove => '同意执行';

  @override
  String get aiInputHint => '想看些什么？';

  @override
  String get aiStop => '停止生成';

  @override
  String get aiSend => '发送';

  @override
  String get aiToolFailed => '工具未完成';

  @override
  String get aiConfigureFirst => '请先在模型设置中填写 API 地址、模型名和 API Key。';

  @override
  String get aiSendFailed => '无法发送，请检查输入长度后重试。';

  @override
  String get aiCancelled => '已停止生成，已完成操作会保留。';

  @override
  String get aiTimeout => '请求超时，已完成操作会保留。';

  @override
  String get aiBudgetReached => '已达到本回合上限，已完成结果会保留。';

  @override
  String get aiProviderFailed => '模型请求失败。请检查 API Key、地址和模型。';

  @override
  String get aiInterrupted => '应用关闭时中断，操作不会重新执行。';

  @override
  String aiTokenUsage(int count) {
    return '服务商报告用量：$count tokens';
  }

  @override
  String get aiModelSettings => '模型设置';

  @override
  String get aiProviderDescription => '支持 OpenAI 兼容接口，密钥仅存本机。';

  @override
  String get aiEndpoint => 'API 地址';

  @override
  String get aiModel => '模型名';

  @override
  String get aiApiKey => 'API Key';

  @override
  String get aiKeyRequired => '填写 API Key';

  @override
  String get aiKeySaved => '留空可保留已保存的密钥';

  @override
  String get aiSaveFailed => '保存失败，请检查配置及系统凭据存储权限。';

  @override
  String aiExecuting(String name) {
    return '正在执行 $name…';
  }

  @override
  String get aiAuthenticationFailed => '验证失败。请检查 API Key 和地址是否来自同一家服务商。';

  @override
  String get aiRateLimited => '已达到服务商的请求上限，请稍后重试。';

  @override
  String get aiRequestRateLimited => '请求太频繁，请等一分钟再试。';

  @override
  String get aiDailyQuotaExceeded => '今天的免费额度已用完，请明天再试，或在设置中改用自己的模型服务。';

  @override
  String get aiProviderBusy => '模型服务繁忙，请稍后重试。';

  @override
  String get aiProtocolMismatch => 'API 地址或模型不支持此请求。请查看连接测试结果。';

  @override
  String get aiTextToolCall => '重试后，模型仍把工具调用当成文字回复。请检查模型和 API 是否支持工具调用。';

  @override
  String get metadataAutomaticQueued => '等待自动识别';

  @override
  String get metadataAutomaticWaitingConfig =>
      '添加有效的 TMDB 读取令牌即可自动查找影视资料。仍可导入本地 NFO 和播放。';

  @override
  String get metadataAutomaticRetry => '重试未完成的查找';

  @override
  String metadataAutomaticStatus(
    int queued,
    int running,
    int waiting,
    int failed,
  ) {
    return '后台查找影视资料 · $queued 待处理 · $running 查找中 · $waiting 待选择 · $failed 失败';
  }

  @override
  String get fileSources => '文件源';

  @override
  String get nameFileSource => '为文件源命名';

  @override
  String get fileSourceEnable => '启用';

  @override
  String get fileSourceDisable => '停用';

  @override
  String get fileSourceDisabled => '已停用';

  @override
  String get noFileSources => '还没有文件源，添加一个文件夹开始建立媒体库';

  @override
  String get removeFileSourceConfirm => '移除此文件源？';

  @override
  String get libraryEmptyNoMedia => '没找到媒体。请重新扫描，或检查文件名。';

  @override
  String get chooseFolderDescription => '选择文件夹作为文件源。扫描只把媒体加入库中，不会下载文件。';

  @override
  String get confirmFolder => '使用此文件夹';

  @override
  String get libraryNoFileSources => '还没有文件源。请在「来源」中为连接添加文件夹';

  @override
  String get sourceTabConnections => '连接';

  @override
  String get sourceTabFileSources => '文件源';

  @override
  String get aiNewChat => '新建对话';

  @override
  String get aiChatHistory => '会话历史';

  @override
  String get aiShowMedia => '返回首页内容';

  @override
  String get aiExpandChat => '在首页展开';

  @override
  String get aiLatest => '回到最新';

  @override
  String get aiDraftNext => '正在回复，你可以先编辑下一条消息。';

  @override
  String get aiSuggestMedia => '帮我找一部电影';

  @override
  String get aiSuggestResume => '我上次看到哪里了？';

  @override
  String get aiToolPreparing => '准备执行';

  @override
  String get aiToolRunning => '执行中';

  @override
  String get aiToolWaiting => '等待确认';

  @override
  String get aiToolSucceeded => '已完成';

  @override
  String get aiToolCancelled => '未执行或已取消';

  @override
  String get aiActionExpired => '此操作已失效，请重新选择。';

  @override
  String get aiRemoteImageBlocked => '远程图片未自动加载';

  @override
  String get aiOpenLink => '打开外部链接？';

  @override
  String get aiLinkBlocked => '无法打开此链接';

  @override
  String get aiTaskSubmitted => '已提交任务';

  @override
  String get aiPartialFailure => '部分来源暂不可用';

  @override
  String get aiMoreResults => '还有更多结果，可继续提问查看。';

  @override
  String get aiNoResults => '没有找到匹配内容';

  @override
  String get aiUntitledChat => '新对话';

  @override
  String get aiHistoryEmpty => '还没有会话记录';

  @override
  String get aiReplying => '正在回复…';

  @override
  String get aiToolSummary => '操作及结果来自本机服务';

  @override
  String get aiEarlier => '加载更早消息';

  @override
  String get anonymousHelp => '匿名访问时，用户名和密码都留空';

  @override
  String get s3AccessKey => 'Access Key ID';

  @override
  String get s3SecretKey => 'Secret Access Key';

  @override
  String get s3AnonymousHelp => '公开存储桶可以不填密钥';

  @override
  String get s3Region => '区域（可选，默认 us-east-1）';

  @override
  String get s3PathHint => '存储桶/可选前缀，例如 media/movies';

  @override
  String get remotePathHint => '例如 media/movies，留空为根目录';

  @override
  String get dlnaSearch => '搜索局域网设备';

  @override
  String get dlnaSearching => '正在搜索…';

  @override
  String get dlnaNoDevices => '没有找到媒体服务器，可以手动填写设备描述地址。';

  @override
  String get lanDiscoveryNoServices => '没有在局域网中找到服务，可以手动填写服务地址。';

  @override
  String get dlnaDevice => '设备';

  @override
  String get dlnaAddress => '设备描述地址';

  @override
  String get dlnaAddressHelp => '选择搜索到的设备会自动填写，也可以手动填写。';

  @override
  String get aiOpenExternal => '打开链接';

  @override
  String get serverBrowseAll => '全部';

  @override
  String get serverUnavailable => '无法连接此服务器';

  @override
  String get serverEmpty => '这里还没有内容';

  @override
  String get serverLoadMore => '加载更多';

  @override
  String get localLibrary => '本地媒体库';

  @override
  String get remoteHomeAccess => '家庭远程访问';

  @override
  String get remoteProxy => '服务（frpc proxy）';

  @override
  String get remoteNoProxies => '暂无可用的远程服务，请在“设置 → 共享与同步”加入空间后刷新服务。';

  @override
  String remoteProxyMissing(String name) {
    return '$name（App 未配置此服务）';
  }

  @override
  String get remoteLanAddress => '已配对的局域网 HTTPS 地址';

  @override
  String get remoteLanFingerprint => '局域网服务证书 SHA-256';

  @override
  String get remoteLanIdentityHelp => '通过可信途径确认的 64 位十六进制指纹；服务证书还须通过系统信任校验。';

  @override
  String get remoteAutomatic => '自动：验证局域网后使用，否则走远程';

  @override
  String get remoteLocalOnly => '仅局域网';

  @override
  String get remoteRemoteOnly => '仅远程';

  @override
  String get developerMode => '开发调试';

  @override
  String get developerModeDescription => '显示调试入口。';

  @override
  String get debugToolsSwitch => '调试工具开关';

  @override
  String get developerEntryUnlocked => '已开启开发调试入口';

  @override
  String get developerEntryAlreadyUnlocked => '开发调试入口已开启';

  @override
  String developerUnlockRemaining(int count) {
    return '再点击 $count 次开启开发调试';
  }

  @override
  String get metadataConfigureInSettings => '请在“设置 → TMDB”中配置读取访问令牌后再搜索。';

  @override
  String get scrapeManagement => '已获取的影视资料';

  @override
  String get scrapedCount => '已获取资料的条目';

  @override
  String scrapedCountValue(int count) {
    return '$count 条';
  }

  @override
  String get scrapeStorage => '占用空间';

  @override
  String scrapeStorageDetail(String database, String artwork) {
    return '数据库 $database · 图片缓存 $artwork';
  }

  @override
  String get scrapeLoading => '正在统计…';

  @override
  String get scrapeClear => '清除已获取的影视资料';

  @override
  String get scrapeClearHint => '删除从 TMDB 和 NFO 获取的资料及缓存海报。';

  @override
  String get scrapeClearTitle => '清除已获取的影视资料？';

  @override
  String get scrapeClearDescription =>
      '将永久删除从 TMDB 和 NFO 获取的资料、匹配记录和下载的海报。视频、播放进度、媒体服务器提供的资料和你的修改会保留。已配置 TMDB 时会自动重新查找。';

  @override
  String get scrapeCleared => '已清除影视资料。';

  @override
  String get scrapeClearFailed => '清除失败，请稍后重试。';

  @override
  String get artworkCacheLimit => '图片缓存上限';

  @override
  String get artworkCacheLimitDescription => '超出上限时清理最早下载的图片，保留已锁定图片。';

  @override
  String get metadataProgressDone => '影视资料查找完成';

  @override
  String get edit => '编辑';

  @override
  String get refresh => '刷新';

  @override
  String get addFileSourceShort => '添加文件源';

  @override
  String shelfViewAll(int count) {
    return '全部 · $count';
  }

  @override
  String get recentlyAdded => '最近添加';

  @override
  String get homeFeatured => '片库精选';

  @override
  String get homeHeroDetails => '详情';

  @override
  String get detailResume => '继续播放';

  @override
  String detailResumeEpisode(int season, int episode) {
    return '继续播放 S$season · E$episode';
  }

  @override
  String get detailMovieParts => '电影分段';

  @override
  String moviePartNumber(int number) {
    return '第 $number 段';
  }

  @override
  String detailPlayEpisode(int season, int episode) {
    return '播放 S$season · E$episode';
  }

  @override
  String detailMinutesLeft(int n) {
    return '还剩 $n 分钟';
  }

  @override
  String detailVersionTag(String tag) {
    return '版本 · $tag';
  }

  @override
  String get detailStarring => '主演';

  @override
  String get detailSource => '来源';

  @override
  String get detailMore => '更多';

  @override
  String get tvShows => '电视剧';

  @override
  String seasonCount(int n) {
    return '共$n季';
  }

  @override
  String seasonEpisodeShort(int season, int episode) {
    return '第$season季 第$episode集';
  }

  @override
  String get detailCastAndCrew => '演职人员';

  @override
  String get detailGenres => '风格';

  @override
  String get detailCollection => '系列电影';

  @override
  String get detailVersions => '版本';

  @override
  String get detailViewAll => '查看全部';

  @override
  String get detailScrollStart => '回到开头';

  @override
  String get detailScrollEnd => '跳到末尾';

  @override
  String detailEpisodeCount(int count) {
    return '共 $count 集';
  }

  @override
  String detailMovieCount(int n) {
    return '共 $n 部';
  }

  @override
  String detailRuntime(int n) {
    return '$n 分钟';
  }

  @override
  String get markWatched => '标记为已看';

  @override
  String get markUnwatched => '标记为未看';

  @override
  String get aiMore => '更多';

  @override
  String get aiGreeting => '今晚想看什么？';

  @override
  String get aiSuggestTonight => '推荐一部今晚看的电影';

  @override
  String get aiSuggestContinue => '继续看上次没看完的';

  @override
  String get aiSuggestSciFi => '我的片库里有哪些科幻片？';

  @override
  String get aiTestConnection => '测试连接';

  @override
  String get aiCheckingConnection => '正在测试连接…';

  @override
  String get aiConnectionOk => '测试通过，尚未保存生效。请点击保存以应用配置。';

  @override
  String get aiConnectionOkNoTools => '测试通过（暂不支持工具调用），尚未保存生效。请点击保存以应用配置。';

  @override
  String get aiInvalidSettings => '请填写有效的 HTTPS API 地址和模型名。';

  @override
  String get remoteConnectionMode => '连接方式';

  @override
  String get ffmpegSnapshotDebug => 'FFmpeg 截图调试';

  @override
  String get ffmpegSnapshotAgain => '再截一张';

  @override
  String ffmpegSnapshotAt(String time, String duration) {
    return '截图时间点 $time / $duration';
  }

  @override
  String ffmpegSnapshotFailed(String reason) {
    return '截图失败（$reason）。';
  }

  @override
  String get ffmpegUnavailable => '此构建未包含 FFmpeg 媒体处理模块。';

  @override
  String get asrDebugTitle => '音频与字幕调试';

  @override
  String get asrChooseEpisode => '选择单集';

  @override
  String get asrSectionResource => '当前资源';

  @override
  String get asrSectionInput => '输入选择';

  @override
  String get asrSectionBackend => '识别方式';

  @override
  String get asrSectionActions => '操作';

  @override
  String get asrSectionStatus => '执行状态';

  @override
  String get asrSectionAudio => '音频结果';

  @override
  String get asrSectionSubtitles => '字幕结果';

  @override
  String get asrSectionDebug => '调试信息';

  @override
  String get asrTitle => '剧名';

  @override
  String get asrEpisode => '季/集';

  @override
  String get asrVersion => '媒体版本';

  @override
  String get asrDuration => '时长';

  @override
  String get asrUnknown => '未知';

  @override
  String get asrStart => '开始（秒或 分:秒）';

  @override
  String get asrEnd => '结束（秒或 分:秒）';

  @override
  String get asrWhole => '整集';

  @override
  String get asrRangeHint => '默认处理前 60 秒。需要全部处理时，请勾选「整集」。';

  @override
  String get asrWholeUnavailable => '暂时读不到时长，请选择要处理的片段。';

  @override
  String get asrRangeInvalid => '结束时间要晚于开始时间，并且不能超过视频时长。';

  @override
  String asrChannels(int n) {
    return '$n 声道';
  }

  @override
  String get asrNotDecodable => '无法解码';

  @override
  String get asrEmbedded => '本机识别';

  @override
  String get asrHttp => 'HTTP 服务';

  @override
  String get asrNoBackends => '请先设置语音识别服务或模型。';

  @override
  String get asrChecking => '检查中…';

  @override
  String asrBackendReady(String engine, String revision) {
    return '可用 · $engine · 模型 $revision';
  }

  @override
  String asrBackendUnavailable(String reason) {
    return '不可用：$reason';
  }

  @override
  String get asrExtractOnly => '仅提取音频';

  @override
  String get asrExtractAndTranscribe => '提取音频并生成字幕';

  @override
  String get asrStagePreparing => '准备媒体';

  @override
  String get asrStageExtracting => '正在提取音频';

  @override
  String get asrStageUploading => '上传';

  @override
  String get asrStageQueued => '排队';

  @override
  String get asrStageTranscribing => '正在识别语音';

  @override
  String get asrStageFormatting => '正在生成字幕';

  @override
  String get asrCancelling => '取消中…';

  @override
  String get asrCancelled => '已取消';

  @override
  String get asrSucceeded => '已完成';

  @override
  String asrFailed(String reason) {
    return '失败：$reason';
  }

  @override
  String get asrAudioTrack => '实际音轨';

  @override
  String get asrAudioFormat => '格式';

  @override
  String get asrAudioSize => '大小';

  @override
  String get asrAudioReused => '使用相同设置下已提取的音频';

  @override
  String get asrNoSpeech => '此区间未识别到语音。';

  @override
  String get asrWholeResult => '整集';

  @override
  String asrPartialResult(String start, String end) {
    return '所选片段：$start – $end';
  }

  @override
  String get asrSave => '保存字幕';

  @override
  String get asrExport => '导出…';

  @override
  String get asrExported => '已导出。';

  @override
  String get asrSaved => '已保存，请在字幕列表里选择标有「识别」的字幕。';

  @override
  String get asrSavedPartial => '片段字幕已保存，请在字幕列表里选择标有「识别」的字幕。';

  @override
  String get asrSaveHint => '离开前请先保存，字幕会单独添加。已有字幕和当前播放不变。';

  @override
  String get asrTaskId => '任务 ID';

  @override
  String get asrBackendLabel => '后端';

  @override
  String get asrModel => '模型';

  @override
  String get asrEngine => '引擎';

  @override
  String get asrLanguage => '语言（auto / zh / en …）';

  @override
  String get asrRemoteJob => '远端任务';

  @override
  String get asrError => '错误';

  @override
  String get asrContinue => '继续';

  @override
  String get asrWholeTitle => '处理整部影片？';

  @override
  String asrWholeBody(String duration, String size) {
    return '时长 $duration，音频约 $size。生成字幕可能需要一些时间。';
  }

  @override
  String get asrUploadTitle => '上传音频到识别服务？';

  @override
  String asrUploadBody(String host, String range, String insecure) {
    return '将上传 $range 的音频到 $host。$insecure';
  }

  @override
  String get asrUploadInsecure => '服务使用 HTTP，音频传输不加密。';

  @override
  String get asrUploadAllow => '允许上传';

  @override
  String get asrUploadAuthorized => '已授权上传';

  @override
  String get asrErrorNoAudio => '这个文件没有音轨。';

  @override
  String get asrErrorDurationUnknown => '时长未知。';

  @override
  String get asrErrorModelMissing => '模型未安装。';

  @override
  String get asrErrorEngineUnavailable => '这个版本不支持本机语音识别。';

  @override
  String get asrErrorUnreachable => '连不上识别服务。';

  @override
  String get asrErrorUnauthorized => '服务验证失败。请检查访问令牌。';

  @override
  String get asrErrorUploadConsent => '尚未授权上传到该服务。';

  @override
  String get asrErrorTls => '无法验证服务证书。';

  @override
  String get asrErrorRemoteStream => '该来源暂不支持本机读取。';

  @override
  String get asrErrorTrackChanged => '文件变了，请重新选择音轨。';

  @override
  String get asrSettingsTitle => '语音识别';

  @override
  String get asrModelFooter => '请先下载模型，检查通过后即可使用。';

  @override
  String get asrModelDownload => '下载';

  @override
  String asrModelDownloading(String done, String total) {
    return '下载中 $done / $total';
  }

  @override
  String get asrModelDownloadFailed => '下载失败或文件校验未通过。';

  @override
  String get asrModelImport => '导入模型文件…';

  @override
  String get asrModelImportRejected => '模型文件的大小或校验值不匹配。';

  @override
  String get asrModelInstalled => '已安装';

  @override
  String get asrModelInUse => '已安装 · 使用中';

  @override
  String get asrModelNotInstalled => '未安装';

  @override
  String get asrModelUse => '使用';

  @override
  String get asrModelRemove => '删除';

  @override
  String get asrServicesTitle => '识别服务';

  @override
  String get asrAddService => '添加 HTTP 服务';

  @override
  String get asrEditService => '编辑服务';

  @override
  String get asrRemoveService => '删除';

  @override
  String get asrServicePrivacy => '经你允许后上传音频，不含视频链接或 NAS 凭据。';

  @override
  String get asrServiceName => '名称';

  @override
  String get asrServiceUrl => '服务地址';

  @override
  String get asrServiceToken => '访问令牌';

  @override
  String get asrServiceUrlInvalid => '请输入不含凭据的 https:// 地址（仅在下方允许时可用 http://）。';

  @override
  String get asrServiceInvalid => '请检查模型与语言。';

  @override
  String get asrAllowHttp => '允许未加密 HTTP（仅局域网）';

  @override
  String get asrAllowHttpHint => '音频将以明文传输。HTTPS 证书校验不会被关闭。';

  @override
  String get asrInstallModel => '安装或选择模型';

  @override
  String get asrRecheck => '重新检查';

  @override
  String asrTranscribeBlocked(String reason) {
    return '暂不能识别：$reason';
  }

  @override
  String get embeddedSubtitles => '内嵌字幕';

  @override
  String get externalSubtitles => '外部字幕';

  @override
  String get recognizedSubtitles => '识别字幕';

  @override
  String get recognizedSubtitleBadge => '识别';

  @override
  String recognizedSubtitleTitle(String time) {
    return '保存于 $time';
  }

  @override
  String recognizedSubtitlePartial(String start, String end) {
    return '部分 $start–$end';
  }

  @override
  String get recognizedSubtitleFull => '整集';

  @override
  String get addSourceConnection => '添加连接';

  @override
  String get sourcesDescription => '连接服务器、网盘或文件夹。';

  @override
  String sourceActions(String name) {
    return '$name 的操作';
  }

  @override
  String get browseSourceFiles => '浏览文件';

  @override
  String get sourceAwaitingVerification => '待验证';

  @override
  String sourceFileCount(int count) {
    return '$count 个文件源';
  }

  @override
  String get sourceRootFolder => '根目录';

  @override
  String get rescanFileSource => '重新扫描';

  @override
  String plAbASet(String time) {
    return '已设置 A 点 $time';
  }

  @override
  String get plAbClear => '清除 A-B 循环';

  @override
  String get plAbCleared => '已清除 A-B 循环';

  @override
  String get plAbLoop => 'A-B 循环';

  @override
  String plAbLooping(String a, String b) {
    return '循环 $a – $b';
  }

  @override
  String get plAbSetA => '设置 A 点';

  @override
  String get plAbSetB => '设置 B 点';

  @override
  String get plAdvancedTools => '高级工具行';

  @override
  String get plAspectDefault => '默认';

  @override
  String get plAspectRatio => '宽高比';

  @override
  String get plAudioDelay => '音频延迟';

  @override
  String plBoosting(String speed) {
    return '$speed 快进中 · 松手恢复';
  }

  @override
  String get plDelayHint => '正值表示声音或字幕延后。';

  @override
  String get plExitFullscreen => '退出全屏';

  @override
  String get plFaster => '加速';

  @override
  String get plFitBest => '最佳适配';

  @override
  String get plFitFill => '填充';

  @override
  String get plFitMode => '画面尺寸';

  @override
  String get plFitOriginal => '原始尺寸';

  @override
  String get plFullscreen => '全屏';

  @override
  String get plGo => '跳转';

  @override
  String get plInfo => '信息';

  @override
  String get plInfoDuration => '时长';

  @override
  String get plInfoResolution => '分辨率';

  @override
  String get plInfoTitle => '标题';

  @override
  String get plJumpBackMedium => '后退 1 分钟';

  @override
  String get plJumpExtraShort => '跳转 3 秒';

  @override
  String get plJumpForwardMedium => '前进 1 分钟';

  @override
  String get plJumpLong => '跳转 5 分钟';

  @override
  String plJumpSeconds(String seconds) {
    return '$seconds 秒';
  }

  @override
  String get plJumpToTime => '跳到时间';

  @override
  String get plJumpToTimeInvalid => '请输入时间，例如 1:23:45 或 12:30。';

  @override
  String get plLoadSubtitle => '加载外部字幕…';

  @override
  String get plLockShort => '锁定';

  @override
  String get plMediaInfo => '媒体信息';

  @override
  String get plMenuAudio => '音频';

  @override
  String get plMenuPlayback => '播放';

  @override
  String get plMenuSubtitle => '字幕';

  @override
  String get plMenuVideo => '视频';

  @override
  String get plMenuView => '视图';

  @override
  String get plMute => '静音';

  @override
  String get plMuted => '已静音';

  @override
  String get plNextAudioTrack => '下一音轨';

  @override
  String get plNextSubtitle => '下一字幕';

  @override
  String get plNormalSpeed => '恢复正常速度';

  @override
  String get plOrientationShort => '方向';

  @override
  String get plPicture => '画面';

  @override
  String get plPictureAndSound => '画面与声音';

  @override
  String get plInvertColors => '画面反相';

  @override
  String get plInvertColorsOn => '开启';

  @override
  String get plInvertColorsOff => '关闭';

  @override
  String get plInvertColorsUnavailable => '不可用';

  @override
  String get plInvertColorsFailed => '无法切换画面反相。';

  @override
  String get plRepeatMode => '重复模式';

  @override
  String get plRepeatOff => '不重复';

  @override
  String get plRepeatOne => '单项循环';

  @override
  String get plReset => '重置';

  @override
  String get plSettingsAndEffects => '设置与效果';

  @override
  String get plShortcuts => '快捷键';

  @override
  String plShortcutJump(String time) {
    return '跳转 $time';
  }

  @override
  String get plSpeedFine => '倍速微调';

  @override
  String get plPreviousSubtitle => '上一字幕';

  @override
  String get plShortcutFocus => '下一个控件';

  @override
  String get plShortcutClose => '关闭或返回一层';

  @override
  String get plShortcutTimeline => '时间轴（先用 Tab 聚焦）';

  @override
  String get plShortcutPreview => '预览位置';

  @override
  String get plShortcutEnds => '预览开头 / 结尾';

  @override
  String get plShortcutCommit => '跳到预览位置';

  @override
  String get plShortcutDiscard => '取消预览';

  @override
  String get plShowPosition => '显示当前位置';

  @override
  String get plSleepEndOfItem => '本集结束后';

  @override
  String get plSleepFinished => '睡眠定时已暂停播放';

  @override
  String plSleepMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get plSleepOff => '关闭';

  @override
  String get plSleepShort => '睡眠';

  @override
  String get plSleepTimer => '睡眠定时';

  @override
  String get plSlideToUnlock => '向右滑动解锁';

  @override
  String get plSlower => '减速';

  @override
  String get plSnapshot => '截图';

  @override
  String get plSnapshotFailed => '截图保存失败';

  @override
  String plSnapshotSaved(String path) {
    return '截图已保存：$path';
  }

  @override
  String get plSnapshotSavedToPhotos => '截图已保存到相册';

  @override
  String get plSnapshotPhotosDenied =>
      '没有保存到相册的权限。请在系统设置中允许 OpenPlayX 添加照片，然后重试。';

  @override
  String get plSpeedShort => '倍速';

  @override
  String get plStatistics => '统计信息';

  @override
  String get plStatsAudio => '音频块 播放/丢失';

  @override
  String get plStatsDemux => '解复用码率';

  @override
  String get plStatsDecoding => '视频解码';

  @override
  String get plDecodingHardware => '硬解';

  @override
  String get plDecodingSoftware => '软解';

  @override
  String get plDecodingUnknown => '暂未获取';

  @override
  String get plStatsFrames => '帧 显示/丢失';

  @override
  String get plStatsInput => '输入码率';

  @override
  String get plStatsOverlay => '统计浮层';

  @override
  String get plStatsRead => '读取速度';

  @override
  String get plStop => '停止';

  @override
  String get plSubtitleDelay => '字幕延迟';

  @override
  String get plSync => '同步';

  @override
  String get plTimeTooltip => '单击切换剩余时间，双击跳到时间';

  @override
  String get plToggleControls => '显示/隐藏控制层';

  @override
  String get plToggleSubtitles => '字幕开关';

  @override
  String get plTrackAudio => '音频';

  @override
  String get plTracks => '音轨与字幕';

  @override
  String get plTracksShort => '音轨字幕';

  @override
  String get plTrackSubtitle => '字幕';

  @override
  String get plTrackVideo => '视频';

  @override
  String get plUnsupported => '当前播放器不支持';

  @override
  String get plZoom => '缩放';

  @override
  String get plZoomOriginal => '原始';

  @override
  String get plMenuPlaybackControl => '播放控制';

  @override
  String plBoostingShort(String speed) {
    return '$speed 快进中';
  }

  @override
  String get plSeekWaiting => '正在定位…';

  @override
  String get plSeekBuffering => '正在缓冲…';

  @override
  String get plSeekFailed => '定位失败';

  @override
  String get plSeekTimedOut => '定位超时';

  @override
  String get plTooSlow => '当前设备可能无法流畅播放这么高清的视频，建议换用码率更低的版本，或性能更强的设备。';

  @override
  String plTooSlowSwitch(String quality) {
    return '切换到 $quality';
  }

  @override
  String get plTooSlowSwitchLighter => '切换到更低码率版本';

  @override
  String get plLayerNotice => '这部影片带有杜比视界增强层（FEL），这台设备没有合成它，正在播放主画面。';

  @override
  String get plLayerNoticeNever => '不再提醒';

  @override
  String get plLayerNoticeOff => '已关闭这项提醒，可在“设置 > 播放器”中重新打开';

  @override
  String get plStatsLayer => '杜比视界增强层';

  @override
  String get plStatsLayerCombined => '已合成';

  @override
  String get plStatsLayerMissing => '未合成';

  @override
  String get plPrefLayerNotice => '杜比视界增强层提醒';

  @override
  String get plPrefLayerNoticeHint => '影片的增强层（FEL）没有合成时，提示一次。';

  @override
  String get plTooSlowDismiss => '知道了';

  @override
  String get plTooSlowFailed => '无法切换版本';

  @override
  String plSeekDone(String time) {
    return '已定位到 $time';
  }

  @override
  String get plPreciseSeek => '精细定位';

  @override
  String get plSeekReleaseToCancel => '松手取消定位';

  @override
  String get plSeekOrigin => '原来的位置';

  @override
  String get plAtStart => '已到开头';

  @override
  String get plAtEnd => '已到结尾';

  @override
  String get plSwipeUpToLock => '上滑锁定';

  @override
  String plSpeedLocked(String speed) {
    return '已锁定 $speed';
  }

  @override
  String get plExternalSubtitleShort => '+ 外部字幕';

  @override
  String get listSeparator => '、';

  @override
  String get remoteAccess => '远程访问';

  @override
  String get remoteHomeAndRoutes => '家庭与连接线路';

  @override
  String get remoteImportTitle => '导入远程配置';

  @override
  String get remoteImportFooter => '粘贴 Relay 导出的 App 配置，导入后立即生效。';

  @override
  String get remoteImportPlaceholder => 'App 配置 JSON';

  @override
  String get remoteImport => '导入';

  @override
  String get remoteImporting => '正在导入…';

  @override
  String get remoteImported => '已导入并生效。';

  @override
  String get remoteClearConfirmTitle => '清空远程配置？';

  @override
  String get remoteClearConfirmMessage => '清空本机的远程配置与凭据，重新导入后可恢复远程访问。';

  @override
  String get remoteClear => '清空';

  @override
  String get remoteClearing => '正在清空…';

  @override
  String get remoteCleared => '已清空远程配置。';

  @override
  String get remoteNotImported => '尚未导入';

  @override
  String get remoteNotImportedHint => '点击“导入”添加远程配置。';

  @override
  String get remoteServerName => '服务器名称';

  @override
  String get remoteCredentials => '认证凭据';

  @override
  String get remoteCredentialsSecure => '已保存在系统安全存储';

  @override
  String get remoteProxyUnused => '未被来源使用';

  @override
  String remoteProxyUsedBy(String sources) {
    return '来源：$sources';
  }

  @override
  String remoteProxyPort(int port) {
    return '端口 $port';
  }

  @override
  String get remoteConnectionDetails => '连接详情';

  @override
  String get remoteRelayServer => 'Relay 服务器';

  @override
  String get remoteRelayFooter => '整个 App 共用此连接；认证凭据保存在系统安全存储。';

  @override
  String get remoteAvailableServices => '可用服务';

  @override
  String get remoteAvailableServicesFooter =>
      '服务由当前空间提供，可在“编辑媒体源 → 家庭远程访问”中选择。';

  @override
  String get remoteNeedsAttention => '需要处理';

  @override
  String get remoteSourceProxyMissing => '当前空间无法远程访问此服务。';

  @override
  String get statusConfigured => '已配置';

  @override
  String get statusNotConfigured => '未配置';

  @override
  String get statusAvailable => '可用';

  @override
  String get statusUnavailable => '不可用';

  @override
  String get plgGroupModel => '模型';

  @override
  String get plgGroupExternal => '外部能力';

  @override
  String get plgGroupBuiltIn => '内置能力';

  @override
  String get plgGroupModelDescription => '配置 Agent 使用的模型';

  @override
  String get plgGroupExternalDescription => '自部署或云端服务，由你添加';

  @override
  String get plgGroupBuiltInDescription => '随 App 提供，默认全部开放';

  @override
  String plgCount(int count) {
    return '$count 项';
  }

  @override
  String extToolCount(int count) {
    return '$count 个工具';
  }

  @override
  String plgInstanceCount(int count) {
    return '$count 个连接';
  }

  @override
  String get plgExternalHint => '填写地址和令牌，自动识别并配置服务';

  @override
  String get plgExternalEmpty => '还没有配置外部服务';

  @override
  String get extConfigureTitle => '配置外部能力';

  @override
  String plgBuiltInHint(int count) {
    return '共 $count 项内置能力。内置支持表示应用已具备该能力，远程来源仍需验证连接后才确认可用。';
  }

  @override
  String plgShowUnconfigured(int count) {
    return '显示 $count 项未配置';
  }

  @override
  String get plgHideUnconfigured => '收起未配置';

  @override
  String get plgNoneConfigured => '尚未配置任何能力';

  @override
  String plgGroupEmpty(String group) {
    return '暂无$group';
  }

  @override
  String get plgNoAssistant => '此构建未接入 AI 助手';

  @override
  String get plgSelectForDetail => '选择一项查看详情';

  @override
  String get plgDeviceUnsupported => '当前设备不支持';

  @override
  String get plgTemporarilyUnavailable => '暂不可用';

  @override
  String get plgDisabled => '插件已停用';

  @override
  String plgDisableConfirmTitle(String name) {
    return '停用「$name」？';
  }

  @override
  String get plgImpactIntro => '停用后立即阻止新的调用；实例配置、已生成的字幕和历史记录都会保留。';

  @override
  String plgImpactPlaying(int count) {
    return '$count 个正在播放的会话会继续到播放结束后再释放连接。';
  }

  @override
  String plgImpactRunning(int count) {
    return '$count 个进行中的请求会在完成后释放。';
  }

  @override
  String plgImpactInstances(String instances) {
    return '受影响的实例：$instances。';
  }

  @override
  String get actionFailedRetry => '操作失败，请重试。';

  @override
  String get plgUnavailableReason => '不可用原因';

  @override
  String get plgSwitch => '插件开关';

  @override
  String get plgSwitchOn => '允许新的调用';

  @override
  String get plgSwitchOff => '已阻止新的调用；实例配置保留';

  @override
  String get plgLocation => '执行位置';

  @override
  String get plgLocationDevice => '在本机运行';

  @override
  String get plgLocationNetwork => 'App 在本机连接你配置的存储服务';

  @override
  String get plgLocationSelfHosted => 'App 在本机运行适配器，实际工作在你配置的服务器上进行';

  @override
  String get plgLocationCloudApi => 'App 在本机调用云端 API';

  @override
  String get plgDependencies => '依赖';

  @override
  String plgDependency(String name, String status) {
    return '$name（$status）';
  }

  @override
  String get plgCapabilities => '能力';

  @override
  String get plgCapabilitiesFooter => '只列出此插件真实实现的方法；未实现的能力不会显示。';

  @override
  String plgInstancesTitle(int count) {
    return '连接（$count 个）';
  }

  @override
  String plgInstanceBusy(int playing, int running) {
    return '使用中：播放 $playing · 请求 $running';
  }

  @override
  String get plgNoInstances => '暂无连接';

  @override
  String get plgOpenSettings => '打开设置';

  @override
  String get plgManageSources => '管理连接';

  @override
  String get plgRuntime => '运行状态与诊断';

  @override
  String plgRevisions(String saved, String applied) {
    return '已保存修订 $saved · 实际生效 $applied';
  }

  @override
  String get plgNotApplied => '尚未生效';

  @override
  String get plgPendingApply => '新配置待生效，旧修订仍在服务进行中的调用';

  @override
  String plgActivity(int playing, int running) {
    return '活动播放 $playing · 进行中请求 $running';
  }

  @override
  String plgLastError(String code) {
    return '最近错误：$code';
  }

  @override
  String get plgRefreshStatus => '刷新状态';

  @override
  String get plgCopyDiagnostics => '复制脱敏诊断信息';

  @override
  String get plgCopyDiagnosticsHint => '不含地址、账号、路径或密钥';

  @override
  String get plgDiagnosticsCopied => '已复制诊断信息';

  @override
  String get extConnectionOk => '连接正常';

  @override
  String extRemoveConfirmTitle(String name) {
    return '移除「$name」？';
  }

  @override
  String get extRemoveConfirmMessage => '移除后，App 会清除服务地址和令牌，服务器上的数据会保留。';

  @override
  String get extNeedsRecheck => '刷新工具列表后可用';

  @override
  String extToolAiUnavailable(String problem) {
    return 'AI 暂不可用：$problem';
  }

  @override
  String get extToolNeedsConfirm => '调用前需要你确认';

  @override
  String get extAiServiceUnavailable => '服务当前不可用，AI 暂时无法调用';

  @override
  String get extAiNeedsRecheck => '选择「刷新工具列表」获取工具详情。';

  @override
  String extAiSummary(int usable, int total) {
    return 'AI 可使用 $usable / $total 个工具。会做出更改的操作需先确认。';
  }

  @override
  String get extRemoved => '这个外部能力已移除';

  @override
  String extVersion(String version) {
    return '版本 $version';
  }

  @override
  String get extAiCalls => 'AI 调用';

  @override
  String extToolsTitle(int count) {
    return '工具（$count 个）';
  }

  @override
  String get extNoTools => '没有工具';

  @override
  String get extRecheck => '刷新工具列表';

  @override
  String get extCheckAccess => '检查服务访问权限';

  @override
  String get extConnecting => '正在连接并识别…';

  @override
  String extAdded(String name) {
    return '已添加「$name」';
  }

  @override
  String get extConfigureFooter => '填写服务地址和访问令牌，App 会通过 MCP 获取工具列表。';

  @override
  String get extOfficialProviders => '官方服务';

  @override
  String get extOfficialTvmaze => '查询剧集和下一集播出时间，查询内容直接发送给 TVmaze。';

  @override
  String get extOfficialAnilist => '查询公开动漫资料，查询内容直接发送给 AniList。';

  @override
  String get extOfficialTavily => '使用自己的 Tavily Key 和额度进行联网搜索。';

  @override
  String get extOfficialEnable => '启用';

  @override
  String get extOfficialConnectTavily => '连接 Tavily';

  @override
  String get extOfficialGetKey => '获取 API Key';

  @override
  String get extOfficialKey => 'Tavily API Key';

  @override
  String get extOfficialKeyNotice =>
      'OpenPlayX 仅在本次运行期间保留 API Key。完全退出 App 后，如需再次使用自定义 Tavily，请重新输入。验证会发起一次 Tavily 搜索，可能消耗账户额度。';

  @override
  String get tavilyGetKeyStep => '1. 获取 Tavily API Key';

  @override
  String get tavilyGetKeyStepHint => '在浏览器登录 Tavily 控制台，复制你的 API Key。';

  @override
  String get tavilyConnectStep => '2. 粘贴密钥并连接';

  @override
  String get tavilyConnectStepHint => '将 API Key 粘贴到上方输入框，再点击「验证并连接」。';

  @override
  String get extOfficialVerify => '验证并连接';

  @override
  String get extOfficialQuota => '已达到服务的请求上限或用量额度，请稍后再试。';

  @override
  String get extOfficialUpdateKey => '更新 API Key';

  @override
  String get extOfficialEnableTvmaze => '启用 TVmaze';

  @override
  String get extOfficialEnableAnilist => '启用 AniList';

  @override
  String get extOfficialSearchTvmaze => '查询 TVmaze';

  @override
  String get extOfficialSearchAnilist => '查询 AniList';

  @override
  String get extOfficialSearchTavily => '搜索 Tavily';

  @override
  String get extPresets => '预置能力';

  @override
  String get extPresetHint => '点按即可添加，无需填写地址和令牌';

  @override
  String get extServiceAddress => '服务地址';

  @override
  String get extAccessToken => '访问令牌';

  @override
  String get extNameOptional => '名称（可选）';

  @override
  String get extDetected => '识别结果';

  @override
  String get extTools => '工具';

  @override
  String get extConnect => '连接并识别';

  @override
  String get scanStatusPending => '待扫描';

  @override
  String get scanStatusScanning => '扫描中';

  @override
  String get scanStatusDone => '扫描完成';

  @override
  String get scanStatusFailed => '扫描失败';

  @override
  String get scanStatusInterrupted => '扫描中断';

  @override
  String get scanRescanHint => '请重新扫描';

  @override
  String get libraryDbTooNew => '媒体库版本较新，请升级应用';

  @override
  String get errConfigUnknownFields => '配置包含未知字段，原始配置必须保留。';

  @override
  String get errRemoteKinds => '远程访问支持 Jellyfin、Emby、Plex、SMB、WebDAV 和 SFTP。';

  @override
  String get errRemoteProtocolMismatch => '远程服务协议不匹配；SMB 当前仅支持远程模式。';

  @override
  String get errConfigVersionNoOverwrite => '配置版本不兼容，不能覆盖保存。';

  @override
  String get errAddressRequired => '请填写地址。';

  @override
  String get errTimeoutConcurrency => '请求超时须为 1–120 秒，并发须为 1–8。';

  @override
  String get errScopeCount => '至少设置一个访问范围，范围和排除项最多各 100 条。';

  @override
  String get errScopeRelative => '访问范围和排除项须为根目录内的相对路径，不允许 .. 或绝对路径。';

  @override
  String get errBrowseModeUnsupported => '此插件不支持该浏览方式。';

  @override
  String get errNoSearchIndex => '此插件尚未提供搜索或后台索引能力。';

  @override
  String get errLibraryNoDirPolicy => '媒体库来源暂不支持文件目录策略。';

  @override
  String get errChooseLocalFolder => '请选择本地文件夹。';

  @override
  String get errAddressRelativeSegments => '地址不能包含相对路径片段。';

  @override
  String get errInvalidServerAddress => '请输入有效的服务器地址，凭据请填在单独字段。';

  @override
  String get errSmbAddressFormat => 'SMB 使用标准 445 端口：smb://主机/共享名/可选目录。';

  @override
  String errUserIdRequired(String kind) {
    return '请填写 $kind 用户 ID。';
  }

  @override
  String get errSftpUsernameRequired => '请填写 SFTP 用户名。';

  @override
  String get errServerAddressRequired => '请填写服务器地址。';

  @override
  String get errInvalidHost => '请输入有效的 IP、主机名或服务器地址。';

  @override
  String get errPortRange => '端口须为 1–65535。';

  @override
  String get errSmbPort =>
      '当前仅支持 SMB 标准 445 端口，请使用不带自定义端口的地址，例如 192.168.1.10 或 smb://192.168.1.10/Movies。';

  @override
  String get errPathDots => '路径不能包含 . 或 ..。';

  @override
  String get errSignInFailed => '登录失败，请检查账号和密码或重新授权。';

  @override
  String get errAddressRedirected => '地址发生跳转，请填写服务器的实际入口。';

  @override
  String get errCannotConnectService => '无法连接服务，请检查地址和网络。';

  @override
  String get errConnectTimeout => '连接超时，请重试。';

  @override
  String errKindUsernameRequired(String kind) {
    return '请填写 $kind 用户名。';
  }

  @override
  String get errNoValidSignIn => '服务器未返回有效的登录结果。';

  @override
  String get errPlexSessionExpired => '登录已过期，请重新登录 Plex。';

  @override
  String get errPlexServerUnreachable => '无法连接这台 Plex 服务器，请确认服务器在线。';

  @override
  String errDlnaHttp(int status) {
    return 'DLNA 设备请求失败（HTTP $status）。';
  }

  @override
  String get errDlnaForeignHost => 'DLNA 设备返回了其他主机的地址。';

  @override
  String get errDlnaNotMediaServer => '该设备不是媒体服务器（没有内容目录服务）。';

  @override
  String get errChooseFolder => '请选择文件夹。';

  @override
  String get untitled => '未命名';

  @override
  String get errChooseVideoOrAudio => '请选择视频或音频。';

  @override
  String get errNoPlayableAddress => '此项目没有可播放的地址。';

  @override
  String get plexPartMedia => '媒体';

  @override
  String get errPathOutsideRoot => '路径超出配置的根目录。';

  @override
  String get errOutsideScope => '此连接没有权限访问这个文件夹。';

  @override
  String get errAttachmentTooLarge => '附件过大';

  @override
  String errServiceAccessDenied(String service, int status) {
    return '$service 拒绝访问（HTTP $status），请检查用户名和密码。';
  }

  @override
  String get errFileNotFound => '文件或文件夹不存在。';

  @override
  String errServiceRequestFailed(String service, int status) {
    return '$service 请求失败（HTTP $status）。';
  }

  @override
  String get errFtpRefused => 'FTP 服务器拒绝连接。';

  @override
  String get errFtpLogin => 'FTP 登录失败，请检查用户名和密码。';

  @override
  String get errFtpNoBinary => 'FTP 服务器不支持二进制传输。';

  @override
  String get errPathChars => '路径包含不支持的字符。';

  @override
  String get errFtpNoPassive => 'FTP 服务器不支持被动模式。';

  @override
  String get errFolderNotFoundOrDenied => '文件夹不存在或无权访问。';

  @override
  String get errFtpList => 'FTP 无法列出文件夹。';

  @override
  String get errFtpNoResume => 'FTP 服务器不支持断点续传，无法拖动进度。';

  @override
  String get errFtpRead => '无法读取该 FTP 文件。';

  @override
  String get errFtpNoSize => 'FTP 服务器未返回文件大小，无法播放。';

  @override
  String get errSftpLogin => 'SFTP 登录失败，请检查用户名和密码。';

  @override
  String get errSftpDisabled => '服务器未启用 SFTP。';

  @override
  String get errPathDenied => '没有权限访问该路径。';

  @override
  String get errSftpRequest => 'SFTP 请求失败。';

  @override
  String get errSftpConnect => 'SFTP 连接失败。';

  @override
  String get errSftpPlay => '无法播放该 SFTP 文件。';

  @override
  String get errChooseFile => '请选择文件。';

  @override
  String get errConnectionClosed => '连接已关闭。';

  @override
  String get errUnsafeResourceUrl => '媒体服务返回了不安全的资源地址。';

  @override
  String errMediaServerHttp(int status) {
    return '媒体服务请求失败（HTTP $status），请检查地址和凭据。';
  }

  @override
  String get errServerArtworkUnavailable => '服务端图片不可用';

  @override
  String get errImageTooLarge => '图片过大';

  @override
  String get errNoPlayableVersion => '此媒体没有可播放版本。';

  @override
  String get errReselectVersion => '请返回媒体库重新选择一个版本。';

  @override
  String get errServerIdentityMismatch => '服务端对象身份不匹配';

  @override
  String plexPartLabel(int index, String container) {
    return '文件 $index · $container';
  }

  @override
  String get errNoPlayableFile => '此媒体没有可播放文件。';

  @override
  String get errMultiPartUnsupported => '该媒体包含多个版本或分段，暂不支持直接播放。';

  @override
  String get errMetadataNotThisServer => '元数据查询不属于此服务端实例';

  @override
  String get errArtworkNotThisServer => '图片不属于此服务端实例';

  @override
  String get srcFieldFolder => '文件夹';

  @override
  String get srcFieldWorkgroup => '工作组（可选）';

  @override
  String get srcFieldRegion => '区域（可选）';

  @override
  String srcFieldRequired(String field) {
    return '请填写$field。';
  }

  @override
  String get errResourceNotThisSource => '资源不属于此媒体源。';

  @override
  String get errOutsideAuthorizedFolder => '文件超出已授权文件夹。';

  @override
  String get errOutsideSmbShare => '路径超出配置的 SMB 共享。';

  @override
  String get errSmbListShares => '无法读取共享列表，请在“高级”中填写共享文件夹路径后重试。';

  @override
  String get errSmbPlay => '无法播放该 SMB 文件。';

  @override
  String get errAttachmentNotFound => '附件不存在';

  @override
  String get errInvalidFileName => '文件名无效。';

  @override
  String get errUnknownWriteShare => '无法确定要写入的共享。';

  @override
  String get errOpenPlayXFolderBlocked => '共享中已有同名文件，无法创建 OpenPlayX 文件夹。';

  @override
  String get errTooManySameName => '同名文件过多，请先整理 OpenPlayX 文件夹。';

  @override
  String get errTempNameConflict => '临时文件名冲突，请重试。';

  @override
  String get errUploadIncomplete => '上传不完整，已丢弃临时文件。';

  @override
  String get errSmbWrite => '写入 SMB 失败，请确认账号对该共享有写权限。';

  @override
  String get errAttachmentTypeOrLimit => '不支持的附件类型或读取上限';

  @override
  String get errSourceMissing => '媒体源不存在或配置不兼容。';

  @override
  String get errSourceKindChange => '编辑时不能更改源类型。';

  @override
  String get errTokenRequired => '请填写访问令牌。';

  @override
  String get srcStatusDisabled => '已禁用';

  @override
  String get srcStatusReady => '已就绪';

  @override
  String get srcStatusFailed => '连接失败';

  @override
  String get srcStatusInitialized => '等待测试连接';

  @override
  String get srcStatusSaved => '已保存 · 尚未验证';

  @override
  String get errArtworkCacheLimit => '不支持的图片缓存上限。';

  @override
  String get errExtensions => '文件后缀只能包含字母、数字、- 和 +，最多 256 个。';

  @override
  String get errSourceDisabled => '媒体源已禁用，配置仍保留。';

  @override
  String get errPluginDisabled => '此插件已停用，实例配置仍保留。';

  @override
  String get errTokenExpired => '令牌已到期，请更新凭据。';

  @override
  String get errReselectLocalFolder => '请重新选择本地文件夹以恢复授权。';

  @override
  String get errCredentialsUnavailable => '凭据不可用，请重新登录或更新凭据。';

  @override
  String get errInstanceChanged => '实例配置已改变，请重试。';

  @override
  String get errRequestTimedOut => '请求已超时。';

  @override
  String get errSourceUnreachable => '无法访问媒体源，请检查地址、权限和凭据。';

  @override
  String get errSourceBusy => '媒体源繁忙或请求过多，请稍后重试。';

  @override
  String get errCloudQuota => '已达到云盘的下载或访问额度，请过几小时或明天再试。';

  @override
  String get errInvalidPaging => '无效的分页参数。';

  @override
  String get errInvalidSearchPaging => '无效搜索或分页';

  @override
  String get errSearchUnsupported => '此来源不支持搜索';

  @override
  String get errMetadataUnsupported => '此来源不支持影视信息查询';

  @override
  String get errAttachmentsUnsupported => '此来源不支持附件读取';

  @override
  String get errWriteUnsupported => '此来源不支持写入。';

  @override
  String get errWriteTimeout => '写入超时，服务器上可能残留以 .openplayx- 开头的临时文件。';

  @override
  String get errSourceProxyMissing => '当前空间中没有此远程服务，请检查服务状态并在“设置 → 远程访问”刷新。';

  @override
  String get errReloadBeforeTest => '请重新加载配置后测试。';

  @override
  String get errTestTimeout => '连接测试超时。';

  @override
  String get errTestFailed => '连接测试失败，请检查地址、权限和凭据。';

  @override
  String get errManualScanDisabled => '此来源未启用手动文件扫描。';

  @override
  String get errScanLimit => '扫描上限须为 1–5000。';

  @override
  String get errScanPageLimit => '扫描达到 1000 次目录分页上限，请缩小访问范围。';

  @override
  String get errScanConfigChanged => '扫描时媒体源设置有变动，请重新扫描。';

  @override
  String get errTooManyQueued => '此来源排队请求过多，请稍后重试。';

  @override
  String get credNotRequired => '无需账号凭据';

  @override
  String get credMissing => '缺少凭据';

  @override
  String get credConfigured => '凭据已保存 · 尚未验证';

  @override
  String get credExpiring => '令牌将在 7 天内到期';

  @override
  String get credExpired => '令牌已到期';

  @override
  String get credRejected => '认证失败 · 请更新凭据';

  @override
  String get credVerified => '连接已验证';

  @override
  String get errConfigDbTooNew => '本地配置数据库版本较新，请升级应用。';

  @override
  String get errConfigVersionKept => '配置版本不兼容，原数据已保留。';

  @override
  String get errInstanceMetaMismatch => '实例配置与元数据不一致。';

  @override
  String get errInstanceQuarantined => '实例配置不兼容或损坏，已隔离且保留原数据。';

  @override
  String get errInstanceNoOverwrite => '不能覆盖版本不兼容的实例配置。';

  @override
  String get errConfigChangedElsewhereEdit => '配置已被其他窗口修改，请重新加载后编辑。';

  @override
  String get errConfigChangedDelete => '配置已更新，请重新加载后删除。';

  @override
  String get errDefaultInstanceChanged => '默认来源设置已更新，请重新加载。';

  @override
  String get errSettingsChangedElsewhere => '设置已被其他窗口修改，请重新加载。';

  @override
  String get pickerVideoAudio => '视频和音频';

  @override
  String get pickerAllFiles => '所有文件';

  @override
  String get errSeriesIdentityConflict => '剧集或季的身份存在冲突';

  @override
  String get errInfoChangedReload => '信息已更改，请重新加载后操作';

  @override
  String get errWorkIdConflict => '作品 ID 冲突，需要人工确认';

  @override
  String get errInvalidFieldValue => '字段值无效';

  @override
  String get errPosterNotThisWork => '海报不属于当前作品';

  @override
  String get errRemoteConfigVersion => '远程访问配置版本不兼容或包含未知字段。';

  @override
  String get errRemoteOutboundCredential => '请同时提供 outbound 配置和对应的凭据。';

  @override
  String get errRemoteUuidPlacement => 'UUID 只能保存在 credential 中。';

  @override
  String get errRemoteCredentialInvalid => '远程凭据无效。';

  @override
  String get errRemoteProxiesInvalid =>
      'proxies 的 name 不能为空或重复，remotePort 须为有效端口。';

  @override
  String get errRemotePolicyUnsupported => '远程连接策略超出支持范围。';

  @override
  String get errRemoteLanNeedsHttps => '局域网自动访问需要 HTTPS 端点和配对确认的证书 SHA-256。';

  @override
  String get errRemoteUnknownField => '未知远程访问字段。';

  @override
  String get errRemoteChooseProxy => '请选择远程访问使用的 proxy。';

  @override
  String get errRemoteEndpoint => '远程访问需要有效的 HTTP(S) 或 SMB 服务端点。';

  @override
  String get errRemoteProxyRef => '请检查代理名称、remotePort 和凭据引用。';

  @override
  String get errRemoteProxyHost => '代理主机或配置长度无效。';

  @override
  String get errRemoteTlsName => '代理 TLS 服务名称无效。';

  @override
  String get errRemoteNeedsVless => '配对需要开启证书校验的 VLESS TLS/REALITY 出站。';

  @override
  String get errRemoteCaPrivateKey => 'CA 配置不能包含私钥。';

  @override
  String get errRemoteRealityPublic => 'REALITY 客户端只保存公开参数。';

  @override
  String get errRemoteAuthHeader => '传输认证头不能写入公开线路配置。';

  @override
  String get errRemoteTlsField => '不支持的 TLS 配置字段。';

  @override
  String get errRemoteConfigTooLarge => '配置过大。';

  @override
  String get errRemoteInvalidJson => 'JSON 格式无效。请粘贴 Relay 导出的完整 App 配置。';

  @override
  String get errRemoteAppConfigShape =>
      'App 配置须为只含“outbound”（对象）和“proxies”（数组）的 JSON 对象。';

  @override
  String get errRemoteProxyShape =>
      'proxies 每项须只含“name”（字符串）和“remotePort”（端口）。';

  @override
  String get errRemoteProxiesEmpty => 'proxies 不能为空，name 不能重复。';

  @override
  String get errRemoteOutsideEndpoint => '请求超出已授权的服务端点。';

  @override
  String get errRemoteRedirectElsewhere =>
      '远程访问时无法播放此文件：服务器把它转到了其他网站。请连接家中网络后播放。';

  @override
  String get errRemoteCertMismatch => '服务证书与已配对身份不匹配。';

  @override
  String get errRemoteOutsidePaired => '连接超出已配对服务。';

  @override
  String get errRemoteLanUnreachable => '局域网服务不可达或身份验证失败。';

  @override
  String get errRemoteCellularBlocked => '当前设置禁止蜂窝网络远程访问，或无法确认当前网络。';

  @override
  String get errRemoteCellularUnknown => '无法确认蜂窝网络状态，已阻止远程连接。';

  @override
  String get errRemoteNoCore => '此构建缺少远程连接内核，请安装包含 sing-box 的构建。';

  @override
  String get errRemoteNativeConfigTooLarge => '远程连接配置过大。';

  @override
  String get errRemoteCoreStart => '远程内核启动失败，请检查线路配置。';

  @override
  String get rtDisabled => '已停用';

  @override
  String get rtUnchecked => '未检测';

  @override
  String get rtStarting => '启动中';

  @override
  String get rtBlocked => '需处理';

  @override
  String get rtError => '出错';

  @override
  String get rtDraining => '收尾中';

  @override
  String get healthLastOk => '上次连接成功';

  @override
  String get healthLocal => '本机';

  @override
  String get plgDraining => '已阻止新调用，正在等待播放或任务结束';

  @override
  String plgDependencyBlocked(String name) {
    return '依赖的「$name」已停用或不可用';
  }

  @override
  String get plgNoInstanceAdded => '尚未添加连接';

  @override
  String get plgAllInstancesDisabled => '所有连接均已停用';

  @override
  String get plgInstanceFailing => '有连接失败';

  @override
  String get plgSomeInstancesBlocked => '部分连接需处理';

  @override
  String get plgNfoInstance => '邻近文件规则';

  @override
  String get plgNoTmdb => '此构建未接入 TMDB 设置';

  @override
  String get plgTmdbInstance => 'TMDB 配置';

  @override
  String get plgTmdbNoToken => '未配置访问令牌';

  @override
  String get plgNoFfmpeg => '当前平台或构建未包含 FFmpeg 媒体处理';

  @override
  String get plgFfmpegInstance => '设备内处理';

  @override
  String get plgModelNotConfigured => '未配置模型或密钥';

  @override
  String get plgNoSources => '此构建未接入媒体源';

  @override
  String get plgNoAsr => '此构建未接入语音识别';

  @override
  String plgModelDetail(String model) {
    return '模型 $model';
  }

  @override
  String get plgLocalAsrUnavailable => '本地识别引擎不可用';

  @override
  String get errTmdbTokenRequired => '请配置 TMDB 读取访问令牌';

  @override
  String get errQueryCancelled => '查询已取消';

  @override
  String get errTmdbResponseTooLarge => 'TMDB 响应过大';

  @override
  String get errTmdbAuth => 'TMDB 认证失败，请更新令牌';

  @override
  String get errTmdbNotFound => 'TMDB 对象不存在';

  @override
  String get errTmdbRateLimited => 'TMDB 请求过多，请稍后重试。';

  @override
  String get errTmdbUnavailable => 'TMDB 暂时不可用';

  @override
  String get errTmdbRequestFailed => 'TMDB 请求失败';

  @override
  String get errTmdbInvalidResponse => 'TMDB 响应格式无效';

  @override
  String get errTmdbUnreachable => '无法连接 TMDB，请检查网络';

  @override
  String get errTmdbNoAttachments => 'TMDB 不读取来源附件';

  @override
  String get errTmdbInvalidIds => 'TMDB ID 或季集编号无效';

  @override
  String get errIdentifySeriesFirst => '请先识别剧集，再选择季集';

  @override
  String get errTmdbRefRequired => '详情需要 TMDB 引用';

  @override
  String get errTmdbInvalidIdentity => 'TMDB 对象身份或标题无效';

  @override
  String get errBangumiResponseTooLarge => 'Bangumi 响应过大';

  @override
  String get errBangumiAuth => 'Bangumi 访问受限';

  @override
  String get errBangumiNotFound => 'Bangumi 条目不存在';

  @override
  String get errBangumiRateLimited => 'Bangumi 请求过多，请稍后重试。';

  @override
  String get errBangumiUnavailable => 'Bangumi 暂时不可用';

  @override
  String get errBangumiRequestFailed => 'Bangumi 请求失败';

  @override
  String get errBangumiInvalidResponse => 'Bangumi 响应格式无效';

  @override
  String get errBangumiUnreachable => '无法连接 Bangumi，请检查网络';

  @override
  String get errBangumiNoAttachments => 'Bangumi 不读取来源附件';

  @override
  String get errBangumiInvalidIds => 'Bangumi ID 或季集编号无效';

  @override
  String get errBangumiRefRequired => '详情需要 Bangumi 引用';

  @override
  String get errBangumiInvalidIdentity => 'Bangumi 条目身份或标题无效';

  @override
  String get errNfoRefRequired => 'NFO 详情需要附件引用';

  @override
  String get errNfoParse => 'NFO 解析失败';

  @override
  String get errNfoTooLarge => 'NFO 超过 1 MiB';

  @override
  String get errNfoDtd => 'NFO 不允许 DTD 或实体声明';

  @override
  String get errNfoTooManyNodes => 'NFO 节点过多';

  @override
  String get errNfoTooDeep => 'NFO 嵌套过深';

  @override
  String get errNfoType => '不支持的 NFO 对象类型';

  @override
  String get errNfoFieldTooLong => 'NFO 字段过长';

  @override
  String get errInvalidMetadataQuery => '无效的元数据查询参数';

  @override
  String get errMetadataQueryUnsupported => '此元数据实例不支持该查询';

  @override
  String get errMediaKindUnsupported => '不支持此媒体类型的影视信息';

  @override
  String get errBackgroundIdentify => '后台识别失败';

  @override
  String get errQueryStale => '查询已过期或已取消';

  @override
  String get errTmdbConfigChanged => 'TMDB 配置已改变';

  @override
  String get errRequeryCandidates => '请重新查询候选';

  @override
  String get errChooseEpisodeFirst => '请先选择具体季集';

  @override
  String get errCandidateNotThisQuery => '候选不属于此查询';

  @override
  String get errDetailIdentityMismatch => '详情身份不匹配';

  @override
  String get errReloadCandidates => '请重新加载候选';

  @override
  String get errInvalidLocalCandidate => '无效的本地候选';

  @override
  String get errChooseSeriesFirst => '请先选择剧集';

  @override
  String get errConfirmMatchFirst => '请先确认匹配';

  @override
  String get errCatalogTooLarge => '目录过大，请缩小元数据范围';

  @override
  String get errCursorStuck => '分页游标未前进';

  @override
  String get errEpisodeSeasonMissing => '单集所属季不存在';

  @override
  String get errSourceConfigChanged => '来源配置已改变';

  @override
  String get errInvalidYear => '年份无效';

  @override
  String get catSourceBrowse => '浏览目录';

  @override
  String get catSourceBrowseDesc => '列出该来源的文件夹与文件';

  @override
  String get catSourceResolve => '播放';

  @override
  String get catSourceResolveDesc => '把选中的资源交给播放器；严格绑定资源所属实例';

  @override
  String get catSourceAttachments => '读取附件';

  @override
  String get catSourceAttachmentsDesc => '读取 NFO、外部字幕等小文件（有大小上限）';

  @override
  String get catSearchMedia => '搜索媒体';

  @override
  String get catSearchMediaDesc => '在服务端搜索影片与剧集';

  @override
  String get catMetadataLookup => '影视信息';

  @override
  String get catMetadataLookupDesc => '读取媒体服务器整理好的影视信息';

  @override
  String get catSourceWrite => '写入新文件';

  @override
  String get catSourceWriteDesc =>
      '把 App 截取的片段和外部下载的文件保存到来源内的文件夹；不覆盖已有文件，每次需确认';

  @override
  String get catSummaryLocal => '本机或已挂载的文件夹';

  @override
  String get catSummarySmb => 'Windows 共享、NAS 的 SMB 共享目录';

  @override
  String get catSummaryWebdav => 'WebDAV 网盘或 NAS 目录';

  @override
  String get catSummaryFtp => 'FTP 服务器目录';

  @override
  String get catSummarySftp => '通过 SSH 访问的服务器目录';

  @override
  String get catSummaryS3 => 'S3 兼容对象存储桶';

  @override
  String get catSummaryPlex => 'Plex 媒体服务器';

  @override
  String get catSummaryJellyfin => 'Jellyfin 媒体服务器';

  @override
  String get catSummaryEmby => 'Emby 媒体服务器';

  @override
  String get catSummaryDlna => '局域网 DLNA 媒体服务器';

  @override
  String get catDataLocal => '只读取你授权的文件夹。';

  @override
  String get catDataRemote =>
      'App 在本机连接你配置的服务器；文件名和目录名会出现在 AI 对话中（仅当允许 AI 使用时）。';

  @override
  String get catNfoName => 'NFO 元数据';

  @override
  String get catNfoSummary => '读取和视频一起存放的 .nfo 文件';

  @override
  String get catNfoToggle => '可在「已获取的影视资料」中清除已导入的资料。自动查找暂时没有单独开关。';

  @override
  String get catNfoCap => '本地元数据';

  @override
  String get catNfoCapDesc => '用同一文件夹里的 NFO 文件匹配影片资料';

  @override
  String get catTmdbSummary => '从 The Movie Database 查询影片与剧集信息';

  @override
  String get catTmdbToggle => '移除访问令牌即可停用 TMDB。自动查找暂时没有单独开关。';

  @override
  String get catTmdbData => '查询时向 TMDB 发送解析出的片名与年份，不发送文件内容。';

  @override
  String get catTmdbCap => '查询元数据';

  @override
  String get catTmdbCapDesc => '搜索、匹配影片与剧集信息；写入由 App 完成';

  @override
  String get catFfmpegName => 'FFmpeg 媒体处理';

  @override
  String get catFfmpegSummary => '截图、探测、转码与音频提取';

  @override
  String get catFfmpegData => '在本机处理媒体，产物保存在应用目录。';

  @override
  String get catProbe => '探测';

  @override
  String get catProbeDesc => '读取时长、编码与音轨';

  @override
  String get catTranscode => '转码';

  @override
  String get catTranscodeDesc => '按预设转码为新文件';

  @override
  String get dvHdr10LossWarning =>
      '此产物仅保留 HDR10 基础层，已移除 Dolby Vision 元数据和增强层；FEL 的额外画面信息会丢失。';

  @override
  String get catDetectSkips => '识别片头片尾';

  @override
  String get catDetectSkipsDesc => '在本机对比同季音频并修正跳过区间';

  @override
  String get skipIntro => '跳过片头';

  @override
  String get skipOutro => '跳过片尾';

  @override
  String get skipAdjust => '调整跳过区间';

  @override
  String get skipStartHere => '起点设为当前位置';

  @override
  String get skipEndHere => '终点设为当前位置';

  @override
  String get skipDismiss => '本次播放隐藏';

  @override
  String get catExtractSubtitle => '提取字幕';

  @override
  String get catExtractSubtitleDesc => '导出内嵌文字或图形字幕轨';

  @override
  String get catExtractAudio => '提取音频';

  @override
  String get catExtractAudioDesc => '导出音轨用于识别或保存';

  @override
  String get catSnapshot => '截图';

  @override
  String get catSnapshotDesc => '截取指定时间的画面';

  @override
  String get catAsrName => '语音识别';

  @override
  String get catAsrSummary => '为视频生成原语言字幕与转录';

  @override
  String get catAsrCapDesc => '生成原语言字幕/转录；不包含翻译';

  @override
  String get catLlmName => '对话模型';

  @override
  String get catLlmSummary => '为 AI 助手提供大语言模型';

  @override
  String get catLlmToggle => '在“AI 对话与语音输入”中配置或清除模型；不会生成可递归调用自身的推理工具。';

  @override
  String get catLlmData => '对话内容、页面摘要与工具结果会发送给所配置的模型服务，可能产生费用。';

  @override
  String get catLlmCap => '对话推理';

  @override
  String get catLlmCapDesc => '为 AI 助手生成回复与工具调用';

  @override
  String get catCategorySource => '媒体源';

  @override
  String get catCategoryMetadata => '元数据';

  @override
  String get catCategoryMediaProcessing => '媒体处理';

  @override
  String get catCategorySpeech => '字幕识别';

  @override
  String get catLocationNetwork => '网络存储';

  @override
  String get catLocationSelfHosted => '自建服务';

  @override
  String get catLocationCloudApi => '云 API';

  @override
  String get webSearchPresetName => '联网搜索';

  @override
  String get webSearchCloudHint =>
      '使用 OpenPlayX 提供的联网搜索，无需填写 API Key，使用量受平台额度限制。';

  @override
  String get errAssistantConfig =>
      '请填写有效的 HTTPS API 基址（本机服务可用 http，例如 http://localhost:11434/v1）、模型和输出上限（128–16384）';

  @override
  String get errExtRootAddress => '请输入服务根地址，例如 https://bt.example.com';

  @override
  String get errExtHttpsRequired => '公网地址必须使用 HTTPS；HTTP 仅允许局域网或本机地址';

  @override
  String get errExtTokenRequired => '请填写访问令牌';

  @override
  String get errExtTimeout => '连接超时';

  @override
  String get errExtUnreachable => '无法连接到这个地址';

  @override
  String get errExtConnectorKeyMissing =>
      '本机没有访问令牌。请在这里填写，或允许此 Connector 同步密码。';

  @override
  String get errExtTls => 'TLS 证书校验失败';

  @override
  String get errExtTooLarge => '服务返回的数据过大';

  @override
  String errExtRejected(String reason) {
    return '服务拒绝了请求：$reason';
  }

  @override
  String errExtError(String code) {
    return '服务返回错误（$code）';
  }

  @override
  String get errExtTokenInvalid => '访问令牌无效';

  @override
  String get errExtNoMcp => '这个地址没有提供 MCP 入口';

  @override
  String get errArtworkCancelled => '图片加载已取消';

  @override
  String get errArtworkQuota => '图片缓存额度不足';

  @override
  String get errArtworkUnauthorized => '图片地址未经授权';

  @override
  String get errArtworkTypeSize => '图片类型或大小无效';

  @override
  String get errArtworkEmptyOrLarge => '图片为空或过大';

  @override
  String get errArtworkContentType => '不支持的图片内容类型';

  @override
  String get errArtworkDecodeSize => '图片解码尺寸过大';

  @override
  String get errArtworkWait => '请等待图片加载完成';

  @override
  String get errLibraryClosing => '媒体库正在关闭';

  @override
  String get errNameRequired => '请输入名称';

  @override
  String get errSeasonCycle => '来源返回了循环季集关系';

  @override
  String get errInvalidPagingShort => '无效分页';

  @override
  String get errTitleRequired => '请输入标题';

  @override
  String get errScanRunning => '正在扫描。';

  @override
  String get errFileSourceMissing => '文件源不存在';

  @override
  String get errFileSourceDisabled => '文件源已停用';

  @override
  String get errSourceScanDisabled => '来源未启用扫描';

  @override
  String get errScanTooLarge => '扫描范围过大，请缩小范围';

  @override
  String get errScanBindingChanged => '连接或文件源有变动，请重新扫描。';

  @override
  String get errSourceIdentityMismatch => '来源身份不匹配';

  @override
  String get errSourceCursorStuck => '来源分页游标未前进';

  @override
  String get errScanIncomplete => '扫描未完成，请检查来源后重试';

  @override
  String get aiToolContextGet => '读取当前页面';

  @override
  String get aiToolSourceList => '列出媒体源';

  @override
  String get aiToolSourceBrowse => '浏览文件夹';

  @override
  String get aiToolLibraryQuery => '查询媒体库';

  @override
  String get aiToolMediaGet => '查看媒体详情';

  @override
  String get aiToolNfoRead => '读取 NFO 元数据';

  @override
  String get aiToolSearchMedia => '搜索媒体';

  @override
  String get aiToolProgressQuery => '查看观看进度';

  @override
  String get aiToolPlaybackGet => '读取播放状态';

  @override
  String get aiToolPlaybackOpen => '打开播放';

  @override
  String get aiToolPlaybackPause => '暂停';

  @override
  String get aiToolPlaybackResume => '继续播放';

  @override
  String get aiToolPlaybackStop => '停止播放';

  @override
  String get aiToolPlaybackSeek => '跳转';

  @override
  String get aiToolPlaybackSetSpeed => '设置倍速';

  @override
  String get aiToolPlaybackSetVolume => '设置音量';

  @override
  String get aiToolPlaybackSetSubtitle => '设置字幕';

  @override
  String get aiToolMediaProcessingCapabilities => '查询媒体处理能力';

  @override
  String get aiToolMediaProbe => '分析媒体';

  @override
  String get aiToolMediaTranscode => '转码 / 截取片段';

  @override
  String get aiToolMediaExtractAudio => '提取音频';

  @override
  String get aiToolMediaSnapshot => '截图';

  @override
  String get aiToolMediaSaveToSource => '存回媒体源';

  @override
  String get aiToolTaskGet => '查询处理任务';

  @override
  String get aiToolTaskList => '列出处理任务';

  @override
  String get aiToolTaskCancel => '取消处理任务';

  @override
  String get aiToolTaskRetry => '重试处理任务';

  @override
  String get aiToolSpeechRecognitionStatus => '查询语音识别状态';

  @override
  String get aiToolSubtitleGenerate => '识别字幕';

  @override
  String get aiToolTranscriptGenerate => '生成转录';

  @override
  String get aiToolSubtitleTaskGet => '查询字幕任务';

  @override
  String get aiToolSubtitleTaskCancel => '取消字幕任务';

  @override
  String get aiToolSubtitleSave => '保存字幕';

  @override
  String get aiToolPluginStatus => '查看插件状态';

  @override
  String get aiToolMcpTavilyWebSearch => '联网搜索';

  @override
  String get aiToolWebFetch => '读取网页';

  @override
  String get aiArgQuery => '关键词';

  @override
  String get aiArgUrl => '网址';

  @override
  String get aiArgRange => '范围';

  @override
  String get aiArgEnd => '结尾';

  @override
  String get aiArgWholeMedia => '整部';

  @override
  String get aiArgTime => '时间';

  @override
  String get aiArgPosition => '位置';

  @override
  String get aiArgPreset => '预设';

  @override
  String get aiArgLanguage => '语言';

  @override
  String get aiArgFormat => '格式';

  @override
  String get aiArgSpeed => '倍速';

  @override
  String get aiArgVolume => '音量';

  @override
  String get aiArgSwitch => '开关';

  @override
  String get aiArgOff => '关闭';

  @override
  String get aiArgWait => '等待';

  @override
  String get aiToolInput => '输入';

  @override
  String get aiToolOutput => '输出';

  @override
  String get aiActivityThinking => '正在思考';

  @override
  String get aiActivityAnswering => '正在回复';

  @override
  String get aiActivityRunningDefault => '运行中';

  @override
  String get aiReasoningStreaming => '思考中…';

  @override
  String get aiReasoningDone => '已思考';

  @override
  String get aiReasoningUnderSecond => '思考了不到 1 秒';

  @override
  String get aiStillRunning => '任务仍在后台运行。';

  @override
  String get aiStatusQueued => '排队中';

  @override
  String get aiStatusPreparing => '准备中';

  @override
  String get aiStatusRunning => '处理中';

  @override
  String get aiStatusCancelling => '取消中';

  @override
  String get aiStatusSucceeded => '已完成';

  @override
  String get aiStatusFailed => '失败';

  @override
  String get aiStatusCancelled => '已取消';

  @override
  String get aiStatusInterrupted => '已中断';

  @override
  String get aiStageExtracting => '提取音频';

  @override
  String get aiStageUploading => '上传';

  @override
  String get aiStageQueued => '排队';

  @override
  String get aiStageTranscribing => '识别';

  @override
  String get aiStageFormatting => '整理字幕';

  @override
  String aiArgWaitValue(String seconds) {
    return '最多等 ${seconds}s';
  }

  @override
  String aiStepPreparing(String name) {
    return '准备调用 $name…';
  }

  @override
  String aiStepRunning(String name) {
    return '正在执行 $name…';
  }

  @override
  String aiStepWaiting(String name) {
    return '允许执行 $name？';
  }

  @override
  String aiStepFailed(String name) {
    return '$name 失败';
  }

  @override
  String aiStepCancelled(String name) {
    return '已取消 $name';
  }

  @override
  String aiShowAll(int count) {
    return '显示全部（$count 个字符）';
  }

  @override
  String aiActivityPreparingTool(String name) {
    return '准备调用：$name';
  }

  @override
  String aiActivityTool(String name) {
    return '正在执行：$name';
  }

  @override
  String aiActivityConfirm(String name) {
    return '等待你确认：$name';
  }

  @override
  String aiStepNumber(int step) {
    return '第 $step 步';
  }

  @override
  String aiReasoningSeconds(int seconds) {
    return '思考了 $seconds 秒';
  }

  @override
  String aiReasoningMinutes(int minutes) {
    return '思考了 $minutes 分钟';
  }

  @override
  String get cloudJianguoyun => '坚果云';

  @override
  String get cloud123 => '123 云盘';

  @override
  String get cloudJianguoyunHelp => '使用账号和第三方应用密码，可调整默认 WebDAV 目录。';

  @override
  String get cloud123Help => '先确认 123 账号具备 WebDAV 权益，填写官方后台提供的地址和凭据；可用性取决于套餐。';

  @override
  String get cloudPreset => 'WebDAV 预设';

  @override
  String get cloudCustom => '自定义 WebDAV';

  @override
  String get catSummaryCloudDrive => '浏览和播放云盘文件。';

  @override
  String get cloudSignIn => '使用浏览器登录';

  @override
  String get cloudSignInHelp =>
      '仅读取文件，请在下方选择根目录。断开 OneDrive 后，还需到微软账号权限页面解除应用授权。';

  @override
  String get cloudNotConfigured => '此构建尚未配置云盘登录，需由发布者配置 OAuth 应用。';

  @override
  String get cloudSignInFailed => '云盘授权失败，请重试。';

  @override
  String get cloudUnsupportedOnTv =>
      '这台电视不支持登录此云盘。请在手机或电脑上使用它，或在电视上改用 WebDAV、SMB 来源。';

  @override
  String get cloudNoBrowser =>
      '这台设备没有可用的浏览器，无法登录云盘。请安装浏览器后重试，或改用 WebDAV、SMB 来源。';

  @override
  String cloudDeviceCodeHint(String url) {
    return '用手机扫描二维码或打开 $url，输入以下代码并登录。';
  }

  @override
  String get cloudCallbackInvalid => '无法验证授权回调。';

  @override
  String get cloudBrowserDone => '已收到登录结果，可以关闭此页面并返回 OpenPlayX。';

  @override
  String get cloudSignInTimedOut => '登录超时，请重试。';

  @override
  String get cloudPortInUse => '登录所需的端口被其他程序占用，请关闭该程序后重试。';

  @override
  String get cloudRoot => '已选根目录';

  @override
  String get cloudRootHelp => '打开文件夹即可选为根目录，仅浏览和扫描此目录下的文件。';

  @override
  String get cloudReauthorize => '授权已过期或撤销，请重新登录。';

  @override
  String get cloudPersonalOnly => '目前仅支持个人 OneDrive 账号。';

  @override
  String get cloudDisconnect => '断开账号';

  @override
  String get cloudDisconnectHelp =>
      '移除这个来源及其影视库记录，并清除本机的登录状态；正在播放的内容会停止，云盘里的文件不受影响。还需在微软或 Dropbox 账号权限页面移除此应用，以解除平台授权。';

  @override
  String get plSwitchToLandscape => '切换到横屏';

  @override
  String get plSwitchToPortrait => '切换到竖屏';

  @override
  String get followSystemOrientation => '横竖屏跟随系统';

  @override
  String get aiUsePlatform => '使用平台默认服务';

  @override
  String get aiUsePlatformHint => '无需填写 API 地址、模型或密钥。';

  @override
  String get aiPlatformService => '平台服务';

  @override
  String get aiPlatformPrivacy =>
      '对话内容与工具上下文将发送至 OpenPlayX 云端，无需自行配置密钥，使用量受平台配额与限流约束。';

  @override
  String get aiCustomService => '使用自己的 AI 服务';

  @override
  String get aiCustomServiceHint =>
      '对话内容与工具上下文直接发送至你配置的接口地址，费用与配额由所选服务商承担（本机模型仅占用本机资源），密钥仅存于本机。';

  @override
  String get detailVideoFile => '视频文件';

  @override
  String get detailNoCatalogInfo => '暂无影片资料，可直接播放视频。';

  @override
  String get detailPlaybackProgress => '播放进度';

  @override
  String get detailFiles => '视频文件';

  @override
  String get voiceSettings => '语音转写';

  @override
  String get voiceSettingsHint => '停止录音后上传：点停止可编辑文字，点发送则直接发送。';

  @override
  String get voiceSettingsError => '请在设置中检查转写地址、模型和 API Key，密钥须成功保存到本机安全存储。';

  @override
  String get voiceStart => '开始语音输入';

  @override
  String get voiceStop => '停止并转写';

  @override
  String get voiceSend => '转写并发送';

  @override
  String get voiceRecording => '正在录音…点击停止进行转写，或取消以丢弃录音。';

  @override
  String get voiceTranscribing => '正在转写…';

  @override
  String get voicePreparing => '正在准备麦克风…';

  @override
  String get voiceUnsupported => '当前平台或设备不支持语音录入。';

  @override
  String get voiceRecorderMissing =>
      '语音输入需要 parecord 命令，请安装 pulseaudio-utils 软件包后重试。';

  @override
  String get voicePermission => '麦克风权限被拒绝，请在系统设置中允许访问麦克风后重试。';

  @override
  String get voiceEmpty => '未识别到语音，请重试。';

  @override
  String get voiceTooLarge => '录音过大，请缩短录音后重试。';

  @override
  String get voiceRecordingError => '录音失败，请检查麦克风后重试。';

  @override
  String get voiceTranscriptionError => '转写失败，请检查网络和语音转写设置后重试。';

  @override
  String get sourceCategoryMediaServer => '媒体服务器';

  @override
  String get sourceCategoryCloud => '云存储';

  @override
  String get sourceCategoryLocal => '本地存储';

  @override
  String get sourcePickerHelp => '选择来源和媒体文件夹。扫描仅建立索引、不会下载原文件，发现的视频会陆续出现在首页。';

  @override
  String get sourceChooseMediaFolder => '选择媒体文件夹';

  @override
  String get sourceAddFolderToLibrary => '将文件夹加入媒体库';

  @override
  String get sourceConnect => '连接';

  @override
  String get homeAddSourceHelp => '添加媒体源，视频会陆续出现在这里。';

  @override
  String get addVideo => '添加视频';

  @override
  String get addAndShowHome => '添加并显示到首页';

  @override
  String get homeScanScope => '视频文件夹或媒体库';

  @override
  String get homeScanScopeHelp => '这里和子文件夹里的视频会出现在首页。需要时，下一步再选共享文件夹、存储桶或媒体库。';

  @override
  String get homeSavedConnections => '已保存的连接';

  @override
  String get homeBindingFailed => '连接已保存，尚未加入首页。请在此重试，或从“添加视频”选择已保存的连接。';

  @override
  String homeFindingVideos(int count) {
    return '正在查找视频 · 已发现 $count 个';
  }

  @override
  String get homeScanInterrupted => '扫描中断，已发现的视频仍可播放。';

  @override
  String get homeNoVideos => '该范围暂未发现视频。';

  @override
  String get homeAdjustScope => '选择其他文件夹';

  @override
  String get remotePlatformTitle => '平台默认';

  @override
  String get remotePlatformHint => '登录后自动加载平台 Relay 节点和已授权服务。';

  @override
  String get remotePlatformLogin => '登录平台账号';

  @override
  String get remotePlatformGoogle => '使用 Google 账号登录';

  @override
  String get remotePlatformApple => '通过 Apple 登录';

  @override
  String get remotePlatformSocialEmailRequired =>
      '请允许访问邮箱后重试。用 Apple 登录时，可以选择共享或隐藏邮箱。';

  @override
  String get remotePlatformSocialFailed => '登录未完成，请重试。';

  @override
  String get remotePlatformSocialUnavailable => '该登录方式暂不可用。';

  @override
  String get remotePlatformLogout => '退出平台账号';

  @override
  String get remotePlatformRestore => '恢复平台默认';

  @override
  String get remotePlatformActive => '正在使用平台配置';

  @override
  String get remoteCustomActive => '正在使用自建配置';

  @override
  String get remotePlatformEmail => '账号邮箱';

  @override
  String get remotePlatformAutomatic => '由 Connector 自动选择';

  @override
  String get remotePlatformNode => 'Relay 节点';

  @override
  String get remotePlatformEmpty => '暂无可用的 Relay 节点。请等管理员启用后再刷新。';

  @override
  String get remotePlatformNoServices => '此设备还没有访问任何服务的权限。';

  @override
  String get remotePlatformExpired => '请刷新以获取最新的配置。目前仍使用上次的配置。';

  @override
  String remotePlatformRequestFailed(String code) {
    return '平台请求失败：$code';
  }

  @override
  String get remotePlatformNodeUnavailable => '等待 Connector 返回 Relay 节点';

  @override
  String get remoteNodeTest => '测试节点';

  @override
  String get remoteNodeTestHint =>
      '只测试本机能否通过 TCP/TLS 连到 Relay 节点，家中服务需另行检查。App 使用 Connector 选定的节点。';

  @override
  String get remoteNodeUnreachable => '连接失败';

  @override
  String remoteNodeLatency(int ms) {
    return '$ms 毫秒';
  }

  @override
  String get remotePlatformNotLoaded => '未能加载平台配置。请刷新重试。';

  @override
  String get remotePlatformRegister => '注册平台账号';

  @override
  String get remotePlatformRegisterHint => '输入邮箱。我们会发送 6 位验证码，供你完成注册。';

  @override
  String get remotePlatformSendRegistration => '发送验证码';

  @override
  String get remotePlatformRegistrationSent => '如果该邮箱可注册，验证码已发送，请检查收件箱及垃圾邮件。';

  @override
  String remotePlatformCodeSentTo(String email) {
    return '输入发送到 $email 的 6 位验证码并设置密码。验证码 30 分钟内有效。';
  }

  @override
  String get remotePlatformCode => '验证码';

  @override
  String get remotePlatformNewPassword => '密码（至少 12 位）';

  @override
  String get remotePlatformConfirmPassword => '确认密码';

  @override
  String get remotePlatformCompleteRegistration => '完成注册';

  @override
  String get remotePlatformResendCode => '重新发送验证码';

  @override
  String remotePlatformResendCodeIn(int seconds) {
    return '$seconds 秒后可重新发送';
  }

  @override
  String get remotePlatformChangeEmail => '更换邮箱';

  @override
  String get remotePlatformInvalidCode => '验证码不正确。';

  @override
  String get remotePlatformCodeExpired => '验证码已过期或错误次数过多，请重新发送。';

  @override
  String get remotePlatformPasswordTooShort => '密码至少需要 12 位。';

  @override
  String get remotePlatformPasswordMismatch => '两次输入的密码不一致。';

  @override
  String get remotePlatformRegistered => '注册成功，请使用新密码登录。';

  @override
  String get remotePlatformInvalidEmail => '请输入有效的邮箱地址。';

  @override
  String get remotePlatformRegistrationFailed => '无法完成注册，请重试。';

  @override
  String get remoteTabCloud => '云端';

  @override
  String get remoteTabLocal => '本地导入';

  @override
  String get remoteModeActive => '生效中';

  @override
  String get remoteModeInactive => '未生效';

  @override
  String get remoteCloudInactiveHint => '远程访问正在使用本地配置。启用云端配置即可切换。';

  @override
  String get remoteLocalInactiveHint => '远程访问正在使用云端配置。启用本地配置即可切换。';

  @override
  String get remoteLocalEmptyHint => '导入 Relay 导出的配置，远程访问会立即切换到本地配置。';

  @override
  String get remoteEnableCloud => '启用云端配置';

  @override
  String get remoteEnableLocal => '启用本地导入配置';

  @override
  String get remoteEnableCloudConfirmTitle => '切换到云端配置？';

  @override
  String get remoteEnableCloudConfirmMessage => '本地配置会保留在此设备上，可随时切换回来。';

  @override
  String get remoteEnableLocalConfirmTitle => '切换到本地导入配置？';

  @override
  String get remoteEnableLocalConfirmMessage => '云端账号会保持登录，可随时切换回来。';

  @override
  String get remoteImportReplaceCloudTitle => '导入并切换？';

  @override
  String get remoteImportReplaceCloudMessage => '远程访问会立即使用导入的配置。可在「云端」标签页切换回来。';

  @override
  String get remoteClearActiveMessage => '从本设备移除本地导入配置及凭据，远程访问将切换为云端配置。';

  @override
  String get remoteSwitched => '已切换。';

  @override
  String get remoteSwitch => '切换';

  @override
  String get tmdbCloudHint => '由 OpenPlayX 代理查询 TMDB，无需配置。仅发送片名、年份、ID 和语言。';

  @override
  String get tmdbLocalHint => '用自己的 API Key 直连 TMDB。密钥仅保存在本机。';

  @override
  String get voiceCloudHint => '录音经 OpenPlayX 发送至 OpenAI 转写，无需密钥。';

  @override
  String get voiceConnectionOk => '连接成功，转写服务已接受测试音频。';

  @override
  String get voiceConnectionTimeout => '连接测试超时，请检查服务地址和网络后重试。';

  @override
  String get voiceConnectionTestHint => '发送 1 秒静音测试，不使用麦克风或保存修改。';

  @override
  String get llmModelSettings => '对话模型（LLM）';

  @override
  String get whisperModelSettings => 'Whisper 模型';

  @override
  String get assistantAdvancedSettings => '高级设置';

  @override
  String get settingsPlayer => '播放器';

  @override
  String get settingsSubtitles => '字幕';

  @override
  String get connectorSources => '来自 Connector';

  @override
  String get connectorSourceDiscovered => '已自动发现，登录后选择目录。';

  @override
  String get connectorSourceLogin => '登录并连接';

  @override
  String get connectorSourceSetup => '连接服务';

  @override
  String get connectorSourceManaged => '服务配置由 Connector 管理，登录和目录保存在此设备。';

  @override
  String get connectorSourceHide => '在本设备隐藏';

  @override
  String get connectorSourceHideHelp =>
      '仅从此列表隐藏。登录和目录会保留，首页已有内容仍可使用；如需停止使用，请停用连接。';

  @override
  String get connectorSourcesHidden => '已隐藏来源';

  @override
  String get connectorSourceRestore => '恢复显示';

  @override
  String get connectorSourceNoneHidden => '没有已隐藏的来源';

  @override
  String get connectorSourceDisabled => '服务已停用';

  @override
  String get connectorSourceRemoved => '服务已移除';

  @override
  String get connectorSourceSync => '同步来源';

  @override
  String get connectorSourceSyncFailed => '暂时无法同步，已保留上次成功的来源列表。';

  @override
  String get connectorSourceConnectionSettings => '连接设置';

  @override
  String get connectorSourceLoginHelp => '填写媒体服务的账号；服务支持访客访问时，用户名和密码均可留空。';

  @override
  String get connectorSourceRemoteOnlyHelp => '此服务通过远程连接访问，不提供局域网切换。';

  @override
  String get connectorSourcePending => '待连接';

  @override
  String get connectorSourceLan => '局域网连接';

  @override
  String get connectorSourceRemote => '远程连接';

  @override
  String get connectorSourceLoginDiscover => '登录并发现来源';

  @override
  String get connectorSourceDetails => '服务详情';

  @override
  String get connectorSourceAccount => '需要验证账号访问权限';

  @override
  String get connectorSourceProtocolChanged => '服务类型已更改，请重新设置连接。';

  @override
  String get connectorSourceNotReady => 'Connector 还没有提供可用的连接线路。';

  @override
  String get connectorSourceClearLocal => '清除本机配置';

  @override
  String get connectorSourceClearLocalHelp =>
      '清除本机的登录信息和文件夹设置，并隐藏此来源。Connector 仍会共享此服务。恢复显示后可重新设置。';

  @override
  String get asrPlatform => '内置云端识别';

  @override
  String get asrPlatformHint => '无需配置，即可使用。音频会上传至云端。';

  @override
  String get asrLocal => '本地模型';

  @override
  String get asrLocalHint => '请先下载模型。音频留在本机。';

  @override
  String get asrCustom => '自定义 API';

  @override
  String get asrCustomHint => '连接你自己的语音识别服务，支持兼容 OpenAI 的接口。';

  @override
  String get asrProtocol => 'API 协议';

  @override
  String get asrGenerateWhole => '生成整部字幕';

  @override
  String asrChunkProgress(String done, String total) {
    return '已完成 $done / $total 个片段，重试可接着处理。';
  }

  @override
  String get asrBusyRetry => '服务正忙，重试可接着处理。';

  @override
  String get asrPlatformUnavailable => '在线识别已达使用上限，请稍后重试或换个服务。';

  @override
  String get plPictureInPicture => '画中画';

  @override
  String get plExitPictureInPicture => '退出画中画';

  @override
  String get plPictureInPictureFailed => '无法开启画中画，请重试。';

  @override
  String get alignTitle => '字幕智能对齐';

  @override
  String get alignAuto => '参考字幕对齐';

  @override
  String get alignManual => '手动偏移';

  @override
  String get alignHistory => '对齐记录';

  @override
  String get alignIntro => '请选择已对上这个视频、对白语言相同的 SRT 字幕。对齐在本机完成。';

  @override
  String get alignSource => '当前字幕';

  @override
  String get alignReference => '选择参考字幕 SRT';

  @override
  String get alignStart => '开始对齐';

  @override
  String get alignReading => '正在读取字幕文件…';

  @override
  String get alignMatching => '正在比对白和字幕时间…';

  @override
  String get alignResult => '对齐完成，可以预览';

  @override
  String get alignReview => '需要检查对齐结果';

  @override
  String get alignReviewHelp => '未调整字幕。请检查参考字幕的版本和语言，或手动调延迟。';

  @override
  String get alignApply => '使用对齐后的字幕';

  @override
  String get alignPreview => '在播放器中预览';

  @override
  String get alignOriginal => '恢复原始字幕';

  @override
  String get alignApplied => '已应用对齐字幕';

  @override
  String get alignPreviewing => '正在预览对齐字幕';

  @override
  String get alignRetained => '原字幕已保留，可以切换回来。';

  @override
  String get alignCoverage => '匹配对白覆盖率';

  @override
  String get alignError => '独立锚点误差 P95';

  @override
  String get alignScale => '时间轴缩放';

  @override
  String get alignOffset => '时间轴偏移';

  @override
  String get alignInvalid => '对齐后的异常字幕';

  @override
  String get alignEvidence => '指标表示与参考字幕的一致程度，不是正确概率。当前支持固定偏移和线性校正。';

  @override
  String get alignChooseFiles => '请先选择本地 SRT 字幕和另一份参考 SRT。';

  @override
  String get alignInsufficient => '能匹配的不同对白太少，请换一份语言和版本相同的参考字幕。';

  @override
  String get alignReadFailed =>
      '无法读取或处理字幕。请使用有效的 UTF-8 SRT，每个文件最多 4 MB、12,000 条。';

  @override
  String get alignApplyFailed => '切换字幕失败，请检查选中的字幕后重试。';

  @override
  String get alignSourceChanged => '当前字幕已切换，请恢复原字幕或重新对齐。';

  @override
  String get alignDelayHelp => '正值让字幕晚一点出现，负值让字幕早一点出现。字幕文件不变。';

  @override
  String get alignHistoryEmpty => '本次播放尚未应用对齐结果。';

  @override
  String get alignHistorySession => '记录仅限本次播放。生成的字幕副本保留在应用存储中。';

  @override
  String get alignCollapse => '收起并继续观看';

  @override
  String get alignPreviewAnchor => '跳到检查字幕的时间点';

  @override
  String get alignReset => '重置延迟';

  @override
  String get alignReferenceSaved => '使用已保存的语音识别字幕';

  @override
  String get alignTvNoReference => '还没有可用的参考字幕。请先在“在线字幕”中下载一份匹配的 SRT，或使用手动偏移。';

  @override
  String get alignNoSource => '请选择外部或已保存的 SRT 字幕。此处暂不支持内嵌和图片字幕。';

  @override
  String get webPlaybackTitle => 'Web 播放服务';

  @override
  String get webPlaybackDescription => '在同一局域网内，用浏览器观看共享媒体。';

  @override
  String get webPlaybackEnabled => '启用 Web 播放服务';

  @override
  String get webPlaybackInterface => '局域网接口';

  @override
  String get webPlaybackNoNetwork => '没找到本机的 IPv4 地址，请连接局域网后重试。';

  @override
  String get webPlaybackAddress => '浏览器访问地址';

  @override
  String get webPlaybackPreview => '打开浏览器';

  @override
  String get webPlaybackPairing => '连接新设备';

  @override
  String get webPlaybackCode => '配对码';

  @override
  String get webPlaybackCodeHelp => '在另一台设备打开上方地址，输入配对码。有效期 5 分钟。';

  @override
  String get webPlaybackRefreshCode => '换一个配对码';

  @override
  String get webPlaybackExpired => '配对码已过期，请换一个。';

  @override
  String get webPlaybackShare => '共享文件夹';

  @override
  String get webPlaybackShareHelp => '只共享已启用且勾选的文件夹。取消共享会停止对应的播放。';

  @override
  String get webPlaybackNoScopes => '把文件夹加入媒体库，扫描后即可共享。';

  @override
  String get webPlaybackSessions => '正在观看';

  @override
  String get webPlaybackNoSessions => '还没有设备在观看。';

  @override
  String get webPlaybackEndSession => '结束远端播放';

  @override
  String get webPlaybackDirect => '原画直出';

  @override
  String get webPlaybackKeepOpen => '请保持 App 运行。各浏览器支持的格式不同。';

  @override
  String get webPlaybackHttpNotice => '请在可信局域网使用，HTTP 传输未加密。关闭服务会断开所有设备。';

  @override
  String get webPlaybackFailed => 'Web 播放服务设置失败，请检查网络和 8090 端口是否可用。';

  @override
  String get webPlaybackCopied => '地址已复制';

  @override
  String get webPlaybackStopped => '服务已关闭';

  @override
  String get tvViewDetails => '影片详情';

  @override
  String get tvSeekHint => '左右预览 · 确认定位 · 返回取消';

  @override
  String get tvPreciseHint => '按上键精细定位';

  @override
  String get syncTitle => '共享空间';

  @override
  String get syncDescription => '同步偏好、资源身份与观看记录。凭据和目录授权保留在本机。';

  @override
  String get syncEnable => '启用空间同步';

  @override
  String get syncDisable => '暂停同步';

  @override
  String get syncNow => '立即同步';

  @override
  String get syncEnabled => '空间同步已启用';

  @override
  String get syncDisabled => '空间同步未启用';

  @override
  String get syncCoverageTitle => '同步内容';

  @override
  String get syncCoverageEntry => '同步哪些内容';

  @override
  String get syncCoverageEntryHint => '按来源类型查看连接、密码、媒体目录和观看记录是否同步。';

  @override
  String get syncCoverageIntro => '开始同步后，空间按下表处理本机的媒体源。其他设备加入空间后会自动获得这些来源。';

  @override
  String get syncCoverageSource => '来源';

  @override
  String get syncCoverageConnection => '连接';

  @override
  String get syncCoverageSecret => '密码';

  @override
  String get syncCoverageLibrary => '媒体与观看记录';

  @override
  String get syncCoverageNetwork => 'SMB、WebDAV、FTP、SFTP、S3';

  @override
  String get syncCoverageMediaServers => 'Jellyfin、Emby、Plex';

  @override
  String get syncCoverageCloudDrives => 'OneDrive、Dropbox、Google Drive';

  @override
  String get syncCoverageLocal => '本地文件夹、DLNA';

  @override
  String get syncCoverageAuto => '自动加入';

  @override
  String get syncCoverageEncrypted => '加密同步';

  @override
  String get syncCoverageSynced => '同步';

  @override
  String get syncCoverageAccountFolder => '账号与目录';

  @override
  String get syncCoverageSignInEach => '各自登录';

  @override
  String get syncCoverageStaysLocal => '留在本机';

  @override
  String get syncCoverageNotSynced => '不同步';

  @override
  String get syncCoverageNoteSecrets =>
      '密码和媒体服务器令牌用空间密钥加密后同步，服务器看不到明文。云盘的登录令牌会轮换，每台设备需自行登录同一账号。';

  @override
  String get syncCoverageNoteWebdav => 'WebDAV 包含坚果云、123 云盘。';

  @override
  String get syncCoverageNoteHistory => '现有本机观看记录不会自动导入。';

  @override
  String get syncCoverageNoteJoin => '加入已有空间时，本机原有的来源不会带入空间，退出空间后恢复。';

  @override
  String get syncCoverageNoteDelete => '在某台设备上删除已同步的连接，只会从这台设备移除。';

  @override
  String get syncCoverageAccept => '同意并继续';

  @override
  String syncCatalogProgress(int done, int total) {
    return '正在上传媒体目录：$done / $total';
  }

  @override
  String syncFailure(String code) {
    return '同步未完成（$code），缓存数据已保留。';
  }

  @override
  String get syncMemberPaused => '空间套餐已到期或已变更，你的同步已暂停，请联系空间管理员。';

  @override
  String get syncSources => '共享来源';

  @override
  String get syncResources => '资源与观看记录';

  @override
  String get syncHistory => '观看记录';

  @override
  String get syncHistoryNotSynced => '此影片尚未加入同步，暂时无法查看共享观看记录。请在设置中检查来源和同步状态。';

  @override
  String get syncHistoryEmpty => '暂无观看记录。';

  @override
  String get syncRestore => '恢复到这里';

  @override
  String get syncRestoreConfirm => '将当前点保留为历史，并从所选位置开启新会话？';

  @override
  String get syncConflict => '另一设备修改了数据';

  @override
  String get syncConflictDescription => '你的提案已保留，请查看最新状态后选择保留哪次修改。';

  @override
  String get syncKeepMine => '保留我的修改';

  @override
  String get syncKeepCloud => '采用云端状态';

  @override
  String get syncCandidates => '离线续播候选';

  @override
  String get syncEmpty => '暂无共享记录。';

  @override
  String get syncOnlyEpisode => '字幕选择：仅本集／资源';

  @override
  String get syncWholeSeries => '字幕选择：整部剧';

  @override
  String get syncReplace => '确认内容已替换';

  @override
  String get syncReplaceConfirm => '为新内容登记新的资源身份？原观看记录将保留在旧资源上。';

  @override
  String get syncLegacyDatabase => '此旧版媒体库需要显式迁移。数据已保留，请先备份后转换。';

  @override
  String get syncPublicTemplate => '共享源模板与扫描规则';

  @override
  String get syncScanRoots => '相对扫描目录（每行一个）';

  @override
  String get syncScanExclusions => '相对排除目录（每行一个）';

  @override
  String get syncMediaOverrides => '共享选图与人工元数据';

  @override
  String get syncHidden => '在此账号隐藏';

  @override
  String get syncTitleOverride => '显示标题';

  @override
  String get syncOverviewOverride => '简介';

  @override
  String get syncArtworkKey => 'TMDB 海报路径（可选）';

  @override
  String get syncDiscardCandidate => '保留云端当前点与本机历史';

  @override
  String get syncStateWatched => '标记已看';

  @override
  String get syncStateUnwatched => '标记未看';

  @override
  String get syncStateClear => '清除当前进度';

  @override
  String get syncDevice => '设备';

  @override
  String get syncEvent => '事件';

  @override
  String get syncCurrent => '当前续播点';

  @override
  String get syncRuleSaveFailed => '共享字幕规则未保存，本次播放仍使用本机选择。';

  @override
  String get syncRevoke => '撤销同步访问';

  @override
  String get syncRevokeConfirm => '撤销此设备的同步访问？本机缓存会保留。账号登录和 Relay 访问分别管理。';

  @override
  String get syncReactivate => '重新登录并恢复本设备';

  @override
  String get syncDevices => '同步设备';

  @override
  String get syncThisDevice => '本机';

  @override
  String get syncSpaceTitle => '共享空间';

  @override
  String get syncSpaceDescription => '在多台设备上共享媒体和观看记录。';

  @override
  String get syncSpaceCreating => '正在创建空间…';

  @override
  String get syncSpacePreparingDevice => '正在为此设备准备同步和远程访问权限…';

  @override
  String get syncSpaceCreate => '创建共享空间';

  @override
  String get syncSpaceJoin => '新设备加入';

  @override
  String get syncSpaceCreateHint =>
      '创建空间无需邮箱，可选设空间密码。本机将成为管理员，已有媒体源和观看记录会移入新空间。';

  @override
  String get syncSpaceJoinHint =>
      '请在已加入空间的设备上扫码或输入配对码，批准新设备加入。本机原有的媒体源和观看记录会暂时隐藏，退出后恢复。';

  @override
  String get syncSpaceRecover => '恢复空间';

  @override
  String get syncSpaceEmailRegisterAction => '注册';

  @override
  String get syncSpaceEmailLoginAction => '登录';

  @override
  String get syncSpaceRecoverAction => '恢复';

  @override
  String get syncSpaceJoinAction => '加入';

  @override
  String get syncSpaceCreateAction => '创建';

  @override
  String get syncSpaceEmailRegisterHint => '通过邮箱验证码注册，完成后登录。';

  @override
  String get syncSpaceEmailRegister => '注册邮箱账号';

  @override
  String get syncSpaceEmailLoginHint => '已经有邮箱账号时使用。';

  @override
  String get syncSpaceEmailLogin => '邮箱登录';

  @override
  String get syncSpaceEmailFooter => '用邮箱登录。你也可以设置空间密码，在新设备上解锁保存的服务密码。';

  @override
  String get syncSpaceEmailSection => '邮箱账号';

  @override
  String get syncSpaceRecoverHint =>
      '已关联邮箱时，用邮箱登录。否则请输入空间 ID 和空间密码。空间 ID 可在空间设置中查看。';

  @override
  String get syncSpaceJoinByDevice => '用已有设备扫码加入';

  @override
  String get syncSpaceJoinExisting => '加入已有空间';

  @override
  String get syncSpaceRecommended => '不使用邮箱';

  @override
  String get syncSpaceRecoveryKey => '恢复密钥';

  @override
  String get syncSpaceRecoveryKeyFormat => '恢复密钥格式不正确，请输入以 OPX1. 开头的完整密钥。';

  @override
  String get syncSpaceRecoveryKeyInvalid => '恢复密钥无效，请确认使用的是该空间最新的密钥。';

  @override
  String get syncSpaceRecoveryWarning =>
      '请妥善保存这份密钥，持有它即可恢复共享空间。若所有设备与密钥都丢失，将无法找回。';

  @override
  String get syncSpaceNoKey => '本设备未保存恢复密钥，可生成一份替代密钥。';

  @override
  String get syncSpaceCopyKey => '复制密钥';

  @override
  String get syncSpaceSavedKey => '已保存密钥';

  @override
  String get syncSpaceRotateKey => '更换恢复密钥';

  @override
  String get syncSpaceRotateWarning => '旧恢复密钥将立即失效，已配对设备仍可使用。请保存新的密钥。';

  @override
  String get syncSpaceWaiting => '请管理员在已有设备的「共享与同步 → 添加设备」中扫码或输入配对码批准。';

  @override
  String get syncSpaceExpires => '配对码 5 分钟有效，已有设备确认前不会共享数据。';

  @override
  String syncSpaceSafetyCode(String code) {
    return '安全码 $code';
  }

  @override
  String get syncSpaceKeyWaiting =>
      '请在已同步密码的设备打开「共享与同步 → 设备管理 → 添加设备」，扫描此二维码并批准。';

  @override
  String get syncSpaceKeyMissing => '本设备还未同步密码';

  @override
  String get syncSpaceKeyMissingDescription => '输入空间密码以解锁此设备。';

  @override
  String get syncSpaceGetKey => '从已有设备获取';

  @override
  String get syncSpaceApprove => '添加设备';

  @override
  String get syncSpaceVerify => '请核对设备名称与配对码。批准后，这台设备可以访问共享媒体库和远程媒体服务。';

  @override
  String get syncSpaceReject => '拒绝';

  @override
  String get syncSpaceCode => '配对码';

  @override
  String get syncSpaceScan => '扫描新设备二维码';

  @override
  String get syncSpaceCameraFallback => '摄像头不可用或未获授权，请返回后输入配对码。';

  @override
  String get syncSpaceRequestFailed => '请检查网络和输入的密钥或配对码。配对已过期或被拒绝时，请生成新码。';

  @override
  String get syncSpaceRetry => '重新生成配对码';

  @override
  String get syncSpaceLeave => '断开本空间';

  @override
  String get syncSpaceLeaveWarning =>
      '重新加入时，请用关联邮箱登录，或输入空间 ID 和空间密码。断开后，本机将停止同步和远程访问，移除空间的媒体源、观看记录和设置，并恢复加入前的本机内容。';

  @override
  String get syncSpaceLinkAccount => '关联邮箱账号';

  @override
  String get syncSpaceAccountLinked => '已关联邮箱账号';

  @override
  String get syncSpaceAccountDescription => '关联邮箱后可通过邮箱访问此空间。';

  @override
  String get syncSpaceAccountConflict => '该邮箱或空间已有关联，请使用原空间。两个空间的数据不会自动合并。';

  @override
  String get remoteSpaceHint => '远程访问权限由空间自动授予，请在空间设置中管理设备与权限。';

  @override
  String get remoteSpaceJoinHint => '在设置中加入空间，即可自动获得空间媒体服务的远程访问权限。';

  @override
  String get userFeedback => '用户反馈';

  @override
  String get userFeedbackPlaceholder => '发生了什么？你期望的结果是什么？请勿填写密码等敏感信息。';

  @override
  String get userFeedbackName => '姓名（选填）';

  @override
  String get userFeedbackEmail => '邮箱（选填）';

  @override
  String get userFeedbackSubmit => '发送反馈';

  @override
  String get userFeedbackSuccess => '感谢你的反馈！';

  @override
  String get userFeedbackError => '反馈发送失败，请重试。';

  @override
  String get userFeedbackRequired => '请填写问题描述。';

  @override
  String get userFeedbackRequiredLabel => '（必填）';

  @override
  String get userFeedbackUnavailable => '反馈功能暂不可用，请稍后重试。';

  @override
  String get userFeedbackMessage => '问题描述';

  @override
  String get updateCheck => '检查更新';

  @override
  String get updateChecking => '正在检查…';

  @override
  String updateAvailable(String version) {
    return '发现新版本 $version';
  }

  @override
  String get updateViewRelease => '查看更新';

  @override
  String get updateLater => '稍后';

  @override
  String get updateIgnore => '忽略此版本';

  @override
  String get updateCurrent => '当前已是最新可用版本。';

  @override
  String get updateRequiredTitle => '需要更新';

  @override
  String get updateRequiredSync => '更新 OpenPlayX 后才能继续同步空间。';

  @override
  String get updateAppleTvInstructions =>
      '在 Apple TV 上打开 App Store，搜索 OpenPlayX，然后选择「更新」。';

  @override
  String get updateCheckFailed => '检查更新失败，请重试。';

  @override
  String get updateOpenFailed => '无法打开更新页面。';

  @override
  String get connectorBindTitle => '绑定 Connector';

  @override
  String get connectorBindHint => '在 Connector 网页生成配对码，扫码或输入后绑定。';

  @override
  String connectorBindConfirm(String name, String space, String code) {
    return '将“$name”绑定到当前空间？\n\n空间：$space\n配对码：$code\n\n此空间的设备将可以访问该 Connector 发布的媒体服务。';
  }

  @override
  String get connectorBindApprove => '核对并绑定';

  @override
  String get connectorBindScan => '扫描 Connector 二维码';

  @override
  String get connectorBindDone => '已批准绑定，Connector 将自动完成连接。';

  @override
  String get connectorBindInvalid => '请输入有效的 10 位 Connector 配对码，或扫描其二维码。';

  @override
  String get connectorBindExpired => '配对码已过期或已使用，请在 Connector 网页重新生成。';

  @override
  String get connectorBindFailed => '未能绑定 Connector，请检查网络，并确认本设备是空间管理员。';

  @override
  String get connectorBindAdminRequired => '请在空间管理员设备上扫码绑定 Connector。';

  @override
  String get connectorKeyTitle => '授权密码同步';

  @override
  String connectorKeyConfirm(String name) {
    return '允许「$name」同步媒体密码？\n\nApp 会加密空间密钥，只有此 Connector 能解开。它会加密并共享服务密码，方便空间内的设备登录。它也能解密空间里的其他已保存密码。';
  }

  @override
  String get connectorKeyApprove => '授权';

  @override
  String get connectorKeyNeedsScan =>
      '请扫描 Connector 上的二维码，或粘贴该页面复制的配对链接。只输入 10 位配对码无法传递加密密钥。';

  @override
  String get connectorKeyMissing => '请先在本机解锁空间，再试一次。';

  @override
  String get syncCurrentAccountRole => '当前账号角色';

  @override
  String get syncDeviceRoleAdmin => '管理员';

  @override
  String get syncDeviceRoleMember => '家庭成员';

  @override
  String get syncDeviceRoleUnknown => '尚未确认，请同步后查看';

  @override
  String get syncDeviceRolesHint =>
      '一个空间可以有多台管理员设备。管理员可批准设备加入及 Connector 绑定；成员可同步和播放共享媒体。';

  @override
  String get syncSpaceOverview => '空间信息';

  @override
  String get syncSpaceOverviewHint => '此空间关联的全部信息：账号、设备、Connector、媒体服务与共享资源。';

  @override
  String get syncSpaceId => '空间 ID';

  @override
  String get syncSpaceLinkedEmail => '关联邮箱';

  @override
  String get syncSpaceNoEmail => '未关联';

  @override
  String get syncSpaceE2eeKey => '端到端密钥';

  @override
  String get syncSpaceKeyReady => '已建立';

  @override
  String get syncSpaceKeyBackedUp => '已建立 · 可用恢复密钥找回';

  @override
  String get syncSpaceKeyNone => '未建立';

  @override
  String get syncSpaceRecoveryVersion => '恢复密钥版本';

  @override
  String get syncSpaceRoles => '角色';

  @override
  String syncSpaceRoleCounts(int admins, int members) {
    return '管理员 $admins · 成员 $members';
  }

  @override
  String get syncSpaceResourceSummary => '资源';

  @override
  String syncSpaceResourceCounts(int sources, int resources) {
    return '共享来源 $sources · 资源 $resources';
  }

  @override
  String get syncSpaceConnectors => '绑定的 Connector';

  @override
  String get syncSpaceNoConnectors => '此空间尚未绑定 Connector。';

  @override
  String get syncSpaceServices => '媒体服务';

  @override
  String get syncSpaceNoServices => '暂无媒体服务。';

  @override
  String get syncSpaceStatusEnabled => '已启用';

  @override
  String get syncSpaceStatusDisabled => '已停用';

  @override
  String get syncSpaceDeviceRevoked => '已撤销';

  @override
  String syncSpaceServiceCount(int count) {
    return '$count 个服务';
  }

  @override
  String get syncProgressUploads => '播放进度上传';

  @override
  String get syncProgressQueued => '等待上传';

  @override
  String get syncProgressQueuedHint => '联网后自动上传。';

  @override
  String get syncProgressUnmapped => '等待资源登记';

  @override
  String get syncProgressUnmappedHint => '资源登记后自动加入上传队列。';

  @override
  String get syncProgressUploadsFooter => '仅统计播放进度；媒体目录上传进度见页面顶部。';

  @override
  String get serverEnvironment => '服务器环境';

  @override
  String get serverProduction => '正式服务器';

  @override
  String get serverTest => '测试服务器（api-local）';

  @override
  String get serverEnvironmentDescription => '切换服务器后需重启 App。';

  @override
  String get serverSwitchTitle => '下次启动时切换服务器？';

  @override
  String get serverSwitchDescription =>
      '各服务器使用独立的本地数据和凭据。首次进入测试服务器时为空白状态，切回正式服务器后原有数据仍在，不会删除视频文件。保存后请完全退出所有 App 窗口，再重新打开。';

  @override
  String get serverRestartRequired => '需要重启 App';

  @override
  String get serverRestartDescription =>
      '选择已保存。请完全退出所有 App 窗口，再重新打开。在此之前，App 仍使用当前服务器和数据。';

  @override
  String get syncWatchGroup => '观看组';

  @override
  String get syncWatchGroupDefault => '默认观看组';

  @override
  String get syncWatchGroupIndependent => '独立观看（新观看组）';

  @override
  String get syncWatchGroupName => '观看组名称';

  @override
  String get syncWatchGroupHint => '同组共用观看进度，各组均可观看共享内容。';

  @override
  String get syncWatchGroupChangeHint => '本机会使用新观看组的观看进度。已有进度和正在播放的内容仍记在原观看组。';

  @override
  String get syncScanImage => '从相册识别二维码';

  @override
  String get syncScanImageFailed => '未能识别有效的二维码，请选择未过期的配对截图。';

  @override
  String get spaceManagementTitle => '共享与同步';

  @override
  String get spaceHomeHint => '管理家庭共享内容、观看组和接入设备。';

  @override
  String get spaceFamilyWatching => '家庭观看';

  @override
  String get spaceViewingGroups => '观看组';

  @override
  String get spaceDevicesTitle => '设备管理';

  @override
  String get spaceMediaConnections => '媒体与连接';

  @override
  String get spaceSharedMedia => '共享内容';

  @override
  String get spaceConnections => '远程访问';

  @override
  String get spaceConnectionDetails => 'Relay 连接与诊断';

  @override
  String get spaceSettingsTitle => '空间设置';

  @override
  String get spaceSyncPreferences => '同步详情';

  @override
  String get spaceAccountRecovery => '账号管理';

  @override
  String get spaceThisViewingGroup => '本设备所在观看组';

  @override
  String get spaceSearchResources => '搜索资源名称';

  @override
  String get spaceShowMore => '显示更多';

  @override
  String get subtitleSize => '字幕大小';

  @override
  String get subtitleDefaultLanguage => '默认字幕语言';

  @override
  String get asrOpenAiCompatible => '兼容 OpenAI';

  @override
  String get errSelectSmbShare => '请先选择 SMB 共享文件夹。';

  @override
  String get errConfigureSmbShare => '请配置目标 SMB 共享文件夹。';

  @override
  String get errTargetFolderIsFile => '目标文件夹位置已存在同名文件。';

  @override
  String get errPartialDestinationChanged => '目标文件的已传输部分已更改，请重新传输。';

  @override
  String get errInvalidDestinationName => '目标文件名无效。';

  @override
  String get errWriteFolderRelative => '文件夹必须使用相对于媒体源根目录的路径。';

  @override
  String get errTransferTooLarge => '文件大小超出预期。';

  @override
  String get errTransferIncomplete => '文件传输未完成。';

  @override
  String get errDestinationNotDirectory => '目标路径不是文件夹。';

  @override
  String get errSourceNotWritable => '无法写入目标媒体源。';

  @override
  String get errTransferCancelled => '传输已取消。';

  @override
  String get errTransferSameNameLimit => '同名文件过多。';

  @override
  String get syncEventPause => '已暂停';

  @override
  String get syncEventComplete => '已看完';

  @override
  String get syncEventExit => '已关闭播放器';

  @override
  String get syncEventSeekBefore => '跳转前';

  @override
  String get syncEventProgress => '已保存进度';

  @override
  String get syncEventStart => '开始播放';

  @override
  String get syncEventBackground => '应用进入后台';

  @override
  String get syncEventMarkWatched => '已标记为看过';

  @override
  String get syncEventMarkUnwatched => '已标记为未看';

  @override
  String get syncEventClear => '已清除进度';

  @override
  String get syncEventRestoreBefore => '恢复进度前';

  @override
  String get syncEventRestore => '已恢复进度';

  @override
  String get billingPaymentIssue => '续费付款有问题。请到原订阅平台更新付款方式。';

  @override
  String get billingConfirmed => '空间订阅已更新。';

  @override
  String get billingMemberCount => '空间成员';

  @override
  String get billingRelayTraffic => 'Relay 流量';

  @override
  String billingRelayUsage(String used, String total) {
    return '$used / $total GB';
  }

  @override
  String billingRenewsOn(String date) {
    return '将于 $date 续费';
  }

  @override
  String billingAccessEnds(String date) {
    return '已关闭自动续费，权益保留至 $date。';
  }

  @override
  String get billingContactAdmin => '如需变更套餐，请联系空间管理员。';

  @override
  String get billingRelayContactAdmin => '空间的 Relay 流量已用完。请联系管理员，或等下个账期。';

  @override
  String get billingMemberLimit => '空间成员已达上限。可为这台设备选择现有成员，或查看套餐。';

  @override
  String get billingLocalPlayback => '套餐由空间成员共享，本地播放始终可用。';

  @override
  String get billingFamilyPlans => '家庭套餐';

  @override
  String get billingContinue => '继续';

  @override
  String get billingConfirmPlan => '确认套餐';

  @override
  String billingChannel(String channel) {
    return '付款渠道：$channel';
  }

  @override
  String get billingRenewalTerms => '按月付费并自动续费。请在付款页面确认最终金额和续费日期。';

  @override
  String get billingChangeTerms => '付款前确认实际扣款（含可能的差价）和生效日期。';

  @override
  String get billingCancelTerms => '在原订阅平台关闭自动续费。本期结束前仍可使用付费套餐，到期后按免费套餐额度使用。';

  @override
  String get billingManageTerms => '到原订阅平台管理续费、更新付款方式或查看账单。';

  @override
  String get billingManageOnOtherDevice => '请在手机或电脑上的 OpenPlayX 中管理套餐。';

  @override
  String get billingManageAppleTv => '在 Apple TV 上打开「设置」，进入你的账户，然后选择「订阅」。';

  @override
  String get billingTitle => '订阅';

  @override
  String get billingLoginRequired => '请先在空间设置中登录并关联账号，再购买订阅。';

  @override
  String get billingUnavailable => '暂时无法获取订阅信息，请稍后重试。';

  @override
  String get billingNotConfigured => '订阅购买暂未开放。';

  @override
  String get billingRefresh => '刷新用量';

  @override
  String get billingRestore => '恢复购买';

  @override
  String get billingRestoreDone => '已恢复订阅。';

  @override
  String get billingRestoreNothing => '没有可恢复的购买。';

  @override
  String get billingManage => '管理订阅';

  @override
  String get billingBuy => '订阅';

  @override
  String get billingUsed => '已用流量';

  @override
  String get billingAvailable => '可用流量';

  @override
  String get billingReserved => '会话预留中';

  @override
  String get billingHeld => '待核对流量';

  @override
  String get billingExpiry => '本期到期时间';

  @override
  String billingNextPlan(String plan, String date) {
    return '$date 起改为$plan';
  }

  @override
  String get billingScheduledPlan => '已预约';

  @override
  String get billingMonthly => '每月';

  @override
  String get billingProcessing => '正在等待购买确认…';

  @override
  String get billingOriginalChannel => '请到原订阅平台管理此订阅。';

  @override
  String get billingStoreUnavailable => '此设备暂时无法使用商店订阅，请稍后重试。';

  @override
  String get billingPurchaseFailed => '未能确认购买结果。请刷新或恢复购买后重试。';

  @override
  String get billingPlanFree => '免费版';

  @override
  String get billingPlanFamily6 => '家庭基础版';

  @override
  String get billingPlanFamily12 => '家庭高级版';

  @override
  String get billingPlanRelay30 => 'Relay 轻量版';

  @override
  String get billingPlanRelay100 => 'Relay 标准版';

  @override
  String get billingPlanRelay500 => 'Relay 大流量版';

  @override
  String get billingRestoreBeforeChange => '请先恢复购买，再变更订阅。';

  @override
  String get billingPurchaseInProgress => '已有购买流程进行中，请先完成或稍后重试。';

  @override
  String get billingQuotaExhausted => '空间的 Relay 流量已用完。可升级套餐，或等下个账期。';

  @override
  String get billingIntro => '为家人共享与远程播放，选一个合适的套餐。';

  @override
  String get billingCurrentPlan => '当前套餐';

  @override
  String get billingNoSubscription => '无需订阅';

  @override
  String get billingFreeDescription => '不订阅，也能享用这些基础权益。';

  @override
  String get billingChoosePlan => '选择套餐';

  @override
  String get billingPricePending => '价格待确认';

  @override
  String billingMonthlyTraffic(String amount) {
    return '$amount GB / 月';
  }

  @override
  String billingMembers(int count) {
    return '$count 位家庭成员';
  }

  @override
  String billingSpeed(String amount) {
    return '最高 $amount MB/s';
  }

  @override
  String get usageTitle => '用量';

  @override
  String usageAmount(String amount) {
    return '$amount GB';
  }

  @override
  String usageTotal(String amount) {
    return '本期共 $amount GB';
  }

  @override
  String usageUsed(String amount) {
    return '已用 $amount GB';
  }

  @override
  String get usageExhausted => '已用完';

  @override
  String usageProgress(String used, String total) {
    return '共 $total GB，已用 $used GB。';
  }

  @override
  String usageRenews(String date) {
    return '$date 更新额度';
  }

  @override
  String usageEnds(String date) {
    return '本期至 $date';
  }

  @override
  String get usageViewPlans => '看套餐';

  @override
  String get usageScope => '仅通过官方 Relay 的传输消耗额度。局域网直连和自建 Relay 不消耗这份流量。';

  @override
  String get usageNotEnabled => '流量计量尚未启用，启用后可在这里查看剩余额度。';

  @override
  String get plAudioCdRequired => 'CDA 只是音乐 CD 的音轨索引。请插入原始光盘，从 Windows 光驱打开音轨。';

  @override
  String get plProtectedAudioUnsupported =>
      '此音频已加密，暂不支持受保护的 Audible/AAX 播放。请选择有权使用的未加密音频。';

  @override
  String get tvSettingsDescription => '设置播放、字幕、外观与共享。\n更多选项可在对应页面中调整。';

  @override
  String get videoCacheTitle => '视频缓存';

  @override
  String get videoCacheDescription => '缓存视频索引、最近观看和已预加载的片段，退出或重启 App 后仍保留。';

  @override
  String get videoCacheSize => '缓存上限';

  @override
  String get videoCacheLimitDescription => '缓存达到上限时，自动清除最久未使用的视频缓存。';

  @override
  String get videoCacheUsed => '已缓存';

  @override
  String get videoCacheClear => '清理视频缓存';

  @override
  String get videoCacheClearTitle => '清理视频缓存？';

  @override
  String get videoCacheClearDescription =>
      '清除已缓存的索引和视频片段，不影响原视频文件和观看记录。正在播放的视频缓存也会被清理，可能需要短暂重新缓冲。';

  @override
  String get videoCacheCleared => '视频缓存已清理。';

  @override
  String get videoCacheClearFailed => '清理失败，请重试。';

  @override
  String get videoCacheDisabled => '关闭';

  @override
  String get videoCacheUnavailable => '暂不可用';

  @override
  String get videoCacheAuto => '自动（推荐）';

  @override
  String get videoCacheAutoDescription => '根据设备可用空间动态调整；缓存满时自动清除最久未使用的视频缓存。';

  @override
  String get videoCacheFree => '设备可用空间';

  @override
  String get videoCacheActiveLimit => '当前生效上限';

  @override
  String get videoCacheLowSpace => '设备空间不足，已自动缩小缓存。';

  @override
  String get videoCachePaused => '设备空间不足，已暂停缓存，不影响播放。';

  @override
  String get plInfoDynamicRange => '片源动态范围';

  @override
  String get plInfoVideoOutput => '显示输出';

  @override
  String get plInfoRenderer => '视频渲染器';

  @override
  String aiViewOn(String platform) {
    return '去 $platform 看';
  }

  @override
  String aiViewOnPhone(String platform) {
    return '用手机去 $platform 看';
  }

  @override
  String aiViews(String count) {
    return '$count次观看';
  }

  @override
  String get aiInLibrary => '已在片库';

  @override
  String get aiJustOpened => '刚刚打开过';

  @override
  String get aiDownload => '下载';

  @override
  String aiDownloadFrom(String platform) {
    return '来自 $platform';
  }

  @override
  String get aiDownloadQuality => '画质';

  @override
  String get aiDownloadRecommended => '推荐，适合大多数屏幕';

  @override
  String get aiDownloadSharper => '画面更清晰，文件更大';

  @override
  String get aiDownloadSmall => '文件小';

  @override
  String get aiDownloadSmallest => '文件最小';

  @override
  String get aiDownloadNoRoom => '下载服务放不下';

  @override
  String get aiDownloadSubtitles => '字幕';

  @override
  String get aiDownloadNoSubtitles => '没有';

  @override
  String get aiDownloadSaveTo => '保存到';

  @override
  String aiDownloadInSource(String source) {
    return '来源「$source」';
  }

  @override
  String get aiDownloadServiceDecides => '由下载服务决定';

  @override
  String get aiDownloadAfterwards => '下载完以后';

  @override
  String get aiDownloadPlaysAfterwards => '可以直接播放';

  @override
  String get aiDownloadPlaysIfReachable => '能访问到文件就能播放';

  @override
  String get aiDownloadNote => '下载服务会在它那边下载并保存，不占用这台设备的空间。';

  @override
  String get aiDownloadStart => '让服务下载';

  @override
  String aiDownloadStartSize(String size) {
    return '让服务下载 · 约 $size';
  }

  @override
  String get aiDownloadTv => '让服务下载，在电视上看';

  @override
  String aiDownloadRequest(String title) {
    return '下载《$title》';
  }

  @override
  String aiDownloadRequestQuality(String title, String quality) {
    return '下载《$title》，$quality';
  }

  @override
  String get aiDownloadHandedOver => '好的，已交给下载服务。';

  @override
  String get aiDownloadQueued => '在下载服务那边排队';

  @override
  String get aiDownloadRunning => '下载服务正在下载';

  @override
  String aiDownloadRunningPercent(String percent) {
    return '下载服务正在下载 $percent';
  }

  @override
  String get aiDownloadFinishing => '快好了，正在整理文件';

  @override
  String aiDownloadSince(String time) {
    return '$time 开始';
  }

  @override
  String get aiDownloadKeepsGoing => '下载在下载服务那边进行，关掉 App 也会继续。';

  @override
  String get aiDownloadCancel => '取消下载';

  @override
  String get aiDownloadCannotCancel => '需要时请到下载服务里停止。';

  @override
  String get aiDownloadUnreachable => '暂时连不上下载服务，稍后会自动再试。';

  @override
  String get aiDownloadSearching => '下载完了，正在查找文件';

  @override
  String get aiDownloadReady => '可以播放';

  @override
  String get aiDownloadMissing => '下载完了，还不能播放';

  @override
  String get aiDownloadMissingHelp =>
      '文件保存在下载服务那边，已连接的来源里没有找到它。把存放它的文件夹添加为来源，就能在这里播放。';

  @override
  String get aiDownloadMissingTvHelp =>
      '文件保存在下载服务那边，已连接的来源里没有找到它。在手机或电脑的 OpenPlayX 里，把存放它的文件夹添加为来源。';

  @override
  String get aiDownloadAddSource => '添加来源';

  @override
  String get aiDownloadSearchAgain => '再找一次';

  @override
  String get aiDownloadFailed => '下载失败';

  @override
  String aiDownloadFailedHelp(String platform) {
    return '下载服务没有从 $platform 取到视频，可以稍后再试。';
  }

  @override
  String get aiDownloadNoSpace => '下载服务空间不够';

  @override
  String get aiDownloadNoSpaceHelp => '可以换小一点的画质，或清理它的空间。';

  @override
  String aiDownloadUseQuality(String quality, String size) {
    return '改用 $quality · 约 $size';
  }

  @override
  String get aiDownloadOtherQuality => '换画质';

  @override
  String get aiDownloadCancelled => '已取消';

  @override
  String get aiDownloadCancelledHelp => '下载服务已停止这个任务。';

  @override
  String get aiDownloadInterrupted => '已中断';

  @override
  String get aiDownloadInterruptedHelp => '下载服务重启过，或已移除这个任务，需要重新下载。';

  @override
  String get aiDownloadAgain => '重新下载';

  @override
  String get aiDownloadLive => '下载服务不能下载直播。';

  @override
  String get aiDownloadPlaylist => '这是播放列表，请选择其中一个视频。';

  @override
  String get aiDownloadTooLong => '视频太长，超出了下载服务的限制。';

  @override
  String get aiDownloadTooLarge => '文件太大，超出了下载服务的限制。';

  @override
  String get aiDownloadUnsupported => '下载服务不支持这个视频。';

  @override
  String get aiDownloadBusy => '下载服务的任务已满，等有任务完成后再试。';

  @override
  String get aiDownloadServiceGone => '这个下载服务已不再连接。';

  @override
  String get aiDownloadNoService => '没有可用的下载服务';

  @override
  String get aiDownloadNoServiceHelp => '连接后，可以让它远程下载视频。';

  @override
  String get aiDownloadNoServiceTvHelp =>
      '在手机或电脑的 OpenPlayX 里连接后，可以让它下载，再在电视上看。';

  @override
  String get aiDownloadConnect => '去连接';

  @override
  String get aiDownloadNeedsAuth => '下载服务需要授权';

  @override
  String get aiDownloadNeedsAuthHelp => '授权后再下载一次。';

  @override
  String get aiDownloadAuthorize => '去授权';

  @override
  String get aiDownloadServiceOffline => '连不上下载服务';

  @override
  String get aiDownloadServiceOfflineHelp => '可能已关机，或这台设备不在它的网络里。';

  @override
  String get aiDownloadTasks => '远程下载任务';

  @override
  String get aiDownloadTasksEmpty => '还没有远程下载任务';

  @override
  String get aiDownloadTasksActive => '进行中';

  @override
  String get aiDownloadTasksEnded => '已结束';

  @override
  String get aiResultPages => '资料来源';

  @override
  String get aiResultFiles => '来源里的文件';

  @override
  String get aiResultVideos => '网上的视频';

  @override
  String aiSourceNoAnswer(String source) {
    return '「$source」没有响应，结果可能不全。';
  }

  @override
  String get aiRetrySource => '重试这个来源';

  @override
  String get aiWebQuotaReached => '今天的联网搜索次数已用完，明天可以继续搜索。';

  @override
  String get aiTryAnother => '换个说法试试：';

  @override
  String get aiSuggestWeb => '从网上找几部开源短片';

  @override
  String aiVersionProgress(int position, int duration) {
    return '已看 $position / $duration 分钟';
  }

  @override
  String aiToolCallsSummary(int count) {
    return '工具调用 · $count';
  }

  @override
  String get aiReasoningDetails => '推理过程';

  @override
  String get deviceEnrollmentTitle => '设置本机设备';

  @override
  String deviceEnrollmentCount(int used, int limit) {
    return '设备数量：$used/$limit';
  }

  @override
  String get deviceEnrollmentFull => '设备数量已达上限。请选择一台设备退出登录，并用本机替换。';

  @override
  String get deviceEnrollmentAvailable => '可以直接在本机继续使用，也可以选择替换一台旧设备。';

  @override
  String get deviceEnrollmentReplace => '替换所选设备并继续';

  @override
  String get deviceEnrollmentContinue => '在本机继续使用';

  @override
  String get deviceEnrollmentConfirm => '所选设备将退出登录并失去访问权限。观看记录会保留，本机会接用它的观看组。';

  @override
  String get deviceEnrollmentAuthRequired => '请使用空间管理员账号重新登录后管理设备。';

  @override
  String get deviceEnrollmentRefresh => '刷新设备列表';

  @override
  String get spaceAutomaticSync => '自动同步已开启';

  @override
  String get spaceAutomaticSyncHint => '更改会在后台自动同步。';

  @override
  String get spaceSyncWaiting => '等待同步';

  @override
  String get spaceSyncWorking => '正在同步';

  @override
  String get pairingDeviceHeading => '添加一起观看的设备';

  @override
  String get pairingDevicePrepare => '在新设备选择「加入已有空间」，并保持二维码页面打开。';

  @override
  String get pairingDeviceReview => '扫码后核对设备名称，并选择观看组；确认后，新设备才会加入当前空间。';

  @override
  String get pairingConnectorHeading => '连接你的媒体服务';

  @override
  String get pairingConnectorPrepare =>
      '在 Connector 管理页打开「设置 → 空间绑定 → 生成配对码」，并保持配对码显示。';

  @override
  String get pairingConnectorReview =>
      '扫码后核对 Connector 名称；确认绑定后，当前空间即可访问它发布的媒体服务。';

  @override
  String get pairingPrepare => '先在另一台设备上准备';

  @override
  String get pairingConfirm => '确认前会核对信息';

  @override
  String get pairingManual => '改为输入配对码';

  @override
  String get pairingCodeHint =>
      '输入另一台设备显示的 10 位配对码，也可以粘贴配对链接。配对码有效期以生成端显示为准，过期请重新获取。';

  @override
  String get pairingReview => '下一步：核对信息';

  @override
  String get pairingScanHint => '扫描另一台设备显示的二维码，核对并确认后才会添加。';

  @override
  String get billingPrivacyPolicy => '隐私政策';

  @override
  String get billingTermsOfUse => '使用条款';

  @override
  String get accountDeleteTitle => '删除账号';

  @override
  String get accountDeleteDescription => '永久删除你的账号并在所有设备退出登录。';

  @override
  String get accountDeleteConfirmBody =>
      '你的 OpenPlayX 账号将永久删除，所有设备都会退出登录。如果还有有效订阅，请到原购买渠道单独取消续订。';

  @override
  String get accountDeleteConfirmAction => '确认永久删除';

  @override
  String get accountDeleteSignInAgain => '为保护你的账号，请重新登录这个账号。登录后会立即永久删除。';

  @override
  String get spacePasswordTitle => '空间密码';

  @override
  String get spacePasswordSetup => '设置空间密码';

  @override
  String get spacePasswordUnlock => '解锁空间';

  @override
  String get spacePasswordChange => '修改空间密码';

  @override
  String get spacePasswordHint =>
      '可选设置，至少 12 个字符。新设备输入后可解锁支持同步的服务凭据，空间密码不会发送到服务端。';

  @override
  String get spacePasswordUnlockHint => '输入一次空间密码，即可在本机使用已保存的服务密码。';

  @override
  String get spacePasswordConfirm => '确认空间密码';

  @override
  String get spacePasswordPrevious => '当前空间密码';

  @override
  String get spacePasswordInvalid => '密码不正确，或加密备份已变更，请重试。';

  @override
  String get spacePasswordLength => '请使用至少 12 个字符，且不超过 1,024 字节（UTF-8）。';

  @override
  String get spacePasswordMismatch => '两次输入的密码不一致。';

  @override
  String get spacePasswordForgot => '忘记空间密码';

  @override
  String get spacePasswordReset => '重设空间密码';

  @override
  String get spacePasswordResetWarning =>
      '重设会更换加密密钥，已保存的加密服务凭据需要重新填写；媒体库和观看记录会保留。继续前需要重新登录已关联的邮箱账号。';

  @override
  String get spacePasswordLegacyMissing =>
      '本设备没有现有的加密密钥。请从已有设备获取，或通过关联邮箱重设后重新填写服务凭据。';

  @override
  String get spacePasswordFailed => '请检查网络后重试。如果密码已在其他设备上修改，请重新打开此页面。';

  @override
  String get spacePasswordRemember =>
      '请记住此密码，无需另外保存恢复密钥。如果所有设备都无法解锁，可通过关联邮箱重设，但需要重新填写服务凭据。';

  @override
  String get spacePasswordSpaceId => '空间 ID';

  @override
  String get spacePasswordRecoverHint =>
      '已关联邮箱时，用邮箱登录。否则请输入空间 ID 和空间密码。空间 ID 可在空间设置中查看。';

  @override
  String get spacePasswordLegacyRecovery => '旧版恢复密钥';

  @override
  String get spacePasswordSkip => '暂不设置';

  @override
  String get spacePasswordSkipHint => '新设备需逐个填写服务密码或访问令牌。本机可以记住。';

  @override
  String get extLocalToken => '本机访问令牌';

  @override
  String get extLocalTokenHint => '令牌只保存在本机。使用此服务时无需输入空间密码。';

  @override
  String get spacePasswordAnonymousSkipHint =>
      '未关联邮箱且未设置空间密码时，丢失所有已加入设备后将无法恢复空间。之后可在空间设置中关联邮箱。';

  @override
  String get sourceAuthentication => '身份验证';

  @override
  String get sourceAccountAndPassword => '账号和密码';

  @override
  String sourceReuseSignInTitle(String host) {
    return '用已保存的登录连接 $host？';
  }

  @override
  String get sourceReuseSignInHelp =>
      '地址换成了另一台主机，或连接方式变了。确认它仍是你自己的服务器后，可以直接沿用原来的登录；不确定时请重新输入密码。';

  @override
  String get sourceReuseSignInUse => '沿用原来的登录';

  @override
  String get sourceReuseSignInAgain => '重新输入密码';

  @override
  String get errPasswordForNewAddress => '这个地址没有可沿用的登录，请输入密码后再连接。';

  @override
  String get sourceGuestAccess => '访客访问';

  @override
  String get sourceAddressDnsFailed => '无法解析此主机名。请检查拼写，或改用服务器 IP 地址。';

  @override
  String get sourceAddressProtocolMismatch => '此地址未按所选来源类型响应。请检查地址和端口。';

  @override
  String get sourceSftpFingerprint => 'SSH 主机密钥指纹（可选）';

  @override
  String get sourceSftpFingerprintInvalid => '请输入 OpenSSH 格式的 SHA256 主机密钥指纹。';

  @override
  String get sourceSftpFingerprintMismatch => 'SSH 主机密钥与已配置的指纹不匹配。请核实服务器身份。';

  @override
  String get flowNext => '继续';

  @override
  String get flowDetails => '了解更多';

  @override
  String get flowEmailTitle => '你的邮箱是什么？';

  @override
  String get flowEmailHint => '我们会发送一封验证码邮件。';

  @override
  String get flowCodeTitle => '查看邮箱验证码';

  @override
  String get flowAccountTitle => '设置登录密码';

  @override
  String get flowAccountHint => '至少 12 个字符，用于登录邮箱账号。';

  @override
  String get flowSyncTitle => '要同步服务密码吗？';

  @override
  String get flowSyncHint => '用于在新设备恢复空间并解锁已保存的服务凭据，与邮箱登录密码用途不同。';

  @override
  String get flowEnableSync => '开启密码同步';

  @override
  String get flowNewTitle => '设置一个空间密码';

  @override
  String get flowNewHint => '至少 12 个字符。用于空间恢复与换设备解锁，与邮箱登录密码不同。';

  @override
  String get flowConfirmTitle => '再输入一次';

  @override
  String get flowConfirmHint => '再输入一次刚设置的空间密码。';

  @override
  String get flowUnlockTitle => '解锁已保存的服务密码';

  @override
  String get flowUnlockHint => '这台设备只需解锁一次。';

  @override
  String get flowCurrentTitle => '输入当前空间密码';

  @override
  String get flowCurrentHint => '验证后，再设置新密码。';

  @override
  String get flowResetTitle => '重新开始密码同步？';

  @override
  String get flowResetHint => '服务密码需要重新填写。媒体库和观看记录会保留。';

  @override
  String get flowResetContinue => '继续，验证邮箱账号';

  @override
  String get flowResetVerify => '验证邮箱账号';

  @override
  String get flowResetVerifyHint => '输入邮箱账号的登录密码。';

  @override
  String get flowSpaceIdTitle => '输入空间 ID';

  @override
  String get flowSpaceIdHint => '可在原设备的空间设置中找到。';

  @override
  String get flowPasswordSaved => '密码同步已开启';

  @override
  String get flowPasswordChanged => '空间密码已修改';

  @override
  String get flowPasswordReset => '空间密码已重设';

  @override
  String get flowPasswordUnlocked => '此设备已解锁';

  @override
  String get flowAnonymousWarning =>
      '如果暂不设置密码，请保留一台已加入的设备；未关联邮箱且没有密码时，丢失所有设备后无法找回空间。';

  @override
  String get flowNotNow => '以后再说';

  @override
  String flowStep(int current, int total) {
    return '第 $current 步，共 $total 步';
  }

  @override
  String get flowSyncOff => '未开启密码同步';

  @override
  String get flowSyncOn => '已开启密码同步';

  @override
  String get flowDeviceLocked => '此设备待解锁';

  @override
  String get spaceHomeIdentity => '我的空间';

  @override
  String get spaceHomeDaily => '在设备上使用';

  @override
  String get spaceHomeManage => '管理空间';

  @override
  String get spaceHomeDevicesHint => '查看已加入空间的设备';

  @override
  String get spaceHomeMediaHint => '选择要共享的媒体源，查看共享媒体';

  @override
  String get spaceHomeRemoteHint => '管理家中 Connector、已发布服务和 Relay 用量';

  @override
  String get spaceHomeAccountHint => '管理邮箱和登录';

  @override
  String get spaceRemotePurpose => '在外也能访问家中服务';

  @override
  String get spaceRemoteHint => '先绑定家中的 Connector，再使用它发布的服务。';

  @override
  String get spaceConnectorMeaning => 'Connector 连接家中的服务';

  @override
  String get spaceConnectorMeaningHint => '把家中的 NAS 等服务接入空间。';

  @override
  String get spaceRelayMeaning => 'Relay 提供远程通道';

  @override
  String get spaceRelayMeaningHint => '在 App 和 Connector 之间转发连接，节点自动选择。';

  @override
  String get spaceRemoteEmpty => '还未连接家中设备';

  @override
  String get spaceRemoteEmptyHint => '按下方步骤在家中电脑或 NAS 上安装并绑定 Connector。';

  @override
  String get spaceDiagramPhone => '你的手机';

  @override
  String get spaceDiagramForward => '远程转发';

  @override
  String get spaceDiagramHome => '家中';

  @override
  String get spaceDiagramConnect => '连接服务';

  @override
  String get spaceDiagramServices => '家中服务';

  @override
  String get spaceDiagramAutomatic => 'Relay 节点自动选择，无需手动配置';

  @override
  String get spaceDiagramAccessible =>
      '远程访问路径：手机 App 通过 Relay 连接家中的 Connector，再访问文件或调用下载服务。Relay 节点自动选择。';

  @override
  String get spaceDiagramExamples => '文件 / 影音 / 下载';

  @override
  String get spaceConnectorDownload => '下载并安装 Connector';

  @override
  String get spaceConnectorDownloadStep => '1. 下载并安装 Connector';

  @override
  String get spaceConnectorBindStep => '2. 绑定到此空间';

  @override
  String get spaceConnectorDownloadFailed => '无法打开下载页面，请稍后重试。';

  @override
  String get spaceConnectorAdd => '添加 Connector';

  @override
  String get spaceAddDeviceHint => '扫描新设备上显示的二维码。';

  @override
  String get spaceReviewDevice => '核对加入请求';

  @override
  String get spaceDeviceGroupQuestion => '这台设备使用哪个观看组？';

  @override
  String get spaceDeviceNewGroup => '创建观看组';

  @override
  String get spaceDeviceConfirm => '确认并添加设备';

  @override
  String get spaceDeviceApproved => '已批准，新设备将自动加入。';

  @override
  String get syncSpaceJoining => '已获批准，正在设置这台设备…';

  @override
  String get spacePairingUnavailable => '此请求已失效。请在新设备上获取新的配对码。';

  @override
  String get spacePairingKeyMismatch => '二维码与加入请求不匹配。请在新设备上获取新的配对码。';

  @override
  String get spaceRemoteStatusUnavailable => '无法获取 Connector 状态';

  @override
  String get spaceRemoteNoPublishedServices => '暂无启用的服务';

  @override
  String get spaceRemoteServicesPublished => '家中服务已发布';

  @override
  String get spaceRemotePublishedHint => '可切换到外部网络试用已发布的服务，确认远程访问。';

  @override
  String get spaceRemoteSetupTitle => '设置 Connector';

  @override
  String get spaceRemoteInstallStepHint => '在家中常开的设备上安装并启动 Connector。';

  @override
  String get spaceRemoteBindStepHint => '扫描 Connector 显示的二维码，或输入配对码。';

  @override
  String get spaceRemotePublishStep => '3. 发布服务';

  @override
  String get spaceRemotePublishStepHint => '在 Connector 管理页添加并启用要共享的服务，然后刷新此页。';

  @override
  String get spaceRemoteHowItWorks => '如何使用远程访问';

  @override
  String get spaceRemoteMediaAccess => '媒体访问';

  @override
  String get spaceRemoteMediaAccessHint =>
      '照常从媒体库播放。可直连时优先直连，需要时通过 Relay 访问已发布的媒体源。';

  @override
  String get spaceRemoteServiceAccess => 'API / MCP 服务';

  @override
  String get spaceRemoteServiceAccessHint =>
      '在「设置 → 插件 → MCP 扩展」中查看已发布的 MCP 服务并检查连接。';

  @override
  String get spaceRemoteOtherServices => '其他已发布服务';

  @override
  String get spaceRemoteConnectorStatus => 'Connector 状态';

  @override
  String get spaceRemoteNoRelayReport => '尚无 Relay 连接报告。';

  @override
  String spaceRemoteLastRelayReport(String time) {
    return '最近一次 Relay 报告于 $time';
  }

  @override
  String get diagTitle => '诊断';

  @override
  String get diagHealth => '系统健康';

  @override
  String get diagChecking => '正在检查…';

  @override
  String diagIssues(int count) {
    return '$count 项需要关注';
  }

  @override
  String get diagNoIssues => '已验证项目未发现异常';

  @override
  String get diagNoVerifiedIssues => '暂无已验证的结果';

  @override
  String diagLastChecked(String time) {
    return '最近检查：$time';
  }

  @override
  String diagLastSync(String time) {
    return '最近尝试同步：$time';
  }

  @override
  String get diagPlaybackIssue => '播放与访问';

  @override
  String get diagSources => '媒体源';

  @override
  String get diagSync => '空间同步';

  @override
  String get diagPlayerStorage => '播放器与存储';

  @override
  String get diagExternal => 'AI 与外部服务';

  @override
  String get diagHealthy => '正常';

  @override
  String get diagAttention => '需关注';

  @override
  String get diagUnavailable => '不可用';

  @override
  String get diagUnconfigured => '未配置';

  @override
  String get diagUnknown => '未知';

  @override
  String get diagRecorded => '根据本机可用的最近状态判断。';

  @override
  String get diagUnchecked => '尚未验证当前状态。';

  @override
  String get diagTimeout => '检查超时，可以重试或检查连接设置。';

  @override
  String get diagCheckFailed => '暂时无法确认原因。';

  @override
  String get diagAccessDenied => '访问被拒绝，请检查来源权限或重新授权。';

  @override
  String get diagFileMissing => '找不到要打开的媒体。';

  @override
  String get diagNoRoute => '当前连接路径不可用。';

  @override
  String get diagSyncPending => '本机还有更改等待同步。';

  @override
  String get diagSyncFailed => '最近一次同步报告了异常。';

  @override
  String get diagSpaceKey => '先在本机解锁空间，再同步受保护的数据。';

  @override
  String get diagProfile => 'Relay 配置加载失败或已过期。';

  @override
  String get diagRelayConfigured => '已配置 Relay 路径，尚未验证当前连通性。';

  @override
  String get diagPaymentIssue => '订阅报告了付款问题。';

  @override
  String get diagLowDisk => '设备可用存储空间不足。';

  @override
  String get diagUnknownDisk => '本机支持播放，暂时无法读取可用空间。';

  @override
  String get diagUnsupportedPlayer => '本机没有受支持的播放引擎。';

  @override
  String get diagFolderReachable => '已用当前权限成功读取来源目录。';

  @override
  String diagConfiguredCount(int count) {
    return '已配置 $count 项';
  }

  @override
  String diagPending(int count) {
    return '待同步 $count 项';
  }

  @override
  String diagDisk(String amount) {
    return '本机可用空间：$amount GB';
  }

  @override
  String diagQuota(String amount) {
    return 'Relay 剩余额度：$amount GB';
  }

  @override
  String get diagSourceHint => '支持的直连来源可以检查目录。远程和云端来源使用最近记录的状态。';

  @override
  String get diagCheckFolder => '验证';

  @override
  String get diagRetrySync => '重试同步';

  @override
  String get diagOpenSettings => '打开相关设置';

  @override
  String get diagTechnical => '技术详情';

  @override
  String get diagReport => '报告与反馈';

  @override
  String get diagReportHint => '预览、复制或附带诊断报告。';

  @override
  String get diagReportPreview => '预览报告';

  @override
  String get diagPrivacy => '报告包含检查结果和时间，不含来源名称、路径、地址、凭据和媒体内容。';

  @override
  String get diagEnvironment => '包含应用与系统版本';

  @override
  String get diagSaveReport => '保存 JSON 报告';

  @override
  String get diagExportFailed => '无法导出报告，请重试。';

  @override
  String get diagFeedbackPrivacy =>
      '点击发送后，OpenPlayX 会发送你的留言和选中的报告。请勿在留言里填写私人信息。';

  @override
  String get diagReproSteps => '复现步骤（选填）';

  @override
  String get diagAttach => '附带诊断报告';

  @override
  String diagLastObserved(String time) {
    return '最近一次 Relay 报告：$time';
  }

  @override
  String get diagConnectorReported => 'Connector 曾上报使用的 Relay 节点，尚未验证当前连通性。';

  @override
  String get diagRecheckMedia => '重新检查此媒体';

  @override
  String get diagRetryPlayback => '返回并重试播放';

  @override
  String get diagMediaAccess => '文件访问';

  @override
  String get diagDirectPath => '直连路径';

  @override
  String get diagRelayPath => 'Relay 路径';

  @override
  String get diagDecoder => '解码';

  @override
  String get diagFileReachable => '来源列出了此文件，或设备已打开本地文件。';

  @override
  String get diagDirectReachable => '直连端点已响应，身份与配对记录一致。';

  @override
  String get diagDirectUnavailable => '本机未能验证直连端点。';

  @override
  String get diagRelayEntryReachable => 'Relay 入口已通过 TLS 检查，媒体访问仍待验证。';

  @override
  String get diagRelayEntryUnavailable => '无法连接或验证 Relay 入口。';

  @override
  String get diagConnectorRecent => 'Connector 最近上报了 Relay 节点。';

  @override
  String get diagConnectorStale =>
      '有 Connector 一段时间未上报 Relay 节点。如果播放受影响，请检查服务器。';

  @override
  String get diagSyncConflict => '配置更改发生冲突，请前往空间同步查看并处理。';

  @override
  String get diagCodecUnverified => '需要在播放器中打开此媒体，才能验证编码兼容性。';

  @override
  String get diagCompatibilityTried => '播放器已尝试备用解码引擎。';

  @override
  String get diagProtectedMedia => '此媒体需要音频光盘，或使用了播放器不支持的版权保护。';

  @override
  String get diagExternalVerified => '模型目录或工具列表已确认配置的能力。';

  @override
  String get diagExternalIncompatible => '服务已响应，但模型目录或工具列表与配置不符。';

  @override
  String get diagNetworkUnavailable => '当前连接无法访问来源。';

  @override
  String get diagCodecs => '检测到的编码';

  @override
  String get diagCodecIdentified => '已从文件元数据识别编码，仍需由播放器验证能否解码。';

  @override
  String get remotePlatformForgotPassword => '忘记密码？';

  @override
  String get remotePlatformForgotPasswordHelp =>
      '暂不支持在应用内重置邮箱密码。如已关联 Google 或 Apple 账号，可直接使用第三方登录；如需恢复空间，也可以通过已有设备扫码加入，或使用空间密码或恢复密钥找回。';

  @override
  String get remotePlatformEmailAlreadyRegistered => '该邮箱已注册，你可以直接切换到登录。';

  @override
  String get remotePlatformSwitchToLogin => '去登录';

  @override
  String get syncFailureUnavailable => '暂时无法连接同步服务，请检查网络后重试。本机缓存数据已保留。';

  @override
  String get syncFailureNetwork => '同步时网络连接失败，请检查网络后重试。';

  @override
  String get syncFailureStorageFull =>
      '空间的云端存储已满，暂时无法同步新的改动。改动已保存在本机，有可用容量后会自动同步。';

  @override
  String get syncFailureAuth => '同步登录状态已失效，请重新登录或重新验证此设备。';

  @override
  String get syncContinueLocal => '继续使用本地/缓存媒体';

  @override
  String get spaceNotJoinedStatus => '未加入空间';

  @override
  String get pairingApproveAdminRequired =>
      '仅空间管理员可以添加设备。请在管理员设备上扫码批准，或联系空间管理员操作。';

  @override
  String get pairingScanUnsupportedTv => '电视设备不支持摄像头扫码，请在下方手动输入配对码。';

  @override
  String get pairingScanUnsupportedPlatform => '当前平台不支持摄像头扫码，请在下方手动输入配对码。';

  @override
  String get pairingScanErrorPermission =>
      '未获得相机权限。请在系统设置中允许相机访问，或使用下方「从相册识别二维码」，也可返回手动输入配对码。';

  @override
  String get pairingScanErrorUnsupported =>
      '当前设备或模拟环境没有可用相机。可使用下方「从相册识别二维码」，或返回手动输入配对码。';

  @override
  String get pairingScanBackToManual => '返回手动输入配对码';

  @override
  String get syncCoverageSummaryAutoTitle => '会自动同步';

  @override
  String get syncCoverageSummaryAutoBody =>
      '网络共享与媒体服务器（Jellyfin、Emby、Plex）的连接信息、加密凭据、媒体库与同观看组的观看记录。';

  @override
  String get syncCoverageSummaryReloginTitle => '需在各设备重新登录';

  @override
  String get syncCoverageSummaryReloginBody =>
      '网盘来源会同步账号与目录配置，但登录授权不会同步，需在每台设备单独登录。';

  @override
  String get syncCoverageSummaryLocalTitle => '仅保留在本机';

  @override
  String get syncCoverageSummaryLocalBody => '本机文件夹与本地文件不会上传或同步到其他设备。';

  @override
  String get syncCoverageDetailsTitle => '查看完整同步对照表与说明';

  @override
  String get syncSpaceRolesPending => '待同步确认';

  @override
  String get spaceRemotePlainIntro =>
      '在外面也能访问家中的影片和媒体库。按以下步骤完成后，外出时即可自动连接家中媒体。';

  @override
  String get spaceRemoteStepDone => '已完成';

  @override
  String get spaceRemoteStepPending => '待完成';

  @override
  String get spaceRemoteBindDoneHint => '已绑定到当前空间，如需添加更多设备可再次绑定。';

  @override
  String get removeSource => '移除来源';

  @override
  String removeSourceTitle(String name) {
    return '移除来源「$name」？';
  }

  @override
  String get removeSourceWillClearTitle => '从应用中移除';

  @override
  String get removeSourceWillKeepTitle => '原文件不受影响';

  @override
  String removeSourceClearConnectionItems(int fileSources) {
    String _temp0 = intl.Intl.pluralLogic(
      fileSources,
      locale: localeName,
      other: '连接、登录信息，以及 $fileSources 个文件夹的库记录。',
      zero: '连接与登录信息。',
    );
    return '$_temp0';
  }

  @override
  String removeSourceActiveWorkNote(int playing, int running) {
    return '正在进行的 $playing 项播放和 $running 项任务会正常完成。';
  }

  @override
  String removeSourceClearFileSourceItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 项的库记录与观看进度。',
      zero: '该文件夹的库记录。',
    );
    return '$_temp0';
  }

  @override
  String get removeSourceKeepFilesDetail => '不会删除任何原始视频或文件。';

  @override
  String get sourceCommonSection => '常用来源';

  @override
  String get scopeOverlapTitle => '目录范围存在重叠';

  @override
  String scopeOverlapExact(String name, String path) {
    return '该目录已入库为「$name」（$path）。';
  }

  @override
  String scopeOverlapCoveredBy(String name, String path) {
    return '所选子目录已被已入库的上级目录「$name」（$path）覆盖。';
  }

  @override
  String scopeOverlapCovers(String name, String path) {
    return '所选上级目录包含已入库的子目录「$name」（$path）。';
  }

  @override
  String scopeOverlapMore(int count) {
    return '另有 $count 个重叠目录';
  }

  @override
  String get scopeOverlapReuse => '复用已有目录';

  @override
  String get scopeOverlapAdjust => '调整选择';

  @override
  String get scopeOverlapContinue => '继续导入';

  @override
  String get scanProgressTitle => '正在入库扫描';

  @override
  String get scanProgressDoneTitle => '入库扫描完成';

  @override
  String get scanProgressFailedTitle => '入库扫描失败';

  @override
  String get scanProgressScanningHint => '扫描发现的视频会陆续出现，你可以现在开始浏览或在后台继续。';

  @override
  String get scanProgressDoneEmptyHint => '该目录暂未发现支持的视频文件。';

  @override
  String get scanProgressStartBrowsing => '开始浏览';

  @override
  String get scanProgressContinueInBackground => '后台继续';

  @override
  String get localChangeFolder => '更换文件夹';

  @override
  String get localSelectedFolderLabel => '已选择文件夹';

  @override
  String get localFolderPickCancelled => '已取消选择文件夹，可点击上方按钮重新选择。';

  @override
  String get localFolderPermissionDenied => '未获得文件夹访问权限，请在系统设置中授权后重试。';

  @override
  String get localFolderNoVideos => '该文件夹中暂未发现支持的视频文件，可更换其他文件夹或稍后再放入视频。';

  @override
  String get cloudSignInHelpOneDrive =>
      '仅读取文件，授权后可在下方选择根目录。如需完全断开 OneDrive，还需到微软账号权限页面移除此应用。';

  @override
  String get cloudSignInHelpGoogleDrive =>
      '仅读取 Google Drive 文件，授权后可在下方选择根目录。如需完全撤销授权，还需到 Google 账号权限页面移除此应用。';

  @override
  String get cloudSignInHelpDropbox =>
      '仅读取 Dropbox 文件，授权后可在下方选择根目录。如需完全撤销授权，还需到 Dropbox「已连接的应用」设置中移除此应用。';

  @override
  String get cloudDisconnectHelpOneDrive =>
      '移除这个来源及其影视库记录，并清除本机的登录状态；正在播放的内容会停止，云盘里的文件不受影响。还需在微软账号权限页面移除此应用，以解除平台授权。';

  @override
  String get cloudDisconnectHelpGoogleDrive =>
      '移除这个来源及其影视库记录，并清除本机的登录状态；正在播放的内容会停止，云盘里的文件不受影响。还需在 Google 账号权限页面移除此应用，以解除平台授权。';

  @override
  String get cloudDisconnectHelpDropbox =>
      '移除这个来源及其影视库记录，并清除本机的登录状态；正在播放的内容会停止，云盘里的文件不受影响。还需在 Dropbox「已连接的应用」设置中移除此应用，以解除平台授权。';

  @override
  String get cloudAuthStatusUnauthorized => '未授权';

  @override
  String get cloudAuthStatusAuthorizing => '授权中…';

  @override
  String get cloudAuthStatusAuthorized => '已授权';

  @override
  String get cloudAuthStatusExpired => '授权已过期或已撤销';

  @override
  String get cloudReauthorizeAction => '重新授权';

  @override
  String cloudAuthorizedAccount(String account) {
    return '当前账号：$account';
  }

  @override
  String get cloudFolderSelectPrompt => '授权成功！请在下方选择要浏览的目录，或直接保存以使用全部文件。';

  @override
  String get cloudUseAllFiles => '使用全部文件（根目录）';

  @override
  String get webdavPresetRequiredAccountHelp => '必填，请填写该网盘的 WebDAV 账号。';

  @override
  String get webdavPresetRequiredPasswordHelp => '必填，请填写 WebDAV 应用密码。';

  @override
  String webdavPresetUrlExample(String url) {
    return 'URL 示例：$url';
  }

  @override
  String get webdavPresetCredentialsRequired => '请填写 WebDAV 用户名和密码。';

  @override
  String get s3AccessModeLabel => '访问方式';

  @override
  String get s3ModeCredentials => '凭据访问';

  @override
  String get s3ModePublic => '公开访问';

  @override
  String get s3ModeCredentialsHelp =>
      '需要填写 Access Key ID 与 Secret Access Key 进行请求签名。';

  @override
  String get s3ModePublicHelp => '适用于公开可读的存储桶，无需填写也不会发送访问密钥。';

  @override
  String get s3AccessKeyHelp => '必填，访问密钥 ID，用于标识账号或访问身份。';

  @override
  String get s3SecretKeyHelp => '私有访问密钥，用于请求签名（必填）。';

  @override
  String get s3AccessKeyRequired => '请填写 Access Key ID。';

  @override
  String get s3SecretKeyRequired => '请填写 Secret Access Key。';

  @override
  String get plexSignedInAccount => '已登录 Plex 账号';

  @override
  String get plexConnectDisabledSignIn => '请先登录 Plex 账号并获取服务器列表后，再点击连接。';

  @override
  String get plexConnectDisabledSelectServer => '请在上方选择一台 Plex 服务器后，再点击连接。';

  @override
  String get plUnmute => '取消静音';

  @override
  String get plErrorNetworkTitle => '网络连接中断或超时';

  @override
  String get plErrorNetworkHint => '请检查网络连接或服务器状态后重试。';

  @override
  String get plErrorAuthTitle => '认证已失效或无访问权限';

  @override
  String get plErrorAuthHint => '请重新登录该来源，或检查文件访问权限。';

  @override
  String get plErrorNotFoundTitle => '找不到此文件';

  @override
  String get plErrorNotFoundHint => '文件可能已被移动、重命名或删除，请返回详情切换来源。';

  @override
  String get plErrorFormatTitle => '不支持此格式或编码';

  @override
  String get plErrorFormatHint => '当前播放器无法解码该格式，可尝试切换版本或运行诊断。';

  @override
  String get plErrorFallbackHint => '你可以重试播放、返回详情切换来源，或运行播放诊断。';

  @override
  String get plErrorBackToDetail => '返回详情';

  @override
  String get extVideoSearchEntry => '外部视频搜索';

  @override
  String get extDownloadTasksTitle => '视频下载任务';

  @override
  String get extDownloadTasksEmpty => '暂无视频下载任务';

  @override
  String get extCreateDownloadTask => '创建下载任务';

  @override
  String get extTransferAwaitingPath => '传输已完成，等待可访问路径';

  @override
  String get extTransferPlayNow => '立即播放';

  @override
  String get extTransferAddToLibrary => '加入媒体库';

  @override
  String get extTransferViewDetails => '查看详情';

  @override
  String get extTransferTargetSource => '目标来源';

  @override
  String get extTransferTargetFolder => '保存位置';

  @override
  String extTransferLeftover(String path) {
    return '服务器上留下了没传完的文件：$path';
  }

  @override
  String get aiStageConnecting => '连接中';

  @override
  String get aiStageDownloading => '下载中';

  @override
  String get aiStageWriting => '写入中';

  @override
  String get aiStageComplete => '已完成';

  @override
  String get assistantAdvancedSettingsHint => '对话模型与语音转写分别独立配置，互不影响。';

  @override
  String get advancedModeCloud => '当前：云端服务';

  @override
  String advancedModeCustom(String model) {
    return '当前：自定义 API · $model';
  }

  @override
  String get aiTabCustomApi => '自定义 API';

  @override
  String get aiEnableCustomApi => '启用自定义 API';

  @override
  String get aiSettingsApplied => '已保存并生效。';

  @override
  String get statusBuiltInSupported => '内置支持';

  @override
  String get statusInstanceConfigured => '连接已配置';

  @override
  String get statusNoInstanceConfigured => '未配置连接';

  @override
  String get statusCurrentlyAvailable => '当前可用';

  @override
  String get plgLocalModelNotInstalled => '尚未安装本地模型';

  @override
  String get plgInstallOrConfigure => '安装或配置';

  @override
  String get asrProtocolOpenAiHint =>
      '必填：服务地址、模型。兼容 OpenAI /audio/transcriptions 接口（自建服务可不填令牌）。';

  @override
  String get asrProtocolOpenPlayXHint =>
      '必填：服务地址、模型。使用 OpenPlayX /v1/capabilities 与 /v1/transcription-jobs 接口。';

  @override
  String get asrServiceModelRequired => '请填写模型名称。';

  @override
  String get asrServiceLanguageInvalid => '语言请填写 auto 或 2-3 位语言代码（如 zh、en）。';

  @override
  String get asrServiceTestOk => '连接测试通过，保存后生效。';

  @override
  String get asrServiceTestUnauthorized => '认证失败，请检查访问令牌。';

  @override
  String get asrServiceTestModelMissing => '服务已连接，但未找到所填模型。';

  @override
  String get asrServiceTestUnreachable => '无法连接到服务，请检查地址与网络。';

  @override
  String get asrServiceTestTimeout => '连接超时，请稍后重试。';

  @override
  String get asrServiceTestTlsFailed => 'TLS 证书验证失败。';

  @override
  String get asrServiceTestFailed => '连接测试失败，请检查协议、地址与凭据。';

  @override
  String get asrModeReady => '就绪';

  @override
  String get asrModeNeedDownload => '需下载模型';

  @override
  String get asrModeNeedConfig => '需配置服务';

  @override
  String get pluginSetupSteps => '配置步骤';

  @override
  String get tmdbGoogleSignIn => '1. 用 Google 登录 TMDB';

  @override
  String get tmdbGoogleSignInHint => '在浏览器登录后返回本页。已登录可跳过此步。';

  @override
  String get tmdbRequestToken => '2. 申请并复制令牌';

  @override
  String get tmdbRequestTokenHint =>
      '打开 TMDB 的 API 设置，申请后复制 API Read Access Token。';

  @override
  String get tmdbPasteToken => '3. 粘贴并验证令牌';

  @override
  String get tmdbPasteTokenHint => '粘贴到上方「TMDB 读取访问令牌」输入框，再点击「验证并保存」。';

  @override
  String get tmdbTabCustomToken => '自定义令牌（直连）';

  @override
  String get tmdbEnableCustomToken => '启用自定义令牌';

  @override
  String get followSystemOrientationDescription =>
      '关闭后，开始播放时保持当前屏幕方向而不随设备自动旋转，仍可在播放器内手动切换横竖屏。修改后立即生效（手动切换后本次播放保持手动方向）。';

  @override
  String get videoCacheEmptyHint => '当前无缓存，无需清理。';

  @override
  String videoCacheClearedDetail(String freed, String remaining) {
    return '已释放 $freed，当前剩余 $remaining。';
  }

  @override
  String get subtitleDefaultLanguageDescription =>
      '仅影响字幕自动选择，与 App 界面语言相互独立。「跟随系统」按设备系统语言匹配；若无对应字幕，依次回退到强制字幕或默认字幕，否则关闭字幕。';

  @override
  String get subtitleSizePreviewLabel => '效果预览';

  @override
  String get subtitleSizePreviewSample => '字幕大小实时预览 · Subtitle Preview';

  @override
  String get updateAppTitle => '应用更新';

  @override
  String get updateNotChecked => '点击检查是否有可用更新。';

  @override
  String get userFeedbackContextTitle => '诊断上下文';

  @override
  String get userFeedbackDraftRestored => '已保留未提交草稿，提交成功后将自动清空。';

  @override
  String get diagHealthyWithOthers => '已检查项正常，另有未检查或未配置项。';

  @override
  String get diagNoCheckedItems => '尚无已验证的正常项，存在未检查或未配置项。';

  @override
  String diagCountHealthy(int count) {
    return '正常 $count';
  }

  @override
  String diagCountIssues(int count) {
    return '异常 $count';
  }

  @override
  String diagCountUnknown(int count) {
    return '未检查 $count';
  }

  @override
  String diagCountUnconfigured(int count) {
    return '未配置 $count';
  }

  @override
  String get diagVerifyAllSources => '验证全部来源';

  @override
  String diagVerifyingSourcesProgress(int completed, int total) {
    return '正在验证 $completed/$total…';
  }

  @override
  String get diagExternalServices => '已配置的外部服务';

  @override
  String get remotePlatformLoginOrRegister => '邮箱登录或注册';

  @override
  String get remotePlatformNetworkRetry => '网络连接失败，请检查网络后重试。';

  @override
  String syncSpaceExpiresIn(String remaining) {
    return '配对码将在 $remaining 后过期，已有设备确认前不会共享数据。';
  }

  @override
  String get syncSpaceExpiresFallback => '配对码限时有效，已有设备确认前不会共享数据。';

  @override
  String get welcomeSyncRecoveryTitle => '恢复空间同步';

  @override
  String get welcomeSyncRecoveryAction => '重试同步恢复';

  @override
  String get spacePasswordSpaceIdRequired => '请输入空间 ID。';

  @override
  String get sourceVerifyAction => '验证';

  @override
  String get sourceRepairAction => '修复';

  @override
  String get browseFullPathTitle => '完整路径';

  @override
  String get browseViewFullPath => '查看完整路径';

  @override
  String get savedConnectionIndexOnlyHelp =>
      '点击已保存连接以选择文件夹。扫描仅建立媒体索引，不会下载或改动原文件。';

  @override
  String scanScopeCurrentTarget(String path) {
    return '当前目标路径：$path';
  }

  @override
  String get smbUnsupportedPortInline =>
      '当前仅支持 SMB 标准 445 端口，请移除自定义端口。示例：192.168.1.10 或 smb://192.168.1.10/Movies。';

  @override
  String get remoteRelayLastCheck => 'Relay 状态检查';

  @override
  String remoteRelayLastCheckedAt(String time) {
    return '最近检查：$time';
  }

  @override
  String get remoteRelayNotChecked => '尚未检查，点击刷新以检查 Relay 状态。';

  @override
  String get remoteRelayUnconfigured => '尚未配置 Relay。';

  @override
  String get remoteRelayCheckFailed => '检查失败，请刷新重试。';

  @override
  String billingRelayRemaining(String amount) {
    return '剩余 $amount GB';
  }

  @override
  String get homeSyncOfflineLocalEmpty => '当前无法同步媒体库，空间设置已保留。你可以先选择本地视频文件播放。';

  @override
  String get librarySearchNoResultsHint => '请尝试更换关键词，或清空搜索以浏览当前媒体库。';

  @override
  String get libraryBrowseAllMovies => '所有电影';

  @override
  String get libraryBrowseAllShows => '所有剧集';

  @override
  String get libraryBrowseUnwatched => '未观看';

  @override
  String get libraryBrowseByGenre => '按类型';

  @override
  String get libraryBrowseByYear => '按年份';

  @override
  String get libraryBrowseSearch => '搜索';

  @override
  String get libraryBrowseByScore => '按评分';

  @override
  String get libraryBrowseByAge => '按年龄分级';

  @override
  String get libraryBrowseAllAges => '全年龄';

  @override
  String get librarySearchClear => '清空搜索';

  @override
  String get detailPlayFromBeginning => '从头播放';

  @override
  String get extDownloadConfirmTitle => '确认下载任务';

  @override
  String get extDownloadTargetVideo => '目标视频';

  @override
  String get extDownloadSummary => '任务摘要';

  @override
  String get extDownloadSubmit => '开始下载';

  @override
  String get extDownloadCreateFailed => '创建下载任务失败，请检查设置后重试。';

  @override
  String get extStatusNeedsAuth => '需要授权';

  @override
  String get extStatusConnectFailed => '连接失败';

  @override
  String get extStatusUnknown => '状态未知';

  @override
  String get aiToolsExpandDetails => '展开查看 AI 工具高级信息说明';

  @override
  String get aiToolsCollapseDetails => '收起 AI 工具高级信息说明';

  @override
  String detailViewAllSeasonEpisodes(String season, int count) {
    return '查看$season全部 $count 集';
  }

  @override
  String get aiTestBeforeSaveHint => '可先测试连接，测试不会自动保存；确认通过后请点击保存使其生效。';

  @override
  String get statusConnectionUnverified => '连接待验证';

  @override
  String get diagSourceNotVerified => '尚未验证 · 点击验证检查连接';

  @override
  String get diagSourceNotVerifiedRemote => '尚未验证 · 远程/云端来源将在下次访问时记录结果';

  @override
  String get diagSourceLastOk => '上次访问正常 · 本次尚未重新验证';

  @override
  String get diagSourceLastFailed => '上次连接失败 · 点击验证重新排查';

  @override
  String diagBatchVerifySummary(int healthy, int issues) {
    return '上次批量验证：$healthy 项正常，$issues 项异常';
  }

  @override
  String get plPrefBack => '快退时长';

  @override
  String get plPrefForward => '快进时长';

  @override
  String get plPrefDoubleTap => '双击画面左右两侧';

  @override
  String get plPrefSameAsButtons => '与按钮相同';

  @override
  String get plPrefSwipe => '画面滑动手势';

  @override
  String get plPrefNormalizeLoudness => '自动均衡音量';

  @override
  String get plPrefNormalizeLoudnessHint => '分析完成后，让支持的音轨听起来更接近。';

  @override
  String get plVolumeLeveling => '音量均衡';

  @override
  String get plVolumeLevelingStandard => '标准';

  @override
  String get plVolumeLevelingStrong => '强';

  @override
  String get plVolumeLevelingHint => '调大轻声对白、压低突发音效，适合夜间看片。音乐和音频直通时自动停用。';

  @override
  String get plVolumeLevelingBypassed => '当前为音乐或音频直通，已自动停用。';

  @override
  String get plPrefSwipeHint => '左右滑动调整进度，上下滑动调节亮度和音量。关闭后可用进度条和设备自带的亮度、音量控制。';

  @override
  String get plPrefBoost => '长按画面加速播放';

  @override
  String get plPrefBoostTv => '长按确认键加速播放';

  @override
  String get plPrefBoostHint => '松手后恢复原速。关闭后仍可用倍速按钮调整。';

  @override
  String get plPrefWindowControls => '窗口播放时的控制栏';

  @override
  String get plPrefFullscreenControls => '全屏播放时的控制栏';

  @override
  String get plPrefControlsAnywhere => '移动鼠标就显示';

  @override
  String get plPrefControlsEdge => '靠近上下边缘才显示';

  @override
  String get plPrefCenterButtons => '在画面中间显示播放按钮';

  @override
  String get plPrefCenterButtonsHint => '关闭后，播放、暂停和快进快退按钮移到底部控制栏。';

  @override
  String get plPrefEdgeProgress => '细进度条';

  @override
  String get plPrefEdgeProgressHint => '控制栏隐藏时显示在画面底部。';

  @override
  String get plPrefClickPause => '单击画面暂停或播放';

  @override
  String get plPrefClickPauseHint => '关闭后，单击画面改为显示或隐藏控制栏。';

  @override
  String get plPrefDigitSeek => '数字键跳转';

  @override
  String get plPrefDigitSeekHint => '按 0–9 跳转到视频的 0%–90%。';

  @override
  String get plPrefResumeRewind => '续播时回退';

  @override
  String get plPrefResumeRewindHint => '从观看记录继续播放时，比上次的位置提前一点开始。暂停后继续播放不受影响。';

  @override
  String get plPrefHideDelay => '控制栏自动隐藏';

  @override
  String get plPrefTvDirect => '遥控器直接控制播放';

  @override
  String get plPrefTvDirectHint =>
      '控制栏隐藏时，左右键直接快退或快进，确认键直接暂停或播放。关闭后，按键会先显示控制栏。';

  @override
  String get plPrefTvFastJump => '快速跳转时长';

  @override
  String get plPrefTvFastJumpHint => '按住左右键时每次跳转的时长，也用于遥控器上的快退、快进专用键。';

  @override
  String get plPrefResetMessage => '只重置本页的播放控制，字幕等其他设置不变。';

  @override
  String get plChapters => '章节';

  @override
  String plChapterNumber(int number) {
    return '第 $number 章';
  }

  @override
  String get plDiscTitles => '标题';

  @override
  String plDiscTitleNumber(int number) {
    return '标题 $number';
  }

  @override
  String get plDiscMenu => '光盘菜单';

  @override
  String get plEnhancement => '画质增强';

  @override
  String get plEnhancementStandard => '标准';

  @override
  String get plEnhancementMovie => '超分（影视）';

  @override
  String get plEnhancementAnime => '超分（动画）';

  @override
  String get plEnhancementHint => '仅对 SDR 视频生效。超分更耗电，播放不流畅时自动降档。';

  @override
  String get plEnhancementHintTv => '仅对 SDR 视频生效，播放不流畅时自动降档。';

  @override
  String get plEnhancementOffNote => '保持原画';

  @override
  String get plEnhancementStandardNote => '锐化画面，减少色带';

  @override
  String get plEnhancementMovieNote => '低清电影和剧集更清晰';

  @override
  String get plEnhancementAnimeNote => '线条更锐利，适合动画';

  @override
  String get plEnhancementInUse => '正在使用';

  @override
  String get plEnhancementHdr => '这是 HDR 视频，已保持原画。';

  @override
  String plEnhancementTooSlow(String mode) {
    return '因播放不流畅改用「$mode」，再选一次可重试。';
  }

  @override
  String get plEnhancementTooSlowOff => '因播放不流畅已关闭，再选一次可重试。';

  @override
  String plEnhancementLowered(String mode) {
    return '播放不够流畅，画质增强已降为「$mode」';
  }

  @override
  String get plEnhancementLoweredOff => '播放不够流畅，已关闭画质增强';

  @override
  String plEnhancementReduced(String chosen, String active) {
    return '$chosen，已降为$active';
  }

  @override
  String get plEnhancementUnsupported => '此视频不支持';

  @override
  String get plEnhancementNoGpu => '需要显卡加速';

  @override
  String get plHighlights => 'HDR 高光';

  @override
  String get plHighlightsHint => '让 SDR 视频里的灯光、太阳和反光更亮。屏幕亮度越高效果越弱，也更耗电。';

  @override
  String get plSmoothMotion => '流畅补帧';

  @override
  String get plSmoothMotionHint => '让 24/30 帧视频的运动更流畅，不提高清晰度。快速动作偶尔会有瑕疵，耗电更高。';

  @override
  String get plSmoothMotionDownload => '下载补帧模型？';

  @override
  String plSmoothMotionDownloadMessage(String size) {
    return '大小 $size，只需下载一次，之后可离线使用。';
  }

  @override
  String get plSmoothMotionDownloadConfirm => '下载并开启';

  @override
  String plSmoothMotionDownloading(String percent) {
    return '正在下载 $percent%';
  }

  @override
  String get plSmoothMotionCancelHint => '点按可取消下载。';

  @override
  String get plSmoothMotionStarting => '正在启动';

  @override
  String get plSmoothMotionNotNeeded => '当前视频无需补帧';

  @override
  String get plSmoothMotionPaused => '倍速播放时暂停';

  @override
  String get plSmoothMotionUnsupported => '不支持当前视频';

  @override
  String get plSmoothMotionTooSlow => '性能不足，已暂停';

  @override
  String get plSmoothMotionFailed => '无法启动';

  @override
  String get plSmoothMotionModel => '补帧模型';

  @override
  String get plSmoothMotionModelRemove => '删除后会关闭流畅补帧，再次开启时需要重新下载。';

  @override
  String get plDeinterlace => '去隔行';

  @override
  String get plDeinterlaceAuto => '自动';

  @override
  String get plPreviousChapter => '上一章';

  @override
  String get plNextChapter => '下一章';

  @override
  String get plEpisodes => '选集';

  @override
  String get plPreviousEpisode => '上一集';

  @override
  String get plNextEpisode => '下一集';

  @override
  String get plListSearch => '搜索';

  @override
  String get plListNoMatch => '没有匹配项';

  @override
  String get plShortcutPercent => '跳转到 0%–90%';

  @override
  String get plKeyHint => '选择一项操作，再按下新的按键：字母或符号，可加 Shift。按 Esc 取消。其他操作的按键不能占用。';

  @override
  String get plKeyPress => '请按键…';

  @override
  String plKeyTaken(String key, String command) {
    return '$key 已用于“$command”，按键未更改。';
  }

  @override
  String plKeyUnusable(String key) {
    return '$key 不能用作快捷键，按键未更改。';
  }

  @override
  String get plKeyResetMessage => '播放器的所有操作都恢复为内置按键，其他设置不变。';

  @override
  String get onlineSubtitles => '在线字幕';

  @override
  String get openSubtitlesTitle => '在线字幕（OpenSubtitles）';

  @override
  String get openSubtitlesSummary => '从 OpenSubtitles.com 搜索并下载字幕';

  @override
  String get openSubtitlesCloudHint => '无需配置 API Key，开箱即用。免费共享下载额度可能受限。';

  @override
  String get openSubtitlesLocalHint =>
      '使用你自己的 OpenSubtitles.com API Key 直连查询与下载。';

  @override
  String get openSubtitlesApiKey => 'API Key';

  @override
  String get openSubtitlesRequestKey => '获取 OpenSubtitles API Key';

  @override
  String get openSubtitlesRequestKeyHint =>
      '登录 opensubtitles.com，进入 API Consumers 页面创建应用密钥。';

  @override
  String get openSubtitlesPasteKey => '粘贴 API Key';

  @override
  String get openSubtitlesPasteKeyHint => '将获取到的 API Key 粘贴到上方输入框，再点击「验证并保存」。';

  @override
  String get openSubtitlesForgetKey => '清除已保存的 API Key';

  @override
  String get openSubtitlesSearchHint => '输入片名搜索字幕';

  @override
  String get openSubtitlesAllLanguages => '全部';

  @override
  String get openSubtitlesEmpty => '未找到匹配的字幕。';

  @override
  String get errOpenSubtitlesKeyRequired => '请先输入 OpenSubtitles API Key。';

  @override
  String get errOpenSubtitlesAuth => 'OpenSubtitles 拒绝了此 API Key。';

  @override
  String get errOpenSubtitlesNotFound => '在 OpenSubtitles 上未找到该字幕。';

  @override
  String get errOpenSubtitlesQuotaExceeded =>
      '已达到 OpenSubtitles 每日下载上限，请稍后再试或在设置中配置自己的 API Key。';

  @override
  String get errOpenSubtitlesRateLimited => 'OpenSubtitles 请求过于频繁，请稍后重试。';

  @override
  String get errOpenSubtitlesUnavailable => 'OpenSubtitles 服务暂时不可用。';

  @override
  String get sourceVoiceFill => '用语音填写';

  @override
  String get sourceVoiceFillHint => '说出地址、用户名和密码，核对后再连接';

  @override
  String get sourceVoiceExample =>
      '直接说出类型、地址、用户名和密码，例如：“Jellyfin，地址 192.168.1.10，端口 8096，用户名 admin，密码 a b c 1 2 3”。';

  @override
  String get sourceVoiceCloudNotice =>
      '这类内容夹着数字、字母和符号，需要由云端的语音模型来识别。点“确定”后会立即开始录音，录音经 OpenPlayX 发送到 Microsoft Azure 识别，OpenPlayX 不保存录音和识别结果。不想说密码的话，只说其他部分也可以；点“取消”就手动填写。';

  @override
  String get sourceVoiceConfirm => '确定';

  @override
  String get sourceVoiceFinish => '说完了';

  @override
  String get sourceVoiceSpellHint => '用户名和密码请逐个字符说，例如“大写 K、井号、3”。';

  @override
  String get sourceVoiceRecognizing => '正在识别…';

  @override
  String get sourceVoiceFilled => '已按听到的内容填写，请核对后再连接，尤其是用户名和密码。';

  @override
  String get sourceVoiceNothingHeard => '没有听到可以填写的内容，请再说一次，或手动填写。';

  @override
  String get sourceVoiceUnavailable => '语音识别暂时不可用，请稍后再试，或手动填写。';

  @override
  String get sourceVoiceQuotaExceeded => '今天的语音识别次数已用完，请明天再试，或手动填写。';

  @override
  String get sourceVoiceFailed => '识别没有成功，请检查网络后重试，或手动填写。';

  @override
  String get sourceVoiceChooseType => '已记下你说的内容，选择来源类型后会填进表单。';

  @override
  String get pluginMetadataBangumiSummary => '动漫与剧集';

  @override
  String get plgBangumiInstance => 'Bangumi 公开接口';

  @override
  String get catBangumiSummary => '从 Bangumi（番组计划）查询动漫与剧集信息';

  @override
  String get catBangumiToggle => '内置公开服务，无需配置访问令牌。自动查找暂时没有单独开关。';

  @override
  String get catBangumiData => '查询时向 Bangumi 发送解析出的片名与年份，不发送文件内容。';

  @override
  String get catBangumiCap => '查询元数据';

  @override
  String get catBangumiCapDesc => '搜索、匹配动漫与分集信息；写入由 App 完成';

  @override
  String get serverMetadataPriority => '媒体服务器资料来源';

  @override
  String get serverMetadataPriorityDescription =>
      '连接 Jellyfin、Emby、Plex 时，优先显示哪一方整理的封面与简介。';

  @override
  String get serverMetadataPriorityServer => '优先使用服务器资料';

  @override
  String get serverMetadataPriorityApp => '优先由本机识别';

  @override
  String get serverMetadataFallback => '自动补全缺失资料';

  @override
  String get serverMetadataFallbackDescription => '服务器缺少封面、简介、评分或演员信息时，自动联网补全。';

  @override
  String get scrapePolicySection => '获取策略';

  @override
  String get scrapeStorageSection => '存储管理';

  @override
  String get autoFetchMediaInfo => '自动获取影视资料';

  @override
  String get autoFetchMediaInfoDescription => '自动匹配电影、电视剧的封面、简介等资料。';

  @override
  String get serverMetadataFallbackPausedByGlobal => '全局关闭时不执行自动补全。';

  @override
  String get autoFetchPausedTitle => '自动获取已关闭';

  @override
  String get autoFetchPausedDescription =>
      '所有服务器及文件来源的自动匹配均暂停。已有资料、服务器元信息、手动匹配及播放不受影响。';

  @override
  String get autoMatchMedia => '自动匹配影视资料';

  @override
  String get autoMatchOffInSettings => '已在设置中关闭';

  @override
  String get autoMatchOffForServer => '已在此服务器关闭';

  @override
  String get autoMatchOffStatus => '已关闭自动匹配';

  @override
  String get cloudPhoneSignIn => '用手机登录';

  @override
  String get cloudPhoneSignInHint => '用手机扫码登录';

  @override
  String get cloudPhoneFooter => '仅读取文件。登录信息加密后只交给这台电视，不会留在手机或空间里。';

  @override
  String get cloudPhoneBadgeScan => '等待手机扫码';

  @override
  String get cloudPhoneBadgeSignIn => '等待手机登录';

  @override
  String get cloudPhoneBadgePreparing => '准备中';

  @override
  String get cloudPhoneTitle => '用手机完成登录';

  @override
  String get cloudPhoneStepOpen => '在手机上打开 OpenPlayX 的「设置」';

  @override
  String get cloudPhoneStepScan => '点右上角的扫码图标，扫描这里的二维码';

  @override
  String cloudPhoneStepSignIn(String service) {
    return '按手机提示登录 $service';
  }

  @override
  String get cloudPhoneCodeHint => '也可在扫码页点「输入配对码」';

  @override
  String cloudPhoneExpiresIn(String remaining) {
    return '二维码 $remaining 后过期';
  }

  @override
  String get cloudPhoneConnected => '手机已连接，请在手机上继续';

  @override
  String cloudPhoneConnectedHint(String service) {
    return '手机上显示的安全码一致时，再登录 $service。完成后这里会自动继续。';
  }

  @override
  String get cloudPhonePreparing => '正在生成二维码…';

  @override
  String get cloudPhonePreparingHint => '只需几秒钟。';

  @override
  String get cloudPhoneSpaceTitle => '先让电视和手机在同一个空间';

  @override
  String cloudPhoneSpaceHint(String service) {
    return '加入后会自动回到这里，继续登录 $service。';
  }

  @override
  String get cloudPhoneSpaceJoin => '加入手机所在的空间';

  @override
  String get cloudPhoneSpaceFooter => '还没有空间？先在手机的「设置 → 共享与同步」中创建，无需邮箱。';

  @override
  String get cloudPhoneExpired => '二维码已过期';

  @override
  String get cloudPhoneExpiredHint => '为了安全，二维码只在 10 分钟内有效。';

  @override
  String get cloudPhoneRegenerate => '重新生成二维码';

  @override
  String get cloudPhoneRejected => '手机上拒绝了这次登录';

  @override
  String get cloudPhoneRejectedHint => '如果是误操作，可以重新生成二维码再试。';

  @override
  String get cloudPhoneFailed => '暂时无法生成二维码';

  @override
  String get cloudPhoneFailedHint => '请检查电视的网络连接，然后重试。';

  @override
  String get cloudSourceSignInNeeded => '待登录';

  @override
  String get cloudSourceSignInNeededHint => '来自空间，在这台电视上登录后即可观看';

  @override
  String get cloudSourceReauthorize => '需重新授权';

  @override
  String get cloudSourceReauthorizeHint => '授权已过期或已撤销';

  @override
  String get tvSignInTitle => '为电视登录云盘';

  @override
  String get tvSignInScanHint =>
      '对准电视上的二维码。电视上先选 Google Drive 或 Dropbox，再选「用手机登录」。';

  @override
  String get tvSignInEnterCode => '输入配对码';

  @override
  String get tvSignInCodeHelp => '输入电视上显示的 10 位配对码，不区分大小写。';

  @override
  String get tvSignInCodeNext => '下一步：核对信息';

  @override
  String get tvSignInCodeInvalid => '配对码不正确或已过期。请核对电视上的配对码，过期时在电视上重新生成。';

  @override
  String tvSignInBrand(String brand) {
    return '$brand 电视';
  }

  @override
  String get tvSignInSameSpace => '与这台设备在同一空间';

  @override
  String get tvSignInDrive => '要登录的云盘';

  @override
  String get tvSignInSafety => '安全码';

  @override
  String tvSignInSafetyHint(String code) {
    return '电视上也显示 $code 时再继续，不一致请拒绝。';
  }

  @override
  String get tvSignInOnlyTv => '只给这台电视';

  @override
  String tvSignInOnlyTvHint(String name) {
    return '登录信息加密后交给$name，这台设备和空间都不保留。';
  }

  @override
  String get tvSignInReadOnly => '仅读取文件';

  @override
  String get tvSignInReadOnlyHint => 'OpenPlayX 不会修改或删除云盘里的内容。';

  @override
  String tvSignInAction(String service) {
    return '登录 $service';
  }

  @override
  String tvSignInDelivering(String name) {
    return '正在交给$name…';
  }

  @override
  String get tvSignInDeliveringHint => '请保持 OpenPlayX 打开。';

  @override
  String tvSignInDone(String name, String service) {
    return '$name已登录 $service';
  }

  @override
  String get tvSignInDoneHint => '现在可以在电视上选择要观看的文件夹。';

  @override
  String get tvSignInFinish => '完成';

  @override
  String get tvSignInOtherSpace => '这台设备和电视不在同一个空间';

  @override
  String get tvSignInOtherSpaceHint => '请用电视所在空间里的手机扫码，或先让这台设备加入那个空间。';

  @override
  String get tvSignInOpenSpace => '打开共享与同步';

  @override
  String tvSignInUnfinished(String service) {
    return '$service 登录未完成';
  }

  @override
  String get tvSignInUnfinishedHint => '电视仍在等待，可以再试一次。';

  @override
  String get tvSignInAgain => '重新登录';

  @override
  String get tvSignInExpired => '电视上的二维码已过期';

  @override
  String get tvSignInExpiredHint => '在电视上选「重新生成二维码」，然后再扫一次。';

  @override
  String get tvSignInRescan => '重新扫码';

  @override
  String get tvSignInOtherAccount => '这次登录的是另一个账号';

  @override
  String tvSignInOtherAccountHint(String current, String previous) {
    return '电视上原来用的是 $previous，这次是 $current。换账号后，需要在电视上重新选择文件夹。';
  }

  @override
  String get tvSignInKeepAccount => '换回原账号';

  @override
  String get tvSignInUseAccount => '使用新账号';

  @override
  String tvSignInUndelivered(String name) {
    return '没能交给$name';
  }

  @override
  String get tvSignInUndeliveredHint => '请检查这台设备和电视的网络。重试时不用重新登录。';

  @override
  String get tvSignInLookupFailed => '暂时无法连接电视';

  @override
  String get tvSignInLookupFailedHint => '请检查这台设备的网络连接，然后重试。';

  @override
  String get recordDelete => '删除观看记录';

  @override
  String get recordDeleteSeries => '删除整部剧的观看记录';

  @override
  String recordDeleteTitle(String title) {
    return '删除《$title》的观看记录？';
  }

  @override
  String get recordDeleteBody => '播放进度和已看标记会被删除，下次从头播放，无法恢复。';

  @override
  String recordDeleteSeriesBody(int count) {
    return '$count 集的进度和已看标记会被删除，无法恢复。';
  }

  @override
  String recordReachAll(String servers) {
    return '同一观看组的其他设备和 $servers 也会删除，视频文件会保留。';
  }

  @override
  String get recordReachDevices => '同一观看组的其他设备也会删除，视频文件会保留。';

  @override
  String recordReachServers(String servers) {
    return '$servers 也会删除，视频文件会保留。';
  }

  @override
  String get recordReachLocal => '视频文件会保留。';

  @override
  String get recordStartsOver => '下次从头播放。';

  @override
  String recordDeleted(String title) {
    return '已删除《$title》的观看记录';
  }

  @override
  String get recordDeleteFailed => '没能删除，观看记录没有变化';

  @override
  String get recordUndo => '撤销';

  @override
  String get recordUndoTooLate => '已经无法撤销';

  @override
  String recordPosition(String time) {
    return '看到 $time';
  }

  @override
  String get recordLastWatched => '上次观看';

  @override
  String get recordHistory => '观看历史';

  @override
  String get recordStarted => '看到一半';

  @override
  String recordTitles(int count) {
    return '$count 部';
  }

  @override
  String get recordClearAlso => '清除时会一起处理';

  @override
  String recordClearGroup(String name) {
    return '观看组「$name」';
  }

  @override
  String recordClearDevices(int count) {
    return '$count 台设备共用观看记录';
  }

  @override
  String get recordClearServers => '对应影片改为未看，进度归零';

  @override
  String recordClearWaiting(String servers) {
    return '$servers 暂时连不上，恢复连接后会继续清除';
  }

  @override
  String get recordClearAll => '清除全部观看记录';

  @override
  String get recordClearAllAction => '清除全部';

  @override
  String recordClearBody(int count) {
    return '$count 部影片和剧集的播放进度、已看标记和观看历史会被删除，无法恢复。';
  }

  @override
  String get recordClearing => '正在清除…';

  @override
  String get recordCleared => '已清除全部观看记录';

  @override
  String get recordClearFailed => '没能清除，观看记录没有变化';

  @override
  String get recordClearNote => '只清除播放进度、已看标记和观看历史。视频文件、来源和影视资料会保留。';

  @override
  String get recordMoreHint => '长按确定键，更多操作';

  @override
  String get recordClearAllTitle => '清除全部观看记录？';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get home => '首頁';

  @override
  String get library => '媒體庫';

  @override
  String get sources => '來源';

  @override
  String get plugins => '問問';

  @override
  String get settingsPlugins => '外掛';

  @override
  String get pluginPresetBadge => '預置';

  @override
  String get pluginLocalBadge => '本機';

  @override
  String get pluginCustomBadge => '自訂';

  @override
  String get pluginSubtitleRecognition => '字幕辨識';

  @override
  String get pluginMetadataLookup => '中繼資料與媒體資訊';

  @override
  String get pluginMetadataExtraction => '影視資料擷取';

  @override
  String get pluginWebExploration => '網路搜尋';

  @override
  String get pluginMediaProcessing => '媒體處理';

  @override
  String get pluginAskModel => '問問對話模型';

  @override
  String get pluginAskVoiceInput => '問問語音輸入轉錄';

  @override
  String get pluginCustomPlugins => 'MCP 擴充';

  @override
  String get pluginCustomPluginsHint => '透過 MCP 協定連接自訂服務，連接後即可查看服務提供的 AI 工具。';

  @override
  String get pluginConnectMcp => '新增 MCP 服務';

  @override
  String get pluginAiAndVoiceSection => 'AI 與語音';

  @override
  String get pluginAiAndVoiceTitle => 'AI 對話與語音輸入';

  @override
  String get pluginAiAndVoiceSummary => '語言模型、語音輸入';

  @override
  String get pluginRecognitionSummary => '影片語音轉換為字幕';

  @override
  String get pluginMetadataSection => '媒體資訊';

  @override
  String get pluginMetadataOnline => '線上中繼資料';

  @override
  String get pluginMetadataLocal => '本機中繼資料';

  @override
  String get pluginMetadataFooter => '不同服務適用於不同類型的媒體。';

  @override
  String get pluginMetadataTmdbSummary => '電影與影集';

  @override
  String get pluginMetadataNfoSummary => '讀取媒體旁的 NFO 檔案';

  @override
  String get pluginNetworkSection => '網路與擴充';

  @override
  String get pluginWebSummary => 'AI 網頁搜尋';

  @override
  String get pluginWebServiceSection => '搜尋服務';

  @override
  String get pluginWebCustomTitle => '自訂 Tavily';

  @override
  String get pluginWebCustomSummary => '填寫 Tavily API Key';

  @override
  String get pluginMcpEmptyTitle => '尚無連線';

  @override
  String get pluginMcpEmptySummary => '將外部工具與服務連接至 AI 助理。';

  @override
  String get pluginMcpTrustFooter => '僅連接你信任的服務，工具與存取權限可在連接後管理。';

  @override
  String get pluginMcpServicesTitle => '已連線服務';

  @override
  String pluginMcpServiceCount(int count) {
    return '已連線 $count 個服務';
  }

  @override
  String get pluginMediaSources => '媒體來源';

  @override
  String get pluginSourcesSummary => '管理現有媒體來源';

  @override
  String get pluginMediaProcessingSummary => 'FFmpeg · 本機功能';

  @override
  String get pluginLanguageModelSection => '語言模型';

  @override
  String get pluginVoiceInputSection => '語音輸入';

  @override
  String get pluginCurrentSelection => '目前選擇';

  @override
  String get pluginModelPlatformSummary => '由 OpenPlayX 提供，無需設定。';

  @override
  String get pluginVoicePlatformSummary => '無需設定。錄音會上傳至雲端轉成文字。';

  @override
  String get pluginCustomServiceTitle => '自訂服務';

  @override
  String get pluginCustomVoiceTitle => '自訂語音服務';

  @override
  String get pluginModelCustomSummary => '自備 API Key 與模型';

  @override
  String get pluginVoiceCustomSummary => '獨立設定地址、模型與金鑰';

  @override
  String get pluginAsrDefaultSection => '預設辨識服務';

  @override
  String get pluginAsrLocalSummary => '音訊在本機處理，無需上傳。';

  @override
  String get pluginAdvancedInfo => '進階資訊';

  @override
  String get pluginAsrLocalTitle => '本機辨識';

  @override
  String get pluginAsrModelsTitle => 'Whisper 模型';

  @override
  String get pluginAsrCustomTitle => '自訂辨識';

  @override
  String get pluginSourcesPermissions => '在來源管理中逐一設定連線和寫入權限。';

  @override
  String get pluginSourcesOpen => '開啟來源管理';

  @override
  String get pluginMediaProcessingAvailability => '實際可用功能取決於目前裝置。';

  @override
  String get pluginSupportedCapabilities => '支援功能';

  @override
  String get pluginMcpConnectionMethod => '連線方式';

  @override
  String get pluginMcpManualTitle => '自訂 HTTP / MCP';

  @override
  String get pluginMcpManualSummary => '手動輸入服務位址';

  @override
  String get pluginMcpConnectorTitle => '家庭 Connector';

  @override
  String get pluginMcpConnectorSummary => '選擇已發布的 MCP 服務';

  @override
  String get pluginMcpConnectionFooter => '所選服務必須能從目前裝置存取。';

  @override
  String get pluginMcpPublishedServices => '已發布的 MCP 服務';

  @override
  String get pluginMcpConnectorEmpty => '請在遠端存取中發布 MCP 服務。';

  @override
  String get pluginMcpManualPage => '連接 MCP 服務';

  @override
  String get pluginMcpDetect => '偵測服務';

  @override
  String get pluginMcpConfirm => '確認連線';

  @override
  String get pluginMcpEditDetails => '返回修改';

  @override
  String get pluginMcpAllowAi => '允許 AI 呼叫';

  @override
  String get pluginMcpAllowAiLater => '連線後可在服務詳細資訊中管理 AI 呼叫。';

  @override
  String get pluginMcpUpdateToken => '更新存取權杖';

  @override
  String get pluginMcpTokenOptional => '存取權杖（選填）';

  @override
  String get pluginVerifyAndSave => '驗證並儲存';

  @override
  String get pluginUsePlatform => '改用平台服務';

  @override
  String get pluginPlatformService => '平台服務';

  @override
  String get pluginServiceMode => '服務方式';

  @override
  String get pluginPlatformPreset => '平台預設';

  @override
  String get pluginPublicService => '公共服務';

  @override
  String get pluginVoiceUploadNotice => '錄音會上傳至你設定的服務，金鑰僅儲存在本機。';

  @override
  String get pluginNfoContents => '讀取媒體檔案旁的 NFO，擷取標題、簡介等影視資料。';

  @override
  String get pluginTmdbCustomKey => '自訂 API Key';

  @override
  String get pluginSetAsDefault => '設為預設';

  @override
  String get pluginWhisperAvailable => '可下載';

  @override
  String get pluginWhisperTiny => '速度快，裝置資源需求低';

  @override
  String get pluginWhisperBase => '兼顧速度與辨識品質';

  @override
  String get pluginWhisperSmall => '辨識品質更高，佔用較多裝置資源';

  @override
  String get pluginWhisperRecommended => '推薦起點';

  @override
  String get aiTools => 'AI 工具';

  @override
  String get aiToolsTvLookup => '查詢影集與播出時間';

  @override
  String get aiToolsAnimeLookup => '查詢動漫資料';

  @override
  String get extCategorySearch => '搜尋';

  @override
  String get extCategoryDownload => '下載';

  @override
  String get extCategoryWatch => '觀看';

  @override
  String get aiToolsLibrary => '媒體庫與播放';

  @override
  String get aiToolsWebSummary => '搜尋網頁或讀取指定連結的內容。';

  @override
  String get aiToolsOpen => '開啟工具';

  @override
  String get aiToolsSettings => '前往設定';

  @override
  String get aiToolsUse => '在問問中使用';

  @override
  String aiToolsDraft(String tool) {
    return '請用「$tool」幫我：';
  }

  @override
  String get pluginAiMethods => 'AI 呼叫方法';

  @override
  String get settings => '設定';

  @override
  String get settingsGeneral => '一般';

  @override
  String get settingsAccount => '帳號';

  @override
  String get settingsMediaLibrary => '媒體庫';

  @override
  String get settingsApplication => '應用程式';

  @override
  String get system => '跟隨系統';

  @override
  String get light => '淺色';

  @override
  String get dark => '深色';

  @override
  String get themeAppleTv => 'Apple TV';

  @override
  String get themeBlueRadiance => '藍色光輝';

  @override
  String get themePurpleHaze => '紫色迷霧';

  @override
  String get themeWmc => 'WMC';

  @override
  String get appearance => '外觀';

  @override
  String get themeMode => '主題模式';

  @override
  String get themeDescription => '立即套用並於下次啟動時恢復';

  @override
  String get language => '介面語言';

  @override
  String get preferenceSaveFailed => '偏好儲存失敗';

  @override
  String get preferenceSaveRetry => '修改尚未儲存。請檢查連線，或在帳號同步中處理衝突後重試。';

  @override
  String get manage => '管理';

  @override
  String get about => '關於 OpenPlayX';

  @override
  String get aboutDescription => '你的片庫，\n多螢幕接著看。';

  @override
  String get aboutWebsite => '官方網站';

  @override
  String get aboutWebsiteOpenFailed => '無法開啟 OpenPlayX 官網。';

  @override
  String get retry => '重試';

  @override
  String get cancel => '取消';

  @override
  String get aiSettingsSaved => '已儲存。';

  @override
  String get save => '儲存';

  @override
  String get add => '新增';

  @override
  String get delete => '刪除';

  @override
  String get remove => '移除';

  @override
  String get close => '關閉';

  @override
  String get openFile => '開啟檔案';

  @override
  String get welcome => '歡迎使用 OpenPlayX';

  @override
  String get welcomeDescription => '從上次停下的地方繼續，或瀏覽你的媒體庫。';

  @override
  String get welcomeStartDescription => '選擇一種方式開始使用。';

  @override
  String get welcomeAccount => '註冊或登入帳號';

  @override
  String get welcomeEmail => '使用電子郵件註冊或登入';

  @override
  String get welcomeJoinHint => '請空間管理員掃描 QR 碼，核准這台裝置加入。無需註冊帳號。';

  @override
  String get welcomeShowQr => '顯示 QR 碼';

  @override
  String get welcomeSkip => '跳過，直接使用';

  @override
  String get welcomeBack => '返回歡迎頁';

  @override
  String get welcomeSyncRecoveryHint => '此裝置仍連線至共享空間。你可以重試同步，或中斷空間連線後選擇其他使用方式。';

  @override
  String get welcomeWaitingApproval => '等待管理員核准';

  @override
  String get welcomePairExpired => 'QR 碼已過期，請產生新的 QR 碼。';

  @override
  String get welcomePairDeclined => '這次配對已結束，請產生新的配對碼。';

  @override
  String get welcomeLibrarySyncing => '正在同步共享媒體庫…';

  @override
  String get welcomeSharedEmptyAdmin => '空間裡還沒有媒體。先新增媒體來源。';

  @override
  String get welcomeSharedEmptyMember => '空間裡還沒有媒體。請管理員新增。';

  @override
  String get continueWatching => '繼續觀看';

  @override
  String get continueEmpty => '還沒看完的影片會顯示在這裡。';

  @override
  String get recentEmpty => '尚無播放紀錄。到媒體庫或來源中選擇影片。';

  @override
  String get rewatch => '已看完 · 重新播放';

  @override
  String get libraryOpenFailed => '無法開啟媒體庫，請重試';

  @override
  String get platformUnsupported => '目前平台暫不支援播放';

  @override
  String get historyUnavailable => '這筆紀錄對應的檔案已無法播放。';

  @override
  String get fileUnavailable => '檔案無法使用';

  @override
  String get historyOpenFailed => '無法播放，請檢查檔案和媒體來源連線。';

  @override
  String get libraryLoadFailed => '媒體庫開啟失敗，請返回後重試';

  @override
  String get createLibrary => '建立媒體庫';

  @override
  String get contentType => '內容類型';

  @override
  String get mixed => '混合';

  @override
  String get movie => '電影';

  @override
  String get series => '影集';

  @override
  String get homeVideos => '家庭影片';

  @override
  String get audio => '音訊';

  @override
  String get chooseScopeSource => '選擇來源（僅掃描選定範圍）';

  @override
  String get addEnabledSource => '請先新增並啟用來源';

  @override
  String get bindFailed => '無法新增來源，請檢查連線後重試';

  @override
  String get scanFailedRetained => '掃描失敗。已加入媒體庫的內容會保留，請再試一次。';

  @override
  String get localUnavailable => '本機檔案無法使用';

  @override
  String get watchedSuffix => ' · 已看完';

  @override
  String get missingOnScan => '上次掃描未找到此檔案';

  @override
  String get verifyOnPlay => '播放時檢查檔案是否可用';

  @override
  String get chooseVersion => '選擇播放版本。不同版本的進度各自記錄。';

  @override
  String get season => '季';

  @override
  String get episode => '單集';

  @override
  String get media => '媒體';

  @override
  String get previousPage => '上一頁';

  @override
  String get nextPage => '下一頁';

  @override
  String get versionOpenFailed => '此版本無法開啟，請檢查來源或選擇其他版本';

  @override
  String get addToLibrary => '加入其他媒體庫';

  @override
  String get chooseLibrary => '選擇媒體庫';

  @override
  String get correctTitle => '修正標題';

  @override
  String get continueIncludingHistory => '繼續觀看（包括媒體庫以外的播放紀錄）';

  @override
  String get allLibraries => '全部媒體庫';

  @override
  String get renameLibrary => '重新命名媒體庫';

  @override
  String get addSourceScope => '新增來源範圍';

  @override
  String get deleteLibrary => '刪除媒體庫';

  @override
  String get deleteLibraryConfirm => '刪除目前媒體庫？';

  @override
  String get deleteLibraryDescription => '刪除此媒體庫，媒體、原始檔案和收藏會保留。';

  @override
  String get searchLibrary => '搜尋媒體庫';

  @override
  String get allSources => '全部來源';

  @override
  String get allTypes => '全部類型';

  @override
  String get video => '一般影片';

  @override
  String get allWatchStates => '全部觀看狀態';

  @override
  String get watched => '已看完';

  @override
  String get unwatched => '未看完';

  @override
  String get restoreIgnored => '下次掃描時恢復已略過的內容';

  @override
  String get sourceNeedsSetup => '需要設定來源';

  @override
  String get rescan => '重新掃描';

  @override
  String get removeBinding => '移除檔案來源';

  @override
  String get removeBindingConfirm => '移除此檔案來源？';

  @override
  String get createFirstLibrary => '建立第一個媒體庫';

  @override
  String get noMatchingMedia => '沒有符合條件的媒體';

  @override
  String get libraryEmpty => '還沒有媒體。請新增掃描範圍或重新掃描。';

  @override
  String get browseFailed => '無法瀏覽，請檢查來源後重試';

  @override
  String get scopeDescription => '選擇有權存取的資料夾或伺服器媒體庫。掃描只會將媒體加入媒體庫，不會下載檔案。';

  @override
  String get parent => '上一層';

  @override
  String get loadMore => '載入更多';

  @override
  String get rootFolder => '根目錄';

  @override
  String get confirmScanScope => '確認掃描此範圍';

  @override
  String get chooseScanScope => '選擇掃描範圍';

  @override
  String get defaultDescription => '預設來源僅用於未明確選擇來源的操作。已有資源始終由原來源解析，不自動切換帳號。';

  @override
  String get defaultBrowse => '預設瀏覽來源';

  @override
  String get defaultResolve => '預設資源解析來源';

  @override
  String get localFolder => '本機資料夾';

  @override
  String get pickFolderFailed => '無法選擇資料夾，請重試。';

  @override
  String get pickFolderUnavailable => '此裝置的系統沒有提供資料夾選擇器，無法新增本機資料夾。請改用其他類型的來源。';

  @override
  String get openBrowserFailed => '無法開啟瀏覽器，請點選登入連結重試。';

  @override
  String get noPlexServers => '此 Plex 帳號下沒有可存取的伺服器。';

  @override
  String get plexSignInFailed => 'Plex 登入失敗，請重試。';

  @override
  String get enterToken => '請填寫存取權杖後連線至伺服器。';

  @override
  String get signInPlexFirst => '請先登入 Plex 並選擇伺服器。';

  @override
  String get connectionFormFailed => '連線失敗，請檢查位址及登入資訊。';

  @override
  String get hidePassword => '隱藏密碼';

  @override
  String get showPassword => '顯示密碼';

  @override
  String get copyPassword => '複製密碼';

  @override
  String get passwordCopied => '密碼已複製';

  @override
  String get address => '位址';

  @override
  String get addressHint => '192.168.1.10 或 https://media.example.com';

  @override
  String get username => '使用者名稱';

  @override
  String get guestHelp => '訪客存取時，使用者名稱及密碼均留空';

  @override
  String get password => '密碼';

  @override
  String get keepCredentials => '留空保留目前登入';

  @override
  String get advanced => '進階';

  @override
  String get port => '連接埠';

  @override
  String get optionalPath => '路徑（選填）';

  @override
  String get smbPathHint => '共用資料夾/影片目錄';

  @override
  String get serverPathHint => '例如 jellyfin，無則留空';

  @override
  String get scanExtensions => '要掃描的副檔名';

  @override
  String get scanExtensionsHelp => '選擇要掃描的副檔名。隱藏檔案會略過。';

  @override
  String get scanExtensionsAllFiles => '全部取消選取時，掃描不限制副檔名。';

  @override
  String get scanExtensionsVideo => '影片';

  @override
  String get scanExtensionsAudio => '音訊';

  @override
  String get scanExtensionsCustom => '自訂';

  @override
  String scanExtensionsSelected(int count, int total) {
    return '已選 $count / $total';
  }

  @override
  String get scanExtensionsSelectAll => '全選';

  @override
  String get scanExtensionsSelectNone => '清除';

  @override
  String get scanExtensionsAddHint => '例如 iso';

  @override
  String get scanExtensionsInvalid =>
      '副檔名只能包含字母、數字、- 和 +，以字母或數字開頭，每個最多 16 個字元。';

  @override
  String scanExtensionsRemove(String extension) {
    return '移除 $extension';
  }

  @override
  String get scanExtensionsRestoreDefaults => '恢復預設';

  @override
  String get optionalDomain => '工作群組（選填）';

  @override
  String get waitingPlex => '等待 Plex 授權…';

  @override
  String get signInPlex => '登入 Plex';

  @override
  String get signInPlexAgain => '重新登入 Plex';

  @override
  String get plexBrowserHelp => '在瀏覽器中登入 Plex，再選擇要連線的伺服器。';

  @override
  String get reopenSignIn => '重新開啟登入頁面';

  @override
  String get server => '伺服器';

  @override
  String get manualServer => '手動連線至伺服器';

  @override
  String get serverAddress => '伺服器位址';

  @override
  String get portInAddress => '使用自訂連接埠時，請一併填入位址。';

  @override
  String get accessToken => '存取權杖';

  @override
  String get addSource => '新增媒體來源';

  @override
  String get editSource => '編輯媒體來源';

  @override
  String get type => '類型';

  @override
  String get optionalName => '名稱（選填）';

  @override
  String get chooseFolder => '選擇資料夾';

  @override
  String get folderAccessHelp => '請選擇系統允許應用程式存取的資料夾。';

  @override
  String get loadSourcesFailed => '載入媒體來源失敗，請重試。';

  @override
  String get filePlayFailed => '無法播放此檔案。';

  @override
  String get backToParent => '返回上一層';

  @override
  String get disableSourceConfirm => '停用媒體來源？';

  @override
  String get disable => '停用';

  @override
  String get toggleSourceFailed => '無法變更媒體來源狀態，請重試。';

  @override
  String get connectionFailed => '連線失敗。';

  @override
  String get deleteSourceFailed => '刪除來源失敗，請重試。';

  @override
  String get folderEmpty => '此資料夾沒有可瀏覽的媒體。';

  @override
  String get addSourceShort => '新增來源';

  @override
  String get playerClosed => '播放器已關閉';

  @override
  String get historySaveFailed => '觀看紀錄暫時無法儲存，仍可繼續播放';

  @override
  String get adjustFailed => '調整失敗，請重試。';

  @override
  String get audioTrack => '音軌';

  @override
  String get noAudioTracks => '此媒體沒有可選音軌';

  @override
  String get plDefaultAudioTrackOnly => '這台電視會播放影片的預設音軌';

  @override
  String get subtitleTrack => '字幕';

  @override
  String get noSubtitleTracks => '此媒體沒有可選字幕';

  @override
  String get subtitleOff => '關閉字幕';

  @override
  String numberedSubtitleTrack(int id) {
    return '字幕 $id';
  }

  @override
  String get playbackCommandFailed => '播放失敗，請重新開啟。';

  @override
  String get openFileFailed => '無法開啟檔案，請重新選擇。';

  @override
  String get stopPlaybackFailed => '播放未停止，請再返回一次。';

  @override
  String get volume => '音量';

  @override
  String get brightness => '畫面亮度';

  @override
  String rewind(int seconds) {
    return '倒退 $seconds 秒';
  }

  @override
  String get pause => '暫停';

  @override
  String get play => '播放';

  @override
  String forward(int seconds) {
    return '快轉 $seconds 秒';
  }

  @override
  String get playbackSpeed => '播放速度';

  @override
  String get morePlaybackSettings => '更多播放設定';

  @override
  String get lockControls => '鎖定控制';

  @override
  String get playerVolume => '播放器音量';

  @override
  String get playerEmpty => '開啟影片開始播放';

  @override
  String get back => '返回';

  @override
  String get playbackFailed => '無法播放，請檢查檔案或換一個。';

  @override
  String get boost => '暫時 2× · 放開恢復';

  @override
  String get unlockControls => '解鎖控制';

  @override
  String get saving => '正在儲存…';

  @override
  String get loading => '正在載入…';

  @override
  String watchProgress(int position, int duration) {
    return '已看 $position / $duration 分鐘';
  }

  @override
  String metadataProgressLabel(int done, int total) {
    return '尋找影視資料 $done/$total';
  }

  @override
  String watchedMinutes(int minutes) {
    return ' · 已看 $minutes 分鐘';
  }

  @override
  String localResource(String progress) {
    return '本機檔案（播放時檢查存取權限）$progress';
  }

  @override
  String setupResource(String progress) {
    return '需要設定或啟用來源$progress';
  }

  @override
  String removeBindingDescription(int count) {
    return '此來源關聯 $count 個項目。移除後，只有這個來源找到的項目會失去檔案紀錄、播放進度和媒體資料。原始檔案會保留。';
  }

  @override
  String disableSourceDescription(int playing, int running) {
    return '正在播放 $playing 項，另有 $running 項請求處理中。已開始的播放可繼續，停用後不再接受新請求。設定、收藏和產生的檔案會保留。';
  }

  @override
  String deleteSourceDescription(int fileSources, int playing, int running) {
    return '刪除後會清除連線設定、登入資訊，以及其 $fileSources 個檔案來源的檔案紀錄、播放進度和媒體資料。原始檔案會保留。已開始的 $playing 項播放和 $running 項請求可繼續完成。';
  }

  @override
  String deleteNamedSource(String name) {
    return '刪除 $name？';
  }

  @override
  String numberedAudioTrack(int id) {
    return '音軌 $id';
  }

  @override
  String remainingTime(String time) {
    return '剩餘 $time';
  }

  @override
  String readSpeed(String speed) {
    return '$speed MB/s';
  }

  @override
  String get plRemoteBadge => '遠端';

  @override
  String get plRemoteBadgeTip => '經遠端存取中轉，會消耗伺服器流量';

  @override
  String get notVerified => '尚未驗證';

  @override
  String get disabled => '已停用';

  @override
  String get pendingApply => '待套用';

  @override
  String get applied => '已套用';

  @override
  String get applyFailed => '套用失敗';

  @override
  String get credentialsMissing => '需要登入';

  @override
  String get credentialsReady => '憑證已儲存';

  @override
  String get localSource => '本機資料夾';

  @override
  String get credentialsUnknown => '憑證狀態未知';

  @override
  String get screenOrientation => '螢幕方向';

  @override
  String get orientationSystem => '跟隨系統';

  @override
  String get orientationPortrait => '直向';

  @override
  String get orientationLandscape => '橫向';

  @override
  String get videoRotation => '畫面旋轉';

  @override
  String get rotationOriginal => '原始方向（0°）';

  @override
  String get sourceReady => '已就緒';

  @override
  String get sourceConnectionFailed => '連線失敗';

  @override
  String get sourceInitialized => '等待測試連線';

  @override
  String get sourceSaved => '已儲存 · 尚未驗證';

  @override
  String get credentialsNotRequired => '無需帳號憑證';

  @override
  String get credentialsUnverified => '憑證已儲存 · 尚未驗證';

  @override
  String get credentialsExpiring => '權杖將在 7 天內到期';

  @override
  String get credentialsExpired => '權杖已到期';

  @override
  String get credentialsRejected => '驗證失敗 · 請更新憑證';

  @override
  String get credentialsVerified => '連線已驗證';

  @override
  String get playbackPosition => '播放進度';

  @override
  String get shadHours => '時';

  @override
  String get shadMinutes => '分';

  @override
  String get shadSeconds => '秒';

  @override
  String get shadPeriod => '時段';

  @override
  String get shadMorning => '上午';

  @override
  String get shadSelectDate => '選擇日期';

  @override
  String get shadCut => '剪下';

  @override
  String get shadCopy => '複製';

  @override
  String get shadPaste => '貼上';

  @override
  String get shadSelectAll => '全選';

  @override
  String get shadDone => '完成';

  @override
  String scanFoundMedia(int n) {
    return '已發現 $n 個媒體檔案';
  }

  @override
  String get detailOverview => '簡介';

  @override
  String get detailCast => '演員';

  @override
  String get detailDirectors => '導演';

  @override
  String seasonLabel(int n) {
    return '第 $n 季';
  }

  @override
  String episodeLabel(int n) {
    return '第 $n 集';
  }

  @override
  String get detailNoEpisodes => '還沒有可播放的單集。';

  @override
  String get detailExtras => '花絮';

  @override
  String get metadata => '影視資訊';

  @override
  String get metadataIdentify => '辨識 / 重新比對';

  @override
  String get metadataImport => '匯入同一資料夾裡的 NFO 和圖片';

  @override
  String get metadataRefresh => '更新已比對的影視資料';

  @override
  String get metadataSource => '欄位來源';

  @override
  String get metadataFilename => '檔案名稱';

  @override
  String get metadataQuery => '作品名稱';

  @override
  String get metadataYear => '年份（選填）';

  @override
  String get metadataProviderId => 'TMDB ID（選填）';

  @override
  String get metadataLanguage => '中繼資料語言';

  @override
  String get metadataToken => 'TMDB 讀取存取權杖';

  @override
  String get metadataConfigure => '設定 TMDB';

  @override
  String get metadataPrivacy => '自動辨識影視，僅向 TMDB 傳送片名、年份、ID 和語言。';

  @override
  String get metadataSaved => 'TMDB 設定已儲存';

  @override
  String get metadataCandidates => '選擇作品';

  @override
  String get metadataChooseChildren => '選擇季和集';

  @override
  String get metadataConfirm => '確認比對結果';

  @override
  String get metadataKeepLocks => '已鎖定的資料和海報、播放進度及檔案版本都會保留。';

  @override
  String get metadataOverview => '簡介';

  @override
  String get metadataOriginalTitle => '原名';

  @override
  String get metadataGenres => '類型';

  @override
  String get metadataEdit => '編輯並鎖定資料';

  @override
  String get metadataRestore => '恢復自動填寫';

  @override
  String get metadataArtwork => '選擇海報';

  @override
  String get metadataArtworkLocked => '海報已鎖定';

  @override
  String get metadataReset => '重設比對';

  @override
  String get metadataResetDescription => '清除匯入的資料和比對紀錄。你修改的內容、鎖定的海報和播放資料會保留。';

  @override
  String get metadataClearCache => '清理圖片快取';

  @override
  String get metadataBatch => '匯入整個媒體庫的影視資訊';

  @override
  String get metadataBatchDone => '媒體庫影視資訊匯入完成，可查看各項目的辨識狀態。';

  @override
  String get metadataUnmatched => '找不到相符的資訊';

  @override
  String get metadataAwaiting => '請選擇比對結果';

  @override
  String get metadataCompleted => '影視資訊已儲存';

  @override
  String get metadataCancelled => '已取消或中斷，保留已儲存資訊';

  @override
  String get metadataBusy => '正在取得影視資訊…';

  @override
  String get metadataNotStarted => '尚未辨識';

  @override
  String get metadataFailed => '讀取影視資訊失敗，已有媒體仍可使用。';

  @override
  String get metadataConflict => '影視資料指向不同作品，請選擇正確的比對結果。';

  @override
  String get metadataStale => '查詢期間資訊已更改，請重新查詢。';

  @override
  String get metadataAuth => '請設定有效的 TMDB 讀取存取權杖。';

  @override
  String get metadataOffline => '網路請求失敗，請連網後重試。';

  @override
  String get metadataPermission => '來源未授權讀取此附件。';

  @override
  String get metadataRateLimited => 'TMDB 請求過多，請稍後再試。';

  @override
  String get metadataMissingSource => '來源檔案已遺失';

  @override
  String get metadataForgetToken => '移除 TMDB 權杖';

  @override
  String get metadataTokenSaved => '已在本機儲存 TMDB 權杖。';

  @override
  String get metadataTokenMissing => '尚未設定 TMDB 權杖。';

  @override
  String get metadataTokenStatusSaved => '已儲存';

  @override
  String get metadataTokenStatusMissing => '未設定';

  @override
  String get metadataSearch => '搜尋 TMDB';

  @override
  String get aiAssistant => '問問';

  @override
  String get aiPrivacyNotice => '你的訊息、選取的內容和工具結果會傳給你設定的模型服務商。';

  @override
  String get aiWelcome => '可以讓我尋找媒體、繼續觀看或控制播放。請先設定模型。';

  @override
  String get aiYou => '你';

  @override
  String get aiToolResult => '工具結果';

  @override
  String get aiConfirmAction => '確認這項變更';

  @override
  String get aiApprove => '同意執行';

  @override
  String get aiInputHint => '想看些什麼？';

  @override
  String get aiStop => '停止生成';

  @override
  String get aiSend => '傳送';

  @override
  String get aiToolFailed => '工具未完成';

  @override
  String get aiConfigureFirst => '請先在模型設定中填寫 API 網址、模型名稱和 API Key。';

  @override
  String get aiSendFailed => '無法傳送，請檢查輸入長度後重試。';

  @override
  String get aiCancelled => '已停止生成，已完成操作會保留。';

  @override
  String get aiTimeout => '請求逾時，已完成操作會保留。';

  @override
  String get aiBudgetReached => '已達到本回合上限，已完成結果會保留。';

  @override
  String get aiProviderFailed => '模型請求失敗。請檢查 API Key、網址和模型。';

  @override
  String get aiInterrupted => '應用程式關閉時中斷，操作不會重新執行。';

  @override
  String aiTokenUsage(int count) {
    return '服務商回報用量：$count tokens';
  }

  @override
  String get aiModelSettings => '模型設定';

  @override
  String get aiProviderDescription => '支援 OpenAI 相容 API，金鑰僅存本機。';

  @override
  String get aiEndpoint => 'API 網址';

  @override
  String get aiModel => '模型名稱';

  @override
  String get aiApiKey => 'API Key';

  @override
  String get aiKeyRequired => '填寫 API Key';

  @override
  String get aiKeySaved => '留空可保留已儲存的金鑰';

  @override
  String get aiSaveFailed => '儲存失敗，請檢查設定及系統憑證儲存權限。';

  @override
  String aiExecuting(String name) {
    return '正在執行 $name…';
  }

  @override
  String get aiAuthenticationFailed => '驗證失敗。請檢查 API Key 和網址是否來自同一家服務商。';

  @override
  String get aiRateLimited => '已達到服務商的請求上限，請稍後重試。';

  @override
  String get aiRequestRateLimited => '請求太頻繁，請等一分鐘再試。';

  @override
  String get aiDailyQuotaExceeded => '今天的免費額度已用完，請明天再試，或在設定中改用自己的模型服務。';

  @override
  String get aiProviderBusy => '模型服務繁忙，請稍後重試。';

  @override
  String get aiProtocolMismatch => 'API 網址或模型不支援此請求。請查看連線測試結果。';

  @override
  String get aiTextToolCall => '重試後，模型仍將工具呼叫當成文字回覆。請檢查模型和 API 是否支援工具呼叫。';

  @override
  String get metadataAutomaticQueued => '等待自動辨識';

  @override
  String get metadataAutomaticWaitingConfig =>
      '新增有效的 TMDB 讀取權杖即可自動尋找影視資料。仍可匯入本機 NFO 和播放。';

  @override
  String get metadataAutomaticRetry => '重試尚未完成的搜尋';

  @override
  String metadataAutomaticStatus(
    int queued,
    int running,
    int waiting,
    int failed,
  ) {
    return '背景搜尋影視資料 · $queued 待處理 · $running 搜尋中 · $waiting 待選擇 · $failed 失敗';
  }

  @override
  String get fileSources => '檔案來源';

  @override
  String get nameFileSource => '為檔案來源命名';

  @override
  String get fileSourceEnable => '啟用';

  @override
  String get fileSourceDisable => '停用';

  @override
  String get fileSourceDisabled => '已停用';

  @override
  String get noFileSources => '尚無檔案來源，新增一個資料夾開始建立媒體庫';

  @override
  String get removeFileSourceConfirm => '移除此檔案來源？';

  @override
  String get libraryEmptyNoMedia => '找不到媒體。請重新掃描，或檢查檔名。';

  @override
  String get chooseFolderDescription => '選擇資料夾作為檔案來源。掃描只會將媒體加入媒體庫，不會下載檔案。';

  @override
  String get confirmFolder => '使用此資料夾';

  @override
  String get libraryNoFileSources => '尚無檔案來源。請在「來源」中為連線新增資料夾';

  @override
  String get sourceTabConnections => '連線';

  @override
  String get sourceTabFileSources => '檔案來源';

  @override
  String get aiNewChat => '新增對話';

  @override
  String get aiChatHistory => '對話紀錄';

  @override
  String get aiShowMedia => '返回首頁內容';

  @override
  String get aiExpandChat => '在首頁展開';

  @override
  String get aiLatest => '回到最新';

  @override
  String get aiDraftNext => '正在回覆，你可以先編輯下一則訊息。';

  @override
  String get aiSuggestMedia => '幫我找一部電影';

  @override
  String get aiSuggestResume => '我上次看到哪裡了？';

  @override
  String get aiToolPreparing => '準備執行';

  @override
  String get aiToolRunning => '執行中';

  @override
  String get aiToolWaiting => '等待確認';

  @override
  String get aiToolSucceeded => '已完成';

  @override
  String get aiToolCancelled => '未執行或已取消';

  @override
  String get aiActionExpired => '此操作已失效，請重新選擇。';

  @override
  String get aiRemoteImageBlocked => '遠端圖片未自動載入';

  @override
  String get aiOpenLink => '開啟外部連結？';

  @override
  String get aiLinkBlocked => '無法開啟此連結';

  @override
  String get aiTaskSubmitted => '已提交任務';

  @override
  String get aiPartialFailure => '部分來源暫時無法使用';

  @override
  String get aiMoreResults => '還有更多結果，可繼續提問查看。';

  @override
  String get aiNoResults => '沒有找到符合的內容';

  @override
  String get aiUntitledChat => '新對話';

  @override
  String get aiHistoryEmpty => '還沒有對話紀錄';

  @override
  String get aiReplying => '正在回覆…';

  @override
  String get aiToolSummary => '操作及結果來自本機服務';

  @override
  String get aiEarlier => '載入較早的訊息';

  @override
  String get anonymousHelp => '匿名存取時，使用者名稱和密碼都留空';

  @override
  String get s3AccessKey => 'Access Key ID';

  @override
  String get s3SecretKey => 'Secret Access Key';

  @override
  String get s3AnonymousHelp => '公開儲存貯體可以不填金鑰';

  @override
  String get s3Region => '區域（選填，預設 us-east-1）';

  @override
  String get s3PathHint => '儲存貯體/選填前綴，例如 media/movies';

  @override
  String get remotePathHint => '例如 media/movies，留空為根目錄';

  @override
  String get dlnaSearch => '搜尋區域網路裝置';

  @override
  String get dlnaSearching => '正在搜尋…';

  @override
  String get dlnaNoDevices => '沒有找到媒體伺服器，可以手動填寫裝置描述位址。';

  @override
  String get lanDiscoveryNoServices => '沒有在區域網路中找到服務，可以手動填寫伺服器位址。';

  @override
  String get dlnaDevice => '裝置';

  @override
  String get dlnaAddress => '裝置描述位址';

  @override
  String get dlnaAddressHelp => '選擇搜尋到的裝置會自動填寫，也可以手動填寫。';

  @override
  String get aiOpenExternal => '開啟連結';

  @override
  String get serverBrowseAll => '全部';

  @override
  String get serverUnavailable => '無法連線至此伺服器';

  @override
  String get serverEmpty => '這裡還沒有內容';

  @override
  String get serverLoadMore => '載入更多';

  @override
  String get localLibrary => '本機媒體庫';

  @override
  String get remoteHomeAccess => '家庭遠端存取';

  @override
  String get remoteProxy => '服務（frpc proxy）';

  @override
  String get remoteNoProxies => '目前沒有可用的遠端服務，請在「設定 → 共享與同步」加入空間後重新整理服務。';

  @override
  String remoteProxyMissing(String name) {
    return '$name（App 未設定此服務）';
  }

  @override
  String get remoteLanAddress => '已配對的區域網路 HTTPS 位址';

  @override
  String get remoteLanFingerprint => '區域網路服務憑證 SHA-256';

  @override
  String get remoteLanIdentityHelp => '透過可信管道確認的 64 位十六進位指紋；服務憑證還須通過系統信任驗證。';

  @override
  String get remoteAutomatic => '自動：驗證區域網路後使用，否則走遠端';

  @override
  String get remoteLocalOnly => '僅區域網路';

  @override
  String get remoteRemoteOnly => '僅遠端';

  @override
  String get developerMode => '開發偵錯';

  @override
  String get developerModeDescription => '顯示偵錯入口。';

  @override
  String get debugToolsSwitch => '偵錯工具開關';

  @override
  String get developerEntryUnlocked => '已開啟開發偵錯入口';

  @override
  String get developerEntryAlreadyUnlocked => '開發偵錯入口已開啟';

  @override
  String developerUnlockRemaining(int count) {
    return '再點擊 $count 次開啟開發偵錯';
  }

  @override
  String get metadataConfigureInSettings => '請在「設定 → TMDB」中設定讀取存取權杖後再搜尋。';

  @override
  String get scrapeManagement => '已取得的影視資料';

  @override
  String get scrapedCount => '已取得資料的項目';

  @override
  String scrapedCountValue(int count) {
    return '$count 筆';
  }

  @override
  String get scrapeStorage => '佔用空間';

  @override
  String scrapeStorageDetail(String database, String artwork) {
    return '資料庫 $database · 圖片快取 $artwork';
  }

  @override
  String get scrapeLoading => '正在統計…';

  @override
  String get scrapeClear => '清除已取得的影視資料';

  @override
  String get scrapeClearHint => '刪除從 TMDB 和 NFO 取得的資料及快取海報。';

  @override
  String get scrapeClearTitle => '清除已取得的影視資料？';

  @override
  String get scrapeClearDescription =>
      '將永久刪除從 TMDB 和 NFO 取得的資料、比對紀錄及下載的海報。影片、播放進度、媒體伺服器提供的資料和你的修改會保留。已設定 TMDB 時會自動重新搜尋。';

  @override
  String get scrapeCleared => '已清除影視資料。';

  @override
  String get scrapeClearFailed => '清除失敗，請稍後再試。';

  @override
  String get artworkCacheLimit => '圖片快取上限';

  @override
  String get artworkCacheLimitDescription => '超出上限時清理最早下載的圖片，保留已鎖定圖片。';

  @override
  String get metadataProgressDone => '影視資料搜尋完成';

  @override
  String get edit => '編輯';

  @override
  String get refresh => '重新整理';

  @override
  String get addFileSourceShort => '新增檔案來源';

  @override
  String shelfViewAll(int count) {
    return '全部 · $count';
  }

  @override
  String get recentlyAdded => '最近加入';

  @override
  String get homeFeatured => '片庫精選';

  @override
  String get homeHeroDetails => '詳情';

  @override
  String get detailResume => '繼續播放';

  @override
  String detailResumeEpisode(int season, int episode) {
    return '繼續播放 S$season · E$episode';
  }

  @override
  String get detailMovieParts => '電影分段';

  @override
  String moviePartNumber(int number) {
    return '第 $number 段';
  }

  @override
  String detailPlayEpisode(int season, int episode) {
    return '播放 S$season · E$episode';
  }

  @override
  String detailMinutesLeft(int n) {
    return '還剩 $n 分鐘';
  }

  @override
  String detailVersionTag(String tag) {
    return '版本 · $tag';
  }

  @override
  String get detailStarring => '主演';

  @override
  String get detailSource => '來源';

  @override
  String get detailMore => '更多';

  @override
  String get tvShows => '電視劇';

  @override
  String seasonCount(int n) {
    return '共$n季';
  }

  @override
  String seasonEpisodeShort(int season, int episode) {
    return '第$season季 第$episode集';
  }

  @override
  String get detailCastAndCrew => '演員與製作人員';

  @override
  String get detailGenres => '類型';

  @override
  String get detailCollection => '系列電影';

  @override
  String get detailVersions => '版本';

  @override
  String get detailViewAll => '查看全部';

  @override
  String get detailScrollStart => '回到開頭';

  @override
  String get detailScrollEnd => '跳到末尾';

  @override
  String detailEpisodeCount(int count) {
    return '共 $count 集';
  }

  @override
  String detailMovieCount(int n) {
    return '共 $n 部';
  }

  @override
  String detailRuntime(int n) {
    return '$n 分鐘';
  }

  @override
  String get markWatched => '標記為已看';

  @override
  String get markUnwatched => '標記為未看';

  @override
  String get aiMore => '更多';

  @override
  String get aiGreeting => '今晚想看什麼？';

  @override
  String get aiSuggestTonight => '推薦一部今晚看的電影';

  @override
  String get aiSuggestContinue => '繼續看上次沒看完的';

  @override
  String get aiSuggestSciFi => '我的片庫裡有哪些科幻片？';

  @override
  String get aiTestConnection => '測試連線';

  @override
  String get aiCheckingConnection => '正在測試連線…';

  @override
  String get aiConnectionOk => '測試通過，尚未儲存生效。請點擊儲存以套用設定。';

  @override
  String get aiConnectionOkNoTools => '測試通過（暫不支援工具呼叫），尚未儲存生效。請點擊儲存以套用設定。';

  @override
  String get aiInvalidSettings => '請填寫有效的 HTTPS API 網址和模型名稱。';

  @override
  String get remoteConnectionMode => '連線方式';

  @override
  String get ffmpegSnapshotDebug => 'FFmpeg 截圖偵錯';

  @override
  String get ffmpegSnapshotAgain => '再截一張';

  @override
  String ffmpegSnapshotAt(String time, String duration) {
    return '截圖時間點 $time / $duration';
  }

  @override
  String ffmpegSnapshotFailed(String reason) {
    return '截圖失敗（$reason）。';
  }

  @override
  String get ffmpegUnavailable => '此版本未包含 FFmpeg 媒體處理模組。';

  @override
  String get asrDebugTitle => '音訊與字幕偵錯';

  @override
  String get asrChooseEpisode => '選擇單集';

  @override
  String get asrSectionResource => '目前資源';

  @override
  String get asrSectionInput => '輸入選擇';

  @override
  String get asrSectionBackend => '辨識方式';

  @override
  String get asrSectionActions => '操作';

  @override
  String get asrSectionStatus => '執行狀態';

  @override
  String get asrSectionAudio => '音訊結果';

  @override
  String get asrSectionSubtitles => '字幕結果';

  @override
  String get asrSectionDebug => '偵錯資訊';

  @override
  String get asrTitle => '劇名';

  @override
  String get asrEpisode => '季/集';

  @override
  String get asrVersion => '媒體版本';

  @override
  String get asrDuration => '片長';

  @override
  String get asrUnknown => '未知';

  @override
  String get asrStart => '開始（秒或 分:秒）';

  @override
  String get asrEnd => '結束（秒或 分:秒）';

  @override
  String get asrWhole => '整集';

  @override
  String get asrRangeHint => '預設處理前 60 秒。需要全部處理時，請勾選「整集」。';

  @override
  String get asrWholeUnavailable => '暫時讀不到片長，請選擇要處理的片段。';

  @override
  String get asrRangeInvalid => '結束時間要晚於開始時間，且不能超過影片長度。';

  @override
  String asrChannels(int n) {
    return '$n 聲道';
  }

  @override
  String get asrNotDecodable => '無法解碼';

  @override
  String get asrEmbedded => '本機辨識';

  @override
  String get asrHttp => 'HTTP 服務';

  @override
  String get asrNoBackends => '請先設定語音辨識服務或模型。';

  @override
  String get asrChecking => '檢查中…';

  @override
  String asrBackendReady(String engine, String revision) {
    return '可用 · $engine · 模型 $revision';
  }

  @override
  String asrBackendUnavailable(String reason) {
    return '無法使用：$reason';
  }

  @override
  String get asrExtractOnly => '僅擷取音訊';

  @override
  String get asrExtractAndTranscribe => '擷取音訊並產生字幕';

  @override
  String get asrStagePreparing => '準備媒體';

  @override
  String get asrStageExtracting => '正在擷取音訊';

  @override
  String get asrStageUploading => '上傳';

  @override
  String get asrStageQueued => '排隊';

  @override
  String get asrStageTranscribing => '正在辨識語音';

  @override
  String get asrStageFormatting => '正在產生字幕';

  @override
  String get asrCancelling => '取消中…';

  @override
  String get asrCancelled => '已取消';

  @override
  String get asrSucceeded => '已完成';

  @override
  String asrFailed(String reason) {
    return '失敗：$reason';
  }

  @override
  String get asrAudioTrack => '實際音軌';

  @override
  String get asrAudioFormat => '格式';

  @override
  String get asrAudioSize => '大小';

  @override
  String get asrAudioReused => '使用相同設定下已擷取的音訊';

  @override
  String get asrNoSpeech => '此區間未辨識到語音。';

  @override
  String get asrWholeResult => '整集';

  @override
  String asrPartialResult(String start, String end) {
    return '所選片段：$start – $end';
  }

  @override
  String get asrSave => '儲存字幕';

  @override
  String get asrExport => '匯出…';

  @override
  String get asrExported => '已匯出。';

  @override
  String get asrSaved => '已儲存，請在字幕清單裡選擇標有「辨識」的字幕。';

  @override
  String get asrSavedPartial => '片段字幕已儲存，請在字幕清單裡選擇標有「辨識」的字幕。';

  @override
  String get asrSaveHint => '離開前請先儲存，字幕會另外新增。現有字幕和目前播放不變。';

  @override
  String get asrTaskId => '任務 ID';

  @override
  String get asrBackendLabel => '後端';

  @override
  String get asrModel => '模型';

  @override
  String get asrEngine => '引擎';

  @override
  String get asrLanguage => '語言（auto / zh / en …）';

  @override
  String get asrRemoteJob => '遠端任務';

  @override
  String get asrError => '錯誤';

  @override
  String get asrContinue => '繼續';

  @override
  String get asrWholeTitle => '處理整部影片？';

  @override
  String asrWholeBody(String duration, String size) {
    return '片長 $duration，音訊約 $size。產生字幕可能需要一些時間。';
  }

  @override
  String get asrUploadTitle => '上傳音訊到辨識服務？';

  @override
  String asrUploadBody(String host, String range, String insecure) {
    return '將上傳 $range 的音訊到 $host。$insecure';
  }

  @override
  String get asrUploadInsecure => '服務使用 HTTP，音訊傳輸不加密。';

  @override
  String get asrUploadAllow => '允許上傳';

  @override
  String get asrUploadAuthorized => '已授權上傳';

  @override
  String get asrErrorNoAudio => '這個檔案沒有音軌。';

  @override
  String get asrErrorDurationUnknown => '片長未知。';

  @override
  String get asrErrorModelMissing => '模型未安裝。';

  @override
  String get asrErrorEngineUnavailable => '這個版本不支援本機語音辨識。';

  @override
  String get asrErrorUnreachable => '連不上辨識服務。';

  @override
  String get asrErrorUnauthorized => '服務驗證失敗。請檢查存取權杖。';

  @override
  String get asrErrorUploadConsent => '尚未授權上傳到此服務。';

  @override
  String get asrErrorTls => '無法驗證服務憑證。';

  @override
  String get asrErrorRemoteStream => '此來源暫不支援本機讀取。';

  @override
  String get asrErrorTrackChanged => '檔案變了，請重新選擇音軌。';

  @override
  String get asrSettingsTitle => '語音辨識';

  @override
  String get asrModelFooter => '請先下載模型，檢查通過後即可使用。';

  @override
  String get asrModelDownload => '下載';

  @override
  String asrModelDownloading(String done, String total) {
    return '下載中 $done / $total';
  }

  @override
  String get asrModelDownloadFailed => '下載失敗或檔案驗證未通過。';

  @override
  String get asrModelImport => '匯入模型檔案…';

  @override
  String get asrModelImportRejected => '模型檔案的大小或總和檢查碼不符。';

  @override
  String get asrModelInstalled => '已安裝';

  @override
  String get asrModelInUse => '已安裝 · 使用中';

  @override
  String get asrModelNotInstalled => '未安裝';

  @override
  String get asrModelUse => '使用';

  @override
  String get asrModelRemove => '刪除';

  @override
  String get asrServicesTitle => '辨識服務';

  @override
  String get asrAddService => '新增 HTTP 服務';

  @override
  String get asrEditService => '編輯服務';

  @override
  String get asrRemoveService => '刪除';

  @override
  String get asrServicePrivacy => '經你允許後上傳音訊，不含影片連結或 NAS 憑證。';

  @override
  String get asrServiceName => '名稱';

  @override
  String get asrServiceUrl => '服務位址';

  @override
  String get asrServiceToken => '存取權杖';

  @override
  String get asrServiceUrlInvalid => '請輸入不含憑證的 https:// 位址（僅在下方允許時可用 http://）。';

  @override
  String get asrServiceInvalid => '請檢查模型與語言。';

  @override
  String get asrAllowHttp => '允許未加密 HTTP（僅區域網路）';

  @override
  String get asrAllowHttpHint => '音訊將以明文傳輸。HTTPS 憑證驗證不會被關閉。';

  @override
  String get asrInstallModel => '安裝或選擇模型';

  @override
  String get asrRecheck => '重新檢查';

  @override
  String asrTranscribeBlocked(String reason) {
    return '暫時無法辨識：$reason';
  }

  @override
  String get embeddedSubtitles => '內嵌字幕';

  @override
  String get externalSubtitles => '外部字幕';

  @override
  String get recognizedSubtitles => '辨識字幕';

  @override
  String get recognizedSubtitleBadge => '辨識';

  @override
  String recognizedSubtitleTitle(String time) {
    return '儲存於 $time';
  }

  @override
  String recognizedSubtitlePartial(String start, String end) {
    return '部分 $start–$end';
  }

  @override
  String get recognizedSubtitleFull => '整集';

  @override
  String get addSourceConnection => '新增連線';

  @override
  String get sourcesDescription => '連接伺服器、雲端硬碟或資料夾。';

  @override
  String sourceActions(String name) {
    return '$name 的操作';
  }

  @override
  String get browseSourceFiles => '瀏覽檔案';

  @override
  String get sourceAwaitingVerification => '待驗證';

  @override
  String sourceFileCount(int count) {
    return '$count 個檔案來源';
  }

  @override
  String get sourceRootFolder => '根目錄';

  @override
  String get rescanFileSource => '重新掃描';

  @override
  String plAbASet(String time) {
    return '已設定 A 點 $time';
  }

  @override
  String get plAbClear => '清除 A-B 循環';

  @override
  String get plAbCleared => '已清除 A-B 循環';

  @override
  String get plAbLoop => 'A-B 循環';

  @override
  String plAbLooping(String a, String b) {
    return '循環 $a – $b';
  }

  @override
  String get plAbSetA => '設定 A 點';

  @override
  String get plAbSetB => '設定 B 點';

  @override
  String get plAdvancedTools => '進階工具列';

  @override
  String get plAspectDefault => '預設';

  @override
  String get plAspectRatio => '長寬比';

  @override
  String get plAudioDelay => '音訊延遲';

  @override
  String plBoosting(String speed) {
    return '$speed 快轉中 · 放開恢復';
  }

  @override
  String get plDelayHint => '正值表示聲音或字幕延後。';

  @override
  String get plExitFullscreen => '結束全螢幕';

  @override
  String get plFaster => '加速';

  @override
  String get plFitBest => '最佳適配';

  @override
  String get plFitFill => '填滿';

  @override
  String get plFitMode => '畫面尺寸';

  @override
  String get plFitOriginal => '原始尺寸';

  @override
  String get plFullscreen => '全螢幕';

  @override
  String get plGo => '前往';

  @override
  String get plInfo => '資訊';

  @override
  String get plInfoDuration => '長度';

  @override
  String get plInfoResolution => '解析度';

  @override
  String get plInfoTitle => '標題';

  @override
  String get plJumpBackMedium => '倒退 1 分鐘';

  @override
  String get plJumpExtraShort => '跳轉 3 秒';

  @override
  String get plJumpForwardMedium => '前進 1 分鐘';

  @override
  String get plJumpLong => '跳轉 5 分鐘';

  @override
  String plJumpSeconds(String seconds) {
    return '$seconds 秒';
  }

  @override
  String get plJumpToTime => '跳到時間';

  @override
  String get plJumpToTimeInvalid => '請輸入時間，例如 1:23:45 或 12:30。';

  @override
  String get plLoadSubtitle => '載入外部字幕…';

  @override
  String get plLockShort => '鎖定';

  @override
  String get plMediaInfo => '媒體資訊';

  @override
  String get plMenuAudio => '音訊';

  @override
  String get plMenuPlayback => '播放';

  @override
  String get plMenuSubtitle => '字幕';

  @override
  String get plMenuVideo => '影片';

  @override
  String get plMenuView => '檢視';

  @override
  String get plMute => '靜音';

  @override
  String get plMuted => '已靜音';

  @override
  String get plNextAudioTrack => '下一音軌';

  @override
  String get plNextSubtitle => '下一字幕';

  @override
  String get plNormalSpeed => '恢復正常速度';

  @override
  String get plOrientationShort => '方向';

  @override
  String get plPicture => '畫面';

  @override
  String get plPictureAndSound => '畫面與聲音';

  @override
  String get plInvertColors => '畫面反相';

  @override
  String get plInvertColorsOn => '開啟';

  @override
  String get plInvertColorsOff => '關閉';

  @override
  String get plInvertColorsUnavailable => '無法使用';

  @override
  String get plInvertColorsFailed => '無法切換畫面反相。';

  @override
  String get plRepeatMode => '重複模式';

  @override
  String get plRepeatOff => '不重複';

  @override
  String get plRepeatOne => '單項循環';

  @override
  String get plReset => '重設';

  @override
  String get plSettingsAndEffects => '設定與效果';

  @override
  String get plShortcuts => '快捷鍵';

  @override
  String plShortcutJump(String time) {
    return '跳轉 $time';
  }

  @override
  String get plSpeedFine => '倍速微調';

  @override
  String get plPreviousSubtitle => '上一字幕';

  @override
  String get plShortcutFocus => '下一個控制項';

  @override
  String get plShortcutClose => '關閉或返回一層';

  @override
  String get plShortcutTimeline => '時間軸（先用 Tab 聚焦）';

  @override
  String get plShortcutPreview => '預覽位置';

  @override
  String get plShortcutEnds => '預覽開頭 / 結尾';

  @override
  String get plShortcutCommit => '跳到預覽位置';

  @override
  String get plShortcutDiscard => '取消預覽';

  @override
  String get plShowPosition => '顯示目前位置';

  @override
  String get plSleepEndOfItem => '本集結束後';

  @override
  String get plSleepFinished => '睡眠計時器已暫停播放';

  @override
  String plSleepMinutes(int minutes) {
    return '$minutes 分鐘';
  }

  @override
  String get plSleepOff => '關閉';

  @override
  String get plSleepShort => '睡眠';

  @override
  String get plSleepTimer => '睡眠計時器';

  @override
  String get plSlideToUnlock => '向右滑動解鎖';

  @override
  String get plSlower => '減速';

  @override
  String get plSnapshot => '截圖';

  @override
  String get plSnapshotFailed => '截圖儲存失敗';

  @override
  String plSnapshotSaved(String path) {
    return '截圖已儲存：$path';
  }

  @override
  String get plSnapshotSavedToPhotos => '截圖已儲存到相簿';

  @override
  String get plSnapshotPhotosDenied =>
      '沒有儲存到相簿的權限。請在系統設定中允許 OpenPlayX 新增照片，然後再試一次。';

  @override
  String get plSpeedShort => '倍速';

  @override
  String get plStatistics => '統計資訊';

  @override
  String get plStatsAudio => '音訊區塊 播放/遺失';

  @override
  String get plStatsDemux => '解多工位元率';

  @override
  String get plStatsDecoding => '影片解碼';

  @override
  String get plDecodingHardware => '硬體解碼';

  @override
  String get plDecodingSoftware => '軟體解碼';

  @override
  String get plDecodingUnknown => '暫未取得';

  @override
  String get plStatsFrames => '影格 顯示/遺失';

  @override
  String get plStatsInput => '輸入位元率';

  @override
  String get plStatsOverlay => '統計浮層';

  @override
  String get plStatsRead => '讀取速度';

  @override
  String get plStop => '停止';

  @override
  String get plSubtitleDelay => '字幕延遲';

  @override
  String get plSync => '同步';

  @override
  String get plTimeTooltip => '按一下切換剩餘時間，按兩下跳到時間';

  @override
  String get plToggleControls => '顯示/隱藏控制層';

  @override
  String get plToggleSubtitles => '字幕開關';

  @override
  String get plTrackAudio => '音訊';

  @override
  String get plTracks => '音軌與字幕';

  @override
  String get plTracksShort => '音軌字幕';

  @override
  String get plTrackSubtitle => '字幕';

  @override
  String get plTrackVideo => '影片';

  @override
  String get plUnsupported => '目前播放器不支援';

  @override
  String get plZoom => '縮放';

  @override
  String get plZoomOriginal => '原始';

  @override
  String get plMenuPlaybackControl => '播放控制';

  @override
  String plBoostingShort(String speed) {
    return '$speed 快轉中';
  }

  @override
  String get plSeekWaiting => '正在定位…';

  @override
  String get plSeekBuffering => '正在緩衝…';

  @override
  String get plSeekFailed => '定位失敗';

  @override
  String get plSeekTimedOut => '定位逾時';

  @override
  String get plTooSlow => '目前裝置可能無法流暢播放這麼高畫質的影片，建議改用位元率較低的版本，或效能更強的裝置。';

  @override
  String plTooSlowSwitch(String quality) {
    return '切換至 $quality';
  }

  @override
  String get plTooSlowSwitchLighter => '切換至較低位元率版本';

  @override
  String get plLayerNotice => '這部影片帶有杜比視界增強層（FEL），這台裝置沒有合成它，正在播放主畫面。';

  @override
  String get plLayerNoticeNever => '不再提醒';

  @override
  String get plLayerNoticeOff => '已關閉這項提醒，可在「設定 > 播放器」中重新開啟';

  @override
  String get plStatsLayer => '杜比視界增強層';

  @override
  String get plStatsLayerCombined => '已合成';

  @override
  String get plStatsLayerMissing => '未合成';

  @override
  String get plPrefLayerNotice => '杜比視界增強層提醒';

  @override
  String get plPrefLayerNoticeHint => '影片的增強層（FEL）沒有合成時，提示一次。';

  @override
  String get plTooSlowDismiss => '知道了';

  @override
  String get plTooSlowFailed => '無法切換版本';

  @override
  String plSeekDone(String time) {
    return '已定位到 $time';
  }

  @override
  String get plPreciseSeek => '精細定位';

  @override
  String get plSeekReleaseToCancel => '放開取消定位';

  @override
  String get plSeekOrigin => '原來的位置';

  @override
  String get plAtStart => '已到開頭';

  @override
  String get plAtEnd => '已到結尾';

  @override
  String get plSwipeUpToLock => '上滑鎖定';

  @override
  String plSpeedLocked(String speed) {
    return '已鎖定 $speed';
  }

  @override
  String get plExternalSubtitleShort => '+ 外部字幕';

  @override
  String get listSeparator => '、';

  @override
  String get remoteAccess => '遠端存取';

  @override
  String get remoteHomeAndRoutes => '家庭與連線線路';

  @override
  String get remoteImportTitle => '匯入遠端設定';

  @override
  String get remoteImportFooter => '貼上 Relay 匯出的 App 設定，匯入後立即生效。';

  @override
  String get remoteImportPlaceholder => 'App 設定 JSON';

  @override
  String get remoteImport => '匯入';

  @override
  String get remoteImporting => '正在匯入…';

  @override
  String get remoteImported => '已匯入並生效。';

  @override
  String get remoteClearConfirmTitle => '清除遠端設定？';

  @override
  String get remoteClearConfirmMessage => '清除本機的遠端設定與憑證，重新匯入後可恢復遠端存取。';

  @override
  String get remoteClear => '清除';

  @override
  String get remoteClearing => '正在清除…';

  @override
  String get remoteCleared => '已清除遠端設定。';

  @override
  String get remoteNotImported => '尚未匯入';

  @override
  String get remoteNotImportedHint => '點選「匯入」新增遠端設定。';

  @override
  String get remoteServerName => '伺服器名稱';

  @override
  String get remoteCredentials => '認證資訊';

  @override
  String get remoteCredentialsSecure => '已儲存在系統安全儲存區';

  @override
  String get remoteProxyUnused => '未被來源使用';

  @override
  String remoteProxyUsedBy(String sources) {
    return '來源：$sources';
  }

  @override
  String remoteProxyPort(int port) {
    return '連接埠 $port';
  }

  @override
  String get remoteConnectionDetails => '連線詳細資訊';

  @override
  String get remoteRelayServer => 'Relay 伺服器';

  @override
  String get remoteRelayFooter => '整個 App 共用此連線；認證資訊儲存在系統安全儲存區。';

  @override
  String get remoteAvailableServices => '可用服務';

  @override
  String get remoteAvailableServicesFooter =>
      '服務由目前空間提供，可在「編輯媒體來源 → 家庭遠端存取」中選擇。';

  @override
  String get remoteNeedsAttention => '需要處理';

  @override
  String get remoteSourceProxyMissing => '目前空間無法遠端存取此服務。';

  @override
  String get statusConfigured => '已設定';

  @override
  String get statusNotConfigured => '未設定';

  @override
  String get statusAvailable => '可用';

  @override
  String get statusUnavailable => '無法使用';

  @override
  String get plgGroupModel => '模型';

  @override
  String get plgGroupExternal => '外部能力';

  @override
  String get plgGroupBuiltIn => '內建能力';

  @override
  String get plgGroupModelDescription => '設定 Agent 使用的模型';

  @override
  String get plgGroupExternalDescription => '自架或雲端服務，由你新增';

  @override
  String get plgGroupBuiltInDescription => '隨 App 提供，預設全部開放';

  @override
  String plgCount(int count) {
    return '$count 項';
  }

  @override
  String extToolCount(int count) {
    return '$count 個工具';
  }

  @override
  String plgInstanceCount(int count) {
    return '$count 個連線';
  }

  @override
  String get plgExternalHint => '填寫位址和權杖，自動偵測並設定服務';

  @override
  String get plgExternalEmpty => '還沒有設定外部服務';

  @override
  String get extConfigureTitle => '設定外部能力';

  @override
  String plgBuiltInHint(int count) {
    return '共 $count 項內建能力。內建支援表示 App 已具備該能力，遠端來源仍需驗證連線後才能確認可用。';
  }

  @override
  String plgShowUnconfigured(int count) {
    return '顯示 $count 項未設定';
  }

  @override
  String get plgHideUnconfigured => '收起未設定';

  @override
  String get plgNoneConfigured => '尚未設定任何能力';

  @override
  String plgGroupEmpty(String group) {
    return '尚無$group';
  }

  @override
  String get plgNoAssistant => '此版本未包含 AI 助理';

  @override
  String get plgSelectForDetail => '選擇一項檢視詳細資訊';

  @override
  String get plgDeviceUnsupported => '目前裝置不支援';

  @override
  String get plgTemporarilyUnavailable => '暫時無法使用';

  @override
  String get plgDisabled => '外掛已停用';

  @override
  String plgDisableConfirmTitle(String name) {
    return '停用「$name」？';
  }

  @override
  String get plgImpactIntro => '停用後立即阻止新的呼叫；實例設定、已產生的字幕和歷史紀錄都會保留。';

  @override
  String plgImpactPlaying(int count) {
    return '$count 個正在播放的工作階段會持續到播放結束後再釋放連線。';
  }

  @override
  String plgImpactRunning(int count) {
    return '$count 個進行中的請求會在完成後釋放。';
  }

  @override
  String plgImpactInstances(String instances) {
    return '受影響的實例：$instances。';
  }

  @override
  String get actionFailedRetry => '操作失敗，請重試。';

  @override
  String get plgUnavailableReason => '無法使用的原因';

  @override
  String get plgSwitch => '外掛開關';

  @override
  String get plgSwitchOn => '允許新的呼叫';

  @override
  String get plgSwitchOff => '已阻止新的呼叫；實例設定保留';

  @override
  String get plgLocation => '執行位置';

  @override
  String get plgLocationDevice => '在本機執行';

  @override
  String get plgLocationNetwork => 'App 從本機連線至你設定的儲存服務';

  @override
  String get plgLocationSelfHosted => 'App 在本機執行轉接器，實際工作在你設定的伺服器上進行';

  @override
  String get plgLocationCloudApi => 'App 在本機呼叫雲端 API';

  @override
  String get plgDependencies => '相依項目';

  @override
  String plgDependency(String name, String status) {
    return '$name（$status）';
  }

  @override
  String get plgCapabilities => '能力';

  @override
  String get plgCapabilitiesFooter => '只列出此外掛實際實作的方法；未實作的能力不會顯示。';

  @override
  String plgInstancesTitle(int count) {
    return '連線（$count 個）';
  }

  @override
  String plgInstanceBusy(int playing, int running) {
    return '使用中：播放 $playing · 請求 $running';
  }

  @override
  String get plgNoInstances => '沒有連線';

  @override
  String get plgOpenSettings => '開啟設定';

  @override
  String get plgManageSources => '管理連線';

  @override
  String get plgRuntime => '執行狀態與診斷';

  @override
  String plgRevisions(String saved, String applied) {
    return '已儲存修訂版 $saved · 實際生效 $applied';
  }

  @override
  String get plgNotApplied => '尚未生效';

  @override
  String get plgPendingApply => '新設定待生效，進行中的呼叫仍使用舊修訂版';

  @override
  String plgActivity(int playing, int running) {
    return '播放中 $playing · 進行中的請求 $running';
  }

  @override
  String plgLastError(String code) {
    return '最近錯誤：$code';
  }

  @override
  String get plgRefreshStatus => '重新整理狀態';

  @override
  String get plgCopyDiagnostics => '複製去識別化診斷資訊';

  @override
  String get plgCopyDiagnosticsHint => '不含位址、帳號、路徑或金鑰';

  @override
  String get plgDiagnosticsCopied => '已複製診斷資訊';

  @override
  String get extConnectionOk => '連線正常';

  @override
  String extRemoveConfirmTitle(String name) {
    return '移除「$name」？';
  }

  @override
  String get extRemoveConfirmMessage => '移除後，App 會清除服務位址和權杖，伺服器上的資料會保留。';

  @override
  String get extNeedsRecheck => '重新整理工具清單後可用';

  @override
  String extToolAiUnavailable(String problem) {
    return 'AI 暫時無法使用：$problem';
  }

  @override
  String get extToolNeedsConfirm => '呼叫前需要你確認';

  @override
  String get extAiServiceUnavailable => '服務目前無法使用，AI 暫時無法呼叫';

  @override
  String get extAiNeedsRecheck => '選擇「重新整理工具」取得工具詳細資料。';

  @override
  String extAiSummary(int usable, int total) {
    return 'AI 可使用 $usable / $total 個工具。會造成變更的操作須先確認。';
  }

  @override
  String get extRemoved => '這個外部能力已移除';

  @override
  String extVersion(String version) {
    return '版本 $version';
  }

  @override
  String get extAiCalls => 'AI 呼叫';

  @override
  String extToolsTitle(int count) {
    return '工具（$count 個）';
  }

  @override
  String get extNoTools => '沒有工具';

  @override
  String get extRecheck => '重新整理工具';

  @override
  String get extCheckAccess => '檢查服務存取權';

  @override
  String get extConnecting => '正在連線並偵測…';

  @override
  String extAdded(String name) {
    return '已新增「$name」';
  }

  @override
  String get extConfigureFooter => '填寫服務位址和存取權杖，App 會透過 MCP 取得工具清單。';

  @override
  String get extOfficialProviders => '官方服務';

  @override
  String get extOfficialTvmaze => '查詢影集和下一集播出時間，查詢內容直接傳送給 TVmaze。';

  @override
  String get extOfficialAnilist => '查詢公開動漫資料，查詢內容直接傳送給 AniList。';

  @override
  String get extOfficialTavily => '使用自己的 Tavily Key 和額度進行網路搜尋。';

  @override
  String get extOfficialEnable => '啟用';

  @override
  String get extOfficialConnectTavily => '連接 Tavily';

  @override
  String get extOfficialGetKey => '取得 API Key';

  @override
  String get extOfficialKey => 'Tavily API Key';

  @override
  String get extOfficialKeyNotice =>
      'OpenPlayX 僅在本次執行期間保留 API Key。完全結束 App 後，如需再次使用自訂 Tavily，請重新輸入。驗證會發起一次 Tavily 搜尋，可能消耗帳號額度。';

  @override
  String get tavilyGetKeyStep => '1. 取得 Tavily API Key';

  @override
  String get tavilyGetKeyStepHint => '在瀏覽器登入 Tavily 控制台，複製你的 API Key。';

  @override
  String get tavilyConnectStep => '2. 貼上金鑰並連線';

  @override
  String get tavilyConnectStepHint => '將 API Key 貼到上方輸入欄，再點選「驗證並連線」。';

  @override
  String get extOfficialVerify => '驗證並連線';

  @override
  String get extOfficialQuota => '已達服務的請求上限或用量額度，請稍後再試。';

  @override
  String get extOfficialUpdateKey => '更新 API Key';

  @override
  String get extOfficialEnableTvmaze => '啟用 TVmaze';

  @override
  String get extOfficialEnableAnilist => '啟用 AniList';

  @override
  String get extOfficialSearchTvmaze => '查詢 TVmaze';

  @override
  String get extOfficialSearchAnilist => '查詢 AniList';

  @override
  String get extOfficialSearchTavily => '搜尋 Tavily';

  @override
  String get extPresets => '預置能力';

  @override
  String get extPresetHint => '點一下即可新增，無需填寫位址和權杖';

  @override
  String get extServiceAddress => '服務位址';

  @override
  String get extAccessToken => '存取權杖';

  @override
  String get extNameOptional => '名稱（選填）';

  @override
  String get extDetected => '偵測結果';

  @override
  String get extTools => '工具';

  @override
  String get extConnect => '連線並偵測';

  @override
  String get scanStatusPending => '待掃描';

  @override
  String get scanStatusScanning => '掃描中';

  @override
  String get scanStatusDone => '掃描完成';

  @override
  String get scanStatusFailed => '掃描失敗';

  @override
  String get scanStatusInterrupted => '掃描中斷';

  @override
  String get scanRescanHint => '請重新掃描';

  @override
  String get libraryDbTooNew => '媒體庫版本較新，請更新 App';

  @override
  String get errConfigUnknownFields => '設定包含未知欄位，原始設定必須保留。';

  @override
  String get errRemoteKinds => '遠端存取支援 Jellyfin、Emby、Plex、SMB、WebDAV 和 SFTP。';

  @override
  String get errRemoteProtocolMismatch => '遠端服務協定不相符；SMB 目前僅支援遠端模式。';

  @override
  String get errConfigVersionNoOverwrite => '設定版本不相容，無法覆寫儲存。';

  @override
  String get errAddressRequired => '請填寫位址。';

  @override
  String get errTimeoutConcurrency => '請求逾時須為 1–120 秒，並行數須為 1–8。';

  @override
  String get errScopeCount => '至少設定一個存取範圍，範圍和排除項最多各 100 條。';

  @override
  String get errScopeRelative => '存取範圍和排除項須為根目錄內的相對路徑，不允許 .. 或絕對路徑。';

  @override
  String get errBrowseModeUnsupported => '此外掛不支援該瀏覽方式。';

  @override
  String get errNoSearchIndex => '此外掛尚未提供搜尋或背景索引能力。';

  @override
  String get errLibraryNoDirPolicy => '媒體庫來源暫不支援資料夾策略。';

  @override
  String get errChooseLocalFolder => '請選擇本機資料夾。';

  @override
  String get errAddressRelativeSegments => '位址不能包含相對路徑片段。';

  @override
  String get errInvalidServerAddress => '請輸入有效的伺服器位址，憑證請填在獨立欄位。';

  @override
  String get errSmbAddressFormat => 'SMB 使用標準 445 連接埠：smb://主機/共用名稱/選用目錄。';

  @override
  String errUserIdRequired(String kind) {
    return '請填寫 $kind 使用者 ID。';
  }

  @override
  String get errSftpUsernameRequired => '請填寫 SFTP 使用者名稱。';

  @override
  String get errServerAddressRequired => '請填寫伺服器位址。';

  @override
  String get errInvalidHost => '請輸入有效的 IP、主機名稱或伺服器位址。';

  @override
  String get errPortRange => '連接埠須為 1–65535。';

  @override
  String get errSmbPort =>
      '目前僅支援 SMB 標準 445 連接埠，請使用不帶自訂連接埠的位址，例如 192.168.1.10 或 smb://192.168.1.10/Movies。';

  @override
  String get errPathDots => '路徑不能包含 . 或 ..。';

  @override
  String get errSignInFailed => '登入失敗，請檢查帳號和密碼或重新授權。';

  @override
  String get errAddressRedirected => '此位址會重新導向，請填寫伺服器的實際入口。';

  @override
  String get errCannotConnectService => '無法連線至服務，請檢查位址和網路。';

  @override
  String get errConnectTimeout => '連線逾時，請重試。';

  @override
  String errKindUsernameRequired(String kind) {
    return '請填寫 $kind 使用者名稱。';
  }

  @override
  String get errNoValidSignIn => '伺服器未傳回有效的登入結果。';

  @override
  String get errPlexSessionExpired => '登入已過期，請重新登入 Plex。';

  @override
  String get errPlexServerUnreachable => '無法連線至這台 Plex 伺服器，請確認伺服器在線上。';

  @override
  String errDlnaHttp(int status) {
    return 'DLNA 裝置請求失敗（HTTP $status）。';
  }

  @override
  String get errDlnaForeignHost => 'DLNA 裝置傳回了其他主機的位址。';

  @override
  String get errDlnaNotMediaServer => '該裝置不是媒體伺服器（沒有內容目錄服務）。';

  @override
  String get errChooseFolder => '請選擇資料夾。';

  @override
  String get untitled => '未命名';

  @override
  String get errChooseVideoOrAudio => '請選擇影片或音訊。';

  @override
  String get errNoPlayableAddress => '此項目沒有可播放的位址。';

  @override
  String get plexPartMedia => '媒體';

  @override
  String get errPathOutsideRoot => '路徑超出設定的根目錄。';

  @override
  String get errOutsideScope => '此連線沒有權限存取這個資料夾。';

  @override
  String get errAttachmentTooLarge => '附件過大';

  @override
  String errServiceAccessDenied(String service, int status) {
    return '$service 拒絕存取（HTTP $status），請檢查使用者名稱和密碼。';
  }

  @override
  String get errFileNotFound => '檔案或資料夾不存在。';

  @override
  String errServiceRequestFailed(String service, int status) {
    return '$service 請求失敗（HTTP $status）。';
  }

  @override
  String get errFtpRefused => 'FTP 伺服器拒絕連線。';

  @override
  String get errFtpLogin => 'FTP 登入失敗，請檢查使用者名稱和密碼。';

  @override
  String get errFtpNoBinary => 'FTP 伺服器不支援二進位傳輸。';

  @override
  String get errPathChars => '路徑包含不支援的字元。';

  @override
  String get errFtpNoPassive => 'FTP 伺服器不支援被動模式。';

  @override
  String get errFolderNotFoundOrDenied => '資料夾不存在或無權存取。';

  @override
  String get errFtpList => 'FTP 無法列出資料夾。';

  @override
  String get errFtpNoResume => 'FTP 伺服器不支援續傳，無法拖曳進度。';

  @override
  String get errFtpRead => '無法讀取該 FTP 檔案。';

  @override
  String get errFtpNoSize => 'FTP 伺服器未傳回檔案大小，無法播放。';

  @override
  String get errSftpLogin => 'SFTP 登入失敗，請檢查使用者名稱和密碼。';

  @override
  String get errSftpDisabled => '伺服器未啟用 SFTP。';

  @override
  String get errPathDenied => '沒有權限存取該路徑。';

  @override
  String get errSftpRequest => 'SFTP 請求失敗。';

  @override
  String get errSftpConnect => 'SFTP 連線失敗。';

  @override
  String get errSftpPlay => '無法播放該 SFTP 檔案。';

  @override
  String get errChooseFile => '請選擇檔案。';

  @override
  String get errConnectionClosed => '連線已關閉。';

  @override
  String get errUnsafeResourceUrl => '媒體服務傳回了不安全的資源位址。';

  @override
  String errMediaServerHttp(int status) {
    return '媒體服務請求失敗（HTTP $status），請檢查位址和憑證。';
  }

  @override
  String get errServerArtworkUnavailable => '伺服器圖片無法使用';

  @override
  String get errImageTooLarge => '圖片過大';

  @override
  String get errNoPlayableVersion => '此媒體沒有可播放版本。';

  @override
  String get errReselectVersion => '請返回媒體庫重新選擇一個版本。';

  @override
  String get errServerIdentityMismatch => '伺服器項目身分不相符';

  @override
  String plexPartLabel(int index, String container) {
    return '檔案 $index · $container';
  }

  @override
  String get errNoPlayableFile => '此媒體沒有可播放檔案。';

  @override
  String get errMultiPartUnsupported => '該媒體包含多個版本或分段，暫不支援直接播放。';

  @override
  String get errMetadataNotThisServer => '中繼資料查詢不屬於此伺服器實例';

  @override
  String get errArtworkNotThisServer => '圖片不屬於此伺服器實例';

  @override
  String get srcFieldFolder => '資料夾';

  @override
  String get srcFieldWorkgroup => '工作群組（選填）';

  @override
  String get srcFieldRegion => '區域（選填）';

  @override
  String srcFieldRequired(String field) {
    return '請填寫$field。';
  }

  @override
  String get errResourceNotThisSource => '資源不屬於此媒體來源。';

  @override
  String get errOutsideAuthorizedFolder => '檔案超出已授權資料夾。';

  @override
  String get errOutsideSmbShare => '路徑超出設定的 SMB 共用。';

  @override
  String get errSmbListShares => '無法讀取共用清單，請在「進階」中填寫共用資料夾路徑後重試。';

  @override
  String get errSmbPlay => '無法播放該 SMB 檔案。';

  @override
  String get errAttachmentNotFound => '附件不存在';

  @override
  String get errInvalidFileName => '檔案名稱無效。';

  @override
  String get errUnknownWriteShare => '無法確定要寫入的共用。';

  @override
  String get errOpenPlayXFolderBlocked => '共用中已有同名檔案，無法建立 OpenPlayX 資料夾。';

  @override
  String get errTooManySameName => '同名檔案過多，請先整理 OpenPlayX 資料夾。';

  @override
  String get errTempNameConflict => '暫存檔名衝突，請重試。';

  @override
  String get errUploadIncomplete => '上傳不完整，已捨棄暫存檔。';

  @override
  String get errSmbWrite => '寫入 SMB 失敗，請確認帳號對該共用有寫入權限。';

  @override
  String get errAttachmentTypeOrLimit => '不支援的附件類型或讀取上限';

  @override
  String get errSourceMissing => '媒體來源不存在或設定不相容。';

  @override
  String get errSourceKindChange => '編輯時不能變更來源類型。';

  @override
  String get errTokenRequired => '請填寫存取權杖。';

  @override
  String get srcStatusDisabled => '已停用';

  @override
  String get srcStatusReady => '已就緒';

  @override
  String get srcStatusFailed => '連線失敗';

  @override
  String get srcStatusInitialized => '等待測試連線';

  @override
  String get srcStatusSaved => '已儲存 · 尚未驗證';

  @override
  String get errArtworkCacheLimit => '不支援的圖片快取上限。';

  @override
  String get errExtensions => '副檔名只能包含字母、數字、- 和 +，最多 256 個。';

  @override
  String get errSourceDisabled => '媒體來源已停用，設定仍保留。';

  @override
  String get errPluginDisabled => '此外掛已停用，實例設定仍保留。';

  @override
  String get errTokenExpired => '權杖已到期，請更新憑證。';

  @override
  String get errReselectLocalFolder => '請重新選擇本機資料夾以恢復授權。';

  @override
  String get errCredentialsUnavailable => '憑證無法使用，請重新登入或更新憑證。';

  @override
  String get errInstanceChanged => '實例設定已變更，請重試。';

  @override
  String get errRequestTimedOut => '請求已逾時。';

  @override
  String get errSourceUnreachable => '無法存取媒體來源，請檢查位址、權限和憑證。';

  @override
  String get errSourceBusy => '媒體來源忙碌或請求過多，請稍後重試。';

  @override
  String get errCloudQuota => '已達到雲端硬碟的下載或存取額度，請過幾小時或明天再試。';

  @override
  String get errInvalidPaging => '無效的分頁參數。';

  @override
  String get errInvalidSearchPaging => '無效的搜尋或分頁';

  @override
  String get errSearchUnsupported => '此來源不支援搜尋';

  @override
  String get errMetadataUnsupported => '此來源不支援影視資訊查詢';

  @override
  String get errAttachmentsUnsupported => '此來源不支援附件讀取';

  @override
  String get errWriteUnsupported => '此來源不支援寫入。';

  @override
  String get errWriteTimeout => '寫入逾時，伺服器上可能殘留以 .openplayx- 開頭的暫存檔。';

  @override
  String get errSourceProxyMissing => '目前空間中沒有此遠端服務，請檢查服務狀態並在「設定 → 遠端存取」重新整理。';

  @override
  String get errReloadBeforeTest => '請重新載入設定後再測試。';

  @override
  String get errTestTimeout => '連線測試逾時。';

  @override
  String get errTestFailed => '連線測試失敗，請檢查位址、權限和憑證。';

  @override
  String get errManualScanDisabled => '此來源未啟用手動檔案掃描。';

  @override
  String get errScanLimit => '掃描上限須為 1–5000。';

  @override
  String get errScanPageLimit => '掃描達到 1000 次目錄分頁上限，請縮小存取範圍。';

  @override
  String get errScanConfigChanged => '掃描時媒體來源設定有變動，請重新掃描。';

  @override
  String get errTooManyQueued => '此來源排隊請求過多，請稍後重試。';

  @override
  String get credNotRequired => '無需帳號憑證';

  @override
  String get credMissing => '缺少憑證';

  @override
  String get credConfigured => '憑證已儲存 · 尚未驗證';

  @override
  String get credExpiring => '權杖將在 7 天內到期';

  @override
  String get credExpired => '權杖已到期';

  @override
  String get credRejected => '驗證失敗 · 請更新憑證';

  @override
  String get credVerified => '連線已驗證';

  @override
  String get errConfigDbTooNew => '本機設定資料庫版本較新，請更新 App。';

  @override
  String get errConfigVersionKept => '設定版本不相容，原資料已保留。';

  @override
  String get errInstanceMetaMismatch => '實例設定與中繼資料不一致。';

  @override
  String get errInstanceQuarantined => '實例設定不相容或損毀，已隔離並保留原資料。';

  @override
  String get errInstanceNoOverwrite => '無法覆寫版本不相容的實例設定。';

  @override
  String get errConfigChangedElsewhereEdit => '設定已被其他視窗修改，請重新載入後編輯。';

  @override
  String get errConfigChangedDelete => '設定已更新，請重新載入後刪除。';

  @override
  String get errDefaultInstanceChanged => '預設來源設定已更新，請重新載入。';

  @override
  String get errSettingsChangedElsewhere => '設定已被其他視窗修改，請重新載入。';

  @override
  String get pickerVideoAudio => '影片和音訊';

  @override
  String get pickerAllFiles => '所有檔案';

  @override
  String get errSeriesIdentityConflict => '影集或季的身分存在衝突';

  @override
  String get errInfoChangedReload => '資訊已變更，請重新載入後操作';

  @override
  String get errWorkIdConflict => '作品 ID 衝突，需要人工確認';

  @override
  String get errInvalidFieldValue => '欄位值無效';

  @override
  String get errPosterNotThisWork => '海報不屬於目前作品';

  @override
  String get errRemoteConfigVersion => '遠端存取設定版本不相容或包含未知欄位。';

  @override
  String get errRemoteOutboundCredential => '請同時提供 outbound 設定和對應的憑證。';

  @override
  String get errRemoteUuidPlacement => 'UUID 只能儲存在 credential 中。';

  @override
  String get errRemoteCredentialInvalid => '遠端憑證無效。';

  @override
  String get errRemoteProxiesInvalid =>
      'proxies 的 name 不能為空或重複，remotePort 須為有效連接埠。';

  @override
  String get errRemotePolicyUnsupported => '遠端連線策略超出支援範圍。';

  @override
  String get errRemoteLanNeedsHttps => '區域網路自動存取需要 HTTPS 端點和配對確認的憑證 SHA-256。';

  @override
  String get errRemoteUnknownField => '未知的遠端存取欄位。';

  @override
  String get errRemoteChooseProxy => '請選擇遠端存取使用的 proxy。';

  @override
  String get errRemoteEndpoint => '遠端存取需要有效的 HTTP(S) 或 SMB 服務端點。';

  @override
  String get errRemoteProxyRef => '請檢查代理名稱、remotePort 和憑證參照。';

  @override
  String get errRemoteProxyHost => '代理主機或設定長度無效。';

  @override
  String get errRemoteTlsName => '代理 TLS 伺服器名稱無效。';

  @override
  String get errRemoteNeedsVless => '配對需要開啟憑證驗證的 VLESS TLS/REALITY 出站。';

  @override
  String get errRemoteCaPrivateKey => 'CA 設定不能包含私密金鑰。';

  @override
  String get errRemoteRealityPublic => 'REALITY 用戶端只儲存公開參數。';

  @override
  String get errRemoteAuthHeader => '傳輸認證標頭不能寫入公開線路設定。';

  @override
  String get errRemoteTlsField => '不支援的 TLS 設定欄位。';

  @override
  String get errRemoteConfigTooLarge => '設定過大。';

  @override
  String get errRemoteInvalidJson => 'JSON 格式無效。請貼上 Relay 匯出的完整 App 設定。';

  @override
  String get errRemoteAppConfigShape =>
      'App 設定須為只含「outbound」（物件）和「proxies」（陣列）的 JSON 物件。';

  @override
  String get errRemoteProxyShape =>
      'proxies 每項須只含「name」（字串）和「remotePort」（連接埠）。';

  @override
  String get errRemoteProxiesEmpty => 'proxies 不能為空，name 不能重複。';

  @override
  String get errRemoteOutsideEndpoint => '請求超出已授權的服務端點。';

  @override
  String get errRemoteRedirectElsewhere =>
      '遠端存取時無法播放此檔案：伺服器把它轉到了其他網站。請連接家中網路後播放。';

  @override
  String get errRemoteCertMismatch => '服務憑證與已配對身分不相符。';

  @override
  String get errRemoteOutsidePaired => '連線超出已配對服務。';

  @override
  String get errRemoteLanUnreachable => '區域網路服務無法連線或身分驗證失敗。';

  @override
  String get errRemoteCellularBlocked => '目前設定禁止行動網路遠端存取，或無法確認目前網路。';

  @override
  String get errRemoteCellularUnknown => '無法確認行動網路狀態，已阻止遠端連線。';

  @override
  String get errRemoteNoCore => '此版本缺少遠端連線核心，請安裝包含 sing-box 的版本。';

  @override
  String get errRemoteNativeConfigTooLarge => '遠端連線設定過大。';

  @override
  String get errRemoteCoreStart => '遠端核心啟動失敗，請檢查線路設定。';

  @override
  String get rtDisabled => '已停用';

  @override
  String get rtUnchecked => '未偵測';

  @override
  String get rtStarting => '啟動中';

  @override
  String get rtBlocked => '需處理';

  @override
  String get rtError => '出錯';

  @override
  String get rtDraining => '收尾中';

  @override
  String get healthLastOk => '上次連線成功';

  @override
  String get healthLocal => '本機';

  @override
  String get plgDraining => '已阻止新呼叫，正在等待播放或任務結束';

  @override
  String plgDependencyBlocked(String name) {
    return '相依的「$name」已停用或無法使用';
  }

  @override
  String get plgNoInstanceAdded => '尚未新增連線';

  @override
  String get plgAllInstancesDisabled => '所有連線均已停用';

  @override
  String get plgInstanceFailing => '有連線失敗';

  @override
  String get plgSomeInstancesBlocked => '部分連線需處理';

  @override
  String get plgNfoInstance => '鄰近檔案規則';

  @override
  String get plgNoTmdb => '此版本未包含 TMDB 設定';

  @override
  String get plgTmdbInstance => 'TMDB 設定';

  @override
  String get plgTmdbNoToken => '未設定存取權杖';

  @override
  String get plgNoFfmpeg => '目前平台或版本未包含 FFmpeg 媒體處理';

  @override
  String get plgFfmpegInstance => '裝置內處理';

  @override
  String get plgModelNotConfigured => '未設定模型或金鑰';

  @override
  String get plgNoSources => '此版本未包含媒體來源';

  @override
  String get plgNoAsr => '此版本未包含語音辨識';

  @override
  String plgModelDetail(String model) {
    return '模型 $model';
  }

  @override
  String get plgLocalAsrUnavailable => '本機辨識引擎無法使用';

  @override
  String get errTmdbTokenRequired => '請設定 TMDB 讀取存取權杖';

  @override
  String get errQueryCancelled => '查詢已取消';

  @override
  String get errTmdbResponseTooLarge => 'TMDB 回應過大';

  @override
  String get errTmdbAuth => 'TMDB 驗證失敗，請更新權杖';

  @override
  String get errTmdbNotFound => 'TMDB 項目不存在';

  @override
  String get errTmdbRateLimited => 'TMDB 請求過多，請稍後再試。';

  @override
  String get errTmdbUnavailable => 'TMDB 暫時無法使用';

  @override
  String get errTmdbRequestFailed => 'TMDB 請求失敗';

  @override
  String get errTmdbInvalidResponse => 'TMDB 回應格式無效';

  @override
  String get errTmdbUnreachable => '無法連線至 TMDB，請檢查網路';

  @override
  String get errTmdbNoAttachments => 'TMDB 不讀取來源附件';

  @override
  String get errTmdbInvalidIds => 'TMDB ID 或季集編號無效';

  @override
  String get errIdentifySeriesFirst => '請先辨識影集，再選擇季集';

  @override
  String get errTmdbRefRequired => '詳細資訊需要 TMDB 參照';

  @override
  String get errTmdbInvalidIdentity => 'TMDB 項目身分或標題無效';

  @override
  String get errBangumiResponseTooLarge => 'Bangumi 回應過大';

  @override
  String get errBangumiAuth => 'Bangumi 存取受限';

  @override
  String get errBangumiNotFound => 'Bangumi 項目不存在';

  @override
  String get errBangumiRateLimited => 'Bangumi 請求過多，請稍後重試。';

  @override
  String get errBangumiUnavailable => 'Bangumi 暫時無法使用';

  @override
  String get errBangumiRequestFailed => 'Bangumi 請求失敗';

  @override
  String get errBangumiInvalidResponse => 'Bangumi 回應格式無效';

  @override
  String get errBangumiUnreachable => '無法連線至 Bangumi，請檢查網路';

  @override
  String get errBangumiNoAttachments => 'Bangumi 不讀取來源附件';

  @override
  String get errBangumiInvalidIds => 'Bangumi ID 或季集編號無效';

  @override
  String get errBangumiRefRequired => '詳情需要 Bangumi 參照';

  @override
  String get errBangumiInvalidIdentity => 'Bangumi 項目身分或標題無效';

  @override
  String get errNfoRefRequired => 'NFO 詳細資訊需要附件參照';

  @override
  String get errNfoParse => 'NFO 解析失敗';

  @override
  String get errNfoTooLarge => 'NFO 超過 1 MiB';

  @override
  String get errNfoDtd => 'NFO 不允許 DTD 或實體宣告';

  @override
  String get errNfoTooManyNodes => 'NFO 節點過多';

  @override
  String get errNfoTooDeep => 'NFO 巢狀過深';

  @override
  String get errNfoType => '不支援的 NFO 項目類型';

  @override
  String get errNfoFieldTooLong => 'NFO 欄位過長';

  @override
  String get errInvalidMetadataQuery => '無效的中繼資料查詢參數';

  @override
  String get errMetadataQueryUnsupported => '此中繼資料實例不支援該查詢';

  @override
  String get errMediaKindUnsupported => '不支援此媒體類型的影視資訊';

  @override
  String get errBackgroundIdentify => '背景辨識失敗';

  @override
  String get errQueryStale => '查詢已過期或已取消';

  @override
  String get errTmdbConfigChanged => 'TMDB 設定已變更';

  @override
  String get errRequeryCandidates => '請重新查詢候選';

  @override
  String get errChooseEpisodeFirst => '請先選擇具體季集';

  @override
  String get errCandidateNotThisQuery => '候選不屬於此查詢';

  @override
  String get errDetailIdentityMismatch => '詳細資訊身分不相符';

  @override
  String get errReloadCandidates => '請重新載入候選';

  @override
  String get errInvalidLocalCandidate => '無效的本機候選';

  @override
  String get errChooseSeriesFirst => '請先選擇影集';

  @override
  String get errConfirmMatchFirst => '請先確認比對';

  @override
  String get errCatalogTooLarge => '目錄過大，請縮小中繼資料範圍';

  @override
  String get errCursorStuck => '分頁游標未前進';

  @override
  String get errEpisodeSeasonMissing => '單集所屬季不存在';

  @override
  String get errSourceConfigChanged => '來源設定已變更';

  @override
  String get errInvalidYear => '年份無效';

  @override
  String get catSourceBrowse => '瀏覽目錄';

  @override
  String get catSourceBrowseDesc => '列出該來源的資料夾與檔案';

  @override
  String get catSourceResolve => '播放';

  @override
  String get catSourceResolveDesc => '把選中的資源交給播放器；嚴格綁定資源所屬實例';

  @override
  String get catSourceAttachments => '讀取附件';

  @override
  String get catSourceAttachmentsDesc => '讀取 NFO、外部字幕等小檔案（有大小上限）';

  @override
  String get catSearchMedia => '搜尋媒體';

  @override
  String get catSearchMediaDesc => '在伺服器端搜尋電影與影集';

  @override
  String get catMetadataLookup => '影視資訊';

  @override
  String get catMetadataLookupDesc => '讀取媒體伺服器整理好的影視資訊';

  @override
  String get catSourceWrite => '寫入新檔案';

  @override
  String get catSourceWriteDesc =>
      '把 App 擷取的片段和外部下載的檔案儲存到來源內的資料夾；不覆寫現有檔案，每次需確認';

  @override
  String get catSummaryLocal => '本機或已掛載的資料夾';

  @override
  String get catSummarySmb => 'Windows 共用、NAS 的 SMB 共用資料夾';

  @override
  String get catSummaryWebdav => 'WebDAV 雲端硬碟或 NAS 資料夾';

  @override
  String get catSummaryFtp => 'FTP 伺服器資料夾';

  @override
  String get catSummarySftp => '透過 SSH 存取的伺服器資料夾';

  @override
  String get catSummaryS3 => 'S3 相容物件儲存貯體';

  @override
  String get catSummaryPlex => 'Plex 媒體伺服器';

  @override
  String get catSummaryJellyfin => 'Jellyfin 媒體伺服器';

  @override
  String get catSummaryEmby => 'Emby 媒體伺服器';

  @override
  String get catSummaryDlna => '區域網路 DLNA 媒體伺服器';

  @override
  String get catDataLocal => '只讀取你授權的資料夾。';

  @override
  String get catDataRemote =>
      'App 從本機連線至你設定的伺服器；檔名和資料夾名稱會出現在 AI 對話中（僅當允許 AI 使用時）。';

  @override
  String get catNfoName => 'NFO 中繼資料';

  @override
  String get catNfoSummary => '讀取和影片存放在一起的 .nfo 檔案';

  @override
  String get catNfoToggle => '可在「已取得的影視資料」清除已匯入的資料。自動搜尋目前沒有獨立開關。';

  @override
  String get catNfoCap => '本機中繼資料';

  @override
  String get catNfoCapDesc => '用同一資料夾裡的 NFO 檔案比對影片資料';

  @override
  String get catTmdbSummary => '從 The Movie Database 查詢電影與影集資訊';

  @override
  String get catTmdbToggle => '移除存取權杖即可停用 TMDB。自動搜尋目前沒有獨立開關。';

  @override
  String get catTmdbData => '查詢時向 TMDB 傳送解析出的片名與年份，不傳送檔案內容。';

  @override
  String get catTmdbCap => '查詢中繼資料';

  @override
  String get catTmdbCapDesc => '搜尋、比對電影與影集資訊；寫入由 App 完成';

  @override
  String get catFfmpegName => 'FFmpeg 媒體處理';

  @override
  String get catFfmpegSummary => '截圖、探測、轉碼與音訊擷取';

  @override
  String get catFfmpegData => '在本機處理媒體，產物儲存在應用程式資料夾。';

  @override
  String get catProbe => '探測';

  @override
  String get catProbeDesc => '讀取長度、編碼與音軌';

  @override
  String get catTranscode => '轉碼';

  @override
  String get catTranscodeDesc => '依預設集轉碼為新檔案';

  @override
  String get dvHdr10LossWarning =>
      '此產物僅保留 HDR10 基礎層，已移除 Dolby Vision 中繼資料和增強層；FEL 的額外畫面資訊會遺失。';

  @override
  String get catDetectSkips => '辨識片頭片尾';

  @override
  String get catDetectSkipsDesc => '在本機比對同季音訊並修正跳過區間';

  @override
  String get skipIntro => '跳過片頭';

  @override
  String get skipOutro => '跳過片尾';

  @override
  String get skipAdjust => '調整跳過區間';

  @override
  String get skipStartHere => '起點設為目前位置';

  @override
  String get skipEndHere => '終點設為目前位置';

  @override
  String get skipDismiss => '本次播放隱藏';

  @override
  String get catExtractSubtitle => '擷取字幕';

  @override
  String get catExtractSubtitleDesc => '匯出內嵌文字或圖形字幕軌';

  @override
  String get catExtractAudio => '擷取音訊';

  @override
  String get catExtractAudioDesc => '匯出音軌用於辨識或儲存';

  @override
  String get catSnapshot => '截圖';

  @override
  String get catSnapshotDesc => '擷取指定時間的畫面';

  @override
  String get catAsrName => '語音辨識';

  @override
  String get catAsrSummary => '為影片產生原語言字幕與逐字稿';

  @override
  String get catAsrCapDesc => '產生原語言字幕／逐字稿；不包含翻譯';

  @override
  String get catLlmName => '對話模型';

  @override
  String get catLlmSummary => '為 AI 助理提供大型語言模型';

  @override
  String get catLlmToggle => '在「AI 對話與語音輸入」中設定或清除模型；不會產生可遞迴呼叫自身的推理工具。';

  @override
  String get catLlmData => '對話內容、頁面摘要與工具結果會傳送給所設定的模型服務，可能產生費用。';

  @override
  String get catLlmCap => '對話推理';

  @override
  String get catLlmCapDesc => '為 AI 助理產生回覆與工具呼叫';

  @override
  String get catCategorySource => '媒體來源';

  @override
  String get catCategoryMetadata => '中繼資料';

  @override
  String get catCategoryMediaProcessing => '媒體處理';

  @override
  String get catCategorySpeech => '字幕辨識';

  @override
  String get catLocationNetwork => '網路儲存';

  @override
  String get catLocationSelfHosted => '自架服務';

  @override
  String get catLocationCloudApi => '雲端 API';

  @override
  String get webSearchPresetName => '網路搜尋';

  @override
  String get webSearchCloudHint =>
      '使用 OpenPlayX 提供的網路搜尋，無需填寫 API Key，用量受平台額度限制。';

  @override
  String get errAssistantConfig =>
      '請填寫有效的 HTTPS API 基礎位址（本機服務可用 http，例如 http://localhost:11434/v1）、模型和輸出上限（128–16384）';

  @override
  String get errExtRootAddress => '請輸入服務根位址，例如 https://bt.example.com';

  @override
  String get errExtHttpsRequired => '公開網路位址必須使用 HTTPS；HTTP 僅允許區域網路或本機位址';

  @override
  String get errExtTokenRequired => '請填寫存取權杖';

  @override
  String get errExtTimeout => '連線逾時';

  @override
  String get errExtUnreachable => '無法連線到這個位址';

  @override
  String get errExtConnectorKeyMissing =>
      '本機沒有存取權杖。請在這裡填寫，或允許此 Connector 同步密碼。';

  @override
  String get errExtTls => 'TLS 憑證驗證失敗';

  @override
  String get errExtTooLarge => '服務傳回的資料過大';

  @override
  String errExtRejected(String reason) {
    return '服務拒絕了請求：$reason';
  }

  @override
  String errExtError(String code) {
    return '服務傳回錯誤（$code）';
  }

  @override
  String get errExtTokenInvalid => '存取權杖無效';

  @override
  String get errExtNoMcp => '這個位址沒有提供 MCP 入口';

  @override
  String get errArtworkCancelled => '圖片載入已取消';

  @override
  String get errArtworkQuota => '圖片快取額度不足';

  @override
  String get errArtworkUnauthorized => '圖片位址未經授權';

  @override
  String get errArtworkTypeSize => '圖片類型或大小無效';

  @override
  String get errArtworkEmptyOrLarge => '圖片為空或過大';

  @override
  String get errArtworkContentType => '不支援的圖片內容類型';

  @override
  String get errArtworkDecodeSize => '圖片解碼尺寸過大';

  @override
  String get errArtworkWait => '請等待圖片載入完成';

  @override
  String get errLibraryClosing => '媒體庫正在關閉';

  @override
  String get errNameRequired => '請輸入名稱';

  @override
  String get errSeasonCycle => '來源傳回了循環季集關係';

  @override
  String get errInvalidPagingShort => '無效分頁';

  @override
  String get errTitleRequired => '請輸入標題';

  @override
  String get errScanRunning => '正在掃描。';

  @override
  String get errFileSourceMissing => '檔案來源不存在';

  @override
  String get errFileSourceDisabled => '檔案來源已停用';

  @override
  String get errSourceScanDisabled => '來源未啟用掃描';

  @override
  String get errScanTooLarge => '掃描範圍過大，請縮小範圍';

  @override
  String get errScanBindingChanged => '連線或檔案來源有變動，請重新掃描。';

  @override
  String get errSourceIdentityMismatch => '來源身分不相符';

  @override
  String get errSourceCursorStuck => '來源分頁游標未前進';

  @override
  String get errScanIncomplete => '掃描未完成，請檢查來源後重試';

  @override
  String get aiToolContextGet => '讀取目前頁面';

  @override
  String get aiToolSourceList => '列出媒體來源';

  @override
  String get aiToolSourceBrowse => '瀏覽資料夾';

  @override
  String get aiToolLibraryQuery => '查詢媒體庫';

  @override
  String get aiToolMediaGet => '檢視媒體詳細資訊';

  @override
  String get aiToolNfoRead => '讀取 NFO 中繼資料';

  @override
  String get aiToolSearchMedia => '搜尋媒體';

  @override
  String get aiToolProgressQuery => '檢視觀看進度';

  @override
  String get aiToolPlaybackGet => '讀取播放狀態';

  @override
  String get aiToolPlaybackOpen => '開啟播放';

  @override
  String get aiToolPlaybackPause => '暫停';

  @override
  String get aiToolPlaybackResume => '繼續播放';

  @override
  String get aiToolPlaybackStop => '停止播放';

  @override
  String get aiToolPlaybackSeek => '跳轉';

  @override
  String get aiToolPlaybackSetSpeed => '設定倍速';

  @override
  String get aiToolPlaybackSetVolume => '設定音量';

  @override
  String get aiToolPlaybackSetSubtitle => '設定字幕';

  @override
  String get aiToolMediaProcessingCapabilities => '查詢媒體處理能力';

  @override
  String get aiToolMediaProbe => '分析媒體';

  @override
  String get aiToolMediaTranscode => '轉碼 / 擷取片段';

  @override
  String get aiToolMediaExtractAudio => '擷取音訊';

  @override
  String get aiToolMediaSnapshot => '截圖';

  @override
  String get aiToolMediaSaveToSource => '存回媒體來源';

  @override
  String get aiToolTaskGet => '查詢處理任務';

  @override
  String get aiToolTaskList => '列出處理任務';

  @override
  String get aiToolTaskCancel => '取消處理任務';

  @override
  String get aiToolTaskRetry => '重試處理任務';

  @override
  String get aiToolSpeechRecognitionStatus => '查詢語音辨識狀態';

  @override
  String get aiToolSubtitleGenerate => '辨識字幕';

  @override
  String get aiToolTranscriptGenerate => '產生逐字稿';

  @override
  String get aiToolSubtitleTaskGet => '查詢字幕任務';

  @override
  String get aiToolSubtitleTaskCancel => '取消字幕任務';

  @override
  String get aiToolSubtitleSave => '儲存字幕';

  @override
  String get aiToolPluginStatus => '檢視外掛狀態';

  @override
  String get aiToolMcpTavilyWebSearch => '網路搜尋';

  @override
  String get aiToolWebFetch => '讀取網頁';

  @override
  String get aiArgQuery => '關鍵字';

  @override
  String get aiArgUrl => '網址';

  @override
  String get aiArgRange => '範圍';

  @override
  String get aiArgEnd => '結尾';

  @override
  String get aiArgWholeMedia => '整部';

  @override
  String get aiArgTime => '時間';

  @override
  String get aiArgPosition => '位置';

  @override
  String get aiArgPreset => '預設集';

  @override
  String get aiArgLanguage => '語言';

  @override
  String get aiArgFormat => '格式';

  @override
  String get aiArgSpeed => '倍速';

  @override
  String get aiArgVolume => '音量';

  @override
  String get aiArgSwitch => '開關';

  @override
  String get aiArgOff => '關閉';

  @override
  String get aiArgWait => '等待';

  @override
  String get aiToolInput => '輸入';

  @override
  String get aiToolOutput => '輸出';

  @override
  String get aiActivityThinking => '正在思考';

  @override
  String get aiActivityAnswering => '正在回覆';

  @override
  String get aiActivityRunningDefault => '執行中';

  @override
  String get aiReasoningStreaming => '思考中…';

  @override
  String get aiReasoningDone => '已思考';

  @override
  String get aiReasoningUnderSecond => '思考了不到 1 秒';

  @override
  String get aiStillRunning => '任務仍在背景執行。';

  @override
  String get aiStatusQueued => '排隊中';

  @override
  String get aiStatusPreparing => '準備中';

  @override
  String get aiStatusRunning => '處理中';

  @override
  String get aiStatusCancelling => '取消中';

  @override
  String get aiStatusSucceeded => '已完成';

  @override
  String get aiStatusFailed => '失敗';

  @override
  String get aiStatusCancelled => '已取消';

  @override
  String get aiStatusInterrupted => '已中斷';

  @override
  String get aiStageExtracting => '擷取音訊';

  @override
  String get aiStageUploading => '上傳';

  @override
  String get aiStageQueued => '排隊';

  @override
  String get aiStageTranscribing => '辨識';

  @override
  String get aiStageFormatting => '整理字幕';

  @override
  String aiArgWaitValue(String seconds) {
    return '最多等 $seconds 秒';
  }

  @override
  String aiStepPreparing(String name) {
    return '準備呼叫 $name…';
  }

  @override
  String aiStepRunning(String name) {
    return '正在執行 $name…';
  }

  @override
  String aiStepWaiting(String name) {
    return '允許執行 $name？';
  }

  @override
  String aiStepFailed(String name) {
    return '$name 失敗';
  }

  @override
  String aiStepCancelled(String name) {
    return '已取消 $name';
  }

  @override
  String aiShowAll(int count) {
    return '顯示全部（$count 個字元）';
  }

  @override
  String aiActivityPreparingTool(String name) {
    return '準備呼叫：$name';
  }

  @override
  String aiActivityTool(String name) {
    return '正在執行：$name';
  }

  @override
  String aiActivityConfirm(String name) {
    return '等待你確認：$name';
  }

  @override
  String aiStepNumber(int step) {
    return '第 $step 步';
  }

  @override
  String aiReasoningSeconds(int seconds) {
    return '思考了 $seconds 秒';
  }

  @override
  String aiReasoningMinutes(int minutes) {
    return '思考了 $minutes 分鐘';
  }

  @override
  String get cloudJianguoyun => '堅果雲';

  @override
  String get cloud123 => '123 雲端硬碟';

  @override
  String get cloudJianguoyunHelp => '使用帳號和第三方應用程式密碼，可調整預設 WebDAV 資料夾。';

  @override
  String get cloud123Help => '先確認 123 帳號具備 WebDAV 權益，填寫官方後台提供的位址和憑證；可用性取決於方案。';

  @override
  String get cloudPreset => 'WebDAV 預設集';

  @override
  String get cloudCustom => '自訂 WebDAV';

  @override
  String get catSummaryCloudDrive => '瀏覽和播放雲端硬碟檔案。';

  @override
  String get cloudSignIn => '使用瀏覽器登入';

  @override
  String get cloudSignInHelp =>
      '僅讀取檔案，請在下方選擇根目錄。若要完全中斷與 OneDrive 的連線，還需到 Microsoft 帳號權限頁面移除此應用程式。';

  @override
  String get cloudNotConfigured => '此版本尚未設定雲端硬碟登入，需由發行者設定 OAuth 應用程式。';

  @override
  String get cloudSignInFailed => '雲端硬碟授權失敗，請重試。';

  @override
  String get cloudUnsupportedOnTv =>
      '這台電視不支援登入此雲端硬碟。請在手機或電腦上使用，或在電視上改用 WebDAV、SMB 來源。';

  @override
  String get cloudNoBrowser =>
      '這台裝置沒有可用的瀏覽器，無法登入雲端硬碟。請安裝瀏覽器後重試，或改用 WebDAV、SMB 來源。';

  @override
  String cloudDeviceCodeHint(String url) {
    return '用手機掃描 QR 碼或開啟 $url，輸入以下代碼並登入。';
  }

  @override
  String get cloudCallbackInvalid => '無法驗證授權回呼。';

  @override
  String get cloudBrowserDone => '已收到登入結果，可以關閉此頁面並返回 OpenPlayX。';

  @override
  String get cloudSignInTimedOut => '登入逾時，請重試。';

  @override
  String get cloudPortInUse => '登入所需的連接埠被其他程式佔用，請關閉該程式後重試。';

  @override
  String get cloudRoot => '已選根目錄';

  @override
  String get cloudRootHelp => '開啟資料夾即可將其選為根目錄，僅瀏覽和掃描此資料夾下的檔案。';

  @override
  String get cloudReauthorize => '授權已過期或撤銷，請重新登入。';

  @override
  String get cloudPersonalOnly => '目前僅支援個人 OneDrive 帳號。';

  @override
  String get cloudDisconnect => '中斷帳號連線';

  @override
  String get cloudDisconnectHelp =>
      '移除這個來源及其影視庫記錄，並清除本機的登入狀態；正在播放的內容會停止，雲端硬碟裡的檔案不受影響。還需在 Microsoft 或 Dropbox 帳號權限頁面移除此應用程式，以解除平台授權。';

  @override
  String get plSwitchToLandscape => '切換到橫向';

  @override
  String get plSwitchToPortrait => '切換到直向';

  @override
  String get followSystemOrientation => '螢幕方向跟隨系統';

  @override
  String get aiUsePlatform => '使用平台預設服務';

  @override
  String get aiUsePlatformHint => '無需填寫 API 網址、模型或金鑰。';

  @override
  String get aiPlatformService => '平台服務';

  @override
  String get aiPlatformPrivacy =>
      '對話內容與工具相關內容將傳送至 OpenPlayX 雲端，無需自行設定金鑰，使用量受平台配額與速率限制約束。';

  @override
  String get aiCustomService => '使用自己的 AI 服務';

  @override
  String get aiCustomServiceHint =>
      '對話內容與工具相關內容會直接傳送至你設定的 API 網址，費用與配額依所選服務商而定（本機模型僅佔用本機資源），金鑰僅存於本機。';

  @override
  String get detailVideoFile => '影片檔案';

  @override
  String get detailNoCatalogInfo => '尚無影視資料，可直接播放影片。';

  @override
  String get detailPlaybackProgress => '播放進度';

  @override
  String get detailFiles => '影片檔案';

  @override
  String get voiceSettings => '語音轉錄';

  @override
  String get voiceSettingsHint => '停止錄音後上傳：點停止可編輯文字，點傳送則直接傳送。';

  @override
  String get voiceSettingsError => '請在設定中檢查轉錄位址、模型和 API Key，金鑰須成功儲存至本機安全儲存空間。';

  @override
  String get voiceStart => '開始語音輸入';

  @override
  String get voiceStop => '停止並轉錄';

  @override
  String get voiceSend => '轉錄並傳送';

  @override
  String get voiceRecording => '正在錄音…點擊停止進行轉錄，或取消以捨棄錄音。';

  @override
  String get voiceTranscribing => '正在轉錄…';

  @override
  String get voicePreparing => '正在準備麥克風…';

  @override
  String get voiceUnsupported => '目前平台或裝置不支援語音輸入。';

  @override
  String get voiceRecorderMissing =>
      '語音輸入需要 parecord 指令，請安裝 pulseaudio-utils 套件後重試。';

  @override
  String get voicePermission => '麥克風權限遭拒，請在系統設定中允許存取麥克風後重試。';

  @override
  String get voiceEmpty => '未辨識到語音，請重試。';

  @override
  String get voiceTooLarge => '錄音過大，請縮短錄音後重試。';

  @override
  String get voiceRecordingError => '錄音失敗，請檢查麥克風後重試。';

  @override
  String get voiceTranscriptionError => '轉錄失敗，請檢查網路和語音轉錄設定後重試。';

  @override
  String get sourceCategoryMediaServer => '媒體伺服器';

  @override
  String get sourceCategoryCloud => '雲端儲存';

  @override
  String get sourceCategoryLocal => '本機儲存';

  @override
  String get sourcePickerHelp => '選擇來源和媒體資料夾。掃描僅建立索引、不會下載原檔案，找到的影片會陸續出現在首頁。';

  @override
  String get sourceChooseMediaFolder => '選擇媒體資料夾';

  @override
  String get sourceAddFolderToLibrary => '將資料夾加入媒體庫';

  @override
  String get sourceConnect => '連線';

  @override
  String get homeAddSourceHelp => '新增媒體來源，影片會陸續出現在這裡。';

  @override
  String get addVideo => '新增影片';

  @override
  String get addAndShowHome => '新增並顯示於首頁';

  @override
  String get homeScanScope => '影片資料夾或媒體庫';

  @override
  String get homeScanScopeHelp => '這裡和子資料夾裡的影片會顯示在首頁。需要時，下一步再選共用資料夾、儲存貯體或媒體庫。';

  @override
  String get homeSavedConnections => '已儲存的連線';

  @override
  String get homeBindingFailed => '連線已儲存，尚未加入首頁。請在此重試，或從「新增影片」選擇已儲存的連線。';

  @override
  String homeFindingVideos(int count) {
    return '正在尋找影片 · 已發現 $count 個';
  }

  @override
  String get homeScanInterrupted => '掃描中斷，已發現的影片仍可播放。';

  @override
  String get homeNoVideos => '此範圍尚未找到影片。';

  @override
  String get homeAdjustScope => '選擇其他資料夾';

  @override
  String get remotePlatformTitle => '平台預設';

  @override
  String get remotePlatformHint => '登入後自動載入平台 Relay 節點和已授權服務。';

  @override
  String get remotePlatformLogin => '登入平台帳號';

  @override
  String get remotePlatformGoogle => '使用 Google 帳號登入';

  @override
  String get remotePlatformApple => '透過 Apple 登入';

  @override
  String get remotePlatformSocialEmailRequired =>
      '請允許存取電子郵件後再試一次。用 Apple 登入時，可以分享或隱藏電子郵件地址。';

  @override
  String get remotePlatformSocialFailed => '登入未完成，請重試。';

  @override
  String get remotePlatformSocialUnavailable => '此登入方式暫不可用。';

  @override
  String get remotePlatformLogout => '登出平台帳號';

  @override
  String get remotePlatformRestore => '使用平台預設';

  @override
  String get remotePlatformActive => '正在使用平台設定';

  @override
  String get remoteCustomActive => '正在使用自訂設定';

  @override
  String get remotePlatformEmail => '帳號電子郵件';

  @override
  String get remotePlatformAutomatic => '由 Connector 自動選擇';

  @override
  String get remotePlatformNode => 'Relay 節點';

  @override
  String get remotePlatformEmpty => '目前沒有可用的 Relay 節點。請等管理員啟用後再重新整理。';

  @override
  String get remotePlatformNoServices => '此裝置還沒有存取任何服務的權限。';

  @override
  String get remotePlatformExpired => '請重新整理以取得最新設定。目前仍使用上次的設定。';

  @override
  String remotePlatformRequestFailed(String code) {
    return '平台請求失敗（$code）';
  }

  @override
  String get remotePlatformNodeUnavailable => '正在等候 Connector 回報 Relay 節點';

  @override
  String get remoteNodeTest => '測試節點';

  @override
  String get remoteNodeTestHint =>
      '只測試本機能否透過 TCP/TLS 連到 Relay 節點，家中服務需另外檢查。App 使用 Connector 選定的節點。';

  @override
  String get remoteNodeUnreachable => '連線失敗';

  @override
  String remoteNodeLatency(int ms) {
    return '$ms 毫秒';
  }

  @override
  String get remotePlatformNotLoaded => '未能載入平台設定。請重新整理再試一次。';

  @override
  String get remotePlatformRegister => '註冊平台帳號';

  @override
  String get remotePlatformRegisterHint => '輸入電子郵件地址。我們會傳送 6 位驗證碼，讓你完成註冊。';

  @override
  String get remotePlatformSendRegistration => '傳送驗證碼';

  @override
  String get remotePlatformRegistrationSent => '如果此信箱可註冊，驗證碼已傳送，請檢查收件匣及垃圾郵件。';

  @override
  String remotePlatformCodeSentTo(String email) {
    return '輸入傳送到 $email 的 6 位驗證碼並設定密碼。驗證碼 30 分鐘內有效。';
  }

  @override
  String get remotePlatformCode => '驗證碼';

  @override
  String get remotePlatformNewPassword => '密碼（至少 12 位）';

  @override
  String get remotePlatformConfirmPassword => '確認密碼';

  @override
  String get remotePlatformCompleteRegistration => '完成註冊';

  @override
  String get remotePlatformResendCode => '重新傳送驗證碼';

  @override
  String remotePlatformResendCodeIn(int seconds) {
    return '$seconds 秒後可重新傳送';
  }

  @override
  String get remotePlatformChangeEmail => '更換信箱';

  @override
  String get remotePlatformInvalidCode => '驗證碼不正確。';

  @override
  String get remotePlatformCodeExpired => '驗證碼已過期或錯誤次數過多，請重新傳送。';

  @override
  String get remotePlatformPasswordTooShort => '密碼至少需要 12 位。';

  @override
  String get remotePlatformPasswordMismatch => '兩次輸入的密碼不一致。';

  @override
  String get remotePlatformRegistered => '註冊成功，請使用新密碼登入。';

  @override
  String get remotePlatformInvalidEmail => '請輸入有效的電子郵件地址。';

  @override
  String get remotePlatformRegistrationFailed => '無法完成註冊，請重試。';

  @override
  String get remoteTabCloud => '雲端';

  @override
  String get remoteTabLocal => '本機匯入';

  @override
  String get remoteModeActive => '生效中';

  @override
  String get remoteModeInactive => '未生效';

  @override
  String get remoteCloudInactiveHint => '遠端存取正在使用本機設定。啟用雲端設定即可切換。';

  @override
  String get remoteLocalInactiveHint => '遠端存取正在使用雲端設定。啟用本機設定即可切換。';

  @override
  String get remoteLocalEmptyHint => '匯入 Relay 匯出的設定，遠端存取會立即切換到本機設定。';

  @override
  String get remoteEnableCloud => '啟用雲端設定';

  @override
  String get remoteEnableLocal => '啟用本機匯入設定';

  @override
  String get remoteEnableCloudConfirmTitle => '切換到雲端設定？';

  @override
  String get remoteEnableCloudConfirmMessage => '本機設定會保留在此裝置上，可隨時切換回來。';

  @override
  String get remoteEnableLocalConfirmTitle => '切換到本機匯入設定？';

  @override
  String get remoteEnableLocalConfirmMessage => '雲端帳號會保持登入，可隨時切換回來。';

  @override
  String get remoteImportReplaceCloudTitle => '匯入並切換？';

  @override
  String get remoteImportReplaceCloudMessage => '遠端存取會立即使用匯入的設定。可在「雲端」分頁切換回來。';

  @override
  String get remoteClearActiveMessage => '從本裝置移除本機匯入設定及憑證，遠端存取將切換為雲端設定。';

  @override
  String get remoteSwitched => '已切換。';

  @override
  String get remoteSwitch => '切換';

  @override
  String get tmdbCloudHint => '由 OpenPlayX 代理查詢 TMDB，無需設定。僅傳送片名、年份、ID 和語言。';

  @override
  String get tmdbLocalHint => '用自己的 API Key 直連 TMDB。金鑰僅儲存在本機。';

  @override
  String get voiceCloudHint => '錄音經 OpenPlayX 傳送至 OpenAI 轉錄，無需金鑰。';

  @override
  String get voiceConnectionOk => '連線成功，轉錄服務已接受測試音訊。';

  @override
  String get voiceConnectionTimeout => '連線測試逾時，請檢查服務位址與網路後重試。';

  @override
  String get voiceConnectionTestHint => '傳送 1 秒靜音測試，不使用麥克風或儲存修改。';

  @override
  String get llmModelSettings => '對話模型（LLM）';

  @override
  String get whisperModelSettings => 'Whisper 模型';

  @override
  String get assistantAdvancedSettings => '進階設定';

  @override
  String get settingsPlayer => '播放器';

  @override
  String get settingsSubtitles => '字幕';

  @override
  String get connectorSources => '來自 Connector';

  @override
  String get connectorSourceDiscovered => '已自動找到此來源，登入後選擇資料夾。';

  @override
  String get connectorSourceLogin => '登入並連線';

  @override
  String get connectorSourceSetup => '連接服務';

  @override
  String get connectorSourceManaged => '服務設定由 Connector 管理，登入和資料夾儲存在此裝置。';

  @override
  String get connectorSourceHide => '在此裝置隱藏';

  @override
  String get connectorSourceHideHelp =>
      '僅從此清單隱藏。登入和資料夾會保留，首頁既有內容仍可使用；如需停止使用，請停用連線。';

  @override
  String get connectorSourcesHidden => '已隱藏的來源';

  @override
  String get connectorSourceRestore => '恢復顯示';

  @override
  String get connectorSourceNoneHidden => '沒有已隱藏的來源';

  @override
  String get connectorSourceDisabled => '服務已停用';

  @override
  String get connectorSourceRemoved => '服務已移除';

  @override
  String get connectorSourceSync => '同步來源';

  @override
  String get connectorSourceSyncFailed => '暫時無法同步，已保留上次成功的來源清單。';

  @override
  String get connectorSourceConnectionSettings => '連線設定';

  @override
  String get connectorSourceLoginHelp => '填寫媒體服務帳號；服務支援訪客存取時，使用者名稱和密碼均可留空。';

  @override
  String get connectorSourceRemoteOnlyHelp => '此服務透過遠端連線存取，不提供區域網路切換。';

  @override
  String get connectorSourcePending => '待連線';

  @override
  String get connectorSourceLan => '區域網路連線';

  @override
  String get connectorSourceRemote => '遠端連線';

  @override
  String get connectorSourceLoginDiscover => '登入並尋找來源';

  @override
  String get connectorSourceDetails => '服務詳細資訊';

  @override
  String get connectorSourceAccount => '需要驗證帳號存取權限';

  @override
  String get connectorSourceProtocolChanged => '服務類型已變更，請重新設定連線。';

  @override
  String get connectorSourceNotReady => 'Connector 還沒有提供可用的連線線路。';

  @override
  String get connectorSourceClearLocal => '清除此裝置設定';

  @override
  String get connectorSourceClearLocalHelp =>
      '清除此裝置的登入資訊和資料夾設定，並隱藏此來源。Connector 仍會共享此服務。恢復顯示後可重新設定。';

  @override
  String get asrPlatform => '內建雲端辨識';

  @override
  String get asrPlatformHint => '無需設定，即可使用。音訊會上傳至雲端。';

  @override
  String get asrLocal => '本機模型';

  @override
  String get asrLocalHint => '請先下載模型。音訊留在本機。';

  @override
  String get asrCustom => '自訂 API';

  @override
  String get asrCustomHint => '連接你自己的語音辨識服務，支援與 OpenAI 相容的 API。';

  @override
  String get asrProtocol => 'API 協定';

  @override
  String get asrGenerateWhole => '產生整部字幕';

  @override
  String asrChunkProgress(String done, String total) {
    return '已完成 $done / $total 個片段，重試可接著處理。';
  }

  @override
  String get asrBusyRetry => '服務正忙，重試可接著處理。';

  @override
  String get asrPlatformUnavailable => '線上辨識已達使用上限，請稍後重試或換個服務。';

  @override
  String get plPictureInPicture => '子母畫面';

  @override
  String get plExitPictureInPicture => '退出子母畫面';

  @override
  String get plPictureInPictureFailed => '無法開啟子母畫面，請重試。';

  @override
  String get alignTitle => '字幕智慧對齊';

  @override
  String get alignAuto => '參考字幕對齊';

  @override
  String get alignManual => '手動偏移';

  @override
  String get alignHistory => '對齊紀錄';

  @override
  String get alignIntro => '請選擇已對上這部影片、對白語言相同的 SRT 字幕。對齊在本機完成。';

  @override
  String get alignSource => '目前字幕';

  @override
  String get alignReference => '選擇參考字幕 SRT';

  @override
  String get alignStart => '開始對齊';

  @override
  String get alignReading => '正在讀取字幕檔案…';

  @override
  String get alignMatching => '正在比對對白和字幕時間…';

  @override
  String get alignResult => '對齊完成，可以預覽';

  @override
  String get alignReview => '需要檢查對齊結果';

  @override
  String get alignReviewHelp => '未調整字幕。請檢查參考字幕的版本和語言，或手動調整延遲。';

  @override
  String get alignApply => '使用對齊後的字幕';

  @override
  String get alignPreview => '在播放器中預覽';

  @override
  String get alignOriginal => '還原原始字幕';

  @override
  String get alignApplied => '已套用對齊字幕';

  @override
  String get alignPreviewing => '正在預覽對齊字幕';

  @override
  String get alignRetained => '原字幕已保留，可以切換回來。';

  @override
  String get alignCoverage => '對白比對覆蓋率';

  @override
  String get alignError => '獨立錨點誤差 P95';

  @override
  String get alignScale => '時間軸縮放';

  @override
  String get alignOffset => '時間軸偏移';

  @override
  String get alignInvalid => '對齊後的異常字幕';

  @override
  String get alignEvidence => '指標表示與參考字幕的一致程度，不是正確機率。目前支援固定偏移和線性校正。';

  @override
  String get alignChooseFiles => '請先選擇本機 SRT 字幕和另一份參考 SRT。';

  @override
  String get alignInsufficient => '能比對的不同對白太少，請換一份語言和版本相同的參考字幕。';

  @override
  String get alignReadFailed =>
      '無法讀取或處理字幕。請使用有效的 UTF-8 SRT，每個檔案最多 4 MB、12,000 條。';

  @override
  String get alignApplyFailed => '切換字幕失敗，請檢查選取的字幕後重試。';

  @override
  String get alignSourceChanged => '目前字幕已切換，請還原原始字幕或重新對齊。';

  @override
  String get alignDelayHelp => '正值讓字幕晚一點出現，負值讓字幕早一點出現。字幕檔案不變。';

  @override
  String get alignHistoryEmpty => '本次播放尚未套用對齊結果。';

  @override
  String get alignHistorySession => '紀錄僅限本次播放。產生的字幕副本保留在應用程式儲存空間中。';

  @override
  String get alignCollapse => '收起並繼續觀看';

  @override
  String get alignPreviewAnchor => '跳到檢查字幕的時間點';

  @override
  String get alignReset => '重設延遲';

  @override
  String get alignReferenceSaved => '使用已儲存的語音辨識字幕';

  @override
  String get alignTvNoReference => '還沒有可用的參考字幕。請先在「線上字幕」中下載一份相符的 SRT，或使用手動偏移。';

  @override
  String get alignNoSource => '請選擇外部或已儲存的 SRT 字幕。此處暫不支援內嵌和圖片字幕。';

  @override
  String get webPlaybackTitle => 'Web 播放服務';

  @override
  String get webPlaybackDescription => '在同一區域網路內，用瀏覽器觀看共享媒體。';

  @override
  String get webPlaybackEnabled => '啟用 Web 播放服務';

  @override
  String get webPlaybackInterface => '區域網路介面';

  @override
  String get webPlaybackNoNetwork => '找不到本機的 IPv4 位址，請連上區域網路後重試。';

  @override
  String get webPlaybackAddress => '瀏覽器存取位址';

  @override
  String get webPlaybackPreview => '開啟瀏覽器';

  @override
  String get webPlaybackPairing => '連接新裝置';

  @override
  String get webPlaybackCode => '配對碼';

  @override
  String get webPlaybackCodeHelp => '在另一台裝置開啟上方位址，輸入配對碼。有效期限 5 分鐘。';

  @override
  String get webPlaybackRefreshCode => '換一個配對碼';

  @override
  String get webPlaybackExpired => '配對碼已過期，請換一個。';

  @override
  String get webPlaybackShare => '分享的資料夾';

  @override
  String get webPlaybackShareHelp => '只分享已啟用且勾選的資料夾。停止分享會結束相關的播放。';

  @override
  String get webPlaybackNoScopes => '將資料夾加入媒體庫並掃描，即可分享。';

  @override
  String get webPlaybackSessions => '正在觀看';

  @override
  String get webPlaybackNoSessions => '還沒有裝置在觀看。';

  @override
  String get webPlaybackEndSession => '結束遠端播放';

  @override
  String get webPlaybackDirect => '直接播放 · 原始畫質';

  @override
  String get webPlaybackKeepOpen => '請保持 App 執行。各瀏覽器支援的格式不同。';

  @override
  String get webPlaybackHttpNotice => '請在可信任的區域網路使用，HTTP 傳輸未加密。關閉服務會中斷所有裝置的連線。';

  @override
  String get webPlaybackFailed => 'Web 播放服務設定失敗，請檢查網路與 8090 連接埠是否可用。';

  @override
  String get webPlaybackCopied => '位址已複製';

  @override
  String get webPlaybackStopped => '服務已關閉';

  @override
  String get tvViewDetails => '影片詳情';

  @override
  String get tvSeekHint => '左右預覽 · 確認定位 · 返回取消';

  @override
  String get tvPreciseHint => '按上鍵精細定位';

  @override
  String get syncTitle => '共享空間';

  @override
  String get syncDescription => '同步偏好、資源身分與觀看紀錄。憑證和資料夾授權保留在本機。';

  @override
  String get syncEnable => '啟用空間同步';

  @override
  String get syncDisable => '暫停同步';

  @override
  String get syncNow => '立即同步';

  @override
  String get syncEnabled => '空間同步已啟用';

  @override
  String get syncDisabled => '空間同步未啟用';

  @override
  String get syncCoverageTitle => '同步內容';

  @override
  String get syncCoverageEntry => '同步哪些內容';

  @override
  String get syncCoverageEntryHint => '按來源類型查看連線、密碼、媒體目錄和觀看紀錄是否同步。';

  @override
  String get syncCoverageIntro => '開始同步後，空間按下表處理本機的媒體來源。其他裝置加入空間後會自動取得這些來源。';

  @override
  String get syncCoverageSource => '來源';

  @override
  String get syncCoverageConnection => '連線';

  @override
  String get syncCoverageSecret => '密碼';

  @override
  String get syncCoverageLibrary => '媒體與觀看紀錄';

  @override
  String get syncCoverageNetwork => 'SMB、WebDAV、FTP、SFTP、S3';

  @override
  String get syncCoverageMediaServers => 'Jellyfin、Emby、Plex';

  @override
  String get syncCoverageCloudDrives => 'OneDrive、Dropbox、Google Drive';

  @override
  String get syncCoverageLocal => '本機資料夾、DLNA';

  @override
  String get syncCoverageAuto => '自動加入';

  @override
  String get syncCoverageEncrypted => '加密同步';

  @override
  String get syncCoverageSynced => '同步';

  @override
  String get syncCoverageAccountFolder => '帳號與資料夾';

  @override
  String get syncCoverageSignInEach => '各自登入';

  @override
  String get syncCoverageStaysLocal => '留在本機';

  @override
  String get syncCoverageNotSynced => '不同步';

  @override
  String get syncCoverageNoteSecrets =>
      '密碼和媒體伺服器權杖用空間金鑰加密後同步，伺服器看不到明文。雲端硬碟的登入權杖會輪替，每台裝置需自行登入同一帳號。';

  @override
  String get syncCoverageNoteWebdav => 'WebDAV 包含堅果雲、123 雲端硬碟。';

  @override
  String get syncCoverageNoteHistory => '現有本機觀看紀錄不會自動匯入。';

  @override
  String get syncCoverageNoteJoin => '加入已有空間時，本機原有的來源不會帶入空間，離開空間後恢復。';

  @override
  String get syncCoverageNoteDelete => '在某台裝置上刪除已同步的連線，只會從這台裝置移除。';

  @override
  String get syncCoverageAccept => '同意並繼續';

  @override
  String syncCatalogProgress(int done, int total) {
    return '正在上傳媒體目錄：$done / $total';
  }

  @override
  String syncFailure(String code) {
    return '同步未完成（$code），快取資料已保留。';
  }

  @override
  String get syncMemberPaused => '空間方案已到期或已變更，你的同步已暫停，請聯絡空間管理員。';

  @override
  String get syncSources => '共享來源';

  @override
  String get syncResources => '資源與觀看紀錄';

  @override
  String get syncHistory => '觀看紀錄';

  @override
  String get syncHistoryNotSynced => '此影片尚未加入同步，暫時無法查看共享觀看紀錄。請在設定中檢查來源和同步狀態。';

  @override
  String get syncHistoryEmpty => '尚無觀看紀錄。';

  @override
  String get syncRestore => '恢復到這裡';

  @override
  String get syncRestoreConfirm => '將目前播放點保留為歷史紀錄，並從所選位置開始新的播放階段？';

  @override
  String get syncConflict => '另一裝置修改了資料';

  @override
  String get syncConflictDescription => '你的修改已保留，請查看最新狀態後選擇保留哪次修改。';

  @override
  String get syncKeepMine => '保留我的修改';

  @override
  String get syncKeepCloud => '採用雲端狀態';

  @override
  String get syncCandidates => '離線續播候選';

  @override
  String get syncEmpty => '尚無共享紀錄。';

  @override
  String get syncOnlyEpisode => '字幕選擇：僅本集／資源';

  @override
  String get syncWholeSeries => '字幕選擇：整部劇';

  @override
  String get syncReplace => '確認內容已替換';

  @override
  String get syncReplaceConfirm => '為新內容登記新的資源身分？原觀看紀錄將保留在舊資源上。';

  @override
  String get syncLegacyDatabase => '此舊版媒體庫需要手動遷移。資料已保留，請先備份後轉換。';

  @override
  String get syncPublicTemplate => '共享來源範本與掃描規則';

  @override
  String get syncScanRoots => '相對掃描資料夾（每行一個）';

  @override
  String get syncScanExclusions => '相對排除資料夾（每行一個）';

  @override
  String get syncMediaOverrides => '共享圖片與手動編輯的中繼資料';

  @override
  String get syncHidden => '在此帳號隱藏';

  @override
  String get syncTitleOverride => '顯示標題';

  @override
  String get syncOverviewOverride => '簡介';

  @override
  String get syncArtworkKey => 'TMDB 海報路徑（選填）';

  @override
  String get syncDiscardCandidate => '保留雲端目前播放點與本機歷史';

  @override
  String get syncStateWatched => '標記已看';

  @override
  String get syncStateUnwatched => '標記未看';

  @override
  String get syncStateClear => '清除目前進度';

  @override
  String get syncDevice => '裝置';

  @override
  String get syncEvent => '事件';

  @override
  String get syncCurrent => '目前續播點';

  @override
  String get syncRuleSaveFailed => '共享字幕規則未儲存，本次播放仍使用本機選擇。';

  @override
  String get syncRevoke => '撤銷同步存取';

  @override
  String get syncRevokeConfirm => '撤銷此裝置的同步存取？本機快取會保留。帳號登入和 Relay 存取分別管理。';

  @override
  String get syncReactivate => '重新登入並恢復本裝置';

  @override
  String get syncDevices => '同步裝置';

  @override
  String get syncThisDevice => '本機';

  @override
  String get syncSpaceTitle => '共享空間';

  @override
  String get syncSpaceDescription => '在多台裝置上共享媒體和觀看紀錄。';

  @override
  String get syncSpaceCreating => '正在建立空間…';

  @override
  String get syncSpacePreparingDevice => '正在為此裝置準備同步及遠端存取權限…';

  @override
  String get syncSpaceCreate => '建立共享空間';

  @override
  String get syncSpaceJoin => '新裝置加入';

  @override
  String get syncSpaceCreateHint =>
      '建立空間無需電子郵件，可選擇設定空間密碼。本機會成為管理員，現有媒體來源和觀看紀錄會移入新空間。';

  @override
  String get syncSpaceJoinHint =>
      '請在已加入空間的裝置上掃描 QR 碼或輸入配對碼，核准新裝置加入。本機原有的媒體來源和觀看紀錄會暫時隱藏，離開後恢復。';

  @override
  String get syncSpaceRecover => '復原空間';

  @override
  String get syncSpaceEmailRegisterAction => '註冊';

  @override
  String get syncSpaceEmailLoginAction => '登入';

  @override
  String get syncSpaceRecoverAction => '復原';

  @override
  String get syncSpaceJoinAction => '加入';

  @override
  String get syncSpaceCreateAction => '建立';

  @override
  String get syncSpaceEmailRegisterHint => '透過電子郵件驗證碼註冊，完成後登入。';

  @override
  String get syncSpaceEmailRegister => '註冊電子郵件帳號';

  @override
  String get syncSpaceEmailLoginHint => '已經有電子郵件帳號時使用。';

  @override
  String get syncSpaceEmailLogin => '使用電子郵件登入';

  @override
  String get syncSpaceEmailFooter => '用電子郵件登入。你也可以設定空間密碼，在新裝置上解鎖已儲存的服務密碼。';

  @override
  String get syncSpaceEmailSection => '電子郵件帳號';

  @override
  String get syncSpaceRecoverHint =>
      '已連結電子郵件時，請用電子郵件登入。否則，請輸入空間 ID 和空間密碼。空間 ID 可在空間設定中查看。';

  @override
  String get syncSpaceJoinByDevice => '用已有裝置掃碼加入';

  @override
  String get syncSpaceJoinExisting => '加入已有空間';

  @override
  String get syncSpaceRecommended => '不使用電子郵件';

  @override
  String get syncSpaceRecoveryKey => '復原金鑰';

  @override
  String get syncSpaceRecoveryKeyFormat => '復原金鑰格式不正確，請輸入以 OPX1. 開頭的完整金鑰。';

  @override
  String get syncSpaceRecoveryKeyInvalid => '復原金鑰無效，請確認使用的是該空間最新的金鑰。';

  @override
  String get syncSpaceRecoveryWarning =>
      '請妥善保存這份金鑰，持有它即可復原共享空間。若所有裝置與金鑰都遺失，將無法找回。';

  @override
  String get syncSpaceNoKey => '本裝置未儲存復原金鑰，可產生一份替代金鑰。';

  @override
  String get syncSpaceCopyKey => '複製金鑰';

  @override
  String get syncSpaceSavedKey => '已儲存金鑰';

  @override
  String get syncSpaceRotateKey => '更換復原金鑰';

  @override
  String get syncSpaceRotateWarning => '舊復原金鑰將立即失效，已配對裝置仍可使用。請儲存新的金鑰。';

  @override
  String get syncSpaceWaiting => '請管理員在現有裝置的「共享與同步 → 加入裝置」中掃碼或輸入配對碼核准。';

  @override
  String get syncSpaceExpires => '配對碼 5 分鐘有效，現有裝置確認前不會共享資料。';

  @override
  String syncSpaceSafetyCode(String code) {
    return '安全碼 $code';
  }

  @override
  String get syncSpaceKeyWaiting =>
      '請在已同步密碼的裝置開啟「共享與同步 → 裝置管理 → 加入裝置」，掃描此 QR 碼並核准。';

  @override
  String get syncSpaceKeyMissing => '本裝置尚未同步密碼';

  @override
  String get syncSpaceKeyMissingDescription => '輸入空間密碼以解鎖這台裝置。';

  @override
  String get syncSpaceGetKey => '從現有裝置取得';

  @override
  String get syncSpaceApprove => '加入裝置';

  @override
  String get syncSpaceVerify => '請核對裝置名稱與配對碼。核准後，這台裝置即可存取共享媒體庫與遠端媒體服務。';

  @override
  String get syncSpaceReject => '拒絕';

  @override
  String get syncSpaceCode => '配對碼';

  @override
  String get syncSpaceScan => '掃描新裝置 QR 碼';

  @override
  String get syncSpaceCameraFallback => '相機無法使用或未獲授權，請返回後輸入配對碼。';

  @override
  String get syncSpaceRequestFailed => '請檢查網路和輸入的金鑰或配對碼。配對已過期或被拒絕時，請產生新的配對碼。';

  @override
  String get syncSpaceRetry => '重新產生配對碼';

  @override
  String get syncSpaceLeave => '中斷空間連線';

  @override
  String get syncSpaceLeaveWarning =>
      '重新加入時，請用已連結的電子郵件登入，或輸入空間 ID 和空間密碼。中斷連線後，本機會停止同步和遠端存取，移除空間的媒體來源、觀看紀錄和設定，並恢復加入前的本機內容。';

  @override
  String get syncSpaceLinkAccount => '連結電子郵件帳號';

  @override
  String get syncSpaceAccountLinked => '已連結電子郵件帳號';

  @override
  String get syncSpaceAccountDescription => '連結電子郵件後可透過電子郵件存取此空間。';

  @override
  String get syncSpaceAccountConflict => '此電子郵件帳號或空間已有連結，請使用原空間。兩個空間的資料不會自動合併。';

  @override
  String get remoteSpaceHint => '遠端存取權限由空間自動授予，請在空間設定中管理裝置與權限。';

  @override
  String get remoteSpaceJoinHint => '在設定中加入空間，即可自動獲得空間媒體服務的遠端存取權限。';

  @override
  String get userFeedback => '使用者回饋';

  @override
  String get userFeedbackPlaceholder => '發生了什麼？你期望的結果是什麼？請勿填寫密碼等敏感資訊。';

  @override
  String get userFeedbackName => '姓名（選填）';

  @override
  String get userFeedbackEmail => '電子郵件（選填）';

  @override
  String get userFeedbackSubmit => '傳送回饋';

  @override
  String get userFeedbackSuccess => '感謝你的回饋！';

  @override
  String get userFeedbackError => '回饋傳送失敗，請重試。';

  @override
  String get userFeedbackRequired => '請填寫問題描述。';

  @override
  String get userFeedbackRequiredLabel => '（必填）';

  @override
  String get userFeedbackUnavailable => '回饋功能暫時無法使用，請稍後重試。';

  @override
  String get userFeedbackMessage => '問題描述';

  @override
  String get updateCheck => '檢查更新';

  @override
  String get updateChecking => '正在檢查…';

  @override
  String updateAvailable(String version) {
    return '發現新版本 $version';
  }

  @override
  String get updateViewRelease => '查看更新';

  @override
  String get updateLater => '稍後';

  @override
  String get updateIgnore => '忽略此版本';

  @override
  String get updateCurrent => '目前已是最新可用版本。';

  @override
  String get updateRequiredTitle => '需要更新';

  @override
  String get updateRequiredSync => '更新 OpenPlayX 後才能繼續同步空間。';

  @override
  String get updateAppleTvInstructions =>
      '在 Apple TV 上開啟 App Store，搜尋 OpenPlayX，然後選取「更新」。';

  @override
  String get updateCheckFailed => '檢查更新失敗，請重試。';

  @override
  String get updateOpenFailed => '無法開啟更新頁面。';

  @override
  String get connectorBindTitle => '綁定 Connector';

  @override
  String get connectorBindHint => '在 Connector 網頁產生配對碼，掃碼或輸入後綁定。';

  @override
  String connectorBindConfirm(String name, String space, String code) {
    return '將「$name」綁定到目前空間？\n\n空間：$space\n配對碼：$code\n\n此空間的裝置將可以存取該 Connector 發布的媒體服務。';
  }

  @override
  String get connectorBindApprove => '核對並綁定';

  @override
  String get connectorBindScan => '掃描 Connector QR 碼';

  @override
  String get connectorBindDone => '已核准綁定，Connector 將自動完成連線。';

  @override
  String get connectorBindInvalid => '請輸入有效的 10 位 Connector 配對碼，或掃描其 QR 碼。';

  @override
  String get connectorBindExpired => '配對碼已過期或已使用，請在 Connector 網頁重新產生。';

  @override
  String get connectorBindFailed => '無法綁定 Connector，請檢查網路，並確認本裝置是空間管理員。';

  @override
  String get connectorBindAdminRequired => '請在空間管理員裝置上掃碼綁定 Connector。';

  @override
  String get connectorKeyTitle => '授權密碼同步';

  @override
  String connectorKeyConfirm(String name) {
    return '允許「$name」同步媒體密碼？\n\nApp 會加密空間金鑰，只有此 Connector 能解開。它會加密並分享服務密碼，方便空間內的裝置登入。它也能解密空間裡的其他已儲存密碼。';
  }

  @override
  String get connectorKeyApprove => '授權';

  @override
  String get connectorKeyNeedsScan =>
      '請掃描 Connector 上的 QR 碼，或貼上該頁面複製的配對連結。僅輸入 10 位配對碼無法傳遞加密金鑰。';

  @override
  String get connectorKeyMissing => '請先在本機解鎖空間，再試一次。';

  @override
  String get syncCurrentAccountRole => '目前帳號角色';

  @override
  String get syncDeviceRoleAdmin => '管理員';

  @override
  String get syncDeviceRoleMember => '家庭成員';

  @override
  String get syncDeviceRoleUnknown => '尚未確認，請同步後查看';

  @override
  String get syncDeviceRolesHint =>
      '一個空間可以有多台管理員裝置。管理員可核准裝置加入及 Connector 綁定；成員可同步和播放共享媒體。';

  @override
  String get syncSpaceOverview => '空間資訊';

  @override
  String get syncSpaceOverviewHint => '此空間連結的全部資訊：帳號、裝置、Connector、媒體服務與共享資源。';

  @override
  String get syncSpaceId => '空間 ID';

  @override
  String get syncSpaceLinkedEmail => '已連結的電子郵件';

  @override
  String get syncSpaceNoEmail => '未連結';

  @override
  String get syncSpaceE2eeKey => '端對端金鑰';

  @override
  String get syncSpaceKeyReady => '已建立';

  @override
  String get syncSpaceKeyBackedUp => '已建立 · 可用復原金鑰找回';

  @override
  String get syncSpaceKeyNone => '未建立';

  @override
  String get syncSpaceRecoveryVersion => '復原金鑰版本';

  @override
  String get syncSpaceRoles => '角色';

  @override
  String syncSpaceRoleCounts(int admins, int members) {
    return '管理員 $admins · 成員 $members';
  }

  @override
  String get syncSpaceResourceSummary => '資源';

  @override
  String syncSpaceResourceCounts(int sources, int resources) {
    return '共享來源 $sources · 資源 $resources';
  }

  @override
  String get syncSpaceConnectors => '綁定的 Connector';

  @override
  String get syncSpaceNoConnectors => '此空間尚未綁定 Connector。';

  @override
  String get syncSpaceServices => '媒體服務';

  @override
  String get syncSpaceNoServices => '尚無媒體服務。';

  @override
  String get syncSpaceStatusEnabled => '已啟用';

  @override
  String get syncSpaceStatusDisabled => '已停用';

  @override
  String get syncSpaceDeviceRevoked => '已撤銷';

  @override
  String syncSpaceServiceCount(int count) {
    return '$count 個服務';
  }

  @override
  String get syncProgressUploads => '播放進度上傳';

  @override
  String get syncProgressQueued => '等待上傳';

  @override
  String get syncProgressQueuedHint => '連線後自動上傳。';

  @override
  String get syncProgressUnmapped => '等待資源登記';

  @override
  String get syncProgressUnmappedHint => '資源登記後自動加入上傳佇列。';

  @override
  String get syncProgressUploadsFooter => '僅統計播放進度；媒體目錄上傳進度見頁面頂部。';

  @override
  String get serverEnvironment => '伺服器環境';

  @override
  String get serverProduction => '正式伺服器';

  @override
  String get serverTest => '測試伺服器（api-local）';

  @override
  String get serverEnvironmentDescription => '切換伺服器後需重新啟動 App。';

  @override
  String get serverSwitchTitle => '下次啟動時切換伺服器？';

  @override
  String get serverSwitchDescription =>
      '各伺服器使用獨立的本機資料和憑證。首次進入測試伺服器時為空白狀態，切回正式伺服器後原有資料仍在，不會刪除影片檔案。儲存後請完全結束所有 App 視窗，再重新開啟。';

  @override
  String get serverRestartRequired => '需要重新啟動 App';

  @override
  String get serverRestartDescription =>
      '選擇已儲存。請完全結束所有 App 視窗，再重新開啟。在此之前，App 仍使用目前的伺服器和資料。';

  @override
  String get syncWatchGroup => '觀看組';

  @override
  String get syncWatchGroupDefault => '預設觀看組';

  @override
  String get syncWatchGroupIndependent => '獨立觀看（新觀看組）';

  @override
  String get syncWatchGroupName => '觀看組名稱';

  @override
  String get syncWatchGroupHint => '同組共用觀看進度，各組均可觀看共享內容。';

  @override
  String get syncWatchGroupChangeHint => '本機會使用新觀看組的觀看進度。現有進度和正在播放的內容仍記在原觀看組。';

  @override
  String get syncScanImage => '從相簿辨識 QR 碼';

  @override
  String get syncScanImageFailed => '未能辨識有效的 QR 碼，請選擇未過期的配對截圖。';

  @override
  String get spaceManagementTitle => '共享與同步';

  @override
  String get spaceHomeHint => '管理家庭共享內容、觀看組和已連線裝置。';

  @override
  String get spaceFamilyWatching => '家庭觀看';

  @override
  String get spaceViewingGroups => '觀看組';

  @override
  String get spaceDevicesTitle => '裝置管理';

  @override
  String get spaceMediaConnections => '媒體與連線';

  @override
  String get spaceSharedMedia => '共享內容';

  @override
  String get spaceConnections => '遠端存取';

  @override
  String get spaceConnectionDetails => 'Relay 連線與診斷';

  @override
  String get spaceSettingsTitle => '空間設定';

  @override
  String get spaceSyncPreferences => '同步詳情';

  @override
  String get spaceAccountRecovery => '帳號管理';

  @override
  String get spaceThisViewingGroup => '此裝置所在觀看組';

  @override
  String get spaceSearchResources => '搜尋資源名稱';

  @override
  String get spaceShowMore => '顯示更多';

  @override
  String get subtitleSize => '字幕大小';

  @override
  String get subtitleDefaultLanguage => '預設字幕語言';

  @override
  String get asrOpenAiCompatible => '相容 OpenAI';

  @override
  String get errSelectSmbShare => '請先選擇 SMB 共用資料夾。';

  @override
  String get errConfigureSmbShare => '請設定目標 SMB 共用資料夾。';

  @override
  String get errTargetFolderIsFile => '目標資料夾位置已存在同名檔案。';

  @override
  String get errPartialDestinationChanged => '目標檔案的已傳輸部分已變更，請重新傳輸。';

  @override
  String get errInvalidDestinationName => '目標檔案名稱無效。';

  @override
  String get errWriteFolderRelative => '資料夾必須使用相對於媒體來源根目錄的路徑。';

  @override
  String get errTransferTooLarge => '檔案大小超出預期。';

  @override
  String get errTransferIncomplete => '檔案傳輸未完成。';

  @override
  String get errDestinationNotDirectory => '目標路徑不是資料夾。';

  @override
  String get errSourceNotWritable => '無法寫入目標媒體來源。';

  @override
  String get errTransferCancelled => '傳輸已取消。';

  @override
  String get errTransferSameNameLimit => '同名檔案過多。';

  @override
  String get syncEventPause => '已暫停';

  @override
  String get syncEventComplete => '已看完';

  @override
  String get syncEventExit => '已關閉播放器';

  @override
  String get syncEventSeekBefore => '跳轉前';

  @override
  String get syncEventProgress => '已儲存進度';

  @override
  String get syncEventStart => '開始播放';

  @override
  String get syncEventBackground => '應用程式進入背景';

  @override
  String get syncEventMarkWatched => '已標記為看過';

  @override
  String get syncEventMarkUnwatched => '已標記為未看';

  @override
  String get syncEventClear => '已清除進度';

  @override
  String get syncEventRestoreBefore => '恢復進度前';

  @override
  String get syncEventRestore => '已恢復進度';

  @override
  String get billingPaymentIssue => '續訂付款有問題。請到原訂閱平台更新付款方式。';

  @override
  String get billingConfirmed => '空間訂閱已更新。';

  @override
  String get billingMemberCount => '空間成員';

  @override
  String get billingRelayTraffic => 'Relay 流量';

  @override
  String billingRelayUsage(String used, String total) {
    return '$used / $total GB';
  }

  @override
  String billingRenewsOn(String date) {
    return '將於 $date 續訂';
  }

  @override
  String billingAccessEnds(String date) {
    return '已關閉自動續訂，權益保留至 $date。';
  }

  @override
  String get billingContactAdmin => '如需變更方案，請聯絡空間管理員。';

  @override
  String get billingRelayContactAdmin => '空間的 Relay 流量已用完。請聯絡管理員，或等下個帳期。';

  @override
  String get billingMemberLimit => '空間成員已達上限。可為這台裝置選擇現有成員，或查看方案。';

  @override
  String get billingLocalPlayback => '方案由空間成員共享，本機播放一律可用。';

  @override
  String get billingFamilyPlans => '家庭方案';

  @override
  String get billingContinue => '繼續';

  @override
  String get billingConfirmPlan => '確認方案';

  @override
  String billingChannel(String channel) {
    return '付款管道：$channel';
  }

  @override
  String get billingRenewalTerms => '按月付費並自動續訂。請在付款頁面確認最終金額和續訂日期。';

  @override
  String get billingChangeTerms => '付款前確認實際扣款（含可能的差額）和生效日期。';

  @override
  String get billingCancelTerms => '在原訂閱平台關閉自動續訂。本期結束前仍可使用付費方案，到期後依免費方案額度使用。';

  @override
  String get billingManageTerms => '到原訂閱平台管理續訂、更新付款方式或查看帳單。';

  @override
  String get billingManageOnOtherDevice => '請在手機或電腦上的 OpenPlayX 中管理方案。';

  @override
  String get billingManageAppleTv => '在 Apple TV 上開啟「設定」，進入你的帳號，然後選取「訂閱」。';

  @override
  String get billingTitle => '訂閱';

  @override
  String get billingLoginRequired => '請先在空間設定中登入並連結帳號，再購買訂閱。';

  @override
  String get billingUnavailable => '暫時無法取得訂閱資訊，請稍後重試。';

  @override
  String get billingNotConfigured => '訂閱購買暫未開放。';

  @override
  String get billingRefresh => '重新整理用量';

  @override
  String get billingRestore => '回復購買';

  @override
  String get billingRestoreDone => '已回復訂閱。';

  @override
  String get billingRestoreNothing => '沒有可回復的購買項目。';

  @override
  String get billingManage => '管理訂閱';

  @override
  String get billingBuy => '訂閱';

  @override
  String get billingUsed => '已用流量';

  @override
  String get billingAvailable => '可用流量';

  @override
  String get billingReserved => '工作階段預留中';

  @override
  String get billingHeld => '待核對流量';

  @override
  String get billingExpiry => '本期到期時間';

  @override
  String billingNextPlan(String plan, String date) {
    return '$date 起改為$plan';
  }

  @override
  String get billingScheduledPlan => '已預約';

  @override
  String get billingMonthly => '每月';

  @override
  String get billingProcessing => '正在等待購買確認…';

  @override
  String get billingOriginalChannel => '請到原訂閱平台管理此訂閱。';

  @override
  String get billingStoreUnavailable => '此裝置暫時無法使用商店訂閱，請稍後重試。';

  @override
  String get billingPurchaseFailed => '未能確認購買結果。請重新整理或回復購買後再試一次。';

  @override
  String get billingPlanFree => '免費版';

  @override
  String get billingPlanFamily6 => '家庭基礎版';

  @override
  String get billingPlanFamily12 => '家庭進階版';

  @override
  String get billingPlanRelay30 => 'Relay 輕量版';

  @override
  String get billingPlanRelay100 => 'Relay 標準版';

  @override
  String get billingPlanRelay500 => 'Relay 大流量版';

  @override
  String get billingRestoreBeforeChange => '請先回復購買，再變更訂閱。';

  @override
  String get billingPurchaseInProgress => '已有購買流程進行中，請先完成或稍後重試。';

  @override
  String get billingQuotaExhausted => '空間的 Relay 流量已用完。可升級方案，或等下個帳期。';

  @override
  String get billingIntro => '為家人共享與遠端播放，選一個合適的方案。';

  @override
  String get billingCurrentPlan => '目前方案';

  @override
  String get billingNoSubscription => '無需訂閱';

  @override
  String get billingFreeDescription => '不訂閱，也能享用這些基本權益。';

  @override
  String get billingChoosePlan => '選擇方案';

  @override
  String get billingPricePending => '價格待確認';

  @override
  String billingMonthlyTraffic(String amount) {
    return '$amount GB / 月';
  }

  @override
  String billingMembers(int count) {
    return '$count 位家庭成員';
  }

  @override
  String billingSpeed(String amount) {
    return '最高 $amount MB/s';
  }

  @override
  String get usageTitle => '用量';

  @override
  String usageAmount(String amount) {
    return '$amount GB';
  }

  @override
  String usageTotal(String amount) {
    return '本期共 $amount GB';
  }

  @override
  String usageUsed(String amount) {
    return '已用 $amount GB';
  }

  @override
  String get usageExhausted => '已用完';

  @override
  String usageProgress(String used, String total) {
    return '共 $total GB，已用 $used GB。';
  }

  @override
  String usageRenews(String date) {
    return '$date 更新額度';
  }

  @override
  String usageEnds(String date) {
    return '本期至 $date';
  }

  @override
  String get usageViewPlans => '查看方案';

  @override
  String get usageScope => '僅透過官方 Relay 的傳輸消耗額度。區域網路直連和自建 Relay 不消耗這份流量。';

  @override
  String get usageNotEnabled => '流量計量尚未啟用，啟用後可在這裡查看剩餘額度。';

  @override
  String get plAudioCdRequired =>
      'CDA 只是音樂 CD 的音軌索引。請插入原始光碟，從 Windows 光碟機開啟音軌。';

  @override
  String get plProtectedAudioUnsupported =>
      '此音訊已加密，暫不支援受保護的 Audible/AAX 播放。請選擇有權使用的未加密音訊。';

  @override
  String get tvSettingsDescription => '設定播放、字幕、外觀與共享。\n更多選項可在對應頁面中調整。';

  @override
  String get videoCacheTitle => '影片快取';

  @override
  String get videoCacheDescription => '快取影片索引、最近觀看及已預載的片段，結束或重新啟動 App 後仍保留。';

  @override
  String get videoCacheSize => '快取上限';

  @override
  String get videoCacheLimitDescription => '快取達到上限時，自動清除最久未使用的影片快取。';

  @override
  String get videoCacheUsed => '已快取';

  @override
  String get videoCacheClear => '清除影片快取';

  @override
  String get videoCacheClearTitle => '清除影片快取？';

  @override
  String get videoCacheClearDescription =>
      '清除已快取的索引及影片片段，不影響原始影片檔案和觀看紀錄。正在播放的影片快取也會被清理，可能需要短暫重新緩衝。';

  @override
  String get videoCacheCleared => '影片快取已清除。';

  @override
  String get videoCacheClearFailed => '清除失敗，請重試。';

  @override
  String get videoCacheDisabled => '關閉';

  @override
  String get videoCacheUnavailable => '暫時無法使用';

  @override
  String get videoCacheAuto => '自動（建議）';

  @override
  String get videoCacheAutoDescription => '依裝置可用空間動態調整；快取已滿時，自動清除最久未使用的影片快取。';

  @override
  String get videoCacheFree => '裝置可用空間';

  @override
  String get videoCacheActiveLimit => '目前生效上限';

  @override
  String get videoCacheLowSpace => '裝置空間不足，已自動縮小快取。';

  @override
  String get videoCachePaused => '裝置空間不足，已暫停快取，不影響播放。';

  @override
  String get plInfoDynamicRange => '片源動態範圍';

  @override
  String get plInfoVideoOutput => '顯示輸出';

  @override
  String get plInfoRenderer => '影片渲染器';

  @override
  String aiViewOn(String platform) {
    return '去 $platform 看';
  }

  @override
  String aiViewOnPhone(String platform) {
    return '用手機去 $platform 看';
  }

  @override
  String aiViews(String count) {
    return '$count次觀看';
  }

  @override
  String get aiInLibrary => '已在片庫';

  @override
  String get aiJustOpened => '剛剛開啟過';

  @override
  String get aiDownload => '下載';

  @override
  String aiDownloadFrom(String platform) {
    return '來自 $platform';
  }

  @override
  String get aiDownloadQuality => '畫質';

  @override
  String get aiDownloadRecommended => '推薦，適合大多數螢幕';

  @override
  String get aiDownloadSharper => '畫面更清晰，檔案更大';

  @override
  String get aiDownloadSmall => '檔案小';

  @override
  String get aiDownloadSmallest => '檔案最小';

  @override
  String get aiDownloadNoRoom => '下載服務放不下';

  @override
  String get aiDownloadSubtitles => '字幕';

  @override
  String get aiDownloadNoSubtitles => '沒有';

  @override
  String get aiDownloadSaveTo => '儲存到';

  @override
  String aiDownloadInSource(String source) {
    return '來源「$source」';
  }

  @override
  String get aiDownloadServiceDecides => '由下載服務決定';

  @override
  String get aiDownloadAfterwards => '下載完以後';

  @override
  String get aiDownloadPlaysAfterwards => '可以直接播放';

  @override
  String get aiDownloadPlaysIfReachable => '能存取到檔案就能播放';

  @override
  String get aiDownloadNote => '下載服務會在它那邊下載並儲存，不佔用這台裝置的空間。';

  @override
  String get aiDownloadStart => '讓服務下載';

  @override
  String aiDownloadStartSize(String size) {
    return '讓服務下載 · 約 $size';
  }

  @override
  String get aiDownloadTv => '讓服務下載，在電視上看';

  @override
  String aiDownloadRequest(String title) {
    return '下載《$title》';
  }

  @override
  String aiDownloadRequestQuality(String title, String quality) {
    return '下載《$title》，$quality';
  }

  @override
  String get aiDownloadHandedOver => '好的，已交給下載服務。';

  @override
  String get aiDownloadQueued => '在下載服務那邊排隊';

  @override
  String get aiDownloadRunning => '下載服務正在下載';

  @override
  String aiDownloadRunningPercent(String percent) {
    return '下載服務正在下載 $percent';
  }

  @override
  String get aiDownloadFinishing => '快好了，正在整理檔案';

  @override
  String aiDownloadSince(String time) {
    return '$time 開始';
  }

  @override
  String get aiDownloadKeepsGoing => '下載在下載服務那邊進行，關掉 App 也會繼續。';

  @override
  String get aiDownloadCancel => '取消下載';

  @override
  String get aiDownloadCannotCancel => '需要時請到下載服務裡停止。';

  @override
  String get aiDownloadUnreachable => '暫時連不上下載服務，稍後會自動再試。';

  @override
  String get aiDownloadSearching => '下載完了，正在尋找檔案';

  @override
  String get aiDownloadReady => '可以播放';

  @override
  String get aiDownloadMissing => '下載完了，還不能播放';

  @override
  String get aiDownloadMissingHelp =>
      '檔案儲存在下載服務那邊，已連接的來源裡沒有找到它。把存放它的資料夾新增為來源，就能在這裡播放。';

  @override
  String get aiDownloadMissingTvHelp =>
      '檔案儲存在下載服務那邊，已連接的來源裡沒有找到它。在手機或電腦的 OpenPlayX 裡，把存放它的資料夾新增為來源。';

  @override
  String get aiDownloadAddSource => '新增來源';

  @override
  String get aiDownloadSearchAgain => '再找一次';

  @override
  String get aiDownloadFailed => '下載失敗';

  @override
  String aiDownloadFailedHelp(String platform) {
    return '下載服務沒有從 $platform 取得影片，可以稍後再試。';
  }

  @override
  String get aiDownloadNoSpace => '下載服務空間不夠';

  @override
  String get aiDownloadNoSpaceHelp => '可以換小一點的畫質，或清理它的空間。';

  @override
  String aiDownloadUseQuality(String quality, String size) {
    return '改用 $quality · 約 $size';
  }

  @override
  String get aiDownloadOtherQuality => '換畫質';

  @override
  String get aiDownloadCancelled => '已取消';

  @override
  String get aiDownloadCancelledHelp => '下載服務已停止這個任務。';

  @override
  String get aiDownloadInterrupted => '已中斷';

  @override
  String get aiDownloadInterruptedHelp => '下載服務重新啟動過，或已移除這個任務，需要重新下載。';

  @override
  String get aiDownloadAgain => '重新下載';

  @override
  String get aiDownloadLive => '下載服務不能下載直播。';

  @override
  String get aiDownloadPlaylist => '這是播放清單，請選擇其中一部影片。';

  @override
  String get aiDownloadTooLong => '影片太長，超出了下載服務的限制。';

  @override
  String get aiDownloadTooLarge => '檔案太大，超出了下載服務的限制。';

  @override
  String get aiDownloadUnsupported => '下載服務不支援這部影片。';

  @override
  String get aiDownloadBusy => '下載服務的任務已滿，等有任務完成後再試。';

  @override
  String get aiDownloadServiceGone => '這個下載服務已不再連接。';

  @override
  String get aiDownloadNoService => '沒有可用的下載服務';

  @override
  String get aiDownloadNoServiceHelp => '連接後，可以讓它遠端下載影片。';

  @override
  String get aiDownloadNoServiceTvHelp =>
      '在手機或電腦的 OpenPlayX 裡連接後，可以讓它下載，再在電視上看。';

  @override
  String get aiDownloadConnect => '去連接';

  @override
  String get aiDownloadNeedsAuth => '下載服務需要授權';

  @override
  String get aiDownloadNeedsAuthHelp => '授權後再下載一次。';

  @override
  String get aiDownloadAuthorize => '去授權';

  @override
  String get aiDownloadServiceOffline => '連不上下載服務';

  @override
  String get aiDownloadServiceOfflineHelp => '可能已關機，或這台裝置不在它的網路裡。';

  @override
  String get aiDownloadTasks => '遠端下載任務';

  @override
  String get aiDownloadTasksEmpty => '還沒有遠端下載任務';

  @override
  String get aiDownloadTasksActive => '進行中';

  @override
  String get aiDownloadTasksEnded => '已結束';

  @override
  String get aiResultPages => '資料來源';

  @override
  String get aiResultFiles => '來源裡的檔案';

  @override
  String get aiResultVideos => '網路上的影片';

  @override
  String aiSourceNoAnswer(String source) {
    return '「$source」沒有回應，結果可能不完整。';
  }

  @override
  String get aiRetrySource => '重試這個來源';

  @override
  String get aiWebQuotaReached => '今天的網路搜尋次數已用完，明天可以繼續搜尋。';

  @override
  String get aiTryAnother => '換個說法試試：';

  @override
  String get aiSuggestWeb => '從網路上找幾部開源短片';

  @override
  String aiVersionProgress(int position, int duration) {
    return '已看 $position / $duration 分鐘';
  }

  @override
  String aiToolCallsSummary(int count) {
    return '工具呼叫 · $count';
  }

  @override
  String get aiReasoningDetails => '推理過程';

  @override
  String get deviceEnrollmentTitle => '設定本機裝置';

  @override
  String deviceEnrollmentCount(int used, int limit) {
    return '裝置數量：$used/$limit';
  }

  @override
  String get deviceEnrollmentFull => '裝置數量已達上限。請選擇一台裝置登出，並以本機取代。';

  @override
  String get deviceEnrollmentAvailable => '可以直接在本機繼續使用，也可以選擇取代一台舊裝置。';

  @override
  String get deviceEnrollmentReplace => '取代所選裝置並繼續';

  @override
  String get deviceEnrollmentContinue => '在本機繼續使用';

  @override
  String get deviceEnrollmentConfirm => '所選裝置將登出並失去存取權限。觀看紀錄會保留，本機會沿用它的觀看組。';

  @override
  String get deviceEnrollmentAuthRequired => '請使用空間管理員帳號重新登入後管理裝置。';

  @override
  String get deviceEnrollmentRefresh => '重新整理裝置清單';

  @override
  String get spaceAutomaticSync => '自動同步已開啟';

  @override
  String get spaceAutomaticSyncHint => '變更會在背景自動同步。';

  @override
  String get spaceSyncWaiting => '等待同步';

  @override
  String get spaceSyncWorking => '正在同步';

  @override
  String get pairingDeviceHeading => '新增一起觀看的裝置';

  @override
  String get pairingDevicePrepare => '在新裝置選擇「加入已有空間」，並保持 QR 碼頁面開啟。';

  @override
  String get pairingDeviceReview => '掃描後核對裝置名稱，並選擇觀看組；確認後，新裝置才會加入目前空間。';

  @override
  String get pairingConnectorHeading => '連接你的媒體服務';

  @override
  String get pairingConnectorPrepare =>
      '在 Connector 管理頁開啟「設定 → 空間綁定 → 產生配對碼」，並保持配對碼顯示。';

  @override
  String get pairingConnectorReview =>
      '掃描後核對 Connector 名稱；確認綁定後，目前空間即可存取它發布的媒體服務。';

  @override
  String get pairingPrepare => '先在另一台裝置上準備';

  @override
  String get pairingConfirm => '確認前會核對資訊';

  @override
  String get pairingManual => '改為輸入配對碼';

  @override
  String get pairingCodeHint =>
      '輸入另一台裝置顯示的 10 位配對碼，也可以貼上配對連結。配對碼有效期限以產生端顯示為準，過期請重新取得。';

  @override
  String get pairingReview => '下一步：核對資訊';

  @override
  String get pairingScanHint => '掃描另一台裝置顯示的 QR 碼，核對並確認後才會新增。';

  @override
  String get billingPrivacyPolicy => '隱私政策';

  @override
  String get billingTermsOfUse => '使用條款';

  @override
  String get accountDeleteTitle => '刪除帳號';

  @override
  String get accountDeleteDescription => '永久刪除你的帳號並在所有裝置登出。';

  @override
  String get accountDeleteConfirmBody =>
      '你的 OpenPlayX 帳號將永久刪除，所有裝置都會登出。如果仍有有效訂閱，請到原購買管道另外取消續訂。';

  @override
  String get accountDeleteConfirmAction => '確認永久刪除';

  @override
  String get accountDeleteSignInAgain => '為保護你的帳號，請重新登入這個帳號。登入後會立即永久刪除。';

  @override
  String get spacePasswordTitle => '空間密碼';

  @override
  String get spacePasswordSetup => '設定空間密碼';

  @override
  String get spacePasswordUnlock => '解鎖空間';

  @override
  String get spacePasswordChange => '變更空間密碼';

  @override
  String get spacePasswordHint =>
      '選填，至少 12 個字元。新裝置可用它解鎖支援同步的服務登入資訊。空間密碼不會傳送至伺服器。';

  @override
  String get spacePasswordUnlockHint => '輸入一次空間密碼，即可在本機使用已儲存的服務密碼。';

  @override
  String get spacePasswordConfirm => '確認空間密碼';

  @override
  String get spacePasswordPrevious => '目前的空間密碼';

  @override
  String get spacePasswordInvalid => '密碼不正確，或加密備份已變更。請再試一次。';

  @override
  String get spacePasswordLength => '請使用至少 12 個字元，且不超過 1,024 位元組（UTF-8）。';

  @override
  String get spacePasswordMismatch => '兩次輸入的密碼不一致。';

  @override
  String get spacePasswordForgot => '忘記空間密碼';

  @override
  String get spacePasswordReset => '重設空間密碼';

  @override
  String get spacePasswordResetWarning =>
      '重設會更換加密金鑰，已加密儲存的服務登入資訊須重新輸入。媒體庫和觀看紀錄會保留。請先重新登入已連結的電子郵件帳號。';

  @override
  String get spacePasswordLegacyMissing =>
      '這台裝置沒有原本的加密金鑰。請從已加入的裝置取得，或用已連結的電子郵件重設後，重新輸入服務登入資訊。';

  @override
  String get spacePasswordFailed => '請檢查網路後再試一次。如果密碼已在其他裝置上變更，請重新開啟此頁。';

  @override
  String get spacePasswordRemember =>
      '請記住此密碼，無需另外保存復原金鑰。若所有裝置都無法解鎖，可用已連結的電子郵件重設，再重新輸入服務登入資訊。';

  @override
  String get spacePasswordSpaceId => '空間 ID';

  @override
  String get spacePasswordRecoverHint =>
      '已連結電子郵件時，請用電子郵件登入。否則，請輸入空間 ID 和空間密碼。空間 ID 可在空間設定中查看。';

  @override
  String get spacePasswordLegacyRecovery => '舊版復原金鑰';

  @override
  String get spacePasswordSkip => '先不設定';

  @override
  String get spacePasswordSkipHint => '新裝置需逐一填寫服務密碼或存取權杖。本機可以記住。';

  @override
  String get extLocalToken => '本機存取權杖';

  @override
  String get extLocalTokenHint => '權杖只儲存在本機。使用這項服務時無需輸入空間密碼。';

  @override
  String get spacePasswordAnonymousSkipHint =>
      '若未連結電子郵件也未設定空間密碼，遺失所有已加入的裝置後就無法找回空間。之後可在空間設定中連結電子郵件。';

  @override
  String get sourceAuthentication => '身分驗證';

  @override
  String get sourceAccountAndPassword => '帳號和密碼';

  @override
  String sourceReuseSignInTitle(String host) {
    return '用已儲存的登入連線至 $host？';
  }

  @override
  String get sourceReuseSignInHelp =>
      '位址換成了另一台主機，或連線方式變了。確認它仍是你自己的伺服器後，可以直接沿用原來的登入；不確定時請重新輸入密碼。';

  @override
  String get sourceReuseSignInUse => '沿用原來的登入';

  @override
  String get sourceReuseSignInAgain => '重新輸入密碼';

  @override
  String get errPasswordForNewAddress => '這個位址沒有可沿用的登入，請輸入密碼後再連線。';

  @override
  String get sourceGuestAccess => '訪客存取';

  @override
  String get sourceAddressDnsFailed => '無法解析此主機名稱。請檢查拼寫，或改用伺服器 IP 位址。';

  @override
  String get sourceAddressProtocolMismatch => '此位址未依選取的來源類型回應。請檢查位址和連接埠。';

  @override
  String get sourceSftpFingerprint => 'SSH 主機金鑰指紋（選填）';

  @override
  String get sourceSftpFingerprintInvalid => '請輸入 OpenSSH 格式的 SHA256 主機金鑰指紋。';

  @override
  String get sourceSftpFingerprintMismatch => 'SSH 主機金鑰與已設定的指紋不符。請確認伺服器身分。';

  @override
  String get flowNext => '繼續';

  @override
  String get flowDetails => '瞭解詳情';

  @override
  String get flowEmailTitle => '你的電子郵件是什麼？';

  @override
  String get flowEmailHint => '我們會寄送驗證碼到你的信箱。';

  @override
  String get flowCodeTitle => '查看驗證碼郵件';

  @override
  String get flowAccountTitle => '設定登入密碼';

  @override
  String get flowAccountHint => '至少 12 個字元，用於登入帳號。';

  @override
  String get flowSyncTitle => '要同步服務密碼嗎？';

  @override
  String get flowSyncHint => '用於在新裝置復原空間並解鎖已儲存的服務憑證，與電子郵件登入密碼用途不同。';

  @override
  String get flowEnableSync => '開啟密碼同步';

  @override
  String get flowNewTitle => '設定空間密碼';

  @override
  String get flowNewHint => '至少 12 個字元。用於空間復原與換裝置解鎖，與電子郵件登入密碼不同。';

  @override
  String get flowConfirmTitle => '再輸入一次';

  @override
  String get flowConfirmHint => '再輸入一次剛設定的空間密碼。';

  @override
  String get flowUnlockTitle => '解鎖已儲存的服務密碼';

  @override
  String get flowUnlockHint => '這台裝置只需解鎖一次。';

  @override
  String get flowCurrentTitle => '輸入目前的空間密碼';

  @override
  String get flowCurrentHint => '確認目前的密碼後，即可設定新密碼。';

  @override
  String get flowResetTitle => '重新開始密碼同步？';

  @override
  String get flowResetHint => '服務密碼須重新輸入。媒體庫和觀看紀錄會保留。';

  @override
  String get flowResetContinue => '繼續驗證帳號';

  @override
  String get flowResetVerify => '驗證電子郵件帳號';

  @override
  String get flowResetVerifyHint => '輸入帳號的登入密碼。';

  @override
  String get flowSpaceIdTitle => '輸入空間 ID';

  @override
  String get flowSpaceIdHint => '可在原裝置的空間設定中找到。';

  @override
  String get flowPasswordSaved => '已開啟密碼同步';

  @override
  String get flowPasswordChanged => '已變更空間密碼';

  @override
  String get flowPasswordReset => '已重設空間密碼';

  @override
  String get flowPasswordUnlocked => '這台裝置已解鎖';

  @override
  String get flowAnonymousWarning =>
      '若先不設定密碼，請保留一台已加入的裝置。沒有連結電子郵件也沒有密碼時，遺失所有裝置就無法找回空間。';

  @override
  String get flowNotNow => '稍後再說';

  @override
  String flowStep(int current, int total) {
    return '第 $current 步，共 $total 步';
  }

  @override
  String get flowSyncOff => '密碼同步已關閉';

  @override
  String get flowSyncOn => '密碼同步已開啟';

  @override
  String get flowDeviceLocked => '在這台裝置上解鎖';

  @override
  String get spaceHomeIdentity => '我的空間';

  @override
  String get spaceHomeDaily => '在裝置上使用';

  @override
  String get spaceHomeManage => '管理空間';

  @override
  String get spaceHomeDevicesHint => '查看已加入空間的裝置';

  @override
  String get spaceHomeMediaHint => '選擇要共享的媒體來源，瀏覽共享媒體';

  @override
  String get spaceHomeRemoteHint => '管理家中 Connector、已發布服務和 Relay 用量';

  @override
  String get spaceHomeAccountHint => '管理電子郵件和登入';

  @override
  String get spaceRemotePurpose => '外出時也能存取家中的服務';

  @override
  String get spaceRemoteHint => '先綁定家中的 Connector，再使用它發布的服務。';

  @override
  String get spaceConnectorMeaning => 'Connector 連接家中的服務';

  @override
  String get spaceConnectorMeaningHint => '將家中的 NAS 等服務加入空間。';

  @override
  String get spaceRelayMeaning => 'Relay 提供遠端連線';

  @override
  String get spaceRelayMeaningHint => '轉送 App 與 Connector 之間的連線，節點會自動選擇。';

  @override
  String get spaceRemoteEmpty => '還未連接家中裝置';

  @override
  String get spaceRemoteEmptyHint => '依下方步驟在家中電腦或 NAS 上安裝並綁定 Connector。';

  @override
  String get spaceDiagramPhone => '你的手機';

  @override
  String get spaceDiagramForward => '遠端轉送';

  @override
  String get spaceDiagramHome => '家中';

  @override
  String get spaceDiagramConnect => '連接服務';

  @override
  String get spaceDiagramServices => '家中的服務';

  @override
  String get spaceDiagramAutomatic => '自動選擇 Relay 節點';

  @override
  String get spaceDiagramAccessible =>
      '手機 App 透過 Relay 連接家中的 Connector，讓你存取檔案或使用下載服務。Relay 節點會自動選擇。';

  @override
  String get spaceDiagramExamples => '檔案 / 影音 / 下載';

  @override
  String get spaceConnectorDownload => '下載並安裝 Connector';

  @override
  String get spaceConnectorDownloadStep => '1. 下載並安裝 Connector';

  @override
  String get spaceConnectorBindStep => '2. 綁定到此空間';

  @override
  String get spaceConnectorDownloadFailed => '無法開啟下載頁面，請稍後重試。';

  @override
  String get spaceConnectorAdd => '新增 Connector';

  @override
  String get spaceAddDeviceHint => '掃描新裝置上顯示的 QR 碼。';

  @override
  String get spaceReviewDevice => '核對加入請求';

  @override
  String get spaceDeviceGroupQuestion => '這台裝置要使用哪個觀看組？';

  @override
  String get spaceDeviceNewGroup => '建立觀看組';

  @override
  String get spaceDeviceConfirm => '確認並加入裝置';

  @override
  String get spaceDeviceApproved => '已核准，新裝置將自動加入。';

  @override
  String get syncSpaceJoining => '已獲核准，正在設定這台裝置…';

  @override
  String get spacePairingUnavailable => '這個請求已失效。請在新裝置上取得新的配對碼。';

  @override
  String get spacePairingKeyMismatch => 'QR 碼與加入請求不符。請在新裝置上取得新的配對碼。';

  @override
  String get spaceRemoteStatusUnavailable => '無法取得 Connector 狀態';

  @override
  String get spaceRemoteNoPublishedServices => '沒有啟用中的服務';

  @override
  String get spaceRemoteServicesPublished => '家中服務已發布';

  @override
  String get spaceRemotePublishedHint => '可切換到外部網路試用已發布的服務，確認遠端存取。';

  @override
  String get spaceRemoteSetupTitle => '設定 Connector';

  @override
  String get spaceRemoteInstallStepHint => '在家中常開的裝置上安裝並啟動 Connector。';

  @override
  String get spaceRemoteBindStepHint => '掃描 Connector 顯示的 QR 碼，或輸入配對碼。';

  @override
  String get spaceRemotePublishStep => '3. 發布服務';

  @override
  String get spaceRemotePublishStepHint =>
      '在 Connector 管理頁新增並啟用要共享的服務，然後重新整理此頁。';

  @override
  String get spaceRemoteHowItWorks => '如何使用遠端存取';

  @override
  String get spaceRemoteMediaAccess => '媒體存取';

  @override
  String get spaceRemoteMediaAccessHint =>
      '照常從媒體庫播放。可直連時優先直連，需要時透過 Relay 存取已發布的媒體來源。';

  @override
  String get spaceRemoteServiceAccess => 'API / MCP 服務';

  @override
  String get spaceRemoteServiceAccessHint =>
      '在「設定 → 外掛 → MCP 擴充」中查看已發布的 MCP 服務並檢查連線。';

  @override
  String get spaceRemoteOtherServices => '其他已發布服務';

  @override
  String get spaceRemoteConnectorStatus => 'Connector 狀態';

  @override
  String get spaceRemoteNoRelayReport => '尚無 Relay 連線回報。';

  @override
  String spaceRemoteLastRelayReport(String time) {
    return '最近一次 Relay 回報於 $time';
  }

  @override
  String get diagTitle => '診斷';

  @override
  String get diagHealth => '系統健康';

  @override
  String get diagChecking => '正在檢查…';

  @override
  String diagIssues(int count) {
    return '$count 項需要留意';
  }

  @override
  String get diagNoIssues => '已驗證項目未發現異常';

  @override
  String get diagNoVerifiedIssues => '尚無已驗證的結果';

  @override
  String diagLastChecked(String time) {
    return '最近檢查：$time';
  }

  @override
  String diagLastSync(String time) {
    return '最近嘗試同步：$time';
  }

  @override
  String get diagPlaybackIssue => '播放與存取';

  @override
  String get diagSources => '媒體來源';

  @override
  String get diagSync => '空間同步';

  @override
  String get diagPlayerStorage => '播放器與儲存空間';

  @override
  String get diagExternal => 'AI 與外部服務';

  @override
  String get diagHealthy => '正常';

  @override
  String get diagAttention => '需留意';

  @override
  String get diagUnavailable => '無法使用';

  @override
  String get diagUnconfigured => '未設定';

  @override
  String get diagUnknown => '未知';

  @override
  String get diagRecorded => '根據此裝置可用的最近狀態判斷。';

  @override
  String get diagUnchecked => '尚未驗證目前狀態。';

  @override
  String get diagTimeout => '檢查逾時，可以重試或檢查連線設定。';

  @override
  String get diagCheckFailed => '暫時無法確認原因。';

  @override
  String get diagAccessDenied => '存取遭拒，請檢查來源權限或重新授權。';

  @override
  String get diagFileMissing => '找不到要開啟的媒體。';

  @override
  String get diagNoRoute => '目前的連線路徑無法使用。';

  @override
  String get diagSyncPending => '此裝置仍有變更等待同步。';

  @override
  String get diagSyncFailed => '上次同步回報了異常。';

  @override
  String get diagSpaceKey => '請先在此裝置解鎖空間，再同步受保護的資料。';

  @override
  String get diagProfile => 'Relay 設定載入失敗或已過期。';

  @override
  String get diagRelayConfigured => '已設定 Relay 路徑，尚未驗證目前的連線狀態。';

  @override
  String get diagPaymentIssue => '訂閱回報了付款問題。';

  @override
  String get diagLowDisk => '裝置可用儲存空間不足。';

  @override
  String get diagUnknownDisk => '此裝置支援播放，暫時無法讀取可用空間。';

  @override
  String get diagUnsupportedPlayer => '此裝置沒有支援的播放引擎。';

  @override
  String get diagFolderReachable => '已用目前權限成功讀取來源資料夾。';

  @override
  String diagConfiguredCount(int count) {
    return '已設定 $count 項';
  }

  @override
  String diagPending(int count) {
    return '待同步 $count 項';
  }

  @override
  String diagDisk(String amount) {
    return '裝置可用空間：$amount GB';
  }

  @override
  String diagQuota(String amount) {
    return 'Relay 剩餘額度：$amount GB';
  }

  @override
  String get diagSourceHint => '支援的直連來源可以檢查資料夾。遠端與雲端來源使用最近記錄的狀態。';

  @override
  String get diagCheckFolder => '驗證';

  @override
  String get diagRetrySync => '重試同步';

  @override
  String get diagOpenSettings => '開啟相關設定';

  @override
  String get diagTechnical => '技術詳細資料';

  @override
  String get diagReport => '報告與意見回饋';

  @override
  String get diagReportHint => '預覽、複製或附加診斷報告。';

  @override
  String get diagReportPreview => '預覽報告';

  @override
  String get diagPrivacy => '報告包含檢查結果與時間，不含來源名稱、路徑、位址、憑證及媒體內容。';

  @override
  String get diagEnvironment => '包含應用程式與系統版本';

  @override
  String get diagSaveReport => '儲存 JSON 報告';

  @override
  String get diagExportFailed => '無法匯出報告，請重試。';

  @override
  String get diagFeedbackPrivacy =>
      '按下傳送後，OpenPlayX 會傳送你的留言與選取的報告。請勿在留言中填寫私人資料。';

  @override
  String get diagReproSteps => '重現步驟（選填）';

  @override
  String get diagAttach => '附加診斷報告';

  @override
  String diagLastObserved(String time) {
    return '最近一次 Relay 回報：$time';
  }

  @override
  String get diagConnectorReported => 'Connector 曾回報使用的 Relay 節點，尚未驗證目前的連線狀態。';

  @override
  String get diagRecheckMedia => '重新檢查此媒體';

  @override
  String get diagRetryPlayback => '返回並重試播放';

  @override
  String get diagMediaAccess => '檔案存取';

  @override
  String get diagDirectPath => '直連路徑';

  @override
  String get diagRelayPath => 'Relay 路徑';

  @override
  String get diagDecoder => '解碼';

  @override
  String get diagFileReachable => '來源已列出此檔案，或裝置已開啟本機檔案。';

  @override
  String get diagDirectReachable => '直連端點已回應，身分與配對紀錄一致。';

  @override
  String get diagDirectUnavailable => '此裝置未能驗證直連端點。';

  @override
  String get diagRelayEntryReachable => 'Relay 入口已通過 TLS 檢查，媒體存取仍待驗證。';

  @override
  String get diagRelayEntryUnavailable => '無法連線或驗證 Relay 入口。';

  @override
  String get diagConnectorRecent => 'Connector 最近回報了 Relay 節點。';

  @override
  String get diagConnectorStale =>
      '有 Connector 一段時間未回報 Relay 節點。如果播放受影響，請檢查伺服器。';

  @override
  String get diagSyncConflict => '設定變更發生衝突，請前往空間同步查看並處理。';

  @override
  String get diagCodecUnverified => '需要在播放器中開啟此媒體，才能驗證編碼相容性。';

  @override
  String get diagCompatibilityTried => '播放器已嘗試備用解碼引擎。';

  @override
  String get diagProtectedMedia => '此媒體需要音樂光碟，或使用了播放器不支援的版權保護。';

  @override
  String get diagExternalVerified => '模型目錄或工具清單已確認設定的能力。';

  @override
  String get diagExternalIncompatible => '服務已回應，但模型目錄或工具清單與設定不符。';

  @override
  String get diagNetworkUnavailable => '目前的連線無法存取來源。';

  @override
  String get diagCodecs => '偵測到的編碼';

  @override
  String get diagCodecIdentified => '已從檔案中繼資料辨識編碼，仍需由播放器驗證能否解碼。';

  @override
  String get remotePlatformForgotPassword => '忘記密碼？';

  @override
  String get remotePlatformForgotPasswordHelp =>
      '暫不支援在應用程式內重設帳號密碼。如已連結 Google 或 Apple 帳號，可直接使用第三方登入；如需復原空間，也可以透過已有裝置掃碼加入，或使用空間密碼或復原金鑰找回。';

  @override
  String get remotePlatformEmailAlreadyRegistered => '此電子郵件已註冊，你可以直接切換到登入。';

  @override
  String get remotePlatformSwitchToLogin => '前往登入';

  @override
  String get syncFailureUnavailable => '暫時無法連線至同步服務，請檢查網路後重試。本機快取資料已保留。';

  @override
  String get syncFailureNetwork => '同步時網路連線失敗，請檢查網路後重試。';

  @override
  String get syncFailureStorageFull =>
      '空間的雲端儲存已滿，暫時無法同步新的變更。變更已儲存在本機，有可用容量後會自動同步。';

  @override
  String get syncFailureAuth => '同步登入狀態已失效，請重新登入或重新驗證此裝置。';

  @override
  String get syncContinueLocal => '繼續使用本機/快取媒體';

  @override
  String get spaceNotJoinedStatus => '未加入空間';

  @override
  String get pairingApproveAdminRequired =>
      '僅空間管理員可以新增裝置。請在管理員裝置上掃碼核准，或聯絡空間管理員操作。';

  @override
  String get pairingScanUnsupportedTv => '電視裝置不支援相機掃碼，請在下方手動輸入配對碼。';

  @override
  String get pairingScanUnsupportedPlatform => '目前平台不支援相機掃碼，請在下方手動輸入配對碼。';

  @override
  String get pairingScanErrorPermission =>
      '未取得相機權限。請在系統設定中允許相機存取，或使用下方「從相簿辨識 QR 碼」，也可返回手動輸入配對碼。';

  @override
  String get pairingScanErrorUnsupported =>
      '目前裝置或模擬環境沒有可用相機。可使用下方「從相簿辨識 QR 碼」，或返回手動輸入配對碼。';

  @override
  String get pairingScanBackToManual => '返回手動輸入配對碼';

  @override
  String get syncCoverageSummaryAutoTitle => '會自動同步';

  @override
  String get syncCoverageSummaryAutoBody =>
      '網路共用資料夾與媒體伺服器（Jellyfin、Emby、Plex）的連線資訊、加密憑證、媒體庫，以及同一觀看組的觀看紀錄。';

  @override
  String get syncCoverageSummaryReloginTitle => '需在各裝置重新登入';

  @override
  String get syncCoverageSummaryReloginBody =>
      '雲端硬碟來源會同步帳號與資料夾設定，但登入授權不會同步，需在每台裝置單獨登入。';

  @override
  String get syncCoverageSummaryLocalTitle => '僅保留在本機';

  @override
  String get syncCoverageSummaryLocalBody => '本機資料夾與本機檔案不會上傳或同步到其他裝置。';

  @override
  String get syncCoverageDetailsTitle => '查看完整同步對照表與說明';

  @override
  String get syncSpaceRolesPending => '待同步確認';

  @override
  String get spaceRemotePlainIntro =>
      '在外面也能存取家中的影片與媒體庫。按以下步驟完成後，外出時即可自動連線至家中媒體。';

  @override
  String get spaceRemoteStepDone => '已完成';

  @override
  String get spaceRemoteStepPending => '待完成';

  @override
  String get spaceRemoteBindDoneHint => '已綁定到目前空間，如需新增更多裝置可再次綁定。';

  @override
  String get removeSource => '移除來源';

  @override
  String removeSourceTitle(String name) {
    return '移除來源「$name」？';
  }

  @override
  String get removeSourceWillClearTitle => '從應用程式移除';

  @override
  String get removeSourceWillKeepTitle => '原始檔案不受影響';

  @override
  String removeSourceClearConnectionItems(int fileSources) {
    String _temp0 = intl.Intl.pluralLogic(
      fileSources,
      locale: localeName,
      other: '連線、登入資訊，以及 $fileSources 個資料夾的媒體庫紀錄。',
      zero: '連線與登入資訊。',
    );
    return '$_temp0';
  }

  @override
  String removeSourceActiveWorkNote(int playing, int running) {
    return '正在進行的 $playing 項播放和 $running 項任務會正常完成。';
  }

  @override
  String removeSourceClearFileSourceItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項的媒體庫紀錄與觀看進度。',
      zero: '此資料夾的媒體庫紀錄。',
    );
    return '$_temp0';
  }

  @override
  String get removeSourceKeepFilesDetail => '不會刪除任何原始影片或檔案。';

  @override
  String get sourceCommonSection => '常用來源';

  @override
  String get scopeOverlapTitle => '資料夾範圍存在重疊';

  @override
  String scopeOverlapExact(String name, String path) {
    return '此資料夾已加入媒體庫，名稱為「$name」（$path）。';
  }

  @override
  String scopeOverlapCoveredBy(String name, String path) {
    return '所選子資料夾已被媒體庫中的上層資料夾「$name」（$path）涵蓋。';
  }

  @override
  String scopeOverlapCovers(String name, String path) {
    return '所選上層資料夾包含已加入媒體庫的子資料夾「$name」（$path）。';
  }

  @override
  String scopeOverlapMore(int count) {
    return '另有 $count 個重疊資料夾';
  }

  @override
  String get scopeOverlapReuse => '沿用既有資料夾';

  @override
  String get scopeOverlapAdjust => '調整選擇';

  @override
  String get scopeOverlapContinue => '繼續匯入';

  @override
  String get scanProgressTitle => '正在掃描資料夾';

  @override
  String get scanProgressDoneTitle => '掃描完成';

  @override
  String get scanProgressFailedTitle => '掃描失敗';

  @override
  String get scanProgressScanningHint => '掃描發現的影片會陸續出現，你可以現在開始瀏覽或在背景繼續。';

  @override
  String get scanProgressDoneEmptyHint => '此資料夾中尚未找到支援的影片檔案。';

  @override
  String get scanProgressStartBrowsing => '開始瀏覽';

  @override
  String get scanProgressContinueInBackground => '在背景繼續';

  @override
  String get localChangeFolder => '更換資料夾';

  @override
  String get localSelectedFolderLabel => '已選擇資料夾';

  @override
  String get localFolderPickCancelled => '已取消選擇資料夾，可點擊上方按鈕重新選擇。';

  @override
  String get localFolderPermissionDenied => '未取得資料夾存取權限，請在系統設定中授權後重試。';

  @override
  String get localFolderNoVideos => '此資料夾中尚未找到支援的影片檔案，可更換其他資料夾或稍後再放入影片。';

  @override
  String get cloudSignInHelpOneDrive =>
      '僅讀取檔案，授權後可在下方選擇根目錄。若要完全中斷與 OneDrive 的連線，還需到 Microsoft 帳號權限頁面移除此應用程式。';

  @override
  String get cloudSignInHelpGoogleDrive =>
      '僅讀取 Google Drive 檔案，授權後可在下方選擇根目錄。如需完全撤銷授權，還需到 Google 帳號權限頁面移除此應用程式。';

  @override
  String get cloudSignInHelpDropbox =>
      '僅讀取 Dropbox 檔案，授權後可在下方選擇根目錄。如需完全撤銷授權，還需到 Dropbox「已連結的應用程式」設定中移除此應用程式。';

  @override
  String get cloudDisconnectHelpOneDrive =>
      '移除這個來源及其影視庫記錄，並清除本機的登入狀態；正在播放的內容會停止，雲端硬碟裡的檔案不受影響。還需在 Microsoft 帳號權限頁面移除此應用程式，以解除平台授權。';

  @override
  String get cloudDisconnectHelpGoogleDrive =>
      '移除這個來源及其影視庫記錄，並清除本機的登入狀態；正在播放的內容會停止，雲端硬碟裡的檔案不受影響。還需在 Google 帳號權限頁面移除此應用程式，以解除平台授權。';

  @override
  String get cloudDisconnectHelpDropbox =>
      '移除這個來源及其影視庫記錄，並清除本機的登入狀態；正在播放的內容會停止，雲端硬碟裡的檔案不受影響。還需在 Dropbox「已連結的應用程式」設定中移除此應用程式，以解除平台授權。';

  @override
  String get cloudAuthStatusUnauthorized => '未授權';

  @override
  String get cloudAuthStatusAuthorizing => '授權中…';

  @override
  String get cloudAuthStatusAuthorized => '已授權';

  @override
  String get cloudAuthStatusExpired => '授權已過期或已撤銷';

  @override
  String get cloudReauthorizeAction => '重新授權';

  @override
  String cloudAuthorizedAccount(String account) {
    return '目前帳號：$account';
  }

  @override
  String get cloudFolderSelectPrompt => '授權成功！請在下方選擇要瀏覽的資料夾，或直接儲存以使用全部檔案。';

  @override
  String get cloudUseAllFiles => '使用全部檔案（根目錄）';

  @override
  String get webdavPresetRequiredAccountHelp => '必填，請填寫該雲端硬碟的 WebDAV 帳號。';

  @override
  String get webdavPresetRequiredPasswordHelp => '必填，請填寫 WebDAV 應用程式密碼。';

  @override
  String webdavPresetUrlExample(String url) {
    return 'URL 範例：$url';
  }

  @override
  String get webdavPresetCredentialsRequired => '請填寫 WebDAV 使用者名稱和密碼。';

  @override
  String get s3AccessModeLabel => '存取方式';

  @override
  String get s3ModeCredentials => '憑證存取';

  @override
  String get s3ModePublic => '公開存取';

  @override
  String get s3ModeCredentialsHelp =>
      '需要填寫 Access Key ID 與 Secret Access Key 進行請求簽章。';

  @override
  String get s3ModePublicHelp => '適用於公開可讀的儲存貯體，無需填寫也不會傳送存取金鑰。';

  @override
  String get s3AccessKeyHelp => '必填，存取金鑰 ID，用於識別帳號或存取身分。';

  @override
  String get s3SecretKeyHelp => '私有存取金鑰，用於請求簽章（必填）。';

  @override
  String get s3AccessKeyRequired => '請填寫 Access Key ID。';

  @override
  String get s3SecretKeyRequired => '請填寫 Secret Access Key。';

  @override
  String get plexSignedInAccount => '已登入 Plex 帳號';

  @override
  String get plexConnectDisabledSignIn => '請先登入 Plex 帳號並取得伺服器清單後，再點擊連線。';

  @override
  String get plexConnectDisabledSelectServer => '請在上方選擇一台 Plex 伺服器後，再點擊連線。';

  @override
  String get plUnmute => '取消靜音';

  @override
  String get plErrorNetworkTitle => '網路連線中斷或逾時';

  @override
  String get plErrorNetworkHint => '請檢查網路連線或伺服器狀態後重試。';

  @override
  String get plErrorAuthTitle => '登入已失效或無存取權限';

  @override
  String get plErrorAuthHint => '請重新登入該來源，或檢查檔案存取權限。';

  @override
  String get plErrorNotFoundTitle => '找不到此檔案';

  @override
  String get plErrorNotFoundHint => '檔案可能已被移動、重新命名或刪除，請返回詳情切換來源。';

  @override
  String get plErrorFormatTitle => '不支援此格式或編碼';

  @override
  String get plErrorFormatHint => '目前播放器無法解碼該格式，可嘗試切換版本或執行診斷。';

  @override
  String get plErrorFallbackHint => '你可以重試播放、返回詳情切換來源，或執行播放診斷。';

  @override
  String get plErrorBackToDetail => '返回詳情';

  @override
  String get extVideoSearchEntry => '外部影片搜尋';

  @override
  String get extDownloadTasksTitle => '影片下載任務';

  @override
  String get extDownloadTasksEmpty => '尚無影片下載任務';

  @override
  String get extCreateDownloadTask => '建立下載任務';

  @override
  String get extTransferAwaitingPath => '傳輸已完成，等待可存取路徑';

  @override
  String get extTransferPlayNow => '立即播放';

  @override
  String get extTransferAddToLibrary => '加入媒體庫';

  @override
  String get extTransferViewDetails => '檢視詳情';

  @override
  String get extTransferTargetSource => '目標來源';

  @override
  String get extTransferTargetFolder => '儲存位置';

  @override
  String extTransferLeftover(String path) {
    return '伺服器上留下了未傳完的檔案：$path';
  }

  @override
  String get aiStageConnecting => '連線中';

  @override
  String get aiStageDownloading => '下載中';

  @override
  String get aiStageWriting => '寫入中';

  @override
  String get aiStageComplete => '已完成';

  @override
  String get assistantAdvancedSettingsHint => '對話模型與語音轉錄分別獨立設定，互不影響。';

  @override
  String get advancedModeCloud => '目前：雲端服務';

  @override
  String advancedModeCustom(String model) {
    return '目前：自訂 API · $model';
  }

  @override
  String get aiTabCustomApi => '自訂 API';

  @override
  String get aiEnableCustomApi => '啟用自訂 API';

  @override
  String get aiSettingsApplied => '已儲存並生效。';

  @override
  String get statusBuiltInSupported => '內建支援';

  @override
  String get statusInstanceConfigured => '連線已設定';

  @override
  String get statusNoInstanceConfigured => '未設定連線';

  @override
  String get statusCurrentlyAvailable => '目前可用';

  @override
  String get plgLocalModelNotInstalled => '尚未安裝本機模型';

  @override
  String get plgInstallOrConfigure => '安裝或設定';

  @override
  String get asrProtocolOpenAiHint =>
      '必填：服務位址、模型。相容 OpenAI /audio/transcriptions API（自建服務可不填權杖）。';

  @override
  String get asrProtocolOpenPlayXHint =>
      '必填：服務位址、模型。使用 OpenPlayX /v1/capabilities 與 /v1/transcription-jobs API。';

  @override
  String get asrServiceModelRequired => '請填寫模型名稱。';

  @override
  String get asrServiceLanguageInvalid => '語言請填寫 auto 或 2-3 位語言代碼（如 zh、en）。';

  @override
  String get asrServiceTestOk => '連線測試通過，儲存後生效。';

  @override
  String get asrServiceTestUnauthorized => '驗證失敗，請檢查存取權杖。';

  @override
  String get asrServiceTestModelMissing => '服務已連線，但未找到所填模型。';

  @override
  String get asrServiceTestUnreachable => '無法連線到服務，請檢查位址與網路。';

  @override
  String get asrServiceTestTimeout => '連線逾時，請稍後重試。';

  @override
  String get asrServiceTestTlsFailed => 'TLS 憑證驗證失敗。';

  @override
  String get asrServiceTestFailed => '連線測試失敗，請檢查協定、位址與憑證。';

  @override
  String get asrModeReady => '就緒';

  @override
  String get asrModeNeedDownload => '需下載模型';

  @override
  String get asrModeNeedConfig => '需設定服務';

  @override
  String get pluginSetupSteps => '設定步驟';

  @override
  String get tmdbGoogleSignIn => '1. 使用 Google 登入 TMDB';

  @override
  String get tmdbGoogleSignInHint => '在瀏覽器登入後返回本頁。已登入可略過此步。';

  @override
  String get tmdbRequestToken => '2. 申請並複製權杖';

  @override
  String get tmdbRequestTokenHint =>
      '開啟 TMDB 的 API 設定，申請後複製 API Read Access Token。';

  @override
  String get tmdbPasteToken => '3. 貼上並驗證權杖';

  @override
  String get tmdbPasteTokenHint => '貼到上方「TMDB 讀取存取權杖」輸入欄，再點選「驗證並儲存」。';

  @override
  String get tmdbTabCustomToken => '自訂權杖（直連）';

  @override
  String get tmdbEnableCustomToken => '啟用自訂權杖';

  @override
  String get followSystemOrientationDescription =>
      '關閉後，開始播放時維持目前螢幕方向而不隨裝置自動旋轉，仍可在播放器內手動切換橫直向。修改後立即生效（手動切換後本次播放維持手動方向）。';

  @override
  String get videoCacheEmptyHint => '目前無快取，無需清理。';

  @override
  String videoCacheClearedDetail(String freed, String remaining) {
    return '已釋放 $freed，目前剩餘 $remaining。';
  }

  @override
  String get subtitleDefaultLanguageDescription =>
      '僅影響字幕自動選擇，與 App 介面語言相互獨立。「跟隨系統」依裝置系統語言比對；若無對應字幕，依序退回至強制字幕或預設字幕，否則關閉字幕。';

  @override
  String get subtitleSizePreviewLabel => '效果預覽';

  @override
  String get subtitleSizePreviewSample => '字幕大小即時預覽 · Subtitle Preview';

  @override
  String get updateAppTitle => '應用程式更新';

  @override
  String get updateNotChecked => '點擊檢查是否有可用更新。';

  @override
  String get userFeedbackContextTitle => '診斷資訊';

  @override
  String get userFeedbackDraftRestored => '已保留未提交草稿，提交成功後將自動清空。';

  @override
  String get diagHealthyWithOthers => '已檢查項目正常，另有未檢查或未設定項目。';

  @override
  String get diagNoCheckedItems => '尚無已驗證的正常項目，存在未檢查或未設定項目。';

  @override
  String diagCountHealthy(int count) {
    return '正常 $count';
  }

  @override
  String diagCountIssues(int count) {
    return '異常 $count';
  }

  @override
  String diagCountUnknown(int count) {
    return '未檢查 $count';
  }

  @override
  String diagCountUnconfigured(int count) {
    return '未設定 $count';
  }

  @override
  String get diagVerifyAllSources => '驗證全部來源';

  @override
  String diagVerifyingSourcesProgress(int completed, int total) {
    return '正在驗證 $completed/$total…';
  }

  @override
  String get diagExternalServices => '已設定的外部服務';

  @override
  String get remotePlatformLoginOrRegister => '電子郵件登入或註冊';

  @override
  String get remotePlatformNetworkRetry => '網路連線失敗，請檢查網路後重試。';

  @override
  String syncSpaceExpiresIn(String remaining) {
    return '配對碼將在 $remaining 後過期，現有裝置確認前不會共享資料。';
  }

  @override
  String get syncSpaceExpiresFallback => '配對碼限時有效，現有裝置確認前不會共享資料。';

  @override
  String get welcomeSyncRecoveryTitle => '恢復空間同步';

  @override
  String get welcomeSyncRecoveryAction => '重試同步恢復';

  @override
  String get spacePasswordSpaceIdRequired => '請輸入空間 ID。';

  @override
  String get sourceVerifyAction => '驗證';

  @override
  String get sourceRepairAction => '修復';

  @override
  String get browseFullPathTitle => '完整路徑';

  @override
  String get browseViewFullPath => '檢視完整路徑';

  @override
  String get savedConnectionIndexOnlyHelp =>
      '點擊已儲存連線以選擇資料夾。掃描僅建立媒體索引，不會下載或改動原檔案。';

  @override
  String scanScopeCurrentTarget(String path) {
    return '目前目標路徑：$path';
  }

  @override
  String get smbUnsupportedPortInline =>
      '目前僅支援 SMB 標準 445 連接埠，請移除自訂連接埠。範例：192.168.1.10 或 smb://192.168.1.10/Movies。';

  @override
  String get remoteRelayLastCheck => 'Relay 狀態檢查';

  @override
  String remoteRelayLastCheckedAt(String time) {
    return '最近檢查：$time';
  }

  @override
  String get remoteRelayNotChecked => '尚未檢查，點擊重新整理以檢查 Relay 狀態。';

  @override
  String get remoteRelayUnconfigured => '尚未設定 Relay。';

  @override
  String get remoteRelayCheckFailed => '檢查失敗，請重新整理重試。';

  @override
  String billingRelayRemaining(String amount) {
    return '剩餘 $amount GB';
  }

  @override
  String get homeSyncOfflineLocalEmpty => '目前無法同步媒體庫，空間設定已保留。你可以先選擇本機影片檔案播放。';

  @override
  String get librarySearchNoResultsHint => '請嘗試更換關鍵字，或清除搜尋以瀏覽目前媒體庫。';

  @override
  String get libraryBrowseAllMovies => '所有電影';

  @override
  String get libraryBrowseAllShows => '所有影集';

  @override
  String get libraryBrowseUnwatched => '未觀看';

  @override
  String get libraryBrowseByGenre => '依類型';

  @override
  String get libraryBrowseByYear => '依年份';

  @override
  String get libraryBrowseSearch => '搜尋';

  @override
  String get libraryBrowseByScore => '依評分';

  @override
  String get libraryBrowseByAge => '依年齡分級';

  @override
  String get libraryBrowseAllAges => '全年齡';

  @override
  String get librarySearchClear => '清除搜尋';

  @override
  String get detailPlayFromBeginning => '從頭播放';

  @override
  String get extDownloadConfirmTitle => '確認下載任務';

  @override
  String get extDownloadTargetVideo => '目標影片';

  @override
  String get extDownloadSummary => '任務摘要';

  @override
  String get extDownloadSubmit => '開始下載';

  @override
  String get extDownloadCreateFailed => '建立下載任務失敗，請檢查設定後重試。';

  @override
  String get extStatusNeedsAuth => '需要授權';

  @override
  String get extStatusConnectFailed => '連線失敗';

  @override
  String get extStatusUnknown => '狀態未知';

  @override
  String get aiToolsExpandDetails => '展開查看 AI 工具進階資訊說明';

  @override
  String get aiToolsCollapseDetails => '收合 AI 工具進階資訊說明';

  @override
  String detailViewAllSeasonEpisodes(String season, int count) {
    return '查看$season全部 $count 集';
  }

  @override
  String get aiTestBeforeSaveHint => '可先測試連線，測試不會自動儲存；確認通過後請點擊儲存使其生效。';

  @override
  String get statusConnectionUnverified => '連線待驗證';

  @override
  String get diagSourceNotVerified => '尚未驗證 · 點擊驗證檢查連線';

  @override
  String get diagSourceNotVerifiedRemote => '尚未驗證 · 遠端/雲端來源將在下次存取時記錄結果';

  @override
  String get diagSourceLastOk => '上次存取正常 · 本次尚未重新驗證';

  @override
  String get diagSourceLastFailed => '上次連線失敗 · 點擊驗證重新檢查';

  @override
  String diagBatchVerifySummary(int healthy, int issues) {
    return '上次批次驗證：$healthy 項正常，$issues 項異常';
  }

  @override
  String get plPrefBack => '倒退時間';

  @override
  String get plPrefForward => '快轉時間';

  @override
  String get plPrefDoubleTap => '點兩下畫面左右兩側';

  @override
  String get plPrefSameAsButtons => '與按鈕相同';

  @override
  String get plPrefSwipe => '畫面滑動手勢';

  @override
  String get plPrefNormalizeLoudness => '自動均衡音量';

  @override
  String get plPrefNormalizeLoudnessHint => '分析完成後，讓支援的音軌聽起來更接近。';

  @override
  String get plVolumeLeveling => '音量均衡';

  @override
  String get plVolumeLevelingStandard => '標準';

  @override
  String get plVolumeLevelingStrong => '強';

  @override
  String get plVolumeLevelingHint => '調大輕聲對白、壓低突發音效，適合夜間看片。音樂和音訊直通時自動停用。';

  @override
  String get plVolumeLevelingBypassed => '目前為音樂或音訊直通，已自動停用。';

  @override
  String get plPrefSwipeHint => '左右滑動調整進度，上下滑動調整亮度和音量。關閉後可使用進度列和裝置本身的亮度、音量控制。';

  @override
  String get plPrefBoost => '長按畫面加速播放';

  @override
  String get plPrefBoostTv => '長按確認鍵加速播放';

  @override
  String get plPrefBoostHint => '放開後恢復原速。關閉後仍可用倍速按鈕調整。';

  @override
  String get plPrefWindowControls => '視窗播放時的控制列';

  @override
  String get plPrefFullscreenControls => '全螢幕播放時的控制列';

  @override
  String get plPrefControlsAnywhere => '移動滑鼠就顯示';

  @override
  String get plPrefControlsEdge => '靠近上下邊緣才顯示';

  @override
  String get plPrefCenterButtons => '在畫面中間顯示播放按鈕';

  @override
  String get plPrefCenterButtonsHint => '關閉後，播放、暫停和快轉、倒退按鈕移到底部控制列。';

  @override
  String get plPrefEdgeProgress => '細進度條';

  @override
  String get plPrefEdgeProgressHint => '控制列隱藏時顯示在畫面底部。';

  @override
  String get plPrefClickPause => '按一下畫面暫停或播放';

  @override
  String get plPrefClickPauseHint => '關閉後，按一下畫面改為顯示或隱藏控制列。';

  @override
  String get plPrefDigitSeek => '數字鍵跳轉';

  @override
  String get plPrefDigitSeekHint => '按 0–9 跳轉到影片的 0%–90%。';

  @override
  String get plPrefResumeRewind => '續播時倒退';

  @override
  String get plPrefResumeRewindHint => '從觀看紀錄繼續播放時，比上次的位置提前一點開始。暫停後繼續播放不受影響。';

  @override
  String get plPrefHideDelay => '控制列自動隱藏';

  @override
  String get plPrefTvDirect => '遙控器直接控制播放';

  @override
  String get plPrefTvDirectHint =>
      '控制列隱藏時，左右鍵直接倒退或快轉，確認鍵直接暫停或播放。關閉後，按鍵會先顯示控制列。';

  @override
  String get plPrefTvFastJump => '快速跳轉時間';

  @override
  String get plPrefTvFastJumpHint => '按住左右鍵時每次跳轉的時間，也用於遙控器上的倒退、快轉專用鍵。';

  @override
  String get plPrefResetMessage => '只重設本頁的播放控制，字幕等其他設定不變。';

  @override
  String get plChapters => '章節';

  @override
  String plChapterNumber(int number) {
    return '第 $number 章';
  }

  @override
  String get plDiscTitles => '標題';

  @override
  String plDiscTitleNumber(int number) {
    return '標題 $number';
  }

  @override
  String get plDiscMenu => '光碟選單';

  @override
  String get plEnhancement => '畫質增強';

  @override
  String get plEnhancementStandard => '標準';

  @override
  String get plEnhancementMovie => '超解析（影視）';

  @override
  String get plEnhancementAnime => '超解析（動畫）';

  @override
  String get plEnhancementHint => '僅對 SDR 影片生效。超解析更耗電，播放不流暢時自動切換到較輕量的模式。';

  @override
  String get plEnhancementHintTv => '僅對 SDR 影片生效，播放不流暢時自動切換到較輕量的模式。';

  @override
  String get plEnhancementOffNote => '保持原畫面';

  @override
  String get plEnhancementStandardNote => '銳化畫面，減少色帶';

  @override
  String get plEnhancementMovieNote => '低解析度電影和影集更清晰';

  @override
  String get plEnhancementAnimeNote => '線條更銳利，適合動畫';

  @override
  String get plEnhancementInUse => '正在使用';

  @override
  String get plEnhancementHdr => '這是 HDR 影片，已保持原畫面。';

  @override
  String plEnhancementTooSlow(String mode) {
    return '因播放不流暢改用「$mode」，再選一次可重試。';
  }

  @override
  String get plEnhancementTooSlowOff => '因播放不流暢已關閉，再選一次可重試。';

  @override
  String plEnhancementLowered(String mode) {
    return '播放不夠流暢，畫質增強已改為「$mode」';
  }

  @override
  String get plEnhancementLoweredOff => '播放不夠流暢，已關閉畫質增強';

  @override
  String plEnhancementReduced(String chosen, String active) {
    return '$chosen，已改為$active';
  }

  @override
  String get plEnhancementUnsupported => '不支援此影片';

  @override
  String get plEnhancementNoGpu => '需要顯示卡加速';

  @override
  String get plHighlights => 'HDR 高光';

  @override
  String get plHighlightsHint => '讓 SDR 影片裡的燈光、太陽和反光更亮。螢幕亮度越高效果越弱，也更耗電。';

  @override
  String get plSmoothMotion => '流暢補幀';

  @override
  String get plSmoothMotionHint =>
      '讓 24/30 fps 影片的動作更流暢，不提高清晰度。快速動作偶爾會有瑕疵，耗電更高。';

  @override
  String get plSmoothMotionDownload => '下載補幀模型？';

  @override
  String plSmoothMotionDownloadMessage(String size) {
    return '大小 $size，只需下載一次，之後可離線使用。';
  }

  @override
  String get plSmoothMotionDownloadConfirm => '下載並開啟';

  @override
  String plSmoothMotionDownloading(String percent) {
    return '正在下載 $percent%';
  }

  @override
  String get plSmoothMotionCancelHint => '點按可取消下載。';

  @override
  String get plSmoothMotionStarting => '正在啟動';

  @override
  String get plSmoothMotionNotNeeded => '目前影片無需補幀';

  @override
  String get plSmoothMotionPaused => '倍速播放時暫停';

  @override
  String get plSmoothMotionUnsupported => '不支援目前影片';

  @override
  String get plSmoothMotionTooSlow => '效能不足，已暫停';

  @override
  String get plSmoothMotionFailed => '無法啟動';

  @override
  String get plSmoothMotionModel => '補幀模型';

  @override
  String get plSmoothMotionModelRemove => '刪除後會關閉流暢補幀，再次開啟時需要重新下載。';

  @override
  String get plDeinterlace => '去交錯';

  @override
  String get plDeinterlaceAuto => '自動';

  @override
  String get plPreviousChapter => '上一章';

  @override
  String get plNextChapter => '下一章';

  @override
  String get plEpisodes => '集數';

  @override
  String get plPreviousEpisode => '上一集';

  @override
  String get plNextEpisode => '下一集';

  @override
  String get plListSearch => '搜尋';

  @override
  String get plListNoMatch => '沒有符合的項目';

  @override
  String get plShortcutPercent => '跳轉到 0%–90%';

  @override
  String get plKeyHint => '選擇一項操作，再按下新的按鍵：字母或符號，可加 Shift。按 Esc 取消。其他操作的按鍵不能佔用。';

  @override
  String get plKeyPress => '請按鍵…';

  @override
  String plKeyTaken(String key, String command) {
    return '$key 已用於「$command」，按鍵未變更。';
  }

  @override
  String plKeyUnusable(String key) {
    return '$key 不能用作快捷鍵，按鍵未變更。';
  }

  @override
  String get plKeyResetMessage => '播放器的所有操作都恢復為內建按鍵，其他設定不變。';

  @override
  String get onlineSubtitles => '線上字幕';

  @override
  String get openSubtitlesTitle => '線上字幕（OpenSubtitles）';

  @override
  String get openSubtitlesSummary => '從 OpenSubtitles.com 搜尋並下載字幕';

  @override
  String get openSubtitlesCloudHint => '無需設定 API Key，開箱即用。免費共享下載額度可能受限。';

  @override
  String get openSubtitlesLocalHint =>
      '使用你自己的 OpenSubtitles.com API Key 直連查詢與下載。';

  @override
  String get openSubtitlesApiKey => 'API Key';

  @override
  String get openSubtitlesRequestKey => '取得 OpenSubtitles API Key';

  @override
  String get openSubtitlesRequestKeyHint =>
      '登入 opensubtitles.com，進入 API Consumers 頁面建立應用程式金鑰。';

  @override
  String get openSubtitlesPasteKey => '貼上 API Key';

  @override
  String get openSubtitlesPasteKeyHint => '將取得的 API Key 貼到上方輸入欄，再點選「驗證並儲存」。';

  @override
  String get openSubtitlesForgetKey => '清除已儲存的 API Key';

  @override
  String get openSubtitlesSearchHint => '輸入片名搜尋字幕';

  @override
  String get openSubtitlesAllLanguages => '全部';

  @override
  String get openSubtitlesEmpty => '找不到符合的字幕。';

  @override
  String get errOpenSubtitlesKeyRequired => '請先輸入 OpenSubtitles API Key。';

  @override
  String get errOpenSubtitlesAuth => 'OpenSubtitles 拒絕了此 API Key。';

  @override
  String get errOpenSubtitlesNotFound => '在 OpenSubtitles 上找不到該字幕。';

  @override
  String get errOpenSubtitlesQuotaExceeded =>
      '已達到 OpenSubtitles 每日下載上限，請稍後再試，或在設定中設定自己的 API Key。';

  @override
  String get errOpenSubtitlesRateLimited => 'OpenSubtitles 請求過於頻繁，請稍後重試。';

  @override
  String get errOpenSubtitlesUnavailable => 'OpenSubtitles 服務暫時無法使用。';

  @override
  String get sourceVoiceFill => '用語音填寫';

  @override
  String get sourceVoiceFillHint => '說出位址、使用者名稱和密碼，核對後再連線';

  @override
  String get sourceVoiceExample =>
      '直接說出類型、位址、使用者名稱和密碼，例如：「Jellyfin，位址 192.168.1.10，連接埠 8096，使用者名稱 admin，密碼 a b c 1 2 3」。';

  @override
  String get sourceVoiceCloudNotice =>
      '這類內容夾雜數字、字母和符號，需要由雲端的語音模型來辨識。點「確定」後會立即開始錄音，錄音經 OpenPlayX 傳送到 Microsoft Azure 辨識，OpenPlayX 不保存錄音和辨識結果。不想說密碼的話，只說其他部分也可以；點「取消」就手動填寫。';

  @override
  String get sourceVoiceConfirm => '確定';

  @override
  String get sourceVoiceFinish => '說完了';

  @override
  String get sourceVoiceSpellHint => '使用者名稱和密碼請逐個字元說，例如「大寫 K、井號、3」。';

  @override
  String get sourceVoiceRecognizing => '正在辨識…';

  @override
  String get sourceVoiceFilled => '已按聽到的內容填寫，請核對後再連線，尤其是使用者名稱和密碼。';

  @override
  String get sourceVoiceNothingHeard => '沒有聽到可以填寫的內容，請再說一次，或手動填寫。';

  @override
  String get sourceVoiceUnavailable => '語音辨識暫時無法使用，請稍後再試，或手動填寫。';

  @override
  String get sourceVoiceQuotaExceeded => '今天的語音辨識次數已用完，請明天再試，或手動填寫。';

  @override
  String get sourceVoiceFailed => '辨識沒有成功，請檢查網路後重試，或手動填寫。';

  @override
  String get sourceVoiceChooseType => '已記下你說的內容，選擇來源類型後會填進表單。';

  @override
  String get pluginMetadataBangumiSummary => '動漫與影集';

  @override
  String get plgBangumiInstance => 'Bangumi 公開 API';

  @override
  String get catBangumiSummary => '從 Bangumi（番組計畫）查詢動漫與影集資訊';

  @override
  String get catBangumiToggle => '內建公開服務，無需設定存取權杖。自動搜尋目前沒有獨立開關。';

  @override
  String get catBangumiData => '查詢時向 Bangumi 傳送解析出的片名與年份，不傳送檔案內容。';

  @override
  String get catBangumiCap => '查詢中繼資料';

  @override
  String get catBangumiCapDesc => '搜尋、比對動漫與單集資訊；寫入由 App 完成';

  @override
  String get serverMetadataPriority => '媒體伺服器資料來源';

  @override
  String get serverMetadataPriorityDescription =>
      '連線 Jellyfin、Emby、Plex 時，優先顯示哪一方整理的封面與簡介。';

  @override
  String get serverMetadataPriorityServer => '優先使用伺服器資料';

  @override
  String get serverMetadataPriorityApp => '優先由本機辨識';

  @override
  String get serverMetadataFallback => '自動補全缺失資料';

  @override
  String get serverMetadataFallbackDescription => '伺服器缺少封面、簡介、評分或演員資訊時，自動連網補全。';

  @override
  String get scrapePolicySection => '取得策略';

  @override
  String get scrapeStorageSection => '儲存管理';

  @override
  String get autoFetchMediaInfo => '自動取得影視資料';

  @override
  String get autoFetchMediaInfoDescription => '自動比對電影、影集的封面、簡介等資料。';

  @override
  String get serverMetadataFallbackPausedByGlobal => '全域關閉時不執行自動補全。';

  @override
  String get autoFetchPausedTitle => '自動取得已關閉';

  @override
  String get autoFetchPausedDescription =>
      '所有伺服器及檔案來源的自動比對均暫停。已有資料、伺服器中繼資料、手動比對及播放不受影響。';

  @override
  String get autoMatchMedia => '自動比對影視資料';

  @override
  String get autoMatchOffInSettings => '已在設定中關閉';

  @override
  String get autoMatchOffForServer => '已在此伺服器關閉';

  @override
  String get autoMatchOffStatus => '已關閉自動比對';

  @override
  String get cloudPhoneSignIn => '用手機登入';

  @override
  String get cloudPhoneSignInHint => '用手機掃碼登入';

  @override
  String get cloudPhoneFooter => '僅讀取檔案。登入資訊加密後只交給這台電視，不會留在手機或空間裡。';

  @override
  String get cloudPhoneBadgeScan => '等待手機掃碼';

  @override
  String get cloudPhoneBadgeSignIn => '等待手機登入';

  @override
  String get cloudPhoneBadgePreparing => '準備中';

  @override
  String get cloudPhoneTitle => '用手機完成登入';

  @override
  String get cloudPhoneStepOpen => '在手機上開啟 OpenPlayX 的「設定」';

  @override
  String get cloudPhoneStepScan => '點右上角的掃碼圖示，掃描這裡的 QR Code';

  @override
  String cloudPhoneStepSignIn(String service) {
    return '按手機提示登入 $service';
  }

  @override
  String get cloudPhoneCodeHint => '也可在掃碼頁點「輸入配對碼」';

  @override
  String cloudPhoneExpiresIn(String remaining) {
    return 'QR Code $remaining 後過期';
  }

  @override
  String get cloudPhoneConnected => '手機已連線，請在手機上繼續';

  @override
  String cloudPhoneConnectedHint(String service) {
    return '手機上顯示的安全碼一致時，再登入 $service。完成後這裡會自動繼續。';
  }

  @override
  String get cloudPhonePreparing => '正在產生 QR Code…';

  @override
  String get cloudPhonePreparingHint => '只需幾秒鐘。';

  @override
  String get cloudPhoneSpaceTitle => '先讓電視和手機在同一個空間';

  @override
  String cloudPhoneSpaceHint(String service) {
    return '加入後會自動回到這裡，繼續登入 $service。';
  }

  @override
  String get cloudPhoneSpaceJoin => '加入手機所在的空間';

  @override
  String get cloudPhoneSpaceFooter => '還沒有空間？先在手機的「設定 → 共享與同步」中建立，無需電子郵件。';

  @override
  String get cloudPhoneExpired => 'QR Code 已過期';

  @override
  String get cloudPhoneExpiredHint => '為了安全，QR Code 只在 10 分鐘內有效。';

  @override
  String get cloudPhoneRegenerate => '重新產生 QR Code';

  @override
  String get cloudPhoneRejected => '手機上拒絕了這次登入';

  @override
  String get cloudPhoneRejectedHint => '如果是誤操作，可以重新產生 QR Code 再試。';

  @override
  String get cloudPhoneFailed => '暫時無法產生 QR Code';

  @override
  String get cloudPhoneFailedHint => '請檢查電視的網路連線，然後重試。';

  @override
  String get cloudSourceSignInNeeded => '待登入';

  @override
  String get cloudSourceSignInNeededHint => '來自空間，在這台電視上登入後即可觀看';

  @override
  String get cloudSourceReauthorize => '需重新授權';

  @override
  String get cloudSourceReauthorizeHint => '授權已過期或已撤銷';

  @override
  String get tvSignInTitle => '為電視登入雲端硬碟';

  @override
  String get tvSignInScanHint =>
      '對準電視上的 QR Code。電視上先選 Google Drive 或 Dropbox，再選「用手機登入」。';

  @override
  String get tvSignInEnterCode => '輸入配對碼';

  @override
  String get tvSignInCodeHelp => '輸入電視上顯示的 10 位配對碼，不區分大小寫。';

  @override
  String get tvSignInCodeNext => '下一步：核對資訊';

  @override
  String get tvSignInCodeInvalid => '配對碼不正確或已過期。請核對電視上的配對碼，過期時在電視上重新產生。';

  @override
  String tvSignInBrand(String brand) {
    return '$brand 電視';
  }

  @override
  String get tvSignInSameSpace => '與這台裝置在同一空間';

  @override
  String get tvSignInDrive => '要登入的雲端硬碟';

  @override
  String get tvSignInSafety => '安全碼';

  @override
  String tvSignInSafetyHint(String code) {
    return '電視上也顯示 $code 時再繼續，不一致請拒絕。';
  }

  @override
  String get tvSignInOnlyTv => '只給這台電視';

  @override
  String tvSignInOnlyTvHint(String name) {
    return '登入資訊加密後交給$name，這台裝置和空間都不保留。';
  }

  @override
  String get tvSignInReadOnly => '僅讀取檔案';

  @override
  String get tvSignInReadOnlyHint => 'OpenPlayX 不會修改或刪除雲端硬碟裡的內容。';

  @override
  String tvSignInAction(String service) {
    return '登入 $service';
  }

  @override
  String tvSignInDelivering(String name) {
    return '正在交給$name…';
  }

  @override
  String get tvSignInDeliveringHint => '請保持 OpenPlayX 開啟。';

  @override
  String tvSignInDone(String name, String service) {
    return '$name已登入 $service';
  }

  @override
  String get tvSignInDoneHint => '現在可以在電視上選擇要觀看的資料夾。';

  @override
  String get tvSignInFinish => '完成';

  @override
  String get tvSignInOtherSpace => '這台裝置和電視不在同一個空間';

  @override
  String get tvSignInOtherSpaceHint => '請用電視所在空間裡的手機掃碼，或先讓這台裝置加入那個空間。';

  @override
  String get tvSignInOpenSpace => '開啟共享與同步';

  @override
  String tvSignInUnfinished(String service) {
    return '$service 登入未完成';
  }

  @override
  String get tvSignInUnfinishedHint => '電視仍在等待，可以再試一次。';

  @override
  String get tvSignInAgain => '重新登入';

  @override
  String get tvSignInExpired => '電視上的 QR Code 已過期';

  @override
  String get tvSignInExpiredHint => '在電視上選「重新產生 QR Code」，然後再掃一次。';

  @override
  String get tvSignInRescan => '重新掃碼';

  @override
  String get tvSignInOtherAccount => '這次登入的是另一個帳號';

  @override
  String tvSignInOtherAccountHint(String current, String previous) {
    return '電視上原來用的是 $previous，這次是 $current。換帳號後，需要在電視上重新選擇資料夾。';
  }

  @override
  String get tvSignInKeepAccount => '換回原帳號';

  @override
  String get tvSignInUseAccount => '使用新帳號';

  @override
  String tvSignInUndelivered(String name) {
    return '沒能交給$name';
  }

  @override
  String get tvSignInUndeliveredHint => '請檢查這台裝置和電視的網路。重試時不用重新登入。';

  @override
  String get tvSignInLookupFailed => '暫時無法連線電視';

  @override
  String get tvSignInLookupFailedHint => '請檢查這台裝置的網路連線，然後重試。';

  @override
  String get recordDelete => '刪除觀看紀錄';

  @override
  String get recordDeleteSeries => '刪除整部劇的觀看紀錄';

  @override
  String recordDeleteTitle(String title) {
    return '刪除《$title》的觀看紀錄？';
  }

  @override
  String get recordDeleteBody => '播放進度和已看標記會被刪除，下次從頭播放，無法復原。';

  @override
  String recordDeleteSeriesBody(int count) {
    return '$count 集的進度和已看標記會被刪除，無法復原。';
  }

  @override
  String recordReachAll(String servers) {
    return '同一觀看組的其他裝置和 $servers 也會刪除，影片檔案會保留。';
  }

  @override
  String get recordReachDevices => '同一觀看組的其他裝置也會刪除，影片檔案會保留。';

  @override
  String recordReachServers(String servers) {
    return '$servers 也會刪除，影片檔案會保留。';
  }

  @override
  String get recordReachLocal => '影片檔案會保留。';

  @override
  String get recordStartsOver => '下次從頭播放。';

  @override
  String recordDeleted(String title) {
    return '已刪除《$title》的觀看紀錄';
  }

  @override
  String get recordDeleteFailed => '無法刪除，觀看紀錄沒有變化';

  @override
  String get recordUndo => '復原';

  @override
  String get recordUndoTooLate => '已經無法復原';

  @override
  String recordPosition(String time) {
    return '看到 $time';
  }

  @override
  String get recordLastWatched => '上次觀看';

  @override
  String get recordHistory => '觀看歷史';

  @override
  String get recordStarted => '看到一半';

  @override
  String recordTitles(int count) {
    return '$count 部';
  }

  @override
  String get recordClearAlso => '清除時會一併處理';

  @override
  String recordClearGroup(String name) {
    return '觀看組「$name」';
  }

  @override
  String recordClearDevices(int count) {
    return '$count 台裝置共用觀看紀錄';
  }

  @override
  String get recordClearServers => '對應影片改為未看，進度歸零';

  @override
  String recordClearWaiting(String servers) {
    return '$servers 暫時連不上，恢復連線後會繼續清除';
  }

  @override
  String get recordClearAll => '清除全部觀看紀錄';

  @override
  String get recordClearAllAction => '清除全部';

  @override
  String recordClearBody(int count) {
    return '$count 部電影和劇集的播放進度、已看標記和觀看歷史會被刪除，無法復原。';
  }

  @override
  String get recordClearing => '正在清除…';

  @override
  String get recordCleared => '已清除全部觀看紀錄';

  @override
  String get recordClearFailed => '無法清除，觀看紀錄沒有變化';

  @override
  String get recordClearNote => '只清除播放進度、已看標記和觀看歷史。影片檔案、來源和影視資料會保留。';

  @override
  String get recordMoreHint => '長按確定鍵，更多操作';

  @override
  String get recordClearAllTitle => '清除全部觀看紀錄？';
}
