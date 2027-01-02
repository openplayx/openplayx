#include "my_application.h"

#include <epoxy/egl.h>
#include <epoxy/gl.h>
#include <flutter_linux/flutter_linux.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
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

// Native full screen (`openplayx/window`) for the main and player windows.
typedef struct {
  GtkWindow* window;
  FlMethodChannel* channel;
  gulong state_handler;
  // Placement before the App requested full screen. GTK only reports the
  // full-screen size afterwards; picture in picture restores this one.
  gboolean has_placement;
  gint x, y, width, height;
  // Picture in picture returned to full screen, so the window manager only
  // knows the small size. Apply the placement once full screen ends.
  gboolean restore_placement;
} WindowFullscreenBridge;

static const gchar kWindowFullscreenKey[] = "openplayx-window-fullscreen";

static gboolean window_is_fullscreen(GtkWindow* window) {
  GdkWindow* native = gtk_widget_get_window(GTK_WIDGET(window));
  return native != nullptr &&
         (gdk_window_get_state(native) & GDK_WINDOW_STATE_FULLSCREEN) != 0;
}

static void window_fullscreen_method_cb(FlMethodChannel*, FlMethodCall* call,
                                        gpointer data) {
  auto* bridge = static_cast<WindowFullscreenBridge*>(data);
  const gchar* method = fl_method_call_get_name(call);
  gboolean fullscreen = window_is_fullscreen(bridge->window);
  if (g_strcmp0(method, "setFullScreen") == 0) {
    FlValue* args = fl_method_call_get_args(call);
    if (!args || fl_value_get_type(args) != FL_VALUE_TYPE_BOOL) {
      fl_method_call_respond_error(call, "invalid_arguments",
                                   "Expected a fullscreen boolean", nullptr,
                                   nullptr);
      return;
    }
    const gboolean wanted = fl_value_get_bool(args);
    if (wanted && !fullscreen) {
      gtk_window_get_position(bridge->window, &bridge->x, &bridge->y);
      gtk_window_get_size(bridge->window, &bridge->width, &bridge->height);
      bridge->has_placement = TRUE;
    }
    // Always forward the request: an opposite one may still be in progress.
    if (wanted) {
      gtk_window_fullscreen(bridge->window);
    } else {
      gtk_window_unfullscreen(bridge->window);
    }
    // The window manager applies it later; `fullScreenChanged` confirms it.
    fullscreen = wanted;
  } else if (g_strcmp0(method, "isFullScreen") != 0) {
    fl_method_call_respond_not_implemented(call, nullptr);
    return;
  }
  g_autoptr(FlValue) value = fl_value_new_bool(fullscreen);
  fl_method_call_respond_success(call, value, nullptr);
}

static gboolean window_fullscreen_state_cb(GtkWidget*,
                                           GdkEventWindowState* event,
                                           gpointer data) {
  auto* bridge = static_cast<WindowFullscreenBridge*>(data);
  if (bridge->restore_placement &&
      (event->changed_mask &
       (GDK_WINDOW_STATE_FULLSCREEN | GDK_WINDOW_STATE_MAXIMIZED)) != 0 &&
      (event->new_window_state &
       (GDK_WINDOW_STATE_FULLSCREEN | GDK_WINDOW_STATE_MAXIMIZED)) == 0) {
    bridge->restore_placement = FALSE;
    gtk_window_resize(bridge->window, bridge->width, bridge->height);
    gtk_window_move(bridge->window, bridge->x, bridge->y);
  }
  if (event->changed_mask & GDK_WINDOW_STATE_FULLSCREEN) {
    g_autoptr(FlValue) value = fl_value_new_bool(
        (event->new_window_state & GDK_WINDOW_STATE_FULLSCREEN) != 0);
    fl_method_channel_invoke_method(bridge->channel, "fullScreenChanged", value,
                                    nullptr, nullptr, nullptr);
  }
  return FALSE;
}

// GTK can emit "destroy" more than once, so releasing has to be repeatable.
static void window_fullscreen_release(WindowFullscreenBridge* bridge) {
  g_clear_signal_handler(&bridge->state_handler, bridge->window);
  if (bridge->channel != nullptr) {
    fl_method_channel_set_method_call_handler(bridge->channel, nullptr, nullptr,
                                              nullptr);
    g_clear_object(&bridge->channel);
  }
}

static void configure_window_fullscreen(GtkWindow* window, FlView* view) {
  auto* bridge = g_new0(WindowFullscreenBridge, 1);
  bridge->window = window;
  g_autoptr(FlStandardMethodCodec) codec = fl_standard_method_codec_new();
  bridge->channel = fl_method_channel_new(
      fl_engine_get_binary_messenger(fl_view_get_engine(view)),
      "openplayx/window", FL_METHOD_CODEC(codec));
  fl_method_channel_set_method_call_handler(
      bridge->channel, window_fullscreen_method_cb, bridge, nullptr);
  bridge->state_handler =
      g_signal_connect(window, "window-state-event",
                       G_CALLBACK(window_fullscreen_state_cb), bridge);
  g_signal_connect_swapped(window, "destroy",
                           G_CALLBACK(window_fullscreen_release), bridge);
  g_object_set_data_full(G_OBJECT(window), kWindowFullscreenKey, bridge, g_free);
}

// On X11, entering full screen or maximizing takes the window through a size
// that still includes its shadow. NVIDIA's driver may keep the buffers of that
// size, and since OpenGL counts from the bottom, the picture then sits too low
// by the height of the shadow until the window leaves that state (OPENP-464).
// Another change of size makes the driver allocate them again.
typedef struct {
  GtkWindow* window;
  gulong state_handler;
  gulong configure_handler;
  guint timer;
  GdkWindow* filtered;
  // The X requests that changed the size and restored it.
  gulong first_request, last_request;
} WindowBufferBridge;

// How long the window has to keep its size before it counts as final.
static const guint kWindowSettledMilliseconds = 100;

#ifdef GDK_WINDOWING_X11
// Keeps GTK from laying out the window for the size it only has in between.
static GdkFilterReturn window_buffer_filter(GdkXEvent* xevent, GdkEvent*,
                                            gpointer data) {
  const auto* bridge = static_cast<WindowBufferBridge*>(data);
  const auto* event = static_cast<XEvent*>(xevent);
  return event->type == ConfigureNotify && !event->xconfigure.send_event &&
                 event->xconfigure.serial >= bridge->first_request &&
                 event->xconfigure.serial <= bridge->last_request
             ? GDK_FILTER_REMOVE
             : GDK_FILTER_CONTINUE;
}
#endif

static void renew_window_buffers(WindowBufferBridge* bridge) {
#ifdef GDK_WINDOWING_X11
  GdkWindow* native = gtk_widget_get_window(GTK_WIDGET(bridge->window));
  if (native == nullptr || !GDK_IS_X11_WINDOW(native)) return;
  // GTK leaves the context it drew with current. Without one, the driver is
  // unknown, and resizing does no harm with others.
  if (gdk_gl_context_get_current() != nullptr) {
    const auto* vendor =
        reinterpret_cast<const gchar*>(glGetString(GL_VENDOR));
    if (vendor != nullptr && strstr(vendor, "NVIDIA") == nullptr) return;
  }
  if (bridge->filtered != native) {
    gdk_window_add_filter(native, window_buffer_filter, bridge);
    bridge->filtered = native;
  }
  GdkDisplay* display = gdk_window_get_display(native);
  Display* xdisplay = gdk_x11_display_get_xdisplay(display);
  const Window xwindow = gdk_x11_window_get_xid(native);
  gdk_x11_display_error_trap_push(display);
  // No one else may resize the window between reading and restoring its size.
  gdk_x11_display_grab(display);
  Window root;
  int x, y;
  unsigned int width, height, border, depth;
  if (XGetGeometry(xdisplay, xwindow, &root, &x, &y, &width, &height, &border,
                   &depth)) {
    // The window manager would refuse another size in this state, so it must not
    // get to see the request.
    XSetWindowAttributes attributes;
    attributes.override_redirect = True;
    XChangeWindowAttributes(xdisplay, xwindow, CWOverrideRedirect, &attributes);
    bridge->first_request = NextRequest(xdisplay);
    XResizeWindow(xdisplay, xwindow, width, height + 1);
    bridge->last_request = NextRequest(xdisplay);
    XResizeWindow(xdisplay, xwindow, width, height);
    attributes.override_redirect = False;
    XChangeWindowAttributes(xdisplay, xwindow, CWOverrideRedirect, &attributes);
  }
  gdk_x11_display_ungrab(display);
  gdk_x11_display_error_trap_pop_ignored(display);
  // A paused video draws no new frame by itself.
  gtk_widget_queue_draw(GTK_WIDGET(bridge->window));
#endif
}

static gboolean window_settled_cb(gpointer data) {
  auto* bridge = static_cast<WindowBufferBridge*>(data);
  bridge->timer = 0;
  renew_window_buffers(bridge);
  return G_SOURCE_REMOVE;
}

static void window_buffer_wait(WindowBufferBridge* bridge) {
  if (bridge->timer != 0) g_source_remove(bridge->timer);
  bridge->timer =
      g_timeout_add(kWindowSettledMilliseconds, window_settled_cb, bridge);
}

static gboolean window_buffer_state_cb(GtkWidget*, GdkEventWindowState* event,
                                       gpointer data) {
  // The states in which GTK draws no shadow.
  const int entered = event->changed_mask & event->new_window_state;
  if (entered & (GDK_WINDOW_STATE_FULLSCREEN | GDK_WINDOW_STATE_MAXIMIZED |
                 GDK_WINDOW_STATE_TILED)) {
    window_buffer_wait(static_cast<WindowBufferBridge*>(data));
  }
  return FALSE;
}

static gboolean window_buffer_configure_cb(GtkWidget*, GdkEventConfigure*,
                                           gpointer data) {
  auto* bridge = static_cast<WindowBufferBridge*>(data);
  if (bridge->timer != 0) window_buffer_wait(bridge);
  return FALSE;
}

static void window_buffer_release(WindowBufferBridge* bridge) {
  g_clear_signal_handler(&bridge->state_handler, bridge->window);
  g_clear_signal_handler(&bridge->configure_handler, bridge->window);
  g_clear_handle_id(&bridge->timer, g_source_remove);
#ifdef GDK_WINDOWING_X11
  if (bridge->filtered != nullptr &&
      bridge->filtered == gtk_widget_get_window(GTK_WIDGET(bridge->window))) {
    gdk_window_remove_filter(bridge->filtered, window_buffer_filter, bridge);
  }
#endif
  bridge->filtered = nullptr;
}

static void configure_window_buffers(GtkWindow* window) {
#ifdef GDK_WINDOWING_X11
  if (!GDK_IS_X11_DISPLAY(gtk_widget_get_display(GTK_WIDGET(window)))) return;
#else
  return;
#endif
  auto* bridge = g_new0(WindowBufferBridge, 1);
  bridge->window = window;
  bridge->state_handler =
      g_signal_connect(window, "window-state-event",
                       G_CALLBACK(window_buffer_state_cb), bridge);
  bridge->configure_handler =
      g_signal_connect(window, "configure-event",
                       G_CALLBACK(window_buffer_configure_cb), bridge);
  g_signal_connect_swapped(window, "destroy", G_CALLBACK(window_buffer_release),
                           bridge);
  g_object_set_data_full(G_OBJECT(window), "openplayx-window-buffers", bridge,
                         g_free);
}

// Videos dropped on the main window (`openplayx/file_drop`).
typedef struct {
  GtkWidget* window;
  FlMethodChannel* channel;
  gulong drop_handler;
} FileDropBridge;

// The path of a file on this computer, or null.
static gchar* local_path_from_uri(const gchar* uri) {
  g_autofree gchar* host = nullptr;
  g_autofree gchar* path = g_filename_from_uri(uri, &host, nullptr);
  if (path == nullptr || !g_utf8_validate(path, -1, nullptr)) return nullptr;
  // Some file managers write this computer's name into the URI.
  if (host != nullptr && *host != '\0' &&
      g_ascii_strcasecmp(host, "localhost") != 0 &&
      g_ascii_strcasecmp(host, g_get_host_name()) != 0) {
    return nullptr;
  }
  return static_cast<gchar*>(g_steal_pointer(&path));
}

static void file_drop_received_cb(GtkWidget*, GdkDragContext*, gint, gint,
                                  GtkSelectionData* selection, guint, guint,
                                  gpointer data) {
  auto* bridge = static_cast<FileDropBridge*>(data);
  g_auto(GStrv) uris = gtk_selection_data_get_uris(selection);
  if (uris == nullptr) return;
  g_autoptr(FlValue) paths = fl_value_new_list();
  for (gchar** uri = uris; *uri != nullptr; ++uri) {
    g_autofree gchar* path = local_path_from_uri(*uri);
    if (path != nullptr) fl_value_append_take(paths, fl_value_new_string(path));
  }
  fl_method_channel_invoke_method(bridge->channel, "open", paths, nullptr,
                                  nullptr, nullptr);
}

static void file_drop_release(FileDropBridge* bridge) {
  g_clear_signal_handler(&bridge->drop_handler, bridge->window);
  g_clear_object(&bridge->channel);
}

static void configure_file_drop(GtkWindow* window, FlView* view) {
  auto* bridge = g_new0(FileDropBridge, 1);
  bridge->window = GTK_WIDGET(window);
  g_autoptr(FlStandardMethodCodec) codec = fl_standard_method_codec_new();
  bridge->channel = fl_method_channel_new(
      fl_engine_get_binary_messenger(fl_view_get_engine(view)),
      "openplayx/file_drop", FL_METHOD_CODEC(codec));
  // GTK accepts the drag, fetches the data and finishes the drop.
  gtk_drag_dest_set(bridge->window, GTK_DEST_DEFAULT_ALL, nullptr, 0,
                    GDK_ACTION_COPY);
  gtk_drag_dest_add_uri_targets(bridge->window);
  bridge->drop_handler =
      g_signal_connect(window, "drag-data-received",
                       G_CALLBACK(file_drop_received_cb), bridge);
  g_signal_connect_swapped(window, "destroy", G_CALLBACK(file_drop_release),
                           bridge);
  g_object_set_data_full(G_OBJECT(window), "openplayx-file-drop", bridge, g_free);
}

// Flutter draws the title bar. An unshown custom title bar keeps GTK's
// client-side frame and resize handles without allocating space above it.
static void remove_title_bar(GtkWindow* window) {
  gtk_window_set_titlebar(window, gtk_box_new(GTK_ORIENTATION_HORIZONTAL, 0));
}

// The title bar that Flutter draws (`openplayx/window_chrome`).
struct WindowChromeBridge {
  GtkWindow* window;
  FlMethodChannel* channel;
  GtkGesture* drag;
  gulong state_handler;
};

static const gchar kWindowChromeKey[] = "openplayx-window-chrome";

// Player windows go while the App runs on, so let go before the view does.
static void window_chrome_release(WindowChromeBridge* bridge) {
  g_clear_signal_handler(&bridge->state_handler, bridge->window);
  g_clear_object(&bridge->drag);
  if (bridge->channel != nullptr) {
    fl_method_channel_set_method_call_handler(bridge->channel, nullptr, nullptr,
                                              nullptr);
    g_clear_object(&bridge->channel);
  }
}

static void window_chrome_start_drag(WindowChromeBridge* bridge) {
  // Observe the pointer in GTK's capture phase, before Flutter handles it.
  // The move needs a live pointer grab on Wayland and root coordinates on X11.
  if (!gtk_gesture_is_active(bridge->drag)) return;
  const GdkEvent* event = gtk_gesture_get_last_event(bridge->drag, nullptr);
  if (!event) return;
  GdkDevice* device = gdk_event_get_device(event);
  GdkWindow* native = gtk_widget_get_window(GTK_WIDGET(bridge->window));
  gdouble x, y;
  if (native && device && gdk_event_get_root_coords(event, &x, &y)) {
    gdk_window_begin_move_drag_for_device(
        native, device, GDK_BUTTON_PRIMARY, static_cast<gint>(x),
        static_cast<gint>(y), gdk_event_get_time(event));
  }
}

static void window_chrome_method_cb(FlMethodChannel*, FlMethodCall* call,
                                    gpointer data) {
  auto* bridge = static_cast<WindowChromeBridge*>(data);
  GtkWindow* window = bridge->window;
  const gchar* method = fl_method_call_get_name(call);
  if (g_strcmp0(method, "isMaximized") == 0) {
    g_autoptr(FlValue) value = fl_value_new_bool(gtk_window_is_maximized(window));
    fl_method_call_respond_success(call, value, nullptr);
    return;
  } else if (g_strcmp0(method, "startDrag") == 0) {
    window_chrome_start_drag(bridge);
  } else if (g_strcmp0(method, "minimize") == 0) {
    gtk_window_iconify(window);
  } else if (g_strcmp0(method, "toggleMaximize") == 0) {
    if (gtk_window_is_maximized(window)) {
      gtk_window_unmaximize(window);
    } else {
      gtk_window_maximize(window);
    }
  } else if (g_strcmp0(method, "close") == 0) {
    gtk_window_close(window);
  } else if (g_strcmp0(method, "present") == 0) {
    // Restores a minimized window as well.
    gtk_window_present(window);
  } else {
    fl_method_call_respond_not_implemented(call, nullptr);
    return;
  }
  fl_method_call_respond_success(call, nullptr, nullptr);
}

static gboolean window_chrome_state_cb(GtkWidget*, GdkEventWindowState* event,
                                       gpointer data) {
  auto* bridge = static_cast<WindowChromeBridge*>(data);
  const struct {
    GdkWindowState mask;
    const gchar* method;
  } changes[] = {
      {GDK_WINDOW_STATE_MAXIMIZED, "maximizedChanged"},
      {GDK_WINDOW_STATE_FULLSCREEN, "fullScreenChanged"},
  };
  for (const auto& change : changes) {
    if (event->changed_mask & change.mask) {
      g_autoptr(FlValue) value =
          fl_value_new_bool((event->new_window_state & change.mask) != 0);
      fl_method_channel_invoke_method(bridge->channel, change.method, value,
                                      nullptr, nullptr, nullptr);
    }
  }
  return FALSE;
}

static void configure_window_chrome(GtkWindow* window, FlView* view) {
  auto* bridge = g_new0(WindowChromeBridge, 1);
  bridge->window = window;
  bridge->drag = gtk_gesture_drag_new(GTK_WIDGET(view));
  gtk_event_controller_set_propagation_phase(
      GTK_EVENT_CONTROLLER(bridge->drag), GTK_PHASE_CAPTURE);
  gtk_gesture_single_set_button(GTK_GESTURE_SINGLE(bridge->drag),
                                GDK_BUTTON_PRIMARY);
  g_autoptr(FlStandardMethodCodec) codec = fl_standard_method_codec_new();
  bridge->channel = fl_method_channel_new(
      fl_engine_get_binary_messenger(fl_view_get_engine(view)),
      "openplayx/window_chrome", FL_METHOD_CODEC(codec));
  fl_method_channel_set_method_call_handler(
      bridge->channel, window_chrome_method_cb, bridge, nullptr);
  bridge->state_handler =
      g_signal_connect(window, "window-state-event",
                       G_CALLBACK(window_chrome_state_cb), bridge);
  g_signal_connect_swapped(window, "destroy", G_CALLBACK(window_chrome_release),
                           bridge);
  g_object_set_data_full(G_OBJECT(window), kWindowChromeKey, bridge, g_free);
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
  gboolean above;
} PlayerWindowBridge;

static void player_window_bridge_free(gpointer data) {
  PlayerWindowBridge* bridge = static_cast<PlayerWindowBridge*>(data);
  g_clear_object(&bridge->channel);
  g_clear_object(&bridge->pip_channel);
  g_free(bridge);
}

static void notify_picture_in_picture(PlayerWindowBridge* bridge) {
  g_autoptr(FlValue) active = fl_value_new_bool(bridge->pip);
  // The title bar first: it would cover the small picture.
  auto* chrome = static_cast<WindowChromeBridge*>(
      g_object_get_data(G_OBJECT(bridge->window), kWindowChromeKey));
  if (chrome->channel != nullptr) {
    fl_method_channel_invoke_method(chrome->channel, "pictureInPictureChanged",
                                    active, nullptr, nullptr, nullptr);
  }
  fl_method_channel_invoke_method(bridge->pip_channel, "changed", active,
                                  nullptr, nullptr, nullptr);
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
      auto* fullscreen = static_cast<WindowFullscreenBridge*>(
          g_object_get_data(G_OBJECT(bridge->window), kWindowFullscreenKey));
      if (fullscreen) {
        fullscreen->restore_placement = FALSE;
        if (bridge->fullscreen && fullscreen->has_placement) {
          bridge->x = fullscreen->x;
          bridge->y = fullscreen->y;
          bridge->width = fullscreen->width;
          bridge->height = fullscreen->height;
        }
      }
      bridge->above = (state & GDK_WINDOW_STATE_ABOVE) != 0;
      bridge->pip = TRUE;
      gtk_window_unfullscreen(bridge->window);
      gtk_window_unmaximize(bridge->window);
      gtk_window_set_keep_above(bridge->window, TRUE);
      double ratio = 16.0 / 9.0;
      FlValue* args = fl_method_call_get_args(call);
      FlValue* value = args && fl_value_get_type(args) == FL_VALUE_TYPE_MAP
          ? fl_value_lookup_string(args, "aspectRatio") : nullptr;
      if (value && fl_value_get_type(value) == FL_VALUE_TYPE_FLOAT) ratio = fl_value_get_float(value);
      if (!(ratio >= 1.0 / 2.39 && ratio <= 2.39)) ratio = 16.0 / 9.0;
      gtk_window_resize(bridge->window, 420, static_cast<int>(420 / ratio));
      notify_picture_in_picture(bridge);
    }
    g_autoptr(FlValue) accepted = fl_value_new_bool(TRUE);
    response = FL_METHOD_RESPONSE(fl_method_success_response_new(accepted));
  } else if (g_strcmp0(method, "exit") == 0) {
    if (bridge->pip) {
      bridge->pip = FALSE;
      gtk_window_set_keep_above(bridge->window, bridge->above);
      gtk_window_resize(bridge->window, bridge->width, bridge->height);
      gtk_window_move(bridge->window, bridge->x, bridge->y);
      if (bridge->maximized) gtk_window_maximize(bridge->window);
      if (bridge->fullscreen) {
        auto* fullscreen = static_cast<WindowFullscreenBridge*>(
            g_object_get_data(G_OBJECT(bridge->window), kWindowFullscreenKey));
        if (fullscreen && fullscreen->has_placement) {
          fullscreen->restore_placement = TRUE;
        }
        gtk_window_fullscreen(bridge->window);
      }
      notify_picture_in_picture(bridge);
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
  // desktop_multi_window gives the window a header bar on GNOME and Wayland.
  remove_title_bar(GTK_WINDOW(window));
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
  configure_window_chrome(GTK_WINDOW(window), FL_VIEW(registry));
  configure_window_fullscreen(GTK_WINDOW(window), FL_VIEW(registry));
  configure_window_buffers(GTK_WINDOW(window));
}

// Player windows have an engine of their own and come and go while the main
// window keeps drawing. Until Flutter's stable release has the fixes for
// flutter/flutter#193742, #194399 and #196709, the runner makes up for what
// closing one does to the others. All of this can go once it does.

// Leaves no OpenGL context current on the GTK thread. On X11, GTK draws with GLX
// and Flutter sets up and frees its compositor with EGL. While a context of one
// is current, the other cannot make its own current: with EGL the new window
// stays black, and GLX raises an X error (BadAccess), for which GDK ends the
// program.
static void release_gl_context() {
  if (gdk_gl_context_get_current() != nullptr) gdk_gl_context_clear_current();
  if (eglGetCurrentContext() != EGL_NO_CONTEXT) {
    eglMakeCurrent(eglGetCurrentDisplay(), EGL_NO_SURFACE, EGL_NO_SURFACE,
                   EGL_NO_CONTEXT);
  }
}

// A player window exists, but has neither a native window nor a view yet.
static void window_added_cb(GtkApplication*, GtkWindow* window, gpointer) {
  release_gl_context();
  // GTK can add its client-side frame only now. Later it would recreate the
  // native window, which starts the engine a second time.
  if (GTK_IS_APPLICATION_WINDOW(window)) remove_title_bar(window);
}

// Flutter calls EGL through libepoxy's function pointers, which leaves a place
// to correct two calls.

// Closing an engine terminates the EGL display, which all windows share: the
// main window's picture then freezes.
static EGLBoolean keep_egl_display(EGLDisplay) { return EGL_TRUE; }

// It also destroys contexts that are still current, and on X11 NVIDIA's driver
// crashes when the last context of an engine goes, current or not. There they
// are kept, which costs about 85 MB of video memory per closed player window.
static gboolean must_keep_egl_contexts(EGLDisplay display) {
#ifdef GDK_WINDOWING_X11
  return GDK_IS_X11_DISPLAY(gdk_display_get_default()) &&
         g_strcmp0(eglQueryString(display, EGL_VENDOR), "NVIDIA") == 0;
#else
  return FALSE;
#endif
}

// When the App ends, the driver would still destroy the contexts kept, and crash
// then. Exit handlers run last to first, so this one comes before the driver's.
static void exit_without_driver(int status, void*) {
  fflush(nullptr);
  _exit(status);
}

static EGLBoolean release_and_destroy_egl_context(EGLDisplay display,
                                                  EGLContext context) {
  // Not libepoxy's own function: it would call this one again.
  static const auto destroy = reinterpret_cast<PFNEGLDESTROYCONTEXTPROC>(
      eglGetProcAddress("eglDestroyContext"));
  if (context != EGL_NO_CONTEXT && context == eglGetCurrentContext()) {
    eglMakeCurrent(display, EGL_NO_SURFACE, EGL_NO_SURFACE, EGL_NO_CONTEXT);
  }
  if (destroy == nullptr) return EGL_TRUE;
  if (must_keep_egl_contexts(display)) {
    static const int registered = on_exit(exit_without_driver, nullptr);
    (void)registered;
    return EGL_TRUE;
  }
  return destroy(display, context);
}

static void correct_egl_calls() {
  eglTerminate = keep_egl_display;
  eglDestroyContext = release_and_destroy_egl_context;
}

static void release_gl_context_after(gpointer) {
  // The last reference may also be dropped by Flutter's raster thread, which
  // manages its own context.
  if (g_main_context_is_owner(g_main_context_default())) release_gl_context();
}

static void release_gl_context_with_widget(GtkWidget* widget, gpointer) {
  g_object_set_data_full(G_OBJECT(widget), "openplayx-gl-release", widget,
                         release_gl_context_after);
  if (GTK_IS_CONTAINER(widget)) {
    gtk_container_forall(GTK_CONTAINER(widget), release_gl_context_with_widget,
                         nullptr);
  }
}

// Closing a window leaves an EGL context current twice: when Flutter frees the
// compositor with its renderer, a widget inside the view, and some time later
// with the engine. Object data is freed right after either.
static void configure_gl_release(FlPluginRegistry* registry) {
  FlView* view = FL_VIEW(registry);
  release_gl_context_with_widget(GTK_WIDGET(view), nullptr);
  g_object_set_data_full(G_OBJECT(fl_view_get_engine(view)),
                         "openplayx-gl-release", view,
                         release_gl_context_after);
  // Freeing the compositor needs EGL.
  g_signal_connect(gtk_widget_get_toplevel(GTK_WIDGET(view)), "destroy",
                   G_CALLBACK(release_gl_context), nullptr);
}

// Flutter's task runner runs an engine's tasks on the GTK thread, from a timer.
// When another thread posts a task just as that timer fires, the runner loses
// track of the new timer, which then fires after the engine and its runner are
// gone and crashes the App (#193742). The runner can also be freed while its own
// timer is still using it.
static void (*flutter_dispose_task_runner)(GObject*) = nullptr;
static GObject* task_runner_to_free = nullptr;

static gboolean free_task_runner(gpointer runner) {
  task_runner_to_free = G_OBJECT(runner);
  g_object_unref(runner);
  task_runner_to_free = nullptr;
  return G_SOURCE_REMOVE;
}

static void dispose_task_runner(GObject* runner) {
  // Wait until the GTK thread is idle, when none of its timers is running. Any
  // that fires before finds the engine gone and does nothing.
  if (runner != task_runner_to_free) {
    g_idle_add(free_task_runner, g_object_ref(runner));
    return;
  }
  flutter_dispose_task_runner(runner);
  while (GSource* timer =
             g_main_context_find_source_by_user_data(nullptr, runner)) {
    g_source_destroy(timer);
  }
}

// Flutter registers the type with its first engine.
static void correct_task_runner() {
  const GType type = g_type_from_name("FlTaskRunner");
  if (type == 0 || flutter_dispose_task_runner != nullptr) return;
  auto* object_class = G_OBJECT_CLASS(g_type_class_ref(type));
  flutter_dispose_task_runner = object_class->dispose;
  object_class->dispose = dispose_task_runner;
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

  gtk_window_set_title(window, "OpenPlayX");
  remove_title_bar(window);

  gtk_window_set_default_size(window, 1280, 720);

  g_autoptr(FlDartProject) project = fl_dart_project_new();
  fl_dart_project_set_dart_entrypoint_arguments(
      project, self->dart_entrypoint_arguments);

  FlView* view = fl_view_new(project);
  correct_task_runner();
  GdkRGBA background_color;
  // Background defaults to black, override it here if necessary, e.g. #00000000
  // for transparent.
  gdk_rgba_parse(&background_color, "#000000");
  fl_view_set_background_color(view, &background_color);
  gtk_widget_show(GTK_WIDGET(view));
  gtk_container_add(GTK_CONTAINER(window), GTK_WIDGET(view));
  configure_window_chrome(window, view);
  configure_window_fullscreen(window, view);
  configure_window_buffers(window);
  configure_file_drop(window, view);

  // Show the window when Flutter renders.
  // Requires the view to be realized so we can start rendering.
  g_signal_connect_swapped(view, "first-frame", G_CALLBACK(first_frame_cb),
                           self);
  gtk_widget_realize(GTK_WIDGET(view));

  fl_register_plugins(FL_PLUGIN_REGISTRY(view));
  configure_screen_awake(FL_PLUGIN_REGISTRY(view));

  // Playback opens in its own window with its own engine, which needs the
  // plugins registered and the close bridge. Before that, its compositor is set
  // up with EGL as soon as it gets a view.
  g_signal_connect(application, "window-added", G_CALLBACK(window_added_cb),
                   nullptr);
  desktop_multi_window_plugin_set_window_created_callback(
      [](FlPluginRegistry* registry) {
        fl_register_plugins(registry);
        configure_screen_awake(registry);
        configure_player_window(registry);
        configure_gl_release(registry);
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

  correct_egl_calls();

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
