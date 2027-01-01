#!/bin/bash
# restore.sh FILE.tgz VOLUME: unpack a copy into a NEW volume
set -e
trap 'echo "STOPPED. Nothing restored."' ERR
test -f "$1"
if sudo docker volume inspect "$2" > /dev/null 2>&1; then
  echo "The volume $2 exists already"; false
fi
sudo docker volume create --label nb-book "$2" > /dev/null
sudo docker run --rm -v "$2":/data -v "$PWD":/copy:ro \
  alpine:3.23 tar -xzf "/copy/$1" -C /data
echo "Restored: $1 into $2"
