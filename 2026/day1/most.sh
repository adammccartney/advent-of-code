#!/usr/bin/env bash

input=${1}
data="$(dirname ${BASH_SOURCE[@]})/data/${input}"

declare -a arr

function collect_data() {
    while read -r i; do
        ((arr[$i]++))
    done <${data}
}

function print_data() {
    while read -r i; do
        echo $i ${arr[$i]}
    done <${data}
}


collect_data
print_data | \
    sort -r -k2 | \
    uniq | \
    head -3 | \
    awk 'BEGIN {product = 1 } { product*=$1 } END { print product }'
