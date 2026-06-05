#!/bin/bash

to_bin() {
    n=$1
    bin=""
    for p in 128 64 32 16 8 4 2 1
    do
        if [ $n -ge $p ]
        then
            bin="$bin"1
            n=$((n - p))
        else
            bin="$bin"0
        fi
    done
    echo $bin
}

ip=$1
IFS='.' read a b c d <<< "$ip"

echo "$(to_bin $a).$(to_bin $b).$(to_bin $c).$(to_bin $d)"
