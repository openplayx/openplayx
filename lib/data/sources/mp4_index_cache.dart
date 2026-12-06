import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'cached_file_range.dart';

/// Process-local LRU. Authentication scopes never share entries, and callers
/// validate file identity again before exposing cached bytes to a player.
class Mp4IndexCache {
  Mp4IndexCache({
    this.maxBytes = 64 * 1024 * 1024,
    this.maxEntryBytes = 16 * 1024 * 1024,
    this.ttl = const Duration(minutes: 5),
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  static final shared = Mp4IndexCache();
  final int maxBytes, maxEntryBytes;
  final Duration ttl;
  final DateTime Function() _now;
  final _entries = <(Object, String), _IndexEntry>{};
  final _pending = <(Object, String)>{};
  int _bytes = 0, _generation = 0;

  void clearAll() {
    _generation++;
    _entries.clear();
    _bytes = 0;
  }

  List<CachedFileRange> lookup(
    Object scope,
    String path,
    (int, int, int) version,
  ) {
    final key = (scope, path);
    final entry = _entries.remove(key);
    if (entry == null) return const [];
    _bytes -= entry.bytes;
    if (entry.version != version || !entry.expires.isAfter(_now())) {
      return const [];
    }
    _entries[key] = entry;
    _bytes += entry.bytes;
    return entry.ranges;
  }

  void clear(Object scope) {
    for (final key
        in _entries.keys.where((k) => identical(k.$1, scope)).toList()) {
      _bytes -= _entries.remove(key)!.bytes;
    }
  }

  Future<void> prepare({
    required Object scope,
    required String path,
    required int length,
    required (int, int, int) version,
    required Future<RandomAccessFile> Function() open,
    required Future<bool> Function() unchanged,
    required bool Function() wanted,
  }) async {
    final generation = _generation;
    bool active() => wanted() && generation == _generation;
    final key = (scope, path);
    if (!active() ||
        lookup(scope, path, version).isNotEmpty ||
        _pending.contains(key) ||
        _pending.length >= 2 ||
        length < 16) {
      return;
    }
    _pending.add(key);
    RandomAccessFile? reader;
    try {
      final opened = await open();
      reader = opened;
      Future<Uint8List> readAt(int offset, int count) async {
        if (!active()) throw const _Cancelled();
        if (await opened.position() != offset) {
          await opened.setPosition(offset);
        }
        final result = Uint8List(count);
        var done = 0;
        while (done < count) {
          if (!active()) throw const _Cancelled();
          final chunk = await opened.read(min(256 * 1024, count - done));
          if (chunk.isEmpty) throw const _Cancelled();
          result.setRange(done, done + chunk.length, chunk);
          done += chunk.length;
        }
        return result;
      }

      final prefix = await readAt(0, min(length, 64 * 1024));
      Uint8List? index;
      var indexOffset = 0, offset = 0;
      for (var atom = 0; atom < 64 && offset + 8 <= length; atom++) {
        final count = min(16, length - offset);
        final header = offset + count <= prefix.length
            ? Uint8List.sublistView(prefix, offset, offset + count)
            : await readAt(offset, count);
        final data = ByteData.sublistView(header);
        var size = data.getUint32(0);
        final type = String.fromCharCodes(header.sublist(4, 8));
        var headerSize = 8;
        if (size == 1) {
          if (header.length < 16) return;
          size = data.getUint64(8);
          headerSize = 16;
        } else if (size == 0) {
          size = length - offset;
        }
        if (size < headerSize || size > length - offset) return;
        if (type == 'moov') {
          // Reserve room for the prefix too; malformed or huge indexes fall
          // back to the normal gateway without an unbounded allocation.
          if (size > maxEntryBytes - prefix.length ||
              size > maxBytes - prefix.length) {
            return;
          }
          indexOffset = offset;
          index = await readAt(offset, size);
          break;
        }
        offset += size;
      }
      if (index == null || !active() || !await unchanged() || !active()) return;
      final List<CachedFileRange> ranges;
      if (indexOffset <= prefix.length) {
        final merged = Uint8List(max(prefix.length, indexOffset + index.length))
          ..setRange(0, prefix.length, prefix)
          ..setRange(indexOffset, indexOffset + index.length, index);
        ranges = [CachedFileRange(0, merged)];
      } else {
        ranges = [
          CachedFileRange(0, prefix),
          CachedFileRange(indexOffset, index),
        ];
      }
      final bytes = ranges.fold<int>(0, (n, r) => n + r.bytes.length);
      final old = _entries.remove(key);
      if (old != null) _bytes -= old.bytes;
      for (final k in _entries.keys.toList()) {
        if (!_entries[k]!.expires.isAfter(_now())) {
          _bytes -= _entries.remove(k)!.bytes;
        }
      }
      while (_bytes + bytes > maxBytes && _entries.isNotEmpty) {
        _bytes -= _entries.remove(_entries.keys.first)!.bytes;
      }
      if (bytes <= maxBytes && active()) {
        _entries[key] = _IndexEntry(
          version,
          List.unmodifiable(ranges),
          bytes,
          _now().add(ttl),
        );
        _bytes += bytes;
      }
    } catch (_) {
      // A speculative read must never prevent ordinary playback.
    } finally {
      try {
        await reader?.close();
      } catch (_) {}
      _pending.remove(key);
    }
  }
}

class _IndexEntry {
  const _IndexEntry(this.version, this.ranges, this.bytes, this.expires);
  final (int, int, int) version;
  final List<CachedFileRange> ranges;
  final int bytes;
  final DateTime expires;
}

class _Cancelled implements Exception {
  const _Cancelled();
}
