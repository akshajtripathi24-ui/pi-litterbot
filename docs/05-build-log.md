# 5. Build log: problems we hit

Every real problem, and how it was fixed. So far these are design problems, found in the 3D model before anything was printed.

### 1. The wheels cover the motor's outer side
**Problem:** A TT motor's wheel sits right against its outer face, so there was no room for a clamp on that side. The screw kit's longest M3 screw is 20 mm, too short to go through the motor.
**Fix:** Each motor bolts to a tab on its inner side with two M3 × 30 mm screws (a separate pack). The tab has a long slot, so the motor's two holes line up wherever they are.

### 2. The first power bank was too long
**Problem:** The first power bank I picked was 150 mm long, and the space under the top deck is about 100 mm.
**Fix:** A smaller 10000 mAh bank, held with a strap. Any bank up to 105 × 70 mm fits.

### 3. No robot-sized ball caster
**Problem:** Every ball caster on Amazon was for furniture.
**Fix:** A printed caster that holds a 3/4 inch steel ball. Its height is worked out from the wheel size, so the robot sits level.

### 4. A screwdriver couldn't reach the turntable's screw
**Problem:** The stand for the lift servo was right over the screw that holds the turntable on the yaw servo.
**Fix:** The stand moved 4 mm off centre. The turntable gets screwed on first, then the lift servo goes in.

### 5. The claw's fingers would have passed each other
**Problem:** In the close-up, the two fingers were side by side, like scissors, so they would slide past each other instead of gripping.
**Fix:** The fixed finger is wider, so the moving finger closes onto it, and both have lips at the tips.

### 6. Two parts would have needed soldering
**Problem:** The rule is no soldering. The first motor driver's listing didn't say its pins were soldered on (boards like it often come with loose pins), and the KW12 bumper switches have bare metal tabs.
**Fix:** A TB6612 listed as "pre-soldered pin header version", and 3D-printer limit switch modules that come with their cables. The modules are small boards, so they screw under the front corners through a slot in the deck. That needed room, so the yaw servo moved up onto a printed riser and the bin got a bit smaller. It added $7.38.
