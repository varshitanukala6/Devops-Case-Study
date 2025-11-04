#!/usr/bin/env bash
set -euo pipefail

IMAGE="yourdockerhubusername/devops-nodejs:${GIT_COMMIT:-latest}"
echo "Building Docker image: $IMAGE"
docker build -t $IMAGE .
echo "Pushing Docker image to DockerHub..."
docker push $IMAGE
