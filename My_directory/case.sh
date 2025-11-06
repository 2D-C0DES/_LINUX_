echo "Enter your choice:"
read var

case $var in 
	"car" )
		echo "You have choosen $var"
		echo "Hello";;
	"van" )
		echo "You have choosen var ";;
	"bicycle" )
		echo " You have choose $var";;

	    * )
	        echo " Unknown choice";;
esac
