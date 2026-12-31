#!/bin/bash
# two.sh: laptop and desktop, one cable
set -e        # stop at the first error, and say so
trap '[ $? = 0 ] || echo "STOPPED. The lab is not ready."' EXIT
source lab.sh
bash cleanup.sh
sudo ip netns add nb-laptop
sudo ip netns add nb-desktop
sudo ip link add end1 netns nb-laptop type veth \
  peer name end2 netns nb-desktop
on laptop ip address add 192.168.10.10/24 dev end1
on desktop ip address add 192.168.10.20/24 dev end2
on laptop ip link set end1 up
on desktop ip link set end2 up
on laptop ping -c 1 -w 9 192.168.10.20 > /dev/null    # the test
echo "Lab ready: laptop and desktop can talk."
