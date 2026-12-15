import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

const snapshotTourDefine = String.fromEnvironment('OPENPLAYX_SNAPSHOT_TOUR');
bool get snapshotTourRequested =>
    !kReleaseMode && snapshotTourDefine.isNotEmpty;

/// A safe page-opening action that the automatic snapshot tour can invoke.
/// Keep IDs stable across layouts, locales and representative data records.
/// Use the same ID for different entrances to the same page.
class SnapshotPageLink extends StatelessWidget {
  const SnapshotPageLink({
    super.key,
    required this.id,
    required this.open,
    this.restore,
    required this.child,
  });

  final String id;
  final VoidCallback? open;

  /// For pages presented inline, restore the previous content after visiting.
  /// The destination must expose a [SnapshotPageContent] with the same ID.
  final VoidCallback? restore;
  final Widget child;

  @override
  Widget build(BuildContext context) => child;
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
