import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/sources/source_config.dart';

void main() {
  test('parses mixed separators and leading dots', () {
    expect(parseScanExtensions('mp4, .MKV；*.avi  mp4'), ['mp4', 'mkv', 'avi']);
  });
  test('matches by case-insensitive suffix; empty keeps everything', () {
    expect(matchesScanExtension('a.MKV', ['mkv']), isTrue);
    expect(matchesScanExtension('a.srt', ['mkv']), isFalse);
    expect(matchesScanExtension('noext', ['mkv']), isFalse);
    expect(matchesScanExtension('a.srt', const []), isTrue);
  });
  test('always drops dot-prefixed hidden files', () {
    expect(matchesScanExtension('._movie.mp4', ['mp4']), isFalse);
    expect(matchesScanExtension('.DS_Store', const []), isFalse);
    expect(matchesScanExtension('.hidden.mkv', const []), isFalse);
  });
  test('default presets: unique, lower case, no playlists or disc images', () {
    expect(defaultScanExtensions.toSet().length, defaultScanExtensions.length);
    for (final e in defaultScanExtensions) {
      expect(e, e.toLowerCase());
    }
    for (final e in ['pls', 'asx', 'm3u', 'cue', 'strm', 'iso', 'img']) {
      expect(defaultScanExtensions, isNot(contains(e)));
    }
    expect(matchesScanExtension('Concert.DSF', defaultScanExtensions), isTrue);
    expect(matchesScanExtension('show.wtv', defaultScanExtensions), isTrue);
    expect(matchesScanExtension('Show.DVR-MS', defaultScanExtensions), isTrue);
    expect(matchesScanExtension('song.mp+', defaultScanExtensions), isTrue);
    for (final suffix in ['266', 'h266', 'vvc', 'H266', 'VVC']) {
      expect(
        matchesScanExtension('movie.$suffix', defaultScanExtensions),
        isTrue,
      );
    }
  });
  test('every default can be saved, with room for custom suffixes', () {
    expect(defaultScanExtensions.every(isValidScanExtension), isTrue);
    expect(defaultScanExtensions.length, lessThan(maxScanExtensions - 50));
    for (final e in ['', '-a', 'a_b', 'a/b', 'A', 'a' * 17]) {
      expect(isValidScanExtension(e), isFalse, reason: e);
    }
  });
}
