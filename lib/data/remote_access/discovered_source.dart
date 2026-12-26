import '../sources/source_config.dart';
import '../sync/space_crypto.dart';
import 'remote_config.dart';

/// A directory entry, never a runnable connection until the user signs in.
class DiscoveredSource {
  const DiscoveredSource({
    required this.accountId,
    required this.connectorId,
    required this.serviceId,
    required this.name,
    required this.connectorName,
    required this.type,
    required this.status,
    this.descriptor,
    this.migratedFromAccountId,
    this.categories = const [],
    this.downloadLocation,
  });
  final String accountId,
      connectorId,
      serviceId,
      name,
      connectorName,
      type,
      status;
  final Map<String, dynamic>? descriptor;
  final String? migratedFromAccountId;

  /// What the service is for: `search`, `download`, `watch`, `other`. Empty
  /// when the Connector or the API is too old to say.
  final List<String> categories;

  /// Where the files of a download service can be watched: a file service of
  /// the same Connector and the folder in it that holds the download root.
  final ({String serviceId, String path})? downloadLocation;
  SourceKind? get kind => switch (type) {
    'smb' => SourceKind.smb,
    'jellyfin' => SourceKind.jellyfin,
    'emby' => SourceKind.emby,
    'webdav' => SourceKind.webdav,
    'plex' => SourceKind.plex,
    'sftp' => SourceKind.sftp,
    _ => null,
  };
  bool get enabled => status == 'enabled';
  String get identity => '$accountId/$connectorId/$serviceId';
  Map<String, dynamic>? get localAccess =>
      descriptor?['localAccess'] as Map<String, dynamic>?;
  bool get supportsLocal => kind?.remoteOnly == false && localAccess != null;

  /// The media account the Connector publishes, in the shape of source sync's
  /// connection: username and domain in the clear, the password only as a
  /// value sealed with the space key.
  Map<String, dynamic>? get connection =>
      descriptor?['connection'] as Map<String, dynamic>?;
  String get username => connection?['username'] as String? ?? '';
  String get domain => connection?['domain'] as String? ?? '';

  /// The service's space-scoped source identity (`service_<uuid>`), which the
  /// Connector binds its sealed password to.
  String? get sourceUid => RegExp(
    r'^service_([a-f0-9]{8}-[a-f0-9]{4}-4[a-f0-9]{3}-[89ab][a-f0-9]{3}-[a-f0-9]{12})$',
    caseSensitive: false,
  ).firstMatch(serviceId)?[1]?.toLowerCase();

  /// The Connector's password for this service; null without one, without
  /// this space's key, or when it was sealed with another key.
  Future<String?> openSecret(SpaceKey? key) async {
    final sealed = connection?['secret'], uid = sourceUid;
    if (key == null || sealed is! Map || uid == null) return null;
    try {
      return await SpaceCrypto.openSecret(
        key,
        Map<String, dynamic>.from(sealed),
        accountId,
        uid,
      );
    } on Object {
      return null;
    }
  }

  /// A Connector MCP server, offered as an external capability (AI → 外部能力)
  /// rather than as a media source.
  bool get isMcp => type == 'mcp';

  /// The service's application address as the runtime sees it: the TLS
  /// name for HTTPS, otherwise a reserved name that only the Relay route
  /// connects to, plus the published base path.
  String applicationAddress({String? fallbackScheme}) {
    final app = descriptor?['application'] as Map<String, dynamic>?;
    return Uri(
      scheme: app?['scheme'] as String? ?? fallbackScheme ?? 'http',
      host:
          app?['tlsServerName'] as String? ??
          'source-${serviceId.replaceAll(RegExp(r'[^a-zA-Z0-9-]'), '-')}.opx.invalid',
      path: app?['basePath'] as String? ?? '',
    ).toString();
  }

  /// The Relay route reference for this service.
  SourceRemote get remote => SourceRemote(
    proxy: serviceId,
    accountId: accountId,
    connectorId: connectorId,
    serviceName: name,
    managedLocal: supportsLocal,
    mode: supportsLocal
        ? RemoteConnectionMode.automatic
        : RemoteConnectionMode.remoteOnly,
    localAddress: localAccess?['endpoint'] as String?,
    localTlsSha256: (localAccess?['identity'] as Map?)?['value'] as String?,
  );

  SourceConfig draft({String? id}) {
    final k = kind!;
    return SourceConfig(
      id: id ?? 'connector:$identity',
      kind: k,
      name: name,
      address: applicationAddress(
        fallbackScheme: k.remoteOnly ? k.scheme! : 'http',
      ),
      username: username,
      domain: k == SourceKind.smb ? domain : '',
      remote: remote,
    );
  }

  static List<DiscoveredSource> parseCatalog(Map<String, dynamic> profile) {
    final user = (profile['spaceId'] ?? profile['userId']) as String;
    final catalog = profile['sourceCatalog'];
    final List<Object?> raw;
    if (catalog == null) {
      raw = profile['services'] as List;
    } else {
      if (catalog is! Map ||
          catalog['schemaVersion'] != 1 ||
          (catalog['spaceId'] ?? catalog['userId']) != user ||
          catalog['revision'] != profile['revision'] ||
          catalog['items'] is! List) {
        throw const FormatException('Invalid source catalog');
      }
      raw = catalog['items'] as List;
    }
    final result = <DiscoveredSource>[];
    final ids = <String>{};
    for (final item in raw) {
      // Legacy profiles may expose routing fields only.
      if (catalog == null &&
          (item is! Map ||
              item['connectorId'] is! String ||
              item['name'] is! String ||
              item['type'] is! String)) {
        continue;
      }
      if (item is! Map ||
          item['serviceId'] is! String ||
          item['connectorId'] is! String ||
          item['name'] is! String ||
          item['type'] is! String ||
          !ids.add(item['serviceId'] as String)) {
        throw const FormatException('Invalid source catalog entry');
      }
      final state = item['status'] as String? ?? 'enabled';
      if (!{'enabled', 'disabled', 'removed'}.contains(state)) {
        throw const FormatException('Invalid source lifecycle');
      }
      final Object? descriptor = item['sourceDescriptor'];
      if (descriptor != null) {
        _validateDescriptor(descriptor, item['type'] as String);
      }
      result.add(
        DiscoveredSource(
          accountId: user,
          migratedFromAccountId: item['migratedFromAccountId'] as String?,
          connectorId: item['connectorId'] as String,
          serviceId: item['serviceId'] as String,
          name: item['name'] as String,
          connectorName: item['connectorName'] as String? ?? '',
          type: item['type'] as String,
          status: state,
          descriptor: descriptor == null
              ? null
              : Map<String, dynamic>.from(descriptor as Map),
          categories: _categories(item['categories']),
          downloadLocation: _downloadLocation(item['downloadLocation']),
        ),
      );
    }
    return List.unmodifiable(result);
  }

  // Optional hints: anything unexpected is ignored, never a broken catalog.
  static List<String> _categories(Object? value) => value is! List
      ? const []
      : [
          for (final c in const ['search', 'download', 'watch', 'other'])
            if (value.contains(c)) c,
        ];

  static ({String serviceId, String path})? _downloadLocation(Object? value) {
    if (value is! Map) return null;
    final service = value['serviceId'], path = value['path'];
    if (service is! String || path is! String) return null;
    if (path.isNotEmpty && !_isRelativePath(path)) return null;
    return (serviceId: service, path: path);
  }

  static bool _isRelativePath(String path) =>
      !path.contains(RegExp(r'[\\\x00-\x1f]')) &&
      path.split('/').every((s) => s.isNotEmpty && s != '.' && s != '..');

  /// The path of a finished download inside the watching service, or null
  /// when no location is published or [relativePath] is not a plain path.
  String? downloadedPath(String relativePath) {
    final location = downloadLocation;
    if (location == null || !_isRelativePath(relativePath)) return null;
    return location.path.isEmpty
        ? relativePath
        : '${location.path}/$relativePath';
  }

  static void _validateDescriptor(Object value, String type) {
    if (value is! Map ||
        value['schemaVersion'] != 1 ||
        value['kind'] != type ||
        value['application'] is! Map) {
      throw const FormatException('Invalid source descriptor');
    }
    final app = value['application'] as Map;
    if (!(type == 'smb' || type == 'sftp' ? {type} : {'http', 'https'})
        .contains(app['scheme'])) {
      throw const FormatException('Invalid source scheme');
    }
    final path = app['basePath'] ?? '';
    if (path is! String ||
        path.isNotEmpty &&
            (!path.startsWith('/') ||
                path.startsWith('//') ||
                RegExp(r'[?#\\\s]').hasMatch(path))) {
      throw const FormatException('Invalid source base path');
    }
    if (app['scheme'] == 'https' &&
        (app['tlsServerName'] is! String ||
            !RegExp(r'^[a-zA-Z0-9][a-zA-Z0-9.-]*$')
                .hasMatch(app['tlsServerName'] as String))) {
      throw const FormatException('Invalid source TLS identity');
    }
    final connection = value['connection'];
    if (connection != null) {
      bool text(Object? v) =>
          v is String && v.length <= 256 && !RegExp(r'[\x00-\x1f]').hasMatch(v);
      final secret = connection is Map ? connection['secret'] : null;
      if (connection is! Map ||
          !text(connection['username']) ||
          connection['domain'] != null && !text(connection['domain']) ||
          secret != null &&
              (secret is! Map ||
                  secret['v'] != 1 ||
                  secret['kid'] is! String ||
                  secret['n'] is! String ||
                  secret['c'] is! String)) {
        throw const FormatException('Invalid source connection');
      }
    }
    final local = value['localAccess'];
    if (local != null) {
      if (type == 'smb' ||
          type == 'sftp' ||
          local is! Map ||
          local['mode'] != 'direct_https' ||
          local['endpoint'] is! String ||
          local['identity'] is! Map) {
        throw const FormatException('Unsupported local access');
      }
      final endpoint = Uri.tryParse(local['endpoint'] as String);
      final identity = local['identity'] as Map;
      if (endpoint == null ||
          endpoint.scheme != 'https' ||
          endpoint.host.isEmpty ||
          endpoint.userInfo.isNotEmpty ||
          endpoint.hasQuery ||
          endpoint.hasFragment ||
          endpoint.path.replaceFirst(RegExp(r'/$'), '') !=
              path.replaceFirst(RegExp(r'/$'), '') ||
          identity['kind'] != 'tls_certificate_sha256' ||
          identity['value'] is! String ||
          !RegExp(r'^[a-fA-F0-9]{64}$').hasMatch(identity['value'] as String)) {
        throw const FormatException('Invalid local identity');
      }
    }
  }
}
