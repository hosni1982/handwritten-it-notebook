#!/bin/bash
# https.sh NAME: serve the folder site with NAME.crt
source lab.sh
files=$PWD
cd site
on web openssl s_server -quiet -accept 443 -WWW \
  -cert $files/$1.crt -key $files/$1.key
