import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:xml/xml.dart';

import '../../core/capabilities/source_capability.dart';
import '../../core/capabilities/source_subtitle.dart';
import 'dlna_subtitles.dart';
import 'file_sources.dart';
import 'lan_service_discovery.dart';
import 'network_file_sources.dart';
import 'source_config.dart';
import 'source_schema.dart';
import 'stream_gateway.dart';
import 'stream_range_reader.dart';
import 'video_cache_pool.dart';
import '../../l10n/l10n.dart';

/// A UPnP media server found on the local network.
class DlnaDevice {
  const DlnaDevice(this.name, this.location);
  final String name;

  /// Device description URL, stored as the connection address.
  final Uri location;
}

/// SSDP discovery of UPnP/DLNA media servers.
class DlnaDiscovery {
  static const _target = 'urn:schemas-upnp-org:device:MediaServer:1';

  static Future<List<DlnaDevice>> search({
    Duration timeout = const Duration(seconds: 3),
  }) => searchAgainAfterInterruption(() => _searchOnce(timeout));

  static Future<List<DlnaDevice>> _searchOnce(Duration timeout) async {
    if (Platform.environment.containsKey('FLUTTER_TEST')) {
      return const <DlnaDevice>[];
    }
    final locations = <Uri>{};
    Object? sendError;
    final sweepFuture = LanServiceDiscovery.sweepSubnetPort(8200);
    RawDatagramSocket? socket;
    StreamSubscription<RawSocketEvent>? subscription;
    try {
      socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
      subscription = socket.listen(
        (event) {
          if (event != RawSocketEvent.read) return;
          final datagram = socket?.receive();
          if (datagram == null) return;
          final text = utf8.decode(datagram.data, allowMalformed: true);
          for (final line in const LineSplitter().convert(text)) {
            final colon = line.indexOf(':');
            if (colon < 0 ||
                line.substring(0, colon).trim().toLowerCase() != 'location') {
              continue;
            }
            final uri = Uri.tryParse(line.substring(colon + 1).trim());
            if (uri != null &&
                ['http', 'https'].contains(uri.scheme) &&
                uri.host.isNotEmpty) {
              locations.add(uri);
            }
          }
        },
        // Send failures (e.g. iOS without the multicast entitlement, or no
        // Wi-Fi: "No route to host") arrive as stream errors, not as throws
        // from send(). Unhandled, they reach the zone and crash the app.
        onError: (Object error) => sendError ??= error,
      );
      final message = utf8.encode(
        'M-SEARCH * HTTP/1.1\r\n'
        'HOST: 239.255.255.250:1900\r\n'
        'MAN: "ssdp:discover"\r\n'
        'MX: 2\r\n'
        'ST: $_target\r\n\r\n',
      );
      final group = InternetAddress('239.255.255.250');
      for (var i = 0; i < 2; i++) {
        socket.send(message, group, 1900);
      }
      await Future<void>.delayed(timeout);
    } catch (error) {
      sendError ??= error;
    } finally {
      await subscription?.cancel();
      socket?.close();
    }
    final sweptHosts = await sweepFuture;
    for (final ip in sweptHosts) {
      locations.add(
        Uri(scheme: 'http', host: ip, port: 8200, path: '/rootDesc.xml'),
      );
    }
    if (locations.isEmpty && sendError != null) {
      throw PluginException(
        'networkUnavailable',
        '$sendError',
        retryable: true,
      );
    }
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 3);
    try {
      final devices = await Future.wait(
        locations.map((location) async {
          try {
            final document = await _fetchXml(
              client,
              location,
              const Duration(seconds: 3),
            );
            final type = xmlText(document, 'deviceType') ?? '';
            if (!type.contains('MediaServer')) return null;
            return DlnaDevice(
              xmlText(document, 'friendlyName') ?? location.host,
              location,
            );
          } catch (_) {
            return null;
          }
        }),
      );
      final list = devices.whereType<DlnaDevice>().toList()
        ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      return list;
    } finally {
      client.close(force: true);
    }
  }
}

Future<XmlDocument> _fetchXml(
  HttpClient client,
  Uri uri,
  Duration timeout, {
  String method = 'GET',
  Map<String, String> headers = const {},
  String? body,
}) async {
  final request = await client.openUrl(method, uri);
  request.followRedirects = false;
  headers.forEach(request.headers.set);
  if (body != null) {
    // Embedded UPnP servers often reject chunked request bodies.
    final bytes = utf8.encode(body);
    request.contentLength = bytes.length;
    request.add(bytes);
  }
  final response = await request.close().timeout(
    timeout,
    onTimeout: () {
      request.abort();
      throw TimeoutException('DLNA');
    },
  );
  final text = await utf8.decoder.bind(response).join().timeout(timeout);
  if (response.statusCode != 200) {
    throw PluginException(
      'networkUnavailable',
      appStrings.errDlnaHttp(response.statusCode),
      retryable: true,
    );
  }
  return XmlDocument.parse(text);
}

typedef _DlnaProbe = ({
  Uri uri,
  int? length,
  String? etag,
  String? lastModified,
});

/// Browses a UPnP ContentDirectory. Containers are folders (`c:` + id),
/// playable items are files (`i:` + id); media URLs are re-read on playback.
class DlnaPlugin implements Plugin, SourceCapability {
  DlnaPlugin(
    this.config, {
    String cacheNamespace = 'local',
    VideoCachePool? cachePool,
  }) : _diskScope = '$cacheNamespace/dlna/${config.id}',
       _videoCache = cachePool ?? VideoCachePool.shared;
  final SourceConfig config;
  final String _diskScope;
  final VideoCachePool _videoCache;
  late final HttpClient _client = HttpClient()..connectionTimeout = _timeout;
  Future<(Uri, String)>? _service;

  /// The next offset, the ids and the total of the last page of a folder.
  final _pages = <String, ({int next, String ids, int total})>{};
  Duration get _timeout => Duration(seconds: config.requestTimeoutSeconds);
  Uri get _location => Uri.parse(config.address);

  @override
  PluginManifest get manifest => SourceSchemas.forKind(SourceKind.dlna);

  Future<(Uri, String)> _contentDirectory() =>
      _service ??= _findService().catchError((Object error) {
        _service = null;
        throw error;
      });

  Future<(Uri, String)> _findService() async {
    final document = await _fetchXml(_client, _location, _timeout);
    final base = Uri.tryParse(xmlText(document, 'URLBase') ?? '') ?? _location;
    for (final service in xmlElements(document, 'service')) {
      final type = xmlText(service, 'serviceType') ?? '';
      final control = xmlText(service, 'controlURL');
      if (!type.contains(':service:ContentDirectory:') || control == null) {
        continue;
      }
      final uri = (base.hasAuthority ? base : _location).resolve(control);
      if (uri.host != _location.host) {
        throw PluginException(
          'permissionDenied',
          appStrings.errDlnaForeignHost,
        );
      }
      return (uri, type);
    }
    throw PluginException('unsupported', appStrings.errDlnaNotMediaServer);
  }

  /// `total` is 0 when the server does not know it, which UPnP allows.
  Future<({XmlDocument didl, int? returned, int total})> _browse(
    String objectId,
    String flag, {
    int start = 0,
    int count = 0,
  }) async {
    final (control, type) = await _contentDirectory();
    final body =
        '<?xml version="1.0" encoding="utf-8"?>'
        '<s:Envelope xmlns:s="http://schemas.xmlsoap.org/soap/envelope/" '
        's:encodingStyle="http://schemas.xmlsoap.org/soap/encoding/">'
        '<s:Body><u:Browse xmlns:u="${const HtmlEscape().convert(type)}">'
        '<ObjectID>${const HtmlEscape().convert(objectId)}</ObjectID>'
        '<BrowseFlag>$flag</BrowseFlag><Filter>*</Filter>'
        '<StartingIndex>$start</StartingIndex>'
        '<RequestedCount>$count</RequestedCount>'
        '<SortCriteria></SortCriteria></u:Browse></s:Body></s:Envelope>';
    final response = await _fetchXml(
      _client,
      control,
      _timeout,
      method: 'POST',
      headers: {
        'Content-Type': 'text/xml; charset="utf-8"',
        'SOAPACTION': '"$type#Browse"',
      },
      body: body,
    );
    final result = xmlText(response, 'Result') ?? '';
    return (
      didl: XmlDocument.parse(result.isEmpty ? '<DIDL-Lite/>' : result),
      returned: int.tryParse(xmlText(response, 'NumberReturned') ?? ''),
      total: int.tryParse(xmlText(response, 'TotalMatches') ?? '') ?? 0,
    );
  }

  ({Uri uri, int? size, String protocolInfo})? _mediaResource(
    XmlElement item, {
    bool videoOnly = false,
  }) {
    ({Uri uri, int? size, String protocolInfo})? audioFallback;
    ({Uri uri, int? size, String protocolInfo})? genericFallback;
    for (final res in xmlElements(item, 'res')) {
      final uri = Uri.tryParse(res.innerText.trim());
      if (uri == null ||
          !['http', 'https'].contains(uri.scheme) ||
          uri.host != _location.host) {
        continue;
      }
      final info = (res.getAttribute('protocolInfo') ?? '').toLowerCase();
      final rawSize = res.getAttribute('size');
      final parsedSize = rawSize == null ? null : int.tryParse(rawSize.trim());
      final size = parsedSize != null && parsedSize >= 0 ? parsedSize : null;
      final candidate = (uri: uri, size: size, protocolInfo: info);
      if (info.contains(':video/')) return candidate;
      if (info.contains(':audio/')) {
        if (!videoOnly) audioFallback ??= candidate;
        continue;
      }
      if (info.contains(':image/') || dlnaSubtitleSuffix(res) != null) continue;
      genericFallback ??= candidate;
    }
    return audioFallback ?? genericFallback;
  }

  static bool _isNonVideoClass(
    XmlElement element, {
    required bool isContainer,
  }) {
    final upnpClass = (xmlText(element, 'class') ?? '').trim().toLowerCase();
    if (upnpClass.isEmpty) return false;
    if (isContainer) {
      return upnpClass.startsWith('object.container.album.musicalbum') ||
          upnpClass.startsWith('object.container.album.photoalbum') ||
          upnpClass.startsWith('object.container.person.musicartist') ||
          upnpClass.startsWith('object.container.genre.musicgenre');
    }
    return upnpClass.startsWith('object.item.audioitem') ||
        upnpClass.startsWith('object.item.imageitem') ||
        upnpClass.startsWith('object.item.playlistitem') ||
        upnpClass.startsWith('object.item.textitem');
  }

  @override
  Future<BrowseResult> browse(
    BrowseRequest request,
    CallContext context,
  ) async {
    checkOwnership(config.id, request.node, context);
    final node = request.node?.id;
    if (node != null && !node.startsWith('c:')) {
      throw PluginException('invalidInput', appStrings.errChooseFolder);
    }
    final page = await _browse(
      node?.substring(2) ?? '0',
      'BrowseDirectChildren',
      start: request.offset,
      count: request.limit,
    );
    final elements = page.didl.rootElement.childElements.toList();
    // Without a total, pages are read until one is empty. A server that
    // ignores the starting index repeats its page for ever instead.
    final folder = node ?? '';
    final ids = elements.map((e) => e.getAttribute('id')).join('\n');
    final before = _pages.remove(folder);
    final follows = request.offset > 0 && before?.next == request.offset;
    if (follows && before!.ids == ids) return const BrowseResult([]);
    // In "Recently Added", MiniDLNA counts only what is left from the offset.
    final total = follows && before!.total > page.total
        ? before.total
        : page.total;
    final entries = <SourceEntry>[];
    for (final element in elements) {
      final id = element.getAttribute('id');
      final title = xmlText(element, 'title') ?? appStrings.untitled;
      if (id == null) continue;
      if (element.name.local == 'container') {
        if (request.forLibraryScan &&
            _isNonVideoClass(element, isContainer: true)) {
          continue;
        }
        entries.add(
          SourceEntry(ResourceRef(config.id, 'c:$id'), title, isFolder: true),
        );
      } else if (element.name.local == 'item') {
        if (request.forLibraryScan &&
            _isNonVideoClass(element, isContainer: false)) {
          continue;
        }
        final media = _mediaResource(
          element,
          videoOnly: request.forLibraryScan,
        );
        if (media == null) continue;
        entries.add(
          SourceEntry(
            ResourceRef(config.id, 'i:$id'),
            title,
            isFolder: false,
            size: media.size,
            // The same file listed again, such as in "All Video".
            sameAs: switch (element.getAttribute('refID')?.trim()) {
              final original? when original.isNotEmpty => 'i:$original',
              _ => null,
            },
          ),
        );
      }
    }
    final returned = page.returned ?? elements.length;
    final next = request.offset + returned;
    final more = returned > 0 && (total <= 0 || next < total);
    if (more) {
      _pages[folder] = (next: next, ids: ids, total: total);
      if (_pages.length > 32) _pages.remove(_pages.keys.first);
    }
    return BrowseResult(entries, nextOffset: more ? next : null);
  }

  @override
  Future<PlayableStream> resolve(
    ResolveRequest request,
    CallContext context,
  ) async {
    checkOwnership(config.id, request.resource, context);
    final id = request.resource.id;
    if (!id.startsWith('i:')) {
      throw PluginException('invalidInput', appStrings.errChooseVideoOrAudio);
    }
    final page = await _browse(id.substring(2), 'BrowseMetadata');
    final item = page.didl.rootElement.childElements
        .where((e) => e.name.local == 'item')
        .firstOrNull;
    final resource = item == null ? null : _mediaResource(item);
    if (resource == null) {
      throw PluginException('notFound', appStrings.errNoPlayableAddress);
    }
    final stream = await _open(item!, id, resource, request);
    final subtitles = dlnaSubtitles(
      item,
      host: _location.host,
      read: _readSubtitle,
    );
    return subtitles.isEmpty
        ? stream
        : stream.withRelease(stream.release, subtitles: (_) async => subtitles);
  }

  Future<List<int>> _readSubtitle(Uri uri, Future<void> cancelled) async {
    var stopped = false;
    // ignore: close_sinks — it is the request below.
    HttpClientRequest? opened;
    unawaited(
      cancelled.then((_) {
        stopped = true;
        opened?.abort();
      }),
    );
    final request = opened = await _client.getUrl(uri);
    // A redirect may lead to another host.
    request.followRedirects = false;
    if (stopped) request.abort();
    var completed = false;
    try {
      final response = await request.close().timeout(_timeout);
      if (response.statusCode != HttpStatus.ok) {
        throw PluginException(
          'networkUnavailable',
          appStrings.errDlnaHttp(response.statusCode),
          retryable: true,
        );
      }
      final bytes = await readCapped(
        response.timeout(_timeout),
        maxSourceSubtitleBytes,
      );
      completed = true;
      return bytes;
    } finally {
      if (!completed) request.abort();
    }
  }

  Future<PlayableStream> _open(
    XmlElement item,
    String id,
    ({Uri uri, int? size, String protocolInfo}) resource,
    ResolveRequest request,
  ) async {
    final probe = await askWhileLimited(
      () => _probe(resource.uri, resource.size),
      timeout: _timeout,
    );
    final media = probe.uri;
    final filename =
        media.pathSegments.where((s) => s.isNotEmpty).lastOrNull ??
        xmlText(item, 'title');
    final length = probe.length;
    if (length == null) {
      // Live, converted on the fly or without ranges: passed on as it comes.
      // The player gets a local address as for every other source, which
      // subtitle recognition and cover capture need too.
      return StreamGateway.http(
        media,
        const {},
        filename: filename,
        sharedClient: _client,
      );
    }
    VideoCacheFile? disk;
    if (_videoCache.enabled) {
      try {
        disk = await _videoCache.file(
          scope: _diskScope,
          path: id,
          version: [media.toString(), probe.etag, probe.lastModified, length],
          length: length,
        );
      } catch (_) {
        disk = null;
      }
      request.startup?.context({'cache_status': 'unknown'});
    }
    return openCachedVideoStream(
      cacheFile: disk,
      config: config,
      length: length,
      filename: filename,
      startup: request.startup,
      openSource: () => Future.value(
        httpRangeRandomAccessFile(
          client: _client,
          uri: media,
          length: length,
          timeout: _timeout,
        ),
      ),
    );
  }

  static const _probeTimeout = Duration(seconds: 2);

  /// Whether [uri] serves byte ranges: `length` is null when it does not, or
  /// when the server does not tell. HEAD first; servers that refuse it or say
  /// nothing about ranges are asked for one byte. `uri` is where redirects
  /// lead. A server that limits requests is not taken for one without ranges.
  Future<_DlnaProbe> _probe(Uri uri, int? didlSize) async {
    PluginException? limited;
    for (final method in ['HEAD', 'GET']) {
      try {
        final opening = _client.openUrl(method, uri);
        final HttpClientRequest request;
        try {
          request = await opening.timeout(_probeTimeout);
        } on TimeoutException {
          unawaited(
            opening.then((late) => late.abort(), onError: (Object _) {}),
          );
          rethrow;
        }
        if (method == 'GET') {
          request.headers.set(HttpHeaders.rangeHeader, 'bytes=0-0');
        }
        final response = await request.close().timeout(
          _probeTimeout,
          onTimeout: () {
            request.abort();
            throw TimeoutException('DLNA');
          },
        );
        final headers = response.headers;
        if (response.statusCode == HttpStatus.tooManyRequests ||
            response.statusCode == HttpStatus.serviceUnavailable) {
          await discardResponse(response);
          limited = RateLimitedException.from(
            PluginException(
              'rateLimited',
              appStrings.errSourceBusy,
              retryable: true,
            ),
            response,
          );
          continue;
        }
        limited = null;
        int? length;
        if (method == 'HEAD') {
          await response.drain<void>();
          final ranges = headers
              .value(HttpHeaders.acceptRangesHeader)
              ?.toLowerCase();
          if (response.statusCode == HttpStatus.ok &&
              (ranges?.contains('bytes') ?? false)) {
            length = response.contentLength;
          }
        } else {
          // Anything but one byte may be the whole film.
          await discardResponse(response);
          if (response.statusCode == HttpStatus.partialContent) {
            final total = RegExp(
              r'/(\d+)\s*$',
            ).firstMatch(headers.value(HttpHeaders.contentRangeHeader) ?? '');
            length = int.tryParse(total?[1] ?? '');
          }
        }
        var target = uri;
        for (final hop in response.redirects) {
          target = target.resolveUri(hop.location);
        }
        if (length == null || length <= 0) {
          final known = didlSize ?? 0;
          final ranged =
              length != null ||
              response.statusCode == HttpStatus.partialContent;
          length = ranged && known > 0 ? known : null;
        }
        if (length == null && method == 'HEAD') continue;
        return (
          uri: target,
          length: length,
          etag: headers.value(HttpHeaders.etagHeader),
          lastModified: headers.value(HttpHeaders.lastModifiedHeader),
        );
      } catch (_) {
        // Some servers do not answer HEAD at all.
      }
    }
    if (limited != null) throw limited;
    return (uri: uri, length: null, etag: null, lastModified: null);
  }

  @override
  Future<void> dispose() async => _client.close(force: true);
}
