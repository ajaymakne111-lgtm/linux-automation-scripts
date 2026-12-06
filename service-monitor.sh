#!/bin/bash

SERVICES="sshd docker cron"

for svc in $SERVICES
do

systemctl is-active --quiet $svc

if [ $? -eq 0 ]
then
echo "$svc Running"
else
echo "$svc Down"
fi

done
