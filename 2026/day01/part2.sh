#!/usr/bin/env bash

# Switch which file we're after
INPUT_FILE='./input.txt'
#INPUT_FILE='./example.txt'

declare -A boxes

while read -r box; do
    (( boxes[$box]++ ))
done < $INPUT_FILE


mapfile lines < <(for key in "${!boxes[@]}"; do
    printf "%s\t%s\n" "${key}" "${boxes[$key]}"
done | LC_ALL=C sort -t $'\t' -k2,2n | head -n 3)

total=1
while read -r line; do
    num=$(awk '{print $1}' <<< "$line")
    # Check if a number was put in; ignores the blank space
    if [[ -n "${num}" ]]; then
        total=$(( total * num ))
    fi
done <<< "${lines[@]}"
echo "Answer: ${total}"
