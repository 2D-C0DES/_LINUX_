#!/bin/bash


free_space=$( free -mt | grep "Total" | awk '{print $4}')
threshold=5000

if [[ $free_space -lt $threshold ]]
then
echo "ram is running low, remaining sapce - $frre_space"

else
echo "ram is sufficient, remaining space - $free_space"
fi
