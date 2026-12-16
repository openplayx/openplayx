import 'package:flutter/material.dart';

import '../../capabilities/library/library_service.dart';
import '../../capabilities/sources/source_manager.dart';
import '../../data/remote_access/discovered_source.dart';
import 'scan_scope_page.dart';
import 'source_instance_form.dart';

/// Shared by Sources and Add Video. Discovery never starts a scan itself.
Future<bool> setupConnectorSource(
  BuildContext context,
  SourceManager sources,
  DiscoveredSource entry, {
  LibraryService? library,
}) async {
  if (!entry.enabled || entry.kind == null) return false;
  final existing = sources.configs
      .where(
        (c) =>
            c.remote?.accountId == entry.accountId &&
            c.remote?.proxy == entry.serviceId,
      )
      .firstOrNull;
  // First setup starts from the Connector's account; its password fills in
  // when this device holds the space key it was sealed with.
  final secret = existing == null ? await sources.connectorSecret(entry) : null;
  if (!context.mounted) return false;
  return await Navigator.of(context).push<bool>(
        MaterialPageRoute(
          settings: const RouteSettings(name: 'ConnectorSourceSetup'),
          builder: (_) => SourceInstanceForm(
            manager: sources,
            initial: existing ?? entry.draft(),
            initialSecret: secret,
            onAddToHome: library == null
                ? null
                : (id) async {
                    if (!context.mounted) return false;
                    final selection = await Navigator.of(
                      context,
                    ).push<ScanScopeSelection>(
                      MaterialPageRoute(
                        settings: const RouteSettings(name: 'ScanScopePage'),
                        builder: (_) => ScanScopePage(
                          sources: sources,
                          source: id,
                          library: library,
                          forHome: true,
                          requireFolder:
                              entry.kind!.remoteOnly || !entry.kind!.files,
                        ),
                      ),
                    );
                    if (selection == null || !context.mounted) return false;
                    final String binding;
                    if (selection.reused case final reused?) {
                      if (!reused.enabled) {
                        library.setFileSourceEnabled(reused.id, true);
                      }
                      binding = reused.id;
                    } else {
                      final scope = selection.entry!;
                      binding = await library.addToHomeAsync(
                        id,
                        root: scope.ref.id,
                        name: scope.name,
                        entry: scope,
                      );
                    }
                    library.startScan(binding, sources);
                    return true;
                  },
          ),
        ),
      ) ??
      false;
}
