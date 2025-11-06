#!/bin/bash

file="contacts.txt"

while true
do
    echo "====== Phonebook Menu ======"
    echo "1. Add Contact"
    echo "2. Search Contact"
    echo "3. Delete Contact"
    echo "4. View All Contacts"
    echo "5. Exit"
    read -p "Enter your choice: " choice

    case $choice in
        1)
            read -p "Enter Name: " name
            read -p "Enter Phone Number: " phone
            echo "$name | $phone" >> $file
            echo "Contact added successfully!"
            ;;
        2)
            read -p "Enter name to search: " search_name
            grep -i "$search_name" $file
            ;;
        3)
            read -p "Enter name to delete: " del_name
            grep -iv "$del_name" $file > temp.txt && mv temp.txt $file
            echo "Contact deleted (if existed)."
            ;;
        4)
            if [ -s $file ]; then
                echo "===== All Contacts ====="
                cat $file
            else
                echo "No contacts found."
            fi
            ;;
        5)
            echo "Exiting Phonebook..."
            break
            ;;
        *)
            echo "Invalid choice, please try again."
            ;;
    esac
done

