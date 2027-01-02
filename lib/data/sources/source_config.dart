import '../../core/capabilities/source_capability.dart';
import '../remote_access/remote_config.dart';
import 'android_saf_access.dart';
import '../../l10n/l10n.dart';

enum SourceKind {
  local('Local', files: true),
  smb('SMB', files: true, scheme: 'smb', standardPort: 445),
  webdav('WebDAV', files: true, scheme: 'http'),
  onedrive('OneDrive', files: true),
  dropbox('Dropbox', files: true),
  googledrive('Google Drive', files: true),
  ftp('FTP', files: true, scheme: 'ftp', standardPort: 21),
  sftp('SFTP', files: true, scheme: 'sftp', standardPort: 22),
  s3('S3', files: true, scheme: 'http'),
  plex('Plex', scheme: 'http', defaultPort: 32400),
  jellyfin('Jellyfin', scheme: 'http', defaultPort: 8096),
  emby('Emby', scheme: 'http', defaultPort: 8096),
  dlna('DLNA', scheme: 'http');

  const SourceKind(
    this._label, {
    this.files = false,
    this.scheme,
    this.standardPort,
    this.defaultPort,
  });
  final String _label;

  /// Display name: the protocol or product name, localized for local folders.
  String get label => this == local ? appStrings.localFolder : _label;

  /// A media server that records what was watched itself.
  bool get keepsWatchState => this == plex || this == jellyfin || this == emby;

  /// File tree that can be scanned into the library.
  final bool files;

  /// URL scheme of the address; `http` also accepts `https`.
  final String? scheme;

  /// Protocol port implied when the address has none (never written out).
  final int? standardPort;

  /// Port filled in for a bare host on an HTTP media server.
  final int? defaultPort;

  List<String> get schemes => scheme == 'http' ? ['http', 'https'] : [scheme!];
  bool get isHttp => scheme == 'http';

  /// Media servers that only work with a sign-in token.
  bool get oauth => this == onedrive || this == dropbox || this == googledrive;

  bool get requiresSecret =>
      oauth || this == plex || this == jellyfin || this == emby;

  /// Username/password are optional (anonymous or guest access).
  bool get optionalCredential =>
      this == smb || this == webdav || this == ftp || this == s3;

  /// Jellyfin and Emby share the same server API.
  bool get mediaBrowser => this == jellyfin || this == emby;

  /// Reachable through a Connector over the Relay.
  bool get remoteCapable =>
      mediaBrowser ||
      this == plex ||
      this == smb ||
      this == webdav ||
      this == sftp;

  /// Raw TCP protocols without a trusted LAN path: always via the Relay.
  bool get remoteOnly => this == smb || this == sftp;
}

enum ScanMode { manual, disabled }

/// Suggested scan suffixes, grouped so the settings list stays scannable:
/// common ones first, then the less common ones the format tests
/// (package-media `tool/test_formats.sh`, ALL-209) play through the engine
/// router. Playlists and reference files (pls, asx, cue, strm) stay out.
const scanExtensionVideoPresets = [
  'mp4', 'mkv', 'avi', 'mov', 'webm', 'm4v', 'ts', 'm2ts', 'mts', 'wmv', //
  'flv', 'rmvb', 'mpg', 'mpeg', '3gp', 'vob', 'iso', //
  'asf', 'rm', 'divx', 'xvid', 'qt', 'm2t', 'm2v', 'tp', 'wtv', 'mxf', //
  'dv', '3g2', 'amv', 'f4v', 'mk3d', 'mpe', 'ogv', 'ogm', 'pva', 'nsv', //
  'fli', 'svq3', 'vp3', 'ty', 'rec', 'dvr-ms', 'nuv',
  '266', 'h266', 'vvc', // H.266 / VVC elementary video streams.
];
const scanExtensionAudioPresets = [
  'mp3', 'flac', 'm4a', 'aac', 'wav', 'ogg', 'opus', 'ape', 'wma', 'aiff', //
  'alac', 'dsf', 'wv', 'mka', 'rf64', 'ac3', 'eac3', 'ec3', 'dts', 'mp2', //
  'mpa', 'oga', 'aif', 'aifc', 'au', 'ra', 'gsm', 'm4b', 'adx', 'ast', //
  'mmf', 'amr', 'awb', 'act', 'mod', 'xm', 'it', 's3m', '669', 'amf', //
  'far', 'med', 'okt', 'stm', 'ult', 'dmf', 'gdm', 'imf', 'm15', 'sfx', //
  'nsf', 'gym', 'dsm', 'aax', 'uni', 'dsp', 'hps', 'ymf', 'nmf', 'sid', //
  'mpc', 'mpp', 'mp+', 'shn', 'aa', 'thd', 'caf', 'w64', 'oma', //
  'aa3',
];

/// Every video and audio preset is selected until the user changes it.
const defaultScanExtensions = [
  ...scanExtensionVideoPresets,
  ...scanExtensionAudioPresets,
];

/// Upper bound on saved suffixes; leaves room for custom ones on top of the
/// presets.
const maxScanExtensions = 256;

/// Letters and digits, plus the `-` and `+` of suffixes like dvr-ms and mp+.
final _scanExtensionPattern = RegExp(r'^[a-z0-9][a-z0-9+-]{0,15}$');

bool isValidScanExtension(String value) =>
    _scanExtensionPattern.hasMatch(value);

/// Parses user input such as "mp4, .MKV；avi" into normalized suffixes.
List<String> parseScanExtensions(String text) => text
    .split(RegExp(r'[\s,;，；、]+'))
    .map((e) => e.replaceFirst(RegExp(r'^\*?\.'), '').toLowerCase())
    .where((e) => e.isNotEmpty)
    .toSet()
    .toList();

/// Whether a scan keeps a file with this name. Hidden files (leading dot, such
/// as macOS `._movie.mp4` or `.DS_Store`) are always dropped; empty
/// [extensions] keeps every other file.
bool matchesScanExtension(String name, List<String> extensions) {
  if (name.startsWith('.')) return false;
  if (extensions.isEmpty) return true;
  final dot = name.lastIndexOf('.');
  return dot >= 0 && extensions.contains(name.substring(dot + 1).toLowerCase());
}

/// Whether tapping [entry] of [config] plays it. Media servers and DLNA list
/// titles without a suffix, and a disc folder plays as a whole; other files
/// are told apart by the scan [extensions].
bool isPlayableEntry(
  SourceConfig? config,
  SourceEntry entry,
  List<String> extensions,
) =>
    !entry.isFolder &&
    (entry.isDisc ||
        config?.isFileSource == false ||
        matchesScanExtension(entry.name, extensions));

/// Host-owned immutable instance snapshot. Secrets are represented by a scoped
/// credential reference; permissions and live authorization aren't booleans here.
class SourceConfig {
  const SourceConfig({
    required this.id,
    required this.kind,
    required String name,
    required this.address,
    this.presetId,
    this.cloudDriveId = '',
    this.cloudRootId = '',
    this.username = '',
    this.domain = '',
    this.userId = '',
    this.bookmark,
    this.logicalSourceId = '',
    this.enabled = true,
    this.pluginVersion = '1.0.0',
    this.configVersion = 2,
    this.revision = 0,
    this.hasSecret = false,
    this.credentialExpiresAt,
    this.includeInSearch = false,
    this.browseMode,
    this.requestTimeoutSeconds = 30,
    this.maxConcurrentRequests = 2,
    this.allowedPaths = const [''],
    this.scanExclusions = const [],
    this.scanMode = ScanMode.manual,
    this.backgroundIndexing = false,
    this.remote,
    this.remoteAccess,
    this.remoteRuntimePolicy,
  }) : configuredName = name;
  final String id;
  final SourceKind kind;

  /// Raw persisted name, only for configuration editing and synchronization.
  /// All user-facing connection labels must use [displayName].
  final String configuredName;
  final String address;
  final String? presetId;
  final String cloudDriveId;
  final String cloudRootId;
  String get typeLabel => SourcePreset.byId(presetId)?.label ?? kind.label;
  final String username;

  /// Protocol-specific setting: SMB domain, S3 region, or SFTP host key pin.
  final String domain;
  final String userId;
  final String? bookmark;
  final String logicalSourceId;
  final bool enabled;
  final String pluginVersion;
  final int configVersion;
  final int revision;

  /// A password or token is saved for this instance (in its configuration
  /// row; never part of [toJson]).
  final bool hasSecret;
  final DateTime? credentialExpiresAt;
  final bool includeInSearch;
  final String? browseMode;
  final int requestTimeoutSeconds;
  final int maxConcurrentRequests;
  final List<String> allowedPaths;
  final List<String> scanExclusions;

  final ScanMode scanMode;
  final bool backgroundIndexing;

  /// Persisted: the frpc proxy this source reaches through the Relay.
  final SourceRemote? remote;

  /// Runtime only: [remote] resolved against the App-wide Relay connection.
  final RemoteAccessConfig? remoteAccess;
  final RemoteRuntimePolicy? remoteRuntimePolicy;

  /// The single user-facing connection label, shared by every screen.
  /// A custom name takes precedence; unnamed connections show type and address.
  /// A cloud drive has no address of its own and shows the account instead.
  String get displayName {
    final custom = configuredName.trim();
    if (custom.isNotEmpty) return custom;
    final detail = kind.oauth
        ? username.trim()
        : kind == SourceKind.local && isAndroidContentUri(address)
        ? androidSafDisplayPath(address)
        : address;
    return detail.isEmpty ? typeLabel : '$typeLabel · $detail';
  }

  bool get isFileSource => kind.files;

  /// Decoded root path inside the server ("/" or "/share/movies"); resource ids
  /// of remote file sources are decoded absolute paths below it.
  String get rootPath {
    if (kind == SourceKind.local) return address;
    if (kind.oauth) return '/';
    final segments = Uri.parse(address).pathSegments.where((s) => s.isNotEmpty);
    return '/${segments.join('/')}';
  }

  String get effectiveBrowseMode =>
      browseMode ?? (isFileSource ? 'files' : 'library');

  /// Capability provider of this source kind (its switch id).
  String get providerId => 'source.${kind.name}';

  SourceConfig copyWith({
    String? name,
    String? address,
    String? presetId,
    String? cloudDriveId,
    String? cloudRootId,
    String? username,
    String? domain,
    String? userId,
    String? bookmark,
    String? logicalSourceId,
    bool? enabled,
    String? pluginVersion,
    int? configVersion,
    int? revision,
    bool? hasSecret,
    DateTime? credentialExpiresAt,
    bool clearExpiry = false,
    bool? includeInSearch,
    String? browseMode,
    int? requestTimeoutSeconds,
    int? maxConcurrentRequests,
    List<String>? allowedPaths,
    List<String>? scanExclusions,
    ScanMode? scanMode,
    bool? backgroundIndexing,
    SourceRemote? remote,
    bool clearRemote = false,
    RemoteAccessConfig? remoteAccess,
    bool clearRemoteAccess = false,
    RemoteRuntimePolicy? remoteRuntimePolicy,
  }) => SourceConfig(
    id: id,
    kind: kind,
    name: name ?? configuredName,
    address: address ?? this.address,
    presetId: presetId ?? this.presetId,
    cloudDriveId: cloudDriveId ?? this.cloudDriveId,
    cloudRootId: cloudRootId ?? this.cloudRootId,
    username: username ?? this.username,
    domain: domain ?? this.domain,
    userId: userId ?? this.userId,
    bookmark: bookmark ?? this.bookmark,
    logicalSourceId: logicalSourceId ?? this.logicalSourceId,
    enabled: enabled ?? this.enabled,
    pluginVersion: pluginVersion ?? this.pluginVersion,
    configVersion: configVersion ?? this.configVersion,
    revision: revision ?? this.revision,
    hasSecret: hasSecret ?? this.hasSecret,
    credentialExpiresAt: clearExpiry
        ? null
        : credentialExpiresAt ?? this.credentialExpiresAt,
    includeInSearch: includeInSearch ?? this.includeInSearch,
    browseMode: browseMode ?? this.browseMode,
    requestTimeoutSeconds: requestTimeoutSeconds ?? this.requestTimeoutSeconds,
    maxConcurrentRequests: maxConcurrentRequests ?? this.maxConcurrentRequests,
    allowedPaths: List.unmodifiable(allowedPaths ?? this.allowedPaths),
    scanExclusions: List.unmodifiable(scanExclusions ?? this.scanExclusions),
    scanMode: scanMode ?? this.scanMode,
    backgroundIndexing: backgroundIndexing ?? this.backgroundIndexing,
    remote: clearRemote ? null : remote ?? this.remote,
    remoteAccess: clearRemote || clearRemoteAccess
        ? null
        : remoteAccess ?? this.remoteAccess,
    remoteRuntimePolicy: remoteRuntimePolicy ?? this.remoteRuntimePolicy,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'kind': kind.name,
    'name': configuredName,
    'address': address,
    if (presetId != null) 'presetId': presetId,
    if (kind.oauth) 'cloudDriveId': cloudDriveId,
    if (kind.oauth) 'cloudRootId': cloudRootId,
    'username': username,
    'domain': domain,
    'userId': userId,
    'bookmark': bookmark,
    'logicalSourceId': logicalSourceId,
    'enabled': enabled,
    'pluginVersion': pluginVersion,
    'configVersion': configVersion,
    'revision': revision,
    'credentialExpiresAt': credentialExpiresAt?.toUtc().toIso8601String(),
    'includeInSearch': includeInSearch,
    'browseMode': effectiveBrowseMode,
    'requestTimeoutSeconds': requestTimeoutSeconds,
    'maxConcurrentRequests': maxConcurrentRequests,
    'allowedPaths': allowedPaths,
    'scanExclusions': scanExclusions,
    'scanMode': scanMode.name,
    'backgroundIndexing': backgroundIndexing,
    if (remote != null) 'remote': remote!.toJson(),
  };
  factory SourceConfig.fromJson(Map<String, dynamic> j) {
    const keys = {
      'id',
      'kind',
      'name',
      'address',
      'presetId',
      'cloudDriveId',
      'cloudRootId',
      'username',
      'domain',
      'userId',
      'bookmark',
      'logicalSourceId',
      'enabled',
      'pluginVersion',
      'configVersion',
      'revision',
      'credentialRef', // older rows; the secret is now in the row itself
      'credentialExpiresAt',
      'includeInSearch',
      'browseMode',
      'requestTimeoutSeconds',
      'maxConcurrentRequests',
      'allowedPaths',
      'scanExclusions',
      'scanExtensions', // legacy per-source value, now a global setting
      'scanMode',
      'backgroundIndexing',
      'remote',
    };
    if (j.keys.any((key) => !keys.contains(key))) {
      throw FormatException(appStrings.errConfigUnknownFields);
    }
    return SourceConfig(
      id: j['id'] as String,
      kind: SourceKind.values.byName(j['kind'] as String),
      name: j['name'] as String,
      address: j['address'] as String,
      presetId: j['presetId'] as String?,
      cloudDriveId: j['cloudDriveId'] as String? ?? '',
      cloudRootId: j['cloudRootId'] as String? ?? '',
      username: j['username'] as String? ?? '',
      domain: j['domain'] as String? ?? '',
      userId: j['userId'] as String? ?? '',
      bookmark: j['bookmark'] as String?,
      logicalSourceId: j['logicalSourceId'] as String? ?? '',
      enabled: j['enabled'] as bool? ?? true,
      pluginVersion: j['pluginVersion'] as String? ?? '1.0.0',
      configVersion: j['configVersion'] as int? ?? 2,
      revision: j['revision'] as int? ?? 0,
      credentialExpiresAt: j['credentialExpiresAt'] == null
          ? null
          : DateTime.parse(j['credentialExpiresAt'] as String),
      includeInSearch: j['includeInSearch'] as bool? ?? false,
      browseMode: j['browseMode'] as String?,
      requestTimeoutSeconds: j['requestTimeoutSeconds'] as int? ?? 30,
      maxConcurrentRequests: j['maxConcurrentRequests'] as int? ?? 2,
      allowedPaths: List.unmodifiable(
        (j['allowedPaths'] as List? ?? ['']).cast<String>(),
      ),
      scanExclusions: List.unmodifiable(
        (j['scanExclusions'] as List? ?? []).cast<String>(),
      ),
      scanMode: ScanMode.values.byName(j['scanMode'] as String? ?? 'manual'),
      backgroundIndexing: j['backgroundIndexing'] as bool? ?? false,
      remote: j['remote'] == null
          ? null
          : SourceRemote.fromJson(j['remote'] as Map<String, dynamic>),
    );
  }

  void validate() {
    if (presetId != null &&
        (kind != SourceKind.webdav || SourcePreset.byId(presetId) == null)) {
      throw FormatException(appStrings.errInvalidServerAddress);
    }
    if (remote != null) {
      if (!kind.remoteCapable) {
        throw FormatException(appStrings.errRemoteKinds);
      }
      remote!.validate();
      final remoteUri = RemoteAccessConfig.endpoint(address);
      if (!kind.schemes.contains(remoteUri.scheme) ||
          (kind.remoteOnly &&
              remote!.mode != RemoteConnectionMode.remoteOnly)) {
        throw FormatException(appStrings.errRemoteProtocolMismatch);
      }
    }
    remoteAccess?.validate();
    if (configVersion != 2) {
      throw FormatException(appStrings.errConfigVersionNoOverwrite);
    }
    if (id.isEmpty || address.trim().isEmpty) {
      throw FormatException(appStrings.errAddressRequired);
    }
    if (kind == SourceKind.sftp &&
        domain.isNotEmpty &&
        !RegExp(r'^SHA256:[A-Za-z0-9+/]{43}$').hasMatch(domain)) {
      throw FormatException(appStrings.sourceSftpFingerprintInvalid);
    }
    if (requestTimeoutSeconds < 1 ||
        requestTimeoutSeconds > 120 ||
        maxConcurrentRequests < 1 ||
        maxConcurrentRequests > 8) {
      throw FormatException(appStrings.errTimeoutConcurrency);
    }
    if (allowedPaths.isEmpty ||
        allowedPaths.length > 100 ||
        scanExclusions.length > 100) {
      throw FormatException(appStrings.errScopeCount);
    }
    for (final path in [...allowedPaths, ...scanExclusions]) {
      if (path.startsWith('/') ||
          path.contains('\\') ||
          path.contains(':') ||
          path.split('/').any((p) => p == '..' || p == '.')) {
        throw FormatException(appStrings.errScopeRelative);
      }
    }
    if (effectiveBrowseMode != (isFileSource ? 'files' : 'library')) {
      throw FormatException(appStrings.errBrowseModeUnsupported);
    }
    if (includeInSearch || backgroundIndexing) {
      throw FormatException(appStrings.errNoSearchIndex);
    }
    if (!isFileSource &&
        (allowedPaths.any((p) => p.isNotEmpty) || scanExclusions.isNotEmpty)) {
      throw FormatException(appStrings.errLibraryNoDirPolicy);
    }
    if (kind.oauth) {
      if (address != '${kind.name}://account' ||
          allowedPaths.any((p) => p.isNotEmpty) ||
          scanExclusions.isNotEmpty) {
        throw FormatException(appStrings.errInvalidServerAddress);
      }
      return;
    }
    if (kind == SourceKind.local) {
      if (!address.startsWith('/') &&
          !address.startsWith('content://') &&
          !RegExp(r'^[a-zA-Z]:[\\/]').hasMatch(address)) {
        throw FormatException(appStrings.errChooseLocalFolder);
      }
      return;
    }
    if (address
        .split('/')
        .any(
          (s) =>
              Uri.decodeComponent(s) == '..' || Uri.decodeComponent(s) == '.',
        )) {
      throw FormatException(appStrings.errAddressRelativeSegments);
    }
    final uri = Uri.tryParse(address);
    if (uri == null ||
        !kind.schemes.contains(uri.scheme) ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        (uri.hasQuery && kind != SourceKind.dlna) ||
        uri.hasFragment ||
        uri.pathSegments.contains('..')) {
      throw FormatException(appStrings.errInvalidServerAddress);
    }
    if (kind.mediaBrowser && userId.trim().isEmpty) {
      throw FormatException(appStrings.errUserIdRequired(kind.label));
    }
    if (kind == SourceKind.sftp && username.trim().isEmpty) {
      throw FormatException(appStrings.errSftpUsernameRequired);
    }
  }

  bool allows(String relative, {bool directory = false}) => allowedPaths.any(
    (root) =>
        root.isEmpty ||
        relative == root ||
        relative.startsWith('$root/') ||
        (directory && (relative.isEmpty || root.startsWith('$relative/'))),
  );

  /// Common OS/NAS system, recycle-bin, and metadata directories that should
  /// never be traversed during file-source library scans.
  static bool isSystemIgnoredFolder(String name) {
    final lower = name.trim().toLowerCase();
    return _systemIgnoredFolders.contains(lower) || lower.startsWith('.trash-');
  }

  static const _systemIgnoredFolders = <String>{
    '#recycle',
    '#snapshot',
    '@eadir',
    '@recycle',
    r'$recycle.bin',
    'system volume information',
    '.appledouble',
    '.spotlight-v100',
    '.trashes',
    '.fseventsd',
  };

  bool excludedFromScan(String relative) => scanExclusions.any((pattern) {
    if (pattern.endsWith('/**') &&
        relative == pattern.substring(0, pattern.length - 3)) {
      return true;
    }
    final expression = StringBuffer('^');
    for (var i = 0; i < pattern.length; i++) {
      if (pattern.startsWith('**/', i)) {
        expression.write('(?:.*/)?');
        i += 2;
      } else if (pattern.startsWith('**', i)) {
        expression.write('.*');
        i++;
      } else if (pattern[i] == '*') {
        expression.write('[^/]*');
      } else {
        expression.write(RegExp.escape(pattern[i]));
      }
    }
    expression.write(r'(?:/.*)?$');
    return RegExp(expression.toString()).hasMatch(relative);
  });
}

/// Brands sharing the existing WebDAV provider and persistence format.
enum SourcePreset {
  jianguoyun('https://dav.jianguoyun.com/dav/'),
  cloud123('');

  const SourcePreset(this.address);
  final String address;
  String get exampleAddress => switch (this) {
    jianguoyun => 'https://dav.jianguoyun.com/dav/',
    cloud123 => 'https://webdav.123pan.cn/webdav',
  };
  String get label => switch (this) {
    jianguoyun => appStrings.cloudJianguoyun,
    cloud123 => appStrings.cloud123,
  };
  String get help => switch (this) {
    jianguoyun => appStrings.cloudJianguoyunHelp,
    cloud123 => appStrings.cloud123Help,
  };
  static SourcePreset? byId(String? id) =>
      values.where((p) => p.name == id).firstOrNull;
}
