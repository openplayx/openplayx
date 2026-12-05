// Standalone debug entry point. Renders the real AppShell with throwaway
// in-memory configuration and library databases, never the user's library.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/presentation/shell/app_shell.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/storage/app_directories.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/foundations/theme/system_ui.dart';

// Keep screenshot preferences fixed; there is no signed-in account in this demo.
class _PromoAppearance extends AppThemeController {
  _PromoAppearance(String language)
    : super(initialMode: ThemeMode.dark, initialLanguage: language);
  @override
  void bindSpace(SpaceModel sync) {}
}

Future<void> main() async {
  try {
    await _run();
  } catch (error) {
    debugPrint(
      'OPX_PROMO_ERROR ${base64.encode(utf8.encode('$error'))}',
      wrapWidth: null,
    );
    rethrow;
  }
}

Future<void> _run() async {
  if (kReleaseMode) throw StateError('Promo entry point is debug only');
  WidgetsFlutterBinding.ensureInitialized();
  await AppExperience.initialize();
  await enableEdgeToEdge();
  const locale = String.fromEnvironment('OPX_PROMO_LOCALE', defaultValue: 'zh');
  const origin = String.fromEnvironment(
    'OPX_PROMO_ORIGIN',
    defaultValue: 'http://127.0.0.1:18765',
  );
  const hero = String.fromEnvironment(
    'OPX_PROMO_HERO',
    defaultValue: 'shawshank',
  );
  final backdropName = hero == 'forrest-gump'
      ? 'forrest-gump-backdrop.jpg'
      : 'shawshank-backdrop-rain.jpg';
  final backdropId = 'promo:$hero:backdrop';
  final client = HttpClient()..maxConnectionsPerHost = 1;
  final response = await (await client.getUrl(
    Uri.parse('$origin/$locale.json'),
  )).close();
  if (response.statusCode != 200) {
    throw StateError('Promo data HTTP ${response.statusCode}');
  }
  final document = jsonDecode(
    await utf8.decoder.bind(response).join(),
  ) as Map<String, dynamic>;
  final movies = document['movies'] as List;
  if (movies.length != 250) throw StateError('Expected 250 movies');
  final featured = movies.cast<Map<String, dynamic>>().firstWhere(
    (row) => hero == 'forrest-gump'
        ? row['id'] == (locale == 'zh' ? '1292720' : 'tt0109830')
        : row['rank'] == 1,
  );
  final featuredId = featured['id'];
  final library = LibraryService(
    sqlite3.openInMemory(),
    startSync: false,
    ownWriter: true,
  );
  final configuration = SourceConfigurationService(library.configuration);
  final sources = SourceManager(configuration: configuration);
  await sources.load();
  final artwork = ArtworkService(sources);
  final cache = Directory('${(await appCacheDirectory()).path}/artwork');
  await cache.create(recursive: true);
  // Import chart art into the normal cache without broadening the production
  // artwork service's remote-host allowlist. All 250 rows remain browsable.
  Future<void> precache(ArtworkDescriptor descriptor) async {
    final posterResponse = await (await client.getUrl(descriptor.remote!))
        .close();
    if (posterResponse.statusCode != 200) {
      throw StateError('Missing artwork ${descriptor.id}');
    }
    final file = File('${cache.path}/${artwork.cacheKey(descriptor)}');
    await posterResponse.pipe(file.openWrite());
  }

  for (final raw in movies) {
    final row = raw as Map<String, dynamic>;
    await precache(
      ArtworkDescriptor(
        id: 'promo:$locale:${row['id']}',
        type: 'poster',
        remote: Uri.parse('$origin/posters/$locale-${row['id']}.jpg'),
      ),
    );
  }
  await precache(
    ArtworkDescriptor(
      id: backdropId,
      type: 'backdrop',
      remote: Uri.parse('$origin/$backdropName'),
    ),
  );
  library.transaction(() {
    for (final raw in movies) {
      final row = raw as Map<String, dynamic>;
      final id = 'promo:$locale:${row['id']}';
      library.db.execute('INSERT INTO media VALUES (?,?)', [id, row['title']]);
      library.db.execute('INSERT INTO memberships VALUES (?,?)', [
        id,
        row['id'] == featuredId
            ? 2000000000000
            : 2000000000000 - (row['rank'] as int) * 1000,
      ]);
      final record = MetadataRecord(
        ref: MetadataRef(
          locale == 'zh' ? 'douban' : 'imdb',
          MediaKind.movie,
          row['id'] as String,
        ),
        language: locale == 'zh' ? 'zh-CN' : 'en',
        fields: {
          'kind': 'movie',
          'title': row['title'],
          'year': row['year'],
          'overview': row['overview'],
          'ratings': {
            locale == 'zh' ? 'douban' : 'imdb': {
              'value': row['rating'],
              'max': 10,
            },
          },
        },
        artwork: [
          ArtworkDescriptor(
            id: id,
            type: 'poster',
            remote: Uri.parse('$origin/posters/$locale-${row['id']}.jpg'),
          ),
          if (row['id'] == featuredId)
            ArtworkDescriptor(
              id: backdropId,
              type: 'backdrop',
              remote: Uri.parse('$origin/$backdropName'),
            ),
        ],
      );
      library.metadata.ensure(id);
      library.metadata.apply(
        id,
        record,
        sourceKey: 'promo',
        authority: 200,
        expectedRevision: 0,
        operationId: id,
        select: true,
        userConfirmed: true,
      );
    }
  });
  final appearance = _PromoAppearance(locale == 'zh' ? 'zh-Hans' : 'en');
  final boundary = GlobalKey();
  runApp(
    RepaintBoundary(
      key: boundary,
      child: OpenPlayXApp(
        appearance: appearance,
        home: AppShell(library: library, sources: sources),
      ),
    ),
  );
  // Let AppShell initialize and native/layout transitions finish before capture.
  await Future<void>.delayed(const Duration(seconds: 12));
  await WidgetsBinding.instance.endOfFrame;
  final render =
      boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final image = await render.toImage(pixelRatio: 2);
  final png = (await image.toByteData(format: ui.ImageByteFormat.png))!;
  final output = File(
    '${Directory.systemTemp.path}/openplayx-promo-$locale.png',
  );
  await output.writeAsBytes(png.buffer.asUint8List());
  image.dispose();
  client.close();
  debugPrint(
    'OPX_PROMO_READY ${base64.encode(utf8.encode(jsonEncode({'path': output.path, 'movies': movies.length, 'locale': locale})))}',
  );
}
