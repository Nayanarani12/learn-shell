#!/bin/bash


user_id=$(id -u)
 
logs_folder="/var/log/shell-practice"
logs_file="${logs_folder}/${0}.log"
if [ $user_id -ne 0 ]; then
  echo "please run this script with sudo access"
  exit 1
fi
 mkdir -p $logs_folder

validate(){
  if [ $1 -ne 0]; then
     echo " ${2}..failed"
     exit 1
  else
     echo " ${2}..success"
  fi
}

echo "procceding.."
dnf install nginx -y
validate $? "nginx installation"


dnf install mysql -y

validate $? "mysql installation"
  
  