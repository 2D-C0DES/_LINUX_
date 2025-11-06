#!/bin/bash

while IFS="," read id name age
do
echo "id is $id"
echo "name is $name"
echo "age is $age"
echo " "
done<test.csv
