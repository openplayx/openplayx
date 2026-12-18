#!/usr/bin/env bash
set -euo pipefail

app="$(cd "$(dirname "$0")/../.." && pwd)"
workspace="$(dirname "$app")"
sdk="${TIZEN_SDK:?Set TIZEN_SDK to the Tizen SDK directory}"
sysroot="$sdk/platforms/tizen-6.0/iot-headed/rootstraps/iot-headed-6.0-device.core"
cross="$sdk/tools/arm-linux-gnueabi-gcc-9.2/bin/arm-linux-gnueabi-"
work="$app/build/tizen-native"
lib="$work/lib"
jobs="${OPX_TIZEN_JOBS:-6}"
arm_flags="-march=armv7-a -mfpu=neon -mfloat-abi=softfp"
mkdir -p "$lib"
# Use Clang with the SDK's binutils, GNU C++ runtime and Tizen sysroot.
# The legacy macOS SDK GCC front end depends on an obsolete host libisl.
export OPX_TIZEN_GCC_ROOT="${cross%/bin/*}"
for compiler in clang clang++; do
  wrapper="$work/$compiler"
  cat > "$wrapper.$$" <<'COMPILER'
#!/usr/bin/env bash
compiler="${0##*/}"
exec "$compiler" --target=arm-tizen-linux-gnueabi \
  --gcc-toolchain="$OPX_TIZEN_GCC_ROOT" \
  --ld-path="$OPX_TIZEN_GCC_ROOT/bin/arm-linux-gnueabi-ld" -Qunused-arguments "$@"
COMPILER
  chmod +x "$wrapper.$$"
  mv -f "$wrapper.$$" "$wrapper"
done
cc="$work/clang"
cxx="$work/clang++"

build_x264() {
  local manifest="$workspace/ffmpeg-package/tool/codec-deps.tsv"
  local prefix="$work/x264-install"
  local checksum url archive source
  read -r _ checksum url < <(awk '$1 == "x264" {print; exit}' "$manifest")
  archive="$work/x264-$checksum.tar.gz"
  source="$work/x264-$checksum"
  if [ ! -f "$archive" ]; then
    curl -fsSL --proto '=https' --proto-redir '=https' --retry 2 "$url" -o "$archive.part"
    mv "$archive.part" "$archive"
  fi
  printf '%s  %s\n' "$checksum" "$archive" | shasum -a 256 -c -
  if [ ! -f "$source/configure" ]; then
    mkdir -p "$source"
    tar -xzf "$archive" -C "$source" --strip-components=1
  fi
  (
    cd "$source"
    CC="$cc" CFLAGS="$arm_flags" ./configure --host=arm-linux-gnueabi \
      --cross-prefix="$cross" --sysroot="$sysroot" --prefix="$prefix" \
      --enable-static --enable-pic --disable-cli --disable-opencl --disable-asm
    make -j"$jobs"
    make install
  )
}

build_ffmpeg() {
  local package="$workspace/ffmpeg-package"
  local source="$package/third_party/ffmpeg/src/ffmpeg-git"
  local prefix="$work/ffmpeg-install"
  local build="$work/ffmpeg-build"
  local revision
  revision="$(sed -n 's/^FFMPEG_REVISION=//p' "$package/tool/build_ffmpeg.sh")"
  if [ ! -x "$source/configure" ] || [ "$(git -C "$source" rev-parse HEAD)" != "$revision" ]; then
    source="$work/ffmpeg-source"
    if [ ! -d "$source/.git" ]; then git init -q "$source"; fi
    git -C "$source" fetch --depth 1 https://github.com/openplayx/mirror-ffmpeg.git "$revision"
    git -C "$source" checkout -q --detach FETCH_HEAD
  fi
  build_x264
  mkdir -p "$build"
  (
    cd "$build"
    export PKG_CONFIG_LIBDIR="$work/x264-install/lib/pkgconfig"
    export PKG_CONFIG_PATH=
    "$source/configure" --prefix="$prefix" --target-os=linux --arch=arm \
      --enable-cross-compile --cross-prefix="$cross" --cc="$cc" --cxx="$cxx" --sysroot="$sysroot" \
      --extra-cflags="$arm_flags" --pkg-config=pkg-config --pkg-config-flags=--static --enable-pic --enable-static --disable-shared \
      --disable-programs --disable-doc --disable-debug --disable-autodetect \
      --enable-zlib --enable-gpl --enable-libx264 --enable-network --disable-avdevice \
      --disable-encoders --enable-encoder=png,mjpeg,aac,pcm_s16le,mpeg4,libx264,subrip,webvtt \
      --disable-muxers --enable-muxer=mp4,ipod,matroska,webm,wav,mp3,flac,ogg,opus,srt,ass,webvtt,sup,mpeg2vob
    make -j"$jobs"
    make install
  )
  "$cc" --sysroot="$sysroot" $arm_flags -O2 -fPIC -shared -fvisibility=hidden \
    -DDART_SHARED_LIB -I"$prefix/include" "$package/src/opx_media.c" \
    -L"$prefix/lib" -Wl,--start-group -lavformat -lavcodec -lavfilter -lswscale \
    -lswresample -lavutil "$work/x264-install/lib/libx264.a" \
    -Wl,--end-group -lz -lm -lpthread -ldl \
    -Wl,--version-script="$package/src/exports.map" -Wl,-Bsymbolic -Wl,-z,defs \
    -o "$work/libopenplayx_ffmpeg.so"
  mv -f "$work/libopenplayx_ffmpeg.so" "$lib/"
}

build_whisper() {
  local package="$workspace/package-whisper"
  local version checksum source prefix archive
  version="$(sed -n 's/^WHISPER_VERSION=//p' "$package/tool/build_whisper.sh")"
  checksum="$(sed -n 's/^WHISPER_SHA256=//p' "$package/tool/build_whisper.sh")"
  archive="$package/third_party/whisper/src/whisper-$version.tar.gz"
  source="$work/whisper.cpp-$version"
  prefix="$work/whisper-install"
  if [ ! -f "$archive" ]; then
    archive="$work/whisper-$version.tar.gz"
    if [ ! -f "$archive" ]; then
      curl -fsSL --proto '=https' --proto-redir '=https' --retry 2 \
        "https://github.com/ggml-org/whisper.cpp/archive/refs/tags/v$version.tar.gz" -o "$archive"
    fi
  fi
  printf '%s  %s\n' "$checksum" "$archive" | shasum -a 256 -c -
  [ -d "$source" ] || tar -xzf "$archive" -C "$work"
  cmake -S "$source" -B "$work/whisper-arm-build" -G Ninja \
    -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_SYSTEM_PROCESSOR=armv7l \
    -DCMAKE_SYSROOT="$sysroot" -DCMAKE_C_COMPILER="$cc" -DCMAKE_CXX_COMPILER="$cxx" \
    -DCMAKE_AR="${cross}ar" -DCMAKE_RANLIB="${cross}ranlib" \
    -DCMAKE_C_FLAGS="$arm_flags" -DCMAKE_CXX_FLAGS="$arm_flags -stdlib=libstdc++" \
    -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX="$prefix" \
    -DCMAKE_POSITION_INDEPENDENT_CODE=ON -DBUILD_SHARED_LIBS=OFF \
    -DWHISPER_BUILD_TESTS=OFF -DWHISPER_BUILD_EXAMPLES=OFF -DWHISPER_BUILD_SERVER=OFF \
    -DWHISPER_CURL=OFF -DWHISPER_SDL2=OFF -DWHISPER_COREML=OFF \
    -DGGML_NATIVE=OFF -DGGML_OPENMP=OFF -DGGML_METAL=OFF -DGGML_BLAS=OFF \
    -DGGML_CUDA=OFF -DGGML_VULKAN=OFF -DGGML_BACKEND_DL=OFF
  cmake --build "$work/whisper-arm-build" --parallel "$jobs"
  cmake --install "$work/whisper-arm-build"
  "$cc" --sysroot="$sysroot" $arm_flags -O2 -fPIC -fvisibility=hidden \
    -DDART_SHARED_LIB -I"$prefix/include" -c "$package/src/opx_asr.c" -o "$work/opx_asr.o"
  "$cxx" --sysroot="$sysroot" $arm_flags -stdlib=libstdc++ -shared -static-libstdc++ -static-libgcc \
    "$work/opx_asr.o" -L"$prefix/lib" -Wl,--start-group -lwhisper -lggml -lggml-cpu \
    -lggml-base -Wl,--end-group -lm -lpthread -ldl -Wl,-Bstatic -latomic -Wl,-Bdynamic \
    -Wl,--version-script="$package/src/exports.map" -Wl,-Bsymbolic -Wl,-z,defs \
    -o "$work/libopenplayx_whisper.so"
  mv -f "$work/libopenplayx_whisper.so" "$lib/"
}

build_remote() {
  (
    cd "$app/native/remote_access"
    GOOS=linux GOARCH=arm GOARM=7,softfloat CGO_ENABLED=1 CC="$cc" \
      CGO_CFLAGS="--sysroot=$sysroot $arm_flags" CGO_LDFLAGS="--sysroot=$sysroot $arm_flags" \
      go build -trimpath -tags with_reality,with_utls -buildmode=c-shared \
      -o "$work/libopenplayx_remote.so" .
    mv -f "$work/libopenplayx_remote.so" "$lib/"
  )
}

run_locked() (
  local component="$1" lock="$work/.lock-$1"
  if ! mkdir "$lock" 2>/dev/null; then
    echo "A Tizen $component build is already using $work" >&2
    exit 1
  fi
  trap 'rmdir "$lock"' EXIT
  "build_$component"
)

case "${1:-all}" in
  ffmpeg|whisper|remote) run_locked "$1" ;;
  all)
    run_locked ffmpeg
    run_locked whisper
    run_locked remote
    ;;
  *) echo "Usage: $0 [all|ffmpeg|whisper|remote]" >&2; exit 2 ;;
esac
