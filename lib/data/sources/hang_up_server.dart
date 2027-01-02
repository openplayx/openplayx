import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

/// Tells an [HttpServer] on top of it at once when a client hangs up.
///
/// dart:io does not read from a connection while it answers a request. So it
/// only notices that the client left when it sends something, and then not with
/// the first bytes. Until then a source is read for nobody.
class HangUpServer extends StreamView<Socket> implements ServerSocket {
  HangUpServer._(this._server, this._clients) : super(_clients.stream) {
    _server.listen(
      (socket) {
        final client = _Client(socket);
        final port = client._port;
        if (port != null) {
          _open[port] = client;
          unawaited(
            client.hungUp.whenComplete(() {
              if (identical(_open[port], client)) _open.remove(port);
            }),
          );
        }
        _clients.add(client);
      },
      onError: _clients.addError,
      onDone: _clients.close,
    );
  }

  static Future<HangUpServer> bind(InternetAddress address, int port) async =>
      HangUpServer._(
        await ServerSocket.bind(address, port),
        StreamController<Socket>(),
      );

  final ServerSocket _server;
  final StreamController<Socket> _clients;

  /// By the port of the client.
  final _open = <int, _Client>{};

  /// Completes when the client that sent [request] closes its connection, and
  /// at the latest when the connection ends.
  Future<void> hungUp(HttpRequest request) {
    final port = request.connectionInfo?.remotePort;
    return _open[port]?.hungUp ?? Future<void>.value();
  }

  @override
  InternetAddress get address => _server.address;

  @override
  int get port => _server.port;

  @override
  Future<ServerSocket> close() async {
    await _server.close();
    return this;
  }
}

/// A [Socket] that is always read from.
class _Client extends StreamView<Uint8List> implements Socket {
  _Client(Socket socket)
    : this._(socket, StreamController<Uint8List>(sync: true));

  _Client._(this._socket, this._received) : super(_received.stream) {
    _subscription = _socket.listen(
      (data) {
        _received.add(data);
        if (!_received.isPaused) return;
        // Players send nothing after their request. More than a few requests
        // in advance stay with the system.
        _waiting += data.length;
        if (_waiting > _longestQueue && !_subscription.isPaused) {
          _subscription.pause();
        }
      },
      onError: (Object error, StackTrace stack) {
        _end();
        if (!_received.isClosed) _received.addError(error, stack);
      },
      onDone: () {
        _end();
        unawaited(_received.close());
      },
    );
    _received.onResume = () {
      _waiting = 0;
      if (_subscription.isPaused) _subscription.resume();
    };
    _received.onCancel = () {
      _end();
      return _subscription.cancel();
    };
  }

  static const _longestQueue = 64 * 1024;

  final Socket _socket;
  final StreamController<Uint8List> _received;
  late final StreamSubscription<Uint8List> _subscription;
  int _waiting = 0;
  final _hungUp = Completer<void>();
  Future<void> get hungUp => _hungUp.future;
  void _end() {
    if (!_hungUp.isCompleted) _hungUp.complete();
  }

  /// Null when the client left before it was accepted.
  late final int? _port = () {
    try {
      return _socket.remotePort;
    } on SocketException {
      return null;
    }
  }();

  @override
  void destroy() {
    _end();
    _socket.destroy();
  }

  @override
  Future<void> addStream(Stream<List<int>> stream) => _socket.addStream(stream);
  @override
  void add(List<int> data) => _socket.add(data);
  @override
  void addError(Object error, [StackTrace? stackTrace]) =>
      _socket.addError(error, stackTrace);
  @override
  Future<void> flush() => _socket.flush();
  @override
  Future<void> close() => _socket.close();
  @override
  Future<void> get done => _socket.done;
  @override
  Encoding get encoding => _socket.encoding;
  @override
  set encoding(Encoding value) => _socket.encoding = value;
  @override
  void write(Object? object) => _socket.write(object);
  @override
  void writeAll(Iterable<dynamic> objects, [String separator = '']) =>
      _socket.writeAll(objects, separator);
  @override
  void writeCharCode(int charCode) => _socket.writeCharCode(charCode);
  @override
  void writeln([Object? object = '']) => _socket.writeln(object);
  @override
  InternetAddress get address => _socket.address;
  @override
  InternetAddress get remoteAddress => _socket.remoteAddress;
  @override
  int get port => _socket.port;
  @override
  int get remotePort => _socket.remotePort;
  @override
  bool setOption(SocketOption option, bool enabled) =>
      _socket.setOption(option, enabled);
  @override
  Uint8List getRawOption(RawSocketOption option) =>
      _socket.getRawOption(option);
  @override
  void setRawOption(RawSocketOption option) => _socket.setRawOption(option);
}
