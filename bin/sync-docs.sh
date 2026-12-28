#!/usr/bin/env bash
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
CLI_MAX_RETRIES="${CLI_MAX_RETRIES:-28504}"
