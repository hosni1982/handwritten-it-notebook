#!/bin/bash
# backup.sh FOLDER: a new dated copy, never over an old one
set -e        # stop at the first error, and say so
trap '[ $? = 0 ] || echo "STOPPED. No new backup."' EXIT
file=backups/$1-$(date +%F).tgz
ls -d "$1" > /dev/null                 # does it exist?
mkdir -p backups
if [ -e "$file" ]; then echo "$file exists."; exit 1; fi
tar -czf "$file" "$1"
tar -tzf "$file" > /dev/null           # can we read it?
sha256sum "$file" > "$file.sha256"
echo "Saved: $file"
