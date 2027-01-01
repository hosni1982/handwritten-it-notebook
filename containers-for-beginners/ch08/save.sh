#!/bin/bash
# save.sh VOLUME: copy a volume into VOLUME.tgz, here
set -e
trap 'echo "STOPPED. No new copy."' ERR
sudo docker volume inspect "$1" > /dev/null
test ! -e "$1.tgz" || { echo "$1.tgz exists"; false; }
sudo docker run --rm -v "$1":/data:ro -v "$PWD":/copy \
  alpine:3.23 tar -czf "/copy/$1.tgz" -C /data .
echo "Saved: $1.tgz"
