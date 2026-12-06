import 'dart:typed_data';

/// Immutable bytes at their original file offsets (never a remuxed file).
class CachedFileRange {
  CachedFileRange(this.offset, Uint8List bytes)
    : bytes = bytes.asUnmodifiableView();

  final int offset;
  final Uint8List bytes;
  int get end => offset + bytes.length;
}
