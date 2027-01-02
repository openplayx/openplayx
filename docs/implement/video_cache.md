# Video cache: size, read-ahead and eviction

The free space decides how much can be cached, the connection how much needs to
be, and the viewer's position which part. Storage, isolation and the MP4 index
are described in [mp4_index_cache.md](mp4_index_cache.md).

| Part | File |
| --- | --- |
| Limit | `lib/data/sources/video_cache_budget.dart` |
| Storage, eviction, space checks | `lib/data/sources/video_cache_pool.dart` |
| Read-ahead of one playback, metrics | `lib/data/sources/video_cache_session.dart` |
| Targets per source, adjustment | `lib/data/sources/video_read_ahead.dart` |
| Free space of the volume | `lib/data/storage/volume_space.dart` |

## Limit

One limit covers all videos. **Automatic**, the default, is 5 % of the free space
plus what the cache already holds, at most 2 GiB. Automatic and chosen limits
always leave 1 GiB to the system, and less than 32 MiB counts as no cache. A
limit that was saved before Automatic existed was chosen by the user and stays.

The limit is computed at the start, for a new setting, and every 30 seconds while
the cache is in use. Changes below 10 % are ignored, except below 2 GiB of free
space. Every write also checks the real free space; at the reserve the cache
shrinks and stops growing until there is space again. A refused write pauses
writing for 30 seconds. Playback goes on from the source in all these cases. If
the system does not report the free space, the cache does not grow.

## Eviction

1. Blocks without a valid record, at the start.
2. Other videos, least recently used first.
3. The playing video: farthest past first, up to 30 seconds behind the viewer.
4. The playing video: farthest future first, down to the read-ahead window.

The window around the viewer is only given up when the limit itself shrinks. Data
farther ahead never replaces nearer data. Downloads, artwork and history are
outside the pool.

## Read-ahead

The player reports its position through `PlayableStream.playhead` every two
seconds and at once after a jump or pause; desktop player windows forward it to
the main engine, which owns the source. The first report comes two seconds after
opening, or after the jump to the saved position, so reading ahead neither delays
the start of playback nor fetches a beginning that nobody watches.

| Source | Initially | At most |
| --- | --- | --- |
| Local file | – | – |
| LAN: SMB, media servers, S3, DLNA | 5 s | 15 s |
| LAN: WebDAV, FTP, SFTP | 10 s | 30 s |
| Internet, Relay | 15 s | 60 s |
| Hardly faster than the video | 30 s | 120 s |

Throughput is measured only while a read is under way, smoothed, and compared
with the average bitrate of the file. Three agreeing measurements change the
target: 1–1.5 times the bitrate extends it, more than 3 times returns it to the
initial value, and below 1 it stays bounded, since no buffer makes up for that.
The window takes at most 60 % of the limit, shared by the videos playing.

What the player already holds in memory is not fetched again. Reads of the player
go first, and one that meets a block on its way waits for it instead of
transferring it twice. A long jump, another video or leaving ends the old reads.
Paused, the window is filled once; paused in the background, not at all.

## Sources

SMB, WebDAV, S3, FTP, SFTP, cloud drives, DLNA and the original files of media
servers use all of this. A source needs positioned reads, a known length and a
file version (size and modification time or similar) to be cached safely.
Without a version, or with the cache switched off, playback still goes through
the same reader and gateway, only without disk and read-ahead. Conversions of a
media server, live streams and servers without byte ranges are passed on as they
come. Torrent playback is not part of this.

`StreamRangeRandomAccessFile` (`stream_range_reader.dart`) reads all of them but
SMB and local files:

- **Player reads** use one open-ended transfer; a short jump forward reads on
  in it.
- **Read-ahead over HTTP** asks for each 1 MiB block alone and takes the answer
  to its end. Its connections, one in the LAN and three elsewhere, are reused and
  are free between two windows.
- **Read-ahead over FTP and SFTP** is one transfer that goes on from window to
  window, since another one costs FTP a login.
- **Connections**: a client may open the configured number of requests plus the
  read-ahead, two for the player and one for the progress report
  (`sourceHttpConnections`). Playback never keeps the App waiting, not even with a
  limit of one.
- **Silence** longer than the request timeout of the source counts as a broken
  transfer. Only time in which the reader waits for bytes counts, so a paused
  player does not trigger it.
- **Resuming**: broken transfers, HTTP 429 and 5xx (except 501) are asked again
  at the current position after 0.2, 0.8 and 2 seconds, or after `Retry-After`
  when that is longer. More than 30 seconds, 403, 404 and other refusals are
  final. Received bytes start the count over.
- **Outages**: once the player has got something, a source that cannot be reached
  (lost connection, HTTP 502 to 504) is asked again for up to 2 minutes: every
  half second while no connection can be made, every 2 seconds while a gateway or
  Connector answers for it. libVLC takes a stream that breaks off for the end of
  the film, so the stream stays open and the film goes on in place. This includes
  a jump during the outage, and SMB. Only the three latest requests of a player wait
  this long, and none after the viewer left. Useless answers, such as HTTP 500
  or a transfer that ends early, keep the three attempts (`read_patience.dart`).
- **Jumps** (`stream_gateway.dart`): a player that waits for bytes follows a jump
  only when it gets some, and closes the old request only when the new one is
  answered. So the first read after a lost connection is small, the newest request
  goes first, and a request ends at once when the player closes its connection
  (`hang_up_server.dart`), which dart:io itself notices late. Otherwise reads for
  the old place hold up the picture on a slow line.
- **Opening**: the question for the length and version of a file follows the
  same rules when it is answered with 429 or 503, within half the request timeout
  of the source. A longer wait is reported as a busy source at once, and leaving
  ends the wait. Listings and scans do not wait.

The numbers are first values. `playback_cache_finished` (see `POSTHOG.md`) reports
hits, transferred and unused bytes to tune them.
