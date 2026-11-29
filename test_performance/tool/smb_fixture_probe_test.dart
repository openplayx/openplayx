import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/sources/file_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';

void main() {
  test('local 100k SMB fixture speaks the actual source protocol', () async {
    final parent = Zone.current;
    await IOOverrides.runZoned(
      () async {
        final plugin = SmbPlugin(
          const SourceConfig(
            id: 'fixture',
            kind: SourceKind.smb,
            name: 'Fixture',
            address: 'smb://127.0.0.1/benchmark',
            username: '',
          ),
          '',
        );
        try {
          final timer = Stopwatch()..start();
          final first = await plugin.browse(
            const BrowseRequest(limit: 60),
            CallContext.forInstance('fixture'),
          );
          expect(first.entries, hasLength(60));
          expect(first.nextOffset, 60);
          final cold = timer.elapsedMilliseconds;
          timer.reset();
          final second = await plugin.browse(
            const BrowseRequest(offset: 60, limit: 60),
            CallContext.forInstance('fixture'),
          );
          expect(second.entries, hasLength(60));
          var count = first.entries.length + second.entries.length;
          var offset = second.nextOffset;
          final ids = {
            ...first.entries.map((e) => e.ref.id),
            ...second.entries.map((e) => e.ref.id),
          };
          while (offset != null) {
            final page = await plugin.browse(
              BrowseRequest(offset: offset, limit: 500),
              CallContext.forInstance('fixture'),
            );
            count += page.entries.length;
            ids.addAll(page.entries.map((e) => e.ref.id));
            offset = page.nextOffset;
          }
          expect(
            count,
            100001,
          ); // 100k media plus the synthetic fixture marker.
          expect(ids, hasLength(count));
          expect(
            first.entries
                .map((e) => e.ref.id)
                .toSet()
                .intersection(second.entries.map((e) => e.ref.id).toSet()),
            isEmpty,
          );
          // ignore: avoid_print
          print(
            '100k SMB fixture cold=$cold ms, cached page=${timer.elapsedMilliseconds} ms',
          );
        } finally {
          await plugin.dispose();
        }
      },
      socketConnect:
          (
            dynamic host,
            int port, {
            dynamic sourceAddress,
            int sourcePort = 0,
            Duration? timeout,
          }) => parent.run(
            () => Socket.connect(
              host,
              1445,
              sourceAddress: sourceAddress,
              sourcePort: sourcePort,
              timeout: timeout,
            ),
          ),
    );
  }, timeout: const Timeout(Duration(minutes: 3)));
}
