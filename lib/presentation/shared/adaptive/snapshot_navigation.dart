import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show ExpansionTile, ExpansibleController;
import 'package:flutter/widgets.dart';

const snapshotTourDefine = String.fromEnvironment('OPENPLAYX_SNAPSHOT_TOUR');
const vegaSnapshotBuild =
    String.fromEnvironment('OPENPLAYX_TV_PLATFORM') == 'vega' &&
    bool.fromEnvironment('OPENPLAYX_VEGA_SNAPSHOT');

bool get snapshotTourRequested =>
    (!kReleaseMode || vegaSnapshotBuild) && snapshotTourDefine.isNotEmpty;

enum SnapshotState { dialog, error, expanded, menu }

/// A safe page-opening action that the automatic snapshot tour can invoke.
/// Keep IDs stable across layouts, locales and representative data records.
/// Use the same ID for different entrances to the same page.
class SnapshotPageLink extends StatelessWidget {
  const SnapshotPageLink({
    super.key,
    required this.id,
    required this.open,
    this.state,
    this.restore,
    required this.child,
  });

  final String id;
  final VoidCallback? open;
  final SnapshotState? state;

  /// For pages presented inline, restore the previous content after visiting.
  /// The destination must expose a [SnapshotPageContent] with the same ID.
  final VoidCallback? restore;
  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}

/// An ordinary expansion tile whose expanded contents can also be toured.
class SnapshotExpansionTile extends StatefulWidget {
  const SnapshotExpansionTile({
    super.key,
    required this.snapshotId,
    required this.title,
    required this.children,
    this.leading,
    this.subtitle,
    this.tilePadding,
    this.initiallyExpanded = false,
  });

  final String? snapshotId;
  final Widget title;
  final List<Widget> children;
  final Widget? leading, subtitle;
  final EdgeInsetsGeometry? tilePadding;
  final bool initiallyExpanded;

  @override
  State<SnapshotExpansionTile> createState() => _SnapshotExpansionTileState();
}

class _SnapshotExpansionTileState extends State<SnapshotExpansionTile> {
  final _controller = ExpansibleController();
  bool _preview = false;
  ScrollPosition? _scroll;
  double? _offset;

  void _open() {
    _scroll = Scrollable.maybeOf(context)?.position;
    _offset = _scroll?.pixels;
    setState(() => _preview = true);
    _controller.expand();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _preview) {
        unawaited(Scrollable.ensureVisible(context, alignment: .1));
      }
    });
  }

  Future<void> _close() async {
    _controller.collapse();
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    setState(() => _preview = false);
    final scroll = _scroll;
    final offset = _offset;
    if (scroll != null && offset != null) scroll.jumpTo(offset);
    _scroll = null;
    _offset = null;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tile = ExpansionTile(
      controller: _controller,
      title: widget.title,
      leading: widget.leading,
      subtitle: widget.subtitle,
      tilePadding: widget.tilePadding,
      initiallyExpanded: widget.initiallyExpanded,
      expansionAnimationStyle: snapshotTourRequested
          ? AnimationStyle.noAnimation
          : null,
      children: widget.children,
    );
    final id = widget.snapshotId;
    if (!snapshotTourRequested || id == null || widget.initiallyExpanded) {
      return tile;
    }
    return SnapshotPageLink(
      id: id,
      state: SnapshotState.expanded,
      open: _preview ? null : _open,
      child: SnapshotPageContent(
        id: id,
        active: _preview,
        close: _close,
        child: tile,
      ),
    );
  }
}

/// Identifies the current content of an inline page, such as a split editor.
class SnapshotPageContent extends StatelessWidget {
  const SnapshotPageContent({
    super.key,
    required this.id,
    this.active = true,
    this.close,
    required this.child,
  });

  final String id;
  final bool active;
  final FutureOr<void> Function()? close;
  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}

/// The shell's available destinations, in the same order as its navigation.
class SnapshotTabs extends StatelessWidget {
  const SnapshotTabs({
    super.key,
    required this.tabs,
    required this.selected,
    required this.select,
    this.prepareMedia,
    required this.child,
  });

  final List<String> tabs;
  final int selected;
  final ValueChanged<int> select;
  final Future<void> Function(Map<String, String>)? prepareMedia;
  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}
