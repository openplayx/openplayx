#include <algorithm>
#include <atomic>
#include <chrono>
#include <cstdint>
#include <memory>
#include <mutex>
#include <string_view>

#include <apmf/apmf_base.h>
#include <apmf/array_view.h>
#include <apmf/process.h>
#include <apmf/ptr.h>
#include <apmf/iface/com/amazon/apmf/ISubscription.h>
#include <apmf/iface/com/amazon/kepler/audio/IAudioFocus.h>
#include <apmf/iface/com/amazon/kepler/audio/IAudioFocusAttributes.h>
#include <apmf/iface/com/amazon/kepler/audio/IAudioFocusAttributesBuilder.h>
#include <apmf/iface/com/amazon/kepler/audio/IAudioFocusSession.h>
#include <apmf/iface/com/amazon/kepler/audio/IAudioStream.h>
#include <apmf/iface/com/amazon/kepler/audio/IAudioStreamPlayback.h>
#include <apmf/iface/com/amazon/kepler/audio/IAudioStreamPlaybackBuilder.h>
#include <apmf/iface/com/amazon/kepler/audio/IFocusChangedListener.h>

#include "log.h"
#include "vega_audio.h"

namespace openplayx {

namespace {

namespace ka = apmf::iface::com::amazon::kepler::audio;
using apmf::Ptr;

// About 170 ms: enough for a busy television, little enough to pause at once.
constexpr int kMinimumFrames = 8192;
constexpr int kDuckedVolume = 25;

template <typename T>
T Constant(const char* name) {
  T value{};
  value.value = apmf::StringView(name);
  return value;
}

// Quiet while another app has the audio focus. The player keeps running, so
// the picture does not stop; Vega sends an app that should pause to the
// background.
struct FocusListener : apmf::ApmfBase<FocusListener, ka::IFocusChangedListener> {
  explicit FocusListener(std::atomic<int>& volume) : volume_(volume) {}
  void onFocusGranted() { Set("granted", 100); }
  void onFocusDucked() { Set("ducked", kDuckedVolume); }
  void onFocusPaused() { Set("paused", 0); }
  void onFocusStopped() { Set("stopped", 0); }
  void onFocusReleased() { Set("released", 0); }
  void onFocusMuted() { Set("muted", 0); }

  void Set(const char* what, int volume) {
    OPX_INFO << "Audio focus " << what;
    volume_ = volume;
  }
  std::atomic<int>& volume_;
};

class Stream {
 public:
  Stream(int sample_rate, int channels)
      : sample_rate_(sample_rate), frame_bytes_(2 * channels) {
    auto const process = apmf::GetProcessObject();
    auto const stream = process->getComponent("/com.amazon.kepler.audiostream")
                            .QueryInterface<ka::IAudioStream>();
    int32_t session = -1;
    if (auto const focus =
            process->getComponent("/com.amazon.kepler.audiofocus")
                .TryQueryInterface<ka::IAudioFocus>()) {
      focus_ = focus->makeAudioFocusSession();
      session = focus_->getSessionId();
      auto const builder = focus->makeAudioFocusAttributesBuilder();
      builder->usage(Constant<ka::AudioUsage>("MEDIA"));
      focus_attributes_ = builder->build();
      listener_ = Ptr<FocusListener>::Make(volume_);
      subscription_ = focus_->addFocusChangedListener(listener_);
    }
    ka::AudioConfig const config{
        sample_rate, Constant<ka::SampleFormat>("PCM_16_BIT"),
        Constant<ka::ChannelMask>(channels == 1 ? "MASK_MONO" : "MASK_STEREO"),
        ka::SampleLayout::INTERLEAVED};
    ka::AudioAttributes const attributes{
        Constant<ka::AudioContentType>("MOVIE"),
        Constant<ka::AudioUsage>("MEDIA"), ka::AudioFlags{},
        ka::AudioStreamTag{}};
    int32_t frames = 0;
    int32_t count = 0;
    stream->queryMinimumBufferInfo(config, attributes, &frames, &count);
    frames = std::max(frames, 256);
    count = std::max({count, 2, (kMinimumFrames + frames - 1) / frames});
    auto const builder = stream->makeAudioPlaybackBuilder();
    builder->audioConfig(config);
    builder->audioAttributes(attributes);
    builder->framesPerBuffer(frames);
    builder->bufferCount(count);
    if (session >= 0) builder->audioFocusSessionId(session);
    playback_ = builder->build();
    capacity_ = playback_->getFramesPerBuffer() * playback_->getBufferCount();
    OPX_INFO << "Audio " << sample_rate << " Hz, " << channels << " channels, "
             << playback_->getFramesPerBuffer() << " x "
             << playback_->getBufferCount() << " frames, latency "
             << playback_->getLatencyInMs() << " ms";
  }

  ~Stream() {
    try {
      playback_->pause();
      playback_->flush();
      playback_->stop();
      if (subscription_) subscription_->unsubscribe();
      if (focused_) focus_->releaseAudioFocus();
    } catch (std::exception const& e) {
      OPX_ERROR << "Closing audio: " << e.what();
    }
  }

  void Start() {
    if (focus_ && !focused_) {
      focused_ = true;
      try {
        focus_->requestAudioFocus(focus_attributes_);
      } catch (std::exception const& e) {
        // The listener reports when it is granted later.
        OPX_INFO << "Audio focus is delayed: " << e.what();
      }
    }
    playback_->start();
    running_ = true;
    changed_ = Clock::now();
  }

  void Pause() {
    playback_->pause();
    running_ = false;
  }

  void Reset() {
    playback_->pause();
    playback_->flush();
    running_ = false;
  }

  int Write(const void* data, int bytes) {
    int const volume = volume_;
    if (volume != applied_volume_) {
      playback_->setVolume(volume);
      applied_volume_ = volume;
    }
    return playback_->write(apmf::ArrayView<const uint8_t>(
        static_cast<const uint8_t*>(data), static_cast<size_t>(bytes)));
  }

  // Counts what is left in the buffer. getPresentedFrameCount() is no use: the
  // virtual device derives it from a clock that also runs during a pause.
  void State(int* queued, int* free, int* latency) {
    int const buffered = playback_->getNumBytesInPipeline() / frame_bytes_;
    auto const now = Clock::now();
    if (buffered != buffered_) {
      buffered_ = buffered;
      changed_ = now;
    }
    *queued = buffered;
    *free = std::max(capacity_ - buffered, 0);
    // The system takes whole periods; count the time within one.
    int64_t elapsed = 0;
    if (running_ && buffered > 0) {
      elapsed = std::min<int64_t>(
          std::chrono::duration_cast<std::chrono::milliseconds>(now - changed_)
              .count(),
          period_ms());
    }
    // The system's figure includes a full buffer.
    int64_t const buffer = int64_t{1000} * capacity_ / sample_rate_;
    *latency = static_cast<int>(
        std::max<int64_t>(playback_->getLatencyInMs() - buffer, 0) +
        (buffered > 0 ? period_ms() - elapsed : 0));
  }

  int capacity() const { return capacity_; }

 private:
  using Clock = std::chrono::steady_clock;

  int period_ms() const {
    return 1000 * playback_->getFramesPerBuffer() / sample_rate_;
  }

  int const sample_rate_;
  int const frame_bytes_;
  int capacity_ = 0;
  Ptr<ka::IAudioFocusSession> focus_;
  Ptr<ka::IAudioFocusAttributes> focus_attributes_;
  Ptr<FocusListener> listener_;
  Ptr<apmf::iface::com::amazon::apmf::ISubscription> subscription_;
  Ptr<ka::IAudioStreamPlayback> playback_;
  std::atomic<int> volume_{100};
  int applied_volume_ = 100;
  bool focused_ = false;
  // mpv calls Start and State from different threads, but under its lock.
  bool running_ = false;
  int buffered_ = 0;
  Clock::time_point changed_;
};

// The system interface reports errors as exceptions; mpv is C.
template <typename F>
bool Try(const char* what, F run) {
  try {
    run();
    return true;
  } catch (std::exception const& e) {
    OPX_ERROR << "Audio " << what << ": " << e.what();
    return false;
  }
}

Stream* Get(void* stream) { return static_cast<Stream*>(stream); }

constexpr OpxVegaAudio kAudio = {
    [](int sample_rate, int channels, int* buffer_frames) -> void* {
      Stream* stream = nullptr;
      Try("open", [&] {
        stream = new Stream(sample_rate, channels);
        *buffer_frames = stream->capacity();
      });
      return stream;
    },
    [](void* stream) { delete Get(stream); },
    [](void* stream) { Try("start", [&] { Get(stream)->Start(); }); },
    [](void* stream) { Try("pause", [&] { Get(stream)->Pause(); }); },
    [](void* stream) { Try("reset", [&] { Get(stream)->Reset(); }); },
    [](void* stream, const void* data, int bytes) {
      int written = -1;
      Try("write", [&] { written = Get(stream)->Write(data, bytes); });
      return written;
    },
    [](void* stream, int* queued, int* free, int* latency) {
      *queued = *free = *latency = 0;
      Try("state", [&] { Get(stream)->State(queued, free, latency); });
    },
};

}  // namespace

}  // namespace openplayx

const OpxVegaAudio* opx_vega_audio(void) { return &openplayx::kAudio; }
