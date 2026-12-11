#!/usr/bin/env bash
# Required input: year and day, both as ints

print_usage() {
    printf "Usage:\n\t%s -y <year: int> -d <day: int>\n" "$0"
}

while getopts "y:d:h" opt; do
    case $opt in
        y)
            case $OPTARG in
                ''|*[!0-9]*|0)
                    echo "Error: Year must be a positive number"
                    print_usage
                    exit 1
                    ;;
                *) # Must be a number then
                    year="${OPTARG}"
                    echo "Year=${year}"
                    ;;
            esac
            ;;
        d)
            case $OPTARG in
                ''|*[!0-9]*|0)
                    echo "Error: Day must be a positive number"
                    print_usage
                    exit 1
                    ;;
                *) 
                    printf -v day "%02d" "${OPTARG}"
                    echo "Day=${day}"
                    ;;
            esac
            ;;
        h) print_usage; exit 1 ;;
        *) print_usage; exit 1 ;;
    esac
done
shift $((OPTIND - 1))

if [[ -z $year || -z $day ]]; then
    echo "Day or year missing; aborting"
    exit 1
fi

# Check we're in the right directory
SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd)
IFS='/' read -ra directories <<< "${SCRIPT_DIR}"
if [[ "${directories[-1]}" != "advent_of_code" ]]; then
    echo "Not in the right directory - got ${directories[-1]}"
fi
if [[ ! -d "${SCRIPT_DIR}/.git" ]]; then
    echo "No .git folder detected"
fi

PATH_TO_MAKE="${SCRIPT_DIR}/${year}/day${day}"
mkdir -p "${PATH_TO_MAKE}"
touch "${PATH_TO_MAKE}/example.txt"
touch "${PATH_TO_MAKE}/input.txt"

printf "#!/usr/bin/env bash\n\nINPUT=\"./example.txt\"\n#INPUT=\"./input.txt\"\n" > "${PATH_TO_MAKE}/part1.sh"
printf "#!/usr/bin/env bash\n\nINPUT=\"./example.txt\"\n#INPUT=\"./input.txt\"\n" > "${PATH_TO_MAKE}/part2.sh"
chmod +x "${PATH_TO_MAKE}/part1.sh"
chmod +x "${PATH_TO_MAKE}/part2.sh"
echo "Execute 'cd \"${PATH_TO_MAKE}\"' to get started"
