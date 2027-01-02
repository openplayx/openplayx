import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:dartssh2/dartssh2.dart'
    show SSHSocketError, SSHStateError, SftpAbortError;

import '../../core/capabilities/source_capability.dart';
import '../../core/diagnostics/playback_startup.dart';
import '../remote_access/remote_transport.dart';
import 'read_patience.dart';
import 'source_config.dart';
import 'stream_gateway.dart';
import 'video_cache_pool.dart';
import 'video_cache_session.dart';
import 'video_read_ahead.dart';

/// Streaming [RandomAccessFile] adapter backed by an arbitrary byte-range
/// stream opener (FTP, SFTP, HTTP). Sequential reads reuse a single persistent
/// stream; seeks reopen only when jumping outside the currently buffered chunk.
///
/// A transfer that breaks off (peer reset, early end, dropped session), goes
/// silent or is refused for now (HTTP 429, 5xx) is reopened at the current
/// position, so the player only sees a short wait.
class StreamRangeRandomAccessFile
    implements RandomAccessFile, ExactRangeReads, PatientReads {
  StreamRangeRandomAccessFile({
    required int length,
    required String path,
    required Stream<List<int>> Function(int start, int end) openStream,
    this.readTimeout = const Duration(seconds: 30),
    this.skipAhead = 256 * 1024,
    this.longestHold = const Duration(seconds: 1),
  }) : _length = length,
       _path = path,
       _openStream = openStream;

  /// Longest silence while the reader waits for bytes; opening a transfer,
  /// which can take several requests, may last twice as long. A paused player
  /// asks for nothing, so its pause never counts.
  final Duration readTimeout;

  /// Silence in the middle of a transfer is given up after this time at the
  /// latest. A server that has just been sending is not slow to start, and
  /// libmpv gives up itself after 30 seconds, as long as most sources wait.
  static const longestSilence = Duration(seconds: 10);

  /// A jump forward up to this many bytes reads on instead of opening another
  /// transfer.
  final int skipAhead;

  /// A read on a slow connection returns what has arrived after this time. The
  /// player takes a longer silence for a dead connection. The read that opens a
  /// transfer in the middle of a video does not wait at all: the player has
  /// nothing, after a jump or a lost connection.
  final Duration longestHold;

  /// Asks for the bytes of each read only, and takes the answer to its end, so
  /// that the connection can serve the next request and is free in between.
  @override
  bool exactReads = false;

  final int _length;
  final String _path;
  final Stream<List<int>> Function(int start, int end) _openStream;

  int _position = 0;
  StreamIterator<List<int>>? _iterator;
  Uint8List _buffered = Uint8List(0);
  int _bufferedOffset = 0;

  /// Bytes of the open transfer in front of [_position], see [skipAhead].
  int _skip = 0;

  /// The open transfer has sent something.
  bool _flowing = false;
  bool _closed = false;
  final _retries = RetryWaits();

  bool _playing = false;

  @override
  set patience(ReadPatience value) {
    _retries.patience = value;
    _playing = value == ReadPatience.playing;
  }

  void _check() {
    if (_closed) {
      throw const FileSystemException('Stream range reader is closed');
    }
  }

  Future<void> _dropStream() async {
    final it = _iterator;
    _iterator = null;
    _skip = 0;
    _flowing = false;
    _buffered = Uint8List(0);
    _bufferedOffset = 0;
    if (it != null) {
      try {
        // A dead connection may never confirm the end, such as SFTP CLOSE.
        await it.cancel().timeout(_cancelTimeout, onTimeout: () {});
      } catch (_) {}
    }
  }

  static const _cancelTimeout = Duration(seconds: 1);

  StreamIterator<List<int>> _ensureStream(int wanted) {
    final existing = _iterator;
    if (existing != null) return existing;
    return _iterator = StreamIterator<List<int>>(
      _openStream(_position, exactReads ? _position + wanted - 1 : _length - 1),
    );
  }

  /// False when the retries are used up, the reader was closed, or the server
  /// asks for a longer wait than a viewer would accept.
  Future<bool> _waitToRetry([Object? error]) async {
    if (_closed) return false;
    final delay = _retries.next(error);
    if (delay == null) return false;
    await Future<void>.delayed(delay);
    return !_closed;
  }

  /// Refusals (missing file, denied access) are final; a lost connection and a
  /// server that is busy for the moment are not.
  static bool _passing(Object error) => switch (error) {
    RangeStatusException() => error.passing,
    PluginException() => error.retryable,
    _ =>
      error is IOException ||
          error is TimeoutException ||
          error is SftpAbortError ||
          error is SSHStateError ||
          error is SSHSocketError,
  };

  /// Takes the end of an exact answer, which returns its connection.
  Future<void> _finishExact() async {
    try {
      await _iterator?.moveNext().timeout(_cancelTimeout);
    } catch (_) {}
    await _dropStream();
  }

  @override
  Future<Uint8List> read(int count) async {
    _check();
    RangeError.checkNotNegative(count, 'count');
    if (count == 0 || _position >= _length) return Uint8List(0);
    final wanted = min(count, _length - _position);
    final builder = BytesBuilder(copy: false);
    var collected = 0;
    final held = Stopwatch()..start();
    var opened = false;

    while (collected < wanted) {
      _check();
      // Breaking off an exact answer would cost its connection.
      if (collected > 0 &&
          !exactReads &&
          (opened || held.elapsed >= longestHold)) {
        break;
      }
      final available = _buffered.length - _bufferedOffset;
      if (available > 0) {
        final take = min(available, wanted - collected);
        builder.add(
          Uint8List.sublistView(
            _buffered,
            _bufferedOffset,
            _bufferedOffset + take,
          ),
        );
        _bufferedOffset += take;
        _position += take;
        collected += take;
        if (_bufferedOffset >= _buffered.length) {
          _buffered = Uint8List(0);
          _bufferedOffset = 0;
        }
        continue;
      }
      if (_iterator == null) opened = _playing;
      final it = _ensureStream(wanted - collected);
      final bool more;
      try {
        more = await it.moveNext().timeout(
          !_flowing
              ? readTimeout * 2
              : readTimeout < longestSilence
              ? readTimeout
              : longestSilence,
        );
      } catch (error) {
        await _dropStream();
        if (!_passing(error) || !await _waitToRetry(error)) rethrow;
        continue;
      }
      if (!more) {
        await _dropStream();
        if (!await _waitToRetry()) break;
        continue;
      }
      final chunk = it.current;
      if (chunk.isEmpty) continue;
      _retries.reset();
      _flowing = true;
      if (_skip >= chunk.length) {
        _skip -= chunk.length;
        continue;
      }
      _buffered = chunk is Uint8List ? chunk : Uint8List.fromList(chunk);
      _bufferedOffset = _skip;
      _skip = 0;
    }
    if (exactReads && _iterator != null) await _finishExact();
    return builder.takeBytes();
  }

  @override
  Future<RandomAccessFile> setPosition(int position) async {
    _check();
    if (position == _position) return this;
    final available = _buffered.length - _bufferedOffset;
    if (position > _position && position <= _position + available) {
      _bufferedOffset += position - _position;
      _position = position;
      if (_bufferedOffset >= _buffered.length) {
        _buffered = Uint8List(0);
        _bufferedOffset = 0;
      }
      return this;
    }
    final jump = position - _position - available;
    if (_iterator != null && !exactReads && jump > 0 && jump <= skipAhead) {
      _skip += jump;
      _buffered = Uint8List(0);
      _bufferedOffset = 0;
    } else {
      await _dropStream();
    }
    _position = position;
    return this;
  }

  @override
  Future<int> position() async {
    _check();
    return _position;
  }

  @override
  Future<int> length() async => _length;

  @override
  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    await _dropStream();
  }

  @override
  String get path => _path;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('Read-only stream range reader');
}

/// The server answered a range request with a status that carries no media.
class RangeStatusException extends HttpException {
  const RangeStatusException(
    super.message, {
    super.uri,
    this.statusCode,
    this.retryAfter,
  });
  final int? statusCode;

  /// What the server asks to wait before the next request.
  final Duration? retryAfter;

  /// Too many requests or a server in trouble: the same request may succeed
  /// a little later.
  bool get passing => switch (statusCode) {
    HttpStatus.tooManyRequests => true,
    HttpStatus.notImplemented => false,
    final code? => code >= 500,
    null => false,
  };
}

/// The error for [response], which has no media for a range at [start].
RangeStatusException rangeStatusFailure(
  HttpClientResponse response,
  int start, {
  Uri? uri,
}) {
  final header = response.headers.value(HttpHeaders.retryAfterHeader);
  final seconds = int.tryParse(header?.trim() ?? '');
  Duration? wait = seconds == null ? null : Duration(seconds: seconds);
  if (wait == null && header != null) {
    try {
      wait = HttpDate.parse(header).difference(DateTime.now());
    } catch (_) {}
  }
  return RangeStatusException(
    'Unexpected HTTP ${response.statusCode} for range at $start',
    uri: uri,
    statusCode: response.statusCode,
    retryAfter: wait,
  );
}

/// Whether [error] says that an HTTP connection that had been made broke off
/// before the answer was complete. A server that cannot be reached and one
/// that answers with a refusal are something else.
bool connectionBroke(Object error) => switch (error) {
  RangeStatusException() || RedirectException() => false,
  HttpException() => true,
  SocketException(:final osError) => _brokenConnection.contains(
    osError?.errorCode,
  ),
  _ => false,
};

/// EPIPE, ECONNABORTED and ECONNRESET on macOS and iOS, Linux and Android, and
/// Windows.
const _brokenConnection = {32, 53, 54, 103, 104, 10053, 10054};

/// How long to wait before a request that failed for the moment is sent again:
/// with the pauses of [RetrySchedule], or as long as the server asks.
class RetryWaits {
  static const maxRetryAfter = Duration(seconds: 30);
  final _schedule = RetrySchedule();
  set patience(ReadPatience value) => _schedule.patience = value;

  /// After progress the pauses start over; without any, the last error is
  /// final at some point.
  void reset() => _schedule.reset();

  /// Whether the server could not be reached. A transfer that only ends early
  /// has no error, and a limit on requests is an answer of the server.
  static bool _away(Object? error) => switch (error) {
    null || RateLimitedException() => false,
    RangeStatusException(:final statusCode) => const {
      HttpStatus.badGateway,
      HttpStatus.serviceUnavailable,
      HttpStatus.gatewayTimeout,
    }.contains(statusCode),
    PluginException(:final code) => code != 'rateLimited',
    _ => true,
  };

  /// The wait after [error]; null when it is final, because the attempts are
  /// used up or the server asks for more than a viewer would accept.
  Duration? next([Object? error]) {
    final delay = _schedule.next(
      away: _away(error),
      answer: error is RangeStatusException || error is PluginException,
    );
    if (delay == null) return null;
    final asked = switch (error) {
      RangeStatusException() => error.retryAfter,
      RateLimitedException() => error.retryAfter,
      _ => null,
    };
    if (asked == null || asked <= delay) return delay;
    return asked > maxRetryAfter ? null : asked;
  }
}

/// A server limits requests, and may have said for how long.
class RateLimitedException extends PluginException {
  RateLimitedException._(PluginException error, this.retryAfter)
    : super(
        error.code,
        error.message,
        retryable: error.retryable,
        reason: error.reason,
      );

  /// [error], which is about [response], with the wait that it names.
  static PluginException from(
    PluginException error,
    HttpClientResponse response,
  ) => error.code == 'rateLimited' && error.retryable
      ? RateLimitedException._(
          error,
          rangeStatusFailure(response, 0).retryAfter,
        )
      : error;
  final Duration? retryAfter;
}

/// Under this key of a [Zone], a `bool Function()` says whether the viewer
/// still wants the film that is being opened there.
const openingWantedKey = #openplayxOpeningWanted;

/// Runs [ask], the first request for a film that is opened, again while the
/// server limits requests, as a playback does. Other failures are final here.
///
/// The waits end within half of [timeout], the time there is for opening the
/// film, so that a lasting limit is reported as one. They end at once when the
/// viewer leaves.
Future<T> askWhileLimited<T>(
  Future<T> Function() ask, {
  required Duration timeout,
}) async {
  final wanted = Zone.current[openingWantedKey] as bool Function()?;
  final retries = RetryWaits();
  final clock = Stopwatch()..start();
  while (true) {
    try {
      return await ask();
    } on RateLimitedException catch (error) {
      final wait = retries.next(error);
      if (wait == null || clock.elapsed + wait > timeout ~/ 2) rethrow;
      final until = clock.elapsed + wait;
      while (true) {
        if (wanted?.call() == false) {
          throw PluginException('cancelled', error.message);
        }
        final left = until - clock.elapsed;
        if (left <= Duration.zero) break;
        await Future<void>.delayed(left < _wantedCheck ? left : _wantedCheck);
      }
    }
  }
}

const _wantedCheck = Duration(milliseconds: 100);

/// Ends [response] without reading its body, which can be a whole film. Does
/// nothing once somebody listened to it.
Future<void> discardResponse(HttpClientResponse response) async {
  try {
    await response.listen(null).cancel();
  } catch (_) {}
}

/// Connections a client of [config] may open to its server: the App's own
/// requests, up to two of the player, one that reports the progress, and those
/// of the read-ahead. With fewer, a playback keeps the others waiting.
int sourceHttpConnections(SourceConfig config) =>
    config.maxConcurrentRequests + 3 + VideoCacheSession.maxLanes;

/// Convenience factory for HTTP/HTTPS byte-range streams (DLNA, WebDAV, etc.).
StreamRangeRandomAccessFile httpRangeRandomAccessFile({
  required HttpClient client,
  required Uri uri,
  required int length,
  required Duration timeout,
  Map<String, String> headers = const {},
}) => StreamRangeRandomAccessFile(
  length: length,
  path: uri.toString(),
  readTimeout: timeout,
  openStream: (start, end) => httpRangeStream(
    client: client,
    uri: uri,
    start: start,
    end: end,
    timeout: timeout,
    headers: headers,
  ),
);

/// Whether [a] and [b] are the same server to browsers and dart:io, the only
/// case in which a redirect keeps credentials: the same scheme, host and port
/// (RFC 6454). So https to http on one host loses them, which would send them
/// in the clear, and another port too, which may belong to somebody else.
bool sameOrigin(Uri a, Uri b) =>
    a.isScheme(b.scheme) && a.host == b.host && a.port == b.port;

/// As many as dart:io follows by itself.
const _maxRedirects = 5;

/// The bytes of [uri] from [start] to [end], from one request.
///
/// Redirects are followed here, because dart:io withholds `Authorization` and
/// `Cookie` from another origin but not headers such as `X-Emby-Token`. None
/// of [headers] leaves the origin of [uri], see [sameOrigin], nor do they come
/// back when a later redirect returns to it. The query of [uri] stays behind
/// too, and no `Referer` is sent.
Stream<List<int>> httpRangeStream({
  required HttpClient client,
  required Uri uri,
  required int start,
  required int end,
  required Duration timeout,
  Map<String, String> headers = const {},
  bool followRedirects = true,
}) async* {
  var target = uri;
  var sent = headers;
  var hops = 0;
  while (true) {
    final res = await _askForRange(client, target, start, end, timeout, sent);
    try {
      final next = followRedirects ? _redirectTarget(res, target) : null;
      if (next == null) {
        if (res.statusCode != HttpStatus.partialContent &&
            !(res.statusCode == HttpStatus.ok && start == 0)) {
          throw rangeStatusFailure(res, start, uri: uri);
        }
        yield* res;
        return;
      }
      if (++hops > _maxRedirects) {
        throw const RedirectException('Redirect limit exceeded', []);
      }
      // Read to its end, the connection serves the next request.
      await res.drain<void>().timeout(timeout);
      if (!sameOrigin(target, next)) sent = const {};
      target = next;
    } finally {
      // Refused, or the reader left before the body was listened to.
      await discardResponse(res);
    }
  }
}

/// Where [response] to a request for [from] leads; null when it does not.
Uri? _redirectTarget(HttpClientResponse response, Uri from) {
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

Future<HttpClientResponse> _askForRange(
  HttpClient client,
  Uri uri,
  int start,
  int end,
  Duration timeout,
  Map<String, String> headers,
) async {
  final opening = client.getUrl(uri);
  final HttpClientRequest req;
  try {
    req = await opening.timeout(timeout);
  } on TimeoutException {
    // It may still open and would then hold a connection for good.
    unawaited(opening.then((late) => late.abort(), onError: (Object _) {}));
    rethrow;
  }
  req.followRedirects = false;
  headers.forEach(req.headers.set);
  req.headers.set(HttpHeaders.rangeHeader, 'bytes=$start-$end');
  return req.close().timeout(
    timeout,
    onTimeout: () {
      req.abort();
      throw TimeoutException('Range request', timeout);
    },
  );
}

/// Resolves the live network route (LAN, internet, or Relay) for [config].
VideoSourceRoute videoRouteForConfig(SourceConfig config) {
  final selected = RemoteTransport.selectedPaths[config.id];
  if (selected != null) {
    return selected.$1 ? VideoSourceRoute.lan : VideoSourceRoute.relay;
  }
  if (config.remoteAccess != null) return VideoSourceRoute.relay;
  final host = Uri.tryParse(config.address)?.host ?? '';
  return host.isNotEmpty && isLanHost(host)
      ? VideoSourceRoute.lan
      : VideoSourceRoute.internet;
}

/// Serves a source of known [length] to the player. Without [cacheFile], when
/// the cache is off or the file has no version, broken transfers still resume.
///
/// Otherwise wraps the versioned [VideoCacheFile] with [VideoCacheSession] active
/// read-ahead and [StreamGateway.randomAccess], matching SMB's full cache
/// lifecycle (playhead-driven adaptive prefetch, low-space protection, and
/// clean teardown on release).
Future<PlayableStream> openCachedVideoStream({
  required VideoCacheFile? cacheFile,
  required SourceConfig config,
  required int length,
  required String? filename,
  required Future<RandomAccessFile> Function() openSource,
  PlaybackStartup? startup,
}) async {
  if (cacheFile == null) {
    return StreamGateway.randomAccess(
      length: length,
      filename: filename,
      startup: startup,
      open: openSource,
    );
  }
  final session = VideoCacheSession(
    cacheFile,
    open: ([_]) => openSource(),
    kind: config.kind,
    route: () => videoRouteForConfig(config),
    startup: startup,
  );
  final stream = await StreamGateway.randomAccess(
    length: length,
    filename: filename,
    startup: startup,
    observesSourceReads: true,
    open: session.reader,
  );
  return PlayableStream(
    stream.uri,
    playhead: session.playhead,
    release: () async {
      await session.close();
      await stream.release();
    },
  );
}
