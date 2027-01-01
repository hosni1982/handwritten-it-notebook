#!/bin/bash
# check.sh: is this system ready for the book?
# It changes nothing.
bad=0
say() { printf '%-9s %s\n' "$1" "$2"; }
miss() { say MISSING "$1"; bad=1; }
. /etc/os-release
if [ "$VERSION_ID" = 24.04 ]; then say OK "$PRETTY_NAME"
else say NOTE "$PRETTY_NAME (the book uses Ubuntu 24.04)"; fi
if command -v docker > /dev/null; then say OK "$(docker --version)"
else miss "Docker. Run: bash install.sh"; fi
if sudo docker info > /dev/null 2>&1; then say OK "Docker is running"
else miss "Docker sleeps. Try: sudo systemctl start docker"; fi
if sudo docker compose version > /dev/null 2>&1; then say OK "Docker Compose"
else miss "Docker Compose. Run: bash install.sh"; fi
for c in curl nc nano; do
  if command -v $c > /dev/null; then say OK "$c"
  else miss "$c. Run: sudo apt install curl netcat-openbsd nano"; fi
done
for f in ps.sh cleanup.sh ch06 ch12; do
  if [ -e $f ]; then say OK "$f is in this folder"
  else say NOTE "$f is not in this folder"; fi
done
free=$(df --output=avail -BG / | tail -1 | tr -dc 0-9)
if [ "$free" -ge 5 ]; then say OK "$free GB of free space"
else say NOTE "only $free GB of free space, 5 GB is better"; fi
if [ $bad = 0 ]; then echo "Ready. Run your first container."
else echo "Not ready yet. Look at the lines with MISSING."; fi
exit $bad
