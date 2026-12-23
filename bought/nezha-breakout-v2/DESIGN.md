# Nezha Breakout Board V2: how it was measured

| What | Value | How |
|---|---|---|
| Envelope | 80 × 60 × 43.7 mm (along, across, height) | Calipers |
| micro:bit shelf | 31.5 mm up | Calipers |
| Button surface | 40 mm up | Calipers |
| Pin holes and sockets | See `src/nezha_breakout_v2_dims.svg` | Measured on a 3D scan, by imaging each face |
| Pin holes | 4.8 mm, 6.2 mm counterbore, 8 mm pitch | The standard's sizes |
| micro:bit V2 | 51.6 × 42 × 1.6 mm | Published size |

The scan sat about 1° rotated, which showed up as equal and opposite ±0.5 mm offsets on opposite faces. The features are placed square and symmetric to remove it.

The model is redrawn from boxes and cylinders (`src/nezha_breakout.py`, manifold3d booleans) rather than repaired from the scan, which was too broken to finish. The scan and photos are not in this package. It is solid under the micro:bit.

`uv run bought/nezha-breakout-v2/src/nezha_breakout.py` writes the GLB and the solid STL. `bash make.sh brick` splits the GLB into `stl/`, one file per colour.

History: drawn 11 December 2026; moved here 15 December 2026, unchanged (the split STLs match the earlier ones).
