#!/bin/bash
# check.sh: is this system ready for the lab? It changes nothing.
problems=0
bad() { echo "PROBLEM  $1"; problems=$((problems + 1)); }
note() { echo "NOTE     $1"; }

if [ "$(id -u)" = 0 ]; then
  bad "You are root. Use your normal user. The scripts call sudo."
fi
case $(uname -r) in
  *-Microsoft) bad "This is WSL 1. The lab needs WSL 2. See the set-up pages." ;;
esac
. /etc/os-release 2> /dev/null
if [ "$ID $VERSION_ID" != "ubuntu 24.04" ]; then
  note "The book was tested on Ubuntu 24.04. You have ${PRETTY_NAME:-another system}."
fi

check() {    # command, package
  PATH=$PATH:/usr/sbin:/sbin command -v "$1" > /dev/null || bad "$1 is missing. Type: sudo apt install $2"
}
check sudo sudo
check ip iproute2
check ping iputils-ping
check ssh openssh-client
check sshd openssh-server
check openssl openssl
check gpg gpg
check curl curl
check oathtool oathtool
check rsync rsync
check file file
check python3 python3
check ufw ufw
check nft nftables
check nc netcat-openbsd
check tcpdump tcpdump

[ -e /proc/self/ns/net ] || bad "This system has no network namespaces."
if ls /run/netns 2> /dev/null | grep -q '^nb-'; then
  note "A lab is running. bash cleanup.sh removes it."
fi

if [ $problems = 0 ]; then
  echo "READY    Everything is here."
else
  echo "Problems found: $problems"
  exit 1
fi
