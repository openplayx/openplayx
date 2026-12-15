import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/space/space_model.dart';
import '../../data/remote_access/relay_subscription.dart';
import '../../data/remote_access/social_sign_in.dart';
import '../../l10n/l10n.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/forms/form_actions.dart';
import '../shared/components/forms/guided_step_header.dart';
import '../shared/components/forms/ordered_autofill_group.dart';
import '../shared/components/settings/settings_section.dart';
import 'platform_register_page.dart';

/// Keep the form visible until authentication finishes, including failures.
class PlatformLoginPage extends StatefulWidget {
  const PlatformLoginPage({
    super.key,
    this.email,
    required this.login,
    this.register,
    this.socialProviders = const [],
    this.socialLogin,
    this.reauthenticate = false,
    this.registrationSignsIn = false,
  });

  final String? email;
  final bool reauthenticate, registrationSignsIn;
  final Future<String?> Function()? register;
  final Future<void> Function(String email, String password) login;

  /// Google/Apple sign-in shown above the password form. [socialLogin]
  /// returns false when the user cancels at the provider.
  final List<SocialProvider> socialProviders;
  final Future<bool> Function(SocialProvider provider)? socialLogin;

  @override
  State<PlatformLoginPage> createState() => _PlatformLoginPageState();
}

class _PlatformLoginPageState extends State<PlatformLoginPage> {
  late final _email = TextEditingController(text: widget.email);
  final _password = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy) return;
    final l = AppLocalizations.of(context);
    final email = _email.text.trim();
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      setState(() => _error = l.remotePlatformInvalidEmail);
      return;
    }
    if (_password.text.isEmpty) {
      setState(() => _error = l.errSignInFailed);
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.login(email, _password.text);
      TextInput.finishAutofillContext();
      if (mounted) Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = error is RelayApiException && error.code == 'invalid_login'
            ? l.errSignInFailed
            : error is FormatException
            ? error.message
            : '$error';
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
        pageContext: const PageContextData(pageType: 'platform_login'),
        title: Text(
          widget.reauthenticate ? l.flowResetVerify : l.remotePlatformLogin,
        ),
        body: OrderedAutofillGroup(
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
                  ShadInput(
                    key: const ValueKey('relay-account-email'),
                    controller: _email,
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
                  ),
                  ShadInput(
                    key: const ValueKey('relay-account-password'),
                    controller: _password,
                    placeholder: Text(l.password),
                    obscureText: true,
                    autofillHints: const [AutofillHints.password],
                    enabled: !_busy,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _submit(),
                    autocorrect: false,
                    enableSuggestions: false,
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
                                  Navigator.of(context).pop(true);
                                  return;
                                }
                                setState(() {
                                  _email.text = email;
                                  _password.clear();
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
    );
  }
}

Future<bool> signInWithPlatformProvider(
  SpaceModel space,
  SocialProvider provider,
) async {
  final credential = await SocialSignIn.signIn(provider);
  if (credential == null) return false;
  await space.loginWithProvider(credential);
  return true;
}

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

Future<String?> openPlatformRegistration(
  BuildContext context,
  SpaceModel space,
) => Navigator.of(context).push<String>(
  MaterialPageRoute(
    settings: const RouteSettings(name: 'platform_register'),
    builder: (_) => PlatformRegisterPage(
      email: space.email,
      request: space.requestRegistration,
      complete: space.completeRegistration,
      loginAfterRegistration: space.login,
    ),
  ),
);

Future<bool> openPlatformLogin(
  BuildContext context,
  SpaceModel space, {
  bool includeSocial = false,
}) async =>
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'platform_login'),
        builder: (routeContext) => PlatformLoginPage(
          email: space.email,
          login: space.login,
          registrationSignsIn: true,
          socialProviders: includeSocial
              ? SocialProvider.values.where(SocialSignIn.available).toList()
              : const [],
          socialLogin: includeSocial
              ? (provider) => signInWithPlatformProvider(space, provider)
              : null,
          register: () => openPlatformRegistration(routeContext, space),
        ),
      ),
    ) ??
    false;

class PlatformSocialButton extends StatelessWidget {
  const PlatformSocialButton({
    super.key,
    required this.provider,
    required this.onPressed,
  });

  final SocialProvider provider;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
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
