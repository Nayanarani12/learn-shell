#!/bin/bash

set -e

user_id=$(id -u)
 
logs_folder="/var/log/shell-practice"
logs_file="${logs_folder}/${0}.log"
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

 tarp 'echo "Error at $LINENO", COMMAND: "BASH_COMMAND"' ERR
if [ $user_id -ne 0 ]; then
  echo -e "please run this script with sudo access"
  exit 1
fi
 mkdir -p $logs_folder
 
  echo -e "script start execution at $(date +"%F %T")"


for package in $@
do
 dnf list installed $package
  if [ $1 -ne 0]; then
  echo -e "Going to install: ${package}"
 dnf install $package -y &>> $logs_file
 validate $? "installing ${package}"
else
   echo -e "${package} already installed...${Y}skipping${N}"
fi

done