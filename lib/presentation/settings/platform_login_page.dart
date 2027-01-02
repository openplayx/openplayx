import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/space/space_model.dart';
import '../../data/analytics/onboarding_analytics.dart';
import '../../data/remote_access/relay_subscription.dart';
import '../../data/remote_access/social_sign_in.dart';
import '../../l10n/l10n.dart';
import '../shared/adaptive/app_experience.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/adaptive/snapshot_navigation.dart';
import '../shared/components/forms/form_actions.dart';
import '../shared/components/forms/guided_step_header.dart';
import '../shared/components/forms/ordered_autofill_group.dart';
import '../shared/components/forms/secret_input.dart';
import '../shared/components/forms/text_context_menu.dart';
import '../shared/components/settings/settings_section.dart';
import 'platform_register_page.dart';

/// Keep the form visible until authentication finishes, including failures.
class PlatformLoginPage extends StatefulWidget {
  const PlatformLoginPage({
    super.key,
    this.email,
    required this.login,
    this.register,
    this.onForgotPassword,
    this.socialProviders = const [],
    this.socialLogin,
    this.reauthenticate = false,
    this.registrationSignsIn = false,
  });

  final String? email;
  final bool reauthenticate, registrationSignsIn;
  final Future<String?> Function()? register;
  final VoidCallback? onForgotPassword;
  final Future<void> Function(String email, String password) login;

  /// Google/Apple sign-in shown above the password form. [socialLogin]
  /// returns false when the user cancels at the provider.
  final List<SocialProvider> socialProviders;
  final Future<bool> Function(SocialProvider provider)? socialLogin;

  @override
  State<PlatformLoginPage> createState() => PlatformLoginPageState();
}

class PlatformLoginPageState extends State<PlatformLoginPage> {
  late final _email = TextEditingController(text: widget.email);
  final _emailFocus = FocusNode();
  final _password = TextEditingController();
  bool _busy = false, _signedIn = false;
  String? _emailError;
  String? _error;

  String get currentEmail => _email.text.trim();

  void prefillEmail(String email) {
    if (!mounted) return;
    setState(() {
      _email.text = email;
      _password.clear();
      _emailError = null;
      _error = null;
    });
  }

  Future<void> _forgotPassword() async {
    if (_busy) return;
    if (widget.onForgotPassword case final callback?) {
      callback();
      return;
    }
    final l = AppLocalizations.of(context);
    await showShadDialog<void>(
      context: context,
      builder: (dialogContext) => ShadDialog(
        key: const ValueKey('relay-forgot-password-dialog'),
        title: Text(l.remotePlatformForgotPassword),
        actions: [
          ShadButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l.close),
          ),
        ],
        child: Text(l.remotePlatformForgotPasswordHelp),
      ),
    );
  }

  @override
  void dispose() {
    if (!_signedIn && !widget.reauthenticate && !snapshotTourRequested) {
      reportSignInResult(
        'email',
        'cancelled',
        inputStarted:
            _password.text.isNotEmpty ||
            _email.text.trim() != (widget.email ?? '').trim(),
      );
    }
    _emailFocus.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  String _loginErrorMessage(AppLocalizations l, Object error) {
    if (error is SocketException ||
        error is HandshakeException ||
        error is TimeoutException ||
        error is http.ClientException ||
        (error is RelayApiException &&
            (error.status == 0 || error.status >= 500))) {
      return l.remotePlatformNetworkRetry;
    }
    return l.errSignInFailed;
  }

  void _reportFailure({Object? error, String? category}) {
    if (widget.reauthenticate || snapshotTourRequested) return;
    reportSignInResult('email', 'failed', error: error, category: category);
  }

  Future<void> _submit() async {
    if (_busy) return;
    final l = AppLocalizations.of(context);
    final email = _email.text.trim();
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      setState(() {
        _emailError = l.remotePlatformInvalidEmail;
        _error = null;
      });
      _reportFailure(category: 'invalid_input');
      _emailFocus.requestFocus();
      return;
    }
    if (_password.text.isEmpty) {
      setState(() {
        _emailError = null;
        _error = l.errSignInFailed;
      });
      _reportFailure(category: 'invalid_input');
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() {
      _busy = true;
      _emailError = null;
      _error = null;
    });
    try {
      await widget.login(email, _password.text);
      _signedIn = true;
      if (!widget.reauthenticate) reportSignInResult('email', 'success');
      TextInput.finishAutofillContext();
      if (mounted) Navigator.of(context).pop(true);
    } catch (error) {
      _reportFailure(error: error);
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = _loginErrorMessage(l, error);
      });
    }
  }

  Future<void> _social(SocialProvider provider) async {
    if (_busy) return;
    final l = AppLocalizations.of(context);
    FocusScope.of(context).unfocus();
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final done = await widget.socialLogin!(provider);
      if (done) _signedIn = true;
      if (!mounted) return;
      if (done) {
        Navigator.of(context).pop(true);
      } else {
        setState(() => _busy = false);
      }
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = platformSocialError(l, error);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return PopScope(
      canPop: !_busy,
      child: AppPage(
        showAssistant: false,
        pageContext: const PageContextData(pageType: 'platform_login'),
        title: Text(
          widget.reauthenticate
              ? l.flowResetVerify
              : widget.register != null
              ? l.remotePlatformLoginOrRegister
              : l.remotePlatformLogin,
        ),
        body: SnapshotPageLink(
          id: 'space-email-login-invalid',
          state: SnapshotState.error,
          open:
              snapshotTourRequested &&
                  !_busy &&
                  _error == null &&
                  _emailError == null &&
                  _email.text.isEmpty
              ? _submit
              : null,
          child: SnapshotPageContent(
            id: 'space-email-login-invalid',
            active:
                (_error != null || _emailError != null) && _email.text.isEmpty,
            close: () => setState(() {
              _error = null;
              _emailError = null;
            }),
            child: OrderedAutofillGroup(
              child: SettingsListView(
                children: [
                  if (widget.reauthenticate)
                    GuidedStepHeader(
                      step: 2,
                      total: 4,
                      title: l.flowResetVerify,
                      hint: l.flowResetVerifyHint,
                    ),
                  if (widget.socialLogin != null &&
                      widget.socialProviders.isNotEmpty)
                    SettingsSection(
                      children: [
                        for (final provider in widget.socialProviders)
                          PlatformSocialButton(
                            key: ValueKey('social-login-${provider.name}'),
                            provider: provider,
                            onPressed: _busy ? null : () => _social(provider),
                          ),
                      ],
                    ),
                  SettingsSection(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ShadInput(
                            contextMenuBuilder: buildTextContextMenu,
                            key: const ValueKey('relay-account-email'),
                            controller: _email,
                            focusNode: _emailFocus,
                            readOnly: widget.reauthenticate,
                            placeholder: Text(l.remotePlatformEmail),
                            keyboardType: TextInputType.emailAddress,
                            autofillHints: const [
                              AutofillHints.username,
                              AutofillHints.email,
                            ],
                            textInputAction: TextInputAction.next,
                            enabled: !_busy,
                            autocorrect: false,
                            enableSuggestions: false,
                            onChanged: (_) {
                              if (_emailError != null) {
                                setState(() => _emailError = null);
                              }
                            },
                          ),
                          if (_emailError case final emailError?)
                            Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Semantics(
                                liveRegion: true,
                                child: Text(
                                  emailError,
                                  key: const ValueKey(
                                    'relay-account-email-error',
                                  ),
                                  style: TextStyle(
                                    color: ShadTheme.of(context)
                                        .colorScheme
                                        .destructive,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      SecretInput(
                        key: const ValueKey('relay-account-password'),
                        controller: _password,
                        placeholder: l.password,
                        autofillHints: const [AutofillHints.password],
                        enabled: !_busy,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _submit(),
                      ),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: ShadButton.link(
                          key: const ValueKey('relay-login-forgot-password'),
                          padding: EdgeInsets.zero,
                          onPressed: _busy ? null : _forgotPassword,
                          child: Text(l.remotePlatformForgotPassword),
                        ),
                      ),
                    ],
                  ),
                  FormActions(
                    [
                      if (widget.register != null)
                        FormAction(
                          l.remotePlatformRegister,
                          _busy
                              ? null
                              : () async {
                                  final email = await widget.register!();
                                  if (email != null && context.mounted) {
                                    if (widget.registrationSignsIn) {
                                      _signedIn = true;
                                      Navigator.of(context).pop(true);
                                      return;
                                    }
                                    setState(() {
                                      _email.text = email;
                                      _password.clear();
                                      _emailError = null;
                                      _error = null;
                                    });
                                  }
                                },
                          key: const ValueKey('space-email-register'),
                        ),
                      FormAction.primary(
                        l.remotePlatformLogin,
                        _busy ? null : _submit,
                        key: const ValueKey('relay-login-submit'),
                      ),
                    ],
                    status: _busy
                        ? FormStatus.busy(l.loading)
                        : _error == null
                        ? FormStatus.idle
                        : FormStatus.error(_error!),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Future<bool> signInWithPlatformProvider(
  SpaceModel space,
  SocialProvider provider,
) => reportSignIn(provider.name, () async {
  final credential = await SocialSignIn.signIn(provider);
  if (credential == null) return false;
  await space.loginWithProvider(credential);
  return true;
});

String platformSocialError(AppLocalizations l, Object error) {
  final code = error is SocialSignInException
      ? error.code
      : SpaceModel.failureCode(error);
  return switch (code) {
    'oauth_email_required' => l.remotePlatformSocialEmailRequired,
    'oauth_not_configured' => l.remotePlatformSocialUnavailable,
    'invalid_login' => l.errSignInFailed,
    _ => l.remotePlatformSocialFailed,
  };
}

Future<void> _reportRegistrationFailure(Future<void> Function() step) async {
  try {
    await step();
  } catch (error) {
    reportSignInResult('register', 'failed', error: error);
    rethrow;
  }
}

Future<String?> openPlatformRegistration(
  BuildContext context,
  SpaceModel space, {
  String? email,
  bool allowSwitchToLogin = true,
  ValueChanged<String>? onSwitchToLogin,
}) async {
  String? switchedEmail;
  final registered = await Navigator.of(context).push<String>(
    MaterialPageRoute(
      settings: const RouteSettings(name: 'platform_register'),
      builder: (registerContext) => PlatformRegisterPage(
        email: email ?? space.email,
        request: (email) =>
            _reportRegistrationFailure(() => space.requestRegistration(email)),
        complete: (email, code, password) => _reportRegistrationFailure(
          () => space.completeRegistration(email, code, password),
        ),
        loginAfterRegistration: (email, password) async {
          await _reportRegistrationFailure(() => space.login(email, password));
          reportSignInResult('register', 'success');
        },
        onSwitchToLogin: allowSwitchToLogin
            ? (address) {
                switchedEmail = address;
                Navigator.of(registerContext).pop();
              }
            : null,
      ),
    ),
  );
  if (switchedEmail != null && context.mounted) {
    if (onSwitchToLogin != null) {
      onSwitchToLogin(switchedEmail!);
      return null;
    }
    final signedIn = await openPlatformLogin(
      context,
      space,
      email: switchedEmail,
    );
    return signedIn ? switchedEmail : null;
  }
  return registered;
}

/// Google and Apple sign-in need a system browser, which televisions lack or
/// make hard to use with a remote. Every television offers QR joining and email
/// instead, whatever its operating system supports.
List<SocialProvider> socialProvidersFor(
  BuildContext context, {
  bool Function(SocialProvider) available = SocialSignIn.available,
}) => AppExperience.isTelevision(context)
    ? const []
    : SocialProvider.values.where(available).toList();

Future<bool> openPlatformLogin(
  BuildContext context,
  SpaceModel space, {
  bool includeSocial = false,
  String? email,
}) async {
  final loginKey = GlobalKey<PlatformLoginPageState>();
  return await Navigator.of(context).push<bool>(
        MaterialPageRoute(
          settings: const RouteSettings(name: 'platform_login'),
          builder: (routeContext) => PlatformLoginPage(
            key: loginKey,
            email: email ?? space.email,
            login: space.login,
            registrationSignsIn: true,
            socialProviders: includeSocial
                ? socialProvidersFor(context)
                : const [],
            socialLogin: includeSocial
                ? (provider) => signInWithPlatformProvider(space, provider)
                : null,
            register: () => openPlatformRegistration(
              routeContext,
              space,
              email: loginKey.currentState?.currentEmail.isNotEmpty == true
                  ? loginKey.currentState!.currentEmail
                  : email,
              onSwitchToLogin: (switched) =>
                  loginKey.currentState?.prefillEmail(switched),
            ),
          ),
        ),
      ) ??
      false;
}

class PlatformSocialButton extends StatelessWidget {
  const PlatformSocialButton({
    super.key,
    required this.provider,
    required this.onPressed,
  });

  final SocialProvider provider;
  final VoidCallback? onPressed;

  /// While the browser is open, the button gives up waiting for it.
  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: SocialSignIn.waiting,
    builder: (context, waiting, _) => waiting == provider
        ? ShadButton.outline(
            width: double.infinity,
            onPressed: SocialSignIn.cancel,
            child: Text(AppLocalizations.of(context).cancel),
          )
        : _signIn(context),
  );

  Widget _signIn(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isApple = provider == SocialProvider.apple;
    return ShadButton.outline(
      width: double.infinity,
      onPressed: onPressed,
      leading: isApple
          ? const Icon(Icons.apple, size: 24)
          : Container(
              width: 24,
              height: 24,
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(2)),
              ),
              child: Image.asset(
                'assets/branding/google-signin.png',
                fit: BoxFit.contain,
                excludeFromSemantics: true,
              ),
            ),
      child: Text(isApple ? l.remotePlatformApple : l.remotePlatformGoogle),
    );
  }
}
