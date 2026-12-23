const openSubtitlesApiKeySetting = 'openSubtitlesApiKey';
const openSubtitlesModeKey = 'openSubtitlesMode';

/// Existing custom API keys keep using OpenSubtitles directly; new
/// installations use the OpenPlayX platform proxy by default.
class OpenSubtitlesConfig {
  OpenSubtitlesConfig.fromSettings(String Function(String) read)
    : apiKey = read(openSubtitlesApiKeySetting).trim(),
      usePlatform = switch (read(openSubtitlesModeKey)) {
        'cloud' => true,
        'local' => false,
        _ => read(openSubtitlesApiKeySetting).trim().isEmpty,
      };

  final String apiKey;
  final bool usePlatform;
  bool get configured => usePlatform || apiKey.isNotEmpty;
}
