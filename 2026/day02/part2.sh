#!/usr/bin/env bash

#INPUT_FILE='./example.txt'
INPUT_FILE='./input.txt'

steps_travelled=0
inputs=$(<$INPUT_FILE)
#inputs='vrvbvg'               # should be 33
#inputs='groovyyoyo'           # should be 55
#inputs='roygbvroygbvroygbv'   # should be 103
instructions_rev=(r v b g y o)   # Pattern of colours reversed (well, 5 more than the last...)

new_path=() # Fill with the letters in order going backwards
declare -A counts

for ((i = 0; i < 6; i++)); do
    char="${instructions_rev[i]}"
    only_char="${inputs[*]//[^$char]/}"
    for ((j = 1; j <= "${#only_char}"; j++)); do
        new_path+=("$char")
    done
    counts[$char]="${#only_char}"
done

echo "${new_path[@]}"
declare -p counts
# inputs should be dead now, replaced with new_path

# Do them in order
for char in "${instructions_rev[@]}"; do
    for ((i=0; i < counts[$char]; i++)); do
        steps_travelled=$((steps_travelled + 6))
        echo "${steps_travelled} steps for ${char}"
    done
    ((steps_travelled--))
done
((steps_travelled++))
echo "Answer: ${steps_travelled}"
