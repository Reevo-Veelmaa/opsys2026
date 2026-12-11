#!/bin/sh
# Lubatud on ainult praeguse kausta otsene alamkaust.
sihtkaust=${1-}
case "$sihtkaust" in
    ''|.|..|*/*) echo 'Anna alamkausta nimi!' >&2; exit 1 ;;
esac
[ ! -L "./$sihtkaust" ] || exit 1
mkdir -p "./$sihtkaust" || exit 1
# Tyhjendame ka peidetud kirjed, kuid mitte kausta ennast.
find "./$sihtkaust" -mindepth 1 -maxdepth 1 -exec rm -rf -- {} + || exit 1
for fail in ./*.txt; do
    [ -f "$fail" ] || continue
    cp -- "$fail" "./$sihtkaust/" || exit 1
done
