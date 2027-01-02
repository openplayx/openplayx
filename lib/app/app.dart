import '../presentation/shared/adaptations/tv/tv_focus_guard.dart';
import '../presentation/shared/adaptations/tv/tv_style.dart';

import '../presentation/shared/adaptations/tv/remote_select.dart';
import '../presentation/shared/adaptive/app_experience.dart';

import '../platform/input/remote_back.dart';
import 'bootstrap/analytics_bootstrap.dart';
import 'desktop_window_chrome.dart';

import '../data/analytics/analytics_service.dart';
import '../data/analytics/analytics_navigation_observer.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:material_ui/material_ui.dart' as modern;
import 'package:shadcn_ui/shadcn_ui.dart';

import '../l10n/app_locale.dart';
import '../l10n/l10n.dart';
import '../l10n/shad_localizations_delegate.dart';
import '../presentation/shell/app_shell.dart';
import '../data/updates/app_update_service.dart';
import '../presentation/settings/app_update_widgets.dart';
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
  final _navigator = GlobalKey<NavigatorState>();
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
          navigatorKey: _navigator,
          navigatorObservers: [_analyticsObserver],
          debugShowCheckedModeBanner: false,
          theme: MaterialThemeAdapter.adapt(context),
          locale: _appearance.locale,
          supportedLocales: appLanguageNames.keys,
          localeListResolutionCallback: resolveAppLocale,
          localizationsDelegates: const [
            AppShadLocalizationsDelegate(),
            AppLocalizations.delegate,
            // Widgets from the SDK and material_ui look up distinct types.
            GlobalMaterialLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            ...modern.GlobalMaterialLocalizations.delegates,
          ],
          builder: (context, child) {
            // All television runners share a design canvas and content gutters.
            final updates = AppUpdateService.instance;
            final gated = updates.policy == null
                ? child!
                : AppUpdateGate(
                    service: updates,
                    checkRelease: widget.home == null,
                    child: child!,
                  );
            final content = AppExperience.isTelevision(context)
                ? TvViewport(
                    child: RemoteBack.wrap(
                      _navigator,
                      TvFocusGuard(child: gated),
                    ),
                  )
                : gated;
            // Services format messages without a BuildContext.
            setAppStrings(AppLocalizations.of(context));
            return AnnotatedRegion<SystemUiOverlayStyle>(
              value: appSystemUiStyle(Theme.of(context).brightness),
              child: MaterialThemeAdapter.modernTheme(
                child: Listener(
                  onPointerUp: (_) => AnalyticsService.instance.interaction(),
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
                        child: AnalyticsBootstrap(
                          // LG and Samsung televisions also run on Linux.
                          child: AppExperience.isTelevision(context)
                              ? content
                              : DesktopWindowChrome.wrap(
                                  content,
                                  dark:
                                      Theme.of(context).brightness ==
                                      Brightness.dark,
                                ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
          routes: {'/design-system': (_) => const ComponentGalleryPage()},
          home: widget.home ?? const AppShell(onboardNewInstalls: true),
        ),
      ),
    ),
  );
}
