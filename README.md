# 🤖 Pi LitterBot

**🌐 Project page:** [akshajtripathi24-ui.github.io/pi-litterbot](https://akshajtripathi24-ui.github.io/pi-litterbot/)

An indoor robot that drives around a room, **spots litter with its camera, picks it up with a claw and drops it in its own bin**. It's the big sibling of my first ever project, the [automatic trash can](https://github.com/akshajtripathi24-ui/automatic-trash-can), and it uses an idea from every episode of my YouTube series Robotics Decoded. It will be the Season 1 finale.

> **Status: designed, not built yet.** Everything here is a design on the computer. No part has been printed and nothing has been tested on a real robot. The first print is a small fit test.

![LitterBot, the 3D design](docs/images/view_iso.png)

## Features (planned)

- **👀 Sees litter:** a USB webcam looks at the floor in front, and an AI will draw a box around paper balls, bottle caps and wrappers.
- **🦾 Claw arm:** three MG90S metal-gear servos turn the arm, lift it, and close the claw. It reaches the floor in front of the robot.
- **🗑️ Its own bin:** the arm lifts what it picked up, turns, and drops it in a bin on the front left.
- **🛞 Drives itself:** two TT gear motors with printed encoder discs, so it knows how far each wheel turned. A steel ball caster at the back.
- **🛑 Safety:** a big red emergency stop that cuts the motor and servo power, bumper switches on the front corners, and cliff sensors so it never drives off a step.
- **🙂 A face:** an OLED screen for eyes, and an ultrasonic sensor that sees walls.
- **🔧 No soldering:** every part plugs in or screws in.

## The rules I built it to

1. Works indoors.
2. About $150 of parts (it came to $156.91).
3. Its brain is the Raspberry Pi 5 from my [smart home](https://github.com/akshajtripathi24-ui/pi-smart-home).
4. No soldering.
5. Every printed part fits a 180 × 180 mm bed and prints without supports.

## 👉 New here? Start with the checklist

**[0. Start here: the whole project, step by step](docs/00-start-here.md)**

## Guides

| # | Guide | What's in it |
|---|---|---|
| 0 | [**Start here**](docs/00-start-here.md) | The whole project as one checklist |
| 1 | [Parts](docs/01-parts.md) | Every part with its exact Amazon link and what it's for |
| 2 | [3D printing](docs/02-printing.md) | The 17 parts, settings, the fit test, and how to change a size |
| 3 | [Wiring](docs/03-wiring.md) | Every wire and which Pi pin it goes to |
| 4 | [Building it](docs/04-build.md) | Putting it together, step by step |
| 5 | [Build log](docs/05-build-log.md) | The real problems that came up, and how they were fixed |
| 6 | [Learning ROS 2](docs/06-ros.md) | ROS 2 in Docker with one command, and 4 turtlesim lessons (nodes, topics, commands, services) before the robot is built |

There's also a Google Sheet with the same parts, prices, print list, wiring and build steps, which works out the total as you tick things off. Ask me (Akshaj) for the link.

## What's in this repo

| Folder | What's in it |
|---|---|
| `cad/litterbot.scad` | The whole robot in one [OpenSCAD](https://openscad.org/) file. Every size is a named number at the top. |
| `cad/plate.scad` | Lays every part out flat, for a picture |
| `stl/` | The 17 parts, ready to slice |
| `docs/` | The guides, and pictures of the design |
| `setup.sh` | **The one setup command** (`bash setup.sh` on the Pi): for now, ROS 2 Jazzy in Docker for learning |
| `ros/`, `ros.sh` | The ROS 2 box (Dockerfile), and `./ros.sh` to open it (`turtle`, `drive`, or a ROS terminal) |

The code for the robot comes once the parts have arrived and each one has been tested.

## Ideas from every Robotics Decoded episode

| Ep. | Idea | On LitterBot |
|---|---|---|
| 1 | How robots see | The webcam and an AI that finds litter |
| 2 | How robots decide | A priority list: safety first, then battery, then litter |
| 3 | Finding your way without GPS | Wheel encoders count turns |
| 4 | PID control | Smooth driving up to the litter |
| 5 | Walking robots | Wheels instead of legs: simpler and steadier |
| 6 | Robot hands | A two-finger claw with lips on the tips |
| 7 | Mars rover | Drives itself |
| 8 | Drones | Left out: too loud and power-hungry indoors |
| 9 | How AI learns | Train the litter finder on photos of my own floor |
| 11 | Robot feelings | OLED eyes |
| 15 | Motors | TT gear motors, metal-gear servos, a capacitor, hardware PWM |
| 17 | Surgery robots | A person can take over |
| 19 | Robot safety | E-stop, bumpers, cliff sensors |

Episodes 10, 12, 13, 14, 16 and 18 are ideas for later (see the project page).

## License

MIT. See [LICENSE](LICENSE).
