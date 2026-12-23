# Nezha motor: where the model came from

Drawn in `src/nezha_motor.scad` on 11 December 2026, replacing an older mesh that had the right box and holes but the output as a square block and the box's ends rounded instead of its long edges.

| What | Value | From |
|---|---|---|
| Box | 71.6 × 23.6 × 23.6 mm, four long edges rounded, ends square | The older mesh |
| Pin holes through the box | A 2 × 2 group round the output axis, one more along | The older mesh |
| Output disc | 22 mm across, 8 mm thick, a cross axle hole and four pin holes on a 16 mm circle | Photos (`photos/`), scaled off the 23.6 mm box |
| Back boss, socket | Shapes and places | Photos, scaled the same way |

Not measured with calipers: the photo-scaled features may be off by a few tenths of a millimetre. The output shaft is not yet used as a datum. Measure the disc and its holes before designing anything that pins to it.

`legacy = true` puts the model where the older mesh was, for files that still use that position (the geared gripper package's Nezha frame does).
