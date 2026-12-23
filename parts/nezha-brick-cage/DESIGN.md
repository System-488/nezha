# Nezha brick cage: design

## What it is for

More places to attach the Nezha breakout board, and a way to turn it any way up: for example stood on its motor end at the front of a robot, display and switch facing forward, the micro:bit's USB end up. It attaches to the brick's four side pin holes and three of its five end holes. Everything else attaches to the cage.

## Measurements it depends on

All from the brick's stand-in, [bought/nezha-breakout-v2](../../bought/nezha-breakout-v2/):

| What | Value |
|---|---|
| Brick | 80 mm long, 60 mm wide, 43.7 mm to the ridge over the micro:bit |
| Side pin holes | At x = ±28, 4 mm up; each with an arch in front, 1.86 mm deep, the shape of a beam's rounded end |
| End holes | 5 at the motor end, y = 0, ±8, ±16 |

Coordinates (`src/brick_frame.scad`): the brick's own. x along it (−40 the micro:bit end, +40 the motor end), y across (+y the J side, −y the IIC side), z up from its bottom. Cell centres at x = −36 … 44, y = 0, ±8 … ±40, z = 4 … 44.

## Constraints

- 11 × 11 units in plan, 6 high. Across, the brick's 60 mm is centred in 88 mm. Along, its 10 units plus one at the motor end, where the end bars stand proud of the motor sockets.
- Each side is one unit: its outer one. That leaves 6.2 mm between it and the brick for cables. Only a pad at each of the brick's side pins bridges the gap. (An earlier draft had a full-size side against the brick, with holes on no grid.)
- The top ring's top face is 4.1 mm over the brick's ridge, so a plate across it clears the button.
- The micro:bit end has posts but no bars, so the micro:bit slides out.
- Holes alternate along every edge, turned 90° from one cell to the next. The rails go out, then up, starting with out at each corner. The posts go across, then out, starting with across over the corner. The end bars go along, then up, starting with along at the middle. At the top of each post, where two alternations meet, two neighbouring holes both point out.
- Four flat prints, each on its outer face, pinned with 2-unit friction pins.

## How the files are made

`bash make.sh cage` exports the prints (`part = "print_side_j"`, `"print_side_iic"`, `"print_end_bar"`, and `"print"` for all four on one bed) and each piece in place (`"side_j"`, `"side_iic"`, `"bar_bottom"`, `"bar_top"`, `"pins"`, `"brick"`). `stand = true` stands the cage up, motor end down, as on a robot.

## History and prompts

The prompts were not recorded. The design began as a description in words, 1 November 2026. On 2 November 2026 the side against the brick, which was not full size and had its holes on no grid, was replaced by a one-unit side with pads, and the alternating holes were added. Moved into this package on 15 December 2026; the prints were re-exported and match the earlier ones (same volume and triangle count).

## Open

- Print it and fit it on a brick, with photos, to call it proven.
