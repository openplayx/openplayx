import 'dart:io';

import '../../core/capabilities/source_capability.dart';
import '../../data/library/library_work_executor.dart';
import '../../data/storage/app_directories.dart';
import '../library/library_service.dart';
import '../speech/recognized_subtitles.dart';
import 'opensubtitles_service.dart';

/// Persists downloaded online subtitles inside the app's library data
/// directory (`<appSupportDirectory>/subtitles/online/`) and binds them to the
/// media resource in `library.sqlite3` (`media_artifacts` + `subtitle_bindings`)
/// so they survive restarts and appear automatically when reopening the media.
class OnlineSubtitleStore {
  const OnlineSubtitleStore._();

  static const backendId = 'opensubtitles';

  static String _taskId(int fileId) => '$backendId:$fileId';

  /// Returns a previously downloaded subtitle for ([ref], [fileId]) if its
  /// local file still exists, avoiding duplicate downloads and quota usage.
  static RecognizedSubtitle? findExisting(
    LibraryService library,
    ResourceRef ref,
    int fileId,
  ) {
    final rows = library.db.select(
      '''SELECT b.*, a.path FROM subtitle_bindings b
         JOIN media_artifacts a ON a.id = b.subtitle_artifact_id
         WHERE b.resource_source=? AND b.resource_item=? AND b.task_id=?
         ORDER BY b.created DESC LIMIT 1''',
      [ref.instanceId, ref.id, _taskId(fileId)],
    );
    if (rows.isEmpty) return null;
    final r = rows.first;
    final path = r['path'] as String;
    if (!File(path).existsSync()) return null;
    return RecognizedSubtitle(
      bindingId: r['id'] as String,
      path: path,
      format: r['format'] as String,
      language: r['language'] as String?,
      partial: r['partial'] == 1,
      rangeStartMs: r['range_start_ms'] as int,
      rangeEndMs: r['range_end_ms'] as int,
      backend: r['backend'] as String?,
      modelId: r['model_id'] as String?,
      created: DateTime.fromMillisecondsSinceEpoch(r['created'] as int),
    );
  }

  /// Writes [bytes] into `<rootDir>/subtitles/online/` and records the
  /// artifact + binding in [library].
  static Future<RecognizedSubtitle> save({
    required LibraryService library,
    required ResourceRef ref,
    required OpenSubtitlesResult item,
    required OpenSubtitlesDownload download,
    required List<int> bytes,
    Directory? rootDir,
  }) async {
    final baseDir = rootDir ?? await appSupportDirectory();
    final dir = Directory('${baseDir.path}/subtitles/online');
    await dir.create(recursive: true);

    final safeName = OpenSubtitlesTransport.sanitizeFileName(
      download.fileName.isNotEmpty ? download.fileName : item.fileName,
    );
    final ext = _extensionOf(safeName);
    final now = DateTime.now().millisecondsSinceEpoch;
    final fileName = 'os_${item.fileId}_$safeName';
    final file = File('${dir.path}/$fileName');
    final tmp = File('${file.path}.tmp.$now');
    await tmp.writeAsBytes(bytes, flush: true);
    await tmp.rename(file.path);

    final taskId = _taskId(item.fileId);
    final artifactId = 'art_os_${item.fileId}_$now';
    final bindingId = 'sub_os_${item.fileId}_$now';
    final language = item.language.trim().isEmpty ? null : item.language.trim();
    final label = item.displayTitle;

    await library.writer.write(LibraryStatements.all, [
      (
        'INSERT INTO media_artifacts VALUES (?,?,?,?,?,?,?)',
        [
          artifactId,
          taskId,
          'subtitle',
          file.path,
          label,
          bytes.length,
          now,
        ],
      ),
      (
        '''INSERT INTO subtitle_bindings (id,task_id,subtitle_artifact_id,
           transcript_artifact_id,resource_source,resource_item,fingerprint,
           track_index,range_start_ms,range_end_ms,partial,language,backend,
           model_id,model_revision,preset_revision,format,created)
           VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)''',
        [
          bindingId,
          taskId,
          artifactId,
          null,
          ref.instanceId,
          ref.id,
          null,
          null,
          0,
          0,
          0,
          language,
          backendId,
          label,
          null,
          null,
          ext,
          now,
        ],
      ),
    ]);

    return RecognizedSubtitle(
      bindingId: bindingId,
      path: file.path,
      format: ext,
      language: language,
      partial: false,
      rangeStartMs: 0,
      rangeEndMs: 0,
      backend: backendId,
      modelId: label,
      created: DateTime.fromMillisecondsSinceEpoch(now),
    );
  }

  static String _extensionOf(String fileName) {
    final dot = fileName.lastIndexOf('.');
    if (dot < 0 || dot == fileName.length - 1) return 'srt';
    return fileName.substring(dot + 1).toLowerCase();
  }
}
