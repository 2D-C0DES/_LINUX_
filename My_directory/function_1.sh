#!/bin/bash

# Defining a function called 'sum'
sum() {
    echo "Enter how many numbers you want to add: "
    read n
    SUM=0
    echo "Enter your numbers one by one:"

    while [ $n -gt 0 ]
    do
        read i
        SUM=$((SUM + i))   # add input to SUM
        n=$((n - 1))       # decrease counter
    done

    echo "The total is $SUM"
}

# Calling the function
sum
