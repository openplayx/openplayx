// libmpv audio output for Vega OS. PulseAudio and ALSA exist on the device,
// but apps may not link them. tool/vega/build_native.sh adds it to mpv.
#include <dlfcn.h>
#include <stdlib.h>

#include "audio/format.h"
#include "common/msg.h"
#include "internal.h"
#include "vega_audio.h"

struct priv {
    const OpxVegaAudio *api;
    void *stream;
    bool started;
    bool paused;
};

static void uninit(struct ao *ao)
{
    struct priv *p = ao->priv;
    if (p->stream)
        p->api->close(p->stream);
    p->stream = NULL;
}

static int init(struct ao *ao)
{
    struct priv *p = ao->priv;
    const char *runner = getenv("OPX_VEGA_RUNNER");
    void *library = runner ? dlopen(runner, RTLD_NOW | RTLD_NOLOAD) : NULL;
    const OpxVegaAudio *(*get)(void) =
        library ? (const OpxVegaAudio *(*)(void))dlsym(library, "opx_vega_audio") : NULL;
    if (!get) {
        MP_ERR(ao, "The app offers no audio output\n");
        return -1;
    }
    p->api = get();
    ao->format = AF_FORMAT_S16;
    ao->channels = (struct mp_chmap)MP_CHMAP_INIT_STEREO;
    int frames = 0;
    p->stream = p->api->open(ao->samplerate, ao->channels.num, &frames);
    if (!p->stream && ao->samplerate != 48000) {
        ao->samplerate = 48000;
        p->stream = p->api->open(ao->samplerate, ao->channels.num, &frames);
    }
    if (!p->stream)
        return -1;
    ao->device_buffer = frames;
    return 0;
}

static void reset(struct ao *ao)
{
    struct priv *p = ao->priv;
    p->api->reset(p->stream);
    p->started = p->paused = false;
}

static void start(struct ao *ao)
{
    struct priv *p = ao->priv;
    p->api->start(p->stream);
    p->started = true;
    p->paused = false;
}

static bool set_pause(struct ao *ao, bool paused)
{
    struct priv *p = ao->priv;
    if (paused) {
        p->api->pause(p->stream);
    } else {
        p->api->start(p->stream);
    }
    p->paused = paused;
    return true;
}

static bool audio_write(struct ao *ao, void **data, int samples)
{
    struct priv *p = ao->priv;
    int bytes = samples * ao->sstride;
    return p->api->write(p->stream, data[0], bytes) == bytes;
}

static void get_state(struct ao *ao, struct mp_pcm_state *state)
{
    struct priv *p = ao->priv;
    int latency = 0;
    p->api->state(p->stream, &state->queued_samples, &state->free_samples, &latency);
    state->delay = state->queued_samples / (double)ao->samplerate + latency / 1000.0;
    state->playing = p->started && (p->paused || state->queued_samples > 0);
}

const struct ao_driver audio_out_vega = {
    .description = "Vega OS audio output",
    .name = "vega",
    .init = init,
    .uninit = uninit,
    .reset = reset,
    .start = start,
    .set_pause = set_pause,
    .write = audio_write,
    .get_state = get_state,
    .priv_size = sizeof(struct priv),
};
