#!/bin/bash
aste() {
    local alus=$1 astendaja=$2 tulemus=1
    while [ "$astendaja" -gt 0 ]; do
        tulemus=$((tulemus * alus))
        astendaja=$((astendaja - 1))
    done
    echo "$tulemus"
}
echo "9^5 = $(aste 9 5)"
