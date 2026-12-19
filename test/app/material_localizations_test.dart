import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as modern;
import 'package:openplayx/app/app.dart';
import 'package:openplayx/l10n/app_locale.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';

void main() {
  for (final locale in appLanguageNames.keys) {
    testWidgets(
      'both Material libraries are localized in ${locale.toLanguageTag()}',
      (tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.windows;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);
        final appearance = AppThemeController(
          initialLanguage: locale.toLanguageTag(),
        );
        addTearDown(appearance.dispose);
        const home = SizedBox();
        await tester.pumpWidget(
          OpenPlayXApp(appearance: appearance, home: home),
        );
        await tester.pumpAndSettle();

        final context = tester.element(find.byWidget(home));
        expect(Localizations.localeOf(context), locale);
        expect(
          MaterialLocalizations.of(context),
          isA<GlobalMaterialLocalizations>(),
        );
        expect(
          modern.MaterialLocalizations.of(context),
          isA<modern.GlobalMaterialLocalizations>(),
        );
      },
    );
  }
}
