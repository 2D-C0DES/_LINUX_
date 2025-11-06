#!/bin/bash

# Generate random number between 1 and 50
target=$(( RANDOM % 50 + 1 ))

while true
do
    read -p "Guess a number between 1 and 50: " guess
    
    if [ $guess -eq $target ]; then
        echo " Correct! The number was $target"
        break
    elif [ $guess -gt $target ]; then
        echo "Too High!"
    else
        echo "Too Low!"
    fi
done
