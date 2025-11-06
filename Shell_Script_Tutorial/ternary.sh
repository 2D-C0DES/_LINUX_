#!/bin/bash

read -p "Enter your age:" age

[[ $age -ge 18 ]] && echo "You can have a license" || echo "You can't have a license"
