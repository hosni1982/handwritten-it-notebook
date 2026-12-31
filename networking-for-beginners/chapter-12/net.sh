#!/bin/bash
# net.sh: the tiny network
set -e        # stop at the first error, and say so
trap '[ $? = 0 ] || echo "STOPPED. The lab is not ready."' EXIT
source lab.sh
bash cleanup.sh
plug() {    # host, MAC, address, port of the switch
  sudo ip link add $4 netns nb-switch type veth \
    peer name eth0 netns nb-$1 address $2
  on switch ip link set $4 master br0 up
  on $1 ip address add $3 dev eth0
  on $1 ip link set eth0 up
}
for host in switch laptop desktop router; do
  sudo ip netns add nb-$host
  on $host ip link set lo up
done
on switch ip link add br0 type bridge
on switch ip link set br0 up
plug laptop  02:00:00:00:00:10 192.168.10.10/24 port1
plug desktop 02:00:00:00:00:20 192.168.10.20/24 port2
plug router  02:00:00:00:00:01 192.168.10.1/24  port3
on laptop ping -c 1 -w 9 192.168.10.20 > /dev/null    # tests
on laptop ping -c 1 -w 9 192.168.10.1 > /dev/null
for host in laptop desktop router; do
  on $host ip neigh flush all       # forget the tests
done
echo "Lab ready: laptop, desktop, and router can talk."

# chapter 08: a second network behind the router
sudo ip netns add nb-web
on web ip link set lo up
sudo ip link add wan address 02:00:00:00:01:01 netns nb-router \
  type veth \
  peer name eth0 address 02:00:00:00:01:80 netns nb-web
on router ip address add 203.0.113.1/24 dev wan
on router ip link set wan up
on web ip address add 203.0.113.80/24 dev eth0
on web ip link set eth0 up
on router sysctl -q -w net.ipv4.ip_forward=1
on laptop ip route add default via 192.168.10.1
on desktop ip route add default via 192.168.10.1
on web ip route add default via 203.0.113.1
on laptop ping -c 1 -w 9 203.0.113.80 > /dev/null     # the test
echo "Web host ready: the laptop can reach it."

# chapter 10: laptop and desktop ask the router for names
for host in laptop desktop; do
  sudo mkdir -p /etc/netns/nb-$host
  echo "nameserver 192.168.10.1" |
    sudo tee /etc/netns/nb-$host/resolv.conf > /dev/null
done
