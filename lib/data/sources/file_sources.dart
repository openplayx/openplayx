import 'dart:async';
import 'dart:math';
import 'dart:io';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;

import 'directory_worker.dart';

import 'package:smb_connect/smb_connect.dart';
// The pinned SMB client does not expose its typed failures at the entry point.
// ignore: implementation_imports
import 'package:smb_connect/src/exceptions.dart'
    show SmbAuthException, SmbException;

import '../../core/capabilities/source_capability.dart';
import '../../core/capabilities/source_subtitle.dart';
import 'source_config.dart';
import '../remote_access/remote_transport.dart';
import 'source_schema.dart';
import 'stream_gateway.dart';
import 'stream_range_reader.dart';
import 'mp4_index_cache.dart';
import 'natural_compare.dart';
import 'video_cache_pool.dart';
import 'video_cache_session.dart';
import 'video_read_ahead.dart';
import 'cached_video_reader.dart';
import 'cached_file_range.dart';
import 'resuming_reader.dart';
import 'playback_warmup.dart';
import 'disc_directory.dart';
import 'android_saf_access.dart';
import '../../l10n/l10n.dart';

void checkOwnership(String id, ResourceRef? ref, CallContext context) {
  if (context.instanceId != id || (ref != null && ref.instanceId != id)) {
    throw PluginException(
      'permissionDenied',
      appStrings.errResourceNotThisSource,
    );
  }
}

BrowseResult pageEntries(
  List<SourceEntry> entries,
  BrowseRequest request, {
  bool sorted = false,
}) {
  if (!sorted) entries.sort(compareEntries);
  final end = (request.offset + request.limit).clamp(0, entries.length);
  return BrowseResult(
    List.unmodifiable(
      entries.sublist(request.offset.clamp(0, entries.length), end),
    ),
    nextOffset: end < entries.length ? end : null,
  );
}

/// One bounded directory snapshot per source; a new first page refreshes it.
/// Subsequent pages avoid repeating SMB listing/local stats and sorting.
class _DirectoryPages {
  String? _path;
  List<SourceEntry>? _entries;
  DateTime? _loaded;
  BrowseResult? cached(String path, BrowseRequest request) {
    if (request.offset == 0 ||
        path != _path ||
        _entries == null ||
        DateTime.now().difference(_loaded!) > const Duration(minutes: 2))
      return null;
    return pageEntries(_entries!, request, sorted: true);
  }

  void clear() {
    _path = null;
    _entries = null;
    _loaded = null;
  }

  BrowseResult store(
    String path,
    List<SourceEntry> entries,
    BrowseRequest request,
  ) {
    final page = pageEntries(entries, request);
    _path = path;
    _loaded = DateTime.now();
    // Large directories are cached, but memory cannot grow across directories.
    _entries = entries.length <= 200000 ? entries : null;
    return page;
  }
}

class LocalFolderPlugin
    implements Plugin, SourceCapability, SourceAttachmentCapability {
  LocalFolderPlugin(this.config, {this.background = false});
  final bool background;
  DirectoryWorker? _worker;
  final SourceConfig config;
  final _pages = _DirectoryPages();
  @override
  PluginManifest get manifest => SourceSchemas.forKind(SourceKind.local);

  bool get _isSaf => isAndroidContentUri(config.address);

  @visibleForTesting
  static bool? debugAndroid;

  bool get _isLegacyAndroidSharedStorage =>
      (debugAndroid ?? Platform.isAndroid) &&
      (config.address.startsWith('/storage/emulated/') ||
          config.address.startsWith('/sdcard/'));

  Future<BrowseResult> _browseSaf(BrowseRequest request) async {
    final cacheKey = request.node?.id ?? config.address;
    final cached = _pages.cached(cacheKey, request);
    if (cached != null) return cached;
    final children = await AndroidSafAccess.instance.listChildren(
      config.address,
      documentUri: request.node?.id,
    );
    final entries = <SourceEntry>[];
    for (final child in children) {
      final relative = androidSafRelativePath(
        config.address,
        child.id,
        fallbackName: child.name,
      );
      if (!config.allows(relative, directory: child.isFolder)) continue;
      entries.add(
        SourceEntry(
          ResourceRef(config.id, child.id),
          child.name,
          isFolder: child.isFolder,
          size: child.size,
        ),
      );
    }
    return _pages.store(cacheKey, entries, request);
  }

  Future<PlayableStream> _resolveSaf(ResolveRequest request) async {
    final uri = request.resource.id;
    final stat = await AndroidSafAccess.instance.statDocument(uri);
    if (stat.isFolder) {
      throw PluginException('invalidInput', appStrings.errChooseFile);
    }
    final length = stat.size;
    if (length == null || length < 0) {
      throw PluginException(
        'ioError',
        appStrings.errSourceUnreachable,
        retryable: true,
      );
    }
    const chunkSize = 256 * 1024;
    return StreamGateway.ranged(
      length: length,
      filename: stat.name,
      read: (start, end) async* {
        var position = start;
        while (position <= end) {
          final count = min(chunkSize, end - position + 1);
          final bytes = await AndroidSafAccess.instance.readRange(
            uri,
            position,
            count,
          );
          if (bytes.isEmpty) break;
          yield bytes;
          position += bytes.length;
        }
      },
    );
  }

  Future<List<int>> _readAttachmentSaf(ResourceRef ref, int maxBytes) async {
    final stat = await AndroidSafAccess.instance.statDocument(ref.id);
    if (stat.isFolder) {
      throw PluginException('invalidInput', appStrings.errChooseFile);
    }
    if (stat.size != null && stat.size! > maxBytes) {
      throw PluginException('quotaExceeded', appStrings.errAttachmentTooLarge);
    }
    const chunkSize = 256 * 1024;
    final bytes = <int>[];
    var offset = 0;
    while (true) {
      final remaining = maxBytes - bytes.length + 1;
      final toRead = min(chunkSize, remaining);
      final chunk = await AndroidSafAccess.instance.readRange(
        ref.id,
        offset,
        toRead,
      );
      if (chunk.isEmpty) break;
      if (bytes.length + chunk.length > maxBytes) {
        throw PluginException('quotaExceeded', appStrings.errAttachmentTooLarge);
      }
      bytes.addAll(chunk);
      offset += chunk.length;
      if (stat.size != null && offset >= stat.size!) break;
    }
    return bytes;
  }

  /// Tells a missing or forbidden file apart from a source that is gone:
  /// a scan passes over the first two and must stop at the last.
  Future<T> _translated<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on FileSystemException catch (error) {
      if (error is PathAccessException) {
        throw PluginException('permissionDenied', appStrings.errPathDenied);
      }
      if (error is! PathNotFoundException) rethrow;
      await _checkRoot();
      throw PluginException('notFound', appStrings.errFileNotFound);
    }
  }

  Future<void> _checkRoot() async {
    if (await Directory(config.address).exists()) return;
    // The folder itself is gone, such as on a drive that was unplugged.
    throw PluginException(
      'networkUnavailable',
      appStrings.errSourceUnreachable,
      retryable: true,
      reason: 'source_missing',
    );
  }

  Future<Uri?> _disc(String path) async {
    final uri = await discDirectoryUri(path);
    if (uri == null) return null;
    // Native readers open sibling files themselves. Validate the disc root
    // and every child against authorization, scope, and symlink boundaries.
    final discPath = uri.replace(scheme: 'file').toFilePath();
    await _path(discPath);
    await for (final child in Directory(
      discPath,
    ).list(recursive: true, followLinks: false)) {
      if (child is Link) {
        throw PluginException(
          'permissionDenied',
          appStrings.errOutsideAuthorizedFolder,
        );
      }
      await _path(child.path);
    }
    return uri;
  }

  Future<String> _path(String? id) async {
    final root = await Directory(config.address).resolveSymbolicLinks();
    final candidate = id ?? root;
    final type = await FileSystemEntity.type(candidate);
    if (type == FileSystemEntityType.notFound) {
      await _checkRoot();
      throw PluginException('notFound', appStrings.errFileNotFound);
    }
    final resolved = type == FileSystemEntityType.directory
        ? await Directory(candidate).resolveSymbolicLinks()
        : await File(candidate).resolveSymbolicLinks();
    final separator = Platform.pathSeparator;
    final prefix = root.endsWith(separator) ? root : '$root$separator';
    if (resolved != root && !resolved.startsWith(prefix)) {
      throw PluginException(
        'permissionDenied',
        appStrings.errOutsideAuthorizedFolder,
      );
    }
    final relative = resolved == root
        ? ''
        : resolved.substring(prefix.length).replaceAll('\\', '/');
    if (!config.allows(
      relative,
      directory: type == FileSystemEntityType.directory,
    )) {
      throw PluginException('permissionDenied', appStrings.errOutsideScope);
    }
    return resolved;
  }

  @override
  Future<BrowseResult> browse(
    BrowseRequest request,
    CallContext context,
  ) async {
    checkOwnership(config.id, request.node, context);
    if (_isSaf) return _browseSaf(request);
    if (background)
      return (_worker ??= DirectoryWorker(config, '')).browse(request);
    return _translated(() => _browseFolder(request));
  }

  Future<BrowseResult> _browseFolder(BrowseRequest request) async {
    final directory = Directory(await _path(request.node?.id));
    final cached = _pages.cached(directory.path, request);
    if (cached != null) return cached;
    final root = await Directory(config.address).resolveSymbolicLinks();
    final entries = <SourceEntry>[];
    await for (final file in directory.list(followLinks: false)) {
      // Symlinks cannot escape the selected directory, and aren't navigated.
      if (file is! File && file is! Directory) continue;
      final relative = file.path
          .substring(
            root.endsWith(Platform.pathSeparator)
                ? root.length
                : root.length + 1,
          )
          .replaceAll('\\', '/');
      if (!config.allows(relative, directory: file is Directory)) continue;
      Uri? disc;
      if (file is Directory) {
        try {
          disc = await _disc(file.path);
        } on PluginException {
          continue;
        } on FileSystemException {
          // Not readable as a disc; opening the folder reports why.
        }
      }
      entries.add(
        SourceEntry(
          ResourceRef(config.id, file.path),
          disc != null
              ? discName(file.path)
              : file.uri.pathSegments.where((s) => s.isNotEmpty).last,
          isFolder: file is Directory && disc == null,
          isDisc: disc != null,
          size: file is File ? (await file.stat()).size : null,
        ),
      );
    }
    // Without the permission Android shows shared storage as empty. A folder
    // that only holds subfolders is a normal library.
    if (_isLegacyAndroidSharedStorage &&
        request.node == null &&
        entries.isEmpty) {
      throw PluginException(
        'permissionDenied',
        appStrings.localFolderPermissionDenied,
      );
    }
    return _pages.store(directory.path, entries, request);
  }

  @override
  Future<PlayableStream> resolve(
    ResolveRequest request,
    CallContext context,
  ) async {
    checkOwnership(config.id, request.resource, context);
    if (_isSaf) return _resolveSaf(request);
    await _checkRoot();
    return _translated(() async {
      final file = File(await _path(request.resource.id));
      final disc = await _disc(file.path);
      if (disc != null) return PlayableStream(disc);
      if (await FileSystemEntity.type(file.path) != FileSystemEntityType.file) {
        throw PluginException('invalidInput', appStrings.errChooseFile);
      }
      return PlayableStream(file.uri);
    });
  }

  @override
  Future<List<int>> readAttachment(
    ResourceRef ref,
    CallContext context, {
    required int maxBytes,
  }) async {
    checkOwnership(config.id, ref, context);
    validateAttachment(ref, maxBytes);
    if (_isSaf) return _readAttachmentSaf(ref, maxBytes);
    return _translated(() => _readFile(ref, maxBytes));
  }

  Future<List<int>> _readFile(ResourceRef ref, int maxBytes) async {
    final file = File(await _path(ref.id));
    if (await file.length() > maxBytes) {
      throw PluginException('quotaExceeded', appStrings.errAttachmentTooLarge);
    }
    final bytes = <int>[];
    await for (final chunk in file.openRead()) {
      if (bytes.length + chunk.length > maxBytes) {
        throw PluginException(
          'quotaExceeded',
          appStrings.errAttachmentTooLarge,
        );
      }
      bytes.addAll(chunk);
    }
    return bytes;
  }

  @override
  Future<void> dispose() async {
    await _worker?.close();
    _pages.clear();
  }
}

class SmbPlugin
    implements
        Plugin,
        SourceCapability,
        SourceAttachmentCapability,
        SourceWriteCapability,
        SourceWarmupCapability,
        SourcePlaybackPreparationCapability {
  SmbPlugin(
    this.config,
    String password, {
    this.background = false,
    String cacheNamespace = 'local',
    VideoCachePool? cachePool,
  }) : _access = SmbAccess(config, password),
       _videoCache = cachePool ?? VideoCachePool.shared,
       _cacheNamespace = cacheNamespace,
       _inheritedCacheScope = null,
       _indexOwner = Object(),
       _ownsIndexOwner = true;
  SmbPlugin.withAccess(
    this.config,
    this._access, {
    Object? indexOwner,
    String? cacheScope,
    VideoCachePool? cachePool,
  }) : background = false,
       _videoCache = cachePool ?? VideoCachePool.shared,
       _cacheNamespace = 'local',
       _inheritedCacheScope = cacheScope,
       _indexOwner = indexOwner ?? Object(),
       _ownsIndexOwner = indexOwner == null;
  final bool background;
  DirectoryWorker? _worker;
  final SourceConfig config;
  final _pages = _DirectoryPages();
  final SmbAccess _access;
  final VideoCachePool _videoCache;
  final String _cacheNamespace;
  final String? _inheritedCacheScope;
  late final String _diskScope =
      _inheritedCacheScope ??
      sha256
          .convert(
            utf8.encode(
              jsonEncode([
                _cacheNamespace,
                config.id,
                config.address,
                config.username,
                config.domain,
                config.remote?.accountId,
                _access._password,
              ]),
            ),
          )
          .toString();

  Future<VideoCacheFile?> _diskFile(String path, SmbFile file) async {
    if (!_videoCache.enabled) return null;
    try {
      return await _videoCache.file(
        scope: _diskScope,
        path: path,
        version: [
          _fileVersion(file).$1,
          _fileVersion(file).$2,
          _fileVersion(file).$3,
        ],
        length: file.size,
      );
    } catch (_) {
      return null;
    }
  }

  final Object _indexOwner;
  final bool _ownsIndexOwner;
  final _indexPreparations = <PlaybackPreparationCancellation>{};
  bool _disposed = false;

  static (int, int, int) _fileVersion(SmbFile file) =>
      (file.size, file.lastModified, file.createTime);
  String _memoryPath(String path, VideoCacheFile? disk) =>
      disk == null ? path : '$path#video-pool-${disk.generation}';

  /// On this network the index arrives at once anyway.
  @override
  bool get preparesPlayback =>
      videoRouteForConfig(config) != VideoSourceRoute.lan;

  @override
  Future<void> preparePlayback(
    ResourceRef resource,
    CallContext context,
    PlaybackPreparationCancellation cancellation,
  ) async {
    checkOwnership(config.id, resource, context);
    final path = _path(resource.id);
    // Both metered and unmetered sources use the normal RemoteTransport
    // leases, so speculative bytes retain normal authorization and metering.
    if (_disposed ||
        !_videoCache.enabled ||
        cancellation.cancelled ||
        !preparesPlayback ||
        !['.mp4', '.m4v', '.mov'].any(path.toLowerCase().endsWith)) {
      return;
    }
    final access = SmbAccess(
      config,
      _access._password,
      connector: _access.connector,
    );
    _indexPreparations.add(cancellation);
    var cancelled = false;
    final unlisten = cancellation.listen(() {
      cancelled = true;
      // This connection belongs only to prefetch; aborting it cannot close
      // browsing or a player's independent SMB socket.
      final live = access._live;
      if (live != null) {
        unawaited(live.transport.close().catchError((Object _) {}));
      }
      unawaited(access.close().catchError((Object _) {}));
    });
    bool wanted() =>
        !cancelled &&
        !cancellation.cancelled &&
        !_disposed &&
        _videoCache.enabled;
    try {
      if (!wanted()) return;
      // Initialize the share on the connection playback will take. The large
      // speculative read still owns its own independently cancellable socket.
      if (_playbackScoped && !_cold) {
        await _prepareWarmPlayback().catchError((Object _) {});
      }
      final playback = _playbackScoped ? _warmPlayback ?? _access : _access;
      await playback.run((connection) async {
        if (wanted()) await connection.file('/${SmbConnect.getShare(path)}');
      }, quick: true);
      if (!wanted()) return;
      await access.run((connection) async {
        if (!wanted()) return;
        final file = await connection.file(path);
        if (!file.isExists || file.isDirectory() || !wanted()) return;
        final disk = await _diskFile(path, file);
        await Mp4IndexCache.shared.prepare(
          scope: _indexOwner,
          path: _memoryPath(path, disk),
          length: file.size,
          version: _fileVersion(file),
          open: () {
            final ramp = SmbReadRamp();
            return disk == null
                ? connection.open(file, readRamp: ramp)
                : Future.value(
                    CachedVideoReader(
                      disk,
                      ramp: ramp,
                      open: () => connection.open(file, readRamp: ramp),
                    ),
                  );
          },
          unchanged: () async =>
              _fileVersion(await connection.file(path)) == _fileVersion(file),
          wanted: wanted,
        );
      });
    } catch (_) {
      // Best effort; failures do not affect playback or source health.
    } finally {
      unlisten();
      _indexPreparations.remove(cancellation);
      await access.close().catchError((Object _) {});
    }
  }

  String get _root =>
      '/${Uri.parse(config.address).pathSegments.where((s) => s.isNotEmpty).join('/')}';
  String _path(String? path, {bool directory = false}) {
    path ??= _root;
    // Space locators omit the leading slash. SMB paths are rooted at the
    // server (including the share), even when the connection has a share root.
    if (!path.startsWith('/')) path = '/$path';
    if (path.contains('\\') ||
        path.split('/').any((s) => s == '..' || s == '.') ||
        (path != _root && !path.startsWith(_root == '/' ? '/' : '$_root/'))) {
      throw PluginException('permissionDenied', appStrings.errOutsideSmbShare);
    }
    final relative = path == _root
        ? ''
        : path.substring(_root.length + (_root == '/' ? 0 : 1));
    if (!config.allows(relative, directory: directory)) {
      throw PluginException('permissionDenied', appStrings.errOutsideScope);
    }
    return path;
  }

  @override
  PluginManifest get manifest => SourceSchemas.forKind(SourceKind.smb);

  /// Verify that guest access can actually open at least one visible share.
  ///
  /// Many Samba servers accept anonymous sessions on `IPC$` and let `listShares`
  /// succeed, while every actual file share rejects guest `TREE_CONNECT` with
  /// `NT_STATUS_ACCESS_DENIED`. Probing shares during draft connection test
  /// surfaces `authRequired` immediately instead of letting the user through to
  /// the folder picker only to fail there.
  Future<void> verifyGuestAccess(CallContext context) async {
    if (_root != '/') {
      try {
        await browse(const BrowseRequest(limit: 1), context);
      } on PluginException catch (error) {
        if (error.code == 'permissionDenied') {
          throw PluginException('authRequired', appStrings.errSignInFailed);
        }
        rethrow;
      }
      return;
    }
    final BrowseResult root;
    try {
      root = await browse(const BrowseRequest(limit: 50), context);
    } on PluginException catch (error) {
      if (error.code == 'permissionDenied') {
        throw PluginException('authRequired', appStrings.errSignInFailed);
      }
      rethrow;
    }
    if (root.entries.isEmpty) return;
    var deniedCount = 0;
    for (final entry in root.entries.take(10)) {
      try {
        await browse(BrowseRequest(node: entry.ref, limit: 1), context);
        return;
      } on PluginException catch (error) {
        if (error.code == 'permissionDenied' || error.code == 'authRequired') {
          deniedCount++;
          continue;
        }
        rethrow;
      }
    }
    if (deniedCount > 0) {
      throw PluginException('authRequired', appStrings.errSignInFailed);
    }
  }

  @override
  Future<BrowseResult> browse(
    BrowseRequest request,
    CallContext context,
  ) async {
    checkOwnership(config.id, request.node, context);
    if (background && config.remoteAccess == null)
      return (_worker ??= DirectoryWorker(
        config,
        _access._password,
      )).browse(request);
    final path = _path(request.node?.id, directory: true);
    final cached = _pages.cached(path, request);
    if (cached != null) return cached;
    if (path == '/') {
      final List<SmbFile> shares;
      try {
        shares = await _access.run((connection) => connection.listShares());
      } on PluginException {
        rethrow;
      } on SmbException catch (error) {
        throw _smbFailure(error) ??
            PluginException(
              'networkUnavailable',
              appStrings.errCannotConnectService,
            );
      }
      return _pages.store(
        path,
        shares
            .where(
              (s) =>
                  !s.name.endsWith(r'$') &&
                  config.allows(
                    s.path.replaceFirst(RegExp(r'^/+'), ''),
                    directory: true,
                  ),
            )
            .map(
              (s) => SourceEntry(
                ResourceRef(config.id, s.path),
                s.name,
                isFolder: true,
              ),
            )
            .toList(),
        request,
      );
    }
    final List<SmbFile> files;
    try {
      files = await _access.run((connection) async {
        final folder = await connection.file(path);
        if (!folder.isExists) {
          throw PluginException('notFound', appStrings.errFileNotFound);
        }
        if (!folder.isDirectory()) {
          throw PluginException('invalidInput', appStrings.errChooseFolder);
        }
        return connection.listFiles(folder);
      });
    } on PluginException {
      rethrow;
    } on SmbException catch (error) {
      throw _smbFailure(error) ??
          PluginException(
            'networkUnavailable',
            appStrings.errCannotConnectService,
          );
    }
    return _pages.store(
      path,
      files
          .where(
            (f) =>
                f.name != '.' &&
                f.name != '..' &&
                config.allows(
                  f.path
                      .substring(_root.length)
                      .replaceFirst(RegExp(r'^/+'), ''),
                  directory: f.isDirectory(),
                ),
          )
          .map(
            (file) => SourceEntry(
              ResourceRef(config.id, file.path),
              file.name,
              isFolder: file.isDirectory(),
              size: file.isDirectory() ? null : file.size,
            ),
          )
          .toList(),
      request,
    );
  }

  @override
  Future<PlayableStream> resolve(
    ResolveRequest request,
    CallContext context,
  ) async {
    checkOwnership(config.id, request.resource, context);
    final path = _path(request.resource.id);
    if (_playbackScoped) {
      // A playback connection prepared by [warmUp] skips the session, tunnel
      // and SMB login; another one is prepared for the next playback.
      var warm = _takeWarmPlayback();
      var warmUse = 'ready';
      if (warm == null) {
        warmUse = await _warmup.join() ? 'joined' : 'none';
        warm = _takeWarmPlayback();
        if (warm == null) warmUse = 'none';
      }
      request.startup?.context({'warm_connection': warmUse});
      if (!_cold) unawaited(_prepareWarmPlayback().catchError((Object _) {}));
      if (warm != null) {
        final dedicated = SmbPlugin.withAccess(
          warm.config,
          warm,
          indexOwner: _indexOwner,
          cacheScope: _diskScope,
          cachePool: _videoCache,
        );
        try {
          final stream = await dedicated.resolve(request, context);
          return stream.withRelease(() async {
            try {
              await stream.release();
            } finally {
              await dedicated.dispose();
            }
          });
        } on PluginException catch (e) {
          await dedicated.dispose();
          if (e.code == 'notFound' || e.code == 'permissionDenied') rethrow;
        } catch (_) {
          // The prepared connection went stale: fall through to a new one.
          await dedicated.dispose();
        }
        request.startup?.context({'warm_connection': 'stale'});
      }
      final scoped = config.copyWith(
            remoteAccess: config.remoteAccess!.forPlaybackSession(),
          ),
          dedicated = SmbPlugin.withAccess(
            scoped,
            SmbAccess(scoped, _access._password, connector: _access.connector),
            indexOwner: _indexOwner,
            cacheScope: _diskScope,
            cachePool: _videoCache,
          );
      try {
        final stream = await dedicated.resolve(request, context);
        return stream.withRelease(() async {
          try {
            await stream.release();
          } finally {
            await dedicated.dispose();
          }
        });
      } catch (_) {
        await dedicated.dispose();
        rethrow;
      }
    }
    final (connection, file) = await _access.run((connection) async {
      final file = await connection.file(path);
      if (!file.isExists || file.isDirectory()) {
        throw PluginException('notFound', appStrings.errSmbPlay);
      }
      return (connection, file);
    }, quick: true);
    // Each player range request opens the file anew on whichever connection
    // is live then, so playback resumed after the original connection died
    // (paused in the background, network change) reconnects instead of
    // failing on the dead one.
    Future<SmbFile> fileOn(SmbConnect live) async {
      if (identical(live, connection)) return file;
      final again = await live.file(path);
      // Never continue in the middle of another file. One that only grew is
      // still being downloaded or recorded.
      if (!again.isExists ||
          again.size < file.size ||
          again.createTime != file.createTime ||
          again.size == file.size && again.lastModified != file.lastModified) {
        throw PluginException('notFound', appStrings.errFileNotFound);
      }
      return again;
    }

    request.startup?.mark('connection_ms');
    request.startup?.context({
      'cache_status': _videoCache.enabled ? 'unknown' : 'disabled',
    });
    final disk = await _diskFile(path, file);
    // A READ that breaks off is repeated on a new connection. The player only
    // sees a short wait; without this it had to ask for the rest again.
    Future<RandomAccessFile> source([SmbReadRamp? ramp]) =>
        ResumingReader.open(() async {
          // A large first READ would keep the player waiting on a slow line.
          ramp?.reset();
          SmbConnect? used;
          final handle = await _access.run((live) async {
            used = live;
            return live.open(await fileOn(live), readRamp: ramp);
          }, quick: true);
          return (handle, () => _access._discard(used!));
        }, lost: smbConnectionLost);
    final session = disk == null
        ? null
        : VideoCacheSession(
            disk,
            open: source,
            kind: config.kind,
            route: _route,
            startup: request.startup,
          );
    final reader = session?.reader ?? source;

    final cachedRanges = !_videoCache.enabled
        ? const <CachedFileRange>[]
        : Mp4IndexCache.shared.lookup(
            _indexOwner,
            _memoryPath(path, disk),
            _fileVersion(file),
          );
    if (disk != null) {
      for (final range in cachedRanges) {
        unawaited(
          disk
              .touch(range.offset, range.bytes.length)
              .catchError((Object _) {}),
        );
      }
    }
    final stream = await StreamGateway.randomAccess(
      length: file.size,
      filename: file.name,
      cachedRanges: cachedRanges,
      startup: request.startup,
      observesSourceReads: disk != null,
      open: reader,
      progressiveOpen: reader,
    );
    if (session == null) return stream;
    return PlayableStream(
      stream.uri,
      playhead: session.playhead,
      release: () async {
        // Stop reading ahead first; the gateway then ends the player's reads.
        await session.close();
        await stream.release();
      },
    );
  }

  /// Read each time: a reconnect can move a source between LAN and Relay.
  VideoSourceRoute _route() {
    final selected = RemoteTransport.selectedPaths[config.id];
    if (selected != null) {
      return selected.$1 ? VideoSourceRoute.lan : VideoSourceRoute.relay;
    }
    if (config.remoteAccess != null) return VideoSourceRoute.relay;
    return isLanHost(Uri.parse(config.address).host)
        ? VideoSourceRoute.lan
        : VideoSourceRoute.internet;
  }

  @override
  Future<List<int>> readAttachment(
    ResourceRef ref,
    CallContext context, {
    required int maxBytes,
  }) async {
    checkOwnership(config.id, ref, context);
    validateAttachment(ref, maxBytes);
    final path = _path(ref.id);
    return _access.run((connection) async {
      final file = await connection.file(path);
      if (!file.isExists || file.isDirectory()) {
        throw PluginException('notFound', appStrings.errAttachmentNotFound);
      }
      if (file.size > maxBytes) {
        throw PluginException(
          'quotaExceeded',
          appStrings.errAttachmentTooLarge,
        );
      }
      final bytes = <int>[];
      await for (final chunk in await connection.openRead(file)) {
        if (bytes.length + chunk.length > maxBytes) {
          throw PluginException(
            'quotaExceeded',
            appStrings.errAttachmentTooLarge,
          );
        }
        bytes.addAll(chunk);
      }
      return bytes;
    });
  }

  @override
  Future<SourceEntry> writeNewFile(
    ResourceRef near,
    String name,
    File source,
    CallContext context, {
    String? folder,
    SourceWriteCancellation? cancellation,
  }) async {
    checkOwnership(config.id, near, context);
    final nearPath = _path(near.id);
    final segments = nearPath.split('/').where((s) => s.isNotEmpty).toList();
    if (segments.isEmpty) {
      throw PluginException('invalidInput', appStrings.errSelectSmbShare);
    }
    final share = _root == '/' ? '/${segments.first}' : _root;
    return _write(
      source.openRead(),
      await source.length(),
      name,
      context,
      share,
      folder ?? SourceWriteCapability.folderName,
      cancellation,
    );
  }

  @override
  Future<SourceEntry> writeNewStream(
    Stream<List<int>> stream,
    int length,
    String name,
    CallContext context, {
    String? folder,
    SourceWriteCancellation? cancellation,
  }) => _write(
    stream,
    length,
    name,
    context,
    _root,
    folder ?? 'OpenPlayX/Downloads',
    cancellation,
  );

  Future<SourceEntry> _write(
    Stream<List<int>> stream,
    int length,
    String name,
    CallContext context,
    String root,
    String folder,
    SourceWriteCancellation? cancellation,
  ) async {
    cancellation?.check();
    checkOwnership(config.id, null, context);
    if (root == '/') {
      throw PluginException('invalidInput', appStrings.errConfigureSmbShare);
    }
    validateWriteName(name);
    final folderPath = writeFolder(root, folder);
    _path(folderPath, directory: true);
    _path('$folderPath/$name');
    final dot = name.lastIndexOf('.');
    final stem = dot > 0 ? name.substring(0, dot) : name;
    final ext = dot > 0 ? name.substring(dot) : '';
    final token = List.generate(
      12,
      (_) => Random.secure().nextInt(16).toRadixString(16),
    ).join();
    final tmpPath = '$folderPath/.openplayx-$token.part';
    return _access.run((c) async {
      String? leftover;
      final stop = cancellation?.listen(() {
        // Without a network there is nobody to say goodbye to.
        unawaited(c.close().catchError((Object _) {}));
      });
      try {
        cancellation?.check();
        var parent = root;
        for (final segment in folder.split('/').where((s) => s.isNotEmpty)) {
          parent = '$parent/$segment';
          final dir = await c.file(parent);
          if (!dir.isExists) {
            await c.createFolder(parent);
          } else if (!dir.isDirectory()) {
            throw PluginException('conflict', appStrings.errTargetFolderIsFile);
          }
        }
        var target = name;
        for (var n = 2; (await c.file('$folderPath/$target')).isExists; n++) {
          if (n > 99) {
            throw PluginException('conflict', appStrings.errTooManySameName);
          }
          target = '$stem ($n)$ext';
        }
        if ((await c.file(tmpPath)).isExists) {
          throw PluginException('conflict', appStrings.errTempNameConflict);
        }
        final tmp = await c.createFile(tmpPath);
        try {
          var sink = await c.openWrite(tmp);
          var offset = 0;
          try {
            await for (final chunk in checkedWriteStream(
              stream,
              length,
              cancellation: cancellation,
            )) {
              var skip = 0;
              var failures = 0;
              while (skip < chunk.length) {
                cancellation?.check();
                try {
                  await sink.addStream(Stream.value(chunk.sublist(skip)));
                  // addStream completes only after the SMB consumer has
                  // acknowledged these bytes, keeping at most one chunk.
                  skip = chunk.length;
                } catch (error) {
                  cancellation?.check();
                  if (!(c.transport.isClosed ||
                          error is SocketException ||
                          error is TimeoutException) ||
                      ++failures > 30) {
                    rethrow;
                  }
                  try {
                    await sink.close();
                  } catch (_) {}
                  _access._discard(c);
                  await Future<void>.delayed(const Duration(seconds: 2));
                  cancellation?.check();
                  while (true) {
                    cancellation?.check();
                    try {
                      c = await _access._connect();
                      break;
                    } catch (_) {
                      if (++failures > 30) rethrow;
                      await Future<void>.delayed(const Duration(seconds: 2));
                    }
                  }
                  final partial = await c.file(tmpPath);
                  if (!partial.isExists ||
                      partial.size < offset ||
                      partial.size > offset + chunk.length) {
                    throw PluginException(
                      'resumeConflict',
                      appStrings.errPartialDestinationChanged,
                    );
                  }
                  skip = partial.size - offset;
                  sink = await c.openWrite(partial, append: true);
                }
              }
              offset += chunk.length;
            }
          } finally {
            try {
              await sink.close();
            } catch (_) {}
          }
          final written = await c.file(tmpPath);
          if (written.size != length) {
            throw PluginException(
              'writeFailed',
              appStrings.errUploadIncomplete,
            );
          }
          // Server-side rename without replace: never overwrites a file
          // that appeared meanwhile.
          cancellation?.check();
          await c.rename(written, '$folderPath/$target');
        } catch (_) {
          if (cancellation?.isCancelled ?? false) _access._discard(c);
          leftover = await discardPartialWrite(tmpPath, () async {
            final connection = await _access._connect();
            try {
              final partial = await connection.file(tmpPath);
              if (partial.isExists) await connection.delete(partial);
            } catch (_) {
              _access._discard(connection);
              rethrow;
            }
          });
          rethrow;
        }
        final saved = await c.file('$folderPath/$target');
        return SourceEntry(
          ResourceRef(config.id, saved.path),
          saved.name,
          isFolder: false,
        );
      } on PluginException catch (error) {
        throw error.withLeftover(leftover);
      } catch (error) {
        // Not retried by [SmbAccess.run]: a retry after a rename that did
        // succeed would leave a duplicate copy.
        final denied =
            error is SmbException &&
            _smbFailure(error)?.code == 'permissionDenied';
        throw PluginException(
          denied ? 'permissionDenied' : 'writeFailed',
          appStrings.errSmbWrite,
          retryable: !denied,
          leftover: leftover,
        );
      } finally {
        stop?.call();
      }
    });
  }

  bool get _playbackScoped =>
      config.remoteAccess?.managedSession != null &&
      !config.remoteAccess!.managedSession!.containsKey('playbackKey');

  // Warm-up: only for sources reached over a Relay, where a first request
  // costs several seconds of setup. Cold until [warmUp]; [coolDown] or
  // [dispose] closes whatever is prepared and not in use.
  bool _cold = true;
  SmbAccess? _warmPlayback;
  final _warmup = PlaybackWarmup();
  Timer? _keepAlive;

  /// Echo interval: below [SmbAccess.idleBeforeProbe], so a prepared
  /// connection is never probed (one more round trip) before it is used.
  static const keepAliveInterval = Duration(seconds: 10);

  @override
  Future<void> warmUp() async {
    if (config.remoteAccess == null) return;
    _cold = false;
    _keepAlive ??= Timer.periodic(keepAliveInterval, (_) {
      unawaited(_access.keepAlive());
      unawaited(_warmPlayback?.keepAlive());
    });
    await Future.wait([
      _access.ping().catchError((Object _) {}),
      if (_playbackScoped) _prepareWarmPlayback().catchError((Object _) {}),
    ]);
  }

  Future<void> _prepareWarmPlayback() => _warmup.run(() async {
    if (_cold || _warmPlayback != null) return;
    final scoped = config.copyWith(
      remoteAccess: config.remoteAccess!.forPlaybackSession(),
    );
    final access = SmbAccess(
      scoped,
      _access._password,
      connector: _access.connector,
    );
    try {
      await access.ping();
    } catch (_) {
      await access.close();
      rethrow;
    }
    if (_cold || _warmPlayback != null) {
      await access.close();
      return;
    }
    _warmPlayback = access;
  });

  SmbAccess? _takeWarmPlayback() {
    final warm = _warmPlayback;
    _warmPlayback = null;
    if (warm == null) return null;
    if (warm.isLive) return warm;
    unawaited(warm.close());
    return null;
  }

  @override
  Future<void> coolDown() async {
    for (final cancellation in _indexPreparations.toList()) {
      cancellation.cancel();
    }
    if (_ownsIndexOwner) Mp4IndexCache.shared.clear(_indexOwner);
    _cold = true;
    _keepAlive?.cancel();
    _keepAlive = null;
    final warm = _warmPlayback;
    _warmPlayback = null;
    await warm?.close();
  }

  @override
  Future<void> dispose() async {
    _disposed = true;
    await coolDown();
    await _worker?.close();
    _pages.clear();
    await _access.close();
  }
}

/// Host transport owns credentials; the plugin receives this scoped client.
///
/// One SMB connection is shared by browsing, resolving and playback reads. It
/// is dropped as soon as its socket ends (mobile OSes abort a backgrounded
/// app's sockets) or a call on it fails, and the next call reconnects, so a
/// dead connection never keeps every later request waiting on timeouts.
class SmbAccess {
  SmbAccess(this.config, this._password, {this.connector});
  final SourceConfig config;
  final String _password;

  /// Replaces the real SMB login in tests. It receives the disconnect hook.
  final Future<SmbConnect> Function(void Function(SmbConnect) onDisconnect)?
  connector;
  Future<SmbConnect>? _connection;
  SmbConnect? _live;
  RemotePathLease? _path;
  bool _closed = false;

  /// Bounds a quick call on a reused connection, which may be half-open
  /// (no FIN after a network change), so the retry still fits in the
  /// caller's request timeout.
  static const staleCallTimeout = Duration(seconds: 8);

  /// A connection silent this long is probed before reuse: after the app was
  /// suspended the socket is often half-open, and every request on it would
  /// otherwise wait out the library's retries (~15 s) before failing.
  static const idleBeforeProbe = Duration(seconds: 15);
  static const probeTimeout = Duration(seconds: 3);

  /// A connection is open and its socket has not ended.
  bool get isLive => _live != null && !_live!.transport.isClosed && !_closed;

  /// Opens the shared connection (session, tunnel, SMB login) if needed and
  /// confirms it answers.
  Future<void> ping() => run((connection) => connection.echo(), quick: true);

  /// Keeps an open connection fresh without opening one: an ECHO when it has
  /// been quiet, so its next use skips the idle probe. A failure drops it.
  Future<void> keepAlive() async {
    final connection = _live;
    if (connection == null || connection.transport.isClosed || _closed) return;
    if (connection.transport.idleFor < const Duration(seconds: 8)) return;
    try {
      await connection.echo().timeout(probeTimeout);
    } catch (_) {
      _discard(connection);
    }
  }

  Future<SmbConnect> _connect() {
    if (_live?.transport.isClosed ?? false) _discard(_live!);
    final pending = _connection;
    if (pending != null) return pending;
    final opening = _open();
    _connection = opening;
    unawaited(
      opening.then(
        (connection) {
          if (identical(_connection, opening)) _live = connection;
        },
        onError: (Object _) {
          if (identical(_connection, opening)) _connection = null;
        },
      ),
    );
    return opening;
  }

  /// Runs [action] on the shared connection. If it fails for a reason other
  /// than a plugin-level answer, the connection is discarded and [action]
  /// runs once more on a fresh one. [quick] bounds the first attempt by
  /// [staleCallTimeout]; use it only for calls that make a few requests.
  Future<T> run<T>(
    Future<T> Function(SmbConnect connection) action, {
    bool quick = false,
  }) async {
    final connection = await _liveConnection();
    try {
      final attempt = action(connection);
      return await (quick ? attempt.timeout(staleCallTimeout) : attempt);
    } on PluginException {
      rethrow;
    } catch (error) {
      final failure = error is SmbException ? _smbFailure(error) : null;
      if (failure != null) throw failure;
      _discard(connection);
      if (_closed) rethrow;
    }
    try {
      return await action(await _connect());
    } on SmbException catch (error) {
      final failure = _smbFailure(error);
      if (failure == null) rethrow;
      throw failure;
    }
  }

  Future<SmbConnect> _liveConnection() async {
    final connection = await _connect();
    if (connection.transport.idleFor < idleBeforeProbe) return connection;
    try {
      await connection.echo().timeout(probeTimeout);
      return connection;
    } catch (_) {
      _discard(connection);
      if (_closed) rethrow;
      return _connect();
    }
  }

  void _discard(SmbConnect connection) {
    if (!identical(_live, connection)) return;
    _live = null;
    _connection = null;
    final path = _path;
    _path = null;
    // Playback streams opened on it fail and are reopened by the player.
    unawaited(
      connection.close().catchError((Object _) {}).whenComplete(() {
        path?.close();
      }),
    );
  }

  Future<SmbConnect> _open() async {
    if (_closed) {
      throw PluginException('cancelled', appStrings.errConnectionClosed);
    }
    final path = config.remoteAccess == null
        ? null
        : await RemoteTransport.acquire(config);
    final uri = Uri.parse(config.address);
    final host = uri.host;
    final port = uri.hasPort ? uri.port : SourceKind.smb.standardPort!;
    Future<SmbConnect> connect() =>
        connector?.call(_discard) ??
        SmbConnect.connectAuth(
          host: host,
          port: port,
          username: config.username,
          password: _password,
          domain: config.domain,
          onDisconnect: _discard,
        );
    try {
      final connection = path == null
          ? await connect()
          : await path.runWithTcp(connect, logicalHost: host, logicalPort: port);
      if (_closed) {
        await connection.close();
        path?.close();
        throw PluginException('cancelled', appStrings.errConnectionClosed);
      }
      _path = path;
      return connection;
    } on SmbException catch (error) {
      path?.close();
      final failure = _smbFailure(error);
      if (failure == null) rethrow;
      throw failure;
    } catch (_) {
      path?.close();
      rethrow;
    }
  }

  Future<void> close() async {
    _closed = true;
    final connection = _connection;
    _connection = null;
    _live = null;
    if (connection != null) {
      try {
        await (await connection).close();
      } catch (_) {}
    }
    _path?.close();
    _path = null;
  }
}

PluginException? mapSmbFailure(SmbException error) => _smbFailure(error);

/// Whether a READ failed because of the connection. A refusal (missing file,
/// denied access) and a misuse of the reader are final.
bool smbConnectionLost(Object error) => switch (error) {
  PluginException() ||
  FileSystemException() ||
  ArgumentError() ||
  UnsupportedError() ||
  TypeError() => false,
  SmbException() => _smbFailure(error) == null,
  _ => true,
};

PluginException? _smbFailure(SmbException error) {
  if (error is SmbAuthException) {
    return PluginException('authRequired', appStrings.errSignInFailed);
  }
  const ntStatusAccessDenied = 0xC0000022;
  const ntStatusLogonFailure = 0xC000006D;
  const ntStatusObjectNameNotFound = 0xC0000034;
  const ntStatusObjectPathNotFound = 0xC000003A;
  const ntStatusBadNetworkName = 0xC00000CC;
  if (error.statusCode == ntStatusAccessDenied) {
    return PluginException('permissionDenied', appStrings.errPathDenied);
  }
  if (error.statusCode == ntStatusLogonFailure) {
    return PluginException('authRequired', appStrings.errSignInFailed);
  }
  if (error.statusCode == ntStatusObjectNameNotFound ||
      error.statusCode == ntStatusObjectPathNotFound ||
      error.statusCode == ntStatusBadNetworkName) {
    return PluginException('notFound', appStrings.errFileNotFound);
  }
  return switch (error.message) {
    'NT_STATUS_ACCESS_DENIED' || 'Access is denied.' => PluginException(
      'permissionDenied',
      appStrings.errPathDenied,
    ),
    'NT_STATUS_LOGON_FAILURE' ||
    'Logon failure: unknown user name or bad password.' => PluginException(
      'authRequired',
      appStrings.errSignInFailed,
    ),
    'NT_STATUS_OBJECT_NAME_NOT_FOUND' ||
    'NT_STATUS_OBJECT_PATH_NOT_FOUND' ||
    'NT_STATUS_BAD_NETWORK_NAME' => PluginException(
      'notFound',
      appStrings.errFileNotFound,
    ),
    _ => null,
  };
}

void validateAttachment(ResourceRef ref, int maxBytes) {
  if (maxBytes < 1 ||
      maxBytes > 20 * 1024 * 1024 ||
      !RegExp(
        '\\.(nfo|jpg|jpeg|png|webp|${sourceSubtitleSuffixes.join('|')})\$',
        caseSensitive: false,
      ).hasMatch(ref.id)) {
    throw PluginException('invalidInput', appStrings.errAttachmentTypeOrLimit);
  }
}

/// Validate model and remote supplied names before any network operation.
void validateWriteName(String name) {
  if (!RegExp(r'^[^/\\:*?"<>|\x00-\x1f]{1,180}$').hasMatch(name) ||
      name.startsWith('.') ||
      name.trim() != name) {
    throw PluginException('invalidInput', appStrings.errInvalidDestinationName);
  }
}

String writeFolder(String root, String? folder) {
  folder ??= 'OpenPlayX/Downloads';
  if (folder.startsWith('/') ||
      folder.contains('\\') ||
      folder
          .split('/')
          .any(
            (s) => s == '.' || s == '..' || RegExp(r'[\x00-\x1f]').hasMatch(s),
          )) {
    throw PluginException('invalidInput', appStrings.errWriteFolderRelative);
  }
  final parts = folder.split('/').where((s) => s.isNotEmpty);
  final suffix = parts.join('/');
  return suffix.isEmpty ? root : '${root == '/' ? '' : root}/$suffix';
}

Stream<List<int>> checkedWriteStream(
  Stream<List<int>> stream,
  int length, {
  SourceWriteCancellation? cancellation,
}) async* {
  cancellation?.check();
  var written = 0;
  await for (final chunk in stream) {
    cancellation?.check();
    written += chunk.length;
    if (written > length) {
      throw PluginException('lengthMismatch', appStrings.errTransferTooLarge);
    }
    yield chunk;
  }
  cancellation?.check();
  if (written != length) {
    throw PluginException('lengthMismatch', appStrings.errTransferIncomplete);
  }
}

/// [source] without the error of a cancelled subscription, for consumers such
/// as an aborted HTTP request that do not wait for it.
Stream<List<int>> quietlyCancelled(Stream<List<int>> source) {
  late final StreamController<List<int>> controller;
  late final StreamSubscription<List<int>> subscription;
  controller = StreamController(
    sync: true,
    onListen: () => subscription = source.listen(
      controller.add,
      onError: controller.addError,
      onDone: controller.close,
    ),
    onPause: () => subscription.pause(),
    onResume: () => subscription.resume(),
    onCancel: () => subscription.cancel().catchError((Object _) {}),
  );
  return controller.stream;
}

String numberedWriteName(String name, int n) {
  if (n == 1) return name;
  final dot = name.lastIndexOf('.');
  return dot > 0
      ? '${name.substring(0, dot)} ($n)${name.substring(dot)}'
      : '$name ($n)';
}
