import 'dart:async';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../capabilities/library/library_service.dart';
import '../../capabilities/subtitles/opensubtitles_credentials.dart';
import '../../capabilities/subtitles/opensubtitles_service.dart';
import '../../core/capabilities/source_capability.dart';
import '../../l10n/generated/app_localizations.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/feedback/app_feedback.dart';
import '../shared/components/forms/form_actions.dart';
import '../shared/components/forms/secret_input.dart';
import '../shared/components/settings/settings_section.dart';

class OpenSubtitlesSettingsSection extends StatefulWidget {
  const OpenSubtitlesSettingsSection({
    super.key,
    required this.library,
    this.verifyApiKey,
  });

  final LibraryService library;
  final Future<void> Function(String)? verifyApiKey;

  @override
  State<OpenSubtitlesSettingsSection> createState() =>
      _OpenSubtitlesSettingsSectionState();
}

void _saveOpenSubtitlesMode(
  LibraryService library, {
  required bool platform,
  String? apiKey,
}) {
  library.metadata.setSettings({
    openSubtitlesModeKey: platform ? 'cloud' : 'local',
    openSubtitlesApiKeySetting: ?apiKey,
  });
}

class _OpenSubtitlesSettingsSectionState
    extends State<OpenSubtitlesSettingsSection> {
  void _openPlatform({required bool selected}) {
    final l = AppLocalizations.of(context);
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'OpenSubtitlesPlatformDetails'),
        builder: (pageContext) => AppPage(
          pageContext: const PageContextData(
            pageType: 'opensubtitles_platform_details',
          ),
          title: Text(l.pluginPlatformService),
          body: SettingsListView(
            children: [
              SettingsSection(
                children: [
                  SettingsRow(
                    title: 'OpenSubtitles',
                    description: l.openSubtitlesCloudHint,
                  ),
                ],
              ),
              if (!selected)
                FormActions(status: FormStatus.idle, [
                  FormAction.primary(l.pluginSetAsDefault, () {
                    _saveOpenSubtitlesMode(widget.library, platform: true);
                    setState(() {});
                    Navigator.of(pageContext).pop();
                  }, key: const ValueKey('opensubtitles-set-platform')),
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
        settings: const RouteSettings(name: 'OpenSubtitlesCustomSettings'),
        builder: (_) => _OpenSubtitlesCustomSettings(
          library: widget.library,
          verifyApiKey: widget.verifyApiKey,
        ),
      ),
    );
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final config = OpenSubtitlesConfig.fromSettings(
      widget.library.metadata.setting,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsSection(
          title: l.pluginServiceMode,
          children: [
            SettingsRow(
              key: const ValueKey('opensubtitles-platform'),
              radioSelected: config.usePlatform,
              title: l.pluginPlatformService,
              description: [
                if (config.usePlatform) l.pluginCurrentSelection,
                l.openSubtitlesCloudHint,
              ].join(' · '),
              chevron: true,
              onTap: () => _openPlatform(selected: config.usePlatform),
            ),
            SettingsRow(
              key: const ValueKey('opensubtitles-configure'),
              radioSelected: !config.usePlatform,
              title: l.pluginTmdbCustomKey,
              description: [
                if (!config.usePlatform) l.pluginCurrentSelection,
                l.openSubtitlesLocalHint,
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

class _OpenSubtitlesCustomSettings extends StatefulWidget {
  const _OpenSubtitlesCustomSettings({
    required this.library,
    this.verifyApiKey,
  });

  final LibraryService library;
  final Future<void> Function(String)? verifyApiKey;

  @override
  State<_OpenSubtitlesCustomSettings> createState() =>
      _OpenSubtitlesCustomSettingsState();
}

class _OpenSubtitlesCustomSettingsState
    extends State<_OpenSubtitlesCustomSettings> {
  final _key = SecretController();
  FormStatus _status = FormStatus.idle;
  bool _busy = false;

  String get _stored =>
      OpenSubtitlesConfig.fromSettings(widget.library.metadata.setting).apiKey;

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
    final apiKey = _key.edited.isEmpty ? _stored : _key.edited;
    if (apiKey.isEmpty) {
      setState(
        () => _status = FormStatus.error(l.errOpenSubtitlesKeyRequired),
      );
      return;
    }
    setState(() {
      _busy = true;
      _status = FormStatus.busy(l.aiCheckingConnection);
    });
    try {
      if (widget.verifyApiKey case final verify?) {
        await verify(apiKey);
      } else {
        final transport = OpenSubtitlesTransport(apiKey);
        try {
          await transport.verify();
        } finally {
          transport.close();
        }
      }
      if (!mounted || ModalRoute.of(context)?.isCurrent == false) return;
      _saveOpenSubtitlesMode(widget.library, platform: false, apiKey: apiKey);
      showAppToast(context, l.aiSettingsSaved, kind: FeedbackKind.success);
      Navigator.of(context).pop();
    } on PluginException catch (error) {
      if (mounted) setState(() => _status = FormStatus.error(error.message));
    } catch (_) {
      if (mounted) {
        setState(
          () => _status = FormStatus.error(l.errOpenSubtitlesUnavailable),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _usePlatform({bool forget = false}) {
    _saveOpenSubtitlesMode(
      widget.library,
      platform: true,
      apiKey: forget ? '' : null,
    );
    Navigator.of(context).pop();
  }

  Future<void> _openUrl(Uri uri) async {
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
      pageContext: const PageContextData(
        pageType: 'opensubtitles_custom_settings',
      ),
      showAssistant: false,
      title: Text(l.pluginTmdbCustomKey),
      body: SettingsListView(
        children: [
          SettingsSection.form(
            title: l.pluginTmdbCustomKey,
            footer: l.openSubtitlesLocalHint,
            children: [
              SettingsFieldRow.form(
                title: l.openSubtitlesApiKey,
                field: SecretInput(
                  key: const ValueKey('opensubtitles-api-key'),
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
              key: const ValueKey('opensubtitles-save'),
            ),
            FormAction(l.pluginUsePlatform, _busy ? null : _usePlatform),
          ]),
          SettingsSection(
            title: l.pluginSetupSteps,
            children: [
              SettingsRow(
                key: const ValueKey('opensubtitles-request-key'),
                title: l.openSubtitlesRequestKey,
                description: l.openSubtitlesRequestKeyHint,
                chevron: true,
                onTap: _busy
                    ? null
                    : () => _openUrl(
                        Uri.https('www.opensubtitles.com', '/en/consumers'),
                      ),
              ),
              SettingsRow(
                title: l.openSubtitlesPasteKey,
                description: l.openSubtitlesPasteKeyHint,
              ),
            ],
          ),
          if (_stored.isNotEmpty)
            SettingsSection.cards(
              children: [
                SettingsRow(
                  key: const ValueKey('opensubtitles-forget'),
                  title: l.openSubtitlesForgetKey,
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
