#!/bin/bash

# Function to display usage instructions
usage() {
    echo ""
    echo "Usage: $(basename "$0") [file_path] OR [directory] [extension]"
    echo ""
    echo "Examples:"
    echo "   $(basename "$0") notes.txt"
    echo "   $(basename "$0") . .txt"
    echo ""
    exit 1
}

# Check if at least the first argument exists
if [[ -z "$1" ]]; then
    usage
fi

input_path="$1"
ext="$2"

# Verify the path actually exists on the system
if [[ ! -e "$input_path" ]]; then
    echo "Error: \"$input_path\" not found."
    exit 1
fi

# Check if the input is a directory
if [[ -d "$input_path" ]]; then
    # It is a directory: require the second argument
    if [[ -z "$ext" ]]; then
        echo "Error: A directory was provided, but no extension was specified."
        usage
    fi

    # Enable nullglob so the loop doesn't run if no files match
    # This prevents the loop from seeing "path/*.txt" as a literal string
    shopt -s nullglob

    for file in "$input_path"/*"$ext"; do
        echo "--- $file ---"
        hunspell -d en_US -l -t "$file"
    done

    # Disable nullglob to return to default shell behavior
    shopt -u nullglob
else
    # It is a single file: process it directly and ignore the second argument
    echo "--- $input_path ---"
    hunspell -d en_US -l -t "$input_path"
fi
