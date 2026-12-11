#!/bin/bash
if [ "$#" -ne 1 ]; then
    echo "Kasutus: $0 protsessi_nimi" >&2
    exit 1
fi
ps -A -o pid=,comm= | while read -r pid nimi; do
    if [ "$nimi" = "$1" ]; then
        printf '%s %s\n' "$pid" "$nimi"
    fi
done
