echo "a for date"
echo "b for cal"
echo "c for current directory"

read -p "Enter your choice:" Choice

case $Choice in
a)date;;
b)ncal;;
c)pwd;;
*) echo "Your choice is invalid"

esac
