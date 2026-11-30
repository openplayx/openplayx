import 'dart:io';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';

import '../remote_access/relay_subscription_test.dart' show profile, joinSpace;

import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/remote_access/remote_access_service.dart';
import 'package:openplayx/data/remote_access/remote_config.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'runtime SMB provider retains resolved Relay route and never dials LAN',
    () async {
      final configuration = SourceConfigurationService(sqlite3.openInMemory());
      final response = profile(readyNode: 'node_a');
      response['services'] = [
        {'serviceId': 'smb', 'remotePort': 18445},
      ];
      response['serviceStatus'] = [
        {
          'serviceId': 'smb',
          'readyNodeIds': ['node_a'],
        },
      ];
      final remote = RemoteAccessService(
        configuration.db,
        spaceSubscription: RelaySubscription(
          configuration.db,
          namespace: 'sync_space',
          client: MockClient(
            (_) async => http.Response(jsonEncode(response), 200),
          ),
        ),
      );
      await joinSpace(remote);
      final manager = SourceManager(
        configuration: configuration,
        remoteAccess: remote,
      );
      addTearDown(() async {
        await manager.dispose();
        configuration.close();
      });
      await manager.save(
        const SourceConfig(
          id: 'remote-smb',
          kind: SourceKind.smb,
          name: 'Remote SMB',
          address: 'smb://192.0.2.200/share',
          username: 'fixture-user',
          remote: SourceRemote(proxy: 'smb'),
        ),
        'fixture-smb-password',
      );
      var directSockets = 0;
      await IOOverrides.runZoned(
        () async {
          await expectLater(
            manager.browse('remote-smb', const BrowseRequest()),
            throwsA(
              // The Relay core is not available in tests: the route is still
              // the Relay one, and the LAN address is never dialled.
              isA<PluginException>().having(
                (e) => e.code,
                'code',
                'remoteCoreUnavailable',
              ),
            ),
          );
        },
        socketConnect:
            (
              host,
              port, {
              sourceAddress,
              int sourcePort = 0,
              Duration? timeout,
            }) async {
              directSockets++;
              throw StateError('Remote source must never dial LAN');
            },
      );
      expect(directSockets, 0);
    },
  );
}
