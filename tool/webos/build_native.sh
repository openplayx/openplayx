#!/usr/bin/env bash
# Cross-compiles the libraries bundled with the webOS app. Runs on x86-64 Linux
# with LG's webOS NDK, for example in LG's flutter-webos Dev Container.
set -euo pipefail

app="$(cd "$(dirname "$0")/../.." && pwd)"
workspace="$(dirname "$app")"
ndk="${WEBOS_FLUTTER_NDK_ENV:?Set WEBOS_FLUTTER_NDK_ENV to the environment-setup file of the webOS NDK}"
set +u
# shellcheck disable=SC1090
. "$ndk"
set -u
sysroot="$SDKTARGETSYSROOT"
work="$app/build/webos-native"
lib="$work/lib"
jobs="${OPX_WEBOS_JOBS:-$(nproc)}"
mkdir -p "$lib"

# The NDK keeps target flags in CC and CXX. Wrappers give every build system a
# plain compiler path. Each component gets its own optimization flags.
unset CFLAGS CXXFLAGS CPPFLAGS LDFLAGS
wrap() {
  local temporary
  temporary="$(mktemp "$work/$1.XXXXXX")"
  printf '#!/usr/bin/env bash\nexec %s "$@"\n' "$2" > "$temporary"
  chmod 755 "$temporary"
  mv -f "$temporary" "$work/$1"
}
cross="$CROSS_COMPILE"
wrap cc "$CC"
wrap cxx "$CXX"
cc="$work/cc"
cxx="$work/cxx"
# The calling shell's compiler variables would reach host tools of the builds.
unset CC CXX CPP LD AS

download() { # URL FILE CHECKSUM ALGORITHM
  if [ ! -f "$2" ]; then
    curl -fsSL --proto '=https' --proto-redir '=https' --retry 2 "$1" -o "$2.part"
    mv "$2.part" "$2"
  fi
  printf '%s  %s\n' "$3" "$2" | "sha${4}sum" -c -
}

finish() { # NAME
  "${cross}strip" --strip-unneeded "$work/$1"
  mv -f "$work/$1" "$lib/$1"
}

# flutter-webos does not package Dart native assets, so package:sqlite3 needs
# its library from here. The options are the defaults of that package.
build_sqlite() {
  local name=sqlite-amalgamation-3550000
  local archive="$work/$name.zip"
  download "https://sqlite.org/2026/$name.zip" "$archive" "$sqlite_sha256" 256
  python3 -I -m zipfile -e "$archive" "$work"
  # shellcheck disable=SC2086
  "$cc" -O2 -fPIC -shared $sqlite_options -I"$work/$name" "$work/$name/sqlite3.c" \
    -Wl,-Bsymbolic -Wl,-z,defs -Wl,-soname,libopenplayx_sqlite3.so -lm -ldl -lpthread \
    -o "$work/libsqlite3.so"
  finish libsqlite3.so
}
sqlite_sha256=c3408626159420e3096ff78825648787eb92e3e1250ecbae1ea096cfeb1fd782
sqlite_options="-DSQLITE_ENABLE_DBSTAT_VTAB -DSQLITE_ENABLE_FTS5 -DSQLITE_ENABLE_RTREE
  -DSQLITE_ENABLE_MATH_FUNCTIONS -DSQLITE_DQS=0 -DSQLITE_DEFAULT_MEMSTATUS=0
  -DSQLITE_TEMP_STORE=2 -DSQLITE_MAX_EXPR_DEPTH=0 -DSQLITE_STRICT_SUBTYPE=1
  -DSQLITE_OMIT_AUTHORIZATION -DSQLITE_OMIT_DECLTYPE -DSQLITE_OMIT_DEPRECATED
  -DSQLITE_OMIT_PROGRESS_CALLBACK -DSQLITE_OMIT_SHARED_CACHE
  -DSQLITE_OMIT_TCL_VARIABLE -DSQLITE_OMIT_TRACE -DSQLITE_USE_ALLOCA
  -DSQLITE_ENABLE_SESSION -DSQLITE_ENABLE_PREUPDATE_HOOK -DSQLITE_UNTESTABLE
  -DSQLITE_HAVE_ISNAN -DSQLITE_HAVE_LOCALTIME_R -DSQLITE_HAVE_LOCALTIME_S
  -DSQLITE_HAVE_MALLOC_USABLE_SIZE -DSQLITE_HAVE_STRCHRNUL
  -DSQLITE_ENABLE_BATCH_ATOMIC_WRITE"

build_x264() {
  local prefix="$work/x264-install" checksum url source
  read -r _ checksum url < <(awk '$1 == "x264" {print; exit}' \
    "$workspace/ffmpeg-package/tool/codec-deps.tsv")
  source="$work/x264-$checksum"
  download "$url" "$work/x264-$checksum.tar.gz" "$checksum" 256
  if [ ! -f "$source/configure" ]; then
    mkdir -p "$source"
    tar -xzf "$work/x264-$checksum.tar.gz" -C "$source" --strip-components=1
  fi
  (
    cd "$source"
    CC="$cc" ./configure --host=arm-linux-gnueabi --cross-prefix="$cross" \
      --prefix="$prefix" --enable-static --enable-pic --disable-cli \
      --disable-opencl --disable-asm
    make -j"$jobs"
    make install
  )
}

build_ffmpeg() {
  local package="$workspace/ffmpeg-package"
  local source="$package/third_party/ffmpeg/src/ffmpeg-git"
  local prefix="$work/ffmpeg-install" revision
  revision="$(sed -n 's/^FFMPEG_REVISION=//p' "$package/tool/build_ffmpeg.sh")"
  if [ ! -x "$source/configure" ] || [ "$(git -C "$source" rev-parse HEAD)" != "$revision" ]; then
    source="$work/ffmpeg-source"
    if [ ! -d "$source/.git" ]; then git init -q "$source"; fi
    git -C "$source" fetch --depth 1 https://github.com/openplayx/mirror-ffmpeg.git "$revision"
    git -C "$source" checkout -q --detach FETCH_HEAD
  fi
  build_x264
  mkdir -p "$work/ffmpeg-build"
  (
    cd "$work/ffmpeg-build"
    export PKG_CONFIG_LIBDIR="$work/x264-install/lib/pkgconfig"
    export PKG_CONFIG_PATH=
    export PKG_CONFIG_SYSROOT_DIR=
    "$source/configure" --prefix="$prefix" --target-os=linux --arch=arm --cpu=cortex-a9 \
      --enable-cross-compile --cross-prefix="$cross" --cc="$cc" --cxx="$cxx" --sysroot="$sysroot" \
      --pkg-config=pkg-config --pkg-config-flags=--static --enable-pic --enable-static --disable-shared \
      --disable-programs --disable-doc --disable-debug --disable-autodetect \
      --enable-zlib --enable-gpl --enable-libx264 --enable-network --disable-avdevice \
      --disable-encoders --enable-encoder=png,mjpeg,aac,pcm_s16le,mpeg4,libx264,subrip,webvtt \
      --disable-muxers --enable-muxer=mp4,ipod,matroska,webm,wav,mp3,flac,ogg,opus,srt,ass,webvtt,sup,mpeg2vob
    make -j"$jobs"
    make install
  )
  "$cc" -O2 -fPIC -shared -fvisibility=hidden -DDART_SHARED_LIB \
    -I"$prefix/include" "$package/src/opx_media.c" \
    -L"$prefix/lib" -Wl,--start-group -lavformat -lavcodec -lavfilter -lswscale \
    -lswresample -lavutil "$work/x264-install/lib/libx264.a" \
    -Wl,--end-group -lz -lm -lpthread -ldl -latomic \
    -Wl,--version-script="$package/src/exports.map" -Wl,-Bsymbolic -Wl,-z,defs \
    -o "$work/libopenplayx_ffmpeg.so"
  finish libopenplayx_ffmpeg.so
}

build_whisper() {
  local package="$workspace/package-whisper" version checksum source prefix
  version="$(sed -n 's/^WHISPER_VERSION=//p' "$package/tool/build_whisper.sh")"
  checksum="$(sed -n 's/^WHISPER_SHA256=//p' "$package/tool/build_whisper.sh")"
  source="$work/whisper.cpp-$version"
  prefix="$work/whisper-install"
  download "https://github.com/ggml-org/whisper.cpp/archive/refs/tags/v$version.tar.gz" \
    "$work/whisper-$version.tar.gz" "$checksum" 256
  [ -d "$source" ] || tar -xzf "$work/whisper-$version.tar.gz" -C "$work"
  cmake -S "$source" -B "$work/whisper-build" -G Ninja \
    -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_SYSTEM_PROCESSOR=armv7l \
    -DCMAKE_C_COMPILER="$cc" -DCMAKE_CXX_COMPILER="$cxx" \
    -DCMAKE_AR="$(command -v "${cross}ar")" -DCMAKE_RANLIB="$(command -v "${cross}ranlib")" \
    -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX="$prefix" -DCMAKE_INSTALL_LIBDIR=lib \
    -DCMAKE_POSITION_INDEPENDENT_CODE=ON -DBUILD_SHARED_LIBS=OFF \
    -DWHISPER_BUILD_TESTS=OFF -DWHISPER_BUILD_EXAMPLES=OFF -DWHISPER_BUILD_SERVER=OFF \
    -DWHISPER_CURL=OFF -DWHISPER_SDL2=OFF -DGGML_NATIVE=OFF -DGGML_OPENMP=OFF \
    -DGGML_BLAS=OFF -DGGML_CUDA=OFF -DGGML_VULKAN=OFF -DGGML_BACKEND_DL=OFF
  cmake --build "$work/whisper-build" --parallel "$jobs"
  cmake --install "$work/whisper-build"
  "$cc" -O2 -fPIC -fvisibility=hidden -DDART_SHARED_LIB -I"$prefix/include" \
    -c "$package/src/opx_asr.c" -o "$work/opx_asr.o"
  "$cxx" -shared "$work/opx_asr.o" -L"$prefix/lib" \
    -Wl,--start-group -lwhisper -lggml -lggml-cpu -lggml-base -Wl,--end-group \
    -lm -lpthread -ldl -latomic \
    -Wl,--version-script="$package/src/exports.map" -Wl,-Bsymbolic -Wl,-z,defs \
    -o "$work/libopenplayx_whisper.so"
  finish libopenplayx_whisper.so
}

build_remote() {
  (
    cd "$app/native/remote_access"
    # softfloat keeps Go's calls compatible with the NDK's softfp ABI.
    GOOS=linux GOARCH=arm GOARM=7,softfloat CGO_ENABLED=1 CC="$cc" \
      go build -trimpath -ldflags='-s -w' -tags with_reality,with_utls -buildmode=c-shared \
      -o "$work/libopenplayx_remote.so" .
  )
  mv -f "$work/libopenplayx_remote.so" "$lib/"
}

run_locked() (
  local component="$1" lock="$work/.lock-$1"
  if ! mkdir "$lock" 2>/dev/null; then
    echo "A webOS $component build is already using $work" >&2
    exit 1
  fi
  trap 'rmdir "$lock"' EXIT
  "build_$component"
)

case "${1:-all}" in
  sqlite|ffmpeg|whisper|remote) run_locked "$1" ;;
  all) for component in sqlite ffmpeg whisper remote; do run_locked "$component"; done ;;
  *) echo "Usage: $0 [all|sqlite|ffmpeg|whisper|remote]" >&2; exit 2 ;;
esac
