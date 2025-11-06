#!/bin/bash

balance=0   # initial balance

while true
do
    echo ""
    echo "===== ATM MENU ====="
    echo "1. Check Balance"
    echo "2. Deposit Money"
    echo "3. Withdraw Money"
    echo "4. Exit"
    read -p "Enter your choice: " choice

    case $choice in
        1)
            echo "Balance: ₹$balance"
            ;;
        2)
            echo -n "Enter deposit amount: "
            read deposit
            balance=$((balance + deposit))
            echo "Deposited. New Balance: ₹$balance"
            ;;
        3)
            echo -n "Enter withdraw amount: "
            read withdraw
            if [ $withdraw -le $balance ]
            then
                balance=$((balance - withdraw))
                echo "Withdrawn. New Balance: ₹$balance"
            else
                echo "Not enough balance!"
            fi
            ;;
        4)
            echo "Exiting..."
            break
            ;;
        *)
            echo "Invalid choice"
            ;;
    esac
done

