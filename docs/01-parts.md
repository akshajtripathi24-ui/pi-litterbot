# 1. Parts

Every part is an exact Amazon listing, checked on 22 December 2026. Prices change, so check before you buy.

**No soldering anywhere.** Each part below says why it doesn't need any.

## To buy

| # | Part | Exact product | Used | Price | Soldering? |
|---|---|---|---|---|---|
| 1 | Drive motors + wheels | [4 sets TT gear motor 3-6V, dual shaft, 1:48, with wheels](https://www.amazon.com/dp/B099Z85573) | 2 | $8.79 | None: wires already attached |
| 2 | Motor driver | [TB6612FNG, pre-soldered pin header version (2)](https://www.amazon.com/dp/B0HFMH9T4L) | 1 | $9.49 | None: pins already soldered on |
| 3 | Wheel encoders | [Slotted IR speed sensor module, 5.9 mm slot (10)](https://www.amazon.com/dp/B0CHDRF497) | 2 | $9.99 | None: pins come on the board |
| 4 | Arm servos | [MG90S metal gear micro servo (4)](https://www.amazon.com/dp/B0CP98TZJ2) | 3 | $14.88 | None: plug-in cable |
| 5 | Distance sensor | [HC-SR04 ultrasonic (2)](https://www.amazon.com/dp/B0B1MJJLJP) | 1 | $6.49 | None: pins come on the board |
| 6 | Cliff sensors | [TCRT5000 IR reflective sensor module (10)](https://www.amazon.com/dp/B08YRCR6ML) | 2 | $8.69 | None: pins come on the board |
| 7 | Bumpers | [Mechanical endstop limit switch module with 1 m cable (6)](https://www.amazon.com/dp/B07PCN6T6F) | 2 | $11.99 | None: comes with its cable |
| 8 | Emergency stop | [22 mm 1NO 1NC red mushroom e-stop (LA38A-11ZS)](https://www.amazon.com/dp/B07C4YCYRZ) | 1 | $9.99 | None: screw terminals |
| 9 | Face screen | [HiLetgo 0.96" SSD1306 I2C OLED, white](https://www.amazon.com/dp/B06XRBTBTB) | 1 | $7.34 | None: pins already soldered on |
| 10 | Caster ball | [3/4" steel balls (6)](https://www.amazon.com/dp/B008L3V098) | 1 | $7.45 | None |
| 11 | Screw kit | [M2/M2.5/M3/M4 screws, nuts and washers (888)](https://www.amazon.com/dp/B0G8F366MV) | many | $9.99 | None |
| 12 | Long screws | [M3 × 30 mm (140)](https://www.amazon.com/dp/B0FS1Q352H) | 4 | $6.59 | None |
| 13 | Battery holder | [4 × AA holder with leads (2)](https://www.amazon.com/dp/B07T7MTRZX) | 1 | $5.98 | None: wires go into the breadboard |
| 14 | Capacitor | [1000 µF 16 V (20)](https://www.amazon.com/dp/B089R4QWR3) | 1 | $4.99 | None: legs go into the breadboard |
| 15 | Breadboard | [ELEGOO 400-point (3)](https://www.amazon.com/dp/B01EV640I6) | 1 | $6.59 | None |
| 16 | Jumper wires | [ELEGOO 120 Dupont wires, M-F, M-M, F-F](https://www.amazon.com/dp/B01EV70C78) | ~40 | $6.98 | None |
| 17 | Pi power | [INIU 10000 mAh 22.5 W power bank](https://www.amazon.com/dp/B09176JCKZ) | 1 | $20.69 | None |
| | | | | **$156.91** | |

## Probably already have

| Part | Notes |
|---|---|
| Raspberry Pi 5 (16 GB) + Active Cooler | Borrowed from the smart home, which is offline while it's in the robot. Same microSD card. |
| USB webcam | Also from the smart home. Clips onto the ledge on the face panel. |
| 1 kΩ and 2 kΩ resistors | From the ELEGOO starter kit. They make the HC-SR04's 5 V echo safe for the Pi. |
| USB-C to USB-C cable | Power bank to Pi. [Anker 1 ft 2-pack](https://www.amazon.com/dp/B0CFZNZN25) if you need one. |
| 4 × AA batteries | Normal ones work. Rechargeable ones give 4.8 V, which suits the servos better ([charger + 4 NiMH](https://www.amazon.com/dp/B00IM3P8GS)). |
| PLA filament | About 210 g. Print the encoder discs in black ([SUNLU black 1 kg](https://www.amazon.com/dp/B07XG3RM58)). |
| Zip ties, a hook-and-loop strap, double-sided tape | Hold the power bank and battery holder down. |

## Things to check when they arrive

- **Motor driver:** one reviewer got a board with a blob of solder joining two pins. Look at both boards and use the clean one.
- **Power bank:** any USB-C power bank that gives 5 V at 3 A and is smaller than 105 × 70 mm fits.
- **Bumper modules:** read the S, -, + labels printed on the little board before wiring. Some batches are wired the other way round.
