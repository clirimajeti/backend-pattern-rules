#!/usr/bin/env bash
set -eu
cp -R "$(dirname "$0")/files/." .
# no installs: this case builds nothing (the archmyrules model owns the convention), and no grader runs ast-grep or Ruff
