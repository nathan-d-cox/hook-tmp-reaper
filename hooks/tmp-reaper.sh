#!/usr/bin/env sh
set -eu
dir="${TMP_CLEAN_DIR:-/tmp/hook-cache}"
days="${TMP_MAX_DAYS:-7}"
[ -d "$dir" ] || { printf "missing dir: %s\n" "$dir" >&2; exit 1; }
find "$dir" -type f -mtime +"$days" -exec rm -f {} +