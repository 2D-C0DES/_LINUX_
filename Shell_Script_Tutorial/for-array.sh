#!/bin/bash

array1=( 1 2 3 idcjki cvhbd )

length=${#array1[*]}

for (( i=0;i<length;i++ ))
do
echo "this is $i th inex of the array,${array1[$i]}"
done
