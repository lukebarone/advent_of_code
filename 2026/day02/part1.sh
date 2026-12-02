#!/usr/bin/env bash

#INPUT_FILE='./example.txt'
INPUT_FILE='./input.txt'

steps_travelled=0
inputs=$(<$INPUT_FILE)
#inputs='roygbv'
instructions_order='roygbv' # Pattern of colours
instruction_pointer=0 # Points to which colour we're checking in the pattern
current_instruction=${instructions_order[instruction_pointer]}
current_steps=0

for (( input_pointer=0; input_pointer < "${#inputs}"; input_pointer++)); do
    current_point="${inputs:input_pointer:1}"
    # Check if it matches - otherwise, increment and try again
    while true; do
        current_instruction=${instructions_order:instruction_pointer:1}
        printf "DEBUG: cur_inst=%s\tcur_pnt=%s\tsteps=%s\n" "${current_instruction}" "${current_point}" "${current_steps}"
        if [[ "${current_instruction}" == "" ]]; then ((current_steps--)); fi
        if [[ "${current_instruction}" == "${current_point}" ]]; then
            steps_travelled=$(( steps_travelled + current_steps ))
            current_steps=1
            ((instruction_pointer++))
            continue 2
        else
            ((current_steps++))
            ((instruction_pointer++))
            if [[ $instruction_pointer -ge 6 ]]; then
                instruction_pointer=0
            fi
        fi
    done
done

echo "Answer: ${steps_travelled}"