import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Closing a player window on Linux used to end the App on X11, or freeze the
/// main window's picture (OPENP-441). Only a desktop with OpenGL shows that, so
/// this checks that the runner still has each part of the workaround in place.
void main() {
  final runner = File('linux/runner/my_application.cc')
      .readAsStringSync()
      .replaceAll(RegExp(r'^\s*//.*$', multiLine: true), '');

  String body(String function) {
    final start = runner.indexOf(
      RegExp('^static .*\\b$function\\(', multiLine: true),
    );
    expect(start, isNonNegative, reason: 'no $function()');
    return runner.substring(start, runner.indexOf('\n}', start));
  }

  test('closing an engine keeps what the other windows use', () {
    // Before any window, and so any engine, exists.
    expect(body('my_application_startup'), contains('correct_egl_calls();'));
    final correct = body('correct_egl_calls');
    expect(correct, contains('eglTerminate = keep_egl_display;'));
    expect(
      correct,
      contains('eglDestroyContext = release_and_destroy_egl_context;'),
    );
    final destroy = body('release_and_destroy_egl_context');
    expect(destroy, contains('must_keep_egl_contexts(display)'));
    expect(
      destroy.indexOf('eglMakeCurrent('),
      allOf(
        isNonNegative,
        lessThan(destroy.indexOf('destroy(display, context)')),
      ),
    );
  });

  test('the driver does not free kept contexts when the App ends', () {
    expect(
      body('release_and_destroy_egl_context'),
      contains('on_exit(exit_without_driver,'),
    );
    expect(body('exit_without_driver'), contains('_exit(status);'));
  });

  test('a new window finds no OpenGL context of GTK', () {
    final activate = body('my_application_activate');
    final added = activate.indexOf(
      RegExp(r'"window-added",\s*G_CALLBACK\(window_added_cb\)'),
    );
    expect(added, isNonNegative);
    final callback = body('window_added_cb');
    expect(
      callback.indexOf('release_gl_context();'),
      allOf(isNonNegative, lessThan(callback.indexOf('remove_title_bar('))),
    );
    expect(
      added,
      lessThan(
        activate.indexOf(
          'desktop_multi_window_plugin_set_window_created_callback',
        ),
      ),
    );
  });

  test('a closed window leaves no OpenGL context to GTK', () {
    final activate = body('my_application_activate');
    expect(activate, contains('configure_gl_release(registry);'));
    final configure = body('configure_gl_release');
    // The renderer is freed with the view, the engine some time later.
    expect(configure, contains('release_gl_context_with_widget('));
    expect(configure, contains('fl_view_get_engine(view)'));
    expect(configure, contains('release_gl_context_after'));
    final release = body('release_gl_context');
    expect(release, contains('gdk_gl_context_clear_current'));
    expect(release, contains('eglMakeCurrent'));
  });

  // Flutter's timer could fire after its engine was gone, which also ended the
  // App when a player window closed.
  test('a closed engine leaves no timer behind', () {
    final activate = body('my_application_activate');
    final engine = activate.indexOf('fl_view_new(');
    expect(engine, isNonNegative);
    // The type only exists once there is an engine.
    expect(activate.indexOf('correct_task_runner();'), greaterThan(engine));
    final correct = body('correct_task_runner');
    expect(correct, contains('g_type_from_name("FlTaskRunner")'));
    expect(correct, contains('object_class->dispose = dispose_task_runner;'));
    final dispose = body('dispose_task_runner');
    final later = dispose.indexOf('g_idle_add(free_task_runner,');
    final freed = dispose.indexOf('flutter_dispose_task_runner(runner);');
    final timers = dispose.indexOf('g_main_context_find_source_by_user_data(');
    expect(later, isNonNegative);
    expect(freed, greaterThan(later));
    expect(timers, greaterThan(freed));
    expect(dispose, contains('g_source_destroy(timer)'));
  });
}
