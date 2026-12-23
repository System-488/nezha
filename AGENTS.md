# Instructions for agents

This repository is a System 488 package: printed parts for robots built on the ELECFREAKS Nezha breakout board, and measured stand-ins for the Nezha parts they are designed around. Read [reference/package-format.md](reference/package-format.md) for what a package is and what goes in `system488.yaml`.

## Layout

| Path | What |
|---|---|
| `system488.yaml` | The package manifest |
| `parts/<item>/` | Printed items: `system488.yaml`, `README.md` (the page), `DESIGN.md`, `src/`, `stl/` (prints), `assembly/` (each piece in place), `views/` |
| `bought/<item>/` | Stand-ins for bought parts: the model's source, one STL per colour in `stl/`, and how it was measured in `DESIGN.md` |
| `lib/lego.scad` | Pin holes and axle holes, from Technic.scad (`lib/Technic.scad/`, MIT) |
| `make.sh` | Exports every STL from the sources |

## Items

| Item | Kind | What |
|---|---|---|
| [parts/nezha-brick-cage](parts/nezha-brick-cage/) | part | A cage of pin holes round the breakout board |
| [kits/nezha](kits/nezha/) | kit | The site's page about the Nezha |
| [bought/nezha-breakout-v2](bought/nezha-breakout-v2/) | bought | The breakout board with its micro:bit |
| [bought/nezha-motor](bought/nezha-motor/) | bought | The Nezha motor |
| [bought/nezha-reflectance-sensor](bought/nezha-reflectance-sensor/) | bought | The 4-channel reflectance (line) sensor with its brackets |

## When you change something

1. Change the source, never an STL by hand.
2. Run `bash make.sh <item>` (OpenSCAD 2026 or later, manifold backend; `uv` for the Python).
3. Update the item's `DESIGN.md` with what changed and why, and `README.md` and `system488.yaml` if what a builder sees changed.
4. Check that the site can import it: `uv run https://system488.org/tools/check.py`.

The bought parts' models are measured, and they can't be regenerated without the part in hand. Change one only with new measurements, and record them in its `DESIGN.md`.

Write for builders: generic names for generic hardware (friction pin, axle, pin hole, grid unit), numbers with units.
