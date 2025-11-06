#!/bin/bash

# Take numbers as input
echo "Enter numbers separated by space:"
read -a numbers    # store input into an array

# Empty old files (if exist)
> even.txt
> odd.txt

# Loop through numbers
for num in "${numbers[@]}"; do
    if (( num % 2 == 0 )); then
        echo "$num" >> even.txt
    else
        echo "$num" >> odd.txt
    fi
done

echo "Even numbers stored in even.txt"
echo "Odd numbers stored in odd.txt"
