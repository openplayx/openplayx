import '../support/space_key_fixture.dart';

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:openplayx/assistant/plugins/external/connector_mcp.dart';
import 'package:openplayx/assistant/plugins/external/external_service_registry.dart';
import 'package:openplayx/assistant/plugins/external/external_service_setup.dart';
import 'package:openplayx/assistant/plugins/external/external_tools.dart';
import 'package:openplayx/assistant/plugins/external/external_video_capabilities.dart';
import 'package:openplayx/assistant/plugins/tools/tool_registry.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/data/remote_access/remote_access_service.dart';
import 'package:openplayx/data/remote_access/remote_transport.dart';
import 'package:openplayx/data/sync/space_crypto.dart';
import 'package:openplayx/l10n/l10n.dart';
import 'package:sqlite3/sqlite3.dart';

import '../data/remote_access/relay_subscription_test.dart' as fixtures;

const uuid = '0f0e0d0c-0b0a-4908-8706-050403020100';
const serviceId = 'service_$uuid';
const id = 'connector:space_a/connector_a/$serviceId';
const host = 'source-service-$uuid.opx.invalid';

/// The Relay route replaced by a loopback port: the lease still pins every
/// connection to the service's reserved host, as on a real route.
class LoopbackConnector extends ConnectorMcpServices {
  LoopbackConnector(super.sources, this.port);
  final int port;
  int opened = 0, closed = 0;
  @override
  Future<ConnectorMcpRoute> open(String serviceId) async {
    final entry = entryFor(serviceId)!;
    opened++;
    return ConnectorMcpRoute(
      RemotePathLease(
        Uri.parse(entry.applicationAddress()).replace(path: ''),
        loopbackPort: port,
        onClose: () => closed++,
      ),
    );
  }
}

/// An MCP server at /api/mcp that expects the sealed token and the reserved
/// host the App uses for the Connector service.
Future<HttpServer> fakeMcp() async {
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
  server.listen((req) async {
    final res = req.response;
    if (req.uri.path != '/api/mcp' || req.headers.host != host) {
      res.statusCode = 404;
      await res.close();
      return;
    }
    if (req.headers.value('authorization') != 'Bearer mcp-token') {
      res.statusCode = 401;
      await res.close();
      return;
    }
    final msg = jsonDecode(await utf8.decoder.bind(req).join()) as Map;
    final result = switch (msg['method']) {
      'initialize' => {
        'protocolVersion': '2025-11-25',
        'capabilities': {'tools': <String, Object?>{}},
        'serverInfo': {'name': 'mcp-imdb', 'title': 'IMDb', 'version': '1'},
      },
      'tools/list' => {
        'tools': [
          {
            'name': 'search_titles',
            'inputSchema': {
              'type': 'object',
              'properties': {
                'query': {'type': 'string'},
              },
            },
            'annotations': {'readOnlyHint': true},
          },
        ],
      },
      'tools/call' => {
        'content': [
          {'type': 'text', 'text': 'ok'},
        ],
        'structuredContent': {
          'titles': [msg['params']['arguments']['query']],
          if (msg['params']['arguments']['query'] == 'files')
            'files': [
              {'relative_path': 'a/film.mkv'},
              {'relative_path': 'a/film.srt'},
            ],
        },
      },
      _ => null,
    };
    if (result == null) {
      res.statusCode = 202;
      await res.close();
      return;
    }
    res.headers.contentType = ContentType.json;
    res.write(
      jsonEncode({'jsonrpc': '2.0', 'id': msg['id'], 'result': result}),
    );
    await res.close();
  });
  return server;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Database db;
  late RemoteAccessService remote;
  late SourceManager manager;
  late ExternalServiceRegistry registry;
  late Map<String, dynamic> response;
  late SpaceKey key;

  Future<Map<String, dynamic>> profile({
    String status = 'enabled',
    String name = 'IMDb',
    String basePath = '/api/mcp',
    bool sealed = true,
    List<Map<String, dynamic>> extraItems = const [],
    Map<String, dynamic> extra = const {},
  }) async {
    final data = fixtures.profile(readyNode: 'node_a');
    data['services'] = [
      {'serviceId': serviceId, 'remotePort': 18000},
    ];
    data['serviceStatus'] = [
      {
        'serviceId': serviceId,
        'readyNodeIds': ['node_a'],
        'observedAt': null,
      },
    ];
    data['sourceCatalog'] = {
      'schemaVersion': 1,
      'spaceId': 'space_a',
      'revision': data['revision'],
      'items': [
        {
          'serviceId': serviceId,
          'connectorId': 'connector_a',
          'name': name,
          'connectorName': 'Home',
          'type': 'mcp',
          'status': status,
          ...extra,
          'sourceDescriptor': {
            'schemaVersion': 1,
            'kind': 'mcp',
            'application': {'scheme': 'http', 'basePath': basePath},
            if (sealed)
              'connection': {
                'username': '',
                'secret': await SpaceCrypto.sealSecret(
                  key,
                  'mcp-token',
                  'space_a',
                  uuid,
                ),
              },
          },
        },
        ...extraItems,
      ],
    };
    return data;
  }

  setUp(() async {
    // The test binding fakes every HttpClient; these tests talk to a real
    // loopback MCP server.
    HttpOverrides.global = null;
    db = sqlite3.openInMemory();
    key = spaceKeyFixture();
    response = await profile();
    final subscription = RelaySubscription(
      db,
      namespace: 'sync_space',
      client: MockClient((request) async {
        if (request.url.path == '/v1/spaces/sessions/logout') {
          return http.Response('{}', 200);
        }
        return http.Response(jsonEncode(response), 200);
      }),
    );
    remote = RemoteAccessService(db, spaceSubscription: subscription);
    await remote.load();
    await fixtures.joinSpace(remote);
    ConfigurationDatabase.writeSetting(
      db,
      'sync_space_keys',
      'space_a',
      key.toJson(),
    );
    manager = SourceManager(
      configuration: SourceConfigurationService(db),
      remoteAccess: remote,
    );
    await manager.load();
    await remote.refreshPlatform();
    registry = ExternalServiceRegistry(db: db);
  });
  tearDown(() async {
    await manager.dispose();
    db.close();
  });

  test('a Connector MCP server becomes an external capability, not a source, '
      'and follows the directory', () async {
    final connector = ConnectorMcpServices(manager);
    expect(manager.pendingDiscoveredSources, isEmpty);
    expect(
      await manager.connectorServiceRoute(connector.entryFor(id)!),
      isNotNull,
    );

    final changed = await connector.sync(registry);
    expect(changed.single.id, id);
    final s = registry.get(id)!;
    expect(s.name, 'IMDb');
    expect(s.endpoint, 'http://$host/api/mcp');
    expect(s.available, isFalse);
    expect(await registry.token(id), 'mcp-token');
    // Unchanged: nothing to check again.
    expect(await connector.sync(registry), isEmpty);

    response = await profile(name: 'Movies DB', basePath: '');
    await remote.refreshPlatform();
    expect((await connector.sync(registry)).single.name, 'Movies DB');
    expect(registry.get(id)!.endpoint, endsWith('.opx.invalid/mcp'));

    response = await profile(status: 'disabled');
    await remote.refreshPlatform();
    await connector.sync(registry);
    expect(registry.get(id), isNull);

    response = await profile();
    await remote.refreshPlatform();
    await connector.sync(registry);
    expect(registry.get(id), isNotNull);
    await remote.account.logout();
    await connector.sync(registry);
    expect(registry.services, isEmpty);
  });

  test('re-check and tool calls go through the Connector route with the sealed '
      'token', () async {
    final server = await fakeMcp();
    addTearDown(() => server.close(force: true));
    final connector = ConnectorMcpServices.current = LoopbackConnector(
      manager,
      server.port,
    );
    addTearDown(() => ConnectorMcpServices.current = null);
    final setup = ExternalServiceSetup(registry: registry);
    final service = (await connector.sync(registry)).single;

    final checked = await setup.recheck(service);
    expect(checked.available, isTrue);
    expect(checked.serverTitle, 'IMDb');
    expect(checked.tools, ['search_titles']);
    expect(connector.closed, connector.opened);

    final tools = ToolRegistry();
    final external = ExternalTools(registry: tools, setup: setup);
    addTearDown(external.dispose);
    await external.start(recheck: false);
    final alias = ExternalTools.alias(checked, 'search_titles');
    final result = await ToolExecution.run(
      () => tools[alias]!.execute({'query': 'Dune'}),
      () => true,
    );
    expect(result['titles'], ['Dune']);
    expect(result['service_id'], id);
    external.dispose();
    expect(connector.closed, connector.opened);
  });

  test('finished downloads open from the source that shares their folder', () async {
    const shareId = 'service_1f0e0d0c-0b0a-4908-8706-050403020100';
    final share = {
      'serviceId': shareId,
      'connectorId': 'connector_a',
      'name': 'NAS',
      'connectorName': 'Home',
      'type': 'smb',
      'status': 'enabled',
      'sourceDescriptor': {
        'schemaVersion': 1,
        'kind': 'smb',
        'application': {'scheme': 'smb'},
      },
    };
    response = await profile(
      extraItems: [share],
      extra: {
        'categories': ['download', 'unknown'],
        'downloadLocation': {'serviceId': shareId, 'path': 'movie/Downloads'},
      },
    );
    await remote.refreshPlatform();
    final connector = ConnectorMcpServices(manager);
    expect(connector.categories(id), ['download']);
    // The share is known but not added on this device yet.
    expect(connector.downloaded(id, 'a/b.mkv'), isNull);

    final nas = manager.discoveredSources.firstWhere((s) => s.type == 'smb');
    await manager.save(nas.draft(), '');
    final entry = connector.downloaded(id, 'Youtube/1080p/Spring [x].mp4')!;
    expect(entry.ref.id, '/movie/Downloads/Youtube/1080p/Spring [x].mp4');
    expect(entry.ref.instanceId, nas.draft().id);
    expect(entry.name, 'Spring [x].mp4');
    for (final bad in ['../secret.mkv', '/etc/a.mkv', r'a\b.mkv', 'a//b.mkv', '']) {
      expect(connector.downloaded(id, bad), isNull, reason: bad);
    }

    // Malformed hints never break the catalog.
    response = await profile(
      extra: {
        'categories': 'download',
        'downloadLocation': {'serviceId': shareId, 'path': '../x'},
      },
    );
    await remote.refreshPlatform();
    expect(connector.entryFor(id), isNotNull);
    expect(connector.categories(id), isEmpty);
    expect(connector.entryFor(id)!.downloadLocation, isNull);
  });

  test('tool results carry a playable ref, and categories replace guessing '
      'from tool names', () async {
    const shareId = 'service_1f0e0d0c-0b0a-4908-8706-050403020100';
    response = await profile(
      extraItems: [
        {
          'serviceId': shareId,
          'connectorId': 'connector_a',
          'name': 'NAS',
          'type': 'smb',
          'status': 'enabled',
          'sourceDescriptor': {
            'schemaVersion': 1,
            'kind': 'smb',
            'application': {'scheme': 'smb'},
          },
        },
      ],
      extra: {
        'categories': ['download'],
        'downloadLocation': {'serviceId': shareId, 'path': 'movie'},
      },
    );
    await remote.refreshPlatform();
    await manager.save(
      manager.discoveredSources.firstWhere((s) => s.type == 'smb').draft(),
      '',
    );
    final server = await fakeMcp();
    addTearDown(() => server.close(force: true));
    final connector = ConnectorMcpServices.current = LoopbackConnector(
      manager,
      server.port,
    );
    addTearDown(() => ConnectorMcpServices.current = null);
    final setup = ExternalServiceSetup(registry: registry);
    final checked = await setup.recheck((await connector.sync(registry)).single);
    // Its only tool is a search, but the Connector says it downloads.
    expect(ExternalVideoCapabilities.categoriesOf(checked), ['download']);

    final issued = <SourceEntry>[];
    final tools = ToolRegistry();
    final external = ExternalTools(
      registry: tools,
      setup: setup,
      issueReference: (entry) {
        issued.add(entry);
        return {'ref': 'ref-1', 'source_id': entry.ref.instanceId};
      },
    );
    addTearDown(external.dispose);
    await external.start(recheck: false);
    final result = await ToolExecution.run(
      () => tools[ExternalTools.alias(checked, 'search_titles')]!
          .execute({'query': 'files'}),
      () => true,
    );
    final files = result['files'] as List;
    expect((files[0] as Map)['ref'], 'ref-1');
    expect((files[1] as Map).containsKey('ref'), isFalse);
    expect(issued.single.ref.id, '/movie/a/film.mkv');
    expect(result['_playback'], contains('playback_open'));
  });

  test('an unavailable Connector service recovers on the next follow; one '
      'without a sealed token says the Space key is missing', () async {
    final server = await fakeMcp();
    addTearDown(() => server.close(force: true));
    final connector = ConnectorMcpServices.current = LoopbackConnector(
      manager,
      server.port,
    );
    addTearDown(() => ConnectorMcpServices.current = null);
    final setup = ExternalServiceSetup(registry: registry);

    await connector.follow(registry, setup.recheck);
    expect(registry.get(id)!.available, isTrue);
    await registry.save(registry.get(id)!.copyWith(available: false));
    // Nothing changed in the directory, but it was unavailable: checked.
    await connector.follow(registry, setup.recheck);
    expect(registry.get(id)!.available, isTrue);

    response = await profile(sealed: false);
    await registry.save(
      registry.get(id)!.copyWith(available: false),
      token: '',
    );
    await remote.refreshPlatform();
    await connector.follow(registry, setup.recheck);
    expect(registry.get(id)!.available, isFalse);
    await expectLater(
      setup.recheck(registry.get(id)!),
      throwsA(
        isA<ExternalServiceException>().having(
          (e) => e.message,
          'message',
          appStrings.errExtConnectorKeyMissing,
        ),
      ),
    );
    expect(connector.opened, 2);
  });
  test('locally entered token survives missing shared credentials and directory refresh', () async {
    response = await profile(sealed: false);
    await remote.refreshPlatform();
    final server = await fakeMcp();
    addTearDown(() => server.close(force: true));
    final connector = ConnectorMcpServices.current = LoopbackConnector(
      manager,
      server.port,
    );
    addTearDown(() => ConnectorMcpServices.current = null);
    final setup = ExternalServiceSetup(registry: registry);
    final service = (await connector.sync(registry)).single;
    await registry.save(service, token: 'mcp-token');
    expect(await connector.sync(registry), isEmpty);
    expect(await registry.token(id), 'mcp-token');
    expect((await setup.recheck(registry.get(id)!)).available, isTrue);
    await remote.refreshPlatform();
    await connector.sync(registry);
    expect(await registry.token(id), 'mcp-token');
  });
}
