import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../foundations/icons/app_icons.dart';
import '../foundations/tokens/app_spacing.dart';
import '../foundations/theme/app_background.dart';
import '../adaptations/tv/tv_focus_guard.dart';
import 'assistant_action.dart';
import 'app_experience.dart';
import 'page_context_scope.dart';
export 'page_context_scope.dart';

/// Page structure grows with text scaling and wraps actions on narrow windows.
class AppPage extends StatelessWidget {
  const AppPage({
    super.key,
    required this.title,
    required this.body,
    this.actions = const [],
    this.trailing = const [],
    this.bottomSafeArea = true,
    this.showBackButton = true,
    this.showAssistant = true,
    required this.pageContext,
  });
  final Widget title, body;

  /// Disable for scrollable bodies that paint behind the floating tab bar.
  final bool bottomSafeArea;
  final bool showBackButton;

  /// Whether to show the top-right AI assistant button when available.
  /// Disable on login, security confirmation, pairing, and form entry pages.
  final bool showAssistant;
  final PageContextData pageContext;

  /// Height of the header row (title, back button and header controls).
  static const headerHeight = 44.0;

  static ShadThemeData _compactHeaderTheme(ShadThemeData theme) {
    ShadButtonTheme compact(ShadButtonTheme t) =>
        t.copyWith(height: headerHeight);
    return theme.copyWith(
      primaryButtonTheme: compact(theme.primaryButtonTheme),
      secondaryButtonTheme: compact(theme.secondaryButtonTheme),
      outlineButtonTheme: compact(theme.outlineButtonTheme),
      ghostButtonTheme: compact(theme.ghostButtonTheme),
      destructiveButtonTheme: compact(theme.destructiveButtonTheme),
      linkButtonTheme: compact(theme.linkButtonTheme),
    );
  }

  final List<Widget> actions;

  /// Right-aligned header controls, placed just left of the assistant button.
  final List<Widget> trailing;
  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final television = AppExperience.isTelevision(context);
    final headerActions = [
      ...trailing,
      if (showAssistant && AssistantAction.maybeOf(context) != null)
        const AssistantButton(size: headerHeight),
    ];
    return PageContextScope(
      data: PageContextData(
        pageType: pageContext.pageType,
        title:
            pageContext.title ?? (title is Text ? (title as Text).data : null),
        entity: pageContext.entity,
        state: pageContext.state,
      ),
      child: AppBackground(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            bottom: bottomSafeArea,
            child: Column(
              children: [
                TvPageChrome(
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.fromLTRB(
                      television ? 48 : AppSpacing.page(context).left,
                      AppSpacing.md,
                      television ? 48 : AppSpacing.page(context).right,
                      AppSpacing.md,
                    ),
                    decoration: television
                        ? null
                        : BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                color: theme.colorScheme.border,
                              ),
                            ),
                          ),
                    // One header height for every page: controls placed in the
                    // header use a compact button size so they never grow it.
                    child: ShadTheme(
                      data: _compactHeaderTheme(theme),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          minHeight: headerHeight,
                        ),
                        child: LayoutBuilder(
                          builder: (context, constraints) => Row(
                            children: [
                              Expanded(
                                child: Wrap(
                                  spacing: AppSpacing.lg,
                                  runSpacing: AppSpacing.sm,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        if (showBackButton &&
                                            Navigator.of(context).canPop())
                                          Tooltip(
                                            message: MaterialLocalizations.of(
                                              context,
                                            ).backButtonTooltip,
                                            child: Semantics(
                                              label: MaterialLocalizations.of(
                                                context,
                                              ).backButtonTooltip,
                                              button: true,
                                              child: ShadIconButton.ghost(
                                                width: headerHeight,
                                                height: headerHeight,
                                                icon: Icon(
                                                  Directionality.of(context) ==
                                                          TextDirection.rtl
                                                      ? AppIcons.arrowRight
                                                      : AppIcons.back,
                                                ),
                                                onPressed: () =>
                                                    Navigator.of(context)
                                                        .maybePop(),
                                              ),
                                            ),
                                          ),
                                        Flexible(
                                          child: DefaultTextStyle(
                                            style: theme.textTheme.h4.copyWith(
                                              color:
                                                  theme.colorScheme.foreground,
                                            ),
                                            child: title,
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (actions.isNotEmpty)
                                      Wrap(
                                        spacing: AppSpacing.xs,
                                        runSpacing: AppSpacing.xs,
                                        children: actions,
                                      ),
                                  ],
                                ),
                              ),
                              if (headerActions.isNotEmpty) ...[
                                const SizedBox(width: AppSpacing.sm),
                                ConstrainedBox(
                                  constraints: BoxConstraints(
                                    maxWidth:
                                        (constraints.maxWidth -
                                                2 * headerHeight)
                                            .clamp(0.0, constraints.maxWidth),
                                  ),
                                  child: PageHeaderActions(
                                    children: headerActions,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(child: body),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// End-aligned actions that wrap together when the page gets narrow.
class PageHeaderActions extends StatelessWidget {
  const PageHeaderActions({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Wrap(
    alignment: WrapAlignment.end,
    runAlignment: WrapAlignment.end,
    crossAxisAlignment: WrapCrossAlignment.center,
    spacing: AppSpacing.sm,
    runSpacing: AppSpacing.xs,
    children: children,
  );
}
