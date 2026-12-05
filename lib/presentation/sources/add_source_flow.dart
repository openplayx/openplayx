import 'package:material_ui/material_ui.dart';

import '../../capabilities/library/library_service.dart';
import '../../capabilities/sources/source_manager.dart';
import '../../core/capabilities/source_capability.dart';
import '../../data/sources/source_config.dart';
import '../../l10n/generated/app_localizations.dart';
import '../shared/components/feedback/app_feedback.dart';
import 'scan_scope_page.dart';
import 'source_instance_form.dart';

/// The one "add source" entry, shared by the Home and Sources add buttons.
///
/// The page lists Connector-discovered sources first and the manual form
/// below. From Home ([addToHome]), a manually added connection also gets a
/// confirmed scope on Home and starts indexing before the page closes.
Future<bool> openAddSource(
  BuildContext context,
  SourceManager sources, {
  LibraryService? library,
  bool addToHome = false,
}) async =>
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'SourceInstanceForm'),
        builder: (route) => SourceInstanceForm(
          manager: sources,
          library: library,
          onAddToHome: addToHome && library != null
              ? (id) => _bindToHome(route, sources, library, id)
              : null,
        ),
      ),
    ) ??
    false;

// SMB hosts and S3 endpoints must choose a share/bucket. Media servers
// choose a library; no implicit traversal of every library on the server.
bool _needsFolder(SourceConfig config) =>
    !config.isFileSource ||
    (config.kind == SourceKind.smb || config.kind == SourceKind.s3) &&
        Uri.parse(config.address).path.replaceAll('/', '').isEmpty;

Future<bool> _bindToHome(
  BuildContext context,
  SourceManager sources,
  LibraryService library,
  String id,
) async {
  final l = AppLocalizations.of(context);
  try {
    final config = sources.configs.firstWhere((c) => c.id == id);
    SourceEntry? scope;
    if (_needsFolder(config)) {
      scope = await Navigator.of(context).push<SourceEntry>(
        MaterialPageRoute(
          settings: const RouteSettings(name: 'ScanScopePage'),
          builder: (_) => ScanScopePage(
            sources: sources,
            source: id,
            forHome: true,
            requireFolder: true,
          ),
        ),
      );
      if (scope == null || !context.mounted) return false;
    }
    final binding = await library.addToHomeAsync(
      id,
      root: scope?.ref.id,
      name: scope == null || scope.ref.id.isEmpty
          ? config.titleName
          : scope.name,
      entry: scope,
    );
    library.startScan(binding, sources);
    return true;
  } catch (_) {
    if (context.mounted) {
      showAppToast(context, l.homeBindingFailed, kind: FeedbackKind.error);
    }
    return false;
  }
}
