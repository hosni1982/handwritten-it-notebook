# lab.sh: the short word "on", for hosts of this book only
on() { sudo ip netns exec "nb-$1" "${@:2}"; }
