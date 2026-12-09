#!/bin/bash
[ -f "$1" ]&&{ echo 'Failas yra';exit 0;}
echo 'Failo nera';exit 1
