import 'dart:io';
import 'dart:isolate';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/artwork/artwork_cache_index.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  test('independent publishers share a durable capacity budget and recover rename intents', () async {
    final root = Directory.systemTemp.createTempSync('artwork-index-');
    addTearDown(() => root.deleteSync(recursive: true));
    final cache = Directory('${root.path}/cache')..createSync();
    await Future.wait([
      for (var i = 0; i < 8; i++)
        (() async {
          final temporary = File('${root.path}/image-$i.tmp')
            ..writeAsBytesSync(List.filled(160, i));
          final request = <String, Object?>{
            'directory': cache.path,
            'quota': 500,
            'key': 'key-$i',
            'temporary': temporary.path,
            'length': 160,
            'retained': <String>[],
          };
          expect(
            await Isolate.run(() => ArtworkCacheIndex.apply(request)),
            'ok',
          );
        })(),
    ]);
    final files = cache.listSync().whereType<File>().toList();
    expect(
      files.fold<int>(0, (n, f) => n + f.lengthSync()),
      lessThanOrEqualTo(500),
    );
    final db = sqlite3.open('${cache.path}.index.sqlite3');
    expect(
      db.select('SELECT bytes FROM capacity').single['bytes'],
      files.fold<int>(0, (n, f) => n + f.lengthSync()),
    );
    final pending = File('${root.path}/late.tmp')
      ..writeAsBytesSync(List.filled(160, 9));
    db.execute('INSERT INTO pending VALUES (?,?,?,?)', [
      'late',
      pending.path,
      160,
      DateTime.now().millisecondsSinceEpoch,
    ]);
    db.close();
    await Isolate.run(
      () => ArtworkCacheIndex.apply({
        'directory': cache.path,
        'quota': 500,
        'retained': <String>[],
      }),
    );
    expect(File('${cache.path}/late').existsSync(), isTrue);
    final reopened = sqlite3.open('${cache.path}.index.sqlite3');
    expect(reopened.select('SELECT * FROM pending'), isEmpty);
    expect(
      reopened.select('SELECT bytes FROM capacity').single['bytes'],
      lessThanOrEqualTo(500),
    );
    reopened.close();
  });
}
