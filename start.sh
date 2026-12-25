#!/bin/sh
set -eu

cd "$(dirname "$0")"

if [ ! -f .env ]; then
  cp .env.example .env
fi

if grep -q '^DATA_DIR=' .env; then
  sed -i 's|^DATA_DIR=.*|DATA_DIR=/app/data|' .env
else
  printf '\nDATA_DIR=/app/data\n' >> .env
fi

docker rm -f 9router >/dev/null 2>&1 || true
docker build -t 9router .
docker run -d --name 9router -p 20128:20128 --env-file .env -v 9router-data:/app/data 9router