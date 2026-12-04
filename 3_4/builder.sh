#!/bin/sh

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

set -e

git clone "https://github.com/$1" repo
cd repo
docker build -t "$2" .
echo "$DOCKER_PWD" | docker login -u "$DOCKER_USER" --password-stdin
docker push "$2"
