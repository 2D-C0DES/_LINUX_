#!/bin/bash


Mynote() {

echo "-------------------------"
echo "Welcome"
echo "-------------------------"
}

Mynote
Mynote
Mynote

intro() {

echo "Your name is $1 and age is $2"

}

read -p "Enter your name:" name
read -p "Enter your age:" age

intro $name $age
