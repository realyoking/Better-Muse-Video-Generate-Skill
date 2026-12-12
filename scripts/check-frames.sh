#!/usr/bin/env bash
# Extract start/middle/end frames of a video for the end check
# (same character? correct place?). Usage: check-frames.sh input.mp4 outdir
set -euo pipefail
IN="${1:?usage: check-frames.sh input.mp4 outdir}"
DIR="${2:?usage: check-frames.sh input.mp4 outdir}"
mkdir -p "$DIR"
DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$IN")
python3 - "$DUR" <<'PY' > "$DIR/.times"
import sys
d=float(sys.argv[1])
for name,t in [("start",0.1),("middle",d/2),("end",max(0,d-0.1))]:
    print(name, round(t,3))
PY
while read -r name t; do
  ffmpeg -y -v error -ss "$t" -i "$IN" -frames:v 1 "$DIR/$name.png"
  echo "$DIR/$name.png (${t}s)"
done < "$DIR/.times"
rm -f "$DIR/.times"
