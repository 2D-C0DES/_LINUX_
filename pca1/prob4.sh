#!/bin/bash

# Take number of seconds from user
read -p "Enter time in seconds: " sec

# Countdown loop
while [ $sec -gt 0 ]; do
    # Blink effect: hide and show number
    echo -ne "\r   "   # clear previous
    sleep 0.5
    echo -ne "\r$sec"  # show number
    sleep 0.5

    ((sec--)) # decrement
done

# Final message
echo -e "\rTime's up!"

