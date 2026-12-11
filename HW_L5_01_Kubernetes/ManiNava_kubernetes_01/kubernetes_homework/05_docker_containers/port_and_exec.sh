#!/bin/bash

set -e

docker rm -f lab-web 2>/dev/null || true

docker run -d --name lab-web -p 9080:80 nginx:alpine

sleep 2

curl -s -o /dev/null -w "%{http_code}\n" http://localhost:9080 > curl_status.txt

curl -s http://localhost:9080 | head -n 5 > curl_body.txt

docker port lab-web >> curl_status.txt

docker exec lab-web sh -c 'echo lab-test > /tmp/test.txt'

docker exec lab-web cat /tmp/test.txt > exec_result.txt

docker stop lab-web && docker rm lab-web
