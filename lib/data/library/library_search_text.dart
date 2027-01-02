import 'dart:math' as math;

import 'search_cjk_data.dart';

/// Precomputed searchable representations of a media title, stored in
/// `library_search_terms` and indexed by FTS5 trigram (`library_search_v2`).
class SearchIndexEntry {
  const SearchIndexEntry({
    required this.normTitle,
    required this.pinyinFull,
    required this.pinyinInitials,
  });

  final String normTitle;
  final String pinyinFull;
  final String pinyinInitials;
}

/// Structured representation of a user search query after extracting optional
/// year / season-episode hints and normalizing text.
class ParsedSearchQuery {
  const ParsedSearchQuery({
    required this.raw,
    required this.norm,
    required this.compact,
    required this.tokens,
    required this.ftsTokens,
    this.year,
    this.season,
    this.episode,
  });

  final String raw;
  final String norm;
  final String compact;
  final List<String> tokens;

  /// Tokens of length >= 3 suitable for FTS5 trigram narrowing.
  final List<String> ftsTokens;

  /// Optional 4-digit year extracted when additional title terms exist.
  final int? year;
  final int? season;
  final int? episode;

  bool get isEmpty => norm.isEmpty && year == null;

  /// Whether this query can benefit from the fuzzy fallback pass (mixed pinyin
  /// like `xingjicy`, or English typos like `interstelar`) when strict FTS5
  /// narrowing returns zero matches.
  bool get supportsFuzzyFallback {
    if (tokens.isEmpty) return false;
    return tokens.any(LibrarySearchText.isAsciiLetters);
  }

  /// FTS5 `MATCH` expression combining all trigram-eligible tokens with `AND`.
  String? get ftsMatchExpression {
    if (ftsTokens.isEmpty) return null;
    return ftsTokens
        .map((t) => '"${t.replaceAll('"', '""')}"')
        .join(' ');
  }

  static ParsedSearchQuery parse(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return const ParsedSearchQuery(
        raw: '',
        norm: '',
        compact: '',
        tokens: [],
        ftsTokens: [],
      );
    }

    var working = LibrarySearchText.normalize(trimmed);
    int? year;
    int? season;
    int? episode;

    // Extract S01E02 / S1E2 style season+episode markers if other terms exist.
    final seMatch = _seasonEpisodePattern.firstMatch(working);
    if (seMatch != null) {
      final candidate = _collapseSpaces(
        working.replaceRange(seMatch.start, seMatch.end, ' '),
      );
      if (candidate.isNotEmpty) {
        season = int.tryParse(seMatch.group(1)!);
        episode = int.tryParse(seMatch.group(2)!);
        working = candidate;
      }
    } else {
      // Extract Chinese season/episode markers like "第一季第二集", "第2季", "第10集".
      final zhSeason = _zhSeasonPattern.firstMatch(working);
      if (zhSeason != null) {
        final candidate = _collapseSpaces(
          working.replaceRange(zhSeason.start, zhSeason.end, ' '),
        );
        if (candidate.isNotEmpty) {
          season = _parseChineseOrArabicNumber(zhSeason.group(1)!);
          working = candidate;
        }
      }
      final zhEp = _zhEpisodePattern.firstMatch(working);
      if (zhEp != null) {
        final candidate = _collapseSpaces(
          working.replaceRange(zhEp.start, zhEp.end, ' '),
        );
        if (candidate.isNotEmpty) {
          episode = _parseChineseOrArabicNumber(zhEp.group(1)!);
          working = candidate;
        }
      }
    }

    // Extract standalone 4-digit year (1900..2099) only if other terms remain.
    final yearMatch = _yearPattern.firstMatch(working);
    if (yearMatch != null) {
      final candidate = _collapseSpaces(
        working.replaceRange(yearMatch.start, yearMatch.end, ' '),
      );
      if (candidate.isNotEmpty) {
        year = int.tryParse(yearMatch.group(1)!);
        working = candidate;
      }
    }

    final norm = working;
    final tokens = norm.isEmpty ? const <String>[] : norm.split(' ');
    final compact = tokens.join();
    final ftsTokens = <String>[
      for (final token in tokens)
        if (token.runes.length >= 3) token,
    ];

    return ParsedSearchQuery(
      raw: trimmed,
      norm: norm,
      compact: compact,
      tokens: tokens,
      ftsTokens: ftsTokens,
      year: year,
      season: season,
      episode: episode,
    );
  }

  static final _seasonEpisodePattern = RegExp(
    r'(?:^|\s)s(\d{1,2})\s*e(\d{1,3})(?=\s|$)',
  );
  static final _zhSeasonPattern = RegExp(r'第([0-9一二三四五六七八九十两百]+)季');
  static final _zhEpisodePattern = RegExp(r'第([0-9一二三四五六七八九十两百]+)[集话回]');
  static final _yearPattern = RegExp(r'(?:^|\s)((?:19|20)\d{2})(?=\s|$)');

  static String _collapseSpaces(String s) =>
      s.trim().replaceAll(RegExp(r'\s+'), ' ');

  static int? _parseChineseOrArabicNumber(String s) {
    final arabic = int.tryParse(s);
    if (arabic != null) return arabic;
    const digits = {
      '零': 0,
      '一': 1,
      '二': 2,
      '两': 2,
      '三': 3,
      '四': 4,
      '五': 5,
      '六': 6,
      '七': 7,
      '八': 8,
      '九': 9,
    };
    if (s == '十') return 10;
    var total = 0;
    var current = 0;
    for (final rune in s.runes) {
      final ch = String.fromCharCode(rune);
      if (digits.containsKey(ch)) {
        current = digits[ch]!;
      } else if (ch == '十') {
        total += (current == 0 ? 1 : current) * 10;
        current = 0;
      } else if (ch == '百') {
        total += (current == 0 ? 1 : current) * 100;
        current = 0;
      } else {
        return null;
      }
    }
    return total + current;
  }
}

/// Text normalization, Traditional-to-Simplified conversion, Pinyin indexing
/// (with polyphone and mixed full/initial support), and typo-tolerant matching
/// for media library search.
abstract final class LibrarySearchText {
  /// Between the titles of one media item in an indexed `norm_title`.
  static const titleSeparator = '\n';

  static Map<int, int>? _t2sMap;
  static Map<int, List<int>>? _polyphoneMap;

  static Map<int, int> _ensureT2sMap() {
    var map = _t2sMap;
    if (map != null) return map;
    map = <int, int>{};
    final len = kTradChars.length;
    for (var i = 0; i < len; i++) {
      map[kTradChars.codeUnitAt(i)] = kSimpChars.codeUnitAt(i);
    }
    _t2sMap = map;
    return map;
  }

  static Map<int, List<int>> _ensurePolyphoneMap() {
    var map = _polyphoneMap;
    if (map != null) return map;
    map = <int, List<int>>{};
    final s = kCjkPolyphonePinyin;
    var i = 0;
    while (i < s.length) {
      final cp = s.codeUnitAt(i++);
      final count = s.codeUnitAt(i++) - kPinyinCodeUnitOffset;
      final alts = <int>[];
      for (var j = 0; j < count && i < s.length; j++) {
        alts.add(s.codeUnitAt(i++) - kPinyinCodeUnitOffset);
      }
      map[cp] = alts;
    }
    _polyphoneMap = map;
    return map;
  }

  static bool isCjkCodePoint(int cp) =>
      cp >= kCjkPinyinStart && cp <= kCjkPinyinEnd;

  static bool isAsciiLetters(String s) {
    if (s.isEmpty) return false;
    for (var i = 0; i < s.length; i++) {
      final c = s.codeUnitAt(i);
      if (c < 0x61 || c > 0x7A) return false;
    }
    return true;
  }

  /// Returns all toneless pinyin readings for [codePoint] (primary first).
  /// Empty if [codePoint] is outside the CJK base block or has no reading.
  static List<String> pinyinReadings(int codePoint) {
    if (codePoint < kCjkPinyinStart || codePoint > kCjkPinyinEnd) {
      return const [];
    }
    final primaryId =
        kCjkPrimaryPinyin.codeUnitAt(codePoint - kCjkPinyinStart) -
        kPinyinCodeUnitOffset;
    if (primaryId <= 0 || primaryId >= kPinyinSyllables.length) {
      return const [];
    }
    final primary = kPinyinSyllables[primaryId];
    final alts = _ensurePolyphoneMap()[codePoint];
    if (alts == null || alts.isEmpty) return [primary];
    return [
      primary,
      for (final id in alts)
        if (id > 0 && id < kPinyinSyllables.length) kPinyinSyllables[id],
    ];
  }

  /// Normalizes [input] for search:
  /// - Fullwidth ASCII/space -> halfwidth
  /// - Unicode lowercase
  /// - Latin diacritics folded (e.g. `É` -> `e`, `ü` -> `u`, `ñ` -> `n`)
  /// - Traditional Chinese -> Simplified Chinese (OpenCC TSCharacters)
  /// - Punctuation/symbols -> space, collapsed & trimmed
  static String normalize(String input) {
    if (input.isEmpty) return '';
    final lowered = input.toLowerCase();
    final t2s = _ensureT2sMap();
    final out = StringBuffer();
    var lastWasSpace = true;

    void writeSpace() {
      if (!lastWasSpace) {
        out.writeCharCode(0x20);
        lastWasSpace = true;
      }
    }

    for (final rune in lowered.runes) {
      // Skip combining diacritical marks (NFD accents).
      if (rune >= 0x0300 && rune <= 0x036F) continue;

      var cp = rune;
      // Fullwidth space & ASCII variants.
      if (cp == 0x3000) {
        writeSpace();
        continue;
      }
      if (cp >= 0xFF01 && cp <= 0xFF5E) {
        cp -= 0xFEE0;
        // Re-lowercase in case fullwidth uppercase wasn't lowered.
        if (cp >= 0x41 && cp <= 0x5A) cp += 0x20;
      }

      // Traditional -> Simplified Chinese.
      final simp = t2s[cp];
      if (simp != null) cp = simp;

      // ASCII alphanumeric.
      if ((cp >= 0x30 && cp <= 0x39) || (cp >= 0x61 && cp <= 0x7A)) {
        out.writeCharCode(cp);
        lastWasSpace = false;
        continue;
      }

      // ASCII whitespace or punctuation -> space.
      if (cp <= 0x7F) {
        writeSpace();
        continue;
      }

      // Common Latin diacritics / ligatures folding.
      final folded = _latinFold[cp];
      if (folded != null) {
        out.write(folded);
        lastWasSpace = false;
        continue;
      }

      // CJK punctuation & common separators -> space.
      if (_isPunctuationOrSeparator(cp)) {
        writeSpace();
        continue;
      }

      out.writeCharCode(cp);
      lastWasSpace = false;
    }

    final result = out.toString();
    return lastWasSpace && result.isNotEmpty
        ? result.substring(0, result.length - 1)
        : result;
  }

  /// Builds the precomputed index fields for [title].
  static SearchIndexEntry buildIndex(String title) {
    final norm = normalize(title);
    if (norm.isEmpty) {
      return const SearchIndexEntry(
        normTitle: '',
        pinyinFull: '',
        pinyinInitials: '',
      );
    }

    // Collect per-token pinyin variants.
    final fullVariants = <String>{};
    final initialVariants = <String>{};
    var hasCjk = false;

    final primaryFull = StringBuffer();
    final primaryInitials = StringBuffer();
    final cjkSlots = <(int charPos, List<String> readings)>[];
    final normRunes = norm.runes.toList();

    for (var i = 0; i < normRunes.length; i++) {
      final cp = normRunes[i];
      if (cp == 0x20) {
        primaryFull.writeCharCode(0x20);
        primaryInitials.writeCharCode(0x20);
        continue;
      }
      if (isCjkCodePoint(cp)) {
        final readings = pinyinReadings(cp);
        if (readings.isNotEmpty) {
          hasCjk = true;
          primaryFull.write(readings.first);
          primaryInitials.write(readings.first[0]);
          if (readings.length > 1) {
            cjkSlots.add((i, readings));
          }
          continue;
        }
      }
      primaryFull.writeCharCode(cp);
      // For non-CJK tokens, keep word-start letters/digits in initials so
      // mixed titles like "复仇者联盟4" -> "fczlm4" still match.
      if (i == 0 || normRunes[i - 1] == 0x20 || isCjkCodePoint(normRunes[i - 1])) {
        primaryInitials.writeCharCode(cp);
      } else if (cp >= 0x30 && cp <= 0x39) {
        primaryInitials.writeCharCode(cp);
      }
    }

    if (!hasCjk) {
      // No CJK characters: still store word initials for multi-word English
      // titles (e.g. "The Dark Knight" -> "tdk"), and leave pinyinFull empty
      // because normTitle already holds the normalized Latin text.
      final initials = primaryInitials.toString().replaceAll(' ', '');
      return SearchIndexEntry(
        normTitle: norm,
        pinyinFull: '',
        pinyinInitials: initials.length >= 2 ? initials : '',
      );
    }

    final baseFull = primaryFull.toString();
    final baseFullCompact = baseFull.replaceAll(' ', '');
    final baseInitCompact = primaryInitials.toString().replaceAll(' ', '');
    fullVariants.add(baseFullCompact);
    if (baseFull != baseFullCompact) fullVariants.add(baseFull);
    initialVariants.add(baseInitCompact);

    // Generate polyphone variants bounded to prevent combinatorial explosion.
    // Strategy: substitute each polyphonic character's alternate readings
    // individually (and pairwise for the first 2 polyphones when small).
    if (cjkSlots.isNotEmpty) {
      const maxVariants = 8;
      // Single-slot substitutions cover nearly all real-world polyphone titles
      // (e.g. 重庆森林 -> chongqingsenlin / cqsl, 长安三万里 -> changansanwanli).
      for (final (slotPos, readings) in cjkSlots) {
        for (var rIdx = 1; rIdx < readings.length; rIdx++) {
          if (fullVariants.length >= maxVariants &&
              initialVariants.length >= maxVariants) {
            break;
          }
          final altFull = StringBuffer();
          final altInit = StringBuffer();
          for (var i = 0; i < normRunes.length; i++) {
            final cp = normRunes[i];
            if (cp == 0x20) continue;
            if (i == slotPos) {
              final r = readings[rIdx];
              altFull.write(r);
              altInit.write(r[0]);
            } else if (isCjkCodePoint(cp)) {
              final rs = pinyinReadings(cp);
              if (rs.isNotEmpty) {
                altFull.write(rs.first);
                altInit.write(rs.first[0]);
              } else {
                altFull.writeCharCode(cp);
                altInit.writeCharCode(cp);
              }
            } else {
              altFull.writeCharCode(cp);
              if (i == 0 ||
                  normRunes[i - 1] == 0x20 ||
                  isCjkCodePoint(normRunes[i - 1]) ||
                  (cp >= 0x30 && cp <= 0x39)) {
                altInit.writeCharCode(cp);
              }
            }
          }
          if (fullVariants.length < maxVariants) {
            fullVariants.add(altFull.toString());
          }
          if (initialVariants.length < maxVariants) {
            initialVariants.add(altInit.toString());
          }
        }
      }
    }

    return SearchIndexEntry(
      normTitle: norm,
      pinyinFull: fullVariants.join(' '),
      pinyinInitials: initialVariants.join(' '),
    );
  }

  /// Evaluates whether a media item matches [query].
  ///
  /// When [allowFuzzy] is `false`, matches direct normalized text, T2S,
  /// diacritic-folded text, full pinyin, and pinyin initials (fast path).
  /// When [allowFuzzy] is `true`, also enables mixed pinyin/initial matching
  /// (e.g. `xingjicy` -> `星际穿越`) and English typo tolerance (edit distance
  /// 1-2 for Latin words of length >= 4).
  ///
  /// [normTitle] may hold several titles, see [titleSeparator]. Each word of
  /// the query may match in any of them, but not across two of them.
  static bool matches({
    required String rawTitle,
    required String normTitle,
    required String pinyinFull,
    required String pinyinInitials,
    required int? mediaYear,
    required ParsedSearchQuery query,
    bool allowFuzzy = false,
  }) {
    if (query.isEmpty) return true;

    // Year check when query extracted a year alongside title terms.
    if (query.year != null) {
      final yearStr = query.year.toString();
      final yearMatches =
          mediaYear == query.year || normTitle.contains(yearStr);
      if (!yearMatches) return false;
      if (query.norm.isEmpty) return true;
    }

    // Fast path: whole-query direct match on normalized title.
    if (normTitle.contains(query.norm)) return true;
    final compactTitle = normTitle.replaceAll(' ', '');
    if (query.compact.isNotEmpty && compactTitle.contains(query.compact)) {
      return true;
    }

    // Fast path: whole-query pinyin full / initials match.
    if (query.compact.isNotEmpty) {
      if (pinyinFull.isNotEmpty && pinyinFull.contains(query.compact)) {
        return true;
      }
      if (pinyinInitials.isNotEmpty &&
          pinyinInitials.contains(query.compact)) {
        return true;
      }
    }

    final titles = normTitle.split(titleSeparator);
    bool matchesToken(String token) => titles.any(
      (title) => _matchSingleToken(
        token: token,
        normTitle: title,
        compactTitle: title.replaceAll(' ', ''),
        titleWords: title.split(' '),
        pinyinFull: pinyinFull,
        pinyinInitials: pinyinInitials,
        allowFuzzy: allowFuzzy,
      ),
    );

    // Multi-token AND match: every token must match independently.
    if (query.tokens.length > 1) return query.tokens.every(matchesToken);

    // Single-token fuzzy / mixed pinyin matching.
    if (query.tokens.length == 1) {
      final token = query.tokens.first;
      // Allow mixed pinyin even on short tokens (< 3) or in fuzzy fallback.
      if (allowFuzzy || token.length < 3) return matchesToken(token);
    }

    return false;
  }

  static bool _matchSingleToken({
    required String token,
    required String normTitle,
    required String compactTitle,
    required List<String> titleWords,
    required String pinyinFull,
    required String pinyinInitials,
    required bool allowFuzzy,
  }) {
    if (normTitle.contains(token) || compactTitle.contains(token)) return true;
    if (pinyinFull.isNotEmpty && pinyinFull.contains(token)) return true;
    if (pinyinInitials.isNotEmpty && pinyinInitials.contains(token)) {
      return true;
    }

    if (isAsciiLetters(token)) {
      // Mixed pinyin + initials matching (e.g. "xingjicy", "xjchuanyue").
      if (pinyinFull.isNotEmpty && _matchesMixedPinyin(normTitle, token)) {
        return true;
      }
      // English typo tolerance for longer Latin words.
      if (allowFuzzy && token.length >= 4) {
        final maxDist = token.length >= 8 ? 2 : 1;
        for (final word in titleWords) {
          if (word.length < 3 || !isAsciiLetters(word)) continue;
          if ((word.length - token.length).abs() > maxDist) continue;
          if (damerauLevenshtein(token, word, maxDistance: maxDist) <=
              maxDist) {
            return true;
          }
        }
        // Also check concatenated Latin words (e.g. "starwras" -> "starwars").
        if (titleWords.length > 1 && isAsciiLetters(compactTitle)) {
          if ((compactTitle.length - token.length).abs() <= maxDist &&
              damerauLevenshtein(token, compactTitle, maxDistance: maxDist) <=
                  maxDist) {
            return true;
          }
        }
      }
    }

    return false;
  }

  /// Checks whether pure ASCII [query] matches a contiguous sequence of CJK
  /// characters in [normTitle] using any combination of full syllables,
  /// initials, and (on the final matched character) syllable prefixes,
  /// respecting polyphones.
  static bool _matchesMixedPinyin(String normTitle, String query) {
    final cjkReadings = <List<String>>[];
    for (final cp in normTitle.runes) {
      if (isCjkCodePoint(cp)) {
        final rs = pinyinReadings(cp);
        if (rs.isNotEmpty) {
          cjkReadings.add(rs);
        }
      }
    }
    if (cjkReadings.isEmpty) return false;

    final qLen = query.length;
    for (var start = 0; start < cjkReadings.length; start++) {
      // Quick check: first character of query must match some reading's first char.
      var startsHere = false;
      for (final r in cjkReadings[start]) {
        if (r.codeUnitAt(0) == query.codeUnitAt(0)) {
          startsHere = true;
          break;
        }
      }
      if (!startsHere) continue;

      final memo = List<int>.filled((cjkReadings.length - start) * (qLen + 1), 0);
      bool dfs(int charIdx, int qIdx) {
        if (qIdx == qLen) return true;
        if (charIdx == cjkReadings.length) return false;
        final key = (charIdx - start) * (qLen + 1) + qIdx;
        if (memo[key] != 0) return memo[key] == 1;

        final remaining = qLen - qIdx;
        for (final reading in cjkReadings[charIdx]) {
          if (reading.codeUnitAt(0) != query.codeUnitAt(qIdx)) continue;
          // Option 1: match full syllable.
          if (remaining >= reading.length &&
              query.startsWith(reading, qIdx)) {
            if (dfs(charIdx + 1, qIdx + reading.length)) {
              memo[key] = 1;
              return true;
            }
          }
          // Option 2: match initial only (1 char).
          if (dfs(charIdx + 1, qIdx + 1)) {
            memo[key] = 1;
            return true;
          }
          // Option 3: match prefix of syllable if it consumes the rest of query.
          if (remaining < reading.length &&
              reading.startsWith(query.substring(qIdx))) {
            memo[key] = 1;
            return true;
          }
        }
        memo[key] = -1;
        return false;
      }

      if (dfs(start, 0)) return true;
    }
    return false;
  }

  /// Optimal string alignment (restricted Damerau-Levenshtein) distance with
  /// early exit when the distance exceeds [maxDistance].
  static int damerauLevenshtein(String a, String b, {int maxDistance = 2}) {
    final m = a.length;
    final n = b.length;
    if ((m - n).abs() > maxDistance) return maxDistance + 1;
    if (a == b) return 0;

    var prevPrev = List<int>.filled(n + 1, 0);
    var prev = List<int>.generate(n + 1, (j) => j);
    var curr = List<int>.filled(n + 1, 0);

    for (var i = 1; i <= m; i++) {
      curr[0] = i;
      var rowMin = i;
      final aChar = a.codeUnitAt(i - 1);
      for (var j = 1; j <= n; j++) {
        final bChar = b.codeUnitAt(j - 1);
        final cost = aChar == bChar ? 0 : 1;
        var val = math.min(
          math.min(prev[j] + 1, curr[j - 1] + 1),
          prev[j - 1] + cost,
        );
        if (i > 1 &&
            j > 1 &&
            aChar == b.codeUnitAt(j - 2) &&
            a.codeUnitAt(i - 2) == bChar) {
          val = math.min(val, prevPrev[j - 2] + 1);
        }
        curr[j] = val;
        if (val < rowMin) rowMin = val;
      }
      if (rowMin > maxDistance) return maxDistance + 1;
      final tmp = prevPrev;
      prevPrev = prev;
      prev = curr;
      curr = tmp;
    }
    return prev[n];
  }

  static bool _isPunctuationOrSeparator(int cp) {
    // General punctuation, CJK symbols & punctuation, halfwidth/fullwidth forms.
    if (cp >= 0x2000 && cp <= 0x206F) return true;
    if (cp >= 0x3000 && cp <= 0x303F) return true;
    if (cp >= 0xFE30 && cp <= 0xFE6F) return true;
    if (cp >= 0xFF00 && cp <= 0xFF0F) return true;
    if (cp >= 0xFF1A && cp <= 0xFF20) return true;
    if (cp >= 0xFF3B && cp <= 0xFF40) return true;
    if (cp >= 0xFF5B && cp <= 0xFF65) return true;
    // Middle dot, multiplication sign, division sign, etc.
    if (cp == 0x00A0 ||
        cp == 0x00B7 ||
        cp == 0x00D7 ||
        cp == 0x00F7 ||
        cp == 0x2022) {
      return true;
    }
    return false;
  }

  /// Lowercase Latin diacritic and ligature folding table.
  static const Map<int, String> _latinFold = {
    0x00DF: 'ss', // ß
    0x00E0: 'a', // à
    0x00E1: 'a', // á
    0x00E2: 'a', // â
    0x00E3: 'a', // ã
    0x00E4: 'a', // ä
    0x00E5: 'a', // å
    0x00E6: 'ae', // æ
    0x00E7: 'c', // ç
    0x00E8: 'e', // è
    0x00E9: 'e', // é
    0x00EA: 'e', // ê
    0x00EB: 'e', // ë
    0x00EC: 'i', // ì
    0x00ED: 'i', // í
    0x00EE: 'i', // î
    0x00EF: 'i', // ï
    0x00F0: 'd', // ð
    0x00F1: 'n', // ñ
    0x00F2: 'o', // ò
    0x00F3: 'o', // ó
    0x00F4: 'o', // ô
    0x00F5: 'o', // õ
    0x00F6: 'o', // ö
    0x00F8: 'o', // ø
    0x00F9: 'u', // ù
    0x00FA: 'u', // ú
    0x00FB: 'u', // û
    0x00FC: 'u', // ü
    0x00FD: 'y', // ý
    0x00FE: 'th', // þ
    0x00FF: 'y', // ÿ
    0x0101: 'a', // ā
    0x0103: 'a', // ă
    0x0105: 'a', // ą
    0x0107: 'c', // ć
    0x0109: 'c', // ĉ
    0x010B: 'c', // ċ
    0x010D: 'c', // č
    0x010F: 'd', // ď
    0x0111: 'd', // đ
    0x0113: 'e', // ē
    0x0115: 'e', // ĕ
    0x0117: 'e', // ė
    0x0119: 'e', // ę
    0x011B: 'e', // ě
    0x011D: 'g', // ĝ
    0x011F: 'g', // ğ
    0x0121: 'g', // ġ
    0x0123: 'g', // ģ
    0x0125: 'h', // ĥ
    0x0127: 'h', // ħ
    0x0129: 'i', // ĩ
    0x012B: 'i', // ī
    0x012D: 'i', // ĭ
    0x012F: 'i', // į
    0x0131: 'i', // ı
    0x0135: 'j', // ĵ
    0x0137: 'k', // ķ
    0x013A: 'l', // ĺ
    0x013C: 'l', // ļ
    0x013E: 'l', // ľ
    0x0142: 'l', // ł
    0x0144: 'n', // ń
    0x0146: 'n', // ņ
    0x0148: 'n', // ň
    0x014D: 'o', // ō
    0x014F: 'o', // ŏ
    0x0151: 'o', // ő
    0x0153: 'oe', // œ
    0x0155: 'r', // ŕ
    0x0157: 'r', // ŗ
    0x0159: 'r', // ř
    0x015B: 's', // ś
    0x015D: 's', // ŝ
    0x015F: 's', // ş
    0x0161: 's', // š
    0x0163: 't', // ţ
    0x0165: 't', // ť
    0x0167: 't', // ŧ
    0x0169: 'u', // ũ
    0x016B: 'u', // ū
    0x016D: 'u', // ŭ
    0x016F: 'u', // ů
    0x0171: 'u', // ű
    0x0173: 'u', // ų
    0x0175: 'w', // ŵ
    0x0177: 'y', // ŷ
    0x017A: 'z', // ź
    0x017C: 'z', // ż
    0x017E: 'z', // ž
  };
}
