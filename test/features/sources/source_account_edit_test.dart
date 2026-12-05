import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/sources/cloud_oauth.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/presentation/sources/source_instance_form.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_section.dart';

import '../../app_test_host.dart';
import '../../data/sources/cloud_sources_test.dart' show Client, Response;
import 'source_flow_test.dart' show MemorySources;

class _CloudSources extends MemorySources {
  @override
  Future<String?> storedSecret(String id) async => 'saved-token';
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

void main() {
  testWidgets(
    'editing a cloud source navigates folders and disconnects only that account',
    (tester) async {
      tester.view.physicalSize = const Size(1200, 2200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      const source = SourceConfig(
        id: 'dropbox',
        kind: SourceKind.dropbox,
        name: 'My Dropbox',
        address: 'dropbox://account',
        hasSecret: true,
      );
      final sources = _CloudSources()..saved.add(source);
      sources.saved.add(
        const SourceConfig(
          id: 'other',
          kind: SourceKind.local,
          name: 'Other',
          address: '/media',
        ),
      );
      final client = Client(
        (request) => Response(
          200,
          request.uri.path.endsWith('/get_metadata')
              ? {
                  '.tag': 'folder',
                  'id': 'id:movies',
                  'name': 'Movies',
                  'path_lower': '/movies',
                }
              : {
                  'entries': [
                    {
                      '.tag': 'folder',
                      'id': 'id:movies',
                      'name': 'Movies',
                      'path_lower': '/movies',
                    },
                  ],
                  'has_more': false,
                  'cursor': 'end',
                },
        ),
      );
      await HttpOverrides.runZoned(() async {
        await tester.pumpWidget(
          TestApp(
            home: Builder(
              builder: (context) => TextButton(
                onPressed: () => Navigator.of(context).push<bool>(
                  MaterialPageRoute(
                    builder: (_) =>
                        SourceInstanceForm(manager: sources, initial: source),
                  ),
                ),
                child: const Text('edit'),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('edit'));
        await tester.pumpAndSettle();
        final strings = AppLocalizations.of(
          tester.element(find.byType(SourceInstanceForm)),
        );
        Future<void> row(String label) async {
          final target = find
              .ancestor(
                of: find.text(label),
                matching: find.byType(SettingsRow),
              )
              .first;
          await tester.ensureVisible(target);
          await tester.runAsync(() async {
            await tester.tap(target);
            await Future<void>.delayed(const Duration(milliseconds: 50));
          });
          await tester.pumpAndSettle();
        }

        await row(strings.cloudRoot);
        expect(find.text('Movies'), findsOneWidget);
        await row('Movies');
        expect(find.text(strings.backToParent), findsOneWidget);
        await row(strings.backToParent);
        expect(find.text(strings.backToParent), findsNothing);
        await row(strings.cloudDisconnect);
        expect(find.byType(SourceInstanceForm), findsNothing);
        expect(sources.saved.map((s) => s.id), ['other']);
        expect(
          client.requests.every(
            (r) => r.headers.value('authorization') == 'Bearer access',
          ),
          isTrue,
        );
      }, createHttpClient: (_) => client);
    },
  );
}
