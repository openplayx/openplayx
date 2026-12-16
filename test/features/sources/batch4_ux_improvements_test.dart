import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/cloud_file_source.dart';
import 'package:openplayx/data/sources/cloud_oauth.dart';
import 'package:openplayx/data/sources/dropbox_source.dart';
import 'package:openplayx/data/sources/google_drive_source.dart';
import 'package:openplayx/data/sources/onedrive_source.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sources/source_sign_in.dart';
import 'package:openplayx/presentation/sources/controllers/source_form_controller.dart';
import 'package:openplayx/presentation/sources/source_instance_form.dart';
import 'package:openplayx/presentation/sources/widgets/source_kind_icon.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../app_test_host.dart';
import 'source_flow_test.dart' show MemorySources;

class _FakeCloudSource extends CloudFileSource {
  _FakeCloudSource(
    super.config,
    super.session, {
    super.ownsSession,
    this.fakeAccountName = 'alice@example.com',
    this.failAuth = false,
  });

  final String? fakeAccountName;
  final bool failAuth;

  @override
  String get apiHost => 'example.com';

  @override
  Future<String?> get accountId async => 'acct-1';

  @override
  Future<String?> get accountName async => fakeAccountName;

  @override
  Future<CloudFile> root() async {
    if (failAuth) {
      throw const PluginException('authRequired', '授权已过期或撤销，请重新登录。');
    }
    return const CloudFile('', '/', folder: true);
  }

  @override
  Future<CloudFile> metadata(String id) async =>
      CloudFile(id, id.isEmpty ? '/' : 'Movies', folder: true);

  @override
  Future<(List<CloudFile>, String?)> children(String id, String? cursor) async {
    if (failAuth) {
      throw const PluginException('authRequired', '授权已过期或撤销，请重新登录。');
    }
    return (
      const [CloudFile('folder-1', 'Movies', folder: true, parent: '')],
      null,
    );
  }

  @override
  Future<Uri> download(String id) async => Uri.https('example.com', '/file');
}

class _FakePlexSignIn extends SourceSignIn {
  _FakePlexSignIn({this.account = 'plex_alice', required this.foundServers});

  final String? account;
  final List<PlexServer> foundServers;

  @override
  Future<PlexPin> startPlex(String instanceId) async => PlexPin(
    1,
    'ABCD',
    DateTime.now().add(const Duration(minutes: 5)),
    Uri.parse('https://app.plex.tv/auth#?code=ABCD'),
  );

  @override
  Future<String?> pollPlex(String instanceId, PlexPin pin) async =>
      'account-token';

  @override
  Future<String?> plexUser(String instanceId, String accountToken) async =>
      account;

  @override
  Future<List<PlexServer>> plexServers(
    String instanceId,
    String accountToken,
  ) async => foundServers;
}

class _LocalApiGoogleDrive extends GoogleDriveSource {
  _LocalApiGoogleDrive(super.config, super.session, this.baseUri);
  final Uri baseUri;

  @override
  Future<Map<String, dynamic>> api(
    Uri uri, {
    Map<String, dynamic>? body,
    bool post = false,
  }) async {
    final req = await client.getUrl(
      baseUri.replace(path: uri.path, queryParameters: uri.queryParameters),
    );
    final res = await req.close();
    final text = await utf8.decoder.bind(res).join();
    return jsonDecode(text) as Map<String, dynamic>;
  }
}

class _LocalApiOneDrive extends OneDriveSource {
  _LocalApiOneDrive(super.config, super.session, this.baseUri);
  final Uri baseUri;

  @override
  Future<Map<String, dynamic>> api(
    Uri uri, {
    Map<String, dynamic>? body,
    bool post = false,
  }) async {
    final req = await client.getUrl(
      baseUri.replace(path: uri.path, queryParameters: uri.queryParameters),
    );
    final res = await req.close();
    final text = await utf8.decoder.bind(res).join();
    return jsonDecode(text) as Map<String, dynamic>;
  }
}

class _LocalApiDropbox extends DropboxSource {
  _LocalApiDropbox(super.config, super.session, this.baseUri);
  final Uri baseUri;

  @override
  Future<Map<String, dynamic>> api(
    Uri uri, {
    Map<String, dynamic>? body,
    bool post = false,
  }) async {
    final req = await client.postUrl(baseUri.replace(path: uri.path));
    final res = await req.close();
    final text = await utf8.decoder.bind(res).join();
    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw const PluginException('authRequired', 'missing_scope');
    }
    return jsonDecode(text) as Map<String, dynamic>;
  }
}

void main() {
  group('[02-14.1 / 补-02-01] Provider-specific cloud copy', () {
    testWidgets(
      'Google Drive and Dropbox show accurate provider copy without OneDrive/Microsoft text',
      (tester) async {
        final sources = MemorySources();

        // Google Drive (editing existing so disconnect section is also visible)
        await tester.pumpWidget(
          TestApp(
            home: SourceInstanceForm(
              key: const ValueKey('gd-form'),
              manager: sources,
              providerSelected: true,
              initial: const SourceConfig(
                id: 'gd-1',
                kind: SourceKind.googledrive,
                name: 'My Google Drive',
                address: 'googledrive://account',
                username: 'alice@gmail.com',
                hasSecret: true,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.textContaining('Google 账号权限页面'), findsNWidgets(2));
        expect(find.textContaining('OneDrive'), findsNothing);
        expect(find.textContaining('微软'), findsNothing);

        // Dropbox (editing existing so disconnect section is also visible)
        await tester.pumpWidget(
          TestApp(
            home: SourceInstanceForm(
              key: const ValueKey('db-form'),
              manager: sources,
              providerSelected: true,
              initial: const SourceConfig(
                id: 'db-1',
                kind: SourceKind.dropbox,
                name: 'My Dropbox',
                address: 'dropbox://account',
                hasSecret: true,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.textContaining('Dropbox「已连接的应用」'), findsNWidgets(2));
        expect(find.textContaining('OneDrive'), findsNothing);
        expect(find.textContaining('微软'), findsNothing);
      },
    );
  });

  group('[02-12.1 / 02-14.2] Cloud brand logo, auth status, account & folder prompt', () {
    testWidgets(
      'Google Drive shows brand logo, status transitions, account name, folder prompt and persists username',
      (tester) async {
        final sources = MemorySources();
        final tokens = CloudTokens(
          'access-1',
          'refresh-1',
          DateTime.now().add(const Duration(hours: 1)),
        );

        await tester.pumpWidget(
          TestApp(
            home: SourceInstanceForm(
              manager: sources,
              initialKind: SourceKind.googledrive,
              providerSelected: true,
              signInCloud: (_) async => tokens,
              cloudProviderFactory: (config, session, {required ownsSession}) =>
                  _FakeCloudSource(
                    config,
                    session,
                    ownsSession: ownsSession,
                    fakeAccountName: 'drive.user@gmail.com',
                  ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Brand logo and initial unauthorized status
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('cloud-provider-header')),
            matching: find.byType(SourceKindIcon),
          ),
          findsOneWidget,
        );
        expect(find.text('未授权'), findsOneWidget);
        expect(find.text('使用浏览器登录'), findsOneWidget);
        expect(
          tester
              .widget<ShadButton>(find.byKey(const ValueKey('source-save')))
              .enabled,
          isFalse,
        );

        // Sign in via browser
        await tester.tap(find.byKey(const ValueKey('cloud-auth-action')));
        await tester.pumpAndSettle();

        // Status transitions to authorized, shows account, reauthorize action, and folder prompt
        expect(find.text('已授权'), findsOneWidget);
        expect(find.text('当前账号：drive.user@gmail.com'), findsOneWidget);
        expect(find.text('重新授权'), findsOneWidget);
        expect(
          find.byKey(const ValueKey('cloud-folder-prompt')),
          findsOneWidget,
        );
        expect(find.text('Movies'), findsOneWidget);
        expect(
          tester
              .widget<ShadButton>(find.byKey(const ValueKey('source-save')))
              .enabled,
          isTrue,
        );

        // Save persists account name in SourceConfig.username
        await tester.ensureVisible(find.byKey(const ValueKey('source-save')));
        await tester.tap(find.byKey(const ValueKey('source-save')));
        await tester.pumpAndSettle();

        expect(sources.saved.single.username, 'drive.user@gmail.com');
      },
    );

    testWidgets(
      'Expired cloud source shows expired/revoked status, account name, and reauthorize CTA',
      (tester) async {
        final sources = MemorySources();

        await tester.pumpWidget(
          TestApp(
            home: SourceInstanceForm(
              manager: sources,
              providerSelected: true,
              initial: SourceConfig(
                id: 'od-expired',
                kind: SourceKind.onedrive,
                name: 'Work OneDrive',
                address: 'onedrive://account',
                username: 'Alice Zhang',
                hasSecret: true,
                credentialExpiresAt: DateTime.now().subtract(
                  const Duration(hours: 2),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('授权已过期或已撤销'), findsOneWidget);
        expect(find.text('当前账号：Alice Zhang'), findsOneWidget);
        expect(find.text('重新授权'), findsOneWidget);
        expect(
          find.byKey(const ValueKey('cloud-expired-alert')),
          findsOneWidget,
        );
        expect(
          tester
              .widget<ShadButton>(find.byKey(const ValueKey('source-save')))
              .enabled,
          isFalse,
        );
      },
    );

    test('authRequired during cloud folder load sets expiredOrRevoked status', () async {
      final sources = MemorySources();
      final failures = <String>[];
      final controller = SourceFormController(
        manager: sources,
        initialKind: SourceKind.googledrive,
        signInCloud: (_) async => CloudTokens(
          'tok',
          'ref',
          DateTime.now().add(const Duration(hours: 1)),
        ),
        cloudProviderFactory: (config, session, {required ownsSession}) =>
            _FakeCloudSource(
              config,
              session,
              ownsSession: ownsSession,
              failAuth: true,
            ),
        onFailure: failures.add,
      );
      addTearDown(controller.dispose);

      await controller.loginCloud();
      expect(controller.cloudAuthStatus, CloudAuthStatus.expiredOrRevoked);
      expect(controller.cloudConnected, isFalse);
      expect(failures, isNotEmpty);
    });

    test('CloudFileSource implementations expose accountName and degrade gracefully', () async {
      final previousOverrides = HttpOverrides.current;
      HttpOverrides.global = null;
      addTearDown(() => HttpOverrides.global = previousOverrides);
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      addTearDown(() => server.close(force: true));
      server.listen((request) {
        if (request.uri.path == '/drive/v3/about') {
          expect(
            request.uri.queryParameters['fields'],
            'user(permissionId,displayName,emailAddress)',
          );
          request.response
            ..headers.contentType = ContentType.json
            ..write(
              jsonEncode({
                'user': {
                  'permissionId': 'perm-1',
                  'displayName': 'Alice',
                  'emailAddress': 'alice@gmail.com',
                },
              }),
            )
            ..close();
        } else if (request.uri.path == '/drive/v3/files/root') {
          request.response
            ..headers.contentType = ContentType.json
            ..write(
              jsonEncode({
                'id': 'root-id',
                'name': 'My Drive',
                'mimeType': GoogleDriveSource.folderType,
              }),
            )
            ..close();
        } else if (request.uri.path == '/v1.0/me/drive') {
          request.response
            ..headers.contentType = ContentType.json
            ..write(
              jsonEncode({
                'id': 'drive-1',
                'driveType': 'personal',
                'owner': {
                  'user': {'displayName': 'Bob Microsoft'},
                },
              }),
            )
            ..close();
        } else if (request.uri.path == '/v1.0/drives/drive-1/root') {
          request.response
            ..headers.contentType = ContentType.json
            ..write(jsonEncode({'id': 'root-od', 'name': 'root'}))
            ..close();
        } else if (request.uri.path == '/2/users/get_current_account') {
          request.response
            ..statusCode = 400
            ..write('missing_scope')
            ..close();
        }
      });

      final base = Uri.parse('http://127.0.0.1:${server.port}');
      final tokens = CloudTokens(
        'acc',
        'ref',
        DateTime.now().add(const Duration(hours: 1)),
      );

      final gd = _LocalApiGoogleDrive(
        const SourceConfig(
          id: 'g1',
          kind: SourceKind.googledrive,
          name: '',
          address: 'googledrive://account',
        ),
        CloudTokenSession(SourceKind.googledrive, tokens, persist: (_) async {}),
        base,
      );
      addTearDown(gd.dispose);
      expect(await gd.accountName, 'alice@gmail.com');

      final od = _LocalApiOneDrive(
        const SourceConfig(
          id: 'o1',
          kind: SourceKind.onedrive,
          name: '',
          address: 'onedrive://account',
        ),
        CloudTokenSession(SourceKind.onedrive, tokens, persist: (_) async {}),
        base,
      );
      addTearDown(od.dispose);
      expect(await od.accountName, 'Bob Microsoft');

      final db = _LocalApiDropbox(
        const SourceConfig(
          id: 'd1',
          kind: SourceKind.dropbox,
          name: '',
          address: 'dropbox://account',
        ),
        CloudTokenSession(SourceKind.dropbox, tokens, persist: (_) async {}),
        base,
      );
      addTearDown(db.dispose);
      expect(await db.accountName, isNull);
    });
  });

  group('[补-02-02] WebDAV presets & custom input preservation', () {
    test('Switching custom -> preset -> custom preserves address, path, port and HTTPS', () {
      final sources = MemorySources();
      final controller = SourceFormController(
        manager: sources,
        initialKind: SourceKind.webdav,
        onFailure: (_) {},
      );
      addTearDown(controller.dispose);

      controller.address.text = 'nas.local';
      controller.path.text = 'media/films';
      controller.setHttps(true);
      controller.port.text = '8443';

      // Switch to 123 Cloud Drive preset
      controller.changePreset(SourcePreset.cloud123);
      expect(controller.preset, SourcePreset.cloud123);
      expect(controller.address.text, isEmpty);
      expect(SourcePreset.cloud123.exampleAddress, 'https://webdav.123pan.cn/webdav');

      // Switch to Jianguoyun preset
      controller.changePreset(SourcePreset.jianguoyun);
      expect(controller.address.text, 'dav.jianguoyun.com');
      expect(controller.https, isTrue);

      // Switch back to Custom -> restores previous custom inputs
      controller.changePreset(null);
      expect(controller.preset, isNull);
      expect(controller.address.text, 'nas.local');
      expect(controller.path.text, 'media/films');
      expect(controller.port.text, '8443');
      expect(controller.https, isTrue);
    });

    testWidgets('123 preset displays URL example and required field hints', (
      tester,
    ) async {
      final sources = MemorySources();
      await tester.pumpWidget(
        TestApp(
          home: SourceInstanceForm(
            manager: sources,
            initialKind: SourceKind.webdav,
            providerSelected: true,
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('自定义 WebDAV'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('123 云盘').last);
      await tester.pumpAndSettle();

      expect(
        find.textContaining('https://webdav.123pan.cn/webdav'),
        findsWidgets,
      );
      expect(find.text('必填，请填写该网盘的 WebDAV 账号。'), findsOneWidget);
      expect(find.text('必填，请填写 WebDAV 应用密码。'), findsOneWidget);
      expect(find.text('匿名访问时，用户名和密码都留空'), findsNothing);
    });
  });

  group('[补-02-03] S3 access mode & Secret Access Key explanation', () {
    testWidgets(
      'S3 distinguishes credentials vs public access, validates required fields, and explains Secret Access Key',
      (tester) async {
        final sources = MemorySources();
        await tester.pumpWidget(
          TestApp(
            home: SourceInstanceForm(
              manager: sources,
              initialKind: SourceKind.s3,
              providerSelected: true,
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Defaults to credentials mode with Secret Access Key + Chinese explanation
        expect(find.text('凭据访问'), findsOneWidget);
        expect(find.text('公开访问'), findsOneWidget);
        expect(find.text('Access Key ID'), findsOneWidget);
        expect(find.text('Secret Access Key'), findsOneWidget);
        expect(find.text('私有访问密钥，用于请求签名（必填）。'), findsOneWidget);
        expect(
          tester
              .widget<ShadButton>(find.byKey(const ValueKey('source-save')))
              .enabled,
          isFalse,
        );

        // Enter address only -> still disabled in credentials mode
        await tester.enterText(
          find.byType(EditableText).at(0),
          'https://s3.example.com/bucket',
        );
        await tester.pumpAndSettle();
        expect(
          tester
              .widget<ShadButton>(find.byKey(const ValueKey('source-save')))
              .enabled,
          isFalse,
        );

        // Switch to public access -> hides key fields, enables save, sends no credentials
        await tester.tap(find.byKey(const ValueKey('s3-mode-public')));
        await tester.pumpAndSettle();
        expect(find.text('Access Key ID'), findsNothing);
        expect(find.text('Secret Access Key'), findsNothing);
        expect(
          tester
              .widget<ShadButton>(find.byKey(const ValueKey('source-save')))
              .enabled,
          isTrue,
        );

        await tester.ensureVisible(find.byKey(const ValueKey('source-save')));
        await tester.tap(find.byKey(const ValueKey('source-save')));
        await tester.pumpAndSettle();

        expect(sources.saved.single.username, isEmpty);
        expect(sources.secrets.single, isEmpty);
      },
    );

    test('Editing existing S3 source without credentials defaults to publicAccess', () {
      final sources = MemorySources();
      final publicEdit = SourceFormController(
        manager: sources,
        initial: const SourceConfig(
          id: 's3-pub',
          kind: SourceKind.s3,
          name: 'Public Bucket',
          address: 'https://s3.example.com/public',
          username: '',
          hasSecret: false,
        ),
        onFailure: (_) {},
      );
      addTearDown(publicEdit.dispose);
      expect(publicEdit.s3AccessMode, S3AccessMode.publicAccess);
      expect(publicEdit.canSave, isTrue);

      final credEdit = SourceFormController(
        manager: sources,
        initial: const SourceConfig(
          id: 's3-priv',
          kind: SourceKind.s3,
          name: 'Private Bucket',
          address: 'https://s3.example.com/private',
          username: 'AKIAEXAMPLE',
          hasSecret: true,
        ),
        onFailure: (_) {},
      );
      addTearDown(credEdit.dispose);
      expect(credEdit.s3AccessMode, S3AccessMode.credentials);
      // Editing existing secret allows leaving password blank to keep stored secret
      expect(credEdit.canSave, isTrue);
    });
  });

  group('[补-02-04] Plex signed-in account & disabled connect reason', () {
    test('SourceSignIn.plexUser parses username/title/email and degrades gracefully on error', () async {
      final previousOverrides = HttpOverrides.current;
      HttpOverrides.global = null;
      addTearDown(() => HttpOverrides.global = previousOverrides);
      var mode = 'username';
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      addTearDown(() => server.close(force: true));
      server.listen((request) {
        if (request.uri.path == '/api/v2/user') {
          if (mode == 'error') {
            request.response
              ..statusCode = 500
              ..close();
          } else {
            request.response
              ..headers.contentType = ContentType.json
              ..write(
                jsonEncode(
                  mode == 'username'
                      ? {'username': 'alice_plex', 'email': 'alice@plex.tv'}
                      : {'email': 'fallback@plex.tv'},
                ),
              )
              ..close();
          }
        }
      });

      final signIn = SourceSignIn(
        plexApi: Uri.parse('http://127.0.0.1:${server.port}/api/v2/'),
      );
      addTearDown(signIn.close);

      expect(await signIn.plexUser('i1', 'tok'), 'alice_plex');
      mode = 'email';
      expect(await signIn.plexUser('i1', 'tok'), 'fallback@plex.tv');
      mode = 'error';
      expect(await signIn.plexUser('i1', 'tok'), isNull);
    });

    testWidgets(
      'Plex shows connect disabled reason before sign-in, displays signed-in account and server prompt after sign-in',
      (tester) async {
        final sources = MemorySources();
        final fakeSignIn = _FakePlexSignIn(
          account: 'alice_plex',
          foundServers: [
            PlexServer(
              id: 'srv-1',
              name: 'Living Room Plex',
              token: 'tok-1',
              connections: [Uri.parse('http://192.168.1.10:32400')],
            ),
            PlexServer(
              id: 'srv-2',
              name: 'Studio Plex',
              token: 'tok-2',
              connections: [Uri.parse('http://192.168.1.11:32400')],
            ),
          ],
        );

        await tester.pumpWidget(
          TestApp(
            home: SourceInstanceForm(
              manager: sources,
              initialKind: SourceKind.plex,
              providerSelected: true,
              signIn: fakeSignIn,
              openBrowser: (_) async => true,
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Before sign-in: connect button disabled + explicit reason
        expect(
          tester
              .widget<ShadButton>(find.byKey(const ValueKey('source-save')))
              .enabled,
          isFalse,
        );
        expect(
          find.byKey(const ValueKey('plex-connect-disabled-reason')),
          findsOneWidget,
        );
        expect(find.textContaining('请先登录 Plex 账号'), findsOneWidget);

        // Sign in to Plex
        await tester.tap(find.text('登录 Plex'));
        await tester.pumpAndSettle();

        // Shows signed-in Plex account & both servers; still disabled until user picks one
        expect(find.byKey(const ValueKey('plex-account-row')), findsOneWidget);
        expect(find.text('alice_plex'), findsOneWidget);
        expect(find.text('Living Room Plex'), findsOneWidget);
        expect(find.text('Studio Plex'), findsOneWidget);
        expect(
          tester
              .widget<ShadButton>(find.byKey(const ValueKey('source-save')))
              .enabled,
          isFalse,
        );
        expect(find.textContaining('选择一台 Plex 服务器'), findsOneWidget);

        // Pick one server -> disabled reason disappears and button enables
        await tester.tap(find.text('Living Room Plex'));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey('plex-connect-disabled-reason')),
          findsNothing,
        );
        expect(
          tester
              .widget<ShadButton>(find.byKey(const ValueKey('source-save')))
              .enabled,
          isTrue,
        );
      },
    );
  });
}
