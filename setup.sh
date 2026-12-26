#!/bin/bash
# 🤖 LitterBot: the ONE setup command. On the Raspberry Pi 5:
#     cd ~/pi-litterbot && git pull && bash setup.sh
# Right now it sets up ROS 2 (in Docker) to learn with turtlesim before the robot is built. Everything the robot
# needs later (its motors, camera and litter finder) gets added to this same command. Safe to run again: anything
# already done is skipped.
set -u
cd "$(dirname "$0")" || exit 1
OK=(); BAD=()
step() { echo; echo "== $1"; }

step "1. Space on the SD card"
free_gb=$(df -BG --output=avail / | tail -1 | tr -dc '0-9')
if [ "${free_gb:-0}" -lt 4 ]; then
  BAD+=("Only ${free_gb} GB free: ROS needs about 4 GB. Free some space, then run this again.")
else
  OK+=("${free_gb} GB free")
fi

step "2. Docker (the box ROS runs in)"
if ! command -v docker >/dev/null; then
  sudo apt-get update && sudo apt-get install -y docker.io
fi
command -v xhost >/dev/null || sudo apt-get install -y x11-xserver-utils      # (lets the turtle's window open)
if command -v docker >/dev/null && sudo systemctl enable --now docker; then
  OK+=("Docker")
else
  BAD+=("Docker didn't install or start: see the error above")
fi
NEWGROUP=0
if ! id -nG "$USER" | grep -qw docker; then
  sudo usermod -aG docker "$USER" && NEWGROUP=1                              # (so ./ros.sh works without sudo)
fi

step "3. ROS 2 Jazzy + turtlesim (the first time, about 1 GB to download: 5 to 15 minutes)"
if [ ${#BAD[@]} -eq 0 ] && sudo docker build -t litterbot-ros ros/; then
  OK+=("ROS 2 Jazzy box built")
else
  BAD+=("The ROS box didn't build: see the error above (no internet? not enough space?)")
fi

step "4. Check"
if sudo docker run --rm litterbot-ros bash -c "source /opt/ros/jazzy/setup.bash && ros2 pkg list" 2>/dev/null | grep -qx turtlesim; then
  OK+=("ROS works: turtlesim found")
else
  BAD+=("ROS didn't answer the check")
fi
chmod +x ros.sh

echo; echo "================ LitterBot setup"
for x in "${OK[@]}"; do echo "✅ $x"; done
for x in "${BAD[@]+"${BAD[@]}"}"; do echo "❌ $x"; done
if [ ${#BAD[@]} -eq 0 ]; then
  echo
  echo "Try it (in a terminal on the Pi's desktop): ./ros.sh turtle   then, in a second terminal: ./ros.sh drive"
  echo "The guide: docs/06-ros.md"
  [ "$NEWGROUP" = 1 ] && echo "(Log out and back in once, so ./ros.sh doesn't need sudo. It works with sudo until then.)"
fi
