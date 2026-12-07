import '../presentation/shared/adaptations/tv/tv_focus_guard.dart';
import '../presentation/shared/adaptations/tv/tv_style.dart';

import '../presentation/shared/adaptations/tv/remote_select.dart';
import '../presentation/shared/adaptive/app_experience.dart';

import 'package:posthog_flutter/posthog_flutter.dart';

import '../data/analytics/analytics_service.dart';
import '../data/analytics/analytics_navigation_observer.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../l10n/l10n.dart';
import '../l10n/shad_localizations_delegate.dart';
import '../presentation/shell/app_shell.dart';
import '../presentation/design_system/component_gallery_page.dart';
import '../presentation/shared/foundations/theme/app_theme.dart';
import '../presentation/shared/foundations/theme/app_background.dart';
import '../presentation/settings/app_theme_controller.dart';
import '../presentation/shared/foundations/theme/material_theme_adapter.dart';
import '../presentation/shared/foundations/theme/system_ui.dart';

class OpenPlayXApp extends StatefulWidget {
  const OpenPlayXApp({super.key, this.appearance, this.home});
  final AppThemeController? appearance;
  final Widget? home;
  @override
  State<OpenPlayXApp> createState() => _OpenPlayXAppState();
}

class _OpenPlayXAppState extends State<OpenPlayXApp> {
  final _analyticsObserver = AnalyticsNavigationObserver(
    fallback: () => AnalyticsService.instance.tabScreen,
  );
  late final _appearance = widget.appearance ?? AppThemeController();
  @override
  void dispose() {
    if (widget.appearance == null) _appearance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AppAppearance(
    controller: _appearance,
    child: ListenableBuilder(
      listenable: _appearance,
      builder: (context, _) => ShadApp.custom(
        theme: AppTheme.build(Brightness.light, palette: _appearance.palette),
        darkTheme: AppTheme.build(
          Brightness.dark,
          palette: _appearance.palette,
        ),
        themeMode: _appearance.mode,
        appBuilder: (context) => MaterialApp(
          title: 'OpenPlayX',
          navigatorObservers: [_analyticsObserver],
          debugShowCheckedModeBanner: false,
          theme: MaterialThemeAdapter.adapt(context),
          locale: _appearance.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localeListResolutionCallback: (preferred, supported) {
            for (final locale in preferred ?? <Locale>[]) {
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
              if (locale.languageCode == 'en') return const Locale('en');
            }
            return const Locale('en');
          },
          localizationsDelegates: const [
            AppShadLocalizationsDelegate(),
            ...AppLocalizations.localizationsDelegates,
          ],
          builder: (context, child) {
            // All television runners share a design canvas and content gutters.
            final content = AppExperience.isTelevision(context)
                ? TvViewport(child: TvFocusGuard(child: child!))
                : child!;
            // Services format messages without a BuildContext.
            setAppStrings(AppLocalizations.of(context));
            return AnnotatedRegion<SystemUiOverlayStyle>(
              value: appSystemUiStyle(Theme.of(context).brightness),
              child: Listener(
                onPointerUp: (event) =>
                    AnalyticsService.instance.interaction(event.position),
                child: AppBackground(
                  decoration: BoxDecoration(
                    color: ShadTheme.of(context).colorScheme.background,
                    gradient: _appearance.palette.backdrop == null
                        ? null
                        : LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: _appearance.palette.backdrop!,
                          ),
                  ),
                  child: RemoteSelectAsEnter(
                    child: ShadAppBuilder(
                      backgroundColor: Colors.transparent,
                      child: AnalyticsService.instance.ownsSdk
                          ? PostHogWidget(child: content)
                          : content,
                    ),
                  ),
                ),
              ),
            );
          },
          routes: {'/design-system': (_) => const ComponentGalleryPage()},
          home: widget.home ?? const AppShell(),
        ),
      ),
    ),
  );
}
