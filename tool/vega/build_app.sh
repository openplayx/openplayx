#!/usr/bin/env bash
# Builds the release packages for Vega OS: aarch64 for the Vega Virtual Device
# on Apple silicon, armv7 for Fire TV sticks. See docs/implement/tv_experience.md.
#   tool/vega/build_app.sh [aarch64|armv7|all] [--dart-define=NAME=VALUE ...]
set -euo pipefail
cd "$(dirname "$0")/../.."
app="$PWD"

case "${1:-}" in
  aarch64|armv7) archs=("$1"); shift ;;
  all) archs=(aarch64 armv7); shift ;;
  *) archs=(aarch64 armv7) ;;
esac

VEGA="${VEGA:-$(command -v vega || echo "$HOME/vega/bin/vega")}"
flutter_root="$(cd "$(dirname "$(readlink -f "$(command -v flutter)")")/.." && pwd)"
revision="$(cat "$flutter_root/bin/cache/engine.stamp")"
version="$(sed -n 's/^version: *//p' pubspec.yaml)"
build_number="${OPX_VEGA_BUILD_NUMBER:-${version#*+}}"
if [[ ! "$build_number" =~ ^[1-9][0-9]*$ ]]; then
  build_number=1
fi
defines=("--dart-define=OPENPLAYX_TV_PLATFORM=vega"
  "--dart-define=OPENPLAYX_VEGA_VERSION=$version" "$@")

# Flutter publishes no release engine for embedders. These are builds of the
# unmodified engine by https://github.com/ardera/flutter-ci (MIT), pinned in
# engine.sha256. They have to match the Flutter SDK that compiles the Dart code.
engine_file() { # NAME -> extracted directory
  local dir="$app/vega/.engine/$revision/$1" archive checksum
  if [ ! -d "$dir" ]; then
    checksum="$(awk -v key="$revision/$1" '$2 == key {print $1}' "$app/tool/vega/engine.sha256")"
    [ -n "$checksum" ] || {
      echo "tool/vega/engine.sha256 has no $1 for Flutter engine $revision; add this release's checksums" >&2
      exit 1
    }
    mkdir -p "$(dirname "$dir")"
    archive="$dir.tar.xz"
    curl -fsSL --proto '=https' --proto-redir '=https' --retry 2 \
      "https://github.com/ardera/flutter-ci/releases/download/engine%2F$revision/$1.tar.xz" -o "$archive"
    printf '%s  %s\n' "$checksum" "$archive" | shasum -a 256 -c - >&2
    rm -rf "$dir.part"
    mkdir "$dir.part"
    tar -xJf "$archive" -C "$dir.part"
    rm "$archive"
    mv "$dir.part" "$dir"
  fi
  echo "$dir"
}

for arch in "${archs[@]}"; do
  [ -f "build/vega-native/$arch/libmpv.so.2" ] && [ -d build/vega-native/include/mpv ] ||
    tool/vega/build_native.sh "$arch"
done

universal="$(engine_file universal)"
include=vega/.engine/include
mkdir -p "$include"
cp "$universal/flutter_embedder.h" "$include/"
cp -R build/vega-native/include/mpv "$include/"

# Assets, then the Dart code as one kernel file for both architectures.
assets=build/vega/flutter_assets
rm -rf "$assets"
flutter build bundle --release --target-platform linux-arm64 --asset-dir "$assets" "${defines[@]}"
# Built against a newer glibc than Vega's; the app loads its own SQLite.
rm -rf "$assets/native_assets"
encoded=
for define in "${defines[@]}"; do
  case "$define" in
    --dart-define=*) encoded+="${encoded:+,}$(printf %s "${define#--dart-define=}" | base64 | tr -d '\n')" ;;
    *) echo "Unsupported option $define" >&2; exit 2 ;;
  esac
done
kernel=build/vega/kernel
rm -rf "$kernel"
mkdir -p "$kernel"
flutter assemble --output="$kernel" -dTargetPlatform=linux-arm64 -dBuildMode=release \
  -dTargetFile=lib/main.dart -dTreeShakeIcons=false --DartDefines="$encoded" kernel_snapshot_program
cp ".dart_tool/flutter_build/$(cat "$kernel/.last_build_id")/app.dill" "$kernel/"

out=build/vega/vpkg
mkdir -p "$out"
for arch in "${archs[@]}"; do
  native="build/vega-native/$arch"
  image="openplayx/vega-native:$arch"
  docker build -q --platform linux/arm64 --target "$arch" -t "$image" tool/vega >/dev/null
  engine="$(engine_file "engine-$arch-generic-release")"
  snapshot="$(engine_file "gen-snapshot-Linux-ARM64-$arch-generic-release")"
  stage="build/vega/stage-$arch"
  rm -rf "$stage"
  mkdir -p "$stage/lib/$arch" "$stage/assets/image"
  cp vega/icon.png "$stage/assets/image/"

  docker run --rm --init --platform linux/arm64 -v "$snapshot:/engine:ro" -v "$app/build/vega:/out" \
    "$image" /engine/gen_snapshot --deterministic --snapshot_kind=app-aot-elf \
    --elf="/out/stage-$arch/lib/$arch/libapp.so" --strip /out/kernel/app.dill

  (cd vega && "$VEGA" build -t "$arch" -b Release)
  cp "vega/build/$arch-release/lib/"*.so "$native"/* "$stage/lib/$arch/"
  # The published engine still has its symbol table.
  docker run --rm --platform linux/arm64 -v "$engine:/engine:ro" -v "$app/$stage:/stage" \
    "$image" strip --strip-unneeded \
    -o "/stage/lib/$arch/libflutter_engine.so" /engine/libflutter_engine.so
  cp -R "$assets" "$stage/assets/flutter_assets"
  cp "$universal/icudtl.dat" "$stage/assets/"
  sed "s/^version = .*/version = \"${version%%+*}\"/" vega/manifest.toml > "$stage/manifest.toml"
  "$("$VEGA" which vpt | tail -1)" pack "$stage" -n "openplayx_$arch" -d "$out" \
    --build-number "$build_number" --validate
  echo "$app/$out/openplayx_$arch.vpkg"
done
