#!/usr/bin/env bash
# Builds a trimmed kafka from a local clone at the pinned commit: only the tracked files the case needs, because the
# whole repository is too large for the eval harness to walk. No dependencies: the eval sandbox has no network, and
# the build cannot run there.
set -eu
# the eval gives the scaffold its own $HOME, so the default is found from this file: a clone in tmp-e2e beside tools/
src="${KAFKA_DIR:-$(cd "$(dirname "$0")/../../../../.." && pwd)/tmp-e2e/kafka}"
pin=fe6a9472d1e91ca385d93b3c7b72a1f468092e54
git -C "$src" cat-file -e "$pin^{commit}" || { echo "scaffold: $src has no commit $pin (set KAFKA_DIR)" >&2; exit 1; }
mkdir kafka
git -C "$src" archive "$pin" -- AGENTS.md README.md build.gradle settings.gradle gradle.properties gradle checkstyle clients | tar -x -C kafka
mkdir -p kafka/docs
cp "$(dirname "$0")/files/architecture.md" kafka/docs/architecture.md
