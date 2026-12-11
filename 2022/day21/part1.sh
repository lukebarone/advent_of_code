#!/usr/bin/env bash

#INPUT="./example.txt" #Should be 152
INPUT="./input.txt"

declare -A monkeys=()
answer=0 #Answer is the root monkey element
re='^[0-9]+$'

while IFS=':' read -r monkey answer; do
    monkeys[$monkey]="${answer:1}" # Assign the monkey and answer (ignoring leading space during read)
done < $INPUT

solve-monkey() {
    local monkey=$1
    if [[ "${monkeys[$monkey]}" =~ $re ]]; then
        printf "Monkey %s is a number - %d\n" "$monkey" "${monkeys[$monkey]}"
        return 0
    fi
    printf "Monkey %s is not a number - <%s>\n" "$monkey" "${monkeys[$monkey]}"
    IFS=' ' read -r a tool b <<< "${monkeys[$monkey]}"
    tool="${tool#"${tool%%[![:space:]]*}"}"
    tool="${tool%"${tool##[![:space:]]*}"}"
    if [[ "${monkeys[$a]}" =~ $re && "${monkeys[$b]}" =~ $re ]]; then
        left="${monkeys[$a]}"
        right="${monkeys[$b]}"
        case "$tool" in
            -)
                echo "Minus"
                monkeys[$monkey]=$((left - right))
                return 0 ;;
            +)
                echo "Plus"
                monkeys[$monkey]=$((left + right))
                return 0 ;;
            /)
                echo "Divide"
                monkeys[$monkey]=$((left / right))
                return 0 ;;
            '*')
                echo "Multiply"
                monkeys[$monkey]=$((left * right))
                return 0 ;;
        esac
    fi
}

until [[ "${monkeys[root]}" =~ $re ]]; do
    for monkey in "${!monkeys[@]}"; do
        solve-monkey "$monkey"
    done
done

echo "Answer: ${monkeys[root]}"
