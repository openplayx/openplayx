/// Known genres and their names in each metadata language.
///
/// Metadata keeps genre names in the language it was fetched in, so one
/// library can hold both `科幻` and `Science Fiction`. A genre is therefore
/// identified by a [keyOf] key; names not listed here are their own key.
abstract final class MediaGenres {
  /// Order of the names in [_names].
  static const _languages = [
    'en', 'zh_Hans', 'zh_Hant', 'es', 'fr', 'de', 'ja', 'pt', 'ru', 'hi', 'ar', //
  ];

  static const _names = <String, List<String>>{
    'action': ['Action', '动作', '動作', 'Acción', 'Action', 'Action', 'アクション', 'Ação', 'Боевик', 'एक्शन', 'حركة'],
    'adventure': ['Adventure', '冒险', '冒險', 'Aventura', 'Aventure', 'Abenteuer', 'アドベンチャー', 'Aventura', 'Приключения', 'रोमांच', 'مغامرة'],
    'action & adventure': ['Action & Adventure', '动作冒险', '動作冒險', 'Acción y aventura', 'Action et aventure', 'Action & Abenteuer', 'アクション＆アドベンチャー', 'Ação e aventura', 'Боевик и приключения', 'एक्शन और रोमांच', 'حركة ومغامرة'],
    'animation': ['Animation', '动画', '動畫', 'Animación', 'Animation', 'Animation', 'アニメーション', 'Animação', 'Мультфильм', 'एनिमेशन', 'رسوم متحركة'],
    'comedy': ['Comedy', '喜剧', '喜劇', 'Comedia', 'Comédie', 'Komödie', 'コメディ', 'Comédia', 'Комедия', 'कॉमेडी', 'كوميديا'],
    'crime': ['Crime', '犯罪', '犯罪', 'Crimen', 'Crime', 'Krimi', '犯罪', 'Crime', 'Криминал', 'अपराध', 'جريمة'],
    'documentary': ['Documentary', '纪录', '紀錄', 'Documental', 'Documentaire', 'Dokumentarfilm', 'ドキュメンタリー', 'Documentário', 'Документальный', 'वृत्तचित्र', 'وثائقي'],
    'drama': ['Drama', '剧情', '劇情', 'Drama', 'Drame', 'Drama', 'ドラマ', 'Drama', 'Драма', 'ड्रामा', 'دراما'],
    'family': ['Family', '家庭', '家庭', 'Familia', 'Familial', 'Familie', 'ファミリー', 'Família', 'Семейный', 'पारिवारिक', 'عائلي'],
    'fantasy': ['Fantasy', '奇幻', '奇幻', 'Fantasía', 'Fantastique', 'Fantasy', 'ファンタジー', 'Fantasia', 'Фэнтези', 'फंतासी', 'فانتازيا'],
    'history': ['History', '历史', '歷史', 'Historia', 'Histoire', 'Historie', '歴史', 'História', 'История', 'इतिहास', 'تاريخ'],
    'horror': ['Horror', '恐怖', '恐怖', 'Terror', 'Horreur', 'Horror', 'ホラー', 'Terror', 'Ужасы', 'डरावनी', 'رعب'],
    'kids': ['Kids', '儿童', '兒童', 'Infantil', 'Enfants', 'Kinder', 'キッズ', 'Infantil', 'Детский', 'बच्चों के लिए', 'أطفال'],
    'music': ['Music', '音乐', '音樂', 'Música', 'Musique', 'Musik', '音楽', 'Música', 'Музыка', 'संगीत', 'موسيقى'],
    'mystery': ['Mystery', '悬疑', '懸疑', 'Misterio', 'Mystère', 'Mystery', 'ミステリー', 'Mistério', 'Детектив', 'रहस्य', 'غموض'],
    'news': ['News', '新闻', '新聞', 'Noticias', 'Actualités', 'Nachrichten', 'ニュース', 'Notícias', 'Новости', 'समाचार', 'أخبار'],
    'reality': ['Reality', '真人秀', '實境', 'Telerrealidad', 'Téléréalité', 'Reality-TV', 'リアリティ', 'Reality show', 'Реалити-шоу', 'रियलिटी', 'واقع'],
    'romance': ['Romance', '爱情', '愛情', 'Romance', 'Romance', 'Liebesfilm', 'ロマンス', 'Romance', 'Мелодрама', 'रोमांस', 'رومنسية'],
    'science fiction': ['Science Fiction', '科幻', '科幻', 'Ciencia ficción', 'Science-Fiction', 'Science Fiction', 'SF', 'Ficção científica', 'Фантастика', 'विज्ञान कथा', 'خيال علمي'],
    'sci-fi & fantasy': ['Sci-Fi & Fantasy', '科幻奇幻', '科幻奇幻', 'Ciencia ficción y fantasía', 'Science-Fiction et fantastique', 'Sci-Fi & Fantasy', 'SF＆ファンタジー', 'Ficção científica e fantasia', 'НФ и фэнтези', 'विज्ञान कथा और फंतासी', 'خيال علمي وفانتازيا'],
    'soap': ['Soap', '肥皂剧', '肥皂劇', 'Telenovela', 'Feuilleton', 'Soap', 'ソープオペラ', 'Novela', 'Мыльная опера', 'धारावाहिक', 'مسلسل طويل'],
    'talk': ['Talk', '脱口秀', '脫口秀', 'Entrevistas', 'Talk-show', 'Talkshow', 'トーク', 'Talk show', 'Ток-шоу', 'टॉक शो', 'حواري'],
    'thriller': ['Thriller', '惊悚', '驚悚', 'Suspense', 'Thriller', 'Thriller', 'スリラー', 'Thriller', 'Триллер', 'थ्रिलर', 'إثارة'],
    'tv movie': ['TV Movie', '电视电影', '電視電影', 'Película de TV', 'Téléfilm', 'TV-Film', 'テレビ映画', 'Cinema TV', 'Телевизионный фильм', 'टीवी फिल्म', 'فيلم تلفازي'],
    'war': ['War', '战争', '戰爭', 'Bélica', 'Guerre', 'Kriegsfilm', '戦争', 'Guerra', 'Военный', 'युद्ध', 'حرب'],
    'war & politics': ['War & Politics', '战争政治', '戰爭政治', 'Guerra y política', 'Guerre et politique', 'Krieg & Politik', '戦争＆政治', 'Guerra e política', 'Война и политика', 'युद्ध और राजनीति', 'حرب وسياسة'],
    'western': ['Western', '西部', '西部', 'Western', 'Western', 'Western', '西部劇', 'Faroeste', 'Вестерн', 'वेस्टर्न', 'غربي'],
  };

  /// Other spellings used by metadata providers, media servers and NFO files.
  static const _aliases = <String, List<String>>{
    'documentary': ['纪录片', '紀錄片'],
    'history': ['履歴'],
    'mystery': ['謎'],
    'romance': ['Liebe', 'Romantik'],
    'science fiction': ['Sci-Fi', 'SciFi', 'Sci Fi', 'サイエンスフィクション'],
    'thriller': ['Suspenso'],
    'tv movie': ['Película de la televisión'],
    'war': ['Krieg'],
    'western': ['西洋'],
  };

  /// Lower-case name of each genre, in every language, to its key.
  static final _keys = {
    for (final names in [_names, _aliases])
      for (final MapEntry(:key, :value) in names.entries)
        for (final name in value) name.toLowerCase(): key,
  };

  static Iterable<String> get keys => _names.keys;

  static String keyOf(String name) {
    final lower = name.trim().toLowerCase();
    return _keys[lower] ?? lower;
  }

  /// Every lower-case name stored for the genre [key].
  static Set<String> namesOf(String key) => {
    key,
    for (final name in _names[key] ?? const <String>[]) name.toLowerCase(),
    for (final name in _aliases[key] ?? const <String>[]) name.toLowerCase(),
  };

  /// Name in [localeName] (as `AppLocalizations.localeName`), or [fallback],
  /// the name as stored, for a genre not listed here.
  static String label(String key, String localeName, {String? fallback}) {
    final names = _names[key];
    if (names == null) return fallback ?? key;
    var index = _languages.indexOf(localeName);
    if (index < 0) {
      final language = localeName.split('_').first;
      index = _languages.indexWhere((l) => l.split('_').first == language);
    }
    return names[index < 0 ? 0 : index];
  }
}
