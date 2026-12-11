#!/bin/bash

set -e

docker pull nginx:alpine

docker images | grep nginx > image_list.txt

docker tag nginx:alpine my-nginx:v1

docker images | grep -E 'nginx|my-nginx' >> image_list.txt

docker inspect nginx:alpine --format '{{.Architecture}} {{.Os}}' > image_inspect.txt

docker history nginx:alpine --no-trunc | head -n 15 > image_history.txt

docker rmi my-nginx:v1 2>/dev/null || true
