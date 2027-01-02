import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../assistant/plugins/external/remote_downloads.dart';
import '../../../assistant/plugins/tools/tool_registry.dart';
import '../../../capabilities/artwork/artwork_service.dart';
import '../../../capabilities/playback/models/subtitle_language.dart';
import '../../../core/format/byte_size.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../shared/adaptations/tv/tv_action.dart';
import '../../shared/adaptive/app_experience.dart';
import '../../shared/components/settings/settings_adaptive.dart';
import '../../shared/foundations/icons/app_icons.dart';
import '../../shared/foundations/tokens/app_metrics.dart';
import '../state/ai_results.dart';
import 'ai_result_cards.dart' show AiHandedOver;
import 'ai_result_parts.dart';

/// Why a service did not take or finish a download, in words for everybody.
String aiDownloadProblem(AppLocalizations l, String? code, String platform) =>
    switch (code) {
      'live_not_supported' => l.aiDownloadLive,
      'playlist_not_supported' => l.aiDownloadPlaylist,
      'too_long' => l.aiDownloadTooLong,
      'too_large' => l.aiDownloadTooLarge,
      'unsupported_url' || 'url_blocked' => l.aiDownloadUnsupported,
      'queue_full' => l.aiDownloadBusy,
      'insufficient_space' =>
        '${l.aiDownloadNoSpace}\n${l.aiDownloadNoSpaceHelp}',
      'external_service_removed' => l.aiDownloadServiceGone,
      'external_unauthorized' || 'unauthorized' => l.aiDownloadNeedsAuth,
      'external_unreachable' || 'external_timeout' || 'unreachable' =>
        '${l.aiDownloadServiceOffline}\n${l.aiDownloadServiceOfflineHelp}',
      _ => l.aiDownloadFailedHelp(platform),
    };

String? _codeOf(Object error) => error is ToolFailure ? error.code : null;

/// The subtitles worth keeping: the App's language and English.
List<String> aiDownloadSubtitles(List<String> offered, String localeName) {
  final own = localeName.replaceAll('_', '-').toLowerCase();
  final chosen = <String>{};
  for (final wanted in {subtitleLanguageBase(own), 'en'}) {
    final matching = [
      for (final tag in offered)
        if (subtitleLanguageBase(tag) == wanted) tag,
    ];
    if (matching.isEmpty) continue;
    final name = languageDisplayName(own, localeName);
    chosen.add(
      matching.firstWhere(
        (tag) => tag.replaceAll('_', '-').toLowerCase() == own,
        orElse: () => matching.firstWhere(
          (tag) => languageDisplayName(tag, localeName) == name,
          orElse: () => matching.first,
        ),
      ),
    );
  }
  return [...chosen];
}

Future<T?> _present<T>(
  BuildContext context, {
  required Key key,
  required Widget child,
}) {
  if (!isCompactSettings(context) || AppExperience.isTelevision(context)) {
    return showShadDialog<T>(
      context: context,
      builder: (context) => ShadDialog(
        key: key,
        scrollable: true,
        closeIcon: AppExperience.isTelevision(context)
            ? const SizedBox.shrink()
            : null,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Material(type: MaterialType.transparency, child: child),
        ),
      ),
    );
  }
  return showModalBottomSheet<T>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: ShadTheme.of(context).colorScheme.card,
    builder: (context) => SafeArea(
      key: key,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: child,
      ),
    ),
  );
}

/// The video at the top of a sheet.
class _Header extends StatelessWidget {
  const _Header({required this.page, this.artwork});
  final AiWebResult page;
  final ArtworkService? artwork;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context), theme = ShadTheme.of(context);
    return Row(
      children: [
        ClipRRect(
          borderRadius: AppMetrics.controlRadius,
          child: SizedBox(
            width: 112,
            height: 63,
            child: Stack(
              fit: StackFit.expand,
              children: [
                AiStill(page: page, artwork: artwork),
                if (page.duration case final length?)
                  PositionedDirectional(
                    end: 4,
                    bottom: 4,
                    child: AiLength(length),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                page.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.large.copyWith(fontSize: 16),
              ),
              const SizedBox(height: 2),
              Text(
                l.aiDownloadFrom(page.platform),
                style: theme.textTheme.muted,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

enum TvVideoChoice { phone, download }

/// Where to watch a video from the web, for a remote.
Future<TvVideoChoice?> showTvVideoChoice(
  BuildContext context, {
  required AiWebResult page,
  ArtworkService? artwork,
}) => _present<TvVideoChoice>(
  context,
  key: const ValueKey('ai-tv-choice'),
  child: Builder(
    builder: (context) {
      final l = AppLocalizations.of(context);
      Widget action(
        TvVideoChoice choice,
        IconData icon,
        String label, {
        bool autofocus = false,
      }) => Padding(
        padding: const EdgeInsets.only(top: 12),
        child: TvAction(
          key: ValueKey('ai-tv-${choice.name}'),
          autofocus: autofocus,
          primary: true,
          focusScale: 1.02,
          onPressed: () => Navigator.pop(context, choice),
          child: Row(
            children: [
              Icon(icon, size: 18),
              const SizedBox(width: 12),
              Expanded(child: Text(label)),
            ],
          ),
        ),
      );
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Header(page: page, artwork: artwork),
          const SizedBox(height: 8),
          action(
            TvVideoChoice.phone,
            AppIcons.phone,
            l.aiViewOnPhone(page.platform),
            autofocus: true,
          ),
          action(TvVideoChoice.download, AppIcons.server, l.aiDownloadTv),
          const SizedBox(height: 16),
          Text(l.aiDownloadNote, style: ShadTheme.of(context).textTheme.muted),
        ],
      );
    },
  ),
);

/// Asks for the quality and says where the video goes, then hands it to the
/// service. With [replace], starts that download over instead. Resolves to
/// null when nothing was handed over as a new download.
Future<AiHandedOver?> showAiDownloadSheet(
  BuildContext context, {
  required AiWebResult page,
  required RemoteDownloads downloads,
  ArtworkService? artwork,
  RemoteDownload? replace,
  required VoidCallback onOpen,
}) => _present<AiHandedOver>(
  context,
  key: const ValueKey('ai-download-sheet'),
  child: _DownloadForm(
    page: page,
    downloads: downloads,
    artwork: artwork,
    replace: replace,
    onOpen: onOpen,
  ),
);

class _DownloadForm extends StatefulWidget {
  const _DownloadForm({
    required this.page,
    required this.downloads,
    required this.onOpen,
    this.artwork,
    this.replace,
  });

  final AiWebResult page;
  final RemoteDownloads downloads;
  final ArtworkService? artwork;
  final RemoteDownload? replace;
  final VoidCallback onOpen;

  @override
  State<_DownloadForm> createState() => _DownloadFormState();
}

class _DownloadFormState extends State<_DownloadForm> {
  RemoteDownloadOffer? _offer;
  String? _quality, _problem;
  bool _starting = false;

  /// What a remote acts on next; "cancel" has the focus until it is there.
  final _next = FocusNode(debugLabel: 'download-next');

  @override
  void initState() {
    super.initState();
    unawaited(_inspect().then((_) => _focusNext()));
  }

  @override
  void dispose() {
    _next.dispose();
    super.dispose();
  }

  void _focusNext() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (mounted && AppExperience.isTelevision(context)) _next.requestFocus();
  });

  Future<void> _inspect() async {
    try {
      final offer = await widget.downloads.inspect(widget.page.uri);
      if (!mounted) return;
      final fitting = offer.qualities.where((q) => q.fits);
      setState(() {
        _offer = offer;
        _problem =
            offer.refusal ??
            (offer.qualities.isNotEmpty && fitting.isEmpty
                ? 'too_large'
                : null);
        _quality = fitting.any((q) => q.id == offer.preferred)
            ? offer.preferred
            : fitting.firstOrNull?.id;
      });
    } catch (error) {
      if (mounted) setState(() => _problem = _codeOf(error) ?? '');
    }
  }

  void _retry() {
    setState(() {
      _problem = null;
      _offer = null;
    });
    unawaited(_inspect().then((_) => _focusNext()));
  }

  Future<void> _start() async {
    final offer = _offer;
    if (_starting || offer == null) return;
    final l = AppLocalizations.of(context), quality = _quality;
    setState(() {
      _starting = true;
      _problem = null;
    });
    AiHandedOver? handed;
    try {
      if (widget.replace case final item?) {
        await widget.downloads.again(item, quality: quality);
      } else {
        final started = await widget.downloads.start(
          widget.page.uri,
          title: widget.page.title,
          quality: quality,
          subtitles: aiDownloadSubtitles(
            offer.subtitles ?? const [],
            l.localeName,
          ),
          sizes: offer.sizes,
        );
        handed = (
          title: widget.page.title,
          quality: quality,
          service: started.service,
          tool: started.tool,
          arguments: started.arguments,
          result: started.result,
        );
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          _starting = false;
          _problem = _codeOf(error) ?? '';
        });
      }
      return;
    }
    if (mounted) Navigator.pop(context, handed);
  }

  String? _about(List<RemoteQuality> all, RemoteQuality q) {
    final l = AppLocalizations.of(context);
    if (!q.fits) return l.aiDownloadNoRoom;
    if (q.id == _offer!.preferred) return l.aiDownloadRecommended;
    int? lines(String? id) =>
        int.tryParse(RegExp(r'^\d+').stringMatch(id ?? '') ?? '');
    final own = lines(q.id), best = lines(_offer!.preferred);
    if (own == null || best == null) return null;
    if (own > best) return l.aiDownloadSharper;
    return q == all.last ? l.aiDownloadSmallest : l.aiDownloadSmall;
  }

  Widget _fact(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(label, style: ShadTheme.of(context).textTheme.muted),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: ShadTheme.of(context).textTheme.small,
          ),
        ),
      ],
    ),
  );

  Widget _choice(List<RemoteQuality> all, RemoteQuality q, bool television) {
    final l = AppLocalizations.of(context), theme = ShadTheme.of(context);
    final about = _about(all, q), size = q.bytes;
    final selected = q.id == _quality;
    final pick = !q.fits || _starting
        ? null
        : television
        // One press of OK is enough.
        ? () {
            setState(() => _quality = q.id);
            unawaited(_start());
          }
        : () => setState(() => _quality = q.id);
    final content = Row(
      children: [
        SizedBox(
          width: 64,
          child: Text(
            q.id,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        Expanded(child: Text(about ?? '')),
        if (size != null) ...[
          const SizedBox(width: 8),
          Text(formatBytes(size, locale: l.localeName)),
        ],
        const SizedBox(width: 8),
        SizedBox(
          width: 18,
          child: selected ? const Icon(AppIcons.check, size: 18) : null,
        ),
      ],
    );
    if (television) {
      return TvAction(
        key: ValueKey('ai-quality-${q.id}'),
        focusNode: selected ? _next : null,
        primary: true,
        focusScale: 1.02,
        onPressed: pick,
        child: content,
      );
    }
    final color = pick == null
        ? theme.colorScheme.mutedForeground
        : theme.colorScheme.foreground;
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      child: InkWell(
        key: ValueKey('ai-quality-${q.id}'),
        onTap: pick,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: DefaultTextStyle.merge(
            style: theme.textTheme.small.copyWith(
              color: color,
              fontWeight: FontWeight.w400,
            ),
            child: IconTheme.merge(
              data: IconThemeData(color: theme.colorScheme.primary),
              child: content,
            ),
          ),
        ),
      ),
    );
  }

  Widget _qualities(List<RemoteQuality> all, bool television) => television
      ? Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, q) in all.indexed) ...[
              if (i > 0) const SizedBox(height: 8),
              _choice(all, q, true),
            ],
          ],
        )
      : AiPanel(children: [for (final q in all) _choice(all, q, false)]);

  List<Widget> _details(RemoteDownloadOffer offer, bool television) {
    final l = AppLocalizations.of(context), theme = ShadTheme.of(context);
    final serviceId =
        widget.replace?.service ?? widget.downloads.service?.$1.id;
    final target = serviceId == null
        ? null
        : widget.downloads.destination(serviceId);
    final subtitles = [
      for (final tag in aiDownloadSubtitles(
        offer.subtitles ?? const [],
        l.localeName,
      ))
        languageDisplayName(tag, l.localeName) ?? tag,
    ];
    final size = offer.sizes[_quality];
    return [
      if (offer.qualities.isEmpty)
        _fact(l.aiDownloadQuality, l.aiDownloadServiceDecides)
      else ...[
        Text(l.aiDownloadQuality, style: theme.textTheme.muted),
        const SizedBox(height: 8),
        _qualities(offer.qualities, television),
        const SizedBox(height: 8),
      ],
      if (offer.subtitles != null)
        _fact(
          l.aiDownloadSubtitles,
          subtitles.isEmpty ? l.aiDownloadNoSubtitles : subtitles.join(' · '),
        ),
      _fact(
        l.aiDownloadSaveTo,
        target == null
            ? l.aiDownloadServiceDecides
            : l.aiDownloadInSource(target.displayName),
      ),
      _fact(
        l.aiDownloadAfterwards,
        target == null
            ? l.aiDownloadPlaysIfReachable
            : l.aiDownloadPlaysAfterwards,
      ),
      const SizedBox(height: 6),
      Text(l.aiDownloadNote, style: theme.textTheme.muted),
      if (!television || offer.qualities.isEmpty) ...[
        const SizedBox(height: 16),
        ShadButton(
          key: const ValueKey('ai-download-start'),
          focusNode: _next,
          enabled: !_starting,
          leading: _starting
              ? const SizedBox.square(
                  dimension: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : null,
          onPressed: () => unawaited(_start()),
          child: Flexible(
            child: Text(
              size == null
                  ? l.aiDownloadStart
                  : l.aiDownloadStartSize(
                      formatBytes(size, locale: l.localeName),
                    ),
              maxLines: 2,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context), theme = ShadTheme.of(context);
    final television = AppExperience.isTelevision(context);
    final offer = _offer, problem = _problem;
    // Nothing to choose from: the page itself is the problem.
    final refused =
        problem != null &&
        (offer == null || offer.refusal != null || _quality == null);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(page: widget.page, artwork: widget.artwork),
        const SizedBox(height: 16),
        if (problem != null) ...[
          AiResultNoticeRow(
            key: const ValueKey('ai-download-problem'),
            text: aiDownloadProblem(l, problem, widget.page.platform),
          ),
          const SizedBox(height: 12),
        ],
        if (refused) ...[
          ShadButton(
            key: const ValueKey('ai-download-open'),
            focusNode: _next,
            leading: Icon(
              television ? AppIcons.phone : LucideIcons.externalLink,
              size: 16,
            ),
            onPressed: () {
              Navigator.pop(context);
              widget.onOpen();
            },
            child: Flexible(
              child: Text(
                television
                    ? l.aiViewOnPhone(widget.page.platform)
                    : l.aiViewOn(widget.page.platform),
              ),
            ),
          ),
          if (offer == null) ...[
            const SizedBox(height: 8),
            ShadButton.outline(
              key: const ValueKey('ai-download-inspect-again'),
              onPressed: _retry,
              child: Text(l.retry),
            ),
          ],
        ] else if (offer == null)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Center(
              child: SizedBox.square(
                dimension: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          )
        else
          ..._details(offer, television),
        const SizedBox(height: 8),
        ShadButton.ghost(
          key: const ValueKey('ai-download-dismiss'),
          // Something has to hold the focus while the service is asked.
          autofocus: television && offer == null && problem == null,
          onPressed: () => Navigator.pop(context),
          child: Text(
            l.cancel,
            style: TextStyle(color: theme.colorScheme.foreground),
          ),
        ),
      ],
    );
  }
}
