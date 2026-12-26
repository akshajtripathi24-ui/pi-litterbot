#!/bin/bash
# 🐢 Opens ROS 2 in its Docker box (made by setup.sh). Run it in a terminal on the Pi's own desktop (not over SSH),
# so the turtle's window can open.
#   ./ros.sh          a ROS terminal: type ros2 commands
#   ./ros.sh turtle   the turtlesim window
#   ./ros.sh drive    drive the turtle with the arrow keys (in a second terminal)
IMG=litterbot-ros
D=docker
docker info >/dev/null 2>&1 || D="sudo docker"            # (before you log out and in once after setup: sudo)
if ! $D image inspect "$IMG" >/dev/null 2>&1; then
  echo "ROS isn't set up yet. Run: bash setup.sh"; exit 1
fi
# let the box (which runs as root) draw windows on your screen: only root, nobody else
command -v xhost >/dev/null && xhost +SI:localuser:root >/dev/null 2>&1
# --net=host and --ipc=host: every box shares the Pi's network, so ROS programs in different terminals find each other
ARGS=(run -it --rm --net=host --ipc=host -e DISPLAY="${DISPLAY:-:0}" -e QT_X11_NO_MITSHM=1 -v /tmp/.X11-unix:/tmp/.X11-unix:ro)
case "${1:-}" in
  turtle) exec $D "${ARGS[@]}" "$IMG" ros2 run turtlesim turtlesim_node ;;
  drive)  exec $D "${ARGS[@]}" "$IMG" ros2 run turtlesim turtle_teleop_key ;;
  "")     exec $D "${ARGS[@]}" "$IMG" bash ;;
  *)      sed -n 2,7p "$0"; exit 1 ;;
esac
