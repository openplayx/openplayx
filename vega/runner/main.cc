#include <memory>

#include <apmf/apmf_base.h>
#include <apmf/component.h>
#include <apmf/ptr.h>
#include <apmf/string_view.h>
#include <apmf/iface/com/amazon/apmf/NotSupportedError.h>
#include <apmf/iface/com/amazon/kepler/application/IComponentFactory.h>
#include <apmf/iface/com/amazon/kepler/application/IInteractiveComponent.h>
#include <apmf/iface/com/amazon/kepler/application/IServiceComponent.h>
#include <apmf/iface/com/amazon/kepler/application/ITaskComponent.h>
#include <apmf/iface/com/amazon/kepler/messaging/IMessage.h>
#include <apmf/iface/com/amazon/kepler/runtime/IComponentInstance.h>

#include "flutter_host.h"
#include "log.h"

namespace openplayx {

using apmf::Ptr;
using apmf::StringView;
using apmf::View;
using namespace apmf::iface::com::amazon::kepler::application;
using apmf::iface::com::amazon::kepler::messaging::IMessage;
using apmf::iface::com::amazon::kepler::runtime::IComponentInstance;

// Lifecycle callbacks have to return quickly; the engine starts on its own
// thread and keeps running in the background, so the app returns where it was.
struct MainComponent : apmf::ApmfBase<MainComponent, IInteractiveComponent> {
  void onStart(View<IComponentInstance>, View<IMessage>) {}
  void onForeground(View<IComponentInstance> instance) {
    OPX_INFO << "onForeground";
    if (host_) {
      host_->SetForeground(true);
    } else {
      host_ = std::make_unique<FlutterHost>(instance);
    }
  }
  void onBackground(View<IComponentInstance>) {
    OPX_INFO << "onBackground";
    if (host_) host_->SetForeground(false);
  }
  void onStop(View<IComponentInstance>) {
    OPX_INFO << "onStop";
    host_.reset();
  }
  void onSaveState(View<IComponentInstance>) {}
  void onNewLaunch(View<IComponentInstance>, View<IMessage>) {}

  std::unique_ptr<FlutterHost> host_;
};

struct ComponentFactory : apmf::ApmfBase<ComponentFactory, IComponentFactory> {
  Ptr<IInteractiveComponent> makeInteractiveComponent(StringView) {
    return Ptr<MainComponent>::Make();
  }
  Ptr<IServiceComponent> makeServiceComponent(StringView) {
    throw apmf::NotSupportedError("No service components");
  }
  Ptr<ITaskComponent> makeTaskComponent(StringView) {
    throw apmf::NotSupportedError("No task components");
  }
};

}  // namespace openplayx

APMF_COMPONENT("/com.openplayx.client.entry_point_factory",
               openplayx::ComponentFactory);
