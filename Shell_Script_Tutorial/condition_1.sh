
#!/bin/bash
read -p "Enter your marks:" marks

if [[ $marks -ge 60 ]]
then
      echo "You are passed and got grade B"
elif [[ $marks -ge 40 ]]
then 
     echo "You are passed and got grade A"
else
      echo "You are fail"
fi
