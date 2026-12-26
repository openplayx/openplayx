/// Age ratings of different countries (`PG-13`, `TV-MA`, `+13`, `FSK 16`) on
/// one scale: the age from which a title is considered suitable.
abstract final class MediaAgeRating {
  /// Lowest age of each group, youngest first; 0 is for all ages.
  static const groups = [0, 6, 12, 16, 18];

  /// US film rating of each of [groups], the names most people know.
  static const usRatings = {0: 'G', 6: 'PG', 12: 'PG-13', 16: 'R', 18: 'NC-17'};

  /// Ratings that do not state the age they mean, or state another one:
  /// NC-17 admits nobody aged 17, and R asks for a parent below 17.
  static const _ages = <String, int>{
    'G': 0, 'TV-G': 0, 'TV-Y': 0, 'U': 0, 'E': 0, 'L': 0, 'T': 0, 'TP': 0, //
    'AL': 0, 'ALL': 0, 'APTA': 0, 'I': 0,
    'PG': 6, 'TV-PG': 6, 'TV-Y7-FV': 6, 'IIA': 6,
    'M': 15, 'UA': 12, 'IIB': 12,
    'R': 17, 'TV-MA': 17,
    'NC-17': 18, 'X': 18, 'XXX': 18, 'III': 18,
  };

  static final _region = RegExp(r'^[A-Za-z]{2,3}[/:]\s*');
  static final _rated = RegExp(r'^Rated\s+', caseSensitive: false);
  static final _number = RegExp(r'\d+');

  /// [raw] as media servers and NFO files write it (`Rated PG-13`, `de/16`,
  /// `US:R`) without the words around it; null when nothing usable is left.
  static String? clean(Object? raw) {
    if (raw is! String) return null;
    final value = raw
        .trim()
        .replaceFirst(_region, '')
        .replaceFirst(_rated, '')
        .trim();
    return value.isEmpty || value.length > 12 ? null : value;
  }

  /// The group of [rating], one of [groups]; null when it is unrated (`NR`)
  /// or not known to mean an age.
  static int? groupOf(String rating) {
    final value = clean(rating)?.toUpperCase();
    if (value == null) return null;
    final age = _ages[value] ?? int.tryParse(_number.stringMatch(value) ?? '');
    if (age == null || age > 21) return null;
    return groups.lastWhere((group) => group <= age);
  }
}
