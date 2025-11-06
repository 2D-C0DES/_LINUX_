
n=10

eval "for num in {1..$n}
do
        echo \$num
        sleep 1
done"


n=10


for num in $(seq 1 2 $n)
do
          echo "$num"
          sleep 1
done
