#pragma once

#include <cstdint>

namespace openplayx {

// The few EGL and OpenGL ES functions the video output needs. The Vega SDK
// ships no headers for them, but the system has the libraries.
struct Egl {
  using Handle = void*;

  static constexpr int32_t kNone = 0x3038;
  static constexpr int32_t kConfigId = 0x3028;
  static constexpr int32_t kContextClientVersion = 0x3098;
  static constexpr int32_t kDraw = 0x3059;
  static constexpr int32_t kRead = 0x305A;
  static constexpr uint32_t kOpenGlEsApi = 0x30A0;

  Handle (*GetCurrentDisplay)();
  Handle (*GetCurrentContext)();
  Handle (*GetCurrentSurface)(int32_t);
  uint32_t (*MakeCurrent)(Handle, Handle, Handle, Handle);
  uint32_t (*BindAPI)(uint32_t);
  uint32_t (*QueryContext)(Handle, Handle, int32_t, int32_t*);
  uint32_t (*ChooseConfig)(Handle, const int32_t*, Handle*, int32_t, int32_t*);
  Handle (*CreateContext)(Handle, Handle, Handle, const int32_t*);
  uint32_t (*DestroyContext)(Handle, Handle);
  int32_t (*GetError)();
  void* (*GetProcAddress)(const char*);

  // Null when the system has no EGL.
  static const Egl* Get();
};

struct Gles {
  static constexpr uint32_t kRenderer = 0x1F01;
  static constexpr uint32_t kTexture2D = 0x0DE1;
  static constexpr uint32_t kRgba = 0x1908;
  static constexpr uint32_t kRgba8 = 0x8058;
  static constexpr uint32_t kUnsignedByte = 0x1401;
  static constexpr uint32_t kFramebuffer = 0x8D40;
  static constexpr uint32_t kColorAttachment0 = 0x8CE0;
  static constexpr uint32_t kFramebufferComplete = 0x8CD5;
  static constexpr uint32_t kMinFilter = 0x2801;
  static constexpr uint32_t kMagFilter = 0x2800;
  static constexpr uint32_t kWrapS = 0x2802;
  static constexpr uint32_t kWrapT = 0x2803;
  static constexpr int32_t kLinear = 0x2601;
  static constexpr int32_t kClampToEdge = 0x812F;

  const uint8_t* (*GetString)(uint32_t);
  void (*GenTextures)(int32_t, uint32_t*);
  void (*DeleteTextures)(int32_t, const uint32_t*);
  void (*BindTexture)(uint32_t, uint32_t);
  void (*TexParameteri)(uint32_t, uint32_t, int32_t);
  void (*TexImage2D)(uint32_t, int32_t, int32_t, int32_t, int32_t, int32_t,
                     uint32_t, uint32_t, const void*);
  void (*GenFramebuffers)(int32_t, uint32_t*);
  void (*DeleteFramebuffers)(int32_t, const uint32_t*);
  void (*BindFramebuffer)(uint32_t, uint32_t);
  void (*FramebufferTexture2D)(uint32_t, uint32_t, uint32_t, uint32_t, int32_t);
  uint32_t (*CheckFramebufferStatus)(uint32_t);
  void (*Flush)();

  static const Gles* Get();
};

}  // namespace openplayx
