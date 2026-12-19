import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/l10n/app_locale.dart';
import 'package:openplayx/l10n/l10n.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/settings/platform_register_page.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  const newLanguages = {
    'es': (Locale('es', 'MX'), 'Ajustes', 'Pegar'),
    'fr': (Locale('fr', 'CA'), 'Réglages', 'Coller'),
    'de': (Locale('de', 'AT'), 'Einstellungen', 'Einfügen'),
    'ja': (Locale('ja', 'JP'), '設定', '貼り付け'),
    'pt-BR': (Locale('pt', 'PT'), 'Configurações', 'Colar'),
    'hi': (Locale('hi', 'IN'), 'सेटिंग', 'चिपकाएँ'),
    'ar': (Locale('ar', 'EG'), 'الإعدادات', 'لصق'),
    'ru': (Locale('ru', 'RU'), 'Настройки', 'Вставить'),
  };

  test('locale resolution uses the first supported system language', () {
    for (final entry in newLanguages.entries) {
      final locale = appLocaleForLanguage(entry.key);
      expect(locale?.toLanguageTag(), entry.key);
      expect(
        resolveAppLocale([
          const Locale('nl'),
          entry.value.$1,
          const Locale('en'),
        ], appLanguageNames.keys),
        locale,
      );
    }
    expect(
      resolveAppLocale([const Locale('zh', 'MO')], appLanguageNames.keys),
      appLocaleForLanguage('zh-Hant'),
    );
    expect(
      resolveAppLocale([const Locale('zh', 'CN')], appLanguageNames.keys),
      appLocaleForLanguage('zh-Hans'),
    );
    expect(resolveAppLocale(null, appLanguageNames.keys), const Locale('en'));
  });

  test('every bundled locale contains the English template message keys', () {
    Set<String> messageKeys(File file) {
      final resource =
          jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
      return resource.keys.where((key) => !key.startsWith('@')).toSet();
    }

    final expected = messageKeys(File('lib/l10n/arb/app_en.arb'));
    for (final bundle in Directory(
      'lib/l10n/arb',
    ).listSync().whereType<File>()) {
      if (!bundle.path.endsWith('.arb')) continue;
      expect(messageKeys(bundle), expected, reason: bundle.path);
    }
  });

  test('translated ASR settings preserve the actual API paths', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final l = lookupAppLocalizations(locale);
      expect(l.asrProtocolOpenAiHint, contains('/audio/transcriptions'));
      expect(l.asrProtocolOpenPlayXHint, contains('/v1/capabilities'));
      expect(l.asrProtocolOpenPlayXHint, contains('/v1/transcription-jobs'));
    }
  });

  test('a new language preference survives reloading the controller', () async {
    final configuration = SourceConfigurationService(sqlite3.openInMemory());
    addTearDown(configuration.close);
    final before = AppThemeController(configuration: configuration);
    addTearDown(before.dispose);
    await before.setLanguage('ru');

    final after = AppThemeController(configuration: configuration);
    addTearDown(after.dispose);
    await after.load();
    expect(after.locale, const Locale('ru'));
  });

  test('Russian playback counts use the appropriate plural form', () {
    final l = lookupAppLocalizations(const Locale('ru'));
    expect(l.detailEpisodeCount(1), '1 серия');
    expect(l.detailEpisodeCount(2), '2 серии');
    expect(l.detailEpisodeCount(5), '5 серий');
    expect(l.detailEpisodeCount(21), '21 серия');
  });

  testWidgets('the app loads translated UI, Shad controls and text direction', (
    tester,
  ) async {
    const contentKey = ValueKey('locale-test-content');
    addTearDown(
      () => setAppStrings(lookupAppLocalizations(const Locale('en'))),
    );
    final configuration = SourceConfigurationService(sqlite3.openInMemory());
    addTearDown(configuration.close);
    final appearance = AppThemeController(configuration: configuration);
    addTearDown(appearance.dispose);
    await tester.pumpWidget(
      OpenPlayXApp(
        appearance: appearance,
        home: const SizedBox(key: contentKey),
      ),
    );
    for (final entry in newLanguages.entries) {
      await appearance.setLanguage(entry.key);
      await tester.pumpAndSettle();
      final context = tester.element(find.byKey(contentKey));
      expect(Localizations.localeOf(context).toLanguageTag(), entry.key);
      expect(AppLocalizations.of(context).settings, entry.value.$2);
      expect(appStrings.settings, entry.value.$2);
      expect(ShadLocalizations.of(context).input.paste, entry.value.$3);
      expect(
        Directionality.of(context),
        entry.key == 'ar' ? TextDirection.rtl : TextDirection.ltr,
      );
    }
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
    'registration shows a translated fallback for malformed replies',
    (tester) async {
      final appearance = AppThemeController(initialLanguage: 'fr');
      addTearDown(appearance.dispose);
      addTearDown(
        () => setAppStrings(lookupAppLocalizations(const Locale('en'))),
      );
      await tester.pumpWidget(
        OpenPlayXApp(
          appearance: appearance,
          home: PlatformRegisterPage(
            email: 'test@example.com',
            request: (_) async => throw const FormatException('Malformed JSON'),
            complete: (_, _, _) async {},
          ),
        ),
      );
      await tester.pumpAndSettle();
      final submit = find.byKey(const ValueKey('relay-registration-submit'));
      await tester.ensureVisible(submit);
      await tester.tap(submit);
      await tester.pumpAndSettle();
      expect(
        find.text('Impossible de terminer l’inscription. Réessayez.'),
        findsOneWidget,
      );
      expect(find.textContaining('Malformed JSON'), findsNothing);
      await tester.pumpWidget(const SizedBox());
    },
  );
}
