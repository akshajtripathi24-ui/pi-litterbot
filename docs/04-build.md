# 4. Building it

![Side view](images/view_side.png)

| Step | What to do | You need | Check it worked |
|---|---|---|---|
| 1 | Print the fit test and try every part in it ([3D printing](02-printing.md)). | Fit test, an MG90S, a TT motor, the steel ball, M3 and M2.5 screws | Everything fits snugly without forcing. |
| 2 | Print all the other parts. | About 210 g of PLA | Holes are clean and nothing is warped. |
| 3 | Bolt each TT motor to its tab under the lower deck. Wires point to the back. | 2 TT motors, 4 M3 × 30 screws, 4 nuts | The motors sit flat against the deck and don't wiggle. |
| 4 | Push the wheels onto the outer shafts and the encoder discs onto the inner shafts (hub toward the motor). | Wheels, 2 encoder discs | Wheels and discs spin freely. |
| 5 | Screw the encoder sensors to their brackets, and the brackets under the deck. Slide each sensor until its slot sits around its disc's edge. | 2 slot sensors, 2 encoder brackets, M3 screws | Turn a wheel by hand: the disc passes through the slot without touching. |
| 6 | Put the steel ball in the caster post, screw the ring on, and screw the caster under the back of the deck. | Caster post and ring, steel ball, M3 screws | The ball rolls freely and the deck sits level. |
| 7 | Screw a cliff sensor to each cliff bracket, and the brackets under the deck just behind the front corners. Then screw each limit switch module under a front corner, through its own two holes and the slot in the deck, lever sticking out to the front. | 2 TCRT5000, 2 cliff brackets, 2 limit switch modules, M3 screws and nuts | Each cliff sensor is about 8 mm above the floor. |
| 8 | Put the yaw servo in the yaw riser (its cable goes out through the notch) and screw the riser to the front right of the deck. Set the servo to 90°, screw a horn to the turntable, push it on, and put in the horn's centre screw. | Yaw riser, MG90S, turntable, horn screws | The turntable points straight ahead at 90°. |
| 9 | Now put the lift servo into the turntable's stand. It blocks the screwdriver, so it goes in after step 8. | MG90S | The servo's shaft is at the top. |
| 10 | Put the claw servo in the arm, screw a horn to the arm and push it onto the lift servo, and screw the finger onto the claw servo's horn. | Arm, finger, MG90S, horn screws | The finger closes onto the fixed finger. |
| 11 | Screw the bin to the front left of the deck. Strap the power bank to the middle and tape the battery holder on top. | Bin, power bank, battery holder, strap, tape | Nothing slides when you tilt the robot. |
| 12 | Screw the 4 pillars onto the lower deck from underneath, then the top deck onto the pillars from the top. | 4 pillars, 8 M3 × 16 screws, 8 nuts | The top deck is level. |
| 13 | On the top deck: the Pi 5 on its posts, the breadboard on the left, the e-stop in its hole, the face panel at the front with the OLED and HC-SR04, and the webcam on the ledge. | Pi 5, breadboard, e-stop, OLED, HC-SR04, webcam, M2.5 and M3 screws | You can still reach the Pi's USB-C port. |
| 14 | Wire everything using [Wiring](03-wiring.md), with the e-stop pressed. | Jumper wires, resistors, capacitor | Check every wire against the table before powering anything. |
| 15 | First power-up: plug in the power bank with the e-stop still pressed. Then release the e-stop. | Charged power bank and AA batteries | The Pi boots, and nothing moves or gets warm when you release the e-stop. |
| 16 | Test each part on its own with the test scripts (they come with the code). | The Pi | Each test passes before the robot drives. |
