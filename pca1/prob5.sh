#!/bin/bash

# Take filename from user
read -p "Enter the filename: " filename

# Check file existence
if [[ ! -f "$filename" ]]; then
    echo "File not found!"
    exit 1
fi

# Print lines that occur only once
sort "$filename" | uniq -u

