#pragma once

#include <condition_variable>
#include <cstdint>
#include <functional>
#include <memory>
#include <mutex>
#include <queue>
#include <string>
#include <string_view>
#include <thread>
#include <vector>

#include <flutter_embedder.h>

#include "vega_window.h"
#include "video_outputs.h"

namespace openplayx {

// Runs one Flutter engine on its own platform thread and draws into a
// VegaWindow.
class FlutterHost {
 public:
  explicit FlutterHost(
      apmf::View<apmf::iface::com::amazon::kepler::runtime::IComponentInstance>
          instance);
  ~FlutterHost();

  // Tells the app whether the user sees it. Callable from any thread.
  void SetForeground(bool foreground);

 private:
  struct Task {
    uint64_t target_nanos;
    uint64_t order;
    std::function<void()> run;
    bool operator>(const Task& other) const {
      return target_nanos != other.target_nanos
                 ? target_nanos > other.target_nanos
                 : order > other.order;
    }
  };

  void PlatformThread();
  bool StartEngine();
  // Waits for the next due task; null when stopping.
  std::function<void()> NextTask();
  void Post(uint64_t target_nanos, std::function<void()> run);
  bool OnKey(const std::string& key, KeyAction action);
  void SendKey(uint64_t physical, uint64_t logical, uint32_t gtk_key,
               KeyAction action);
  void OnPlatformMessage(const FlutterPlatformMessage* message);
  void Send(const char* channel, const void* data, size_t size);
  void SendLifecycle(std::string_view state);
  void LeaveApp();

  apmf::Ptr<apmf::iface::com::amazon::kepler::runtime::IComponentInstance>
      instance_;
  std::unique_ptr<VegaWindow> window_;
  FlutterEngineProcTable api_ = {};
  FlutterEngine engine_ = nullptr;
  std::unique_ptr<VideoOutputs> video_;

  std::mutex mutex_;
  std::condition_variable wake_;
  std::priority_queue<Task, std::vector<Task>, std::greater<Task>> tasks_;
  uint64_t order_ = 0;
  bool stopping_ = false;
  std::thread::id platform_thread_id_;
  std::thread thread_;
};

}  // namespace openplayx
