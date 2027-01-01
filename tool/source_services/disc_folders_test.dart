import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:sqlite3/sqlite3.dart';

/// Scans the discs on the servers of disc_folders.sh. Run that script, not
/// this file.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final (kind, address) in [
    (SourceKind.smb, 'smb://127.0.0.1:20448/media'),
    (SourceKind.webdav, 'http://127.0.0.1:28083/media'),
    (SourceKind.ftp, 'ftp://127.0.0.1:22126/media'),
    (SourceKind.sftp, 'sftp://127.0.0.1:22227/media'),
    (SourceKind.s3, 'http://127.0.0.1:29003/media'),
    (SourceKind.dlna, ''),
  ]) {
    test(kind.name, () async {
      HttpOverrides.global = null;
      final manager = SourceManager(
        configuration: SourceConfigurationService(sqlite3.openInMemory()),
      );
      final library = LibraryService(sqlite3.openInMemory());
      addTearDown(() async {
        await manager.dispose();
        library.close();
      });
      final relay = kind == SourceKind.dlna ? await _relayDlna() : null;
      if (relay != null) addTearDown(() => relay.close(force: true));
      await manager.save(
        SourceConfig(
          id: 's',
          kind: kind,
          name: '',
          address: relay == null
              ? address
              : 'http://127.0.0.1:${relay.port}/rootDesc.xml',
          username: relay == null ? 'openplayx-test' : '',
        ),
        relay == null ? 'test-only-password' : '',
      );
      final scope = library.addFileSource('s');
      // The second scan must change nothing.
      for (var scan = 1; scan <= 2; scan++) {
        await library.scan(scope, manager);
        final files = {
          for (final r in library.db.select(
            'SELECT r.name,r.item FROM evidence e '
            'JOIN resources r ON r.id=e.resource_id WHERE e.available=1',
          ))
            r['name'] as String: (r['item'] as String).split('/').last,
        };
        final cards = [
          for (final r in await library.queryAsync(topLevel: true))
            r['title'] as String,
        ]..sort();
        // ignore: avoid_print
        print('${kind.name}, scan $scan: $cards\n  $files');
        // A DLNA server tells neither extensions nor file names.
        final dlna = relay != null;
        String shown(String name) =>
            dlna ? name.replaceFirst(RegExp(r'\.\w+$'), '') : name;
        const wanted = {
          'Arrival (2016).m2ts': '00800.m2ts',
          'Friends S01 Disc 1 - 1.m2ts': '00002.m2ts',
          'Friends S01 Disc 1 - 2.m2ts': '00003.m2ts',
          'Friends S01 Disc 1 - 3.m2ts': '00004.m2ts',
          'Heat (1995).VOB': 'VTS_02_1.VOB',
          'Heat (1995) part 2.VOB': 'VTS_02_2.VOB',
          'Heat (1995) part 3.VOB': 'VTS_02_3.VOB',
          'Totoro (1988).vob': 'vts_01_1.vob',
          'Plain (2020).mp4': 'Plain (2020).mp4',
        };
        expect(
          dlna ? files.keys.toSet() : files,
          dlna ? wanted.keys.map(shown).toSet() : wanted,
        );
        // The files of a DVD title share one card.
        expect(cards, [
          for (final name in [
            'Arrival (2016).m2ts',
            'Friends S01 Disc 1 - 1.m2ts',
            'Friends S01 Disc 1 - 2.m2ts',
            'Friends S01 Disc 1 - 3.m2ts',
            'Heat (1995).VOB',
            'Plain (2020).mp4',
            'Totoro (1988).vob',
          ])
            shown(name),
        ]);
      }
    });
  }
}

/// MiniDLNA names the address of its container, which this computer cannot
/// reach. Passes requests on and puts its own address in the lists.
Future<HttpServer> _relayDlna() async {
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
  final client = HttpClient();
  server.listen((request) async {
    final body = await request.expand((bytes) => bytes).toList();
    final upstream = await client.openUrl(
      request.method,
      Uri.parse('http://127.0.0.1:28201${request.uri}'),
    );
    for (final name in ['content-type', 'soapaction', 'range']) {
      final value = request.headers.value(name);
      if (value != null) upstream.headers.set(name, value);
    }
    upstream.contentLength = body.length;
    upstream.add(body);
    final answer = await upstream.close();
    var bytes = await answer.expand((bytes) => bytes).toList();
    final response = request.response..statusCode = answer.statusCode;
    for (final name in ['content-type', 'content-range', 'accept-ranges']) {
      final value = answer.headers.value(name);
      if (value != null) response.headers.set(name, value);
    }
    if ('${answer.headers.contentType}'.contains('xml')) {
      bytes = utf8.encode(
        utf8
            .decode(bytes)
            .replaceAll(
              RegExp(r'http://[\d.]+:8200/'),
              'http://127.0.0.1:${server.port}/',
            ),
      );
    }
    response.contentLength = request.method == 'HEAD'
        ? answer.contentLength
        : bytes.length;
    if (request.method != 'HEAD') response.add(bytes);
    await response.close();
  }, onDone: () => client.close(force: true));
  return server;
}
