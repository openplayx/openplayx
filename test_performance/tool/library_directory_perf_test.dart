import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/sources/file_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';

void main() {
  test('real SMB directory pages use the isolated snapshot', () async {
    const address = String.fromEnvironment('MOVIE_SMB_ADDRESS');
    expect(address, isNotEmpty, reason: 'Pass build/integration-defines.json');
    final plugin = SmbPlugin(
      const SourceConfig(
        id: 'directory-perf',
        kind: SourceKind.smb,
        name: 'SMB benchmark',
        address: address,
        username: String.fromEnvironment('MOVIE_SMB_USER'),
      ),
      const String.fromEnvironment('MOVIE_SMB_PASSWORD'),
      background: true,
    );
    try {
      final watch = Stopwatch()..start();
      var page = await plugin.browse(
        const BrowseRequest(limit: 60),
        CallContext.forInstance('directory-perf'),
      );
      final first = watch.elapsedMilliseconds;
      watch.reset();
      final ids = <String>{};
      var requests = 1;
      while (true) {
        for (final entry in page.entries) {
          expect(
            ids.add(entry.ref.id),
            isTrue,
            reason: 'Duplicate directory item',
          );
        }
        final offset = page.nextOffset;
        if (offset == null) break;
        page = await plugin.browse(
          BrowseRequest(offset: offset, limit: 60),
          CallContext.forInstance('directory-perf'),
        );
        requests++;
      }
      // Do not print filenames, credentials or endpoint addresses.
      // ignore: avoid_print
      print(
        'SMB directory: entries=${ids.length}, pages=$requests, first=$first ms, remaining=${watch.elapsedMilliseconds} ms',
      );
    } finally {
      await plugin.dispose();
    }
  }, timeout: const Timeout(Duration(minutes: 3)));
}
