#!/bin/bash

script_name="$0"
script_name="${script_name%.*}"
script_name="${script_name##*/}"

# Parameter verification
if [[ $# != 2 || ("$2" != 'c' && "$2" != 'cpp' && "$2" != 'h' && "$2" != 'hpp') ]]; then
    echo "usage: ${script_name} <DIR> <EXTENSION>"
    echo "EXTENSION: c | cpp | h | hpp"
    exit 1
fi

ROOT_DIR="$(pwd)/${1}"

# Define the search rules
#FILE_EXTEN_C=(-type f \( -name "*.c" -o -name "*.h" \))
#FILE_EXTEN_CPP=(-type f \( -name "*.cpp" -o -name "*.h" -o -name "*.hpp" \))

# Recursive search for code files
file_list=()
#if [[ "$2" == 'c' ]]; then
#    mapfile -t file_list < <(find "${ROOT_DIR}" "${FILE_EXTEN_C[@]}")
#elif [[ "$2" == 'cpp' ]]; then
#    mapfile -t file_list < <(find "${ROOT_DIR}" "${FILE_EXTEN_CPP[@]}")
#fi

mapfile -t file_list < <(find "${ROOT_DIR}" -type f -name "*.$2")

# Traverse the files and count the number of lines
code_lines=0

for file in "${file_list[@]}"; do
    # Skip over blank lines and comment lines
    lines=$(grep -v '^$' "$file" | grep -v '^[[:space:]]*//' | wc -l)
    (( code_lines += lines ))
    echo "$file : $lines"
done

echo "===================================="
echo "total effective code lines : $code_lines"

