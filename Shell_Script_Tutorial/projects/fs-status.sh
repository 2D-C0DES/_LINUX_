!#/bin/bash


# monitoring the free filesystem space disk

used=$( df -H | egrep -v "tmpfs|Filesystems|none" | grep "drivers" | awk '{print $5}' |tr -d %)

threshold=40
if [[ $used -lt $threshold ]]
then 
echo "disk space is running low,remaining space - $used"
else 
echo "disk space is sufficient,remaining space -$used"
fi


