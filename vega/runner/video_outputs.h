#pragma once

#include <cstdint>
#include <functional>
#include <map>
#include <memory>
#include <mutex>
#include <string>
#include <vector>

#include <flutter_embedder.h>

#include "standard_codec.h"

namespace openplayx {

class VideoOutput;

// media_kit_video's native side: draws each libmpv player into a texture that
// Flutter composites. Flutter's Linux plugin needs GTK, which Vega OS lacks.
//
// Everything runs on the platform thread, except the two methods that say
// otherwise.
class VideoOutputs {
 public:
  static constexpr char kChannel[] = "com.alexmercerind/media_kit_video";

  struct Host {
    std::function<void(int64_t texture)> register_texture;
    std::function<void(int64_t texture)> unregister_texture;
    std::function<void(int64_t texture)> mark_frame_available;
    std::function<void(const std::string& method, const Value& arguments)>
        invoke;
    // Runs a function on the platform thread; callable from any thread.
    std::function<void(std::function<void()>)> post;
  };

  explicit VideoOutputs(Host host);
  ~VideoOutputs();

  // Remembers Flutter's OpenGL context, whose textures the outputs share.
  // Raster thread, with the context current.
  void OnRasterContext();

  // Raster thread, with Flutter's context current.
  bool Populate(int64_t texture, FlutterOpenGLTexture* out);

  // Returns the encoded answer; empty means "not implemented".
  std::vector<uint8_t> OnMethodCall(const uint8_t* message, size_t size);

 private:
  void Create(const Value& arguments);

  Host host_;
  std::mutex mutex_;  // guards the members below
  void* egl_display_ = nullptr;
  void* egl_context_ = nullptr;
  bool virtual_device_ = false;
  std::map<int64_t, std::shared_ptr<VideoOutput>> by_texture_;
  std::map<int64_t, int64_t> texture_by_player_;
  int64_t next_texture_ = 1;
};

}  // namespace openplayx
