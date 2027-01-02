import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// A channel that Dart uses but a desktop runner never registers fails
/// silently: the button hides itself or does nothing. This reads the runners
/// and follows the calls made while each window is set up.
void main() {
  // Windows that play video, with their own Flutter engine.
  final playerWindows = RegExp(r'Platform\.is(MacOS|Windows|Linux)')
      .allMatches(
        RegExp(r'bool get supportsPlayerWindow =>([^;]+);')
            .firstMatch(File('lib/app/player_window.dart').readAsStringSync())!
            .group(1)!,
      )
      .map((match) => match.group(1)!.toLowerCase())
      .toSet();

  final runners = [
    _Runner(
      'macos',
      directory: 'macos/Runner',
      setUp: 'setUp',
      playerCallback: 'setOnWindowCreatedCallback',
    ),
    _Runner(
      'windows',
      directory: 'windows/runner',
      setUp: 'OnCreate',
      playerCallback: 'DesktopMultiWindowSetWindowCreatedCallback',
    ),
    _Runner(
      'linux',
      directory: 'linux/runner',
      setUp: 'my_application_activate',
      playerCallback: 'desktop_multi_window_plugin_set_window_created_callback',
    ),
  ];

  test('player windows are known for each desktop system', () {
    expect(playerWindows, {'macos', 'linux'});
  });

  // The player window's assistant button brings the main window forward.
  test('linux main window can be presented', () {
    expect(
      File('lib/app/player_window.dart').readAsStringSync(),
      allOf(contains("'openplayx/window_chrome'"), contains("'present'")),
    );
    final linux = runners.singleWhere((runner) => runner.platform == 'linux');
    expect(
      linux.mainWindow,
      containsAll(['openplayx/window_chrome', 'present']),
    );
  });

  // Dart draws the title bar of every Linux window. In a window without this
  // channel its buttons do nothing and GTK's own bar stays above it.
  test('linux windows leave the title bar to the App', () {
    final linux = runners.singleWhere((runner) => runner.platform == 'linux');
    for (final window in [linux.mainWindow, linux.playerWindow]) {
      expect(window, containsAll(_titleBar));
    }
    expect(linux.playerWindow, contains('pictureInPictureChanged'));
    final source = File('linux/runner/my_application.cc').readAsStringSync();
    // Player windows need it before GTK creates them, and again once
    // desktop_multi_window has given them a header bar.
    for (final setUp in [
      'my_application_activate',
      'window_added_cb',
      'configure_player_window',
    ]) {
      final body = source.substring(source.indexOf('static void $setUp('));
      expect(
        body.substring(0, body.indexOf('\n}')),
        contains('remove_title_bar('),
        reason: setUp,
      );
    }
    expect(source, contains('"window-added", G_CALLBACK(window_added_cb)'));
  });

  for (final runner in runners) {
    final separate = playerWindows.contains(runner.platform);
    test('${runner.platform} main window registers its channels', () {
      expect(runner.mainWindow, containsAll(_fullscreen));
      expect(runner.mainWindow, containsAll(_fileDrop));
      // Playback stays in the main window without separate player windows.
      if (!separate) {
        expect(runner.mainWindow, containsAll(_pictureInPicture));
      }
    });

    if (separate) {
      test('${runner.platform} player window registers its channels', () {
        expect(
          runner.playerWindow,
          containsAll([
            ..._fullscreen,
            ..._pictureInPicture,
            'openplayx/player_window',
          ]),
        );
      });
    }
  }
}

// Channels with the methods that Dart and the runners call on them.
const _fullscreen = [
  'openplayx/window',
  'isFullScreen',
  'setFullScreen',
  'fullScreenChanged',
];
const _titleBar = [
  'openplayx/window_chrome',
  'isMaximized',
  'startDrag',
  'minimize',
  'toggleMaximize',
  'close',
  'maximizedChanged',
  'fullScreenChanged',
];
const _fileDrop = ['openplayx/file_drop'];
const _pictureInPicture = [
  'openplayx/picture_in_picture',
  'isSupported',
  'enter',
  'exit',
  'changed',
];

/// The channel and method names used by each window of one native runner.
class _Runner {
  _Runner(
    this.platform, {
    required String directory,
    required String setUp,
    required String playerCallback,
  }) {
    final source = Directory(directory)
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => RegExp(r'\.(swift|cc|cpp)$').hasMatch(file.path))
        .map((file) => file.readAsStringSync())
        .join('\n')
        .replaceAll(RegExp(r'^\s*//.*$', multiLine: true), '');

    // Functions and top-level types. Both start and end at the same
    // indentation; only Swift methods are indented.
    final declarations = RegExp(
      r'^(  )?(?=[A-Za-z@])(?!return\b|else\b|if\b|for\b|switch\b)'
      r'(?:[^\n;={}]*\b(?:class|struct|func)\s+(\w+)|[^\n;={}()]*?(\w+)\()'
      r'[^;{}]*\{[^\n}]*\n[\s\S]*?^\1\}',
      multiLine: true,
    );
    void collect(String text) {
      for (final match in declarations.allMatches(text)) {
        final name = match.group(2) ?? match.group(3)!;
        final body = match.group(0)!;
        // The window class holds the setup of both windows, so it is read
        // method by method instead of as a whole.
        if (match.group(1) == null &&
            RegExp('^  .*\\bfunc $setUp\\(', multiLine: true).hasMatch(body)) {
          collect(body.substring(body.indexOf('\n') + 1));
        } else {
          _bodies.update(name, (old) => '$old\n$body', ifAbsent: () => body);
        }
      }
    }

    collect(source);

    final setUpBody = _bodies.remove(setUp);
    if (setUpBody == null) throw StateError('$platform: no $setUp()');
    final start = setUpBody.indexOf(playerCallback);
    if (start < 0) throw StateError('$platform: no $playerCallback');
    final end = _closingBrace(setUpBody, setUpBody.indexOf('{', start));
    playerWindow = _names(setUpBody.substring(start, end));
    mainWindow = _names(
      setUpBody.replaceRange(start + playerCallback.length, end, ''),
    );
  }

  final String platform;
  final _bodies = <String, String>{};
  late final Set<String> mainWindow;
  late final Set<String> playerWindow;

  /// Names in [code] and in everything it refers to.
  Set<String> _names(String code) {
    final found = <String>{};
    final seen = <String>{};
    final pending = [code];
    while (pending.isNotEmpty) {
      final body = pending.removeLast();
      found.addAll(
        RegExp(r'"([\w/]+)"').allMatches(body).map((m) => m.group(1)!),
      );
      for (final word in RegExp(r'\w+').allMatches(body)) {
        final name = word.group(0)!;
        if (_bodies.containsKey(name) && seen.add(name)) {
          pending.add(_bodies[name]!);
        }
      }
    }
    return found;
  }

  static int _closingBrace(String text, int open) {
    var depth = 0;
    for (var i = open; i < text.length; i++) {
      if (text[i] == '{') depth++;
      if (text[i] == '}' && --depth == 0) return i + 1;
    }
    throw StateError('Unbalanced braces');
  }
}
