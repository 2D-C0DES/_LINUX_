#!/bin/bash

while true
do
    echo "------ Calculator Menu ------"
    echo "1. Addition"
    echo "2. Subtraction"
    echo "3. Multiplication"
    echo "4. Division"
    echo "5. Exit"
    read -p "Enter your choice [1-5]: " choice

    case $choice in
        1)
            read -p "Enter first number: " a
            read -p "Enter second number: " b
            result=$(echo "$a + $b" | bc)
            echo "Result: $result"
            ;;
        2)
            read -p "Enter first number: " a
            read -p "Enter second number: " b
            result=$(echo "$a - $b" | bc)
            echo "Result: $result"
            ;;
        3)
            read -p "Enter first number: " a
            read -p "Enter second number: " b
            result=$(echo "$a * $b" | bc)
            echo "Result: $result"
            ;;
        4)
            read -p "Enter first number: " a
            read -p "Enter second number: " b
            if [ "$(echo "$b == 0" | bc)" -eq 1 ]; then
                echo "Error: Division by zero not allowed"
            else
                result=$(echo "scale=2; $a / $b" | bc)
                echo "Result: $result"
            fi
            ;;
        5)
            echo "Exiting calculator..."
            break
            ;;
        *)
            echo "Invalid choice. Please try again."
            ;;
    esac
    echo
done

