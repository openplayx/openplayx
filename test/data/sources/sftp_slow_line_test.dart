// How much is requested ahead from an SFTP server over lines of different speed
// (OPENP-477).
import 'dart:async';
import 'dart:typed_data';

import 'package:dartssh2/dartssh2.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/sources/network_file_sources.dart';

const _kb = 1024;

/// A server that sends one answer after the other, in the order of the
/// requests, whether or not anybody still wants them.
class _Server implements SftpClient {
  _Server(this.bytesPerSecond, this.roundTrip, this.now);
  final Duration Function() now;
  late final line = SftpLine(now: now);
  final int bytesPerSecond;
  final Duration roundTrip;
  Duration _free = Duration.zero;

  /// The first byte of the answer for position [i] of the film.
  static int byte(int i) => (i ~/ sftpReadChunk) & 0xff;

  Future<void> _deliver(int bytes) {
    final sent = now();
    final start = sent + roundTrip > _free ? sent + roundTrip : _free;
    _free = start + Duration(microseconds: bytes * 1000000 ~/ bytesPerSecond);
    return Future<void>.delayed(_free - sent);
  }

  @override
  Future<SftpFile> open(
    String path, {
    SftpFileOpenMode mode = SftpFileOpenMode.read,
  }) async {
    await _deliver(0);
    return _File(this);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _File implements SftpFile {
  _File(this.server);
  final _Server server;

  @override
  Stream<Uint8List> read({
    int? length,
    int offset = 0,
    void Function(int bytesRead)? onProgress,
    int chunkSize = 16 * _kb,
    int maxPendingRequests = 64,
  }) async* {
    await server._deliver(length!);
    yield Uint8List(length)..[0] = _Server.byte(offset);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  /// Runs [action] in the time of the test, which passes only when nothing else
  /// is left to do. So how busy the computer is makes no difference.
  Future<T> simulate<T>(
    WidgetTester tester,
    Future<T> Function(Duration Function() now) action,
  ) async {
    final begin = tester.binding.clock.now();
    T? result;
    Object? failure;
    unawaited(
      action(() => tester.binding.clock.now().difference(begin)).then(
        (value) => result = value,
        onError: (Object error) => failure = error,
      ),
    );
    for (var i = 0; i < 600 && result == null && failure == null; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    // What nobody waits for any more still arrives.
    await tester.pump(const Duration(minutes: 1));
    if (failure != null) fail('$failure');
    return result as T;
  }

  /// Reads from [offset] until [enough], as a transfer for the player does.
  Future<({Duration first, double speed})> read(
    _Server server,
    int offset,
    bool Function(Duration time) enough, {
    Duration start = Duration.zero,
  }) async {
    final line = server.line, begin = server.now();
    Duration elapsed() => server.now() - begin;
    final file = await line.open(server, 'film');
    Duration? first, from;
    var bytes = 0, at = offset;
    await for (final part in line.read(file, offset, 1 << 30)) {
      first ??= elapsed();
      expectSync(part.first, _Server.byte(at));
      at += part.length;
      if (from == null) {
        if (elapsed() >= start) from = elapsed();
      } else {
        bytes += part.length;
      }
      if (enough(elapsed())) break;
    }
    return (
      first: first!,
      speed: bytes * 1e6 / (elapsed() - from!).inMicroseconds,
    );
  }

  testWidgets('a jump is answered soon', (tester) async {
    Future<String?> jump(
      Duration Function() now,
      int speed,
      int roundTrip,
      int after,
    ) async {
      final server = _Server(
        speed * _kb,
        Duration(milliseconds: roundTrip),
        now,
      );
      await read(server, 0, (time) => time > Duration(seconds: after));
      // Twice: what was given up counts for the next transfer as well.
      await read(server, 200 << 20, (time) => true);
      final (:first, speed: _) = await read(server, 500 << 20, (_) => true);
      return first < const Duration(seconds: 2)
          ? null
          : '$speed KB/s, $roundTrip ms, after $after s: $first';
    }

    final late = await simulate(
      tester,
      (now) => Future.wait([
        for (final speed in [200, 400, 1600, 20000])
          for (final roundTrip in [5, 200])
            for (final after in [1, 3, 5]) jump(now, speed, roundTrip, after),
      ]),
    );
    expect(late.nonNulls, isEmpty);
  });

  testWidgets('reading on is as fast as the line, or as 2 MiB a round trip', (
    tester,
  ) async {
    Future<String?> measure(
      Duration Function() now,
      int speed,
      int roundTrip,
    ) async {
      final server = _Server(
        speed * _kb,
        Duration(milliseconds: roundTrip),
        now,
      );
      final result = await read(
        server,
        0,
        (time) => time > const Duration(seconds: 8),
        start: const Duration(seconds: 3),
      );
      // The next request waits for the answer as well.
      const most = sftpReadChunk * sftpReadsInFlight;
      final window = most / (roundTrip / 1000 + most / (speed * _kb));
      return result.speed > window * .9
          ? null
          : '$speed KB/s, $roundTrip ms: ${result.speed ~/ _kb} KB/s';
    }

    final slow = await simulate(
      tester,
      (now) => Future.wait([
        for (final (speed, roundTrip) in [
          (10000, 5),
          (10000, 60),
          (10000, 200),
          (4000, 400),
          (1600, 200),
          (400, 5),
          (400, 200),
        ])
          measure(now, speed, roundTrip),
      ]),
    );
    expect(slow.nonNulls, isEmpty);
  });

  test('ends early when the server sends too little', () async {
    final line = SftpLine();
    final parts = await line.read(_Short(), 0, 4 * sftpReadChunk).toList();
    expect(parts.map((p) => p.length), [2 * sftpReadChunk, 100]);
  });
}

/// Sends 100 bytes only from the second request on.
class _Short implements SftpFile {
  @override
  Stream<Uint8List> read({
    int? length,
    int offset = 0,
    void Function(int bytesRead)? onProgress,
    int chunkSize = 16 * _kb,
    int maxPendingRequests = 64,
  }) async* {
    yield Uint8List(offset == 0 ? length! : 100);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
