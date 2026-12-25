import 'data/diagnostics/diagnostics_bootstrap.dart';
import 'data/storage/app_directories.dart';
import 'data/configuration/server_environment.dart';

import 'package:flutter/widgets.dart';

import 'app/app.dart';
import 'app/bootstrap/app_experience_bootstrap.dart';
import 'app/debug_seed/debug_seed.dart';
import 'app/app_exit.dart';
import 'app/player_window.dart';
import 'app/snapshot_tour.dart';
import 'presentation/settings/app_theme_controller.dart';
import 'platform/system_ui/system_ui.dart';
import 'platform/vega/vega_platform.dart';
export 'app/app.dart' show OpenPlayXApp;

// Generated TV entry points call main without arguments.
Future<void> main([List<String> args = const []]) async {
  installVegaPlatform();
  final role = args.isNotEmpty && args.first == playerWindowEntryArgument
      ? DiagnosticRole.player
      : DiagnosticRole.main;
  await runWithDiagnostics(role, () async {
    await ServerEnvironment.initialize(
      await appRootSupportDirectory(),
      activeOverride: playerWindowServerTarget(args),
    );
    if (await runPlayerWindowIfRequested(args)) return;
    WidgetsFlutterBinding.ensureInitialized();
    await initializeAppExperience();
    await enableEdgeToEdge();
    // Debug/profile builds only: preloads test configuration, if given, before
    // anything reads configuration.sqlite3.
    await DebugSeed.applyAtStartup();
    final appearance = AppThemeController();
    await appearance.load();
    await initializeAnalyticsWindowBridge();
    AppExit.install();
    runApp(OpenPlayXApp(appearance: appearance));
    // Debug/profile builds only: drives the App for screenshot runs.
    SnapshotTour.startIfRequested(appearance);
  });
}
