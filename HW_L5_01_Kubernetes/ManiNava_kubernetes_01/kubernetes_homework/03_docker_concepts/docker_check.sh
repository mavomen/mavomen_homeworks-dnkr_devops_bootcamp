#!/bin/bash

set -e

docker --version > docker_version.txt

docker info 2>/dev/null | head -n 25 >> docker_version.txt || echo "docker daemon not running" >> docker_version.txt

docker ps -a > docker_ps.txt

systemctl is-active docker 2>/dev/null > docker_service.txt || echo "n/a" > docker_service.txt
