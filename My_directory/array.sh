#!/bin/bash

# Define an array
f=('Apple' 'Grape' 'Mango')
f[6]='Jackfruit'

echo "Printing the array elements:"
echo "${f[@]}"

echo "Printing the first element:"
echo "${f[0]}"

echo "Printing the element at index 1:"
echo "${f[1]}"

echo "Printing the total number of elements:"
echo "${#f[@]}"

echo
echo "Creating an array dynamically"
sleep 2

N=()
i=0

echo "How many numbers do you want to insert?"
read n

while [ $i -lt $n ]
do
  echo "Enter the $((i + 1))th element:"
  read p
  N[$i]=$p
  i=$((i + 1))
done

echo "Here are your inserted elements:"
k=0
for j in "${N[@]}"
do
  echo "N[$k] = $j"
  k=$((k + 1))
done

echo
echo "And your array looks like: ${N[@]}"
echo "Total number of elements = ${#N[@]}"
