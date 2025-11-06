#!/bin/bash

read -p "Enter your age:" age
read -p "Enter your country:" country

if [[ $country=="India" ]] && [[ $age -ge 18 ]]
then 
echo "You can vote"
else
echo "You can't vote"
fi
