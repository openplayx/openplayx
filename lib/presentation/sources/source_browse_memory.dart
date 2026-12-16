import 'package:flutter/foundation.dart';

import '../../capabilities/sources/source_manager.dart';
import '../../core/capabilities/source_capability.dart';

/// Saved folder stack and per-folder scroll offsets for a source browser.
class SourceBrowseSnapshot {
  SourceBrowseSnapshot({
    required List<SourceEntry> folders,
    required Map<String, double> scrollOffsets,
  }) : folders = List<SourceEntry>.unmodifiable(folders),
       scrollOffsets = Map<String, double>.unmodifiable(scrollOffsets);

  final List<SourceEntry> folders;
  final Map<String, double> scrollOffsets;
}

/// Lightweight in-memory cache remembering the last opened folder stack and
/// scroll offset per `(sourceId, rootId)` for a [SourceManager] session.
class SourceBrowseMemory {
  SourceBrowseMemory._();

  static final Expando<Map<(String, String), SourceBrowseSnapshot>> _byManager =
      Expando<Map<(String, String), SourceBrowseSnapshot>>(
        'SourceBrowseMemory',
      );

  static Map<(String, String), SourceBrowseSnapshot> _storeFor(
    SourceManager manager,
  ) => _byManager[manager] ??= <(String, String), SourceBrowseSnapshot>{};

  static SourceBrowseSnapshot? read(
    SourceManager manager,
    String sourceId, {
    String rootId = '',
  }) => _storeFor(manager)[(sourceId, rootId)];

  static void save(
    SourceManager manager,
    String sourceId, {
    String rootId = '',
    required List<SourceEntry> folders,
    required Map<String, double> scrollOffsets,
  }) {
    _storeFor(manager)[(sourceId, rootId)] = SourceBrowseSnapshot(
      folders: folders,
      scrollOffsets: scrollOffsets,
    );
  }

  static void clearForSource(SourceManager manager, String sourceId) {
    _storeFor(manager).removeWhere((key, _) => key.$1 == sourceId);
  }

  @visibleForTesting
  static void clearAll(SourceManager manager) {
    _storeFor(manager).clear();
  }
}
