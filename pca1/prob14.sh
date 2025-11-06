#!/bin/bash

file="students.txt"

# If file doesn't exist, create it with header
if [ ! -f "$file" ]; then
    echo "Roll,Name,Subject1,Subject2,Subject3" > "$file"
fi

while true
do
    echo "===== Student Record Menu ====="
    echo "1. Add a new student"
    echo "2. Display all students"
    echo "3. Search by roll number"
    echo "4. Calculate total, average & grade for each student"
    echo "5. Exit"
    read -p "Enter your choice: " choice

    case $choice in
        1)  # Add student
            read -p "Enter Roll Number: " roll
            read -p "Enter Name: " name
            read -p "Enter Subject1 marks: " s1
            read -p "Enter Subject2 marks: " s2
            read -p "Enter Subject3 marks: " s3
            echo "$roll,$name,$s1,$s2,$s3" >> "$file"
            echo "Student added successfully!"
            ;;

        2)  # Display all students
            echo "=== All Students ==="
            cat "$file"
            ;;

        3)  # Search by roll
            read -p "Enter Roll Number to search: " roll
            grep "^$roll," "$file"
            ;;

        4)  # Calculate results
            echo "=== Results ==="
            tail -n +2 "$file" | while IFS="," read -r roll name s1 s2 s3
            do
                total=$(echo "$s1 + $s2 + $s3" | bc -l)
                avg=$(echo "scale=2; $total / 3" | bc -l)

                # Grade calculation (based on avg, float-safe)
                if (( $(echo "$avg >= 90" | bc -l) )); then
                    grade="A"
                elif (( $(echo "$avg >= 75" | bc -l) )); then
                    grade="B"
                elif (( $(echo "$avg >= 60" | bc -l) )); then
                    grade="C"
                else
                    grade="D"
                fi

                echo "Roll: $roll, Name: $name, Total: $total, Average: $avg, Grade: $grade"
            done
            ;;

        5)  # Exit
            echo "Exiting Student Record System..."
            break
            ;;

        *)  # Invalid choice
            echo "Invalid choice, please try again."
            ;;
    esac
done

