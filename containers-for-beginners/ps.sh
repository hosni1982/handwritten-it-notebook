#!/bin/bash
# ps.sh: docker ps with three columns. It changes nothing.
sudo docker ps "$@" --format \
  'table {{.Names}}\t{{.Image}}\t{{.Status}}'
