# Persistent SMB video cache

The other sources share this pool, see [video_cache.md](video_cache.md#sources),
and the preparation of an index below.

SMB playback uses one device-local disk pool for MP4 indexes (`moov`), consumed
video ranges and SMB pipeline read-ahead, including bytes not yet watched. Its
size, eviction order, protection of free space and read-ahead are described in
[video_cache.md](video_cache.md). Settings → Video cache also offers a confirmed
clear action; Off empties the pool and disables preparation and further writes.

The pool lives in the app cache directory under `video-pool-v1`. Its SQLite
index and binary blocks survive ordinary app exits and restarts. There is no
disk TTL: blocks remain until eviction, explicit clearing, source version
invalidation or operating-system cache removal. All accounts and sources share
the size limit, while their cached contents are isolated by a hashed account /
source / credential namespace. File paths and credentials are not stored in
plain text. Size, modification time and creation time identify a file version.
Authentication and a fresh source stat still run before playback resolves.

## Storage and playback

`VideoCachePool` persists byte ranges at their original file offsets, checksums,
LRU ordering, quota and clear generations. Staged blobs are renamed before
publishing their records; startup reconciles missing, truncated and orphaned
files. Corrupt blocks are removed and read from the source again. A damaged
SQLite index can be rebuilt. SQLite writer transactions also coordinate
different Flutter engines sharing this directory. The quota measures stored
media blocks; the SQLite index has a small additional overhead.

`CachedVideoReader` reads disk ranges first and opens the source lazily for
holes. A controller observer captures the pinned SMB implementation's internal
READ pipeline, so its read-ahead is retained even when playback stops before
consuming it. Source errors retain their usual behavior; disk failures fall
back to source reads. Cache clearing invalidates writes already in flight.
New network reads after clearing may populate the pool again during playback.
Media files on the source are never rewritten.

The HTTP gateway can also serve a process-local `Mp4IndexCache` snapshot. This
64 MiB RAM layer (16 MiB per entry, five-minute expiry) is a fast path over the
persistent pool. RAM hits touch the corresponding disk blocks' LRU ordering.
Clearing empties both layers. Cached bytes do not advance the SMB network read
ramp, keeping the first real network read small.

## Index preparation

Opening a media detail page prepares the first MP4/M4V/MOV whose source offers
`SourcePlaybackPreparationCapability` after a 350 ms debounce: SMB, WebDAV, S3,
FTP, SFTP and the original files of Jellyfin, Emby and Plex outside the local
network, and cloud drives. DLNA is only reached in the local network, where the
index arrives at once. The page asks each version in turn until a source accepts. All but SMB read the index
through `prepareMp4Index` into the disk pool, so they need the video cache and a
file version. The rest of this section describes SMB.

Preparation reads a bounded probe prefix and the `moov` box, supporting indexes at either the head or tail. These reads use the disk pool,
so a retained index can be reused after restarting the app. A second metadata
check prevents publishing a RAM entry for a file changed during preparation.

Preparation uses the existing RemoteTransport authorization and network policy
on both metered and unmetered routes. Its large read owns an independent,
cancellable SMB socket; it cannot destroy browsing or playback connections.
Leaving or covering the detail page, starting playback, entering the background
or retiring the source cancels preparation. Cancellation drops its RAM scope
but keeps already downloaded disk blocks. Preparation can consume billable
Relay traffic under the user's existing policy.

Incomplete, malformed or oversized indexes use ordinary playback. Disk caching
still retains the ranges actually read. Preparation shifts index transfer ahead
of playback; it does not impose a fixed wait or guarantee a particular phone
startup time.

## Validation

Tests cover persistent blocks / quota / LRU across pool reopening, source and
version isolation, sparse ranges, quota reduction and disabling, corruption
recovery, multiple SQLite connections, clearing with active downloads, and
cache-only readers that never open upstream. A real SMB reader with a fake
controller verifies that unconsumed pipeline read-ahead survives reopening.
The SMB provider plus HTTP gateway integration verifies byte-exact replay after
restart and re-download after file changes. Settings tests cover capacity
persistence, usage, clear confirmation and mobile / desktop layouts.

Related regressions cover MP4 parsing, range boundaries, read ramps, metered
authorization, SMB reconnect, source lifecycle and detail-page cancellation.
Phone end-to-end startup remains subject to device testing.
