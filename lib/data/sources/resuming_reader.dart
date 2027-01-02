import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

// ignore: implementation_imports
import 'package:smb_connect/src/exceptions.dart' show SmbException;

import '../../core/capabilities/source_capability.dart';
import 'read_patience.dart';

/// Reads through file handles that die with their connection (SMB). A read
/// that breaks off is repeated at the same position on a handle opened anew.
/// Byte streams (FTP, SFTP, HTTP) do the same in `StreamRangeRandomAccessFile`.
class ResumingReader implements RandomAccessFile, PatientReads {
  ResumingReader._(this._open, this._lost);

  /// [open] returns a handle and what drops the connection it was opened on.
  /// It is first called by [connect] or a read, which also wait for a source
  /// that is away.
  static Future<ResumingReader> open(
    Future<(RandomAccessFile, void Function())> Function() open, {
    required bool Function(Object error) lost,
  }) async => ResumingReader._(open, lost);

  final Future<(RandomAccessFile, void Function())> Function() _open;
  final bool Function(Object error) _lost;
  RandomAccessFile? _handle;
  void Function()? _discard;
  RandomAccessFile Function(RandomAccessFile)? _wrap;
  int _position = 0;
  bool _closed = false;
  final _retries = RetrySchedule();

  @override
  set patience(ReadPatience value) => _retries.patience = value;

  /// Applies to the current handle and to every one opened later.
  void wrap(RandomAccessFile Function(RandomAccessFile) wrap) {
    _wrap = wrap;
    if (_handle case final handle?) _handle = wrap(handle);
  }

  void _check() {
    if (_closed) throw const FileSystemException('Reader is closed');
  }

  /// Closing a handle of a dead connection may wait for an answer.
  void _dropHandle() {
    final handle = _handle;
    if (handle == null) return;
    _handle = null;
    unawaited(handle.close().then<void>((_) {}, onError: (Object _) {}));
    _discard?.call();
  }

  Future<RandomAccessFile> _opened() async {
    if (_handle case final handle?) return handle;
    final (handle, discard) = await _open();
    if (_closed) {
      unawaited(handle.close().then<void>((_) {}, onError: (Object _) {}));
      _check();
    }
    _discard = discard;
    return _handle = _wrap?.call(handle) ?? handle;
  }

  /// Opens a handle unless there is one.
  Future<void> connect() => _resume((_) async {});

  /// Runs [action] on a handle, and again on another when its connection broke.
  Future<T> _resume<T>(Future<T> Function(RandomAccessFile) action) async {
    while (true) {
      _check();
      try {
        return await action(await _opened());
      } catch (error) {
        if (_closed) rethrow;
        // A Connector that cannot be reached for the moment says so itself.
        if (!_lost(error) && !(error is PluginException && error.retryable)) {
          rethrow;
        }
        _dropHandle();
        final delay = _retries.next(
          away: !(error is SmbException && (error.statusCode ?? 0) != 0),
          // From a Connector, or the service that leads to it.
          answer: error is PluginException,
        );
        if (delay == null) rethrow;
        await Future<void>.delayed(delay);
      }
    }
  }

  @override
  Future<Uint8List> read(int count) => _resume((handle) async {
    if (await handle.position() != _position) {
      await handle.setPosition(_position);
    }
    final bytes = await handle.read(count);
    _position += bytes.length;
    if (bytes.isNotEmpty) _retries.reset();
    return bytes;
  });

  @override
  Future<int> readInto(List<int> buffer, [int start = 0, int? end]) async {
    final bytes = await read((end ?? buffer.length) - start);
    buffer.setRange(start, start + bytes.length, bytes);
    return bytes.length;
  }

  @override
  Future<int> position() async {
    _check();
    return _position;
  }

  @override
  Future<RandomAccessFile> setPosition(int position) async {
    _check();
    _position = position;
    return this;
  }

  @override
  Future<int> length() => _resume((handle) => handle.length());

  @override
  String get path => _handle?.path ?? '';

  @override
  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    await _handle?.close();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('Read-only resuming reader');
}
