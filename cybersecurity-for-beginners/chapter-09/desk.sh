#!/bin/bash
# desk.sh: start an ssh server on the desktop of the lab
set -e        # stop at the first error, and say so
trap '[ $? = 0 ] || echo "STOPPED. No ssh server."' EXIT
source lab.sh
[ -f hostkey ] || ssh-keygen -q -t ed25519 -N "" -f hostkey
touch allowed              # the public keys that may enter
cat > desk.conf <<END
ListenAddress 192.168.10.20
HostKey $PWD/hostkey
AuthorizedKeysFile $PWD/allowed
PasswordAuthentication no
KbdInteractiveAuthentication no
PidFile /run/notebook-ssh.pid
END
cat > ssh.conf <<END
Host desktop
  HostName 192.168.10.20
  User $USER
  IdentitiesOnly yes
  UserKnownHostsFile $PWD/known
END
sudo mkdir -p /run/sshd
on desktop /usr/sbin/sshd -f $PWD/desk.conf -E $PWD/desk.log
on laptop nc -z -w 5 desktop 22        # the test
echo "The desktop is waiting for ssh."
