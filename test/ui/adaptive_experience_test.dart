import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shell/state/shell_layout.dart';

void main() {
  testWidgets('TV interaction takes precedence over mobile OS identity', (
    tester,
  ) async {
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
      debugDefaultTargetPlatformOverride = platform;
      AppInteraction? interaction;
      await tester.pumpWidget(
        AppExperience(
          television: true,
          child: Builder(
            builder: (context) {
              interaction = AppExperience.interactionOf(context);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(interaction, AppInteraction.tv);
    }
  });

  testWidgets('window size does not change the device interaction model', (
    tester,
  ) async {
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    for (final platform in [TargetPlatform.iOS, TargetPlatform.windows]) {
      debugDefaultTargetPlatformOverride = platform;
      for (final width in [360.0, 1280.0]) {
        AppInteraction? interaction;
        await tester.pumpWidget(
          MediaQuery(
            data: MediaQueryData(size: Size(width, 800)),
            child: AppExperience(
              television: false,
              child: Builder(
                builder: (context) {
                  interaction = AppExperience.interactionOf(context);
                  return const SizedBox();
                },
              ),
            ),
          ),
        );
        expect(
          interaction,
          platform == TargetPlatform.iOS
              ? AppInteraction.mobile
              : AppInteraction.desktop,
        );
      }
    }
  });

  test(
    'navigation responds to space and text scaling, independently of OS',
    () {
      ShellLayout layout(double width, {double scale = 1, bool tv = false}) =>
          ShellLayout.resolve(width: width, textScale: scale, television: tv);

      expect(layout(599).navigation, ShellNavigationLayout.bottom);
      expect(layout(600).navigation, ShellNavigationLayout.sidebar);
      expect(layout(839).wide, isFalse);
      expect(layout(840).wide, isTrue);
      expect(layout(900, scale: 2).navigation, ShellNavigationLayout.bottom);
      expect(layout(1200, scale: 2).navigation, ShellNavigationLayout.sidebar);
      expect(layout(360, tv: true).navigation, ShellNavigationLayout.tv);
      expect(layout(900, scale: 0.5).wide, isTrue);
      expect(layout(1200, scale: 4).navigation, ShellNavigationLayout.sidebar);
    },
  );
}
