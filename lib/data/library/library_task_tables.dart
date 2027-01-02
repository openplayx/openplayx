import 'package:sqlite3/sqlite3.dart';

/// Tables of the library's task services: media processing, subtitle
/// generation, assistant conversations and external file transfers.
///
/// They are created with the rest of the library schema, by the connection
/// that writes, so a service that only reads never has to create them.
abstract final class LibraryTaskTables {
  static void ensure(Database db) {
    db.execute('''CREATE TABLE IF NOT EXISTS processing_tasks (
      id TEXT PRIMARY KEY, operation TEXT NOT NULL, preset_id TEXT NOT NULL,
      preset_revision INTEGER NOT NULL, resource_source TEXT NOT NULL,
      resource_item TEXT NOT NULL, resource_name TEXT NOT NULL,
      params TEXT NOT NULL, state TEXT NOT NULL, error TEXT, reason TEXT,
      processed_ms INTEGER NOT NULL DEFAULT 0, total_ms INTEGER,
      output TEXT, artifact_id TEXT, attempt_of TEXT,
      created INTEGER NOT NULL, updated INTEGER NOT NULL)''');
    db.execute('''CREATE TABLE IF NOT EXISTS media_artifacts (
      id TEXT PRIMARY KEY, task_id TEXT NOT NULL, kind TEXT NOT NULL,
      path TEXT NOT NULL, name TEXT NOT NULL, bytes INTEGER NOT NULL,
      created INTEGER NOT NULL)''');
    db.execute('''CREATE TABLE IF NOT EXISTS transcription_tasks (
      id TEXT PRIMARY KEY, caller TEXT NOT NULL, transcribe INTEGER NOT NULL,
      resource_source TEXT NOT NULL, resource_item TEXT NOT NULL,
      resource_name TEXT NOT NULL, fingerprint TEXT, track_ref TEXT,
      track_index INTEGER, range_start_ms INTEGER NOT NULL, range_end_ms INTEGER,
      whole INTEGER NOT NULL DEFAULT 0, backend_id TEXT, backend_kind TEXT,
      model_id TEXT, model_revision TEXT, engine_version TEXT, language TEXT,
      state TEXT NOT NULL, stage TEXT, error TEXT, stage_ms TEXT,
      extract_task_id TEXT, audio_artifact_id TEXT, audio_sha256 TEXT,
      audio_owned INTEGER NOT NULL DEFAULT 0, remote_job_id TEXT,
      remote_cleanup TEXT, transcript_path TEXT, cache_key TEXT, request_key TEXT,
      transcript_artifact_id TEXT, subtitle_artifact_id TEXT,
      created INTEGER NOT NULL, updated INTEGER NOT NULL)''');
    db.execute('''CREATE TABLE IF NOT EXISTS subtitle_bindings (
      id TEXT PRIMARY KEY, task_id TEXT NOT NULL, subtitle_artifact_id TEXT NOT NULL,
      transcript_artifact_id TEXT, resource_source TEXT NOT NULL,
      resource_item TEXT NOT NULL, fingerprint TEXT, track_index INTEGER,
      range_start_ms INTEGER NOT NULL, range_end_ms INTEGER NOT NULL,
      partial INTEGER NOT NULL, language TEXT, backend TEXT, model_id TEXT,
      model_revision TEXT, preset_revision INTEGER, format TEXT NOT NULL,
      created INTEGER NOT NULL)''');
    db.execute(
      'CREATE TABLE IF NOT EXISTS assistant_operations (id TEXT PRIMARY KEY, result TEXT NOT NULL)',
    );
    db.execute('''CREATE TABLE IF NOT EXISTS assistant_turns (
      id TEXT PRIMARY KEY, status TEXT NOT NULL, messages TEXT NOT NULL,
      error TEXT, tokens INTEGER, created INTEGER NOT NULL)''');
    db.execute(
      'CREATE TABLE IF NOT EXISTS assistant_conversations (id TEXT PRIMARY KEY, title TEXT NOT NULL, created INTEGER NOT NULL)',
    );
    db.execute(
      'CREATE TABLE IF NOT EXISTS assistant_chat_state (key TEXT PRIMARY KEY, value TEXT NOT NULL)',
    );
    db.execute(
      'CREATE TABLE IF NOT EXISTS external_file_tasks '
      '(id TEXT PRIMARY KEY, data TEXT NOT NULL)',
    );
    db.execute(
      'CREATE TABLE IF NOT EXISTS remote_downloads '
      '(id TEXT PRIMARY KEY, data TEXT NOT NULL)',
    );
    if (!db
        .select('PRAGMA table_info(assistant_turns)')
        .any((r) => r['name'] == 'conversation_id')) {
      db.execute(
        "ALTER TABLE assistant_turns ADD COLUMN conversation_id TEXT NOT NULL DEFAULT 'legacy'",
      );
    }
  }
}
