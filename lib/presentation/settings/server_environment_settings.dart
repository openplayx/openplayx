import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../data/configuration/server_environment.dart';
import '../../data/storage/app_directories.dart';
import '../../l10n/generated/app_localizations.dart';
import '../shared/components/feedback/app_feedback.dart';
import '../shared/components/settings/settings_section.dart';

class ServerEnvironmentSettings extends StatefulWidget {
  const ServerEnvironmentSettings({super.key});

  @override
  State<ServerEnvironmentSettings> createState() =>
      _ServerEnvironmentSettingsState();
}

class _ServerEnvironmentSettingsState extends State<ServerEnvironmentSettings> {
  bool _saving = false;
  bool _failed = false;

  Future<void> _select(ServerTarget target) async {
    if (_saving || target == ServerEnvironment.selected) return;
    final l = AppLocalizations.of(context);
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.serverSwitchTitle),
        content: Text(l.serverSwitchDescription),
        actions: [
          ShadButton.outline(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l.cancel),
          ),
          ShadButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l.save),
          ),
        ],
      ),
    );
    if (accepted != true || !mounted) return;
    setState(() {
      _saving = true;
      _failed = false;
    });
    try {
      await ServerEnvironment.select(target, await appRootSupportDirectory());
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsChoiceRow<ServerTarget>(
          key: const ValueKey('server-environment'),
          title: l.serverEnvironment,
          description:
              '${l.serverEnvironmentDescription}\n${ServerEnvironment.origin}',
          value: ServerEnvironment.selected,
          options: {
            ServerTarget.production: l.serverProduction,
            ServerTarget.test: l.serverTest,
          },
          enabled: !_saving,
          onChanged: _select,
        ),
        if (ServerEnvironment.restartRequired)
          AppAlert(
            title: l.serverRestartRequired,
            description: l.serverRestartDescription,
          ),
        if (_failed)
          AppAlert.error(
            title: l.preferenceSaveFailed,
            description: l.preferenceSaveRetry,
          ),
      ],
    );
  }
}
