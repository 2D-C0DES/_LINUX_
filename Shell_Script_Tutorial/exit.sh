#!/bin/bash


if [[ $# -eq 0 ]]
then 
echo "no arguments found "
exit

else
echo "The first argument is $1"
echo "The second argument is $2"
echo "all the arguments are - $@"
echo "number of arguments  is - $#"
for filename in $@
do 
echo "printing the whole file"
cat $filename
echo "  "
done

fi
