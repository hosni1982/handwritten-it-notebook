#!/bin/bash
# certs.sh: a test authority and three certificates
set -e        # stop at the first error, and say so
trap '[ $? = 0 ] || echo "STOPPED. No certificates."' EXIT
openssl req -x509 -newkey rsa:2048 -nodes -days 30 \
  -subj "/CN=Notebook Test CA" -keyout ca.key -out ca.crt \
  2> /dev/null
make() {    # file, name of the site, days
  openssl req -newkey rsa:2048 -nodes -subj "/CN=$2" \
    -keyout $1.key -out $1.csr 2> /dev/null
  echo "subjectAltName=DNS:$2" > $1.ext
  openssl x509 -req -in $1.csr -CA ca.crt -CAkey ca.key \
    -days $3 -extfile $1.ext -out $1.crt 2> /dev/null
  rm $1.csr $1.ext
}
make good  www.notebook.test  10
make other shop.notebook.test 10
make old   www.notebook.test  0     # over at once
mkdir -p site
echo "Hello from the tiny web" > site/index.html
echo "Ready: ca.crt, good.crt, other.crt, old.crt"
