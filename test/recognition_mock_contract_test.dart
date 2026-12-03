import 'package:flutter_test/flutter_test.dart';

import 'support/recognition_mock/lib/openplayx_recognition.dart' as mock;

class _Candidate implements mock.RecognitionCandidate {
  @override
  String get title => 'Film';
  @override
  Map<String, dynamic> get fields => {'originalTitle': 'Film', 'year': 2014};
}

void main() {
  test('public recognition mock preserves candidate identity and page completeness', () {
    final evidence = const mock.MediaNameParser().parse('Film.2014.mkv');
    final candidate = _Candidate();
    expect(
      mock.RecognitionMatcher.uniqueMatch(evidence, [candidate]),
      same(candidate),
    );
    expect(
      mock.RecognitionMatcher.uniqueMatch(evidence, [
        candidate,
      ], completePage: false),
      isNull,
    );
  });
  test(
    'public recognition mock rejects unknown inputs rather than guessing',
    () {
      expect(
        () => const mock.MediaNameParser().parse('unrecorded-public-case.mkv'),
        throwsStateError,
      );
    },
  );
  test('public recognition mock rebases recorded host folders on the current machine', () {
    expect(
      mock.MediaNameParser.hostFolder(
        '/tmp/another-run/Show (2020)/Extras/Making Of.mkv',
      ),
      '/tmp/another-run/Show (2020)',
    );
  });
}
