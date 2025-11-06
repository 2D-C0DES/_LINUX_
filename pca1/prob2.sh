#!/bin/bash

# Take filename from user
read -p "Enter the filename: " filename

# Check if file exists in current directory
if [[ -f "$filename" ]]; then
    # Print current permissions
    echo "Current permissions: $(ls -l "$filename" | awk '{print $1}')"

    # Make the file executable
    chmod +x "$filename"
    echo "File '$filename' is now executable."
else
    echo "File '$filename' not found in current directory."
fi
