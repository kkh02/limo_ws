FROM arm64v8/ros:noetic

RUN apt-get update && apt-get install -y \
    python3-pip \
    python3-opencv \
    git \
    nano \
    ros-noetic-teleop-twist-keyboard \
    ros-noetic-vision-opencv \
    ros-noetic-laser-proc \
    ros-noetic-cv-bridge \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /root/catkin_ws

# Uncomment the following lines if you want to copy and build the workspace inside the image
# COPY . /root/catkin_ws
# RUN /bin/bash -c "source /opt/ros/noetic/setup.bash && catkin_make"

CMD ["bash"]
