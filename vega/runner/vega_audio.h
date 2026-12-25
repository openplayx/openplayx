#pragma once

// Between libmpv's Vega audio output (tool/vega/ao_vega.c) and the runner,
// which alone can call the system's C++ audio interface. 16-bit interleaved.
#ifdef __cplusplus
extern "C" {
#endif

typedef struct OpxVegaAudio {
  // Returns null on failure. buffer_frames: what the system can hold.
  void* (*open)(int sample_rate, int channels, int* buffer_frames);
  void (*close)(void* stream);
  void (*start)(void* stream);
  void (*pause)(void* stream);
  // Stops and drops what has not been heard yet.
  void (*reset)(void* stream);
  int (*write)(void* stream, const void* data, int bytes);
  // Frames in the buffer, the free frames, and the latency behind the buffer.
  void (*state)(void* stream, int* queued_frames, int* free_frames,
                int* latency_ms);
} OpxVegaAudio;

// Exported by the runner's library, whose path is in OPX_VEGA_RUNNER.
__attribute__((visibility("default"))) const OpxVegaAudio* opx_vega_audio(void);

#ifdef __cplusplus
}
#endif
