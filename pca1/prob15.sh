#!/bin/bash

file="library.txt"

# If file doesn't exist, create it with some sample data
if [ ! -f "$file" ]; then
    echo "ID,BookName,Author,Status" > "$file"
    echo "1,Unix Shell Scripting,Sumit,Available" >> "$file"
    echo "2,Data Structures,Rahul,Issued" >> "$file"
fi

while true
do
    echo "===== Library Management Menu ====="
    echo "1. Add a new book"
    echo "2. View all books"
    echo "3. Search a book (by ID or Name)"
    echo "4. Issue a book"
    echo "5. Return a book"
    echo "6. Exit"
    read -p "Enter your choice: " choice

    case $choice in
        1)  # Add book
            read -p "Enter Book ID: " id
            read -p "Enter Book Name: " name
            read -p "Enter Author Name: " author
            echo "$id,$name,$author,Available" >> "$file"
            echo "Book added successfully!"
            ;;

        2)  # View all books
            echo "=== All Books ==="
            cat "$file"
            ;;

        3)  # Search book
            read -p "Enter Book ID or Name to search: " search
            grep -i "$search" "$file"
            ;;

        4)  # Issue book
            read -p "Enter Book ID to issue: " bid
            if grep -q "^$bid," "$file"; then
                sed -i "/^$bid,/s/Available/Issued/" "$file"
                echo "Book issued successfully!"
            else
                echo "Book ID not found!"
            fi
            ;;

        5)  # Return book
            read -p "Enter Book ID to return: " bid
            if grep -q "^$bid," "$file"; then
                sed -i "/^$bid,/s/Issued/Available/" "$file"
                echo "Book returned successfully!"
            else
                echo "Book ID not found!"
            fi
            ;;

        6)  # Exit
            echo "Exiting Library Management System..."
            break
            ;;

        *)  # Invalid choice
            echo "Invalid choice, please try again."
            ;;
    esac
done

