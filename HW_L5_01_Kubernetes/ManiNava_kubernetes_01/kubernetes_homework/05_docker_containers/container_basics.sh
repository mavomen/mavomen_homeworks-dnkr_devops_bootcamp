#!/bin/bash

set -e

docker rm -f lab-nginx lab-env 2>/dev/null || true

docker run -d --name lab-nginx nginx:alpine

docker ps --filter name=lab-nginx --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" > container_ps.txt

docker logs lab-nginx 2>&1 | head -n 8 > container_logs.txt

docker run -d --name lab-env -e APP_NAME=lab -e PORT=8080 alpine sleep 3600

docker exec lab-env env | grep -E 'APP_NAME|PORT' > env_vars.txt

docker stop lab-nginx lab-env && docker rm lab-nginx lab-env
