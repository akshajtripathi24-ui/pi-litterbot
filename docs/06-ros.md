# 6. Learning ROS 2 (before the robot is built)

**ROS** (Robot Operating System) isn't really an operating system: it's the way the parts of a robot talk to each other.
The LitterBot will use it to connect its motors, its camera, the AI that spots litter, and later a map of the room and
driving to a spot without bumping into things. Here you learn the ideas with **turtlesim**, a little cartoon turtle,
before any robot parts arrive.

## Setting it up
On the Pi (with its monitor), in a terminal:

```bash
cd ~/pi-litterbot && git pull && bash setup.sh
```

The first time takes about 5 to 15 minutes (it downloads about 1 GB). It ends with a list of ✅ and ❌.

**Why Docker?** ROS 2 is made for Ubuntu, and the Pi runs Raspberry Pi OS. So ROS runs inside a "box" (a Docker container)
with Ubuntu and ROS 2 Jazzy in it. Nothing else on the Pi changes: Pi AI and the smart home keep working as before.

**Run these on the Pi's own desktop** (a terminal on its monitor), not over SSH: the turtle needs a window.

## Lesson 1: the turtle (nodes)
Open a terminal and start the turtle's window:

```bash
cd ~/pi-litterbot && ./ros.sh turtle
```

Open a **second** terminal and drive it with the arrow keys (click on that terminal first, so it gets the keys):

```bash
cd ~/pi-litterbot && ./ros.sh drive
```

✅ You're done when the turtle moves and draws a line. Each of those two programs is a **node**: one small program that
does one job. A real robot has many: one for the motors, one for the camera, one for the AI.

## Lesson 2: who's talking (topics)
Leave both running, and open a **third** terminal:

```bash
cd ~/pi-litterbot && ./ros.sh
```

That's a terminal inside the ROS box. Try these, one at a time:

```bash
ros2 node list
```

```bash
ros2 topic list
```

```bash
ros2 topic echo /turtle1/pose
```

Press Ctrl+C to stop that last one. Nodes talk by sending **messages** on **topics** (like radio channels). The driving
node sends speeds on `/turtle1/cmd_vel`, and the turtle sends where it is on `/turtle1/pose`. The LitterBot's motor node
will listen on a `cmd_vel` topic in exactly the same way.

## Lesson 3: drive it with a command
Still in the ROS terminal, make the turtle drive in a circle (forward at 2, turning at 1.8):

```bash
ros2 topic pub --rate 1 /turtle1/cmd_vel geometry_msgs/msg/Twist "{linear: {x: 2.0}, angular: {z: 1.8}}"
```

Ctrl+C stops it. That's how a robot's "brain" tells its wheels what to do, without knowing anything about the motors.

## Lesson 4: asking for something once (services)
Clear the drawing, then add a second turtle:

```bash
ros2 service call /clear std_srvs/srv/Empty
```

```bash
ros2 service call /spawn turtlesim/srv/Spawn "{x: 2.0, y: 2.0, theta: 0.0, name: 'turtle2'}"
```

A **service** is a question with one answer (topics keep streaming). The LitterBot will use one for "open the claw".

## If something goes wrong
- **"ROS isn't set up yet":** run `bash setup.sh`.
- **The turtle's window doesn't open** ("could not connect to display"): run it in a terminal on the Pi's own desktop, not over SSH.
- **"permission denied" with docker:** log out and back in once after the setup (`./ros.sh` uses sudo until then).
- **The arrow keys do nothing:** click on the `./ros.sh drive` terminal first.

## What's next
When the parts arrive, the LitterBot gets its own ROS nodes: motors (listening on `cmd_vel`), the camera, and the
litter finder. They go in this same box and the same `setup.sh`.
