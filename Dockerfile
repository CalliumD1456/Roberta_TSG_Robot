FROM osrf/ros:humble-desktop-full

# 1. Install general dependencies and hardware drivers
RUN apt-get update && apt-get install -y \
    ros-humble-rplidar-ros \
    ros-humble-joy \
    ros-humble-teleop-twist-joy \
    python3-pip \
    git \
    && rm -rf /var/lib/apt/lists/*

# 2. Install micro-ROS agent (Critical for your ESP32 real-time control)
RUN mkdir -p /uros_ws/src && cd /uros_ws/src \
    && git clone -b humble https://github.com/micro-ROS/micro_ros_setup.git \
    && cd /uros_ws \
    && apt-get update \
    && rosdep update \
    && rosdep install --from-paths src --ignore-src -y \
    && /bin/bash -c "source /opt/ros/humble/setup.bash && colcon build"

# 3. Create the workspace directory for the future
WORKDIR /robot_ws

# Note: COPY and Build lines are commented out until you have code in /src
# COPY ./src ./src
# RUN /bin/bash -c "source /opt/ros/humble/setup.bash && colcon build"

CMD ["bash"]