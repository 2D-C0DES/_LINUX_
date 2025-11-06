#!/bin/bash


num=35

for i in {1..100}
do
if [[ $num -eq $i ]]
then
echo "$num is found!!!!!!"
break
fi

echo "number is $i"
sleep 2s
done

