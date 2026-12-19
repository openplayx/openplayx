import 'package:flutter/widgets.dart';

final appLanguageNames = Map<Locale, String>.unmodifiable({
  const Locale('en'): 'English',
  const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'): '简体中文',
  const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'): '繁體中文',
  const Locale('es'): 'Español',
  const Locale('fr'): 'Français',
  const Locale('de'): 'Deutsch',
  const Locale('ja'): '日本語',
  const Locale('pt', 'BR'): 'Português (Brasil)',
  const Locale('hi'): 'हिन्दी',
  const Locale('ar'): 'العربية',
  const Locale('ru'): 'Русский',
});

Locale? appLocaleForLanguage(String language) => appLanguageNames.keys
    .where((locale) => locale.toLanguageTag() == language)
    .firstOrNull;

Locale resolveAppLocale(List<Locale>? preferred, Iterable<Locale> supported) {
  for (final locale in preferred ?? const <Locale>[]) {
    if (locale.languageCode == 'zh') {
      final traditional =
          locale.scriptCode == 'Hant' ||
          (locale.scriptCode == null &&
              const ['TW', 'HK', 'MO'].contains(locale.countryCode));
      return Locale.fromSubtags(
        languageCode: 'zh',
        scriptCode: traditional ? 'Hant' : 'Hans',
      );
    }
    final match = supported
        .where((candidate) => candidate.languageCode == locale.languageCode)
        .firstOrNull;
    if (match != null) return match;
  }
  return const Locale('en');
}
