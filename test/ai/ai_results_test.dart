import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/assistant/conversation/conversation_coordinator.dart';
import 'package:openplayx/presentation/assistant/state/ai_chat_part.dart';
import 'package:openplayx/presentation/assistant/state/ai_results.dart';

final _turn = ConversationTurn('t', const [], status: 'completed');

AiChatPart _call(
  String tool,
  Map<String, dynamic> data, {
  Map<String, dynamic> arguments = const {},
  AiToolPhase phase = AiToolPhase.success,
  String error = '',
}) => AiChatPart(
  id: '$tool-${data.hashCode}',
  turn: _turn,
  kind: AiPartKind.tool,
  tool: tool,
  phase: phase,
  data: data,
  arguments: arguments,
  text: error,
);

Map<String, dynamic> _media(List<String> titles) => {
  'media': [
    for (final title in titles) {'media_id': title, 'title': title},
  ],
};

void main() {
  test('one video found at several addresses is shown once', () {
    final results = AiResults.collect([
      _call('mcp_abc123_search_videos', {
        'results': [
          for (final address in const [
            'https://www.youtube.com/watch?v=WhWc3b3KhnY',
            'https://www.youtube.com/watch?v=WhWc3b3KhnY&xstg=CAMSBhUD',
            'https://youtu.be/WhWc3b3KhnY',
            'https://www.youtube.com/watch?v=UXqq0ZvbOnk',
          ])
            {'title': 'Spring', 'url': address},
        ],
      }),
    ], '');
    expect(results.videos.map((v) => v.key), [
      'youtube:WhWc3b3KhnY',
      'youtube:UXqq0ZvbOnk',
    ]);
  });

  group('library', () {
    test('shows the titles the answer names, without duplicates', () {
      final results = AiResults.collect([
        _call('library_query', _media(['Sintel', 'Spring', 'It'])),
        _call(
          'search_media',
          {
            'library': [
              {'media_id': 'Sintel', 'title': 'Sintel'},
            ],
          },
          arguments: {'query': 'sintel'},
        ),
      ], 'You have **Sintel** — with subtitles.');
      expect(results.library, ['Sintel']);
    });

    test('finds Chinese titles inside a sentence', () {
      final results = AiResults.collect([
        _call(
          'library_query',
          _media(['流浪地球', '三体']),
          arguments: {'year': 2019},
        ),
      ], '今晚可以看流浪地球，很精彩。');
      expect(results.library, ['流浪地球']);
    });

    test('a listing made on the way is left out next to web results', () {
      final results = AiResults.collect([
        _call('library_query', _media(['A film', 'Another film'])),
        _call('mcp_abc123_search_videos', {
          'results': [
            {'title': 'Charge', 'url': 'https://youtu.be/UXqq0ZvbOnk'},
          ],
        }),
      ], 'I found this online.');
      expect(results.library, isEmpty);
      expect(results.videos.single.title, 'Charge');
    });

    test('unfinished titles are marked as such', () {
      final results = AiResults.collect([
        _call('progress_query', {
          'progress': [
            {'media_id': 'm', 'title': 'Sintel', 'resource_id': 'r'},
          ],
        }),
      ], '');
      expect(results.resuming, isTrue);
      expect(results.library, ['m']);
    });
  });

  group('sources', () {
    Map<String, dynamic> answer(Map<String, dynamic> source) => {
      'library': <Object>[],
      'sources': [source],
    };
    test('keeps files, skips folders and names what did not answer', () {
      final results = AiResults.collect([
        _call(
          'search_media',
          {
            'library': <Object>[],
            'sources': [
              {
                'source_id': 'nas',
                'entries': [
                  {'ref': 'r1', 'title': 'Sintel.mkv', 'is_folder': false},
                  {'ref': 'r2', 'title': 'Films', 'is_folder': true},
                ],
              },
              {'source_id': 'plex', 'error_code': 'sourceUnavailable'},
            ],
          },
          arguments: {'query': 'Sintel'},
        ),
      ], '');
      expect(results.files.single['ref'], 'r1');
      expect(results.failedSources, [(id: 'plex', query: 'Sintel')]);
      expect(results.foundNothing, isFalse);
    });

    test('a source that answered a later search is not reported', () {
      final results = AiResults.collect([
        _call(
          'search_media',
          answer({'source_id': 'nas', 'error_code': 'sourceUnavailable'}),
        ),
        _call(
          'search_media',
          answer({'source_id': 'nas', 'entries': <Object>[]}),
        ),
      ], '');
      expect(results.failedSources, isEmpty);
      expect(results.foundNothing, isTrue);
    });
  });

  group('web', () {
    AiWebResult? page(String url, [Map<String, Object?> more = const {}]) =>
        AiWebResult.fromRow({'title': 'Title', 'url': url, ...more});

    test('only ordinary web pages can be opened', () {
      for (final url in [
        'javascript:alert(1)',
        'file:///etc/passwd',
        'intent://scan/#Intent;end',
        'intent://example.com/scan#Intent;end',
        'ftp://example.com/film',
        'https://user:secret@example.com/',
        'http://localhost/admin',
        'https://example.com/film.torrent',
        'magnet:?xt=urn:btih:abc',
        'https://',
        '',
      ]) {
        expect(page(url), isNull, reason: url);
      }
      expect(page('https://example.com', {'magnet': 'magnet:?x'}), isNull);
      expect(page('https://example.com/a'), isNotNull);
    });

    test('names the platform by its real address only', () {
      expect(page('https://www.youtube.com/watch?v=x')!.platform, 'YouTube');
      expect(page('https://en.wikipedia.org/wiki/X')!.platform, 'Wikipedia');
      expect(
        page('https://youtube.com.example.net/watch')!.platform,
        'youtube.com.example.net',
      );
      expect(page('https://notyoutube.com/')!.platform, 'notyoutube.com');
      expect(page('https://www.blender.org/')!.platform, 'blender.org');
      expect(
        page('https://youtube.com.${'login.' * 8}evil.example/')!.platform,
        endsWith('login.evil.example'),
      );
    });

    test('stills come from the platform, never from the result', () {
      final video = page('https://www.youtube.com/watch?v=UXqq0ZvbOnk', {
        'thumbnail': 'https://tracker.example.com/pixel.png',
      })!;
      expect(
        video.thumbnail,
        Uri.parse('https://i.ytimg.com/vi/UXqq0ZvbOnk/mqdefault.jpg'),
      );
      expect(page('https://youtu.be/../../evil')!.thumbnail, isNull);
      expect(
        page('https://example.com/a', {
          'thumbnail': 'https://example.com/a.png',
        })!.thumbnail,
        isNull,
      );
    });

    test('tells videos from articles and repeats nothing', () {
      final results = AiResults.collect([
        _call('mcp_tavily_web_search', {
          'results': [
            {'title': 'About', 'url': 'https://studio.blender.org/about'},
            {'title': 'Charge', 'url': 'https://youtu.be/UXqq0ZvbOnk'},
            {'title': 'Clip', 'url': 'https://example.com/c', 'duration': 61},
          ],
        }),
        _call('web_fetch', {
          'title': 'About again',
          'url': 'https://studio.blender.org/about',
          'content': '…',
        }),
      ], '');
      expect([for (final v in results.videos) v.title], ['Charge', 'Clip']);
      expect([for (final p in results.pages) p.title], ['About']);
      expect(results.videos.last.duration, const Duration(seconds: 61));
    });

    test('links of download tools are not pages to visit', () {
      final results = AiResults.collect([
        _call('mcp_abc123_list_downloads', {
          'items': [
            {'title': 'Charge', 'url': 'https://youtu.be/UXqq0ZvbOnk'},
          ],
        }),
      ], '');
      expect(results.isEmpty, isTrue);
    });

    test('used up searches are told apart from finding nothing', () {
      final used = AiResults.collect([
        _call(
          'mcp_tavily_web_search',
          const {},
          phase: AiToolPhase.failed,
          error: 'quota_exceeded',
        ),
      ], '');
      expect(used.webQuotaReached, isTrue);
      expect(used.foundNothing, isFalse);
      final nothing = AiResults.collect([
        _call('mcp_tavily_web_search', {'results': <Object>[]}),
      ], '');
      expect(nothing.webQuotaReached, isFalse);
      expect(nothing.foundNothing, isTrue);
    });
  });
}
