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

### 7. ROS 2 on Raspberry Pi OS
**Problem:** The LitterBot will use ROS 2 (mapping, driving to a spot, connecting the motors, camera and litter finder), and
Akshaj wanted to start learning it before the parts arrive. ROS 2 is made for Ubuntu, but the Pi 5 runs Raspberry Pi OS, with
Pi AI and the smart home on it, so switching the whole Pi to Ubuntu wasn't an option.
**Fix:** ROS 2 Jazzy (the long-term version, until May 2029) runs in a Docker box: `ros/Dockerfile` is the official
`ros:jazzy-ros-base` image plus turtlesim. `setup.sh` is the LitterBot's one setup command: it checks there's 4 GB free,
installs Docker, builds the box and checks ROS answers, with a ✅/❌ list at the end. `./ros.sh turtle`, `./ros.sh drive` and
`./ros.sh` open it, with the Pi's network (`--net=host`, so programs in different terminals find each other) and its screen
(only root may draw on it). The lessons are in [Learning ROS 2](06-ros.md).
**Honest:** it was written and checked (bash's syntax check and shellcheck, no warnings), but not run yet: the computer it
was written on has no Docker engine and can't reach the ROS package server. The first real run is on the Pi.

