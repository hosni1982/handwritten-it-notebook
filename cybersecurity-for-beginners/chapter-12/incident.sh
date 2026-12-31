#!/bin/bash
# incident.sh: something happens in your lab
# Stop reading here! First solve the case, then come back.
set -e        # stop at the first error, and say so
trap '[ $? = 0 ] || echo "STOPPED. No incident today."' EXIT
bash net.sh > /dev/null
mkdir case; cp *.sh stop.conf case; cd case      # a fresh folder
mkdir shop
echo "Coffee 3 dollars" > shop/prices.txt
echo "Open from 9 to 5" > shop/hours.txt
echo "Pay to account 1001" > shop/bank.txt
sha256sum shop/* > shop.sha256
tar -czf shop.tgz shop
ssh-keygen -q -t ed25519 -N "" -C laptop -f mykey
ssh-keygen -q -t ed25519 -N "" -C old-laptop -f oldkey
cat mykey.pub oldkey.pub > allowed
bash desk.sh > /dev/null
source lab.sh
enter() {    # host, key, user, command
  on $1 ssh -i $2 -o IdentitiesOnly=yes -o BatchMode=yes \
    -o StrictHostKeyChecking=no \
    -o UserKnownHostsFile=/dev/null \
    $3@192.168.10.20 "$4" &> /dev/null || true
}
enter laptop mykey $USER true
for name in admin test oracle backup1 pi; do
  enter guest oldkey $name true
done
enter guest oldkey $USER \
  "echo 'Pay to account 6666' > $PWD/shop/bank.txt"
grep -q 6666 shop/bank.txt             # the test
echo "Ready. Enter the folder case. A customer is worried."
