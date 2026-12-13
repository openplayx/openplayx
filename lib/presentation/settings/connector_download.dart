import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../l10n/l10n.dart';
import '../shared/components/feedback/app_feedback.dart';

/// Website routes are defined in web/src/locales.mjs.
Uri connectorDownloadUri(Locale locale) {
  var prefix = '';
  if (locale.languageCode == 'zh') {
    final traditional =
        locale.scriptCode == 'Hant' ||
        const {'TW', 'HK', 'MO'}.contains(locale.countryCode);
    prefix = traditional ? '/zh-Hant' : '/zh';
  }
  return Uri.https('openplayx.com', '$prefix/download/connector/');
}

Future<void> openConnectorDownload(BuildContext context) async {
  final uri = connectorDownloadUri(Localizations.localeOf(context));
  try {
    if (await launchUrl(uri, mode: LaunchMode.externalApplication)) return;
  } catch (_) {
    // A missing browser and a rejected launch use the same feedback.
  }
  if (context.mounted) {
    showAppToast(
      context,
      AppLocalizations.of(context).spaceConnectorDownloadFailed,
      kind: FeedbackKind.error,
    );
  }
}
