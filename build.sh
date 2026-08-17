#!/usr/bin/env bash
# Rebuild the STL and all preview renders from the .scad.
# Run after ANY change:  ./build.sh
set -euo pipefail

cd "$(dirname "$0")"
OSC=/opt/homebrew/bin/openscad
SRC="Chord Mojo 2 hanging mount.scad"
STL="Chord Mojo 2 hanging mount.stl"

chmod u+w "$STL" 2>/dev/null || true
mkdir -p renders

echo "==> STL"
"$OSC" -o "$STL" "$SRC" 2>&1 | grep -E "ECHO|Status:|Vertices|Facets" || true

echo "==> renders"
r() {  # name  rotx,roty,rotz  [extra -D args...]
  local name="$1" rot="$2"; shift 2
  "$OSC" -o "renders/${name}.png" --imgsize=1400,1000 --render --projection=ortho \
    --autocenter --viewall --camera="0,0,0,${rot},0" --colorscheme=Tomorrow \
    "$@" "$SRC" >/dev/null 2>&1
  echo "    renders/${name}.png"
}
rp() { # preview mode: needed for the % ghost DAC, which --render drops
  local name="$1" rot="$2"; shift 2
  "$OSC" -o "renders/${name}.png" --imgsize=1400,1000 --projection=ortho \
    --autocenter --viewall --camera="0,0,0,${rot},0" --colorscheme=Tomorrow \
    "$@" "$SRC" >/dev/null 2>&1
  echo "    renders/${name}.png"
}

r  1_iso_top            58,0,25
r  2_iso_underside      124,0,28
r  3_button_rail        118,0,192
r  5_section            68,0,-38   -D section_view=true
r  6_home_end           78,0,118
r  7_plate_notch        42,0,150
rp 4_with_dac_underside 124,0,28   -D show_dac=true

echo "==> done"
