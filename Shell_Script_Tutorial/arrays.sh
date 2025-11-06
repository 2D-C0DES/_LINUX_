#!/bin/bash

#Arrays

array_1=( 1 2 "Surprise" 3.645 good )

#this is for accessing a particular value in arrary
echo "the value in the second index is ${array_1[2]}"

#this is for accessing al the values in the array
echo "All the values in the array are ${array_1[*]}"

#this is for accessing a particuar range of value in the array
echo "the values of secomd to third indices in the array are ${array_1[*]:2:2} "

#this is for updating the array
array_1+=( "Aditya" "Anushmita" 52527 )

echo "all the values in the array after updation ${array_1[*]} "


#this is to get the length of the array
echo "the length of the array is ${#array_1[*]}"
