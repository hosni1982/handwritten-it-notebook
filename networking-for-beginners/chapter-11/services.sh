#!/bin/bash
# services.sh: names, addresses, NAT, and a web page
set -e        # stop at the first error, and say so
trap '[ $? = 0 ] || echo "STOPPED. Services not ready."' EXIT
source lab.sh
on router dnsmasq -C dns.conf
on router nft add table ip nat
on router nft add chain ip nat out \
  '{ type nat hook postrouting priority 100; }'
on router nft add rule ip nat out oifname wan masquerade
mkdir -p site
echo "Hello from the tiny web" > site/index.html
on web bash -c 'echo $$ > /run/notebook-web.pid
  exec python3 -m http.server -b 0.0.0.0 -d site 80' \
  &> web.log &
for try in 1 2 3 4 5 6 7 8 9; do    # wait for the web server
  on laptop nc -z www.notebook.test 80 &> /dev/null && break
  sleep 1
done
on laptop nc -z www.notebook.test 80 &> /dev/null
echo "Services ready: http://www.notebook.test/"
