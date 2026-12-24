#!/bin/bash

var1=10
var2=20

echo "$var1+$var2"
echo "$(($var1+$var2))"
echo "$(($var1-$var2))"
echo "$(($var1*$var2))"

declare -i COUNT=5 #I am declaring as integer
COUNT=COUNT+5

echo "Count is: $COUNT"


FRUITS=("APPLE" "BANANA" "KIWI") #this is called as array

echo "All fruits : ${FRUITS[@]}"

name="nayana rani"

echo "${name}Nayana"





