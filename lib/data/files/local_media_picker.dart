import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../l10n/l10n.dart';

class LocalMedia {
  const LocalMedia(this.uri, this.name);
  final Uri uri;
  final String name;
}

const _mediaExtensions = [
  'mp4',
  'mkv',
  'mov',
  'avi',
  'webm',
  'm4v',
  'mp3',
  'flac',
  'wav',
  'm4a',
  'dsm',
  'aax',
  'uni',
  'dsp',
  'hps',
  'ymf',
  'nmf',
  'sid',
  'ts',
  // Disc images.
  'iso',
  'img',
  'nrg',
  'bin',
  'ifo',
];
const _vvcExtensions = ['266', 'h266', 'vvc'];

LocalMedia? droppedWindowsMedia(String path) {
  if (path.isEmpty || path.endsWith(r'\') || path.endsWith('/')) return null;
  final uri = Uri.file(path, windows: true);
  final name = uri.pathSegments.last;
  final dot = name.lastIndexOf('.');
  if (dot <= 0) return null;
  final extension = name.substring(dot + 1).toLowerCase();
  if (!_mediaExtensions.contains(extension) &&
      !_vvcExtensions.contains(extension)) {
    return null;
  }
  return LocalMedia(uri, name);
}

Future<LocalMedia?> pickLocalMedia() async {
  // file_selector_android eagerly reads the complete file into memory.
  // The native picker copies with a bounded buffer and returns metadata only.
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
    final media = await const MethodChannel('openplayx/local_media')
        .invokeMapMethod<String, dynamic>('pickMedia');
    if (media == null) return null;
    return LocalMedia(
      Uri.file(media['path'] as String),
      media['name'] as String,
    );
  }
  final file = await openFile(
    acceptedTypeGroups: [
      XTypeGroup(
        label: appStrings.pickerVideoAudio,
        extensions: _mediaExtensions,
        mimeTypes: ['video/*', 'audio/*'],
        uniformTypeIdentifiers: ['public.movie', 'public.audio'],
      ),
      XTypeGroup(
        label: 'H.266 / VVC',
        extensions: _vvcExtensions,
        // Raw bitstreams may have no movie UTI registered on Apple platforms.
        uniformTypeIdentifiers: ['public.data'],
      ),
      XTypeGroup(label: appStrings.pickerAllFiles),
    ],
  );
  if (file == null) return null;
  final uri = file.path.startsWith('content://')
      ? Uri.parse(file.path)
      : Uri.file(file.path);
  return LocalMedia(uri, file.name);
}

/// Picks an external subtitle file to add to the current playback.
Future<Uri?> pickSubtitleFile() async {
  final file = await openFile(
    acceptedTypeGroups: const [
      XTypeGroup(
        label: 'Subtitles',
        extensions: ['srt', 'ass', 'ssa', 'vtt', 'sub', 'idx', 'smi', 'txt'],
        // iOS rejects extension-only groups before opening its picker. Allow
        // data files since subtitle formats do not share a registered UTI.
        uniformTypeIdentifiers: ['public.data'],
      ),
      XTypeGroup(label: '*'),
    ],
  );
  if (file == null) return null;
  return file.path.startsWith('content://')
      ? Uri.parse(file.path)
      : Uri.file(file.path);
}
