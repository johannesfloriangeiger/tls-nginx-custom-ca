#!/bin/zsh
docker run \
  -p 8443:8443 \
  -p 8444:8444 \
  -p 8445:8445 \
  -v ./certificates:/etc/tls \
  -v ./nginx/nginx.conf:/etc/nginx/nginx.conf \
  nginx