import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/models/media_score.dart';

void main() {
  test('only the TMDB score is used', () {
    const imdb = {'value': 9.3, 'max': 10};
    expect(
      MediaScore.of({
        'imdb': imdb,
        'tmdb': {'value': 8.71, 'max': 10},
      }),
      8.7,
    );
    expect(
      MediaScore.of({
        'themoviedb': {'value': 80, 'max': 100},
      }),
      8.0,
    );
    expect(MediaScore.of({'imdb': imdb}), isNull);
  });

  test('unusable ratings have no score', () {
    for (final value in [
      null,
      'invalid',
      <String, Object>{},
      {'tmdb': 'x'},
      {
        'tmdb': {'value': 0},
      },
      {
        'tmdb': {'value': 5, 'max': 0},
      },
    ]) {
      expect(MediaScore.of(value), isNull);
    }
  });

  test('scores are grouped as shown', () {
    expect([10.0, 9.0, 8.9, 6.0, 5.9].map(MediaScore.groupOf), [9, 9, 8, 6, 0]);
  });
}
