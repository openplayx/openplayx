import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:smb_connect/smb_connect.dart';
// The pinned SMB implementation exposes this controller. Observing it is
// necessary to retain READs issued by its internal read-ahead pipeline too.
// ignore: implementation_imports
import 'package:smb_connect/src/connect/smb_random_access_file.dart';

import 'video_cache_pool.dart';
import '../../core/diagnostics/playback_startup.dart';

/// Lazy source access: cached-only ranges never open an upstream file handle.
class CachedVideoReader implements RandomAccessFile {
  CachedVideoReader(this.cache, {required this.open, this.ramp, this.startup});
  final PlaybackStartup? startup;
  final VideoCacheFile cache;
  final Future<RandomAccessFile> Function() open;
  final SmbReadRamp? ramp;
  RandomAccessFile? _source;
  int _position = 0;
  bool _closed = false;
  void _check() {
    if (_closed) throw const FileSystemException('Cached reader is closed');
  }

  Future<RandomAccessFile> _upstream() async {
    final current = _source;
    if (current != null) return current;
    final source = await open();
    if (_closed) {
      await source.close();
      throw const FileSystemException('Reader cancelled');
    }
    // The original SMB reader is still lazy: no server handle has opened.
    // Reuse its controller under an observer, preserving its signing, credits
    // and pipelining without changing or forking the pinned dependency.
    return _source = source is SmbRandomAccessFile
        ? SmbRandomAccessFile(
            source.file,
            _ObservedController(source.controller, cache, startup),
            0,
            ramp,
          )
        : source;
  }

  @override
  Future<Uint8List> read(int count) async {
    _check();
    RangeError.checkNotNegative(count, 'count');
    if (count == 0 || _position >= cache.length) return Uint8List(0);
    final at = _position;
    try {
      final bytes = await cache.read(at, count);
      if (bytes != null) {
        _check();
        _position += bytes.length;
        startup?.bytes(bytes.length, cached: true);
        return bytes;
      }
    } catch (_) {
      /* Disk failure must not interrupt playback. */
    }
    var wanted = min(count, cache.length - at);
    try {
      final next = await cache.nextOffset(at);
      if (next != null) wanted = min(wanted, next - at);
    } catch (_) {}
    _check();
    final ticket = cache.pool.generation;
    final source = await _upstream();
    _check();
    if (await source.position() != at) await source.setPosition(at);
    startup?.mark('first_source_read_ms');
    final bytes = await source.read(wanted);
    if (source is! SmbRandomAccessFile) {
      startup?.bytes(bytes.length, cached: false);
    }
    _position += bytes.length;
    // Touch/reinsert consumed bytes even if an earlier read-ahead block was
    // evicted while it was still in the SMB reader's own memory buffer.
    try {
      await cache.downloaded(at, bytes, ticket);
    } catch (_) {}
    return bytes;
  }

  @override
  Future<int> position() async {
    _check();
    return _position;
  }

  @override
  Future<RandomAccessFile> setPosition(int position) async {
    _check();
    RangeError.checkNotNegative(position, 'position');
    _position = position;
    return this;
  }

  @override
  Future<int> length() async => cache.length;
  @override
  Future<int> readByte() async {
    final b = await read(1);
    return b.isEmpty ? -1 : b.first;
  }

  @override
  Future<int> readInto(List<int> buffer, [int start = 0, int? end]) async {
    final stop = end ?? buffer.length;
    RangeError.checkValidRange(start, stop, buffer.length);
    final b = await read(stop - start);
    buffer.setRange(start, start + b.length, b);
    return b.length;
  }

  @override
  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    await _source?.close();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('Read-only video cache');
}

class _ObservedController extends SmbRandomAccessFileController {
  _ObservedController(this.source, this.cache, this.startup)
    : super(source.file, source.tree, source.mode);
  final SmbRandomAccessFileController source;
  final PlaybackStartup? startup;
  final VideoCacheFile cache;
  @override
  Future<int?> open() => source.open();
  @override
  Future<dynamic> close() => source.close();
  @override
  bool get supportsConcurrentReads => source.supportsConcurrentReads;
  @override
  int get maxReadSize => source.maxReadSize;
  @override
  Future<int> read(Uint8List buffer, int offset, int length) async {
    final ticket = cache.pool.generation;
    startup?.mark('first_source_read_ms');
    final count = await source.read(buffer, offset, length);
    if (count > 0) {
      startup?.bytes(count, cached: false);
      try {
        await cache.downloaded(
          offset,
          Uint8List.sublistView(buffer, 0, count),
          ticket,
        );
      } catch (_) {}
    }
    return count;
  }

  @override
  Future<int> write(List<int> buffer, int position, int offset, int length) =>
      source.write(buffer, position, offset, length);
}
