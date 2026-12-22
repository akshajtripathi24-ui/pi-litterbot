# 3. Wiring

Wire everything with the **e-stop pressed** and the power bank unplugged. GPIO numbers are the Pi's BCM numbers; "pin" is the physical pin on the 40-pin header.

> ⚠️ **The 6 V battery rail only powers the motors and servos.** It never touches the Pi's 5 V or 3.3 V pins. Only the grounds join.

## Power

| From | To | Notes |
|---|---|---|
| Power bank USB-C | Pi 5 USB-C power port | USB-C to USB-C cable. The Pi will say the supply isn't 5 A. That's fine: it limits the USB ports to 600 mA, which is enough for the webcam. |
| AA holder red (+) | E-stop NC contact, one side | Pressing the e-stop cuts this wire. |
| E-stop NC contact, other side | Breadboard + rail marked **6 V** | Powers the motors and servos only. |
| AA holder black (-) | Breadboard - rail | |
| Breadboard - rail | Pi GND (pin 6) | Joins the battery's minus to the Pi's ground. |
| 1000 µF capacitor, long leg (+) | 6 V rail, next to the servo wires | The leg by the stripe goes to the - rail. |
| E-stop NO contact | GPIO7 (pin 26) and GND | So the Pi can tell the button was pressed. |

## Signals

| Part | Part pin | Pi GPIO | Pi pin | Notes |
|---|---|---|---|---|
| Motor driver (TB6612FNG) | VM | | | 6 V rail |
| | VCC | 3.3 V | 1 | |
| | GND | | | - rail |
| | STBY | 25 | 22 | High = motors allowed to run |
| | PWMA / AIN1 / AIN2 | 19 / 23 / 24 | 35 / 16 / 18 | Left motor |
| | PWMB / BIN1 / BIN2 | 21 / 5 / 6 | 40 / 29 / 31 | Right motor |
| | AO1, AO2 / BO1, BO2 | | | Left motor / right motor. If one spins the wrong way, swap its two wires. |
| Left / right encoder | OUT | 16 / 20 | 36 / 38 | Power from 3.3 V (pin 17) so the output is safe for the Pi |
| Yaw servo | orange | 12 | 32 | Brown to -, red to 6 V. Hardware PWM, already set up on the Pi for the smart home. |
| Lift servo | orange | 13 | 33 | Hardware PWM |
| Claw servo | orange | 18 | 12 | Software pulses to start: it only opens and closes |
| HC-SR04 | VCC / TRIG | 5 V / 17 | 2 / 11 | |
| | ECHO | 27 | 13 | Through a 1 kΩ resistor, with a 2 kΩ resistor from GPIO27 to GND. That turns its 5 V into about 3.3 V. |
| Left / right cliff sensor (TCRT5000) | D0 | 22 / 10 | 15 / 19 | 3.3 V and GND. Turn its screw until its light goes off when you lift the robot. GPIO10 is fine while SPI is off (it's off unless you turned it on). |
| Left / right bumper (limit switch module) | S | 4 / 9 | 7 / 21 | + to 3.3 V, - to GND. Plug in its cable, then push male jumper wires into the other end. Check the S, -, + labels on the board. |
| OLED | SDA / SCL | 2 / 3 | 3 / 5 | VCC to 3.3 V, GND to GND |
| Webcam | USB | | | Any USB port |

## Why two batteries?

Motors and servos pull big bursts of current. On their own AA pack, those bursts can't make the Pi restart, and the e-stop can cut them without turning the Pi off. That's a lesson from the smart home, where the servos stuttered.
