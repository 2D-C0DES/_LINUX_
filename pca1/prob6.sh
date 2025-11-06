#!/bin/bash

file="todo.txt"

# Create file if it doesn't exist
touch "$file"

while true; do
    echo ""
    echo "===== TO-DO MENU ====="
    echo "1. Add a task"
    echo "2. View all tasks"
    echo "3. Delete a task"
    echo "4. Exit"
    read -p "Enter your choice [1-4]: " choice

    case $choice in
        1)
            read -p "Enter task to add: " task
            echo "$task" >> "$file"
            echo "Task added."
            ;;
        2)
            echo "----- All Tasks -----"
            if [[ -s "$file" ]]; then
                nl -w2 -s'. ' "$file"   # numbered list
            else
                echo "No tasks found."
            fi
            ;;
        3)
            echo "----- Delete Task -----"
            nl -w2 -s'. ' "$file"
            read -p "Enter task number to delete: " num
            if [[ $num =~ ^[0-9]+$ ]]; then
                sed -i "${num}d" "$file"
                echo "Task deleted."
            else
                echo "Invalid number."
            fi
            ;;
        4)
            echo "Exiting..."
            break
            ;;
        *)
            echo "Invalid choice. Try again."
            ;;
    esac
done

