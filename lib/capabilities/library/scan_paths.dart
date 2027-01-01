import 'dart:math';

import '../../core/capabilities/source_capability.dart';
import '../../data/sources/source_scan_paths.dart';

/// Where a file is shown to be, `/`-separated: its folder names tell a series
/// from its episode files, and a film from its bonus clips. SQL counterpart
/// of [resourcePath] for a `resources` row `r`.
const resourcePathSql = r"replace(COALESCE(r.path,r.item),'\','/')";

/// Folder and file names of the `resources` [row], null when only an opaque
/// ID is known. Identity stays with `item`; this one is for reading only.
String? resourcePath(Map<String, Object?> row) =>
    row['path'] as String? ??
    itemPath(row['item'] as String, row['name'] as String);

/// One name of a display path; a cloud drive allows `/` in it.
String pathSegment(String name) => name.replaceAll('/', '_');

/// [path] in the form the name parser expects beside the file name [name].
String? evidencePath(String name, String? path) =>
    path != null && name.contains('/')
    ? path.substring(0, path.lastIndexOf('/') + 1)
    : path;

String joinPath(String folder, String name) =>
    folder.isEmpty ? pathSegment(name) : '$folder/${pathSegment(name)}';

/// A folder inside an unpacked Blu-ray or DVD of a source that cannot play it
/// as a whole. Menus and other scraps among its files stay out of the library;
/// the films or episodes enter it, named after the folder of the disc.
class DiscFolder {
  const DiscFolder._(this.outer, this._part, this._bareNames);

  /// Folder that holds `BDMV` or `VIDEO_TS`; empty when it is unknown.
  final String outer;
  final String _part;
  final bool _bareNames;

  /// The disc part at [path], null for any other folder. With [bareNames] the
  /// source may list files without their extensions, as DLNA servers do.
  static DiscFolder? of(String path, {bool bareNames = false}) {
    final parts = path
        .replaceAll('\\', '/')
        .replaceFirst(RegExp(r'/+$'), '')
        .split('/');
    String outer(int levels) =>
        parts.sublist(0, parts.length - levels).join('/');
    final last = parts.last.toUpperCase();
    if (last == 'BDMV' || last == 'VIDEO_TS') {
      return DiscFolder._(outer(1), last, bareNames);
    }
    if (last == 'STREAM' &&
        parts.length > 1 &&
        parts[parts.length - 2].toUpperCase() == 'BDMV') {
      // Without extensions the clips of a camera look like those of a disc;
      // cameras keep them in this folder.
      if (bareNames &&
          parts[max(0, parts.length - 3)].toUpperCase() == 'AVCHD') {
        return null;
      }
      return DiscFolder._(outer(2), last, bareNames);
    }
    return null;
  }

  /// Whether [name], with or without its extension, is like that of a file
  /// inside a disc: a clip, a menu or a part of a title.
  static bool isClip(String name) => _clip.hasMatch(name);
  static final _clip = RegExp(
    r'^(?:\d{5}(?:\.m2ts)?|(?:VIDEO_TS|VTS_\d\d_\d)(?:\.VOB)?)$',
    caseSensitive: false,
  );

  static final _bluray = RegExp(r'^(\d{5})\.m2ts$', caseSensitive: false);
  // VTS_01_1.VOB to VTS_01_9.VOB hold title set 01; VTS_01_0.VOB its menu.
  static final _dvd = RegExp(r'^VTS_(\d\d)_[1-9]\.VOB$', caseSensitive: false);
  static final _bareBluray = RegExp(
    r'^(\d{5})(?:\.m2ts)?$',
    caseSensitive: false,
  );
  static final _bareDvd = RegExp(
    r'^VTS_(\d\d)_[1-9](?:\.VOB)?$',
    caseSensitive: false,
  );

  /// A title is left out only when it is below both limits: menus, logos and
  /// warnings are. Losing a film or an episode without a word is worse than
  /// one clip too many, so the limits are low.
  ///
  /// About three minutes of Blu-ray or ten minutes of DVD video.
  static const _smallClip = 512 * 1024 * 1024;

  /// Part of the largest title. The episodes of one disc differ by a factor of
  /// two or three, menus by a hundred; small discs have small episodes, which
  /// a size alone would drop.
  static const _smallShare = 1 / 20;

  /// The largest title is the film when no other has this part of its size;
  /// otherwise the disc holds episodes or several cuts, all of them numbered.
  static const _filmShare = 1 / 2;

  /// What to scan of the complete listing [entries]. [disc] is true when these
  /// are the titles of the disc, already renamed. A folder that only looks
  /// like a disc, such as the `BDMV` of a camera with its own clips, stays as
  /// it is.
  ({List<SourceEntry> entries, bool disc}) select(List<SourceEntry> entries) {
    if (_part == 'BDMV') {
      final streams = entries
          .where((e) => e.isFolder && e.name.toUpperCase() == 'STREAM')
          .toList();
      return (entries: streams.isEmpty ? entries : streams, disc: false);
    }
    final pattern = switch ((_part == 'STREAM', _bareNames)) {
      (true, false) => _bluray,
      (false, false) => _dvd,
      (true, true) => _bareBluray,
      (false, true) => _bareDvd,
    };
    final titles = <String, List<SourceEntry>>{};
    for (final entry in entries) {
      final title = entry.isFolder ? null : pattern.firstMatch(entry.name)?[1];
      if (title != null) (titles[title] ??= []).add(entry);
    }
    if (titles.isEmpty) return (entries: entries, disc: false);

    // Null when the source did not list a size: such a title is always kept.
    int? size(String title) {
      var sum = 0;
      for (final file in titles[title]!) {
        if (file.size == null) return null;
        sum += file.size!;
      }
      return sum;
    }

    final sizes = {for (final title in titles.keys) title: size(title)};
    final largest = sizes.values.fold<int>(
      0,
      (max, size) => size != null && size > max ? size : max,
    );
    final kept = titles.keys.where((title) {
      final size = sizes[title];
      return size == null ||
          size >= _smallClip ||
          size >= largest * _smallShare;
    }).toList()..sort();
    final rivals = kept.where((title) {
      final size = sizes[title];
      return size == null || size >= largest * _filmShare;
    }).toList();
    final film = rivals.length == 1 && sizes[rivals.single] != null
        ? rivals.single
        : null;
    if (film != null) {
      kept
        ..remove(film)
        ..insert(0, film);
    }
    final folder = outer.split('/').last;
    final name = folder.isNotEmpty
        ? folder
        : _part == 'STREAM'
        ? 'BDMV'
        : _part;
    return (
      entries: [
        for (final (i, title) in kept.indexed)
          ..._title(
            title == film || kept.length == 1 ? name : '$name - ${i + 1}',
            titles[title]!,
          ),
      ],
      disc: true,
    );
  }

  /// A DVD cuts a title into files of 1 GB: they are the parts of one film,
  /// played one after another.
  static Iterable<SourceEntry> _title(
    String name,
    List<SourceEntry> files,
  ) sync* {
    files.sort((a, b) => a.name.toUpperCase().compareTo(b.name.toUpperCase()));
    final first = files.first.ref.id;
    for (final (i, file) in files.indexed) {
      final dot = file.name.lastIndexOf('.');
      final extension = dot < 0 ? '' : file.name.substring(dot);
      final title = '${i == 0 ? name : '$name part ${i + 1}'}$extension';
      yield SourceEntry(
        file.ref,
        title,
        isFolder: false,
        size: file.size,
        sameAs: file.sameAs,
        media: SourceMediaInfo(
          id: file.ref.id,
          title: title,
          kind: i == 0 ? 'video' : SourceMediaInfo.moviePartKind,
          parentId: i == 0 ? null : first,
          episode: files.length == 1 ? null : i + 1,
          hasMetadata: false,
        ),
      );
    }
  }
}
