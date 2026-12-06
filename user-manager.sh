#!/bin/bash

ACTION=$1
USERNAME=$2

case $ACTION in

create)
sudo useradd $USERNAME
echo "User Created"
;;

delete)
sudo userdel -r $USERNAME
echo "User Deleted"
;;

lock)
sudo passwd -l $USERNAME
echo "User Locked"
;;

unlock)
sudo passwd -u $USERNAME
echo "User Unlocked"
;;

*)
echo "Usage:
create|delete|lock|unlock username"
;;

esac
