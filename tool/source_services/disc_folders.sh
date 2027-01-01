#!/usr/bin/env bash
# Scans sources that hold unpacked Blu-rays and DVDs: each disc must enter the
# library as its film or episodes, not as the loose files it consists of. Real
# SMB, WebDAV, FTP, SFTP, S3 and DLNA servers in their own containers, on their
# own ports and with made-up discs, so running services are not touched.
set -euo pipefail
cd "$(dirname "$0")/../.."
name="openplayx-discs-$$"
work="$(mktemp -d)"
cleanup() {
  for kind in smb webdav ftp sftp s3 dlna; do
    docker rm -f "$name-$kind" >/dev/null 2>&1 || true
  done
  rm -rf "$work"
}
trap cleanup EXIT
# Keep in sync with disc_folders_test.dart. MiniDLNA lists only files it can
# read as video, so every clip starts with a real one; the rest is a hole that
# takes no space on the disk.
ffmpeg -v error -f lavfi -i testsrc=size=320x240:rate=25 -t 2 -c:v mpeg2video -f mpegts "$work/clip.m2ts"
ffmpeg -v error -f lavfi -i testsrc=size=320x240:rate=25 -t 2 -c:v mpeg2video -f vob "$work/clip.vob"
clip() { # file, size in MB
  local ext="${1##*.}"
  mkdir -p "$(dirname "$1")"
  cp "$work/clip.$(tr '[:upper:]' '[:lower:]' <<<"$ext")" "$1"
  perl -e 'truncate($ARGV[0], $ARGV[1] * 1048576) or die $!' "$1" "$2"
}
bluray() { # folder, then clip=size in MB
  local disc="$1" clip; shift
  mkdir -p "$disc"/BDMV/{PLAYLIST,CLIPINF,AUXDATA,BACKUP/PLAYLIST} "$disc/CERTIFICATE"
  for file in BDMV/index.bdmv BDMV/MovieObject.bdmv BDMV/BACKUP/index.bdmv BDMV/PLAYLIST/00800.mpls \
    BDMV/BACKUP/PLAYLIST/00800.mpls CERTIFICATE/id.bdmv; do echo x >"$disc/$file"; done
  for clip; do
    clip "$disc/BDMV/STREAM/${clip%=*}.m2ts" "${clip#*=}"
    echo x >"$disc/BDMV/CLIPINF/${clip%=*}.clpi"
  done
}
media="$work/media"
bluray "$media/Arrival (2016)" 00000=2 00001=40 00002=60 00003=12 00800=30720 00801=90
bluray "$media/Friends S01 Disc 1" 00001=30 00002=5120 00003=9216 00004=5000
dvd="$media/Heat (1995)/VIDEO_TS"
clip "$dvd/VIDEO_TS.VOB" 5
clip "$dvd/VTS_01_0.VOB" 1
clip "$dvd/VTS_01_1.VOB" 30
clip "$dvd/VTS_02_0.VOB" 600
for part in 1=1024 2=1024 3=100; do clip "$dvd/VTS_02_${part%=*}.VOB" "${part#*=}"; done
for file in VIDEO_TS VTS_01_0 VTS_02_0; do for ext in IFO BUP; do echo x >"$dvd/$file.$ext"; done; done
mkdir "$media/Heat (1995)/AUDIO_TS"
clip "$media/Kids/Totoro (1988)/video_ts/vts_01_0.vob" 2
clip "$media/Kids/Totoro (1988)/video_ts/vts_01_1.vob" 900
cp test/fixtures/test_video_short.mp4 "$media/Plain (2020).mp4"
chmod -R a+rX "$work"

image() { sed -n "s|^ *image: \($1.*\)|\1|p" tool/source_services/compose.yaml | head -1; }
account=(--read-only --user openplayx-test --pass test-only-password)
serve() { # kind, port arguments, rclone arguments
  local kind="$1" ports="$2"; shift 2
  # shellcheck disable=SC2086
  docker run -d --name "$name-$kind" $ports -v "$work:/data:ro" "$(image rclone/)" serve "$@" >/dev/null
}
serve webdav '-p 127.0.0.1:28083:8080' webdav /data --addr :8080 "${account[@]}"
serve ftp '-p 127.0.0.1:22126:2121 -p 127.0.0.1:32030-32039:32030-32039' ftp /data --addr :2121 \
  "${account[@]}" --passive-port 32030-32039 --public-ip 127.0.0.1
serve sftp '-p 127.0.0.1:22227:2022' sftp /data --addr :2022 "${account[@]}"
# Without an ETag the server need not read the large files for each listing.
serve s3 '-p 127.0.0.1:29003:9000' s3 /data --addr :9000 --read-only --etag-hash= \
  --auth-key openplayx-test,test-only-password
docker run -d --name "$name-smb" -p 127.0.0.1:20448:445 -e NAME=media -e USER=openplayx-test \
  -e PASS=test-only-password -e RW=false -v "$media:/storage:ro" "$(image dockurr/samba)" >/dev/null
docker run -d --name "$name-dlna" -p 127.0.0.1:28201:8200 -e MINIDLNA_MEDIA_DIR=/media \
  -e MINIDLNA_PORT=8200 -v "$media:/media:ro" "$(image vladgh/)" >/dev/null
for port in 28083 22126 22227 29003 20448 28201; do
  for _ in $(seq 60); do nc -z 127.0.0.1 "$port" 2>/dev/null && break; sleep 0.5; done
done
sleep 5
if [ -n "${DISC_SHELL:-}" ]; then bash -c "$DISC_SHELL"; fi
flutter test --no-pub tool/source_services/disc_folders_test.dart "$@"
