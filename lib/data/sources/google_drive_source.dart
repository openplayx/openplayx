import '../../core/capabilities/source_capability.dart';
import '../../l10n/l10n.dart';
import 'cloud_file_source.dart';

/// Read-only Google Drive ("My Drive"). File IDs are stable across devices;
/// the account's permission ID identifies which Drive a connection uses.
class GoogleDriveSource extends CloudFileSource {
  GoogleDriveSource(
    super.config,
    super.session, {
    super.client,
    super.ownsSession,
  });
  @override
  String get apiHost => 'www.googleapis.com';

  static const folderType = 'application/vnd.google-apps.folder';
  static const _fields = 'id,name,mimeType,size,parents,trashed';
  // IDs are interpolated into Drive queries, so only Drive's own alphabet.
  static final _id = RegExp(r'^[A-Za-z0-9_-]{1,256}$');

  String? _account;
  String? _accountName;
  String? _root;

  Future<void> _initialize() async {
    if (_account != null) return;
    final about = await api(
      Uri.https(apiHost, '/drive/v3/about', {
        'fields': 'user(permissionId,displayName,emailAddress)',
      }),
    );
    final user = about['user'] as Map?;
    final account = user?['permissionId'] as String?;
    if (account == null || account.isEmpty) {
      throw PluginException('authRequired', appStrings.cloudReauthorize);
    }
    if (config.cloudDriveId.isNotEmpty && config.cloudDriveId != account) {
      throw PluginException('authRequired', appStrings.cloudReauthorize);
    }
    final email = (user?['emailAddress'] as String?)?.trim();
    final displayName = (user?['displayName'] as String?)?.trim();
    _accountName = (email != null && email.isNotEmpty)
        ? email
        : (displayName != null && displayName.isNotEmpty ? displayName : null);
    _root = (await _get('root')).id;
    _account = account;
  }

  @override
  Future<String?> get accountId async {
    await _initialize();
    return _account;
  }

  @override
  Future<String?> get accountName async {
    await _initialize();
    return _accountName;
  }

  Uri _file(String id, [Map<String, String> query = const {}]) => Uri(
    scheme: 'https',
    host: apiHost,
    pathSegments: ['drive', 'v3', 'files', id],
    queryParameters: query.isEmpty ? null : query,
  );

  CloudFile _entry(Map<String, dynamic> j) => CloudFile(
    j['id'] as String,
    j['name'] as String,
    folder: j['mimeType'] == folderType,
    parent: (j['parents'] as List?)?.cast<String>().firstOrNull,
    size: int.tryParse('${j['size'] ?? ''}'),
  );

  Future<CloudFile> _get(String id) async {
    final j = await api(_file(id, {'fields': _fields}));
    if (j['trashed'] == true) {
      throw PluginException('notFound', appStrings.errFileNotFound);
    }
    return _entry(j);
  }

  String _checkId(String id) {
    if (!_id.hasMatch(id)) {
      throw PluginException('permissionDenied', appStrings.errPathOutsideRoot);
    }
    return id;
  }

  @override
  Future<CloudFile> root() async {
    await _initialize();
    return config.cloudRootId.isEmpty
        ? metadata(_root!)
        : metadata(config.cloudRootId);
  }

  @override
  Future<CloudFile> metadata(String id) async {
    await _initialize();
    return _get(_checkId(id));
  }

  /// Google Docs, shortcuts and other Drive-native types have no media
  /// bytes to download, so only folders and ordinary files are listed.
  static bool _listed(Map<String, dynamic> j) {
    final type = j['mimeType'] as String? ?? '';
    return type == folderType ||
        !type.startsWith('application/vnd.google-apps.');
  }

  @override
  Future<(List<CloudFile>, String?)> children(String id, String? cursor) async {
    await _initialize();
    final result = await api(
      Uri.https(apiHost, '/drive/v3/files', {
        'q': "'${_checkId(id)}' in parents and trashed = false",
        'fields': 'nextPageToken,files($_fields)',
        'pageSize': '200',
        'orderBy': 'folder,name',
        'spaces': 'drive',
        'pageToken': ?cursor,
      }),
    );
    return (
      (result['files'] as List)
          .cast<Map<String, dynamic>>()
          .where(_listed)
          .map(_entry)
          .toList(),
      result['nextPageToken'] as String?,
    );
  }

  /// Drive serves media from the API origin with the bearer token; the base
  /// class adds it only for this host, never for a redirect elsewhere.
  @override
  Future<Uri> download(String id) async =>
      _file(_checkId(id), {'alt': 'media'});
}
