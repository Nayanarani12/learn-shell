#!/bin/bash

echo "please enter the marks"
read marks

#lt - less than

if [ $marks -lt 32 ]; then
 echo "Fail"
elif [ $marks -lt 52 ]; then
 echo "Third class"
elif [ $marks -lt 75 ]; then
 echo "Second class"
elif [ $marks -lt 88 ]; then
 echo "First class"
else
 echo "Distinction"
fi
