#include "vega_window.h"

#include <chrono>
#include <dlfcn.h>
#include <utility>

#include <apmf/apmf_base.h>
#include <apmf/array.h>
#include <apmf/data_object.h>
#include <apmf/process.h>
#include <apmf/iface/com/amazon/kepler/graphics/CompressionPolicy.h>
#include <apmf/iface/com/amazon/kepler/graphics/ContextConfigAttributes.h>
#include <apmf/iface/com/amazon/kepler/graphics/ICanvasConfig.h>
#include <apmf/iface/com/amazon/kepler/graphics/IContextConfig.h>
#include <apmf/iface/com/amazon/kepler/graphics/IGlGraphicsSurface.h>
#include <apmf/iface/com/amazon/kepler/graphics/IKeyEvent.h>
#include <apmf/iface/com/amazon/kepler/graphics/IWindow2.h>
#include <apmf/iface/com/amazon/kepler/graphics/IWindow3.h>
#include <apmf/iface/com/amazon/kepler/graphics/IWindow4.h>
#include <apmf/iface/com/amazon/kepler/graphics/PresentationMode.h>
#include <apmf/iface/com/amazon/kepler/graphics/RectI.h>
#include <apmf/iface/com/amazon/kepler/graphics/WindowRole.h>
#include <apmf/iface/com/amazon/kepler/input/events/KeyCode.h>
#include <apmf/iface/com/amazon/kepler/input/events/KeyState.h>

#include "log.h"

namespace openplayx {

namespace ke = apmf::iface::com::amazon::kepler::input::events;

namespace {

struct KeyListener : apmf::ApmfBase<KeyListener, kg::IKeyEventListener> {
  explicit KeyListener(VegaWindow::KeyHandler handler)
      : handler_(std::move(handler)) {}

  void onFocusEnter(apmf::ArrayView<ke::KeyCode const>) {}
  void onFocusLeave() {}

  // Every event has to be acknowledged.
  void onKeyEvent(apmf::View<kg::IKeyEvent> event) {
    auto const code = event->keyCode().value;
    std::string const key(code.data(), code.size());
    auto const state = event->keyState();
    KeyAction const action = state == ke::KeyState::UP       ? KeyAction::kUp
                             : state == ke::KeyState::REPEAT ? KeyAction::kRepeat
                                                             : KeyAction::kDown;
    event->acknowledge(handler_(key, action));
  }

  VegaWindow::KeyHandler handler_;
};

struct PresentListener : apmf::ApmfBase<PresentListener, kg::IPresentListener> {
  explicit PresentListener(VegaWindow& window) : window_(window) {}
  void onPresent(int64_t, int64_t, int64_t, int64_t) { window_.OnPresented(); }
  VegaWindow& window_;
};

}  // namespace

VegaWindow::VegaWindow(
    apmf::View<apmf::iface::com::amazon::kepler::runtime::IComponentInstance>
        instance,
    KeyHandler on_key) {
  module_ = apmf::GetProcessObject()
                ->getComponent("/com.amazon.kepler.graphics")
                .QueryInterface<kg::IGraphicsModule>();
  display_ = module_->createDisplayControllerForApp(instance, nullptr);
  auto const canvas = display_->getCanvasConfig();
  width_ = canvas->getWidthInLogicalPixels();
  height_ = canvas->getHeightInLogicalPixels();

  // The order is (width, height, x, y).
  window_ = module_->createWindow(display_, "OpenPlayX",
                                  kg::WindowRole::APPLICATION, width_, height_,
                                  0, 0);
  if (auto const w4 = window_.TryQueryInterface<kg::IWindow4>()) {
    w4->setFullScreen();
  }
  window_->show();

  key_listener_ = apmf::Ptr<KeyListener>::Make(std::move(on_key));
  key_subscription_ =
      window_.QueryInterface<kg::IWindow2>()->addKeyEventListener(key_listener_);
  if (auto const w3 = window_.TryQueryInterface<kg::IWindow3>()) {
    w3->setKeyboardFocus();
  }

  gpu_ = module_->createGpuDeviceUsingOpenGlesApi(display_);
  // Flutter clips with the stencil buffer.
  auto const config = gpu_->createContextConfig(
      apmf::MakeBuilderFor<kg::ContextConfigAttributes>()
          ->numRedBits(8)
          ->numGreenBits(8)
          ->numBlueBits(8)
          ->numAlphaBits(8)
          ->numDepthBits(24)
          ->numStencilBits(8)
          ->needPackedDepthStencilBuffer(true)
          ->numSamplesPerPixel(-1)
          ->presentationMode(kg::PresentationMode::SYSTEM_DEFAULT)
          ->compressionPolicy(kg::CompressionPolicy::SYSTEM_DEFAULT)
          ->isLossyCompressionOk(false)
          ->nativeConfigAttributes({})
          ->build()
          .QueryInterface<kg::ContextConfigAttributes>());
  context_ = gpu_->createContext(nullptr, config);
  surface_ = gpu_->createScreenSurface(window_->getHandle(), config);
  present_listener_ = apmf::Ptr<PresentListener>::Make(*this);
  present_subscription_ = surface_->addPresentListener(present_listener_);
}

VegaWindow::~VegaWindow() {
  present_subscription_->unsubscribe();
  key_subscription_->unsubscribe();
  window_->hide();
}

bool VegaWindow::MakeCurrent() {
  try {
    context_->makeCurrent(surface_);
    return true;
  } catch (std::exception const& e) {
    OPX_ERROR << "makeCurrent failed: " << e.what();
    return false;
  }
}

bool VegaWindow::ClearCurrent() {
  try {
    context_->resetCurrent();
    return true;
  } catch (std::exception const& e) {
    OPX_ERROR << "resetCurrent failed: " << e.what();
    return false;
  }
}

uint32_t VegaWindow::BeginFrame() {
  try {
    if (!frame_started_) {
      surface_->prepareToDraw(apmf::Array<kg::RectI>{});
      frame_started_ = true;
    }
    return static_cast<uint32_t>(
        surface_.QueryInterface<kg::IGlGraphicsSurface>()
            ->getFrameBufferObject());
  } catch (std::exception const& e) {
    OPX_ERROR << "BeginFrame failed: " << e.what();
    return 0;
  }
}

bool VegaWindow::Present() {
  try {
    if (!frame_started_) {
      surface_->prepareToDraw(apmf::Array<kg::RectI>{});
    }
    surface_->endDraw();
    frame_started_ = false;
    {
      std::lock_guard<std::mutex> lock(present_mutex_);
      presented_ = false;
    }
    surface_->presentBuffer(apmf::Array<kg::RectI>{}, 0, false);
    // This is what paces Flutter to the display. The timeout keeps the raster
    // thread alive if the window is hidden and no callback comes.
    std::unique_lock<std::mutex> lock(present_mutex_);
    present_cv_.wait_for(lock, std::chrono::milliseconds(50),
                         [this] { return presented_; });
    return true;
  } catch (std::exception const& e) {
    OPX_ERROR << "Present failed: " << e.what();
    return false;
  }
}

void VegaWindow::OnPresented() {
  {
    std::lock_guard<std::mutex> lock(present_mutex_);
    presented_ = true;
  }
  present_cv_.notify_one();
}

void* VegaWindow::ResolveGl(const char* name) {
  auto const pointer = gpu_->getExtensionAPI(name).pointer;
  if (pointer != 0) {
    return reinterpret_cast<void*>(static_cast<uintptr_t>(pointer));
  }
  if (void* const loaded = dlsym(RTLD_DEFAULT, name)) return loaded;
  // The SDK links no GLES library; the system image has one.
  static void* const gles = dlopen("libGLESv2.so.2", RTLD_NOW);
  return gles ? dlsym(gles, name) : nullptr;
}

}  // namespace openplayx
