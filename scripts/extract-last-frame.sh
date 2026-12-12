#!/usr/bin/env bash
# Extract the last clean frame of a video part, for image-to-video chaining.
# Usage: extract-last-frame.sh input.mp4 output.png [seconds-before-end]
set -euo pipefail
IN="${1:?usage: extract-last-frame.sh input.mp4 output.png [offset]}"
OUT="${2:?usage: extract-last-frame.sh input.mp4 output.png [offset]}"
OFFSET="${3:-0.1}"
DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$IN")
TS=$(python3 -c "print(max(0, float('$DUR') - float('$OFFSET')))")
ffmpeg -y -v error -ss "$TS" -i "$IN" -frames:v 1 "$OUT"
echo "last frame: $OUT (at ${TS}s of ${DUR}s)"
