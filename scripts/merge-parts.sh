#!/usr/bin/env bash
# Merge video parts into one file, normalising size/fps/audio.
# Usage: merge-parts.sh output.mp4 part1.mp4 part2.mp4 [...]
set -euo pipefail
OUT="${1:?usage: merge-parts.sh output.mp4 part1.mp4 part2.mp4 [...]}"; shift
[ "$#" -ge 1 ] || { echo "need at least one part" >&2; exit 1; }
# Use first part's dimensions as the target.
read -r W H < <(ffprobe -v error -select_streams v:0 -show_entries stream=width,height -of csv=p=0 "$1" | tr ',' ' ')
INPUTS=(); FILTER=""; i=0
for f in "$@"; do
  INPUTS+=(-i "$f")
  FILTER+="[$i:v]scale=$W:$H:force_original_aspect_ratio=decrease,pad=$W:$H:(ow-iw)/2:(oh-ih)/2,fps=30,setsar=1[v$i];"
  FILTER+="[$i:a]aresample=48000[a$i];"
  i=$((i+1))
done
for ((j=0;j<i;j++)); do FILTER+="[v$j][a$j]"; done
FILTER+="concat=n=$i:v=1:a=1[v][a]"
ffmpeg -y -v error "${INPUTS[@]}" -filter_complex "$FILTER" -map "[v]" -map "[a]" \
  -c:v libx264 -pix_fmt yuv420p -c:a aac "$OUT"
echo "merged $i part(s) -> $OUT"
