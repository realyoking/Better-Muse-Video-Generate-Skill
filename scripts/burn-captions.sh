#!/usr/bin/env bash
# Burn captions into a video. ONLY when the user asked for captions.
# Usage: burn-captions.sh input.mp4 captions.ass output.mp4
# captions.ass: ASS subtitle file, one line at a time, large bold text,
# white with black outline (protagonist) / yellow (other speakers).
set -euo pipefail
IN="${1:?usage: burn-captions.sh input.mp4 captions.ass output.mp4}"
ASS="${2:?usage: burn-captions.sh input.mp4 captions.ass output.mp4}"
OUT="${3:?usage: burn-captions.sh input.mp4 captions.ass output.mp4}"
ffmpeg -y -v error -i "$IN" -vf "ass=$ASS" -c:a copy "$OUT"
echo "captions burned -> $OUT"
