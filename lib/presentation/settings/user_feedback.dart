import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../l10n/generated/app_localizations.dart';
import '../shared/components/feedback/app_feedback.dart';

bool get canOpenUserFeedback => Sentry.isEnabled;

/// Open general feedback without associating it with an unrelated last error.
void openUserFeedback(BuildContext context) {
  final l = AppLocalizations.of(context);
  if (!canOpenUserFeedback) {
    showAppToast(context, l.userFeedbackUnavailable, kind: FeedbackKind.error);
    return;
  }

  final form = SentryFeedbackForm();
  form.options
    ..title = l.userFeedback
    ..formTitle = l.userFeedback
    ..messageLabel = l.userFeedbackMessage
    ..messagePlaceholder = l.userFeedbackPlaceholder
    ..nameLabel = l.userFeedbackName
    ..namePlaceholder = ''
    ..emailLabel = l.userFeedbackEmail
    ..emailPlaceholder = 'your.email@example.com'
    ..isNameRequired = false
    ..isEmailRequired = false
    ..useSentryUser = false
    ..showBranding = false
    ..showCaptureScreenshot = false
    ..submitButtonLabel = l.userFeedbackSubmit
    ..cancelButtonLabel = l.cancel
    ..successMessageText = l.userFeedbackSuccess
    ..submitErrorMessageText = l.userFeedbackError
    ..validationErrorLabel = l.userFeedbackRequired
    ..isRequiredLabel = l.userFeedbackRequiredLabel;

  Navigator.of(context).push(
    MaterialPageRoute<void>(
      settings: const RouteSettings(name: 'UserFeedbackPage'),
      builder: (context) {
        final theme = Theme.of(context);
        // The SDK scaffold inherits our transparent app scaffold background.
        // Give this route its own surface so settings cannot show through.
        return Theme(
          data: theme.copyWith(
            scaffoldBackgroundColor: theme.colorScheme.surfaceContainerLowest,
          ),
          child: form,
        );
      },
    ),
  );
}
