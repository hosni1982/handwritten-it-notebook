# Cybersecurity for Beginners: the lab files

These are the files of the book *Cybersecurity for Beginners* (The Handwritten IT Notebook, volume 3, edition 1).
The book teaches defense. Everything happens inside your own Ubuntu.

**Use a practice system**, never a computer that matters to you or to your job. The scripts use `sudo`.
Test only systems that belong to you, or that you have written permission to test.

## Start in three steps

1. Check your system. This changes nothing.

       bash check.sh

2. Copy the files of your chapter. For chapter 09:

       mkdir -p ~/NotebookLab/Security
       cp chapter-09/* ~/NotebookLab/Security/
       cd ~/NotebookLab/Security

   This replaces files with the same name in that folder.

3. From chapter 09 on, load the short word `on`, then start the lab.

       source lab.sh
       bash net.sh

Wait for the words **Lab ready**. If you see **STOPPED**, read the message above it.

## What is in the folders?

| Chapter | Files | What for |
|---|---|---|
| 04 | mails, names, and attachments | messages to examine; all names are invented, and `invoice.pdf` is a harmless script |
| 05 | `office.sh` | two test users and a folder to repair |
| 07 | `backup.sh` | one dated copy per day |
| 09 | `net.sh`, `desk.sh` | the network and an ssh server |
| 10 | `certs.sh`, `https.sh` | test certificates and a small website |
| 11 | `guard.conf` | the firewall rules |
| 12 | `incident.sh`, `stop.conf`, `door.log` | the case. **Do not read `incident.sh` before you solve it.** |

Chapters 01, 02, 03, 06, and 08 need no files.

## Clean up

    bash office.sh remove
    bash cleanup.sh

The first line removes the test users of chapter 05. The second one removes the lab network. Your own files stay.

## Good to know

- In every new terminal, enter the folder and type `source lab.sh` again.
- Tested on Ubuntu 24.04. Not yet tested on WSL 2 or on Multipass.
- This `net.sh` is not the one from volume 2. Use a separate folder for each book.
- The file `VERSION` says which edition of the book these files belong to.
- The files were written with the help of Claude, an artificial intelligence tool made by Anthropic.
