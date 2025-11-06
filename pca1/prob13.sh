#!/bin/bash

read -p "Enter number of students: " n
declare -a marks

# Input marks into array
for ((i=0; i<n; i++))
do
    read -p "Enter mark of student $((i+1)): " marks[i]
done

# Initialize values
highest=${marks[0]}
lowest=${marks[0]}
sum=0

# Calculate highest, lowest, and sum
for mark in "${marks[@]}"
do
    # Use bc for float comparison
    if (( $(echo "$mark > $highest" | bc -l) )); then
        highest=$mark
    fi
    if (( $(echo "$mark < $lowest" | bc -l) )); then
        lowest=$mark
    fi
    sum=$(echo "$sum + $mark" | bc -l)
done

# Calculate average with bc
average=$(echo "scale=2; $sum / $n" | bc -l)

# Display results
echo "Highest mark: $highest"
echo "Lowest mark: $lowest"
echo "Average mark: $average"

