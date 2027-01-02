import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/stream_gateway.dart';
import 'package:smb_connect/smb_connect.dart' show SmbReadRamp;

void main() {
  test('closing the gateway never reads port from an unbound server', () async {
    final stream = await StreamGateway.serve((request) async {});
    await stream.release();
    await stream.release();
    await Future<void>.delayed(Duration.zero);
  });

  test(
    'a late handler failure remains handled after the gateway closes',
    () async {
      final entered = Completer<void>();
      final resume = Completer<void>();
      final stream = await StreamGateway.serve((request) async {
        entered.complete();
        await resume.future;
        throw StateError('fixture failure after close');
      });
      final client = HttpClient();
      addTearDown(() async {
        if (!resume.isCompleted) resume.complete();
        client.close(force: true);
        await stream.release();
      });
      final request = await client.getUrl(stream.uri);
      final response = request.close().then<void>(
        (r) => r.drain<void>(),
        onError: (Object error, StackTrace stack) {},
      );
      await entered.future;
      await stream.release();
      resume.complete();
      await response;
      await Future<void>.delayed(Duration.zero);
    },
  );

  test('accepts clients that percent-encode reserved filename chars', () async {
    const name = 'Modern Family S01E01 Pilot  (1080p x265 10bit Joy).mkv';
    final stream = await StreamGateway.serve((request) async {
      request.response.write('ok');
    }, filename: name);
    final client = HttpClient();
    addTearDown(() async {
      client.close(force: true);
      await stream.release();
    });
    // VLC re-encodes '(' and ')' that Uri.encodeComponent leaves as-is.
    final vlcStyle = stream.uri.replace(
      path: stream.uri.path.replaceAll('(', '%28').replaceAll(')', '%29'),
    );
    for (final uri in [stream.uri, vlcStyle]) {
      final response = await (await client.getUrl(uri)).close();
      expect(response.statusCode, HttpStatus.ok, reason: '$uri');
      await response.drain<void>();
    }
    final bad = stream.uri.replace(path: '${stream.uri.path}x');
    final response = await (await client.getUrl(bad)).close();
    expect(response.statusCode, HttpStatus.notFound);
    await response.drain<void>();
  });

  test(
    'an upstream failure after the player disconnects stays handled',
    () async {
      // Sentry 7881274737: the player drops the connection, dart:io cancels
      // the body stream without awaiting the cancel, and an SMB read that
      // fails afterwards surfaced as an unhandled (fatal) error.
      final disconnected = Completer<void>();
      final failed = Completer<void>();
      final stream = await StreamGateway.ranged(
        length: 1 << 30,
        read: (start, end) async* {
          yield List<int>.filled(64 * 1024, 1);
          await disconnected.future;
          // A small write the kernel accepts; the closed peer answers with
          // RST, which the server notices while the next "read" is pending.
          yield List<int>.filled(1024, 2);
          await Future<void>.delayed(const Duration(milliseconds: 300));
          failed.complete();
          throw const SocketException('fixture SMB read failed');
        },
      );
      final socket = await Socket.connect(stream.uri.host, stream.uri.port);
      addTearDown(() async {
        socket.destroy();
        await stream.release();
      });
      socket.write(
        'GET ${stream.uri.path} HTTP/1.1\r\nHost: x\r\n'
        'Range: bytes=0-\r\n\r\n',
      );
      await socket.first;
      socket.destroy();
      disconnected.complete();
      await failed.future;
      await Future<void>.delayed(const Duration(milliseconds: 100));
    },
  );

  group('a request after a jump', () {
    const length = 1 << 24, jump = 1 << 23;
    late List<_Reader> readers;
    setUp(() => readers = []);

    Future<PlayableStream> open() async {
      final stream = await StreamGateway.randomAccess(
        length: length,
        open: () => throw StateError('Not used'),
        progressiveOpen: (ramp) async {
          readers.add(_Reader(ramp));
          return readers.last;
        },
      );
      addTearDown(stream.release);
      return stream;
    }

    /// A request like those of FFmpeg and libVLC, which read its answer only
    /// as far as they want to.
    Future<(Socket, StreamIterator<List<int>>)> ask(Uri uri, int start) async {
      final socket = await Socket.connect(uri.host, uri.port);
      addTearDown(socket.destroy);
      socket.write(
        'GET ${uri.path} HTTP/1.1\r\nHost: x\r\n'
        'Range: bytes=$start-\r\n\r\n',
      );
      return (socket, StreamIterator<List<int>>(socket));
    }

    Future<void> until(bool Function() done) async {
      final clock = Stopwatch()..start();
      while (!done()) {
        expect(clock.elapsed, lessThan(const Duration(seconds: 2)));
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
    }

    test('ends the read of a player that hung up', () async {
      final (socket, _) = await ask((await open()).uri, 0);
      await until(() => readers.singleOrNull?.waiting != null);
      // The source is silent: nothing is sent that could fail.
      socket.destroy();
      await until(() => readers.single.closed);
      expect(readers.single.reads, 1);
    });

    /// Two requests. The first got something and wants more.
    Future<(Socket, StreamIterator<List<int>>)> jumped() async {
      final uri = (await open()).uri;
      final (socket, old) = await ask(uri, 0);
      await until(() => readers.singleOrNull?.waiting != null);
      final first = readers.single..ramp.recordRead(SmbReadRamp.warmBytes);
      final (_, fresh) = await ask(uri, jump);
      await until(() => readers.length == 2 && readers.last.waiting != null);
      // Nothing more is requested ahead for the old place.
      expect(first.ramp.pipelineDepth, 0);
      first.answer();
      expect(await old.moveNext(), isTrue);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(first.reads, 1);
      return (socket, fresh);
    }

    test('goes before the old one, which goes on if it is wanted', () async {
      final (_, fresh) = await jumped();
      readers.last.answer();
      expect(await fresh.moveNext(), isTrue);
      await until(() => readers.first.reads == 2);
    });

    test('leaves the player time to close the old one', () async {
      final (old, fresh) = await jumped();
      readers.last.answer();
      expect(await fresh.moveNext(), isTrue);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      old.destroy();
      await until(() => readers.first.closed);
      expect(readers.first.reads, 1);
    });

    test('comes in time after a long wait', () async {
      final uri = (await open()).uri;
      final (_, old) = await ask(uri, 0);
      await until(() => readers.singleOrNull?.waiting != null);
      final first = readers.single..answer();
      await until(() => first.waiting != null);
      await Future<void>.delayed(const Duration(milliseconds: 2100));
      first.answer();
      expect(await old.moveNext(), isTrue);
      // The player needs a moment from the bytes to the new request.
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(first.reads, 2);
      await ask(uri, jump);
      await until(() => readers.length == 2);
      await Future<void>.delayed(const Duration(milliseconds: 300));
      expect(first.reads, 2);
    });
  });
}

/// Answers each read when it is told to.
class _Reader implements RandomAccessFile {
  _Reader(this.ramp);
  final SmbReadRamp ramp;
  Completer<Uint8List>? waiting;
  int reads = 0;
  bool closed = false;

  void answer() {
    final read = waiting!;
    waiting = null;
    read.complete(Uint8List(1024));
  }

  @override
  Future<Uint8List> read(int count) {
    reads++;
    return (waiting = Completer()).future;
  }

  @override
  Future<RandomAccessFile> setPosition(int position) async => this;

  @override
  Future<void> close() async {
    if (closed) return;
    closed = true;
    waiting?.completeError(const FileSystemException('closed'));
    waiting = null;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
