import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/sources/source_manager.dart';
import '../../capabilities/space/cloud_sign_in_handoff.dart';
import '../../capabilities/space/space_model.dart';
import '../../data/sources/cloud_oauth.dart';
import '../../data/sources/source_config.dart';
import '../../l10n/l10n.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/forms/text_context_menu.dart';
import '../shared/components/settings/settings_section.dart';
import '../shared/foundations/icons/app_icons.dart';
import '../shared/foundations/tokens/app_metrics.dart';
import '../shared/foundations/tokens/app_semantic_colors.dart';
import '../shared/foundations/tokens/app_spacing.dart';
import 'pairing_scan_page.dart';

/// The scan icon of the settings: signs in to a cloud drive for a television.
/// Stays away while the API has no such feature.
class TelevisionSignInButton extends StatefulWidget {
  const TelevisionSignInButton({
    super.key,
    required this.space,
    required this.sources,
    required this.openSpace,
  });
  final SpaceModel space;
  final SourceManager sources;
  final VoidCallback openSpace;

  @override
  State<TelevisionSignInButton> createState() => _TelevisionSignInButtonState();
}

class _TelevisionSignInButtonState extends State<TelevisionSignInButton> {
  @override
  void initState() {
    super.initState();
    if (CloudSignInHandoff.deviceCanHelp) {
      unawaited(
        widget.space.cloudSignIn.refresh().then((_) {
          if (mounted) setState(() {});
        }),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!CloudSignInHandoff.deviceCanHelp ||
        !widget.space.cloudSignIn.available) {
      return const SizedBox.shrink();
    }
    final label = AppLocalizations.of(context).tvSignInTitle;
    return Tooltip(
      message: label,
      child: Semantics(
        label: label,
        button: true,
        excludeSemantics: true,
        child: ShadIconButton.ghost(
          key: const ValueKey('settings-tv-sign-in'),
          width: 40,
          height: 40,
          icon: const Icon(AppIcons.scanCode),
          onPressed: () => openTelevisionSignIn(
            context,
            space: widget.space,
            sources: widget.sources,
            openSpace: widget.openSpace,
          ),
        ),
      ),
    );
  }
}

enum _Outcome { rescan, openSpace }

/// Scan or type, check, sign in, hand over. Leaving the code entry or an
/// expired request leads back to the camera.
Future<void> openTelevisionSignIn(
  BuildContext context, {
  required SpaceModel space,
  required SourceManager sources,
  required VoidCallback openSpace,
}) async {
  final l = AppLocalizations.of(context);
  final navigator = Navigator.of(context);
  while (navigator.mounted) {
    final scanned = await navigator.push<String>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'PairingScanPage'),
        builder: (_) => PairingScanPage(
          validate: CloudSignInHandoff.scannedCode,
          title: l.tvSignInTitle,
          instruction: l.tvSignInScanHint,
          manualLabel: l.tvSignInEnterCode,
        ),
      ),
    );
    if (scanned == null || !navigator.mounted) return;
    Object? outcome;
    if (scanned == PairingScanPage.manual) {
      outcome = await navigator.push<Object>(
        MaterialPageRoute(
          settings: const RouteSettings(name: 'TelevisionSignInCodePage'),
          builder: (_) =>
              TelevisionSignInCodePage(space: space, sources: sources),
        ),
      );
      if (outcome == null) continue;
    } else {
      outcome = await navigator.push<Object>(
        MaterialPageRoute(
          settings: const RouteSettings(name: 'TelevisionSignInPage'),
          builder: (_) => TelevisionSignInPage(
            space: space,
            sources: sources,
            input: scanned,
          ),
        ),
      );
    }
    if (outcome == _Outcome.openSpace && context.mounted) openSpace();
    if (outcome != _Outcome.rescan) return;
  }
}

/// Codes of the API after which only a new QR code helps.
bool _codeIsOver(String failure) => const {
  'invalid_sign_in',
  'sign_in_expired',
  'sign_in_cancelled',
  'sign_in_unavailable',
  'sign_in_key_mismatch',
  'sign_in_kind_unsupported',
}.contains(failure);

String _failureOf(Object error) => error is FormatException
    ? 'invalid_sign_in'
    : SpaceModel.failureCode(error);

class TelevisionSignInCodePage extends StatefulWidget {
  const TelevisionSignInCodePage({
    super.key,
    required this.space,
    required this.sources,
  });
  final SpaceModel space;
  final SourceManager sources;

  @override
  State<TelevisionSignInCodePage> createState() =>
      _TelevisionSignInCodePageState();
}

class _TelevisionSignInCodePageState extends State<TelevisionSignInCodePage> {
  final _input = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  Future<void> _next() async {
    if (_busy) return;
    final l = AppLocalizations.of(context);
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _busy = true;
      _error = null;
    });
    CloudSignInOffer? offer;
    String? failure;
    try {
      offer = await widget.space.cloudSignIn.lookup(_input.text);
    } catch (error) {
      failure = _failureOf(error);
    }
    if (!mounted) return;
    if (failure != null && _codeIsOver(failure)) {
      setState(() {
        _busy = false;
        _error = l.tvSignInCodeInvalid;
      });
      return;
    }
    final outcome = await Navigator.of(context).push<Object>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'TelevisionSignInPage'),
        builder: (_) => TelevisionSignInPage(
          space: widget.space,
          sources: widget.sources,
          input: _input.text,
          offer: offer,
          failure: failure,
        ),
      ),
    );
    if (!mounted) return;
    if (outcome != null) return Navigator.pop(context, outcome);
    setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AppPage(
      showAssistant: false,
      title: Text(l.tvSignInEnterCode),
      pageContext: const PageContextData(pageType: 'television_sign_in_code'),
      body: SettingsListView(
        children: [
          TextField(
            key: const ValueKey('tv-sign-in-code'),
            contextMenuBuilder: buildTextContextMenu,
            controller: _input,
            autofocus: true,
            enabled: !_busy,
            autocorrect: false,
            enableSuggestions: false,
            textCapitalization: TextCapitalization.characters,
            onChanged: (_) {
              if (_error != null) setState(() => _error = null);
            },
            onSubmitted: (_) => _next(),
            decoration: InputDecoration(
              labelText: l.syncSpaceCode,
              helperText: l.tvSignInCodeHelp,
              helperMaxLines: 3,
              errorText: _error,
              errorMaxLines: 4,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          FilledButton(
            key: const ValueKey('tv-sign-in-code-next'),
            onPressed: _busy ? null : _next,
            child: _busy
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l.tvSignInCodeNext),
          ),
        ],
      ),
    );
  }
}

enum _Step {
  checking,
  review,
  signingIn,
  delivering,
  done,
  lookupFailed,
  otherSpace,
  unfinished,
  expired,
  otherAccount,
  undelivered,
}

class TelevisionSignInPage extends StatefulWidget {
  const TelevisionSignInPage({
    super.key,
    required this.space,
    required this.sources,
    required this.input,
    this.offer,
    this.failure,
    this.signIn = CloudOAuth.signIn,
    this.accountName,
    this.pollEvery = const Duration(seconds: 2),
    this.patience = 15,
  });
  final SpaceModel space;
  final SourceManager sources;

  /// The scanned QR code or the typed code.
  final String input;

  /// What the code entry already found out.
  final CloudSignInOffer? offer;
  final String? failure;

  final Future<CloudTokens?> Function(SourceKind kind) signIn;
  final Future<String?> Function(SourceKind kind, CloudTokens tokens)?
  accountName;
  final Duration pollEvery;

  /// How often the television is asked for before giving up.
  final int patience;

  @override
  State<TelevisionSignInPage> createState() => _TelevisionSignInPageState();
}

class _TelevisionSignInPageState extends State<TelevisionSignInPage> {
  _Step _step = _Step.checking;
  CloudSignInOffer? _offer;

  /// Only while this page is open, so that a retry needs no new sign-in.
  CloudTokens? _tokens;
  String? _signedInAs;
  bool _rejecting = false;

  CloudSignInHandoff get _handoff => widget.space.cloudSignIn;

  @override
  void initState() {
    super.initState();
    _offer = widget.offer;
    if (widget.failure case final failure?) {
      _step = _after(failure, _Step.lookupFailed);
    } else if (_offer != null) {
      _step = _Step.review;
    } else {
      unawaited(_lookup());
    }
  }

  void _show(_Step step) {
    if (mounted) setState(() => _step = step);
  }

  _Step _after(String failure, _Step otherwise) => switch (failure) {
    'sign_in_space_mismatch' ||
    'space_required' ||
    'sync_device_required' => _Step.otherSpace,
    _ when _codeIsOver(failure) => _Step.expired,
    _ => otherwise,
  };

  Future<void> _lookup() async {
    _show(_Step.checking);
    try {
      _offer = await _handoff.lookup(widget.input);
      _show(_Step.review);
    } catch (error) {
      _show(_after(_failureOf(error), _Step.lookupFailed));
    }
  }

  Future<void> _reject() async {
    setState(() => _rejecting = true);
    try {
      await _handoff.reject(_offer!);
    } catch (_) {
      // The request ends by itself after ten minutes.
    }
    if (mounted) Navigator.pop(context);
  }

  Future<void> _signIn() async {
    final offer = _offer!;
    _show(_Step.signingIn);
    try {
      final tokens = await widget.signIn(offer.kind);
      if (!mounted) return;
      if (tokens == null) return _show(_Step.unfinished);
      _tokens = tokens;
      final previous = offer.account?.trim() ?? '';
      if (previous.isNotEmpty) {
        final current = await _accountName(offer.kind, tokens);
        if (!mounted) return;
        if (current != null &&
            current.toLowerCase() != previous.toLowerCase()) {
          _signedInAs = current;
          return _show(_Step.otherAccount);
        }
      }
    } catch (_) {
      return _show(_Step.unfinished);
    }
    await _deliver();
  }

  /// The television checks the account itself; not knowing it here only
  /// leaves out the question.
  Future<String?> _accountName(SourceKind kind, CloudTokens tokens) async {
    try {
      if (widget.accountName case final read?) return await read(kind, tokens);
      final provider = widget.sources.createCloudPreview(
        SourceConfig(
          id: 'television-sign-in',
          kind: kind,
          name: '',
          address: '${kind.name}://account',
        ),
        CloudTokenSession(
          kind,
          tokens,
          persist: (next) async => _tokens = next,
        ),
        ownsSession: true,
      );
      try {
        return (await provider.accountName)?.trim();
      } finally {
        await provider.dispose();
      }
    } catch (_) {
      return null;
    }
  }

  Future<void> _deliver() async {
    final offer = _offer!;
    _show(_Step.delivering);
    try {
      await _handoff.deliver(offer, _tokens!);
      for (var i = 0; i < widget.patience; i++) {
        await Future<void>.delayed(widget.pollEvery);
        if (!mounted) return;
        final CloudSignInStatus status;
        try {
          status = await _handoff.status(offer);
        } catch (error) {
          if (_codeIsOver(_failureOf(error))) rethrow;
          continue; // Offline for a moment.
        }
        if (status == CloudSignInStatus.received) {
          _tokens = null;
          return _show(_Step.done);
        }
      }
      _show(_Step.undelivered);
    } catch (error) {
      _show(_after(_failureOf(error), _Step.undelivered));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AppPage(
      showAssistant: false,
      title: Text(l.tvSignInTitle),
      pageContext: const PageContextData(pageType: 'television_sign_in'),
      body: Column(
        children: [
          Expanded(
            child: _step == _Step.review || _step == _Step.signingIn
                ? _review(l)
                : _notice(l),
          ),
          if (_actions(l) case final actions when actions.isNotEmpty)
            SafeArea(
              top: false,
              child: Padding(
                padding: AppSpacing.page(context).copyWith(top: 8),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppMetrics.formWidth,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: OverflowBar(
                      alignment: MainAxisAlignment.end,
                      overflowAlignment: OverflowBarAlignment.end,
                      spacing: AppSpacing.md,
                      overflowSpacing: AppSpacing.sm,
                      children: actions,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _primary(String label, VoidCallback? onPressed) => FilledButton(
    key: const ValueKey('tv-sign-in-primary'),
    onPressed: onPressed,
    child: Text(label),
  );

  Widget _secondary(String label, VoidCallback? onPressed) => TextButton(
    key: const ValueKey('tv-sign-in-secondary'),
    onPressed: onPressed,
    child: Text(label),
  );

  List<Widget> _actions(AppLocalizations l) {
    void close() => Navigator.pop(context);
    final service = _offer?.kind.label ?? '';
    return switch (_step) {
      _Step.checking || _Step.delivering => const [],
      _Step.review || _Step.signingIn => [
        _secondary(
          l.syncSpaceReject,
          _rejecting || _step == _Step.signingIn ? null : _reject,
        ),
        _primary(
          l.tvSignInAction(service),
          _rejecting || _step == _Step.signingIn ? null : _signIn,
        ),
      ],
      _Step.done => [_primary(l.tvSignInFinish, close)],
      _Step.lookupFailed => [
        _secondary(l.cancel, close),
        _primary(l.retry, _lookup),
      ],
      _Step.otherSpace => [
        _secondary(l.cancel, close),
        _primary(
          l.tvSignInOpenSpace,
          () => Navigator.pop<Object>(context, _Outcome.openSpace),
        ),
      ],
      _Step.unfinished => [
        _secondary(l.cancel, close),
        _primary(l.tvSignInAgain, _signIn),
      ],
      _Step.expired => [
        _secondary(l.cancel, close),
        _primary(
          l.tvSignInRescan,
          () => Navigator.pop<Object>(context, _Outcome.rescan),
        ),
      ],
      _Step.otherAccount => [
        _secondary(l.tvSignInKeepAccount, _signIn),
        _primary(l.tvSignInUseAccount, _deliver),
      ],
      _Step.undelivered => [
        _secondary(l.cancel, close),
        _primary(l.retry, _deliver),
      ],
    };
  }

  static String _platform(AppLocalizations l, String platform) =>
      switch (platform) {
        'tizen' => l.tvSignInBrand('Samsung'),
        'webos' => l.tvSignInBrand('LG'),
        'tvos' => 'Apple TV',
        'android' => 'Android TV',
        'vega' => 'Fire TV',
        _ => '',
      };

  Widget _review(AppLocalizations l) {
    final offer = _offer!;
    final theme = ShadTheme.of(context);
    final platform = _platform(l, offer.platform);
    return SettingsListView(
      children: [
        SettingsSection(
          children: [
            SettingsRow(
              title: offer.name,
              description: [
                if (platform.isNotEmpty) platform,
                l.tvSignInSameSpace,
              ].join(' · '),
              icon: AppIcons.tv,
            ),
            SettingsRow(
              title: l.tvSignInDrive,
              control: Text(offer.kind.label),
            ),
            SettingsRow(
              title: l.tvSignInSafety,
              control: Text(
                offer.safetyCode,
                key: const ValueKey('tv-sign-in-safety-code'),
                style: theme.textTheme.p.copyWith(
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.foreground,
                ),
              ),
            ),
          ],
        ),
        Text(l.tvSignInSafetyHint(offer.safetyCode), style: theme.textTheme.p),
        const SizedBox(height: AppSpacing.xl),
        SettingsSection(
          children: [
            SettingsRow(
              title: l.tvSignInOnlyTv,
              description: l.tvSignInOnlyTvHint(offer.name),
              icon: AppIcons.secure,
            ),
            SettingsRow(
              title: l.tvSignInReadOnly,
              description: l.tvSignInReadOnlyHint,
              icon: AppIcons.folder,
            ),
          ],
        ),
      ],
    );
  }

  Widget _notice(AppLocalizations l) {
    final theme = ShadTheme.of(context);
    final semantic = AppSemanticColors.of(context);
    final name = _offer?.name ?? '';
    final service = _offer?.kind.label ?? '';
    final warning = semantic.warning;
    final (
      IconData? icon,
      Color color,
      String title,
      String detail,
    ) = switch (_step) {
      _Step.delivering => (
        null,
        warning,
        l.tvSignInDelivering(name),
        l.tvSignInDeliveringHint,
      ),
      _Step.done => (
        AppIcons.success,
        semantic.success,
        l.tvSignInDone(name, service),
        l.tvSignInDoneHint,
      ),
      _Step.lookupFailed => (
        AppIcons.warning,
        warning,
        l.tvSignInLookupFailed,
        l.tvSignInLookupFailedHint,
      ),
      _Step.otherSpace => (
        AppIcons.warning,
        warning,
        l.tvSignInOtherSpace,
        l.tvSignInOtherSpaceHint,
      ),
      _Step.unfinished => (
        AppIcons.warning,
        warning,
        l.tvSignInUnfinished(service),
        l.tvSignInUnfinishedHint,
      ),
      _Step.expired => (
        AppIcons.clock,
        warning,
        l.tvSignInExpired,
        l.tvSignInExpiredHint,
      ),
      _Step.otherAccount => (
        AppIcons.warning,
        warning,
        l.tvSignInOtherAccount,
        l.tvSignInOtherAccountHint(_signedInAs ?? '', _offer?.account ?? ''),
      ),
      _Step.undelivered => (
        AppIcons.warning,
        warning,
        l.tvSignInUndelivered(name),
        l.tvSignInUndeliveredHint,
      ),
      _ => (null, warning, l.loading, ''),
    };
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Semantics(
          liveRegion: true,
          child: Column(
            key: ValueKey('tv-sign-in-${_step.name}'),
            spacing: AppSpacing.md,
            children: [
              if (icon == null)
                const SizedBox.square(
                  dimension: 48,
                  child: CircularProgressIndicator(),
                )
              else
                Icon(icon, size: 56, color: color),
              Text(
                title,
                textAlign: TextAlign.center,
                style: theme.textTheme.h4,
              ),
              if (detail.isNotEmpty)
                Text(
                  detail,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.muted.copyWith(fontSize: 15),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
