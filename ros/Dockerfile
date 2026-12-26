# ROS 2 Jazzy (the long-term version, supported until May 2029) for the LitterBot, in a Docker "box".
# ROS 2 is made for Ubuntu, so it runs in this box on Raspberry Pi OS, and nothing else on the Pi changes.
# For now: turtlesim, the classic way to learn ROS. The LitterBot's own parts get added here later.
FROM ros:jazzy-ros-base
RUN apt-get update && apt-get install -y --no-install-recommends ros-jazzy-turtlesim \
    && rm -rf /var/lib/apt/lists/*
# every terminal in the box knows the ros2 commands
RUN echo "source /opt/ros/jazzy/setup.bash" >> /root/.bashrc
WORKDIR /root
