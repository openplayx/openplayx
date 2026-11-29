import 'package:sqlite3/sqlite3.dart';

/// Rebuildable, additive indexes and change tracking. All updates share the
/// writer's transaction, including writes from the background engine.
abstract final class LibraryPerformanceSchema {
  static void initialize(Database db) {
    final legacySearchTrigger = db
        .select(
          "SELECT 1 FROM sqlite_master WHERE type='trigger' AND name='library_search_add'",
        )
        .isNotEmpty;
    db.execute('DROP TRIGGER IF EXISTS library_search_add');
    final searchFresh = db
        .select("SELECT 1 FROM sqlite_master WHERE name='library_search'")
        .isEmpty;
    db.execute(
      "CREATE VIRTUAL TABLE IF NOT EXISTS library_search USING fts5(title,content='media',content_rowid='rowid',tokenize='trigram')",
    );
    db.execute(
      "CREATE TRIGGER IF NOT EXISTS library_search_insert AFTER INSERT ON media BEGIN INSERT INTO library_search(rowid,title) VALUES (NEW.rowid,NEW.title); END",
    );
    db.execute(
      "CREATE TRIGGER IF NOT EXISTS library_search_delete AFTER DELETE ON media BEGIN INSERT INTO library_search(library_search,rowid,title) VALUES ('delete',OLD.rowid,OLD.title); END",
    );
    db.execute(
      "CREATE TRIGGER IF NOT EXISTS library_search_update AFTER UPDATE OF title ON media WHEN OLD.title IS NOT NEW.title BEGIN INSERT INTO library_search(library_search,rowid,title) VALUES ('delete',OLD.rowid,OLD.title); INSERT INTO library_search(rowid,title) VALUES (NEW.rowid,NEW.title); END",
    );
    if (searchFresh || legacySearchTrigger)
      db.execute(
        "INSERT INTO library_search(library_search) VALUES ('rebuild')",
      );
    db.execute(
      'CREATE TABLE IF NOT EXISTS library_instance (id INTEGER PRIMARY KEY CHECK(id=1),value TEXT NOT NULL)',
    );
    db.execute(
      'INSERT OR IGNORE INTO library_instance VALUES (1,lower(hex(randomblob(16))))',
    );
    db.execute(
      'CREATE TABLE IF NOT EXISTS metadata_dirty (media_id TEXT PRIMARY KEY)',
    );
    db.execute(
      'CREATE TABLE IF NOT EXISTS library_revision (domain TEXT PRIMARY KEY, revision INTEGER NOT NULL)',
    );
    for (final domain in [
      'catalog',
      'listing',
      'listing_structure',
      'progress',
      'projection',
    ]) {
      db.execute('INSERT OR IGNORE INTO library_revision VALUES (?,0)', [
        domain,
      ]);
    }
    db.execute(
      'CREATE TABLE IF NOT EXISTS sync_catalog_projection (account TEXT,scope TEXT,resource_uid TEXT,signature TEXT NOT NULL,PRIMARY KEY(account,scope,resource_uid))',
    );
    db.execute(
      'CREATE TABLE IF NOT EXISTS sync_resource_changes (resource_id TEXT PRIMARY KEY,revision INTEGER NOT NULL)',
    );
    final fresh = db
        .select("SELECT 1 FROM sqlite_master WHERE name='library_display'")
        .isEmpty;
    db.execute(
      """CREATE TABLE IF NOT EXISTS library_display (
      media_id TEXT PRIMARY KEY,title TEXT NOT NULL,added_at INTEGER NOT NULL,
      version_group TEXT NOT NULL,kind TEXT NOT NULL,year INTEGER,fields TEXT)""",
    );
    String display(String id) => """INSERT OR REPLACE INTO library_display
      SELECT m.id,m.title,lm.added_at,
      COALESCE(CASE WHEN json_extract(ms.association,'\$.kind') IN ('movie','episode') THEN
        json_extract(ms.association,'\$.provider')||':'||json_extract(ms.association,'\$.kind')||':'||json_extract(ms.association,'\$.id') END,m.id),
      COALESCE(json_extract(mp.fields,'\$.kind'),(SELECT kind FROM source_media WHERE media_id=m.id LIMIT 1),'video'),
      COALESCE(json_extract(mp.fields,'\$.year'),(SELECT year FROM source_media WHERE media_id=m.id LIMIT 1)),COALESCE(mp.fields,json_object('title',m.title))
      FROM media m JOIN memberships lm ON lm.media_id=m.id
      LEFT JOIN metadata_state ms ON ms.media_id=m.id
      LEFT JOIN metadata_projection mp ON mp.media_id=m.id WHERE m.id=$id;""";
    if (fresh) {
      db.execute(display('m.id'));
      db.execute(
        'INSERT OR IGNORE INTO sync_resource_changes SELECT id,1 FROM resources',
      );
      db.execute(
        "UPDATE library_revision SET revision=MAX(revision,1) WHERE domain='catalog'",
      );
    }
    db.execute(
      "CREATE INDEX IF NOT EXISTS metadata_identity_group ON metadata_state(json_extract(association,'\$.provider')||':'||json_extract(association,'\$.kind')||':'||json_extract(association,'\$.id')) WHERE json_extract(association,'\$.kind') IN ('movie','episode')",
    );
    db.execute(
      'CREATE INDEX IF NOT EXISTS sync_resource_revision ON sync_resource_changes(revision,resource_id)',
    );
    for (final event in ['UPDATE', 'DELETE']) {
      db.execute(
        "CREATE TRIGGER IF NOT EXISTS invalidate_sync_evidence_$event AFTER $event ON evidence BEGIN DELETE FROM sync_catalog_projection WHERE scope=OLD.file_source_id; UPDATE library_revision SET revision=revision+1 WHERE domain='projection'; END",
      );
    }
    for (final table in ['resources', 'resource_locators', 'memberships']) {
      db.execute(
        "CREATE TRIGGER IF NOT EXISTS invalidate_sync_${table}_DELETE AFTER DELETE ON $table BEGIN DELETE FROM sync_catalog_projection; UPDATE library_revision SET revision=revision+1 WHERE domain='projection'; END",
      );
    }
    db.execute(
      'CREATE INDEX IF NOT EXISTS library_display_order ON library_display(added_at DESC,media_id)',
    );
    db.execute(
      'CREATE INDEX IF NOT EXISTS library_display_kind ON library_display(kind,added_at DESC,media_id)',
    );
    db.execute(
      'CREATE INDEX IF NOT EXISTS library_display_year ON library_display(year,added_at DESC,media_id)',
    );
    db.execute(
      'CREATE INDEX IF NOT EXISTS library_display_group ON library_display(version_group,added_at,media_id)',
    );
    db.execute(
      'CREATE TABLE IF NOT EXISTS library_changes (media_id TEXT PRIMARY KEY,revision INTEGER NOT NULL,structural_revision INTEGER NOT NULL)',
    );
    db.execute(
      'CREATE INDEX IF NOT EXISTS library_changes_revision ON library_changes(revision)',
    );
    for (final table in [
      'media',
      'memberships',
      'resources',
      'resource_locators',
      'evidence',
      'source_media',
      'metadata_state',
      'metadata_projection',
      'metadata_relations',
      'artwork_selections',
      'progress',
      'account_progress',
    ]) {
      for (final event in ['INSERT', 'UPDATE', 'DELETE']) {
        final ref = event == 'DELETE' ? 'OLD' : 'NEW';
        final domain = ['progress', 'account_progress'].contains(table)
            ? 'progress'
            : 'listing';
        var body =
            "UPDATE library_revision SET revision=revision+1 WHERE domain='$domain';";
        if (domain == 'listing') {
          final structural =
              table == 'artwork_selections' ||
                  (table == 'media' && event == 'UPDATE')
              ? '0'
              : table == 'metadata_projection' && event == 'UPDATE'
              ? "(json_extract(OLD.fields,'\$.kind') IS NOT json_extract(NEW.fields,'\$.kind') OR json_extract(OLD.fields,'\$.year') IS NOT json_extract(NEW.fields,'\$.year'))"
              : '1';
          body +=
              "UPDATE library_revision SET revision=revision+1 WHERE domain='listing_structure' AND $structural;";
          final ids = table == 'media'
              ? 'SELECT $ref.id AS id'
              : [
                  'resources',
                  'memberships',
                  'metadata_state',
                  'metadata_projection',
                  'source_media',
                  'artwork_selections',
                ].contains(table)
              ? 'SELECT $ref.media_id AS id'
              : table == 'metadata_relations'
              ? 'SELECT $ref.parent_id AS id UNION SELECT $ref.child_id AS id'
              : 'SELECT media_id AS id FROM resources WHERE id=$ref.resource_id';
          body +=
              "INSERT INTO library_changes SELECT id,(SELECT revision FROM library_revision WHERE domain='listing'),CASE WHEN $structural THEN (SELECT revision FROM library_revision WHERE domain='listing') ELSE 0 END FROM ($ids) WHERE 1 ON CONFLICT(media_id) DO UPDATE SET revision=excluded.revision,structural_revision=MAX(structural_revision,excluded.structural_revision);";
        }
        if ([
          'media',
          'memberships',
          'metadata_state',
          'metadata_projection',
          'source_media',
        ].contains(table)) {
          final id = table == 'media' ? '$ref.id' : '$ref.media_id';
          body += 'DELETE FROM library_display WHERE media_id=$id;';
          if (!(event == 'DELETE' &&
              ['media', 'memberships'].contains(table))) {
            body += display(id);
          }
        }
        if (['memberships', 'resources', 'metadata_state'].contains(table)) {
          body +=
              'INSERT OR IGNORE INTO metadata_dirty VALUES ($ref.media_id);';
        }
        if (table == 'resource_locators') {
          body +=
              'INSERT OR IGNORE INTO metadata_dirty SELECT media_id FROM resources WHERE id=$ref.resource_id;';
        }
        if ([
          'resources',
          'resource_locators',
          'metadata_state',
        ].contains(table)) {
          final select = table == 'resources'
              ? 'SELECT $ref.id'
              : table == 'resource_locators'
              ? 'SELECT $ref.resource_id'
              : 'SELECT id FROM resources WHERE media_id=$ref.media_id';
          body += "UPDATE library_revision SET revision=revision+1 WHERE domain='catalog';";
          body +=
              "INSERT OR REPLACE INTO sync_resource_changes SELECT id,(SELECT revision FROM library_revision WHERE domain='catalog') FROM resources WHERE id IN ($select);";
        }
        // Ordinary metadata job bookkeeping does not invalidate file inputs.
        final condition = table == 'metadata_state' && event == 'UPDATE'
            ? ' WHEN OLD.association IS NOT NEW.association'
            : table == 'resources' && event == 'UPDATE'
            ? ' WHEN OLD.media_id IS NOT NEW.media_id OR OLD.source IS NOT NEW.source OR OLD.item IS NOT NEW.item OR OLD.name IS NOT NEW.name OR OLD.size IS NOT NEW.size'
            : table == 'media' && event == 'UPDATE'
            ? ' WHEN OLD.title IS NOT NEW.title'
            : table == 'metadata_projection' && event == 'UPDATE'
            ? ' WHEN OLD.fields IS NOT NEW.fields'
            : table == 'evidence' && event == 'UPDATE'
            ? ' WHEN OLD.available IS NOT NEW.available OR OLD.file_source_id IS NOT NEW.file_source_id OR OLD.resource_id IS NOT NEW.resource_id'
            : '';
        db.execute(
          'CREATE TRIGGER IF NOT EXISTS perf_${table}_$event AFTER $event ON $table$condition BEGIN $body END',
        );
      }
    }
  }
}
