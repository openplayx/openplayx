import 'dart:math';

/// Which library items the home hero features. Shared by phone, desktop and
/// TV: a random choice among scraped movies and series that have backdrop
/// art, stable for one run of the app (refreshing the home or rescanning does
/// not reshuffle what the viewer is looking at) and different on the next
/// launch.
abstract final class HomeHeroPicker {
  /// Items in the carousel.
  static const count = 5;

  /// Random library positions sampled per content type, so the hero is drawn
  /// from the whole library and not only from the newest page.
  static const samples = 8;

  /// One seed per process.
  static final int sessionSeed = Random().nextInt(1 << 31);

  /// Offsets into a list of [total] items to sample for one content type.
  static List<int> offsets(int total, {required String kind, int? seed}) {
    if (total <= 0) return const [];
    final random = Random((seed ?? sessionSeed) ^ kind.hashCode);
    final picked = <int>{};
    final wanted = min(samples, total);
    while (picked.length < wanted) {
      picked.add(random.nextInt(total));
    }
    return picked.toList()..sort();
  }

  /// Orders [ids] by a session-stable shuffle and keeps [count] of them,
  /// alternating between the groups (movies and series) when both exist.
  static List<String> pick(List<List<String>> groups, {int? seed}) {
    final s = seed ?? sessionSeed;
    int rank(String id) => Object.hash(s, id) & 0x7fffffff;
    final ordered = [
      for (final group in groups)
        ([
          ...{...group},
        ]..sort((a, b) => rank(a).compareTo(rank(b)))),
    ];
    final out = <String>[];
    for (var i = 0; out.length < count; i++) {
      var added = false;
      for (final group in ordered) {
        if (i < group.length && out.length < count) {
          if (!out.contains(group[i])) out.add(group[i]);
          added = true;
        }
      }
      if (!added) break;
    }
    return out;
  }
}
