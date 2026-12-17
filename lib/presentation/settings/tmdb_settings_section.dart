import 'dart:async';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../capabilities/library/library_service.dart';
import '../../capabilities/metadata/providers/tmdb_metadata_plugin.dart';
import '../../capabilities/metadata/tmdb_credentials.dart';
import '../../core/capabilities/source_capability.dart';
import '../../l10n/generated/app_localizations.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/feedback/app_feedback.dart';
import '../shared/components/forms/form_actions.dart';
import '../shared/components/forms/secret_input.dart';
import '../shared/components/settings/settings_section.dart';

class TmdbSettingsSection extends StatefulWidget {
  const TmdbSettingsSection({
    super.key,
    required this.library,
    this.verifyToken,
  });

  final LibraryService library;
  final Future<void> Function(String)? verifyToken;

  @override
  State<TmdbSettingsSection> createState() => _TmdbSettingsSectionState();
}

void _saveTmdbMode(
  LibraryService library, {
  required bool platform,
  String? token,
}) {
  library.metadata.setSettings({
    tmdbModeKey: platform ? 'cloud' : 'local',
    if (token != null) tmdbTokenKey: token,
    'tmdbRevision': '${DateTime.now().microsecondsSinceEpoch}',
  });
}

class _TmdbSettingsSectionState extends State<TmdbSettingsSection> {
  void _openPlatform({required bool selected}) {
    final l = AppLocalizations.of(context);
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'TmdbPlatformDetails'),
        builder: (pageContext) => AppPage(
          pageContext: const PageContextData(pageType: 'tmdb_platform_details'),
          title: Text(l.pluginPlatformService),
          body: SettingsListView(
            children: [
              SettingsSection(
                children: [
                  SettingsRow(title: 'TMDB', description: l.tmdbCloudHint),
                ],
              ),
              if (!selected)
                FormActions(status: FormStatus.idle, [
                  FormAction.primary(l.pluginSetAsDefault, () {
                    _saveTmdbMode(widget.library, platform: true);
                    setState(() {});
                    Navigator.of(pageContext).pop();
                  }, key: const ValueKey('tmdb-set-platform')),
                ]),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openCustom() async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'TmdbCustomSettings'),
        builder: (_) => _TmdbCustomSettings(
          library: widget.library,
          verifyToken: widget.verifyToken,
        ),
      ),
    );
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final config = TmdbConfig.fromSettings(widget.library.metadata.setting);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsSection(
          title: l.pluginServiceMode,
          children: [
            SettingsRow(
              key: const ValueKey('tmdb-platform'),
              radioSelected: config.usePlatform,
              title: l.pluginPlatformService,
              description: [
                if (config.usePlatform) l.pluginCurrentSelection,
                l.tmdbCloudHint,
              ].join(' · '),
              chevron: true,
              onTap: () => _openPlatform(selected: config.usePlatform),
            ),
            SettingsRow(
              key: const ValueKey('tmdb-configure'),
              snapshotPage: 'tmdb-custom-settings',
              radioSelected: !config.usePlatform,
              title: l.pluginTmdbCustomKey,
              description: [
                if (!config.usePlatform) l.pluginCurrentSelection,
                l.tmdbLocalHint,
              ].join(' · '),
              chevron: true,
              onTap: _openCustom,
            ),
          ],
        ),
      ],
    );
  }
}

class _TmdbCustomSettings extends StatefulWidget {
  const _TmdbCustomSettings({required this.library, this.verifyToken});

  final LibraryService library;
  final Future<void> Function(String)? verifyToken;

  @override
  State<_TmdbCustomSettings> createState() => _TmdbCustomSettingsState();
}

class _TmdbCustomSettingsState extends State<_TmdbCustomSettings> {
  final _key = SecretController();
  FormStatus _status = FormStatus.idle;
  bool _busy = false;

  String get _stored =>
      TmdbConfig.fromSettings(widget.library.metadata.setting).token;

  @override
  void initState() {
    super.initState();
    unawaited(_key.loadStored(() async => _stored));
  }

  @override
  void dispose() {
    _key.dispose();
    super.dispose();
  }

  Future<void> _verifyAndSave() async {
    if (_busy) return;
    final l = AppLocalizations.of(context);
    final token = _key.edited.isEmpty ? _stored : _key.edited;
    if (token.isEmpty) {
      setState(() => _status = FormStatus.error(l.errTmdbTokenRequired));
      return;
    }
    setState(() {
      _busy = true;
      _status = FormStatus.busy(l.aiCheckingConnection);
    });
    try {
      if (widget.verifyToken case final verify?) {
        await verify(token);
      } else {
        final transport = TmdbTransport(token);
        try {
          await transport.get('/movie/550', const {});
        } finally {
          transport.close();
        }
      }
      if (!mounted || ModalRoute.of(context)?.isCurrent == false) return;
      _saveTmdbMode(widget.library, platform: false, token: token);
      showAppToast(context, l.aiSettingsSaved, kind: FeedbackKind.success);
      Navigator.of(context).pop();
    } on PluginException catch (error) {
      if (mounted) setState(() => _status = FormStatus.error(error.message));
    } catch (_) {
      if (mounted) setState(() => _status = FormStatus.error(l.metadataFailed));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _usePlatform({bool forget = false}) {
    _saveTmdbMode(widget.library, platform: true, token: forget ? '' : null);
    Navigator.of(context).pop();
  }

  Future<void> _openTmdbPage(Uri uri) async {
    try {
      if (await launchUrl(uri, mode: LaunchMode.externalApplication)) return;
    } catch (_) {
      // Surface a failure to open the browser alongside form feedback.
    }
    if (mounted) {
      setState(
        () => _status = FormStatus.error(
          AppLocalizations.of(context).actionFailedRetry,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AppPage(
      pageContext: const PageContextData(pageType: 'tmdb_custom_settings'),
      showAssistant: false,
      title: Text(l.pluginTmdbCustomKey),
      body: SettingsListView(
        children: [
          SettingsSection.form(
            title: l.pluginTmdbCustomKey,
            footer: l.tmdbLocalHint,
            children: [
              SettingsFieldRow.form(
                title: l.metadataToken,
                field: SecretInput(
                  key: const ValueKey('tmdb-token'),
                  controller: _key,
                  enabled: !_busy,
                  onChanged: (_) => setState(() => _status = FormStatus.idle),
                ),
              ),
            ],
          ),
          FormActions(status: _status, [
            FormAction.primary(
              l.pluginVerifyAndSave,
              _busy ? null : _verifyAndSave,
              key: const ValueKey('tmdb-save'),
            ),
            FormAction(l.pluginUsePlatform, _busy ? null : _usePlatform),
          ]),
          SettingsSection(
            title: l.pluginSetupSteps,
            children: [
              SettingsRow(
                key: const ValueKey('tmdb-google-sign-in'),
                title: l.tmdbGoogleSignIn,
                description: l.tmdbGoogleSignInHint,
                chevron: true,
                onTap: _busy
                    ? null
                    : () => _openTmdbPage(
                        Uri.https('www.themoviedb.org', '/login/google/start'),
                      ),
              ),
              SettingsRow(
                key: const ValueKey('tmdb-request-token'),
                title: l.tmdbRequestToken,
                description: l.tmdbRequestTokenHint,
                chevron: true,
                onTap: _busy
                    ? null
                    : () => _openTmdbPage(
                        Uri.https('www.themoviedb.org', '/settings/api'),
                      ),
              ),
              SettingsRow(
                title: l.tmdbPasteToken,
                description: l.tmdbPasteTokenHint,
              ),
            ],
          ),
          if (_stored.isNotEmpty)
            SettingsSection.cards(
              children: [
                SettingsRow(
                  key: const ValueKey('tmdb-forget'),
                  title: l.metadataForgetToken,
                  destructive: true,
                  onTap: _busy ? null : () => _usePlatform(forget: true),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
