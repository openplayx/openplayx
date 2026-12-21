import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/feedback/app_feedback.dart';
import '../shared/components/settings/settings_section.dart';
import '../shared/components/forms/text_context_menu.dart';

bool get canOpenUserFeedback => Sentry.isEnabled;

class _UserFeedbackDraft {
  String message = '';
  String steps = '';
  String name = '';
  String email = '';
  bool attachDiagnostics = false;

  bool get hasContent =>
      message.trim().isNotEmpty ||
      steps.trim().isNotEmpty ||
      name.trim().isNotEmpty ||
      email.trim().isNotEmpty;

  void clear() {
    message = '';
    steps = '';
    name = '';
    email = '';
    attachDiagnostics = false;
  }
}

final _feedbackDraft = _UserFeedbackDraft();

/// Unified feedback form shared by Settings -> User feedback and
/// Diagnostics -> Report & feedback.
///
/// Preserves unsent drafts in memory across back navigation and clears them
/// once submission succeeds.
class UserFeedbackForm extends StatefulWidget {
  const UserFeedbackForm({
    super.key,
    this.diagnosticContext,
    this.diagnosticReportBuilder,
    this.onAttachChanged,
    this.onSubmitted,
    this.includeContactFields = true,
  });

  /// Optional diagnostic summary shown when opened from Diagnostics.
  final String? diagnosticContext;

  /// When provided, shows the optional diagnostic report attachment switch and
  /// reproduction steps field.
  final String Function()? diagnosticReportBuilder;

  final ValueChanged<bool>? onAttachChanged;
  final VoidCallback? onSubmitted;
  final bool includeContactFields;

  /// Clears any preserved unsent draft (useful in tests or logout).
  static void clearDraft() => _feedbackDraft.clear();

  @override
  State<UserFeedbackForm> createState() => _UserFeedbackFormState();
}

class _UserFeedbackFormState extends State<UserFeedbackForm> {
  late final TextEditingController _message;
  late final TextEditingController _steps;
  late final TextEditingController _name;
  late final TextEditingController _email;
  late bool _attach;
  late bool _restoredDraft;
  bool _busy = false;
  String? _validationError;
  String? _submitError;

  bool get _hasDiagnosticReport => widget.diagnosticReportBuilder != null;

  @override
  void initState() {
    super.initState();
    _restoredDraft = _feedbackDraft.hasContent;
    _message = TextEditingController(text: _feedbackDraft.message)
      ..addListener(_syncDraft);
    _steps = TextEditingController(text: _feedbackDraft.steps)
      ..addListener(_syncDraft);
    _name = TextEditingController(text: _feedbackDraft.name)
      ..addListener(_syncDraft);
    _email = TextEditingController(text: _feedbackDraft.email)
      ..addListener(_syncDraft);
    _attach = _hasDiagnosticReport ? _feedbackDraft.attachDiagnostics : false;
  }

  void _syncDraft() {
    _feedbackDraft
      ..message = _message.text
      ..steps = _steps.text
      ..name = _name.text
      ..email = _email.text;
    if (_validationError != null && _message.text.trim().isNotEmpty) {
      setState(() => _validationError = null);
    }
  }

  @override
  void dispose() {
    _message
      ..removeListener(_syncDraft)
      ..dispose();
    _steps
      ..removeListener(_syncDraft)
      ..dispose();
    _name
      ..removeListener(_syncDraft)
      ..dispose();
    _email
      ..removeListener(_syncDraft)
      ..dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (_busy) return;
    final l = AppLocalizations.of(context);
    final description = _message.text.trim();
    if (description.isEmpty) {
      setState(() {
        _validationError = l.userFeedbackRequired;
        _submitError = null;
      });
      return;
    }

    final parts = <String>[description];
    final steps = _steps.text.trim();
    if (_hasDiagnosticReport && steps.isNotEmpty) {
      parts.add('${l.diagReproSteps}\n$steps');
    }
    final contextSummary = widget.diagnosticContext?.trim();
    if (contextSummary != null && contextSummary.isNotEmpty) {
      parts.add('${l.userFeedbackContextTitle}\n$contextSummary');
    }
    final fullMessage = parts.join('\n\n');
    final name = _name.text.trim();
    final email = _email.text.trim();
    final attachment = _attach ? widget.diagnosticReportBuilder?.call() : null;

    setState(() {
      _busy = true;
      _validationError = null;
      _submitError = null;
    });
    try {
      final id = await Sentry.captureFeedback(
        SentryFeedback(
          message: fullMessage,
          name: name.isEmpty ? null : name,
          contactEmail: email.isEmpty ? null : email,
        ),
        withScope: (scope) async {
          await scope.clear();
          if (attachment != null) {
            scope.addAttachment(
              SentryAttachment.fromIntList(
                utf8.encode(attachment),
                'openplayx-diagnostics.json',
                contentType: 'application/json',
              ),
            );
          }
        },
      );
      if (id == SentryId.empty()) {
        throw StateError('feedback_unavailable');
      }
      _feedbackDraft.clear();
      if (mounted) {
        _message.clear();
        _steps.clear();
        _name.clear();
        _email.clear();
        setState(() {
          _attach = false;
          _restoredDraft = false;
        });
        showAppToast(context, l.userFeedbackSuccess, kind: FeedbackKind.success);
        widget.onSubmitted?.call();
      }
    } catch (_) {
      if (mounted) {
        setState(() => _submitError = l.userFeedbackError);
        showAppToast(context, l.userFeedbackError, kind: FeedbackKind.error);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final diagnosticContext = widget.diagnosticContext?.trim();
    return Column(
      key: const ValueKey('user-feedback-form'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (diagnosticContext != null && diagnosticContext.isNotEmpty) ...[
          AppAlert(
            key: const ValueKey('user-feedback-context'),
            title: l.userFeedbackContextTitle,
            description: diagnosticContext,
          ),
          const SizedBox(height: 12),
        ],
        if (_restoredDraft) ...[
          AppAlert(
            key: const ValueKey('user-feedback-draft-hint'),
            title: l.userFeedbackDraftRestored,
          ),
          const SizedBox(height: 12),
        ],
        TextField(
          contextMenuBuilder: buildTextContextMenu,
          key: const ValueKey('user-feedback-message'),
          controller: _message,
          enabled: !_busy,
          maxLines: 4,
          maxLength: 2000,
          decoration: InputDecoration(
            labelText: '${l.userFeedbackMessage} ${l.userFeedbackRequiredLabel}',
            hintText: l.userFeedbackPlaceholder,
            errorText: _validationError,
          ),
        ),
        if (_hasDiagnosticReport) ...[
          const SizedBox(height: 8),
          TextField(
            contextMenuBuilder: buildTextContextMenu,
            key: const ValueKey('user-feedback-steps'),
            controller: _steps,
            enabled: !_busy,
            maxLines: 3,
            maxLength: 2000,
            decoration: InputDecoration(labelText: l.diagReproSteps),
          ),
        ],
        if (widget.includeContactFields) ...[
          const SizedBox(height: 8),
          TextField(
            contextMenuBuilder: buildTextContextMenu,
            key: const ValueKey('user-feedback-name'),
            controller: _name,
            enabled: !_busy,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(labelText: l.userFeedbackName),
          ),
          const SizedBox(height: 8),
          TextField(
            contextMenuBuilder: buildTextContextMenu,
            key: const ValueKey('user-feedback-email'),
            controller: _email,
            enabled: !_busy,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            decoration: InputDecoration(
              labelText: l.userFeedbackEmail,
              hintText: 'your.email@example.com',
            ),
          ),
        ],
        if (_hasDiagnosticReport) ...[
          const SizedBox(height: 8),
          SettingsRow(
            title: l.diagAttach,
            control: ShadSwitch(
              key: const ValueKey('user-feedback-attach-diagnostics'),
              value: _attach,
              enabled: !_busy,
              onChanged: (value) {
                _feedbackDraft.attachDiagnostics = value;
                setState(() => _attach = value);
                widget.onAttachChanged?.call(value);
              },
            ),
          ),
        ],
        if (_submitError != null) ...[
          const SizedBox(height: 8),
          AppAlert.error(title: _submitError!),
        ],
        const SizedBox(height: 12),
        ShadButton(
          key: const ValueKey('user-feedback-submit'),
          onPressed: _busy ? null : _send,
          child: Text(l.userFeedbackSubmit),
        ),
      ],
    );
  }
}

class UserFeedbackPage extends StatelessWidget {
  const UserFeedbackPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AppPage(
      title: Text(l.userFeedback),
      pageContext: const PageContextData(pageType: 'user_feedback'),
      body: SettingsListView(
        children: [
          SettingsSection(
            children: [
              UserFeedbackForm(
                onSubmitted: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Open general feedback without associating it with an unrelated last error.
void openUserFeedback(BuildContext context) {
  final l = AppLocalizations.of(context);
  if (!canOpenUserFeedback) {
    showAppToast(context, l.userFeedbackUnavailable, kind: FeedbackKind.error);
    return;
  }

  Navigator.of(context).push(
    MaterialPageRoute<void>(
      settings: const RouteSettings(name: 'UserFeedbackPage'),
      builder: (_) => const UserFeedbackPage(),
    ),
  );
}
