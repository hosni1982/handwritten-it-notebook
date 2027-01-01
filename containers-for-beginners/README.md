# Containers for Beginners: the lab files

These are the scripts and programs of the book *Containers for Beginners*
(The Handwritten IT Notebook, volume 4), exactly as printed. You can also type
them from the book.

You need Ubuntu 24.04 on a practice system, not on a computer that matters.

1. Copy everything into the folder of the book:

   ```
   mkdir -p ~/NotebookLab/Containers
   cp -r . ~/NotebookLab/Containers/
   cd ~/NotebookLab/Containers
   ```

2. Read `install.sh`, then run it once: `bash install.sh`.
   It installs Docker Engine from the package list of Docker.

3. Check your system: `bash check.sh`. It changes nothing.

`ps.sh` is `docker ps` with three columns. It saves no setting.

`cleanup.sh` looks for the label `nb-book` and for the Compose projects of this
book. It shows a list and asks before it removes containers and networks.
Volumes and their data go only with `bash cleanup.sh --volumes`, after a second
list and question. Use it only on a practice machine.

The files in `ch12` contain four faults on purpose, and `ch12/omar` is the last
mission. You find them in chapter 12.

Docker is a trademark of Docker, Inc. This project is independent.
