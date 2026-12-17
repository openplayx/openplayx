import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/assistant/plugins/external/external_presets.dart';
import 'package:openplayx/assistant/plugins/external/external_service_registry.dart';
import 'package:openplayx/assistant/plugins/external/external_service_setup.dart';
import 'package:openplayx/assistant/plugins/external/external_tools.dart';
import 'package:openplayx/assistant/plugins/external/official_provider.dart';
import 'package:openplayx/assistant/plugins/tools/tool_registry.dart';
import 'package:openplayx/core/models/text_model.dart';
import 'package:sqlite3/sqlite3.dart';

class _ProviderHttp implements HttpClient {
  _ProviderHttp(this._open);
  final Future<HttpClientRequest> Function(String, Uri) _open;

  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) =>
      _open(method, url);

  @override
  void close({bool force = false}) {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late Database db;
  late ExternalServiceRegistry services;
  late ExternalServiceSetup setup;
  late ToolRegistry registry;
  late ExternalTools tools;
  late HttpServer server;
  late HttpClient local;
  late List<Uri> urls;
  late List<String?> headers;

  setUp(() async {
    db = sqlite3.openInMemory();
    services = ExternalServiceRegistry(db: db);
    urls = [];
    headers = [];
    local = HttpClient();
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) async {
      final auth = request.headers.value(HttpHeaders.authorizationHeader);
      headers.add(auth);
      final response = request.response;
      final path = request.uri.path;
      if (path == '/search') {
        await request.drain<void>();
        if (auth != 'Bearer preview-key') {
          response.statusCode = 401;
        } else {
          response.write(
            jsonEncode({
              'results': [
                {
                  'title': 'Result',
                  'url': 'https://example.com',
                  'content': 'Excerpt',
                },
              ],
            }),
          );
        }
      } else if (path == '/search/shows') {
        response.write(
          jsonEncode([
            {
              'show': {
                'name': 'Doctor Who',
                'url': 'https://www.tvmaze.com/shows/1',
                '_links': {
                  'nextepisode': {'href': 'https://api.tvmaze.com/episodes/42'},
                },
              },
            },
          ]),
        );
      } else if (path == '/') {
        final body = jsonDecode(await utf8.decoder.bind(request).join()) as Map;
        if (body['variables']['query'] == 'Cowboy Bebop') {
          response.write(
            jsonEncode({
              'data': {
                'Page': {
                  'media': [
                    {
                      'title': {'romaji': 'Cowboy Bebop'},
                    },
                  ],
                },
              },
            }),
          );
        } else {
          response.statusCode = 400;
        }
      } else if (path == '/episodes/42') {
        response.write('{"name":"Next episode","number":7}');
      } else {
        response.statusCode = 404;
      }
      await response.close();
    });
    setup = ExternalServiceSetup(
      registry: services,
      http: () => _ProviderHttp((method, url) {
        urls.add(url);
        return local.openUrl(
          method,
          url.replace(scheme: 'http', host: '127.0.0.1', port: server.port),
        );
      }),
    );
    registry = ToolRegistry();
    tools = ExternalTools(registry: registry, setup: setup);
    await tools.start(recheck: false);
  });

  tearDown(() async {
    tools.dispose();
    local.close(force: true);
    await server.close(force: true);
    db.close();
  });

  test(
    'public lookup tools are ready without a setup request or credentials',
    () async {
      await tools.start();
      const tvmaze = 'official_tvmaze_show_search';
      const anilist = 'official_anilist_anime_search';
      expect(
        registry.available.map((tool) => tool.name),
        containsAll([tvmaze, anilist]),
      );
      expect(urls, isEmpty);
      expect(await services.token(OfficialProvider.tvmaze.id), isNull);
      expect(await services.token(OfficialProvider.anilist.id), isNull);

      final result = await ToolGateway(registry).invoke(
        turn: 'lookup',
        call: const ModelToolCall('lookup', tvmaze, '{"query":"Doctor Who"}'),
        allowed: {tvmaze},
        active: () => true,
        confirm: (_, _) async => false,
      );
      expect(result.status, 'success');
      expect(headers, everyElement(isNull));
    },
  );

  test(
    'a removed public provider stays off until explicitly re-enabled',
    () async {
      await services.remove(OfficialProvider.tvmaze.id);
      await tools.start(recheck: false);
      final gateway = ToolGateway(registry);
      Future<ToolResult> invoke(
        String id,
        String name,
        String args,
        bool approve,
      ) => gateway.invoke(
        turn: id,
        call: ModelToolCall(id, name, args),
        allowed: registry.available.map((tool) => tool.name).toSet(),
        active: () => true,
        confirm: (_, _) async => approve,
      );
      const enable = 'official_enable_tvmaze';
      const search = 'official_tvmaze_show_search';
      expect(
        registry.available.map((tool) => tool.name),
        isNot(contains(search)),
      );
      expect(
        (await invoke('declined', enable, '{}', false)).status,
        'cancelled',
      );
      expect(urls, isEmpty);
      expect(services.get(OfficialProvider.tvmaze.id), isNull);
      expect((await invoke('active', enable, '{}', true)).status, 'success');
      final result = await invoke(
        'active',
        search,
        '{"query":"Doctor Who"}',
        false,
      );
      expect(result.status, 'success');
      expect(
        (result.data['results'] as List).first['next_episode']['episode'],
        7,
      );
      expect(urls.every((url) => url.host == 'api.tvmaze.com'), isTrue);
      expect(headers, everyElement(isNull));
      final restored = ExternalServiceRegistry(db: db);
      await restored.load();
      expect(restored.get(OfficialProvider.tvmaze.id)?.available, isTrue);
    },
  );

  test(
    'AniList uses its public GraphQL endpoint with no credentials',
    () async {
      final service = await setup.connectOfficial(OfficialProvider.anilist);
      expect(service.available, isTrue);
      final result = await setup.official.search(
        OfficialProvider.anilist,
        'Cowboy Bebop',
      );
      expect(
        (result['results'] as List).first['title']['romaji'],
        'Cowboy Bebop',
      );
      expect(urls.every((url) => url.host == 'graphql.anilist.co'), isTrue);
      expect(headers, everyElement(isNull));
    },
  );

  test('only the selected web search reaches Ask; custom selection is session-only', () async {
    await ExternalPresets.restore(services, ExternalPresets.tavily);
    final cloud = ExternalTools.alias(ExternalPresets.tavily, 'web_search');
    final provider = OfficialProvider.tavily;
    final custom = ExternalTools.alias(provider.connection(), provider.tool);
    Set<String> enabledSearch() => registry.available
        .map((tool) => tool.name)
        .where((name) => name == cloud || name == custom)
        .toSet();
    expect(enabledSearch(), {cloud});

    await setup.connectOfficial(provider, key: 'preview-key');
    expect(services.webSearchMode, WebSearchMode.custom);
    expect(enabledSearch(), {custom});
    final before = urls.length;
    await expectLater(
      registry[cloud]!.execute({'query': 'stale request'}),
      throwsA(isA<ToolFailure>()),
    );
    expect(urls, hasLength(before));

    services.selectWebSearchMode(WebSearchMode.cloud);
    expect(enabledSearch(), {cloud});
    expect(await services.token(provider.id), 'preview-key');
    services.selectWebSearchMode(WebSearchMode.custom);
    final reopened = ExternalServiceRegistry(db: db);
    await reopened.load();
    expect(reopened.webSearchMode, WebSearchMode.cloud);
    expect(await reopened.token(provider.id), isNull);
  });

  test('Tavily sends the key to its API and keeps it out of SQLite', () async {
    await expectLater(
      setup.connectOfficial(OfficialProvider.tavily, key: 'invalid-key'),
      throwsA(isA<ExternalServiceException>()),
    );
    expect(services.get(OfficialProvider.tavily.id), isNull);
    final service = await setup.connectOfficial(
      OfficialProvider.tavily,
      key: 'preview-key',
    );
    final restored = ExternalServiceRegistry(db: db);
    await restored.load();
    expect(restored.get(service.id), isNull);
    expect(await restored.token(service.id), isNull);
    expect(await services.token(service.id), 'preview-key');
    expect(urls.every((url) => url.host == 'api.tavily.com'), isTrue);
    expect(headers.last, 'Bearer preview-key');
    await services.remove(service.id);
    expect(await services.token(service.id), isNull);
  });
}
