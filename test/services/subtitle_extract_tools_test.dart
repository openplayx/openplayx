// The Agent flow for embedded subtitles against the real in-process bridge:
// media_probe → media_extract_subtitle → media_read_subtitle.
// Built by ../ffmpeg-package/tool/build_host_lib.sh (skipped when absent);
// OPX_FFMPEG_LIBRARY points it at the library of a packaged App instead.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/assistant/plugins/media_processing/media_processing_tools.dart';
import 'package:openplayx/assistant/plugins/tools/tool_registry.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/media_processing/media_processing_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/core/models/text_model.dart';
import 'package:openplayx_ffmpeg/openplayx_ffmpeg.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  final ext = Platform.isMacOS ? 'dylib' : 'so';
  final lib =
      Platform.environment['OPX_FFMPEG_LIBRARY'] ??
      File('../ffmpeg-package/build/host/libopenplayx_ffmpeg.$ext')
          .absolute
          .path;
  final skip = File(lib).existsSync() ? null : 'build the host FFmpeg bridge';
  late Directory root;
  late LibraryService library;
  late SourceManager sources;
  late MediaProcessingService service;
  late ToolGateway gateway;
  var calls = 0;

  setUp(() {
    root = Directory.systemTemp.createTempSync('opx_subtitle_tools');
    library = LibraryService(sqlite3.openInMemory());
    sources = SourceManager();
    service = MediaProcessingService(
      db: library.db,
      sources: sources,
      root: Future.value(root),
      processor: MediaProcessor(
        libraryPath: lib,
        pollInterval: const Duration(milliseconds: 20),
      ),
    );
    final registry = ToolRegistry();
    MediaProcessingTools(
      registry: registry,
      service: service,
      library: library,
      sources: sources,
      entryForReference: (_) => null,
    );
    gateway = ToolGateway(registry);
  });
  tearDown(() {
    service.dispose();
    library.close();
    root.deleteSync(recursive: true);
  });

  Future<ToolResult> call(String name, Map<String, dynamic> args) =>
      gateway.invoke(
        turn: 't',
        call: ModelToolCall('c${calls++}', name, jsonEncode(args)),
        allowed: {
          'media_probe',
          'media_extract_subtitle',
          'media_read_subtitle',
        },
        active: () => true,
        confirm: (_, _) async => true,
      );

  /// Extracts the only subtitle of a fixture; its track as probed, the
  /// artifact reference and the exported file.
  Future<(Map<String, dynamic>, String, File)> extract(String fixture) async {
    final input = File('../ffmpeg-package/test/fixtures/$fixture')
        .absolute
        .path;
    final entry = library.register(
      SourceEntry(ResourceRef('@local', input), fixture, isFolder: false),
    );
    final resource = library.resources(entry).single['id'] as String;
    final probe = await call('media_probe', {'resource_ref': resource});
    expect(probe.status, 'success', reason: probe.error);
    final track = (probe.data['tracks'] as List)
        .cast<Map<String, dynamic>>()
        .singleWhere((t) => t['type'] == 'subtitle');
    final submitted = await call('media_extract_subtitle', {
      'resource_ref': resource,
      'preset_id': 'subtitle.extract',
      'preset_revision': 1,
      'subtitle_track_ref': track['track_ref'],
    });
    expect(submitted.status, 'success', reason: submitted.error);
    final id = submitted.data['task_id'] as String;
    var task = service.task(id)!;
    for (var i = 0; i < 500 && task['status'] != 'succeeded'; i++) {
      expect(task['status'], isNot('failed'), reason: '$task');
      await Future<void>.delayed(const Duration(milliseconds: 20));
      task = service.task(id)!;
    }
    expect(task['status'], 'succeeded', reason: '$task');
    final artifact = task['artifact'] as Map<String, dynamic>;
    expect(artifact['kind'], 'subtitle');
    final reference = artifact['artifact_ref'] as String;
    return (track, reference, File(service.artifactPath(reference)!));
  }

  for (final container in ['mkv', 'mp4']) {
    test('the text of an $container subtitle reaches the Agent', () async {
      final (track, artifact, file) = await extract(
        'embedded-subtitles.$container',
      );
      expect(track['language'], 'zho');
      expect(track['default'], isTrue);
      expect(track['forced'], isTrue);
      if (container == 'mkv') expect(track['title'], 'Mixed text');
      expect(file.path, endsWith('.srt'));

      final read = await call('media_read_subtitle', {
        'artifact_ref': artifact,
      });
      expect(read.status, 'success', reason: read.error);
      final text = read.data['text'] as String;
      expect(text, contains('Hello 世界'));
      expect(text, contains('00:00:02,100 --> 00:00:02,800'));
      expect(text, contains('Last cue'));
    }, skip: skip);
  }

  test('an ASS subtitle keeps its styles and times', () async {
    final (_, artifact, file) = await extract('embedded.ass');
    expect(file.path, endsWith('.ass'));
    final read = await call('media_read_subtitle', {'artifact_ref': artifact});
    expect(read.status, 'success', reason: read.error);
    List<String> rows(String text, String kind) => [
      for (final line in const LineSplitter().convert(text))
        if (line.startsWith(kind)) line.trim(),
    ];
    final source = File('../ffmpeg-package/test/fixtures/embedded.ass')
        .readAsStringSync();
    final text = read.data['text'] as String;
    expect(rows(source, 'Style:'), isNotEmpty);
    expect(rows(text, 'Style:'), rows(source, 'Style:'));
    expect(rows(text, 'Dialogue:'), rows(source, 'Dialogue:'));
  }, skip: skip);

  for (final (fixture, extension) in [
    ('embedded-pgs.mks', '.sup'),
    ('embedded-dvdsub.mks', '.zip'),
    ('embedded-ass-font.mks', '.mks'),
  ]) {
    test('$fixture is exported as $extension, not read as text', () async {
      final (_, artifact, file) = await extract(fixture);
      expect(file.path, endsWith(extension));
      expect(file.lengthSync(), greaterThan(0));
      if (extension == '.sup') {
        expect(file.readAsBytesSync().take(2), ascii.encode('PG'));
      }
      final read = await call('media_read_subtitle', {
        'artifact_ref': artifact,
      });
      expect(read.error, 'presetIncompatible:bitmap_or_bundled_subtitle');
    }, skip: skip);
  }
}
