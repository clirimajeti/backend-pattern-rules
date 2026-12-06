#!/usr/bin/env bash
# Builds a trimmed Airflow from a local clone at the pinned commit: only the tracked files the case needs, because the
# whole repository is too large for the eval harness to walk. No dependencies: the eval sandbox has no network.
set -eu
# the eval gives the scaffold its own $HOME, so the default is found from this file: a clone in tmp-e2e beside tools/
src="${AIRFLOW_DIR:-$(cd "$(dirname "$0")/../../../../.." && pwd)/tmp-e2e/airflow}"
pin=b80493c27e37bb44bad6d0537b9160a3a992f509
git -C "$src" cat-file -e "$pin^{commit}" || { echo "scaffold: $src has no commit $pin (set AIRFLOW_DIR)" >&2; exit 1; }
mkdir airflow
git -C "$src" archive "$pin" -- AGENTS.md pyproject.toml .pre-commit-config.yaml airflow-core/pyproject.toml \
  airflow-core/src scripts/ci/prek | tar -x -C airflow
mkdir -p airflow/docs
cp "$(dirname "$0")/files/architecture.md" airflow/docs/architecture.md
