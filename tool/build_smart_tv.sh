#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
platform="${1:-}"
if [ "$#" -gt 0 ]; then shift; fi

case "$platform" in
  tizen)
    target_arch=arm
    expect_arch=0
    for option in "$@"; do
      if [ "$expect_arch" = 1 ]; then
        target_arch="$option"
        expect_arch=0
      else
        case "$option" in
          --target-arch) expect_arch=1 ;;
          --target-arch=*) target_arch="${option#*=}" ;;
        esac
      fi
    done
    if [ "$target_arch" = arm ]; then
      tool/tizen/build_native.sh
      export OPENPLAYX_TIZEN_BUNDLE_NATIVE=1
    fi
    exec "${FLUTTER_TIZEN:-flutter-tizen}" build tpk --device-profile tv \
      --dart-define=OPENPLAYX_TV_PLATFORM=tizen "$@"
    ;;
  webos)
    # Runs on x86-64 Linux with LG's SDK and NDK; see docs/implement/tv_experience.md.
    tool/webos/build_native.sh
    version="$(sed -n 's/^version: *//p' pubspec.yaml)"
    appinfo=webos/meta/appinfo.json
    # webOS reads the package version from this file only.
    original="$(mktemp)"
    cp "$appinfo" "$original"
    trap 'cp "$original" "$appinfo"; rm -f "$original"' EXIT
    sed -i "s/\"version\": \"[^\"]*\"/\"version\": \"${version%%+*}\"/" "$appinfo"
    "${FLUTTER_WEBOS:-flutter-webos}" build webos --target-arch arm \
      --build-name="${version%%+*}" --build-number="${version##*+}" \
      --dart-define=OPENPLAYX_TV_PLATFORM=webos "$@"
    ;;
  vega)
    exec tool/vega/build_app.sh "$@"
    ;;
  *)
    echo "Usage: $0 tizen|vega|webos [vendor Flutter build options]" >&2
    exit 2
    ;;
esac
