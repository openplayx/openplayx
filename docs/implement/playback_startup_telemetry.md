# Playback startup telemetry

The PostHog event `playback_startup_completed` is the primary startup outcome.
Each attempt emits one `playback_requested`, then one terminal outcome with
`status=success|failed|cancelled|timeout`. A successful attempt also emits
`playback_started`. Both events share `playback_id` with playback progress and
completion. Only successful outcomes have `startup_ms`; every outcome has
`duration_ms`. `startup_metric_version=2` separates this instrumentation from
the older playing-state-only startup metric.

## Measurement boundaries

A source playback attempt starts in `PlaybackLauncher.select`, before source
resolution. This covers library versions, continue-watching and source browsing.
A file-picker attempt starts after the user chooses a file, excluding time spent
in the picker. The player adopts the same attempt rather than restarting its
clock. Desktop window creation is included by transferring the attempt snapshot
and original timestamp to the player engine. Within an engine durations use a
monotonic stopwatch; the cross-engine handoff uses the original wall timestamp.

First output is sampled only during startup, every 100 ms, with one statistics
request per attempt in flight. It does not treat a `playing` event as proof that
a video frame has appeared. Media changes invalidate late callbacks.

| `startup_boundary` | Meaning |
| --- | --- |
| `displayed_frame` | VLC reports at least one displayed picture |
| `estimated_frame` | mpv's existing statistics adapter estimates presented frames |
| `audio_output` | Audio-only media has played audio buffers |
| `playing_state` | Confirmed audio-only playback without buffer counters, or an engine with unsupported presentation APIs |

These are observations through the engine bridge, not exact hardware display
presentation timestamps. Video samples report `sample_interval_ms=100` and
`media_kind=video`; audio is classified separately. Compare like boundaries.
Do not mix estimated frames or playing-state fallback into a strict displayed
video frame latency chart. Unsupported or persistently unavailable counters can
produce an unknown/timeout result rather than a false first-frame measurement.

The 30-second telemetry timeout reports an outcome and stops the probe. It does
not stop playback. Playback succeeding after that limit does not change the
already reported startup outcome. Switching, stopping, disposing or abandoning
an unresolved selection reports cancellation; source/open failures report
failure. Recoverable stream fallback stays in the same attempt.

## Properties

All timestamps below are milliseconds since the request, not independently
additive durations:

- `resolve_ms`: source resolution completed.
- `connection_ms`: SMB connection and file stat completed (may use a warm lease).
- `open_started_ms`: the player starts opening the media.
- `ready_ms`: the first non-buffering playing state.
- `first_source_read_ms` / `first_source_byte_ms`: first media READ started /
  first nonempty upstream media data returned.
- `first_byte_ms`: first nonempty bytes available through the SMB gateway,
  including RAM or disk cache.
- `startup_ms`: first output observation on successful attempts.

`source_type`, `route=local|direct|relay|unknown`, `playback_engine=vlc|mpv|unknown`
and the analytics service's existing platform/app-version context support
breakdowns. Unknown values are retained when the route or engine is unavailable.
SMB startup also reports consumed cache bytes and upstream READ bytes (including
pipeline read-ahead), as `cache_read_bytes` and `source_read_bytes`.
`cache_status=hit` means at least some startup data was served from cache; it
does not imply the entire file or all of `moov` was cached. `miss`, `disabled`
and `unknown` are distinct. Detail-page preparation before the playback request
is excluded from startup traffic counters. Other source protocols do not yet
provide the detailed SMB cache/read milestones.

No titles, file paths, URLs, credentials, source IDs or Relay addresses enter
these events. Enum and numeric allowlists in `AnalyticsService` filter both
PostHog properties and the Sentry performance payload. Existing analytics
configuration and SDK batching remain in effect; unconfigured debug builds do
not upload PostHog events.

## Sentry and analysis

Sentry receives a sampled `playback.startup` transaction (20% sampling, other
new performance traces disabled by this sampler). It reconstructs source
resolution, player preparation and first output spans from recorded boundaries.
Optional connection, initial media READ and player-ready spans may overlap;
their durations must not be summed. These are retrospective spans, not an
end-to-end distributed Relay trace or a native demux/decode profiler.
Playback errors and lifecycle breadcrumbs carry the same `playback_id` for
lookup. Desktop analytics forwarding merges the owner's live SMB byte counters
before reporting and sends the Sentry trace from the owner.

For a PostHog dashboard, use `playback_startup_completed` with
`startup_metric_version=2`. Show P50/P95 `startup_ms` for successful video
samples, split by `startup_boundary`, route, cache status, platform, engine and
app version. Report failure/cancellation/timeout rates over all completed
startup outcomes separately. Keep the sample count visible. Existing
`playback_requested` provides the denominator when investigating attempts that
were lost to process termination before a terminal event could be queued.

No live dashboard or production test events are created by the code change.
Tests use in-memory capture and a no-network Sentry transport.
