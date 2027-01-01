import 'dart:convert';

import '../../core/capabilities/source_capability.dart';
import 'scan_paths.dart';

/// What a scan of a DLNA server remembers until it has read every folder. Such
/// a server lists its files again in views: "All Video" also shows the menus
/// and scraps of a disc, and only the folder of the disc tells what to keep.
///
/// Each page has its notes, stored together with the progress of the scan, so
/// that an interrupted one goes on without reading anything again.
class ViewNotes {
  /// Files listed in their own folder.
  final placed = <String>{};

  /// The deepest folder of other listings of a file: "Folders/Show" says more
  /// than "All Video".
  final views = <String, String>{};

  /// Files of discs whose folder was read.
  final judged = <String>{};

  /// Files that views list under a name as on a disc.
  final clips = <SourceEntry>[];

  /// Folders of discs in views, with all their files.
  final discs = <(String path, List<SourceEntry>)>[];

  static String original(SourceEntry entry) => entry.sameAs ?? entry.ref.id;

  /// Notes where the files among [listed] are, [folder] being shown.
  void place(List<SourceEntry> listed, String folder) {
    for (final entry in listed.where((e) => !e.isFolder)) {
      final original = entry.sameAs;
      if (original == null) {
        placed.add(entry.ref.id);
        continue;
      }
      final path = joinPath(folder, entry.name);
      // An earlier version may have kept the listing itself.
      _view(original, path);
      _view(entry.ref.id, path);
    }
  }

  void _view(String id, String path) {
    int depth(String path) => '/'.allMatches(path).length;
    final known = views[id];
    if (known == null || depth(path) > depth(known)) views[id] = path;
  }

  String encode() {
    List<Object?> file(SourceEntry e) => [e.ref.id, e.sameAs, e.name, e.size];
    return jsonEncode({
      if (placed.isNotEmpty) 'placed': [...placed],
      if (views.isNotEmpty) 'views': views,
      if (judged.isNotEmpty) 'judged': [...judged],
      if (clips.isNotEmpty) 'clips': [...clips.map(file)],
      if (discs.isNotEmpty)
        'discs': [
          for (final (path, files) in discs) [path, files.map(file).toList()],
        ],
    });
  }

  /// Adds the notes [encoded] of one page of [source].
  void add(String source, String encoded) {
    final json = jsonDecode(encoded) as Map<String, Object?>;
    List<Object?> list(String key) => json[key] as List<Object?>? ?? const [];
    SourceEntry file(Object? value) {
      final [id, sameAs, name, size] = value as List<Object?>;
      return SourceEntry(
        ResourceRef(source, id as String),
        name as String,
        isFolder: false,
        sameAs: sameAs as String?,
        size: size as int?,
      );
    }

    placed.addAll(list('placed').cast());
    (json['views'] as Map<String, Object?>? ?? const {}).forEach(
      (id, path) => _view(id, path as String),
    );
    judged.addAll(list('judged').cast());
    clips.addAll(list('clips').map(file));
    for (final disc in list('discs')) {
      final [path, files] = disc as List<Object?>;
      discs.add((path as String, [...(files as List<Object?>).map(file)]));
    }
  }
}
