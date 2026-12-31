# Networking for Beginners: the lab scripts

These are the scripts of the book *Networking for Beginners* (The Handwritten IT Notebook, volume 2, edition 1).
They build a tiny network inside your own Ubuntu. No extra hardware is needed.

**Use a practice system**, never a computer that matters to you or to your job. The scripts use `sudo`.

## Start in three steps

1. Check your system. This changes nothing.

       bash check.sh

2. Copy the files of your chapter. For chapter 07:

       mkdir -p ~/NotebookLab/Network
       cp chapter-07/* ~/NotebookLab/Network/
       cd ~/NotebookLab/Network

   This replaces files with the same name in that folder.

3. Load the short word `on`, then start the lab.

       source lab.sh
       bash net.sh

Wait for the words **Lab ready**. If you see **STOPPED**, read the message above it.

## Which script do I start?

| Chapter | Start | What you get |
|---|---|---|
| 04, 05, 06 | `bash two.sh` | two hosts and one cable |
| 07 | `bash net.sh` | a switch and three hosts |
| 08, 09 | `bash net.sh` | the same, with a router and a web host |
| 10 | `bash net.sh`, then `on router dnsmasq -C dns.conf` | names |
| 11 | `bash net.sh`, then `bash services.sh` | names, DHCP, NAT, and a web page |
| 12 | the same, then `bash break.sh` | a fault to find |

## Clean up

    bash cleanup.sh

It stops the programs of the lab, then removes its hosts and settings. It knows eight names, and all of them start with `nb-`.
It does not touch other networks, and it keeps your files.

## Good to know

- In every new terminal, enter the folder and type `source lab.sh` again.
- Tested on Ubuntu 24.04. Not yet tested on WSL 2 or on Multipass.
- The file `VERSION` says which edition of the book these files belong to.
- The scripts were written with the help of Claude, an artificial intelligence tool made by Anthropic.
