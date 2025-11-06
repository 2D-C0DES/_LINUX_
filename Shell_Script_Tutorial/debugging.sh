#!/bin/bash


set -x

echo "a addition"
echo "s for subraction"
echo "m for multiplication"
echo "d for division"

read -p "Enter your choice:" choice
read -p "Enter the first number:" num1
read -p "Enter the second number:" num2

add(){
let num1=$1
let num2=$2

let sum=num1+num2

echo "sum of $num1 and $num2 is $sum"
}

sub(){
let num1=$1
let num2=$2

let sub=num1-num2

echo "diffrence of $num1 and $num2 is $sub"
}
mul(){
let num1=$1
let num2=$2

let prod=num1*num2

echo "product of $num1 and $num2 is $prod"
}
div(){
let num1=$1
let num2=$2

let result=num1/num2

echo "sum of $num1 and $num2 is $resuult"
}

case $choice in

a)add $num1 $num2;;
s)sub $num1 $num2;;
m)mul $num1 $num2;;
d)div $num1 $num2;;
*)echo "Invalid choice";;
esac 
