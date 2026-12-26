import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/models/media_genres.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';

void main() {
  test('a genre has one key in every language', () {
    for (final name in ['科幻', ' Science Fiction ', 'sci-fi', 'Фантастика']) {
      expect(MediaGenres.keyOf(name), 'science fiction');
    }
    expect(MediaGenres.namesOf('science fiction'), contains('科幻'));
  });

  test('no name belongs to two genres', () {
    for (final key in MediaGenres.keys) {
      for (final name in MediaGenres.namesOf(key)) {
        expect(MediaGenres.keyOf(name), key, reason: name);
      }
    }
  });

  test('labels follow the interface language', () {
    String label(String locale) => MediaGenres.label('science fiction', locale);
    expect(label('zh_Hans'), '科幻');
    expect(label('zh'), '科幻');
    expect(label('en'), 'Science Fiction');
    for (final locale in AppLocalizations.supportedLocales) {
      final name = locale.toString();
      if (!name.startsWith('en')) {
        expect(MediaGenres.label('war', name), isNot('War'), reason: name);
      }
    }
  });

  test('unlisted genres keep their own name', () {
    final key = MediaGenres.keyOf('Film-Noir');
    expect(MediaGenres.namesOf(key), {'film-noir'});
    expect(MediaGenres.label(key, 'zh', fallback: 'Film-Noir'), 'Film-Noir');
  });
}
