#pragma once

#include <condition_variable>
#include <cstdint>
#include <functional>
#include <mutex>
#include <string>

#include <apmf/array_view.h>
#include <apmf/ptr.h>
#include <apmf/iface/com/amazon/apmf/ISubscription.h>
#include <apmf/iface/com/amazon/kepler/graphics/IContext.h>
#include <apmf/iface/com/amazon/kepler/graphics/IDisplayController.h>
#include <apmf/iface/com/amazon/kepler/graphics/IGpuDevice.h>
#include <apmf/iface/com/amazon/kepler/graphics/IGraphicsModule.h>
#include <apmf/iface/com/amazon/kepler/graphics/IGraphicsSurface.h>
#include <apmf/iface/com/amazon/kepler/graphics/IKeyEventListener.h>
#include <apmf/iface/com/amazon/kepler/graphics/IPresentListener.h>
#include <apmf/iface/com/amazon/kepler/graphics/IWindow.h>
#include <apmf/iface/com/amazon/kepler/runtime/IComponentInstance.h>

namespace openplayx {

namespace kg = apmf::iface::com::amazon::kepler::graphics;

enum class KeyAction { kDown, kRepeat, kUp };

// A full-screen Vega window with an OpenGL ES context. GL calls belong to the
// thread that called MakeCurrent (Flutter's raster thread).
class VegaWindow {
 public:
  // Returns whether the app takes the key; false hands it back to the system.
  // Called on a Vega input thread.
  using KeyHandler = std::function<bool(const std::string&, KeyAction)>;

  VegaWindow(
      apmf::View<apmf::iface::com::amazon::kepler::runtime::IComponentInstance>
          instance,
      KeyHandler on_key);
  ~VegaWindow();

  int width() const { return width_; }
  int height() const { return height_; }

  bool MakeCurrent();
  bool ClearCurrent();
  // Starts a frame and returns the framebuffer to draw into. It is not 0.
  uint32_t BeginFrame();
  // Shows the frame and waits until the display took it.
  bool Present();
  void* ResolveGl(const char* name);

  void OnPresented();

 private:
  int width_ = 0;
  int height_ = 0;
  apmf::Ptr<kg::IGraphicsModule> module_;
  apmf::Ptr<kg::IDisplayController> display_;
  apmf::Ptr<kg::IWindow> window_;
  apmf::Ptr<kg::IGpuDevice> gpu_;
  apmf::Ptr<kg::IContext> context_;
  apmf::Ptr<kg::IGraphicsSurface> surface_;
  // Vega keeps no reference to listeners, so they live as long as the window.
  apmf::Ptr<kg::IKeyEventListener> key_listener_;
  apmf::Ptr<kg::IPresentListener> present_listener_;
  apmf::Ptr<apmf::iface::com::amazon::apmf::ISubscription> key_subscription_;
  apmf::Ptr<apmf::iface::com::amazon::apmf::ISubscription>
      present_subscription_;

  bool frame_started_ = false;
  std::mutex present_mutex_;
  std::condition_variable present_cv_;
  bool presented_ = false;
};

}  // namespace openplayx
