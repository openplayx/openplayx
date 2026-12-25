#include "video_outputs.h"

#include <atomic>
#include <cstdlib>
#include <cstring>
#include <dlfcn.h>
#include <stdexcept>
#include <utility>

#include <mpv/client.h>
#include <mpv/render.h>
#include <mpv/render_gl.h>

#include "egl.h"
#include "log.h"

namespace openplayx {

namespace {

template <typename F>
bool Load(void* library, const char* name, F& function) {
  function = reinterpret_cast<F>(dlsym(library, name));
  if (!function) OPX_ERROR << "Missing " << name;
  return function != nullptr;
}

// The library Dart plays with; opening it again returns the same one.
struct Mpv {
  decltype(&mpv_set_option_string) set_option_string;
  decltype(&mpv_get_property) get_property;
  decltype(&mpv_free_node_contents) free_node_contents;
  decltype(&mpv_render_context_create) create;
  decltype(&mpv_render_context_free) free;
  decltype(&mpv_render_context_update) update;
  decltype(&mpv_render_context_render) render;
  decltype(&mpv_render_context_set_update_callback) set_update_callback;

  static const Mpv* Get() {
    static Mpv mpv;
    static bool const loaded = [] {
      const char* const path = getenv("LIBMPV_LIBRARY_PATH");
      void* const library = dlopen(path ? path : "libmpv.so.2", RTLD_NOW);
      if (!library) {
        OPX_ERROR << "libmpv: " << dlerror();
        return false;
      }
      return Load(library, "mpv_set_option_string", mpv.set_option_string) &&
             Load(library, "mpv_get_property", mpv.get_property) &&
             Load(library, "mpv_free_node_contents", mpv.free_node_contents) &&
             Load(library, "mpv_render_context_create", mpv.create) &&
             Load(library, "mpv_render_context_free", mpv.free) &&
             Load(library, "mpv_render_context_update", mpv.update) &&
             Load(library, "mpv_render_context_render", mpv.render) &&
             Load(library, "mpv_render_context_set_update_callback",
                  mpv.set_update_callback);
    }();
    return loaded ? &mpv : nullptr;
  }
};

// Makes a context current and puts back the previous one.
class ScopedContext {
 public:
  ScopedContext(const Egl& egl, Egl::Handle display, Egl::Handle context)
      : egl_(egl),
        display_(display),
        old_display_(egl.GetCurrentDisplay()),
        old_context_(egl.GetCurrentContext()),
        old_draw_(egl.GetCurrentSurface(Egl::kDraw)),
        old_read_(egl.GetCurrentSurface(Egl::kRead)) {
    current_ = egl_.MakeCurrent(display, nullptr, nullptr, context);
    if (!current_) OPX_ERROR << "eglMakeCurrent: " << egl_.GetError();
  }
  ~ScopedContext() {
    if (old_context_) {
      egl_.MakeCurrent(old_display_, old_draw_, old_read_, old_context_);
    } else {
      egl_.MakeCurrent(display_, nullptr, nullptr, nullptr);
    }
  }
  ScopedContext(const ScopedContext&) = delete;

  explicit operator bool() const { return current_; }

 private:
  const Egl& egl_;
  Egl::Handle display_;
  Egl::Handle old_display_;
  Egl::Handle old_context_;
  Egl::Handle old_draw_;
  Egl::Handle old_read_;
  bool current_;
};

}  // namespace

const Egl* Egl::Get() {
  static Egl egl;
  static bool const loaded = [] {
    void* const library = dlopen("libEGL.so.1", RTLD_NOW);
    if (!library) {
      OPX_ERROR << "libEGL: " << dlerror();
      return false;
    }
    return Load(library, "eglGetCurrentDisplay", egl.GetCurrentDisplay) &&
           Load(library, "eglGetCurrentContext", egl.GetCurrentContext) &&
           Load(library, "eglGetCurrentSurface", egl.GetCurrentSurface) &&
           Load(library, "eglMakeCurrent", egl.MakeCurrent) &&
           Load(library, "eglBindAPI", egl.BindAPI) &&
           Load(library, "eglQueryContext", egl.QueryContext) &&
           Load(library, "eglChooseConfig", egl.ChooseConfig) &&
           Load(library, "eglCreateContext", egl.CreateContext) &&
           Load(library, "eglDestroyContext", egl.DestroyContext) &&
           Load(library, "eglGetError", egl.GetError) &&
           Load(library, "eglGetProcAddress", egl.GetProcAddress);
  }();
  return loaded ? &egl : nullptr;
}

const Gles* Gles::Get() {
  static Gles gl;
  static bool const loaded = [] {
    void* const library = dlopen("libGLESv2.so.2", RTLD_NOW);
    if (!library) {
      OPX_ERROR << "libGLESv2: " << dlerror();
      return false;
    }
    return Load(library, "glGetString", gl.GetString) &&
           Load(library, "glGenTextures", gl.GenTextures) &&
           Load(library, "glDeleteTextures", gl.DeleteTextures) &&
           Load(library, "glBindTexture", gl.BindTexture) &&
           Load(library, "glTexParameteri", gl.TexParameteri) &&
           Load(library, "glTexImage2D", gl.TexImage2D) &&
           Load(library, "glGenFramebuffers", gl.GenFramebuffers) &&
           Load(library, "glDeleteFramebuffers", gl.DeleteFramebuffers) &&
           Load(library, "glBindFramebuffer", gl.BindFramebuffer) &&
           Load(library, "glFramebufferTexture2D", gl.FramebufferTexture2D) &&
           Load(library, "glCheckFramebufferStatus",
                gl.CheckFramebufferStatus) &&
           Load(library, "glFlush", gl.Flush);
  }();
  return loaded ? &gl : nullptr;
}

// One player's render context and the texture it draws into. The OpenGL
// context shares objects with Flutter's, but not state.
class VideoOutput {
 public:
  VideoOutput(const Mpv& mpv, const Egl& egl, const Gles& gl,
              mpv_handle* player, Egl::Handle display, Egl::Handle share,
              std::function<void()> on_frame)
      : mpv_(mpv),
        egl_(egl),
        gl_(gl),
        player_(player),
        display_(display),
        on_frame_(std::move(on_frame)) {
    egl_.BindAPI(Egl::kOpenGlEsApi);
    int32_t id = 0;
    int32_t version = 2;
    int32_t count = 0;
    Egl::Handle config = nullptr;
    egl_.QueryContext(display_, share, Egl::kConfigId, &id);
    egl_.QueryContext(display_, share, Egl::kContextClientVersion, &version);
    int32_t const wanted[] = {Egl::kConfigId, id, Egl::kNone};
    egl_.ChooseConfig(display_, wanted, &config, 1, &count);
    int32_t const attributes[] = {Egl::kContextClientVersion, version,
                                  Egl::kNone};
    context_ = egl_.CreateContext(display_, config, share, attributes);
    if (!context_) {
      throw std::runtime_error("eglCreateContext failed: " +
                               std::to_string(egl_.GetError()));
    }
    int result = -1;
    {
      ScopedContext const current(egl_, display_, context_);
      if (current) {
        mpv_opengl_init_params gl_params = {
            [](void* self, const char* name) {
              return static_cast<const Egl*>(self)->GetProcAddress(name);
            },
            const_cast<Egl*>(&egl_)};
        mpv_render_param params[] = {
            {MPV_RENDER_PARAM_API_TYPE,
             const_cast<char*>(MPV_RENDER_API_TYPE_OPENGL)},
            {MPV_RENDER_PARAM_OPENGL_INIT_PARAMS, &gl_params},
            {MPV_RENDER_PARAM_INVALID, nullptr}};
        result = mpv_.create(&render_, player_, params);
      }
    }
    if (result < 0) {
      egl_.DestroyContext(display_, context_);
      throw std::runtime_error("mpv_render_context_create failed: " +
                               std::to_string(result));
    }
    mpv_.set_update_callback(
        render_, [](void* self) { static_cast<VideoOutput*>(self)->on_frame_(); },
        this);
  }

  // Frees the player's renderer. The texture is no longer drawn after this.
  void Close() {
    // Waits for a running callback, which only posts a task.
    mpv_.set_update_callback(render_, nullptr, nullptr);
    std::lock_guard<std::mutex> lock(mutex_);
    ScopedContext const current(egl_, display_, context_);
    mpv_.free(render_);
    render_ = nullptr;
    if (current) DeleteTarget();
  }

  ~VideoOutput() { egl_.DestroyContext(display_, context_); }

  void SetSize(int64_t width, int64_t height) {
    fixed_width_ = width;
    fixed_height_ = height;
  }

  // Draws the current picture. Returns whether the size changed.
  bool Render(FlutterOpenGLTexture* out) {
    std::lock_guard<std::mutex> lock(mutex_);
    if (!render_) return false;
    bool resized = false;
    bool const new_frame = mpv_.update(render_) & MPV_RENDER_UPDATE_FRAME;
    if (new_frame || texture_ == 0) {
      auto const [width, height] = Size();
      if (width > 0 && height > 0) {
        ScopedContext const current(egl_, display_, context_);
        if (current) {
          resized = width != width_ || height != height_;
          if (resized) CreateTarget(width, height);
          mpv_opengl_fbo fbo = {static_cast<int>(framebuffer_), width_, height_,
                                0};
          int flip = 0;
          int wait = 0;
          mpv_render_param params[] = {
              {MPV_RENDER_PARAM_OPENGL_FBO, &fbo},
              {MPV_RENDER_PARAM_FLIP_Y, &flip},
              // Flutter's raster thread must not wait for a picture's time.
              {MPV_RENDER_PARAM_BLOCK_FOR_TARGET_TIME, &wait},
              {MPV_RENDER_PARAM_INVALID, nullptr}};
          mpv_.render(render_, params);
          gl_.Flush();
        }
      }
    }
    if (texture_ != 0) {
      out->target = Gles::kTexture2D;
      out->name = texture_;
      out->format = Gles::kRgba8;
      out->width = static_cast<size_t>(width_);
      out->height = static_cast<size_t>(height_);
      out->user_data = nullptr;
      out->destruction_callback = nullptr;
    }
    return resized;
  }

  int width() const { return width_; }
  int height() const { return height_; }

 private:
  std::pair<int, int> Size() const {
    if (fixed_width_ > 0 && fixed_height_ > 0) {
      return {static_cast<int>(fixed_width_), static_cast<int>(fixed_height_)};
    }
    int64_t width = 0;
    int64_t height = 0;
    int64_t rotate = 0;
    mpv_node params = {};
    if (mpv_.get_property(player_, "video-out-params", MPV_FORMAT_NODE,
                          &params) < 0) {
      return {0, 0};
    }
    if (params.format == MPV_FORMAT_NODE_MAP) {
      for (int i = 0; i < params.u.list->num; ++i) {
        mpv_node const& value = params.u.list->values[i];
        if (value.format != MPV_FORMAT_INT64) continue;
        const char* const key = params.u.list->keys[i];
        if (std::strcmp(key, "dw") == 0) width = value.u.int64;
        if (std::strcmp(key, "dh") == 0) height = value.u.int64;
        if (std::strcmp(key, "rotate") == 0) rotate = value.u.int64;
      }
    }
    mpv_.free_node_contents(&params);
    if (rotate % 180 != 0) std::swap(width, height);
    return {static_cast<int>(width), static_cast<int>(height)};
  }

  void CreateTarget(int width, int height) {
    DeleteTarget();
    width_ = width;
    height_ = height;
    gl_.GenTextures(1, &texture_);
    gl_.BindTexture(Gles::kTexture2D, texture_);
    gl_.TexParameteri(Gles::kTexture2D, Gles::kMinFilter, Gles::kLinear);
    gl_.TexParameteri(Gles::kTexture2D, Gles::kMagFilter, Gles::kLinear);
    gl_.TexParameteri(Gles::kTexture2D, Gles::kWrapS, Gles::kClampToEdge);
    gl_.TexParameteri(Gles::kTexture2D, Gles::kWrapT, Gles::kClampToEdge);
    gl_.TexImage2D(Gles::kTexture2D, 0, Gles::kRgba, width, height, 0,
                   Gles::kRgba, Gles::kUnsignedByte, nullptr);
    gl_.GenFramebuffers(1, &framebuffer_);
    gl_.BindFramebuffer(Gles::kFramebuffer, framebuffer_);
    gl_.FramebufferTexture2D(Gles::kFramebuffer, Gles::kColorAttachment0,
                             Gles::kTexture2D, texture_, 0);
    uint32_t const status = gl_.CheckFramebufferStatus(Gles::kFramebuffer);
    if (status != Gles::kFramebufferComplete) {
      OPX_ERROR << "Video framebuffer incomplete: " << status;
    }
    gl_.BindTexture(Gles::kTexture2D, 0);
    gl_.BindFramebuffer(Gles::kFramebuffer, 0);
  }

  void DeleteTarget() {
    if (framebuffer_) gl_.DeleteFramebuffers(1, &framebuffer_);
    if (texture_) gl_.DeleteTextures(1, &texture_);
    framebuffer_ = 0;
    texture_ = 0;
  }

  const Mpv& mpv_;
  const Egl& egl_;
  const Gles& gl_;
  mpv_handle* const player_;
  Egl::Handle const display_;
  std::function<void()> const on_frame_;
  Egl::Handle context_ = nullptr;
  mpv_render_context* render_ = nullptr;
  std::atomic<int64_t> fixed_width_{0};
  std::atomic<int64_t> fixed_height_{0};
  std::mutex mutex_;  // guards the renderer and its target
  uint32_t texture_ = 0;
  uint32_t framebuffer_ = 0;
  int width_ = 0;
  int height_ = 0;
};

namespace {

Value ResizeArguments(int64_t player, int64_t texture, int width, int height) {
  return Value(Value::Map{
      {"handle", Value(player)},
      {"id", Value(texture)},
      {"rect", Value(Value::Map{{"left", Value(int64_t{0})},
                                {"top", Value(int64_t{0})},
                                {"width", Value(int64_t{width})},
                                {"height", Value(int64_t{height})}})},
  });
}

}  // namespace

VideoOutputs::VideoOutputs(Host host) : host_(std::move(host)) {}

VideoOutputs::~VideoOutputs() {
  for (auto const& [texture, output] : by_texture_) output->Close();
}

void VideoOutputs::OnRasterContext() {
  std::lock_guard<std::mutex> lock(mutex_);
  if (egl_context_) return;
  if (auto const* egl = Egl::Get()) {
    egl_display_ = egl->GetCurrentDisplay();
    egl_context_ = egl->GetCurrentContext();
    if (!egl_context_) OPX_ERROR << "Flutter's context is not an EGL context";
    auto const* gl = Gles::Get();
    auto const* renderer =
        gl ? reinterpret_cast<const char*>(gl->GetString(Gles::kRenderer))
           : nullptr;
    OPX_INFO << "GPU: " << (renderer ? renderer : "unknown");
    virtual_device_ = renderer && std::strstr(renderer, "Android Emulator");
  }
}

bool VideoOutputs::Populate(int64_t texture, FlutterOpenGLTexture* out) {
  std::shared_ptr<VideoOutput> output;
  int64_t player = 0;
  {
    std::lock_guard<std::mutex> lock(mutex_);
    auto const entry = by_texture_.find(texture);
    if (entry == by_texture_.end()) return false;
    output = entry->second;
    for (auto const& [handle, id] : texture_by_player_) {
      if (id == texture) player = handle;
    }
  }
  out->name = 0;
  if (output->Render(out)) {
    host_.post([this, player, texture, width = output->width(),
                height = output->height()] {
      host_.invoke("VideoOutput.Resize",
                   ResizeArguments(player, texture, width, height));
    });
  }
  return out->name != 0;
}

void VideoOutputs::Create(const Value& arguments) {
  int64_t const player = arguments["handle"].Integer();
  if (player == 0) throw std::runtime_error("no player");
  auto const* mpv = Mpv::Get();
  auto const* egl = Egl::Get();
  auto const* gl = Gles::Get();
  if (!mpv || !egl || !gl) throw std::runtime_error("no libmpv or OpenGL ES");

  auto* const handle = reinterpret_cast<mpv_handle*>(player);
  mpv->set_option_string(handle, "video-sync", "audio");
  int64_t texture = 0;
  {
    std::lock_guard<std::mutex> lock(mutex_);
    if (texture_by_player_.count(player)) return;
    // Its GPU reads zeros from the 16-bit integer textures that mpv puts 10-bit
    // video in, so the picture would be green.
    if (virtual_device_) mpv->set_option_string(handle, "vf", "format=yuv420p");
    if (!egl_context_) throw std::runtime_error("Flutter has not drawn yet");
    texture = next_texture_++;
  }
  auto const output = std::make_shared<VideoOutput>(
      *mpv, *egl, *gl, handle, egl_display_, egl_context_, [this, texture] {
        host_.post([this, texture] {
          {
            std::lock_guard<std::mutex> lock(mutex_);
            if (!by_texture_.count(texture)) return;
          }
          host_.mark_frame_available(texture);
        });
      });
  auto const& configuration = arguments["configuration"];
  int64_t const width = configuration["width"].Integer();
  int64_t const height = configuration["height"].Integer();
  output->SetSize(width, height);
  {
    std::lock_guard<std::mutex> lock(mutex_);
    by_texture_[texture] = output;
    texture_by_player_[player] = texture;
  }
  host_.register_texture(texture);
  // Flutter asks for pictures only once the Texture widget has a size.
  bool const fixed = width > 0 && height > 0;
  host_.invoke("VideoOutput.Resize",
               ResizeArguments(player, texture, fixed ? width : 1,
                               fixed ? height : 1));
}

std::vector<uint8_t> VideoOutputs::OnMethodCall(const uint8_t* message,
                                                size_t size) {
  try {
    auto const [method, arguments] = DecodeMethodCall(message, size);
    int64_t const player = arguments["handle"].Integer();
    if (method == "VideoOutputManager.Create") {
      Create(arguments);
    } else if (method == "VideoOutputManager.SetSize") {
      std::lock_guard<std::mutex> lock(mutex_);
      auto const entry = texture_by_player_.find(player);
      if (entry != texture_by_player_.end()) {
        by_texture_[entry->second]->SetSize(arguments["width"].Integer(),
                                            arguments["height"].Integer());
      }
    } else if (method == "VideoOutputManager.Dispose") {
      std::shared_ptr<VideoOutput> output;
      int64_t texture = 0;
      {
        std::lock_guard<std::mutex> lock(mutex_);
        auto const entry = texture_by_player_.find(player);
        if (entry != texture_by_player_.end()) {
          texture = entry->second;
          output = by_texture_[texture];
          by_texture_.erase(texture);
          texture_by_player_.erase(entry);
        }
      }
      if (output) {
        host_.unregister_texture(texture);
        output->Close();
      }
    } else if (method != "Utils.EnterNativeFullscreen" &&
               method != "Utils.ExitNativeFullscreen") {
      return {};
    }
    return EncodeSuccess({});
  } catch (std::exception const& e) {
    OPX_ERROR << "Video output: " << e.what();
    return EncodeError("video_output", e.what());
  }
}

}  // namespace openplayx
