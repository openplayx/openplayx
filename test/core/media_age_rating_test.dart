import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/models/media_age_rating.dart';

void main() {
  test('ratings of different countries share one scale', () {
    const groups = {
      0: ['G', 'TV-Y', 'U', 'FSK 0'],
      6: ['PG', 'TV-Y7', 'TV-PG', '7+'],
      12: ['PG-13', 'TV-14', '+13', '12A', 'M', 'MA15+', 'M/12'],
      16: ['R', 'TV-MA', '16', '16+', 'us:R', 'Rated R'],
      18: ['NC-17', '18', 'R18+', 'de/18'],
    };
    for (final MapEntry(:key, :value) in groups.entries) {
      for (final rating in value) {
        expect(MediaAgeRating.groupOf(rating), key, reason: rating);
      }
    }
  });

  test('unrated and unknown ratings have no group', () {
    for (final rating in ['NR', 'Not Rated', 'Unrated', '', 'Btl', '1994']) {
      expect(MediaAgeRating.groupOf(rating), isNull, reason: rating);
    }
  });

  test('clean drops the words around a rating', () {
    expect(MediaAgeRating.clean('Rated PG-13'), 'PG-13');
    expect(MediaAgeRating.clean('de/16'), '16');
    expect(MediaAgeRating.clean('Rated R for strong violence'), isNull);
    expect(MediaAgeRating.clean(null), isNull);
  });

  test('every group is named by a US rating that belongs to it', () {
    expect(MediaAgeRating.usRatings.keys, MediaAgeRating.groups);
    MediaAgeRating.usRatings.forEach(
      (group, rating) => expect(MediaAgeRating.groupOf(rating), group),
    );
  });
}
