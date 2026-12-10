#!/bin/sh

# example crontab entry for python via docker
# 0 3 * * * /share/Container/artcraft/dockerCallArtcraftDeploy.sh >> /share/Container/artcraft/deploy.log 2>&1

# export absolute path of ocker, because it is not set in the cron session
export PATH="/share/CACHEDEV1_DATA/.qpkg/container-station/bin:$PATH"

# Artcraft Deployment Wrapper
docker run --rm \
  -v /share/Container/artcraft:/app \
  -v /share/data1/wwwroot:/var/www \
  python:3 \
  sh -c "pip install requests --quiet --root-user-action=ignore && python /app/deploy.py"