#!/bin/bash

#getting values from afile named name.txt

FILE=/home/d2codes/Shell_Script_Tutorial/name.txt

for name in $(cat $FILE)
do 
echo "the name is $name"
done
