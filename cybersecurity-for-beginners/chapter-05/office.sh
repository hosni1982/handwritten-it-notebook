#!/bin/bash
# office.sh: a small office to repair. office.sh remove: undo
set -e        # stop at the first error, and say so
trap '[ $? = 0 ] || echo "STOPPED. Read the line above."' EXIT
sudo rm -rf /srv/nb-office
for name in nb-nora nb-omar; do
  ! id $name &> /dev/null || sudo userdel $name
done
! getent group nb-team > /dev/null || sudo groupdel nb-team
if [ "$1" = remove ]; then echo "The office is gone."; exit; fi
sudo groupadd nb-team
sudo useradd -M -s /usr/sbin/nologin -G nb-team nb-nora
sudo useradd -M -s /usr/sbin/nologin nb-omar
sudo mkdir /srv/nb-office
sudo chown $USER: /srv/nb-office
cd /srv/nb-office
echo "Nora 4100, Omar 3900"       > salaries.txt
echo "Move to the new shop in May" > plan.txt
echo "Open from 9 to 5"           > hours.txt
echo "tar -czf office.tgz *.txt"  > save.sh
chmod 755 .
chmod 644 salaries.txt plan.txt hours.txt
chmod 777 save.sh
echo "Ready: /srv/nb-office"
