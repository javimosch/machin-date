#!/usr/bin/env bash
set -euo pipefail
MACHIN="${MACHIN:-machin}"
"$MACHIN" encode date.src > date.mfl
"$MACHIN" build date.mfl -o machin-date
echo "built ./machin-date"
