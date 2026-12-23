#!/bin/bash
# Export every STL in this package from its source.
#
#   bash make.sh [item ...]     items: cage brick sensor motor (default: all)
#
# parts/nezha-brick-cage/stl/       the prints, already turned the way they go on the printer
# parts/nezha-brick-cage/assembly/  each piece in place round the brick, for the 3D view and drawings
# bought/*/stl/                     the stand-ins, one STL per colour, in each part's own coordinates
set -e
cd "$(dirname "$0")"
S="openscad --backend=manifold --export-format=binstl"
command -v openscad > /dev/null || S="/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD --backend=manifold --export-format=binstl"

out() {
  local f=$1 src=$2; shift 2
  mkdir -p "$(dirname "$f")"
  ( $S -o "$f" "$@" "$src" 2>&1 | grep -iE '^error|warning:' | sed "s#^#$f: #" || true; echo "$f" ) &
}

for item in ${*:-cage brick sensor motor}; do case $item in
cage)
  d=parts/nezha-brick-cage; src=$d/src/brick_frame.scad
  out $d/stl/plate.stl $src -D 'part="print"' -D '$fn=64'
  for p in side_j side_iic end_bar; do out $d/stl/$p.stl $src -D "part=\"print_$p\"" -D '$fn=64'; done
  for c in side_j side_iic bar_bottom bar_top pins brick; do out $d/assembly/$c.stl $src -D "part=\"$c\""; done ;;
brick)
  # the model itself: uv run bought/nezha-breakout-v2/src/nezha_breakout.py (rewrites the GLB and the solid STL)
  uv run -q bought/nezha-breakout-v2/src/split.py > /dev/null ;;
sensor)
  d=bought/nezha-reflectance-sensor
  for c in pcb brackets back_parts sensors; do out $d/stl/$c.stl $d/src/reflectance_sensor.scad -D "part=\"$c\""; done ;;
motor)
  d=bought/nezha-motor
  for c in body output socket; do out $d/stl/$c.stl $d/src/nezha_motor.scad -D "part=\"$c\""; done ;;
*) echo "unknown item $item" >&2; exit 1 ;;
esac; done
wait
