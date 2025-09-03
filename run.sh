#!/bin/bash
CONTAINER_NAME=jackal_foxy

# Check if container already exists
if [ "$(docker ps -aq -f name=$CONTAINER_NAME)" ]; then
    echo "Container already exists. Starting it..."
    docker start -ai $CONTAINER_NAME
else
    echo "Creating and running new Jackal container..."
    docker run -it \
        --name $CONTAINER_NAME \
        --network host \
        --privileged \
        -v /tmp/.X11-unix:/tmp/.X11-unix \
        -e DISPLAY=$DISPLAY \
        jackal_foxy:latest \
        bash
fi
