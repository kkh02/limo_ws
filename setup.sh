#!/bin/bash
set -e

# [1] Check & install Docker
if ! command -v docker &> /dev/null; then
    sudo apt update -y
    sudo apt install -y apt-transport-https ca-certificates curl software-properties-common
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo apt-key add -
    sudo add-apt-repository \
     "deb [arch=arm64] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable"
    sudo apt install -y docker-ce docker-ce-cli containerd.io
fi

# [2] Install Git
sudo apt install -y git

# [3] Clone workspace
if [ ! -d ~/catkin_ws ]; then
    git clone https://github.com/kkh02/limo_ws.git ~/catkin_ws
else
    cd ~/catkin_ws && git pull
fi

# [4] Pull Docker image
IMAGE_NAME=ghcr.io/kkh02/limo_env:latest
sudo docker pull $IMAGE_NAME

# [5] Build inside container
sudo docker run -it --rm \
  --network host \
  -v ~/catkin_ws:/root/catkin_ws \
  $IMAGE_NAME \
  bash -c "source /opt/ros/noetic/setup.bash && cd /root/catkin_ws && catkin_make"

echo "Setup complete."
echo "Run the following command to start a container:"
echo "sudo docker run -it --network host -v ~/catkin_ws:/root/catkin_ws $IMAGE_NAME bash"
