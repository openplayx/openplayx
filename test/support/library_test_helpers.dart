import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/data/library/library_work_executor.dart';

const _testFileSourceName = 'Test library';

/// Puts [media] in the library the way a scan finds it: evidence for it and
/// its files in [fileSource] (by default an enabled test file source), a
/// membership, and queued identification. Idempotent. Returns the file
/// source id.
String addToLibrary(
  LibraryService service,
  String media, {
  String? fileSource,
}) {
  final source =
      fileSource ??
      service
              .fileSources()
              .where((s) => s['name'] == _testFileSourceName)
              .firstOrNull?['id']
          as String? ??
      service.addFileSource('test', name: _testFileSourceName);
  service.transaction(() => _observe(service, source, media));
  return source;
}

/// [addToLibrary] through the library's writer, for a library file whose
/// writer is its isolate.
Future<String> addToLibraryAsync(
  LibraryService service,
  String media, {
  String? fileSource,
}) async {
  final source =
      fileSource ??
      service
              .fileSources()
              .where((s) => s['name'] == _testFileSourceName)
              .firstOrNull?['id']
          as String? ??
      service.addFileSource('test', name: _testFileSourceName);
  await service.write(_observeOnWriter, (source, media));
  return source;
}

void _observeOnWriter(LibraryWriteScope scope, (String, String) a) =>
    _observe(scope.get<LibraryService>(), a.$1, a.$2);

void _observe(LibraryService service, String source, String media) {
  final repository = service.repository;
  for (final row in service.db.select(
    'SELECT id FROM resources WHERE media_id=?',
    [media],
  )) {
    repository.observeResource(source, row['id'] as String, 'test');
  }
  repository.observeMedia(source, media);
  repository.observeMembership(media, DateTime.now().millisecondsSinceEpoch);
  repository.queueMetadata(media);
}
