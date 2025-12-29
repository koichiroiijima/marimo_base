#!/bin/bash
set -ex
cd "$(dirname "$0")"

PYTHON_VERSION=${1:-3.14.2}
VERSION=0.1.0
UV_VERSION="0.9.18"

docker build . --progress=plain -t marimo_base:${VERSION} \
    --build-arg IMAGE_NAME="marimo_base" \
    --build-arg PYTHON_VERSION=${PYTHON_VERSION} \
    --build-arg UV_VERSION=${UV_VERSION} \
    --build-arg USERNAME="appuser" \
    --build-arg USER_ID=$(id -u) \
    --build-arg GROUP_ID=$(id -g)
    
docker tag marimo_base:${VERSION} marimo_base:latest

docker login
docker tag marimo_base:${VERSION} koichiroiijima/marimo_base:${VERSION}
docker tag marimo_base:${VERSION} koichiroiijima/marimo_base:latest
docker push koichiroiijima/marimo_base:${VERSION}
docker push koichiroiijima/marimo_base:latest