#include "flutter_window.h"

#include <flutter/method_channel.h>
#include <flutter/standard_method_codec.h>

#include <map>
#include <memory>
#include <optional>
#include <string>

#include "desktop_multi_window/desktop_multi_window_plugin.h"
#include "flutter/generated_plugin_registrant.h"

namespace {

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

FlutterWindow::FlutterWindow(const flutter::DartProject& project)
    : project_(project) {}

FlutterWindow::~FlutterWindow() {}

bool FlutterWindow::OnCreate() {
  if (!Win32Window::OnCreate()) {
    return false;
  }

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

void FlutterWindow::OnDestroy() {
  g_screen_awake.erase(GetHandle());
  if (flutter_controller_) {
    flutter_controller_ = nullptr;
  }

  Win32Window::OnDestroy();
}

LRESULT
FlutterWindow::MessageHandler(HWND hwnd, UINT const message,
                              WPARAM const wparam,
                              LPARAM const lparam) noexcept {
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

  return Win32Window::MessageHandler(hwnd, message, wparam, lparam);
}
