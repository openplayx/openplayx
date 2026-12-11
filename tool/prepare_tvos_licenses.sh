#!/usr/bin/env bash
# Prepare license notices only. Model weights must never be bundled.
set -euo pipefail
cd "$(dirname "$0")/.."
licenses=packages/tvos_services/tvos/Resources/Licenses
mkdir -p "$licenses"
cp LICENSE "$licenses/OpenPlayX-LICENSE.txt"
cp packages/vlc_player_tvos/LICENSE "$licenses/vlc_player-LICENSE.txt"
cp packages/posthog_flutter_tvos/LICENSE "$licenses/PostHog-Flutter-LICENSE.txt"
cp packages/sentry_flutter_tvos/LICENSE "$licenses/Sentry-Flutter-LICENSE.txt"
cp packages/record_tvos/LICENSE "$licenses/record-LICENSE.txt"
mkdir -p "$licenses/FFmpeg-codecs"
cp -R ../ffmpeg-package/LICENSES/. "$licenses/FFmpeg-codecs/"
cp ../package-whisper/LICENSE "$licenses/openplayx-whisper-LICENSE.txt"
cp ../package-whisper/LICENSES/whisper.cpp-LICENSE.txt "$licenses/whisper.cpp-LICENSE.txt"
cp native/remote_access/LICENSE "$licenses/remote-LICENSE.txt"
cp native/remote_access/COPYING "$licenses/remote-COPYING.txt"
