#!/bin/bash

THRESHOLD=80

df -h | awk '{print $5}' | sed 's/%//g' | while read usage
do

if [ "$usage" -gt "$THRESHOLD" ]
then
echo "Disk Alert: $usage%"
fi

done
