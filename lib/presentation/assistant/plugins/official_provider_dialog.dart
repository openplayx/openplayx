import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../assistant/plugins/external/external_service_registry.dart';
import '../../../assistant/plugins/external/external_service_setup.dart';
import '../../../assistant/plugins/external/official_provider.dart';
import '../../../l10n/l10n.dart';
import '../../shared/components/forms/secret_input.dart';

Future<ExternalService?> showTavilyKeyDialog(
  BuildContext context,
  ExternalServiceSetup setup,
) => showDialog<ExternalService>(
  context: context,
  builder: (context) => _TavilyKeyDialog(setup: setup),
);

class _TavilyKeyDialog extends StatefulWidget {
  const _TavilyKeyDialog({required this.setup});
  final ExternalServiceSetup setup;

  @override
  State<_TavilyKeyDialog> createState() => _TavilyKeyDialogState();
}

class _TavilyKeyDialogState extends State<_TavilyKeyDialog> {
  final _key = SecretController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _key.dispose();
    super.dispose();
  }

  Future<void> _connect() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final saved = await widget.setup.connectOfficial(
        OfficialProvider.tavily,
        key: _key.text,
        active: () => mounted && (ModalRoute.of(context)?.isCurrent ?? false),
      );
      if (mounted) Navigator.pop(context, saved);
    } on ExternalServiceException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (_) {
      if (mounted) setState(() => _error = appStrings.actionFailedRetry);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _getKey() async {
    try {
      if (await launchUrl(
        Uri.https('app.tavily.com', '/home'),
        mode: LaunchMode.externalApplication,
      )) {
        return;
      }
    } catch (_) {
      // Surface browser launch failures in the form.
    }
    if (mounted) setState(() => _error = appStrings.actionFailedRetry);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l.extOfficialConnectTavily),
      scrollable: true,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.extOfficialKeyNotice),
          TextButton(
            onPressed: _busy ? null : _getKey,
            child: Text(l.extOfficialGetKey),
          ),
          SecretInput(
            key: const ValueKey('official-tavily-key'),
            controller: _key,
            enabled: !_busy,
            placeholder: l.extOfficialKey,
            onChanged: (_) => setState(() => _error = null),
          ),
          if (_error != null)
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel),
        ),
        FilledButton(
          onPressed: _busy || _key.text.trim().isEmpty ? null : _connect,
          child: Text(_busy ? l.extConnecting : l.extOfficialVerify),
        ),
      ],
    );
  }
}
