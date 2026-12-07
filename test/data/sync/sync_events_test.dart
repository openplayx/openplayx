import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

import 'account_sync_test.dart' show session, setup;

class _FakeWebSocket extends Stream<dynamic> implements WebSocket {
  final _controller = StreamController<dynamic>();
  int? _closeCode;
  @override
  Duration? pingInterval;
  bool closed = false;

  void emit(dynamic message) => _controller.add(message);

  Future<void> finish([int? code]) async {
    _closeCode = code;
    closed = true;
    if (!_controller.isClosed) await _controller.close();
  }

  @override
  int? get closeCode => _closeCode;

  @override
  Future<void> close([int? code, String? reason]) => finish(code);

  @override
  StreamSubscription<dynamic> listen(
    void Function(dynamic event)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) => _controller.stream.listen(
    onData,
    onError: onError,
    onDone: onDone,
    cancelOnError: cancelOnError,
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'event socket handles ready, hint filtering, full sync, renewal, and revocation',
    () async {
      final paths = <String>[];
      final h = setup((request) async {
        paths.add(request.url.path);
        return http.Response(
          jsonEncode({
            'changes': const <Object>[],
            'cursor': 'c1',
            'has_more': false,
          }),
          200,
        );
      });

      final sockets = <_FakeWebSocket>[];
      h.sync.eventSocket = (url, headers) async {
        expect(url.path, endsWith('/events'));
        expect(headers['Authorization'], startsWith('Bearer '));
        final socket = _FakeWebSocket();
        sockets.add(socket);
        return socket;
      };

      var changeNotifications = 0;
      h.sync.addListener(() => changeNotifications++);

      h.sync.start();
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(sockets, hasLength(1));

      final first = sockets.first;
      addTearDown(first.close);
      // Non-string, malformed JSON, non-Map JSON, and unknown type are ignored.
      first.emit([1, 2, 3]);
      first.emit('{invalid-json');
      first.emit('["not-a-map"]');
      first.emit(jsonEncode({'t': 'ready'}));
      await Future<void>.delayed(const Duration(milliseconds: 220));
      expect(h.sync.eventsConnected, isTrue);
      expect(changeNotifications, greaterThan(0));
      expect(first.pingInterval, const Duration(seconds: 45));

      // Ignored hints: empty kinds, and progress for another watch group.
      first.emit(jsonEncode({'t': 'changed', 'kinds': const <String>[]}));
      first.emit(
        jsonEncode({
          't': 'changed',
          'kinds': ['progress'],
          'groups': ['other-group'],
        }),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));

      // Progress hint for current group, then non-progress hint for full sync.
      first.emit(
        jsonEncode({
          't': 'changed',
          'kinds': ['progress'],
          'groups': [h.sync.watchGroupId],
        }),
      );
      first.emit(
        jsonEncode({
          't': 'changed',
          'kinds': ['catalog'],
          'groups': [h.sync.watchGroupId],
        }),
      );
      await Future<void>.delayed(const Duration(milliseconds: 220));
      expect(paths, isNotEmpty);

      // Healthy close with 1000 triggers immediate reconnect.
      await first.finish(1000);
      await Future<void>.delayed(const Duration(milliseconds: 40));
      expect(sockets, hasLength(2));

      // Switching account while connected closes the old socket.
      session(h.configuration, 'b');
      h.sync.account.load();
      h.sync.store.put('b', 'meta', 'consent', {'enabled': true});
      await h.sync.synchronize();
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(sockets[1].closed, isTrue);

      // Close with 4003 (revoked) triggers synchronize() immediately.
      session(h.configuration, 'a');
      h.sync.account.load();
      h.sync.setForeground(false);
      h.sync.setForeground(true);
      await Future<void>.delayed(const Duration(milliseconds: 40));
      final pathsBeforeRevoke = paths.length;
      await sockets.last.finish(4003);
      await Future<void>.delayed(const Duration(milliseconds: 40));
      expect(paths.length, greaterThan(pathsBeforeRevoke));
    },
  );

  test(
    'event socket closes if backgrounded while connecting and retries on errors',
    () async {
      final h = setup((_) async => http.Response('{}', 200));
      final connectCompleter = Completer<_FakeWebSocket>();
      var attempts = 0;
      h.sync.eventSocket = (url, headers) async {
        attempts++;
        if (attempts == 1) {
          throw const SocketException('offline');
        }
        return connectCompleter.future;
      };

      h.sync.start();
      await Future<void>.delayed(const Duration(milliseconds: 30));
      expect(attempts, greaterThanOrEqualTo(1));
      expect(h.sync.eventsConnected, isFalse);

      // Background before the pending connection completes; socket must close immediately.
      h.sync.setForeground(false);
      final lateSocket = _FakeWebSocket();
      connectCompleter.complete(lateSocket);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(lateSocket.closed, isTrue);
    },
  );
}
