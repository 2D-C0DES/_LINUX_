#!/bin/bash

# Ask user for directory
read -p "Enter the directory path: " dir

# Check if directory exists
if [[ ! -d "$dir" ]]; then
    echo "Directory not found!"
    exit 1
fi

# Go to directory
cd "$dir" || exit

# Loop through files
for file in *; do
    # Skip if not a regular file
    [[ -f "$file" ]] || continue

    # Extract extension (everything after last dot)
    ext="${file##*.}"

    # Define folder name based on extension
    case "$ext" in
        txt)  folder="Text_Files" ;;
        jpg|jpeg|png) folder="Images" ;;
        pdf)  folder="PDFs" ;;
        sh)   folder="Scripts" ;;
        *)    folder="Others" ;;
    esac

    # Create folder if not exists
    mkdir -p "$folder"

    # Move file
    mv "$file" "$folder/"
done

echo "Files organized successfully inside $dir"

