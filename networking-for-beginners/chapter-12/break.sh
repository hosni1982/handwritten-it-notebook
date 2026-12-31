#!/bin/bash
# break.sh: break one thing in the lab, at random
set -e        # stop at the first error, and say so
trap '[ $? = 0 ] || echo "STOPPED. Nothing was broken."' EXIT
source lab.sh
on laptop nc -z -w 5 www.notebook.test 80 &> /dev/null ||
  { echo "Not healthy. Run net.sh and services.sh."; exit 1; }
fault=${1:-$(( RANDOM % 5 ))}
case $fault in
  0) on switch ip link set port1 down ;;
  1) on laptop ip address del 192.168.10.10/24 dev eth0 ;;
  2) on laptop ip route del default ;;
  3) echo "nameserver 192.168.10.99" |
       sudo tee /etc/netns/nb-laptop/resolv.conf > /dev/null ;;
  4) pid=$(cat /run/notebook-web.pid)     # only the web server
     sudo ip netns pids nb-web | grep -qx "$pid"
     sudo kill "$pid" ;;
esac
echo "Something is broken. Find it."
