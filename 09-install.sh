#!/bin/bash

USERID=$(id -u)

#check root access or not
if [ $USERID -ne 0 ]; then
   echo "Please run this script with root access"
   exit 1
fi

# echo "I am continuing..."

echo "Installing Mysql"
dnf install mysql -y

if [ $? -ne 0 ]; then
  echo "installing MYSQL is ... FAILED"
  exit 1
else
  echo "Installing MYSQL is ... SUCCESS"
  fi