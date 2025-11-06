#!/bin/bash

# Show present location
echo "Current location: $(pwd)"

# Create folder with my name
folder_name="Debanjan"
mkdir -p "$folder_name"
cd "$folder_name" || exit

# Take filename from user
read -p "Enter the filename: " filename
touch "$filename"

# Take user input into file (Ctrl+D to finish)
echo "Write content below:"
cat > "$filename"

# Word count
echo " "
word_count=$(wc -w < "$filename")
echo "Word count: $word_count"

# File type
file "$filename"


