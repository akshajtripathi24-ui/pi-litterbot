# 2. 3D printing

![Every printed part](images/all_parts.png)

**Settings for every part:** PLA, 0.2 mm layers, 3 walls, 25% infill. Your bed must be at least 180 × 180 mm. None of the parts needs supports. The STL files are already turned the right way up.

## Print the fit test first

`stl/fit_test.stl` takes about 20 minutes. Check that:
- an MG90S servo drops into the slot,
- a TT motor's shaft fits the D-shaped hole,
- the steel ball sits in the cup,
- M3 and M2.5 screws pass through their holes,
- an M3 screw slides along the motor slot.

If anything is too tight, raise `tol` at the top of `cad/litterbot.scad` (for example from 0.3 to 0.4) and export the parts again.

## The parts

| Part | File | How many | About | Lay it on the bed |
|---|---|---|---|---|
| Fit test | `fit_test.stl` | 1 | 6 g | As the file comes |
| Lower deck | `base.stl` | 1 | 58 g | Flat top down, motor tabs up |
| Top deck | `top_deck.stl` | 1 | 53 g | Flat, Pi posts up |
| Pillars | `pillar.stl` | 4 | 3.5 g each | Standing up |
| Face panel | `face_panel.stl` | 1 | 25 g | Front face down |
| Bin | `bin.stl` | 1 | 10.5 g | Open side up |
| Caster post | `caster_post.stl` | 1 | 19 g | Flange down |
| Caster ring | `caster_ring.stl` | 1 | 2 g | Flat |
| Encoder discs | `encoder_disc.stl` | 2 | 0.5 g each | Hub up (print in black) |
| Encoder brackets | `encoder_bracket_left.stl`, `encoder_bracket_right.stl` | 1 each | 1.5 g | On its side |
| Cliff brackets | `cliff_bracket_left.stl`, `cliff_bracket_right.stl` | 1 each | 1 g | Flange down |
| Yaw riser | `yaw_riser.stl` | 1 | 4.5 g | Feet down |
| Turntable | `turntable.stl` | 1 | 6 g | Flat side down |
| Arm | `arm.stl` | 1 | 7.5 g | On its side |
| Claw finger | `finger.stl` | 1 | 1.5 g | Flat |

The weights are estimates from the shapes, for 3 walls and 25% infill. Your slicer will give a better number.

## Changing a size

Everything is in `cad/litterbot.scad`, made with [OpenSCAD](https://openscad.org/) (free). Every size is a named number at the top: the motor and servo sizes, the deck size, where each part sits. Change a number, then export a part from the command line:

```bash
openscad -D 'part="base"' -o stl/base.stl cad/litterbot.scad
```

To see the whole robot, open the file in OpenSCAD. It shows the assembly by default.
