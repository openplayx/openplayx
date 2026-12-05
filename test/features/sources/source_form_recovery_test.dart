import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/cloud_oauth.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sources/source_sign_in.dart';
import 'package:openplayx/presentation/sources/controllers/source_form_controller.dart';

import '../../data/sources/cloud_sources_test.dart' show Client, Response;

class _Manager extends SourceManager {
  final saved = <SourceConfig>[];
  bool fail = false;
  @override
  List<SourceConfig> get configs => saved;
  @override
  Future<void> load() async {}
  @override
  Future<String?> storedSecret(String id) async => null;
  @override
  Future<void> remove(String id) async {
    if (fail) throw StateError('unavailable');
    saved.removeWhere((c) => c.id == id);
  }

  @override
  Future<void> save(SourceConfig config, String secret) async =>
      saved.add(config);
  @override
  Future<void> testDraft(SourceConfig config, String secret) async {}
  @override
  Future<CloudTokenSession> cloudTokenSession(SourceConfig config) async =>
      CloudTokenSession(
        config.kind,
        CloudTokens(
          'access',
          'refresh',
          DateTime.now().add(const Duration(hours: 1)),
        ),
        persist: (_) async {},
      );
}

class _SignIn extends SourceSignIn {
  bool empty = false;
  @override
  Future<PlexPin> startPlex(String id) async => PlexPin(
    1,
    'code',
    DateTime.now().add(const Duration(minutes: 5)),
    Uri.parse('https://plex.tv/link'),
  );
  @override
  Future<String?> pollPlex(String id, PlexPin pin) async => 'account-token';
  @override
  Future<List<PlexServer>> plexServers(String id, String token) async => empty
      ? []
      : [
          PlexServer(
            id: 'server',
            name: 'Plex',
            token: 'server-token',
            connections: [Uri.parse('http://localhost:32400')],
          ),
        ];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('cloud folder navigation uses shared credentials and recovers after failed listing', () async {
    final manager = _Manager();
    var fail = false;
    final client = Client((request) {
      if (fail) return Response(403, {'error': 'denied'});
      if (request.uri.path.endsWith('/get_metadata')) {
        return Response(200, {
          '.tag': 'folder',
          'id': 'id:folder',
          'name': 'Movies',
          'path_lower': '/movies',
        });
      }
      return Response(200, {
        'entries': [
          {
            '.tag': 'folder',
            'id': 'id:folder',
            'name': 'Movies',
            'path_lower': '/movies',
          },
          {
            '.tag': 'file',
            'id': 'id:file',
            'name': 'Film.mkv',
            'path_lower': '/film.mkv',
            'size': 10,
          },
        ],
        'has_more': false,
        'cursor': 'end',
      });
    });
    final failures = <String>[];
    final form = SourceFormController(
      manager: manager,
      initial: const SourceConfig(
        id: 'cloud',
        kind: SourceKind.dropbox,
        name: 'Dropbox',
        address: 'dropbox://account',
        hasSecret: true,
      ),
      onFailure: failures.add,
    );
    addTearDown(form.dispose);
    await HttpOverrides.runZoned(() async {
      await form.selectAllCloudFiles();
      expect(form.cloudFolders.single.name, 'Movies');
      expect(form.cloudFolderName, '/');
      await form.browseCloudFolder(form.cloudFolders.single);
      expect(form.cloudCanBack, isTrue);
      expect(form.cloudFolderName, 'Movies');
      await form.browseCloudFolder(null, true);
      expect(form.cloudCanBack, isFalse);
      fail = true;
      await form.selectAllCloudFiles();
      await form.browseCloudFolder(
        const SourceEntry(
          ResourceRef('cloud', 'id:folder'),
          'Movies',
          isFolder: true,
        ),
      );
      expect(failures, hasLength(2));
      expect(form.busy, isFalse);
    }, createHttpClient: (_) => client);
    manager.fail = true;
    expect(await form.disconnectCloud(), isFalse);
    manager.fail = false;
    expect(await form.disconnectCloud(), isTrue);
    await form.loginCloud();
    expect(form.authorizing, isFalse);
    expect(failures, hasLength(4));
  });
  test('Plex authorization can reopen its browser and reports unavailable browser and empty server lists', () async {
    final failures = <String>[];
    final signIn = _SignIn();
    var launches = 0, allow = false;
    final form = SourceFormController(
      manager: _Manager(),
      initialKind: SourceKind.plex,
      signIn: signIn,
      openBrowser: (_) async {
        launches++;
        return allow;
      },
      onFailure: failures.add,
    );
    addTearDown(form.dispose);
    addTearDown(signIn.close);
    await form.loginPlex();
    expect(failures, hasLength(1));
    expect(form.loginUri, isNotNull);
    allow = true;
    signIn.empty = true;
    await form.reopenSignIn();
    await form.loginPlex();
    expect(failures, hasLength(2));
    signIn.empty = false;
    await form.loginPlex();
    expect(form.servers.single.name, 'Plex');
    expect(launches, 4);
    expect(form.busy, isFalse);
    expect(form.authorizing, isFalse);
  });
  test('folder picker and remote configuration errors stay editable', () async {
    final failures = <String>[];
    final form = SourceFormController(
      manager: _Manager(),
      chooseDirectory: () async => throw StateError('denied'),
      discoverDlna: () async => throw StateError('network'),
      onFailure: failures.add,
    );
    addTearDown(form.dispose);
    await form.pickDirectory();
    expect(failures, hasLength(1));
    await form.searchDlna();
    expect(form.devices, isEmpty);
    form.setRemoteEnabled(true);
    form.setRemoteProxy(null);
    expect(await form.save(), isFalse);
    expect(failures, hasLength(2));
  });
}
