import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/library/country_names.dart';

void main() {
  test('countryName localizes known ISO codes and falls back for unknown', () {
    expect(countryName('us', 'en'), 'United States');
    expect(countryName('US', 'zh'), '美国');
    expect(countryName('US', 'zh-Hans'), '美国');
    expect(countryName('US', 'zh_Hant'), '美國');
    expect(countryName('AU', 'zh-Hant'), '澳洲');
    expect(countryName('ZZ', 'en'), 'ZZ');
  });
}
