#!/bin/bash
cd "$(dirname "$0")" || exit 1
r=0

out=$(./projekto-patikra.sh projektas README.md config.txt)
[ $? -eq 0 ] || { echo '1 test failed (status)'; r=1; }
[ "$out" = "Projektas paruostas" ] || { echo '1 test failed (isvestis)'; r=1; }

out=$(./projekto-patikra.sh projektas README.md)
[ $? -eq 1 ] || { echo '2 testas failed (status)'; r=1; }
[ "$out" = "Naudojimas: ./projekto-patikra.sh <aplankas> <failas1> <failas2>" ] || { echo '2 testas nepavyko (isvestis)'; r=1; }

out=$(./projekto-patikra.sh nera-esamas-failas README.md config.txt)
[ $? -eq 1 ] || { echo '3 testas failed'; r=1; }
[ "$out" = "Truksta projekto apln arba filu" ] || { echo '3 testas failed (isvestis)'; r=1; }

out=$(./projekto-patikra.sh projektas README.md nera-esamas-failas)
[ $? -eq 1 ] || { echo '4 testas failed'; r=1; }

./projekto-patikra.sh projektas config.txt papildomas.txt >/dev/null
[ $? -eq 0 ] || { echo '5 testas failed'; r=1; }

exit $r
