import 'dart:io';

/// Folders that every disc names alike; they say nothing about its content.
const _standardFolders = {'VIDEO_TS', 'AUDIO_TS', 'BDMV'};

/// Name to show for the disc at [path]: that of the folder around it when the
/// disc was found by a standard folder such as `VIDEO_TS`.
String discName(String path) {
  final names = Directory(path).uri.pathSegments
      .where((s) => s.isNotEmpty)
      .toList();
  final name = names.lastOrNull ?? path;
  if (!isStandardDiscFolder(name) || names.length < 2) return name;
  final parent = names[names.length - 2];
  // A disc in a drive (`D:\VIDEO_TS`) has no folder around it.
  return RegExp(r'^[A-Za-z]:$').hasMatch(parent) ? name : parent;
}

bool isStandardDiscFolder(String name) =>
    _standardFolders.contains(name.toUpperCase());

/// The file of the disc [uri] (`dvd` or `bluray`) that holds its main film one
/// fifth in, for a cover. Null when there is none or it is scrambled, as that
/// decodes to noise.
Future<File?> discCoverFile(Uri uri) async {
  final root = uri.replace(scheme: 'file').toFilePath();
  final dvd = uri.isScheme('dvd');
  // VTS_01_1.VOB to VTS_01_9.VOB hold title set 01; VTS_01_0.VOB its menu.
  final pattern = dvd
      ? RegExp(r'^VTS_(\d\d)_[1-9]\.VOB$', caseSensitive: false)
      : RegExp(r'^(\d{5})\.m2ts$', caseSensitive: false);
  final titles = <String, List<(String, File, int)>>{};
  await for (final file in Directory(
    dvd ? '$root/VIDEO_TS' : '$root/BDMV/STREAM',
  ).list(followLinks: false)) {
    if (file is! File) continue;
    final name = file.uri.pathSegments.last;
    final title = pattern.firstMatch(name)?[1];
    if (title == null) continue;
    (titles[title] ??= []).add((name, file, await file.length()));
  }
  int size(List<(String, File, int)> files) =>
      files.fold(0, (sum, f) => sum + f.$3);
  final main = titles.values.fold<List<(String, File, int)>>(
    [],
    (a, b) => size(b) > size(a) ? b : a,
  )..sort((a, b) => a.$1.compareTo(b.$1));
  var left = size(main) ~/ 5;
  for (final (_, file, length) in main) {
    if (left < length) {
      return dvd && await _scrambled(file, length) ? null : file;
    }
    left -= length;
  }
  return null;
}

/// Whether sampled sectors of the DVD file [file] are CSS-scrambled. Such a
/// sector says so in the readable header of its packet.
Future<bool> _scrambled(File file, int length) async {
  const sector = 2048, samples = 64, run = 16;
  final input = await file.open();
  try {
    for (var i = 0; i < samples; i++) {
      await input.setPosition(length ~/ sector * i ~/ samples * sector);
      final bytes = await input.read(sector * run);
      for (var o = 0; o + sector <= bytes.length; o += sector) {
        final stream = bytes[o + 17];
        if (bytes[o + 2] == 1 &&
            bytes[o + 3] == 0xba &&
            (stream == 0xbd || (stream >= 0xc0 && stream <= 0xef)) &&
            bytes[o + 20] & 0xc0 == 0x80 &&
            bytes[o + 20] & 0x30 != 0) {
          return true;
        }
      }
    }
    return false;
  } finally {
    await input.close();
  }
}

/// Native main-title playback for complete, unencrypted local disc trees.
/// Menus/BD-J and encrypted commercial discs are outside this entry point.
Future<Uri?> discDirectoryUri(String path) async {
  Future<bool> file(String p) async =>
      await FileSystemEntity.type(p, followLinks: false) ==
      FileSystemEntityType.file;
  Future<bool> directory(String p) async =>
      await FileSystemEntity.type(p, followLinks: false) ==
      FileSystemEntityType.directory;
  if (!await directory(path)) return null;
  final name =
      Directory(path).uri.pathSegments.where((s) => s.isNotEmpty).lastOrNull ??
      '';
  final bd = name == 'BDMV' ? path : '$path/BDMV';
  final dvd = name == 'VIDEO_TS' ? path : '$path/VIDEO_TS';
  if (await file('$bd/index.bdmv') &&
      await file('$bd/MovieObject.bdmv') &&
      await directory('$bd/PLAYLIST') &&
      await directory('$bd/CLIPINF') &&
      await directory('$bd/STREAM')) {
    return Uri.file(Directory(bd).parent.path).replace(scheme: 'bluray');
  }
  if (await file('$dvd/VIDEO_TS.IFO') &&
      await file('$dvd/VIDEO_TS.BUP') &&
      await file('$dvd/VTS_01_0.IFO') &&
      await file('$dvd/VTS_01_1.VOB')) {
    return Uri.file(Directory(dvd).parent.path).replace(scheme: 'dvd');
  }
  return null;
}
