import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/shared/foundations/theme/app_palette.dart';
import 'package:sqlite3/sqlite3.dart';

// Only the external file listing is simulated. Configuration, scanning,
// library commands, preferences and persistence use the production services.
class _LocalSources extends SourceManager {
  _LocalSources(this.configuration) : super(configuration: configuration);

  @override
  final SourceConfigurationService configuration;

  @override
  List<SourceConfig> get configs => configuration.load();
  @override
  Future<void> load() async {}
  @override
  Future<void> reload() async {}
  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) async =>
      BrowseResult([
        SourceEntry(
          ResourceRef(id, '/movies/Film.mp4'),
          'Film.mp4',
          isFolder: false,
          size: 1024,
        ),
      ]);
}

class _OfflineClient implements HttpClient {
  int requests = 0;

  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) async {
    requests++;
    throw const SocketException('offline');
  }

  @override
  void close({bool force = false}) {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void _expectLocalOnly(LibraryService library) {
  final config = library.configuration;
  expect(ConfigurationDatabase.dataAccount(config), isNull);
  expect(ConfigurationDatabase.remoteSpaceId(config), isNull);
  expect(
    ConfigurationDatabase.dataOwner(config),
    ConfigurationDatabase.localOwner,
  );
  expect(library.repository.activeAccount, ConfigurationDatabase.localOwner);
  expect(library.space.accountId, isNull);
  expect(library.space.spaceId, isNull);
  expect(library.space.enabled, isFalse);
  expect(library.space.pendingCount, 0);
  expect(
    config
        .select("SELECT DISTINCT owner_id FROM settings WHERE scope='user'")
        .map((row) => row['owner_id']),
    [ConfigurationDatabase.localOwner],
  );
  expect(
    config
        .select('SELECT DISTINCT owner FROM plugin_instance_configs')
        .map((row) => row['owner']),
    [ConfigurationDatabase.localOwner],
  );
  for (final table in ['account_progress', 'account_subtitle_choices']) {
    expect(
      library.db
          .select('SELECT DISTINCT account_id FROM $table')
          .map((row) => row['account_id']),
      [ConfigurationDatabase.localOwner],
    );
  }
  expect(config.select('SELECT * FROM account_sync'), isEmpty);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('unregistered local library works offline and survives database reopen', () async {
    final directory = await Directory.systemTemp.createTemp('opx-local-space-');
    addTearDown(() => directory.delete(recursive: true));
    final network = _OfflineClient();

    await HttpOverrides.runZoned(() async {
      LibraryService open() => LibraryService(
        sqlite3.open('${directory.path}/library.sqlite3'),
        configuration: sqlite3.open('${directory.path}/configuration.sqlite3'),
        // Keep this service as the writer so both DB connections can be closed
        // and reopened deterministically. The public async commands still run.
        ownWriter: true,
      );

      var library = open();
      addTearDown(() => library.close());
      var configuration = SourceConfigurationService(library.configuration);
      expect(ConfigurationDatabase.dataAccount(library.configuration), isNull);
      expect(library.fileSources(), isEmpty);
      expect(library.query(), isEmpty);
      configuration.save(
        const SourceConfig(
          id: 'disk',
          name: 'Local movies',
          kind: SourceKind.local,
          address: '/movies',
        ),
        expectedRevision: 0,
      );
      var sources = _LocalSources(configuration);
      addTearDown(() => sources.dispose());
      final scope = await library.addFileSourceAsync('disk', name: 'Movies');
      await library.scan(scope, sources);
      final media = library.query().single['id'] as String;
      final resource = library.playableResources(media).single;
      final session = await library.beginSessionAsync(resource);
      await library.saveProgressAsync(
        resource,
        session,
        const Duration(seconds: 30),
        const Duration(minutes: 2),
      );
      await library.saveSubtitleChoiceAsync(resource, '{"kind":"off"}');
      expect(library.continueWatching().single['id'], media);
      expect(
        library.progressOf(resource)!.position,
        const Duration(seconds: 30),
      );
      expect(library.subtitleChoice(resource), '{"kind":"off"}');

      final appearance = AppThemeController(configuration: configuration)
        ..bindSpace(library.space);
      await appearance.load();
      await appearance.setPalette(AppPalette.light);
      await appearance.setLanguage('zh-Hant');
      expect(appearance.saveError, isNull);
      appearance.dispose();
      await library.space.refresh();
      _expectLocalOnly(library);
      expect(network.requests, 0);

      await sources.dispose();
      library.close();
      library = open();
      configuration = SourceConfigurationService(library.configuration);
      sources = _LocalSources(configuration);
      expect(configuration.load().single.id, 'disk');
      expect(library.fileSources().single['id'], scope);
      expect(library.query().single['id'], media);
      expect(library.playableResources(media), [resource]);
      expect(
        library.progressOf(resource)!.position,
        const Duration(seconds: 30),
      );
      expect(library.continueWatching().single['id'], media);
      expect(library.subtitleChoice(resource), '{"kind":"off"}');
      final restoredAppearance = AppThemeController(
        configuration: configuration,
      )..bindSpace(library.space);
      addTearDown(restoredAppearance.dispose);
      await restoredAppearance.load();
      expect(restoredAppearance.palette, AppPalette.light);
      expect(restoredAppearance.language, 'zh-Hant');

      // A repeat scan must retain the same resource and its local state.
      await library.scan(scope, sources);
      expect(library.query().single['id'], media);
      expect(library.playableResources(media), [resource]);
      expect(
        library.progressOf(resource)!.position,
        const Duration(seconds: 30),
      );
      final resumedSession = await library.beginSessionAsync(resource);
      await library.saveProgressAsync(
        resource,
        resumedSession,
        const Duration(seconds: 10),
        const Duration(minutes: 2),
      );
      // A late callback from the session before restart cannot overwrite it.
      await library.saveProgressAsync(
        resource,
        session,
        const Duration(seconds: 90),
        const Duration(minutes: 2),
      );
      expect(
        library.progressOf(resource)!.position,
        const Duration(seconds: 10),
      );
      await library.setWatchedAsync(media, true);
      expect(library.isWatched(media), isTrue);
      expect(library.continueWatching(), isEmpty);
      await library.setWatchedAsync(media, false);
      expect(library.isWatched(media), isFalse);
      expect(library.checkpoint(resource)!['position'], 0);
      expect(library.subtitleChoice(resource), '{"kind":"off"}');
      _expectLocalOnly(library);
      expect(network.requests, 0);
    }, createHttpClient: (_) => network);
  });
}
