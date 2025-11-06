#!/bin/bash

read -p "Enter the site name:" site
ping -c 1  $site>redirect.log

if [[ $? -eq 0 ]]
then
echo "Succesfully connected"

else
echo "unable to connect"

fi



