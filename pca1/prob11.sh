#!/bin/bash

#Create the questions file dynamically
cat > questions.txt <<EOF
What is the capital of India?|A. Mumbai|B. Delhi|C. Kolkata|D. Chennai|B
Which planet is known as the Red Planet?|A. Venus|B. Saturn|C. Mars|D. Jupiter|C
Who is known as the Father of Computer?|A. Charles Babbage|B. Alan Turing|C. Bill Gates|D. Dennis Ritchie|A
Which is the largest ocean in the world?|A. Indian Ocean|B. Atlantic Ocean|C. Arctic Ocean|D. Pacific Ocean|D
Which language is used for web development?|A. HTML|B. SQL|C. Python|D. COBOL|A
EOF

#Initialize score and total
score=0
total=0

echo "===== Welcome to the Quiz ====="

#Read and ask questions
while IFS="|" read -r question opt1 opt2 opt3 opt4 correct
do
    ((total++))
    echo
    echo "$total. $question"
    echo "$opt1"
    echo "$opt2"
    echo "$opt3"
    echo "$opt4"

    read -p "Your answer (A/B/C/D): " ans </dev/tty

    if [[ "$ans" == "$correct" || "$ans" == "${correct,,}" ]]; then
        echo "Correct!"
        ((score++))
    else
        echo "Wrong! Correct answer was: $correct"
    fi
done < questions.txt

#Show result
echo
echo "===== Quiz Finished ====="
echo "Your final score: $score / $total"

