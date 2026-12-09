#!/bin/bash
cd "$(dirname "$0")/.."||exit 1
r=0
./failai/failo-patikra.sh README.md
[ $? -eq 0 ]||{ echo '1 testas nepavyko';r=1;}
./failai/failo-patikra.sh nera-esamas-failas
[ $? -eq 1 ]||{ echo '2 testas nepavyko';r=1;}
exit $r
