#!/bin/sh
# Compatibility wrapper for older Vercel settings that used
# "sh scripts/vercel-build.sh". The real script lives in the project root.
# Written in plain POSIX sh so it also works when started with `sh`.
set -eu
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
exec bash "${ROOT}/vercel-build.sh" "$@"
