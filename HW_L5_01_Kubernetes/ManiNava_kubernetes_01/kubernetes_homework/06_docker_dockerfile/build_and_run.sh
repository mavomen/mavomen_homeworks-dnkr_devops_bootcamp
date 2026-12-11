#!/bin/bash

set -e

cd "$(dirname "$0")"

docker build -t lab-python-server:1.0 . 2>&1 | tee build_log.txt

docker images | grep lab-python-server > built_images.txt

docker run -d --name lab-py -p 8000:8000 lab-python-server:1.0

sleep 2

curl -s http://localhost:8000 > curl_app.txt

docker history lab-python-server:1.0 --no-trunc | head -n 12 > layers_after_build.txt

docker stop lab-py && docker rm lab-py
