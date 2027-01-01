import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../assistant/voice/source_voice_service.dart';
import '../../../capabilities/sources/source_manager.dart';
import '../../../core/capabilities/source_capability.dart';
import '../../../data/analytics/onboarding_analytics.dart';
import '../../../data/remote_access/remote_config.dart';
import '../../../data/sources/dlna_source.dart';
import '../../../data/sources/lan_service_discovery.dart';
import '../../../data/sources/source_config.dart';
import '../../../data/sources/android_saf_access.dart';
import '../../../data/sources/source_connection.dart';
import '../../../data/sources/source_sign_in.dart';
import '../../../data/sources/cloud_oauth.dart';
import '../../../data/sources/cloud_file_source.dart';
import '../../../l10n/l10n.dart';
import '../../shared/components/forms/secret_input.dart';
import 'cloud_handoff_controller.dart';

/// Outcome of the most recent local folder pick attempt.
enum LocalFolderPickStatus {
  idle,
  cancelled,
  permissionDenied,
  emptyOrNoVideos,
  ready,
}

/// Authorization lifecycle state for OAuth cloud drives.
enum CloudAuthStatus { unauthorized, authorizing, authorized, expiredOrRevoked }

/// Authentication mode for S3-compatible object storage.
enum S3AccessMode { credentials, publicAccess }

String _folderBaseName(String rawPath) {
  if (isAndroidContentUri(rawPath)) {
    return androidSafDisplayName(rawPath);
  }
  final trimmed = rawPath.trim().replaceAll(RegExp(r'[/\\]+$'), '');
  if (trimmed.isEmpty) return rawPath.trim();
  final parts = trimmed.split(RegExp(r'[/\\]+'));
  for (var i = parts.length - 1; i >= 0; i--) {
    if (parts[i].isNotEmpty) return parts[i];
  }
  return trimmed;
}

/// Adding or editing one connection: the draft fields, address
/// normalisation, Plex sign-in, DLNA discovery, the connection test and
/// saving. The form view only lays the fields out.
class SourceFormController extends ChangeNotifier {
  SourceFormController({
    required this.manager,
    this.initial,
    String? initialSecret,
    SourceKind? initialKind,
    SourceSignIn? signIn,
    this.openBrowser,
    this.chooseDirectory,
    this.checkLocalFolderHasVideos,
    this.discoverDlna,
    this.discoverLan,
    this.signInCloud,
    this.cloudHandoff,
    this.cloudProviderFactory,
    this.confirmReuseSignIn,
    required this.onFailure,
  }) : _ownsSignIn = signIn == null,
       signIn = signIn ?? SourceSignIn() {
    final initial = this.initial;
    id = initial?.id ?? '${DateTime.now().microsecondsSinceEpoch}';
    _kind = initial?.kind ?? initialKind ?? SourceKind.local;
    _preset = SourcePreset.byId(initial?.presetId);
    _cloudRootId = initial?.cloudRootId ?? '';
    _cloudDriveId = initial?.cloudDriveId ?? '';
    // The saved folder is known by its id only; its name has to be read.
    if (_cloudRootId.isNotEmpty) _cloudFolderName = '';
    if (initial != null && initial.kind.oauth) {
      final savedAccount = initial.username.trim();
      _cloudAccountName = savedAccount.isNotEmpty ? savedAccount : null;
      if (!initial.hasSecret) {
        _cloudAuthStatus = CloudAuthStatus.unauthorized;
      } else if (initial.credentialExpiresAt != null &&
          initial.credentialExpiresAt!.isBefore(DateTime.now())) {
        _cloudAuthStatus = CloudAuthStatus.expiredOrRevoked;
      } else {
        _cloudAuthStatus = CloudAuthStatus.authorized;
      }
    }
    if (initial != null && initial.kind == SourceKind.s3) {
      _s3AccessMode = initial.username.trim().isEmpty && !initial.hasSecret
          ? S3AccessMode.publicAccess
          : S3AccessMode.credentials;
    }
    name.text = initial?.configuredName ?? '';
    final remote = initial?.remote;
    _remoteEnabled = remote != null;
    _remoteProxy = remote?.proxy;
    _connectionMode = remote?.mode ?? RemoteConnectionMode.remoteOnly;
    localEndpoint.text = remote?.localAddress ?? '';
    localFingerprint.text = remote?.localTlsSha256 ?? '';
    if (initial != null) {
      _fillConnection(initial);
      if (initial.kind == SourceKind.local &&
          initial.address.trim().isNotEmpty) {
        _localPickStatus = LocalFolderPickStatus.ready;
      }
      // Jellyfin/Emby keep a session token, not the password: never shown.
      final field = switch (initial.kind) {
        SourceKind.smb ||
        SourceKind.webdav ||
        SourceKind.ftp ||
        SourceKind.sftp ||
        SourceKind.s3 => password,
        SourceKind.plex => manualToken,
        _ => null,
      };
      // A Connector-published Plex server keeps its relay address, so it
      // signs in with a token rather than picking a server from plex.tv.
      if (initial.kind == SourceKind.plex &&
          initial.remote?.accountId != null &&
          !initial.hasSecret) {
        _manualPlex = true;
      }
      if (initialSecret != null && initialSecret.isNotEmpty) {
        (initial.kind == SourceKind.plex ? manualToken : password).text =
            initialSecret;
      } else {
        unawaited(field?.loadStored(() => manager.storedSecret(initial.id)));
      }
    }
    // DLNA validates the address live; the name hint follows the address.
    // S3 credential mode validates username/password live for canSave.
    cloudHandoff?.addListener(_notify);
    address.addListener(_notify);
    port.addListener(_notify);
    username.addListener(_notify);
    password.addListener(_notify);
    if (initial == null) {
      for (final (field, key) in [
        (name, 'name'),
        (address, 'address'),
        (port, 'port'),
        (path, 'path'),
        (domain, 'domain'),
        (username, 'username'),
        (password, 'password'),
        (manualToken, 'token'),
        (localEndpoint, 'local_endpoint'),
        (localFingerprint, 'local_fingerprint'),
      ]) {
        field.addListener(() {
          if (field.text.trim().isEmpty) return;
          final fieldName = switch ((_kind, key)) {
            (SourceKind.local, 'address') => 'folder',
            (SourceKind.s3, 'username') => 'access_key',
            (SourceKind.s3, 'password') => 'secret_key',
            (SourceKind.sftp, 'domain') => 'host_fingerprint',
            _ => key,
          };
          _analytics.populated(_kind.name, fieldName);
        });
      }
      _analytics.opened(_kind.name);
    }
  }

  /// Follows adding a new source; editing a saved one is not reported.
  late final _analytics = SourceFormAnalytics(editing: initial != null);

  /// Runs while a connection attempt can still be given up.
  Stopwatch? _attempt;

  /// The form finished: the source is saved and, from Home, being indexed.
  void markAdded() => _analytics.reached(SourceFormStep.added);

  final SourceManager manager;

  /// The connection being edited; null adds a new one.
  final SourceConfig? initial;
  SourceConfig? _saved;
  final SourceSignIn signIn;
  final bool _ownsSignIn;
  final Future<bool> Function(Uri)? openBrowser;
  final Future<String?> Function()? chooseDirectory;
  final Future<bool?> Function(String path)? checkLocalFolderHasVideos;
  final Future<List<DlnaDevice>> Function()? discoverDlna;
  final Future<List<DiscoveredLanService>> Function(SourceKind kind)?
  discoverLan;
  final Future<CloudTokens?> Function(SourceKind kind)? signInCloud;

  /// On a television: lets a phone sign in to the drives that do not allow it
  /// here. Owned by this controller.
  final CloudHandoffController? cloudHandoff;
  final CloudFileSource Function(
    SourceConfig config,
    CloudTokenSession session, {
    required bool ownsSession,
  })?
  cloudProviderFactory;

  /// Asks before a saved sign-in is sent to a host it was not made for.
  final Future<bool> Function(String host)? confirmReuseSignIn;

  /// Shows a failure to the user (the view toasts it).
  final void Function(String message) onFailure;

  late final String id;

  final name = TextEditingController();
  final address = TextEditingController();
  final username = TextEditingController();
  final password = SecretController();
  final port = TextEditingController();
  final path = TextEditingController();
  final domain = TextEditingController();
  final manualToken = SecretController();
  final localEndpoint = TextEditingController();
  final localFingerprint = TextEditingController();

  SourcePreset? _preset;
  SourcePreset? get preset => _preset;
  ({String address, String path, String port, bool https})? _customWebdavDraft;
  S3AccessMode _s3AccessMode = S3AccessMode.credentials;
  S3AccessMode get s3AccessMode => _s3AccessMode;
  CloudTokens? _cloudTokens;
  CloudAuthStatus _cloudAuthStatus = CloudAuthStatus.unauthorized;
  CloudAuthStatus get cloudAuthStatus => _cloudAuthStatus;
  String? _cloudAccountName;
  String? get cloudAccountName => _cloudAccountName;
  bool _cloudJustAuthorized = false;
  bool get cloudJustAuthorized => _cloudJustAuthorized;
  String _cloudRootId = '';
  String get cloudRootId => _cloudRootId;
  String _cloudDriveId = '';
  String _cloudFolderName = '/';

  /// Empty while the name of a saved folder is not known yet.
  String get cloudFolderName => _cloudFolderName;
  List<SourceEntry> _cloudFolders = [];
  List<SourceEntry> get cloudFolders => _cloudFolders;
  final _cloudParents = <(String, String)>[];
  bool get cloudCanBack => _cloudParents.isNotEmpty;
  bool get cloudConnected => _cloudAuthStatus == CloudAuthStatus.authorized;

  late SourceKind _kind;
  SourceKind get kind => _kind;
  late bool _remoteEnabled;
  bool get remoteEnabled => _remoteEnabled;
  late RemoteConnectionMode _connectionMode;
  RemoteConnectionMode get connectionMode => _connectionMode;

  /// frpc proxy name from the App-wide Relay connection.
  String? _remoteProxy;
  String? get remoteProxy => _remoteProxy;
  bool _https = false;
  bool get https => _https;
  bool _busy = false;
  bool get busy => _busy;
  bool _authorizing = false;
  bool get authorizing => _authorizing;
  bool _manualPlex = false;
  bool get manualPlex => _manualPlex;
  bool _advanced = false;
  bool get advanced => _advanced;
  List<PlexServer> _servers = [];
  List<PlexServer> get servers => _servers;
  PlexServer? _server;
  PlexServer? get server => _server;
  String? _plexAccount;
  String? get plexAccount => _plexAccount;
  String? _plexToken;
  Uri? _loginUri;
  Uri? get loginUri => _loginUri;
  String? _plexPinCode;
  String? get plexPinCode => _plexPinCode;
  int _loginGeneration = 0;
  List<DlnaDevice>? _devices;
  List<DlnaDevice>? get devices => _devices;
  DlnaDevice? _device;
  DlnaDevice? get device => _device;
  bool _searching = false;
  bool get searching => _searching;
  List<DiscoveredLanService>? _lanServices;
  List<DiscoveredLanService>? get lanServices => _lanServices;
  DiscoveredLanService? _lanService;
  DiscoveredLanService? get lanService => _lanService;
  bool _lanSearching = false;
  bool get lanSearching => _lanSearching;
  int _lanSearchGeneration = 0;

  /// The address filled in from discovery.
  String? _discoveredAddress;

  /// What the discovered device calls itself, while the address is still its.
  String? get discoveredName => address.text.trim() == _discoveredAddress
      ? _device?.name ?? _lanService?.name
      : null;
  bool get supportsLanDiscovery =>
      LanServiceDiscovery.supports(_kind) && _preset == null && !_remoteEnabled;
  LocalFolderPickStatus _localPickStatus = LocalFolderPickStatus.idle;
  LocalFolderPickStatus get localPickStatus => _localPickStatus;
  String? get localFolderName {
    final raw = address.text.trim();
    if (raw.isEmpty) return null;
    return _folderBaseName(raw);
  }

  bool _disposed = false;

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  void _fillConnection(SourceConfig config) {
    username.text = config.username;
    domain.text = config.domain;
    if (config.kind.oauth ||
        config.kind == SourceKind.local ||
        config.kind == SourceKind.dlna) {
      address.text = config.address;
      return;
    }
    final connection = SourceConnection.fromConfig(config);
    address.text = connection.host;
    port.text = '${connection.port}';
    path.text = connection.path;
    _https = connection.https;
  }

  // ---- Field changes ---------------------------------------------------------

  void changeKind(SourceKind kind) {
    _loginGeneration++;
    cancelCloudLogin();
    _kind = kind;
    _preset = null;
    _customWebdavDraft = null;
    _s3AccessMode = S3AccessMode.credentials;
    _cloudTokens = null;
    _cloudAuthStatus = CloudAuthStatus.unauthorized;
    _cloudAccountName = null;
    _cloudJustAuthorized = false;
    _cloudRootId = '';
    _cloudDriveId = '';
    _cloudFolderName = '/';
    _cloudFolders = [];
    _cloudParents.clear();
    _advanced = false;
    _manualPlex = false;
    _remoteEnabled = false;
    _remoteProxy = null;
    _connectionMode = RemoteConnectionMode.remoteOnly;
    _server = null;
    _servers = [];
    _plexAccount = null;
    _plexToken = null;
    _loginUri = null;
    _plexPinCode = null;
    _https = false;
    _devices = null;
    _device = null;
    _lanServices = null;
    _lanService = null;
    _lanSearching = false;
    _lanSearchGeneration++;
    _localPickStatus = LocalFolderPickStatus.idle;
    _filledByVoice = false;
    _heard.clear();
    for (final c in [
      address,
      username,
      password,
      port,
      path,
      domain,
      manualToken,
      localEndpoint,
      localFingerprint,
    ]) {
      c.clear();
    }
    _notify();
  }

  void changePreset(SourcePreset? preset) {
    if (_preset == preset) return;
    if (_preset == null && preset != null) {
      _customWebdavDraft = (
        address: address.text,
        path: path.text,
        port: port.text,
        https: _https,
      );
    }
    _preset = preset;
    // A cloud preset is on the public internet; no home relay is involved.
    if (preset != null) _remoteEnabled = false;
    _lanServices = null;
    _lanService = null;
    _lanSearching = false;
    _lanSearchGeneration++;
    if (preset == null) {
      final saved = _customWebdavDraft;
      address.text = saved?.address ?? '';
      path.text = saved?.path ?? '';
      port.text = saved?.port ?? '';
      _https = saved?.https ?? false;
    } else {
      address.text = preset.address;
      path.clear();
      port.clear();
      _https = false;
      normalizeAddress(notify: false);
    }
    _notify();
  }

  void setS3AccessMode(S3AccessMode mode) {
    if (_s3AccessMode == mode) return;
    _s3AccessMode = mode;
    _notify();
  }

  /// Whether what the user says can fill this form: a new connection made of
  /// an address and an account.
  bool get canFillByVoice =>
      initial == null &&
      switch (_kind) {
        SourceKind.jellyfin ||
        SourceKind.emby ||
        SourceKind.smb ||
        SourceKind.webdav ||
        SourceKind.ftp ||
        SourceKind.sftp => true,
        _ => false,
      };

  bool _filledByVoice = false;
  bool get filledByVoice => _filledByVoice;

  /// The text each field got from a recording.
  final _heard = <TextEditingController, String>{};

  /// Values from a recording that are still in the form. Typed values are left
  /// out: the user agreed to send recordings, not what they type.
  SourceVoiceDraft get heardByVoice {
    String? kept(TextEditingController field) =>
        _heard[field] == field.text ? _heard[field] : null;
    return SourceVoiceDraft(
      address: kept(address),
      port: int.tryParse(kept(port) ?? ''),
      username: kept(username),
      password: kept(password),
    );
  }

  /// Fills in what was heard and keeps everything else. The chosen type
  /// stays; the user checks the fields before connecting.
  void fillFromVoice(SourceVoiceDraft draft) {
    if (!canFillByVoice || !draft.hasFields) return;
    if (draft.address case final value?) {
      address.text = value;
      normalizeAddress(notify: false);
    }
    if (draft.port case final value?) {
      port.text = '$value';
      // The port sits under Advanced: show it, so it is checked as well.
      if (value != (_kind.standardPort ?? _kind.defaultPort)) _advanced = true;
    }
    if (draft.username case final value?) username.text = value;
    if (draft.password case final value?) password.text = value;
    _heard.addAll({
      if (draft.address != null) address: address.text,
      if (draft.port != null) port: port.text,
      if (draft.username != null) username: username.text,
      if (draft.password != null) password: password.text,
    });
    _filledByVoice = true;
    _notify();
  }

  /// Splits a pasted URL (or Windows UNC SMB path) into host, port, path and HTTPS.
  void normalizeAddress({bool notify = true}) {
    if (_kind.oauth || _kind == SourceKind.local || _kind == SourceKind.dlna) {
      return;
    }
    final raw = SourceConnection.withoutWebPage(_kind, address.text.trim());
    final isSmbUnc =
        _kind == SourceKind.smb && (raw.startsWith('//') || raw.contains('\\'));
    if (!raw.contains('://') && !isSmbUnc) {
      return;
    }
    final uri = SourceConnection.parse(_kind, raw);
    if (uri == null ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        uri.hasQuery ||
        uri.hasFragment ||
        !_kind.schemes.contains(uri.scheme)) {
      return;
    }
    _https = uri.scheme == 'https';
    port.text = uri.hasPort || _kind.standardPort == null
        ? '${uri.port}'
        : '${_kind.standardPort}';
    // Shown decoded: the address is encoded once, when it is put together.
    path.text = SourceConnection.pathOf(uri);
    address.text = uri.host.contains(':') ? '[${uri.host}]' : uri.host;
    if (notify) _notify();
  }

  void toggleAdvanced() {
    _advanced = !_advanced;
    if (_advanced) _analytics.detail(_kind.name, 'advanced_opened');
    if (_advanced) normalizeAddress(notify: false);
    _notify();
  }

  void setHttps(bool value) {
    _https = value;
    port.clear();
    _notify();
  }

  void setManualPlex(bool value) {
    _manualPlex = value;
    _notify();
  }

  void selectServer(PlexServer server) {
    _server = server;
    _analytics.detail(_kind.name, 'server_selected', field: 'server');
    _notify();
  }

  void selectDevice(DlnaDevice? device) {
    _device = device;
    if (device != null) {
      address.text = _discoveredAddress = device.location.toString();
    }
    _notify();
  }

  void _useLanService(DiscoveredLanService service) {
    _lanService = service;
    address.text = _discoveredAddress = service.address;
    _https = service.https;
    port.text = service.port == null ? '' : '${service.port}';
    path.text = service.path;
  }

  void selectLanService(DiscoveredLanService service) {
    _useLanService(service);
    _analytics.detail(_kind.name, 'server_selected', field: 'server');
    _notify();
  }

  void setRemoteEnabled(bool value) {
    _remoteEnabled = value;
    _remoteProxy ??= RemoteProxy.defaultFor(
      manager.remoteNetwork.proxies,
      _kind.name,
    )?.name;
    _notify();
  }

  void setRemoteProxy(String? proxy) {
    _remoteProxy = proxy;
    _notify();
  }

  void setConnectionMode(RemoteConnectionMode mode) {
    _connectionMode = mode;
    _notify();
  }

  // ---- Derived -----------------------------------------------------------------

  /// Proxies of the App-wide Relay connection by name; the saved proxy is
  /// included even when no longer offered (value null) so the user notices.
  Map<String, RemoteProxy?> get remoteProxies {
    final proxies = manager.remoteNetwork.proxies;
    return {
      for (final p in proxies) p.name: p,
      if (_remoteProxy != null && !proxies.any((p) => p.name == _remoteProxy))
        _remoteProxy!: null,
    };
  }

  bool get canSave =>
      !(_busy ||
          _kind.oauth && !cloudConnected ||
          (_kind == SourceKind.local || _kind == SourceKind.dlna) &&
              address.text.trim().isEmpty ||
          _kind == SourceKind.s3 &&
              _s3AccessMode == S3AccessMode.credentials &&
              (username.text.trim().isEmpty ||
                  (password.text.trim().isEmpty &&
                      initial?.hasSecret != true)) ||
          _kind == SourceKind.plex &&
              !_manualPlex &&
              _server == null &&
              (initial == null || _servers.isNotEmpty));

  String _connectionAddress() {
    normalizeAddress(notify: false);
    if (_kind.oauth) return '${_kind.name}://account';
    return _kind == SourceKind.local
        ? address.text
        : SourceConnection.address(
            _kind,
            address.text,
            port: port.text,
            path: path.text,
            https: _https,
          );
  }

  SourceConfig _draft() {
    final address = _connectionAddress();
    // A blank name stays blank: it displays as "type · address". Only a
    // server the user picked from sign-in discovery brings its own name.
    final defaultName =
        _server?.name ?? discoveredName ?? initial?.remote?.serviceName ?? '';
    final config =
        _saved ??
        initial ??
        SourceConfig(
          id: id,
          kind: _kind,
          name: '',
          address: '',
          presetId: _preset?.name,
        );
    // Hidden management policies are preserved when editing, never reset by
    // this connection form. Only the fields the user can see are changed.
    return config.copyWith(
      name: name.text.trim().isEmpty ? defaultName : name.text.trim(),
      cloudRootId: _cloudRootId,
      cloudDriveId: _cloudDriveId,
      address: address,
      username: _kind.oauth
          ? (_cloudAccountName ?? username.text).trim()
          : _kind == SourceKind.s3 && _s3AccessMode == S3AccessMode.publicAccess
          ? ''
          : username.text.trim(),
      domain: domain.text.trim(),
      remote: _remoteEnabled && _remoteProxy != null
          ? SourceRemote(
              proxy: _remoteProxy!,
              accountId: initial?.remote?.accountId,
              connectorId: initial?.remote?.connectorId,
              serviceName: initial?.remote?.serviceName,
              managedLocal: initial?.remote?.managedLocal ?? false,
              mode: _connectionMode,
              localAddress: localEndpoint.text.trim(),
              localTlsSha256: localFingerprint.text.trim(),
            )
          : null,
      clearRemote: !_remoteEnabled || _remoteProxy == null,
    );
  }

  // ---- Actions -------------------------------------------------------------------

  Future<bool?> _defaultCheckLocalFolderHasVideos(String folderPath) async {
    if (isAndroidContentUri(folderPath)) {
      var inspected = 0;
      const maxInspected = 500;
      final queue = <(String?, int)>[(null, 0)];
      while (queue.isNotEmpty && inspected < maxInspected) {
        final (docUri, depth) = queue.removeAt(0);
        final entries = await AndroidSafAccess.instance.listChildren(
          folderPath,
          documentUri: docUri,
        );
        for (final entry in entries) {
          inspected++;
          if (!entry.isFolder) {
            if (matchesScanExtension(entry.name, manager.scanExtensions)) {
              return true;
            }
          } else if (depth < 3) {
            queue.add((entry.id, depth + 1));
          }
          if (inspected >= maxInspected) return true;
        }
      }
      return false;
    }
    final dir = Directory(folderPath);
    if (!await dir.exists()) return false;
    var inspected = 0;
    const maxInspected = 500;
    final queue = <(Directory, int)>[(dir, 0)];
    while (queue.isNotEmpty && inspected < maxInspected) {
      final (current, depth) = queue.removeAt(0);
      await for (final entity in current.list(followLinks: false)) {
        inspected++;
        if (entity is File) {
          if (matchesScanExtension(
            _folderBaseName(entity.path),
            manager.scanExtensions,
          )) {
            return true;
          }
        } else if (entity is Directory && depth < 3) {
          queue.add((entity, depth + 1));
        }
        if (inspected >= maxInspected) return true;
      }
    }
    return false;
  }

  /// Android could not show the folder picker: nothing was denied.
  static const _pickerFailures = {'picker_unavailable', 'busy'};

  bool _isPermissionError(Object error) {
    if (error is FileSystemException) return true;
    if (error is PlatformException) {
      return !_pickerFailures.contains(error.code);
    }
    if (error is PluginException) {
      final code = error.code.toLowerCase();
      final msg = error.message.toLowerCase();
      return code.contains('permission') ||
          code.contains('denied') ||
          code.contains('unauthor') ||
          code.contains('access') ||
          msg.contains('permission') ||
          msg.contains('denied');
    }
    return false;
  }

  Future<void> pickDirectory() async {
    try {
      final picked =
          await (chooseDirectory?.call() ?? SourceManager.pickLocalFolder());
      if (_disposed) return;
      if (picked == null) {
        _analytics.detail(
          _kind.name,
          'folder_picker',
          field: 'folder',
          status: 'cancelled',
        );
        if (address.text.trim().isEmpty) {
          _localPickStatus = LocalFolderPickStatus.cancelled;
          _notify();
        }
        return;
      }
      address.text = picked;
      final hasVideos =
          await (checkLocalFolderHasVideos?.call(picked) ??
              _defaultCheckLocalFolderHasVideos(picked));
      if (_disposed) return;
      _analytics.detail(
        _kind.name,
        'folder_picker',
        field: 'folder',
        status: 'success',
        reason: hasVideos == false ? 'no_videos' : null,
      );
      _localPickStatus = hasVideos == false
          ? LocalFolderPickStatus.emptyOrNoVideos
          : LocalFolderPickStatus.ready;
      _notify();
    } catch (error) {
      if (_disposed) return;
      final denied = _isPermissionError(error);
      _analytics.detail(
        _kind.name,
        'folder_picker',
        field: 'folder',
        status: 'failed',
        error: error,
        reason: denied ? 'access_denied' : null,
      );
      if (denied) {
        _localPickStatus = LocalFolderPickStatus.permissionDenied;
        _notify();
      } else {
        onFailure(
          error is PlatformException && error.code == 'picker_unavailable'
              ? appStrings.pickFolderUnavailable
              : appStrings.pickFolderFailed,
        );
      }
    }
  }

  Future<bool> _open(Uri uri) =>
      openBrowser?.call(uri) ??
      launchUrl(uri, mode: LaunchMode.externalApplication);

  /// Opens the sign-in page again while waiting for Plex.
  Future<void> reopenSignIn() async {
    final uri = _loginUri;
    if (uri != null) await _open(uri);
  }

  Future<void> loginPlex({bool linkCodeOnly = false}) async {
    _analytics.reached(SourceFormStep.signIn);
    _analytics.detail(_kind.name, 'authorization', field: 'account');
    final generation = ++_loginGeneration;
    _busy = true;
    _authorizing = true;
    _loginUri = null;
    _plexPinCode = null;
    _servers = [];
    _server = null;
    _plexAccount = null;
    _plexToken = null;
    _notify();
    bool current() => !_disposed && generation == _loginGeneration;
    try {
      final pin = await signIn.startPlex(id, strong: !linkCodeOnly);
      if (!current()) return;
      _loginUri = pin.loginUri;
      _plexPinCode = linkCodeOnly ? pin.code : null;
      _notify();
      if (!linkCodeOnly && !await _open(pin.loginUri)) {
        throw PluginException('unsupported', appStrings.openBrowserFailed);
      }
      String? token;
      while (current() && token == null) {
        token = await signIn.pollPlex(id, pin);
        if (token == null) await Future<void>.delayed(Duration(seconds: 2));
      }
      if (!current() || token == null) return;
      final account = await signIn.plexUser(id, token);
      if (!current()) return;
      _plexAccount = account;
      _notify();
      final found = await signIn.plexServers(id, token);
      if (!current()) return;
      if (found.isEmpty) {
        throw PluginException('notFound', appStrings.noPlexServers);
      }
      _servers = found;
      _analytics.detail(
        _kind.name,
        'authorization',
        field: 'account',
        status: 'success',
      );
      if (initial != null) {
        _server = await _savedPlexServer(found);
        if (!current()) return;
      } else if (found.length == 1) {
        selectServer(found.single);
      }
    } catch (error) {
      if (current()) {
        _analytics.detail(
          _kind.name,
          'authorization',
          field: 'account',
          status: 'failed',
          error: error,
        );
        onFailure(
          error is PluginException
              ? error.message
              : appStrings.plexSignInFailed,
        );
      }
    } finally {
      if (current()) {
        _busy = false;
        _authorizing = false;
        _plexPinCode = null;
        _notify();
      }
    }
  }

  /// The server this source already uses, among those of the account that just
  /// signed in; null when it is not there and the user has to choose.
  Future<PlexServer?> _savedPlexServer(List<PlexServer> found) async {
    final saved = Uri.tryParse(initial!.address);
    if (saved != null) {
      bool same(Uri uri) =>
          uri.host.toLowerCase() == saved.host.toLowerCase() &&
          uri.port == saved.port;
      // `192-168-1-2.<server hash>.plex.direct`: the hash stays with a server
      // when its address changes.
      String? hash(Uri uri) {
        final parts = uri.host.toLowerCase().split('.');
        return parts.length == 4 && uri.host.endsWith('.plex.direct')
            ? parts[1]
            : null;
      }

      final savedHash = hash(saved);
      final byAddress = found.where((s) => s.connections.any(same)).toList();
      if (byAddress.length == 1) return byAddress.single;
      final byHash = savedHash == null
          ? const <PlexServer>[]
          : found
                .where((s) => s.connections.any((u) => hash(u) == savedHash))
                .toList();
      if (byHash.length == 1) return byHash.single;
    }
    String? token;
    try {
      token = await manager.storedSecret(id);
    } catch (_) {
      token = null; // Nothing saved to compare with.
    }
    final byToken = found.where((s) => s.token == token).toList();
    return byToken.length == 1 ? byToken.single : null;
  }

  Future<bool> disconnectCloud() async {
    _busy = true;
    _notify();
    try {
      await manager.remove(id);
      return !_disposed;
    } catch (_) {
      if (!_disposed) onFailure(appStrings.connectionFormFailed);
      return false;
    } finally {
      _busy = false;
      _notify();
    }
  }

  /// Whether this device can sign in to the chosen cloud drive.
  bool get canSignInCloud =>
      signInCloud != null || usesCloudHandoff || CloudOAuth.available(_kind);

  /// Whether a phone signs in to the chosen drive for this television.
  bool get usesCloudHandoff => cloudHandoff?.supports(_kind) ?? false;

  /// The code to enter on another device while this one waits for it.
  CloudDeviceCode? get cloudDeviceCode => _cloudDeviceCode;
  CloudDeviceCode? _cloudDeviceCode;

  /// Set while the sign-in happens where the system does not tell the app that
  /// the user gave up: in a desktop browser or on another device.
  Completer<void>? _cloudCancel;
  bool get canCancelCloudLogin => _cloudCancel != null;

  void cancelCloudLogin() {
    cloudHandoff?.cancel();
    final cancel = _cloudCancel;
    _cloudCancel = null;
    if (cancel != null && !cancel.isCompleted) cancel.complete();
    if (!_disposed) _notify();
  }

  Future<CloudTokens?> _signInCloud() async {
    if (signInCloud case final signIn?) return signIn(_kind);
    if (usesCloudHandoff) {
      return cloudHandoff!.run(_kind, account: _cloudAccountName);
    }
    final cancel = Completer<void>();
    if (CloudOAuth.usesLoopback) {
      _cloudCancel = cancel;
      _notify();
    }
    try {
      final tokens = await CloudOAuth.signIn(
        _kind,
        cancelled: cancel.future,
        onDeviceCode: (code) {
          if (_disposed) return cancel.complete();
          _cloudCancel = cancel;
          _cloudDeviceCode = code;
          _notify();
        },
      );
      // Cancelled while the code was being exchanged.
      return cancel.isCompleted ? null : tokens;
    } finally {
      if (identical(_cloudCancel, cancel)) _cloudCancel = null;
      _cloudDeviceCode = null;
    }
  }

  Future<void> loginCloud() async {
    _analytics.reached(SourceFormStep.signIn);
    _analytics.detail(_kind.name, 'authorization', field: 'account');
    final generation = ++_loginGeneration;
    final previousStatus = _cloudAuthStatus;
    final previousTokens = _cloudTokens;
    final previousAccount = (_cloudAccountName, username.text);
    final previousFolder = (_cloudRootId, _cloudDriveId, _cloudFolderName);
    _busy = true;
    _authorizing = true;
    _cloudAuthStatus = CloudAuthStatus.authorizing;
    _notify();
    try {
      final tokens = await _signInCloud();
      if (_disposed || generation != _loginGeneration) return;
      if (tokens == null) {
        _analytics.detail(
          _kind.name,
          'authorization',
          field: 'account',
          status: 'cancelled',
        );
        _cloudAuthStatus = previousStatus;
        return;
      }
      _cloudTokens = tokens;
      _cloudParents.clear();
      // The same account keeps its folder. OneDrive and Google Drive refuse a
      // saved drive of another account; Dropbox has no such id, so there the
      // folder itself has to open.
      var keptFolder = false;
      if (_cloudRootId.isNotEmpty) {
        try {
          await _loadCloudFolders();
          keptFolder = true;
        } on PluginException catch (error) {
          if (_disposed || generation != _loginGeneration) return;
          // Being offline says nothing about the account: keep the folder.
          if (!const {
            'authRequired',
            'permissionDenied',
            'notFound',
          }.contains(error.code)) {
            rethrow;
          }
        }
      }
      if (!keptFolder) {
        _cloudRootId = '';
        _cloudDriveId = '';
        await _loadCloudFolders();
      }
      _cloudAuthStatus = CloudAuthStatus.authorized;
      _cloudJustAuthorized = !keptFolder;
      _analytics.detail(
        _kind.name,
        'authorization',
        field: 'account',
        status: 'success',
      );
    } catch (error) {
      if (!_disposed && generation == _loginGeneration) {
        _cloudTokens = previousTokens;
        _cloudAccountName = previousAccount.$1;
        username.text = previousAccount.$2;
        _cloudRootId = previousFolder.$1;
        _cloudDriveId = previousFolder.$2;
        _cloudFolderName = previousFolder.$3;
        _analytics.detail(
          _kind.name,
          'authorization',
          field: 'account',
          status: 'failed',
          error: error,
        );
        if (error is PluginException && error.code == 'authRequired') {
          _cloudAuthStatus = CloudAuthStatus.expiredOrRevoked;
        } else {
          _cloudAuthStatus = previousStatus;
        }
        onFailure(
          error is PluginException
              ? error.message
              : appStrings.cloudSignInFailed,
        );
      }
    } finally {
      if (!_disposed && generation == _loginGeneration) {
        _busy = false;
        _authorizing = false;
        _notify();
      }
    }
  }

  /// Reads the name of the saved folder, so that editing shows where the
  /// source starts without changing anything.
  Future<void> loadSavedCloudFolder() async {
    final saved = initial;
    final root = _cloudRootId;
    if (saved == null ||
        !_kind.oauth ||
        root.isEmpty ||
        _cloudAuthStatus != CloudAuthStatus.authorized) {
      return;
    }
    bool current() =>
        !_disposed && _cloudTokens == null && _cloudRootId == root;
    CloudFileSource? provider;
    try {
      final session = await manager.cloudTokenSession(saved);
      if (!current()) return;
      provider = _cloudProvider(session, ownsSession: false);
      final folder = await provider.root();
      if (current()) _cloudFolderName = folder.name;
    } catch (error) {
      if (current() &&
          !_busy &&
          error is PluginException &&
          error.code == 'authRequired') {
        _cloudAuthStatus = CloudAuthStatus.expiredOrRevoked;
      }
    } finally {
      await provider?.dispose();
      _notify();
    }
  }

  CloudFileSource _cloudProvider(
    CloudTokenSession session, {
    required bool ownsSession,
  }) =>
      cloudProviderFactory?.call(_draft(), session, ownsSession: ownsSession) ??
      manager.createCloudPreview(_draft(), session, ownsSession: ownsSession);

  Future<void> _loadCloudFolders() async {
    final shared = _cloudTokens == null && initial != null;
    if (!shared && _cloudTokens == null) return;
    CloudFileSource? provider;
    try {
      final session = shared
          ? await manager.cloudTokenSession(initial!)
          : CloudTokenSession(
              _kind,
              _cloudTokens!,
              persist: (next) async {
                _cloudTokens = next;
              },
            );
      provider = _cloudProvider(session, ownsSession: !shared);
      final folder = await provider.root();
      _cloudDriveId = await provider.accountId ?? '';
      final acctName = await provider.accountName;
      if (acctName != null && acctName.trim().isNotEmpty) {
        _cloudAccountName = acctName.trim();
        username.text = _cloudAccountName!;
      }
      _cloudRootId = folder.id;
      _cloudFolderName = folder.name;
      final folders = <SourceEntry>[];
      int? offset = 0;
      do {
        final page = await provider.browse(
          BrowseRequest(offset: offset!, limit: 200),
          CallContext.forInstance(id),
        );
        folders.addAll(page.entries.where((e) => e.isFolder));
        offset = page.nextOffset;
      } while (offset != null && !_disposed);
      if (!_disposed) {
        _cloudFolders = folders;
        if (!shared) _cloudTokens = session.tokens;
        _cloudAuthStatus = CloudAuthStatus.authorized;
      }
    } on PluginException catch (error) {
      if (error.code == 'authRequired') {
        _cloudAuthStatus = CloudAuthStatus.expiredOrRevoked;
      }
      rethrow;
    } finally {
      await provider?.dispose();
    }
  }

  Future<void> selectAllCloudFiles() async {
    final previous = (_cloudRootId, _cloudFolderName);
    _busy = true;
    _notify();
    try {
      _cloudRootId = '';
      await _loadCloudFolders();
      _cloudParents.clear();
    } catch (error) {
      _cloudRootId = previous.$1;
      _cloudFolderName = previous.$2;
      if (!_disposed) {
        onFailure(
          error is PluginException
              ? error.message
              : appStrings.cloudSignInFailed,
        );
      }
    } finally {
      _busy = false;
      _notify();
    }
  }

  Future<void> browseCloudFolder([
    SourceEntry? folder,
    bool back = false,
  ]) async {
    final previous = (_cloudRootId, _cloudFolderName);
    _busy = true;
    _notify();
    try {
      if (back && _cloudParents.isNotEmpty) {
        final parent = _cloudParents.removeLast();
        _cloudRootId = parent.$1;
        _cloudFolderName = parent.$2;
      } else if (folder != null) {
        _cloudParents.add(previous);
        _cloudRootId = folder.ref.id;
        _cloudFolderName = folder.name;
      }
      await _loadCloudFolders();
    } catch (error) {
      _cloudRootId = previous.$1;
      _cloudFolderName = previous.$2;
      if (!_disposed) {
        onFailure(
          error is PluginException
              ? error.message
              : appStrings.cloudSignInFailed,
        );
      }
    } finally {
      _busy = false;
      _notify();
    }
  }

  Future<void> searchDlna() async {
    _searching = true;
    _notify();
    try {
      final found = await (discoverDlna?.call() ?? DlnaDiscovery.search());
      if (_disposed) return;
      _devices = found;
      _analytics.detail(
        _kind.name,
        'discovery',
        field: 'server',
        status: found.isEmpty ? 'failed' : 'success',
        reason: found.isEmpty ? 'no_servers' : null,
      );
      if (found.length == 1 && address.text.trim().isEmpty) {
        selectDevice(found.single);
      }
    } catch (error) {
      if (!_disposed) {
        _devices = const [];
        _analytics.detail(
          _kind.name,
          'discovery',
          field: 'server',
          status: 'failed',
          error: error,
        );
      }
    } finally {
      _searching = false;
      _notify();
    }
  }

  Future<void> searchLanServices() async {
    if (!supportsLanDiscovery || _lanSearching) return;
    final gen = ++_lanSearchGeneration;
    final kind = _kind;
    _lanSearching = true;
    _notify();
    try {
      final found =
          await (discoverLan?.call(kind) ?? LanServiceDiscovery.search(kind));
      if (_disposed || gen != _lanSearchGeneration) return;
      _lanServices = found;
      _analytics.detail(
        kind.name,
        'discovery',
        field: 'server',
        status: found.isEmpty ? 'failed' : 'success',
        reason: found.isEmpty ? 'no_servers' : null,
      );
      if (found.length == 1 && address.text.trim().isEmpty) {
        _useLanService(found.single);
      }
    } catch (error) {
      if (!_disposed && gen == _lanSearchGeneration) {
        _lanServices = const [];
        _analytics.detail(
          kind.name,
          'discovery',
          field: 'server',
          status: 'failed',
          error: error,
        );
      }
    } finally {
      if (!_disposed && gen == _lanSearchGeneration) {
        _lanSearching = false;
        _notify();
      }
    }
  }

  /// Validates the first step without attempting sign-in or saving.
  Future<String?> checkAddress() async {
    _busy = true;
    _notify();
    try {
      if (_remoteEnabled && _remoteProxy == null) {
        throw FormatException(appStrings.remoteNoProxies);
      }
      final draft = _draft();
      await manager.checkDraftAddress(draft);
      return _disposed ? null : draft.address;
    } catch (error) {
      if (!_disposed) {
        onFailure(
          error is FormatException
              ? error.message
              : error is PluginException
              ? error.message
              : appStrings.errExtUnreachable,
        );
      }
      return null;
    } finally {
      _busy = false;
      _notify();
    }
  }

  /// The LAN host a source reached through a Relay also connects to.
  static String _localHost(SourceConfig config) {
    final remote = config.remote;
    if (remote == null || remote.mode == RemoteConnectionMode.remoteOnly) {
      return '';
    }
    return Uri.tryParse(remote.localAddress ?? '')?.host.toLowerCase() ?? '';
  }

  /// Whether the saved sign-in may be tried at the address of [next]. Another
  /// port or path on the same host is the user's own server; any other host, a
  /// plain connection or a relay needs their word.
  Future<bool> _mayReuseSignIn(SourceConfig saved, SourceConfig next) async {
    final from = Uri.parse(saved.address);
    final to = Uri.parse(next.address);
    final local = _localHost(next);
    final sameServer =
        from.host.toLowerCase() == to.host.toLowerCase() &&
        !(from.scheme == 'https' && to.scheme != 'https') &&
        saved.remote?.proxy == next.remote?.proxy;
    final sameLocal = local.isEmpty || local == _localHost(saved);
    if (sameServer && sameLocal) return true;
    final hosts = {if (!sameServer) to.host, if (!sameLocal) local};
    return await confirmReuseSignIn?.call(hosts.join(', ')) ?? false;
  }

  /// Keeps the saved password, key or token from reaching a server the user
  /// has not agreed to. An empty [secret] means the saved one would be sent;
  /// a refusal empties [input] so that it has to be entered again.
  Future<void> _guardSavedSecret(
    SourceConfig draft,
    String secret, {
    required String message,
    SecretController? input,
  }) async {
    final saved = _saved ?? initial;
    if (saved == null || secret.isNotEmpty || !draft.hasSecret) return;
    if (await _mayReuseSignIn(saved, draft) || _disposed) return;
    input?.forgetStored();
    throw PluginException('authRequired', message);
  }

  /// Tests and saves the connection; true once saved.
  Future<bool> save({bool guest = false, bool keepPassword = false}) async {
    final attempt = _attempt = Stopwatch()..start();
    final sourceType = _kind.name;
    _analytics.detail(sourceType, 'submit');
    var stage = 'validation';
    String? field;

    Future<void> testConnection(SourceConfig draft, String secret) async {
      stage = 'connection_test';
      field = null;
      await manager.testDraft(draft, secret);
      _analytics.detail(sourceType, stage, status: 'success');
    }

    _busy = true;
    _notify();
    try {
      if (_remoteEnabled && _remoteProxy == null) {
        field = 'remote_proxy';
        throw FormatException(appStrings.remoteNoProxies);
      }
      var secret = '';
      if (_kind == SourceKind.plex && !_manualPlex && _server != null) {
        stage = 'connection_test';
        field = 'server';
        final connected = await signIn.connectPlex(id, _server!);
        if (_disposed) return false;
        _fillConnection(
          SourceConfig(
            id: id,
            kind: _kind,
            name: _server!.name,
            address: connected.toString(),
          ),
        );
        _plexToken = _server!.token;
      }
      if (_kind.oauth) {
        stage = 'connection_test';
        field = 'folder';
        await _loadCloudFolders();
      }
      stage = 'validation';
      field = 'address';
      var draft = _draft();
      // Both fields blank means guest access, also for a source that had an
      // account: the saved password goes with it.
      guest =
          guest ||
          _kind.optionalCredential &&
              _kind != SourceKind.s3 &&
              _preset == null &&
              draft.username.isEmpty &&
              password.text.isEmpty &&
              (password.hasStored || initial?.username.isNotEmpty == true);
      if (guest) draft = draft.copyWith(username: '', hasSecret: false);
      switch (_kind) {
        case SourceKind.onedrive ||
            SourceKind.dropbox ||
            SourceKind.googledrive:
          secret = _cloudTokens?.encode() ?? '';
          await testConnection(draft, secret);
        case SourceKind.local || SourceKind.dlna:
          await testConnection(draft, '');
        case SourceKind.smb ||
            SourceKind.webdav ||
            SourceKind.ftp ||
            SourceKind.sftp:
          if (_kind == SourceKind.webdav && _preset != null) {
            if (username.text.trim().isEmpty ||
                (password.edited.isEmpty && initial?.hasSecret != true)) {
              field = username.text.trim().isEmpty ? 'username' : 'password';
              throw FormatException(appStrings.webdavPresetCredentialsRequired);
            }
          }
          secret = guest ? '' : password.edited;
          field = 'password';
          await _guardSavedSecret(
            draft,
            secret,
            input: password,
            message: appStrings.errPasswordForNewAddress,
          );
          if (_disposed) return false;
          await testConnection(draft, secret);
        case SourceKind.s3:
          if (_s3AccessMode == S3AccessMode.publicAccess) {
            draft = draft.copyWith(username: '', hasSecret: false);
            secret = '';
          } else {
            if (username.text.trim().isEmpty) {
              field = 'access_key';
              throw FormatException(appStrings.s3AccessKeyRequired);
            }
            if (password.edited.isEmpty && initial?.hasSecret != true) {
              field = 'secret_key';
              throw FormatException(appStrings.s3SecretKeyRequired);
            }
            secret = password.edited;
            field = 'secret_key';
            await _guardSavedSecret(
              draft,
              secret,
              input: password,
              message: appStrings.s3SecretKeyRequired,
            );
            if (_disposed) return false;
          }
          await testConnection(draft, secret);
        case SourceKind.jellyfin || SourceKind.emby:
          final initial = _saved ?? this.initial;
          final newAccount =
              initial == null ||
              !initial.hasSecret ||
              password.text.isNotEmpty ||
              draft.username != initial.username;
          final moved =
              draft.address != initial?.address ||
              draft.remote?.proxy != initial?.remote?.proxy ||
              initial != null && _localHost(draft) != _localHost(initial);
          var signedIn = !newAccount && !moved;
          if (!newAccount && moved && await _mayReuseSignIn(initial, draft)) {
            if (_disposed) return false;
            try {
              await testConnection(draft, '');
              signedIn = true;
            } on PluginException catch (error) {
              // Not the server that issued it: sign in there instead.
              if (error.code != 'authRequired') rethrow;
            }
          }
          if (_disposed) return false;
          if (signedIn && moved) break;
          if (!signedIn) {
            stage = 'authorization';
            field = null;
            try {
              final session = await signIn.jellyfin(
                manager.withRemoteRoute(draft),
                password.text,
              );
              _analytics.detail(sourceType, stage, status: 'success');
              draft = draft.copyWith(userId: session.userId, clearExpiry: true);
              secret = session.token;
            } on PluginException catch (error) {
              if (newAccount || error.code != 'authRequired') rethrow;
              field = 'password';
              throw PluginException(
                'authRequired',
                appStrings.errPasswordForNewAddress,
              );
            }
          }
          await testConnection(draft, secret);
        case SourceKind.plex:
          secret = _manualPlex ? manualToken.edited : _plexToken ?? '';
          field = _manualPlex ? 'token' : 'account';
          final missing = _manualPlex
              ? appStrings.enterToken
              : appStrings.signInPlexFirst;
          if (initial?.hasSecret != true && secret.isEmpty) {
            throw PluginException('authRequired', missing);
          }
          await _guardSavedSecret(
            draft,
            secret,
            input: _manualPlex ? manualToken : null,
            message: missing,
          );
          if (_disposed) return false;
          await testConnection(draft, secret);
      }
      if (_disposed) return false;
      _attempt = null;
      stage = 'save';
      field = null;
      await manager.save(draft, secret);
      _analytics.attempted(_kind.name, attempt.elapsed);
      _saved = manager.configs.where((c) => c.id == id).firstOrNull;
      if (!_disposed && !keepPassword) password.clear();
      return !_disposed;
    } catch (error) {
      // Closing the form has already reported an attempt that it gave up.
      if (!_disposed || _attempt == null) {
        _analytics.detail(
          sourceType,
          stage,
          field: field,
          status: 'failed',
          error: error,
        );
        _analytics.attempted(sourceType, attempt.elapsed, error: error);
      }
      if (!_disposed) {
        if (_kind.oauth &&
            error is PluginException &&
            error.code == 'authRequired') {
          _cloudAuthStatus = CloudAuthStatus.expiredOrRevoked;
        }
        onFailure(
          error is FormatException
              ? error.message
              : error is PluginException
              ? error.message
              : appStrings.connectionFormFailed,
        );
      }
      return false;
    } finally {
      _attempt = null;
      _busy = false;
      _notify();
    }
  }

  @override
  void dispose() {
    if (_attempt case final attempt?) {
      _analytics.attempted(_kind.name, attempt.elapsed, cancelled: true);
    }
    if (!_busy && !canSave) {
      final fields = switch (_kind) {
        SourceKind.local => ['folder'],
        SourceKind.dlna => ['address'],
        SourceKind.plex => [_servers.isEmpty ? 'account' : 'server'],
        SourceKind.s3 => [
          if (username.text.trim().isEmpty) 'access_key',
          if (password.text.trim().isEmpty) 'secret_key',
        ],
        _ => ['account'],
      };
      for (final field in fields) {
        _analytics.detail(_kind.name, 'blocked_on_exit', field: field);
      }
    }
    _analytics.closed(_kind.name);
    _disposed = true;
    _loginGeneration++;
    cancelCloudLogin();
    cloudHandoff?.dispose();
    if (_ownsSignIn) signIn.close();
    for (final c in [
      name,
      address,
      username,
      password,
      port,
      path,
      domain,
      manualToken,
      localEndpoint,
      localFingerprint,
    ]) {
      c.dispose();
    }
    super.dispose();
  }
}
