#!/bin/bash
if [ "$#" -ne 2 ] || [ -z "$1" ] || [ -z "$2" ]; then
    echo "Kasutus: $0 vana_laiend uus_laiend" >&2
    exit 1
fi
vana=${1#.}
uus=${2#.}
for fail in ./*."$vana"; do
    [ -f "$fail" ] || continue
    siht=${fail%.*}.$uus
    if [ -e "$siht" ]; then
        echo "Jatan vahele: $siht on juba olemas" >&2
    else
        mv -- "$fail" "$siht"
    fi
done
