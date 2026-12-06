#!/usr/bin/env bash
# Builds a trimmed Signal-Android from a local clone at the pinned commit: only the tracked files the case needs, because the
# whole repository is too large for the eval harness to walk. No dependencies: the eval sandbox has no network, and
# the build cannot run there.
set -eu
# the eval gives the scaffold its own $HOME, so the default is found from this file: a clone in tmp-e2e beside tools/
src="${SIGNAL_DIR:-$(cd "$(dirname "$0")/../../../../.." && pwd)/tmp-e2e/Signal-Android}"
pin=a9e65a59fbe7780966d2d3cf15623e9d2a0c2541
git -C "$src" cat-file -e "$pin^{commit}" || { echo "scaffold: $src has no commit $pin (set SIGNAL_DIR)" >&2; exit 1; }
mkdir Signal-Android
git -C "$src" archive "$pin" -- README.md build.gradle.kts settings.gradle.kts gradle.properties gradle lint.xml lintchecks app/build.gradle.kts app/src/main/java | tar -x -C Signal-Android
mkdir -p Signal-Android/docs
cp "$(dirname "$0")/files/architecture.md" Signal-Android/docs/architecture.md
