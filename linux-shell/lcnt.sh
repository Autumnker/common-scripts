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

# Recursive search for code files
file_list=()
mapfile -t file_list < <(find "${ROOT_DIR}" -type f -name "*.$2")

# Traverse the files and count the number of lines
code_lines=0
for file in "${file_list[@]}"; do
    lines=$(awk '
        BEGIN { in_comment = 0 }
        {
            # If one is currently within a block comment
            if (in_comment) {
                if (match($0, /\*\//)) {
                    # This line has an annotation termination character. 
                    # Remove the annotation termination character and the preceding part.
                    sub(/.*\*\//, "")
                    in_comment = 0
                    # If there is only blank space left after removal, then skip that line.
                    if ($0 ~ /^[[:space:]]*$/) next
                } else {
                    # Still within the comment, skip the entire line
                    next
                }
            }

            # Start of block comment (possibly ending within this line)
            if (match($0, /\/\*/)) {
                if (match($0, /\/\*.*\*\//)) {
                    # The annotations start and end within the line and should be removed completely.
                    gsub(/\/\*.*\*\//, "")
                    if ($0 ~ /^[[:space:]]*$/) next
                } else {
                    # Comment spans multiple lines. Remove the part from /* to the end of the line.
                    sub(/\/\*.*$/, "")
                    in_comment = 1
                    if ($0 ~ /^[[:space:]]*$/) next
                }
            }

            # Handle pure single-line comment lines (with optional space at the beginning followed by //)
            if ($0 ~ /^[[:space:]]*\/\//) {
                next
            }

            # After the above filtering, if the row is not empty, then count it.
            if ($0 !~ /^[[:space:]]*$/) {
                count++
            }
        }
        END { print count }
    ' "$file")

    echo "$file : $lines"
    (( code_lines += lines ))
done

echo "===================================="
echo "total effective code lines : $code_lines"

