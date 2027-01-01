#!/bin/bash
# cleanup.sh: remove only what has a label of this book.
#   bash cleanup.sh            containers and networks
#   bash cleanup.sh --volumes  volumes, with their data
# It shows a list and asks before it removes anything.
set -e
trap 'echo "STOPPED. Read the line above."' ERR
p=com.docker.compose.project
labels="nb-book $p=nb-visits $p=nb-site $p=nb-secret
  $p=nb-menu $p=nb-omar"
list() {
  for label in $labels; do
    sudo docker "$@" --filter "label=$label"
  done
}
ask() {
  read -r -p "Remove all of this? Type yes: " answer
  if [ "$answer" != yes ]; then
    echo "Nothing removed."; exit
  fi
}
sudo docker version > /dev/null
case "$1" in
--volumes)
  volumes=$(list volume ls -q)
  if [ -z "$volumes" ]; then echo "No volumes."; exit; fi
  echo "Volumes, with ALL THEIR DATA:" $volumes
  ask
  sudo docker volume rm $volumes ;;
"")
  boxes=$(list ps -a --format '{{.Names}}')
  nets=$(list network ls --format '{{.Name}}')
  if [ -z "$boxes$nets" ]; then echo "All clean."; exit; fi
  echo "Containers:" $boxes
  echo "Networks:" $nets
  ask
  if [ -n "$boxes" ]; then sudo docker rm -f $boxes; fi
  if [ -n "$nets" ]; then sudo docker network rm $nets; fi
  echo "Done. Volumes and images are still there." ;;
*) echo "Only --volumes is possible here."; false ;;
esac
