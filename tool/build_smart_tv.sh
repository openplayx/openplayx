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
  *)
    echo "Usage: $0 tizen [vendor Flutter build options]" >&2
    exit 2
    ;;
esac
