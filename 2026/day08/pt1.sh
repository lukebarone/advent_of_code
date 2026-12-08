#!/usr/bin/env bash

#INPUT="./example.txt" # Should be "dceacbed"
INPUT="./input.txt"

declare -A settings
shopt -s extglob
while IFS= read -ra input; do
    if [[ "${input%%:*}" == "Seed" ]]; then
        setting="seed"
    elif [[ "${input%%:*}" == "Password start" ]]; then
        setting="pwd_start"
    else
        setting="pwd_len"
    fi
    tmp_setting="${input##*:}"
    settings[$setting]="${tmp_setting##+([[:space:]])}"
done < $INPUT

# Get minimum length
settings[total_len]=$(( settings[pwd_start] + settings[pwd_len] ))
declare -p settings
declare answer reversed

reverse() {
    local -r input_text="${1}"
    local -r counts="${2}"
    local reversed
    if (( ${#input_text} < counts )); then
        echo "Error - count is higher than input"
        return 1
    fi

    for (( i=counts-1; i>=0; i-- )); do
        reversed+="${input_text:$i:1}"
    done
    echo "${reversed}"
}
answer="${settings[seed]}"

for (( i=1; i < settings[total_len]; i++ )); do
    echo "  DEBUG: i=${i}"
    answer+=$(reverse "${answer:i-1:i}" $i)
    echo "${answer}"
    if (( ${#answer} > settings[total_len]+1 )); then
        break
    fi
done
echo "${answer:${settings[pwd_start]}-1:${settings[pwd_len]}}"
