#!/bin/sh
set -eu
cd ~/app
NEW=$1
OLD=$(grep '^IMAGE_TAG=' .env | cut -d= -f2)
DC="docker compose -f docker-compose.prod.yml"
set_tag() { sed -i '/^IMAGE_TAG=/d' .env; echo "IMAGE_TAG=$1" >> .env; }
healthy() { for i in $(seq 1 15); do curl -fs localhost/ready && return 0; sleep 4; done; return 1; }
set_tag "$NEW"
if $DC up -d && $DC restart nginx prometheus && healthy; then
  echo "deployed $NEW"
else
  echo "deploy failed"
  if [ -n "$OLD" ]; then set_tag "$OLD"; $DC up -d; fi
  exit 1
fi
