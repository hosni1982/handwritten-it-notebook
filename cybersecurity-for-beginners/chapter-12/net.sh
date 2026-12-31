#!/bin/bash
# net.sh: the tiny network that you will protect
set -e        # stop at the first error, and say so
trap '[ $? = 0 ] || echo "STOPPED. The lab is not ready."' EXIT
source lab.sh
bash cleanup.sh
plug() {    # host, address, port of the switch
  sudo ip link add $3 netns nb-switch type veth \
    peer name eth0 netns nb-$1
  on switch ip link set $3 master br0 up
  on $1 ip address add $2 dev eth0
  on $1 ip link set eth0 up
}
for host in switch laptop desktop guest router web; do
  sudo ip netns add nb-$host
  on $host ip link set lo up
done
on switch ip link add br0 type bridge
on switch ip link set br0 up
plug laptop  192.168.10.10/24 port1
plug desktop 192.168.10.20/24 port2
plug guest   192.168.10.66/24 port3
plug router  192.168.10.1/24  port4

# the web host, behind the router
sudo ip link add wan netns nb-router type veth \
  peer name eth0 netns nb-web
on router ip address add 203.0.113.1/24 dev wan
on router ip link set wan up
on router sysctl -q -w net.ipv4.ip_forward=1
on web ip address add 203.0.113.80/24 dev eth0
on web ip link set eth0 up
on web ip route add default via 203.0.113.1
for host in laptop desktop guest; do
  on $host ip route add default via 192.168.10.1
  sudo mkdir -p /etc/netns/nb-$host     # names, without DNS
  printf "%s\n" "192.168.10.20 desktop" \
    "203.0.113.80 www.notebook.test" |
    sudo tee /etc/netns/nb-$host/hosts > /dev/null
  on $host ping -c 1 -w 9 203.0.113.80 > /dev/null   # test
done
echo "Lab ready: laptop, desktop, guest, router, and web."
