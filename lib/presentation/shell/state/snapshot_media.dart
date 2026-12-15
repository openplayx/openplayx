import 'dart:convert';
import 'dart:io';

import '../../../capabilities/library/library_service.dart';
import '../../../capabilities/sources/source_manager.dart';
import '../../../data/sources/source_config.dart';
import '../../../data/storage/app_directories.dart';

/// Installs the runner's synthetic media in the temporary snapshot profile.
Future<void> prepareSnapshotMedia(
  LibraryService library,
  SourceManager sources,
  Map<String, String> fixture,
) async {
  final root = Directory(
    '${(await appSupportDirectory()).path}/snapshot-media',
  );
  final movie = Directory('${root.path}/Sample Film (2025)');
  final series = Directory('${root.path}/Sample Series (2025)');
  final season = Directory('${series.path}/Season 01');
  await movie.create(recursive: true);
  await season.create(recursive: true);

  final video = base64Decode(fixture['sample.mp4']!);
  final moviePoster = base64Decode(fixture['movie.jpg']!);
  final seriesPoster = base64Decode(fixture['series.jpg']!);
  await Future.wait([
    File('${movie.path}/Sample Film (2025).mp4').writeAsBytes(video),
    File('${movie.path}/poster.jpg').writeAsBytes(moviePoster),
    File('${movie.path}/movie.nfo').writeAsString('''
<movie>
  <title>Sample Film</title>
  <year>2025</year>
  <plot>A short test clip for the OpenPlayX screenshot library.</plot>
</movie>
'''),
    File('${series.path}/poster.jpg').writeAsBytes(seriesPoster),
    File('${series.path}/tvshow.nfo').writeAsString('''
<tvshow>
  <title>Sample Series</title>
  <year>2025</year>
  <plot>A sample series for testing the episode list and player.</plot>
</tvshow>
'''),
    for (final (index, title) in [
      'First Episode',
      'Second Episode',
    ].indexed) ...[
      File('${season.path}/Sample Series S01E0${index + 1}.mp4')
          .writeAsBytes(video),
      File('${season.path}/Sample Series S01E0${index + 1}.nfo')
          .writeAsString('''
<episodedetails>
  <title>$title</title>
  <showtitle>Sample Series</showtitle>
  <season>1</season>
  <episode>${index + 1}</episode>
</episodedetails>
'''),
    ],
  ]);

  const sourceId = 'snapshot-media';
  await sources.save(
    SourceConfig(
      id: sourceId,
      name: 'Sample Media',
      kind: SourceKind.local,
      address: root.path,
    ),
    '',
  );
  final binding = await library.addToHomeAsync(sourceId);
  await library.scan(binding, sources);

  // The existing metadata runtime classifies the movie and series from NFO.
  // Wait for both to appear before opening the home page.
  final deadline = DateTime.now().add(const Duration(seconds: 20));
  while (DateTime.now().isBefore(deadline)) {
    if (library
            .query(contentType: 'movie', limit: 1)
            .isNotEmpty &&
        library
            .query(contentType: 'series', limit: 1)
            .isNotEmpty) {
      return;
    }
    await Future<void>.delayed(const Duration(milliseconds: 250));
  }
  throw StateError(
    'sample movie and series did not both appear in the library',
  );
}
