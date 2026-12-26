#include "flutter_window.h"

#include <commctrl.h>
#include <dwmapi.h>
#include <shellapi.h>
#include <flutter/standard_method_codec.h>

#include <map>
#include <memory>
#include <optional>
#include <string>

#include "desktop_multi_window/desktop_multi_window_plugin.h"
#include "flutter/generated_plugin_registrant.h"
#include "utils.h"

#pragma comment(lib, "shell32.lib")

namespace {

#ifndef DWMWA_USE_IMMERSIVE_DARK_MODE
#define DWMWA_USE_IMMERSIVE_DARK_MODE 20
#endif
// Windows 11 only; earlier versions fail the query.
#ifndef DWMWA_VISIBLE_FRAME_BORDER_THICKNESS
#define DWMWA_VISIBLE_FRAME_BORDER_THICKNESS 37
#endif

// Width, in logical pixels, of the buttons in windows_window_chrome.dart.
constexpr int kCaptionButtonsWidth = 3 * 46;

int ResizeFrameHeight(HWND hwnd) {
  const UINT dpi = GetDpiForWindow(hwnd);
  return GetSystemMetricsForDpi(SM_CYFRAME, dpi) +
         GetSystemMetricsForDpi(SM_CXPADDEDBORDER, dpi);
}

// The App covers the top resize border, so its upper edge has to resize the
// window. Returns HTCLIENT where the App handles the mouse itself.
LRESULT TopEdgeHitTest(HWND hwnd, LPARAM lparam) {
  if (IsZoomed(hwnd) || !(GetWindowLongPtr(hwnd, GWL_STYLE) & WS_THICKFRAME)) {
    return HTCLIENT;
  }
  POINT point = {static_cast<short>(LOWORD(lparam)),
                 static_cast<short>(HIWORD(lparam))};
  ScreenToClient(hwnd, &point);
  RECT client;
  GetClientRect(hwnd, &client);
  const int edge = ResizeFrameHeight(hwnd);
  const int buttons =
      MulDiv(kCaptionButtonsWidth, GetDpiForWindow(hwnd), 96);
  if (point.y < 0 || point.y >= edge || point.x < 0 ||
      point.x >= client.right - buttons) {
    return HTCLIENT;
  }
  return point.x < edge ? HTTOPLEFT : HTTOP;
}

// The Flutter view fills the client area and would otherwise keep the mouse.
LRESULT CALLBACK ViewProc(HWND view, UINT message, WPARAM wparam, LPARAM lparam,
                          UINT_PTR id, DWORD_PTR) {
  if (message == WM_NCHITTEST &&
      TopEdgeHitTest(GetAncestor(view, GA_ROOT), lparam) != HTCLIENT) {
    return HTTRANSPARENT;
  }
  if (message == WM_NCDESTROY) RemoveWindowSubclass(view, ViewProc, id);
  return DefSubclassProc(view, message, wparam, lparam);
}

constexpr UINT kFullscreenWindowFlags =
    SWP_FRAMECHANGED | SWP_NOZORDER | SWP_NOOWNERZORDER | SWP_NOACTIVATE;

// Power requests are handle scoped, unlike SetThreadExecutionState, whose
// shared UI-thread state lets one player accidentally release another's lock.
struct ScreenAwakeBridge {
  HANDLE request = INVALID_HANDLE_VALUE;
  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>> identity_channel;
  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>> channel;

  void Release() {
    if (request == INVALID_HANDLE_VALUE) return;
    PowerClearRequest(request, PowerRequestDisplayRequired);
    PowerClearRequest(request, PowerRequestSystemRequired);
    CloseHandle(request);
    request = INVALID_HANDLE_VALUE;
  }
  ~ScreenAwakeBridge() { Release(); }
};

std::map<HWND, std::unique_ptr<ScreenAwakeBridge>> g_screen_awake;

void ConfigureScreenAwake(flutter::FlutterViewController* controller) {
  HWND window = GetAncestor(controller->view()->GetNativeWindow(), GA_ROOT);
  if (!window || g_screen_awake.count(window)) return;
  auto bridge = std::make_unique<ScreenAwakeBridge>();
  bridge->channel = std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
      controller->engine()->messenger(), "openplayx/screen_awake",
      &flutter::StandardMethodCodec::GetInstance());
  bridge->identity_channel = std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
      controller->engine()->messenger(), "openplayx/device_identity",
      &flutter::StandardMethodCodec::GetInstance());
  bridge->identity_channel->SetMethodCallHandler(
      [](const flutter::MethodCall<flutter::EncodableValue>& call,
         std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result) {
        if (call.method_name() != "getId") { result->NotImplemented(); return; }
        char guid[256] = {};
        DWORD size = sizeof(guid);
        const LSTATUS status = RegGetValueA(HKEY_LOCAL_MACHINE,
            "SOFTWARE\\Microsoft\\Cryptography", "MachineGuid",
            RRF_RT_REG_SZ | RRF_SUBKEY_WOW6464KEY, nullptr, guid, &size);
        if (status != ERROR_SUCCESS) { result->Success(); return; }
        result->Success(flutter::EncodableValue(std::string(guid)));
      });
  auto* raw = bridge.get();
  bridge->channel->SetMethodCallHandler(
      [raw](const flutter::MethodCall<flutter::EncodableValue>& call,
            std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result) {
        if (call.method_name() != "setEnabled") { result->NotImplemented(); return; }
        const auto* enabled = call.arguments() ? std::get_if<bool>(call.arguments()) : nullptr;
        if (!enabled) { result->Error("invalid_arguments", "Expected a boolean"); return; }
        if (!*enabled) {
          raw->Release();
        } else if (raw->request == INVALID_HANDLE_VALUE) {
          wchar_t reason[] = L"OpenPlayX video playback";
          REASON_CONTEXT context = {};
          context.Version = POWER_REQUEST_CONTEXT_VERSION;
          context.Flags = POWER_REQUEST_CONTEXT_SIMPLE_STRING;
          context.Reason.SimpleReasonString = reason;
          raw->request = PowerCreateRequest(&context);
          if (raw->request == INVALID_HANDLE_VALUE ||
              !PowerSetRequest(raw->request, PowerRequestSystemRequired) ||
              !PowerSetRequest(raw->request, PowerRequestDisplayRequired)) {
            raw->Release();
            result->Error("wake_lock_failed", "Unable to inhibit display sleep");
            return;
          }
        }
        result->Success();
      });
  g_screen_awake[window] = std::move(bridge);
}

// Per player window: holds back a native close (title-bar button, Alt+F4)
// until Dart stopped playback, then lets the `close` call through.
struct PlayerWindowBridge {
  WNDPROC original = nullptr;
  bool confirmed = false;
  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>> channel;
  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>> pip_channel;
  bool pip = false;
  LONG_PTR saved_style = 0;
  bool saved_topmost = false;
  WINDOWPLACEMENT saved_placement = {sizeof(WINDOWPLACEMENT)};
};

std::map<HWND, std::unique_ptr<PlayerWindowBridge>> g_player_windows;

LRESULT CALLBACK PlayerWindowProc(HWND hwnd, UINT message, WPARAM wparam,
                                  LPARAM lparam) {
  auto found = g_player_windows.find(hwnd);
  if (found == g_player_windows.end()) {
    return DefWindowProc(hwnd, message, wparam, lparam);
  }
  PlayerWindowBridge* bridge = found->second.get();
  WNDPROC original = bridge->original;
  if (bridge->pip && message == WM_GETMINMAXINFO) {
    auto* limits = reinterpret_cast<MINMAXINFO*>(lparam);
    limits->ptMinTrackSize = {240, 135};
    return 0;
  }
  if (bridge->pip && message == WM_NCHITTEST) {
    const LRESULT hit = CallWindowProc(original, hwnd, message, wparam, lparam);
    POINT point = {static_cast<short>(LOWORD(lparam)),
                   static_cast<short>(HIWORD(lparam))};
    ScreenToClient(hwnd, &point);
    RECT client;
    GetClientRect(hwnd, &client);
    if (hit == HTCLIENT && point.y < 24 && point.x < client.right - 60) {
      return HTCAPTION;
    }
    return hit;
  }
  if (message == WM_CLOSE && !bridge->confirmed) {
    bridge->channel->InvokeMethod("windowClosing", nullptr);
    return 0;
  }
  if (message == WM_NCDESTROY) {
    g_screen_awake.erase(hwnd);
    SetWindowLongPtr(hwnd, GWLP_WNDPROC, reinterpret_cast<LONG_PTR>(original));
    g_player_windows.erase(found);
  }
  return CallWindowProc(original, hwnd, message, wparam, lparam);
}

void ConfigurePlayerWindow(flutter::FlutterViewController* controller) {
  HWND top = GetAncestor(controller->view()->GetNativeWindow(), GA_ROOT);
  if (!top || g_player_windows.count(top)) return;
  auto bridge = std::make_unique<PlayerWindowBridge>();
  bridge->channel =
      std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
          controller->engine()->messenger(), "openplayx/player_window",
          &flutter::StandardMethodCodec::GetInstance());
  PlayerWindowBridge* raw = bridge.get();
  bridge->pip_channel =
      std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
          controller->engine()->messenger(), "openplayx/picture_in_picture",
          &flutter::StandardMethodCodec::GetInstance());
  bridge->pip_channel->SetMethodCallHandler(
      [top, raw](const flutter::MethodCall<flutter::EncodableValue>& call,
                 std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result) {
        if (call.method_name() == "isSupported") {
          result->Success(flutter::EncodableValue(true));
        } else if (call.method_name() == "enter") {
          if (!raw->pip) {
            GetWindowPlacement(top, &raw->saved_placement);
            raw->saved_style = GetWindowLongPtr(top, GWL_STYLE);
            raw->saved_topmost = (GetWindowLongPtr(top, GWL_EXSTYLE) & WS_EX_TOPMOST) != 0;
            raw->pip = true;
            ShowWindow(top, SW_RESTORE);
            SetWindowLongPtr(top, GWL_STYLE,
                (raw->saved_style & ~(WS_CAPTION | WS_MAXIMIZEBOX | WS_MINIMIZEBOX)) | WS_THICKFRAME);
            MONITORINFO monitor = {sizeof(MONITORINFO)};
            GetMonitorInfo(MonitorFromWindow(top, MONITOR_DEFAULTTONEAREST), &monitor);
            double ratio = 16.0 / 9.0;
            const auto* args = std::get_if<flutter::EncodableMap>(call.arguments());
            if (args) {
              const auto found = args->find(flutter::EncodableValue("aspectRatio"));
              if (found != args->end()) {
                if (const auto* value = std::get_if<double>(&found->second)) ratio = *value;
              }
            }
            if (!(ratio >= 1.0 / 2.39 && ratio <= 2.39)) ratio = 16.0 / 9.0;
            const int width = 420;
            const int height = static_cast<int>(width / ratio);
            SetWindowPos(top, HWND_TOPMOST, monitor.rcWork.right - width - 20,
                         monitor.rcWork.bottom - height - 20, width, height,
                         SWP_FRAMECHANGED | SWP_SHOWWINDOW);
            raw->pip_channel->InvokeMethod("changed", std::make_unique<flutter::EncodableValue>(true));
          }
          result->Success(flutter::EncodableValue(true));
        } else if (call.method_name() == "exit") {
          if (raw->pip) {
            raw->pip = false;
            SetWindowLongPtr(top, GWL_STYLE, raw->saved_style);
            SetWindowPlacement(top, &raw->saved_placement);
            SetWindowPos(top, raw->saved_topmost ? HWND_TOPMOST : HWND_NOTOPMOST,
                         0, 0, 0, 0, SWP_NOMOVE | SWP_NOSIZE | SWP_FRAMECHANGED);
            raw->pip_channel->InvokeMethod("changed", std::make_unique<flutter::EncodableValue>(false));
          }
          result->Success();
        } else {
          result->NotImplemented();
        }
      });
  bridge->channel->SetMethodCallHandler(
      [top, raw](const flutter::MethodCall<flutter::EncodableValue>& call,
                 std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>>
                     result) {
        if (call.method_name() == "close") {
          raw->confirmed = true;
          PostMessage(top, WM_CLOSE, 0, 0);
          result->Success();
        } else {
          result->NotImplemented();
        }
      });
  bridge->original = reinterpret_cast<WNDPROC>(SetWindowLongPtr(
      top, GWLP_WNDPROC, reinterpret_cast<LONG_PTR>(PlayerWindowProc)));
  g_player_windows[top] = std::move(bridge);
}

}  // namespace

namespace {

LRESULT CALLBACK FileDropProc(HWND window, UINT message, WPARAM wparam,
                              LPARAM lparam, UINT_PTR id, DWORD_PTR data) {
  if (message == WM_DROPFILES) {
    auto drop = reinterpret_cast<HDROP>(wparam);
    flutter::EncodableList paths;
    const UINT count = DragQueryFileW(drop, 0xFFFFFFFF, nullptr, 0);
    for (UINT i = 0; i < count; ++i) {
      const UINT length = DragQueryFileW(drop, i, nullptr, 0);
      if (!length) continue;
      std::wstring path(length + 1, L'\0');
      if (DragQueryFileW(drop, i, path.data(), length + 1)) {
        paths.emplace_back(Utf8FromUtf16(path.c_str()));
      }
    }
    DragFinish(drop);
    auto* messenger = reinterpret_cast<flutter::BinaryMessenger*>(data);
    flutter::MethodChannel<flutter::EncodableValue> channel(
        messenger, "openplayx/file_drop",
        &flutter::StandardMethodCodec::GetInstance());
    channel.InvokeMethod("open", std::make_unique<flutter::EncodableValue>(
                                     std::move(paths)));
    return 0;
  }
  if (message == WM_NCDESTROY) RemoveWindowSubclass(window, FileDropProc, id);
  return DefSubclassProc(window, message, wparam, lparam);
}

}  // namespace

FlutterWindow::FlutterWindow(const flutter::DartProject& project)
    : project_(project) {}

FlutterWindow::~FlutterWindow() {}

bool FlutterWindow::OnCreate() {
  if (!Win32Window::OnCreate()) {
    return false;
  }

  const HWND hwnd = GetHandle();
  SetWindowPos(hwnd, nullptr, 0, 0, 0, 0,
               SWP_FRAMECHANGED | SWP_NOMOVE | SWP_NOSIZE | SWP_NOZORDER |
                   SWP_NOACTIVATE);
  RECT frame = GetClientArea();

  // The size here must match the window dimensions to avoid unnecessary surface
  // creation / destruction in the startup path.
  flutter_controller_ = std::make_unique<flutter::FlutterViewController>(
      frame.right - frame.left, frame.bottom - frame.top, project_);
  // Ensure that basic setup of the controller was successful.
  if (!flutter_controller_->engine() || !flutter_controller_->view()) {
    return false;
  }
  RegisterPlugins(flutter_controller_->engine());
  chrome_channel_ =
      std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
          flutter_controller_->engine()->messenger(), "openplayx/window_chrome",
          &flutter::StandardMethodCodec::GetInstance());
  chrome_channel_->SetMethodCallHandler(
      [this, hwnd](const auto& call, auto result) {
        const auto& method = call.method_name();
        if (method == "isMaximized") {
          result->Success(flutter::EncodableValue(IsZoomed(hwnd) != FALSE));
          return;
        }
        if (method == "setDarkFrame") {
          const auto* dark =
              call.arguments() ? std::get_if<bool>(call.arguments()) : nullptr;
          if (!dark) {
            result->Error("invalid_arguments", "Expected a dark boolean");
            return;
          }
          frame_dark_ = *dark;
          ApplyFrameTheme();
        } else if (method == "startDrag") {
          POINT cursor;
          if (GetCursorPos(&cursor)) {
            ReleaseCapture();
            PostMessage(hwnd, WM_NCLBUTTONDOWN, HTCAPTION,
                        MAKELPARAM(cursor.x, cursor.y));
          }
        } else if (method == "minimize") {
          PostMessage(hwnd, WM_SYSCOMMAND, SC_MINIMIZE, 0);
        } else if (method == "toggleMaximize") {
          PostMessage(hwnd, WM_SYSCOMMAND,
                      IsZoomed(hwnd) ? SC_RESTORE : SC_MAXIMIZE, 0);
        } else if (method == "close") {
          PostMessage(hwnd, WM_CLOSE, 0, 0);
        } else {
          result->NotImplemented();
          return;
        }
        result->Success();
      });
  fullscreen_channel_ =
      std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
          flutter_controller_->engine()->messenger(), "openplayx/window",
          &flutter::StandardMethodCodec::GetInstance());
  fullscreen_channel_->SetMethodCallHandler(
      [this](const auto& call, auto result) {
        if (call.method_name() == "setFullScreen") {
          const auto* fullscreen =
              call.arguments() ? std::get_if<bool>(call.arguments()) : nullptr;
          if (!fullscreen) {
            result->Error("invalid_arguments", "Expected a fullscreen boolean");
            return;
          }
          SetFullscreen(*fullscreen);
        } else if (call.method_name() != "isFullScreen") {
          result->NotImplemented();
          return;
        }
        result->Success(flutter::EncodableValue(fullscreen_));
      });
  // Playback opens in its own window with its own engine, which needs the
  // plugins registered and the close bridge.
  DesktopMultiWindowSetWindowCreatedCallback([](void* controller) {
    auto* view_controller =
        reinterpret_cast<flutter::FlutterViewController*>(controller);
    RegisterPlugins(view_controller->engine());
    ConfigureScreenAwake(view_controller);
    ConfigurePlayerWindow(view_controller);
  });
  SetChildContent(flutter_controller_->view()->GetNativeWindow());
  SetWindowSubclass(flutter_controller_->view()->GetNativeWindow(), ViewProc, 1,
                    0);
  HWND view = flutter_controller_->view()->GetNativeWindow();
  if (SetWindowSubclass(view, FileDropProc, 2, reinterpret_cast<DWORD_PTR>(
          flutter_controller_->engine()->messenger()))) {
    DragAcceptFiles(view, TRUE);
  }
  ConfigureScreenAwake(flutter_controller_.get());

  flutter_controller_->engine()->SetNextFrameCallback([&]() {
    this->Show();
  });

  // Flutter can complete the first frame before the "show window" callback is
  // registered. The following call ensures a frame is pending to ensure the
  // window is shown. It is a no-op if the first frame hasn't completed yet.
  flutter_controller_->ForceRedraw();

  return true;
}

void FlutterWindow::SetFullscreen(bool fullscreen) {
  if (fullscreen_ == fullscreen) {
    return;
  }

  // Changing the style and the placement resizes the window more than once.
  // The Flutter engine can miss a resize that arrives while it still replaces
  // the surface for the one before, and then stretches a small surface over
  // the whole screen. So the view gets the final size only.
  changing_fullscreen_ = true;
  if (fullscreen) {
    EnterFullscreen();
  } else {
    RestoreWindowPlacement();
  }
  changing_fullscreen_ = false;
  const RECT client = GetClientArea();
  MoveWindow(flutter_controller_->view()->GetNativeWindow(), client.left,
             client.top, client.right - client.left,
             client.bottom - client.top, TRUE);
  if (fullscreen_ != fullscreen) {
    return;
  }

  fullscreen_channel_->InvokeMethod(
      "fullScreenChanged",
      std::make_unique<flutter::EncodableValue>(fullscreen_));
  chrome_channel_->InvokeMethod(
      "fullScreenChanged",
      std::make_unique<flutter::EncodableValue>(fullscreen_));
}

void FlutterWindow::EnterFullscreen() {
  const HWND hwnd = GetHandle();
  MONITORINFO monitor = {sizeof(MONITORINFO)};
  if (!GetMonitorInfo(MonitorFromWindow(hwnd, MONITOR_DEFAULTTONEAREST),
                      &monitor) ||
      !GetWindowPlacement(hwnd, &windowed_placement_)) {
    return;
  }

  // Drop the maximized state with the frame instead of restoring the window
  // first, which would show it at its small size. The saved placement
  // maximizes it again.
  windowed_style_ = GetWindowLongPtr(hwnd, GWL_STYLE) & ~WS_MAXIMIZE;
  constexpr LONG_PTR kWindowFrame = WS_OVERLAPPEDWINDOW;
  if (!SetWindowLongPtr(hwnd, GWL_STYLE,
                        (windowed_style_ & ~kWindowFrame) | WS_POPUP)) {
    RestoreWindowPlacement();
    return;
  }

  fullscreen_ = true;
  const RECT& bounds = monitor.rcMonitor;
  if (!SetWindowPos(hwnd, nullptr, bounds.left, bounds.top,
                    bounds.right - bounds.left, bounds.bottom - bounds.top,
                    kFullscreenWindowFlags)) {
    RestoreWindowPlacement();
  }
}

void FlutterWindow::RestoreWindowPlacement() {
  const HWND hwnd = GetHandle();
  fullscreen_ = false;
  SetWindowLongPtr(hwnd, GWL_STYLE, windowed_style_);
  SetWindowPlacement(hwnd, &windowed_placement_);
  SetWindowPos(hwnd, nullptr, 0, 0, 0, 0,
               kFullscreenWindowFlags | SWP_NOMOVE | SWP_NOSIZE);
}

void FlutterWindow::ApplyFrameTheme() {
  if (!frame_dark_) return;
  const BOOL dark = *frame_dark_;
  DwmSetWindowAttribute(GetHandle(), DWMWA_USE_IMMERSIVE_DARK_MODE, &dark,
                        sizeof(dark));
}

void FlutterWindow::OnDestroy() {
  g_screen_awake.erase(GetHandle());
  fullscreen_channel_.reset();
  chrome_channel_.reset();
  fullscreen_ = false;
  if (flutter_controller_) {
    HWND view = flutter_controller_->view()->GetNativeWindow();
    DragAcceptFiles(view, FALSE);
    RemoveWindowSubclass(view, FileDropProc, 2);
    flutter_controller_ = nullptr;
  }

  Win32Window::OnDestroy();
}

LRESULT
FlutterWindow::MessageHandler(HWND hwnd, UINT const message,
                              WPARAM const wparam,
                              LPARAM const lparam) noexcept {
  if (message == WM_NCCALCSIZE) {
    if (fullscreen_) {
      return 0;
    }
    RECT* client = wparam ? &reinterpret_cast<NCCALCSIZE_PARAMS*>(lparam)->rgrc[0]
                         : reinterpret_cast<RECT*>(lparam);
    const RECT outer = *client;
    DefWindowProc(hwnd, message, wparam, lparam);
    // Keep the system's resize insets at the sides and bottom, and give the
    // App everything above: the system would paint a plain strip there. A
    // maximized window extends past the screen by its frame.
    if (IsZoomed(hwnd)) {
      client->top = outer.top + ResizeFrameHeight(hwnd);
    } else {
      // Windows 10 draws its one-pixel outline inside the window.
      UINT outline = 0;
      const bool windows11 = SUCCEEDED(
          DwmGetWindowAttribute(hwnd, DWMWA_VISIBLE_FRAME_BORDER_THICKNESS,
                                &outline, sizeof(outline)));
      client->top = outer.top + (windows11 ? 0 : 1);
    }
    return 0;
  }
  if (message == WM_NCHITTEST) {
    const LRESULT hit = TopEdgeHitTest(hwnd, lparam);
    if (hit != HTCLIENT) return hit;
  }
  if (message == WM_SIZE && chrome_channel_) {
    const bool maximized = IsZoomed(hwnd) != FALSE;
    if (maximized_ != maximized) {
      maximized_ = maximized;
      chrome_channel_->InvokeMethod(
          "maximizedChanged",
          std::make_unique<flutter::EncodableValue>(maximized_));
    }
  }
  // Give Flutter, including plugins, an opportunity to handle window messages.
  if (flutter_controller_) {
    std::optional<LRESULT> result =
        flutter_controller_->HandleTopLevelWindowProc(hwnd, message, wparam,
                                                      lparam);
    if (result) {
      return *result;
    }
  }

  switch (message) {
    case WM_FONTCHANGE:
      flutter_controller_->engine()->ReloadSystemFonts();
      break;
  }

  // The base class would resize the view; SetFullscreen does it at the end.
  if (message == WM_SIZE && changing_fullscreen_) {
    return 0;
  }

  const LRESULT result =
      Win32Window::MessageHandler(hwnd, message, wparam, lparam);
  if (message == WM_DWMCOLORIZATIONCOLORCHANGED) {
    // The base class has just reapplied the system theme.
    ApplyFrameTheme();
  }
  return result;
}
