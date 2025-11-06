#!/bin/bash

declare -A myarray=( [name]="Debanjan Das" [age]=23 [city]="Kolkata" )

echo "Name of mine is ${myarray[name]}"
echo "age of mine is ${myarray[age]}"
echo "city of mine is ${myarray[city]}"
