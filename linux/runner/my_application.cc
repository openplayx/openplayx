#include "my_application.h"

#include <flutter_linux/flutter_linux.h>
#ifdef GDK_WINDOWING_X11
#include <gdk/gdkx.h>
#endif

#include "desktop_multi_window/desktop_multi_window_plugin.h"
#include "flutter/generated_plugin_registrant.h"
#include "resources/app_icon.h"

// GTK delegates idle/suspend inhibition to the desktop session manager.
// Keep a cookie per window and release it even if Dart cannot finish closing.
typedef struct {
  GtkApplication* application;
  GtkWindow* window;
  FlMethodChannel* channel;
  guint cookie;
} ScreenAwakeBridge;

static void screen_awake_release(ScreenAwakeBridge* bridge) {
  if (bridge->cookie != 0) {
    gtk_application_uninhibit(bridge->application, bridge->cookie);
    bridge->cookie = 0;
  }
}

static void screen_awake_free(gpointer data) {
  auto* bridge = static_cast<ScreenAwakeBridge*>(data);
  screen_awake_release(bridge);
  g_clear_object(&bridge->channel);
  g_clear_object(&bridge->application);
  g_free(bridge);
}

static void screen_awake_method_cb(FlMethodChannel*, FlMethodCall* call, gpointer data) {
  auto* bridge = static_cast<ScreenAwakeBridge*>(data);
  g_autoptr(FlMethodResponse) response = nullptr;
  FlValue* args = fl_method_call_get_args(call);
  if (g_strcmp0(fl_method_call_get_name(call), "setEnabled") != 0) {
    response = FL_METHOD_RESPONSE(fl_method_not_implemented_response_new());
  } else if (!args || fl_value_get_type(args) != FL_VALUE_TYPE_BOOL) {
    response = FL_METHOD_RESPONSE(fl_method_error_response_new(
        "invalid_arguments", "Expected a boolean", nullptr));
  } else {
    if (!fl_value_get_bool(args)) {
      screen_awake_release(bridge);
    } else if (bridge->cookie == 0 && bridge->application) {
      bridge->cookie = gtk_application_inhibit(
          bridge->application, bridge->window,
          static_cast<GtkApplicationInhibitFlags>(GTK_APPLICATION_INHIBIT_IDLE | GTK_APPLICATION_INHIBIT_SUSPEND),
          "OpenPlayX video playback");
    }
    if (fl_value_get_bool(args) && bridge->cookie == 0) {
      response = FL_METHOD_RESPONSE(fl_method_error_response_new(
          "wake_lock_failed", "Desktop session did not grant a sleep inhibitor", nullptr));
    } else {
      response = FL_METHOD_RESPONSE(fl_method_success_response_new(nullptr));
    }
  }
  fl_method_call_respond(call, response, nullptr);
}

static void configure_screen_awake(FlPluginRegistry* registry) {
  GtkWidget* window = gtk_widget_get_toplevel(GTK_WIDGET(FL_VIEW(registry)));
  if (!GTK_IS_WINDOW(window)) return;
  g_autoptr(FlPluginRegistrar) registrar =
      fl_plugin_registry_get_registrar_for_plugin(registry, "OpenPlayXScreenAwake");
  g_autoptr(FlStandardMethodCodec) codec = fl_standard_method_codec_new();
  auto* bridge = g_new0(ScreenAwakeBridge, 1);
  bridge->window = GTK_WINDOW(window);
  GApplication* application = g_application_get_default();
  if (GTK_IS_APPLICATION(application)) {
    bridge->application = GTK_APPLICATION(g_object_ref(application));
  }
  bridge->channel = fl_method_channel_new(
      fl_plugin_registrar_get_messenger(registrar), "openplayx/screen_awake", FL_METHOD_CODEC(codec));
  fl_method_channel_set_method_call_handler(
      bridge->channel, screen_awake_method_cb, bridge, nullptr);
  g_object_set_data_full(G_OBJECT(window), "openplayx-screen-awake", bridge, screen_awake_free);
  g_signal_connect_swapped(window, "destroy", G_CALLBACK(screen_awake_release), bridge);
}

// Per player window: holds back a native close until Dart stopped playback,
// then lets the `close` call through.
typedef struct {
  GtkWindow* window;
  FlMethodChannel* channel;
  gboolean confirmed;
  FlMethodChannel* pip_channel;
  gboolean pip;
  gint x, y, width, height;
  gboolean maximized, fullscreen;
  gboolean decorated, above;
} PlayerWindowBridge;

static void player_window_bridge_free(gpointer data) {
  PlayerWindowBridge* bridge = static_cast<PlayerWindowBridge*>(data);
  g_clear_object(&bridge->channel);
  g_clear_object(&bridge->pip_channel);
  g_free(bridge);
}

static void pip_window_method_cb(FlMethodChannel*, FlMethodCall* call, gpointer data) {
  auto* bridge = static_cast<PlayerWindowBridge*>(data);
  const gchar* method = fl_method_call_get_name(call);
  g_autoptr(FlMethodResponse) response = nullptr;
  if (g_strcmp0(method, "isSupported") == 0) {
    // Wayland compositors control stacking and placement; don't advertise a
    // cross-application always-on-top window when that cannot be guaranteed.
    gboolean supported = FALSE;
#ifdef GDK_WINDOWING_X11
    supported = GDK_IS_X11_DISPLAY(gtk_widget_get_display(GTK_WIDGET(bridge->window)));
#endif
    g_autoptr(FlValue) value = fl_value_new_bool(supported);
    response = FL_METHOD_RESPONSE(fl_method_success_response_new(value));
  } else if (g_strcmp0(method, "enter") == 0) {
    if (!bridge->pip) {
      gtk_window_get_position(bridge->window, &bridge->x, &bridge->y);
      gtk_window_get_size(bridge->window, &bridge->width, &bridge->height);
      GdkWindow* native = gtk_widget_get_window(GTK_WIDGET(bridge->window));
      GdkWindowState state = gdk_window_get_state(native);
      bridge->maximized = (state & GDK_WINDOW_STATE_MAXIMIZED) != 0;
      bridge->fullscreen = (state & GDK_WINDOW_STATE_FULLSCREEN) != 0;
      bridge->above = (state & GDK_WINDOW_STATE_ABOVE) != 0;
      bridge->decorated = gtk_window_get_decorated(bridge->window);
      bridge->pip = TRUE;
      gtk_window_unfullscreen(bridge->window);
      gtk_window_unmaximize(bridge->window);
      // Retain the native title bar for dragging, resizing and close controls.
      gtk_window_set_keep_above(bridge->window, TRUE);
      double ratio = 16.0 / 9.0;
      FlValue* args = fl_method_call_get_args(call);
      FlValue* value = args && fl_value_get_type(args) == FL_VALUE_TYPE_MAP
          ? fl_value_lookup_string(args, "aspectRatio") : nullptr;
      if (value && fl_value_get_type(value) == FL_VALUE_TYPE_FLOAT) ratio = fl_value_get_float(value);
      if (!(ratio >= 1.0 / 2.39 && ratio <= 2.39)) ratio = 16.0 / 9.0;
      gtk_window_resize(bridge->window, 420, static_cast<int>(420 / ratio));
      g_autoptr(FlValue) active = fl_value_new_bool(TRUE);
      fl_method_channel_invoke_method(bridge->pip_channel, "changed", active, nullptr, nullptr, nullptr);
    }
    g_autoptr(FlValue) accepted = fl_value_new_bool(TRUE);
    response = FL_METHOD_RESPONSE(fl_method_success_response_new(accepted));
  } else if (g_strcmp0(method, "exit") == 0) {
    if (bridge->pip) {
      bridge->pip = FALSE;
      gtk_window_set_keep_above(bridge->window, bridge->above);
      gtk_window_set_decorated(bridge->window, bridge->decorated);
      gtk_window_resize(bridge->window, bridge->width, bridge->height);
      gtk_window_move(bridge->window, bridge->x, bridge->y);
      if (bridge->maximized) gtk_window_maximize(bridge->window);
      if (bridge->fullscreen) gtk_window_fullscreen(bridge->window);
      g_autoptr(FlValue) active = fl_value_new_bool(FALSE);
      fl_method_channel_invoke_method(bridge->pip_channel, "changed", active, nullptr, nullptr, nullptr);
    }
    response = FL_METHOD_RESPONSE(fl_method_success_response_new(nullptr));
  } else {
    response = FL_METHOD_RESPONSE(fl_method_not_implemented_response_new());
  }
  fl_method_call_respond(call, response, nullptr);
}

static void player_window_method_cb(FlMethodChannel* channel,
                                    FlMethodCall* method_call,
                                    gpointer user_data) {
  PlayerWindowBridge* bridge = static_cast<PlayerWindowBridge*>(user_data);
  g_autoptr(FlMethodResponse) response = nullptr;
  if (g_strcmp0(fl_method_call_get_name(method_call), "close") == 0) {
    bridge->confirmed = TRUE;
    gtk_window_close(bridge->window);
    response = FL_METHOD_RESPONSE(fl_method_success_response_new(nullptr));
  } else {
    response = FL_METHOD_RESPONSE(fl_method_not_implemented_response_new());
  }
  fl_method_call_respond(method_call, response, nullptr);
}

static gboolean player_window_delete_cb(GtkWidget* widget, GdkEvent* event,
                                        gpointer user_data) {
  PlayerWindowBridge* bridge = static_cast<PlayerWindowBridge*>(user_data);
  if (bridge->confirmed) return FALSE;
  fl_method_channel_invoke_method(bridge->channel, "windowClosing", nullptr,
                                  nullptr, nullptr, nullptr);
  return TRUE;
}

static void configure_player_window(FlPluginRegistry* registry) {
  GtkWidget* window =
      gtk_widget_get_toplevel(GTK_WIDGET(FL_VIEW(registry)));
  if (!GTK_IS_WINDOW(window)) return;
  g_autoptr(FlPluginRegistrar) registrar =
      fl_plugin_registry_get_registrar_for_plugin(registry,
                                                  "PlayerWindowBridge");
  g_autoptr(FlStandardMethodCodec) codec = fl_standard_method_codec_new();
  PlayerWindowBridge* bridge = g_new0(PlayerWindowBridge, 1);
  bridge->window = GTK_WINDOW(window);
  bridge->channel = fl_method_channel_new(
      fl_plugin_registrar_get_messenger(registrar), "openplayx/player_window",
      FL_METHOD_CODEC(codec));
  bridge->pip_channel = fl_method_channel_new(
      fl_plugin_registrar_get_messenger(registrar), "openplayx/picture_in_picture",
      FL_METHOD_CODEC(codec));
  fl_method_channel_set_method_call_handler(bridge->pip_channel, pip_window_method_cb, bridge, nullptr);
  fl_method_channel_set_method_call_handler(
      bridge->channel, player_window_method_cb, bridge, nullptr);
  g_object_set_data_full(G_OBJECT(window), "openplayx-player-window", bridge,
                         player_window_bridge_free);
  g_signal_connect(window, "delete-event",
                   G_CALLBACK(player_window_delete_cb), bridge);
}

struct _MyApplication {
  GtkApplication parent_instance;
  char** dart_entrypoint_arguments;
};

G_DEFINE_TYPE(MyApplication, my_application, GTK_TYPE_APPLICATION)

// Called when first Flutter frame received.
static void first_frame_cb(MyApplication* self, FlView* view) {
  gtk_widget_show(gtk_widget_get_toplevel(GTK_WIDGET(view)));
}

// Implements GApplication::activate.
static void my_application_activate(GApplication* application) {
  MyApplication* self = MY_APPLICATION(application);
  GtkWindow* window =
      GTK_WINDOW(gtk_application_window_new(GTK_APPLICATION(application)));

  // Use a header bar when running in GNOME as this is the common style used
  // by applications and is the setup most users will be using (e.g. Ubuntu
  // desktop).
  // If running on X and not using GNOME then just use a traditional title bar
  // in case the window manager does more exotic layout, e.g. tiling.
  // If running on Wayland assume the header bar will work (may need changing
  // if future cases occur).
  gboolean use_header_bar = TRUE;
#ifdef GDK_WINDOWING_X11
  GdkScreen* screen = gtk_window_get_screen(window);
  if (GDK_IS_X11_SCREEN(screen)) {
    const gchar* wm_name = gdk_x11_screen_get_window_manager_name(screen);
    if (g_strcmp0(wm_name, "GNOME Shell") != 0) {
      use_header_bar = FALSE;
    }
  }
#endif
  if (use_header_bar) {
    GtkHeaderBar* header_bar = GTK_HEADER_BAR(gtk_header_bar_new());
    gtk_widget_show(GTK_WIDGET(header_bar));
    gtk_header_bar_set_title(header_bar, "OpenPlayX");
    gtk_header_bar_set_show_close_button(header_bar, TRUE);
    gtk_window_set_titlebar(window, GTK_WIDGET(header_bar));
  } else {
    gtk_window_set_title(window, "OpenPlayX");
  }

  gtk_window_set_default_size(window, 1280, 720);

  g_autoptr(FlDartProject) project = fl_dart_project_new();
  fl_dart_project_set_dart_entrypoint_arguments(
      project, self->dart_entrypoint_arguments);

  FlView* view = fl_view_new(project);
  GdkRGBA background_color;
  // Background defaults to black, override it here if necessary, e.g. #00000000
  // for transparent.
  gdk_rgba_parse(&background_color, "#000000");
  fl_view_set_background_color(view, &background_color);
  gtk_widget_show(GTK_WIDGET(view));
  gtk_container_add(GTK_CONTAINER(window), GTK_WIDGET(view));

  // Show the window when Flutter renders.
  // Requires the view to be realized so we can start rendering.
  g_signal_connect_swapped(view, "first-frame", G_CALLBACK(first_frame_cb),
                           self);
  gtk_widget_realize(GTK_WIDGET(view));

  fl_register_plugins(FL_PLUGIN_REGISTRY(view));
  configure_screen_awake(FL_PLUGIN_REGISTRY(view));

  // Playback opens in its own window with its own engine, which needs the
  // plugins registered and the close bridge.
  desktop_multi_window_plugin_set_window_created_callback(
      [](FlPluginRegistry* registry) {
        fl_register_plugins(registry);
        configure_screen_awake(registry);
        configure_player_window(registry);
      });

  gtk_widget_grab_focus(GTK_WIDGET(view));
}

// Implements GApplication::local_command_line.
static gboolean my_application_local_command_line(GApplication* application,
                                                  gchar*** arguments,
                                                  int* exit_status) {
  MyApplication* self = MY_APPLICATION(application);
  // Strip out the first argument as it is the binary name.
  self->dart_entrypoint_arguments = g_strdupv(*arguments + 1);

  g_autoptr(GError) error = nullptr;
  if (!g_application_register(application, nullptr, &error)) {
    g_warning("Failed to register: %s", error->message);
    *exit_status = 1;
    return TRUE;
  }

  g_application_activate(application);
  *exit_status = 0;

  return TRUE;
}

// Implements GApplication::startup.
static void my_application_startup(GApplication* application) {
  // MyApplication* self = MY_APPLICATION(object);

  // Perform any actions required at application startup.

  G_APPLICATION_CLASS(my_application_parent_class)->startup(application);

  g_autoptr(GInputStream) icon_stream = g_memory_input_stream_new_from_data(
      kOpenPlayXAppIcon, sizeof(kOpenPlayXAppIcon), nullptr);
  g_autoptr(GdkPixbuf) icon =
      gdk_pixbuf_new_from_stream(icon_stream, nullptr, nullptr);
  if (icon != nullptr) gtk_window_set_default_icon(icon);
}

// Implements GApplication::shutdown.
static void my_application_shutdown(GApplication* application) {
  // MyApplication* self = MY_APPLICATION(object);

  // Perform any actions required at application shutdown.

  G_APPLICATION_CLASS(my_application_parent_class)->shutdown(application);
}

// Implements GObject::dispose.
static void my_application_dispose(GObject* object) {
  MyApplication* self = MY_APPLICATION(object);
  g_clear_pointer(&self->dart_entrypoint_arguments, g_strfreev);
  G_OBJECT_CLASS(my_application_parent_class)->dispose(object);
}

static void my_application_class_init(MyApplicationClass* klass) {
  G_APPLICATION_CLASS(klass)->activate = my_application_activate;
  G_APPLICATION_CLASS(klass)->local_command_line =
      my_application_local_command_line;
  G_APPLICATION_CLASS(klass)->startup = my_application_startup;
  G_APPLICATION_CLASS(klass)->shutdown = my_application_shutdown;
  G_OBJECT_CLASS(klass)->dispose = my_application_dispose;
}

static void my_application_init(MyApplication* self) {}

MyApplication* my_application_new() {
  // Set the program name to the application ID, which helps various systems
  // like GTK and desktop environments map this running application to its
  // corresponding .desktop file. This ensures better integration by allowing
  // the application to be recognized beyond its binary name.
  g_set_prgname(APPLICATION_ID);

  return MY_APPLICATION(g_object_new(my_application_get_type(),
                                     "application-id", APPLICATION_ID, "flags",
                                     G_APPLICATION_NON_UNIQUE, nullptr));
}
