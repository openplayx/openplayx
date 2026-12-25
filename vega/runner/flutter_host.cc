#include "flutter_host.h"

#include <chrono>
#include <clocale>
#include <cstdio>
#include <cstdlib>
#include <dlfcn.h>
#include <fcntl.h>
#include <fstream>
#include <strings.h>
#include <sys/stat.h>
#include <unistd.h>
#include <utility>

#include <apmf/iface/com/amazon/kepler/runtime/IInteractiveComponentInstance.h>

#include "log.h"

namespace openplayx {

namespace {

// Where Vega mounts the installed package.
constexpr char kAssets[] = "/pkg/assets/flutter_assets";
constexpr char kIcu[] = "/pkg/assets/icudtl.dat";
// The only place that keeps files.
constexpr char kData[] = "/data";

struct KeyMapping {
  const char* vega;   // compared without case: reported as "RIGHT" or "Right"
  uint64_t physical;  // USB HID usage
  uint64_t logical;   // Flutter LogicalKeyboardKey
  uint32_t gtk;       // GDK key value, for the flutter/keyevent message
};

constexpr KeyMapping kKeys[] = {
    {"Left", 0x00070050, 0x00100000302, 0xff51},
    {"Up", 0x00070052, 0x00100000304, 0xff52},
    {"Right", 0x0007004f, 0x00100000303, 0xff53},
    {"Down", 0x00070051, 0x00100000301, 0xff54},
    {"OK", 0x00070028, 0x0010000000d, 0xff0d},
    {"Select", 0x00070028, 0x0010000000d, 0xff0d},
    {"Enter", 0x00070028, 0x0010000000d, 0xff0d},
    // The app goes back itself and leaves from its first screen.
    {"Back", 0x00070029, 0x0010000001b, 0xff1b},
    {"Menu", 0x00070065, 0x00100000505, 0xff67},
    {"PlayPause", 0x000c00cd, 0x00100000a05, 0x1008ff14},
    {"Play", 0x000c00b0, 0x00100000d2f, 0x1008ff14},
    {"Pause", 0x000c00b1, 0x00100000d2e, 0x1008ff31},
    {"Stop", 0x000c00b7, 0x00100000a07, 0x1008ff15},
    {"Rewind", 0x000c00b4, 0x00100000d31, 0x1008ff3e},
    {"FastForward", 0x000c00b3, 0x00100000d2c, 0x1008ff97},
    {"Forward", 0x000c00b3, 0x00100000d2c, 0x1008ff97},
};

// This library in the package.
std::string RunnerPath() {
  Dl_info info = {};
  bool const found = dladdr(reinterpret_cast<void*>(&RunnerPath), &info);
  return found && info.dli_fname ? info.dli_fname : "";
}

// Vega OS drops stderr, where the dynamic linker and native libraries say why
// they end the process. Keep it in a file and log it at the next start.
void KeepStderr() {
  std::string const path = std::string(kData) + "/stderr.log";
  std::ifstream previous(path);
  std::string line;
  for (int lines = 0; lines < 100 && std::getline(previous, line); ++lines) {
    OPX_INFO << "Previous stderr: " << line;
  }
  previous.close();
  int const file =
      open(path.c_str(), O_CREAT | O_TRUNC | O_APPEND | O_WRONLY | O_CLOEXEC,
           0600);
  if (file < 0) return;
  dup2(file, STDERR_FILENO);
  dup2(file, STDOUT_FILENO);
  close(file);
}

// Vega OS starts apps without a home directory, and Dart finds its libraries
// next to an executable that belongs to the system.
void PrepareEnvironment(const std::string& libraries) {
  std::string const data = kData;
  mkdir((data + "/cache").c_str(), 0700);
  setenv("HOME", kData, 1);
  setenv("XDG_DATA_HOME", kData, 1);
  setenv("XDG_CONFIG_HOME", kData, 1);
  setenv("XDG_CACHE_HOME", (data + "/cache").c_str(), 1);
  setenv("OPX_FFMPEG_LIBRARY", (libraries + "libopenplayx_ffmpeg.so").c_str(),
         1);
  setenv("OPX_WHISPER_LIBRARY", (libraries + "libopenplayx_whisper.so").c_str(),
         1);
  setenv("OPX_REMOTE_LIBRARY", (libraries + "libopenplayx_remote.so").c_str(),
         1);
  // libmpv refuses to start with another decimal separator.
  setlocale(LC_NUMERIC, "C");
  setenv("LIBMPV_LIBRARY_PATH", (libraries + "libmpv.so.2").c_str(), 1);

  // package:sqlite3 is a Dart native asset, which this embedder does not
  // resolve. Dart then looks its symbols up in the process.
  std::string const sqlite = libraries + "libsqlite3.so";
  if (!dlopen(sqlite.c_str(), RTLD_NOW | RTLD_GLOBAL)) {
    OPX_ERROR << "SQLite: " << dlerror();
  }
}

}  // namespace

FlutterHost::FlutterHost(
    apmf::View<apmf::iface::com::amazon::kepler::runtime::IComponentInstance>
        instance)
    : instance_(instance) {
  thread_ = std::thread([this] { PlatformThread(); });
}

FlutterHost::~FlutterHost() {
  {
    std::lock_guard<std::mutex> lock(mutex_);
    stopping_ = true;
  }
  wake_.notify_one();
  thread_.join();
}

void FlutterHost::PlatformThread() {
  platform_thread_id_ = std::this_thread::get_id();
  try {
    window_ = std::make_unique<VegaWindow>(
        instance_, [this](const std::string& key, KeyAction action) {
          return OnKey(key, action);
        });
    OPX_INFO << "Window " << window_->width() << "x" << window_->height();
  } catch (std::exception const& e) {
    OPX_ERROR << "Could not create the window: " << e.what();
    return;
  }

  if (StartEngine()) {
    while (auto const run = NextTask()) run();
    api_.Shutdown(engine_);
    engine_ = nullptr;
    video_.reset();
  }
  window_.reset();
}

std::function<void()> FlutterHost::NextTask() {
  std::unique_lock<std::mutex> lock(mutex_);
  while (!stopping_) {
    if (tasks_.empty()) {
      wake_.wait(lock, [this] { return stopping_ || !tasks_.empty(); });
      continue;
    }
    uint64_t const now = api_.GetCurrentTime();
    if (tasks_.top().target_nanos <= now) {
      auto run = tasks_.top().run;
      tasks_.pop();
      return run;
    }
    // Ends early for every new task, which may be due before this one.
    wake_.wait_for(lock,
                   std::chrono::nanoseconds(tasks_.top().target_nanos - now));
  }
  return nullptr;
}

bool FlutterHost::StartEngine() {
  std::string const runner = RunnerPath();
  // The package keeps all its libraries in one directory.
  std::string const libraries = runner.substr(0, runner.rfind('/') + 1);
  setenv("OPX_VEGA_RUNNER", runner.c_str(), 1);
  KeepStderr();
  PrepareEnvironment(libraries);
  std::string const path = libraries + "libflutter_engine.so";
  void* const library = dlopen(path.c_str(), RTLD_NOW | RTLD_LOCAL);
  if (!library) {
    OPX_ERROR << "dlopen failed: " << dlerror();
    return false;
  }
  using GetProcAddresses = FlutterEngineResult (*)(FlutterEngineProcTable*);
  auto const get_proc_addresses = reinterpret_cast<GetProcAddresses>(
      dlsym(library, "FlutterEngineGetProcAddresses"));
  api_.struct_size = sizeof(api_);
  if (!get_proc_addresses || get_proc_addresses(&api_) != kSuccess) {
    OPX_ERROR << "The engine library does not match flutter_embedder.h";
    return false;
  }

  FlutterRendererConfig renderer = {};
  renderer.type = kOpenGL;
  renderer.open_gl.struct_size = sizeof(renderer.open_gl);
  renderer.open_gl.make_current = [](void* self) {
    auto* const host = static_cast<FlutterHost*>(self);
    if (!host->window_->MakeCurrent()) return false;
    host->video_->OnRasterContext();
    return true;
  };
  renderer.open_gl.clear_current = [](void* self) {
    return static_cast<FlutterHost*>(self)->window_->ClearCurrent();
  };
  renderer.open_gl.present = [](void* self) {
    return static_cast<FlutterHost*>(self)->window_->Present();
  };
  renderer.open_gl.fbo_callback = [](void* self) -> uint32_t {
    return static_cast<FlutterHost*>(self)->window_->BeginFrame();
  };
  renderer.open_gl.fbo_reset_after_present = true;
  renderer.open_gl.gl_proc_resolver = [](void* self, const char* name) {
    return static_cast<FlutterHost*>(self)->window_->ResolveGl(name);
  };

  renderer.open_gl.gl_external_texture_frame_callback =
      [](void* self, int64_t texture, size_t, size_t,
         FlutterOpenGLTexture* out) {
        return static_cast<FlutterHost*>(self)->video_->Populate(texture, out);
      };

  video_ = std::make_unique<VideoOutputs>(VideoOutputs::Host{
      [this](int64_t id) { api_.RegisterExternalTexture(engine_, id); },
      [this](int64_t id) { api_.UnregisterExternalTexture(engine_, id); },
      [this](int64_t id) {
        api_.MarkExternalTextureFrameAvailable(engine_, id);
      },
      [this](const std::string& method, const Value& arguments) {
        auto const message = EncodeMethodCall(method, arguments);
        Send(VideoOutputs::kChannel, message.data(), message.size());
      },
      [this](std::function<void()> run) {
        Post(0, [this, run = std::move(run)] {
          if (engine_) run();
        });
      },
  });

  FlutterTaskRunnerDescription platform_runner = {};
  platform_runner.struct_size = sizeof(platform_runner);
  platform_runner.user_data = this;
  platform_runner.identifier = 1;
  platform_runner.runs_task_on_current_thread_callback = [](void* self) {
    return static_cast<FlutterHost*>(self)->platform_thread_id_ ==
           std::this_thread::get_id();
  };
  platform_runner.post_task_callback = [](FlutterTask task, uint64_t nanos,
                                          void* self) {
    auto* const host = static_cast<FlutterHost*>(self);
    host->Post(nanos, [host, task] {
      if (host->engine_) host->api_.RunTask(host->engine_, &task);
    });
  };
  FlutterCustomTaskRunners runners = {};
  runners.struct_size = sizeof(runners);
  runners.platform_task_runner = &platform_runner;

  const char* const argv[] = {"openplayx"};
  FlutterProjectArgs args = {};
  args.struct_size = sizeof(args);
  args.assets_path = kAssets;
  args.icu_data_path = kIcu;
  args.persistent_cache_path = kData;
  args.command_line_argc = 1;
  args.command_line_argv = argv;
  args.custom_task_runners = &runners;
  args.log_message_callback = [](const char* tag, const char* message, void*) {
    OPX_INFO << "[" << tag << "] " << message;
  };
  args.platform_message_callback = [](const FlutterPlatformMessage* message,
                                      void* self) {
    static_cast<FlutterHost*>(self)->OnPlatformMessage(message);
  };

  // The app's compiled Dart code; the engine keeps using it until Shutdown.
  std::string const app = libraries + "libapp.so";
  FlutterEngineAOTDataSource source = {};
  source.type = kFlutterEngineAOTDataSourceTypeElfPath;
  source.elf_path = app.c_str();
  if (!api_.RunsAOTCompiledDartCode() ||
      api_.CreateAOTData(&source, &args.aot_data) != kSuccess) {
    OPX_ERROR << "Could not load " << app;
    return false;
  }

  // Initialize first: Run may post tasks that need engine_.
  FlutterEngineResult result = api_.Initialize(
      FLUTTER_ENGINE_VERSION, &renderer, &args, this, &engine_);
  if (result == kSuccess) result = api_.RunInitialized(engine_);
  if (result != kSuccess) {
    OPX_ERROR << "Flutter did not start, result " << static_cast<int>(result);
    if (engine_) api_.Shutdown(engine_);
    engine_ = nullptr;
    return false;
  }

  FlutterWindowMetricsEvent metrics = {};
  metrics.struct_size = sizeof(metrics);
  metrics.width = window_->width();
  metrics.height = window_->height();
  metrics.pixel_ratio = 1.0;
  api_.SendWindowMetricsEvent(engine_, &metrics);

  SendLifecycle("AppLifecycleState.resumed");
  OPX_INFO << "Flutter engine running";
  return true;
}

void FlutterHost::Send(const char* channel, const void* data, size_t size) {
  if (!engine_) return;
  FlutterPlatformMessage message = {};
  message.struct_size = sizeof(message);
  message.channel = channel;
  message.message = static_cast<const uint8_t*>(data);
  message.message_size = size;
  api_.SendPlatformMessage(engine_, &message);
}

void FlutterHost::SendLifecycle(std::string_view state) {
  Send("flutter/lifecycle", state.data(), state.size());
}

void FlutterHost::SetForeground(bool foreground) {
  Post(0, [this, foreground] {
    // The framework expects to pass through every state.
    if (foreground) {
      SendLifecycle("AppLifecycleState.hidden");
      SendLifecycle("AppLifecycleState.inactive");
      SendLifecycle("AppLifecycleState.resumed");
    } else {
      SendLifecycle("AppLifecycleState.inactive");
      SendLifecycle("AppLifecycleState.hidden");
      SendLifecycle("AppLifecycleState.paused");
    }
  });
}

void FlutterHost::Post(uint64_t target_nanos, std::function<void()> run) {
  {
    std::lock_guard<std::mutex> lock(mutex_);
    tasks_.push({target_nanos, order_++, std::move(run)});
  }
  wake_.notify_one();
}

bool FlutterHost::OnKey(const std::string& key, KeyAction action) {
  for (auto const& mapping : kKeys) {
    if (strcasecmp(key.c_str(), mapping.vega) != 0) continue;
    Post(0, [this, &mapping, action] {
      SendKey(mapping.physical, mapping.logical, mapping.gtk, action);
    });
    return true;
  }
  // Home and everything unknown stay with the system.
  OPX_INFO << "Key left to the system: " << key;
  return false;
}

// The framework collects key data until the matching flutter/keyevent message
// arrives, so both are needed, as in Flutter's own Linux shell.
void FlutterHost::SendKey(uint64_t physical, uint64_t logical, uint32_t gtk_key,
                          KeyAction action) {
  if (!engine_) return;
  FlutterKeyEvent event = {};
  event.struct_size = sizeof(event);
  event.timestamp = static_cast<double>(api_.GetCurrentTime()) / 1000.0;
  event.type = action == KeyAction::kUp       ? kFlutterKeyEventTypeUp
               : action == KeyAction::kRepeat ? kFlutterKeyEventTypeRepeat
                                              : kFlutterKeyEventTypeDown;
  event.physical = physical;
  event.logical = logical;
  event.device_type = kFlutterKeyEventDeviceTypeDirectionalPad;
  api_.SendKeyEvent(engine_, &event, nullptr, nullptr);

  char json[192];
  int const length = std::snprintf(
      json, sizeof(json),
      "{\"type\":\"%s\",\"keymap\":\"linux\",\"toolkit\":\"gtk\","
      "\"keyCode\":%u,\"scanCode\":0,\"modifiers\":0,"
      "\"unicodeScalarValues\":0}",
      action == KeyAction::kUp ? "keyup" : "keydown", gtk_key);
  Send("flutter/keyevent", json, static_cast<size_t>(length));
}

void FlutterHost::LeaveApp() {
  namespace kr = apmf::iface::com::amazon::kepler::runtime;
  try {
    instance_.QueryInterface<kr::IInteractiveComponentInstance>()
        ->requestBack();
  } catch (std::exception const& e) {
    OPX_ERROR << "requestBack failed: " << e.what();
  }
}

// An empty answer is Flutter's "not implemented".
void FlutterHost::OnPlatformMessage(const FlutterPlatformMessage* message) {
  std::vector<uint8_t> answer;
  if (std::strcmp(message->channel, VideoOutputs::kChannel) == 0) {
    answer = video_->OnMethodCall(message->message, message->message_size);
  } else if (std::strcmp(message->channel, "flutter/platform") == 0) {
    std::string const call(reinterpret_cast<const char*>(message->message),
                           message->message_size);
    if (call.find("\"SystemNavigator.pop\"") != std::string::npos) {
      LeaveApp();
      static constexpr char kNull[] = "[null]";
      answer.assign(kNull, kNull + sizeof(kNull) - 1);
    }
  } else if (std::strcmp(message->channel, "openplayx/screen_awake") == 0) {
    // Vega holds off the screensaver itself while an app plays sound.
    answer = EncodeSuccess({});
  }
  if (message->response_handle) {
    api_.SendPlatformMessageResponse(engine_, message->response_handle,
                                     answer.data(), answer.size());
  }
}

}  // namespace openplayx
