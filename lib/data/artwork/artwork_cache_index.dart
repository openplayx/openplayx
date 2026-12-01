import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:crypto/crypto.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../core/capabilities/metadata_capability.dart';

/// Durable capacity accounting shared by foreground and headless isolates.
/// SQLite serializes publishers; a committed intent repairs a crash between
/// filesystem rename and index commit without enumerating the directory.
abstract final class ArtworkCacheIndex {
  static Future<String> apply(Map<String, Object?> request) async {
    final directory = Directory(request['directory'] as String);
    await directory.parent.create(recursive: true);
    final db = sqlite3.open('${directory.path}.index.sqlite3');
    db.execute('PRAGMA busy_timeout=15000');
    db.execute(
      'CREATE TABLE IF NOT EXISTS capacity(id INTEGER PRIMARY KEY,bytes INTEGER NOT NULL,initialized INTEGER NOT NULL)',
    );
    db.execute('INSERT OR IGNORE INTO capacity VALUES (1,0,0)');
    db.execute(
      'CREATE TABLE IF NOT EXISTS entries(key TEXT PRIMARY KEY,size INTEGER NOT NULL,modified INTEGER NOT NULL)',
    );
    db.execute(
      'CREATE INDEX IF NOT EXISTS artwork_oldest ON entries(modified,key)',
    );
    db.execute(
      'CREATE TABLE IF NOT EXISTS pending(key TEXT PRIMARY KEY,temporary TEXT NOT NULL,size INTEGER NOT NULL,modified INTEGER NOT NULL)',
    );
    db.execute(
      'CREATE TRIGGER IF NOT EXISTS entry_add AFTER INSERT ON entries BEGIN UPDATE capacity SET bytes=bytes+NEW.size; END',
    );
    db.execute(
      'CREATE TRIGGER IF NOT EXISTS entry_remove AFTER DELETE ON entries BEGIN UPDATE capacity SET bytes=bytes-OLD.size; END',
    );
    db.execute(
      'CREATE TRIGGER IF NOT EXISTS entry_update AFTER UPDATE ON entries BEGIN UPDATE capacity SET bytes=bytes+NEW.size-OLD.size; END',
    );
    Future<void> recover() async {
      for (final row in db.select('SELECT * FROM pending')) {
        await directory.create(recursive: true);
        final target = File('${directory.path}/${row['key']}');
        final temporary = File(row['temporary'] as String);
        if (!await target.exists() && await temporary.exists())
          await temporary.rename(target.path);
        if (await target.exists()) {
          db.execute(
            'INSERT INTO entries VALUES (?,?,?) ON CONFLICT(key) DO UPDATE SET size=excluded.size,modified=excluded.modified',
            [row['key'], row['size'], row['modified']],
          );
        }
        db.execute('DELETE FROM pending WHERE key=?', [row['key']]);
      }
    }

    try {
      db.execute('BEGIN IMMEDIATE');
      await recover();
      if (request['operation'] == 'clear') {
        if (await directory.exists()) await directory.delete(recursive: true);
        db.execute('DELETE FROM entries');
        db.execute('UPDATE capacity SET initialized=1,bytes=0');
        db.execute('COMMIT');
        return 'ok';
      }
      if (request['reconcile'] == true ||
          db.select('SELECT initialized FROM capacity').single['initialized'] ==
              0) {
        db.execute('DELETE FROM entries');
        if (await directory.exists()) {
          await for (final file in directory.list()) {
            if (file is! File || file.path.endsWith('.tmp')) continue;
            final stat = await file.stat();
            db.execute('INSERT INTO entries VALUES (?,?,?)', [
              file.uri.pathSegments.last,
              stat.size,
              stat.modified.millisecondsSinceEpoch,
            ]);
          }
        }
        db.execute('UPDATE capacity SET initialized=1');
      }
      final incoming = request['length'] as int? ?? 0;
      final quota = request['quota'] as int;
      final key = request['key'] as String?;
      if (key != null && await File('${directory.path}/$key').exists()) {
        db.execute('COMMIT');
        return 'ok';
      }
      var total =
          db.select('SELECT bytes FROM capacity').single['bytes'] as int;
      if (total + incoming > quota) {
        Set<String>? retained = (request['retained'] as List?)
            ?.cast<String>()
            .toSet();
        final libraryPath = request['retainedLibrary'] as String?;
        if (retained == null && libraryPath != null && libraryPath.isNotEmpty) {
          final library = sqlite3.open(libraryPath, mode: OpenMode.readOnly)
            ..execute('PRAGMA busy_timeout=5000');
          try {
            final revisions = request['revisions'] as Map;
            retained = {
              for (final row in library.select(
                'SELECT descriptor FROM artwork_selections WHERE locked=1',
              ))
                _key(
                  ArtworkDescriptor.fromJson(
                    jsonDecode(row['descriptor'] as String)
                        as Map<String, dynamic>,
                  ),
                  revisions,
                ),
            };
          } finally {
            library.close();
          }
        }
        if (retained == null) {
          db.execute('COMMIT');
          return 'needsRetained';
        }
        final rows = db.select(
          'SELECT * FROM entries WHERE key NOT IN (SELECT value FROM json_each(?)) ORDER BY modified,key',
          [jsonEncode(retained.toList())],
        );
        // Leave some headroom so a full cache does not run eviction per image.
        final target = (quota * .9).floor();
        for (final row in rows) {
          if (total + incoming <= target) break;
          final file = File('${directory.path}/${row['key']}');
          if (await file.exists()) await file.delete();
          db.execute('DELETE FROM entries WHERE key=?', [row['key']]);
          total -= row['size'] as int;
        }
        if (total + incoming > quota) {
          db.execute('COMMIT');
          return 'quotaExceeded';
        }
      }
      if (key != null) {
        db.execute('INSERT INTO pending VALUES (?,?,?,?)', [
          key,
          request['temporary'],
          incoming,
          DateTime.now().millisecondsSinceEpoch,
        ]);
      }
      db.execute('COMMIT');
      if (key != null) {
        db.execute('BEGIN IMMEDIATE');
        await recover();
        db.execute('COMMIT');
      }
      return 'ok';
    } catch (_) {
      if (!db.autocommit) db.execute('ROLLBACK');
      rethrow;
    } finally {
      db.close();
    }
  }

  static String _key(ArtworkDescriptor art, Map<Object?, Object?> revisions) =>
      sha256
          .convert(
            utf8.encode(
              jsonEncode([
                art.id,
                revisions[art.source?.instanceId],
                art.remote?.toString(),
                art.source?.instanceId,
                art.source?.id,
              ]),
            ),
          )
          .toString();
}

Future<String> runArtworkCacheOperation(Map<String, Object?> request) =>
    Isolate.run(() => ArtworkCacheIndex.apply(request));
