#!/bin/bash
if [ "$#" -ne 3 ]; then
	echo "Naudojimas: ./projekto-patikra.sh <apln> <file1> <file2>"
	exit 1
fi
apln="$1"
file1="$2"
file2="$3"
if [ -d "$apln" ] && [ -f "$apln/$file1" ] && [ -f "$apln/$file2" ]; then
	echo "Proj Paruostas"
	exit 0
fi
echo "Truksta proj. apln. arba filu"
exit 1
