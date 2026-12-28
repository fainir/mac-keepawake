#!/usr/bin/env bash
# The steps of .github/workflows/ci.yml, run on this Mac.
set -euo pipefail
cd "$(dirname "$0")/.."
./test/run.sh
