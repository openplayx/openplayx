#!/usr/bin/env bash
# Builds the libraries bundled with the Vega OS app in a 64-bit ARM Linux
# container: aarch64 for the Vega Virtual Device on Apple silicon, armv7 for
# Fire TV sticks. Output: build/vega-native/<arch> and build/vega-native/include.
# Sources and builds stay in Docker volumes named after OPX_VEGA_VOLUME.
#   tool/vega/build_native.sh aarch64|armv7 [all|media|whisper|remote|sqlite]
set -euo pipefail

app="$(cd "$(dirname "$0")/../.." && pwd)"
workspace="$(dirname "$app")"

# Value of a constant in a package's build script.
pinned() { sed -n "s/^$2=//p" "$workspace/$1"; }

# The FFmpeg and mpv mirrors are private. Fetch them here, so that the container
# needs no GitHub credentials.
fetch_source() { # NAME URL REVISION
  local dir="$app/build/vega-native/src/$1"
  git -C "$dir" cat-file -e "$3^{commit}" 2>/dev/null && return
  rm -rf "$dir"
  git init -q "$dir"
  git -C "$dir" remote add origin "$2"
  git -C "$dir" fetch -q --depth 1 origin "$3"
  git -C "$dir" checkout -q --detach "$3"
}

if [[ "${1:-}" != --* ]]; then
  arch="${1:-}"
  case "$arch" in aarch64|armv7) ;; *) echo "Usage: $0 aarch64|armv7 [component]" >&2; exit 2 ;; esac
  image="openplayx/vega-native:$arch"
  cores="${OPX_VEGA_CPUS:-0-7}"
  volume="${OPX_VEGA_VOLUME:-opx-vega-native}"
  docker build -q --platform linux/arm64 --target "$arch" -t "$image" "$app/tool/vega" >/dev/null
  mkdir -p "$app/build/vega-native/$arch"
  case "${2:-all}" in all|media)
    fetch_source ffmpeg "${OPX_FFMPEG_GIT_URL:-https://github.com/openplayx/mirror-ffmpeg.git}" \
      "$(pinned ffmpeg-package/tool/build_ffmpeg.sh FFMPEG_REVISION)"
    fetch_source mpv "${OPX_MPV_GIT_URL:-https://github.com/openplayx/mirror-mpv.git}" \
      "$(pinned package-media/tool/build_mpv.sh MPV_REVISION)" ;;
  esac
  # The workspace is read-only: sources are copied to a volume, so a build
  # never touches the sibling packages' own outputs.
  exec docker run --rm --init --platform linux/arm64 --cpuset-cpus "$cores" \
    -v "$workspace:/workspace:ro" -v "$app/build/vega-native:/out" \
    -v "$volume-$arch:/work" -v "$volume-go:/home/build/go" ${OPX_SOURCE_MIRROR:+-e OPX_SOURCE_MIRROR} \
    "$image" bash /workspace/openplayx/tool/vega/build_native.sh --inside "$arch" "${2:-all}"
fi

if [ "$1" = --add-audio-output ]; then # MPV_SOURCE
  cp /workspace/openplayx/tool/vega/ao_vega.c \
    /workspace/openplayx/vega/runner/vega_audio.h "$2/audio/out/"
  sed -i "s#^    'audio/out/ao_pcm.c',#&\n    'audio/out/ao_vega.c',#" "$2/meson.build"
  sed -i -e 's/^extern const struct ao_driver audio_out_null;/&\nextern const struct ao_driver audio_out_vega;/' \
    -e 's/^\/\/ native:/&\n    \&audio_out_vega,/' "$2/audio/out/ao.c"
  grep -q '&audio_out_vega' "$2/audio/out/ao.c" && grep -q ao_vega "$2/meson.build"
  exit
fi

arch="$2"
component="$3"
case "$arch" in
  aarch64) target=linux-arm64 ;;
  armv7) target=linux-armv7 ;;
esac

# The packages' scripts know no 32-bit Linux; teach the copies. Meson runs test
# programs of a cross build only through a wrapper; Docker runs them as they are.
allow_armv7() { # SCRIPT
  [ "$arch" = armv7 ] || return 0
  sed -i -e 's#linux-x86_64/x86_64) ;;#linux-x86_64/x86_64|linux-armv7/armv7l) ;;#' \
    -e 's#system=linux; cpu="$(uname -m)"; family="$cpu"#system=linux; cpu=armv7; family=arm#' \
    -e "s#^  echo \"\[binaries\]\"#&; echo \"exe_wrapper = 'env'\"#" "$1"
  grep -q linux-armv7/armv7l "$1"
}

# Downloads that a developer's checkout has already are optional.
copy() { # PACKAGE PATH...
  local package="$1" path
  shift
  mkdir -p "/work/$package"
  for path in "$@"; do
    [ -e "/workspace/$package/$path" ] || [[ "$path" != third_party/* ]] || continue
    mkdir -p "/work/$package/$(dirname "$path")"
    rsync -a "/workspace/$package/$path" "/work/$package/$(dirname "$path")/"
  done
}

use_source() { # NAME DIRECTORY REVISION
  git -C "$2" cat-file -e "$3^{commit}" 2>/dev/null && return
  rm -rf "$2"
  mkdir -p "$2"
  rsync -a "/out/src/$1/" "$2/"
}

# Forgets a finished build when one of the files in tool/vega differs from then.
changed() { # FINGERPRINT FILE...
  local fingerprint="$1" stamp="$1.vega" sum
  shift
  sum="$(cd /workspace/openplayx/tool/vega && cat "$@" | sha256sum)"
  [ "$(cat "$stamp" 2>/dev/null)" = "$sum" ] && return
  rm -f "$fingerprint"
  mkdir -p "$(dirname "$stamp")"
  echo "$sum" > "$stamp"
}

finish() { # FILE
  if readelf -d "$1" | grep NEEDED | grep -E 'libstdc|libgcc_s|libz\.|fontconfig|asound|pulse'; then
    echo "$1 needs a library that Vega apps may not link" >&2
    exit 1
  fi
  # Vega ends the app at the first call of a missing function.
  if nm -D --undefined-only "$1" | grep ' U ' | grep -v @ |
    grep -vE ' (av|sws|swr)[a-z]*_| egl[A-Z]'; then
    echo "$1 has undefined symbols" >&2
    exit 1
  fi
  strip --strip-unneeded -o "/out/$arch/.$(basename "$1").part" "$1"
  mv -f "/out/$arch/.$(basename "$1").part" "/out/$arch/$(basename "$1")"
}

build_media() {
  local ffmpeg=/work/ffmpeg-package media=/work/package-media library
  copy ffmpeg-package tool src third_party/deps/downloads
  copy package-media tool third_party/downloads
  git config --global --add safe.directory '*'
  use_source ffmpeg "$ffmpeg/third_party/ffmpeg/src/ffmpeg-git" \
    "$(pinned ffmpeg-package/tool/build_ffmpeg.sh FFMPEG_REVISION)"
  use_source mpv "$media/third_party/mpv-src/$target/mpv" \
    "$(pinned package-media/tool/build_mpv.sh MPV_REVISION)"
  allow_armv7 "$ffmpeg/tool/build_codec_deps.sh"
  allow_armv7 "$media/tool/build_mpv.sh"
  # The packages' fingerprints do not know about this image and our changes.
  changed "$ffmpeg/third_party/ffmpeg/$target/BUILD_FINGERPRINT" Dockerfile
  bash "$ffmpeg/tool/build_ffmpeg.sh" "$target"
  # libmpv for this system: no Fontconfig, PulseAudio or ALSA, which apps may
  # not link, and an audio output of its own. Without shaderc, Vulkan and
  # Wayland in this image it keeps to EGL.
  sed -i -e 's/-Dfontconfig=enabled -Ddirectwrite=disabled/-Dfontconfig=disabled -Ddirectwrite=disabled -Drequire-system-font-provider=false/' \
    -e 's/-Dpulse=enabled -Dalsa=enabled/-Dpulse=disabled -Dalsa=disabled/' \
    -e '\#apply "$root/tool/patches/libmpv-renderer-capabilities.patch"#a bash /workspace/openplayx/tool/vega/build_native.sh --add-audio-output "$mpv_src"' \
    "$media/tool/build_mpv.sh"
  grep -q add-audio-output "$media/tool/build_mpv.sh"
  changed "$media/third_party/mpv/$target/BUILD_FINGERPRINT" Dockerfile ao_vega.c \
    build_native.sh ../../vega/runner/vega_audio.h
  bash "$media/tool/build_mpv.sh" "$target"
  cmake -S "$ffmpeg/src" -B /work/bridge -G Ninja -DOPX_FFMPEG_PREFIX="$ffmpeg/third_party/ffmpeg/$target" -DCMAKE_BUILD_TYPE=Release >/dev/null
  cmake --build /work/bridge
  patchelf --set-rpath '$ORIGIN' /work/bridge/libopenplayx_ffmpeg.so
  mkdir -p /out/include/mpv
  cp "$media/third_party/mpv/$target/include/mpv/"*.h /out/include/mpv/
  for library in "$ffmpeg/third_party/ffmpeg/$target/bundle/"* \
    "$media/third_party/mpv/$target/bundle/libmpv.so.2" /work/bridge/libopenplayx_ffmpeg.so; do
    finish "$library"
  done
}

build_whisper() {
  copy package-whisper tool src
  mkdir -p /work/package-whisper/third_party/whisper/src
  cp /workspace/package-whisper/third_party/whisper/src/*.tar.gz \
    /work/package-whisper/third_party/whisper/src/ 2>/dev/null || true
  bash /work/package-whisper/tool/build_whisper.sh "$target"
  cmake -S /work/package-whisper/src -B /work/whisper-bridge -G Ninja \
    -DOPX_WHISPER_PREFIX="/work/package-whisper/third_party/whisper/$target" -DCMAKE_BUILD_TYPE=Release >/dev/null
  cmake --build /work/whisper-bridge
  finish /work/whisper-bridge/libopenplayx_whisper.so
}

build_remote() {
  copy openplayx native/remote_access
  (
    cd /work/openplayx/native/remote_access
    CGO_ENABLED=1 go build -trimpath -ldflags='-s -w' -tags with_reality,with_utls \
      -buildmode=c-shared -o /work/libopenplayx_remote.so .
  )
  finish /work/libopenplayx_remote.so
}

# Same version and options as the webOS app (tool/webos/build_native.sh).
build_sqlite() {
  local recipe=/workspace/openplayx/tool/webos/build_native.sh name archive checksum options
  name="$(sed -n 's/^  local name=//p' "$recipe")"
  checksum="$(sed -n 's/^sqlite_sha256=//p' "$recipe")"
  options="$(sed -n '/^sqlite_options="/,/"$/p' "$recipe" | sed 's/^sqlite_options="//; s/"$//')"
  archive="/work/$name.zip"
  [ -f "$archive" ] || curl -fsSL --proto '=https' "https://sqlite.org/2026/$name.zip" -o "$archive"
  printf '%s  %s\n' "$checksum" "$archive" | sha256sum -c -
  unzip -qo "$archive" -d /work
  # shellcheck disable=SC2086
  gcc -O2 -fPIC -shared $options "/work/$name/sqlite3.c" -Wl,-Bsymbolic -Wl,-z,defs \
    -Wl,-soname,libopenplayx_sqlite3.so -lm -ldl -lpthread -o /work/libsqlite3.so
  finish /work/libsqlite3.so
}

case "$component" in
  media|whisper|remote|sqlite) "build_$component" ;;
  all) for name in sqlite remote whisper media; do "build_$name"; done ;;
  *) echo "Unknown component $component" >&2; exit 2 ;;
esac
