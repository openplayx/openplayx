import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/subtitles/online_subtitle_ranking.dart';
import 'package:openplayx/capabilities/subtitles/opensubtitles_service.dart';

OpenSubtitlesResult _sub(
  int id, {
  String release = '',
  String language = 'en',
  int downloads = 0,
  bool trusted = false,
  bool ai = false,
  String? title,
  String? parent,
  int? year,
  int? season,
  int? episode,
}) => OpenSubtitlesResult(
  subtitleId: '$id',
  fileId: id,
  fileName: '',
  release: release,
  language: language,
  downloadCount: downloads,
  fromTrusted: trusted,
  aiTranslated: ai,
  featureTitle: title,
  parentTitle: parent,
  featureYear: year,
  seasonNumber: season,
  episodeNumber: episode,
);

List<int> _ids(List<OpenSubtitlesResult> list) => [
  for (final item in list) item.fileId,
];

void main() {
  test('people before AI, then trusted, then downloads, then site order', () {
    final ranked = rankOnlineSubtitles([
      _sub(1, downloads: 9000, ai: true),
      _sub(2, downloads: 5),
      _sub(3, downloads: 5),
      _sub(4, downloads: 800),
      _sub(5, downloads: 10, trusted: true),
    ]);
    expect(_ids(ranked), [5, 4, 2, 3, 1]);
  });

  test('Chinese script follows the UI language', () {
    final list = [
      _sub(1, language: 'en', downloads: 9000),
      _sub(2, language: 'zh-TW', downloads: 500),
      _sub(3, language: 'zh-CN', downloads: 5),
    ];
    List<int> ranked(String locale) =>
        _ids(rankOnlineSubtitles(list, localeName: locale));
    expect(ranked('zh_Hans'), [3, 2, 1]);
    expect(ranked('zh'), [3, 2, 1]);
    expect(ranked('zh_Hant'), [2, 3, 1]);
    expect(ranked('en'), [1, 2, 3]);
    expect(ranked(''), [1, 2, 3]);
  });

  test('the release of the playing file comes before popular ones', () {
    final list = [
      _sub(1, release: 'Movie.1999.1080p.WEB-DL.H264-ABC', downloads: 9000),
      _sub(2, release: 'Movie.1999.Extended.BluRay.x264-HiDt', downloads: 800),
      _sub(3, release: 'Movie (1999)', downloads: 700),
      _sub(4, release: 'Movie.1999.720p.BRRip.x264-XYZ', downloads: 60),
      _sub(5, release: 'Movie.1999.720p.BluRay.x264-HiDt.cht', downloads: 5),
    ];
    expect(
      _ids(
        rankOnlineSubtitles(
          list,
          fileName: 'Movie.1999.1080p.Blu-ray-HiDt.mkv',
        ),
      ),
      [5, 4, 2, 3, 1],
    );
    expect(
      _ids(rankOnlineSubtitles(list, fileName: 'Movie.1999.1080p.WEB.h264.mkv'))
          .first,
      1,
    );
    // Nothing to compare in the name.
    expect(_ids(rankOnlineSubtitles(list, fileName: 'my-movie.mkv')), [
      1,
      2,
      3,
      4,
      5,
    ]);
  });

  test('a title search puts the searched title and year first', () {
    final list = [
      _sub(1, title: 'Clubbed', year: 2009, downloads: 9000),
      _sub(2, title: 'Zombie Fight Club', year: 2014, downloads: 8000),
      _sub(3, title: 'Fight Club', year: 2023, downloads: 7000),
      _sub(4, title: 'Fight Club', year: 1999, downloads: 5),
    ];
    expect(_ids(rankOnlineSubtitles(list, query: 'fight club 1999')).first, 4);
    expect(_ids(rankOnlineSubtitles(list, query: 'Fight Club')), [3, 4, 2, 1]);
    // A localized library title: the file name has the original one.
    const file = 'Fight.Club.1999.1080p.BluRay.mkv';
    expect(
      _ids(rankOnlineSubtitles(list, query: '搏击俱乐部', fileName: file)).first,
      4,
    );
    // Searching for another movie ignores the one playing.
    expect(
      _ids(
        rankOnlineSubtitles(
          list,
          query: 'Clubbed',
          fileName: file,
          queryIsPlaying: false,
        ),
      ).first,
      1,
    );
    // Found by ID: titles are not compared.
    expect(_ids(rankOnlineSubtitles(list)), [1, 2, 3, 4]);
  });

  test('a title search prefers the playing episode', () {
    final list = [
      _sub(
        1,
        title: 'Cat',
        parent: 'Breaking Bad',
        season: 1,
        episode: 2,
        downloads: 9000,
      ),
      _sub(2, title: 'El Camino: A Breaking Bad Movie', downloads: 8000),
      _sub(3, title: 'Pilot', parent: 'Breaking Bad', season: 1, episode: 1),
    ];
    expect(
      _ids(
        rankOnlineSubtitles(list, query: 'Breaking Bad', season: 1, episode: 1),
      ),
      [3, 2, 1],
    );
    expect(
      _ids(rankOnlineSubtitles(list, query: 'breaking bad s01e02')).first,
      1,
    );
  });

  test('numbers in a title are not its year', () {
    final list = [
      _sub(1, title: '1917', year: 1970, downloads: 9),
      _sub(2, title: '1917', year: 2019),
      _sub(3, title: 'Blade Runner 2049', year: 2017),
    ];
    expect(_ids(rankOnlineSubtitles(list, query: '1917 2019')).first, 2);
    expect(
      _ids(rankOnlineSubtitles(list, query: 'Blade Runner 2049')).first,
      3,
    );
  });
}
