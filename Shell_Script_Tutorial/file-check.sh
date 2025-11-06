#!/bin/bash


filepath=/home/d2codes/Shell_Script_Tutorial/test.csv

if [[ -f $filepath ]]
then 
echo "file exists"
else 
echo "file not exist"
fi

