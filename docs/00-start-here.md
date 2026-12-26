# 0. Start here

The whole project as one checklist. Tick things off as you go.

## Plan
- [ ] Set up ROS 2 and do the turtlesim lessons: `bash setup.sh` → [Learning ROS 2](06-ros.md)
- [x] Pick every part (no soldering, about $150) → [Parts](01-parts.md)
- [x] Design the 3D-printed chassis → [3D printing](02-printing.md)
- [ ] Order the parts

## Print
- [ ] Print `stl/fit_test.stl` (about 20 minutes) and try every part in it
- [ ] If anything is too tight, change `tol` in `cad/litterbot.scad` and export the parts again
- [ ] Print the other 16 parts (about 210 g of PLA)

## Build
- [ ] Motors, wheels and encoders → [Building it](04-build.md), steps 3–5
- [ ] Caster, cliff sensors and bumpers → steps 6–7
- [ ] Arm and claw → steps 8–10
- [ ] Bin, power, pillars and top deck → steps 11–13
- [ ] Wiring, with the e-stop pressed → [Wiring](03-wiring.md)
- [ ] First power-up → step 15

## Code (comes after the parts arrive)
- [ ] Test each part on its own
- [ ] Drive straight and turn, using the encoders
- [ ] Find litter with the camera
- [ ] Pick it up and drop it in the bin
- [ ] Put it all together

## Film
- [ ] Robotics Decoded Ep. 20, the Season 1 finale

> Every problem along the way goes in the [build log](05-build-log.md).
