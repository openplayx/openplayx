import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/sources/cloud_file_source.dart';
import 'package:openplayx/data/sources/dropbox_source.dart';
import 'package:openplayx/data/sources/google_drive_source.dart';
import 'package:openplayx/data/sources/onedrive_source.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/l10n/l10n.dart';
import 'package:sqlite3/sqlite3.dart';

import 'cloud_sources_test.dart'
    show Client, Request, Response, config, context, session, tokens;

class _File {
  _File(this.name, this.parent, {this.folder = false});
  String name;
  String parent;
  final bool folder;
}

/// A drive behind the three APIs, which counts what it is asked.
class _Drive {
  _Drive(this.kind, {this.pageSize = 200});
  final SourceKind kind;
  final int pageSize;
  final files = <String, _File>{};

  /// Sizes by ID, 100 for other files.
  final sizes = <String, int>{};
  final lists = <String>[], lookups = <String>[], reads = <Uri>[];
  int links = 0;

  /// Answers instead of the drive when not null.
  Response? Function(Request)? intercept;
  late final client = Client(_answer);

  void add(String id, String name, String parent, {bool folder = false}) =>
      files[id] = _File(name, parent, folder: folder);

  int get requests => client.requests.length;
  void reset() {
    client.requests.clear();
    lists.clear();
    lookups.clear();
    reads.clear();
    links = 0;
  }

  String path(String id) =>
      id == 'root' ? '' : '${path(files[id]!.parent)}/$id'.toLowerCase();

  Map<String, dynamic> json(String id, {bool listed = false}) {
    final root = id == 'root';
    final file = files[id];
    final folder = root || file!.folder;
    return switch (kind) {
      SourceKind.googledrive => {
        'id': id,
        'name': root ? 'My Drive' : file!.name,
        'mimeType': folder ? GoogleDriveSource.folderType : 'video/mp4',
        'size': '${sizes[id] ?? 100}',
        if (!root) 'parents': [file!.parent],
      },
      SourceKind.onedrive => {
        'id': id,
        'name': root ? 'root' : file!.name,
        if (folder) 'folder': <String, Object?>{},
        'size': sizes[id] ?? 100,
        if (!root) 'parentReference': {'driveId': 'd', 'id': file!.parent},
        if (!folder && !listed)
          '@microsoft.graph.downloadUrl': 'https://cdn.example/${++links}/$id',
      },
      _ => {
        '.tag': folder ? 'folder' : 'file',
        'id': 'id:$id',
        'name': file!.name,
        'path_lower': path(id),
        'size': sizes[id] ?? 100,
      },
    };
  }

  Response _list(String folder, String? cursor) {
    lists.add('$folder@${cursor ?? 0}');
    final start = int.parse(cursor ?? '0');
    final ids = [
      for (final MapEntry(:key, :value) in files.entries)
        if (value.parent == folder) key,
    ];
    final page = [
      for (final id in ids.skip(start).take(pageSize)) json(id, listed: true),
    ];
    final next = start + pageSize < ids.length ? '${start + pageSize}' : null;
    return Response(200, switch (kind) {
      SourceKind.googledrive => {'files': page, 'nextPageToken': ?next},
      SourceKind.onedrive => {
        'value': page,
        if (next != null)
          '@odata.nextLink':
              'https://graph.microsoft.com/v1.0/drives/d/items/$folder/children?at=$next',
      },
      _ => {
        'entries': page,
        'has_more': next != null,
        'cursor': '$folder|$next',
      },
    });
  }

  Response _lookup(String id) {
    lookups.add(id);
    if (id != 'root' && !files.containsKey(id)) return Response(404, {});
    return Response(200, json(id));
  }

  Response _answer(Request r) {
    final other = intercept?.call(r);
    if (other != null) return other;
    final path = r.uri.path, query = r.uri.queryParameters;
    if (r.uri.host == 'cdn.example' || query['alt'] == 'media') {
      reads.add(r.uri);
      return Response(
        206,
        [1],
        raw: true,
        headers: {'content-range': 'bytes 0-0/100', 'content-length': '1'},
      );
    }
    switch (kind) {
      case SourceKind.googledrive:
        if (path == '/drive/v3/about') {
          return Response(200, {
            'user': {'permissionId': 'me'},
          });
        }
        if (path == '/drive/v3/files') {
          return _list(query['q']!.split("'")[1], query['pageToken']);
        }
        return _lookup(r.uri.pathSegments.last);
      case SourceKind.onedrive:
        if (path == '/v1.0/me/drive') {
          return Response(200, {'id': 'd', 'driveType': 'personal'});
        }
        if (path.endsWith('/children')) {
          return _list(
            r.uri.pathSegments[r.uri.pathSegments.length - 2],
            query['at'],
          );
        }
        return _lookup(r.uri.pathSegments.last);
      default:
        final body = jsonDecode('${r.body}') as Map;
        String id(Object? path) {
          final value = '$path'.replaceFirst('id:', '');
          return value.isEmpty ? 'root' : value.split('/').last;
        }
        if (path.endsWith('/continue')) {
          final [folder, at] = '${body['cursor']}'.split('|');
          return _list(folder, at);
        }
        if (path.endsWith('list_folder')) return _list(id(body['path']), null);
        if (path.endsWith('get_temporary_link')) {
          return Response(200, {
            'link': 'https://cdn.example/${++links}/${id(body['path'])}',
          });
        }
        return _lookup(id(body['path']));
    }
  }

  String ref(String id) => switch (kind) {
    SourceKind.onedrive => OneDriveSource.identity('d', id),
    SourceKind.dropbox => id == 'root' ? '' : 'id:$id',
    _ => id,
  };

  CloudFileSource open({String root = ''}) {
    final settings = config(kind, root: root.isEmpty ? '' : ref(root));
    final source = switch (kind) {
      SourceKind.onedrive => OneDriveSource(
        settings,
        session(kind),
        client: client,
      ),
      SourceKind.dropbox => DropboxSource(
        settings,
        session(kind),
        client: client,
      ),
      _ => GoogleDriveSource(settings, session(kind), client: client),
    };
    addTearDown(source.dispose);
    return source;
  }
}

/// Hands the manager's own providers the client of [drive].
class _Overrides extends HttpOverrides {
  _Overrides(this.drive);
  final _Drive drive;
  @override
  HttpClient createHttpClient(SecurityContext? context) => drive.client;
}

ResourceRef ref(String id) => ResourceRef('account-a', id);
Matcher fails(String code) =>
    throwsA(isA<PluginException>().having((e) => e.code, 'code', code));

Future<int> play(PlayableStream stream) => HttpOverrides.runZoned(() async {
  final reader = HttpClient();
  final request = await reader.getUrl(stream.uri);
  request.headers.set('Range', 'bytes=0-0');
  final response = await request.close();
  await response.drain<void>().catchError((Object _) {});
  reader.close(force: true);
  return response.statusCode;
}, createHttpClient: (_) => _realClient());
HttpClient _realClient() =>
    HttpOverrides.runWithHttpOverrides(HttpClient.new, _Plain());

class _Plain extends HttpOverrides {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => HttpOverrides.global = null);

  for (final kind in [
    SourceKind.onedrive,
    SourceKind.dropbox,
    SourceKind.googledrive,
  ]) {
    group(kind.name, () {
      Future<SourceManager> manage(_Drive drive, {String root = ''}) async {
        HttpOverrides.global = _Overrides(drive);
        final service = SourceConfigurationService(sqlite3.openInMemory());
        final manager = SourceManager(configuration: service);
        addTearDown(() async {
          await manager.dispose();
          service.close();
          HttpOverrides.global = null;
        });
        await manager.save(
          config(kind, root: root.isEmpty ? '' : drive.ref(root)),
          tokens().encode(),
        );
        return manager;
      }

      _Drive shows() {
        final drive = _Drive(kind)
          ..add('shows', 'Shows', 'root', folder: true)
          ..add('show', 'Show', 'shows', folder: true);
        for (var season = 1; season <= 3; season++) {
          drive.add('s$season', 'Season $season', 'show', folder: true);
          for (var e = 1; e <= 4; e++) {
            drive.add('s${season}e$e', 'Show S0${season}E0$e.mkv', 's$season');
          }
        }
        return drive;
      }

      test('a scan asks for each folder once and for no parents', () async {
        final drive = shows();
        final manager = await manage(drive);
        final library = LibraryService(sqlite3.openInMemory());
        addTearDown(library.close);
        final id = library.addFileSource('account-a');
        drive.reset();
        await library.scan(id, manager);
        expect(library.fileSourceMediaCount(id), greaterThan(0));
        expect(drive.lists, hasLength(6));
        expect(drive.lists.toSet(), hasLength(6));
        // Only the root itself may be looked up.
        expect(drive.lookups.where((id) => id != 'root'), isEmpty);
        expect(drive.requests, lessThanOrEqualTo(10));
      });

      test('a Blu-ray and a DVD enter as their titles', () async {
        final drive = _Drive(kind, pageSize: 2)
          ..add('film', 'Arrival (2016)', 'root', folder: true)
          ..add('bd', 'BDMV', 'film', folder: true)
          ..add('streams', 'STREAM', 'bd', folder: true)
          ..add('menu', '00000.m2ts', 'streams')
          ..add('logo', '00001.m2ts', 'streams')
          ..add('main', '00800.m2ts', 'streams')
          ..add('heat', 'Heat (1995)', 'root', folder: true)
          ..add('dvd', 'VIDEO_TS', 'heat', folder: true)
          ..add('top', 'VIDEO_TS.VOB', 'dvd')
          ..add('part2', 'VTS_01_2.VOB', 'dvd')
          ..add('part1', 'VTS_01_1.VOB', 'dvd');
        drive.sizes['main'] = 30 * 1024 * 1024 * 1024;
        final manager = await manage(drive);
        final library = LibraryService(sqlite3.openInMemory());
        addTearDown(library.close);
        await library.scan(library.addFileSource('account-a'), manager);
        final files = library.db.select('SELECT item,name FROM resources');
        expect(
          {for (final r in files) r['item']: r['name']},
          {
            drive.ref('main'): 'Arrival (2016).m2ts',
            drive.ref('part1'): 'Heat (1995).VOB',
            drive.ref('part2'): 'Heat (1995) part 2.VOB',
          },
        );
        expect(
          (await library.queryAsync(topLevel: true)).map((r) => r['title']),
          unorderedEquals(['Arrival (2016).m2ts', 'Heat (1995).VOB']),
        );
      });

      test('looking around each episode reads its folder once', () async {
        final drive = shows();
        final manager = await manage(drive);
        for (var e = 1; e <= 4; e++) {
          final folder = await manager.parent(ref(drive.ref('s1e$e')));
          expect(folder!.id, drive.ref('s1'));
          expect(await manager.browseDirectory(folder), hasLength(4));
          expect((await manager.parent(folder))!.id, drive.ref('show'));
        }
        expect(drive.lists, ['s1@0']);
        // The first episode and its folders; the listing named the others.
        expect(drive.lookups.toSet().length, drive.lookups.length);
        expect(drive.lookups.length, lessThanOrEqualTo(5));

        // Someone who opens the folder sees what is there now.
        drive.add('new', 'New.mkv', 's1');
        final page = await manager.browse(
          'account-a',
          BrowseRequest(node: ref(drive.ref('s1'))),
        );
        expect(page.entries, hasLength(5));
      });

      test('the subtitles beside a film are listed and read', () async {
        final drive = _Drive(kind)
          ..add('films', 'Films', 'root', folder: true)
          ..add('film', 'Film.mkv', 'films')
          ..add('exact', 'Film.srt', 'films')
          ..add('chinese', 'Film.zh.srt', 'films')
          ..add('other', 'Other.srt', 'films')
          ..add('subs', 'Subs', 'films', folder: true)
          ..add('french', 'French.srt', 'subs');
        // Every file of the drive has 100 bytes.
        drive.intercept = (request) {
          final name = request.uri.pathSegments.last;
          if (request.uri.host != 'cdn.example' &&
              request.uri.queryParameters['alt'] != 'media') {
            return null;
          }
          final part = request.headers.value('Range') != null;
          return Response(
            part ? 206 : 200,
            ascii.encode(name.padRight(100)),
            raw: true,
            headers: {
              if (part) 'content-range': 'bytes 0-99/100',
              'content-length': '100',
            },
          );
        };
        final manager = await manage(drive);
        final stream = await manager.resolve(ref(drive.ref('film')));
        addTearDown(stream.release);
        drive.reset();
        final never = Completer<void>().future;
        final found = await stream.subtitles!(never);
        expect(
          [for (final s in found) (s.name, s.language, s.matchesTitle)],
          [
            ('Film.srt', null, true),
            ('Film.zh.srt', 'zh', false),
            ('French.srt', 'fr', false),
          ],
        );
        expect(drive.lists.toSet(), {'films@0', 'subs@0'});
        expect(
          [for (final s in found) ascii.decode(await s.read!(never)).trim()],
          ['exact', 'chinese', 'french'],
        );
      });

      test('the NFO of a show is read once for all its episodes', () async {
        final drive = shows()
          ..add('nfo', 'tvshow.nfo', 'show')
          ..add('own', 'Show S01E01.nfo', 's1');
        var title = 'Show';
        drive.intercept = (request) {
          if (request.uri.host != 'cdn.example' &&
              request.uri.queryParameters['alt'] != 'media') {
            return null;
          }
          drive.reads.add(request.uri);
          return Response(200, ascii.encode(title), raw: true);
        };
        final source = drive.open();
        final show = BrowseRequest(node: ref(drive.ref('show')));
        Future<String> read(String id, {int maxBytes = 1000}) async =>
            ascii.decode(
              await source.readAttachment(
                ref(drive.ref(id)),
                context,
                maxBytes: maxBytes,
              ),
            );
        await source.browse(show, context);
        for (var episode = 1; episode <= 4; episode++) {
          expect(await read('nfo'), 'Show');
        }
        expect(drive.reads, hasLength(1));
        await expectLater(read('nfo', maxBytes: 10), fails('quotaExceeded'));

        // Scanning or opening its folder again also reads it again.
        title = 'Renamed';
        await source.browse(show, context);
        expect(await read('nfo'), 'Renamed');
        expect(drive.reads, hasLength(2));

        // Nothing is kept for long, nor of a file that belongs to one video.
        source.reuseTime = Duration.zero;
        await read('nfo');
        expect(drive.reads, hasLength(3));
        source.reuseTime = const Duration(minutes: 1);
        await read('own');
        await read('own');
        expect(drive.reads, hasLength(5));
      });

      test('no API page is read twice while paging', () async {
        final drive = _Drive(kind);
        for (var i = 1; i <= 450; i++) {
          drive.add('f$i', 'E$i.mkv', 'root');
        }
        final manager = await manage(drive);
        drive.reset();
        final names = <String>[];
        int? offset = 0;
        while (offset != null) {
          final page = await manager.browse(
            'account-a',
            BrowseRequest(offset: offset),
          );
          names.addAll(page.entries.map((e) => e.name));
          offset = page.nextOffset;
        }
        expect(names, [for (var i = 1; i <= 450; i++) 'E$i.mkv']);
        expect(drive.lists, ['root@0', 'root@200', 'root@400']);
      });

      test(
        'folders come first; a huge folder is not read to its end',
        () async {
          final drive = _Drive(kind, pageSize: 20);
          for (var i = 1; i <= 400; i++) {
            drive.add('f$i', 'E$i.mkv', 'root');
            if (i == 30) drive.add('later', 'Season', 'root', folder: true);
          }
          final source = drive.open();
          final first = await source.browse(
            const BrowseRequest(limit: 10),
            context,
          );
          expect(first.entries.first.name, 'Season');
          expect(first.entries[1].name, 'E1.mkv');
          expect(first.entries[2].name, 'E2.mkv');
          expect(drive.lists, hasLength(5));

          final seen = <String>{};
          int? offset = 0;
          while (offset != null) {
            final page = await source.browse(
              BrowseRequest(offset: offset, limit: 50, allowRecent: true),
              context,
            );
            for (final entry in page.entries) {
              expect(seen.add(entry.ref.id), isTrue);
            }
            offset = page.nextOffset;
          }
          expect(seen, hasLength(401));
          expect(drive.lists, hasLength(21));
        },
      );

      test('what leaves the root is refused once the answers aged', () async {
        final drive = shows()..add('outside', 'Outside', 'root', folder: true);
        final source = drive.open(root: 'show')
          ..reuseTime = const Duration(milliseconds: 40);
        final season = BrowseRequest(node: ref(drive.ref('s1')));
        expect((await source.browse(season, context)).entries, hasLength(4));
        drive.files['s1']!.parent = 'outside';
        await Future<void>.delayed(const Duration(milliseconds: 60));
        await expectLater(
          source.browse(season, context),
          fails('permissionDenied'),
        );
        await expectLater(
          source.resolve(ResolveRequest(ref(drive.ref('s1e1'))), context),
          fails('permissionDenied'),
        );
      });

      test('another root applies at once', () async {
        final drive = shows();
        final manager = await manage(drive);
        final season = BrowseRequest(node: ref(drive.ref('s1')));
        await manager.browse('account-a', season);
        await manager.save(
          manager.configs.single.copyWith(cloudRootId: drive.ref('s2')),
          tokens().encode(),
        );
        await expectLater(
          manager.browse('account-a', season),
          fails('permissionDenied'),
        );
      });

      test(
        'playing from a listing needs one request before the video',
        () async {
          final drive = shows();
          final source = drive.open();
          await source.browse(
            BrowseRequest(node: ref(drive.ref('s1'))),
            context,
          );
          drive.reset();
          final stream = await source.resolve(
            ResolveRequest(ref(drive.ref('s1e1'))),
            context,
          );
          addTearDown(stream.release);
          for (var i = 0; i < 4; i++) {
            expect(await play(stream), 206);
          }
          // One read tells the length and version, then those of the player.
          expect(drive.reads, hasLength(5));
          expect(drive.reads.toSet(), hasLength(1));
          expect(
            drive.requests - drive.reads.length,
            kind == SourceKind.googledrive ? 0 : 1,
          );
        },
      );

      test('an expired link is replaced, a busy server asked again', () async {
        if (kind == SourceKind.googledrive) return;
        final drive = shows();
        final source = drive.open();
        final stream = await source.resolve(
          ResolveRequest(ref(drive.ref('s1e1'))),
          context,
        );
        addTearDown(stream.release);
        expect(await play(stream), 206);
        final before = drive.links;
        var busy = false;
        drive.intercept = (r) {
          if (r.uri.host != 'cdn.example') return null;
          if (r.uri.pathSegments.first == '$before') return Response(410, {});
          if (busy) return null;
          busy = true;
          return Response(429, {}, headers: {'retry-after': '0'});
        };
        expect(await play(stream), 206);
        expect(busy, isTrue);
        expect(drive.links, before + 1);
      });

      test('refusals say what is wrong', () async {
        final drive = shows();
        final source = drive.open();
        Future<void> refused(int status, String code, {Object? body}) async {
          drive.intercept = (r) =>
              r.uri.path.contains('children') ||
                  r.uri.path.contains('list_folder') ||
                  r.uri.path == '/drive/v3/files'
              ? Response(status, body ?? {}, headers: {'retry-after': '3600'})
              : null;
          await expectLater(
            source.browse(const BrowseRequest(), context),
            fails(code),
          );
        }

        await refused(403, 'permissionDenied');
        await refused(404, 'notFound');
        await refused(429, 'rateLimited');
        await refused(503, 'rateLimited');
        await refused(500, 'networkUnavailable');
        await expectLater(
          () {
            drive.intercept = (r) =>
                Response(429, {}, headers: {'retry-after': '3600'});
            return drive.open().browse(const BrowseRequest(), context);
          }(),
          throwsA(
            isA<PluginException>()
                .having((e) => e.message, 'message', appStrings.errSourceBusy)
                .having((e) => e.retryable, 'retryable', isTrue),
          ),
        );
        if (kind == SourceKind.googledrive) {
          Object reason(String value) => {
            'error': {
              'errors': [
                {'reason': value},
              ],
            },
          };
          await refused(
            403,
            'rateLimited',
            body: reason('downloadQuotaExceeded'),
          );
          await refused(
            403,
            'rateLimited',
            body: reason('userRateLimitExceeded'),
          );
          await refused(
            403,
            'permissionDenied',
            body: reason('insufficientFilePermissions'),
          );
          await refused(
            403,
            'authRequired',
            body: reason('insufficientPermissions'),
          );
        }
        if (kind == SourceKind.dropbox) {
          await refused(
            409,
            'notFound',
            body: {'error_summary': 'path/not_found/..'},
          );
        }
      });

      test('a file that is gone fails when it is opened', () async {
        final drive = shows();
        final source = drive.open();
        await expectLater(
          source.resolve(ResolveRequest(ref(drive.ref('gone'))), context),
          fails('notFound'),
        );
      });
    });
  }
}
