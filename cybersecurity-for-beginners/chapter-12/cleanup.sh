#!/bin/bash
# cleanup.sh: remove the lab network, and nothing else
hosts="laptop desktop guest switch router web"
hosts+=" office kitchen backup"      # names of volume 2
for host in $hosts; do
  sudo rm -f /etc/netns/nb-$host/{resolv.conf,hosts}
  [ ! -d /etc/netns/nb-$host ] || sudo rmdir /etc/netns/nb-$host
  [ -e /run/netns/nb-$host ] || continue
  for signal in TERM KILL; do    # first ask, then force
    pids=$(sudo ip netns pids nb-$host)
    [ -z "$pids" ] && break
    sudo kill -$signal $pids 2> /dev/null; sleep 1
  done
  sudo ip netns delete nb-$host
done
sudo rm -f /run/notebook-{dns.pid,dns.leases,web.pid,ssh.pid}
if ls /run/netns 2> /dev/null | grep -qE "^nb-(${hosts// /|})$"
then echo "Something is left. Restart Ubuntu."; exit 1
else echo "Clean: no lab is running."
fi
