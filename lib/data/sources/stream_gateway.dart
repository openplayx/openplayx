import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:smb_connect/smb_connect.dart';

import '../../core/capabilities/source_capability.dart';
import 'progressive_read_session.dart';
import 'cached_file_range.dart';
import 'hang_up_server.dart';
import 'read_patience.dart';
import 'stream_range_reader.dart' show sameOrigin;
import '../../core/diagnostics/playback_startup.dart';

class _ReadCancellation {
  bool get cancelled => _cancelled;
  bool _cancelled = false;
  final _done = Completer<void>();

  /// Waits for [time], or until nobody wants the bytes any more.
  Future<void> pause(Duration time) =>
      _done.future.timeout(time, onTimeout: () {});

  /// What a read under way is given up with.
  void Function()? onCancel;

  void cancel() {
    if (_cancelled) return;
    _cancelled = true;
    _done.complete();
    onCancel?.call();
  }
}

/// Loopback-only, unguessable session URLs keep remote passwords/tokens out of
/// libVLC, UI, history and diagnostics. Each handle owns its server/resources.
class StreamGateway {
  static Future<PlayableStream> serve(
    Future<void> Function(HttpRequest) handler, {
    String? filename,
  }) => _serve((request, _) => handler(request), filename: filename);

  /// [hungUp] completes when the player closes the connection of the request.
  static Future<PlayableStream> _serve(
    Future<void> Function(HttpRequest request, Future<void> hungUp) handler, {
    String? filename,
  }) async {
    final clients = await HangUpServer.bind(InternetAddress.loopbackIPv4, 0);
    final server = HttpServer.listenOn(clients);
    // HttpServer.port throws once the listener closes; callbacks may outlive it.
    final port = server.port;
    final random = Random.secure();
    final key = List.generate(
      32,
      (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
    final name = filename ?? 'media';
    final path = '/$key/${Uri.encodeComponent(name)}';
    server.listen((request) async {
      try {
        // Compare decoded segments: clients may re-encode characters that
        // encodeComponent leaves alone, e.g. VLC sends '(' as '%28'.
        final segments = request.uri.pathSegments;
        if (segments.length != 2 ||
            segments[0] != key ||
            segments[1] != name ||
            !['GET', 'HEAD'].contains(request.method)) {
          request.response.statusCode = HttpStatus.notFound;
        } else {
          await handler(request, clients.hungUp(request));
        }
      } catch (_) {
        // Never forward exception text (it can contain upstream credentials).
        try {
          request.response.statusCode = HttpStatus.badGateway;
        } catch (_) {}
      } finally {
        try {
          await request.response.close();
        } catch (_) {}
      }
    });
    return PlayableStream(
      Uri.parse('http://127.0.0.1:$port$path'),
      // It does not close what it listens on.
      release: () async {
        await server.close(force: true);
        await clients.close();
      },
    );
  }

  /// Requests that wait for a source that is away: the one of the player, and
  /// what else may read the same video, such as its subtitles.
  static const _patientRequests = 3;

  /// How long the other requests let the newest one go first. It has its first
  /// bytes much sooner, unless the source is away.
  static const _longestYield = Duration(seconds: 3);

  /// What a player needs to close the old request once the new one is answered.
  static const _timeToHangUp = Duration(milliseconds: 500);

  /// A player that waited this long for bytes may have been told to jump. It
  /// asks for the new place as soon as it gets some, so the next read for the
  /// old one leaves it [_timeToJump].
  static const _longWait = Duration(seconds: 2);
  static const _timeToJump = Duration(milliseconds: 200);

  static Future<PlayableStream> randomAccess({
    required int length,
    String? filename,
    required Future<RandomAccessFile> Function() open,
    Future<RandomAccessFile> Function(SmbReadRamp ramp)? progressiveOpen,
    List<CachedFileRange> cachedRanges = const [],
    PlaybackStartup? startup,
    bool observesSourceReads = false,
  }) {
    final progress = progressiveOpen == null ? null : ProgressiveReadSession();
    // The player has got something: from then on the viewer is watching.
    var playing = false;
    // A player may keep the requests of earlier jumps open. Without a limit
    // each jump during an outage would leave a reader behind that goes on asking
    // the source.
    final latest = <PatientReads>[];
    // After a jump a player closes the old request only when the new one is
    // answered. On a slow line what the old one still asks for would arrive
    // first, so it holds back until then (OPENP-501).
    final cursors = <ProgressiveReadCursor>{};
    var newest = Completer<void>()..complete();
    return _ranged(
      length: length,
      filename: filename,
      read: (start, end, cancellation) async* {
        if (cancellation.cancelled) return;
        for (final other in cursors) {
          other.ramp.reset();
        }
        final cursor = progress?.begin(start);
        if (cursor != null) cursors.add(cursor);
        final answered = newest = Completer<void>();
        void answer() {
          if (!answered.isCompleted) answered.complete();
        }

        RandomAccessFile? file;
        int? filePosition;
        var waitedLong = false;
        try {
          if (cancellation.cancelled) return;
          var position = start;
          var remaining = end - start + 1;
          while (remaining > 0) {
            if (cancellation.cancelled) return;
            CachedFileRange? cached;
            var untilCache = remaining;
            for (final range in cachedRanges) {
              if (range.offset <= position && position < range.end) {
                cached = range;
                break;
              }
              if (range.offset > position) {
                untilCache = min(untilCache, range.offset - position);
              }
            }
            if (cached != null) {
              final count = min(
                256 * 1024,
                min(remaining, cached.end - position),
              );
              final offset = position - cached.offset;
              final bytes = cached.bytes.sublist(offset, offset + count);
              // Cached bytes do not warm the SMB socket. Keep the first
              // actual network READ small for quick video startup.
              cursor?.advance(count);
              startup?.bytes(count, cached: true);
              startup?.mark('first_byte_ms');
              playing = true;
              answer();
              yield bytes;
              position += count;
              remaining -= count;
              continue;
            }
            if (waitedLong) {
              waitedLong = false;
              await cancellation.pause(_timeToJump);
            }
            if (!identical(newest, answered) && !newest.isCompleted) {
              await newest.future.timeout(_longestYield, onTimeout: () {});
              await cancellation.pause(_timeToHangUp);
            }
            if (cancellation.cancelled) return;
            if (file == null) {
              file = progressiveOpen == null
                  ? await open()
                  : await progressiveOpen(cursor!.ramp);
              final opened = file;
              cancellation.onCancel = () {
                if (opened case final PatientReads reads) {
                  reads.patience = ReadPatience.gone;
                }
                // Ends a read under way and asks for nothing more.
                unawaited(
                  opened.close().then<void>((_) {}, onError: (Object _) {}),
                );
              };
              if (file case final PatientReads reads) {
                latest.add(reads);
                if (latest.length > _patientRequests) {
                  latest.removeAt(0).patience = ReadPatience.opening;
                }
              }
            }
            if (cancellation.cancelled) return;
            if (file case final PatientReads reads) {
              reads.patience = playing && latest.contains(reads)
                  ? ReadPatience.playing
                  : ReadPatience.opening;
            }
            if (filePosition != position) {
              await file.setPosition(position);
            }
            final size = min(256 * 1024, cursor?.ramp.readSize ?? 256 * 1024);
            if (!observesSourceReads) startup?.mark('first_source_read_ms');
            final wasPlaying = playing;
            final waiting = Stopwatch()..start();
            final bytes = await file.read(min(untilCache, size));
            waitedLong = wasPlaying && waiting.elapsed >= _longWait;
            if (!observesSourceReads) {
              startup?.bytes(bytes.length, cached: false);
            }
            if (bytes.isNotEmpty) startup?.mark('first_byte_ms');
            filePosition = position + bytes.length;
            if (cancellation.cancelled) return;
            if (bytes.isEmpty) {
              throw const FileSystemException('Unexpected EOF');
            }
            cursor?.advance(bytes.length);
            playing = true;
            answer();
            yield bytes;
            position += bytes.length;
            remaining -= bytes.length;
          }
        } finally {
          answer();
          cursors.remove(cursor);
          latest.remove(file);
          await file?.close();
        }
      },
    );
  }

  /// Serves a file of known [length] with HTTP range support; [read] yields
  /// the bytes from [start] to [end] (inclusive) and may yield more, which is
  /// cut off.
  static Future<PlayableStream> ranged({
    required int length,
    String? filename,
    required Stream<List<int>> Function(int start, int end) read,
  }) => _ranged(
    length: length,
    filename: filename,
    read: (start, end, cancellation) => read(start, end),
  );

  static Future<PlayableStream> _ranged({
    required int length,
    String? filename,
    required Stream<List<int>> Function(
      int start,
      int end,
      _ReadCancellation cancellation,
    )
    read,
  }) async {
    final active = <_ReadCancellation>{};
    var released = false;
    final stream = await _serve((request, hungUp) async {
      if (released) return;
      // ignore: close_sinks — serve() closes request.response after the handler.
      final response = request.response;
      response.headers.set('Accept-Ranges', 'bytes');
      response.headers.contentType =
          filename?.toLowerCase().endsWith('.mp4') == true
          ? ContentType('video', 'mp4')
          : ContentType.binary;
      var start = 0;
      var end = length - 1;
      final range = request.headers.value('range');
      if (range != null) {
        final match = RegExp(r'^bytes=(\d*)-(\d*)$').firstMatch(range);
        if (match == null ||
            length == 0 ||
            (match[1]!.isEmpty && match[2]!.isEmpty)) {
          response.statusCode = 416;
          response.headers.set('Content-Range', 'bytes */$length');
          return;
        }
        if (match[1]!.isEmpty) {
          start = max(0, length - int.parse(match[2]!));
        } else {
          start = int.parse(match[1]!);
          if (match[2]!.isNotEmpty) end = min(end, int.parse(match[2]!));
        }
        if (start > end || start >= length) {
          response.statusCode = 416;
          response.headers.set('Content-Range', 'bytes */$length');
          return;
        }
        response.statusCode = 206;
        response.headers.set('Content-Range', 'bytes $start-$end/$length');
      }
      response.contentLength = length == 0 ? 0 : end - start + 1;
      if (request.method == 'HEAD' || length == 0) return;
      final cancellation = _ReadCancellation();
      active.add(cancellation);
      unawaited(
        response.done.then<void>(
          (_) => cancellation.cancel(),
          onError: (Object error, StackTrace stack) => cancellation.cancel(),
        ),
      );
      unawaited(hungUp.then<void>((_) => cancellation.cancel()));
      try {
        Stream<List<int>> output() async* {
          var remaining = end - start + 1;
          try {
            await for (final chunk in read(start, end, cancellation)) {
              if (cancellation.cancelled) break;
              final part = chunk.length > remaining
                  ? chunk.sublist(0, remaining)
                  : chunk;
              remaining -= part.length;
              yield part;
              if (remaining <= 0) break;
            }
          } catch (_) {
            // When the player disconnects (seek/stop), dart:io cancels this
            // stream without awaiting the cancel, and an async* body waiting
            // in `await for` keeps running until the pending upstream read
            // (SMB/SFTP/FTP) finishes. If that read then fails, the error
            // lands on a cancel future nobody listens to and becomes a fatal
            // unhandled error. Nobody wants these bytes any more.
            if (cancellation.cancelled) return;
            rethrow;
          }
          if (remaining > 0 && !cancellation.cancelled) {
            throw const FileSystemException('Unexpected EOF');
          }
        }

        // addStream propagates socket failure/cancellation to its source.
        // Repeated add()/flush() can silently discard output after a peer
        // disconnect while continuing to pull the entire upstream movie.
        response.bufferOutput = false;
        await response.addStream(output());
      } finally {
        cancellation.cancel();
        active.remove(cancellation);
      }
    }, filename: filename);
    return PlayableStream(
      stream.uri,
      release: () async {
        released = true;
        for (final token in active) {
          token.cancel();
        }
        await stream.release();
      },
    );
  }

  /// Passes the file at [uri] on as it comes, for one of unknown length.
  ///
  /// A redirect is refused unless [followRedirects] is set. None of [headers]
  /// then leaves the origin of [uri], as with [httpRangeStream].
  static Future<PlayableStream> http(
    Uri uri,
    Map<String, String> headers, {
    String? filename,
    HttpClient? sharedClient,
    bool followRedirects = false,
  }) async {
    final client =
        sharedClient ??
        (HttpClient()..connectionTimeout = const Duration(seconds: 15));
    final stream = await serve((request) async {
      final range = request.headers.value('range');
      var target = uri;
      var sent = headers;
      late HttpClientResponse result;
      for (var hops = 0; ; hops++) {
        final upstream = await client.openUrl(request.method, target);
        // dart:io would take headers such as `X-Emby-Token` to another host.
        upstream.followRedirects = false;
        sent.forEach(upstream.headers.set);
        if (range != null) upstream.headers.set('Range', range);
        result = await upstream.close();
        final next = followRedirects && hops < _maxRedirects
            ? _redirectTarget(result, target)
            : null;
        if (next == null) break;
        await result.drain<void>();
        if (!sameOrigin(target, next)) sent = const {};
        target = next;
      }
      request.response.statusCode = result.isRedirect ? 502 : result.statusCode;
      for (final name in [
        'content-type',
        'content-length',
        'content-range',
        'accept-ranges',
      ]) {
        final value = result.headers.value(name);
        if (value != null) request.response.headers.set(name, value);
      }
      if (result.isRedirect) {
        await result.drain<void>();
        return;
      }
      await request.response.addStream(result);
    }, filename: filename ?? uri.pathSegments.last);
    return PlayableStream(
      stream.uri,
      release: () async {
        await stream.release();
        if (sharedClient == null) client.close(force: true);
      },
    );
  }

  /// As many as dart:io follows by itself.
  static const _maxRedirects = 5;

  /// Where [response] to a request for [from] leads; null when it does not.
  static Uri? _redirectTarget(HttpClientResponse response, Uri from) {
    if (!response.isRedirect) return null;
    final location = Uri.tryParse(
      response.headers.value(HttpHeaders.locationHeader) ?? '',
    );
    if (location == null) return null;
    final target = from.resolveUri(location);
    return target.host.isNotEmpty &&
            (target.isScheme('http') || target.isScheme('https'))
        ? target
        : null;
  }

  static final _credential = RegExp(
    r'(?:api_?key|token|x-emby-token|x-plex-token)=[^&"\s]*&?',
    caseSensitive: false,
  );

  /// Serves the HLS stream at [uri]. Its playlists name their parts relative
  /// to themselves, so everything below the folder of [uri] is served, and
  /// nothing else. [headers] sign every request; credentials that the server
  /// writes into a playlist never reach the player.
  static Future<PlayableStream> hls(
    Uri uri,
    Map<String, String> headers, {
    required HttpClient client,
  }) async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final port = server.port;
    final random = Random.secure();
    final key = List.generate(
      32,
      (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
    final folder = uri.pathSegments.sublist(0, uri.pathSegments.length - 1);
    Future<void> forward(HttpRequest request) async {
      final parts = request.uri.pathSegments;
      if (parts.length < 2 ||
          parts.first != key ||
          parts.contains('..') ||
          !['GET', 'HEAD'].contains(request.method)) {
        request.response.statusCode = HttpStatus.notFound;
        return;
      }
      final upstream = await client.openUrl(
        request.method,
        Uri(
          scheme: uri.scheme,
          host: uri.host,
          port: uri.port,
          pathSegments: [...folder, ...parts.skip(1)],
          query: request.uri.hasQuery ? request.uri.query : null,
        ),
      );
      // Do not forward credentials to redirects, even to a LAN host.
      upstream.followRedirects = false;
      headers.forEach(upstream.headers.set);
      final range = request.headers.value('range');
      if (range != null) upstream.headers.set('Range', range);
      final result = await upstream.close();
      if (result.isRedirect) {
        request.response.statusCode = HttpStatus.badGateway;
        await result.drain<void>();
        return;
      }
      request.response.statusCode = result.statusCode;
      final type = result.headers.value('content-type');
      if (type != null) request.response.headers.set('content-type', type);
      if (parts.last.endsWith('.m3u8')) {
        final text = await utf8.decoder.bind(result).join();
        request.response.write(text.replaceAll(_credential, ''));
        return;
      }
      for (final name in ['content-length', 'content-range', 'accept-ranges']) {
        final value = result.headers.value(name);
        if (value != null) request.response.headers.set(name, value);
      }
      await request.response.addStream(result);
    }

    server.listen((request) async {
      try {
        await forward(request);
      } catch (_) {
        // Never forward exception text (it can contain upstream credentials).
        try {
          request.response.statusCode = HttpStatus.badGateway;
        } catch (_) {}
      } finally {
        try {
          await request.response.close();
        } catch (_) {}
      }
    });
    return PlayableStream(
      Uri(
        scheme: 'http',
        host: '127.0.0.1',
        port: port,
        pathSegments: [key, uri.pathSegments.last],
        query: uri.hasQuery ? uri.query : null,
      ),
      release: () async => server.close(force: true),
    );
  }
}
