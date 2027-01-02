import 'package:flutter/widgets.dart';

import 'generated/app_localizations.dart';

export 'generated/app_localizations.dart';

AppLocalizations _current = lookupAppLocalizations(const Locale('en'));

/// The App's strings in the active UI language, for code that has no
/// [BuildContext] (services, data sources, error messages). Widgets should
/// keep using `AppLocalizations.of(context)`.
///
/// The App updates this whenever its resolved locale changes (see
/// `OpenPlayXApp`); until then it is English.
AppLocalizations get appStrings => _current;

/// Called by the App with the localizations of its resolved locale.
void setAppStrings(AppLocalizations strings) => _current = strings;

/// User-facing text for a failed sync. Codes with a known cause get their own
/// sentence; the rest fall back to the generic message showing the code.
String syncFailureText(AppLocalizations l, String code) => switch (code) {
  // The Space's plan no longer covers this member (expired or downgraded).
  'app_update_required' => l.updateRequiredSync,
  'member_sync_paused' => l.syncMemberPaused,
  'member_limit' => l.billingMemberLimit,
  'sync_unavailable' => l.syncFailureUnavailable,
  'network_error' || 'timeout' || 'connection_failed' => l.syncFailureNetwork,
  'space_storage_full' => l.syncFailureStorageFull,
  'unauthorized' ||
  'invalid_session' ||
  'session_expired' ||
  'sync_device_revoked' => l.syncFailureAuth,
  'invalid_recovery_key' => l.syncSpaceRecoveryKeyInvalid,
  _ => l.syncFailure(code),
};
