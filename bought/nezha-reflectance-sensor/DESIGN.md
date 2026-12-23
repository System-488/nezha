# 4-channel reflectance sensor: how it was measured

Modelled in `src/reflectance_sensor.scad` from a 3D scan of the back (`src/scans/reflectance_sensor_scan.stl`, aligned to these coordinates), a later scan of the top (`src/scans/reflectance_sensor_top_scan.stl`, registered on the bracket holes) and photos of both sides. `part = "overlay"` draws the scan over the model.

| What | Value | From |
|---|---|---|
| Brackets | Each 3 units (24 mm) long, pin holes at positions 1 and 3 (16 mm apart) | Scan |
| Hole rows | Side brackets on y = 0, middle bracket on y = 16: two rows on the grid, one empty row between | Scan |
| Heights over the board's back | Side brackets 2.2 mm, middle bracket 5.15 mm, socket block 14.9 mm | Scan |
| Board outline, tab notches, button | | Scan |
| Sensors' positions | x = ±6 and ±30, 20.45 mm ahead of the bracket row, on the solder-pad columns | Top scan (29 October 2026) |
| Sensors' size | TCRT5000 | A photo |
| Board thickness; how far the brackets reach below the board | | **Guessed: measure and correct** |

The scans are good to about 0.2 mm.

`bash make.sh sensor` exports one STL per component.

The maker and product name were not recorded. Add them, with where to buy it, when known.
