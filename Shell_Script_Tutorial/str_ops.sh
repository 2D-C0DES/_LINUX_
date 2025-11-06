
#!/bin/bash

my_number=33346272727

str1="Hello,dear how are you?"
length=${#my_number}

echo "The length of the number is $length"

echo "upper case is ----${str1^^}"
echo "lower case is ----${str1,,}"

#this is to replace items in a string

newvar=${str1/how/,How}

echo "new string is $newvar"

#this is to slice or remove some part of the string

echo "so the new string after slicing is ${str1:6:4}"
