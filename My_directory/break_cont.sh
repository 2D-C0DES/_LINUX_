#!/bin/bash
echo "Break and Continue example"
sleep 1

cnt2=0
echo "Break example"
while [ $cnt2 -le 10 ]
do
  ((cnt2++))   # increment
  if [ $cnt2 -eq 6 ]; then
    break
  fi
  echo $cnt2
  sleep 1
done
echo "out of the While Loop"
sleep 1

cnt3=0
echo "Continue example"
sleep 1
while [ $cnt3 -le 10 ]
do
  ((cnt3++))   # increment
  if [ $cnt3 -eq 6 ]; then
    continue
  fi
  echo $cnt3
  sleep 1
done
echo "out of the last While Loop"
sleep 1


