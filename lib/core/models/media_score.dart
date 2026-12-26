/// TMDB score of a title, as posters show it and the library is browsed by.
abstract final class MediaScore {
  /// Score out of 10 with one decimal from the projected
  /// `{source: {value, max}}` [ratings]; null when TMDB has none.
  static double? of(Object? ratings) {
    if (ratings is! Map) return null;
    // Kodi and tinyMediaManager write `themoviedb` in NFO files.
    for (final key in const ['tmdb', 'themoviedb']) {
      final rating = ratings[key];
      if (rating is! Map) continue;
      final value = rating['value'], max = rating['max'] ?? 10;
      if (value is! num || max is! num || value <= 0 || max <= 0) continue;
      final score = double.parse(
        (max == 10 ? value : value / max * 10).toStringAsFixed(1),
      );
      if (score > 0 && score <= 10) return score;
    }
    return null;
  }

  /// Lowest score of the group [score] is browsed by: 9, 8, 7, 6, or 0 for
  /// anything below.
  static int groupOf(double score) =>
      score >= 6 ? score.floor().clamp(6, 9) : 0;
}
