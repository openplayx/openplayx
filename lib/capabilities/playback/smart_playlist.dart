import 'dart:io';

import 'package:xml/xml.dart';

import '../../core/capabilities/source_capability.dart';
import '../../data/sources/source_config.dart';
import '../library/library_service.dart';
import '../library/media_models.dart';
import '../sources/source_manager.dart';
import 'playback_launcher.dart';

/// A bounded, explicit subset of Kodi song smart playlists. Rules query only
/// the user's visible library; XML paths never grant filesystem/network access.
class SongSmartPlaylist {
  SongSmartPlaylist._(
    this.any,
    this.rules,
    this.order,
    this.descending,
    this.limit,
  );
  final bool any;
  final List<(String, String, String)> rules;
  final String order;
  final bool descending;
  final int limit;

  factory SongSmartPlaylist.parse(String xml) {
    if (xml.length > 65536 ||
        xml.contains('<!DOCTYPE') ||
        xml.contains('<!ENTITY')) {
      throw const FormatException('Invalid smart playlist document');
    }
    final root = XmlDocument.parse(xml).rootElement;
    if (root.name.local != 'smartplaylist' ||
        root.getAttribute('type') != 'songs') {
      throw const FormatException('Only song smart playlists are supported');
    }
    final match = root.getElement('match')?.innerText.trim() ?? 'all';
    if (match != 'all' && match != 'one') {
      throw const FormatException('Unsupported smart playlist match');
    }
    final rules = <(String, String, String)>[];
    for (final node in root.childElements) {
      if (!{
        'name',
        'match',
        'rule',
        'order',
        'limit',
      }.contains(node.name.local)) {
        throw const FormatException('Unsupported smart playlist element');
      }
      if (node.name.local != 'rule') continue;
      final field = node.getAttribute('field');
      final operator = node.getAttribute('operator');
      final values = node.findElements('value').toList();
      if (!{'filename', 'title', 'path'}.contains(field) ||
          !{
            'is',
            'isnot',
            'contains',
            'doesnotcontain',
            'startswith',
            'endswith',
          }.contains(operator) ||
          values.length != 1 ||
          rules.length >= 32) {
        throw const FormatException('Unsupported smart playlist rule');
      }
      rules.add((field!, operator!, values.single.innerText.toLowerCase()));
    }
    final ordering = root.getElement('order');
    final order = ordering?.innerText.trim() ?? 'title';
    final direction = ordering?.getAttribute('direction') ?? 'ascending';
    final limit = int.tryParse(
      root.getElement('limit')?.innerText.trim() ?? '200',
    );
    if (!{'title', 'filename'}.contains(order) ||
        !{'ascending', 'descending'}.contains(direction) ||
        limit == null ||
        limit < 1 ||
        limit > 200) {
      throw const FormatException(
        'Unsupported smart playlist ordering or limit',
      );
    }
    return SongSmartPlaylist._(
      match == 'one',
      rules,
      order,
      direction == 'descending',
      limit,
    );
  }

  bool matches({
    required String title,
    required String filename,
    required String path,
  }) {
    bool apply((String, String, String) rule) {
      final text = switch (rule.$1) {
        'title' => title,
        'filename' => filename,
        _ => path,
      }.toLowerCase();
      return switch (rule.$2) {
        'is' => text == rule.$3,
        'isnot' => text != rule.$3,
        'contains' => text.contains(rule.$3),
        'doesnotcontain' => !text.contains(rule.$3),
        'startswith' => text.startsWith(rule.$3),
        _ => text.endsWith(rule.$3),
      };
    }

    return rules.isEmpty || (any ? rules.any(apply) : rules.every(apply));
  }
}

Future<PlayableStream> openSongSmartPlaylist(
  File file,
  LibraryService library,
  SourceManager sources,
) async {
  if (await file.length() > 65536) {
    throw const FormatException('Smart playlist is too large');
  }
  final query = SongSmartPlaylist.parse(await file.readAsString());
  final matches = <(String, MediaVersion)>[];
  for (var offset = 0; ; offset += 200) {
    if (offset >= 20000) {
      throw const FormatException(
        'Smart playlist library query exceeds 20000 items',
      );
    }
    final page = await library.queryAsync(
      offset: offset,
      limit: 200,
      includeTotal: false,
    );
    for (final media in page) {
      final title = (media['title'] ?? '').toString();
      for (final version in library.versionList(media['id'] as String)) {
        final extension = version.name.split('.').last.toLowerCase();
        if (scanExtensionAudioPresets.contains(extension) &&
            query.matches(
              title: title,
              filename: version.name,
              path: version.ref.id,
            )) {
          matches.add((title, version));
          break;
        }
      }
    }
    if (page.length < 200) break;
  }
  matches.sort((a, b) {
    final first = query.order == 'title' ? a.$1 : a.$2.name;
    final second = query.order == 'title' ? b.$1 : b.$2.name;
    final compared = first.toLowerCase().compareTo(second.toLowerCase());
    return query.descending ? -compared : compared;
  });
  if (matches.isEmpty) {
    throw const FormatException('Smart playlist has no matching library audio');
  }
  final streams = <PlayableStream>[];
  Directory? directory;
  try {
    for (final (_, version) in matches.take(query.limit)) {
      final stream = await PlaybackLauncher(sources).open(version.ref);
      streams.add(stream);
      if (!{'file', 'http', 'https'}.contains(stream.uri.scheme) ||
          stream.uri.toString().contains(RegExp(r'[\r\n]'))) {
        throw const FormatException(
          'Unsupported smart playlist media protocol',
        );
      }
    }
    directory = await Directory.systemTemp.createTemp('opx-smart-playlist-');
    final playlist = File('${directory.path}/songs.m3u');
    await playlist.writeAsString(
      '#EXTM3U\n${streams.map((s) => s.uri.toString()).join('\n')}\n',
    );
    final ownedDirectory = directory;
    return PlayableStream(
      playlist.uri,
      release: () async {
        try {
          await Future.wait(streams.map((stream) => stream.release()));
        } finally {
          await ownedDirectory.delete(recursive: true);
        }
      },
    );
  } catch (_) {
    try {
      await Future.wait(streams.map((stream) => stream.release()));
    } finally {
      await directory?.delete(recursive: true);
    }
    rethrow;
  }
}
