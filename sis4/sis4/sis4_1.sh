#!/bin/bash

if [ $# -ne 4 ]; then
  echo "Arguments: <dockerhub_user> <dockerhub_pass> <image_name> <tag>"
  exit 1
fi

USER=$1
PASS=$2
IMAGE=$3
TAG=$4

echo "Building image $IMAGE:$TAG ..."
docker build -t "$IMAGE:$TAG" .

echo "Logging in to Docker Hub..."
echo "$PASS" | docker login -u "$USER" --password-stdin

echo "Pushing image..."
docker push "$IMAGE:$TAG"

echo "Done!"
